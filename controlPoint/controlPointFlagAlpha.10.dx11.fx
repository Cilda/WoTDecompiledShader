// Decompiled by fxopack.

struct FogParams
{
    float4 m_densityHeightFalloffDistance;
    float4 m_colorEdgeFog;
    float4 m_scatterColorSunExp;
    float4 m_outerBB;
    float4 m_innerBB;
    float4 m_scatterStartEnabled;
    float4 m_centerPosition;
};

struct PBRParams
{
    float mossDirectMult;
    float mossIndirectMult;
    float mossSheenFactor;
    float mossGrassSheenFactor;
    float3 mossAddColor;
    float mossAddColorTint;
    float mossIndirectBRDFFactor;
    float mossMinMaskMult;
    float mossMaxMaskMult;
    float snowDirectMult;
    float3 snowScatterColor;
    float snowScatterColorTint;
    float snowIndirectMultShittySS;
    float snowIndirectMultBase;
    float snowIndirectBRDFFactor;
    float snowMinMaskMult;
    float snowMaxMaskMult;
    int shadingModel;
    float padding0;
    float padding1;
};

struct AlbedoParams
{
    float4 baseColor;
    float4 params;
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
    float3 m_dir;
    float padding;
};

struct PSLightMult
{
    float m_PsDirLightMultDeferred;
    float m_PsIndirLightMultDeferred;
    float m_PsDirLightMultForward;
    float m_PsIndirLightMultForward;
    float m_PsIllumMultDeferred;
    float m_PsIllumMultForward;
    float m_PsRibbonMultDeferred;
    float m_PsRibbonMultForward;
};

struct AtlasDesc
{
    float4 bound;
    float4 grid;
    float4 tex;
};

struct PointLight
{
    float4 position;
    float4 colour;
    float4 areaRadius;
};

struct SpotLight
{
    float4 position;
    float4 colour;
    float4 attenuation;
    float4 orientation;
};

shared ubuffer PerFrame
{
    float g_volumetricEffectsMul : VolumetricEffectsMul;
    float g_sunVisibility : SunVisibility;
    int g_lightingQuality : LightingQuality;
    bool g_writeGBufferVelocityBranch : WriteGBufferVelocityBranch;
    float4 g_textureQuality : TextureQuality;
    float4 g_time : Time;
    float4 g_TAAParams : TAAParams;
    float4x4 g_reprojectionMat : ReprojectionMat;
    float4 g_DRRParams : DRRParams;
    FogParams g_fogParams : FogParams;
    PBRParams g_pbrParams : PBRParams;
    AlbedoParams g_albedoParams : AlbedoParams;
    WindParamsPack g_windParams : WindParams;
    float4 g_HDRParams : HDRParams = float4(0.0, 1.0, 1.0, 1.0);
    float4 g_gammaCorrection : GammaCorrection = float4(1.0, 1.0, 0.0, 0.0);
    float4 g_shadowBlendParams : ShadowBlendParams;
    float4 g_asmParams : AsmParams;
    float4 g_specularParams : SpecularParams;
    float4 g_PMREMSettings : PMREMSettings;
    float4 g_flakesParams : FlakesParams;
    float4 g_SSRparams : SSRparams;
    float4x4 g_SSAOParams : SSAOParams;
    SunLight g_sunLight : SunLight;
    PSLightMult g_PSLightMult : PSLightMult;
    float4 g_shGridSize : SHGridSize;
    float g_shGridFade : SHGridFade;
    float4 g_sh9[7] : REM_SH9;
    float4 g_remSHParams : REM_SH_PARAMS;
    float4 g_envDirtColor : DirtColor;
    float4x4 g_forceFieldMatrix : ForceFieldMatrix;
    float4x4 g_forceFieldPrevMatrix : ForceFieldPrevMatrix;
    AtlasDesc g_atlasDescHM : TerrainAtlasDescHM;
    float4 g_worldXZBounds : WorldXZBounds;
    float4 g_clusterUVSize : ClusterUVSize;
    bool g_enableEnvironmentDependentEmission : EnableEnvironmentDependentEmission;
    float g_lodLinearBias : LodLinearBias;
    float4 g_pyrometerParams : PyrometerParams;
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
    float4 g_lodCameraPos : LodCameraPos;
    float3 g_cameraDir : CameraDir;
    float4 g_farNearPlane : FarNearPlanes;
    float4 g_farPlane : FarPlane;
    float4 g_shadowAlgoParams : ShadowAlgoParams;
    float4 g_clipPlane : ClipPlane;
    bool g_clipPlaneEnable : ClipPlaneEnable;
    float4 g_viewPort : ViewPort;
};

ubuffer PerObject
{
    PointLight g_globalOmniLights[128] : GlobalOmniLights;
    SpotLight g_globalSpotLights[128] : GlobalSpotLights;
};

ubuffer Bones
{
    float4 g_world[768] : WorldPalette;
};

// --- loose global constants ($Globals) ---
int4 g_instancingParams : InstancingParams;
float2 g_FSQuadTCAdjust;
bool dynamicObject < bool exposed = true; string name = "Dynamic Object"; string desc = "Whether this material should be treated as part of a dynamic object or not"; string groupName = "Material Settings.Params"; >;
bool applyOverlay < string name = "Apply overlay material"; string groupName = "Material Settings.Params"; >;
float g_prevWorldOffset : PrevWorldOffset;
float g_edgeDrawerData < bool exposedRuntime = true; >;
int alphaReference < bool exposed = true; string name = "Reference Value"; string desc = "The alpha value cut-off value"; string groupName = "Material Settings.Alpha Test"; float4 range = {0, 255, 1, 0}; >;
float g_ditherCoeff < bool exposed = true; string Name = "Dithering coefficient"; string GroupName = "Dithering"; float4 range = {0, 100, 1, 1}; > = 100.0;
float g_ditherMultiplier < bool exposed = true; > = 1.0;
bool g_useNormalPackDXT1 < bool exposed = true; string name = "Use Normal Map DXT1"; string groupName = "Material Settings.Params"; >;
bool g_enableAO < bool exposed = true; string name = "Use AO"; string desc = "Use baked AO: r - baked AO, g - gloss, b - metallic"; string groupName = "Material Settings.Params"; >;
bool g_applyScreenSpaceMorphing < bool exposed = true; string name = "Apply screen space morphing"; string desc = "Apply screen space morphing for lod transition"; string groupName = "Material Settings.Params"; > = true;
bool g_enableTransmission < bool exposed = true; string name = "Use Transmission"; string groupName = "Material Settings.Params"; >;
float4 g_vertexAnimationParams < bool exposed = true; string xName = "Vertex Animation Branch Amplitude"; string yName = "Vertex Animation Leaf Amplitude"; string groupName = "Material Settings.Vertex Animation"; > = float4(0.1, 0.05, 0.0, 0.0);
bool g_enableTerrainBlending < bool exposed = true; string name = "Terrain Blending"; >;
float4 g_tintColor < bool exposed = true; string name = "Tint Color"; string groupName = "Material Settings.Shading"; string control = "ColorPicker"; string alphaMode = "None"; > = float4(1.0, 1.0, 1.0, 1.0);
bool g_useTintColor < bool exposed = true; string name = "Tint Color Enable"; string groupName = "Material Settings.Shading"; >;
float4 g_cloudsShadowParams < bool exposed = true; > = float4(1.0, 0.0, 0.0, 0.0);
float4x4 g_cloudsShadowProjMat0 < bool exposed = true; >;
float4x4 g_cloudsShadowProjMat1 < bool exposed = true; >;
float4 g_flagColor < bool exposed = true; > = float4(1.0, 1.0, 1.0, 1.0);
float g_alpha < bool exposed = true; > = 1.0;

