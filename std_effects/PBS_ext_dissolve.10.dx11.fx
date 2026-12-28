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

// --- loose global constants ($Globals) ---
int4 g_instancingParams : InstancingParams;
float2 g_FSQuadTCAdjust;
bool dynamicObject < bool exposed = true; string name = "Dynamic Object"; string desc = "Whether this material should be treated as part of a dynamic object or not"; string groupName = "Material Settings.Params"; >;
bool applyOverlay < string name = "Apply overlay material"; string groupName = "Material Settings.Params"; >;
float4x4 g_world : World;
float4x4 g_prevWorld : PrevWorld;
uint g_objectID : ObjectID;
bool g_enableDissolve < bool exposed = true; string name = "Enable Dissolve"; string groupName = "Dissolve"; string control = "Checkbox"; >;
float g_dissolveFactor < bool exposed = true; string name = "Factor"; string groupName = "Dissolve"; string control = "Slider"; float4 range = {0, 1, 0.001, 3}; >;
float g_dissolveEdgeThreshold < bool exposed = true; string name = "Edge Width"; string groupName = "Dissolve"; string control = "Slider"; float4 range = {-1, 1, 0.001, 3}; > = 0.1;
float g_dissolveGradientShift < bool exposed = true; string name = "Gradient Shift"; string groupName = "Dissolve"; string control = "Slider"; float4 range = {-1, 1, 0.001, 3}; >;
float g_dissolveUV1OffsetX < bool exposed = true; string name = "Phase Map Offset X"; string groupName = "Dissolve"; string control = "Slider"; float4 range = {0, 1, 0.001, 3}; >;
float g_dissolveUV1OffsetY < bool exposed = true; string name = "Phase Map Offset Y"; string groupName = "Dissolve"; string control = "Slider"; float4 range = {0, 1, 0.001, 3}; >;
float g_dissolveMapScale < bool exposed = true; string name = "Phase Map Scale"; string groupName = "Dissolve"; string control = "Slider"; float4 range = {0, 10, 0.001, 3}; > = 1.0;
float g_dissolveUV2OffsetX < bool exposed = true; string name = "Distortion Map Offset X"; string groupName = "Dissolve"; string control = "Slider"; float4 range = {0, 1, 0.001, 3}; >;
float g_dissolveUV2OffsetY < bool exposed = true; string name = "Distortion Map Offset Y"; string groupName = "Dissolve"; string control = "Slider"; float4 range = {0, 1, 0.001, 3}; >;
float g_dissolveMapScaleUV2 < bool exposed = true; string name = "Distortion Map Scale"; string groupName = "Dissolve"; string control = "Slider"; float4 range = {0, 10, 0.001, 3}; > = 1.0;
bool g_edgeGradient < bool exposed = true; string name = "Use Gradient Map"; string groupName = "Dissolve"; >;
bool g_use2ndNoiseMap < bool exposed = true; string name = "Use Distortion Map"; string groupName = "Dissolve"; >;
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

// --- selection variables ($Selection) ---
shared selection bool g_writeGBufferVelocity : WriteGBufferVelocity = false : [true, false];
shared selection int g_shadowAlgo : ShadowAlgo = 0 : [0, 1, 2, 3, 4];
shared selection int g_maxAnisotropy : MaxAnisotropy = 1 : [16, 8, 4, 2, 1];
shared selection int g_mipMapLodBias : MipMapLodBias = 0 : [0, 1, 2];
shared selection StateColorMask g_shadowColorWriteMask : ShadowColorWriteMask = ALL : [ALL, NONE];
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
selection bool ditherTestEnable < bool exposed = true; string name = "Enable"; string desc = "Whether dither test should be performed"; string groupName = "Dithering"; > = false : [true, false];
selection int g_vertexColorMode < bool exposed = true; string name = "Vertex color mode"; string desc = "Vertex color mode"; string groupName = "Material Settings.Shading"; string control = "ComboBox"; string values = "('Disabled',							   0);('Vertex animation deferred',			   1);('Height based alpha test',			   2);('Vertex AO',							   3);('Vertex animation forward and deferred', 4);"; > = 0 : [0, 1, 2, 3, 4];

shared Texture2D g_GBufferChannel0 : GBufferChannel0;
shared Texture2D g_GBufferChannel1 : GBufferChannel1;
shared Texture2D g_GBufferChannel2 : GBufferChannel2;
shared Texture2D g_GBufferChannel3 : GBufferChannel3;
shared Texture2D g_PMREM : PMREM;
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
Texture2D g_edgeGradMap < bool exposed = true; string name = "Edge Grad Map"; string groupName = "Dissolve"; string fileFilter = "*_GRAD.dds"; >;
Texture2D g_dissolveDetailMap < bool exposed = true; string name = "Phase Map"; string groupName = "Dissolve"; >;
Texture2D g_dissolveRegionsMap < bool exposed = true; string name = "Distortion Map"; string groupName = "Dissolve"; >;
Texture2D diffuseMap < bool exposed = true; string name = "Albedo Map"; string desc = "The albedo map for the material"; string groupName = "Texture Maps"; string fileFilter = "*_AM.png;*_AM.tga;*_AM.dds;*_BAM.dds"; >;
Texture2D normalMap < bool exposed = true; string name = "Normal Map"; string desc = "The normal map for the material"; string groupName = "Texture Maps"; string autoValue = "{diffuseMap}_ANM;{diffuseMap}_NM"; string fileFilter = "*_ANM.png;*_ANM.tga;*_ANM.dds;*_BANM.dds;*_NM.tga"; >;
Texture2D metallicGlossMap < bool exposed = true; string name = "Metallic and Gloss Map"; string desc = "The metallic and gloss map for the material"; string groupName = "Texture Maps"; string fileFilter = "*_GMM.png;*_GMM.tga;*_GMM.dds;*_BGMM.dds"; string autoValue = "{diffuseMap}_GMM"; >;

