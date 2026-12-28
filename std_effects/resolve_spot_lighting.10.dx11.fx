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
bool g_visualizeSplits;
float4 g_albedoConversions < bool exposed = true; string name = "Albedo conversion params"; string desc = "To convert albedo"; string groupName = "Material Settings.Conversion Params"; float4 range = {0, 10, 0.001, 3}; > = float4(0.05, 0.95, 0.7, 0.3);
float4 g_glossConversions < bool exposed = true; string name = "Gloss conversion params"; string desc = "To convert gloss"; string groupName = "Material Settings.Conversion Params"; float4 range = {0, 10, 0.001, 3}; > = float4(0.05, 0.75, 0.5, 2.0);
float4 g_metallicConversions < bool exposed = true; string name = "Metallic conversion params"; string desc = "To convert metallic"; string groupName = "Material Settings.Conversion Params"; float4 range = {0, 10, 0.001, 3}; > = float4(0.02, 0.6, 2.0, 1.5);
float4 g_kernelSize;
SpotLight g_spotLight;
float g_coneApproximationError = 0.1;
bool g_spotInstancing;
float4 g_dynamicShadowAtlasUVRanges;
float4 g_staticShadowAtlasUVRanges;
float4x4 g_shadowMatrix;
float g_shadowBiasStatic;
float g_shadowBiasDynamic;
float g_shadowFarPlane;
bool g_debugDisable;

// --- selection variables ($Selection) ---
shared selection bool g_writeGBufferVelocity : WriteGBufferVelocity = false : [true, false];
shared selection int g_maxAnisotropy : MaxAnisotropy = 1 : [16, 8, 4, 2, 1];
shared selection int g_mipMapLodBias : MipMapLodBias = 0 : [0, 1, 2];
shared selection StateColorMask g_shadowColorWriteMask : ShadowColorWriteMask = ALL : [ALL, NONE];
shared selection bool g_useSlopeScaledDepthBias : UseSlopeScaledDepthBias = false : [true, false];
shared selection bool g_enableStochasticFlakes : StochasticFlakesEnabled = false : [true, false];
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
selection bool g_enableSSAO = false : [true, false];
selection int g_shadowTypeFlags = 0 : [0, 1, 2, 3];
selection int g_shadowFilteringQuality = 0 : [0, 1, 2, 3];
selection bool g_showOverdraw = false : [false];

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
Texture2D g_dynamicShadowAtlas;
Texture2D g_staticShadowAtlas;

