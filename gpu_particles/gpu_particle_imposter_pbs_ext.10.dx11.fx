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
float4x4 g_worldMatrix : World;
int g_framesXY < bool exposed = true; string groupName = "Material Settings.IMPOSTER"; string name = "Frames XY"; > = 1;
float g_arrayLength < bool exposed = true; string groupName = "Material Settings.IMPOSTER"; string name = "Array elements"; > = 1.0;
float g_parallax < bool exposed = true; string groupName = "Material Settings.IMPOSTER"; string name = "Parallax"; string control = "Slider"; float4 range = {0, 5, 0.1, 1}; > = 1.0;
float g_UVscale < bool exposed = true; string groupName = "Material Settings.IMPOSTER"; string name = "UV scale"; string control = "Slider"; float4 range = {0, 5, 0.1, 1}; > = 1.0;
float2 g_uvOffset < bool exposed = true; string groupName = "Material Settings.IMPOSTER"; string xName = "U offset"; string yName = "V offset"; >;
float g_shadowBias < bool exposed = true; string groupName = "Material Settings.IMPOSTER"; string name = "Shadow Bias"; >;
bool g_useArraySlicesDistibution < bool exposed = true; string groupName = "Curves & gradients"; string name = "Use Array Slices Distribution curve"; string control = "CheckBox"; >;
float g_arraySlicesDistibution < string groupName = "Curves & gradients"; string name = "Array Slices Distribution"; bool curveSlice = true; string curveSwitch = "g_useArraySlicesDistibution"; >;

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
selection bool g_enableConvertTolinear < bool exposed = true; string groupName = "Material Settings.IMPOSTER"; string name = "Convert to linear space normal map texture"; string desc = "Convert to linear space normal map texture"; > = false : [true, false];
selection bool g_useTexture2DArray < bool exposed = true; string name = "Use Texture2D array"; string desc = "Use Texture2D array"; string groupName = "Material Settings.Params"; > = false : [true, false];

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
SamplerState albedoArraySml_shared {
        AddressU = (texAddressMode == 1) ? WRAP : (texAddressMode == 2) ? MIRROR : CLAMP;
        AddressV = (texAddressMode == 1) ? WRAP : (texAddressMode == 2) ? MIRROR : CLAMP;
        AddressW = (texAddressMode == 1) ? WRAP : (texAddressMode == 2) ? MIRROR : CLAMP;
        MinFilter = g_minMagFilter;
        MagFilter = LINEAR;
        MipFilter = g_mipFilter;
        MaxAnisotropy = g_maxAnisotropy;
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
SamplerState normalArraySml_shared {
        AddressU = (texAddressMode == 1) ? WRAP : (texAddressMode == 2) ? MIRROR : CLAMP;
        AddressV = (texAddressMode == 1) ? WRAP : (texAddressMode == 2) ? MIRROR : CLAMP;
        AddressW = (texAddressMode == 1) ? WRAP : (texAddressMode == 2) ? MIRROR : CLAMP;
        MinFilter = g_minMagFilter;
        MagFilter = LINEAR;
        MipFilter = g_mipFilter;
        MaxAnisotropy = g_maxAnisotropy;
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
    float4 texcoord4 : TEXCOORD4;
    float4 texcoord5 : TEXCOORD5;
    float4 texcoord6 : TEXCOORD6;
    float4 texcoord7 : TEXCOORD7;
    float4 texcoord8 : TEXCOORD8;
    float4 texcoord9 : TEXCOORD9;
    nointerpolation float4 texcoord10 : TEXCOORD10;
    nointerpolation float4 texcoord11 : TEXCOORD11;
    nointerpolation float3 texcoord12 : TEXCOORD12;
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
};

struct VS_OUTPUT_2
{
    float4 sv_position0 : SV_Position0;
    float4 texcoord1 : TEXCOORD1;
    float4 texcoord2 : TEXCOORD2;
    float4 texcoord3 : TEXCOORD3;
    float4 texcoord4 : TEXCOORD4;
    float4 texcoord5 : TEXCOORD5;
    nointerpolation float4 texcoord6 : TEXCOORD6;
    nointerpolation float2 texcoord7 : TEXCOORD7;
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
    float ratio = 1.0 / float(g_framesXY);
    float value = float(g_framesXY - 1);
    float ratio1 = 1.0 / value;
    float ratio2 = 1.0 / g_UVscale;
    float3 direction = normalize(g_cameraPos.xyz);
    float2 product = direction.xy * 0.0;
    float2 product1 = direction.yz * 0.0;
    float sum = product1.x - direction.z;
    float sum1 = direction.x - product.y;
    float product2 = rsqrt(dot(float2(sum, sum1), float2(sum, sum1))) * (product1.y - product.x);
    float2 direction1 = normalize(float2(sum, sum1));
    float2 product3 = direction.yz * direction1.yx;
    float2 product4 = direction1 * direction.yx;
    float sum3 = product2 * input.position0.x + (product4.y - product3.y) * input.position0.y;
    float2 product5 = direction1 * input.position0.x;
    float sum2 = product5.x + (product2 * direction.z - product3.x) * input.position0.y;
    float sum4 = product5.y + (product4.x - direction.x * product2) * input.position0.y;
    float sum5 = sum2 - g_cameraPos.x;
    float sum6 = sum3 - g_cameraPos.y;
    float sum7 = sum4 - g_cameraPos.z;
    float3 ratio3 = direction / dot(float3(1.0, 1.0, 1.0), abs(direction));
    bool condition = 0.0 >= ratio3.y;
    float2 product6 = value * ((condition ? (1.0 - abs(ratio3.xz)) * (ratio3.zx >= 0.0 ? 1.0 : -1.0) : ratio3.zx) * 0.5
        + 0.5);
    float2 value1 = floor(product6);
    float2 product7 = ratio * value1;
    float2 sum8 = ratio1 * value1 * 2.0 - 1.0;
    float sum9 = 1.0 - dot(float2(1.0, 1.0), abs(sum8));
    float3 direction2 = normalize(float3(sum9, 0.0 >= sum9 ? (sum8 >= 0.0 ? 1.0 : -1.0) * (1.0 - abs(sum8.yx)) : sum8));
    float dotProduct = dot(float3(sum6, sum7, sum5), direction2);
    float ratio4 = dot(-g_cameraPos.yzx, direction2) / dotProduct;
    float blended = lerp(g_cameraPos.x, sum2, ratio4);
    float blended1 = lerp(g_cameraPos.z, sum4, ratio4);
    float2 product8 = direction2.xy * 0.0;
    float2 product9 = direction2.xz * 0.0;
    float sum10 = product9.x - direction2.z + 0.0;
    float sum11 = direction2.y - product8.x - 0.001;
    float2 direction3 = normalize(float2(sum10, sum11));
    float product10 = rsqrt(dot(float2(sum10, sum11), float2(sum10, sum11))) * (product9.y - product8.y + 0.0);
    float2 product11 = direction2.xy * direction3;
    float sum12 = product10 * direction2.y - product11.x;
    float2 product12 = direction3 * direction2.zx;
    float sum13 = product12.x - product11.y;
    float sum14 = product12.y - direction2.z * product10;
    bool condition1 = 0.0 < ratio4;
    float value2 = condition1 ? dot(float2(blended1, blended), direction3) : 0.0;
    float value3 = condition1
        ? dot(float3(blended, lerp(g_cameraPos.y, sum3, ratio4), blended1), float3(sum12, sum13, sum14)) : 0.0;
    float2 product13 = ratio
        * normalize(float3(dot(direction3.yx, float2(sum5, sum7)),
        dot(float3(sum12, sum13, sum14), float3(sum5, sum6, sum7)), dotProduct)).xy * g_parallax;
    float2 value4 = frac(product6);
    float2 sum15 = ceil(value4.y - value4.x) * float2(1.0, -1.0) + float2(0.0, 1.0);
    float2 sum16 = ratio1 * (sum15 + value1.yx) * 2.0 - 1.0;
    float sum17 = 1.0 - dot(float2(1.0, 1.0), abs(sum16.yx));
    float3 direction4 = normalize(float3(sum17, 0.0 >= sum17 ? (1.0 - abs(sum16)) * (sum16.yx >= 0.0 ? 1.0 : -1.0)
        : sum16.yx));
    float dotProduct1 = dot(float3(sum6, sum7, sum5), direction4);
    float ratio5 = dot(-g_cameraPos.yzx, direction4) / dotProduct1;
    float blended2 = lerp(g_cameraPos.x, sum2, ratio5);
    float blended3 = lerp(g_cameraPos.z, sum4, ratio5);
    float2 product14 = direction4.xy * 0.0;
    float2 product15 = direction4.xz * 0.0;
    float sum18 = product15.x - direction4.z + 0.0;
    float sum19 = direction4.y - product14.x - 0.001;
    float2 direction5 = normalize(float2(sum18, sum19));
    float product16 = rsqrt(dot(float2(sum18, sum19), float2(sum18, sum19))) * (product15.y - product14.y + 0.0);
    float2 product17 = direction4.xy * direction5;
    float sum20 = product16 * direction4.y - product17.x;
    float2 product18 = direction5 * direction4.zx;
    float sum21 = product18.x - product17.y;
    float sum22 = product18.y - direction4.z * product16;
    bool condition2 = 0.0 < ratio5;
    float value5 = condition2 ? dot(float2(blended3, blended2), direction5) : 0.0;
    float value6 = condition2
        ? dot(float3(blended2, lerp(g_cameraPos.y, sum3, ratio5), blended3), float3(sum20, sum21, sum22)) : 0.0;
    float2 product19 = ratio
        * normalize(float3(dot(direction5.yx, float2(sum5, sum7)),
        dot(float3(sum20, sum21, sum22), float3(sum5, sum6, sum7)), dotProduct1)).xy * g_parallax;
    float2 sum23 = sum15 * ratio + product7.yx;
    float2 sum24 = ratio1 * (value1 + 1.0) * 2.0 - 1.0;
    float sum25 = 1.0 - dot(float2(1.0, 1.0), abs(sum24));
    float3 direction6 = normalize(float3(sum25, 0.0 >= sum25 ? (1.0 - abs(sum24.yx)) * (sum24 >= 0.0 ? 1.0 : -1.0)
        : sum24));
    float dotProduct2 = dot(float3(sum6, sum7, sum5), direction6);
    float ratio6 = dot(-g_cameraPos.yzx, direction6) / dotProduct2;
    float blended4 = lerp(g_cameraPos.x, sum2, ratio6);
    float blended5 = lerp(g_cameraPos.z, sum4, ratio6);
    float2 product20 = direction6.xy * 0.0;
    float2 product21 = direction6.xz * 0.0;
    float sum26 = product21.x - direction6.z + 0.0;
    float sum27 = direction6.y - product20.x - 0.001;
    float2 direction7 = normalize(float2(sum26, sum27));
    float product22 = rsqrt(dot(float2(sum26, sum27), float2(sum26, sum27))) * (product21.y - product20.y + 0.0);
    float2 product23 = direction6.xy * direction7;
    float sum28 = product22 * direction6.y - product23.x;
    float2 product24 = direction7 * direction6.zx;
    float sum29 = product24.x - product23.y;
    float sum30 = product24.y - direction6.z * product22;
    bool condition3 = 0.0 < ratio6;
    float value7 = condition3 ? dot(float2(blended5, blended4), direction7) : 0.0;
    float value8 = condition3
        ? dot(float3(blended4, lerp(g_cameraPos.y, sum3, ratio6), blended5), float3(sum28, sum29, sum30)) : 0.0;
    float2 product25 = ratio
        * normalize(float3(dot(direction7.yx, float2(sum5, sum7)),
        dot(float3(sum28, sum29, sum30), float3(sum5, sum6, sum7)), dotProduct2)).xy * g_parallax;
    float2 sum31 = value1 * ratio + ratio;
    uint2 value9 = input.normal0 >> uint2(8u, 16u) & 255u;
    float3 direction8 = normalize(mul(float3(float(input.normal0 & 255u) * 0.007874016 - 1.0, float2(value9)
        * 0.007874016 - 1.0), (float3x3)g_world));
    uint2 value10 = input.tangent0 >> uint2(8u, 16u) & 255u;
    uint2 value11 = input.binormal0 >> uint2(8u, 16u) & 255u;
    output.texcoord1 = direction8;
    output.texcoord2 = normalize(mul(float3(float(input.tangent0 & 255u) * 0.007874016 - 1.0, float2(value10)
        * 0.007874016 - 1.0), (float3x3)g_world));
    output.texcoord3 = normalize(mul(float3(float(input.binormal0 & 255u) * 0.007874016 - 1.0, float2(value11)
        * 0.007874016 - 1.0), (float3x3)g_world));
    output.texcoord6 = float4(product13 + -0.0, (value2 * ratio2 + 0.5) * ratio + product7.y - g_uvOffset.x,
        (value3 * ratio2 + 0.5) * ratio + product7.x - g_uvOffset.y);
    output.texcoord7 = float4(-0.0 + product19, (value5 * ratio2 + 0.5) * ratio + sum23.x - g_uvOffset.x,
        (value6 * ratio2 + 0.5) * ratio + sum23.y - g_uvOffset.y);
    output.texcoord8 = float4(-0.0 + product25, (value7 * ratio2 + 0.5) * ratio + sum31.y - g_uvOffset.x,
        (value8 * ratio2 + 0.5) * ratio + sum31.x - g_uvOffset.y);
    output.texcoord9 = float4(product6.yx, product7.yx);
    output.texcoord10 = float4(direction, 1.0);
    output.texcoord11 = 0.0;
    output.texcoord12 = 0.0;
    float factor, product26, sum38;
    float2 sum37;
    float3 transformed1, product29;
    float4 transformed2, transformed3;
    if (VertexColorMode == 1 || VertexColorMode == 4)
    {
        float3 transformed = mul(float3(sum2, sum3, sum4), (float3x3)g_world);
        factor = saturate(1.0 - input.color0.z);
        float3 sum32 = normalize(transformed) * length(transformed) + g_world[3].xyz;
        product26 = g_windParams.p1.x * 0.05;
        float sum33 = dot(g_world[3].xyz, float3(1.0, 1.0, 1.0)) + input.color0.y;
        float dotProduct3 = dot(sum32, sum33.xxx);
        float2 sum34 = frac((frac((dotProduct3 + g_time.x) * float2(1.975, 0.793)) * 2.0 - 1.0) * product26 + 0.5)
            * 2.0 - 1.0;
        float2 sum35 = frac((frac((sum33 + g_time.x) * float2(0.375, 0.193)) * 2.0 - 1.0) * product26 + 0.5) * 2.0
            - 1.0;
        float2 product27 = (3.0 - abs(sum34) * 2.0) * (abs(sum34) * abs(sum34));
        float2 product28 = (3.0 - abs(sum35) * 2.0) * (abs(sum35) * abs(sum35));
        product29 = direction8 * (input.color0.x * g_vertexAnimationParams.y);
        float3 sum36 = (product27.y + product27.x) * product29 + sum32;
        float product30 = factor * (product28.y + product28.x);
        sum38 = product30 * g_vertexAnimationParams.x + sum36.y;
        sum37 = product30 * g_windParams.p0.xy * g_vertexAnimationParams.x + sum36.xz;
        transformed2 = mul(float4(float3(sum37.x, sum38, sum37.y), 1.0), g_jitteredViewProjMat);
    }
    else
    {
        transformed1 = mul(float4(float3(sum2, sum3, sum4), 1.0), g_world).xyz;
        transformed3 = mul(float4(transformed1, 1.0), g_jitteredViewProjMat);
    }
    float3 value12;
    if (g_writeGBufferVelocityBranch)
    {
        float product33;
        float2 sum44;
        float3 sum43;
        if (VertexColorMode == 1 || VertexColorMode == 4)
        {
            float3 transformed4 = mul(float3(sum2, sum3, sum4), (float3x3)g_prevWorld);
            float3 sum39 = normalize(transformed4) * length(transformed4) + g_prevWorld[3].xyz;
            float sum40 = dot(g_prevWorld[3].xyz, float3(1.0, 1.0, 1.0)) + input.color0.y;
            float dotProduct4 = dot(sum39, sum40.xxx);
            float2 sum41 = frac((frac((dotProduct4 + g_time.y) * float2(1.975, 0.793)) * 2.0 - 1.0) * product26 + 0.5)
                * 2.0 - 1.0;
            float2 sum42 = frac((frac((sum40 + g_time.y) * float2(0.375, 0.193)) * 2.0 - 1.0) * product26 + 0.5) * 2.0
                - 1.0;
            float2 product31 = (3.0 - abs(sum41) * 2.0) * (abs(sum41) * abs(sum41));
            float2 product32 = (3.0 - abs(sum42) * 2.0) * (abs(sum42) * abs(sum42));
            sum43 = (product31.y + product31.x) * product29 + sum39;
            product33 = factor * (product32.y + product32.x);
            sum44 = g_windParams.p0.xy * product33 * g_vertexAnimationParams.x + sum43.xz;
        }
        else
        {
            value12 = mul(float4(mul(float4(float3(sum2, sum3, sum4), 1.0), g_prevWorld).xyz, 1.0),
                g_reprojectionMat).xyw;
        }
        if (VertexColorMode == 1 || VertexColorMode == 4)
        {
            value12 = mul(float4(float3(sum44.x, product33 * g_vertexAnimationParams.x + sum43.y, sum44.y), 1.0),
                g_reprojectionMat).xyw;
        }
    }
    else
    {
        value12 = 0.0;
    }
    if (VertexColorMode == 0 || VertexColorMode == 2 || VertexColorMode == 3)
    {
        output.sv_position0 = transformed3;
    }
    else
    {
        output.sv_position0 = transformed2;
        output.texcoord4 = float4(sum37.x, sum38, sum37.y, transformed2.w);
    }
    if (VertexColorMode == 0 || VertexColorMode == 2 || VertexColorMode == 3)
    {
        output.texcoord4 = float4(transformed1, transformed3.w);
    }
    output.texcoord5 = float4(value12, 0.0);
    return output;
}

PS_OUTPUT fxo_entry1(VS_OUTPUT input, bool input13 : SV_IsFrontFace, uniform bool AlphaTestEnable,
    uniform bool DitherTestEnable, uniform bool EnableConvertTolinear, uniform bool UseTexture2DArray,
    uniform bool WriteGBufferVelocity)
{
    PS_OUTPUT output;
    float2 value = frac(input.texcoord9.xy);
    float2 sum = 1.0 - value;
    float value1 = min(sum.y, sum.x);
    float value2 = min(value.y, value.x);
    float sum1 = value.x - value.y;
    float value7 = ceil(sum1);
    float value8 = float(g_framesXY);
    float4 metallicGlossMapSample = tex2D(metallicGlossSmlSampler, input.texcoord6.xy);
    float3 value9 = g_enableAO ? metallicGlossMapSample.xyz : float3(1.0, metallicGlossMapSample.xy);
    float sum2 = 1.0 - value9.x;
    float2 value11 = applyOverlay ? float2(133.0, 197.0) : float2(5.0, 69.0);
    float value12 = g_enableTerrainBlending ? value11.y : value11.x;
    output.sv_target0 = float4(value9.zy, g_enableTransmission ? metallicGlossMapSample.z : 0.0,
        ((g_applyScreenSpaceMorphing ? 0.0 < input.texcoord5.w : false) ? value12 + 32.0 : value12) * 0.003921569);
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
    float product, normalMapArrayW;
    if (UseTexture2DArray)
    {
        uint value3 = asuint(input.texcoord12.z) * 0x2c9277b5u + 0xac564b05u;
        uint value4 = (value3 ^ value3 >> (value3 >> 28u) + 4u) * 0x108ef2d9u;
        uint value5 = (value4 ^ value4 >> 22u) * 0x2c9277b5u + 0xac564b05u;
        uint value6 = (value5 ^ value5 >> (value5 >> 28u) + 4u) * 0x108ef2d9u;
        float particleCurvesX = asfloat(((value6 ^ value6 >> 22u) >> 9u) + 0x3f800000u) - 1.0;
        if (g_useArraySlicesDistibution)
        {
            particleCurvesX = g_particleCurves.SampleLevel(SS_FILTER_LINEAR_ADDRESS_CLAMP_shared,
                float3(particleCurvesX * 0.984375 + 0.0078125, 0.5, g_arraySlicesDistibution), 0.0).x;
        }
        product = particleCurvesX * g_arrayLength;
        normalMapArrayW = normalMapArray.SampleBias(normalArraySml_shared, float3(input.texcoord6.zw, product), -1.0).w;
    }
    else
    {
        normalMapArrayW = tex2Dbias(normalSmlSampler, float4(input.texcoord6.zw, 0.0, -1.0)).w;
    }
    float normalMapArrayW1;
    if (UseTexture2DArray)
    {
        normalMapArrayW1 = normalMapArray.SampleBias(normalArraySml_shared, float3(input.texcoord8.zw, product),
            -1.0).w;
    }
    else
    {
        normalMapArrayW1 = tex2Dbias(normalSmlSampler, float4(input.texcoord8.zw, 0.0, -1.0)).w;
    }
    float normalMapArrayW2;
    if (UseTexture2DArray)
    {
        normalMapArrayW2 = normalMapArray.SampleBias(normalArraySml_shared, float3(input.texcoord7.zw, product),
            -1.0).w;
    }
    else
    {
        normalMapArrayW2 = tex2Dbias(normalSmlSampler, float4(input.texcoord7.zw, 0.0, -1.0)).w;
    }
    float2 sum3 = (0.5 - normalMapArrayW) * input.texcoord6.xy + input.texcoord6.zw;
    float2 sum4 = sum3 - input.texcoord9.zw;
    float2 product2 = (1.0 - sum4 * value8) * (value8 * sum4);
    float value13 = 0.0 >= -(product2.y * product2.x) ? 1.0 : 0.0;
    float3 normalMapArrayXyz;
    if (UseTexture2DArray)
    {
        normalMapArrayXyz = normalMapArray.SampleBias(normalArraySml_shared, float3(sum3, product), -1.0).xyz;
    }
    else
    {
        normalMapArrayXyz = tex2Dbias(normalSmlSampler, float4(sum3, 0.0, -1.0)).zyx;
    }
    if (EnableConvertTolinear)
    {
        normalMapArrayXyz = pow(normalMapArrayXyz, g_gammaCorrection.x);
    }
    float2 sum5 = (0.5 - normalMapArrayW2) * input.texcoord7.xy + input.texcoord7.zw;
    float2 product3 = (sum5 - input.texcoord9.zw) * value8;
    float sum6 = product3.x - value7;
    float sum7 = product3.y - (1.0 - value7);
    bool condition = 0.0 >= -(sum7 * (1.0 - sum7) * (sum6 * (1.0 - sum6)));
    float3 normalMapArrayXyz1;
    if (UseTexture2DArray)
    {
        normalMapArrayXyz1 = normalMapArray.SampleBias(normalArraySml_shared, float3(sum5, product), -1.0).xyz;
    }
    else
    {
        normalMapArrayXyz1 = tex2Dbias(normalSmlSampler, float4(sum5, 0.0, -1.0)).zyx;
    }
    if (EnableConvertTolinear)
    {
        normalMapArrayXyz1 = pow(normalMapArrayXyz1, g_gammaCorrection.x);
    }
    float2 sum8 = (0.5 - normalMapArrayW1) * input.texcoord8.xy + input.texcoord8.zw;
    float2 sum9 = (sum8 - input.texcoord9.zw) * value8 - 1.0;
    float2 product4 = sum9 * (1.0 - sum9);
    if (dot(float3(value13, condition ? 1.0 : 0.0, 0.0 >= -(product4.y * product4.x) ? 1.0 : 0.0),
        float3(value1, abs(sum1), value2)) - 0.5 < 0.0)
    {
        discard;
    }
    float3 normalMapArrayXyz2;
    if (UseTexture2DArray)
    {
        normalMapArrayXyz2 = normalMapArray.SampleBias(normalArraySml_shared, float3(sum8, product), -1.0).xyz;
    }
    else
    {
        normalMapArrayXyz2 = tex2Dbias(normalSmlSampler, float4(sum8, 0.0, -1.0)).zyx;
    }
    if (EnableConvertTolinear)
    {
        normalMapArrayXyz2 = pow(normalMapArrayXyz2, g_gammaCorrection.x);
    }
    float3 sum10 = (normalMapArrayXyz2 * value2 + (normalMapArrayXyz * value1 + abs(sum1) * normalMapArrayXyz1)) * 2.0
        - 1.0;
    float2 value14;
    if (UseTexture2DArray)
    {
        value14 = sum10.yz;
    }
    else
    {
        value14 = sum10.xy;
    }
    float value15;
    if (EnableConvertTolinear && UseTexture2DArray || !EnableConvertTolinear && !UseTexture2DArray)
    {
        value15 = sum10.y;
    }
    else if (UseTexture2DArray)
    {
        value15 = sum10.x;
    }
    else
    {
        value15 = sum10.z;
    }
    float value16;
    if (EnableConvertTolinear && UseTexture2DArray)
    {
        value16 = sum10.x;
    }
    else if (EnableConvertTolinear || UseTexture2DArray)
    {
        value16 = sum10.y;
    }
    else
    {
        value16 = sum10.z;
    }
    float2 value17;
    if (UseTexture2DArray)
    {
        value17 = sum10.xz;
    }
    else
    {
        value17 = sum10.zx;
    }
    float product5 = value14.y * -input.texcoord11.x;
    float product6 = sum10.x * -input.texcoord11.y;
    float product7 = value15 * -input.texcoord11.z;
    float product8 = -input.texcoord11.z * value16;
    float value18;
    if (EnableConvertTolinear && UseTexture2DArray || !EnableConvertTolinear && !UseTexture2DArray)
    {
        value18 = product8;
    }
    else
    {
        value18 = product7;
        product7 = product8;
    }
    float product9 = -input.texcoord11.x * value14.x;
    float value19;
    if (UseTexture2DArray)
    {
        value19 = product5;
    }
    else
    {
        value19 = product9;
    }
    float product10 = -input.texcoord11.y * sum10.z;
    float value20;
    if (UseTexture2DArray)
    {
        value20 = product10;
    }
    else
    {
        value20 = product6;
    }
    float3 product11 = input.texcoord11.w * sum10;
    float value21, value22;
    if (!UseTexture2DArray)
    {
        value21 = product11.z;
    }
    else
    {
        value21 = product11.x;
        value22 = product11.z + (product9 - product6);
    }
    if (!UseTexture2DArray)
    {
        value22 = product11.x + (product5 - product10);
    }
    float sum11 = product11.y + (value18 - value19);
    float product12 = sum11 * -input.texcoord11.z;
    float sum12 = value21 + (value20 - product7);
    float sum13 = ((-input.texcoord11.x * sum11 - sum12 * -input.texcoord11.y) * 2.0 + value17.y) * 0.5 + 0.5;
    output.sv_target1 = float4(((-input.texcoord11.y * value22 - product12) * 2.0 + value17.x) * 0.5 + 0.5,
        ((-input.texcoord11.z * sum12 - value22 * -input.texcoord11.x) * 2.0 + sum10.y) * 0.5 + 0.5, sum13, sum2);
    if (DitherTestEnable)
    {
        float product1 = g_ditherCoeff * g_tintColor.w;
        if (product1 * input.texcoord10.w * 0.01
            - frac(g_time.z * 0.41421357 + dot(input.sv_position0.xy, float2(0.7548777, 0.5698403))) - 0.0001 < 0.0)
        {
            discard;
        }
    }
    float value10;
    if (AlphaTestEnable)
    {
        value10 = float(alphaReference);
    }
    float4 diffuseMapArraySample, diffuseMapSample, diffuseMapArraySample1, diffuseMapSample1, diffuseMapArraySample2,
        diffuseMapSample2;
    if (UseTexture2DArray)
    {
        diffuseMapArraySample = diffuseMapArray.Sample(albedoArraySml_shared, float3(sum3, product));
        diffuseMapArraySample1 = diffuseMapArray.Sample(albedoArraySml_shared, float3(sum5, product));
        diffuseMapArraySample2 = diffuseMapArray.Sample(albedoArraySml_shared, float3(sum8, product));
    }
    else
    {
        diffuseMapSample = tex2D(albedoSmlSampler, sum3);
        diffuseMapSample1 = tex2D(albedoSmlSampler, sum5);
        diffuseMapSample2 = tex2D(albedoSmlSampler, sum8);
    }
    float3 diffuseMapArrayXyz;
    if (UseTexture2DArray)
    {
        diffuseMapArrayXyz = diffuseMapArraySample.xyz;
    }
    else
    {
        diffuseMapArrayXyz = diffuseMapSample.xyz;
    }
    float3 diffuseMapArrayXyz1;
    if (UseTexture2DArray)
    {
        diffuseMapArrayXyz1 = diffuseMapArraySample1.xyz;
    }
    else
    {
        diffuseMapArrayXyz1 = diffuseMapSample1.xyz;
    }
    float3 diffuseMapArrayXyz2;
    if (UseTexture2DArray)
    {
        diffuseMapArrayXyz2 = diffuseMapArraySample2.xyz;
    }
    else
    {
        diffuseMapArrayXyz2 = diffuseMapSample2.xyz;
    }
    output.sv_target2 = float4((diffuseMapArrayXyz2 * value2
        + (diffuseMapArrayXyz * value1 + abs(sum1) * diffuseMapArrayXyz1)) * g_tintColor.xyz, 0.0);
    if (AlphaTestEnable)
    {
        float diffuseMapArrayW;
        if (UseTexture2DArray)
        {
            diffuseMapArrayW = diffuseMapArraySample.w;
        }
        else
        {
            diffuseMapArrayW = diffuseMapSample.w;
        }
        float diffuseMapArrayW1;
        if (UseTexture2DArray)
        {
            diffuseMapArrayW1 = diffuseMapArraySample1.w;
        }
        else
        {
            diffuseMapArrayW1 = diffuseMapSample1.w;
        }
        float diffuseMapArrayW2;
        if (UseTexture2DArray)
        {
            diffuseMapArrayW2 = diffuseMapArraySample2.w;
        }
        else
        {
            diffuseMapArrayW2 = diffuseMapSample2.w;
        }
        if (min(diffuseMapArrayW2 * value2 + (diffuseMapArrayW * value1 + abs(sum1) * diffuseMapArrayW1), 1.0)
            - value10 * 0.003921569 - 0.0001 < 0.0)
        {
            discard;
        }
    }
    return output;
}

VS_OUTPUT fxo_entry2(VS_INPUT_1 input, uniform int VertexColorMode)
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
    float4 o8 = 0;
    float4 o9 = 0;
    float4 o10 = 0;
    float4 o11 = 0;
    float4 o12 = 0;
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
    uint fxo_expr_5 = fxo_tmp_ssa_s4.y;
    uint4 fxo_expr_6 = uint4(fxo_expr_5, fxo_expr_5, fxo_expr_5, fxo_expr_5);
    uint4 fxo_expr_7 = (fxo_expr_6 & uint4(1048575u, 4293918720u, 0u, 0u));
    if (VertexColorMode == 0 || VertexColorMode == 2 || VertexColorMode == 3) {
        uint4 fxo_ssa_222_0 = asuint((float4(uint4(fxo_expr_7.x, fxo_expr_7.x, fxo_expr_7.x, fxo_expr_7.x))));
        uint4 fxo_tmp_ssa_s22 = (uint4(fxo_tmp_ssa_s4.y, fxo_tmp_ssa_s4.y, fxo_tmp_ssa_s4.y, fxo_tmp_ssa_s4.y) >> ((20u).xxxx & 31u));
        uint4 fxo_tmp_ssa_s23 = asuint((float4(uint4(fxo_tmp_ssa_s22.y, fxo_tmp_ssa_s22.y, fxo_tmp_ssa_s22.y, fxo_tmp_ssa_s22.y))));
        precise float4 fxo_tmp_precise_s24 = (asfloat(uint4(fxo_tmp_ssa_s23.y, fxo_tmp_ssa_s23.y, fxo_tmp_ssa_s23.y, fxo_tmp_ssa_s23.y)) * (0.024420027f).xxxx);
        uint4 fxo_tmp_ssa_s25 = asuint((fxo_tmp_precise_s24));
        precise float4 fxo_precise_246 = mad(asfloat(uint4(fxo_ssa_222_0.w, fxo_ssa_222_0.w, fxo_ssa_222_0.w, fxo_ssa_222_0.w)), (9.5367526e-05f).xxxx, (-asfloat(uint4(fxo_tmp_ssa_s7.w, fxo_tmp_ssa_s7.w, fxo_tmp_ssa_s7.w, fxo_tmp_ssa_s7.w))));
        uint4 fxo_ssa_246_0 = asuint((fxo_precise_246));
        uint fxo_expr_8 = asuint(fxo_ssa_246_0).w;
        uint4 fxo_ssa_256_0 = asuint((max(asfloat(uint4(fxo_expr_8, fxo_expr_8, fxo_expr_8, fxo_expr_8)), (0.0f).xxxx)));
        uint fxo_tmp_expr_s30 = asuint(fxo_tmp_ssa_s25).x;
        uint4 fxo_tmp_ssa_s31 = asuint(((1.0f / asfloat(uint4(fxo_tmp_expr_s30, fxo_tmp_expr_s30, fxo_tmp_expr_s30, fxo_tmp_expr_s30)))));
        precise float4 fxo_precise_268 = saturate((asfloat(uint4(fxo_ssa_256_0.w, fxo_ssa_256_0.w, fxo_ssa_256_0.w, fxo_ssa_256_0.w)) * asfloat(uint4(fxo_tmp_ssa_s31.x, fxo_tmp_ssa_s31.x, fxo_tmp_ssa_s31.x, fxo_tmp_ssa_s31.x))));
        uint4 fxo_ssa_268_0 = asuint((fxo_precise_268));
        precise float4 fxo_precise_275 = ((-asfloat(uint4(asuint(fxo_ssa_268_0).x, asuint(fxo_ssa_268_0).x, asuint(fxo_ssa_268_0).x, asuint(fxo_ssa_268_0).x))) + (1.0f).xxxx);
        uint4 fxo_ssa_275_0 = asuint((fxo_precise_275));
        uint fxo_expr_10 = fxo_tmp_ssa_s6.z;
        uint4 fxo_expr_11 = uint4(fxo_expr_10, fxo_expr_10, fxo_expr_10, fxo_expr_10);
        int4 fxo_expr_12 = (fxo_expr_11 * (747796405u).xxxx);
        int4 fxo_expr_13 = (fxo_expr_12 + (2891336453u).xxxx);
        uint4 fxo_ssa_292_0 = (uint4(fxo_expr_13.x, fxo_expr_13.x, fxo_expr_13.x, fxo_expr_13.x) >> ((28u).xxxx & 31u));
        uint fxo_expr_14 = fxo_tmp_ssa_s6.z;
        uint4 fxo_expr_15 = uint4(fxo_expr_14, fxo_expr_14, fxo_expr_14, fxo_expr_14);
        int4 fxo_expr_16 = (fxo_expr_15 * (747796405u).xxxx);
        int4 fxo_expr_17 = (fxo_expr_16 + (2891336453u).xxxx);
        uint fxo_expr_18 = fxo_ssa_292_0.z;
        uint4 fxo_expr_19 = uint4(fxo_expr_18, fxo_expr_18, fxo_expr_18, fxo_expr_18);
        uint4 fxo_expr_20 = (fxo_expr_19 + (4u).xxxx);
        uint4 fxo_ssa_306_0 = (uint4(fxo_expr_17.x, fxo_expr_17.x, fxo_expr_17.x, fxo_expr_17.x) >> (uint4(asint(fxo_expr_20).z, asint(fxo_expr_20).z, asint(fxo_expr_20).z, asint(fxo_expr_20).z) & 31u));
        uint fxo_expr_21 = fxo_tmp_ssa_s6.z;
        uint4 fxo_expr_22 = uint4(fxo_expr_21, fxo_expr_21, fxo_expr_21, fxo_expr_21);
        int4 fxo_expr_23 = (fxo_expr_22 * (747796405u).xxxx);
        int4 fxo_expr_24 = (fxo_expr_23 + (2891336453u).xxxx);
        uint4 fxo_expr_25 = uint4(fxo_expr_24.x, fxo_expr_24.x, fxo_expr_24.x, fxo_expr_24.x);
        uint fxo_expr_26 = fxo_ssa_306_0.z;
        uint4 fxo_expr_27 = uint4(fxo_expr_26, fxo_expr_26, fxo_expr_26, fxo_expr_26);
        uint4 fxo_expr_28 = (asuint(fxo_expr_25) ^ asuint(fxo_expr_27));
        uint4 fxo_expr_29 = uint4(fxo_expr_28.x, fxo_expr_28.x, fxo_expr_28.x, fxo_expr_28.x);
        uint4 fxo_expr_30 = (fxo_expr_29 * asuint((5.638329e-29f).xxxx));
        uint4 fxo_ssa_328_0 = (uint4(fxo_expr_30.x, fxo_expr_30.x, fxo_expr_30.x, fxo_expr_30.x) >> ((22u).xxxx & 31u));
        uint4 fxo_expr_31 = uint4(fxo_expr_28.x, fxo_expr_28.x, fxo_expr_28.x, fxo_expr_28.x);
        uint4 fxo_expr_32 = (fxo_expr_31 * asuint((5.638329e-29f).xxxx));
        uint4 fxo_expr_33 = uint4(fxo_expr_32.x, fxo_expr_32.x, fxo_expr_32.x, fxo_expr_32.x);
        uint fxo_expr_34 = fxo_ssa_328_0.z;
        uint4 fxo_expr_35 = uint4(fxo_expr_34, fxo_expr_34, fxo_expr_34, fxo_expr_34);
        uint4 fxo_expr_36 = (asuint(fxo_expr_33) ^ asuint(fxo_expr_35));
        uint fxo_expr_37 = fxo_tmp_ssa_s4.y;
        uint4 fxo_expr_38 = uint4(fxo_expr_37, fxo_expr_37, fxo_expr_37, fxo_expr_37);
        uint4 fxo_expr_39 = (fxo_expr_38 & uint4(1048575u, 4293918720u, 0u, 0u));
        uint4 fxo_expr_40 = uint4(fxo_expr_36.x, fxo_expr_36.x, fxo_expr_36.x, fxo_expr_36.x);
        uint4 fxo_expr_41 = uint4(fxo_expr_39.y, fxo_expr_39.y, fxo_expr_39.y, fxo_expr_39.y);
        uint4 fxo_expr_42 = (fxo_expr_40 + fxo_expr_41);
        int4 fxo_expr_43 = asint(fxo_expr_42);
        uint4 fxo_expr_44 = uint4(fxo_expr_43.x, fxo_expr_43.x, fxo_expr_43.x, fxo_expr_43.x);
        int4 fxo_expr_45 = (fxo_expr_44 * (747796405u).xxxx);
        int4 fxo_expr_46 = (fxo_expr_45 + (2891336453u).xxxx);
        uint4 fxo_ssa_358_0 = (uint4(fxo_expr_46.x, fxo_expr_46.x, fxo_expr_46.x, fxo_expr_46.x) >> ((28u).xxxx & 31u));
        int4 fxo_expr_47 = asint(fxo_expr_42);
        uint4 fxo_expr_48 = uint4(fxo_expr_47.x, fxo_expr_47.x, fxo_expr_47.x, fxo_expr_47.x);
        int4 fxo_expr_49 = (fxo_expr_48 * (747796405u).xxxx);
        int4 fxo_expr_50 = (fxo_expr_49 + (2891336453u).xxxx);
        uint fxo_expr_51 = fxo_ssa_358_0.y;
        uint4 fxo_expr_52 = uint4(fxo_expr_51, fxo_expr_51, fxo_expr_51, fxo_expr_51);
        uint4 fxo_expr_53 = (fxo_expr_52 + (4u).xxxx);
        uint4 fxo_ssa_372_0 = (uint4(fxo_expr_50.x, fxo_expr_50.x, fxo_expr_50.x, fxo_expr_50.x) >> (uint4(asint(fxo_expr_53).y, asint(fxo_expr_53).y, asint(fxo_expr_53).y, asint(fxo_expr_53).y) & 31u));
        int4 fxo_expr_54 = asint(fxo_expr_42);
        uint4 fxo_expr_55 = uint4(fxo_expr_54.x, fxo_expr_54.x, fxo_expr_54.x, fxo_expr_54.x);
        int4 fxo_expr_56 = (fxo_expr_55 * (747796405u).xxxx);
        int4 fxo_expr_57 = (fxo_expr_56 + (2891336453u).xxxx);
        uint4 fxo_expr_58 = uint4(fxo_expr_57.x, fxo_expr_57.x, fxo_expr_57.x, fxo_expr_57.x);
        uint fxo_expr_59 = fxo_ssa_372_0.y;
        uint4 fxo_expr_60 = uint4(fxo_expr_59, fxo_expr_59, fxo_expr_59, fxo_expr_59);
        uint4 fxo_expr_61 = (asuint(fxo_expr_58) ^ asuint(fxo_expr_60));
        uint4 fxo_expr_62 = uint4(fxo_expr_61.x, fxo_expr_61.x, fxo_expr_61.x, fxo_expr_61.x);
        uint4 fxo_expr_63 = (fxo_expr_62 * asuint((5.638329e-29f).xxxx));
        uint4 fxo_ssa_394_0 = (uint4(fxo_expr_63.x, fxo_expr_63.x, fxo_expr_63.x, fxo_expr_63.x) >> ((22u).xxxx & 31u));
        uint4 fxo_expr_64 = uint4(fxo_expr_61.x, fxo_expr_61.x, fxo_expr_61.x, fxo_expr_61.x);
        uint4 fxo_expr_65 = (fxo_expr_64 * asuint((5.638329e-29f).xxxx));
        r0.x = fxo_tmp_ssa_s1.x;
        r0.y = fxo_tmp_ssa_s23.y;
        r0.z = fxo_tmp_ssa_s6.z;
        r0.w = fxo_ssa_256_0.w;
        r1.x = (uint4(fxo_expr_61.x, fxo_expr_61.x, fxo_expr_61.x, fxo_expr_61.x) * asuint((5.638329e-29f).xxxx)).x;
        r1.y = (asuint(uint4(fxo_expr_65.x, fxo_expr_65.x, fxo_expr_65.x, fxo_expr_65.x)) ^ asuint(uint4(fxo_ssa_394_0.y, fxo_ssa_394_0.y, fxo_ssa_394_0.y, fxo_ssa_394_0.y))).y;
        r1.z = fxo_ssa_328_0.z;
        r1.w = fxo_tmp_ssa_s7.w;
        r2.xyz = fxo_tmp_ssa_s17.xyz;
        r2.w = fxo_tmp_ssa_s9.w;
        r3.x = asuint(fxo_ssa_275_0).x;
    }
    else {
        uint4 fxo_ssa_229_0 = asuint((float4(uint4(fxo_expr_7.x, fxo_expr_7.x, fxo_expr_7.x, fxo_expr_7.x))));
        uint4 fxo_tmp_ssa_s22 = (uint4(fxo_tmp_ssa_s4.y, fxo_tmp_ssa_s4.y, fxo_tmp_ssa_s4.y, fxo_tmp_ssa_s4.y) >> ((20u).xxxx & 31u));
        uint4 fxo_tmp_ssa_s23 = asuint((float4(uint4(fxo_tmp_ssa_s22.y, fxo_tmp_ssa_s22.y, fxo_tmp_ssa_s22.y, fxo_tmp_ssa_s22.y))));
        precise float4 fxo_tmp_precise_s24 = (asfloat(uint4(fxo_tmp_ssa_s23.y, fxo_tmp_ssa_s23.y, fxo_tmp_ssa_s23.y, fxo_tmp_ssa_s23.y)) * (0.024420027f).xxxx);
        uint4 fxo_tmp_ssa_s25 = asuint((fxo_tmp_precise_s24));
        precise float4 fxo_precise_253 = mad(asfloat(uint4(fxo_ssa_229_0.w, fxo_ssa_229_0.w, fxo_ssa_229_0.w, fxo_ssa_229_0.w)), (9.5367526e-05f).xxxx, (-asfloat(uint4(fxo_tmp_ssa_s7.w, fxo_tmp_ssa_s7.w, fxo_tmp_ssa_s7.w, fxo_tmp_ssa_s7.w))));
        uint4 fxo_ssa_253_0 = asuint((fxo_precise_253));
        uint fxo_expr_8 = asuint(fxo_ssa_253_0).w;
        uint4 fxo_ssa_263_0 = asuint((max(asfloat(uint4(fxo_expr_8, fxo_expr_8, fxo_expr_8, fxo_expr_8)), (0.0f).xxxx)));
        uint fxo_tmp_expr_s30 = asuint(fxo_tmp_ssa_s25).x;
        uint4 fxo_tmp_ssa_s31 = asuint(((1.0f / asfloat(uint4(fxo_tmp_expr_s30, fxo_tmp_expr_s30, fxo_tmp_expr_s30, fxo_tmp_expr_s30)))));
        precise float4 fxo_precise_275 = saturate((asfloat(uint4(fxo_ssa_263_0.w, fxo_ssa_263_0.w, fxo_ssa_263_0.w, fxo_ssa_263_0.w)) * asfloat(uint4(fxo_tmp_ssa_s31.x, fxo_tmp_ssa_s31.x, fxo_tmp_ssa_s31.x, fxo_tmp_ssa_s31.x))));
        uint4 fxo_ssa_275_0 = asuint((fxo_precise_275));
        precise float4 fxo_precise_282 = ((-asfloat(uint4(asuint(fxo_ssa_275_0).x, asuint(fxo_ssa_275_0).x, asuint(fxo_ssa_275_0).x, asuint(fxo_ssa_275_0).x))) + (1.0f).xxxx);
        uint4 fxo_ssa_282_0 = asuint((fxo_precise_282));
        uint fxo_expr_10 = fxo_tmp_ssa_s6.z;
        uint4 fxo_expr_11 = uint4(fxo_expr_10, fxo_expr_10, fxo_expr_10, fxo_expr_10);
        int4 fxo_expr_12 = (fxo_expr_11 * (747796405u).xxxx);
        int4 fxo_expr_13 = (fxo_expr_12 + (2891336453u).xxxx);
        uint4 fxo_ssa_299_0 = (uint4(fxo_expr_13.x, fxo_expr_13.x, fxo_expr_13.x, fxo_expr_13.x) >> ((28u).xxxx & 31u));
        uint fxo_expr_14 = fxo_tmp_ssa_s6.z;
        uint4 fxo_expr_15 = uint4(fxo_expr_14, fxo_expr_14, fxo_expr_14, fxo_expr_14);
        int4 fxo_expr_16 = (fxo_expr_15 * (747796405u).xxxx);
        int4 fxo_expr_17 = (fxo_expr_16 + (2891336453u).xxxx);
        uint fxo_expr_18 = fxo_ssa_299_0.z;
        uint4 fxo_expr_19 = uint4(fxo_expr_18, fxo_expr_18, fxo_expr_18, fxo_expr_18);
        uint4 fxo_expr_20 = (fxo_expr_19 + (4u).xxxx);
        uint4 fxo_ssa_313_0 = (uint4(fxo_expr_17.x, fxo_expr_17.x, fxo_expr_17.x, fxo_expr_17.x) >> (uint4(asint(fxo_expr_20).z, asint(fxo_expr_20).z, asint(fxo_expr_20).z, asint(fxo_expr_20).z) & 31u));
        uint fxo_expr_21 = fxo_tmp_ssa_s6.z;
        uint4 fxo_expr_22 = uint4(fxo_expr_21, fxo_expr_21, fxo_expr_21, fxo_expr_21);
        int4 fxo_expr_23 = (fxo_expr_22 * (747796405u).xxxx);
        int4 fxo_expr_24 = (fxo_expr_23 + (2891336453u).xxxx);
        uint4 fxo_expr_25 = uint4(fxo_expr_24.x, fxo_expr_24.x, fxo_expr_24.x, fxo_expr_24.x);
        uint fxo_expr_26 = fxo_ssa_313_0.z;
        uint4 fxo_expr_27 = uint4(fxo_expr_26, fxo_expr_26, fxo_expr_26, fxo_expr_26);
        uint4 fxo_expr_28 = (asuint(fxo_expr_25) ^ asuint(fxo_expr_27));
        uint4 fxo_expr_29 = uint4(fxo_expr_28.x, fxo_expr_28.x, fxo_expr_28.x, fxo_expr_28.x);
        uint4 fxo_expr_30 = (fxo_expr_29 * asuint((5.638329e-29f).xxxx));
        uint4 fxo_ssa_335_0 = (uint4(fxo_expr_30.x, fxo_expr_30.x, fxo_expr_30.x, fxo_expr_30.x) >> ((22u).xxxx & 31u));
        uint4 fxo_expr_31 = uint4(fxo_expr_28.x, fxo_expr_28.x, fxo_expr_28.x, fxo_expr_28.x);
        uint4 fxo_expr_32 = (fxo_expr_31 * asuint((5.638329e-29f).xxxx));
        uint4 fxo_expr_33 = uint4(fxo_expr_32.x, fxo_expr_32.x, fxo_expr_32.x, fxo_expr_32.x);
        uint fxo_expr_34 = fxo_ssa_335_0.z;
        uint4 fxo_expr_35 = uint4(fxo_expr_34, fxo_expr_34, fxo_expr_34, fxo_expr_34);
        uint4 fxo_expr_36 = (asuint(fxo_expr_33) ^ asuint(fxo_expr_35));
        uint fxo_expr_37 = fxo_tmp_ssa_s4.y;
        uint4 fxo_expr_38 = uint4(fxo_expr_37, fxo_expr_37, fxo_expr_37, fxo_expr_37);
        uint4 fxo_expr_39 = (fxo_expr_38 & uint4(1048575u, 4293918720u, 0u, 0u));
        uint4 fxo_expr_40 = uint4(fxo_expr_36.x, fxo_expr_36.x, fxo_expr_36.x, fxo_expr_36.x);
        uint4 fxo_expr_41 = uint4(fxo_expr_39.y, fxo_expr_39.y, fxo_expr_39.y, fxo_expr_39.y);
        uint4 fxo_expr_42 = (fxo_expr_40 + fxo_expr_41);
        int4 fxo_expr_43 = asint(fxo_expr_42);
        uint4 fxo_expr_44 = uint4(fxo_expr_43.x, fxo_expr_43.x, fxo_expr_43.x, fxo_expr_43.x);
        int4 fxo_expr_45 = (fxo_expr_44 * (747796405u).xxxx);
        int4 fxo_expr_46 = (fxo_expr_45 + (2891336453u).xxxx);
        uint4 fxo_ssa_365_0 = (uint4(fxo_expr_46.x, fxo_expr_46.x, fxo_expr_46.x, fxo_expr_46.x) >> ((28u).xxxx & 31u));
        int4 fxo_expr_47 = asint(fxo_expr_42);
        uint4 fxo_expr_48 = uint4(fxo_expr_47.x, fxo_expr_47.x, fxo_expr_47.x, fxo_expr_47.x);
        int4 fxo_expr_49 = (fxo_expr_48 * (747796405u).xxxx);
        int4 fxo_expr_50 = (fxo_expr_49 + (2891336453u).xxxx);
        uint fxo_expr_51 = fxo_ssa_365_0.y;
        uint4 fxo_expr_52 = uint4(fxo_expr_51, fxo_expr_51, fxo_expr_51, fxo_expr_51);
        uint4 fxo_expr_53 = (fxo_expr_52 + (4u).xxxx);
        uint4 fxo_ssa_379_0 = (uint4(fxo_expr_50.x, fxo_expr_50.x, fxo_expr_50.x, fxo_expr_50.x) >> (uint4(asint(fxo_expr_53).y, asint(fxo_expr_53).y, asint(fxo_expr_53).y, asint(fxo_expr_53).y) & 31u));
        int4 fxo_expr_54 = asint(fxo_expr_42);
        uint4 fxo_expr_55 = uint4(fxo_expr_54.x, fxo_expr_54.x, fxo_expr_54.x, fxo_expr_54.x);
        int4 fxo_expr_56 = (fxo_expr_55 * (747796405u).xxxx);
        int4 fxo_expr_57 = (fxo_expr_56 + (2891336453u).xxxx);
        uint4 fxo_expr_58 = uint4(fxo_expr_57.x, fxo_expr_57.x, fxo_expr_57.x, fxo_expr_57.x);
        uint fxo_expr_59 = fxo_ssa_379_0.y;
        uint4 fxo_expr_60 = uint4(fxo_expr_59, fxo_expr_59, fxo_expr_59, fxo_expr_59);
        uint4 fxo_expr_61 = (asuint(fxo_expr_58) ^ asuint(fxo_expr_60));
        uint4 fxo_expr_62 = uint4(fxo_expr_61.x, fxo_expr_61.x, fxo_expr_61.x, fxo_expr_61.x);
        uint4 fxo_expr_63 = (fxo_expr_62 * asuint((5.638329e-29f).xxxx));
        uint4 fxo_ssa_401_0 = (uint4(fxo_expr_63.x, fxo_expr_63.x, fxo_expr_63.x, fxo_expr_63.x) >> ((22u).xxxx & 31u));
        uint4 fxo_expr_64 = uint4(fxo_expr_61.x, fxo_expr_61.x, fxo_expr_61.x, fxo_expr_61.x);
        uint4 fxo_expr_65 = (fxo_expr_64 * asuint((5.638329e-29f).xxxx));
        r0.x = fxo_tmp_ssa_s1.x;
        r0.y = fxo_tmp_ssa_s23.y;
        r0.z = fxo_tmp_ssa_s6.z;
        r0.w = fxo_ssa_263_0.w;
        r1.x = (uint4(fxo_expr_61.x, fxo_expr_61.x, fxo_expr_61.x, fxo_expr_61.x) * asuint((5.638329e-29f).xxxx)).x;
        r1.y = (asuint(uint4(fxo_expr_65.x, fxo_expr_65.x, fxo_expr_65.x, fxo_expr_65.x)) ^ asuint(uint4(fxo_ssa_401_0.y, fxo_ssa_401_0.y, fxo_ssa_401_0.y, fxo_ssa_401_0.y))).y;
        r1.z = fxo_ssa_335_0.z;
        r1.w = fxo_tmp_ssa_s7.w;
        r2.xyz = fxo_tmp_ssa_s17.xyz;
        r2.w = fxo_tmp_ssa_s9.w;
        r3.x = asuint(fxo_ssa_282_0).x;
    }
    if (asuint((asuint(float4(g_additionalStageDissolveFactor, asfloat((g_useLifetimeForDissolve) ? 0xffffffffu : 0u), asfloat((g_useLifetimeUVOffsetForDissolve) ? 0xffffffffu : 0u), asfloat((g_useSizeTimeline) ? 0xffffffffu : 0u)).wwww)).x) != 0u) {
        precise float4 fxo_tmp_precise_s498 = mad(asfloat(r3.xxxx), (0.984375f).xxxx, (0.0078125f).xxxx);
        uint4 fxo_tmp_ssa_s499 = asuint((fxo_tmp_precise_s498));
        r4.x = fxo_tmp_ssa_s499.x;
        r4.y = asuint(((0.5f).xxxx)).y;
        r4.z = asuint((float4(asfloat((g_useDitherOverLifetime) ? 0xffffffffu : 0u), asfloat((g_useGradient) ? 0xffffffffu : 0u), asfloat((g_useTemperatureGradient) ? 0xffffffffu : 0u), g_sizeOverLifetime).wwww)).z;
        r1.w = asuint((g_particleCurves.SampleLevel(SS_FILTER_LINEAR_ADDRESS_CLAMP_shared, asfloat(r4.xyzx).xyz, (0.0f).xxxx.x).yzwx)).w;
        precise float4 fxo_tmp_precise_s500 = (asfloat(r0.zzzz) * asfloat(r1.wwww));
        uint4 fxo_tmp_ssa_s501 = asuint((fxo_tmp_precise_s500));
        r0.z = fxo_tmp_ssa_s501.z;
    }
    if (asuint((asuint(float4(asfloat(g_fieldOffsets[0][0]), asfloat(g_fieldOffsets[0][1]), asfloat(g_fieldOffsets[0][2]), asfloat(g_fieldOffsets[0][3])).wwww)).x) != 0u) {
        r1.w = (((r0.xxxx * asuint(float4(asfloat(g_particleStride), asfloat(g_systemGpuId), asfloat(g_particleBufferCapacity), asfloat((g_physicalBaseEffect) ? 0xffffffffu : 0u)).xxxx)) + asuint(float4(asfloat(g_fieldOffsets[0][0]), asfloat(g_fieldOffsets[0][1]), asfloat(g_fieldOffsets[0][2]), asfloat(g_fieldOffsets[0][3])).wwww))).w;
        r4.xy = asuint((asfloat(g_particlesStatic.Load4(asuint(r1.wwww).x)).xyxx)).xy;
        r4.zw = (r4.xxxx >> (uint4(0u, 0u, 17u, 6u) & 31u)).zw;
        r4.zw = ((r4.zzzw & uint4(0u, 0u, 32752u, 32752u))).zw;
        r5.xy = asuint((float4(f16tof32(asuint(r4.zwzz).x), f16tof32(asuint(r4.zwzz).y), f16tof32(asuint(r4.zwzz).z), f16tof32(asuint(r4.zwzz).w)))).xy;
        r1.w = ((uint4)((asuint((0u).xxxx) & ~(((0xffffffffu >> ((32u - min(asuint((10u).xxxx), 32u)) & 31u)) & ((0u).xxxx - uint4(min(asuint((10u).xxxx), 32u) != 0u))) << (asuint((5u).xxxx) & 31u))) | ((asuint(r4.xxxx) << (asuint((5u).xxxx) & 31u)) & (((0xffffffffu >> ((32u - min(asuint((10u).xxxx), 32u)) & 31u)) & ((0u).xxxx - uint4(min(asuint((10u).xxxx), 32u) != 0u))) << (asuint((5u).xxxx) & 31u))))).w;
        r5.z = asuint((float4(f16tof32(asuint(r1.wwww).x), f16tof32(asuint(r1.wwww).y), f16tof32(asuint(r1.wwww).z), f16tof32(asuint(r1.wwww).w)))).z;
        precise float4 fxo_tmp_precise_s502 = mad(asfloat(r5.xxyz), float4(2.0f, 0.0f, 2.0f, 2.0f), float4(-1.0f, 0.0f, -1.0f, -1.0f));
        uint4 fxo_tmp_ssa_s503 = asuint((fxo_tmp_precise_s502));
        r4.xzw = fxo_tmp_ssa_s503.xzw;
        precise float4 fxo_tmp_precise_s504 = (asfloat(r4.yyyy) * (3.1415927f).xxxx);
        uint4 fxo_tmp_ssa_s505 = asuint((fxo_tmp_precise_s504));
        r1.w = fxo_tmp_ssa_s505.w;
        r5.x = asuint((sin(asfloat(r1.wwww)))).x;
        r6.x = asuint((cos(asfloat(r1.wwww)))).x;
        precise float4 fxo_tmp_precise_s506 = (asfloat(r4.xzwx) * asfloat(r5.xxxx));
        uint4 fxo_tmp_ssa_s507 = asuint((fxo_tmp_precise_s506));
        r4.xyz = fxo_tmp_ssa_s507.xyz;
        r4.w = r6.xxxx.w;
    }
    else {
        if (asuint((asuint(float4(asfloat((g_rotate) ? 0xffffffffu : 0u), asfloat((g_useRandomGradient) ? 0xffffffffu : 0u), g_randomGradientColor, 0.0f).xxxx)).x) != 0u) {
            precise float4 fxo_tmp_precise_s508 = mad(asfloat(r0.yyyy), (0.024420027f).xxxx, (-asfloat(r0.wwww)));
            uint4 fxo_tmp_ssa_s509 = asuint((fxo_tmp_precise_s508));
            r0.y = fxo_tmp_ssa_s509.y;
            r1.xz = (asint((r1.yyyy + uint4(1u, 0u, 2u, 0u)))).xz;
            r5.xyzw = (((r1.yxzy * uint4(1664525u, 1664525u, 1664525u, 747796405u)) + uint4(1013904223u, 1013904223u, 1013904223u, 2891336453u))).xyzw;
            r6.x = (((r5.yyyy * r5.zzzz) + r5.xxxx)).x;
            r6.y = (((r5.zzzz * r6.xxxx) + r5.yyyy)).y;
            r6.z = (((r6.xxxx * r6.yyyy) + r5.zzzz)).z;
            r5.xyz = (r6.xyzx >> (uint4(16u, 16u, 16u, 0u) & 31u)).xyz;
            r5.xyz = ((uint4)((asuint(r5.xyzx) ^ asuint(r6.xyzx)))).xyz;
            r6.x = (((r5.yyyy * r5.zzzz) + r5.xxxx)).x;
            r6.y = (((r5.zzzz * r6.xxxx) + r5.yyyy)).y;
            r6.z = (((r6.xxxx * r6.yyyy) + r5.zzzz)).z;
            r5.xyz = (r6.xyzx >> (uint4(9u, 9u, 9u, 0u) & 31u)).xyz;
            r5.xyz = (asint((r5.xyzx + uint4(1065353216u, 1065353216u, 1065353216u, 0u)))).xyz;
            precise float4 fxo_tmp_precise_s510 = (asfloat(r5.xyzx) + float4(-1.0f, -1.0f, -1.0f, 0.0f));
            uint4 fxo_tmp_ssa_s511 = asuint((fxo_tmp_precise_s510));
            r5.xyz = fxo_tmp_ssa_s511.xyz;
            r5.xyz = asuint((asuint(float4(asfloat((g_randomAngle) ? 0xffffffffu : 0u), asfloat((g_randomAxis) ? 0xffffffffu : 0u), 0.0f, 0.0f).yyyy) != 0u ? asfloat(r5.xyzx) : float4(g_rotationParams0.x, g_rotationParams0.y, g_rotationParams0.z, g_rotationParams0.w).xyzx)).xyz;
            r0.w = asuint((dot(asfloat(r5.xyzx).xyz, asfloat(r5.xyzx).xyz).xxxx)).w;
            r1.w = asuint((asfloat(((asfloat(r0.wwww) == (0.0f).xxxx)) ? 0xffffffffu : 0u))).w;
            r0.w = asuint((rsqrt(asfloat(r0.wwww)))).w;
            precise float4 fxo_tmp_precise_s512 = (asfloat(r0.wwww) * asfloat(r5.xyzx));
            uint4 fxo_tmp_ssa_s513 = asuint((fxo_tmp_precise_s512));
            r5.xyz = fxo_tmp_ssa_s513.xyz;
            r5.xyz = asuint((asuint(asfloat(r1.wwww)) != 0u ? float4(0.0f, 0.0f, 0.0f, 0.0f) : asfloat(r5.xyzx))).xyz;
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
            precise float4 fxo_tmp_precise_s514 = (asfloat(r1.wwww) + (-1.0f).xxxx);
            uint4 fxo_tmp_ssa_s515 = asuint((fxo_tmp_precise_s514));
            r1.w = fxo_tmp_ssa_s515.w;
            precise float4 fxo_tmp_expr_s516 = float4(g_rotationParams2.x, g_rotationParams2.y, g_rotationParams2.z, g_rotationParams2.w);
            precise float4 fxo_tmp_precise_s517 = ((-fxo_tmp_expr_s516.xxxx) + fxo_tmp_expr_s516.yyyy);
            uint4 fxo_tmp_ssa_s518 = asuint((fxo_tmp_precise_s517));
            r3.w = fxo_tmp_ssa_s518.w;
            precise float4 fxo_tmp_precise_s519 = mad(asfloat(r1.wwww), asfloat(r3.wwww), float4(g_rotationParams2.x, g_rotationParams2.y, g_rotationParams2.z, g_rotationParams2.w).xxxx);
            uint4 fxo_tmp_ssa_s520 = asuint((fxo_tmp_precise_s519));
            r1.w = fxo_tmp_ssa_s520.w;
            r0.w = (((r0.wwww * (747796405u).xxxx) + (2891336453u).xxxx)).w;
            r3.w = (r0.wwww >> ((28u).xxxx & 31u)).w;
            r3.w = (asint((r3.wwww + (4u).xxxx))).w;
            r3.w = (r0.wwww >> (r3.wwww & 31u)).w;
            r0.w = ((uint4)((asuint(r0.wwww) ^ asuint(r3.wwww)))).w;
            r0.w = ((r0.wwww * asuint((5.638329e-29f).xxxx))).w;
            r3.w = (r0.wwww >> ((22u).xxxx & 31u)).w;
            r1.y = ((uint4)((asuint(r0.wwww) ^ asuint(r3.wwww)))).y;
            r0.w = (r1.yyyy >> ((9u).xxxx & 31u)).w;
            r0.w = (asint((r0.wwww + (1065353216u).xxxx))).w;
            precise float4 fxo_tmp_precise_s521 = (asfloat(r0.wwww) + (-1.0f).xxxx);
            uint4 fxo_tmp_ssa_s522 = asuint((fxo_tmp_precise_s521));
            r0.w = fxo_tmp_ssa_s522.w;
            precise float4 fxo_tmp_precise_s523 = (asfloat(r0.wwww) * (6.2831855f).xxxx);
            uint4 fxo_tmp_ssa_s524 = asuint((fxo_tmp_precise_s523));
            r3.w = fxo_tmp_ssa_s524.w;
            precise float4 fxo_tmp_expr_s525 = float4(g_rotationParams1.x, g_rotationParams1.y, g_rotationParams1.z, g_rotationParams1.w);
            precise float4 fxo_tmp_precise_s526 = ((-fxo_tmp_expr_s525.xxxx) + fxo_tmp_expr_s525.yyyy);
            uint4 fxo_tmp_ssa_s527 = asuint((fxo_tmp_precise_s526));
            r5.w = fxo_tmp_ssa_s527.w;
            precise float4 fxo_tmp_precise_s528 = mad(asfloat(r0.wwww), asfloat(r5.wwww), float4(g_rotationParams1.x, g_rotationParams1.y, g_rotationParams1.z, g_rotationParams1.w).xxxx);
            uint4 fxo_tmp_ssa_s529 = asuint((fxo_tmp_precise_s528));
            r0.w = fxo_tmp_ssa_s529.w;
            precise float4 fxo_tmp_precise_s530 = (asfloat(r0.wwww) * (0.017453292f).xxxx);
            uint4 fxo_tmp_ssa_s531 = asuint((fxo_tmp_precise_s530));
            r0.w = fxo_tmp_ssa_s531.w;
            r0.w = asuint((asuint(float4(asfloat((g_randomAngle) ? 0xffffffffu : 0u), asfloat((g_randomAxis) ? 0xffffffffu : 0u), 0.0f, 0.0f).xxxx) != 0u ? asfloat(r3.wwww) : asfloat(r0.wwww))).w;
            precise float4 fxo_tmp_precise_s532 = mad(asfloat(r1.wwww), asfloat(r0.yyyy), asfloat(r0.wwww));
            uint4 fxo_tmp_ssa_s533 = asuint((fxo_tmp_precise_s532));
            r0.y = fxo_tmp_ssa_s533.y;
            precise float4 fxo_tmp_precise_s534 = (asfloat(r0.yyyy) * (0.5f).xxxx);
            uint4 fxo_tmp_ssa_s535 = asuint((fxo_tmp_precise_s534));
            r0.y = fxo_tmp_ssa_s535.y;
            r6.x = asuint((sin(asfloat(r0.yyyy)))).x;
            r7.x = asuint((cos(asfloat(r0.yyyy)))).x;
            precise float4 fxo_tmp_precise_s536 = (asfloat(r5.xyzx) * asfloat(r6.xxxx));
            uint4 fxo_tmp_ssa_s537 = asuint((fxo_tmp_precise_s536));
            r4.xyz = fxo_tmp_ssa_s537.xyz;
            r4.w = r7.xxxx.w;
        }
        else {
            r4.xyzw = asuint((float4(0.0f, 0.0f, 0.0f, 1.0f))).xyzw;
        }
    }
    if (asuint((asuint(float4(asfloat((g_useDitherOverLifetime) ? 0xffffffffu : 0u), asfloat((g_useGradient) ? 0xffffffffu : 0u), asfloat((g_useTemperatureGradient) ? 0xffffffffu : 0u), g_sizeOverLifetime).yyyy)).x) != 0u) {
        r3.y = asuint(((0.5f).xxxx)).y;
        r3.z = asuint((float4(g_ditheringOverLifetime, g_colorOverLifetime, g_colorOverTemperature, 0.0f).yyyy)).z;
        r5.xyzw = asuint((g_particleGradients.SampleLevel(SS_FILTER_AUTO_ADDRESS_CLAMP_shared, asfloat(r3.xyzx).xyz, (0.0f).xxxx.x).xyzw)).xyzw;
    }
    else {
        r5.xyzw = asuint((float4(1.0f, 1.0f, 1.0f, 1.0f))).xyzw;
    }
    if (asuint((asuint(float4(asfloat((g_useDitherOverLifetime) ? 0xffffffffu : 0u), asfloat((g_useGradient) ? 0xffffffffu : 0u), asfloat((g_useTemperatureGradient) ? 0xffffffffu : 0u), g_sizeOverLifetime).zzzz)).x) != 0u) {
        r0.y = asuint((asfloat(((asuint((0u).xxxx) < asuint(asuint(float4(asfloat(g_fieldOffsets[3][0]), asfloat(g_fieldOffsets[3][1]), asfloat(g_fieldOffsets[3][2]), asfloat(g_fieldOffsets[3][3])).xxxx)))) ? 0xffffffffu : 0u))).y;
        r0.x = (((r0.xxxx * asuint(float4(asfloat(g_particleStride), asfloat(g_systemGpuId), asfloat(g_particleBufferCapacity), asfloat((g_physicalBaseEffect) ? 0xffffffffu : 0u)).xxxx)) + asuint(float4(asfloat(g_fieldOffsets[3][0]), asfloat(g_fieldOffsets[3][1]), asfloat(g_fieldOffsets[3][2]), asfloat(g_fieldOffsets[3][3])).xxxx))).x;
        r0.x = asuint((asfloat(g_particlesStatic.Load4(asuint(r0.xxxx).x)).xxxx)).x;
        r6.x = ((r0.xxxx & r0.yyyy)).x;
        r6.y = asuint(((0.5f).xxxx)).y;
        r6.z = asuint((float4(g_ditheringOverLifetime, g_colorOverLifetime, g_colorOverTemperature, 0.0f).zzzz)).z;
        r6.xyzw = asuint((g_particleGradients.SampleLevel(SS_FILTER_AUTO_ADDRESS_CLAMP_shared, asfloat(r6.xyzx).xyz, (0.0f).xxxx.x).xyzw)).xyzw;
        precise float4 fxo_tmp_precise_s538 = (asfloat(r5) * asfloat(r6));
        r5.xyzw = asuint((fxo_tmp_precise_s538)).xyzw;
    }
    if (asuint((asuint(float4(asfloat((g_rotate) ? 0xffffffffu : 0u), asfloat((g_useRandomGradient) ? 0xffffffffu : 0u), g_randomGradientColor, 0.0f).yyyy)).x) != 0u) {
        r0.x = (((r1.yyyy * (747796405u).xxxx) + (2891336453u).xxxx)).x;
        r0.y = (r0.xxxx >> ((28u).xxxx & 31u)).y;
        r0.y = (asint((r0.yyyy + (4u).xxxx))).y;
        r0.y = (r0.xxxx >> (r0.yyyy & 31u)).y;
        r0.x = ((uint4)((asuint(r0.xxxx) ^ asuint(r0.yyyy)))).x;
        r0.x = ((r0.xxxx * asuint((5.638329e-29f).xxxx))).x;
        r0.y = (r0.xxxx >> ((22u).xxxx & 31u)).y;
        r0.x = ((uint4)((asuint(r0.xxxx) ^ asuint(r0.yyyy)))).x;
        r0.x = (r0.xxxx >> ((9u).xxxx & 31u)).x;
        r0.x = (asint((r0.xxxx + (1065353216u).xxxx))).x;
        precise float4 fxo_tmp_precise_s539 = (asfloat(r0.xxxx) + (-1.0f).xxxx);
        uint4 fxo_tmp_ssa_s540 = asuint((fxo_tmp_precise_s539));
        r6.x = fxo_tmp_ssa_s540.x;
        r6.y = asuint(((0.5f).xxxx)).y;
        r6.z = asuint((float4(asfloat((g_rotate) ? 0xffffffffu : 0u), asfloat((g_useRandomGradient) ? 0xffffffffu : 0u), g_randomGradientColor, 0.0f).zzzz)).z;
        r6.xyzw = asuint((g_particleGradients.SampleLevel(SS_FILTER_AUTO_ADDRESS_CLAMP_shared, asfloat(r6.xyzx).xyz, (0.0f).xxxx.x).xyzw)).xyzw;
        precise float4 fxo_tmp_precise_s541 = (asfloat(r5) * asfloat(r6));
        r5.xyzw = asuint((fxo_tmp_precise_s541)).xyzw;
    }
    if (asuint((asuint(float4(asfloat((g_useDitherOverLifetime) ? 0xffffffffu : 0u), asfloat((g_useGradient) ? 0xffffffffu : 0u), asfloat((g_useTemperatureGradient) ? 0xffffffffu : 0u), g_sizeOverLifetime).xxxx)).x) != 0u) {
        precise float4 fxo_tmp_precise_s542 = mad(asfloat(r3.xxxx), (0.984375f).xxxx, (0.0078125f).xxxx);
        uint4 fxo_tmp_ssa_s543 = asuint((fxo_tmp_precise_s542));
        r6.x = fxo_tmp_ssa_s543.x;
        r6.y = asuint(((0.5f).xxxx)).y;
        r6.z = asuint((float4(g_ditheringOverLifetime, g_colorOverLifetime, g_colorOverTemperature, 0.0f).xxxx)).z;
        r2.w = asuint((g_particleCurves.SampleLevel(SS_FILTER_LINEAR_ADDRESS_CLAMP_shared, asfloat(r6.xyzx).xyz, (0.0f).xxxx.x).yzwx)).w;
    }
    else {
        r2.w = asuint(((1.0f).xxxx)).w;
    }
    precise float4 fxo_tmp_precise_s75 = ((-asfloat(r2.xyxz)) + float4(g_cameraPos.x, g_cameraPos.y, g_cameraPos.z, g_cameraPos.w).xyxz);
    uint4 fxo_tmp_ssa_s76 = asuint((fxo_tmp_precise_s75));
    uint4 fxo_tmp_ssa_s77 = (asint((asuint(float4(asfloat(g_framesXY), g_arrayLength, g_parallax, g_UVscale).xxxx) + (4294967295u).xxxx)));
    uint4 fxo_tmp_ssa_s78 = asuint((float4(asint(asuint(float4(asfloat(g_framesXY), g_arrayLength, g_parallax, g_UVscale).xxxx)))));
    precise float4 fxo_tmp_precise_s79 = (float4(1.0f, 1.0f, 1.0f, 1.0f) / asfloat(uint4(fxo_tmp_ssa_s78.y, fxo_tmp_ssa_s78.y, fxo_tmp_ssa_s78.y, fxo_tmp_ssa_s78.y)));
    uint4 fxo_tmp_ssa_s80 = asuint((fxo_tmp_precise_s79));
    uint4 fxo_tmp_ssa_s81 = asuint((float4(asint(uint4(fxo_tmp_ssa_s77.w, fxo_tmp_ssa_s77.w, fxo_tmp_ssa_s77.w, fxo_tmp_ssa_s77.w)))));
    precise float4 fxo_tmp_precise_s82 = (float4(1.0f, 1.0f, 1.0f, 1.0f) / asfloat(uint4(fxo_tmp_ssa_s81.w, fxo_tmp_ssa_s81.w, fxo_tmp_ssa_s81.w, fxo_tmp_ssa_s81.w)));
    uint4 fxo_tmp_ssa_s83 = asuint((fxo_tmp_precise_s82));
    precise float4 fxo_tmp_precise_s84 = (float4(1.0f, 1.0f, 1.0f, 1.0f) / float4(asfloat(g_framesXY), g_arrayLength, g_parallax, g_UVscale).wwww);
    uint4 fxo_tmp_ssa_s85 = asuint((fxo_tmp_precise_s84));
    uint4 fxo_tmp_expr_s86 = asuint(fxo_tmp_ssa_s76);
    uint4 fxo_tmp_expr_s87 = uint4(fxo_tmp_expr_s86.x, fxo_tmp_expr_s86.y, fxo_tmp_expr_s86.w, fxo_tmp_expr_s86.x);
    float4 fxo_tmp_expr_s88 = asfloat(fxo_tmp_expr_s87);
    float4 fxo_tmp_expr_s89 = dot(fxo_tmp_expr_s88.xyz, fxo_tmp_expr_s88.xyz).xxxx;
    uint4 fxo_tmp_ssa_s90 = asuint((rsqrt(asfloat(uint4(asuint(fxo_tmp_expr_s89).x, asuint(fxo_tmp_expr_s89).x, asuint(fxo_tmp_expr_s89).x, asuint(fxo_tmp_expr_s89).x)))));
    precise float4 fxo_tmp_precise_s91 = (asfloat(uint4(asuint(fxo_tmp_ssa_s76).y, asuint(fxo_tmp_ssa_s76).w, asuint(fxo_tmp_ssa_s76).x, asuint(fxo_tmp_ssa_s76).y)) * asfloat(uint4(fxo_tmp_ssa_s90.x, fxo_tmp_ssa_s90.x, fxo_tmp_ssa_s90.x, fxo_tmp_ssa_s90.x)));
    uint4 fxo_tmp_ssa_s92 = asuint((fxo_tmp_precise_s91));
    precise float4 fxo_tmp_precise_s93 = (asfloat(r4.xzyx) * asfloat(uint4(asuint(fxo_tmp_ssa_s92).y, asuint(fxo_tmp_ssa_s92).x, asuint(fxo_tmp_ssa_s92).z, asuint(fxo_tmp_ssa_s92).y)));
    uint4 fxo_tmp_ssa_s94 = asuint((fxo_tmp_precise_s93));
    precise float4 fxo_tmp_precise_s95 = mad(asfloat(r4.zyxz), asfloat(uint4(asuint(fxo_tmp_ssa_s92).z, asuint(fxo_tmp_ssa_s92).y, asuint(fxo_tmp_ssa_s92).x, asuint(fxo_tmp_ssa_s92).z)), (-asfloat(uint4(asuint(fxo_tmp_ssa_s94).x, asuint(fxo_tmp_ssa_s94).y, asuint(fxo_tmp_ssa_s94).z, asuint(fxo_tmp_ssa_s94).x))));
    uint4 fxo_tmp_ssa_s96 = asuint((fxo_tmp_precise_s95));
    precise float4 fxo_tmp_precise_s97 = mad(asfloat(r4.wwww), asfloat(uint4(asuint(fxo_tmp_ssa_s92).x, asuint(fxo_tmp_ssa_s92).z, asuint(fxo_tmp_ssa_s92).y, asuint(fxo_tmp_ssa_s92).x)), asfloat(uint4(asuint(fxo_tmp_ssa_s96).x, asuint(fxo_tmp_ssa_s96).y, asuint(fxo_tmp_ssa_s96).z, asuint(fxo_tmp_ssa_s96).x)));
    uint4 fxo_tmp_ssa_s98 = asuint((fxo_tmp_precise_s97));
    precise float4 fxo_tmp_precise_s99 = (asfloat(r4.zyxz) * asfloat(uint4(asuint(fxo_tmp_ssa_s98).x, asuint(fxo_tmp_ssa_s98).y, asuint(fxo_tmp_ssa_s98).z, asuint(fxo_tmp_ssa_s98).x)));
    uint4 fxo_tmp_ssa_s100 = asuint((fxo_tmp_precise_s99));
    precise float4 fxo_tmp_precise_s101 = mad(asfloat(r4.yxzy), asfloat(uint4(asuint(fxo_tmp_ssa_s98).z, asuint(fxo_tmp_ssa_s98).x, asuint(fxo_tmp_ssa_s98).y, asuint(fxo_tmp_ssa_s98).z)), (-asfloat(uint4(asuint(fxo_tmp_ssa_s100).x, asuint(fxo_tmp_ssa_s100).y, asuint(fxo_tmp_ssa_s100).z, asuint(fxo_tmp_ssa_s100).x))));
    uint4 fxo_tmp_ssa_s102 = asuint((fxo_tmp_precise_s101));
    precise float4 fxo_tmp_precise_s103 = mad(asfloat(uint4(asuint(fxo_tmp_ssa_s102).x, asuint(fxo_tmp_ssa_s102).y, asuint(fxo_tmp_ssa_s102).z, asuint(fxo_tmp_ssa_s102).x)), float4(2.0f, 2.0f, 2.0f, 0.0f), asfloat(uint4(asuint(fxo_tmp_ssa_s92).z, asuint(fxo_tmp_ssa_s92).y, asuint(fxo_tmp_ssa_s92).x, asuint(fxo_tmp_ssa_s92).z)));
    uint4 fxo_tmp_ssa_s104 = asuint((fxo_tmp_precise_s103));
    precise float4 fxo_tmp_precise_s105 = (asfloat(uint4(asuint(fxo_tmp_ssa_s92).y, asuint(fxo_tmp_ssa_s92).z, asuint(fxo_tmp_ssa_s92).x, asuint(fxo_tmp_ssa_s92).y)) * float4(1.0f, 0.0f, 0.0f, 0.0f));
    uint4 fxo_tmp_ssa_s106 = asuint((fxo_tmp_precise_s105));
    precise float4 fxo_tmp_precise_s107 = mad(asfloat(uint4(asuint(fxo_tmp_ssa_s92).x, asuint(fxo_tmp_ssa_s92).y, asuint(fxo_tmp_ssa_s92).z, asuint(fxo_tmp_ssa_s92).x)), float4(0.0f, 0.0f, 1.0f, 0.0f), (-asfloat(uint4(asuint(fxo_tmp_ssa_s106).x, asuint(fxo_tmp_ssa_s106).y, asuint(fxo_tmp_ssa_s106).z, asuint(fxo_tmp_ssa_s106).x))));
    uint4 fxo_tmp_ssa_s108 = asuint((fxo_tmp_precise_s107));
    uint4 fxo_tmp_expr_s109 = asuint(fxo_tmp_ssa_s108);
    uint4 fxo_tmp_expr_s110 = uint4(fxo_tmp_expr_s109.x, fxo_tmp_expr_s109.z, fxo_tmp_expr_s109.x, fxo_tmp_expr_s109.x);
    float4 fxo_tmp_expr_s111 = asfloat(fxo_tmp_expr_s110);
    float4 fxo_tmp_expr_s112 = dot(fxo_tmp_expr_s111.xy, fxo_tmp_expr_s111.xy).xxxx;
    uint4 fxo_tmp_ssa_s113 = asuint((rsqrt(asfloat(uint4(asuint(fxo_tmp_expr_s112).w, asuint(fxo_tmp_expr_s112).w, asuint(fxo_tmp_expr_s112).w, asuint(fxo_tmp_expr_s112).w)))));
    precise float4 fxo_tmp_precise_s114 = (asfloat(uint4(fxo_tmp_ssa_s113.w, fxo_tmp_ssa_s113.w, fxo_tmp_ssa_s113.w, fxo_tmp_ssa_s113.w)) * asfloat(uint4(asuint(fxo_tmp_ssa_s108).x, asuint(fxo_tmp_ssa_s108).y, asuint(fxo_tmp_ssa_s108).z, asuint(fxo_tmp_ssa_s108).x)));
    uint4 fxo_tmp_ssa_s115 = asuint((fxo_tmp_precise_s114));
    precise float4 fxo_tmp_precise_s116 = (asfloat(uint4(asuint(fxo_tmp_ssa_s92).x, asuint(fxo_tmp_ssa_s92).y, asuint(fxo_tmp_ssa_s92).z, asuint(fxo_tmp_ssa_s92).x)) * asfloat(uint4(asuint(fxo_tmp_ssa_s115).z, asuint(fxo_tmp_ssa_s115).x, asuint(fxo_tmp_ssa_s115).y, asuint(fxo_tmp_ssa_s115).z)));
    uint4 fxo_tmp_ssa_s117 = asuint((fxo_tmp_precise_s116));
    precise float4 fxo_tmp_precise_s118 = mad(asfloat(uint4(asuint(fxo_tmp_ssa_s115).y, asuint(fxo_tmp_ssa_s115).z, asuint(fxo_tmp_ssa_s115).x, asuint(fxo_tmp_ssa_s115).y)), asfloat(uint4(asuint(fxo_tmp_ssa_s92).y, asuint(fxo_tmp_ssa_s92).z, asuint(fxo_tmp_ssa_s92).x, asuint(fxo_tmp_ssa_s92).y)), (-asfloat(uint4(asuint(fxo_tmp_ssa_s117).x, asuint(fxo_tmp_ssa_s117).y, asuint(fxo_tmp_ssa_s117).z, asuint(fxo_tmp_ssa_s117).x))));
    uint4 fxo_tmp_ssa_s119 = asuint((fxo_tmp_precise_s118));
    precise float4 fxo_tmp_precise_s120 = (asfloat(uint4(asuint(fxo_tmp_ssa_s119).x, asuint(fxo_tmp_ssa_s119).y, asuint(fxo_tmp_ssa_s119).z, asuint(fxo_tmp_ssa_s119).x)) * v0.yyyy);
    uint4 fxo_tmp_ssa_s121 = asuint((fxo_tmp_precise_s120));
    precise float4 fxo_tmp_precise_s122 = mad(asfloat(uint4(asuint(fxo_tmp_ssa_s115).x, asuint(fxo_tmp_ssa_s115).y, asuint(fxo_tmp_ssa_s115).z, asuint(fxo_tmp_ssa_s115).x)), v0.xxxx, asfloat(uint4(asuint(fxo_tmp_ssa_s121).x, asuint(fxo_tmp_ssa_s121).y, asuint(fxo_tmp_ssa_s121).z, asuint(fxo_tmp_ssa_s121).x)));
    uint4 fxo_tmp_ssa_s123 = asuint((fxo_tmp_precise_s122));
    precise float4 fxo_tmp_precise_s124 = ((-asfloat(uint4(asuint(fxo_tmp_ssa_s76).x, asuint(fxo_tmp_ssa_s76).y, asuint(fxo_tmp_ssa_s76).w, asuint(fxo_tmp_ssa_s76).x))) + asfloat(uint4(asuint(fxo_tmp_ssa_s123).x, asuint(fxo_tmp_ssa_s123).y, asuint(fxo_tmp_ssa_s123).z, asuint(fxo_tmp_ssa_s123).x)));
    uint4 fxo_tmp_ssa_s125 = asuint((fxo_tmp_precise_s124));
    precise float4 fxo_tmp_precise_s126 = (asfloat(r4.xyzx) * asfloat(uint4(asuint(fxo_tmp_ssa_s125).z, asuint(fxo_tmp_ssa_s125).x, asuint(fxo_tmp_ssa_s125).y, asuint(fxo_tmp_ssa_s125).z)));
    uint4 fxo_tmp_ssa_s127 = asuint((fxo_tmp_precise_s126));
    precise float4 fxo_tmp_precise_s128 = mad(asfloat(r4.zxyz), asfloat(uint4(asuint(fxo_tmp_ssa_s125).x, asuint(fxo_tmp_ssa_s125).y, asuint(fxo_tmp_ssa_s125).z, asuint(fxo_tmp_ssa_s125).x)), (-asfloat(uint4(asuint(fxo_tmp_ssa_s127).x, asuint(fxo_tmp_ssa_s127).y, asuint(fxo_tmp_ssa_s127).z, asuint(fxo_tmp_ssa_s127).x))));
    uint4 fxo_tmp_ssa_s129 = asuint((fxo_tmp_precise_s128));
    precise float4 fxo_tmp_precise_s130 = mad(asfloat(r4.wwww), asfloat(uint4(asuint(fxo_tmp_ssa_s125).y, asuint(fxo_tmp_ssa_s125).z, asuint(fxo_tmp_ssa_s125).x, asuint(fxo_tmp_ssa_s125).y)), asfloat(uint4(asuint(fxo_tmp_ssa_s129).x, asuint(fxo_tmp_ssa_s129).y, asuint(fxo_tmp_ssa_s129).z, asuint(fxo_tmp_ssa_s129).x)));
    uint4 fxo_tmp_ssa_s131 = asuint((fxo_tmp_precise_s130));
    precise float4 fxo_tmp_precise_s132 = (asfloat(r4.zxyz) * asfloat(uint4(asuint(fxo_tmp_ssa_s131).x, asuint(fxo_tmp_ssa_s131).y, asuint(fxo_tmp_ssa_s131).z, asuint(fxo_tmp_ssa_s131).x)));
    uint4 fxo_tmp_ssa_s133 = asuint((fxo_tmp_precise_s132));
    precise float4 fxo_tmp_precise_s134 = mad(asfloat(r4.yzxy), asfloat(uint4(asuint(fxo_tmp_ssa_s131).y, asuint(fxo_tmp_ssa_s131).z, asuint(fxo_tmp_ssa_s131).x, asuint(fxo_tmp_ssa_s131).y)), (-asfloat(uint4(asuint(fxo_tmp_ssa_s133).x, asuint(fxo_tmp_ssa_s133).y, asuint(fxo_tmp_ssa_s133).z, asuint(fxo_tmp_ssa_s133).x))));
    uint4 fxo_tmp_ssa_s135 = asuint((fxo_tmp_precise_s134));
    precise float4 fxo_tmp_precise_s136 = mad(asfloat(uint4(asuint(fxo_tmp_ssa_s135).x, asuint(fxo_tmp_ssa_s135).y, asuint(fxo_tmp_ssa_s135).z, asuint(fxo_tmp_ssa_s135).x)), float4(2.0f, 2.0f, 2.0f, 0.0f), asfloat(uint4(asuint(fxo_tmp_ssa_s125).x, asuint(fxo_tmp_ssa_s125).y, asuint(fxo_tmp_ssa_s125).z, asuint(fxo_tmp_ssa_s125).x)));
    uint4 fxo_tmp_ssa_s137 = asuint((fxo_tmp_precise_s136));
    uint4 fxo_tmp_expr_s138 = asuint(fxo_tmp_ssa_s104);
    uint4 fxo_tmp_expr_s139 = uint4(fxo_tmp_expr_s138.x, fxo_tmp_expr_s138.y, fxo_tmp_expr_s138.z, fxo_tmp_expr_s138.x);
    precise float4 fxo_tmp_expr_s140 = dot(float4(1.0f, 1.0f, 1.0f, 0.0f).xyz, abs(asfloat(fxo_tmp_expr_s139)).xyz).xxxx;
    precise float4 fxo_tmp_precise_s141 = (asfloat(fxo_tmp_expr_s139) / asfloat(uint4(asuint(fxo_tmp_expr_s140).w, asuint(fxo_tmp_expr_s140).w, asuint(fxo_tmp_expr_s140).w, asuint(fxo_tmp_expr_s140).w)));
    uint4 fxo_tmp_ssa_s142 = asuint((fxo_tmp_precise_s141));
    uint fxo_tmp_expr_s143 = asuint(fxo_tmp_ssa_s142).z;
    precise float4 fxo_tmp_precise_s144 = ((-abs(asfloat(uint4(asuint(fxo_tmp_ssa_s142).y, asuint(fxo_tmp_ssa_s142).y, asuint(fxo_tmp_ssa_s142).y, asuint(fxo_tmp_ssa_s142).x)))) + float4(0.0f, 0.0f, 1.0f, 1.0f));
    uint4 fxo_tmp_ssa_s145 = asuint((fxo_tmp_precise_s144));
    uint4 fxo_tmp_ssa_s146 = asuint((asfloat(((asfloat(uint4(asuint(fxo_tmp_ssa_s142).x, asuint(fxo_tmp_ssa_s142).y, asuint(fxo_tmp_ssa_s142).x, asuint(fxo_tmp_ssa_s142).x)) >= float4(0.0f, 0.0f, 0.0f, 0.0f))) ? 0xffffffffu : 0u)));
    uint fxo_tmp_expr_s147 = fxo_tmp_ssa_s146.x;
    uint4 fxo_tmp_expr_s148 = uint4(fxo_tmp_expr_s147, fxo_tmp_ssa_s146.y, fxo_tmp_expr_s147, fxo_tmp_expr_s147);
    precise float4 fxo_tmp_expr_s149 = (asuint(asfloat(fxo_tmp_expr_s148)) != 0u ? float4(1.0f, 1.0f, 0.0f, 0.0f) : float4(-1.0f, -1.0f, 0.0f, 0.0f));
    precise float4 fxo_tmp_precise_s150 = (asfloat(uint4(asuint(fxo_tmp_ssa_s145).z, asuint(fxo_tmp_ssa_s145).z, asuint(fxo_tmp_ssa_s145).z, asuint(fxo_tmp_ssa_s145).w)) * asfloat(uint4(asuint(fxo_tmp_expr_s149).x, asuint(fxo_tmp_expr_s149).x, asuint(fxo_tmp_expr_s149).x, asuint(fxo_tmp_expr_s149).y)));
    uint4 fxo_tmp_ssa_s151 = asuint((fxo_tmp_precise_s150));
    uint4 fxo_tmp_expr_s152 = uint4(fxo_tmp_expr_s143, fxo_tmp_expr_s143, fxo_tmp_expr_s143, fxo_tmp_expr_s143);
    bool4 fxo_tmp_expr_s153 = ((0.0f).xxxx >= asfloat(fxo_tmp_expr_s152));
    float4 fxo_tmp_expr_s154 = asfloat((fxo_tmp_expr_s153) ? 0xffffffffu : 0u);
    uint4 fxo_tmp_ssa_s155 = asuint((asuint(asfloat(uint4(asuint(fxo_tmp_expr_s154).w, asuint(fxo_tmp_expr_s154).w, asuint(fxo_tmp_expr_s154).w, asuint(fxo_tmp_expr_s154).w))) != 0u ? asfloat(uint4(asuint(fxo_tmp_ssa_s151).z, asuint(fxo_tmp_ssa_s151).w, asuint(fxo_tmp_ssa_s151).z, asuint(fxo_tmp_ssa_s151).z)) : asfloat(uint4(asuint(fxo_tmp_ssa_s142).x, asuint(fxo_tmp_ssa_s142).y, asuint(fxo_tmp_ssa_s142).x, asuint(fxo_tmp_ssa_s142).x))));
    precise float4 fxo_tmp_precise_s156 = mad(asfloat(uint4(fxo_tmp_ssa_s155.x, fxo_tmp_ssa_s155.y, fxo_tmp_ssa_s155.x, fxo_tmp_ssa_s155.x)), float4(0.5f, 0.5f, 0.0f, 0.0f), float4(0.5f, 0.5f, 0.0f, 0.0f));
    uint4 fxo_tmp_ssa_s157 = asuint((fxo_tmp_precise_s156));
    precise float4 fxo_tmp_precise_s158 = (asfloat(uint4(fxo_tmp_ssa_s81.w, fxo_tmp_ssa_s81.w, fxo_tmp_ssa_s81.w, fxo_tmp_ssa_s81.w)) * asfloat(uint4(asuint(fxo_tmp_ssa_s157).x, asuint(fxo_tmp_ssa_s157).y, asuint(fxo_tmp_ssa_s157).x, asuint(fxo_tmp_ssa_s157).x)));
    uint4 fxo_tmp_ssa_s159 = asuint((fxo_tmp_precise_s158));
    uint4 fxo_tmp_ssa_s160 = asuint((floor(asfloat(uint4(asuint(fxo_tmp_ssa_s159).y, asuint(fxo_tmp_ssa_s159).x, asuint(fxo_tmp_ssa_s159).y, asuint(fxo_tmp_ssa_s159).y)))));
    uint fxo_tmp_expr_s161 = asuint(fxo_tmp_ssa_s80).y;
    precise float4 fxo_tmp_precise_s162 = (asfloat(uint4(fxo_tmp_expr_s161, fxo_tmp_expr_s161, fxo_tmp_expr_s161, fxo_tmp_expr_s161)) * asfloat(uint4(fxo_tmp_ssa_s160.y, fxo_tmp_ssa_s160.y, fxo_tmp_ssa_s160.y, fxo_tmp_ssa_s160.x)));
    uint4 fxo_tmp_ssa_s163 = asuint((fxo_tmp_precise_s162));
    uint fxo_tmp_expr_s164 = asuint(fxo_tmp_ssa_s83).z;
    precise float4 fxo_tmp_precise_s165 = (asfloat(uint4(fxo_tmp_expr_s164, fxo_tmp_expr_s164, fxo_tmp_expr_s164, fxo_tmp_expr_s164)) * asfloat(uint4(fxo_tmp_ssa_s160.x, fxo_tmp_ssa_s160.x, fxo_tmp_ssa_s160.x, fxo_tmp_ssa_s160.y)));
    uint4 fxo_tmp_ssa_s166 = asuint((fxo_tmp_precise_s165));
    precise float4 fxo_tmp_precise_s167 = mad(asfloat(uint4(asuint(fxo_tmp_ssa_s166).z, asuint(fxo_tmp_ssa_s166).z, asuint(fxo_tmp_ssa_s166).z, asuint(fxo_tmp_ssa_s166).w)), float4(0.0f, 0.0f, 2.0f, 2.0f), float4(0.0f, 0.0f, -1.0f, -1.0f));
    uint4 fxo_tmp_ssa_s168 = asuint((fxo_tmp_precise_s167));
    uint4 fxo_tmp_expr_s169 = asuint(fxo_tmp_ssa_s168);
    uint4 fxo_tmp_expr_s170 = uint4(fxo_tmp_expr_s169.z, fxo_tmp_expr_s169.w, fxo_tmp_expr_s169.z, fxo_tmp_expr_s169.z);
    precise float4 fxo_tmp_expr_s171 = dot(float4(1.0f, 1.0f, 0.0f, 0.0f).xy, abs(asfloat(fxo_tmp_expr_s170)).xy).xxxx;
    precise float4 fxo_tmp_precise_s172 = ((-asfloat(uint4(asuint(fxo_tmp_expr_s171).w, asuint(fxo_tmp_expr_s171).w, asuint(fxo_tmp_expr_s171).w, asuint(fxo_tmp_expr_s171).w))) + (1.0f).xxxx);
    uint4 fxo_tmp_ssa_s173 = asuint((fxo_tmp_precise_s172));
    uint fxo_expr_91 = asuint(fxo_tmp_ssa_s173).x;
    precise float4 fxo_tmp_precise_s175 = ((-abs(asfloat(uint4(asuint(fxo_tmp_ssa_s168).w, asuint(fxo_tmp_ssa_s168).z, asuint(fxo_tmp_ssa_s168).w, asuint(fxo_tmp_ssa_s168).w)))) + float4(1.0f, 1.0f, 0.0f, 0.0f));
    uint4 fxo_tmp_ssa_s176 = asuint((fxo_tmp_precise_s175));
    uint4 fxo_tmp_ssa_s177 = asuint((asfloat(((asfloat(uint4(asuint(fxo_tmp_ssa_s168).z, asuint(fxo_tmp_ssa_s168).z, asuint(fxo_tmp_ssa_s168).z, asuint(fxo_tmp_ssa_s168).w)) >= float4(0.0f, 0.0f, 0.0f, 0.0f))) ? 0xffffffffu : 0u)));
    uint fxo_tmp_expr_s178 = fxo_tmp_ssa_s177.z;
    uint4 fxo_tmp_expr_s179 = uint4(fxo_tmp_expr_s178, fxo_tmp_expr_s178, fxo_tmp_expr_s178, fxo_tmp_ssa_s177.w);
    precise float4 fxo_tmp_expr_s180 = (asuint(asfloat(fxo_tmp_expr_s179)) != 0u ? float4(0.0f, 0.0f, 1.0f, 1.0f) : float4(0.0f, 0.0f, -1.0f, -1.0f));
    precise float4 fxo_tmp_precise_s181 = (asfloat(uint4(asuint(fxo_tmp_expr_s180).z, asuint(fxo_tmp_expr_s180).w, asuint(fxo_tmp_expr_s180).z, asuint(fxo_tmp_expr_s180).z)) * asfloat(uint4(asuint(fxo_tmp_ssa_s176).x, asuint(fxo_tmp_ssa_s176).y, asuint(fxo_tmp_ssa_s176).x, asuint(fxo_tmp_ssa_s176).x)));
    uint4 fxo_tmp_ssa_s182 = asuint((fxo_tmp_precise_s181));
    uint4 fxo_expr_95 = uint4(fxo_expr_91, fxo_expr_91, fxo_expr_91, fxo_expr_91);
    bool4 fxo_expr_96 = ((0.0f).xxxx >= asfloat(fxo_expr_95));
    float4 fxo_expr_97 = asfloat((fxo_expr_96) ? 0xffffffffu : 0u);
    if (VertexColorMode == 0 || VertexColorMode == 2 || VertexColorMode == 3) {
        uint4 fxo_ssa_1811_0 = asuint((asuint(asfloat(uint4(asuint(fxo_expr_97).w, asuint(fxo_expr_97).w, asuint(fxo_expr_97).w, asuint(fxo_expr_97).w))) != 0u ? asfloat(uint4(asuint(fxo_tmp_ssa_s182).x, asuint(fxo_tmp_ssa_s182).x, asuint(fxo_tmp_ssa_s182).y, asuint(fxo_tmp_ssa_s182).x)) : asfloat(uint4(asuint(fxo_tmp_ssa_s168).z, asuint(fxo_tmp_ssa_s168).z, asuint(fxo_tmp_ssa_s168).w, asuint(fxo_tmp_ssa_s168).z))));
        uint fxo_expr_98 = asuint(fxo_tmp_ssa_s173).x;
        uint4 fxo_expr_99 = uint4(fxo_expr_98, fxo_ssa_1811_0.y, fxo_ssa_1811_0.z, fxo_expr_98);
        float4 fxo_expr_100 = asfloat(fxo_expr_99);
        float4 fxo_expr_101 = dot(fxo_expr_100.xyz, fxo_expr_100.xyz).xxxx;
        uint4 fxo_ssa_1827_0 = asuint((rsqrt(asfloat(uint4(asuint(fxo_expr_101).w, asuint(fxo_expr_101).w, asuint(fxo_expr_101).w, asuint(fxo_expr_101).w)))));
        precise float4 fxo_precise_1832 = (asfloat(uint4(fxo_ssa_1827_0.w, fxo_ssa_1827_0.w, fxo_ssa_1827_0.w, fxo_ssa_1827_0.w)) * asfloat(uint4(asuint(fxo_tmp_ssa_s173).x, fxo_ssa_1811_0.y, fxo_ssa_1811_0.z, asuint(fxo_tmp_ssa_s173).x)));
        uint4 fxo_ssa_1832_0 = asuint((fxo_precise_1832));
        precise float4 fxo_tmp_precise_s193 = (asfloat(uint4(asuint(fxo_tmp_ssa_s76).w, asuint(fxo_tmp_ssa_s76).x, asuint(fxo_tmp_ssa_s76).y, asuint(fxo_tmp_ssa_s76).w)) * asfloat(r4.xyzx));
        uint4 fxo_tmp_ssa_s194 = asuint((fxo_tmp_precise_s193));
        precise float4 fxo_tmp_precise_s195 = mad(asfloat(r4.zxyz), asfloat(uint4(asuint(fxo_tmp_ssa_s76).x, asuint(fxo_tmp_ssa_s76).y, asuint(fxo_tmp_ssa_s76).w, asuint(fxo_tmp_ssa_s76).x)), (-asfloat(uint4(asuint(fxo_tmp_ssa_s194).x, asuint(fxo_tmp_ssa_s194).y, asuint(fxo_tmp_ssa_s194).z, asuint(fxo_tmp_ssa_s194).x))));
        uint4 fxo_tmp_ssa_s196 = asuint((fxo_tmp_precise_s195));
        precise float4 fxo_tmp_precise_s197 = mad(asfloat(r4.wwww), asfloat(uint4(asuint(fxo_tmp_ssa_s76).y, asuint(fxo_tmp_ssa_s76).w, asuint(fxo_tmp_ssa_s76).x, asuint(fxo_tmp_ssa_s76).y)), asfloat(uint4(asuint(fxo_tmp_ssa_s196).x, asuint(fxo_tmp_ssa_s196).y, asuint(fxo_tmp_ssa_s196).z, asuint(fxo_tmp_ssa_s196).x)));
        uint4 fxo_tmp_ssa_s198 = asuint((fxo_tmp_precise_s197));
        precise float4 fxo_tmp_precise_s199 = (asfloat(r4.zxyz) * asfloat(uint4(asuint(fxo_tmp_ssa_s198).x, asuint(fxo_tmp_ssa_s198).y, asuint(fxo_tmp_ssa_s198).z, asuint(fxo_tmp_ssa_s198).x)));
        uint4 fxo_tmp_ssa_s200 = asuint((fxo_tmp_precise_s199));
        precise float4 fxo_tmp_precise_s201 = mad(asfloat(r4.yzxy), asfloat(uint4(asuint(fxo_tmp_ssa_s198).y, asuint(fxo_tmp_ssa_s198).z, asuint(fxo_tmp_ssa_s198).x, asuint(fxo_tmp_ssa_s198).y)), (-asfloat(uint4(asuint(fxo_tmp_ssa_s200).x, asuint(fxo_tmp_ssa_s200).y, asuint(fxo_tmp_ssa_s200).z, asuint(fxo_tmp_ssa_s200).x))));
        uint4 fxo_tmp_ssa_s202 = asuint((fxo_tmp_precise_s201));
        precise float4 fxo_tmp_precise_s203 = mad(asfloat(uint4(asuint(fxo_tmp_ssa_s202).x, asuint(fxo_tmp_ssa_s202).y, asuint(fxo_tmp_ssa_s202).x, asuint(fxo_tmp_ssa_s202).z)), float4(2.0f, 2.0f, 0.0f, 2.0f), asfloat(uint4(asuint(fxo_tmp_ssa_s76).x, asuint(fxo_tmp_ssa_s76).y, asuint(fxo_tmp_ssa_s76).x, asuint(fxo_tmp_ssa_s76).w)));
        uint4 fxo_tmp_ssa_s204 = asuint((fxo_tmp_precise_s203));
        uint4 fxo_ssa_1894_0 = asuint((dot(asfloat(uint4(asuint(fxo_tmp_ssa_s137).y, asuint(fxo_tmp_ssa_s137).z, asuint(fxo_tmp_ssa_s137).x, asuint(fxo_tmp_ssa_s137).y)).xyz, asfloat(uint4(asuint(fxo_ssa_1832_0).x, asuint(fxo_ssa_1832_0).y, asuint(fxo_ssa_1832_0).z, asuint(fxo_ssa_1832_0).x)).xyz).xxxx));
        uint4 fxo_ssa_1901_0 = asuint((dot((-asfloat(uint4(asuint(fxo_tmp_ssa_s204).y, asuint(fxo_tmp_ssa_s204).w, asuint(fxo_tmp_ssa_s204).x, asuint(fxo_tmp_ssa_s204).y))).xyz, asfloat(uint4(asuint(fxo_ssa_1832_0).x, asuint(fxo_ssa_1832_0).y, asuint(fxo_ssa_1832_0).z, asuint(fxo_ssa_1832_0).x)).xyz).xxxx));
        precise float4 fxo_precise_1909 = (asfloat(uint4(fxo_ssa_1901_0.w, fxo_ssa_1901_0.w, fxo_ssa_1901_0.w, fxo_ssa_1901_0.w)) / asfloat(uint4(fxo_ssa_1894_0.z, fxo_ssa_1894_0.z, fxo_ssa_1894_0.z, fxo_ssa_1894_0.z)));
        uint4 fxo_ssa_1909_0 = asuint((fxo_precise_1909));
        precise float4 fxo_precise_1916 = mad(asfloat(uint4(asuint(fxo_tmp_ssa_s137).x, asuint(fxo_tmp_ssa_s137).y, asuint(fxo_tmp_ssa_s137).z, asuint(fxo_tmp_ssa_s137).x)), asfloat(uint4(asuint(fxo_ssa_1909_0).w, asuint(fxo_ssa_1909_0).w, asuint(fxo_ssa_1909_0).w, asuint(fxo_ssa_1909_0).w)), asfloat(uint4(asuint(fxo_tmp_ssa_s204).x, asuint(fxo_tmp_ssa_s204).y, asuint(fxo_tmp_ssa_s204).w, asuint(fxo_tmp_ssa_s204).x)));
        uint4 fxo_ssa_1916_0 = asuint((fxo_precise_1916));
        precise float4 fxo_precise_1925 = (asfloat(uint4(asuint(fxo_ssa_1832_0).z, asuint(fxo_ssa_1832_0).x, asuint(fxo_ssa_1832_0).y, asuint(fxo_ssa_1832_0).z)) * float4(1.0f, 0.0f, 0.0f, 0.0f));
        uint4 fxo_ssa_1925_0 = asuint((fxo_precise_1925));
        precise float4 fxo_precise_1935 = mad(asfloat(uint4(asuint(fxo_ssa_1832_0).x, asuint(fxo_ssa_1832_0).y, asuint(fxo_ssa_1832_0).z, asuint(fxo_ssa_1832_0).x)), float4(0.0f, 1.0f, 0.0f, 0.0f), (-asfloat(uint4(asuint(fxo_ssa_1925_0).x, asuint(fxo_ssa_1925_0).y, asuint(fxo_ssa_1925_0).z, asuint(fxo_ssa_1925_0).x))));
        uint4 fxo_ssa_1935_0 = asuint((fxo_precise_1935));
        precise float4 fxo_precise_1948 = (asfloat(uint4(asuint(fxo_ssa_1935_0).x, asuint(fxo_ssa_1935_0).y, asuint(fxo_ssa_1935_0).z, asuint(fxo_ssa_1935_0).x)) + float4(0.0f, -0.001f, 0.0f, 0.0f));
        uint4 fxo_ssa_1948_0 = asuint((fxo_precise_1948));
        uint4 fxo_expr_102 = asuint(fxo_ssa_1948_0);
        uint4 fxo_expr_103 = uint4(fxo_expr_102.x, fxo_expr_102.y, fxo_expr_102.x, fxo_expr_102.x);
        float4 fxo_expr_104 = asfloat(fxo_expr_103);
        float4 fxo_expr_105 = dot(fxo_expr_104.xy, fxo_expr_104.xy).xxxx;
        uint4 fxo_ssa_1965_0 = asuint((rsqrt(asfloat(uint4(asuint(fxo_expr_105).w, asuint(fxo_expr_105).w, asuint(fxo_expr_105).w, asuint(fxo_expr_105).w)))));
        precise float4 fxo_precise_1970 = (asfloat(uint4(fxo_ssa_1965_0.w, fxo_ssa_1965_0.w, fxo_ssa_1965_0.w, fxo_ssa_1965_0.w)) * asfloat(uint4(asuint(fxo_ssa_1948_0).x, asuint(fxo_ssa_1948_0).y, asuint(fxo_ssa_1948_0).z, asuint(fxo_ssa_1948_0).x)));
        uint4 fxo_ssa_1970_0 = asuint((fxo_precise_1970));
        precise float4 fxo_precise_1977 = (asfloat(uint4(asuint(fxo_ssa_1832_0).x, asuint(fxo_ssa_1832_0).y, asuint(fxo_ssa_1832_0).z, asuint(fxo_ssa_1832_0).x)) * asfloat(uint4(asuint(fxo_ssa_1970_0).x, asuint(fxo_ssa_1970_0).y, asuint(fxo_ssa_1970_0).z, asuint(fxo_ssa_1970_0).x)));
        uint4 fxo_ssa_1977_0 = asuint((fxo_precise_1977));
        precise float4 fxo_precise_1984 = mad(asfloat(uint4(asuint(fxo_ssa_1970_0).z, asuint(fxo_ssa_1970_0).x, asuint(fxo_ssa_1970_0).y, asuint(fxo_ssa_1970_0).z)), asfloat(uint4(asuint(fxo_ssa_1832_0).y, asuint(fxo_ssa_1832_0).z, asuint(fxo_ssa_1832_0).x, asuint(fxo_ssa_1832_0).y)), (-asfloat(uint4(asuint(fxo_ssa_1977_0).x, asuint(fxo_ssa_1977_0).y, asuint(fxo_ssa_1977_0).z, asuint(fxo_ssa_1977_0).x))));
        uint4 fxo_ssa_1984_0 = asuint((fxo_precise_1984));
        uint4 fxo_ssa_1994_0 = asuint((dot(asfloat(uint4(asuint(fxo_ssa_1916_0).z, asuint(fxo_ssa_1916_0).x, asuint(fxo_ssa_1916_0).z, asuint(fxo_ssa_1916_0).z)).xy, asfloat(uint4(asuint(fxo_ssa_1970_0).x, asuint(fxo_ssa_1970_0).y, asuint(fxo_ssa_1970_0).x, asuint(fxo_ssa_1970_0).x)).xy).xxxx));
        uint4 fxo_ssa_2001_0 = asuint((dot(asfloat(uint4(asuint(fxo_ssa_1916_0).x, asuint(fxo_ssa_1916_0).y, asuint(fxo_ssa_1916_0).z, asuint(fxo_ssa_1916_0).x)).xyz, asfloat(uint4(asuint(fxo_ssa_1984_0).x, asuint(fxo_ssa_1984_0).y, asuint(fxo_ssa_1984_0).z, asuint(fxo_ssa_1984_0).x)).xyz).xxxx));
        uint4 fxo_expr_106 = asuint(fxo_ssa_1909_0);
        uint4 fxo_expr_107 = uint4(fxo_expr_106.w, fxo_expr_106.w, fxo_expr_106.w, fxo_expr_106.w);
        bool4 fxo_expr_108 = ((0.0f).xxxx < asfloat(fxo_expr_107));
        float4 fxo_expr_109 = asfloat((fxo_expr_108) ? 0xffffffffu : 0u);
        uint4 fxo_ssa_2022_0 = asuint((dot(asfloat(uint4(asuint(fxo_ssa_1970_0).y, asuint(fxo_ssa_1970_0).x, asuint(fxo_ssa_1970_0).y, asuint(fxo_ssa_1970_0).y)).xy, asfloat(uint4(asuint(fxo_tmp_ssa_s137).x, asuint(fxo_tmp_ssa_s137).z, asuint(fxo_tmp_ssa_s137).x, asuint(fxo_tmp_ssa_s137).x)).xy).xxxx));
        uint4 fxo_ssa_2029_0 = asuint((dot(asfloat(uint4(asuint(fxo_ssa_1984_0).x, asuint(fxo_ssa_1984_0).y, asuint(fxo_ssa_1984_0).z, asuint(fxo_ssa_1984_0).x)).xyz, asfloat(uint4(asuint(fxo_tmp_ssa_s137).x, asuint(fxo_tmp_ssa_s137).y, asuint(fxo_tmp_ssa_s137).z, asuint(fxo_tmp_ssa_s137).x)).xyz).xxxx));
        uint4 fxo_expr_110 = uint4(fxo_ssa_2022_0.x, fxo_ssa_2029_0.y, fxo_ssa_1894_0.z, fxo_ssa_2022_0.x);
        float4 fxo_expr_111 = asfloat(fxo_expr_110);
        float4 fxo_expr_112 = dot(fxo_expr_111.xyz, fxo_expr_111.xyz).xxxx;
        uint4 fxo_ssa_2043_0 = asuint((rsqrt(asfloat(uint4(asuint(fxo_expr_112).w, asuint(fxo_expr_112).w, asuint(fxo_expr_112).w, asuint(fxo_expr_112).w)))));
        precise float4 fxo_precise_2048 = (asfloat(uint4(fxo_ssa_2043_0.w, fxo_ssa_2043_0.w, fxo_ssa_2043_0.w, fxo_ssa_2043_0.w)) * asfloat(uint4(fxo_ssa_2022_0.x, fxo_ssa_2029_0.y, fxo_ssa_2022_0.x, fxo_ssa_2022_0.x)));
        uint4 fxo_ssa_2048_0 = asuint((fxo_precise_2048));
        precise float4 fxo_precise_2055 = (asfloat(uint4(asuint(fxo_tmp_ssa_s80).y, asuint(fxo_tmp_ssa_s80).y, asuint(fxo_tmp_ssa_s80).y, asuint(fxo_tmp_ssa_s80).y)) * asfloat(uint4(asuint(fxo_ssa_2048_0).x, asuint(fxo_ssa_2048_0).y, asuint(fxo_ssa_2048_0).x, asuint(fxo_ssa_2048_0).x)));
        uint4 fxo_ssa_2055_0 = asuint((fxo_precise_2055));
        precise float4 fxo_precise_2062 = (asfloat(uint4(asuint(fxo_ssa_2055_0).x, asuint(fxo_ssa_2055_0).y, asuint(fxo_ssa_2055_0).x, asuint(fxo_ssa_2055_0).x)) * float4(asfloat(g_framesXY), g_arrayLength, g_parallax, g_UVscale).zzzz);
        uint4 fxo_ssa_2062_0 = asuint((fxo_precise_2062));
        uint fxo_expr_113 = fxo_ssa_1994_0.z;
        uint4 fxo_expr_114 = uint4(fxo_expr_113, fxo_expr_113, fxo_expr_113, fxo_ssa_2001_0.w);
        uint4 fxo_expr_115 = asuint(fxo_expr_109);
        uint4 fxo_expr_116 = uint4(fxo_expr_115.w, fxo_expr_115.w, fxo_expr_115.w, fxo_expr_115.w);
        uint4 fxo_expr_117 = (fxo_expr_114 & fxo_expr_116);
        precise float4 fxo_precise_2070 = mad(asfloat(uint4(fxo_expr_117.z, fxo_expr_117.z, fxo_expr_117.z, fxo_expr_117.w)), asfloat(uint4(asuint(fxo_tmp_ssa_s85).w, asuint(fxo_tmp_ssa_s85).w, asuint(fxo_tmp_ssa_s85).w, asuint(fxo_tmp_ssa_s85).w)), float4(0.0f, 0.0f, 0.5f, 0.5f));
        uint4 fxo_ssa_2070_0 = asuint((fxo_precise_2070));
        precise float4 fxo_precise_2082 = mad(asfloat(uint4(asuint(fxo_ssa_2070_0).z, asuint(fxo_ssa_2070_0).z, asuint(fxo_ssa_2070_0).z, asuint(fxo_ssa_2070_0).w)), asfloat(uint4(asuint(fxo_tmp_ssa_s80).y, asuint(fxo_tmp_ssa_s80).y, asuint(fxo_tmp_ssa_s80).y, asuint(fxo_tmp_ssa_s80).y)), asfloat(uint4(asuint(fxo_tmp_ssa_s163).z, asuint(fxo_tmp_ssa_s163).z, asuint(fxo_tmp_ssa_s163).z, asuint(fxo_tmp_ssa_s163).w)));
        uint4 fxo_ssa_2082_0 = asuint((fxo_precise_2082));
        uint4 fxo_tmp_ssa_s255 = asuint((float4(asfloat(2147483648u), asfloat(2147483648u), 0.0f, 0.0f)));
        uint4 fxo_tmp_ssa_s256 = asuint(((-float4(g_uvOffset.x, g_uvOffset.y, g_shadowBias, asfloat((g_useArraySlicesDistibution) ? 0xffffffffu : 0u)).xxxy)));
        precise float4 fxo_precise_2106 = (asfloat(uint4(asuint(fxo_ssa_2062_0).x, asuint(fxo_ssa_2062_0).y, asuint(fxo_ssa_2082_0).z, asuint(fxo_ssa_2082_0).w)) + asfloat(uint4(fxo_tmp_ssa_s255.x, fxo_tmp_ssa_s255.y, fxo_tmp_ssa_s256.z, fxo_tmp_ssa_s256.w)));
        o6.xyzw = (fxo_precise_2106).xyzw;
        uint4 fxo_tmp_ssa_s258 = asuint((frac(asfloat(uint4(asuint(fxo_tmp_ssa_s159).x, asuint(fxo_tmp_ssa_s159).x, asuint(fxo_tmp_ssa_s159).x, asuint(fxo_tmp_ssa_s159).y)))));
        precise float4 fxo_tmp_precise_s259 = ((-asfloat(uint4(fxo_tmp_ssa_s258.w, fxo_tmp_ssa_s258.w, fxo_tmp_ssa_s258.w, fxo_tmp_ssa_s258.w))) + asfloat(uint4(fxo_tmp_ssa_s258.z, fxo_tmp_ssa_s258.z, fxo_tmp_ssa_s258.z, fxo_tmp_ssa_s258.z)));
        uint4 fxo_tmp_ssa_s260 = asuint((fxo_tmp_precise_s259));
        uint4 fxo_tmp_ssa_s261 = asuint((ceil(asfloat(uint4(asuint(fxo_tmp_ssa_s260).w, asuint(fxo_tmp_ssa_s260).w, asuint(fxo_tmp_ssa_s260).w, asuint(fxo_tmp_ssa_s260).w)))));
        precise float4 fxo_tmp_precise_s262 = mad(asfloat(uint4(fxo_tmp_ssa_s261.w, fxo_tmp_ssa_s261.w, fxo_tmp_ssa_s261.w, fxo_tmp_ssa_s261.w)), float4(0.0f, 0.0f, 1.0f, -1.0f), float4(0.0f, 0.0f, 0.0f, 1.0f));
        uint4 fxo_tmp_ssa_s263 = asuint((fxo_tmp_precise_s262));
        precise float4 fxo_tmp_precise_s264 = (asfloat(uint4(asuint(fxo_tmp_ssa_s263).w, asuint(fxo_tmp_ssa_s263).z, asuint(fxo_tmp_ssa_s263).w, asuint(fxo_tmp_ssa_s263).w)) + asfloat(uint4(fxo_tmp_ssa_s160.x, fxo_tmp_ssa_s160.y, fxo_tmp_ssa_s160.x, fxo_tmp_ssa_s160.x)));
        uint4 fxo_tmp_ssa_s265 = asuint((fxo_tmp_precise_s264));
        precise float4 fxo_tmp_precise_s266 = (asfloat(uint4(asuint(fxo_tmp_ssa_s83).z, asuint(fxo_tmp_ssa_s83).z, asuint(fxo_tmp_ssa_s83).z, asuint(fxo_tmp_ssa_s83).z)) * asfloat(uint4(asuint(fxo_tmp_ssa_s265).x, asuint(fxo_tmp_ssa_s265).y, asuint(fxo_tmp_ssa_s265).x, asuint(fxo_tmp_ssa_s265).x)));
        uint4 fxo_tmp_ssa_s267 = asuint((fxo_tmp_precise_s266));
        precise float4 fxo_tmp_precise_s268 = mad(asfloat(uint4(asuint(fxo_tmp_ssa_s267).x, asuint(fxo_tmp_ssa_s267).y, asuint(fxo_tmp_ssa_s267).x, asuint(fxo_tmp_ssa_s267).x)), float4(2.0f, 2.0f, 0.0f, 0.0f), float4(-1.0f, -1.0f, 0.0f, 0.0f));
        uint4 fxo_tmp_ssa_s269 = asuint((fxo_tmp_precise_s268));
        uint4 fxo_tmp_expr_s270 = asuint(fxo_tmp_ssa_s269);
        uint4 fxo_tmp_expr_s271 = uint4(fxo_tmp_expr_s270.x, fxo_tmp_expr_s270.y, fxo_tmp_expr_s270.x, fxo_tmp_expr_s270.x);
        precise float4 fxo_tmp_expr_s272 = dot(float4(1.0f, 1.0f, 0.0f, 0.0f).xy, abs(asfloat(fxo_tmp_expr_s271)).xy).xxxx;
        precise float4 fxo_tmp_precise_s273 = ((-asfloat(uint4(asuint(fxo_tmp_expr_s272).w, asuint(fxo_tmp_expr_s272).w, asuint(fxo_tmp_expr_s272).w, asuint(fxo_tmp_expr_s272).w))) + (1.0f).xxxx);
        uint4 fxo_tmp_ssa_s274 = asuint((fxo_tmp_precise_s273));
        precise float4 fxo_tmp_precise_s275 = ((-abs(asfloat(uint4(asuint(fxo_tmp_ssa_s269).y, asuint(fxo_tmp_ssa_s269).y, asuint(fxo_tmp_ssa_s269).y, asuint(fxo_tmp_ssa_s269).x)))) + float4(0.0f, 0.0f, 1.0f, 1.0f));
        uint4 fxo_tmp_ssa_s276 = asuint((fxo_tmp_precise_s275));
        uint4 fxo_tmp_ssa_s277 = asuint((asfloat(((asfloat(uint4(asuint(fxo_tmp_ssa_s269).x, asuint(fxo_tmp_ssa_s269).y, asuint(fxo_tmp_ssa_s269).x, asuint(fxo_tmp_ssa_s269).x)) >= float4(0.0f, 0.0f, 0.0f, 0.0f))) ? 0xffffffffu : 0u)));
        uint fxo_tmp_expr_s278 = fxo_tmp_ssa_s277.x;
        uint4 fxo_tmp_expr_s279 = uint4(fxo_tmp_expr_s278, fxo_tmp_ssa_s277.y, fxo_tmp_expr_s278, fxo_tmp_expr_s278);
        precise float4 fxo_tmp_expr_s280 = (asuint(asfloat(fxo_tmp_expr_s279)) != 0u ? float4(1.0f, 1.0f, 0.0f, 0.0f) : float4(-1.0f, -1.0f, 0.0f, 0.0f));
        precise float4 fxo_tmp_precise_s281 = (asfloat(uint4(asuint(fxo_tmp_ssa_s276).z, asuint(fxo_tmp_ssa_s276).z, asuint(fxo_tmp_ssa_s276).z, asuint(fxo_tmp_ssa_s276).w)) * asfloat(uint4(asuint(fxo_tmp_expr_s280).x, asuint(fxo_tmp_expr_s280).x, asuint(fxo_tmp_expr_s280).x, asuint(fxo_tmp_expr_s280).y)));
        uint4 fxo_tmp_ssa_s282 = asuint((fxo_tmp_precise_s281));
        uint4 fxo_tmp_expr_s283 = asuint(fxo_tmp_ssa_s274);
        uint4 fxo_tmp_expr_s284 = uint4(fxo_tmp_expr_s283.x, fxo_tmp_expr_s283.x, fxo_tmp_expr_s283.x, fxo_tmp_expr_s283.x);
        bool4 fxo_tmp_expr_s285 = ((0.0f).xxxx >= asfloat(fxo_tmp_expr_s284));
        float4 fxo_tmp_expr_s286 = asfloat((fxo_tmp_expr_s285) ? 0xffffffffu : 0u);
        uint4 fxo_tmp_ssa_s287 = asuint((asuint(asfloat(uint4(asuint(fxo_tmp_expr_s286).w, asuint(fxo_tmp_expr_s286).w, asuint(fxo_tmp_expr_s286).w, asuint(fxo_tmp_expr_s286).w))) != 0u ? asfloat(uint4(asuint(fxo_tmp_ssa_s282).z, asuint(fxo_tmp_ssa_s282).z, asuint(fxo_tmp_ssa_s282).w, asuint(fxo_tmp_ssa_s282).z)) : asfloat(uint4(asuint(fxo_tmp_ssa_s269).x, asuint(fxo_tmp_ssa_s269).x, asuint(fxo_tmp_ssa_s269).y, asuint(fxo_tmp_ssa_s269).x))));
        uint4 fxo_tmp_expr_s288 = uint4(asuint(fxo_tmp_ssa_s274).x, fxo_tmp_ssa_s287.y, fxo_tmp_ssa_s287.z, asuint(fxo_tmp_ssa_s274).x);
        float4 fxo_tmp_expr_s289 = asfloat(fxo_tmp_expr_s288);
        float4 fxo_tmp_expr_s290 = dot(fxo_tmp_expr_s289.xyz, fxo_tmp_expr_s289.xyz).xxxx;
        uint4 fxo_tmp_ssa_s291 = asuint((rsqrt(asfloat(uint4(asuint(fxo_tmp_expr_s290).w, asuint(fxo_tmp_expr_s290).w, asuint(fxo_tmp_expr_s290).w, asuint(fxo_tmp_expr_s290).w)))));
        precise float4 fxo_tmp_precise_s292 = (asfloat(uint4(fxo_tmp_ssa_s291.w, fxo_tmp_ssa_s291.w, fxo_tmp_ssa_s291.w, fxo_tmp_ssa_s291.w)) * asfloat(uint4(asuint(fxo_tmp_ssa_s274).x, fxo_tmp_ssa_s287.y, fxo_tmp_ssa_s287.z, asuint(fxo_tmp_ssa_s274).x)));
        uint4 fxo_tmp_ssa_s293 = asuint((fxo_tmp_precise_s292));
        uint4 fxo_tmp_ssa_s294 = asuint((dot(asfloat(uint4(asuint(fxo_tmp_ssa_s137).y, asuint(fxo_tmp_ssa_s137).z, asuint(fxo_tmp_ssa_s137).x, asuint(fxo_tmp_ssa_s137).y)).xyz, asfloat(uint4(asuint(fxo_tmp_ssa_s293).x, asuint(fxo_tmp_ssa_s293).y, asuint(fxo_tmp_ssa_s293).z, asuint(fxo_tmp_ssa_s293).x)).xyz).xxxx));
        uint4 fxo_tmp_ssa_s295 = asuint((dot((-asfloat(uint4(asuint(fxo_tmp_ssa_s204).y, asuint(fxo_tmp_ssa_s204).w, asuint(fxo_tmp_ssa_s204).x, asuint(fxo_tmp_ssa_s204).y))).xyz, asfloat(uint4(asuint(fxo_tmp_ssa_s293).x, asuint(fxo_tmp_ssa_s293).y, asuint(fxo_tmp_ssa_s293).z, asuint(fxo_tmp_ssa_s293).x)).xyz).xxxx));
        precise float4 fxo_tmp_precise_s296 = (asfloat(uint4(fxo_tmp_ssa_s295.w, fxo_tmp_ssa_s295.w, fxo_tmp_ssa_s295.w, fxo_tmp_ssa_s295.w)) / asfloat(uint4(fxo_tmp_ssa_s294.z, fxo_tmp_ssa_s294.z, fxo_tmp_ssa_s294.z, fxo_tmp_ssa_s294.z)));
        uint4 fxo_tmp_ssa_s297 = asuint((fxo_tmp_precise_s296));
        precise float4 fxo_tmp_precise_s298 = mad(asfloat(uint4(asuint(fxo_tmp_ssa_s137).x, asuint(fxo_tmp_ssa_s137).y, asuint(fxo_tmp_ssa_s137).z, asuint(fxo_tmp_ssa_s137).x)), asfloat(uint4(asuint(fxo_tmp_ssa_s297).w, asuint(fxo_tmp_ssa_s297).w, asuint(fxo_tmp_ssa_s297).w, asuint(fxo_tmp_ssa_s297).w)), asfloat(uint4(asuint(fxo_tmp_ssa_s204).x, asuint(fxo_tmp_ssa_s204).y, asuint(fxo_tmp_ssa_s204).w, asuint(fxo_tmp_ssa_s204).x)));
        uint4 fxo_tmp_ssa_s299 = asuint((fxo_tmp_precise_s298));
        precise float4 fxo_tmp_precise_s300 = (asfloat(uint4(asuint(fxo_tmp_ssa_s293).z, asuint(fxo_tmp_ssa_s293).x, asuint(fxo_tmp_ssa_s293).y, asuint(fxo_tmp_ssa_s293).z)) * float4(1.0f, 0.0f, 0.0f, 0.0f));
        uint4 fxo_tmp_ssa_s301 = asuint((fxo_tmp_precise_s300));
        precise float4 fxo_tmp_precise_s302 = mad(asfloat(uint4(asuint(fxo_tmp_ssa_s293).x, asuint(fxo_tmp_ssa_s293).y, asuint(fxo_tmp_ssa_s293).z, asuint(fxo_tmp_ssa_s293).x)), float4(0.0f, 1.0f, 0.0f, 0.0f), (-asfloat(uint4(asuint(fxo_tmp_ssa_s301).x, asuint(fxo_tmp_ssa_s301).y, asuint(fxo_tmp_ssa_s301).z, asuint(fxo_tmp_ssa_s301).x))));
        uint4 fxo_tmp_ssa_s303 = asuint((fxo_tmp_precise_s302));
        precise float4 fxo_tmp_precise_s304 = (asfloat(uint4(asuint(fxo_tmp_ssa_s303).x, asuint(fxo_tmp_ssa_s303).y, asuint(fxo_tmp_ssa_s303).z, asuint(fxo_tmp_ssa_s303).x)) + float4(0.0f, -0.001f, 0.0f, 0.0f));
        uint4 fxo_tmp_ssa_s305 = asuint((fxo_tmp_precise_s304));
        uint4 fxo_tmp_expr_s306 = asuint(fxo_tmp_ssa_s305);
        uint4 fxo_tmp_expr_s307 = uint4(fxo_tmp_expr_s306.x, fxo_tmp_expr_s306.y, fxo_tmp_expr_s306.x, fxo_tmp_expr_s306.x);
        float4 fxo_tmp_expr_s308 = asfloat(fxo_tmp_expr_s307);
        float4 fxo_tmp_expr_s309 = dot(fxo_tmp_expr_s308.xy, fxo_tmp_expr_s308.xy).xxxx;
        uint4 fxo_tmp_ssa_s310 = asuint((rsqrt(asfloat(uint4(asuint(fxo_tmp_expr_s309).w, asuint(fxo_tmp_expr_s309).w, asuint(fxo_tmp_expr_s309).w, asuint(fxo_tmp_expr_s309).w)))));
        precise float4 fxo_tmp_precise_s311 = (asfloat(uint4(fxo_tmp_ssa_s310.w, fxo_tmp_ssa_s310.w, fxo_tmp_ssa_s310.w, fxo_tmp_ssa_s310.w)) * asfloat(uint4(asuint(fxo_tmp_ssa_s305).x, asuint(fxo_tmp_ssa_s305).y, asuint(fxo_tmp_ssa_s305).z, asuint(fxo_tmp_ssa_s305).x)));
        uint4 fxo_tmp_ssa_s312 = asuint((fxo_tmp_precise_s311));
        precise float4 fxo_tmp_precise_s313 = (asfloat(uint4(asuint(fxo_tmp_ssa_s293).x, asuint(fxo_tmp_ssa_s293).y, asuint(fxo_tmp_ssa_s293).z, asuint(fxo_tmp_ssa_s293).x)) * asfloat(uint4(asuint(fxo_tmp_ssa_s312).x, asuint(fxo_tmp_ssa_s312).y, asuint(fxo_tmp_ssa_s312).z, asuint(fxo_tmp_ssa_s312).x)));
        uint4 fxo_tmp_ssa_s314 = asuint((fxo_tmp_precise_s313));
        precise float4 fxo_tmp_precise_s315 = mad(asfloat(uint4(asuint(fxo_tmp_ssa_s312).z, asuint(fxo_tmp_ssa_s312).x, asuint(fxo_tmp_ssa_s312).y, asuint(fxo_tmp_ssa_s312).z)), asfloat(uint4(asuint(fxo_tmp_ssa_s293).y, asuint(fxo_tmp_ssa_s293).z, asuint(fxo_tmp_ssa_s293).x, asuint(fxo_tmp_ssa_s293).y)), (-asfloat(uint4(asuint(fxo_tmp_ssa_s314).x, asuint(fxo_tmp_ssa_s314).y, asuint(fxo_tmp_ssa_s314).z, asuint(fxo_tmp_ssa_s314).x))));
        uint4 fxo_tmp_ssa_s316 = asuint((fxo_tmp_precise_s315));
        uint4 fxo_tmp_ssa_s317 = asuint((dot(asfloat(uint4(asuint(fxo_tmp_ssa_s299).z, asuint(fxo_tmp_ssa_s299).x, asuint(fxo_tmp_ssa_s299).z, asuint(fxo_tmp_ssa_s299).z)).xy, asfloat(uint4(asuint(fxo_tmp_ssa_s312).x, asuint(fxo_tmp_ssa_s312).y, asuint(fxo_tmp_ssa_s312).x, asuint(fxo_tmp_ssa_s312).x)).xy).xxxx));
        uint4 fxo_tmp_ssa_s318 = asuint((dot(asfloat(uint4(asuint(fxo_tmp_ssa_s299).x, asuint(fxo_tmp_ssa_s299).y, asuint(fxo_tmp_ssa_s299).z, asuint(fxo_tmp_ssa_s299).x)).xyz, asfloat(uint4(asuint(fxo_tmp_ssa_s316).x, asuint(fxo_tmp_ssa_s316).y, asuint(fxo_tmp_ssa_s316).z, asuint(fxo_tmp_ssa_s316).x)).xyz).xxxx));
        uint4 fxo_tmp_expr_s319 = asuint(fxo_tmp_ssa_s297);
        uint4 fxo_tmp_expr_s320 = uint4(fxo_tmp_expr_s319.w, fxo_tmp_expr_s319.w, fxo_tmp_expr_s319.w, fxo_tmp_expr_s319.w);
        bool4 fxo_tmp_expr_s321 = ((0.0f).xxxx < asfloat(fxo_tmp_expr_s320));
        float4 fxo_tmp_expr_s322 = asfloat((fxo_tmp_expr_s321) ? 0xffffffffu : 0u);
        uint4 fxo_tmp_ssa_s323 = asuint((dot(asfloat(uint4(asuint(fxo_tmp_ssa_s312).y, asuint(fxo_tmp_ssa_s312).x, asuint(fxo_tmp_ssa_s312).y, asuint(fxo_tmp_ssa_s312).y)).xy, asfloat(uint4(asuint(fxo_tmp_ssa_s137).x, asuint(fxo_tmp_ssa_s137).z, asuint(fxo_tmp_ssa_s137).x, asuint(fxo_tmp_ssa_s137).x)).xy).xxxx));
        uint4 fxo_tmp_ssa_s324 = asuint((dot(asfloat(uint4(asuint(fxo_tmp_ssa_s316).x, asuint(fxo_tmp_ssa_s316).y, asuint(fxo_tmp_ssa_s316).z, asuint(fxo_tmp_ssa_s316).x)).xyz, asfloat(uint4(asuint(fxo_tmp_ssa_s137).x, asuint(fxo_tmp_ssa_s137).y, asuint(fxo_tmp_ssa_s137).z, asuint(fxo_tmp_ssa_s137).x)).xyz).xxxx));
        uint4 fxo_tmp_expr_s325 = uint4(fxo_tmp_ssa_s323.x, fxo_tmp_ssa_s324.y, fxo_tmp_ssa_s294.z, fxo_tmp_ssa_s323.x);
        float4 fxo_tmp_expr_s326 = asfloat(fxo_tmp_expr_s325);
        float4 fxo_tmp_expr_s327 = dot(fxo_tmp_expr_s326.xyz, fxo_tmp_expr_s326.xyz).xxxx;
        uint4 fxo_tmp_ssa_s328 = asuint((rsqrt(asfloat(uint4(asuint(fxo_tmp_expr_s327).w, asuint(fxo_tmp_expr_s327).w, asuint(fxo_tmp_expr_s327).w, asuint(fxo_tmp_expr_s327).w)))));
        precise float4 fxo_tmp_precise_s329 = (asfloat(uint4(fxo_tmp_ssa_s328.w, fxo_tmp_ssa_s328.w, fxo_tmp_ssa_s328.w, fxo_tmp_ssa_s328.w)) * asfloat(uint4(fxo_tmp_ssa_s323.x, fxo_tmp_ssa_s324.y, fxo_tmp_ssa_s323.x, fxo_tmp_ssa_s323.x)));
        uint4 fxo_tmp_ssa_s330 = asuint((fxo_tmp_precise_s329));
        precise float4 fxo_tmp_precise_s331 = (asfloat(uint4(asuint(fxo_tmp_ssa_s80).y, asuint(fxo_tmp_ssa_s80).y, asuint(fxo_tmp_ssa_s80).y, asuint(fxo_tmp_ssa_s80).y)) * asfloat(uint4(asuint(fxo_tmp_ssa_s330).x, asuint(fxo_tmp_ssa_s330).y, asuint(fxo_tmp_ssa_s330).x, asuint(fxo_tmp_ssa_s330).x)));
        uint4 fxo_tmp_ssa_s332 = asuint((fxo_tmp_precise_s331));
        precise float4 fxo_tmp_precise_s333 = (asfloat(uint4(asuint(fxo_tmp_ssa_s332).x, asuint(fxo_tmp_ssa_s332).y, asuint(fxo_tmp_ssa_s332).x, asuint(fxo_tmp_ssa_s332).x)) * float4(asfloat(g_framesXY), g_arrayLength, g_parallax, g_UVscale).zzzz);
        uint4 fxo_tmp_ssa_s334 = asuint((fxo_tmp_precise_s333));
        uint fxo_tmp_expr_s335 = fxo_tmp_ssa_s317.z;
        uint4 fxo_tmp_expr_s336 = uint4(fxo_tmp_expr_s335, fxo_tmp_ssa_s318.w, fxo_tmp_expr_s335, fxo_tmp_expr_s335);
        uint4 fxo_tmp_expr_s337 = asuint(fxo_tmp_expr_s322);
        uint4 fxo_tmp_expr_s338 = uint4(fxo_tmp_expr_s337.w, fxo_tmp_expr_s337.w, fxo_tmp_expr_s337.w, fxo_tmp_expr_s337.w);
        uint4 fxo_tmp_expr_s339 = (fxo_tmp_expr_s336 & fxo_tmp_expr_s338);
        precise float4 fxo_tmp_precise_s340 = mad(asfloat(uint4(fxo_tmp_expr_s339.x, fxo_tmp_expr_s339.y, fxo_tmp_expr_s339.x, fxo_tmp_expr_s339.x)), asfloat(uint4(asuint(fxo_tmp_ssa_s85).w, asuint(fxo_tmp_ssa_s85).w, asuint(fxo_tmp_ssa_s85).w, asuint(fxo_tmp_ssa_s85).w)), float4(0.5f, 0.5f, 0.0f, 0.0f));
        uint4 fxo_tmp_ssa_s341 = asuint((fxo_tmp_precise_s340));
        precise float4 fxo_tmp_precise_s342 = mad(asfloat(uint4(asuint(fxo_tmp_ssa_s263).z, asuint(fxo_tmp_ssa_s263).z, asuint(fxo_tmp_ssa_s263).z, asuint(fxo_tmp_ssa_s263).w)), asfloat(uint4(asuint(fxo_tmp_ssa_s80).y, asuint(fxo_tmp_ssa_s80).y, asuint(fxo_tmp_ssa_s80).y, asuint(fxo_tmp_ssa_s80).y)), asfloat(uint4(asuint(fxo_tmp_ssa_s163).z, asuint(fxo_tmp_ssa_s163).z, asuint(fxo_tmp_ssa_s163).z, asuint(fxo_tmp_ssa_s163).w)));
        uint4 fxo_tmp_ssa_s343 = asuint((fxo_tmp_precise_s342));
        precise float4 fxo_tmp_precise_s344 = mad(asfloat(uint4(asuint(fxo_tmp_ssa_s341).x, asuint(fxo_tmp_ssa_s341).x, asuint(fxo_tmp_ssa_s341).x, asuint(fxo_tmp_ssa_s341).y)), asfloat(uint4(asuint(fxo_tmp_ssa_s80).y, asuint(fxo_tmp_ssa_s80).y, asuint(fxo_tmp_ssa_s80).y, asuint(fxo_tmp_ssa_s80).y)), asfloat(uint4(asuint(fxo_tmp_ssa_s343).z, asuint(fxo_tmp_ssa_s343).z, asuint(fxo_tmp_ssa_s343).z, asuint(fxo_tmp_ssa_s343).w)));
        uint4 fxo_tmp_ssa_s345 = asuint((fxo_tmp_precise_s344));
        precise float4 fxo_tmp_precise_s346 = (asfloat(uint4(fxo_tmp_ssa_s255.x, fxo_tmp_ssa_s255.y, fxo_tmp_ssa_s256.z, fxo_tmp_ssa_s256.w)) + asfloat(uint4(asuint(fxo_tmp_ssa_s334).x, asuint(fxo_tmp_ssa_s334).y, asuint(fxo_tmp_ssa_s345).z, asuint(fxo_tmp_ssa_s345).w)));
        o7.xyzw = (fxo_tmp_precise_s346).xyzw;
        precise float4 fxo_tmp_precise_s347 = (asfloat(uint4(fxo_tmp_ssa_s160.x, fxo_tmp_ssa_s160.x, fxo_tmp_ssa_s160.x, fxo_tmp_ssa_s160.y)) + float4(0.0f, 0.0f, 1.0f, 1.0f));
        uint4 fxo_tmp_ssa_s348 = asuint((fxo_tmp_precise_s347));
        precise float4 fxo_tmp_precise_s349 = (asfloat(uint4(asuint(fxo_tmp_ssa_s83).z, asuint(fxo_tmp_ssa_s83).z, asuint(fxo_tmp_ssa_s83).z, asuint(fxo_tmp_ssa_s83).z)) * asfloat(uint4(asuint(fxo_tmp_ssa_s348).z, asuint(fxo_tmp_ssa_s348).z, asuint(fxo_tmp_ssa_s348).z, asuint(fxo_tmp_ssa_s348).w)));
        uint4 fxo_tmp_ssa_s350 = asuint((fxo_tmp_precise_s349));
        precise float4 fxo_tmp_precise_s351 = mad(asfloat(uint4(asuint(fxo_tmp_ssa_s350).z, asuint(fxo_tmp_ssa_s350).z, asuint(fxo_tmp_ssa_s350).z, asuint(fxo_tmp_ssa_s350).w)), float4(0.0f, 0.0f, 2.0f, 2.0f), float4(0.0f, 0.0f, -1.0f, -1.0f));
        uint4 fxo_tmp_ssa_s352 = asuint((fxo_tmp_precise_s351));
        uint4 fxo_tmp_expr_s353 = asuint(fxo_tmp_ssa_s352);
        uint4 fxo_tmp_expr_s354 = uint4(fxo_tmp_expr_s353.z, fxo_tmp_expr_s353.w, fxo_tmp_expr_s353.z, fxo_tmp_expr_s353.z);
        precise float4 fxo_tmp_expr_s355 = dot(float4(1.0f, 1.0f, 0.0f, 0.0f).xy, abs(asfloat(fxo_tmp_expr_s354)).xy).xxxx;
        precise float4 fxo_tmp_precise_s356 = ((-asfloat(uint4(asuint(fxo_tmp_expr_s355).w, asuint(fxo_tmp_expr_s355).w, asuint(fxo_tmp_expr_s355).w, asuint(fxo_tmp_expr_s355).w))) + (1.0f).xxxx);
        uint4 fxo_tmp_ssa_s357 = asuint((fxo_tmp_precise_s356));
        precise float4 fxo_tmp_precise_s358 = ((-abs(asfloat(uint4(asuint(fxo_tmp_ssa_s352).w, asuint(fxo_tmp_ssa_s352).z, asuint(fxo_tmp_ssa_s352).w, asuint(fxo_tmp_ssa_s352).w)))) + float4(1.0f, 1.0f, 0.0f, 0.0f));
        uint4 fxo_tmp_ssa_s359 = asuint((fxo_tmp_precise_s358));
        uint4 fxo_tmp_ssa_s360 = asuint((asfloat(((asfloat(uint4(asuint(fxo_tmp_ssa_s352).z, asuint(fxo_tmp_ssa_s352).z, asuint(fxo_tmp_ssa_s352).z, asuint(fxo_tmp_ssa_s352).w)) >= float4(0.0f, 0.0f, 0.0f, 0.0f))) ? 0xffffffffu : 0u)));
        uint fxo_tmp_expr_s361 = fxo_tmp_ssa_s360.z;
        uint4 fxo_tmp_expr_s362 = uint4(fxo_tmp_expr_s361, fxo_tmp_expr_s361, fxo_tmp_expr_s361, fxo_tmp_ssa_s360.w);
        precise float4 fxo_tmp_expr_s363 = (asuint(asfloat(fxo_tmp_expr_s362)) != 0u ? float4(0.0f, 0.0f, 1.0f, 1.0f) : float4(0.0f, 0.0f, -1.0f, -1.0f));
        precise float4 fxo_tmp_precise_s364 = (asfloat(uint4(asuint(fxo_tmp_expr_s363).z, asuint(fxo_tmp_expr_s363).w, asuint(fxo_tmp_expr_s363).z, asuint(fxo_tmp_expr_s363).z)) * asfloat(uint4(asuint(fxo_tmp_ssa_s359).x, asuint(fxo_tmp_ssa_s359).y, asuint(fxo_tmp_ssa_s359).x, asuint(fxo_tmp_ssa_s359).x)));
        uint4 fxo_tmp_ssa_s365 = asuint((fxo_tmp_precise_s364));
        uint4 fxo_tmp_expr_s366 = asuint(fxo_tmp_ssa_s357);
        uint4 fxo_tmp_expr_s367 = uint4(fxo_tmp_expr_s366.x, fxo_tmp_expr_s366.x, fxo_tmp_expr_s366.x, fxo_tmp_expr_s366.x);
        bool4 fxo_tmp_expr_s368 = ((0.0f).xxxx >= asfloat(fxo_tmp_expr_s367));
        float4 fxo_tmp_expr_s369 = asfloat((fxo_tmp_expr_s368) ? 0xffffffffu : 0u);
        uint4 fxo_tmp_ssa_s370 = asuint((asuint(asfloat(uint4(asuint(fxo_tmp_expr_s369).w, asuint(fxo_tmp_expr_s369).w, asuint(fxo_tmp_expr_s369).w, asuint(fxo_tmp_expr_s369).w))) != 0u ? asfloat(uint4(asuint(fxo_tmp_ssa_s365).x, asuint(fxo_tmp_ssa_s365).x, asuint(fxo_tmp_ssa_s365).y, asuint(fxo_tmp_ssa_s365).x)) : asfloat(uint4(asuint(fxo_tmp_ssa_s352).z, asuint(fxo_tmp_ssa_s352).z, asuint(fxo_tmp_ssa_s352).w, asuint(fxo_tmp_ssa_s352).z))));
        uint4 fxo_tmp_expr_s371 = uint4(asuint(fxo_tmp_ssa_s357).x, fxo_tmp_ssa_s370.y, fxo_tmp_ssa_s370.z, asuint(fxo_tmp_ssa_s357).x);
        float4 fxo_tmp_expr_s372 = asfloat(fxo_tmp_expr_s371);
        float4 fxo_tmp_expr_s373 = dot(fxo_tmp_expr_s372.xyz, fxo_tmp_expr_s372.xyz).xxxx;
        uint4 fxo_tmp_ssa_s374 = asuint((rsqrt(asfloat(uint4(asuint(fxo_tmp_expr_s373).w, asuint(fxo_tmp_expr_s373).w, asuint(fxo_tmp_expr_s373).w, asuint(fxo_tmp_expr_s373).w)))));
        precise float4 fxo_tmp_precise_s375 = (asfloat(uint4(fxo_tmp_ssa_s374.w, fxo_tmp_ssa_s374.w, fxo_tmp_ssa_s374.w, fxo_tmp_ssa_s374.w)) * asfloat(uint4(asuint(fxo_tmp_ssa_s357).x, fxo_tmp_ssa_s370.y, fxo_tmp_ssa_s370.z, asuint(fxo_tmp_ssa_s357).x)));
        uint4 fxo_tmp_ssa_s376 = asuint((fxo_tmp_precise_s375));
        uint4 fxo_tmp_ssa_s377 = asuint((dot(asfloat(uint4(asuint(fxo_tmp_ssa_s137).y, asuint(fxo_tmp_ssa_s137).z, asuint(fxo_tmp_ssa_s137).x, asuint(fxo_tmp_ssa_s137).y)).xyz, asfloat(uint4(asuint(fxo_tmp_ssa_s376).x, asuint(fxo_tmp_ssa_s376).y, asuint(fxo_tmp_ssa_s376).z, asuint(fxo_tmp_ssa_s376).x)).xyz).xxxx));
        uint4 fxo_tmp_ssa_s378 = asuint((dot((-asfloat(uint4(asuint(fxo_tmp_ssa_s204).y, asuint(fxo_tmp_ssa_s204).w, asuint(fxo_tmp_ssa_s204).x, asuint(fxo_tmp_ssa_s204).y))).xyz, asfloat(uint4(asuint(fxo_tmp_ssa_s376).x, asuint(fxo_tmp_ssa_s376).y, asuint(fxo_tmp_ssa_s376).z, asuint(fxo_tmp_ssa_s376).x)).xyz).xxxx));
        precise float4 fxo_tmp_precise_s379 = (asfloat(uint4(fxo_tmp_ssa_s378.w, fxo_tmp_ssa_s378.w, fxo_tmp_ssa_s378.w, fxo_tmp_ssa_s378.w)) / asfloat(uint4(fxo_tmp_ssa_s377.z, fxo_tmp_ssa_s377.z, fxo_tmp_ssa_s377.z, fxo_tmp_ssa_s377.z)));
        uint4 fxo_tmp_ssa_s380 = asuint((fxo_tmp_precise_s379));
        precise float4 fxo_tmp_precise_s381 = mad(asfloat(uint4(asuint(fxo_tmp_ssa_s137).x, asuint(fxo_tmp_ssa_s137).y, asuint(fxo_tmp_ssa_s137).x, asuint(fxo_tmp_ssa_s137).z)), asfloat(uint4(asuint(fxo_tmp_ssa_s380).w, asuint(fxo_tmp_ssa_s380).w, asuint(fxo_tmp_ssa_s380).w, asuint(fxo_tmp_ssa_s380).w)), asfloat(uint4(asuint(fxo_tmp_ssa_s204).x, asuint(fxo_tmp_ssa_s204).y, asuint(fxo_tmp_ssa_s204).x, asuint(fxo_tmp_ssa_s204).w)));
        uint4 fxo_tmp_ssa_s382 = asuint((fxo_tmp_precise_s381));
        precise float4 fxo_tmp_precise_s383 = (asfloat(uint4(asuint(fxo_tmp_ssa_s376).z, asuint(fxo_tmp_ssa_s376).x, asuint(fxo_tmp_ssa_s376).y, asuint(fxo_tmp_ssa_s376).z)) * float4(1.0f, 0.0f, 0.0f, 0.0f));
        uint4 fxo_tmp_ssa_s384 = asuint((fxo_tmp_precise_s383));
        precise float4 fxo_tmp_precise_s385 = mad(asfloat(uint4(asuint(fxo_tmp_ssa_s376).x, asuint(fxo_tmp_ssa_s376).y, asuint(fxo_tmp_ssa_s376).z, asuint(fxo_tmp_ssa_s376).x)), float4(0.0f, 1.0f, 0.0f, 0.0f), (-asfloat(uint4(asuint(fxo_tmp_ssa_s384).x, asuint(fxo_tmp_ssa_s384).y, asuint(fxo_tmp_ssa_s384).z, asuint(fxo_tmp_ssa_s384).x))));
        uint4 fxo_tmp_ssa_s386 = asuint((fxo_tmp_precise_s385));
        precise float4 fxo_tmp_precise_s387 = (asfloat(uint4(asuint(fxo_tmp_ssa_s386).x, asuint(fxo_tmp_ssa_s386).y, asuint(fxo_tmp_ssa_s386).z, asuint(fxo_tmp_ssa_s386).x)) + float4(0.0f, -0.001f, 0.0f, 0.0f));
        uint4 fxo_tmp_ssa_s388 = asuint((fxo_tmp_precise_s387));
        uint4 fxo_tmp_expr_s389 = asuint(fxo_tmp_ssa_s388);
        uint4 fxo_tmp_expr_s390 = uint4(fxo_tmp_expr_s389.x, fxo_tmp_expr_s389.y, fxo_tmp_expr_s389.x, fxo_tmp_expr_s389.x);
        float4 fxo_tmp_expr_s391 = asfloat(fxo_tmp_expr_s390);
        float4 fxo_tmp_expr_s392 = dot(fxo_tmp_expr_s391.xy, fxo_tmp_expr_s391.xy).xxxx;
        uint4 fxo_tmp_ssa_s393 = asuint((rsqrt(asfloat(uint4(asuint(fxo_tmp_expr_s392).z, asuint(fxo_tmp_expr_s392).z, asuint(fxo_tmp_expr_s392).z, asuint(fxo_tmp_expr_s392).z)))));
        precise float4 fxo_tmp_precise_s394 = (asfloat(uint4(fxo_tmp_ssa_s393.z, fxo_tmp_ssa_s393.z, fxo_tmp_ssa_s393.z, fxo_tmp_ssa_s393.z)) * asfloat(uint4(asuint(fxo_tmp_ssa_s388).x, asuint(fxo_tmp_ssa_s388).y, asuint(fxo_tmp_ssa_s388).z, asuint(fxo_tmp_ssa_s388).x)));
        uint4 fxo_tmp_ssa_s395 = asuint((fxo_tmp_precise_s394));
        precise float4 fxo_tmp_precise_s396 = (asfloat(uint4(asuint(fxo_tmp_ssa_s376).x, asuint(fxo_tmp_ssa_s376).y, asuint(fxo_tmp_ssa_s376).z, asuint(fxo_tmp_ssa_s376).x)) * asfloat(uint4(asuint(fxo_tmp_ssa_s395).x, asuint(fxo_tmp_ssa_s395).y, asuint(fxo_tmp_ssa_s395).z, asuint(fxo_tmp_ssa_s395).x)));
        uint4 fxo_tmp_ssa_s397 = asuint((fxo_tmp_precise_s396));
        precise float4 fxo_tmp_precise_s398 = mad(asfloat(uint4(asuint(fxo_tmp_ssa_s395).z, asuint(fxo_tmp_ssa_s395).x, asuint(fxo_tmp_ssa_s395).y, asuint(fxo_tmp_ssa_s395).z)), asfloat(uint4(asuint(fxo_tmp_ssa_s376).y, asuint(fxo_tmp_ssa_s376).z, asuint(fxo_tmp_ssa_s376).x, asuint(fxo_tmp_ssa_s376).y)), (-asfloat(uint4(asuint(fxo_tmp_ssa_s397).x, asuint(fxo_tmp_ssa_s397).y, asuint(fxo_tmp_ssa_s397).z, asuint(fxo_tmp_ssa_s397).x))));
        uint4 fxo_tmp_ssa_s399 = asuint((fxo_tmp_precise_s398));
        uint4 fxo_tmp_ssa_s400 = asuint((dot(asfloat(uint4(asuint(fxo_tmp_ssa_s382).w, asuint(fxo_tmp_ssa_s382).x, asuint(fxo_tmp_ssa_s382).w, asuint(fxo_tmp_ssa_s382).w)).xy, asfloat(uint4(asuint(fxo_tmp_ssa_s395).x, asuint(fxo_tmp_ssa_s395).y, asuint(fxo_tmp_ssa_s395).x, asuint(fxo_tmp_ssa_s395).x)).xy).xxxx));
        uint4 fxo_tmp_ssa_s401 = asuint((dot(asfloat(uint4(asuint(fxo_tmp_ssa_s382).x, asuint(fxo_tmp_ssa_s382).y, asuint(fxo_tmp_ssa_s382).w, asuint(fxo_tmp_ssa_s382).x)).xyz, asfloat(uint4(asuint(fxo_tmp_ssa_s399).x, asuint(fxo_tmp_ssa_s399).y, asuint(fxo_tmp_ssa_s399).z, asuint(fxo_tmp_ssa_s399).x)).xyz).xxxx));
        uint4 fxo_tmp_expr_s402 = asuint(fxo_tmp_ssa_s380);
        uint4 fxo_tmp_expr_s403 = uint4(fxo_tmp_expr_s402.w, fxo_tmp_expr_s402.w, fxo_tmp_expr_s402.w, fxo_tmp_expr_s402.w);
        bool4 fxo_tmp_expr_s404 = ((0.0f).xxxx < asfloat(fxo_tmp_expr_s403));
        float4 fxo_tmp_expr_s405 = asfloat((fxo_tmp_expr_s404) ? 0xffffffffu : 0u);
        uint4 fxo_tmp_ssa_s406 = asuint((dot(asfloat(uint4(asuint(fxo_tmp_ssa_s395).y, asuint(fxo_tmp_ssa_s395).x, asuint(fxo_tmp_ssa_s395).y, asuint(fxo_tmp_ssa_s395).y)).xy, asfloat(uint4(asuint(fxo_tmp_ssa_s137).x, asuint(fxo_tmp_ssa_s137).z, asuint(fxo_tmp_ssa_s137).x, asuint(fxo_tmp_ssa_s137).x)).xy).xxxx));
        uint4 fxo_tmp_ssa_s407 = asuint((dot(asfloat(uint4(asuint(fxo_tmp_ssa_s399).x, asuint(fxo_tmp_ssa_s399).y, asuint(fxo_tmp_ssa_s399).z, asuint(fxo_tmp_ssa_s399).x)).xyz, asfloat(uint4(asuint(fxo_tmp_ssa_s137).x, asuint(fxo_tmp_ssa_s137).y, asuint(fxo_tmp_ssa_s137).z, asuint(fxo_tmp_ssa_s137).x)).xyz).xxxx));
        uint4 fxo_tmp_expr_s408 = uint4(fxo_tmp_ssa_s406.x, fxo_tmp_ssa_s407.y, fxo_tmp_ssa_s377.z, fxo_tmp_ssa_s406.x);
        float4 fxo_tmp_expr_s409 = asfloat(fxo_tmp_expr_s408);
        float4 fxo_tmp_expr_s410 = dot(fxo_tmp_expr_s409.xyz, fxo_tmp_expr_s409.xyz).xxxx;
        uint4 fxo_tmp_ssa_s411 = asuint((rsqrt(asfloat(uint4(asuint(fxo_tmp_expr_s410).w, asuint(fxo_tmp_expr_s410).w, asuint(fxo_tmp_expr_s410).w, asuint(fxo_tmp_expr_s410).w)))));
        precise float4 fxo_tmp_precise_s412 = (asfloat(uint4(fxo_tmp_ssa_s411.w, fxo_tmp_ssa_s411.w, fxo_tmp_ssa_s411.w, fxo_tmp_ssa_s411.w)) * asfloat(uint4(fxo_tmp_ssa_s406.x, fxo_tmp_ssa_s407.y, fxo_tmp_ssa_s406.x, fxo_tmp_ssa_s406.x)));
        uint4 fxo_tmp_ssa_s413 = asuint((fxo_tmp_precise_s412));
        precise float4 fxo_tmp_precise_s414 = (asfloat(uint4(asuint(fxo_tmp_ssa_s80).y, asuint(fxo_tmp_ssa_s80).y, asuint(fxo_tmp_ssa_s80).y, asuint(fxo_tmp_ssa_s80).y)) * asfloat(uint4(asuint(fxo_tmp_ssa_s413).x, asuint(fxo_tmp_ssa_s413).y, asuint(fxo_tmp_ssa_s413).x, asuint(fxo_tmp_ssa_s413).x)));
        uint4 fxo_tmp_ssa_s415 = asuint((fxo_tmp_precise_s414));
        precise float4 fxo_tmp_precise_s416 = (asfloat(uint4(asuint(fxo_tmp_ssa_s415).x, asuint(fxo_tmp_ssa_s415).y, asuint(fxo_tmp_ssa_s415).x, asuint(fxo_tmp_ssa_s415).x)) * float4(asfloat(g_framesXY), g_arrayLength, g_parallax, g_UVscale).zzzz);
        uint4 fxo_tmp_ssa_s417 = asuint((fxo_tmp_precise_s416));
        uint fxo_tmp_expr_s418 = fxo_tmp_ssa_s400.z;
        uint4 fxo_tmp_expr_s419 = uint4(fxo_tmp_expr_s418, fxo_tmp_ssa_s401.w, fxo_tmp_expr_s418, fxo_tmp_expr_s418);
        uint4 fxo_tmp_expr_s420 = asuint(fxo_tmp_expr_s405);
        uint4 fxo_tmp_expr_s421 = uint4(fxo_tmp_expr_s420.x, fxo_tmp_expr_s420.x, fxo_tmp_expr_s420.x, fxo_tmp_expr_s420.x);
        uint4 fxo_tmp_expr_s422 = (fxo_tmp_expr_s419 & fxo_tmp_expr_s421);
        precise float4 fxo_tmp_precise_s423 = mad(asfloat(uint4(fxo_tmp_expr_s422.x, fxo_tmp_expr_s422.y, fxo_tmp_expr_s422.x, fxo_tmp_expr_s422.x)), asfloat(uint4(asuint(fxo_tmp_ssa_s85).w, asuint(fxo_tmp_ssa_s85).w, asuint(fxo_tmp_ssa_s85).w, asuint(fxo_tmp_ssa_s85).w)), float4(0.5f, 0.5f, 0.0f, 0.0f));
        uint4 fxo_tmp_ssa_s424 = asuint((fxo_tmp_precise_s423));
        precise float4 fxo_tmp_precise_s425 = mad(asfloat(uint4(fxo_tmp_ssa_s160.y, fxo_tmp_ssa_s160.y, fxo_tmp_ssa_s160.y, fxo_tmp_ssa_s160.x)), asfloat(uint4(asuint(fxo_tmp_ssa_s80).y, asuint(fxo_tmp_ssa_s80).y, asuint(fxo_tmp_ssa_s80).y, asuint(fxo_tmp_ssa_s80).y)), asfloat(uint4(asuint(fxo_tmp_ssa_s80).y, asuint(fxo_tmp_ssa_s80).y, asuint(fxo_tmp_ssa_s80).y, asuint(fxo_tmp_ssa_s80).y)));
        uint4 fxo_tmp_ssa_s426 = asuint((fxo_tmp_precise_s425));
        precise float4 fxo_tmp_precise_s427 = mad(asfloat(uint4(asuint(fxo_tmp_ssa_s424).x, asuint(fxo_tmp_ssa_s424).x, asuint(fxo_tmp_ssa_s424).x, asuint(fxo_tmp_ssa_s424).y)), asfloat(uint4(asuint(fxo_tmp_ssa_s80).y, asuint(fxo_tmp_ssa_s80).y, asuint(fxo_tmp_ssa_s80).y, asuint(fxo_tmp_ssa_s80).y)), asfloat(uint4(asuint(fxo_tmp_ssa_s426).z, asuint(fxo_tmp_ssa_s426).z, asuint(fxo_tmp_ssa_s426).z, asuint(fxo_tmp_ssa_s426).w)));
        uint4 fxo_tmp_ssa_s428 = asuint((fxo_tmp_precise_s427));
        precise float4 fxo_tmp_precise_s429 = (asfloat(uint4(fxo_tmp_ssa_s255.x, fxo_tmp_ssa_s255.y, fxo_tmp_ssa_s256.z, fxo_tmp_ssa_s256.w)) + asfloat(uint4(asuint(fxo_tmp_ssa_s417).x, asuint(fxo_tmp_ssa_s417).y, asuint(fxo_tmp_ssa_s428).z, asuint(fxo_tmp_ssa_s428).w)));
        o8.xyzw = (fxo_tmp_precise_s429).xyzw;
        precise float4 fxo_tmp_precise_s430 = mad(asfloat(uint4(asuint(fxo_tmp_ssa_s123).x, asuint(fxo_tmp_ssa_s123).y, asuint(fxo_tmp_ssa_s123).z, asuint(fxo_tmp_ssa_s123).x)), asfloat(uint4(r0.z, r0.z, r0.z, r0.z)), asfloat(r2.xyzx));
        uint4 fxo_tmp_ssa_s431 = asuint((fxo_tmp_precise_s430));
        uint4 fxo_tmp_ssa_s432 = ((uint4)((asuint(asuint(v1.xxxx)) >> (asuint(uint4(0u, 8u, 16u, 0u)) & 31u)) & ((0xffffffffu >> ((32u - min(asuint(uint4(0u, 8u, 8u, 0u)), 32u)) & 31u)) & ((0u).xxxx - uint4(min(asuint(uint4(0u, 8u, 8u, 0u)), 32u) != 0u)))));
        uint4 fxo_tmp_ssa_s433 = asuint((float4(uint4(fxo_tmp_ssa_s432.y, fxo_tmp_ssa_s432.y, fxo_tmp_ssa_s432.z, fxo_tmp_ssa_s432.y))));
        uint4 fxo_tmp_expr_s434 = (asuint(v1.xxxx) & (255u).xxxx);
        uint4 fxo_tmp_ssa_s435 = asuint((float4(uint4(fxo_tmp_expr_s434.w, fxo_tmp_expr_s434.w, fxo_tmp_expr_s434.w, fxo_tmp_expr_s434.w))));
        precise float4 fxo_tmp_precise_s436 = mad(asfloat(uint4(fxo_tmp_ssa_s435.x, fxo_tmp_ssa_s435.x, fxo_tmp_ssa_s433.y, fxo_tmp_ssa_s433.z)), float4(0.0f, 0.007874016f, 0.007874016f, 0.007874016f), float4(0.0f, -1.0f, -1.0f, -1.0f));
        uint4 fxo_tmp_ssa_s437 = asuint((fxo_tmp_precise_s436));
        precise float4 fxo_tmp_precise_s438 = (asfloat(uint4(asuint(fxo_tmp_ssa_s437).w, asuint(fxo_tmp_ssa_s437).y, asuint(fxo_tmp_ssa_s437).z, asuint(fxo_tmp_ssa_s437).w)) * asfloat(r4.xyzx));
        uint4 fxo_tmp_ssa_s439 = asuint((fxo_tmp_precise_s438));
        precise float4 fxo_tmp_precise_s440 = mad(asfloat(r4.zxyz), asfloat(uint4(asuint(fxo_tmp_ssa_s437).y, asuint(fxo_tmp_ssa_s437).z, asuint(fxo_tmp_ssa_s437).w, asuint(fxo_tmp_ssa_s437).y)), (-asfloat(uint4(asuint(fxo_tmp_ssa_s439).x, asuint(fxo_tmp_ssa_s439).y, asuint(fxo_tmp_ssa_s439).z, asuint(fxo_tmp_ssa_s439).x))));
        uint4 fxo_tmp_ssa_s441 = asuint((fxo_tmp_precise_s440));
        precise float4 fxo_tmp_precise_s442 = mad(asfloat(r4.wwww), asfloat(uint4(asuint(fxo_tmp_ssa_s437).z, asuint(fxo_tmp_ssa_s437).w, asuint(fxo_tmp_ssa_s437).y, asuint(fxo_tmp_ssa_s437).z)), asfloat(uint4(asuint(fxo_tmp_ssa_s441).x, asuint(fxo_tmp_ssa_s441).y, asuint(fxo_tmp_ssa_s441).z, asuint(fxo_tmp_ssa_s441).x)));
        uint4 fxo_tmp_ssa_s443 = asuint((fxo_tmp_precise_s442));
        precise float4 fxo_tmp_precise_s444 = (asfloat(r4.zxyz) * asfloat(uint4(asuint(fxo_tmp_ssa_s443).x, asuint(fxo_tmp_ssa_s443).y, asuint(fxo_tmp_ssa_s443).z, asuint(fxo_tmp_ssa_s443).x)));
        uint4 fxo_tmp_ssa_s445 = asuint((fxo_tmp_precise_s444));
        precise float4 fxo_tmp_precise_s446 = mad(asfloat(r4.yzxy), asfloat(uint4(asuint(fxo_tmp_ssa_s443).y, asuint(fxo_tmp_ssa_s443).z, asuint(fxo_tmp_ssa_s443).x, asuint(fxo_tmp_ssa_s443).y)), (-asfloat(uint4(asuint(fxo_tmp_ssa_s445).x, asuint(fxo_tmp_ssa_s445).y, asuint(fxo_tmp_ssa_s445).z, asuint(fxo_tmp_ssa_s445).x))));
        uint4 fxo_tmp_ssa_s447 = asuint((fxo_tmp_precise_s446));
        precise float4 fxo_tmp_precise_s448 = mad(asfloat(uint4(asuint(fxo_tmp_ssa_s447).x, asuint(fxo_tmp_ssa_s447).y, asuint(fxo_tmp_ssa_s447).z, asuint(fxo_tmp_ssa_s447).x)), float4(2.0f, 2.0f, 2.0f, 0.0f), asfloat(uint4(asuint(fxo_tmp_ssa_s437).y, asuint(fxo_tmp_ssa_s437).z, asuint(fxo_tmp_ssa_s437).w, asuint(fxo_tmp_ssa_s437).y)));
        o1.xyz = (fxo_tmp_precise_s448).xyz;
        precise float4 fxo_tmp_precise_s449 = (asfloat(uint4(asuint(fxo_tmp_ssa_s431).y, asuint(fxo_tmp_ssa_s431).y, asuint(fxo_tmp_ssa_s431).y, asuint(fxo_tmp_ssa_s431).y)) * float4(g_jitteredViewProjMat[1][0], g_jitteredViewProjMat[1][1], g_jitteredViewProjMat[1][2], g_jitteredViewProjMat[1][3]));
        precise float4 fxo_tmp_precise_s450 = mad(asfloat(uint4(asuint(fxo_tmp_ssa_s431).x, asuint(fxo_tmp_ssa_s431).x, asuint(fxo_tmp_ssa_s431).x, asuint(fxo_tmp_ssa_s431).x)), float4(g_jitteredViewProjMat[0][0], g_jitteredViewProjMat[0][1], g_jitteredViewProjMat[0][2], g_jitteredViewProjMat[0][3]), fxo_tmp_precise_s449);
        precise float4 fxo_tmp_precise_s451 = mad(asfloat(uint4(asuint(fxo_tmp_ssa_s431).z, asuint(fxo_tmp_ssa_s431).z, asuint(fxo_tmp_ssa_s431).z, asuint(fxo_tmp_ssa_s431).z)), float4(g_jitteredViewProjMat[2][0], g_jitteredViewProjMat[2][1], g_jitteredViewProjMat[2][2], g_jitteredViewProjMat[2][3]), fxo_tmp_precise_s450);
        precise float4 fxo_tmp_precise_s452 = (fxo_tmp_precise_s451 + float4(g_jitteredViewProjMat[3][0], g_jitteredViewProjMat[3][1], g_jitteredViewProjMat[3][2], g_jitteredViewProjMat[3][3]));
        uint4 fxo_tmp_ssa_s453 = ((uint4)((asuint(asuint(v3.xxxx)) >> (asuint(uint4(0u, 8u, 16u, 0u)) & 31u)) & ((0xffffffffu >> ((32u - min(asuint(uint4(0u, 8u, 8u, 0u)), 32u)) & 31u)) & ((0u).xxxx - uint4(min(asuint(uint4(0u, 8u, 8u, 0u)), 32u) != 0u)))));
        uint4 fxo_tmp_ssa_s454 = asuint((float4(uint4(fxo_tmp_ssa_s453.y, fxo_tmp_ssa_s453.y, fxo_tmp_ssa_s453.z, fxo_tmp_ssa_s453.y))));
        uint4 fxo_tmp_expr_s455 = (asuint(v3.xxxx) & (255u).xxxx);
        uint4 fxo_tmp_ssa_s456 = asuint((float4(uint4(fxo_tmp_expr_s455.w, fxo_tmp_expr_s455.w, fxo_tmp_expr_s455.w, fxo_tmp_expr_s455.w))));
        precise float4 fxo_tmp_precise_s457 = mad(asfloat(uint4(fxo_tmp_ssa_s456.x, fxo_tmp_ssa_s456.x, fxo_tmp_ssa_s454.y, fxo_tmp_ssa_s454.z)), float4(0.0f, 0.007874016f, 0.007874016f, 0.007874016f), float4(0.0f, -1.0f, -1.0f, -1.0f));
        uint4 fxo_tmp_ssa_s458 = asuint((fxo_tmp_precise_s457));
        precise float4 fxo_tmp_precise_s459 = (asfloat(uint4(asuint(fxo_tmp_ssa_s458).w, asuint(fxo_tmp_ssa_s458).y, asuint(fxo_tmp_ssa_s458).z, asuint(fxo_tmp_ssa_s458).w)) * asfloat(r4.xyzx));
        uint4 fxo_tmp_ssa_s460 = asuint((fxo_tmp_precise_s459));
        precise float4 fxo_tmp_precise_s461 = mad(asfloat(r4.zxyz), asfloat(uint4(asuint(fxo_tmp_ssa_s458).y, asuint(fxo_tmp_ssa_s458).z, asuint(fxo_tmp_ssa_s458).w, asuint(fxo_tmp_ssa_s458).y)), (-asfloat(uint4(asuint(fxo_tmp_ssa_s460).x, asuint(fxo_tmp_ssa_s460).y, asuint(fxo_tmp_ssa_s460).z, asuint(fxo_tmp_ssa_s460).x))));
        uint4 fxo_tmp_ssa_s462 = asuint((fxo_tmp_precise_s461));
        precise float4 fxo_tmp_precise_s463 = mad(asfloat(r4.wwww), asfloat(uint4(asuint(fxo_tmp_ssa_s458).z, asuint(fxo_tmp_ssa_s458).w, asuint(fxo_tmp_ssa_s458).y, asuint(fxo_tmp_ssa_s458).z)), asfloat(uint4(asuint(fxo_tmp_ssa_s462).x, asuint(fxo_tmp_ssa_s462).y, asuint(fxo_tmp_ssa_s462).z, asuint(fxo_tmp_ssa_s462).x)));
        uint4 fxo_tmp_ssa_s464 = asuint((fxo_tmp_precise_s463));
        precise float4 fxo_tmp_precise_s465 = (asfloat(r4.zxyz) * asfloat(uint4(asuint(fxo_tmp_ssa_s464).x, asuint(fxo_tmp_ssa_s464).y, asuint(fxo_tmp_ssa_s464).z, asuint(fxo_tmp_ssa_s464).x)));
        uint4 fxo_tmp_ssa_s466 = asuint((fxo_tmp_precise_s465));
        precise float4 fxo_tmp_precise_s467 = mad(asfloat(r4.yzxy), asfloat(uint4(asuint(fxo_tmp_ssa_s464).y, asuint(fxo_tmp_ssa_s464).z, asuint(fxo_tmp_ssa_s464).x, asuint(fxo_tmp_ssa_s464).y)), (-asfloat(uint4(asuint(fxo_tmp_ssa_s466).x, asuint(fxo_tmp_ssa_s466).y, asuint(fxo_tmp_ssa_s466).z, asuint(fxo_tmp_ssa_s466).x))));
        uint4 fxo_tmp_ssa_s468 = asuint((fxo_tmp_precise_s467));
        precise float4 fxo_tmp_precise_s469 = mad(asfloat(uint4(asuint(fxo_tmp_ssa_s468).x, asuint(fxo_tmp_ssa_s468).y, asuint(fxo_tmp_ssa_s468).z, asuint(fxo_tmp_ssa_s468).x)), float4(2.0f, 2.0f, 2.0f, 0.0f), asfloat(uint4(asuint(fxo_tmp_ssa_s458).y, asuint(fxo_tmp_ssa_s458).z, asuint(fxo_tmp_ssa_s458).w, asuint(fxo_tmp_ssa_s458).y)));
        o2.xyz = (fxo_tmp_precise_s469).xyz;
        uint4 fxo_tmp_ssa_s470 = ((uint4)((asuint(asuint(v2.xxxx)) >> (asuint(uint4(0u, 8u, 16u, 0u)) & 31u)) & ((0xffffffffu >> ((32u - min(asuint(uint4(0u, 8u, 8u, 0u)), 32u)) & 31u)) & ((0u).xxxx - uint4(min(asuint(uint4(0u, 8u, 8u, 0u)), 32u) != 0u)))));
        uint4 fxo_tmp_ssa_s471 = asuint((float4(uint4(fxo_tmp_ssa_s470.y, fxo_tmp_ssa_s470.y, fxo_tmp_ssa_s470.z, fxo_tmp_ssa_s470.y))));
        uint4 fxo_tmp_expr_s472 = (asuint(v2.xxxx) & (255u).xxxx);
        uint4 fxo_tmp_ssa_s473 = asuint((float4(uint4(fxo_tmp_expr_s472.w, fxo_tmp_expr_s472.w, fxo_tmp_expr_s472.w, fxo_tmp_expr_s472.w))));
        precise float4 fxo_tmp_precise_s474 = mad(asfloat(uint4(fxo_tmp_ssa_s473.x, fxo_tmp_ssa_s473.x, fxo_tmp_ssa_s471.y, fxo_tmp_ssa_s471.z)), float4(0.0f, 0.007874016f, 0.007874016f, 0.007874016f), float4(0.0f, -1.0f, -1.0f, -1.0f));
        uint4 fxo_tmp_ssa_s475 = asuint((fxo_tmp_precise_s474));
        precise float4 fxo_tmp_precise_s476 = (asfloat(uint4(asuint(fxo_tmp_ssa_s475).w, asuint(fxo_tmp_ssa_s475).y, asuint(fxo_tmp_ssa_s475).z, asuint(fxo_tmp_ssa_s475).w)) * asfloat(r4.xyzx));
        uint4 fxo_tmp_ssa_s477 = asuint((fxo_tmp_precise_s476));
        precise float4 fxo_tmp_precise_s478 = mad(asfloat(r4.zxyz), asfloat(uint4(asuint(fxo_tmp_ssa_s475).y, asuint(fxo_tmp_ssa_s475).z, asuint(fxo_tmp_ssa_s475).w, asuint(fxo_tmp_ssa_s475).y)), (-asfloat(uint4(asuint(fxo_tmp_ssa_s477).x, asuint(fxo_tmp_ssa_s477).y, asuint(fxo_tmp_ssa_s477).z, asuint(fxo_tmp_ssa_s477).x))));
        uint4 fxo_tmp_ssa_s479 = asuint((fxo_tmp_precise_s478));
        precise float4 fxo_tmp_precise_s480 = mad(asfloat(r4.wwww), asfloat(uint4(asuint(fxo_tmp_ssa_s475).z, asuint(fxo_tmp_ssa_s475).w, asuint(fxo_tmp_ssa_s475).y, asuint(fxo_tmp_ssa_s475).z)), asfloat(uint4(asuint(fxo_tmp_ssa_s479).x, asuint(fxo_tmp_ssa_s479).y, asuint(fxo_tmp_ssa_s479).z, asuint(fxo_tmp_ssa_s479).x)));
        uint4 fxo_tmp_ssa_s481 = asuint((fxo_tmp_precise_s480));
        precise float4 fxo_tmp_precise_s482 = (asfloat(r4.zxyz) * asfloat(uint4(asuint(fxo_tmp_ssa_s481).x, asuint(fxo_tmp_ssa_s481).y, asuint(fxo_tmp_ssa_s481).z, asuint(fxo_tmp_ssa_s481).x)));
        uint4 fxo_tmp_ssa_s483 = asuint((fxo_tmp_precise_s482));
        precise float4 fxo_tmp_precise_s484 = mad(asfloat(r4.yzxy), asfloat(uint4(asuint(fxo_tmp_ssa_s481).y, asuint(fxo_tmp_ssa_s481).z, asuint(fxo_tmp_ssa_s481).x, asuint(fxo_tmp_ssa_s481).y)), (-asfloat(uint4(asuint(fxo_tmp_ssa_s483).x, asuint(fxo_tmp_ssa_s483).y, asuint(fxo_tmp_ssa_s483).z, asuint(fxo_tmp_ssa_s483).x))));
        uint4 fxo_tmp_ssa_s485 = asuint((fxo_tmp_precise_s484));
        precise float4 fxo_tmp_precise_s486 = mad(asfloat(uint4(asuint(fxo_tmp_ssa_s485).x, asuint(fxo_tmp_ssa_s485).y, asuint(fxo_tmp_ssa_s485).z, asuint(fxo_tmp_ssa_s485).x)), float4(2.0f, 2.0f, 2.0f, 0.0f), asfloat(uint4(asuint(fxo_tmp_ssa_s475).y, asuint(fxo_tmp_ssa_s475).z, asuint(fxo_tmp_ssa_s475).w, asuint(fxo_tmp_ssa_s475).y)));
        o3.xyz = (fxo_tmp_precise_s486).xyz;
        r0.xyz = asuint(fxo_tmp_ssa_s431).xyz;
        r0.w = (asuint(v2.xxxx) & (255u).xxxx).w;
        r1.w = asuint(fxo_tmp_ssa_s380).w;
        r3.yzw = asuint(fxo_tmp_ssa_s475).yzw;
        r6.xyzw = asuint(fxo_tmp_precise_s452).xyzw;
        r7.xy = asuint(fxo_tmp_ssa_s159).xy;
        r7.zw = asuint(fxo_tmp_ssa_s163).zw;
        r8.xyz = asuint(fxo_tmp_ssa_s485).xyz;
        r8.w = asuint(fxo_tmp_ssa_s428).w;
        r9.xyz = asuint(fxo_tmp_ssa_s483).xyz;
        r9.w = fxo_tmp_ssa_s401.w;
        r10.xyz = asuint(fxo_tmp_ssa_s399).xyz;
        r10.w = asuint(fxo_tmp_ssa_s345).w;
        r11.xy = fxo_tmp_ssa_s255.xy;
        r11.zw = fxo_tmp_ssa_s256.zw;
        r12.x = fxo_tmp_ssa_s406.x;
        r12.y = fxo_tmp_ssa_s407.y;
        r12.z = fxo_tmp_ssa_s377.z;
        r12.w = asuint((asuint(asfloat(uint4(fxo_tmp_ssa_s360.z, fxo_tmp_ssa_s360.z, fxo_tmp_ssa_s360.z, fxo_tmp_ssa_s360.w))) != 0u ? float4(0.0f, 0.0f, 1.0f, 1.0f) : float4(0.0f, 0.0f, -1.0f, -1.0f))).w;
        r13.xyz = asuint(fxo_tmp_ssa_s395).xyz;
        r14.xyz = asuint(fxo_tmp_ssa_s397).xyz;
        r14.w = fxo_tmp_ssa_s318.w;
        r15.xyz = asuint(fxo_tmp_ssa_s314).xyz;
    }
    else {
        uint4 fxo_ssa_1818_0 = asuint((asuint(asfloat(uint4(asuint(fxo_expr_97).w, asuint(fxo_expr_97).w, asuint(fxo_expr_97).w, asuint(fxo_expr_97).w))) != 0u ? asfloat(uint4(asuint(fxo_tmp_ssa_s182).x, asuint(fxo_tmp_ssa_s182).x, asuint(fxo_tmp_ssa_s182).y, asuint(fxo_tmp_ssa_s182).x)) : asfloat(uint4(asuint(fxo_tmp_ssa_s168).z, asuint(fxo_tmp_ssa_s168).z, asuint(fxo_tmp_ssa_s168).w, asuint(fxo_tmp_ssa_s168).z))));
        uint fxo_expr_98 = asuint(fxo_tmp_ssa_s173).x;
        uint4 fxo_expr_99 = uint4(fxo_expr_98, fxo_ssa_1818_0.y, fxo_ssa_1818_0.z, fxo_expr_98);
        float4 fxo_expr_100 = asfloat(fxo_expr_99);
        float4 fxo_expr_101 = dot(fxo_expr_100.xyz, fxo_expr_100.xyz).xxxx;
        uint4 fxo_ssa_1834_0 = asuint((rsqrt(asfloat(uint4(asuint(fxo_expr_101).w, asuint(fxo_expr_101).w, asuint(fxo_expr_101).w, asuint(fxo_expr_101).w)))));
        precise float4 fxo_precise_1839 = (asfloat(uint4(fxo_ssa_1834_0.w, fxo_ssa_1834_0.w, fxo_ssa_1834_0.w, fxo_ssa_1834_0.w)) * asfloat(uint4(asuint(fxo_tmp_ssa_s173).x, fxo_ssa_1818_0.y, fxo_ssa_1818_0.z, asuint(fxo_tmp_ssa_s173).x)));
        uint4 fxo_ssa_1839_0 = asuint((fxo_precise_1839));
        precise float4 fxo_tmp_precise_s193 = (asfloat(uint4(asuint(fxo_tmp_ssa_s76).w, asuint(fxo_tmp_ssa_s76).x, asuint(fxo_tmp_ssa_s76).y, asuint(fxo_tmp_ssa_s76).w)) * asfloat(r4.xyzx));
        uint4 fxo_tmp_ssa_s194 = asuint((fxo_tmp_precise_s193));
        precise float4 fxo_tmp_precise_s195 = mad(asfloat(r4.zxyz), asfloat(uint4(asuint(fxo_tmp_ssa_s76).x, asuint(fxo_tmp_ssa_s76).y, asuint(fxo_tmp_ssa_s76).w, asuint(fxo_tmp_ssa_s76).x)), (-asfloat(uint4(asuint(fxo_tmp_ssa_s194).x, asuint(fxo_tmp_ssa_s194).y, asuint(fxo_tmp_ssa_s194).z, asuint(fxo_tmp_ssa_s194).x))));
        uint4 fxo_tmp_ssa_s196 = asuint((fxo_tmp_precise_s195));
        precise float4 fxo_tmp_precise_s197 = mad(asfloat(r4.wwww), asfloat(uint4(asuint(fxo_tmp_ssa_s76).y, asuint(fxo_tmp_ssa_s76).w, asuint(fxo_tmp_ssa_s76).x, asuint(fxo_tmp_ssa_s76).y)), asfloat(uint4(asuint(fxo_tmp_ssa_s196).x, asuint(fxo_tmp_ssa_s196).y, asuint(fxo_tmp_ssa_s196).z, asuint(fxo_tmp_ssa_s196).x)));
        uint4 fxo_tmp_ssa_s198 = asuint((fxo_tmp_precise_s197));
        precise float4 fxo_tmp_precise_s199 = (asfloat(r4.zxyz) * asfloat(uint4(asuint(fxo_tmp_ssa_s198).x, asuint(fxo_tmp_ssa_s198).y, asuint(fxo_tmp_ssa_s198).z, asuint(fxo_tmp_ssa_s198).x)));
        uint4 fxo_tmp_ssa_s200 = asuint((fxo_tmp_precise_s199));
        precise float4 fxo_tmp_precise_s201 = mad(asfloat(r4.yzxy), asfloat(uint4(asuint(fxo_tmp_ssa_s198).y, asuint(fxo_tmp_ssa_s198).z, asuint(fxo_tmp_ssa_s198).x, asuint(fxo_tmp_ssa_s198).y)), (-asfloat(uint4(asuint(fxo_tmp_ssa_s200).x, asuint(fxo_tmp_ssa_s200).y, asuint(fxo_tmp_ssa_s200).z, asuint(fxo_tmp_ssa_s200).x))));
        uint4 fxo_tmp_ssa_s202 = asuint((fxo_tmp_precise_s201));
        precise float4 fxo_tmp_precise_s203 = mad(asfloat(uint4(asuint(fxo_tmp_ssa_s202).x, asuint(fxo_tmp_ssa_s202).y, asuint(fxo_tmp_ssa_s202).x, asuint(fxo_tmp_ssa_s202).z)), float4(2.0f, 2.0f, 0.0f, 2.0f), asfloat(uint4(asuint(fxo_tmp_ssa_s76).x, asuint(fxo_tmp_ssa_s76).y, asuint(fxo_tmp_ssa_s76).x, asuint(fxo_tmp_ssa_s76).w)));
        uint4 fxo_tmp_ssa_s204 = asuint((fxo_tmp_precise_s203));
        uint4 fxo_ssa_1901_0 = asuint((dot(asfloat(uint4(asuint(fxo_tmp_ssa_s137).y, asuint(fxo_tmp_ssa_s137).z, asuint(fxo_tmp_ssa_s137).x, asuint(fxo_tmp_ssa_s137).y)).xyz, asfloat(uint4(asuint(fxo_ssa_1839_0).x, asuint(fxo_ssa_1839_0).y, asuint(fxo_ssa_1839_0).z, asuint(fxo_ssa_1839_0).x)).xyz).xxxx));
        uint4 fxo_ssa_1908_0 = asuint((dot((-asfloat(uint4(asuint(fxo_tmp_ssa_s204).y, asuint(fxo_tmp_ssa_s204).w, asuint(fxo_tmp_ssa_s204).x, asuint(fxo_tmp_ssa_s204).y))).xyz, asfloat(uint4(asuint(fxo_ssa_1839_0).x, asuint(fxo_ssa_1839_0).y, asuint(fxo_ssa_1839_0).z, asuint(fxo_ssa_1839_0).x)).xyz).xxxx));
        precise float4 fxo_precise_1916 = (asfloat(uint4(fxo_ssa_1908_0.w, fxo_ssa_1908_0.w, fxo_ssa_1908_0.w, fxo_ssa_1908_0.w)) / asfloat(uint4(fxo_ssa_1901_0.z, fxo_ssa_1901_0.z, fxo_ssa_1901_0.z, fxo_ssa_1901_0.z)));
        uint4 fxo_ssa_1916_0 = asuint((fxo_precise_1916));
        precise float4 fxo_precise_1923 = mad(asfloat(uint4(asuint(fxo_tmp_ssa_s137).x, asuint(fxo_tmp_ssa_s137).y, asuint(fxo_tmp_ssa_s137).z, asuint(fxo_tmp_ssa_s137).x)), asfloat(uint4(asuint(fxo_ssa_1916_0).w, asuint(fxo_ssa_1916_0).w, asuint(fxo_ssa_1916_0).w, asuint(fxo_ssa_1916_0).w)), asfloat(uint4(asuint(fxo_tmp_ssa_s204).x, asuint(fxo_tmp_ssa_s204).y, asuint(fxo_tmp_ssa_s204).w, asuint(fxo_tmp_ssa_s204).x)));
        uint4 fxo_ssa_1923_0 = asuint((fxo_precise_1923));
        precise float4 fxo_precise_1932 = (asfloat(uint4(asuint(fxo_ssa_1839_0).z, asuint(fxo_ssa_1839_0).x, asuint(fxo_ssa_1839_0).y, asuint(fxo_ssa_1839_0).z)) * float4(1.0f, 0.0f, 0.0f, 0.0f));
        uint4 fxo_ssa_1932_0 = asuint((fxo_precise_1932));
        precise float4 fxo_precise_1942 = mad(asfloat(uint4(asuint(fxo_ssa_1839_0).x, asuint(fxo_ssa_1839_0).y, asuint(fxo_ssa_1839_0).z, asuint(fxo_ssa_1839_0).x)), float4(0.0f, 1.0f, 0.0f, 0.0f), (-asfloat(uint4(asuint(fxo_ssa_1932_0).x, asuint(fxo_ssa_1932_0).y, asuint(fxo_ssa_1932_0).z, asuint(fxo_ssa_1932_0).x))));
        uint4 fxo_ssa_1942_0 = asuint((fxo_precise_1942));
        precise float4 fxo_precise_1955 = (asfloat(uint4(asuint(fxo_ssa_1942_0).x, asuint(fxo_ssa_1942_0).y, asuint(fxo_ssa_1942_0).z, asuint(fxo_ssa_1942_0).x)) + float4(0.0f, -0.001f, 0.0f, 0.0f));
        uint4 fxo_ssa_1955_0 = asuint((fxo_precise_1955));
        uint4 fxo_expr_102 = asuint(fxo_ssa_1955_0);
        uint4 fxo_expr_103 = uint4(fxo_expr_102.x, fxo_expr_102.y, fxo_expr_102.x, fxo_expr_102.x);
        float4 fxo_expr_104 = asfloat(fxo_expr_103);
        float4 fxo_expr_105 = dot(fxo_expr_104.xy, fxo_expr_104.xy).xxxx;
        uint4 fxo_ssa_1972_0 = asuint((rsqrt(asfloat(uint4(asuint(fxo_expr_105).w, asuint(fxo_expr_105).w, asuint(fxo_expr_105).w, asuint(fxo_expr_105).w)))));
        precise float4 fxo_precise_1977 = (asfloat(uint4(fxo_ssa_1972_0.w, fxo_ssa_1972_0.w, fxo_ssa_1972_0.w, fxo_ssa_1972_0.w)) * asfloat(uint4(asuint(fxo_ssa_1955_0).x, asuint(fxo_ssa_1955_0).y, asuint(fxo_ssa_1955_0).z, asuint(fxo_ssa_1955_0).x)));
        uint4 fxo_ssa_1977_0 = asuint((fxo_precise_1977));
        precise float4 fxo_precise_1984 = (asfloat(uint4(asuint(fxo_ssa_1839_0).x, asuint(fxo_ssa_1839_0).y, asuint(fxo_ssa_1839_0).z, asuint(fxo_ssa_1839_0).x)) * asfloat(uint4(asuint(fxo_ssa_1977_0).x, asuint(fxo_ssa_1977_0).y, asuint(fxo_ssa_1977_0).z, asuint(fxo_ssa_1977_0).x)));
        uint4 fxo_ssa_1984_0 = asuint((fxo_precise_1984));
        precise float4 fxo_precise_1991 = mad(asfloat(uint4(asuint(fxo_ssa_1977_0).z, asuint(fxo_ssa_1977_0).x, asuint(fxo_ssa_1977_0).y, asuint(fxo_ssa_1977_0).z)), asfloat(uint4(asuint(fxo_ssa_1839_0).y, asuint(fxo_ssa_1839_0).z, asuint(fxo_ssa_1839_0).x, asuint(fxo_ssa_1839_0).y)), (-asfloat(uint4(asuint(fxo_ssa_1984_0).x, asuint(fxo_ssa_1984_0).y, asuint(fxo_ssa_1984_0).z, asuint(fxo_ssa_1984_0).x))));
        uint4 fxo_ssa_1991_0 = asuint((fxo_precise_1991));
        uint4 fxo_ssa_2001_0 = asuint((dot(asfloat(uint4(asuint(fxo_ssa_1923_0).z, asuint(fxo_ssa_1923_0).x, asuint(fxo_ssa_1923_0).z, asuint(fxo_ssa_1923_0).z)).xy, asfloat(uint4(asuint(fxo_ssa_1977_0).x, asuint(fxo_ssa_1977_0).y, asuint(fxo_ssa_1977_0).x, asuint(fxo_ssa_1977_0).x)).xy).xxxx));
        uint4 fxo_ssa_2008_0 = asuint((dot(asfloat(uint4(asuint(fxo_ssa_1923_0).x, asuint(fxo_ssa_1923_0).y, asuint(fxo_ssa_1923_0).z, asuint(fxo_ssa_1923_0).x)).xyz, asfloat(uint4(asuint(fxo_ssa_1991_0).x, asuint(fxo_ssa_1991_0).y, asuint(fxo_ssa_1991_0).z, asuint(fxo_ssa_1991_0).x)).xyz).xxxx));
        uint4 fxo_expr_106 = asuint(fxo_ssa_1916_0);
        uint4 fxo_expr_107 = uint4(fxo_expr_106.w, fxo_expr_106.w, fxo_expr_106.w, fxo_expr_106.w);
        bool4 fxo_expr_108 = ((0.0f).xxxx < asfloat(fxo_expr_107));
        float4 fxo_expr_109 = asfloat((fxo_expr_108) ? 0xffffffffu : 0u);
        uint4 fxo_ssa_2029_0 = asuint((dot(asfloat(uint4(asuint(fxo_ssa_1977_0).y, asuint(fxo_ssa_1977_0).x, asuint(fxo_ssa_1977_0).y, asuint(fxo_ssa_1977_0).y)).xy, asfloat(uint4(asuint(fxo_tmp_ssa_s137).x, asuint(fxo_tmp_ssa_s137).z, asuint(fxo_tmp_ssa_s137).x, asuint(fxo_tmp_ssa_s137).x)).xy).xxxx));
        uint4 fxo_ssa_2036_0 = asuint((dot(asfloat(uint4(asuint(fxo_ssa_1991_0).x, asuint(fxo_ssa_1991_0).y, asuint(fxo_ssa_1991_0).z, asuint(fxo_ssa_1991_0).x)).xyz, asfloat(uint4(asuint(fxo_tmp_ssa_s137).x, asuint(fxo_tmp_ssa_s137).y, asuint(fxo_tmp_ssa_s137).z, asuint(fxo_tmp_ssa_s137).x)).xyz).xxxx));
        uint4 fxo_expr_110 = uint4(fxo_ssa_2029_0.x, fxo_ssa_2036_0.y, fxo_ssa_1901_0.z, fxo_ssa_2029_0.x);
        float4 fxo_expr_111 = asfloat(fxo_expr_110);
        float4 fxo_expr_112 = dot(fxo_expr_111.xyz, fxo_expr_111.xyz).xxxx;
        uint4 fxo_ssa_2050_0 = asuint((rsqrt(asfloat(uint4(asuint(fxo_expr_112).w, asuint(fxo_expr_112).w, asuint(fxo_expr_112).w, asuint(fxo_expr_112).w)))));
        precise float4 fxo_precise_2055 = (asfloat(uint4(fxo_ssa_2050_0.w, fxo_ssa_2050_0.w, fxo_ssa_2050_0.w, fxo_ssa_2050_0.w)) * asfloat(uint4(fxo_ssa_2029_0.x, fxo_ssa_2036_0.y, fxo_ssa_2029_0.x, fxo_ssa_2029_0.x)));
        uint4 fxo_ssa_2055_0 = asuint((fxo_precise_2055));
        precise float4 fxo_precise_2062 = (asfloat(uint4(asuint(fxo_tmp_ssa_s80).y, asuint(fxo_tmp_ssa_s80).y, asuint(fxo_tmp_ssa_s80).y, asuint(fxo_tmp_ssa_s80).y)) * asfloat(uint4(asuint(fxo_ssa_2055_0).x, asuint(fxo_ssa_2055_0).y, asuint(fxo_ssa_2055_0).x, asuint(fxo_ssa_2055_0).x)));
        uint4 fxo_ssa_2062_0 = asuint((fxo_precise_2062));
        precise float4 fxo_precise_2069 = (asfloat(uint4(asuint(fxo_ssa_2062_0).x, asuint(fxo_ssa_2062_0).y, asuint(fxo_ssa_2062_0).x, asuint(fxo_ssa_2062_0).x)) * float4(asfloat(g_framesXY), g_arrayLength, g_parallax, g_UVscale).zzzz);
        uint4 fxo_ssa_2069_0 = asuint((fxo_precise_2069));
        uint fxo_expr_113 = fxo_ssa_2001_0.z;
        uint4 fxo_expr_114 = uint4(fxo_expr_113, fxo_expr_113, fxo_expr_113, fxo_ssa_2008_0.w);
        uint4 fxo_expr_115 = asuint(fxo_expr_109);
        uint4 fxo_expr_116 = uint4(fxo_expr_115.w, fxo_expr_115.w, fxo_expr_115.w, fxo_expr_115.w);
        uint4 fxo_expr_117 = (fxo_expr_114 & fxo_expr_116);
        precise float4 fxo_precise_2077 = mad(asfloat(uint4(fxo_expr_117.z, fxo_expr_117.z, fxo_expr_117.z, fxo_expr_117.w)), asfloat(uint4(asuint(fxo_tmp_ssa_s85).w, asuint(fxo_tmp_ssa_s85).w, asuint(fxo_tmp_ssa_s85).w, asuint(fxo_tmp_ssa_s85).w)), float4(0.0f, 0.0f, 0.5f, 0.5f));
        uint4 fxo_ssa_2077_0 = asuint((fxo_precise_2077));
        precise float4 fxo_precise_2089 = mad(asfloat(uint4(asuint(fxo_ssa_2077_0).z, asuint(fxo_ssa_2077_0).z, asuint(fxo_ssa_2077_0).z, asuint(fxo_ssa_2077_0).w)), asfloat(uint4(asuint(fxo_tmp_ssa_s80).y, asuint(fxo_tmp_ssa_s80).y, asuint(fxo_tmp_ssa_s80).y, asuint(fxo_tmp_ssa_s80).y)), asfloat(uint4(asuint(fxo_tmp_ssa_s163).z, asuint(fxo_tmp_ssa_s163).z, asuint(fxo_tmp_ssa_s163).z, asuint(fxo_tmp_ssa_s163).w)));
        uint4 fxo_ssa_2089_0 = asuint((fxo_precise_2089));
        uint4 fxo_tmp_ssa_s255 = asuint((float4(asfloat(2147483648u), asfloat(2147483648u), 0.0f, 0.0f)));
        uint4 fxo_tmp_ssa_s256 = asuint(((-float4(g_uvOffset.x, g_uvOffset.y, g_shadowBias, asfloat((g_useArraySlicesDistibution) ? 0xffffffffu : 0u)).xxxy)));
        precise float4 fxo_precise_2113 = (asfloat(uint4(asuint(fxo_ssa_2069_0).x, asuint(fxo_ssa_2069_0).y, asuint(fxo_ssa_2089_0).z, asuint(fxo_ssa_2089_0).w)) + asfloat(uint4(fxo_tmp_ssa_s255.x, fxo_tmp_ssa_s255.y, fxo_tmp_ssa_s256.z, fxo_tmp_ssa_s256.w)));
        o6.xyzw = (fxo_precise_2113).xyzw;
        uint4 fxo_tmp_ssa_s258 = asuint((frac(asfloat(uint4(asuint(fxo_tmp_ssa_s159).x, asuint(fxo_tmp_ssa_s159).x, asuint(fxo_tmp_ssa_s159).x, asuint(fxo_tmp_ssa_s159).y)))));
        precise float4 fxo_tmp_precise_s259 = ((-asfloat(uint4(fxo_tmp_ssa_s258.w, fxo_tmp_ssa_s258.w, fxo_tmp_ssa_s258.w, fxo_tmp_ssa_s258.w))) + asfloat(uint4(fxo_tmp_ssa_s258.z, fxo_tmp_ssa_s258.z, fxo_tmp_ssa_s258.z, fxo_tmp_ssa_s258.z)));
        uint4 fxo_tmp_ssa_s260 = asuint((fxo_tmp_precise_s259));
        uint4 fxo_tmp_ssa_s261 = asuint((ceil(asfloat(uint4(asuint(fxo_tmp_ssa_s260).w, asuint(fxo_tmp_ssa_s260).w, asuint(fxo_tmp_ssa_s260).w, asuint(fxo_tmp_ssa_s260).w)))));
        precise float4 fxo_tmp_precise_s262 = mad(asfloat(uint4(fxo_tmp_ssa_s261.w, fxo_tmp_ssa_s261.w, fxo_tmp_ssa_s261.w, fxo_tmp_ssa_s261.w)), float4(0.0f, 0.0f, 1.0f, -1.0f), float4(0.0f, 0.0f, 0.0f, 1.0f));
        uint4 fxo_tmp_ssa_s263 = asuint((fxo_tmp_precise_s262));
        precise float4 fxo_tmp_precise_s264 = (asfloat(uint4(asuint(fxo_tmp_ssa_s263).w, asuint(fxo_tmp_ssa_s263).z, asuint(fxo_tmp_ssa_s263).w, asuint(fxo_tmp_ssa_s263).w)) + asfloat(uint4(fxo_tmp_ssa_s160.x, fxo_tmp_ssa_s160.y, fxo_tmp_ssa_s160.x, fxo_tmp_ssa_s160.x)));
        uint4 fxo_tmp_ssa_s265 = asuint((fxo_tmp_precise_s264));
        precise float4 fxo_tmp_precise_s266 = (asfloat(uint4(asuint(fxo_tmp_ssa_s83).z, asuint(fxo_tmp_ssa_s83).z, asuint(fxo_tmp_ssa_s83).z, asuint(fxo_tmp_ssa_s83).z)) * asfloat(uint4(asuint(fxo_tmp_ssa_s265).x, asuint(fxo_tmp_ssa_s265).y, asuint(fxo_tmp_ssa_s265).x, asuint(fxo_tmp_ssa_s265).x)));
        uint4 fxo_tmp_ssa_s267 = asuint((fxo_tmp_precise_s266));
        precise float4 fxo_tmp_precise_s268 = mad(asfloat(uint4(asuint(fxo_tmp_ssa_s267).x, asuint(fxo_tmp_ssa_s267).y, asuint(fxo_tmp_ssa_s267).x, asuint(fxo_tmp_ssa_s267).x)), float4(2.0f, 2.0f, 0.0f, 0.0f), float4(-1.0f, -1.0f, 0.0f, 0.0f));
        uint4 fxo_tmp_ssa_s269 = asuint((fxo_tmp_precise_s268));
        uint4 fxo_tmp_expr_s270 = asuint(fxo_tmp_ssa_s269);
        uint4 fxo_tmp_expr_s271 = uint4(fxo_tmp_expr_s270.x, fxo_tmp_expr_s270.y, fxo_tmp_expr_s270.x, fxo_tmp_expr_s270.x);
        precise float4 fxo_tmp_expr_s272 = dot(float4(1.0f, 1.0f, 0.0f, 0.0f).xy, abs(asfloat(fxo_tmp_expr_s271)).xy).xxxx;
        precise float4 fxo_tmp_precise_s273 = ((-asfloat(uint4(asuint(fxo_tmp_expr_s272).w, asuint(fxo_tmp_expr_s272).w, asuint(fxo_tmp_expr_s272).w, asuint(fxo_tmp_expr_s272).w))) + (1.0f).xxxx);
        uint4 fxo_tmp_ssa_s274 = asuint((fxo_tmp_precise_s273));
        precise float4 fxo_tmp_precise_s275 = ((-abs(asfloat(uint4(asuint(fxo_tmp_ssa_s269).y, asuint(fxo_tmp_ssa_s269).y, asuint(fxo_tmp_ssa_s269).y, asuint(fxo_tmp_ssa_s269).x)))) + float4(0.0f, 0.0f, 1.0f, 1.0f));
        uint4 fxo_tmp_ssa_s276 = asuint((fxo_tmp_precise_s275));
        uint4 fxo_tmp_ssa_s277 = asuint((asfloat(((asfloat(uint4(asuint(fxo_tmp_ssa_s269).x, asuint(fxo_tmp_ssa_s269).y, asuint(fxo_tmp_ssa_s269).x, asuint(fxo_tmp_ssa_s269).x)) >= float4(0.0f, 0.0f, 0.0f, 0.0f))) ? 0xffffffffu : 0u)));
        uint fxo_tmp_expr_s278 = fxo_tmp_ssa_s277.x;
        uint4 fxo_tmp_expr_s279 = uint4(fxo_tmp_expr_s278, fxo_tmp_ssa_s277.y, fxo_tmp_expr_s278, fxo_tmp_expr_s278);
        precise float4 fxo_tmp_expr_s280 = (asuint(asfloat(fxo_tmp_expr_s279)) != 0u ? float4(1.0f, 1.0f, 0.0f, 0.0f) : float4(-1.0f, -1.0f, 0.0f, 0.0f));
        precise float4 fxo_tmp_precise_s281 = (asfloat(uint4(asuint(fxo_tmp_ssa_s276).z, asuint(fxo_tmp_ssa_s276).z, asuint(fxo_tmp_ssa_s276).z, asuint(fxo_tmp_ssa_s276).w)) * asfloat(uint4(asuint(fxo_tmp_expr_s280).x, asuint(fxo_tmp_expr_s280).x, asuint(fxo_tmp_expr_s280).x, asuint(fxo_tmp_expr_s280).y)));
        uint4 fxo_tmp_ssa_s282 = asuint((fxo_tmp_precise_s281));
        uint4 fxo_tmp_expr_s283 = asuint(fxo_tmp_ssa_s274);
        uint4 fxo_tmp_expr_s284 = uint4(fxo_tmp_expr_s283.x, fxo_tmp_expr_s283.x, fxo_tmp_expr_s283.x, fxo_tmp_expr_s283.x);
        bool4 fxo_tmp_expr_s285 = ((0.0f).xxxx >= asfloat(fxo_tmp_expr_s284));
        float4 fxo_tmp_expr_s286 = asfloat((fxo_tmp_expr_s285) ? 0xffffffffu : 0u);
        uint4 fxo_tmp_ssa_s287 = asuint((asuint(asfloat(uint4(asuint(fxo_tmp_expr_s286).w, asuint(fxo_tmp_expr_s286).w, asuint(fxo_tmp_expr_s286).w, asuint(fxo_tmp_expr_s286).w))) != 0u ? asfloat(uint4(asuint(fxo_tmp_ssa_s282).z, asuint(fxo_tmp_ssa_s282).z, asuint(fxo_tmp_ssa_s282).w, asuint(fxo_tmp_ssa_s282).z)) : asfloat(uint4(asuint(fxo_tmp_ssa_s269).x, asuint(fxo_tmp_ssa_s269).x, asuint(fxo_tmp_ssa_s269).y, asuint(fxo_tmp_ssa_s269).x))));
        uint4 fxo_tmp_expr_s288 = uint4(asuint(fxo_tmp_ssa_s274).x, fxo_tmp_ssa_s287.y, fxo_tmp_ssa_s287.z, asuint(fxo_tmp_ssa_s274).x);
        float4 fxo_tmp_expr_s289 = asfloat(fxo_tmp_expr_s288);
        float4 fxo_tmp_expr_s290 = dot(fxo_tmp_expr_s289.xyz, fxo_tmp_expr_s289.xyz).xxxx;
        uint4 fxo_tmp_ssa_s291 = asuint((rsqrt(asfloat(uint4(asuint(fxo_tmp_expr_s290).w, asuint(fxo_tmp_expr_s290).w, asuint(fxo_tmp_expr_s290).w, asuint(fxo_tmp_expr_s290).w)))));
        precise float4 fxo_tmp_precise_s292 = (asfloat(uint4(fxo_tmp_ssa_s291.w, fxo_tmp_ssa_s291.w, fxo_tmp_ssa_s291.w, fxo_tmp_ssa_s291.w)) * asfloat(uint4(asuint(fxo_tmp_ssa_s274).x, fxo_tmp_ssa_s287.y, fxo_tmp_ssa_s287.z, asuint(fxo_tmp_ssa_s274).x)));
        uint4 fxo_tmp_ssa_s293 = asuint((fxo_tmp_precise_s292));
        uint4 fxo_tmp_ssa_s294 = asuint((dot(asfloat(uint4(asuint(fxo_tmp_ssa_s137).y, asuint(fxo_tmp_ssa_s137).z, asuint(fxo_tmp_ssa_s137).x, asuint(fxo_tmp_ssa_s137).y)).xyz, asfloat(uint4(asuint(fxo_tmp_ssa_s293).x, asuint(fxo_tmp_ssa_s293).y, asuint(fxo_tmp_ssa_s293).z, asuint(fxo_tmp_ssa_s293).x)).xyz).xxxx));
        uint4 fxo_tmp_ssa_s295 = asuint((dot((-asfloat(uint4(asuint(fxo_tmp_ssa_s204).y, asuint(fxo_tmp_ssa_s204).w, asuint(fxo_tmp_ssa_s204).x, asuint(fxo_tmp_ssa_s204).y))).xyz, asfloat(uint4(asuint(fxo_tmp_ssa_s293).x, asuint(fxo_tmp_ssa_s293).y, asuint(fxo_tmp_ssa_s293).z, asuint(fxo_tmp_ssa_s293).x)).xyz).xxxx));
        precise float4 fxo_tmp_precise_s296 = (asfloat(uint4(fxo_tmp_ssa_s295.w, fxo_tmp_ssa_s295.w, fxo_tmp_ssa_s295.w, fxo_tmp_ssa_s295.w)) / asfloat(uint4(fxo_tmp_ssa_s294.z, fxo_tmp_ssa_s294.z, fxo_tmp_ssa_s294.z, fxo_tmp_ssa_s294.z)));
        uint4 fxo_tmp_ssa_s297 = asuint((fxo_tmp_precise_s296));
        precise float4 fxo_tmp_precise_s298 = mad(asfloat(uint4(asuint(fxo_tmp_ssa_s137).x, asuint(fxo_tmp_ssa_s137).y, asuint(fxo_tmp_ssa_s137).z, asuint(fxo_tmp_ssa_s137).x)), asfloat(uint4(asuint(fxo_tmp_ssa_s297).w, asuint(fxo_tmp_ssa_s297).w, asuint(fxo_tmp_ssa_s297).w, asuint(fxo_tmp_ssa_s297).w)), asfloat(uint4(asuint(fxo_tmp_ssa_s204).x, asuint(fxo_tmp_ssa_s204).y, asuint(fxo_tmp_ssa_s204).w, asuint(fxo_tmp_ssa_s204).x)));
        uint4 fxo_tmp_ssa_s299 = asuint((fxo_tmp_precise_s298));
        precise float4 fxo_tmp_precise_s300 = (asfloat(uint4(asuint(fxo_tmp_ssa_s293).z, asuint(fxo_tmp_ssa_s293).x, asuint(fxo_tmp_ssa_s293).y, asuint(fxo_tmp_ssa_s293).z)) * float4(1.0f, 0.0f, 0.0f, 0.0f));
        uint4 fxo_tmp_ssa_s301 = asuint((fxo_tmp_precise_s300));
        precise float4 fxo_tmp_precise_s302 = mad(asfloat(uint4(asuint(fxo_tmp_ssa_s293).x, asuint(fxo_tmp_ssa_s293).y, asuint(fxo_tmp_ssa_s293).z, asuint(fxo_tmp_ssa_s293).x)), float4(0.0f, 1.0f, 0.0f, 0.0f), (-asfloat(uint4(asuint(fxo_tmp_ssa_s301).x, asuint(fxo_tmp_ssa_s301).y, asuint(fxo_tmp_ssa_s301).z, asuint(fxo_tmp_ssa_s301).x))));
        uint4 fxo_tmp_ssa_s303 = asuint((fxo_tmp_precise_s302));
        precise float4 fxo_tmp_precise_s304 = (asfloat(uint4(asuint(fxo_tmp_ssa_s303).x, asuint(fxo_tmp_ssa_s303).y, asuint(fxo_tmp_ssa_s303).z, asuint(fxo_tmp_ssa_s303).x)) + float4(0.0f, -0.001f, 0.0f, 0.0f));
        uint4 fxo_tmp_ssa_s305 = asuint((fxo_tmp_precise_s304));
        uint4 fxo_tmp_expr_s306 = asuint(fxo_tmp_ssa_s305);
        uint4 fxo_tmp_expr_s307 = uint4(fxo_tmp_expr_s306.x, fxo_tmp_expr_s306.y, fxo_tmp_expr_s306.x, fxo_tmp_expr_s306.x);
        float4 fxo_tmp_expr_s308 = asfloat(fxo_tmp_expr_s307);
        float4 fxo_tmp_expr_s309 = dot(fxo_tmp_expr_s308.xy, fxo_tmp_expr_s308.xy).xxxx;
        uint4 fxo_tmp_ssa_s310 = asuint((rsqrt(asfloat(uint4(asuint(fxo_tmp_expr_s309).w, asuint(fxo_tmp_expr_s309).w, asuint(fxo_tmp_expr_s309).w, asuint(fxo_tmp_expr_s309).w)))));
        precise float4 fxo_tmp_precise_s311 = (asfloat(uint4(fxo_tmp_ssa_s310.w, fxo_tmp_ssa_s310.w, fxo_tmp_ssa_s310.w, fxo_tmp_ssa_s310.w)) * asfloat(uint4(asuint(fxo_tmp_ssa_s305).x, asuint(fxo_tmp_ssa_s305).y, asuint(fxo_tmp_ssa_s305).z, asuint(fxo_tmp_ssa_s305).x)));
        uint4 fxo_tmp_ssa_s312 = asuint((fxo_tmp_precise_s311));
        precise float4 fxo_tmp_precise_s313 = (asfloat(uint4(asuint(fxo_tmp_ssa_s293).x, asuint(fxo_tmp_ssa_s293).y, asuint(fxo_tmp_ssa_s293).z, asuint(fxo_tmp_ssa_s293).x)) * asfloat(uint4(asuint(fxo_tmp_ssa_s312).x, asuint(fxo_tmp_ssa_s312).y, asuint(fxo_tmp_ssa_s312).z, asuint(fxo_tmp_ssa_s312).x)));
        uint4 fxo_tmp_ssa_s314 = asuint((fxo_tmp_precise_s313));
        precise float4 fxo_tmp_precise_s315 = mad(asfloat(uint4(asuint(fxo_tmp_ssa_s312).z, asuint(fxo_tmp_ssa_s312).x, asuint(fxo_tmp_ssa_s312).y, asuint(fxo_tmp_ssa_s312).z)), asfloat(uint4(asuint(fxo_tmp_ssa_s293).y, asuint(fxo_tmp_ssa_s293).z, asuint(fxo_tmp_ssa_s293).x, asuint(fxo_tmp_ssa_s293).y)), (-asfloat(uint4(asuint(fxo_tmp_ssa_s314).x, asuint(fxo_tmp_ssa_s314).y, asuint(fxo_tmp_ssa_s314).z, asuint(fxo_tmp_ssa_s314).x))));
        uint4 fxo_tmp_ssa_s316 = asuint((fxo_tmp_precise_s315));
        uint4 fxo_tmp_ssa_s317 = asuint((dot(asfloat(uint4(asuint(fxo_tmp_ssa_s299).z, asuint(fxo_tmp_ssa_s299).x, asuint(fxo_tmp_ssa_s299).z, asuint(fxo_tmp_ssa_s299).z)).xy, asfloat(uint4(asuint(fxo_tmp_ssa_s312).x, asuint(fxo_tmp_ssa_s312).y, asuint(fxo_tmp_ssa_s312).x, asuint(fxo_tmp_ssa_s312).x)).xy).xxxx));
        uint4 fxo_tmp_ssa_s318 = asuint((dot(asfloat(uint4(asuint(fxo_tmp_ssa_s299).x, asuint(fxo_tmp_ssa_s299).y, asuint(fxo_tmp_ssa_s299).z, asuint(fxo_tmp_ssa_s299).x)).xyz, asfloat(uint4(asuint(fxo_tmp_ssa_s316).x, asuint(fxo_tmp_ssa_s316).y, asuint(fxo_tmp_ssa_s316).z, asuint(fxo_tmp_ssa_s316).x)).xyz).xxxx));
        uint4 fxo_tmp_expr_s319 = asuint(fxo_tmp_ssa_s297);
        uint4 fxo_tmp_expr_s320 = uint4(fxo_tmp_expr_s319.w, fxo_tmp_expr_s319.w, fxo_tmp_expr_s319.w, fxo_tmp_expr_s319.w);
        bool4 fxo_tmp_expr_s321 = ((0.0f).xxxx < asfloat(fxo_tmp_expr_s320));
        float4 fxo_tmp_expr_s322 = asfloat((fxo_tmp_expr_s321) ? 0xffffffffu : 0u);
        uint4 fxo_tmp_ssa_s323 = asuint((dot(asfloat(uint4(asuint(fxo_tmp_ssa_s312).y, asuint(fxo_tmp_ssa_s312).x, asuint(fxo_tmp_ssa_s312).y, asuint(fxo_tmp_ssa_s312).y)).xy, asfloat(uint4(asuint(fxo_tmp_ssa_s137).x, asuint(fxo_tmp_ssa_s137).z, asuint(fxo_tmp_ssa_s137).x, asuint(fxo_tmp_ssa_s137).x)).xy).xxxx));
        uint4 fxo_tmp_ssa_s324 = asuint((dot(asfloat(uint4(asuint(fxo_tmp_ssa_s316).x, asuint(fxo_tmp_ssa_s316).y, asuint(fxo_tmp_ssa_s316).z, asuint(fxo_tmp_ssa_s316).x)).xyz, asfloat(uint4(asuint(fxo_tmp_ssa_s137).x, asuint(fxo_tmp_ssa_s137).y, asuint(fxo_tmp_ssa_s137).z, asuint(fxo_tmp_ssa_s137).x)).xyz).xxxx));
        uint4 fxo_tmp_expr_s325 = uint4(fxo_tmp_ssa_s323.x, fxo_tmp_ssa_s324.y, fxo_tmp_ssa_s294.z, fxo_tmp_ssa_s323.x);
        float4 fxo_tmp_expr_s326 = asfloat(fxo_tmp_expr_s325);
        float4 fxo_tmp_expr_s327 = dot(fxo_tmp_expr_s326.xyz, fxo_tmp_expr_s326.xyz).xxxx;
        uint4 fxo_tmp_ssa_s328 = asuint((rsqrt(asfloat(uint4(asuint(fxo_tmp_expr_s327).w, asuint(fxo_tmp_expr_s327).w, asuint(fxo_tmp_expr_s327).w, asuint(fxo_tmp_expr_s327).w)))));
        precise float4 fxo_tmp_precise_s329 = (asfloat(uint4(fxo_tmp_ssa_s328.w, fxo_tmp_ssa_s328.w, fxo_tmp_ssa_s328.w, fxo_tmp_ssa_s328.w)) * asfloat(uint4(fxo_tmp_ssa_s323.x, fxo_tmp_ssa_s324.y, fxo_tmp_ssa_s323.x, fxo_tmp_ssa_s323.x)));
        uint4 fxo_tmp_ssa_s330 = asuint((fxo_tmp_precise_s329));
        precise float4 fxo_tmp_precise_s331 = (asfloat(uint4(asuint(fxo_tmp_ssa_s80).y, asuint(fxo_tmp_ssa_s80).y, asuint(fxo_tmp_ssa_s80).y, asuint(fxo_tmp_ssa_s80).y)) * asfloat(uint4(asuint(fxo_tmp_ssa_s330).x, asuint(fxo_tmp_ssa_s330).y, asuint(fxo_tmp_ssa_s330).x, asuint(fxo_tmp_ssa_s330).x)));
        uint4 fxo_tmp_ssa_s332 = asuint((fxo_tmp_precise_s331));
        precise float4 fxo_tmp_precise_s333 = (asfloat(uint4(asuint(fxo_tmp_ssa_s332).x, asuint(fxo_tmp_ssa_s332).y, asuint(fxo_tmp_ssa_s332).x, asuint(fxo_tmp_ssa_s332).x)) * float4(asfloat(g_framesXY), g_arrayLength, g_parallax, g_UVscale).zzzz);
        uint4 fxo_tmp_ssa_s334 = asuint((fxo_tmp_precise_s333));
        uint fxo_tmp_expr_s335 = fxo_tmp_ssa_s317.z;
        uint4 fxo_tmp_expr_s336 = uint4(fxo_tmp_expr_s335, fxo_tmp_ssa_s318.w, fxo_tmp_expr_s335, fxo_tmp_expr_s335);
        uint4 fxo_tmp_expr_s337 = asuint(fxo_tmp_expr_s322);
        uint4 fxo_tmp_expr_s338 = uint4(fxo_tmp_expr_s337.w, fxo_tmp_expr_s337.w, fxo_tmp_expr_s337.w, fxo_tmp_expr_s337.w);
        uint4 fxo_tmp_expr_s339 = (fxo_tmp_expr_s336 & fxo_tmp_expr_s338);
        precise float4 fxo_tmp_precise_s340 = mad(asfloat(uint4(fxo_tmp_expr_s339.x, fxo_tmp_expr_s339.y, fxo_tmp_expr_s339.x, fxo_tmp_expr_s339.x)), asfloat(uint4(asuint(fxo_tmp_ssa_s85).w, asuint(fxo_tmp_ssa_s85).w, asuint(fxo_tmp_ssa_s85).w, asuint(fxo_tmp_ssa_s85).w)), float4(0.5f, 0.5f, 0.0f, 0.0f));
        uint4 fxo_tmp_ssa_s341 = asuint((fxo_tmp_precise_s340));
        precise float4 fxo_tmp_precise_s342 = mad(asfloat(uint4(asuint(fxo_tmp_ssa_s263).z, asuint(fxo_tmp_ssa_s263).z, asuint(fxo_tmp_ssa_s263).z, asuint(fxo_tmp_ssa_s263).w)), asfloat(uint4(asuint(fxo_tmp_ssa_s80).y, asuint(fxo_tmp_ssa_s80).y, asuint(fxo_tmp_ssa_s80).y, asuint(fxo_tmp_ssa_s80).y)), asfloat(uint4(asuint(fxo_tmp_ssa_s163).z, asuint(fxo_tmp_ssa_s163).z, asuint(fxo_tmp_ssa_s163).z, asuint(fxo_tmp_ssa_s163).w)));
        uint4 fxo_tmp_ssa_s343 = asuint((fxo_tmp_precise_s342));
        precise float4 fxo_tmp_precise_s344 = mad(asfloat(uint4(asuint(fxo_tmp_ssa_s341).x, asuint(fxo_tmp_ssa_s341).x, asuint(fxo_tmp_ssa_s341).x, asuint(fxo_tmp_ssa_s341).y)), asfloat(uint4(asuint(fxo_tmp_ssa_s80).y, asuint(fxo_tmp_ssa_s80).y, asuint(fxo_tmp_ssa_s80).y, asuint(fxo_tmp_ssa_s80).y)), asfloat(uint4(asuint(fxo_tmp_ssa_s343).z, asuint(fxo_tmp_ssa_s343).z, asuint(fxo_tmp_ssa_s343).z, asuint(fxo_tmp_ssa_s343).w)));
        uint4 fxo_tmp_ssa_s345 = asuint((fxo_tmp_precise_s344));
        precise float4 fxo_tmp_precise_s346 = (asfloat(uint4(fxo_tmp_ssa_s255.x, fxo_tmp_ssa_s255.y, fxo_tmp_ssa_s256.z, fxo_tmp_ssa_s256.w)) + asfloat(uint4(asuint(fxo_tmp_ssa_s334).x, asuint(fxo_tmp_ssa_s334).y, asuint(fxo_tmp_ssa_s345).z, asuint(fxo_tmp_ssa_s345).w)));
        o7.xyzw = (fxo_tmp_precise_s346).xyzw;
        precise float4 fxo_tmp_precise_s347 = (asfloat(uint4(fxo_tmp_ssa_s160.x, fxo_tmp_ssa_s160.x, fxo_tmp_ssa_s160.x, fxo_tmp_ssa_s160.y)) + float4(0.0f, 0.0f, 1.0f, 1.0f));
        uint4 fxo_tmp_ssa_s348 = asuint((fxo_tmp_precise_s347));
        precise float4 fxo_tmp_precise_s349 = (asfloat(uint4(asuint(fxo_tmp_ssa_s83).z, asuint(fxo_tmp_ssa_s83).z, asuint(fxo_tmp_ssa_s83).z, asuint(fxo_tmp_ssa_s83).z)) * asfloat(uint4(asuint(fxo_tmp_ssa_s348).z, asuint(fxo_tmp_ssa_s348).z, asuint(fxo_tmp_ssa_s348).z, asuint(fxo_tmp_ssa_s348).w)));
        uint4 fxo_tmp_ssa_s350 = asuint((fxo_tmp_precise_s349));
        precise float4 fxo_tmp_precise_s351 = mad(asfloat(uint4(asuint(fxo_tmp_ssa_s350).z, asuint(fxo_tmp_ssa_s350).z, asuint(fxo_tmp_ssa_s350).z, asuint(fxo_tmp_ssa_s350).w)), float4(0.0f, 0.0f, 2.0f, 2.0f), float4(0.0f, 0.0f, -1.0f, -1.0f));
        uint4 fxo_tmp_ssa_s352 = asuint((fxo_tmp_precise_s351));
        uint4 fxo_tmp_expr_s353 = asuint(fxo_tmp_ssa_s352);
        uint4 fxo_tmp_expr_s354 = uint4(fxo_tmp_expr_s353.z, fxo_tmp_expr_s353.w, fxo_tmp_expr_s353.z, fxo_tmp_expr_s353.z);
        precise float4 fxo_tmp_expr_s355 = dot(float4(1.0f, 1.0f, 0.0f, 0.0f).xy, abs(asfloat(fxo_tmp_expr_s354)).xy).xxxx;
        precise float4 fxo_tmp_precise_s356 = ((-asfloat(uint4(asuint(fxo_tmp_expr_s355).w, asuint(fxo_tmp_expr_s355).w, asuint(fxo_tmp_expr_s355).w, asuint(fxo_tmp_expr_s355).w))) + (1.0f).xxxx);
        uint4 fxo_tmp_ssa_s357 = asuint((fxo_tmp_precise_s356));
        precise float4 fxo_tmp_precise_s358 = ((-abs(asfloat(uint4(asuint(fxo_tmp_ssa_s352).w, asuint(fxo_tmp_ssa_s352).z, asuint(fxo_tmp_ssa_s352).w, asuint(fxo_tmp_ssa_s352).w)))) + float4(1.0f, 1.0f, 0.0f, 0.0f));
        uint4 fxo_tmp_ssa_s359 = asuint((fxo_tmp_precise_s358));
        uint4 fxo_tmp_ssa_s360 = asuint((asfloat(((asfloat(uint4(asuint(fxo_tmp_ssa_s352).z, asuint(fxo_tmp_ssa_s352).z, asuint(fxo_tmp_ssa_s352).z, asuint(fxo_tmp_ssa_s352).w)) >= float4(0.0f, 0.0f, 0.0f, 0.0f))) ? 0xffffffffu : 0u)));
        uint fxo_tmp_expr_s361 = fxo_tmp_ssa_s360.z;
        uint4 fxo_tmp_expr_s362 = uint4(fxo_tmp_expr_s361, fxo_tmp_expr_s361, fxo_tmp_expr_s361, fxo_tmp_ssa_s360.w);
        precise float4 fxo_tmp_expr_s363 = (asuint(asfloat(fxo_tmp_expr_s362)) != 0u ? float4(0.0f, 0.0f, 1.0f, 1.0f) : float4(0.0f, 0.0f, -1.0f, -1.0f));
        precise float4 fxo_tmp_precise_s364 = (asfloat(uint4(asuint(fxo_tmp_expr_s363).z, asuint(fxo_tmp_expr_s363).w, asuint(fxo_tmp_expr_s363).z, asuint(fxo_tmp_expr_s363).z)) * asfloat(uint4(asuint(fxo_tmp_ssa_s359).x, asuint(fxo_tmp_ssa_s359).y, asuint(fxo_tmp_ssa_s359).x, asuint(fxo_tmp_ssa_s359).x)));
        uint4 fxo_tmp_ssa_s365 = asuint((fxo_tmp_precise_s364));
        uint4 fxo_tmp_expr_s366 = asuint(fxo_tmp_ssa_s357);
        uint4 fxo_tmp_expr_s367 = uint4(fxo_tmp_expr_s366.x, fxo_tmp_expr_s366.x, fxo_tmp_expr_s366.x, fxo_tmp_expr_s366.x);
        bool4 fxo_tmp_expr_s368 = ((0.0f).xxxx >= asfloat(fxo_tmp_expr_s367));
        float4 fxo_tmp_expr_s369 = asfloat((fxo_tmp_expr_s368) ? 0xffffffffu : 0u);
        uint4 fxo_tmp_ssa_s370 = asuint((asuint(asfloat(uint4(asuint(fxo_tmp_expr_s369).w, asuint(fxo_tmp_expr_s369).w, asuint(fxo_tmp_expr_s369).w, asuint(fxo_tmp_expr_s369).w))) != 0u ? asfloat(uint4(asuint(fxo_tmp_ssa_s365).x, asuint(fxo_tmp_ssa_s365).x, asuint(fxo_tmp_ssa_s365).y, asuint(fxo_tmp_ssa_s365).x)) : asfloat(uint4(asuint(fxo_tmp_ssa_s352).z, asuint(fxo_tmp_ssa_s352).z, asuint(fxo_tmp_ssa_s352).w, asuint(fxo_tmp_ssa_s352).z))));
        uint4 fxo_tmp_expr_s371 = uint4(asuint(fxo_tmp_ssa_s357).x, fxo_tmp_ssa_s370.y, fxo_tmp_ssa_s370.z, asuint(fxo_tmp_ssa_s357).x);
        float4 fxo_tmp_expr_s372 = asfloat(fxo_tmp_expr_s371);
        float4 fxo_tmp_expr_s373 = dot(fxo_tmp_expr_s372.xyz, fxo_tmp_expr_s372.xyz).xxxx;
        uint4 fxo_tmp_ssa_s374 = asuint((rsqrt(asfloat(uint4(asuint(fxo_tmp_expr_s373).w, asuint(fxo_tmp_expr_s373).w, asuint(fxo_tmp_expr_s373).w, asuint(fxo_tmp_expr_s373).w)))));
        precise float4 fxo_tmp_precise_s375 = (asfloat(uint4(fxo_tmp_ssa_s374.w, fxo_tmp_ssa_s374.w, fxo_tmp_ssa_s374.w, fxo_tmp_ssa_s374.w)) * asfloat(uint4(asuint(fxo_tmp_ssa_s357).x, fxo_tmp_ssa_s370.y, fxo_tmp_ssa_s370.z, asuint(fxo_tmp_ssa_s357).x)));
        uint4 fxo_tmp_ssa_s376 = asuint((fxo_tmp_precise_s375));
        uint4 fxo_tmp_ssa_s377 = asuint((dot(asfloat(uint4(asuint(fxo_tmp_ssa_s137).y, asuint(fxo_tmp_ssa_s137).z, asuint(fxo_tmp_ssa_s137).x, asuint(fxo_tmp_ssa_s137).y)).xyz, asfloat(uint4(asuint(fxo_tmp_ssa_s376).x, asuint(fxo_tmp_ssa_s376).y, asuint(fxo_tmp_ssa_s376).z, asuint(fxo_tmp_ssa_s376).x)).xyz).xxxx));
        uint4 fxo_tmp_ssa_s378 = asuint((dot((-asfloat(uint4(asuint(fxo_tmp_ssa_s204).y, asuint(fxo_tmp_ssa_s204).w, asuint(fxo_tmp_ssa_s204).x, asuint(fxo_tmp_ssa_s204).y))).xyz, asfloat(uint4(asuint(fxo_tmp_ssa_s376).x, asuint(fxo_tmp_ssa_s376).y, asuint(fxo_tmp_ssa_s376).z, asuint(fxo_tmp_ssa_s376).x)).xyz).xxxx));
        precise float4 fxo_tmp_precise_s379 = (asfloat(uint4(fxo_tmp_ssa_s378.w, fxo_tmp_ssa_s378.w, fxo_tmp_ssa_s378.w, fxo_tmp_ssa_s378.w)) / asfloat(uint4(fxo_tmp_ssa_s377.z, fxo_tmp_ssa_s377.z, fxo_tmp_ssa_s377.z, fxo_tmp_ssa_s377.z)));
        uint4 fxo_tmp_ssa_s380 = asuint((fxo_tmp_precise_s379));
        precise float4 fxo_tmp_precise_s381 = mad(asfloat(uint4(asuint(fxo_tmp_ssa_s137).x, asuint(fxo_tmp_ssa_s137).y, asuint(fxo_tmp_ssa_s137).x, asuint(fxo_tmp_ssa_s137).z)), asfloat(uint4(asuint(fxo_tmp_ssa_s380).w, asuint(fxo_tmp_ssa_s380).w, asuint(fxo_tmp_ssa_s380).w, asuint(fxo_tmp_ssa_s380).w)), asfloat(uint4(asuint(fxo_tmp_ssa_s204).x, asuint(fxo_tmp_ssa_s204).y, asuint(fxo_tmp_ssa_s204).x, asuint(fxo_tmp_ssa_s204).w)));
        uint4 fxo_tmp_ssa_s382 = asuint((fxo_tmp_precise_s381));
        precise float4 fxo_tmp_precise_s383 = (asfloat(uint4(asuint(fxo_tmp_ssa_s376).z, asuint(fxo_tmp_ssa_s376).x, asuint(fxo_tmp_ssa_s376).y, asuint(fxo_tmp_ssa_s376).z)) * float4(1.0f, 0.0f, 0.0f, 0.0f));
        uint4 fxo_tmp_ssa_s384 = asuint((fxo_tmp_precise_s383));
        precise float4 fxo_tmp_precise_s385 = mad(asfloat(uint4(asuint(fxo_tmp_ssa_s376).x, asuint(fxo_tmp_ssa_s376).y, asuint(fxo_tmp_ssa_s376).z, asuint(fxo_tmp_ssa_s376).x)), float4(0.0f, 1.0f, 0.0f, 0.0f), (-asfloat(uint4(asuint(fxo_tmp_ssa_s384).x, asuint(fxo_tmp_ssa_s384).y, asuint(fxo_tmp_ssa_s384).z, asuint(fxo_tmp_ssa_s384).x))));
        uint4 fxo_tmp_ssa_s386 = asuint((fxo_tmp_precise_s385));
        precise float4 fxo_tmp_precise_s387 = (asfloat(uint4(asuint(fxo_tmp_ssa_s386).x, asuint(fxo_tmp_ssa_s386).y, asuint(fxo_tmp_ssa_s386).z, asuint(fxo_tmp_ssa_s386).x)) + float4(0.0f, -0.001f, 0.0f, 0.0f));
        uint4 fxo_tmp_ssa_s388 = asuint((fxo_tmp_precise_s387));
        uint4 fxo_tmp_expr_s389 = asuint(fxo_tmp_ssa_s388);
        uint4 fxo_tmp_expr_s390 = uint4(fxo_tmp_expr_s389.x, fxo_tmp_expr_s389.y, fxo_tmp_expr_s389.x, fxo_tmp_expr_s389.x);
        float4 fxo_tmp_expr_s391 = asfloat(fxo_tmp_expr_s390);
        float4 fxo_tmp_expr_s392 = dot(fxo_tmp_expr_s391.xy, fxo_tmp_expr_s391.xy).xxxx;
        uint4 fxo_tmp_ssa_s393 = asuint((rsqrt(asfloat(uint4(asuint(fxo_tmp_expr_s392).z, asuint(fxo_tmp_expr_s392).z, asuint(fxo_tmp_expr_s392).z, asuint(fxo_tmp_expr_s392).z)))));
        precise float4 fxo_tmp_precise_s394 = (asfloat(uint4(fxo_tmp_ssa_s393.z, fxo_tmp_ssa_s393.z, fxo_tmp_ssa_s393.z, fxo_tmp_ssa_s393.z)) * asfloat(uint4(asuint(fxo_tmp_ssa_s388).x, asuint(fxo_tmp_ssa_s388).y, asuint(fxo_tmp_ssa_s388).z, asuint(fxo_tmp_ssa_s388).x)));
        uint4 fxo_tmp_ssa_s395 = asuint((fxo_tmp_precise_s394));
        precise float4 fxo_tmp_precise_s396 = (asfloat(uint4(asuint(fxo_tmp_ssa_s376).x, asuint(fxo_tmp_ssa_s376).y, asuint(fxo_tmp_ssa_s376).z, asuint(fxo_tmp_ssa_s376).x)) * asfloat(uint4(asuint(fxo_tmp_ssa_s395).x, asuint(fxo_tmp_ssa_s395).y, asuint(fxo_tmp_ssa_s395).z, asuint(fxo_tmp_ssa_s395).x)));
        uint4 fxo_tmp_ssa_s397 = asuint((fxo_tmp_precise_s396));
        precise float4 fxo_tmp_precise_s398 = mad(asfloat(uint4(asuint(fxo_tmp_ssa_s395).z, asuint(fxo_tmp_ssa_s395).x, asuint(fxo_tmp_ssa_s395).y, asuint(fxo_tmp_ssa_s395).z)), asfloat(uint4(asuint(fxo_tmp_ssa_s376).y, asuint(fxo_tmp_ssa_s376).z, asuint(fxo_tmp_ssa_s376).x, asuint(fxo_tmp_ssa_s376).y)), (-asfloat(uint4(asuint(fxo_tmp_ssa_s397).x, asuint(fxo_tmp_ssa_s397).y, asuint(fxo_tmp_ssa_s397).z, asuint(fxo_tmp_ssa_s397).x))));
        uint4 fxo_tmp_ssa_s399 = asuint((fxo_tmp_precise_s398));
        uint4 fxo_tmp_ssa_s400 = asuint((dot(asfloat(uint4(asuint(fxo_tmp_ssa_s382).w, asuint(fxo_tmp_ssa_s382).x, asuint(fxo_tmp_ssa_s382).w, asuint(fxo_tmp_ssa_s382).w)).xy, asfloat(uint4(asuint(fxo_tmp_ssa_s395).x, asuint(fxo_tmp_ssa_s395).y, asuint(fxo_tmp_ssa_s395).x, asuint(fxo_tmp_ssa_s395).x)).xy).xxxx));
        uint4 fxo_tmp_ssa_s401 = asuint((dot(asfloat(uint4(asuint(fxo_tmp_ssa_s382).x, asuint(fxo_tmp_ssa_s382).y, asuint(fxo_tmp_ssa_s382).w, asuint(fxo_tmp_ssa_s382).x)).xyz, asfloat(uint4(asuint(fxo_tmp_ssa_s399).x, asuint(fxo_tmp_ssa_s399).y, asuint(fxo_tmp_ssa_s399).z, asuint(fxo_tmp_ssa_s399).x)).xyz).xxxx));
        uint4 fxo_tmp_expr_s402 = asuint(fxo_tmp_ssa_s380);
        uint4 fxo_tmp_expr_s403 = uint4(fxo_tmp_expr_s402.w, fxo_tmp_expr_s402.w, fxo_tmp_expr_s402.w, fxo_tmp_expr_s402.w);
        bool4 fxo_tmp_expr_s404 = ((0.0f).xxxx < asfloat(fxo_tmp_expr_s403));
        float4 fxo_tmp_expr_s405 = asfloat((fxo_tmp_expr_s404) ? 0xffffffffu : 0u);
        uint4 fxo_tmp_ssa_s406 = asuint((dot(asfloat(uint4(asuint(fxo_tmp_ssa_s395).y, asuint(fxo_tmp_ssa_s395).x, asuint(fxo_tmp_ssa_s395).y, asuint(fxo_tmp_ssa_s395).y)).xy, asfloat(uint4(asuint(fxo_tmp_ssa_s137).x, asuint(fxo_tmp_ssa_s137).z, asuint(fxo_tmp_ssa_s137).x, asuint(fxo_tmp_ssa_s137).x)).xy).xxxx));
        uint4 fxo_tmp_ssa_s407 = asuint((dot(asfloat(uint4(asuint(fxo_tmp_ssa_s399).x, asuint(fxo_tmp_ssa_s399).y, asuint(fxo_tmp_ssa_s399).z, asuint(fxo_tmp_ssa_s399).x)).xyz, asfloat(uint4(asuint(fxo_tmp_ssa_s137).x, asuint(fxo_tmp_ssa_s137).y, asuint(fxo_tmp_ssa_s137).z, asuint(fxo_tmp_ssa_s137).x)).xyz).xxxx));
        uint4 fxo_tmp_expr_s408 = uint4(fxo_tmp_ssa_s406.x, fxo_tmp_ssa_s407.y, fxo_tmp_ssa_s377.z, fxo_tmp_ssa_s406.x);
        float4 fxo_tmp_expr_s409 = asfloat(fxo_tmp_expr_s408);
        float4 fxo_tmp_expr_s410 = dot(fxo_tmp_expr_s409.xyz, fxo_tmp_expr_s409.xyz).xxxx;
        uint4 fxo_tmp_ssa_s411 = asuint((rsqrt(asfloat(uint4(asuint(fxo_tmp_expr_s410).w, asuint(fxo_tmp_expr_s410).w, asuint(fxo_tmp_expr_s410).w, asuint(fxo_tmp_expr_s410).w)))));
        precise float4 fxo_tmp_precise_s412 = (asfloat(uint4(fxo_tmp_ssa_s411.w, fxo_tmp_ssa_s411.w, fxo_tmp_ssa_s411.w, fxo_tmp_ssa_s411.w)) * asfloat(uint4(fxo_tmp_ssa_s406.x, fxo_tmp_ssa_s407.y, fxo_tmp_ssa_s406.x, fxo_tmp_ssa_s406.x)));
        uint4 fxo_tmp_ssa_s413 = asuint((fxo_tmp_precise_s412));
        precise float4 fxo_tmp_precise_s414 = (asfloat(uint4(asuint(fxo_tmp_ssa_s80).y, asuint(fxo_tmp_ssa_s80).y, asuint(fxo_tmp_ssa_s80).y, asuint(fxo_tmp_ssa_s80).y)) * asfloat(uint4(asuint(fxo_tmp_ssa_s413).x, asuint(fxo_tmp_ssa_s413).y, asuint(fxo_tmp_ssa_s413).x, asuint(fxo_tmp_ssa_s413).x)));
        uint4 fxo_tmp_ssa_s415 = asuint((fxo_tmp_precise_s414));
        precise float4 fxo_tmp_precise_s416 = (asfloat(uint4(asuint(fxo_tmp_ssa_s415).x, asuint(fxo_tmp_ssa_s415).y, asuint(fxo_tmp_ssa_s415).x, asuint(fxo_tmp_ssa_s415).x)) * float4(asfloat(g_framesXY), g_arrayLength, g_parallax, g_UVscale).zzzz);
        uint4 fxo_tmp_ssa_s417 = asuint((fxo_tmp_precise_s416));
        uint fxo_tmp_expr_s418 = fxo_tmp_ssa_s400.z;
        uint4 fxo_tmp_expr_s419 = uint4(fxo_tmp_expr_s418, fxo_tmp_ssa_s401.w, fxo_tmp_expr_s418, fxo_tmp_expr_s418);
        uint4 fxo_tmp_expr_s420 = asuint(fxo_tmp_expr_s405);
        uint4 fxo_tmp_expr_s421 = uint4(fxo_tmp_expr_s420.x, fxo_tmp_expr_s420.x, fxo_tmp_expr_s420.x, fxo_tmp_expr_s420.x);
        uint4 fxo_tmp_expr_s422 = (fxo_tmp_expr_s419 & fxo_tmp_expr_s421);
        precise float4 fxo_tmp_precise_s423 = mad(asfloat(uint4(fxo_tmp_expr_s422.x, fxo_tmp_expr_s422.y, fxo_tmp_expr_s422.x, fxo_tmp_expr_s422.x)), asfloat(uint4(asuint(fxo_tmp_ssa_s85).w, asuint(fxo_tmp_ssa_s85).w, asuint(fxo_tmp_ssa_s85).w, asuint(fxo_tmp_ssa_s85).w)), float4(0.5f, 0.5f, 0.0f, 0.0f));
        uint4 fxo_tmp_ssa_s424 = asuint((fxo_tmp_precise_s423));
        precise float4 fxo_tmp_precise_s425 = mad(asfloat(uint4(fxo_tmp_ssa_s160.y, fxo_tmp_ssa_s160.y, fxo_tmp_ssa_s160.y, fxo_tmp_ssa_s160.x)), asfloat(uint4(asuint(fxo_tmp_ssa_s80).y, asuint(fxo_tmp_ssa_s80).y, asuint(fxo_tmp_ssa_s80).y, asuint(fxo_tmp_ssa_s80).y)), asfloat(uint4(asuint(fxo_tmp_ssa_s80).y, asuint(fxo_tmp_ssa_s80).y, asuint(fxo_tmp_ssa_s80).y, asuint(fxo_tmp_ssa_s80).y)));
        uint4 fxo_tmp_ssa_s426 = asuint((fxo_tmp_precise_s425));
        precise float4 fxo_tmp_precise_s427 = mad(asfloat(uint4(asuint(fxo_tmp_ssa_s424).x, asuint(fxo_tmp_ssa_s424).x, asuint(fxo_tmp_ssa_s424).x, asuint(fxo_tmp_ssa_s424).y)), asfloat(uint4(asuint(fxo_tmp_ssa_s80).y, asuint(fxo_tmp_ssa_s80).y, asuint(fxo_tmp_ssa_s80).y, asuint(fxo_tmp_ssa_s80).y)), asfloat(uint4(asuint(fxo_tmp_ssa_s426).z, asuint(fxo_tmp_ssa_s426).z, asuint(fxo_tmp_ssa_s426).z, asuint(fxo_tmp_ssa_s426).w)));
        uint4 fxo_tmp_ssa_s428 = asuint((fxo_tmp_precise_s427));
        precise float4 fxo_tmp_precise_s429 = (asfloat(uint4(fxo_tmp_ssa_s255.x, fxo_tmp_ssa_s255.y, fxo_tmp_ssa_s256.z, fxo_tmp_ssa_s256.w)) + asfloat(uint4(asuint(fxo_tmp_ssa_s417).x, asuint(fxo_tmp_ssa_s417).y, asuint(fxo_tmp_ssa_s428).z, asuint(fxo_tmp_ssa_s428).w)));
        o8.xyzw = (fxo_tmp_precise_s429).xyzw;
        precise float4 fxo_tmp_precise_s544 = (asfloat(uint4(r0.z, r0.z, r0.z, r0.z)) * asfloat(uint4(asuint(fxo_tmp_ssa_s123).x, asuint(fxo_tmp_ssa_s123).y, asuint(fxo_tmp_ssa_s123).z, asuint(fxo_tmp_ssa_s123).x)));
        uint4 fxo_tmp_ssa_s545 = asuint((fxo_tmp_precise_s544));
        uint4 fxo_tmp_ssa_s432 = ((uint4)((asuint(asuint(v1.xxxx)) >> (asuint(uint4(0u, 8u, 16u, 0u)) & 31u)) & ((0xffffffffu >> ((32u - min(asuint(uint4(0u, 8u, 8u, 0u)), 32u)) & 31u)) & ((0u).xxxx - uint4(min(asuint(uint4(0u, 8u, 8u, 0u)), 32u) != 0u)))));
        uint4 fxo_tmp_ssa_s433 = asuint((float4(uint4(fxo_tmp_ssa_s432.y, fxo_tmp_ssa_s432.y, fxo_tmp_ssa_s432.z, fxo_tmp_ssa_s432.y))));
        uint4 fxo_tmp_expr_s434 = (asuint(v1.xxxx) & (255u).xxxx);
        uint4 fxo_tmp_ssa_s435 = asuint((float4(uint4(fxo_tmp_expr_s434.w, fxo_tmp_expr_s434.w, fxo_tmp_expr_s434.w, fxo_tmp_expr_s434.w))));
        precise float4 fxo_tmp_precise_s436 = mad(asfloat(uint4(fxo_tmp_ssa_s435.x, fxo_tmp_ssa_s435.x, fxo_tmp_ssa_s433.y, fxo_tmp_ssa_s433.z)), float4(0.0f, 0.007874016f, 0.007874016f, 0.007874016f), float4(0.0f, -1.0f, -1.0f, -1.0f));
        uint4 fxo_tmp_ssa_s437 = asuint((fxo_tmp_precise_s436));
        precise float4 fxo_tmp_precise_s438 = (asfloat(uint4(asuint(fxo_tmp_ssa_s437).w, asuint(fxo_tmp_ssa_s437).y, asuint(fxo_tmp_ssa_s437).z, asuint(fxo_tmp_ssa_s437).w)) * asfloat(r4.xyzx));
        uint4 fxo_tmp_ssa_s439 = asuint((fxo_tmp_precise_s438));
        precise float4 fxo_tmp_precise_s440 = mad(asfloat(r4.zxyz), asfloat(uint4(asuint(fxo_tmp_ssa_s437).y, asuint(fxo_tmp_ssa_s437).z, asuint(fxo_tmp_ssa_s437).w, asuint(fxo_tmp_ssa_s437).y)), (-asfloat(uint4(asuint(fxo_tmp_ssa_s439).x, asuint(fxo_tmp_ssa_s439).y, asuint(fxo_tmp_ssa_s439).z, asuint(fxo_tmp_ssa_s439).x))));
        uint4 fxo_tmp_ssa_s441 = asuint((fxo_tmp_precise_s440));
        precise float4 fxo_tmp_precise_s442 = mad(asfloat(r4.wwww), asfloat(uint4(asuint(fxo_tmp_ssa_s437).z, asuint(fxo_tmp_ssa_s437).w, asuint(fxo_tmp_ssa_s437).y, asuint(fxo_tmp_ssa_s437).z)), asfloat(uint4(asuint(fxo_tmp_ssa_s441).x, asuint(fxo_tmp_ssa_s441).y, asuint(fxo_tmp_ssa_s441).z, asuint(fxo_tmp_ssa_s441).x)));
        uint4 fxo_tmp_ssa_s443 = asuint((fxo_tmp_precise_s442));
        precise float4 fxo_tmp_precise_s444 = (asfloat(r4.zxyz) * asfloat(uint4(asuint(fxo_tmp_ssa_s443).x, asuint(fxo_tmp_ssa_s443).y, asuint(fxo_tmp_ssa_s443).z, asuint(fxo_tmp_ssa_s443).x)));
        uint4 fxo_tmp_ssa_s445 = asuint((fxo_tmp_precise_s444));
        precise float4 fxo_tmp_precise_s446 = mad(asfloat(r4.yzxy), asfloat(uint4(asuint(fxo_tmp_ssa_s443).y, asuint(fxo_tmp_ssa_s443).z, asuint(fxo_tmp_ssa_s443).x, asuint(fxo_tmp_ssa_s443).y)), (-asfloat(uint4(asuint(fxo_tmp_ssa_s445).x, asuint(fxo_tmp_ssa_s445).y, asuint(fxo_tmp_ssa_s445).z, asuint(fxo_tmp_ssa_s445).x))));
        uint4 fxo_tmp_ssa_s447 = asuint((fxo_tmp_precise_s446));
        precise float4 fxo_tmp_precise_s546 = mad(asfloat(uint4(asuint(fxo_tmp_ssa_s447).x, asuint(fxo_tmp_ssa_s447).x, asuint(fxo_tmp_ssa_s447).y, asuint(fxo_tmp_ssa_s447).z)), float4(0.0f, 2.0f, 2.0f, 2.0f), asfloat(uint4(asuint(fxo_tmp_ssa_s437).y, asuint(fxo_tmp_ssa_s437).y, asuint(fxo_tmp_ssa_s437).z, asuint(fxo_tmp_ssa_s437).w)));
        uint4 fxo_tmp_ssa_s547 = asuint((fxo_tmp_precise_s546));
        precise float4 fxo_tmp_precise_s548 = saturate(((-v5.zzzz) + (1.0f).xxxx));
        uint4 fxo_tmp_ssa_s549 = asuint((fxo_tmp_precise_s548));
        uint4 fxo_tmp_expr_s550 = asuint(fxo_tmp_ssa_s545);
        uint4 fxo_tmp_expr_s551 = uint4(fxo_tmp_expr_s550.x, fxo_tmp_expr_s550.y, fxo_tmp_expr_s550.z, fxo_tmp_expr_s550.x);
        float4 fxo_expr_179 = asfloat(fxo_tmp_expr_s551);
        float4 fxo_expr_180 = dot(fxo_expr_179.xyz, fxo_expr_179.xyz).xxxx;
        uint4 fxo_ssa_2958_0 = asuint((sqrt(asfloat(uint4(asuint(fxo_expr_180).w, asuint(fxo_expr_180).w, asuint(fxo_expr_180).w, asuint(fxo_expr_180).w)))));
        float4 fxo_expr_181 = asfloat(fxo_tmp_expr_s551);
        float4 fxo_expr_182 = dot(fxo_expr_181.xyz, fxo_expr_181.xyz).xxxx;
        uint4 fxo_ssa_2963_0 = asuint((rsqrt(asfloat(uint4(asuint(fxo_expr_182).w, asuint(fxo_expr_182).w, asuint(fxo_expr_182).w, asuint(fxo_expr_182).w)))));
        precise float4 fxo_precise_2968 = (asfloat(uint4(asuint(fxo_tmp_ssa_s545).x, asuint(fxo_tmp_ssa_s545).y, asuint(fxo_tmp_ssa_s545).z, asuint(fxo_tmp_ssa_s545).x)) * asfloat(uint4(fxo_ssa_2963_0.w, fxo_ssa_2963_0.w, fxo_ssa_2963_0.w, fxo_ssa_2963_0.w)));
        uint4 fxo_ssa_2968_0 = asuint((fxo_precise_2968));
        precise float4 fxo_precise_2975 = mad(asfloat(uint4(asuint(fxo_ssa_2968_0).x, asuint(fxo_ssa_2968_0).y, asuint(fxo_ssa_2968_0).z, asuint(fxo_ssa_2968_0).x)), asfloat(uint4(fxo_ssa_2958_0.x, fxo_ssa_2958_0.x, fxo_ssa_2958_0.x, fxo_ssa_2958_0.x)), asfloat(r2.xyzx));
        uint4 fxo_ssa_2975_0 = asuint((fxo_precise_2975));
        precise float4 fxo_tmp_precise_s560 = (float4(g_windParams.p1.x, g_windParams.p1.y, g_windParams.p1.z, g_windParams.p1.w).xxxx * (0.05f).xxxx);
        uint4 fxo_tmp_ssa_s561 = asuint((fxo_tmp_precise_s560));
        precise float4 fxo_tmp_expr_s562 = dot(asfloat(r2.xyzx).xyz, float4(1.0f, 1.0f, 1.0f, 0.0f).xyz).xxxx;
        precise float4 fxo_tmp_precise_s563 = (asfloat(uint4(asuint(fxo_tmp_expr_s562).x, asuint(fxo_tmp_expr_s562).x, asuint(fxo_tmp_expr_s562).x, asuint(fxo_tmp_expr_s562).x)) + v5.yyyy);
        uint4 fxo_tmp_ssa_s564 = asuint((fxo_tmp_precise_s563));
        uint4 fxo_ssa_3009_0 = asuint((dot(asfloat(uint4(asuint(fxo_ssa_2975_0).x, asuint(fxo_ssa_2975_0).y, asuint(fxo_ssa_2975_0).z, asuint(fxo_ssa_2975_0).x)).xyz, asfloat(uint4(asuint(fxo_tmp_ssa_s564).y, asuint(fxo_tmp_ssa_s564).y, asuint(fxo_tmp_ssa_s564).y, asuint(fxo_tmp_ssa_s564).y)).xyz).xxxx));
        precise float4 fxo_precise_3016 = (asfloat(uint4(fxo_ssa_3009_0.x, fxo_ssa_3009_0.x, asuint(fxo_tmp_ssa_s564).y, asuint(fxo_tmp_ssa_s564).y)) + float4(g_particleSpeedFactor, g_particleTime, g_particleDeltaTime, asfloat(g_physicsSimulationCount)).yyyy);
        precise float4 fxo_precise_3024 = (fxo_precise_3016 * float4(1.975f, 0.793f, 0.375f, 0.193f));
        uint4 fxo_ssa_3034_0 = asuint((frac(fxo_precise_3024)));
        precise float4 fxo_precise_3039 = mad(asfloat(fxo_ssa_3034_0), float4(2.0f, 2.0f, 2.0f, 2.0f), float4(-1.0f, -1.0f, -1.0f, -1.0f));
        precise float4 fxo_precise_3054 = mad(fxo_precise_3039, asfloat(uint4(asuint(fxo_tmp_ssa_s561).w, asuint(fxo_tmp_ssa_s561).w, asuint(fxo_tmp_ssa_s561).w, asuint(fxo_tmp_ssa_s561).w)), float4(0.5f, 0.5f, 0.5f, 0.5f));
        uint4 fxo_ssa_3066_0 = asuint((frac(fxo_precise_3054)));
        precise float4 fxo_precise_3071 = mad(asfloat(fxo_ssa_3066_0), float4(2.0f, 2.0f, 2.0f, 2.0f), float4(-1.0f, -1.0f, -1.0f, -1.0f));
        precise float4 fxo_precise_3086 = (abs(fxo_precise_3071) * abs(fxo_precise_3071));
        precise float4 fxo_precise_3095 = mad((-abs(fxo_precise_3071)), float4(2.0f, 2.0f, 2.0f, 2.0f), float4(3.0f, 3.0f, 3.0f, 3.0f));
        precise float4 fxo_precise_3111 = (fxo_precise_3095 * fxo_precise_3086);
        precise float4 fxo_precise_3118 = (fxo_precise_3111.ywyy + fxo_precise_3111.xzxx);
        uint4 fxo_ssa_3118_0 = asuint((fxo_precise_3118));
        precise float4 fxo_tmp_precise_s578 = (v5.xxxx * float4(g_vertexAnimationParams.x, g_vertexAnimationParams.y, g_vertexAnimationParams.z, g_vertexAnimationParams.w).yyyy);
        uint4 fxo_tmp_ssa_s579 = asuint((fxo_tmp_precise_s578));
        precise float4 fxo_tmp_precise_s580 = (asfloat(uint4(asuint(fxo_tmp_ssa_s547).y, asuint(fxo_tmp_ssa_s547).z, asuint(fxo_tmp_ssa_s547).w, asuint(fxo_tmp_ssa_s547).y)) * asfloat(uint4(asuint(fxo_tmp_ssa_s579).w, asuint(fxo_tmp_ssa_s579).w, asuint(fxo_tmp_ssa_s579).w, asuint(fxo_tmp_ssa_s579).w)));
        uint4 fxo_tmp_ssa_s581 = asuint((fxo_tmp_precise_s580));
        precise float4 fxo_precise_3140 = mad(asfloat(uint4(asuint(fxo_ssa_3118_0).x, asuint(fxo_ssa_3118_0).x, asuint(fxo_ssa_3118_0).x, asuint(fxo_ssa_3118_0).x)), asfloat(uint4(asuint(fxo_tmp_ssa_s581).x, asuint(fxo_tmp_ssa_s581).y, asuint(fxo_tmp_ssa_s581).z, asuint(fxo_tmp_ssa_s581).x)), asfloat(uint4(asuint(fxo_ssa_2975_0).x, asuint(fxo_ssa_2975_0).y, asuint(fxo_ssa_2975_0).z, asuint(fxo_ssa_2975_0).x)));
        uint4 fxo_ssa_3140_0 = asuint((fxo_precise_3140));
        precise float4 fxo_precise_3149 = (asfloat(uint4(asuint(fxo_tmp_ssa_s549).w, asuint(fxo_tmp_ssa_s549).w, asuint(fxo_tmp_ssa_s549).w, asuint(fxo_tmp_ssa_s549).w)) * asfloat(uint4(asuint(fxo_ssa_3118_0).y, asuint(fxo_ssa_3118_0).y, asuint(fxo_ssa_3118_0).y, asuint(fxo_ssa_3118_0).y)));
        uint4 fxo_ssa_3149_0 = asuint((fxo_precise_3149));
        precise float4 fxo_precise_3156 = (asfloat(uint4(asuint(fxo_ssa_3149_0).y, asuint(fxo_ssa_3149_0).y, asuint(fxo_ssa_3149_0).y, asuint(fxo_ssa_3149_0).y)) * float4(g_windParams.p0.x, g_windParams.p0.y, g_windParams.p0.z, g_windParams.p0.w).xxyx);
        uint4 fxo_ssa_3156_0 = asuint((fxo_precise_3156));
        precise float4 fxo_precise_3164 = mad(asfloat(uint4(asuint(fxo_ssa_3156_0).x, asuint(fxo_ssa_3149_0).y, asuint(fxo_ssa_3156_0).z, asuint(fxo_ssa_3156_0).x)), float4(g_vertexAnimationParams.x, g_vertexAnimationParams.y, g_vertexAnimationParams.z, g_vertexAnimationParams.w).xxxx, asfloat(uint4(asuint(fxo_ssa_3140_0).x, asuint(fxo_ssa_3140_0).y, asuint(fxo_ssa_3140_0).z, asuint(fxo_ssa_3140_0).x)));
        uint4 fxo_ssa_3164_0 = asuint((fxo_precise_3164));
        precise float4 fxo_precise_3174 = (asfloat(uint4(asuint(fxo_ssa_3164_0).y, asuint(fxo_ssa_3164_0).y, asuint(fxo_ssa_3164_0).y, asuint(fxo_ssa_3164_0).y)) * float4(g_jitteredViewProjMat[1][0], g_jitteredViewProjMat[1][1], g_jitteredViewProjMat[1][2], g_jitteredViewProjMat[1][3]));
        precise float4 fxo_precise_3182 = mad(asfloat(uint4(asuint(fxo_ssa_3164_0).x, asuint(fxo_ssa_3164_0).x, asuint(fxo_ssa_3164_0).x, asuint(fxo_ssa_3164_0).x)), float4(g_jitteredViewProjMat[0][0], g_jitteredViewProjMat[0][1], g_jitteredViewProjMat[0][2], g_jitteredViewProjMat[0][3]), fxo_precise_3174);
        precise float4 fxo_precise_3192 = mad(asfloat(uint4(asuint(fxo_ssa_3164_0).z, asuint(fxo_ssa_3164_0).z, asuint(fxo_ssa_3164_0).z, asuint(fxo_ssa_3164_0).z)), float4(g_jitteredViewProjMat[2][0], g_jitteredViewProjMat[2][1], g_jitteredViewProjMat[2][2], g_jitteredViewProjMat[2][3]), fxo_precise_3182);
        precise float4 fxo_precise_3202 = (fxo_precise_3192 + float4(g_jitteredViewProjMat[3][0], g_jitteredViewProjMat[3][1], g_jitteredViewProjMat[3][2], g_jitteredViewProjMat[3][3]));
        uint4 fxo_tmp_ssa_s594 = ((uint4)((asuint(asuint(v3.xxxx)) >> (asuint(uint4(8u, 16u, 0u, 0u)) & 31u)) & ((0xffffffffu >> ((32u - min(asuint(uint4(8u, 8u, 0u, 0u)), 32u)) & 31u)) & ((0u).xxxx - uint4(min(asuint(uint4(8u, 8u, 0u, 0u)), 32u) != 0u)))));
        uint4 fxo_tmp_ssa_s595 = asuint((float4(uint4(fxo_tmp_ssa_s594.x, fxo_tmp_ssa_s594.x, fxo_tmp_ssa_s594.y, fxo_tmp_ssa_s594.x))));
        uint4 fxo_tmp_expr_s455 = (asuint(v3.xxxx) & (255u).xxxx);
        uint4 fxo_tmp_ssa_s456 = asuint((float4(uint4(fxo_tmp_expr_s455.w, fxo_tmp_expr_s455.w, fxo_tmp_expr_s455.w, fxo_tmp_expr_s455.w))));
        precise float4 fxo_tmp_precise_s596 = mad(asfloat(uint4(fxo_tmp_ssa_s456.x, fxo_tmp_ssa_s595.y, fxo_tmp_ssa_s595.z, fxo_tmp_ssa_s456.x)), float4(0.007874016f, 0.007874016f, 0.007874016f, 0.0f), float4(-1.0f, -1.0f, -1.0f, 0.0f));
        uint4 fxo_tmp_ssa_s597 = asuint((fxo_tmp_precise_s596));
        precise float4 fxo_tmp_precise_s598 = (asfloat(r4.xyzx) * asfloat(uint4(asuint(fxo_tmp_ssa_s597).z, asuint(fxo_tmp_ssa_s597).x, asuint(fxo_tmp_ssa_s597).y, asuint(fxo_tmp_ssa_s597).z)));
        uint4 fxo_tmp_ssa_s599 = asuint((fxo_tmp_precise_s598));
        precise float4 fxo_tmp_precise_s600 = mad(asfloat(r4.zxyz), asfloat(uint4(asuint(fxo_tmp_ssa_s597).x, asuint(fxo_tmp_ssa_s597).y, asuint(fxo_tmp_ssa_s597).z, asuint(fxo_tmp_ssa_s597).x)), (-asfloat(uint4(asuint(fxo_tmp_ssa_s599).x, asuint(fxo_tmp_ssa_s599).y, asuint(fxo_tmp_ssa_s599).z, asuint(fxo_tmp_ssa_s599).x))));
        uint4 fxo_tmp_ssa_s601 = asuint((fxo_tmp_precise_s600));
        precise float4 fxo_tmp_precise_s602 = mad(asfloat(r4.wwww), asfloat(uint4(asuint(fxo_tmp_ssa_s597).y, asuint(fxo_tmp_ssa_s597).z, asuint(fxo_tmp_ssa_s597).x, asuint(fxo_tmp_ssa_s597).y)), asfloat(uint4(asuint(fxo_tmp_ssa_s601).x, asuint(fxo_tmp_ssa_s601).y, asuint(fxo_tmp_ssa_s601).z, asuint(fxo_tmp_ssa_s601).x)));
        uint4 fxo_tmp_ssa_s603 = asuint((fxo_tmp_precise_s602));
        precise float4 fxo_tmp_precise_s604 = (asfloat(r4.zxyz) * asfloat(uint4(asuint(fxo_tmp_ssa_s603).x, asuint(fxo_tmp_ssa_s603).y, asuint(fxo_tmp_ssa_s603).z, asuint(fxo_tmp_ssa_s603).x)));
        uint4 fxo_tmp_ssa_s605 = asuint((fxo_tmp_precise_s604));
        precise float4 fxo_tmp_precise_s606 = mad(asfloat(r4.yzxy), asfloat(uint4(asuint(fxo_tmp_ssa_s603).y, asuint(fxo_tmp_ssa_s603).z, asuint(fxo_tmp_ssa_s603).x, asuint(fxo_tmp_ssa_s603).y)), (-asfloat(uint4(asuint(fxo_tmp_ssa_s605).x, asuint(fxo_tmp_ssa_s605).y, asuint(fxo_tmp_ssa_s605).z, asuint(fxo_tmp_ssa_s605).x))));
        uint4 fxo_tmp_ssa_s607 = asuint((fxo_tmp_precise_s606));
        precise float4 fxo_tmp_precise_s608 = mad(asfloat(uint4(asuint(fxo_tmp_ssa_s607).x, asuint(fxo_tmp_ssa_s607).y, asuint(fxo_tmp_ssa_s607).z, asuint(fxo_tmp_ssa_s607).x)), float4(2.0f, 2.0f, 2.0f, 0.0f), asfloat(uint4(asuint(fxo_tmp_ssa_s597).x, asuint(fxo_tmp_ssa_s597).y, asuint(fxo_tmp_ssa_s597).z, asuint(fxo_tmp_ssa_s597).x)));
        o2.xyz = (fxo_tmp_precise_s608).xyz;
        uint4 fxo_tmp_ssa_s609 = ((uint4)((asuint(asuint(v2.xxxx)) >> (asuint(uint4(8u, 16u, 0u, 0u)) & 31u)) & ((0xffffffffu >> ((32u - min(asuint(uint4(8u, 8u, 0u, 0u)), 32u)) & 31u)) & ((0u).xxxx - uint4(min(asuint(uint4(8u, 8u, 0u, 0u)), 32u) != 0u)))));
        uint4 fxo_tmp_ssa_s610 = asuint((float4(uint4(fxo_tmp_ssa_s609.x, fxo_tmp_ssa_s609.x, fxo_tmp_ssa_s609.y, fxo_tmp_ssa_s609.x))));
        uint4 fxo_tmp_expr_s472 = (asuint(v2.xxxx) & (255u).xxxx);
        uint4 fxo_tmp_ssa_s473 = asuint((float4(uint4(fxo_tmp_expr_s472.w, fxo_tmp_expr_s472.w, fxo_tmp_expr_s472.w, fxo_tmp_expr_s472.w))));
        precise float4 fxo_tmp_precise_s611 = mad(asfloat(uint4(fxo_tmp_ssa_s473.x, fxo_tmp_ssa_s610.y, fxo_tmp_ssa_s610.z, fxo_tmp_ssa_s473.x)), float4(0.007874016f, 0.007874016f, 0.007874016f, 0.0f), float4(-1.0f, -1.0f, -1.0f, 0.0f));
        uint4 fxo_tmp_ssa_s612 = asuint((fxo_tmp_precise_s611));
        precise float4 fxo_tmp_precise_s613 = (asfloat(r4.xyzx) * asfloat(uint4(asuint(fxo_tmp_ssa_s612).z, asuint(fxo_tmp_ssa_s612).x, asuint(fxo_tmp_ssa_s612).y, asuint(fxo_tmp_ssa_s612).z)));
        uint4 fxo_tmp_ssa_s614 = asuint((fxo_tmp_precise_s613));
        precise float4 fxo_tmp_precise_s615 = mad(asfloat(r4.zxyz), asfloat(uint4(asuint(fxo_tmp_ssa_s612).x, asuint(fxo_tmp_ssa_s612).y, asuint(fxo_tmp_ssa_s612).z, asuint(fxo_tmp_ssa_s612).x)), (-asfloat(uint4(asuint(fxo_tmp_ssa_s614).x, asuint(fxo_tmp_ssa_s614).y, asuint(fxo_tmp_ssa_s614).z, asuint(fxo_tmp_ssa_s614).x))));
        uint4 fxo_tmp_ssa_s616 = asuint((fxo_tmp_precise_s615));
        precise float4 fxo_tmp_precise_s617 = mad(asfloat(r4.wwww), asfloat(uint4(asuint(fxo_tmp_ssa_s612).y, asuint(fxo_tmp_ssa_s612).z, asuint(fxo_tmp_ssa_s612).x, asuint(fxo_tmp_ssa_s612).y)), asfloat(uint4(asuint(fxo_tmp_ssa_s616).x, asuint(fxo_tmp_ssa_s616).y, asuint(fxo_tmp_ssa_s616).z, asuint(fxo_tmp_ssa_s616).x)));
        uint4 fxo_tmp_ssa_s618 = asuint((fxo_tmp_precise_s617));
        precise float4 fxo_tmp_precise_s619 = (asfloat(r4.zxyz) * asfloat(uint4(asuint(fxo_tmp_ssa_s618).x, asuint(fxo_tmp_ssa_s618).y, asuint(fxo_tmp_ssa_s618).z, asuint(fxo_tmp_ssa_s618).x)));
        uint4 fxo_tmp_ssa_s620 = asuint((fxo_tmp_precise_s619));
        precise float4 fxo_tmp_precise_s621 = mad(asfloat(r4.yzxy), asfloat(uint4(asuint(fxo_tmp_ssa_s618).y, asuint(fxo_tmp_ssa_s618).z, asuint(fxo_tmp_ssa_s618).x, asuint(fxo_tmp_ssa_s618).y)), (-asfloat(uint4(asuint(fxo_tmp_ssa_s620).x, asuint(fxo_tmp_ssa_s620).y, asuint(fxo_tmp_ssa_s620).z, asuint(fxo_tmp_ssa_s620).x))));
        uint4 fxo_tmp_ssa_s622 = asuint((fxo_tmp_precise_s621));
        precise float4 fxo_tmp_precise_s623 = mad(asfloat(uint4(asuint(fxo_tmp_ssa_s622).x, asuint(fxo_tmp_ssa_s622).y, asuint(fxo_tmp_ssa_s622).z, asuint(fxo_tmp_ssa_s622).x)), float4(2.0f, 2.0f, 2.0f, 0.0f), asfloat(uint4(asuint(fxo_tmp_ssa_s612).x, asuint(fxo_tmp_ssa_s612).y, asuint(fxo_tmp_ssa_s612).z, asuint(fxo_tmp_ssa_s612).x)));
        o3.xyz = (fxo_tmp_precise_s623).xyz;
        r0.xyz = asuint(fxo_ssa_3164_0).xyz;
        r0.w = (asuint(v2.xxxx) & (255u).xxxx).w;
        r1.w = asuint(fxo_tmp_ssa_s579).w;
        r3.yzw = asuint(fxo_tmp_ssa_s547).yzw;
        r6.xyzw = asuint(fxo_precise_3202).xyzw;
        r7.xy = asuint(fxo_tmp_ssa_s159).xy;
        r7.zw = asuint(fxo_tmp_ssa_s163).zw;
        r8.xyz = asuint(fxo_tmp_ssa_s612).xyz;
        r8.w = asuint(fxo_precise_3086).w;
        r9.xyz = asuint(fxo_tmp_ssa_s622).xyz;
        r9.w = fxo_tmp_ssa_s401.w;
        r10.xyz = asuint(fxo_tmp_ssa_s620).xyz;
        r10.w = asuint(fxo_tmp_ssa_s345).w;
        r11.xy = fxo_tmp_ssa_s255.xy;
        r11.zw = fxo_tmp_ssa_s256.zw;
        r12.x = fxo_tmp_ssa_s406.x;
        r12.y = fxo_tmp_ssa_s407.y;
        r12.z = fxo_tmp_ssa_s377.z;
        r12.w = asuint((asuint(asfloat(uint4(fxo_tmp_ssa_s360.z, fxo_tmp_ssa_s360.z, fxo_tmp_ssa_s360.z, fxo_tmp_ssa_s360.w))) != 0u ? float4(0.0f, 0.0f, 1.0f, 1.0f) : float4(0.0f, 0.0f, -1.0f, -1.0f))).w;
        r13.xyz = asuint(fxo_tmp_ssa_s395).xyz;
        r14.xyz = asuint(fxo_tmp_ssa_s397).xyz;
        r14.w = fxo_tmp_ssa_s318.w;
        r15.xyz = asuint(fxo_tmp_ssa_s314).xyz;
    }
    r5.xyzw = asuint((saturate(asfloat(r5)))).xyzw;
    precise float4 fxo_tmp_precise_s487 = (asfloat(r5) * float4(255.0f, 255.0f, 255.0f, 255.0f));
    uint4 fxo_tmp_ssa_s488 = asuint((asfloat(uint4(fxo_tmp_precise_s487))));
    uint4 fxo_tmp_ssa_s489 = (fxo_tmp_ssa_s488.yyzy << (uint4(0u, 16u, 8u, 0u) & 31u));
    if (VertexColorMode == 0 || VertexColorMode == 2 || VertexColorMode == 3) {
        int4 fxo_tmp_expr_s490 = (fxo_tmp_ssa_s488.xxxx * (16777216u).xxxx);
        uint fxo_tmp_expr_s491 = fxo_tmp_ssa_s489.y;
        uint4 fxo_tmp_expr_s492 = uint4(fxo_tmp_expr_s491, fxo_tmp_expr_s491, fxo_tmp_expr_s491, fxo_tmp_expr_s491);
        int4 fxo_tmp_expr_s493 = (fxo_tmp_expr_s490 + fxo_tmp_expr_s492);
        uint4 fxo_tmp_expr_s494 = uint4(fxo_tmp_expr_s493.w, fxo_tmp_expr_s493.w, fxo_tmp_expr_s493.w, fxo_tmp_expr_s493.w);
        uint fxo_tmp_expr_s495 = fxo_tmp_ssa_s489.z;
        uint4 fxo_tmp_expr_s496 = uint4(fxo_tmp_expr_s495, fxo_tmp_expr_s495, fxo_tmp_expr_s495, fxo_tmp_expr_s495);
        uint4 fxo_tmp_expr_s497 = (fxo_tmp_expr_s494 + fxo_tmp_expr_s496);
        r0.w = asuint(asint((uint4(fxo_tmp_expr_s493.w, fxo_tmp_expr_s493.w, fxo_tmp_expr_s493.w, fxo_tmp_expr_s493.w) + uint4(fxo_tmp_ssa_s489.z, fxo_tmp_ssa_s489.z, fxo_tmp_ssa_s489.z, fxo_tmp_ssa_s489.z)))).w;
        r1.x = asuint(asint((uint4(asint(fxo_tmp_expr_s497).w, asint(fxo_tmp_expr_s497).w, asint(fxo_tmp_expr_s497).w, asint(fxo_tmp_expr_s497).w) + fxo_tmp_ssa_s488.wwww))).x;
    }
    else {
        uint fxo_tmp_expr_s624 = fxo_tmp_ssa_s488.x;
        uint4 fxo_tmp_expr_s625 = uint4(fxo_tmp_expr_s624, fxo_tmp_expr_s624, fxo_tmp_expr_s624, fxo_tmp_expr_s624);
        int4 fxo_tmp_expr_s626 = (fxo_tmp_expr_s625 * (16777216u).xxxx);
        uint fxo_tmp_expr_s491 = fxo_tmp_ssa_s489.y;
        uint4 fxo_tmp_expr_s492 = uint4(fxo_tmp_expr_s491, fxo_tmp_expr_s491, fxo_tmp_expr_s491, fxo_tmp_expr_s491);
        int4 fxo_tmp_expr_s627 = (fxo_tmp_expr_s626 + fxo_tmp_expr_s492);
        uint4 fxo_tmp_expr_s628 = uint4(fxo_tmp_expr_s627.w, fxo_tmp_expr_s627.w, fxo_tmp_expr_s627.w, fxo_tmp_expr_s627.w);
        uint fxo_tmp_expr_s495 = fxo_tmp_ssa_s489.z;
        uint4 fxo_tmp_expr_s496 = uint4(fxo_tmp_expr_s495, fxo_tmp_expr_s495, fxo_tmp_expr_s495, fxo_tmp_expr_s495);
        uint4 fxo_tmp_expr_s629 = (fxo_tmp_expr_s628 + fxo_tmp_expr_s496);
        r0.w = asuint(asint((uint4(fxo_tmp_expr_s627.w, fxo_tmp_expr_s627.w, fxo_tmp_expr_s627.w, fxo_tmp_expr_s627.w) + uint4(fxo_tmp_ssa_s489.z, fxo_tmp_ssa_s489.z, fxo_tmp_ssa_s489.z, fxo_tmp_ssa_s489.z)))).w;
        r1.x = asuint(asint((uint4(asint(fxo_tmp_expr_s629).w, asint(fxo_tmp_expr_s629).w, asint(fxo_tmp_expr_s629).w, asint(fxo_tmp_expr_s629).w) + uint4(fxo_tmp_ssa_s488.w, fxo_tmp_ssa_s488.w, fxo_tmp_ssa_s488.w, fxo_tmp_ssa_s488.w)))).x;
    }
    if (VertexColorMode == 0 || VertexColorMode == 2 || VertexColorMode == 3) {
        r3.yz = fxo_tmp_ssa_s489.yz;
        r5.xyzw = fxo_tmp_ssa_s488.xyzw;
    }
    else {
        r5.x = fxo_tmp_ssa_s488.x;
        r5.yz = fxo_tmp_ssa_s489.yz;
        r5.w = fxo_tmp_ssa_s488.w;
    }
    o0.xyzw = (asfloat(r6)).xyzw;
    o4.w = (asfloat(r6.wwww)).w;
    o4.xyz = (asfloat(r0.xyzx)).xyz;
    o5.xyzw = (float4(0.0f, 0.0f, 0.0f, 0.0f)).xyzw;
    o9.xyzw = (asfloat(r7)).xyzw;
    o10.xyzw = (asfloat(r2)).xyzw;
    o11.xyzw = (asfloat(r4)).xyzw;
    if (VertexColorMode == 0 || VertexColorMode == 2 || VertexColorMode == 3) {
    }
    else {
        o1.xyz = (asfloat(r3.yzwy)).xyz;
    }
    r1.z = r3.xxxx.z;
    o12.xyz = (asfloat(r1.zxyz)).xyz;
    output.sv_position0 = o0.xyzw;
    output.texcoord1 = o1.xyz;
    output.texcoord2 = o2.xyz;
    output.texcoord3 = o3.xyz;
    output.texcoord4 = o4.xyzw;
    output.texcoord5 = o5.xyzw;
    output.texcoord6 = o6.xyzw;
    output.texcoord7 = o7.xyzw;
    output.texcoord8 = o8.xyzw;
    output.texcoord9 = o9.xyzw;
    output.texcoord10 = o10.xyzw;
    output.texcoord11 = o11.xyzw;
    output.texcoord12 = o12.xyz;
    return output;
}

PS_OUTPUT fxo_entry3(VS_OUTPUT input, bool input13 : SV_IsFrontFace, uniform bool AlphaTestEnable,
    uniform bool DitherTestEnable, uniform bool EnableConvertTolinear, uniform bool UseTexture2DArray,
    uniform bool WriteGBufferVelocity)
{
    PS_OUTPUT output;
    float2 value = frac(input.texcoord9.xy);
    float2 sum = 1.0 - value;
    float value1 = min(sum.y, sum.x);
    float value2 = min(value.y, value.x);
    float sum1 = value.x - value.y;
    float value7 = ceil(sum1);
    float value8 = float(g_framesXY);
    float product1 = float(asuint(input.texcoord12.y) >> 24u) * g_tintColor.x;
    float4 metallicGlossMapSample = tex2D(metallicGlossSmlSampler, input.texcoord6.xy);
    float3 value9 = g_enableAO ? metallicGlossMapSample.xyz : float3(1.0, metallicGlossMapSample.xy);
    float sum2 = 1.0 - value9.x;
    float2 value11 = applyOverlay ? float2(133.0, 197.0) : float2(5.0, 69.0);
    float value12 = g_enableTerrainBlending ? value11.y : value11.x;
    output.sv_target0 = float4(value9.zy, g_enableTransmission ? metallicGlossMapSample.z : 0.0,
        ((g_applyScreenSpaceMorphing ? 0.0 < input.texcoord5.w : false) ? value12 + 32.0 : value12) * 0.003921569);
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
    float product, normalMapArrayW;
    if (UseTexture2DArray)
    {
        uint value3 = asuint(input.texcoord12.z) * 0x2c9277b5u + 0xac564b05u;
        uint value4 = (value3 ^ value3 >> (value3 >> 28u) + 4u) * 0x108ef2d9u;
        uint value5 = (value4 ^ value4 >> 22u) * 0x2c9277b5u + 0xac564b05u;
        uint value6 = (value5 ^ value5 >> (value5 >> 28u) + 4u) * 0x108ef2d9u;
        float particleCurvesX = asfloat(((value6 ^ value6 >> 22u) >> 9u) + 0x3f800000u) - 1.0;
        if (g_useArraySlicesDistibution)
        {
            particleCurvesX = g_particleCurves.SampleLevel(SS_FILTER_LINEAR_ADDRESS_CLAMP_shared,
                float3(particleCurvesX * 0.984375 + 0.0078125, 0.5, g_arraySlicesDistibution), 0.0).x;
        }
        product = particleCurvesX * g_arrayLength;
        normalMapArrayW = normalMapArray.SampleBias(normalArraySml_shared, float3(input.texcoord6.zw, product), -1.0).w;
    }
    else
    {
        normalMapArrayW = tex2Dbias(normalSmlSampler, float4(input.texcoord6.zw, 0.0, -1.0)).w;
    }
    float normalMapArrayW1;
    if (UseTexture2DArray)
    {
        normalMapArrayW1 = normalMapArray.SampleBias(normalArraySml_shared, float3(input.texcoord8.zw, product),
            -1.0).w;
    }
    else
    {
        normalMapArrayW1 = tex2Dbias(normalSmlSampler, float4(input.texcoord8.zw, 0.0, -1.0)).w;
    }
    float normalMapArrayW2;
    if (UseTexture2DArray)
    {
        normalMapArrayW2 = normalMapArray.SampleBias(normalArraySml_shared, float3(input.texcoord7.zw, product),
            -1.0).w;
    }
    else
    {
        normalMapArrayW2 = tex2Dbias(normalSmlSampler, float4(input.texcoord7.zw, 0.0, -1.0)).w;
    }
    float2 sum3 = (0.5 - normalMapArrayW) * input.texcoord6.xy + input.texcoord6.zw;
    float2 sum4 = sum3 - input.texcoord9.zw;
    float2 product3 = (1.0 - sum4 * value8) * (value8 * sum4);
    float value13 = 0.0 >= -(product3.y * product3.x) ? 1.0 : 0.0;
    float3 normalMapArrayXyz;
    if (UseTexture2DArray)
    {
        normalMapArrayXyz = normalMapArray.SampleBias(normalArraySml_shared, float3(sum3, product), -1.0).xyz;
    }
    else
    {
        normalMapArrayXyz = tex2Dbias(normalSmlSampler, float4(sum3, 0.0, -1.0)).zyx;
    }
    if (EnableConvertTolinear)
    {
        normalMapArrayXyz = pow(normalMapArrayXyz, g_gammaCorrection.x);
    }
    float2 sum5 = (0.5 - normalMapArrayW2) * input.texcoord7.xy + input.texcoord7.zw;
    float2 product4 = (sum5 - input.texcoord9.zw) * value8;
    float sum6 = product4.x - value7;
    float sum7 = product4.y - (1.0 - value7);
    bool condition = 0.0 >= -(sum7 * (1.0 - sum7) * (sum6 * (1.0 - sum6)));
    float3 normalMapArrayXyz1;
    if (UseTexture2DArray)
    {
        normalMapArrayXyz1 = normalMapArray.SampleBias(normalArraySml_shared, float3(sum5, product), -1.0).xyz;
    }
    else
    {
        normalMapArrayXyz1 = tex2Dbias(normalSmlSampler, float4(sum5, 0.0, -1.0)).zyx;
    }
    if (EnableConvertTolinear)
    {
        normalMapArrayXyz1 = pow(normalMapArrayXyz1, g_gammaCorrection.x);
    }
    float2 sum8 = (0.5 - normalMapArrayW1) * input.texcoord8.xy + input.texcoord8.zw;
    float2 sum9 = (sum8 - input.texcoord9.zw) * value8 - 1.0;
    float2 product5 = sum9 * (1.0 - sum9);
    if (dot(float3(value13, condition ? 1.0 : 0.0, 0.0 >= -(product5.y * product5.x) ? 1.0 : 0.0),
        float3(value1, abs(sum1), value2)) - 0.5 < 0.0)
    {
        discard;
    }
    float3 normalMapArrayXyz2;
    if (UseTexture2DArray)
    {
        normalMapArrayXyz2 = normalMapArray.SampleBias(normalArraySml_shared, float3(sum8, product), -1.0).xyz;
    }
    else
    {
        normalMapArrayXyz2 = tex2Dbias(normalSmlSampler, float4(sum8, 0.0, -1.0)).zyx;
    }
    if (EnableConvertTolinear)
    {
        normalMapArrayXyz2 = pow(normalMapArrayXyz2, g_gammaCorrection.x);
    }
    float3 sum11 = (normalMapArrayXyz2 * value2 + (normalMapArrayXyz * value1 + abs(sum1) * normalMapArrayXyz1)) * 2.0
        - 1.0;
    float2 value14;
    if (UseTexture2DArray)
    {
        value14 = sum11.xz;
    }
    else
    {
        value14 = sum11.zx;
    }
    float value15, value16;
    if (EnableConvertTolinear)
    {
        value15 = sum11.y;
    }
    else
    {
        value15 = value14.x;
        value16 = sum11.y;
    }
    if (EnableConvertTolinear)
    {
        value16 = value14.x;
    }
    float2 product6 = value14 * -input.texcoord11.yx;
    float product7 = value15 * -input.texcoord11.z;
    float product8 = -input.texcoord11.z * value16;
    float value17;
    if (EnableConvertTolinear)
    {
        value17 = product8;
    }
    else
    {
        value17 = product7;
        product7 = product8;
    }
    float3 product9 = input.texcoord11.w * sum11;
    float2 value18;
    if (!UseTexture2DArray)
    {
        value18 = product9.xz;
    }
    else
    {
        value18 = product9.zx;
    }
    float sum12 = value18.x + (-input.texcoord11.x * sum11.y - product6.x);
    float sum13 = product9.y + (value17 - product6.y);
    float product10 = sum12 * -input.texcoord11.x;
    float sum14 = ((-input.texcoord11.y * sum12 - sum13 * -input.texcoord11.z) * 2.0 + value14.x) * 0.5 + 0.5;
    float sum15 = value18.y + (-input.texcoord11.y * value14.y - product7);
    output.sv_target1 = float4(sum14, ((-input.texcoord11.z * sum15 - product10) * 2.0 + sum11.y) * 0.5 + 0.5,
        ((-input.texcoord11.x * sum13 - sum15 * -input.texcoord11.y) * 2.0 + value14.y) * 0.5 + 0.5, sum2);
    if (DitherTestEnable)
    {
        float product2 = float(asuint(input.texcoord12.y) & 255u) * g_tintColor.w * g_ditherCoeff;
        if (product2 * input.texcoord10.w * 0.000039215687
            - frac(g_time.z * 0.41421357 + dot(input.sv_position0.xy, float2(0.7548777, 0.5698403))) - 0.0001 < 0.0)
        {
            discard;
        }
    }
    float value10;
    if (AlphaTestEnable)
    {
        value10 = float(alphaReference);
    }
    float4 diffuseMapArraySample, diffuseMapSample, diffuseMapArraySample1, diffuseMapSample1, diffuseMapArraySample2,
        diffuseMapSample2;
    if (UseTexture2DArray)
    {
        diffuseMapArraySample = diffuseMapArray.Sample(albedoArraySml_shared, float3(sum3, product));
        diffuseMapArraySample1 = diffuseMapArray.Sample(albedoArraySml_shared, float3(sum5, product));
        diffuseMapArraySample2 = diffuseMapArray.Sample(albedoArraySml_shared, float3(sum8, product));
    }
    else
    {
        diffuseMapSample = tex2D(albedoSmlSampler, sum3);
        diffuseMapSample1 = tex2D(albedoSmlSampler, sum5);
        diffuseMapSample2 = tex2D(albedoSmlSampler, sum8);
    }
    float3 diffuseMapArrayXyz;
    if (UseTexture2DArray)
    {
        diffuseMapArrayXyz = diffuseMapArraySample.xyz;
    }
    else
    {
        diffuseMapArrayXyz = diffuseMapSample.xyz;
    }
    float3 diffuseMapArrayXyz1;
    if (UseTexture2DArray)
    {
        diffuseMapArrayXyz1 = diffuseMapArraySample1.xyz;
    }
    else
    {
        diffuseMapArrayXyz1 = diffuseMapSample1.xyz;
    }
    float3 diffuseMapArrayXyz2;
    if (UseTexture2DArray)
    {
        diffuseMapArrayXyz2 = diffuseMapArraySample2.xyz;
    }
    else
    {
        diffuseMapArrayXyz2 = diffuseMapSample2.xyz;
    }
    float3 sum10 = diffuseMapArrayXyz2 * value2 + (diffuseMapArrayXyz * value1 + abs(sum1) * diffuseMapArrayXyz1);
    output.sv_target2 = float4(product1 * sum10.x * 0.003921569,
        float2(asuint(input.texcoord12.y) >> uint2(16u, 8u) & 255u) * g_tintColor.yz * sum10.yz * 0.003921569, 0.0);
    if (AlphaTestEnable)
    {
        float diffuseMapArrayW;
        if (UseTexture2DArray)
        {
            diffuseMapArrayW = diffuseMapArraySample.w;
        }
        else
        {
            diffuseMapArrayW = diffuseMapSample.w;
        }
        float diffuseMapArrayW1;
        if (UseTexture2DArray)
        {
            diffuseMapArrayW1 = diffuseMapArraySample1.w;
        }
        else
        {
            diffuseMapArrayW1 = diffuseMapSample1.w;
        }
        float diffuseMapArrayW2;
        if (UseTexture2DArray)
        {
            diffuseMapArrayW2 = diffuseMapArraySample2.w;
        }
        else
        {
            diffuseMapArrayW2 = diffuseMapSample2.w;
        }
        if (min(diffuseMapArrayW2 * value2 + (diffuseMapArrayW * value1 + abs(sum1) * diffuseMapArrayW1), 1.0)
            - value10 * 0.003921569 - 0.0001 < 0.0)
        {
            discard;
        }
    }
    return output;
}

VS_OUTPUT_1 fxo_entry4(VS_INPUT_1 input, uniform int VertexColorMode)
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
        precise float4 fxo_tmp_precise_s168 = mad(asfloat(r1.wwww), (0.984375f).xxxx, (0.0078125f).xxxx);
        uint4 fxo_tmp_ssa_s169 = asuint((fxo_tmp_precise_s168));
        r3.x = fxo_tmp_ssa_s169.x;
        r3.y = asuint(((0.5f).xxxx)).y;
        r3.z = asuint((float4(asfloat((g_useDitherOverLifetime) ? 0xffffffffu : 0u), asfloat((g_useGradient) ? 0xffffffffu : 0u), asfloat((g_useTemperatureGradient) ? 0xffffffffu : 0u), g_sizeOverLifetime).wwww)).z;
        r2.y = asuint((g_particleCurves.SampleLevel(SS_FILTER_LINEAR_ADDRESS_CLAMP_shared, asfloat(r3.xyzx).xyz, (0.0f).xxxx.x).yxzw)).y;
        precise float4 fxo_tmp_precise_s170 = (asfloat(r0.zzzz) * asfloat(r2.yyyy));
        uint4 fxo_tmp_ssa_s171 = asuint((fxo_tmp_precise_s170));
        r2.y = fxo_tmp_ssa_s171.y;
    }
    else {
        r2.y = r0.zzzz.y;
    }
    if (asuint((asuint(float4(asfloat(g_fieldOffsets[0][0]), asfloat(g_fieldOffsets[0][1]), asfloat(g_fieldOffsets[0][2]), asfloat(g_fieldOffsets[0][3])).wwww)).x) != 0u) {
        r0.x = (((r0.xxxx * asuint(float4(asfloat(g_particleStride), asfloat(g_systemGpuId), asfloat(g_particleBufferCapacity), asfloat((g_physicalBaseEffect) ? 0xffffffffu : 0u)).xxxx)) + asuint(float4(asfloat(g_fieldOffsets[0][0]), asfloat(g_fieldOffsets[0][1]), asfloat(g_fieldOffsets[0][2]), asfloat(g_fieldOffsets[0][3])).wwww))).x;
        r2.zw = asuint((asfloat(g_particlesStatic.Load4(asuint(r0.xxxx).x)).xxxy)).zw;
        r3.xy = (r2.zzzz >> (uint4(17u, 6u, 0u, 0u) & 31u)).xy;
        r3.xy = ((r3.xyxx & uint4(32752u, 32752u, 0u, 0u))).xy;
        r3.xy = asuint((float4(f16tof32(asuint(r3.xyxx).x), f16tof32(asuint(r3.xyxx).y), f16tof32(asuint(r3.xyxx).z), f16tof32(asuint(r3.xyxx).w)))).xy;
        r0.x = ((uint4)((asuint((0u).xxxx) & ~(((0xffffffffu >> ((32u - min(asuint((10u).xxxx), 32u)) & 31u)) & ((0u).xxxx - uint4(min(asuint((10u).xxxx), 32u) != 0u))) << (asuint((5u).xxxx) & 31u))) | ((asuint(r2.zzzz) << (asuint((5u).xxxx) & 31u)) & (((0xffffffffu >> ((32u - min(asuint((10u).xxxx), 32u)) & 31u)) & ((0u).xxxx - uint4(min(asuint((10u).xxxx), 32u) != 0u))) << (asuint((5u).xxxx) & 31u))))).x;
        r3.z = asuint((float4(f16tof32(asuint(r0.xxxx).x), f16tof32(asuint(r0.xxxx).y), f16tof32(asuint(r0.xxxx).z), f16tof32(asuint(r0.xxxx).w)))).z;
        precise float4 fxo_tmp_precise_s172 = mad(asfloat(r3.xyzx), float4(2.0f, 2.0f, 2.0f, 0.0f), float4(-1.0f, -1.0f, -1.0f, 0.0f));
        uint4 fxo_tmp_ssa_s173 = asuint((fxo_tmp_precise_s172));
        r3.xyz = fxo_tmp_ssa_s173.xyz;
        precise float4 fxo_tmp_precise_s174 = (asfloat(r2.wwww) * (3.1415927f).xxxx);
        uint4 fxo_tmp_ssa_s175 = asuint((fxo_tmp_precise_s174));
        r0.x = fxo_tmp_ssa_s175.x;
        r0.x = asuint((sin(asfloat(r0.xxxx)))).x;
        r4.x = asuint((cos(asfloat(r0.xxxx)))).x;
        precise float4 fxo_tmp_precise_s176 = (asfloat(r0.xxxx) * asfloat(r3.xyzx));
        uint4 fxo_tmp_ssa_s177 = asuint((fxo_tmp_precise_s176));
        r3.xyz = fxo_tmp_ssa_s177.xyz;
    }
    else {
        if (asuint((asuint(float4(asfloat((g_rotate) ? 0xffffffffu : 0u), asfloat((g_useRandomGradient) ? 0xffffffffu : 0u), g_randomGradientColor, 0.0f).xxxx)).x) != 0u) {
            precise float4 fxo_tmp_precise_s178 = mad(asfloat(r2.xxxx), (0.024420027f).xxxx, (-asfloat(r0.wwww)));
            uint4 fxo_tmp_ssa_s179 = asuint((fxo_tmp_precise_s178));
            r0.x = fxo_tmp_ssa_s179.x;
            r0.y = ((r0.yyyy & (4293918720u).xxxx)).y;
            r0.z = (((r0.zzzz * (747796405u).xxxx) + (2891336453u).xxxx)).z;
            r0.w = (r0.zzzz >> ((28u).xxxx & 31u)).w;
            r0.w = (asint((r0.wwww + (4u).xxxx))).w;
            r0.w = (r0.zzzz >> (r0.wwww & 31u)).w;
            r0.z = ((uint4)((asuint(r0.zzzz) ^ asuint(r0.wwww)))).z;
            r0.z = ((r0.zzzz * asuint((5.638329e-29f).xxxx))).z;
            r0.w = (r0.zzzz >> ((22u).xxxx & 31u)).w;
            r0.z = ((uint4)((asuint(r0.zzzz) ^ asuint(r0.wwww)))).z;
            r0.y = (asint((r0.zzzz + r0.yyyy))).y;
            r0.y = (((r0.yyyy * (747796405u).xxxx) + (2891336453u).xxxx)).y;
            r0.z = (r0.yyyy >> ((28u).xxxx & 31u)).z;
            r0.z = (asint((r0.zzzz + (4u).xxxx))).z;
            r0.z = (r0.yyyy >> (r0.zzzz & 31u)).z;
            r0.y = ((uint4)((asuint(r0.yyyy) ^ asuint(r0.zzzz)))).y;
            r0.y = ((r0.yyyy * asuint((5.638329e-29f).xxxx))).y;
            r0.z = (r0.yyyy >> ((22u).xxxx & 31u)).z;
            r5.x = ((uint4)((asuint(r0.yyyy) ^ asuint(r0.zzzz)))).x;
            r5.yz = (asint((r5.xxxx + uint4(0u, 1u, 2u, 0u)))).yz;
            r5.xyzw = (((r5.xyzx * uint4(1664525u, 1664525u, 1664525u, 747796405u)) + uint4(1013904223u, 1013904223u, 1013904223u, 2891336453u))).xyzw;
            r6.x = (((r5.yyyy * r5.zzzz) + r5.xxxx)).x;
            r6.y = (((r5.zzzz * r6.xxxx) + r5.yyyy)).y;
            r6.z = (((r6.xxxx * r6.yyyy) + r5.zzzz)).z;
            r0.yzw = (r6.xxyz >> (uint4(0u, 16u, 16u, 16u) & 31u)).yzw;
            r0.yzw = ((uint4)((asuint(r0.yyzw) ^ asuint(r6.xxyz)))).yzw;
            r5.x = (((r0.zzzz * r0.wwww) + r0.yyyy)).x;
            r5.y = (((r0.wwww * r5.xxxx) + r0.zzzz)).y;
            r5.z = (((r5.xxxx * r5.yyyy) + r0.wwww)).z;
            r0.yzw = (r5.xxyz >> (uint4(0u, 9u, 9u, 9u) & 31u)).yzw;
            r0.yzw = (asint((r0.yyzw + uint4(0u, 1065353216u, 1065353216u, 1065353216u)))).yzw;
            precise float4 fxo_tmp_precise_s180 = (asfloat(r0.yyzw) + float4(0.0f, -1.0f, -1.0f, -1.0f));
            uint4 fxo_tmp_ssa_s181 = asuint((fxo_tmp_precise_s180));
            r0.yzw = fxo_tmp_ssa_s181.yzw;
            r0.yzw = asuint((asuint(float4(asfloat((g_randomAngle) ? 0xffffffffu : 0u), asfloat((g_randomAxis) ? 0xffffffffu : 0u), 0.0f, 0.0f).yyyy) != 0u ? asfloat(r0.yyzw) : float4(g_rotationParams0.x, g_rotationParams0.y, g_rotationParams0.z, g_rotationParams0.w).xxyz)).yzw;
            r2.x = asuint((dot(asfloat(r0.yzwy).xyz, asfloat(r0.yzwy).xyz).xxxx)).x;
            r2.z = asuint((asfloat(((asfloat(r2.xxxx) == (0.0f).xxxx)) ? 0xffffffffu : 0u))).z;
            r2.x = asuint((rsqrt(asfloat(r2.xxxx)))).x;
            precise float4 fxo_tmp_precise_s182 = (asfloat(r0.yyzw) * asfloat(r2.xxxx));
            uint4 fxo_tmp_ssa_s183 = asuint((fxo_tmp_precise_s182));
            r0.yzw = fxo_tmp_ssa_s183.yzw;
            r0.yzw = asuint((asuint(asfloat(r2.zzzz)) != 0u ? float4(0.0f, 0.0f, 0.0f, 0.0f) : asfloat(r0.yyzw))).yzw;
            r2.x = (r5.wwww >> ((28u).xxxx & 31u)).x;
            r2.x = (asint((r2.xxxx + (4u).xxxx))).x;
            r2.x = (r5.wwww >> (r2.xxxx & 31u)).x;
            r2.x = ((uint4)((asuint(r5.wwww) ^ asuint(r2.xxxx)))).x;
            r2.x = ((r2.xxxx * asuint((5.638329e-29f).xxxx))).x;
            r2.z = (r2.xxxx >> ((22u).xxxx & 31u)).z;
            r2.x = ((uint4)((asuint(r2.xxxx) ^ asuint(r2.zzzz)))).x;
            r2.x = (((r2.xxxx * (747796405u).xxxx) + (2891336453u).xxxx)).x;
            r2.z = (r2.xxxx >> ((28u).xxxx & 31u)).z;
            r2.z = (asint((r2.zzzz + (4u).xxxx))).z;
            r2.z = (r2.xxxx >> (r2.zzzz & 31u)).z;
            r2.x = ((uint4)((asuint(r2.xxxx) ^ asuint(r2.zzzz)))).x;
            r2.x = ((r2.xxxx * asuint((5.638329e-29f).xxxx))).x;
            r2.z = (r2.xxxx >> ((22u).xxxx & 31u)).z;
            r2.x = ((uint4)((asuint(r2.xxxx) ^ asuint(r2.zzzz)))).x;
            r2.z = (r2.xxxx >> ((9u).xxxx & 31u)).z;
            r2.z = (asint((r2.zzzz + (1065353216u).xxxx))).z;
            precise float4 fxo_tmp_precise_s184 = (asfloat(r2.zzzz) + (-1.0f).xxxx);
            uint4 fxo_tmp_ssa_s185 = asuint((fxo_tmp_precise_s184));
            r2.z = fxo_tmp_ssa_s185.z;
            precise float4 fxo_tmp_expr_s186 = float4(g_rotationParams2.x, g_rotationParams2.y, g_rotationParams2.z, g_rotationParams2.w);
            precise float4 fxo_tmp_precise_s187 = ((-fxo_tmp_expr_s186.xxxx) + fxo_tmp_expr_s186.yyyy);
            uint4 fxo_tmp_ssa_s188 = asuint((fxo_tmp_precise_s187));
            r2.w = fxo_tmp_ssa_s188.w;
            precise float4 fxo_tmp_precise_s189 = mad(asfloat(r2.zzzz), asfloat(r2.wwww), float4(g_rotationParams2.x, g_rotationParams2.y, g_rotationParams2.z, g_rotationParams2.w).xxxx);
            uint4 fxo_tmp_ssa_s190 = asuint((fxo_tmp_precise_s189));
            r2.z = fxo_tmp_ssa_s190.z;
            r2.x = (((r2.xxxx * (747796405u).xxxx) + (2891336453u).xxxx)).x;
            r2.w = (r2.xxxx >> ((28u).xxxx & 31u)).w;
            r2.w = (asint((r2.wwww + (4u).xxxx))).w;
            r2.w = (r2.xxxx >> (r2.wwww & 31u)).w;
            r2.x = ((uint4)((asuint(r2.xxxx) ^ asuint(r2.wwww)))).x;
            r2.x = ((r2.xxxx * asuint((5.638329e-29f).xxxx))).x;
            r2.w = (r2.xxxx >> ((22u).xxxx & 31u)).w;
            r2.x = ((uint4)((asuint(r2.xxxx) ^ asuint(r2.wwww)))).x;
            r2.x = (r2.xxxx >> ((9u).xxxx & 31u)).x;
            r2.x = (asint((r2.xxxx + (1065353216u).xxxx))).x;
            precise float4 fxo_tmp_precise_s191 = (asfloat(r2.xxxx) + (-1.0f).xxxx);
            uint4 fxo_tmp_ssa_s192 = asuint((fxo_tmp_precise_s191));
            r2.x = fxo_tmp_ssa_s192.x;
            precise float4 fxo_tmp_precise_s193 = (asfloat(r2.xxxx) * (6.2831855f).xxxx);
            uint4 fxo_tmp_ssa_s194 = asuint((fxo_tmp_precise_s193));
            r2.w = fxo_tmp_ssa_s194.w;
            precise float4 fxo_tmp_expr_s195 = float4(g_rotationParams1.x, g_rotationParams1.y, g_rotationParams1.z, g_rotationParams1.w);
            precise float4 fxo_tmp_precise_s196 = ((-fxo_tmp_expr_s195.xxxx) + fxo_tmp_expr_s195.yyyy);
            uint4 fxo_tmp_ssa_s197 = asuint((fxo_tmp_precise_s196));
            r3.w = fxo_tmp_ssa_s197.w;
            precise float4 fxo_tmp_precise_s198 = mad(asfloat(r2.xxxx), asfloat(r3.wwww), float4(g_rotationParams1.x, g_rotationParams1.y, g_rotationParams1.z, g_rotationParams1.w).xxxx);
            uint4 fxo_tmp_ssa_s199 = asuint((fxo_tmp_precise_s198));
            r2.x = fxo_tmp_ssa_s199.x;
            precise float4 fxo_tmp_precise_s200 = (asfloat(r2.xxxx) * (0.017453292f).xxxx);
            uint4 fxo_tmp_ssa_s201 = asuint((fxo_tmp_precise_s200));
            r2.x = fxo_tmp_ssa_s201.x;
            r2.x = asuint((asuint(float4(asfloat((g_randomAngle) ? 0xffffffffu : 0u), asfloat((g_randomAxis) ? 0xffffffffu : 0u), 0.0f, 0.0f).xxxx) != 0u ? asfloat(r2.wwww) : asfloat(r2.xxxx))).x;
            precise float4 fxo_tmp_precise_s202 = mad(asfloat(r2.zzzz), asfloat(r0.xxxx), asfloat(r2.xxxx));
            uint4 fxo_tmp_ssa_s203 = asuint((fxo_tmp_precise_s202));
            r0.x = fxo_tmp_ssa_s203.x;
            precise float4 fxo_tmp_precise_s204 = (asfloat(r0.xxxx) * (0.5f).xxxx);
            uint4 fxo_tmp_ssa_s205 = asuint((fxo_tmp_precise_s204));
            r0.x = fxo_tmp_ssa_s205.x;
            r0.x = asuint((sin(asfloat(r0.xxxx)))).x;
            r4.x = asuint((cos(asfloat(r0.xxxx)))).x;
            precise float4 fxo_tmp_precise_s206 = (asfloat(r0.xxxx) * asfloat(r0.yzwy));
            uint4 fxo_tmp_ssa_s207 = asuint((fxo_tmp_precise_s206));
            r3.xyz = fxo_tmp_ssa_s207.xyz;
        }
        else {
            r3.xyz = asuint((float4(0.0f, 0.0f, 0.0f, 0.0f))).xyz;
            r4.x = asuint(((1.0f).xxxx)).x;
        }
    }
    if (VertexColorMode == 0 || VertexColorMode == 2 || VertexColorMode == 3) {
        precise float4 fxo_tmp_precise_s36 = mad(v0.xyzx, asfloat(r2.yyyy), asfloat(r1.xyzx));
        uint4 fxo_tmp_ssa_s37 = asuint((fxo_tmp_precise_s36));
        uint4 fxo_tmp_ssa_s38 = ((uint4)((asuint(asuint(v1.xxxx)) >> (asuint(uint4(8u, 16u, 0u, 0u)) & 31u)) & ((0xffffffffu >> ((32u - min(asuint(uint4(8u, 8u, 0u, 0u)), 32u)) & 31u)) & ((0u).xxxx - uint4(min(asuint(uint4(8u, 8u, 0u, 0u)), 32u) != 0u)))));
        uint4 fxo_tmp_ssa_s39 = asuint((float4(uint4(fxo_tmp_ssa_s38.x, fxo_tmp_ssa_s38.x, fxo_tmp_ssa_s38.y, fxo_tmp_ssa_s38.x))));
        uint4 fxo_tmp_expr_s40 = (asuint(v1.xxxx) & (255u).xxxx);
        uint4 fxo_tmp_ssa_s41 = asuint((float4(uint4(fxo_tmp_expr_s40.w, fxo_tmp_expr_s40.w, fxo_tmp_expr_s40.w, fxo_tmp_expr_s40.w))));
        precise float4 fxo_tmp_precise_s42 = mad(asfloat(uint4(fxo_tmp_ssa_s41.x, fxo_tmp_ssa_s39.y, fxo_tmp_ssa_s39.z, fxo_tmp_ssa_s41.x)), float4(0.007874016f, 0.007874016f, 0.007874016f, 0.0f), float4(-1.0f, -1.0f, -1.0f, 0.0f));
        uint4 fxo_tmp_ssa_s43 = asuint((fxo_tmp_precise_s42));
        precise float4 fxo_tmp_precise_s44 = (asfloat(uint4(asuint(fxo_tmp_ssa_s43).z, asuint(fxo_tmp_ssa_s43).x, asuint(fxo_tmp_ssa_s43).y, asuint(fxo_tmp_ssa_s43).z)) * asfloat(r3.xyzx));
        uint4 fxo_tmp_ssa_s45 = asuint((fxo_tmp_precise_s44));
        precise float4 fxo_tmp_precise_s46 = mad(asfloat(r3.zxyz), asfloat(uint4(asuint(fxo_tmp_ssa_s43).x, asuint(fxo_tmp_ssa_s43).y, asuint(fxo_tmp_ssa_s43).z, asuint(fxo_tmp_ssa_s43).x)), (-asfloat(uint4(asuint(fxo_tmp_ssa_s45).x, asuint(fxo_tmp_ssa_s45).y, asuint(fxo_tmp_ssa_s45).z, asuint(fxo_tmp_ssa_s45).x))));
        uint4 fxo_tmp_ssa_s47 = asuint((fxo_tmp_precise_s46));
        precise float4 fxo_tmp_precise_s48 = mad(asfloat(r4.xxxx), asfloat(uint4(asuint(fxo_tmp_ssa_s43).y, asuint(fxo_tmp_ssa_s43).z, asuint(fxo_tmp_ssa_s43).x, asuint(fxo_tmp_ssa_s43).y)), asfloat(uint4(asuint(fxo_tmp_ssa_s47).x, asuint(fxo_tmp_ssa_s47).y, asuint(fxo_tmp_ssa_s47).z, asuint(fxo_tmp_ssa_s47).x)));
        uint4 fxo_tmp_ssa_s49 = asuint((fxo_tmp_precise_s48));
        precise float4 fxo_tmp_precise_s50 = (asfloat(uint4(asuint(fxo_tmp_ssa_s49).x, asuint(fxo_tmp_ssa_s49).x, asuint(fxo_tmp_ssa_s49).y, asuint(fxo_tmp_ssa_s49).z)) * asfloat(r3.zzxy));
        uint4 fxo_tmp_ssa_s51 = asuint((fxo_tmp_precise_s50));
        precise float4 fxo_tmp_precise_s52 = mad(asfloat(r3.yzxy), asfloat(uint4(asuint(fxo_tmp_ssa_s49).y, asuint(fxo_tmp_ssa_s49).z, asuint(fxo_tmp_ssa_s49).x, asuint(fxo_tmp_ssa_s49).y)), (-asfloat(uint4(asuint(fxo_tmp_ssa_s51).y, asuint(fxo_tmp_ssa_s51).z, asuint(fxo_tmp_ssa_s51).w, asuint(fxo_tmp_ssa_s51).y))));
        uint4 fxo_tmp_ssa_s53 = asuint((fxo_tmp_precise_s52));
        precise float4 fxo_tmp_precise_s54 = mad(asfloat(uint4(asuint(fxo_tmp_ssa_s53).x, asuint(fxo_tmp_ssa_s53).y, asuint(fxo_tmp_ssa_s53).z, asuint(fxo_tmp_ssa_s53).x)), float4(2.0f, 2.0f, 2.0f, 0.0f), asfloat(uint4(asuint(fxo_tmp_ssa_s43).x, asuint(fxo_tmp_ssa_s43).y, asuint(fxo_tmp_ssa_s43).z, asuint(fxo_tmp_ssa_s43).x)));
        o2.xyz = (fxo_tmp_precise_s54).xyz;
        uint fxo_expr_13 = asuint(fxo_tmp_ssa_s37).y;
        precise float4 fxo_precise_1167 = (asfloat(uint4(fxo_expr_13, fxo_expr_13, fxo_expr_13, fxo_expr_13)) * float4(g_jitteredViewProjMat[1][0], g_jitteredViewProjMat[1][1], g_jitteredViewProjMat[1][2], g_jitteredViewProjMat[1][3]));
        uint fxo_tmp_expr_s57 = asuint(fxo_tmp_ssa_s37).x;
        precise float4 fxo_precise_1175 = mad(asfloat(uint4(fxo_tmp_expr_s57, fxo_tmp_expr_s57, fxo_tmp_expr_s57, fxo_tmp_expr_s57)), float4(g_jitteredViewProjMat[0][0], g_jitteredViewProjMat[0][1], g_jitteredViewProjMat[0][2], g_jitteredViewProjMat[0][3]), fxo_precise_1167);
        uint fxo_tmp_expr_s59 = asuint(fxo_tmp_ssa_s37).z;
        precise float4 fxo_precise_1185 = mad(asfloat(uint4(fxo_tmp_expr_s59, fxo_tmp_expr_s59, fxo_tmp_expr_s59, fxo_tmp_expr_s59)), float4(g_jitteredViewProjMat[2][0], g_jitteredViewProjMat[2][1], g_jitteredViewProjMat[2][2], g_jitteredViewProjMat[2][3]), fxo_precise_1175);
        precise float4 fxo_precise_1195 = (fxo_precise_1185 + float4(g_jitteredViewProjMat[3][0], g_jitteredViewProjMat[3][1], g_jitteredViewProjMat[3][2], g_jitteredViewProjMat[3][3]));
        o0.xyzw = (fxo_precise_1195).xyzw;
        uint4 fxo_tmp_ssa_s62 = ((uint4)((asuint(asuint(v3.xxxx)) >> (asuint(uint4(8u, 16u, 0u, 0u)) & 31u)) & ((0xffffffffu >> ((32u - min(asuint(uint4(8u, 8u, 0u, 0u)), 32u)) & 31u)) & ((0u).xxxx - uint4(min(asuint(uint4(8u, 8u, 0u, 0u)), 32u) != 0u)))));
        uint4 fxo_tmp_ssa_s63 = asuint((float4(uint4(fxo_tmp_ssa_s62.x, fxo_tmp_ssa_s62.x, fxo_tmp_ssa_s62.y, fxo_tmp_ssa_s62.x))));
        uint4 fxo_tmp_expr_s64 = (asuint(v3.xxxx) & (255u).xxxx);
        uint4 fxo_tmp_ssa_s65 = asuint((float4(uint4(fxo_tmp_expr_s64.w, fxo_tmp_expr_s64.w, fxo_tmp_expr_s64.w, fxo_tmp_expr_s64.w))));
        precise float4 fxo_tmp_precise_s66 = mad(asfloat(uint4(fxo_tmp_ssa_s65.x, fxo_tmp_ssa_s63.y, fxo_tmp_ssa_s63.z, fxo_tmp_ssa_s65.x)), float4(0.007874016f, 0.007874016f, 0.007874016f, 0.0f), float4(-1.0f, -1.0f, -1.0f, 0.0f));
        uint4 fxo_tmp_ssa_s67 = asuint((fxo_tmp_precise_s66));
        precise float4 fxo_tmp_precise_s68 = (asfloat(uint4(asuint(fxo_tmp_ssa_s67).z, asuint(fxo_tmp_ssa_s67).x, asuint(fxo_tmp_ssa_s67).y, asuint(fxo_tmp_ssa_s67).z)) * asfloat(r3.xyzx));
        uint4 fxo_tmp_ssa_s69 = asuint((fxo_tmp_precise_s68));
        precise float4 fxo_tmp_precise_s70 = mad(asfloat(r3.zxyz), asfloat(uint4(asuint(fxo_tmp_ssa_s67).x, asuint(fxo_tmp_ssa_s67).y, asuint(fxo_tmp_ssa_s67).z, asuint(fxo_tmp_ssa_s67).x)), (-asfloat(uint4(asuint(fxo_tmp_ssa_s69).x, asuint(fxo_tmp_ssa_s69).y, asuint(fxo_tmp_ssa_s69).z, asuint(fxo_tmp_ssa_s69).x))));
        uint4 fxo_tmp_ssa_s71 = asuint((fxo_tmp_precise_s70));
        precise float4 fxo_tmp_precise_s72 = mad(asfloat(uint4(r4.x, r4.x, r4.x, r4.x)), asfloat(uint4(asuint(fxo_tmp_ssa_s67).y, asuint(fxo_tmp_ssa_s67).z, asuint(fxo_tmp_ssa_s67).x, asuint(fxo_tmp_ssa_s67).y)), asfloat(uint4(asuint(fxo_tmp_ssa_s71).x, asuint(fxo_tmp_ssa_s71).y, asuint(fxo_tmp_ssa_s71).z, asuint(fxo_tmp_ssa_s71).x)));
        uint4 fxo_tmp_ssa_s73 = asuint((fxo_tmp_precise_s72));
        precise float4 fxo_tmp_precise_s74 = (asfloat(uint4(asuint(fxo_tmp_ssa_s73).x, asuint(fxo_tmp_ssa_s73).x, asuint(fxo_tmp_ssa_s73).y, asuint(fxo_tmp_ssa_s73).z)) * asfloat(r3.zzxy));
        uint4 fxo_tmp_ssa_s75 = asuint((fxo_tmp_precise_s74));
        precise float4 fxo_tmp_precise_s76 = mad(asfloat(r3.yzxy), asfloat(uint4(asuint(fxo_tmp_ssa_s73).y, asuint(fxo_tmp_ssa_s73).z, asuint(fxo_tmp_ssa_s73).x, asuint(fxo_tmp_ssa_s73).y)), (-asfloat(uint4(asuint(fxo_tmp_ssa_s75).y, asuint(fxo_tmp_ssa_s75).z, asuint(fxo_tmp_ssa_s75).w, asuint(fxo_tmp_ssa_s75).y))));
        uint4 fxo_tmp_ssa_s77 = asuint((fxo_tmp_precise_s76));
        precise float4 fxo_tmp_precise_s78 = mad(asfloat(uint4(asuint(fxo_tmp_ssa_s77).x, asuint(fxo_tmp_ssa_s77).y, asuint(fxo_tmp_ssa_s77).z, asuint(fxo_tmp_ssa_s77).x)), float4(2.0f, 2.0f, 2.0f, 0.0f), asfloat(uint4(asuint(fxo_tmp_ssa_s67).x, asuint(fxo_tmp_ssa_s67).y, asuint(fxo_tmp_ssa_s67).z, asuint(fxo_tmp_ssa_s67).x)));
        o3.xyz = (fxo_tmp_precise_s78).xyz;
        uint4 fxo_tmp_ssa_s79 = ((uint4)((asuint(asuint(v2.xxxx)) >> (asuint(uint4(8u, 16u, 0u, 0u)) & 31u)) & ((0xffffffffu >> ((32u - min(asuint(uint4(8u, 8u, 0u, 0u)), 32u)) & 31u)) & ((0u).xxxx - uint4(min(asuint(uint4(8u, 8u, 0u, 0u)), 32u) != 0u)))));
        uint4 fxo_tmp_ssa_s80 = asuint((float4(uint4(fxo_tmp_ssa_s79.x, fxo_tmp_ssa_s79.x, fxo_tmp_ssa_s79.y, fxo_tmp_ssa_s79.x))));
        uint4 fxo_tmp_expr_s81 = (asuint(v2.xxxx) & (255u).xxxx);
        uint4 fxo_tmp_ssa_s82 = asuint((float4(uint4(fxo_tmp_expr_s81.w, fxo_tmp_expr_s81.w, fxo_tmp_expr_s81.w, fxo_tmp_expr_s81.w))));
        precise float4 fxo_tmp_precise_s83 = mad(asfloat(uint4(fxo_tmp_ssa_s82.x, fxo_tmp_ssa_s80.y, fxo_tmp_ssa_s80.z, fxo_tmp_ssa_s82.w)), float4(0.007874016f, 0.007874016f, 0.007874016f, 0.007874016f), float4(-1.0f, -1.0f, -1.0f, -1.0f));
        precise float4 fxo_tmp_precise_s84 = (fxo_tmp_precise_s83.yzwy * asfloat(r3.zxyz));
        precise float4 fxo_tmp_precise_s85 = mad(asfloat(r3.yzxy), fxo_tmp_precise_s83.zwyz, (-fxo_tmp_precise_s84));
        precise float4 fxo_tmp_precise_s86 = mad(asfloat(uint4(r4.x, r4.x, r4.x, r4.x)), fxo_tmp_precise_s83, fxo_tmp_precise_s85);
        precise float4 fxo_tmp_precise_s87 = (asfloat(r3.xyxx) * fxo_tmp_precise_s86.zwzz);
        uint4 fxo_tmp_ssa_s88 = asuint((fxo_tmp_precise_s87));
        precise float4 fxo_tmp_precise_s89 = mad(asfloat(r3.zxzz), fxo_tmp_precise_s86.xyxx, (-asfloat(uint4(asuint(fxo_tmp_ssa_s88).x, asuint(fxo_tmp_ssa_s88).y, asuint(fxo_tmp_ssa_s88).x, asuint(fxo_tmp_ssa_s88).x))));
        uint4 fxo_tmp_ssa_s90 = asuint((fxo_tmp_precise_s89));
        precise float4 fxo_tmp_precise_s91 = mad(asfloat(uint4(asuint(fxo_tmp_ssa_s90).x, asuint(fxo_tmp_ssa_s90).x, asuint(fxo_tmp_ssa_s90).y, asuint(fxo_tmp_ssa_s90).x)), float4(0.0f, 2.0f, 2.0f, 0.0f), fxo_tmp_precise_s83.yyzy);
        o4.yz = (fxo_tmp_precise_s91).yz;
        uint4 fxo_tmp_ssa_s92 = asuint((asfloat(((float4(0.0f, 0.0f, 0.0f, 0.0f) != float4(g_fogParams.m_colorEdgeFog.x, g_fogParams.m_colorEdgeFog.y, g_fogParams.m_colorEdgeFog.z, g_fogParams.m_colorEdgeFog.w).wwww)) ? 0xffffffffu : 0u)));
        precise float4 fxo_tmp_precise_s93 = (asfloat(uint4(asuint(fxo_tmp_ssa_s37).x, asuint(fxo_tmp_ssa_s37).z, asuint(fxo_tmp_ssa_s37).x, asuint(fxo_tmp_ssa_s37).z)) + (-float4(g_fogParams.m_innerBB.x, g_fogParams.m_innerBB.y, g_fogParams.m_innerBB.z, g_fogParams.m_innerBB.w)));
        precise float4 fxo_tmp_precise_s94 = saturate((fxo_tmp_precise_s93 * float4(g_fogParams.m_outerBB.x, g_fogParams.m_outerBB.y, g_fogParams.m_outerBB.z, g_fogParams.m_outerBB.w)));
        uint4 fxo_tmp_ssa_s95 = asuint((max(fxo_tmp_precise_s94.ywyy, fxo_tmp_precise_s94.xzxx)));
        uint4 fxo_tmp_ssa_s96 = asuint((max(asfloat(uint4(fxo_tmp_ssa_s95.y, fxo_tmp_ssa_s95.y, fxo_tmp_ssa_s95.y, fxo_tmp_ssa_s95.y)), asfloat(uint4(fxo_tmp_ssa_s95.x, fxo_tmp_ssa_s95.x, fxo_tmp_ssa_s95.x, fxo_tmp_ssa_s95.x)))));
        uint fxo_expr_18 = asuint(fxo_tmp_ssa_s37).y;
        precise float4 fxo_precise_1449 = mad((-asfloat(uint4(fxo_expr_18, fxo_expr_18, fxo_expr_18, fxo_expr_18))), (0.001f).xxxx, float4(g_fogParams.m_scatterStartEnabled.x, g_fogParams.m_scatterStartEnabled.y, g_fogParams.m_scatterStartEnabled.z, g_fogParams.m_scatterStartEnabled.w).zzzz);
        uint4 fxo_ssa_1449_0 = asuint((fxo_precise_1449));
        uint fxo_expr_19 = asuint(fxo_ssa_1449_0).y;
        precise float4 fxo_precise_1460 = saturate((asfloat(uint4(fxo_expr_19, fxo_expr_19, fxo_expr_19, fxo_expr_19)) * float4(g_fogParams.m_scatterStartEnabled.x, g_fogParams.m_scatterStartEnabled.y, g_fogParams.m_scatterStartEnabled.z, g_fogParams.m_scatterStartEnabled.w).wwww));
        uint4 fxo_ssa_1460_0 = asuint((fxo_precise_1460));
        uint fxo_expr_20 = asuint(fxo_ssa_1460_0).y;
        precise float4 fxo_precise_1468 = (asfloat(uint4(fxo_expr_20, fxo_expr_20, fxo_expr_20, fxo_expr_20)) * asfloat(uint4(fxo_tmp_ssa_s96.x, fxo_tmp_ssa_s96.x, fxo_tmp_ssa_s96.x, fxo_tmp_ssa_s96.x)));
        uint4 fxo_ssa_1468_0 = asuint((fxo_precise_1468));
        uint fxo_expr_21 = asuint(fxo_ssa_1468_0).x;
        precise float4 fxo_tmp_precise_s106 = (asfloat(uint4(asuint(fxo_tmp_ssa_s37).x, asuint(fxo_tmp_ssa_s37).y, asuint(fxo_tmp_ssa_s37).z, asuint(fxo_tmp_ssa_s37).x)) + (-float4(g_cameraPos.x, g_cameraPos.y, g_cameraPos.z, g_cameraPos.w).xyzx));
        uint4 fxo_tmp_ssa_s107 = asuint((fxo_tmp_precise_s106));
        uint4 fxo_tmp_expr_s108 = asuint(fxo_tmp_ssa_s107);
        uint4 fxo_tmp_expr_s109 = uint4(fxo_tmp_expr_s108.x, fxo_tmp_expr_s108.y, fxo_tmp_expr_s108.z, fxo_tmp_expr_s108.x);
        float4 fxo_tmp_expr_s110 = asfloat(fxo_tmp_expr_s109);
        float4 fxo_tmp_expr_s111 = dot(fxo_tmp_expr_s110.xyz, fxo_tmp_expr_s110.xyz).xxxx;
        uint4 fxo_tmp_ssa_s112 = asuint((rsqrt(asfloat(uint4(asuint(fxo_tmp_expr_s111).x, asuint(fxo_tmp_expr_s111).x, asuint(fxo_tmp_expr_s111).x, asuint(fxo_tmp_expr_s111).x)))));
        uint fxo_expr_26 = asuint(fxo_tmp_ssa_s107).y;
        uint4 fxo_expr_27 = uint4(fxo_expr_26, fxo_expr_26, fxo_expr_26, fxo_expr_26);
        float4 fxo_expr_28 = abs(asfloat(fxo_expr_27));
        bool4 fxo_expr_29 = ((0.001f).xxxx < fxo_expr_28);
        float4 fxo_expr_30 = asfloat((fxo_expr_29) ? 0xffffffffu : 0u);
        uint fxo_expr_31 = asuint(fxo_tmp_ssa_s107).y;
        uint4 fxo_ssa_1511_0 = asuint((asuint(asfloat(uint4(asuint(fxo_expr_30).x, asuint(fxo_expr_30).x, asuint(fxo_expr_30).x, asuint(fxo_expr_30).x))) != 0u ? asfloat(uint4(fxo_expr_31, fxo_expr_31, fxo_expr_31, fxo_expr_31)) : (0.001f).xxxx));
        precise float4 fxo_precise_1520 = (asfloat(uint4(fxo_ssa_1511_0.y, fxo_ssa_1511_0.y, fxo_ssa_1511_0.y, fxo_ssa_1511_0.y)) * float4(g_fogParams.m_densityHeightFalloffDistance.x, g_fogParams.m_densityHeightFalloffDistance.y, g_fogParams.m_densityHeightFalloffDistance.z, g_fogParams.m_densityHeightFalloffDistance.w).yyyy);
        uint4 fxo_ssa_1520_0 = asuint((fxo_precise_1520));
        uint fxo_expr_32 = asuint(fxo_ssa_1520_0).y;
        uint4 fxo_ssa_1528_0 = asuint((exp2((-asfloat(uint4(fxo_expr_32, fxo_expr_32, fxo_expr_32, fxo_expr_32))))));
        precise float4 fxo_precise_1534 = ((-asfloat(uint4(fxo_ssa_1528_0.x, fxo_ssa_1528_0.x, fxo_ssa_1528_0.x, fxo_ssa_1528_0.x))) + (1.0f).xxxx);
        uint4 fxo_ssa_1534_0 = asuint((fxo_precise_1534));
        uint fxo_expr_33 = asuint(fxo_ssa_1534_0).x;
        precise float4 fxo_precise_1542 = (asfloat(uint4(fxo_expr_33, fxo_expr_33, fxo_expr_33, fxo_expr_33)) * float4(g_fogParamsView.x, g_fogParamsView.y, g_fogParamsView.z, g_fogParamsView.w).xxxx);
        uint4 fxo_ssa_1542_0 = asuint((fxo_precise_1542));
        uint fxo_expr_34 = asuint(fxo_ssa_1542_0).x;
        uint fxo_expr_35 = asuint(fxo_ssa_1520_0).y;
        precise float4 fxo_precise_1550 = (asfloat(uint4(fxo_expr_34, fxo_expr_34, fxo_expr_34, fxo_expr_34)) / asfloat(uint4(fxo_expr_35, fxo_expr_35, fxo_expr_35, fxo_expr_35)));
        uint4 fxo_ssa_1550_0 = asuint((fxo_precise_1550));
        precise float4 fxo_tmp_expr_s131 = asfloat(fxo_tmp_expr_s109);
        precise float4 fxo_tmp_expr_s132 = dot(fxo_tmp_expr_s131.xyz, fxo_tmp_expr_s131.xyz).xxxx;
        precise float4 fxo_tmp_precise_s133 = mad(asfloat(uint4(asuint(fxo_tmp_expr_s132).x, asuint(fxo_tmp_expr_s132).x, asuint(fxo_tmp_expr_s132).x, asuint(fxo_tmp_expr_s132).x)), asfloat(uint4(fxo_tmp_ssa_s112.z, fxo_tmp_ssa_s112.z, fxo_tmp_ssa_s112.z, fxo_tmp_ssa_s112.z)), (-float4(g_fogParams.m_densityHeightFalloffDistance.x, g_fogParams.m_densityHeightFalloffDistance.y, g_fogParams.m_densityHeightFalloffDistance.z, g_fogParams.m_densityHeightFalloffDistance.w).zzzz));
        uint4 fxo_tmp_ssa_s134 = asuint((fxo_tmp_precise_s133));
        uint fxo_tmp_expr_s135 = asuint(fxo_tmp_ssa_s134).x;
        uint4 fxo_tmp_ssa_s136 = asuint((max(asfloat(uint4(fxo_tmp_expr_s135, fxo_tmp_expr_s135, fxo_tmp_expr_s135, fxo_tmp_expr_s135)), (0.0f).xxxx)));
        uint fxo_expr_39 = asuint(fxo_ssa_1550_0).y;
        precise float4 fxo_precise_1575 = (asfloat(uint4(fxo_tmp_ssa_s136.x, fxo_tmp_ssa_s136.x, fxo_tmp_ssa_s136.x, fxo_tmp_ssa_s136.x)) * asfloat(uint4(fxo_expr_39, fxo_expr_39, fxo_expr_39, fxo_expr_39)));
        uint4 fxo_ssa_1575_0 = asuint((fxo_precise_1575));
        uint fxo_expr_40 = asuint(fxo_ssa_1575_0).x;
        uint4 fxo_ssa_1582_0 = asuint((exp2((-asfloat(uint4(fxo_expr_40, fxo_expr_40, fxo_expr_40, fxo_expr_40))))));
        uint4 fxo_ssa_1588_0 = asuint((min(asfloat(uint4(fxo_ssa_1582_0.x, fxo_ssa_1582_0.x, fxo_ssa_1582_0.x, fxo_ssa_1582_0.x)), (1.0f).xxxx)));
        precise float4 fxo_precise_1595 = ((-asfloat(uint4(fxo_ssa_1588_0.x, fxo_ssa_1588_0.x, fxo_ssa_1588_0.x, fxo_ssa_1588_0.x))) + (1.0f).xxxx);
        uint4 fxo_ssa_1595_0 = asuint((fxo_precise_1595));
        uint fxo_expr_41 = asuint(fxo_ssa_1595_0).x;
        precise float4 fxo_precise_1603 = ((-asfloat(uint4(fxo_expr_41, fxo_expr_41, fxo_expr_41, fxo_expr_41))) + (1.0f).xxxx);
        uint4 fxo_ssa_1603_0 = asuint((fxo_precise_1603));
        uint fxo_tmp_expr_s148 = fxo_tmp_ssa_s92.w;
        uint4 fxo_tmp_expr_s149 = uint4(fxo_tmp_expr_s148, fxo_tmp_expr_s148, fxo_tmp_expr_s148, fxo_tmp_expr_s148);
        uint4 fxo_expr_44 = uint4(fxo_expr_21, fxo_expr_21, fxo_expr_21, fxo_expr_21);
        uint4 fxo_expr_45 = (fxo_tmp_expr_s149 & fxo_expr_44);
        uint fxo_expr_46 = asuint(fxo_ssa_1603_0).y;
        uint fxo_expr_47 = asuint(fxo_ssa_1595_0).x;
        precise float4 fxo_precise_1611 = mad(asfloat(uint4(fxo_expr_45.w, fxo_expr_45.w, fxo_expr_45.w, fxo_expr_45.w)), asfloat(uint4(fxo_expr_46, fxo_expr_46, fxo_expr_46, fxo_expr_46)), asfloat(uint4(fxo_expr_47, fxo_expr_47, fxo_expr_47, fxo_expr_47)));
        uint4 fxo_ssa_1611_0 = asuint((fxo_precise_1611));
        uint fxo_expr_48 = asuint(fxo_ssa_1611_0).w;
        precise float4 fxo_precise_1620 = (asfloat(uint4(fxo_expr_48, fxo_expr_48, fxo_expr_48, fxo_expr_48)) * float4(g_fogParams.m_colorEdgeFog.x, g_fogParams.m_colorEdgeFog.y, g_fogParams.m_colorEdgeFog.z, g_fogParams.m_colorEdgeFog.w).xyzx);
        uint4 fxo_ssa_1620_0 = asuint((fxo_precise_1620));
        precise float4 fxo_precise_1628 = (asfloat(uint4(asuint(fxo_ssa_1620_0).x, asuint(fxo_ssa_1620_0).y, asuint(fxo_ssa_1620_0).z, asuint(fxo_ssa_1620_0).x)) * float4(g_fogParams.m_scatterStartEnabled.x, g_fogParams.m_scatterStartEnabled.y, g_fogParams.m_scatterStartEnabled.z, g_fogParams.m_scatterStartEnabled.w).yyyy);
        uint4 fxo_ssa_1628_0 = asuint((fxo_precise_1628));
        uint fxo_expr_49 = asuint(fxo_ssa_1611_0).w;
        precise float4 fxo_precise_1636 = mad((-asfloat(uint4(fxo_expr_49, fxo_expr_49, fxo_expr_49, fxo_expr_49))), float4(g_fogParams.m_scatterStartEnabled.x, g_fogParams.m_scatterStartEnabled.y, g_fogParams.m_scatterStartEnabled.z, g_fogParams.m_scatterStartEnabled.w).yyyy, (1.0f).xxxx);
        uint4 fxo_ssa_1636_0 = asuint((fxo_precise_1636));
        uint4 fxo_tmp_ssa_s162 = asuint((asfloat(((float4(0.0f, 0.0f, 0.0f, 0.0f) != float4(g_localFogForwardEnable.x, g_localFogForwardEnable.y, g_localFogForwardEnable.z, g_localFogForwardEnable.w).xxxx)) ? 0xffffffffu : 0u)));
        precise float4 fxo_precise_1658 = mad(asfloat(uint4(asuint(fxo_ssa_1628_0).x, asuint(fxo_ssa_1628_0).y, asuint(fxo_ssa_1628_0).z, asuint(fxo_ssa_1628_0).x)), float4(g_localFogForwardParams.x, g_localFogForwardParams.y, g_localFogForwardParams.z, g_localFogForwardParams.w).wwww, float4(g_localFogForwardParams.x, g_localFogForwardParams.y, g_localFogForwardParams.z, g_localFogForwardParams.w).xyzx);
        uint4 fxo_ssa_1658_0 = asuint((fxo_precise_1658));
        uint fxo_expr_50 = asuint(fxo_ssa_1636_0).w;
        precise float4 fxo_precise_1669 = (asfloat(uint4(fxo_expr_50, fxo_expr_50, fxo_expr_50, fxo_expr_50)) * float4(g_localFogForwardParams.x, g_localFogForwardParams.y, g_localFogForwardParams.z, g_localFogForwardParams.w).wwww);
        uint4 fxo_ssa_1669_0 = asuint((fxo_precise_1669));
        o6.xyzw = (asuint(asfloat(uint4(fxo_tmp_ssa_s162.w, fxo_tmp_ssa_s162.w, fxo_tmp_ssa_s162.w, fxo_tmp_ssa_s162.w))) != 0u ? asfloat(uint4(asuint(fxo_ssa_1658_0).x, asuint(fxo_ssa_1658_0).y, asuint(fxo_ssa_1658_0).z, asuint(fxo_ssa_1669_0).w)) : asfloat(uint4(asuint(fxo_ssa_1628_0).x, asuint(fxo_ssa_1628_0).y, asuint(fxo_ssa_1628_0).z, asuint(fxo_ssa_1636_0).w))).xyzw;
        r0.xyz = asuint(fxo_tmp_ssa_s37).xyz;
        r0.w = fxo_tmp_ssa_s162.w;
        r1.xyz = asuint(fxo_ssa_1620_0).xyz;
        r2.xyz = asuint(fxo_ssa_1628_0).xyz;
        r2.w = asuint(fxo_ssa_1636_0).w;
        r3.xyz = asuint(fxo_ssa_1658_0).xyz;
        r3.w = asuint(fxo_ssa_1669_0).w;
        r4.xyzw = asuint(fxo_tmp_precise_s86).xyzw;
        r5.xyzw = asuint(fxo_tmp_precise_s85).xyzw;
    }
    else {
        precise float4 fxo_tmp_precise_s208 = (asfloat(r2.yyyy) * v0.xyzx);
        uint4 fxo_tmp_ssa_s209 = asuint((fxo_tmp_precise_s208));
        uint4 fxo_tmp_ssa_s38 = ((uint4)((asuint(asuint(v1.xxxx)) >> (asuint(uint4(8u, 16u, 0u, 0u)) & 31u)) & ((0xffffffffu >> ((32u - min(asuint(uint4(8u, 8u, 0u, 0u)), 32u)) & 31u)) & ((0u).xxxx - uint4(min(asuint(uint4(8u, 8u, 0u, 0u)), 32u) != 0u)))));
        uint4 fxo_tmp_ssa_s39 = asuint((float4(uint4(fxo_tmp_ssa_s38.x, fxo_tmp_ssa_s38.x, fxo_tmp_ssa_s38.y, fxo_tmp_ssa_s38.x))));
        uint4 fxo_tmp_expr_s40 = (asuint(v1.xxxx) & (255u).xxxx);
        uint4 fxo_tmp_ssa_s41 = asuint((float4(uint4(fxo_tmp_expr_s40.w, fxo_tmp_expr_s40.w, fxo_tmp_expr_s40.w, fxo_tmp_expr_s40.w))));
        precise float4 fxo_tmp_precise_s42 = mad(asfloat(uint4(fxo_tmp_ssa_s41.x, fxo_tmp_ssa_s39.y, fxo_tmp_ssa_s39.z, fxo_tmp_ssa_s41.x)), float4(0.007874016f, 0.007874016f, 0.007874016f, 0.0f), float4(-1.0f, -1.0f, -1.0f, 0.0f));
        uint4 fxo_tmp_ssa_s43 = asuint((fxo_tmp_precise_s42));
        precise float4 fxo_tmp_precise_s210 = (asfloat(uint4(asuint(fxo_tmp_ssa_s43).z, asuint(fxo_tmp_ssa_s43).z, asuint(fxo_tmp_ssa_s43).x, asuint(fxo_tmp_ssa_s43).y)) * asfloat(r3.xxyz));
        uint4 fxo_tmp_ssa_s211 = asuint((fxo_tmp_precise_s210));
        precise float4 fxo_tmp_precise_s212 = mad(asfloat(r3.zzxy), asfloat(uint4(asuint(fxo_tmp_ssa_s43).x, asuint(fxo_tmp_ssa_s43).x, asuint(fxo_tmp_ssa_s43).y, asuint(fxo_tmp_ssa_s43).z)), (-asfloat(uint4(asuint(fxo_tmp_ssa_s211).y, asuint(fxo_tmp_ssa_s211).y, asuint(fxo_tmp_ssa_s211).z, asuint(fxo_tmp_ssa_s211).w))));
        uint4 fxo_tmp_ssa_s213 = asuint((fxo_tmp_precise_s212));
        precise float4 fxo_tmp_precise_s214 = mad(asfloat(uint4(r4.x, r4.x, r4.x, r4.x)), asfloat(uint4(asuint(fxo_tmp_ssa_s43).y, asuint(fxo_tmp_ssa_s43).y, asuint(fxo_tmp_ssa_s43).z, asuint(fxo_tmp_ssa_s43).x)), asfloat(uint4(asuint(fxo_tmp_ssa_s213).y, asuint(fxo_tmp_ssa_s213).y, asuint(fxo_tmp_ssa_s213).z, asuint(fxo_tmp_ssa_s213).w)));
        uint4 fxo_tmp_ssa_s215 = asuint((fxo_tmp_precise_s214));
        precise float4 fxo_tmp_precise_s216 = (asfloat(r3.zxyz) * asfloat(uint4(asuint(fxo_tmp_ssa_s215).y, asuint(fxo_tmp_ssa_s215).z, asuint(fxo_tmp_ssa_s215).w, asuint(fxo_tmp_ssa_s215).y)));
        uint4 fxo_tmp_ssa_s217 = asuint((fxo_tmp_precise_s216));
        precise float4 fxo_tmp_precise_s218 = mad(asfloat(r3.yyzx), asfloat(uint4(asuint(fxo_tmp_ssa_s215).z, asuint(fxo_tmp_ssa_s215).z, asuint(fxo_tmp_ssa_s215).w, asuint(fxo_tmp_ssa_s215).y)), (-asfloat(uint4(asuint(fxo_tmp_ssa_s217).x, asuint(fxo_tmp_ssa_s217).x, asuint(fxo_tmp_ssa_s217).y, asuint(fxo_tmp_ssa_s217).z))));
        uint4 fxo_tmp_ssa_s219 = asuint((fxo_tmp_precise_s218));
        precise float4 fxo_tmp_precise_s220 = mad(asfloat(uint4(asuint(fxo_tmp_ssa_s219).y, asuint(fxo_tmp_ssa_s219).z, asuint(fxo_tmp_ssa_s219).w, asuint(fxo_tmp_ssa_s219).y)), float4(2.0f, 2.0f, 2.0f, 0.0f), asfloat(uint4(asuint(fxo_tmp_ssa_s43).x, asuint(fxo_tmp_ssa_s43).y, asuint(fxo_tmp_ssa_s43).z, asuint(fxo_tmp_ssa_s43).x)));
        uint4 fxo_tmp_ssa_s221 = asuint((fxo_tmp_precise_s220));
        precise float4 fxo_tmp_precise_s222 = saturate(((-v5.zzzz) + (1.0f).xxxx));
        uint4 fxo_tmp_ssa_s223 = asuint((fxo_tmp_precise_s222));
        uint4 fxo_tmp_expr_s224 = asuint(fxo_tmp_ssa_s209);
        uint4 fxo_tmp_expr_s225 = uint4(fxo_tmp_expr_s224.x, fxo_tmp_expr_s224.y, fxo_tmp_expr_s224.z, fxo_tmp_expr_s224.x);
        float4 fxo_expr_15 = asfloat(fxo_tmp_expr_s225);
        float4 fxo_expr_16 = dot(fxo_expr_15.xyz, fxo_expr_15.xyz).xxxx;
        uint4 fxo_ssa_1183_0 = asuint((sqrt(asfloat(uint4(asuint(fxo_expr_16).w, asuint(fxo_expr_16).w, asuint(fxo_expr_16).w, asuint(fxo_expr_16).w)))));
        float4 fxo_expr_17 = asfloat(fxo_tmp_expr_s225);
        float4 fxo_expr_18 = dot(fxo_expr_17.xyz, fxo_expr_17.xyz).xxxx;
        uint4 fxo_ssa_1188_0 = asuint((rsqrt(asfloat(uint4(asuint(fxo_expr_18).w, asuint(fxo_expr_18).w, asuint(fxo_expr_18).w, asuint(fxo_expr_18).w)))));
        precise float4 fxo_precise_1193 = (asfloat(uint4(asuint(fxo_tmp_ssa_s209).x, asuint(fxo_tmp_ssa_s209).y, asuint(fxo_tmp_ssa_s209).z, asuint(fxo_tmp_ssa_s209).x)) * asfloat(uint4(fxo_ssa_1188_0.w, fxo_ssa_1188_0.w, fxo_ssa_1188_0.w, fxo_ssa_1188_0.w)));
        uint4 fxo_ssa_1193_0 = asuint((fxo_precise_1193));
        precise float4 fxo_precise_1200 = mad(asfloat(uint4(asuint(fxo_ssa_1193_0).x, asuint(fxo_ssa_1193_0).y, asuint(fxo_ssa_1193_0).z, asuint(fxo_ssa_1193_0).x)), asfloat(uint4(fxo_ssa_1183_0.w, fxo_ssa_1183_0.w, fxo_ssa_1183_0.w, fxo_ssa_1183_0.w)), asfloat(r1.xyzx));
        uint4 fxo_ssa_1200_0 = asuint((fxo_precise_1200));
        precise float4 fxo_tmp_precise_s234 = (float4(g_windParams.p1.x, g_windParams.p1.y, g_windParams.p1.z, g_windParams.p1.w).xxxx * (0.05f).xxxx);
        uint4 fxo_tmp_ssa_s235 = asuint((fxo_tmp_precise_s234));
        precise float4 fxo_tmp_expr_s236 = dot(asfloat(r1.xyzx).xyz, float4(1.0f, 1.0f, 1.0f, 0.0f).xyz).xxxx;
        precise float4 fxo_tmp_precise_s237 = (asfloat(uint4(asuint(fxo_tmp_expr_s236).x, asuint(fxo_tmp_expr_s236).x, asuint(fxo_tmp_expr_s236).x, asuint(fxo_tmp_expr_s236).x)) + v5.yyyy);
        uint4 fxo_tmp_ssa_s238 = asuint((fxo_tmp_precise_s237));
        uint fxo_tmp_expr_s239 = asuint(fxo_tmp_ssa_s238).y;
        uint4 fxo_ssa_1234_0 = asuint((dot(asfloat(uint4(asuint(fxo_ssa_1200_0).x, asuint(fxo_ssa_1200_0).y, asuint(fxo_ssa_1200_0).z, asuint(fxo_ssa_1200_0).x)).xyz, asfloat(uint4(fxo_tmp_expr_s239, fxo_tmp_expr_s239, fxo_tmp_expr_s239, fxo_tmp_expr_s239)).xyz).xxxx));
        precise float4 fxo_precise_1241 = (asfloat(uint4(fxo_ssa_1234_0.x, fxo_ssa_1234_0.x, asuint(fxo_tmp_ssa_s238).y, asuint(fxo_tmp_ssa_s238).y)) + float4(g_particleSpeedFactor, g_particleTime, g_particleDeltaTime, asfloat(g_physicsSimulationCount)).yyyy);
        precise float4 fxo_precise_1249 = (fxo_precise_1241 * float4(1.975f, 0.793f, 0.375f, 0.193f));
        uint4 fxo_ssa_1259_0 = asuint((frac(fxo_precise_1249)));
        precise float4 fxo_precise_1264 = mad(asfloat(fxo_ssa_1259_0), float4(2.0f, 2.0f, 2.0f, 2.0f), float4(-1.0f, -1.0f, -1.0f, -1.0f));
        uint fxo_tmp_expr_s245 = asuint(fxo_tmp_ssa_s235).w;
        precise float4 fxo_precise_1279 = mad(fxo_precise_1264, asfloat(uint4(fxo_tmp_expr_s245, fxo_tmp_expr_s245, fxo_tmp_expr_s245, fxo_tmp_expr_s245)), float4(0.5f, 0.5f, 0.5f, 0.5f));
        uint4 fxo_ssa_1291_0 = asuint((frac(fxo_precise_1279)));
        precise float4 fxo_precise_1296 = mad(asfloat(fxo_ssa_1291_0), float4(2.0f, 2.0f, 2.0f, 2.0f), float4(-1.0f, -1.0f, -1.0f, -1.0f));
        precise float4 fxo_precise_1311 = (abs(fxo_precise_1296) * abs(fxo_precise_1296));
        precise float4 fxo_precise_1320 = mad((-abs(fxo_precise_1296)), float4(2.0f, 2.0f, 2.0f, 2.0f), float4(3.0f, 3.0f, 3.0f, 3.0f));
        precise float4 fxo_precise_1336 = (fxo_precise_1320 * fxo_precise_1311);
        precise float4 fxo_precise_1343 = (fxo_precise_1336.ywyy + fxo_precise_1336.xzxx);
        uint4 fxo_ssa_1343_0 = asuint((fxo_precise_1343));
        precise float4 fxo_tmp_precise_s254 = (v5.xxxx * float4(g_vertexAnimationParams.x, g_vertexAnimationParams.y, g_vertexAnimationParams.z, g_vertexAnimationParams.w).yyyy);
        uint4 fxo_tmp_ssa_s255 = asuint((fxo_tmp_precise_s254));
        uint fxo_tmp_expr_s256 = asuint(fxo_tmp_ssa_s255).z;
        precise float4 fxo_tmp_precise_s257 = (asfloat(uint4(asuint(fxo_tmp_ssa_s221).x, asuint(fxo_tmp_ssa_s221).x, asuint(fxo_tmp_ssa_s221).y, asuint(fxo_tmp_ssa_s221).z)) * asfloat(uint4(fxo_tmp_expr_s256, fxo_tmp_expr_s256, fxo_tmp_expr_s256, fxo_tmp_expr_s256)));
        uint4 fxo_tmp_ssa_s258 = asuint((fxo_tmp_precise_s257));
        uint fxo_expr_23 = asuint(fxo_ssa_1343_0).x;
        precise float4 fxo_precise_1365 = mad(asfloat(uint4(fxo_expr_23, fxo_expr_23, fxo_expr_23, fxo_expr_23)), asfloat(uint4(asuint(fxo_tmp_ssa_s258).y, asuint(fxo_tmp_ssa_s258).z, asuint(fxo_tmp_ssa_s258).w, asuint(fxo_tmp_ssa_s258).y)), asfloat(uint4(asuint(fxo_ssa_1200_0).x, asuint(fxo_ssa_1200_0).y, asuint(fxo_ssa_1200_0).z, asuint(fxo_ssa_1200_0).x)));
        uint4 fxo_ssa_1365_0 = asuint((fxo_precise_1365));
        uint fxo_tmp_expr_s262 = asuint(fxo_tmp_ssa_s223).w;
        uint fxo_expr_25 = asuint(fxo_ssa_1343_0).y;
        precise float4 fxo_precise_1374 = (asfloat(uint4(fxo_tmp_expr_s262, fxo_tmp_expr_s262, fxo_tmp_expr_s262, fxo_tmp_expr_s262)) * asfloat(uint4(fxo_expr_25, fxo_expr_25, fxo_expr_25, fxo_expr_25)));
        uint4 fxo_ssa_1374_0 = asuint((fxo_precise_1374));
        uint fxo_expr_26 = asuint(fxo_ssa_1374_0).y;
        precise float4 fxo_precise_1381 = (asfloat(uint4(fxo_expr_26, fxo_expr_26, fxo_expr_26, fxo_expr_26)) * float4(g_windParams.p0.x, g_windParams.p0.y, g_windParams.p0.z, g_windParams.p0.w).xxyx);
        uint4 fxo_ssa_1381_0 = asuint((fxo_precise_1381));
        precise float4 fxo_precise_1389 = mad(asfloat(uint4(asuint(fxo_ssa_1381_0).x, asuint(fxo_ssa_1374_0).y, asuint(fxo_ssa_1381_0).z, asuint(fxo_ssa_1381_0).x)), float4(g_vertexAnimationParams.x, g_vertexAnimationParams.y, g_vertexAnimationParams.z, g_vertexAnimationParams.w).xxxx, asfloat(uint4(asuint(fxo_ssa_1365_0).x, asuint(fxo_ssa_1365_0).y, asuint(fxo_ssa_1365_0).z, asuint(fxo_ssa_1365_0).x)));
        uint4 fxo_ssa_1389_0 = asuint((fxo_precise_1389));
        uint fxo_expr_27 = asuint(fxo_ssa_1389_0).y;
        precise float4 fxo_precise_1399 = (asfloat(uint4(fxo_expr_27, fxo_expr_27, fxo_expr_27, fxo_expr_27)) * float4(g_jitteredViewProjMat[1][0], g_jitteredViewProjMat[1][1], g_jitteredViewProjMat[1][2], g_jitteredViewProjMat[1][3]));
        uint fxo_expr_28 = asuint(fxo_ssa_1389_0).x;
        precise float4 fxo_precise_1407 = mad(asfloat(uint4(fxo_expr_28, fxo_expr_28, fxo_expr_28, fxo_expr_28)), float4(g_jitteredViewProjMat[0][0], g_jitteredViewProjMat[0][1], g_jitteredViewProjMat[0][2], g_jitteredViewProjMat[0][3]), fxo_precise_1399);
        uint fxo_expr_29 = asuint(fxo_ssa_1389_0).z;
        precise float4 fxo_precise_1417 = mad(asfloat(uint4(fxo_expr_29, fxo_expr_29, fxo_expr_29, fxo_expr_29)), float4(g_jitteredViewProjMat[2][0], g_jitteredViewProjMat[2][1], g_jitteredViewProjMat[2][2], g_jitteredViewProjMat[2][3]), fxo_precise_1407);
        precise float4 fxo_precise_1427 = (fxo_precise_1417 + float4(g_jitteredViewProjMat[3][0], g_jitteredViewProjMat[3][1], g_jitteredViewProjMat[3][2], g_jitteredViewProjMat[3][3]));
        o0.xyzw = (fxo_precise_1427).xyzw;
        uint4 fxo_tmp_ssa_s62 = ((uint4)((asuint(asuint(v3.xxxx)) >> (asuint(uint4(8u, 16u, 0u, 0u)) & 31u)) & ((0xffffffffu >> ((32u - min(asuint(uint4(8u, 8u, 0u, 0u)), 32u)) & 31u)) & ((0u).xxxx - uint4(min(asuint(uint4(8u, 8u, 0u, 0u)), 32u) != 0u)))));
        uint4 fxo_tmp_ssa_s63 = asuint((float4(uint4(fxo_tmp_ssa_s62.x, fxo_tmp_ssa_s62.x, fxo_tmp_ssa_s62.y, fxo_tmp_ssa_s62.x))));
        uint4 fxo_tmp_expr_s64 = (asuint(v3.xxxx) & (255u).xxxx);
        uint4 fxo_tmp_ssa_s65 = asuint((float4(uint4(fxo_tmp_expr_s64.w, fxo_tmp_expr_s64.w, fxo_tmp_expr_s64.w, fxo_tmp_expr_s64.w))));
        precise float4 fxo_tmp_precise_s66 = mad(asfloat(uint4(fxo_tmp_ssa_s65.x, fxo_tmp_ssa_s63.y, fxo_tmp_ssa_s63.z, fxo_tmp_ssa_s65.x)), float4(0.007874016f, 0.007874016f, 0.007874016f, 0.0f), float4(-1.0f, -1.0f, -1.0f, 0.0f));
        uint4 fxo_tmp_ssa_s67 = asuint((fxo_tmp_precise_s66));
        precise float4 fxo_tmp_precise_s278 = (asfloat(uint4(asuint(fxo_tmp_ssa_s67).z, asuint(fxo_tmp_ssa_s67).z, asuint(fxo_tmp_ssa_s67).x, asuint(fxo_tmp_ssa_s67).y)) * asfloat(uint4(r3.x, r3.x, r3.y, r3.z)));
        uint4 fxo_tmp_ssa_s279 = asuint((fxo_tmp_precise_s278));
        precise float4 fxo_tmp_precise_s280 = mad(asfloat(uint4(r3.z, r3.z, r3.x, r3.y)), asfloat(uint4(asuint(fxo_tmp_ssa_s67).x, asuint(fxo_tmp_ssa_s67).x, asuint(fxo_tmp_ssa_s67).y, asuint(fxo_tmp_ssa_s67).z)), (-asfloat(uint4(asuint(fxo_tmp_ssa_s279).y, asuint(fxo_tmp_ssa_s279).y, asuint(fxo_tmp_ssa_s279).z, asuint(fxo_tmp_ssa_s279).w))));
        uint4 fxo_tmp_ssa_s281 = asuint((fxo_tmp_precise_s280));
        precise float4 fxo_tmp_precise_s282 = mad(asfloat(uint4(r4.x, r4.x, r4.x, r4.x)), asfloat(uint4(asuint(fxo_tmp_ssa_s67).y, asuint(fxo_tmp_ssa_s67).y, asuint(fxo_tmp_ssa_s67).z, asuint(fxo_tmp_ssa_s67).x)), asfloat(uint4(asuint(fxo_tmp_ssa_s281).y, asuint(fxo_tmp_ssa_s281).y, asuint(fxo_tmp_ssa_s281).z, asuint(fxo_tmp_ssa_s281).w)));
        uint4 fxo_tmp_ssa_s283 = asuint((fxo_tmp_precise_s282));
        precise float4 fxo_tmp_precise_s284 = (asfloat(uint4(r3.z, r3.x, r3.y, r3.z)) * asfloat(uint4(asuint(fxo_tmp_ssa_s283).y, asuint(fxo_tmp_ssa_s283).z, asuint(fxo_tmp_ssa_s283).w, asuint(fxo_tmp_ssa_s283).y)));
        uint4 fxo_tmp_ssa_s285 = asuint((fxo_tmp_precise_s284));
        precise float4 fxo_tmp_precise_s286 = mad(asfloat(uint4(r3.y, r3.y, r3.z, r3.x)), asfloat(uint4(asuint(fxo_tmp_ssa_s283).z, asuint(fxo_tmp_ssa_s283).z, asuint(fxo_tmp_ssa_s283).w, asuint(fxo_tmp_ssa_s283).y)), (-asfloat(uint4(asuint(fxo_tmp_ssa_s285).x, asuint(fxo_tmp_ssa_s285).x, asuint(fxo_tmp_ssa_s285).y, asuint(fxo_tmp_ssa_s285).z))));
        uint4 fxo_tmp_ssa_s287 = asuint((fxo_tmp_precise_s286));
        precise float4 fxo_tmp_precise_s288 = mad(asfloat(uint4(asuint(fxo_tmp_ssa_s287).y, asuint(fxo_tmp_ssa_s287).z, asuint(fxo_tmp_ssa_s287).w, asuint(fxo_tmp_ssa_s287).y)), float4(2.0f, 2.0f, 2.0f, 0.0f), asfloat(uint4(asuint(fxo_tmp_ssa_s67).x, asuint(fxo_tmp_ssa_s67).y, asuint(fxo_tmp_ssa_s67).z, asuint(fxo_tmp_ssa_s67).x)));
        o3.xyz = (fxo_tmp_precise_s288).xyz;
        uint4 fxo_tmp_ssa_s79 = ((uint4)((asuint(asuint(v2.xxxx)) >> (asuint(uint4(8u, 16u, 0u, 0u)) & 31u)) & ((0xffffffffu >> ((32u - min(asuint(uint4(8u, 8u, 0u, 0u)), 32u)) & 31u)) & ((0u).xxxx - uint4(min(asuint(uint4(8u, 8u, 0u, 0u)), 32u) != 0u)))));
        uint4 fxo_tmp_ssa_s80 = asuint((float4(uint4(fxo_tmp_ssa_s79.x, fxo_tmp_ssa_s79.x, fxo_tmp_ssa_s79.y, fxo_tmp_ssa_s79.x))));
        uint4 fxo_tmp_expr_s81 = (asuint(v2.xxxx) & (255u).xxxx);
        uint4 fxo_tmp_ssa_s82 = asuint((float4(uint4(fxo_tmp_expr_s81.w, fxo_tmp_expr_s81.w, fxo_tmp_expr_s81.w, fxo_tmp_expr_s81.w))));
        precise float4 fxo_tmp_precise_s83 = mad(asfloat(uint4(fxo_tmp_ssa_s82.x, fxo_tmp_ssa_s80.y, fxo_tmp_ssa_s80.z, fxo_tmp_ssa_s82.w)), float4(0.007874016f, 0.007874016f, 0.007874016f, 0.007874016f), float4(-1.0f, -1.0f, -1.0f, -1.0f));
        precise float4 fxo_tmp_precise_s289 = (asfloat(uint4(r3.z, r3.x, r3.y, r3.z)) * fxo_tmp_precise_s83.yzwy);
        precise float4 fxo_tmp_precise_s290 = mad(asfloat(uint4(r3.y, r3.z, r3.x, r3.y)), fxo_tmp_precise_s83.zwyz, (-fxo_tmp_precise_s289));
        precise float4 fxo_tmp_precise_s291 = mad(asfloat(uint4(r4.x, r4.x, r4.x, r4.x)), fxo_tmp_precise_s83, fxo_tmp_precise_s290);
        precise float4 fxo_tmp_precise_s292 = (asfloat(uint4(r3.x, r3.y, r3.x, r3.x)) * fxo_tmp_precise_s291.zwzz);
        uint4 fxo_tmp_ssa_s293 = asuint((fxo_tmp_precise_s292));
        precise float4 fxo_tmp_precise_s294 = mad(asfloat(uint4(r3.z, r3.x, r3.z, r3.z)), fxo_tmp_precise_s291.xyxx, (-asfloat(uint4(asuint(fxo_tmp_ssa_s293).x, asuint(fxo_tmp_ssa_s293).y, asuint(fxo_tmp_ssa_s293).x, asuint(fxo_tmp_ssa_s293).x))));
        uint4 fxo_tmp_ssa_s295 = asuint((fxo_tmp_precise_s294));
        precise float4 fxo_tmp_precise_s296 = mad(asfloat(uint4(asuint(fxo_tmp_ssa_s295).x, asuint(fxo_tmp_ssa_s295).x, asuint(fxo_tmp_ssa_s295).y, asuint(fxo_tmp_ssa_s295).x)), float4(0.0f, 2.0f, 2.0f, 0.0f), fxo_tmp_precise_s83.yyzy);
        o4.yz = (fxo_tmp_precise_s296).yz;
        uint4 fxo_tmp_ssa_s92 = asuint((asfloat(((float4(0.0f, 0.0f, 0.0f, 0.0f) != float4(g_fogParams.m_colorEdgeFog.x, g_fogParams.m_colorEdgeFog.y, g_fogParams.m_colorEdgeFog.z, g_fogParams.m_colorEdgeFog.w).wwww)) ? 0xffffffffu : 0u)));
        precise float4 fxo_precise_1650 = (asfloat(uint4(asuint(fxo_ssa_1389_0).x, asuint(fxo_ssa_1389_0).z, asuint(fxo_ssa_1389_0).x, asuint(fxo_ssa_1389_0).z)) + (-float4(g_fogParams.m_innerBB.x, g_fogParams.m_innerBB.y, g_fogParams.m_innerBB.z, g_fogParams.m_innerBB.w)));
        precise float4 fxo_precise_1659 = saturate((fxo_precise_1650 * float4(g_fogParams.m_outerBB.x, g_fogParams.m_outerBB.y, g_fogParams.m_outerBB.z, g_fogParams.m_outerBB.w)));
        uint4 fxo_ssa_1667_0 = asuint((max(fxo_precise_1659.ywyy, fxo_precise_1659.xzxx)));
        uint4 fxo_ssa_1674_0 = asuint((max(asfloat(uint4(fxo_ssa_1667_0.y, fxo_ssa_1667_0.y, fxo_ssa_1667_0.y, fxo_ssa_1667_0.y)), asfloat(uint4(fxo_ssa_1667_0.x, fxo_ssa_1667_0.x, fxo_ssa_1667_0.x, fxo_ssa_1667_0.x)))));
        uint fxo_expr_32 = asuint(fxo_ssa_1389_0).y;
        precise float4 fxo_precise_1681 = mad((-asfloat(uint4(fxo_expr_32, fxo_expr_32, fxo_expr_32, fxo_expr_32))), (0.001f).xxxx, float4(g_fogParams.m_scatterStartEnabled.x, g_fogParams.m_scatterStartEnabled.y, g_fogParams.m_scatterStartEnabled.z, g_fogParams.m_scatterStartEnabled.w).zzzz);
        uint4 fxo_ssa_1681_0 = asuint((fxo_precise_1681));
        uint fxo_expr_33 = asuint(fxo_ssa_1681_0).y;
        precise float4 fxo_precise_1692 = saturate((asfloat(uint4(fxo_expr_33, fxo_expr_33, fxo_expr_33, fxo_expr_33)) * float4(g_fogParams.m_scatterStartEnabled.x, g_fogParams.m_scatterStartEnabled.y, g_fogParams.m_scatterStartEnabled.z, g_fogParams.m_scatterStartEnabled.w).wwww));
        uint4 fxo_ssa_1692_0 = asuint((fxo_precise_1692));
        uint fxo_expr_34 = asuint(fxo_ssa_1692_0).y;
        precise float4 fxo_precise_1700 = (asfloat(uint4(fxo_expr_34, fxo_expr_34, fxo_expr_34, fxo_expr_34)) * asfloat(uint4(fxo_ssa_1674_0.x, fxo_ssa_1674_0.x, fxo_ssa_1674_0.x, fxo_ssa_1674_0.x)));
        uint4 fxo_ssa_1700_0 = asuint((fxo_precise_1700));
        uint fxo_expr_35 = asuint(fxo_ssa_1700_0).x;
        precise float4 fxo_precise_1714 = (asfloat(uint4(asuint(fxo_ssa_1389_0).x, asuint(fxo_ssa_1389_0).y, asuint(fxo_ssa_1389_0).z, asuint(fxo_ssa_1389_0).x)) + (-float4(g_cameraPos.x, g_cameraPos.y, g_cameraPos.z, g_cameraPos.w).xyzx));
        uint4 fxo_ssa_1714_0 = asuint((fxo_precise_1714));
        uint4 fxo_expr_36 = asuint(fxo_ssa_1714_0);
        uint4 fxo_expr_37 = uint4(fxo_expr_36.x, fxo_expr_36.y, fxo_expr_36.z, fxo_expr_36.x);
        float4 fxo_expr_38 = asfloat(fxo_expr_37);
        float4 fxo_expr_39 = dot(fxo_expr_38.xyz, fxo_expr_38.xyz).xxxx;
        uint4 fxo_ssa_1730_0 = asuint((rsqrt(asfloat(uint4(asuint(fxo_expr_39).x, asuint(fxo_expr_39).x, asuint(fxo_expr_39).x, asuint(fxo_expr_39).x)))));
        uint fxo_expr_40 = asuint(fxo_ssa_1714_0).y;
        uint4 fxo_expr_41 = uint4(fxo_expr_40, fxo_expr_40, fxo_expr_40, fxo_expr_40);
        float4 fxo_expr_42 = abs(asfloat(fxo_expr_41));
        bool4 fxo_expr_43 = ((0.001f).xxxx < fxo_expr_42);
        float4 fxo_expr_44 = asfloat((fxo_expr_43) ? 0xffffffffu : 0u);
        uint fxo_expr_45 = asuint(fxo_ssa_1714_0).y;
        uint4 fxo_ssa_1743_0 = asuint((asuint(asfloat(uint4(asuint(fxo_expr_44).w, asuint(fxo_expr_44).w, asuint(fxo_expr_44).w, asuint(fxo_expr_44).w))) != 0u ? asfloat(uint4(fxo_expr_45, fxo_expr_45, fxo_expr_45, fxo_expr_45)) : (0.001f).xxxx));
        precise float4 fxo_precise_1752 = (asfloat(uint4(fxo_ssa_1743_0.y, fxo_ssa_1743_0.y, fxo_ssa_1743_0.y, fxo_ssa_1743_0.y)) * float4(g_fogParams.m_densityHeightFalloffDistance.x, g_fogParams.m_densityHeightFalloffDistance.y, g_fogParams.m_densityHeightFalloffDistance.z, g_fogParams.m_densityHeightFalloffDistance.w).yyyy);
        uint4 fxo_ssa_1752_0 = asuint((fxo_precise_1752));
        uint fxo_expr_46 = asuint(fxo_ssa_1752_0).y;
        uint4 fxo_ssa_1760_0 = asuint((exp2((-asfloat(uint4(fxo_expr_46, fxo_expr_46, fxo_expr_46, fxo_expr_46))))));
        precise float4 fxo_precise_1766 = ((-asfloat(uint4(fxo_ssa_1760_0.w, fxo_ssa_1760_0.w, fxo_ssa_1760_0.w, fxo_ssa_1760_0.w))) + (1.0f).xxxx);
        uint4 fxo_ssa_1766_0 = asuint((fxo_precise_1766));
        uint fxo_expr_47 = asuint(fxo_ssa_1766_0).w;
        precise float4 fxo_precise_1774 = (asfloat(uint4(fxo_expr_47, fxo_expr_47, fxo_expr_47, fxo_expr_47)) * float4(g_fogParamsView.x, g_fogParamsView.y, g_fogParamsView.z, g_fogParamsView.w).xxxx);
        uint4 fxo_ssa_1774_0 = asuint((fxo_precise_1774));
        uint fxo_expr_48 = asuint(fxo_ssa_1774_0).w;
        uint fxo_expr_49 = asuint(fxo_ssa_1752_0).y;
        precise float4 fxo_precise_1782 = (asfloat(uint4(fxo_expr_48, fxo_expr_48, fxo_expr_48, fxo_expr_48)) / asfloat(uint4(fxo_expr_49, fxo_expr_49, fxo_expr_49, fxo_expr_49)));
        uint4 fxo_ssa_1782_0 = asuint((fxo_precise_1782));
        precise float4 fxo_expr_50 = asfloat(fxo_expr_37);
        precise float4 fxo_expr_51 = dot(fxo_expr_50.xyz, fxo_expr_50.xyz).xxxx;
        precise float4 fxo_precise_1789 = mad(asfloat(uint4(asuint(fxo_expr_51).x, asuint(fxo_expr_51).x, asuint(fxo_expr_51).x, asuint(fxo_expr_51).x)), asfloat(uint4(fxo_ssa_1730_0.z, fxo_ssa_1730_0.z, fxo_ssa_1730_0.z, fxo_ssa_1730_0.z)), (-float4(g_fogParams.m_densityHeightFalloffDistance.x, g_fogParams.m_densityHeightFalloffDistance.y, g_fogParams.m_densityHeightFalloffDistance.z, g_fogParams.m_densityHeightFalloffDistance.w).zzzz));
        uint4 fxo_ssa_1789_0 = asuint((fxo_precise_1789));
        uint fxo_expr_52 = asuint(fxo_ssa_1789_0).x;
        uint4 fxo_ssa_1800_0 = asuint((max(asfloat(uint4(fxo_expr_52, fxo_expr_52, fxo_expr_52, fxo_expr_52)), (0.0f).xxxx)));
        uint fxo_expr_53 = asuint(fxo_ssa_1782_0).y;
        precise float4 fxo_precise_1807 = (asfloat(uint4(fxo_ssa_1800_0.x, fxo_ssa_1800_0.x, fxo_ssa_1800_0.x, fxo_ssa_1800_0.x)) * asfloat(uint4(fxo_expr_53, fxo_expr_53, fxo_expr_53, fxo_expr_53)));
        uint4 fxo_ssa_1807_0 = asuint((fxo_precise_1807));
        uint fxo_expr_54 = asuint(fxo_ssa_1807_0).x;
        uint4 fxo_ssa_1814_0 = asuint((exp2((-asfloat(uint4(fxo_expr_54, fxo_expr_54, fxo_expr_54, fxo_expr_54))))));
        uint4 fxo_ssa_1820_0 = asuint((min(asfloat(uint4(fxo_ssa_1814_0.x, fxo_ssa_1814_0.x, fxo_ssa_1814_0.x, fxo_ssa_1814_0.x)), (1.0f).xxxx)));
        precise float4 fxo_precise_1827 = ((-asfloat(uint4(fxo_ssa_1820_0.x, fxo_ssa_1820_0.x, fxo_ssa_1820_0.x, fxo_ssa_1820_0.x))) + (1.0f).xxxx);
        uint4 fxo_ssa_1827_0 = asuint((fxo_precise_1827));
        uint fxo_expr_55 = asuint(fxo_ssa_1827_0).x;
        precise float4 fxo_precise_1835 = ((-asfloat(uint4(fxo_expr_55, fxo_expr_55, fxo_expr_55, fxo_expr_55))) + (1.0f).xxxx);
        uint4 fxo_ssa_1835_0 = asuint((fxo_precise_1835));
        uint fxo_tmp_expr_s148 = fxo_tmp_ssa_s92.w;
        uint4 fxo_tmp_expr_s149 = uint4(fxo_tmp_expr_s148, fxo_tmp_expr_s148, fxo_tmp_expr_s148, fxo_tmp_expr_s148);
        uint4 fxo_expr_58 = uint4(fxo_expr_35, fxo_expr_35, fxo_expr_35, fxo_expr_35);
        uint4 fxo_expr_59 = (fxo_tmp_expr_s149 & fxo_expr_58);
        uint fxo_expr_60 = asuint(fxo_ssa_1835_0).y;
        uint fxo_expr_61 = asuint(fxo_ssa_1827_0).x;
        precise float4 fxo_precise_1843 = mad(asfloat(uint4(fxo_expr_59.w, fxo_expr_59.w, fxo_expr_59.w, fxo_expr_59.w)), asfloat(uint4(fxo_expr_60, fxo_expr_60, fxo_expr_60, fxo_expr_60)), asfloat(uint4(fxo_expr_61, fxo_expr_61, fxo_expr_61, fxo_expr_61)));
        uint4 fxo_ssa_1843_0 = asuint((fxo_precise_1843));
        uint fxo_expr_62 = asuint(fxo_ssa_1843_0).w;
        precise float4 fxo_precise_1852 = (asfloat(uint4(fxo_expr_62, fxo_expr_62, fxo_expr_62, fxo_expr_62)) * float4(g_fogParams.m_colorEdgeFog.x, g_fogParams.m_colorEdgeFog.y, g_fogParams.m_colorEdgeFog.z, g_fogParams.m_colorEdgeFog.w).xyzx);
        uint4 fxo_ssa_1852_0 = asuint((fxo_precise_1852));
        precise float4 fxo_precise_1860 = (asfloat(uint4(asuint(fxo_ssa_1852_0).x, asuint(fxo_ssa_1852_0).y, asuint(fxo_ssa_1852_0).z, asuint(fxo_ssa_1852_0).x)) * float4(g_fogParams.m_scatterStartEnabled.x, g_fogParams.m_scatterStartEnabled.y, g_fogParams.m_scatterStartEnabled.z, g_fogParams.m_scatterStartEnabled.w).yyyy);
        uint4 fxo_ssa_1860_0 = asuint((fxo_precise_1860));
        uint fxo_expr_63 = asuint(fxo_ssa_1843_0).w;
        precise float4 fxo_precise_1868 = mad((-asfloat(uint4(fxo_expr_63, fxo_expr_63, fxo_expr_63, fxo_expr_63))), float4(g_fogParams.m_scatterStartEnabled.x, g_fogParams.m_scatterStartEnabled.y, g_fogParams.m_scatterStartEnabled.z, g_fogParams.m_scatterStartEnabled.w).yyyy, (1.0f).xxxx);
        uint4 fxo_ssa_1868_0 = asuint((fxo_precise_1868));
        uint4 fxo_tmp_ssa_s162 = asuint((asfloat(((float4(0.0f, 0.0f, 0.0f, 0.0f) != float4(g_localFogForwardEnable.x, g_localFogForwardEnable.y, g_localFogForwardEnable.z, g_localFogForwardEnable.w).xxxx)) ? 0xffffffffu : 0u)));
        precise float4 fxo_precise_1890 = mad(asfloat(uint4(asuint(fxo_ssa_1860_0).x, asuint(fxo_ssa_1860_0).y, asuint(fxo_ssa_1860_0).z, asuint(fxo_ssa_1860_0).x)), float4(g_localFogForwardParams.x, g_localFogForwardParams.y, g_localFogForwardParams.z, g_localFogForwardParams.w).wwww, float4(g_localFogForwardParams.x, g_localFogForwardParams.y, g_localFogForwardParams.z, g_localFogForwardParams.w).xyzx);
        uint4 fxo_ssa_1890_0 = asuint((fxo_precise_1890));
        uint fxo_expr_64 = asuint(fxo_ssa_1868_0).w;
        precise float4 fxo_precise_1901 = (asfloat(uint4(fxo_expr_64, fxo_expr_64, fxo_expr_64, fxo_expr_64)) * float4(g_localFogForwardParams.x, g_localFogForwardParams.y, g_localFogForwardParams.z, g_localFogForwardParams.w).wwww);
        uint4 fxo_ssa_1901_0 = asuint((fxo_precise_1901));
        o6.xyzw = (asuint(asfloat(uint4(fxo_tmp_ssa_s162.w, fxo_tmp_ssa_s162.w, fxo_tmp_ssa_s162.w, fxo_tmp_ssa_s162.w))) != 0u ? asfloat(uint4(asuint(fxo_ssa_1890_0).x, asuint(fxo_ssa_1890_0).y, asuint(fxo_ssa_1890_0).z, asuint(fxo_ssa_1901_0).w)) : asfloat(uint4(asuint(fxo_ssa_1860_0).x, asuint(fxo_ssa_1860_0).y, asuint(fxo_ssa_1860_0).z, asuint(fxo_ssa_1868_0).w))).xyzw;
        r0.xyz = asuint(fxo_ssa_1389_0).xyz;
        r0.w = fxo_tmp_ssa_s162.w;
        r1.xyz = asuint(fxo_ssa_1852_0).xyz;
        r2.xyz = asuint(fxo_tmp_ssa_s221).xyz;
        r2.w = asuint(fxo_ssa_1774_0).w;
        r3.xyz = asuint(fxo_ssa_1860_0).xyz;
        r3.w = asuint(fxo_ssa_1868_0).w;
        r4.xyz = asuint(fxo_ssa_1890_0).xyz;
        r4.w = asuint(fxo_ssa_1901_0).w;
        r5.xyzw = asuint(fxo_tmp_precise_s83).xyzw;
        r6.xyzw = asuint(fxo_tmp_precise_s290).xyzw;
    }
    if (VertexColorMode == 0 || VertexColorMode == 2 || VertexColorMode == 3) {
    }
    else {
        o2.xyz = (asfloat(r2.xyzx)).xyz;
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

PS_OUTPUT_1 fxo_entry5(VS_OUTPUT_1 input, uniform bool AlphaTestEnable, uniform bool ApplyFog)
{
    PS_OUTPUT_1 output;
    float4 normalMapSample = tex2D(normalSmlSampler, input.texcoord0);
    float4 metallicGlossMapSample = tex2D(metallicGlossSmlSampler, input.texcoord0);
    float4 diffuseMapSample = tex2D(albedoSmlSampler, input.texcoord0);
    float3 value = g_enableAO ? metallicGlossMapSample.xyz : float3(1.0, metallicGlossMapSample.xy);
    float sum = (g_useNormalPackDXT1 ? normalMapSample.x : normalMapSample.w) * 2.0 - 1.0;
    float sum1 = normalMapSample.y * 2.0 - 1.0;
    float3 sum2 = sqrt(1.0 - min(dot(float2(sum, sum1), float2(sum, sum1)), 1.0)) * input.texcoord1
        + (sum * input.texcoord2 + sum1 * input.texcoord3);
    float value1 = rsqrt(dot(sum2, sum2));
    float3 direction = normalize(sum2);
    float value4;
    if (g_asmParams.x != 0.0)
    {
        float3 transformed = mul(float4(input.texcoord4, 1.0), g_asmDistantIndexTexMat).xyz;
        float4 asmDistantIndexTextureSample = tex2Dlod(g_asmDistantIndexSampler, float4(transformed.xy, 0.0, 0.0));
        bool condition = asmDistantIndexTextureSample.w != 0.0;
        float3 transformed1 = mul(float4(input.texcoord4, 1.0), g_asmIndexTexMat).xyz;
        float4 asmIndexTextureSample = tex2Dlod(g_asmIndexSampler, float4(transformed1.xy, 0.0, 0.0));
        bool condition1 = asmIndexTextureSample.w != 0.0;
        float4 value2 = condition1 ? asmIndexTextureSample : asmDistantIndexTextureSample;
        float3 value3 = condition1 ? transformed1 : transformed;
        float2 sum3 = floor(abs(value2.w)) * g_asmParams.xy * value3.xy + value2.xy;
        float sum4 = value2.z + value3.z;
        float sum5 = g_asmDepthAtlasTexture.SampleCmpLevelZero(SS_ASMDEPTHATLASSAMPLERLINEAR_shared, sum3, sum4,
            int2(-1, 1)) + g_asmDepthAtlasTexture.SampleCmpLevelZero(SS_ASMDEPTHATLASSAMPLERLINEAR_shared, sum3, sum4);
        float asmDepthAtlasTextureSample = g_asmDepthAtlasTexture.SampleCmpLevelZero(SS_ASMDEPTHATLASSAMPLERLINEAR_shared, sum3, sum4, int2(1, -1));
        float asmDepthAtlasTextureSample1 = g_asmDepthAtlasTexture.SampleCmpLevelZero(SS_ASMDEPTHATLASSAMPLERLINEAR_shared, sum3, sum4, int2(-1, -1));
        value4 = condition ? (g_asmDepthAtlasTexture.SampleCmpLevelZero(SS_ASMDEPTHATLASSAMPLERLINEAR_shared, sum3,
            sum4, int2(1, 1)) + (asmDepthAtlasTextureSample1 + (asmDepthAtlasTextureSample + sum5))) * 0.2 : 1.0;
    }
    else
    {
        value4 = 1.0;
    }
    float3 diffuseMapXyz;
    if (g_useGradient)
    {
        diffuseMapXyz = diffuseMapSample.xyz
            * g_particleGradients.SampleLevel(SS_FILTER_AUTO_ADDRESS_CLAMP_shared,
            float3(input.texcoord3.x, 0.5, g_colorOverLifetime), 0.0).xyz;
    }
    else
    {
        diffuseMapXyz = diffuseMapSample.xyz;
    }
    float power = pow(value.z, g_gammaCorrection.x);
    float3 product = g_HDRParams.y * g_sunLight.m_color.xyz;
    float3 direction1 = normalize(g_cameraPos.xyz - input.texcoord4);
    float3 direction2 = normalize(direction1 - g_sunLight.m_dir);
    float dotProduct = dot(-direction1, direction);
    float3 sum6 = direction * -(dotProduct * 2.0) - direction1;
    float dotProduct1 = dot(direction1, direction);
    float factor = saturate(dot(direction, -g_sunLight.m_dir));
    float factor1 = saturate(dot(direction, direction2));
    float dotProduct2 = dot(-g_sunLight.m_dir, direction2);
    float sum7 = 1.0 - value.y * value.y;
    float value5 = min(power * power * 3.2, 1.0);
    float3 sum8 = value5 * (diffuseMapXyz / (diffuseMapXyz.x + 0.004) - 1.0) + 1.0;
    float4 envBRDFLutSample = tex2Dlod(g_EnvBRDFLutSampler, float4(float2(sum7, abs(dotProduct1)), 0.0, 0.0));
    float blended = lerp(envBRDFLutSample.y, envBRDFLutSample.x, power);
    float dotProduct3 = dot(g_sh9[0].wyz, direction);
    float dotProduct4 = dot(g_sh9[1].wyz, direction);
    float dotProduct5 = dot(g_sh9[2].wyz, direction);
    float4 product1 = direction.yzzx * direction.xyzz;
    float dotProduct6 = dot(g_sh9[3], product1);
    float dotProduct7 = dot(g_sh9[4], product1);
    float dotProduct8 = dot(g_sh9[5], product1);
    float3 product2 = g_sh9[6].xyz * (direction.x * direction.x - direction.y * direction.y);
    float sum9 = min(abs(dotProduct1) * 2.0, 1.0) * 0.5 + 0.5;
    float value6 = max(sum7 * sum7 * g_PMREMMipsNumber.x + g_PMREMMipsNumber.y, 0.0);
    float4 pMREMSample = g_PMREM.SampleLevel(g_PMREMSml_shared, saturate(value.y * 1.35) * (sum6 - sum2 * value1)
        + direction, sum9 * value6);
    float3 product3 = exp2(pMREMSample.w * 9.0) * (pMREMSample.xyz * pMREMSample.xyz);
    float factor2 = saturate(value.x * 2.0);
    float power1 = pow(factor2 + abs(dotProduct1), exp2(value.y * value.y * 8.0 - 1.0));
    float product4 = diffuseMapXyz.x
        * (value.x * max(product2.x + dotProduct6 + (dotProduct3 + g_sh9[0].x), 0.0001) * g_sunLight.m_ambientTint.x);
    float product5 = diffuseMapXyz.y
        * (value.x * max(product2.y + dotProduct7 + (dotProduct4 + g_sh9[1].x), 0.0001) * g_sunLight.m_ambientTint.y);
    float product6 = diffuseMapXyz.z
        * (value.x * max(product2.z + dotProduct8 + (dotProduct5 + g_sh9[2].x), 0.0001) * g_sunLight.m_ambientTint.z);
    float factor3 = saturate(envBRDFLutSample.z - value5);
    float value7 = min(power * 50.0, 1.0);
    float3 product7 = blended
        * (sum8 * lerp(float3(product4, product5, product6), product3 * 0.125, saturate(factor2 + power1 - 1.0)))
        * value7;
    float sum10 = sum7 * sum7 + max(0.3 - abs(value.y) * 1.3, 0.0);
    float value8 = max(sum10, 0.01597927);
    float product8 = value8 * value8;
    float product9 = product8 * product8;
    float sum11 = (factor1 * product9 - factor1) * factor1 + 1.0;
    float ratio = product9 / (sum11 * sum11 * 3.1415925);
    float product10 = sum10 * sum10;
    float product11 = product10 * 0.5;
    float sum12 = 1.0 - product10 * 0.5;
    float ratio1 = 0.25 / ((abs(dotProduct1) * sum12 + product11) * (factor * sum12 + product11) + 1.1755e-38);
    float3 sum13 = (1.0 - power * sum8) * exp2(dotProduct2 * (dotProduct2 * -5.55473 - 6.98316)) + power * sum8;
    float sum14 = sum10 * (dotProduct2 * dotProduct2) * 2.5 - 1.0;
    float product12 = factor * (factor * -5.55473 - 6.98316);
    float value9 = exp2(abs(dotProduct1) * (abs(dotProduct1) * -5.55473 - 6.98316));
    float product13 = (sum14 * exp2(product12) + 1.0) * (sum14 * value9 + 1.0) * 0.3183099 * (1.0 - value5);
    float3 product14 = product * (diffuseMapXyz * (factor * product13) + factor * (value7 * (ratio * ratio1) * sum13))
        * value4;
    float sum15 = product14.x + (product4 * factor3 + product7.x);
    float sum16 = product14.y + (product5 * factor3 + product7.y);
    float sum17 = product14.z + (product6 * factor3 + product7.z);
    if (ApplyFog)
    {
        output.sv_target0.xyz = float3(sum15 * input.texcoord5.w + input.texcoord5.x, sum16 * input.texcoord5.w
            + input.texcoord5.y, sum17 * input.texcoord5.w + input.texcoord5.z);
    }
    else
    {
        output.sv_target0.xyz = float3(sum15, sum16, sum17);
    }
    output.sv_target0.w = pow(diffuseMapSample.w, g_gammaCorrection.x);
    if (AlphaTestEnable)
    {
        if (1.0 - float(alphaReference) * 0.003921569 < 0.0)
        {
            discard;
        }
    }
    return output;
}

VS_OUTPUT_2 fxo_entry6(VS_INPUT_2 input, uniform int ShadowAlgo, uniform int VertexColorMode)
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
    uint4 r8 = 0u;
    uint4 r9 = 0u;
    uint4 r10 = 0u;
    uint4 r11 = 0u;
    uint4 r12 = 0u;
    uint4 r13 = 0u;
    if (VertexColorMode == 0 || VertexColorMode == 2 || VertexColorMode == 3) {
    }
    else {
        uint4 r14 = 0u;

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
        uint fxo_expr_5 = fxo_tmp_ssa_s4.y;
        uint4 fxo_expr_6 = uint4(fxo_expr_5, fxo_expr_5, fxo_expr_5, fxo_expr_5);
        uint4 fxo_expr_7 = (fxo_expr_6 & uint4(1048575u, 4293918720u, 0u, 0u));
        uint4 fxo_ssa_201_0 = asuint((float4(uint4(fxo_expr_7.x, fxo_expr_7.x, fxo_expr_7.x, fxo_expr_7.x))));
        uint4 fxo_tmp_ssa_s22 = (uint4(fxo_tmp_ssa_s4.y, fxo_tmp_ssa_s4.y, fxo_tmp_ssa_s4.y, fxo_tmp_ssa_s4.y) >> ((20u).xxxx & 31u));
        uint4 fxo_tmp_ssa_s23 = asuint((float4(uint4(fxo_tmp_ssa_s22.y, fxo_tmp_ssa_s22.y, fxo_tmp_ssa_s22.y, fxo_tmp_ssa_s22.y))));
        precise float4 fxo_tmp_precise_s24 = (asfloat(uint4(fxo_tmp_ssa_s23.y, fxo_tmp_ssa_s23.y, fxo_tmp_ssa_s23.y, fxo_tmp_ssa_s23.y)) * (0.024420027f).xxxx);
        uint4 fxo_tmp_ssa_s25 = asuint((fxo_tmp_precise_s24));
        precise float4 fxo_precise_225 = mad(asfloat(uint4(fxo_ssa_201_0.w, fxo_ssa_201_0.w, fxo_ssa_201_0.w, fxo_ssa_201_0.w)), (9.5367526e-05f).xxxx, (-asfloat(uint4(fxo_tmp_ssa_s7.w, fxo_tmp_ssa_s7.w, fxo_tmp_ssa_s7.w, fxo_tmp_ssa_s7.w))));
        uint4 fxo_ssa_225_0 = asuint((fxo_precise_225));
        uint fxo_expr_8 = asuint(fxo_ssa_225_0).w;
        uint4 fxo_ssa_235_0 = asuint((max(asfloat(uint4(fxo_expr_8, fxo_expr_8, fxo_expr_8, fxo_expr_8)), (0.0f).xxxx)));
        uint fxo_tmp_expr_s30 = asuint(fxo_tmp_ssa_s25).x;
        uint4 fxo_tmp_ssa_s31 = asuint(((1.0f / asfloat(uint4(fxo_tmp_expr_s30, fxo_tmp_expr_s30, fxo_tmp_expr_s30, fxo_tmp_expr_s30)))));
        precise float4 fxo_precise_247 = saturate((asfloat(uint4(fxo_ssa_235_0.w, fxo_ssa_235_0.w, fxo_ssa_235_0.w, fxo_ssa_235_0.w)) * asfloat(uint4(fxo_tmp_ssa_s31.x, fxo_tmp_ssa_s31.x, fxo_tmp_ssa_s31.x, fxo_tmp_ssa_s31.x))));
        uint4 fxo_ssa_247_0 = asuint((fxo_precise_247));
        precise float4 fxo_precise_254 = ((-asfloat(uint4(asuint(fxo_ssa_247_0).x, asuint(fxo_ssa_247_0).x, asuint(fxo_ssa_247_0).x, asuint(fxo_ssa_247_0).x))) + (1.0f).xxxx);
        uint4 fxo_ssa_254_0 = asuint((fxo_precise_254));
        uint fxo_expr_10 = fxo_tmp_ssa_s6.z;
        uint4 fxo_expr_11 = uint4(fxo_expr_10, fxo_expr_10, fxo_expr_10, fxo_expr_10);
        int4 fxo_expr_12 = (fxo_expr_11 * (747796405u).xxxx);
        int4 fxo_expr_13 = (fxo_expr_12 + (2891336453u).xxxx);
        uint4 fxo_ssa_271_0 = (uint4(fxo_expr_13.x, fxo_expr_13.x, fxo_expr_13.x, fxo_expr_13.x) >> ((28u).xxxx & 31u));
        uint fxo_expr_14 = fxo_tmp_ssa_s6.z;
        uint4 fxo_expr_15 = uint4(fxo_expr_14, fxo_expr_14, fxo_expr_14, fxo_expr_14);
        int4 fxo_expr_16 = (fxo_expr_15 * (747796405u).xxxx);
        int4 fxo_expr_17 = (fxo_expr_16 + (2891336453u).xxxx);
        uint fxo_expr_18 = fxo_ssa_271_0.z;
        uint4 fxo_expr_19 = uint4(fxo_expr_18, fxo_expr_18, fxo_expr_18, fxo_expr_18);
        uint4 fxo_expr_20 = (fxo_expr_19 + (4u).xxxx);
        uint4 fxo_ssa_285_0 = (uint4(fxo_expr_17.x, fxo_expr_17.x, fxo_expr_17.x, fxo_expr_17.x) >> (uint4(asint(fxo_expr_20).z, asint(fxo_expr_20).z, asint(fxo_expr_20).z, asint(fxo_expr_20).z) & 31u));
        uint fxo_expr_21 = fxo_tmp_ssa_s6.z;
        uint4 fxo_expr_22 = uint4(fxo_expr_21, fxo_expr_21, fxo_expr_21, fxo_expr_21);
        int4 fxo_expr_23 = (fxo_expr_22 * (747796405u).xxxx);
        int4 fxo_expr_24 = (fxo_expr_23 + (2891336453u).xxxx);
        uint4 fxo_expr_25 = uint4(fxo_expr_24.x, fxo_expr_24.x, fxo_expr_24.x, fxo_expr_24.x);
        uint fxo_expr_26 = fxo_ssa_285_0.z;
        uint4 fxo_expr_27 = uint4(fxo_expr_26, fxo_expr_26, fxo_expr_26, fxo_expr_26);
        uint4 fxo_expr_28 = (asuint(fxo_expr_25) ^ asuint(fxo_expr_27));
        uint4 fxo_expr_29 = uint4(fxo_expr_28.x, fxo_expr_28.x, fxo_expr_28.x, fxo_expr_28.x);
        uint4 fxo_expr_30 = (fxo_expr_29 * asuint((5.638329e-29f).xxxx));
        uint4 fxo_ssa_307_0 = (uint4(fxo_expr_30.x, fxo_expr_30.x, fxo_expr_30.x, fxo_expr_30.x) >> ((22u).xxxx & 31u));
        uint4 fxo_expr_31 = uint4(fxo_expr_28.x, fxo_expr_28.x, fxo_expr_28.x, fxo_expr_28.x);
        uint4 fxo_expr_32 = (fxo_expr_31 * asuint((5.638329e-29f).xxxx));
        uint4 fxo_expr_33 = uint4(fxo_expr_32.x, fxo_expr_32.x, fxo_expr_32.x, fxo_expr_32.x);
        uint fxo_expr_34 = fxo_ssa_307_0.z;
        uint4 fxo_expr_35 = uint4(fxo_expr_34, fxo_expr_34, fxo_expr_34, fxo_expr_34);
        uint4 fxo_expr_36 = (asuint(fxo_expr_33) ^ asuint(fxo_expr_35));
        uint fxo_expr_37 = fxo_tmp_ssa_s4.y;
        uint4 fxo_expr_38 = uint4(fxo_expr_37, fxo_expr_37, fxo_expr_37, fxo_expr_37);
        uint4 fxo_expr_39 = (fxo_expr_38 & uint4(1048575u, 4293918720u, 0u, 0u));
        uint4 fxo_expr_40 = uint4(fxo_expr_36.x, fxo_expr_36.x, fxo_expr_36.x, fxo_expr_36.x);
        uint4 fxo_expr_41 = uint4(fxo_expr_39.y, fxo_expr_39.y, fxo_expr_39.y, fxo_expr_39.y);
        uint4 fxo_expr_42 = (fxo_expr_40 + fxo_expr_41);
        int4 fxo_expr_43 = asint(fxo_expr_42);
        uint4 fxo_expr_44 = uint4(fxo_expr_43.x, fxo_expr_43.x, fxo_expr_43.x, fxo_expr_43.x);
        int4 fxo_expr_45 = (fxo_expr_44 * (747796405u).xxxx);
        int4 fxo_expr_46 = (fxo_expr_45 + (2891336453u).xxxx);
        uint4 fxo_ssa_337_0 = (uint4(fxo_expr_46.x, fxo_expr_46.x, fxo_expr_46.x, fxo_expr_46.x) >> ((28u).xxxx & 31u));
        int4 fxo_expr_47 = asint(fxo_expr_42);
        uint4 fxo_expr_48 = uint4(fxo_expr_47.x, fxo_expr_47.x, fxo_expr_47.x, fxo_expr_47.x);
        int4 fxo_expr_49 = (fxo_expr_48 * (747796405u).xxxx);
        int4 fxo_expr_50 = (fxo_expr_49 + (2891336453u).xxxx);
        uint fxo_expr_51 = fxo_ssa_337_0.y;
        uint4 fxo_expr_52 = uint4(fxo_expr_51, fxo_expr_51, fxo_expr_51, fxo_expr_51);
        uint4 fxo_expr_53 = (fxo_expr_52 + (4u).xxxx);
        uint4 fxo_ssa_351_0 = (uint4(fxo_expr_50.x, fxo_expr_50.x, fxo_expr_50.x, fxo_expr_50.x) >> (uint4(asint(fxo_expr_53).y, asint(fxo_expr_53).y, asint(fxo_expr_53).y, asint(fxo_expr_53).y) & 31u));
        int4 fxo_expr_54 = asint(fxo_expr_42);
        uint4 fxo_expr_55 = uint4(fxo_expr_54.x, fxo_expr_54.x, fxo_expr_54.x, fxo_expr_54.x);
        int4 fxo_expr_56 = (fxo_expr_55 * (747796405u).xxxx);
        int4 fxo_expr_57 = (fxo_expr_56 + (2891336453u).xxxx);
        uint4 fxo_expr_58 = uint4(fxo_expr_57.x, fxo_expr_57.x, fxo_expr_57.x, fxo_expr_57.x);
        uint fxo_expr_59 = fxo_ssa_351_0.y;
        uint4 fxo_expr_60 = uint4(fxo_expr_59, fxo_expr_59, fxo_expr_59, fxo_expr_59);
        uint4 fxo_expr_61 = (asuint(fxo_expr_58) ^ asuint(fxo_expr_60));
        uint4 fxo_expr_62 = uint4(fxo_expr_61.x, fxo_expr_61.x, fxo_expr_61.x, fxo_expr_61.x);
        uint4 fxo_expr_63 = (fxo_expr_62 * asuint((5.638329e-29f).xxxx));
        uint4 fxo_ssa_373_0 = (uint4(fxo_expr_63.x, fxo_expr_63.x, fxo_expr_63.x, fxo_expr_63.x) >> ((22u).xxxx & 31u));
        uint4 fxo_expr_64 = uint4(fxo_expr_61.x, fxo_expr_61.x, fxo_expr_61.x, fxo_expr_61.x);
        uint4 fxo_expr_65 = (fxo_expr_64 * asuint((5.638329e-29f).xxxx));
        r0.x = fxo_tmp_ssa_s1.x;
        r0.y = fxo_tmp_ssa_s23.y;
        r0.z = fxo_tmp_ssa_s6.z;
        r0.w = fxo_ssa_235_0.w;
        r1.x = (asuint(uint4(fxo_expr_65.x, fxo_expr_65.x, fxo_expr_65.x, fxo_expr_65.x)) ^ asuint(uint4(fxo_ssa_373_0.y, fxo_ssa_373_0.y, fxo_ssa_373_0.y, fxo_ssa_373_0.y))).x;
        r1.y = fxo_ssa_373_0.y;
        r1.z = fxo_ssa_307_0.z;
        r1.w = fxo_tmp_ssa_s7.w;
        r2.xyz = fxo_tmp_ssa_s17.xyz;
        r2.w = fxo_tmp_ssa_s9.w;
        r3.x = asuint(fxo_ssa_254_0).x;
        if (asuint((asuint(float4(g_additionalStageDissolveFactor, asfloat((g_useLifetimeForDissolve) ? 0xffffffffu : 0u), asfloat((g_useLifetimeUVOffsetForDissolve) ? 0xffffffffu : 0u), asfloat((g_useSizeTimeline) ? 0xffffffffu : 0u)).wwww)).x) != 0u) {
            precise float4 fxo_tmp_precise_s751 = mad(asfloat(r3.xxxx), (0.984375f).xxxx, (0.0078125f).xxxx);
            uint4 fxo_tmp_ssa_s752 = asuint((fxo_tmp_precise_s751));
            r4.x = fxo_tmp_ssa_s752.x;
            r4.y = asuint(((0.5f).xxxx)).y;
            r4.z = asuint((float4(asfloat((g_useDitherOverLifetime) ? 0xffffffffu : 0u), asfloat((g_useGradient) ? 0xffffffffu : 0u), asfloat((g_useTemperatureGradient) ? 0xffffffffu : 0u), g_sizeOverLifetime).wwww)).z;
            r1.w = asuint((g_particleCurves.SampleLevel(SS_FILTER_LINEAR_ADDRESS_CLAMP_shared, asfloat(r4.xyzx).xyz, (0.0f).xxxx.x).yzwx)).w;
            precise float4 fxo_tmp_precise_s753 = (asfloat(r0.zzzz) * asfloat(r1.wwww));
            uint4 fxo_tmp_ssa_s754 = asuint((fxo_tmp_precise_s753));
            r0.z = fxo_tmp_ssa_s754.z;
        }
        if (asuint((asuint(float4(asfloat(g_fieldOffsets[0][0]), asfloat(g_fieldOffsets[0][1]), asfloat(g_fieldOffsets[0][2]), asfloat(g_fieldOffsets[0][3])).wwww)).x) != 0u) {
            r0.x = (((r0.xxxx * asuint(float4(asfloat(g_particleStride), asfloat(g_systemGpuId), asfloat(g_particleBufferCapacity), asfloat((g_physicalBaseEffect) ? 0xffffffffu : 0u)).xxxx)) + asuint(float4(asfloat(g_fieldOffsets[0][0]), asfloat(g_fieldOffsets[0][1]), asfloat(g_fieldOffsets[0][2]), asfloat(g_fieldOffsets[0][3])).wwww))).x;
            r3.zw = asuint((asfloat(g_particlesStatic.Load4(asuint(r0.xxxx).x)).xxxy)).zw;
            r4.xy = (r3.zzzz >> (uint4(17u, 6u, 0u, 0u) & 31u)).xy;
            r4.xy = ((r4.xyxx & uint4(32752u, 32752u, 0u, 0u))).xy;
            r4.xy = asuint((float4(f16tof32(asuint(r4.xyxx).x), f16tof32(asuint(r4.xyxx).y), f16tof32(asuint(r4.xyxx).z), f16tof32(asuint(r4.xyxx).w)))).xy;
            r0.x = ((uint4)((asuint((0u).xxxx) & ~(((0xffffffffu >> ((32u - min(asuint((10u).xxxx), 32u)) & 31u)) & ((0u).xxxx - uint4(min(asuint((10u).xxxx), 32u) != 0u))) << (asuint((5u).xxxx) & 31u))) | ((asuint(r3.zzzz) << (asuint((5u).xxxx) & 31u)) & (((0xffffffffu >> ((32u - min(asuint((10u).xxxx), 32u)) & 31u)) & ((0u).xxxx - uint4(min(asuint((10u).xxxx), 32u) != 0u))) << (asuint((5u).xxxx) & 31u))))).x;
            r4.z = asuint((float4(f16tof32(asuint(r0.xxxx).x), f16tof32(asuint(r0.xxxx).y), f16tof32(asuint(r0.xxxx).z), f16tof32(asuint(r0.xxxx).w)))).z;
            precise float4 fxo_tmp_precise_s755 = mad(asfloat(r4.xyzx), float4(2.0f, 2.0f, 2.0f, 0.0f), float4(-1.0f, -1.0f, -1.0f, 0.0f));
            uint4 fxo_tmp_ssa_s756 = asuint((fxo_tmp_precise_s755));
            r4.xyz = fxo_tmp_ssa_s756.xyz;
            precise float4 fxo_tmp_precise_s757 = (asfloat(r3.wwww) * (3.1415927f).xxxx);
            uint4 fxo_tmp_ssa_s758 = asuint((fxo_tmp_precise_s757));
            r0.x = fxo_tmp_ssa_s758.x;
            r0.x = asuint((sin(asfloat(r0.xxxx)))).x;
            r5.x = asuint((cos(asfloat(r0.xxxx)))).x;
            precise float4 fxo_tmp_precise_s759 = (asfloat(r0.xxxx) * asfloat(r4.xyzx));
            uint4 fxo_tmp_ssa_s760 = asuint((fxo_tmp_precise_s759));
            r4.xyz = fxo_tmp_ssa_s760.xyz;
            r3.y = r1.xxxx.y;
        }
        else {
            if (asuint((asuint(float4(asfloat((g_rotate) ? 0xffffffffu : 0u), asfloat((g_useRandomGradient) ? 0xffffffffu : 0u), g_randomGradientColor, 0.0f).xxxx)).x) != 0u) {
                precise float4 fxo_tmp_precise_s761 = mad(asfloat(r0.yyyy), (0.024420027f).xxxx, (-asfloat(r0.wwww)));
                uint4 fxo_tmp_ssa_s762 = asuint((fxo_tmp_precise_s761));
                r0.x = fxo_tmp_ssa_s762.x;
                r1.yz = (asint((r1.xxxx + uint4(0u, 1u, 2u, 0u)))).yz;
                r6.xyzw = (((r1.xyzx * uint4(1664525u, 1664525u, 1664525u, 747796405u)) + uint4(1013904223u, 1013904223u, 1013904223u, 2891336453u))).xyzw;
                r7.x = (((r6.yyyy * r6.zzzz) + r6.xxxx)).x;
                r7.y = (((r6.zzzz * r7.xxxx) + r6.yyyy)).y;
                r7.z = (((r7.xxxx * r7.yyyy) + r6.zzzz)).z;
                r1.yzw = (r7.xxyz >> (uint4(0u, 16u, 16u, 16u) & 31u)).yzw;
                r1.yzw = ((uint4)((asuint(r1.yyzw) ^ asuint(r7.xxyz)))).yzw;
                r6.x = (((r1.zzzz * r1.wwww) + r1.yyyy)).x;
                r6.y = (((r1.wwww * r6.xxxx) + r1.zzzz)).y;
                r6.z = (((r6.xxxx * r6.yyyy) + r1.wwww)).z;
                r1.yzw = (r6.xxyz >> (uint4(0u, 9u, 9u, 9u) & 31u)).yzw;
                r1.yzw = (asint((r1.yyzw + uint4(0u, 1065353216u, 1065353216u, 1065353216u)))).yzw;
                precise float4 fxo_tmp_precise_s763 = (asfloat(r1.yyzw) + float4(0.0f, -1.0f, -1.0f, -1.0f));
                uint4 fxo_tmp_ssa_s764 = asuint((fxo_tmp_precise_s763));
                r1.yzw = fxo_tmp_ssa_s764.yzw;
                r1.yzw = asuint((asuint(float4(asfloat((g_randomAngle) ? 0xffffffffu : 0u), asfloat((g_randomAxis) ? 0xffffffffu : 0u), 0.0f, 0.0f).yyyy) != 0u ? asfloat(r1.yyzw) : float4(g_rotationParams0.x, g_rotationParams0.y, g_rotationParams0.z, g_rotationParams0.w).xxyz)).yzw;
                r0.y = asuint((dot(asfloat(r1.yzwy).xyz, asfloat(r1.yzwy).xyz).xxxx)).y;
                r0.w = asuint((asfloat(((asfloat(r0.yyyy) == (0.0f).xxxx)) ? 0xffffffffu : 0u))).w;
                r0.y = asuint((rsqrt(asfloat(r0.yyyy)))).y;
                precise float4 fxo_tmp_precise_s765 = (asfloat(r0.yyyy) * asfloat(r1.yyzw));
                uint4 fxo_tmp_ssa_s766 = asuint((fxo_tmp_precise_s765));
                r1.yzw = fxo_tmp_ssa_s766.yzw;
                r1.yzw = asuint((asuint(asfloat(r0.wwww)) != 0u ? float4(0.0f, 0.0f, 0.0f, 0.0f) : asfloat(r1.yyzw))).yzw;
                r0.y = (r6.wwww >> ((28u).xxxx & 31u)).y;
                r0.y = (asint((r0.yyyy + (4u).xxxx))).y;
                r0.y = (r6.wwww >> (r0.yyyy & 31u)).y;
                r0.y = ((uint4)((asuint(r6.wwww) ^ asuint(r0.yyyy)))).y;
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
                precise float4 fxo_tmp_precise_s767 = (asfloat(r0.wwww) + (-1.0f).xxxx);
                uint4 fxo_tmp_ssa_s768 = asuint((fxo_tmp_precise_s767));
                r0.w = fxo_tmp_ssa_s768.w;
                precise float4 fxo_tmp_expr_s769 = float4(g_rotationParams2.x, g_rotationParams2.y, g_rotationParams2.z, g_rotationParams2.w);
                precise float4 fxo_tmp_precise_s770 = ((-fxo_tmp_expr_s769.xxxx) + fxo_tmp_expr_s769.yyyy);
                uint4 fxo_tmp_ssa_s771 = asuint((fxo_tmp_precise_s770));
                r3.z = fxo_tmp_ssa_s771.z;
                precise float4 fxo_tmp_precise_s772 = mad(asfloat(r0.wwww), asfloat(r3.zzzz), float4(g_rotationParams2.x, g_rotationParams2.y, g_rotationParams2.z, g_rotationParams2.w).xxxx);
                uint4 fxo_tmp_ssa_s773 = asuint((fxo_tmp_precise_s772));
                r0.w = fxo_tmp_ssa_s773.w;
                r0.y = (((r0.yyyy * (747796405u).xxxx) + (2891336453u).xxxx)).y;
                r3.z = (r0.yyyy >> ((28u).xxxx & 31u)).z;
                r3.z = (asint((r3.zzzz + (4u).xxxx))).z;
                r3.z = (r0.yyyy >> (r3.zzzz & 31u)).z;
                r0.y = ((uint4)((asuint(r0.yyyy) ^ asuint(r3.zzzz)))).y;
                r0.y = ((r0.yyyy * asuint((5.638329e-29f).xxxx))).y;
                r3.z = (r0.yyyy >> ((22u).xxxx & 31u)).z;
                r3.y = ((uint4)((asuint(r0.yyyy) ^ asuint(r3.zzzz)))).y;
                r0.y = (r3.yyyy >> ((9u).xxxx & 31u)).y;
                r0.y = (asint((r0.yyyy + (1065353216u).xxxx))).y;
                precise float4 fxo_tmp_precise_s774 = (asfloat(r0.yyyy) + (-1.0f).xxxx);
                uint4 fxo_tmp_ssa_s775 = asuint((fxo_tmp_precise_s774));
                r0.y = fxo_tmp_ssa_s775.y;
                precise float4 fxo_tmp_precise_s776 = (asfloat(r0.yyyy) * (6.2831855f).xxxx);
                uint4 fxo_tmp_ssa_s777 = asuint((fxo_tmp_precise_s776));
                r3.z = fxo_tmp_ssa_s777.z;
                precise float4 fxo_tmp_expr_s778 = float4(g_rotationParams1.x, g_rotationParams1.y, g_rotationParams1.z, g_rotationParams1.w);
                precise float4 fxo_tmp_precise_s779 = ((-fxo_tmp_expr_s778.xxxx) + fxo_tmp_expr_s778.yyyy);
                uint4 fxo_tmp_ssa_s780 = asuint((fxo_tmp_precise_s779));
                r3.w = fxo_tmp_ssa_s780.w;
                precise float4 fxo_tmp_precise_s781 = mad(asfloat(r0.yyyy), asfloat(r3.wwww), float4(g_rotationParams1.x, g_rotationParams1.y, g_rotationParams1.z, g_rotationParams1.w).xxxx);
                uint4 fxo_tmp_ssa_s782 = asuint((fxo_tmp_precise_s781));
                r0.y = fxo_tmp_ssa_s782.y;
                precise float4 fxo_tmp_precise_s783 = (asfloat(r0.yyyy) * (0.017453292f).xxxx);
                uint4 fxo_tmp_ssa_s784 = asuint((fxo_tmp_precise_s783));
                r0.y = fxo_tmp_ssa_s784.y;
                r0.y = asuint((asuint(float4(asfloat((g_randomAngle) ? 0xffffffffu : 0u), asfloat((g_randomAxis) ? 0xffffffffu : 0u), 0.0f, 0.0f).xxxx) != 0u ? asfloat(r3.zzzz) : asfloat(r0.yyyy))).y;
                precise float4 fxo_tmp_precise_s785 = mad(asfloat(r0.wwww), asfloat(r0.xxxx), asfloat(r0.yyyy));
                uint4 fxo_tmp_ssa_s786 = asuint((fxo_tmp_precise_s785));
                r0.x = fxo_tmp_ssa_s786.x;
                precise float4 fxo_tmp_precise_s787 = (asfloat(r0.xxxx) * (0.5f).xxxx);
                uint4 fxo_tmp_ssa_s788 = asuint((fxo_tmp_precise_s787));
                r0.x = fxo_tmp_ssa_s788.x;
                r0.x = asuint((sin(asfloat(r0.xxxx)))).x;
                r5.x = asuint((cos(asfloat(r0.xxxx)))).x;
                precise float4 fxo_tmp_precise_s789 = (asfloat(r0.xxxx) * asfloat(r1.yzwy));
                uint4 fxo_tmp_ssa_s790 = asuint((fxo_tmp_precise_s789));
                r4.xyz = fxo_tmp_ssa_s790.xyz;
            }
            else {
                r4.xyz = asuint((float4(0.0f, 0.0f, 0.0f, 0.0f))).xyz;
                r5.x = asuint(((1.0f).xxxx)).x;
                r3.y = r1.xxxx.y;
            }
        }
        if (asuint((asuint(float4(asfloat((g_useDitherOverLifetime) ? 0xffffffffu : 0u), asfloat((g_useGradient) ? 0xffffffffu : 0u), asfloat((g_useTemperatureGradient) ? 0xffffffffu : 0u), g_sizeOverLifetime).xxxx)).x) != 0u) {
            precise float4 fxo_tmp_precise_s791 = mad(asfloat(r3.xxxx), (0.984375f).xxxx, (0.0078125f).xxxx);
            uint4 fxo_tmp_ssa_s792 = asuint((fxo_tmp_precise_s791));
            r1.x = fxo_tmp_ssa_s792.x;
            r1.y = asuint(((0.5f).xxxx)).y;
            r1.z = asuint((float4(g_ditheringOverLifetime, g_colorOverLifetime, g_colorOverTemperature, 0.0f).xxxx)).z;
            r2.w = asuint((g_particleCurves.SampleLevel(SS_FILTER_LINEAR_ADDRESS_CLAMP_shared, asfloat(r1.xyzx).xyz, (0.0f).xxxx.x).yzwx)).w;
        }
        else {
            r2.w = asuint(((1.0f).xxxx)).w;
        }
        uint4 fxo_tmp_ssa_s75 = (asint((asuint(float4(asfloat(g_framesXY), g_arrayLength, g_parallax, g_UVscale).xxxx) + (4294967295u).xxxx)));
        uint4 fxo_tmp_ssa_s76 = asuint((float4(asint(asuint(float4(asfloat(g_framesXY), g_arrayLength, g_parallax, g_UVscale).xxxx)))));
        precise float4 fxo_tmp_precise_s77 = (float4(1.0f, 1.0f, 1.0f, 1.0f) / asfloat(uint4(fxo_tmp_ssa_s76.y, fxo_tmp_ssa_s76.y, fxo_tmp_ssa_s76.y, fxo_tmp_ssa_s76.y)));
        uint4 fxo_tmp_ssa_s78 = asuint((fxo_tmp_precise_s77));
        uint4 fxo_tmp_ssa_s79 = asuint((float4(asint(uint4(fxo_tmp_ssa_s75.x, fxo_tmp_ssa_s75.x, fxo_tmp_ssa_s75.x, fxo_tmp_ssa_s75.x)))));
        precise float4 fxo_tmp_precise_s80 = (float4(1.0f, 1.0f, 1.0f, 1.0f) / asfloat(uint4(fxo_tmp_ssa_s79.x, fxo_tmp_ssa_s79.x, fxo_tmp_ssa_s79.x, fxo_tmp_ssa_s79.x)));
        uint4 fxo_tmp_ssa_s81 = asuint((fxo_tmp_precise_s80));
        precise float4 fxo_tmp_precise_s82 = (float4(1.0f, 1.0f, 1.0f, 1.0f) / float4(asfloat(g_framesXY), g_arrayLength, g_parallax, g_UVscale).wwww);
        uint4 fxo_tmp_ssa_s83 = asuint((fxo_tmp_precise_s82));
        float4 fxo_tmp_expr_s84 = float4(g_sunLight.m_dir.x, g_sunLight.m_dir.y, g_sunLight.m_dir.z, 0.0f);
        float4 fxo_tmp_expr_s85 = (-fxo_tmp_expr_s84.xyzx);
        float4 fxo_tmp_expr_s86 = dot(fxo_tmp_expr_s85.xyz, fxo_tmp_expr_s85.xyz).xxxx;
        uint4 fxo_tmp_ssa_s87 = asuint((rsqrt(asfloat(uint4(asuint(fxo_tmp_expr_s86).y, asuint(fxo_tmp_expr_s86).y, asuint(fxo_tmp_expr_s86).y, asuint(fxo_tmp_expr_s86).y)))));
        precise float4 fxo_tmp_precise_s88 = (asfloat(uint4(fxo_tmp_ssa_s87.y, fxo_tmp_ssa_s87.y, fxo_tmp_ssa_s87.y, fxo_tmp_ssa_s87.y)) * (-float4(g_sunLight.m_dir.x, g_sunLight.m_dir.y, g_sunLight.m_dir.z, 0.0f).yyzx));
        uint4 fxo_tmp_ssa_s89 = asuint((fxo_tmp_precise_s88));
        precise float4 fxo_tmp_precise_s90 = (asfloat(uint4(asuint(fxo_tmp_ssa_s89).z, asuint(fxo_tmp_ssa_s89).z, asuint(fxo_tmp_ssa_s89).y, asuint(fxo_tmp_ssa_s89).w)) * asfloat(r4.xxzy));
        uint4 fxo_tmp_ssa_s91 = asuint((fxo_tmp_precise_s90));
        precise float4 fxo_tmp_precise_s92 = mad(asfloat(r4.zzyx), asfloat(uint4(asuint(fxo_tmp_ssa_s89).w, asuint(fxo_tmp_ssa_s89).w, asuint(fxo_tmp_ssa_s89).z, asuint(fxo_tmp_ssa_s89).y)), (-asfloat(uint4(asuint(fxo_tmp_ssa_s91).y, asuint(fxo_tmp_ssa_s91).y, asuint(fxo_tmp_ssa_s91).z, asuint(fxo_tmp_ssa_s91).w))));
        uint4 fxo_tmp_ssa_s93 = asuint((fxo_tmp_precise_s92));
        precise float4 fxo_tmp_precise_s94 = mad(asfloat(uint4(r5.x, r5.x, r5.x, r5.x)), asfloat(uint4(asuint(fxo_tmp_ssa_s89).y, asuint(fxo_tmp_ssa_s89).y, asuint(fxo_tmp_ssa_s89).w, asuint(fxo_tmp_ssa_s89).z)), asfloat(uint4(asuint(fxo_tmp_ssa_s93).y, asuint(fxo_tmp_ssa_s93).y, asuint(fxo_tmp_ssa_s93).z, asuint(fxo_tmp_ssa_s93).w)));
        uint4 fxo_tmp_ssa_s95 = asuint((fxo_tmp_precise_s94));
        precise float4 fxo_tmp_precise_s96 = (asfloat(r4.zyxz) * asfloat(uint4(asuint(fxo_tmp_ssa_s95).y, asuint(fxo_tmp_ssa_s95).z, asuint(fxo_tmp_ssa_s95).w, asuint(fxo_tmp_ssa_s95).y)));
        uint4 fxo_tmp_ssa_s97 = asuint((fxo_tmp_precise_s96));
        precise float4 fxo_tmp_precise_s98 = mad(asfloat(r4.yyxz), asfloat(uint4(asuint(fxo_tmp_ssa_s95).w, asuint(fxo_tmp_ssa_s95).w, asuint(fxo_tmp_ssa_s95).y, asuint(fxo_tmp_ssa_s95).z)), (-asfloat(uint4(asuint(fxo_tmp_ssa_s97).x, asuint(fxo_tmp_ssa_s97).x, asuint(fxo_tmp_ssa_s97).y, asuint(fxo_tmp_ssa_s97).z))));
        uint4 fxo_tmp_ssa_s99 = asuint((fxo_tmp_precise_s98));
        precise float4 fxo_tmp_precise_s100 = mad(asfloat(uint4(asuint(fxo_tmp_ssa_s99).y, asuint(fxo_tmp_ssa_s99).y, asuint(fxo_tmp_ssa_s99).z, asuint(fxo_tmp_ssa_s99).w)), float4(0.0f, 2.0f, 2.0f, 2.0f), asfloat(uint4(asuint(fxo_tmp_ssa_s89).w, asuint(fxo_tmp_ssa_s89).w, asuint(fxo_tmp_ssa_s89).z, asuint(fxo_tmp_ssa_s89).y)));
        uint4 fxo_tmp_ssa_s101 = asuint((fxo_tmp_precise_s100));
        precise float4 fxo_tmp_precise_s102 = (asfloat(uint4(asuint(fxo_tmp_ssa_s89).z, asuint(fxo_tmp_ssa_s89).w, asuint(fxo_tmp_ssa_s89).y, asuint(fxo_tmp_ssa_s89).z)) * float4(1.0f, 0.0f, 0.0f, 0.0f));
        uint4 fxo_tmp_ssa_s103 = asuint((fxo_tmp_precise_s102));
        precise float4 fxo_tmp_precise_s104 = mad(asfloat(uint4(asuint(fxo_tmp_ssa_s89).y, asuint(fxo_tmp_ssa_s89).z, asuint(fxo_tmp_ssa_s89).w, asuint(fxo_tmp_ssa_s89).y)), float4(0.0f, 0.0f, 1.0f, 0.0f), (-asfloat(uint4(asuint(fxo_tmp_ssa_s103).x, asuint(fxo_tmp_ssa_s103).y, asuint(fxo_tmp_ssa_s103).z, asuint(fxo_tmp_ssa_s103).x))));
        uint4 fxo_tmp_ssa_s105 = asuint((fxo_tmp_precise_s104));
        uint4 fxo_tmp_expr_s106 = asuint(fxo_tmp_ssa_s105);
        uint4 fxo_tmp_expr_s107 = uint4(fxo_tmp_expr_s106.x, fxo_tmp_expr_s106.z, fxo_tmp_expr_s106.x, fxo_tmp_expr_s106.x);
        float4 fxo_tmp_expr_s108 = asfloat(fxo_tmp_expr_s107);
        float4 fxo_tmp_expr_s109 = dot(fxo_tmp_expr_s108.xy, fxo_tmp_expr_s108.xy).xxxx;
        uint4 fxo_tmp_ssa_s110 = asuint((rsqrt(asfloat(uint4(asuint(fxo_tmp_expr_s109).z, asuint(fxo_tmp_expr_s109).z, asuint(fxo_tmp_expr_s109).z, asuint(fxo_tmp_expr_s109).z)))));
        precise float4 fxo_tmp_precise_s111 = (asfloat(uint4(fxo_tmp_ssa_s110.z, fxo_tmp_ssa_s110.z, fxo_tmp_ssa_s110.z, fxo_tmp_ssa_s110.z)) * asfloat(uint4(asuint(fxo_tmp_ssa_s105).x, asuint(fxo_tmp_ssa_s105).y, asuint(fxo_tmp_ssa_s105).z, asuint(fxo_tmp_ssa_s105).x)));
        uint4 fxo_tmp_ssa_s112 = asuint((fxo_tmp_precise_s111));
        precise float4 fxo_tmp_precise_s113 = (asfloat(uint4(asuint(fxo_tmp_ssa_s89).y, asuint(fxo_tmp_ssa_s89).z, asuint(fxo_tmp_ssa_s89).w, asuint(fxo_tmp_ssa_s89).y)) * asfloat(uint4(asuint(fxo_tmp_ssa_s112).z, asuint(fxo_tmp_ssa_s112).x, asuint(fxo_tmp_ssa_s112).y, asuint(fxo_tmp_ssa_s112).z)));
        uint4 fxo_tmp_ssa_s114 = asuint((fxo_tmp_precise_s113));
        precise float4 fxo_tmp_precise_s115 = mad(asfloat(uint4(asuint(fxo_tmp_ssa_s112).y, asuint(fxo_tmp_ssa_s112).y, asuint(fxo_tmp_ssa_s112).z, asuint(fxo_tmp_ssa_s112).x)), asfloat(uint4(asuint(fxo_tmp_ssa_s89).z, asuint(fxo_tmp_ssa_s89).z, asuint(fxo_tmp_ssa_s89).w, asuint(fxo_tmp_ssa_s89).y)), (-asfloat(uint4(asuint(fxo_tmp_ssa_s114).x, asuint(fxo_tmp_ssa_s114).x, asuint(fxo_tmp_ssa_s114).y, asuint(fxo_tmp_ssa_s114).z))));
        uint4 fxo_tmp_ssa_s116 = asuint((fxo_tmp_precise_s115));
        precise float4 fxo_tmp_precise_s117 = (asfloat(uint4(asuint(fxo_tmp_ssa_s116).y, asuint(fxo_tmp_ssa_s116).y, asuint(fxo_tmp_ssa_s116).z, asuint(fxo_tmp_ssa_s116).w)) * v0.yyyy);
        uint4 fxo_tmp_ssa_s118 = asuint((fxo_tmp_precise_s117));
        precise float4 fxo_tmp_precise_s119 = mad(asfloat(uint4(asuint(fxo_tmp_ssa_s112).x, asuint(fxo_tmp_ssa_s112).x, asuint(fxo_tmp_ssa_s112).y, asuint(fxo_tmp_ssa_s112).z)), v0.xxxx, asfloat(uint4(asuint(fxo_tmp_ssa_s118).y, asuint(fxo_tmp_ssa_s118).y, asuint(fxo_tmp_ssa_s118).z, asuint(fxo_tmp_ssa_s118).w)));
        uint4 fxo_tmp_ssa_s120 = asuint((fxo_tmp_precise_s119));
        precise float4 fxo_tmp_precise_s121 = (asfloat(uint4(asuint(fxo_tmp_ssa_s120).y, asuint(fxo_tmp_ssa_s120).z, asuint(fxo_tmp_ssa_s120).w, asuint(fxo_tmp_ssa_s120).y)) + float4(g_sunLight.m_dir.x, g_sunLight.m_dir.y, g_sunLight.m_dir.z, 0.0f).xyzx);
        uint4 fxo_tmp_ssa_s122 = asuint((fxo_tmp_precise_s121));
        precise float4 fxo_tmp_precise_s123 = (asfloat(r4.xyzx) * asfloat(uint4(asuint(fxo_tmp_ssa_s122).z, asuint(fxo_tmp_ssa_s122).x, asuint(fxo_tmp_ssa_s122).y, asuint(fxo_tmp_ssa_s122).z)));
        uint4 fxo_tmp_ssa_s124 = asuint((fxo_tmp_precise_s123));
        precise float4 fxo_tmp_precise_s125 = mad(asfloat(r4.zxyz), asfloat(uint4(asuint(fxo_tmp_ssa_s122).x, asuint(fxo_tmp_ssa_s122).y, asuint(fxo_tmp_ssa_s122).z, asuint(fxo_tmp_ssa_s122).x)), (-asfloat(uint4(asuint(fxo_tmp_ssa_s124).x, asuint(fxo_tmp_ssa_s124).y, asuint(fxo_tmp_ssa_s124).z, asuint(fxo_tmp_ssa_s124).x))));
        uint4 fxo_tmp_ssa_s126 = asuint((fxo_tmp_precise_s125));
        precise float4 fxo_tmp_precise_s127 = mad(asfloat(uint4(r5.x, r5.x, r5.x, r5.x)), asfloat(uint4(asuint(fxo_tmp_ssa_s122).y, asuint(fxo_tmp_ssa_s122).z, asuint(fxo_tmp_ssa_s122).x, asuint(fxo_tmp_ssa_s122).y)), asfloat(uint4(asuint(fxo_tmp_ssa_s126).x, asuint(fxo_tmp_ssa_s126).y, asuint(fxo_tmp_ssa_s126).z, asuint(fxo_tmp_ssa_s126).x)));
        uint4 fxo_tmp_ssa_s128 = asuint((fxo_tmp_precise_s127));
        precise float4 fxo_tmp_precise_s129 = (asfloat(r4.zxyz) * asfloat(uint4(asuint(fxo_tmp_ssa_s128).x, asuint(fxo_tmp_ssa_s128).y, asuint(fxo_tmp_ssa_s128).z, asuint(fxo_tmp_ssa_s128).x)));
        uint4 fxo_tmp_ssa_s130 = asuint((fxo_tmp_precise_s129));
        precise float4 fxo_tmp_precise_s131 = mad(asfloat(r4.yzxy), asfloat(uint4(asuint(fxo_tmp_ssa_s128).y, asuint(fxo_tmp_ssa_s128).z, asuint(fxo_tmp_ssa_s128).x, asuint(fxo_tmp_ssa_s128).y)), (-asfloat(uint4(asuint(fxo_tmp_ssa_s130).x, asuint(fxo_tmp_ssa_s130).y, asuint(fxo_tmp_ssa_s130).z, asuint(fxo_tmp_ssa_s130).x))));
        uint4 fxo_tmp_ssa_s132 = asuint((fxo_tmp_precise_s131));
        precise float4 fxo_tmp_precise_s133 = mad(asfloat(uint4(asuint(fxo_tmp_ssa_s132).x, asuint(fxo_tmp_ssa_s132).y, asuint(fxo_tmp_ssa_s132).z, asuint(fxo_tmp_ssa_s132).x)), float4(2.0f, 2.0f, 2.0f, 0.0f), asfloat(uint4(asuint(fxo_tmp_ssa_s122).x, asuint(fxo_tmp_ssa_s122).y, asuint(fxo_tmp_ssa_s122).z, asuint(fxo_tmp_ssa_s122).x)));
        uint4 fxo_tmp_ssa_s134 = asuint((fxo_tmp_precise_s133));
        uint4 fxo_tmp_expr_s135 = asuint(fxo_tmp_ssa_s101);
        uint4 fxo_tmp_expr_s136 = uint4(fxo_tmp_expr_s135.y, fxo_tmp_expr_s135.z, fxo_tmp_expr_s135.w, fxo_tmp_expr_s135.y);
        precise float4 fxo_tmp_expr_s137 = dot(float4(1.0f, 1.0f, 1.0f, 0.0f).xyz, abs(asfloat(fxo_tmp_expr_s136)).xyz).xxxx;
        precise float4 fxo_tmp_precise_s138 = (asfloat(uint4(fxo_tmp_expr_s135.y, fxo_tmp_expr_s135.y, fxo_tmp_expr_s135.z, fxo_tmp_expr_s135.w)) / asfloat(uint4(asuint(fxo_tmp_expr_s137).z, asuint(fxo_tmp_expr_s137).z, asuint(fxo_tmp_expr_s137).z, asuint(fxo_tmp_expr_s137).z)));
        uint4 fxo_tmp_ssa_s139 = asuint((fxo_tmp_precise_s138));
        uint fxo_tmp_expr_s140 = asuint(fxo_tmp_ssa_s139).w;
        precise float4 fxo_tmp_precise_s141 = ((-abs(asfloat(uint4(asuint(fxo_tmp_ssa_s139).z, asuint(fxo_tmp_ssa_s139).y, asuint(fxo_tmp_ssa_s139).z, asuint(fxo_tmp_ssa_s139).z)))) + float4(1.0f, 1.0f, 0.0f, 0.0f));
        uint4 fxo_tmp_ssa_s142 = asuint((fxo_tmp_precise_s141));
        uint4 fxo_tmp_ssa_s143 = asuint((asfloat(((asfloat(uint4(asuint(fxo_tmp_ssa_s139).y, asuint(fxo_tmp_ssa_s139).y, asuint(fxo_tmp_ssa_s139).y, asuint(fxo_tmp_ssa_s139).z)) >= float4(0.0f, 0.0f, 0.0f, 0.0f))) ? 0xffffffffu : 0u)));
        uint fxo_tmp_expr_s144 = fxo_tmp_ssa_s143.z;
        uint4 fxo_tmp_expr_s145 = uint4(fxo_tmp_expr_s144, fxo_tmp_expr_s144, fxo_tmp_expr_s144, fxo_tmp_ssa_s143.w);
        precise float4 fxo_tmp_expr_s146 = (asuint(asfloat(fxo_tmp_expr_s145)) != 0u ? float4(0.0f, 0.0f, 1.0f, 1.0f) : float4(0.0f, 0.0f, -1.0f, -1.0f));
        precise float4 fxo_tmp_precise_s147 = (asfloat(uint4(asuint(fxo_tmp_expr_s146).z, asuint(fxo_tmp_expr_s146).w, asuint(fxo_tmp_expr_s146).z, asuint(fxo_tmp_expr_s146).z)) * asfloat(uint4(asuint(fxo_tmp_ssa_s142).x, asuint(fxo_tmp_ssa_s142).y, asuint(fxo_tmp_ssa_s142).x, asuint(fxo_tmp_ssa_s142).x)));
        uint4 fxo_tmp_ssa_s148 = asuint((fxo_tmp_precise_s147));
        uint4 fxo_tmp_expr_s149 = uint4(fxo_tmp_expr_s140, fxo_tmp_expr_s140, fxo_tmp_expr_s140, fxo_tmp_expr_s140);
        bool4 fxo_tmp_expr_s150 = ((0.0f).xxxx >= asfloat(fxo_tmp_expr_s149));
        float4 fxo_tmp_expr_s151 = asfloat((fxo_tmp_expr_s150) ? 0xffffffffu : 0u);
        uint4 fxo_tmp_ssa_s152 = asuint((asuint(asfloat(uint4(asuint(fxo_tmp_expr_s151).z, asuint(fxo_tmp_expr_s151).z, asuint(fxo_tmp_expr_s151).z, asuint(fxo_tmp_expr_s151).z))) != 0u ? asfloat(uint4(asuint(fxo_tmp_ssa_s148).x, asuint(fxo_tmp_ssa_s148).x, asuint(fxo_tmp_ssa_s148).x, asuint(fxo_tmp_ssa_s148).y)) : asfloat(uint4(asuint(fxo_tmp_ssa_s139).y, asuint(fxo_tmp_ssa_s139).y, asuint(fxo_tmp_ssa_s139).y, asuint(fxo_tmp_ssa_s139).z))));
        precise float4 fxo_tmp_precise_s153 = mad(asfloat(uint4(fxo_tmp_ssa_s152.z, fxo_tmp_ssa_s152.z, fxo_tmp_ssa_s152.z, fxo_tmp_ssa_s152.w)), float4(0.0f, 0.0f, 0.5f, 0.5f), float4(0.0f, 0.0f, 0.5f, 0.5f));
        uint4 fxo_tmp_ssa_s154 = asuint((fxo_tmp_precise_s153));
        precise float4 fxo_tmp_precise_s155 = (asfloat(uint4(fxo_tmp_ssa_s79.x, fxo_tmp_ssa_s79.x, fxo_tmp_ssa_s79.x, fxo_tmp_ssa_s79.x)) * asfloat(uint4(asuint(fxo_tmp_ssa_s154).z, asuint(fxo_tmp_ssa_s154).w, asuint(fxo_tmp_ssa_s154).z, asuint(fxo_tmp_ssa_s154).z)));
        uint4 fxo_tmp_ssa_s156 = asuint((fxo_tmp_precise_s155));
        uint4 fxo_tmp_ssa_s157 = asuint((floor(asfloat(uint4(asuint(fxo_tmp_ssa_s156).y, asuint(fxo_tmp_ssa_s156).y, asuint(fxo_tmp_ssa_s156).y, asuint(fxo_tmp_ssa_s156).x)))));
        uint fxo_tmp_expr_s158 = asuint(fxo_tmp_ssa_s78).y;
        precise float4 fxo_tmp_precise_s159 = (asfloat(uint4(fxo_tmp_expr_s158, fxo_tmp_expr_s158, fxo_tmp_expr_s158, fxo_tmp_expr_s158)) * asfloat(uint4(fxo_tmp_ssa_s157.w, fxo_tmp_ssa_s157.w, fxo_tmp_ssa_s157.w, fxo_tmp_ssa_s157.z)));
        uint4 fxo_tmp_ssa_s160 = asuint((fxo_tmp_precise_s159));
        uint fxo_tmp_expr_s161 = asuint(fxo_tmp_ssa_s81).w;
        precise float4 fxo_tmp_precise_s162 = (asfloat(uint4(fxo_tmp_expr_s161, fxo_tmp_expr_s161, fxo_tmp_expr_s161, fxo_tmp_expr_s161)) * asfloat(uint4(fxo_tmp_ssa_s157.z, fxo_tmp_ssa_s157.z, fxo_tmp_ssa_s157.w, fxo_tmp_ssa_s157.z)));
        uint4 fxo_tmp_ssa_s163 = asuint((fxo_tmp_precise_s162));
        precise float4 fxo_tmp_precise_s164 = mad(asfloat(uint4(asuint(fxo_tmp_ssa_s163).y, asuint(fxo_tmp_ssa_s163).y, asuint(fxo_tmp_ssa_s163).z, asuint(fxo_tmp_ssa_s163).y)), float4(0.0f, 2.0f, 2.0f, 0.0f), float4(0.0f, -1.0f, -1.0f, 0.0f));
        uint4 fxo_tmp_ssa_s165 = asuint((fxo_tmp_precise_s164));
        uint4 fxo_tmp_expr_s166 = asuint(fxo_tmp_ssa_s165);
        uint4 fxo_tmp_expr_s167 = uint4(fxo_tmp_expr_s166.y, fxo_tmp_expr_s166.z, fxo_tmp_expr_s166.y, fxo_tmp_expr_s166.y);
        precise float4 fxo_tmp_expr_s168 = dot(float4(1.0f, 1.0f, 0.0f, 0.0f).xy, abs(asfloat(fxo_tmp_expr_s167)).xy).xxxx;
        precise float4 fxo_tmp_precise_s169 = ((-asfloat(uint4(asuint(fxo_tmp_expr_s168).x, asuint(fxo_tmp_expr_s168).x, asuint(fxo_tmp_expr_s168).x, asuint(fxo_tmp_expr_s168).x))) + (1.0f).xxxx);
        uint4 fxo_tmp_ssa_s170 = asuint((fxo_tmp_precise_s169));
        uint fxo_expr_90 = asuint(fxo_tmp_ssa_s170).x;
        precise float4 fxo_tmp_precise_s172 = ((-abs(asfloat(uint4(asuint(fxo_tmp_ssa_s165).z, asuint(fxo_tmp_ssa_s165).y, asuint(fxo_tmp_ssa_s165).z, asuint(fxo_tmp_ssa_s165).z)))) + float4(1.0f, 1.0f, 0.0f, 0.0f));
        uint4 fxo_tmp_ssa_s173 = asuint((fxo_tmp_precise_s172));
        uint4 fxo_tmp_ssa_s174 = asuint((asfloat(((asfloat(uint4(asuint(fxo_tmp_ssa_s165).y, asuint(fxo_tmp_ssa_s165).y, asuint(fxo_tmp_ssa_s165).y, asuint(fxo_tmp_ssa_s165).z)) >= float4(0.0f, 0.0f, 0.0f, 0.0f))) ? 0xffffffffu : 0u)));
        uint fxo_tmp_expr_s175 = fxo_tmp_ssa_s174.z;
        uint4 fxo_tmp_expr_s176 = uint4(fxo_tmp_expr_s175, fxo_tmp_expr_s175, fxo_tmp_expr_s175, fxo_tmp_ssa_s174.w);
        precise float4 fxo_tmp_expr_s177 = (asuint(asfloat(fxo_tmp_expr_s176)) != 0u ? float4(0.0f, 0.0f, 1.0f, 1.0f) : float4(0.0f, 0.0f, -1.0f, -1.0f));
        precise float4 fxo_tmp_precise_s178 = (asfloat(uint4(asuint(fxo_tmp_expr_s177).z, asuint(fxo_tmp_expr_s177).w, asuint(fxo_tmp_expr_s177).z, asuint(fxo_tmp_expr_s177).z)) * asfloat(uint4(asuint(fxo_tmp_ssa_s173).x, asuint(fxo_tmp_ssa_s173).y, asuint(fxo_tmp_ssa_s173).x, asuint(fxo_tmp_ssa_s173).x)));
        uint4 fxo_tmp_ssa_s179 = asuint((fxo_tmp_precise_s178));
        uint4 fxo_expr_94 = uint4(fxo_expr_90, fxo_expr_90, fxo_expr_90, fxo_expr_90);
        bool4 fxo_expr_95 = ((0.0f).xxxx >= asfloat(fxo_expr_94));
        float4 fxo_expr_96 = asfloat((fxo_expr_95) ? 0xffffffffu : 0u);
        uint4 fxo_ssa_1567_0 = asuint((asuint(asfloat(uint4(asuint(fxo_expr_96).x, asuint(fxo_expr_96).x, asuint(fxo_expr_96).x, asuint(fxo_expr_96).x))) != 0u ? asfloat(uint4(asuint(fxo_tmp_ssa_s179).x, asuint(fxo_tmp_ssa_s179).x, asuint(fxo_tmp_ssa_s179).y, asuint(fxo_tmp_ssa_s179).x)) : asfloat(uint4(asuint(fxo_tmp_ssa_s165).y, asuint(fxo_tmp_ssa_s165).y, asuint(fxo_tmp_ssa_s165).z, asuint(fxo_tmp_ssa_s165).y))));
        uint fxo_expr_97 = asuint(fxo_tmp_ssa_s170).x;
        uint4 fxo_expr_98 = uint4(fxo_expr_97, fxo_ssa_1567_0.y, fxo_ssa_1567_0.z, fxo_expr_97);
        float4 fxo_expr_99 = asfloat(fxo_expr_98);
        float4 fxo_expr_100 = dot(fxo_expr_99.xyz, fxo_expr_99.xyz).xxxx;
        uint4 fxo_ssa_1583_0 = asuint((rsqrt(asfloat(uint4(asuint(fxo_expr_100).x, asuint(fxo_expr_100).x, asuint(fxo_expr_100).x, asuint(fxo_expr_100).x)))));
        precise float4 fxo_precise_1588 = (asfloat(uint4(fxo_ssa_1583_0.x, fxo_ssa_1583_0.x, fxo_ssa_1583_0.x, fxo_ssa_1583_0.x)) * asfloat(uint4(asuint(fxo_tmp_ssa_s170).x, asuint(fxo_tmp_ssa_s170).x, fxo_ssa_1567_0.y, fxo_ssa_1567_0.z)));
        uint4 fxo_ssa_1588_0 = asuint((fxo_precise_1588));
        precise float4 fxo_tmp_precise_s190 = (asfloat(r4.xyzx) * (-float4(g_sunLight.m_dir.x, g_sunLight.m_dir.y, g_sunLight.m_dir.z, 0.0f).zxyz));
        uint4 fxo_tmp_ssa_s191 = asuint((fxo_tmp_precise_s190));
        precise float4 fxo_tmp_precise_s192 = mad(asfloat(r4.zxyz), (-float4(g_sunLight.m_dir.x, g_sunLight.m_dir.y, g_sunLight.m_dir.z, 0.0f).xyzx), (-asfloat(uint4(asuint(fxo_tmp_ssa_s191).x, asuint(fxo_tmp_ssa_s191).y, asuint(fxo_tmp_ssa_s191).z, asuint(fxo_tmp_ssa_s191).x))));
        uint4 fxo_tmp_ssa_s193 = asuint((fxo_tmp_precise_s192));
        precise float4 fxo_tmp_precise_s194 = mad(asfloat(uint4(r5.x, r5.x, r5.x, r5.x)), (-float4(g_sunLight.m_dir.x, g_sunLight.m_dir.y, g_sunLight.m_dir.z, 0.0f).yzxy), asfloat(uint4(asuint(fxo_tmp_ssa_s193).x, asuint(fxo_tmp_ssa_s193).y, asuint(fxo_tmp_ssa_s193).z, asuint(fxo_tmp_ssa_s193).x)));
        uint4 fxo_tmp_ssa_s195 = asuint((fxo_tmp_precise_s194));
        precise float4 fxo_tmp_precise_s196 = (asfloat(r4.zxyz) * asfloat(uint4(asuint(fxo_tmp_ssa_s195).x, asuint(fxo_tmp_ssa_s195).y, asuint(fxo_tmp_ssa_s195).z, asuint(fxo_tmp_ssa_s195).x)));
        uint4 fxo_tmp_ssa_s197 = asuint((fxo_tmp_precise_s196));
        precise float4 fxo_tmp_precise_s198 = mad(asfloat(r4.yzxy), asfloat(uint4(asuint(fxo_tmp_ssa_s195).y, asuint(fxo_tmp_ssa_s195).z, asuint(fxo_tmp_ssa_s195).x, asuint(fxo_tmp_ssa_s195).y)), (-asfloat(uint4(asuint(fxo_tmp_ssa_s197).x, asuint(fxo_tmp_ssa_s197).y, asuint(fxo_tmp_ssa_s197).z, asuint(fxo_tmp_ssa_s197).x))));
        uint4 fxo_tmp_ssa_s199 = asuint((fxo_tmp_precise_s198));
        precise float4 fxo_tmp_precise_s200 = mad(asfloat(uint4(asuint(fxo_tmp_ssa_s199).x, asuint(fxo_tmp_ssa_s199).y, asuint(fxo_tmp_ssa_s199).z, asuint(fxo_tmp_ssa_s199).x)), float4(2.0f, 2.0f, 2.0f, 0.0f), (-float4(g_sunLight.m_dir.x, g_sunLight.m_dir.y, g_sunLight.m_dir.z, 0.0f).xyzx));
        uint4 fxo_tmp_ssa_s201 = asuint((fxo_tmp_precise_s200));
        uint4 fxo_ssa_1658_0 = asuint((dot(asfloat(uint4(asuint(fxo_tmp_ssa_s134).y, asuint(fxo_tmp_ssa_s134).z, asuint(fxo_tmp_ssa_s134).x, asuint(fxo_tmp_ssa_s134).y)).xyz, asfloat(uint4(asuint(fxo_ssa_1588_0).y, asuint(fxo_ssa_1588_0).z, asuint(fxo_ssa_1588_0).w, asuint(fxo_ssa_1588_0).y)).xyz).xxxx));
        uint4 fxo_ssa_1665_0 = asuint((dot((-asfloat(uint4(asuint(fxo_tmp_ssa_s201).y, asuint(fxo_tmp_ssa_s201).z, asuint(fxo_tmp_ssa_s201).x, asuint(fxo_tmp_ssa_s201).y))).xyz, asfloat(uint4(asuint(fxo_ssa_1588_0).y, asuint(fxo_ssa_1588_0).z, asuint(fxo_ssa_1588_0).w, asuint(fxo_ssa_1588_0).y)).xyz).xxxx));
        precise float4 fxo_precise_1673 = (asfloat(uint4(fxo_ssa_1665_0.x, fxo_ssa_1665_0.x, fxo_ssa_1665_0.x, fxo_ssa_1665_0.x)) / asfloat(uint4(fxo_ssa_1658_0.z, fxo_ssa_1658_0.z, fxo_ssa_1658_0.z, fxo_ssa_1658_0.z)));
        uint4 fxo_ssa_1673_0 = asuint((fxo_precise_1673));
        precise float4 fxo_precise_1680 = mad(asfloat(uint4(asuint(fxo_tmp_ssa_s134).x, asuint(fxo_tmp_ssa_s134).y, asuint(fxo_tmp_ssa_s134).z, asuint(fxo_tmp_ssa_s134).x)), asfloat(uint4(asuint(fxo_ssa_1673_0).x, asuint(fxo_ssa_1673_0).x, asuint(fxo_ssa_1673_0).x, asuint(fxo_ssa_1673_0).x)), asfloat(uint4(asuint(fxo_tmp_ssa_s201).x, asuint(fxo_tmp_ssa_s201).y, asuint(fxo_tmp_ssa_s201).z, asuint(fxo_tmp_ssa_s201).x)));
        uint4 fxo_ssa_1680_0 = asuint((fxo_precise_1680));
        precise float4 fxo_precise_1689 = (asfloat(uint4(asuint(fxo_ssa_1588_0).w, asuint(fxo_ssa_1588_0).y, asuint(fxo_ssa_1588_0).z, asuint(fxo_ssa_1588_0).w)) * float4(1.0f, 0.0f, 0.0f, 0.0f));
        uint4 fxo_ssa_1689_0 = asuint((fxo_precise_1689));
        precise float4 fxo_precise_1699 = mad(asfloat(uint4(asuint(fxo_ssa_1588_0).y, asuint(fxo_ssa_1588_0).z, asuint(fxo_ssa_1588_0).w, asuint(fxo_ssa_1588_0).y)), float4(0.0f, 1.0f, 0.0f, 0.0f), (-asfloat(uint4(asuint(fxo_ssa_1689_0).x, asuint(fxo_ssa_1689_0).y, asuint(fxo_ssa_1689_0).z, asuint(fxo_ssa_1689_0).x))));
        uint4 fxo_ssa_1699_0 = asuint((fxo_precise_1699));
        precise float4 fxo_precise_1712 = (asfloat(uint4(asuint(fxo_ssa_1699_0).x, asuint(fxo_ssa_1699_0).y, asuint(fxo_ssa_1699_0).z, asuint(fxo_ssa_1699_0).x)) + float4(0.0f, -0.001f, 0.0f, 0.0f));
        uint4 fxo_ssa_1712_0 = asuint((fxo_precise_1712));
        uint4 fxo_expr_101 = asuint(fxo_ssa_1712_0);
        uint4 fxo_expr_102 = uint4(fxo_expr_101.x, fxo_expr_101.y, fxo_expr_101.x, fxo_expr_101.x);
        float4 fxo_expr_103 = asfloat(fxo_expr_102);
        float4 fxo_expr_104 = dot(fxo_expr_103.xy, fxo_expr_103.xy).xxxx;
        uint4 fxo_ssa_1729_0 = asuint((rsqrt(asfloat(uint4(asuint(fxo_expr_104).w, asuint(fxo_expr_104).w, asuint(fxo_expr_104).w, asuint(fxo_expr_104).w)))));
        precise float4 fxo_precise_1734 = (asfloat(uint4(fxo_ssa_1729_0.w, fxo_ssa_1729_0.w, fxo_ssa_1729_0.w, fxo_ssa_1729_0.w)) * asfloat(uint4(asuint(fxo_ssa_1712_0).x, asuint(fxo_ssa_1712_0).y, asuint(fxo_ssa_1712_0).z, asuint(fxo_ssa_1712_0).x)));
        uint4 fxo_ssa_1734_0 = asuint((fxo_precise_1734));
        precise float4 fxo_precise_1741 = (asfloat(uint4(asuint(fxo_ssa_1588_0).y, asuint(fxo_ssa_1588_0).z, asuint(fxo_ssa_1588_0).w, asuint(fxo_ssa_1588_0).y)) * asfloat(uint4(asuint(fxo_ssa_1734_0).x, asuint(fxo_ssa_1734_0).y, asuint(fxo_ssa_1734_0).z, asuint(fxo_ssa_1734_0).x)));
        uint4 fxo_ssa_1741_0 = asuint((fxo_precise_1741));
        precise float4 fxo_precise_1748 = mad(asfloat(uint4(asuint(fxo_ssa_1734_0).z, asuint(fxo_ssa_1734_0).z, asuint(fxo_ssa_1734_0).x, asuint(fxo_ssa_1734_0).y)), asfloat(uint4(asuint(fxo_ssa_1588_0).z, asuint(fxo_ssa_1588_0).z, asuint(fxo_ssa_1588_0).w, asuint(fxo_ssa_1588_0).y)), (-asfloat(uint4(asuint(fxo_ssa_1741_0).x, asuint(fxo_ssa_1741_0).x, asuint(fxo_ssa_1741_0).y, asuint(fxo_ssa_1741_0).z))));
        uint4 fxo_ssa_1748_0 = asuint((fxo_precise_1748));
        uint4 fxo_ssa_1758_0 = asuint((dot(asfloat(uint4(asuint(fxo_ssa_1680_0).z, asuint(fxo_ssa_1680_0).x, asuint(fxo_ssa_1680_0).z, asuint(fxo_ssa_1680_0).z)).xy, asfloat(uint4(asuint(fxo_ssa_1734_0).x, asuint(fxo_ssa_1734_0).y, asuint(fxo_ssa_1734_0).x, asuint(fxo_ssa_1734_0).x)).xy).xxxx));
        uint4 fxo_ssa_1765_0 = asuint((dot(asfloat(uint4(asuint(fxo_ssa_1680_0).x, asuint(fxo_ssa_1680_0).y, asuint(fxo_ssa_1680_0).z, asuint(fxo_ssa_1680_0).x)).xyz, asfloat(uint4(asuint(fxo_ssa_1748_0).y, asuint(fxo_ssa_1748_0).z, asuint(fxo_ssa_1748_0).w, asuint(fxo_ssa_1748_0).y)).xyz).xxxx));
        uint4 fxo_expr_105 = asuint(fxo_ssa_1673_0);
        uint4 fxo_expr_106 = uint4(fxo_expr_105.x, fxo_expr_105.x, fxo_expr_105.x, fxo_expr_105.x);
        bool4 fxo_expr_107 = ((0.0f).xxxx < asfloat(fxo_expr_106));
        float4 fxo_expr_108 = asfloat((fxo_expr_107) ? 0xffffffffu : 0u);
        uint4 fxo_ssa_1786_0 = asuint((dot(asfloat(uint4(asuint(fxo_ssa_1734_0).y, asuint(fxo_ssa_1734_0).x, asuint(fxo_ssa_1734_0).y, asuint(fxo_ssa_1734_0).y)).xy, asfloat(uint4(asuint(fxo_tmp_ssa_s134).x, asuint(fxo_tmp_ssa_s134).z, asuint(fxo_tmp_ssa_s134).x, asuint(fxo_tmp_ssa_s134).x)).xy).xxxx));
        uint4 fxo_ssa_1793_0 = asuint((dot(asfloat(uint4(asuint(fxo_ssa_1748_0).y, asuint(fxo_ssa_1748_0).z, asuint(fxo_ssa_1748_0).w, asuint(fxo_ssa_1748_0).y)).xyz, asfloat(uint4(asuint(fxo_tmp_ssa_s134).x, asuint(fxo_tmp_ssa_s134).y, asuint(fxo_tmp_ssa_s134).z, asuint(fxo_tmp_ssa_s134).x)).xyz).xxxx));
        uint4 fxo_expr_109 = uint4(fxo_ssa_1786_0.x, fxo_ssa_1793_0.y, fxo_ssa_1658_0.z, fxo_ssa_1786_0.x);
        float4 fxo_expr_110 = asfloat(fxo_expr_109);
        float4 fxo_expr_111 = dot(fxo_expr_110.xyz, fxo_expr_110.xyz).xxxx;
        uint4 fxo_ssa_1807_0 = asuint((rsqrt(asfloat(uint4(asuint(fxo_expr_111).x, asuint(fxo_expr_111).x, asuint(fxo_expr_111).x, asuint(fxo_expr_111).x)))));
        precise float4 fxo_precise_1812 = (asfloat(uint4(fxo_ssa_1807_0.x, fxo_ssa_1807_0.x, fxo_ssa_1807_0.x, fxo_ssa_1807_0.x)) * asfloat(uint4(fxo_ssa_1786_0.x, fxo_ssa_1786_0.x, fxo_ssa_1793_0.y, fxo_ssa_1786_0.x)));
        uint4 fxo_ssa_1812_0 = asuint((fxo_precise_1812));
        precise float4 fxo_precise_1819 = (asfloat(uint4(asuint(fxo_tmp_ssa_s78).y, asuint(fxo_tmp_ssa_s78).y, asuint(fxo_tmp_ssa_s78).y, asuint(fxo_tmp_ssa_s78).y)) * asfloat(uint4(asuint(fxo_ssa_1812_0).y, asuint(fxo_ssa_1812_0).y, asuint(fxo_ssa_1812_0).z, asuint(fxo_ssa_1812_0).y)));
        uint4 fxo_ssa_1819_0 = asuint((fxo_precise_1819));
        precise float4 fxo_precise_1826 = (asfloat(uint4(asuint(fxo_ssa_1819_0).y, asuint(fxo_ssa_1819_0).z, asuint(fxo_ssa_1819_0).y, asuint(fxo_ssa_1819_0).y)) * float4(asfloat(g_framesXY), g_arrayLength, g_parallax, g_UVscale).zzzz);
        uint4 fxo_ssa_1826_0 = asuint((fxo_precise_1826));
        uint fxo_expr_112 = fxo_ssa_1758_0.z;
        uint4 fxo_expr_113 = uint4(fxo_expr_112, fxo_ssa_1765_0.w, fxo_expr_112, fxo_expr_112);
        uint4 fxo_expr_114 = asuint(fxo_expr_108);
        uint4 fxo_expr_115 = uint4(fxo_expr_114.x, fxo_expr_114.x, fxo_expr_114.x, fxo_expr_114.x);
        uint4 fxo_expr_116 = (fxo_expr_113 & fxo_expr_115);
        precise float4 fxo_precise_1834 = mad(asfloat(uint4(fxo_expr_116.x, fxo_expr_116.x, fxo_expr_116.y, fxo_expr_116.x)), asfloat(uint4(asuint(fxo_tmp_ssa_s83).x, asuint(fxo_tmp_ssa_s83).x, asuint(fxo_tmp_ssa_s83).x, asuint(fxo_tmp_ssa_s83).x)), float4(0.0f, 0.5f, 0.5f, 0.0f));
        uint4 fxo_ssa_1834_0 = asuint((fxo_precise_1834));
        precise float4 fxo_precise_1846 = mad(asfloat(uint4(asuint(fxo_ssa_1834_0).y, asuint(fxo_ssa_1834_0).y, asuint(fxo_ssa_1834_0).y, asuint(fxo_ssa_1834_0).z)), asfloat(uint4(asuint(fxo_tmp_ssa_s78).y, asuint(fxo_tmp_ssa_s78).y, asuint(fxo_tmp_ssa_s78).y, asuint(fxo_tmp_ssa_s78).y)), asfloat(uint4(asuint(fxo_tmp_ssa_s160).z, asuint(fxo_tmp_ssa_s160).z, asuint(fxo_tmp_ssa_s160).z, asuint(fxo_tmp_ssa_s160).w)));
        uint4 fxo_ssa_1846_0 = asuint((fxo_precise_1846));
        uint4 fxo_tmp_ssa_s252 = asuint((float4(asfloat(2147483648u), asfloat(2147483648u), 0.0f, 0.0f)));
        uint4 fxo_tmp_ssa_s253 = asuint(((-float4(g_uvOffset.x, g_uvOffset.y, g_shadowBias, asfloat((g_useArraySlicesDistibution) ? 0xffffffffu : 0u)).xxxy)));
        precise float4 fxo_precise_1870 = (asfloat(uint4(asuint(fxo_ssa_1826_0).x, asuint(fxo_ssa_1826_0).y, asuint(fxo_ssa_1846_0).z, asuint(fxo_ssa_1846_0).w)) + asfloat(uint4(fxo_tmp_ssa_s252.x, fxo_tmp_ssa_s252.y, fxo_tmp_ssa_s253.z, fxo_tmp_ssa_s253.w)));
        o2.xyzw = (fxo_precise_1870).xyzw;
        uint4 fxo_tmp_ssa_s514 = asuint((frac(asfloat(uint4(asuint(fxo_tmp_ssa_s156).x, asuint(fxo_tmp_ssa_s156).x, asuint(fxo_tmp_ssa_s156).y, asuint(fxo_tmp_ssa_s156).x)))));
        precise float4 fxo_tmp_precise_s515 = ((-asfloat(uint4(fxo_tmp_ssa_s514.z, fxo_tmp_ssa_s514.z, fxo_tmp_ssa_s514.z, fxo_tmp_ssa_s514.z))) + asfloat(uint4(fxo_tmp_ssa_s514.y, fxo_tmp_ssa_s514.y, fxo_tmp_ssa_s514.y, fxo_tmp_ssa_s514.y)));
        uint4 fxo_tmp_ssa_s516 = asuint((fxo_tmp_precise_s515));
        uint4 fxo_tmp_ssa_s517 = asuint((ceil(asfloat(uint4(asuint(fxo_tmp_ssa_s516).x, asuint(fxo_tmp_ssa_s516).x, asuint(fxo_tmp_ssa_s516).x, asuint(fxo_tmp_ssa_s516).x)))));
        precise float4 fxo_tmp_precise_s518 = mad(asfloat(uint4(fxo_tmp_ssa_s517.x, fxo_tmp_ssa_s517.x, fxo_tmp_ssa_s517.x, fxo_tmp_ssa_s517.x)), float4(0.0f, 1.0f, -1.0f, 0.0f), float4(0.0f, 0.0f, 1.0f, 0.0f));
        uint4 fxo_tmp_ssa_s519 = asuint((fxo_tmp_precise_s518));
        precise float4 fxo_tmp_precise_s520 = (asfloat(uint4(fxo_tmp_ssa_s157.z, fxo_tmp_ssa_s157.w, fxo_tmp_ssa_s157.z, fxo_tmp_ssa_s157.z)) + asfloat(uint4(asuint(fxo_tmp_ssa_s519).z, asuint(fxo_tmp_ssa_s519).y, asuint(fxo_tmp_ssa_s519).z, asuint(fxo_tmp_ssa_s519).z)));
        uint4 fxo_tmp_ssa_s521 = asuint((fxo_tmp_precise_s520));
        precise float4 fxo_tmp_precise_s522 = (asfloat(uint4(asuint(fxo_tmp_ssa_s81).w, asuint(fxo_tmp_ssa_s81).w, asuint(fxo_tmp_ssa_s81).w, asuint(fxo_tmp_ssa_s81).w)) * asfloat(uint4(asuint(fxo_tmp_ssa_s521).x, asuint(fxo_tmp_ssa_s521).y, asuint(fxo_tmp_ssa_s521).x, asuint(fxo_tmp_ssa_s521).x)));
        uint4 fxo_tmp_ssa_s523 = asuint((fxo_tmp_precise_s522));
        precise float4 fxo_tmp_precise_s524 = mad(asfloat(uint4(asuint(fxo_tmp_ssa_s523).x, asuint(fxo_tmp_ssa_s523).y, asuint(fxo_tmp_ssa_s523).x, asuint(fxo_tmp_ssa_s523).x)), float4(2.0f, 2.0f, 0.0f, 0.0f), float4(-1.0f, -1.0f, 0.0f, 0.0f));
        uint4 fxo_tmp_ssa_s525 = asuint((fxo_tmp_precise_s524));
        uint4 fxo_tmp_expr_s526 = asuint(fxo_tmp_ssa_s525);
        uint4 fxo_tmp_expr_s527 = uint4(fxo_tmp_expr_s526.x, fxo_tmp_expr_s526.y, fxo_tmp_expr_s526.x, fxo_tmp_expr_s526.x);
        precise float4 fxo_tmp_expr_s528 = dot(float4(1.0f, 1.0f, 0.0f, 0.0f).xy, abs(asfloat(fxo_tmp_expr_s527)).xy).xxxx;
        precise float4 fxo_tmp_precise_s529 = ((-asfloat(uint4(asuint(fxo_tmp_expr_s528).x, asuint(fxo_tmp_expr_s528).x, asuint(fxo_tmp_expr_s528).x, asuint(fxo_tmp_expr_s528).x))) + (1.0f).xxxx);
        uint4 fxo_tmp_ssa_s530 = asuint((fxo_tmp_precise_s529));
        precise float4 fxo_tmp_precise_s531 = ((-abs(asfloat(uint4(asuint(fxo_tmp_ssa_s525).y, asuint(fxo_tmp_ssa_s525).y, asuint(fxo_tmp_ssa_s525).y, asuint(fxo_tmp_ssa_s525).x)))) + float4(0.0f, 0.0f, 1.0f, 1.0f));
        uint4 fxo_tmp_ssa_s532 = asuint((fxo_tmp_precise_s531));
        uint4 fxo_tmp_ssa_s533 = asuint((asfloat(((asfloat(uint4(asuint(fxo_tmp_ssa_s525).x, asuint(fxo_tmp_ssa_s525).y, asuint(fxo_tmp_ssa_s525).x, asuint(fxo_tmp_ssa_s525).x)) >= float4(0.0f, 0.0f, 0.0f, 0.0f))) ? 0xffffffffu : 0u)));
        uint fxo_tmp_expr_s534 = fxo_tmp_ssa_s533.x;
        uint4 fxo_tmp_expr_s535 = uint4(fxo_tmp_expr_s534, fxo_tmp_ssa_s533.y, fxo_tmp_expr_s534, fxo_tmp_expr_s534);
        precise float4 fxo_tmp_expr_s536 = (asuint(asfloat(fxo_tmp_expr_s535)) != 0u ? float4(1.0f, 1.0f, 0.0f, 0.0f) : float4(-1.0f, -1.0f, 0.0f, 0.0f));
        precise float4 fxo_tmp_precise_s537 = (asfloat(uint4(asuint(fxo_tmp_ssa_s532).z, asuint(fxo_tmp_ssa_s532).z, asuint(fxo_tmp_ssa_s532).z, asuint(fxo_tmp_ssa_s532).w)) * asfloat(uint4(asuint(fxo_tmp_expr_s536).x, asuint(fxo_tmp_expr_s536).x, asuint(fxo_tmp_expr_s536).x, asuint(fxo_tmp_expr_s536).y)));
        uint4 fxo_tmp_ssa_s538 = asuint((fxo_tmp_precise_s537));
        uint4 fxo_tmp_expr_s539 = asuint(fxo_tmp_ssa_s530);
        uint4 fxo_tmp_expr_s540 = uint4(fxo_tmp_expr_s539.x, fxo_tmp_expr_s539.x, fxo_tmp_expr_s539.x, fxo_tmp_expr_s539.x);
        bool4 fxo_tmp_expr_s541 = ((0.0f).xxxx >= asfloat(fxo_tmp_expr_s540));
        float4 fxo_tmp_expr_s542 = asfloat((fxo_tmp_expr_s541) ? 0xffffffffu : 0u);
        uint4 fxo_tmp_ssa_s543 = asuint((asuint(asfloat(uint4(asuint(fxo_tmp_expr_s542).x, asuint(fxo_tmp_expr_s542).x, asuint(fxo_tmp_expr_s542).x, asuint(fxo_tmp_expr_s542).x))) != 0u ? asfloat(uint4(asuint(fxo_tmp_ssa_s538).z, asuint(fxo_tmp_ssa_s538).z, asuint(fxo_tmp_ssa_s538).w, asuint(fxo_tmp_ssa_s538).z)) : asfloat(uint4(asuint(fxo_tmp_ssa_s525).x, asuint(fxo_tmp_ssa_s525).x, asuint(fxo_tmp_ssa_s525).y, asuint(fxo_tmp_ssa_s525).x))));
        uint4 fxo_tmp_expr_s544 = uint4(asuint(fxo_tmp_ssa_s530).x, fxo_tmp_ssa_s543.y, fxo_tmp_ssa_s543.z, asuint(fxo_tmp_ssa_s530).x);
        float4 fxo_tmp_expr_s545 = asfloat(fxo_tmp_expr_s544);
        float4 fxo_tmp_expr_s546 = dot(fxo_tmp_expr_s545.xyz, fxo_tmp_expr_s545.xyz).xxxx;
        uint4 fxo_tmp_ssa_s547 = asuint((rsqrt(asfloat(uint4(asuint(fxo_tmp_expr_s546).x, asuint(fxo_tmp_expr_s546).x, asuint(fxo_tmp_expr_s546).x, asuint(fxo_tmp_expr_s546).x)))));
        precise float4 fxo_tmp_precise_s548 = (asfloat(uint4(fxo_tmp_ssa_s547.x, fxo_tmp_ssa_s547.x, fxo_tmp_ssa_s547.x, fxo_tmp_ssa_s547.x)) * asfloat(uint4(asuint(fxo_tmp_ssa_s530).x, fxo_tmp_ssa_s543.y, fxo_tmp_ssa_s543.z, asuint(fxo_tmp_ssa_s530).x)));
        uint4 fxo_tmp_ssa_s549 = asuint((fxo_tmp_precise_s548));
        uint4 fxo_tmp_ssa_s550 = asuint((dot(asfloat(uint4(asuint(fxo_tmp_ssa_s134).y, asuint(fxo_tmp_ssa_s134).z, asuint(fxo_tmp_ssa_s134).x, asuint(fxo_tmp_ssa_s134).y)).xyz, asfloat(uint4(asuint(fxo_tmp_ssa_s549).x, asuint(fxo_tmp_ssa_s549).y, asuint(fxo_tmp_ssa_s549).z, asuint(fxo_tmp_ssa_s549).x)).xyz).xxxx));
        uint4 fxo_tmp_ssa_s551 = asuint((dot((-asfloat(uint4(asuint(fxo_tmp_ssa_s201).y, asuint(fxo_tmp_ssa_s201).z, asuint(fxo_tmp_ssa_s201).x, asuint(fxo_tmp_ssa_s201).y))).xyz, asfloat(uint4(asuint(fxo_tmp_ssa_s549).x, asuint(fxo_tmp_ssa_s549).y, asuint(fxo_tmp_ssa_s549).z, asuint(fxo_tmp_ssa_s549).x)).xyz).xxxx));
        precise float4 fxo_tmp_precise_s552 = (asfloat(uint4(fxo_tmp_ssa_s551.x, fxo_tmp_ssa_s551.x, fxo_tmp_ssa_s551.x, fxo_tmp_ssa_s551.x)) / asfloat(uint4(fxo_tmp_ssa_s550.z, fxo_tmp_ssa_s550.z, fxo_tmp_ssa_s550.z, fxo_tmp_ssa_s550.z)));
        uint4 fxo_tmp_ssa_s553 = asuint((fxo_tmp_precise_s552));
        precise float4 fxo_tmp_precise_s554 = mad(asfloat(uint4(asuint(fxo_tmp_ssa_s134).x, asuint(fxo_tmp_ssa_s134).y, asuint(fxo_tmp_ssa_s134).z, asuint(fxo_tmp_ssa_s134).x)), asfloat(uint4(asuint(fxo_tmp_ssa_s553).x, asuint(fxo_tmp_ssa_s553).x, asuint(fxo_tmp_ssa_s553).x, asuint(fxo_tmp_ssa_s553).x)), asfloat(uint4(asuint(fxo_tmp_ssa_s201).x, asuint(fxo_tmp_ssa_s201).y, asuint(fxo_tmp_ssa_s201).z, asuint(fxo_tmp_ssa_s201).x)));
        uint4 fxo_tmp_ssa_s555 = asuint((fxo_tmp_precise_s554));
        precise float4 fxo_tmp_precise_s556 = (asfloat(uint4(asuint(fxo_tmp_ssa_s549).z, asuint(fxo_tmp_ssa_s549).x, asuint(fxo_tmp_ssa_s549).y, asuint(fxo_tmp_ssa_s549).z)) * float4(1.0f, 0.0f, 0.0f, 0.0f));
        uint4 fxo_tmp_ssa_s557 = asuint((fxo_tmp_precise_s556));
        precise float4 fxo_tmp_precise_s558 = mad(asfloat(uint4(asuint(fxo_tmp_ssa_s549).x, asuint(fxo_tmp_ssa_s549).y, asuint(fxo_tmp_ssa_s549).z, asuint(fxo_tmp_ssa_s549).x)), float4(0.0f, 1.0f, 0.0f, 0.0f), (-asfloat(uint4(asuint(fxo_tmp_ssa_s557).x, asuint(fxo_tmp_ssa_s557).y, asuint(fxo_tmp_ssa_s557).z, asuint(fxo_tmp_ssa_s557).x))));
        uint4 fxo_tmp_ssa_s559 = asuint((fxo_tmp_precise_s558));
        precise float4 fxo_tmp_precise_s560 = (asfloat(uint4(asuint(fxo_tmp_ssa_s559).x, asuint(fxo_tmp_ssa_s559).y, asuint(fxo_tmp_ssa_s559).z, asuint(fxo_tmp_ssa_s559).x)) + float4(0.0f, -0.001f, 0.0f, 0.0f));
        uint4 fxo_tmp_ssa_s561 = asuint((fxo_tmp_precise_s560));
        uint4 fxo_tmp_expr_s562 = asuint(fxo_tmp_ssa_s561);
        uint4 fxo_tmp_expr_s563 = uint4(fxo_tmp_expr_s562.x, fxo_tmp_expr_s562.y, fxo_tmp_expr_s562.x, fxo_tmp_expr_s562.x);
        float4 fxo_tmp_expr_s564 = asfloat(fxo_tmp_expr_s563);
        float4 fxo_tmp_expr_s565 = dot(fxo_tmp_expr_s564.xy, fxo_tmp_expr_s564.xy).xxxx;
        uint4 fxo_tmp_ssa_s566 = asuint((rsqrt(asfloat(uint4(asuint(fxo_tmp_expr_s565).w, asuint(fxo_tmp_expr_s565).w, asuint(fxo_tmp_expr_s565).w, asuint(fxo_tmp_expr_s565).w)))));
        precise float4 fxo_tmp_precise_s567 = (asfloat(uint4(fxo_tmp_ssa_s566.w, fxo_tmp_ssa_s566.w, fxo_tmp_ssa_s566.w, fxo_tmp_ssa_s566.w)) * asfloat(uint4(asuint(fxo_tmp_ssa_s561).x, asuint(fxo_tmp_ssa_s561).y, asuint(fxo_tmp_ssa_s561).z, asuint(fxo_tmp_ssa_s561).x)));
        uint4 fxo_tmp_ssa_s568 = asuint((fxo_tmp_precise_s567));
        precise float4 fxo_tmp_precise_s569 = (asfloat(uint4(asuint(fxo_tmp_ssa_s549).x, asuint(fxo_tmp_ssa_s549).y, asuint(fxo_tmp_ssa_s549).z, asuint(fxo_tmp_ssa_s549).x)) * asfloat(uint4(asuint(fxo_tmp_ssa_s568).x, asuint(fxo_tmp_ssa_s568).y, asuint(fxo_tmp_ssa_s568).z, asuint(fxo_tmp_ssa_s568).x)));
        uint4 fxo_tmp_ssa_s570 = asuint((fxo_tmp_precise_s569));
        precise float4 fxo_tmp_precise_s571 = mad(asfloat(uint4(asuint(fxo_tmp_ssa_s568).z, asuint(fxo_tmp_ssa_s568).x, asuint(fxo_tmp_ssa_s568).y, asuint(fxo_tmp_ssa_s568).z)), asfloat(uint4(asuint(fxo_tmp_ssa_s549).y, asuint(fxo_tmp_ssa_s549).z, asuint(fxo_tmp_ssa_s549).x, asuint(fxo_tmp_ssa_s549).y)), (-asfloat(uint4(asuint(fxo_tmp_ssa_s570).x, asuint(fxo_tmp_ssa_s570).y, asuint(fxo_tmp_ssa_s570).z, asuint(fxo_tmp_ssa_s570).x))));
        uint4 fxo_tmp_ssa_s572 = asuint((fxo_tmp_precise_s571));
        uint4 fxo_tmp_ssa_s573 = asuint((dot(asfloat(uint4(asuint(fxo_tmp_ssa_s555).z, asuint(fxo_tmp_ssa_s555).x, asuint(fxo_tmp_ssa_s555).z, asuint(fxo_tmp_ssa_s555).z)).xy, asfloat(uint4(asuint(fxo_tmp_ssa_s568).x, asuint(fxo_tmp_ssa_s568).y, asuint(fxo_tmp_ssa_s568).x, asuint(fxo_tmp_ssa_s568).x)).xy).xxxx));
        uint4 fxo_tmp_ssa_s574 = asuint((dot(asfloat(uint4(asuint(fxo_tmp_ssa_s555).x, asuint(fxo_tmp_ssa_s555).y, asuint(fxo_tmp_ssa_s555).z, asuint(fxo_tmp_ssa_s555).x)).xyz, asfloat(uint4(asuint(fxo_tmp_ssa_s572).x, asuint(fxo_tmp_ssa_s572).y, asuint(fxo_tmp_ssa_s572).z, asuint(fxo_tmp_ssa_s572).x)).xyz).xxxx));
        uint4 fxo_tmp_expr_s575 = asuint(fxo_tmp_ssa_s553);
        uint4 fxo_tmp_expr_s576 = uint4(fxo_tmp_expr_s575.x, fxo_tmp_expr_s575.x, fxo_tmp_expr_s575.x, fxo_tmp_expr_s575.x);
        bool4 fxo_tmp_expr_s577 = ((0.0f).xxxx < asfloat(fxo_tmp_expr_s576));
        float4 fxo_tmp_expr_s578 = asfloat((fxo_tmp_expr_s577) ? 0xffffffffu : 0u);
        uint4 fxo_tmp_ssa_s579 = asuint((dot(asfloat(uint4(asuint(fxo_tmp_ssa_s568).y, asuint(fxo_tmp_ssa_s568).x, asuint(fxo_tmp_ssa_s568).y, asuint(fxo_tmp_ssa_s568).y)).xy, asfloat(uint4(asuint(fxo_tmp_ssa_s134).x, asuint(fxo_tmp_ssa_s134).z, asuint(fxo_tmp_ssa_s134).x, asuint(fxo_tmp_ssa_s134).x)).xy).xxxx));
        uint4 fxo_tmp_ssa_s580 = asuint((dot(asfloat(uint4(asuint(fxo_tmp_ssa_s572).x, asuint(fxo_tmp_ssa_s572).y, asuint(fxo_tmp_ssa_s572).z, asuint(fxo_tmp_ssa_s572).x)).xyz, asfloat(uint4(asuint(fxo_tmp_ssa_s134).x, asuint(fxo_tmp_ssa_s134).y, asuint(fxo_tmp_ssa_s134).z, asuint(fxo_tmp_ssa_s134).x)).xyz).xxxx));
        uint4 fxo_tmp_expr_s581 = uint4(fxo_tmp_ssa_s579.x, fxo_tmp_ssa_s580.y, fxo_tmp_ssa_s550.z, fxo_tmp_ssa_s579.x);
        float4 fxo_tmp_expr_s582 = asfloat(fxo_tmp_expr_s581);
        float4 fxo_tmp_expr_s583 = dot(fxo_tmp_expr_s582.xyz, fxo_tmp_expr_s582.xyz).xxxx;
        uint4 fxo_tmp_ssa_s584 = asuint((rsqrt(asfloat(uint4(asuint(fxo_tmp_expr_s583).x, asuint(fxo_tmp_expr_s583).x, asuint(fxo_tmp_expr_s583).x, asuint(fxo_tmp_expr_s583).x)))));
        precise float4 fxo_tmp_precise_s585 = (asfloat(uint4(fxo_tmp_ssa_s584.x, fxo_tmp_ssa_s584.x, fxo_tmp_ssa_s584.x, fxo_tmp_ssa_s584.x)) * asfloat(uint4(fxo_tmp_ssa_s579.x, fxo_tmp_ssa_s580.y, fxo_tmp_ssa_s579.x, fxo_tmp_ssa_s579.x)));
        uint4 fxo_tmp_ssa_s586 = asuint((fxo_tmp_precise_s585));
        precise float4 fxo_tmp_precise_s587 = (asfloat(uint4(asuint(fxo_tmp_ssa_s78).y, asuint(fxo_tmp_ssa_s78).y, asuint(fxo_tmp_ssa_s78).y, asuint(fxo_tmp_ssa_s78).y)) * asfloat(uint4(asuint(fxo_tmp_ssa_s586).x, asuint(fxo_tmp_ssa_s586).y, asuint(fxo_tmp_ssa_s586).x, asuint(fxo_tmp_ssa_s586).x)));
        uint4 fxo_tmp_ssa_s588 = asuint((fxo_tmp_precise_s587));
        precise float4 fxo_tmp_precise_s589 = (asfloat(uint4(asuint(fxo_tmp_ssa_s588).x, asuint(fxo_tmp_ssa_s588).y, asuint(fxo_tmp_ssa_s588).x, asuint(fxo_tmp_ssa_s588).x)) * float4(asfloat(g_framesXY), g_arrayLength, g_parallax, g_UVscale).zzzz);
        uint4 fxo_tmp_ssa_s590 = asuint((fxo_tmp_precise_s589));
        uint fxo_tmp_expr_s591 = fxo_tmp_ssa_s573.z;
        uint4 fxo_tmp_expr_s592 = uint4(fxo_tmp_expr_s591, fxo_tmp_ssa_s574.w, fxo_tmp_expr_s591, fxo_tmp_expr_s591);
        uint4 fxo_tmp_expr_s593 = asuint(fxo_tmp_expr_s578);
        uint4 fxo_tmp_expr_s594 = uint4(fxo_tmp_expr_s593.x, fxo_tmp_expr_s593.x, fxo_tmp_expr_s593.x, fxo_tmp_expr_s593.x);
        uint4 fxo_tmp_expr_s595 = (fxo_tmp_expr_s592 & fxo_tmp_expr_s594);
        precise float4 fxo_tmp_precise_s596 = mad(asfloat(uint4(fxo_tmp_expr_s595.x, fxo_tmp_expr_s595.y, fxo_tmp_expr_s595.x, fxo_tmp_expr_s595.x)), asfloat(uint4(asuint(fxo_tmp_ssa_s83).x, asuint(fxo_tmp_ssa_s83).x, asuint(fxo_tmp_ssa_s83).x, asuint(fxo_tmp_ssa_s83).x)), float4(0.5f, 0.5f, 0.0f, 0.0f));
        uint4 fxo_tmp_ssa_s597 = asuint((fxo_tmp_precise_s596));
        precise float4 fxo_tmp_precise_s598 = mad(asfloat(uint4(asuint(fxo_tmp_ssa_s519).y, asuint(fxo_tmp_ssa_s519).y, asuint(fxo_tmp_ssa_s519).z, asuint(fxo_tmp_ssa_s519).y)), asfloat(uint4(asuint(fxo_tmp_ssa_s78).y, asuint(fxo_tmp_ssa_s78).y, asuint(fxo_tmp_ssa_s78).y, asuint(fxo_tmp_ssa_s78).y)), asfloat(uint4(asuint(fxo_tmp_ssa_s160).z, asuint(fxo_tmp_ssa_s160).z, asuint(fxo_tmp_ssa_s160).w, asuint(fxo_tmp_ssa_s160).z)));
        uint4 fxo_tmp_ssa_s599 = asuint((fxo_tmp_precise_s598));
        precise float4 fxo_tmp_precise_s600 = mad(asfloat(uint4(asuint(fxo_tmp_ssa_s597).x, asuint(fxo_tmp_ssa_s597).x, asuint(fxo_tmp_ssa_s597).x, asuint(fxo_tmp_ssa_s597).y)), asfloat(uint4(asuint(fxo_tmp_ssa_s78).y, asuint(fxo_tmp_ssa_s78).y, asuint(fxo_tmp_ssa_s78).y, asuint(fxo_tmp_ssa_s78).y)), asfloat(uint4(asuint(fxo_tmp_ssa_s599).y, asuint(fxo_tmp_ssa_s599).y, asuint(fxo_tmp_ssa_s599).y, asuint(fxo_tmp_ssa_s599).z)));
        uint4 fxo_tmp_ssa_s601 = asuint((fxo_tmp_precise_s600));
        precise float4 fxo_tmp_precise_s602 = (asfloat(uint4(fxo_tmp_ssa_s252.x, fxo_tmp_ssa_s252.y, fxo_tmp_ssa_s253.z, fxo_tmp_ssa_s253.w)) + asfloat(uint4(asuint(fxo_tmp_ssa_s590).x, asuint(fxo_tmp_ssa_s590).y, asuint(fxo_tmp_ssa_s601).z, asuint(fxo_tmp_ssa_s601).w)));
        o3.xyzw = (fxo_tmp_precise_s602).xyzw;
        precise float4 fxo_tmp_precise_s603 = (asfloat(uint4(fxo_tmp_ssa_s157.z, fxo_tmp_ssa_s157.z, fxo_tmp_ssa_s157.w, fxo_tmp_ssa_s157.z)) + float4(0.0f, 1.0f, 1.0f, 0.0f));
        uint4 fxo_tmp_ssa_s604 = asuint((fxo_tmp_precise_s603));
        precise float4 fxo_tmp_precise_s605 = (asfloat(uint4(asuint(fxo_tmp_ssa_s81).w, asuint(fxo_tmp_ssa_s81).w, asuint(fxo_tmp_ssa_s81).w, asuint(fxo_tmp_ssa_s81).w)) * asfloat(uint4(asuint(fxo_tmp_ssa_s604).y, asuint(fxo_tmp_ssa_s604).y, asuint(fxo_tmp_ssa_s604).y, asuint(fxo_tmp_ssa_s604).z)));
        uint4 fxo_tmp_ssa_s606 = asuint((fxo_tmp_precise_s605));
        precise float4 fxo_tmp_precise_s607 = mad(asfloat(uint4(asuint(fxo_tmp_ssa_s606).x, asuint(fxo_tmp_ssa_s606).x, asuint(fxo_tmp_ssa_s606).x, asuint(fxo_tmp_ssa_s606).w)), float4(2.0f, 0.0f, 0.0f, 2.0f), float4(-1.0f, 0.0f, 0.0f, -1.0f));
        uint4 fxo_tmp_ssa_s608 = asuint((fxo_tmp_precise_s607));
        uint4 fxo_tmp_expr_s609 = asuint(fxo_tmp_ssa_s608);
        uint4 fxo_tmp_expr_s610 = uint4(fxo_tmp_expr_s609.x, fxo_tmp_expr_s609.w, fxo_tmp_expr_s609.x, fxo_tmp_expr_s609.x);
        precise float4 fxo_tmp_expr_s611 = dot(float4(1.0f, 1.0f, 0.0f, 0.0f).xy, abs(asfloat(fxo_tmp_expr_s610)).xy).xxxx;
        precise float4 fxo_tmp_precise_s612 = ((-asfloat(uint4(asuint(fxo_tmp_expr_s611).w, asuint(fxo_tmp_expr_s611).w, asuint(fxo_tmp_expr_s611).w, asuint(fxo_tmp_expr_s611).w))) + (1.0f).xxxx);
        uint4 fxo_tmp_ssa_s613 = asuint((fxo_tmp_precise_s612));
        precise float4 fxo_tmp_precise_s614 = ((-abs(asfloat(uint4(asuint(fxo_tmp_ssa_s608).w, asuint(fxo_tmp_ssa_s608).w, asuint(fxo_tmp_ssa_s608).x, asuint(fxo_tmp_ssa_s608).w)))) + float4(0.0f, 1.0f, 1.0f, 0.0f));
        uint4 fxo_tmp_ssa_s615 = asuint((fxo_tmp_precise_s614));
        uint4 fxo_tmp_ssa_s616 = asuint((asfloat(((asfloat(uint4(asuint(fxo_tmp_ssa_s608).x, asuint(fxo_tmp_ssa_s608).w, asuint(fxo_tmp_ssa_s608).x, asuint(fxo_tmp_ssa_s608).x)) >= float4(0.0f, 0.0f, 0.0f, 0.0f))) ? 0xffffffffu : 0u)));
        uint fxo_tmp_expr_s617 = fxo_tmp_ssa_s616.x;
        uint4 fxo_tmp_expr_s618 = uint4(fxo_tmp_expr_s617, fxo_tmp_ssa_s616.y, fxo_tmp_expr_s617, fxo_tmp_expr_s617);
        precise float4 fxo_tmp_expr_s619 = (asuint(asfloat(fxo_tmp_expr_s618)) != 0u ? float4(1.0f, 1.0f, 0.0f, 0.0f) : float4(-1.0f, -1.0f, 0.0f, 0.0f));
        precise float4 fxo_tmp_precise_s620 = (asfloat(uint4(asuint(fxo_tmp_ssa_s615).y, asuint(fxo_tmp_ssa_s615).y, asuint(fxo_tmp_ssa_s615).z, asuint(fxo_tmp_ssa_s615).y)) * asfloat(uint4(asuint(fxo_tmp_expr_s619).x, asuint(fxo_tmp_expr_s619).x, asuint(fxo_tmp_expr_s619).y, asuint(fxo_tmp_expr_s619).x)));
        uint4 fxo_tmp_ssa_s621 = asuint((fxo_tmp_precise_s620));
        uint4 fxo_tmp_expr_s622 = asuint(fxo_tmp_ssa_s613);
        uint4 fxo_tmp_expr_s623 = uint4(fxo_tmp_expr_s622.x, fxo_tmp_expr_s622.x, fxo_tmp_expr_s622.x, fxo_tmp_expr_s622.x);
        bool4 fxo_tmp_expr_s624 = ((0.0f).xxxx >= asfloat(fxo_tmp_expr_s623));
        float4 fxo_tmp_expr_s625 = asfloat((fxo_tmp_expr_s624) ? 0xffffffffu : 0u);
        uint4 fxo_tmp_ssa_s626 = asuint((asuint(asfloat(uint4(asuint(fxo_tmp_expr_s625).w, asuint(fxo_tmp_expr_s625).w, asuint(fxo_tmp_expr_s625).w, asuint(fxo_tmp_expr_s625).w))) != 0u ? asfloat(uint4(asuint(fxo_tmp_ssa_s621).y, asuint(fxo_tmp_ssa_s621).y, asuint(fxo_tmp_ssa_s621).z, asuint(fxo_tmp_ssa_s621).y)) : asfloat(uint4(asuint(fxo_tmp_ssa_s608).x, asuint(fxo_tmp_ssa_s608).x, asuint(fxo_tmp_ssa_s608).w, asuint(fxo_tmp_ssa_s608).x))));
        uint4 fxo_tmp_expr_s627 = uint4(asuint(fxo_tmp_ssa_s613).x, fxo_tmp_ssa_s626.y, fxo_tmp_ssa_s626.z, asuint(fxo_tmp_ssa_s613).x);
        float4 fxo_tmp_expr_s628 = asfloat(fxo_tmp_expr_s627);
        float4 fxo_tmp_expr_s629 = dot(fxo_tmp_expr_s628.xyz, fxo_tmp_expr_s628.xyz).xxxx;
        uint4 fxo_tmp_ssa_s630 = asuint((rsqrt(asfloat(uint4(asuint(fxo_tmp_expr_s629).x, asuint(fxo_tmp_expr_s629).x, asuint(fxo_tmp_expr_s629).x, asuint(fxo_tmp_expr_s629).x)))));
        precise float4 fxo_tmp_precise_s631 = (asfloat(uint4(fxo_tmp_ssa_s630.x, fxo_tmp_ssa_s630.x, fxo_tmp_ssa_s630.x, fxo_tmp_ssa_s630.x)) * asfloat(uint4(asuint(fxo_tmp_ssa_s613).x, asuint(fxo_tmp_ssa_s613).x, fxo_tmp_ssa_s626.y, fxo_tmp_ssa_s626.z)));
        uint4 fxo_tmp_ssa_s632 = asuint((fxo_tmp_precise_s631));
        uint4 fxo_tmp_ssa_s633 = asuint((dot(asfloat(uint4(asuint(fxo_tmp_ssa_s134).y, asuint(fxo_tmp_ssa_s134).z, asuint(fxo_tmp_ssa_s134).x, asuint(fxo_tmp_ssa_s134).y)).xyz, asfloat(uint4(asuint(fxo_tmp_ssa_s632).y, asuint(fxo_tmp_ssa_s632).z, asuint(fxo_tmp_ssa_s632).w, asuint(fxo_tmp_ssa_s632).y)).xyz).xxxx));
        uint4 fxo_tmp_ssa_s634 = asuint((dot((-asfloat(uint4(asuint(fxo_tmp_ssa_s201).y, asuint(fxo_tmp_ssa_s201).z, asuint(fxo_tmp_ssa_s201).x, asuint(fxo_tmp_ssa_s201).y))).xyz, asfloat(uint4(asuint(fxo_tmp_ssa_s632).y, asuint(fxo_tmp_ssa_s632).z, asuint(fxo_tmp_ssa_s632).w, asuint(fxo_tmp_ssa_s632).y)).xyz).xxxx));
        precise float4 fxo_tmp_precise_s635 = (asfloat(uint4(fxo_tmp_ssa_s634.x, fxo_tmp_ssa_s634.x, fxo_tmp_ssa_s634.x, fxo_tmp_ssa_s634.x)) / asfloat(uint4(fxo_tmp_ssa_s633.z, fxo_tmp_ssa_s633.z, fxo_tmp_ssa_s633.z, fxo_tmp_ssa_s633.z)));
        uint4 fxo_tmp_ssa_s636 = asuint((fxo_tmp_precise_s635));
        precise float4 fxo_tmp_precise_s637 = mad(asfloat(uint4(asuint(fxo_tmp_ssa_s134).x, asuint(fxo_tmp_ssa_s134).y, asuint(fxo_tmp_ssa_s134).z, asuint(fxo_tmp_ssa_s134).x)), asfloat(uint4(asuint(fxo_tmp_ssa_s636).x, asuint(fxo_tmp_ssa_s636).x, asuint(fxo_tmp_ssa_s636).x, asuint(fxo_tmp_ssa_s636).x)), asfloat(uint4(asuint(fxo_tmp_ssa_s201).x, asuint(fxo_tmp_ssa_s201).y, asuint(fxo_tmp_ssa_s201).z, asuint(fxo_tmp_ssa_s201).x)));
        uint4 fxo_tmp_ssa_s638 = asuint((fxo_tmp_precise_s637));
        precise float4 fxo_tmp_precise_s639 = (asfloat(uint4(asuint(fxo_tmp_ssa_s632).w, asuint(fxo_tmp_ssa_s632).y, asuint(fxo_tmp_ssa_s632).z, asuint(fxo_tmp_ssa_s632).w)) * float4(1.0f, 0.0f, 0.0f, 0.0f));
        uint4 fxo_tmp_ssa_s640 = asuint((fxo_tmp_precise_s639));
        precise float4 fxo_tmp_precise_s641 = mad(asfloat(uint4(asuint(fxo_tmp_ssa_s632).y, asuint(fxo_tmp_ssa_s632).z, asuint(fxo_tmp_ssa_s632).w, asuint(fxo_tmp_ssa_s632).y)), float4(0.0f, 1.0f, 0.0f, 0.0f), (-asfloat(uint4(asuint(fxo_tmp_ssa_s640).x, asuint(fxo_tmp_ssa_s640).y, asuint(fxo_tmp_ssa_s640).z, asuint(fxo_tmp_ssa_s640).x))));
        uint4 fxo_tmp_ssa_s642 = asuint((fxo_tmp_precise_s641));
        precise float4 fxo_tmp_precise_s643 = (asfloat(uint4(asuint(fxo_tmp_ssa_s642).x, asuint(fxo_tmp_ssa_s642).y, asuint(fxo_tmp_ssa_s642).z, asuint(fxo_tmp_ssa_s642).x)) + float4(0.0f, -0.001f, 0.0f, 0.0f));
        uint4 fxo_tmp_ssa_s644 = asuint((fxo_tmp_precise_s643));
        uint4 fxo_tmp_expr_s645 = asuint(fxo_tmp_ssa_s644);
        uint4 fxo_tmp_expr_s646 = uint4(fxo_tmp_expr_s645.x, fxo_tmp_expr_s645.y, fxo_tmp_expr_s645.x, fxo_tmp_expr_s645.x);
        float4 fxo_tmp_expr_s647 = asfloat(fxo_tmp_expr_s646);
        float4 fxo_tmp_expr_s648 = dot(fxo_tmp_expr_s647.xy, fxo_tmp_expr_s647.xy).xxxx;
        uint4 fxo_tmp_ssa_s649 = asuint((rsqrt(asfloat(uint4(asuint(fxo_tmp_expr_s648).w, asuint(fxo_tmp_expr_s648).w, asuint(fxo_tmp_expr_s648).w, asuint(fxo_tmp_expr_s648).w)))));
        precise float4 fxo_tmp_precise_s650 = (asfloat(uint4(fxo_tmp_ssa_s649.w, fxo_tmp_ssa_s649.w, fxo_tmp_ssa_s649.w, fxo_tmp_ssa_s649.w)) * asfloat(uint4(asuint(fxo_tmp_ssa_s644).x, asuint(fxo_tmp_ssa_s644).y, asuint(fxo_tmp_ssa_s644).z, asuint(fxo_tmp_ssa_s644).x)));
        uint4 fxo_tmp_ssa_s651 = asuint((fxo_tmp_precise_s650));
        precise float4 fxo_tmp_precise_s652 = (asfloat(uint4(asuint(fxo_tmp_ssa_s632).y, asuint(fxo_tmp_ssa_s632).z, asuint(fxo_tmp_ssa_s632).w, asuint(fxo_tmp_ssa_s632).y)) * asfloat(uint4(asuint(fxo_tmp_ssa_s651).x, asuint(fxo_tmp_ssa_s651).y, asuint(fxo_tmp_ssa_s651).z, asuint(fxo_tmp_ssa_s651).x)));
        uint4 fxo_tmp_ssa_s653 = asuint((fxo_tmp_precise_s652));
        precise float4 fxo_tmp_precise_s654 = mad(asfloat(uint4(asuint(fxo_tmp_ssa_s651).z, asuint(fxo_tmp_ssa_s651).z, asuint(fxo_tmp_ssa_s651).x, asuint(fxo_tmp_ssa_s651).y)), asfloat(uint4(asuint(fxo_tmp_ssa_s632).z, asuint(fxo_tmp_ssa_s632).z, asuint(fxo_tmp_ssa_s632).w, asuint(fxo_tmp_ssa_s632).y)), (-asfloat(uint4(asuint(fxo_tmp_ssa_s653).x, asuint(fxo_tmp_ssa_s653).x, asuint(fxo_tmp_ssa_s653).y, asuint(fxo_tmp_ssa_s653).z))));
        uint4 fxo_tmp_ssa_s655 = asuint((fxo_tmp_precise_s654));
        uint4 fxo_tmp_ssa_s656 = asuint((dot(asfloat(uint4(asuint(fxo_tmp_ssa_s638).z, asuint(fxo_tmp_ssa_s638).x, asuint(fxo_tmp_ssa_s638).z, asuint(fxo_tmp_ssa_s638).z)).xy, asfloat(uint4(asuint(fxo_tmp_ssa_s651).x, asuint(fxo_tmp_ssa_s651).y, asuint(fxo_tmp_ssa_s651).x, asuint(fxo_tmp_ssa_s651).x)).xy).xxxx));
        uint4 fxo_tmp_ssa_s657 = asuint((dot(asfloat(uint4(asuint(fxo_tmp_ssa_s638).x, asuint(fxo_tmp_ssa_s638).y, asuint(fxo_tmp_ssa_s638).z, asuint(fxo_tmp_ssa_s638).x)).xyz, asfloat(uint4(asuint(fxo_tmp_ssa_s655).y, asuint(fxo_tmp_ssa_s655).z, asuint(fxo_tmp_ssa_s655).w, asuint(fxo_tmp_ssa_s655).y)).xyz).xxxx));
        uint4 fxo_tmp_expr_s658 = asuint(fxo_tmp_ssa_s636);
        uint4 fxo_tmp_expr_s659 = uint4(fxo_tmp_expr_s658.x, fxo_tmp_expr_s658.x, fxo_tmp_expr_s658.x, fxo_tmp_expr_s658.x);
        bool4 fxo_tmp_expr_s660 = ((0.0f).xxxx < asfloat(fxo_tmp_expr_s659));
        float4 fxo_tmp_expr_s661 = asfloat((fxo_tmp_expr_s660) ? 0xffffffffu : 0u);
        uint4 fxo_tmp_ssa_s662 = asuint((dot(asfloat(uint4(asuint(fxo_tmp_ssa_s651).y, asuint(fxo_tmp_ssa_s651).x, asuint(fxo_tmp_ssa_s651).y, asuint(fxo_tmp_ssa_s651).y)).xy, asfloat(uint4(asuint(fxo_tmp_ssa_s134).x, asuint(fxo_tmp_ssa_s134).z, asuint(fxo_tmp_ssa_s134).x, asuint(fxo_tmp_ssa_s134).x)).xy).xxxx));
        uint4 fxo_tmp_ssa_s663 = asuint((dot(asfloat(uint4(asuint(fxo_tmp_ssa_s655).y, asuint(fxo_tmp_ssa_s655).z, asuint(fxo_tmp_ssa_s655).w, asuint(fxo_tmp_ssa_s655).y)).xyz, asfloat(uint4(asuint(fxo_tmp_ssa_s134).x, asuint(fxo_tmp_ssa_s134).y, asuint(fxo_tmp_ssa_s134).z, asuint(fxo_tmp_ssa_s134).x)).xyz).xxxx));
        uint4 fxo_tmp_expr_s664 = uint4(fxo_tmp_ssa_s662.x, fxo_tmp_ssa_s663.y, fxo_tmp_ssa_s633.z, fxo_tmp_ssa_s662.x);
        float4 fxo_tmp_expr_s665 = asfloat(fxo_tmp_expr_s664);
        float4 fxo_tmp_expr_s666 = dot(fxo_tmp_expr_s665.xyz, fxo_tmp_expr_s665.xyz).xxxx;
        uint4 fxo_tmp_ssa_s667 = asuint((rsqrt(asfloat(uint4(asuint(fxo_tmp_expr_s666).w, asuint(fxo_tmp_expr_s666).w, asuint(fxo_tmp_expr_s666).w, asuint(fxo_tmp_expr_s666).w)))));
        precise float4 fxo_tmp_precise_s668 = (asfloat(uint4(fxo_tmp_ssa_s667.w, fxo_tmp_ssa_s667.w, fxo_tmp_ssa_s667.w, fxo_tmp_ssa_s667.w)) * asfloat(uint4(fxo_tmp_ssa_s662.x, fxo_tmp_ssa_s662.x, fxo_tmp_ssa_s663.y, fxo_tmp_ssa_s662.x)));
        uint4 fxo_tmp_ssa_s669 = asuint((fxo_tmp_precise_s668));
        precise float4 fxo_tmp_precise_s670 = (asfloat(uint4(asuint(fxo_tmp_ssa_s78).y, asuint(fxo_tmp_ssa_s78).y, asuint(fxo_tmp_ssa_s78).y, asuint(fxo_tmp_ssa_s78).y)) * asfloat(uint4(asuint(fxo_tmp_ssa_s669).y, asuint(fxo_tmp_ssa_s669).y, asuint(fxo_tmp_ssa_s669).z, asuint(fxo_tmp_ssa_s669).y)));
        uint4 fxo_tmp_ssa_s671 = asuint((fxo_tmp_precise_s670));
        precise float4 fxo_tmp_precise_s672 = (asfloat(uint4(asuint(fxo_tmp_ssa_s671).y, asuint(fxo_tmp_ssa_s671).z, asuint(fxo_tmp_ssa_s671).y, asuint(fxo_tmp_ssa_s671).y)) * float4(asfloat(g_framesXY), g_arrayLength, g_parallax, g_UVscale).zzzz);
        uint4 fxo_tmp_ssa_s673 = asuint((fxo_tmp_precise_s672));
        uint fxo_tmp_expr_s674 = fxo_tmp_ssa_s656.z;
        uint4 fxo_tmp_expr_s675 = uint4(fxo_tmp_expr_s674, fxo_tmp_expr_s674, fxo_tmp_expr_s674, fxo_tmp_ssa_s657.w);
        uint4 fxo_tmp_expr_s676 = asuint(fxo_tmp_expr_s661);
        uint4 fxo_tmp_expr_s677 = uint4(fxo_tmp_expr_s676.x, fxo_tmp_expr_s676.x, fxo_tmp_expr_s676.x, fxo_tmp_expr_s676.x);
        uint4 fxo_tmp_expr_s678 = (fxo_tmp_expr_s675 & fxo_tmp_expr_s677);
        precise float4 fxo_tmp_precise_s679 = mad(asfloat(uint4(fxo_tmp_expr_s678.x, fxo_tmp_expr_s678.x, fxo_tmp_expr_s678.x, fxo_tmp_expr_s678.w)), asfloat(uint4(asuint(fxo_tmp_ssa_s83).x, asuint(fxo_tmp_ssa_s83).x, asuint(fxo_tmp_ssa_s83).x, asuint(fxo_tmp_ssa_s83).x)), float4(0.5f, 0.0f, 0.0f, 0.5f));
        uint4 fxo_tmp_ssa_s680 = asuint((fxo_tmp_precise_s679));
        precise float4 fxo_tmp_precise_s422 = mad(asfloat(uint4(fxo_tmp_ssa_s157.w, fxo_tmp_ssa_s157.w, fxo_tmp_ssa_s157.w, fxo_tmp_ssa_s157.z)), asfloat(uint4(asuint(fxo_tmp_ssa_s78).y, asuint(fxo_tmp_ssa_s78).y, asuint(fxo_tmp_ssa_s78).y, asuint(fxo_tmp_ssa_s78).y)), asfloat(uint4(asuint(fxo_tmp_ssa_s78).y, asuint(fxo_tmp_ssa_s78).y, asuint(fxo_tmp_ssa_s78).y, asuint(fxo_tmp_ssa_s78).y)));
        uint4 fxo_tmp_ssa_s423 = asuint((fxo_tmp_precise_s422));
        precise float4 fxo_tmp_precise_s681 = mad(asfloat(uint4(asuint(fxo_tmp_ssa_s680).x, asuint(fxo_tmp_ssa_s680).x, asuint(fxo_tmp_ssa_s680).x, asuint(fxo_tmp_ssa_s680).w)), asfloat(uint4(asuint(fxo_tmp_ssa_s78).y, asuint(fxo_tmp_ssa_s78).y, asuint(fxo_tmp_ssa_s78).y, asuint(fxo_tmp_ssa_s78).y)), asfloat(uint4(asuint(fxo_tmp_ssa_s423).z, asuint(fxo_tmp_ssa_s423).z, asuint(fxo_tmp_ssa_s423).z, asuint(fxo_tmp_ssa_s423).w)));
        uint4 fxo_tmp_ssa_s682 = asuint((fxo_tmp_precise_s681));
        precise float4 fxo_tmp_precise_s683 = (asfloat(uint4(fxo_tmp_ssa_s252.x, fxo_tmp_ssa_s252.y, fxo_tmp_ssa_s253.z, fxo_tmp_ssa_s253.w)) + asfloat(uint4(asuint(fxo_tmp_ssa_s673).x, asuint(fxo_tmp_ssa_s673).y, asuint(fxo_tmp_ssa_s682).z, asuint(fxo_tmp_ssa_s682).w)));
        o4.xyzw = (fxo_tmp_precise_s683).xyzw;
        if (ShadowAlgo == 0) {
            precise float4 fxo_tmp_precise_s684 = (asfloat(uint4(r0.z, r0.z, r0.z, r0.z)) * asfloat(uint4(asuint(fxo_tmp_ssa_s120).y, asuint(fxo_tmp_ssa_s120).z, asuint(fxo_tmp_ssa_s120).y, asuint(fxo_tmp_ssa_s120).w)));
            uint4 fxo_tmp_ssa_s685 = asuint((fxo_tmp_precise_s684));
            uint4 fxo_tmp_ssa_s686 = ((uint4)((asuint(asuint(v1.xxxx)) >> (asuint(uint4(8u, 16u, 0u, 0u)) & 31u)) & ((0xffffffffu >> ((32u - min(asuint(uint4(8u, 8u, 0u, 0u)), 32u)) & 31u)) & ((0u).xxxx - uint4(min(asuint(uint4(8u, 8u, 0u, 0u)), 32u) != 0u)))));
            uint4 fxo_tmp_ssa_s687 = asuint((float4(uint4(fxo_tmp_ssa_s686.x, fxo_tmp_ssa_s686.x, fxo_tmp_ssa_s686.y, fxo_tmp_ssa_s686.x))));
            uint4 fxo_tmp_expr_s688 = (asuint(v1.xxxx) & (255u).xxxx);
            uint4 fxo_tmp_ssa_s689 = asuint((float4(uint4(fxo_tmp_expr_s688.w, fxo_tmp_expr_s688.w, fxo_tmp_expr_s688.w, fxo_tmp_expr_s688.w))));
            precise float4 fxo_tmp_precise_s690 = mad(asfloat(uint4(fxo_tmp_ssa_s689.x, fxo_tmp_ssa_s687.y, fxo_tmp_ssa_s687.z, fxo_tmp_ssa_s689.x)), float4(0.007874016f, 0.007874016f, 0.007874016f, 0.0f), float4(-1.0f, -1.0f, -1.0f, 0.0f));
            uint4 fxo_tmp_ssa_s691 = asuint((fxo_tmp_precise_s690));
            precise float4 fxo_tmp_precise_s692 = (asfloat(uint4(asuint(fxo_tmp_ssa_s691).z, asuint(fxo_tmp_ssa_s691).z, asuint(fxo_tmp_ssa_s691).x, asuint(fxo_tmp_ssa_s691).y)) * asfloat(uint4(r4.x, r4.x, r4.y, r4.z)));
            uint4 fxo_tmp_ssa_s693 = asuint((fxo_tmp_precise_s692));
            precise float4 fxo_tmp_precise_s694 = mad(asfloat(uint4(r4.z, r4.z, r4.x, r4.y)), asfloat(uint4(asuint(fxo_tmp_ssa_s691).x, asuint(fxo_tmp_ssa_s691).x, asuint(fxo_tmp_ssa_s691).y, asuint(fxo_tmp_ssa_s691).z)), (-asfloat(uint4(asuint(fxo_tmp_ssa_s693).y, asuint(fxo_tmp_ssa_s693).y, asuint(fxo_tmp_ssa_s693).z, asuint(fxo_tmp_ssa_s693).w))));
            uint4 fxo_tmp_ssa_s695 = asuint((fxo_tmp_precise_s694));
            precise float4 fxo_tmp_precise_s696 = mad(asfloat(uint4(r5.x, r5.x, r5.x, r5.x)), asfloat(uint4(asuint(fxo_tmp_ssa_s691).y, asuint(fxo_tmp_ssa_s691).z, asuint(fxo_tmp_ssa_s691).x, asuint(fxo_tmp_ssa_s691).y)), asfloat(uint4(asuint(fxo_tmp_ssa_s695).y, asuint(fxo_tmp_ssa_s695).z, asuint(fxo_tmp_ssa_s695).w, asuint(fxo_tmp_ssa_s695).y)));
            uint4 fxo_tmp_ssa_s697 = asuint((fxo_tmp_precise_s696));
            precise float4 fxo_tmp_precise_s698 = (asfloat(uint4(r4.z, r4.x, r4.y, r4.z)) * asfloat(uint4(asuint(fxo_tmp_ssa_s697).x, asuint(fxo_tmp_ssa_s697).y, asuint(fxo_tmp_ssa_s697).z, asuint(fxo_tmp_ssa_s697).x)));
            uint4 fxo_tmp_ssa_s699 = asuint((fxo_tmp_precise_s698));
            precise float4 fxo_tmp_precise_s700 = mad(asfloat(uint4(r4.y, r4.z, r4.x, r4.y)), asfloat(uint4(asuint(fxo_tmp_ssa_s697).y, asuint(fxo_tmp_ssa_s697).z, asuint(fxo_tmp_ssa_s697).x, asuint(fxo_tmp_ssa_s697).y)), (-asfloat(uint4(asuint(fxo_tmp_ssa_s699).x, asuint(fxo_tmp_ssa_s699).y, asuint(fxo_tmp_ssa_s699).z, asuint(fxo_tmp_ssa_s699).x))));
            uint4 fxo_tmp_ssa_s701 = asuint((fxo_tmp_precise_s700));
            precise float4 fxo_tmp_precise_s702 = mad(asfloat(uint4(asuint(fxo_tmp_ssa_s701).x, asuint(fxo_tmp_ssa_s701).y, asuint(fxo_tmp_ssa_s701).z, asuint(fxo_tmp_ssa_s701).x)), float4(2.0f, 2.0f, 2.0f, 0.0f), asfloat(uint4(asuint(fxo_tmp_ssa_s691).x, asuint(fxo_tmp_ssa_s691).y, asuint(fxo_tmp_ssa_s691).z, asuint(fxo_tmp_ssa_s691).x)));
            uint4 fxo_tmp_ssa_s703 = asuint((fxo_tmp_precise_s702));
            precise float4 fxo_tmp_precise_s704 = saturate(((-v3.zzzz) + (1.0f).xxxx));
            uint4 fxo_tmp_ssa_s705 = asuint((fxo_tmp_precise_s704));
            uint4 fxo_tmp_expr_s706 = asuint(fxo_tmp_ssa_s685);
            uint4 fxo_tmp_expr_s707 = uint4(fxo_tmp_expr_s706.x, fxo_tmp_expr_s706.y, fxo_tmp_expr_s706.w, fxo_tmp_expr_s706.x);
            float4 fxo_expr_178 = asfloat(fxo_tmp_expr_s707);
            float4 fxo_expr_179 = dot(fxo_expr_178.xyz, fxo_expr_178.xyz).xxxx;
            uint4 fxo_ssa_2715_0 = asuint((sqrt(asfloat(uint4(asuint(fxo_expr_179).z, asuint(fxo_expr_179).z, asuint(fxo_expr_179).z, asuint(fxo_expr_179).z)))));
            float4 fxo_expr_180 = asfloat(fxo_tmp_expr_s707);
            float4 fxo_expr_181 = dot(fxo_expr_180.xyz, fxo_expr_180.xyz).xxxx;
            uint4 fxo_ssa_2720_0 = asuint((rsqrt(asfloat(uint4(asuint(fxo_expr_181).z, asuint(fxo_expr_181).z, asuint(fxo_expr_181).z, asuint(fxo_expr_181).z)))));
            precise float4 fxo_precise_2725 = (asfloat(uint4(asuint(fxo_tmp_ssa_s685).x, asuint(fxo_tmp_ssa_s685).y, asuint(fxo_tmp_ssa_s685).x, asuint(fxo_tmp_ssa_s685).w)) * asfloat(uint4(fxo_ssa_2720_0.z, fxo_ssa_2720_0.z, fxo_ssa_2720_0.z, fxo_ssa_2720_0.z)));
            uint4 fxo_ssa_2725_0 = asuint((fxo_precise_2725));
            precise float4 fxo_precise_2732 = mad(asfloat(uint4(asuint(fxo_ssa_2725_0).x, asuint(fxo_ssa_2725_0).y, asuint(fxo_ssa_2725_0).x, asuint(fxo_ssa_2725_0).w)), asfloat(uint4(fxo_ssa_2715_0.w, fxo_ssa_2715_0.w, fxo_ssa_2715_0.w, fxo_ssa_2715_0.w)), asfloat(r2.xyxz));
            uint4 fxo_ssa_2732_0 = asuint((fxo_precise_2732));
            precise float4 fxo_tmp_precise_s716 = (float4(g_windParams.p1.x, g_windParams.p1.y, g_windParams.p1.z, g_windParams.p1.w).xxxx * (0.05f).xxxx);
            uint4 fxo_tmp_ssa_s717 = asuint((fxo_tmp_precise_s716));
            precise float4 fxo_tmp_expr_s718 = dot(asfloat(r2.xyzx).xyz, float4(1.0f, 1.0f, 1.0f, 0.0f).xyz).xxxx;
            precise float4 fxo_tmp_precise_s719 = (asfloat(uint4(asuint(fxo_tmp_expr_s718).w, asuint(fxo_tmp_expr_s718).w, asuint(fxo_tmp_expr_s718).w, asuint(fxo_tmp_expr_s718).w)) + v3.yyyy);
            uint4 fxo_tmp_ssa_s720 = asuint((fxo_tmp_precise_s719));
            uint4 fxo_ssa_2766_0 = asuint((dot(asfloat(uint4(asuint(fxo_ssa_2732_0).x, asuint(fxo_ssa_2732_0).y, asuint(fxo_ssa_2732_0).w, asuint(fxo_ssa_2732_0).x)).xyz, asfloat(uint4(asuint(fxo_tmp_ssa_s720).y, asuint(fxo_tmp_ssa_s720).y, asuint(fxo_tmp_ssa_s720).y, asuint(fxo_tmp_ssa_s720).y)).xyz).xxxx));
            precise float4 fxo_precise_2773 = (asfloat(uint4(fxo_ssa_2766_0.x, fxo_ssa_2766_0.x, asuint(fxo_tmp_ssa_s720).y, asuint(fxo_tmp_ssa_s720).y)) + float4(g_particleSpeedFactor, g_particleTime, g_particleDeltaTime, asfloat(g_physicsSimulationCount)).yyyy);
            precise float4 fxo_precise_2781 = (fxo_precise_2773 * float4(1.975f, 0.793f, 0.375f, 0.193f));
            uint4 fxo_ssa_2791_0 = asuint((frac(fxo_precise_2781)));
            precise float4 fxo_precise_2796 = mad(asfloat(fxo_ssa_2791_0), float4(2.0f, 2.0f, 2.0f, 2.0f), float4(-1.0f, -1.0f, -1.0f, -1.0f));
            precise float4 fxo_precise_2811 = mad(fxo_precise_2796, asfloat(uint4(asuint(fxo_tmp_ssa_s717).z, asuint(fxo_tmp_ssa_s717).z, asuint(fxo_tmp_ssa_s717).z, asuint(fxo_tmp_ssa_s717).z)), float4(0.5f, 0.5f, 0.5f, 0.5f));
            uint4 fxo_ssa_2823_0 = asuint((frac(fxo_precise_2811)));
            precise float4 fxo_precise_2828 = mad(asfloat(fxo_ssa_2823_0), float4(2.0f, 2.0f, 2.0f, 2.0f), float4(-1.0f, -1.0f, -1.0f, -1.0f));
            precise float4 fxo_precise_2843 = (abs(fxo_precise_2828) * abs(fxo_precise_2828));
            precise float4 fxo_precise_2852 = mad((-abs(fxo_precise_2828)), float4(2.0f, 2.0f, 2.0f, 2.0f), float4(3.0f, 3.0f, 3.0f, 3.0f));
            precise float4 fxo_precise_2868 = (fxo_precise_2852 * fxo_precise_2843);
            precise float4 fxo_precise_2875 = (fxo_precise_2868.yyyw + fxo_precise_2868.xxxz);
            uint4 fxo_ssa_2875_0 = asuint((fxo_precise_2875));
            precise float4 fxo_tmp_precise_s734 = (v3.xxxx * float4(g_vertexAnimationParams.x, g_vertexAnimationParams.y, g_vertexAnimationParams.z, g_vertexAnimationParams.w).yyyy);
            uint4 fxo_tmp_ssa_s735 = asuint((fxo_tmp_precise_s734));
            precise float4 fxo_tmp_precise_s736 = (asfloat(uint4(asuint(fxo_tmp_ssa_s703).x, asuint(fxo_tmp_ssa_s703).y, asuint(fxo_tmp_ssa_s703).z, asuint(fxo_tmp_ssa_s703).x)) * asfloat(uint4(asuint(fxo_tmp_ssa_s735).x, asuint(fxo_tmp_ssa_s735).x, asuint(fxo_tmp_ssa_s735).x, asuint(fxo_tmp_ssa_s735).x)));
            uint4 fxo_tmp_ssa_s737 = asuint((fxo_tmp_precise_s736));
            precise float4 fxo_precise_2897 = mad(asfloat(uint4(asuint(fxo_ssa_2875_0).z, asuint(fxo_ssa_2875_0).z, asuint(fxo_ssa_2875_0).z, asuint(fxo_ssa_2875_0).z)), asfloat(uint4(asuint(fxo_tmp_ssa_s737).x, asuint(fxo_tmp_ssa_s737).y, asuint(fxo_tmp_ssa_s737).x, asuint(fxo_tmp_ssa_s737).z)), asfloat(uint4(asuint(fxo_ssa_2732_0).x, asuint(fxo_ssa_2732_0).y, asuint(fxo_ssa_2732_0).x, asuint(fxo_ssa_2732_0).w)));
            uint4 fxo_ssa_2897_0 = asuint((fxo_precise_2897));
            precise float4 fxo_precise_2906 = (asfloat(uint4(asuint(fxo_tmp_ssa_s705).w, asuint(fxo_tmp_ssa_s705).w, asuint(fxo_tmp_ssa_s705).w, asuint(fxo_tmp_ssa_s705).w)) * asfloat(uint4(asuint(fxo_ssa_2875_0).w, asuint(fxo_ssa_2875_0).w, asuint(fxo_ssa_2875_0).w, asuint(fxo_ssa_2875_0).w)));
            uint4 fxo_ssa_2906_0 = asuint((fxo_precise_2906));
            precise float4 fxo_precise_2913 = (asfloat(uint4(asuint(fxo_ssa_2906_0).y, asuint(fxo_ssa_2906_0).y, asuint(fxo_ssa_2906_0).y, asuint(fxo_ssa_2906_0).y)) * float4(g_windParams.p0.x, g_windParams.p0.y, g_windParams.p0.z, g_windParams.p0.w).xxyx);
            uint4 fxo_ssa_2913_0 = asuint((fxo_precise_2913));
            precise float4 fxo_precise_2921 = mad(asfloat(uint4(asuint(fxo_ssa_2913_0).x, asuint(fxo_ssa_2906_0).y, asuint(fxo_ssa_2913_0).x, asuint(fxo_ssa_2913_0).z)), float4(g_vertexAnimationParams.x, g_vertexAnimationParams.y, g_vertexAnimationParams.z, g_vertexAnimationParams.w).xxxx, asfloat(uint4(asuint(fxo_ssa_2897_0).x, asuint(fxo_ssa_2897_0).y, asuint(fxo_ssa_2897_0).x, asuint(fxo_ssa_2897_0).w)));
            uint4 fxo_ssa_2921_0 = asuint((fxo_precise_2921));
            precise float4 fxo_precise_2931 = (asfloat(uint4(asuint(fxo_ssa_2921_0).y, asuint(fxo_ssa_2921_0).y, asuint(fxo_ssa_2921_0).y, asuint(fxo_ssa_2921_0).y)) * float4(g_jitteredViewProjMat[1][0], g_jitteredViewProjMat[1][1], g_jitteredViewProjMat[1][2], g_jitteredViewProjMat[1][3]));
            precise float4 fxo_precise_2939 = mad(asfloat(uint4(asuint(fxo_ssa_2921_0).x, asuint(fxo_ssa_2921_0).x, asuint(fxo_ssa_2921_0).x, asuint(fxo_ssa_2921_0).x)), float4(g_jitteredViewProjMat[0][0], g_jitteredViewProjMat[0][1], g_jitteredViewProjMat[0][2], g_jitteredViewProjMat[0][3]), fxo_precise_2931);
            precise float4 fxo_precise_2949 = mad(asfloat(uint4(asuint(fxo_ssa_2921_0).w, asuint(fxo_ssa_2921_0).w, asuint(fxo_ssa_2921_0).w, asuint(fxo_ssa_2921_0).w)), float4(g_jitteredViewProjMat[2][0], g_jitteredViewProjMat[2][1], g_jitteredViewProjMat[2][2], g_jitteredViewProjMat[2][3]), fxo_precise_2939);
            precise float4 fxo_precise_2959 = (fxo_precise_2949 + float4(g_jitteredViewProjMat[3][0], g_jitteredViewProjMat[3][1], g_jitteredViewProjMat[3][2], g_jitteredViewProjMat[3][3]));
            precise float4 fxo_tmp_precise_s433 = mad(float4(g_uvOffset.x, g_uvOffset.y, g_shadowBias, asfloat((g_useArraySlicesDistibution) ? 0xffffffffu : 0u)).zzzz, asfloat(uint4(r0.z, r0.z, r0.z, r0.z)), float4(g_shadowAlgoParams.x, g_shadowAlgoParams.y, g_shadowAlgoParams.z, g_shadowAlgoParams.w).xxxx);
            uint4 fxo_tmp_ssa_s434 = asuint((fxo_tmp_precise_s433));
            precise float4 fxo_tmp_precise_s435 = (asfloat(uint4(asuint(fxo_tmp_ssa_s434).x, asuint(fxo_tmp_ssa_s434).x, asuint(fxo_tmp_ssa_s434).x, asuint(fxo_tmp_ssa_s434).x)) + (1e-04f).xxxx);
            uint4 fxo_tmp_ssa_s436 = asuint((fxo_tmp_precise_s435));
            precise float4 fxo_precise_2985 = mad(asfloat(uint4(asuint(fxo_tmp_ssa_s436).x, asuint(fxo_tmp_ssa_s436).x, asuint(fxo_tmp_ssa_s436).x, asuint(fxo_tmp_ssa_s436).x)), fxo_precise_2959.wwww, fxo_precise_2959.zzzz);
            o0.z = (fxo_precise_2985).z;
            r0.x = asuint(fxo_tmp_ssa_s436).x;
            r0.y = asuint(fxo_ssa_2921_0).y;
            r0.w = asuint(fxo_ssa_2921_0).w;
            r1.xyzw = asuint(fxo_precise_2959).xyzw;
            r3.zw = asuint(fxo_ssa_2875_0).zw;
            r4.x = asuint(fxo_tmp_ssa_s735).x;
            r4.yzw = asuint(fxo_precise_2868).yzw;
            r5.xyzw = asuint(fxo_precise_2843).xyzw;
            r6.xyz = asuint(fxo_tmp_ssa_s699).xyz;
        }
        else if (ShadowAlgo == 1 || ShadowAlgo == 2) {
            precise float4 fxo_tmp_precise_s793 = (asfloat(uint4(r0.z, r0.z, r0.z, r0.z)) * asfloat(uint4(asuint(fxo_tmp_ssa_s120).y, asuint(fxo_tmp_ssa_s120).z, asuint(fxo_tmp_ssa_s120).w, asuint(fxo_tmp_ssa_s120).y)));
            uint4 fxo_tmp_ssa_s794 = asuint((fxo_tmp_precise_s793));
            uint4 fxo_tmp_ssa_s686 = ((uint4)((asuint(asuint(v1.xxxx)) >> (asuint(uint4(8u, 16u, 0u, 0u)) & 31u)) & ((0xffffffffu >> ((32u - min(asuint(uint4(8u, 8u, 0u, 0u)), 32u)) & 31u)) & ((0u).xxxx - uint4(min(asuint(uint4(8u, 8u, 0u, 0u)), 32u) != 0u)))));
            uint4 fxo_tmp_ssa_s687 = asuint((float4(uint4(fxo_tmp_ssa_s686.x, fxo_tmp_ssa_s686.x, fxo_tmp_ssa_s686.y, fxo_tmp_ssa_s686.x))));
            uint4 fxo_tmp_expr_s688 = (asuint(v1.xxxx) & (255u).xxxx);
            uint4 fxo_tmp_ssa_s689 = asuint((float4(uint4(fxo_tmp_expr_s688.w, fxo_tmp_expr_s688.w, fxo_tmp_expr_s688.w, fxo_tmp_expr_s688.w))));
            precise float4 fxo_tmp_precise_s690 = mad(asfloat(uint4(fxo_tmp_ssa_s689.x, fxo_tmp_ssa_s687.y, fxo_tmp_ssa_s687.z, fxo_tmp_ssa_s689.x)), float4(0.007874016f, 0.007874016f, 0.007874016f, 0.0f), float4(-1.0f, -1.0f, -1.0f, 0.0f));
            uint4 fxo_tmp_ssa_s691 = asuint((fxo_tmp_precise_s690));
            precise float4 fxo_tmp_precise_s692 = (asfloat(uint4(asuint(fxo_tmp_ssa_s691).z, asuint(fxo_tmp_ssa_s691).z, asuint(fxo_tmp_ssa_s691).x, asuint(fxo_tmp_ssa_s691).y)) * asfloat(uint4(r4.x, r4.x, r4.y, r4.z)));
            uint4 fxo_tmp_ssa_s693 = asuint((fxo_tmp_precise_s692));
            precise float4 fxo_tmp_precise_s694 = mad(asfloat(uint4(r4.z, r4.z, r4.x, r4.y)), asfloat(uint4(asuint(fxo_tmp_ssa_s691).x, asuint(fxo_tmp_ssa_s691).x, asuint(fxo_tmp_ssa_s691).y, asuint(fxo_tmp_ssa_s691).z)), (-asfloat(uint4(asuint(fxo_tmp_ssa_s693).y, asuint(fxo_tmp_ssa_s693).y, asuint(fxo_tmp_ssa_s693).z, asuint(fxo_tmp_ssa_s693).w))));
            uint4 fxo_tmp_ssa_s695 = asuint((fxo_tmp_precise_s694));
            precise float4 fxo_tmp_precise_s696 = mad(asfloat(uint4(r5.x, r5.x, r5.x, r5.x)), asfloat(uint4(asuint(fxo_tmp_ssa_s691).y, asuint(fxo_tmp_ssa_s691).z, asuint(fxo_tmp_ssa_s691).x, asuint(fxo_tmp_ssa_s691).y)), asfloat(uint4(asuint(fxo_tmp_ssa_s695).y, asuint(fxo_tmp_ssa_s695).z, asuint(fxo_tmp_ssa_s695).w, asuint(fxo_tmp_ssa_s695).y)));
            uint4 fxo_tmp_ssa_s697 = asuint((fxo_tmp_precise_s696));
            precise float4 fxo_tmp_precise_s698 = (asfloat(uint4(r4.z, r4.x, r4.y, r4.z)) * asfloat(uint4(asuint(fxo_tmp_ssa_s697).x, asuint(fxo_tmp_ssa_s697).y, asuint(fxo_tmp_ssa_s697).z, asuint(fxo_tmp_ssa_s697).x)));
            uint4 fxo_tmp_ssa_s699 = asuint((fxo_tmp_precise_s698));
            precise float4 fxo_tmp_precise_s700 = mad(asfloat(uint4(r4.y, r4.z, r4.x, r4.y)), asfloat(uint4(asuint(fxo_tmp_ssa_s697).y, asuint(fxo_tmp_ssa_s697).z, asuint(fxo_tmp_ssa_s697).x, asuint(fxo_tmp_ssa_s697).y)), (-asfloat(uint4(asuint(fxo_tmp_ssa_s699).x, asuint(fxo_tmp_ssa_s699).y, asuint(fxo_tmp_ssa_s699).z, asuint(fxo_tmp_ssa_s699).x))));
            uint4 fxo_tmp_ssa_s701 = asuint((fxo_tmp_precise_s700));
            precise float4 fxo_tmp_precise_s702 = mad(asfloat(uint4(asuint(fxo_tmp_ssa_s701).x, asuint(fxo_tmp_ssa_s701).y, asuint(fxo_tmp_ssa_s701).z, asuint(fxo_tmp_ssa_s701).x)), float4(2.0f, 2.0f, 2.0f, 0.0f), asfloat(uint4(asuint(fxo_tmp_ssa_s691).x, asuint(fxo_tmp_ssa_s691).y, asuint(fxo_tmp_ssa_s691).z, asuint(fxo_tmp_ssa_s691).x)));
            uint4 fxo_tmp_ssa_s703 = asuint((fxo_tmp_precise_s702));
            precise float4 fxo_tmp_precise_s704 = saturate(((-v3.zzzz) + (1.0f).xxxx));
            uint4 fxo_tmp_ssa_s705 = asuint((fxo_tmp_precise_s704));
            uint4 fxo_tmp_expr_s795 = asuint(fxo_tmp_ssa_s794);
            uint4 fxo_tmp_expr_s796 = uint4(fxo_tmp_expr_s795.x, fxo_tmp_expr_s795.y, fxo_tmp_expr_s795.z, fxo_tmp_expr_s795.x);
            float4 fxo_expr_178 = asfloat(fxo_tmp_expr_s796);
            float4 fxo_expr_179 = dot(fxo_expr_178.xyz, fxo_expr_178.xyz).xxxx;
            uint4 fxo_ssa_2715_0 = asuint((sqrt(asfloat(uint4(asuint(fxo_expr_179).w, asuint(fxo_expr_179).w, asuint(fxo_expr_179).w, asuint(fxo_expr_179).w)))));
            float4 fxo_expr_180 = asfloat(fxo_tmp_expr_s796);
            float4 fxo_expr_181 = dot(fxo_expr_180.xyz, fxo_expr_180.xyz).xxxx;
            uint4 fxo_ssa_2720_0 = asuint((rsqrt(asfloat(uint4(asuint(fxo_expr_181).w, asuint(fxo_expr_181).w, asuint(fxo_expr_181).w, asuint(fxo_expr_181).w)))));
            precise float4 fxo_precise_2725 = (asfloat(uint4(asuint(fxo_tmp_ssa_s794).x, asuint(fxo_tmp_ssa_s794).y, asuint(fxo_tmp_ssa_s794).z, asuint(fxo_tmp_ssa_s794).x)) * asfloat(uint4(fxo_ssa_2720_0.w, fxo_ssa_2720_0.w, fxo_ssa_2720_0.w, fxo_ssa_2720_0.w)));
            uint4 fxo_ssa_2725_0 = asuint((fxo_precise_2725));
            precise float4 fxo_precise_2732 = mad(asfloat(uint4(asuint(fxo_ssa_2725_0).x, asuint(fxo_ssa_2725_0).y, asuint(fxo_ssa_2725_0).z, asuint(fxo_ssa_2725_0).x)), asfloat(uint4(fxo_ssa_2715_0.z, fxo_ssa_2715_0.z, fxo_ssa_2715_0.z, fxo_ssa_2715_0.z)), asfloat(r2.xyzx));
            uint4 fxo_ssa_2732_0 = asuint((fxo_precise_2732));
            precise float4 fxo_tmp_precise_s716 = (float4(g_windParams.p1.x, g_windParams.p1.y, g_windParams.p1.z, g_windParams.p1.w).xxxx * (0.05f).xxxx);
            uint4 fxo_tmp_ssa_s717 = asuint((fxo_tmp_precise_s716));
            precise float4 fxo_tmp_expr_s718 = dot(asfloat(r2.xyzx).xyz, float4(1.0f, 1.0f, 1.0f, 0.0f).xyz).xxxx;
            precise float4 fxo_tmp_precise_s805 = (asfloat(uint4(asuint(fxo_tmp_expr_s718).z, asuint(fxo_tmp_expr_s718).z, asuint(fxo_tmp_expr_s718).z, asuint(fxo_tmp_expr_s718).z)) + v3.yyyy);
            uint4 fxo_tmp_ssa_s806 = asuint((fxo_tmp_precise_s805));
            uint4 fxo_ssa_2766_0 = asuint((dot(asfloat(uint4(asuint(fxo_ssa_2732_0).x, asuint(fxo_ssa_2732_0).y, asuint(fxo_ssa_2732_0).z, asuint(fxo_ssa_2732_0).x)).xyz, asfloat(uint4(asuint(fxo_tmp_ssa_s806).y, asuint(fxo_tmp_ssa_s806).y, asuint(fxo_tmp_ssa_s806).y, asuint(fxo_tmp_ssa_s806).y)).xyz).xxxx));
            precise float4 fxo_precise_2773 = (asfloat(uint4(fxo_ssa_2766_0.x, fxo_ssa_2766_0.x, asuint(fxo_tmp_ssa_s806).y, asuint(fxo_tmp_ssa_s806).y)) + float4(g_particleSpeedFactor, g_particleTime, g_particleDeltaTime, asfloat(g_physicsSimulationCount)).yyyy);
            precise float4 fxo_precise_2781 = (fxo_precise_2773 * float4(1.975f, 0.793f, 0.375f, 0.193f));
            uint4 fxo_ssa_2791_0 = asuint((frac(fxo_precise_2781)));
            precise float4 fxo_precise_2796 = mad(asfloat(fxo_ssa_2791_0), float4(2.0f, 2.0f, 2.0f, 2.0f), float4(-1.0f, -1.0f, -1.0f, -1.0f));
            precise float4 fxo_precise_2811 = mad(fxo_precise_2796, asfloat(uint4(asuint(fxo_tmp_ssa_s717).w, asuint(fxo_tmp_ssa_s717).w, asuint(fxo_tmp_ssa_s717).w, asuint(fxo_tmp_ssa_s717).w)), float4(0.5f, 0.5f, 0.5f, 0.5f));
            uint4 fxo_ssa_2823_0 = asuint((frac(fxo_precise_2811)));
            precise float4 fxo_precise_2828 = mad(asfloat(fxo_ssa_2823_0), float4(2.0f, 2.0f, 2.0f, 2.0f), float4(-1.0f, -1.0f, -1.0f, -1.0f));
            precise float4 fxo_precise_2843 = (abs(fxo_precise_2828) * abs(fxo_precise_2828));
            precise float4 fxo_precise_2852 = mad((-abs(fxo_precise_2828)), float4(2.0f, 2.0f, 2.0f, 2.0f), float4(3.0f, 3.0f, 3.0f, 3.0f));
            precise float4 fxo_precise_2868 = (fxo_precise_2852 * fxo_precise_2843);
            precise float4 fxo_precise_2875 = (fxo_precise_2868.yyyw + fxo_precise_2868.xxxz);
            uint4 fxo_ssa_2875_0 = asuint((fxo_precise_2875));
            precise float4 fxo_tmp_precise_s734 = (v3.xxxx * float4(g_vertexAnimationParams.x, g_vertexAnimationParams.y, g_vertexAnimationParams.z, g_vertexAnimationParams.w).yyyy);
            uint4 fxo_tmp_ssa_s735 = asuint((fxo_tmp_precise_s734));
            precise float4 fxo_tmp_precise_s820 = (asfloat(uint4(asuint(fxo_tmp_ssa_s703).x, asuint(fxo_tmp_ssa_s703).y, asuint(fxo_tmp_ssa_s703).z, asuint(fxo_tmp_ssa_s703).x)) * asfloat(uint4(asuint(fxo_tmp_ssa_s735).w, asuint(fxo_tmp_ssa_s735).w, asuint(fxo_tmp_ssa_s735).w, asuint(fxo_tmp_ssa_s735).w)));
            uint4 fxo_tmp_ssa_s821 = asuint((fxo_tmp_precise_s820));
            precise float4 fxo_precise_2897 = mad(asfloat(uint4(asuint(fxo_ssa_2875_0).z, asuint(fxo_ssa_2875_0).z, asuint(fxo_ssa_2875_0).z, asuint(fxo_ssa_2875_0).z)), asfloat(uint4(asuint(fxo_tmp_ssa_s821).x, asuint(fxo_tmp_ssa_s821).y, asuint(fxo_tmp_ssa_s821).z, asuint(fxo_tmp_ssa_s821).x)), asfloat(uint4(asuint(fxo_ssa_2732_0).x, asuint(fxo_ssa_2732_0).y, asuint(fxo_ssa_2732_0).z, asuint(fxo_ssa_2732_0).x)));
            uint4 fxo_ssa_2897_0 = asuint((fxo_precise_2897));
            precise float4 fxo_precise_2906 = (asfloat(uint4(asuint(fxo_tmp_ssa_s705).w, asuint(fxo_tmp_ssa_s705).w, asuint(fxo_tmp_ssa_s705).w, asuint(fxo_tmp_ssa_s705).w)) * asfloat(uint4(asuint(fxo_ssa_2875_0).w, asuint(fxo_ssa_2875_0).w, asuint(fxo_ssa_2875_0).w, asuint(fxo_ssa_2875_0).w)));
            uint4 fxo_ssa_2906_0 = asuint((fxo_precise_2906));
            precise float4 fxo_precise_2913 = (asfloat(uint4(asuint(fxo_ssa_2906_0).y, asuint(fxo_ssa_2906_0).y, asuint(fxo_ssa_2906_0).y, asuint(fxo_ssa_2906_0).y)) * float4(g_windParams.p0.x, g_windParams.p0.y, g_windParams.p0.z, g_windParams.p0.w).xxyx);
            uint4 fxo_ssa_2913_0 = asuint((fxo_precise_2913));
            precise float4 fxo_precise_2921 = mad(asfloat(uint4(asuint(fxo_ssa_2913_0).x, asuint(fxo_ssa_2906_0).y, asuint(fxo_ssa_2913_0).z, asuint(fxo_ssa_2913_0).x)), float4(g_vertexAnimationParams.x, g_vertexAnimationParams.y, g_vertexAnimationParams.z, g_vertexAnimationParams.w).xxxx, asfloat(uint4(asuint(fxo_ssa_2897_0).x, asuint(fxo_ssa_2897_0).y, asuint(fxo_ssa_2897_0).z, asuint(fxo_ssa_2897_0).x)));
            uint4 fxo_ssa_2921_0 = asuint((fxo_precise_2921));
            precise float4 fxo_precise_2931 = (asfloat(uint4(asuint(fxo_ssa_2921_0).y, asuint(fxo_ssa_2921_0).y, asuint(fxo_ssa_2921_0).y, asuint(fxo_ssa_2921_0).y)) * float4(g_jitteredViewProjMat[1][0], g_jitteredViewProjMat[1][1], g_jitteredViewProjMat[1][2], g_jitteredViewProjMat[1][3]));
            precise float4 fxo_precise_2939 = mad(asfloat(uint4(asuint(fxo_ssa_2921_0).x, asuint(fxo_ssa_2921_0).x, asuint(fxo_ssa_2921_0).x, asuint(fxo_ssa_2921_0).x)), float4(g_jitteredViewProjMat[0][0], g_jitteredViewProjMat[0][1], g_jitteredViewProjMat[0][2], g_jitteredViewProjMat[0][3]), fxo_precise_2931);
            precise float4 fxo_precise_2949 = mad(asfloat(uint4(asuint(fxo_ssa_2921_0).z, asuint(fxo_ssa_2921_0).z, asuint(fxo_ssa_2921_0).z, asuint(fxo_ssa_2921_0).z)), float4(g_jitteredViewProjMat[2][0], g_jitteredViewProjMat[2][1], g_jitteredViewProjMat[2][2], g_jitteredViewProjMat[2][3]), fxo_precise_2939);
            precise float4 fxo_precise_2959 = (fxo_precise_2949 + float4(g_jitteredViewProjMat[3][0], g_jitteredViewProjMat[3][1], g_jitteredViewProjMat[3][2], g_jitteredViewProjMat[3][3]));
            r0.xyzw = asuint(fxo_precise_2959).xyzw;
            r1.xyzw = asuint(fxo_precise_2939).xyzw;
            r3.zw = asuint(fxo_ssa_2875_0).zw;
            r4.xyzw = asuint(fxo_precise_2868).xyzw;
            r5.xyzw = asuint(fxo_precise_2843).xyzw;
            r6.xyz = asuint(fxo_tmp_ssa_s699).xyz;
        }
        else {
            precise float4 fxo_tmp_precise_s793 = (asfloat(uint4(r0.z, r0.z, r0.z, r0.z)) * asfloat(uint4(asuint(fxo_tmp_ssa_s120).y, asuint(fxo_tmp_ssa_s120).z, asuint(fxo_tmp_ssa_s120).w, asuint(fxo_tmp_ssa_s120).y)));
            uint4 fxo_tmp_ssa_s794 = asuint((fxo_tmp_precise_s793));
            uint4 fxo_tmp_ssa_s686 = ((uint4)((asuint(asuint(v1.xxxx)) >> (asuint(uint4(8u, 16u, 0u, 0u)) & 31u)) & ((0xffffffffu >> ((32u - min(asuint(uint4(8u, 8u, 0u, 0u)), 32u)) & 31u)) & ((0u).xxxx - uint4(min(asuint(uint4(8u, 8u, 0u, 0u)), 32u) != 0u)))));
            uint4 fxo_tmp_ssa_s687 = asuint((float4(uint4(fxo_tmp_ssa_s686.x, fxo_tmp_ssa_s686.x, fxo_tmp_ssa_s686.y, fxo_tmp_ssa_s686.x))));
            uint4 fxo_tmp_expr_s688 = (asuint(v1.xxxx) & (255u).xxxx);
            uint4 fxo_tmp_ssa_s689 = asuint((float4(uint4(fxo_tmp_expr_s688.w, fxo_tmp_expr_s688.w, fxo_tmp_expr_s688.w, fxo_tmp_expr_s688.w))));
            precise float4 fxo_tmp_precise_s690 = mad(asfloat(uint4(fxo_tmp_ssa_s689.x, fxo_tmp_ssa_s687.y, fxo_tmp_ssa_s687.z, fxo_tmp_ssa_s689.x)), float4(0.007874016f, 0.007874016f, 0.007874016f, 0.0f), float4(-1.0f, -1.0f, -1.0f, 0.0f));
            uint4 fxo_tmp_ssa_s691 = asuint((fxo_tmp_precise_s690));
            precise float4 fxo_tmp_precise_s692 = (asfloat(uint4(asuint(fxo_tmp_ssa_s691).z, asuint(fxo_tmp_ssa_s691).z, asuint(fxo_tmp_ssa_s691).x, asuint(fxo_tmp_ssa_s691).y)) * asfloat(uint4(r4.x, r4.x, r4.y, r4.z)));
            uint4 fxo_tmp_ssa_s693 = asuint((fxo_tmp_precise_s692));
            precise float4 fxo_tmp_precise_s694 = mad(asfloat(uint4(r4.z, r4.z, r4.x, r4.y)), asfloat(uint4(asuint(fxo_tmp_ssa_s691).x, asuint(fxo_tmp_ssa_s691).x, asuint(fxo_tmp_ssa_s691).y, asuint(fxo_tmp_ssa_s691).z)), (-asfloat(uint4(asuint(fxo_tmp_ssa_s693).y, asuint(fxo_tmp_ssa_s693).y, asuint(fxo_tmp_ssa_s693).z, asuint(fxo_tmp_ssa_s693).w))));
            uint4 fxo_tmp_ssa_s695 = asuint((fxo_tmp_precise_s694));
            precise float4 fxo_tmp_precise_s696 = mad(asfloat(uint4(r5.x, r5.x, r5.x, r5.x)), asfloat(uint4(asuint(fxo_tmp_ssa_s691).y, asuint(fxo_tmp_ssa_s691).z, asuint(fxo_tmp_ssa_s691).x, asuint(fxo_tmp_ssa_s691).y)), asfloat(uint4(asuint(fxo_tmp_ssa_s695).y, asuint(fxo_tmp_ssa_s695).z, asuint(fxo_tmp_ssa_s695).w, asuint(fxo_tmp_ssa_s695).y)));
            uint4 fxo_tmp_ssa_s697 = asuint((fxo_tmp_precise_s696));
            precise float4 fxo_tmp_precise_s698 = (asfloat(uint4(r4.z, r4.x, r4.y, r4.z)) * asfloat(uint4(asuint(fxo_tmp_ssa_s697).x, asuint(fxo_tmp_ssa_s697).y, asuint(fxo_tmp_ssa_s697).z, asuint(fxo_tmp_ssa_s697).x)));
            uint4 fxo_tmp_ssa_s699 = asuint((fxo_tmp_precise_s698));
            precise float4 fxo_tmp_precise_s700 = mad(asfloat(uint4(r4.y, r4.z, r4.x, r4.y)), asfloat(uint4(asuint(fxo_tmp_ssa_s697).y, asuint(fxo_tmp_ssa_s697).z, asuint(fxo_tmp_ssa_s697).x, asuint(fxo_tmp_ssa_s697).y)), (-asfloat(uint4(asuint(fxo_tmp_ssa_s699).x, asuint(fxo_tmp_ssa_s699).y, asuint(fxo_tmp_ssa_s699).z, asuint(fxo_tmp_ssa_s699).x))));
            uint4 fxo_tmp_ssa_s701 = asuint((fxo_tmp_precise_s700));
            precise float4 fxo_tmp_precise_s702 = mad(asfloat(uint4(asuint(fxo_tmp_ssa_s701).x, asuint(fxo_tmp_ssa_s701).y, asuint(fxo_tmp_ssa_s701).z, asuint(fxo_tmp_ssa_s701).x)), float4(2.0f, 2.0f, 2.0f, 0.0f), asfloat(uint4(asuint(fxo_tmp_ssa_s691).x, asuint(fxo_tmp_ssa_s691).y, asuint(fxo_tmp_ssa_s691).z, asuint(fxo_tmp_ssa_s691).x)));
            uint4 fxo_tmp_ssa_s703 = asuint((fxo_tmp_precise_s702));
            precise float4 fxo_tmp_precise_s704 = saturate(((-v3.zzzz) + (1.0f).xxxx));
            uint4 fxo_tmp_ssa_s705 = asuint((fxo_tmp_precise_s704));
            uint4 fxo_tmp_expr_s795 = asuint(fxo_tmp_ssa_s794);
            uint4 fxo_tmp_expr_s796 = uint4(fxo_tmp_expr_s795.x, fxo_tmp_expr_s795.y, fxo_tmp_expr_s795.z, fxo_tmp_expr_s795.x);
            float4 fxo_expr_178 = asfloat(fxo_tmp_expr_s796);
            float4 fxo_expr_179 = dot(fxo_expr_178.xyz, fxo_expr_178.xyz).xxxx;
            uint4 fxo_ssa_2715_0 = asuint((sqrt(asfloat(uint4(asuint(fxo_expr_179).w, asuint(fxo_expr_179).w, asuint(fxo_expr_179).w, asuint(fxo_expr_179).w)))));
            float4 fxo_expr_180 = asfloat(fxo_tmp_expr_s796);
            float4 fxo_expr_181 = dot(fxo_expr_180.xyz, fxo_expr_180.xyz).xxxx;
            uint4 fxo_ssa_2720_0 = asuint((rsqrt(asfloat(uint4(asuint(fxo_expr_181).w, asuint(fxo_expr_181).w, asuint(fxo_expr_181).w, asuint(fxo_expr_181).w)))));
            precise float4 fxo_precise_2725 = (asfloat(uint4(asuint(fxo_tmp_ssa_s794).x, asuint(fxo_tmp_ssa_s794).y, asuint(fxo_tmp_ssa_s794).z, asuint(fxo_tmp_ssa_s794).x)) * asfloat(uint4(fxo_ssa_2720_0.w, fxo_ssa_2720_0.w, fxo_ssa_2720_0.w, fxo_ssa_2720_0.w)));
            uint4 fxo_ssa_2725_0 = asuint((fxo_precise_2725));
            precise float4 fxo_precise_2732 = mad(asfloat(uint4(asuint(fxo_ssa_2725_0).x, asuint(fxo_ssa_2725_0).y, asuint(fxo_ssa_2725_0).z, asuint(fxo_ssa_2725_0).x)), asfloat(uint4(fxo_ssa_2715_0.z, fxo_ssa_2715_0.z, fxo_ssa_2715_0.z, fxo_ssa_2715_0.z)), asfloat(r2.xyzx));
            uint4 fxo_ssa_2732_0 = asuint((fxo_precise_2732));
            precise float4 fxo_tmp_precise_s716 = (float4(g_windParams.p1.x, g_windParams.p1.y, g_windParams.p1.z, g_windParams.p1.w).xxxx * (0.05f).xxxx);
            uint4 fxo_tmp_ssa_s717 = asuint((fxo_tmp_precise_s716));
            precise float4 fxo_tmp_expr_s718 = dot(asfloat(r2.xyzx).xyz, float4(1.0f, 1.0f, 1.0f, 0.0f).xyz).xxxx;
            precise float4 fxo_tmp_precise_s805 = (asfloat(uint4(asuint(fxo_tmp_expr_s718).z, asuint(fxo_tmp_expr_s718).z, asuint(fxo_tmp_expr_s718).z, asuint(fxo_tmp_expr_s718).z)) + v3.yyyy);
            uint4 fxo_tmp_ssa_s806 = asuint((fxo_tmp_precise_s805));
            uint4 fxo_ssa_2766_0 = asuint((dot(asfloat(uint4(asuint(fxo_ssa_2732_0).x, asuint(fxo_ssa_2732_0).y, asuint(fxo_ssa_2732_0).z, asuint(fxo_ssa_2732_0).x)).xyz, asfloat(uint4(asuint(fxo_tmp_ssa_s806).y, asuint(fxo_tmp_ssa_s806).y, asuint(fxo_tmp_ssa_s806).y, asuint(fxo_tmp_ssa_s806).y)).xyz).xxxx));
            precise float4 fxo_precise_2773 = (asfloat(uint4(fxo_ssa_2766_0.x, fxo_ssa_2766_0.x, asuint(fxo_tmp_ssa_s806).y, asuint(fxo_tmp_ssa_s806).y)) + float4(g_particleSpeedFactor, g_particleTime, g_particleDeltaTime, asfloat(g_physicsSimulationCount)).yyyy);
            precise float4 fxo_precise_2781 = (fxo_precise_2773 * float4(1.975f, 0.793f, 0.375f, 0.193f));
            uint4 fxo_ssa_2791_0 = asuint((frac(fxo_precise_2781)));
            precise float4 fxo_precise_2796 = mad(asfloat(fxo_ssa_2791_0), float4(2.0f, 2.0f, 2.0f, 2.0f), float4(-1.0f, -1.0f, -1.0f, -1.0f));
            precise float4 fxo_precise_2811 = mad(fxo_precise_2796, asfloat(uint4(asuint(fxo_tmp_ssa_s717).w, asuint(fxo_tmp_ssa_s717).w, asuint(fxo_tmp_ssa_s717).w, asuint(fxo_tmp_ssa_s717).w)), float4(0.5f, 0.5f, 0.5f, 0.5f));
            uint4 fxo_ssa_2823_0 = asuint((frac(fxo_precise_2811)));
            precise float4 fxo_precise_2828 = mad(asfloat(fxo_ssa_2823_0), float4(2.0f, 2.0f, 2.0f, 2.0f), float4(-1.0f, -1.0f, -1.0f, -1.0f));
            precise float4 fxo_precise_2843 = (abs(fxo_precise_2828) * abs(fxo_precise_2828));
            precise float4 fxo_precise_2852 = mad((-abs(fxo_precise_2828)), float4(2.0f, 2.0f, 2.0f, 2.0f), float4(3.0f, 3.0f, 3.0f, 3.0f));
            precise float4 fxo_precise_2868 = (fxo_precise_2852 * fxo_precise_2843);
            precise float4 fxo_precise_2875 = (fxo_precise_2868.yyyw + fxo_precise_2868.xxxz);
            uint4 fxo_ssa_2875_0 = asuint((fxo_precise_2875));
            precise float4 fxo_tmp_precise_s734 = (v3.xxxx * float4(g_vertexAnimationParams.x, g_vertexAnimationParams.y, g_vertexAnimationParams.z, g_vertexAnimationParams.w).yyyy);
            uint4 fxo_tmp_ssa_s735 = asuint((fxo_tmp_precise_s734));
            precise float4 fxo_tmp_precise_s820 = (asfloat(uint4(asuint(fxo_tmp_ssa_s703).x, asuint(fxo_tmp_ssa_s703).y, asuint(fxo_tmp_ssa_s703).z, asuint(fxo_tmp_ssa_s703).x)) * asfloat(uint4(asuint(fxo_tmp_ssa_s735).w, asuint(fxo_tmp_ssa_s735).w, asuint(fxo_tmp_ssa_s735).w, asuint(fxo_tmp_ssa_s735).w)));
            uint4 fxo_tmp_ssa_s821 = asuint((fxo_tmp_precise_s820));
            precise float4 fxo_precise_2897 = mad(asfloat(uint4(asuint(fxo_ssa_2875_0).z, asuint(fxo_ssa_2875_0).z, asuint(fxo_ssa_2875_0).z, asuint(fxo_ssa_2875_0).z)), asfloat(uint4(asuint(fxo_tmp_ssa_s821).x, asuint(fxo_tmp_ssa_s821).y, asuint(fxo_tmp_ssa_s821).z, asuint(fxo_tmp_ssa_s821).x)), asfloat(uint4(asuint(fxo_ssa_2732_0).x, asuint(fxo_ssa_2732_0).y, asuint(fxo_ssa_2732_0).z, asuint(fxo_ssa_2732_0).x)));
            uint4 fxo_ssa_2897_0 = asuint((fxo_precise_2897));
            precise float4 fxo_precise_2906 = (asfloat(uint4(asuint(fxo_tmp_ssa_s705).w, asuint(fxo_tmp_ssa_s705).w, asuint(fxo_tmp_ssa_s705).w, asuint(fxo_tmp_ssa_s705).w)) * asfloat(uint4(asuint(fxo_ssa_2875_0).w, asuint(fxo_ssa_2875_0).w, asuint(fxo_ssa_2875_0).w, asuint(fxo_ssa_2875_0).w)));
            uint4 fxo_ssa_2906_0 = asuint((fxo_precise_2906));
            precise float4 fxo_precise_2913 = (asfloat(uint4(asuint(fxo_ssa_2906_0).y, asuint(fxo_ssa_2906_0).y, asuint(fxo_ssa_2906_0).y, asuint(fxo_ssa_2906_0).y)) * float4(g_windParams.p0.x, g_windParams.p0.y, g_windParams.p0.z, g_windParams.p0.w).xxyx);
            uint4 fxo_ssa_2913_0 = asuint((fxo_precise_2913));
            precise float4 fxo_precise_2921 = mad(asfloat(uint4(asuint(fxo_ssa_2913_0).x, asuint(fxo_ssa_2906_0).y, asuint(fxo_ssa_2913_0).z, asuint(fxo_ssa_2913_0).x)), float4(g_vertexAnimationParams.x, g_vertexAnimationParams.y, g_vertexAnimationParams.z, g_vertexAnimationParams.w).xxxx, asfloat(uint4(asuint(fxo_ssa_2897_0).x, asuint(fxo_ssa_2897_0).y, asuint(fxo_ssa_2897_0).z, asuint(fxo_ssa_2897_0).x)));
            uint4 fxo_ssa_2921_0 = asuint((fxo_precise_2921));
            precise float4 fxo_precise_2931 = (asfloat(uint4(asuint(fxo_ssa_2921_0).y, asuint(fxo_ssa_2921_0).y, asuint(fxo_ssa_2921_0).y, asuint(fxo_ssa_2921_0).y)) * float4(g_jitteredViewProjMat[1][0], g_jitteredViewProjMat[1][1], g_jitteredViewProjMat[1][2], g_jitteredViewProjMat[1][3]));
            precise float4 fxo_precise_2939 = mad(asfloat(uint4(asuint(fxo_ssa_2921_0).x, asuint(fxo_ssa_2921_0).x, asuint(fxo_ssa_2921_0).x, asuint(fxo_ssa_2921_0).x)), float4(g_jitteredViewProjMat[0][0], g_jitteredViewProjMat[0][1], g_jitteredViewProjMat[0][2], g_jitteredViewProjMat[0][3]), fxo_precise_2931);
            precise float4 fxo_precise_2949 = mad(asfloat(uint4(asuint(fxo_ssa_2921_0).z, asuint(fxo_ssa_2921_0).z, asuint(fxo_ssa_2921_0).z, asuint(fxo_ssa_2921_0).z)), float4(g_jitteredViewProjMat[2][0], g_jitteredViewProjMat[2][1], g_jitteredViewProjMat[2][2], g_jitteredViewProjMat[2][3]), fxo_precise_2939);
            precise float4 fxo_precise_2959 = (fxo_precise_2949 + float4(g_jitteredViewProjMat[3][0], g_jitteredViewProjMat[3][1], g_jitteredViewProjMat[3][2], g_jitteredViewProjMat[3][3]));
            precise float4 fxo_precise_2967 = (asfloat(uint4(asuint(fxo_ssa_2921_0).y, asuint(fxo_ssa_2921_0).y, asuint(fxo_ssa_2921_0).y, asuint(fxo_ssa_2921_0).y)) * float4(g_asmIndexTexMat[1][0], g_asmIndexTexMat[1][1], g_asmIndexTexMat[1][2], g_asmIndexTexMat[1][3]).xyzx);
            uint4 fxo_ssa_2967_0 = asuint((fxo_precise_2967));
            precise float4 fxo_precise_2975 = mad(asfloat(uint4(asuint(fxo_ssa_2921_0).x, asuint(fxo_ssa_2921_0).x, asuint(fxo_ssa_2921_0).x, asuint(fxo_ssa_2921_0).x)), float4(g_asmIndexTexMat[0][0], g_asmIndexTexMat[0][1], g_asmIndexTexMat[0][2], g_asmIndexTexMat[0][3]).xyxz, asfloat(uint4(asuint(fxo_ssa_2967_0).x, asuint(fxo_ssa_2967_0).y, asuint(fxo_ssa_2967_0).x, asuint(fxo_ssa_2967_0).z)));
            uint4 fxo_ssa_2975_0 = asuint((fxo_precise_2975));
            precise float4 fxo_precise_2985 = mad(asfloat(uint4(asuint(fxo_ssa_2921_0).z, asuint(fxo_ssa_2921_0).z, asuint(fxo_ssa_2921_0).z, asuint(fxo_ssa_2921_0).z)), float4(g_asmIndexTexMat[2][0], g_asmIndexTexMat[2][1], g_asmIndexTexMat[2][2], g_asmIndexTexMat[2][3]).xyzx, asfloat(uint4(asuint(fxo_ssa_2975_0).x, asuint(fxo_ssa_2975_0).y, asuint(fxo_ssa_2975_0).w, asuint(fxo_ssa_2975_0).x)));
            uint4 fxo_ssa_2985_0 = asuint((fxo_precise_2985));
            precise float4 fxo_precise_2995 = (asfloat(uint4(asuint(fxo_ssa_2985_0).x, asuint(fxo_ssa_2985_0).y, asuint(fxo_ssa_2985_0).z, asuint(fxo_ssa_2985_0).x)) + float4(g_asmIndexTexMat[3][0], g_asmIndexTexMat[3][1], g_asmIndexTexMat[3][2], g_asmIndexTexMat[3][3]).xyzx);
            o1.xyz = (fxo_precise_2995).xyz;
            r0.xyz = asuint(fxo_ssa_2985_0).xyz;
            r0.w = asuint(fxo_ssa_2975_0).w;
            r1.xyzw = asuint(fxo_precise_2959).xyzw;
            r3.zw = asuint(fxo_ssa_2875_0).zw;
            r4.xyz = asuint(fxo_ssa_2967_0).xyz;
            r4.w = asuint(fxo_precise_2868).w;
            r5.xyzw = asuint(fxo_precise_2843).xyzw;
            r6.xyz = asuint(fxo_tmp_ssa_s699).xyz;
        }
        r6.w = asuint(fxo_tmp_ssa_s682).w;
        r7.xy = asuint(fxo_tmp_ssa_s156).xy;
        r7.zw = asuint(fxo_tmp_ssa_s160).zw;
        r8.xyz = asuint(fxo_tmp_ssa_s638).xyz;
        r9.x = fxo_tmp_ssa_s662.x;
        r9.y = fxo_tmp_ssa_s663.y;
        r9.z = fxo_tmp_ssa_s633.z;
        r9.w = asuint(fxo_tmp_ssa_s601).w;
        r10.xy = fxo_tmp_ssa_s252.xy;
        r10.zw = fxo_tmp_ssa_s253.zw;
        r11.xy = asuint(fxo_tmp_ssa_s651).xy;
        r11.z = fxo_tmp_ssa_s656.z;
        r11.w = fxo_tmp_ssa_s657.w;
        r12.xyz = asuint(fxo_tmp_ssa_s653).xyz;
        r13.xy = asuint(fxo_tmp_ssa_s568).xy;
        r13.z = fxo_tmp_ssa_s573.z;
        r13.w = fxo_tmp_ssa_s574.w;
        r14.xyz = asuint(fxo_tmp_ssa_s570).xyz;
    }
    if (VertexColorMode == 0 || VertexColorMode == 2 || VertexColorMode == 3) {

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
        uint fxo_expr_5 = fxo_tmp_ssa_s4.y;
        uint4 fxo_expr_6 = uint4(fxo_expr_5, fxo_expr_5, fxo_expr_5, fxo_expr_5);
        uint4 fxo_expr_7 = (fxo_expr_6 & uint4(1048575u, 4293918720u, 0u, 0u));
        uint4 fxo_ssa_195_0 = asuint((float4(uint4(fxo_expr_7.x, fxo_expr_7.x, fxo_expr_7.x, fxo_expr_7.x))));
        uint4 fxo_tmp_ssa_s22 = (uint4(fxo_tmp_ssa_s4.y, fxo_tmp_ssa_s4.y, fxo_tmp_ssa_s4.y, fxo_tmp_ssa_s4.y) >> ((20u).xxxx & 31u));
        uint4 fxo_tmp_ssa_s23 = asuint((float4(uint4(fxo_tmp_ssa_s22.y, fxo_tmp_ssa_s22.y, fxo_tmp_ssa_s22.y, fxo_tmp_ssa_s22.y))));
        precise float4 fxo_tmp_precise_s24 = (asfloat(uint4(fxo_tmp_ssa_s23.y, fxo_tmp_ssa_s23.y, fxo_tmp_ssa_s23.y, fxo_tmp_ssa_s23.y)) * (0.024420027f).xxxx);
        uint4 fxo_tmp_ssa_s25 = asuint((fxo_tmp_precise_s24));
        precise float4 fxo_precise_219 = mad(asfloat(uint4(fxo_ssa_195_0.w, fxo_ssa_195_0.w, fxo_ssa_195_0.w, fxo_ssa_195_0.w)), (9.5367526e-05f).xxxx, (-asfloat(uint4(fxo_tmp_ssa_s7.w, fxo_tmp_ssa_s7.w, fxo_tmp_ssa_s7.w, fxo_tmp_ssa_s7.w))));
        uint4 fxo_ssa_219_0 = asuint((fxo_precise_219));
        uint fxo_expr_8 = asuint(fxo_ssa_219_0).w;
        uint4 fxo_ssa_229_0 = asuint((max(asfloat(uint4(fxo_expr_8, fxo_expr_8, fxo_expr_8, fxo_expr_8)), (0.0f).xxxx)));
        uint fxo_tmp_expr_s30 = asuint(fxo_tmp_ssa_s25).x;
        uint4 fxo_tmp_ssa_s31 = asuint(((1.0f / asfloat(uint4(fxo_tmp_expr_s30, fxo_tmp_expr_s30, fxo_tmp_expr_s30, fxo_tmp_expr_s30)))));
        precise float4 fxo_precise_241 = saturate((asfloat(uint4(fxo_ssa_229_0.w, fxo_ssa_229_0.w, fxo_ssa_229_0.w, fxo_ssa_229_0.w)) * asfloat(uint4(fxo_tmp_ssa_s31.x, fxo_tmp_ssa_s31.x, fxo_tmp_ssa_s31.x, fxo_tmp_ssa_s31.x))));
        uint4 fxo_ssa_241_0 = asuint((fxo_precise_241));
        precise float4 fxo_precise_248 = ((-asfloat(uint4(asuint(fxo_ssa_241_0).x, asuint(fxo_ssa_241_0).x, asuint(fxo_ssa_241_0).x, asuint(fxo_ssa_241_0).x))) + (1.0f).xxxx);
        uint4 fxo_ssa_248_0 = asuint((fxo_precise_248));
        uint fxo_expr_10 = fxo_tmp_ssa_s6.z;
        uint4 fxo_expr_11 = uint4(fxo_expr_10, fxo_expr_10, fxo_expr_10, fxo_expr_10);
        int4 fxo_expr_12 = (fxo_expr_11 * (747796405u).xxxx);
        int4 fxo_expr_13 = (fxo_expr_12 + (2891336453u).xxxx);
        uint4 fxo_ssa_265_0 = (uint4(fxo_expr_13.x, fxo_expr_13.x, fxo_expr_13.x, fxo_expr_13.x) >> ((28u).xxxx & 31u));
        uint fxo_expr_14 = fxo_tmp_ssa_s6.z;
        uint4 fxo_expr_15 = uint4(fxo_expr_14, fxo_expr_14, fxo_expr_14, fxo_expr_14);
        int4 fxo_expr_16 = (fxo_expr_15 * (747796405u).xxxx);
        int4 fxo_expr_17 = (fxo_expr_16 + (2891336453u).xxxx);
        uint fxo_expr_18 = fxo_ssa_265_0.z;
        uint4 fxo_expr_19 = uint4(fxo_expr_18, fxo_expr_18, fxo_expr_18, fxo_expr_18);
        uint4 fxo_expr_20 = (fxo_expr_19 + (4u).xxxx);
        uint4 fxo_ssa_279_0 = (uint4(fxo_expr_17.x, fxo_expr_17.x, fxo_expr_17.x, fxo_expr_17.x) >> (uint4(asint(fxo_expr_20).z, asint(fxo_expr_20).z, asint(fxo_expr_20).z, asint(fxo_expr_20).z) & 31u));
        uint fxo_expr_21 = fxo_tmp_ssa_s6.z;
        uint4 fxo_expr_22 = uint4(fxo_expr_21, fxo_expr_21, fxo_expr_21, fxo_expr_21);
        int4 fxo_expr_23 = (fxo_expr_22 * (747796405u).xxxx);
        int4 fxo_expr_24 = (fxo_expr_23 + (2891336453u).xxxx);
        uint4 fxo_expr_25 = uint4(fxo_expr_24.x, fxo_expr_24.x, fxo_expr_24.x, fxo_expr_24.x);
        uint fxo_expr_26 = fxo_ssa_279_0.z;
        uint4 fxo_expr_27 = uint4(fxo_expr_26, fxo_expr_26, fxo_expr_26, fxo_expr_26);
        uint4 fxo_expr_28 = (asuint(fxo_expr_25) ^ asuint(fxo_expr_27));
        uint4 fxo_expr_29 = uint4(fxo_expr_28.x, fxo_expr_28.x, fxo_expr_28.x, fxo_expr_28.x);
        uint4 fxo_expr_30 = (fxo_expr_29 * asuint((5.638329e-29f).xxxx));
        uint4 fxo_ssa_301_0 = (uint4(fxo_expr_30.x, fxo_expr_30.x, fxo_expr_30.x, fxo_expr_30.x) >> ((22u).xxxx & 31u));
        uint4 fxo_expr_31 = uint4(fxo_expr_28.x, fxo_expr_28.x, fxo_expr_28.x, fxo_expr_28.x);
        uint4 fxo_expr_32 = (fxo_expr_31 * asuint((5.638329e-29f).xxxx));
        uint4 fxo_expr_33 = uint4(fxo_expr_32.x, fxo_expr_32.x, fxo_expr_32.x, fxo_expr_32.x);
        uint fxo_expr_34 = fxo_ssa_301_0.z;
        uint4 fxo_expr_35 = uint4(fxo_expr_34, fxo_expr_34, fxo_expr_34, fxo_expr_34);
        uint4 fxo_expr_36 = (asuint(fxo_expr_33) ^ asuint(fxo_expr_35));
        uint fxo_expr_37 = fxo_tmp_ssa_s4.y;
        uint4 fxo_expr_38 = uint4(fxo_expr_37, fxo_expr_37, fxo_expr_37, fxo_expr_37);
        uint4 fxo_expr_39 = (fxo_expr_38 & uint4(1048575u, 4293918720u, 0u, 0u));
        uint4 fxo_expr_40 = uint4(fxo_expr_36.x, fxo_expr_36.x, fxo_expr_36.x, fxo_expr_36.x);
        uint4 fxo_expr_41 = uint4(fxo_expr_39.y, fxo_expr_39.y, fxo_expr_39.y, fxo_expr_39.y);
        uint4 fxo_expr_42 = (fxo_expr_40 + fxo_expr_41);
        int4 fxo_expr_43 = asint(fxo_expr_42);
        uint4 fxo_expr_44 = uint4(fxo_expr_43.x, fxo_expr_43.x, fxo_expr_43.x, fxo_expr_43.x);
        int4 fxo_expr_45 = (fxo_expr_44 * (747796405u).xxxx);
        int4 fxo_expr_46 = (fxo_expr_45 + (2891336453u).xxxx);
        uint4 fxo_ssa_331_0 = (uint4(fxo_expr_46.x, fxo_expr_46.x, fxo_expr_46.x, fxo_expr_46.x) >> ((28u).xxxx & 31u));
        int4 fxo_expr_47 = asint(fxo_expr_42);
        uint4 fxo_expr_48 = uint4(fxo_expr_47.x, fxo_expr_47.x, fxo_expr_47.x, fxo_expr_47.x);
        int4 fxo_expr_49 = (fxo_expr_48 * (747796405u).xxxx);
        int4 fxo_expr_50 = (fxo_expr_49 + (2891336453u).xxxx);
        uint fxo_expr_51 = fxo_ssa_331_0.y;
        uint4 fxo_expr_52 = uint4(fxo_expr_51, fxo_expr_51, fxo_expr_51, fxo_expr_51);
        uint4 fxo_expr_53 = (fxo_expr_52 + (4u).xxxx);
        uint4 fxo_ssa_345_0 = (uint4(fxo_expr_50.x, fxo_expr_50.x, fxo_expr_50.x, fxo_expr_50.x) >> (uint4(asint(fxo_expr_53).y, asint(fxo_expr_53).y, asint(fxo_expr_53).y, asint(fxo_expr_53).y) & 31u));
        int4 fxo_expr_54 = asint(fxo_expr_42);
        uint4 fxo_expr_55 = uint4(fxo_expr_54.x, fxo_expr_54.x, fxo_expr_54.x, fxo_expr_54.x);
        int4 fxo_expr_56 = (fxo_expr_55 * (747796405u).xxxx);
        int4 fxo_expr_57 = (fxo_expr_56 + (2891336453u).xxxx);
        uint4 fxo_expr_58 = uint4(fxo_expr_57.x, fxo_expr_57.x, fxo_expr_57.x, fxo_expr_57.x);
        uint fxo_expr_59 = fxo_ssa_345_0.y;
        uint4 fxo_expr_60 = uint4(fxo_expr_59, fxo_expr_59, fxo_expr_59, fxo_expr_59);
        uint4 fxo_expr_61 = (asuint(fxo_expr_58) ^ asuint(fxo_expr_60));
        uint4 fxo_expr_62 = uint4(fxo_expr_61.x, fxo_expr_61.x, fxo_expr_61.x, fxo_expr_61.x);
        uint4 fxo_expr_63 = (fxo_expr_62 * asuint((5.638329e-29f).xxxx));
        uint4 fxo_ssa_367_0 = (uint4(fxo_expr_63.x, fxo_expr_63.x, fxo_expr_63.x, fxo_expr_63.x) >> ((22u).xxxx & 31u));
        uint4 fxo_expr_64 = uint4(fxo_expr_61.x, fxo_expr_61.x, fxo_expr_61.x, fxo_expr_61.x);
        uint4 fxo_expr_65 = (fxo_expr_64 * asuint((5.638329e-29f).xxxx));
        r0.x = fxo_tmp_ssa_s1.x;
        r0.y = fxo_tmp_ssa_s23.y;
        r0.z = fxo_tmp_ssa_s6.z;
        r0.w = fxo_ssa_229_0.w;
        r1.x = (asuint(uint4(fxo_expr_65.x, fxo_expr_65.x, fxo_expr_65.x, fxo_expr_65.x)) ^ asuint(uint4(fxo_ssa_367_0.y, fxo_ssa_367_0.y, fxo_ssa_367_0.y, fxo_ssa_367_0.y))).x;
        r1.y = fxo_ssa_367_0.y;
        r1.z = fxo_ssa_301_0.z;
        r1.w = fxo_tmp_ssa_s7.w;
        r2.xyz = fxo_tmp_ssa_s17.xyz;
        r2.w = fxo_tmp_ssa_s9.w;
        r3.x = asuint(fxo_ssa_248_0).x;
        if (asuint((asuint(float4(g_additionalStageDissolveFactor, asfloat((g_useLifetimeForDissolve) ? 0xffffffffu : 0u), asfloat((g_useLifetimeUVOffsetForDissolve) ? 0xffffffffu : 0u), asfloat((g_useSizeTimeline) ? 0xffffffffu : 0u)).wwww)).x) != 0u) {
            precise float4 fxo_tmp_precise_s438 = mad(asfloat(r3.xxxx), (0.984375f).xxxx, (0.0078125f).xxxx);
            uint4 fxo_tmp_ssa_s439 = asuint((fxo_tmp_precise_s438));
            r4.x = fxo_tmp_ssa_s439.x;
            r4.y = asuint(((0.5f).xxxx)).y;
            r4.z = asuint((float4(asfloat((g_useDitherOverLifetime) ? 0xffffffffu : 0u), asfloat((g_useGradient) ? 0xffffffffu : 0u), asfloat((g_useTemperatureGradient) ? 0xffffffffu : 0u), g_sizeOverLifetime).wwww)).z;
            r1.w = asuint((g_particleCurves.SampleLevel(SS_FILTER_LINEAR_ADDRESS_CLAMP_shared, asfloat(r4.xyzx).xyz, (0.0f).xxxx.x).yzwx)).w;
            precise float4 fxo_tmp_precise_s440 = (asfloat(r0.zzzz) * asfloat(r1.wwww));
            uint4 fxo_tmp_ssa_s441 = asuint((fxo_tmp_precise_s440));
            r0.z = fxo_tmp_ssa_s441.z;
        }
        if (asuint((asuint(float4(asfloat(g_fieldOffsets[0][0]), asfloat(g_fieldOffsets[0][1]), asfloat(g_fieldOffsets[0][2]), asfloat(g_fieldOffsets[0][3])).wwww)).x) != 0u) {
            r0.x = (((r0.xxxx * asuint(float4(asfloat(g_particleStride), asfloat(g_systemGpuId), asfloat(g_particleBufferCapacity), asfloat((g_physicalBaseEffect) ? 0xffffffffu : 0u)).xxxx)) + asuint(float4(asfloat(g_fieldOffsets[0][0]), asfloat(g_fieldOffsets[0][1]), asfloat(g_fieldOffsets[0][2]), asfloat(g_fieldOffsets[0][3])).wwww))).x;
            r3.zw = asuint((asfloat(g_particlesStatic.Load4(asuint(r0.xxxx).x)).xxxy)).zw;
            r4.xy = (r3.zzzz >> (uint4(17u, 6u, 0u, 0u) & 31u)).xy;
            r4.xy = ((r4.xyxx & uint4(32752u, 32752u, 0u, 0u))).xy;
            r4.xy = asuint((float4(f16tof32(asuint(r4.xyxx).x), f16tof32(asuint(r4.xyxx).y), f16tof32(asuint(r4.xyxx).z), f16tof32(asuint(r4.xyxx).w)))).xy;
            r0.x = ((uint4)((asuint((0u).xxxx) & ~(((0xffffffffu >> ((32u - min(asuint((10u).xxxx), 32u)) & 31u)) & ((0u).xxxx - uint4(min(asuint((10u).xxxx), 32u) != 0u))) << (asuint((5u).xxxx) & 31u))) | ((asuint(r3.zzzz) << (asuint((5u).xxxx) & 31u)) & (((0xffffffffu >> ((32u - min(asuint((10u).xxxx), 32u)) & 31u)) & ((0u).xxxx - uint4(min(asuint((10u).xxxx), 32u) != 0u))) << (asuint((5u).xxxx) & 31u))))).x;
            r4.z = asuint((float4(f16tof32(asuint(r0.xxxx).x), f16tof32(asuint(r0.xxxx).y), f16tof32(asuint(r0.xxxx).z), f16tof32(asuint(r0.xxxx).w)))).z;
            precise float4 fxo_tmp_precise_s442 = mad(asfloat(r4.xyzx), float4(2.0f, 2.0f, 2.0f, 0.0f), float4(-1.0f, -1.0f, -1.0f, 0.0f));
            uint4 fxo_tmp_ssa_s443 = asuint((fxo_tmp_precise_s442));
            r4.xyz = fxo_tmp_ssa_s443.xyz;
            precise float4 fxo_tmp_precise_s444 = (asfloat(r3.wwww) * (3.1415927f).xxxx);
            uint4 fxo_tmp_ssa_s445 = asuint((fxo_tmp_precise_s444));
            r0.x = fxo_tmp_ssa_s445.x;
            r0.x = asuint((sin(asfloat(r0.xxxx)))).x;
            r5.x = asuint((cos(asfloat(r0.xxxx)))).x;
            precise float4 fxo_tmp_precise_s446 = (asfloat(r0.xxxx) * asfloat(r4.xyzx));
            uint4 fxo_tmp_ssa_s447 = asuint((fxo_tmp_precise_s446));
            r4.xyz = fxo_tmp_ssa_s447.xyz;
            r3.y = r1.xxxx.y;
        }
        else {
            if (asuint((asuint(float4(asfloat((g_rotate) ? 0xffffffffu : 0u), asfloat((g_useRandomGradient) ? 0xffffffffu : 0u), g_randomGradientColor, 0.0f).xxxx)).x) != 0u) {
                precise float4 fxo_tmp_precise_s448 = mad(asfloat(r0.yyyy), (0.024420027f).xxxx, (-asfloat(r0.wwww)));
                uint4 fxo_tmp_ssa_s449 = asuint((fxo_tmp_precise_s448));
                r0.x = fxo_tmp_ssa_s449.x;
                r1.yz = (asint((r1.xxxx + uint4(0u, 1u, 2u, 0u)))).yz;
                r6.xyzw = (((r1.xyzx * uint4(1664525u, 1664525u, 1664525u, 747796405u)) + uint4(1013904223u, 1013904223u, 1013904223u, 2891336453u))).xyzw;
                r7.x = (((r6.yyyy * r6.zzzz) + r6.xxxx)).x;
                r7.y = (((r6.zzzz * r7.xxxx) + r6.yyyy)).y;
                r7.z = (((r7.xxxx * r7.yyyy) + r6.zzzz)).z;
                r1.yzw = (r7.xxyz >> (uint4(0u, 16u, 16u, 16u) & 31u)).yzw;
                r1.yzw = ((uint4)((asuint(r1.yyzw) ^ asuint(r7.xxyz)))).yzw;
                r6.x = (((r1.zzzz * r1.wwww) + r1.yyyy)).x;
                r6.y = (((r1.wwww * r6.xxxx) + r1.zzzz)).y;
                r6.z = (((r6.xxxx * r6.yyyy) + r1.wwww)).z;
                r1.yzw = (r6.xxyz >> (uint4(0u, 9u, 9u, 9u) & 31u)).yzw;
                r1.yzw = (asint((r1.yyzw + uint4(0u, 1065353216u, 1065353216u, 1065353216u)))).yzw;
                precise float4 fxo_tmp_precise_s450 = (asfloat(r1.yyzw) + float4(0.0f, -1.0f, -1.0f, -1.0f));
                uint4 fxo_tmp_ssa_s451 = asuint((fxo_tmp_precise_s450));
                r1.yzw = fxo_tmp_ssa_s451.yzw;
                r1.yzw = asuint((asuint(float4(asfloat((g_randomAngle) ? 0xffffffffu : 0u), asfloat((g_randomAxis) ? 0xffffffffu : 0u), 0.0f, 0.0f).yyyy) != 0u ? asfloat(r1.yyzw) : float4(g_rotationParams0.x, g_rotationParams0.y, g_rotationParams0.z, g_rotationParams0.w).xxyz)).yzw;
                r0.y = asuint((dot(asfloat(r1.yzwy).xyz, asfloat(r1.yzwy).xyz).xxxx)).y;
                r0.w = asuint((asfloat(((asfloat(r0.yyyy) == (0.0f).xxxx)) ? 0xffffffffu : 0u))).w;
                r0.y = asuint((rsqrt(asfloat(r0.yyyy)))).y;
                precise float4 fxo_tmp_precise_s452 = (asfloat(r0.yyyy) * asfloat(r1.yyzw));
                uint4 fxo_tmp_ssa_s453 = asuint((fxo_tmp_precise_s452));
                r1.yzw = fxo_tmp_ssa_s453.yzw;
                r1.yzw = asuint((asuint(asfloat(r0.wwww)) != 0u ? float4(0.0f, 0.0f, 0.0f, 0.0f) : asfloat(r1.yyzw))).yzw;
                r0.y = (r6.wwww >> ((28u).xxxx & 31u)).y;
                r0.y = (asint((r0.yyyy + (4u).xxxx))).y;
                r0.y = (r6.wwww >> (r0.yyyy & 31u)).y;
                r0.y = ((uint4)((asuint(r6.wwww) ^ asuint(r0.yyyy)))).y;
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
                precise float4 fxo_tmp_precise_s454 = (asfloat(r0.wwww) + (-1.0f).xxxx);
                uint4 fxo_tmp_ssa_s455 = asuint((fxo_tmp_precise_s454));
                r0.w = fxo_tmp_ssa_s455.w;
                precise float4 fxo_tmp_expr_s456 = float4(g_rotationParams2.x, g_rotationParams2.y, g_rotationParams2.z, g_rotationParams2.w);
                precise float4 fxo_tmp_precise_s457 = ((-fxo_tmp_expr_s456.xxxx) + fxo_tmp_expr_s456.yyyy);
                uint4 fxo_tmp_ssa_s458 = asuint((fxo_tmp_precise_s457));
                r3.z = fxo_tmp_ssa_s458.z;
                precise float4 fxo_tmp_precise_s459 = mad(asfloat(r0.wwww), asfloat(r3.zzzz), float4(g_rotationParams2.x, g_rotationParams2.y, g_rotationParams2.z, g_rotationParams2.w).xxxx);
                uint4 fxo_tmp_ssa_s460 = asuint((fxo_tmp_precise_s459));
                r0.w = fxo_tmp_ssa_s460.w;
                r0.y = (((r0.yyyy * (747796405u).xxxx) + (2891336453u).xxxx)).y;
                r3.z = (r0.yyyy >> ((28u).xxxx & 31u)).z;
                r3.z = (asint((r3.zzzz + (4u).xxxx))).z;
                r3.z = (r0.yyyy >> (r3.zzzz & 31u)).z;
                r0.y = ((uint4)((asuint(r0.yyyy) ^ asuint(r3.zzzz)))).y;
                r0.y = ((r0.yyyy * asuint((5.638329e-29f).xxxx))).y;
                r3.z = (r0.yyyy >> ((22u).xxxx & 31u)).z;
                r3.y = ((uint4)((asuint(r0.yyyy) ^ asuint(r3.zzzz)))).y;
                r0.y = (r3.yyyy >> ((9u).xxxx & 31u)).y;
                r0.y = (asint((r0.yyyy + (1065353216u).xxxx))).y;
                precise float4 fxo_tmp_precise_s461 = (asfloat(r0.yyyy) + (-1.0f).xxxx);
                uint4 fxo_tmp_ssa_s462 = asuint((fxo_tmp_precise_s461));
                r0.y = fxo_tmp_ssa_s462.y;
                precise float4 fxo_tmp_precise_s463 = (asfloat(r0.yyyy) * (6.2831855f).xxxx);
                uint4 fxo_tmp_ssa_s464 = asuint((fxo_tmp_precise_s463));
                r3.z = fxo_tmp_ssa_s464.z;
                precise float4 fxo_tmp_expr_s465 = float4(g_rotationParams1.x, g_rotationParams1.y, g_rotationParams1.z, g_rotationParams1.w);
                precise float4 fxo_tmp_precise_s466 = ((-fxo_tmp_expr_s465.xxxx) + fxo_tmp_expr_s465.yyyy);
                uint4 fxo_tmp_ssa_s467 = asuint((fxo_tmp_precise_s466));
                r3.w = fxo_tmp_ssa_s467.w;
                precise float4 fxo_tmp_precise_s468 = mad(asfloat(r0.yyyy), asfloat(r3.wwww), float4(g_rotationParams1.x, g_rotationParams1.y, g_rotationParams1.z, g_rotationParams1.w).xxxx);
                uint4 fxo_tmp_ssa_s469 = asuint((fxo_tmp_precise_s468));
                r0.y = fxo_tmp_ssa_s469.y;
                precise float4 fxo_tmp_precise_s470 = (asfloat(r0.yyyy) * (0.017453292f).xxxx);
                uint4 fxo_tmp_ssa_s471 = asuint((fxo_tmp_precise_s470));
                r0.y = fxo_tmp_ssa_s471.y;
                r0.y = asuint((asuint(float4(asfloat((g_randomAngle) ? 0xffffffffu : 0u), asfloat((g_randomAxis) ? 0xffffffffu : 0u), 0.0f, 0.0f).xxxx) != 0u ? asfloat(r3.zzzz) : asfloat(r0.yyyy))).y;
                precise float4 fxo_tmp_precise_s472 = mad(asfloat(r0.wwww), asfloat(r0.xxxx), asfloat(r0.yyyy));
                uint4 fxo_tmp_ssa_s473 = asuint((fxo_tmp_precise_s472));
                r0.x = fxo_tmp_ssa_s473.x;
                precise float4 fxo_tmp_precise_s474 = (asfloat(r0.xxxx) * (0.5f).xxxx);
                uint4 fxo_tmp_ssa_s475 = asuint((fxo_tmp_precise_s474));
                r0.x = fxo_tmp_ssa_s475.x;
                r0.x = asuint((sin(asfloat(r0.xxxx)))).x;
                r5.x = asuint((cos(asfloat(r0.xxxx)))).x;
                precise float4 fxo_tmp_precise_s476 = (asfloat(r0.xxxx) * asfloat(r1.yzwy));
                uint4 fxo_tmp_ssa_s477 = asuint((fxo_tmp_precise_s476));
                r4.xyz = fxo_tmp_ssa_s477.xyz;
            }
            else {
                r4.xyz = asuint((float4(0.0f, 0.0f, 0.0f, 0.0f))).xyz;
                r5.x = asuint(((1.0f).xxxx)).x;
                r3.y = r1.xxxx.y;
            }
        }
        if (asuint((asuint(float4(asfloat((g_useDitherOverLifetime) ? 0xffffffffu : 0u), asfloat((g_useGradient) ? 0xffffffffu : 0u), asfloat((g_useTemperatureGradient) ? 0xffffffffu : 0u), g_sizeOverLifetime).xxxx)).x) != 0u) {
            precise float4 fxo_tmp_precise_s478 = mad(asfloat(r3.xxxx), (0.984375f).xxxx, (0.0078125f).xxxx);
            uint4 fxo_tmp_ssa_s479 = asuint((fxo_tmp_precise_s478));
            r1.x = fxo_tmp_ssa_s479.x;
            r1.y = asuint(((0.5f).xxxx)).y;
            r1.z = asuint((float4(g_ditheringOverLifetime, g_colorOverLifetime, g_colorOverTemperature, 0.0f).xxxx)).z;
            r2.w = asuint((g_particleCurves.SampleLevel(SS_FILTER_LINEAR_ADDRESS_CLAMP_shared, asfloat(r1.xyzx).xyz, (0.0f).xxxx.x).yzwx)).w;
        }
        else {
            r2.w = asuint(((1.0f).xxxx)).w;
        }
        uint4 fxo_tmp_ssa_s75 = (asint((asuint(float4(asfloat(g_framesXY), g_arrayLength, g_parallax, g_UVscale).xxxx) + (4294967295u).xxxx)));
        uint4 fxo_tmp_ssa_s76 = asuint((float4(asint(asuint(float4(asfloat(g_framesXY), g_arrayLength, g_parallax, g_UVscale).xxxx)))));
        precise float4 fxo_tmp_precise_s77 = (float4(1.0f, 1.0f, 1.0f, 1.0f) / asfloat(uint4(fxo_tmp_ssa_s76.y, fxo_tmp_ssa_s76.y, fxo_tmp_ssa_s76.y, fxo_tmp_ssa_s76.y)));
        uint4 fxo_tmp_ssa_s78 = asuint((fxo_tmp_precise_s77));
        uint4 fxo_tmp_ssa_s79 = asuint((float4(asint(uint4(fxo_tmp_ssa_s75.x, fxo_tmp_ssa_s75.x, fxo_tmp_ssa_s75.x, fxo_tmp_ssa_s75.x)))));
        precise float4 fxo_tmp_precise_s80 = (float4(1.0f, 1.0f, 1.0f, 1.0f) / asfloat(uint4(fxo_tmp_ssa_s79.x, fxo_tmp_ssa_s79.x, fxo_tmp_ssa_s79.x, fxo_tmp_ssa_s79.x)));
        uint4 fxo_tmp_ssa_s81 = asuint((fxo_tmp_precise_s80));
        precise float4 fxo_tmp_precise_s82 = (float4(1.0f, 1.0f, 1.0f, 1.0f) / float4(asfloat(g_framesXY), g_arrayLength, g_parallax, g_UVscale).wwww);
        uint4 fxo_tmp_ssa_s83 = asuint((fxo_tmp_precise_s82));
        float4 fxo_tmp_expr_s84 = float4(g_sunLight.m_dir.x, g_sunLight.m_dir.y, g_sunLight.m_dir.z, 0.0f);
        float4 fxo_tmp_expr_s85 = (-fxo_tmp_expr_s84.xyzx);
        float4 fxo_tmp_expr_s86 = dot(fxo_tmp_expr_s85.xyz, fxo_tmp_expr_s85.xyz).xxxx;
        uint4 fxo_tmp_ssa_s87 = asuint((rsqrt(asfloat(uint4(asuint(fxo_tmp_expr_s86).y, asuint(fxo_tmp_expr_s86).y, asuint(fxo_tmp_expr_s86).y, asuint(fxo_tmp_expr_s86).y)))));
        precise float4 fxo_tmp_precise_s88 = (asfloat(uint4(fxo_tmp_ssa_s87.y, fxo_tmp_ssa_s87.y, fxo_tmp_ssa_s87.y, fxo_tmp_ssa_s87.y)) * (-float4(g_sunLight.m_dir.x, g_sunLight.m_dir.y, g_sunLight.m_dir.z, 0.0f).yyzx));
        uint4 fxo_tmp_ssa_s89 = asuint((fxo_tmp_precise_s88));
        precise float4 fxo_tmp_precise_s90 = (asfloat(uint4(asuint(fxo_tmp_ssa_s89).z, asuint(fxo_tmp_ssa_s89).z, asuint(fxo_tmp_ssa_s89).y, asuint(fxo_tmp_ssa_s89).w)) * asfloat(r4.xxzy));
        uint4 fxo_tmp_ssa_s91 = asuint((fxo_tmp_precise_s90));
        precise float4 fxo_tmp_precise_s92 = mad(asfloat(r4.zzyx), asfloat(uint4(asuint(fxo_tmp_ssa_s89).w, asuint(fxo_tmp_ssa_s89).w, asuint(fxo_tmp_ssa_s89).z, asuint(fxo_tmp_ssa_s89).y)), (-asfloat(uint4(asuint(fxo_tmp_ssa_s91).y, asuint(fxo_tmp_ssa_s91).y, asuint(fxo_tmp_ssa_s91).z, asuint(fxo_tmp_ssa_s91).w))));
        uint4 fxo_tmp_ssa_s93 = asuint((fxo_tmp_precise_s92));
        precise float4 fxo_tmp_precise_s94 = mad(asfloat(uint4(r5.x, r5.x, r5.x, r5.x)), asfloat(uint4(asuint(fxo_tmp_ssa_s89).y, asuint(fxo_tmp_ssa_s89).y, asuint(fxo_tmp_ssa_s89).w, asuint(fxo_tmp_ssa_s89).z)), asfloat(uint4(asuint(fxo_tmp_ssa_s93).y, asuint(fxo_tmp_ssa_s93).y, asuint(fxo_tmp_ssa_s93).z, asuint(fxo_tmp_ssa_s93).w)));
        uint4 fxo_tmp_ssa_s95 = asuint((fxo_tmp_precise_s94));
        precise float4 fxo_tmp_precise_s96 = (asfloat(r4.zyxz) * asfloat(uint4(asuint(fxo_tmp_ssa_s95).y, asuint(fxo_tmp_ssa_s95).z, asuint(fxo_tmp_ssa_s95).w, asuint(fxo_tmp_ssa_s95).y)));
        uint4 fxo_tmp_ssa_s97 = asuint((fxo_tmp_precise_s96));
        precise float4 fxo_tmp_precise_s98 = mad(asfloat(r4.yyxz), asfloat(uint4(asuint(fxo_tmp_ssa_s95).w, asuint(fxo_tmp_ssa_s95).w, asuint(fxo_tmp_ssa_s95).y, asuint(fxo_tmp_ssa_s95).z)), (-asfloat(uint4(asuint(fxo_tmp_ssa_s97).x, asuint(fxo_tmp_ssa_s97).x, asuint(fxo_tmp_ssa_s97).y, asuint(fxo_tmp_ssa_s97).z))));
        uint4 fxo_tmp_ssa_s99 = asuint((fxo_tmp_precise_s98));
        precise float4 fxo_tmp_precise_s100 = mad(asfloat(uint4(asuint(fxo_tmp_ssa_s99).y, asuint(fxo_tmp_ssa_s99).y, asuint(fxo_tmp_ssa_s99).z, asuint(fxo_tmp_ssa_s99).w)), float4(0.0f, 2.0f, 2.0f, 2.0f), asfloat(uint4(asuint(fxo_tmp_ssa_s89).w, asuint(fxo_tmp_ssa_s89).w, asuint(fxo_tmp_ssa_s89).z, asuint(fxo_tmp_ssa_s89).y)));
        uint4 fxo_tmp_ssa_s101 = asuint((fxo_tmp_precise_s100));
        precise float4 fxo_tmp_precise_s102 = (asfloat(uint4(asuint(fxo_tmp_ssa_s89).z, asuint(fxo_tmp_ssa_s89).w, asuint(fxo_tmp_ssa_s89).y, asuint(fxo_tmp_ssa_s89).z)) * float4(1.0f, 0.0f, 0.0f, 0.0f));
        uint4 fxo_tmp_ssa_s103 = asuint((fxo_tmp_precise_s102));
        precise float4 fxo_tmp_precise_s104 = mad(asfloat(uint4(asuint(fxo_tmp_ssa_s89).y, asuint(fxo_tmp_ssa_s89).z, asuint(fxo_tmp_ssa_s89).w, asuint(fxo_tmp_ssa_s89).y)), float4(0.0f, 0.0f, 1.0f, 0.0f), (-asfloat(uint4(asuint(fxo_tmp_ssa_s103).x, asuint(fxo_tmp_ssa_s103).y, asuint(fxo_tmp_ssa_s103).z, asuint(fxo_tmp_ssa_s103).x))));
        uint4 fxo_tmp_ssa_s105 = asuint((fxo_tmp_precise_s104));
        uint4 fxo_tmp_expr_s106 = asuint(fxo_tmp_ssa_s105);
        uint4 fxo_tmp_expr_s107 = uint4(fxo_tmp_expr_s106.x, fxo_tmp_expr_s106.z, fxo_tmp_expr_s106.x, fxo_tmp_expr_s106.x);
        float4 fxo_tmp_expr_s108 = asfloat(fxo_tmp_expr_s107);
        float4 fxo_tmp_expr_s109 = dot(fxo_tmp_expr_s108.xy, fxo_tmp_expr_s108.xy).xxxx;
        uint4 fxo_tmp_ssa_s110 = asuint((rsqrt(asfloat(uint4(asuint(fxo_tmp_expr_s109).z, asuint(fxo_tmp_expr_s109).z, asuint(fxo_tmp_expr_s109).z, asuint(fxo_tmp_expr_s109).z)))));
        precise float4 fxo_tmp_precise_s111 = (asfloat(uint4(fxo_tmp_ssa_s110.z, fxo_tmp_ssa_s110.z, fxo_tmp_ssa_s110.z, fxo_tmp_ssa_s110.z)) * asfloat(uint4(asuint(fxo_tmp_ssa_s105).x, asuint(fxo_tmp_ssa_s105).y, asuint(fxo_tmp_ssa_s105).z, asuint(fxo_tmp_ssa_s105).x)));
        uint4 fxo_tmp_ssa_s112 = asuint((fxo_tmp_precise_s111));
        precise float4 fxo_tmp_precise_s113 = (asfloat(uint4(asuint(fxo_tmp_ssa_s89).y, asuint(fxo_tmp_ssa_s89).z, asuint(fxo_tmp_ssa_s89).w, asuint(fxo_tmp_ssa_s89).y)) * asfloat(uint4(asuint(fxo_tmp_ssa_s112).z, asuint(fxo_tmp_ssa_s112).x, asuint(fxo_tmp_ssa_s112).y, asuint(fxo_tmp_ssa_s112).z)));
        uint4 fxo_tmp_ssa_s114 = asuint((fxo_tmp_precise_s113));
        precise float4 fxo_tmp_precise_s115 = mad(asfloat(uint4(asuint(fxo_tmp_ssa_s112).y, asuint(fxo_tmp_ssa_s112).y, asuint(fxo_tmp_ssa_s112).z, asuint(fxo_tmp_ssa_s112).x)), asfloat(uint4(asuint(fxo_tmp_ssa_s89).z, asuint(fxo_tmp_ssa_s89).z, asuint(fxo_tmp_ssa_s89).w, asuint(fxo_tmp_ssa_s89).y)), (-asfloat(uint4(asuint(fxo_tmp_ssa_s114).x, asuint(fxo_tmp_ssa_s114).x, asuint(fxo_tmp_ssa_s114).y, asuint(fxo_tmp_ssa_s114).z))));
        uint4 fxo_tmp_ssa_s116 = asuint((fxo_tmp_precise_s115));
        precise float4 fxo_tmp_precise_s117 = (asfloat(uint4(asuint(fxo_tmp_ssa_s116).y, asuint(fxo_tmp_ssa_s116).y, asuint(fxo_tmp_ssa_s116).z, asuint(fxo_tmp_ssa_s116).w)) * v0.yyyy);
        uint4 fxo_tmp_ssa_s118 = asuint((fxo_tmp_precise_s117));
        precise float4 fxo_tmp_precise_s119 = mad(asfloat(uint4(asuint(fxo_tmp_ssa_s112).x, asuint(fxo_tmp_ssa_s112).x, asuint(fxo_tmp_ssa_s112).y, asuint(fxo_tmp_ssa_s112).z)), v0.xxxx, asfloat(uint4(asuint(fxo_tmp_ssa_s118).y, asuint(fxo_tmp_ssa_s118).y, asuint(fxo_tmp_ssa_s118).z, asuint(fxo_tmp_ssa_s118).w)));
        uint4 fxo_tmp_ssa_s120 = asuint((fxo_tmp_precise_s119));
        precise float4 fxo_tmp_precise_s121 = (asfloat(uint4(asuint(fxo_tmp_ssa_s120).y, asuint(fxo_tmp_ssa_s120).z, asuint(fxo_tmp_ssa_s120).w, asuint(fxo_tmp_ssa_s120).y)) + float4(g_sunLight.m_dir.x, g_sunLight.m_dir.y, g_sunLight.m_dir.z, 0.0f).xyzx);
        uint4 fxo_tmp_ssa_s122 = asuint((fxo_tmp_precise_s121));
        precise float4 fxo_tmp_precise_s123 = (asfloat(r4.xyzx) * asfloat(uint4(asuint(fxo_tmp_ssa_s122).z, asuint(fxo_tmp_ssa_s122).x, asuint(fxo_tmp_ssa_s122).y, asuint(fxo_tmp_ssa_s122).z)));
        uint4 fxo_tmp_ssa_s124 = asuint((fxo_tmp_precise_s123));
        precise float4 fxo_tmp_precise_s125 = mad(asfloat(r4.zxyz), asfloat(uint4(asuint(fxo_tmp_ssa_s122).x, asuint(fxo_tmp_ssa_s122).y, asuint(fxo_tmp_ssa_s122).z, asuint(fxo_tmp_ssa_s122).x)), (-asfloat(uint4(asuint(fxo_tmp_ssa_s124).x, asuint(fxo_tmp_ssa_s124).y, asuint(fxo_tmp_ssa_s124).z, asuint(fxo_tmp_ssa_s124).x))));
        uint4 fxo_tmp_ssa_s126 = asuint((fxo_tmp_precise_s125));
        precise float4 fxo_tmp_precise_s127 = mad(asfloat(uint4(r5.x, r5.x, r5.x, r5.x)), asfloat(uint4(asuint(fxo_tmp_ssa_s122).y, asuint(fxo_tmp_ssa_s122).z, asuint(fxo_tmp_ssa_s122).x, asuint(fxo_tmp_ssa_s122).y)), asfloat(uint4(asuint(fxo_tmp_ssa_s126).x, asuint(fxo_tmp_ssa_s126).y, asuint(fxo_tmp_ssa_s126).z, asuint(fxo_tmp_ssa_s126).x)));
        uint4 fxo_tmp_ssa_s128 = asuint((fxo_tmp_precise_s127));
        precise float4 fxo_tmp_precise_s129 = (asfloat(r4.zxyz) * asfloat(uint4(asuint(fxo_tmp_ssa_s128).x, asuint(fxo_tmp_ssa_s128).y, asuint(fxo_tmp_ssa_s128).z, asuint(fxo_tmp_ssa_s128).x)));
        uint4 fxo_tmp_ssa_s130 = asuint((fxo_tmp_precise_s129));
        precise float4 fxo_tmp_precise_s131 = mad(asfloat(r4.yzxy), asfloat(uint4(asuint(fxo_tmp_ssa_s128).y, asuint(fxo_tmp_ssa_s128).z, asuint(fxo_tmp_ssa_s128).x, asuint(fxo_tmp_ssa_s128).y)), (-asfloat(uint4(asuint(fxo_tmp_ssa_s130).x, asuint(fxo_tmp_ssa_s130).y, asuint(fxo_tmp_ssa_s130).z, asuint(fxo_tmp_ssa_s130).x))));
        uint4 fxo_tmp_ssa_s132 = asuint((fxo_tmp_precise_s131));
        precise float4 fxo_tmp_precise_s133 = mad(asfloat(uint4(asuint(fxo_tmp_ssa_s132).x, asuint(fxo_tmp_ssa_s132).y, asuint(fxo_tmp_ssa_s132).z, asuint(fxo_tmp_ssa_s132).x)), float4(2.0f, 2.0f, 2.0f, 0.0f), asfloat(uint4(asuint(fxo_tmp_ssa_s122).x, asuint(fxo_tmp_ssa_s122).y, asuint(fxo_tmp_ssa_s122).z, asuint(fxo_tmp_ssa_s122).x)));
        uint4 fxo_tmp_ssa_s134 = asuint((fxo_tmp_precise_s133));
        uint4 fxo_tmp_expr_s135 = asuint(fxo_tmp_ssa_s101);
        uint4 fxo_tmp_expr_s136 = uint4(fxo_tmp_expr_s135.y, fxo_tmp_expr_s135.z, fxo_tmp_expr_s135.w, fxo_tmp_expr_s135.y);
        precise float4 fxo_tmp_expr_s137 = dot(float4(1.0f, 1.0f, 1.0f, 0.0f).xyz, abs(asfloat(fxo_tmp_expr_s136)).xyz).xxxx;
        precise float4 fxo_tmp_precise_s138 = (asfloat(uint4(fxo_tmp_expr_s135.y, fxo_tmp_expr_s135.y, fxo_tmp_expr_s135.z, fxo_tmp_expr_s135.w)) / asfloat(uint4(asuint(fxo_tmp_expr_s137).z, asuint(fxo_tmp_expr_s137).z, asuint(fxo_tmp_expr_s137).z, asuint(fxo_tmp_expr_s137).z)));
        uint4 fxo_tmp_ssa_s139 = asuint((fxo_tmp_precise_s138));
        uint fxo_tmp_expr_s140 = asuint(fxo_tmp_ssa_s139).w;
        precise float4 fxo_tmp_precise_s141 = ((-abs(asfloat(uint4(asuint(fxo_tmp_ssa_s139).z, asuint(fxo_tmp_ssa_s139).y, asuint(fxo_tmp_ssa_s139).z, asuint(fxo_tmp_ssa_s139).z)))) + float4(1.0f, 1.0f, 0.0f, 0.0f));
        uint4 fxo_tmp_ssa_s142 = asuint((fxo_tmp_precise_s141));
        uint4 fxo_tmp_ssa_s143 = asuint((asfloat(((asfloat(uint4(asuint(fxo_tmp_ssa_s139).y, asuint(fxo_tmp_ssa_s139).y, asuint(fxo_tmp_ssa_s139).y, asuint(fxo_tmp_ssa_s139).z)) >= float4(0.0f, 0.0f, 0.0f, 0.0f))) ? 0xffffffffu : 0u)));
        uint fxo_tmp_expr_s144 = fxo_tmp_ssa_s143.z;
        uint4 fxo_tmp_expr_s145 = uint4(fxo_tmp_expr_s144, fxo_tmp_expr_s144, fxo_tmp_expr_s144, fxo_tmp_ssa_s143.w);
        precise float4 fxo_tmp_expr_s146 = (asuint(asfloat(fxo_tmp_expr_s145)) != 0u ? float4(0.0f, 0.0f, 1.0f, 1.0f) : float4(0.0f, 0.0f, -1.0f, -1.0f));
        precise float4 fxo_tmp_precise_s147 = (asfloat(uint4(asuint(fxo_tmp_expr_s146).z, asuint(fxo_tmp_expr_s146).w, asuint(fxo_tmp_expr_s146).z, asuint(fxo_tmp_expr_s146).z)) * asfloat(uint4(asuint(fxo_tmp_ssa_s142).x, asuint(fxo_tmp_ssa_s142).y, asuint(fxo_tmp_ssa_s142).x, asuint(fxo_tmp_ssa_s142).x)));
        uint4 fxo_tmp_ssa_s148 = asuint((fxo_tmp_precise_s147));
        uint4 fxo_tmp_expr_s149 = uint4(fxo_tmp_expr_s140, fxo_tmp_expr_s140, fxo_tmp_expr_s140, fxo_tmp_expr_s140);
        bool4 fxo_tmp_expr_s150 = ((0.0f).xxxx >= asfloat(fxo_tmp_expr_s149));
        float4 fxo_tmp_expr_s151 = asfloat((fxo_tmp_expr_s150) ? 0xffffffffu : 0u);
        uint4 fxo_tmp_ssa_s152 = asuint((asuint(asfloat(uint4(asuint(fxo_tmp_expr_s151).z, asuint(fxo_tmp_expr_s151).z, asuint(fxo_tmp_expr_s151).z, asuint(fxo_tmp_expr_s151).z))) != 0u ? asfloat(uint4(asuint(fxo_tmp_ssa_s148).x, asuint(fxo_tmp_ssa_s148).x, asuint(fxo_tmp_ssa_s148).x, asuint(fxo_tmp_ssa_s148).y)) : asfloat(uint4(asuint(fxo_tmp_ssa_s139).y, asuint(fxo_tmp_ssa_s139).y, asuint(fxo_tmp_ssa_s139).y, asuint(fxo_tmp_ssa_s139).z))));
        precise float4 fxo_tmp_precise_s153 = mad(asfloat(uint4(fxo_tmp_ssa_s152.z, fxo_tmp_ssa_s152.z, fxo_tmp_ssa_s152.z, fxo_tmp_ssa_s152.w)), float4(0.0f, 0.0f, 0.5f, 0.5f), float4(0.0f, 0.0f, 0.5f, 0.5f));
        uint4 fxo_tmp_ssa_s154 = asuint((fxo_tmp_precise_s153));
        precise float4 fxo_tmp_precise_s155 = (asfloat(uint4(fxo_tmp_ssa_s79.x, fxo_tmp_ssa_s79.x, fxo_tmp_ssa_s79.x, fxo_tmp_ssa_s79.x)) * asfloat(uint4(asuint(fxo_tmp_ssa_s154).z, asuint(fxo_tmp_ssa_s154).w, asuint(fxo_tmp_ssa_s154).z, asuint(fxo_tmp_ssa_s154).z)));
        uint4 fxo_tmp_ssa_s156 = asuint((fxo_tmp_precise_s155));
        uint4 fxo_tmp_ssa_s157 = asuint((floor(asfloat(uint4(asuint(fxo_tmp_ssa_s156).y, asuint(fxo_tmp_ssa_s156).y, asuint(fxo_tmp_ssa_s156).y, asuint(fxo_tmp_ssa_s156).x)))));
        uint fxo_tmp_expr_s158 = asuint(fxo_tmp_ssa_s78).y;
        precise float4 fxo_tmp_precise_s159 = (asfloat(uint4(fxo_tmp_expr_s158, fxo_tmp_expr_s158, fxo_tmp_expr_s158, fxo_tmp_expr_s158)) * asfloat(uint4(fxo_tmp_ssa_s157.w, fxo_tmp_ssa_s157.w, fxo_tmp_ssa_s157.w, fxo_tmp_ssa_s157.z)));
        uint4 fxo_tmp_ssa_s160 = asuint((fxo_tmp_precise_s159));
        uint fxo_tmp_expr_s161 = asuint(fxo_tmp_ssa_s81).w;
        precise float4 fxo_tmp_precise_s162 = (asfloat(uint4(fxo_tmp_expr_s161, fxo_tmp_expr_s161, fxo_tmp_expr_s161, fxo_tmp_expr_s161)) * asfloat(uint4(fxo_tmp_ssa_s157.z, fxo_tmp_ssa_s157.z, fxo_tmp_ssa_s157.w, fxo_tmp_ssa_s157.z)));
        uint4 fxo_tmp_ssa_s163 = asuint((fxo_tmp_precise_s162));
        precise float4 fxo_tmp_precise_s164 = mad(asfloat(uint4(asuint(fxo_tmp_ssa_s163).y, asuint(fxo_tmp_ssa_s163).y, asuint(fxo_tmp_ssa_s163).z, asuint(fxo_tmp_ssa_s163).y)), float4(0.0f, 2.0f, 2.0f, 0.0f), float4(0.0f, -1.0f, -1.0f, 0.0f));
        uint4 fxo_tmp_ssa_s165 = asuint((fxo_tmp_precise_s164));
        uint4 fxo_tmp_expr_s166 = asuint(fxo_tmp_ssa_s165);
        uint4 fxo_tmp_expr_s167 = uint4(fxo_tmp_expr_s166.y, fxo_tmp_expr_s166.z, fxo_tmp_expr_s166.y, fxo_tmp_expr_s166.y);
        precise float4 fxo_tmp_expr_s168 = dot(float4(1.0f, 1.0f, 0.0f, 0.0f).xy, abs(asfloat(fxo_tmp_expr_s167)).xy).xxxx;
        precise float4 fxo_tmp_precise_s169 = ((-asfloat(uint4(asuint(fxo_tmp_expr_s168).x, asuint(fxo_tmp_expr_s168).x, asuint(fxo_tmp_expr_s168).x, asuint(fxo_tmp_expr_s168).x))) + (1.0f).xxxx);
        uint4 fxo_tmp_ssa_s170 = asuint((fxo_tmp_precise_s169));
        uint fxo_expr_90 = asuint(fxo_tmp_ssa_s170).x;
        precise float4 fxo_tmp_precise_s172 = ((-abs(asfloat(uint4(asuint(fxo_tmp_ssa_s165).z, asuint(fxo_tmp_ssa_s165).y, asuint(fxo_tmp_ssa_s165).z, asuint(fxo_tmp_ssa_s165).z)))) + float4(1.0f, 1.0f, 0.0f, 0.0f));
        uint4 fxo_tmp_ssa_s173 = asuint((fxo_tmp_precise_s172));
        uint4 fxo_tmp_ssa_s174 = asuint((asfloat(((asfloat(uint4(asuint(fxo_tmp_ssa_s165).y, asuint(fxo_tmp_ssa_s165).y, asuint(fxo_tmp_ssa_s165).y, asuint(fxo_tmp_ssa_s165).z)) >= float4(0.0f, 0.0f, 0.0f, 0.0f))) ? 0xffffffffu : 0u)));
        uint fxo_tmp_expr_s175 = fxo_tmp_ssa_s174.z;
        uint4 fxo_tmp_expr_s176 = uint4(fxo_tmp_expr_s175, fxo_tmp_expr_s175, fxo_tmp_expr_s175, fxo_tmp_ssa_s174.w);
        precise float4 fxo_tmp_expr_s177 = (asuint(asfloat(fxo_tmp_expr_s176)) != 0u ? float4(0.0f, 0.0f, 1.0f, 1.0f) : float4(0.0f, 0.0f, -1.0f, -1.0f));
        precise float4 fxo_tmp_precise_s178 = (asfloat(uint4(asuint(fxo_tmp_expr_s177).z, asuint(fxo_tmp_expr_s177).w, asuint(fxo_tmp_expr_s177).z, asuint(fxo_tmp_expr_s177).z)) * asfloat(uint4(asuint(fxo_tmp_ssa_s173).x, asuint(fxo_tmp_ssa_s173).y, asuint(fxo_tmp_ssa_s173).x, asuint(fxo_tmp_ssa_s173).x)));
        uint4 fxo_tmp_ssa_s179 = asuint((fxo_tmp_precise_s178));
        uint4 fxo_expr_94 = uint4(fxo_expr_90, fxo_expr_90, fxo_expr_90, fxo_expr_90);
        bool4 fxo_expr_95 = ((0.0f).xxxx >= asfloat(fxo_expr_94));
        float4 fxo_expr_96 = asfloat((fxo_expr_95) ? 0xffffffffu : 0u);
        uint4 fxo_ssa_1561_0 = asuint((asuint(asfloat(uint4(asuint(fxo_expr_96).x, asuint(fxo_expr_96).x, asuint(fxo_expr_96).x, asuint(fxo_expr_96).x))) != 0u ? asfloat(uint4(asuint(fxo_tmp_ssa_s179).x, asuint(fxo_tmp_ssa_s179).x, asuint(fxo_tmp_ssa_s179).y, asuint(fxo_tmp_ssa_s179).x)) : asfloat(uint4(asuint(fxo_tmp_ssa_s165).y, asuint(fxo_tmp_ssa_s165).y, asuint(fxo_tmp_ssa_s165).z, asuint(fxo_tmp_ssa_s165).y))));
        uint fxo_expr_97 = asuint(fxo_tmp_ssa_s170).x;
        uint4 fxo_expr_98 = uint4(fxo_expr_97, fxo_ssa_1561_0.y, fxo_ssa_1561_0.z, fxo_expr_97);
        float4 fxo_expr_99 = asfloat(fxo_expr_98);
        float4 fxo_expr_100 = dot(fxo_expr_99.xyz, fxo_expr_99.xyz).xxxx;
        uint4 fxo_ssa_1577_0 = asuint((rsqrt(asfloat(uint4(asuint(fxo_expr_100).x, asuint(fxo_expr_100).x, asuint(fxo_expr_100).x, asuint(fxo_expr_100).x)))));
        precise float4 fxo_precise_1582 = (asfloat(uint4(fxo_ssa_1577_0.x, fxo_ssa_1577_0.x, fxo_ssa_1577_0.x, fxo_ssa_1577_0.x)) * asfloat(uint4(asuint(fxo_tmp_ssa_s170).x, asuint(fxo_tmp_ssa_s170).x, fxo_ssa_1561_0.y, fxo_ssa_1561_0.z)));
        uint4 fxo_ssa_1582_0 = asuint((fxo_precise_1582));
        precise float4 fxo_tmp_precise_s190 = (asfloat(r4.xyzx) * (-float4(g_sunLight.m_dir.x, g_sunLight.m_dir.y, g_sunLight.m_dir.z, 0.0f).zxyz));
        uint4 fxo_tmp_ssa_s191 = asuint((fxo_tmp_precise_s190));
        precise float4 fxo_tmp_precise_s192 = mad(asfloat(r4.zxyz), (-float4(g_sunLight.m_dir.x, g_sunLight.m_dir.y, g_sunLight.m_dir.z, 0.0f).xyzx), (-asfloat(uint4(asuint(fxo_tmp_ssa_s191).x, asuint(fxo_tmp_ssa_s191).y, asuint(fxo_tmp_ssa_s191).z, asuint(fxo_tmp_ssa_s191).x))));
        uint4 fxo_tmp_ssa_s193 = asuint((fxo_tmp_precise_s192));
        precise float4 fxo_tmp_precise_s194 = mad(asfloat(uint4(r5.x, r5.x, r5.x, r5.x)), (-float4(g_sunLight.m_dir.x, g_sunLight.m_dir.y, g_sunLight.m_dir.z, 0.0f).yzxy), asfloat(uint4(asuint(fxo_tmp_ssa_s193).x, asuint(fxo_tmp_ssa_s193).y, asuint(fxo_tmp_ssa_s193).z, asuint(fxo_tmp_ssa_s193).x)));
        uint4 fxo_tmp_ssa_s195 = asuint((fxo_tmp_precise_s194));
        precise float4 fxo_tmp_precise_s196 = (asfloat(r4.zxyz) * asfloat(uint4(asuint(fxo_tmp_ssa_s195).x, asuint(fxo_tmp_ssa_s195).y, asuint(fxo_tmp_ssa_s195).z, asuint(fxo_tmp_ssa_s195).x)));
        uint4 fxo_tmp_ssa_s197 = asuint((fxo_tmp_precise_s196));
        precise float4 fxo_tmp_precise_s198 = mad(asfloat(r4.yzxy), asfloat(uint4(asuint(fxo_tmp_ssa_s195).y, asuint(fxo_tmp_ssa_s195).z, asuint(fxo_tmp_ssa_s195).x, asuint(fxo_tmp_ssa_s195).y)), (-asfloat(uint4(asuint(fxo_tmp_ssa_s197).x, asuint(fxo_tmp_ssa_s197).y, asuint(fxo_tmp_ssa_s197).z, asuint(fxo_tmp_ssa_s197).x))));
        uint4 fxo_tmp_ssa_s199 = asuint((fxo_tmp_precise_s198));
        precise float4 fxo_tmp_precise_s200 = mad(asfloat(uint4(asuint(fxo_tmp_ssa_s199).x, asuint(fxo_tmp_ssa_s199).y, asuint(fxo_tmp_ssa_s199).z, asuint(fxo_tmp_ssa_s199).x)), float4(2.0f, 2.0f, 2.0f, 0.0f), (-float4(g_sunLight.m_dir.x, g_sunLight.m_dir.y, g_sunLight.m_dir.z, 0.0f).xyzx));
        uint4 fxo_tmp_ssa_s201 = asuint((fxo_tmp_precise_s200));
        uint4 fxo_ssa_1652_0 = asuint((dot(asfloat(uint4(asuint(fxo_tmp_ssa_s134).y, asuint(fxo_tmp_ssa_s134).z, asuint(fxo_tmp_ssa_s134).x, asuint(fxo_tmp_ssa_s134).y)).xyz, asfloat(uint4(asuint(fxo_ssa_1582_0).y, asuint(fxo_ssa_1582_0).z, asuint(fxo_ssa_1582_0).w, asuint(fxo_ssa_1582_0).y)).xyz).xxxx));
        uint4 fxo_ssa_1659_0 = asuint((dot((-asfloat(uint4(asuint(fxo_tmp_ssa_s201).y, asuint(fxo_tmp_ssa_s201).z, asuint(fxo_tmp_ssa_s201).x, asuint(fxo_tmp_ssa_s201).y))).xyz, asfloat(uint4(asuint(fxo_ssa_1582_0).y, asuint(fxo_ssa_1582_0).z, asuint(fxo_ssa_1582_0).w, asuint(fxo_ssa_1582_0).y)).xyz).xxxx));
        precise float4 fxo_precise_1667 = (asfloat(uint4(fxo_ssa_1659_0.x, fxo_ssa_1659_0.x, fxo_ssa_1659_0.x, fxo_ssa_1659_0.x)) / asfloat(uint4(fxo_ssa_1652_0.z, fxo_ssa_1652_0.z, fxo_ssa_1652_0.z, fxo_ssa_1652_0.z)));
        uint4 fxo_ssa_1667_0 = asuint((fxo_precise_1667));
        precise float4 fxo_precise_1674 = mad(asfloat(uint4(asuint(fxo_tmp_ssa_s134).x, asuint(fxo_tmp_ssa_s134).y, asuint(fxo_tmp_ssa_s134).z, asuint(fxo_tmp_ssa_s134).x)), asfloat(uint4(asuint(fxo_ssa_1667_0).x, asuint(fxo_ssa_1667_0).x, asuint(fxo_ssa_1667_0).x, asuint(fxo_ssa_1667_0).x)), asfloat(uint4(asuint(fxo_tmp_ssa_s201).x, asuint(fxo_tmp_ssa_s201).y, asuint(fxo_tmp_ssa_s201).z, asuint(fxo_tmp_ssa_s201).x)));
        uint4 fxo_ssa_1674_0 = asuint((fxo_precise_1674));
        precise float4 fxo_precise_1683 = (asfloat(uint4(asuint(fxo_ssa_1582_0).w, asuint(fxo_ssa_1582_0).y, asuint(fxo_ssa_1582_0).z, asuint(fxo_ssa_1582_0).w)) * float4(1.0f, 0.0f, 0.0f, 0.0f));
        uint4 fxo_ssa_1683_0 = asuint((fxo_precise_1683));
        precise float4 fxo_precise_1693 = mad(asfloat(uint4(asuint(fxo_ssa_1582_0).y, asuint(fxo_ssa_1582_0).z, asuint(fxo_ssa_1582_0).w, asuint(fxo_ssa_1582_0).y)), float4(0.0f, 1.0f, 0.0f, 0.0f), (-asfloat(uint4(asuint(fxo_ssa_1683_0).x, asuint(fxo_ssa_1683_0).y, asuint(fxo_ssa_1683_0).z, asuint(fxo_ssa_1683_0).x))));
        uint4 fxo_ssa_1693_0 = asuint((fxo_precise_1693));
        precise float4 fxo_precise_1706 = (asfloat(uint4(asuint(fxo_ssa_1693_0).x, asuint(fxo_ssa_1693_0).y, asuint(fxo_ssa_1693_0).z, asuint(fxo_ssa_1693_0).x)) + float4(0.0f, -0.001f, 0.0f, 0.0f));
        uint4 fxo_ssa_1706_0 = asuint((fxo_precise_1706));
        uint4 fxo_expr_101 = asuint(fxo_ssa_1706_0);
        uint4 fxo_expr_102 = uint4(fxo_expr_101.x, fxo_expr_101.y, fxo_expr_101.x, fxo_expr_101.x);
        float4 fxo_expr_103 = asfloat(fxo_expr_102);
        float4 fxo_expr_104 = dot(fxo_expr_103.xy, fxo_expr_103.xy).xxxx;
        uint4 fxo_ssa_1723_0 = asuint((rsqrt(asfloat(uint4(asuint(fxo_expr_104).w, asuint(fxo_expr_104).w, asuint(fxo_expr_104).w, asuint(fxo_expr_104).w)))));
        precise float4 fxo_precise_1728 = (asfloat(uint4(fxo_ssa_1723_0.w, fxo_ssa_1723_0.w, fxo_ssa_1723_0.w, fxo_ssa_1723_0.w)) * asfloat(uint4(asuint(fxo_ssa_1706_0).x, asuint(fxo_ssa_1706_0).y, asuint(fxo_ssa_1706_0).z, asuint(fxo_ssa_1706_0).x)));
        uint4 fxo_ssa_1728_0 = asuint((fxo_precise_1728));
        precise float4 fxo_precise_1735 = (asfloat(uint4(asuint(fxo_ssa_1582_0).y, asuint(fxo_ssa_1582_0).z, asuint(fxo_ssa_1582_0).w, asuint(fxo_ssa_1582_0).y)) * asfloat(uint4(asuint(fxo_ssa_1728_0).x, asuint(fxo_ssa_1728_0).y, asuint(fxo_ssa_1728_0).z, asuint(fxo_ssa_1728_0).x)));
        uint4 fxo_ssa_1735_0 = asuint((fxo_precise_1735));
        precise float4 fxo_precise_1742 = mad(asfloat(uint4(asuint(fxo_ssa_1728_0).z, asuint(fxo_ssa_1728_0).x, asuint(fxo_ssa_1728_0).y, asuint(fxo_ssa_1728_0).z)), asfloat(uint4(asuint(fxo_ssa_1582_0).z, asuint(fxo_ssa_1582_0).w, asuint(fxo_ssa_1582_0).y, asuint(fxo_ssa_1582_0).z)), (-asfloat(uint4(asuint(fxo_ssa_1735_0).x, asuint(fxo_ssa_1735_0).y, asuint(fxo_ssa_1735_0).z, asuint(fxo_ssa_1735_0).x))));
        uint4 fxo_ssa_1742_0 = asuint((fxo_precise_1742));
        uint4 fxo_ssa_1752_0 = asuint((dot(asfloat(uint4(asuint(fxo_ssa_1674_0).z, asuint(fxo_ssa_1674_0).x, asuint(fxo_ssa_1674_0).z, asuint(fxo_ssa_1674_0).z)).xy, asfloat(uint4(asuint(fxo_ssa_1728_0).x, asuint(fxo_ssa_1728_0).y, asuint(fxo_ssa_1728_0).x, asuint(fxo_ssa_1728_0).x)).xy).xxxx));
        uint4 fxo_ssa_1759_0 = asuint((dot(asfloat(uint4(asuint(fxo_ssa_1674_0).x, asuint(fxo_ssa_1674_0).y, asuint(fxo_ssa_1674_0).z, asuint(fxo_ssa_1674_0).x)).xyz, asfloat(uint4(asuint(fxo_ssa_1742_0).x, asuint(fxo_ssa_1742_0).y, asuint(fxo_ssa_1742_0).z, asuint(fxo_ssa_1742_0).x)).xyz).xxxx));
        uint4 fxo_expr_105 = asuint(fxo_ssa_1667_0);
        uint4 fxo_expr_106 = uint4(fxo_expr_105.x, fxo_expr_105.x, fxo_expr_105.x, fxo_expr_105.x);
        bool4 fxo_expr_107 = ((0.0f).xxxx < asfloat(fxo_expr_106));
        float4 fxo_expr_108 = asfloat((fxo_expr_107) ? 0xffffffffu : 0u);
        uint4 fxo_ssa_1780_0 = asuint((dot(asfloat(uint4(asuint(fxo_ssa_1728_0).y, asuint(fxo_ssa_1728_0).x, asuint(fxo_ssa_1728_0).y, asuint(fxo_ssa_1728_0).y)).xy, asfloat(uint4(asuint(fxo_tmp_ssa_s134).x, asuint(fxo_tmp_ssa_s134).z, asuint(fxo_tmp_ssa_s134).x, asuint(fxo_tmp_ssa_s134).x)).xy).xxxx));
        uint4 fxo_ssa_1787_0 = asuint((dot(asfloat(uint4(asuint(fxo_ssa_1742_0).x, asuint(fxo_ssa_1742_0).y, asuint(fxo_ssa_1742_0).z, asuint(fxo_ssa_1742_0).x)).xyz, asfloat(uint4(asuint(fxo_tmp_ssa_s134).x, asuint(fxo_tmp_ssa_s134).y, asuint(fxo_tmp_ssa_s134).z, asuint(fxo_tmp_ssa_s134).x)).xyz).xxxx));
        uint4 fxo_expr_109 = uint4(fxo_ssa_1780_0.x, fxo_ssa_1787_0.y, fxo_ssa_1652_0.z, fxo_ssa_1780_0.x);
        float4 fxo_expr_110 = asfloat(fxo_expr_109);
        float4 fxo_expr_111 = dot(fxo_expr_110.xyz, fxo_expr_110.xyz).xxxx;
        uint4 fxo_ssa_1801_0 = asuint((rsqrt(asfloat(uint4(asuint(fxo_expr_111).x, asuint(fxo_expr_111).x, asuint(fxo_expr_111).x, asuint(fxo_expr_111).x)))));
        precise float4 fxo_precise_1806 = (asfloat(uint4(fxo_ssa_1801_0.x, fxo_ssa_1801_0.x, fxo_ssa_1801_0.x, fxo_ssa_1801_0.x)) * asfloat(uint4(fxo_ssa_1780_0.x, fxo_ssa_1787_0.y, fxo_ssa_1780_0.x, fxo_ssa_1780_0.x)));
        uint4 fxo_ssa_1806_0 = asuint((fxo_precise_1806));
        precise float4 fxo_precise_1813 = (asfloat(uint4(asuint(fxo_tmp_ssa_s78).y, asuint(fxo_tmp_ssa_s78).y, asuint(fxo_tmp_ssa_s78).y, asuint(fxo_tmp_ssa_s78).y)) * asfloat(uint4(asuint(fxo_ssa_1806_0).x, asuint(fxo_ssa_1806_0).y, asuint(fxo_ssa_1806_0).x, asuint(fxo_ssa_1806_0).x)));
        uint4 fxo_ssa_1813_0 = asuint((fxo_precise_1813));
        precise float4 fxo_precise_1820 = (asfloat(uint4(asuint(fxo_ssa_1813_0).x, asuint(fxo_ssa_1813_0).y, asuint(fxo_ssa_1813_0).x, asuint(fxo_ssa_1813_0).x)) * float4(asfloat(g_framesXY), g_arrayLength, g_parallax, g_UVscale).zzzz);
        uint4 fxo_ssa_1820_0 = asuint((fxo_precise_1820));
        uint fxo_expr_112 = fxo_ssa_1752_0.z;
        uint4 fxo_expr_113 = uint4(fxo_expr_112, fxo_ssa_1759_0.w, fxo_expr_112, fxo_expr_112);
        uint4 fxo_expr_114 = asuint(fxo_expr_108);
        uint4 fxo_expr_115 = uint4(fxo_expr_114.x, fxo_expr_114.x, fxo_expr_114.x, fxo_expr_114.x);
        uint4 fxo_expr_116 = (fxo_expr_113 & fxo_expr_115);
        precise float4 fxo_precise_1828 = mad(asfloat(uint4(fxo_expr_116.x, fxo_expr_116.y, fxo_expr_116.x, fxo_expr_116.x)), asfloat(uint4(asuint(fxo_tmp_ssa_s83).x, asuint(fxo_tmp_ssa_s83).x, asuint(fxo_tmp_ssa_s83).x, asuint(fxo_tmp_ssa_s83).x)), float4(0.5f, 0.5f, 0.0f, 0.0f));
        uint4 fxo_ssa_1828_0 = asuint((fxo_precise_1828));
        precise float4 fxo_precise_1840 = mad(asfloat(uint4(asuint(fxo_ssa_1828_0).x, asuint(fxo_ssa_1828_0).x, asuint(fxo_ssa_1828_0).x, asuint(fxo_ssa_1828_0).y)), asfloat(uint4(asuint(fxo_tmp_ssa_s78).y, asuint(fxo_tmp_ssa_s78).y, asuint(fxo_tmp_ssa_s78).y, asuint(fxo_tmp_ssa_s78).y)), asfloat(uint4(asuint(fxo_tmp_ssa_s160).z, asuint(fxo_tmp_ssa_s160).z, asuint(fxo_tmp_ssa_s160).z, asuint(fxo_tmp_ssa_s160).w)));
        uint4 fxo_ssa_1840_0 = asuint((fxo_precise_1840));
        uint4 fxo_tmp_ssa_s252 = asuint((float4(asfloat(2147483648u), asfloat(2147483648u), 0.0f, 0.0f)));
        uint4 fxo_tmp_ssa_s253 = asuint(((-float4(g_uvOffset.x, g_uvOffset.y, g_shadowBias, asfloat((g_useArraySlicesDistibution) ? 0xffffffffu : 0u)).xxxy)));
        precise float4 fxo_precise_1864 = (asfloat(uint4(asuint(fxo_ssa_1820_0).x, asuint(fxo_ssa_1820_0).y, asuint(fxo_ssa_1840_0).z, asuint(fxo_ssa_1840_0).w)) + asfloat(uint4(fxo_tmp_ssa_s252.x, fxo_tmp_ssa_s252.y, fxo_tmp_ssa_s253.z, fxo_tmp_ssa_s253.w)));
        o2.xyzw = (fxo_precise_1864).xyzw;
        uint4 fxo_tmp_ssa_s255 = asuint((frac(asfloat(uint4(asuint(fxo_tmp_ssa_s156).x, asuint(fxo_tmp_ssa_s156).y, asuint(fxo_tmp_ssa_s156).x, asuint(fxo_tmp_ssa_s156).x)))));
        precise float4 fxo_tmp_precise_s256 = ((-asfloat(uint4(fxo_tmp_ssa_s255.y, fxo_tmp_ssa_s255.y, fxo_tmp_ssa_s255.y, fxo_tmp_ssa_s255.y))) + asfloat(uint4(fxo_tmp_ssa_s255.x, fxo_tmp_ssa_s255.x, fxo_tmp_ssa_s255.x, fxo_tmp_ssa_s255.x)));
        uint4 fxo_tmp_ssa_s257 = asuint((fxo_tmp_precise_s256));
        uint4 fxo_tmp_ssa_s258 = asuint((ceil(asfloat(uint4(asuint(fxo_tmp_ssa_s257).x, asuint(fxo_tmp_ssa_s257).x, asuint(fxo_tmp_ssa_s257).x, asuint(fxo_tmp_ssa_s257).x)))));
        precise float4 fxo_tmp_precise_s259 = mad(asfloat(uint4(fxo_tmp_ssa_s258.x, fxo_tmp_ssa_s258.x, fxo_tmp_ssa_s258.x, fxo_tmp_ssa_s258.x)), float4(1.0f, -1.0f, 0.0f, 0.0f), float4(0.0f, 1.0f, 0.0f, 0.0f));
        uint4 fxo_tmp_ssa_s260 = asuint((fxo_tmp_precise_s259));
        precise float4 fxo_tmp_precise_s261 = (asfloat(uint4(fxo_tmp_ssa_s157.z, fxo_tmp_ssa_s157.z, fxo_tmp_ssa_s157.z, fxo_tmp_ssa_s157.w)) + asfloat(uint4(asuint(fxo_tmp_ssa_s260).y, asuint(fxo_tmp_ssa_s260).y, asuint(fxo_tmp_ssa_s260).y, asuint(fxo_tmp_ssa_s260).x)));
        uint4 fxo_tmp_ssa_s262 = asuint((fxo_tmp_precise_s261));
        precise float4 fxo_tmp_precise_s263 = (asfloat(uint4(asuint(fxo_tmp_ssa_s81).w, asuint(fxo_tmp_ssa_s81).w, asuint(fxo_tmp_ssa_s81).w, asuint(fxo_tmp_ssa_s81).w)) * asfloat(uint4(asuint(fxo_tmp_ssa_s262).z, asuint(fxo_tmp_ssa_s262).z, asuint(fxo_tmp_ssa_s262).z, asuint(fxo_tmp_ssa_s262).w)));
        uint4 fxo_tmp_ssa_s264 = asuint((fxo_tmp_precise_s263));
        precise float4 fxo_tmp_precise_s265 = mad(asfloat(uint4(asuint(fxo_tmp_ssa_s264).z, asuint(fxo_tmp_ssa_s264).z, asuint(fxo_tmp_ssa_s264).z, asuint(fxo_tmp_ssa_s264).w)), float4(0.0f, 0.0f, 2.0f, 2.0f), float4(0.0f, 0.0f, -1.0f, -1.0f));
        uint4 fxo_tmp_ssa_s266 = asuint((fxo_tmp_precise_s265));
        uint4 fxo_tmp_expr_s267 = asuint(fxo_tmp_ssa_s266);
        uint4 fxo_tmp_expr_s268 = uint4(fxo_tmp_expr_s267.z, fxo_tmp_expr_s267.w, fxo_tmp_expr_s267.z, fxo_tmp_expr_s267.z);
        precise float4 fxo_tmp_expr_s269 = dot(float4(1.0f, 1.0f, 0.0f, 0.0f).xy, abs(asfloat(fxo_tmp_expr_s268)).xy).xxxx;
        precise float4 fxo_tmp_precise_s270 = ((-asfloat(uint4(asuint(fxo_tmp_expr_s269).x, asuint(fxo_tmp_expr_s269).x, asuint(fxo_tmp_expr_s269).x, asuint(fxo_tmp_expr_s269).x))) + (1.0f).xxxx);
        uint4 fxo_tmp_ssa_s271 = asuint((fxo_tmp_precise_s270));
        precise float4 fxo_tmp_precise_s272 = ((-abs(asfloat(uint4(asuint(fxo_tmp_ssa_s266).w, asuint(fxo_tmp_ssa_s266).z, asuint(fxo_tmp_ssa_s266).w, asuint(fxo_tmp_ssa_s266).w)))) + float4(1.0f, 1.0f, 0.0f, 0.0f));
        uint4 fxo_tmp_ssa_s273 = asuint((fxo_tmp_precise_s272));
        uint4 fxo_tmp_ssa_s274 = asuint((asfloat(((asfloat(uint4(asuint(fxo_tmp_ssa_s266).z, asuint(fxo_tmp_ssa_s266).z, asuint(fxo_tmp_ssa_s266).z, asuint(fxo_tmp_ssa_s266).w)) >= float4(0.0f, 0.0f, 0.0f, 0.0f))) ? 0xffffffffu : 0u)));
        uint fxo_tmp_expr_s275 = fxo_tmp_ssa_s274.z;
        uint4 fxo_tmp_expr_s276 = uint4(fxo_tmp_expr_s275, fxo_tmp_expr_s275, fxo_tmp_expr_s275, fxo_tmp_ssa_s274.w);
        precise float4 fxo_tmp_expr_s277 = (asuint(asfloat(fxo_tmp_expr_s276)) != 0u ? float4(0.0f, 0.0f, 1.0f, 1.0f) : float4(0.0f, 0.0f, -1.0f, -1.0f));
        precise float4 fxo_tmp_precise_s278 = (asfloat(uint4(asuint(fxo_tmp_expr_s277).z, asuint(fxo_tmp_expr_s277).w, asuint(fxo_tmp_expr_s277).z, asuint(fxo_tmp_expr_s277).z)) * asfloat(uint4(asuint(fxo_tmp_ssa_s273).x, asuint(fxo_tmp_ssa_s273).y, asuint(fxo_tmp_ssa_s273).x, asuint(fxo_tmp_ssa_s273).x)));
        uint4 fxo_tmp_ssa_s279 = asuint((fxo_tmp_precise_s278));
        uint4 fxo_tmp_expr_s280 = asuint(fxo_tmp_ssa_s271);
        uint4 fxo_tmp_expr_s281 = uint4(fxo_tmp_expr_s280.x, fxo_tmp_expr_s280.x, fxo_tmp_expr_s280.x, fxo_tmp_expr_s280.x);
        bool4 fxo_tmp_expr_s282 = ((0.0f).xxxx >= asfloat(fxo_tmp_expr_s281));
        float4 fxo_tmp_expr_s283 = asfloat((fxo_tmp_expr_s282) ? 0xffffffffu : 0u);
        uint4 fxo_tmp_ssa_s284 = asuint((asuint(asfloat(uint4(asuint(fxo_tmp_expr_s283).x, asuint(fxo_tmp_expr_s283).x, asuint(fxo_tmp_expr_s283).x, asuint(fxo_tmp_expr_s283).x))) != 0u ? asfloat(uint4(asuint(fxo_tmp_ssa_s279).x, asuint(fxo_tmp_ssa_s279).x, asuint(fxo_tmp_ssa_s279).y, asuint(fxo_tmp_ssa_s279).x)) : asfloat(uint4(asuint(fxo_tmp_ssa_s266).z, asuint(fxo_tmp_ssa_s266).z, asuint(fxo_tmp_ssa_s266).w, asuint(fxo_tmp_ssa_s266).z))));
        uint4 fxo_tmp_expr_s285 = uint4(asuint(fxo_tmp_ssa_s271).x, fxo_tmp_ssa_s284.y, fxo_tmp_ssa_s284.z, asuint(fxo_tmp_ssa_s271).x);
        float4 fxo_tmp_expr_s286 = asfloat(fxo_tmp_expr_s285);
        float4 fxo_tmp_expr_s287 = dot(fxo_tmp_expr_s286.xyz, fxo_tmp_expr_s286.xyz).xxxx;
        uint4 fxo_tmp_ssa_s288 = asuint((rsqrt(asfloat(uint4(asuint(fxo_tmp_expr_s287).x, asuint(fxo_tmp_expr_s287).x, asuint(fxo_tmp_expr_s287).x, asuint(fxo_tmp_expr_s287).x)))));
        precise float4 fxo_tmp_precise_s289 = (asfloat(uint4(fxo_tmp_ssa_s288.x, fxo_tmp_ssa_s288.x, fxo_tmp_ssa_s288.x, fxo_tmp_ssa_s288.x)) * asfloat(uint4(asuint(fxo_tmp_ssa_s271).x, fxo_tmp_ssa_s284.y, fxo_tmp_ssa_s284.z, asuint(fxo_tmp_ssa_s271).x)));
        uint4 fxo_tmp_ssa_s290 = asuint((fxo_tmp_precise_s289));
        uint4 fxo_tmp_ssa_s291 = asuint((dot(asfloat(uint4(asuint(fxo_tmp_ssa_s134).y, asuint(fxo_tmp_ssa_s134).z, asuint(fxo_tmp_ssa_s134).x, asuint(fxo_tmp_ssa_s134).y)).xyz, asfloat(uint4(asuint(fxo_tmp_ssa_s290).x, asuint(fxo_tmp_ssa_s290).y, asuint(fxo_tmp_ssa_s290).z, asuint(fxo_tmp_ssa_s290).x)).xyz).xxxx));
        uint4 fxo_tmp_ssa_s292 = asuint((dot((-asfloat(uint4(asuint(fxo_tmp_ssa_s201).y, asuint(fxo_tmp_ssa_s201).z, asuint(fxo_tmp_ssa_s201).x, asuint(fxo_tmp_ssa_s201).y))).xyz, asfloat(uint4(asuint(fxo_tmp_ssa_s290).x, asuint(fxo_tmp_ssa_s290).y, asuint(fxo_tmp_ssa_s290).z, asuint(fxo_tmp_ssa_s290).x)).xyz).xxxx));
        precise float4 fxo_tmp_precise_s293 = (asfloat(uint4(fxo_tmp_ssa_s292.x, fxo_tmp_ssa_s292.x, fxo_tmp_ssa_s292.x, fxo_tmp_ssa_s292.x)) / asfloat(uint4(fxo_tmp_ssa_s291.z, fxo_tmp_ssa_s291.z, fxo_tmp_ssa_s291.z, fxo_tmp_ssa_s291.z)));
        uint4 fxo_tmp_ssa_s294 = asuint((fxo_tmp_precise_s293));
        precise float4 fxo_tmp_precise_s295 = mad(asfloat(uint4(asuint(fxo_tmp_ssa_s134).x, asuint(fxo_tmp_ssa_s134).y, asuint(fxo_tmp_ssa_s134).z, asuint(fxo_tmp_ssa_s134).x)), asfloat(uint4(asuint(fxo_tmp_ssa_s294).x, asuint(fxo_tmp_ssa_s294).x, asuint(fxo_tmp_ssa_s294).x, asuint(fxo_tmp_ssa_s294).x)), asfloat(uint4(asuint(fxo_tmp_ssa_s201).x, asuint(fxo_tmp_ssa_s201).y, asuint(fxo_tmp_ssa_s201).z, asuint(fxo_tmp_ssa_s201).x)));
        uint4 fxo_tmp_ssa_s296 = asuint((fxo_tmp_precise_s295));
        precise float4 fxo_tmp_precise_s297 = (asfloat(uint4(asuint(fxo_tmp_ssa_s290).z, asuint(fxo_tmp_ssa_s290).x, asuint(fxo_tmp_ssa_s290).y, asuint(fxo_tmp_ssa_s290).z)) * float4(1.0f, 0.0f, 0.0f, 0.0f));
        uint4 fxo_tmp_ssa_s298 = asuint((fxo_tmp_precise_s297));
        precise float4 fxo_tmp_precise_s299 = mad(asfloat(uint4(asuint(fxo_tmp_ssa_s290).x, asuint(fxo_tmp_ssa_s290).y, asuint(fxo_tmp_ssa_s290).z, asuint(fxo_tmp_ssa_s290).x)), float4(0.0f, 1.0f, 0.0f, 0.0f), (-asfloat(uint4(asuint(fxo_tmp_ssa_s298).x, asuint(fxo_tmp_ssa_s298).y, asuint(fxo_tmp_ssa_s298).z, asuint(fxo_tmp_ssa_s298).x))));
        uint4 fxo_tmp_ssa_s300 = asuint((fxo_tmp_precise_s299));
        precise float4 fxo_tmp_precise_s301 = (asfloat(uint4(asuint(fxo_tmp_ssa_s300).x, asuint(fxo_tmp_ssa_s300).y, asuint(fxo_tmp_ssa_s300).z, asuint(fxo_tmp_ssa_s300).x)) + float4(0.0f, -0.001f, 0.0f, 0.0f));
        uint4 fxo_tmp_ssa_s302 = asuint((fxo_tmp_precise_s301));
        uint4 fxo_tmp_expr_s303 = asuint(fxo_tmp_ssa_s302);
        uint4 fxo_tmp_expr_s304 = uint4(fxo_tmp_expr_s303.x, fxo_tmp_expr_s303.y, fxo_tmp_expr_s303.x, fxo_tmp_expr_s303.x);
        float4 fxo_tmp_expr_s305 = asfloat(fxo_tmp_expr_s304);
        float4 fxo_tmp_expr_s306 = dot(fxo_tmp_expr_s305.xy, fxo_tmp_expr_s305.xy).xxxx;
        uint4 fxo_tmp_ssa_s307 = asuint((rsqrt(asfloat(uint4(asuint(fxo_tmp_expr_s306).w, asuint(fxo_tmp_expr_s306).w, asuint(fxo_tmp_expr_s306).w, asuint(fxo_tmp_expr_s306).w)))));
        precise float4 fxo_tmp_precise_s308 = (asfloat(uint4(fxo_tmp_ssa_s307.w, fxo_tmp_ssa_s307.w, fxo_tmp_ssa_s307.w, fxo_tmp_ssa_s307.w)) * asfloat(uint4(asuint(fxo_tmp_ssa_s302).x, asuint(fxo_tmp_ssa_s302).y, asuint(fxo_tmp_ssa_s302).z, asuint(fxo_tmp_ssa_s302).x)));
        uint4 fxo_tmp_ssa_s309 = asuint((fxo_tmp_precise_s308));
        precise float4 fxo_tmp_precise_s310 = (asfloat(uint4(asuint(fxo_tmp_ssa_s290).x, asuint(fxo_tmp_ssa_s290).y, asuint(fxo_tmp_ssa_s290).z, asuint(fxo_tmp_ssa_s290).x)) * asfloat(uint4(asuint(fxo_tmp_ssa_s309).x, asuint(fxo_tmp_ssa_s309).y, asuint(fxo_tmp_ssa_s309).z, asuint(fxo_tmp_ssa_s309).x)));
        uint4 fxo_tmp_ssa_s311 = asuint((fxo_tmp_precise_s310));
        precise float4 fxo_tmp_precise_s312 = mad(asfloat(uint4(asuint(fxo_tmp_ssa_s309).z, asuint(fxo_tmp_ssa_s309).x, asuint(fxo_tmp_ssa_s309).y, asuint(fxo_tmp_ssa_s309).z)), asfloat(uint4(asuint(fxo_tmp_ssa_s290).y, asuint(fxo_tmp_ssa_s290).z, asuint(fxo_tmp_ssa_s290).x, asuint(fxo_tmp_ssa_s290).y)), (-asfloat(uint4(asuint(fxo_tmp_ssa_s311).x, asuint(fxo_tmp_ssa_s311).y, asuint(fxo_tmp_ssa_s311).z, asuint(fxo_tmp_ssa_s311).x))));
        uint4 fxo_tmp_ssa_s313 = asuint((fxo_tmp_precise_s312));
        uint4 fxo_tmp_ssa_s314 = asuint((dot(asfloat(uint4(asuint(fxo_tmp_ssa_s296).z, asuint(fxo_tmp_ssa_s296).x, asuint(fxo_tmp_ssa_s296).z, asuint(fxo_tmp_ssa_s296).z)).xy, asfloat(uint4(asuint(fxo_tmp_ssa_s309).x, asuint(fxo_tmp_ssa_s309).y, asuint(fxo_tmp_ssa_s309).x, asuint(fxo_tmp_ssa_s309).x)).xy).xxxx));
        uint4 fxo_tmp_ssa_s315 = asuint((dot(asfloat(uint4(asuint(fxo_tmp_ssa_s296).x, asuint(fxo_tmp_ssa_s296).y, asuint(fxo_tmp_ssa_s296).z, asuint(fxo_tmp_ssa_s296).x)).xyz, asfloat(uint4(asuint(fxo_tmp_ssa_s313).x, asuint(fxo_tmp_ssa_s313).y, asuint(fxo_tmp_ssa_s313).z, asuint(fxo_tmp_ssa_s313).x)).xyz).xxxx));
        uint4 fxo_tmp_expr_s316 = asuint(fxo_tmp_ssa_s294);
        uint4 fxo_tmp_expr_s317 = uint4(fxo_tmp_expr_s316.x, fxo_tmp_expr_s316.x, fxo_tmp_expr_s316.x, fxo_tmp_expr_s316.x);
        bool4 fxo_tmp_expr_s318 = ((0.0f).xxxx < asfloat(fxo_tmp_expr_s317));
        float4 fxo_tmp_expr_s319 = asfloat((fxo_tmp_expr_s318) ? 0xffffffffu : 0u);
        uint4 fxo_tmp_ssa_s320 = asuint((dot(asfloat(uint4(asuint(fxo_tmp_ssa_s309).y, asuint(fxo_tmp_ssa_s309).x, asuint(fxo_tmp_ssa_s309).y, asuint(fxo_tmp_ssa_s309).y)).xy, asfloat(uint4(asuint(fxo_tmp_ssa_s134).x, asuint(fxo_tmp_ssa_s134).z, asuint(fxo_tmp_ssa_s134).x, asuint(fxo_tmp_ssa_s134).x)).xy).xxxx));
        uint4 fxo_tmp_ssa_s321 = asuint((dot(asfloat(uint4(asuint(fxo_tmp_ssa_s313).x, asuint(fxo_tmp_ssa_s313).y, asuint(fxo_tmp_ssa_s313).z, asuint(fxo_tmp_ssa_s313).x)).xyz, asfloat(uint4(asuint(fxo_tmp_ssa_s134).x, asuint(fxo_tmp_ssa_s134).y, asuint(fxo_tmp_ssa_s134).z, asuint(fxo_tmp_ssa_s134).x)).xyz).xxxx));
        uint4 fxo_tmp_expr_s322 = uint4(fxo_tmp_ssa_s320.x, fxo_tmp_ssa_s321.y, fxo_tmp_ssa_s291.z, fxo_tmp_ssa_s320.x);
        float4 fxo_tmp_expr_s323 = asfloat(fxo_tmp_expr_s322);
        float4 fxo_tmp_expr_s324 = dot(fxo_tmp_expr_s323.xyz, fxo_tmp_expr_s323.xyz).xxxx;
        uint4 fxo_tmp_ssa_s325 = asuint((rsqrt(asfloat(uint4(asuint(fxo_tmp_expr_s324).x, asuint(fxo_tmp_expr_s324).x, asuint(fxo_tmp_expr_s324).x, asuint(fxo_tmp_expr_s324).x)))));
        precise float4 fxo_tmp_precise_s326 = (asfloat(uint4(fxo_tmp_ssa_s325.x, fxo_tmp_ssa_s325.x, fxo_tmp_ssa_s325.x, fxo_tmp_ssa_s325.x)) * asfloat(uint4(fxo_tmp_ssa_s320.x, fxo_tmp_ssa_s321.y, fxo_tmp_ssa_s320.x, fxo_tmp_ssa_s320.x)));
        uint4 fxo_tmp_ssa_s327 = asuint((fxo_tmp_precise_s326));
        precise float4 fxo_tmp_precise_s328 = (asfloat(uint4(asuint(fxo_tmp_ssa_s78).y, asuint(fxo_tmp_ssa_s78).y, asuint(fxo_tmp_ssa_s78).y, asuint(fxo_tmp_ssa_s78).y)) * asfloat(uint4(asuint(fxo_tmp_ssa_s327).x, asuint(fxo_tmp_ssa_s327).y, asuint(fxo_tmp_ssa_s327).x, asuint(fxo_tmp_ssa_s327).x)));
        uint4 fxo_tmp_ssa_s329 = asuint((fxo_tmp_precise_s328));
        precise float4 fxo_tmp_precise_s330 = (asfloat(uint4(asuint(fxo_tmp_ssa_s329).x, asuint(fxo_tmp_ssa_s329).y, asuint(fxo_tmp_ssa_s329).x, asuint(fxo_tmp_ssa_s329).x)) * float4(asfloat(g_framesXY), g_arrayLength, g_parallax, g_UVscale).zzzz);
        uint4 fxo_tmp_ssa_s331 = asuint((fxo_tmp_precise_s330));
        uint fxo_tmp_expr_s332 = fxo_tmp_ssa_s314.z;
        uint4 fxo_tmp_expr_s333 = uint4(fxo_tmp_expr_s332, fxo_tmp_expr_s332, fxo_tmp_expr_s332, fxo_tmp_ssa_s315.w);
        uint4 fxo_tmp_expr_s334 = asuint(fxo_tmp_expr_s319);
        uint4 fxo_tmp_expr_s335 = uint4(fxo_tmp_expr_s334.x, fxo_tmp_expr_s334.x, fxo_tmp_expr_s334.x, fxo_tmp_expr_s334.x);
        uint4 fxo_tmp_expr_s336 = (fxo_tmp_expr_s333 & fxo_tmp_expr_s335);
        precise float4 fxo_tmp_precise_s337 = mad(asfloat(uint4(fxo_tmp_expr_s336.z, fxo_tmp_expr_s336.z, fxo_tmp_expr_s336.z, fxo_tmp_expr_s336.w)), asfloat(uint4(asuint(fxo_tmp_ssa_s83).x, asuint(fxo_tmp_ssa_s83).x, asuint(fxo_tmp_ssa_s83).x, asuint(fxo_tmp_ssa_s83).x)), float4(0.0f, 0.0f, 0.5f, 0.5f));
        uint4 fxo_tmp_ssa_s338 = asuint((fxo_tmp_precise_s337));
        precise float4 fxo_tmp_precise_s339 = mad(asfloat(uint4(asuint(fxo_tmp_ssa_s260).x, asuint(fxo_tmp_ssa_s260).y, asuint(fxo_tmp_ssa_s260).x, asuint(fxo_tmp_ssa_s260).x)), asfloat(uint4(asuint(fxo_tmp_ssa_s78).y, asuint(fxo_tmp_ssa_s78).y, asuint(fxo_tmp_ssa_s78).y, asuint(fxo_tmp_ssa_s78).y)), asfloat(uint4(asuint(fxo_tmp_ssa_s160).z, asuint(fxo_tmp_ssa_s160).w, asuint(fxo_tmp_ssa_s160).z, asuint(fxo_tmp_ssa_s160).z)));
        uint4 fxo_tmp_ssa_s340 = asuint((fxo_tmp_precise_s339));
        precise float4 fxo_tmp_precise_s341 = mad(asfloat(uint4(asuint(fxo_tmp_ssa_s338).z, asuint(fxo_tmp_ssa_s338).z, asuint(fxo_tmp_ssa_s338).z, asuint(fxo_tmp_ssa_s338).w)), asfloat(uint4(asuint(fxo_tmp_ssa_s78).y, asuint(fxo_tmp_ssa_s78).y, asuint(fxo_tmp_ssa_s78).y, asuint(fxo_tmp_ssa_s78).y)), asfloat(uint4(asuint(fxo_tmp_ssa_s340).x, asuint(fxo_tmp_ssa_s340).x, asuint(fxo_tmp_ssa_s340).x, asuint(fxo_tmp_ssa_s340).y)));
        uint4 fxo_tmp_ssa_s342 = asuint((fxo_tmp_precise_s341));
        precise float4 fxo_tmp_precise_s343 = (asfloat(uint4(fxo_tmp_ssa_s252.x, fxo_tmp_ssa_s252.y, fxo_tmp_ssa_s253.z, fxo_tmp_ssa_s253.w)) + asfloat(uint4(asuint(fxo_tmp_ssa_s331).x, asuint(fxo_tmp_ssa_s331).y, asuint(fxo_tmp_ssa_s342).z, asuint(fxo_tmp_ssa_s342).w)));
        o3.xyzw = (fxo_tmp_precise_s343).xyzw;
        precise float4 fxo_tmp_precise_s344 = (asfloat(uint4(fxo_tmp_ssa_s157.z, fxo_tmp_ssa_s157.w, fxo_tmp_ssa_s157.z, fxo_tmp_ssa_s157.z)) + float4(1.0f, 1.0f, 0.0f, 0.0f));
        uint4 fxo_tmp_ssa_s345 = asuint((fxo_tmp_precise_s344));
        precise float4 fxo_tmp_precise_s346 = (asfloat(uint4(asuint(fxo_tmp_ssa_s81).w, asuint(fxo_tmp_ssa_s81).w, asuint(fxo_tmp_ssa_s81).w, asuint(fxo_tmp_ssa_s81).w)) * asfloat(uint4(asuint(fxo_tmp_ssa_s345).x, asuint(fxo_tmp_ssa_s345).x, asuint(fxo_tmp_ssa_s345).x, asuint(fxo_tmp_ssa_s345).y)));
        uint4 fxo_tmp_ssa_s347 = asuint((fxo_tmp_precise_s346));
        precise float4 fxo_tmp_precise_s348 = mad(asfloat(uint4(asuint(fxo_tmp_ssa_s347).x, asuint(fxo_tmp_ssa_s347).x, asuint(fxo_tmp_ssa_s347).x, asuint(fxo_tmp_ssa_s347).w)), float4(2.0f, 0.0f, 0.0f, 2.0f), float4(-1.0f, 0.0f, 0.0f, -1.0f));
        uint4 fxo_tmp_ssa_s349 = asuint((fxo_tmp_precise_s348));
        uint4 fxo_tmp_expr_s350 = asuint(fxo_tmp_ssa_s349);
        uint4 fxo_tmp_expr_s351 = uint4(fxo_tmp_expr_s350.x, fxo_tmp_expr_s350.w, fxo_tmp_expr_s350.x, fxo_tmp_expr_s350.x);
        precise float4 fxo_tmp_expr_s352 = dot(float4(1.0f, 1.0f, 0.0f, 0.0f).xy, abs(asfloat(fxo_tmp_expr_s351)).xy).xxxx;
        precise float4 fxo_tmp_precise_s353 = ((-asfloat(uint4(asuint(fxo_tmp_expr_s352).w, asuint(fxo_tmp_expr_s352).w, asuint(fxo_tmp_expr_s352).w, asuint(fxo_tmp_expr_s352).w))) + (1.0f).xxxx);
        uint4 fxo_tmp_ssa_s354 = asuint((fxo_tmp_precise_s353));
        precise float4 fxo_tmp_precise_s355 = ((-abs(asfloat(uint4(asuint(fxo_tmp_ssa_s349).w, asuint(fxo_tmp_ssa_s349).x, asuint(fxo_tmp_ssa_s349).w, asuint(fxo_tmp_ssa_s349).w)))) + float4(1.0f, 1.0f, 0.0f, 0.0f));
        uint4 fxo_tmp_ssa_s356 = asuint((fxo_tmp_precise_s355));
        uint4 fxo_tmp_ssa_s357 = asuint((asfloat(((asfloat(uint4(asuint(fxo_tmp_ssa_s349).x, asuint(fxo_tmp_ssa_s349).x, asuint(fxo_tmp_ssa_s349).x, asuint(fxo_tmp_ssa_s349).w)) >= float4(0.0f, 0.0f, 0.0f, 0.0f))) ? 0xffffffffu : 0u)));
        uint fxo_tmp_expr_s358 = fxo_tmp_ssa_s357.z;
        uint4 fxo_tmp_expr_s359 = uint4(fxo_tmp_expr_s358, fxo_tmp_expr_s358, fxo_tmp_expr_s358, fxo_tmp_ssa_s357.w);
        precise float4 fxo_tmp_expr_s360 = (asuint(asfloat(fxo_tmp_expr_s359)) != 0u ? float4(0.0f, 0.0f, 1.0f, 1.0f) : float4(0.0f, 0.0f, -1.0f, -1.0f));
        precise float4 fxo_tmp_precise_s361 = (asfloat(uint4(asuint(fxo_tmp_expr_s360).z, asuint(fxo_tmp_expr_s360).w, asuint(fxo_tmp_expr_s360).z, asuint(fxo_tmp_expr_s360).z)) * asfloat(uint4(asuint(fxo_tmp_ssa_s356).x, asuint(fxo_tmp_ssa_s356).y, asuint(fxo_tmp_ssa_s356).x, asuint(fxo_tmp_ssa_s356).x)));
        uint4 fxo_tmp_ssa_s362 = asuint((fxo_tmp_precise_s361));
        uint4 fxo_tmp_expr_s363 = asuint(fxo_tmp_ssa_s354);
        uint4 fxo_tmp_expr_s364 = uint4(fxo_tmp_expr_s363.x, fxo_tmp_expr_s363.x, fxo_tmp_expr_s363.x, fxo_tmp_expr_s363.x);
        bool4 fxo_tmp_expr_s365 = ((0.0f).xxxx >= asfloat(fxo_tmp_expr_s364));
        float4 fxo_tmp_expr_s366 = asfloat((fxo_tmp_expr_s365) ? 0xffffffffu : 0u);
        uint4 fxo_tmp_ssa_s367 = asuint((asuint(asfloat(uint4(asuint(fxo_tmp_expr_s366).w, asuint(fxo_tmp_expr_s366).w, asuint(fxo_tmp_expr_s366).w, asuint(fxo_tmp_expr_s366).w))) != 0u ? asfloat(uint4(asuint(fxo_tmp_ssa_s362).x, asuint(fxo_tmp_ssa_s362).x, asuint(fxo_tmp_ssa_s362).y, asuint(fxo_tmp_ssa_s362).x)) : asfloat(uint4(asuint(fxo_tmp_ssa_s349).x, asuint(fxo_tmp_ssa_s349).x, asuint(fxo_tmp_ssa_s349).w, asuint(fxo_tmp_ssa_s349).x))));
        uint4 fxo_tmp_expr_s368 = uint4(asuint(fxo_tmp_ssa_s354).x, fxo_tmp_ssa_s367.y, fxo_tmp_ssa_s367.z, asuint(fxo_tmp_ssa_s354).x);
        float4 fxo_tmp_expr_s369 = asfloat(fxo_tmp_expr_s368);
        float4 fxo_tmp_expr_s370 = dot(fxo_tmp_expr_s369.xyz, fxo_tmp_expr_s369.xyz).xxxx;
        uint4 fxo_tmp_ssa_s371 = asuint((rsqrt(asfloat(uint4(asuint(fxo_tmp_expr_s370).x, asuint(fxo_tmp_expr_s370).x, asuint(fxo_tmp_expr_s370).x, asuint(fxo_tmp_expr_s370).x)))));
        precise float4 fxo_tmp_precise_s372 = (asfloat(uint4(fxo_tmp_ssa_s371.x, fxo_tmp_ssa_s371.x, fxo_tmp_ssa_s371.x, fxo_tmp_ssa_s371.x)) * asfloat(uint4(asuint(fxo_tmp_ssa_s354).x, fxo_tmp_ssa_s367.y, fxo_tmp_ssa_s367.z, asuint(fxo_tmp_ssa_s354).x)));
        uint4 fxo_tmp_ssa_s373 = asuint((fxo_tmp_precise_s372));
        uint4 fxo_tmp_ssa_s374 = asuint((dot(asfloat(uint4(asuint(fxo_tmp_ssa_s134).y, asuint(fxo_tmp_ssa_s134).z, asuint(fxo_tmp_ssa_s134).x, asuint(fxo_tmp_ssa_s134).y)).xyz, asfloat(uint4(asuint(fxo_tmp_ssa_s373).x, asuint(fxo_tmp_ssa_s373).y, asuint(fxo_tmp_ssa_s373).z, asuint(fxo_tmp_ssa_s373).x)).xyz).xxxx));
        uint4 fxo_tmp_ssa_s375 = asuint((dot((-asfloat(uint4(asuint(fxo_tmp_ssa_s201).y, asuint(fxo_tmp_ssa_s201).z, asuint(fxo_tmp_ssa_s201).x, asuint(fxo_tmp_ssa_s201).y))).xyz, asfloat(uint4(asuint(fxo_tmp_ssa_s373).x, asuint(fxo_tmp_ssa_s373).y, asuint(fxo_tmp_ssa_s373).z, asuint(fxo_tmp_ssa_s373).x)).xyz).xxxx));
        precise float4 fxo_tmp_precise_s376 = (asfloat(uint4(fxo_tmp_ssa_s375.x, fxo_tmp_ssa_s375.x, fxo_tmp_ssa_s375.x, fxo_tmp_ssa_s375.x)) / asfloat(uint4(fxo_tmp_ssa_s374.z, fxo_tmp_ssa_s374.z, fxo_tmp_ssa_s374.z, fxo_tmp_ssa_s374.z)));
        uint4 fxo_tmp_ssa_s377 = asuint((fxo_tmp_precise_s376));
        precise float4 fxo_tmp_precise_s378 = mad(asfloat(uint4(asuint(fxo_tmp_ssa_s134).x, asuint(fxo_tmp_ssa_s134).y, asuint(fxo_tmp_ssa_s134).z, asuint(fxo_tmp_ssa_s134).x)), asfloat(uint4(asuint(fxo_tmp_ssa_s377).x, asuint(fxo_tmp_ssa_s377).x, asuint(fxo_tmp_ssa_s377).x, asuint(fxo_tmp_ssa_s377).x)), asfloat(uint4(asuint(fxo_tmp_ssa_s201).x, asuint(fxo_tmp_ssa_s201).y, asuint(fxo_tmp_ssa_s201).z, asuint(fxo_tmp_ssa_s201).x)));
        uint4 fxo_tmp_ssa_s379 = asuint((fxo_tmp_precise_s378));
        precise float4 fxo_tmp_precise_s380 = (asfloat(uint4(asuint(fxo_tmp_ssa_s373).z, asuint(fxo_tmp_ssa_s373).x, asuint(fxo_tmp_ssa_s373).y, asuint(fxo_tmp_ssa_s373).z)) * float4(1.0f, 0.0f, 0.0f, 0.0f));
        uint4 fxo_tmp_ssa_s381 = asuint((fxo_tmp_precise_s380));
        precise float4 fxo_tmp_precise_s382 = mad(asfloat(uint4(asuint(fxo_tmp_ssa_s373).x, asuint(fxo_tmp_ssa_s373).y, asuint(fxo_tmp_ssa_s373).z, asuint(fxo_tmp_ssa_s373).x)), float4(0.0f, 1.0f, 0.0f, 0.0f), (-asfloat(uint4(asuint(fxo_tmp_ssa_s381).x, asuint(fxo_tmp_ssa_s381).y, asuint(fxo_tmp_ssa_s381).z, asuint(fxo_tmp_ssa_s381).x))));
        uint4 fxo_tmp_ssa_s383 = asuint((fxo_tmp_precise_s382));
        precise float4 fxo_tmp_precise_s384 = (asfloat(uint4(asuint(fxo_tmp_ssa_s383).x, asuint(fxo_tmp_ssa_s383).y, asuint(fxo_tmp_ssa_s383).z, asuint(fxo_tmp_ssa_s383).x)) + float4(0.0f, -0.001f, 0.0f, 0.0f));
        uint4 fxo_tmp_ssa_s385 = asuint((fxo_tmp_precise_s384));
        uint4 fxo_tmp_expr_s386 = asuint(fxo_tmp_ssa_s385);
        uint4 fxo_tmp_expr_s387 = uint4(fxo_tmp_expr_s386.x, fxo_tmp_expr_s386.y, fxo_tmp_expr_s386.x, fxo_tmp_expr_s386.x);
        float4 fxo_tmp_expr_s388 = asfloat(fxo_tmp_expr_s387);
        float4 fxo_tmp_expr_s389 = dot(fxo_tmp_expr_s388.xy, fxo_tmp_expr_s388.xy).xxxx;
        uint4 fxo_tmp_ssa_s390 = asuint((rsqrt(asfloat(uint4(asuint(fxo_tmp_expr_s389).w, asuint(fxo_tmp_expr_s389).w, asuint(fxo_tmp_expr_s389).w, asuint(fxo_tmp_expr_s389).w)))));
        precise float4 fxo_tmp_precise_s391 = (asfloat(uint4(fxo_tmp_ssa_s390.w, fxo_tmp_ssa_s390.w, fxo_tmp_ssa_s390.w, fxo_tmp_ssa_s390.w)) * asfloat(uint4(asuint(fxo_tmp_ssa_s385).x, asuint(fxo_tmp_ssa_s385).y, asuint(fxo_tmp_ssa_s385).z, asuint(fxo_tmp_ssa_s385).x)));
        uint4 fxo_tmp_ssa_s392 = asuint((fxo_tmp_precise_s391));
        precise float4 fxo_tmp_precise_s393 = (asfloat(uint4(asuint(fxo_tmp_ssa_s373).x, asuint(fxo_tmp_ssa_s373).y, asuint(fxo_tmp_ssa_s373).z, asuint(fxo_tmp_ssa_s373).x)) * asfloat(uint4(asuint(fxo_tmp_ssa_s392).x, asuint(fxo_tmp_ssa_s392).y, asuint(fxo_tmp_ssa_s392).z, asuint(fxo_tmp_ssa_s392).x)));
        uint4 fxo_tmp_ssa_s394 = asuint((fxo_tmp_precise_s393));
        precise float4 fxo_tmp_precise_s395 = mad(asfloat(uint4(asuint(fxo_tmp_ssa_s392).z, asuint(fxo_tmp_ssa_s392).x, asuint(fxo_tmp_ssa_s392).y, asuint(fxo_tmp_ssa_s392).z)), asfloat(uint4(asuint(fxo_tmp_ssa_s373).y, asuint(fxo_tmp_ssa_s373).z, asuint(fxo_tmp_ssa_s373).x, asuint(fxo_tmp_ssa_s373).y)), (-asfloat(uint4(asuint(fxo_tmp_ssa_s394).x, asuint(fxo_tmp_ssa_s394).y, asuint(fxo_tmp_ssa_s394).z, asuint(fxo_tmp_ssa_s394).x))));
        uint4 fxo_tmp_ssa_s396 = asuint((fxo_tmp_precise_s395));
        uint4 fxo_tmp_ssa_s397 = asuint((dot(asfloat(uint4(asuint(fxo_tmp_ssa_s379).z, asuint(fxo_tmp_ssa_s379).x, asuint(fxo_tmp_ssa_s379).z, asuint(fxo_tmp_ssa_s379).z)).xy, asfloat(uint4(asuint(fxo_tmp_ssa_s392).x, asuint(fxo_tmp_ssa_s392).y, asuint(fxo_tmp_ssa_s392).x, asuint(fxo_tmp_ssa_s392).x)).xy).xxxx));
        uint4 fxo_tmp_ssa_s398 = asuint((dot(asfloat(uint4(asuint(fxo_tmp_ssa_s379).x, asuint(fxo_tmp_ssa_s379).y, asuint(fxo_tmp_ssa_s379).z, asuint(fxo_tmp_ssa_s379).x)).xyz, asfloat(uint4(asuint(fxo_tmp_ssa_s396).x, asuint(fxo_tmp_ssa_s396).y, asuint(fxo_tmp_ssa_s396).z, asuint(fxo_tmp_ssa_s396).x)).xyz).xxxx));
        uint4 fxo_tmp_expr_s399 = asuint(fxo_tmp_ssa_s377);
        uint4 fxo_tmp_expr_s400 = uint4(fxo_tmp_expr_s399.x, fxo_tmp_expr_s399.x, fxo_tmp_expr_s399.x, fxo_tmp_expr_s399.x);
        bool4 fxo_tmp_expr_s401 = ((0.0f).xxxx < asfloat(fxo_tmp_expr_s400));
        float4 fxo_tmp_expr_s402 = asfloat((fxo_tmp_expr_s401) ? 0xffffffffu : 0u);
        uint4 fxo_tmp_ssa_s403 = asuint((dot(asfloat(uint4(asuint(fxo_tmp_ssa_s392).y, asuint(fxo_tmp_ssa_s392).x, asuint(fxo_tmp_ssa_s392).y, asuint(fxo_tmp_ssa_s392).y)).xy, asfloat(uint4(asuint(fxo_tmp_ssa_s134).x, asuint(fxo_tmp_ssa_s134).z, asuint(fxo_tmp_ssa_s134).x, asuint(fxo_tmp_ssa_s134).x)).xy).xxxx));
        uint4 fxo_tmp_ssa_s404 = asuint((dot(asfloat(uint4(asuint(fxo_tmp_ssa_s396).x, asuint(fxo_tmp_ssa_s396).y, asuint(fxo_tmp_ssa_s396).z, asuint(fxo_tmp_ssa_s396).x)).xyz, asfloat(uint4(asuint(fxo_tmp_ssa_s134).x, asuint(fxo_tmp_ssa_s134).y, asuint(fxo_tmp_ssa_s134).z, asuint(fxo_tmp_ssa_s134).x)).xyz).xxxx));
        uint4 fxo_tmp_expr_s405 = uint4(fxo_tmp_ssa_s403.x, fxo_tmp_ssa_s404.y, fxo_tmp_ssa_s374.z, fxo_tmp_ssa_s403.x);
        float4 fxo_tmp_expr_s406 = asfloat(fxo_tmp_expr_s405);
        float4 fxo_tmp_expr_s407 = dot(fxo_tmp_expr_s406.xyz, fxo_tmp_expr_s406.xyz).xxxx;
        uint4 fxo_tmp_ssa_s408 = asuint((rsqrt(asfloat(uint4(asuint(fxo_tmp_expr_s407).x, asuint(fxo_tmp_expr_s407).x, asuint(fxo_tmp_expr_s407).x, asuint(fxo_tmp_expr_s407).x)))));
        precise float4 fxo_tmp_precise_s409 = (asfloat(uint4(fxo_tmp_ssa_s408.x, fxo_tmp_ssa_s408.x, fxo_tmp_ssa_s408.x, fxo_tmp_ssa_s408.x)) * asfloat(uint4(fxo_tmp_ssa_s403.x, fxo_tmp_ssa_s404.y, fxo_tmp_ssa_s403.x, fxo_tmp_ssa_s403.x)));
        uint4 fxo_tmp_ssa_s410 = asuint((fxo_tmp_precise_s409));
        precise float4 fxo_tmp_precise_s411 = (asfloat(uint4(asuint(fxo_tmp_ssa_s78).y, asuint(fxo_tmp_ssa_s78).y, asuint(fxo_tmp_ssa_s78).y, asuint(fxo_tmp_ssa_s78).y)) * asfloat(uint4(asuint(fxo_tmp_ssa_s410).x, asuint(fxo_tmp_ssa_s410).y, asuint(fxo_tmp_ssa_s410).x, asuint(fxo_tmp_ssa_s410).x)));
        uint4 fxo_tmp_ssa_s412 = asuint((fxo_tmp_precise_s411));
        precise float4 fxo_tmp_precise_s413 = (asfloat(uint4(asuint(fxo_tmp_ssa_s412).x, asuint(fxo_tmp_ssa_s412).y, asuint(fxo_tmp_ssa_s412).x, asuint(fxo_tmp_ssa_s412).x)) * float4(asfloat(g_framesXY), g_arrayLength, g_parallax, g_UVscale).zzzz);
        uint4 fxo_tmp_ssa_s414 = asuint((fxo_tmp_precise_s413));
        uint fxo_tmp_expr_s415 = fxo_tmp_ssa_s397.z;
        uint4 fxo_tmp_expr_s416 = uint4(fxo_tmp_expr_s415, fxo_tmp_expr_s415, fxo_tmp_expr_s415, fxo_tmp_ssa_s398.w);
        uint4 fxo_tmp_expr_s417 = asuint(fxo_tmp_expr_s402);
        uint4 fxo_tmp_expr_s418 = uint4(fxo_tmp_expr_s417.x, fxo_tmp_expr_s417.x, fxo_tmp_expr_s417.x, fxo_tmp_expr_s417.x);
        uint4 fxo_tmp_expr_s419 = (fxo_tmp_expr_s416 & fxo_tmp_expr_s418);
        precise float4 fxo_tmp_precise_s420 = mad(asfloat(uint4(fxo_tmp_expr_s419.x, fxo_tmp_expr_s419.x, fxo_tmp_expr_s419.x, fxo_tmp_expr_s419.w)), asfloat(uint4(asuint(fxo_tmp_ssa_s83).x, asuint(fxo_tmp_ssa_s83).x, asuint(fxo_tmp_ssa_s83).x, asuint(fxo_tmp_ssa_s83).x)), float4(0.5f, 0.0f, 0.0f, 0.5f));
        uint4 fxo_tmp_ssa_s421 = asuint((fxo_tmp_precise_s420));
        precise float4 fxo_tmp_precise_s422 = mad(asfloat(uint4(fxo_tmp_ssa_s157.w, fxo_tmp_ssa_s157.w, fxo_tmp_ssa_s157.w, fxo_tmp_ssa_s157.z)), asfloat(uint4(asuint(fxo_tmp_ssa_s78).y, asuint(fxo_tmp_ssa_s78).y, asuint(fxo_tmp_ssa_s78).y, asuint(fxo_tmp_ssa_s78).y)), asfloat(uint4(asuint(fxo_tmp_ssa_s78).y, asuint(fxo_tmp_ssa_s78).y, asuint(fxo_tmp_ssa_s78).y, asuint(fxo_tmp_ssa_s78).y)));
        uint4 fxo_tmp_ssa_s423 = asuint((fxo_tmp_precise_s422));
        precise float4 fxo_tmp_precise_s424 = mad(asfloat(uint4(asuint(fxo_tmp_ssa_s421).x, asuint(fxo_tmp_ssa_s421).x, asuint(fxo_tmp_ssa_s421).x, asuint(fxo_tmp_ssa_s421).w)), asfloat(uint4(asuint(fxo_tmp_ssa_s78).y, asuint(fxo_tmp_ssa_s78).y, asuint(fxo_tmp_ssa_s78).y, asuint(fxo_tmp_ssa_s78).y)), asfloat(uint4(asuint(fxo_tmp_ssa_s423).z, asuint(fxo_tmp_ssa_s423).z, asuint(fxo_tmp_ssa_s423).z, asuint(fxo_tmp_ssa_s423).w)));
        uint4 fxo_tmp_ssa_s425 = asuint((fxo_tmp_precise_s424));
        precise float4 fxo_tmp_precise_s426 = (asfloat(uint4(fxo_tmp_ssa_s252.x, fxo_tmp_ssa_s252.y, fxo_tmp_ssa_s253.z, fxo_tmp_ssa_s253.w)) + asfloat(uint4(asuint(fxo_tmp_ssa_s414).x, asuint(fxo_tmp_ssa_s414).y, asuint(fxo_tmp_ssa_s425).z, asuint(fxo_tmp_ssa_s425).w)));
        o4.xyzw = (fxo_tmp_precise_s426).xyzw;
        if (ShadowAlgo == 0) {
            precise float4 fxo_tmp_precise_s427 = mad(asfloat(uint4(asuint(fxo_tmp_ssa_s120).y, asuint(fxo_tmp_ssa_s120).z, asuint(fxo_tmp_ssa_s120).y, asuint(fxo_tmp_ssa_s120).w)), asfloat(uint4(r0.z, r0.z, r0.z, r0.z)), asfloat(r2.xyxz));
            uint4 fxo_tmp_ssa_s428 = asuint((fxo_tmp_precise_s427));
            precise float4 fxo_tmp_precise_s429 = (asfloat(uint4(asuint(fxo_tmp_ssa_s428).y, asuint(fxo_tmp_ssa_s428).y, asuint(fxo_tmp_ssa_s428).y, asuint(fxo_tmp_ssa_s428).y)) * float4(g_jitteredViewProjMat[1][0], g_jitteredViewProjMat[1][1], g_jitteredViewProjMat[1][2], g_jitteredViewProjMat[1][3]));
            precise float4 fxo_tmp_precise_s430 = mad(asfloat(uint4(asuint(fxo_tmp_ssa_s428).x, asuint(fxo_tmp_ssa_s428).x, asuint(fxo_tmp_ssa_s428).x, asuint(fxo_tmp_ssa_s428).x)), float4(g_jitteredViewProjMat[0][0], g_jitteredViewProjMat[0][1], g_jitteredViewProjMat[0][2], g_jitteredViewProjMat[0][3]), fxo_tmp_precise_s429);
            precise float4 fxo_tmp_precise_s431 = mad(asfloat(uint4(asuint(fxo_tmp_ssa_s428).w, asuint(fxo_tmp_ssa_s428).w, asuint(fxo_tmp_ssa_s428).w, asuint(fxo_tmp_ssa_s428).w)), float4(g_jitteredViewProjMat[2][0], g_jitteredViewProjMat[2][1], g_jitteredViewProjMat[2][2], g_jitteredViewProjMat[2][3]), fxo_tmp_precise_s430);
            precise float4 fxo_tmp_precise_s432 = (fxo_tmp_precise_s431 + float4(g_jitteredViewProjMat[3][0], g_jitteredViewProjMat[3][1], g_jitteredViewProjMat[3][2], g_jitteredViewProjMat[3][3]));
            precise float4 fxo_tmp_precise_s433 = mad(float4(g_uvOffset.x, g_uvOffset.y, g_shadowBias, asfloat((g_useArraySlicesDistibution) ? 0xffffffffu : 0u)).zzzz, asfloat(uint4(r0.z, r0.z, r0.z, r0.z)), float4(g_shadowAlgoParams.x, g_shadowAlgoParams.y, g_shadowAlgoParams.z, g_shadowAlgoParams.w).xxxx);
            uint4 fxo_tmp_ssa_s434 = asuint((fxo_tmp_precise_s433));
            precise float4 fxo_tmp_precise_s435 = (asfloat(uint4(asuint(fxo_tmp_ssa_s434).x, asuint(fxo_tmp_ssa_s434).x, asuint(fxo_tmp_ssa_s434).x, asuint(fxo_tmp_ssa_s434).x)) + (1e-04f).xxxx);
            uint4 fxo_tmp_ssa_s436 = asuint((fxo_tmp_precise_s435));
            precise float4 fxo_tmp_precise_s437 = mad(asfloat(uint4(asuint(fxo_tmp_ssa_s436).x, asuint(fxo_tmp_ssa_s436).x, asuint(fxo_tmp_ssa_s436).x, asuint(fxo_tmp_ssa_s436).x)), fxo_tmp_precise_s432.wwww, fxo_tmp_precise_s432.zzzz);
            o0.z = (fxo_tmp_precise_s437).z;
            r0.x = asuint(fxo_tmp_ssa_s436).x;
            r0.y = asuint(fxo_tmp_ssa_s428).y;
            r0.w = asuint(fxo_tmp_ssa_s428).w;
            r1.xyzw = asuint(fxo_tmp_precise_s432).xyzw;
        }
        else if (ShadowAlgo == 1 || ShadowAlgo == 2) {
            precise float4 fxo_tmp_precise_s480 = mad(asfloat(uint4(asuint(fxo_tmp_ssa_s120).y, asuint(fxo_tmp_ssa_s120).z, asuint(fxo_tmp_ssa_s120).w, asuint(fxo_tmp_ssa_s120).y)), asfloat(uint4(r0.z, r0.z, r0.z, r0.z)), asfloat(r2.xyzx));
            uint4 fxo_tmp_ssa_s481 = asuint((fxo_tmp_precise_s480));
            precise float4 fxo_tmp_precise_s482 = (asfloat(uint4(asuint(fxo_tmp_ssa_s481).y, asuint(fxo_tmp_ssa_s481).y, asuint(fxo_tmp_ssa_s481).y, asuint(fxo_tmp_ssa_s481).y)) * float4(g_jitteredViewProjMat[1][0], g_jitteredViewProjMat[1][1], g_jitteredViewProjMat[1][2], g_jitteredViewProjMat[1][3]));
            precise float4 fxo_tmp_precise_s483 = mad(asfloat(uint4(asuint(fxo_tmp_ssa_s481).x, asuint(fxo_tmp_ssa_s481).x, asuint(fxo_tmp_ssa_s481).x, asuint(fxo_tmp_ssa_s481).x)), float4(g_jitteredViewProjMat[0][0], g_jitteredViewProjMat[0][1], g_jitteredViewProjMat[0][2], g_jitteredViewProjMat[0][3]), fxo_tmp_precise_s482);
            precise float4 fxo_tmp_precise_s484 = mad(asfloat(uint4(asuint(fxo_tmp_ssa_s481).z, asuint(fxo_tmp_ssa_s481).z, asuint(fxo_tmp_ssa_s481).z, asuint(fxo_tmp_ssa_s481).z)), float4(g_jitteredViewProjMat[2][0], g_jitteredViewProjMat[2][1], g_jitteredViewProjMat[2][2], g_jitteredViewProjMat[2][3]), fxo_tmp_precise_s483);
            precise float4 fxo_tmp_precise_s485 = (fxo_tmp_precise_s484 + float4(g_jitteredViewProjMat[3][0], g_jitteredViewProjMat[3][1], g_jitteredViewProjMat[3][2], g_jitteredViewProjMat[3][3]));
            r0.xyzw = asuint(fxo_tmp_precise_s485).xyzw;
            r1.xyzw = asuint(fxo_tmp_precise_s483).xyzw;
        }
        else {
            precise float4 fxo_tmp_precise_s480 = mad(asfloat(uint4(asuint(fxo_tmp_ssa_s120).y, asuint(fxo_tmp_ssa_s120).z, asuint(fxo_tmp_ssa_s120).w, asuint(fxo_tmp_ssa_s120).y)), asfloat(uint4(r0.z, r0.z, r0.z, r0.z)), asfloat(r2.xyzx));
            uint4 fxo_tmp_ssa_s481 = asuint((fxo_tmp_precise_s480));
            precise float4 fxo_tmp_precise_s482 = (asfloat(uint4(asuint(fxo_tmp_ssa_s481).y, asuint(fxo_tmp_ssa_s481).y, asuint(fxo_tmp_ssa_s481).y, asuint(fxo_tmp_ssa_s481).y)) * float4(g_jitteredViewProjMat[1][0], g_jitteredViewProjMat[1][1], g_jitteredViewProjMat[1][2], g_jitteredViewProjMat[1][3]));
            precise float4 fxo_tmp_precise_s483 = mad(asfloat(uint4(asuint(fxo_tmp_ssa_s481).x, asuint(fxo_tmp_ssa_s481).x, asuint(fxo_tmp_ssa_s481).x, asuint(fxo_tmp_ssa_s481).x)), float4(g_jitteredViewProjMat[0][0], g_jitteredViewProjMat[0][1], g_jitteredViewProjMat[0][2], g_jitteredViewProjMat[0][3]), fxo_tmp_precise_s482);
            precise float4 fxo_tmp_precise_s484 = mad(asfloat(uint4(asuint(fxo_tmp_ssa_s481).z, asuint(fxo_tmp_ssa_s481).z, asuint(fxo_tmp_ssa_s481).z, asuint(fxo_tmp_ssa_s481).z)), float4(g_jitteredViewProjMat[2][0], g_jitteredViewProjMat[2][1], g_jitteredViewProjMat[2][2], g_jitteredViewProjMat[2][3]), fxo_tmp_precise_s483);
            precise float4 fxo_tmp_precise_s485 = (fxo_tmp_precise_s484 + float4(g_jitteredViewProjMat[3][0], g_jitteredViewProjMat[3][1], g_jitteredViewProjMat[3][2], g_jitteredViewProjMat[3][3]));
            precise float4 fxo_tmp_precise_s486 = (asfloat(uint4(asuint(fxo_tmp_ssa_s481).y, asuint(fxo_tmp_ssa_s481).y, asuint(fxo_tmp_ssa_s481).y, asuint(fxo_tmp_ssa_s481).y)) * float4(g_asmIndexTexMat[1][0], g_asmIndexTexMat[1][1], g_asmIndexTexMat[1][2], g_asmIndexTexMat[1][3]).xyzx);
            uint4 fxo_tmp_ssa_s487 = asuint((fxo_tmp_precise_s486));
            precise float4 fxo_tmp_precise_s488 = mad(asfloat(uint4(asuint(fxo_tmp_ssa_s481).x, asuint(fxo_tmp_ssa_s481).x, asuint(fxo_tmp_ssa_s481).x, asuint(fxo_tmp_ssa_s481).x)), float4(g_asmIndexTexMat[0][0], g_asmIndexTexMat[0][1], g_asmIndexTexMat[0][2], g_asmIndexTexMat[0][3]).xyxz, asfloat(uint4(asuint(fxo_tmp_ssa_s487).x, asuint(fxo_tmp_ssa_s487).y, asuint(fxo_tmp_ssa_s487).x, asuint(fxo_tmp_ssa_s487).z)));
            uint4 fxo_tmp_ssa_s489 = asuint((fxo_tmp_precise_s488));
            precise float4 fxo_tmp_precise_s490 = mad(asfloat(uint4(asuint(fxo_tmp_ssa_s481).z, asuint(fxo_tmp_ssa_s481).z, asuint(fxo_tmp_ssa_s481).z, asuint(fxo_tmp_ssa_s481).z)), float4(g_asmIndexTexMat[2][0], g_asmIndexTexMat[2][1], g_asmIndexTexMat[2][2], g_asmIndexTexMat[2][3]).xyzx, asfloat(uint4(asuint(fxo_tmp_ssa_s489).x, asuint(fxo_tmp_ssa_s489).y, asuint(fxo_tmp_ssa_s489).w, asuint(fxo_tmp_ssa_s489).x)));
            uint4 fxo_tmp_ssa_s491 = asuint((fxo_tmp_precise_s490));
            precise float4 fxo_tmp_precise_s492 = (asfloat(uint4(asuint(fxo_tmp_ssa_s491).x, asuint(fxo_tmp_ssa_s491).y, asuint(fxo_tmp_ssa_s491).z, asuint(fxo_tmp_ssa_s491).x)) + float4(g_asmIndexTexMat[3][0], g_asmIndexTexMat[3][1], g_asmIndexTexMat[3][2], g_asmIndexTexMat[3][3]).xyzx);
            o1.xyz = (fxo_tmp_precise_s492).xyz;
            r0.xyz = asuint(fxo_tmp_ssa_s491).xyz;
            r0.w = asuint(fxo_tmp_ssa_s489).w;
            r1.xyzw = asuint(fxo_tmp_precise_s485).xyzw;
            r3.zw = asuint(fxo_tmp_ssa_s423).zw;
            r4.xyz = asuint(fxo_tmp_ssa_s487).xyz;
        }
        if (ShadowAlgo == 0 || ShadowAlgo == 1 || ShadowAlgo == 2) {
            r3.zw = asuint(fxo_tmp_ssa_s423).zw;
            r4.xy = asuint(fxo_tmp_ssa_s414).xy;
            r4.zw = asuint(fxo_tmp_ssa_s425).zw;
        }
        else {
            r4.w = asuint(fxo_tmp_ssa_s425).w;
        }
        r5.xyz = asuint(fxo_tmp_ssa_s396).xyz;
        r5.w = asuint(fxo_tmp_ssa_s338).w;
        r6.xyz = asuint(fxo_tmp_ssa_s134).xyz;
        r7.xy = asuint(fxo_tmp_ssa_s156).xy;
        r7.zw = asuint(fxo_tmp_ssa_s160).zw;
        r8.xy = fxo_tmp_ssa_s252.xy;
        r8.zw = fxo_tmp_ssa_s253.zw;
        r9.x = fxo_tmp_ssa_s403.x;
        r9.y = fxo_tmp_ssa_s404.y;
        r9.z = fxo_tmp_ssa_s374.z;
        r9.w = asuint((asuint(asfloat(uint4(fxo_tmp_ssa_s357.z, fxo_tmp_ssa_s357.z, fxo_tmp_ssa_s357.z, fxo_tmp_ssa_s357.w))) != 0u ? float4(0.0f, 0.0f, 1.0f, 1.0f) : float4(0.0f, 0.0f, -1.0f, -1.0f))).w;
        r10.xy = asuint(fxo_tmp_ssa_s392).xy;
        r10.z = fxo_tmp_ssa_s397.z;
        r10.w = fxo_tmp_ssa_s398.w;
        r11.xyz = asuint(fxo_tmp_ssa_s394).xyz;
        r12.xyz = asuint(fxo_tmp_ssa_s309).xyz;
        r13.xyz = asuint(fxo_tmp_ssa_s311).xyz;
        if (ShadowAlgo == 0) {
            o0.xyw = (asfloat(r1.xyxw)).xyw;
            o1.xyz = (float4(0.0f, 0.0f, 0.0f, 0.0f)).xyz;
            o1.w = (asfloat(r1.zzzz)).w;
        }
        else if (ShadowAlgo == 1 || ShadowAlgo == 2) {
            o0.xyzw = (asfloat(r0)).xyzw;
            o1.xyz = (float4(0.0f, 0.0f, 0.0f, 0.0f)).xyz;
            o1.w = (asfloat(r0.zzzz)).w;
        }
        else {
            o0.xyzw = (asfloat(r1)).xyzw;
            o1.w = (asfloat(r1.zzzz)).w;
        }
    }
    else {
        if (ShadowAlgo == 0) {
            o0.xyw = (asfloat(r1.xyxw)).xyw;
            o1.xyz = (float4(0.0f, 0.0f, 0.0f, 0.0f)).xyz;
            o1.w = (asfloat(r1.zzzz)).w;
        }
        else if (ShadowAlgo == 1 || ShadowAlgo == 2) {
            o0.xyzw = (asfloat(r0)).xyzw;
            o1.xyz = (float4(0.0f, 0.0f, 0.0f, 0.0f)).xyz;
            o1.w = (asfloat(r0.zzzz)).w;
        }
        else {
            o0.xyzw = (asfloat(r1)).xyzw;
            o1.w = (asfloat(r1.zzzz)).w;
        }
    }
    o5.xyzw = (asfloat(r7)).xyzw;
    o6.xyzw = (asfloat(r2)).xyzw;
    o7.xy = (asfloat(r3.xyxx)).xy;
    output.sv_position0 = o0.xyzw;
    output.texcoord1 = o1.xyzw;
    output.texcoord2 = o2.xyzw;
    output.texcoord3 = o3.xyzw;
    output.texcoord4 = o4.xyzw;
    output.texcoord5 = o5.xyzw;
    output.texcoord6 = o6.xyzw;
    output.texcoord7 = o7.xy;
    return output;
}

PS_OUTPUT_1 fxo_entry7(VS_OUTPUT_2 input, uniform bool AlphaTestEnable, uniform bool DitherTestEnable,
    uniform int ShadowAlgo, uniform bool UseTexture2DArray)
{
    PS_OUTPUT_1 output;
    float2 value = frac(input.texcoord5.xy);
    float2 sum = 1.0 - value;
    float value1 = min(sum.y, sum.x);
    float value2 = min(value.y, value.x);
    float sum1 = value.x - value.y;
    float value7 = ceil(sum1);
    float value8 = float(g_framesXY);
    if (ShadowAlgo <= 1)
    {
        output.sv_target0 = input.texcoord1.w;
    }
    else
    {
        output.sv_target0 = min(max(abs(ddy(input.texcoord1.w)), abs(ddx(input.texcoord1.w))), 1.0);
    }
    float product, normalMapArrayW;
    if (UseTexture2DArray)
    {
        uint value3 = asuint(input.texcoord7.y) * 0x2c9277b5u + 0xac564b05u;
        uint value4 = (value3 ^ value3 >> (value3 >> 28u) + 4u) * 0x108ef2d9u;
        uint value5 = (value4 ^ value4 >> 22u) * 0x2c9277b5u + 0xac564b05u;
        uint value6 = (value5 ^ value5 >> (value5 >> 28u) + 4u) * 0x108ef2d9u;
        float particleCurvesX = asfloat(((value6 ^ value6 >> 22u) >> 9u) + 0x3f800000u) - 1.0;
        if (g_useArraySlicesDistibution)
        {
            particleCurvesX = g_particleCurves.SampleLevel(SS_FILTER_LINEAR_ADDRESS_CLAMP_shared,
                float3(particleCurvesX * 0.984375 + 0.0078125, 0.5, g_arraySlicesDistibution), 0.0).x;
        }
        product = particleCurvesX * g_arrayLength;
        normalMapArrayW = normalMapArray.SampleBias(normalArraySml_shared, float3(input.texcoord2.zw, product), -1.0).w;
    }
    else
    {
        normalMapArrayW = tex2Dbias(normalSmlSampler, float4(input.texcoord2.zw, 0.0, -1.0)).w;
    }
    float normalMapArrayW1;
    if (UseTexture2DArray)
    {
        normalMapArrayW1 = normalMapArray.SampleBias(normalArraySml_shared, float3(input.texcoord4.zw, product),
            -1.0).w;
    }
    else
    {
        normalMapArrayW1 = tex2Dbias(normalSmlSampler, float4(input.texcoord4.zw, 0.0, -1.0)).w;
    }
    float normalMapArrayW2;
    if (UseTexture2DArray)
    {
        normalMapArrayW2 = normalMapArray.SampleBias(normalArraySml_shared, float3(input.texcoord3.zw, product),
            -1.0).w;
    }
    else
    {
        normalMapArrayW2 = tex2Dbias(normalSmlSampler, float4(input.texcoord3.zw, 0.0, -1.0)).w;
    }
    float2 sum4 = (0.5 - normalMapArrayW) * input.texcoord2.xy + input.texcoord2.zw;
    float2 sum5 = sum4 - input.texcoord5.zw;
    float2 product2 = (1.0 - sum5 * value8) * (value8 * sum5);
    float value28 = 0.0 >= -(product2.y * product2.x) ? 1.0 : 0.0;
    float2 sum6 = (0.5 - normalMapArrayW2) * input.texcoord3.xy + input.texcoord3.zw;
    float2 product3 = (sum6 - input.texcoord5.zw) * value8;
    float sum7 = product3.x - value7;
    float sum8 = product3.y - (1.0 - value7);
    bool condition16 = 0.0 >= -(sum8 * (1.0 - sum8) * (sum7 * (1.0 - sum7)));
    float2 sum9 = (0.5 - normalMapArrayW1) * input.texcoord4.xy + input.texcoord4.zw;
    float2 sum10 = (sum9 - input.texcoord5.zw) * value8 - 1.0;
    float2 product4 = sum10 * (1.0 - sum10);
    if (dot(float3(value28, condition16 ? 1.0 : 0.0, 0.0 >= -(product4.y * product4.x) ? 1.0 : 0.0),
        float3(value1, abs(sum1), value2)) - 0.5 < 0.0)
    {
        discard;
    }
    bool condition15;
    float value27;
    if (DitherTestEnable)
    {
        float2 product1 = input.sv_position0.xy * 8.0;
        float4 value9 = product1.yyxx >= -product1.yyxx ? float4(8.0, 0.125, 8.0, 0.125)
            : float4(-8.0, -0.125, -8.0, -0.125);
        uint2 value10 = uint2(frac(value9.yw * input.sv_position0.yx) * value9.xz);
        uint value11 = value10.x + (value10.y << 3u);
        float value12 = value11 == 61u ? 0.46153846 : value11 == 62u ? 0.83076924 : 0.33846155;
        bool condition = value11 == 60u;
        float value13 = value11 == 57u ? 0.4923077 : value11 == 58u ? 0.86153847 : value11 == 59u ? 0.36923078
            : condition ? 0.95384616 : value12;
        bool condition1 = value11 == 56u;
        float value14 = value11 == 53u ? 0.7076923 : value11 == 54u ? 0.092307694 : value11 == 55u ? 0.5846154
            : condition1 ? 0.9846154 : value13;
        bool condition2 = value11 == 52u;
        float value15 = value11 == 49u ? 0.73846155 : value11 == 50u ? 0.12307692 : value11 == 51u ? 0.61538464
            : condition2 ? 0.21538462 : value14;
        bool condition3 = value11 == 48u;
        float value16 = value11 == 45u ? 0.2769231 : value11 == 46u ? 0.8923077 : value11 == 47u ? 0.4 : condition3
            ? 0.24615385 : value15;
        bool condition4 = value11 == 44u;
        float value17 = value11 == 41u ? 0.30769232 : value11 == 42u ? 0.9230769 : value11 == 43u ? 0.43076923
            : condition4 ? 0.7692308 : value16;
        bool condition5 = value11 == 40u;
        float value18 = value11 == 37u ? 0.52307695 : value11 == 38u ? 0.15384616 : value11 == 39u ? 0.64615387
            : condition5 ? 0.8 : value17;
        bool condition6 = value11 == 36u;
        float value19 = value11 == 33u ? 0.5538462 : value11 == 34u ? 0.18461539 : value11 == 35u ? 0.6769231
            : condition6 ? 0.03076923 : value18;
        bool condition7 = value11 == 32u;
        float value20 = value11 == 29u ? 0.47692308 : value11 == 30u ? 0.84615386 : value11 == 31u ? 0.35384616
            : condition7 ? 0.06153846 : value19;
        bool condition8 = value11 == 28u;
        float value21 = value11 == 25u ? 0.44615385 : value11 == 26u ? 0.8153846 : value11 == 27u ? 0.32307693
            : condition8 ? 0.9692308 : value20;
        bool condition9 = value11 == 24u;
        float value22 = value11 == 21u ? 0.72307694 : value11 == 22u ? 0.10769231 : value11 == 23u ? 0.6 : condition9
            ? 0.93846154 : value21;
        bool condition10 = value11 == 20u;
        float value23 = value11 == 17u ? 0.6923077 : value11 == 18u ? 0.07692308 : value11 == 19u ? 0.5692308
            : condition10 ? 0.23076923 : value22;
        bool condition11 = value11 == 16u;
        float value24 = value11 == 13u ? 0.2923077 : value11 == 14u ? 0.9076923 : value11 == 15u ? 0.41538462
            : condition11 ? 0.2 : value23;
        bool condition12 = value11 == 12u;
        float value25 = value11 == 9u ? 0.26153848 : value11 == 10u ? 0.8769231 : value11 == 11u ? 0.3846154
            : condition12 ? 0.7846154 : value24;
        bool condition13 = value11 == 8u;
        float value26 = value11 == 5u ? 0.53846157 : value11 == 6u ? 0.16923077 : value11 == 7u ? 0.6615385
            : condition13 ? 0.75384617 : value25;
        bool condition14 = value11 == 4u;
        value27 = value11 == 1u ? 0.50769234 : value11 == 2u ? 0.13846155 : value11 == 3u ? 0.63076925 : condition14
            ? 0.046153847 : value26;
        condition15 = value11 == 0u;
    }
    float diffuseMapArrayW;
    if (UseTexture2DArray && (AlphaTestEnable || DitherTestEnable))
    {
        diffuseMapArrayW = diffuseMapArray.Sample(albedoArraySml_shared, float3(sum4, product)).w;
    }
    else if (AlphaTestEnable || DitherTestEnable)
    {
        diffuseMapArrayW = tex2D(albedoSmlSampler, sum4).w;
    }
    float diffuseMapArrayW1;
    if (UseTexture2DArray && (AlphaTestEnable || DitherTestEnable))
    {
        diffuseMapArrayW1 = diffuseMapArray.Sample(albedoArraySml_shared, float3(sum6, product)).w;
    }
    else if (AlphaTestEnable || DitherTestEnable)
    {
        diffuseMapArrayW1 = tex2D(albedoSmlSampler, sum6).w;
    }
    float diffuseMapArrayW2;
    if (UseTexture2DArray && (AlphaTestEnable || DitherTestEnable))
    {
        diffuseMapArrayW2 = diffuseMapArray.Sample(albedoArraySml_shared, float3(sum9, product)).w;
    }
    else if (AlphaTestEnable || DitherTestEnable)
    {
        diffuseMapArrayW2 = tex2D(albedoSmlSampler, sum9).w;
    }
    float sum11;
    if (AlphaTestEnable || DitherTestEnable)
    {
        sum11 = diffuseMapArrayW2 * value2 + (diffuseMapArrayW * value1 + abs(sum1) * diffuseMapArrayW1);
        if (DitherTestEnable)
        {
            float product5 = sum11 * sum11;
            if (product5 * product5 * g_ditherCoeff * input.texcoord6.w * 0.01 - (condition15 ? 0.015384615 : value27)
                - 0.0001 < 0.0)
            {
                discard;
            }
        }
    }
    float sum3;
    float2 sum2;
    float4 asmIndexTextureSample;
    if (ShadowAlgo == 3)
    {
        asmIndexTextureSample = tex2Dlod(g_asmIndexSampler, float4(input.texcoord1.xy, 0.0, 2.0));
        sum2 = floor(abs(asmIndexTextureSample.w)) * g_asmParams.xy * input.texcoord1.xy + asmIndexTextureSample.xy;
        sum3 = asmIndexTextureSample.z + input.texcoord1.z;
    }
    if (AlphaTestEnable)
    {
        if (sum11 - float(alphaReference) * 0.003921569 - 0.0001 < 0.0)
        {
            discard;
        }
    }
    if (ShadowAlgo == 3)
    {
        if (sum3 < tex2Dlod(g_asmDemSampler, float4(g_asmParams.xy * 0.5 + sum2, 0.0, 0.0)).x + 0.004
            && 0.0 < asmIndexTextureSample.w)
        {
            discard;
        }
    }
    return output;
}

VS_OUTPUT_2 fxo_entry8(VS_INPUT_3 input, uniform int ShadowAlgo, uniform int VertexColorMode)
{
    VS_OUTPUT_2 output;
    float3 direction = normalize(-g_sunLight.m_dir);
    float2 product = direction.xy * 0.0;
    float2 product1 = direction.yz * 0.0;
    float sum1 = product1.x - direction.z;
    float sum2 = direction.x - product.y;
    float product2 = rsqrt(dot(float2(sum1, sum2), float2(sum1, sum2))) * (product1.y - product.x);
    float2 direction1 = normalize(float2(sum1, sum2));
    float2 product3 = direction.yz * direction1.yx;
    float2 product4 = direction1 * direction.yx;
    float sum4 = product2 * input.position0.x + (product4.y - product3.y) * input.position0.y;
    float2 product5 = direction1 * input.position0.x;
    float sum3 = product5.x + (product2 * direction.z - product3.x) * input.position0.y;
    float sum5 = product5.y + (product4.x - direction.x * product2) * input.position0.y;
    float sum6 = sum3 + g_sunLight.m_dir.x;
    float sum7 = sum4 + g_sunLight.m_dir.y;
    float sum8 = sum5 + g_sunLight.m_dir.z;
    float3 ratio = direction / dot(float3(1.0, 1.0, 1.0), abs(direction));
    bool2 condition = ratio.xz >= 0.0;
    float value2 = float(g_framesXY - 1);
    float2 product10 = value2
        * ((0.0 >= ratio.y ? (condition ? 1.0 : -1.0) * (1.0 - abs(ratio.zx)) : ratio.xz) * 0.5 + 0.5);
    float ratio1 = 1.0 / value2;
    float2 value3 = floor(product10);
    float2 sum16 = ratio1 * value3 * 2.0 - 1.0;
    float sum17 = 1.0 - dot(float2(1.0, 1.0), abs(sum16.yx));
    float3 direction2 = normalize(float3(sum17, 0.0 >= sum17 ? (sum16.yx >= 0.0 ? 1.0 : -1.0) * (1.0 - abs(sum16))
        : sum16.yx));
    float2 product11 = direction2.xy * 0.0;
    float2 product12 = direction2.xz * 0.0;
    float sum18 = product12.x - direction2.z + 0.0;
    float sum19 = direction2.y - product11.x - 0.001;
    float2 direction3 = normalize(float2(sum18, sum19));
    float product13 = rsqrt(dot(float2(sum18, sum19), float2(sum18, sum19))) * (product12.y - product11.y + 0.0);
    float2 product14 = direction2.xy * direction3;
    float sum20 = product13 * direction2.y - product14.x;
    float2 product15 = direction3 * direction2.zx;
    float sum21 = product15.x - product14.y;
    float sum22 = product15.y - direction2.z * product13;
    float dotProduct1 = dot(float3(sum7, sum8, sum6), direction2);
    float ratio2 = dot(g_sunLight.m_dir.yzx, direction2) / dotProduct1;
    float ratio3 = 1.0 / float(g_framesXY);
    float2 product16 = ratio3
        * normalize(float3(dot(direction3.yx, float2(sum6, sum8)),
        dot(float3(sum20, sum21, sum22), float3(sum6, sum7, sum8)), dotProduct1)).xy * g_parallax;
    float sum23 = sum6 * ratio2 - g_sunLight.m_dir.x;
    float sum24 = sum8 * ratio2 - g_sunLight.m_dir.z;
    bool condition1 = 0.0 < ratio2;
    float value4 = condition1 ? dot(float2(sum24, sum23), direction3) : 0.0;
    float value5 = condition1
        ? dot(float3(sum23, sum7 * ratio2 - g_sunLight.m_dir.y, sum24), float3(sum20, sum21, sum22)) : 0.0;
    float ratio4 = 1.0 / g_UVscale;
    float2 product17 = value3 * ratio3;
    float2 value6 = frac(product10);
    float2 sum25 = ceil(value6.x - value6.y) * float2(1.0, -1.0) + float2(0.0, 1.0);
    float2 sum26 = sum25 * ratio3 + product17;
    float2 sum27 = ratio1 * (value3 + sum25) * 2.0 - 1.0;
    float sum28 = 1.0 - dot(float2(1.0, 1.0), abs(sum27.yx));
    float3 direction4 = normalize(float3(sum28, 0.0 >= sum28 ? (sum27.yx >= 0.0 ? 1.0 : -1.0) * (1.0 - abs(sum27))
        : sum27.yx));
    float2 product18 = direction4.xy * 0.0;
    float2 product19 = direction4.xz * 0.0;
    float sum29 = product19.x - direction4.z + 0.0;
    float sum30 = direction4.y - product18.x - 0.001;
    float2 direction5 = normalize(float2(sum29, sum30));
    float product20 = rsqrt(dot(float2(sum29, sum30), float2(sum29, sum30))) * (product19.y - product18.y + 0.0);
    float2 product21 = direction4.xy * direction5;
    float sum31 = product20 * direction4.y - product21.x;
    float2 product22 = direction5 * direction4.zx;
    float sum32 = product22.x - product21.y;
    float sum33 = product22.y - direction4.z * product20;
    float dotProduct2 = dot(float3(sum7, sum8, sum6), direction4);
    float ratio5 = dot(g_sunLight.m_dir.yzx, direction4) / dotProduct2;
    float sum34 = sum6 * ratio5 - g_sunLight.m_dir.x;
    float sum35 = sum8 * ratio5 - g_sunLight.m_dir.z;
    bool condition2 = 0.0 < ratio5;
    float dotProduct3 = dot(float3(sum31, sum32, sum33), float3(sum6, sum7, sum8));
    float dotProduct4 = dot(direction5.yx, float2(sum6, sum8));
    float sum36 = (condition2
        ? dot(float3(sum34, sum7 * ratio5 - g_sunLight.m_dir.y, sum35), float3(sum31, sum32, sum33)) : 0.0) * ratio4
        + 0.5;
    float sum37 = ((condition2 ? dot(float2(sum35, sum34), direction5) : 0.0) * ratio4 + 0.5) * ratio3 + sum26.x;
    float2 sum38 = value3 * ratio3 + ratio3;
    float2 sum39 = ratio1 * (value3 + 1.0) * 2.0 - 1.0;
    float sum40 = 1.0 - dot(float2(1.0, 1.0), abs(sum39.yx));
    float3 direction6 = normalize(float3(sum40, 0.0 >= sum40 ? (sum39.yx >= 0.0 ? 1.0 : -1.0) * (1.0 - abs(sum39))
        : sum39.yx));
    float2 product23 = direction6.xy * 0.0;
    float2 product24 = direction6.xz * 0.0;
    float sum41 = product24.x - direction6.z + 0.0;
    float sum42 = direction6.y - product23.x - 0.001;
    float2 direction7 = normalize(float2(sum41, sum42));
    float product25 = rsqrt(dot(float2(sum41, sum42), float2(sum41, sum42))) * (product24.y - product23.y + 0.0);
    float2 product26 = direction6.xy * direction7;
    float sum43 = product25 * direction6.y - product26.x;
    float2 product27 = direction7 * direction6.zx;
    float sum44 = product27.x - product26.y;
    float sum45 = product27.y - direction6.z * product25;
    float dotProduct5 = dot(float3(sum7, sum8, sum6), direction6);
    float ratio6 = dot(g_sunLight.m_dir.yzx, direction6) / dotProduct5;
    float sum46 = sum6 * ratio6 - g_sunLight.m_dir.x;
    float sum47 = sum8 * ratio6 - g_sunLight.m_dir.z;
    bool condition3 = 0.0 < ratio6;
    float dotProduct6 = dot(float3(sum43, sum44, sum45), float3(sum6, sum7, sum8));
    float dotProduct7 = dot(direction7.yx, float2(sum6, sum8));
    float sum48 = (condition3
        ? dot(float3(sum46, sum7 * ratio6 - g_sunLight.m_dir.y, sum47), float3(sum43, sum44, sum45)) : 0.0) * ratio4
        + 0.5;
    float sum49 = ((condition3 ? dot(float2(sum47, sum46), direction7) : 0.0) * ratio4 + 0.5) * ratio3 + sum38.x;
    output.texcoord2 = float4(product16 + -0.0, (value4 * ratio4 + 0.5) * ratio3 + product17.x - g_uvOffset.x,
        (value5 * ratio4 + 0.5) * ratio3 + product17.y - g_uvOffset.y);
    output.texcoord3 = float4(-0.0 + ratio3 * normalize(float3(dotProduct4, dotProduct3, dotProduct2)).xy * g_parallax,
        sum37 - g_uvOffset.x, sum36 * ratio3 + sum26.y - g_uvOffset.y);
    output.texcoord4 = float4(-0.0 + ratio3 * normalize(float3(dotProduct7, dotProduct6, dotProduct5)).xy * g_parallax,
        sum49 - g_uvOffset.x, sum48 * ratio3 + sum38.y - g_uvOffset.y);
    output.texcoord5 = float4(product10, product17);
    output.texcoord6 = float4(direction, 1.0);
    output.texcoord7 = 0.0;
    float sum15;
    float2 sum14, value1;
    float3 transformed2;
    float4 transformed1, transformed3;
    if (VertexColorMode == 1 || VertexColorMode == 4)
    {
        float2 value = float2(input.normal0 >> uint2(8u, 16u) & 255u);
        float sum = float(input.normal0 & 255u) * 0.007874016 - 1.0;
        float3 transformed = mul(float3(sum3, sum4, sum5), (float3x3)g_world);
        float3 sum9 = normalize(transformed) * length(transformed) + g_world[3].xyz;
        float sum10 = dot(g_world[3].xyz, float3(1.0, 1.0, 1.0)) + input.color0.y;
        float dotProduct = dot(sum9, sum10.xxx);
        float product6 = g_windParams.p1.x * 0.05;
        float2 sum11 = frac((frac((dotProduct + g_time.x) * float2(1.975, 0.793)) * 2.0 - 1.0) * product6 + 0.5) * 2.0
            - 1.0;
        float2 sum12 = frac((frac((sum10 + g_time.x) * float2(0.375, 0.193)) * 2.0 - 1.0) * product6 + 0.5) * 2.0 - 1.0;
        float2 product7 = (3.0 - abs(sum11) * 2.0) * (abs(sum11) * abs(sum11));
        float2 product8 = (3.0 - abs(sum12) * 2.0) * (abs(sum12) * abs(sum12));
        float3 sum13 = (product7.y + product7.x)
            * (normalize(mul(float3(sum, value * 0.007874016 - 1.0), (float3x3)g_world))
            * (input.color0.x * g_vertexAnimationParams.y)) + sum9;
        float product9 = saturate(1.0 - input.color0.z) * (product8.y + product8.x);
        sum15 = product9 * g_vertexAnimationParams.x + sum13.y;
        sum14 = product9 * g_windParams.p0.xy * g_vertexAnimationParams.x + sum13.xz;
        transformed1 = mul(float4(float3(sum14.x, sum15, sum14.y), 1.0), g_viewProjMat);
    }
    else
    {
        transformed2 = mul(float4(float3(sum3, sum4, sum5), 1.0), g_world).xyz;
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
        output.sv_position0.z = (g_shadowBias + g_shadowAlgoParams.x + 0.0001) * value1.y + value1.x;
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
        output.texcoord1.xyz = mul(float4(float3(sum14.x, sum15, sum14.y), 1.0), g_asmIndexTexMat).xyz;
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
        PixelShader = compile ps_5 fxo_entry1(alphaTestEnable, ditherTestEnable, g_enableConvertTolinear, g_useTexture2DArray, g_writeGBufferVelocity);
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
        VertexShader = compile vs_5 fxo_entry2(g_vertexColorMode);
        PixelShader = compile ps_5 fxo_entry3(alphaTestEnable, ditherTestEnable, g_enableConvertTolinear, g_useTexture2DArray, g_writeGBufferVelocity);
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
        VertexShader = compile vs_5 fxo_entry4(g_vertexColorMode);
        PixelShader = compile ps_5 fxo_entry5(alphaTestEnable, g_applyFog);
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
        VertexShader = compile vs_5 fxo_entry6(g_shadowAlgo, g_vertexColorMode);
        PixelShader = compile ps_5 fxo_entry7(alphaTestEnable, ditherTestEnable, g_shadowAlgo, g_useTexture2DArray);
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
        VertexShader = compile vs_5 fxo_entry8(g_shadowAlgo, g_vertexColorMode);
        PixelShader = compile ps_5 fxo_entry7(alphaTestEnable, ditherTestEnable, g_shadowAlgo, g_useTexture2DArray);
    }
}

