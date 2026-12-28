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
float4 g_albedoConversions < bool exposed = true; string name = "Albedo conversion params"; string desc = "To convert albedo"; string groupName = "Material Settings.Conversion Params"; float4 range = {0, 10, 0.001, 3}; > = float4(0.05, 0.95, 0.7, 0.3);
float4 g_glossConversions < bool exposed = true; string name = "Gloss conversion params"; string desc = "To convert gloss"; string groupName = "Material Settings.Conversion Params"; float4 range = {0, 10, 0.001, 3}; > = float4(0.05, 0.75, 0.5, 2.0);
float4 g_metallicConversions < bool exposed = true; string name = "Metallic conversion params"; string desc = "To convert metallic"; string groupName = "Material Settings.Conversion Params"; float4 range = {0, 10, 0.001, 3}; > = float4(0.02, 0.6, 2.0, 1.5);
bool g_gpuVfxAccessPong;
float4 g_frustumPlanesMain[6];
uint g_myVfxID;
float g_timeMult;
float g_emitterLifetimeNormalized;
float4 g_nearFarPlane;
float4x4 g_worldMatrix;
float4x4 g_invWorldMatrix;
float2 g_minMaxLifetime;
float g_lodFactor;
uint g_maxParticleCount;
float g_modelRadius;
float4 g_cloudsShadowParams < bool exposed = true; > = float4(1.0, 0.0, 0.0, 0.0);
float4x4 g_cloudsShadowProjMat0 < bool exposed = true; >;
float4x4 g_cloudsShadowProjMat1 < bool exposed = true; >;
float4 g_colorRTDRRParams;
float g_color_multiplier : COLOR_MULTIPLIER = 1.0;
float g_aspect_ratio : USER_ASPECT_RATIO = 0.75;
int g_passMask = 16777215;
float mvEps = 1e-05;
int alphaReference < bool exposed = true; string name = "Reference Value"; string desc = "The alpha value cut-off value"; string groupName = "Material Settings.Alpha Test"; float4 range = {0, 255, 1, 0}; >;
float4 g_mul_color < bool exposed = true; string name = "Color"; string desc = "Color for mesh particles, particle system overrides this parameter in code"; string control = "ColorPicker"; string alphaMode = "Alpha"; > = float4(1.0, 1.0, 1.0, 1.0);
float4 g_lighting_params < bool exposed = true; string name = "Lighting params"; string desc = "Lighting parameters for mesh particles, particle system overrides this parameter in code"; > = float4(0.0, 0.0, 0.0, 1.0);
float4 g_fadeParams < bool exposed = true; string name = "Fade params"; string desc = "Fade parameters for mesh particles, particle system overrides this parameter in code"; > = float4(0.0, 0.0, 0.0, 1.0);

// --- selection variables ($Selection) ---
shared selection bool g_writeGBufferVelocity : WriteGBufferVelocity = false : [true, false];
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
selection int g_offscreenMode = 0 : [0, 1, 2];
selection int g_particleQuality = 4 : [5, 0, 1, 2, 3, 4];
selection int g_particleTransparencyMode = 0 : [0, 1];
selection int g_particleDebugMode = 0 : [0, 1, 2, 3, 4];
selection bool g_tracer = false : [false, true];
selection bool g_isScreenSpace = false : [false, true];
selection bool alphaTestEnable < bool exposed = true; string name = "Enable"; string desc = "Whether an alpha test should be performed"; string groupName = "Material Settings.Alpha Test"; > = false : [true, false];
selection bool g_meshParticlesZWriteEnable < bool exposed = true; string name = "Mesh particles ZWRITEENABLE"; string desc = "Enables mesh particles to write into Z-buffer"; > = false : [true, false];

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
StructuredBuffer g_gpuVfxParticlesSRV;
Buffer g_gpuVfxPerVfxCountersSRV;
Buffer g_particlesIndirectionPerVfxSRV;
Texture2D g_timelines;
Texture2D g_depthTex;
Texture2D g_normalMapBuffer;
Buffer g_gpuVfxMeshInstancingBuffer;
Texture2D g_cloudsShadowMap0 < bool exposed = true; >;
Texture2D g_cloudsShadowMap1 < bool exposed = true; >;
Texture2D g_particlesScalerRT;
Texture2D g_particlesOverdrawRT;
Texture2D g_colorRT;
Buffer g_particlesContours;
Texture2D g_primaryParticleAtlas;
Texture2D g_lightmapsParticleAtlas;
Texture2D diffuseMap < bool exposed = true; string name = "Albedo Map"; string desc = "The albedo map for the material"; string groupName = "Texture Maps"; string fileFilter = "*_AM.png;*_AM.tga;*_AM.dds;*_BAM.dds"; >;
Texture2D pbsMap < bool exposed = true; string name = "PBS Map"; string desc = "R - Gloss, G - Metallic, B - Normal Y, A - Normal X"; string groupName = "Texture Maps"; >;
RWBuffer g_gpuVfxGlobalCountersUAV;
RWBuffer g_gpuVfxDeadIndirectionUAV;
RWStructuredBuffer g_gpuVfxParticlesUAV;
RWBuffer g_gpuVfxParticlesIndirectionUAV;
RWBuffer g_indirectionCommandDrawMeshUAV;
RWBuffer g_meshTransformInstancesUAV;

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
sampler diffuseSampler = sampler_state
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

sampler pbsSmlSampler = sampler_state
{
    Texture = pbsMap;
    SamplerState = SamplerState {
        AddressU = (texAddressMode == 1) ? WRAP : (texAddressMode == 2) ? MIRROR : CLAMP;
        AddressV = (texAddressMode == 1) ? WRAP : (texAddressMode == 2) ? MIRROR : CLAMP;
        AddressW = (texAddressMode == 1) ? WRAP : (texAddressMode == 2) ? MIRROR : CLAMP;
        MinFilter = ANISOTROPIC;
        MagFilter = LINEAR;
        MipFilter = LINEAR;
        MaxAnisotropy = g_maxAnisotropy;
        MipLODBias = 0.0;
    };
};

float4 fxo_size_g_shGrid3D(uint level)
{
    float fxo_width, fxo_height, fxo_depth, fxo_levels;
    g_shGrid3D.GetDimensions(level, fxo_width, fxo_height, fxo_depth, fxo_levels);
    return float4(fxo_width, fxo_height, fxo_depth, fxo_levels);
}