SamplerState SS_FILTER_POINT_ADDRESS_CLAMP_shared {
        AddressU = CLAMP;
        AddressV = CLAMP;
        AddressW = CLAMP;
        MinFilter = POINT;
        MagFilter = POINT;
        MipFilter = POINT;
        MaxAnisotropy = 1;
        MipLODBias = 0.0;
};
SamplerComparisonState SS_SHADOW_MAP_CMP_shared {
        AddressU = BORDER;
        AddressV = BORDER;
        AddressW = BORDER;
        MinFilter = POINT;
        MagFilter = LINEAR;
        MipFilter = LINEAR;
        MaxAnisotropy = 1;
        MipLODBias = 0.0;
        ComparisonFunc = LESS;
};
SamplerState SS_SHADOW_MAP_GATHER_shared {
        AddressU = CLAMP;
        AddressV = CLAMP;
        AddressW = CLAMP;
        MinFilter = POINT;
        MagFilter = LINEAR;
        MipFilter = LINEAR;
        MaxAnisotropy = 1;
        MipLODBias = 0.0;
};
sampler g_depthBasedEffectsTextureLinearSmlSampler = sampler_state
{
    Texture = g_depthBasedEffectsTexture;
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

sampler g_normalsGGXRoughSampler = sampler_state
{
    Texture = g_normalsGGXRough;
    SamplerState = SamplerState {
        AddressU = WRAP;
        AddressV = WRAP;
        AddressW = WRAP;
        MinFilter = POINT;
        MagFilter = POINT;
        MipFilter = LINEAR;
        MaxAnisotropy = 1;
        MipLODBias = 0.0;
    };
};

float4 fxo_size_g_dynamicShadowAtlas(uint level)
{
    float fxo_width, fxo_height, fxo_levels;
    g_dynamicShadowAtlas.GetDimensions(level, fxo_width, fxo_height, fxo_levels);
    return float4(fxo_width, fxo_height, 0.0, fxo_levels);
}

float4 fxo_size_g_staticShadowAtlas(uint level)
{
    float fxo_width, fxo_height, fxo_levels;
    g_staticShadowAtlas.GetDimensions(level, fxo_width, fxo_height, fxo_levels);
    return float4(fxo_width, fxo_height, 0.0, fxo_levels);
}

struct VS_OUTPUT
{
    float4 sv_position0 : SV_Position0;
    float4 texcoord0 : TEXCOORD0;
    float4 texcoord1 : TEXCOORD1;
    float4 texcoord2 : TEXCOORD2;
    float4 texcoord3 : TEXCOORD3;
};

struct PS_OUTPUT
{
    float4 sv_target0 : SV_Target0;
};

struct VS_INPUT
{
    float3 position0 : POSITION0;
};

struct VS_INPUT_1
{
    float3 position0 : POSITION0;
    uint sv_instanceid0 : SV_InstanceID0;
};

VS_OUTPUT fxo_entry0(VS_INPUT input)
{
    VS_OUTPUT output;
    float2 product = (g_coneApproximationError + 1.0) * g_spotLight.attenuation.w * input.position0.xy;
    float product1 = g_spotLight.attenuation.y * input.position0.z;
    float2 product2 = product * g_spotLight.orientation.yz;
    float2 product3 = g_spotLight.orientation.xz * product.yx;
    float sum1 = g_spotLight.orientation.w * product1 + (product3.x - product2.x);
    float2 product4 = g_spotLight.orientation.w * product;
    float sum = product4.y + (product3.y - product1 * g_spotLight.orientation.x);
    float sum2 = product4.x + (g_spotLight.orientation.y * product1 - product2.y);
    float sum3 = g_spotLight.orientation.y * sum1 - sum * g_spotLight.orientation.z;
    float sum4 = g_spotLight.orientation.z * sum2 - sum1 * g_spotLight.orientation.x;
    float sum5 = g_spotLight.orientation.x * sum - sum2 * g_spotLight.orientation.y;

    output.sv_position0 = mul(float4(float3(sum3 * 2.0 + product.x + g_spotLight.position.x, sum4 * 2.0 + product.y
        + g_spotLight.position.y, sum5 * 2.0 + product1 + g_spotLight.position.z), 1.0), g_jitteredViewProjMat);
    output.texcoord0 = g_spotLight.position;
    output.texcoord1 = g_spotLight.colour;
    output.texcoord2 = g_spotLight.attenuation;
    output.texcoord3 = g_spotLight.orientation;

    return output;
}

PS_OUTPUT fxo_entry1(VS_OUTPUT input)
{
    PS_OUTPUT output;

    output.sv_target0 = 0.0;

    return output;
}

PS_OUTPUT fxo_entry2(VS_OUTPUT input, uniform bool EnableSSAO, uniform bool EnableStochasticFlakes,
    uniform int ShadowFilteringQuality, uniform int ShadowTypeFlags, uniform bool ShowOverdraw)
{
    PS_OUTPUT output;
    float2 product = input.sv_position0.xy * g_screen.zw;
    float4 gBufferChannel0Sample = g_GBufferChannel0.SampleLevel(SS_FILTER_POINT_ADDRESS_CLAMP_shared, product, 0.0);
    float4 gBufferChannel2Sample = g_GBufferChannel2.SampleLevel(SS_FILTER_POINT_ADDRESS_CLAMP_shared, product, 0.0);
    float3 power = pow(gBufferChannel2Sample.xyz, g_gammaCorrection.x);
    float3 direction = normalize(g_GBufferChannel1.SampleLevel(SS_FILTER_POINT_ADDRESS_CLAMP_shared, product, 0.0).xyz
        * 2.0 - 1.0);
    float4 transformed = mul(float4(float3(product / g_DRRParams.xy - g_TAAParams.xy, 1.0
        / g_hierarchicalZMap.SampleLevel(SS_FILTER_POINT_ADDRESS_CLAMP_shared, product, 0.0).x), 1.0),
        g_worldReconstructionMat);
    float3 ratio = transformed.xyz / transformed.w;
    float power1 = pow(gBufferChannel0Sample.x, g_gammaCorrection.x);
    float3 sum4 = input.texcoord0.xyz - ratio;
    float vectorLength = length(sum4);
    float3 direction2 = normalize(sum4);
    float2 product5 = input.texcoord3.yz * 0.0;
    float2 product6 = input.texcoord3.xz * 0.0;
    float product7 = input.texcoord3.w * 0.0;
    float sum5 = product7 + (product6.y - input.texcoord3.x);
    float sum6 = input.texcoord3.w + (product6.x - product5.x);
    float sum7 = product7 + (input.texcoord3.y - product5.y);
    float sum8 = (input.texcoord3.y * sum6 - sum5 * input.texcoord3.z) * 2.0 + 0.0;
    float sum9 = (input.texcoord3.z * sum7 - sum6 * input.texcoord3.x) * 2.0 + 0.0;
    float sum10 = (input.texcoord3.x * sum5 - sum7 * input.texcoord3.y) * 2.0 + 1.0;
    float value8 = vectorLength < input.texcoord2.y * 0.6666667 ? 1.0 / dot(sum4, sum4) : input.texcoord2.x
        * vectorLength - input.texcoord2.y * input.texcoord2.x;
    float product8 = saturate(value8)
        * saturate((dot(float3(-sum8, -sum9, -sum10), direction2) - input.texcoord2.z) / (1.0 - input.texcoord2.z));
    float3 direction3 = normalize(g_cameraPos.xyz - ratio);
    float value9 = ceil(gBufferChannel0Sample.w * 255.0);
    float value10 = value9 >= 128.0 ? value9 - 128.0 : value9;
    float value11 = value10 >= 64.0 ? value10 - 64.0 : value10;
    float value12 = value11 >= 32.0 ? value11 - 32.0 : value11;
    bool condition = value12 - float(int(value12) / 8) * 8.0 == 6.0;
    bool condition2 = abs(0.011764707 - gBufferChannel2Sample.w) < 0.00001 && condition;
    float value15 = condition2 ? gBufferChannel0Sample.z : 0.0;

    output.sv_target0.w = 0.0;

    float3 product1;

    if (!EnableSSAO && ShadowTypeFlags != 0)
    {
        product1 = log2(gBufferChannel2Sample.xyz) * g_gammaCorrection.x;
    }

    bool condition1;
    bool2 condition5;
    float value13, value16;
    float3 ratio8;
    float4 transformed1;

    if (ShadowTypeFlags != 0)
    {
        condition1 = gBufferChannel2Sample.w == 0.007843138 && condition;
        value13 = condition1 ? gBufferChannel0Sample.z : 0.0;
        value16 = float(condition2 ? 2 : condition1 ? 1 : 0);
        transformed1 = mul(float4(ratio, 1.0), g_shadowMatrix);
        ratio8 = transformed1.xyz / transformed1.w;
        condition5 = 1.0 < abs(ratio8.xy);
    }

    float product2;

    if (EnableStochasticFlakes)
    {
        product2 = gBufferChannel0Sample.y * gBufferChannel0Sample.y;

        if (g_lightingQuality == 0 && g_writeGBufferVelocityBranch)
        {
            float3 sum = g_cameraPos.xyz - ratio;
            float value1 = max(1.0 - product2 * 200.0, 0.0);
            float value2 = value1 * value1 != 0.0 ? 1.0 : 0.0;
            float sum1 = 1.0 - min(length(sum) * 0.01, 1.0);
            float3 sum2 = tex2Dlod(g_normalsGGXRoughSampler, float4(ratio.xz * g_flakesParams.y, 0.0, 0.0)).xyz * 2.0
                - 1.0;
            float2 sum3 = direction.xz + sum2.xy;
            float3 direction1 = normalize(float3(sum3.x, direction.y * sum2.z, sum3.y));
            float dotProduct = dot(direction1, normalize(normalize(sum) - normalize(ratio - input.texcoord0.xyz)));
            float value3 = max(value2 * (0.0025000002 / (1.0 - dotProduct * dotProduct * 0.9975)) - g_flakesParams.x,
                0.0);
            float value4 = value3 * value3 != 0.0 ? 1.0 : 0.0;

            product2 = lerp(product2, g_flakesParams.z * sum1, value4);
            direction = lerp(lerp(direction, direction1, value4), direction1, value2 * (sum1 * g_flakesParams.w));
        }
    }

    float value;
    float2 value5;
    float3 product3, product4;

    if (EnableSSAO)
    {
        value = min(g_SSAOParams[0].z
            * (tex2Dlod(g_depthBasedEffectsTextureLinearSmlSampler, float4(product, 0.0, 0.0)).x - 1.0) + 1.0, 1.0);

        if (ShadowTypeFlags == 0)
        {
            product3 = value * power;
            product4 = value * product3;
        }
    }
    else if (ShadowTypeFlags == 0)
    {
        value5 = power.yz;
    }

    float value55, value60, product37, product38, sum51, value62, sum52, sum53;
    float2 value6;
    float3 direction6, value59;

    if (ShadowTypeFlags == 0)
    {
        float value7;

        if (EnableSSAO)
        {
            value5 = product4.yx;
            value7 = product4.z;
        }
        else
        {
            value7 = power.x;
        }

        if (EnableSSAO)
        {
            value6 = product4.xz;
        }
        else
        {
            value6 = power.xz;
        }

        direction6 = normalize(direction2 + direction3);

        float dotProduct4 = dot(direction2, direction6);
        float value53;

        if (EnableStochasticFlakes)
        {
            value53 = sqrt(product2);
        }
        else
        {
            value53 = abs(gBufferChannel0Sample.y);
        }

        float value54;

        if (EnableStochasticFlakes)
        {
            value54 = -product2;
        }
        else
        {
            value54 = -gBufferChannel0Sample.y * gBufferChannel0Sample.y;
        }

        float sum42 = value54 + 1.0;

        value55 = min(power1 * power1 * 3.2, 1.0);

        float value56;

        if (EnableSSAO)
        {
            value56 = max(max(product4.z, product4.y), product4.x);
        }
        else
        {
            value56 = max(max(power.z, power.y), power.x);
        }

        float sum43 = value56 + 0.004;
        float2 sum44 = value55 * (value5 / sum43 - 1.0) + 1.0;
        float sum45 = value55 * (value7 / sum43 - 1.0) + 1.0;
        float value57 = exp2(dotProduct4 * (dotProduct4 * -5.55473 - 6.98316));
        float sum46 = (1.0 - power1 * sum45) * value57 + sum45 * power1;
        float2 sum47 = (1.0 - power1 * sum44) * value57 + sum44 * power1;
        float value58;

        if (!EnableSSAO)
        {
            value58 = sum46;
        }
        else
        {
            value58 = sum47.y;
        }

        if (!EnableSSAO)
        {
            sum46 = sum47.y;
        }
        else
        {
            power = product3 * value;
        }

        value59 = condition2 ? lerp(lerp(power1, power, power1), 1.0, value57) : float3(value58, sum47.x, sum46);
        value60 = min(power1 * 50.0, 1.0);

        float sum49 = sum42 * sum42 + max(0.3 - value53 * 1.3, 0.0);
        float value61 = max(sum49, 0.01597927);
        float factor5 = saturate(value61 * value61 + input.texcoord0.w / vectorLength * 0.33333334);

        product37 = factor5 * factor5;
        product38 = factor5 * 0.5;
        sum51 = 1.0 - factor5 * 0.5;
        value62 = max(1.0 - sum49 * sum49, 0.001);
        sum52 = value62 * 4.0 + 1.0;
        sum53 = sum49 * (dotProduct4 * dotProduct4) * 2.5 - 1.0;
    }

    float dotProduct1 = dot(direction, direction2);
    float dotProduct2 = dot(direction, direction3);
    float value64;
    float3 value52, product39;

    if (ShadowTypeFlags == 0)
    {
        float factor = saturate(dotProduct1);
        float factor4 = saturate(dot(direction, direction6));
        float sum48 = 1.0001 - factor4 * factor4;
        float product36 = sum48 * sum48;
        float ratio7 = 1.0 / ((abs(dotProduct2) + factor - factor * abs(dotProduct2)) * 4.0);
        float sum50 = (factor4 * product37 - factor4) * factor4 + 1.0;
        float ratio9 = product37 / (sum50 * sum50 * 3.1415925);
        float ratio10 = 0.25 / ((abs(dotProduct2) * sum51 + product38) * (factor * sum51 + product38) + 1.1755e-38);
        float ratio11 = -(factor4 * factor4 / sum48) / value62;
        float blended = lerp(ratio9, (exp2(ratio11 * 1.442695) * 4.0 / product36 + 1.0) / sum52, value15);
        float sum54 = sum53 * exp2(factor * (factor * -5.55473 - 6.98316)) + 1.0;
        float sum55 = sum53 * exp2(abs(dotProduct2) * (abs(dotProduct2) * -5.55473 - 6.98316)) + 1.0;
        float value63;

        if (!EnableStochasticFlakes)
        {
            value63 = sum55;
        }
        else
        {
            value63 = sum54;
            sum54 = sum55;
        }

        value64 = max(factor * ((1.0 - (condition2 ? power1 : value55)) * (value63 * sum54 * 0.3183099)), 0.0);
        product39 = factor * (value60
            * ((condition2 ? lerp(ratio10, ratio7, value15) : ratio10) * (condition2 ? blended : ratio9)) * value59);
    }
    else
    {
        float value14;
        float3 product9, product10;

        if (EnableSSAO)
        {
            value14 = condition1 ? 1.0 : value;
            product9 = power * value14;
            product10 = value14 * product9;
        }
        else
        {
            product10 = power.zxy;
        }

        if (EnableSSAO)
        {
            power = product10;
        }

        float value51;

        if (value16 == 1.0)
        {
            float product13, sum17;

            if (!EnableStochasticFlakes)
            {
                float value17 = max(1.0 - gBufferChannel0Sample.y * gBufferChannel0Sample.y, 0.003921569);

                product13 = value17 * value17;
                sum17 = product13 * 2.0;
            }

            float sum11 = 1.5707963 - abs(dotProduct2) * 0.156583;
            float value19 = sqrt(1.0 - abs(dotProduct2));
            float value20 = dotProduct2 >= 0.0 ? value19 * sum11 : 3.1415925 - sum11 * value19;
            float sum12 = 1.5707963 - abs(dotProduct1) * 0.156583;
            float sum13 = 1.0 - abs(dotProduct1);
            float value21 = sqrt(sum13);
            float product11 = sum12 * value21;
            bool condition3 = dotProduct1 >= 0.0;
            float value22 = cos(abs(1.5707963 - value20
                - (1.5707963 - (condition3 ? product11 : 3.1415925 - sum12 * value21))) * 0.5);
            float3 sum14 = direction2 - dotProduct1 * direction;
            float3 sum15 = direction3 - dotProduct2 * direction;
            float product12 = dot(sum14, sum15) * rsqrt(dot(sum14, sum14) * dot(sum15, sum15) + 0.0001);
            float3 sum16 = product12 * float3(0.5, -3.65, 17.0) + float3(0.5, -3.98, -16.78);
            float value23 = sqrt(saturate(sum16.x));
            float2 ratio1 = float2(1.19, 0.8) / value22;
            float sum19 = dotProduct2 + dotProduct1;
            float sum20 = -(value23 * 0.997551 * sqrt(1.0 - dotProduct2 * dotProduct2) - dotProduct2 * 0.06994285)
                * -0.1398857 + sum19;
            float product16 = sum20 * sum20 * -0.5;
            float sum21 = 1.0 - sqrt(saturate(dot(direction3, direction2) * 0.5 + 0.5));
            float product18 = sum21 * sum21;
            float sum22 = sum21 * (product18 * product18) * 0.9534794 + 0.04652057;
            float sum23 = value13 * 2.0;
            float2 sum24 = sum19 + float2(-0.035, -0.14);
            float2 product19 = sum24 * sum24 * -0.5;
            float ratio2 = 1.0 / (value22 * 0.36 + ratio1.x);
            float product20 = (ratio2 * (0.6 - product12 * 0.8) + 1.0) * value23;
            float sum25 = 1.0 - value22 * sqrt(max(1.0 - product20 * product20, 0.0));
            float product21 = sum25 * sum25;
            float sum26 = 1.0 - (sum25 * (product21 * product21) * 0.9534794 + 0.04652057);
            float product22 = sum26 * sum26;
            float product23 = ratio2 * product20;
            float ratio3 = sqrt(1.0 - product23 * product23) * 0.5 / value22;
            float2 value27 = exp2(sum16.yz * 1.442695);
            float sum27 = 1.0 - value22 * 0.5;
            float product26 = sum27 * sum27;
            float sum28 = sum27 * (product26 * product26) * 0.9534794 + 0.04652057;
            float sum29 = 1.0 - sum28;
            float product27 = sum29 * sum29;
            float3 direction4 = normalize(sum15);
            float product29 = power1
                * (lerp(saturate((dot(direction4, direction2) + 1.0) * 0.25), sum13, 0.33) * 0.3183099);
            float sum18;

            if (EnableStochasticFlakes)
            {
                float value18 = min(max(1.0 - product2, 0.003921569), 1.0);

                product13 = value18 * value18;
                sum18 = product13 * 2.0;
            }

            float3 product14 = product13 * float3(0.5, 1.2533141, 5.0132565);
            float2 product15 = value23 * product13 * float2(1.4142135, 3.5449076);
            float product17 = product15.x * product15.x;
            float product24 = product22
                * (exp2(product19.x / (product14.x * product14.x) * 1.442695) / product14.y * value27.x);
            float product25 = value23 * (exp2(product16 / product17 * 1.442695) / product15.y) * sum22 * sum23 * 0.25;
            float value28;

            if (EnableStochasticFlakes)
            {
                value28 = sum18 * sum18;
            }
            else
            {
                value28 = sum17 * sum17;
            }

            float product28 = sum28 * product27 * (value27.y * (exp2(product19.y / value28 * 1.442695) / product14.z));
            float value25;
            float3 value24, power2, value29, power3, value32, value33;

            if (!EnableSSAO)
            {
                value24 = exp2(product1 * ratio3);
                value29 = exp2(product1 * ratio1.y);
                value32 = sqrt(power);
            }
            else
            {
                power2 = pow(product10, ratio3);
                power3 = pow(product10, ratio1.y);
                value33 = sqrt(product10);
                value25 = power2.x;
            }

            float value30;
            float2 value26;

            if (!EnableSSAO)
            {
                value25 = value24.z;
                value26 = value24.xy;
            }
            else
            {
                value26 = power2.yz;
                value30 = power3.x;
            }

            float value34;
            float2 value31;

            if (!EnableSSAO)
            {
                value30 = value29.z;
                value31 = value29.xy;
            }
            else
            {
                value31 = power3.yz;
                value34 = value33.x;
            }

            float2 value35;

            if (!EnableSSAO)
            {
                value34 = value32.z;
                value35 = value32.xy;
            }
            else
            {
                value35 = value33.yz;
            }

            float value36 = min(-(value34 * product29 + (product28 * value30 + (product25 + value25 * product24))),
                0.0);
            float2 value37 = min(-(value35 * product29 + (product28 * value31 + (product25 + value26 * product24))),
                0.0);

            if (EnableSSAO)
            {
                value51 = saturate(value14 * 2.0 + abs(dotProduct1) - 1.0);
            }
            else
            {
                value52 = float3(-value37, -value36);
            }

            if (EnableSSAO)
            {
                value52 = float3(-value36, -value37);
            }
        }
        else
        {
            float3 direction5 = normalize(direction2 + direction3);
            float factor1 = saturate(dotProduct1);
            float factor2 = saturate(dot(direction, direction5));
            float dotProduct3 = dot(direction2, direction5);
            float value38;

            if (EnableStochasticFlakes)
            {
                value38 = -product2;
            }
            else
            {
                value38 = -gBufferChannel0Sample.y * gBufferChannel0Sample.y;
            }

            float sum30 = value38 + 1.0;
            float value39;

            if (EnableStochasticFlakes)
            {
                value39 = sqrt(product2);
            }
            else
            {
                value39 = abs(gBufferChannel0Sample.y);
            }

            float value40 = min(power1 * power1 * 3.2, 1.0);
            float value43 = exp2(dotProduct3 * (dotProduct3 * -5.55473 - 6.98316));
            bool condition4 = value16 == 2.0;
            float3 value46;

            if (EnableSSAO)
            {
                value46 = product9 * value14;
            }
            else
            {
                value46 = power;
            }

            float product30 = factor2 * factor2;
            float sum33 = 1.0001 - factor2 * factor2;
            float product31 = sum33 * sum33;
            float ratio4 = 1.0 / ((abs(dotProduct2) + factor1 - factor1 * abs(dotProduct2)) * 4.0);
            float value47 = min(power1 * 50.0, 1.0);
            float sum34 = sum30 * sum30 + max(0.3 - value39 * 1.3, 0.0);
            float value48 = max(sum34, 0.01597927);
            float factor3 = saturate(value48 * value48 + input.texcoord0.w / vectorLength * 0.33333334);
            float product32 = factor3 * factor3;
            float sum35 = (factor2 * product32 - factor2) * factor2 + 1.0;
            float ratio5 = product32 / (sum35 * sum35 * 3.1415925);
            float product33 = factor3 * 0.5;
            float sum36 = 1.0 - factor3 * 0.5;
            float ratio6 = 0.25 / ((abs(dotProduct2) * sum36 + product33) * (factor1 * sum36 + product33) + 1.1755e-38);
            float value49 = max(1.0 - sum34 * sum34, 0.001);
            float sum37 = exp2(-(product30 / sum33) / value49 * 1.442695) * 4.0 / product31 + 1.0;
            float sum38 = value49 * 4.0 + 1.0;
            float sum39 = sum34 * (dotProduct3 * dotProduct3) * 2.5 - 1.0;
            float sum40 = sum39 * exp2(factor1 * (factor1 * -5.55473 - 6.98316)) + 1.0;
            float sum41 = sum39 * exp2(abs(dotProduct2) * (abs(dotProduct2) * -5.55473 - 6.98316)) + 1.0;
            float value50;

            if (!EnableStochasticFlakes)
            {
                value50 = sum41;
            }
            else
            {
                value50 = sum40;
                sum40 = sum41;
            }

            float product34 = value47
                * ((condition4 ? lerp(ratio6, ratio4, value15) : ratio6)
                * (condition4 ? lerp(ratio5, sum37 / sum38, value15) : ratio5));
            float product35 = factor1 * ((1.0 - (condition4 ? power1 : value40)) * (value50 * sum40 * 0.3183099));
            float value41, value42;

            if (EnableSSAO)
            {
                value41 = max(product10.z, product10.y);

                if (EnableStochasticFlakes)
                {
                    value42 = max(product10.x, value41);
                }
            }
            else
            {
                value42 = max(max(power.z, power.y), power.x);
            }

            if (EnableSSAO && !EnableStochasticFlakes)
            {
                value42 = max(value41, product10.x);
            }

            float3 sum31 = value40 * (product10 / (value42 + 0.004) - 1.0) + 1.0;
            float3 sum32 = (1.0 - power1 * sum31) * value43 + power1 * sum31;
            float value45;
            float2 value44;

            if (!EnableSSAO)
            {
                value45 = sum32.z;
            }
            else
            {
                value45 = sum32.y;
                value44 = sum32.xz;
            }

            if (!EnableSSAO)
            {
                value44 = sum32.yx;
            }
            else
            {
                value51 = 1.0;
            }

            value52 = power * max(product35, 0.0) + factor1
                * (product34 * (condition4 ? lerp(lerp(power1, value46, power1), 1.0, value43)
                : float3(value44.x, value45, value44.y)));
        }

        if (EnableSSAO)
        {
            product8 *= value51;
        }
    }

    float value66;

    if (ShadowTypeFlags == 0)
    {
        value66 = value5.x * value64 + product39.y;
    }
    else
    {
        value66 = value52.y;
    }

    float2 value65;

    if (ShadowTypeFlags == 0)
    {
        value65 = value6 * value64 + product39.xz;
    }
    else
    {
        value65 = value52.xz;
    }

    float product40 = product8 * (value65.x * input.texcoord1.x);
    float product41 = product8 * (value66 * input.texcoord1.y);
    float product42 = product8 * (value65.y * input.texcoord1.z);

    if (ShadowTypeFlags != 0)
    {
        if (!(condition5.y || condition5.x || transformed1.w < 0.0))
        {
            float2 sum56 = ratio8.xy * float2(0.5, -0.5) + 0.5;
            float product43 = g_shadowFarPlane * 0.2;
            float sum57 = g_shadowFarPlane - 0.2;
            float ratio12 = product43 / (g_shadowFarPlane - ratio8.z * sum57);
            float2 product44 = g_kernelSize.xy * 2.0;
            float2 product45 = -g_kernelSize.xy * 2.0;
            float sum60, ratio15;
            float2 blended2, sum63, ratio14;
            float4 staticShadowAtlasSize;

            if (ShadowTypeFlags == 1 || ShadowTypeFlags == 3)
            {
                float sum58 = ratio12 - g_shadowBiasStatic * ratio12;

                sum60 = (sum58 - 0.2) * g_shadowFarPlane / (sum57 * sum58) - 0.000015;
                blended2 = lerp(g_staticShadowAtlasUVRanges.xz, g_staticShadowAtlasUVRanges.yw, sum56);
                sum63 = product44 + g_staticShadowAtlasUVRanges.xz;

                if (ShadowFilteringQuality == 1 || ShadowFilteringQuality == 3)
                {
                    staticShadowAtlasSize = fxo_size_g_staticShadowAtlas(0u);
                    ratio14 = 1.0 / staticShadowAtlasSize.xy;

                    if (ShadowFilteringQuality == 3)
                    {
                        ratio15 = product43 / (g_shadowFarPlane - sum60 * sum57);
                    }
                }
            }

            float ratio17;

            if (ShadowFilteringQuality == 3)
            {
                ratio17 = rcp(g_shadowFarPlane * 0.05);
            }

            float sum61, ratio16;
            float2 value67, sum64, ratio13;
            float4 dynamicShadowAtlasSize;

            if (ShadowTypeFlags >= 2)
            {
                float sum59 = ratio12 - g_shadowBiasDynamic * ratio12;

                sum61 = (sum59 - 0.2) * g_shadowFarPlane / (sum57 * sum59) - 0.000015;

                float2 blended1 = lerp(g_dynamicShadowAtlasUVRanges.xz, g_dynamicShadowAtlasUVRanges.yw, sum56);
                float2 sum62 = product44 + g_dynamicShadowAtlasUVRanges.xz;

                sum64 = product45 + g_dynamicShadowAtlasUVRanges.yw;

                if (ShadowFilteringQuality == 2 || ShadowFilteringQuality == 3 || !EnableSSAO
                    && !EnableStochasticFlakes || ShadowTypeFlags != 2)
                {
                    value67 = min(sum64, max(blended1, sum62));

                    if (ShadowFilteringQuality == 3)
                    {
                        ratio16 = product43 / (g_shadowFarPlane - sum61 * sum57);
                    }
                }

                if (ShadowFilteringQuality == 1 || ShadowFilteringQuality == 3)
                {
                    dynamicShadowAtlasSize = fxo_size_g_dynamicShadowAtlas(0u);
                    ratio13 = 1.0 / dynamicShadowAtlasSize.xy;
                }

                if (ShadowFilteringQuality != 2 && ShadowFilteringQuality != 3 && ShadowTypeFlags == 2
                    && (EnableSSAO || EnableStochasticFlakes))
                {
                    blended2 = blended1;
                    sum63 = sum62;
                }
            }

            if (ShadowTypeFlags == 1 || ShadowTypeFlags == 3)
            {
                sum64 = product45 + g_staticShadowAtlasUVRanges.yw;
            }

            float2 value68;

            if (ShadowFilteringQuality != 2 && ShadowFilteringQuality != 3 && ShadowTypeFlags != 3
                && (EnableSSAO || EnableStochasticFlakes))
            {
                value68 = max(sum63, blended2);
            }
            else if (ShadowTypeFlags == 1 || ShadowTypeFlags == 3)
            {
                value68 = max(blended2, sum63);
            }

            bool condition14, condition18;
            bool3 condition8;
            float product50, sum82, sum94, sum95, product58, value95, value103, dotProduct6, sum117, dotProduct8,
                sum118, sum120, sum121, sum122, dotProduct9, sum123, value111, product67, sum137, sum138, sum105,
                sum112;
            float2 value69, sum76, sum77, sum85, value76, product51, product52, value80, product53, sum78, value77;
            float3 value82, sum127, value110;
            float4 sum86, value83, staticShadowAtlasSample4, staticShadowAtlasSample5, staticShadowAtlasSample6;

            if (EnableSSAO && ShadowFilteringQuality <= 1 || EnableStochasticFlakes && ShadowFilteringQuality <= 1
                || ShadowTypeFlags != 2)
            {
                value69 = min(sum64, value68);

                if ((ShadowFilteringQuality == 1 || ShadowFilteringQuality == 3)
                    && (ShadowTypeFlags == 1 || ShadowTypeFlags == 3))
                {
                    float2 sum67 = value69 * staticShadowAtlasSize.xy + 0.5;
                    float2 value72 = floor(sum67);
                    float2 sum74 = sum67 - value72;
                    float2 product49 = ratio14 * (value72 - 0.5);

                    sum76 = 3.0 - sum74 * 2.0;
                    sum77 = sum74 * (ShadowFilteringQuality == 1 ? 2.0 : 3.0) + 1.0;
                    product58 = sum77.y * sum77.x;
                    sum85 = (sum74 / sum77 + (ShadowFilteringQuality == 1 ? 1.0 : 2.0)) * ratio14 + product49;

                    float2 sum75, value73, sum79;

                    if (ShadowFilteringQuality == 3)
                    {
                        sum75 = 4.0 - sum74 * 3.0;
                        product50 = sum75.y * sum75.x;
                        product51 = sum75 * 7.0;
                        sum79 = (sum74 + 3.0) * 0.14285715 * ratio14 + product49;
                        product52 = sum75 * sum77.yx;
                        value77 = frac(sum79 * staticShadowAtlasSize.xy + 0.5);

                        float4 sum90 = ratio15 - product43
                            / (g_shadowFarPlane - g_staticShadowAtlas.GatherRed(SS_SHADOW_MAP_GATHER_shared, sum79)
                            * sum57);
                        bool4 condition11 = sum90 >= 0.0;
                        float4 value85 = condition11 ? 1.0 : 0.0;
                        float2 sum91 = value77.x * ((condition11.xw ? -1.0 : -0.0) + value85.yz) + value85.xw;

                        product53 = sum77 * 7.0;

                        float4 sum92 = ratio15 - product43
                            / (g_shadowFarPlane - g_staticShadowAtlas.GatherRed(SS_SHADOW_MAP_GATHER_shared,
                            float2(sum85.x, sum79.y)) * sum57);
                        bool4 condition12 = sum92 >= 0.0;
                        float4 value86 = condition12 ? 1.0 : 0.0;

                        staticShadowAtlasSample4 = g_staticShadowAtlas.GatherRed(SS_SHADOW_MAP_GATHER_shared, sum85);
                        sum105 = ratio15 - product43 / (g_shadowFarPlane - staticShadowAtlasSample4.w * sum57);
                        condition14 = sum105 >= 0.0;
                        value95 = condition14 ? 1.0 : 0.0;
                        dotProduct6 = dot(value85, sum90);
                        sum117 = value85.w + (value85.z + (value85.y + value85.x));
                        dotProduct8 = dot(value86, sum92);
                        sum118 = value86.w + (value86.z + (value86.y + value86.x));
                        value80 = frac(sum85 * staticShadowAtlasSize.xy + 0.5);

                        float2 sum93 = value80.x * ((condition12.xw ? -1.0 : -0.0) + value86.yz) + value86.xw;

                        sum94 = 1.0 - lerp(sum93.y, sum93.x, value77.y);
                        staticShadowAtlasSample6 = g_staticShadowAtlas.GatherRed(SS_SHADOW_MAP_GATHER_shared,
                            float2(sum79.x, sum85.y));
                        sum127 = ratio15 - product43 / (g_shadowFarPlane - staticShadowAtlasSample6.xyz * sum57);

                        bool3 condition22 = sum127 >= 0.0;

                        value111 = condition22.x ? -1.0 : -0.0;
                        value110 = condition22 ? 1.0 : 0.0;
                        sum137 = 1.0 - lerp(sum91.y, sum91.x, value77.y);
                    }
                    else
                    {
                        value73 = (2.0 - sum74) / sum76 - 1.0;
                    }

                    if (ShadowFilteringQuality == 3)
                    {
                        value73 = sum76 / sum75 - 2.0;
                    }

                    sum78 = value73 * ratio14 + product49;

                    if (ShadowFilteringQuality == 3)
                    {
                        float4 sum80 = ratio15 - product43
                            / (g_shadowFarPlane - g_staticShadowAtlas.GatherRed(SS_SHADOW_MAP_GATHER_shared, sum78)
                            * sum57);
                        bool4 condition6 = sum80 >= 0.0;
                        float4 value75 = condition6 ? 1.0 : 0.0;

                        value76 = frac(sum78 * staticShadowAtlasSize.xy + 0.5);

                        float2 sum81 = value76.x * ((condition6.xw ? -1.0 : -0.0) + value75.yz) + value75.xw;

                        sum82 = 1.0 - lerp(sum81.y, sum81.x, value76.y);

                        float4 sum83 = ratio15 - product43
                            / (g_shadowFarPlane - g_staticShadowAtlas.GatherRed(SS_SHADOW_MAP_GATHER_shared,
                            float2(sum79.x, sum78.y)) * sum57);
                        bool4 condition7 = sum83 >= 0.0;
                        float4 value78 = condition7 ? 1.0 : 0.0;
                        float2 sum84 = value77.x * ((condition7.xw ? -1.0 : -0.0) + value78.yz) + value78.xw;

                        sum86 = ratio15 - product43
                            / (g_shadowFarPlane - g_staticShadowAtlas.GatherRed(SS_SHADOW_MAP_GATHER_shared,
                            float2(sum85.x, sum78.y)) * sum57);
                        condition8 = sum86.xyw >= 0.0;
                        value82 = condition8 ? 1.0 : 0.0;

                        float4 sum87 = ratio15 - product43
                            / (g_shadowFarPlane - g_staticShadowAtlas.GatherRed(SS_SHADOW_MAP_GATHER_shared,
                            float2(sum78.x, sum79.y)) * sum57);
                        bool4 condition9 = sum87 >= 0.0;

                        value83 = condition9 ? 1.0 : 0.0;

                        float2 sum88 = value76.x * ((condition9.xw ? -1.0 : -0.0) + value83.yz) + value83.xw;

                        sum95 = value80.x * ((condition8.x ? -1.0 : -0.0) + value82.y) + value82.x;
                        staticShadowAtlasSample5 = g_staticShadowAtlas.GatherRed(SS_SHADOW_MAP_GATHER_shared,
                            float2(sum78.x, sum85.y));
                        sum112 = ratio15 - product43 / (g_shadowFarPlane - staticShadowAtlasSample5.w * sum57);
                        condition18 = sum112 >= 0.0;
                        value103 = condition18 ? 1.0 : 0.0;
                        sum120 = dot(value78, sum83) + dot(value75, sum80);
                        sum121 = value78.w + (value78.z + (value78.y + value78.x))
                            + (value75.w + (value75.z + (value75.y + value75.x)));
                        sum122 = value82.y + value82.x;
                        dotProduct9 = dot(value83, sum87);
                        sum123 = value83.z + (value83.y + value83.x);
                        product67 = product51.y * (1.0 - lerp(sum84.y, sum84.x, value76.y));
                        sum138 = 1.0 - lerp(sum88.y, sum88.x, value77.y);
                    }
                }
            }

            if (ShadowTypeFlags != 1
                && (ShadowFilteringQuality == 1 && (!EnableSSAO && !EnableStochasticFlakes || ShadowTypeFlags != 2)
                || ShadowFilteringQuality == 3))
            {
                value69 = value67;
            }

            bool condition29;
            bool2 condition17;
            float product48, sum161, value87, value88, product57, value98, sum110, value100, value102, product64,
                dotProduct5, dotProduct7, sum124, dotProduct10, sum125, sum129, sum131, product68, dotProduct11,
                sum134, sum135, dotProduct12, sum136, dotProduct13, sum139, sum140, value132;
            float2 sum70, sum71, sum104, product62, value97, product63, sum111, value101, product65, value109, sum72,
                value79;
            float3 ratio18, sum128;
            float4 dynamicShadowAtlasSample1, dynamicShadowAtlasSample2, dynamicShadowAtlasSample3, ratio19;

            if ((ShadowFilteringQuality == 1 || ShadowFilteringQuality == 3) && ShadowTypeFlags >= 2)
            {
                float2 sum66 = value69 * dynamicShadowAtlasSize.xy + 0.5;
                float2 value70 = floor(sum66);
                float2 sum68 = sum66 - value70;
                float2 product47 = ratio13 * (value70 - 0.5);

                sum70 = 3.0 - sum68 * 2.0;
                sum71 = sum68 * (ShadowFilteringQuality == 1 ? 2.0 : 3.0) + 1.0;
                product57 = sum71.y * sum71.x;
                sum104 = (sum68 / sum71 + (ShadowFilteringQuality == 1 ? 1.0 : 2.0)) * ratio13 + product47;

                float2 sum69, value71, sum73;

                if (ShadowFilteringQuality == 3)
                {
                    sum69 = 4.0 - sum68 * 3.0;
                    product48 = sum69.y * sum69.x;
                    product62 = sum71 * 7.0;
                    product63 = sum69 * 7.0;
                    dynamicShadowAtlasSample2 = g_dynamicShadowAtlas.GatherRed(SS_SHADOW_MAP_GATHER_shared, sum104);
                    value97 = frac(sum104 * dynamicShadowAtlasSize.xy + 0.5);
                    sum110 = ratio16 - product43 / (g_shadowFarPlane - dynamicShadowAtlasSample2.x * sum57);

                    bool condition16 = sum110 >= 0.0;

                    value100 = condition16 ? 1.0 : 0.0;
                    value102 = condition16 ? -1.0 : -0.0;
                    sum73 = (sum68 + 3.0) * 0.14285715 * ratio13 + product47;
                    dynamicShadowAtlasSample1 = g_dynamicShadowAtlas.GatherRed(SS_SHADOW_MAP_GATHER_shared,
                        float2(sum73.x, sum104.y));
                    value79 = frac(sum73 * dynamicShadowAtlasSize.xy + 0.5);

                    if (ShadowTypeFlags == 3)
                    {
                        value98 = value79.x;
                    }
                    else
                    {
                        value98 = value97.x;
                    }

                    float4 sum115 = ratio16 - product43
                        / (g_shadowFarPlane - g_dynamicShadowAtlas.GatherRed(SS_SHADOW_MAP_GATHER_shared,
                        float2(sum104.x, sum73.y)) * sum57);
                    bool4 condition20 = sum115 >= 0.0;
                    float4 value105 = condition20 ? 1.0 : 0.0;

                    product65 = sum69 * sum71.yx;

                    float2 sum119 = value97.x * ((condition20.xw ? -1.0 : -0.0) + value105.yz) + value105.xw;

                    sum124 = 1.0 - lerp(sum119.y, sum119.x, value79.y);
                    dotProduct10 = dot(value105, sum115);
                    sum125 = value105.w + (value105.z + (value105.y + value105.x));

                    float4 sum114 = ratio16 - product43
                        / (g_shadowFarPlane - g_dynamicShadowAtlas.GatherRed(SS_SHADOW_MAP_GATHER_shared, sum73)
                        * sum57);
                    bool4 condition19 = sum114 >= 0.0;
                    float4 value104 = condition19 ? 1.0 : 0.0;
                    float2 sum116 = value79.x * ((condition19.xw ? -1.0 : -0.0) + value104.yz) + value104.xw;

                    sum135 = 1.0 - lerp(sum116.y, sum116.x, value79.y);
                    dotProduct12 = dot(value104, sum114);
                    sum136 = value104.w + (value104.z + (value104.y + value104.x));

                    if (ShadowTypeFlags == 3)
                    {
                        ratio18 = product43 / (g_shadowFarPlane - dynamicShadowAtlasSample2.yzw * sum57);
                        sum111 = ratio16 - ratio18.yz;
                        condition17 = sum111 >= 0.0;
                        value101 = condition17 ? 1.0 : 0.0;
                        ratio19 = product43 / (g_shadowFarPlane - dynamicShadowAtlasSample1 * sum57);
                    }
                }
                else
                {
                    value71 = (2.0 - sum68) / sum70 - 1.0;
                }

                if (ShadowFilteringQuality == 3)
                {
                    value71 = sum70 / sum69 - 2.0;
                }

                sum72 = value71 * ratio13 + product47;

                if (ShadowFilteringQuality == 3)
                {
                    float2 value81 = frac(sum72 * dynamicShadowAtlasSize.xy + 0.5);

                    if (ShadowTypeFlags == 3)
                    {
                        value88 = value81.x;
                    }
                    else
                    {
                        value88 = value79.x;
                    }

                    float4 sum89 = ratio16 - product43
                        / (g_shadowFarPlane - g_dynamicShadowAtlas.GatherRed(SS_SHADOW_MAP_GATHER_shared, sum72)
                        * sum57);
                    bool4 condition10 = sum89 >= 0.0;
                    float4 value84 = condition10 ? 1.0 : 0.0;
                    float2 sum96 = value81.x * ((condition10.xw ? -1.0 : -0.0) + value84.yz) + value84.xw;
                    float sum106 = value84.y + value84.x;

                    dynamicShadowAtlasSample3 = g_dynamicShadowAtlas.GatherRed(SS_SHADOW_MAP_GATHER_shared,
                        float2(sum72.x, sum73.y));

                    float4 sum103 = ratio16 - product43
                        / (g_shadowFarPlane - g_dynamicShadowAtlas.GatherRed(SS_SHADOW_MAP_GATHER_shared,
                        float2(sum73.x, sum72.y)) * sum57);
                    bool4 condition13 = sum103 >= 0.0;
                    float4 value94 = condition13 ? 1.0 : 0.0;
                    float2 sum107 = value79.x * ((condition13.xw ? -1.0 : -0.0) + value94.yz) + value94.xw;

                    product64 = product63.y * (1.0 - lerp(sum107.y, sum107.x, value81.y));
                    dotProduct5 = dot(value94, sum103);

                    float sum113 = value94.w + (value94.z + (value94.y + value94.x));
                    float dynamicShadowAtlasX;

                    if (ShadowTypeFlags == 2)
                    {
                        dynamicShadowAtlasX = dynamicShadowAtlasSample1.x;
                    }
                    else
                    {
                        dynamicShadowAtlasX = dynamicShadowAtlasSample3.x;
                    }

                    float4 sum108 = ratio16 - product43
                        / (g_shadowFarPlane - g_dynamicShadowAtlas.GatherRed(SS_SHADOW_MAP_GATHER_shared,
                        float2(sum104.x, sum72.y)) * sum57);
                    bool4 condition15 = sum108 >= 0.0;
                    float4 value99 = condition15 ? 1.0 : 0.0;
                    float2 sum109 = value97.x * ((condition15.xw ? -1.0 : -0.0) + value99.yz) + value99.xw;

                    dotProduct7 = dot(value99, sum108);
                    sum128 = ratio16 - product43 / (g_shadowFarPlane - dynamicShadowAtlasSample3.yzw * sum57);

                    bool2 condition21 = sum128.yz >= 0.0;

                    value109 = condition21 ? 1.0 : 0.0;
                    sum129 = value81.x * ((condition21.y ? -1.0 : -0.0) + value109.x) + value109.y;
                    sum131 = 1.0 - lerp(sum109.y, sum109.x, value81.y);

                    float4 sum132 = ratio16 - product43
                        / (g_shadowFarPlane - g_dynamicShadowAtlas.GatherRed(SS_SHADOW_MAP_GATHER_shared,
                        float2(sum72.x, sum104.y)) * sum57);
                    bool4 condition23 = sum132 >= 0.0;
                    float4 value114 = condition23 ? 1.0 : 0.0;
                    float2 sum133 = value81.x * ((condition23.xw ? -1.0 : -0.0) + value114.yz) + value114.xw;

                    product68 = (1.0 - lerp(sum133.y, sum133.x, value97.y)) * product65.x;
                    dotProduct11 = dot(value114, sum132);
                    sum134 = value114.w + (value114.z + (value114.y + value114.x));
                    dotProduct13 = dot(value84, sum89);
                    sum139 = sum113 + (value84.w + (value84.z + sum106))
                        + (value99.w + (value99.z + (value99.y + value99.x)));
                    sum140 = 1.0 - lerp(sum96.y, sum96.x, value81.y);
                    sum161 = ratio16 - product43 / (g_shadowFarPlane - dynamicShadowAtlasX * sum57);
                    condition29 = sum161 >= 0.0;
                    value132 = condition29 ? 1.0 : 0.0;

                    if (ShadowTypeFlags == 2)
                    {
                        value87 = value81.x;
                    }
                }
            }

            bool condition28, condition24, condition26;
            float value96, value113, sum130, product70, product72, ratio22, dotProduct14, sum153, ratio23,
                dotProduct15, sum155, sum158, sum159, product71, value126, value117, value123, ratio20;
            float2 ratio21, ratio24, value119, value128;

            if (ShadowFilteringQuality == 3)
            {
                if (ShadowTypeFlags == 1 || ShadowTypeFlags == 3)
                {
                    value87 = value80.x;
                }
                else
                {
                    product58 = product57;
                }

                float2 staticShadowAtlasYz;

                if (ShadowTypeFlags == 1 || ShadowTypeFlags == 3)
                {
                    staticShadowAtlasYz = staticShadowAtlasSample4.yz;
                }
                else
                {
                    staticShadowAtlasYz = dynamicShadowAtlasSample1.zy;
                }

                if (ShadowTypeFlags == 1 || ShadowTypeFlags == 3)
                {
                    value96 = product52.x;
                }
                else
                {
                    value96 = product62.y;
                }

                float staticShadowAtlasX;

                if (ShadowTypeFlags == 1 || ShadowTypeFlags == 3)
                {
                    staticShadowAtlasX = staticShadowAtlasSample5.x;
                }
                else
                {
                    staticShadowAtlasX = dynamicShadowAtlasSample1.w;
                }

                float2 staticShadowAtlasYz1;

                if (ShadowTypeFlags == 1 || ShadowTypeFlags == 3)
                {
                    staticShadowAtlasYz1 = staticShadowAtlasSample5.yz;
                }
                else
                {
                    staticShadowAtlasYz1 = dynamicShadowAtlasSample2.zy;
                }

                float value112, staticShadowAtlasX1;

                if (ShadowTypeFlags == 1 || ShadowTypeFlags == 3)
                {
                    staticShadowAtlasX1 = staticShadowAtlasSample4.x;
                }
                else
                {
                    staticShadowAtlasX1 = dynamicShadowAtlasSample2.w;
                    value112 = sum128.x;
                }

                if (ShadowTypeFlags == 1 || ShadowTypeFlags == 3)
                {
                    value112 = sum86.z;
                }

                value113 = value112 >= 0.0 ? 1.0 : 0.0;

                float staticShadowAtlasW;

                if (ShadowTypeFlags == 1 || ShadowTypeFlags == 3)
                {
                    staticShadowAtlasW = staticShadowAtlasSample6.w;
                }
                else
                {
                    staticShadowAtlasW = dynamicShadowAtlasSample3.x;
                }

                ratio20 = product43 / (g_shadowFarPlane - staticShadowAtlasX * sum57);
                ratio21 = product43 / (g_shadowFarPlane - staticShadowAtlasYz * sum57);
                ratio22 = product43 / (g_shadowFarPlane - staticShadowAtlasW * sum57);
                ratio23 = product43 / (g_shadowFarPlane - staticShadowAtlasX1 * sum57);
                ratio24 = product43 / (g_shadowFarPlane - staticShadowAtlasYz1 * sum57);

                if (ShadowTypeFlags == 1 || ShadowTypeFlags == 3)
                {
                    sum130 = value82.z + (value113 + sum122) + sum121 + (value83.w + sum123) + sum117 + sum118;

                    float sum145 = ratio15 - ratio20;

                    condition24 = sum145 >= 0.0;
                    value117 = condition24 ? 1.0 : 0.0;

                    float2 sum146 = ratio15 - ratio21;

                    value119 = sum146 >= 0.0 ? 1.0 : 0.0;

                    float sum150 = ratio15 - ratio22;

                    condition26 = sum150 >= 0.0;
                    value123 = condition26 ? 1.0 : 0.0;
                    dotProduct14 = dot(float4(value110, value123), float4(sum127, sum150));
                    sum153 = value123 + (value110.z + (value110.y + value110.x));

                    float sum154 = ratio15 - ratio23;

                    condition28 = sum154 >= 0.0;
                    value126 = condition28 ? 1.0 : 0.0;
                    dotProduct15 = dot(float4(value126, value119, value95), float4(sum154, sum146, sum105));
                    sum155 = value95 + (value119.y + (value119.x + value126));

                    float2 sum156 = ratio15 - ratio24;

                    value128 = sum156 >= 0.0 ? 1.0 : 0.0;
                    sum158 = value103 + (value128.y + (value128.x + value117));
                    sum159 = sum120 + dot(float4(value82.xy, value113, value82.z), sum86) + dotProduct9 + dotProduct6
                        + dotProduct8 + dot(float4(value117, value128, value103), float4(sum145, sum156, sum112));
                }
            }
            else
            {
                float product56, product59, staticShadowAtlasSample, product60, staticShadowAtlasSample1, sum100,
                    product69, staticShadowAtlasSample7, staticShadowAtlasSample8, staticShadowAtlasSample10,
                    product61, sum102, sum99;
                float2 product46, sum65, product54;
                float3 sum98, product55;

                if (ShadowFilteringQuality == 1 && (ShadowTypeFlags == 1 || ShadowTypeFlags == 3))
                {
                    product54 = sum76 * sum77.yx;
                    staticShadowAtlasSample1 = g_staticShadowAtlas.SampleCmpLevelZero(SS_SHADOW_MAP_CMP_shared, sum78,
                        sum60);
                }
                else if (ShadowFilteringQuality == 0 || ShadowFilteringQuality == 2)
                {
                    product55 = g_kernelSize.xyx
                        * (ShadowFilteringQuality == 0 ? float3(-0.6, -0.6, 0.6) : float3(-0.84, -1.2, 0.84));
                    product56 = g_kernelSize.y * 0.0;
                    product59 = g_kernelSize.x * 0.0;
                    product61 = g_kernelSize.y * (ShadowFilteringQuality == 0 ? 0.6 : 0.84);

                    if (ShadowFilteringQuality == 0 && (EnableSSAO || EnableStochasticFlakes) || ShadowTypeFlags != 2)
                    {
                        sum98 = product55 + value69.xyx;
                        sum99 = product56 + value69.y;
                        sum100 = product59 + value69.x;
                        sum102 = product61 + value69.y;

                        float value90;

                        if (ShadowFilteringQuality == 0 && (ShadowTypeFlags == 1 || ShadowTypeFlags == 3))
                        {
                            value90 = sum98.x;
                        }
                        else if (ShadowTypeFlags == 1 || ShadowTypeFlags == 3)
                        {
                            value90 = sum100;
                        }

                        if (ShadowTypeFlags == 1 || ShadowTypeFlags == 3)
                        {
                            staticShadowAtlasSample = g_staticShadowAtlas.SampleCmpLevelZero(SS_SHADOW_MAP_CMP_shared,
                                float2(value90, sum98.y), sum60);

                            if (ShadowFilteringQuality == 2)
                            {
                                staticShadowAtlasSample10 = g_staticShadowAtlas.SampleCmpLevelZero(SS_SHADOW_MAP_CMP_shared, float2(sum98.x, sum102), sum60);
                            }
                        }
                    }

                    if (ShadowFilteringQuality == 2)
                    {
                        product46 = g_kernelSize.x * float2(1.2, -1.2);
                        product60 = g_kernelSize.y * 1.2;
                        product69 = g_kernelSize.y * -0.84;

                        if (ShadowTypeFlags == 1 || ShadowTypeFlags == 3)
                        {
                            sum65 = product46 + value69.x;

                            float sum141 = product69 + value69.y;

                            staticShadowAtlasSample7 = g_staticShadowAtlas.SampleCmpLevelZero(SS_SHADOW_MAP_CMP_shared,
                                float2(sum98.z, sum141), sum60);
                            staticShadowAtlasSample8 = g_staticShadowAtlas.SampleCmpLevelZero(SS_SHADOW_MAP_CMP_shared,
                                float2(sum98.x, sum141), sum60);
                        }
                    }
                }

                float value74, value92;

                if (ShadowFilteringQuality == 1 && (ShadowTypeFlags == 1 || ShadowTypeFlags == 3))
                {
                    value74 = sum78.x;
                }
                else if (ShadowFilteringQuality == 2 && (ShadowTypeFlags == 1 || ShadowTypeFlags == 3))
                {
                    value74 = sum65.x;
                    value92 = product60 + value69.y;
                }

                if (ShadowFilteringQuality == 1 && (ShadowTypeFlags == 1 || ShadowTypeFlags == 3))
                {
                    value92 = sum78.y;
                    sum99 = sum85.y;
                }

                float staticShadowAtlasSample9, value91;

                if ((ShadowFilteringQuality == 1 || ShadowFilteringQuality == 2)
                    && (ShadowTypeFlags == 1 || ShadowTypeFlags == 3))
                {
                    staticShadowAtlasSample9 = g_staticShadowAtlas.SampleCmpLevelZero(SS_SHADOW_MAP_CMP_shared,
                        float2(value74, sum99), sum60);

                    if (ShadowFilteringQuality == 1)
                    {
                        sum100 = sum85.x;
                    }
                    else
                    {
                        value91 = sum98.z;
                    }
                }

                if (ShadowFilteringQuality <= 1 && (ShadowTypeFlags == 1 || ShadowTypeFlags == 3))
                {
                    value91 = sum100;

                    if (ShadowFilteringQuality == 1)
                    {
                        sum102 = sum85.y;
                    }
                }

                float staticShadowAtlasSample2, staticShadowAtlasSample3, staticShadowAtlasSample11, factor6;

                if (ShadowTypeFlags == 1 || ShadowTypeFlags == 3)
                {
                    staticShadowAtlasSample3 = g_staticShadowAtlas.SampleCmpLevelZero(SS_SHADOW_MAP_CMP_shared,
                        float2(value91, sum102), sum60);

                    float value89;

                    if (ShadowFilteringQuality == 0)
                    {
                        value89 = sum98.z;
                    }
                    else if (ShadowFilteringQuality == 2)
                    {
                        value89 = sum65.y;
                    }

                    float sum143;

                    if (ShadowFilteringQuality == 0 || ShadowFilteringQuality == 2)
                    {
                        staticShadowAtlasSample11 = g_staticShadowAtlas.SampleCmpLevelZero(SS_SHADOW_MAP_CMP_shared,
                            float2(value89, sum99), sum60);

                        if (ShadowFilteringQuality == 2)
                        {
                            sum143 = staticShadowAtlasSample11 * 0.110858
                                + (g_staticShadowAtlas.SampleCmpLevelZero(SS_SHADOW_MAP_CMP_shared, value69, sum60)
                                * 0.120892 + staticShadowAtlasSample9 * 0.110858);
                        }
                    }

                    if (ShadowFilteringQuality == 1 || ShadowFilteringQuality == 2)
                    {
                        staticShadowAtlasSample2 = g_staticShadowAtlas.SampleCmpLevelZero(SS_SHADOW_MAP_CMP_shared,
                            float2(sum100, value92), sum60);

                        if (ShadowFilteringQuality == 2)
                        {
                            factor6 = min(staticShadowAtlasSample7 * 0.11105
                                + (staticShadowAtlasSample8 * 0.11105
                                + (staticShadowAtlasSample10 * 0.11105
                                + (staticShadowAtlasSample3 * 0.11105
                                + (staticShadowAtlasSample * 0.110858
                                + (staticShadowAtlasSample2 * 0.110858 + sum143))))), 1.0);
                        }
                    }
                }

                float sum101, sum142, dynamicShadowAtlasSample5, dynamicShadowAtlasSample8;
                float2 sum97;
                float3 sum126;

                if (ShadowFilteringQuality != 1 && ShadowTypeFlags != 1
                    && (!EnableSSAO && !EnableStochasticFlakes || ShadowTypeFlags != 2 || ShadowFilteringQuality != 0))
                {
                    sum100 = product59 + value67.x;
                    sum101 = product61 + value67.y;
                    sum126 = product55 + value67.xyx;
                    sum99 = product56 + value67.y;

                    if (ShadowFilteringQuality == 2)
                    {
                        dynamicShadowAtlasSample5 = g_dynamicShadowAtlas.SampleCmpLevelZero(SS_SHADOW_MAP_CMP_shared,
                            float2(sum126.z, sum101), sum61);
                        sum97 = product46 + value67.x;
                        sum142 = product69 + value67.y;
                        dynamicShadowAtlasSample8 = g_dynamicShadowAtlas.SampleCmpLevelZero(SS_SHADOW_MAP_CMP_shared,
                            float2(sum126.z, sum142), sum61);
                    }
                }
                else if (ShadowFilteringQuality == 1 && ShadowTypeFlags >= 2)
                {
                    sum100 = sum72.x;
                }

                float value93;

                if (ShadowFilteringQuality == 2 && ShadowTypeFlags >= 2)
                {
                    value93 = product60 + value67.y;
                }
                else if (ShadowFilteringQuality == 0
                    && (ShadowTypeFlags == 2 && !EnableSSAO && !EnableStochasticFlakes || ShadowTypeFlags == 3))
                {
                    value93 = sum101;
                }
                else if (ShadowFilteringQuality == 1 && ShadowTypeFlags >= 2)
                {
                    value93 = sum72.y;
                }

                float dynamicShadowAtlasSample, dynamicShadowAtlasSample7;
                float2 product66;

                if (ShadowTypeFlags != 1
                    && (!EnableSSAO && !EnableStochasticFlakes || ShadowTypeFlags != 2 || ShadowFilteringQuality != 0))
                {
                    dynamicShadowAtlasSample = g_dynamicShadowAtlas.SampleCmpLevelZero(SS_SHADOW_MAP_CMP_shared,
                        float2(sum100, value93), sum61);

                    float value107;

                    if (ShadowFilteringQuality == 1)
                    {
                        sum101 = sum104.y;
                    }
                    else if (ShadowFilteringQuality == 2)
                    {
                        value107 = sum126.x;
                    }

                    if (ShadowFilteringQuality == 1)
                    {
                        value107 = sum72.x;
                    }

                    if (ShadowFilteringQuality == 1 || ShadowFilteringQuality == 2)
                    {
                        dynamicShadowAtlasSample7 = g_dynamicShadowAtlas.SampleCmpLevelZero(SS_SHADOW_MAP_CMP_shared,
                            float2(value107, sum101), sum61);

                        if (ShadowFilteringQuality == 1)
                        {
                            product66 = sum70 * sum71.yx;
                            sum100 = sum104.x;
                        }
                        else
                        {
                            sum102 = sum126.y;
                        }

                        if (ShadowFilteringQuality == 1)
                        {
                            sum102 = sum72.y;
                        }
                    }
                }

                float dynamicShadowAtlasSample4, value108;

                if (ShadowTypeFlags == 2 && (EnableSSAO || EnableStochasticFlakes) || ShadowFilteringQuality != 0
                    && ShadowTypeFlags >= 2)
                {
                    dynamicShadowAtlasSample4 = g_dynamicShadowAtlas.SampleCmpLevelZero(SS_SHADOW_MAP_CMP_shared,
                        float2(sum100, sum102), sum61);

                    if (ShadowFilteringQuality == 1)
                    {
                        sum99 = sum104.y;
                    }
                    else if (ShadowFilteringQuality == 0)
                    {
                        value108 = sum98.z;
                    }

                    if (ShadowFilteringQuality == 1)
                    {
                        value108 = sum104.x;
                    }
                    else if (ShadowFilteringQuality == 2)
                    {
                        value108 = sum97.y;
                    }
                }
                else if (ShadowTypeFlags >= 2)
                {
                    value108 = sum126.z;
                }

                float dynamicShadowAtlasSample9, factor7;

                if (ShadowTypeFlags >= 2)
                {
                    dynamicShadowAtlasSample9 = g_dynamicShadowAtlas.SampleCmpLevelZero(SS_SHADOW_MAP_CMP_shared,
                        float2(value108, sum99), sum61);

                    float value106;

                    if (ShadowFilteringQuality == 0 && ShadowTypeFlags == 2 && (EnableSSAO || EnableStochasticFlakes))
                    {
                        value106 = sum98.x;
                    }
                    else if (ShadowFilteringQuality == 0 || ShadowFilteringQuality == 2)
                    {
                        value106 = sum126.x;
                    }

                    if (ShadowFilteringQuality == 0)
                    {
                        if (ShadowTypeFlags == 2 && (EnableSSAO || EnableStochasticFlakes))
                        {
                            sum142 = sum98.y;
                        }
                        else
                        {
                            sum142 = sum126.y;
                        }
                    }

                    if (ShadowFilteringQuality == 0 || ShadowFilteringQuality == 2)
                    {
                        float dynamicShadowAtlasSample6 = g_dynamicShadowAtlas.SampleCmpLevelZero(SS_SHADOW_MAP_CMP_shared, float2(value106, sum142), sum61);

                        if (ShadowFilteringQuality == 0)
                        {
                            float dynamicShadowAtlasX1;

                            if (ShadowTypeFlags == 2 && (EnableSSAO || EnableStochasticFlakes))
                            {
                                dynamicShadowAtlasX1 = dynamicShadowAtlasSample4;
                            }
                            else
                            {
                                dynamicShadowAtlasX1 = dynamicShadowAtlasSample;
                            }

                            product71 = (dynamicShadowAtlasX1
                                + (dynamicShadowAtlasSample9 + dynamicShadowAtlasSample6)) * 0.33333334;
                        }
                        else
                        {
                            float sum144 = dynamicShadowAtlasSample9 * 0.110858
                                + (g_dynamicShadowAtlas.SampleCmpLevelZero(SS_SHADOW_MAP_CMP_shared, value67, sum61)
                                * 0.120892 + g_dynamicShadowAtlas.SampleCmpLevelZero(SS_SHADOW_MAP_CMP_shared,
                                float2(sum97.x, sum99), sum61) * 0.110858);

                            factor7 = min(dynamicShadowAtlasSample8 * 0.11105
                                + (dynamicShadowAtlasSample6 * 0.11105
                                + (dynamicShadowAtlasSample7 * 0.11105
                                + (dynamicShadowAtlasSample5 * 0.11105
                                + (dynamicShadowAtlasSample4 * 0.110858
                                + (dynamicShadowAtlasSample * 0.110858 + sum144))))), 1.0);
                        }
                    }
                }

                if (ShadowFilteringQuality == 1 && (ShadowTypeFlags == 1 || ShadowTypeFlags == 3))
                {
                    factor6 = saturate((product58 * staticShadowAtlasSample3
                        + (product54.x * staticShadowAtlasSample9
                        + (sum76.y * sum76.x * staticShadowAtlasSample1 + product54.y * staticShadowAtlasSample2)))
                        * 0.0625);
                }

                if ((ShadowFilteringQuality == 1 || ShadowFilteringQuality == 2)
                    && (ShadowTypeFlags == 1 || ShadowTypeFlags == 3))
                {
                    float value115 = factor6 * factor6;

                    product70 = value115 * (3.0 - factor6 * 2.0);
                }

                if (ShadowFilteringQuality == 1 && ShadowTypeFlags >= 2)
                {
                    factor7 = saturate((product57 * dynamicShadowAtlasSample9
                        + (product66.x * dynamicShadowAtlasSample7
                        + (sum70.y * sum70.x * dynamicShadowAtlasSample + dynamicShadowAtlasSample4 * product66.y)))
                        * 0.0625);
                }

                if ((ShadowFilteringQuality == 1 || ShadowFilteringQuality == 2) && ShadowTypeFlags >= 2)
                {
                    float value116 = factor7 * factor7;

                    product71 = value116 * (3.0 - factor7 * 2.0);
                }
                else if (ShadowFilteringQuality == 0 && (ShadowTypeFlags == 1 || ShadowTypeFlags == 3))
                {
                    product72 = (staticShadowAtlasSample11 + staticShadowAtlasSample + staticShadowAtlasSample3)
                        * 0.33333334;
                }
            }

            float value141, sum173, product75, factor8;

            if (ShadowFilteringQuality == 3)
            {
                float value118;

                if (ShadowTypeFlags == 3)
                {
                    ratio20 = ratio19.x;
                    value118 = ratio19.y;
                }
                else if (ShadowTypeFlags == 2)
                {
                    value118 = ratio21.x;
                }

                float value120;

                if (ShadowTypeFlags == 3)
                {
                    value120 = ratio18.x;
                }
                else if (ShadowTypeFlags == 2)
                {
                    value120 = ratio21.y;
                }

                bool condition27;
                float sum160, value139, sum170, sum169, sum149, value124, sum157, value129, sum162, sum163, blended3,
                    sum166, dotProduct17, sum167, sum171, value131;

                if (ShadowTypeFlags >= 2)
                {
                    float sum147 = ratio16 - ratio20;
                    bool condition25 = sum147 >= 0.0;
                    float value121 = condition25 ? 1.0 : 0.0;
                    float sum148 = ratio16 - value118;
                    float value122 = sum148 >= 0.0 ? 1.0 : 0.0;

                    sum149 = value79.x * ((condition25 ? -1.0 : -0.0) + value122) + value121;

                    float value127;

                    if (ShadowTypeFlags == 3)
                    {
                        ratio23 = ratio19.w;
                        value127 = ratio19.z;
                    }
                    else
                    {
                        value127 = ratio24.x;
                    }

                    sum160 = ratio16 - value127;
                    value131 = sum160 >= 0.0 ? 1.0 : 0.0;

                    float value134;

                    if (ShadowTypeFlags == 2)
                    {
                        value134 = value113;
                    }
                    else
                    {
                        value134 = value132;
                    }

                    float sum164 = ratio16 - value120;
                    float value135 = sum164 >= 0.0 ? 1.0 : 0.0;

                    sum169 = ratio16 - ratio23;

                    bool condition30 = sum169 >= 0.0;

                    value139 = condition30 ? 1.0 : 0.0;
                    sum170 = value98 * ((condition30 ? -1.0 : -0.0) + value131) + value139;

                    float sum151;

                    if (ShadowTypeFlags == 2)
                    {
                        sum151 = ratio16 - ratio22;
                        sum157 = ratio16 - ratio24.y;
                        value129 = sum157 >= 0.0 ? 1.0 : 0.0;
                        dotProduct17 = dot(float4(value132, value135, value122, value121),
                            float4(sum161, sum164, sum148, sum147));
                        sum167 = value121 + (value122 + (value135 + value132));
                    }
                    else
                    {
                        sum151 = sum128.x;
                    }

                    condition27 = sum151 >= 0.0;
                    value124 = condition27 ? 1.0 : 0.0;

                    float value130, value125;

                    if (ShadowTypeFlags == 2)
                    {
                        value125 = value113;
                    }
                    else
                    {
                        value125 = value124;
                        value130 = value122 + value121;
                    }

                    if (ShadowTypeFlags == 2)
                    {
                        value130 = value129 + value100;
                    }
                    else
                    {
                        sum151 = sum161;
                    }

                    float value133;

                    if (ShadowTypeFlags == 2)
                    {
                        value133 = value124;
                    }
                    else
                    {
                        value133 = value132;
                    }

                    sum162 = dotProduct5 + dotProduct13 + dotProduct7
                        + dot(float4(value133, value125, value109), float4(sum151, sum128)) + dotProduct12
                        + dotProduct10 + dotProduct11;
                    sum163 = sum139 + (value109.y + (value109.x + (value134 + value124))) + sum136 + sum125 + sum134;

                    float value136;

                    if (ShadowTypeFlags == 3)
                    {
                        value136 = value124;
                    }
                    else
                    {
                        value136 = value135;
                    }

                    sum166 = value88 * ((condition29 ? -1.0 : -0.0) + value136) + value132;
                    sum171 = value139 + (value131 + value130);

                    if (ShadowTypeFlags == 3)
                    {
                        blended3 = lerp(value97.x * ((condition17.y ? -1.0 : -0.0) + value101.x) + value101.y,
                            value97.x * (value102 + value135) + value100, value97.y);

                        float dotProduct16 = dot(float4(value100, value135, value101), float4(sum110, sum164, sum111));
                        float sum165 = value101.y + (value101.x + (value135 + value100));
                        float sum174 = sum162 + dot(float4(value121, value122, value131, value139),
                            float4(sum147, sum148, sum160, sum169));

                        factor8 = saturate(ratio17 * (rcp(sum165 + (sum171 + sum163)) * (dotProduct16 + sum174)));
                    }
                }

                if (ShadowTypeFlags == 1 || ShadowTypeFlags == 3)
                {
                    condition27 = condition8.z;
                    value124 = value82.z;
                }

                float sum152 = value87 * ((condition27 ? -1.0 : -0.0) + value113) + value124;
                float value137;

                if (ShadowTypeFlags == 1 || ShadowTypeFlags == 3)
                {
                    value137 = lerp(value76.x * ((condition18 ? -1.0 : -0.0) + value128.y) + value103, value76.x
                        * ((condition24 ? -1.0 : -0.0) + value128.x) + value117, value80.y);
                }
                else
                {
                    value137 = lerp(sum149, sum166, value97.y);
                }

                float product73 = (1.0 - value137) * value96;
                float value138;

                if (ShadowTypeFlags == 1 || ShadowTypeFlags == 3)
                {
                    value138 = product73;
                }
                else
                {
                    value138 = product68;
                }

                float value140, value142;

                if (ShadowTypeFlags == 1 || ShadowTypeFlags == 3)
                {
                    product73 = (1.0 - lerp(value77.x * ((condition26 ? -1.0 : -0.0) + value110.z) + value123,
                        value77.x * (value111 + value110.y) + value110.x, value80.y)) * product53.y;
                    value140 = lerp(value80.x * ((condition14 ? -1.0 : -0.0) + value119.y) + value95, value80.x
                        * ((condition28 ? -1.0 : -0.0) + value119.x) + value126, value80.y);
                }
                else
                {
                    value140 = lerp(sum170, value97.x * (value102 + value129) + value100, value97.y);
                    value142 = rcp(sum171 + (sum163 + sum167))
                        * (dot(float4(value100, value129, value131, value139), float4(sum110, sum157, sum160, sum169))
                        + (sum162 + dotProduct17));
                }

                if (ShadowTypeFlags == 1 || ShadowTypeFlags == 3)
                {
                    value142 = rcp(sum155 + (sum153 + (sum158 + sum130))) * (dotProduct15 + (sum159 + dotProduct14));
                }

                float product76 = ratio17 * value142;

                if (ShadowTypeFlags == 2)
                {
                    sum166 = sum152;
                }

                float sum168;

                if (ShadowTypeFlags >= 2)
                {
                    sum168 = sum124 * product62.x
                        + (sum135 * 49.0 + ((1.0 - lerp(sum129, sum166, value79.y)) * product63.x
                        + (sum131 * product65.y + (sum140 * product48 + product64))));

                    if (ShadowTypeFlags == 3)
                    {
                        float sum172 = ((1.0 - blended3) * product57
                            + ((1.0 - lerp(sum170, sum149, value97.y)) * product62.y + (product68 + sum168)))
                            * 0.013888889 - 1.0;

                        value141 = float((0.0 < sum172 ? 1 : 0) + (sum172 < 0.0 ? -1 : 0));
                        sum173 = 1.0 - value141 * sum172;

                        float product74 = sum173 * sum173;

                        product75 = product74 * product74;
                    }
                }

                if (ShadowTypeFlags == 1 || ShadowTypeFlags == 3)
                {
                    sum168 = sum94 * product53.x
                        + (sum137 * 49.0 + (sum138 * product51.x
                        + ((1.0 - lerp(sum152, sum95, value76.y)) * product52.y + (sum82 * product50 + product67))));
                }

                float sum175 = ((1.0 - value140) * product58 + (product73 + (value138 + sum168))) * 0.013888889 - 1.0;
                float value143 = float((0.0 < sum175 ? 1 : 0) + (sum175 < 0.0 ? -1 : 0));
                float sum176 = 1.0 - value143 * sum175;
                float product77 = sum176 * sum176;
                float product78 = product77 * product77;

                product71 = value143 * (1.0
                    - (saturate(product76) * (sum176 - sum176 * product78) + sum176 * product78)) * 0.5 + 0.5;
            }
            else if ((ShadowFilteringQuality == 1 || ShadowFilteringQuality == 2) && ShadowTypeFlags == 1)
            {
                product71 = product70;
            }
            else if (ShadowTypeFlags == 3)
            {
                if (ShadowFilteringQuality == 0)
                {
                    product71 *= product72;
                }
                else
                {
                    product71 *= product70;
                }
            }

            if (ShadowFilteringQuality == 3 && ShadowTypeFlags == 3)
            {
                product71 *= value141 * (1.0 - (factor8 * (sum173 - sum173 * product75) + sum173 * product75)) * 0.5
                    + 0.5;
            }
            else if (ShadowFilteringQuality == 0 && ShadowTypeFlags == 1)
            {
                product71 = product72;
            }

            product42 *= product71;
            product41 *= product71;
            product40 *= product71;
        }
    }

    output.sv_target0.xyz = float3(product40, product41, product42);

    return output;
}

VS_OUTPUT fxo_entry3(VS_INPUT_1 input)
{
    VS_OUTPUT output;
    int value = int(input.sv_instanceid0) * g_instancingParams.x + g_instancingParams.y;
    int3 value1 = value + int3(1, 2, 3);
    float4 instancingStreamSample = g_instancingStream.Load(value);
    float4 instancingStreamSample1 = g_instancingStream.Load(value1.y);
    float2 product = (g_coneApproximationError + 1.0) * instancingStreamSample1.w * input.position0.xy;
    float product1 = instancingStreamSample1.y * input.position0.z;
    float4 instancingStreamSample2 = g_instancingStream.Load(value1.z);
    float2 product2 = product * instancingStreamSample2.yz;
    float2 product3 = instancingStreamSample2.xz * product.yx;
    float2 product4 = instancingStreamSample2.yw * product1;
    float sum1 = product4.y + (product3.x - product2.x);
    float2 product5 = instancingStreamSample2.w * product;
    float sum = product5.y + (product3.y - product1 * instancingStreamSample2.x);
    float sum2 = product5.x + (product4.x - product2.y);
    float sum3 = instancingStreamSample2.y * sum1 - sum * instancingStreamSample2.z;
    float sum4 = instancingStreamSample2.z * sum2 - sum1 * instancingStreamSample2.x;
    float sum5 = instancingStreamSample2.x * sum - sum2 * instancingStreamSample2.y;

    output.sv_position0 = mul(float4(float3(instancingStreamSample.x + (sum3 * 2.0 + product.x),
        instancingStreamSample.y + (sum4 * 2.0 + product.y), instancingStreamSample.z + (sum5 * 2.0 + product1)), 1.0),
        g_jitteredViewProjMat);
    output.texcoord0 = instancingStreamSample;
    output.texcoord1 = g_instancingStream.Load(value1.x);
    output.texcoord2 = instancingStreamSample1;
    output.texcoord3 = instancingStreamSample2;

    return output;
}

technique SPOT
{
    pass CLEAR_STENCIL_PASS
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
            DepthAccess = READ;
            DepthBias = 0.0;
            SlopeScaledDepthBias = 0.0;
            DepthFunc = ALWAYS;
            CullMode = NONE;
            FillMode = SOLID;
            StencilFunc = ALWAYS;
            StencilFail = REPLACE;
            StencilDepthFail = REPLACE;
            StencilPass = REPLACE;
            StencilRef = 0;
            StencilMask = 7;
            StencilWriteMask = 7;
            ColorWriteMask0 = NONE;
            ColorWriteMask1 = NONE;
            ColorWriteMask2 = NONE;
            ColorWriteMask3 = NONE;
            ColorWriteMask4 = NONE;
            MultisampleEnable = false;
            AlphaToCoverage = false;
        };
        VertexShader = compile vs_5 fxo_entry0();
        PixelShader = compile ps_5 fxo_entry1();
    }
    pass STENCIL_PASS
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
            DepthAccess = READ;
            DepthBias = 0.0;
            SlopeScaledDepthBias = 0.0;
            DepthFunc = LEQUAL;
            CullMode = CW;
            FillMode = SOLID;
            StencilFunc = ALWAYS;
            StencilFail = KEEP;
            StencilDepthFail = KEEP;
            StencilPass = INCR;
            StencilRef = 0;
            StencilMask = 7;
            StencilWriteMask = 7;
            ColorWriteMask0 = NONE;
            ColorWriteMask1 = NONE;
            ColorWriteMask2 = NONE;
            ColorWriteMask3 = NONE;
            ColorWriteMask4 = NONE;
            MultisampleEnable = false;
            AlphaToCoverage = false;
        };
        VertexShader = compile vs_5 fxo_entry0();
        PixelShader = compile ps_5 fxo_entry1();
    }
    pass MAIN_PASS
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
            DepthFunc = GEQUAL;
            CullMode = CCW;
            FillMode = SOLID;
            StencilFunc = LESS;
            StencilFail = KEEP;
            StencilDepthFail = DECRSAT;
            StencilPass = KEEP;
            StencilRef = 0;
            StencilMask = 7;
            StencilWriteMask = 0;
            ColorWriteMask0 = ALL;
            ColorWriteMask1 = ALL;
            ColorWriteMask2 = ALL;
            ColorWriteMask3 = ALL;
            ColorWriteMask4 = NONE;
            MultisampleEnable = false;
            AlphaToCoverage = false;
        };
        VertexShader = compile vs_5 fxo_entry0();
        PixelShader = compile ps_5 fxo_entry2(g_enableSSAO, g_enableStochasticFlakes, g_shadowFilteringQuality, g_shadowTypeFlags, g_showOverdraw);
    }
}

