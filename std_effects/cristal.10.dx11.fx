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
float4 g_cloudsShadowParams < bool exposed = true; > = float4(1.0, 0.0, 0.0, 0.0);
float4x4 g_cloudsShadowProjMat0 < bool exposed = true; >;
float4x4 g_cloudsShadowProjMat1 < bool exposed = true; >;
int alphaReference < bool exposed = true; string name = "Reference Value"; string desc = "The alpha value cut-off value"; string groupName = "Material Settings.Alpha Test"; float4 range = {0, 255, 1, 0}; >;
float4 g_filterColor < bool exposed = true; string xyzName = "First Layer Color"; string groupName = "Material Settings.Shading"; string alphaMode = "Alpha"; string xyzControl = "ColorPicker"; > = float4(1.0, 1.0, 1.0, 1.0);
float4 g_filterColor2 < bool exposed = true; string xyzName = "Second Layer Color"; string groupName = "Material Settings.Shading"; string alphaMode = "Alpha"; string xyzControl = "ColorPicker"; > = float4(1.0, 1.0, 1.0, 1.0);
float g_specMult < bool exposed = true; string name = "Specular Intensity"; string desc = "Specular Intensity"; string groupName = "Material Settings.Shading"; float4 range = {0, 1, 0.01, 2}; > = 1.0;
float g_filterMult < bool exposed = true; string name = "First Layer Intensity"; string desc = "First Layer Intensity"; string groupName = "Material Settings.Shading"; float4 range = {0, 100, 0.01, 2}; > = 1.0;
float g_filterMult2 < bool exposed = true; string name = "Second Layer Intensity"; string desc = "Second Layer Intensity"; string groupName = "Material Settings.Shading"; float4 range = {0, 100, 0.01, 2}; > = 1.0;
float g_layer1MaskSpeed < bool exposed = true; string name = "Layer 1 Mask Speed"; string desc = "Layer 1 Mask Speed"; string groupName = "Material Settings.Shading"; float4 range = {0, 100, 0.01, 2}; > = 1.0;
float g_layer2MaskSpeed < bool exposed = true; string name = "Layer 2 Mask Speed"; string desc = "Layer 2 Mask Speed"; string groupName = "Material Settings.Shading"; float4 range = {0, 100, 0.01, 2}; > = 1.0;
float g_depth < bool exposed = true; string name = "structure1 depth"; string desc = "structure1 depth"; string groupName = "Material Settings.Shading"; float4 range = {0, 0.5, 0.001, 4}; > = 0.01;
float g_depth2 < bool exposed = true; string name = "structure2 depth"; string desc = "structure2 depth"; string groupName = "Material Settings.Shading"; float4 range = {0, 0.1, 0.001, 4}; > = 0.01;
float g_thikness2 < bool exposed = true; string name = "structure2 thikness"; string desc = "structure2 thikness"; string groupName = "Material Settings.Shading"; float4 range = {0, 0.1, 0.001, 4}; > = 0.01;

