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
bool g_enableSSAO;
bool g_enableSSshadows;
bool g_enableSSR;
bool g_taaEnabled;
float g_sunAngularSize;

// --- selection variables ($Selection) ---
shared selection bool g_writeGBufferVelocity : WriteGBufferVelocity = false : [true, false];
shared selection int g_transmissionType : TransmissionType = 1 : [1, 2];
shared selection bool g_enableShadows : IsShadowsEnabled = true : [true, false];
shared selection int g_maxAnisotropy : MaxAnisotropy = 1 : [16, 8, 4, 2, 1];
shared selection int g_mipMapLodBias : MipMapLodBias = 0 : [0, 1, 2];
shared selection StateColorMask g_shadowColorWriteMask : ShadowColorWriteMask = ALL : [ALL, NONE];
shared selection int g_shGridQuality : SHGridQuality = 3 : [0, 1, 2, 3];
shared selection bool g_useSlopeScaledDepthBias : UseSlopeScaledDepthBias = false : [true, false];
shared selection bool g_customShadingModel : CustomShadingModel = false : [true, false];
shared selection bool g_enableLocalShadows : EnableLocalShadows = false : [true, false];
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
selection bool g_separateSpecular = true : [false, true];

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
shared Texture2D g_IceLut : IceLut;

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

sampler iceLUTMapSampler = sampler_state
{
    Texture = g_IceLut;
    SamplerState = SamplerState {
        AddressU = CLAMP;
        AddressV = CLAMP;
        AddressW = CLAMP;
        MinFilter = ANISOTROPIC;
        MagFilter = LINEAR;
        MipFilter = LINEAR;
        MaxAnisotropy = g_maxAnisotropy;
        MipLODBias = 0.0;
    };
};

sampler g_SSRtextureSmlSampler = sampler_state
{
    Texture = g_SSRMap;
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

sampler g_depthBasedEffectsTextureSmlSampler = sampler_state
{
    Texture = g_depthBasedEffectsTexture;
    SamplerState = SamplerState {
        AddressU = CLAMP;
        AddressV = CLAMP;
        AddressW = CLAMP;
        MinFilter = POINT;
        MagFilter = POINT;
        MipFilter = POINT;
        MaxAnisotropy = 1;
        MipLODBias = 0.0;
    };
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

sampler g_speedTreePropertiesSampler = sampler_state
{
    Texture = g_speedTreePropertyAtlas;
    SamplerState = SamplerState {
        AddressU = CLAMP;
        AddressV = CLAMP;
        AddressW = CLAMP;
        MinFilter = POINT;
        MagFilter = POINT;
        MipFilter = POINT;
        MaxAnisotropy = 1;
        MipLODBias = 0.0;
    };
};

sampler g_ssShadowMapSmlSampler = sampler_state
{
    Texture = g_ssShadowMap;
    SamplerState = SamplerState {
        AddressU = CLAMP;
        AddressV = CLAMP;
        AddressW = CLAMP;
        MinFilter = POINT;
        MagFilter = POINT;
        MipFilter = POINT;
        MaxAnisotropy = 1;
        MipLODBias = 0.0;
    };
};

struct VS_OUTPUT
{
    float4 sv_position0 : SV_Position0;
    float3 texcoord0 : TEXCOORD0;
    float2 texcoord1 : TEXCOORD1;
};

struct PS_OUTPUT
{
    float4 sv_target0 : SV_Target0;
};

struct VS_INPUT
{
    float4 position0 : POSITION0;
    float2 texcoord0 : TEXCOORD0;
};

struct PS_INPUT
{
    float4 sv_position0 : SV_Position0;
};

VS_OUTPUT fxo_entry0(VS_INPUT input)
{
    VS_OUTPUT output;

    output.sv_position0 = float4(input.position0.xy, 0.0, 1.0);
    output.texcoord0 = g_cameraDirsWS[uint(input.position0.z)].xyz
        - ((g_cameraDirsWS[2].xyz - g_cameraDirsWS[0].xyz) * g_TAAParams.x
        + (g_cameraDirsWS[1].xyz - g_cameraDirsWS[0].xyz) * g_TAAParams.y);
    output.texcoord1 = input.texcoord0;

    return output;
}

PS_OUTPUT fxo_entry1(PS_INPUT input)
{
    PS_OUTPUT output;

    output.sv_target0 = 0.0;

    return output;
}

PS_OUTPUT fxo_entry2(VS_OUTPUT input, uniform bool CustomShadingModel, uniform bool EnableLocalShadows,
    uniform bool EnableShadows, uniform bool SeparateSpecular, uniform int ShGridQuality, uniform int TransmissionType)
{
    PS_OUTPUT output;
    float2 product = saturate(input.texcoord1) * g_DRRParams.xy;
    float4 gBufferChannel0Sample = g_GBufferChannel0.SampleLevel(SS_FILTER_POINT_ADDRESS_CLAMP_shared, product, 0.0);
    float4 gBufferChannel1Sample = g_GBufferChannel1.SampleLevel(SS_FILTER_POINT_ADDRESS_CLAMP_shared, product, 0.0);
    float4 gBufferChannel2Sample = g_GBufferChannel2.SampleLevel(SS_FILTER_POINT_ADDRESS_CLAMP_shared, product, 0.0);
    float3 power = pow(gBufferChannel2Sample.xyz, g_gammaCorrection.x);
    float3 direction = normalize(gBufferChannel1Sample.xyz * 2.0 - 1.0);
    float value = ceil(gBufferChannel0Sample.w * 255.0);
    float value1 = value >= 128.0 ? value - 128.0 : value;
    float value2 = value1 >= 64.0 ? value1 - 64.0 : value1;
    float value3 = value2 >= 32.0 ? value2 - 32.0 : value2;
    float value4 = float(int(value3) / 8);
    float sum = value3 - value4 * 8.0;
    float4 transformed = mul(float4(float3(input.texcoord1 - g_TAAParams.xy, 1.0
        / g_hierarchicalZMap.SampleLevel(SS_FILTER_POINT_ADDRESS_CLAMP_shared, product, 0.0).x), 1.0),
        g_worldReconstructionMat);
    float3 ratio = transformed.xyz / transformed.w;
    bool condition3 = sum == 6.0;
    bool condition8 = condition3 && gBufferChannel2Sample.w == (EnableLocalShadows ? 0.007843138 : 0.003921569);

    output.sv_target0.w = 0.0;

    float value261, value259, value260;
    float3 product1;

    if (CustomShadingModel || EnableLocalShadows)
    {
        product1 = log2(gBufferChannel2Sample.xyz) * g_gammaCorrection.x;

        if (EnableLocalShadows)
        {
            if (condition8)
            {
                float power2 = pow(gBufferChannel0Sample.x, g_gammaCorrection.x);
                float sum9 = 1.0 - gBufferChannel1Sample.w;
                float3 product3 = g_HDRParams.y * g_sunLight.m_color.xyz;
                float3 direction2 = normalize(g_cameraPos.xyz - ratio);
                float value26 = max(1.0 - gBufferChannel0Sample.y * gBufferChannel0Sample.y, 0.003921569);
                float product5 = value26 * value26;
                float sum15 = product5 * 2.0;
                float sum16 = product5 * 2.0 + 0.2;
                float sum20 = gBufferChannel0Sample.z * 2.0;
                float product13 = sum16 * sum16;
                float product14 = sum16 * 2.5066283;
                float3 value31 = sqrt(power);
                float value32;

                if (ShGridQuality != 3)
                {
                    value32 = dot(g_sh9[0].yzw, direction.yzx);
                }
                else
                {
                    value32 = dot(g_sh9[0].wyz, direction);
                }

                float value33;

                if (ShGridQuality != 3)
                {
                    value33 = dot(g_sh9[1].yzw, direction.yzx);
                }
                else
                {
                    value33 = dot(g_sh9[1].wyz, direction);
                }

                float value34;

                if (ShGridQuality != 3)
                {
                    value34 = dot(g_sh9[2].yzw, direction.yzx);
                }
                else
                {
                    value34 = dot(g_sh9[2].wyz, direction);
                }

                float4 product18 = direction.yzzx * direction.xyzz;
                float3 product19 = g_sh9[6].xyz * (direction.x * direction.x - direction.y * direction.y);
                float4 factor3 = saturate((ratio.xzxz - g_fogParams.m_innerBB) * g_fogParams.m_outerBB);
                float2 value35 = max(factor3.yw, factor3.xz);
                float value36 = 0.0 != g_fogParams.m_colorEdgeFog.w ? max(value35.y, value35.x)
                    * saturate((g_fogParams.m_scatterStartEnabled.z - ratio.y * 0.001)
                    * g_fogParams.m_scatterStartEnabled.w) : 0.0;
                float3 sum22 = ratio - g_fogParams.m_centerPosition.xyz;
                float dotProduct5 = dot(sum22, sum22);
                float product20 = (0.001 < abs(sum22.y) ? sum22.y : 0.001)
                    * g_fogParams.m_densityHeightFalloffDistance.y;
                float ratio1 = (1.0 - exp2(-product20)) * g_fogParamsView.x / product20;
                float product21 = dotProduct5 * rsqrt(dotProduct5);
                float3 product32 = pow(saturate(dot(normalize(sum22), -g_sunLight.m_dir)),
                    max(g_fogParams.m_scatterColorSunExp.w, 0.0001)) * g_fogParams.m_scatterColorSunExp.xyz;
                float product33 = max(product21 - g_fogParams.m_scatterStartEnabled.x, 0.0) * ratio1;
                float blended = lerp(1.0
                    - min(exp2(-(ratio1 * max(product21 - g_fogParams.m_densityHeightFalloffDistance.z, 0.0))), 1.0),
                    1.0, value36);
                float3 product34 = (g_fogParams.m_colorEdgeFog.xyz * blended
                    + lerp(1.0 - min(exp2(-product33), 1.0), 1.0, value36) * product32)
                    * g_fogParams.m_scatterStartEnabled.y;
                float sum31 = 1.0 - blended * g_fogParams.m_scatterStartEnabled.y;
                float product2;

                if (EnableShadows)
                {
                    float3 factor2 = saturate(tex2Dlod(g_ssShadowMapSmlSampler, float4(product, 0.0, 0.0)).xyz);

                    product2 = (1.0 - min(factor2.z + factor2.x, 1.0)) * (1.0 - factor2.y);
                }

                float dotProduct1;

                if (ShGridQuality == 3)
                {
                    dotProduct1 = dot(direction2, direction);
                }
                else
                {
                    dotProduct1 = dot(direction2.yzx, direction.yzx);
                }

                float3 sum10 = direction2 - direction * dotProduct1;
                float dotProduct2 = dot(sum10, sum10);
                float3 direction3 = normalize(sum10);
                float dotProduct3 = dot(direction2, direction3);
                float dotProduct4 = dot(direction, direction3);
                float sum11 = 1.5707963 - abs(dotProduct4) * 0.156583;
                float sum12 = 1.0 - abs(dotProduct4);
                float value27 = sqrt(sum12);
                float product4 = value27 * sum11;
                float3 sum13 = direction3 - dotProduct4 * direction;
                float2 sum14 = rsqrt(dot(sum13, sum13) * dotProduct2 + 0.0001) * dot(sum13, sum10) * float2(0.5, 17.0)
                    + float2(0.5, -16.78);
                float value28 = sqrt(saturate(sum14.x));
                float value29 = -dotProduct1 * dotProduct1;
                float value30 = sqrt(value29 + 1.0);
                float product6 = dotProduct1 * -0.06994285;
                float2 product7 = value28 * (value26 * value26 + 0.2) * float2(1.4142135, 3.5449076);
                float sum17 = dotProduct1 + dotProduct4;
                float sum18 = -(value28 * 0.997551 * value30 + product6) * -0.1398857 + sum17;
                float product8 = sum18 * sum18;
                float product9 = value28 * (exp2(product8 * -0.5 / (product7.x * product7.x) * 1.442695) / product7.y);
                float sum19 = 1.0 - sqrt(saturate(dotProduct3 * 0.5 + 0.5));
                float product10 = sum19 * sum19;
                float product11 = product10 * product10;
                float sum21 = sum17 - 0.14;
                float product12 = sum21 * sum21 * -0.5;
                float product15 = exp2(product12 / product13 * 1.442695) / product14 * exp2(sum14.y * 1.442695);
                float product16 = product9 * (sum19 * product11 * 0.9534794 + 0.04652057) * sum20
                    * (1.0 - saturate(-dotProduct3));
                float product17 = power2
                    * (lerp(min((dot(direction3, direction3) + 1.0) * 0.25, 1.0), sum12, 0.33) * 0.3183099);
                float sum32 = 1.5707963 - abs(dotProduct1) * 0.156583;
                float value41 = sqrt(1.0 - abs(dotProduct1));
                float sum33 = 1.5707963 - (dotProduct1 >= 0.0 ? sum32 * value41 : 3.1415925 - sum32 * value41);
                float value42 = cos(abs(sum33
                    - (1.5707963 - (dotProduct4 >= 0.0 ? product4 : 3.1415925 - sum11 * value27))) * 0.5);
                float sum34 = 1.0 - value42 * 0.5;
                float product35 = sum34 * sum34;
                float sum35 = sum34 * (product35 * product35) * 0.9534794 + 0.04652057;
                float sum36 = 1.0 - sum35;
                float product36 = sum35 * (sum36 * sum36);
                float3 product37 = product1 * (0.8 / value42);
                float3 product38 = min(-(value31 * product17
                    + (product16 * 0.25 + exp2(product37) * (product36 * product15))), 0.0) * -3.1415925;
                float product39 = product38.x
                    * (sum9 * max(product19.x + dot(g_sh9[3], product18) + (value32 + g_sh9[0].x), 0.0001));
                float product40 = product38.y
                    * (sum9 * max(product19.y + dot(g_sh9[4], product18) + (value33 + g_sh9[1].x), 0.0001));
                float product41 = product38.z
                    * (sum9 * max(product19.z + dot(g_sh9[5], product18) + (value34 + g_sh9[2].x), 0.0001));
                float3 product64;

                if (!EnableShadows)
                {
                    float dotProduct6 = dot(direction, -g_sunLight.m_dir);
                    float sum23 = 1.5707963 - abs(dotProduct6) * 0.156583;
                    float sum24 = 1.0 - abs(dotProduct6);
                    float value37 = sqrt(sum24);
                    float product22 = value37 * sum23;
                    float3 sum25 = -dotProduct6 * direction - g_sunLight.m_dir;
                    float product23 = rsqrt(dot(sum25, sum25) * dotProduct2 + 0.0001) * dot(sum25, sum10);
                    float3 sum26 = product23 * float3(0.5, -3.65, 17.0) + float3(0.5, -3.98, -16.78);
                    float value38 = sqrt(saturate(sum26.x));
                    float3 product24 = product5 * float3(0.5, 1.2533141, 5.0132565);
                    float2 product25 = value38 * product5 * float2(1.4142135, 3.5449076);
                    float sum27 = dotProduct1 + dotProduct6;
                    float sum28 = -(value38 * value30 * 0.997551 + product6) * -0.1398857 + sum27;
                    float value39 = exp2(sum28 * sum28 * -0.5 / (product25.x * product25.x) * 1.442695);
                    float sum29 = 1.0 - sqrt(saturate(dot(direction2, -g_sunLight.m_dir) * 0.5 + 0.5));
                    float product26 = sum29 * sum29;
                    float product27 = sum20 * (value38 * (value39 / product25.y)
                        * (sum29 * (product26 * product26) * 0.9534794 + 0.04652057));
                    float2 sum30 = sum27 + float2(-0.035, -0.14);
                    float2 product28 = sum30 * sum30 * -0.5;
                    float2 value40 = exp2(sum26.yz * 1.442695);
                    float product29 = exp2(product28.x / (product24.x * product24.x) * 1.442695) / product24.y
                        * value40.x;
                    float product30 = value40.y * (exp2(product28.y / (sum15 * sum15) * 1.442695) / product24.z);
                    float product31 = power2
                        * (lerp(saturate((dot(direction3, -g_sunLight.m_dir) + 1.0) * 0.25), sum24, 0.33) * 0.3183099);
                    float factor4 = saturate(sum9 * 2.0 + abs(dotProduct6) - 1.0);
                    float value48 = cos(abs(sum33
                        - (1.5707963 - (dotProduct6 >= 0.0 ? product22 : 3.1415925 - sum23 * value37))) * 0.5);
                    float2 ratio6 = float2(1.19, 0.8) / value48;
                    float ratio7 = 1.0 / (value48 * 0.36 + ratio6.x);
                    float product57 = (ratio7 * (0.6 - product23 * 0.8) + 1.0) * value38;
                    float sum52 = 1.0 - value48 * sqrt(max(1.0 - product57 * product57, 0.0));
                    float product58 = sum52 * sum52;
                    float sum53 = 1.0 - (sum52 * (product58 * product58) * 0.9534794 + 0.04652057);
                    float product59 = sum53 * sum53;
                    float product60 = ratio7 * product57;
                    float value49 = sqrt(1.0 - product60 * product60);
                    float3 sum54 = product27 * 0.25 + exp2(product1 * (value49 * 0.5 / value48))
                        * (product59 * product29);
                    float sum55 = 1.0 - value48 * 0.5;
                    float product61 = sum55 * sum55;
                    float sum56 = sum55 * (product61 * product61) * 0.9534794 + 0.04652057;
                    float sum57 = 1.0 - sum56;
                    float product62 = sum56 * (sum57 * sum57);
                    float3 product63 = product1 * ratio6.y;

                    product64 = factor4 * (product3
                        * -min(-(value31 * product31 + (product62 * product30 * exp2(product63) + sum54)), 0.0));
                }
                else if (0.0 < product2)
                {
                    float dotProduct7 = dot(direction, -g_sunLight.m_dir);
                    float sum37 = 1.5707963 - abs(dotProduct7) * 0.156583;
                    float sum38 = 1.0 - abs(dotProduct7);
                    float value43 = sqrt(sum38);
                    float product42 = value43 * sum37;
                    float value44 = cos(abs(sum33
                        - (1.5707963 - (dotProduct7 >= 0.0 ? product42 : 3.1415925 - sum37 * value43))) * 0.5);
                    float3 sum39 = -dotProduct7 * direction - g_sunLight.m_dir;
                    float product43 = rsqrt(dot(sum39, sum39) * dotProduct2 + 0.0001) * dot(sum39, sum10);
                    float3 sum40 = product43 * float3(0.5, -3.65, 17.0) + float3(0.5, -3.98, -16.78);
                    float value45 = sqrt(saturate(sum40.x));
                    float2 ratio2 = float2(1.19, 0.8) / value44;
                    float3 product44 = product5 * float3(0.5, 1.2533141, 5.0132565);
                    float2 product45 = value45 * product5 * float2(1.4142135, 3.5449076);
                    float sum41 = dotProduct1 + dotProduct7;
                    float sum42 = -(value45 * value30 * 0.997551 + product6) * -0.1398857 + sum41;
                    float value46 = exp2(sum42 * sum42 * -0.5 / (product45.x * product45.x) * 1.442695);
                    float sum43 = 1.0 - sqrt(saturate(dot(direction2, -g_sunLight.m_dir) * 0.5 + 0.5));
                    float product46 = sum43 * sum43;
                    float product47 = sum20 * (value45 * (value46 / product45.y)
                        * (sum43 * (product46 * product46) * 0.9534794 + 0.04652057));
                    float2 sum44 = sum41 + float2(-0.035, -0.14);
                    float2 product48 = sum44 * sum44 * -0.5;
                    float ratio3 = exp2(product48.x / (product44.x * product44.x) * 1.442695) / product44.y;
                    float ratio4 = 1.0 / (value44 * 0.36 + ratio2.x);
                    float product49 = (ratio4 * (0.6 - product43 * 0.8) + 1.0) * value45;
                    float sum45 = 1.0 - value44 * sqrt(max(1.0 - product49 * product49, 0.0));
                    float product50 = sum45 * sum45;
                    float sum46 = 1.0 - (sum45 * (product50 * product50) * 0.9534794 + 0.04652057);
                    float product51 = sum46 * sum46;
                    float product52 = ratio4 * product49;
                    float product53 = sqrt(1.0 - product52 * product52) * 0.5;
                    float2 value47 = exp2(sum40.yz * 1.442695);
                    float3 sum47 = product47 * 0.25 + exp2(product1 * (product53 / value44))
                        * (product51 * (ratio3 * value47.x));
                    float ratio5 = exp2(product48.y / (sum15 * sum15) * 1.442695) / product44.z;
                    float sum48 = 1.0 - value44 * 0.5;
                    float product54 = sum48 * sum48;
                    float sum49 = sum48 * (product54 * product54) * 0.9534794 + 0.04652057;
                    float sum50 = 1.0 - sum49;
                    float3 sum51 = sum49 * (sum50 * sum50) * (value47.y * ratio5) * exp2(product1 * ratio2.y) + sum47;
                    float product55 = power2
                        * (lerp(saturate((dot(direction3, -g_sunLight.m_dir) + 1.0) * 0.25), sum38, 0.33) * 0.3183099);
                    float3 product56 = product3 * -min(-(value31 * product55 + sum51), 0.0)
                        * (saturate(sum9 * 2.0 + abs(dotProduct7) - 1.0) * product2);

                    product39 += product56.x;
                    product40 += product56.y;
                    product41 += product56.z;
                }

                if (!EnableShadows)
                {
                    product39 += product64.x;
                    product40 += product64.y;
                    product41 += product64.z;
                }

                value261 = product41 * sum31 + product34.z;
                value259 = product39 * sum31 + product34.x;
                value260 = product40 * sum31 + product34.y;
            }
            else
            {
                float value50;
                float2 factor6;
                float4 ssShadowMapSample1;

                if (EnableShadows)
                {
                    value50 = g_enableSSshadows ? 1.0 : 0.0;
                    ssShadowMapSample1 = tex2Dlod(g_ssShadowMapSmlSampler, float4(product, 0.0, 0.0));
                    factor6 = saturate(ssShadowMapSample1.xy);
                }

                float gBufferChannel0Y1;

                if (g_taaEnabled && g_lightingQuality == 0 && g_writeGBufferVelocityBranch)
                {
                    float3 sum58 = g_cameraPos.xyz - ratio;
                    float value51 = max(1.0 - gBufferChannel0Sample.y * 200.0, 0.0);
                    float value52 = value51 * value51 != 0.0 ? 1.0 : 0.0;
                    float sum59 = 1.0 - min(length(sum58) * 0.01, 1.0);
                    float3 sum60 = tex2Dlod(g_normalsGGXRoughSampler,
                        float4(ratio.xz * g_flakesParams.y, 0.0, 0.0)).xyz * 2.0 - 1.0;
                    float2 sum61 = direction.xz + sum60.xy;
                    float3 direction4 = normalize(float3(sum61.x, direction.y * sum60.z, sum61.y));
                    float dotProduct8 = dot(direction4, normalize(normalize(sum58) - g_sunLight.m_dir));
                    float value53 = max(value52 * (0.0025000002 / (1.0 - dotProduct8 * dotProduct8 * 0.9975))
                        - g_flakesParams.x, 0.0);
                    float value54 = value53 * value53 != 0.0 ? 1.0 : 0.0;

                    gBufferChannel0Y1 = lerp(gBufferChannel0Sample.y, g_flakesParams.z * sum59, value54);
                    direction = lerp(lerp(direction, direction4, value54), direction4, value52
                        * (sum59 * g_flakesParams.w));
                }
                else
                {
                    gBufferChannel0Y1 = gBufferChannel0Sample.y;
                }

                float value55;

                if (ShGridQuality != 3)
                {
                    value55 = 1.0;
                }
                else
                {
                    value55 = direction.x;
                }

                float value56;

                if (ShGridQuality != 3)
                {
                    value56 = direction.x;
                }
                else
                {
                    value56 = 1.0;
                }

                bool4 condition9 = sum == float4(1.0, 2.0, 3.0, 7.0);
                bool condition10 = condition9.w || condition9.z || condition9.y;
                float value58 = condition10 ? gBufferChannel1Sample.w * g_SSAOParams[0].y : gBufferChannel1Sample.w;
                bool2 condition11 = sum == float2(4.0, 5.0);
                bool condition12 = condition3 || condition11.y || condition11.x;
                bool condition13 = g_lightingQuality < 2;
                bool2 condition14 = value4 == float2(0.0, 1.0);
                float value61 = condition14.x ? gBufferChannel0Sample.z : 0.0;
                bool condition15 = condition13 && 0.01 < value61;
                float sum62 = 1.0 - gBufferChannel0Sample.z;
                float value62 = condition12 ? value61 : condition10 ? gBufferChannel0Sample.z : 0.0;
                int value63 = condition12 ? (condition15 ? (TransmissionType == 1 ? 1 : 2) : 0) : condition10
                    ? (TransmissionType == 1 ? 1 : 2) : 0;
                float value64 = condition12 ? (condition14.y ? sum62 : 1.0) : condition9.x ? gBufferChannel2Sample.w
                    : 1.0;
                bool condition16 = gBufferChannel2Sample.w == 0.003921569 && condition3;
                float value66 = condition16 ? g_SSAOParams[2].x : condition12 ? g_SSAOParams[2].x : condition10
                    ? g_SSAOParams[0].x : condition9.x ? g_SSAOParams[1].x : 0.0;
                float power3 = pow(condition16 ? 0.23137255 : condition10
                    ? (condition9.w ? 0.23137255 : gBufferChannel0Sample.x) : gBufferChannel0Sample.x,
                    g_gammaCorrection.x);
                float value70;

                if (g_enableSSAO)
                {
                    float sum64 = value66 * (tex2Dlod(g_depthBasedEffectsTextureLinearSmlSampler,
                        float4(product, 0.0, 0.0)).x - 1.0) + 1.0;
                    float sum65 = 1.0 - value58;

                    if (!SeparateSpecular && (CustomShadingModel || !EnableShadows))
                    {
                        value70 = min(sum64, sum65);
                    }
                    else
                    {
                        value70 = min(sum65, sum64);
                    }
                }
                else
                {
                    value70 = 1.0 - value58;
                }

                float value59, value67, value71;
                float4 speedTreePropertyAtlasSample1;

                if (!EnableShadows)
                {
                    speedTreePropertyAtlasSample1 = tex2Dlod(g_speedTreePropertiesSampler,
                        float4(float2(gBufferChannel2Sample.w, 0.5), 0.0, 0.0));
                    value59 = condition10 ? speedTreePropertyAtlasSample1.w : 0.0;
                    value67 = min(value64, 1.0);
                }
                else
                {
                    float value57 = condition10 ? (condition9.w ? 0.0 : value50) : value50;
                    int value60 = condition10 ? (condition9.y ? 0 : 1) : 0;
                    float value65 = condition12 ? (condition13 ? saturate(1.0 - value61) * value57 : value57) : value57;
                    float factor5 = saturate((condition10 ? 1.5 - gBufferChannel0Sample.z * 0.5 : 1.0)
                        * ssShadowMapSample1.z);
                    float value68 = (condition16 ? 1 : condition12 ? 1 : value60) != 0 ? max(factor5, factor6.x)
                        : min(factor5 + factor6.x, 1.0);
                    float sum63 = value65 - tex2Dlod(g_depthBasedEffectsTextureSmlSampler, float4(product, 0.0, 0.0)).z
                        * value65;
                    float value69;

                    if (CustomShadingModel && !SeparateSpecular)
                    {
                        value69 = max(sum63, value68);
                    }
                    else
                    {
                        value69 = max(value68, sum63);
                    }

                    value71 = min(value64, (1.0 - value69) * (1.0 - factor6.y));
                }

                if (abs(0.011764707 - gBufferChannel2Sample.w) < 0.00001 && condition3)
                {
                    float3 product65 = g_HDRParams.y * g_sunLight.m_color.xyz;
                    float3 direction5 = normalize(g_cameraPos.xyz - ratio);
                    float3 direction6 = normalize(direction5 - g_sunLight.m_dir);
                    float factor7 = saturate(dot(direction, -g_sunLight.m_dir));
                    float factor8 = saturate(dot(direction, direction6));
                    float dotProduct12 = dot(-g_sunLight.m_dir, direction6);
                    float sum66 = 1.0 - gBufferChannel0Y1 * gBufferChannel0Y1;
                    float product66 = sum66 * sum66;
                    float sum67 = power3 * 0.96 + 0.04;
                    float3 blended1 = lerp(sum67, power, power3);
                    float product67 = product66 * product66;
                    float value75 = max(1.0 - product66 * product66, 0.001);
                    float sum69 = value75 * 4.0 + 1.0;
                    float value81 = max(product66 * g_PMREMSettings.x + g_PMREMSettings.y, 0.0);
                    float factor9 = saturate(gBufferChannel0Y1 * 1.35);
                    float value82 = condition10 ? value70 * value70 : value70;
                    float4 factor10 = saturate((ratio.xzxz - g_fogParams.m_innerBB) * g_fogParams.m_outerBB);
                    float2 value86 = max(factor10.yw, factor10.xz);
                    float value87 = 0.0 != g_fogParams.m_colorEdgeFog.w
                        ? saturate((g_fogParams.m_scatterStartEnabled.z - ratio.y * 0.001)
                        * g_fogParams.m_scatterStartEnabled.w) * max(value86.y, value86.x) : 0.0;
                    float3 sum78 = ratio - g_fogParams.m_centerPosition.xyz;
                    float dotProduct16 = dot(sum78, sum78);
                    float product79 = (0.001 < abs(sum78.y) ? sum78.y : 0.001)
                        * g_fogParams.m_densityHeightFalloffDistance.y;
                    float ratio8 = (1.0 - exp2(-product79)) * g_fogParamsView.x / product79;
                    float product80 = dotProduct16 * rsqrt(dotProduct16);
                    float3 product81 = pow(saturate(dot(normalize(sum78), -g_sunLight.m_dir)),
                        max(g_fogParams.m_scatterColorSunExp.w, 0.0001)) * g_fogParams.m_scatterColorSunExp.xyz;
                    float product82 = max(product80 - g_fogParams.m_scatterStartEnabled.x, 0.0) * ratio8;
                    float blended7 = lerp(1.0
                        - min(exp2(-(ratio8 * max(product80 - g_fogParams.m_densityHeightFalloffDistance.z, 0.0))),
                        1.0), 1.0, value87);
                    float3 product83 = (g_fogParams.m_colorEdgeFog.xyz * blended7
                        + lerp(1.0 - min(exp2(-product82), 1.0), 1.0, value87) * product81)
                        * g_fogParams.m_scatterStartEnabled.y;
                    float sum79 = 1.0 - blended7 * g_fogParams.m_scatterStartEnabled.y;
                    float dotProduct9, dotProduct11;

                    if (ShGridQuality == 3)
                    {
                        dotProduct9 = dot(-direction5, direction);
                        dotProduct11 = dot(direction5, direction);
                    }

                    float sum71, sum72, sum73, sum74;
                    float4 product70;

                    if (ShGridQuality == 0 || ShGridQuality == 3)
                    {
                        product70 = direction.yzzx * direction.xyzz;
                        sum71 = direction.x * direction.x - direction.y * direction.y;

                        float3 product71 = g_sh9[6].xyz * sum71;

                        sum72 = product71.x + dot(g_sh9[3], product70);
                        sum73 = product71.y + dot(g_sh9[4], product70);
                        sum74 = product71.z + dot(g_sh9[5], product70);
                    }

                    float value72, blended2, dotProduct13, sum76, dotProduct14, dotProduct15, sum77, sum75;
                    float2 sum70;
                    float3 product72;

                    if (ShGridQuality != 3)
                    {
                        float dotProduct10 = dot(-direction5.yzx, direction.yzx);

                        dotProduct11 = dot(direction5.yzx, direction.yzx);
                        sum70 = ratio.xz * g_shGridSize.zw - g_shGridSize.xy;

                        float4 shGrid3DSample = g_shGrid3D.SampleLevel(g_SH3DSml_shared, float3(sum70, 0.8125), 0.0);
                        bool2 condition17 = sum70 < 0.0;
                        bool condition18 = condition17.y || condition17.x;
                        bool2 condition19 = 1.0 < sum70;

                        blended2 = lerp(saturate((ratio.y - shGrid3DSample.w) * g_shGridFade), 1.0, condition19.y
                            || condition19.x || condition18 ? 1.0 : 0.0);

                        if (ShGridQuality <= 1)
                        {
                            dotProduct13 = dot(g_sh9[0], float4(1.0, direction.yzx));
                            dotProduct14 = dot(g_sh9[1], float4(1.0, direction.yzx));
                            dotProduct15 = dot(g_sh9[2], float4(1.0, direction.yzx));

                            if (ShGridQuality == 0)
                            {
                                dotProduct13 += sum72;
                                dotProduct14 += sum73;
                                dotProduct15 += sum74;
                            }

                            float4 blended4 = lerp(g_shGrid3D.SampleLevel(g_SH3DSml_shared, float3(sum70, 0.0625),
                                0.0), g_sh9[0], blended2);
                            float4 blended5 = lerp(g_shGrid3D.SampleLevel(g_SH3DSml_shared, float3(sum70, 0.1875),
                                0.0), g_sh9[1], blended2);
                            float4 blended6 = lerp(g_shGrid3D.SampleLevel(g_SH3DSml_shared, float3(sum70, 0.3125),
                                0.0), g_sh9[2], blended2);

                            sum75 = dot(blended4.yzw, direction.yzx) + blended4.x;
                            sum76 = dot(blended5.yzw, direction.yzx) + blended5.x;
                            sum77 = dot(blended6.yzw, direction.yzx) + blended6.x;

                            if (ShGridQuality == 0)
                            {
                                product72 = lerp(shGrid3DSample.xyz, g_sh9[6].xyz, blended2) * sum71;
                            }
                        }

                        value72 = dotProduct10 * 2.0;
                    }
                    else
                    {
                        value72 = dotProduct9 * 2.0;
                    }

                    float value73 = abs(dotProduct11);
                    float value74 = abs(dotProduct11) * abs(dotProduct11);
                    float value76 = -abs(dotProduct11) * abs(dotProduct11);
                    float sum68 = value76 + 1.0001;
                    float product68 = sum68 * sum68;
                    float product69 = -(value74 / sum68) / value75 * 1.442695;

                    if (ShGridQuality == 0)
                    {
                        sum75 += product72.x + dot(lerp(g_shGrid3D.SampleLevel(g_SH3DSml_shared, float3(sum70, 0.4375),
                            0.0), g_sh9[3], blended2), product70);
                    }
                    else if (ShGridQuality == 2)
                    {
                        sum75 = dot(g_sh9[0].yzw, direction.yzx) + g_sh9[0].x;
                    }
                    else if (ShGridQuality == 3)
                    {
                        sum75 = sum72 + (dot(g_sh9[0].wyz, direction) + g_sh9[0].x);
                    }

                    if (ShGridQuality == 0)
                    {
                        sum76 += product72.y + dot(lerp(g_shGrid3D.SampleLevel(g_SH3DSml_shared, float3(sum70, 0.5625),
                            0.0), g_sh9[4], blended2), product70);
                    }
                    else if (ShGridQuality == 2)
                    {
                        sum76 = dot(g_sh9[1].yzw, direction.yzx) + g_sh9[1].x;
                    }
                    else if (ShGridQuality == 3)
                    {
                        sum76 = sum73 + (dot(g_sh9[1].wyz, direction) + g_sh9[1].x);
                    }

                    float value77 = max(sum75, 0.0001);
                    float value78 = max(sum76, 0.0001);
                    float product73 = value70 * value77;
                    float product74 = value70 * value78;
                    float value80 = abs(dotProduct11) * 2.0;
                    float4 pMREMSample = g_PMREM.SampleLevel(g_PMREMSml_shared,
                        lerp(direction, direction * -value72 - direction5, factor9), (min(value80, 1.0) * 0.5 + 0.5)
                        * value81);
                    float3 value88 = 0.0 >= g_PMREMSettings.z ? exp2(pMREMSample.w * 9.0)
                        * (pMREMSample.xyz * pMREMSample.xyz) * 0.125 : pMREMSample.xyz;
                    float4 envBRDFLutSample = tex2Dlod(g_EnvBRDFLutSampler,
                        float4(float2(sum66, abs(dotProduct11)), 0.0, 0.0));
                    float blended9 = lerp(lerp(envBRDFLutSample.y, envBRDFLutSample.x, power3),
                        (exp2(product69) * 4.0 / product68 + 1.0) / sum69 * envBRDFLutSample.x, value62);
                    float factor13 = saturate(envBRDFLutSample.z - sum67);
                    float factor14 = saturate(value82 + pow(value82 + abs(dotProduct11), exp2(product67 * -16.0 - 1.0))
                        - 1.0);
                    float blended3;

                    if (ShGridQuality == 0 || ShGridQuality == 2)
                    {
                        float4 shGrid3DSample1 = g_shGrid3D.SampleLevel(g_SH3DSml_shared,
                            float3(sum70, ShGridQuality == 0 ? 0.6875 : 0.9375), 0.0);

                        if (ShGridQuality == 2)
                        {
                            blended3 = lerp(dot(shGrid3DSample1, float4(1.0, direction.yzx)), 1.0, blended2);
                        }
                        else
                        {
                            sum77 += product72.z + dot(lerp(shGrid3DSample1, g_sh9[5], blended2), product70);
                        }

                        if (ShGridQuality == 2)
                        {
                            sum77 = dot(g_sh9[2].yzw, direction.yzx) + g_sh9[2].x;
                        }
                    }
                    else if (ShGridQuality == 3)
                    {
                        sum77 = sum74 + (dot(g_sh9[2].wyz, direction) + g_sh9[2].x);
                    }

                    float value79 = max(sum77, 0.0001);
                    float product75 = value70 * value79;

                    if (ShGridQuality == 2)
                    {
                        product73 *= blended3;
                        product74 *= blended3;
                        product75 *= blended3;
                    }

                    float product76 = power.x * product73;
                    float product77 = power.y * product74;
                    float product78 = power.z * product75;
                    float value83;

                    if (ShGridQuality <= 1)
                    {
                        blended3 = min(value77 / max(dotProduct13, 0.0001), 1.0);
                        value83 = min(value78 / max(dotProduct14, 0.0001), 1.0);
                    }
                    else if (ShGridQuality == 2)
                    {
                        value83 = blended3;
                    }

                    float value84;

                    if (ShGridQuality <= 1)
                    {
                        value84 = min(value79 / max(dotProduct15, 0.0001), 1.0);
                    }
                    else if (ShGridQuality == 2)
                    {
                        value84 = blended3;
                    }

                    float product85, product86, product84;

                    if (ShGridQuality != 3)
                    {
                        product84 = blended3 * value88.x;
                        product85 = value83 * value88.y;
                        product86 = value84 * value88.z;
                    }
                    else
                    {
                        product84 = value88.x;
                        product85 = value88.y;
                        product86 = value88.z;
                    }

                    if (g_enableSSR)
                    {
                        float value89 = min(pow(1.0 - gBufferChannel0Y1, 2.27) * 7.6625, 1.0);
                        float4 sSRMapSample = tex2Dlod(g_SSRtextureSmlSampler,
                            float4(min(product, g_DRRParams.xy - g_DRRParams.zw), 0.0, value89 * g_SSRparams.y));
                        float factor11 = saturate(sSRMapSample.w / (sSRMapSample.w + 0.033333335));
                        float product87 = factor11 * factor11;
                        float factor12 = saturate(product87 * product87 * 1.13 - value89 * min(value74, 1.0));
                        float3 blended8;

                        if (ShGridQuality == 3)
                        {
                            blended8 = lerp(value88, sSRMapSample.xyz, factor12);
                        }
                        else
                        {
                            product85 += factor12 * (sSRMapSample.y - value88.y * value83);
                        }

                        if (ShGridQuality == 3)
                        {
                            product85 = blended8.y;
                        }
                        else
                        {
                            product86 += factor12 * (sSRMapSample.z - value88.z * value84);
                        }

                        if (ShGridQuality == 3)
                        {
                            product86 = blended8.z;
                        }
                        else
                        {
                            product84 += factor12 * (sSRMapSample.x - value88.x * blended3);
                        }

                        if (ShGridQuality == 3)
                        {
                            product84 = blended8.x;
                        }
                    }

                    float product88 = blended9
                        * (blended1.x * (factor14 * (product84 - product73 * power.x) + product76));
                    float product89 = blended9
                        * (blended1.y * (factor14 * (product85 - product74 * power.y) + product77));
                    float product90 = blended9
                        * (blended1.z * (factor14 * (product86 - product75 * power.z) + product78));
                    float value85;

                    if (SeparateSpecular)
                    {
                        value85 = condition16 ? 0.0 : 1.0;
                        product88 *= value85;
                    }

                    float sum80 = product76 * factor13 + product88;

                    if (SeparateSpecular)
                    {
                        product89 *= value85;
                    }

                    float sum81 = product77 * factor13 + product89;

                    if (SeparateSpecular)
                    {
                        product90 *= value85;
                    }

                    float sum82 = product78 * factor13 + product90;

                    if (!EnableShadows)
                    {
                        if (0.0 < value67)
                        {
                            bool condition20 = g_lightingQuality >= 2;
                            float sum83 = sum66 * sum66 + max(0.3 - abs(gBufferChannel0Y1) * 1.3, 0.0);
                            float value90 = max(sum83, 0.01597927);
                            float value91 = min(value90 * value90, 1.0);
                            float product91 = value91 * value91;
                            float sum84 = (factor8 * product91 - factor8) * factor8 + 1.0;
                            float ratio9 = product91 / (sum84 * sum84 * 3.1415925);
                            float product92 = value91 * 0.5;
                            float sum85 = 1.0 - value91 * 0.5;
                            float value92 = condition20 ? 0.25 / max(value73, factor7) : 0.25
                                / ((value73 * sum85 + product92) * (factor7 * sum85 + product92) + 1.1755e-38);
                            float value93 = max(1.0 - sum83 * sum83, 0.001);
                            float sum86 = 1.0001 - factor8 * factor8;
                            float product93 = sum86 * sum86;
                            float product94 = -(factor8 * factor8 / sum86) / value93 * 1.442695;
                            float blended10 = lerp(ratio9, (exp2(product94) * 4.0 / product93 + 1.0)
                                / (value93 * 4.0 + 1.0), value62);
                            float3 blended11 = lerp(lerp(power3, power, power3), 1.0,
                                exp2(dotProduct12 * (dotProduct12 * -5.55473 - 6.98316)));
                            float ratio10 = 1.0 / ((value73 + factor7 - factor7 * value73) * 4.0);
                            float sum87 = sum83 * (dotProduct12 * dotProduct12) * 2.5 - 1.0;
                            float sum88 = factor7 * -5.55473 - 6.98316;
                            float product95 = value73 * (value73 * -5.55473 - 6.98316);
                            float product96 = (sum87 * exp2(factor7 * sum88) + 1.0) * (sum87 * exp2(product95) + 1.0)
                                * 0.3183099;
                            float3 product97 = factor7
                                * (min(power3 * 50.0, 1.0) * (blended10 * lerp(value92, ratio10, value62)) * blended11);

                            if (SeparateSpecular)
                            {
                                product97 *= value85;
                            }

                            float3 product98 = product65
                                * (power * max(factor7 * ((1.0 - power3) * (condition20 ? 0.3183099 : product96)), 0.0)
                                + product97) * value67;

                            sum80 += product98.x;
                            sum81 += product98.y;
                            sum82 += product98.z;
                        }
                    }
                    else if (0.0 < value71)
                    {
                        bool condition21 = g_lightingQuality >= 2;
                        float sum89 = sum66 * sum66 + max(0.3 - abs(gBufferChannel0Y1) * 1.3, 0.0);
                        float value94 = max(sum89, 0.01597927);
                        float value95 = min(value94 * value94, 1.0);
                        float product99 = value95 * value95;
                        float sum90 = (factor8 * product99 - factor8) * factor8 + 1.0;
                        float ratio11 = product99 / (sum90 * sum90 * 3.1415925);
                        float product100 = value95 * 0.5;
                        float sum91 = 1.0 - value95 * 0.5;
                        float value96 = condition21 ? 0.25 / max(value73, factor7) : 0.25
                            / ((value73 * sum91 + product100) * (factor7 * sum91 + product100) + 1.1755e-38);
                        float value97 = max(1.0 - sum89 * sum89, 0.001);
                        float sum92 = 1.0001 - factor8 * factor8;
                        float product101 = sum92 * sum92;
                        float product102 = -(factor8 * factor8 / sum92) / value97 * 1.442695;
                        float blended12 = lerp(ratio11, (exp2(product102) * 4.0 / product101 + 1.0)
                            / (value97 * 4.0 + 1.0), value62);
                        float3 blended13 = lerp(lerp(power3, power, power3), 1.0,
                            exp2(dotProduct12 * (dotProduct12 * -5.55473 - 6.98316)));
                        float ratio12 = 1.0 / ((value73 + factor7 - factor7 * value73) * 4.0);
                        float sum93 = sum89 * (dotProduct12 * dotProduct12) * 2.5 - 1.0;
                        float sum94 = factor7 * -5.55473 - 6.98316;
                        float product103 = value73 * (value73 * -5.55473 - 6.98316);
                        float product104 = (sum93 * exp2(factor7 * sum94) + 1.0) * (sum93 * exp2(product103) + 1.0)
                            * 0.3183099;
                        float3 product105 = factor7
                            * (blended12 * lerp(value96, ratio12, value62) * min(power3 * 50.0, 1.0) * blended13);

                        if (SeparateSpecular)
                        {
                            product105 *= value85;
                        }

                        float3 product106 = product65
                            * (power * max(factor7 * ((condition21 ? 0.3183099 : product104) * (1.0 - power3)), 0.0)
                            + product105) * value71;

                        sum80 += product106.x;
                        sum81 += product106.y;
                        sum82 += product106.z;
                    }

                    value259 = sum80 * sum79 + product83.x;
                    value260 = sum81 * sum79 + product83.y;
                    value261 = sum82 * sum79 + product83.z;
                }
                else
                {
                    float value98 = max(max(power.z, power.y), power.x);
                    float sum150, sum151, sum152;

                    if (sum != 0.0)
                    {
                        float4 speedTreePropertyAtlasSample2;

                        if (EnableShadows)
                        {
                            speedTreePropertyAtlasSample2 = tex2Dlod(g_speedTreePropertiesSampler,
                                float4(float2(gBufferChannel2Sample.w, 0.5), 0.0, 0.0));
                            value59 = condition10 ? speedTreePropertyAtlasSample2.w : 0.0;
                        }

                        float sum95 = value98 + 0.00001;
                        bool condition22 = condition10 || condition12;
                        float3 value99 = condition22 ? power / sum95 : 0.0;
                        float value100 = condition22 ? sum95 : 0.0;
                        bool condition23 = condition12 ? condition15 : condition10;
                        float value101 = condition12 ? 1.0 : value59;
                        float3 product107 = g_HDRParams.y * g_sunLight.m_color.xyz;
                        float3 direction7 = normalize(g_cameraPos.xyz - ratio);
                        float3 direction8 = normalize(direction7 - g_sunLight.m_dir);
                        float dotProduct20 = dot(direction, -g_sunLight.m_dir);
                        float factor15 = saturate(dotProduct20);
                        float factor16 = saturate(dot(direction, direction8));
                        float dotProduct21 = dot(-g_sunLight.m_dir, direction8);
                        bool condition29;
                        float value103, factor19, factor21;
                        float3 value120;

                        if (CustomShadingModel)
                        {
                            float value102 = float(g_pbrParams.shadingModel);
                            bool2 condition24 = value102 == float2(3.0, 4.0);

                            value103 = (condition24.y || condition24.x) && condition9.y ? 4.0 : condition11.x
                                || condition9.x ? value102 : 0.0;
                            value120 = sqrt(power);

                            float factor17 = saturate(1.0 - float(g_lightingQuality) * 0.33333334);
                            float blended19 = lerp(g_pbrParams.mossMinMaskMult, g_pbrParams.mossMaxMaskMult, factor17);
                            float2 sum112 = value120.y - value120.xz;
                            float2 factor18 = saturate((sum112 + float2(-0.003, -0.05)) * float2(142.85715, 6.6666665));
                            float product122 = abs(sum112.x) * 20.0;

                            factor19 = saturate(blended19
                                * (factor18.y * min(factor18.x - min(product122, 1.0) + 1.0, 1.0)));

                            float3 factor20 = saturate((value120 - 0.7) * 6.666665);

                            factor21 = saturate(lerp(g_pbrParams.snowMinMaskMult, g_pbrParams.snowMaxMaskMult,
                                factor17) * (factor20.z * (factor20.y * factor20.x)));
                            condition29 = value103 == 1.0;
                        }

                        float dotProduct17, dotProduct19, dotProduct22, dotProduct23, dotProduct24;

                        if (ShGridQuality == 3)
                        {
                            dotProduct17 = dot(-direction7, direction);
                            dotProduct19 = dot(direction7, direction);

                            if (!CustomShadingModel)
                            {
                                dotProduct22 = dot(g_sh9[0].wyz, direction);
                                dotProduct23 = dot(g_sh9[1].wyz, direction);
                                dotProduct24 = dot(g_sh9[2].wyz, direction);
                            }
                        }

                        bool condition28;
                        float sum96, value106, blended14, dotProduct25, sum106, sum109, value111, product115,
                            product116, value112, product117, value115, dotProduct26, dotProduct27, sum107, sum108,
                            sum110, sum111;
                        float2 sum98;
                        float3 sum97, product121;
                        float4 shGrid3DSample2;

                        if (!CustomShadingModel)
                        {
                            sum96 = 1.0 - gBufferChannel0Y1 * gBufferChannel0Y1;
                            value106 = min(power3 * power3 * 3.2, 1.0);
                            sum97 = value106 * (power / (value98 + 0.004) - 1.0) + 1.0;

                            float product108 = sum96 * sum96;

                            value111 = max(product108 * g_PMREMSettings.x + g_PMREMSettings.y, 0.0);
                            product115 = gBufferChannel0Y1 * 1.35;
                            product116 = value70 * value70;
                            value112 = condition10 ? product116 : value70;
                            product117 = product108 * product108;
                            value115 = min(power3 * 50.0, 1.0);
                            condition28 = value63 == (TransmissionType == 1 ? 1 : 2);
                            product121 = value62 * (min(value100 * 1.5, 1.0) * value99);

                            if (TransmissionType == 2)
                            {
                                product121 *= value101 * (value99 - 1.0) + 1.0;
                            }

                            if (ShGridQuality != 3)
                            {
                                sum98 = ratio.xz * g_shGridSize.zw - g_shGridSize.xy;
                                shGrid3DSample2 = g_shGrid3D.SampleLevel(g_SH3DSml_shared, float3(sum98, 0.8125), 0.0);

                                bool2 condition25 = sum98 < 0.0;
                                bool condition26 = condition25.y || condition25.x;
                                bool2 condition27 = 1.0 < sum98;

                                blended14 = lerp(saturate((ratio.y - shGrid3DSample2.w) * g_shGridFade), 1.0,
                                    condition26 || condition27.y || condition27.x ? 1.0 : 0.0);

                                if (ShGridQuality <= 1)
                                {
                                    dotProduct25 = dot(g_sh9[0], float4(1.0, direction.yzx));
                                    dotProduct26 = dot(g_sh9[1], float4(1.0, direction.yzx));
                                    dotProduct27 = dot(g_sh9[2], float4(1.0, direction.yzx));

                                    float4 blended16 = lerp(g_shGrid3D.SampleLevel(g_SH3DSml_shared,
                                        float3(sum98, 0.0625), 0.0), g_sh9[0], blended14);
                                    float4 blended17 = lerp(g_shGrid3D.SampleLevel(g_SH3DSml_shared,
                                        float3(sum98, 0.1875), 0.0), g_sh9[1], blended14);
                                    float4 blended18 = lerp(g_shGrid3D.SampleLevel(g_SH3DSml_shared,
                                        float3(sum98, 0.3125), 0.0), g_sh9[2], blended14);
                                    float dotProduct31 = dot(blended16.yzw, direction.yzx);
                                    float dotProduct32 = dot(blended17.yzw, direction.yzx);
                                    float dotProduct33 = dot(blended18.yzw, direction.yzx);

                                    sum106 = dotProduct31 + blended16.x;
                                    sum107 = dotProduct32 + blended17.x;
                                    sum108 = dotProduct33 + blended18.x;
                                    sum109 = blended16.x - dotProduct31;
                                    sum110 = blended17.x - dotProduct32;
                                    sum111 = blended18.x - dotProduct33;
                                }
                            }
                        }

                        float value104, dotProduct28, dotProduct29, dotProduct30, blended15;
                        float4 shGrid3DSample3;

                        if (ShGridQuality != 3)
                        {
                            float dotProduct18 = dot(-direction7.yzx, direction.yzx);

                            dotProduct19 = dot(direction7.yzx, direction.yzx);

                            if (!CustomShadingModel && (ShGridQuality == 0 || ShGridQuality == 2))
                            {
                                shGrid3DSample3 = g_shGrid3D.SampleLevel(g_SH3DSml_shared,
                                    float3(sum98, ShGridQuality == 0 ? 0.6875 : 0.9375), 0.0);

                                if (ShGridQuality == 2)
                                {
                                    blended15 = lerp(dot(shGrid3DSample3, float4(1.0, direction.yzx)), 1.0, blended14);
                                    dotProduct28 = dot(g_sh9[0].yzw, direction.yzx);
                                    dotProduct29 = dot(g_sh9[1].yzw, direction.yzx);
                                    dotProduct30 = dot(g_sh9[2].yzw, direction.yzx);
                                }
                            }

                            value104 = dotProduct18 * 2.0;
                        }
                        else
                        {
                            value104 = dotProduct17 * 2.0;
                        }

                        float value105 = abs(dotProduct19);
                        float3 sum113 = direction * -value104 - direction7;
                        float value119;

                        if (!CustomShadingModel)
                        {
                            float sum100, sum103, sum101, sum102, sum104, sum105;

                            if (ShGridQuality == 0 || ShGridQuality == 3)
                            {
                                float4 product109 = direction.yzzx * direction.xyzz;
                                float sum99 = direction.x * direction.x - direction.y * direction.y;
                                float3 product110 = g_sh9[6].xyz * sum99;

                                sum100 = product110.x + dot(g_sh9[3], product109);
                                sum101 = product110.y + dot(g_sh9[4], product109);
                                sum102 = product110.z + dot(g_sh9[5], product109);

                                if (ShGridQuality == 0)
                                {
                                    float3 product111 = lerp(shGrid3DSample2.xyz, g_sh9[6].xyz, blended14) * sum99;

                                    sum103 = product111.x + dot(lerp(g_shGrid3D.SampleLevel(g_SH3DSml_shared,
                                        float3(sum98, 0.4375), 0.0), g_sh9[3], blended14), product109);
                                    sum104 = product111.y + dot(lerp(g_shGrid3D.SampleLevel(g_SH3DSml_shared,
                                        float3(sum98, 0.5625), 0.0), g_sh9[4], blended14), product109);
                                    sum105 = product111.z + dot(lerp(shGrid3DSample3, g_sh9[5], blended14), product109);
                                    dotProduct25 += sum100;
                                    dotProduct26 += sum101;
                                    dotProduct27 += sum102;
                                    sum106 += sum103;
                                }
                            }
                            else if (ShGridQuality == 2)
                            {
                                sum106 = dotProduct28 + g_sh9[0].x;
                            }

                            if (ShGridQuality == 3)
                            {
                                sum106 = sum100 + (dotProduct22 + g_sh9[0].x);
                            }
                            else if (ShGridQuality == 0)
                            {
                                sum107 += sum104;
                            }
                            else if (ShGridQuality == 2)
                            {
                                sum107 = dotProduct29 + g_sh9[1].x;
                            }

                            if (ShGridQuality == 3)
                            {
                                sum107 = sum101 + (dotProduct23 + g_sh9[1].x);
                            }
                            else if (ShGridQuality == 0)
                            {
                                sum108 += sum105;
                            }
                            else if (ShGridQuality == 2)
                            {
                                sum108 = dotProduct30 + g_sh9[2].x;
                            }

                            if (ShGridQuality == 3)
                            {
                                sum108 = sum102 + (dotProduct24 + g_sh9[2].x);
                            }

                            float value107 = max(sum106, 0.0001);
                            float value108 = max(sum107, 0.0001);
                            float value109 = max(sum108, 0.0001);
                            float product112 = value70 * value107;
                            float product113 = value70 * value108;
                            float product114 = value70 * value109;

                            if (ShGridQuality == 2)
                            {
                                product112 *= blended15;
                                product113 *= blended15;
                                product114 *= blended15;
                            }

                            float value110 = abs(dotProduct19) * 2.0;
                            float product118 = power.x * product112;
                            float product119 = power.y * product113;
                            float product120 = power.z * product114;
                            float4 pMREMSample1 = g_PMREM.SampleLevel(g_PMREMSml_shared,
                                lerp(direction, sum113, saturate(product115)), (min(value110, 1.0) * 0.5 + 0.5)
                                * value111);
                            float3 value121 = 0.0 >= g_PMREMSettings.z ? exp2(pMREMSample1.w * 9.0)
                                * (pMREMSample1.xyz * pMREMSample1.xyz) * 0.125 : pMREMSample1.xyz;
                            float4 envBRDFLutSample2 = tex2Dlod(g_EnvBRDFLutSampler,
                                float4(float2(sum96, abs(dotProduct19)), 0.0, 0.0));
                            float blended31 = lerp(envBRDFLutSample2.y, envBRDFLutSample2.x, power3);
                            float factor28 = saturate(envBRDFLutSample2.z - value106);
                            float factor29 = saturate(value112
                                + pow(value112 + abs(dotProduct19), exp2(product117 * -16.0 - 1.0)) - 1.0);

                            if (ShGridQuality == 0)
                            {
                                sum109 += sum103;
                            }
                            else if (ShGridQuality == 3)
                            {
                                sum109 = sum100 + (g_sh9[0].x - dotProduct22);
                            }

                            if (ShGridQuality == 0)
                            {
                                sum110 += sum104;
                            }
                            else if (ShGridQuality == 3)
                            {
                                sum110 = sum101 + (g_sh9[1].x - dotProduct23);
                            }

                            if (ShGridQuality == 0)
                            {
                                sum111 += sum105;
                            }
                            else if (ShGridQuality == 3)
                            {
                                sum111 = sum102 + (g_sh9[2].x - dotProduct24);
                            }

                            float value116;

                            if (ShGridQuality != 2)
                            {
                                value116 = max(sum109, 0.0001);
                            }
                            else
                            {
                                value116 = blended15 * max(g_sh9[0].x - dotProduct28, 0.0001);
                            }

                            float value117;

                            if (ShGridQuality != 2)
                            {
                                value117 = max(sum110, 0.0001);
                            }
                            else
                            {
                                value117 = blended15 * max(g_sh9[1].x - dotProduct29, 0.0001);
                            }

                            float value118;

                            if (ShGridQuality != 2)
                            {
                                value118 = max(sum111, 0.0001);
                            }
                            else
                            {
                                value118 = blended15 * max(g_sh9[2].x - dotProduct30, 0.0001);
                            }

                            float value113;

                            if (ShGridQuality <= 1)
                            {
                                blended15 = min(value107 / max(dotProduct25, 0.0001), 1.0);
                                value113 = min(value108 / max(dotProduct26, 0.0001), 1.0);
                            }
                            else if (ShGridQuality == 2)
                            {
                                value113 = blended15;
                            }

                            float value114;

                            if (ShGridQuality <= 1)
                            {
                                value114 = min(value109 / max(dotProduct27, 0.0001), 1.0);
                            }
                            else if (ShGridQuality == 2)
                            {
                                value114 = blended15;
                            }

                            float product123, product124, product125;

                            if (ShGridQuality != 3)
                            {
                                product123 = value121.x * blended15;
                                product124 = value121.y * value113;
                                product125 = value121.z * value114;
                            }
                            else
                            {
                                product123 = value121.x;
                                product124 = value121.y;
                                product125 = value121.z;
                            }

                            float sum114;

                            if (g_enableSSR)
                            {
                                float value122 = min(pow(1.0 - gBufferChannel0Y1, 2.27) * 7.6625, 1.0);
                                float4 sSRMapSample1 = tex2Dlod(g_SSRtextureSmlSampler,
                                    float4(min(product, g_DRRParams.xy - g_DRRParams.zw), 0.0, value122
                                    * g_SSRparams.y));
                                float factor22 = saturate(sSRMapSample1.w / (sSRMapSample1.w + 0.033333335));
                                float product126 = factor22 * factor22;
                                float value123 = abs(dotProduct19) * abs(dotProduct19);

                                sum114 = product126 * product126 * 1.13 - value122 * min(value123, 1.0);

                                float factor23 = saturate(sum114);
                                float3 blended20;

                                if (ShGridQuality == 3)
                                {
                                    blended20 = lerp(value121, sSRMapSample1.xyz, factor23);
                                }
                                else
                                {
                                    product123 += factor23 * (sSRMapSample1.x - value121.x * blended15);
                                }

                                if (ShGridQuality == 3)
                                {
                                    product123 = blended20.x;
                                }
                                else
                                {
                                    product124 += factor23 * (sSRMapSample1.y - value121.y * value113);
                                }

                                if (ShGridQuality == 3)
                                {
                                    product124 = blended20.y;
                                }
                                else
                                {
                                    product125 += factor23 * (sSRMapSample1.z - value121.z * value114);
                                }

                                if (ShGridQuality == 3)
                                {
                                    product125 = blended20.z;
                                }
                            }
                            else
                            {
                                sum114 = 0.0;
                            }

                            float blended32 = lerp(blended31, min(blended31, 0.045), (1.0 - sum114)
                                * (condition23 ? 1.0 : 0.0));
                            float product163 = blended32
                                * (sum97.x * (factor29 * (product123 - product112 * power.x) + product118)) * value115;
                            float product164 = blended32
                                * (sum97.y * (factor29 * (product124 - product113 * power.y) + product119)) * value115;
                            float product165 = blended32
                                * (sum97.z * (factor29 * (product125 - product114 * power.z) + product120)) * value115;

                            if (SeparateSpecular)
                            {
                                value119 = condition16 ? 0.0 : 1.0;
                                product163 *= value119;
                            }

                            sum150 = product163 + (product118 * factor28
                                + (condition23 ? (condition28 ? product116 * (product121.x * value116) : 0.0) : 0.0));

                            if (SeparateSpecular)
                            {
                                product164 *= value119;
                            }

                            sum151 = product164 + (product119 * factor28
                                + (condition23 ? (condition28 ? product116 * (product121.y * value117) : 0.0) : 0.0));

                            if (SeparateSpecular)
                            {
                                product165 *= value119;
                            }

                            sum152 = product165 + (product120 * factor28
                                + (condition23 ? (condition28 ? product116 * (product121.z * value118) : 0.0) : 0.0));
                        }
                        else if (condition29)
                        {
                            float3 sum115 = direction7 - direction * dotProduct19;
                            float3 direction9 = normalize(sum115);
                            float value124 = max(1.0 - gBufferChannel0Y1 * gBufferChannel0Y1, 0.003921569);
                            float dotProduct34 = dot(direction, direction9);
                            float sum116 = 1.5707963 - value105 * 0.156583;
                            bool condition30 = dotProduct19 >= 0.0;
                            float sum117 = 1.5707963 - abs(dotProduct34) * 0.156583;
                            float sum118 = 1.0 - abs(dotProduct34);
                            float value125 = sqrt(sum118);
                            float sum119 = 1.5707963
                                - (dotProduct34 >= 0.0 ? sum117 * value125 : 3.1415925 - sum117 * value125);
                            float3 sum120 = direction9 - dotProduct34 * direction;
                            float product127 = rsqrt(dot(sum120, sum120) * dot(sum115, sum115) + 0.0001)
                                * dot(sum120, sum115);
                            float sum121 = dot(value124.xx, value124.xx) + 0.2;
                            float sum122 = dotProduct19 + dotProduct34 - 0.14;
                            float product128 = sum122 * sum122 * -0.5 / (sum121 * sum121) * 1.442695;
                            float product129 = exp2((product127 * 17.0 - 16.78) * 1.442695)
                                * (exp2(product128) / (sum121 * 2.5066283));
                            float dotProduct35 = dot(direction9, direction9);
                            float3 product130 = value120
                                * (power3 * (lerp(min((dotProduct35 + 1.0) * 0.25, 1.0), sum118, 0.33) * 0.3183099));
                            float value126;

                            if (ShGridQuality != 3)
                            {
                                value126 = dot(g_sh9[0].yzw, direction.yzx);
                            }
                            else
                            {
                                value126 = dot(g_sh9[0].wyz, direction);
                            }

                            float value127;

                            if (ShGridQuality != 3)
                            {
                                value127 = dot(g_sh9[1].yzw, direction.yzx);
                            }
                            else
                            {
                                value127 = dot(g_sh9[1].wyz, direction);
                            }

                            float value128;

                            if (ShGridQuality != 3)
                            {
                                value128 = dot(g_sh9[2].yzw, direction.yzx);
                            }
                            else
                            {
                                value128 = dot(g_sh9[2].wyz, direction);
                            }

                            float4 product131 = direction.yzzx * direction.xyzz;
                            float3 product132 = g_sh9[6].xyz * (direction.x * direction.x - direction.y * direction.y);
                            float value129 = sqrt(1.0 - value105);
                            float value130 = cos(abs(1.5707963
                                - (condition30 ? sum116 * value129 : 3.1415925 - sum116 * value129) - sum119) * 0.5);
                            float sum123 = 1.0 - value130 * 0.5;
                            float product133 = sum123 * sum123;
                            float sum124 = sum123 * (product133 * product133) * 0.9534794 + 0.04652057;
                            float sum125 = 1.0 - sum124;
                            float product134 = sum124 * (sum125 * sum125);
                            float3 product135 = min(-(product134 * product129 * exp2(product1 * (0.8 / value130))
                                + product130), 0.0) * -3.1415925;

                            sum150 = product135.x * (value70
                                * max(product132.x + dot(g_sh9[3], product131) + (value126 + g_sh9[0].x), 0.0001));
                            sum151 = product135.y * (value70
                                * max(product132.y + dot(g_sh9[4], product131) + (value127 + g_sh9[1].x), 0.0001));
                            sum152 = product135.z * (value70
                                * max(product132.z + dot(g_sh9[5], product131) + (value128 + g_sh9[2].x), 0.0001));
                        }
                        else
                        {
                            float sum126 = 1.0 - gBufferChannel0Y1 * gBufferChannel0Y1;
                            float value131 = min(power3 * power3 * 3.2, 1.0);
                            float4 envBRDFLutSample1 = tex2Dlod(g_EnvBRDFLutSampler,
                                float4(float2(sum126, value105), 0.0, 0.0));
                            float blended21 = lerp(envBRDFLutSample1.y, envBRDFLutSample1.x, power3);
                            float product136 = sum126 * sum126;
                            float value132 = abs(dotProduct19) * abs(dotProduct19);
                            bool4 condition31 = value103 == float4(2.0, 3.0, 4.0, 5.0);
                            float sum127 = power3 * 0.96 + 0.04;
                            float product137 = product136 * product136;
                            float value133 = max(1.0 - product136 * product136, 0.001);
                            float value134 = -abs(dotProduct19) * abs(dotProduct19);
                            float sum128 = value134 + 1.0001;
                            float product138 = sum128 * sum128;
                            float product139 = -(value132 / sum128) / value133 * 1.442695;
                            float sum129 = value133 * 4.0 + 1.0;
                            float3 value135 = condition31.x ? lerp(sum127, power, power3) : value131
                                * (power / (value98 + 0.004) - 1.0) + 1.0;
                            float value136 = condition31.x
                                ? lerp(blended21, (exp2(product139) * 4.0 / product138 + 1.0) / sum129
                                * envBRDFLutSample1.x, value62) : blended21;
                            float value140 = abs(dotProduct19) * 2.0;
                            float value141 = max(product136 * g_PMREMSettings.x + g_PMREMSettings.y, 0.0);
                            float product146 = gBufferChannel0Y1 * 1.35;
                            float4 pMREMSample2 = g_PMREM.SampleLevel(g_PMREMSml_shared,
                                lerp(direction, sum113, saturate(product146)), (min(value140, 1.0) * 0.5 + 0.5)
                                * value141);
                            float3 value142 = 0.0 >= g_PMREMSettings.z ? exp2(pMREMSample2.w * 9.0)
                                * (pMREMSample2.xyz * pMREMSample2.xyz) * 0.125 : pMREMSample2.xyz;
                            float product147 = value70 * value70;
                            float value143 = condition10 ? product147 : value70;
                            float factor24 = saturate(value143
                                + pow(value143 + value105, exp2(product137 * -16.0 - 1.0)) - 1.0);
                            float factor27 = saturate(envBRDFLutSample1.z - (condition31.x ? sum127 : value131));
                            float value147 = min((condition31.x ? sum127 : power3) * 50.0, 1.0);
                            bool condition35 = value63 == (TransmissionType == 1 ? 1 : 2);
                            float3 product158 = value62 * (value99 * min(value100 * 1.5, 1.0));

                            if (TransmissionType == 2)
                            {
                                product158 *= value101 * (value99 - 1.0) + 1.0;
                            }

                            float dotProduct36, dotProduct37, dotProduct38;

                            if (ShGridQuality == 3)
                            {
                                dotProduct36 = dot(g_sh9[0].wyz, direction);
                                dotProduct37 = dot(g_sh9[1].wyz, direction);
                                dotProduct38 = dot(g_sh9[2].wyz, direction);
                            }

                            float sum131, sum132, sum133, sum134;
                            float4 product140;

                            if (ShGridQuality == 0 || ShGridQuality == 3)
                            {
                                product140 = direction.yzzx * direction.xyzz;
                                sum131 = direction.x * direction.x - direction.y * direction.y;

                                float3 product141 = g_sh9[6].xyz * sum131;

                                sum132 = product141.x + dot(g_sh9[3], product140);
                                sum133 = product141.y + dot(g_sh9[4], product140);
                                sum134 = product141.z + dot(g_sh9[5], product140);
                            }

                            float blended22, dotProduct39, dotProduct42, dotProduct43, dotProduct44, sum135, sum138,
                                sum141, blended23, dotProduct40, dotProduct41, sum136, sum139, sum140, sum142, sum143;
                            float3 product142;
                            float4 shGrid3DSample5;

                            if (ShGridQuality != 3)
                            {
                                float2 sum130 = ratio.xz * g_shGridSize.zw - g_shGridSize.xy;
                                float4 shGrid3DSample4 = g_shGrid3D.SampleLevel(g_SH3DSml_shared,
                                    float3(sum130, 0.8125), 0.0);
                                bool2 condition32 = sum130 < 0.0;
                                bool condition33 = condition32.y || condition32.x;
                                bool2 condition34 = 1.0 < sum130;

                                blended22 = lerp(saturate((ratio.y - shGrid3DSample4.w) * g_shGridFade), 1.0,
                                    condition33 || condition34.y || condition34.x ? 1.0 : 0.0);

                                if (ShGridQuality <= 1)
                                {
                                    dotProduct39 = dot(g_sh9[0], float4(1.0, direction.yzx));
                                    dotProduct40 = dot(g_sh9[1], float4(1.0, direction.yzx));
                                    dotProduct41 = dot(g_sh9[2], float4(1.0, direction.yzx));

                                    if (ShGridQuality == 0)
                                    {
                                        dotProduct39 += sum132;
                                        dotProduct40 += sum133;
                                        dotProduct41 += sum134;
                                    }

                                    float4 blended24 = lerp(g_shGrid3D.SampleLevel(g_SH3DSml_shared,
                                        float3(sum130, 0.0625), 0.0), g_sh9[0], blended22);
                                    float4 blended25 = lerp(g_shGrid3D.SampleLevel(g_SH3DSml_shared,
                                        float3(sum130, 0.1875), 0.0), g_sh9[1], blended22);
                                    float4 blended26 = lerp(g_shGrid3D.SampleLevel(g_SH3DSml_shared,
                                        float3(sum130, 0.3125), 0.0), g_sh9[2], blended22);
                                    float dotProduct45 = dot(blended24.yzw, direction.yzx);
                                    float dotProduct46 = dot(blended25.yzw, direction.yzx);
                                    float dotProduct47 = dot(blended26.yzw, direction.yzx);

                                    sum138 = dotProduct45 + blended24.x;
                                    sum139 = dotProduct46 + blended25.x;
                                    sum140 = dotProduct47 + blended26.x;
                                    sum141 = blended24.x - dotProduct45;
                                    sum142 = blended25.x - dotProduct46;
                                    sum143 = blended26.x - dotProduct47;

                                    if (ShGridQuality == 0)
                                    {
                                        product142 = lerp(shGrid3DSample4.xyz, g_sh9[6].xyz, blended22) * sum131;
                                        sum135 = product142.x + dot(lerp(g_shGrid3D.SampleLevel(g_SH3DSml_shared,
                                            float3(sum130, 0.4375), 0.0), g_sh9[3], blended22), product140);
                                        sum136 = product142.y + dot(lerp(g_shGrid3D.SampleLevel(g_SH3DSml_shared,
                                            float3(sum130, 0.5625), 0.0), g_sh9[4], blended22), product140);
                                    }
                                }

                                if (ShGridQuality == 0 || ShGridQuality == 2)
                                {
                                    shGrid3DSample5 = g_shGrid3D.SampleLevel(g_SH3DSml_shared,
                                        float3(sum130, ShGridQuality == 0 ? 0.6875 : 0.9375), 0.0);

                                    if (ShGridQuality == 2)
                                    {
                                        blended23 = lerp(dot(shGrid3DSample5, float4(1.0, direction.yzx)), 1.0,
                                            blended22);
                                        dotProduct42 = dot(g_sh9[0].yzw, direction.yzx);
                                        dotProduct43 = dot(g_sh9[1].yzw, direction.yzx);
                                        dotProduct44 = dot(g_sh9[2].yzw, direction.yzx);
                                    }
                                    else
                                    {
                                        sum138 += sum135;
                                    }

                                    if (ShGridQuality == 2)
                                    {
                                        sum138 = dotProduct42 + g_sh9[0].x;
                                    }
                                }
                            }
                            else
                            {
                                sum138 = sum132 + (dotProduct36 + g_sh9[0].x);
                            }

                            if (ShGridQuality == 0)
                            {
                                sum139 += sum136;
                            }
                            else if (ShGridQuality == 2)
                            {
                                sum139 = dotProduct43 + g_sh9[1].x;
                            }
                            else if (ShGridQuality == 3)
                            {
                                sum139 = sum133 + (dotProduct37 + g_sh9[1].x);
                            }

                            float value137 = max(sum138, 0.0001);
                            float value138 = max(sum139, 0.0001);
                            float product143 = value70 * value137;
                            float product144 = value70 * value138;

                            if (ShGridQuality == 2)
                            {
                                product143 *= blended23;
                                product144 *= blended23;
                            }

                            float product152 = power.x * product143;
                            float product153 = power.y * product144;
                            float product155 = factor27 * product152;
                            float product156 = factor27 * product153;
                            float sum137;

                            if (ShGridQuality == 0)
                            {
                                sum137 = product142.z + dot(lerp(shGrid3DSample5, g_sh9[5], blended22), product140);
                                sum140 += sum137;
                            }
                            else if (ShGridQuality == 2)
                            {
                                sum140 = dotProduct44 + g_sh9[2].x;
                            }
                            else if (ShGridQuality == 3)
                            {
                                sum140 = sum134 + (dotProduct38 + g_sh9[2].x);
                            }

                            float value139 = max(sum140, 0.0001);
                            float product145 = value70 * value139;

                            if (ShGridQuality == 2)
                            {
                                product145 *= blended23;
                            }

                            float product154 = power.z * product145;
                            float product157 = factor27 * product154;
                            float value152, value153, value154;

                            if ((condition31.z || condition31.y) && 0.01 < factor19)
                            {
                                float value151 = min(value105 + 0.00001, 1.0);
                                float2 sum145 = product137 * float2(1086.9647, 3045.5508)
                                    + (value151 * value151 * float2(60.28956, 121.81241)
                                    + (value151 * product136 * float2(-905.0006, 2597.4932)
                                    + (product136 * float2(799.08826, 442.7821)
                                    + (value151 * float2(-68.78018, 61.57746) + float2(13.673, 1.0)))));
                                float ratio13 = sum145.x / sum145.y;
                                float3 blended29 = lerp(power, g_pbrParams.mossAddColor * 2.0,
                                    g_pbrParams.mossAddColorTint);

                                value152 = factor19 * (product155 * g_pbrParams.mossIndirectBRDFFactor + ratio13
                                    * (product143 * blended29.x) * g_pbrParams.mossIndirectMult - product152
                                    * factor27) + product155;
                                value153 = factor19 * (product156 * g_pbrParams.mossIndirectBRDFFactor + ratio13
                                    * (product144 * blended29.y) * g_pbrParams.mossIndirectMult - product153
                                    * factor27) + product156;
                                value154 = factor19 * (product157 * g_pbrParams.mossIndirectBRDFFactor + ratio13
                                    * (product145 * blended29.z) * g_pbrParams.mossIndirectMult - product154
                                    * factor27) + product157;
                            }
                            else
                            {
                                value152 = product155;
                                value153 = product156;
                                value154 = product157;
                            }

                            if (ShGridQuality == 0)
                            {
                                sum141 += sum135;
                            }
                            else if (ShGridQuality == 3)
                            {
                                sum141 = sum132 + (g_sh9[0].x - dotProduct36);
                            }

                            if (ShGridQuality == 0)
                            {
                                sum142 += sum136;
                            }
                            else if (ShGridQuality == 3)
                            {
                                sum142 = sum133 + (g_sh9[1].x - dotProduct37);
                            }

                            if (ShGridQuality == 0)
                            {
                                sum143 += sum137;
                            }
                            else if (ShGridQuality == 3)
                            {
                                sum143 = sum134 + (g_sh9[2].x - dotProduct38);
                            }

                            float value148;

                            if (ShGridQuality != 2)
                            {
                                value148 = max(sum141, 0.0001);
                            }
                            else
                            {
                                value148 = blended23 * max(g_sh9[0].x - dotProduct42, 0.0001);
                            }

                            float value149;

                            if (ShGridQuality != 2)
                            {
                                value149 = max(sum142, 0.0001);
                            }
                            else
                            {
                                value149 = blended23 * max(g_sh9[1].x - dotProduct43, 0.0001);
                            }

                            float value150;

                            if (ShGridQuality != 2)
                            {
                                value150 = max(sum143, 0.0001);
                            }
                            else
                            {
                                value150 = blended23 * max(g_sh9[2].x - dotProduct44, 0.0001);
                            }

                            float value144;

                            if (ShGridQuality <= 1)
                            {
                                blended23 = min(value137 / max(dotProduct39, 0.0001), 1.0);
                                value144 = min(value138 / max(dotProduct40, 0.0001), 1.0);
                            }
                            else if (ShGridQuality == 2)
                            {
                                value144 = blended23;
                            }

                            float value145;

                            if (ShGridQuality <= 1)
                            {
                                value145 = min(value139 / max(dotProduct41, 0.0001), 1.0);
                            }
                            else if (ShGridQuality == 2)
                            {
                                value145 = blended23;
                            }

                            float product148, product149, product150;

                            if (ShGridQuality != 3)
                            {
                                product148 = value142.x * blended23;
                                product149 = value142.y * value144;
                                product150 = value142.z * value145;
                            }
                            else
                            {
                                product148 = value142.x;
                                product149 = value142.y;
                                product150 = value142.z;
                            }

                            float sum144;
                            float3 sSRMapXyz;

                            if (g_enableSSR)
                            {
                                float value146 = min(pow(1.0 - gBufferChannel0Y1, 2.27) * 7.6625, 1.0);
                                float4 sSRMapSample2 = tex2Dlod(g_SSRtextureSmlSampler,
                                    float4(min(product, g_DRRParams.xy - g_DRRParams.zw), 0.0, value146
                                    * g_SSRparams.y));
                                float factor25 = saturate(sSRMapSample2.w / (sSRMapSample2.w + 0.033333335));
                                float product151 = factor25 * factor25;

                                sum144 = product151 * product151 * 1.13 - value146 * min(value132, 1.0);

                                float factor26 = saturate(sum144);
                                float3 blended27;

                                if (ShGridQuality == 3)
                                {
                                    blended27 = lerp(value142, sSRMapSample2.xyz, factor26);
                                }
                                else
                                {
                                    product148 += factor26 * (sSRMapSample2.x - value142.x * blended23);
                                }

                                if (ShGridQuality == 3)
                                {
                                    product148 = blended27.x;
                                }

                                sSRMapXyz = sSRMapSample2.xyz;

                                if (ShGridQuality != 3)
                                {
                                    product149 += factor26 * (sSRMapSample2.y - value142.y * value144);
                                }
                                else
                                {
                                    product149 = blended27.y;
                                }

                                if (ShGridQuality != 3)
                                {
                                    product150 += factor26 * (sSRMapSample2.z - value142.z * value145);
                                }
                                else
                                {
                                    product150 = blended27.z;
                                }
                            }
                            else
                            {
                                sum144 = 0.0;
                                sSRMapXyz = 0.0;
                            }

                            float blended28 = lerp(value136, min(value136, 0.045), (1.0 - sum144)
                                * (condition23 ? 1.0 : 0.0));

                            if (0.01 < factor21 && condition31.w)
                            {
                                float value155 = min(value105 + 0.00001, 1.0);
                                float2 sum146 = product137 * float2(1086.9647, 3045.5508)
                                    + (value155 * value155 * float2(60.28956, 121.81241)
                                    + (value155 * product136 * float2(-905.0006, 2597.4932)
                                    + (product136 * float2(799.08826, 442.7821)
                                    + (value155 * float2(-68.78018, 61.57746) + float2(13.673, 1.0)))));
                                float ratio14 = sum146.x / sum146.y;
                                float3 blended30 = lerp(power, g_pbrParams.snowScatterColor * 2.0,
                                    g_pbrParams.snowScatterColorTint);
                                float sum147 = product155 * g_pbrParams.snowIndirectBRDFFactor + ratio14
                                    * (product143 * blended30.x) * g_pbrParams.snowIndirectMultBase;
                                float sum148 = product156 * g_pbrParams.snowIndirectBRDFFactor + ratio14
                                    * (product144 * blended30.y) * g_pbrParams.snowIndirectMultBase;
                                float sum149 = product157 * g_pbrParams.snowIndirectBRDFFactor + ratio14
                                    * (product145 * blended30.z) * g_pbrParams.snowIndirectMultBase;
                                float3 product159 = (0.45 - saturate((dotProduct20 * 0.5 + 0.5) * 1.25) * 0.24999999)
                                    * (blended30 * sSRMapXyz) * g_pbrParams.snowIndirectMultShittySS;

                                value152 = lerp(value152, g_enableSSR ? product159.x + sum147 : sum147, factor21);
                                value153 = lerp(value153, g_enableSSR ? product159.y + sum148 : sum148, factor21);
                                value154 = lerp(value154, g_enableSSR ? product159.z + sum149 : sum149, factor21);
                            }

                            float product160 = blended28
                                * (value135.x * (factor24 * (product148 - product143 * power.x) + product152))
                                * value147;
                            float product161 = blended28
                                * (value135.y * (factor24 * (product149 - product144 * power.y) + product153))
                                * value147;
                            float product162 = blended28
                                * (value135.z * (factor24 * (product150 - product145 * power.z) + product154))
                                * value147;

                            if (SeparateSpecular)
                            {
                                float value156 = condition16 ? 0.0 : 1.0;

                                product160 *= value156;
                                product161 *= value156;
                                product162 *= value156;
                            }

                            sum150 = product160 + ((condition23
                                ? (condition35 ? product147 * (value148 * product158.x) : 0.0) : 0.0) + value152);
                            sum151 = product161 + ((condition23
                                ? (condition35 ? product147 * (value149 * product158.y) : 0.0) : 0.0) + value153);
                            sum152 = product162 + ((condition23
                                ? (condition35 ? product147 * (value150 * product158.z) : 0.0) : 0.0) + value154);
                        }

                        if (!EnableShadows)
                        {
                            if (0.0 < value67)
                            {
                                float value165;
                                float2 product181;
                                float3 sum163, product217;

                                if (!CustomShadingModel)
                                {
                                    bool condition36 = g_lightingQuality >= 2;
                                    float sum153 = sum96 * sum96 + max(0.3 - abs(gBufferChannel0Y1) * 1.3, 0.0);
                                    float value157 = max(sum153, 0.01597927);
                                    float factor30 = saturate(value157 * value157 + g_sunAngularSize * 0.33333334);
                                    float product166 = factor30 * factor30;
                                    float sum154 = (factor16 * product166 - factor16) * factor16 + 1.0;
                                    float ratio15 = product166 / (sum154 * sum154 * 3.1415925);
                                    float product167 = factor30 * 0.5;
                                    float sum155 = 1.0 - factor30 * 0.5;
                                    float value158 = condition36 ? 0.25 / max(value105, factor15) : 0.25
                                        / ((value105 * sum155 + product167) * (factor15 * sum155 + product167)
                                        + 1.1755e-38);
                                    float value159 = exp2(dotProduct21 * (dotProduct21 * -5.55473 - 6.98316));
                                    float3 product168 = sum97 * lerp(power3, 1.0, value159);
                                    float3 product169 = power3 * sum97;
                                    float sum156 = sum153 * (dotProduct21 * dotProduct21) * 2.5 - 1.0;
                                    float sum157 = sum156 * exp2(value105 * (value105 * -5.55473 - 6.98316)) + 1.0;
                                    float sum158 = sum156 * exp2(factor15 * (factor15 * -5.55473 - 6.98316)) + 1.0;
                                    float2 value166;

                                    if (condition23)
                                    {
                                        float factor31 = saturate(dot(direction7, g_sunLight.m_dir));
                                        float3 product170 = (value101
                                            * (value99 * (condition12 ? 1.0 : condition10
                                            ? speedTreePropertyAtlasSample1.xyz : 0.0) - 1.0) + 1.0) * value99;
                                        float3 product171 = value62 * product170;
                                        float product173, sum160, value160;
                                        float3 product177;

                                        if (TransmissionType == 2)
                                        {
                                            float sum159 = (1.0 - value62) * 0.2 + 0.8;
                                            float product172 = sum159 * sum159;

                                            product173 = product172 * product172;
                                            sum160 = (factor31 * product173 - factor31) * factor31 + 1.0;

                                            float sum161 = dotProduct20 * 0.5 + 0.5;
                                            float3 sum162 = 1.0 - product170 * value62;
                                            float3 product175 = sum162 * 4.0;

                                            product177 = (factor15 * sum162 + product171)
                                                * (min(sum161 * sum161 + 0.75, 1.0) * product175 - product175 + 1.0);
                                        }
                                        else
                                        {
                                            value160 = factor31 * factor31;
                                        }

                                        if (TransmissionType == 2)
                                        {
                                            value160 = product173 / (sum160 * sum160 * 3.1415925);
                                        }

                                        float3 product174 = saturate(-dotProduct20) * (value160 * product171);
                                        float value162;

                                        if (TransmissionType == 1)
                                        {
                                            value162 = lerp(value62, 1.0, factor15);
                                        }
                                        else
                                        {
                                            value162 = product177.x;
                                        }

                                        float product179 = value100 * (value162 - factor15);
                                        float value161;
                                        float3 product176, product178;

                                        if (TransmissionType == 1)
                                        {
                                            product176 = product174 * 0.47746485;
                                            product178 = product170 * 0.3183099;
                                            value161 = product176.x;
                                        }
                                        else
                                        {
                                            value161 = product174.x;
                                        }

                                        float value163;

                                        if (TransmissionType == 1)
                                        {
                                            value163 = product178.x;
                                        }
                                        else
                                        {
                                            value163 = 0.3183099;
                                        }

                                        float2 value164;

                                        if (TransmissionType == 1)
                                        {
                                            value164 = product178.yz * (product179 + product176.yz);
                                        }
                                        else
                                        {
                                            value164 = (value100 * (product177.yz - factor15) + product174.yz)
                                                * 0.3183099;
                                        }

                                        value165 = condition28 ? value163 * (product179 + value161) : 0.0;
                                        value166 = condition28 ? value164 : 0.0;
                                    }
                                    else
                                    {
                                        value165 = 0.0;
                                        value166 = 0.0;
                                    }

                                    float3 product180 = factor15
                                        * (value115 * (ratio15 * value158)
                                        * (condition36 ? product168 : (1.0 - power3 * sum97) * value159 + product169));

                                    if (SeparateSpecular)
                                    {
                                        product180 *= value119;
                                    }

                                    sum163 = power * (factor15
                                        * ((condition36 ? 0.3183099 : sum158 * sum157 * 0.3183099) * (1.0 - value106)))
                                        + product180;
                                    product181 = product107.yz * (value166 + sum163.yz) * value67;
                                }
                                else
                                {
                                    float3 value193;

                                    if (condition29)
                                    {
                                        float value167 = max(1.0 - gBufferChannel0Y1 * gBufferChannel0Y1, 0.003921569);
                                        float sum164 = 1.5707963 - value105 * 0.156583;
                                        bool condition37 = dotProduct19 >= 0.0;
                                        float sum165 = 1.5707963 - abs(dotProduct20) * 0.156583;
                                        float sum166 = 1.0 - abs(dotProduct20);
                                        float value168 = sqrt(sum166);
                                        float sum167 = 1.5707963
                                            - (dotProduct20 >= 0.0 ? value168 * sum165 : 3.1415925 - sum165 * value168);
                                        float3 sum168 = -dotProduct20 * direction - g_sunLight.m_dir;
                                        float product182 = value167 * value167;
                                        float3 product183 = product182 * float3(0.5, 1.2533141, 5.0132565);
                                        float sum169 = product182 * 2.0;
                                        float2 sum170 = dotProduct19 + dotProduct20 + float2(-0.035, -0.14);
                                        float2 product184 = sum170 * sum170 * -0.5;
                                        float ratio16 = exp2(product184.x / (product183.x * product183.x) * 1.442695)
                                            / product183.y;
                                        float ratio17 = exp2(product184.y / (sum169 * sum169) * 1.442695)
                                            / product183.z;
                                        float value169 = sqrt(1.0 - value105);
                                        float value170 = cos(abs(1.5707963
                                            - (condition37 ? value169 * sum164 : 3.1415925 - sum164 * value169)
                                            - sum167) * 0.5);
                                        float2 ratio18 = float2(1.19, 0.8) / value170;
                                        float ratio19 = 1.0 / (value170 * 0.36 + ratio18.x);
                                        float sum171 = 1.0 - value170 * 0.5;
                                        float product185 = sum171 * sum171;
                                        float sum172 = sum171 * (product185 * product185) * 0.9534794 + 0.04652057;
                                        float sum173 = 1.0 - sum172;
                                        float product186 = sum172 * (sum173 * sum173);
                                        float3 value171 = exp2(product1 * ratio18.y);
                                        float3 sum174 = direction7 - dotProduct19 * direction;
                                        float product187 = rsqrt(dot(sum168, sum168) * dot(sum174, sum174) + 0.0001)
                                            * dot(sum168, sum174);
                                        float3 sum175 = product187 * float3(0.5, -3.65, 17.0)
                                            + float3(0.5, -3.98, -16.78);
                                        float product188 = (ratio19 * (0.6 - product187 * 0.8) + 1.0)
                                            * sqrt(saturate(sum175.x));
                                        float sum176 = 1.0 - value170 * sqrt(max(1.0 - product188 * product188, 0.0));
                                        float product189 = sum176 * sum176;
                                        float sum177 = 1.0 - (sum176 * (product189 * product189) * 0.9534794
                                            + 0.04652057);
                                        float product190 = sum177 * sum177;
                                        float product191 = ratio19 * product188;
                                        float3 product192 = product1
                                            * (sqrt(1.0 - product191 * product191) * 0.5 / value170);
                                        float2 value172 = exp2(sum175.yz * 1.442695);
                                        float3 sum178 = product190 * (ratio16 * value172.x) * exp2(product192)
                                            + value171 * (product186 * (value172.y * ratio17));
                                        float sum179 = dot(normalize(sum174), -g_sunLight.m_dir) + 1.0;

                                        value67 *= saturate(value70 * 2.0 + abs(dotProduct20) - 1.0);
                                        value193 = -min(-(value120
                                            * (power3 * (lerp(saturate(sum179 * 0.25), sum166, 0.33) * 0.3183099))
                                            + sum178), 0.0);
                                    }
                                    else
                                    {
                                        bool condition38 = g_lightingQuality >= 2;
                                        float sum180 = 1.0 - gBufferChannel0Y1 * gBufferChannel0Y1;
                                        float sum181 = sum180 * sum180 + max(0.3 - abs(gBufferChannel0Y1) * 1.3, 0.0);
                                        float value173 = min(power3 * power3 * 3.2, 1.0);
                                        float3 sum182 = value173 * (power / (value98 + 0.004) - 1.0) + 1.0;
                                        float value174 = max(sum181, 0.01597927);
                                        float factor32 = saturate(value174 * value174 + g_sunAngularSize * 0.33333334);
                                        float product193 = factor32 * factor32;
                                        float sum183 = (factor16 * product193 - factor16) * factor16 + 1.0;
                                        float ratio20 = product193 / (sum183 * sum183 * 3.1415925);
                                        float product194 = factor32 * 0.5;
                                        float sum184 = 1.0 - factor32 * 0.5;
                                        float value175 = condition38 ? 0.25 / max(value105, factor15) : 0.25
                                            / ((value105 * sum184 + product194) * (factor15 * sum184 + product194)
                                            + 1.1755e-38);
                                        float value176 = exp2(dotProduct21 * (dotProduct21 * -5.55473 - 6.98316));
                                        float3 product195 = sum182 * lerp(power3, 1.0, value176);
                                        bool4 condition39 = value103 == float4(2.0, 3.0, 4.0, 5.0);
                                        float value177 = max(1.0 - sum181 * sum181, 0.001);
                                        float sum185 = 1.0001 - factor16 * factor16;
                                        float product196 = sum185 * sum185;
                                        float value178 = exp2(-(factor16 * factor16 / sum185) / value177 * 1.442695);
                                        float blended33 = lerp(value175, 1.0
                                            / ((value105 + factor15 - factor15 * value105) * 4.0), value62);
                                        float3 value179 = condition39.x
                                            ? lerp(lerp(power3, power, power3), 1.0, value176) : condition38
                                            ? product195 : (1.0 - power3 * sum182) * value176 + power3 * sum182;
                                        float value180 = condition39.x
                                            ? lerp(ratio20, (value178 * 4.0 / product196 + 1.0)
                                            / (value177 * 4.0 + 1.0), value62) : ratio20;
                                        float sum186 = sum181 * (dotProduct21 * dotProduct21) * 2.5 - 1.0;
                                        float product197 = value105 * (value105 * -5.55473 - 6.98316);
                                        float product198 = factor15 * (factor15 * -5.55473 - 6.98316);
                                        float value181 = condition38 ? 0.3183099 : (sum186 * exp2(product198) + 1.0)
                                            * (sum186 * exp2(product197) + 1.0) * 0.3183099;
                                        float sum187 = 1.0 - (condition39.x ? power3 : value173);
                                        float product199 = value181 * sum187;
                                        float value187;
                                        float2 value188;

                                        if (condition23)
                                        {
                                            float factor33 = saturate(dot(direction7, g_sunLight.m_dir));
                                            float3 product200 = (value101
                                                * (value99 * (condition12 ? 1.0 : condition10
                                                ? speedTreePropertyAtlasSample1.xyz : 0.0) - 1.0) + 1.0) * value99;
                                            float3 product201 = value62 * product200;
                                            bool condition40 = value63 == (TransmissionType == 1 ? 1 : 2);
                                            float product203, sum189, value182;
                                            float3 product206;

                                            if (TransmissionType == 2)
                                            {
                                                float sum188 = (1.0 - value62) * 0.2 + 0.8;
                                                float product202 = sum188 * sum188;

                                                product203 = product202 * product202;
                                                sum189 = (factor33 * product203 - factor33) * factor33 + 1.0;

                                                float sum190 = dotProduct20 * 0.5 + 0.5;
                                                float3 sum191 = 1.0 - product200 * value62;
                                                float3 product205 = sum191 * 4.0;

                                                product206 = (factor15 * sum191 + product201)
                                                    * (min(sum190 * sum190 + 0.75, 1.0) * product205 - product205
                                                    + 1.0);
                                            }
                                            else
                                            {
                                                value182 = factor33 * factor33;
                                            }

                                            if (TransmissionType == 2)
                                            {
                                                value182 = product203 / (sum189 * sum189 * 3.1415925);
                                            }

                                            float3 product204 = saturate(-dotProduct20) * (value182 * product201);
                                            float value184;

                                            if (TransmissionType == 1)
                                            {
                                                value184 = lerp(value62, 1.0, factor15);
                                            }
                                            else
                                            {
                                                value184 = product206.x;
                                            }

                                            float product209 = value100 * (value184 - factor15);
                                            float value183;
                                            float3 product207, product208;

                                            if (TransmissionType == 1)
                                            {
                                                product207 = product204 * 0.47746485;
                                                product208 = product200 * 0.3183099;
                                                value183 = product207.x;
                                            }
                                            else
                                            {
                                                value183 = product204.x;
                                            }

                                            float value185;

                                            if (TransmissionType == 1)
                                            {
                                                value185 = product208.x;
                                            }
                                            else
                                            {
                                                value185 = 0.3183099;
                                            }

                                            float2 value186;

                                            if (TransmissionType == 1)
                                            {
                                                value186 = product208.yz * (product209 + product207.yz);
                                            }
                                            else
                                            {
                                                value186 = (value100 * (product206.yz - factor15) + product204.yz)
                                                    * 0.3183099;
                                            }

                                            value187 = condition40 ? value185 * (product209 + value183) : 0.0;
                                            value188 = condition40 ? value186 : 0.0;
                                        }
                                        else
                                        {
                                            value187 = 0.0;
                                            value188 = 0.0;
                                        }

                                        float3 value191;

                                        if ((condition39.z || condition39.y) && 0.01 < factor19)
                                        {
                                            float sum192 = factor15 + 0.00001;
                                            float value189 = min(value105 + 0.00001, 1.0);
                                            float value190 = min(factor16 + 0.00001, 1.0);
                                            float sum193 = 1.0 - value190 * value190;
                                            float product210 = pow(sum193, 0.625) * 1.625
                                                * (1.0 / ((value189 + dotProduct20 - dotProduct20 * value189) * 4.0));
                                            float product211 = value189 * g_pbrParams.mossGrassSheenFactor;
                                            float sum194 = 1.0 - saturate(dotProduct21 + 0.00001);
                                            float product212 = sum194 * sum194;
                                            float product213 = product212 * product212;

                                            value191 = factor19 * (product210 * g_pbrParams.mossDirectMult
                                                + (condition39.z ? product211 : sum194 * product213 / sum192)
                                                * g_pbrParams.mossSheenFactor - value181 * sum187) + product199;
                                        }
                                        else
                                        {
                                            value191 = product199;
                                        }

                                        if (0.01 < factor21 && condition39.w)
                                        {
                                            float value192 = min(value105 + 0.00001, 1.0);
                                            float dotProduct48 = dot(direction7, -g_sunLight.m_dir);
                                            float sum195 = 1.0 / (rsqrt(1.0 - dotProduct48 * dotProduct48)
                                                * (1.0 - dotProduct48) * 1.0050251 + 1.0) + 1.0;
                                            float sum196 = -dotProduct48 * -0.634 + 1.0;
                                            float ratio21 = 0.59804404 / max(sum196 * sum196, 1e-37);
                                            float product214 = (value192 * 2.0 + 1.0) * (dotProduct20 * 2.0 + 1.0);
                                            float product215 = (ratio21 * sum195 + product214
                                                / ((value192 * 0.14142129 + 1.0) * (dotProduct20 * 0.14142129 + 1.0))
                                                - 1.0) * 0.995;
                                            float sum197 = dotProduct20 + value192;

                                            value191 = lerp(value191, product215 / (sum197 + 0.00001)
                                                * g_pbrParams.snowDirectMult * 0.079577476, factor21
                                                * (1.0 - (dotProduct48 * 0.5 + 0.5)));
                                        }

                                        float3 product216 = factor15
                                            * ((condition39.x ? blended33 : value175) * value180
                                            * min(power3 * 50.0, 1.0) * value179);

                                        if (SeparateSpecular)
                                        {
                                            product216 *= condition16 ? 0.0 : 1.0;
                                        }

                                        float3 sum198 = power * max(factor15 * value191, 0.0) + product216;

                                        value193 = float3(value187 + sum198.x, value188 + sum198.yz);
                                    }

                                    product217 = product107 * value193 * value67;
                                    sum150 += product217.x;
                                }

                                if (!CustomShadingModel)
                                {
                                    sum150 += product107.x * (value165 + sum163.x) * value67;
                                }
                                else
                                {
                                    sum151 += product217.y;
                                }

                                if (!CustomShadingModel)
                                {
                                    sum151 += product181.x;
                                }
                                else
                                {
                                    sum152 += product217.z;
                                }

                                if (!CustomShadingModel)
                                {
                                    sum152 += product181.y;
                                }
                            }
                        }
                        else if (0.0 < value71)
                        {
                            float value202;
                            float2 product233;
                            float3 sum209, product269;

                            if (!CustomShadingModel)
                            {
                                bool condition41 = g_lightingQuality >= 2;
                                float sum199 = sum96 * sum96 + max(0.3 - abs(gBufferChannel0Y1) * 1.3, 0.0);
                                float value194 = max(sum199, 0.01597927);
                                float factor34 = saturate(value194 * value194 + g_sunAngularSize * 0.33333334);
                                float product218 = factor34 * factor34;
                                float sum200 = (factor16 * product218 - factor16) * factor16 + 1.0;
                                float ratio22 = product218 / (sum200 * sum200 * 3.1415925);
                                float product219 = factor34 * 0.5;
                                float sum201 = 1.0 - factor34 * 0.5;
                                float value195 = condition41 ? 0.25 / max(value105, factor15) : 0.25
                                    / ((value105 * sum201 + product219) * (factor15 * sum201 + product219)
                                    + 1.1755e-38);
                                float value196 = exp2(dotProduct21 * (dotProduct21 * -5.55473 - 6.98316));
                                float3 product220 = sum97 * lerp(power3, 1.0, value196);
                                float3 product221 = power3 * sum97;
                                float sum202 = sum199 * (dotProduct21 * dotProduct21) * 2.5 - 1.0;
                                float sum203 = sum202 * exp2(value105 * (value105 * -5.55473 - 6.98316)) + 1.0;
                                float sum204 = sum202 * exp2(factor15 * (factor15 * -5.55473 - 6.98316)) + 1.0;
                                float2 value203;

                                if (condition23)
                                {
                                    float factor35 = saturate(dot(direction7, g_sunLight.m_dir));
                                    float3 product222 = (value101
                                        * (value99 * (condition12 ? 1.0 : condition10
                                        ? speedTreePropertyAtlasSample2.xyz : 0.0) - 1.0) + 1.0) * value99;
                                    float3 product223 = value62 * product222;
                                    float product225, sum206, value197;
                                    float3 product229;

                                    if (TransmissionType == 2)
                                    {
                                        float sum205 = (1.0 - value62) * 0.2 + 0.8;
                                        float product224 = sum205 * sum205;

                                        product225 = product224 * product224;
                                        sum206 = (factor35 * product225 - factor35) * factor35 + 1.0;

                                        float sum207 = dotProduct20 * 0.5 + 0.5;
                                        float3 sum208 = 1.0 - product222 * value62;
                                        float3 product227 = sum208 * 4.0;

                                        product229 = (factor15 * sum208 + product223)
                                            * (min(sum207 * sum207 + 0.75, 1.0) * product227 - product227 + 1.0);
                                    }
                                    else
                                    {
                                        value197 = factor35 * factor35;
                                    }

                                    if (TransmissionType == 2)
                                    {
                                        value197 = product225 / (sum206 * sum206 * 3.1415925);
                                    }

                                    float3 product226 = saturate(-dotProduct20) * (value197 * product223);
                                    float value199;

                                    if (TransmissionType == 1)
                                    {
                                        value199 = lerp(value62, 1.0, factor15);
                                    }
                                    else
                                    {
                                        value199 = product229.x;
                                    }

                                    float product231 = value100 * (value199 - factor15);
                                    float value198;
                                    float3 product228, product230;

                                    if (TransmissionType == 1)
                                    {
                                        product228 = product226 * 0.47746485;
                                        product230 = product222 * 0.3183099;
                                        value198 = product228.x;
                                    }
                                    else
                                    {
                                        value198 = product226.x;
                                    }

                                    float value200;

                                    if (TransmissionType == 1)
                                    {
                                        value200 = product230.x;
                                    }
                                    else
                                    {
                                        value200 = 0.3183099;
                                    }

                                    float2 value201;

                                    if (TransmissionType == 1)
                                    {
                                        value201 = product230.yz * (product231 + product228.yz);
                                    }
                                    else
                                    {
                                        value201 = (value100 * (product229.yz - factor15) + product226.yz) * 0.3183099;
                                    }

                                    value202 = condition28 ? value200 * (product231 + value198) : 0.0;
                                    value203 = condition28 ? value201 : 0.0;
                                }
                                else
                                {
                                    value202 = 0.0;
                                    value203 = 0.0;
                                }

                                float3 product232 = factor15
                                    * (value115 * (ratio22 * value195)
                                    * (condition41 ? product220 : (1.0 - power3 * sum97) * value196 + product221));

                                if (SeparateSpecular)
                                {
                                    product232 *= value119;
                                }

                                sum209 = power * (factor15
                                    * ((1.0 - value106) * (condition41 ? 0.3183099 : sum204 * sum203 * 0.3183099)))
                                    + product232;
                                product233 = product107.yz * (value203 + sum209.yz) * value71;
                            }
                            else
                            {
                                float3 value230;

                                if (condition29)
                                {
                                    float value204 = max(1.0 - gBufferChannel0Y1 * gBufferChannel0Y1, 0.003921569);
                                    float sum210 = 1.5707963 - value105 * 0.156583;
                                    bool condition42 = dotProduct19 >= 0.0;
                                    float sum211 = 1.5707963 - abs(dotProduct20) * 0.156583;
                                    float sum212 = 1.0 - abs(dotProduct20);
                                    float value205 = sqrt(sum212);
                                    float sum213 = 1.5707963
                                        - (dotProduct20 >= 0.0 ? sum211 * value205 : 3.1415925 - sum211 * value205);
                                    float3 sum214 = -dotProduct20 * direction - g_sunLight.m_dir;
                                    float product234 = value204 * value204;
                                    float3 product235 = product234 * float3(0.5, 1.2533141, 5.0132565);
                                    float sum215 = product234 * 2.0;
                                    float2 sum216 = dotProduct19 + dotProduct20 + float2(-0.035, -0.14);
                                    float2 product236 = sum216 * sum216 * -0.5;
                                    float ratio23 = exp2(product236.x / (product235.x * product235.x) * 1.442695)
                                        / product235.y;
                                    float ratio24 = exp2(product236.y / (sum215 * sum215) * 1.442695) / product235.z;
                                    float value206 = sqrt(1.0 - value105);
                                    float value207 = cos(abs(1.5707963
                                        - (condition42 ? sum210 * value206 : 3.1415925 - sum210 * value206) - sum213)
                                        * 0.5);
                                    float2 ratio25 = float2(1.19, 0.8) / value207;
                                    float ratio26 = 1.0 / (value207 * 0.36 + ratio25.x);
                                    float sum217 = 1.0 - value207 * 0.5;
                                    float product237 = sum217 * sum217;
                                    float sum218 = sum217 * (product237 * product237) * 0.9534794 + 0.04652057;
                                    float sum219 = 1.0 - sum218;
                                    float product238 = sum218 * (sum219 * sum219);
                                    float3 value208 = exp2(product1 * ratio25.y);
                                    float3 sum220 = direction7 - dotProduct19 * direction;
                                    float product239 = dot(sum214, sum220)
                                        * rsqrt(dot(sum214, sum214) * dot(sum220, sum220) + 0.0001);
                                    float3 sum221 = product239 * float3(0.5, -3.65, 17.0) + float3(0.5, -3.98, -16.78);
                                    float product240 = (ratio26 * (0.6 - product239 * 0.8) + 1.0)
                                        * sqrt(saturate(sum221.x));
                                    float sum222 = 1.0 - value207 * sqrt(max(1.0 - product240 * product240, 0.0));
                                    float product241 = sum222 * sum222;
                                    float sum223 = 1.0 - (sum222 * (product241 * product241) * 0.9534794 + 0.04652057);
                                    float product242 = sum223 * sum223;
                                    float product243 = ratio26 * product240;
                                    float3 product244 = product1
                                        * (sqrt(1.0 - product243 * product243) * 0.5 / value207);
                                    float2 value209 = exp2(sum221.yz * 1.442695);
                                    float3 sum224 = product242 * (ratio23 * value209.x) * exp2(product244) + value208
                                        * (product238 * (value209.y * ratio24));
                                    float sum225 = dot(normalize(sum220), -g_sunLight.m_dir) + 1.0;

                                    value71 *= saturate(value70 * 2.0 + abs(dotProduct20) - 1.0);
                                    value230 = -min(-(value120
                                        * (power3 * (lerp(saturate(sum225 * 0.25), sum212, 0.33) * 0.3183099))
                                        + sum224), 0.0);
                                }
                                else
                                {
                                    bool condition43 = g_lightingQuality >= 2;
                                    float sum226 = 1.0 - gBufferChannel0Y1 * gBufferChannel0Y1;
                                    float sum227 = sum226 * sum226 + max(0.3 - abs(gBufferChannel0Y1) * 1.3, 0.0);
                                    float value210 = min(power3 * power3 * 3.2, 1.0);
                                    float3 sum228 = value210 * (power / (value98 + 0.004) - 1.0) + 1.0;
                                    float value211 = max(sum227, 0.01597927);
                                    float factor36 = saturate(value211 * value211 + g_sunAngularSize * 0.33333334);
                                    float product245 = factor36 * factor36;
                                    float sum229 = (factor16 * product245 - factor16) * factor16 + 1.0;
                                    float ratio27 = product245 / (sum229 * sum229 * 3.1415925);
                                    float product246 = factor36 * 0.5;
                                    float sum230 = 1.0 - factor36 * 0.5;
                                    float value212 = condition43 ? 0.25 / max(value105, factor15) : 0.25
                                        / ((value105 * sum230 + product246) * (factor15 * sum230 + product246)
                                        + 1.1755e-38);
                                    float value213 = exp2(dotProduct21 * (dotProduct21 * -5.55473 - 6.98316));
                                    float3 product247 = sum228 * lerp(power3, 1.0, value213);
                                    bool4 condition44 = value103 == float4(2.0, 3.0, 4.0, 5.0);
                                    float value214 = max(1.0 - sum227 * sum227, 0.001);
                                    float sum231 = 1.0001 - factor16 * factor16;
                                    float product248 = sum231 * sum231;
                                    float value215 = exp2(-(factor16 * factor16 / sum231) / value214 * 1.442695);
                                    float blended34 = lerp(value212, 1.0
                                        / ((value105 + factor15 - factor15 * value105) * 4.0), value62);
                                    float3 value216 = condition44.x ? lerp(lerp(power3, power, power3), 1.0, value213)
                                        : condition43 ? product247 : (1.0 - power3 * sum228) * value213 + power3
                                        * sum228;
                                    float value217 = condition44.x
                                        ? lerp(ratio27, (value215 * 4.0 / product248 + 1.0) / (value214 * 4.0 + 1.0),
                                        value62) : ratio27;
                                    float sum232 = sum227 * (dotProduct21 * dotProduct21) * 2.5 - 1.0;
                                    float product249 = value105 * (value105 * -5.55473 - 6.98316);
                                    float product250 = factor15 * (factor15 * -5.55473 - 6.98316);
                                    float value218 = condition43 ? 0.3183099 : (sum232 * exp2(product250) + 1.0)
                                        * (sum232 * exp2(product249) + 1.0) * 0.3183099;
                                    float sum233 = 1.0 - (condition44.x ? power3 : value210);
                                    float product251 = value218 * sum233;
                                    float value224;
                                    float2 value225;

                                    if (condition23)
                                    {
                                        float factor37 = saturate(dot(direction7, g_sunLight.m_dir));
                                        float3 product252 = (value101
                                            * (value99 * (condition12 ? 1.0 : condition10
                                            ? speedTreePropertyAtlasSample2.xyz : 0.0) - 1.0) + 1.0) * value99;
                                        float3 product253 = value62 * product252;
                                        bool condition45 = value63 == (TransmissionType == 1 ? 1 : 2);
                                        float product255, sum235, value219;
                                        float3 product258;

                                        if (TransmissionType == 2)
                                        {
                                            float sum234 = (1.0 - value62) * 0.2 + 0.8;
                                            float product254 = sum234 * sum234;

                                            product255 = product254 * product254;
                                            sum235 = (factor37 * product255 - factor37) * factor37 + 1.0;

                                            float sum236 = dotProduct20 * 0.5 + 0.5;
                                            float3 sum237 = 1.0 - product252 * value62;
                                            float3 product257 = sum237 * 4.0;

                                            product258 = (factor15 * sum237 + product253)
                                                * (min(sum236 * sum236 + 0.75, 1.0) * product257 - product257 + 1.0);
                                        }
                                        else
                                        {
                                            value219 = factor37 * factor37;
                                        }

                                        if (TransmissionType == 2)
                                        {
                                            value219 = product255 / (sum235 * sum235 * 3.1415925);
                                        }

                                        float3 product256 = saturate(-dotProduct20) * (value219 * product253);
                                        float value221;

                                        if (TransmissionType == 1)
                                        {
                                            value221 = lerp(value62, 1.0, factor15);
                                        }
                                        else
                                        {
                                            value221 = product258.x;
                                        }

                                        float product261 = value100 * (value221 - factor15);
                                        float value220;
                                        float3 product259, product260;

                                        if (TransmissionType == 1)
                                        {
                                            product259 = product256 * 0.47746485;
                                            product260 = product252 * 0.3183099;
                                            value220 = product259.x;
                                        }
                                        else
                                        {
                                            value220 = product256.x;
                                        }

                                        float value222;

                                        if (TransmissionType == 1)
                                        {
                                            value222 = product260.x;
                                        }
                                        else
                                        {
                                            value222 = 0.3183099;
                                        }

                                        float2 value223;

                                        if (TransmissionType == 1)
                                        {
                                            value223 = product260.yz * (product261 + product259.yz);
                                        }
                                        else
                                        {
                                            value223 = (value100 * (product258.yz - factor15) + product256.yz)
                                                * 0.3183099;
                                        }

                                        value224 = condition45 ? value222 * (product261 + value220) : 0.0;
                                        value225 = condition45 ? value223 : 0.0;
                                    }
                                    else
                                    {
                                        value224 = 0.0;
                                        value225 = 0.0;
                                    }

                                    float3 value228;

                                    if ((condition44.z || condition44.y) && 0.01 < factor19)
                                    {
                                        float sum238 = factor15 + 0.00001;
                                        float value226 = min(value105 + 0.00001, 1.0);
                                        float value227 = min(factor16 + 0.00001, 1.0);
                                        float sum239 = 1.0 - value227 * value227;
                                        float product262 = pow(sum239, 0.625) * 1.625
                                            * (1.0 / ((value226 + dotProduct20 - dotProduct20 * value226) * 4.0));
                                        float product263 = value226 * g_pbrParams.mossGrassSheenFactor;
                                        float sum240 = 1.0 - saturate(dotProduct21 + 0.00001);
                                        float product264 = sum240 * sum240;
                                        float product265 = product264 * product264;

                                        value228 = factor19 * (product262 * g_pbrParams.mossDirectMult
                                            + (condition44.z ? product263 : sum240 * product265 / sum238)
                                            * g_pbrParams.mossSheenFactor - value218 * sum233) + product251;
                                    }
                                    else
                                    {
                                        value228 = product251;
                                    }

                                    if (0.01 < factor21 && condition44.w)
                                    {
                                        float value229 = min(value105 + 0.00001, 1.0);
                                        float dotProduct49 = dot(direction7, -g_sunLight.m_dir);
                                        float sum241 = 1.0 / (rsqrt(1.0 - dotProduct49 * dotProduct49)
                                            * (1.0 - dotProduct49) * 1.0050251 + 1.0) + 1.0;
                                        float sum242 = -dotProduct49 * -0.634 + 1.0;
                                        float ratio28 = 0.59804404 / max(sum242 * sum242, 1e-37);
                                        float product266 = (value229 * 2.0 + 1.0) * (dotProduct20 * 2.0 + 1.0);
                                        float product267 = (ratio28 * sum241 + product266
                                            / ((value229 * 0.14142129 + 1.0) * (dotProduct20 * 0.14142129 + 1.0))
                                            - 1.0) * 0.995;
                                        float sum243 = dotProduct20 + value229;

                                        value228 = lerp(value228, product267 / (sum243 + 0.00001)
                                            * g_pbrParams.snowDirectMult * 0.079577476, factor21
                                            * (1.0 - (dotProduct49 * 0.5 + 0.5)));
                                    }

                                    float3 product268 = factor15
                                        * ((condition44.x ? blended34 : value212) * value217 * min(power3 * 50.0, 1.0)
                                        * value216);

                                    if (SeparateSpecular)
                                    {
                                        product268 *= condition16 ? 0.0 : 1.0;
                                    }

                                    float3 sum244 = power * max(factor15 * value228, 0.0) + product268;

                                    value230 = float3(value224 + sum244.x, value225 + sum244.yz);
                                }

                                product269 = product107 * value230 * value71;
                                sum150 += product269.x;
                            }

                            if (!CustomShadingModel)
                            {
                                sum150 += product107.x * (value202 + sum209.x) * value71;
                            }
                            else
                            {
                                sum151 += product269.y;
                            }

                            if (!CustomShadingModel)
                            {
                                sum151 += product233.x;
                            }
                            else
                            {
                                sum152 += product269.z;
                            }

                            if (!CustomShadingModel)
                            {
                                sum152 += product233.y;
                            }
                        }
                    }
                    else
                    {
                        float3 direction10 = normalize(g_cameraPos.xyz - ratio);
                        float sum245 = 1.0 - gBufferChannel0Y1 * gBufferChannel0Y1;
                        float product270 = sum245 * sum245;
                        float value232 = min(power3 * power3 * 3.2, 1.0);
                        float3 sum246 = value232 * (power / (value98 + 0.004) - 1.0) + 1.0;
                        float dotProduct52 = dot(float4(ShGridQuality != 3 ? g_sh9[0].x : g_sh9[0].w, g_sh9[0].yz,
                            ShGridQuality != 3 ? g_sh9[0].w : g_sh9[0].x), float4(value55, direction.yz, value56));
                        float dotProduct53 = dot(float4(ShGridQuality != 3 ? g_sh9[1].x : g_sh9[1].w, g_sh9[1].yz,
                            ShGridQuality != 3 ? g_sh9[1].w : g_sh9[1].x), float4(value55, direction.yz, value56));
                        float dotProduct54 = dot(float4(ShGridQuality != 3 ? g_sh9[2].x : g_sh9[2].w, g_sh9[2].yz,
                            ShGridQuality != 3 ? g_sh9[2].w : g_sh9[2].x), float4(value55, direction.yz, value56));
                        float value243 = max(product270 * g_PMREMSettings.x + g_PMREMSettings.y, 0.0);
                        bool condition49 = 0.0 >= g_PMREMSettings.z;
                        float product275 = product270 * product270;
                        float value246 = min(power3 * 50.0, 1.0);
                        float sum253 = 1.0 - gBufferChannel0Y1;
                        float3 product279 = gBufferChannel0Sample.z
                            * pow(tex2Dlod(iceLUTMapSampler, float4(float2(sum62, 0.0), 0.0, 0.0)).xyz,
                            g_gammaCorrection.x);
                        float value252 = max(gBufferChannel0Y1 * (0.424 - product279.x * 0.281), 0.01597927);
                        float product281 = value252 * value252;
                        float product282 = product281 * product281;
                        float3 product284 = product279 * g_sunLight.m_color.xyz;
                        float dotProduct50, dotProduct51, dotProduct59;

                        if (ShGridQuality == 3)
                        {
                            dotProduct50 = dot(-direction10, direction);
                            dotProduct51 = dot(direction10, direction);
                            dotProduct59 = dot(g_sunLight.m_dir, direction);
                        }

                        float sum248;
                        float4 product271;

                        if (ShGridQuality == 0 || ShGridQuality == 3)
                        {
                            product271 = direction.yzzx * direction.xyzz;
                            sum248 = direction.x * direction.x - direction.y * direction.y;

                            float3 product272 = g_sh9[6].xyz * sum248;

                            dotProduct52 += product272.x + dot(g_sh9[3], product271);
                            dotProduct53 += product272.y + dot(g_sh9[4], product271);
                            dotProduct54 += product272.z + dot(g_sh9[5], product271);
                        }

                        float value233 = max(dotProduct52, 0.0001);
                        float value234 = max(dotProduct53, 0.0001);
                        float value235 = max(dotProduct54, 0.0001);
                        float blended35, product273, blended36;
                        float2 sum247;
                        float4 shGrid3DSample6, shGrid3DSample7;

                        if (ShGridQuality != 3)
                        {
                            dotProduct50 = dot(-direction10.yzx, direction.yzx);
                            dotProduct51 = dot(direction10.yzx, direction.yzx);
                            sum247 = ratio.xz * g_shGridSize.zw - g_shGridSize.xy;
                            shGrid3DSample6 = g_shGrid3D.SampleLevel(g_SH3DSml_shared, float3(sum247, 0.8125), 0.0);

                            bool2 condition46 = sum247 < 0.0;
                            bool condition47 = condition46.y || condition46.x;
                            bool2 condition48 = 1.0 < sum247;

                            blended35 = lerp(saturate((ratio.y - shGrid3DSample6.w) * g_shGridFade), 1.0, condition47
                                || condition48.y || condition48.x ? 1.0 : 0.0);
                            dotProduct59 = dot(g_sunLight.m_dir.yzx, direction.yzx);

                            if (ShGridQuality == 0 || ShGridQuality == 2)
                            {
                                shGrid3DSample7 = g_shGrid3D.SampleLevel(g_SH3DSml_shared,
                                    float3(sum247, ShGridQuality == 0 ? 0.6875 : 0.9375), 0.0);

                                if (ShGridQuality == 2)
                                {
                                    blended36 = lerp(dot(shGrid3DSample7, float4(1.0, direction.yzx)), 1.0, blended35);
                                    product273 = blended36 * value70;
                                }
                            }
                        }

                        float value231 = dotProduct50 * 2.0;
                        float value242 = abs(dotProduct51) * 2.0;
                        float sum249 = min(value242, 1.0) * 0.5 + 0.5;
                        float value247 = -dotProduct50 * dotProduct50;
                        float sum250 = 1.0 - (value247 + 1.0) * 0.56532305;
                        float3 value248 = sum250 >= 0.0 ? direction10 * -0.7518797 - direction
                            * (dotProduct50 * 0.7518797 + sqrt(sum250)) : 0.0;
                        float value249;

                        if (ShGridQuality != 3)
                        {
                            value249 = dot(value248.yzx, -direction.yzx);
                        }
                        else
                        {
                            value249 = dot(value248, -direction);
                        }

                        float3 sum251 = ratio - direction - (value248 * 2.0 * value249 + ratio);
                        float3 direction11 = normalize(gBufferChannel2Sample.w * 0.8
                            * (direction - sum251 * rsqrt(dot(sum251, sum251))) + normalize(sum251));
                        float dotProduct58 = dot(value248, direction11);
                        float sum252 = 1.0 - (1.0 - dotProduct58 * dotProduct58) * 1.7689002;
                        float3 value250 = sum252 >= 0.0 ? value248 * 1.33 - direction11
                            * (dotProduct58 * 1.33 + sqrt(sum252)) : 0.0;
                        float4 pMREMSample3 = g_PMREM.SampleLevel(g_PMREMSml_shared, value250, sum249
                            * max(sum253 * sum253 * g_PMREMSettings.x + g_PMREMSettings.y, 0.0));
                        float3 product280 = product279
                            * (condition49 ? exp2(pMREMSample3.w * 9.0) * (pMREMSample3.xyz * pMREMSample3.xyz) * 0.125
                            : pMREMSample3.xyz);
                        float value251 = -dotProduct59 * dotProduct59;
                        float sum254 = 1.0 - (value251 + 1.0) * 0.56532305;
                        float sum255 = dotProduct59 * 0.7518797 + sqrt(sum254);
                        float dotProduct60 = dot(-direction,
                            normalize(value250 + (sum254 >= 0.0 ? g_sunLight.m_dir * 0.7518797 - direction * sum255
                            : 0.0)));
                        float sum256 = (dotProduct60 * product282 - dotProduct60) * dotProduct60 + 1.0;
                        float product283 = sum256 * sum256;
                        float3 value253 = max(dotProduct59 * (product282 / (product283 * 3.1415925)) * g_HDRParams.y
                            * 0.063661985 * product284, 0.0);
                        float4 pMREMSample4 = g_PMREM.SampleLevel(g_PMREMSml_shared,
                            lerp(direction, direction * -value231 - direction10, saturate(gBufferChannel0Y1 * 1.35)),
                            sum249 * value243);
                        float3 value254 = condition49 ? exp2(pMREMSample4.w * 9.0)
                            * (pMREMSample4.xyz * pMREMSample4.xyz) * 0.125 : pMREMSample4.xyz;
                        float4 envBRDFLutSample3 = tex2Dlod(g_EnvBRDFLutSampler,
                            float4(float2(sum245, abs(dotProduct51)), 0.0, 0.0));
                        float blended41 = lerp(envBRDFLutSample3.y, envBRDFLutSample3.x, power3);
                        float factor40 = saturate(envBRDFLutSample3.z - value232);
                        float factor41 = saturate(value70
                            + (pow(value70 + abs(dotProduct51), exp2(product275 * -16.0 - 1.0)) - 1.0));
                        float value236, value237, value238;

                        if (ShGridQuality <= 1)
                        {
                            float dotProduct55 = dot(lerp(g_shGrid3D.SampleLevel(g_SH3DSml_shared,
                                float3(sum247, 0.0625), 0.0), g_sh9[0], blended35), float4(1.0, direction.yzx));
                            float dotProduct56 = dot(lerp(g_shGrid3D.SampleLevel(g_SH3DSml_shared,
                                float3(sum247, 0.1875), 0.0), g_sh9[1], blended35), float4(1.0, direction.yzx));
                            float dotProduct57 = dot(lerp(g_shGrid3D.SampleLevel(g_SH3DSml_shared,
                                float3(sum247, 0.3125), 0.0), g_sh9[2], blended35), float4(1.0, direction.yzx));

                            if (ShGridQuality == 0)
                            {
                                float3 product274 = lerp(shGrid3DSample6.xyz, g_sh9[6].xyz, blended35) * sum248;

                                dotProduct55 += product274.x
                                    + dot(lerp(g_shGrid3D.SampleLevel(g_SH3DSml_shared, float3(sum247, 0.4375), 0.0),
                                    g_sh9[3], blended35), product271);
                                dotProduct56 += product274.y
                                    + dot(lerp(g_shGrid3D.SampleLevel(g_SH3DSml_shared, float3(sum247, 0.5625), 0.0),
                                    g_sh9[4], blended35), product271);
                                dotProduct57 += product274.z
                                    + dot(lerp(shGrid3DSample7, g_sh9[5], blended35), product271);
                            }

                            value236 = max(dotProduct55, 0.0001);
                            value237 = max(dotProduct56, 0.0001);
                            value238 = max(dotProduct57, 0.0001);
                        }
                        else if (ShGridQuality == 3)
                        {
                            value236 = value233;
                            value237 = value234;
                            value238 = value235;
                        }

                        float value239;

                        if (ShGridQuality != 2)
                        {
                            value239 = value70 * value236;
                        }
                        else
                        {
                            value239 = product273 * value233;
                        }

                        float value240;

                        if (ShGridQuality != 2)
                        {
                            value240 = value70 * value237;
                        }
                        else
                        {
                            value240 = product273 * value234;
                        }

                        float value241;

                        if (ShGridQuality != 2)
                        {
                            value241 = value70 * value238;
                        }
                        else
                        {
                            value241 = product273 * value235;
                        }

                        float product276 = power.x * value239;
                        float product277 = power.y * value240;
                        float product278 = power.z * value241;
                        float blended37 = lerp(product280.x, value239 * power.x, gBufferChannel2Sample.w);
                        float blended38 = lerp(product280.y, value240 * power.y, gBufferChannel2Sample.w);
                        float blended39 = lerp(product280.z, value241 * power.z, gBufferChannel2Sample.w);
                        float value244;

                        if (ShGridQuality <= 1)
                        {
                            blended36 = min(value236 / value233, 1.0);
                            value244 = min(value237 / value234, 1.0);
                        }
                        else if (ShGridQuality == 2)
                        {
                            value244 = blended36;
                        }

                        float value245;

                        if (ShGridQuality <= 1)
                        {
                            value245 = min(value238 / value235, 1.0);
                        }
                        else if (ShGridQuality == 2)
                        {
                            value245 = blended36;
                        }

                        float product285, product286, product287;

                        if (ShGridQuality != 3)
                        {
                            product285 = blended36 * value254.x;
                            product286 = value244 * value254.y;
                            product287 = value245 * value254.z;
                        }
                        else
                        {
                            product285 = value254.x;
                            product286 = value254.y;
                            product287 = value254.z;
                        }

                        if (g_enableSSR)
                        {
                            float value255 = min(pow(1.0 - gBufferChannel0Y1, 2.27) * 7.6625, 1.0);
                            float4 sSRMapSample3 = tex2Dlod(g_SSRtextureSmlSampler,
                                float4(min(product, g_DRRParams.xy - g_DRRParams.zw), 0.0, value255 * g_SSRparams.y));
                            float factor38 = saturate(sSRMapSample3.w / (sSRMapSample3.w + 0.033333335));
                            float product288 = factor38 * factor38;
                            float value256 = abs(dotProduct51) * abs(dotProduct51);
                            float factor39 = saturate(product288 * product288 * 1.13 - value255 * min(value256, 1.0));
                            float3 blended40;

                            if (ShGridQuality == 3)
                            {
                                blended40 = lerp(value254, sSRMapSample3.xyz, factor39);
                            }
                            else
                            {
                                product285 += factor39 * (sSRMapSample3.x - value254.x * blended36);
                            }

                            if (ShGridQuality == 3)
                            {
                                product285 = blended40.x;
                            }
                            else
                            {
                                product286 += factor39 * (sSRMapSample3.y - value254.y * value244);
                            }

                            if (ShGridQuality == 3)
                            {
                                product286 = blended40.y;
                            }
                            else
                            {
                                product287 += factor39 * (sSRMapSample3.z - value254.z * value245);
                            }

                            if (ShGridQuality == 3)
                            {
                                product287 = blended40.z;
                            }
                        }

                        sum150 = blended37 * factor40 + blended41
                            * (sum246.x * (factor41 * (product285 - value239 * power.x) + product276)) * value246
                            + value253.x;
                        sum151 = blended38 * factor40 + blended41
                            * (sum246.y * (factor41 * (product286 - value240 * power.y) + product277)) * value246
                            + value253.y;
                        sum152 = blended39 * factor40 + blended41
                            * (sum246.z * (factor41 * (product287 - value241 * power.z) + product278)) * value246
                            + value253.z;
                    }

                    float4 factor42 = saturate((ratio.xzxz - g_fogParams.m_innerBB) * g_fogParams.m_outerBB);
                    float2 value257 = max(factor42.yw, factor42.xz);
                    float value258 = 0.0 != g_fogParams.m_colorEdgeFog.w
                        ? saturate((g_fogParams.m_scatterStartEnabled.z - ratio.y * 0.001)
                        * g_fogParams.m_scatterStartEnabled.w) * max(value257.y, value257.x) : 0.0;
                    float3 sum257 = ratio - g_fogParams.m_centerPosition.xyz;
                    float dotProduct61 = dot(sum257, sum257);
                    float product289 = (0.001 < abs(sum257.y) ? sum257.y : 0.001)
                        * g_fogParams.m_densityHeightFalloffDistance.y;
                    float ratio29 = (1.0 - exp2(-product289)) * g_fogParamsView.x / product289;
                    float product290 = dotProduct61 * rsqrt(dotProduct61);
                    float3 product291 = pow(saturate(dot(normalize(sum257), -g_sunLight.m_dir)),
                        max(g_fogParams.m_scatterColorSunExp.w, 0.0001)) * g_fogParams.m_scatterColorSunExp.xyz;
                    float product292 = max(product290 - g_fogParams.m_scatterStartEnabled.x, 0.0) * ratio29;
                    float blended42 = lerp(1.0
                        - min(exp2(-(ratio29 * max(product290 - g_fogParams.m_densityHeightFalloffDistance.z, 0.0))),
                        1.0), 1.0, value258);
                    float3 product293 = (g_fogParams.m_colorEdgeFog.xyz * blended42
                        + lerp(1.0 - min(exp2(-product292), 1.0), 1.0, value258) * product291)
                        * g_fogParams.m_scatterStartEnabled.y;
                    float sum258 = 1.0 - blended42 * g_fogParams.m_scatterStartEnabled.y;

                    value259 = sum150 * sum258 + product293.x;
                    value260 = sum151 * sum258 + product293.y;
                    value261 = sum152 * sum258 + product293.z;
                }
            }
        }
    }

    if (!EnableLocalShadows)
    {
        float value5;
        float2 factor1;
        float4 ssShadowMapSample;

        if (EnableShadows)
        {
            value5 = g_enableSSshadows ? 1.0 : 0.0;
            ssShadowMapSample = tex2Dlod(g_ssShadowMapSmlSampler, float4(product, 0.0, 0.0));
            factor1 = saturate(ssShadowMapSample.xy);
        }

        float gBufferChannel0Y;

        if (g_taaEnabled && g_lightingQuality == 0 && g_writeGBufferVelocityBranch)
        {
            float3 sum1 = g_cameraPos.xyz - ratio;
            float value6 = max(1.0 - gBufferChannel0Sample.y * 200.0, 0.0);
            float value7 = value6 * value6 != 0.0 ? 1.0 : 0.0;
            float sum2 = 1.0 - min(length(sum1) * 0.01, 1.0);
            float3 sum3 = tex2Dlod(g_normalsGGXRoughSampler, float4(ratio.xz * g_flakesParams.y, 0.0, 0.0)).xyz * 2.0
                - 1.0;
            float2 sum4 = direction.xz + sum3.xy;
            float3 direction1 = normalize(float3(sum4.x, direction.y * sum3.z, sum4.y));
            float dotProduct = dot(direction1, normalize(normalize(sum1) - g_sunLight.m_dir));
            float value8 = max(value7 * (0.0025000002 / (1.0 - dotProduct * dotProduct * 0.9975)) - g_flakesParams.x,
                0.0);
            float value9 = value8 * value8 != 0.0 ? 1.0 : 0.0;

            gBufferChannel0Y = lerp(gBufferChannel0Sample.y, g_flakesParams.z * sum2, value9);
            direction = lerp(lerp(direction, direction1, value9), direction1, value7 * (sum2 * g_flakesParams.w));
        }
        else
        {
            gBufferChannel0Y = gBufferChannel0Sample.y;
        }

        float value10;

        if (ShGridQuality != 3)
        {
            value10 = 1.0;
        }
        else
        {
            value10 = direction.x;
        }

        float value11;

        if (ShGridQuality != 3)
        {
            value11 = direction.x;
        }
        else
        {
            value11 = 1.0;
        }

        bool4 condition = sum == float4(1.0, 2.0, 3.0, 7.0);
        bool condition1 = condition.w || condition.z || condition.y;
        float value13 = condition1 ? gBufferChannel1Sample.w * g_SSAOParams[0].y : gBufferChannel1Sample.w;
        bool2 condition2 = sum == float2(4.0, 5.0);
        bool condition4 = condition3 || condition2.y || condition2.x;
        bool condition5 = g_lightingQuality < 2;
        bool2 condition6 = value4 == float2(0.0, 1.0);
        float value16 = condition6.x ? gBufferChannel0Sample.z : 0.0;
        bool condition7 = condition5 && 0.01 < value16;
        float sum5 = 1.0 - gBufferChannel0Sample.z;
        float value17 = condition4 ? value16 : condition1 ? gBufferChannel0Sample.z : 0.0;
        int value18 = condition4 ? (condition7 ? (TransmissionType == 1 ? 1 : 2) : 0) : condition1
            ? (TransmissionType == 1 ? 1 : 2) : 0;
        float value19 = condition4 ? (condition6.y ? sum5 : 1.0) : condition.x ? gBufferChannel2Sample.w : 1.0;
        float value21 = condition8 ? g_SSAOParams[2].x : condition4 ? g_SSAOParams[2].x : condition1
            ? g_SSAOParams[0].x : condition.x ? g_SSAOParams[1].x : 0.0;
        float power1 = pow(condition8 ? 0.23137255 : condition1 ? (condition.w ? 0.23137255 : gBufferChannel0Sample.x)
            : gBufferChannel0Sample.x, g_gammaCorrection.x);
        float value25;

        if (g_enableSSAO)
        {
            float sum7 = value21 * (tex2Dlod(g_depthBasedEffectsTextureLinearSmlSampler, float4(product, 0.0, 0.0)).x
                - 1.0) + 1.0;
            float sum8 = 1.0 - value13;

            if (CustomShadingModel && !SeparateSpecular || !CustomShadingModel && !EnableShadows)
            {
                value25 = min(sum7, sum8);
            }
            else
            {
                value25 = min(sum8, sum7);
            }
        }
        else
        {
            value25 = 1.0 - value13;
        }

        float value14, value22, value262;
        float4 speedTreePropertyAtlasSample;

        if (!EnableShadows)
        {
            speedTreePropertyAtlasSample = tex2Dlod(g_speedTreePropertiesSampler,
                float4(float2(gBufferChannel2Sample.w, 0.5), 0.0, 0.0));
            value14 = condition1 ? speedTreePropertyAtlasSample.w : 0.0;
            value22 = min(value19, 1.0);
        }
        else
        {
            float value12 = condition1 ? (condition.w ? 0.0 : value5) : value5;
            int value15 = condition1 ? (condition.y ? 0 : 1) : 0;
            float value20 = condition4 ? (condition5 ? saturate(1.0 - value16) * value12 : value12) : value12;
            float factor = saturate((condition1 ? 1.5 - gBufferChannel0Sample.z * 0.5 : 1.0) * ssShadowMapSample.z);
            float value23 = (condition8 ? 1 : condition4 ? 1 : value15) != 0 ? max(factor, factor1.x)
                : min(factor + factor1.x, 1.0);
            float sum6 = value20 - tex2Dlod(g_depthBasedEffectsTextureSmlSampler, float4(product, 0.0, 0.0)).z
                * value20;
            float value24;

            if (CustomShadingModel && !SeparateSpecular)
            {
                value24 = max(sum6, value23);
            }
            else
            {
                value24 = max(value23, sum6);
            }

            value262 = min(value19, (1.0 - value24) * (1.0 - factor1.y));
        }

        float value450, value451, value452;

        if (abs(0.011764707 - gBufferChannel2Sample.w) < 0.00001 && condition3)
        {
            float3 product294 = g_HDRParams.y * g_sunLight.m_color.xyz;
            float3 direction12 = normalize(g_cameraPos.xyz - ratio);
            float3 direction13 = normalize(direction12 - g_sunLight.m_dir);
            float factor43 = saturate(dot(direction, -g_sunLight.m_dir));
            float factor44 = saturate(dot(direction, direction13));
            float dotProduct65 = dot(-g_sunLight.m_dir, direction13);
            float sum259 = 1.0 - gBufferChannel0Y * gBufferChannel0Y;
            float product295 = sum259 * sum259;
            float sum260 = power1 * 0.96 + 0.04;
            float3 blended43 = lerp(sum260, power, power1);
            float product296 = product295 * product295;
            float value266 = max(1.0 - product295 * product295, 0.001);
            float sum262 = value266 * 4.0 + 1.0;
            float value272 = max(product295 * g_PMREMSettings.x + g_PMREMSettings.y, 0.0);
            float factor45 = saturate(gBufferChannel0Y * 1.35);
            float value273 = condition1 ? value25 * value25 : value25;
            float4 factor46 = saturate((ratio.xzxz - g_fogParams.m_innerBB) * g_fogParams.m_outerBB);
            float2 value277 = max(factor46.yw, factor46.xz);
            float value278 = 0.0 != g_fogParams.m_colorEdgeFog.w
                ? saturate((g_fogParams.m_scatterStartEnabled.z - ratio.y * 0.001)
                * g_fogParams.m_scatterStartEnabled.w) * max(value277.y, value277.x) : 0.0;
            float3 sum271 = ratio - g_fogParams.m_centerPosition.xyz;
            float dotProduct69 = dot(sum271, sum271);
            float product308 = (0.001 < abs(sum271.y) ? sum271.y : 0.001)
                * g_fogParams.m_densityHeightFalloffDistance.y;
            float ratio30 = (1.0 - exp2(-product308)) * g_fogParamsView.x / product308;
            float product309 = dotProduct69 * rsqrt(dotProduct69);
            float3 product310 = pow(saturate(dot(normalize(sum271), -g_sunLight.m_dir)),
                max(g_fogParams.m_scatterColorSunExp.w, 0.0001)) * g_fogParams.m_scatterColorSunExp.xyz;
            float product311 = max(product309 - g_fogParams.m_scatterStartEnabled.x, 0.0) * ratio30;
            float blended49 = lerp(1.0
                - min(exp2(-(ratio30 * max(product309 - g_fogParams.m_densityHeightFalloffDistance.z, 0.0))), 1.0),
                1.0, value278);
            float3 product312 = (g_fogParams.m_colorEdgeFog.xyz * blended49
                + lerp(1.0 - min(exp2(-product311), 1.0), 1.0, value278) * product310)
                * g_fogParams.m_scatterStartEnabled.y;
            float sum272 = 1.0 - blended49 * g_fogParams.m_scatterStartEnabled.y;
            float dotProduct62, dotProduct64;

            if (ShGridQuality == 3)
            {
                dotProduct62 = dot(-direction12, direction);
                dotProduct64 = dot(direction12, direction);
            }

            float sum264, sum265, sum266, sum267;
            float4 product299;

            if (ShGridQuality == 0 || ShGridQuality == 3)
            {
                product299 = direction.yzzx * direction.xyzz;
                sum264 = direction.x * direction.x - direction.y * direction.y;

                float3 product300 = g_sh9[6].xyz * sum264;

                sum265 = product300.x + dot(g_sh9[3], product299);
                sum266 = product300.y + dot(g_sh9[4], product299);
                sum267 = product300.z + dot(g_sh9[5], product299);
            }

            float value263, blended44, dotProduct66, sum268, dotProduct67, dotProduct68, sum269, sum270;
            float2 sum263;
            float3 product301;

            if (ShGridQuality != 3)
            {
                float dotProduct63 = dot(-direction12.yzx, direction.yzx);

                dotProduct64 = dot(direction12.yzx, direction.yzx);
                sum263 = ratio.xz * g_shGridSize.zw - g_shGridSize.xy;

                float4 shGrid3DSample8 = g_shGrid3D.SampleLevel(g_SH3DSml_shared, float3(sum263, 0.8125), 0.0);
                bool2 condition50 = sum263 < 0.0;
                bool condition51 = condition50.y || condition50.x;
                bool2 condition52 = 1.0 < sum263;

                blended44 = lerp(saturate((ratio.y - shGrid3DSample8.w) * g_shGridFade), 1.0, condition51
                    || condition52.y || condition52.x ? 1.0 : 0.0);

                if (ShGridQuality <= 1)
                {
                    dotProduct66 = dot(g_sh9[0], float4(1.0, direction.yzx));
                    dotProduct67 = dot(g_sh9[1], float4(1.0, direction.yzx));
                    dotProduct68 = dot(g_sh9[2], float4(1.0, direction.yzx));

                    if (ShGridQuality == 0)
                    {
                        dotProduct66 += sum265;
                        dotProduct67 += sum266;
                        dotProduct68 += sum267;
                    }

                    float4 blended46 = lerp(g_shGrid3D.SampleLevel(g_SH3DSml_shared, float3(sum263, 0.0625), 0.0),
                        g_sh9[0], blended44);
                    float4 blended47 = lerp(g_shGrid3D.SampleLevel(g_SH3DSml_shared, float3(sum263, 0.1875), 0.0),
                        g_sh9[1], blended44);
                    float4 blended48 = lerp(g_shGrid3D.SampleLevel(g_SH3DSml_shared, float3(sum263, 0.3125), 0.0),
                        g_sh9[2], blended44);

                    sum268 = dot(blended46.yzw, direction.yzx) + blended46.x;
                    sum269 = dot(blended47.yzw, direction.yzx) + blended47.x;
                    sum270 = dot(blended48.yzw, direction.yzx) + blended48.x;

                    if (ShGridQuality == 0)
                    {
                        product301 = lerp(shGrid3DSample8.xyz, g_sh9[6].xyz, blended44) * sum264;
                    }
                }

                value263 = dotProduct63 * 2.0;
            }
            else
            {
                value263 = dotProduct62 * 2.0;
            }

            float value264 = abs(dotProduct64);
            float value265 = abs(dotProduct64) * abs(dotProduct64);
            float value267 = -abs(dotProduct64) * abs(dotProduct64);
            float sum261 = value267 + 1.0001;
            float product297 = sum261 * sum261;
            float product298 = -(value265 / sum261) / value266 * 1.442695;

            if (ShGridQuality == 0)
            {
                sum268 += product301.x + dot(lerp(g_shGrid3D.SampleLevel(g_SH3DSml_shared, float3(sum263, 0.4375),
                    0.0), g_sh9[3], blended44), product299);
            }
            else if (ShGridQuality == 2)
            {
                sum268 = dot(g_sh9[0].yzw, direction.yzx) + g_sh9[0].x;
            }
            else if (ShGridQuality == 3)
            {
                sum268 = sum265 + (dot(g_sh9[0].wyz, direction) + g_sh9[0].x);
            }

            if (ShGridQuality == 0)
            {
                sum269 += product301.y + dot(lerp(g_shGrid3D.SampleLevel(g_SH3DSml_shared, float3(sum263, 0.5625),
                    0.0), g_sh9[4], blended44), product299);
            }
            else if (ShGridQuality == 2)
            {
                sum269 = dot(g_sh9[1].yzw, direction.yzx) + g_sh9[1].x;
            }
            else if (ShGridQuality == 3)
            {
                sum269 = sum266 + (dot(g_sh9[1].wyz, direction) + g_sh9[1].x);
            }

            float value268 = max(sum268, 0.0001);
            float value269 = max(sum269, 0.0001);
            float product302 = value25 * value268;
            float product303 = value25 * value269;
            float value271 = abs(dotProduct64) * 2.0;
            float4 pMREMSample5 = g_PMREM.SampleLevel(g_PMREMSml_shared,
                lerp(direction, direction * -value263 - direction12, factor45), (min(value271, 1.0) * 0.5 + 0.5)
                * value272);
            float3 value279 = 0.0 >= g_PMREMSettings.z ? exp2(pMREMSample5.w * 9.0)
                * (pMREMSample5.xyz * pMREMSample5.xyz) * 0.125 : pMREMSample5.xyz;
            float4 envBRDFLutSample4 = tex2Dlod(g_EnvBRDFLutSampler,
                float4(float2(sum259, abs(dotProduct64)), 0.0, 0.0));
            float blended51 = lerp(lerp(envBRDFLutSample4.y, envBRDFLutSample4.x, power1),
                (exp2(product298) * 4.0 / product297 + 1.0) / sum262 * envBRDFLutSample4.x, value17);
            float factor49 = saturate(envBRDFLutSample4.z - sum260);
            float factor50 = saturate(value273 + pow(value273 + abs(dotProduct64), exp2(product296 * -16.0 - 1.0))
                - 1.0);
            float blended45;

            if (ShGridQuality == 0 || ShGridQuality == 2)
            {
                float4 shGrid3DSample9 = g_shGrid3D.SampleLevel(g_SH3DSml_shared,
                    float3(sum263, ShGridQuality == 0 ? 0.6875 : 0.9375), 0.0);

                if (ShGridQuality == 2)
                {
                    blended45 = lerp(dot(shGrid3DSample9, float4(1.0, direction.yzx)), 1.0, blended44);
                }
                else
                {
                    sum270 += product301.z + dot(lerp(shGrid3DSample9, g_sh9[5], blended44), product299);
                }

                if (ShGridQuality == 2)
                {
                    sum270 = dot(g_sh9[2].yzw, direction.yzx) + g_sh9[2].x;
                }
            }
            else if (ShGridQuality == 3)
            {
                sum270 = sum267 + (dot(g_sh9[2].wyz, direction) + g_sh9[2].x);
            }

            float value270 = max(sum270, 0.0001);
            float product304 = value25 * value270;

            if (ShGridQuality == 2)
            {
                product302 *= blended45;
                product303 *= blended45;
                product304 *= blended45;
            }

            float product305 = power.x * product302;
            float product306 = power.y * product303;
            float product307 = power.z * product304;
            float value274;

            if (ShGridQuality <= 1)
            {
                blended45 = min(value268 / max(dotProduct66, 0.0001), 1.0);
                value274 = min(value269 / max(dotProduct67, 0.0001), 1.0);
            }
            else if (ShGridQuality == 2)
            {
                value274 = blended45;
            }

            float value275;

            if (ShGridQuality <= 1)
            {
                value275 = min(value270 / max(dotProduct68, 0.0001), 1.0);
            }
            else if (ShGridQuality == 2)
            {
                value275 = blended45;
            }

            float product313, product314, product315;

            if (ShGridQuality != 3)
            {
                product313 = blended45 * value279.x;
                product314 = value274 * value279.y;
                product315 = value275 * value279.z;
            }
            else
            {
                product313 = value279.x;
                product314 = value279.y;
                product315 = value279.z;
            }

            if (g_enableSSR)
            {
                float value280 = min(pow(1.0 - gBufferChannel0Y, 2.27) * 7.6625, 1.0);
                float4 sSRMapSample4 = tex2Dlod(g_SSRtextureSmlSampler,
                    float4(min(product, g_DRRParams.xy - g_DRRParams.zw), 0.0, value280 * g_SSRparams.y));
                float factor47 = saturate(sSRMapSample4.w / (sSRMapSample4.w + 0.033333335));
                float product316 = factor47 * factor47;
                float factor48 = saturate(product316 * product316 * 1.13 - value280 * min(value265, 1.0));
                float3 blended50;

                if (ShGridQuality == 3)
                {
                    blended50 = lerp(value279, sSRMapSample4.xyz, factor48);
                }
                else
                {
                    product313 += factor48 * (sSRMapSample4.x - value279.x * blended45);
                }

                if (ShGridQuality == 3)
                {
                    product313 = blended50.x;
                }
                else
                {
                    product314 += factor48 * (sSRMapSample4.y - value279.y * value274);
                }

                if (ShGridQuality == 3)
                {
                    product314 = blended50.y;
                }
                else
                {
                    product315 += factor48 * (sSRMapSample4.z - value279.z * value275);
                }

                if (ShGridQuality == 3)
                {
                    product315 = blended50.z;
                }
            }

            float product317 = blended51
                * (blended43.x * (factor50 * (product313 - product302 * power.x) + product305));
            float product318 = blended51
                * (blended43.y * (factor50 * (product314 - product303 * power.y) + product306));
            float product319 = blended51
                * (blended43.z * (factor50 * (product315 - product304 * power.z) + product307));
            float value276;

            if (SeparateSpecular)
            {
                value276 = condition8 ? 0.0 : 1.0;
                product317 *= value276;
            }

            float sum273 = product305 * factor49 + product317;

            if (SeparateSpecular)
            {
                product318 *= value276;
            }

            float sum274 = product306 * factor49 + product318;

            if (SeparateSpecular)
            {
                product319 *= value276;
            }

            float sum275 = product307 * factor49 + product319;

            if (!EnableShadows)
            {
                if (0.0 < value22)
                {
                    bool condition53 = g_lightingQuality >= 2;
                    float sum276 = sum259 * sum259 + max(0.3 - abs(gBufferChannel0Y) * 1.3, 0.0);
                    float value281 = max(sum276, 0.01597927);
                    float value282 = min(value281 * value281, 1.0);
                    float product320 = value282 * value282;
                    float sum277 = (factor44 * product320 - factor44) * factor44 + 1.0;
                    float ratio31 = product320 / (sum277 * sum277 * 3.1415925);
                    float product321 = value282 * 0.5;
                    float sum278 = 1.0 - value282 * 0.5;
                    float value283 = condition53 ? 0.25 / max(value264, factor43) : 0.25
                        / ((value264 * sum278 + product321) * (factor43 * sum278 + product321) + 1.1755e-38);
                    float value284 = max(1.0 - sum276 * sum276, 0.001);
                    float sum279 = 1.0001 - factor44 * factor44;
                    float product322 = sum279 * sum279;
                    float product323 = -(factor44 * factor44 / sum279) / value284 * 1.442695;
                    float blended52 = lerp(ratio31, (exp2(product323) * 4.0 / product322 + 1.0)
                        / (value284 * 4.0 + 1.0), value17);
                    float3 blended53 = lerp(lerp(power1, power, power1), 1.0,
                        exp2(dotProduct65 * (dotProduct65 * -5.55473 - 6.98316)));
                    float ratio32 = 1.0 / ((value264 + factor43 - factor43 * value264) * 4.0);
                    float sum280 = sum276 * (dotProduct65 * dotProduct65) * 2.5 - 1.0;
                    float sum281 = factor43 * -5.55473 - 6.98316;
                    float product324 = value264 * (value264 * -5.55473 - 6.98316);
                    float product325 = (sum280 * exp2(factor43 * sum281) + 1.0) * (sum280 * exp2(product324) + 1.0)
                        * 0.3183099;
                    float3 product326 = factor43
                        * (min(power1 * 50.0, 1.0) * (blended52 * lerp(value283, ratio32, value17)) * blended53);

                    if (SeparateSpecular)
                    {
                        product326 *= value276;
                    }

                    float3 product327 = product294
                        * (power * max(factor43 * ((1.0 - power1) * (condition53 ? 0.3183099 : product325)), 0.0)
                        + product326) * value22;

                    sum273 += product327.x;
                    sum274 += product327.y;
                    sum275 += product327.z;
                }
            }
            else if (0.0 < value262)
            {
                bool condition54 = g_lightingQuality >= 2;
                float sum282 = sum259 * sum259 + max(0.3 - abs(gBufferChannel0Y) * 1.3, 0.0);
                float value285 = max(sum282, 0.01597927);
                float value286 = min(value285 * value285, 1.0);
                float product328 = value286 * value286;
                float sum283 = (factor44 * product328 - factor44) * factor44 + 1.0;
                float ratio33 = product328 / (sum283 * sum283 * 3.1415925);
                float product329 = value286 * 0.5;
                float sum284 = 1.0 - value286 * 0.5;
                float value287 = condition54 ? 0.25 / max(value264, factor43) : 0.25
                    / ((value264 * sum284 + product329) * (factor43 * sum284 + product329) + 1.1755e-38);
                float value288 = max(1.0 - sum282 * sum282, 0.001);
                float sum285 = 1.0001 - factor44 * factor44;
                float product330 = sum285 * sum285;
                float product331 = -(factor44 * factor44 / sum285) / value288 * 1.442695;
                float blended54 = lerp(ratio33, (exp2(product331) * 4.0 / product330 + 1.0) / (value288 * 4.0 + 1.0),
                    value17);
                float3 blended55 = lerp(lerp(power1, power, power1), 1.0,
                    exp2(dotProduct65 * (dotProduct65 * -5.55473 - 6.98316)));
                float ratio34 = 1.0 / ((value264 + factor43 - factor43 * value264) * 4.0);
                float sum286 = sum282 * (dotProduct65 * dotProduct65) * 2.5 - 1.0;
                float sum287 = factor43 * -5.55473 - 6.98316;
                float product332 = value264 * (value264 * -5.55473 - 6.98316);
                float product333 = (sum286 * exp2(factor43 * sum287) + 1.0) * (sum286 * exp2(product332) + 1.0)
                    * 0.3183099;
                float3 product334 = factor43
                    * (blended54 * lerp(value287, ratio34, value17) * min(power1 * 50.0, 1.0) * blended55);

                if (SeparateSpecular)
                {
                    product334 *= value276;
                }

                float3 product335 = product294
                    * (power * max(factor43 * ((condition54 ? 0.3183099 : product333) * (1.0 - power1)), 0.0)
                    + product334) * value262;

                sum273 += product335.x;
                sum274 += product335.y;
                sum275 += product335.z;
            }

            value450 = sum273 * sum272 + product312.x;
            value451 = sum274 * sum272 + product312.y;
            value452 = sum275 * sum272 + product312.z;
        }
        else
        {
            float value289 = max(max(power.z, power.y), power.x);
            float sum343, sum344, sum345;

            if (sum != 0.0)
            {
                float4 speedTreePropertyAtlasSample3;

                if (EnableShadows)
                {
                    speedTreePropertyAtlasSample3 = tex2Dlod(g_speedTreePropertiesSampler,
                        float4(float2(gBufferChannel2Sample.w, 0.5), 0.0, 0.0));
                    value14 = condition1 ? speedTreePropertyAtlasSample3.w : 0.0;
                }

                float sum288 = value289 + 0.00001;
                bool condition55 = condition1 || condition4;
                float3 value290 = condition55 ? power / sum288 : 0.0;
                float value291 = condition55 ? sum288 : 0.0;
                bool condition56 = condition4 ? condition7 : condition1;
                float value292 = condition4 ? 1.0 : value14;
                float3 product336 = g_HDRParams.y * g_sunLight.m_color.xyz;
                float3 direction14 = normalize(g_cameraPos.xyz - ratio);
                float3 direction15 = normalize(direction14 - g_sunLight.m_dir);
                float dotProduct73 = dot(direction, -g_sunLight.m_dir);
                float factor51 = saturate(dotProduct73);
                float factor52 = saturate(dot(direction, direction15));
                float dotProduct74 = dot(-g_sunLight.m_dir, direction15);
                bool condition62;
                float value294, factor55, factor57;
                float3 value311;

                if (CustomShadingModel)
                {
                    float value293 = float(g_pbrParams.shadingModel);
                    bool2 condition57 = value293 == float2(3.0, 4.0);

                    value294 = (condition57.y || condition57.x) && condition.y ? 4.0 : condition.x || condition2.x
                        ? value293 : 0.0;
                    value311 = sqrt(power);

                    float factor53 = saturate(1.0 - float(g_lightingQuality) * 0.33333334);
                    float blended61 = lerp(g_pbrParams.mossMinMaskMult, g_pbrParams.mossMaxMaskMult, factor53);
                    float2 sum305 = value311.y - value311.xz;
                    float2 factor54 = saturate((sum305 + float2(-0.003, -0.05)) * float2(142.85715, 6.6666665));
                    float product351 = abs(sum305.x) * 20.0;

                    factor55 = saturate(blended61 * (factor54.y * min(factor54.x - min(product351, 1.0) + 1.0, 1.0)));

                    float3 factor56 = saturate((value311 - 0.7) * 6.666665);

                    factor57 = saturate(lerp(g_pbrParams.snowMinMaskMult, g_pbrParams.snowMaxMaskMult, factor53)
                        * (factor56.z * (factor56.y * factor56.x)));
                    condition62 = value294 == 1.0;
                }

                float dotProduct70, dotProduct72, dotProduct75, dotProduct76, dotProduct77;

                if (ShGridQuality == 3)
                {
                    dotProduct70 = dot(-direction14, direction);
                    dotProduct72 = dot(direction14, direction);

                    if (!CustomShadingModel)
                    {
                        dotProduct75 = dot(g_sh9[0].wyz, direction);
                        dotProduct76 = dot(g_sh9[1].wyz, direction);
                        dotProduct77 = dot(g_sh9[2].wyz, direction);
                    }
                }

                bool condition61;
                float sum289, value297, blended56, dotProduct78, sum299, sum302, value302, product344, product345,
                    value303, product346, value306, dotProduct79, dotProduct80, sum300, sum301, sum303, sum304;
                float2 sum291;
                float3 sum290, product350;
                float4 shGrid3DSample10;

                if (!CustomShadingModel)
                {
                    sum289 = 1.0 - gBufferChannel0Y * gBufferChannel0Y;
                    value297 = min(power1 * power1 * 3.2, 1.0);
                    sum290 = value297 * (power / (value289 + 0.004) - 1.0) + 1.0;

                    float product337 = sum289 * sum289;

                    value302 = max(product337 * g_PMREMSettings.x + g_PMREMSettings.y, 0.0);
                    product344 = gBufferChannel0Y * 1.35;
                    product345 = value25 * value25;
                    value303 = condition1 ? product345 : value25;
                    product346 = product337 * product337;
                    value306 = min(power1 * 50.0, 1.0);
                    condition61 = value18 == (TransmissionType == 1 ? 1 : 2);
                    product350 = value17 * (min(value291 * 1.5, 1.0) * value290);

                    if (TransmissionType == 2)
                    {
                        product350 *= value292 * (value290 - 1.0) + 1.0;
                    }

                    if (ShGridQuality != 3)
                    {
                        sum291 = ratio.xz * g_shGridSize.zw - g_shGridSize.xy;
                        shGrid3DSample10 = g_shGrid3D.SampleLevel(g_SH3DSml_shared, float3(sum291, 0.8125), 0.0);

                        bool2 condition58 = sum291 < 0.0;
                        bool condition59 = condition58.y || condition58.x;
                        bool2 condition60 = 1.0 < sum291;

                        blended56 = lerp(saturate((ratio.y - shGrid3DSample10.w) * g_shGridFade), 1.0, condition59
                            || condition60.y || condition60.x ? 1.0 : 0.0);

                        if (ShGridQuality <= 1)
                        {
                            dotProduct78 = dot(g_sh9[0], float4(1.0, direction.yzx));
                            dotProduct79 = dot(g_sh9[1], float4(1.0, direction.yzx));
                            dotProduct80 = dot(g_sh9[2], float4(1.0, direction.yzx));

                            float4 blended58 = lerp(g_shGrid3D.SampleLevel(g_SH3DSml_shared, float3(sum291, 0.0625),
                                0.0), g_sh9[0], blended56);
                            float4 blended59 = lerp(g_shGrid3D.SampleLevel(g_SH3DSml_shared, float3(sum291, 0.1875),
                                0.0), g_sh9[1], blended56);
                            float4 blended60 = lerp(g_shGrid3D.SampleLevel(g_SH3DSml_shared, float3(sum291, 0.3125),
                                0.0), g_sh9[2], blended56);
                            float dotProduct84 = dot(blended58.yzw, direction.yzx);
                            float dotProduct85 = dot(blended59.yzw, direction.yzx);
                            float dotProduct86 = dot(blended60.yzw, direction.yzx);

                            sum299 = dotProduct84 + blended58.x;
                            sum300 = dotProduct85 + blended59.x;
                            sum301 = dotProduct86 + blended60.x;
                            sum302 = blended58.x - dotProduct84;
                            sum303 = blended59.x - dotProduct85;
                            sum304 = blended60.x - dotProduct86;
                        }
                    }
                }

                float value295, dotProduct81, dotProduct82, dotProduct83, blended57;
                float4 shGrid3DSample11;

                if (ShGridQuality != 3)
                {
                    float dotProduct71 = dot(-direction14.yzx, direction.yzx);

                    dotProduct72 = dot(direction14.yzx, direction.yzx);

                    if (!CustomShadingModel && (ShGridQuality == 0 || ShGridQuality == 2))
                    {
                        shGrid3DSample11 = g_shGrid3D.SampleLevel(g_SH3DSml_shared,
                            float3(sum291, ShGridQuality == 0 ? 0.6875 : 0.9375), 0.0);

                        if (ShGridQuality == 2)
                        {
                            blended57 = lerp(dot(shGrid3DSample11, float4(1.0, direction.yzx)), 1.0, blended56);
                            dotProduct81 = dot(g_sh9[0].yzw, direction.yzx);
                            dotProduct82 = dot(g_sh9[1].yzw, direction.yzx);
                            dotProduct83 = dot(g_sh9[2].yzw, direction.yzx);
                        }
                    }

                    value295 = dotProduct71 * 2.0;
                }
                else
                {
                    value295 = dotProduct70 * 2.0;
                }

                float value296 = abs(dotProduct72);
                float3 sum306 = direction * -value295 - direction14;
                float value310;

                if (!CustomShadingModel)
                {
                    float sum293, sum296, sum294, sum295, sum297, sum298;

                    if (ShGridQuality == 0 || ShGridQuality == 3)
                    {
                        float4 product338 = direction.yzzx * direction.xyzz;
                        float sum292 = direction.x * direction.x - direction.y * direction.y;
                        float3 product339 = g_sh9[6].xyz * sum292;

                        sum293 = product339.x + dot(g_sh9[3], product338);
                        sum294 = product339.y + dot(g_sh9[4], product338);
                        sum295 = product339.z + dot(g_sh9[5], product338);

                        if (ShGridQuality == 0)
                        {
                            float3 product340 = lerp(shGrid3DSample10.xyz, g_sh9[6].xyz, blended56) * sum292;

                            sum296 = product340.x + dot(lerp(g_shGrid3D.SampleLevel(g_SH3DSml_shared,
                                float3(sum291, 0.4375), 0.0), g_sh9[3], blended56), product338);
                            sum297 = product340.y + dot(lerp(g_shGrid3D.SampleLevel(g_SH3DSml_shared,
                                float3(sum291, 0.5625), 0.0), g_sh9[4], blended56), product338);
                            sum298 = product340.z + dot(lerp(shGrid3DSample11, g_sh9[5], blended56), product338);
                            dotProduct78 += sum293;
                            dotProduct79 += sum294;
                            dotProduct80 += sum295;
                            sum299 += sum296;
                        }
                    }
                    else if (ShGridQuality == 2)
                    {
                        sum299 = dotProduct81 + g_sh9[0].x;
                    }

                    if (ShGridQuality == 3)
                    {
                        sum299 = sum293 + (dotProduct75 + g_sh9[0].x);
                    }
                    else if (ShGridQuality == 0)
                    {
                        sum300 += sum297;
                    }
                    else if (ShGridQuality == 2)
                    {
                        sum300 = dotProduct82 + g_sh9[1].x;
                    }

                    if (ShGridQuality == 3)
                    {
                        sum300 = sum294 + (dotProduct76 + g_sh9[1].x);
                    }
                    else if (ShGridQuality == 0)
                    {
                        sum301 += sum298;
                    }
                    else if (ShGridQuality == 2)
                    {
                        sum301 = dotProduct83 + g_sh9[2].x;
                    }

                    if (ShGridQuality == 3)
                    {
                        sum301 = sum295 + (dotProduct77 + g_sh9[2].x);
                    }

                    float value298 = max(sum299, 0.0001);
                    float value299 = max(sum300, 0.0001);
                    float value300 = max(sum301, 0.0001);
                    float product341 = value25 * value298;
                    float product342 = value25 * value299;
                    float product343 = value25 * value300;

                    if (ShGridQuality == 2)
                    {
                        product341 *= blended57;
                        product342 *= blended57;
                        product343 *= blended57;
                    }

                    float value301 = abs(dotProduct72) * 2.0;
                    float product347 = power.x * product341;
                    float product348 = power.y * product342;
                    float product349 = power.z * product343;
                    float4 pMREMSample6 = g_PMREM.SampleLevel(g_PMREMSml_shared,
                        lerp(direction, sum306, saturate(product344)), (min(value301, 1.0) * 0.5 + 0.5) * value302);
                    float3 value312 = 0.0 >= g_PMREMSettings.z ? exp2(pMREMSample6.w * 9.0)
                        * (pMREMSample6.xyz * pMREMSample6.xyz) * 0.125 : pMREMSample6.xyz;
                    float4 envBRDFLutSample6 = tex2Dlod(g_EnvBRDFLutSampler,
                        float4(float2(sum289, abs(dotProduct72)), 0.0, 0.0));
                    float blended73 = lerp(envBRDFLutSample6.y, envBRDFLutSample6.x, power1);
                    float factor64 = saturate(envBRDFLutSample6.z - value297);
                    float factor65 = saturate(value303
                        + pow(value303 + abs(dotProduct72), exp2(product346 * -16.0 - 1.0)) - 1.0);

                    if (ShGridQuality == 0)
                    {
                        sum302 += sum296;
                    }
                    else if (ShGridQuality == 3)
                    {
                        sum302 = sum293 + (g_sh9[0].x - dotProduct75);
                    }

                    if (ShGridQuality == 0)
                    {
                        sum303 += sum297;
                    }
                    else if (ShGridQuality == 3)
                    {
                        sum303 = sum294 + (g_sh9[1].x - dotProduct76);
                    }

                    if (ShGridQuality == 0)
                    {
                        sum304 += sum298;
                    }
                    else if (ShGridQuality == 3)
                    {
                        sum304 = sum295 + (g_sh9[2].x - dotProduct77);
                    }

                    float value307;

                    if (ShGridQuality != 2)
                    {
                        value307 = max(sum302, 0.0001);
                    }
                    else
                    {
                        value307 = blended57 * max(g_sh9[0].x - dotProduct81, 0.0001);
                    }

                    float value308;

                    if (ShGridQuality != 2)
                    {
                        value308 = max(sum303, 0.0001);
                    }
                    else
                    {
                        value308 = blended57 * max(g_sh9[1].x - dotProduct82, 0.0001);
                    }

                    float value309;

                    if (ShGridQuality != 2)
                    {
                        value309 = max(sum304, 0.0001);
                    }
                    else
                    {
                        value309 = blended57 * max(g_sh9[2].x - dotProduct83, 0.0001);
                    }

                    float value304;

                    if (ShGridQuality <= 1)
                    {
                        blended57 = min(value298 / max(dotProduct78, 0.0001), 1.0);
                        value304 = min(value299 / max(dotProduct79, 0.0001), 1.0);
                    }
                    else if (ShGridQuality == 2)
                    {
                        value304 = blended57;
                    }

                    float value305;

                    if (ShGridQuality <= 1)
                    {
                        value305 = min(value300 / max(dotProduct80, 0.0001), 1.0);
                    }
                    else if (ShGridQuality == 2)
                    {
                        value305 = blended57;
                    }

                    float product352, product353, product354;

                    if (ShGridQuality != 3)
                    {
                        product352 = value312.x * blended57;
                        product353 = value312.y * value304;
                        product354 = value312.z * value305;
                    }
                    else
                    {
                        product352 = value312.x;
                        product353 = value312.y;
                        product354 = value312.z;
                    }

                    float sum307;

                    if (g_enableSSR)
                    {
                        float value313 = min(pow(1.0 - gBufferChannel0Y, 2.27) * 7.6625, 1.0);
                        float4 sSRMapSample5 = tex2Dlod(g_SSRtextureSmlSampler,
                            float4(min(product, g_DRRParams.xy - g_DRRParams.zw), 0.0, value313 * g_SSRparams.y));
                        float factor58 = saturate(sSRMapSample5.w / (sSRMapSample5.w + 0.033333335));
                        float product355 = factor58 * factor58;
                        float value314 = abs(dotProduct72) * abs(dotProduct72);

                        sum307 = product355 * product355 * 1.13 - value313 * min(value314, 1.0);

                        float factor59 = saturate(sum307);
                        float3 blended62;

                        if (ShGridQuality == 3)
                        {
                            blended62 = lerp(value312, sSRMapSample5.xyz, factor59);
                        }
                        else
                        {
                            product352 += factor59 * (sSRMapSample5.x - value312.x * blended57);
                        }

                        if (ShGridQuality == 3)
                        {
                            product352 = blended62.x;
                        }
                        else
                        {
                            product353 += factor59 * (sSRMapSample5.y - value312.y * value304);
                        }

                        if (ShGridQuality == 3)
                        {
                            product353 = blended62.y;
                        }
                        else
                        {
                            product354 += factor59 * (sSRMapSample5.z - value312.z * value305);
                        }

                        if (ShGridQuality == 3)
                        {
                            product354 = blended62.z;
                        }
                    }
                    else
                    {
                        sum307 = 0.0;
                    }

                    float blended74 = lerp(blended73, min(blended73, 0.045), (1.0 - sum307)
                        * (condition56 ? 1.0 : 0.0));
                    float product392 = blended74
                        * (sum290.x * (factor65 * (product352 - product341 * power.x) + product347)) * value306;
                    float product393 = blended74
                        * (sum290.y * (factor65 * (product353 - product342 * power.y) + product348)) * value306;
                    float product394 = blended74
                        * (sum290.z * (factor65 * (product354 - product343 * power.z) + product349)) * value306;

                    if (SeparateSpecular)
                    {
                        value310 = condition8 ? 0.0 : 1.0;
                        product392 *= value310;
                    }

                    sum343 = product392 + (product347 * factor64
                        + (condition56 ? (condition61 ? product345 * (value307 * product350.x) : 0.0) : 0.0));

                    if (SeparateSpecular)
                    {
                        product393 *= value310;
                    }

                    sum344 = product393 + (product348 * factor64
                        + (condition56 ? (condition61 ? product345 * (value308 * product350.y) : 0.0) : 0.0));

                    if (SeparateSpecular)
                    {
                        product394 *= value310;
                    }

                    sum345 = product394 + (product349 * factor64
                        + (condition56 ? (condition61 ? product345 * (value309 * product350.z) : 0.0) : 0.0));
                }
                else if (condition62)
                {
                    float3 sum308 = direction14 - direction * dotProduct72;
                    float3 direction16 = normalize(sum308);
                    float value315 = max(1.0 - gBufferChannel0Y * gBufferChannel0Y, 0.003921569);
                    float dotProduct87 = dot(direction, direction16);
                    float sum309 = 1.5707963 - value296 * 0.156583;
                    bool condition63 = dotProduct72 >= 0.0;
                    float sum310 = 1.5707963 - abs(dotProduct87) * 0.156583;
                    float sum311 = 1.0 - abs(dotProduct87);
                    float value316 = sqrt(sum311);
                    float sum312 = 1.5707963
                        - (dotProduct87 >= 0.0 ? sum310 * value316 : 3.1415925 - sum310 * value316);
                    float3 sum313 = direction16 - dotProduct87 * direction;
                    float product356 = rsqrt(dot(sum313, sum313) * dot(sum308, sum308) + 0.0001) * dot(sum313, sum308);
                    float sum314 = dot(value315.xx, value315.xx) + 0.2;
                    float sum315 = dotProduct72 + dotProduct87 - 0.14;
                    float product357 = sum315 * sum315 * -0.5 / (sum314 * sum314) * 1.442695;
                    float product358 = exp2((product356 * 17.0 - 16.78) * 1.442695)
                        * (exp2(product357) / (sum314 * 2.5066283));
                    float dotProduct88 = dot(direction16, direction16);
                    float3 product359 = value311
                        * (power1 * (lerp(min((dotProduct88 + 1.0) * 0.25, 1.0), sum311, 0.33) * 0.3183099));
                    float value317;

                    if (ShGridQuality != 3)
                    {
                        value317 = dot(g_sh9[0].yzw, direction.yzx);
                    }
                    else
                    {
                        value317 = dot(g_sh9[0].wyz, direction);
                    }

                    float value318;

                    if (ShGridQuality != 3)
                    {
                        value318 = dot(g_sh9[1].yzw, direction.yzx);
                    }
                    else
                    {
                        value318 = dot(g_sh9[1].wyz, direction);
                    }

                    float value319;

                    if (ShGridQuality != 3)
                    {
                        value319 = dot(g_sh9[2].yzw, direction.yzx);
                    }
                    else
                    {
                        value319 = dot(g_sh9[2].wyz, direction);
                    }

                    float4 product360 = direction.yzzx * direction.xyzz;
                    float3 product361 = g_sh9[6].xyz * (direction.x * direction.x - direction.y * direction.y);
                    float value320 = sqrt(1.0 - value296);
                    float value321 = cos(abs(1.5707963
                        - (condition63 ? value320 * sum309 : 3.1415925 - sum309 * value320) - sum312) * 0.5);
                    float sum316 = 1.0 - value321 * 0.5;
                    float product362 = sum316 * sum316;
                    float sum317 = sum316 * (product362 * product362) * 0.9534794 + 0.04652057;
                    float sum318 = 1.0 - sum317;
                    float product363 = sum317 * (sum318 * sum318);
                    float3 product364 = min(-(product363 * product358 * exp2(product1 * (0.8 / value321))
                        + product359), 0.0) * -3.1415925;

                    sum343 = product364.x * (value25
                        * max(product361.x + dot(g_sh9[3], product360) + (value317 + g_sh9[0].x), 0.0001));
                    sum344 = product364.y * (value25
                        * max(product361.y + dot(g_sh9[4], product360) + (value318 + g_sh9[1].x), 0.0001));
                    sum345 = product364.z * (value25
                        * max(product361.z + dot(g_sh9[5], product360) + (value319 + g_sh9[2].x), 0.0001));
                }
                else
                {
                    float sum319 = 1.0 - gBufferChannel0Y * gBufferChannel0Y;
                    float value322 = min(power1 * power1 * 3.2, 1.0);
                    float4 envBRDFLutSample5 = tex2Dlod(g_EnvBRDFLutSampler,
                        float4(float2(sum319, value296), 0.0, 0.0));
                    float blended63 = lerp(envBRDFLutSample5.y, envBRDFLutSample5.x, power1);
                    float product365 = sum319 * sum319;
                    float value323 = abs(dotProduct72) * abs(dotProduct72);
                    bool4 condition64 = value294 == float4(2.0, 3.0, 4.0, 5.0);
                    float sum320 = power1 * 0.96 + 0.04;
                    float product366 = product365 * product365;
                    float value324 = max(1.0 - product365 * product365, 0.001);
                    float value325 = -abs(dotProduct72) * abs(dotProduct72);
                    float sum321 = value325 + 1.0001;
                    float product367 = sum321 * sum321;
                    float product368 = -(value323 / sum321) / value324 * 1.442695;
                    float sum322 = value324 * 4.0 + 1.0;
                    float3 value326 = condition64.x ? lerp(sum320, power, power1) : value322
                        * (power / (value289 + 0.004) - 1.0) + 1.0;
                    float value327 = condition64.x
                        ? lerp(blended63, (exp2(product368) * 4.0 / product367 + 1.0) / sum322 * envBRDFLutSample5.x,
                        value17) : blended63;
                    float value331 = abs(dotProduct72) * 2.0;
                    float value332 = max(product365 * g_PMREMSettings.x + g_PMREMSettings.y, 0.0);
                    float product375 = gBufferChannel0Y * 1.35;
                    float4 pMREMSample7 = g_PMREM.SampleLevel(g_PMREMSml_shared,
                        lerp(direction, sum306, saturate(product375)), (min(value331, 1.0) * 0.5 + 0.5) * value332);
                    float3 value333 = 0.0 >= g_PMREMSettings.z ? exp2(pMREMSample7.w * 9.0)
                        * (pMREMSample7.xyz * pMREMSample7.xyz) * 0.125 : pMREMSample7.xyz;
                    float product376 = value25 * value25;
                    float value334 = condition1 ? product376 : value25;
                    float factor60 = saturate(value334 + pow(value334 + value296, exp2(product366 * -16.0 - 1.0))
                        - 1.0);
                    float factor63 = saturate(envBRDFLutSample5.z - (condition64.x ? sum320 : value322));
                    float value338 = min((condition64.x ? sum320 : power1) * 50.0, 1.0);
                    bool condition68 = value18 == (TransmissionType == 1 ? 1 : 2);
                    float3 product387 = value17 * (value290 * min(value291 * 1.5, 1.0));

                    if (TransmissionType == 2)
                    {
                        product387 *= value292 * (value290 - 1.0) + 1.0;
                    }

                    float dotProduct89, dotProduct90, dotProduct91;

                    if (ShGridQuality == 3)
                    {
                        dotProduct89 = dot(g_sh9[0].wyz, direction);
                        dotProduct90 = dot(g_sh9[1].wyz, direction);
                        dotProduct91 = dot(g_sh9[2].wyz, direction);
                    }

                    float sum324, sum325, sum326, sum327;
                    float4 product369;

                    if (ShGridQuality == 0 || ShGridQuality == 3)
                    {
                        product369 = direction.yzzx * direction.xyzz;
                        sum324 = direction.x * direction.x - direction.y * direction.y;

                        float3 product370 = g_sh9[6].xyz * sum324;

                        sum325 = product370.x + dot(g_sh9[3], product369);
                        sum326 = product370.y + dot(g_sh9[4], product369);
                        sum327 = product370.z + dot(g_sh9[5], product369);
                    }

                    float blended64, dotProduct92, dotProduct95, dotProduct96, dotProduct97, sum328, sum331, sum334,
                        blended65, dotProduct93, dotProduct94, sum329, sum332, sum333, sum335, sum336;
                    float3 product371;
                    float4 shGrid3DSample13;

                    if (ShGridQuality != 3)
                    {
                        float2 sum323 = ratio.xz * g_shGridSize.zw - g_shGridSize.xy;
                        float4 shGrid3DSample12 = g_shGrid3D.SampleLevel(g_SH3DSml_shared, float3(sum323, 0.8125), 0.0);
                        bool2 condition65 = sum323 < 0.0;
                        bool condition66 = condition65.y || condition65.x;
                        bool2 condition67 = 1.0 < sum323;

                        blended64 = lerp(saturate((ratio.y - shGrid3DSample12.w) * g_shGridFade), 1.0, condition66
                            || condition67.y || condition67.x ? 1.0 : 0.0);

                        if (ShGridQuality <= 1)
                        {
                            dotProduct92 = dot(g_sh9[0], float4(1.0, direction.yzx));
                            dotProduct93 = dot(g_sh9[1], float4(1.0, direction.yzx));
                            dotProduct94 = dot(g_sh9[2], float4(1.0, direction.yzx));

                            if (ShGridQuality == 0)
                            {
                                dotProduct92 += sum325;
                                dotProduct93 += sum326;
                                dotProduct94 += sum327;
                            }

                            float4 blended66 = lerp(g_shGrid3D.SampleLevel(g_SH3DSml_shared, float3(sum323, 0.0625),
                                0.0), g_sh9[0], blended64);
                            float4 blended67 = lerp(g_shGrid3D.SampleLevel(g_SH3DSml_shared, float3(sum323, 0.1875),
                                0.0), g_sh9[1], blended64);
                            float4 blended68 = lerp(g_shGrid3D.SampleLevel(g_SH3DSml_shared, float3(sum323, 0.3125),
                                0.0), g_sh9[2], blended64);
                            float dotProduct98 = dot(blended66.yzw, direction.yzx);
                            float dotProduct99 = dot(blended67.yzw, direction.yzx);
                            float dotProduct100 = dot(blended68.yzw, direction.yzx);

                            sum331 = dotProduct98 + blended66.x;
                            sum332 = dotProduct99 + blended67.x;
                            sum333 = dotProduct100 + blended68.x;
                            sum334 = blended66.x - dotProduct98;
                            sum335 = blended67.x - dotProduct99;
                            sum336 = blended68.x - dotProduct100;

                            if (ShGridQuality == 0)
                            {
                                product371 = lerp(shGrid3DSample12.xyz, g_sh9[6].xyz, blended64) * sum324;
                                sum328 = product371.x + dot(lerp(g_shGrid3D.SampleLevel(g_SH3DSml_shared,
                                    float3(sum323, 0.4375), 0.0), g_sh9[3], blended64), product369);
                                sum329 = product371.y + dot(lerp(g_shGrid3D.SampleLevel(g_SH3DSml_shared,
                                    float3(sum323, 0.5625), 0.0), g_sh9[4], blended64), product369);
                            }
                        }

                        if (ShGridQuality == 0 || ShGridQuality == 2)
                        {
                            shGrid3DSample13 = g_shGrid3D.SampleLevel(g_SH3DSml_shared,
                                float3(sum323, ShGridQuality == 0 ? 0.6875 : 0.9375), 0.0);

                            if (ShGridQuality == 2)
                            {
                                blended65 = lerp(dot(shGrid3DSample13, float4(1.0, direction.yzx)), 1.0, blended64);
                                dotProduct95 = dot(g_sh9[0].yzw, direction.yzx);
                                dotProduct96 = dot(g_sh9[1].yzw, direction.yzx);
                                dotProduct97 = dot(g_sh9[2].yzw, direction.yzx);
                            }
                            else
                            {
                                sum331 += sum328;
                            }

                            if (ShGridQuality == 2)
                            {
                                sum331 = dotProduct95 + g_sh9[0].x;
                            }
                        }
                    }
                    else
                    {
                        sum331 = sum325 + (dotProduct89 + g_sh9[0].x);
                    }

                    if (ShGridQuality == 0)
                    {
                        sum332 += sum329;
                    }
                    else if (ShGridQuality == 2)
                    {
                        sum332 = dotProduct96 + g_sh9[1].x;
                    }
                    else if (ShGridQuality == 3)
                    {
                        sum332 = sum326 + (dotProduct90 + g_sh9[1].x);
                    }

                    float value328 = max(sum331, 0.0001);
                    float value329 = max(sum332, 0.0001);
                    float product372 = value25 * value328;
                    float product373 = value25 * value329;

                    if (ShGridQuality == 2)
                    {
                        product372 *= blended65;
                        product373 *= blended65;
                    }

                    float product381 = power.x * product372;
                    float product382 = power.y * product373;
                    float product384 = factor63 * product381;
                    float product385 = factor63 * product382;
                    float sum330;

                    if (ShGridQuality == 0)
                    {
                        sum330 = product371.z + dot(lerp(shGrid3DSample13, g_sh9[5], blended64), product369);
                        sum333 += sum330;
                    }
                    else if (ShGridQuality == 2)
                    {
                        sum333 = dotProduct97 + g_sh9[2].x;
                    }
                    else if (ShGridQuality == 3)
                    {
                        sum333 = sum327 + (dotProduct91 + g_sh9[2].x);
                    }

                    float value330 = max(sum333, 0.0001);
                    float product374 = value25 * value330;

                    if (ShGridQuality == 2)
                    {
                        product374 *= blended65;
                    }

                    float product383 = power.z * product374;
                    float product386 = factor63 * product383;
                    float value343, value344, value345;

                    if ((condition64.z || condition64.y) && 0.01 < factor55)
                    {
                        float value342 = min(value296 + 0.00001, 1.0);
                        float2 sum338 = product366 * float2(1086.9647, 3045.5508)
                            + (value342 * value342 * float2(60.28956, 121.81241)
                            + (value342 * product365 * float2(-905.0006, 2597.4932)
                            + (product365 * float2(799.08826, 442.7821)
                            + (value342 * float2(-68.78018, 61.57746) + float2(13.673, 1.0)))));
                        float ratio35 = sum338.x / sum338.y;
                        float3 blended71 = lerp(power, g_pbrParams.mossAddColor * 2.0, g_pbrParams.mossAddColorTint);

                        value343 = factor55 * (product384 * g_pbrParams.mossIndirectBRDFFactor + ratio35
                            * (product372 * blended71.x) * g_pbrParams.mossIndirectMult - product381 * factor63)
                            + product384;
                        value344 = factor55 * (product385 * g_pbrParams.mossIndirectBRDFFactor + ratio35
                            * (product373 * blended71.y) * g_pbrParams.mossIndirectMult - product382 * factor63)
                            + product385;
                        value345 = factor55 * (product386 * g_pbrParams.mossIndirectBRDFFactor + ratio35
                            * (product374 * blended71.z) * g_pbrParams.mossIndirectMult - product383 * factor63)
                            + product386;
                    }
                    else
                    {
                        value343 = product384;
                        value344 = product385;
                        value345 = product386;
                    }

                    if (ShGridQuality == 0)
                    {
                        sum334 += sum328;
                    }
                    else if (ShGridQuality == 3)
                    {
                        sum334 = sum325 + (g_sh9[0].x - dotProduct89);
                    }

                    if (ShGridQuality == 0)
                    {
                        sum335 += sum329;
                    }
                    else if (ShGridQuality == 3)
                    {
                        sum335 = sum326 + (g_sh9[1].x - dotProduct90);
                    }

                    if (ShGridQuality == 0)
                    {
                        sum336 += sum330;
                    }
                    else if (ShGridQuality == 3)
                    {
                        sum336 = sum327 + (g_sh9[2].x - dotProduct91);
                    }

                    float value339;

                    if (ShGridQuality != 2)
                    {
                        value339 = max(sum334, 0.0001);
                    }
                    else
                    {
                        value339 = blended65 * max(g_sh9[0].x - dotProduct95, 0.0001);
                    }

                    float value340;

                    if (ShGridQuality != 2)
                    {
                        value340 = max(sum335, 0.0001);
                    }
                    else
                    {
                        value340 = blended65 * max(g_sh9[1].x - dotProduct96, 0.0001);
                    }

                    float value341;

                    if (ShGridQuality != 2)
                    {
                        value341 = max(sum336, 0.0001);
                    }
                    else
                    {
                        value341 = blended65 * max(g_sh9[2].x - dotProduct97, 0.0001);
                    }

                    float value335;

                    if (ShGridQuality <= 1)
                    {
                        blended65 = min(value328 / max(dotProduct92, 0.0001), 1.0);
                        value335 = min(value329 / max(dotProduct93, 0.0001), 1.0);
                    }
                    else if (ShGridQuality == 2)
                    {
                        value335 = blended65;
                    }

                    float value336;

                    if (ShGridQuality <= 1)
                    {
                        value336 = min(value330 / max(dotProduct94, 0.0001), 1.0);
                    }
                    else if (ShGridQuality == 2)
                    {
                        value336 = blended65;
                    }

                    float product377, product378, product379;

                    if (ShGridQuality != 3)
                    {
                        product377 = value333.x * blended65;
                        product378 = value333.y * value335;
                        product379 = value333.z * value336;
                    }
                    else
                    {
                        product377 = value333.x;
                        product378 = value333.y;
                        product379 = value333.z;
                    }

                    float sum337;
                    float3 sSRMapXyz1;

                    if (g_enableSSR)
                    {
                        float value337 = min(pow(1.0 - gBufferChannel0Y, 2.27) * 7.6625, 1.0);
                        float4 sSRMapSample6 = tex2Dlod(g_SSRtextureSmlSampler,
                            float4(min(product, g_DRRParams.xy - g_DRRParams.zw), 0.0, value337 * g_SSRparams.y));
                        float factor61 = saturate(sSRMapSample6.w / (sSRMapSample6.w + 0.033333335));
                        float product380 = factor61 * factor61;

                        sum337 = product380 * product380 * 1.13 - value337 * min(value323, 1.0);

                        float factor62 = saturate(sum337);
                        float3 blended69;

                        if (ShGridQuality == 3)
                        {
                            blended69 = lerp(value333, sSRMapSample6.xyz, factor62);
                        }
                        else
                        {
                            product377 += factor62 * (sSRMapSample6.x - value333.x * blended65);
                        }

                        if (ShGridQuality == 3)
                        {
                            product377 = blended69.x;
                        }

                        sSRMapXyz1 = sSRMapSample6.xyz;

                        if (ShGridQuality != 3)
                        {
                            product378 += factor62 * (sSRMapSample6.y - value333.y * value335);
                        }
                        else
                        {
                            product378 = blended69.y;
                        }

                        if (ShGridQuality != 3)
                        {
                            product379 += factor62 * (sSRMapSample6.z - value333.z * value336);
                        }
                        else
                        {
                            product379 = blended69.z;
                        }
                    }
                    else
                    {
                        sum337 = 0.0;
                        sSRMapXyz1 = 0.0;
                    }

                    float blended70 = lerp(value327, min(value327, 0.045), (1.0 - sum337) * (condition56 ? 1.0 : 0.0));

                    if (0.01 < factor57 && condition64.w)
                    {
                        float value346 = min(value296 + 0.00001, 1.0);
                        float2 sum339 = product366 * float2(1086.9647, 3045.5508)
                            + (value346 * value346 * float2(60.28956, 121.81241)
                            + (value346 * product365 * float2(-905.0006, 2597.4932)
                            + (product365 * float2(799.08826, 442.7821)
                            + (value346 * float2(-68.78018, 61.57746) + float2(13.673, 1.0)))));
                        float ratio36 = sum339.x / sum339.y;
                        float3 blended72 = lerp(power, g_pbrParams.snowScatterColor * 2.0,
                            g_pbrParams.snowScatterColorTint);
                        float sum340 = product384 * g_pbrParams.snowIndirectBRDFFactor + ratio36
                            * (product372 * blended72.x) * g_pbrParams.snowIndirectMultBase;
                        float sum341 = product385 * g_pbrParams.snowIndirectBRDFFactor + ratio36
                            * (product373 * blended72.y) * g_pbrParams.snowIndirectMultBase;
                        float sum342 = product386 * g_pbrParams.snowIndirectBRDFFactor + ratio36
                            * (product374 * blended72.z) * g_pbrParams.snowIndirectMultBase;
                        float3 product388 = (0.45 - saturate((dotProduct73 * 0.5 + 0.5) * 1.25) * 0.24999999)
                            * (blended72 * sSRMapXyz1) * g_pbrParams.snowIndirectMultShittySS;

                        value343 = lerp(value343, g_enableSSR ? product388.x + sum340 : sum340, factor57);
                        value344 = lerp(value344, g_enableSSR ? product388.y + sum341 : sum341, factor57);
                        value345 = lerp(value345, g_enableSSR ? product388.z + sum342 : sum342, factor57);
                    }

                    float product389 = blended70
                        * (value326.x * (factor60 * (product377 - product372 * power.x) + product381)) * value338;
                    float product390 = blended70
                        * (value326.y * (factor60 * (product378 - product373 * power.y) + product382)) * value338;
                    float product391 = blended70
                        * (value326.z * (factor60 * (product379 - product374 * power.z) + product383)) * value338;

                    if (SeparateSpecular)
                    {
                        float value347 = condition8 ? 0.0 : 1.0;

                        product389 *= value347;
                        product390 *= value347;
                        product391 *= value347;
                    }

                    sum343 = product389 + ((condition56 ? (condition68 ? product376 * (product387.x * value339) : 0.0)
                        : 0.0) + value343);
                    sum344 = product390 + ((condition56 ? (condition68 ? product376 * (product387.y * value340) : 0.0)
                        : 0.0) + value344);
                    sum345 = product391 + ((condition56 ? (condition68 ? product376 * (product387.z * value341) : 0.0)
                        : 0.0) + value345);
                }

                if (!EnableShadows)
                {
                    if (0.0 < value22)
                    {
                        float value356;
                        float2 product410;
                        float3 sum356, product446;

                        if (!CustomShadingModel)
                        {
                            bool condition69 = g_lightingQuality >= 2;
                            float sum346 = sum289 * sum289 + max(0.3 - abs(gBufferChannel0Y) * 1.3, 0.0);
                            float value348 = max(sum346, 0.01597927);
                            float factor66 = saturate(value348 * value348 + g_sunAngularSize * 0.33333334);
                            float product395 = factor66 * factor66;
                            float sum347 = (factor52 * product395 - factor52) * factor52 + 1.0;
                            float ratio37 = product395 / (sum347 * sum347 * 3.1415925);
                            float product396 = factor66 * 0.5;
                            float sum348 = 1.0 - factor66 * 0.5;
                            float value349 = condition69 ? 0.25 / max(value296, factor51) : 0.25
                                / ((value296 * sum348 + product396) * (factor51 * sum348 + product396) + 1.1755e-38);
                            float value350 = exp2(dotProduct74 * (dotProduct74 * -5.55473 - 6.98316));
                            float3 product397 = sum290 * lerp(power1, 1.0, value350);
                            float3 product398 = power1 * sum290;
                            float sum349 = sum346 * (dotProduct74 * dotProduct74) * 2.5 - 1.0;
                            float sum350 = sum349 * exp2(value296 * (value296 * -5.55473 - 6.98316)) + 1.0;
                            float sum351 = sum349 * exp2(factor51 * (factor51 * -5.55473 - 6.98316)) + 1.0;
                            float2 value357;

                            if (condition56)
                            {
                                float factor67 = saturate(dot(direction14, g_sunLight.m_dir));
                                float3 product399 = (value292
                                    * (value290 * (condition4 ? 1.0 : condition1 ? speedTreePropertyAtlasSample.xyz
                                    : 0.0) - 1.0) + 1.0) * value290;
                                float3 product400 = value17 * product399;
                                float product402, sum353, value351;
                                float3 product406;

                                if (TransmissionType == 2)
                                {
                                    float sum352 = (1.0 - value17) * 0.2 + 0.8;
                                    float product401 = sum352 * sum352;

                                    product402 = product401 * product401;
                                    sum353 = (factor67 * product402 - factor67) * factor67 + 1.0;

                                    float sum354 = dotProduct73 * 0.5 + 0.5;
                                    float3 sum355 = 1.0 - product399 * value17;
                                    float3 product404 = sum355 * 4.0;

                                    product406 = (factor51 * sum355 + product400)
                                        * (min(sum354 * sum354 + 0.75, 1.0) * product404 - product404 + 1.0);
                                }
                                else
                                {
                                    value351 = factor67 * factor67;
                                }

                                if (TransmissionType == 2)
                                {
                                    value351 = product402 / (sum353 * sum353 * 3.1415925);
                                }

                                float3 product403 = saturate(-dotProduct73) * (value351 * product400);
                                float value353;

                                if (TransmissionType == 1)
                                {
                                    value353 = lerp(value17, 1.0, factor51);
                                }
                                else
                                {
                                    value353 = product406.x;
                                }

                                float product408 = value291 * (value353 - factor51);
                                float value352;
                                float3 product405, product407;

                                if (TransmissionType == 1)
                                {
                                    product405 = product403 * 0.47746485;
                                    product407 = product399 * 0.3183099;
                                    value352 = product405.x;
                                }
                                else
                                {
                                    value352 = product403.x;
                                }

                                float value354;

                                if (TransmissionType == 1)
                                {
                                    value354 = product407.x;
                                }
                                else
                                {
                                    value354 = 0.3183099;
                                }

                                float2 value355;

                                if (TransmissionType == 1)
                                {
                                    value355 = product407.yz * (product408 + product405.yz);
                                }
                                else
                                {
                                    value355 = (value291 * (product406.yz - factor51) + product403.yz) * 0.3183099;
                                }

                                value356 = condition61 ? value354 * (product408 + value352) : 0.0;
                                value357 = condition61 ? value355 : 0.0;
                            }
                            else
                            {
                                value356 = 0.0;
                                value357 = 0.0;
                            }

                            float3 product409 = factor51
                                * (value306 * (value349 * ratio37)
                                * (condition69 ? product397 : (1.0 - power1 * sum290) * value350 + product398));

                            if (SeparateSpecular)
                            {
                                product409 *= value310;
                            }

                            sum356 = power * (factor51
                                * ((condition69 ? 0.3183099 : sum351 * sum350 * 0.3183099) * (1.0 - value297)))
                                + product409;
                            product410 = product336.yz * (value357 + sum356.yz) * value22;
                        }
                        else
                        {
                            float3 value384;

                            if (condition62)
                            {
                                float value358 = max(1.0 - gBufferChannel0Y * gBufferChannel0Y, 0.003921569);
                                float sum357 = 1.5707963 - value296 * 0.156583;
                                bool condition70 = dotProduct72 >= 0.0;
                                float sum358 = 1.5707963 - abs(dotProduct73) * 0.156583;
                                float sum359 = 1.0 - abs(dotProduct73);
                                float value359 = sqrt(sum359);
                                float sum360 = 1.5707963
                                    - (dotProduct73 >= 0.0 ? value359 * sum358 : 3.1415925 - sum358 * value359);
                                float3 sum361 = -dotProduct73 * direction - g_sunLight.m_dir;
                                float product411 = value358 * value358;
                                float3 product412 = product411 * float3(0.5, 1.2533141, 5.0132565);
                                float sum362 = product411 * 2.0;
                                float2 sum363 = dotProduct72 + dotProduct73 + float2(-0.035, -0.14);
                                float2 product413 = sum363 * sum363 * -0.5;
                                float ratio38 = exp2(product413.x / (product412.x * product412.x) * 1.442695)
                                    / product412.y;
                                float ratio39 = exp2(product413.y / (sum362 * sum362) * 1.442695) / product412.z;
                                float value360 = sqrt(1.0 - value296);
                                float value361 = cos(abs(1.5707963
                                    - (condition70 ? value360 * sum357 : 3.1415925 - sum357 * value360) - sum360)
                                    * 0.5);
                                float2 ratio40 = float2(1.19, 0.8) / value361;
                                float ratio41 = 1.0 / (value361 * 0.36 + ratio40.x);
                                float sum364 = 1.0 - value361 * 0.5;
                                float product414 = sum364 * sum364;
                                float sum365 = sum364 * (product414 * product414) * 0.9534794 + 0.04652057;
                                float sum366 = 1.0 - sum365;
                                float product415 = sum365 * (sum366 * sum366);
                                float3 value362 = exp2(product1 * ratio40.y);
                                float3 sum367 = direction14 - dotProduct72 * direction;
                                float product416 = rsqrt(dot(sum361, sum361) * dot(sum367, sum367) + 0.0001)
                                    * dot(sum361, sum367);
                                float3 sum368 = product416 * float3(0.5, -3.65, 17.0) + float3(0.5, -3.98, -16.78);
                                float product417 = (ratio41 * (0.6 - product416 * 0.8) + 1.0)
                                    * sqrt(saturate(sum368.x));
                                float sum369 = 1.0 - value361 * sqrt(max(1.0 - product417 * product417, 0.0));
                                float product418 = sum369 * sum369;
                                float sum370 = 1.0 - (sum369 * (product418 * product418) * 0.9534794 + 0.04652057);
                                float product419 = sum370 * sum370;
                                float product420 = ratio41 * product417;
                                float3 product421 = product1 * (sqrt(1.0 - product420 * product420) * 0.5 / value361);
                                float2 value363 = exp2(sum368.yz * 1.442695);
                                float3 sum371 = product419 * (ratio38 * value363.x) * exp2(product421) + value362
                                    * (product415 * (value363.y * ratio39));
                                float sum372 = dot(normalize(sum367), -g_sunLight.m_dir) + 1.0;

                                value22 *= saturate(value25 * 2.0 + abs(dotProduct73) - 1.0);
                                value384 = -min(-(value311
                                    * (power1 * (lerp(saturate(sum372 * 0.25), sum359, 0.33) * 0.3183099)) + sum371),
                                    0.0);
                            }
                            else
                            {
                                bool condition71 = g_lightingQuality >= 2;
                                float sum373 = 1.0 - gBufferChannel0Y * gBufferChannel0Y;
                                float sum374 = sum373 * sum373 + max(0.3 - abs(gBufferChannel0Y) * 1.3, 0.0);
                                float value364 = min(power1 * power1 * 3.2, 1.0);
                                float3 sum375 = value364 * (power / (value289 + 0.004) - 1.0) + 1.0;
                                float value365 = max(sum374, 0.01597927);
                                float factor68 = saturate(value365 * value365 + g_sunAngularSize * 0.33333334);
                                float product422 = factor68 * factor68;
                                float sum376 = (factor52 * product422 - factor52) * factor52 + 1.0;
                                float ratio42 = product422 / (sum376 * sum376 * 3.1415925);
                                float product423 = factor68 * 0.5;
                                float sum377 = 1.0 - factor68 * 0.5;
                                float value366 = condition71 ? 0.25 / max(value296, factor51) : 0.25
                                    / ((value296 * sum377 + product423) * (factor51 * sum377 + product423)
                                    + 1.1755e-38);
                                float value367 = exp2(dotProduct74 * (dotProduct74 * -5.55473 - 6.98316));
                                float3 product424 = sum375 * lerp(power1, 1.0, value367);
                                bool4 condition72 = value294 == float4(2.0, 3.0, 4.0, 5.0);
                                float value368 = max(1.0 - sum374 * sum374, 0.001);
                                float sum378 = 1.0001 - factor52 * factor52;
                                float product425 = sum378 * sum378;
                                float value369 = exp2(-(factor52 * factor52 / sum378) / value368 * 1.442695);
                                float blended75 = lerp(value366, 1.0
                                    / ((value296 + factor51 - factor51 * value296) * 4.0), value17);
                                float3 value370 = condition72.x ? lerp(lerp(power1, power, power1), 1.0, value367)
                                    : condition71 ? product424 : (1.0 - power1 * sum375) * value367 + power1 * sum375;
                                float value371 = condition72.x
                                    ? lerp(ratio42, (value369 * 4.0 / product425 + 1.0) / (value368 * 4.0 + 1.0),
                                    value17) : ratio42;
                                float sum379 = sum374 * (dotProduct74 * dotProduct74) * 2.5 - 1.0;
                                float product426 = value296 * (value296 * -5.55473 - 6.98316);
                                float product427 = factor51 * (factor51 * -5.55473 - 6.98316);
                                float value372 = condition71 ? 0.3183099 : (sum379 * exp2(product427) + 1.0)
                                    * (sum379 * exp2(product426) + 1.0) * 0.3183099;
                                float sum380 = 1.0 - (condition72.x ? power1 : value364);
                                float product428 = value372 * sum380;
                                float value378;
                                float2 value379;

                                if (condition56)
                                {
                                    float factor69 = saturate(dot(direction14, g_sunLight.m_dir));
                                    float3 product429 = (value292
                                        * (value290 * (condition4 ? 1.0 : condition1 ? speedTreePropertyAtlasSample.xyz
                                        : 0.0) - 1.0) + 1.0) * value290;
                                    float3 product430 = value17 * product429;
                                    bool condition73 = value18 == (TransmissionType == 1 ? 1 : 2);
                                    float product432, sum382, value373;
                                    float3 product435;

                                    if (TransmissionType == 2)
                                    {
                                        float sum381 = (1.0 - value17) * 0.2 + 0.8;
                                        float product431 = sum381 * sum381;

                                        product432 = product431 * product431;
                                        sum382 = (factor69 * product432 - factor69) * factor69 + 1.0;

                                        float sum383 = dotProduct73 * 0.5 + 0.5;
                                        float3 sum384 = 1.0 - product429 * value17;
                                        float3 product434 = sum384 * 4.0;

                                        product435 = (factor51 * sum384 + product430)
                                            * (min(sum383 * sum383 + 0.75, 1.0) * product434 - product434 + 1.0);
                                    }
                                    else
                                    {
                                        value373 = factor69 * factor69;
                                    }

                                    if (TransmissionType == 2)
                                    {
                                        value373 = product432 / (sum382 * sum382 * 3.1415925);
                                    }

                                    float3 product433 = saturate(-dotProduct73) * (value373 * product430);
                                    float value375;

                                    if (TransmissionType == 1)
                                    {
                                        value375 = lerp(value17, 1.0, factor51);
                                    }
                                    else
                                    {
                                        value375 = product435.x;
                                    }

                                    float product438 = value291 * (value375 - factor51);
                                    float value374;
                                    float3 product436, product437;

                                    if (TransmissionType == 1)
                                    {
                                        product436 = product433 * 0.47746485;
                                        product437 = product429 * 0.3183099;
                                        value374 = product436.x;
                                    }
                                    else
                                    {
                                        value374 = product433.x;
                                    }

                                    float value376;

                                    if (TransmissionType == 1)
                                    {
                                        value376 = product437.x;
                                    }
                                    else
                                    {
                                        value376 = 0.3183099;
                                    }

                                    float2 value377;

                                    if (TransmissionType == 1)
                                    {
                                        value377 = product437.yz * (product438 + product436.yz);
                                    }
                                    else
                                    {
                                        value377 = (value291 * (product435.yz - factor51) + product433.yz) * 0.3183099;
                                    }

                                    value378 = condition73 ? value376 * (product438 + value374) : 0.0;
                                    value379 = condition73 ? value377 : 0.0;
                                }
                                else
                                {
                                    value378 = 0.0;
                                    value379 = 0.0;
                                }

                                float3 value382;

                                if ((condition72.z || condition72.y) && 0.01 < factor55)
                                {
                                    float sum385 = factor51 + 0.00001;
                                    float value380 = min(value296 + 0.00001, 1.0);
                                    float value381 = min(factor52 + 0.00001, 1.0);
                                    float sum386 = 1.0 - value381 * value381;
                                    float product439 = pow(sum386, 0.625) * 1.625
                                        * (1.0 / ((value380 + dotProduct73 - dotProduct73 * value380) * 4.0));
                                    float product440 = value380 * g_pbrParams.mossGrassSheenFactor;
                                    float sum387 = 1.0 - saturate(dotProduct74 + 0.00001);
                                    float product441 = sum387 * sum387;
                                    float product442 = product441 * product441;

                                    value382 = factor55 * (product439 * g_pbrParams.mossDirectMult
                                        + (condition72.z ? product440 : sum387 * product442 / sum385)
                                        * g_pbrParams.mossSheenFactor - value372 * sum380) + product428;
                                }
                                else
                                {
                                    value382 = product428;
                                }

                                if (0.01 < factor57 && condition72.w)
                                {
                                    float value383 = min(value296 + 0.00001, 1.0);
                                    float dotProduct101 = dot(direction14, -g_sunLight.m_dir);
                                    float sum388 = 1.0 / (rsqrt(1.0 - dotProduct101 * dotProduct101)
                                        * (1.0 - dotProduct101) * 1.0050251 + 1.0) + 1.0;
                                    float sum389 = -dotProduct101 * -0.634 + 1.0;
                                    float ratio43 = 0.59804404 / max(sum389 * sum389, 1e-37);
                                    float product443 = (value383 * 2.0 + 1.0) * (dotProduct73 * 2.0 + 1.0);
                                    float product444 = (ratio43 * sum388 + product443
                                        / ((value383 * 0.14142129 + 1.0) * (dotProduct73 * 0.14142129 + 1.0)) - 1.0)
                                        * 0.995;
                                    float sum390 = dotProduct73 + value383;

                                    value382 = lerp(value382, product444 / (sum390 + 0.00001)
                                        * g_pbrParams.snowDirectMult * 0.079577476, factor57
                                        * (1.0 - (dotProduct101 * 0.5 + 0.5)));
                                }

                                float3 product445 = factor51
                                    * ((condition72.x ? blended75 : value366) * value371 * min(power1 * 50.0, 1.0)
                                    * value370);

                                if (SeparateSpecular)
                                {
                                    product445 *= condition8 ? 0.0 : 1.0;
                                }

                                float3 sum391 = power * max(factor51 * value382, 0.0) + product445;

                                value384 = float3(value378 + sum391.x, value379 + sum391.yz);
                            }

                            product446 = product336 * value384 * value22;
                            sum343 += product446.x;
                        }

                        if (!CustomShadingModel)
                        {
                            sum343 += product336.x * (value356 + sum356.x) * value22;
                        }
                        else
                        {
                            sum344 += product446.y;
                        }

                        if (!CustomShadingModel)
                        {
                            sum344 += product410.x;
                        }
                        else
                        {
                            sum345 += product446.z;
                        }

                        if (!CustomShadingModel)
                        {
                            sum345 += product410.y;
                        }
                    }
                }
                else if (0.0 < value262)
                {
                    float value393;
                    float2 product462;
                    float3 sum402, product498;

                    if (!CustomShadingModel)
                    {
                        bool condition74 = g_lightingQuality >= 2;
                        float sum392 = sum289 * sum289 + max(0.3 - abs(gBufferChannel0Y) * 1.3, 0.0);
                        float value385 = max(sum392, 0.01597927);
                        float factor70 = saturate(value385 * value385 + g_sunAngularSize * 0.33333334);
                        float product447 = factor70 * factor70;
                        float sum393 = (factor52 * product447 - factor52) * factor52 + 1.0;
                        float ratio44 = product447 / (sum393 * sum393 * 3.1415925);
                        float product448 = factor70 * 0.5;
                        float sum394 = 1.0 - factor70 * 0.5;
                        float value386 = condition74 ? 0.25 / max(value296, factor51) : 0.25
                            / ((value296 * sum394 + product448) * (factor51 * sum394 + product448) + 1.1755e-38);
                        float value387 = exp2(dotProduct74 * (dotProduct74 * -5.55473 - 6.98316));
                        float3 product449 = sum290 * lerp(power1, 1.0, value387);
                        float3 product450 = power1 * sum290;
                        float sum395 = sum392 * (dotProduct74 * dotProduct74) * 2.5 - 1.0;
                        float sum396 = sum395 * exp2(value296 * (value296 * -5.55473 - 6.98316)) + 1.0;
                        float sum397 = sum395 * exp2(factor51 * (factor51 * -5.55473 - 6.98316)) + 1.0;
                        float2 value394;

                        if (condition56)
                        {
                            float factor71 = saturate(dot(direction14, g_sunLight.m_dir));
                            float3 product451 = (value292
                                * (value290 * (condition4 ? 1.0 : condition1 ? speedTreePropertyAtlasSample3.xyz : 0.0)
                                - 1.0) + 1.0) * value290;
                            float3 product452 = value17 * product451;
                            float product454, sum399, value388;
                            float3 product458;

                            if (TransmissionType == 2)
                            {
                                float sum398 = (1.0 - value17) * 0.2 + 0.8;
                                float product453 = sum398 * sum398;

                                product454 = product453 * product453;
                                sum399 = (factor71 * product454 - factor71) * factor71 + 1.0;

                                float sum400 = dotProduct73 * 0.5 + 0.5;
                                float3 sum401 = 1.0 - product451 * value17;
                                float3 product456 = sum401 * 4.0;

                                product458 = (factor51 * sum401 + product452)
                                    * (min(sum400 * sum400 + 0.75, 1.0) * product456 - product456 + 1.0);
                            }
                            else
                            {
                                value388 = factor71 * factor71;
                            }

                            if (TransmissionType == 2)
                            {
                                value388 = product454 / (sum399 * sum399 * 3.1415925);
                            }

                            float3 product455 = saturate(-dotProduct73) * (value388 * product452);
                            float value390;

                            if (TransmissionType == 1)
                            {
                                value390 = lerp(value17, 1.0, factor51);
                            }
                            else
                            {
                                value390 = product458.x;
                            }

                            float product460 = value291 * (value390 - factor51);
                            float value389;
                            float3 product457, product459;

                            if (TransmissionType == 1)
                            {
                                product457 = product455 * 0.47746485;
                                product459 = product451 * 0.3183099;
                                value389 = product457.x;
                            }
                            else
                            {
                                value389 = product455.x;
                            }

                            float value391;

                            if (TransmissionType == 1)
                            {
                                value391 = product459.x;
                            }
                            else
                            {
                                value391 = 0.3183099;
                            }

                            float2 value392;

                            if (TransmissionType == 1)
                            {
                                value392 = product459.yz * (product460 + product457.yz);
                            }
                            else
                            {
                                value392 = (value291 * (product458.yz - factor51) + product455.yz) * 0.3183099;
                            }

                            value393 = condition61 ? value391 * (product460 + value389) : 0.0;
                            value394 = condition61 ? value392 : 0.0;
                        }
                        else
                        {
                            value393 = 0.0;
                            value394 = 0.0;
                        }

                        float3 product461 = factor51
                            * (value306 * (ratio44 * value386)
                            * (condition74 ? product449 : (1.0 - power1 * sum290) * value387 + product450));

                        if (SeparateSpecular)
                        {
                            product461 *= value310;
                        }

                        sum402 = power * (factor51
                            * ((condition74 ? 0.3183099 : sum397 * sum396 * 0.3183099) * (1.0 - value297)))
                            + product461;
                        product462 = product336.yz * (value394 + sum402.yz) * value262;
                    }
                    else
                    {
                        float3 value421;

                        if (condition62)
                        {
                            float value395 = max(1.0 - gBufferChannel0Y * gBufferChannel0Y, 0.003921569);
                            float sum403 = 1.5707963 - value296 * 0.156583;
                            bool condition75 = dotProduct72 >= 0.0;
                            float sum404 = 1.5707963 - abs(dotProduct73) * 0.156583;
                            float sum405 = 1.0 - abs(dotProduct73);
                            float value396 = sqrt(sum405);
                            float sum406 = 1.5707963
                                - (dotProduct73 >= 0.0 ? sum404 * value396 : 3.1415925 - sum404 * value396);
                            float3 sum407 = -dotProduct73 * direction - g_sunLight.m_dir;
                            float product463 = value395 * value395;
                            float3 product464 = product463 * float3(0.5, 1.2533141, 5.0132565);
                            float sum408 = product463 * 2.0;
                            float2 sum409 = dotProduct72 + dotProduct73 + float2(-0.035, -0.14);
                            float2 product465 = sum409 * sum409 * -0.5;
                            float ratio45 = exp2(product465.x / (product464.x * product464.x) * 1.442695)
                                / product464.y;
                            float ratio46 = exp2(product465.y / (sum408 * sum408) * 1.442695) / product464.z;
                            float value397 = sqrt(1.0 - value296);
                            float value398 = cos(abs(1.5707963
                                - (condition75 ? sum403 * value397 : 3.1415925 - sum403 * value397) - sum406) * 0.5);
                            float2 ratio47 = float2(1.19, 0.8) / value398;
                            float ratio48 = 1.0 / (value398 * 0.36 + ratio47.x);
                            float sum410 = 1.0 - value398 * 0.5;
                            float product466 = sum410 * sum410;
                            float sum411 = sum410 * (product466 * product466) * 0.9534794 + 0.04652057;
                            float sum412 = 1.0 - sum411;
                            float product467 = sum411 * (sum412 * sum412);
                            float3 value399 = exp2(product1 * ratio47.y);
                            float3 sum413 = direction14 - dotProduct72 * direction;
                            float product468 = dot(sum407, sum413)
                                * rsqrt(dot(sum407, sum407) * dot(sum413, sum413) + 0.0001);
                            float3 sum414 = product468 * float3(0.5, -3.65, 17.0) + float3(0.5, -3.98, -16.78);
                            float product469 = (ratio48 * (0.6 - product468 * 0.8) + 1.0) * sqrt(saturate(sum414.x));
                            float sum415 = 1.0 - value398 * sqrt(max(1.0 - product469 * product469, 0.0));
                            float product470 = sum415 * sum415;
                            float sum416 = 1.0 - (sum415 * (product470 * product470) * 0.9534794 + 0.04652057);
                            float product471 = sum416 * sum416;
                            float product472 = ratio48 * product469;
                            float3 product473 = product1 * (sqrt(1.0 - product472 * product472) * 0.5 / value398);
                            float2 value400 = exp2(sum414.yz * 1.442695);
                            float3 sum417 = product471 * (ratio45 * value400.x) * exp2(product473) + value399
                                * (product467 * (value400.y * ratio46));
                            float sum418 = dot(normalize(sum413), -g_sunLight.m_dir) + 1.0;

                            value262 *= saturate(value25 * 2.0 + abs(dotProduct73) - 1.0);
                            value421 = -min(-(value311
                                * (power1 * (lerp(saturate(sum418 * 0.25), sum405, 0.33) * 0.3183099)) + sum417), 0.0);
                        }
                        else
                        {
                            bool condition76 = g_lightingQuality >= 2;
                            float sum419 = 1.0 - gBufferChannel0Y * gBufferChannel0Y;
                            float sum420 = sum419 * sum419 + max(0.3 - abs(gBufferChannel0Y) * 1.3, 0.0);
                            float value401 = min(power1 * power1 * 3.2, 1.0);
                            float3 sum421 = value401 * (power / (value289 + 0.004) - 1.0) + 1.0;
                            float value402 = max(sum420, 0.01597927);
                            float factor72 = saturate(value402 * value402 + g_sunAngularSize * 0.33333334);
                            float product474 = factor72 * factor72;
                            float sum422 = (factor52 * product474 - factor52) * factor52 + 1.0;
                            float ratio49 = product474 / (sum422 * sum422 * 3.1415925);
                            float product475 = factor72 * 0.5;
                            float sum423 = 1.0 - factor72 * 0.5;
                            float value403 = condition76 ? 0.25 / max(value296, factor51) : 0.25
                                / ((value296 * sum423 + product475) * (factor51 * sum423 + product475) + 1.1755e-38);
                            float value404 = exp2(dotProduct74 * (dotProduct74 * -5.55473 - 6.98316));
                            float3 product476 = sum421 * lerp(power1, 1.0, value404);
                            bool4 condition77 = value294 == float4(2.0, 3.0, 4.0, 5.0);
                            float value405 = max(1.0 - sum420 * sum420, 0.001);
                            float sum424 = 1.0001 - factor52 * factor52;
                            float product477 = sum424 * sum424;
                            float value406 = exp2(-(factor52 * factor52 / sum424) / value405 * 1.442695);
                            float blended76 = lerp(value403, 1.0 / ((value296 + factor51 - factor51 * value296) * 4.0),
                                value17);
                            float3 value407 = condition77.x ? lerp(lerp(power1, power, power1), 1.0, value404)
                                : condition76 ? product476 : (1.0 - power1 * sum421) * value404 + power1 * sum421;
                            float value408 = condition77.x
                                ? lerp(ratio49, (value406 * 4.0 / product477 + 1.0) / (value405 * 4.0 + 1.0), value17)
                                : ratio49;
                            float sum425 = sum420 * (dotProduct74 * dotProduct74) * 2.5 - 1.0;
                            float product478 = value296 * (value296 * -5.55473 - 6.98316);
                            float product479 = factor51 * (factor51 * -5.55473 - 6.98316);
                            float value409 = condition76 ? 0.3183099 : (sum425 * exp2(product479) + 1.0)
                                * (sum425 * exp2(product478) + 1.0) * 0.3183099;
                            float sum426 = 1.0 - (condition77.x ? power1 : value401);
                            float product480 = value409 * sum426;
                            float value415;
                            float2 value416;

                            if (condition56)
                            {
                                float factor73 = saturate(dot(direction14, g_sunLight.m_dir));
                                float3 product481 = (value292
                                    * (value290 * (condition4 ? 1.0 : condition1 ? speedTreePropertyAtlasSample3.xyz
                                    : 0.0) - 1.0) + 1.0) * value290;
                                float3 product482 = value17 * product481;
                                bool condition78 = value18 == (TransmissionType == 1 ? 1 : 2);
                                float product484, sum428, value410;
                                float3 product487;

                                if (TransmissionType == 2)
                                {
                                    float sum427 = (1.0 - value17) * 0.2 + 0.8;
                                    float product483 = sum427 * sum427;

                                    product484 = product483 * product483;
                                    sum428 = (factor73 * product484 - factor73) * factor73 + 1.0;

                                    float sum429 = dotProduct73 * 0.5 + 0.5;
                                    float3 sum430 = 1.0 - product481 * value17;
                                    float3 product486 = sum430 * 4.0;

                                    product487 = (factor51 * sum430 + product482)
                                        * (min(sum429 * sum429 + 0.75, 1.0) * product486 - product486 + 1.0);
                                }
                                else
                                {
                                    value410 = factor73 * factor73;
                                }

                                if (TransmissionType == 2)
                                {
                                    value410 = product484 / (sum428 * sum428 * 3.1415925);
                                }

                                float3 product485 = saturate(-dotProduct73) * (value410 * product482);
                                float value412;

                                if (TransmissionType == 1)
                                {
                                    value412 = lerp(value17, 1.0, factor51);
                                }
                                else
                                {
                                    value412 = product487.x;
                                }

                                float product490 = value291 * (value412 - factor51);
                                float value411;
                                float3 product488, product489;

                                if (TransmissionType == 1)
                                {
                                    product488 = product485 * 0.47746485;
                                    product489 = product481 * 0.3183099;
                                    value411 = product488.x;
                                }
                                else
                                {
                                    value411 = product485.x;
                                }

                                float value413;

                                if (TransmissionType == 1)
                                {
                                    value413 = product489.x;
                                }
                                else
                                {
                                    value413 = 0.3183099;
                                }

                                float2 value414;

                                if (TransmissionType == 1)
                                {
                                    value414 = product489.yz * (product490 + product488.yz);
                                }
                                else
                                {
                                    value414 = (value291 * (product487.yz - factor51) + product485.yz) * 0.3183099;
                                }

                                value415 = condition78 ? value413 * (product490 + value411) : 0.0;
                                value416 = condition78 ? value414 : 0.0;
                            }
                            else
                            {
                                value415 = 0.0;
                                value416 = 0.0;
                            }

                            float3 value419;

                            if ((condition77.z || condition77.y) && 0.01 < factor55)
                            {
                                float sum431 = factor51 + 0.00001;
                                float value417 = min(value296 + 0.00001, 1.0);
                                float value418 = min(factor52 + 0.00001, 1.0);
                                float sum432 = 1.0 - value418 * value418;
                                float product491 = pow(sum432, 0.625) * 1.625
                                    * (1.0 / ((value417 + dotProduct73 - dotProduct73 * value417) * 4.0));
                                float product492 = value417 * g_pbrParams.mossGrassSheenFactor;
                                float sum433 = 1.0 - saturate(dotProduct74 + 0.00001);
                                float product493 = sum433 * sum433;
                                float product494 = product493 * product493;

                                value419 = factor55 * (product491 * g_pbrParams.mossDirectMult
                                    + (condition77.z ? product492 : sum433 * product494 / sum431)
                                    * g_pbrParams.mossSheenFactor - value409 * sum426) + product480;
                            }
                            else
                            {
                                value419 = product480;
                            }

                            if (0.01 < factor57 && condition77.w)
                            {
                                float value420 = min(value296 + 0.00001, 1.0);
                                float dotProduct102 = dot(direction14, -g_sunLight.m_dir);
                                float sum434 = 1.0 / (rsqrt(1.0 - dotProduct102 * dotProduct102)
                                    * (1.0 - dotProduct102) * 1.0050251 + 1.0) + 1.0;
                                float sum435 = -dotProduct102 * -0.634 + 1.0;
                                float ratio50 = 0.59804404 / max(sum435 * sum435, 1e-37);
                                float product495 = (value420 * 2.0 + 1.0) * (dotProduct73 * 2.0 + 1.0);
                                float product496 = (ratio50 * sum434 + product495
                                    / ((value420 * 0.14142129 + 1.0) * (dotProduct73 * 0.14142129 + 1.0)) - 1.0)
                                    * 0.995;
                                float sum436 = dotProduct73 + value420;

                                value419 = lerp(value419, product496 / (sum436 + 0.00001) * g_pbrParams.snowDirectMult
                                    * 0.079577476, factor57 * (1.0 - (dotProduct102 * 0.5 + 0.5)));
                            }

                            float3 product497 = factor51
                                * ((condition77.x ? blended76 : value403) * value408 * min(power1 * 50.0, 1.0)
                                * value407);

                            if (SeparateSpecular)
                            {
                                product497 *= condition8 ? 0.0 : 1.0;
                            }

                            float3 sum437 = power * max(factor51 * value419, 0.0) + product497;

                            value421 = float3(value415 + sum437.x, value416 + sum437.yz);
                        }

                        product498 = product336 * value421 * value262;
                        sum343 += product498.x;
                    }

                    if (!CustomShadingModel)
                    {
                        sum343 += product336.x * (value393 + sum402.x) * value262;
                    }
                    else
                    {
                        sum344 += product498.y;
                    }

                    if (!CustomShadingModel)
                    {
                        sum344 += product462.x;
                    }
                    else
                    {
                        sum345 += product498.z;
                    }

                    if (!CustomShadingModel)
                    {
                        sum345 += product462.y;
                    }
                }
            }
            else
            {
                float3 direction17 = normalize(g_cameraPos.xyz - ratio);
                float sum438 = 1.0 - gBufferChannel0Y * gBufferChannel0Y;
                float product499 = sum438 * sum438;
                float value423 = min(power1 * power1 * 3.2, 1.0);
                float3 sum439 = value423 * (power / (value289 + 0.004) - 1.0) + 1.0;
                float dotProduct105 = dot(float4(ShGridQuality != 3 ? g_sh9[0].x : g_sh9[0].w, g_sh9[0].yz,
                    ShGridQuality != 3 ? g_sh9[0].w : g_sh9[0].x), float4(value10, direction.yz, value11));
                float dotProduct106 = dot(float4(ShGridQuality != 3 ? g_sh9[1].x : g_sh9[1].w, g_sh9[1].yz,
                    ShGridQuality != 3 ? g_sh9[1].w : g_sh9[1].x), float4(value10, direction.yz, value11));
                float dotProduct107 = dot(float4(ShGridQuality != 3 ? g_sh9[2].x : g_sh9[2].w, g_sh9[2].yz,
                    ShGridQuality != 3 ? g_sh9[2].w : g_sh9[2].x), float4(value10, direction.yz, value11));
                float value434 = max(product499 * g_PMREMSettings.x + g_PMREMSettings.y, 0.0);
                bool condition82 = 0.0 >= g_PMREMSettings.z;
                float product504 = product499 * product499;
                float value437 = min(power1 * 50.0, 1.0);
                float sum446 = 1.0 - gBufferChannel0Y;
                float3 product508 = gBufferChannel0Sample.z
                    * pow(tex2Dlod(iceLUTMapSampler, float4(float2(sum5, 0.0), 0.0, 0.0)).xyz, g_gammaCorrection.x);
                float value443 = max(gBufferChannel0Y * (0.424 - product508.x * 0.281), 0.01597927);
                float product510 = value443 * value443;
                float product511 = product510 * product510;
                float3 product513 = product508 * g_sunLight.m_color.xyz;
                float dotProduct103, dotProduct104, dotProduct112;

                if (ShGridQuality == 3)
                {
                    dotProduct103 = dot(-direction17, direction);
                    dotProduct104 = dot(direction17, direction);
                    dotProduct112 = dot(g_sunLight.m_dir, direction);
                }

                float sum441;
                float4 product500;

                if (ShGridQuality == 0 || ShGridQuality == 3)
                {
                    product500 = direction.yzzx * direction.xyzz;
                    sum441 = direction.x * direction.x - direction.y * direction.y;

                    float3 product501 = g_sh9[6].xyz * sum441;

                    dotProduct105 += product501.x + dot(g_sh9[3], product500);
                    dotProduct106 += product501.y + dot(g_sh9[4], product500);
                    dotProduct107 += product501.z + dot(g_sh9[5], product500);
                }

                float value424 = max(dotProduct105, 0.0001);
                float value425 = max(dotProduct106, 0.0001);
                float value426 = max(dotProduct107, 0.0001);
                float blended77, product502, blended78;
                float2 sum440;
                float4 shGrid3DSample14, shGrid3DSample15;

                if (ShGridQuality != 3)
                {
                    dotProduct103 = dot(-direction17.yzx, direction.yzx);
                    dotProduct104 = dot(direction17.yzx, direction.yzx);
                    sum440 = ratio.xz * g_shGridSize.zw - g_shGridSize.xy;
                    shGrid3DSample14 = g_shGrid3D.SampleLevel(g_SH3DSml_shared, float3(sum440, 0.8125), 0.0);

                    bool2 condition79 = sum440 < 0.0;
                    bool condition80 = condition79.y || condition79.x;
                    bool2 condition81 = 1.0 < sum440;

                    blended77 = lerp(saturate((ratio.y - shGrid3DSample14.w) * g_shGridFade), 1.0, condition80
                        || condition81.y || condition81.x ? 1.0 : 0.0);
                    dotProduct112 = dot(g_sunLight.m_dir.yzx, direction.yzx);

                    if (ShGridQuality == 0 || ShGridQuality == 2)
                    {
                        shGrid3DSample15 = g_shGrid3D.SampleLevel(g_SH3DSml_shared,
                            float3(sum440, ShGridQuality == 0 ? 0.6875 : 0.9375), 0.0);

                        if (ShGridQuality == 2)
                        {
                            blended78 = lerp(dot(shGrid3DSample15, float4(1.0, direction.yzx)), 1.0, blended77);
                            product502 = blended78 * value25;
                        }
                    }
                }

                float value422 = dotProduct103 * 2.0;
                float value433 = abs(dotProduct104) * 2.0;
                float sum442 = min(value433, 1.0) * 0.5 + 0.5;
                float value438 = -dotProduct103 * dotProduct103;
                float sum443 = 1.0 - (value438 + 1.0) * 0.56532305;
                float3 value439 = sum443 >= 0.0 ? direction17 * -0.7518797 - direction
                    * (dotProduct103 * 0.7518797 + sqrt(sum443)) : 0.0;
                float value440;

                if (ShGridQuality != 3)
                {
                    value440 = dot(value439.yzx, -direction.yzx);
                }
                else
                {
                    value440 = dot(value439, -direction);
                }

                float3 sum444 = ratio - direction - (value439 * 2.0 * value440 + ratio);
                float3 direction18 = normalize(gBufferChannel2Sample.w * 0.8
                    * (direction - sum444 * rsqrt(dot(sum444, sum444))) + normalize(sum444));
                float dotProduct111 = dot(value439, direction18);
                float sum445 = 1.0 - (1.0 - dotProduct111 * dotProduct111) * 1.7689002;
                float3 value441 = sum445 >= 0.0 ? value439 * 1.33 - direction18 * (dotProduct111 * 1.33 + sqrt(sum445))
                    : 0.0;
                float4 pMREMSample8 = g_PMREM.SampleLevel(g_PMREMSml_shared, value441, sum442
                    * max(sum446 * sum446 * g_PMREMSettings.x + g_PMREMSettings.y, 0.0));
                float3 product509 = product508
                    * (condition82 ? exp2(pMREMSample8.w * 9.0) * (pMREMSample8.xyz * pMREMSample8.xyz) * 0.125
                    : pMREMSample8.xyz);
                float value442 = -dotProduct112 * dotProduct112;
                float sum447 = 1.0 - (value442 + 1.0) * 0.56532305;
                float sum448 = dotProduct112 * 0.7518797 + sqrt(sum447);
                float dotProduct113 = dot(-direction,
                    normalize(value441 + (sum447 >= 0.0 ? g_sunLight.m_dir * 0.7518797 - direction * sum448 : 0.0)));
                float sum449 = (dotProduct113 * product511 - dotProduct113) * dotProduct113 + 1.0;
                float product512 = sum449 * sum449;
                float3 value444 = max(dotProduct112 * (product511 / (product512 * 3.1415925)) * g_HDRParams.y
                    * 0.063661985 * product513, 0.0);
                float4 pMREMSample9 = g_PMREM.SampleLevel(g_PMREMSml_shared,
                    lerp(direction, direction * -value422 - direction17, saturate(gBufferChannel0Y * 1.35)), sum442
                    * value434);
                float3 value445 = condition82 ? exp2(pMREMSample9.w * 9.0) * (pMREMSample9.xyz * pMREMSample9.xyz)
                    * 0.125 : pMREMSample9.xyz;
                float4 envBRDFLutSample7 = tex2Dlod(g_EnvBRDFLutSampler,
                    float4(float2(sum438, abs(dotProduct104)), 0.0, 0.0));
                float blended83 = lerp(envBRDFLutSample7.y, envBRDFLutSample7.x, power1);
                float factor76 = saturate(envBRDFLutSample7.z - value423);
                float factor77 = saturate(value25
                    + (pow(value25 + abs(dotProduct104), exp2(product504 * -16.0 - 1.0)) - 1.0));
                float value427, value428, value429;

                if (ShGridQuality <= 1)
                {
                    float dotProduct108 = dot(lerp(g_shGrid3D.SampleLevel(g_SH3DSml_shared, float3(sum440, 0.0625),
                        0.0), g_sh9[0], blended77), float4(1.0, direction.yzx));
                    float dotProduct109 = dot(lerp(g_shGrid3D.SampleLevel(g_SH3DSml_shared, float3(sum440, 0.1875),
                        0.0), g_sh9[1], blended77), float4(1.0, direction.yzx));
                    float dotProduct110 = dot(lerp(g_shGrid3D.SampleLevel(g_SH3DSml_shared, float3(sum440, 0.3125),
                        0.0), g_sh9[2], blended77), float4(1.0, direction.yzx));

                    if (ShGridQuality == 0)
                    {
                        float3 product503 = lerp(shGrid3DSample14.xyz, g_sh9[6].xyz, blended77) * sum441;

                        dotProduct108 += product503.x
                            + dot(lerp(g_shGrid3D.SampleLevel(g_SH3DSml_shared, float3(sum440, 0.4375), 0.0), g_sh9[3],
                            blended77), product500);
                        dotProduct109 += product503.y
                            + dot(lerp(g_shGrid3D.SampleLevel(g_SH3DSml_shared, float3(sum440, 0.5625), 0.0), g_sh9[4],
                            blended77), product500);
                        dotProduct110 += product503.z + dot(lerp(shGrid3DSample15, g_sh9[5], blended77), product500);
                    }

                    value427 = max(dotProduct108, 0.0001);
                    value428 = max(dotProduct109, 0.0001);
                    value429 = max(dotProduct110, 0.0001);
                }
                else if (ShGridQuality == 3)
                {
                    value427 = value424;
                    value428 = value425;
                    value429 = value426;
                }

                float value430;

                if (ShGridQuality != 2)
                {
                    value430 = value25 * value427;
                }
                else
                {
                    value430 = product502 * value424;
                }

                float value431;

                if (ShGridQuality != 2)
                {
                    value431 = value25 * value428;
                }
                else
                {
                    value431 = product502 * value425;
                }

                float value432;

                if (ShGridQuality != 2)
                {
                    value432 = value25 * value429;
                }
                else
                {
                    value432 = product502 * value426;
                }

                float product505 = power.x * value430;
                float product506 = power.y * value431;
                float product507 = power.z * value432;
                float blended79 = lerp(product509.x, value430 * power.x, gBufferChannel2Sample.w);
                float blended80 = lerp(product509.y, value431 * power.y, gBufferChannel2Sample.w);
                float blended81 = lerp(product509.z, value432 * power.z, gBufferChannel2Sample.w);
                float value435;

                if (ShGridQuality <= 1)
                {
                    blended78 = min(value427 / value424, 1.0);
                    value435 = min(value428 / value425, 1.0);
                }
                else if (ShGridQuality == 2)
                {
                    value435 = blended78;
                }

                float value436;

                if (ShGridQuality <= 1)
                {
                    value436 = min(value429 / value426, 1.0);
                }
                else if (ShGridQuality == 2)
                {
                    value436 = blended78;
                }

                float product514, product515, product516;

                if (ShGridQuality != 3)
                {
                    product514 = blended78 * value445.x;
                    product515 = value435 * value445.y;
                    product516 = value436 * value445.z;
                }
                else
                {
                    product514 = value445.x;
                    product515 = value445.y;
                    product516 = value445.z;
                }

                if (g_enableSSR)
                {
                    float value446 = min(pow(1.0 - gBufferChannel0Y, 2.27) * 7.6625, 1.0);
                    float4 sSRMapSample7 = tex2Dlod(g_SSRtextureSmlSampler,
                        float4(min(product, g_DRRParams.xy - g_DRRParams.zw), 0.0, value446 * g_SSRparams.y));
                    float factor74 = saturate(sSRMapSample7.w / (sSRMapSample7.w + 0.033333335));
                    float product517 = factor74 * factor74;
                    float value447 = abs(dotProduct104) * abs(dotProduct104);
                    float factor75 = saturate(product517 * product517 * 1.13 - value446 * min(value447, 1.0));
                    float3 blended82;

                    if (ShGridQuality == 3)
                    {
                        blended82 = lerp(value445, sSRMapSample7.xyz, factor75);
                    }
                    else
                    {
                        product514 += factor75 * (sSRMapSample7.x - value445.x * blended78);
                    }

                    if (ShGridQuality == 3)
                    {
                        product514 = blended82.x;
                    }
                    else
                    {
                        product515 += factor75 * (sSRMapSample7.y - value445.y * value435);
                    }

                    if (ShGridQuality == 3)
                    {
                        product515 = blended82.y;
                    }
                    else
                    {
                        product516 += factor75 * (sSRMapSample7.z - value445.z * value436);
                    }

                    if (ShGridQuality == 3)
                    {
                        product516 = blended82.z;
                    }
                }

                sum343 = blended79 * factor76 + blended83
                    * (sum439.x * (factor77 * (product514 - value430 * power.x) + product505)) * value437 + value444.x;
                sum344 = blended80 * factor76 + blended83
                    * (sum439.y * (factor77 * (product515 - value431 * power.y) + product506)) * value437 + value444.y;
                sum345 = blended81 * factor76 + blended83
                    * (sum439.z * (factor77 * (product516 - value432 * power.z) + product507)) * value437 + value444.z;
            }

            float4 factor78 = saturate((ratio.xzxz - g_fogParams.m_innerBB) * g_fogParams.m_outerBB);
            float2 value448 = max(factor78.yw, factor78.xz);
            float value449 = 0.0 != g_fogParams.m_colorEdgeFog.w
                ? saturate((g_fogParams.m_scatterStartEnabled.z - ratio.y * 0.001)
                * g_fogParams.m_scatterStartEnabled.w) * max(value448.y, value448.x) : 0.0;
            float3 sum450 = ratio - g_fogParams.m_centerPosition.xyz;
            float dotProduct114 = dot(sum450, sum450);
            float product518 = (0.001 < abs(sum450.y) ? sum450.y : 0.001)
                * g_fogParams.m_densityHeightFalloffDistance.y;
            float ratio51 = (1.0 - exp2(-product518)) * g_fogParamsView.x / product518;
            float product519 = dotProduct114 * rsqrt(dotProduct114);
            float3 product520 = pow(saturate(dot(normalize(sum450), -g_sunLight.m_dir)),
                max(g_fogParams.m_scatterColorSunExp.w, 0.0001)) * g_fogParams.m_scatterColorSunExp.xyz;
            float product521 = max(product519 - g_fogParams.m_scatterStartEnabled.x, 0.0) * ratio51;
            float blended84 = lerp(1.0
                - min(exp2(-(ratio51 * max(product519 - g_fogParams.m_densityHeightFalloffDistance.z, 0.0))), 1.0),
                1.0, value449);
            float3 product522 = (g_fogParams.m_colorEdgeFog.xyz * blended84
                + lerp(1.0 - min(exp2(-product521), 1.0), 1.0, value449) * product520)
                * g_fogParams.m_scatterStartEnabled.y;
            float sum451 = 1.0 - blended84 * g_fogParams.m_scatterStartEnabled.y;

            value450 = sum343 * sum451 + product522.x;
            value451 = sum344 * sum451 + product522.y;
            value452 = sum345 * sum451 + product522.z;
        }

        output.sv_target0.xyz = float3(value450, value451, value452);
    }
    else
    {
        output.sv_target0.xyz = float3(value259, value260, value261);
    }

    return output;
}

PS_OUTPUT fxo_entry3(VS_OUTPUT input, uniform bool CustomShadingModel, uniform bool EnableLocalShadows,
    uniform bool EnableShadows, uniform int ShGridQuality, uniform int TransmissionType)
{
    PS_OUTPUT output;
    float2 product = saturate(input.texcoord1) * g_DRRParams.xy;
    float4 gBufferChannel0Sample = g_GBufferChannel0.SampleLevel(SS_FILTER_POINT_ADDRESS_CLAMP_shared, product, 0.0);
    float4 gBufferChannel1Sample = g_GBufferChannel1.SampleLevel(SS_FILTER_POINT_ADDRESS_CLAMP_shared, product, 0.0);
    float4 gBufferChannel2Sample = g_GBufferChannel2.SampleLevel(SS_FILTER_POINT_ADDRESS_CLAMP_shared, product, 0.0);
    float3 power = pow(gBufferChannel2Sample.xyz, g_gammaCorrection.x);
    float3 sum = gBufferChannel1Sample.xyz * 2.0 - 1.0;
    float value = rsqrt(dot(sum.yzx, sum.yzx));
    float3 direction = normalize(sum.yzx);
    float value1 = ceil(gBufferChannel0Sample.w * 255.0);
    float value2 = value1 >= 128.0 ? value1 - 128.0 : value1;
    float value3 = value2 >= 64.0 ? value2 - 64.0 : value2;
    float value4 = value3 >= 32.0 ? value3 - 32.0 : value3;
    float value5 = float(int(value4) / 8);
    float sum1 = value4 - value5 * 8.0;
    float4 transformed = mul(float4(float3(input.texcoord1 - g_TAAParams.xy, 1.0
        / g_hierarchicalZMap.SampleLevel(SS_FILTER_POINT_ADDRESS_CLAMP_shared, product, 0.0).x), 1.0),
        g_worldReconstructionMat);
    float3 ratio = transformed.xyz / transformed.w;
    bool condition3 = sum1 == 6.0;
    bool condition8 = gBufferChannel2Sample.w == (EnableLocalShadows ? 0.007843138 : 0.003921569) && condition3;

    output.sv_target0.w = 0.0;

    float sum155, sum154, sum156;
    float3 product1;

    if (CustomShadingModel || EnableLocalShadows)
    {
        product1 = log2(gBufferChannel2Sample.xyz) * g_gammaCorrection.x;

        if (EnableLocalShadows)
        {
            if (condition8)
            {
                float power2 = pow(gBufferChannel0Sample.x, g_gammaCorrection.x);
                float sum6 = 1.0 - gBufferChannel1Sample.w;
                float3 product3 = g_HDRParams.y * g_sunLight.m_color.xyz;
                float3 direction1 = normalize(g_cameraPos.xyz - ratio);
                float dotProduct = dot(direction1.yzx, direction);
                float3 sum7 = direction1.yzx - direction * dotProduct;
                float dotProduct1 = dot(sum7.zxy, sum7.zxy);
                float3 direction2 = normalize(sum7.zxy);
                float value21 = max(1.0 - gBufferChannel0Sample.y * gBufferChannel0Sample.y, 0.003921569);
                float dotProduct2 = dot(direction1, direction2);
                float dotProduct3 = dot(direction.zxy, direction2);
                float sum8 = 1.5707963 - abs(dotProduct) * 0.156583;
                float value22 = sqrt(1.0 - abs(dotProduct));
                float sum9 = 1.5707963 - (dotProduct >= 0.0 ? sum8 * value22 : 3.1415925 - sum8 * value22);
                float sum10 = 1.5707963 - abs(dotProduct3) * 0.156583;
                float sum11 = 1.0 - abs(dotProduct3);
                float value23 = sqrt(sum11);
                float product4 = value23 * sum10;
                float value24 = cos(abs(sum9
                    - (1.5707963 - (dotProduct3 >= 0.0 ? product4 : 3.1415925 - sum10 * value23))) * 0.5);
                float3 sum12 = direction2.yzx - dotProduct3 * direction;
                float2 sum13 = rsqrt(dot(sum12.zxy, sum12.zxy) * dotProduct1 + 0.0001) * dot(sum12.zxy, sum7.zxy)
                    * float2(0.5, 17.0) + float2(0.5, -16.78);
                float value25 = sqrt(saturate(sum13.x));
                float product5 = value21 * value21;
                float sum14 = product5 * 2.0;
                float sum15 = product5 * 2.0 + 0.2;
                float value26 = sqrt(1.0 - dotProduct * dotProduct);
                float product6 = dotProduct * -0.06994285;
                float2 product7 = value25 * (value21 * value21 + 0.2) * float2(1.4142135, 3.5449076);
                float sum16 = dotProduct + dotProduct3;
                float sum17 = -(value25 * 0.997551 * value26 + product6) * -0.1398857 + sum16;
                float value27 = exp2(sum17 * sum17 * -0.5 / (product7.x * product7.x) * 1.442695);
                float sum18 = 1.0 - sqrt(saturate(dotProduct2 * 0.5 + 0.5));
                float product8 = sum18 * sum18;
                float sum19 = gBufferChannel0Sample.z * 2.0;
                float product9 = value25 * (value27 / product7.y)
                    * (sum18 * (product8 * product8) * 0.9534794 + 0.04652057) * sum19;
                float sum20 = 1.0 - saturate(-dotProduct2);
                float sum21 = sum16 - 0.14;
                float product10 = sum21 * sum21;
                float ratio1 = exp2(product10 * -0.5 / (sum15 * sum15) * 1.442695) / (sum15 * 2.5066283);
                float sum22 = 1.0 - value24 * 0.5;
                float product11 = sum22 * sum22;
                float sum23 = sum22 * (product11 * product11) * 0.9534794 + 0.04652057;
                float sum24 = 1.0 - sum23;
                float product12 = sum23 * (sum24 * sum24);
                float3 value28 = exp2(product1 * (0.8 / value24));
                float3 sum25 = product9 * sum20 * 0.25 + value28 * (product12 * (ratio1 * exp2(sum13.y * 1.442695)));
                float product13 = (dot(direction2, direction2) + 1.0) * 0.25;
                float3 value29 = sqrt(power);
                float3 product14 = min(-(value29 * (power2 * (lerp(min(product13, 1.0), sum11, 0.33) * 0.3183099))
                    + sum25), 0.0) * -3.1415925;
                float dotProduct4 = dot(g_sh9[0].yzw, direction);
                float dotProduct5 = dot(g_sh9[1].yzw, direction);
                float dotProduct6 = dot(g_sh9[2].yzw, direction);
                float4 product15 = direction.xyyz * direction.zxyy;
                float3 product16 = g_sh9[6].xyz * (direction.z * direction.z - direction.x * direction.x);
                float product17 = product14.x
                    * (sum6 * max(product16.x + dot(g_sh9[3], product15) + (dotProduct4 + g_sh9[0].x), 0.0001));
                float product18 = product14.y
                    * (sum6 * max(product16.y + dot(g_sh9[4], product15) + (dotProduct5 + g_sh9[1].x), 0.0001));
                float product19 = product14.z
                    * (sum6 * max(product16.z + dot(g_sh9[5], product15) + (dotProduct6 + g_sh9[2].x), 0.0001));
                float4 factor3 = saturate((ratio.xzxz - g_fogParams.m_innerBB) * g_fogParams.m_outerBB);
                float2 value35 = max(factor3.yw, factor3.xz);
                float value36 = 0.0 != g_fogParams.m_colorEdgeFog.w ? max(value35.y, value35.x)
                    * saturate((g_fogParams.m_scatterStartEnabled.z - ratio.y * 0.001)
                    * g_fogParams.m_scatterStartEnabled.w) : 0.0;
                float3 sum41 = ratio - g_fogParams.m_centerPosition.xyz;
                float dotProduct8 = dot(sum41, sum41);
                float product35 = (0.001 < abs(sum41.y) ? sum41.y : 0.001)
                    * g_fogParams.m_densityHeightFalloffDistance.y;
                float ratio6 = (1.0 - exp2(-product35)) * g_fogParamsView.x / product35;
                float product36 = dotProduct8 * rsqrt(dotProduct8);
                float3 product52 = pow(saturate(dot(normalize(sum41), -g_sunLight.m_dir)),
                    max(g_fogParams.m_scatterColorSunExp.w, 0.0001)) * g_fogParams.m_scatterColorSunExp.xyz;
                float product53 = max(product36 - g_fogParams.m_scatterStartEnabled.x, 0.0) * ratio6;
                float blended = lerp(1.0
                    - min(exp2(-(ratio6 * max(product36 - g_fogParams.m_densityHeightFalloffDistance.z, 0.0))), 1.0),
                    1.0, value36);
                float3 product54 = (g_fogParams.m_colorEdgeFog.xyz * blended
                    + lerp(1.0 - min(exp2(-product53), 1.0), 1.0, value36) * product52)
                    * g_fogParams.m_scatterStartEnabled.y;
                float sum57 = 1.0 - blended * g_fogParams.m_scatterStartEnabled.y;

                if (EnableShadows)
                {
                    float3 factor2 = saturate(tex2Dlod(g_ssShadowMapSmlSampler, float4(product, 0.0, 0.0)).xyz);
                    float product2 = (1.0 - min(factor2.z + factor2.x, 1.0)) * (1.0 - factor2.y);

                    if (0.0 < product2)
                    {
                        float dotProduct7 = dot(direction.zxy, -g_sunLight.m_dir);
                        float sum26 = 1.5707963 - abs(dotProduct7) * 0.156583;
                        float sum27 = 1.0 - abs(dotProduct7);
                        float value30 = sqrt(sum27);
                        float product20 = value30 * sum26;
                        float value31 = cos(abs(sum9
                            - (1.5707963 - (dotProduct7 >= 0.0 ? product20 : 3.1415925 - sum26 * value30))) * 0.5);
                        float3 sum28 = -dotProduct7 * direction - g_sunLight.m_dir.yzx;
                        float product21 = rsqrt(dot(sum28.zxy, sum28.zxy) * dotProduct1 + 0.0001)
                            * dot(sum28.zxy, sum7.zxy);
                        float3 sum29 = product21 * float3(0.5, -3.65, 17.0) + float3(0.5, -3.98, -16.78);
                        float value32 = sqrt(saturate(sum29.x));
                        float2 ratio2 = float2(1.19, 0.8) / value31;
                        float3 product22 = product5 * float3(0.5, 1.2533141, 5.0132565);
                        float2 product23 = value32 * product5 * float2(1.4142135, 3.5449076);
                        float sum30 = dotProduct + dotProduct7;
                        float sum31 = -(value32 * value26 * 0.997551 + product6) * -0.1398857 + sum30;
                        float value33 = exp2(sum31 * sum31 * -0.5 / (product23.x * product23.x) * 1.442695);
                        float sum32 = 1.0 - sqrt(saturate(dot(direction1, -g_sunLight.m_dir) * 0.5 + 0.5));
                        float product24 = sum32 * sum32;
                        float product25 = sum19 * (value32 * (value33 / product23.y)
                            * (sum32 * (product24 * product24) * 0.9534794 + 0.04652057));
                        float2 sum33 = sum30 + float2(-0.035, -0.14);
                        float2 product26 = sum33 * sum33 * -0.5;
                        float ratio3 = exp2(product26.x / (product22.x * product22.x) * 1.442695) / product22.y;
                        float ratio4 = 1.0 / (value31 * 0.36 + ratio2.x);
                        float product27 = (ratio4 * (0.6 - product21 * 0.8) + 1.0) * value32;
                        float sum34 = 1.0 - value31 * sqrt(max(1.0 - product27 * product27, 0.0));
                        float product28 = sum34 * sum34;
                        float sum35 = 1.0 - (sum34 * (product28 * product28) * 0.9534794 + 0.04652057);
                        float product29 = sum35 * sum35;
                        float product30 = ratio4 * product27;
                        float product31 = sqrt(1.0 - product30 * product30) * 0.5;
                        float2 value34 = exp2(sum29.yz * 1.442695);
                        float3 sum36 = product25 * 0.25 + exp2(product1 * (product31 / value31))
                            * (product29 * (ratio3 * value34.x));
                        float ratio5 = exp2(product26.y / (sum14 * sum14) * 1.442695) / product22.z;
                        float sum37 = 1.0 - value31 * 0.5;
                        float product32 = sum37 * sum37;
                        float sum38 = sum37 * (product32 * product32) * 0.9534794 + 0.04652057;
                        float sum39 = 1.0 - sum38;
                        float3 sum40 = sum38 * (sum39 * sum39) * (value34.y * ratio5) * exp2(product1 * ratio2.y)
                            + sum36;
                        float product33 = power2
                            * (lerp(saturate((dot(direction2, -g_sunLight.m_dir) + 1.0) * 0.25), sum27, 0.33)
                            * 0.3183099);
                        float3 product34 = product3 * -min(-(value29 * product33 + sum40), 0.0)
                            * (saturate(sum6 * 2.0 + abs(dotProduct7) - 1.0) * product2);

                        product17 += product34.x;
                        product18 += product34.y;
                        product19 += product34.z;
                    }
                }
                else
                {
                    float dotProduct9 = dot(direction.zxy, -g_sunLight.m_dir);
                    float sum42 = 1.5707963 - abs(dotProduct9) * 0.156583;
                    float sum43 = 1.0 - abs(dotProduct9);
                    float value37 = sqrt(sum43);
                    float product37 = value37 * sum42;
                    float value38 = cos(abs(sum9
                        - (1.5707963 - (dotProduct9 >= 0.0 ? product37 : 3.1415925 - sum42 * value37))) * 0.5);
                    float3 sum44 = -dotProduct9 * direction - g_sunLight.m_dir.yzx;
                    float product38 = rsqrt(dot(sum44.zxy, sum44.zxy) * dotProduct1 + 0.0001)
                        * dot(sum44.zxy, sum7.zxy);
                    float3 sum45 = product38 * float3(0.5, -3.65, 17.0) + float3(0.5, -3.98, -16.78);
                    float value39 = sqrt(saturate(sum45.x));
                    float2 ratio7 = float2(1.19, 0.8) / value38;
                    float3 product39 = product5 * float3(0.5, 1.2533141, 5.0132565);
                    float2 product40 = value39 * product5 * float2(1.4142135, 3.5449076);
                    float sum46 = dotProduct + dotProduct9;
                    float sum47 = -(value39 * value26 * 0.997551 + product6) * -0.1398857 + sum46;
                    float value40 = exp2(sum47 * sum47 * -0.5 / (product40.x * product40.x) * 1.442695);
                    float sum48 = 1.0 - sqrt(saturate(dot(direction1, -g_sunLight.m_dir) * 0.5 + 0.5));
                    float product41 = sum48 * sum48;
                    float product42 = sum19 * (value39 * (value40 / product40.y)
                        * (sum48 * (product41 * product41) * 0.9534794 + 0.04652057));
                    float2 sum49 = sum46 + float2(-0.035, -0.14);
                    float2 product43 = sum49 * sum49 * -0.5;
                    float ratio8 = exp2(product43.x / (product39.x * product39.x) * 1.442695) / product39.y;
                    float ratio9 = 1.0 / (value38 * 0.36 + ratio7.x);
                    float product44 = (ratio9 * (0.6 - product38 * 0.8) + 1.0) * value39;
                    float sum50 = 1.0 - value38 * sqrt(max(1.0 - product44 * product44, 0.0));
                    float product45 = sum50 * sum50;
                    float sum51 = 1.0 - (sum50 * (product45 * product45) * 0.9534794 + 0.04652057);
                    float product46 = sum51 * sum51;
                    float product47 = ratio9 * product44;
                    float product48 = sqrt(1.0 - product47 * product47) * 0.5;
                    float2 value41 = exp2(sum45.yz * 1.442695);
                    float3 sum52 = product42 * 0.25 + exp2(product1 * (product48 / value38))
                        * (product46 * (ratio8 * value41.x));
                    float ratio10 = exp2(product43.y / (sum14 * sum14) * 1.442695) / product39.z;
                    float sum53 = 1.0 - value38 * 0.5;
                    float product49 = sum53 * sum53;
                    float sum54 = sum53 * (product49 * product49) * 0.9534794 + 0.04652057;
                    float sum55 = 1.0 - sum54;
                    float3 sum56 = sum54 * (sum55 * sum55) * (value41.y * ratio10) * exp2(product1 * ratio7.y) + sum52;
                    float product50 = power2
                        * (lerp(saturate((dot(direction2, -g_sunLight.m_dir) + 1.0) * 0.25), sum43, 0.33) * 0.3183099);
                    float3 product51 = saturate(sum6 * 2.0 + abs(dotProduct9) - 1.0)
                        * (product3 * -min(-(value29 * product50 + sum56), 0.0));

                    product17 += product51.x;
                    product18 += product51.y;
                    product19 += product51.z;
                }

                sum155 = product18 * sum57 + product54.y;
                sum154 = product17 * sum57 + product54.x;
                sum156 = product19 * sum57 + product54.z;
            }
            else
            {
                bool condition10;
                float value42;
                float2 factor5;
                float4 ssShadowMapSample1;

                if (EnableShadows)
                {
                    value42 = g_enableSSshadows ? 1.0 : 0.0;
                    condition10 = sum1 == 2.0;
                    ssShadowMapSample1 = tex2Dlod(g_ssShadowMapSmlSampler, float4(product, 0.0, 0.0));
                    factor5 = saturate(ssShadowMapSample1.xy);
                }

                bool3 condition9 = sum1 == float3(3.0, 7.0, 4.0);
                bool condition11 = condition9.y || condition9.x;
                float value44 = condition11 ? gBufferChannel1Sample.w * g_SSAOParams[0].y : gBufferChannel1Sample.w;
                bool condition12 = condition3 || sum1 == 5.0 || condition9.z;
                bool condition13 = g_lightingQuality < 2;
                bool2 condition14 = value5 == float2(0.0, 1.0);
                float value47 = condition14.x ? gBufferChannel0Sample.z : 0.0;
                bool condition15 = 0.01 < value47 && condition13;
                float sum58 = 1.0 - gBufferChannel0Sample.z;
                float value48 = condition12 ? value47 : condition11 ? gBufferChannel0Sample.z : 0.0;
                int value49 = condition12 ? (condition15 ? (TransmissionType == 1 ? 1 : 2) : 0) : condition11
                    ? (TransmissionType == 1 ? 1 : 2) : 0;
                float value50 = condition12 ? (condition14.y ? sum58 : 1.0) : 1.0;
                bool condition16 = gBufferChannel2Sample.w == 0.003921569 && condition3;
                float value52 = condition16 ? g_SSAOParams[2].x : condition12 ? g_SSAOParams[2].x : condition11
                    ? g_SSAOParams[0].x : 0.0;
                float power3 = pow(condition16 ? 0.23137255 : condition11
                    ? (condition9.y ? 0.23137255 : gBufferChannel0Sample.x) : gBufferChannel0Sample.x,
                    g_gammaCorrection.x);
                float value56;

                if (g_enableSSAO)
                {
                    float sum60 = value52 * (tex2Dlod(g_depthBasedEffectsTextureLinearSmlSampler,
                        float4(product, 0.0, 0.0)).x - 1.0) + 1.0;
                    float sum61 = 1.0 - value44;

                    if (CustomShadingModel && EnableShadows)
                    {
                        value56 = min(sum60, sum61);
                    }
                    else
                    {
                        value56 = min(sum61, sum60);
                    }
                }
                else
                {
                    value56 = 1.0 - value44;
                }

                float value45, value53, value57;
                float4 speedTreePropertyAtlasSample1;

                if (!EnableShadows)
                {
                    speedTreePropertyAtlasSample1 = tex2Dlod(g_speedTreePropertiesSampler,
                        float4(float2(gBufferChannel2Sample.w, 0.5), 0.0, 0.0));
                    value45 = condition11 ? speedTreePropertyAtlasSample1.w : 0.0;
                    value53 = min(value50, 1.0);
                }
                else
                {
                    float value43 = condition11 ? (condition9.y ? 0.0 : value42) : value42;
                    int value46 = condition11 ? (condition10 ? 0 : 1) : 0;
                    float value51 = condition12 ? (condition13 ? saturate(1.0 - value47) * value43 : value43) : value43;
                    float factor4 = saturate((condition11 ? 1.5 - gBufferChannel0Sample.z * 0.5 : 1.0)
                        * ssShadowMapSample1.z);
                    float value54 = (condition16 ? 1 : condition12 ? 1 : value46) != 0 ? max(factor4, factor5.x)
                        : min(factor4 + factor5.x, 1.0);
                    float sum59 = value51 - tex2Dlod(g_depthBasedEffectsTextureSmlSampler, float4(product, 0.0, 0.0)).z
                        * value51;
                    float value55;

                    if (CustomShadingModel)
                    {
                        value55 = max(sum59, value54);
                    }
                    else
                    {
                        value55 = max(value54, sum59);
                    }

                    value57 = min(value50, (1.0 - value55) * (1.0 - factor5.y));
                }

                if (abs(0.011764707 - gBufferChannel2Sample.w) < 0.00001 && condition3)
                {
                    float3 product55 = g_HDRParams.y * g_sunLight.m_color.xyz;
                    float3 direction3 = normalize(g_cameraPos.xyz - ratio);
                    float3 direction4 = normalize(direction3 - g_sunLight.m_dir);
                    float dotProduct10 = dot(-direction3.yzx, direction);
                    float3 sum62 = direction * -(dotProduct10 * 2.0) - direction3.yzx;
                    float dotProduct11 = dot(direction3.yzx, direction);
                    float factor6 = saturate(dot(direction.zxy, -g_sunLight.m_dir));
                    float factor7 = saturate(dot(direction.zxy, direction4));
                    float dotProduct12 = dot(-g_sunLight.m_dir, direction4);
                    float sum63 = 1.0 - gBufferChannel0Sample.y * gBufferChannel0Sample.y;
                    float4 envBRDFLutSample = tex2Dlod(g_EnvBRDFLutSampler,
                        float4(float2(sum63, abs(dotProduct11)), 0.0, 0.0));
                    float blended1 = lerp(envBRDFLutSample.y, envBRDFLutSample.x, power3);
                    float product56 = sum63 * sum63;
                    float product57 = abs(dotProduct11) * abs(dotProduct11);
                    float sum64 = power3 * 0.96 + 0.04;
                    float3 blended2 = lerp(sum64, power, power3);
                    float product58 = product56 * product56;
                    float value58 = max(1.0 - product56 * product56, 0.001);
                    float sum65 = 1.0001 - abs(dotProduct11) * abs(dotProduct11);
                    float product59 = sum65 * sum65;
                    float product60 = -(product57 / sum65) / value58 * 1.442695;
                    float blended3 = lerp(blended1, (exp2(product60) * 4.0 / product59 + 1.0) / (value58 * 4.0 + 1.0)
                        * envBRDFLutSample.x, value48);
                    float sum74 = min(abs(dotProduct11) * 2.0, 1.0) * 0.5 + 0.5;
                    float value62 = max(product56 * g_PMREMSettings.x + g_PMREMSettings.y, 0.0);
                    float4 pMREMSample = g_PMREM.SampleLevel(g_PMREMSml_shared,
                        saturate(gBufferChannel0Sample.y * 1.35) * (sum62.zxy - sum * value) + direction.zxy, sum74
                        * value62);
                    float3 value63 = 0.0 >= g_PMREMSettings.z ? exp2(pMREMSample.w * 9.0)
                        * (pMREMSample.xyz * pMREMSample.xyz) * 0.125 : pMREMSample.xyz;
                    float value64 = condition11 ? value56 * value56 : value56;
                    float factor8 = saturate(value64 + pow(value64 + abs(dotProduct11), exp2(product58 * -16.0 - 1.0))
                        - 1.0);
                    float factor11 = saturate(envBRDFLutSample.z - sum64);
                    float value68 = condition16 ? 0.0 : 1.0;
                    float4 factor12 = saturate((ratio.xzxz - g_fogParams.m_innerBB) * g_fogParams.m_outerBB);
                    float2 value69 = max(factor12.yw, factor12.xz);
                    float value70 = 0.0 != g_fogParams.m_colorEdgeFog.w ? max(value69.y, value69.x)
                        * saturate((g_fogParams.m_scatterStartEnabled.z - ratio.y * 0.001)
                        * g_fogParams.m_scatterStartEnabled.w) : 0.0;
                    float3 sum75 = ratio - g_fogParams.m_centerPosition.xyz;
                    float dotProduct16 = dot(sum75, sum75);
                    float product74 = (0.001 < abs(sum75.y) ? sum75.y : 0.001)
                        * g_fogParams.m_densityHeightFalloffDistance.y;
                    float ratio11 = (1.0 - exp2(-product74)) * g_fogParamsView.x / product74;
                    float product75 = dotProduct16 * rsqrt(dotProduct16);
                    float3 product76 = pow(saturate(dot(normalize(sum75), -g_sunLight.m_dir)),
                        max(g_fogParams.m_scatterColorSunExp.w, 0.0001)) * g_fogParams.m_scatterColorSunExp.xyz;
                    float product77 = max(product75 - g_fogParams.m_scatterStartEnabled.x, 0.0) * ratio11;
                    float blended10 = lerp(1.0
                        - min(exp2(-(ratio11 * max(product75 - g_fogParams.m_densityHeightFalloffDistance.z, 0.0))),
                        1.0), 1.0, value70);
                    float3 product78 = (g_fogParams.m_colorEdgeFog.xyz * blended10
                        + lerp(1.0 - min(exp2(-product77), 1.0), 1.0, value70) * product76)
                        * g_fogParams.m_scatterStartEnabled.y;
                    float sum76 = 1.0 - blended10 * g_fogParams.m_scatterStartEnabled.y;
                    float blended4, dotProduct13, sum72, dotProduct14, dotProduct15, sum73, sum71;
                    float2 sum66;
                    float4 shGrid3DSample;

                    if (ShGridQuality != 3)
                    {
                        sum66 = ratio.xz * g_shGridSize.zw - g_shGridSize.xy;
                        shGrid3DSample = g_shGrid3D.SampleLevel(g_SH3DSml_shared, float3(sum66, 0.8125), 0.0);

                        bool2 condition17 = sum66 < 0.0;
                        bool condition18 = condition17.y || condition17.x;
                        bool2 condition19 = 1.0 < sum66;

                        blended4 = lerp(saturate((ratio.y - shGrid3DSample.w) * g_shGridFade), 1.0, condition18
                            || condition19.y || condition19.x ? 1.0 : 0.0);

                        if (ShGridQuality <= 1)
                        {
                            dotProduct13 = dot(g_sh9[0], float4(1.0, direction));
                            dotProduct14 = dot(g_sh9[1], float4(1.0, direction));
                            dotProduct15 = dot(g_sh9[2], float4(1.0, direction));

                            float4 blended6 = lerp(g_shGrid3D.SampleLevel(g_SH3DSml_shared, float3(sum66, 0.0625),
                                0.0), g_sh9[0], blended4);
                            float4 blended7 = lerp(g_shGrid3D.SampleLevel(g_SH3DSml_shared, float3(sum66, 0.1875),
                                0.0), g_sh9[1], blended4);
                            float4 blended8 = lerp(g_shGrid3D.SampleLevel(g_SH3DSml_shared, float3(sum66, 0.3125),
                                0.0), g_sh9[2], blended4);

                            sum71 = dot(blended6.yzw, direction) + blended6.x;
                            sum72 = dot(blended7.yzw, direction) + blended7.x;
                            sum73 = dot(blended8.yzw, direction) + blended8.x;
                        }
                    }

                    float sum68, sum69, sum70;
                    float3 product63;
                    float4 product61;

                    if (ShGridQuality == 0 || ShGridQuality == 3)
                    {
                        product61 = direction.xyyz * direction.zxyy;

                        float sum67 = direction.z * direction.z - direction.x * direction.x;
                        float3 product62 = g_sh9[6].xyz * sum67;

                        sum68 = product62.x + dot(g_sh9[3], product61);
                        sum69 = product62.y + dot(g_sh9[4], product61);
                        sum70 = product62.z + dot(g_sh9[5], product61);

                        if (ShGridQuality == 0)
                        {
                            product63 = lerp(shGrid3DSample.xyz, g_sh9[6].xyz, blended4) * sum67;
                            dotProduct13 += sum68;
                            dotProduct14 += sum69;
                            dotProduct15 += sum70;
                        }
                    }

                    float blended5;
                    float4 shGrid3DSample1;

                    if (ShGridQuality == 0 || ShGridQuality == 2)
                    {
                        shGrid3DSample1 = g_shGrid3D.SampleLevel(g_SH3DSml_shared,
                            float3(sum66, ShGridQuality == 0 ? 0.5625 : 0.9375), 0.0);

                        if (ShGridQuality == 2)
                        {
                            blended5 = lerp(dot(shGrid3DSample1, float4(1.0, direction)), 1.0, blended4);
                        }
                    }

                    if (ShGridQuality >= 2)
                    {
                        sum71 = dot(g_sh9[0].yzw, direction) + g_sh9[0].x;
                        sum72 = dot(g_sh9[1].yzw, direction) + g_sh9[1].x;
                        sum73 = dot(g_sh9[2].yzw, direction) + g_sh9[2].x;
                    }
                    else if (ShGridQuality == 0)
                    {
                        sum71 += product63.x + dot(lerp(g_shGrid3D.SampleLevel(g_SH3DSml_shared, float3(sum66, 0.4375),
                            0.0), g_sh9[3], blended4), product61);
                    }

                    if (ShGridQuality == 3)
                    {
                        sum71 += sum68;
                    }
                    else if (ShGridQuality == 0)
                    {
                        sum72 += product63.y + dot(lerp(shGrid3DSample1, g_sh9[4], blended4), product61);
                    }

                    if (ShGridQuality == 3)
                    {
                        sum72 += sum69;
                    }
                    else if (ShGridQuality == 0)
                    {
                        sum73 += product63.z + dot(lerp(g_shGrid3D.SampleLevel(g_SH3DSml_shared, float3(sum66, 0.6875),
                            0.0), g_sh9[5], blended4), product61);
                    }

                    if (ShGridQuality == 3)
                    {
                        sum73 += sum70;
                    }

                    float value59 = max(sum71, 0.0001);
                    float value60 = max(sum72, 0.0001);
                    float value61 = max(sum73, 0.0001);
                    float product64 = value56 * value59;
                    float product65 = value56 * value60;
                    float product66 = value56 * value61;

                    if (ShGridQuality == 2)
                    {
                        product64 *= blended5;
                        product65 *= blended5;
                        product66 *= blended5;
                    }

                    float product71 = power.x * product64;
                    float product72 = power.y * product65;
                    float product73 = power.z * product66;
                    float value65;

                    if (ShGridQuality <= 1)
                    {
                        blended5 = min(value59 / max(dotProduct13, 0.0001), 1.0);
                        value65 = min(value60 / max(dotProduct14, 0.0001), 1.0);
                    }
                    else if (ShGridQuality == 2)
                    {
                        value65 = blended5;
                    }

                    float value66;

                    if (ShGridQuality <= 1)
                    {
                        value66 = min(value61 / max(dotProduct15, 0.0001), 1.0);
                    }
                    else if (ShGridQuality == 2)
                    {
                        value66 = blended5;
                    }

                    float product68, product69, product67;

                    if (ShGridQuality != 3)
                    {
                        product67 = blended5 * value63.x;
                        product68 = value65 * value63.y;
                        product69 = value66 * value63.z;
                    }
                    else
                    {
                        product67 = value63.x;
                        product68 = value63.y;
                        product69 = value63.z;
                    }

                    if (g_enableSSR)
                    {
                        float value67 = min(pow(1.0 - gBufferChannel0Sample.y, 2.27) * 7.6625, 1.0);
                        float4 sSRMapSample = tex2Dlod(g_SSRtextureSmlSampler,
                            float4(min(product, g_DRRParams.xy - g_DRRParams.zw), 0.0, value67 * g_SSRparams.y));
                        float factor9 = saturate(sSRMapSample.w / (sSRMapSample.w + 0.033333335));
                        float product70 = factor9 * factor9;
                        float factor10 = saturate(product70 * product70 * 1.13 - value67 * min(product57, 1.0));
                        float3 blended9;

                        if (ShGridQuality == 3)
                        {
                            blended9 = lerp(value63, sSRMapSample.xyz, factor10);
                        }
                        else
                        {
                            product68 += factor10 * (sSRMapSample.y - value63.y * value65);
                        }

                        if (ShGridQuality == 3)
                        {
                            product68 = blended9.y;
                        }
                        else
                        {
                            product69 += factor10 * (sSRMapSample.z - value63.z * value66);
                        }

                        if (ShGridQuality == 3)
                        {
                            product69 = blended9.z;
                        }
                        else
                        {
                            product67 += factor10 * (sSRMapSample.x - value63.x * blended5);
                        }

                        if (ShGridQuality == 3)
                        {
                            product67 = blended9.x;
                        }
                    }

                    float sum77 = factor11 * product71 * value68 + blended3
                        * (blended2.x * (factor8 * (product67 - product64 * power.x) + product71));
                    float sum78 = factor11 * product72 * value68 + blended3
                        * (blended2.y * (factor8 * (product68 - product65 * power.y) + product72));
                    float sum79 = factor11 * product73 * value68 + blended3
                        * (blended2.z * (factor8 * (product69 - product66 * power.z) + product73));

                    if (!EnableShadows)
                    {
                        if (0.0 < value53)
                        {
                            bool condition20 = g_lightingQuality >= 2;
                            float sum80 = sum63 * sum63 + max(0.3 - abs(gBufferChannel0Sample.y) * 1.3, 0.0);
                            float value71 = max(sum80, 0.01597927);
                            float value72 = min(value71 * value71, 1.0);
                            float product79 = value72 * value72;
                            float sum81 = (factor7 * product79 - factor7) * factor7 + 1.0;
                            float ratio12 = product79 / (sum81 * sum81 * 3.1415925);
                            float product80 = value72 * 0.5;
                            float sum82 = 1.0 - value72 * 0.5;
                            float value73 = condition20 ? 0.25 / max(abs(dotProduct11), factor6) : 0.25
                                / ((abs(dotProduct11) * sum82 + product80) * (factor6 * sum82 + product80)
                                + 1.1755e-38);
                            float value74 = max(1.0 - sum80 * sum80, 0.001);
                            float sum83 = 1.0001 - factor7 * factor7;
                            float product81 = sum83 * sum83;
                            float product82 = -(factor7 * factor7 / sum83) / value74 * 1.442695;
                            float blended11 = lerp(ratio12, (exp2(product82) * 4.0 / product81 + 1.0)
                                / (value74 * 4.0 + 1.0), value48);
                            float3 blended12 = lerp(lerp(power3, power, power3), 1.0,
                                exp2(dotProduct12 * (dotProduct12 * -5.55473 - 6.98316)));
                            float sum84 = abs(dotProduct11) + factor6 - factor6 * abs(dotProduct11);
                            float sum85 = sum80 * (dotProduct12 * dotProduct12) * 2.5 - 1.0;
                            float value75 = exp2(abs(dotProduct11) * (abs(dotProduct11) * -5.55473 - 6.98316));
                            float value76 = exp2(factor6 * (factor6 * -5.55473 - 6.98316));
                            float product83 = (condition20 ? 0.3183099 : (sum85 * value76 + 1.0)
                                * (sum85 * value75 + 1.0) * 0.3183099) * (1.0 - power3);
                            float product84 = blended11 * lerp(value73, 1.0 / (sum84 * 4.0), value48)
                                * min(power3 * 50.0, 1.0);
                            float3 product85 = product55
                                * (max(factor6 * product83, 0.0) * power * value68 + factor6 * (product84 * blended12))
                                * value53;

                            sum77 += product85.x;
                            sum78 += product85.y;
                            sum79 += product85.z;
                        }
                    }
                    else if (0.0 < value57)
                    {
                        bool condition21 = g_lightingQuality >= 2;
                        float sum86 = sum63 * sum63 + max(0.3 - abs(gBufferChannel0Sample.y) * 1.3, 0.0);
                        float value77 = max(sum86, 0.01597927);
                        float value78 = min(value77 * value77, 1.0);
                        float product86 = value78 * value78;
                        float sum87 = (factor7 * product86 - factor7) * factor7 + 1.0;
                        float ratio13 = product86 / (sum87 * sum87 * 3.1415925);
                        float product87 = value78 * 0.5;
                        float sum88 = 1.0 - value78 * 0.5;
                        float value79 = condition21 ? 0.25 / max(abs(dotProduct11), factor6) : 0.25
                            / ((abs(dotProduct11) * sum88 + product87) * (factor6 * sum88 + product87) + 1.1755e-38);
                        float value80 = max(1.0 - sum86 * sum86, 0.001);
                        float sum89 = 1.0001 - factor7 * factor7;
                        float product88 = sum89 * sum89;
                        float product89 = -(factor7 * factor7 / sum89) / value80 * 1.442695;
                        float blended13 = lerp(ratio13, (exp2(product89) * 4.0 / product88 + 1.0)
                            / (value80 * 4.0 + 1.0), value48);
                        float3 blended14 = lerp(lerp(power3, power, power3), 1.0,
                            exp2(dotProduct12 * (dotProduct12 * -5.55473 - 6.98316)));
                        float sum90 = abs(dotProduct11) + factor6 - factor6 * abs(dotProduct11);
                        float sum91 = sum86 * (dotProduct12 * dotProduct12) * 2.5 - 1.0;
                        float value81 = exp2(abs(dotProduct11) * (abs(dotProduct11) * -5.55473 - 6.98316));
                        float value82 = exp2(factor6 * (factor6 * -5.55473 - 6.98316));
                        float product90 = (condition21 ? 0.3183099 : (sum91 * value82 + 1.0) * (sum91 * value81 + 1.0)
                            * 0.3183099) * (1.0 - power3);
                        float product91 = blended13 * lerp(value79, 1.0 / (sum90 * 4.0), value48)
                            * min(power3 * 50.0, 1.0);
                        float3 product92 = product55
                            * (max(factor6 * product90, 0.0) * power * value68 + factor6 * (product91 * blended14))
                            * value57;

                        sum77 += product92.x;
                        sum78 += product92.y;
                        sum79 += product92.z;
                    }

                    sum155 = sum78 * sum76 + product78.y;
                    sum154 = sum77 * sum76 + product78.x;
                    sum156 = sum79 * sum76 + product78.z;
                }
                else
                {
                    float value83 = max(max(power.z, power.y), power.x);

                    if (sum1 != 0.0)
                    {
                        float4 speedTreePropertyAtlasSample2;

                        if (EnableShadows)
                        {
                            speedTreePropertyAtlasSample2 = tex2Dlod(g_speedTreePropertiesSampler,
                                float4(float2(gBufferChannel2Sample.w, 0.5), 0.0, 0.0));
                            value45 = condition11 ? speedTreePropertyAtlasSample2.w : 0.0;
                        }

                        float sum92 = value83 + 0.00001;
                        bool condition22 = condition11 || condition12;
                        float3 value84 = condition22 ? power / sum92 : 0.0;
                        float value85 = condition22 ? sum92 : 0.0;
                        bool condition23 = condition12 ? condition15 : condition11;
                        float value86 = condition12 ? 1.0 : value45;
                        float3 product93 = g_HDRParams.y * g_sunLight.m_color.xyz;
                        float3 direction5 = normalize(g_cameraPos.xyz - ratio);
                        float3 direction6 = normalize(direction5 - g_sunLight.m_dir);
                        float dotProduct17 = dot(-direction5.yzx, direction);
                        float3 sum93 = direction * -(dotProduct17 * 2.0) - direction5.yzx;
                        float dotProduct18 = dot(direction5.yzx, direction);
                        float dotProduct19 = dot(direction.zxy, -g_sunLight.m_dir);
                        float factor13 = saturate(dotProduct19);
                        float factor14 = saturate(dot(direction.zxy, direction6));
                        float dotProduct20 = dot(-g_sunLight.m_dir, direction6);
                        bool condition28, condition29;
                        float value88, sum94, value89, value99, value103, factor21, factor23;
                        float3 sum95, value104;

                        if (CustomShadingModel)
                        {
                            if (!EnableShadows)
                            {
                                condition10 = sum1 == 2.0;
                            }

                            float value87 = float(g_pbrParams.shadingModel);
                            bool2 condition24 = value87 == float2(3.0, 4.0);

                            value88 = (condition24.y || condition24.x) && condition10 ? 4.0 : condition9.z
                                || sum1 == 1.0 ? value87 : 0.0;
                            value104 = sqrt(power);

                            float factor19 = saturate(1.0 - float(g_lightingQuality) * 0.33333334);
                            float blended23 = lerp(g_pbrParams.mossMinMaskMult, g_pbrParams.mossMaxMaskMult, factor19);
                            float2 sum115 = value104.y - value104.xz;
                            float2 factor20 = saturate((sum115 + float2(-0.003, -0.05)) * float2(142.85715, 6.6666665));
                            float product111 = abs(sum115.x) * 20.0;

                            factor21 = saturate(blended23
                                * (factor20.y * min(factor20.x - min(product111, 1.0) + 1.0, 1.0)));

                            float3 factor22 = saturate((value104 - 0.7) * 6.666665);

                            factor23 = saturate(lerp(g_pbrParams.snowMinMaskMult, g_pbrParams.snowMaxMaskMult,
                                factor19) * (factor22.z * (factor22.y * factor22.x)));
                            condition29 = value88 == 1.0;

                            if (condition29)
                            {
                                float3 sum116 = direction5.yzx - direction * dotProduct18;
                                float3 direction7 = normalize(sum116.zxy);
                                float value105 = max(1.0 - gBufferChannel0Sample.y * gBufferChannel0Sample.y,
                                    0.003921569);
                                float dotProduct30 = dot(direction.zxy, direction7);
                                float sum117 = 1.5707963 - abs(dotProduct18) * 0.156583;
                                float value106 = sqrt(1.0 - abs(dotProduct18));
                                float sum118 = 1.5707963
                                    - (dotProduct18 >= 0.0 ? sum117 * value106 : 3.1415925 - sum117 * value106);
                                float sum119 = 1.5707963 - abs(dotProduct30) * 0.156583;
                                float sum120 = 1.0 - abs(dotProduct30);
                                float value107 = sqrt(sum120);
                                float product112 = sum119 * value107;
                                float value108 = cos(abs(sum118
                                    - (1.5707963 - (dotProduct30 >= 0.0 ? product112 : 3.1415925 - sum119 * value107)))
                                    * 0.5);
                                float3 sum121 = direction7.yzx - dotProduct30 * direction;
                                float product113 = rsqrt(dot(sum121.zxy, sum121.zxy) * dot(sum116.zxy, sum116.zxy)
                                    + 0.0001) * dot(sum121.zxy, sum116.zxy);
                                float sum122 = dot(value105.xx, value105.xx) + 0.2;
                                float sum123 = dotProduct18 + dotProduct30 - 0.14;
                                float product114 = sum123 * sum123;
                                float ratio14 = exp2(product114 * -0.5 / (sum122 * sum122) * 1.442695)
                                    / (sum122 * 2.5066283);
                                float sum124 = 1.0 - value108 * 0.5;
                                float product115 = sum124 * sum124;
                                float sum125 = sum124 * (product115 * product115) * 0.9534794 + 0.04652057;
                                float sum126 = 1.0 - sum125;
                                float3 value109 = exp2(product1 * (0.8 / value108));
                                float product116 = sum125 * (sum126 * sum126)
                                    * (exp2((product113 * 17.0 - 16.78) * 1.442695) * ratio14);
                                float value110 = min((dot(direction7, direction7) + 1.0) * 0.25, 1.0);
                                float3 product117 = min(-(product116 * value109 + value104
                                    * (power3 * (lerp(value110, sum120, 0.33) * 0.3183099))), 0.0) * -3.1415925;
                                float dotProduct31 = dot(g_sh9[0].yzw, direction);
                                float dotProduct32 = dot(g_sh9[1].yzw, direction);
                                float dotProduct33 = dot(g_sh9[2].yzw, direction);
                                float4 product118 = direction.xyyz * direction.zxyy;
                                float3 product119 = g_sh9[6].xyz
                                    * (direction.z * direction.z - direction.x * direction.x);

                                sum154 = product117.x * (value56
                                    * max(product119.x + dot(g_sh9[3], product118) + (dotProduct31 + g_sh9[0].x),
                                    0.0001));
                                sum155 = product117.y * (value56
                                    * max(product119.y + dot(g_sh9[4], product118) + (dotProduct32 + g_sh9[1].x),
                                    0.0001));
                                sum156 = product117.z * (value56
                                    * max(product119.z + dot(g_sh9[5], product118) + (dotProduct33 + g_sh9[2].x),
                                    0.0001));
                            }
                            else
                            {
                                float sum127 = 1.0 - gBufferChannel0Sample.y * gBufferChannel0Sample.y;
                                float value111 = min(power3 * power3 * 3.2, 1.0);
                                float4 envBRDFLutSample2 = tex2Dlod(g_EnvBRDFLutSampler,
                                    float4(float2(sum127, abs(dotProduct18)), 0.0, 0.0));
                                float blended24 = lerp(envBRDFLutSample2.y, envBRDFLutSample2.x, power3);
                                float product120 = sum127 * sum127;
                                float product121 = abs(dotProduct18) * abs(dotProduct18);
                                bool4 condition30 = value88 == float4(2.0, 3.0, 4.0, 5.0);
                                float sum128 = power3 * 0.96 + 0.04;
                                float product122 = product120 * product120;
                                float value112 = max(1.0 - product120 * product120, 0.001);
                                float sum129 = 1.0001 - abs(dotProduct18) * abs(dotProduct18);
                                float product123 = sum129 * sum129;
                                float value113 = exp2(-(product121 / sum129) / value112 * 1.442695);
                                float3 value114 = condition30.x ? lerp(sum128, power, power3) : value111
                                    * (power / (value83 + 0.004) - 1.0) + 1.0;
                                float value115 = condition30.x
                                    ? lerp(blended24, (value113 * 4.0 / product123 + 1.0) / (value112 * 4.0 + 1.0)
                                    * envBRDFLutSample2.x, value48) : blended24;
                                float sum147 = min(abs(dotProduct18) * 2.0, 1.0) * 0.5 + 0.5;
                                float value119 = max(product120 * g_PMREMSettings.x + g_PMREMSettings.y, 0.0);
                                float4 pMREMSample2 = g_PMREM.SampleLevel(g_PMREMSml_shared,
                                    saturate(gBufferChannel0Sample.y * 1.35) * (sum93.zxy - sum * value)
                                    + direction.zxy, sum147 * value119);
                                float3 value120 = 0.0 >= g_PMREMSettings.z ? exp2(pMREMSample2.w * 9.0)
                                    * (pMREMSample2.xyz * pMREMSample2.xyz) * 0.125 : pMREMSample2.xyz;
                                float product130 = value56 * value56;
                                float value121 = condition11 ? product130 : value56;
                                float factor24 = saturate(value121
                                    + pow(value121 + abs(dotProduct18), exp2(product122 * -16.0 - 1.0)) - 1.0);
                                float factor27 = saturate(envBRDFLutSample2.z - (condition30.x ? sum128 : value111));
                                float value125 = min((condition30.x ? sum128 : power3) * 50.0, 1.0);
                                bool condition34 = value49 == (TransmissionType == 1 ? 1 : 2);
                                float3 product141 = value48 * (min(value85 * 1.5, 1.0) * value84);

                                if (TransmissionType == 2)
                                {
                                    product141 *= value86 * (value84 - 1.0) + 1.0;
                                }

                                float value134 = condition16 ? 0.0 : 1.0;
                                float blended25, dotProduct34, sum135, sum144, dotProduct35, dotProduct36, sum136,
                                    sum137, sum145, sum146;
                                float2 sum130;
                                float4 shGrid3DSample4;

                                if (ShGridQuality != 3)
                                {
                                    sum130 = ratio.xz * g_shGridSize.zw - g_shGridSize.xy;
                                    shGrid3DSample4 = g_shGrid3D.SampleLevel(g_SH3DSml_shared, float3(sum130, 0.8125),
                                        0.0);

                                    bool2 condition31 = sum130 < 0.0;
                                    bool condition32 = condition31.y || condition31.x;
                                    bool2 condition33 = 1.0 < sum130;

                                    blended25 = lerp(saturate((ratio.y - shGrid3DSample4.w) * g_shGridFade), 1.0,
                                        condition32 || condition33.y || condition33.x ? 1.0 : 0.0);

                                    if (ShGridQuality <= 1)
                                    {
                                        dotProduct34 = dot(g_sh9[0], float4(1.0, direction));
                                        dotProduct35 = dot(g_sh9[1], float4(1.0, direction));
                                        dotProduct36 = dot(g_sh9[2], float4(1.0, direction));

                                        float4 blended27 = lerp(g_shGrid3D.SampleLevel(g_SH3DSml_shared,
                                            float3(sum130, 0.0625), 0.0), g_sh9[0], blended25);
                                        float4 blended28 = lerp(g_shGrid3D.SampleLevel(g_SH3DSml_shared,
                                            float3(sum130, 0.1875), 0.0), g_sh9[1], blended25);
                                        float4 blended29 = lerp(g_shGrid3D.SampleLevel(g_SH3DSml_shared,
                                            float3(sum130, 0.3125), 0.0), g_sh9[2], blended25);
                                        float dotProduct40 = dot(blended27.yzw, direction);
                                        float dotProduct41 = dot(blended28.yzw, direction);
                                        float dotProduct42 = dot(blended29.yzw, direction);

                                        sum135 = dotProduct40 + blended27.x;
                                        sum136 = dotProduct41 + blended28.x;
                                        sum137 = dotProduct42 + blended29.x;
                                        sum144 = blended27.x - dotProduct40;
                                        sum145 = blended28.x - dotProduct41;
                                        sum146 = blended29.x - dotProduct42;
                                    }
                                }

                                float sum132, sum138, sum133, sum134, sum140;
                                float3 product126;
                                float4 product124;

                                if (ShGridQuality == 0 || ShGridQuality == 3)
                                {
                                    product124 = direction.xyyz * direction.zxyy;

                                    float sum131 = direction.z * direction.z - direction.x * direction.x;
                                    float3 product125 = g_sh9[6].xyz * sum131;

                                    sum132 = product125.x + dot(g_sh9[3], product124);
                                    sum133 = product125.y + dot(g_sh9[4], product124);
                                    sum134 = product125.z + dot(g_sh9[5], product124);

                                    if (ShGridQuality == 0)
                                    {
                                        product126 = lerp(shGrid3DSample4.xyz, g_sh9[6].xyz, blended25) * sum131;
                                        sum138 = product126.x + dot(lerp(g_shGrid3D.SampleLevel(g_SH3DSml_shared,
                                            float3(sum130, 0.4375), 0.0), g_sh9[3], blended25), product124);
                                        sum140 = product126.z + dot(lerp(g_shGrid3D.SampleLevel(g_SH3DSml_shared,
                                            float3(sum130, 0.6875), 0.0), g_sh9[5], blended25), product124);
                                        dotProduct34 += sum132;
                                        dotProduct35 += sum133;
                                        dotProduct36 += sum134;
                                    }
                                }

                                float blended26;
                                float4 shGrid3DSample5;

                                if (ShGridQuality == 0 || ShGridQuality == 2)
                                {
                                    shGrid3DSample5 = g_shGrid3D.SampleLevel(g_SH3DSml_shared,
                                        float3(sum130, ShGridQuality == 0 ? 0.5625 : 0.9375), 0.0);

                                    if (ShGridQuality == 2)
                                    {
                                        blended26 = lerp(dot(shGrid3DSample5, float4(1.0, direction)), 1.0, blended25);
                                    }
                                }

                                float sum141, sum142, sum143;

                                if (ShGridQuality >= 2)
                                {
                                    float dotProduct37 = dot(g_sh9[0].yzw, direction);
                                    float dotProduct38 = dot(g_sh9[1].yzw, direction);
                                    float dotProduct39 = dot(g_sh9[2].yzw, direction);

                                    sum135 = dotProduct37 + g_sh9[0].x;
                                    sum136 = dotProduct38 + g_sh9[1].x;
                                    sum137 = dotProduct39 + g_sh9[2].x;
                                    sum141 = g_sh9[0].x - dotProduct37;
                                    sum142 = g_sh9[1].x - dotProduct38;
                                    sum143 = g_sh9[2].x - dotProduct39;
                                }
                                else if (ShGridQuality == 0)
                                {
                                    sum135 += sum138;
                                }

                                if (ShGridQuality == 3)
                                {
                                    sum135 += sum132;
                                }
                                else if (ShGridQuality == 0)
                                {
                                    sum137 += sum140;
                                }

                                if (ShGridQuality == 3)
                                {
                                    sum137 += sum134;
                                }

                                float value116 = max(sum135, 0.0001);
                                float value118 = max(sum137, 0.0001);
                                float product127 = value56 * value116;
                                float product129 = value56 * value118;

                                if (ShGridQuality == 2)
                                {
                                    product127 *= blended26;
                                    product129 *= blended26;
                                }

                                float product135 = power.x * product127;
                                float product137 = power.z * product129;
                                float product138 = factor27 * product135;
                                float product140 = factor27 * product137;
                                float sum139;

                                if (ShGridQuality == 0)
                                {
                                    sum139 = product126.y + dot(lerp(shGrid3DSample5, g_sh9[4], blended25), product124);
                                    sum136 += sum139;
                                }
                                else if (ShGridQuality == 3)
                                {
                                    sum136 += sum133;
                                }

                                float value117 = max(sum136, 0.0001);
                                float product128 = value56 * value117;

                                if (ShGridQuality == 2)
                                {
                                    product128 *= blended26;
                                }

                                float product136 = power.y * product128;
                                float product139 = factor27 * product136;
                                float value130, value131, value132;

                                if ((condition30.z || condition30.y) && 0.01 < factor21)
                                {
                                    float value129 = min(abs(dotProduct18) + 0.00001, 1.0);
                                    float2 sum149 = product122 * float2(1086.9647, 3045.5508)
                                        + (value129 * value129 * float2(60.28956, 121.81241)
                                        + (value129 * product120 * float2(-905.0006, 2597.4932)
                                        + (product120 * float2(799.08826, 442.7821)
                                        + (value129 * float2(-68.78018, 61.57746) + float2(13.673, 1.0)))));
                                    float ratio15 = sum149.x / sum149.y;
                                    float3 blended32 = lerp(power, g_pbrParams.mossAddColor * 2.0,
                                        g_pbrParams.mossAddColorTint);

                                    value130 = factor21 * (product138 * g_pbrParams.mossIndirectBRDFFactor + ratio15
                                        * (product127 * blended32.x) * g_pbrParams.mossIndirectMult - product135
                                        * factor27) + product138;
                                    value131 = factor21 * (product139 * g_pbrParams.mossIndirectBRDFFactor + ratio15
                                        * (product128 * blended32.y) * g_pbrParams.mossIndirectMult - product136
                                        * factor27) + product139;
                                    value132 = factor21 * (product140 * g_pbrParams.mossIndirectBRDFFactor + ratio15
                                        * (product129 * blended32.z) * g_pbrParams.mossIndirectMult - product137
                                        * factor27) + product140;
                                }
                                else
                                {
                                    value130 = product138;
                                    value131 = product139;
                                    value132 = product140;
                                }

                                if (ShGridQuality == 0)
                                {
                                    sum144 += sum138;
                                }
                                else if (ShGridQuality == 3)
                                {
                                    sum144 = sum132 + sum141;
                                }

                                if (ShGridQuality == 0)
                                {
                                    sum145 += sum139;
                                }
                                else if (ShGridQuality == 3)
                                {
                                    sum145 = sum133 + sum142;
                                }

                                if (ShGridQuality == 0)
                                {
                                    sum146 += sum140;
                                }
                                else if (ShGridQuality == 3)
                                {
                                    sum146 = sum134 + sum143;
                                }

                                float value126;

                                if (ShGridQuality != 2)
                                {
                                    value126 = max(sum144, 0.0001);
                                }
                                else
                                {
                                    value126 = blended26 * max(sum141, 0.0001);
                                }

                                float value127;

                                if (ShGridQuality != 2)
                                {
                                    value127 = max(sum145, 0.0001);
                                }
                                else
                                {
                                    value127 = blended26 * max(sum142, 0.0001);
                                }

                                float value128;

                                if (ShGridQuality != 2)
                                {
                                    value128 = max(sum146, 0.0001);
                                }
                                else
                                {
                                    value128 = blended26 * max(sum143, 0.0001);
                                }

                                float value122;

                                if (ShGridQuality <= 1)
                                {
                                    blended26 = min(value116 / max(dotProduct34, 0.0001), 1.0);
                                    value122 = min(value117 / max(dotProduct35, 0.0001), 1.0);
                                }
                                else if (ShGridQuality == 2)
                                {
                                    value122 = blended26;
                                }

                                float value123;

                                if (ShGridQuality <= 1)
                                {
                                    value123 = min(value118 / max(dotProduct36, 0.0001), 1.0);
                                }
                                else if (ShGridQuality == 2)
                                {
                                    value123 = blended26;
                                }

                                float product131, product132, product133;

                                if (ShGridQuality != 3)
                                {
                                    product131 = value120.x * blended26;
                                    product132 = value120.y * value122;
                                    product133 = value120.z * value123;
                                }
                                else
                                {
                                    product131 = value120.x;
                                    product132 = value120.y;
                                    product133 = value120.z;
                                }

                                float sum148;
                                float3 sSRMapXyz;

                                if (g_enableSSR)
                                {
                                    float value124 = min(pow(1.0 - gBufferChannel0Sample.y, 2.27) * 7.6625, 1.0);
                                    float4 sSRMapSample2 = tex2Dlod(g_SSRtextureSmlSampler,
                                        float4(min(product, g_DRRParams.xy - g_DRRParams.zw), 0.0, value124
                                        * g_SSRparams.y));
                                    float factor25 = saturate(sSRMapSample2.w / (sSRMapSample2.w + 0.033333335));
                                    float product134 = factor25 * factor25;

                                    sum148 = product134 * product134 * 1.13 - value124 * min(product121, 1.0);

                                    float factor26 = saturate(sum148);
                                    float3 blended30;

                                    if (ShGridQuality == 3)
                                    {
                                        blended30 = lerp(value120, sSRMapSample2.xyz, factor26);
                                    }
                                    else
                                    {
                                        product131 += factor26 * (sSRMapSample2.x - value120.x * blended26);
                                    }

                                    if (ShGridQuality == 3)
                                    {
                                        product131 = blended30.x;
                                    }

                                    sSRMapXyz = sSRMapSample2.xyz;

                                    if (ShGridQuality != 3)
                                    {
                                        product132 += factor26 * (sSRMapSample2.y - value120.y * value122);
                                    }
                                    else
                                    {
                                        product132 = blended30.y;
                                    }

                                    if (ShGridQuality != 3)
                                    {
                                        product133 += factor26 * (sSRMapSample2.z - value120.z * value123);
                                    }
                                    else
                                    {
                                        product133 = blended30.z;
                                    }
                                }
                                else
                                {
                                    sum148 = 0.0;
                                    sSRMapXyz = 0.0;
                                }

                                float blended31 = lerp(value115, min(value115, 0.045), (1.0 - sum148)
                                    * (condition23 ? 1.0 : 0.0));

                                if (0.01 < factor23 && condition30.w)
                                {
                                    float value133 = min(abs(dotProduct18) + 0.00001, 1.0);
                                    float2 sum150 = product122 * float2(1086.9647, 3045.5508)
                                        + (value133 * value133 * float2(60.28956, 121.81241)
                                        + (value133 * product120 * float2(-905.0006, 2597.4932)
                                        + (product120 * float2(799.08826, 442.7821)
                                        + (value133 * float2(-68.78018, 61.57746) + float2(13.673, 1.0)))));
                                    float ratio16 = sum150.x / sum150.y;
                                    float3 blended33 = lerp(power, g_pbrParams.snowScatterColor * 2.0,
                                        g_pbrParams.snowScatterColorTint);
                                    float sum151 = product138 * g_pbrParams.snowIndirectBRDFFactor + ratio16
                                        * (product127 * blended33.x) * g_pbrParams.snowIndirectMultBase;
                                    float sum152 = product139 * g_pbrParams.snowIndirectBRDFFactor + ratio16
                                        * (product128 * blended33.y) * g_pbrParams.snowIndirectMultBase;
                                    float sum153 = product140 * g_pbrParams.snowIndirectBRDFFactor + ratio16
                                        * (product129 * blended33.z) * g_pbrParams.snowIndirectMultBase;
                                    float3 product142 = (0.45 - saturate((dotProduct19 * 0.5 + 0.5) * 1.25)
                                        * 0.24999999) * (blended33 * sSRMapXyz) * g_pbrParams.snowIndirectMultShittySS;

                                    value130 = lerp(value130, g_enableSSR ? product142.x + sum151 : sum151, factor23);
                                    value131 = lerp(value131, g_enableSSR ? product142.y + sum152 : sum152, factor23);
                                    value132 = lerp(value132, g_enableSSR ? product142.z + sum153 : sum153, factor23);
                                }

                                float product143 = blended31
                                    * (value114.x * (factor24 * (product131 - product127 * power.x) + product135));
                                float product144 = blended31
                                    * (value114.y * (factor24 * (product132 - product128 * power.y) + product136));
                                float product145 = blended31
                                    * (value114.z * (factor24 * (product133 - product129 * power.z) + product137));

                                sum154 = ((condition23 ? (condition34 ? product130 * (value126 * product141.x) : 0.0)
                                    : 0.0) + value130) * value134 + value125 * product143;
                                sum155 = ((condition23 ? (condition34 ? product130 * (value127 * product141.y) : 0.0)
                                    : 0.0) + value131) * value134 + value125 * product144;
                                sum156 = ((condition23 ? (condition34 ? product130 * (value128 * product141.z) : 0.0)
                                    : 0.0) + value132) * value134 + value125 * product145;
                            }
                        }
                        else
                        {
                            sum94 = 1.0 - gBufferChannel0Sample.y * gBufferChannel0Sample.y;
                            value89 = min(power3 * power3 * 3.2, 1.0);
                            sum95 = value89 * (power / (value83 + 0.004) - 1.0) + 1.0;

                            float4 envBRDFLutSample1 = tex2Dlod(g_EnvBRDFLutSampler,
                                float4(float2(sum94, abs(dotProduct18)), 0.0, 0.0));
                            float blended15 = lerp(envBRDFLutSample1.y, envBRDFLutSample1.x, power3);
                            float product94 = sum94 * sum94;
                            float sum113 = min(abs(dotProduct18) * 2.0, 1.0) * 0.5 + 0.5;
                            float value93 = max(product94 * g_PMREMSettings.x + g_PMREMSettings.y, 0.0);
                            float4 pMREMSample1 = g_PMREM.SampleLevel(g_PMREMSml_shared,
                                saturate(gBufferChannel0Sample.y * 1.35) * (sum93.zxy - sum * value) + direction.zxy,
                                sum113 * value93);
                            float3 value94 = 0.0 >= g_PMREMSettings.z ? exp2(pMREMSample1.w * 9.0)
                                * (pMREMSample1.xyz * pMREMSample1.xyz) * 0.125 : pMREMSample1.xyz;
                            float product101 = value56 * value56;
                            float value95 = condition11 ? product101 : value56;
                            float product102 = product94 * product94;
                            float factor15 = saturate(value95
                                + pow(value95 + abs(dotProduct18), exp2(product102 * -16.0 - 1.0)) - 1.0);
                            float factor18 = saturate(envBRDFLutSample1.z - value89);

                            value99 = min(power3 * 50.0, 1.0);
                            condition28 = value49 == (TransmissionType == 1 ? 1 : 2);

                            float3 product110 = value48 * (min(value85 * 1.5, 1.0) * value84);

                            if (TransmissionType == 2)
                            {
                                product110 *= value86 * (value84 - 1.0) + 1.0;
                            }

                            value103 = condition16 ? 0.0 : 1.0;

                            float blended16, dotProduct21, sum101, sum110, dotProduct22, dotProduct23, sum102, sum103,
                                sum111, sum112;
                            float2 sum96;
                            float4 shGrid3DSample2;

                            if (ShGridQuality != 3)
                            {
                                sum96 = ratio.xz * g_shGridSize.zw - g_shGridSize.xy;
                                shGrid3DSample2 = g_shGrid3D.SampleLevel(g_SH3DSml_shared, float3(sum96, 0.8125), 0.0);

                                bool2 condition25 = sum96 < 0.0;
                                bool condition26 = condition25.y || condition25.x;
                                bool2 condition27 = 1.0 < sum96;

                                blended16 = lerp(saturate((ratio.y - shGrid3DSample2.w) * g_shGridFade), 1.0,
                                    condition26 || condition27.y || condition27.x ? 1.0 : 0.0);

                                if (ShGridQuality <= 1)
                                {
                                    dotProduct21 = dot(g_sh9[0], float4(1.0, direction));
                                    dotProduct22 = dot(g_sh9[1], float4(1.0, direction));
                                    dotProduct23 = dot(g_sh9[2], float4(1.0, direction));

                                    float4 blended18 = lerp(g_shGrid3D.SampleLevel(g_SH3DSml_shared,
                                        float3(sum96, 0.0625), 0.0), g_sh9[0], blended16);
                                    float4 blended19 = lerp(g_shGrid3D.SampleLevel(g_SH3DSml_shared,
                                        float3(sum96, 0.1875), 0.0), g_sh9[1], blended16);
                                    float4 blended20 = lerp(g_shGrid3D.SampleLevel(g_SH3DSml_shared,
                                        float3(sum96, 0.3125), 0.0), g_sh9[2], blended16);
                                    float dotProduct27 = dot(blended18.yzw, direction);
                                    float dotProduct28 = dot(blended19.yzw, direction);
                                    float dotProduct29 = dot(blended20.yzw, direction);

                                    sum101 = dotProduct27 + blended18.x;
                                    sum102 = dotProduct28 + blended19.x;
                                    sum103 = dotProduct29 + blended20.x;
                                    sum110 = blended18.x - dotProduct27;
                                    sum111 = blended19.x - dotProduct28;
                                    sum112 = blended20.x - dotProduct29;
                                }
                            }

                            float sum98, sum104, sum99, sum100, sum106;
                            float3 product97;
                            float4 product95;

                            if (ShGridQuality == 0 || ShGridQuality == 3)
                            {
                                product95 = direction.xyyz * direction.zxyy;

                                float sum97 = direction.z * direction.z - direction.x * direction.x;
                                float3 product96 = g_sh9[6].xyz * sum97;

                                sum98 = product96.x + dot(g_sh9[3], product95);
                                sum99 = product96.y + dot(g_sh9[4], product95);
                                sum100 = product96.z + dot(g_sh9[5], product95);

                                if (ShGridQuality == 0)
                                {
                                    product97 = lerp(shGrid3DSample2.xyz, g_sh9[6].xyz, blended16) * sum97;
                                    sum104 = product97.x + dot(lerp(g_shGrid3D.SampleLevel(g_SH3DSml_shared,
                                        float3(sum96, 0.4375), 0.0), g_sh9[3], blended16), product95);
                                    sum106 = product97.z + dot(lerp(g_shGrid3D.SampleLevel(g_SH3DSml_shared,
                                        float3(sum96, 0.6875), 0.0), g_sh9[5], blended16), product95);
                                    dotProduct21 += sum98;
                                    dotProduct22 += sum99;
                                    dotProduct23 += sum100;
                                }
                            }

                            float blended17;
                            float4 shGrid3DSample3;

                            if (ShGridQuality == 0 || ShGridQuality == 2)
                            {
                                shGrid3DSample3 = g_shGrid3D.SampleLevel(g_SH3DSml_shared,
                                    float3(sum96, ShGridQuality == 0 ? 0.5625 : 0.9375), 0.0);

                                if (ShGridQuality == 2)
                                {
                                    blended17 = lerp(dot(shGrid3DSample3, float4(1.0, direction)), 1.0, blended16);
                                }
                            }

                            float sum107, sum108, sum109;

                            if (ShGridQuality >= 2)
                            {
                                float dotProduct24 = dot(g_sh9[0].yzw, direction);
                                float dotProduct25 = dot(g_sh9[1].yzw, direction);
                                float dotProduct26 = dot(g_sh9[2].yzw, direction);

                                sum101 = dotProduct24 + g_sh9[0].x;
                                sum102 = dotProduct25 + g_sh9[1].x;
                                sum103 = dotProduct26 + g_sh9[2].x;
                                sum107 = g_sh9[0].x - dotProduct24;
                                sum108 = g_sh9[1].x - dotProduct25;
                                sum109 = g_sh9[2].x - dotProduct26;
                            }
                            else if (ShGridQuality == 0)
                            {
                                sum101 += sum104;
                            }

                            if (ShGridQuality == 3)
                            {
                                sum101 += sum98;
                            }
                            else if (ShGridQuality == 0)
                            {
                                sum103 += sum106;
                            }

                            if (ShGridQuality == 3)
                            {
                                sum103 += sum100;
                            }

                            float value90 = max(sum101, 0.0001);
                            float value92 = max(sum103, 0.0001);
                            float product98 = value56 * value90;
                            float product100 = value56 * value92;

                            if (ShGridQuality == 2)
                            {
                                product98 *= blended17;
                                product100 *= blended17;
                            }

                            float product107 = power.x * product98;
                            float product109 = power.z * product100;
                            float sum105;

                            if (ShGridQuality == 0)
                            {
                                sum105 = product97.y + dot(lerp(shGrid3DSample3, g_sh9[4], blended16), product95);
                                sum102 += sum105;
                            }
                            else if (ShGridQuality == 3)
                            {
                                sum102 += sum99;
                            }

                            float value91 = max(sum102, 0.0001);
                            float product99 = value56 * value91;

                            if (ShGridQuality == 2)
                            {
                                product99 *= blended17;
                            }

                            float product108 = power.y * product99;

                            if (ShGridQuality == 0)
                            {
                                sum110 += sum104;
                            }
                            else if (ShGridQuality == 3)
                            {
                                sum110 = sum98 + sum107;
                            }

                            if (ShGridQuality == 0)
                            {
                                sum111 += sum105;
                            }
                            else if (ShGridQuality == 3)
                            {
                                sum111 = sum99 + sum108;
                            }

                            if (ShGridQuality == 0)
                            {
                                sum112 += sum106;
                            }
                            else if (ShGridQuality == 3)
                            {
                                sum112 = sum100 + sum109;
                            }

                            float value100;

                            if (ShGridQuality != 2)
                            {
                                value100 = max(sum110, 0.0001);
                            }
                            else
                            {
                                value100 = blended17 * max(sum107, 0.0001);
                            }

                            float value101;

                            if (ShGridQuality != 2)
                            {
                                value101 = max(sum111, 0.0001);
                            }
                            else
                            {
                                value101 = blended17 * max(sum108, 0.0001);
                            }

                            float value102;

                            if (ShGridQuality != 2)
                            {
                                value102 = max(sum112, 0.0001);
                            }
                            else
                            {
                                value102 = blended17 * max(sum109, 0.0001);
                            }

                            float value96;

                            if (ShGridQuality <= 1)
                            {
                                blended17 = min(value90 / max(dotProduct21, 0.0001), 1.0);
                                value96 = min(value91 / max(dotProduct22, 0.0001), 1.0);
                            }
                            else if (ShGridQuality == 2)
                            {
                                value96 = blended17;
                            }

                            float value97;

                            if (ShGridQuality <= 1)
                            {
                                value97 = min(value92 / max(dotProduct23, 0.0001), 1.0);
                            }
                            else if (ShGridQuality == 2)
                            {
                                value97 = blended17;
                            }

                            float product103, product104, product105;

                            if (ShGridQuality != 3)
                            {
                                product103 = value94.x * blended17;
                                product104 = value94.y * value96;
                                product105 = value94.z * value97;
                            }
                            else
                            {
                                product103 = value94.x;
                                product104 = value94.y;
                                product105 = value94.z;
                            }

                            float sum114;

                            if (g_enableSSR)
                            {
                                float value98 = min(pow(1.0 - gBufferChannel0Sample.y, 2.27) * 7.6625, 1.0);
                                float4 sSRMapSample1 = tex2Dlod(g_SSRtextureSmlSampler,
                                    float4(min(product, g_DRRParams.xy - g_DRRParams.zw), 0.0, value98
                                    * g_SSRparams.y));
                                float factor16 = saturate(sSRMapSample1.w / (sSRMapSample1.w + 0.033333335));
                                float product106 = factor16 * factor16;

                                sum114 = product106 * product106 * 1.13 - value98
                                    * min(abs(dotProduct18) * abs(dotProduct18), 1.0);

                                float factor17 = saturate(sum114);
                                float3 blended21;

                                if (ShGridQuality == 3)
                                {
                                    blended21 = lerp(value94, sSRMapSample1.xyz, factor17);
                                }
                                else
                                {
                                    product103 += factor17 * (sSRMapSample1.x - value94.x * blended17);
                                }

                                if (ShGridQuality == 3)
                                {
                                    product103 = blended21.x;
                                }
                                else
                                {
                                    product104 += factor17 * (sSRMapSample1.y - value94.y * value96);
                                }

                                if (ShGridQuality == 3)
                                {
                                    product104 = blended21.y;
                                }
                                else
                                {
                                    product105 += factor17 * (sSRMapSample1.z - value94.z * value97);
                                }

                                if (ShGridQuality == 3)
                                {
                                    product105 = blended21.z;
                                }
                            }
                            else
                            {
                                sum114 = 0.0;
                            }

                            float blended22 = lerp(blended15, min(blended15, 0.045), (1.0 - sum114)
                                * (condition23 ? 1.0 : 0.0));
                            float product146 = blended22
                                * (sum95.x * (factor15 * (product103 - product98 * power.x) + product107));

                            sum154 = (product107 * factor18
                                + (condition23 ? (condition28 ? product101 * (product110.x * value100) : 0.0) : 0.0))
                                * value103 + value99 * product146;

                            float product147 = blended22
                                * (sum95.y * (factor15 * (product104 - product99 * power.y) + product108));

                            sum155 = (product108 * factor18
                                + (condition23 ? (condition28 ? product101 * (product110.y * value101) : 0.0) : 0.0))
                                * value103 + value99 * product147;

                            float product148 = blended22
                                * (sum95.z * (factor15 * (product105 - product100 * power.z) + product109));

                            sum156 = (product109 * factor18
                                + (condition23 ? (condition28 ? product101 * (product110.z * value102) : 0.0) : 0.0))
                                * value103 + value99 * product148;
                        }

                        if (!EnableShadows)
                        {
                            if (0.0 < value53)
                            {
                                float product163, value148;
                                float2 product162;
                                float3 sum165, product203;

                                if (!CustomShadingModel)
                                {
                                    bool condition35 = g_lightingQuality >= 2;
                                    float sum157 = sum94 * sum94 + max(0.3 - abs(gBufferChannel0Sample.y) * 1.3, 0.0);
                                    float value135 = max(sum157, 0.01597927);
                                    float factor28 = saturate(value135 * value135 + g_sunAngularSize * 0.33333334);
                                    float product149 = factor28 * factor28;
                                    float sum158 = (factor14 * product149 - factor14) * factor14 + 1.0;
                                    float ratio17 = product149 / (sum158 * sum158 * 3.1415925);
                                    float product150 = factor28 * 0.5;
                                    float sum159 = 1.0 - factor28 * 0.5;
                                    float value136 = condition35 ? 0.25 / max(abs(dotProduct18), factor13) : 0.25
                                        / ((abs(dotProduct18) * sum159 + product150) * (factor13 * sum159 + product150)
                                        + 1.1755e-38);
                                    float value137 = exp2(dotProduct20 * (dotProduct20 * -5.55473 - 6.98316));
                                    float3 value138 = condition35 ? sum95 * lerp(power3, 1.0, value137)
                                        : (1.0 - power3 * sum95) * value137 + power3 * sum95;
                                    float sum160 = sum157 * (dotProduct20 * dotProduct20) * 2.5 - 1.0;
                                    float value139 = exp2(abs(dotProduct18) * (abs(dotProduct18) * -5.55473 - 6.98316));
                                    float value140 = exp2(factor13 * (factor13 * -5.55473 - 6.98316));
                                    float product151 = (condition35 ? 0.3183099 : (sum160 * value140 + 1.0)
                                        * (sum160 * value139 + 1.0) * 0.3183099) * (1.0 - value89);
                                    float value147;
                                    float2 value146;

                                    if (condition23)
                                    {
                                        float factor29 = saturate(dot(direction5, g_sunLight.m_dir));
                                        float3 product152 = (value86
                                            * (value84 * (condition12 ? 1.0 : condition11
                                            ? speedTreePropertyAtlasSample1.xyz : 0.0) - 1.0) + 1.0) * value84;
                                        float3 product153 = value48 * product152;
                                        float product155, sum162, value141;
                                        float3 product159;

                                        if (TransmissionType == 2)
                                        {
                                            float sum161 = (1.0 - value48) * 0.2 + 0.8;
                                            float product154 = sum161 * sum161;

                                            product155 = product154 * product154;
                                            sum162 = (factor29 * product155 - factor29) * factor29 + 1.0;

                                            float sum163 = dotProduct19 * 0.5 + 0.5;
                                            float3 sum164 = 1.0 - product152 * value48;
                                            float3 product157 = sum164 * 4.0;

                                            product159 = (factor13 * sum164 + product153)
                                                * (min(sum163 * sum163 + 0.75, 1.0) * product157 - product157 + 1.0);
                                        }
                                        else
                                        {
                                            value141 = factor29 * factor29;
                                        }

                                        if (TransmissionType == 2)
                                        {
                                            value141 = product155 / (sum162 * sum162 * 3.1415925);
                                        }

                                        float3 product156 = saturate(-dotProduct19) * (value141 * product153);
                                        float value143;

                                        if (TransmissionType == 1)
                                        {
                                            value143 = lerp(value48, 1.0, factor13);
                                        }
                                        else
                                        {
                                            value143 = product159.x;
                                        }

                                        float product161 = value85 * (value143 - factor13);
                                        float value142;
                                        float3 product158, product160;

                                        if (TransmissionType == 1)
                                        {
                                            product158 = product156 * 0.47746485;
                                            product160 = product152 * 0.3183099;
                                            value142 = product158.z;
                                        }
                                        else
                                        {
                                            value142 = product156.x;
                                        }

                                        float value144;

                                        if (TransmissionType == 1)
                                        {
                                            value144 = product160.z;
                                        }
                                        else
                                        {
                                            value144 = 0.3183099;
                                        }

                                        float2 value145;

                                        if (TransmissionType == 1)
                                        {
                                            value145 = product160.xy * (product161 + product158.xy);
                                        }
                                        else
                                        {
                                            value145 = (value85 * (product159.zy - factor13) + product156.zy)
                                                * 0.3183099;
                                        }

                                        value147 = condition28 ? value144 * (product161 + value142) : 0.0;
                                        value146 = condition28 ? value145 : 0.0;
                                    }
                                    else
                                    {
                                        value147 = 0.0;
                                        value146 = 0.0;
                                    }

                                    sum165 = factor13 * product151 * power * value103 + factor13
                                        * (value99 * (ratio17 * value136) * value138);
                                    product162 = value146 * value103;
                                    product163 = value147 * value103;

                                    if (TransmissionType == 1)
                                    {
                                        value148 = product162.x;
                                    }
                                    else
                                    {
                                        value148 = product163;
                                        product163 = product162.x;
                                    }
                                }
                                else
                                {
                                    float3 value176;

                                    if (condition29)
                                    {
                                        float value149 = max(1.0 - gBufferChannel0Sample.y * gBufferChannel0Sample.y,
                                            0.003921569);
                                        float sum166 = 1.5707963 - abs(dotProduct18) * 0.156583;
                                        float value150 = sqrt(1.0 - abs(dotProduct18));
                                        float sum167 = 1.5707963
                                            - (dotProduct18 >= 0.0 ? sum166 * value150 : 3.1415925 - sum166 * value150);
                                        float sum168 = 1.5707963 - abs(dotProduct19) * 0.156583;
                                        float sum169 = 1.0 - abs(dotProduct19);
                                        float value151 = sqrt(sum169);
                                        float product164 = sum168 * value151;
                                        float value152 = cos(abs(sum167
                                            - (1.5707963 - (dotProduct19 >= 0.0 ? product164 : 3.1415925 - sum168
                                            * value151))) * 0.5);
                                        float3 sum170 = -dotProduct19 * direction - g_sunLight.m_dir.yzx;
                                        float3 sum171 = direction5.yzx - dotProduct18 * direction;
                                        float product165 = dot(sum170.zxy, sum171.zxy)
                                            * rsqrt(dot(sum170.zxy, sum170.zxy) * dot(sum171.zxy, sum171.zxy) + 0.0001);
                                        float3 sum172 = product165 * float3(0.5, -3.65, 17.0)
                                            + float3(0.5, -3.98, -16.78);
                                        float2 ratio18 = float2(1.19, 0.8) / value152;
                                        float product166 = value149 * value149;
                                        float3 product167 = product166 * float3(0.5, 1.2533141, 5.0132565);
                                        float sum173 = product166 * 2.0;
                                        float2 sum174 = dotProduct18 + dotProduct19 + float2(-0.035, -0.14);
                                        float2 product168 = sum174 * sum174 * -0.5;
                                        float product169 = product167.x * product167.x;
                                        float ratio19 = 1.0 / (value152 * 0.36 + ratio18.x);
                                        float product170 = (ratio19 * (0.6 - product165 * 0.8) + 1.0)
                                            * sqrt(saturate(sum172.x));
                                        float sum175 = 1.0 - value152 * sqrt(max(1.0 - product170 * product170, 0.0));
                                        float product171 = sum175 * sum175;
                                        float sum176 = 1.0 - (sum175 * (product171 * product171) * 0.9534794
                                            + 0.04652057);
                                        float product172 = ratio19 * product170;
                                        float3 value153 = exp2(product1
                                            * (sqrt(1.0 - product172 * product172) * 0.5 / value152));
                                        float2 value154 = exp2(sum172.yz * 1.442695);
                                        float product173 = sum176 * sum176
                                            * (exp2(product168.x / product169 * 1.442695) / product167.y * value154.x);
                                        float ratio20 = exp2(product168.y / (sum173 * sum173) * 1.442695)
                                            / product167.z;
                                        float sum177 = 1.0 - value152 * 0.5;
                                        float product174 = sum177 * sum177;
                                        float sum178 = sum177 * (product174 * product174) * 0.9534794 + 0.04652057;
                                        float sum179 = 1.0 - sum178;
                                        float product175 = sum179 * sum179;
                                        float3 sum180 = product173 * value153 + exp2(product1 * ratio18.y)
                                            * (sum178 * product175 * (value154.y * ratio20));
                                        float sum181 = dot(normalize(sum171.zxy), -g_sunLight.m_dir) + 1.0;

                                        value53 *= saturate(value56 * 2.0 + abs(dotProduct19) - 1.0);
                                        value176 = -min(-(value104
                                            * (power3 * (lerp(saturate(sum181 * 0.25), sum169, 0.33) * 0.3183099))
                                            + sum180), 0.0);
                                    }
                                    else
                                    {
                                        bool condition36 = g_lightingQuality >= 2;
                                        float sum182 = 1.0 - gBufferChannel0Sample.y * gBufferChannel0Sample.y;
                                        float sum183 = sum182 * sum182
                                            + max(0.3 - abs(gBufferChannel0Sample.y) * 1.3, 0.0);
                                        float value155 = min(power3 * power3 * 3.2, 1.0);
                                        float3 sum184 = value155 * (power / (value83 + 0.004) - 1.0) + 1.0;
                                        float value156 = max(sum183, 0.01597927);
                                        float factor30 = saturate(value156 * value156 + g_sunAngularSize * 0.33333334);
                                        float product176 = factor30 * factor30;
                                        float sum185 = (factor14 * product176 - factor14) * factor14 + 1.0;
                                        float ratio21 = product176 / (sum185 * sum185 * 3.1415925);
                                        float product177 = factor30 * 0.5;
                                        float sum186 = 1.0 - factor30 * 0.5;
                                        float value157 = condition36 ? 0.25 / max(abs(dotProduct18), factor13) : 0.25
                                            / ((abs(dotProduct18) * sum186 + product177)
                                            * (factor13 * sum186 + product177) + 1.1755e-38);
                                        float value158 = exp2(dotProduct20 * (dotProduct20 * -5.55473 - 6.98316));
                                        float3 product178 = sum184 * lerp(power3, 1.0, value158);
                                        bool4 condition37 = value88 == float4(2.0, 3.0, 4.0, 5.0);
                                        float value159 = max(1.0 - sum183 * sum183, 0.001);
                                        float sum187 = 1.0001 - factor14 * factor14;
                                        float product179 = sum187 * sum187;
                                        float product180 = -(factor14 * factor14 / sum187) / value159 * 1.442695;
                                        float blended34 = lerp(ratio21, (exp2(product180) * 4.0 / product179 + 1.0)
                                            / (value159 * 4.0 + 1.0), value48);
                                        float sum188 = abs(dotProduct18) + factor13;
                                        float3 value160 = condition37.x
                                            ? lerp(lerp(power3, power, power3), 1.0, value158) : condition36
                                            ? product178 : (1.0 - power3 * sum184) * value158 + power3 * sum184;
                                        float sum189 = sum183 * (dotProduct20 * dotProduct20) * 2.5 - 1.0;
                                        float product181 = abs(dotProduct18) * (abs(dotProduct18) * -5.55473 - 6.98316);
                                        float product182 = factor13 * (factor13 * -5.55473 - 6.98316);
                                        float value161 = condition36 ? 0.3183099 : (sum189 * exp2(product182) + 1.0)
                                            * (sum189 * exp2(product181) + 1.0) * 0.3183099;
                                        float sum190 = 1.0 - (condition37.x ? power3 : value155);
                                        float product183 = value161 * sum190;
                                        float product184 = (condition37.x
                                            ? lerp(value157, 1.0 / ((sum188 - factor13 * abs(dotProduct18)) * 4.0),
                                            value48) : value157) * (condition37.x ? blended34 : ratio21);
                                        float value162 = min(power3 * 50.0, 1.0);
                                        float value169;
                                        float2 value168;

                                        if (condition23)
                                        {
                                            float factor31 = saturate(dot(direction5, g_sunLight.m_dir));
                                            float3 product185 = (value86
                                                * (value84 * (condition12 ? 1.0 : condition11
                                                ? speedTreePropertyAtlasSample1.xyz : 0.0) - 1.0) + 1.0) * value84;
                                            float3 product186 = value48 * product185;
                                            bool condition38 = value49 == (TransmissionType == 1 ? 1 : 2);
                                            float product188, sum192, value163;
                                            float3 product191;

                                            if (TransmissionType == 2)
                                            {
                                                float sum191 = (1.0 - value48) * 0.2 + 0.8;
                                                float product187 = sum191 * sum191;

                                                product188 = product187 * product187;
                                                sum192 = (factor31 * product188 - factor31) * factor31 + 1.0;

                                                float sum193 = dotProduct19 * 0.5 + 0.5;
                                                float3 sum194 = 1.0 - product185 * value48;
                                                float3 product190 = sum194 * 4.0;

                                                product191 = (factor13 * sum194 + product186)
                                                    * (min(sum193 * sum193 + 0.75, 1.0) * product190 - product190
                                                    + 1.0);
                                            }
                                            else
                                            {
                                                value163 = factor31 * factor31;
                                            }

                                            if (TransmissionType == 2)
                                            {
                                                value163 = product188 / (sum192 * sum192 * 3.1415925);
                                            }

                                            float3 product189 = saturate(-dotProduct19) * (value163 * product186);
                                            float value165;

                                            if (TransmissionType == 1)
                                            {
                                                value165 = lerp(value48, 1.0, factor13);
                                            }
                                            else
                                            {
                                                value165 = product191.x;
                                            }

                                            float product194 = value85 * (value165 - factor13);
                                            float value164;
                                            float3 product192, product193;

                                            if (TransmissionType == 1)
                                            {
                                                product192 = product189 * 0.47746485;
                                                product193 = product185 * 0.3183099;
                                                value164 = product192.z;
                                            }
                                            else
                                            {
                                                value164 = product189.x;
                                            }

                                            float value166;

                                            if (TransmissionType == 1)
                                            {
                                                value166 = product193.z;
                                            }
                                            else
                                            {
                                                value166 = 0.3183099;
                                            }

                                            float2 value167;

                                            if (TransmissionType == 1)
                                            {
                                                value167 = product193.xy * (product194 + product192.xy);
                                            }
                                            else
                                            {
                                                value167 = (value85 * (product191.zy - factor13) + product189.zy)
                                                    * 0.3183099;
                                            }

                                            value169 = condition38 ? value166 * (product194 + value164) : 0.0;
                                            value168 = condition38 ? value167 : 0.0;
                                        }
                                        else
                                        {
                                            value169 = 0.0;
                                            value168 = 0.0;
                                        }

                                        float3 value172;

                                        if ((condition37.z || condition37.y) && 0.01 < factor21)
                                        {
                                            float sum195 = factor13 + 0.00001;
                                            float value170 = min(abs(dotProduct18) + 0.00001, 1.0);
                                            float value171 = min(factor14 + 0.00001, 1.0);
                                            float sum196 = 1.0 - value171 * value171;
                                            float product195 = pow(sum196, 0.625) * 1.625
                                                * (1.0 / ((value170 + dotProduct19 - dotProduct19 * value170) * 4.0));
                                            float product196 = value170 * g_pbrParams.mossGrassSheenFactor;
                                            float sum197 = 1.0 - saturate(dotProduct20 + 0.00001);
                                            float product197 = sum197 * sum197;
                                            float product198 = product197 * product197;

                                            value172 = factor21 * (product195 * g_pbrParams.mossDirectMult
                                                + (condition37.z ? product196 : sum197 * product198 / sum195)
                                                * g_pbrParams.mossSheenFactor - value161 * sum190) + product183;
                                        }
                                        else
                                        {
                                            value172 = product183;
                                        }

                                        if (0.01 < factor23 && condition37.w)
                                        {
                                            float value173 = min(abs(dotProduct18) + 0.00001, 1.0);
                                            float dotProduct43 = dot(direction5, -g_sunLight.m_dir);
                                            float sum198 = 1.0 / (rsqrt(1.0 - dotProduct43 * dotProduct43)
                                                * (1.0 - dotProduct43) * 1.0050251 + 1.0) + 1.0;
                                            float sum199 = -dotProduct43 * -0.634 + 1.0;
                                            float ratio22 = 0.59804404 / max(sum199 * sum199, 1e-37);
                                            float product199 = (value173 * 2.0 + 1.0) * (dotProduct19 * 2.0 + 1.0);
                                            float product200 = (ratio22 * sum198 + product199
                                                / ((value173 * 0.14142129 + 1.0) * (dotProduct19 * 0.14142129 + 1.0))
                                                - 1.0) * 0.995;
                                            float sum200 = dotProduct19 + value173;

                                            value172 = lerp(value172, product200 / (sum200 + 0.00001)
                                                * g_pbrParams.snowDirectMult * 0.079577476, factor23
                                                * (1.0 - (dotProduct43 * 0.5 + 0.5)));
                                        }

                                        float value174 = condition16 ? 0.0 : 1.0;
                                        float3 sum201 = power * max(factor13 * value172, 0.0) * value174 + factor13
                                            * (value162 * product184 * value160);
                                        float2 product201 = value168 * value174;
                                        float product202 = value169 * value174;
                                        float value175;

                                        if (TransmissionType == 1)
                                        {
                                            value175 = product201.x;
                                        }
                                        else
                                        {
                                            value175 = product202;
                                            product202 = product201.x;
                                        }

                                        value176 = float3(value175 + sum201.x, product201.y + sum201.y, product202
                                            + sum201.z);
                                    }

                                    product203 = product93 * value176 * value53;
                                    sum155 += product203.y;
                                }

                                if (!CustomShadingModel)
                                {
                                    sum155 += product93.y * (product162.y + sum165.y) * value53;
                                }
                                else
                                {
                                    sum154 += product203.x;
                                }

                                if (!CustomShadingModel)
                                {
                                    sum154 += product93.x * (value148 + sum165.x) * value53;
                                }
                                else
                                {
                                    sum156 += product203.z;
                                }

                                if (!CustomShadingModel)
                                {
                                    sum156 += product93.z * (product163 + sum165.z) * value53;
                                }
                            }
                        }
                        else if (0.0 < value57)
                        {
                            float product218, value190;
                            float2 product217;
                            float3 sum210, product258;

                            if (!CustomShadingModel)
                            {
                                bool condition39 = g_lightingQuality >= 2;
                                float sum202 = sum94 * sum94 + max(0.3 - abs(gBufferChannel0Sample.y) * 1.3, 0.0);
                                float value177 = max(sum202, 0.01597927);
                                float factor32 = saturate(value177 * value177 + g_sunAngularSize * 0.33333334);
                                float product204 = factor32 * factor32;
                                float sum203 = (factor14 * product204 - factor14) * factor14 + 1.0;
                                float ratio23 = product204 / (sum203 * sum203 * 3.1415925);
                                float product205 = factor32 * 0.5;
                                float sum204 = 1.0 - factor32 * 0.5;
                                float value178 = condition39 ? 0.25 / max(abs(dotProduct18), factor13) : 0.25
                                    / ((abs(dotProduct18) * sum204 + product205) * (factor13 * sum204 + product205)
                                    + 1.1755e-38);
                                float value179 = exp2(dotProduct20 * (dotProduct20 * -5.55473 - 6.98316));
                                float3 value180 = condition39 ? sum95 * lerp(power3, 1.0, value179)
                                    : (1.0 - power3 * sum95) * value179 + power3 * sum95;
                                float sum205 = sum202 * (dotProduct20 * dotProduct20) * 2.5 - 1.0;
                                float value181 = exp2(abs(dotProduct18) * (abs(dotProduct18) * -5.55473 - 6.98316));
                                float value182 = exp2(factor13 * (factor13 * -5.55473 - 6.98316));
                                float product206 = (condition39 ? 0.3183099 : (sum205 * value182 + 1.0)
                                    * (sum205 * value181 + 1.0) * 0.3183099) * (1.0 - value89);
                                float value189;
                                float2 value188;

                                if (condition23)
                                {
                                    float factor33 = saturate(dot(direction5, g_sunLight.m_dir));
                                    float3 product207 = (value86
                                        * (value84 * (condition12 ? 1.0 : condition11
                                        ? speedTreePropertyAtlasSample2.xyz : 0.0) - 1.0) + 1.0) * value84;
                                    float3 product208 = value48 * product207;
                                    float product210, sum207, value183;
                                    float3 product214;

                                    if (TransmissionType == 2)
                                    {
                                        float sum206 = (1.0 - value48) * 0.2 + 0.8;
                                        float product209 = sum206 * sum206;

                                        product210 = product209 * product209;
                                        sum207 = (factor33 * product210 - factor33) * factor33 + 1.0;

                                        float sum208 = dotProduct19 * 0.5 + 0.5;
                                        float3 sum209 = 1.0 - product207 * value48;
                                        float3 product212 = sum209 * 4.0;

                                        product214 = (factor13 * sum209 + product208)
                                            * (min(sum208 * sum208 + 0.75, 1.0) * product212 - product212 + 1.0);
                                    }
                                    else
                                    {
                                        value183 = factor33 * factor33;
                                    }

                                    if (TransmissionType == 2)
                                    {
                                        value183 = product210 / (sum207 * sum207 * 3.1415925);
                                    }

                                    float3 product211 = saturate(-dotProduct19) * (value183 * product208);
                                    float value185;

                                    if (TransmissionType == 1)
                                    {
                                        value185 = lerp(value48, 1.0, factor13);
                                    }
                                    else
                                    {
                                        value185 = product214.x;
                                    }

                                    float product216 = value85 * (value185 - factor13);
                                    float value184;
                                    float3 product213, product215;

                                    if (TransmissionType == 1)
                                    {
                                        product213 = product211 * 0.47746485;
                                        product215 = product207 * 0.3183099;
                                        value184 = product213.z;
                                    }
                                    else
                                    {
                                        value184 = product211.x;
                                    }

                                    float value186;

                                    if (TransmissionType == 1)
                                    {
                                        value186 = product215.z;
                                    }
                                    else
                                    {
                                        value186 = 0.3183099;
                                    }

                                    float2 value187;

                                    if (TransmissionType == 1)
                                    {
                                        value187 = product215.xy * (product216 + product213.xy);
                                    }
                                    else
                                    {
                                        value187 = (value85 * (product214.zy - factor13) + product211.zy) * 0.3183099;
                                    }

                                    value189 = condition28 ? value186 * (product216 + value184) : 0.0;
                                    value188 = condition28 ? value187 : 0.0;
                                }
                                else
                                {
                                    value189 = 0.0;
                                    value188 = 0.0;
                                }

                                sum210 = factor13 * product206 * power * value103 + factor13
                                    * (value99 * (ratio23 * value178) * value180);
                                product217 = value188 * value103;
                                product218 = value189 * value103;

                                if (TransmissionType == 1)
                                {
                                    value190 = product217.x;
                                }
                                else
                                {
                                    value190 = product218;
                                    product218 = product217.x;
                                }
                            }
                            else
                            {
                                float3 value218;

                                if (condition29)
                                {
                                    float value191 = max(1.0 - gBufferChannel0Sample.y * gBufferChannel0Sample.y,
                                        0.003921569);
                                    float sum211 = 1.5707963 - abs(dotProduct18) * 0.156583;
                                    float value192 = sqrt(1.0 - abs(dotProduct18));
                                    float sum212 = 1.5707963
                                        - (dotProduct18 >= 0.0 ? sum211 * value192 : 3.1415925 - sum211 * value192);
                                    float sum213 = 1.5707963 - abs(dotProduct19) * 0.156583;
                                    float sum214 = 1.0 - abs(dotProduct19);
                                    float value193 = sqrt(sum214);
                                    float product219 = sum213 * value193;
                                    float value194 = cos(abs(sum212
                                        - (1.5707963 - (dotProduct19 >= 0.0 ? product219 : 3.1415925 - sum213
                                        * value193))) * 0.5);
                                    float3 sum215 = -dotProduct19 * direction - g_sunLight.m_dir.yzx;
                                    float3 sum216 = direction5.yzx - dotProduct18 * direction;
                                    float product220 = dot(sum215.zxy, sum216.zxy)
                                        * rsqrt(dot(sum215.zxy, sum215.zxy) * dot(sum216.zxy, sum216.zxy) + 0.0001);
                                    float3 sum217 = product220 * float3(0.5, -3.65, 17.0) + float3(0.5, -3.98, -16.78);
                                    float2 ratio24 = float2(1.19, 0.8) / value194;
                                    float product221 = value191 * value191;
                                    float3 product222 = product221 * float3(0.5, 1.2533141, 5.0132565);
                                    float sum218 = product221 * 2.0;
                                    float2 sum219 = dotProduct18 + dotProduct19 + float2(-0.035, -0.14);
                                    float2 product223 = sum219 * sum219 * -0.5;
                                    float product224 = product222.x * product222.x;
                                    float ratio25 = 1.0 / (value194 * 0.36 + ratio24.x);
                                    float product225 = (ratio25 * (0.6 - product220 * 0.8) + 1.0)
                                        * sqrt(saturate(sum217.x));
                                    float sum220 = 1.0 - value194 * sqrt(max(1.0 - product225 * product225, 0.0));
                                    float product226 = sum220 * sum220;
                                    float sum221 = 1.0 - (sum220 * (product226 * product226) * 0.9534794 + 0.04652057);
                                    float product227 = ratio25 * product225;
                                    float3 value195 = exp2(product1
                                        * (sqrt(1.0 - product227 * product227) * 0.5 / value194));
                                    float2 value196 = exp2(sum217.yz * 1.442695);
                                    float product228 = sum221 * sum221
                                        * (exp2(product223.x / product224 * 1.442695) / product222.y * value196.x);
                                    float ratio26 = exp2(product223.y / (sum218 * sum218) * 1.442695) / product222.z;
                                    float sum222 = 1.0 - value194 * 0.5;
                                    float product229 = sum222 * sum222;
                                    float sum223 = sum222 * (product229 * product229) * 0.9534794 + 0.04652057;
                                    float sum224 = 1.0 - sum223;
                                    float product230 = sum224 * sum224;
                                    float3 sum225 = product228 * value195 + exp2(product1 * ratio24.y)
                                        * (sum223 * product230 * (value196.y * ratio26));
                                    float sum226 = dot(normalize(sum216.zxy), -g_sunLight.m_dir) + 1.0;

                                    value57 *= saturate(value56 * 2.0 + abs(dotProduct19) - 1.0);
                                    value218 = -min(-(value104
                                        * (power3 * (lerp(saturate(sum226 * 0.25), sum214, 0.33) * 0.3183099))
                                        + sum225), 0.0);
                                }
                                else
                                {
                                    bool condition40 = g_lightingQuality >= 2;
                                    float sum227 = 1.0 - gBufferChannel0Sample.y * gBufferChannel0Sample.y;
                                    float sum228 = sum227 * sum227 + max(0.3 - abs(gBufferChannel0Sample.y) * 1.3, 0.0);
                                    float value197 = min(power3 * power3 * 3.2, 1.0);
                                    float3 sum229 = value197 * (power / (value83 + 0.004) - 1.0) + 1.0;
                                    float value198 = max(sum228, 0.01597927);
                                    float factor34 = saturate(value198 * value198 + g_sunAngularSize * 0.33333334);
                                    float product231 = factor34 * factor34;
                                    float sum230 = (factor14 * product231 - factor14) * factor14 + 1.0;
                                    float ratio27 = product231 / (sum230 * sum230 * 3.1415925);
                                    float product232 = factor34 * 0.5;
                                    float sum231 = 1.0 - factor34 * 0.5;
                                    float value199 = condition40 ? 0.25 / max(abs(dotProduct18), factor13) : 0.25
                                        / ((abs(dotProduct18) * sum231 + product232) * (factor13 * sum231 + product232)
                                        + 1.1755e-38);
                                    float value200 = exp2(dotProduct20 * (dotProduct20 * -5.55473 - 6.98316));
                                    float3 product233 = sum229 * lerp(power3, 1.0, value200);
                                    bool4 condition41 = value88 == float4(2.0, 3.0, 4.0, 5.0);
                                    float value201 = max(1.0 - sum228 * sum228, 0.001);
                                    float sum232 = 1.0001 - factor14 * factor14;
                                    float product234 = sum232 * sum232;
                                    float product235 = -(factor14 * factor14 / sum232) / value201 * 1.442695;
                                    float blended35 = lerp(ratio27, (exp2(product235) * 4.0 / product234 + 1.0)
                                        / (value201 * 4.0 + 1.0), value48);
                                    float sum233 = abs(dotProduct18) + factor13;
                                    float3 value202 = condition41.x ? lerp(lerp(power3, power, power3), 1.0, value200)
                                        : condition40 ? product233 : (1.0 - power3 * sum229) * value200 + sum229
                                        * power3;
                                    float sum234 = sum228 * (dotProduct20 * dotProduct20) * 2.5 - 1.0;
                                    float product236 = abs(dotProduct18) * (abs(dotProduct18) * -5.55473 - 6.98316);
                                    float product237 = factor13 * (factor13 * -5.55473 - 6.98316);
                                    float value203 = condition40 ? 0.3183099 : (sum234 * exp2(product237) + 1.0)
                                        * (sum234 * exp2(product236) + 1.0) * 0.3183099;
                                    float sum235 = 1.0 - (condition41.x ? power3 : value197);
                                    float product238 = value203 * sum235;
                                    float product239 = (condition41.x
                                        ? lerp(value199, 1.0 / ((sum233 - factor13 * abs(dotProduct18)) * 4.0),
                                        value48) : value199) * (condition41.x ? blended35 : ratio27);
                                    float value204 = min(power3 * 50.0, 1.0);
                                    float value211;
                                    float2 value210;

                                    if (condition23)
                                    {
                                        float factor35 = saturate(dot(direction5, g_sunLight.m_dir));
                                        float3 product240 = (value86
                                            * (value84 * (condition12 ? 1.0 : condition11
                                            ? speedTreePropertyAtlasSample2.xyz : 0.0) - 1.0) + 1.0) * value84;
                                        float3 product241 = value48 * product240;
                                        bool condition42 = value49 == (TransmissionType == 1 ? 1 : 2);
                                        float product243, sum237, value205;
                                        float3 product246;

                                        if (TransmissionType == 2)
                                        {
                                            float sum236 = (1.0 - value48) * 0.2 + 0.8;
                                            float product242 = sum236 * sum236;

                                            product243 = product242 * product242;
                                            sum237 = (factor35 * product243 - factor35) * factor35 + 1.0;

                                            float sum238 = dotProduct19 * 0.5 + 0.5;
                                            float3 sum239 = 1.0 - product240 * value48;
                                            float3 product245 = sum239 * 4.0;

                                            product246 = (factor13 * sum239 + product241)
                                                * (min(sum238 * sum238 + 0.75, 1.0) * product245 - product245 + 1.0);
                                        }
                                        else
                                        {
                                            value205 = factor35 * factor35;
                                        }

                                        if (TransmissionType == 2)
                                        {
                                            value205 = product243 / (sum237 * sum237 * 3.1415925);
                                        }

                                        float3 product244 = saturate(-dotProduct19) * (value205 * product241);
                                        float value207;

                                        if (TransmissionType == 1)
                                        {
                                            value207 = lerp(value48, 1.0, factor13);
                                        }
                                        else
                                        {
                                            value207 = product246.x;
                                        }

                                        float product249 = value85 * (value207 - factor13);
                                        float value206;
                                        float3 product247, product248;

                                        if (TransmissionType == 1)
                                        {
                                            product247 = product244 * 0.47746485;
                                            product248 = product240 * 0.3183099;
                                            value206 = product247.z;
                                        }
                                        else
                                        {
                                            value206 = product244.x;
                                        }

                                        float value208;

                                        if (TransmissionType == 1)
                                        {
                                            value208 = product248.z;
                                        }
                                        else
                                        {
                                            value208 = 0.3183099;
                                        }

                                        float2 value209;

                                        if (TransmissionType == 1)
                                        {
                                            value209 = product248.xy * (product249 + product247.xy);
                                        }
                                        else
                                        {
                                            value209 = (value85 * (product246.zy - factor13) + product244.zy)
                                                * 0.3183099;
                                        }

                                        value211 = condition42 ? value208 * (product249 + value206) : 0.0;
                                        value210 = condition42 ? value209 : 0.0;
                                    }
                                    else
                                    {
                                        value211 = 0.0;
                                        value210 = 0.0;
                                    }

                                    float3 value214;

                                    if ((condition41.z || condition41.y) && 0.01 < factor21)
                                    {
                                        float sum240 = factor13 + 0.00001;
                                        float value212 = min(abs(dotProduct18) + 0.00001, 1.0);
                                        float value213 = min(factor14 + 0.00001, 1.0);
                                        float sum241 = 1.0 - value213 * value213;
                                        float product250 = pow(sum241, 0.625) * 1.625
                                            * (1.0 / ((value212 + dotProduct19 - dotProduct19 * value212) * 4.0));
                                        float product251 = value212 * g_pbrParams.mossGrassSheenFactor;
                                        float sum242 = 1.0 - saturate(dotProduct20 + 0.00001);
                                        float product252 = sum242 * sum242;
                                        float product253 = product252 * product252;

                                        value214 = factor21 * (product250 * g_pbrParams.mossDirectMult
                                            + (condition41.z ? product251 : sum242 * product253 / sum240)
                                            * g_pbrParams.mossSheenFactor - value203 * sum235) + product238;
                                    }
                                    else
                                    {
                                        value214 = product238;
                                    }

                                    if (0.01 < factor23 && condition41.w)
                                    {
                                        float value215 = min(abs(dotProduct18) + 0.00001, 1.0);
                                        float dotProduct44 = dot(direction5, -g_sunLight.m_dir);
                                        float sum243 = 1.0 / ((1.0 - dotProduct44)
                                            * rsqrt(1.0 - dotProduct44 * dotProduct44) * 1.0050251 + 1.0) + 1.0;
                                        float sum244 = -dotProduct44 * -0.634 + 1.0;
                                        float ratio28 = 0.59804404 / max(sum244 * sum244, 1e-37);
                                        float product254 = (value215 * 2.0 + 1.0) * (dotProduct19 * 2.0 + 1.0);
                                        float product255 = (ratio28 * sum243 + product254
                                            / ((value215 * 0.14142129 + 1.0) * (dotProduct19 * 0.14142129 + 1.0))
                                            - 1.0) * 0.995;
                                        float sum245 = dotProduct19 + value215;

                                        value214 = lerp(value214, product255 / (sum245 + 0.00001)
                                            * g_pbrParams.snowDirectMult * 0.079577476, factor23
                                            * (1.0 - (dotProduct44 * 0.5 + 0.5)));
                                    }

                                    float value216 = condition16 ? 0.0 : 1.0;
                                    float3 sum246 = max(factor13 * value214, 0.0) * power * value216 + factor13
                                        * (product239 * value204 * value202);
                                    float2 product256 = value210 * value216;
                                    float product257 = value211 * value216;
                                    float value217;

                                    if (TransmissionType == 1)
                                    {
                                        value217 = product256.x;
                                    }
                                    else
                                    {
                                        value217 = product257;
                                        product257 = product256.x;
                                    }

                                    value218 = float3(value217 + sum246.x, product256.y + sum246.y, product257
                                        + sum246.z);
                                }

                                product258 = product93 * value218 * value57;
                                sum155 += product258.y;
                            }

                            if (!CustomShadingModel)
                            {
                                sum155 += product93.y * (product217.y + sum210.y) * value57;
                            }
                            else
                            {
                                sum154 += product258.x;
                            }

                            if (!CustomShadingModel)
                            {
                                sum154 += product93.x * (value190 + sum210.x) * value57;
                            }
                            else
                            {
                                sum156 += product258.z;
                            }

                            if (!CustomShadingModel)
                            {
                                sum156 += product93.z * (product218 + sum210.z) * value57;
                            }
                        }
                    }
                    else
                    {
                        float3 direction8 = normalize(g_cameraPos.xyz - ratio);
                        float dotProduct45 = dot(-direction8.yzx, direction);
                        float3 sum247 = direction * -(dotProduct45 * 2.0) - direction8.yzx;
                        float dotProduct46 = dot(direction8.yzx, direction);
                        float sum248 = 1.0 - gBufferChannel0Sample.y * gBufferChannel0Sample.y;
                        float4 envBRDFLutSample3 = tex2Dlod(g_EnvBRDFLutSampler,
                            float4(float2(sum248, abs(dotProduct46)), 0.0, 0.0));
                        float product259 = sum248 * sum248;
                        float blended36 = lerp(envBRDFLutSample3.y, envBRDFLutSample3.x, power3);
                        float value219 = min(power3 * power3 * 3.2, 1.0);
                        float3 sum249 = value219 * (power / (value83 + 0.004) - 1.0) + 1.0;
                        float dotProduct47 = dot(g_sh9[0], float4(1.0, direction));
                        float dotProduct48 = dot(g_sh9[1], float4(1.0, direction));
                        float dotProduct49 = dot(g_sh9[2], float4(1.0, direction));
                        float sum252 = min(abs(dotProduct46) * 2.0, 1.0) * 0.5 + 0.5;
                        float value229 = max(product259 * g_PMREMSettings.x + g_PMREMSettings.y, 0.0);
                        float3 product264 = -sum * value;
                        float4 pMREMSample3 = g_PMREM.SampleLevel(g_PMREMSml_shared,
                            saturate(gBufferChannel0Sample.y * 1.35) * (product264 + sum247.zxy) + direction.zxy,
                            sum252 * value229);
                        bool condition46 = 0.0 >= g_PMREMSettings.z;
                        float3 value230 = condition46 ? exp2(pMREMSample3.w * 9.0)
                            * (pMREMSample3.xyz * pMREMSample3.xyz) * 0.125 : pMREMSample3.xyz;
                        float product265 = product259 * product259;
                        float factor36 = saturate(value56
                            + (pow(value56 + abs(dotProduct46), exp2(product265 * -16.0 - 1.0)) - 1.0));
                        float factor39 = saturate(envBRDFLutSample3.z - value219);
                        float value234 = min(power3 * 50.0, 1.0);
                        float sum253 = 1.0 - (1.0 - dotProduct45 * dotProduct45) * 0.56532305;
                        float3 value235 = sum253 >= 0.0 ? direction8 * -0.7518797 - direction.zxy
                            * (dotProduct45 * 0.7518797 + sqrt(sum253)) : 0.0;
                        float3 sum254 = product264 + ratio;
                        float3 sum255 = value235 * 2.0;
                        float3 direction9 = normalize(lerp(normalize(sum254
                            - (sum255 * dot(value235.yzx, -direction) + ratio)), direction.zxy, gBufferChannel2Sample.w
                            * 0.8));
                        float dotProduct53 = dot(value235, direction9);
                        float sum256 = 1.0 - (1.0 - dotProduct53 * dotProduct53) * 1.7689002;
                        float3 value236 = sum256 >= 0.0 ? value235 * 1.33 - direction9
                            * (dotProduct53 * 1.33 + sqrt(sum256)) : 0.0;
                        float sum257 = 1.0 - gBufferChannel0Sample.y;
                        float4 pMREMSample4 = g_PMREM.SampleLevel(g_PMREMSml_shared, value236, sum252
                            * max(sum257 * sum257 * g_PMREMSettings.x + g_PMREMSettings.y, 0.0));
                        float3 product273 = gBufferChannel0Sample.z
                            * pow(tex2Dlod(iceLUTMapSampler, float4(float2(sum58, 0.0), 0.0, 0.0)).xyz,
                            g_gammaCorrection.x);
                        float3 product274 = product273
                            * (condition46 ? exp2(pMREMSample4.w * 9.0) * (pMREMSample4.xyz * pMREMSample4.xyz) * 0.125
                            : pMREMSample4.xyz);
                        float dotProduct54 = dot(g_sunLight.m_dir.yzx, direction);
                        float sum258 = 1.0 - (1.0 - dotProduct54 * dotProduct54) * 0.56532305;
                        float sum259 = dotProduct54 * 0.7518797 + sqrt(sum258);
                        float dotProduct55 = dot(-direction.zxy,
                            normalize(value236 + (sum258 >= 0.0 ? g_sunLight.m_dir * 0.7518797 - direction.zxy * sum259
                            : 0.0)));
                        float value237 = max(gBufferChannel0Sample.y * (0.424 - product273.x * 0.281), 0.01597927);
                        float product275 = value237 * value237;
                        float product276 = product275 * product275;
                        float sum260 = (dotProduct55 * product276 - dotProduct55) * dotProduct55 + 1.0;
                        float product277 = sum260 * sum260 * 3.1415925;
                        float3 value238 = max(dotProduct54 * (product276 / product277) * g_HDRParams.y * 0.063661985
                            * (product273 * g_sunLight.m_color.xyz), 0.0);
                        float blended37, product262, blended38;
                        float2 sum250;
                        float4 shGrid3DSample6, shGrid3DSample7;

                        if (ShGridQuality != 3)
                        {
                            sum250 = ratio.xz * g_shGridSize.zw - g_shGridSize.xy;
                            shGrid3DSample6 = g_shGrid3D.SampleLevel(g_SH3DSml_shared, float3(sum250, 0.8125), 0.0);

                            bool2 condition43 = sum250 < 0.0;
                            bool condition44 = condition43.y || condition43.x;
                            bool2 condition45 = 1.0 < sum250;

                            blended37 = lerp(saturate((ratio.y - shGrid3DSample6.w) * g_shGridFade), 1.0, condition45.y
                                || condition45.x || condition44 ? 1.0 : 0.0);

                            if (ShGridQuality == 0 || ShGridQuality == 2)
                            {
                                shGrid3DSample7 = g_shGrid3D.SampleLevel(g_SH3DSml_shared,
                                    float3(sum250, ShGridQuality == 0 ? 0.5625 : 0.9375), 0.0);

                                if (ShGridQuality == 2)
                                {
                                    blended38 = lerp(dot(shGrid3DSample7, float4(1.0, direction)), 1.0, blended37);
                                    product262 = blended38 * value56;
                                }
                            }
                        }

                        float3 product263;
                        float4 product260;

                        if (ShGridQuality == 0 || ShGridQuality == 3)
                        {
                            product260 = direction.xyyz * direction.zxyy;

                            float sum251 = direction.z * direction.z - direction.x * direction.x;
                            float3 product261 = g_sh9[6].xyz * sum251;

                            if (ShGridQuality == 0)
                            {
                                product263 = lerp(shGrid3DSample6.xyz, g_sh9[6].xyz, blended37) * sum251;
                            }

                            dotProduct47 += product261.x + dot(g_sh9[3], product260);
                            dotProduct48 += product261.y + dot(g_sh9[4], product260);
                            dotProduct49 += product261.z + dot(g_sh9[5], product260);
                        }

                        float value220 = max(dotProduct47, 0.0001);
                        float value221 = max(dotProduct48, 0.0001);
                        float value222 = max(dotProduct49, 0.0001);
                        float value223, value224, value225;

                        if (ShGridQuality <= 1)
                        {
                            float dotProduct50 = dot(lerp(g_shGrid3D.SampleLevel(g_SH3DSml_shared,
                                float3(sum250, 0.0625), 0.0), g_sh9[0], blended37), float4(1.0, direction));
                            float dotProduct51 = dot(lerp(g_shGrid3D.SampleLevel(g_SH3DSml_shared,
                                float3(sum250, 0.1875), 0.0), g_sh9[1], blended37), float4(1.0, direction));
                            float dotProduct52 = dot(lerp(g_shGrid3D.SampleLevel(g_SH3DSml_shared,
                                float3(sum250, 0.3125), 0.0), g_sh9[2], blended37), float4(1.0, direction));

                            if (ShGridQuality == 0)
                            {
                                dotProduct50 += product263.x
                                    + dot(lerp(g_shGrid3D.SampleLevel(g_SH3DSml_shared, float3(sum250, 0.4375), 0.0),
                                    g_sh9[3], blended37), product260);
                                dotProduct51 += product263.y
                                    + dot(lerp(shGrid3DSample7, g_sh9[4], blended37), product260);
                                dotProduct52 += product263.z
                                    + dot(lerp(g_shGrid3D.SampleLevel(g_SH3DSml_shared, float3(sum250, 0.6875), 0.0),
                                    g_sh9[5], blended37), product260);
                            }

                            value223 = max(dotProduct50, 0.0001);
                            value224 = max(dotProduct51, 0.0001);
                            value225 = max(dotProduct52, 0.0001);
                        }
                        else if (ShGridQuality == 3)
                        {
                            value223 = value220;
                            value224 = value221;
                            value225 = value222;
                        }

                        float value226;

                        if (ShGridQuality != 2)
                        {
                            value226 = value56 * value223;
                        }
                        else
                        {
                            value226 = product262 * value220;
                        }

                        float value227;

                        if (ShGridQuality != 2)
                        {
                            value227 = value56 * value224;
                        }
                        else
                        {
                            value227 = product262 * value221;
                        }

                        float value228;

                        if (ShGridQuality != 2)
                        {
                            value228 = value56 * value225;
                        }
                        else
                        {
                            value228 = product262 * value222;
                        }

                        float product270 = power.x * value226;
                        float product271 = power.y * value227;
                        float product272 = power.z * value228;
                        float blended40 = lerp(product274.x, value226 * power.x, gBufferChannel2Sample.w);
                        float blended41 = lerp(product274.y, value227 * power.y, gBufferChannel2Sample.w);
                        float blended42 = lerp(product274.z, value228 * power.z, gBufferChannel2Sample.w);
                        float value231;

                        if (ShGridQuality <= 1)
                        {
                            blended38 = min(value223 / value220, 1.0);
                            value231 = min(value224 / value221, 1.0);
                        }
                        else if (ShGridQuality == 2)
                        {
                            value231 = blended38;
                        }

                        float value232;

                        if (ShGridQuality <= 1)
                        {
                            value232 = min(value225 / value222, 1.0);
                        }
                        else if (ShGridQuality == 2)
                        {
                            value232 = blended38;
                        }

                        float product266, product267, product268;

                        if (ShGridQuality != 3)
                        {
                            product266 = value230.x * blended38;
                            product267 = value230.y * value231;
                            product268 = value230.z * value232;
                        }
                        else
                        {
                            product266 = value230.x;
                            product267 = value230.y;
                            product268 = value230.z;
                        }

                        if (g_enableSSR)
                        {
                            float value233 = min(pow(1.0 - gBufferChannel0Sample.y, 2.27) * 7.6625, 1.0);
                            float4 sSRMapSample3 = tex2Dlod(g_SSRtextureSmlSampler,
                                float4(min(product, g_DRRParams.xy - g_DRRParams.zw), 0.0, value233 * g_SSRparams.y));
                            float factor37 = saturate(sSRMapSample3.w / (sSRMapSample3.w + 0.033333335));
                            float product269 = factor37 * factor37;
                            float factor38 = saturate(product269 * product269 * 1.13 - value233
                                * min(abs(dotProduct46) * abs(dotProduct46), 1.0));
                            float3 blended39;

                            if (ShGridQuality == 3)
                            {
                                blended39 = lerp(value230, sSRMapSample3.xyz, factor38);
                            }
                            else
                            {
                                product266 += factor38 * (sSRMapSample3.x - value230.x * blended38);
                            }

                            if (ShGridQuality == 3)
                            {
                                product266 = blended39.x;
                            }
                            else
                            {
                                product267 += factor38 * (sSRMapSample3.y - value230.y * value231);
                            }

                            if (ShGridQuality == 3)
                            {
                                product267 = blended39.y;
                            }
                            else
                            {
                                product268 += factor38 * (sSRMapSample3.z - value230.z * value232);
                            }

                            if (ShGridQuality == 3)
                            {
                                product268 = blended39.z;
                            }
                        }

                        sum155 = value238.y + (blended41 * factor39 + value234
                            * (blended36 * (sum249.y * (factor36 * (product267 - value227 * power.y) + product271))));
                        sum154 = value238.x + (blended40 * factor39 + value234
                            * (blended36 * (sum249.x * (factor36 * (product266 - value226 * power.x) + product270))));
                        sum156 = value238.z + (blended42 * factor39 + value234
                            * (blended36 * (sum249.z * (factor36 * (product268 - value228 * power.z) + product272))));
                    }
                }
            }
        }
    }

    if (!EnableLocalShadows)
    {
        bool condition1;
        float value6;
        float2 factor1;
        float4 ssShadowMapSample;

        if (EnableShadows)
        {
            value6 = g_enableSSshadows ? 1.0 : 0.0;
            condition1 = sum1 == 2.0;
            ssShadowMapSample = tex2Dlod(g_ssShadowMapSmlSampler, float4(product, 0.0, 0.0));
            factor1 = saturate(ssShadowMapSample.xy);
        }

        bool3 condition = sum1 == float3(3.0, 7.0, 4.0);
        bool condition2 = condition.y || condition.x;
        float value8 = condition2 ? gBufferChannel1Sample.w * g_SSAOParams[0].y : gBufferChannel1Sample.w;
        bool condition4 = condition3 || sum1 == 5.0 || condition.z;
        bool condition5 = g_lightingQuality < 2;
        bool2 condition6 = value5 == float2(0.0, 1.0);
        float value11 = condition6.x ? gBufferChannel0Sample.z : 0.0;
        bool condition7 = 0.01 < value11 && condition5;
        float sum2 = 1.0 - gBufferChannel0Sample.z;
        float value12 = condition4 ? value11 : condition2 ? gBufferChannel0Sample.z : 0.0;
        int value13 = condition4 ? (condition7 ? (TransmissionType == 1 ? 1 : 2) : 0) : condition2
            ? (TransmissionType == 1 ? 1 : 2) : 0;
        float value14 = condition4 ? (condition6.y ? sum2 : 1.0) : 1.0;
        float value16 = condition8 ? g_SSAOParams[2].x : condition4 ? g_SSAOParams[2].x : condition2
            ? g_SSAOParams[0].x : 0.0;
        float power1 = pow(condition8 ? 0.23137255 : condition2 ? (condition.y ? 0.23137255 : gBufferChannel0Sample.x)
            : gBufferChannel0Sample.x, g_gammaCorrection.x);
        float value20;

        if (g_enableSSAO)
        {
            float sum4 = value16 * (tex2Dlod(g_depthBasedEffectsTextureLinearSmlSampler, float4(product, 0.0, 0.0)).x
                - 1.0) + 1.0;
            float sum5 = 1.0 - value8;

            if (CustomShadingModel && EnableShadows)
            {
                value20 = min(sum5, sum4);
            }
            else
            {
                value20 = min(sum4, sum5);
            }
        }
        else
        {
            value20 = 1.0 - value8;
        }

        float value9, value17, value239;
        float4 speedTreePropertyAtlasSample;

        if (!EnableShadows)
        {
            speedTreePropertyAtlasSample = tex2Dlod(g_speedTreePropertiesSampler,
                float4(float2(gBufferChannel2Sample.w, 0.5), 0.0, 0.0));
            value9 = condition2 ? speedTreePropertyAtlasSample.w : 0.0;
            value17 = min(value14, 1.0);
        }
        else
        {
            float value7 = condition2 ? (condition.y ? 0.0 : value6) : value6;
            int value10 = condition2 ? (condition1 ? 0 : 1) : 0;
            float value15 = condition4 ? (condition5 ? saturate(1.0 - value11) * value7 : value7) : value7;
            float factor = saturate((condition2 ? 1.5 - gBufferChannel0Sample.z * 0.5 : 1.0) * ssShadowMapSample.z);
            float value18 = (condition8 ? 1 : condition4 ? 1 : value10) != 0 ? max(factor, factor1.x)
                : min(factor + factor1.x, 1.0);
            float sum3 = value15 - tex2Dlod(g_depthBasedEffectsTextureSmlSampler, float4(product, 0.0, 0.0)).z
                * value15;
            float value19;

            if (CustomShadingModel)
            {
                value19 = max(value18, sum3);
            }
            else
            {
                value19 = max(sum3, value18);
            }

            value239 = min(value14, (1.0 - value19) * (1.0 - factor1.y));
        }

        float sum354, sum353, sum355;

        if (abs(0.011764707 - gBufferChannel2Sample.w) < 0.00001 && condition3)
        {
            float3 product278 = g_HDRParams.y * g_sunLight.m_color.xyz;
            float3 direction10 = normalize(g_cameraPos.xyz - ratio);
            float3 direction11 = normalize(direction10 - g_sunLight.m_dir);
            float dotProduct56 = dot(-direction10.yzx, direction);
            float3 sum261 = direction * -(dotProduct56 * 2.0) - direction10.yzx;
            float dotProduct57 = dot(direction10.yzx, direction);
            float factor40 = saturate(dot(direction.zxy, -g_sunLight.m_dir));
            float factor41 = saturate(dot(direction.zxy, direction11));
            float dotProduct58 = dot(-g_sunLight.m_dir, direction11);
            float sum262 = 1.0 - gBufferChannel0Sample.y * gBufferChannel0Sample.y;
            float4 envBRDFLutSample4 = tex2Dlod(g_EnvBRDFLutSampler,
                float4(float2(sum262, abs(dotProduct57)), 0.0, 0.0));
            float blended43 = lerp(envBRDFLutSample4.y, envBRDFLutSample4.x, power1);
            float product279 = sum262 * sum262;
            float product280 = abs(dotProduct57) * abs(dotProduct57);
            float sum263 = power1 * 0.96 + 0.04;
            float3 blended44 = lerp(sum263, power, power1);
            float product281 = product279 * product279;
            float value240 = max(1.0 - product279 * product279, 0.001);
            float sum264 = 1.0001 - abs(dotProduct57) * abs(dotProduct57);
            float product282 = sum264 * sum264;
            float product283 = -(product280 / sum264) / value240 * 1.442695;
            float blended45 = lerp(blended43, (exp2(product283) * 4.0 / product282 + 1.0) / (value240 * 4.0 + 1.0)
                * envBRDFLutSample4.x, value12);
            float sum273 = min(abs(dotProduct57) * 2.0, 1.0) * 0.5 + 0.5;
            float value244 = max(product279 * g_PMREMSettings.x + g_PMREMSettings.y, 0.0);
            float4 pMREMSample5 = g_PMREM.SampleLevel(g_PMREMSml_shared, saturate(gBufferChannel0Sample.y * 1.35)
                * (sum261.zxy - sum * value) + direction.zxy, sum273 * value244);
            float3 value245 = 0.0 >= g_PMREMSettings.z ? exp2(pMREMSample5.w * 9.0)
                * (pMREMSample5.xyz * pMREMSample5.xyz) * 0.125 : pMREMSample5.xyz;
            float value246 = condition2 ? value20 * value20 : value20;
            float factor42 = saturate(value246 + pow(value246 + abs(dotProduct57), exp2(product281 * -16.0 - 1.0))
                - 1.0);
            float factor45 = saturate(envBRDFLutSample4.z - sum263);
            float value250 = condition8 ? 0.0 : 1.0;
            float4 factor46 = saturate((ratio.xzxz - g_fogParams.m_innerBB) * g_fogParams.m_outerBB);
            float2 value251 = max(factor46.yw, factor46.xz);
            float value252 = 0.0 != g_fogParams.m_colorEdgeFog.w
                ? saturate((g_fogParams.m_scatterStartEnabled.z - ratio.y * 0.001)
                * g_fogParams.m_scatterStartEnabled.w) * max(value251.y, value251.x) : 0.0;
            float3 sum274 = ratio - g_fogParams.m_centerPosition.xyz;
            float dotProduct62 = dot(sum274, sum274);
            float product297 = (0.001 < abs(sum274.y) ? sum274.y : 0.001)
                * g_fogParams.m_densityHeightFalloffDistance.y;
            float ratio29 = (1.0 - exp2(-product297)) * g_fogParamsView.x / product297;
            float product298 = dotProduct62 * rsqrt(dotProduct62);
            float3 product299 = pow(saturate(dot(normalize(sum274), -g_sunLight.m_dir)),
                max(g_fogParams.m_scatterColorSunExp.w, 0.0001)) * g_fogParams.m_scatterColorSunExp.xyz;
            float product300 = max(product298 - g_fogParams.m_scatterStartEnabled.x, 0.0) * ratio29;
            float blended52 = lerp(1.0
                - min(exp2(-(ratio29 * max(product298 - g_fogParams.m_densityHeightFalloffDistance.z, 0.0))), 1.0),
                1.0, value252);
            float3 product301 = (g_fogParams.m_colorEdgeFog.xyz * blended52
                + lerp(1.0 - min(exp2(-product300), 1.0), 1.0, value252) * product299)
                * g_fogParams.m_scatterStartEnabled.y;
            float sum275 = 1.0 - blended52 * g_fogParams.m_scatterStartEnabled.y;
            float blended46, dotProduct59, sum270, dotProduct60, dotProduct61, sum271, sum272;
            float2 sum265;
            float4 shGrid3DSample8;

            if (ShGridQuality != 3)
            {
                sum265 = ratio.xz * g_shGridSize.zw - g_shGridSize.xy;
                shGrid3DSample8 = g_shGrid3D.SampleLevel(g_SH3DSml_shared, float3(sum265, 0.8125), 0.0);

                bool2 condition47 = sum265 < 0.0;
                bool condition48 = condition47.y || condition47.x;
                bool2 condition49 = 1.0 < sum265;

                blended46 = lerp(saturate((ratio.y - shGrid3DSample8.w) * g_shGridFade), 1.0, condition48
                    || condition49.y || condition49.x ? 1.0 : 0.0);

                if (ShGridQuality <= 1)
                {
                    dotProduct59 = dot(g_sh9[0], float4(1.0, direction));
                    dotProduct60 = dot(g_sh9[1], float4(1.0, direction));
                    dotProduct61 = dot(g_sh9[2], float4(1.0, direction));

                    float4 blended48 = lerp(g_shGrid3D.SampleLevel(g_SH3DSml_shared, float3(sum265, 0.0625), 0.0),
                        g_sh9[0], blended46);
                    float4 blended49 = lerp(g_shGrid3D.SampleLevel(g_SH3DSml_shared, float3(sum265, 0.1875), 0.0),
                        g_sh9[1], blended46);
                    float4 blended50 = lerp(g_shGrid3D.SampleLevel(g_SH3DSml_shared, float3(sum265, 0.3125), 0.0),
                        g_sh9[2], blended46);

                    sum270 = dot(blended48.yzw, direction) + blended48.x;
                    sum271 = dot(blended49.yzw, direction) + blended49.x;
                    sum272 = dot(blended50.yzw, direction) + blended50.x;
                }
            }

            float sum267, sum268, sum269;
            float3 product286;
            float4 product284;

            if (ShGridQuality == 0 || ShGridQuality == 3)
            {
                product284 = direction.xyyz * direction.zxyy;

                float sum266 = direction.z * direction.z - direction.x * direction.x;
                float3 product285 = g_sh9[6].xyz * sum266;

                sum267 = product285.x + dot(g_sh9[3], product284);
                sum268 = product285.y + dot(g_sh9[4], product284);
                sum269 = product285.z + dot(g_sh9[5], product284);

                if (ShGridQuality == 0)
                {
                    product286 = lerp(shGrid3DSample8.xyz, g_sh9[6].xyz, blended46) * sum266;
                    dotProduct59 += sum267;
                    dotProduct60 += sum268;
                    dotProduct61 += sum269;
                }
            }

            float blended47;
            float4 shGrid3DSample9;

            if (ShGridQuality == 0 || ShGridQuality == 2)
            {
                shGrid3DSample9 = g_shGrid3D.SampleLevel(g_SH3DSml_shared,
                    float3(sum265, ShGridQuality == 0 ? 0.5625 : 0.9375), 0.0);

                if (ShGridQuality == 2)
                {
                    blended47 = lerp(dot(shGrid3DSample9, float4(1.0, direction)), 1.0, blended46);
                }
            }

            if (ShGridQuality >= 2)
            {
                sum270 = dot(g_sh9[0].yzw, direction) + g_sh9[0].x;
                sum271 = dot(g_sh9[1].yzw, direction) + g_sh9[1].x;
                sum272 = dot(g_sh9[2].yzw, direction) + g_sh9[2].x;
            }
            else if (ShGridQuality == 0)
            {
                sum270 += product286.x + dot(lerp(g_shGrid3D.SampleLevel(g_SH3DSml_shared, float3(sum265, 0.4375),
                    0.0), g_sh9[3], blended46), product284);
            }

            if (ShGridQuality == 3)
            {
                sum270 += sum267;
            }
            else if (ShGridQuality == 0)
            {
                sum271 += product286.y + dot(lerp(shGrid3DSample9, g_sh9[4], blended46), product284);
            }

            if (ShGridQuality == 3)
            {
                sum271 += sum268;
            }
            else if (ShGridQuality == 0)
            {
                sum272 += product286.z + dot(lerp(g_shGrid3D.SampleLevel(g_SH3DSml_shared, float3(sum265, 0.6875),
                    0.0), g_sh9[5], blended46), product284);
            }

            if (ShGridQuality == 3)
            {
                sum272 += sum269;
            }

            float value241 = max(sum270, 0.0001);
            float value242 = max(sum271, 0.0001);
            float value243 = max(sum272, 0.0001);
            float product287 = value20 * value241;
            float product288 = value20 * value242;
            float product289 = value20 * value243;

            if (ShGridQuality == 2)
            {
                product287 *= blended47;
                product288 *= blended47;
                product289 *= blended47;
            }

            float product294 = power.x * product287;
            float product295 = power.y * product288;
            float product296 = power.z * product289;
            float value247;

            if (ShGridQuality <= 1)
            {
                blended47 = min(value241 / max(dotProduct59, 0.0001), 1.0);
                value247 = min(value242 / max(dotProduct60, 0.0001), 1.0);
            }
            else if (ShGridQuality == 2)
            {
                value247 = blended47;
            }

            float value248;

            if (ShGridQuality <= 1)
            {
                value248 = min(value243 / max(dotProduct61, 0.0001), 1.0);
            }
            else if (ShGridQuality == 2)
            {
                value248 = blended47;
            }

            float product290, product291, product292;

            if (ShGridQuality != 3)
            {
                product290 = value245.x * blended47;
                product291 = value245.y * value247;
                product292 = value245.z * value248;
            }
            else
            {
                product290 = value245.x;
                product291 = value245.y;
                product292 = value245.z;
            }

            if (g_enableSSR)
            {
                float value249 = min(pow(1.0 - gBufferChannel0Sample.y, 2.27) * 7.6625, 1.0);
                float4 sSRMapSample4 = tex2Dlod(g_SSRtextureSmlSampler,
                    float4(min(product, g_DRRParams.xy - g_DRRParams.zw), 0.0, value249 * g_SSRparams.y));
                float factor43 = saturate(sSRMapSample4.w / (sSRMapSample4.w + 0.033333335));
                float product293 = factor43 * factor43;
                float factor44 = saturate(product293 * product293 * 1.13 - value249 * min(product280, 1.0));
                float3 blended51;

                if (ShGridQuality == 3)
                {
                    blended51 = lerp(value245, sSRMapSample4.xyz, factor44);
                }
                else
                {
                    product290 += factor44 * (sSRMapSample4.x - value245.x * blended47);
                }

                if (ShGridQuality == 3)
                {
                    product290 = blended51.x;
                }
                else
                {
                    product291 += factor44 * (sSRMapSample4.y - value245.y * value247);
                }

                if (ShGridQuality == 3)
                {
                    product291 = blended51.y;
                }
                else
                {
                    product292 += factor44 * (sSRMapSample4.z - value245.z * value248);
                }

                if (ShGridQuality == 3)
                {
                    product292 = blended51.z;
                }
            }

            float sum276 = factor45 * product294 * value250 + blended45
                * (blended44.x * (factor42 * (product290 - product287 * power.x) + product294));
            float sum277 = factor45 * product295 * value250 + blended45
                * (blended44.y * (factor42 * (product291 - product288 * power.y) + product295));
            float sum278 = factor45 * product296 * value250 + blended45
                * (blended44.z * (factor42 * (product292 - product289 * power.z) + product296));

            if (!EnableShadows)
            {
                if (0.0 < value17)
                {
                    bool condition50 = g_lightingQuality >= 2;
                    float sum279 = sum262 * sum262 + max(0.3 - abs(gBufferChannel0Sample.y) * 1.3, 0.0);
                    float value253 = max(sum279, 0.01597927);
                    float value254 = min(value253 * value253, 1.0);
                    float product302 = value254 * value254;
                    float sum280 = (factor41 * product302 - factor41) * factor41 + 1.0;
                    float ratio30 = product302 / (sum280 * sum280 * 3.1415925);
                    float product303 = value254 * 0.5;
                    float sum281 = 1.0 - value254 * 0.5;
                    float value255 = condition50 ? 0.25 / max(abs(dotProduct57), factor40) : 0.25
                        / ((abs(dotProduct57) * sum281 + product303) * (factor40 * sum281 + product303) + 1.1755e-38);
                    float value256 = max(1.0 - sum279 * sum279, 0.001);
                    float sum282 = 1.0001 - factor41 * factor41;
                    float product304 = sum282 * sum282;
                    float product305 = -(factor41 * factor41 / sum282) / value256 * 1.442695;
                    float blended53 = lerp(ratio30, (exp2(product305) * 4.0 / product304 + 1.0)
                        / (value256 * 4.0 + 1.0), value12);
                    float3 blended54 = lerp(lerp(power1, power, power1), 1.0,
                        exp2(dotProduct58 * (dotProduct58 * -5.55473 - 6.98316)));
                    float sum283 = abs(dotProduct57) + factor40 - factor40 * abs(dotProduct57);
                    float sum284 = sum279 * (dotProduct58 * dotProduct58) * 2.5 - 1.0;
                    float value257 = exp2(abs(dotProduct57) * (abs(dotProduct57) * -5.55473 - 6.98316));
                    float value258 = exp2(factor40 * (factor40 * -5.55473 - 6.98316));
                    float product306 = (condition50 ? 0.3183099 : (sum284 * value258 + 1.0) * (sum284 * value257 + 1.0)
                        * 0.3183099) * (1.0 - power1);
                    float product307 = blended53 * lerp(value255, 1.0 / (sum283 * 4.0), value12)
                        * min(power1 * 50.0, 1.0);
                    float3 product308 = product278
                        * (max(factor40 * product306, 0.0) * power * value250 + factor40 * (product307 * blended54))
                        * value17;

                    sum276 += product308.x;
                    sum277 += product308.y;
                    sum278 += product308.z;
                }
            }
            else if (0.0 < value239)
            {
                bool condition51 = g_lightingQuality >= 2;
                float sum285 = sum262 * sum262 + max(0.3 - abs(gBufferChannel0Sample.y) * 1.3, 0.0);
                float value259 = max(sum285, 0.01597927);
                float value260 = min(value259 * value259, 1.0);
                float product309 = value260 * value260;
                float sum286 = (factor41 * product309 - factor41) * factor41 + 1.0;
                float ratio31 = product309 / (sum286 * sum286 * 3.1415925);
                float product310 = value260 * 0.5;
                float sum287 = 1.0 - value260 * 0.5;
                float value261 = condition51 ? 0.25 / max(abs(dotProduct57), factor40) : 0.25
                    / ((abs(dotProduct57) * sum287 + product310) * (factor40 * sum287 + product310) + 1.1755e-38);
                float value262 = max(1.0 - sum285 * sum285, 0.001);
                float sum288 = 1.0001 - factor41 * factor41;
                float product311 = sum288 * sum288;
                float product312 = -(factor41 * factor41 / sum288) / value262 * 1.442695;
                float blended55 = lerp(ratio31, (exp2(product312) * 4.0 / product311 + 1.0) / (value262 * 4.0 + 1.0),
                    value12);
                float3 blended56 = lerp(lerp(power1, power, power1), 1.0,
                    exp2(dotProduct58 * (dotProduct58 * -5.55473 - 6.98316)));
                float sum289 = abs(dotProduct57) + factor40 - factor40 * abs(dotProduct57);
                float sum290 = sum285 * (dotProduct58 * dotProduct58) * 2.5 - 1.0;
                float value263 = exp2(abs(dotProduct57) * (abs(dotProduct57) * -5.55473 - 6.98316));
                float value264 = exp2(factor40 * (factor40 * -5.55473 - 6.98316));
                float product313 = (condition51 ? 0.3183099 : (sum290 * value264 + 1.0) * (sum290 * value263 + 1.0)
                    * 0.3183099) * (1.0 - power1);
                float product314 = blended55 * lerp(value261, 1.0 / (sum289 * 4.0), value12) * min(power1 * 50.0, 1.0);
                float3 product315 = product278
                    * (max(factor40 * product313, 0.0) * power * value250 + factor40 * (product314 * blended56))
                    * value239;

                sum276 += product315.x;
                sum277 += product315.y;
                sum278 += product315.z;
            }

            sum354 = sum277 * sum275 + product301.y;
            sum353 = sum276 * sum275 + product301.x;
            sum355 = sum278 * sum275 + product301.z;
        }
        else
        {
            float value265 = max(max(power.z, power.y), power.x);

            if (sum1 != 0.0)
            {
                float4 speedTreePropertyAtlasSample3;

                if (EnableShadows)
                {
                    speedTreePropertyAtlasSample3 = tex2Dlod(g_speedTreePropertiesSampler,
                        float4(float2(gBufferChannel2Sample.w, 0.5), 0.0, 0.0));
                    value9 = condition2 ? speedTreePropertyAtlasSample3.w : 0.0;
                }

                float sum291 = value265 + 0.00001;
                bool condition52 = condition2 || condition4;
                float3 value266 = condition52 ? power / sum291 : 0.0;
                float value267 = condition52 ? sum291 : 0.0;
                bool condition53 = condition4 ? condition7 : condition2;
                float value268 = condition4 ? 1.0 : value9;
                float3 product316 = g_HDRParams.y * g_sunLight.m_color.xyz;
                float3 direction12 = normalize(g_cameraPos.xyz - ratio);
                float3 direction13 = normalize(direction12 - g_sunLight.m_dir);
                float dotProduct63 = dot(-direction12.yzx, direction);
                float3 sum292 = direction * -(dotProduct63 * 2.0) - direction12.yzx;
                float dotProduct64 = dot(direction12.yzx, direction);
                float dotProduct65 = dot(direction.zxy, -g_sunLight.m_dir);
                float factor47 = saturate(dotProduct65);
                float factor48 = saturate(dot(direction.zxy, direction13));
                float dotProduct66 = dot(-g_sunLight.m_dir, direction13);
                bool condition58, condition59;
                float value270, sum293, value271, value281, value285, factor55, factor57;
                float3 sum294, value286;

                if (CustomShadingModel)
                {
                    if (!EnableShadows)
                    {
                        condition1 = sum1 == 2.0;
                    }

                    float value269 = float(g_pbrParams.shadingModel);
                    bool2 condition54 = value269 == float2(3.0, 4.0);

                    value270 = (condition54.y || condition54.x) && condition1 ? 4.0 : condition.z || sum1 == 1.0
                        ? value269 : 0.0;
                    value286 = sqrt(power);

                    float factor53 = saturate(1.0 - float(g_lightingQuality) * 0.33333334);
                    float blended65 = lerp(g_pbrParams.mossMinMaskMult, g_pbrParams.mossMaxMaskMult, factor53);
                    float2 sum314 = value286.y - value286.xz;
                    float2 factor54 = saturate((sum314 + float2(-0.003, -0.05)) * float2(142.85715, 6.6666665));
                    float product334 = abs(sum314.x) * 20.0;

                    factor55 = saturate(blended65 * (factor54.y * min(factor54.x - min(product334, 1.0) + 1.0, 1.0)));

                    float3 factor56 = saturate((value286 - 0.7) * 6.666665);

                    factor57 = saturate(lerp(g_pbrParams.snowMinMaskMult, g_pbrParams.snowMaxMaskMult, factor53)
                        * (factor56.z * (factor56.y * factor56.x)));
                    condition59 = value270 == 1.0;

                    if (condition59)
                    {
                        float3 sum315 = direction12.yzx - direction * dotProduct64;
                        float3 direction14 = normalize(sum315.zxy);
                        float value287 = max(1.0 - gBufferChannel0Sample.y * gBufferChannel0Sample.y, 0.003921569);
                        float dotProduct76 = dot(direction.zxy, direction14);
                        float sum316 = 1.5707963 - abs(dotProduct64) * 0.156583;
                        float value288 = sqrt(1.0 - abs(dotProduct64));
                        float sum317 = 1.5707963
                            - (dotProduct64 >= 0.0 ? sum316 * value288 : 3.1415925 - sum316 * value288);
                        float sum318 = 1.5707963 - abs(dotProduct76) * 0.156583;
                        float sum319 = 1.0 - abs(dotProduct76);
                        float value289 = sqrt(sum319);
                        float product335 = sum318 * value289;
                        float value290 = cos(abs(sum317
                            - (1.5707963 - (dotProduct76 >= 0.0 ? product335 : 3.1415925 - sum318 * value289))) * 0.5);
                        float3 sum320 = direction14.yzx - dotProduct76 * direction;
                        float product336 = rsqrt(dot(sum320.zxy, sum320.zxy) * dot(sum315.zxy, sum315.zxy) + 0.0001)
                            * dot(sum320.zxy, sum315.zxy);
                        float sum321 = dot(value287.xx, value287.xx) + 0.2;
                        float sum322 = dotProduct64 + dotProduct76 - 0.14;
                        float product337 = sum322 * sum322;
                        float ratio32 = exp2(product337 * -0.5 / (sum321 * sum321) * 1.442695) / (sum321 * 2.5066283);
                        float sum323 = 1.0 - value290 * 0.5;
                        float product338 = sum323 * sum323;
                        float sum324 = sum323 * (product338 * product338) * 0.9534794 + 0.04652057;
                        float sum325 = 1.0 - sum324;
                        float3 value291 = exp2(product1 * (0.8 / value290));
                        float product339 = sum324 * (sum325 * sum325)
                            * (exp2((product336 * 17.0 - 16.78) * 1.442695) * ratio32);
                        float value292 = min((dot(direction14, direction14) + 1.0) * 0.25, 1.0);
                        float3 product340 = min(-(product339 * value291 + value286
                            * (power1 * (lerp(value292, sum319, 0.33) * 0.3183099))), 0.0) * -3.1415925;
                        float dotProduct77 = dot(g_sh9[0].yzw, direction);
                        float dotProduct78 = dot(g_sh9[1].yzw, direction);
                        float dotProduct79 = dot(g_sh9[2].yzw, direction);
                        float4 product341 = direction.xyyz * direction.zxyy;
                        float3 product342 = g_sh9[6].xyz * (direction.z * direction.z - direction.x * direction.x);

                        sum353 = product340.x * (value20
                            * max(product342.x + dot(g_sh9[3], product341) + (dotProduct77 + g_sh9[0].x), 0.0001));
                        sum354 = product340.y * (value20
                            * max(product342.y + dot(g_sh9[4], product341) + (dotProduct78 + g_sh9[1].x), 0.0001));
                        sum355 = product340.z * (value20
                            * max(product342.z + dot(g_sh9[5], product341) + (dotProduct79 + g_sh9[2].x), 0.0001));
                    }
                    else
                    {
                        float sum326 = 1.0 - gBufferChannel0Sample.y * gBufferChannel0Sample.y;
                        float value293 = min(power1 * power1 * 3.2, 1.0);
                        float4 envBRDFLutSample6 = tex2Dlod(g_EnvBRDFLutSampler,
                            float4(float2(sum326, abs(dotProduct64)), 0.0, 0.0));
                        float blended66 = lerp(envBRDFLutSample6.y, envBRDFLutSample6.x, power1);
                        float product343 = sum326 * sum326;
                        float product344 = abs(dotProduct64) * abs(dotProduct64);
                        bool4 condition60 = value270 == float4(2.0, 3.0, 4.0, 5.0);
                        float sum327 = power1 * 0.96 + 0.04;
                        float product345 = product343 * product343;
                        float value294 = max(1.0 - product343 * product343, 0.001);
                        float sum328 = 1.0001 - abs(dotProduct64) * abs(dotProduct64);
                        float product346 = sum328 * sum328;
                        float value295 = exp2(-(product344 / sum328) / value294 * 1.442695);
                        float3 value296 = condition60.x ? lerp(sum327, power, power1) : value293
                            * (power / (value265 + 0.004) - 1.0) + 1.0;
                        float value297 = condition60.x
                            ? lerp(blended66, (value295 * 4.0 / product346 + 1.0) / (value294 * 4.0 + 1.0)
                            * envBRDFLutSample6.x, value12) : blended66;
                        float sum346 = min(abs(dotProduct64) * 2.0, 1.0) * 0.5 + 0.5;
                        float value301 = max(product343 * g_PMREMSettings.x + g_PMREMSettings.y, 0.0);
                        float4 pMREMSample7 = g_PMREM.SampleLevel(g_PMREMSml_shared,
                            saturate(gBufferChannel0Sample.y * 1.35) * (sum292.zxy - sum * value) + direction.zxy,
                            sum346 * value301);
                        float3 value302 = 0.0 >= g_PMREMSettings.z ? exp2(pMREMSample7.w * 9.0)
                            * (pMREMSample7.xyz * pMREMSample7.xyz) * 0.125 : pMREMSample7.xyz;
                        float product353 = value20 * value20;
                        float value303 = condition2 ? product353 : value20;
                        float factor58 = saturate(value303
                            + pow(value303 + abs(dotProduct64), exp2(product345 * -16.0 - 1.0)) - 1.0);
                        float factor61 = saturate(envBRDFLutSample6.z - (condition60.x ? sum327 : value293));
                        float value307 = min((condition60.x ? sum327 : power1) * 50.0, 1.0);
                        bool condition64 = value13 == (TransmissionType == 1 ? 1 : 2);
                        float3 product364 = value12 * (value266 * min(value267 * 1.5, 1.0));

                        if (TransmissionType == 2)
                        {
                            product364 *= value268 * (value266 - 1.0) + 1.0;
                        }

                        float value316 = condition8 ? 0.0 : 1.0;
                        float blended67, dotProduct80, sum334, sum343, dotProduct81, dotProduct82, sum335, sum336,
                            sum344, sum345;
                        float2 sum329;
                        float4 shGrid3DSample12;

                        if (ShGridQuality != 3)
                        {
                            sum329 = ratio.xz * g_shGridSize.zw - g_shGridSize.xy;
                            shGrid3DSample12 = g_shGrid3D.SampleLevel(g_SH3DSml_shared, float3(sum329, 0.8125), 0.0);

                            bool2 condition61 = sum329 < 0.0;
                            bool condition62 = condition61.y || condition61.x;
                            bool2 condition63 = 1.0 < sum329;

                            blended67 = lerp(saturate((ratio.y - shGrid3DSample12.w) * g_shGridFade), 1.0, condition62
                                || condition63.y || condition63.x ? 1.0 : 0.0);

                            if (ShGridQuality <= 1)
                            {
                                dotProduct80 = dot(g_sh9[0], float4(1.0, direction));
                                dotProduct81 = dot(g_sh9[1], float4(1.0, direction));
                                dotProduct82 = dot(g_sh9[2], float4(1.0, direction));

                                float4 blended69 = lerp(g_shGrid3D.SampleLevel(g_SH3DSml_shared,
                                    float3(sum329, 0.0625), 0.0), g_sh9[0], blended67);
                                float4 blended70 = lerp(g_shGrid3D.SampleLevel(g_SH3DSml_shared,
                                    float3(sum329, 0.1875), 0.0), g_sh9[1], blended67);
                                float4 blended71 = lerp(g_shGrid3D.SampleLevel(g_SH3DSml_shared,
                                    float3(sum329, 0.3125), 0.0), g_sh9[2], blended67);
                                float dotProduct86 = dot(blended69.yzw, direction);
                                float dotProduct87 = dot(blended70.yzw, direction);
                                float dotProduct88 = dot(blended71.yzw, direction);

                                sum334 = dotProduct86 + blended69.x;
                                sum335 = dotProduct87 + blended70.x;
                                sum336 = dotProduct88 + blended71.x;
                                sum343 = blended69.x - dotProduct86;
                                sum344 = blended70.x - dotProduct87;
                                sum345 = blended71.x - dotProduct88;
                            }
                        }

                        float sum331, sum337, sum332, sum333, sum339;
                        float3 product349;
                        float4 product347;

                        if (ShGridQuality == 0 || ShGridQuality == 3)
                        {
                            product347 = direction.xyyz * direction.zxyy;

                            float sum330 = direction.z * direction.z - direction.x * direction.x;
                            float3 product348 = g_sh9[6].xyz * sum330;

                            sum331 = product348.x + dot(g_sh9[3], product347);
                            sum332 = product348.y + dot(g_sh9[4], product347);
                            sum333 = product348.z + dot(g_sh9[5], product347);

                            if (ShGridQuality == 0)
                            {
                                product349 = lerp(shGrid3DSample12.xyz, g_sh9[6].xyz, blended67) * sum330;
                                sum337 = product349.x + dot(lerp(g_shGrid3D.SampleLevel(g_SH3DSml_shared,
                                    float3(sum329, 0.4375), 0.0), g_sh9[3], blended67), product347);
                                sum339 = product349.z + dot(lerp(g_shGrid3D.SampleLevel(g_SH3DSml_shared,
                                    float3(sum329, 0.6875), 0.0), g_sh9[5], blended67), product347);
                                dotProduct80 += sum331;
                                dotProduct81 += sum332;
                                dotProduct82 += sum333;
                            }
                        }

                        float blended68;
                        float4 shGrid3DSample13;

                        if (ShGridQuality == 0 || ShGridQuality == 2)
                        {
                            shGrid3DSample13 = g_shGrid3D.SampleLevel(g_SH3DSml_shared,
                                float3(sum329, ShGridQuality == 0 ? 0.5625 : 0.9375), 0.0);

                            if (ShGridQuality == 2)
                            {
                                blended68 = lerp(dot(shGrid3DSample13, float4(1.0, direction)), 1.0, blended67);
                            }
                        }

                        float sum340, sum341, sum342;

                        if (ShGridQuality >= 2)
                        {
                            float dotProduct83 = dot(g_sh9[0].yzw, direction);
                            float dotProduct84 = dot(g_sh9[1].yzw, direction);
                            float dotProduct85 = dot(g_sh9[2].yzw, direction);

                            sum334 = dotProduct83 + g_sh9[0].x;
                            sum335 = dotProduct84 + g_sh9[1].x;
                            sum336 = dotProduct85 + g_sh9[2].x;
                            sum340 = g_sh9[0].x - dotProduct83;
                            sum341 = g_sh9[1].x - dotProduct84;
                            sum342 = g_sh9[2].x - dotProduct85;
                        }
                        else if (ShGridQuality == 0)
                        {
                            sum334 += sum337;
                        }

                        if (ShGridQuality == 3)
                        {
                            sum334 += sum331;
                        }
                        else if (ShGridQuality == 0)
                        {
                            sum336 += sum339;
                        }

                        if (ShGridQuality == 3)
                        {
                            sum336 += sum333;
                        }

                        float value298 = max(sum334, 0.0001);
                        float value300 = max(sum336, 0.0001);
                        float product350 = value20 * value298;
                        float product352 = value20 * value300;

                        if (ShGridQuality == 2)
                        {
                            product350 *= blended68;
                            product352 *= blended68;
                        }

                        float product358 = power.x * product350;
                        float product360 = power.z * product352;
                        float product361 = factor61 * product358;
                        float product363 = factor61 * product360;
                        float sum338;

                        if (ShGridQuality == 0)
                        {
                            sum338 = product349.y + dot(lerp(shGrid3DSample13, g_sh9[4], blended67), product347);
                            sum335 += sum338;
                        }
                        else if (ShGridQuality == 3)
                        {
                            sum335 += sum332;
                        }

                        float value299 = max(sum335, 0.0001);
                        float product351 = value20 * value299;

                        if (ShGridQuality == 2)
                        {
                            product351 *= blended68;
                        }

                        float product359 = power.y * product351;
                        float product362 = factor61 * product359;
                        float value312, value313, value314;

                        if ((condition60.z || condition60.y) && 0.01 < factor55)
                        {
                            float value311 = min(abs(dotProduct64) + 0.00001, 1.0);
                            float2 sum348 = product345 * float2(1086.9647, 3045.5508)
                                + (value311 * value311 * float2(60.28956, 121.81241)
                                + (value311 * product343 * float2(-905.0006, 2597.4932)
                                + (product343 * float2(799.08826, 442.7821)
                                + (value311 * float2(-68.78018, 61.57746) + float2(13.673, 1.0)))));
                            float ratio33 = sum348.x / sum348.y;
                            float3 blended74 = lerp(power, g_pbrParams.mossAddColor * 2.0,
                                g_pbrParams.mossAddColorTint);

                            value312 = factor55 * (product361 * g_pbrParams.mossIndirectBRDFFactor + ratio33
                                * (product350 * blended74.x) * g_pbrParams.mossIndirectMult - product358 * factor61)
                                + product361;
                            value313 = factor55 * (product362 * g_pbrParams.mossIndirectBRDFFactor + ratio33
                                * (product351 * blended74.y) * g_pbrParams.mossIndirectMult - product359 * factor61)
                                + product362;
                            value314 = factor55 * (product363 * g_pbrParams.mossIndirectBRDFFactor + ratio33
                                * (product352 * blended74.z) * g_pbrParams.mossIndirectMult - product360 * factor61)
                                + product363;
                        }
                        else
                        {
                            value312 = product361;
                            value313 = product362;
                            value314 = product363;
                        }

                        if (ShGridQuality == 0)
                        {
                            sum343 += sum337;
                        }
                        else if (ShGridQuality == 3)
                        {
                            sum343 = sum331 + sum340;
                        }

                        if (ShGridQuality == 0)
                        {
                            sum344 += sum338;
                        }
                        else if (ShGridQuality == 3)
                        {
                            sum344 = sum332 + sum341;
                        }

                        if (ShGridQuality == 0)
                        {
                            sum345 += sum339;
                        }
                        else if (ShGridQuality == 3)
                        {
                            sum345 = sum333 + sum342;
                        }

                        float value308;

                        if (ShGridQuality != 2)
                        {
                            value308 = max(sum343, 0.0001);
                        }
                        else
                        {
                            value308 = blended68 * max(sum340, 0.0001);
                        }

                        float value309;

                        if (ShGridQuality != 2)
                        {
                            value309 = max(sum344, 0.0001);
                        }
                        else
                        {
                            value309 = blended68 * max(sum341, 0.0001);
                        }

                        float value310;

                        if (ShGridQuality != 2)
                        {
                            value310 = max(sum345, 0.0001);
                        }
                        else
                        {
                            value310 = blended68 * max(sum342, 0.0001);
                        }

                        float value304;

                        if (ShGridQuality <= 1)
                        {
                            blended68 = min(value298 / max(dotProduct80, 0.0001), 1.0);
                            value304 = min(value299 / max(dotProduct81, 0.0001), 1.0);
                        }
                        else if (ShGridQuality == 2)
                        {
                            value304 = blended68;
                        }

                        float value305;

                        if (ShGridQuality <= 1)
                        {
                            value305 = min(value300 / max(dotProduct82, 0.0001), 1.0);
                        }
                        else if (ShGridQuality == 2)
                        {
                            value305 = blended68;
                        }

                        float product354, product355, product356;

                        if (ShGridQuality != 3)
                        {
                            product354 = value302.x * blended68;
                            product355 = value302.y * value304;
                            product356 = value302.z * value305;
                        }
                        else
                        {
                            product354 = value302.x;
                            product355 = value302.y;
                            product356 = value302.z;
                        }

                        float sum347;
                        float3 sSRMapXyz1;

                        if (g_enableSSR)
                        {
                            float value306 = min(pow(1.0 - gBufferChannel0Sample.y, 2.27) * 7.6625, 1.0);
                            float4 sSRMapSample6 = tex2Dlod(g_SSRtextureSmlSampler,
                                float4(min(product, g_DRRParams.xy - g_DRRParams.zw), 0.0, value306 * g_SSRparams.y));
                            float factor59 = saturate(sSRMapSample6.w / (sSRMapSample6.w + 0.033333335));
                            float product357 = factor59 * factor59;

                            sum347 = product357 * product357 * 1.13 - value306 * min(product344, 1.0);

                            float factor60 = saturate(sum347);
                            float3 blended72;

                            if (ShGridQuality == 3)
                            {
                                blended72 = lerp(value302, sSRMapSample6.xyz, factor60);
                            }
                            else
                            {
                                product354 += factor60 * (sSRMapSample6.x - value302.x * blended68);
                            }

                            if (ShGridQuality == 3)
                            {
                                product354 = blended72.x;
                            }

                            sSRMapXyz1 = sSRMapSample6.xyz;

                            if (ShGridQuality != 3)
                            {
                                product355 += factor60 * (sSRMapSample6.y - value302.y * value304);
                            }
                            else
                            {
                                product355 = blended72.y;
                            }

                            if (ShGridQuality != 3)
                            {
                                product356 += factor60 * (sSRMapSample6.z - value302.z * value305);
                            }
                            else
                            {
                                product356 = blended72.z;
                            }
                        }
                        else
                        {
                            sum347 = 0.0;
                            sSRMapXyz1 = 0.0;
                        }

                        float blended73 = lerp(value297, min(value297, 0.045), (1.0 - sum347)
                            * (condition53 ? 1.0 : 0.0));

                        if (0.01 < factor57 && condition60.w)
                        {
                            float value315 = min(abs(dotProduct64) + 0.00001, 1.0);
                            float2 sum349 = product345 * float2(1086.9647, 3045.5508)
                                + (value315 * value315 * float2(60.28956, 121.81241)
                                + (value315 * product343 * float2(-905.0006, 2597.4932)
                                + (product343 * float2(799.08826, 442.7821)
                                + (value315 * float2(-68.78018, 61.57746) + float2(13.673, 1.0)))));
                            float ratio34 = sum349.x / sum349.y;
                            float3 blended75 = lerp(power, g_pbrParams.snowScatterColor * 2.0,
                                g_pbrParams.snowScatterColorTint);
                            float sum350 = product361 * g_pbrParams.snowIndirectBRDFFactor + ratio34
                                * (product350 * blended75.x) * g_pbrParams.snowIndirectMultBase;
                            float sum351 = product362 * g_pbrParams.snowIndirectBRDFFactor + ratio34
                                * (product351 * blended75.y) * g_pbrParams.snowIndirectMultBase;
                            float sum352 = product363 * g_pbrParams.snowIndirectBRDFFactor + ratio34
                                * (product352 * blended75.z) * g_pbrParams.snowIndirectMultBase;
                            float3 product365 = (0.45 - saturate((dotProduct65 * 0.5 + 0.5) * 1.25) * 0.24999999)
                                * (blended75 * sSRMapXyz1) * g_pbrParams.snowIndirectMultShittySS;

                            value312 = lerp(value312, g_enableSSR ? product365.x + sum350 : sum350, factor57);
                            value313 = lerp(value313, g_enableSSR ? product365.y + sum351 : sum351, factor57);
                            value314 = lerp(value314, g_enableSSR ? product365.z + sum352 : sum352, factor57);
                        }

                        float product366 = blended73
                            * (value296.x * (factor58 * (product354 - product350 * power.x) + product358));
                        float product367 = blended73
                            * (value296.y * (factor58 * (product355 - product351 * power.y) + product359));
                        float product368 = blended73
                            * (value296.z * (factor58 * (product356 - product352 * power.z) + product360));

                        sum353 = ((condition53 ? (condition64 ? product353 * (value308 * product364.x) : 0.0) : 0.0)
                            + value312) * value316 + value307 * product366;
                        sum354 = ((condition53 ? (condition64 ? product353 * (value309 * product364.y) : 0.0) : 0.0)
                            + value313) * value316 + value307 * product367;
                        sum355 = ((condition53 ? (condition64 ? product353 * (value310 * product364.z) : 0.0) : 0.0)
                            + value314) * value316 + value307 * product368;
                    }
                }
                else
                {
                    sum293 = 1.0 - gBufferChannel0Sample.y * gBufferChannel0Sample.y;
                    value271 = min(power1 * power1 * 3.2, 1.0);
                    sum294 = value271 * (power / (value265 + 0.004) - 1.0) + 1.0;

                    float4 envBRDFLutSample5 = tex2Dlod(g_EnvBRDFLutSampler,
                        float4(float2(sum293, abs(dotProduct64)), 0.0, 0.0));
                    float blended57 = lerp(envBRDFLutSample5.y, envBRDFLutSample5.x, power1);
                    float product317 = sum293 * sum293;
                    float sum312 = min(abs(dotProduct64) * 2.0, 1.0) * 0.5 + 0.5;
                    float value275 = max(product317 * g_PMREMSettings.x + g_PMREMSettings.y, 0.0);
                    float4 pMREMSample6 = g_PMREM.SampleLevel(g_PMREMSml_shared,
                        saturate(gBufferChannel0Sample.y * 1.35) * (sum292.zxy - sum * value) + direction.zxy, sum312
                        * value275);
                    float3 value276 = 0.0 >= g_PMREMSettings.z ? exp2(pMREMSample6.w * 9.0)
                        * (pMREMSample6.xyz * pMREMSample6.xyz) * 0.125 : pMREMSample6.xyz;
                    float product324 = value20 * value20;
                    float value277 = condition2 ? product324 : value20;
                    float product325 = product317 * product317;
                    float factor49 = saturate(value277
                        + pow(value277 + abs(dotProduct64), exp2(product325 * -16.0 - 1.0)) - 1.0);
                    float factor52 = saturate(envBRDFLutSample5.z - value271);

                    value281 = min(power1 * 50.0, 1.0);
                    condition58 = value13 == (TransmissionType == 1 ? 1 : 2);

                    float3 product333 = value12 * (min(value267 * 1.5, 1.0) * value266);

                    if (TransmissionType == 2)
                    {
                        product333 *= value268 * (value266 - 1.0) + 1.0;
                    }

                    value285 = condition8 ? 0.0 : 1.0;

                    float blended58, dotProduct67, sum300, sum309, dotProduct68, dotProduct69, sum301, sum302, sum310,
                        sum311;
                    float2 sum295;
                    float4 shGrid3DSample10;

                    if (ShGridQuality != 3)
                    {
                        sum295 = ratio.xz * g_shGridSize.zw - g_shGridSize.xy;
                        shGrid3DSample10 = g_shGrid3D.SampleLevel(g_SH3DSml_shared, float3(sum295, 0.8125), 0.0);

                        bool2 condition55 = sum295 < 0.0;
                        bool condition56 = condition55.y || condition55.x;
                        bool2 condition57 = 1.0 < sum295;

                        blended58 = lerp(saturate((ratio.y - shGrid3DSample10.w) * g_shGridFade), 1.0, condition56
                            || condition57.y || condition57.x ? 1.0 : 0.0);

                        if (ShGridQuality <= 1)
                        {
                            dotProduct67 = dot(g_sh9[0], float4(1.0, direction));
                            dotProduct68 = dot(g_sh9[1], float4(1.0, direction));
                            dotProduct69 = dot(g_sh9[2], float4(1.0, direction));

                            float4 blended60 = lerp(g_shGrid3D.SampleLevel(g_SH3DSml_shared, float3(sum295, 0.0625),
                                0.0), g_sh9[0], blended58);
                            float4 blended61 = lerp(g_shGrid3D.SampleLevel(g_SH3DSml_shared, float3(sum295, 0.1875),
                                0.0), g_sh9[1], blended58);
                            float4 blended62 = lerp(g_shGrid3D.SampleLevel(g_SH3DSml_shared, float3(sum295, 0.3125),
                                0.0), g_sh9[2], blended58);
                            float dotProduct73 = dot(blended60.yzw, direction);
                            float dotProduct74 = dot(blended61.yzw, direction);
                            float dotProduct75 = dot(blended62.yzw, direction);

                            sum300 = dotProduct73 + blended60.x;
                            sum301 = dotProduct74 + blended61.x;
                            sum302 = dotProduct75 + blended62.x;
                            sum309 = blended60.x - dotProduct73;
                            sum310 = blended61.x - dotProduct74;
                            sum311 = blended62.x - dotProduct75;
                        }
                    }

                    float sum297, sum303, sum298, sum299, sum305;
                    float3 product320;
                    float4 product318;

                    if (ShGridQuality == 0 || ShGridQuality == 3)
                    {
                        product318 = direction.xyyz * direction.zxyy;

                        float sum296 = direction.z * direction.z - direction.x * direction.x;
                        float3 product319 = g_sh9[6].xyz * sum296;

                        sum297 = product319.x + dot(g_sh9[3], product318);
                        sum298 = product319.y + dot(g_sh9[4], product318);
                        sum299 = product319.z + dot(g_sh9[5], product318);

                        if (ShGridQuality == 0)
                        {
                            product320 = lerp(shGrid3DSample10.xyz, g_sh9[6].xyz, blended58) * sum296;
                            sum303 = product320.x + dot(lerp(g_shGrid3D.SampleLevel(g_SH3DSml_shared,
                                float3(sum295, 0.4375), 0.0), g_sh9[3], blended58), product318);
                            sum305 = product320.z + dot(lerp(g_shGrid3D.SampleLevel(g_SH3DSml_shared,
                                float3(sum295, 0.6875), 0.0), g_sh9[5], blended58), product318);
                            dotProduct67 += sum297;
                            dotProduct68 += sum298;
                            dotProduct69 += sum299;
                        }
                    }

                    float blended59;
                    float4 shGrid3DSample11;

                    if (ShGridQuality == 0 || ShGridQuality == 2)
                    {
                        shGrid3DSample11 = g_shGrid3D.SampleLevel(g_SH3DSml_shared,
                            float3(sum295, ShGridQuality == 0 ? 0.5625 : 0.9375), 0.0);

                        if (ShGridQuality == 2)
                        {
                            blended59 = lerp(dot(shGrid3DSample11, float4(1.0, direction)), 1.0, blended58);
                        }
                    }

                    float sum306, sum307, sum308;

                    if (ShGridQuality >= 2)
                    {
                        float dotProduct70 = dot(g_sh9[0].yzw, direction);
                        float dotProduct71 = dot(g_sh9[1].yzw, direction);
                        float dotProduct72 = dot(g_sh9[2].yzw, direction);

                        sum300 = dotProduct70 + g_sh9[0].x;
                        sum301 = dotProduct71 + g_sh9[1].x;
                        sum302 = dotProduct72 + g_sh9[2].x;
                        sum306 = g_sh9[0].x - dotProduct70;
                        sum307 = g_sh9[1].x - dotProduct71;
                        sum308 = g_sh9[2].x - dotProduct72;
                    }
                    else if (ShGridQuality == 0)
                    {
                        sum300 += sum303;
                    }

                    if (ShGridQuality == 3)
                    {
                        sum300 += sum297;
                    }
                    else if (ShGridQuality == 0)
                    {
                        sum302 += sum305;
                    }

                    if (ShGridQuality == 3)
                    {
                        sum302 += sum299;
                    }

                    float value272 = max(sum300, 0.0001);
                    float value274 = max(sum302, 0.0001);
                    float product321 = value20 * value272;
                    float product323 = value20 * value274;

                    if (ShGridQuality == 2)
                    {
                        product321 *= blended59;
                        product323 *= blended59;
                    }

                    float product330 = power.x * product321;
                    float product332 = power.z * product323;
                    float sum304;

                    if (ShGridQuality == 0)
                    {
                        sum304 = product320.y + dot(lerp(shGrid3DSample11, g_sh9[4], blended58), product318);
                        sum301 += sum304;
                    }
                    else if (ShGridQuality == 3)
                    {
                        sum301 += sum298;
                    }

                    float value273 = max(sum301, 0.0001);
                    float product322 = value20 * value273;

                    if (ShGridQuality == 2)
                    {
                        product322 *= blended59;
                    }

                    float product331 = power.y * product322;

                    if (ShGridQuality == 0)
                    {
                        sum309 += sum303;
                    }
                    else if (ShGridQuality == 3)
                    {
                        sum309 = sum297 + sum306;
                    }

                    if (ShGridQuality == 0)
                    {
                        sum310 += sum304;
                    }
                    else if (ShGridQuality == 3)
                    {
                        sum310 = sum298 + sum307;
                    }

                    if (ShGridQuality == 0)
                    {
                        sum311 += sum305;
                    }
                    else if (ShGridQuality == 3)
                    {
                        sum311 = sum299 + sum308;
                    }

                    float value282;

                    if (ShGridQuality != 2)
                    {
                        value282 = max(sum309, 0.0001);
                    }
                    else
                    {
                        value282 = blended59 * max(sum306, 0.0001);
                    }

                    float value283;

                    if (ShGridQuality != 2)
                    {
                        value283 = max(sum310, 0.0001);
                    }
                    else
                    {
                        value283 = blended59 * max(sum307, 0.0001);
                    }

                    float value284;

                    if (ShGridQuality != 2)
                    {
                        value284 = max(sum311, 0.0001);
                    }
                    else
                    {
                        value284 = blended59 * max(sum308, 0.0001);
                    }

                    float value278;

                    if (ShGridQuality <= 1)
                    {
                        blended59 = min(value272 / max(dotProduct67, 0.0001), 1.0);
                        value278 = min(value273 / max(dotProduct68, 0.0001), 1.0);
                    }
                    else if (ShGridQuality == 2)
                    {
                        value278 = blended59;
                    }

                    float value279;

                    if (ShGridQuality <= 1)
                    {
                        value279 = min(value274 / max(dotProduct69, 0.0001), 1.0);
                    }
                    else if (ShGridQuality == 2)
                    {
                        value279 = blended59;
                    }

                    float product326, product327, product328;

                    if (ShGridQuality != 3)
                    {
                        product326 = value276.x * blended59;
                        product327 = value276.y * value278;
                        product328 = value276.z * value279;
                    }
                    else
                    {
                        product326 = value276.x;
                        product327 = value276.y;
                        product328 = value276.z;
                    }

                    float sum313;

                    if (g_enableSSR)
                    {
                        float value280 = min(pow(1.0 - gBufferChannel0Sample.y, 2.27) * 7.6625, 1.0);
                        float4 sSRMapSample5 = tex2Dlod(g_SSRtextureSmlSampler,
                            float4(min(product, g_DRRParams.xy - g_DRRParams.zw), 0.0, value280 * g_SSRparams.y));
                        float factor50 = saturate(sSRMapSample5.w / (sSRMapSample5.w + 0.033333335));
                        float product329 = factor50 * factor50;

                        sum313 = product329 * product329 * 1.13 - value280
                            * min(abs(dotProduct64) * abs(dotProduct64), 1.0);

                        float factor51 = saturate(sum313);
                        float3 blended63;

                        if (ShGridQuality == 3)
                        {
                            blended63 = lerp(value276, sSRMapSample5.xyz, factor51);
                        }
                        else
                        {
                            product326 += factor51 * (sSRMapSample5.x - value276.x * blended59);
                        }

                        if (ShGridQuality == 3)
                        {
                            product326 = blended63.x;
                        }
                        else
                        {
                            product327 += factor51 * (sSRMapSample5.y - value276.y * value278);
                        }

                        if (ShGridQuality == 3)
                        {
                            product327 = blended63.y;
                        }
                        else
                        {
                            product328 += factor51 * (sSRMapSample5.z - value276.z * value279);
                        }

                        if (ShGridQuality == 3)
                        {
                            product328 = blended63.z;
                        }
                    }
                    else
                    {
                        sum313 = 0.0;
                    }

                    float blended64 = lerp(blended57, min(blended57, 0.045), (1.0 - sum313)
                        * (condition53 ? 1.0 : 0.0));
                    float product369 = blended64
                        * (sum294.x * (factor49 * (product326 - product321 * power.x) + product330));

                    sum353 = (product330 * factor52
                        + (condition53 ? (condition58 ? product324 * (value282 * product333.x) : 0.0) : 0.0))
                        * value285 + value281 * product369;

                    float product370 = blended64
                        * (sum294.y * (factor49 * (product327 - product322 * power.y) + product331));

                    sum354 = (product331 * factor52
                        + (condition53 ? (condition58 ? product324 * (value283 * product333.y) : 0.0) : 0.0))
                        * value285 + value281 * product370;

                    float product371 = blended64
                        * (sum294.z * (factor49 * (product328 - product323 * power.z) + product332));

                    sum355 = (product332 * factor52
                        + (condition53 ? (condition58 ? product324 * (value284 * product333.z) : 0.0) : 0.0))
                        * value285 + value281 * product371;
                }

                if (!EnableShadows)
                {
                    if (0.0 < value17)
                    {
                        float product386, value330;
                        float2 product385;
                        float3 sum364, product426;

                        if (!CustomShadingModel)
                        {
                            bool condition65 = g_lightingQuality >= 2;
                            float sum356 = sum293 * sum293 + max(0.3 - abs(gBufferChannel0Sample.y) * 1.3, 0.0);
                            float value317 = max(sum356, 0.01597927);
                            float factor62 = saturate(value317 * value317 + g_sunAngularSize * 0.33333334);
                            float product372 = factor62 * factor62;
                            float sum357 = (factor48 * product372 - factor48) * factor48 + 1.0;
                            float ratio35 = product372 / (sum357 * sum357 * 3.1415925);
                            float product373 = factor62 * 0.5;
                            float sum358 = 1.0 - factor62 * 0.5;
                            float value318 = condition65 ? 0.25 / max(abs(dotProduct64), factor47) : 0.25
                                / ((abs(dotProduct64) * sum358 + product373) * (factor47 * sum358 + product373)
                                + 1.1755e-38);
                            float value319 = exp2(dotProduct66 * (dotProduct66 * -5.55473 - 6.98316));
                            float3 value320 = condition65 ? sum294 * lerp(power1, 1.0, value319)
                                : (1.0 - power1 * sum294) * value319 + power1 * sum294;
                            float sum359 = sum356 * (dotProduct66 * dotProduct66) * 2.5 - 1.0;
                            float value321 = exp2(abs(dotProduct64) * (abs(dotProduct64) * -5.55473 - 6.98316));
                            float value322 = exp2(factor47 * (factor47 * -5.55473 - 6.98316));
                            float product374 = (condition65 ? 0.3183099 : (sum359 * value322 + 1.0)
                                * (sum359 * value321 + 1.0) * 0.3183099) * (1.0 - value271);
                            float value329;
                            float2 value328;

                            if (condition53)
                            {
                                float factor63 = saturate(dot(direction12, g_sunLight.m_dir));
                                float3 product375 = (value268
                                    * (value266 * (condition4 ? 1.0 : condition2 ? speedTreePropertyAtlasSample.xyz
                                    : 0.0) - 1.0) + 1.0) * value266;
                                float3 product376 = value12 * product375;
                                float product378, sum361, value323;
                                float3 product382;

                                if (TransmissionType == 2)
                                {
                                    float sum360 = (1.0 - value12) * 0.2 + 0.8;
                                    float product377 = sum360 * sum360;

                                    product378 = product377 * product377;
                                    sum361 = (factor63 * product378 - factor63) * factor63 + 1.0;

                                    float sum362 = dotProduct65 * 0.5 + 0.5;
                                    float3 sum363 = 1.0 - product375 * value12;
                                    float3 product380 = sum363 * 4.0;

                                    product382 = (factor47 * sum363 + product376)
                                        * (min(sum362 * sum362 + 0.75, 1.0) * product380 - product380 + 1.0);
                                }
                                else
                                {
                                    value323 = factor63 * factor63;
                                }

                                if (TransmissionType == 2)
                                {
                                    value323 = product378 / (sum361 * sum361 * 3.1415925);
                                }

                                float3 product379 = saturate(-dotProduct65) * (value323 * product376);
                                float value325;

                                if (TransmissionType == 1)
                                {
                                    value325 = lerp(value12, 1.0, factor47);
                                }
                                else
                                {
                                    value325 = product382.x;
                                }

                                float product384 = value267 * (value325 - factor47);
                                float value324;
                                float3 product381, product383;

                                if (TransmissionType == 1)
                                {
                                    product381 = product379 * 0.47746485;
                                    product383 = product375 * 0.3183099;
                                    value324 = product381.z;
                                }
                                else
                                {
                                    value324 = product379.x;
                                }

                                float value326;

                                if (TransmissionType == 1)
                                {
                                    value326 = product383.z;
                                }
                                else
                                {
                                    value326 = 0.3183099;
                                }

                                float2 value327;

                                if (TransmissionType == 1)
                                {
                                    value327 = product383.xy * (product384 + product381.xy);
                                }
                                else
                                {
                                    value327 = (value267 * (product382.zy - factor47) + product379.zy) * 0.3183099;
                                }

                                value329 = condition58 ? value326 * (product384 + value324) : 0.0;
                                value328 = condition58 ? value327 : 0.0;
                            }
                            else
                            {
                                value329 = 0.0;
                                value328 = 0.0;
                            }

                            sum364 = factor47 * product374 * power * value285 + factor47
                                * (value281 * (ratio35 * value318) * value320);
                            product385 = value328 * value285;
                            product386 = value329 * value285;

                            if (TransmissionType == 1)
                            {
                                value330 = product385.x;
                            }
                            else
                            {
                                value330 = product386;
                                product386 = product385.x;
                            }
                        }
                        else
                        {
                            float3 value359;

                            if (condition59)
                            {
                                float value331 = max(1.0 - gBufferChannel0Sample.y * gBufferChannel0Sample.y,
                                    0.003921569);
                                float sum365 = 1.5707963 - abs(dotProduct64) * 0.156583;
                                float value332 = sqrt(1.0 - abs(dotProduct64));
                                float value333 = dotProduct64 >= 0.0 ? value332 * sum365 : 3.1415925 - sum365
                                    * value332;
                                float sum366 = 1.5707963 - abs(dotProduct65) * 0.156583;
                                float sum367 = 1.0 - abs(dotProduct65);
                                float value334 = sqrt(sum367);
                                float product387 = sum366 * value334;
                                bool condition66 = dotProduct65 >= 0.0;
                                float value335 = cos(abs(1.5707963 - value333
                                    - (1.5707963 - (condition66 ? product387 : 3.1415925 - sum366 * value334))) * 0.5);
                                float3 sum368 = -dotProduct65 * direction - g_sunLight.m_dir.yzx;
                                float3 sum369 = direction12.yzx - dotProduct64 * direction;
                                float product388 = dot(sum368.zxy, sum369.zxy)
                                    * rsqrt(dot(sum368.zxy, sum368.zxy) * dot(sum369.zxy, sum369.zxy) + 0.0001);
                                float3 sum370 = product388 * float3(0.5, -3.65, 17.0) + float3(0.5, -3.98, -16.78);
                                float2 ratio36 = float2(1.19, 0.8) / value335;
                                float product389 = value331 * value331;
                                float3 product390 = product389 * float3(0.5, 1.2533141, 5.0132565);
                                float sum371 = product389 * 2.0;
                                float2 sum372 = dotProduct64 + dotProduct65 + float2(-0.035, -0.14);
                                float2 product391 = sum372 * sum372 * -0.5;
                                float product392 = product390.x * product390.x;
                                float ratio37 = 1.0 / (value335 * 0.36 + ratio36.x);
                                float product393 = (ratio37 * (0.6 - product388 * 0.8) + 1.0)
                                    * sqrt(saturate(sum370.x));
                                float sum373 = 1.0 - value335 * sqrt(max(1.0 - product393 * product393, 0.0));
                                float product394 = sum373 * sum373;
                                float sum374 = 1.0 - (sum373 * (product394 * product394) * 0.9534794 + 0.04652057);
                                float product395 = ratio37 * product393;
                                float3 value336 = exp2(product1
                                    * (sqrt(1.0 - product395 * product395) * 0.5 / value335));
                                float2 value337 = exp2(sum370.yz * 1.442695);
                                float product396 = sum374 * sum374
                                    * (exp2(product391.x / product392 * 1.442695) / product390.y * value337.x);
                                float ratio38 = exp2(product391.y / (sum371 * sum371) * 1.442695) / product390.z;
                                float sum375 = 1.0 - value335 * 0.5;
                                float product397 = sum375 * sum375;
                                float sum376 = sum375 * (product397 * product397) * 0.9534794 + 0.04652057;
                                float sum377 = 1.0 - sum376;
                                float product398 = sum377 * sum377;
                                float3 sum378 = product396 * value336 + exp2(product1 * ratio36.y)
                                    * (sum376 * product398 * (value337.y * ratio38));
                                float sum379 = dot(normalize(sum369.zxy), -g_sunLight.m_dir) + 1.0;

                                value17 *= saturate(value20 * 2.0 + abs(dotProduct65) - 1.0);
                                value359 = -min(-(value286
                                    * (power1 * (lerp(saturate(sum379 * 0.25), sum367, 0.33) * 0.3183099)) + sum378),
                                    0.0);
                            }
                            else
                            {
                                bool condition67 = g_lightingQuality >= 2;
                                float sum380 = 1.0 - gBufferChannel0Sample.y * gBufferChannel0Sample.y;
                                float sum381 = sum380 * sum380 + max(0.3 - abs(gBufferChannel0Sample.y) * 1.3, 0.0);
                                float value338 = min(power1 * power1 * 3.2, 1.0);
                                float3 sum382 = value338 * (power / (value265 + 0.004) - 1.0) + 1.0;
                                float value339 = max(sum381, 0.01597927);
                                float factor64 = saturate(value339 * value339 + g_sunAngularSize * 0.33333334);
                                float product399 = factor64 * factor64;
                                float sum383 = (factor48 * product399 - factor48) * factor48 + 1.0;
                                float ratio39 = product399 / (sum383 * sum383 * 3.1415925);
                                float product400 = factor64 * 0.5;
                                float sum384 = 1.0 - factor64 * 0.5;
                                float value340 = condition67 ? 0.25 / max(abs(dotProduct64), factor47) : 0.25
                                    / ((abs(dotProduct64) * sum384 + product400) * (factor47 * sum384 + product400)
                                    + 1.1755e-38);
                                float value341 = exp2(dotProduct66 * (dotProduct66 * -5.55473 - 6.98316));
                                float3 product401 = sum382 * lerp(power1, 1.0, value341);
                                bool4 condition68 = value270 == float4(2.0, 3.0, 4.0, 5.0);
                                float value342 = max(1.0 - sum381 * sum381, 0.001);
                                float sum385 = 1.0001 - factor48 * factor48;
                                float product402 = sum385 * sum385;
                                float product403 = -(factor48 * factor48 / sum385) / value342 * 1.442695;
                                float blended76 = lerp(ratio39, (exp2(product403) * 4.0 / product402 + 1.0)
                                    / (value342 * 4.0 + 1.0), value12);
                                float sum386 = abs(dotProduct64) + factor47;
                                float3 value343 = condition68.x ? lerp(lerp(power1, power, power1), 1.0, value341)
                                    : condition67 ? product401 : (1.0 - power1 * sum382) * value341 + sum382 * power1;
                                float sum387 = sum381 * (dotProduct66 * dotProduct66) * 2.5 - 1.0;
                                float product404 = abs(dotProduct64) * (abs(dotProduct64) * -5.55473 - 6.98316);
                                float product405 = factor47 * (factor47 * -5.55473 - 6.98316);
                                float value344 = condition67 ? 0.3183099 : (sum387 * exp2(product405) + 1.0)
                                    * (sum387 * exp2(product404) + 1.0) * 0.3183099;
                                float sum388 = 1.0 - (condition68.x ? power1 : value338);
                                float product406 = value344 * sum388;
                                float product407 = (condition68.x
                                    ? lerp(value340, 1.0 / ((sum386 - factor47 * abs(dotProduct64)) * 4.0), value12)
                                    : value340) * (condition68.x ? blended76 : ratio39);
                                float value345 = min(power1 * 50.0, 1.0);
                                float value352;
                                float2 value351;

                                if (condition53)
                                {
                                    float factor65 = saturate(dot(direction12, g_sunLight.m_dir));
                                    float3 product408 = (value268
                                        * (value266 * (condition4 ? 1.0 : condition2 ? speedTreePropertyAtlasSample.xyz
                                        : 0.0) - 1.0) + 1.0) * value266;
                                    float3 product409 = value12 * product408;
                                    bool condition69 = value13 == (TransmissionType == 1 ? 1 : 2);
                                    float product411, sum390, value346;
                                    float3 product414;

                                    if (TransmissionType == 2)
                                    {
                                        float sum389 = (1.0 - value12) * 0.2 + 0.8;
                                        float product410 = sum389 * sum389;

                                        product411 = product410 * product410;
                                        sum390 = (factor65 * product411 - factor65) * factor65 + 1.0;

                                        float sum391 = dotProduct65 * 0.5 + 0.5;
                                        float3 sum392 = 1.0 - product408 * value12;
                                        float3 product413 = sum392 * 4.0;

                                        product414 = (factor47 * sum392 + product409)
                                            * (min(sum391 * sum391 + 0.75, 1.0) * product413 - product413 + 1.0);
                                    }
                                    else
                                    {
                                        value346 = factor65 * factor65;
                                    }

                                    if (TransmissionType == 2)
                                    {
                                        value346 = product411 / (sum390 * sum390 * 3.1415925);
                                    }

                                    float3 product412 = saturate(-dotProduct65) * (value346 * product409);
                                    float value348;

                                    if (TransmissionType == 1)
                                    {
                                        value348 = lerp(value12, 1.0, factor47);
                                    }
                                    else
                                    {
                                        value348 = product414.x;
                                    }

                                    float product417 = value267 * (value348 - factor47);
                                    float value347;
                                    float3 product415, product416;

                                    if (TransmissionType == 1)
                                    {
                                        product415 = product412 * 0.47746485;
                                        product416 = product408 * 0.3183099;
                                        value347 = product415.z;
                                    }
                                    else
                                    {
                                        value347 = product412.x;
                                    }

                                    float value349;

                                    if (TransmissionType == 1)
                                    {
                                        value349 = product416.z;
                                    }
                                    else
                                    {
                                        value349 = 0.3183099;
                                    }

                                    float2 value350;

                                    if (TransmissionType == 1)
                                    {
                                        value350 = (product417 + product415.xy) * product416.xy;
                                    }
                                    else
                                    {
                                        value350 = (value267 * (product414.zy - factor47) + product412.zy) * 0.3183099;
                                    }

                                    value352 = condition69 ? (product417 + value347) * value349 : 0.0;
                                    value351 = condition69 ? value350 : 0.0;
                                }
                                else
                                {
                                    value352 = 0.0;
                                    value351 = 0.0;
                                }

                                float3 value355;

                                if (0.01 < factor55 && (condition68.z || condition68.y))
                                {
                                    float sum393 = factor47 + 0.00001;
                                    float value353 = min(abs(dotProduct64) + 0.00001, 1.0);
                                    float value354 = min(factor48 + 0.00001, 1.0);
                                    float sum394 = 1.0 - value354 * value354;
                                    float product418 = pow(sum394, 0.625) * 1.625
                                        * (1.0 / ((value353 + dotProduct65 - dotProduct65 * value353) * 4.0));
                                    float product419 = value353 * g_pbrParams.mossGrassSheenFactor;
                                    float sum395 = 1.0 - saturate(dotProduct66 + 0.00001);
                                    float product420 = sum395 * sum395;
                                    float product421 = product420 * product420;

                                    value355 = factor55 * (product418 * g_pbrParams.mossDirectMult
                                        + (condition68.z ? product419 : sum395 * product421 / sum393)
                                        * g_pbrParams.mossSheenFactor - value344 * sum388) + product406;
                                }
                                else
                                {
                                    value355 = product406;
                                }

                                if (0.01 < factor57 && condition68.w)
                                {
                                    float value356 = min(abs(dotProduct64) + 0.00001, 1.0);
                                    float dotProduct89 = dot(direction12, -g_sunLight.m_dir);
                                    float sum396 = 1.0 / ((1.0 - dotProduct89)
                                        * rsqrt(1.0 - dotProduct89 * dotProduct89) * 1.0050251 + 1.0) + 1.0;
                                    float sum397 = -dotProduct89 * -0.634 + 1.0;
                                    float ratio40 = 0.59804404 / max(sum397 * sum397, 1e-37);
                                    float product422 = (value356 * 2.0 + 1.0) * (dotProduct65 * 2.0 + 1.0);
                                    float product423 = (ratio40 * sum396 + product422
                                        / ((value356 * 0.14142129 + 1.0) * (dotProduct65 * 0.14142129 + 1.0)) - 1.0)
                                        * 0.995;
                                    float sum398 = dotProduct65 + value356;

                                    value355 = lerp(value355, product423 / (sum398 + 0.00001)
                                        * g_pbrParams.snowDirectMult * 0.079577476, factor57
                                        * (1.0 - (dotProduct89 * 0.5 + 0.5)));
                                }

                                float value357 = condition8 ? 0.0 : 1.0;
                                float3 sum399 = max(factor47 * value355, 0.0) * power * value357 + factor47
                                    * (product407 * value345 * value343);
                                float2 product424 = value351 * value357;
                                float product425 = value352 * value357;
                                float value358;

                                if (TransmissionType == 1)
                                {
                                    value358 = product424.x;
                                }
                                else
                                {
                                    value358 = product425;
                                    product425 = product424.x;
                                }

                                value359 = float3(value358 + sum399.x, product424.y + sum399.y, product425 + sum399.z);
                            }

                            product426 = product316 * value359 * value17;
                            sum354 += product426.y;
                        }

                        if (!CustomShadingModel)
                        {
                            sum354 += product316.y * (product385.y + sum364.y) * value17;
                        }
                        else
                        {
                            sum353 += product426.x;
                        }

                        if (!CustomShadingModel)
                        {
                            sum353 += product316.x * (value330 + sum364.x) * value17;
                        }
                        else
                        {
                            sum355 += product426.z;
                        }

                        if (!CustomShadingModel)
                        {
                            sum355 += product316.z * (product386 + sum364.z) * value17;
                        }
                    }
                }
                else if (0.0 < value239)
                {
                    float product441, value373;
                    float2 product440;
                    float3 sum408, product481;

                    if (!CustomShadingModel)
                    {
                        bool condition70 = g_lightingQuality >= 2;
                        float sum400 = sum293 * sum293 + max(0.3 - abs(gBufferChannel0Sample.y) * 1.3, 0.0);
                        float value360 = max(sum400, 0.01597927);
                        float factor66 = saturate(value360 * value360 + g_sunAngularSize * 0.33333334);
                        float product427 = factor66 * factor66;
                        float sum401 = (factor48 * product427 - factor48) * factor48 + 1.0;
                        float ratio41 = product427 / (sum401 * sum401 * 3.1415925);
                        float product428 = factor66 * 0.5;
                        float sum402 = 1.0 - factor66 * 0.5;
                        float value361 = condition70 ? 0.25 / max(abs(dotProduct64), factor47) : 0.25
                            / ((abs(dotProduct64) * sum402 + product428) * (factor47 * sum402 + product428)
                            + 1.1755e-38);
                        float value362 = exp2(dotProduct66 * (dotProduct66 * -5.55473 - 6.98316));
                        float3 value363 = condition70 ? sum294 * lerp(power1, 1.0, value362) : (1.0 - power1 * sum294)
                            * value362 + power1 * sum294;
                        float sum403 = sum400 * (dotProduct66 * dotProduct66) * 2.5 - 1.0;
                        float value364 = exp2(abs(dotProduct64) * (abs(dotProduct64) * -5.55473 - 6.98316));
                        float value365 = exp2(factor47 * (factor47 * -5.55473 - 6.98316));
                        float product429 = (condition70 ? 0.3183099 : (sum403 * value365 + 1.0)
                            * (sum403 * value364 + 1.0) * 0.3183099) * (1.0 - value271);
                        float value372;
                        float2 value371;

                        if (condition53)
                        {
                            float factor67 = saturate(dot(direction12, g_sunLight.m_dir));
                            float3 product430 = (value268
                                * (value266 * (condition4 ? 1.0 : condition2 ? speedTreePropertyAtlasSample3.xyz : 0.0)
                                - 1.0) + 1.0) * value266;
                            float3 product431 = value12 * product430;
                            float product433, sum405, value366;
                            float3 product437;

                            if (TransmissionType == 2)
                            {
                                float sum404 = (1.0 - value12) * 0.2 + 0.8;
                                float product432 = sum404 * sum404;

                                product433 = product432 * product432;
                                sum405 = (factor67 * product433 - factor67) * factor67 + 1.0;

                                float sum406 = dotProduct65 * 0.5 + 0.5;
                                float3 sum407 = 1.0 - product430 * value12;
                                float3 product435 = sum407 * 4.0;

                                product437 = (factor47 * sum407 + product431)
                                    * (min(sum406 * sum406 + 0.75, 1.0) * product435 - product435 + 1.0);
                            }
                            else
                            {
                                value366 = factor67 * factor67;
                            }

                            if (TransmissionType == 2)
                            {
                                value366 = product433 / (sum405 * sum405 * 3.1415925);
                            }

                            float3 product434 = saturate(-dotProduct65) * (value366 * product431);
                            float value368;

                            if (TransmissionType == 1)
                            {
                                value368 = lerp(value12, 1.0, factor47);
                            }
                            else
                            {
                                value368 = product437.x;
                            }

                            float product439 = value267 * (value368 - factor47);
                            float value367;
                            float3 product436, product438;

                            if (TransmissionType == 1)
                            {
                                product436 = product434 * 0.47746485;
                                product438 = product430 * 0.3183099;
                                value367 = product436.z;
                            }
                            else
                            {
                                value367 = product434.x;
                            }

                            float value369;

                            if (TransmissionType == 1)
                            {
                                value369 = product438.z;
                            }
                            else
                            {
                                value369 = 0.3183099;
                            }

                            float2 value370;

                            if (TransmissionType == 1)
                            {
                                value370 = product438.xy * (product439 + product436.xy);
                            }
                            else
                            {
                                value370 = (value267 * (product437.zy - factor47) + product434.zy) * 0.3183099;
                            }

                            value372 = condition58 ? value369 * (product439 + value367) : 0.0;
                            value371 = condition58 ? value370 : 0.0;
                        }
                        else
                        {
                            value372 = 0.0;
                            value371 = 0.0;
                        }

                        sum408 = factor47 * product429 * power * value285 + factor47
                            * (value281 * (ratio41 * value361) * value363);
                        product440 = value371 * value285;
                        product441 = value372 * value285;

                        if (TransmissionType == 1)
                        {
                            value373 = product440.x;
                        }
                        else
                        {
                            value373 = product441;
                            product441 = product440.x;
                        }
                    }
                    else
                    {
                        float3 value401;

                        if (condition59)
                        {
                            float value374 = max(1.0 - gBufferChannel0Sample.y * gBufferChannel0Sample.y, 0.003921569);
                            float sum409 = 1.5707963 - abs(dotProduct64) * 0.156583;
                            float value375 = sqrt(1.0 - abs(dotProduct64));
                            float sum410 = 1.5707963
                                - (dotProduct64 >= 0.0 ? sum409 * value375 : 3.1415925 - sum409 * value375);
                            float sum411 = 1.5707963 - abs(dotProduct65) * 0.156583;
                            float sum412 = 1.0 - abs(dotProduct65);
                            float value376 = sqrt(sum412);
                            float product442 = sum411 * value376;
                            float value377 = cos(abs(sum410
                                - (1.5707963 - (dotProduct65 >= 0.0 ? product442 : 3.1415925 - sum411 * value376)))
                                * 0.5);
                            float3 sum413 = -dotProduct65 * direction - g_sunLight.m_dir.yzx;
                            float3 sum414 = direction12.yzx - dotProduct64 * direction;
                            float product443 = dot(sum413.zxy, sum414.zxy)
                                * rsqrt(dot(sum413.zxy, sum413.zxy) * dot(sum414.zxy, sum414.zxy) + 0.0001);
                            float3 sum415 = product443 * float3(0.5, -3.65, 17.0) + float3(0.5, -3.98, -16.78);
                            float2 ratio42 = float2(1.19, 0.8) / value377;
                            float product444 = value374 * value374;
                            float3 product445 = product444 * float3(0.5, 1.2533141, 5.0132565);
                            float sum416 = product444 * 2.0;
                            float2 sum417 = dotProduct64 + dotProduct65 + float2(-0.035, -0.14);
                            float2 product446 = sum417 * sum417 * -0.5;
                            float product447 = product445.x * product445.x;
                            float ratio43 = 1.0 / (value377 * 0.36 + ratio42.x);
                            float product448 = (ratio43 * (0.6 - product443 * 0.8) + 1.0) * sqrt(saturate(sum415.x));
                            float sum418 = 1.0 - value377 * sqrt(max(1.0 - product448 * product448, 0.0));
                            float product449 = sum418 * sum418;
                            float sum419 = 1.0 - (sum418 * (product449 * product449) * 0.9534794 + 0.04652057);
                            float product450 = ratio43 * product448;
                            float3 value378 = exp2(product1 * (sqrt(1.0 - product450 * product450) * 0.5 / value377));
                            float2 value379 = exp2(sum415.yz * 1.442695);
                            float product451 = sum419 * sum419
                                * (exp2(product446.x / product447 * 1.442695) / product445.y * value379.x);
                            float ratio44 = exp2(product446.y / (sum416 * sum416) * 1.442695) / product445.z;
                            float sum420 = 1.0 - value377 * 0.5;
                            float product452 = sum420 * sum420;
                            float sum421 = sum420 * (product452 * product452) * 0.9534794 + 0.04652057;
                            float sum422 = 1.0 - sum421;
                            float product453 = sum422 * sum422;
                            float3 sum423 = product451 * value378 + exp2(product1 * ratio42.y)
                                * (sum421 * product453 * (value379.y * ratio44));
                            float sum424 = dot(normalize(sum414.zxy), -g_sunLight.m_dir) + 1.0;

                            value239 *= saturate(value20 * 2.0 + abs(dotProduct65) - 1.0);
                            value401 = -min(-(value286
                                * (power1 * (lerp(saturate(sum424 * 0.25), sum412, 0.33) * 0.3183099)) + sum423), 0.0);
                        }
                        else
                        {
                            bool condition71 = g_lightingQuality >= 2;
                            float sum425 = 1.0 - gBufferChannel0Sample.y * gBufferChannel0Sample.y;
                            float sum426 = sum425 * sum425 + max(0.3 - abs(gBufferChannel0Sample.y) * 1.3, 0.0);
                            float value380 = min(power1 * power1 * 3.2, 1.0);
                            float3 sum427 = value380 * (power / (value265 + 0.004) - 1.0) + 1.0;
                            float value381 = max(sum426, 0.01597927);
                            float factor68 = saturate(value381 * value381 + g_sunAngularSize * 0.33333334);
                            float product454 = factor68 * factor68;
                            float sum428 = (factor48 * product454 - factor48) * factor48 + 1.0;
                            float ratio45 = product454 / (sum428 * sum428 * 3.1415925);
                            float product455 = factor68 * 0.5;
                            float sum429 = 1.0 - factor68 * 0.5;
                            float value382 = condition71 ? 0.25 / max(abs(dotProduct64), factor47) : 0.25
                                / ((abs(dotProduct64) * sum429 + product455) * (factor47 * sum429 + product455)
                                + 1.1755e-38);
                            float value383 = exp2(dotProduct66 * (dotProduct66 * -5.55473 - 6.98316));
                            float3 product456 = sum427 * lerp(power1, 1.0, value383);
                            bool4 condition72 = value270 == float4(2.0, 3.0, 4.0, 5.0);
                            float value384 = max(1.0 - sum426 * sum426, 0.001);
                            float sum430 = 1.0001 - factor48 * factor48;
                            float product457 = sum430 * sum430;
                            float product458 = -(factor48 * factor48 / sum430) / value384 * 1.442695;
                            float blended77 = lerp(ratio45, (exp2(product458) * 4.0 / product457 + 1.0)
                                / (value384 * 4.0 + 1.0), value12);
                            float sum431 = abs(dotProduct64) + factor47;
                            float3 value385 = condition72.x ? lerp(lerp(power1, power, power1), 1.0, value383)
                                : condition71 ? product456 : (1.0 - power1 * sum427) * value383 + power1 * sum427;
                            float sum432 = sum426 * (dotProduct66 * dotProduct66) * 2.5 - 1.0;
                            float product459 = abs(dotProduct64) * (abs(dotProduct64) * -5.55473 - 6.98316);
                            float product460 = factor47 * (factor47 * -5.55473 - 6.98316);
                            float value386 = condition71 ? 0.3183099 : (sum432 * exp2(product460) + 1.0)
                                * (sum432 * exp2(product459) + 1.0) * 0.3183099;
                            float sum433 = 1.0 - (condition72.x ? power1 : value380);
                            float product461 = value386 * sum433;
                            float product462 = (condition72.x
                                ? lerp(value382, 1.0 / ((sum431 - factor47 * abs(dotProduct64)) * 4.0), value12)
                                : value382) * (condition72.x ? blended77 : ratio45);
                            float value387 = min(power1 * 50.0, 1.0);
                            float value394;
                            float2 value393;

                            if (condition53)
                            {
                                float factor69 = saturate(dot(direction12, g_sunLight.m_dir));
                                float3 product463 = (value268
                                    * (value266 * (condition4 ? 1.0 : condition2 ? speedTreePropertyAtlasSample3.xyz
                                    : 0.0) - 1.0) + 1.0) * value266;
                                float3 product464 = value12 * product463;
                                bool condition73 = value13 == (TransmissionType == 1 ? 1 : 2);
                                float product466, sum435, value388;
                                float3 product469;

                                if (TransmissionType == 2)
                                {
                                    float sum434 = (1.0 - value12) * 0.2 + 0.8;
                                    float product465 = sum434 * sum434;

                                    product466 = product465 * product465;
                                    sum435 = (factor69 * product466 - factor69) * factor69 + 1.0;

                                    float sum436 = dotProduct65 * 0.5 + 0.5;
                                    float3 sum437 = 1.0 - product463 * value12;
                                    float3 product468 = sum437 * 4.0;

                                    product469 = (factor47 * sum437 + product464)
                                        * (min(sum436 * sum436 + 0.75, 1.0) * product468 - product468 + 1.0);
                                }
                                else
                                {
                                    value388 = factor69 * factor69;
                                }

                                if (TransmissionType == 2)
                                {
                                    value388 = product466 / (sum435 * sum435 * 3.1415925);
                                }

                                float3 product467 = saturate(-dotProduct65) * (value388 * product464);
                                float value390;

                                if (TransmissionType == 1)
                                {
                                    value390 = lerp(value12, 1.0, factor47);
                                }
                                else
                                {
                                    value390 = product469.x;
                                }

                                float product472 = value267 * (value390 - factor47);
                                float value389;
                                float3 product470, product471;

                                if (TransmissionType == 1)
                                {
                                    product470 = product467 * 0.47746485;
                                    product471 = product463 * 0.3183099;
                                    value389 = product470.z;
                                }
                                else
                                {
                                    value389 = product467.x;
                                }

                                float value391;

                                if (TransmissionType == 1)
                                {
                                    value391 = product471.z;
                                }
                                else
                                {
                                    value391 = 0.3183099;
                                }

                                float2 value392;

                                if (TransmissionType == 1)
                                {
                                    value392 = product471.xy * (product472 + product470.xy);
                                }
                                else
                                {
                                    value392 = (value267 * (product469.zy - factor47) + product467.zy) * 0.3183099;
                                }

                                value394 = condition73 ? value391 * (product472 + value389) : 0.0;
                                value393 = condition73 ? value392 : 0.0;
                            }
                            else
                            {
                                value394 = 0.0;
                                value393 = 0.0;
                            }

                            float3 value397;

                            if ((condition72.z || condition72.y) && 0.01 < factor55)
                            {
                                float sum438 = factor47 + 0.00001;
                                float value395 = min(abs(dotProduct64) + 0.00001, 1.0);
                                float value396 = min(factor48 + 0.00001, 1.0);
                                float sum439 = 1.0 - value396 * value396;
                                float product473 = pow(sum439, 0.625) * 1.625
                                    * (1.0 / ((value395 + dotProduct65 - dotProduct65 * value395) * 4.0));
                                float product474 = value395 * g_pbrParams.mossGrassSheenFactor;
                                float sum440 = 1.0 - saturate(dotProduct66 + 0.00001);
                                float product475 = sum440 * sum440;
                                float product476 = product475 * product475;

                                value397 = factor55 * (product473 * g_pbrParams.mossDirectMult
                                    + (condition72.z ? product474 : sum440 * product476 / sum438)
                                    * g_pbrParams.mossSheenFactor - value386 * sum433) + product461;
                            }
                            else
                            {
                                value397 = product461;
                            }

                            if (0.01 < factor57 && condition72.w)
                            {
                                float value398 = min(abs(dotProduct64) + 0.00001, 1.0);
                                float dotProduct90 = dot(direction12, -g_sunLight.m_dir);
                                float sum441 = 1.0 / (rsqrt(1.0 - dotProduct90 * dotProduct90) * (1.0 - dotProduct90)
                                    * 1.0050251 + 1.0) + 1.0;
                                float sum442 = -dotProduct90 * -0.634 + 1.0;
                                float ratio46 = 0.59804404 / max(sum442 * sum442, 1e-37);
                                float product477 = (value398 * 2.0 + 1.0) * (dotProduct65 * 2.0 + 1.0);
                                float product478 = (ratio46 * sum441 + product477
                                    / ((value398 * 0.14142129 + 1.0) * (dotProduct65 * 0.14142129 + 1.0)) - 1.0)
                                    * 0.995;
                                float sum443 = dotProduct65 + value398;

                                value397 = lerp(value397, product478 / (sum443 + 0.00001) * g_pbrParams.snowDirectMult
                                    * 0.079577476, factor57 * (1.0 - (dotProduct90 * 0.5 + 0.5)));
                            }

                            float value399 = condition8 ? 0.0 : 1.0;
                            float3 sum444 = power * max(factor47 * value397, 0.0) * value399 + factor47
                                * (value387 * product462 * value385);
                            float2 product479 = value393 * value399;
                            float product480 = value394 * value399;
                            float value400;

                            if (TransmissionType == 1)
                            {
                                value400 = product479.x;
                            }
                            else
                            {
                                value400 = product480;
                                product480 = product479.x;
                            }

                            value401 = float3(value400 + sum444.x, product479.y + sum444.y, product480 + sum444.z);
                        }

                        product481 = product316 * value401 * value239;
                        sum354 += product481.y;
                    }

                    if (!CustomShadingModel)
                    {
                        sum354 += product316.y * (product440.y + sum408.y) * value239;
                    }
                    else
                    {
                        sum353 += product481.x;
                    }

                    if (!CustomShadingModel)
                    {
                        sum353 += product316.x * (value373 + sum408.x) * value239;
                    }
                    else
                    {
                        sum355 += product481.z;
                    }

                    if (!CustomShadingModel)
                    {
                        sum355 += product316.z * (product441 + sum408.z) * value239;
                    }
                }
            }
            else
            {
                float3 direction15 = normalize(g_cameraPos.xyz - ratio);
                float dotProduct91 = dot(-direction15.yzx, direction);
                float3 sum445 = direction * -(dotProduct91 * 2.0) - direction15.yzx;
                float dotProduct92 = dot(direction15.yzx, direction);
                float sum446 = 1.0 - gBufferChannel0Sample.y * gBufferChannel0Sample.y;
                float4 envBRDFLutSample7 = tex2Dlod(g_EnvBRDFLutSampler,
                    float4(float2(sum446, abs(dotProduct92)), 0.0, 0.0));
                float product482 = sum446 * sum446;
                float blended78 = lerp(envBRDFLutSample7.y, envBRDFLutSample7.x, power1);
                float value402 = min(power1 * power1 * 3.2, 1.0);
                float3 sum447 = value402 * (power / (value265 + 0.004) - 1.0) + 1.0;
                float dotProduct93 = dot(g_sh9[0], float4(1.0, direction));
                float dotProduct94 = dot(g_sh9[1], float4(1.0, direction));
                float dotProduct95 = dot(g_sh9[2], float4(1.0, direction));
                float sum450 = min(abs(dotProduct92) * 2.0, 1.0) * 0.5 + 0.5;
                float value412 = max(product482 * g_PMREMSettings.x + g_PMREMSettings.y, 0.0);
                float3 product487 = -sum * value;
                float4 pMREMSample8 = g_PMREM.SampleLevel(g_PMREMSml_shared, saturate(gBufferChannel0Sample.y * 1.35)
                    * (product487 + sum445.zxy) + direction.zxy, sum450 * value412);
                bool condition77 = 0.0 >= g_PMREMSettings.z;
                float3 value413 = condition77 ? exp2(pMREMSample8.w * 9.0) * (pMREMSample8.xyz * pMREMSample8.xyz)
                    * 0.125 : pMREMSample8.xyz;
                float product488 = product482 * product482;
                float factor70 = saturate(value20
                    + (pow(value20 + abs(dotProduct92), exp2(product488 * -16.0 - 1.0)) - 1.0));
                float factor73 = saturate(envBRDFLutSample7.z - value402);
                float value417 = min(power1 * 50.0, 1.0);
                float sum451 = 1.0 - (1.0 - dotProduct91 * dotProduct91) * 0.56532305;
                float3 value418 = sum451 >= 0.0 ? direction15 * -0.7518797 - direction.zxy
                    * (dotProduct91 * 0.7518797 + sqrt(sum451)) : 0.0;
                float3 sum452 = product487 + ratio;
                float3 sum453 = value418 * 2.0;
                float3 direction16 = normalize(lerp(normalize(sum452
                    - (sum453 * dot(value418.yzx, -direction) + ratio)), direction.zxy, gBufferChannel2Sample.w * 0.8));
                float dotProduct99 = dot(value418, direction16);
                float sum454 = 1.0 - (1.0 - dotProduct99 * dotProduct99) * 1.7689002;
                float3 value419 = sum454 >= 0.0 ? value418 * 1.33 - direction16 * (dotProduct99 * 1.33 + sqrt(sum454))
                    : 0.0;
                float sum455 = 1.0 - gBufferChannel0Sample.y;
                float4 pMREMSample9 = g_PMREM.SampleLevel(g_PMREMSml_shared, value419, sum450
                    * max(sum455 * sum455 * g_PMREMSettings.x + g_PMREMSettings.y, 0.0));
                float3 product496 = gBufferChannel0Sample.z
                    * pow(tex2Dlod(iceLUTMapSampler, float4(float2(sum2, 0.0), 0.0, 0.0)).xyz, g_gammaCorrection.x);
                float3 product497 = (condition77 ? exp2(pMREMSample9.w * 9.0) * (pMREMSample9.xyz * pMREMSample9.xyz)
                    * 0.125 : pMREMSample9.xyz) * product496;
                float dotProduct100 = dot(g_sunLight.m_dir.yzx, direction);
                float sum456 = 1.0 - (1.0 - dotProduct100 * dotProduct100) * 0.56532305;
                float sum457 = dotProduct100 * 0.7518797 + sqrt(sum456);
                float dotProduct101 = dot(-direction.zxy,
                    normalize(value419 + (sum456 >= 0.0 ? g_sunLight.m_dir * 0.7518797 - direction.zxy * sum457
                    : 0.0)));
                float value423 = max(gBufferChannel0Sample.y * (0.424 - product496.x * 0.281), 0.01597927);
                float product501 = value423 * value423;
                float product502 = product501 * product501;
                float sum458 = (dotProduct101 * product502 - dotProduct101) * dotProduct101 + 1.0;
                float product503 = sum458 * sum458 * 3.1415925;
                float3 value424 = max(dotProduct100 * (product502 / product503) * g_HDRParams.y * 0.063661985
                    * (product496 * g_sunLight.m_color.xyz), 0.0);
                float blended79, product485, blended80;
                float2 sum448;
                float4 shGrid3DSample14, shGrid3DSample15;

                if (ShGridQuality != 3)
                {
                    sum448 = ratio.xz * g_shGridSize.zw - g_shGridSize.xy;
                    shGrid3DSample14 = g_shGrid3D.SampleLevel(g_SH3DSml_shared, float3(sum448, 0.8125), 0.0);

                    bool2 condition74 = sum448 < 0.0;
                    bool condition75 = condition74.y || condition74.x;
                    bool2 condition76 = 1.0 < sum448;

                    blended79 = lerp(saturate((ratio.y - shGrid3DSample14.w) * g_shGridFade), 1.0, condition75
                        || condition76.y || condition76.x ? 1.0 : 0.0);

                    if (ShGridQuality == 0 || ShGridQuality == 2)
                    {
                        shGrid3DSample15 = g_shGrid3D.SampleLevel(g_SH3DSml_shared,
                            float3(sum448, ShGridQuality == 0 ? 0.5625 : 0.9375), 0.0);

                        if (ShGridQuality == 2)
                        {
                            blended80 = lerp(dot(shGrid3DSample15, float4(1.0, direction)), 1.0, blended79);
                            product485 = blended80 * value20;
                        }
                    }
                }

                float3 product486;
                float4 product483;

                if (ShGridQuality == 0 || ShGridQuality == 3)
                {
                    product483 = direction.xyyz * direction.zxyy;

                    float sum449 = direction.z * direction.z - direction.x * direction.x;
                    float3 product484 = g_sh9[6].xyz * sum449;

                    if (ShGridQuality == 0)
                    {
                        product486 = lerp(shGrid3DSample14.xyz, g_sh9[6].xyz, blended79) * sum449;
                    }

                    dotProduct93 += product484.x + dot(g_sh9[3], product483);
                    dotProduct94 += product484.y + dot(g_sh9[4], product483);
                    dotProduct95 += product484.z + dot(g_sh9[5], product483);
                }

                float value403 = max(dotProduct93, 0.0001);
                float value404 = max(dotProduct94, 0.0001);
                float value405 = max(dotProduct95, 0.0001);
                float value406, value407, value408;

                if (ShGridQuality <= 1)
                {
                    float dotProduct96 = dot(lerp(g_shGrid3D.SampleLevel(g_SH3DSml_shared, float3(sum448, 0.0625),
                        0.0), g_sh9[0], blended79), float4(1.0, direction));
                    float dotProduct97 = dot(lerp(g_shGrid3D.SampleLevel(g_SH3DSml_shared, float3(sum448, 0.1875),
                        0.0), g_sh9[1], blended79), float4(1.0, direction));
                    float dotProduct98 = dot(lerp(g_shGrid3D.SampleLevel(g_SH3DSml_shared, float3(sum448, 0.3125),
                        0.0), g_sh9[2], blended79), float4(1.0, direction));

                    if (ShGridQuality == 0)
                    {
                        dotProduct96 += product486.x
                            + dot(lerp(g_shGrid3D.SampleLevel(g_SH3DSml_shared, float3(sum448, 0.4375), 0.0), g_sh9[3],
                            blended79), product483);
                        dotProduct97 += product486.y + dot(lerp(shGrid3DSample15, g_sh9[4], blended79), product483);
                        dotProduct98 += product486.z
                            + dot(lerp(g_shGrid3D.SampleLevel(g_SH3DSml_shared, float3(sum448, 0.6875), 0.0), g_sh9[5],
                            blended79), product483);
                    }

                    value406 = max(dotProduct96, 0.0001);
                    value407 = max(dotProduct97, 0.0001);
                    value408 = max(dotProduct98, 0.0001);
                }
                else if (ShGridQuality == 3)
                {
                    value406 = value403;
                    value407 = value404;
                    value408 = value405;
                }

                float value409;

                if (ShGridQuality != 2)
                {
                    value409 = value20 * value406;
                }
                else
                {
                    value409 = product485 * value403;
                }

                float value410;

                if (ShGridQuality != 2)
                {
                    value410 = value20 * value407;
                }
                else
                {
                    value410 = product485 * value404;
                }

                float value411;

                if (ShGridQuality != 2)
                {
                    value411 = value20 * value408;
                }
                else
                {
                    value411 = product485 * value405;
                }

                float product493 = power.x * value409;
                float product494 = power.y * value410;
                float product495 = power.z * value411;
                float product498 = value409 * power.x;
                float value420;

                if (CustomShadingModel)
                {
                    value420 = product493;
                }
                else
                {
                    value420 = product498;
                    product498 = product493;
                }

                float product499 = value410 * power.y;
                float value421;

                if (CustomShadingModel)
                {
                    value421 = product494;
                }
                else
                {
                    value421 = product499;
                    product499 = product494;
                }

                float product500 = value411 * power.z;
                float value422;

                if (CustomShadingModel)
                {
                    value422 = product495;
                }
                else
                {
                    value422 = product500;
                    product500 = product495;
                }

                float blended82 = lerp(product497.x, product498, gBufferChannel2Sample.w);
                float blended83 = lerp(product497.y, product499, gBufferChannel2Sample.w);
                float blended84 = lerp(product497.z, product500, gBufferChannel2Sample.w);
                float value414;

                if (ShGridQuality <= 1)
                {
                    blended80 = min(value406 / value403, 1.0);
                    value414 = min(value407 / value404, 1.0);
                }
                else if (ShGridQuality == 2)
                {
                    value414 = blended80;
                }

                float value415;

                if (ShGridQuality <= 1)
                {
                    value415 = min(value408 / value405, 1.0);
                }
                else if (ShGridQuality == 2)
                {
                    value415 = blended80;
                }

                float product489, product490, product491;

                if (ShGridQuality != 3)
                {
                    product489 = blended80 * value413.x;
                    product490 = value414 * value413.y;
                    product491 = value415 * value413.z;
                }
                else
                {
                    product489 = value413.x;
                    product490 = value413.y;
                    product491 = value413.z;
                }

                if (g_enableSSR)
                {
                    float value416 = min(pow(1.0 - gBufferChannel0Sample.y, 2.27) * 7.6625, 1.0);
                    float4 sSRMapSample7 = tex2Dlod(g_SSRtextureSmlSampler,
                        float4(min(product, g_DRRParams.xy - g_DRRParams.zw), 0.0, value416 * g_SSRparams.y));
                    float factor71 = saturate(sSRMapSample7.w / (sSRMapSample7.w + 0.033333335));
                    float product492 = factor71 * factor71;
                    float factor72 = saturate(product492 * product492 * 1.13 - value416
                        * min(abs(dotProduct92) * abs(dotProduct92), 1.0));
                    float3 blended81;

                    if (ShGridQuality == 3)
                    {
                        blended81 = lerp(value413, sSRMapSample7.xyz, factor72);
                    }
                    else
                    {
                        product489 += factor72 * (sSRMapSample7.x - value413.x * blended80);
                    }

                    if (ShGridQuality == 3)
                    {
                        product489 = blended81.x;
                    }
                    else
                    {
                        product490 += factor72 * (sSRMapSample7.y - value413.y * value414);
                    }

                    if (ShGridQuality == 3)
                    {
                        product490 = blended81.y;
                    }
                    else
                    {
                        product491 += factor72 * (sSRMapSample7.z - value413.z * value415);
                    }

                    if (ShGridQuality == 3)
                    {
                        product491 = blended81.z;
                    }
                }

                sum354 = value424.y + (blended83 * factor73 + value417
                    * (blended78 * (sum447.y * (factor70 * (product490 - value410 * power.y) + value421))));
                sum353 = value424.x + (blended82 * factor73 + value417
                    * (blended78 * (sum447.x * (factor70 * (product489 - value409 * power.x) + value420))));
                sum355 = value424.z + (blended84 * factor73 + value417
                    * (blended78 * (sum447.z * (factor70 * (product491 - value411 * power.z) + value422))));
            }
        }

        output.sv_target0.xyz = float3(sum353, sum354, sum355);
    }
    else
    {
        output.sv_target0.xyz = float3(sum154, sum155, sum156);
    }

    return output;
}

technique DummyTechnique
{
    pass Combined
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
            DepthAccess = NONE;
            DepthBias = 0.0;
            SlopeScaledDepthBias = 0.0;
            DepthFunc = GEQUAL;
            CullMode = NONE;
            FillMode = SOLID;
            StencilFunc = NOTEQUAL;
            StencilFail = KEEP;
            StencilDepthFail = KEEP;
            StencilPass = KEEP;
            StencilRef = 0;
            StencilMask = 240;
            StencilWriteMask = 0;
            ColorWriteMask0 = ALL;
            ColorWriteMask1 = NONE;
            ColorWriteMask2 = NONE;
            ColorWriteMask3 = NONE;
            ColorWriteMask4 = NONE;
            MultisampleEnable = false;
            AlphaToCoverage = false;
        };
        VertexShader = compile vs_4_0 fxo_entry0();
        PixelShader = compile ps_4_0 fxo_entry1();
    }
}

technique Sun
{
    pass Combined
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
            DepthAccess = NONE;
            DepthBias = 0.0;
            SlopeScaledDepthBias = 0.0;
            DepthFunc = GEQUAL;
            CullMode = NONE;
            FillMode = SOLID;
            StencilFunc = NOTEQUAL;
            StencilFail = KEEP;
            StencilDepthFail = KEEP;
            StencilPass = KEEP;
            StencilRef = 0;
            StencilMask = 240;
            StencilWriteMask = 0;
            ColorWriteMask0 = ALL;
            ColorWriteMask1 = NONE;
            ColorWriteMask2 = NONE;
            ColorWriteMask3 = NONE;
            ColorWriteMask4 = NONE;
            MultisampleEnable = false;
            AlphaToCoverage = false;
        };
        VertexShader = compile vs_4_0 fxo_entry0();
        PixelShader = compile ps_4_0 fxo_entry2(g_customShadingModel, g_enableLocalShadows, g_enableShadows, g_separateSpecular, g_shGridQuality, g_transmissionType);
    }
}

technique SunSkinSpecular
{
    pass Combined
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
            DepthAccess = NONE;
            DepthBias = 0.0;
            SlopeScaledDepthBias = 0.0;
            DepthFunc = GEQUAL;
            CullMode = NONE;
            FillMode = SOLID;
            StencilFunc = EQUAL;
            StencilFail = KEEP;
            StencilDepthFail = KEEP;
            StencilPass = KEEP;
            StencilRef = 1;
            StencilMask = 7;
            StencilWriteMask = 7;
            ColorWriteMask0 = ALL;
            ColorWriteMask1 = NONE;
            ColorWriteMask2 = NONE;
            ColorWriteMask3 = NONE;
            ColorWriteMask4 = NONE;
            MultisampleEnable = false;
            AlphaToCoverage = false;
        };
        VertexShader = compile vs_4_0 fxo_entry0();
        PixelShader = compile ps_4_0 fxo_entry3(g_customShadingModel, g_enableLocalShadows, g_enableShadows, g_shGridQuality, g_transmissionType);
    }
}

