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
float4 inputTextureDRRParams;
float4 glareTextureDRRParams;
float4 g_hdrBufferDRRParams;
float4 g_lensFlareParams1;
float4 g_lensFlareParams2;
float4 g_sunTintColor;
float4 g_sunParams;
float g_glareSize;
float g_objectThreshold;
float g_temporalSunVisibility;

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
selection bool g_glareEnabled = false : [false, true];
selection bool g_haloEnabled = false : [false, true];
selection bool g_starBurstEnabled = false : [false, true];
selection bool g_useAlphaTexture = false : [false, true];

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
Texture2D inputTexture;
Texture2D glareTexture;
Texture2D g_hdrBuffer;
Texture2D colorTexture;
Texture2D starTexture;
Texture2D sunTexture;
Texture2D g_alphaTexture;

sampler colorSampler = sampler_state
{
    Texture = colorTexture;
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

sampler g_alphaTextureSampler = sampler_state
{
    Texture = g_alphaTexture;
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

sampler g_hdrBufferLINEARSampler = sampler_state
{
    Texture = g_hdrBuffer;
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

sampler glareTextureLINEARSampler = sampler_state
{
    Texture = glareTexture;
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

sampler inputTextureLINEARSampler = sampler_state
{
    Texture = inputTexture;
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

sampler starSampler = sampler_state
{
    Texture = starTexture;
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

sampler sunSampler = sampler_state
{
    Texture = sunTexture;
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

struct VS_OUTPUT
{
    float4 sv_position0 : SV_Position0;
    float4 texcoord0 : TEXCOORD0;
    float2 texcoord1 : TEXCOORD1;
};

struct PS_OUTPUT
{
    float4 sv_target0 : SV_Target0;
};

struct VS_OUTPUT_1
{
    float4 sv_position0 : SV_Position0;
    float3 texcoord0 : TEXCOORD0;
    float2 texcoord1 : TEXCOORD1;
};

struct VS_INPUT
{
    float4 position0 : POSITION0;
    float2 texcoord0 : TEXCOORD0;
};

VS_OUTPUT fxo_entry0(VS_INPUT input)
{
    VS_OUTPUT output;
    float ratio = g_screen.y / g_screen.x;
    float3 transformed = mul(float4(g_cameraPos.xyz - g_sunLight.m_dir * g_farPlane.x, 1.0), g_viewProjMat).xyw;
    float2 ratio1 = transformed.xy / transformed.z;

    output.sv_position0 = float4(input.position0.xy, 0.0, 1.0);
    output.texcoord0 = float4(input.texcoord0.xyx * float3(1.0, 1.0, 2.0) + float3(0.0, 0.0, -1.0), ratio
        * (input.texcoord0.y * 2.0 - 1.0));
    output.texcoord1 = float2(ratio1.x, ratio * -ratio1.y);

    return output;
}

PS_OUTPUT fxo_entry1(VS_OUTPUT input, uniform bool GlareEnabled, uniform bool HaloEnabled,
    uniform bool StarBurstEnabled, uniform bool UseAlphaTexture)
{
    PS_OUTPUT output;
    float2 sum = 1.0 - input.texcoord0.xy;
    float2 sum1 = 0.5 - sum;
    float2 product = sum1 * g_lensFlareParams2.z;
    float2 value = dot(product, product) == 0.0 ? 0.0 : normalize(product);
    float2 product1 = g_lensFlareParams2.w * float2(0.005, 0.01);
    float2 sum2 = 1.0 - inputTextureDRRParams.zw;
    int index = 0;
    float value3 = 0.0;
    float value1 = 0.0;
    float value2 = 0.0;

    [loop]
    while (true)
    {
        float value4 = float(index);

        if (value4 >= 8.0)
        {
            break;
        }

        float2 value5 = frac(product * value4 + sum);
        float vectorLength = length(0.5 - value5);
        float sum3 = 1.0 - vectorLength * 1.4142271;
        float value6 = min(vectorLength * 7.0711355, 1.0);
        float product2 = sum3 * sum3 * (value6 * value6);
        float4 product3 = min(sum2.xyxy, value.xyxy * product1.xxyy + value5.xyxy) * inputTextureDRRParams.xyxy;

        index += 1;
        value3 += tex2Dlod(inputTextureLINEARSampler, float4(product3.zw, 0.0, 0.0)).z * product2;
        value1 += tex2Dlod(inputTextureLINEARSampler, float4(min(sum2, value5) * inputTextureDRRParams.xy, 0.0, 0.0)).x
            * product2;
        value2 += tex2Dlod(inputTextureLINEARSampler, float4(product3.xy, 0.0, 0.0)).y * product2;
    }

    float4 colorTextureSample = tex2D(colorSampler, (length(sum1) / (g_lensFlareParams1.z * 0.7071)).xx);
    float product11 = colorTextureSample.x * value1;
    float product12 = colorTextureSample.y * value2;
    float product13 = colorTextureSample.z * value3;

    output.sv_target0.w = 1.0;

    if (HaloEnabled)
    {
        float product4 = tex2D(starSampler, input.texcoord0.xy).y * g_lensFlareParams2.y;
        float2 sum4 = value * g_lensFlareParams2.x + sum;
        float vectorLength1 = length(0.5 - frac(sum4));
        float sum5 = 1.0 - vectorLength1 * 1.4142271;
        float product5 = sum5 * sum5;
        float value7 = min(vectorLength1 * 7.0711355, 1.0);
        float product6 = value7 * value7 * (product5 * product5 * sum5);
        float4 product7 = min(sum2.xyxy, value.xyxy * product1.xxyy + sum4.xyxy) * inputTextureDRRParams.xyxy;

        product11 += product4 * (product6
            * tex2Dlod(inputTextureLINEARSampler, float4(min(sum2, sum4) * inputTextureDRRParams.xy, 0.0, 0.0)).x);
        product12 += product4 * (product6 * tex2Dlod(inputTextureLINEARSampler, float4(product7.xy, 0.0, 0.0)).y);
        product13 += product4 * (product6 * tex2Dlod(inputTextureLINEARSampler, float4(product7.zw, 0.0, 0.0)).z);
    }

    bool condition;
    float value8, value9;
    float3 product10;
    float4 sunTextureSample;

    if (StarBurstEnabled)
    {
        float2 product9, product8;

        if (UseAlphaTexture)
        {
            float2 sum6 = 1.0 - g_DRRParams.zw;

            product8 = min(sum6, input.texcoord1 * 0.5 + 0.5) * g_DRRParams.xy;
            product9 = min(sum6, input.texcoord0.xy) * g_DRRParams.xy;
        }
        else
        {
            value8 = g_temporalSunVisibility;
        }

        if (UseAlphaTexture)
        {
            value8 = sqrt(tex2Dlod(g_alphaTextureSampler, float4(product8, 0.0, 0.0)).w
                * tex2Dlod(g_alphaTextureSampler, float4(product9, 0.0, 0.0)).w) * g_temporalSunVisibility;
        }

        sunTextureSample = tex2Dlod(sunSampler,
            float4((input.texcoord0.zw - input.texcoord1) / (max(value8, 0.0001) * g_sunParams.x) * 0.5 + 0.5, 0.0,
            0.0));
        condition = 0.0 >= g_PMREMSettings.z;
        value9 = exp2(sunTextureSample.w * 9.0);
        product10 = sunTextureSample.xyz * sunTextureSample.xyz;
    }

    float3 ratio, value10;

    if (GlareEnabled)
    {
        ratio = tex2Dlod(glareTextureLINEARSampler,
            float4(min(1.0 - glareTextureDRRParams.zw, input.texcoord0.xy) * glareTextureDRRParams.xy, 0.0, 0.0)).xyz
            * g_lensFlareParams1.y / g_lensFlareParams1.w;

        if (!StarBurstEnabled)
        {
            value10 = ratio;
        }
    }

    if (StarBurstEnabled)
    {
        value10 = value8 * g_HDRParams.y
            * ((condition ? value9 * product10 * 0.125 : sunTextureSample.xyz) * g_sunLight.m_color.xyz
            * g_sunTintColor.xyz);
    }

    float sum9, sum7, sum8;

    if (GlareEnabled || StarBurstEnabled)
    {
        sum7 = product11 + value10.x;
        sum8 = product12 + value10.y;
        sum9 = product13 + value10.z;
    }
    else
    {
        output.sv_target0.xyz = float3(product11, product12, product13);
    }

    if (!GlareEnabled && StarBurstEnabled || GlareEnabled && !StarBurstEnabled)
    {
        output.sv_target0.xyz = float3(sum7, sum8, sum9);
    }
    else if (StarBurstEnabled)
    {
        output.sv_target0.xyz = float3(sum7 + ratio.x, sum8 + ratio.y, sum9 + ratio.z);
    }

    return output;
}

VS_OUTPUT_1 fxo_entry2(VS_INPUT input)
{
    VS_OUTPUT_1 output;

    output.sv_position0 = float4(input.position0.xy, 0.0, 1.0);
    output.texcoord0 = g_cameraDirsWS[uint(input.position0.z)].xyz
        - ((g_cameraDirsWS[2].xyz - g_cameraDirsWS[0].xyz) * g_TAAParams.x
        + (g_cameraDirsWS[1].xyz - g_cameraDirsWS[0].xyz) * g_TAAParams.y);
    output.texcoord1 = input.texcoord0;

    return output;
}

static const float fxo_table3_0[3] = {
    0.7071, 0.9659, 0.2587
};
static const float fxo_table3_1[3] = {
    -0.7071, 0.2587, 0.9659
};

PS_OUTPUT fxo_entry3(VS_OUTPUT_1 input)
{
    PS_OUTPUT output;
    float2 sum = 1.0 - g_hdrBufferDRRParams.zw;
    float3 value = 0.0;

    [loop]
    for (int index = 0; index < 3; index++)
    {
        float product = fxo_table3_0[index] * g_glareSize;
        float product1 = g_screen.x * fxo_table3_1[index] / g_screen.y * g_glareSize;
        float3 value1 = 0.0;

        [loop]
        for (int index1 = 0; index1 < 6; index1++)
        {
            float value2 = float(index1);
            float power = pow(1.0 - value2 * 0.16666667, 0.7);
            float sum1 = product * value2 + input.texcoord1.x;
            float value3 = min(sum.y, input.texcoord1.y - product1 * value2);
            float product2 = min(sum.x, input.texcoord1.x - product * value2) * g_hdrBufferDRRParams.x;
            float4 hdrBufferSample = tex2Dlod(g_hdrBufferLINEARSampler,
                float4(float2(min(sum.x, sum1) * g_hdrBufferDRRParams.x,
                min(sum.y, product1 * value2 + input.texcoord1.y) * g_hdrBufferDRRParams.y), 0.0, 0.0));
            float3 sum2 = power * float3(0.5, 0.2, -0.7) + float3(0.2, 0.2, 0.9);

            value1 = power * tex2Dlod(g_hdrBufferLINEARSampler,
                float4(float2(product2, value3 * g_hdrBufferDRRParams.y), 0.0, 0.0)).xyz * sum2
                + (power * hdrBufferSample.xyz * sum2 + value1);
        }

        value += value1 * 0.12508097;
    }

    output.sv_target0 = float4(value * 0.33333334, 1.0);

    return output;
}

PS_OUTPUT fxo_entry4(VS_OUTPUT_1 input)
{
    PS_OUTPUT output;
    float sum = 0.0 + input.texcoord1.x;
    float2 sum1 = 1.0 - g_hdrBufferDRRParams.zw;
    float product = min(sum, sum1.x) * g_hdrBufferDRRParams.x;
    float product1 = min(input.texcoord1.y - g_screen.w, sum1.y) * g_hdrBufferDRRParams.y;
    float3 sum2 = tex2Dlod(g_hdrBufferLINEARSampler, float4(float2(product, product1), 0.0, 0.0)).xyz
        + tex2Dlod(g_hdrBufferLINEARSampler,
        float4(min(sum1, input.texcoord1) * g_hdrBufferDRRParams.xy, 0.0, 0.0)).xyz;
    float4 hdrBufferSample = tex2Dlod(g_hdrBufferLINEARSampler,
        float4(float2(min(sum1.x, sum) * g_hdrBufferDRRParams.x, min(sum1.y, g_screen.w + input.texcoord1.y)
        * g_hdrBufferDRRParams.y), 0.0, 0.0));
    float product2 = min(sum1.y, 0.0 + input.texcoord1.y) * g_hdrBufferDRRParams.y;
    float3 sum3 = hdrBufferSample.xyz + sum2
        + tex2Dlod(g_hdrBufferLINEARSampler,
        float4(float2(min(sum1.x, g_screen.z + input.texcoord1.x) * g_hdrBufferDRRParams.x, product2), 0.0, 0.0)).xyz;
    float3 product3 = (sum3 + tex2Dlod(g_hdrBufferLINEARSampler,
        float4(float2(min(sum1.x, input.texcoord1.x - g_screen.z) * g_hdrBufferDRRParams.x, product2), 0.0, 0.0)).xyz)
        * 0.2;
    float dotProduct = dot(product3, float3(0.2125, 0.7154, 0.0721));
    float3 ratio = product3 / max(dotProduct, 0.0001);

    output.sv_target0 = float4(saturate(dotProduct - g_objectThreshold) * g_lensFlareParams1.w
        * (ratio * min(dotProduct, g_objectThreshold * 2.0)), 1.0);

    return output;
}

PS_OUTPUT fxo_entry5(VS_OUTPUT_1 input, uniform bool UseAlphaTexture)
{
    PS_OUTPUT output;
    float3 transformed = mul(float4(g_cameraPos.xyz - g_sunLight.m_dir * g_farPlane.x, 1.0), g_viewProjMat).xyw;
    float2 ratio = transformed.xy / transformed.z;
    float sum = 0.5 - g_screen.y * ratio.y * 0.5 / g_screen.x;
    float sum1 = (input.texcoord1.y - 0.5) * g_screen.y / g_screen.x + 0.5;
    float value = max(1.0 - min(length(float2(ratio.x * 0.5 + 0.5 - input.texcoord1.x, sum - sum1)), 1.0) * 20.0, 0.0);
    float value1;
    float2 sum2;

    if (UseAlphaTexture)
    {
        sum2 = 1.0 - g_DRRParams.zw;
    }
    else
    {
        value1 = g_temporalSunVisibility;
    }

    if (UseAlphaTexture)
    {
        value1 = tex2Dlod(g_alphaTextureSampler,
            float4(float2(min(input.texcoord1.x, sum2.x) * g_DRRParams.x, min(sum1, sum2.y) * g_DRRParams.y), 0.0,
            0.0)).w * g_temporalSunVisibility;
    }

    float3 product = value * value * value1 * g_sunLight.m_color.xyz;
    bool3 condition = product * g_HDRParams.y - 0.0001 < 0.0;

    if (condition.z || condition.y || condition.x)
    {
        discard;
    }

    output.sv_target0 = float4(product * g_HDRParams.y * g_lensFlareParams1.x, 1.0);

    return output;
}

technique LensFlare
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
            DepthAccess = NONE;
            DepthBias = 0.0;
            SlopeScaledDepthBias = 0.0;
            DepthFunc = GEQUAL;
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
            ColorWriteMask1 = NONE;
            ColorWriteMask2 = NONE;
            ColorWriteMask3 = NONE;
            ColorWriteMask4 = NONE;
            MultisampleEnable = false;
            AlphaToCoverage = false;
        };
        VertexShader = compile vs_4_0 fxo_entry0();
        PixelShader = compile ps_4_0 fxo_entry1(g_glareEnabled, g_haloEnabled, g_starBurstEnabled, g_useAlphaTexture);
    }
}

technique LensGlare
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
            DepthAccess = NONE;
            DepthBias = 0.0;
            SlopeScaledDepthBias = 0.0;
            DepthFunc = GEQUAL;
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
            ColorWriteMask1 = NONE;
            ColorWriteMask2 = NONE;
            ColorWriteMask3 = NONE;
            ColorWriteMask4 = NONE;
            MultisampleEnable = false;
            AlphaToCoverage = false;
        };
        VertexShader = compile vs_4_0 fxo_entry2();
        PixelShader = compile ps_4_0 fxo_entry3();
    }
}

technique LensThreshold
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
            DepthAccess = NONE;
            DepthBias = 0.0;
            SlopeScaledDepthBias = 0.0;
            DepthFunc = GEQUAL;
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
            ColorWriteMask1 = NONE;
            ColorWriteMask2 = NONE;
            ColorWriteMask3 = NONE;
            ColorWriteMask4 = NONE;
            MultisampleEnable = false;
            AlphaToCoverage = false;
        };
        VertexShader = compile vs_4_0 fxo_entry2();
        PixelShader = compile ps_4_0 fxo_entry4();
    }
}

technique SunMask
{
    pass Main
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
            StencilFunc = DISABLE;
            StencilFail = KEEP;
            StencilDepthFail = KEEP;
            StencilPass = KEEP;
            StencilRef = 0;
            StencilMask = 0;
            StencilWriteMask = 0;
            ColorWriteMask0 = ALL;
            ColorWriteMask1 = NONE;
            ColorWriteMask2 = NONE;
            ColorWriteMask3 = NONE;
            ColorWriteMask4 = NONE;
            MultisampleEnable = false;
            AlphaToCoverage = false;
        };
        VertexShader = compile vs_4_0 fxo_entry2();
        PixelShader = compile ps_4_0 fxo_entry5(g_useAlphaTexture);
    }
}

