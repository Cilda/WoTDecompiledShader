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

// --- loose global constants ($Globals) ---
float2 g_FSQuadTCAdjust;
float4 g_fadeParams < bool exposed = true; >;
bool dynamicObject < bool exposed = true; string name = "Dynamic Object"; string desc = "Whether this material should be treated as part of a dynamic object or not"; string groupName = "Material Settings.Params"; >;
bool applyOverlay < string name = "Apply overlay material"; string groupName = "Material Settings.Params"; >;
float4x4 g_world : World;
float4x4 g_prevWorld : PrevWorld;
float4x4 g_instancingStream[16] : InstancingStream;
float4 g_detailInfluences < bool exposed = true; string xName = "Detail Albedo Influence"; string yName = "Detail Normal Influence"; string zName = "Detail Gloss Influence"; string groupName = "Detail Settings"; > = float4(1.0, 1.0, 1.0, 1.0);
float4 g_detailRejectTiling < bool exposed = true; string xName = "Detail Gloss Reject"; string yName = "Detail Metal Reject"; string zName = "Detail Tiling U"; string wName = "Detail Tiling V"; string groupName = "Detail Settings"; > = float4(1.0, 1.0, 4.0, 4.0);
float g_edgeDrawerData < bool exposedRuntime = true; >;
float g_ditherCoeff < bool exposed = true; string Name = "Dithering coefficient"; string GroupName = "Dithering"; float4 range = {0, 100, 1, 1}; > = 100.0;
bool g_enableVisTunnel < bool exposed = false; string name = "Enable Visibility Tunnel"; string groupName = "Visibility Tunnel"; >;
int alphaReference < bool exposed = true; string name = "Reference Value"; string desc = "The alpha value cut-off value"; string groupName = "Material Settings.Alpha Test"; float4 range = {0, 255, 1, 0}; >;
bool g_useNormalPackDXT1 < bool exposed = true; string name = "Use Normal Map DXT1"; string groupName = "Material Settings.Params"; >;
bool g_enableAO < bool exposed = true; string name = "Use AO"; string desc = "Use baked AO: r - baked AO, g - gloss, b - metallic"; string groupName = "Material Settings.Params"; >;
bool g_applyScreenSpaceMorphing < bool exposed = true; string name = "Apply screen space morphing"; string desc = "Apply screen space morphing for lod transition"; string groupName = "Material Settings.Params"; > = true;
bool g_enableTransmission < bool exposed = true; string name = "Use Transmission"; string groupName = "Material Settings.Params"; >;
float4 g_vertexAnimationParams < bool exposed = true; string xName = "Vertex Animation Branch Amplitude"; string yName = "Vertex Animation Leaf Amplitude"; string groupName = "Material Settings.Vertex Animation"; > = float4(0.1, 0.05, 0.0, 0.0);
bool g_enableTerrainBlending < bool exposed = true; string name = "Terrain Blending"; >;
float4 g_tintColor < bool exposed = true; string name = "Tint Color"; string groupName = "Material Settings.Shading"; string control = "ColorPicker"; string alphaMode = "None"; > = float4(1.0, 1.0, 1.0, 1.0);
bool g_useTintColor < bool exposed = true; string name = "Tint Color Enable"; string groupName = "Material Settings.Shading"; >;

// --- selection variables ($Selection) ---
shared selection bool g_reverseDepthEnable : ReverseDepthEnabled = false : [true, false];
shared selection bool g_writeGBufferVelocity : WriteGBufferVelocity = false : [true, false];
shared selection bool g_canWriteToEmissive : CanWriteToEmissive = false : [true, false];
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
('Vertex animation forward and deferred', 4);"; > = 0 : [0, 1, 2, 3, 4];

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
Texture2D texRandom;
Texture2DArray g_textureAtlasBC1;
Texture2DArray g_textureAtlasBC3;
Texture2DArray g_textureAtlasBC7;
Texture2DArray g_textureAtlasRGBA8;
Texture2D g_detailTexture;
Texture2D g_detailMap < bool exposed = true; string name = "Detail Map"; string groupName = "Detail Settings"; >;
Texture2D diffuseMap < bool exposed = true; string name = "Albedo Map"; string desc = "The albedo map for the material"; string groupName = "Texture Maps"; string fileFilter = "*_AM.png;*_AM.tga;*_AM.dds;*_BAM.dds"; >;
Texture2D normalMap < bool exposed = true; string name = "Normal Map"; string desc = "The normal map for the material"; string groupName = "Texture Maps"; string autoValue = "{diffuseMap}_ANM;{diffuseMap}_NM"; string fileFilter = "*_ANM.png;*_ANM.tga;*_ANM.dds;*_BANM.dds;*_NM.tga"; >;
Texture2D metallicGlossMap < bool exposed = true; string name = "Metallic and Gloss Map"; string desc = "The metallic and gloss map for the material"; string groupName = "Texture Maps"; string fileFilter = "*_GMM.png;*_GMM.tga;*_GMM.dds;*_BGMM.dds"; string autoValue = "{diffuseMap}_GMM"; >;
Texture2D diffuseMap2 < bool exposed = true; string name = "Diffuse Map2"; string desc = "The diffuse map2 for the material (alpha for blend)"; string groupName = "Texture Maps"; string fileFilter = "*_AM2.png;*_AM2.tga;*_AM2.dds"; >;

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