struct VS_OUTPUT
{
    float4 sv_position0 : SV_Position0;
    float2 texcoord0 : TEXCOORD0;
    float3 texcoord1 : TEXCOORD1;
    float3 texcoord2 : TEXCOORD2;
    float3 texcoord3 : TEXCOORD3;
    float3 texcoord4 : TEXCOORD4;
    float4 texcoord5 : TEXCOORD5;
    float4 texcoord7 : TEXCOORD7;
    float4 texcoord8 : TEXCOORD8;
    float4 texcoord9 : TEXCOORD9;
    float4 texcoord10 : TEXCOORD10;
    float4 texcoord11 : TEXCOORD11;
    float4 texcoord12 : TEXCOORD12;
};

struct PS_OUTPUT
{
    float4 sv_target0 : SV_Target0;
    float4 sv_target1 : SV_Target1;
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

VS_OUTPUT fxo_entry0(VS_INPUT input, uniform int ParticleQuality, uniform int ShGridQuality)
{
    VS_OUTPUT output;
    float3 transformed = mul(float4(input.position0.xyz, 1.0), g_world).xyz;
    float4 transformed1 = mul(float4(transformed, 1.0), g_viewProjMat);
    float sum = float(input.normal0 >> 16u & 255u) * 0.007874016 - 1.0;
    float sum1 = float(input.normal0 & 255u) * 0.007874016 - 1.0;
    float sum2 = float(input.normal0 >> 8u & 255u) * 0.007874016 - 1.0;
    float sum3 = float(input.tangent0 & 255u) * 0.007874016 - 1.0;
    float sum4 = float(input.tangent0 >> 8u & 255u) * 0.007874016 - 1.0;
    float sum5 = float(input.tangent0 >> 16u & 255u) * 0.007874016 - 1.0;
    float sum6 = float(input.tangent0 >> 24u) * 0.007874016 - 1.0;
    float product = sum1 * sum5;
    float product1 = sum2 * sum3;
    float sum7 = sum2 * sum5 - sum * sum4;
    float4 factor = saturate((transformed.xzxz - g_fogParams.m_innerBB) * g_fogParams.m_outerBB);
    float2 value = max(factor.yw, factor.xz);
    float3 sum8 = transformed - g_fogParams.m_centerPosition.xyz;
    float value1 = 0.0 != g_fogParams.m_colorEdgeFog.w ? max(value.y, value.x)
        * saturate((g_fogParams.m_scatterStartEnabled.z - transformed.y * 0.001) * g_fogParams.m_scatterStartEnabled.w)
        : 0.0;
    float product2 = (0.001 < abs(sum8.y) ? sum8.y : 0.001) * g_fogParams.m_densityHeightFalloffDistance.y;
    float ratio = (1.0 - exp2(-product2)) * g_fogParamsView.x / product2;
    float dotProduct = dot(sum8, sum8);
    float product3 = dotProduct * rsqrt(dotProduct);
    float factor1 = saturate(dot(normalize(sum8), -g_sunLight.m_dir));
    float blended = lerp(1.0 - min(exp2(-(max(product3 - g_fogParams.m_scatterStartEnabled.x, 0.0) * ratio)), 1.0),
        1.0, value1);
    float blended1 = lerp(1.0
        - min(exp2(-(max(product3 - g_fogParams.m_densityHeightFalloffDistance.z, 0.0) * ratio)), 1.0), 1.0, value1);

    output.sv_position0 = transformed1;
    output.texcoord0 = input.texcoord0;
    output.texcoord1 = normalize(mul(float3(sum1, sum2, sum), (float3x3)g_world));
    output.texcoord2 = normalize(mul(float3(sum3, sum4, sum5), (float3x3)g_world));
    output.texcoord3 = normalize(mul(float3(sum6 * sum7, sum6 * (sum * sum3 - product), sum6
        * (sum1 * sum4 - product1)), (float3x3)g_world));
    output.texcoord4 = transformed;
    output.texcoord5 = float4((g_fogParams.m_colorEdgeFog.xyz * blended1 + blended
        * (pow(factor1, max(g_fogParams.m_scatterColorSunExp.w, 0.0001)) * g_fogParams.m_scatterColorSunExp.xyz))
        * g_fogParams.m_scatterStartEnabled.y, 1.0 - blended1 * g_fogParams.m_scatterStartEnabled.y);
    output.texcoord7.yzw = float3(transformed1.w, g_fadeParams.xy);
    output.texcoord8 = g_mul_color;
    output.texcoord9 = g_lighting_params;

    float blended2;
    float2 sum9;
    float4 product4;

    if ((ParticleQuality == 3 || ParticleQuality == 4) && ShGridQuality != 3)
    {
        sum9 = transformed.xz * g_shGridSize.zw - g_shGridSize.xy;

        bool2 condition = sum9 < 0.0;
        bool2 condition1 = 1.0 < sum9;
        bool condition2 = condition1.y || condition1.x || condition.y || condition.x;

        product4 = 1.0 / fxo_size_g_shGrid3D(0u).z * float4(0.5, 1.5, 2.5, 6.5);
        blended2 = lerp(saturate((transformed.y
            - g_shGrid3D.SampleLevel(g_SH3DSml_shared, float3(sum9, product4.w), 0.0).w) * g_shGridFade), 1.0,
            condition2 ? 1.0 : 0.0);
    }

    if (ParticleQuality == 4)
    {
        bool condition3 = 0.0 < g_asmParams.x;
        float value2;

        if (condition3)
        {
            float3 transformed2 = mul(float4(transformed, 1.0), g_asmDistantIndexTexMat).xyz;
            float4 asmDistantIndexTextureSample = tex2Dlod(g_asmDistantIndexSampler, float4(transformed2.xy, 0.0, 0.0));
            float2 sum10 = floor(abs(asmDistantIndexTextureSample.w)) * g_asmParams.xy * transformed2.xy
                + asmDistantIndexTextureSample.xy;
            float sum11 = transformed2.z + asmDistantIndexTextureSample.z;
            float4 sum12 = g_asmParams.xyxy * float4(-0.6, -0.6, 0.6, 0.0) + sum10.xyxy;
            float asmDepthAtlasTextureSample = g_asmDepthAtlasTexture.SampleCmpLevelZero(SS_ASMDEPTHATLASSAMPLERLINEAR_shared, sum12.xy, sum11);
            float asmDepthAtlasTextureSample1 = g_asmDepthAtlasTexture.SampleCmpLevelZero(SS_ASMDEPTHATLASSAMPLERLINEAR_shared, sum12.zw, sum11);

            value2 = (g_asmDepthAtlasTexture.SampleCmpLevelZero(SS_ASMDEPTHATLASSAMPLERLINEAR_shared, g_asmParams.xy
                * float2(0.0, 0.6) + sum10, sum11) + (asmDepthAtlasTextureSample + asmDepthAtlasTextureSample1))
                * 0.33333334;
        }
        else
        {
            value2 = 0.0;
        }

        output.texcoord7.x = condition3 ? value2 : 1.0;
    }
    else
    {
        output.texcoord7.x = 1.0;
    }

    if (ParticleQuality == 5 || ParticleQuality == 0 || ParticleQuality == 1 || ParticleQuality == 2
        || ShGridQuality == 3)
    {
        output.texcoord10 = g_sh9[0];
    }
    else
    {
        output.texcoord10 = lerp(g_shGrid3D.SampleLevel(g_SH3DSml_shared, float3(sum9, product4.x), 0.0), g_sh9[0],
            blended2);
        output.texcoord11 = lerp(g_shGrid3D.SampleLevel(g_SH3DSml_shared, float3(sum9, product4.y), 0.0), g_sh9[1],
            blended2);
    }

    if (ParticleQuality == 5 || ParticleQuality == 0 || ParticleQuality == 1 || ParticleQuality == 2
        || ShGridQuality == 3)
    {
        output.texcoord11 = g_sh9[1];
        output.texcoord12 = g_sh9[2];
    }
    else
    {
        output.texcoord12 = lerp(g_shGrid3D.SampleLevel(g_SH3DSml_shared, float3(sum9, product4.z), 0.0), g_sh9[2],
            blended2);
    }

    return output;
}

PS_OUTPUT fxo_entry1(VS_OUTPUT input, bool input13 : SV_IsFrontFace, uniform bool AlphaTestEnable,
    uniform int OffscreenMode, uniform int ParticleDebugMode, uniform int ShGridQuality)
{
    PS_OUTPUT output;
    float4 product = tex2D(diffuseSampler, input.texcoord0) * input.texcoord8;
    float value = max(g_cameraPos.w, 0.125);
    float product1 = product.w
        * saturate((input.texcoord7.y * min(value, 1.0) - input.texcoord7.z)
        / (input.texcoord7.w - input.texcoord7.z + 0.01));
    float4 pbsMapSample = tex2D(pbsSmlSampler, input.texcoord0);
    float3 product2 = (input13 ? 1.0 : -1.0) * input.texcoord1;
    float2 sum = saturate(pbsMapSample.zw) * 2.0 - 1.0;
    float value1 = sqrt(1.0 - min(dot(sum.yx, sum.yx), 1.0));
    float3 value2 = min(max(input.texcoord2, -1.0), 1.0);
    float3 sum1 = value1 * min(max(product2, -1.0), 1.0)
        + (sum.y * value2 + sum.x * min(max(input.texcoord3, -1.0), 1.0));
    float value3 = rsqrt(dot(sum1, sum1));
    float3 direction = normalize(sum1);
    float3 power = pow(product.xyz, g_gammaCorrection.x);
    float power1 = pow(pbsMapSample.y, g_gammaCorrection.x);
    float3 product3 = g_HDRParams.y * g_sunLight.m_color.xyz;
    float3 direction1 = normalize(g_cameraPos.xyz - input.texcoord4);
    float3 direction2 = normalize(direction1 - g_sunLight.m_dir);
    float dotProduct = dot(-direction1, direction);
    float3 sum2 = direction * -(dotProduct * 2.0) - direction1;
    float dotProduct1 = dot(direction1, direction);
    float factor = saturate(dot(direction, -g_sunLight.m_dir));
    float factor1 = saturate(dot(direction, direction2));
    float dotProduct2 = dot(-g_sunLight.m_dir, direction2);
    float sum3 = 1.0 - pbsMapSample.x * pbsMapSample.x;
    float value4 = min(power1 * power1 * 3.2, 1.0);
    float3 sum4 = value4 * (power / (max(max(power.z, power.y), power.x) + 0.004) - 1.0) + 1.0;
    float4 envBRDFLutSample = tex2Dlod(g_EnvBRDFLutSampler, float4(float2(sum3, abs(dotProduct1)), 0.0, 0.0));
    float blended = lerp(envBRDFLutSample.y, envBRDFLutSample.x, power1);
    float dotProduct3 = dot(ShGridQuality != 3 ? input.texcoord10.wyz : g_sh9[0].wyz, direction);
    float dotProduct4 = dot(ShGridQuality != 3 ? input.texcoord11.wyz : g_sh9[1].wyz, direction);
    float dotProduct5 = dot(ShGridQuality != 3 ? input.texcoord12.wyz : g_sh9[2].wyz, direction);
    float sum5 = min(abs(dotProduct1) * 2.0, 1.0) * 0.5 + 0.5;
    float value5 = max(sum3 * sum3 * g_PMREMSettings.x + g_PMREMSettings.y, 0.0);
    float4 pMREMSample = g_PMREM.SampleLevel(g_PMREMSml_shared, saturate(pbsMapSample.x * 1.35)
        * (sum2 - sum1 * value3) + direction, sum5 * value5);
    bool condition = 0.0 >= g_PMREMSettings.z;
    float value6 = exp2(pMREMSample.w * 9.0);
    float factor2 = saturate(envBRDFLutSample.z - value4);
    float value7 = min(power1 * 50.0, 1.0);
    float3 product4 = blended
        * (sum4 * (condition ? value6 * (pMREMSample.xyz * pMREMSample.xyz) * 0.125 : pMREMSample.xyz)) * value7;
    bool condition1 = g_lightingQuality >= 2;
    float sum6 = sum3 * sum3 + max(0.3 - abs(pbsMapSample.x) * 1.3, 0.0);
    float value8 = max(sum6, 0.01597927);
    float value9 = min(value8 * value8, 1.0);
    float product5 = value9 * value9;
    float sum7 = (factor1 * product5 - factor1) * factor1 + 1.0;
    float ratio = product5 / (sum7 * sum7 * 3.1415925);
    float product6 = value9 * 0.5;
    float sum8 = 1.0 - value9 * 0.5;
    float value10 = condition1 ? 0.25 / max(abs(dotProduct1), factor) : 0.25
        / ((abs(dotProduct1) * sum8 + product6) * (factor * sum8 + product6) + 1.1755e-38);
    float value11 = exp2(dotProduct2 * (dotProduct2 * -5.55473 - 6.98316));
    float3 value12 = condition1 ? sum4 * lerp(power1, 1.0, value11) : (1.0 - power1 * sum4) * value11 + power1 * sum4;
    float sum9 = sum6 * (dotProduct2 * dotProduct2) * 2.5 - 1.0;
    float value13 = exp2(abs(dotProduct1) * (abs(dotProduct1) * -5.55473 - 6.98316));
    float value14 = exp2(factor * (factor * -5.55473 - 6.98316));
    float product7 = (condition1 ? 0.3183099 : (sum9 * value14 + 1.0) * (sum9 * value13 + 1.0) * 0.3183099)
        * (1.0 - value4);
    float3 product8 = product3 * (power * (factor * product7) + factor * (value7 * (ratio * value10) * value12))
        * input.texcoord7.x;
    float3 product9 = product.xyz * input.texcoord9.w;
    float sum10 = ((product8.x
        + (power.x * max(dotProduct3 + (ShGridQuality != 3 ? input.texcoord10.x : g_sh9[0].x), 0.0001) * factor2
        + product4.x)) * input.texcoord9.x + product9.x) * input.texcoord5.w + input.texcoord5.x;
    float sum11 = ((product8.y
        + (power.y * max(dotProduct4 + (ShGridQuality != 3 ? input.texcoord11.x : g_sh9[1].x), 0.0001) * factor2
        + product4.y)) * input.texcoord9.x + product9.y) * input.texcoord5.w + input.texcoord5.y;
    float sum12 = ((product8.z
        + (power.z * max(dotProduct5 + (ShGridQuality != 3 ? input.texcoord12.x : g_sh9[2].x), 0.0001) * factor2
        + product4.z)) * input.texcoord9.x + product9.z) * input.texcoord5.w + input.texcoord5.z;

    if (OffscreenMode != 1)
    {
        output.sv_target0.xyz = float3(sum10, sum11, sum12);
    }
    else
    {
        output.sv_target0.xyz = float3(product1 * sum10, product1 * sum11, product1 * sum12);
    }

    output.sv_target0.w = product1;
    output.sv_target1 = product1;

    if (AlphaTestEnable)
    {
        if (product.w - float(alphaReference) * 0.003921569 < 0.0)
        {
            discard;
        }
    }

    if (ParticleDebugMode != 2)
    {
        if (product1 < 0.0001)
        {
            discard;
        }
    }

    return output;
}

VS_OUTPUT fxo_entry2(VS_INPUT_1 input, uniform int ParticleQuality, uniform int ShGridQuality)
{
    VS_OUTPUT output;
    int value = int(input.sv_instanceid0) * g_instancingParams.x + g_instancingParams.y;
    int3 value1 = value + int3(1, 2, 3);
    float4 instancingStreamSample = g_instancingStream.Load(value1.z);
    float4 instancingStreamSample1 = g_instancingStream.Load(value);
    float4 instancingStreamSample2 = g_instancingStream.Load(value1.x);
    float4 instancingStreamSample3 = g_instancingStream.Load(value1.y);
    float dotProduct = dot(float4(input.position0.xyz, 1.0),
        float4(instancingStreamSample1.y, instancingStreamSample2.y, instancingStreamSample3.y,
        instancingStreamSample.y));
    float dotProduct1 = dot(float4(input.position0.xyz, 1.0),
        float4(instancingStreamSample1.x, instancingStreamSample2.x, instancingStreamSample3.x,
        instancingStreamSample.x));
    float dotProduct2 = dot(float4(input.position0.xyz, 1.0),
        float4(instancingStreamSample1.z, instancingStreamSample2.z, instancingStreamSample3.z,
        instancingStreamSample.z));
    float4 transformed = mul(float4(float3(dotProduct1, dotProduct, dotProduct2), 1.0), g_viewProjMat);
    float sum = float(input.normal0 >> 16u & 255u) * 0.007874016 - 1.0;
    float sum1 = float(input.normal0 & 255u) * 0.007874016 - 1.0;
    float sum2 = float(input.normal0 >> 8u & 255u) * 0.007874016 - 1.0;
    float sum3 = float(input.tangent0 & 255u) * 0.007874016 - 1.0;
    float sum4 = float(input.tangent0 >> 8u & 255u) * 0.007874016 - 1.0;
    float sum5 = float(input.tangent0 >> 16u & 255u) * 0.007874016 - 1.0;
    float sum6 = float(input.tangent0 >> 24u) * 0.007874016 - 1.0;
    float sum7 = sum2 * sum5 - sum * sum4;
    float sum8 = sum * sum3 - sum1 * sum5;
    float sum9 = sum1 * sum4 - sum2 * sum3;
    float sum10 = dotProduct1 - g_fogParams.m_centerPosition.x;
    float sum11 = dotProduct - g_fogParams.m_centerPosition.y;
    float sum12 = dotProduct2 - g_fogParams.m_centerPosition.z;
    float2 value2 = max(saturate((dotProduct2 - g_fogParams.m_innerBB.yw) * g_fogParams.m_outerBB.yw),
        saturate((dotProduct1 - g_fogParams.m_innerBB.xz) * g_fogParams.m_outerBB.xz));
    float value3 = 0.0 != g_fogParams.m_colorEdgeFog.w
        ? saturate((g_fogParams.m_scatterStartEnabled.z - dotProduct * 0.001) * g_fogParams.m_scatterStartEnabled.w)
        * max(value2.y, value2.x) : 0.0;
    float product = (0.001 < abs(sum11) ? sum11 : 0.001) * g_fogParams.m_densityHeightFalloffDistance.y;
    float ratio = (1.0 - exp2(-product)) * g_fogParamsView.x / product;
    float dotProduct3 = dot(float3(sum10, sum11, sum12), float3(sum10, sum11, sum12));
    float product1 = dotProduct3 * rsqrt(dotProduct3);
    float factor = saturate(dot(normalize(float3(sum10, sum11, sum12)), -g_sunLight.m_dir));
    float blended = lerp(1.0 - min(exp2(-(max(product1 - g_fogParams.m_scatterStartEnabled.x, 0.0) * ratio)), 1.0),
        1.0, value3);
    float blended1 = lerp(1.0
        - min(exp2(-(max(product1 - g_fogParams.m_densityHeightFalloffDistance.z, 0.0) * ratio)), 1.0), 1.0, value3);
    int3 value4 = value + (g_instancingParams.z << 2) + int3(4, 5, 6);

    output.sv_position0 = transformed;
    output.texcoord0 = input.texcoord0;
    output.texcoord1 = normalize(sum * instancingStreamSample3.xyz
        + (sum1 * instancingStreamSample1.xyz + instancingStreamSample2.xyz * sum2));
    output.texcoord2 = normalize(sum5 * instancingStreamSample3.xyz
        + (sum3 * instancingStreamSample1.xyz + instancingStreamSample2.xyz * sum4));
    output.texcoord3 = normalize(sum6 * sum9 * instancingStreamSample3.xyz
        + (sum6 * sum7 * instancingStreamSample1.xyz + instancingStreamSample2.xyz * (sum6 * sum8)));
    output.texcoord4 = float3(dotProduct1, dotProduct, dotProduct2);
    output.texcoord5 = float4((g_fogParams.m_colorEdgeFog.xyz * blended1 + blended
        * (pow(factor, max(g_fogParams.m_scatterColorSunExp.w, 0.0001)) * g_fogParams.m_scatterColorSunExp.xyz))
        * g_fogParams.m_scatterStartEnabled.y, 1.0 - blended1 * g_fogParams.m_scatterStartEnabled.y);
    output.texcoord7.yzw = float3(transformed.w, g_instancingStream.Load(value4.z).xy);
    output.texcoord8 = g_instancingStream.Load(value4.x);
    output.texcoord9 = g_instancingStream.Load(value4.y);

    float sum14, blended2, sum13;
    float4 product2;

    if ((ParticleQuality == 3 || ParticleQuality == 4) && ShGridQuality != 3)
    {
        sum13 = dotProduct1 * g_shGridSize.z - g_shGridSize.x;
        sum14 = dotProduct2 * g_shGridSize.w - g_shGridSize.y;

        bool condition = 1.0 < sum14 || 1.0 < sum13 || sum14 < 0.0 || sum13 < 0.0;

        product2 = 1.0 / fxo_size_g_shGrid3D(0u).z * float4(0.5, 1.5, 2.5, 6.5);
        blended2 = lerp(saturate((dotProduct
            - g_shGrid3D.SampleLevel(g_SH3DSml_shared, float3(sum13, sum14, product2.w), 0.0).w) * g_shGridFade), 1.0,
            condition ? 1.0 : 0.0);
    }

    if (ParticleQuality == 4)
    {
        bool condition1 = 0.0 < g_asmParams.x;
        float value5;

        if (condition1)
        {
            float3 transformed1 = mul(float4(float3(dotProduct1, dotProduct, dotProduct2), 1.0),
                g_asmDistantIndexTexMat).xyz;
            float4 asmDistantIndexTextureSample = tex2Dlod(g_asmDistantIndexSampler, float4(transformed1.xy, 0.0, 0.0));
            float2 sum15 = floor(abs(asmDistantIndexTextureSample.w)) * g_asmParams.xy * transformed1.xy
                + asmDistantIndexTextureSample.xy;
            float sum16 = transformed1.z + asmDistantIndexTextureSample.z;
            float4 sum17 = g_asmParams.xyxy * float4(-0.6, -0.6, 0.6, 0.0) + sum15.xyxy;
            float asmDepthAtlasTextureSample = g_asmDepthAtlasTexture.SampleCmpLevelZero(SS_ASMDEPTHATLASSAMPLERLINEAR_shared, sum17.xy, sum16);
            float asmDepthAtlasTextureSample1 = g_asmDepthAtlasTexture.SampleCmpLevelZero(SS_ASMDEPTHATLASSAMPLERLINEAR_shared, sum17.zw, sum16);

            value5 = (g_asmDepthAtlasTexture.SampleCmpLevelZero(SS_ASMDEPTHATLASSAMPLERLINEAR_shared, g_asmParams.xy
                * float2(0.0, 0.6) + sum15, sum16) + (asmDepthAtlasTextureSample1 + asmDepthAtlasTextureSample))
                * 0.33333334;
        }
        else
        {
            value5 = 0.0;
        }

        output.texcoord7.x = condition1 ? value5 : 1.0;
    }
    else
    {
        output.texcoord7.x = 1.0;
    }

    if (ParticleQuality == 5 || ParticleQuality == 0 || ParticleQuality == 1 || ParticleQuality == 2
        || ShGridQuality == 3)
    {
        output.texcoord10 = g_sh9[0];
    }
    else
    {
        output.texcoord10 = lerp(g_shGrid3D.SampleLevel(g_SH3DSml_shared, float3(sum13, sum14, product2.x), 0.0),
            g_sh9[0], blended2);
        output.texcoord11 = lerp(g_shGrid3D.SampleLevel(g_SH3DSml_shared, float3(sum13, sum14, product2.y), 0.0),
            g_sh9[1], blended2);
    }

    if (ParticleQuality == 5 || ParticleQuality == 0 || ParticleQuality == 1 || ParticleQuality == 2
        || ShGridQuality == 3)
    {
        output.texcoord11 = g_sh9[1];
        output.texcoord12 = g_sh9[2];
    }
    else
    {
        output.texcoord12 = lerp(g_shGrid3D.SampleLevel(g_SH3DSml_shared, float3(sum13, sum14, product2.z), 0.0),
            g_sh9[2], blended2);
    }

    return output;
}

VS_OUTPUT fxo_entry3(VS_INPUT_1 input, uniform int ParticleQuality, uniform int ShGridQuality)
{
    VS_OUTPUT output;
    uint3 value = (input.sv_instanceid0 << 2) | (uint3(1u, 2u, 3u) & 3u);
    float4 gpuVfxMeshInstancingBufferSample = g_gpuVfxMeshInstancingBuffer.Load(int(value.x));
    float4 gpuVfxMeshInstancingBufferSample1 = g_gpuVfxMeshInstancingBuffer.Load(int(value.y));
    float4 gpuVfxMeshInstancingBufferSample2 = g_gpuVfxMeshInstancingBuffer.Load(int(input.sv_instanceid0 << 2u));
    float3 sum = g_gpuVfxMeshInstancingBuffer.Load(int(value.z)).xyz
        + (input.position0.z * gpuVfxMeshInstancingBufferSample1.xyz
        + (input.position0.x * gpuVfxMeshInstancingBufferSample2.xyz + gpuVfxMeshInstancingBufferSample.xyz
        * input.position0.y));
    float4 transformed = mul(float4(sum, 1.0), g_viewProjMat);
    float sum2 = float(input.normal0 & 255u) * 0.007874016 - 1.0;
    float2 sum1 = float2(input.normal0 >> uint2(16u, 8u) & 255u) * 0.007874016 - 1.0;
    float sum3 = float(input.tangent0 & 255u) * 0.007874016 - 1.0;
    float2 sum4 = float2(input.tangent0 >> uint2(8u, 16u) & 255u) * 0.007874016 - 1.0;
    float sum5 = float(input.tangent0 >> 24u) * 0.007874016 - 1.0;
    float sum6 = sum1.y * sum4.y - sum1.x * sum4.x;
    float sum7 = sum1.x * sum3 - sum2 * sum4.y;
    float sum8 = sum2 * sum4.x - sum1.y * sum3;
    float4 factor = saturate((sum.xzxz - g_fogParams.m_innerBB) * g_fogParams.m_outerBB);
    float2 value1 = max(factor.yw, factor.xz);
    float3 sum9 = sum - g_fogParams.m_centerPosition.xyz;
    float value2 = 0.0 != g_fogParams.m_colorEdgeFog.w
        ? saturate((g_fogParams.m_scatterStartEnabled.z - sum.y * 0.001) * g_fogParams.m_scatterStartEnabled.w)
        * max(value1.y, value1.x) : 0.0;
    float product = (0.001 < abs(sum9.y) ? sum9.y : 0.001) * g_fogParams.m_densityHeightFalloffDistance.y;
    float ratio = (1.0 - exp2(-product)) * g_fogParamsView.x / product;
    float dotProduct = dot(sum9, sum9);
    float product1 = dotProduct * rsqrt(dotProduct);
    float factor1 = saturate(dot(normalize(sum9), -g_sunLight.m_dir));
    float blended = lerp(1.0 - min(exp2(-(ratio * max(product1 - g_fogParams.m_scatterStartEnabled.x, 0.0))), 1.0),
        1.0, value2);
    float blended1 = lerp(1.0
        - min(exp2(-(max(product1 - g_fogParams.m_densityHeightFalloffDistance.z, 0.0) * ratio)), 1.0), 1.0, value2);

    output.sv_position0 = transformed;
    output.texcoord0 = input.texcoord0;
    output.texcoord1 = normalize(sum1.x * gpuVfxMeshInstancingBufferSample1.xyz
        + (sum2 * gpuVfxMeshInstancingBufferSample2.xyz + gpuVfxMeshInstancingBufferSample.xyz * sum1.y));
    output.texcoord2 = normalize(sum4.y * gpuVfxMeshInstancingBufferSample1.xyz
        + (sum3 * gpuVfxMeshInstancingBufferSample2.xyz + gpuVfxMeshInstancingBufferSample.xyz * sum4.x));
    output.texcoord3 = normalize(sum5 * sum8 * gpuVfxMeshInstancingBufferSample1.xyz
        + (sum5 * sum6 * gpuVfxMeshInstancingBufferSample2.xyz + gpuVfxMeshInstancingBufferSample.xyz * (sum5 * sum7)));
    output.texcoord4 = sum;
    output.texcoord5 = float4((g_fogParams.m_colorEdgeFog.xyz * blended1 + blended
        * (pow(factor1, max(g_fogParams.m_scatterColorSunExp.w, 0.0001)) * g_fogParams.m_scatterColorSunExp.xyz))
        * g_fogParams.m_scatterStartEnabled.y, 1.0 - blended1 * g_fogParams.m_scatterStartEnabled.y);
    output.texcoord7.yzw = float3(transformed.w, g_fadeParams.xy);
    output.texcoord8 = g_mul_color;
    output.texcoord9 = g_lighting_params;

    float blended2;
    float2 sum10;
    float4 product2;

    if ((ParticleQuality == 3 || ParticleQuality == 4) && ShGridQuality != 3)
    {
        sum10 = sum.xz * g_shGridSize.zw - g_shGridSize.xy;

        bool2 condition = sum10 < 0.0;
        bool2 condition1 = 1.0 < sum10;
        bool condition2 = condition1.y || condition1.x || condition.y || condition.x;

        product2 = 1.0 / fxo_size_g_shGrid3D(0u).z * float4(0.5, 1.5, 2.5, 6.5);
        blended2 = lerp(saturate((sum.y - g_shGrid3D.SampleLevel(g_SH3DSml_shared, float3(sum10, product2.w), 0.0).w)
            * g_shGridFade), 1.0, condition2 ? 1.0 : 0.0);
    }

    if (ParticleQuality == 4)
    {
        bool condition3 = 0.0 < g_asmParams.x;
        float value3;

        if (condition3)
        {
            float3 transformed1 = mul(float4(sum, 1.0), g_asmDistantIndexTexMat).xyz;
            float4 asmDistantIndexTextureSample = tex2Dlod(g_asmDistantIndexSampler, float4(transformed1.xy, 0.0, 0.0));
            float2 sum11 = floor(abs(asmDistantIndexTextureSample.w)) * g_asmParams.xy * transformed1.xy
                + asmDistantIndexTextureSample.xy;
            float sum12 = transformed1.z + asmDistantIndexTextureSample.z;
            float4 sum13 = g_asmParams.xyxy * float4(-0.6, -0.6, 0.6, 0.0) + sum11.xyxy;
            float asmDepthAtlasTextureSample = g_asmDepthAtlasTexture.SampleCmpLevelZero(SS_ASMDEPTHATLASSAMPLERLINEAR_shared, sum13.xy, sum12);
            float asmDepthAtlasTextureSample1 = g_asmDepthAtlasTexture.SampleCmpLevelZero(SS_ASMDEPTHATLASSAMPLERLINEAR_shared, sum13.zw, sum12);

            value3 = (g_asmDepthAtlasTexture.SampleCmpLevelZero(SS_ASMDEPTHATLASSAMPLERLINEAR_shared, g_asmParams.xy
                * float2(0.0, 0.6) + sum11, sum12) + (asmDepthAtlasTextureSample1 + asmDepthAtlasTextureSample))
                * 0.33333334;
        }
        else
        {
            value3 = 0.0;
        }

        output.texcoord7.x = condition3 ? value3 : 1.0;
    }
    else
    {
        output.texcoord7.x = 1.0;
    }

    if (ParticleQuality == 5 || ParticleQuality == 0 || ParticleQuality == 1 || ParticleQuality == 2
        || ShGridQuality == 3)
    {
        output.texcoord10 = g_sh9[0];
    }
    else
    {
        output.texcoord10 = lerp(g_shGrid3D.SampleLevel(g_SH3DSml_shared, float3(sum10, product2.x), 0.0), g_sh9[0],
            blended2);
        output.texcoord11 = lerp(g_shGrid3D.SampleLevel(g_SH3DSml_shared, float3(sum10, product2.y), 0.0), g_sh9[1],
            blended2);
    }

    if (ParticleQuality == 5 || ParticleQuality == 0 || ParticleQuality == 1 || ParticleQuality == 2
        || ShGridQuality == 3)
    {
        output.texcoord11 = g_sh9[1];
        output.texcoord12 = g_sh9[2];
    }
    else
    {
        output.texcoord12 = lerp(g_shGrid3D.SampleLevel(g_SH3DSml_shared, float3(sum10, product2.z), 0.0), g_sh9[2],
            blended2);
    }

    return output;
}

PS_OUTPUT fxo_entry4(VS_OUTPUT input, bool input13 : SV_IsFrontFace, uniform bool AlphaTestEnable,
    uniform int OffscreenMode, uniform int ParticleDebugMode, uniform int ShGridQuality)
{
    PS_OUTPUT output;
    float4 product = tex2D(diffuseSampler, input.texcoord0) * input.texcoord8;
    float value = max(g_cameraPos.w, 0.125);
    float product1 = product.w
        * saturate((input.texcoord7.y * min(value, 1.0) - input.texcoord7.z)
        / (input.texcoord7.w - input.texcoord7.z + 0.01));
    float4 pbsMapSample = tex2D(pbsSmlSampler, input.texcoord0);
    float3 product2 = (input13 ? 1.0 : -1.0) * input.texcoord1;
    float2 sum = saturate(pbsMapSample.zw) * 2.0 - 1.0;
    float value1 = sqrt(1.0 - min(dot(sum.yx, sum.yx), 1.0));
    float3 value2 = min(max(input.texcoord2, -1.0), 1.0);
    float3 sum1 = value1 * min(max(product2, -1.0), 1.0)
        + (sum.y * value2 + sum.x * min(max(input.texcoord3, -1.0), 1.0));
    float value3 = rsqrt(dot(sum1, sum1));
    float3 direction = normalize(sum1);
    float3 power = pow(product.xyz, g_gammaCorrection.x);
    float power1 = pow(pbsMapSample.y, g_gammaCorrection.x);
    float3 product3 = g_HDRParams.y * g_sunLight.m_color.xyz;
    float3 direction1 = normalize(g_cameraPos.xyz - input.texcoord4);
    float3 direction2 = normalize(direction1 - g_sunLight.m_dir);
    float dotProduct = dot(-direction1, direction);
    float3 sum2 = direction * -(dotProduct * 2.0) - direction1;
    float dotProduct1 = dot(direction1, direction);
    float factor = saturate(dot(direction, -g_sunLight.m_dir));
    float factor1 = saturate(dot(direction, direction2));
    float dotProduct2 = dot(-g_sunLight.m_dir, direction2);
    float sum3 = 1.0 - pbsMapSample.x * pbsMapSample.x;
    float value4 = min(power1 * power1 * 3.2, 1.0);
    float3 sum4 = value4 * (power / (max(max(power.z, power.y), power.x) + 0.004) - 1.0) + 1.0;
    float4 envBRDFLutSample = tex2Dlod(g_EnvBRDFLutSampler, float4(float2(sum3, abs(dotProduct1)), 0.0, 0.0));
    float blended = lerp(envBRDFLutSample.y, envBRDFLutSample.x, power1);
    float dotProduct3 = dot(ShGridQuality != 3 ? input.texcoord10.wyz : g_sh9[0].wyz, direction);
    float dotProduct4 = dot(ShGridQuality != 3 ? input.texcoord11.wyz : g_sh9[1].wyz, direction);
    float dotProduct5 = dot(ShGridQuality != 3 ? input.texcoord12.wyz : g_sh9[2].wyz, direction);
    float sum5 = min(abs(dotProduct1) * 2.0, 1.0) * 0.5 + 0.5;
    float value5 = max(sum3 * sum3 * g_PMREMSettings.x + g_PMREMSettings.y, 0.0);
    float4 pMREMSample = g_PMREM.SampleLevel(g_PMREMSml_shared, saturate(pbsMapSample.x * 1.35)
        * (sum2 - sum1 * value3) + direction, sum5 * value5);
    bool condition = 0.0 >= g_PMREMSettings.z;
    float value6 = exp2(pMREMSample.w * 9.0);
    float factor2 = saturate(envBRDFLutSample.z - value4);
    float value7 = min(power1 * 50.0, 1.0);
    float3 product4 = blended
        * (sum4 * (condition ? value6 * (pMREMSample.xyz * pMREMSample.xyz) * 0.125 : pMREMSample.xyz)) * value7;
    bool condition1 = g_lightingQuality >= 2;
    float sum6 = sum3 * sum3 + max(0.3 - abs(pbsMapSample.x) * 1.3, 0.0);
    float value8 = max(sum6, 0.01597927);
    float value9 = min(value8 * value8, 1.0);
    float product5 = value9 * value9;
    float sum7 = (factor1 * product5 - factor1) * factor1 + 1.0;
    float ratio = product5 / (sum7 * sum7 * 3.1415925);
    float product6 = value9 * 0.5;
    float sum8 = 1.0 - value9 * 0.5;
    float value10 = condition1 ? 0.25 / max(abs(dotProduct1), factor) : 0.25
        / ((abs(dotProduct1) * sum8 + product6) * (factor * sum8 + product6) + 1.1755e-38);
    float value11 = exp2(dotProduct2 * (dotProduct2 * -5.55473 - 6.98316));
    float3 value12 = condition1 ? sum4 * lerp(power1, 1.0, value11) : (1.0 - power1 * sum4) * value11 + power1 * sum4;
    float sum9 = sum6 * (dotProduct2 * dotProduct2) * 2.5 - 1.0;
    float value13 = exp2(abs(dotProduct1) * (abs(dotProduct1) * -5.55473 - 6.98316));
    float value14 = exp2(factor * (factor * -5.55473 - 6.98316));
    float product7 = (condition1 ? 0.3183099 : (sum9 * value14 + 1.0) * (sum9 * value13 + 1.0) * 0.3183099)
        * (1.0 - value4);
    float3 product8 = product3 * (power * (factor * product7) + factor * (value7 * (ratio * value10) * value12))
        * input.texcoord7.x;
    float3 product9 = product.xyz * input.texcoord9.w;
    float sum10 = ((product8.x
        + (power.x * max(dotProduct3 + (ShGridQuality != 3 ? input.texcoord10.x : g_sh9[0].x), 0.0001) * factor2
        + product4.x)) * input.texcoord9.x + product9.x) * input.texcoord5.w + input.texcoord5.x;
    float sum11 = ((product8.y
        + (power.y * max(dotProduct4 + (ShGridQuality != 3 ? input.texcoord11.x : g_sh9[1].x), 0.0001) * factor2
        + product4.y)) * input.texcoord9.x + product9.y) * input.texcoord5.w + input.texcoord5.y;
    float sum12 = ((product8.z
        + (power.z * max(dotProduct5 + (ShGridQuality != 3 ? input.texcoord12.x : g_sh9[2].x), 0.0001) * factor2
        + product4.z)) * input.texcoord9.x + product9.z) * input.texcoord5.w + input.texcoord5.z;

    if (OffscreenMode != 1)
    {
        output.sv_target0.xyz = float3(sum10, sum11, sum12);
    }
    else
    {
        output.sv_target0.xyz = float3(product1 * sum10, product1 * sum11, product1 * sum12);
    }

    output.sv_target0.w = product1;
    output.sv_target1 = product1;

    if (AlphaTestEnable)
    {
        if (product.w - float(alphaReference) * 0.003921569 < 0.0)
        {
            discard;
        }
    }

    if (ParticleDebugMode != 2)
    {
        if (product1 < 0.0001)
        {
            discard;
        }
    }

    return output;
}

technique ColorTransparent < int renderType = 0; int channelType = 1; bool skinned = false; bool instanced = false; bool dualUV = false; >
{
    pass Main
    {
        RenderState = RenderState
        {
            BlendEnable = (g_particleTransparencyMode == 0) ? true : false;
            SrcBlend = ONE;
            DestBlend = INV_SRC_ALPHA;
            BlendOp = ADD;
            SrcBlendAlpha = (g_offscreenMode == 0) ? ZERO : INV_DEST_ALPHA;
            DestBlendAlpha = (g_offscreenMode == 0) ? INV_SRC_ALPHA : ONE;
            BlendOpAlpha = ADD;
            DepthAccess = (g_meshParticlesZWriteEnable) ? READ_WRITE : READ;
            DepthBias = 0.0;
            SlopeScaledDepthBias = 0.0;
            DepthFunc = GEQUAL;
            CullMode = NONE;
            FillMode = SOLID;
            StencilFunc = (g_offscreenMode == 2) ? EQUAL : ALWAYS;
            StencilFail = KEEP;
            StencilDepthFail = KEEP;
            StencilPass = KEEP;
            StencilRef = 1;
            StencilMask = 7;
            StencilWriteMask = 0;
            ColorWriteMask0 = (g_offscreenMode == 1) ? RED | GREEN | BLUE : ALL;
            ColorWriteMask1 = ALPHA;
            ColorWriteMask2 = NONE;
            ColorWriteMask3 = NONE;
            ColorWriteMask4 = NONE;
            MultisampleEnable = false;
            AlphaToCoverage = false;
        };
        VertexShader = compile vs_4_0 fxo_entry0(g_particleQuality, g_shGridQuality);
        PixelShader = compile ps_4_0 fxo_entry1(alphaTestEnable, g_offscreenMode, g_particleDebugMode, g_shGridQuality);
    }
}

technique ColorTransparentInstanced < int renderType = 0; int channelType = 1; bool skinned = false; bool instanced = true; bool dualUV = false; >
{
    pass Main
    {
        RenderState = RenderState
        {
            BlendEnable = (g_particleTransparencyMode == 0) ? true : false;
            SrcBlend = ONE;
            DestBlend = INV_SRC_ALPHA;
            BlendOp = ADD;
            SrcBlendAlpha = (g_offscreenMode == 0) ? ZERO : INV_DEST_ALPHA;
            DestBlendAlpha = (g_offscreenMode == 0) ? INV_SRC_ALPHA : ONE;
            BlendOpAlpha = ADD;
            DepthAccess = (g_meshParticlesZWriteEnable) ? READ_WRITE : READ;
            DepthBias = 0.0;
            SlopeScaledDepthBias = 0.0;
            DepthFunc = GEQUAL;
            CullMode = NONE;
            FillMode = SOLID;
            StencilFunc = (g_offscreenMode == 2) ? EQUAL : ALWAYS;
            StencilFail = KEEP;
            StencilDepthFail = KEEP;
            StencilPass = KEEP;
            StencilRef = 1;
            StencilMask = 7;
            StencilWriteMask = 0;
            ColorWriteMask0 = (g_offscreenMode == 1) ? RED | GREEN | BLUE : ALL;
            ColorWriteMask1 = ALPHA;
            ColorWriteMask2 = NONE;
            ColorWriteMask3 = NONE;
            ColorWriteMask4 = NONE;
            MultisampleEnable = false;
            AlphaToCoverage = false;
        };
        VertexShader = compile vs_4_0 fxo_entry2(g_particleQuality, g_shGridQuality);
        PixelShader = compile ps_4_0 fxo_entry1(alphaTestEnable, g_offscreenMode, g_particleDebugMode, g_shGridQuality);
    }
}

technique GPU_VFX_RENDER
{
    pass Main
    {
        RenderState = RenderState
        {
            BlendEnable = (g_particleTransparencyMode == 0) ? true : false;
            SrcBlend = ONE;
            DestBlend = INV_SRC_ALPHA;
            BlendOp = ADD;
            SrcBlendAlpha = (g_offscreenMode == 0) ? ZERO : INV_DEST_ALPHA;
            DestBlendAlpha = (g_offscreenMode == 0) ? INV_SRC_ALPHA : ONE;
            BlendOpAlpha = ADD;
            DepthAccess = (g_meshParticlesZWriteEnable) ? READ_WRITE : READ;
            DepthBias = 0.0;
            SlopeScaledDepthBias = 0.0;
            DepthFunc = GEQUAL;
            CullMode = NONE;
            FillMode = SOLID;
            StencilFunc = ALWAYS;
            StencilFail = KEEP;
            StencilDepthFail = KEEP;
            StencilPass = KEEP;
            StencilRef = 1;
            StencilMask = 7;
            StencilWriteMask = 0;
            ColorWriteMask0 = (g_offscreenMode == 1) ? RED | GREEN | BLUE : ALL;
            ColorWriteMask1 = ALPHA;
            ColorWriteMask2 = NONE;
            ColorWriteMask3 = NONE;
            ColorWriteMask4 = NONE;
            MultisampleEnable = false;
            AlphaToCoverage = false;
        };
        VertexShader = compile vs_5 fxo_entry3(g_particleQuality, g_shGridQuality);
        PixelShader = compile ps_5 fxo_entry4(alphaTestEnable, g_offscreenMode, g_particleDebugMode, g_shGridQuality);
    }
}

