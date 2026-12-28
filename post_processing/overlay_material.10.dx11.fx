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
int alphaReference < bool exposed = true; string name = "Reference Value"; string desc = "The alpha value cut-off value"; string groupName = "Material Settings.Alpha Test"; float4 range = {0, 255, 1, 0}; >;
float4x4 g_projection[4];
float4x4 g_projectionNorm[4];
float4x4 g_projectionNormInv[4];
float4 g_slope[4];
bool g_twoSided[4];
float g_weight[4];
float4 g_altitude[4];
float4 g_renderTarget0DRRParams;
float4 g_renderTarget1DRRParams;
float4 g_renderTarget2DRRParams;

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
selection int g_numLayers = 1 : [1, 2, 3, 4];
selection bool g_useColorTintTexture = false : [true, false];
selection bool g_useLayerMaskTexture = false : [true, false];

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
Texture2D g_renderTarget0;
Texture2D g_renderTarget1;
Texture2D g_renderTarget2;
Texture2D g_albedoMap0;
Texture2D g_albedoMap1;
Texture2D g_albedoMap2;
Texture2D g_albedoMap3;
Texture2D g_normalMap0;
Texture2D g_normalMap1;
Texture2D g_normalMap2;
Texture2D g_normalMap3;
Texture2D g_colorTintMap;
Texture2D g_layerMask;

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
sampler g_albedoMapSampler0Sampler = sampler_state
{
    Texture = g_albedoMap0;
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

sampler g_albedoMapSampler1Sampler = sampler_state
{
    Texture = g_albedoMap1;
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

sampler g_albedoMapSampler2Sampler = sampler_state
{
    Texture = g_albedoMap2;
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

sampler g_albedoMapSampler3Sampler = sampler_state
{
    Texture = g_albedoMap3;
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

sampler g_colorTintSampler = sampler_state
{
    Texture = g_colorTintMap;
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

sampler g_layerMaskSampler = sampler_state
{
    Texture = g_layerMask;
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

sampler g_normalMapSampler0Sampler = sampler_state
{
    Texture = g_normalMap0;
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

sampler g_normalMapSampler1Sampler = sampler_state
{
    Texture = g_normalMap1;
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

sampler g_normalMapSampler2Sampler = sampler_state
{
    Texture = g_normalMap2;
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

sampler g_normalMapSampler3Sampler = sampler_state
{
    Texture = g_normalMap3;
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

struct VS_OUTPUT
{
    float4 sv_position0 : SV_Position0;
    float3 texcoord0 : TEXCOORD0;
    float2 texcoord1 : TEXCOORD1;
};

struct PS_OUTPUT
{
    float4 sv_target0 : SV_Target0;
    float4 sv_target1 : SV_Target1;
    float4 sv_target2 : SV_Target2;
};

struct PS_OUTPUT_1
{
    float4 sv_target0 : SV_Target0;
    float4 sv_target1 : SV_Target1;
};

struct PS_OUTPUT_2
{
    float4 sv_target0 : SV_Target0;
    float4 sv_target1 : SV_Target1;
    float4 sv_target2 : SV_Target2;
    float4 sv_target3 : SV_Target3;
};

struct VS_INPUT
{
    float4 position0 : POSITION0;
    float2 texcoord0 : TEXCOORD0;
};

VS_OUTPUT fxo_entry0(VS_INPUT input)
{
    VS_OUTPUT output;

    output.sv_position0 = float4(input.position0.xy, 1.0, 1.0);
    output.texcoord0 = g_cameraDirsWS[uint(input.position0.z)].xyz
        - ((g_cameraDirsWS[2].xyz - g_cameraDirsWS[0].xyz) * g_TAAParams.x
        + (g_cameraDirsWS[1].xyz - g_cameraDirsWS[0].xyz) * g_TAAParams.y);
    output.texcoord1 = input.texcoord0;

    return output;
}

PS_OUTPUT fxo_entry1(VS_OUTPUT input)
{
    PS_OUTPUT output;
    float2 product = saturate(input.texcoord1) * g_DRRParams.xy;

    output.sv_target0 = g_renderTarget0.SampleLevel(SS_FILTER_POINT_ADDRESS_CLAMP_shared, product, 0.0);
    output.sv_target1 = g_renderTarget1.SampleLevel(SS_FILTER_POINT_ADDRESS_CLAMP_shared, product, 0.0);
    output.sv_target2 = g_renderTarget2.SampleLevel(SS_FILTER_POINT_ADDRESS_CLAMP_shared, product, 0.0);

    return output;
}

PS_OUTPUT_1 fxo_entry2(VS_OUTPUT input)
{
    PS_OUTPUT_1 output;
    float2 product = saturate(input.texcoord1) * g_DRRParams.xy;

    output.sv_target0 = g_renderTarget0.SampleLevel(SS_FILTER_POINT_ADDRESS_CLAMP_shared, product, 0.0);
    output.sv_target1 = g_renderTarget2.SampleLevel(SS_FILTER_POINT_ADDRESS_CLAMP_shared, product, 0.0);

    return output;
}

PS_OUTPUT_2 fxo_entry3(VS_OUTPUT input, uniform int NumLayers, uniform bool UseColorTintTexture,
    uniform bool UseLayerMaskTexture)
{
    PS_OUTPUT_2 output;
    float2 product = saturate(input.texcoord1) * g_DRRParams.xy;
    float4 renderTarget0Sample = g_renderTarget0.SampleLevel(SS_FILTER_POINT_ADDRESS_CLAMP_shared, product, 0.0);
    float value = ceil(renderTarget0Sample.w * 255.0);
    bool condition = value >= 128.0;

    if (!condition)
    {
        discard;
    }

    float value1 = condition ? value - 128.0 : value;
    bool condition1 = value1 >= 64.0;
    float value2 = condition1 ? value1 - 64.0 : value1;
    bool condition2 = value2 >= 32.0;
    float value3 = condition2 ? value2 - 32.0 : value2;
    float value4 = condition ? value3 + 128.0 : value3;
    float value5 = condition1 ? value4 + 64.0 : value4;
    float4 transformed = mul(float4(float3(input.texcoord1 - g_TAAParams.xy, 1.0
        / g_hierarchicalZMap.SampleLevel(SS_FILTER_POINT_ADDRESS_CLAMP_shared, product, 0.0).x), 1.0),
        g_worldReconstructionMat);
    float3 ratio = transformed.xyz / transformed.w;
    float sum1 = 1.0 - dot(g_projection[0][2].xyz, ratio);
    float dotProduct = dot(g_projection[0][0].xyz, ratio);
    float2 factor = saturate((ratio.y - g_altitude[0].xz) * g_altitude[0].yw);
    float4 albedoMap0Sample = tex2D(g_albedoMapSampler0Sampler, float2(dotProduct, sum1));
    float4 normalMap0Sample = tex2D(g_normalMapSampler0Sampler, float2(dotProduct, sum1));
    float product1 = albedoMap0Sample.w * g_weight[0];
    float3 power = pow(albedoMap0Sample.xyz, g_gammaCorrection.x);
    float4 renderTarget1Sample = g_renderTarget1.SampleLevel(SS_FILTER_POINT_ADDRESS_CLAMP_shared, product, 0.0);
    float4 renderTarget2Sample = g_renderTarget2.SampleLevel(SS_FILTER_POINT_ADDRESS_CLAMP_shared, product, 0.0);
    float3 sum2 = renderTarget1Sample.xyz * 2.0 - 1.0;
    float value6 = rsqrt(dot(sum2, sum2));
    float3 direction = normalize(sum2);
    float dotProduct1 = dot(g_projectionNorm[0][1].xyz, direction);
    float2 sum6 = normalMap0Sample.yw * 2.0 - 1.0;
    float value7 = sqrt(1.0 - min(dot(sum6.yx, sum6.yx), 1.0));
    float value8 = dotProduct1 * (g_twoSided[0] ? 1.0 : 0.0) < 0.0 ? -1.0 : 1.0;
    float3 transformed1 = mul(direction, (float3x3)g_projectionNormInv[0]);

    output.sv_target0.zw = float2(renderTarget0Sample.z, (condition2 ? value5 + 32.0 : value5) * 0.003921569);
    output.sv_target3 = float4(renderTarget2Sample.xy, 0.0, 0.0);

    float4 layerMaskSample, colorTintMapSample;

    if (UseColorTintTexture || UseLayerMaskTexture)
    {
        float2 ratio1 = (ratio.xz - g_worldXZBounds.xy) / (g_worldXZBounds.zw - g_worldXZBounds.xy);
        float sum = 1.0 - ratio1.y;

        if (UseLayerMaskTexture)
        {
            layerMaskSample = tex2Dlod(g_layerMaskSampler, float4(float2(ratio1.x, sum), 0.0, 0.0));
        }

        if (UseColorTintTexture)
        {
            colorTintMapSample = tex2Dlod(g_colorTintSampler, float4(float2(ratio1.x, sum), 0.0, 0.0));
        }

        if (UseLayerMaskTexture)
        {
            product1 *= layerMaskSample.x;
        }
    }

    float product2 = factor.y
        * (factor.x * (product1 * saturate(((g_twoSided[0] ? abs(dotProduct1) : dotProduct1) - g_slope[0].x)
        * g_slope[0].w)));
    float2 blended = lerp(renderTarget0Sample.xy, normalMap0Sample.xz, saturate(product2 * 2.0));
    float2 sum7 = product2 * (normalMap0Sample.yw * 2.0 - 1.0) + 0.0 + transformed1.zx;
    float3 sum8 = product2 * (mul(float3(sum7.y, (product2 * (value8 * value7 - 1.0) + 1.0) * transformed1.y, sum7.x),
        (float3x3)g_projectionNorm[0]) - sum2 * value6) + direction;
    float3 direction1 = normalize(sum8);

    if (UseColorTintTexture)
    {
        power *= colorTintMapSample.xyz;
    }

    float3 blended3 = lerp(pow(renderTarget2Sample.xyz, g_gammaCorrection.x), power, product2);
    float2 blended1, blended2;

    if (NumLayers != 1)
    {
        float sum3 = 1.0 - dot(g_projection[1][2].xyz, ratio);
        float dotProduct2 = dot(g_projection[1][0].xyz, ratio);
        float2 factor1 = saturate((ratio.y - g_altitude[1].xz) * g_altitude[1].yw);
        float4 normalMap1Sample = tex2D(g_normalMapSampler1Sampler, float2(dotProduct2, sum3));
        float4 albedoMap1Sample = tex2D(g_albedoMapSampler1Sampler, float2(dotProduct2, sum3));
        float product3 = albedoMap1Sample.w * g_weight[1];
        float3 power1 = pow(albedoMap1Sample.xyz, g_gammaCorrection.x);

        if (UseLayerMaskTexture)
        {
            product3 *= layerMaskSample.y;
        }

        float dotProduct3 = dot(g_projectionNorm[1][1].xyz, direction);
        float product4 = factor1.y
            * (factor1.x * (product3
            * saturate(((g_twoSided[1] ? abs(dotProduct3) : dotProduct3) - g_slope[1].x) * g_slope[1].w)));

        blended1 = lerp(blended, normalMap1Sample.xz, saturate(product4 * 2.0));

        float value9 = rsqrt(dot(sum8, sum8));
        float value10 = dotProduct3 * (g_twoSided[1] ? 1.0 : 0.0) < 0.0 ? -1.0 : 1.0;
        float2 sum9 = normalMap1Sample.yw * 2.0 - 1.0;
        float value11 = sqrt(1.0 - min(dot(sum9.yx, sum9.yx), 1.0));
        float3 transformed2 = mul(direction1, (float3x3)g_projectionNormInv[1]);
        float2 sum10 = product4 * (normalMap1Sample.yw * 2.0 - 1.0) + 0.0 + transformed2.zx;
        float3 sum11 = product4 * (mul(float3(sum10.y, (product4 * (value10 * value11 - 1.0) + 1.0) * transformed2.y,
            sum10.x), (float3x3)g_projectionNorm[1]) - sum8 * value9) + direction1;

        direction1 = normalize(sum11);

        if (UseColorTintTexture)
        {
            power1 *= colorTintMapSample.xyz;
        }

        blended3 = lerp(blended3, power1, product4);

        if (NumLayers >= 3)
        {
            float sum4 = 1.0 - dot(g_projection[2][2].xyz, ratio);
            float dotProduct4 = dot(g_projection[2][0].xyz, ratio);
            float2 factor2 = saturate((ratio.y - g_altitude[2].xz) * g_altitude[2].yw);
            float4 normalMap2Sample = tex2D(g_normalMapSampler2Sampler, float2(dotProduct4, sum4));
            float4 albedoMap2Sample = tex2D(g_albedoMapSampler2Sampler, float2(dotProduct4, sum4));
            float product5 = albedoMap2Sample.w * g_weight[2];
            float3 power2 = pow(albedoMap2Sample.xyz, g_gammaCorrection.x);

            if (UseLayerMaskTexture)
            {
                product5 *= layerMaskSample.z;
            }

            float dotProduct5 = dot(g_projectionNorm[2][1].xyz, direction);
            float product6 = factor2.y
                * (factor2.x * (product5
                * saturate(((g_twoSided[2] ? abs(dotProduct5) : dotProduct5) - g_slope[2].x) * g_slope[2].w)));

            blended2 = lerp(blended1, normalMap2Sample.xz, saturate(product6 * 2.0));

            float value12 = rsqrt(dot(sum11, sum11));
            float value13 = dotProduct5 * (g_twoSided[2] ? 1.0 : 0.0) < 0.0 ? -1.0 : 1.0;
            float2 sum12 = normalMap2Sample.yw * 2.0 - 1.0;
            float value14 = sqrt(1.0 - min(dot(sum12.yx, sum12.yx), 1.0));
            float3 transformed3 = mul(direction1, (float3x3)g_projectionNormInv[2]);
            float2 sum13 = product6 * (normalMap2Sample.yw * 2.0 - 1.0) + 0.0 + transformed3.zx;
            float3 sum14 = product6 * (mul(float3(sum13.y, (product6 * (value13 * value14 - 1.0) + 1.0)
                * transformed3.y, sum13.x), (float3x3)g_projectionNorm[2]) - sum11 * value12) + direction1;

            direction1 = normalize(sum14);

            if (UseColorTintTexture)
            {
                power2 *= colorTintMapSample.xyz;
            }

            blended3 = lerp(blended3, power2, product6);

            if (NumLayers == 4)
            {
                float sum5 = 1.0 - dot(g_projection[3][2].xyz, ratio);
                float dotProduct6 = dot(g_projection[3][0].xyz, ratio);
                float2 factor3 = saturate((ratio.y - g_altitude[3].xz) * g_altitude[3].yw);
                float4 normalMap3Sample = tex2D(g_normalMapSampler3Sampler, float2(dotProduct6, sum5));
                float4 albedoMap3Sample = tex2D(g_albedoMapSampler3Sampler, float2(dotProduct6, sum5));
                float product7 = albedoMap3Sample.w * g_weight[3];
                float3 power3 = pow(albedoMap3Sample.xyz, g_gammaCorrection.x);

                if (UseLayerMaskTexture)
                {
                    product7 *= layerMaskSample.w;
                }

                float dotProduct7 = dot(g_projectionNorm[3][1].xyz, direction);
                float product8 = factor3.y
                    * (factor3.x * (product7
                    * saturate(((g_twoSided[3] ? abs(dotProduct7) : dotProduct7) - g_slope[3].x) * g_slope[3].w)));
                float value15 = rsqrt(dot(sum14, sum14));
                float product9 = dotProduct7 * (g_twoSided[3] ? 1.0 : 0.0);
                float2 sum15 = normalMap3Sample.yw * 2.0 - 1.0;
                float product10 = (product9 < 0.0 ? -1.0 : 1.0) * sqrt(1.0 - min(dot(sum15.yx, sum15.yx), 1.0));
                float3 transformed4 = mul(direction1, (float3x3)g_projectionNormInv[3]);
                float2 sum16 = product8 * (normalMap3Sample.yw * 2.0 - 1.0) + 0.0 + transformed4.zx;

                if (UseColorTintTexture)
                {
                    power3 *= colorTintMapSample.xyz;
                }

                direction1 = normalize(product8
                    * (mul(float3(sum16.y, (product8 * (product10 - 1.0) + 1.0) * transformed4.y, sum16.x),
                    (float3x3)g_projectionNorm[3]) - sum14 * value15) + direction1);
                blended3 = lerp(blended3, power3, product8);
                output.sv_target0.xy = lerp(blended2, normalMap3Sample.xz, saturate(product8 * 2.0));
            }
        }
    }
    else
    {
        output.sv_target0.xy = blended;
    }

    if (NumLayers == 2)
    {
        output.sv_target0.xy = blended1;
    }
    else if (NumLayers == 3)
    {
        output.sv_target0.xy = blended2;
    }

    output.sv_target1 = float4(direction1 * 0.5 + 0.5, renderTarget1Sample.w);
    output.sv_target2 = float4(pow(blended3, g_gammaCorrection.y), renderTarget2Sample.w);

    return output;
}

PS_OUTPUT_1 fxo_entry4(VS_OUTPUT input, uniform int NumLayers, uniform bool UseColorTintTexture,
    uniform bool UseLayerMaskTexture)
{
    PS_OUTPUT_1 output;
    float2 product = saturate(input.texcoord1) * g_DRRParams.xy;
    float4 renderTarget0Sample = g_renderTarget0.SampleLevel(SS_FILTER_POINT_ADDRESS_CLAMP_shared, product, 0.0);
    float value = ceil(renderTarget0Sample.w * 255.0);
    bool condition = value >= 128.0;

    if (!condition)
    {
        discard;
    }

    float3 direction = normalize(g_GBufferChannel1.SampleLevel(SS_FILTER_POINT_ADDRESS_CLAMP_shared, product, 0.0).xyz
        * 2.0 - 1.0);
    float dotProduct = dot(g_projectionNorm[0][1].xyz, direction);
    float4 renderTarget2Sample = g_renderTarget2.SampleLevel(SS_FILTER_POINT_ADDRESS_CLAMP_shared, product, 0.0);
    float4 transformed = mul(float4(float3(input.texcoord1 - g_TAAParams.xy, 1.0
        / g_hierarchicalZMap.SampleLevel(SS_FILTER_POINT_ADDRESS_CLAMP_shared, product, 0.0).x), 1.0),
        g_worldReconstructionMat);
    float3 ratio = transformed.xyz / transformed.w;
    float sum1 = 1.0 - dot(g_projection[0][2].xyz, ratio);
    float dotProduct4 = dot(g_projection[0][0].xyz, ratio);
    float2 factor = saturate((ratio.y - g_altitude[0].xz) * g_altitude[0].yw);
    float4 albedoMap0Sample = tex2D(g_albedoMapSampler0Sampler, float2(dotProduct4, sum1));
    float product1 = albedoMap0Sample.w * g_weight[0];
    float3 power = pow(albedoMap0Sample.xyz, g_gammaCorrection.x);
    float value1 = condition ? value - 128.0 : value;
    bool condition1 = value1 >= 64.0;
    float value2 = condition1 ? value1 - 64.0 : value1;
    bool condition2 = value2 >= 32.0;
    float value3 = condition2 ? value2 - 32.0 : value2;
    float value4 = condition ? value3 + 128.0 : value3;
    float value5 = condition1 ? value4 + 64.0 : value4;

    output.sv_target0.zw = float2(renderTarget0Sample.z, (condition2 ? value5 + 32.0 : value5) * 0.003921569);

    float dotProduct1, dotProduct2, dotProduct3, sum2, dotProduct5, product3, sum3, dotProduct6, product5, sum4,
        dotProduct7, product7;
    float2 factor1, factor2, factor3;
    float3 power1, power2, power3;

    if (NumLayers != 1)
    {
        dotProduct1 = dot(g_projectionNorm[1][1].xyz, direction);
        sum2 = 1.0 - dot(g_projection[1][2].xyz, ratio);
        dotProduct5 = dot(g_projection[1][0].xyz, ratio);
        factor1 = saturate((ratio.y - g_altitude[1].xz) * g_altitude[1].yw);

        float4 albedoMap1Sample = tex2D(g_albedoMapSampler1Sampler, float2(dotProduct5, sum2));

        product3 = albedoMap1Sample.w * g_weight[1];
        power1 = pow(albedoMap1Sample.xyz, g_gammaCorrection.x);

        if (NumLayers >= 3)
        {
            dotProduct2 = dot(g_projectionNorm[2][1].xyz, direction);
            sum3 = 1.0 - dot(g_projection[2][2].xyz, ratio);
            dotProduct6 = dot(g_projection[2][0].xyz, ratio);
            factor2 = saturate((ratio.y - g_altitude[2].xz) * g_altitude[2].yw);

            float4 albedoMap2Sample = tex2D(g_albedoMapSampler2Sampler, float2(dotProduct6, sum3));

            product5 = albedoMap2Sample.w * g_weight[2];
            power2 = pow(albedoMap2Sample.xyz, g_gammaCorrection.x);

            if (NumLayers == 4)
            {
                dotProduct3 = dot(g_projectionNorm[3][1].xyz, direction);
                sum4 = 1.0 - dot(g_projection[3][2].xyz, ratio);
                dotProduct7 = dot(g_projection[3][0].xyz, ratio);
                factor3 = saturate((ratio.y - g_altitude[3].xz) * g_altitude[3].yw);

                float4 albedoMap3Sample = tex2D(g_albedoMapSampler3Sampler, float2(dotProduct7, sum4));

                product7 = albedoMap3Sample.w * g_weight[3];
                power3 = pow(albedoMap3Sample.xyz, g_gammaCorrection.x);
            }
        }
    }

    float4 layerMaskSample, colorTintMapSample;

    if (UseColorTintTexture || UseLayerMaskTexture)
    {
        float2 ratio1 = (ratio.xz - g_worldXZBounds.xy) / (g_worldXZBounds.zw - g_worldXZBounds.xy);
        float sum = 1.0 - ratio1.y;

        if (UseLayerMaskTexture)
        {
            layerMaskSample = tex2Dlod(g_layerMaskSampler, float4(float2(ratio1.x, sum), 0.0, 0.0));
        }

        if (UseColorTintTexture)
        {
            colorTintMapSample = tex2Dlod(g_colorTintSampler, float4(float2(ratio1.x, sum), 0.0, 0.0));
        }

        if (UseLayerMaskTexture)
        {
            product1 *= layerMaskSample.x;
        }
    }

    float product2 = factor.y
        * (factor.x * (saturate(((g_twoSided[0] ? abs(dotProduct) : dotProduct) - g_slope[0].x) * g_slope[0].w)
        * product1));
    float2 blended = lerp(renderTarget0Sample.xy, tex2D(g_normalMapSampler0Sampler, float2(dotProduct4, sum1)).xz,
        saturate(product2 * 2.0));

    if (UseColorTintTexture)
    {
        power *= colorTintMapSample.xyz;
    }

    float3 blended3 = lerp(pow(renderTarget2Sample.xyz, g_gammaCorrection.x), power, product2);

    if (NumLayers != 1 && UseLayerMaskTexture)
    {
        product3 *= layerMaskSample.y;
    }

    float2 blended1, blended2;

    if (NumLayers != 1)
    {
        float product4 = factor1.y
            * (factor1.x * (saturate(((g_twoSided[1] ? abs(dotProduct1) : dotProduct1) - g_slope[1].x) * g_slope[1].w)
            * product3));

        blended1 = lerp(blended, tex2D(g_normalMapSampler1Sampler, float2(dotProduct5, sum2)).xz,
            saturate(product4 * 2.0));

        if (UseColorTintTexture)
        {
            power1 *= colorTintMapSample.xyz;
        }

        blended3 = lerp(blended3, power1, product4);

        if (NumLayers >= 3 && UseLayerMaskTexture)
        {
            product5 *= layerMaskSample.z;
        }

        if (NumLayers >= 3)
        {
            float product6 = factor2.y
                * (factor2.x * (saturate(((g_twoSided[2] ? abs(dotProduct2) : dotProduct2) - g_slope[2].x)
                * g_slope[2].w) * product5));

            blended2 = lerp(blended1, tex2D(g_normalMapSampler2Sampler, float2(dotProduct6, sum3)).xz,
                saturate(product6 * 2.0));

            if (UseColorTintTexture)
            {
                power2 *= colorTintMapSample.xyz;
            }

            blended3 = lerp(blended3, power2, product6);

            if (NumLayers == 4)
            {
                if (UseLayerMaskTexture)
                {
                    product7 *= layerMaskSample.w;
                }

                float product8 = factor3.y
                    * (factor3.x * (saturate(((g_twoSided[3] ? abs(dotProduct3) : dotProduct3) - g_slope[3].x)
                    * g_slope[3].w) * product7));

                if (UseColorTintTexture)
                {
                    power3 *= colorTintMapSample.xyz;
                }

                blended3 = lerp(blended3, power3, product8);
                output.sv_target0.xy = lerp(blended2, tex2D(g_normalMapSampler3Sampler, float2(dotProduct7, sum4)).xz,
                    saturate(product8 * 2.0));
            }
        }
    }
    else
    {
        output.sv_target0.xy = blended;
    }

    if (NumLayers == 2)
    {
        output.sv_target0.xy = blended1;
    }
    else if (NumLayers == 3)
    {
        output.sv_target0.xy = blended2;
    }

    output.sv_target1 = float4(pow(blended3, g_gammaCorrection.y), renderTarget2Sample.w);

    return output;
}

technique COPY
{
    pass p0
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
            StencilMask = 128;
            StencilWriteMask = 0;
            ColorWriteMask0 = ALL;
            ColorWriteMask1 = ALL;
            ColorWriteMask2 = ALL;
            ColorWriteMask3 = NONE;
            ColorWriteMask4 = NONE;
            MultisampleEnable = false;
            AlphaToCoverage = false;
        };
        VertexShader = compile vs_4_0 fxo_entry0();
        PixelShader = compile ps_4_0 fxo_entry1();
    }
}

technique COPY_SIMPLE
{
    pass p0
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
            StencilMask = 128;
            StencilWriteMask = 0;
            ColorWriteMask0 = ALL;
            ColorWriteMask1 = ALL;
            ColorWriteMask2 = NONE;
            ColorWriteMask3 = NONE;
            ColorWriteMask4 = NONE;
            MultisampleEnable = false;
            AlphaToCoverage = false;
        };
        VertexShader = compile vs_4_0 fxo_entry0();
        PixelShader = compile ps_4_0 fxo_entry2();
    }
}

technique MAIN
{
    pass p0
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
            StencilMask = 128;
            StencilWriteMask = 0;
            ColorWriteMask0 = RED | GREEN | BLUE;
            ColorWriteMask1 = RED | GREEN | BLUE;
            ColorWriteMask2 = RED | GREEN | BLUE;
            ColorWriteMask3 = NONE;
            ColorWriteMask4 = NONE;
            MultisampleEnable = false;
            AlphaToCoverage = false;
        };
        VertexShader = compile vs_4_0 fxo_entry0();
        PixelShader = compile ps_4_0 fxo_entry3(g_numLayers, g_useColorTintTexture, g_useLayerMaskTexture);
    }
}

technique MAIN_SIMPLE
{
    pass p0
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
            StencilMask = 128;
            StencilWriteMask = 0;
            ColorWriteMask0 = RED | GREEN | BLUE;
            ColorWriteMask1 = RED | GREEN | BLUE;
            ColorWriteMask2 = NONE;
            ColorWriteMask3 = NONE;
            ColorWriteMask4 = NONE;
            MultisampleEnable = false;
            AlphaToCoverage = false;
        };
        VertexShader = compile vs_4_0 fxo_entry0();
        PixelShader = compile ps_4_0 fxo_entry4(g_numLayers, g_useColorTintTexture, g_useLayerMaskTexture);
    }
}