sampler diffuseSampler2Sampler = sampler_state
{
    Texture = diffuseMap2;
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

sampler g_detailMapSampler = sampler_state
{
    Texture = g_detailMap;
    SamplerState = SamplerState {
        AddressU = WRAP;
        AddressV = WRAP;
        AddressW = WRAP;
        MinFilter = g_minMagFilter;
        MagFilter = LINEAR;
        MipFilter = g_mipFilter;
        MaxAnisotropy = g_maxAnisotropy;
        MipLODBias = 0.0;
    };
};

sampler g_visTunnelObjectsSampler = sampler_state
{
    Texture = g_visTunnelObjectsTex;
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

sampler smpRandomSampler = sampler_state
{
    Texture = texRandom;
    SamplerState = SamplerState {
        AddressU = WRAP;
        AddressV = WRAP;
        AddressW = WRAP;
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
    float2 texcoord6 : TEXCOORD6;
    float4 texcoord0 : TEXCOORD0;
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
};

struct PS_OUTPUT_1
{
    float sv_target0 : SV_Target0;
};

struct VS_OUTPUT_2
{
    float4 sv_position0 : SV_Position0;
    float4 texcoord0 : TEXCOORD0;
    float4 texcoord1 : TEXCOORD1;
    float2 texcoord6 : TEXCOORD6;
};

struct PS_OUTPUT_2
{
    float4 sv_target0 : SV_Target0;
};

struct VS_INPUT
{
    float4 position0 : POSITION0;
    uint normal0 : NORMAL0;
    uint binormal0 : BINORMAL0;
    uint tangent0 : TANGENT0;
    float2 texcoord0 : TEXCOORD0;
    float2 texcoord1 : TEXCOORD1;
    float4 color0 : COLOR0;
};

struct VS_INPUT_1
{
    float4 position0 : POSITION0;
    uint normal0 : NORMAL0;
    uint binormal0 : BINORMAL0;
    uint tangent0 : TANGENT0;
    float2 texcoord0 : TEXCOORD0;
    float2 texcoord1 : TEXCOORD1;
    float4 color0 : COLOR0;
    float texcoord4 : TEXCOORD4;
};

struct VS_INPUT_2
{
    float4 position0 : POSITION0;
    uint normal0 : NORMAL0;
    float2 texcoord0 : TEXCOORD0;
    float2 texcoord1 : TEXCOORD1;
    float4 color0 : COLOR0;
};

struct VS_INPUT_3
{
    float4 position0 : POSITION0;
    uint normal0 : NORMAL0;
    float2 texcoord0 : TEXCOORD0;
    float2 texcoord1 : TEXCOORD1;
    float4 color0 : COLOR0;
    float texcoord4 : TEXCOORD4;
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
    output.texcoord6 = input.texcoord0 * g_fadeParams.w;
    output.texcoord0 = float4(input.texcoord0, input.texcoord1);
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

static const float2 fxo_table1_0_0_0[4] = {
    float2(1.0, 0.0), float2(0.0, -1.0), float2(-1.0, 0.0), float2(0.0, 1.0)
};
static const float fxo_table1_0_0_1[4] = {
    0.0, 1.0, 0.0, -1.0
};
static const float2 fxo_table1_0_1_0[4] = {
    float2(1.0, 0.0), float2(0.0, -1.0), float2(-1.0, 0.0), float2(0.0, 1.0)
};
static const float fxo_table1_0_1_1[4] = {
    0.0, 1.0, 0.0, -1.0
};
static const float2 fxo_table1_0_2_0[4] = {
    float2(1.0, 0.0), float2(0.0, -1.0), float2(-1.0, 0.0), float2(0.0, 1.0)
};
static const float fxo_table1_0_2_1[4] = {
    0.0, 1.0, 0.0, -1.0
};
static const float2 fxo_table1_0_3_0[4] = {
    float2(1.0, 0.0), float2(0.0, -1.0), float2(-1.0, 0.0), float2(0.0, 1.0)
};
static const float fxo_table1_0_3_1[4] = {
    0.0, 1.0, 0.0, -1.0
};
static const float2 fxo_table1_0_4_0[4] = {
    float2(1.0, 0.0), float2(0.0, -1.0), float2(-1.0, 0.0), float2(0.0, 1.0)
};
static const float fxo_table1_0_4_1[4] = {
    0.0, 1.0, 0.0, -1.0
};
static const float2 fxo_table1_1_0_0[4] = {
    float2(1.0, 0.0), float2(0.0, -1.0), float2(-1.0, 0.0), float2(0.0, 1.0)
};
static const float fxo_table1_1_0_1[4] = {
    0.0, 1.0, 0.0, -1.0
};
static const float2 fxo_table1_1_1_0[4] = {
    float2(1.0, 0.0), float2(0.0, -1.0), float2(-1.0, 0.0), float2(0.0, 1.0)
};
static const float fxo_table1_1_1_1[4] = {
    0.0, 1.0, 0.0, -1.0
};
static const float2 fxo_table1_1_2_0[4] = {
    float2(1.0, 0.0), float2(0.0, -1.0), float2(-1.0, 0.0), float2(0.0, 1.0)
};
static const float fxo_table1_1_2_1[4] = {
    0.0, 1.0, 0.0, -1.0
};
static const float2 fxo_table1_1_3_0[4] = {
    float2(1.0, 0.0), float2(0.0, -1.0), float2(-1.0, 0.0), float2(0.0, 1.0)
};
static const float fxo_table1_1_3_1[4] = {
    0.0, 1.0, 0.0, -1.0
};
static const float2 fxo_table1_1_4_0[4] = {
    float2(1.0, 0.0), float2(0.0, -1.0), float2(-1.0, 0.0), float2(0.0, 1.0)
};
static const float fxo_table1_1_4_1[4] = {
    0.0, 1.0, 0.0, -1.0
};

PS_OUTPUT fxo_entry1(VS_OUTPUT input, bool input9 : SV_IsFrontFace, uniform bool AlphaTestEnable,
    uniform bool DitherTestEnable, uniform int VertexColorMode, uniform bool WriteGBufferVelocity)
{
    PS_OUTPUT output;
    if (WriteGBufferVelocity)
    {
        if (VertexColorMode == 0)
        {
            float4 normalMapSample = tex2D(normalSmlSampler, input.texcoord0.xy);
            float4 metallicGlossMapSample = tex2D(metallicGlossSmlSampler, input.texcoord0.xy);
            float4 diffuseMapSample = tex2D(albedoSmlSampler, input.texcoord0.xy);
            float3 product2 = diffuseMapSample.xyz * tex2D(diffuseSampler2Sampler, input.texcoord0.zw).xyz;
            float3 value22 = g_enableAO ? metallicGlossMapSample.xyz : float3(1.0, metallicGlossMapSample.xy);
            float sum2 = (g_useNormalPackDXT1 ? normalMapSample.x : normalMapSample.w) * 2.0 - 1.0;
            float sum3 = normalMapSample.y * 2.0 - 1.0;
            float value23 = sqrt(1.0 - min(dot(float2(sum2, sum3), float2(sum2, sum3)), 1.0));
            float4 detailMapSample = tex2D(g_detailMapSampler, input.texcoord0.xy * g_detailRejectTiling.zw);
            float2 product3 = (value22.yz + float2(-0.196, -0.231)) * g_detailRejectTiling.xy
                * float2(1.2437811, 1.3020834);
            float4 sum4 = (1.0 - saturate(product3.x + product3.y)) * g_detailInfluences.xyzy * (detailMapSample - 0.5)
                + 0.5;
            float3 product4 = sum4.x * (product2 * 2.0);
            float2 sum5 = sum4.yw * 2.0 - 1.0;
            float dotProduct2 = dot(sum5.yx, sum5.yx);
            float3 direction = normalize(float3(sum2 + sum5.y, sum3 + sum5.x, value23
                * sqrt(1.0 - min(dotProduct2, 1.0))));
            float value24 = input9 ? 1.0 : -1.0;
            float2 value25 = dynamicObject ? float2(5.0, 133.0) : float2(4.0, 132.0);
            float value26 = applyOverlay ? value25.y : value25.x;
            float value27 = g_enableTerrainBlending ? value26 + 64.0 : value26;
            output.sv_target0 = float4(value22.z, dot(value22.y.xx, sum4.z.xx), g_enableTransmission
                ? metallicGlossMapSample.z : 0.0,
                ((g_applyScreenSpaceMorphing ? 0.0 < input.texcoord5.w : false) ? value27 + 32.0 : value27)
                * 0.003921569);
            output.sv_target1 = float4(normalize(direction.z * (value24 * input.texcoord1)
                + (direction.x * input.texcoord2 + direction.y * input.texcoord3)) * 0.5 + 0.5, 1.0 - value22.x);
            output.sv_target2 = float4((1.0 - diffuseMapSample.w) * (g_useTintColor ? 1.0 : 0.0)
                * (g_tintColor.xyz - product4 * 2.0) + product4 * 2.0, 0.0);
            output.sv_target3 = float4(input.sv_position0.xy * g_TAAParams.zw - input.texcoord5.xy / input.texcoord5.z,
                0.0, 0.0);
            output.sv_target4 = 0.0;
            float value18;
            if (AlphaTestEnable || DitherTestEnable)
            {
                float2 product = input.sv_position0.xy * 8.0;
                float4 value = product.yyxx >= -product.yyxx ? float4(8.0, 0.125, 8.0, 0.125)
                    : float4(-8.0, -0.125, -8.0, -0.125);
                uint2 value1 = uint2(frac(value.yw * input.sv_position0.yx) * value.xz);
                uint value2 = value1.x + (value1.y << 3u);
                float value3 = value2 == 60u ? 0.95384616 : value2 == 61u ? 0.46153846 : value2 == 62u ? 0.83076924
                    : 0.33846155;
                bool condition = value2 == 59u;
                float value4 = value2 == 56u ? 0.9846154 : value2 == 57u ? 0.4923077 : value2 == 58u ? 0.86153847
                    : condition ? 0.36923078 : value3;
                bool condition1 = value2 == 55u;
                float value5 = value2 == 52u ? 0.21538462 : value2 == 53u ? 0.7076923 : value2 == 54u ? 0.092307694
                    : condition1 ? 0.5846154 : value4;
                bool condition2 = value2 == 51u;
                float value6 = value2 == 48u ? 0.24615385 : value2 == 49u ? 0.73846155 : value2 == 50u ? 0.12307692
                    : condition2 ? 0.61538464 : value5;
                bool condition3 = value2 == 47u;
                float value7 = value2 == 44u ? 0.7692308 : value2 == 45u ? 0.2769231 : value2 == 46u ? 0.8923077
                    : condition3 ? 0.4 : value6;
                bool condition4 = value2 == 43u;
                float value8 = value2 == 40u ? 0.8 : value2 == 41u ? 0.30769232 : value2 == 42u ? 0.9230769
                    : condition4 ? 0.43076923 : value7;
                bool condition5 = value2 == 39u;
                float value9 = value2 == 36u ? 0.03076923 : value2 == 37u ? 0.52307695 : value2 == 38u ? 0.15384616
                    : condition5 ? 0.64615387 : value8;
                bool condition6 = value2 == 35u;
                float value10 = value2 == 32u ? 0.06153846 : value2 == 33u ? 0.5538462 : value2 == 34u ? 0.18461539
                    : condition6 ? 0.6769231 : value9;
                bool condition7 = value2 == 31u;
                float value11 = value2 == 28u ? 0.9692308 : value2 == 29u ? 0.47692308 : value2 == 30u ? 0.84615386
                    : condition7 ? 0.35384616 : value10;
                bool condition8 = value2 == 27u;
                float value12 = value2 == 24u ? 0.93846154 : value2 == 25u ? 0.44615385 : value2 == 26u ? 0.8153846
                    : condition8 ? 0.32307693 : value11;
                bool condition9 = value2 == 23u;
                float value13 = value2 == 20u ? 0.23076923 : value2 == 21u ? 0.72307694 : value2 == 22u ? 0.10769231
                    : condition9 ? 0.6 : value12;
                bool condition10 = value2 == 19u;
                float value14 = value2 == 16u ? 0.2 : value2 == 17u ? 0.6923077 : value2 == 18u ? 0.07692308
                    : condition10 ? 0.5692308 : value13;
                bool condition11 = value2 == 15u;
                float value15 = value2 == 12u ? 0.7846154 : value2 == 13u ? 0.2923077 : value2 == 14u ? 0.9076923
                    : condition11 ? 0.41538462 : value14;
                bool condition12 = value2 == 11u;
                float value16 = value2 == 8u ? 0.75384617 : value2 == 9u ? 0.26153848 : value2 == 10u ? 0.8769231
                    : condition12 ? 0.3846154 : value15;
                bool condition13 = value2 == 7u;
                float value17 = value2 == 4u ? 0.046153847 : value2 == 5u ? 0.53846157 : value2 == 6u ? 0.16923077
                    : condition13 ? 0.6615385 : value16;
                bool condition14 = value2 == 3u;
                value18 = value2 == 0u ? 0.015384615 : value2 == 1u ? 0.50769234 : value2 == 2u ? 0.13846155
                    : condition14 ? 0.63076925 : value17;
                if (DitherTestEnable)
                {
                    if (g_ditherCoeff * 0.01 - value18 - 0.0001 < 0.0)
                    {
                        discard;
                    }
                }
            }
            if (g_visTunnelObjectsParams.enabled != 0 && g_enableVisTunnel)
            {
                float factor = saturate(length(input.texcoord4.xyz - g_lodCameraPos.xyz) * g_lodCameraPos.w
                    / g_visTunnelObjectsParams.workingDistance);
                float2 ratio = (input.sv_position0.xy * g_screen.zw / g_DRRParams.xy - 0.5)
                    / (pow(1.0 - factor, g_visTunnelObjectsParams.opacityPower)
                    * g_visTunnelObjectsParams.nearConeRadius + g_visTunnelObjectsParams.farConeRadius);
                float sum = min(g_screen.w * g_screen.x, g_visTunnelObjectsParams.maxAspectRatio) * ratio.x + 0.5;
                float sum1 = ratio.y + 0.5;
                float value19 = max(factor,
                    max(max(g_visTunnelObjectsParams.minimumFade, 0.1),
                    min(pow(tex2D(g_visTunnelObjectsSampler, float2(sum, sum1)).w,
                    g_visTunnelObjectsParams.screenSpaceFactor), 1.0)));
                float product1 = g_time.z * g_TAAParams2.y;
                uint value20 = uint(product1) & 3u;
                float2 tableValue = fxo_table1_0_0_0[value20];
                float dotProduct = dot(tableValue, input.sv_position0.xy);
                float dotProduct1 = dot(float2(fxo_table1_0_0_1[value20], tableValue.x), input.sv_position0.xy);
                if (value19 - frac(product1 * 0.41421357 + (dotProduct * 0.7548777 + dotProduct1 * 0.5698403))
                    - 0.0001 < 0.0)
                {
                    discard;
                }
            }
            if (AlphaTestEnable)
            {
                float value21 = g_useNormalPackDXT1 ? normalMapSample.z : normalMapSample.x;
                if (min(g_fadeParams.z + 1.0 - value18, value21) - float(alphaReference) * 0.003921569 - 1e-08 < 0.0)
                {
                    discard;
                }
            }
        }
        else if (VertexColorMode == 1)
        {
            float4 normalMapSample = tex2D(normalSmlSampler, input.texcoord0.xy);
            float4 metallicGlossMapSample = tex2D(metallicGlossSmlSampler, input.texcoord0.xy);
            float4 diffuseMapSample = tex2D(albedoSmlSampler, input.texcoord0.xy);
            float3 product2 = diffuseMapSample.xyz * tex2D(diffuseSampler2Sampler, input.texcoord0.zw).xyz;
            float3 value22 = g_enableAO ? metallicGlossMapSample.xyz : float3(1.0, metallicGlossMapSample.xy);
            float sum2 = (g_useNormalPackDXT1 ? normalMapSample.x : normalMapSample.w) * 2.0 - 1.0;
            float sum3 = normalMapSample.y * 2.0 - 1.0;
            float value23 = sqrt(1.0 - min(dot(float2(sum2, sum3), float2(sum2, sum3)), 1.0));
            float4 detailMapSample = tex2D(g_detailMapSampler, input.texcoord0.xy * g_detailRejectTiling.zw);
            float2 product3 = (value22.yz + float2(-0.196, -0.231)) * g_detailRejectTiling.xy
                * float2(1.2437811, 1.3020834);
            float4 sum4 = (1.0 - saturate(product3.x + product3.y)) * g_detailInfluences.xyzy * (detailMapSample - 0.5)
                + 0.5;
            float3 product4 = sum4.x * (product2 * 2.0);
            float2 sum5 = sum4.yw * 2.0 - 1.0;
            float dotProduct2 = dot(sum5.yx, sum5.yx);
            float3 direction = normalize(float3(sum2 + sum5.y, sum3 + sum5.x, value23
                * sqrt(1.0 - min(dotProduct2, 1.0))));
            float value24 = input9 ? 1.0 : -1.0;
            float2 value25 = dynamicObject ? float2(5.0, 133.0) : float2(4.0, 132.0);
            float value26 = applyOverlay ? value25.y : value25.x;
            float value27 = g_enableTerrainBlending ? value26 + 64.0 : value26;
            output.sv_target0 = float4(value22.z, dot(value22.y.xx, sum4.z.xx), g_enableTransmission
                ? metallicGlossMapSample.z : 0.0,
                ((g_applyScreenSpaceMorphing ? 0.0 < input.texcoord5.w : false) ? value27 + 32.0 : value27)
                * 0.003921569);
            output.sv_target1 = float4(normalize(direction.z * (value24 * input.texcoord1)
                + (direction.x * input.texcoord2 + direction.y * input.texcoord3)) * 0.5 + 0.5, 1.0 - value22.x);
            output.sv_target2 = float4((1.0 - diffuseMapSample.w) * (g_useTintColor ? 1.0 : 0.0)
                * (g_tintColor.xyz - product4 * 2.0) + product4 * 2.0, 0.0);
            output.sv_target3 = float4(input.sv_position0.xy * g_TAAParams.zw - input.texcoord5.xy / input.texcoord5.z,
                0.0, 0.0);
            output.sv_target4 = 0.0;
            float value18;
            if (AlphaTestEnable || DitherTestEnable)
            {
                float2 product = input.sv_position0.xy * 8.0;
                float4 value = product.yyxx >= -product.yyxx ? float4(8.0, 0.125, 8.0, 0.125)
                    : float4(-8.0, -0.125, -8.0, -0.125);
                uint2 value1 = uint2(frac(value.yw * input.sv_position0.yx) * value.xz);
                uint value2 = value1.x + (value1.y << 3u);
                float value3 = value2 == 60u ? 0.95384616 : value2 == 61u ? 0.46153846 : value2 == 62u ? 0.83076924
                    : 0.33846155;
                bool condition = value2 == 59u;
                float value4 = value2 == 56u ? 0.9846154 : value2 == 57u ? 0.4923077 : value2 == 58u ? 0.86153847
                    : condition ? 0.36923078 : value3;
                bool condition1 = value2 == 55u;
                float value5 = value2 == 52u ? 0.21538462 : value2 == 53u ? 0.7076923 : value2 == 54u ? 0.092307694
                    : condition1 ? 0.5846154 : value4;
                bool condition2 = value2 == 51u;
                float value6 = value2 == 48u ? 0.24615385 : value2 == 49u ? 0.73846155 : value2 == 50u ? 0.12307692
                    : condition2 ? 0.61538464 : value5;
                bool condition3 = value2 == 47u;
                float value7 = value2 == 44u ? 0.7692308 : value2 == 45u ? 0.2769231 : value2 == 46u ? 0.8923077
                    : condition3 ? 0.4 : value6;
                bool condition4 = value2 == 43u;
                float value8 = value2 == 40u ? 0.8 : value2 == 41u ? 0.30769232 : value2 == 42u ? 0.9230769
                    : condition4 ? 0.43076923 : value7;
                bool condition5 = value2 == 39u;
                float value9 = value2 == 36u ? 0.03076923 : value2 == 37u ? 0.52307695 : value2 == 38u ? 0.15384616
                    : condition5 ? 0.64615387 : value8;
                bool condition6 = value2 == 35u;
                float value10 = value2 == 32u ? 0.06153846 : value2 == 33u ? 0.5538462 : value2 == 34u ? 0.18461539
                    : condition6 ? 0.6769231 : value9;
                bool condition7 = value2 == 31u;
                float value11 = value2 == 28u ? 0.9692308 : value2 == 29u ? 0.47692308 : value2 == 30u ? 0.84615386
                    : condition7 ? 0.35384616 : value10;
                bool condition8 = value2 == 27u;
                float value12 = value2 == 24u ? 0.93846154 : value2 == 25u ? 0.44615385 : value2 == 26u ? 0.8153846
                    : condition8 ? 0.32307693 : value11;
                bool condition9 = value2 == 23u;
                float value13 = value2 == 20u ? 0.23076923 : value2 == 21u ? 0.72307694 : value2 == 22u ? 0.10769231
                    : condition9 ? 0.6 : value12;
                bool condition10 = value2 == 19u;
                float value14 = value2 == 16u ? 0.2 : value2 == 17u ? 0.6923077 : value2 == 18u ? 0.07692308
                    : condition10 ? 0.5692308 : value13;
                bool condition11 = value2 == 15u;
                float value15 = value2 == 12u ? 0.7846154 : value2 == 13u ? 0.2923077 : value2 == 14u ? 0.9076923
                    : condition11 ? 0.41538462 : value14;
                bool condition12 = value2 == 11u;
                float value16 = value2 == 8u ? 0.75384617 : value2 == 9u ? 0.26153848 : value2 == 10u ? 0.8769231
                    : condition12 ? 0.3846154 : value15;
                bool condition13 = value2 == 7u;
                float value17 = value2 == 4u ? 0.046153847 : value2 == 5u ? 0.53846157 : value2 == 6u ? 0.16923077
                    : condition13 ? 0.6615385 : value16;
                bool condition14 = value2 == 3u;
                value18 = value2 == 0u ? 0.015384615 : value2 == 1u ? 0.50769234 : value2 == 2u ? 0.13846155
                    : condition14 ? 0.63076925 : value17;
                if (DitherTestEnable)
                {
                    if (g_ditherCoeff * 0.01 - value18 - 0.0001 < 0.0)
                    {
                        discard;
                    }
                }
            }
            if (g_visTunnelObjectsParams.enabled != 0 && g_enableVisTunnel)
            {
                float factor = saturate(length(input.texcoord4.xyz - g_lodCameraPos.xyz) * g_lodCameraPos.w
                    / g_visTunnelObjectsParams.workingDistance);
                float2 ratio = (input.sv_position0.xy * g_screen.zw / g_DRRParams.xy - 0.5)
                    / (pow(1.0 - factor, g_visTunnelObjectsParams.opacityPower)
                    * g_visTunnelObjectsParams.nearConeRadius + g_visTunnelObjectsParams.farConeRadius);
                float sum = min(g_screen.w * g_screen.x, g_visTunnelObjectsParams.maxAspectRatio) * ratio.x + 0.5;
                float sum1 = ratio.y + 0.5;
                float value19 = max(factor,
                    max(max(g_visTunnelObjectsParams.minimumFade, 0.1),
                    min(pow(tex2D(g_visTunnelObjectsSampler, float2(sum, sum1)).w,
                    g_visTunnelObjectsParams.screenSpaceFactor), 1.0)));
                float product1 = g_time.z * g_TAAParams2.y;
                uint value20 = uint(product1) & 3u;
                float2 tableValue = fxo_table1_0_1_0[value20];
                float dotProduct = dot(tableValue, input.sv_position0.xy);
                float dotProduct1 = dot(float2(fxo_table1_0_1_1[value20], tableValue.x), input.sv_position0.xy);
                if (value19 - frac(product1 * 0.41421357 + (dotProduct * 0.7548777 + dotProduct1 * 0.5698403))
                    - 0.0001 < 0.0)
                {
                    discard;
                }
            }
            if (AlphaTestEnable)
            {
                float value21 = g_useNormalPackDXT1 ? normalMapSample.z : normalMapSample.x;
                if (min(g_fadeParams.z + 1.0 - value18, value21) - float(alphaReference) * 0.003921569 - 1e-08 < 0.0)
                {
                    discard;
                }
            }
        }
        else if (VertexColorMode == 2)
        {
            float4 normalMapSample = tex2D(normalSmlSampler, input.texcoord0.xy);
            float4 metallicGlossMapSample = tex2D(metallicGlossSmlSampler, input.texcoord0.xy);
            float4 diffuseMapSample = tex2D(albedoSmlSampler, input.texcoord0.xy);
            float3 product2 = diffuseMapSample.xyz * tex2D(diffuseSampler2Sampler, input.texcoord0.zw).xyz;
            float3 value22 = g_enableAO ? metallicGlossMapSample.xyz : float3(1.0, metallicGlossMapSample.xy);
            float sum2 = (g_useNormalPackDXT1 ? normalMapSample.x : normalMapSample.w) * 2.0 - 1.0;
            float sum3 = normalMapSample.y * 2.0 - 1.0;
            float value23 = sqrt(1.0 - min(dot(float2(sum2, sum3), float2(sum2, sum3)), 1.0));
            float4 detailMapSample = tex2D(g_detailMapSampler, input.texcoord0.xy * g_detailRejectTiling.zw);
            float2 product3 = (value22.yz + float2(-0.196, -0.231)) * g_detailRejectTiling.xy
                * float2(1.2437811, 1.3020834);
            float4 sum4 = (1.0 - saturate(product3.x + product3.y)) * g_detailInfluences.xyzy * (detailMapSample - 0.5)
                + 0.5;
            float3 product4 = sum4.x * (product2 * 2.0);
            float2 sum5 = sum4.yw * 2.0 - 1.0;
            float dotProduct2 = dot(sum5.yx, sum5.yx);
            float3 direction = normalize(float3(sum2 + sum5.y, sum3 + sum5.x, value23
                * sqrt(1.0 - min(dotProduct2, 1.0))));
            float value24 = input9 ? 1.0 : -1.0;
            float2 value25 = dynamicObject ? float2(5.0, 133.0) : float2(4.0, 132.0);
            float value26 = applyOverlay ? value25.y : value25.x;
            float value27 = g_enableTerrainBlending ? value26 + 64.0 : value26;
            output.sv_target0 = float4(value22.z, dot(value22.y.xx, sum4.z.xx), g_enableTransmission
                ? metallicGlossMapSample.z : 0.0,
                ((g_applyScreenSpaceMorphing ? 0.0 < input.texcoord5.w : false) ? value27 + 32.0 : value27)
                * 0.003921569);
            output.sv_target1 = float4(normalize(direction.z * (value24 * input.texcoord1)
                + (direction.x * input.texcoord2 + direction.y * input.texcoord3)) * 0.5 + 0.5, 1.0 - value22.x);
            output.sv_target2 = float4((1.0 - diffuseMapSample.w) * (g_useTintColor ? 1.0 : 0.0)
                * (g_tintColor.xyz - product4 * 2.0) + product4 * 2.0, 0.0);
            output.sv_target3 = float4(input.sv_position0.xy * g_TAAParams.zw - input.texcoord5.xy / input.texcoord5.z,
                0.0, 0.0);
            output.sv_target4 = 0.0;
            float value18;
            if (AlphaTestEnable || DitherTestEnable)
            {
                float2 product = input.sv_position0.xy * 8.0;
                float4 value = product.yyxx >= -product.yyxx ? float4(8.0, 0.125, 8.0, 0.125)
                    : float4(-8.0, -0.125, -8.0, -0.125);
                uint2 value1 = uint2(frac(value.yw * input.sv_position0.yx) * value.xz);
                uint value2 = value1.x + (value1.y << 3u);
                float value3 = value2 == 60u ? 0.95384616 : value2 == 61u ? 0.46153846 : value2 == 62u ? 0.83076924
                    : 0.33846155;
                bool condition = value2 == 59u;
                float value4 = value2 == 56u ? 0.9846154 : value2 == 57u ? 0.4923077 : value2 == 58u ? 0.86153847
                    : condition ? 0.36923078 : value3;
                bool condition1 = value2 == 55u;
                float value5 = value2 == 52u ? 0.21538462 : value2 == 53u ? 0.7076923 : value2 == 54u ? 0.092307694
                    : condition1 ? 0.5846154 : value4;
                bool condition2 = value2 == 51u;
                float value6 = value2 == 48u ? 0.24615385 : value2 == 49u ? 0.73846155 : value2 == 50u ? 0.12307692
                    : condition2 ? 0.61538464 : value5;
                bool condition3 = value2 == 47u;
                float value7 = value2 == 44u ? 0.7692308 : value2 == 45u ? 0.2769231 : value2 == 46u ? 0.8923077
                    : condition3 ? 0.4 : value6;
                bool condition4 = value2 == 43u;
                float value8 = value2 == 40u ? 0.8 : value2 == 41u ? 0.30769232 : value2 == 42u ? 0.9230769
                    : condition4 ? 0.43076923 : value7;
                bool condition5 = value2 == 39u;
                float value9 = value2 == 36u ? 0.03076923 : value2 == 37u ? 0.52307695 : value2 == 38u ? 0.15384616
                    : condition5 ? 0.64615387 : value8;
                bool condition6 = value2 == 35u;
                float value10 = value2 == 32u ? 0.06153846 : value2 == 33u ? 0.5538462 : value2 == 34u ? 0.18461539
                    : condition6 ? 0.6769231 : value9;
                bool condition7 = value2 == 31u;
                float value11 = value2 == 28u ? 0.9692308 : value2 == 29u ? 0.47692308 : value2 == 30u ? 0.84615386
                    : condition7 ? 0.35384616 : value10;
                bool condition8 = value2 == 27u;
                float value12 = value2 == 24u ? 0.93846154 : value2 == 25u ? 0.44615385 : value2 == 26u ? 0.8153846
                    : condition8 ? 0.32307693 : value11;
                bool condition9 = value2 == 23u;
                float value13 = value2 == 20u ? 0.23076923 : value2 == 21u ? 0.72307694 : value2 == 22u ? 0.10769231
                    : condition9 ? 0.6 : value12;
                bool condition10 = value2 == 19u;
                float value14 = value2 == 16u ? 0.2 : value2 == 17u ? 0.6923077 : value2 == 18u ? 0.07692308
                    : condition10 ? 0.5692308 : value13;
                bool condition11 = value2 == 15u;
                float value15 = value2 == 12u ? 0.7846154 : value2 == 13u ? 0.2923077 : value2 == 14u ? 0.9076923
                    : condition11 ? 0.41538462 : value14;
                bool condition12 = value2 == 11u;
                float value16 = value2 == 8u ? 0.75384617 : value2 == 9u ? 0.26153848 : value2 == 10u ? 0.8769231
                    : condition12 ? 0.3846154 : value15;
                bool condition13 = value2 == 7u;
                float value17 = value2 == 4u ? 0.046153847 : value2 == 5u ? 0.53846157 : value2 == 6u ? 0.16923077
                    : condition13 ? 0.6615385 : value16;
                bool condition14 = value2 == 3u;
                value18 = value2 == 0u ? 0.015384615 : value2 == 1u ? 0.50769234 : value2 == 2u ? 0.13846155
                    : condition14 ? 0.63076925 : value17;
                if (DitherTestEnable)
                {
                    if (g_ditherCoeff * 0.01 - value18 - 0.0001 < 0.0)
                    {
                        discard;
                    }
                }
            }
            if (g_visTunnelObjectsParams.enabled != 0 && g_enableVisTunnel)
            {
                float factor = saturate(length(input.texcoord4.xyz - g_lodCameraPos.xyz) * g_lodCameraPos.w
                    / g_visTunnelObjectsParams.workingDistance);
                float2 ratio = (input.sv_position0.xy * g_screen.zw / g_DRRParams.xy - 0.5)
                    / (pow(1.0 - factor, g_visTunnelObjectsParams.opacityPower)
                    * g_visTunnelObjectsParams.nearConeRadius + g_visTunnelObjectsParams.farConeRadius);
                float sum = min(g_screen.w * g_screen.x, g_visTunnelObjectsParams.maxAspectRatio) * ratio.x + 0.5;
                float sum1 = ratio.y + 0.5;
                float value19 = max(factor,
                    max(max(g_visTunnelObjectsParams.minimumFade, 0.1),
                    min(pow(tex2D(g_visTunnelObjectsSampler, float2(sum, sum1)).w,
                    g_visTunnelObjectsParams.screenSpaceFactor), 1.0)));
                float product1 = g_time.z * g_TAAParams2.y;
                uint value20 = uint(product1) & 3u;
                float2 tableValue = fxo_table1_0_2_0[value20];
                float dotProduct = dot(tableValue, input.sv_position0.xy);
                float dotProduct1 = dot(float2(fxo_table1_0_2_1[value20], tableValue.x), input.sv_position0.xy);
                if (value19 - frac(product1 * 0.41421357 + (dotProduct * 0.7548777 + dotProduct1 * 0.5698403))
                    - 0.0001 < 0.0)
                {
                    discard;
                }
            }
            if (diffuseMapSample.w + input.texcoord7.x - 1.0 < 0.0)
            {
                discard;
            }
            if (AlphaTestEnable)
            {
                float value21 = g_useNormalPackDXT1 ? normalMapSample.z : normalMapSample.x;
                if (min(g_fadeParams.z + 1.0 - value18, value21) - float(alphaReference) * 0.003921569 - 1e-08 < 0.0)
                {
                    discard;
                }
            }
        }
        else if (VertexColorMode == 3)
        {
            float4 normalMapSample = tex2D(normalSmlSampler, input.texcoord0.xy);
            float4 metallicGlossMapSample = tex2D(metallicGlossSmlSampler, input.texcoord0.xy);
            float4 diffuseMapSample = tex2D(albedoSmlSampler, input.texcoord0.xy);
            float3 product2 = diffuseMapSample.xyz * tex2D(diffuseSampler2Sampler, input.texcoord0.zw).xyz;
            float3 value22 = g_enableAO ? metallicGlossMapSample.xyz : float3(1.0, metallicGlossMapSample.xy);
            float value23 = min(value22.x, input.texcoord7.w);
            float sum3 = (g_useNormalPackDXT1 ? normalMapSample.x : normalMapSample.w) * 2.0 - 1.0;
            float sum4 = normalMapSample.y * 2.0 - 1.0;
            float value24 = sqrt(1.0 - min(dot(float2(sum3, sum4), float2(sum3, sum4)), 1.0));
            float4 detailMapSample = tex2D(g_detailMapSampler, input.texcoord0.xy * g_detailRejectTiling.zw);
            float2 product4 = (value22.yz + float2(-0.196, -0.231)) * g_detailRejectTiling.xy
                * float2(1.2437811, 1.3020834);
            float4 sum5 = (1.0 - saturate(product4.x + product4.y)) * g_detailInfluences.xyzy * (detailMapSample - 0.5)
                + 0.5;
            float3 product5 = product2 * 2.0 * sum5.x;
            float2 sum6 = sum5.yw * 2.0 - 1.0;
            float dotProduct2 = dot(sum6.yx, sum6.yx);
            float3 direction = normalize(float3(sum3 + sum6.y, sum4 + sum6.x, value24
                * sqrt(1.0 - min(dotProduct2, 1.0))));
            float value25 = input9 ? 1.0 : -1.0;
            float2 value26 = dynamicObject ? float2(5.0, 133.0) : float2(4.0, 132.0);
            float value27 = applyOverlay ? value26.y : value26.x;
            float value28 = g_enableTerrainBlending ? value27 + 64.0 : value27;
            output.sv_target0 = float4(value22.z, dot(value22.y.xx, sum5.z.xx), g_enableTransmission
                ? metallicGlossMapSample.z : 0.0,
                ((g_applyScreenSpaceMorphing ? 0.0 < input.texcoord5.w : false) ? value28 + 32.0 : value28)
                * 0.003921569);
            output.sv_target1 = float4(normalize(direction.z * (value25 * input.texcoord1)
                + (direction.x * input.texcoord2 + direction.y * input.texcoord3)) * 0.5 + 0.5, 1.0 - value23);
            output.sv_target2 = float4((1.0 - diffuseMapSample.w) * (g_useTintColor ? 1.0 : 0.0)
                * (g_tintColor.xyz - product5 * 2.0) + product5 * 2.0, 0.0);
            output.sv_target3 = float4(input.sv_position0.xy * g_TAAParams.zw - input.texcoord5.xy / input.texcoord5.z,
                0.0, 0.0);
            output.sv_target4 = 0.0;
            float value18;
            if (AlphaTestEnable || DitherTestEnable)
            {
                float2 product = input.sv_position0.xy * 8.0;
                float4 value = product.yyxx >= -product.yyxx ? float4(8.0, 0.125, 8.0, 0.125)
                    : float4(-8.0, -0.125, -8.0, -0.125);
                uint2 value1 = uint2(frac(value.yw * input.sv_position0.yx) * value.xz);
                uint value2 = value1.x + (value1.y << 3u);
                float value3 = value2 == 60u ? 0.95384616 : value2 == 61u ? 0.46153846 : value2 == 62u ? 0.83076924
                    : 0.33846155;
                bool condition = value2 == 59u;
                float value4 = value2 == 56u ? 0.9846154 : value2 == 57u ? 0.4923077 : value2 == 58u ? 0.86153847
                    : condition ? 0.36923078 : value3;
                bool condition1 = value2 == 55u;
                float value5 = value2 == 52u ? 0.21538462 : value2 == 53u ? 0.7076923 : value2 == 54u ? 0.092307694
                    : condition1 ? 0.5846154 : value4;
                bool condition2 = value2 == 51u;
                float value6 = value2 == 48u ? 0.24615385 : value2 == 49u ? 0.73846155 : value2 == 50u ? 0.12307692
                    : condition2 ? 0.61538464 : value5;
                bool condition3 = value2 == 47u;
                float value7 = value2 == 44u ? 0.7692308 : value2 == 45u ? 0.2769231 : value2 == 46u ? 0.8923077
                    : condition3 ? 0.4 : value6;
                bool condition4 = value2 == 43u;
                float value8 = value2 == 40u ? 0.8 : value2 == 41u ? 0.30769232 : value2 == 42u ? 0.9230769
                    : condition4 ? 0.43076923 : value7;
                bool condition5 = value2 == 39u;
                float value9 = value2 == 36u ? 0.03076923 : value2 == 37u ? 0.52307695 : value2 == 38u ? 0.15384616
                    : condition5 ? 0.64615387 : value8;
                bool condition6 = value2 == 35u;
                float value10 = value2 == 32u ? 0.06153846 : value2 == 33u ? 0.5538462 : value2 == 34u ? 0.18461539
                    : condition6 ? 0.6769231 : value9;
                bool condition7 = value2 == 31u;
                float value11 = value2 == 28u ? 0.9692308 : value2 == 29u ? 0.47692308 : value2 == 30u ? 0.84615386
                    : condition7 ? 0.35384616 : value10;
                bool condition8 = value2 == 27u;
                float value12 = value2 == 24u ? 0.93846154 : value2 == 25u ? 0.44615385 : value2 == 26u ? 0.8153846
                    : condition8 ? 0.32307693 : value11;
                bool condition9 = value2 == 23u;
                float value13 = value2 == 20u ? 0.23076923 : value2 == 21u ? 0.72307694 : value2 == 22u ? 0.10769231
                    : condition9 ? 0.6 : value12;
                bool condition10 = value2 == 19u;
                float value14 = value2 == 16u ? 0.2 : value2 == 17u ? 0.6923077 : value2 == 18u ? 0.07692308
                    : condition10 ? 0.5692308 : value13;
                bool condition11 = value2 == 15u;
                float value15 = value2 == 12u ? 0.7846154 : value2 == 13u ? 0.2923077 : value2 == 14u ? 0.9076923
                    : condition11 ? 0.41538462 : value14;
                bool condition12 = value2 == 11u;
                float value16 = value2 == 8u ? 0.75384617 : value2 == 9u ? 0.26153848 : value2 == 10u ? 0.8769231
                    : condition12 ? 0.3846154 : value15;
                bool condition13 = value2 == 7u;
                float value17 = value2 == 4u ? 0.046153847 : value2 == 5u ? 0.53846157 : value2 == 6u ? 0.16923077
                    : condition13 ? 0.6615385 : value16;
                bool condition14 = value2 == 3u;
                value18 = value2 == 0u ? 0.015384615 : value2 == 1u ? 0.50769234 : value2 == 2u ? 0.13846155
                    : condition14 ? 0.63076925 : value17;
                if (DitherTestEnable)
                {
                    if (g_ditherCoeff * 0.01 - value18 - 0.0001 < 0.0)
                    {
                        discard;
                    }
                }
            }
            if (g_visTunnelObjectsParams.enabled != 0 && g_enableVisTunnel)
            {
                float factor = saturate(length(input.texcoord4.xyz - g_lodCameraPos.xyz) * g_lodCameraPos.w
                    / g_visTunnelObjectsParams.workingDistance);
                float2 ratio = (input.sv_position0.xy * g_screen.zw / g_DRRParams.xy - 0.5)
                    / (pow(1.0 - factor, g_visTunnelObjectsParams.opacityPower)
                    * g_visTunnelObjectsParams.nearConeRadius + g_visTunnelObjectsParams.farConeRadius);
                float sum = min(g_screen.w * g_screen.x, g_visTunnelObjectsParams.maxAspectRatio) * ratio.x + 0.5;
                float sum1 = ratio.y + 0.5;
                float value19 = max(factor,
                    max(max(g_visTunnelObjectsParams.minimumFade, 0.1),
                    min(pow(tex2D(g_visTunnelObjectsSampler, float2(sum, sum1)).w,
                    g_visTunnelObjectsParams.screenSpaceFactor), 1.0)));
                float product1 = g_time.z * g_TAAParams2.y;
                uint value20 = uint(product1) & 3u;
                float2 tableValue = fxo_table1_0_3_0[value20];
                float dotProduct = dot(tableValue, input.sv_position0.xy);
                float dotProduct1 = dot(float2(fxo_table1_0_3_1[value20], tableValue.x), input.sv_position0.xy);
                if (value19 - frac(product1 * 0.41421357 + (dotProduct * 0.7548777 + dotProduct1 * 0.5698403))
                    - 0.0001 < 0.0)
                {
                    discard;
                }
            }
            if (AlphaTestEnable)
            {
                float value21 = g_useNormalPackDXT1 ? normalMapSample.z : normalMapSample.x;
                float sum2 = g_fadeParams.z + 1.0 - value18;
                float product3 = -float(alphaReference) * 0.003921569;
                if (DitherTestEnable)
                {
                    if (product3 + min(sum2, value21) - 1e-08 < 0.0)
                    {
                        discard;
                    }
                }
                else if (product3 + min(value21, sum2) - 1e-08 < 0.0)
                {
                    discard;
                }
            }
        }
        else
        {
            float4 normalMapSample = tex2D(normalSmlSampler, input.texcoord0.xy);
            float4 metallicGlossMapSample = tex2D(metallicGlossSmlSampler, input.texcoord0.xy);
            float4 diffuseMapSample = tex2D(albedoSmlSampler, input.texcoord0.xy);
            float3 product2 = diffuseMapSample.xyz * tex2D(diffuseSampler2Sampler, input.texcoord0.zw).xyz;
            float3 value22 = g_enableAO ? metallicGlossMapSample.xyz : float3(1.0, metallicGlossMapSample.xy);
            float sum2 = (g_useNormalPackDXT1 ? normalMapSample.x : normalMapSample.w) * 2.0 - 1.0;
            float sum3 = normalMapSample.y * 2.0 - 1.0;
            float value23 = sqrt(1.0 - min(dot(float2(sum2, sum3), float2(sum2, sum3)), 1.0));
            float4 detailMapSample = tex2D(g_detailMapSampler, input.texcoord0.xy * g_detailRejectTiling.zw);
            float2 product3 = (value22.yz + float2(-0.196, -0.231)) * g_detailRejectTiling.xy
                * float2(1.2437811, 1.3020834);
            float4 sum4 = (1.0 - saturate(product3.x + product3.y)) * g_detailInfluences.xyzy * (detailMapSample - 0.5)
                + 0.5;
            float3 product4 = sum4.x * (product2 * 2.0);
            float2 sum5 = sum4.yw * 2.0 - 1.0;
            float dotProduct2 = dot(sum5.yx, sum5.yx);
            float3 direction = normalize(float3(sum2 + sum5.y, sum3 + sum5.x, value23
                * sqrt(1.0 - min(dotProduct2, 1.0))));
            float value24 = input9 ? 1.0 : -1.0;
            float2 value25 = dynamicObject ? float2(5.0, 133.0) : float2(4.0, 132.0);
            float value26 = applyOverlay ? value25.y : value25.x;
            float value27 = g_enableTerrainBlending ? value26 + 64.0 : value26;
            output.sv_target0 = float4(value22.z, dot(value22.y.xx, sum4.z.xx), g_enableTransmission
                ? metallicGlossMapSample.z : 0.0,
                ((g_applyScreenSpaceMorphing ? 0.0 < input.texcoord5.w : false) ? value27 + 32.0 : value27)
                * 0.003921569);
            output.sv_target1 = float4(normalize(direction.z * (value24 * input.texcoord1)
                + (direction.x * input.texcoord2 + direction.y * input.texcoord3)) * 0.5 + 0.5, 1.0 - value22.x);
            output.sv_target2 = float4((1.0 - diffuseMapSample.w) * (g_useTintColor ? 1.0 : 0.0)
                * (g_tintColor.xyz - product4 * 2.0) + product4 * 2.0, 0.0);
            output.sv_target3 = float4(input.sv_position0.xy * g_TAAParams.zw - input.texcoord5.xy / input.texcoord5.z,
                0.0, 0.0);
            output.sv_target4 = 0.0;
            float value18;
            if (AlphaTestEnable || DitherTestEnable)
            {
                float2 product = input.sv_position0.xy * 8.0;
                float4 value = product.yyxx >= -product.yyxx ? float4(8.0, 0.125, 8.0, 0.125)
                    : float4(-8.0, -0.125, -8.0, -0.125);
                uint2 value1 = uint2(frac(value.yw * input.sv_position0.yx) * value.xz);
                uint value2 = value1.x + (value1.y << 3u);
                float value3 = value2 == 60u ? 0.95384616 : value2 == 61u ? 0.46153846 : value2 == 62u ? 0.83076924
                    : 0.33846155;
                bool condition = value2 == 59u;
                float value4 = value2 == 56u ? 0.9846154 : value2 == 57u ? 0.4923077 : value2 == 58u ? 0.86153847
                    : condition ? 0.36923078 : value3;
                bool condition1 = value2 == 55u;
                float value5 = value2 == 52u ? 0.21538462 : value2 == 53u ? 0.7076923 : value2 == 54u ? 0.092307694
                    : condition1 ? 0.5846154 : value4;
                bool condition2 = value2 == 51u;
                float value6 = value2 == 48u ? 0.24615385 : value2 == 49u ? 0.73846155 : value2 == 50u ? 0.12307692
                    : condition2 ? 0.61538464 : value5;
                bool condition3 = value2 == 47u;
                float value7 = value2 == 44u ? 0.7692308 : value2 == 45u ? 0.2769231 : value2 == 46u ? 0.8923077
                    : condition3 ? 0.4 : value6;
                bool condition4 = value2 == 43u;
                float value8 = value2 == 40u ? 0.8 : value2 == 41u ? 0.30769232 : value2 == 42u ? 0.9230769
                    : condition4 ? 0.43076923 : value7;
                bool condition5 = value2 == 39u;
                float value9 = value2 == 36u ? 0.03076923 : value2 == 37u ? 0.52307695 : value2 == 38u ? 0.15384616
                    : condition5 ? 0.64615387 : value8;
                bool condition6 = value2 == 35u;
                float value10 = value2 == 32u ? 0.06153846 : value2 == 33u ? 0.5538462 : value2 == 34u ? 0.18461539
                    : condition6 ? 0.6769231 : value9;
                bool condition7 = value2 == 31u;
                float value11 = value2 == 28u ? 0.9692308 : value2 == 29u ? 0.47692308 : value2 == 30u ? 0.84615386
                    : condition7 ? 0.35384616 : value10;
                bool condition8 = value2 == 27u;
                float value12 = value2 == 24u ? 0.93846154 : value2 == 25u ? 0.44615385 : value2 == 26u ? 0.8153846
                    : condition8 ? 0.32307693 : value11;
                bool condition9 = value2 == 23u;
                float value13 = value2 == 20u ? 0.23076923 : value2 == 21u ? 0.72307694 : value2 == 22u ? 0.10769231
                    : condition9 ? 0.6 : value12;
                bool condition10 = value2 == 19u;
                float value14 = value2 == 16u ? 0.2 : value2 == 17u ? 0.6923077 : value2 == 18u ? 0.07692308
                    : condition10 ? 0.5692308 : value13;
                bool condition11 = value2 == 15u;
                float value15 = value2 == 12u ? 0.7846154 : value2 == 13u ? 0.2923077 : value2 == 14u ? 0.9076923
                    : condition11 ? 0.41538462 : value14;
                bool condition12 = value2 == 11u;
                float value16 = value2 == 8u ? 0.75384617 : value2 == 9u ? 0.26153848 : value2 == 10u ? 0.8769231
                    : condition12 ? 0.3846154 : value15;
                bool condition13 = value2 == 7u;
                float value17 = value2 == 4u ? 0.046153847 : value2 == 5u ? 0.53846157 : value2 == 6u ? 0.16923077
                    : condition13 ? 0.6615385 : value16;
                bool condition14 = value2 == 3u;
                value18 = value2 == 0u ? 0.015384615 : value2 == 1u ? 0.50769234 : value2 == 2u ? 0.13846155
                    : condition14 ? 0.63076925 : value17;
                if (DitherTestEnable)
                {
                    if (g_ditherCoeff * 0.01 - value18 - 0.0001 < 0.0)
                    {
                        discard;
                    }
                }
            }
            if (g_visTunnelObjectsParams.enabled != 0 && g_enableVisTunnel)
            {
                float factor = saturate(length(input.texcoord4.xyz - g_lodCameraPos.xyz) * g_lodCameraPos.w
                    / g_visTunnelObjectsParams.workingDistance);
                float2 ratio = (input.sv_position0.xy * g_screen.zw / g_DRRParams.xy - 0.5)
                    / (pow(1.0 - factor, g_visTunnelObjectsParams.opacityPower)
                    * g_visTunnelObjectsParams.nearConeRadius + g_visTunnelObjectsParams.farConeRadius);
                float sum = min(g_screen.w * g_screen.x, g_visTunnelObjectsParams.maxAspectRatio) * ratio.x + 0.5;
                float sum1 = ratio.y + 0.5;
                float value19 = max(factor,
                    max(max(g_visTunnelObjectsParams.minimumFade, 0.1),
                    min(pow(tex2D(g_visTunnelObjectsSampler, float2(sum, sum1)).w,
                    g_visTunnelObjectsParams.screenSpaceFactor), 1.0)));
                float product1 = g_time.z * g_TAAParams2.y;
                uint value20 = uint(product1) & 3u;
                float2 tableValue = fxo_table1_0_4_0[value20];
                float dotProduct = dot(tableValue, input.sv_position0.xy);
                float dotProduct1 = dot(float2(fxo_table1_0_4_1[value20], tableValue.x), input.sv_position0.xy);
                if (value19 - frac(product1 * 0.41421357 + (dotProduct * 0.7548777 + dotProduct1 * 0.5698403))
                    - 0.0001 < 0.0)
                {
                    discard;
                }
            }
            if (AlphaTestEnable)
            {
                float value21 = g_useNormalPackDXT1 ? normalMapSample.z : normalMapSample.x;
                if (min(g_fadeParams.z + 1.0 - value18, value21) - float(alphaReference) * 0.003921569 - 1e-08 < 0.0)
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
            float4 normalMapSample = tex2D(normalSmlSampler, input.texcoord0.xy);
            float4 metallicGlossMapSample = tex2D(metallicGlossSmlSampler, input.texcoord0.xy);
            float4 diffuseMapSample = tex2D(albedoSmlSampler, input.texcoord0.xy);
            float3 product2 = diffuseMapSample.xyz * tex2D(diffuseSampler2Sampler, input.texcoord0.zw).xyz;
            float3 value22 = g_enableAO ? metallicGlossMapSample.xyz : float3(1.0, metallicGlossMapSample.xy);
            float sum2 = (g_useNormalPackDXT1 ? normalMapSample.x : normalMapSample.w) * 2.0 - 1.0;
            float sum3 = normalMapSample.y * 2.0 - 1.0;
            float value23 = sqrt(1.0 - min(dot(float2(sum2, sum3), float2(sum2, sum3)), 1.0));
            float4 detailMapSample = tex2D(g_detailMapSampler, input.texcoord0.xy * g_detailRejectTiling.zw);
            float2 product3 = (value22.yz + float2(-0.196, -0.231)) * g_detailRejectTiling.xy
                * float2(1.2437811, 1.3020834);
            float4 sum4 = (1.0 - saturate(product3.x + product3.y)) * g_detailInfluences.xyzy * (detailMapSample - 0.5)
                + 0.5;
            float3 product4 = sum4.x * (product2 * 2.0);
            float2 sum5 = sum4.yw * 2.0 - 1.0;
            float dotProduct2 = dot(sum5.yx, sum5.yx);
            float3 direction = normalize(float3(sum2 + sum5.y, sum3 + sum5.x, value23
                * sqrt(1.0 - min(dotProduct2, 1.0))));
            float value24 = input9 ? 1.0 : -1.0;
            float2 value25 = dynamicObject ? float2(5.0, 133.0) : float2(4.0, 132.0);
            float value26 = applyOverlay ? value25.y : value25.x;
            float value27 = g_enableTerrainBlending ? value26 + 64.0 : value26;
            output.sv_target0 = float4(value22.z, dot(value22.y.xx, sum4.z.xx), g_enableTransmission
                ? metallicGlossMapSample.z : 0.0,
                ((g_applyScreenSpaceMorphing ? 0.0 < input.texcoord5.w : false) ? value27 + 32.0 : value27)
                * 0.003921569);
            output.sv_target1 = float4(normalize(direction.z * (value24 * input.texcoord1)
                + (direction.x * input.texcoord2 + direction.y * input.texcoord3)) * 0.5 + 0.5, 1.0 - value22.x);
            output.sv_target2 = float4((1.0 - diffuseMapSample.w) * (g_useTintColor ? 1.0 : 0.0)
                * (g_tintColor.xyz - product4 * 2.0) + product4 * 2.0, 0.0);
            output.sv_target3 = 0.0;
            output.sv_target4 = 0.0;
            float value18;
            if (AlphaTestEnable || DitherTestEnable)
            {
                float2 product = input.sv_position0.xy * 8.0;
                float4 value = product.yyxx >= -product.yyxx ? float4(8.0, 0.125, 8.0, 0.125)
                    : float4(-8.0, -0.125, -8.0, -0.125);
                uint2 value1 = uint2(frac(value.yw * input.sv_position0.yx) * value.xz);
                uint value2 = value1.x + (value1.y << 3u);
                float value3 = value2 == 60u ? 0.95384616 : value2 == 61u ? 0.46153846 : value2 == 62u ? 0.83076924
                    : 0.33846155;
                bool condition = value2 == 59u;
                float value4 = value2 == 56u ? 0.9846154 : value2 == 57u ? 0.4923077 : value2 == 58u ? 0.86153847
                    : condition ? 0.36923078 : value3;
                bool condition1 = value2 == 55u;
                float value5 = value2 == 52u ? 0.21538462 : value2 == 53u ? 0.7076923 : value2 == 54u ? 0.092307694
                    : condition1 ? 0.5846154 : value4;
                bool condition2 = value2 == 51u;
                float value6 = value2 == 48u ? 0.24615385 : value2 == 49u ? 0.73846155 : value2 == 50u ? 0.12307692
                    : condition2 ? 0.61538464 : value5;
                bool condition3 = value2 == 47u;
                float value7 = value2 == 44u ? 0.7692308 : value2 == 45u ? 0.2769231 : value2 == 46u ? 0.8923077
                    : condition3 ? 0.4 : value6;
                bool condition4 = value2 == 43u;
                float value8 = value2 == 40u ? 0.8 : value2 == 41u ? 0.30769232 : value2 == 42u ? 0.9230769
                    : condition4 ? 0.43076923 : value7;
                bool condition5 = value2 == 39u;
                float value9 = value2 == 36u ? 0.03076923 : value2 == 37u ? 0.52307695 : value2 == 38u ? 0.15384616
                    : condition5 ? 0.64615387 : value8;
                bool condition6 = value2 == 35u;
                float value10 = value2 == 32u ? 0.06153846 : value2 == 33u ? 0.5538462 : value2 == 34u ? 0.18461539
                    : condition6 ? 0.6769231 : value9;
                bool condition7 = value2 == 31u;
                float value11 = value2 == 28u ? 0.9692308 : value2 == 29u ? 0.47692308 : value2 == 30u ? 0.84615386
                    : condition7 ? 0.35384616 : value10;
                bool condition8 = value2 == 27u;
                float value12 = value2 == 24u ? 0.93846154 : value2 == 25u ? 0.44615385 : value2 == 26u ? 0.8153846
                    : condition8 ? 0.32307693 : value11;
                bool condition9 = value2 == 23u;
                float value13 = value2 == 20u ? 0.23076923 : value2 == 21u ? 0.72307694 : value2 == 22u ? 0.10769231
                    : condition9 ? 0.6 : value12;
                bool condition10 = value2 == 19u;
                float value14 = value2 == 16u ? 0.2 : value2 == 17u ? 0.6923077 : value2 == 18u ? 0.07692308
                    : condition10 ? 0.5692308 : value13;
                bool condition11 = value2 == 15u;
                float value15 = value2 == 12u ? 0.7846154 : value2 == 13u ? 0.2923077 : value2 == 14u ? 0.9076923
                    : condition11 ? 0.41538462 : value14;
                bool condition12 = value2 == 11u;
                float value16 = value2 == 8u ? 0.75384617 : value2 == 9u ? 0.26153848 : value2 == 10u ? 0.8769231
                    : condition12 ? 0.3846154 : value15;
                bool condition13 = value2 == 7u;
                float value17 = value2 == 4u ? 0.046153847 : value2 == 5u ? 0.53846157 : value2 == 6u ? 0.16923077
                    : condition13 ? 0.6615385 : value16;
                bool condition14 = value2 == 3u;
                value18 = value2 == 0u ? 0.015384615 : value2 == 1u ? 0.50769234 : value2 == 2u ? 0.13846155
                    : condition14 ? 0.63076925 : value17;
                if (DitherTestEnable)
                {
                    if (g_ditherCoeff * 0.01 - value18 - 0.0001 < 0.0)
                    {
                        discard;
                    }
                }
            }
            if (g_visTunnelObjectsParams.enabled != 0 && g_enableVisTunnel)
            {
                float factor = saturate(length(input.texcoord4.xyz - g_lodCameraPos.xyz) * g_lodCameraPos.w
                    / g_visTunnelObjectsParams.workingDistance);
                float2 ratio = (input.sv_position0.xy * g_screen.zw / g_DRRParams.xy - 0.5)
                    / (pow(1.0 - factor, g_visTunnelObjectsParams.opacityPower)
                    * g_visTunnelObjectsParams.nearConeRadius + g_visTunnelObjectsParams.farConeRadius);
                float sum = min(g_screen.w * g_screen.x, g_visTunnelObjectsParams.maxAspectRatio) * ratio.x + 0.5;
                float sum1 = ratio.y + 0.5;
                float value19 = max(factor,
                    max(max(g_visTunnelObjectsParams.minimumFade, 0.1),
                    min(pow(tex2D(g_visTunnelObjectsSampler, float2(sum, sum1)).w,
                    g_visTunnelObjectsParams.screenSpaceFactor), 1.0)));
                float product1 = g_time.z * g_TAAParams2.y;
                uint value20 = uint(product1) & 3u;
                float2 tableValue = fxo_table1_1_0_0[value20];
                float dotProduct = dot(tableValue, input.sv_position0.xy);
                float dotProduct1 = dot(float2(fxo_table1_1_0_1[value20], tableValue.x), input.sv_position0.xy);
                if (value19 - frac(product1 * 0.41421357 + (dotProduct * 0.7548777 + dotProduct1 * 0.5698403))
                    - 0.0001 < 0.0)
                {
                    discard;
                }
            }
            if (AlphaTestEnable)
            {
                float value21 = g_useNormalPackDXT1 ? normalMapSample.z : normalMapSample.x;
                if (min(g_fadeParams.z + 1.0 - value18, value21) - float(alphaReference) * 0.003921569 - 1e-08 < 0.0)
                {
                    discard;
                }
            }
        }
        else if (VertexColorMode == 1)
        {
            float4 normalMapSample = tex2D(normalSmlSampler, input.texcoord0.xy);
            float4 metallicGlossMapSample = tex2D(metallicGlossSmlSampler, input.texcoord0.xy);
            float4 diffuseMapSample = tex2D(albedoSmlSampler, input.texcoord0.xy);
            float3 product2 = diffuseMapSample.xyz * tex2D(diffuseSampler2Sampler, input.texcoord0.zw).xyz;
            float3 value22 = g_enableAO ? metallicGlossMapSample.xyz : float3(1.0, metallicGlossMapSample.xy);
            float sum2 = (g_useNormalPackDXT1 ? normalMapSample.x : normalMapSample.w) * 2.0 - 1.0;
            float sum3 = normalMapSample.y * 2.0 - 1.0;
            float value23 = sqrt(1.0 - min(dot(float2(sum2, sum3), float2(sum2, sum3)), 1.0));
            float4 detailMapSample = tex2D(g_detailMapSampler, input.texcoord0.xy * g_detailRejectTiling.zw);
            float2 product3 = (value22.yz + float2(-0.196, -0.231)) * g_detailRejectTiling.xy
                * float2(1.2437811, 1.3020834);
            float4 sum4 = (1.0 - saturate(product3.x + product3.y)) * g_detailInfluences.xyzy * (detailMapSample - 0.5)
                + 0.5;
            float3 product4 = sum4.x * (product2 * 2.0);
            float2 sum5 = sum4.yw * 2.0 - 1.0;
            float dotProduct2 = dot(sum5.yx, sum5.yx);
            float3 direction = normalize(float3(sum2 + sum5.y, sum3 + sum5.x, value23
                * sqrt(1.0 - min(dotProduct2, 1.0))));
            float value24 = input9 ? 1.0 : -1.0;
            float2 value25 = dynamicObject ? float2(5.0, 133.0) : float2(4.0, 132.0);
            float value26 = applyOverlay ? value25.y : value25.x;
            float value27 = g_enableTerrainBlending ? value26 + 64.0 : value26;
            output.sv_target0 = float4(value22.z, dot(value22.y.xx, sum4.z.xx), g_enableTransmission
                ? metallicGlossMapSample.z : 0.0,
                ((g_applyScreenSpaceMorphing ? 0.0 < input.texcoord5.w : false) ? value27 + 32.0 : value27)
                * 0.003921569);
            output.sv_target1 = float4(normalize(direction.z * (value24 * input.texcoord1)
                + (direction.x * input.texcoord2 + direction.y * input.texcoord3)) * 0.5 + 0.5, 1.0 - value22.x);
            output.sv_target2 = float4((1.0 - diffuseMapSample.w) * (g_useTintColor ? 1.0 : 0.0)
                * (g_tintColor.xyz - product4 * 2.0) + product4 * 2.0, 0.0);
            output.sv_target3 = 0.0;
            output.sv_target4 = 0.0;
            float value18;
            if (AlphaTestEnable || DitherTestEnable)
            {
                float2 product = input.sv_position0.xy * 8.0;
                float4 value = product.yyxx >= -product.yyxx ? float4(8.0, 0.125, 8.0, 0.125)
                    : float4(-8.0, -0.125, -8.0, -0.125);
                uint2 value1 = uint2(frac(value.yw * input.sv_position0.yx) * value.xz);
                uint value2 = value1.x + (value1.y << 3u);
                float value3 = value2 == 60u ? 0.95384616 : value2 == 61u ? 0.46153846 : value2 == 62u ? 0.83076924
                    : 0.33846155;
                bool condition = value2 == 59u;
                float value4 = value2 == 56u ? 0.9846154 : value2 == 57u ? 0.4923077 : value2 == 58u ? 0.86153847
                    : condition ? 0.36923078 : value3;
                bool condition1 = value2 == 55u;
                float value5 = value2 == 52u ? 0.21538462 : value2 == 53u ? 0.7076923 : value2 == 54u ? 0.092307694
                    : condition1 ? 0.5846154 : value4;
                bool condition2 = value2 == 51u;
                float value6 = value2 == 48u ? 0.24615385 : value2 == 49u ? 0.73846155 : value2 == 50u ? 0.12307692
                    : condition2 ? 0.61538464 : value5;
                bool condition3 = value2 == 47u;
                float value7 = value2 == 44u ? 0.7692308 : value2 == 45u ? 0.2769231 : value2 == 46u ? 0.8923077
                    : condition3 ? 0.4 : value6;
                bool condition4 = value2 == 43u;
                float value8 = value2 == 40u ? 0.8 : value2 == 41u ? 0.30769232 : value2 == 42u ? 0.9230769
                    : condition4 ? 0.43076923 : value7;
                bool condition5 = value2 == 39u;
                float value9 = value2 == 36u ? 0.03076923 : value2 == 37u ? 0.52307695 : value2 == 38u ? 0.15384616
                    : condition5 ? 0.64615387 : value8;
                bool condition6 = value2 == 35u;
                float value10 = value2 == 32u ? 0.06153846 : value2 == 33u ? 0.5538462 : value2 == 34u ? 0.18461539
                    : condition6 ? 0.6769231 : value9;
                bool condition7 = value2 == 31u;
                float value11 = value2 == 28u ? 0.9692308 : value2 == 29u ? 0.47692308 : value2 == 30u ? 0.84615386
                    : condition7 ? 0.35384616 : value10;
                bool condition8 = value2 == 27u;
                float value12 = value2 == 24u ? 0.93846154 : value2 == 25u ? 0.44615385 : value2 == 26u ? 0.8153846
                    : condition8 ? 0.32307693 : value11;
                bool condition9 = value2 == 23u;
                float value13 = value2 == 20u ? 0.23076923 : value2 == 21u ? 0.72307694 : value2 == 22u ? 0.10769231
                    : condition9 ? 0.6 : value12;
                bool condition10 = value2 == 19u;
                float value14 = value2 == 16u ? 0.2 : value2 == 17u ? 0.6923077 : value2 == 18u ? 0.07692308
                    : condition10 ? 0.5692308 : value13;
                bool condition11 = value2 == 15u;
                float value15 = value2 == 12u ? 0.7846154 : value2 == 13u ? 0.2923077 : value2 == 14u ? 0.9076923
                    : condition11 ? 0.41538462 : value14;
                bool condition12 = value2 == 11u;
                float value16 = value2 == 8u ? 0.75384617 : value2 == 9u ? 0.26153848 : value2 == 10u ? 0.8769231
                    : condition12 ? 0.3846154 : value15;
                bool condition13 = value2 == 7u;
                float value17 = value2 == 4u ? 0.046153847 : value2 == 5u ? 0.53846157 : value2 == 6u ? 0.16923077
                    : condition13 ? 0.6615385 : value16;
                bool condition14 = value2 == 3u;
                value18 = value2 == 0u ? 0.015384615 : value2 == 1u ? 0.50769234 : value2 == 2u ? 0.13846155
                    : condition14 ? 0.63076925 : value17;
                if (DitherTestEnable)
                {
                    if (g_ditherCoeff * 0.01 - value18 - 0.0001 < 0.0)
                    {
                        discard;
                    }
                }
            }
            if (g_visTunnelObjectsParams.enabled != 0 && g_enableVisTunnel)
            {
                float factor = saturate(length(input.texcoord4.xyz - g_lodCameraPos.xyz) * g_lodCameraPos.w
                    / g_visTunnelObjectsParams.workingDistance);
                float2 ratio = (input.sv_position0.xy * g_screen.zw / g_DRRParams.xy - 0.5)
                    / (pow(1.0 - factor, g_visTunnelObjectsParams.opacityPower)
                    * g_visTunnelObjectsParams.nearConeRadius + g_visTunnelObjectsParams.farConeRadius);
                float sum = min(g_screen.w * g_screen.x, g_visTunnelObjectsParams.maxAspectRatio) * ratio.x + 0.5;
                float sum1 = ratio.y + 0.5;
                float value19 = max(factor,
                    max(max(g_visTunnelObjectsParams.minimumFade, 0.1),
                    min(pow(tex2D(g_visTunnelObjectsSampler, float2(sum, sum1)).w,
                    g_visTunnelObjectsParams.screenSpaceFactor), 1.0)));
                float product1 = g_time.z * g_TAAParams2.y;
                uint value20 = uint(product1) & 3u;
                float2 tableValue = fxo_table1_1_1_0[value20];
                float dotProduct = dot(tableValue, input.sv_position0.xy);
                float dotProduct1 = dot(float2(fxo_table1_1_1_1[value20], tableValue.x), input.sv_position0.xy);
                if (value19 - frac(product1 * 0.41421357 + (dotProduct * 0.7548777 + dotProduct1 * 0.5698403))
                    - 0.0001 < 0.0)
                {
                    discard;
                }
            }
            if (AlphaTestEnable)
            {
                float value21 = g_useNormalPackDXT1 ? normalMapSample.z : normalMapSample.x;
                if (min(g_fadeParams.z + 1.0 - value18, value21) - float(alphaReference) * 0.003921569 - 1e-08 < 0.0)
                {
                    discard;
                }
            }
        }
        else if (VertexColorMode == 2)
        {
            float4 normalMapSample = tex2D(normalSmlSampler, input.texcoord0.xy);
            float4 metallicGlossMapSample = tex2D(metallicGlossSmlSampler, input.texcoord0.xy);
            float4 diffuseMapSample = tex2D(albedoSmlSampler, input.texcoord0.xy);
            float3 product2 = diffuseMapSample.xyz * tex2D(diffuseSampler2Sampler, input.texcoord0.zw).xyz;
            float3 value22 = g_enableAO ? metallicGlossMapSample.xyz : float3(1.0, metallicGlossMapSample.xy);
            float sum2 = (g_useNormalPackDXT1 ? normalMapSample.x : normalMapSample.w) * 2.0 - 1.0;
            float sum3 = normalMapSample.y * 2.0 - 1.0;
            float value23 = sqrt(1.0 - min(dot(float2(sum2, sum3), float2(sum2, sum3)), 1.0));
            float4 detailMapSample = tex2D(g_detailMapSampler, input.texcoord0.xy * g_detailRejectTiling.zw);
            float2 product3 = (value22.yz + float2(-0.196, -0.231)) * g_detailRejectTiling.xy
                * float2(1.2437811, 1.3020834);
            float4 sum4 = (1.0 - saturate(product3.x + product3.y)) * g_detailInfluences.xyzy * (detailMapSample - 0.5)
                + 0.5;
            float3 product4 = sum4.x * (product2 * 2.0);
            float2 sum5 = sum4.yw * 2.0 - 1.0;
            float dotProduct2 = dot(sum5.yx, sum5.yx);
            float3 direction = normalize(float3(sum2 + sum5.y, sum3 + sum5.x, value23
                * sqrt(1.0 - min(dotProduct2, 1.0))));
            float value24 = input9 ? 1.0 : -1.0;
            float2 value25 = dynamicObject ? float2(5.0, 133.0) : float2(4.0, 132.0);
            float value26 = applyOverlay ? value25.y : value25.x;
            float value27 = g_enableTerrainBlending ? value26 + 64.0 : value26;
            output.sv_target0 = float4(value22.z, dot(value22.y.xx, sum4.z.xx), g_enableTransmission
                ? metallicGlossMapSample.z : 0.0,
                ((g_applyScreenSpaceMorphing ? 0.0 < input.texcoord5.w : false) ? value27 + 32.0 : value27)
                * 0.003921569);
            output.sv_target1 = float4(normalize(direction.z * (value24 * input.texcoord1)
                + (direction.x * input.texcoord2 + direction.y * input.texcoord3)) * 0.5 + 0.5, 1.0 - value22.x);
            output.sv_target2 = float4((1.0 - diffuseMapSample.w) * (g_useTintColor ? 1.0 : 0.0)
                * (g_tintColor.xyz - product4 * 2.0) + product4 * 2.0, 0.0);
            output.sv_target3 = 0.0;
            output.sv_target4 = 0.0;
            float value18;
            if (AlphaTestEnable || DitherTestEnable)
            {
                float2 product = input.sv_position0.xy * 8.0;
                float4 value = product.yyxx >= -product.yyxx ? float4(8.0, 0.125, 8.0, 0.125)
                    : float4(-8.0, -0.125, -8.0, -0.125);
                uint2 value1 = uint2(frac(value.yw * input.sv_position0.yx) * value.xz);
                uint value2 = value1.x + (value1.y << 3u);
                float value3 = value2 == 60u ? 0.95384616 : value2 == 61u ? 0.46153846 : value2 == 62u ? 0.83076924
                    : 0.33846155;
                bool condition = value2 == 59u;
                float value4 = value2 == 56u ? 0.9846154 : value2 == 57u ? 0.4923077 : value2 == 58u ? 0.86153847
                    : condition ? 0.36923078 : value3;
                bool condition1 = value2 == 55u;
                float value5 = value2 == 52u ? 0.21538462 : value2 == 53u ? 0.7076923 : value2 == 54u ? 0.092307694
                    : condition1 ? 0.5846154 : value4;
                bool condition2 = value2 == 51u;
                float value6 = value2 == 48u ? 0.24615385 : value2 == 49u ? 0.73846155 : value2 == 50u ? 0.12307692
                    : condition2 ? 0.61538464 : value5;
                bool condition3 = value2 == 47u;
                float value7 = value2 == 44u ? 0.7692308 : value2 == 45u ? 0.2769231 : value2 == 46u ? 0.8923077
                    : condition3 ? 0.4 : value6;
                bool condition4 = value2 == 43u;
                float value8 = value2 == 40u ? 0.8 : value2 == 41u ? 0.30769232 : value2 == 42u ? 0.9230769
                    : condition4 ? 0.43076923 : value7;
                bool condition5 = value2 == 39u;
                float value9 = value2 == 36u ? 0.03076923 : value2 == 37u ? 0.52307695 : value2 == 38u ? 0.15384616
                    : condition5 ? 0.64615387 : value8;
                bool condition6 = value2 == 35u;
                float value10 = value2 == 32u ? 0.06153846 : value2 == 33u ? 0.5538462 : value2 == 34u ? 0.18461539
                    : condition6 ? 0.6769231 : value9;
                bool condition7 = value2 == 31u;
                float value11 = value2 == 28u ? 0.9692308 : value2 == 29u ? 0.47692308 : value2 == 30u ? 0.84615386
                    : condition7 ? 0.35384616 : value10;
                bool condition8 = value2 == 27u;
                float value12 = value2 == 24u ? 0.93846154 : value2 == 25u ? 0.44615385 : value2 == 26u ? 0.8153846
                    : condition8 ? 0.32307693 : value11;
                bool condition9 = value2 == 23u;
                float value13 = value2 == 20u ? 0.23076923 : value2 == 21u ? 0.72307694 : value2 == 22u ? 0.10769231
                    : condition9 ? 0.6 : value12;
                bool condition10 = value2 == 19u;
                float value14 = value2 == 16u ? 0.2 : value2 == 17u ? 0.6923077 : value2 == 18u ? 0.07692308
                    : condition10 ? 0.5692308 : value13;
                bool condition11 = value2 == 15u;
                float value15 = value2 == 12u ? 0.7846154 : value2 == 13u ? 0.2923077 : value2 == 14u ? 0.9076923
                    : condition11 ? 0.41538462 : value14;
                bool condition12 = value2 == 11u;
                float value16 = value2 == 8u ? 0.75384617 : value2 == 9u ? 0.26153848 : value2 == 10u ? 0.8769231
                    : condition12 ? 0.3846154 : value15;
                bool condition13 = value2 == 7u;
                float value17 = value2 == 4u ? 0.046153847 : value2 == 5u ? 0.53846157 : value2 == 6u ? 0.16923077
                    : condition13 ? 0.6615385 : value16;
                bool condition14 = value2 == 3u;
                value18 = value2 == 0u ? 0.015384615 : value2 == 1u ? 0.50769234 : value2 == 2u ? 0.13846155
                    : condition14 ? 0.63076925 : value17;
                if (DitherTestEnable)
                {
                    if (g_ditherCoeff * 0.01 - value18 - 0.0001 < 0.0)
                    {
                        discard;
                    }
                }
            }
            if (g_visTunnelObjectsParams.enabled != 0 && g_enableVisTunnel)
            {
                float factor = saturate(length(input.texcoord4.xyz - g_lodCameraPos.xyz) * g_lodCameraPos.w
                    / g_visTunnelObjectsParams.workingDistance);
                float2 ratio = (input.sv_position0.xy * g_screen.zw / g_DRRParams.xy - 0.5)
                    / (pow(1.0 - factor, g_visTunnelObjectsParams.opacityPower)
                    * g_visTunnelObjectsParams.nearConeRadius + g_visTunnelObjectsParams.farConeRadius);
                float sum = min(g_screen.w * g_screen.x, g_visTunnelObjectsParams.maxAspectRatio) * ratio.x + 0.5;
                float sum1 = ratio.y + 0.5;
                float value19 = max(factor,
                    max(max(g_visTunnelObjectsParams.minimumFade, 0.1),
                    min(pow(tex2D(g_visTunnelObjectsSampler, float2(sum, sum1)).w,
                    g_visTunnelObjectsParams.screenSpaceFactor), 1.0)));
                float product1 = g_time.z * g_TAAParams2.y;
                uint value20 = uint(product1) & 3u;
                float2 tableValue = fxo_table1_1_2_0[value20];
                float dotProduct = dot(tableValue, input.sv_position0.xy);
                float dotProduct1 = dot(float2(fxo_table1_1_2_1[value20], tableValue.x), input.sv_position0.xy);
                if (value19 - frac(product1 * 0.41421357 + (dotProduct * 0.7548777 + dotProduct1 * 0.5698403))
                    - 0.0001 < 0.0)
                {
                    discard;
                }
            }
            if (diffuseMapSample.w + input.texcoord7.x - 1.0 < 0.0)
            {
                discard;
            }
            if (AlphaTestEnable)
            {
                float value21 = g_useNormalPackDXT1 ? normalMapSample.z : normalMapSample.x;
                if (min(g_fadeParams.z + 1.0 - value18, value21) - float(alphaReference) * 0.003921569 - 1e-08 < 0.0)
                {
                    discard;
                }
            }
        }
        else if (VertexColorMode == 3)
        {
            float4 normalMapSample = tex2D(normalSmlSampler, input.texcoord0.xy);
            float4 metallicGlossMapSample = tex2D(metallicGlossSmlSampler, input.texcoord0.xy);
            float4 diffuseMapSample = tex2D(albedoSmlSampler, input.texcoord0.xy);
            float3 product2 = diffuseMapSample.xyz * tex2D(diffuseSampler2Sampler, input.texcoord0.zw).xyz;
            float3 value22 = g_enableAO ? metallicGlossMapSample.xyz : float3(1.0, metallicGlossMapSample.xy);
            float value23 = min(value22.x, input.texcoord7.w);
            float sum3 = (g_useNormalPackDXT1 ? normalMapSample.x : normalMapSample.w) * 2.0 - 1.0;
            float sum4 = normalMapSample.y * 2.0 - 1.0;
            float value24 = sqrt(1.0 - min(dot(float2(sum3, sum4), float2(sum3, sum4)), 1.0));
            float4 detailMapSample = tex2D(g_detailMapSampler, input.texcoord0.xy * g_detailRejectTiling.zw);
            float2 product4 = (value22.yz + float2(-0.196, -0.231)) * g_detailRejectTiling.xy
                * float2(1.2437811, 1.3020834);
            float4 sum5 = (1.0 - saturate(product4.x + product4.y)) * g_detailInfluences.xyzy * (detailMapSample - 0.5)
                + 0.5;
            float3 product5 = product2 * 2.0 * sum5.x;
            float2 sum6 = sum5.yw * 2.0 - 1.0;
            float dotProduct2 = dot(sum6.yx, sum6.yx);
            float3 direction = normalize(float3(sum3 + sum6.y, sum4 + sum6.x, value24
                * sqrt(1.0 - min(dotProduct2, 1.0))));
            float value25 = input9 ? 1.0 : -1.0;
            float2 value26 = dynamicObject ? float2(5.0, 133.0) : float2(4.0, 132.0);
            float value27 = applyOverlay ? value26.y : value26.x;
            float value28 = g_enableTerrainBlending ? value27 + 64.0 : value27;
            output.sv_target0 = float4(value22.z, dot(value22.y.xx, sum5.z.xx), g_enableTransmission
                ? metallicGlossMapSample.z : 0.0,
                ((g_applyScreenSpaceMorphing ? 0.0 < input.texcoord5.w : false) ? value28 + 32.0 : value28)
                * 0.003921569);
            output.sv_target1 = float4(normalize(direction.z * (value25 * input.texcoord1)
                + (direction.x * input.texcoord2 + direction.y * input.texcoord3)) * 0.5 + 0.5, 1.0 - value23);
            output.sv_target2 = float4((1.0 - diffuseMapSample.w) * (g_useTintColor ? 1.0 : 0.0)
                * (g_tintColor.xyz - product5 * 2.0) + product5 * 2.0, 0.0);
            output.sv_target3 = 0.0;
            output.sv_target4 = 0.0;
            float value18;
            if (AlphaTestEnable || DitherTestEnable)
            {
                float2 product = input.sv_position0.xy * 8.0;
                float4 value = product.yyxx >= -product.yyxx ? float4(8.0, 0.125, 8.0, 0.125)
                    : float4(-8.0, -0.125, -8.0, -0.125);
                uint2 value1 = uint2(frac(value.yw * input.sv_position0.yx) * value.xz);
                uint value2 = value1.x + (value1.y << 3u);
                float value3 = value2 == 60u ? 0.95384616 : value2 == 61u ? 0.46153846 : value2 == 62u ? 0.83076924
                    : 0.33846155;
                bool condition = value2 == 59u;
                float value4 = value2 == 56u ? 0.9846154 : value2 == 57u ? 0.4923077 : value2 == 58u ? 0.86153847
                    : condition ? 0.36923078 : value3;
                bool condition1 = value2 == 55u;
                float value5 = value2 == 52u ? 0.21538462 : value2 == 53u ? 0.7076923 : value2 == 54u ? 0.092307694
                    : condition1 ? 0.5846154 : value4;
                bool condition2 = value2 == 51u;
                float value6 = value2 == 48u ? 0.24615385 : value2 == 49u ? 0.73846155 : value2 == 50u ? 0.12307692
                    : condition2 ? 0.61538464 : value5;
                bool condition3 = value2 == 47u;
                float value7 = value2 == 44u ? 0.7692308 : value2 == 45u ? 0.2769231 : value2 == 46u ? 0.8923077
                    : condition3 ? 0.4 : value6;
                bool condition4 = value2 == 43u;
                float value8 = value2 == 40u ? 0.8 : value2 == 41u ? 0.30769232 : value2 == 42u ? 0.9230769
                    : condition4 ? 0.43076923 : value7;
                bool condition5 = value2 == 39u;
                float value9 = value2 == 36u ? 0.03076923 : value2 == 37u ? 0.52307695 : value2 == 38u ? 0.15384616
                    : condition5 ? 0.64615387 : value8;
                bool condition6 = value2 == 35u;
                float value10 = value2 == 32u ? 0.06153846 : value2 == 33u ? 0.5538462 : value2 == 34u ? 0.18461539
                    : condition6 ? 0.6769231 : value9;
                bool condition7 = value2 == 31u;
                float value11 = value2 == 28u ? 0.9692308 : value2 == 29u ? 0.47692308 : value2 == 30u ? 0.84615386
                    : condition7 ? 0.35384616 : value10;
                bool condition8 = value2 == 27u;
                float value12 = value2 == 24u ? 0.93846154 : value2 == 25u ? 0.44615385 : value2 == 26u ? 0.8153846
                    : condition8 ? 0.32307693 : value11;
                bool condition9 = value2 == 23u;
                float value13 = value2 == 20u ? 0.23076923 : value2 == 21u ? 0.72307694 : value2 == 22u ? 0.10769231
                    : condition9 ? 0.6 : value12;
                bool condition10 = value2 == 19u;
                float value14 = value2 == 16u ? 0.2 : value2 == 17u ? 0.6923077 : value2 == 18u ? 0.07692308
                    : condition10 ? 0.5692308 : value13;
                bool condition11 = value2 == 15u;
                float value15 = value2 == 12u ? 0.7846154 : value2 == 13u ? 0.2923077 : value2 == 14u ? 0.9076923
                    : condition11 ? 0.41538462 : value14;
                bool condition12 = value2 == 11u;
                float value16 = value2 == 8u ? 0.75384617 : value2 == 9u ? 0.26153848 : value2 == 10u ? 0.8769231
                    : condition12 ? 0.3846154 : value15;
                bool condition13 = value2 == 7u;
                float value17 = value2 == 4u ? 0.046153847 : value2 == 5u ? 0.53846157 : value2 == 6u ? 0.16923077
                    : condition13 ? 0.6615385 : value16;
                bool condition14 = value2 == 3u;
                value18 = value2 == 0u ? 0.015384615 : value2 == 1u ? 0.50769234 : value2 == 2u ? 0.13846155
                    : condition14 ? 0.63076925 : value17;
                if (DitherTestEnable)
                {
                    if (g_ditherCoeff * 0.01 - value18 - 0.0001 < 0.0)
                    {
                        discard;
                    }
                }
            }
            if (g_visTunnelObjectsParams.enabled != 0 && g_enableVisTunnel)
            {
                float factor = saturate(length(input.texcoord4.xyz - g_lodCameraPos.xyz) * g_lodCameraPos.w
                    / g_visTunnelObjectsParams.workingDistance);
                float2 ratio = (input.sv_position0.xy * g_screen.zw / g_DRRParams.xy - 0.5)
                    / (pow(1.0 - factor, g_visTunnelObjectsParams.opacityPower)
                    * g_visTunnelObjectsParams.nearConeRadius + g_visTunnelObjectsParams.farConeRadius);
                float sum = min(g_screen.w * g_screen.x, g_visTunnelObjectsParams.maxAspectRatio) * ratio.x + 0.5;
                float sum1 = ratio.y + 0.5;
                float value19 = max(factor,
                    max(max(g_visTunnelObjectsParams.minimumFade, 0.1),
                    min(pow(tex2D(g_visTunnelObjectsSampler, float2(sum, sum1)).w,
                    g_visTunnelObjectsParams.screenSpaceFactor), 1.0)));
                float product1 = g_time.z * g_TAAParams2.y;
                uint value20 = uint(product1) & 3u;
                float2 tableValue = fxo_table1_1_3_0[value20];
                float dotProduct = dot(tableValue, input.sv_position0.xy);
                float dotProduct1 = dot(float2(fxo_table1_1_3_1[value20], tableValue.x), input.sv_position0.xy);
                if (value19 - frac(product1 * 0.41421357 + (dotProduct * 0.7548777 + dotProduct1 * 0.5698403))
                    - 0.0001 < 0.0)
                {
                    discard;
                }
            }
            if (AlphaTestEnable)
            {
                float value21 = g_useNormalPackDXT1 ? normalMapSample.z : normalMapSample.x;
                float sum2 = g_fadeParams.z + 1.0 - value18;
                float product3 = -float(alphaReference) * 0.003921569;
                if (DitherTestEnable)
                {
                    if (product3 + min(sum2, value21) - 1e-08 < 0.0)
                    {
                        discard;
                    }
                }
                else if (product3 + min(value21, sum2) - 1e-08 < 0.0)
                {
                    discard;
                }
            }
        }
        else
        {
            float4 normalMapSample = tex2D(normalSmlSampler, input.texcoord0.xy);
            float4 metallicGlossMapSample = tex2D(metallicGlossSmlSampler, input.texcoord0.xy);
            float4 diffuseMapSample = tex2D(albedoSmlSampler, input.texcoord0.xy);
            float3 product2 = diffuseMapSample.xyz * tex2D(diffuseSampler2Sampler, input.texcoord0.zw).xyz;
            float3 value22 = g_enableAO ? metallicGlossMapSample.xyz : float3(1.0, metallicGlossMapSample.xy);
            float sum2 = (g_useNormalPackDXT1 ? normalMapSample.x : normalMapSample.w) * 2.0 - 1.0;
            float sum3 = normalMapSample.y * 2.0 - 1.0;
            float value23 = sqrt(1.0 - min(dot(float2(sum2, sum3), float2(sum2, sum3)), 1.0));
            float4 detailMapSample = tex2D(g_detailMapSampler, input.texcoord0.xy * g_detailRejectTiling.zw);
            float2 product3 = (value22.yz + float2(-0.196, -0.231)) * g_detailRejectTiling.xy
                * float2(1.2437811, 1.3020834);
            float4 sum4 = (1.0 - saturate(product3.x + product3.y)) * g_detailInfluences.xyzy * (detailMapSample - 0.5)
                + 0.5;
            float3 product4 = sum4.x * (product2 * 2.0);
            float2 sum5 = sum4.yw * 2.0 - 1.0;
            float dotProduct2 = dot(sum5.yx, sum5.yx);
            float3 direction = normalize(float3(sum2 + sum5.y, sum3 + sum5.x, value23
                * sqrt(1.0 - min(dotProduct2, 1.0))));
            float value24 = input9 ? 1.0 : -1.0;
            float2 value25 = dynamicObject ? float2(5.0, 133.0) : float2(4.0, 132.0);
            float value26 = applyOverlay ? value25.y : value25.x;
            float value27 = g_enableTerrainBlending ? value26 + 64.0 : value26;
            output.sv_target0 = float4(value22.z, dot(value22.y.xx, sum4.z.xx), g_enableTransmission
                ? metallicGlossMapSample.z : 0.0,
                ((g_applyScreenSpaceMorphing ? 0.0 < input.texcoord5.w : false) ? value27 + 32.0 : value27)
                * 0.003921569);
            output.sv_target1 = float4(normalize(direction.z * (value24 * input.texcoord1)
                + (direction.x * input.texcoord2 + direction.y * input.texcoord3)) * 0.5 + 0.5, 1.0 - value22.x);
            output.sv_target2 = float4((1.0 - diffuseMapSample.w) * (g_useTintColor ? 1.0 : 0.0)
                * (g_tintColor.xyz - product4 * 2.0) + product4 * 2.0, 0.0);
            output.sv_target3 = 0.0;
            output.sv_target4 = 0.0;
            float value18;
            if (AlphaTestEnable || DitherTestEnable)
            {
                float2 product = input.sv_position0.xy * 8.0;
                float4 value = product.yyxx >= -product.yyxx ? float4(8.0, 0.125, 8.0, 0.125)
                    : float4(-8.0, -0.125, -8.0, -0.125);
                uint2 value1 = uint2(frac(value.yw * input.sv_position0.yx) * value.xz);
                uint value2 = value1.x + (value1.y << 3u);
                float value3 = value2 == 60u ? 0.95384616 : value2 == 61u ? 0.46153846 : value2 == 62u ? 0.83076924
                    : 0.33846155;
                bool condition = value2 == 59u;
                float value4 = value2 == 56u ? 0.9846154 : value2 == 57u ? 0.4923077 : value2 == 58u ? 0.86153847
                    : condition ? 0.36923078 : value3;
                bool condition1 = value2 == 55u;
                float value5 = value2 == 52u ? 0.21538462 : value2 == 53u ? 0.7076923 : value2 == 54u ? 0.092307694
                    : condition1 ? 0.5846154 : value4;
                bool condition2 = value2 == 51u;
                float value6 = value2 == 48u ? 0.24615385 : value2 == 49u ? 0.73846155 : value2 == 50u ? 0.12307692
                    : condition2 ? 0.61538464 : value5;
                bool condition3 = value2 == 47u;
                float value7 = value2 == 44u ? 0.7692308 : value2 == 45u ? 0.2769231 : value2 == 46u ? 0.8923077
                    : condition3 ? 0.4 : value6;
                bool condition4 = value2 == 43u;
                float value8 = value2 == 40u ? 0.8 : value2 == 41u ? 0.30769232 : value2 == 42u ? 0.9230769
                    : condition4 ? 0.43076923 : value7;
                bool condition5 = value2 == 39u;
                float value9 = value2 == 36u ? 0.03076923 : value2 == 37u ? 0.52307695 : value2 == 38u ? 0.15384616
                    : condition5 ? 0.64615387 : value8;
                bool condition6 = value2 == 35u;
                float value10 = value2 == 32u ? 0.06153846 : value2 == 33u ? 0.5538462 : value2 == 34u ? 0.18461539
                    : condition6 ? 0.6769231 : value9;
                bool condition7 = value2 == 31u;
                float value11 = value2 == 28u ? 0.9692308 : value2 == 29u ? 0.47692308 : value2 == 30u ? 0.84615386
                    : condition7 ? 0.35384616 : value10;
                bool condition8 = value2 == 27u;
                float value12 = value2 == 24u ? 0.93846154 : value2 == 25u ? 0.44615385 : value2 == 26u ? 0.8153846
                    : condition8 ? 0.32307693 : value11;
                bool condition9 = value2 == 23u;
                float value13 = value2 == 20u ? 0.23076923 : value2 == 21u ? 0.72307694 : value2 == 22u ? 0.10769231
                    : condition9 ? 0.6 : value12;
                bool condition10 = value2 == 19u;
                float value14 = value2 == 16u ? 0.2 : value2 == 17u ? 0.6923077 : value2 == 18u ? 0.07692308
                    : condition10 ? 0.5692308 : value13;
                bool condition11 = value2 == 15u;
                float value15 = value2 == 12u ? 0.7846154 : value2 == 13u ? 0.2923077 : value2 == 14u ? 0.9076923
                    : condition11 ? 0.41538462 : value14;
                bool condition12 = value2 == 11u;
                float value16 = value2 == 8u ? 0.75384617 : value2 == 9u ? 0.26153848 : value2 == 10u ? 0.8769231
                    : condition12 ? 0.3846154 : value15;
                bool condition13 = value2 == 7u;
                float value17 = value2 == 4u ? 0.046153847 : value2 == 5u ? 0.53846157 : value2 == 6u ? 0.16923077
                    : condition13 ? 0.6615385 : value16;
                bool condition14 = value2 == 3u;
                value18 = value2 == 0u ? 0.015384615 : value2 == 1u ? 0.50769234 : value2 == 2u ? 0.13846155
                    : condition14 ? 0.63076925 : value17;
                if (DitherTestEnable)
                {
                    if (g_ditherCoeff * 0.01 - value18 - 0.0001 < 0.0)
                    {
                        discard;
                    }
                }
            }
            if (g_visTunnelObjectsParams.enabled != 0 && g_enableVisTunnel)
            {
                float factor = saturate(length(input.texcoord4.xyz - g_lodCameraPos.xyz) * g_lodCameraPos.w
                    / g_visTunnelObjectsParams.workingDistance);
                float2 ratio = (input.sv_position0.xy * g_screen.zw / g_DRRParams.xy - 0.5)
                    / (pow(1.0 - factor, g_visTunnelObjectsParams.opacityPower)
                    * g_visTunnelObjectsParams.nearConeRadius + g_visTunnelObjectsParams.farConeRadius);
                float sum = min(g_screen.w * g_screen.x, g_visTunnelObjectsParams.maxAspectRatio) * ratio.x + 0.5;
                float sum1 = ratio.y + 0.5;
                float value19 = max(factor,
                    max(max(g_visTunnelObjectsParams.minimumFade, 0.1),
                    min(pow(tex2D(g_visTunnelObjectsSampler, float2(sum, sum1)).w,
                    g_visTunnelObjectsParams.screenSpaceFactor), 1.0)));
                float product1 = g_time.z * g_TAAParams2.y;
                uint value20 = uint(product1) & 3u;
                float2 tableValue = fxo_table1_1_4_0[value20];
                float dotProduct = dot(tableValue, input.sv_position0.xy);
                float dotProduct1 = dot(float2(fxo_table1_1_4_1[value20], tableValue.x), input.sv_position0.xy);
                if (value19 - frac(product1 * 0.41421357 + (dotProduct * 0.7548777 + dotProduct1 * 0.5698403))
                    - 0.0001 < 0.0)
                {
                    discard;
                }
            }
            if (AlphaTestEnable)
            {
                float value21 = g_useNormalPackDXT1 ? normalMapSample.z : normalMapSample.x;
                if (min(g_fadeParams.z + 1.0 - value18, value21) - float(alphaReference) * 0.003921569 - 1e-08 < 0.0)
                {
                    discard;
                }
            }
        }
    }
    return output;
}

VS_OUTPUT fxo_entry2(VS_INPUT_1 input, uniform int VertexColorMode)
{
    VS_OUTPUT output;
    uint value = uint(input.texcoord4);
    float4 instancingStream = g_instancingStream[value][0];
    float dotProduct = dot(instancingStream, float4(input.position0.xyz, 1.0));
    float4 instancingStream1 = g_instancingStream[value][1];
    float dotProduct1 = dot(instancingStream1, float4(input.position0.xyz, 1.0));
    float4 instancingStream2 = g_instancingStream[value][2];
    float dotProduct2 = dot(instancingStream2, float4(input.position0.xyz, 1.0));
    float sum = float(input.normal0 & 255u) * 0.007874016 - 1.0;
    float2 sum1 = float2(input.normal0 >> uint2(8u, 16u) & 255u) * 0.007874016 - 1.0;
    float3 direction = normalize(float3(dot(instancingStream.xyz, float3(sum, sum1)),
        dot(instancingStream1.xyz, float3(sum, sum1)), dot(instancingStream2.xyz, float3(sum, sum1))));
    float sum14 = float(input.tangent0 & 255u) * 0.007874016 - 1.0;
    float2 sum15 = float2(input.tangent0 >> uint2(8u, 16u) & 255u) * 0.007874016 - 1.0;
    float sum16 = float(input.binormal0 & 255u) * 0.007874016 - 1.0;
    float2 sum17 = float2(input.binormal0 >> uint2(8u, 16u) & 255u) * 0.007874016 - 1.0;
    output.texcoord1 = direction;
    output.texcoord2 = normalize(float3(dot(instancingStream.xyz, float3(sum14, sum15)),
        dot(instancingStream1.xyz, float3(sum14, sum15)), dot(instancingStream2.xyz, float3(sum14, sum15))));
    output.texcoord3 = normalize(float3(dot(instancingStream.xyz, float3(sum16, sum17)),
        dot(instancingStream1.xyz, float3(sum16, sum17)), dot(instancingStream2.xyz, float3(sum16, sum17))));
    output.texcoord6 = input.texcoord0 * g_fadeParams.w;
    output.texcoord0 = float4(input.texcoord0, input.texcoord1);
    output.texcoord7 = input.color0;
    float factor, sum5, product1, sum8, dotProduct3, sum12, sum6, sum7, sum13, sum11;
    float3 product4;
    float4 transformed, transformed1;
    if (VertexColorMode == 1 || VertexColorMode == 4)
    {
        factor = saturate(1.0 - input.color0.z);
        float sum2 = dotProduct - instancingStream.w;
        float sum3 = dotProduct1 - instancingStream1.w;
        float sum4 = dotProduct2 - instancingStream2.w;
        float3 product = normalize(float3(sum2, sum3, sum4)) * length(float3(sum2, sum3, sum4));
        sum5 = product.x + instancingStream.w;
        sum6 = product.y + instancingStream1.w;
        sum7 = product.z + instancingStream2.w;
        product1 = g_windParams.p1.x * 0.05;
        sum8 = dot(float3(instancingStream.w, instancingStream1.w, instancingStream2.w), float3(1.0, 1.0, 1.0))
            + input.color0.y;
        dotProduct3 = dot(float3(sum5, sum6, sum7), sum8.xxx);
        float2 sum9 = frac((frac((dotProduct3 + g_time.x) * float2(1.975, 0.793)) * 2.0 - 1.0) * product1 + 0.5) * 2.0
            - 1.0;
        float2 sum10 = frac((frac((sum8 + g_time.x) * float2(0.375, 0.193)) * 2.0 - 1.0) * product1 + 0.5) * 2.0 - 1.0;
        float2 product2 = (3.0 - abs(sum9) * 2.0) * (abs(sum9) * abs(sum9));
        float2 product3 = (3.0 - abs(sum10) * 2.0) * (abs(sum10) * abs(sum10));
        product4 = direction * (input.color0.x * g_vertexAnimationParams.y);
        float3 product5 = (product2.y + product2.x) * product4;
        float product6 = factor * (product3.y + product3.x);
        sum12 = product6 * g_vertexAnimationParams.x + (product5.y + sum6);
        float2 product7 = product6 * g_windParams.p0.xy * g_vertexAnimationParams.x;
        sum11 = product7.x + (product5.x + sum5);
        sum13 = product7.y + (product5.z + sum7);
        transformed = mul(float4(float3(sum11, sum12, sum13), 1.0), g_jitteredViewProjMat);
    }
    else
    {
        transformed1 = mul(float4(float3(dotProduct, dotProduct1, dotProduct2), 1.0), g_jitteredViewProjMat);
    }
    float3 value1;
    if (g_writeGBufferVelocityBranch)
    {
        float product11, sum20;
        float2 product12;
        float3 product10;
        if (VertexColorMode == 1 || VertexColorMode == 4)
        {
            float2 sum18 = frac((frac((dotProduct3 + g_time.y) * float2(1.975, 0.793)) * 2.0 - 1.0) * product1 + 0.5)
                * 2.0 - 1.0;
            float2 sum19 = frac((frac((sum8 + g_time.y) * float2(0.375, 0.193)) * 2.0 - 1.0) * product1 + 0.5) * 2.0
                - 1.0;
            float2 product8 = (3.0 - abs(sum18) * 2.0) * (abs(sum18) * abs(sum18));
            float2 product9 = (3.0 - abs(sum19) * 2.0) * (abs(sum19) * abs(sum19));
            product10 = (product8.y + product8.x) * product4;
            sum20 = product10.x + sum5;
            product11 = factor * (product9.y + product9.x);
            product12 = g_windParams.p0.xy * product11 * g_vertexAnimationParams.x;
        }
        else
        {
            value1 = mul(float4(float3(dotProduct, dotProduct1, dotProduct2), 1.0), g_reprojectionMat).xyw;
        }
        if (VertexColorMode == 1 || VertexColorMode == 4)
        {
            value1 = mul(float4(float3(product12.x + sum20, product11 * g_vertexAnimationParams.x
                + (product10.y + sum6), product12.y + (product10.z + sum7)), 1.0), g_reprojectionMat).xyw;
        }
    }
    else
    {
        value1 = 0.0;
    }
    if (VertexColorMode == 0 || VertexColorMode == 2 || VertexColorMode == 3)
    {
        output.sv_position0 = transformed1;
    }
    else
    {
        output.sv_position0 = transformed;
        output.texcoord4 = float4(sum11, sum12, sum13, transformed.w);
    }
    if (VertexColorMode == 0 || VertexColorMode == 2 || VertexColorMode == 3)
    {
        output.texcoord4 = float4(dotProduct, dotProduct1, dotProduct2, transformed1.w);
    }
    output.texcoord5 = float4(value1, 0.5 == g_instancingStream[value][3].w ? 1.0 : 0.0);
    return output;
}

VS_OUTPUT_1 fxo_entry3(VS_INPUT input, uniform int VertexColorMode)
{
    VS_OUTPUT_1 output;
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
        float2 sum6 = product3 * g_windParams.p0.xy * g_vertexAnimationParams.x + sum5.xz;
        output.sv_position0 = mul(float4(float3(sum6.x, product3 * g_vertexAnimationParams.x + sum5.y, sum6.y), 1.0),
            g_jitteredViewProjMat);
    }
    else
    {
        output.sv_position0 = mul(float4(mul(float4(input.position0.xyz, 1.0), g_world).xyz, 1.0),
            g_jitteredViewProjMat);
    }
    return output;
}

PS_OUTPUT_1 fxo_entry4(VS_OUTPUT_1 input)
{
    PS_OUTPUT_1 output;
    output.sv_target0 = g_edgeDrawerData;
    return output;
}

VS_OUTPUT_2 fxo_entry5(VS_INPUT_2 input, uniform int ShadowAlgo, uniform int VertexColorMode)
{
    VS_OUTPUT_2 output;
    output.texcoord0 = float4(input.texcoord0, input.texcoord1);
    output.texcoord6 = input.texcoord0 * g_fadeParams.w;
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

PS_OUTPUT_2 fxo_entry6(VS_OUTPUT_2 input, uniform bool AlphaTestEnable, uniform int ShadowAlgo)
{
    PS_OUTPUT_2 output;
    if (ShadowAlgo <= 1)
    {
        output.sv_target0 = input.texcoord1.w;
    }
    else
    {
        output.sv_target0 = min(max(abs(ddy(input.texcoord1.w)), abs(ddx(input.texcoord1.w))), 1.0);
    }
    if (AlphaTestEnable)
    {
        float4 normalMapSample = tex2D(normalSmlSampler, input.texcoord0.xy);
        float value = g_useNormalPackDXT1 ? normalMapSample.z : normalMapSample.x;
        float4 texRandomSample = tex2D(smpRandomSampler, input.texcoord6);
        if (value * saturate(texRandomSample.x + g_fadeParams.z) - float(alphaReference) * 0.003921569 - 1e-08 < 0.0)
        {
            discard;
        }
    }
    if (ShadowAlgo == 3)
    {
        float4 asmIndexTextureSample = tex2Dlod(g_asmIndexSampler, float4(input.texcoord1.xy, 0.0, 2.0));
        float2 sum = floor(abs(asmIndexTextureSample.w)) * g_asmParams.xy * input.texcoord1.xy
            + asmIndexTextureSample.xy;
        float sum1 = asmIndexTextureSample.z + input.texcoord1.z;
        if (sum1 < tex2Dlod(g_asmDemSampler, float4(g_asmParams.xy * 0.5 + sum, 0.0, 0.0)).x + 0.004
            && 0.0 < asmIndexTextureSample.w)
        {
            discard;
        }
    }
    return output;
}

VS_OUTPUT_2 fxo_entry7(VS_INPUT_3 input, uniform int ShadowAlgo, uniform int VertexColorMode)
{
    VS_OUTPUT_2 output;
    uint value = uint(input.texcoord4);
    float4 instancingStream = g_instancingStream[value][1];
    float dotProduct = dot(instancingStream, float4(input.position0.xyz, 1.0));
    float4 instancingStream1 = g_instancingStream[value][0];
    float dotProduct1 = dot(instancingStream1, float4(input.position0.xyz, 1.0));
    float4 instancingStream2 = g_instancingStream[value][2];
    float dotProduct2 = dot(instancingStream2, float4(input.position0.xyz, 1.0));
    output.texcoord0 = float4(input.texcoord0, input.texcoord1);
    output.texcoord6 = input.texcoord0 * g_fadeParams.w;
    float sum12, sum11, sum13;
    float2 value1;
    float4 transformed, transformed1;
    if (VertexColorMode == 1 || VertexColorMode == 4)
    {
        float sum = dotProduct1 - instancingStream1.w;
        float sum1 = dotProduct - instancingStream.w;
        float sum2 = dotProduct2 - instancingStream2.w;
        float3 product = normalize(float3(sum, sum1, sum2)) * length(float3(sum, sum1, sum2));
        float sum3 = product.x + instancingStream1.w;
        float sum4 = product.y + instancingStream.w;
        float sum5 = product.z + instancingStream2.w;
        float sum6 = dot(float3(instancingStream1.w, instancingStream.w, instancingStream2.w), float3(1.0, 1.0, 1.0))
            + input.color0.y;
        float dotProduct3 = dot(float3(sum3, sum4, sum5), sum6.xxx);
        float product1 = g_windParams.p1.x * 0.05;
        float2 sum7 = frac((frac((dotProduct3 + g_time.x) * float2(1.975, 0.793)) * 2.0 - 1.0) * product1 + 0.5) * 2.0
            - 1.0;
        float2 sum8 = frac((frac((sum6 + g_time.x) * float2(0.375, 0.193)) * 2.0 - 1.0) * product1 + 0.5) * 2.0 - 1.0;
        float2 product2 = (3.0 - abs(sum7) * 2.0) * (abs(sum7) * abs(sum7));
        float2 product3 = (3.0 - abs(sum8) * 2.0) * (abs(sum8) * abs(sum8));
        float sum9 = float(input.normal0 & 255u) * 0.007874016 - 1.0;
        float2 sum10 = float2(input.normal0 >> uint2(8u, 16u) & 255u) * 0.007874016 - 1.0;
        float3 product4 = (product2.y + product2.x)
            * (normalize(float3(dot(instancingStream1.xyz, float3(sum9, sum10)),
            dot(instancingStream.xyz, float3(sum9, sum10)), dot(instancingStream2.xyz, float3(sum9, sum10))))
            * (input.color0.x * g_vertexAnimationParams.y));
        float product5 = (product3.y + product3.x) * saturate(1.0 - input.color0.z);
        sum12 = product5 * g_vertexAnimationParams.x + (product4.y + sum4);
        float2 product6 = product5 * g_windParams.p0.xy * g_vertexAnimationParams.x;
        sum11 = product6.x + (product4.x + sum3);
        sum13 = product6.y + (product4.z + sum5);
        transformed = mul(float4(float3(sum11, sum12, sum13), 1.0), g_viewProjMat);
    }
    else
    {
        transformed1 = mul(float4(float3(dotProduct1, dotProduct, dotProduct2), 1.0), g_viewProjMat);
        if (ShadowAlgo == 0)
        {
            value1 = transformed1.zw;
        }
    }
    if (ShadowAlgo == 0)
    {
        if (VertexColorMode == 1 || VertexColorMode == 4)
        {
            value1 = transformed.zw;
        }
        output.sv_position0.z = (g_shadowAlgoParams.x + 0.0001) * value1.y + value1.x;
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
        output.texcoord1.xyz = mul(float4(float3(dotProduct1, dotProduct, dotProduct2), 1.0), g_asmIndexTexMat).xyz;
    }
    else
    {
        output.texcoord1.xyz = mul(float4(float3(sum11, sum12, sum13), 1.0), g_asmIndexTexMat).xyz;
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

technique Color < int renderType = 0; int channelType = 0; bool skinned = false; bool instanced = false; bool dualUV = true; >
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
            ColorWriteMask4 = (g_canWriteToEmissive) ? RED | GREEN | BLUE : NONE;
            MultisampleEnable = false;
            AlphaToCoverage = false;
        };
        VertexShader = compile vs_5 fxo_entry0(g_vertexColorMode);
        PixelShader = compile ps_5 fxo_entry1(alphaTestEnable, ditherTestEnable, g_vertexColorMode, g_writeGBufferVelocity);
    }
}

technique ColorInstanced < int renderType = 0; int channelType = 0; bool skinned = false; bool instanced = true; bool dualUV = true; >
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
            ColorWriteMask4 = (g_canWriteToEmissive) ? RED | GREEN | BLUE : NONE;
            MultisampleEnable = false;
            AlphaToCoverage = false;
        };
        VertexShader = compile vs_5 fxo_entry2(g_vertexColorMode);
        PixelShader = compile ps_5 fxo_entry1(alphaTestEnable, ditherTestEnable, g_vertexColorMode, g_writeGBufferVelocity);
    }
}

technique EdgeDrawer < int renderType = 3; int channelType = 0; bool skinned = false; bool instanced = false; bool dualUV = true; >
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
            DepthAccess = (g_edgeDrawerMode == 0) ? READ_WRITE : READ;
            DepthBias = (g_useBias) ? (g_reverseDepthEnable) ? 0.002 : -0.002 : 0.0;
            SlopeScaledDepthBias = 0.0;
            DepthFunc = (g_reverseDepthEnable) ? (g_edgeDrawerMode == 0 || g_edgeDrawerMode == 2) ? GREATER : LEQUAL : (g_edgeDrawerMode == 0 || g_edgeDrawerMode == 2) ? LESS : GEQUAL;
            CullMode = CCW;
            FillMode = SOLID;
            StencilFunc = (g_edgeDrawerMode == 0) ? ALWAYS : (g_edgeDrawerMode == 1) ? NOTEQUAL : (g_edgeDrawerMode == 2) ? DISABLE : EQUAL;
            StencilFail = KEEP;
            StencilDepthFail = KEEP;
            StencilPass = (g_edgeDrawerMode == 0) ? REPLACE : KEEP;
            StencilRef = (g_edgeDrawerMode == 4) ? 8 : 0;
            StencilMask = (g_stencilUsageTerrain) ? (g_edgeDrawerMode == 4) ? 15 : 176 : (g_edgeDrawerMode == 4) ? 15 : 160;
            StencilWriteMask = (g_edgeDrawerMode == 0) ? 255 : 0;
            ColorWriteMask0 = RED;
            ColorWriteMask1 = ALL;
            ColorWriteMask2 = ALL;
            ColorWriteMask3 = ALL;
            ColorWriteMask4 = NONE;
            MultisampleEnable = false;
            AlphaToCoverage = false;
        };
        VertexShader = compile vs_5 fxo_entry3(g_vertexColorMode);
        PixelShader = compile ps_5 fxo_entry4();
    }
}

technique Shadow < int renderType = 1; int channelType = 0; bool skinned = false; bool instanced = false; bool dualUV = true; >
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
        VertexShader = compile vs_5 fxo_entry5(g_shadowAlgo, g_vertexColorMode);
        PixelShader = compile ps_5 fxo_entry6(alphaTestEnable, g_shadowAlgo);
    }
}

technique ShadowInstanced < int renderType = 1; int channelType = 0; bool skinned = false; bool instanced = true; bool dualUV = true; >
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
        VertexShader = compile vs_5 fxo_entry7(g_shadowAlgo, g_vertexColorMode);
        PixelShader = compile ps_5 fxo_entry6(alphaTestEnable, g_shadowAlgo);
    }
}

