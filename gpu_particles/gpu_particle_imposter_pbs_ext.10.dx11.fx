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
    uint value = g_lastAliveList[input.sv_instanceid0] * g_particleStride;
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
    uint value7 = particlesStaticSample2 * 0x2c9277b5u + 0xac564b05u;
    uint value8 = (value7 ^ value7 >> (value7 >> 28u) + 4u) * 0x108ef2d9u;
    uint value9 = ((value8 ^ value8 >> 22u) + value4.y) * 0x2c9277b5u + 0xac564b05u;
    uint value10 = (value9 ^ value9 >> (value9 >> 28u) + 4u) * 0x108ef2d9u;
    uint value11 = value10 ^ value10 >> 22u;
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

        value34 = cos(product1);
        value33 = (dot(value26, value26) == 0.0 ? 0.0 : normalize(value26)) * sin(product1);
    }
    else
    {
        value34 = 1.0;
        value33 = 0.0;
    }

    float4 particleGradientsXyzw;

    if (g_useGradient)
    {
        particleGradientsXyzw = g_particleGradients.SampleLevel(SS_FILTER_AUTO_ADDRESS_CLAMP_shared,
            float3(sum, 0.5, g_colorOverLifetime), 0.0);
    }
    else
    {
        particleGradientsXyzw = 1.0;
    }

    if (g_useTemperatureGradient)
    {
        bool condition = 0u < g_fieldOffsets[3].x;

        particleGradientsXyzw *= g_particleGradients.SampleLevel(SS_FILTER_AUTO_ADDRESS_CLAMP_shared,
            float3(asfloat(condition ? g_particlesStatic.Load(value + g_fieldOffsets[3].x) : 0u), 0.5,
            g_colorOverTemperature), 0.0);
    }

    if (g_useRandomGradient)
    {
        uint value35 = value11 * 0x2c9277b5u + 0xac564b05u;
        uint value36 = (value35 ^ value35 >> (value35 >> 28u) + 4u) * 0x108ef2d9u;
        uint value37 = value36 >> 22u;

        particleGradientsXyzw *= g_particleGradients.SampleLevel(SS_FILTER_AUTO_ADDRESS_CLAMP_shared,
            float3(asfloat(((value36 ^ value37) >> 9u) + 0x3f800000u) - 1.0, 0.5, g_randomGradientColor), 0.0);
    }

    float particleCurvesX;

    if (g_useDitherOverLifetime)
    {
        particleCurvesX = g_particleCurves.SampleLevel(SS_FILTER_LINEAR_ADDRESS_CLAMP_shared,
            float3(sum * 0.984375 + 0.0078125, 0.5, g_ditheringOverLifetime), 0.0).x;
    }
    else
    {
        particleCurvesX = 1.0;
    }

    float3 sum4 = g_cameraPos.xyz - value3;
    float ratio = 1.0 / float(g_framesXY);
    float value38 = float(g_framesXY - 1);
    float ratio1 = 1.0 / value38;
    float ratio2 = 1.0 / g_UVscale;
    float3 direction = normalize(sum4);
    float3 sum5 = value34 * direction + (value33.yzx * direction.zxy - value33.zxy * direction.yzx);
    float3 sum6 = (value33 * sum5.yzx - value33.yzx * sum5) * 2.0 + direction.zxy;
    float2 product2 = direction.xy * 0.0;
    float2 product3 = direction.yz * 0.0;
    float sum7 = product3.x - direction.z;
    float sum8 = direction.x - product2.y;
    float product4 = rsqrt(dot(float2(sum7, sum8), float2(sum7, sum8))) * (product3.y - product2.x);
    float2 direction1 = normalize(float2(sum7, sum8));
    float2 product5 = direction.yz * direction1.yx;
    float2 product6 = direction1 * direction.yx;
    float sum10 = product4 * input.position0.x + (product6.y - product5.y) * input.position0.y;
    float2 product7 = direction1 * input.position0.x;
    float sum9 = product7.x + (product4 * direction.z - product5.x) * input.position0.y;
    float sum11 = product7.y + (product6.x - direction.x * product4) * input.position0.y;
    float sum12 = sum9 - sum4.x;
    float sum13 = sum10 - sum4.y;
    float sum14 = sum11 - sum4.z;
    float sum15 = value34 * sum13 + (value33.z * sum12 - value33.x * sum14);
    float sum16 = value34 * sum14 + (value33.x * sum13 - value33.y * sum12);
    float sum17 = value34 * sum12 + (value33.y * sum14 - value33.z * sum13);
    float sum18 = (value33.y * sum16 - value33.z * sum15) * 2.0 + sum12;
    float sum19 = (value33.z * sum17 - value33.x * sum16) * 2.0 + sum13;
    float sum20 = (value33.x * sum15 - value33.y * sum17) * 2.0 + sum14;
    float3 ratio3 = sum6 / dot(float3(1.0, 1.0, 1.0), abs(sum6.yxz));
    bool condition1 = 0.0 >= ratio3.z;
    float2 product8 = value38
        * ((condition1 ? (1.0 - abs(ratio3.xy)) * (ratio3.yx >= 0.0 ? 1.0 : -1.0) : ratio3.yx) * 0.5 + 0.5);
    float2 value39 = floor(product8);
    float2 product9 = ratio * value39;
    float2 sum21 = ratio1 * value39 * 2.0 - 1.0;
    float sum22 = 1.0 - dot(float2(1.0, 1.0), abs(sum21.yx));
    float3 direction2 = normalize(float3(sum22, 0.0 >= sum22 ? (sum21.yx >= 0.0 ? 1.0 : -1.0) * (1.0 - abs(sum21))
        : sum21.yx));
    float3 sum23 = value34 * sum4 + (value33.yzx * sum4.zxy - sum4.yzx * value33.zxy);
    float3 sum24 = (value33 * sum23.yzx - value33.yzx * sum23) * 2.0 + sum4.zxy;
    float dotProduct = dot(float3(sum19, sum20, sum18), direction2);
    float ratio4 = dot(-sum24.zxy, direction2) / dotProduct;
    float sum25 = sum18 * ratio4 + sum24.y;
    float sum26 = sum20 * ratio4 + sum24.x;
    float2 product10 = direction2.xy * 0.0;
    float2 product11 = direction2.xz * 0.0;
    float sum27 = product11.x - direction2.z + 0.0;
    float sum28 = direction2.y - product10.x - 0.001;
    float2 direction3 = normalize(float2(sum27, sum28));
    float product12 = rsqrt(dot(float2(sum27, sum28), float2(sum27, sum28))) * (product11.y - product10.y + 0.0);
    float2 product13 = direction2.xy * direction3;
    float sum29 = product12 * direction2.y - product13.x;
    float2 product14 = direction3 * direction2.zx;
    float sum30 = product14.x - product13.y;
    float sum31 = product14.y - direction2.z * product12;
    bool condition2 = 0.0 < ratio4;
    float value40 = condition2 ? dot(float2(sum26, sum25), direction3) : 0.0;
    float value41 = condition2 ? dot(float3(sum25, sum19 * ratio4 + sum24.z, sum26), float3(sum29, sum30, sum31)) : 0.0;
    float2 product15 = ratio
        * normalize(float3(dot(direction3.yx, float2(sum18, sum20)),
        dot(float3(sum29, sum30, sum31), float3(sum18, sum19, sum20)), dotProduct)).xy * g_parallax;
    float2 value42 = frac(product8);
    float2 sum32 = ceil(value42.x - value42.y) * float2(1.0, -1.0) + float2(0.0, 1.0);
    float2 sum33 = ratio1 * (sum32 + value39) * 2.0 - 1.0;
    float sum34 = 1.0 - dot(float2(1.0, 1.0), abs(sum33.yx));
    float3 direction4 = normalize(float3(sum34, 0.0 >= sum34 ? (1.0 - abs(sum33)) * (sum33.yx >= 0.0 ? 1.0 : -1.0)
        : sum33.yx));
    float dotProduct1 = dot(float3(sum19, sum20, sum18), direction4);
    float ratio5 = dot(-sum24.zxy, direction4) / dotProduct1;
    float sum35 = sum18 * ratio5 + sum24.y;
    float sum36 = sum20 * ratio5 + sum24.x;
    float2 product16 = direction4.xy * 0.0;
    float2 product17 = direction4.xz * 0.0;
    float sum37 = product17.x - direction4.z + 0.0;
    float sum38 = direction4.y - product16.x - 0.001;
    float2 direction5 = normalize(float2(sum37, sum38));
    float product18 = rsqrt(dot(float2(sum37, sum38), float2(sum37, sum38))) * (product17.y - product16.y + 0.0);
    float2 product19 = direction4.xy * direction5;
    float sum39 = product18 * direction4.y - product19.x;
    float2 product20 = direction5 * direction4.zx;
    float sum40 = product20.x - product19.y;
    float sum41 = product20.y - direction4.z * product18;
    bool condition3 = 0.0 < ratio5;
    float value43 = condition3 ? dot(float2(sum36, sum35), direction5) : 0.0;
    float value44 = condition3 ? dot(float3(sum35, sum19 * ratio5 + sum24.z, sum36), float3(sum39, sum40, sum41)) : 0.0;
    float2 product21 = ratio
        * normalize(float3(dot(direction5.yx, float2(sum18, sum20)),
        dot(float3(sum39, sum40, sum41), float3(sum18, sum19, sum20)), dotProduct1)).xy * g_parallax;
    float2 sum42 = sum32 * ratio + product9;
    float2 sum43 = ratio1 * (value39 + 1.0) * 2.0 - 1.0;
    float sum44 = 1.0 - dot(float2(1.0, 1.0), abs(sum43.yx));
    float3 direction6 = normalize(float3(sum44, 0.0 >= sum44 ? (sum43.yx >= 0.0 ? 1.0 : -1.0) * (1.0 - abs(sum43))
        : sum43.yx));
    float dotProduct2 = dot(float3(sum19, sum20, sum18), direction6);
    float ratio6 = dot(-sum24.zxy, direction6) / dotProduct2;
    float sum45 = sum18 * ratio6 + sum24.y;
    float sum46 = sum20 * ratio6 + sum24.x;
    float2 product22 = direction6.xy * 0.0;
    float2 product23 = direction6.xz * 0.0;
    float sum47 = product23.x - direction6.z + 0.0;
    float sum48 = direction6.y - product22.x - 0.001;
    float2 direction7 = normalize(float2(sum47, sum48));
    float product24 = rsqrt(dot(float2(sum47, sum48), float2(sum47, sum48))) * (product23.y - product22.y + 0.0);
    float2 product25 = direction6.xy * direction7;
    float sum49 = product24 * direction6.y - product25.x;
    float2 product26 = direction7 * direction6.zx;
    float sum50 = product26.x - product25.y;
    float sum51 = product26.y - direction6.z * product24;
    bool condition4 = 0.0 < ratio6;
    float value45 = condition4 ? dot(float2(sum46, sum45), direction7) : 0.0;
    float value46 = condition4 ? dot(float3(sum45, sum19 * ratio6 + sum24.z, sum46), float3(sum49, sum50, sum51)) : 0.0;
    float2 product27 = ratio
        * normalize(float3(dot(direction7.yx, float2(sum18, sum20)),
        dot(float3(sum49, sum50, sum51), float3(sum18, sum19, sum20)), dotProduct2)).xy * g_parallax;
    float2 sum52 = value39 * ratio + ratio;
    float product28 = sum9 * particlesStaticX;
    float product29 = sum10 * particlesStaticX;
    float product30 = sum11 * particlesStaticX;
    float sum56 = float(input.normal0 & 255u) * 0.007874016 - 1.0;
    float2 sum57 = float2(input.normal0 >> uint2(8u, 16u) & 255u) * 0.007874016 - 1.0;
    float2 product31 = sum57 * value33.zx;
    float2 product32 = value33.xy * sum57;
    float2 product33 = value34 * sum57;
    float sum58 = product33.x + (value33.z * sum56 - product31.y);
    float sum59 = product33.y + (product32.x - sum56 * value33.y);
    float sum60 = value34 * sum56 + (product32.y - product31.x);
    float sum61 = (value33.y * sum59 - value33.z * sum58) * 2.0 + sum56;
    float sum62 = (value33.z * sum60 - value33.x * sum59) * 2.0 + sum57.x;
    float sum63 = (value33.x * sum58 - value33.y * sum60) * 2.0 + sum57.y;
    float sum72 = float(input.tangent0 & 255u) * 0.007874016 - 1.0;
    float2 sum73 = float2(input.tangent0 >> uint2(8u, 16u) & 255u) * 0.007874016 - 1.0;
    float2 product40 = sum73 * value33.zx;
    float2 product41 = value33.xy * sum73;
    float2 product42 = value34 * sum73;
    float sum74 = product42.x + (value33.z * sum72 - product40.y);
    float sum75 = product42.y + (product41.x - sum72 * value33.y);
    float sum76 = value34 * sum72 + (product41.y - product40.x);
    float product43 = value33.z * sum74;
    float product44 = value33.x * sum75;
    float sum77 = float(input.binormal0 & 255u) * 0.007874016 - 1.0;
    float2 sum78 = float2(input.binormal0 >> uint2(8u, 16u) & 255u) * 0.007874016 - 1.0;
    float2 product45 = sum78 * value33.zx;
    float2 product46 = value33.xy * sum78;
    float2 product47 = value34 * sum78;
    float sum79 = product47.x + (value33.z * sum77 - product45.y);
    float sum80 = product47.y + (product46.x - sum77 * value33.y);
    float sum81 = value34 * sum77 + (product46.y - product45.x);
    float product48 = value33.z * sum79;
    float product49 = value33.x * sum80;
    uint4 value47 = uint4(saturate(particleGradientsXyzw) * 255.0);
    uint2 value48 = value47.yz << uint2(16u, 8u);

    output.texcoord1 = float3(sum61, sum62, sum63);
    output.texcoord2 = float3((value33.y * sum75 - product43) * 2.0 + sum72, (value33.z * sum76 - product44) * 2.0
        + sum73.x, (value33.x * sum74 - value33.y * sum76) * 2.0 + sum73.y);
    output.texcoord3 = float3((value33.y * sum80 - product48) * 2.0 + sum77, (value33.z * sum81 - product49) * 2.0
        + sum78.x, (value33.x * sum79 - value33.y * sum81) * 2.0 + sum78.y);
    output.texcoord5 = 0.0;
    output.texcoord6 = float4(product15 + -0.0, (value40 * ratio2 + 0.5) * ratio + product9.x - g_uvOffset.x,
        (value41 * ratio2 + 0.5) * ratio + product9.y - g_uvOffset.y);
    output.texcoord7 = float4(-0.0 + product21, (value43 * ratio2 + 0.5) * ratio + sum42.x - g_uvOffset.x,
        (value44 * ratio2 + 0.5) * ratio + sum42.y - g_uvOffset.y);
    output.texcoord8 = float4(-0.0 + product27, (value45 * ratio2 + 0.5) * ratio + sum52.x - g_uvOffset.x,
        (value46 * ratio2 + 0.5) * ratio + sum52.y - g_uvOffset.y);
    output.texcoord9 = float4(product8, product9);
    output.texcoord10 = float4(value3, particleCurvesX);
    output.texcoord11 = float4(value33, value34);
    output.texcoord12 = float3(sum, asfloat(value47.x * 0x1000000u + value48.x + value48.y + value47.w),
        asfloat(value11));

    float sum55, sum70, sum71, sum54, sum53, sum69;
    float4 transformed, transformed1;

    if (VertexColorMode == 0 || VertexColorMode == 2 || VertexColorMode == 3)
    {
        sum53 = product28 + value3.x;
        sum54 = product29 + value3.y;
        sum55 = product30 + value3.z;
        transformed1 = mul(float4(float3(sum53, sum54, sum55), 1.0), g_jitteredViewProjMat);
    }
    else
    {
        float3 sum64 = normalize(float3(product28, product29, product30))
            * length(float3(product28, product29, product30)) + value3;
        float product34 = g_windParams.p1.x * 0.05;
        float sum65 = dot(value3, float3(1.0, 1.0, 1.0)) + input.color0.y;
        float dotProduct3 = dot(sum64, sum65.xxx);
        float2 sum66 = frac((frac((dotProduct3 + g_particleTime) * float2(1.975, 0.793)) * 2.0 - 1.0) * product34
            + 0.5) * 2.0 - 1.0;
        float2 sum67 = frac((frac((sum65 + g_particleTime) * float2(0.375, 0.193)) * 2.0 - 1.0) * product34 + 0.5)
            * 2.0 - 1.0;
        float2 product35 = (3.0 - abs(sum66) * 2.0) * (abs(sum66) * abs(sum66));

        if (VertexColorMode == 1)
        {
            product35 = product35.yx;
        }

        float2 product36 = (3.0 - abs(sum67) * 2.0) * (abs(sum67) * abs(sum67));
        float sum68 = product35.x + product35.y;
        float product37 = input.color0.x * g_vertexAnimationParams.y;
        float product38 = saturate(1.0 - input.color0.z) * (product36.y + product36.x);

        sum70 = product38 * g_vertexAnimationParams.x + (sum68 * (sum62 * product37) + sum64.y);

        float2 product39 = product38 * g_windParams.p0.xy * g_vertexAnimationParams.x;

        sum69 = product39.x + (sum68 * (sum61 * product37) + sum64.x);
        sum71 = product39.y + (sum68 * (sum63 * product37) + sum64.z);
        transformed = mul(float4(float3(sum69, sum70, sum71), 1.0), g_jitteredViewProjMat);
        output.sv_position0 = transformed;
    }

    if (VertexColorMode == 0 || VertexColorMode == 2 || VertexColorMode == 3)
    {
        output.sv_position0 = transformed1;
        output.texcoord4 = float4(sum53, sum54, sum55, transformed1.w);
    }
    else
    {
        output.texcoord4 = float4(sum69, sum70, sum71, transformed.w);
    }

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
        uint value8 = particlesStaticSample2 * 0x2c9277b5u + 0xac564b05u;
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

    float3 product2 = input.position0.xyz * particlesStaticX;
    float sum5 = float(input.normal0 & 255u) * 0.007874016 - 1.0;
    float2 sum6 = float2(input.normal0 >> uint2(8u, 16u) & 255u) * 0.007874016 - 1.0;
    float2 product3 = sum6 * value32.zx;
    float2 product4 = value32.xy * sum6;
    float2 product5 = value33 * sum6;
    float sum7 = product5.x + (value32.z * sum5 - product3.y);
    float sum8 = product5.y + (product4.x - sum5 * value32.y);
    float sum9 = value33 * sum5 + (product4.y - product3.x);
    float sum10 = (value32.y * sum8 - sum7 * value32.z) * 2.0 + sum5;
    float sum11 = (value32.z * sum9 - sum8 * value32.x) * 2.0 + sum6.x;
    float sum12 = (value32.x * sum7 - sum9 * value32.y) * 2.0 + sum6.y;
    float sum21 = float(input.tangent0 & 255u) * 0.007874016 - 1.0;
    float2 sum22 = float2(input.tangent0 >> uint2(8u, 16u) & 255u) * 0.007874016 - 1.0;
    float2 product12 = sum22 * value32.zx;
    float2 product13 = value32.xy * sum22;
    float2 product14 = value33 * sum22;
    float sum23 = product14.x + (value32.z * sum21 - product12.y);
    float sum24 = product14.y + (product13.x - sum21 * value32.y);
    float sum25 = value33 * sum21 + (product13.y - product12.x);
    float product15 = sum23 * value32.z;
    float product16 = sum24 * value32.x;
    float sum26 = float(input.binormal0 & 255u) * 0.007874016 - 1.0;
    float2 sum27 = float2(input.binormal0 >> uint2(8u, 16u) & 255u) * 0.007874016 - 1.0;
    float2 product17 = sum27 * value32.zx;
    float2 product18 = value32.xy * sum27;
    float sum28 = product18.x - sum26 * value32.y;
    float sum29 = value33 * sum26 + (product18.y - product17.x);
    float2 product19 = value33 * sum27;
    float sum30 = product19.x + (value32.z * sum26 - product17.y);
    bool condition = 0.0 != g_fogParams.m_colorEdgeFog.w;
    bool condition1 = 0.0 != g_localFogForwardEnable.x;

    output.texcoord0 = input.texcoord0;
    output.texcoord1 = float3(sum10, sum11, sum12);
    output.texcoord2 = float3((value32.y * sum24 - product15) * 2.0 + sum21, (value32.z * sum25 - product16) * 2.0
        + sum22.x, (value32.x * sum23 - sum25 * value32.y) * 2.0 + sum22.y);
    output.texcoord3 = float3(sum, (value32.z * sum29 - value32.x * (product19.y + sum28)) * 2.0 + sum27.x,
        (value32.x * sum30 - value32.y * sum29) * 2.0 + sum27.y);

    float sum20, sum19, sum18;
    float3 sum4;

    if (VertexColorMode == 0 || VertexColorMode == 2 || VertexColorMode == 3)
    {
        sum4 = product2 + value3;
    }
    else
    {
        float3 sum13 = normalize(product2) * length(product2) + value3;
        float product6 = g_windParams.p1.x * 0.05;
        float sum14 = dot(value3, float3(1.0, 1.0, 1.0)) + input.color0.y;
        float dotProduct = dot(sum13, sum14.xxx);
        float2 sum15 = frac((frac((dotProduct + g_particleTime) * float2(1.975, 0.793)) * 2.0 - 1.0) * product6 + 0.5)
            * 2.0 - 1.0;
        float2 sum16 = frac((frac((sum14 + g_particleTime) * float2(0.375, 0.193)) * 2.0 - 1.0) * product6 + 0.5) * 2.0
            - 1.0;
        float2 product7 = (3.0 - abs(sum15) * 2.0) * (abs(sum15) * abs(sum15));

        if (VertexColorMode == 1)
        {
            product7 = product7.yx;
        }

        float2 product8 = (3.0 - abs(sum16) * 2.0) * (abs(sum16) * abs(sum16));
        float sum17 = product7.x + product7.y;
        float product9 = input.color0.x * g_vertexAnimationParams.y;
        float product10 = saturate(1.0 - input.color0.z) * (product8.y + product8.x);

        sum19 = product10 * g_vertexAnimationParams.x + (sum17 * (sum11 * product9) + sum13.y);

        float2 product11 = product10 * g_windParams.p0.xy * g_vertexAnimationParams.x;

        sum18 = product11.x + (sum17 * (sum10 * product9) + sum13.x);
        sum20 = product11.y + (sum17 * (sum12 * product9) + sum13.z);
    }

    if (VertexColorMode == 0 || VertexColorMode == 2 || VertexColorMode == 3)
    {
        sum18 = sum4.x;
        sum19 = sum4.y;
        sum20 = sum4.z;
    }

    float2 value34 = max(saturate((sum20 - g_fogParams.m_innerBB.yw) * g_fogParams.m_outerBB.yw),
        saturate((sum18 - g_fogParams.m_innerBB.xz) * g_fogParams.m_outerBB.xz));
    float value35 = max(value34.y, value34.x);
    float sum31 = sum18 - g_cameraPos.x;
    float sum32 = sum19 - g_cameraPos.y;
    float sum33 = sum20 - g_cameraPos.z;
    float dotProduct1 = dot(float3(sum31, sum32, sum33), float3(sum31, sum32, sum33));
    float value36 = rsqrt(dotProduct1);
    float product20 = (0.001 < abs(sum32) ? sum32 : 0.001) * g_fogParams.m_densityHeightFalloffDistance.y;
    float sum34 = 1.0 - exp2(-product20);
    float value37 = min(exp2(-(max(dotProduct1 * value36 - g_fogParams.m_densityHeightFalloffDistance.z, 0.0)
        * (sum34 * g_fogParamsView.x / product20))), 1.0);

    if (VertexColorMode == 0 || VertexColorMode == 2 || VertexColorMode == 3)
    {
        output.sv_position0 = mul(float4(sum4, 1.0), g_jitteredViewProjMat);
    }
    else
    {
        output.sv_position0 = mul(float4(float3(sum18, sum19, sum20), 1.0), g_jitteredViewProjMat);
        output.texcoord4 = float3(sum18, sum19, sum20);
    }

    if (VertexColorMode == 0 || VertexColorMode == 2 || VertexColorMode == 3)
    {
        output.texcoord4 = sum4;
    }

    float blended = lerp(1.0 - value37, 1.0, condition
        ? saturate((g_fogParams.m_scatterStartEnabled.z - sum19 * 0.001) * g_fogParams.m_scatterStartEnabled.w)
        * value35 : 0.0);
    float3 product21 = blended * g_fogParams.m_colorEdgeFog.xyz * g_fogParams.m_scatterStartEnabled.y;
    float sum35 = 1.0 - blended * g_fogParams.m_scatterStartEnabled.y;

    output.texcoord5 = float4(condition1 ? product21 * g_localFogForwardParams.w + g_localFogForwardParams.xyz
        : product21, condition1 ? sum35 * g_localFogForwardParams.w : sum35);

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
    uint value = g_lastAliveList[input.sv_instanceid0] * g_particleStride;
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
    uint value7 = particlesStaticSample2 * 0x2c9277b5u + 0xac564b05u;
    uint value8 = (value7 ^ value7 >> (value7 >> 28u) + 4u) * 0x108ef2d9u;
    uint value9 = ((value8 ^ value8 >> 22u) + value4.y) * 0x2c9277b5u + 0xac564b05u;
    uint value10 = (value9 ^ value9 >> (value9 >> 28u) + 4u) * 0x108ef2d9u;
    uint value11 = value10 ^ value10 >> 22u;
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

    float value34;
    float3 value33;

    if (g_fieldOffsets[0].w != 0u)
    {
        uint2 particlesStaticSample3 = g_particlesStatic.Load2(value + g_fieldOffsets[0].w);
        uint2 value12 = particlesStaticSample3.x >> uint2(17u, 6u) & 32752u;
        float product = asfloat(particlesStaticSample3.y) * 3.1415927;
        float value13 = sin(product);

        value34 = cos(product);
        value33 = float3(value13 * (f16tof32(value12) * 2.0 - 1.0), value13
            * (f16tof32(((particlesStaticSample3.x & 1023u) << 5) | 0u) * 2.0 - 1.0));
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

        value33 = sin(product1) * (dot(value26, value26) == 0.0 ? 0.0 : normalize(value26));
        value34 = cos(product1);
    }
    else
    {
        value33 = 0.0;
        value34 = 1.0;
    }

    float particleCurvesX;

    if (g_useDitherOverLifetime)
    {
        particleCurvesX = g_particleCurves.SampleLevel(SS_FILTER_LINEAR_ADDRESS_CLAMP_shared,
            float3(sum * 0.984375 + 0.0078125, 0.5, g_ditheringOverLifetime), 0.0).x;
    }
    else
    {
        particleCurvesX = 1.0;
    }

    float ratio = 1.0 / float(g_framesXY);
    float value35 = float(g_framesXY - 1);
    float ratio1 = 1.0 / value35;
    float ratio2 = 1.0 / g_UVscale;
    float3 direction = normalize(-g_sunLight.m_dir);
    float3 sum4 = value34 * direction + (value33.yzx * direction.zxy - direction.yzx * value33.zxy);
    float3 sum5 = (value33 * sum4.yzx - value33.yzx * sum4) * 2.0 + direction.zxy;
    float2 product2 = direction.xy * 0.0;
    float2 product3 = direction.yz * 0.0;
    float sum6 = product3.x - direction.z;
    float sum7 = direction.x - product2.y;
    float product4 = rsqrt(dot(float2(sum6, sum7), float2(sum6, sum7))) * (product3.y - product2.x);
    float2 direction1 = normalize(float2(sum6, sum7));
    float2 product5 = direction.yz * direction1.yx;
    float2 product6 = direction1 * direction.yx;
    float sum9 = product4 * input.position0.x + (product6.y - product5.y) * input.position0.y;
    float2 product7 = direction1 * input.position0.x;
    float sum8 = product7.x + (product4 * direction.z - product5.x) * input.position0.y;
    float sum10 = product7.y + (product6.x - direction.x * product4) * input.position0.y;
    float sum11 = sum8 + g_sunLight.m_dir.x;
    float sum12 = sum9 + g_sunLight.m_dir.y;
    float sum13 = sum10 + g_sunLight.m_dir.z;
    float sum14 = value34 * sum12 + (value33.z * sum11 - value33.x * sum13);
    float sum15 = value34 * sum13 + (value33.x * sum12 - value33.y * sum11);
    float sum16 = value34 * sum11 + (value33.y * sum13 - value33.z * sum12);
    float sum17 = (value33.y * sum15 - value33.z * sum14) * 2.0 + sum11;
    float sum18 = (value33.z * sum16 - value33.x * sum15) * 2.0 + sum12;
    float sum19 = (value33.x * sum14 - value33.y * sum16) * 2.0 + sum13;
    float3 ratio3 = sum5 / dot(float3(1.0, 1.0, 1.0), abs(sum5.yxz));
    bool condition = 0.0 >= ratio3.z;
    float2 product8 = value35
        * ((condition ? (ratio3.xy >= 0.0 ? 1.0 : -1.0) * (1.0 - abs(ratio3.yx)) : ratio3.xy) * 0.5 + 0.5);
    float2 value36 = floor(product8);
    float2 product9 = ratio * value36;
    float2 sum20 = ratio1 * value36 * 2.0 - 1.0;
    float sum21 = 1.0 - dot(float2(1.0, 1.0), abs(sum20));
    float3 direction2 = normalize(float3(sum21, 0.0 >= sum21 ? (sum20 >= 0.0 ? 1.0 : -1.0) * (1.0 - abs(sum20.yx))
        : sum20));
    float2 product10 = value33.xy * -g_sunLight.m_dir.zx;
    float2 product11 = value33.xy * -g_sunLight.m_dir.yz;
    float3 product12 = value34 * -g_sunLight.m_dir;
    float sum22 = product12.y + (value33.z * -g_sunLight.m_dir.x - product10.x);
    float sum23 = product12.z + (product11.x - product10.y);
    float sum24 = product12.x + (product11.y - value33.z * -g_sunLight.m_dir.y);
    float sum25 = (value33.y * sum23 - value33.z * sum22) * 2.0 - g_sunLight.m_dir.x;
    float sum26 = (value33.z * sum24 - value33.x * sum23) * 2.0 - g_sunLight.m_dir.y;
    float sum27 = (value33.x * sum22 - value33.y * sum24) * 2.0 - g_sunLight.m_dir.z;
    float dotProduct = dot(float3(sum18, sum19, sum17), direction2);
    float ratio4 = dot(float3(-sum26, -sum27, -sum25), direction2) / dotProduct;
    float sum28 = sum17 * ratio4 + sum25;
    float sum29 = sum19 * ratio4 + sum27;
    float2 product13 = direction2.xy * 0.0;
    float2 product14 = direction2.xz * 0.0;
    float sum30 = product14.x - direction2.z + 0.0;
    float sum31 = direction2.y - product13.x - 0.001;
    float2 direction3 = normalize(float2(sum30, sum31));
    float product15 = rsqrt(dot(float2(sum30, sum31), float2(sum30, sum31))) * (product14.y - product13.y + 0.0);
    float2 product16 = direction2.xy * direction3;
    float sum32 = product15 * direction2.y - product16.x;
    float2 product17 = direction3 * direction2.zx;
    float sum33 = product17.x - product16.y;
    float sum34 = product17.y - direction2.z * product15;
    bool condition1 = 0.0 < ratio4;
    float value37 = condition1 ? dot(float2(sum29, sum28), direction3) : 0.0;
    float value38 = condition1 ? dot(float3(sum28, sum18 * ratio4 + sum26, sum29), float3(sum32, sum33, sum34)) : 0.0;
    float2 product18 = ratio
        * normalize(float3(dot(direction3.yx, float2(sum17, sum19)),
        dot(float3(sum32, sum33, sum34), float3(sum17, sum18, sum19)), dotProduct)).xy * g_parallax;
    float2 value39 = frac(product8);
    float2 sum35 = ceil(value39.y - value39.x) * float2(1.0, -1.0) + float2(0.0, 1.0);
    float2 sum36 = ratio1 * (value36 + sum35.yx) * 2.0 - 1.0;
    float sum37 = 1.0 - dot(float2(1.0, 1.0), abs(sum36));
    float3 direction4 = normalize(float3(sum37, 0.0 >= sum37 ? (sum36 >= 0.0 ? 1.0 : -1.0) * (1.0 - abs(sum36.yx))
        : sum36));
    float dotProduct1 = dot(float3(sum18, sum19, sum17), direction4);
    float ratio5 = dot(float3(-sum26, -sum27, -sum25), direction4) / dotProduct1;
    float sum38 = sum17 * ratio5 + sum25;
    float sum39 = sum19 * ratio5 + sum27;
    float2 product19 = direction4.xy * 0.0;
    float2 product20 = direction4.xz * 0.0;
    float sum40 = product20.x - direction4.z + 0.0;
    float sum41 = direction4.y - product19.x - 0.001;
    float2 direction5 = normalize(float2(sum40, sum41));
    float product21 = rsqrt(dot(float2(sum40, sum41), float2(sum40, sum41))) * (product20.y - product19.y + 0.0);
    float2 product22 = direction4.xy * direction5;
    float sum42 = product21 * direction4.y - product22.x;
    float2 product23 = direction5 * direction4.zx;
    float sum43 = product23.x - product22.y;
    float sum44 = product23.y - direction4.z * product21;
    bool condition2 = 0.0 < ratio5;
    float value40 = condition2 ? dot(float2(sum39, sum38), direction5) : 0.0;
    float value41 = condition2 ? dot(float3(sum38, sum18 * ratio5 + sum26, sum39), float3(sum42, sum43, sum44)) : 0.0;
    float2 product24 = ratio
        * normalize(float3(dot(direction5.yx, float2(sum17, sum19)),
        dot(float3(sum42, sum43, sum44), float3(sum17, sum18, sum19)), dotProduct1)).xy * g_parallax;
    float2 sum45 = sum35 * ratio + product9.yx;
    float2 sum46 = ratio1 * (value36 + 1.0) * 2.0 - 1.0;
    float sum47 = 1.0 - dot(float2(1.0, 1.0), abs(sum46));
    float3 direction6 = normalize(float3(sum47, 0.0 >= sum47 ? (sum46 >= 0.0 ? 1.0 : -1.0) * (1.0 - abs(sum46.yx))
        : sum46));
    float dotProduct2 = dot(float3(sum18, sum19, sum17), direction6);
    float ratio6 = dot(float3(-sum26, -sum27, -sum25), direction6) / dotProduct2;
    float sum48 = sum17 * ratio6 + sum25;
    float sum49 = sum19 * ratio6 + sum27;
    float2 product25 = direction6.xy * 0.0;
    float2 product26 = direction6.xz * 0.0;
    float sum50 = product26.x - direction6.z + 0.0;
    float sum51 = direction6.y - product25.x - 0.001;
    float2 direction7 = normalize(float2(sum50, sum51));
    float product27 = rsqrt(dot(float2(sum50, sum51), float2(sum50, sum51))) * (product26.y - product25.y + 0.0);
    float2 product28 = direction6.xy * direction7;
    float sum52 = product27 * direction6.y - product28.x;
    float2 product29 = direction7 * direction6.zx;
    float sum53 = product29.x - product28.y;
    float sum54 = product29.y - direction6.z * product27;
    bool condition3 = 0.0 < ratio6;
    float value42 = condition3 ? dot(float2(sum49, sum48), direction7) : 0.0;
    float value43 = condition3 ? dot(float3(sum48, sum18 * ratio6 + sum26, sum49), float3(sum52, sum53, sum54)) : 0.0;
    float2 product30 = ratio
        * normalize(float3(dot(direction7.yx, float2(sum17, sum19)),
        dot(float3(sum52, sum53, sum54), float3(sum17, sum18, sum19)), dotProduct2)).xy * g_parallax;
    float2 sum55 = value36 * ratio + ratio;
    float product31 = sum8 * particlesStaticX;
    float product32 = sum9 * particlesStaticX;
    float product33 = sum10 * particlesStaticX;

    output.texcoord2 = float4(product18 + -0.0, (value37 * ratio2 + 0.5) * ratio + product9.y - g_uvOffset.x,
        (value38 * ratio2 + 0.5) * ratio + product9.x - g_uvOffset.y);
    output.texcoord3 = float4(-0.0 + product24, (value40 * ratio2 + 0.5) * ratio + sum45.x - g_uvOffset.x,
        (value41 * ratio2 + 0.5) * ratio + sum45.y - g_uvOffset.y);
    output.texcoord4 = float4(-0.0 + product30, (value42 * ratio2 + 0.5) * ratio + sum55.y - g_uvOffset.x,
        (value43 * ratio2 + 0.5) * ratio + sum55.x - g_uvOffset.y);
    output.texcoord5 = float4(product8.yx, product9.yx);
    output.texcoord6 = float4(value3, particleCurvesX);
    output.texcoord7 = float2(sum, asfloat(value11));

    float sum71, sum69, sum70, sum57, sum56, sum68;
    float4 transformed, transformed1;

    if (VertexColorMode == 0 || VertexColorMode == 2 || VertexColorMode == 3)
    {
        sum56 = product31 + value3.x;
        sum57 = product32 + value3.y;
        sum71 = product33 + value3.z;
        transformed1 = mul(float4(float3(sum56, sum57, sum71), 1.0), g_jitteredViewProjMat);
    }
    else
    {
        float sum58 = float(input.normal0 & 255u) * 0.007874016 - 1.0;
        float2 sum59 = float2(input.normal0 >> uint2(8u, 16u) & 255u) * 0.007874016 - 1.0;
        float2 product34 = sum59 * value33.zx;
        float2 product35 = value33.xy * sum59;
        float2 product36 = value34 * sum59;
        float sum60 = product36.x + (value33.z * sum58 - product34.y);
        float sum61 = product36.y + (product35.x - sum58 * value33.y);
        float sum62 = value34 * sum58 + (product35.y - product34.x);
        float3 sum63 = normalize(float3(product31, product32, product33))
            * length(float3(product31, product32, product33)) + value3;
        float product37 = g_windParams.p1.x * 0.05;
        float sum64 = dot(value3, float3(1.0, 1.0, 1.0)) + input.color0.y;
        float dotProduct3 = dot(sum63, sum64.xxx);
        float2 sum65 = frac((frac((dotProduct3 + g_particleTime) * float2(1.975, 0.793)) * 2.0 - 1.0) * product37
            + 0.5) * 2.0 - 1.0;
        float2 sum66 = frac((frac((sum64 + g_particleTime) * float2(0.375, 0.193)) * 2.0 - 1.0) * product37 + 0.5)
            * 2.0 - 1.0;
        float2 product38 = (3.0 - abs(sum65) * 2.0) * (abs(sum65) * abs(sum65));

        if (VertexColorMode == 1)
        {
            product38 = product38.yx;
        }

        float2 product39 = (3.0 - abs(sum66) * 2.0) * (abs(sum66) * abs(sum66));
        float sum67 = product38.x + product38.y;
        float product40 = input.color0.x * g_vertexAnimationParams.y;
        float product41 = saturate(1.0 - input.color0.z) * (product39.y + product39.x);

        sum69 = product41 * g_vertexAnimationParams.x
            + (sum67 * (((value33.z * sum62 - value33.x * sum61) * 2.0 + sum59.x) * product40) + sum63.y);

        float2 product42 = product41 * g_windParams.p0.xy * g_vertexAnimationParams.x;

        sum68 = product42.x + (sum67 * (((value33.y * sum61 - value33.z * sum60) * 2.0 + sum58) * product40) + sum63.x);
        sum70 = product42.y + (sum67 * (((value33.x * sum60 - value33.y * sum62) * 2.0 + sum59.y) * product40)
            + sum63.z);
        transformed = mul(float4(float3(sum68, sum69, sum70), 1.0), g_jitteredViewProjMat);
    }

    if (ShadowAlgo == 0)
    {
        float2 value44;

        if (VertexColorMode == 0 || VertexColorMode == 2 || VertexColorMode == 3)
        {
            value44 = transformed1.zw;
        }
        else
        {
            value44 = transformed.zw;
        }

        output.sv_position0.z = (g_shadowBias * particlesStaticX + g_shadowAlgoParams.x + 0.0001) * value44.y
            + value44.x;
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
        output.texcoord1.xyz = mul(float4(float3(sum56, sum57, sum71), 1.0), g_asmIndexTexMat).xyz;
    }
    else
    {
        output.texcoord1.xyz = mul(float4(float3(sum68, sum69, sum70), 1.0), g_asmIndexTexMat).xyz;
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