// --- selection variables ($Selection) ---
shared selection bool g_writeGBufferVelocity : WriteGBufferVelocity = false : [true, false];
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
selection bool alphaTestEnable < bool exposed = true; string name = "Enable"; string desc = "Whether an alpha test should be performed"; string groupName = "Material Settings.Alpha Test"; > = false : [true, false];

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
Texture2D g_cloudsShadowMap0 < bool exposed = true; >;
Texture2D g_cloudsShadowMap1 < bool exposed = true; >;
Texture2D normalMap < bool exposed = true; string name = "Normal Map"; string desc = "The normal map for the material"; string groupName = "Texture Maps"; string autoValue = "{diffuseMap}_ANM;{diffuseMap}_NM"; string fileFilter = "*_ANM.png;*_ANM.tga;*_ANM.dds;*_BANM.dds;*_NM.tga"; >;
Texture2D albedoMap < bool exposed = true; string name = "Albedo"; string desc = "Albedo for the material"; string groupName = "Texture Maps"; >;
Texture2D glossMap < bool exposed = true; string name = "Gloss"; string desc = "Gloss for the material"; string groupName = "Texture Maps"; >;
Texture2D advancedDataMap < bool exposed = true; string name = "Advanced Data"; string desc = "Advanced Data for the material"; string groupName = "Texture Maps"; >;
Texture2D shapeMap < bool exposed = true; string name = "ShapeMap"; string desc = "ShapeMap for the material"; string groupName = "Texture Maps"; >;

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
sampler advancedDataSampler = sampler_state
{
    Texture = advancedDataMap;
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

sampler albedoSampler = sampler_state
{
    Texture = albedoMap;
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

sampler glossSampler = sampler_state
{
    Texture = glossMap;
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

sampler normalSampler = sampler_state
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
        MipLODBias = 0.0;
    };
};

sampler shapeSampler = sampler_state
{
    Texture = shapeMap;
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

struct VS_OUTPUT
{
    float4 sv_position0 : SV_Position0;
    float2 texcoord0 : TEXCOORD0;
    float3 texcoord1 : TEXCOORD1;
    float3 texcoord2 : TEXCOORD2;
    float3 texcoord3 : TEXCOORD3;
    float3 texcoord4 : TEXCOORD4;
    float4 texcoord5 : TEXCOORD5;
};

struct PS_OUTPUT
{
    float4 sv_target0 : SV_Target0;
};

struct VS_INPUT
{
    float4 position0 : POSITION0;
    uint normal0 : NORMAL0;
    uint tangent0 : TANGENT0;
    float2 texcoord0 : TEXCOORD0;
    float4 color0 : COLOR0;
};

VS_OUTPUT fxo_entry0(VS_INPUT input)
{
    VS_OUTPUT output;
    float3 transformed = mul(float4(input.position0.xyz, 1.0), g_world).xyz;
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

    output.sv_position0 = mul(float4(transformed, 1.0), g_viewProjMat);
    output.texcoord0 = input.texcoord0;
    output.texcoord1 = normalize(mul(float3(sum1, sum2, sum), (float3x3)g_world));
    output.texcoord2 = normalize(mul(float3(sum3, sum4, sum5), (float3x3)g_world));
    output.texcoord3 = normalize(mul(float3(sum6 * sum7, sum6 * (sum * sum3 - product), sum6
        * (sum1 * sum4 - product1)), (float3x3)g_world));
    output.texcoord4 = transformed;
    output.texcoord5 = float4((g_fogParams.m_colorEdgeFog.xyz * blended1 + blended
        * (pow(factor1, max(g_fogParams.m_scatterColorSunExp.w, 0.0001)) * g_fogParams.m_scatterColorSunExp.xyz))
        * g_fogParams.m_scatterStartEnabled.y, 1.0 - blended1 * g_fogParams.m_scatterStartEnabled.y);

    return output;
}

PS_OUTPUT fxo_entry1(VS_OUTPUT input, uniform bool AlphaTestEnable)
{
    PS_OUTPUT output;
    float4 albedoMapSample = tex2D(albedoSampler, input.texcoord0);
    float4 glossMapSample = tex2D(glossSampler, input.texcoord0);
    float3 albedoMapXyz;

    if (0.0 < g_albedoParams.baseColor.w)
    {
        float3 sum = albedoMapSample.xyz - 0.5;

        albedoMapXyz = lerp(g_albedoParams.baseColor.xyz,
            lerp(g_albedoParams.params.y * sum + 0.5, albedoMapSample.xyz, min(abs(sum * 2.0), 1.0)),
            g_albedoParams.params.x);
    }
    else
    {
        albedoMapXyz = albedoMapSample.xyz;
    }

    float2 sum1 = tex2D(normalSampler, input.texcoord0).yw * 2.0 - 1.0;
    float3 direction = normalize(float3(sum1, sqrt(1.0 - min(dot(sum1, sum1), 1.0))));
    float3 sum2 = direction.z * input.texcoord1 + (direction.x * input.texcoord2 + direction.y * input.texcoord3);
    float value = rsqrt(dot(sum2, sum2));
    float3 direction1 = normalize(sum2);
    float3 power = pow(albedoMapXyz, g_gammaCorrection.x);
    float2 product = glossMapSample.x * float2(5.0, 0.1);
    float value3;

    if (g_asmParams.x != 0.0)
    {
        float3 transformed = mul(float4(input.texcoord4, 1.0), g_asmDistantIndexTexMat).xyz;
        float4 asmDistantIndexTextureSample = tex2Dlod(g_asmDistantIndexSampler, float4(transformed.xy, 0.0, 0.0));
        bool condition = asmDistantIndexTextureSample.w != 0.0;
        float3 transformed1 = mul(float4(input.texcoord4, 1.0), g_asmIndexTexMat).xyz;
        float4 asmIndexTextureSample = tex2Dlod(g_asmIndexSampler, float4(transformed1.xy, 0.0, 0.0));
        bool condition1 = asmIndexTextureSample.w != 0.0;
        float4 value1 = condition1 ? asmIndexTextureSample : asmDistantIndexTextureSample;
        float3 value2 = condition1 ? transformed1 : transformed;
        float2 sum3 = floor(abs(value1.w)) * g_asmParams.xy * value2.xy + value1.xy;
        float sum4 = value1.z + value2.z;
        float asmDepthAtlasTextureSample = g_asmDepthAtlasTexture.SampleCmpLevelZero(SS_ASMDEPTHATLASSAMPLERLINEAR_shared, sum3, sum4);
        float3 sum5 = g_asmParams.xyx * float3(1.2, 0.0, -1.2) + sum3.xyx;
        float product1 = g_asmDepthAtlasTexture.SampleCmpLevelZero(SS_ASMDEPTHATLASSAMPLERLINEAR_shared, sum5.xy, sum4)
            * 0.110858;
        float3 sum6 = g_asmParams.xyy * float3(0.0, 1.2, -1.2) + sum3.xyy;
        float sum7 = g_asmDepthAtlasTexture.SampleCmpLevelZero(SS_ASMDEPTHATLASSAMPLERLINEAR_shared, sum6.xy, sum4)
            * 0.110858 + (g_asmDepthAtlasTexture.SampleCmpLevelZero(SS_ASMDEPTHATLASSAMPLERLINEAR_shared, sum5.zy,
            sum4) * 0.110858 + (asmDepthAtlasTextureSample * 0.120892 + product1));
        float asmDepthAtlasTextureSample1 = g_asmDepthAtlasTexture.SampleCmpLevelZero(SS_ASMDEPTHATLASSAMPLERLINEAR_shared, sum6.xz, sum4);
        float3 sum8 = g_asmParams.xyx * float3(0.84, 0.84, -0.84) + sum3.xyx;
        float sum9 = g_asmDepthAtlasTexture.SampleCmpLevelZero(SS_ASMDEPTHATLASSAMPLERLINEAR_shared, sum8.zy, sum4)
            * 0.11105 + (g_asmDepthAtlasTexture.SampleCmpLevelZero(SS_ASMDEPTHATLASSAMPLERLINEAR_shared, sum8.xy, sum4)
            * 0.11105 + (asmDepthAtlasTextureSample1 * 0.110858 + sum7));
        float sum10 = sum3.y - g_asmParams.y * 0.84;

        value3 = condition ? g_asmDepthAtlasTexture.SampleCmpLevelZero(SS_ASMDEPTHATLASSAMPLERLINEAR_shared,
            float2(sum8.x, sum10), sum4) * 0.11105
            + (g_asmDepthAtlasTexture.SampleCmpLevelZero(SS_ASMDEPTHATLASSAMPLERLINEAR_shared, float2(sum8.z, sum10),
            sum4) * 0.11105 + sum9) : 1.0;
    }
    else
    {
        value3 = 1.0;
    }

    float3 product2 = g_HDRParams.y * g_sunLight.m_color.xyz;
    float3 direction2 = normalize(g_cameraPos.xyz - input.texcoord4);
    float3 direction3 = normalize(direction2 - g_sunLight.m_dir);
    float dotProduct = dot(-direction2, direction1);
    float3 sum11 = direction1 * -(dotProduct * 2.0) - direction2;
    float dotProduct1 = dot(direction2, direction1);
    float factor = saturate(dot(direction1, -g_sunLight.m_dir));
    float factor1 = saturate(dot(direction1, direction3));
    float dotProduct2 = dot(-g_sunLight.m_dir, direction3);
    float sum12 = 1.0 - glossMapSample.y;
    float value4 = min(product.y * product.y * 3.2, 1.0);
    float3 sum13 = value4 * (power / (max(power.x, max(power.z, power.y)) + 0.004) - 1.0) + 1.0;
    float4 envBRDFLutSample = tex2Dlod(g_EnvBRDFLutSampler, float4(float2(sum12, abs(dotProduct1)), 0.0, 0.0));
    float blended = lerp(envBRDFLutSample.y, envBRDFLutSample.x, product.y);
    float product3 = sum12 * sum12;
    float dotProduct3 = dot(g_sh9[0].wyz, direction1);
    float dotProduct4 = dot(g_sh9[1].wyz, direction1);
    float dotProduct5 = dot(g_sh9[2].wyz, direction1);
    float4 product4 = direction1.yzzx * direction1.xyzz;
    float dotProduct6 = dot(g_sh9[3], product4);
    float dotProduct7 = dot(g_sh9[4], product4);
    float3 product5 = g_sh9[6].xyz * (direction1.x * direction1.x - direction1.y * direction1.y);
    float sum14 = min(abs(dotProduct1) * 2.0, 1.0) * 0.5 + 0.5;
    float4 pMREMSample = g_PMREM.SampleLevel(g_PMREMSml_shared, (sum11 - sum2 * value) * 0.054 + direction1, sum14
        * max(product3 * g_PMREMSettings.x + g_PMREMSettings.y, 0.0));
    bool condition2 = 0.0 >= g_PMREMSettings.z;
    float value5 = exp2(pMREMSample.w * 9.0);
    float factor2 = saturate(envBRDFLutSample.z - value4);
    float factor3 = saturate(product.x);
    float3 product6 = blended
        * (sum13 * (condition2 ? value5 * (pMREMSample.xyz * pMREMSample.xyz) * 0.125 : pMREMSample.xyz)) * factor3;
    float sum15 = power.z * max(product5.z + dot(g_sh9[5], product4) + (dotProduct5 + g_sh9[2].x), 0.0001) * factor2
        + product6.z;
    float sum16 = sum12 * sum12 + max(0.3 - sqrt(glossMapSample.y) * 1.3, 0.0);
    float value6 = max(sum16, 0.01597927);
    float value7 = min(value6 * value6, 1.0);
    float product7 = value7 * value7;
    float sum17 = (factor1 * product7 - factor1) * factor1 + 1.0;
    float ratio = product7 / (sum17 * sum17 * 3.1415925);
    float product8 = value7 * 0.5;
    float sum18 = 1.0 - value7 * 0.5;
    float ratio1 = 0.25 / ((abs(dotProduct1) * sum18 + product8) * (factor * sum18 + product8) + 1.1755e-38);
    float3 sum19 = (1.0 - product.y * sum13) * exp2(dotProduct2 * (dotProduct2 * -5.55473 - 6.98316)) + product.y
        * sum13;
    float sum20 = sum16 * (dotProduct2 * dotProduct2) * 2.5 - 1.0;
    float product9 = factor * (factor * -5.55473 - 6.98316);
    float value8 = exp2(abs(dotProduct1) * (abs(dotProduct1) * -5.55473 - 6.98316));
    float product10 = (sum20 * exp2(product9) + 1.0) * (sum20 * value8 + 1.0) * 0.3183099 * (1.0 - value4);
    float3 product11 = product2 * (power * (factor * product10) + factor * (factor3 * (ratio1 * ratio) * sum19))
        * value3;
    float sum21 = product11.x
        + (power.x * max(product5.x + dotProduct6 + (dotProduct3 + g_sh9[0].x), 0.0001) * factor2 + product6.x);
    float sum22 = product11.y
        + (power.y * max(product5.y + dotProduct7 + (dotProduct4 + g_sh9[1].x), 0.0001) * factor2 + product6.y);

    output.sv_target0 = float4((sum21 * input.texcoord5.w + input.texcoord5.x) * g_specMult,
        (sum22 * input.texcoord5.w + input.texcoord5.y) * g_specMult,
        ((product11.z + sum15) * input.texcoord5.w + input.texcoord5.z) * g_specMult, 1.0);

    return output;
}

PS_OUTPUT fxo_entry2(VS_OUTPUT input, uniform bool AlphaTestEnable)
{
    PS_OUTPUT output;
    float3 direction = normalize(input.texcoord4 - g_cameraPos.xyz);
    float dotProduct = dot(direction, input.texcoord2);
    float dotProduct1 = dot(direction, input.texcoord3);
    float sum = input.texcoord0.x - -dotProduct * g_depth;
    float sum1 = input.texcoord0.y - dotProduct1 * g_depth;
    float2 sum2 = g_layer1MaskSpeed * g_time.x * 0.005 + tex2D(normalSampler, float2(sum, sum1)).xz;
    float4 shapeMapSample = tex2D(shapeSampler, float2(sum, sum1));
    float product = tex2D(glossSampler, sum2).z * shapeMapSample.w
        * abs(dot(normalize(shapeMapSample.xyz * 2.0 - 1.0), -direction));
    float product1 = -dotProduct * g_thikness2 * 0.025;
    float product2 = dotProduct1 * g_thikness2 * 0.025;
    float2 value = 0.0;
    int index = 4;

    [loop]
    while (index >= 1)
    {
        float value1 = float(index);

        value += tex2D(advancedDataSampler,
            float2(input.texcoord0.x - value1 * product1 - -dotProduct * g_depth2, input.texcoord0.y - value1
            * product2 - dotProduct1 * g_depth2)).zy;
        index = int(value1 - 1.0);
    }

    float product3 = value.x * (1.0 - (sin(g_time.x * g_layer2MaskSpeed + value.y * 5.0) + 1.0) * 0.5);
    float sum3 = 1.0 - (1.0 - input.texcoord5.w);

    output.sv_target0 = float4(product * (sum3 * g_filterColor.xyz) * g_filterMult + sum3
        * (product3 * 0.25 * g_filterColor2.xyz) * g_filterMult2, 1.0);

    return output;
}

technique ColorTransparent < int renderType = 0; int channelType = 1; bool skinned = false; bool instanced = false; bool dualUV = false; >
{
    pass renderPass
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
        VertexShader = compile vs_4_0 fxo_entry0();
        PixelShader = compile ps_4_0 fxo_entry1(alphaTestEnable);
    }
    pass AdditivePass
    {
        RenderState = RenderState
        {
            BlendEnable = true;
            SrcBlend = ONE;
            DestBlend = SRC_ALPHA;
            BlendOp = ADD;
            SrcBlendAlpha = ONE;
            DestBlendAlpha = ONE;
            BlendOpAlpha = ADD;
            DepthAccess = READ;
            DepthBias = 0.0;
            SlopeScaledDepthBias = 0.0;
            DepthFunc = GEQUAL;
            CullMode = CCW;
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
        PixelShader = compile ps_4_0 fxo_entry2(alphaTestEnable);
    }
}