// --- selection variables ($Selection) ---
shared selection bool g_writeGBufferVelocity : WriteGBufferVelocity = false : [true, false];
shared selection int g_transmissionType : TransmissionType = 1 : [1, 2];
shared selection int g_shadowAlgo : ShadowAlgo = 0 : [0, 1, 2, 3, 4];
shared selection int g_maxAnisotropy : MaxAnisotropy = 1 : [16, 8, 4, 2, 1];
shared selection int g_mipMapLodBias : MipMapLodBias = 0 : [0, 1, 2];
shared selection StateColorMask g_shadowColorWriteMask : ShadowColorWriteMask = ALL : [ALL, NONE];
shared selection int g_shGridQuality : SHGridQuality = 3 : [0, 1, 2, 3];
shared selection bool g_useSlopeScaledDepthBias : UseSlopeScaledDepthBias = false : [true, false];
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
selection int texAddressMode < bool exposed = true; string name = "Texture Address Mode"; string desc = "D3D Texture Adress Mode"; string groupName = "Material Settings.Shading"; string control = "ComboBox"; string values = "('Wrap', 1);
('Mirror', 2);
('Clamp', 3);"; > = 1 : [1, 2, 3];
selection int g_edgeDrawerModelDrawMode < bool exposedRuntime = true; > = 0 : [0, 1, 2, 3];
selection bool g_destructibleOverlay < bool exposedRuntime = true; > = false : [true, false];
selection bool alphaTestEnable < bool exposed = true; string name = "Enable"; string desc = "Whether an alpha test should be performed"; string groupName = "Material Settings.Alpha Test"; > = false : [true, false];
selection int g_cloudsShadowMode < bool exposed = true; > = 0 : [0, 1, 2];