SamplerState SS_FILTER_AUTO_ADDRESS_WRAP_shared {
        AddressU = WRAP;
        AddressV = WRAP;
        AddressW = WRAP;
        MinFilter = ANISOTROPIC;
        MagFilter = LINEAR;
        MipFilter = LINEAR;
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
        MinFilter = ANISOTROPIC;
        MagFilter = LINEAR;
        MipFilter = LINEAR;
        MaxAnisotropy = g_maxAnisotropy;
        MipLODBias = (g_mipMapLodBias == 0) ? 0.0 : (g_mipMapLodBias == 1) ? -0.1 : -1.0;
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

sampler g_edgeGradMapSampler = sampler_state
{
    Texture = g_edgeGradMap;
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
    float4 sv_target1 : SV_Target1;
    float4 sv_target2 : SV_Target2;
    float4 sv_target3 : SV_Target3;
};

struct VS_OUTPUT_1
{
    float4 sv_position0 : SV_Position0;
};

struct PS_OUTPUT_1
{
    float4 sv_target0 : SV_Target0;
};

struct VS_OUTPUT_2
{
    float4 sv_position0 : SV_Position0;
    float2 texcoord0 : TEXCOORD0;
    float4 texcoord1 : TEXCOORD1;
};

struct VS_INPUT
{
    float4 position0 : POSITION0;
    uint normal0 : NORMAL0;
    uint tangent0 : TANGENT0;
    float2 texcoord0 : TEXCOORD0;
    float4 color0 : COLOR0;
};

struct VS_INPUT_1
{
    float4 position0 : POSITION0;
    uint normal0 : NORMAL0;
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
};

struct VS_INPUT_3
{
    float4 position0 : POSITION0;
    uint normal0 : NORMAL0;
    float2 texcoord0 : TEXCOORD0;
    float4 color0 : COLOR0;
    uint sv_instanceid0 : SV_InstanceID0;
};

VS_OUTPUT fxo_entry0(VS_INPUT input, uniform int VertexColorMode)
{
    VS_OUTPUT output;
    float sum = float(input.normal0 >> 16u & 255u) * 0.007874016 - 1.0;
    float sum1 = float(input.normal0 & 255u) * 0.007874016 - 1.0;
    float sum2 = float(input.normal0 >> 8u & 255u) * 0.007874016 - 1.0;
    float3 direction = normalize(mul(float3(sum1, sum2, sum), (float3x3)g_world));
    float sum10 = float(input.tangent0 & 255u) * 0.007874016 - 1.0;
    float sum11 = float(input.tangent0 >> 8u & 255u) * 0.007874016 - 1.0;
    float sum12 = float(input.tangent0 >> 16u & 255u) * 0.007874016 - 1.0;
    float sum13 = float(input.tangent0 >> 24u) * 0.007874016 - 1.0;
    float product5 = sum1 * sum12;
    float product6 = sum2 * sum10;
    float sum14 = sum2 * sum12 - sum * sum11;

    output.texcoord0 = input.texcoord0;
    output.texcoord1 = direction;
    output.texcoord2 = normalize(mul(float3(sum10, sum11, sum12), (float3x3)g_world));
    output.texcoord3 = normalize(mul(float3(sum13 * sum14, sum13 * (sum * sum10 - product5), sum13
        * (sum1 * sum11 - product6)), (float3x3)g_world));
    output.texcoord5.w = 0.0;
    output.texcoord7 = input.color0;

    float sum9;
    float2 sum8;
    float3 transformed1, value;
    float4 transformed2, transformed3;

    if (VertexColorMode == 1 || VertexColorMode == 4)
    {
        float3 transformed = mul(input.position0.xyz, (float3x3)g_world);
        float factor = saturate(1.0 - input.color0.z);
        float3 sum3 = normalize(transformed) * length(transformed) + g_world[3].xyz;
        float product = g_windParams.p1.x * 0.05;
        float sum4 = dot(g_world[3].xyz, float3(1.0, 1.0, 1.0)) + input.color0.y;
        float dotProduct = dot(sum3, sum4.xxx);
        float2 sum5 = frac((frac((dotProduct + g_time.x) * float2(1.975, 0.793)) * 2.0 - 1.0) * product + 0.5) * 2.0
            - 1.0;
        float2 sum6 = frac((frac((sum4 + g_time.x) * float2(0.375, 0.193)) * 2.0 - 1.0) * product + 0.5) * 2.0 - 1.0;
        float2 product1 = (3.0 - abs(sum5) * 2.0) * (abs(sum5) * abs(sum5));
        float2 product2 = (3.0 - abs(sum6) * 2.0) * (abs(sum6) * abs(sum6));
        float3 product3 = direction * (input.color0.x * g_vertexAnimationParams.y);
        float3 sum7 = (product1.y + product1.x) * product3 + sum3;
        float product4 = factor * (product2.y + product2.x);

        sum9 = product4 * g_vertexAnimationParams.x + sum7.y;
        sum8 = product4 * g_windParams.p0.xy * g_vertexAnimationParams.x + sum7.xz;
        transformed3 = mul(float4(float3(sum8.x, sum9, sum8.y), 1.0), g_jitteredViewProjMat);

        if (g_writeGBufferVelocityBranch)
        {
            float3 transformed4 = mul(input.position0.xyz, (float3x3)g_prevWorld);
            float3 sum15 = normalize(transformed4) * length(transformed4) + g_prevWorld[3].xyz;
            float sum16 = dot(g_prevWorld[3].xyz, float3(1.0, 1.0, 1.0)) + input.color0.y;
            float dotProduct1 = dot(sum15, sum16.xxx);
            float2 sum17 = frac((frac((dotProduct1 + g_time.y) * float2(1.975, 0.793)) * 2.0 - 1.0) * product + 0.5)
                * 2.0 - 1.0;
            float2 sum18 = frac((frac((sum16 + g_time.y) * float2(0.375, 0.193)) * 2.0 - 1.0) * product + 0.5) * 2.0
                - 1.0;
            float2 product7 = (3.0 - abs(sum17) * 2.0) * (abs(sum17) * abs(sum17));
            float2 product8 = (3.0 - abs(sum18) * 2.0) * (abs(sum18) * abs(sum18));
            float3 sum19 = (product7.y + product7.x) * product3 + sum15;
            float product9 = factor * (product8.y + product8.x);
            float2 sum20 = g_windParams.p0.xy * product9 * g_vertexAnimationParams.x + sum19.xz;

            value = mul(float4(float3(sum20.x, product9 * g_vertexAnimationParams.x + sum19.y, sum20.y), 1.0),
                g_reprojectionMat).xyw;
        }
        else
        {
            value = 0.0;
        }
    }
    else
    {
        transformed1 = mul(float4(input.position0.xyz, 1.0), g_world).xyz;
        transformed2 = mul(float4(transformed1, 1.0), g_jitteredViewProjMat);
        output.sv_position0 = transformed2;
    }

    if (VertexColorMode == 1 || VertexColorMode == 4)
    {
        output.sv_position0 = transformed3;
        output.texcoord4 = float4(sum8.x, sum9, sum8.y, transformed3.w);
    }
    else
    {
        output.texcoord4 = float4(transformed1, transformed2.w);
        output.texcoord5.xyz = g_writeGBufferVelocityBranch
            ? mul(float4(mul(float4(input.position0.xyz, 1.0), g_prevWorld).xyz, 1.0), g_reprojectionMat).xyw : 0.0;
    }

    if (VertexColorMode == 1 || VertexColorMode == 4)
    {
        output.texcoord5.xyz = value;
    }

    return output;
}

PS_OUTPUT fxo_entry1(VS_OUTPUT input, bool input8 : SV_IsFrontFace, uniform bool AlphaTestEnable,
    uniform bool DitherTestEnable, uniform int VertexColorMode, uniform bool WriteGBufferVelocity)
{
    PS_OUTPUT output;
    float4 normalMapSample = tex2D(normalSmlSampler, input.texcoord0);
    float4 metallicGlossMapSample = tex2D(metallicGlossSmlSampler, input.texcoord0);
    float4 diffuseMapSample = tex2D(albedoSmlSampler, input.texcoord0);
    float3 value1 = g_enableAO ? metallicGlossMapSample.xyz : float3(1.0, metallicGlossMapSample.xy);
    float value2;

    if (VertexColorMode != 3)
    {
        value2 = value1.x;
    }
    else
    {
        value2 = min(value1.x, input.texcoord7.w);
    }

    float sum = (g_useNormalPackDXT1 ? normalMapSample.x : normalMapSample.w) * 2.0 - 1.0;
    float sum1 = normalMapSample.y * 2.0 - 1.0;
    float value3 = sqrt(1.0 - min(dot(float2(sum, sum1), float2(sum, sum1)), 1.0));
    float value4 = input8 ? 1.0 : -1.0;
    float3 blended = lerp(diffuseMapSample.xyz, g_tintColor.xyz, (g_useTintColor ? 1.0 : 0.0)
        * (1.0 - diffuseMapSample.w));

    if (0.0 < g_albedoParams.baseColor.w)
    {
        float3 sum2 = blended - 0.5;

        blended = lerp(g_albedoParams.baseColor.xyz,
            lerp(g_albedoParams.params.y * sum2 + 0.5, blended, min(abs(sum2 * 2.0), 1.0)), g_albedoParams.params.x);
    }

    float2 value5 = dynamicObject ? float2(5.0, 133.0) : float2(4.0, 132.0);
    float value6 = applyOverlay ? value5.y : value5.x;
    float value7 = g_enableTerrainBlending ? value6 + 64.0 : value6;

    output.sv_target0 = float4(value1.zy, g_enableTransmission ? metallicGlossMapSample.z : 0.0,
        ((g_applyScreenSpaceMorphing ? 0.0 < input.texcoord5.w : false) ? value7 + 32.0 : value7) * 0.003921569);

    if (WriteGBufferVelocity)
    {
        output.sv_target3.xy = input.sv_position0.xy * g_TAAParams.zw - input.texcoord5.xy / input.texcoord5.z;
    }
    else
    {
        output.sv_target3.xy = 0.0;
    }

    output.sv_target3.zw = 0.0;
    output.sv_target1 = float4(normalize(value3 * (value4 * input.texcoord1)
        + (sum * input.texcoord2 + sum1 * input.texcoord3)) * 0.5 + 0.5, 1.0 - value2);

    if (DitherTestEnable)
    {
        uint2 value = uint2(input.sv_position0.xy);

        if (g_ditherCoeff * g_ditherMultiplier * 0.01 - g_ditherMap.Load(int3(int2(value & 7u), 0)).x - 0.0001 < 0.0)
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

    if (AlphaTestEnable)
    {
        if ((g_useNormalPackDXT1 ? normalMapSample.z : normalMapSample.x) - float(alphaReference) * 0.003921569
            - 1e-08 < 0.0)
        {
            discard;
        }
    }

    if (g_enableDissolve)
    {
        float dissolveRegionsMapX;

        if (g_use2ndNoiseMap)
        {
            dissolveRegionsMapX = g_dissolveRegionsMap.Sample(SS_FILTER_AUTO_ADDRESS_WRAP_shared,
                float2((input.texcoord0.x + g_dissolveUV2OffsetX) * g_dissolveMapScaleUV2,
                (input.texcoord0.y + g_dissolveUV2OffsetY) * g_dissolveMapScaleUV2)).x;
        }
        else
        {
            dissolveRegionsMapX = 1.0;
        }

        float sum3 = g_dissolveDetailMap.Sample(SS_FILTER_AUTO_ADDRESS_WRAP_shared,
            float2((input.texcoord0.x + g_dissolveUV1OffsetX) * g_dissolveMapScale,
            (input.texcoord0.y + g_dissolveUV1OffsetY) * g_dissolveMapScale)).x + g_dissolveFactor;

        if (1.0 - (sum3 - dissolveRegionsMapX * g_dissolveEdgeThreshold) < 0.0)
        {
            discard;
        }

        if (g_edgeGradient)
        {
            float4 edgeGradMapSample = tex2Dlod(g_edgeGradMapSampler,
                float4(float2(sum3 + g_dissolveGradientShift, 0.5), 0.0, 0.0));

            blended = pow(lerp(pow(blended, g_gammaCorrection.x), pow(edgeGradMapSample.xyz, g_gammaCorrection.x),
                edgeGradMapSample.w), g_gammaCorrection.y);
        }
    }

    output.sv_target2 = float4(blended, 0.0);

    return output;
}

VS_OUTPUT fxo_entry2(VS_INPUT_1 input, uniform int VertexColorMode)
{
    VS_OUTPUT output;
    int value = int(input.sv_instanceid0) * g_instancingParams.x;
    int value1 = value + g_instancingParams.y;
    int3 value2 = value1 + int3(1, 2, 3);
    float4 instancingStreamSample = g_instancingStream.Load(value1);
    float4 instancingStreamSample1 = g_instancingStream.Load(value2.x);
    float4 instancingStreamSample2 = g_instancingStream.Load(value2.y);
    float4 instancingStreamSample3 = g_instancingStream.Load(value2.z);
    float3 sum = input.position0.z * instancingStreamSample2.xyz
        + (input.position0.x * instancingStreamSample.xyz + instancingStreamSample1.xyz * input.position0.y);
    float sum2 = float(input.normal0 >> 16u & 255u) * 0.007874016 - 1.0;
    float sum3 = float(input.normal0 & 255u) * 0.007874016 - 1.0;
    float sum4 = float(input.normal0 >> 8u & 255u) * 0.007874016 - 1.0;
    float3 direction = normalize(sum2 * instancingStreamSample2.xyz
        + (sum3 * instancingStreamSample.xyz + instancingStreamSample1.xyz * sum4));
    float sum12 = float(input.tangent0 & 255u) * 0.007874016 - 1.0;
    float sum13 = float(input.tangent0 >> 8u & 255u) * 0.007874016 - 1.0;
    float sum14 = float(input.tangent0 >> 16u & 255u) * 0.007874016 - 1.0;
    float sum15 = float(input.tangent0 >> 24u) * 0.007874016 - 1.0;
    float sum16 = sum4 * sum14 - sum2 * sum13;
    float sum17 = sum2 * sum12 - sum3 * sum14;
    float sum18 = sum3 * sum13 - sum4 * sum12;

    output.texcoord0 = input.texcoord0;
    output.texcoord1 = direction;
    output.texcoord2 = normalize(sum14 * instancingStreamSample2.xyz
        + (sum12 * instancingStreamSample.xyz + instancingStreamSample1.xyz * sum13));
    output.texcoord3 = normalize(sum15 * sum18 * instancingStreamSample2.xyz
        + (sum15 * sum16 * instancingStreamSample.xyz + instancingStreamSample1.xyz * (sum15 * sum17)));
    output.texcoord5.w = instancingStreamSample3.w == 0.5 ? 1.0 : 0.0;
    output.texcoord7 = input.color0;

    float sum11;
    float2 sum10;
    float3 sum1, value5;
    float4 transformed, transformed1, instancingStreamSample8, instancingStreamSample9, instancingStreamSample10,
        instancingStreamSample11;

    if (VertexColorMode == 0 || VertexColorMode == 2 || VertexColorMode == 3)
    {
        sum1 = instancingStreamSample3.xyz + sum;
        transformed = mul(float4(sum1, 1.0), g_jitteredViewProjMat);

        int value6 = value + ((g_instancingParams.z << 2) + g_instancingParams.y);

        instancingStreamSample8 = g_instancingStream.Load(value6);

        int3 value7 = value6 + int3(1, 2, 3);

        instancingStreamSample9 = g_instancingStream.Load(value7.x);
        instancingStreamSample10 = g_instancingStream.Load(value7.y);
        instancingStreamSample11 = g_instancingStream.Load(value7.z);
    }
    else
    {
        float factor = saturate(1.0 - input.color0.z);
        float3 sum5 = normalize(sum) * length(sum) + instancingStreamSample3.xyz;
        float product = g_windParams.p1.x * 0.05;
        float sum6 = dot(instancingStreamSample3.xyz, float3(1.0, 1.0, 1.0)) + input.color0.y;
        float dotProduct = dot(sum5, sum6.xxx);
        float2 sum7 = frac((frac((dotProduct + g_time.x) * float2(1.975, 0.793)) * 2.0 - 1.0) * product + 0.5) * 2.0
            - 1.0;
        float2 sum8 = frac((frac((sum6 + g_time.x) * float2(0.375, 0.193)) * 2.0 - 1.0) * product + 0.5) * 2.0 - 1.0;
        float2 product1 = (3.0 - abs(sum7) * 2.0) * (abs(sum7) * abs(sum7));
        float2 product2 = (3.0 - abs(sum8) * 2.0) * (abs(sum8) * abs(sum8));
        float3 product3 = direction * (input.color0.x * g_vertexAnimationParams.y);
        float3 sum9 = (product1.y + product1.x) * product3 + sum5;
        float product4 = factor * (product2.y + product2.x);

        sum11 = product4 * g_vertexAnimationParams.x + sum9.y;
        sum10 = product4 * g_windParams.p0.xy * g_vertexAnimationParams.x + sum9.xz;
        transformed1 = mul(float4(float3(sum10.x, sum11, sum10.y), 1.0), g_jitteredViewProjMat);

        if (g_writeGBufferVelocityBranch)
        {
            int value3 = value + ((g_instancingParams.z << 2) + g_instancingParams.y);
            float4 instancingStreamSample4 = g_instancingStream.Load(value3);
            int3 value4 = value3 + int3(1, 2, 3);
            float4 instancingStreamSample5 = g_instancingStream.Load(value4.x);
            float4 instancingStreamSample6 = g_instancingStream.Load(value4.y);
            float4 instancingStreamSample7 = g_instancingStream.Load(value4.z);
            float sum19 = dot(float4(input.position0.xyz, 1.0),
                float4(instancingStreamSample4.x, instancingStreamSample5.x, instancingStreamSample6.x,
                instancingStreamSample7.x)) - instancingStreamSample7.x;
            float sum20 = dot(float4(input.position0.xyz, 1.0),
                float4(instancingStreamSample4.y, instancingStreamSample5.y, instancingStreamSample6.y,
                instancingStreamSample7.y)) - instancingStreamSample7.y;
            float sum21 = dot(float4(input.position0.xyz, 1.0),
                float4(instancingStreamSample4.z, instancingStreamSample5.z, instancingStreamSample6.z,
                instancingStreamSample7.z)) - instancingStreamSample7.z;
            float3 sum22 = normalize(float3(sum19, sum20, sum21)) * length(float3(sum19, sum20, sum21))
                + instancingStreamSample7.xyz;
            float sum23 = dot(instancingStreamSample7.xyz, float3(1.0, 1.0, 1.0)) + input.color0.y;
            float dotProduct1 = dot(sum22, sum23.xxx);
            float2 sum24 = frac((frac((dotProduct1 + g_time.y) * float2(1.975, 0.793)) * 2.0 - 1.0) * product + 0.5)
                * 2.0 - 1.0;
            float2 sum25 = frac((frac((sum23 + g_time.y) * float2(0.375, 0.193)) * 2.0 - 1.0) * product + 0.5) * 2.0
                - 1.0;
            float2 product5 = (3.0 - abs(sum24) * 2.0) * (abs(sum24) * abs(sum24));
            float2 product6 = (3.0 - abs(sum25) * 2.0) * (abs(sum25) * abs(sum25));
            float3 sum26 = (product5.y + product5.x) * product3 + sum22;
            float product7 = factor * (product6.y + product6.x);
            float2 sum27 = g_windParams.p0.xy * product7 * g_vertexAnimationParams.x + sum26.xz;

            value5 = mul(float4(float3(sum27.x, product7 * g_vertexAnimationParams.x + sum26.y, sum27.y), 1.0),
                g_reprojectionMat).xyw;
        }
        else
        {
            value5 = 0.0;
        }

        output.sv_position0 = transformed1;
    }

    if (VertexColorMode == 0 || VertexColorMode == 2 || VertexColorMode == 3)
    {
        output.sv_position0 = transformed;
        output.texcoord4 = float4(sum1, transformed.w);
    }
    else
    {
        output.texcoord4 = float4(sum10.x, sum11, sum10.y, transformed1.w);
        output.texcoord5.xyz = value5;
    }

    if (VertexColorMode == 0 || VertexColorMode == 2 || VertexColorMode == 3)
    {
        output.texcoord5.xyz = g_writeGBufferVelocityBranch
            ? mul(float4(float3(dot(float4(input.position0.xyz, 1.0),
            float4(instancingStreamSample8.x, instancingStreamSample9.x, instancingStreamSample10.x,
            instancingStreamSample11.x)),
            dot(float4(input.position0.xyz, 1.0),
            float4(instancingStreamSample8.y, instancingStreamSample9.y, instancingStreamSample10.y,
            instancingStreamSample11.y)),
            dot(float4(input.position0.xyz, 1.0),
            float4(instancingStreamSample8.z, instancingStreamSample9.z, instancingStreamSample10.z,
            instancingStreamSample11.z))), 1.0), g_reprojectionMat).xyw : 0.0;
    }

    return output;
}

VS_OUTPUT_1 fxo_entry3(VS_INPUT input, uniform int VertexColorMode)
{
    VS_OUTPUT_1 output;

    if (VertexColorMode == 1 || VertexColorMode == 4)
    {
        float value = float(input.normal0 >> 16u & 255u);
        float sum = float(input.normal0 & 255u) * 0.007874016 - 1.0;
        float sum1 = float(input.normal0 >> 8u & 255u) * 0.007874016 - 1.0;
        float3 transformed = mul(input.position0.xyz, (float3x3)g_world);
        float3 sum2 = normalize(transformed) * length(transformed) + g_world[3].xyz;
        float sum3 = dot(g_world[3].xyz, float3(1.0, 1.0, 1.0)) + input.color0.y;
        float dotProduct = dot(sum2, sum3.xxx);
        float product = g_windParams.p1.x * 0.05;
        float2 sum4 = frac((frac((dotProduct + g_time.x) * float2(1.975, 0.793)) * 2.0 - 1.0) * product + 0.5) * 2.0
            - 1.0;
        float2 sum5 = frac((frac((sum3 + g_time.x) * float2(0.375, 0.193)) * 2.0 - 1.0) * product + 0.5) * 2.0 - 1.0;
        float2 product1 = (3.0 - abs(sum4) * 2.0) * (abs(sum4) * abs(sum4));
        float2 product2 = (3.0 - abs(sum5) * 2.0) * (abs(sum5) * abs(sum5));
        float3 sum6 = (product1.y + product1.x)
            * (normalize(mul(float3(sum, sum1, value * 0.007874016 - 1.0), (float3x3)g_world))
            * (input.color0.x * g_vertexAnimationParams.y)) + sum2;
        float product3 = saturate(1.0 - input.color0.z) * (product2.y + product2.x);
        float2 sum7 = product3 * g_windParams.p0.xy * g_vertexAnimationParams.x + sum6.xz;

        output.sv_position0 = mul(float4(float3(sum7.x, product3 * g_vertexAnimationParams.x + sum6.y, sum7.y), 1.0),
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

    output.texcoord0 = input.texcoord0;

    float sum8;
    float2 value1, sum7;
    float3 transformed2;
    float4 transformed1, transformed3;

    if (VertexColorMode == 1 || VertexColorMode == 4)
    {
        float value = float(input.normal0 >> 16u & 255u);
        float sum = float(input.normal0 & 255u) * 0.007874016 - 1.0;
        float sum1 = float(input.normal0 >> 8u & 255u) * 0.007874016 - 1.0;
        float3 transformed = mul(input.position0.xyz, (float3x3)g_world);
        float3 sum2 = normalize(transformed) * length(transformed) + g_world[3].xyz;
        float sum3 = dot(g_world[3].xyz, float3(1.0, 1.0, 1.0)) + input.color0.y;
        float dotProduct = dot(sum2, sum3.xxx);
        float product = g_windParams.p1.x * 0.05;
        float2 sum4 = frac((frac((dotProduct + g_time.x) * float2(1.975, 0.793)) * 2.0 - 1.0) * product + 0.5) * 2.0
            - 1.0;
        float2 sum5 = frac((frac((sum3 + g_time.x) * float2(0.375, 0.193)) * 2.0 - 1.0) * product + 0.5) * 2.0 - 1.0;
        float2 product1 = (3.0 - abs(sum4) * 2.0) * (abs(sum4) * abs(sum4));
        float2 product2 = (3.0 - abs(sum5) * 2.0) * (abs(sum5) * abs(sum5));
        float3 sum6 = (product1.y + product1.x)
            * (normalize(mul(float3(sum, sum1, value * 0.007874016 - 1.0), (float3x3)g_world))
            * (input.color0.x * g_vertexAnimationParams.y)) + sum2;
        float product3 = saturate(1.0 - input.color0.z) * (product2.y + product2.x);

        sum8 = product3 * g_vertexAnimationParams.x + sum6.y;
        sum7 = product3 * g_windParams.p0.xy * g_vertexAnimationParams.x + sum6.xz;
        transformed1 = mul(float4(float3(sum7.x, sum8, sum7.y), 1.0), g_viewProjMat);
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

        output.sv_position0.z = g_shadowAlgoParams.x * value1.y + value1.x;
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

    if (ShadowAlgo != 4)
    {
        output.texcoord1.xyz = 0.0;
    }
    else if (VertexColorMode == 0 || VertexColorMode == 2 || VertexColorMode == 3)
    {
        output.texcoord1.xyz = mul(float4(transformed2, 1.0), g_asmIndexTexMat).xyz;
    }
    else
    {
        output.texcoord1.xyz = mul(float4(float3(sum7.x, sum8, sum7.y), 1.0), g_asmIndexTexMat).xyz;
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

PS_OUTPUT_1 fxo_entry6(VS_OUTPUT_2 input, uniform bool AlphaTestEnable, uniform bool DitherTestEnable,
    uniform int ShadowAlgo)
{
    PS_OUTPUT_1 output;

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

    if (DitherTestEnable)
    {
        uint2 value = uint2(input.sv_position0.xy);

        if (g_ditherCoeff * g_ditherMultiplier * 0.01 - g_ditherMap.Load(int3(int2(value & 7u), 0)).x - 0.0001 < 0.0)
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

VS_OUTPUT_2 fxo_entry7(VS_INPUT_3 input, uniform int ShadowAlgo, uniform int VertexColorMode)
{
    VS_OUTPUT_2 output;
    int value = int(input.sv_instanceid0) * g_instancingParams.x + g_instancingParams.y;
    float4 instancingStreamSample = g_instancingStream.Load(value);
    int3 value1 = value + int3(1, 2, 3);
    float4 instancingStreamSample1 = g_instancingStream.Load(value1.x);
    float4 instancingStreamSample2 = g_instancingStream.Load(value1.y);
    float4 instancingStreamSample3 = g_instancingStream.Load(value1.z);
    float dotProduct = dot(float4(input.position0.xyz, 1.0),
        float4(instancingStreamSample.y, instancingStreamSample1.y, instancingStreamSample2.y,
        instancingStreamSample3.y));
    float dotProduct1 = dot(float4(input.position0.xyz, 1.0),
        float4(instancingStreamSample.z, instancingStreamSample1.z, instancingStreamSample2.z,
        instancingStreamSample3.z));
    float dotProduct2 = dot(float4(input.position0.xyz, 1.0),
        float4(instancingStreamSample.x, instancingStreamSample1.x, instancingStreamSample2.x,
        instancingStreamSample3.x));

    output.texcoord0 = input.texcoord0;

    float sum11;
    float2 value2, sum10;
    float4 transformed, transformed1;

    if (VertexColorMode == 1 || VertexColorMode == 4)
    {
        float sum = dotProduct - instancingStreamSample3.y;
        float sum1 = dotProduct1 - instancingStreamSample3.z;
        float sum2 = dot(instancingStreamSample3.xyz, float3(1.0, 1.0, 1.0)) + input.color0.y;
        float product = g_windParams.p1.x * 0.05;
        float2 sum3 = frac((frac((sum2 + g_time.x) * float2(0.375, 0.193)) * 2.0 - 1.0) * product + 0.5) * 2.0 - 1.0;
        float2 product1 = (3.0 - abs(sum3) * 2.0) * (abs(sum3) * abs(sum3));
        float sum4 = float(input.normal0 & 255u) * 0.007874016 - 1.0;
        float sum5 = float(input.normal0 >> 16u & 255u) * 0.007874016 - 1.0;
        float3 product2 = instancingStreamSample1.xyz * (float(input.normal0 >> 8u & 255u) * 0.007874016 - 1.0);
        float product3 = (product1.y + product1.x) * saturate(1.0 - input.color0.z);
        float sum6 = dotProduct2 - instancingStreamSample3.x;
        float3 sum7 = normalize(float3(sum6, sum, sum1)) * length(float3(sum6, sum, sum1))
            + instancingStreamSample3.xyz;
        float dotProduct3 = dot(sum7, sum2.xxx);
        float2 sum8 = frac((frac((dotProduct3 + g_time.x) * float2(1.975, 0.793)) * 2.0 - 1.0) * product + 0.5) * 2.0
            - 1.0;
        float2 product4 = (3.0 - abs(sum8) * 2.0) * (abs(sum8) * abs(sum8));
        float3 sum9 = (product4.y + product4.x)
            * (normalize(sum5 * instancingStreamSample2.xyz + (sum4 * instancingStreamSample.xyz + product2))
            * (input.color0.x * g_vertexAnimationParams.y)) + sum7;

        sum11 = product3 * g_vertexAnimationParams.x + sum9.y;
        sum10 = product3 * g_windParams.p0.xy * g_vertexAnimationParams.x + sum9.xz;
        transformed = mul(float4(float3(sum10.x, sum11, sum10.y), 1.0), g_viewProjMat);
    }
    else
    {
        transformed1 = mul(float4(float3(dotProduct2, dotProduct, dotProduct1), 1.0), g_viewProjMat);

        if (ShadowAlgo == 0)
        {
            value2 = transformed1.zw;
        }
    }

    if (ShadowAlgo == 0)
    {
        if (VertexColorMode == 1 || VertexColorMode == 4)
        {
            value2 = transformed.zw;
        }

        output.sv_position0.z = g_shadowAlgoParams.x * value2.y + value2.x;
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

    if (ShadowAlgo != 4)
    {
        output.texcoord1.xyz = 0.0;
    }
    else if (VertexColorMode == 0 || VertexColorMode == 2 || VertexColorMode == 3)
    {
        output.texcoord1.xyz = mul(float4(float3(dotProduct2, dotProduct, dotProduct1), 1.0), g_asmIndexTexMat).xyz;
    }
    else
    {
        output.texcoord1.xyz = mul(float4(float3(sum10.x, sum11, sum10.y), 1.0), g_asmIndexTexMat).xyz;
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
            DepthFunc = GEQUAL;
            CullMode = (doubleSided) ? NONE : CCW;
            FillMode = SOLID;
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
        VertexShader = compile vs_4_0 fxo_entry0(g_vertexColorMode);
        PixelShader = compile ps_4_0 fxo_entry1(alphaTestEnable, ditherTestEnable, g_vertexColorMode, g_writeGBufferVelocity);
    }
}

technique ColorInstanced < int renderType = 0; int channelType = 0; bool skinned = false; bool instanced = true; bool dualUV = false; >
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
            DepthFunc = GEQUAL;
            CullMode = (doubleSided) ? NONE : CCW;
            FillMode = SOLID;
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
        VertexShader = compile vs_4_0 fxo_entry2(g_vertexColorMode);
        PixelShader = compile ps_4_0 fxo_entry1(alphaTestEnable, ditherTestEnable, g_vertexColorMode, g_writeGBufferVelocity);
    }
}

technique EdgeDrawer < int renderType = 3; int channelType = 0; bool skinned = false; bool instanced = false; bool dualUV = false; >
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
            DepthAccess = (g_edgeDrawerModelDrawMode == 0) ? READ_WRITE : READ;
            DepthBias = (g_edgeDrawerModelDrawMode == 2) ? 0.002 : 0.0;
            SlopeScaledDepthBias = 0.0;
            DepthFunc = (g_edgeDrawerModelDrawMode == 0 || g_edgeDrawerModelDrawMode == 3) ? GREATER : LESS;
            CullMode = NONE;
            FillMode = SOLID;
            StencilFunc = ALWAYS;
            StencilFail = KEEP;
            StencilDepthFail = KEEP;
            StencilPass = REPLACE;
            StencilRef = 7;
            StencilMask = 7;
            StencilWriteMask = 7;
            ColorWriteMask0 = RED;
            ColorWriteMask1 = ALL;
            ColorWriteMask2 = ALL;
            ColorWriteMask3 = ALL;
            ColorWriteMask4 = NONE;
            MultisampleEnable = false;
            AlphaToCoverage = false;
        };
        VertexShader = compile vs_4_0 fxo_entry3(g_vertexColorMode);
        PixelShader = compile ps_4_0 fxo_entry4();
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
        VertexShader = compile vs_4_0 fxo_entry5(g_shadowAlgo, g_vertexColorMode);
        PixelShader = compile ps_4_0 fxo_entry6(alphaTestEnable, ditherTestEnable, g_shadowAlgo);
    }
}

technique ShadowInstanced < int renderType = 1; int channelType = 0; bool skinned = false; bool instanced = true; bool dualUV = false; >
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
        VertexShader = compile vs_4_0 fxo_entry7(g_shadowAlgo, g_vertexColorMode);
        PixelShader = compile ps_4_0 fxo_entry6(alphaTestEnable, ditherTestEnable, g_shadowAlgo);
    }
}