technique SPOT_FALLBACK
{
    pass FALLBACK_PASS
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
            DepthFunc = LEQUAL;
            CullMode = CW;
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
        VertexShader = compile vs_5 fxo_entry0();
        PixelShader = compile ps_5 fxo_entry2(g_enableSSAO, g_enableStochasticFlakes, g_shadowFilteringQuality, g_shadowTypeFlags, g_showOverdraw);
    }
}

technique SPOT_INSTANCING
{
    pass CLEAR_STENCIL_PASS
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
            DepthAccess = READ;
            DepthBias = 0.0;
            SlopeScaledDepthBias = 0.0;
            DepthFunc = ALWAYS;
            CullMode = NONE;
            FillMode = SOLID;
            StencilFunc = ALWAYS;
            StencilFail = REPLACE;
            StencilDepthFail = REPLACE;
            StencilPass = REPLACE;
            StencilRef = 0;
            StencilMask = 7;
            StencilWriteMask = 7;
            ColorWriteMask0 = NONE;
            ColorWriteMask1 = NONE;
            ColorWriteMask2 = NONE;
            ColorWriteMask3 = NONE;
            ColorWriteMask4 = NONE;
            MultisampleEnable = false;
            AlphaToCoverage = false;
        };
        VertexShader = compile vs_5 fxo_entry3();
        PixelShader = compile ps_5 fxo_entry1();
    }
    pass STENCIL_PASS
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
            DepthAccess = READ;
            DepthBias = 0.0;
            SlopeScaledDepthBias = 0.0;
            DepthFunc = LEQUAL;
            CullMode = CW;
            FillMode = SOLID;
            StencilFunc = ALWAYS;
            StencilFail = KEEP;
            StencilDepthFail = KEEP;
            StencilPass = INCR;
            StencilRef = 0;
            StencilMask = 7;
            StencilWriteMask = 7;
            ColorWriteMask0 = NONE;
            ColorWriteMask1 = NONE;
            ColorWriteMask2 = NONE;
            ColorWriteMask3 = NONE;
            ColorWriteMask4 = NONE;
            MultisampleEnable = false;
            AlphaToCoverage = false;
        };
        VertexShader = compile vs_5 fxo_entry3();
        PixelShader = compile ps_5 fxo_entry1();
    }
    pass MAIN_PASS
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
            DepthFunc = GEQUAL;
            CullMode = CCW;
            FillMode = SOLID;
            StencilFunc = LESS;
            StencilFail = KEEP;
            StencilDepthFail = DECRSAT;
            StencilPass = KEEP;
            StencilRef = 0;
            StencilMask = 7;
            StencilWriteMask = 0;
            ColorWriteMask0 = ALL;
            ColorWriteMask1 = ALL;
            ColorWriteMask2 = ALL;
            ColorWriteMask3 = ALL;
            ColorWriteMask4 = NONE;
            MultisampleEnable = false;
            AlphaToCoverage = false;
        };
        VertexShader = compile vs_5 fxo_entry3();
        PixelShader = compile ps_5 fxo_entry2(g_enableSSAO, g_enableStochasticFlakes, g_shadowFilteringQuality, g_shadowTypeFlags, g_showOverdraw);
    }
}