shared Texture2D g_GBufferChannel0 : GBufferChannel0;
shared Texture2D g_GBufferChannel1 : GBufferChannel1;
shared Texture2D g_GBufferChannel2 : GBufferChannel2;
shared Texture2D g_GBufferChannel3 : GBufferChannel3;
shared TextureCube g_PMREM : PMREM;
shared Texture2D g_EnvBRDFLut : EnvBRDFLut;
shared Texture2D g_normalsGGXRough : NormalsGGXRough;
shared Texture2D g_hierarchicalZMap : HierarchicalZMap;
shared Texture2D g_staticDirtNormalMap : StaticDirtNormal;
shared Texture2D g_hammersleyLUT : HammersleyLUT;
shared Texture2D g_noiseMap : NoiseMap;
shared Texture2D g_blueNoiseMap : BlueNoiseMap;
shared Texture2D g_ditherMap : DitherMap;
shared Texture2D g_bitwiseLUTMap : BitwiseLUTMap;
shared Texture2D g_speedTreeMaterialsMap : SpeedTreeMaterials;
shared Texture2D g_speedTreePropertyAtlas : SpeedTreeProperties;
shared Texture2D g_ssShadowMap : ShadowScreenSpaceMap;
shared Texture2D g_depthBasedEffectsTexture : DepthBasedEffectsTexture;
shared Texture2D g_SSRMap : SSRmap;
shared Texture2D g_SSRSourceMap : SSRSourcemap;
shared Texture2D g_asmIndexTexture : AsmIndexTexture;
shared Texture2D g_asmDistantIndexTexture : AsmDistantIndexTexture;
shared Texture2D g_asmDemTexture : AsmDemTexture;
shared Texture2D g_asmDepthAtlasTexture : AsmDepthAtlasTexture;
shared Texture2D g_vsmDepthAtlasTexture : VsmDepthAtlasTexture;
shared Texture3D g_shGrid3D : SHGrid;
shared Texture3D g_localLightsFrustum : LocalLightsFrustum;
StructuredBuffer g_lightIndexList : LightIndexList;
Buffer g_instancingStream : InstancingStream;
shared Texture2D g_forceFieldTexture : ForceFieldTexture;
shared Texture2D g_forceFieldPrevTexture : ForceFieldPrevTexture;
shared Texture2D g_atlasTilesHM : TerrainAtlasHM;
shared Texture2D g_atlasIndirectHM : TerrainAtlasIndirectHM;
shared Texture2D g_lastFrameAvgLumMap : LastFrameAvgLumMap;
shared Texture2D g_avgLumTex : AvgLumMap;
Texture2D diffuseMap < bool exposed = true; string name = "Albedo Map"; string desc = "The albedo map for the material"; string groupName = "Texture Maps"; string fileFilter = "*_AM.png;*_AM.tga;*_AM.dds;*_BAM.dds"; >;
Texture2D normalMap < bool exposed = true; string name = "Normal Map"; string desc = "The normal map for the material"; string groupName = "Texture Maps"; string autoValue = "{diffuseMap}_ANM;{diffuseMap}_NM"; string fileFilter = "*_ANM.png;*_ANM.tga;*_ANM.dds;*_BANM.dds;*_NM.tga"; >;
Texture2D metallicGlossMap < bool exposed = true; string name = "Metallic and Gloss Map"; string desc = "The metallic and gloss map for the material"; string groupName = "Texture Maps"; string fileFilter = "*_GMM.png;*_GMM.tga;*_GMM.dds;*_BGMM.dds"; string autoValue = "{diffuseMap}_GMM"; >;
Texture2D g_cloudsShadowMap0 < bool exposed = true; >;
Texture2D g_cloudsShadowMap1 < bool exposed = true; >;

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
SamplerState g_SH3DSml_shared {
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
        MinFilter = ANISOTROPIC;
        MagFilter = LINEAR;
        MipFilter = LINEAR;
        MaxAnisotropy = g_maxAnisotropy;
        MipLODBias = (g_mipMapLodBias == 0) ? 0.0 : (g_mipMapLodBias == 1) ? -0.1 : -1.0;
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

sampler g_cloudsShadowMap0SmlSampler = sampler_state
{
    Texture = g_cloudsShadowMap0;
    SamplerState = SamplerState {
        AddressU = WRAP;
        AddressV = WRAP;
        AddressW = WRAP;
        MinFilter = LINEAR;
        MagFilter = LINEAR;
        MipFilter = LINEAR;
        MaxAnisotropy = 1;
        MipLODBias = 0.0;
    };
};

sampler g_cloudsShadowMap1SmlSampler = sampler_state
{
    Texture = g_cloudsShadowMap1;
    SamplerState = SamplerState {
        AddressU = WRAP;
        AddressV = WRAP;
        AddressW = WRAP;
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
        MinFilter = ANISOTROPIC;
        MagFilter = LINEAR;
        MipFilter = LINEAR;
        MaxAnisotropy = g_maxAnisotropy;
        MipLODBias = (g_mipMapLodBias == 0) ? 0.0 : (g_mipMapLodBias == 1) ? -0.1 : -1.0;
    };
};

sampler normalSmlSampler = sampler_state
{
    Texture = normalMap;
    SamplerState = SamplerState {
        AddressU = (texAddressMode == 1) ? WRAP : (texAddressMode == 2) ? MIRROR : CLAMP;
        AddressV = (texAddressMode == 1) ? WRAP : (texAddressMode == 2) ? MIRROR : CLAMP;
        AddressW = (texAddressMode == 1) ? WRAP : (texAddressMode == 2) ? MIRROR : CLAMP;
        MinFilter = ANISOTROPIC;
        MagFilter = LINEAR;
        MipFilter = LINEAR;
        MaxAnisotropy = g_maxAnisotropy;
        MipLODBias = (g_mipMapLodBias == 0) ? 0.0 : (g_mipMapLodBias == 1) ? -0.1 : -1.0;
    };
};

float4 fxo_size_g_cloudsShadowMap0(uint level)
{
    float fxo_width, fxo_height, fxo_levels;
    g_cloudsShadowMap0.GetDimensions(level, fxo_width, fxo_height, fxo_levels);
    return float4(fxo_width, fxo_height, 0.0, fxo_levels);
}

float4 fxo_size_g_cloudsShadowMap1(uint level)
{
    float fxo_width, fxo_height, fxo_levels;
    g_cloudsShadowMap1.GetDimensions(level, fxo_width, fxo_height, fxo_levels);
    return float4(fxo_width, fxo_height, 0.0, fxo_levels);
}

struct VS_OUTPUT
{
    float4 sv_position0 : SV_Position0;
    float2 texcoord0 : TEXCOORD0;
    float3 texcoord1 : TEXCOORD1;
    float3 texcoord2 : TEXCOORD2;
    float3 texcoord3 : TEXCOORD3;
    float4 texcoord4 : TEXCOORD4;
    float4 texcoord5 : TEXCOORD5;
    float4 texcoord7 : TEXCOORD7;
};

struct PS_OUTPUT
{
    float4 sv_target0 : SV_Target0;
};

struct VS_OUTPUT_1
{
    float4 sv_position0 : SV_Position0;
    float2 texcoord0 : TEXCOORD0;
    float4 texcoord1 : TEXCOORD1;
};

struct VS_INPUT
{
    float4 position0 : POSITION0;
    float3 blendindices0 : BLENDINDICES0;
    float2 blendweight0 : BLENDWEIGHT0;
    uint normal0 : NORMAL0;
    uint tangent0 : TANGENT0;
    float2 texcoord0 : TEXCOORD0;
};

struct VS_INPUT_1
{
    float4 position0 : POSITION0;
    float3 blendindices0 : BLENDINDICES0;
    float2 blendweight0 : BLENDWEIGHT0;
    uint normal0 : NORMAL0;
    float2 texcoord0 : TEXCOORD0;
};

VS_OUTPUT fxo_entry0(VS_INPUT input)
{
    VS_OUTPUT output;
    float sum = 1.0 - input.blendweight0.y - input.blendweight0.x;
    int3 value = int3(input.blendindices0 * 255.0);
    int4 value1 = value.xxyy + int4(1, 2, 1, 2);
    int2 value2 = value.z + int2(1, 2);
    float4 world = g_world[value.x];
    float4 world1 = g_world[value1.x];
    float4 world2 = g_world[value1.y];
    float4 world3 = g_world[value.y];
    float4 world4 = g_world[value1.z];
    float4 world5 = g_world[value1.w];
    float4 world6 = g_world[value.z];
    float4 world7 = g_world[value2.x];
    float4 world8 = g_world[value2.y];
    float sum1 = dot(world6, input.position0) * sum
        + (dot(world, input.position0) * input.blendweight0.x + dot(world3, input.position0) * input.blendweight0.y);
    float sum2 = dot(world7, input.position0) * sum
        + (dot(world1, input.position0) * input.blendweight0.x + dot(world4, input.position0) * input.blendweight0.y);
    float sum3 = dot(world8, input.position0) * sum
        + (dot(world2, input.position0) * input.blendweight0.x + dot(world5, input.position0) * input.blendweight0.y);
    float4 transformed = mul(float4(float3(sum1, sum2, sum3), 1.0), g_jitteredViewProjMat);
    float sum4 = float(input.normal0 >> 16u & 255u) * 0.007874016 - 1.0;
    float sum5 = float(input.normal0 & 255u) * 0.007874016 - 1.0;
    float sum6 = float(input.normal0 >> 8u & 255u) * 0.007874016 - 1.0;
    float sum7 = float(input.tangent0 & 255u) * 0.007874016 - 1.0;
    float sum8 = float(input.tangent0 >> 8u & 255u) * 0.007874016 - 1.0;
    float sum9 = float(input.tangent0 >> 16u & 255u) * 0.007874016 - 1.0;
    float sum10 = float(input.tangent0 >> 24u) * 0.007874016 - 1.0;
    float sum11 = dot(world.zxy, float3(sum4, sum5, sum6)) * input.blendweight0.x
        + dot(world3.zxy, float3(sum4, sum5, sum6)) * input.blendweight0.y;
    float sum12 = dot(world1.zxy, float3(sum4, sum5, sum6)) * input.blendweight0.x
        + dot(world4.zxy, float3(sum4, sum5, sum6)) * input.blendweight0.y;
    float sum13 = dot(world2.zxy, float3(sum4, sum5, sum6)) * input.blendweight0.x
        + dot(world5.zxy, float3(sum4, sum5, sum6)) * input.blendweight0.y;
    float sum14 = dot(world.xyz, float3(sum7, sum8, sum9)) * input.blendweight0.x
        + dot(world3.xyz, float3(sum7, sum8, sum9)) * input.blendweight0.y;
    float sum15 = dot(world1.xyz, float3(sum7, sum8, sum9)) * input.blendweight0.x
        + dot(world4.xyz, float3(sum7, sum8, sum9)) * input.blendweight0.y;
    float sum16 = dot(world2.xyz, float3(sum7, sum8, sum9)) * input.blendweight0.x
        + dot(world5.xyz, float3(sum7, sum8, sum9)) * input.blendweight0.y;
    float product = sum10 * (sum6 * sum9 - sum4 * sum8);
    float product1 = sum10 * (sum4 * sum7 - sum5 * sum9);
    float product2 = sum10 * (sum5 * sum8 - sum6 * sum7);
    float sum17 = dot(world.xyz, float3(product, product1, product2)) * input.blendweight0.x
        + dot(world3.xyz, float3(product, product1, product2)) * input.blendweight0.y;
    float sum18 = dot(world1.xyz, float3(product, product1, product2)) * input.blendweight0.x
        + dot(world4.xyz, float3(product, product1, product2)) * input.blendweight0.y;
    float sum19 = dot(world2.xyz, float3(product, product1, product2)) * input.blendweight0.x
        + dot(world5.xyz, float3(product, product1, product2)) * input.blendweight0.y;
    float3 value6;

    if (g_writeGBufferVelocityBranch)
    {
        int3 value3 = int3(input.blendindices0 * 255.0 + g_prevWorldOffset);
        int4 value4 = value3.xxyy + int4(1, 2, 1, 2);
        int2 value5 = value3.z + int2(1, 2);
        float sum20 = dot(g_world[value3.x], input.position0) * input.blendweight0.x
            + dot(g_world[value3.y], input.position0) * input.blendweight0.y;
        float sum21 = dot(g_world[value4.x], input.position0) * input.blendweight0.x
            + dot(g_world[value4.z], input.position0) * input.blendweight0.y;
        float sum22 = dot(g_world[value4.y], input.position0) * input.blendweight0.x
            + dot(g_world[value4.w], input.position0) * input.blendweight0.y;

        value6 = -mul(float4(float3(dot(g_world[value3.z], input.position0) * sum + sum20,
            dot(g_world[value5.x], input.position0) * sum + sum21, dot(g_world[value5.y], input.position0) * sum
            + sum22), 1.0), g_reprojectionMat).xyw;
    }
    else
    {
        value6 = 0.0;
    }

    output.sv_position0 = transformed;
    output.texcoord0 = input.texcoord0;
    output.texcoord1 = normalize(float3(dot(world6.zxy, float3(sum4, sum5, sum6)) * sum + sum11,
        dot(world7.zxy, float3(sum4, sum5, sum6)) * sum + sum12, dot(world8.zxy, float3(sum4, sum5, sum6)) * sum
        + sum13));
    output.texcoord2 = normalize(float3(dot(world6.xyz, float3(sum7, sum8, sum9)) * sum + sum14,
        dot(world7.xyz, float3(sum7, sum8, sum9)) * sum + sum15, dot(world8.xyz, float3(sum7, sum8, sum9)) * sum
        + sum16));
    output.texcoord3 = normalize(float3(dot(world6.xyz, float3(product, product1, product2)) * sum + sum17,
        dot(world7.xyz, float3(product, product1, product2)) * sum + sum18,
        dot(world8.xyz, float3(product, product1, product2)) * sum + sum19));
    output.texcoord4 = float4(sum1, sum2, sum3, transformed.w);
    output.texcoord5 = float4(value6, 0.0);
    output.texcoord7 = 0.0;

    return output;
}

PS_OUTPUT fxo_entry1(VS_OUTPUT input, bool input8 : SV_IsFrontFace, uniform bool AlphaTestEnable)
{
    PS_OUTPUT output;

    output.sv_target0 = 1.0;

    if (AlphaTestEnable)
    {
        float4 normalMapSample = tex2D(normalSmlSampler, input.texcoord0);

        if ((g_useNormalPackDXT1 ? normalMapSample.z : normalMapSample.x) - float(alphaReference) * 0.003921569 < 0.0)
        {
            discard;
        }
    }

    return output;
}

PS_OUTPUT fxo_entry2(VS_OUTPUT input, bool input8 : SV_IsFrontFace, uniform bool AlphaTestEnable,
    uniform int CloudsShadowMode, uniform int ShGridQuality, uniform int TransmissionType)
{
    PS_OUTPUT output;
    float4 normalMapSample = tex2D(normalSmlSampler, input.texcoord0);
    float4 metallicGlossMapSample = tex2D(metallicGlossSmlSampler, input.texcoord0);
    float4 diffuseMapSample = tex2D(albedoSmlSampler, input.texcoord0);
    float3 blended = lerp(diffuseMapSample.xyz, g_tintColor.xyz, (1.0 - diffuseMapSample.w)
        * (g_useTintColor ? 1.0 : 0.0));
    float3 blended1 = lerp(g_flagColor.xyz, 1.0, diffuseMapSample.w);
    float3 product = blended * blended1;

    if (0.0 < g_albedoParams.baseColor.w)
    {
        float3 product1 = blended * blended1;
        float3 sum = product1 - 0.5;

        product = lerp(g_albedoParams.baseColor.xyz,
            lerp(g_albedoParams.params.y * sum + 0.5, product1, min(abs(sum * 2.0), 1.0)), g_albedoParams.params.x);
    }

    float sum1 = (g_useNormalPackDXT1 ? normalMapSample.x : normalMapSample.w) * 2.0 - 1.0;
    float sum2 = normalMapSample.y * 2.0 - 1.0;
    float dotProduct = dot(float2(sum1, sum2), float2(sum1, sum2));
    float3 sum3 = sqrt(1.0 - min(dotProduct, 1.0)) * (input8 ? input.texcoord1 : -input.texcoord1)
        + (sum1 * input.texcoord2 + sum2 * input.texcoord3);
    float value;

    if (ShGridQuality != 3)
    {
        value = rsqrt(dot(sum3.yzx, sum3.yzx));
    }
    else
    {
        value = rsqrt(dot(sum3, sum3));
    }

    float value1 = g_enableTransmission ? metallicGlossMapSample.z : 0.0;
    float3 power = pow(product, g_gammaCorrection.x);
    float power1 = pow(g_enableAO ? 0.235 : metallicGlossMapSample.y, g_gammaCorrection.x);
    float value4;

    if (g_asmParams.x != 0.0)
    {
        float3 transformed = mul(float4(input.texcoord4.xyz, 1.0), g_asmDistantIndexTexMat).xyz;
        float4 asmDistantIndexTextureSample = tex2Dlod(g_asmDistantIndexSampler, float4(transformed.xy, 0.0, 0.0));
        bool condition = asmDistantIndexTextureSample.w != 0.0;
        float3 transformed1 = mul(float4(input.texcoord4.xyz, 1.0), g_asmIndexTexMat).xyz;
        float4 asmIndexTextureSample = tex2Dlod(g_asmIndexSampler, float4(transformed1.xy, 0.0, 0.0));
        bool condition1 = asmIndexTextureSample.w != 0.0;
        float4 value2 = condition1 ? asmIndexTextureSample : asmDistantIndexTextureSample;
        float3 value3 = condition1 ? transformed1 : transformed;
        float2 sum4 = floor(abs(value2.w)) * g_asmParams.xy * value3.xy + value2.xy;
        float sum5 = value2.z + value3.z;
        float asmDepthAtlasTextureSample = g_asmDepthAtlasTexture.SampleCmpLevelZero(SS_ASMDEPTHATLASSAMPLERLINEAR_shared, sum4, sum5);
        float3 sum6 = g_asmParams.xyx * float3(1.2, 0.0, -1.2) + sum4.xyx;
        float product2 = g_asmDepthAtlasTexture.SampleCmpLevelZero(SS_ASMDEPTHATLASSAMPLERLINEAR_shared, sum6.xy, sum5)
            * 0.110858;
        float3 sum7 = g_asmParams.xyy * float3(0.0, 1.2, -1.2) + sum4.xyy;
        float sum8 = g_asmDepthAtlasTexture.SampleCmpLevelZero(SS_ASMDEPTHATLASSAMPLERLINEAR_shared, sum7.xy, sum5)
            * 0.110858 + (g_asmDepthAtlasTexture.SampleCmpLevelZero(SS_ASMDEPTHATLASSAMPLERLINEAR_shared, sum6.zy,
            sum5) * 0.110858 + (asmDepthAtlasTextureSample * 0.120892 + product2));
        float asmDepthAtlasTextureSample1 = g_asmDepthAtlasTexture.SampleCmpLevelZero(SS_ASMDEPTHATLASSAMPLERLINEAR_shared, sum7.xz, sum5);
        float3 sum9 = g_asmParams.xyx * float3(0.84, 0.84, -0.84) + sum4.xyx;
        float sum10 = g_asmDepthAtlasTexture.SampleCmpLevelZero(SS_ASMDEPTHATLASSAMPLERLINEAR_shared, sum9.zy, sum5)
            * 0.11105 + (g_asmDepthAtlasTexture.SampleCmpLevelZero(SS_ASMDEPTHATLASSAMPLERLINEAR_shared, sum9.xy, sum5)
            * 0.11105 + (asmDepthAtlasTextureSample1 * 0.110858 + sum8));
        float sum11 = sum4.y - g_asmParams.y * 0.84;

        value4 = condition ? g_asmDepthAtlasTexture.SampleCmpLevelZero(SS_ASMDEPTHATLASSAMPLERLINEAR_shared,
            float2(sum9.x, sum11), sum5) * 0.11105
            + (g_asmDepthAtlasTexture.SampleCmpLevelZero(SS_ASMDEPTHATLASSAMPLERLINEAR_shared, float2(sum9.z, sum11),
            sum5) * 0.11105 + sum10) : 1.0;
    }
    else
    {
        value4 = 1.0;
    }

    float sum12 = 1.0 - (1.0 - (g_enableAO ? metallicGlossMapSample.y : 1.0));
    bool condition2 = g_lightingQuality < 2 && 0.01 < value1;
    float value7 = max(product.z, product.y);
    float value8;

    if (ShGridQuality != 3)
    {
        value8 = max(product.x, value7);
    }
    else
    {
        value8 = max(value7, product.x);
    }

    float sum13 = value8 + 0.00001;
    float3 ratio = product / sum13;
    float3 direction2 = normalize(g_cameraPos.xyz - input.texcoord4.xyz);
    float sum15 = 1.0 - metallicGlossMapSample.x * metallicGlossMapSample.x;
    float value11 = min(power1 * power1 * 3.2, 1.0);
    float3 sum16 = value11 * (power / (max(power.x, max(power.z, power.y)) + 0.004) - 1.0) + 1.0;
    float product6 = sum15 * sum15;
    float value16 = max(product6 * g_PMREMSettings.x + g_PMREMSettings.y, 0.0);
    float factor = saturate(metallicGlossMapSample.x * 1.35);
    float product15 = product6 * product6;
    float value20 = min(power1 * 50.0, 1.0);
    float3 product19 = value1 * (ratio * saturate(sum13 * 1.5));

    if (TransmissionType == 2)
    {
        product19 *= ratio;
    }

    float product20 = sum12 * sum12;
    float4 factor1 = saturate((input.texcoord4.xzxz - g_fogParams.m_innerBB) * g_fogParams.m_outerBB);
    float2 value24 = max(factor1.yw, factor1.xz);
    float value25 = 0.0 != g_fogParams.m_colorEdgeFog.w
        ? saturate((g_fogParams.m_scatterStartEnabled.z - input.texcoord4.y * 0.001)
        * g_fogParams.m_scatterStartEnabled.w) * max(value24.y, value24.x) : 0.0;
    float3 sum31 = input.texcoord4.xyz - g_fogParams.m_centerPosition.xyz;
    float dotProduct16 = dot(sum31, sum31);
    float value26 = rsqrt(dotProduct16);
    float product21 = (0.001 < abs(sum31.y) ? sum31.y : 0.001) * g_fogParams.m_densityHeightFalloffDistance.y;
    float ratio1 = (1.0 - exp2(-product21)) * g_fogParamsView.x / product21;
    float blended7 = lerp(1.0
        - min(exp2(-(max(dotProduct16 * value26 - g_fogParams.m_densityHeightFalloffDistance.z, 0.0) * ratio1)), 1.0),
        1.0, value25);
    float3 product22 = blended7 * g_fogParams.m_colorEdgeFog.xyz * g_fogParams.m_scatterStartEnabled.y;
    float sum32 = 1.0 - blended7 * g_fogParams.m_scatterStartEnabled.y;

    if (AlphaTestEnable)
    {
        if ((g_useNormalPackDXT1 ? normalMapSample.z : normalMapSample.x) - float(alphaReference) * 0.003921569 < 0.0)
        {
            discard;
        }
    }

    float dotProduct1, dotProduct2, dotProduct3, dotProduct4, dotProduct5, dotProduct6, sum17, blended2, dotProduct7,
        sum22, sum25, sum28, sum18, sum19, dotProduct8, dotProduct9, sum23, sum24, sum26, sum27, sum29, sum30;
    float3 direction, direction1;
    float4 shGrid3DSample1;

    if (ShGridQuality == 3)
    {
        direction = normalize(sum3);
        dotProduct1 = dot(-direction2, direction);
        dotProduct3 = dot(direction2, direction);
        dotProduct4 = dot(g_sh9[0].wyz, direction);
        dotProduct5 = dot(g_sh9[1].wyz, direction);
        dotProduct6 = dot(g_sh9[2].wyz, direction);

        float4 product7 = direction.yzzx * direction.xyzz;
        float3 product8 = g_sh9[6].xyz * (direction.x * direction.x - direction.y * direction.y);

        sum17 = product8.x + dot(g_sh9[3], product7);
        sum18 = product8.y + dot(g_sh9[4], product7);
        sum19 = product8.z + dot(g_sh9[5], product7);
    }
    else
    {
        direction1 = normalize(sum3.yzx);
        dotProduct2 = dot(-direction2.yzx, direction1);
        dotProduct3 = dot(direction2.yzx, direction1);

        float2 sum20 = input.texcoord4.xz * g_shGridSize.zw - g_shGridSize.xy;
        float4 shGrid3DSample = g_shGrid3D.SampleLevel(g_SH3DSml_shared, float3(sum20, 0.8125), 0.0);
        bool2 condition3 = sum20 < 0.0;
        bool condition4 = condition3.y || condition3.x;
        bool2 condition5 = 1.0 < sum20;

        blended2 = lerp(saturate((input.texcoord4.y - shGrid3DSample.w) * g_shGridFade), 1.0, condition5.y
            || condition5.x || condition4 ? 1.0 : 0.0);
        shGrid3DSample1 = g_shGrid3D.SampleLevel(g_SH3DSml_shared, float3(sum20, ShGridQuality <= 1 ? 0.3125 : 0.9375),
            0.0);

        if (ShGridQuality <= 1)
        {
            dotProduct7 = dot(g_sh9[0], float4(1.0, direction1));
            dotProduct8 = dot(g_sh9[1], float4(1.0, direction1));
            dotProduct9 = dot(g_sh9[2], float4(1.0, direction1));

            float4 blended4 = lerp(g_shGrid3D.SampleLevel(g_SH3DSml_shared, float3(sum20, 0.0625), 0.0), g_sh9[0],
                blended2);
            float4 blended5 = lerp(g_shGrid3D.SampleLevel(g_SH3DSml_shared, float3(sum20, 0.1875), 0.0), g_sh9[1],
                blended2);
            float4 blended6 = lerp(shGrid3DSample1, g_sh9[2], blended2);
            float dotProduct13 = dot(blended4.yzw, direction1);
            float dotProduct14 = dot(blended5.yzw, direction1);
            float dotProduct15 = dot(blended6.yzw, direction1);

            sum25 = dotProduct13 + blended4.x;
            sum26 = dotProduct14 + blended5.x;
            sum27 = dotProduct15 + blended6.x;
            sum28 = blended4.x - dotProduct13;
            sum29 = blended5.x - dotProduct14;
            sum30 = blended6.x - dotProduct15;

            if (ShGridQuality == 0)
            {
                float4 product9 = direction1.xyyz * direction1.zxyy;
                float sum21 = direction1.z * direction1.z - direction1.x * direction1.x;
                float3 product10 = g_sh9[6].xyz * sum21;
                float3 product11 = lerp(shGrid3DSample.xyz, g_sh9[6].xyz, blended2) * sum21;

                sum22 = product11.x + dot(lerp(g_shGrid3D.SampleLevel(g_SH3DSml_shared, float3(sum20, 0.4375), 0.0),
                    g_sh9[3], blended2), product9);
                sum23 = product11.y + dot(lerp(g_shGrid3D.SampleLevel(g_SH3DSml_shared, float3(sum20, 0.5625), 0.0),
                    g_sh9[4], blended2), product9);
                sum24 = product11.z + dot(lerp(g_shGrid3D.SampleLevel(g_SH3DSml_shared, float3(sum20, 0.6875), 0.0),
                    g_sh9[5], blended2), product9);
                dotProduct7 += product10.x + dot(g_sh9[3], product9);
                dotProduct8 += product10.y + dot(g_sh9[4], product9);
                dotProduct9 += product10.z + dot(g_sh9[5], product9);
                sum28 += sum22;
            }
        }
    }

    if (ShGridQuality == 3)
    {
        sum28 = sum17 + (g_sh9[0].x - dotProduct4);
    }
    else if (ShGridQuality == 0)
    {
        sum29 += sum23;
    }

    if (ShGridQuality == 3)
    {
        sum29 = sum18 + (g_sh9[1].x - dotProduct5);
    }
    else if (ShGridQuality == 0)
    {
        sum30 += sum24;
    }

    float3 value9;

    if (ShGridQuality == 3)
    {
        sum30 = sum19 + (g_sh9[2].x - dotProduct6);
        direction1 = direction.yzx;
    }
    else
    {
        value9 = direction1 * -(dotProduct2 * 2.0);
    }

    if (ShGridQuality == 3)
    {
        value9 = direction.yzx * -(dotProduct1 * 2.0);
    }

    float3 sum14 = value9 - direction2.yzx;
    float value10 = abs(dotProduct3);
    float value15 = abs(dotProduct3) * 2.0;
    float4 pMREMSample = g_PMREM.SampleLevel(g_PMREMSml_shared, factor * (sum14.zxy - sum3 * value) + direction1.zxy,
        (min(value15, 1.0) * 0.5 + 0.5) * value16);
    float3 value17 = 0.0 >= g_PMREMSettings.z ? exp2(pMREMSample.w * 9.0) * (pMREMSample.xyz * pMREMSample.xyz) * 0.125
        : pMREMSample.xyz;
    float4 envBRDFLutSample = tex2Dlod(g_EnvBRDFLutSampler, float4(float2(sum15, abs(dotProduct3)), 0.0, 0.0));
    float blended8 = lerp(envBRDFLutSample.y, envBRDFLutSample.x, power1);
    float blended9 = lerp(blended8, min(blended8, 0.045), condition2 ? 1.0 : 0.0);
    float factor2 = saturate(envBRDFLutSample.z - value11);
    float factor3 = saturate(sum12 + (pow(sum12 + abs(dotProduct3), exp2(product15 * -16.0 - 1.0)) - 1.0));
    float value6, value42;

    if (CloudsShadowMode != 0)
    {
        float2 transformed2 = mul(float4(input.texcoord4.xyz, 1.0), g_cloudsShadowProjMat0).xy;
        float vectorLength = length(input.texcoord4.xyz - g_cameraPos.xyz);
        float product3 = vectorLength
            * (length(float3(g_cloudsShadowProjMat0[0].x, g_cloudsShadowProjMat0[1].x, g_cloudsShadowProjMat0[2].x))
            * fxo_size_g_cloudsShadowMap0(0u).x / g_viewPort.w);
        float product5 = tex2Dlod(g_cloudsShadowMap0SmlSampler,
            float4(transformed2, 0.0, max(log2(product3 * g_cameraPos.w * 10.0), 0.0))).w * g_cloudsShadowParams.x;
        float product4, value5;
        float2 transformed3;

        if (CloudsShadowMode == 2)
        {
            transformed3 = mul(float4(input.texcoord4.xyz, 1.0), g_cloudsShadowProjMat1).xy;

            float vectorLength1 = length(float3(g_cloudsShadowProjMat1[0].x, g_cloudsShadowProjMat1[1].x,
                g_cloudsShadowProjMat1[2].x));

            product4 = vectorLength * (vectorLength1 * fxo_size_g_cloudsShadowMap1(0u).x / g_viewPort.w)
                * g_cameraPos.w * 10.0;
        }
        else
        {
            value5 = saturate(product5);
        }

        if (CloudsShadowMode == 2)
        {
            value5 = saturate(product5
                + tex2Dlod(g_cloudsShadowMap1SmlSampler, float4(transformed3, 0.0, max(log2(product4), 0.0))).w
                * g_cloudsShadowParams.y);
        }

        value42 = min(value4, 1.0 - value5);
    }
    else
    {
        value6 = min(value4, 1.0);
    }

    float dotProduct10, dotProduct11, dotProduct12, blended3;

    if (ShGridQuality == 2)
    {
        blended3 = lerp(dot(shGrid3DSample1, float4(1.0, direction1)), 1.0, blended2);
        dotProduct10 = dot(g_sh9[0].yzw, direction1);
        dotProduct11 = dot(g_sh9[1].yzw, direction1);
        dotProduct12 = dot(g_sh9[2].yzw, direction1);
    }
    else if (ShGridQuality == 0)
    {
        sum25 += sum22;
    }

    if (ShGridQuality == 2)
    {
        sum25 = dotProduct10 + g_sh9[0].x;
    }
    else if (ShGridQuality == 3)
    {
        sum25 = sum17 + (dotProduct4 + g_sh9[0].x);
    }
    else if (ShGridQuality == 0)
    {
        sum26 += sum23;
    }

    if (ShGridQuality == 2)
    {
        sum26 = dotProduct11 + g_sh9[1].x;
    }
    else if (ShGridQuality == 3)
    {
        sum26 = sum18 + (dotProduct5 + g_sh9[1].x);
    }
    else if (ShGridQuality == 0)
    {
        sum27 += sum24;
    }

    if (ShGridQuality == 2)
    {
        sum27 = dotProduct12 + g_sh9[2].x;
    }
    else if (ShGridQuality == 3)
    {
        sum27 = sum19 + (dotProduct6 + g_sh9[2].x);
    }

    float value12 = max(sum25, 0.0001);
    float value13 = max(sum26, 0.0001);
    float value14 = max(sum27, 0.0001);
    float product12 = sum12 * value12;
    float product13 = sum12 * value13;
    float product14 = sum12 * value14;

    if (ShGridQuality == 2)
    {
        product12 *= blended3;
        product13 *= blended3;
        product14 *= blended3;
    }

    float product16 = power.x * product12;
    float product17 = power.y * product13;
    float product18 = power.z * product14;
    float value21;

    if (ShGridQuality != 2)
    {
        value21 = max(sum28, 0.0001);
    }
    else
    {
        value21 = blended3 * max(g_sh9[0].x - dotProduct10, 0.0001);
    }

    float value22;

    if (ShGridQuality != 2)
    {
        value22 = max(sum29, 0.0001);
    }
    else
    {
        value22 = blended3 * max(g_sh9[1].x - dotProduct11, 0.0001);
    }

    float value23;

    if (ShGridQuality != 2)
    {
        value23 = max(sum30, 0.0001);
    }
    else
    {
        value23 = blended3 * max(g_sh9[2].x - dotProduct12, 0.0001);
    }

    float value18;

    if (ShGridQuality <= 1)
    {
        blended3 = min(value12 / max(dotProduct7, 0.0001), 1.0);
        value18 = min(value13 / max(dotProduct8, 0.0001), 1.0);
    }
    else if (ShGridQuality == 2)
    {
        value18 = blended3;
    }

    float value19;

    if (ShGridQuality <= 1)
    {
        value19 = min(value14 / max(dotProduct9, 0.0001), 1.0);
    }
    else if (ShGridQuality == 2)
    {
        value19 = blended3;
    }

    float value27;

    if (ShGridQuality != 3)
    {
        value27 = lerp(product16, value17.x * blended3, factor3);
    }
    else
    {
        value27 = factor3 * (value17.x - product12 * power.x) + product16;
    }

    float value28;

    if (ShGridQuality != 3)
    {
        value28 = lerp(product17, value17.y * value18, factor3);
    }
    else
    {
        value28 = factor3 * (value17.y - product13 * power.y) + product17;
    }

    float value29;

    if (ShGridQuality != 3)
    {
        value29 = lerp(product18, value17.z * value19, factor3);
    }
    else
    {
        value29 = factor3 * (value17.z - product14 * power.z) + product18;
    }

    float sum33 = blended9 * (sum16.x * value27) * value20
        + (product16 * factor2 + (condition2 ? product20 * (product19.x * value21) : 0.0));
    float sum34 = blended9 * (sum16.y * value28) * value20
        + (product17 * factor2 + (condition2 ? product20 * (product19.y * value22) : 0.0));
    float sum35 = blended9 * (sum16.z * value29) * value20
        + (product18 * factor2 + (condition2 ? product20 * (product19.z * value23) : 0.0));

    if (CloudsShadowMode == 0)
    {
        if (0.0 < value6)
        {
            float3 product23 = g_HDRParams.y * g_sunLight.m_color.xyz;
            float3 direction3 = normalize(direction2 - g_sunLight.m_dir);
            float dotProduct17 = dot(direction1.zxy, -g_sunLight.m_dir);
            float factor4 = saturate(dotProduct17);
            float factor5 = saturate(dot(direction1.zxy, direction3));
            float dotProduct18 = dot(-g_sunLight.m_dir, direction3);
            bool condition6 = g_lightingQuality >= 2;
            float sum36 = sum15 * sum15 + max(0.3 - abs(metallicGlossMapSample.x) * 1.3, 0.0);
            float value30 = max(sum36, 0.01597927);
            float value31 = min(value30 * value30, 1.0);
            float product24 = value31 * value31;
            float sum37 = (factor5 * product24 - factor5) * factor5 + 1.0;
            float ratio2 = product24 / (sum37 * sum37 * 3.1415925);
            float product25 = value31 * 0.5;
            float sum38 = 1.0 - value31 * 0.5;
            float value32 = condition6 ? 0.25 / max(value10, factor4) : 0.25
                / ((value10 * sum38 + product25) * (factor4 * sum38 + product25) + 1.1755e-38);
            float value33 = exp2(dotProduct18 * (dotProduct18 * -5.55473 - 6.98316));
            float3 value34 = condition6 ? sum16 * lerp(power1, 1.0, value33) : (1.0 - power1 * sum16) * value33
                + power1 * sum16;
            float sum39 = sum36 * (dotProduct18 * dotProduct18) * 2.5 - 1.0;
            float product26 = value10 * (value10 * -5.55473 - 6.98316);
            float product27 = factor4 * (factor4 * -5.55473 - 6.98316);
            float value35 = condition6 ? 0.3183099 : (sum39 * exp2(product27) + 1.0) * (sum39 * exp2(product26) + 1.0)
                * 0.3183099;
            float sum40 = 1.0 - value11;
            float value40;
            float2 value41;

            if (condition2)
            {
                float factor6 = saturate(dot(direction2, g_sunLight.m_dir));
                float3 product28 = ratio * ratio;
                float3 product29 = value1 * product28;
                float product31, sum42, value36;
                float3 product35;

                if (TransmissionType == 2)
                {
                    float sum41 = (1.0 - value1) * 0.2 + 0.8;
                    float product30 = sum41 * sum41;

                    product31 = product30 * product30;
                    sum42 = (factor6 * product31 - factor6) * factor6 + 1.0;

                    float sum43 = dotProduct17 * 0.5 + 0.5;
                    float3 sum44 = 1.0 - product28 * value1;
                    float3 product33 = sum44 * 4.0;

                    product35 = (factor4 * sum44 + product29)
                        * (min(sum43 * sum43 + 0.75, 1.0) * product33 - product33 + 1.0);
                }
                else
                {
                    value36 = factor6 * factor6;
                }

                if (TransmissionType == 2)
                {
                    value36 = product31 / (sum42 * sum42 * 3.1415925);
                }

                float3 product32 = saturate(-dotProduct17) * (value36 * product29);
                float value38;

                if (TransmissionType == 1)
                {
                    value38 = lerp(value1, 1.0, factor4);
                }
                else
                {
                    value38 = product35.x;
                }

                float product37 = sum13 * (value38 - factor4);
                float value37;
                float3 product34, product36;

                if (TransmissionType == 1)
                {
                    product34 = product32 * 0.47746485;
                    product36 = product28 * 0.3183099;
                    value37 = product34.x;
                }
                else
                {
                    value37 = product32.x;
                }

                float value39;

                if (TransmissionType == 1)
                {
                    value39 = product36.x;
                }
                else
                {
                    value39 = 0.3183099;
                }

                if (TransmissionType == 1)
                {
                    value41 = (product37 + product34.yz) * product36.yz;
                }
                else
                {
                    value41 = (sum13 * (product35.yz - factor4) + product32.yz) * 0.3183099;
                }

                value40 = (product37 + value37) * value39;
            }
            else
            {
                value41 = 0.0;
                value40 = 0.0;
            }

            float3 sum45 = power * (factor4 * (value35 * sum40)) + factor4 * (value20 * (ratio2 * value32) * value34);
            float2 product38 = product23.yz * (value41 + sum45.yz) * value6;

            sum34 += product38.x;
            sum33 += product23.x * (value40 + sum45.x) * value6;
            sum35 += product38.y;
        }
    }
    else if (0.0 < value42)
    {
        float3 product39 = g_HDRParams.y * g_sunLight.m_color.xyz;
        float3 direction4 = normalize(direction2 - g_sunLight.m_dir);
        float dotProduct19 = dot(direction1.zxy, -g_sunLight.m_dir);
        float factor7 = saturate(dotProduct19);
        float factor8 = saturate(dot(direction1.zxy, direction4));
        float dotProduct20 = dot(-g_sunLight.m_dir, direction4);
        bool condition7 = g_lightingQuality >= 2;
        float sum46 = sum15 * sum15 + max(0.3 - abs(metallicGlossMapSample.x) * 1.3, 0.0);
        float value43 = max(sum46, 0.01597927);
        float value44 = min(value43 * value43, 1.0);
        float product40 = value44 * value44;
        float sum47 = (factor8 * product40 - factor8) * factor8 + 1.0;
        float ratio3 = product40 / (sum47 * sum47 * 3.1415925);
        float product41 = value44 * 0.5;
        float sum48 = 1.0 - value44 * 0.5;
        float value45 = condition7 ? 0.25 / max(value10, factor7) : 0.25
            / ((value10 * sum48 + product41) * (factor7 * sum48 + product41) + 1.1755e-38);
        float value46 = exp2(dotProduct20 * (dotProduct20 * -5.55473 - 6.98316));
        float3 value47 = condition7 ? sum16 * lerp(power1, 1.0, value46) : (1.0 - power1 * sum16) * value46 + power1
            * sum16;
        float sum49 = sum46 * (dotProduct20 * dotProduct20) * 2.5 - 1.0;
        float product42 = value10 * (value10 * -5.55473 - 6.98316);
        float product43 = factor7 * (factor7 * -5.55473 - 6.98316);
        float value48 = condition7 ? 0.3183099 : (sum49 * exp2(product43) + 1.0) * (sum49 * exp2(product42) + 1.0)
            * 0.3183099;
        float sum50 = 1.0 - value11;
        float value53;
        float2 value54;

        if (condition2)
        {
            float factor9 = saturate(dot(direction2, g_sunLight.m_dir));
            float3 product44 = ratio * ratio;
            float3 product45 = value1 * product44;
            float product47, sum52, value49;
            float3 product51;

            if (TransmissionType == 2)
            {
                float sum51 = (1.0 - value1) * 0.2 + 0.8;
                float product46 = sum51 * sum51;

                product47 = product46 * product46;
                sum52 = (factor9 * product47 - factor9) * factor9 + 1.0;

                float sum53 = dotProduct19 * 0.5 + 0.5;
                float3 sum54 = 1.0 - product44 * value1;
                float3 product49 = sum54 * 4.0;

                product51 = (factor7 * sum54 + product45)
                    * (min(sum53 * sum53 + 0.75, 1.0) * product49 - product49 + 1.0);
            }
            else
            {
                value49 = factor9 * factor9;
            }

            if (TransmissionType == 2)
            {
                value49 = product47 / (sum52 * sum52 * 3.1415925);
            }

            float3 product48 = saturate(-dotProduct19) * (value49 * product45);
            float value51;

            if (TransmissionType == 1)
            {
                value51 = lerp(value1, 1.0, factor7);
            }
            else
            {
                value51 = product51.x;
            }

            float product53 = sum13 * (value51 - factor7);
            float value50;
            float3 product50, product52;

            if (TransmissionType == 1)
            {
                product50 = product48 * 0.47746485;
                product52 = product44 * 0.3183099;
                value50 = product50.x;
            }
            else
            {
                value50 = product48.x;
            }

            float value52;

            if (TransmissionType == 1)
            {
                value52 = product52.x;
            }
            else
            {
                value52 = 0.3183099;
            }

            value53 = (product53 + value50) * value52;

            if (TransmissionType == 1)
            {
                value54 = (product53 + product50.yz) * product52.yz;
            }
            else
            {
                value54 = (sum13 * (product51.yz - factor7) + product48.yz) * 0.3183099;
            }
        }
        else
        {
            value53 = 0.0;
            value54 = 0.0;
        }

        float3 sum55 = power * (factor7 * (value48 * sum50)) + factor7 * (value20 * (ratio3 * value45) * value47);
        float2 product54 = product39.yz * (value54 + sum55.yz) * value42;

        sum33 += product39.x * (value53 + sum55.x) * value42;
        sum34 += product54.x;
        sum35 += product54.y;
    }

    output.sv_target0 = float4(sum33 * sum32 + product22.x, sum34 * sum32 + product22.y, sum35 * sum32 + product22.z,
        g_alpha);

    return output;
}

VS_OUTPUT_1 fxo_entry3(VS_INPUT_1 input, uniform int ShadowAlgo)
{
    VS_OUTPUT_1 output;
    int3 value = int3(input.blendindices0 * 255.0);
    int4 value1 = value.xxyy + int4(1, 2, 1, 2);
    float sum = 1.0 - input.blendweight0.y - input.blendweight0.x;
    int2 value2 = value.z + int2(1, 2);
    float sum1 = dot(g_world[value.z], input.position0) * sum
        + (dot(g_world[value.x], input.position0) * input.blendweight0.x + dot(g_world[value.y], input.position0)
        * input.blendweight0.y);
    float sum2 = dot(g_world[value2.x], input.position0) * sum
        + (dot(g_world[value1.x], input.position0) * input.blendweight0.x + dot(g_world[value1.z], input.position0)
        * input.blendweight0.y);
    float sum3 = dot(g_world[value2.y], input.position0) * sum
        + (dot(g_world[value1.y], input.position0) * input.blendweight0.x + dot(g_world[value1.w], input.position0)
        * input.blendweight0.y);
    float4 transformed = mul(float4(float3(sum1, sum2, sum3), 1.0), g_viewProjMat);

    if (ShadowAlgo == 0)
    {
        output.sv_position0.z = g_shadowAlgoParams.x * transformed.w + transformed.z;
    }
    else
    {
        output.sv_position0.z = transformed.z;
    }

    output.sv_position0.xyw = transformed.xyw;
    output.texcoord0 = input.texcoord0;

    if (ShadowAlgo != 4)
    {
        output.texcoord1.xyz = 0.0;
    }
    else
    {
        output.texcoord1.xyz = mul(float4(float3(sum1, sum2, sum3), 1.0), g_asmIndexTexMat).xyz;
    }

    output.texcoord1.w = transformed.z;

    return output;
}

PS_OUTPUT fxo_entry4(VS_OUTPUT_1 input, uniform bool AlphaTestEnable, uniform int ShadowAlgo)
{
    PS_OUTPUT output;

    if (ShadowAlgo <= 1)
    {
        output.sv_target0 = input.texcoord1.w;
    }
    else if (ShadowAlgo == 2)
    {
        output.sv_target0 = 1.0;
    }
    else
    {
        output.sv_target0 = min(max(abs(ddy(input.texcoord1.w)), abs(ddx(input.texcoord1.w))), 1.0);
    }

    if (AlphaTestEnable)
    {
        float4 normalMapSample = tex2D(normalSmlSampler, input.texcoord0);

        if ((g_useNormalPackDXT1 ? normalMapSample.z : normalMapSample.x) - float(alphaReference) * 0.003921569
            - 1e-08 < 0.0)
        {
            discard;
        }
    }

    if (ShadowAlgo == 4)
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

technique ColorPostParticles < int renderType = 0; int channelType = 5; bool skinned = true; bool instanced = false; bool dualUV = false; >
{
    pass Pass0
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
            DepthFunc = GEQUAL;
            CullMode = (doubleSided) ? NONE : CCW;
            FillMode = SOLID;
            StencilFunc = DISABLE;
            StencilFail = KEEP;
            StencilDepthFail = KEEP;
            StencilPass = KEEP;
            StencilRef = 0;
            StencilMask = 0;
            StencilWriteMask = 0;
            ColorWriteMask0 = NONE;
            ColorWriteMask1 = NONE;
            ColorWriteMask2 = NONE;
            ColorWriteMask3 = NONE;
            ColorWriteMask4 = NONE;
            MultisampleEnable = false;
            AlphaToCoverage = false;
        };
        VertexShader = compile vs_4_0 fxo_entry0();
        PixelShader = compile ps_4_0 fxo_entry1(alphaTestEnable);
    }
    pass Pass1
    {
        RenderState = RenderState
        {
            BlendEnable = true;
            SrcBlend = SRC_ALPHA;
            DestBlend = INV_SRC_ALPHA;
            BlendOp = ADD;
            SrcBlendAlpha = SRC_ALPHA;
            DestBlendAlpha = INV_SRC_ALPHA;
            BlendOpAlpha = ADD;
            DepthAccess = READ;
            DepthBias = 0.0;
            SlopeScaledDepthBias = 0.0;
            DepthFunc = GEQUAL;
            CullMode = (doubleSided) ? NONE : CCW;
            FillMode = SOLID;
            StencilFunc = DISABLE;
            StencilFail = KEEP;
            StencilDepthFail = KEEP;
            StencilPass = KEEP;
            StencilRef = 0;
            StencilMask = 0;
            StencilWriteMask = 0;
            ColorWriteMask0 = RED | GREEN | BLUE;
            ColorWriteMask1 = ALL;
            ColorWriteMask2 = ALL;
            ColorWriteMask3 = ALL;
            ColorWriteMask4 = NONE;
            MultisampleEnable = false;
            AlphaToCoverage = false;
        };
        VertexShader = compile vs_4_0 fxo_entry0();
        PixelShader = compile ps_4_0 fxo_entry2(alphaTestEnable, g_cloudsShadowMode, g_shGridQuality, g_transmissionType);
    }
}

technique Shadow < int renderType = 1; int channelType = 0; bool skinned = true; bool instanced = false; bool dualUV = false; >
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
            SlopeScaledDepthBias = (g_useSlopeScaledDepthBias) ? 1.0 : 0.0;
            DepthFunc = LEQUAL;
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
        VertexShader = compile vs_4_0 fxo_entry3(g_shadowAlgo);
        PixelShader = compile ps_4_0 fxo_entry4(alphaTestEnable, g_shadowAlgo);
    }
}

