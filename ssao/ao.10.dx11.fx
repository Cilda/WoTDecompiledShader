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
float4 g_packedParams0;
float4 g_packedParams1;
bool g_halfResolution = true;
float g_taaSampleIndex;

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
selection bool g_useLowPrecisionDepth = false : [true, false];
selection bool g_enableTAA = false : [true, false];
selection bool g_lowQuality = false : [true, false];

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
Texture2D g_LowPrecisionDepthTexture;
Texture2D g_noiseMapSSAO;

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
sampler g_GBufferChannel1Sampler = sampler_state
{
    Texture = g_GBufferChannel1;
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

sampler g_LowPrecisionDepthTexturePOINTSampler = sampler_state
{
    Texture = g_LowPrecisionDepthTexture;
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

sampler g_hierarchicalZMapSampler = sampler_state
{
    Texture = g_hierarchicalZMap;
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

sampler g_noiseMapSmlSampler = sampler_state
{
    Texture = g_noiseMapSSAO;
    SamplerState = SamplerState {
        AddressU = WRAP;
        AddressV = WRAP;
        AddressW = WRAP;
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

PS_OUTPUT fxo_entry1(VS_OUTPUT input)
{
    PS_OUTPUT output;

    output.sv_target0 = float4(tex2Dlod(g_hierarchicalZMapSampler, float4(input.texcoord1, 0.0, 0.0)).x, 0.0, 0.0, 0.0);

    return output;
}

PS_OUTPUT fxo_entry2(VS_OUTPUT input, uniform bool EnableTAA, uniform bool LowQuality,
    uniform bool UseLowPrecisionDepth)
{
    PS_OUTPUT output;
    float product = g_packedParams0.x * g_screen.x * g_DRRParams.x;
    float value148;

    if (product >= 1.0)
    {
        float2 factor = saturate(input.texcoord1);
        float2 product1 = factor * g_DRRParams.xy;
        float2 ratio = product1 / g_DRRParams.xy;
        float value = g_halfResolution ? 1.0 : 0.0;
        float4 hierarchicalZMapSample = tex2Dlod(g_hierarchicalZMapSampler, float4(product1, 0.0, value));
        float4 blended = lerp(g_cameraDirsVS[0], g_cameraDirsVS[1], ratio.y);
        float2 product2 = hierarchicalZMapSample.x * lerp(blended.xy, blended.zw, ratio.x);
        float product3 = hierarchicalZMapSample.x * g_farPlane.x;
        float2 product4 = factor * g_DRRParams.xy;
        float sum2 = product4.x - g_screen.z;
        float2 sum1 = product4 + 0.0;
        float4 hierarchicalZMapSample2 = tex2Dlod(g_hierarchicalZMapSampler, float4(float2(sum2, sum1.y), 0.0, value));
        float2 sum = product4 + g_screen.zw;
        float4 hierarchicalZMapSample1 = tex2Dlod(g_hierarchicalZMapSampler, float4(float2(sum.x, sum1.y), 0.0, value));
        float2 ratio2 = sum1 / g_DRRParams.xy;
        float4 blended1 = lerp(g_cameraDirsVS[0], g_cameraDirsVS[1], ratio2.y);
        float2 ratio1 = sum / g_DRRParams.xy;
        float4 hierarchicalZMapSample3 = tex2Dlod(g_hierarchicalZMapSampler, float4(float2(sum1.x, sum.y), 0.0, value));
        float4 blended2 = lerp(g_cameraDirsVS[0], g_cameraDirsVS[1], ratio1.y);
        float sum3 = product4.y - g_screen.w;
        float4 hierarchicalZMapSample4 = tex2Dlod(g_hierarchicalZMapSampler, float4(float2(sum1.x, sum3), 0.0, value));
        float4 blended3 = lerp(g_cameraDirsVS[0], g_cameraDirsVS[1], sum3 / g_DRRParams.y);
        float2 sum4 = lerp(blended1.xy, blended1.zw, ratio1.x) * hierarchicalZMapSample1.x - product2;
        float sum5 = g_farPlane.x * hierarchicalZMapSample1.x - product3;
        float2 sum6 = product2 - lerp(blended1.xy, blended1.zw, sum2 / g_DRRParams.x) * hierarchicalZMapSample2.x;
        float sum7 = product3 - g_farPlane.x * hierarchicalZMapSample2.x;
        bool condition = dot(float3(sum4, sum5), float3(sum4, sum5)) < dot(float3(sum6, sum7), float3(sum6, sum7));
        float2 value1 = condition ? sum4 : sum6;
        float value2 = condition ? sum5 : sum7;
        float2 sum8 = lerp(blended2.xy, blended2.zw, ratio2.x) * hierarchicalZMapSample3.x - product2;
        float sum9 = g_farPlane.x * hierarchicalZMapSample3.x - product3;
        float2 sum10 = product2 - lerp(blended3.xy, blended3.zw, ratio2.x) * hierarchicalZMapSample4.x;
        float sum11 = product3 - g_farPlane.x * hierarchicalZMapSample4.x;
        bool condition1 = dot(float3(sum8, sum9), float3(sum8, sum9)) < dot(float3(sum10, sum11), float3(sum10, sum11));
        float product5 = g_screen.z * g_screen.y;
        float2 product6 = product5 * (condition1 ? sum8 : sum10);
        float product7 = product5 * (condition1 ? sum9 : sum11);
        float value3 = max(product3 * (g_packedParams0.x / g_jitteredProjMat[0].x), g_packedParams0.y);
        float product8 = value3 * value3;
        float ratio3 = -1.0 / product8;
        float4 noiseMapSSAOSample = tex2Dlod(g_noiseMapSmlSampler,
            float4(product1 * g_screen.xy * 0.33333334, 0.0, 0.0));
        float factor1 = saturate(noiseMapSSAOSample.z * 0.9 + 0.1);
        float2 product10 = product * (LowQuality ? 0.33333334 : 0.2) * g_screen.zw;
        float product21 = g_farPlane.x * hierarchicalZMapSample.x;
        float noiseMapSSAOY1;
        float2 value4;

        if (EnableTAA)
        {
            value4 = (0.0 < frac((input.sv_position0.y + input.sv_position0.x) * 0.5) ? 1.0 : 0.0) == g_taaSampleIndex
                ? 0.707106 : float2(1.0, 0.0);
            noiseMapSSAOY1 = dot(value4.yx, noiseMapSSAOSample.xy);
        }
        else
        {
            value4 = 0.707106;
        }

        float product11 = noiseMapSSAOSample.y * value4.y;
        float product12 = value4.x * noiseMapSSAOSample.x;
        float sum12 = product12 - product11;
        float noiseMapSSAOY;

        if (EnableTAA)
        {
            noiseMapSSAOY = sum12;
        }
        else
        {
            noiseMapSSAOY = noiseMapSSAOSample.y;
            noiseMapSSAOY1 = noiseMapSSAOSample.y;
        }

        float product15 = product10.x * sum12;
        float sum16 = round(factor1 * product15 * g_screen.x) * g_screen.z + product1.x;
        float value9 = round(product15 * g_screen.x);
        float product18 = value9 * g_screen.z;
        float2 product19 = product18 * value1;
        float product20 = product18 * value2;
        float sum17 = round((factor1 * product18 + sum12 * g_screen.z) * g_screen.x) * g_screen.z + product1.x;
        float sum20 = value9 * g_screen.z + sum16;
        float value15;

        if (EnableTAA)
        {
            value15 = -sum12;
        }
        else
        {
            value15 = noiseMapSSAOSample.x * -1.0;
        }

        float product26 = product10.y * value15;
        float value17 = round(product26 * g_screen.y);
        float product28 = value17 * g_screen.w;
        float2 product29 = product6 * product28;
        float product30 = product7 * product28;
        float sum32 = round(factor1 * product26 * g_screen.y) * g_screen.w + product1.y;
        float sum33 = round((factor1 * product28 + value15 * g_screen.w) * g_screen.y) * g_screen.w + product1.y;
        float4 blended7 = lerp(g_cameraDirsVS[0], g_cameraDirsVS[1], sum33 / g_DRRParams.y);
        float sum48 = value17 * g_screen.w + sum32;
        float4 blended9 = lerp(g_cameraDirsVS[0], g_cameraDirsVS[1], sum48 / g_DRRParams.y);
        float product39 = noiseMapSSAOY * -1.0;
        float product45 = product10.x * product39;
        float sum68 = round(product45 * factor1 * g_screen.x) * g_screen.z + product1.x;
        float value37 = round(product45 * g_screen.x);
        float product53 = value37 * g_screen.z;
        float sum79 = round((factor1 * product53 + product39 * g_screen.z) * g_screen.x) * g_screen.z + product1.x;
        float ratio21 = sum79 / g_DRRParams.x;
        float sum104 = value37 * g_screen.z + sum68;
        float ratio32 = sum20 / g_DRRParams.x;
        float ratio33 = sum104 / g_DRRParams.x;
        bool condition8, condition12, condition13, condition14, condition19, condition35;
        float product31, ratio9, sum85, dotProduct6, ratio27, dotProduct9, ratio31, value50, dotProduct11,
            dotProduct12, ratio40, ratio41, value58, product73, lowPrecisionDepthTextureX18,
            lowPrecisionDepthTextureX12, dotProduct16, ratio49, value65, product54, dotProduct22, product85, value68,
            sum173, value107, product98, value114, value69, sum13, value64;
        float2 product9, product27, sum40, ratio11, sum43, sum47, ratio13, ratio14, sum51, ratio16, sum55, product56,
            sum115, sum130, blended38, sum110;
        float4 blended23, blended26;

        if (EnableTAA)
        {
            value50 = ratio32;
        }
        else
        {
            value50 = ratio33;
            product9 = noiseMapSSAOSample.xy * float2(0.707106, -0.707106);
            sum13 = product12 - product9.y;
            sum12 = product9.x + product11;

            float sum14 = product9.x + product9.y;
            float2 product22 = noiseMapSSAOSample.xy * product10;

            product31 = noiseMapSSAOSample.x * -0.707106;

            float sum45 = product31 - product11;
            float2 product38 = -noiseMapSSAOSample.xy * product10;

            sum55 = noiseMapSSAOSample.y * float2(0.707106, -0.707106) - noiseMapSSAOSample.x * 0.707106;

            float2 product25 = product10 * noiseMapSSAOSample.yx;
            float2 value36 = round(product38 * g_screen.xy);
            float2 sum39 = round(factor1 * product25 * g_screen.xy) * g_screen.zw + product1;
            float2 value16 = round(product25 * g_screen.xy);
            float2 sum56 = round(factor1 * product22 * g_screen.xy) * g_screen.zw + product1;

            product27 = value16 * g_screen.zw;

            float2 sum30 = product27.x * value1 + product29;
            float sum31 = 0.05240778 - (product27.x * value2 + product30) * rsqrt(dot(sum30, sum30));

            ratio9 = sum31 / sqrt(sum31 * sum31 + 1.0);
            sum40 = round((factor1 * product27 + noiseMapSSAOSample.yx * g_screen.zw) * g_screen.xy) * g_screen.zw
                + product1;
            ratio11 = sum40 / g_DRRParams.xy;

            if (UseLowPrecisionDepth)
            {
                lowPrecisionDepthTextureX12 = tex2Dlod(g_LowPrecisionDepthTexturePOINTSampler,
                    float4(float2(sum79, sum40.y), 0.0, 0.0)).x;
            }
            else
            {
                lowPrecisionDepthTextureX12 = tex2Dlod(g_hierarchicalZMapSampler,
                    float4(float2(sum79, sum40.y), 0.0, value)).x;
            }

            float4 blended21 = lerp(g_cameraDirsVS[0], g_cameraDirsVS[1], ratio11.y);

            product54 = lowPrecisionDepthTextureX12 * g_farPlane.x;

            float2 product55 = value36 * g_screen.zw;
            float2 sum84 = product55.x * value1 + product6 * product55.y;

            sum85 = 0.05240778 - (product55.x * value2 + product7 * product55.y) * rsqrt(dot(sum84, sum84));
            product56 = factor1 * product55;
            sum79 = round((product56.x - noiseMapSSAOSample.x * g_screen.z) * g_screen.x) * g_screen.z + product1.x;

            float2 sum86 = round(factor1 * product38 * g_screen.xy) * g_screen.zw + product1;

            sum47 = value16 * g_screen.zw + sum39;
            ratio13 = sum47 / g_DRRParams.xy;

            float2 sum97 = value36 * g_screen.zw + sum86;
            float2 ratio36 = sum97 / g_DRRParams.xy;
            float lowPrecisionDepthTextureX17;

            if (UseLowPrecisionDepth)
            {
                lowPrecisionDepthTextureX17 = tex2Dlod(g_LowPrecisionDepthTexturePOINTSampler,
                    float4(sum97, 0.0, 0.0)).x;
            }
            else
            {
                lowPrecisionDepthTextureX17 = tex2Dlod(g_hierarchicalZMapSampler, float4(sum97, 0.0, value)).x;
            }

            float sum108 = g_farPlane.x * lowPrecisionDepthTextureX17 - product3;
            float4 blended32 = lerp(g_cameraDirsVS[0], g_cameraDirsVS[1], ratio36.y);
            float2 sum109 = lerp(blended32.xy, blended32.zw, ratio36.x) * lowPrecisionDepthTextureX17 - product2;

            dotProduct11 = dot(float3(sum109, sum108), float3(sum109, sum108));
            condition12 = dotProduct11 < product8;

            float product64 = product10.x * sum45;
            float product65 = product10.y * sum14;
            float sum111 = round(product64 * factor1 * g_screen.x) * g_screen.z + product1.x;
            float sum112 = round(product65 * factor1 * g_screen.y) * g_screen.w + product1.y;
            float value55 = round(product64 * g_screen.x);
            float sum113 = value55 * g_screen.z + sum111;
            float value56 = round(product65 * g_screen.y);
            float sum114 = value56 * g_screen.w + sum112;

            if (UseLowPrecisionDepth)
            {
                lowPrecisionDepthTextureX18 = tex2Dlod(g_LowPrecisionDepthTexturePOINTSampler,
                    float4(float2(sum113, sum114), 0.0, 0.0)).x;
            }
            else
            {
                lowPrecisionDepthTextureX18 = tex2Dlod(g_hierarchicalZMapSampler,
                    float4(float2(sum113, sum114), 0.0, value)).x;
            }

            float4 blended33 = lerp(g_cameraDirsVS[0], g_cameraDirsVS[1], sum114 / g_DRRParams.y);
            float product67 = value55 * g_screen.z;
            float product68 = value56 * g_screen.w;
            float2 sum125 = product67 * value1 + product6 * product68;
            float sum126 = 0.05240778 - (product67 * value2 + product7 * product68) * rsqrt(dot(sum125, sum125));
            float ratio38 = sum126 / sqrt(sum126 * sum126 + 1.0);
            float sum127 = round((factor1 * product67 + sum45 * g_screen.z) * g_screen.x) * g_screen.z + product1.x;
            float sum128 = round((factor1 * product68 + sum14 * g_screen.w) * g_screen.y) * g_screen.w + product1.y;
            float lowPrecisionDepthTextureX21;

            if (UseLowPrecisionDepth)
            {
                lowPrecisionDepthTextureX21 = tex2Dlod(g_LowPrecisionDepthTexturePOINTSampler,
                    float4(float2(sum127, sum128), 0.0, 0.0)).x;
            }
            else
            {
                lowPrecisionDepthTextureX21 = tex2Dlod(g_hierarchicalZMapSampler,
                    float4(float2(sum127, sum128), 0.0, value)).x;
            }

            float4 blended36 = lerp(g_cameraDirsVS[0], g_cameraDirsVS[1], sum128 / g_DRRParams.y);
            float2 sum129 = lerp(blended36.xy, blended36.zw, sum127 / g_DRRParams.x) * lowPrecisionDepthTextureX21
                - product2;
            float product69 = rsqrt(dot(sum129, sum129)) * (product21 - lowPrecisionDepthTextureX21 * g_farPlane.x);
            float ratio39 = product69 / sqrt(product69 * product69 + 1.0);

            sum115 = lerp(blended33.xy, blended33.zw, sum113 / g_DRRParams.x) * lowPrecisionDepthTextureX18 - product2;

            float product71 = rsqrt(dot(sum115, sum115)) * (product21 - lowPrecisionDepthTextureX18 * g_farPlane.x);

            ratio41 = product71 / sqrt(product71 * product71 + 1.0);
            sum110 = lerp(blended21.xy, blended21.zw, ratio21) * lowPrecisionDepthTextureX12 - product2;

            float2 value57 = round(product22 * g_screen.xy);

            sum130 = value57 * g_screen.zw + sum56;

            float2 ratio42 = sum130 / g_DRRParams.xy;
            float4 blended37 = lerp(g_cameraDirsVS[0], g_cameraDirsVS[1], ratio42.y);

            blended38 = lerp(blended37.xy, blended37.zw, ratio42.x);

            if (!LowQuality)
            {
                value58 = blended38.x;
            }
            else
            {
                value58 = g_farPlane.x;
            }

            product73 = rsqrt(dot(sum109, sum109)) * (product21 - lowPrecisionDepthTextureX17 * g_farPlane.x);

            float2 product74 = value57 * g_screen.zw;
            float2 sum133 = product74.x * value1 + product6 * product74.y;
            float sum134 = 0.05240778 - (product74.x * value2 + product7 * product74.y) * rsqrt(dot(sum133, sum133));
            float ratio46 = sum134 / sqrt(sum134 * sum134 + 1.0);
            float2 sum135 = round((factor1 * product74 + noiseMapSSAOSample.xy * g_screen.zw) * g_screen.xy)
                * g_screen.zw + product1;
            float2 ratio45 = sum135 / g_DRRParams.xy;
            float4 blended41 = lerp(g_cameraDirsVS[0], g_cameraDirsVS[1], ratio45.y);
            float lowPrecisionDepthTextureX29;

            if (UseLowPrecisionDepth)
            {
                lowPrecisionDepthTextureX29 = tex2Dlod(g_LowPrecisionDepthTexturePOINTSampler,
                    float4(sum135, 0.0, 0.0)).x;
            }
            else
            {
                lowPrecisionDepthTextureX29 = tex2Dlod(g_hierarchicalZMapSampler, float4(sum135, 0.0, value)).x;
            }

            float sum139 = g_farPlane.x * lowPrecisionDepthTextureX29 - product3;
            float2 sum140 = lerp(blended41.xy, blended41.zw, ratio45.x) * lowPrecisionDepthTextureX29 - product2;
            float dotProduct15 = dot(float3(sum140, sum139), float3(sum140, sum139));
            bool condition16 = dotProduct15 < product8;
            float sum150 = g_farPlane.x * lowPrecisionDepthTextureX21 - product3;
            float dotProduct20 = dot(float3(sum129, sum150), float3(sum129, sum150));
            bool condition21 = dotProduct20 < product8;

            value64 = condition21 ? max(ratio39, ratio38) : ratio38;
            value65 = condition21 ? (dotProduct20 * ratio3 + 1.0) * max(ratio39 - ratio38, 0.0) : 0.0;

            float product80 = (product21 - lowPrecisionDepthTextureX29 * g_farPlane.x) * rsqrt(dot(sum140, sum140));
            float ratio53 = product80 / sqrt(product80 * product80 + 1.0);

            value68 = condition16 ? max(ratio53, ratio46) : ratio46;
            value69 = condition16 ? (dotProduct15 * ratio3 + 1.0) * max(ratio53 - ratio46, 0.0) : 0.0;
            value107 = rsqrt(dot(sum110, sum110));

            if (!LowQuality)
            {
                sum43 = product27 * 2.0 + sum39;
                ratio14 = sum43 / g_DRRParams.xy;
                blended23 = lerp(g_cameraDirsVS[0], g_cameraDirsVS[1], ratio14.y);

                float2 sum88 = product55 * 2.0 + sum86;
                float2 ratio26 = sum88 / g_DRRParams.xy;
                float lowPrecisionDepthTextureX14;

                if (UseLowPrecisionDepth)
                {
                    lowPrecisionDepthTextureX14 = tex2Dlod(g_LowPrecisionDepthTexturePOINTSampler,
                        float4(sum88, 0.0, 0.0)).x;
                }
                else
                {
                    lowPrecisionDepthTextureX14 = tex2Dlod(g_hierarchicalZMapSampler, float4(sum88, 0.0, value)).x;
                }

                float4 blended24 = lerp(g_cameraDirsVS[0], g_cameraDirsVS[1], ratio26.y);
                float2 sum95 = lerp(blended24.xy, blended24.zw, ratio26.x) * lowPrecisionDepthTextureX14 - product2;
                float sum96 = lowPrecisionDepthTextureX14 * g_farPlane.x - product3;

                dotProduct6 = dot(float3(sum95, sum96), float3(sum95, sum96));
                condition8 = dotProduct6 < product8;

                float product60 = (product21 - lowPrecisionDepthTextureX14 * g_farPlane.x) * rsqrt(dot(sum95, sum95));

                ratio27 = product60 / sqrt(product60 * product60 + 1.0);
                sum51 = product27 * 3.0 + sum39;
                ratio16 = sum51 / g_DRRParams.xy;
                blended26 = lerp(g_cameraDirsVS[0], g_cameraDirsVS[1], ratio16.y);

                float2 sum87 = product55 * 3.0 + sum86;
                float2 ratio30 = sum87 / g_DRRParams.xy;
                float lowPrecisionDepthTextureX15;

                if (UseLowPrecisionDepth)
                {
                    lowPrecisionDepthTextureX15 = tex2Dlod(g_LowPrecisionDepthTexturePOINTSampler,
                        float4(sum87, 0.0, 0.0)).x;
                }
                else
                {
                    lowPrecisionDepthTextureX15 = tex2Dlod(g_hierarchicalZMapSampler, float4(sum87, 0.0, value)).x;
                }

                float sum102 = g_farPlane.x * lowPrecisionDepthTextureX15 - product3;
                float4 blended27 = lerp(g_cameraDirsVS[0], g_cameraDirsVS[1], ratio30.y);
                float2 sum103 = lerp(blended27.xy, blended27.zw, ratio30.x) * lowPrecisionDepthTextureX15 - product2;

                dotProduct9 = dot(float3(sum103, sum102), float3(sum103, sum102));

                float product62 = (product21 - lowPrecisionDepthTextureX15 * g_farPlane.x) * rsqrt(dot(sum103, sum103));

                ratio31 = product62 / sqrt(product62 * product62 + 1.0);
                condition13 = dotProduct9 < product8;

                float sum116 = product67 * 2.0 + sum111;
                float sum117 = product67 * 3.0 + sum111;
                float sum118 = product68 * 2.0 + sum112;
                float lowPrecisionDepthTextureX19;

                if (UseLowPrecisionDepth)
                {
                    lowPrecisionDepthTextureX19 = tex2Dlod(g_LowPrecisionDepthTexturePOINTSampler,
                        float4(float2(sum116, sum118), 0.0, 0.0)).x;
                }
                else
                {
                    lowPrecisionDepthTextureX19 = tex2Dlod(g_hierarchicalZMapSampler,
                        float4(float2(sum116, sum118), 0.0, value)).x;
                }

                float sum120 = g_farPlane.x * lowPrecisionDepthTextureX19 - product3;
                float4 blended34 = lerp(g_cameraDirsVS[0], g_cameraDirsVS[1], sum118 / g_DRRParams.y);
                float2 sum121 = lerp(blended34.xy, blended34.zw, sum116 / g_DRRParams.x) * lowPrecisionDepthTextureX19
                    - product2;

                dotProduct12 = dot(float3(sum121, sum120), float3(sum121, sum120));

                float sum122 = product68 * 3.0 + sum112;
                float lowPrecisionDepthTextureX20;

                if (UseLowPrecisionDepth)
                {
                    lowPrecisionDepthTextureX20 = tex2Dlod(g_LowPrecisionDepthTexturePOINTSampler,
                        float4(float2(sum117, sum122), 0.0, 0.0)).x;
                }
                else
                {
                    lowPrecisionDepthTextureX20 = tex2Dlod(g_hierarchicalZMapSampler,
                        float4(float2(sum117, sum122), 0.0, value)).x;
                }

                float4 blended35 = lerp(g_cameraDirsVS[0], g_cameraDirsVS[1], sum122 / g_DRRParams.y);
                float2 sum123 = lerp(blended35.xy, blended35.zw, sum117 / g_DRRParams.x) * lowPrecisionDepthTextureX20
                    - product2;
                float sum124 = g_farPlane.x * lowPrecisionDepthTextureX20 - product3;
                float dotProduct13 = dot(float3(sum123, sum124), float3(sum123, sum124));

                condition14 = dotProduct12 < product8;

                float product70 = (product21 - lowPrecisionDepthTextureX19 * g_farPlane.x) * rsqrt(dot(sum121, sum121));

                ratio40 = product70 / sqrt(product70 * product70 + 1.0);

                float2 sum131 = product74 * 3.0 + sum56;
                float2 ratio43 = sum131 / g_DRRParams.xy;
                float lowPrecisionDepthTextureX25;

                if (UseLowPrecisionDepth)
                {
                    lowPrecisionDepthTextureX25 = tex2Dlod(g_LowPrecisionDepthTexturePOINTSampler,
                        float4(sum131, 0.0, 0.0)).x;
                }
                else
                {
                    lowPrecisionDepthTextureX25 = tex2Dlod(g_hierarchicalZMapSampler, float4(sum131, 0.0, value)).x;
                }

                float4 blended40 = lerp(g_cameraDirsVS[0], g_cameraDirsVS[1], ratio43.y);
                float2 sum132 = product74 * 2.0 + sum56;
                float2 ratio44 = sum132 / g_DRRParams.xy;
                float4 blended39 = lerp(g_cameraDirsVS[0], g_cameraDirsVS[1], ratio44.y);
                float lowPrecisionDepthTextureX30;

                if (UseLowPrecisionDepth)
                {
                    lowPrecisionDepthTextureX30 = tex2Dlod(g_LowPrecisionDepthTexturePOINTSampler,
                        float4(sum132, 0.0, 0.0)).x;
                }
                else
                {
                    lowPrecisionDepthTextureX30 = tex2Dlod(g_hierarchicalZMapSampler, float4(sum132, 0.0, value)).x;
                }

                float2 sum141 = lerp(blended39.xy, blended39.zw, ratio44.x) * lowPrecisionDepthTextureX30 - product2;
                float sum142 = lowPrecisionDepthTextureX30 * g_farPlane.x - product3;

                dotProduct16 = dot(float3(sum141, sum142), float3(sum141, sum142));

                float2 sum143 = lerp(blended40.xy, blended40.zw, ratio43.x) * lowPrecisionDepthTextureX25 - product2;
                float product76 = (product21 - lowPrecisionDepthTextureX30 * g_farPlane.x) * rsqrt(dot(sum141, sum141));

                ratio49 = product76 / sqrt(product76 * product76 + 1.0);
                condition19 = dotProduct16 < product8;

                float sum159 = g_farPlane.x * lowPrecisionDepthTextureX25 - product3;

                dotProduct22 = dot(float3(sum143, sum159), float3(sum143, sum159));
                product85 = (product21 - lowPrecisionDepthTextureX25 * g_farPlane.x) * rsqrt(dot(sum143, sum143));
                condition35 = dotProduct13 < product8;
                sum173 = dotProduct13 * ratio3 + 1.0;
                product98 = (product21 - lowPrecisionDepthTextureX20 * g_farPlane.x) * rsqrt(dot(sum123, sum123));
                value114 = sqrt(product98 * product98 + 1.0);
            }
        }

        float sum23, ratio4, ratio6, sum26, sum34, lowPrecisionDepthTextureX3, sum50, sum89, ratio23, sum98, ratio28;
        float4 blended8, blended10;

        if (!LowQuality)
        {
            sum23 = product18 * 2.0 + sum16;
            ratio4 = sum23 / g_DRRParams.x;
            sum26 = product18 * 3.0 + sum16;
            ratio6 = sum26 / g_DRRParams.x;
            sum34 = product28 * 3.0 + sum32;
            blended8 = lerp(g_cameraDirsVS[0], g_cameraDirsVS[1], sum34 / g_DRRParams.y);
            sum50 = product28 * 2.0 + sum32;
            blended10 = lerp(g_cameraDirsVS[0], g_cameraDirsVS[1], sum50 / g_DRRParams.y);
            sum89 = product53 * 2.0 + sum68;
            ratio23 = sum89 / g_DRRParams.x;
            sum98 = product53 * 3.0 + sum68;
            ratio28 = sum98 / g_DRRParams.x;

            if (!EnableTAA)
            {
                if (UseLowPrecisionDepth)
                {
                    lowPrecisionDepthTextureX3 = tex2Dlod(g_LowPrecisionDepthTexturePOINTSampler,
                        float4(float2(sum43.x, sum50), 0.0, 0.0)).x;
                }
                else
                {
                    lowPrecisionDepthTextureX3 = tex2Dlod(g_hierarchicalZMapSampler,
                        float4(float2(sum43.x, sum50), 0.0, value)).x;
                }
            }
        }

        float value5;

        if (EnableTAA)
        {
            value5 = noiseMapSSAOY1;
        }
        else
        {
            value5 = sum12;
        }

        if (EnableTAA)
        {
            sum13 = -noiseMapSSAOY1;
        }

        float product13 = product10.x * sum13;
        float product14 = product10.y * sum12;
        float value6;

        if (!EnableTAA)
        {
            value6 = sum13 * g_screen.z;
        }
        else
        {
            value6 = -noiseMapSSAOY1 * g_screen.z;
        }

        float sum15 = round(factor1 * product14 * g_screen.y) * g_screen.w + product1.y;
        float value7 = round(product13 * g_screen.x);
        float value8 = round(product14 * g_screen.y);
        float product16 = value7 * g_screen.z;
        float product17 = value8 * g_screen.w;
        float sum18 = round(factor1 * product13 * g_screen.x) * g_screen.z + product1.x;
        float sum19 = value8 * g_screen.w + sum15;
        float2 product23 = product16 * value1;
        float2 value13;

        if (!EnableTAA)
        {
            value13 = product19;
        }
        else
        {
            value13 = product23;
            product23 = product19;
        }

        float2 sum27 = value13 + product6 * product17;
        float product24 = product16 * value2;
        float value14;

        if (!EnableTAA)
        {
            value14 = product20;
        }
        else
        {
            value14 = product24;
            product24 = product20;
        }

        float sum28 = 0.05240778 - (value14 + product7 * product17) * rsqrt(dot(sum27, sum27));
        float ratio8 = sum28 / sqrt(sum28 * sum28 + 1.0);
        float sum29 = round((factor1 * product16 + value6) * g_screen.x) * g_screen.z + product1.x;
        float value18;

        if (EnableTAA)
        {
            value18 = noiseMapSSAOY1;
        }
        else
        {
            value18 = product31 - product9.y;
        }

        float product32 = product10.x * value18;
        float value19 = round(product32 * g_screen.x);
        float product33 = value19 * g_screen.z;
        float2 product34 = product33 * value1;
        float product35 = product33 * value2;
        float sum37 = round((factor1 * product33 + value18 * g_screen.z) * g_screen.x) * g_screen.z + product1.x;
        float sum38 = round(factor1 * product32 * g_screen.x) * g_screen.z + product1.x;
        float ratio10 = sum37 / g_DRRParams.x;
        float value20;

        if (!EnableTAA)
        {
            value20 = sum40.x;
        }
        else
        {
            value20 = sum37;
        }

        float value21;

        if (!EnableTAA)
        {
            value21 = ratio11.x;
        }
        else
        {
            value21 = ratio10;
        }

        float lowPrecisionDepthTextureX1;

        if (UseLowPrecisionDepth)
        {
            lowPrecisionDepthTextureX1 = tex2Dlod(g_LowPrecisionDepthTexturePOINTSampler,
                float4(float2(value20, sum33), 0.0, 0.0)).x;
        }
        else
        {
            lowPrecisionDepthTextureX1 = tex2Dlod(g_hierarchicalZMapSampler,
                float4(float2(value20, sum33), 0.0, value)).x;
        }

        float2 sum41 = lerp(blended7.xy, blended7.zw, value21) * lowPrecisionDepthTextureX1 - product2;
        float sum42 = g_farPlane.x * lowPrecisionDepthTextureX1 - product3;
        float dotProduct = dot(float3(sum41, sum42), float3(sum41, sum42));
        float sum46 = value19 * g_screen.z + sum38;
        float value22;

        if (!EnableTAA)
        {
            value22 = sum47.x;
        }
        else
        {
            value22 = sum46;
        }

        float lowPrecisionDepthTextureX2;

        if (UseLowPrecisionDepth)
        {
            lowPrecisionDepthTextureX2 = tex2Dlod(g_LowPrecisionDepthTexturePOINTSampler,
                float4(float2(value22, sum48), 0.0, 0.0)).x;
        }
        else
        {
            lowPrecisionDepthTextureX2 = tex2Dlod(g_hierarchicalZMapSampler,
                float4(float2(value22, sum48), 0.0, value)).x;
        }

        float value28;

        if (EnableTAA)
        {
            value28 = noiseMapSSAOY1;
        }
        else
        {
            value28 = sum55.x;
            sum12 = sum55.x;
        }

        float product40 = product10.y * value28;
        float value29 = round(product40 * g_screen.y);
        float product41 = value29 * g_screen.w;
        float product42 = factor1 * product17;
        float product43 = factor1 * product41;
        float value30;

        if (!EnableTAA)
        {
            value30 = product43;
        }
        else
        {
            value30 = product42;
            product42 = product43;
        }

        float sum57 = round((product42 + value5 * g_screen.w) * g_screen.y) * g_screen.w + product1.y;
        float4 blended12 = lerp(g_cameraDirsVS[0], g_cameraDirsVS[1], sum57 / g_DRRParams.y);
        float sum58 = round(factor1 * product40 * g_screen.y) * g_screen.w + product1.y;
        float sum59 = value29 * g_screen.w + sum58;
        float value31;

        if (!EnableTAA)
        {
            value31 = sum19;
        }
        else
        {
            value31 = sum59;
        }

        float value32;

        if (!EnableTAA)
        {
            value32 = sum59;
        }
        else
        {
            value32 = sum19;
        }

        float4 blended13 = lerp(g_cameraDirsVS[0], g_cameraDirsVS[1], sum59 / g_DRRParams.y);
        float sum62 = round((value30 + sum12 * g_screen.w) * g_screen.y) * g_screen.w + product1.y;
        float4 blended16 = lerp(g_cameraDirsVS[0], g_cameraDirsVS[1], sum62 / g_DRRParams.y);
        float value35;

        if (EnableTAA)
        {
            value35 = -noiseMapSSAOY1;
        }
        else
        {
            value35 = sum55.y;
        }

        float2 sum64 = product23 + product6 * product41;
        float sum65 = 0.05240778 - (product24 + product7 * product41) * rsqrt(dot(sum64, sum64));
        float ratio17 = sum65 / sqrt(sum65 * sum65 + 1.0);
        float product44 = (product21 - lowPrecisionDepthTextureX1 * g_farPlane.x) * rsqrt(dot(sum41, sum41));
        float ratio18 = product44 / sqrt(product44 * product44 + 1.0);
        bool condition3 = dotProduct < product8;
        float sum67 = dotProduct * ratio3 + 1.0;
        float product46 = product10.y * value35;
        float sum69 = round(product46 * factor1 * g_screen.y) * g_screen.w + product1.y;
        float value38 = round(product46 * g_screen.y);
        float product47 = value38 * g_screen.w;
        float2 product48 = product6 * product47;
        float product49 = product7 * product47;
        float product50 = factor1 * product47;
        float lowPrecisionDepthTextureX11;

        if (UseLowPrecisionDepth)
        {
            lowPrecisionDepthTextureX11 = tex2Dlod(g_LowPrecisionDepthTexturePOINTSampler,
                float4(float2(sum17, sum57), 0.0, 0.0)).x;
        }
        else
        {
            lowPrecisionDepthTextureX11 = tex2Dlod(g_hierarchicalZMapSampler,
                float4(float2(sum17, sum57), 0.0, value)).x;
        }

        float2 sum80 = lerp(blended12.xy, blended12.zw, sum17 / g_DRRParams.x) * lowPrecisionDepthTextureX11 - product2;
        float sum81 = g_farPlane.x * lowPrecisionDepthTextureX11 - product3;
        float dotProduct3 = dot(float3(sum80, sum81), float3(sum80, sum81));
        bool condition4 = dotProduct3 < product8;
        float2 value39;

        if (!EnableTAA)
        {
            value39 = product6 * product27.y;
        }
        else
        {
            value39 = product48;
        }

        float value40;

        if (!EnableTAA)
        {
            value40 = product7 * product27.y;
        }
        else
        {
            value40 = product49;
        }

        float2 sum82 = product53 * value1 + value39;
        float sum83 = 0.05240778 - (product53 * value2 + value40) * rsqrt(dot(sum82, sum82));
        float ratio22 = sum83 / sqrt(sum83 * sum83 + 1.0);
        float value41;

        if (!EnableTAA)
        {
            value41 = product56.y;
        }
        else
        {
            value41 = product50;
        }

        float value42;

        if (!EnableTAA)
        {
            value42 = sum85 / sqrt(sum85 * sum85 + 1.0);
        }
        else
        {
            value42 = ratio22;
        }

        if (!EnableTAA)
        {
            ratio21 = sum79 / g_DRRParams.x;
        }

        float4 blended28 = lerp(g_cameraDirsVS[0], g_cameraDirsVS[1], sum19 / g_DRRParams.y);
        float4 value51;

        if (!EnableTAA)
        {
            value51 = lerp(g_cameraDirsVS[0], g_cameraDirsVS[1], ratio13.y);
        }
        else
        {
            value51 = blended13;
        }

        float2 blended29 = lerp(value51.xy, value51.zw, value50);
        float sum105 = value38 * g_screen.w + sum69;
        float value52;

        if (!EnableTAA)
        {
            value52 = sum47.y;
        }
        else
        {
            value52 = sum105;
        }

        float ratio34 = sum46 / g_DRRParams.x;
        float value53;

        if (!EnableTAA)
        {
            value53 = ratio13.x;
        }
        else
        {
            value53 = ratio34;
            ratio34 = ratio33;
        }

        float4 blended30 = lerp(g_cameraDirsVS[0], g_cameraDirsVS[1], sum105 / g_DRRParams.y);
        float2 blended31 = lerp(blended30.xy, blended30.zw, ratio34);
        float2 value54;

        if (!EnableTAA)
        {
            value54 = blended29;
        }
        else
        {
            value54 = blended31;
        }

        float product66 = (product21 - lowPrecisionDepthTextureX11 * g_farPlane.x) * rsqrt(dot(sum80, sum80));
        float ratio37 = product66 / sqrt(product66 * product66 + 1.0);
        float lowPrecisionDepthTextureX24;

        if (UseLowPrecisionDepth)
        {
            lowPrecisionDepthTextureX24 = tex2Dlod(g_LowPrecisionDepthTexturePOINTSampler,
                float4(float2(sum104, value52), 0.0, 0.0)).x;
        }
        else
        {
            lowPrecisionDepthTextureX24 = tex2Dlod(g_hierarchicalZMapSampler,
                float4(float2(sum104, value52), 0.0, value)).x;
        }

        float lowPrecisionDepthTextureX26;

        if (UseLowPrecisionDepth)
        {
            lowPrecisionDepthTextureX26 = tex2Dlod(g_LowPrecisionDepthTexturePOINTSampler,
                float4(float2(sum29, sum62), 0.0, 0.0)).x;
        }
        else
        {
            lowPrecisionDepthTextureX26 = tex2Dlod(g_hierarchicalZMapSampler,
                float4(float2(sum29, sum62), 0.0, value)).x;
        }

        if (EnableTAA)
        {
            lowPrecisionDepthTextureX18 = lowPrecisionDepthTextureX26;
        }

        float sum136 = g_farPlane.x * lowPrecisionDepthTextureX18 - product3;
        float2 sum137 = lerp(blended16.xy, blended16.zw, sum29 / g_DRRParams.x) * lowPrecisionDepthTextureX26
            - product2;
        float value59 = rsqrt(dot(sum137, sum137));
        float sum138 = value7 * g_screen.z + sum18;
        float ratio47 = sum138 / g_DRRParams.x;

        if (EnableTAA)
        {
            ratio32 = ratio47;
        }

        float2 blended42 = lerp(blended28.xy, blended28.zw, ratio32);

        if (!EnableTAA)
        {
            blended29 = blended42;
            blended42 = lerp(blended13.xy, blended13.zw, ratio47);
        }

        float2 sum149 = value54 * lowPrecisionDepthTextureX24 - product2;
        float sum151 = g_farPlane.x * lowPrecisionDepthTextureX24 - product3;
        float dotProduct21 = dot(float3(sum149, sum151), float3(sum149, sum151));
        float product79 = (product21 - lowPrecisionDepthTextureX24 * g_farPlane.x) * rsqrt(dot(sum149, sum149));
        float ratio52 = product79 / sqrt(product79 * product79 + 1.0);
        float value67;

        if (!EnableTAA)
        {
            value67 = product73 / sqrt(product73 * product73 + 1.0);
        }
        else
        {
            value67 = ratio52;
        }

        bool condition22 = dotProduct21 < product8;
        float product82 = lowPrecisionDepthTextureX26 * g_farPlane.x;
        float value73;

        if (!EnableTAA)
        {
            value73 = product82 - product3;
        }
        else
        {
            value73 = sum136;
        }

        float dotProduct24 = dot(float3(sum137, value73), float3(sum137, value73));
        bool condition25 = dotProduct24 < product8;
        bool condition26, condition27;

        if (EnableTAA)
        {
            condition26 = condition25;
        }
        else
        {
            condition26 = condition4;
            condition27 = condition25;
        }

        if (EnableTAA)
        {
            condition27 = condition4;
        }

        float sum163 = dotProduct24 * ratio3 + 1.0;
        float hierarchicalZMapX;

        if (!UseLowPrecisionDepth)
        {
            hierarchicalZMapX = tex2Dlod(g_hierarchicalZMapSampler, float4(float2(sum138, value32), 0.0, value)).x;
        }
        else
        {
            hierarchicalZMapX = tex2Dlod(g_LowPrecisionDepthTexturePOINTSampler,
                float4(float2(sum138, value32), 0.0, 0.0)).x;
        }

        float sum165 = g_farPlane.x * hierarchicalZMapX - product3;
        float2 sum166 = blended42 * hierarchicalZMapX - product2;
        float dotProduct26 = dot(float3(sum166, sum165), float3(sum166, sum165));
        bool condition29 = dotProduct26 < product8;
        float sum167 = dotProduct26 * ratio3 + 1.0;
        float sum168 = g_farPlane.x * lowPrecisionDepthTextureX2 - product3;
        float product89 = (product21 - hierarchicalZMapX * g_farPlane.x) * rsqrt(dot(sum166, sum166));
        float ratio56 = product89 / sqrt(product89 * product89 + 1.0);
        float2 sum171 = lerp(blended9.xy, blended9.zw, value53) * lowPrecisionDepthTextureX2 - product2;
        float dotProduct29 = dot(float3(sum171, sum168), float3(sum171, sum168));
        float product91 = (product21 - lowPrecisionDepthTextureX2 * g_farPlane.x) * rsqrt(dot(sum171, sum171));
        float ratio57 = product91 / sqrt(product91 * product91 + 1.0);
        bool condition34 = dotProduct29 < product8;
        float sum174 = round((value41 - noiseMapSSAOY1 * g_screen.w) * g_screen.y) * g_screen.w + product1.y;
        float lowPrecisionDepthTextureX32;

        if (UseLowPrecisionDepth)
        {
            lowPrecisionDepthTextureX32 = tex2Dlod(g_LowPrecisionDepthTexturePOINTSampler,
                float4(float2(sum79, sum174), 0.0, 0.0)).x;
        }
        else
        {
            lowPrecisionDepthTextureX32 = tex2Dlod(g_hierarchicalZMapSampler,
                float4(float2(sum79, sum174), 0.0, value)).x;
        }

        float sum175 = g_farPlane.x * lowPrecisionDepthTextureX32 - product3;
        float4 blended43 = lerp(g_cameraDirsVS[0], g_cameraDirsVS[1], sum174 / g_DRRParams.y);
        float2 sum176 = lerp(blended43.xy, blended43.zw, ratio21) * lowPrecisionDepthTextureX32 - product2;
        float dotProduct31 = dot(float3(sum176, sum175), float3(sum176, sum175));
        float product101 = rsqrt(dot(sum176, sum176)) * (product21 - lowPrecisionDepthTextureX32 * g_farPlane.x);
        float ratio58 = product101 / sqrt(product101 * product101 + 1.0);
        bool condition37 = dotProduct31 < product8;
        float value119 = condition37 ? max(ratio58, value42) : value42;
        float value122 = max(value67 - value119, 0.0);
        float value138 = condition37 ? (dotProduct31 * ratio3 + 1.0) * max(ratio58 - value42, 0.0) : 0.0;
        bool condition2, condition5, condition7, condition9, condition10, condition17, condition18, condition20,
            condition23, condition24;
        float value26, dotProduct1, dotProduct2, product37, product36, ratio24, sum91, product59, sum94, dotProduct7,
            ratio29, ratio48, value60, ratio25, value61, sum101, dotProduct18, ratio50, ratio51, dotProduct19,
            dotProduct23, product90, value120, value121, lowPrecisionDepthTextureX31;
        float2 sum158;

        if (!LowQuality)
        {
            float sum21 = product16 * 2.0 + sum18;
            float sum22 = product17 * 2.0 + sum15;
            float4 blended4 = lerp(g_cameraDirsVS[0], g_cameraDirsVS[1], sum22 / g_DRRParams.y);
            float ratio5 = sum21 / g_DRRParams.x;
            float value10;

            if (!EnableTAA)
            {
                value10 = ratio4;
            }
            else
            {
                value10 = ratio5;
                ratio5 = ratio4;
            }

            float2 blended5 = lerp(blended4.xy, blended4.zw, value10);
            float sum24 = product16 * 3.0 + sum18;
            float sum25 = product17 * 3.0 + sum15;
            float4 blended6 = lerp(g_cameraDirsVS[0], g_cameraDirsVS[1], sum25 / g_DRRParams.y);
            float value11;

            if (!EnableTAA)
            {
                value11 = sum26;
            }
            else
            {
                value11 = sum24;
            }

            if (!EnableTAA)
            {
                sum26 = sum24;
            }

            float lowPrecisionDepthTextureX;

            if (UseLowPrecisionDepth)
            {
                lowPrecisionDepthTextureX = tex2Dlod(g_LowPrecisionDepthTexturePOINTSampler,
                    float4(float2(value11, sum25), 0.0, 0.0)).x;
            }
            else
            {
                lowPrecisionDepthTextureX = tex2Dlod(g_hierarchicalZMapSampler,
                    float4(float2(value11, sum25), 0.0, value)).x;
            }

            float ratio7 = sum24 / g_DRRParams.x;
            float value12;

            if (!EnableTAA)
            {
                value12 = ratio7;
            }
            else
            {
                value12 = ratio6;
            }

            float sum44 = product33 * 3.0 + sum38;
            float ratio12 = sum44 / g_DRRParams.x;
            float sum49 = product33 * 2.0 + sum38;
            float ratio15 = sum49 / g_DRRParams.x;
            float value23;

            if (!EnableTAA)
            {
                value23 = ratio14.x;
            }
            else
            {
                value23 = ratio15;
            }

            float2 blended11 = lerp(blended10.xy, blended10.zw, value23);
            float value24;

            if (!EnableTAA)
            {
                value24 = sum51.x;
            }
            else
            {
                value24 = sum44;
            }

            float value25;

            if (!EnableTAA)
            {
                value25 = ratio16.x;
            }
            else
            {
                value25 = ratio12;
            }

            float lowPrecisionDepthTextureX4;

            if (UseLowPrecisionDepth)
            {
                lowPrecisionDepthTextureX4 = tex2Dlod(g_LowPrecisionDepthTexturePOINTSampler,
                    float4(float2(value24, sum34), 0.0, 0.0)).x;
            }
            else
            {
                lowPrecisionDepthTextureX4 = tex2Dlod(g_hierarchicalZMapSampler,
                    float4(float2(value24, sum34), 0.0, value)).x;
            }

            if (EnableTAA)
            {
                lowPrecisionDepthTextureX3 = lowPrecisionDepthTextureX4;
            }

            float2 sum52 = lerp(blended8.xy, blended8.zw, value25) * lowPrecisionDepthTextureX4 - product2;

            value26 = rsqrt(dot(sum52, sum52));
            product36 = lowPrecisionDepthTextureX4 * g_farPlane.x;

            float sum54 = g_farPlane.x * lowPrecisionDepthTextureX3 - product3;
            float value27;

            if (!EnableTAA)
            {
                value27 = product36 - product3;
            }
            else
            {
                value27 = sum54;
            }

            dotProduct1 = dot(float3(sum52, value27), float3(sum52, value27));
            condition2 = dotProduct1 < product8;

            float sum60 = product41 * 2.0 + sum58;
            float value33;

            if (!EnableTAA)
            {
                value33 = sum22;
            }
            else
            {
                value33 = sum60;
            }

            if (!EnableTAA)
            {
                sum22 = sum60;
            }

            float lowPrecisionDepthTextureX5;

            if (UseLowPrecisionDepth)
            {
                lowPrecisionDepthTextureX5 = tex2Dlod(g_LowPrecisionDepthTexturePOINTSampler,
                    float4(float2(sum23, value33), 0.0, 0.0)).x;
            }
            else
            {
                lowPrecisionDepthTextureX5 = tex2Dlod(g_hierarchicalZMapSampler,
                    float4(float2(sum23, value33), 0.0, value)).x;
            }

            float lowPrecisionDepthTextureX6;

            if (UseLowPrecisionDepth)
            {
                lowPrecisionDepthTextureX6 = tex2Dlod(g_LowPrecisionDepthTexturePOINTSampler,
                    float4(float2(sum21, sum22), 0.0, 0.0)).x;
            }
            else
            {
                lowPrecisionDepthTextureX6 = tex2Dlod(g_hierarchicalZMapSampler,
                    float4(float2(sum21, sum22), 0.0, value)).x;
            }

            float4 blended14 = lerp(g_cameraDirsVS[0], g_cameraDirsVS[1], sum60 / g_DRRParams.y);
            float2 blended15 = lerp(blended14.xy, blended14.zw, ratio5);
            float2 value34;

            if (!EnableTAA)
            {
                value34 = blended5;
            }
            else
            {
                value34 = blended15;
                blended15 = blended5;
            }

            float2 sum61 = value34 * lowPrecisionDepthTextureX5 - product2;
            float sum63 = product41 * 3.0 + sum58;
            float lowPrecisionDepthTextureX7;

            if (UseLowPrecisionDepth)
            {
                lowPrecisionDepthTextureX7 = tex2Dlod(g_LowPrecisionDepthTexturePOINTSampler,
                    float4(float2(sum26, sum63), 0.0, 0.0)).x;
            }
            else
            {
                lowPrecisionDepthTextureX7 = tex2Dlod(g_hierarchicalZMapSampler,
                    float4(float2(sum26, sum63), 0.0, value)).x;
            }

            float4 blended17 = lerp(g_cameraDirsVS[0], g_cameraDirsVS[1], sum63 / g_DRRParams.y);
            float2 sum66 = blended15 * lowPrecisionDepthTextureX6 - product2;
            float sum73 = product47 * 3.0 + sum69;
            float4 blended18 = lerp(g_cameraDirsVS[0], g_cameraDirsVS[1], sum73 / g_DRRParams.y);
            float sum76 = product47 * 2.0 + sum69;

            if (!EnableTAA)
            {
                sum50 = sum76;
            }

            float lowPrecisionDepthTextureX10;

            if (UseLowPrecisionDepth)
            {
                lowPrecisionDepthTextureX10 = tex2Dlod(g_LowPrecisionDepthTexturePOINTSampler,
                    float4(float2(sum49, sum50), 0.0, 0.0)).x;
            }
            else
            {
                lowPrecisionDepthTextureX10 = tex2Dlod(g_hierarchicalZMapSampler,
                    float4(float2(sum49, sum50), 0.0, value)).x;
            }

            float4 blended20 = lerp(g_cameraDirsVS[0], g_cameraDirsVS[1], sum76 / g_DRRParams.y);
            float sum78 = g_farPlane.x * lowPrecisionDepthTextureX10 - product3;

            if (EnableTAA)
            {
                ratio15 = ratio23;
            }

            float2 blended22 = lerp(blended20.xy, blended20.zw, ratio15);
            float2 value43;

            if (!EnableTAA)
            {
                value43 = blended22;
            }
            else
            {
                value43 = blended11;
            }

            float2 sum90 = value43 * lowPrecisionDepthTextureX10 - product2;
            float product57 = (product21 - lowPrecisionDepthTextureX10 * g_farPlane.x) * rsqrt(dot(sum90, sum90));

            ratio24 = product57 / sqrt(product57 * product57 + 1.0);

            float dotProduct4 = dot(float3(sum90, sum78), float3(sum90, sum78));

            condition5 = dotProduct4 < product8;
            sum91 = dotProduct4 * ratio3 + 1.0;

            if (!EnableTAA)
            {
                sum76 = sum43.y;
            }

            float lowPrecisionDepthTextureX13;

            if (UseLowPrecisionDepth)
            {
                lowPrecisionDepthTextureX13 = tex2Dlod(g_LowPrecisionDepthTexturePOINTSampler,
                    float4(float2(sum89, sum76), 0.0, 0.0)).x;
            }
            else
            {
                lowPrecisionDepthTextureX13 = tex2Dlod(g_hierarchicalZMapSampler,
                    float4(float2(sum89, sum76), 0.0, value)).x;
            }

            if (!EnableTAA)
            {
                blended22 = lerp(blended23.xy, blended23.zw, ratio23);
            }

            float product58 = (product21 - lowPrecisionDepthTextureX5 * g_farPlane.x) * rsqrt(dot(sum61, sum61));

            ratio25 = product58 / sqrt(product58 * product58 + 1.0);

            float2 sum92 = lerp(blended17.xy, blended17.zw, value12) * lowPrecisionDepthTextureX7 - product2;

            product59 = (product21 - lowPrecisionDepthTextureX7 * g_farPlane.x) * rsqrt(dot(sum92, sum92));

            float sum93 = g_farPlane.x * lowPrecisionDepthTextureX7 - product3;
            float dotProduct5 = dot(float3(sum92, sum93), float3(sum92, sum93));

            condition7 = dotProduct5 < product8;
            sum94 = dotProduct5 * ratio3 + 1.0;

            if (EnableTAA)
            {
                ratio12 = ratio28;
            }

            float2 blended25 = lerp(blended18.xy, blended18.zw, ratio12);
            float value48;

            if (!EnableTAA)
            {
                value48 = sum51.y;
            }
            else
            {
                value48 = sum73;
            }

            float2 value49;

            if (!EnableTAA)
            {
                value49 = lerp(blended26.xy, blended26.zw, ratio28);
            }
            else
            {
                value49 = blended25;
            }

            float sum100 = g_farPlane.x * lowPrecisionDepthTextureX5 - product3;
            float dotProduct8 = dot(float3(sum61, sum100), float3(sum61, sum100));

            condition10 = dotProduct8 < product8;
            sum101 = dotProduct8 * ratio3 + 1.0;

            float sum119 = g_farPlane.x * lowPrecisionDepthTextureX - product3;
            float product75 = (product21 - lowPrecisionDepthTextureX6 * g_farPlane.x) * rsqrt(dot(sum66, sum66));

            ratio48 = product75 / sqrt(product75 * product75 + 1.0);

            if (!EnableTAA)
            {
                value60 = ratio48;
            }
            else
            {
                value60 = ratio25;
                ratio25 = ratio48;
            }

            float sum144 = g_farPlane.x * lowPrecisionDepthTextureX6 - product3;
            float dotProduct17 = dot(float3(sum66, sum144), float3(sum66, sum144));

            condition17 = dotProduct17 < product8;

            if (!EnableTAA)
            {
                condition18 = condition17;
            }
            else
            {
                condition18 = condition10;
            }

            float sum145 = dotProduct17 * ratio3 + 1.0;

            if (!EnableTAA)
            {
                value61 = sum145;
            }
            else
            {
                value61 = sum101;
                sum101 = sum145;
            }

            if (UseLowPrecisionDepth)
            {
                lowPrecisionDepthTextureX31 = tex2Dlod(g_LowPrecisionDepthTexturePOINTSampler,
                    float4(float2(sum98, value48), 0.0, 0.0)).x;
            }
            else
            {
                lowPrecisionDepthTextureX31 = tex2Dlod(g_hierarchicalZMapSampler,
                    float4(float2(sum98, value48), 0.0, value)).x;
            }

            float2 value62;

            if (!EnableTAA)
            {
                value62 = lerp(blended6.xy, blended6.zw, ratio6);
            }
            else
            {
                value62 = lerp(blended6.xy, blended6.zw, ratio7);
            }

            float2 sum146 = value62 * lowPrecisionDepthTextureX - product2;

            dotProduct18 = dot(float3(sum146, sum119), float3(sum146, sum119));

            float product77 = (product21 - lowPrecisionDepthTextureX * g_farPlane.x) * rsqrt(dot(sum146, sum146));

            ratio50 = product77 / sqrt(product77 * product77 + 1.0);
            condition20 = dotProduct18 < product8;

            float2 sum147 = blended22 * lowPrecisionDepthTextureX13 - product2;
            float product78 = (product21 - lowPrecisionDepthTextureX13 * g_farPlane.x) * rsqrt(dot(sum147, sum147));

            ratio51 = product78 / sqrt(product78 * product78 + 1.0);

            float sum148 = g_farPlane.x * lowPrecisionDepthTextureX13 - product3;

            dotProduct19 = dot(float3(sum147, sum148), float3(sum147, sum148));
            condition23 = dotProduct19 < product8;
            sum158 = value49 * lowPrecisionDepthTextureX31 - product2;

            float sum160 = g_farPlane.x * lowPrecisionDepthTextureX31 - product3;

            dotProduct23 = dot(float3(sum158, sum160), float3(sum158, sum160));
            condition24 = dotProduct23 < product8;
            value120 = max(value67, value119);

            if (!EnableTAA)
            {
                float2 sum53 = blended11 * lowPrecisionDepthTextureX3 - product2;

                dotProduct2 = dot(float3(sum53, sum54), float3(sum53, sum54));
                product37 = (product21 - lowPrecisionDepthTextureX3 * g_farPlane.x) * rsqrt(dot(sum53, sum53));

                float lowPrecisionDepthTextureX9;

                if (UseLowPrecisionDepth)
                {
                    lowPrecisionDepthTextureX9 = tex2Dlod(g_LowPrecisionDepthTexturePOINTSampler,
                        float4(float2(sum44, sum73), 0.0, 0.0)).x;
                }
                else
                {
                    lowPrecisionDepthTextureX9 = tex2Dlod(g_hierarchicalZMapSampler,
                        float4(float2(sum44, sum73), 0.0, value)).x;
                }

                float sum77 = g_farPlane.x * lowPrecisionDepthTextureX9 - product3;
                float2 sum99 = blended25 * lowPrecisionDepthTextureX9 - product2;

                dotProduct7 = dot(float3(sum99, sum77), float3(sum99, sum77));

                float product61 = (product21 - lowPrecisionDepthTextureX9 * g_farPlane.x) * rsqrt(dot(sum99, sum99));

                ratio29 = product61 / sqrt(product61 * product61 + 1.0);
                condition9 = dotProduct7 < product8;
                product90 = (product21 - lowPrecisionDepthTextureX4 * g_farPlane.x) * value26;
                value121 = condition12 ? value120 : value119;
            }
        }

        bool condition11, condition15, condition28;
        float ratio19, dotProduct10, ratio35, dotProduct25, product92, value139, value106;
        float2 sum74;
        float4 hierarchicalZMapSample5;

        if (!EnableTAA)
        {
            float2 sum70 = product34 + product48;
            float sum71 = 0.05240778 - (product35 + product49) * rsqrt(dot(sum70, sum70));

            ratio19 = sum71 / sqrt(sum71 * sum71 + 1.0);

            float sum72 = round((product50 + sum55.y * g_screen.w) * g_screen.y) * g_screen.w + product1.y;
            float lowPrecisionDepthTextureX8;

            if (UseLowPrecisionDepth)
            {
                lowPrecisionDepthTextureX8 = tex2Dlod(g_LowPrecisionDepthTexturePOINTSampler,
                    float4(float2(sum37, sum72), 0.0, 0.0)).x;
            }
            else
            {
                lowPrecisionDepthTextureX8 = tex2Dlod(g_hierarchicalZMapSampler,
                    float4(float2(sum37, sum72), 0.0, value)).x;
            }

            float4 blended19 = lerp(g_cameraDirsVS[0], g_cameraDirsVS[1], sum72 / g_DRRParams.y);

            sum74 = lerp(blended19.xy, blended19.zw, ratio10) * lowPrecisionDepthTextureX8 - product2;

            float lowPrecisionDepthTextureX16;

            if (UseLowPrecisionDepth)
            {
                lowPrecisionDepthTextureX16 = tex2Dlod(g_LowPrecisionDepthTexturePOINTSampler,
                    float4(float2(sum46, sum105), 0.0, 0.0)).x;
            }
            else
            {
                lowPrecisionDepthTextureX16 = tex2Dlod(g_hierarchicalZMapSampler,
                    float4(float2(sum46, sum105), 0.0, value)).x;
            }

            float sum106 = g_farPlane.x * lowPrecisionDepthTextureX16 - product3;
            float2 sum107 = blended31 * lowPrecisionDepthTextureX16 - product2;

            dotProduct10 = dot(float3(sum107, sum106), float3(sum107, sum106));
            condition11 = dotProduct10 < product8;

            float product63 = (product21 - lowPrecisionDepthTextureX16 * g_farPlane.x) * rsqrt(dot(sum107, sum107));

            ratio35 = product63 / sqrt(product63 * product63 + 1.0);

            float dotProduct14 = dot(float3(sum115, sum136), float3(sum115, sum136));

            condition15 = dotProduct14 < product8;

            float sum164 = g_farPlane.x * lowPrecisionDepthTextureX8 - product3;

            dotProduct25 = dot(float3(sum74, sum164), float3(sum74, sum164));
            condition28 = dotProduct25 < product8;
            product92 = (product21 - lowPrecisionDepthTextureX26 * g_farPlane.x) * value59;
            value106 = condition15 ? (dotProduct14 * ratio3 + 1.0) * max(ratio41 - value64, 0.0) + value65 : value65;
            value139 = condition12 ? (dotProduct11 * ratio3 + 1.0) * value122 + value138 : value138;

            if (!UseLowPrecisionDepth)
            {
                hierarchicalZMapSample5 = tex2Dlod(g_hierarchicalZMapSampler, float4(sum130, 0.0, value));
            }

            product36 = lowPrecisionDepthTextureX8 * g_farPlane.x;
        }

        float sum75, ratio20, value46, sum157, value79;
        float4 lowPrecisionDepthTextureSample1;

        if (!EnableTAA || !LowQuality)
        {
            sum75 = product21 - product36;

            if (!EnableTAA)
            {
                value46 = sum67;
            }
            else
            {
                value46 = sum94;
            }

            float value63;

            if (LowQuality)
            {
                value63 = product54;
            }
            else
            {
                value63 = lowPrecisionDepthTextureX31 * g_farPlane.x;
            }

            sum157 = product21 - value63;

            if (!EnableTAA)
            {
                float product51 = sum75 * rsqrt(dot(sum74, sum74));

                ratio20 = product51 / sqrt(product51 * product51 + 1.0);
                value79 = condition28 ? max(ratio20, ratio19) : ratio19;

                if (UseLowPrecisionDepth)
                {
                    lowPrecisionDepthTextureSample1 = tex2Dlod(g_LowPrecisionDepthTexturePOINTSampler,
                        float4(sum130, 0.0, 0.0));
                }
            }
        }

        float lowPrecisionDepthTextureX22;
        float4 lowPrecisionDepthTextureSample;

        if (UseLowPrecisionDepth)
        {
            lowPrecisionDepthTextureSample = tex2Dlod(g_LowPrecisionDepthTexturePOINTSampler,
                float4(float2(sum20, value31), 0.0, 0.0));
            lowPrecisionDepthTextureX22 = lowPrecisionDepthTextureSample.x;
        }
        else if (!EnableTAA)
        {
            lowPrecisionDepthTextureX22 = hierarchicalZMapSample5.x;
        }

        float value44, product72, value66, sum153, sum152, value70, value80, sum154, value140;

        if (!EnableTAA)
        {
            product72 = lowPrecisionDepthTextureX22 * g_farPlane.x;

            float lowPrecisionDepthTextureX23;

            if (UseLowPrecisionDepth)
            {
                lowPrecisionDepthTextureX23 = lowPrecisionDepthTextureSample1.x;
            }
            else
            {
                lowPrecisionDepthTextureX23 = hierarchicalZMapSample5.x;
            }

            float product81 = value58 * lowPrecisionDepthTextureX23;

            if (LowQuality)
            {
                product54 = product81;
            }

            sum152 = product54 - product3;

            if (LowQuality)
            {
                product81 = blended38.x * lowPrecisionDepthTextureX23;
            }

            sum153 = product81 - product2.x;
            sum154 = blended38.y * lowPrecisionDepthTextureX23 - product2.y;
            value70 = rsqrt(dot(float2(sum153, sum154), float2(sum153, sum154)));

            if (!LowQuality)
            {
                value66 = condition15 ? max(ratio41, value64) : value64;
                value80 = condition11 ? max(ratio35, value79) : value79;
                value140 = condition8 ? (dotProduct6 * ratio3 + 1.0) * max(ratio27 - value121, 0.0) + value139
                    : value139;
                value44 = product37 / sqrt(product37 * product37 + 1.0);
            }
        }
        else if (!LowQuality)
        {
            value44 = ratio24;
        }

        bool condition6;
        float product52, value45, product84, value123;

        if (!LowQuality)
        {
            if (!EnableTAA)
            {
                condition6 = dotProduct2 < product8;
            }
            else
            {
                condition6 = condition5;
            }

            if (!EnableTAA)
            {
                value45 = dotProduct2 * ratio3 + 1.0;
            }
            else
            {
                value45 = sum91;
            }

            product84 = sum157 * rsqrt(dot(sum158, sum158));

            if (EnableTAA)
            {
                product52 = sum75 * value26;
                value123 = condition22 ? value120 : value119;
            }
        }

        if (EnableTAA)
        {
            float2 sum35 = product34 + product29;
            float sum36 = 0.05240778 - (product35 + product30) * rsqrt(dot(sum35, sum35));

            ratio9 = sum36 / sqrt(sum36 * sum36 + 1.0);
            sum94 = sum67;
        }
        else if (!LowQuality)
        {
            product82 = lowPrecisionDepthTextureX12 * g_farPlane.x;
        }

        float sum156, product83, value78;

        if (EnableTAA || !LowQuality)
        {
            sum156 = product21 - product82;

            if (!EnableTAA)
            {
                value78 = dotProduct12 * ratio3 + 1.0;
            }
            else
            {
                value78 = sum163;
                product83 = sum156 * value59;
            }
        }

        float value47 = condition3 ? max(ratio18, ratio9) : ratio9;
        float value71;

        if (EnableTAA)
        {
            value71 = product83 / sqrt(product83 * product83 + 1.0);
        }
        else
        {
            value71 = ratio37;
        }

        float value72 = max(value71 - ratio8, 0.0);
        float value76 = condition26 ? max(value71, ratio8) : ratio8;
        float value77;

        if (EnableTAA || !LowQuality)
        {
            value77 = value76;
        }
        else
        {
            value77 = value68;
        }

        if (!EnableTAA)
        {
            ratio37 = product92 / sqrt(product92 * product92 + 1.0);
        }

        float value89 = condition27 ? max(ratio37, ratio17) : ratio17;
        float value96 = max(ratio37 - ratio17, 0.0);
        float value97;

        if (!EnableTAA)
        {
            value97 = value72;
        }
        else
        {
            value97 = value96;
        }

        float value98 = condition4 ? (dotProduct3 * ratio3 + 1.0) * value97 : 0.0;
        float value115 = max(ratio18 - ratio9, 0.0);
        float product106 = (dotProduct29 * ratio3 + 1.0) * max(ratio57 - value47, 0.0);
        float4 hierarchicalZMapSample6;

        if (!UseLowPrecisionDepth)
        {
            hierarchicalZMapSample6 = tex2Dlod(g_hierarchicalZMapSampler, float4(float2(sum20, value31), 0.0, value));
        }
        else if (!EnableTAA && !LowQuality)
        {
            lowPrecisionDepthTextureX22 = lowPrecisionDepthTextureSample1.x;
        }

        if (LowQuality && !UseLowPrecisionDepth)
        {
            lowPrecisionDepthTextureX22 = hierarchicalZMapSample6.x;
        }

        float lowPrecisionDepthTextureX28, sum155, value99, product96;

        if (!EnableTAA || LowQuality || UseLowPrecisionDepth)
        {
            sum155 = product21 - lowPrecisionDepthTextureX22 * g_farPlane.x;

            if (!EnableTAA)
            {
                if (LowQuality)
                {
                    value68 = value76;
                }

                value99 = condition25 ? sum163 * value96 : 0.0;

                if (!LowQuality)
                {
                    value139 = condition13 ? (dotProduct9 * ratio3 + 1.0)
                        * max(ratio31 - (condition8 ? max(ratio27, value121) : value121), 0.0) + value140 : value140;
                    product96 = sum156 * value107;
                }

                if (UseLowPrecisionDepth)
                {
                    lowPrecisionDepthTextureX28 = lowPrecisionDepthTextureSample1.x;
                }
            }
        }

        if (!UseLowPrecisionDepth && (!EnableTAA || !LowQuality))
        {
            lowPrecisionDepthTextureX28 = hierarchicalZMapSample6.x;
        }

        bool condition30, condition31;
        float value81, sum169, sum170, value108;

        if (!LowQuality && !UseLowPrecisionDepth || !EnableTAA)
        {
            float product87 = lowPrecisionDepthTextureX28 * g_farPlane.x;

            if (LowQuality && UseLowPrecisionDepth || !LowQuality && !UseLowPrecisionDepth)
            {
                value81 = product87;
            }
            else
            {
                value81 = product72;
            }

            if (!EnableTAA)
            {
                if (LowQuality && UseLowPrecisionDepth || !LowQuality && !UseLowPrecisionDepth)
                {
                    product87 = product72;
                }

                sum169 = product87 - product3;

                float value83;

                if (!LowQuality)
                {
                    value83 = sum169;
                }
                else
                {
                    value83 = sum152;
                }

                float dotProduct27 = dot(float3(sum153, sum154, value83), float3(sum153, sum154, value83));

                condition30 = dotProduct27 < product8;

                if (!LowQuality)
                {
                    condition31 = dotProduct22 < product8;
                }
                else
                {
                    condition31 = condition30;
                }

                sum170 = dotProduct27 * ratio3 + 1.0;

                float product97;

                if (LowQuality)
                {
                    product97 = sum157 * value107;
                }
                else
                {
                    value108 = product96 / sqrt(product96 * product96 + 1.0);
                }

                if (LowQuality)
                {
                    value108 = product97 / sqrt(product97 * product97 + 1.0);
                }
            }
        }

        float lowPrecisionDepthTextureX27;

        if (UseLowPrecisionDepth)
        {
            lowPrecisionDepthTextureX27 = lowPrecisionDepthTextureSample.x;
        }
        else
        {
            lowPrecisionDepthTextureX27 = hierarchicalZMapSample6.x;
        }

        if (EnableTAA || !LowQuality)
        {
            lowPrecisionDepthTextureX12 = lowPrecisionDepthTextureX27;
        }

        float2 sum161 = blended29 * lowPrecisionDepthTextureX27 - product2;
        float sum162 = g_farPlane.x * lowPrecisionDepthTextureX12 - product3;
        float value74 = rsqrt(dot(sum161, sum161));
        float value75;

        if (EnableTAA || !LowQuality)
        {
            value75 = value74;
        }
        else
        {
            value75 = value70;
        }

        float value82;

        if (!LowQuality && !UseLowPrecisionDepth || !EnableTAA)
        {
            value82 = product21 - value81;
        }
        else
        {
            value82 = sum155;
        }

        float value84;

        if (EnableTAA || !LowQuality)
        {
            sum169 = sum162;

            if (!EnableTAA)
            {
                value84 = dotProduct22 * ratio3 + 1.0;
            }
            else
            {
                value84 = sum167;
            }
        }
        else
        {
            value84 = sum170;
        }

        float product88 = value82 * value75;
        float ratio55 = product88 / sqrt(product88 * product88 + 1.0);
        float dotProduct28 = dot(float3(sum161, sum169), float3(sum161, sum169));
        bool condition32 = dotProduct28 < product8;
        float value86;

        if (!EnableTAA)
        {
            value86 = ratio55;
        }
        else
        {
            value86 = ratio56;
        }

        if (!EnableTAA)
        {
            ratio55 = ratio56;
        }

        float value95 = max(ratio55 - value89, 0.0);
        float sum172 = dotProduct28 * ratio3 + 1.0;
        float value132 = max(value86 - value77, 0.0);
        bool condition33;
        float value85, value109, value110, value100, product108, value145, value113;

        if (!EnableTAA)
        {
            if (LowQuality)
            {
                sum152 = sum162;
                value70 = value74;
            }

            float product86 = sum155 * value70;
            float ratio54 = product86 / sqrt(product86 * product86 + 1.0);

            value100 = condition29 ? sum167 * value95 + value99 : value99;

            float dotProduct30 = dot(float3(sum110, sum152), float3(sum110, sum152));

            if (LowQuality)
            {
                sum170 = sum172;
            }

            bool condition36 = dotProduct30 < product8;

            value109 = condition36 ? max(value108, ratio22) : ratio22;
            value113 = condition36 ? (dotProduct30 * ratio3 + 1.0) * max(value108 - ratio22, 0.0) : 0.0;
            product108 = sum170 * max(ratio54 - value68, 0.0);

            if (!LowQuality)
            {
                value85 = condition30 ? max(ratio54, value68) : value68;
                value110 = condition22 ? max(ratio52, value109) : value109;
                value145 = condition30 ? product108 + value69 : value69;
                condition33 = condition29;
            }
        }
        else if (!LowQuality)
        {
            condition33 = condition32;
        }

        float value87, value88, value93, product94, value94, value91, value126, product93, product103, product107;

        if (!LowQuality)
        {
            if (!EnableTAA)
            {
                condition29 = condition32;
                value87 = product90 / sqrt(product90 * product90 + 1.0);
            }
            else
            {
                value87 = product52 / sqrt(product52 * product52 + 1.0);
            }

            value88 = condition34 ? max(ratio57, value47) : value47;

            float value90 = condition33 ? max(ratio55, value89) : value89;

            product93 = value61 * max(value60 - value90, 0.0);
            value91 = max(product59 / sqrt(product59 * product59 + 1.0)
                - (condition18 ? max(value60, value90) : value90), 0.0);

            float value92;

            if (!EnableTAA || UseLowPrecisionDepth)
            {
                value92 = max(value86, value76);
            }
            else
            {
                value92 = max(value76, ratio56);
            }

            value93 = condition29 ? value92 : value76;
            product94 = sum101 * max(ratio25 - value93, 0.0);

            float value124;

            if (!EnableTAA)
            {
                value124 = ratio40 - value66;
            }
            else
            {
                value124 = ratio51 - value123;
            }

            float value125;

            if (!EnableTAA)
            {
                value125 = condition23 ? max(ratio51, value110) : value110;
            }
            else
            {
                value125 = condition23 ? max(ratio51, value123) : value123;
            }

            value126 = max(value124, 0.0);

            float value127;

            if (!EnableTAA)
            {
                value127 = max(ratio51 - value110, 0.0);
            }
            else
            {
                value127 = value126;
            }

            product103 = (dotProduct19 * ratio3 + 1.0) * value127;
            product107 = (dotProduct23 * ratio3 + 1.0)
                * max(product84 / sqrt(product84 * product84 + 1.0) - value125, 0.0);

            if (EnableTAA)
            {
                if (UseLowPrecisionDepth)
                {
                    value94 = max(ratio48, value93);
                }
                else
                {
                    value94 = max(value93, ratio48);
                }
            }
        }

        float value102;

        if (!EnableTAA)
        {
            value102 = ratio20 - ratio19;
        }
        else if (!LowQuality)
        {
            value102 = ratio50 - (condition17 ? value94 : value93);
        }

        float value101, value103, product95, product99;

        if (!EnableTAA || !LowQuality)
        {
            value103 = max(value102, 0.0);

            float value116;

            if (!EnableTAA)
            {
                value116 = value115;
            }
            else
            {
                value116 = value91;
            }

            product99 = value46 * value116;

            if (!LowQuality)
            {
                float value104;

                if (!EnableTAA)
                {
                    value101 = condition17 ? product93 + value100 : value100;
                    value104 = max(ratio50 - (condition10 ? max(ratio25, value93) : value93), 0.0);
                }
                else
                {
                    value104 = value103;
                }

                product95 = (dotProduct18 * ratio3 + 1.0) * value104;
            }
        }

        if (EnableTAA)
        {
            value91 = value115;
        }

        float product100, value117, product102, value129, value133;

        if (EnableTAA || !LowQuality)
        {
            product100 = sum94 * value91;

            if (EnableTAA)
            {
                value126 = value72;
            }

            product102 = value78 * value126;

            if (!EnableTAA)
            {
                value95 = value132;
            }

            value133 = condition32 ? sum172 * value95 + value98 : value98;

            if (EnableTAA)
            {
                value117 = condition3 ? product100 : 0.0;
                value129 = condition25 ? product102 : 0.0;
            }
        }

        float value111, value142, value134, value128;

        if (!EnableTAA)
        {
            float value105 = condition28 ? (dotProduct25 * ratio3 + 1.0) * value103 : 0.0;

            value111 = condition11 ? (dotProduct10 * ratio3 + 1.0) * max(ratio35 - value79, 0.0) + value105 : value105;

            if (!LowQuality)
            {
                value100 = condition7 ? product100 + value101 : value101;
            }

            float value118 = condition3 ? product99 : 0.0;

            value142 = condition34 ? product106 + value118 : value118;

            if (!LowQuality)
            {
                value69 = condition19 ? (dotProduct16 * ratio3 + 1.0) * max(ratio49 - value85, 0.0) + value145
                    : value145;

                float value112 = condition5 ? sum91 * max(ratio24 - value80, 0.0) + value111 : value111;

                value128 = condition14 ? product102 + value106 : value106;
                value134 = condition10 ? product94 + value133 : value133;
                value111 = condition9 ? (dotProduct7 * ratio3 + 1.0)
                    * max(ratio29 - (condition5 ? max(ratio24, value80) : value80), 0.0) + value112 : value112;
            }

            value122 = max(ratio52 - value109, 0.0);
        }

        float product104 = (dotProduct21 * ratio3 + 1.0) * value122;

        if (!EnableTAA && !LowQuality)
        {
            value132 = max(product85 / sqrt(product85 * product85 + 1.0)
                - (condition19 ? max(ratio49, value85) : value85), 0.0);
        }

        float product105 = value84 * value132;
        float value130, sum177, value136, value141, value137, value131;

        if (!EnableTAA)
        {
            value130 = condition22 ? product104 + value113 : value113;

            if (!LowQuality)
            {
                value131 = condition23 ? product103 + value130 : value130;
            }
        }
        else
        {
            value142 = condition34 ? product106 + value117 : value117;

            float value135 = condition29 ? product105 + value129 : value129;

            if (LowQuality)
            {
                product93 = value135;
            }

            sum177 = product93 + value133;
            value141 = condition22 ? product104 + value138 : value138;

            if (!LowQuality)
            {
                value136 = condition10 ? sum177 : value133;
                value137 = condition17 ? product94 + value135 : value135;
            }
        }

        if (!LowQuality)
        {
            sum177 = value45 * max(value44 - value88, 0.0);
        }

        float value146, sum179;

        if (EnableTAA || !LowQuality)
        {
            float sum178 = sum177 + value142;
            float value143;

            if (EnableTAA)
            {
                if (LowQuality)
                {
                    product103 = sum178;
                }

                sum179 = product103 + value141;

                if (!LowQuality)
                {
                    value143 = condition23 ? sum179 : value141;
                }
            }

            if (!LowQuality)
            {
                float value144 = condition6 ? sum178 : value142;

                value142 = condition2 ? (dotProduct1 * ratio3 + 1.0)
                    * max(value87 - (condition6 ? max(value44, value88) : value88), 0.0) + value144 : value144;

                if (EnableTAA)
                {
                    value106 = condition24 ? product107 + value143 : value143;
                }
                else
                {
                    value106 = condition35 ? sum173
                        * max(product98 / value114 - (condition14 ? max(ratio40, value66) : value66), 0.0) + value128
                        : value128;
                }
            }
        }
        else
        {
            value146 = value130 + (condition32 ? product108 + value98 : value98);
        }

        float value147;

        if (!LowQuality)
        {
            if (!EnableTAA)
            {
                value146 = (condition24 ? product107 + value131 : value131)
                    + (condition20 ? product95 + value134 : value134);
            }
            else
            {
                value147 = (condition20 ? product95 + value137 : value137)
                    + (condition7 ? product99 + value136 : value136) + value142;
            }
        }

        if (!EnableTAA)
        {
            value147 = value146 + (condition31 ? product105 + value69 : value69) + value100 + value142 + value111
                + value139;
        }

        if (!EnableTAA || !LowQuality)
        {
            sum179 = value106 + value147;
        }

        value148 = 1.0 - sum179 * (EnableTAA ? 0.25 : 0.125) / (g_packedParams1.x * 1.8);
    }
    else
    {
        value148 = 1.0;
    }

    output.sv_target0 = float4(value148, 1.0, 0.0, 0.0);

    return output;
}

PS_OUTPUT fxo_entry3(VS_OUTPUT input, uniform bool EnableTAA, uniform bool UseLowPrecisionDepth)
{
    PS_OUTPUT output;
    float2 factor = saturate(input.texcoord1);
    float2 product = factor * g_DRRParams.xy;
    float3 gBufferChannel1Xyz;

    if (UseLowPrecisionDepth)
    {
        gBufferChannel1Xyz = tex2Dlod(g_GBufferChannel1Sampler, float4(product, 0.0, 0.0)).xyz;
    }
    else
    {
        gBufferChannel1Xyz = g_GBufferChannel1.SampleLevel(SS_FILTER_POINT_ADDRESS_CLAMP_shared, product, 0.0).xyz;
    }

    float3 transformed = mul(normalize(gBufferChannel1Xyz * 2.0 - 1.0), (float3x3)g_viewMat);
    float3 sum = tex2D(g_noiseMapSmlSampler, product * g_screen.xy * 0.25).xyz * 2.0 - 1.0;
    float dotProduct = dot(sum.xzy, float3(transformed.xz, -transformed.y));
    float2 sum1 = sum.xz - transformed.xz * dotProduct;
    float3 direction = normalize(float3(sum1.x, sum.y - -transformed.y * dotProduct, sum1.y));
    float product1 = transformed.y * -1.0;
    float2 product3 = direction.yz * transformed.zx;
    float2 product4 = transformed.xz * direction.yx;
    float3 product5 = direction * g_packedParams0.x;
    float product6 = (product1 * direction.z - product3.x) * g_packedParams0.x;
    float product7 = (product4.x - direction.x * product1) * g_packedParams0.x;
    float product8 = (product4.y - product3.y) * g_packedParams0.x;
    float product9 = product1 * g_packedParams0.x;
    float2 product2 = transformed.xz * g_packedParams0.x;
    float2 product10 = factor * g_DRRParams.xy;
    float sum2 = product10.x
        + dot(float3(-0.07802276, 0.3104986, 0.083528414), float3(product5.x, product6, product2.x));
    float sum3 = product10.y + dot(float3(-0.07802276, 0.3104986, 0.083528414), float3(product5.y, product8, product9));
    float sum4 = product10.x
        + dot(float3(-0.043997042, -0.0027690276, 0.3047297), float3(product5.x, product6, product2.x));
    float sum5 = product10.y
        + dot(float3(-0.043997042, -0.0027690276, 0.3047297), float3(product5.y, product8, product9));
    float sum6 = product10.x
        + dot(float3(-0.0030294592, -0.079334594, 0.035854142), float3(product5.x, product6, product2.x));
    float sum7 = product10.y
        + dot(float3(-0.0030294592, -0.079334594, 0.035854142), float3(product5.y, product8, product9));
    float sum8 = product10.x
        + dot(float3(0.18914777, -0.09014886, 0.4054321), float3(product5.x, product6, product2.x));
    float sum9 = product10.y + dot(float3(0.18914777, -0.09014886, 0.4054321), float3(product5.y, product8, product9));
    float sum10 = product10.x
        + dot(float3(-0.02817232, -0.051073804, 0.06608438), float3(product5.x, product6, product2.x));
    float sum11 = product10.y
        + dot(float3(-0.02817232, -0.051073804, 0.06608438), float3(product5.y, product8, product9));
    float sum12 = product10.x
        + dot(float3(-0.17136592, -0.025072826, 0.287747), float3(product5.x, product6, product2.x));
    float sum13 = product10.y
        + dot(float3(-0.17136592, -0.025072826, 0.287747), float3(product5.y, product8, product9));
    float sum14 = product10.x
        + dot(float3(-0.32538834, 0.0685161, 0.27298412), float3(product5.x, product6, product2.x));
    float sum15 = product10.y + dot(float3(-0.32538834, 0.0685161, 0.27298412), float3(product5.y, product8, product9));
    float sum16 = product10.x
        + dot(float3(-0.010968471, -0.0048898314, 0.01162785), float3(product5.x, product6, product2.x));
    float sum17 = product10.y
        + dot(float3(-0.010968471, -0.0048898314, 0.01162785), float3(product5.y, product8, product9));
    float sum18 = product10.x
        + dot(float3(-0.0023127703, 0.0033335998, 0.003919068), float3(product5.x, product6, product2.x));
    float sum19 = product10.y
        + dot(float3(-0.0023127703, 0.0033335998, 0.003919068), float3(product5.y, product8, product9));
    float sum20 = product10.x
        + dot(float3(-0.093392484, -0.054703396, 0.06466682), float3(product5.x, product6, product2.x));
    float sum21 = product10.y
        + dot(float3(-0.093392484, -0.054703396, 0.06466682), float3(product5.y, product8, product9));
    float sum22 = product10.x
        + dot(float3(0.012829908, -0.3742574, 0.05894826), float3(product5.x, product6, product2.x));
    float sum23 = product10.y
        + dot(float3(0.012829908, -0.3742574, 0.05894826), float3(product5.y, product8, product9));
    float sum24 = product10.x
        + dot(float3(0.025429472, -0.04030032, 0.06418495), float3(product5.x, product6, product2.x));
    float sum25 = product10.y
        + dot(float3(0.025429472, -0.04030032, 0.06418495), float3(product5.y, product8, product9));
    float sum26 = product10.x + dot(float3(0.3103943, 0.18535867, 0.3350757), float3(product5.x, product6, product2.x));
    float sum27 = product10.y + dot(float3(0.3103943, 0.18535867, 0.3350757), float3(product5.y, product8, product9));
    float sum28 = product10.x
        + dot(float3(-0.059165042, 0.13333796, 0.4655347), float3(product5.x, product6, product2.x));
    float sum29 = product10.y
        + dot(float3(-0.059165042, 0.13333796, 0.4655347), float3(product5.y, product8, product9));
    float sum30 = product10.x
        + dot(float3(-0.000062154264, -0.035700236, 0.03080031), float3(product5.x, product6, product2.x));
    float sum31 = product10.y
        + dot(float3(-0.000062154264, -0.035700236, 0.03080031), float3(product5.y, product8, product9));
    float sum32 = product10.x
        + dot(float3(-0.31560308, -0.2915908, 0.10804755), float3(product5.x, product6, product2.x));
    float sum33 = product10.y
        + dot(float3(-0.31560308, -0.2915908, 0.10804755), float3(product5.y, product8, product9));
    float product12 = (1.0 - g_packedParams1.x) * 0.25;
    float value, lowPrecisionDepthTextureX;

    if (!UseLowPrecisionDepth)
    {
        value = g_halfResolution ? 1.0 : 0.0;
    }
    else
    {
        lowPrecisionDepthTextureX = tex2Dlod(g_LowPrecisionDepthTexturePOINTSampler,
            float4(float2(sum2, sum3), 0.0, 0.0)).x;
    }

    float lowPrecisionDepthTextureX1;

    if (!UseLowPrecisionDepth)
    {
        lowPrecisionDepthTextureX = g_hierarchicalZMap.SampleLevel(SS_FILTER_POINT_ADDRESS_CLAMP_shared,
            float2(sum2, sum3), value).x;
    }
    else
    {
        lowPrecisionDepthTextureX1 = tex2Dlod(g_LowPrecisionDepthTexturePOINTSampler,
            float4(float2(sum4, sum5), 0.0, 0.0)).x;
    }

    float lowPrecisionDepthTextureX2;

    if (!UseLowPrecisionDepth)
    {
        lowPrecisionDepthTextureX1 = g_hierarchicalZMap.SampleLevel(SS_FILTER_POINT_ADDRESS_CLAMP_shared,
            float2(sum4, sum5), value).x;
    }
    else
    {
        lowPrecisionDepthTextureX2 = tex2Dlod(g_LowPrecisionDepthTexturePOINTSampler,
            float4(float2(sum6, sum7), 0.0, 0.0)).x;
    }

    float lowPrecisionDepthTextureX3;

    if (!UseLowPrecisionDepth)
    {
        lowPrecisionDepthTextureX2 = g_hierarchicalZMap.SampleLevel(SS_FILTER_POINT_ADDRESS_CLAMP_shared,
            float2(sum6, sum7), value).x;
    }
    else
    {
        lowPrecisionDepthTextureX3 = tex2Dlod(g_LowPrecisionDepthTexturePOINTSampler, float4(product, 0.0, 0.0)).x;
    }

    if (!UseLowPrecisionDepth)
    {
        lowPrecisionDepthTextureX3 = g_hierarchicalZMap.SampleLevel(SS_FILTER_POINT_ADDRESS_CLAMP_shared, product,
            value).x;
    }

    float product11 = 1.0 / lowPrecisionDepthTextureX3 * 28.0;
    float lowPrecisionDepthTextureX4;

    if (UseLowPrecisionDepth)
    {
        lowPrecisionDepthTextureX4 = tex2Dlod(g_LowPrecisionDepthTexturePOINTSampler,
            float4(float2(sum8, sum9), 0.0, 0.0)).x;
    }
    else
    {
        lowPrecisionDepthTextureX4 = g_hierarchicalZMap.SampleLevel(SS_FILTER_POINT_ADDRESS_CLAMP_shared,
            float2(sum8, sum9), value).x;
    }

    float lowPrecisionDepthTextureX5;

    if (UseLowPrecisionDepth)
    {
        lowPrecisionDepthTextureX5 = tex2Dlod(g_LowPrecisionDepthTexturePOINTSampler,
            float4(float2(sum10, sum11), 0.0, 0.0)).x;
    }
    else
    {
        lowPrecisionDepthTextureX5 = g_hierarchicalZMap.SampleLevel(SS_FILTER_POINT_ADDRESS_CLAMP_shared,
            float2(sum10, sum11), value).x;
    }

    float lowPrecisionDepthTextureX6;

    if (UseLowPrecisionDepth)
    {
        lowPrecisionDepthTextureX6 = tex2Dlod(g_LowPrecisionDepthTexturePOINTSampler,
            float4(float2(sum12, sum13), 0.0, 0.0)).x;
    }
    else
    {
        lowPrecisionDepthTextureX6 = g_hierarchicalZMap.SampleLevel(SS_FILTER_POINT_ADDRESS_CLAMP_shared,
            float2(sum12, sum13), value).x;
    }

    float lowPrecisionDepthTextureX7;

    if (UseLowPrecisionDepth)
    {
        lowPrecisionDepthTextureX7 = tex2Dlod(g_LowPrecisionDepthTexturePOINTSampler,
            float4(float2(sum14, sum15), 0.0, 0.0)).x;
    }
    else
    {
        lowPrecisionDepthTextureX7 = g_hierarchicalZMap.SampleLevel(SS_FILTER_POINT_ADDRESS_CLAMP_shared,
            float2(sum14, sum15), value).x;
    }

    float lowPrecisionDepthTextureX8;

    if (UseLowPrecisionDepth)
    {
        lowPrecisionDepthTextureX8 = tex2Dlod(g_LowPrecisionDepthTexturePOINTSampler,
            float4(float2(sum16, sum17), 0.0, 0.0)).x;
    }
    else
    {
        lowPrecisionDepthTextureX8 = g_hierarchicalZMap.SampleLevel(SS_FILTER_POINT_ADDRESS_CLAMP_shared,
            float2(sum16, sum17), value).x;
    }

    float lowPrecisionDepthTextureX9;

    if (UseLowPrecisionDepth)
    {
        lowPrecisionDepthTextureX9 = tex2Dlod(g_LowPrecisionDepthTexturePOINTSampler,
            float4(float2(sum18, sum19), 0.0, 0.0)).x;
    }
    else
    {
        lowPrecisionDepthTextureX9 = g_hierarchicalZMap.SampleLevel(SS_FILTER_POINT_ADDRESS_CLAMP_shared,
            float2(sum18, sum19), value).x;
    }

    float lowPrecisionDepthTextureX10;

    if (UseLowPrecisionDepth)
    {
        lowPrecisionDepthTextureX10 = tex2Dlod(g_LowPrecisionDepthTexturePOINTSampler,
            float4(float2(sum20, sum21), 0.0, 0.0)).x;
    }
    else
    {
        lowPrecisionDepthTextureX10 = g_hierarchicalZMap.SampleLevel(SS_FILTER_POINT_ADDRESS_CLAMP_shared,
            float2(sum20, sum21), value).x;
    }

    float lowPrecisionDepthTextureX11;

    if (UseLowPrecisionDepth)
    {
        lowPrecisionDepthTextureX11 = tex2Dlod(g_LowPrecisionDepthTexturePOINTSampler,
            float4(float2(sum22, sum23), 0.0, 0.0)).x;
    }
    else
    {
        lowPrecisionDepthTextureX11 = g_hierarchicalZMap.SampleLevel(SS_FILTER_POINT_ADDRESS_CLAMP_shared,
            float2(sum22, sum23), value).x;
    }

    float lowPrecisionDepthTextureX12;

    if (UseLowPrecisionDepth)
    {
        lowPrecisionDepthTextureX12 = tex2Dlod(g_LowPrecisionDepthTexturePOINTSampler,
            float4(float2(sum24, sum25), 0.0, 0.0)).x;
    }
    else
    {
        lowPrecisionDepthTextureX12 = g_hierarchicalZMap.SampleLevel(SS_FILTER_POINT_ADDRESS_CLAMP_shared,
            float2(sum24, sum25), value).x;
    }

    float lowPrecisionDepthTextureX13;

    if (UseLowPrecisionDepth)
    {
        lowPrecisionDepthTextureX13 = tex2Dlod(g_LowPrecisionDepthTexturePOINTSampler,
            float4(float2(sum26, sum27), 0.0, 0.0)).x;
    }
    else
    {
        lowPrecisionDepthTextureX13 = g_hierarchicalZMap.SampleLevel(SS_FILTER_POINT_ADDRESS_CLAMP_shared,
            float2(sum26, sum27), value).x;
    }

    float lowPrecisionDepthTextureX14;

    if (UseLowPrecisionDepth)
    {
        lowPrecisionDepthTextureX14 = tex2Dlod(g_LowPrecisionDepthTexturePOINTSampler,
            float4(float2(sum28, sum29), 0.0, 0.0)).x;
    }
    else
    {
        lowPrecisionDepthTextureX14 = g_hierarchicalZMap.SampleLevel(SS_FILTER_POINT_ADDRESS_CLAMP_shared,
            float2(sum28, sum29), value).x;
    }

    float lowPrecisionDepthTextureX15;

    if (UseLowPrecisionDepth)
    {
        lowPrecisionDepthTextureX15 = tex2Dlod(g_LowPrecisionDepthTexturePOINTSampler,
            float4(float2(sum32, sum33), 0.0, 0.0)).x;
    }
    else
    {
        lowPrecisionDepthTextureX15 = g_hierarchicalZMap.SampleLevel(SS_FILTER_POINT_ADDRESS_CLAMP_shared,
            float2(sum32, sum33), value).x;
    }

    float lowPrecisionDepthTextureX16;

    if (UseLowPrecisionDepth)
    {
        lowPrecisionDepthTextureX16 = tex2Dlod(g_LowPrecisionDepthTexturePOINTSampler,
            float4(float2(sum30, sum31), 0.0, 0.0)).x;
    }
    else
    {
        lowPrecisionDepthTextureX16 = g_hierarchicalZMap.SampleLevel(SS_FILTER_POINT_ADDRESS_CLAMP_shared,
            float2(sum30, sum31), value).x;
    }

    float sum34 = dot(float3(-0.07802276, 0.3104986, 0.083528414), float3(product5.z, product7, product2.y)) * 56.0
        + 28.0 - lowPrecisionDepthTextureX * product11;
    float ratio = 1.0 / sum34;
    float sum35 = dot(float3(-0.043997042, -0.0027690276, 0.3047297), float3(product5.z, product7, product2.y)) * 56.0
        + 28.0 - lowPrecisionDepthTextureX1 * product11;
    float ratio1 = 1.0 / sum35;
    float sum36 = dot(float3(-0.0030294592, -0.079334594, 0.035854142), float3(product5.z, product7, product2.y))
        * 56.0 + 28.0 - lowPrecisionDepthTextureX2 * product11;
    float ratio2 = 1.0 / sum36;
    float sum37 = dot(float3(0.18914777, -0.09014886, 0.4054321), float3(product5.z, product7, product2.y)) * 56.0
        + 28.0 - lowPrecisionDepthTextureX4 * product11;
    float product13 = saturate(sum37) * saturate(1.0 / sum37);
    float sum38 = dot(float3(-0.02817232, -0.051073804, 0.06608438), float3(product5.z, product7, product2.y)) * 56.0
        + 28.0 - lowPrecisionDepthTextureX5 * product11;
    float sum39 = saturate(sum38) * saturate(1.0 / sum38) + saturate(sum34) * saturate(ratio);
    float sum40 = dot(float3(-0.17136592, -0.025072826, 0.287747), float3(product5.z, product7, product2.y)) * 56.0
        + 28.0 - lowPrecisionDepthTextureX6 * product11;
    float sum41 = saturate(sum40) * saturate(1.0 / sum40) + saturate(sum35) * saturate(ratio1);
    float sum42 = dot(float3(-0.32538834, 0.0685161, 0.27298412), float3(product5.z, product7, product2.y)) * 56.0
        + 28.0 - lowPrecisionDepthTextureX7 * product11;
    float sum43 = saturate(sum42) * saturate(1.0 / sum42) + saturate(sum36) * saturate(ratio2);
    float sum44 = dot(float3(-0.010968471, -0.0048898314, 0.01162785), float3(product5.z, product7, product2.y)) * 56.0
        + 28.0 - lowPrecisionDepthTextureX8 * product11;
    float ratio3 = 1.0 / sum44;
    float sum45 = dot(float3(-0.0023127703, 0.0033335998, 0.003919068), float3(product5.z, product7, product2.y))
        * 56.0 + 28.0 - lowPrecisionDepthTextureX9 * product11;
    float ratio4 = 1.0 / sum45;
    float factor1 = saturate(sum45);
    float sum46 = dot(float3(-0.093392484, -0.054703396, 0.06466682), float3(product5.z, product7, product2.y)) * 56.0
        + 28.0 - lowPrecisionDepthTextureX10 * product11;
    float ratio5 = 1.0 / sum46;
    float factor2 = saturate(sum46);
    float sum47 = dot(float3(0.012829908, -0.3742574, 0.05894826), float3(product5.z, product7, product2.y)) * 56.0
        + 28.0 - lowPrecisionDepthTextureX11 * product11;
    float ratio6 = 1.0 / sum47;
    float factor3 = saturate(sum47);
    float sum48 = dot(float3(0.025429472, -0.04030032, 0.06418495), float3(product5.z, product7, product2.y)) * 56.0
        + 28.0 - lowPrecisionDepthTextureX12 * product11;
    float sum49 = saturate(sum48) * saturate(1.0 / sum48) + (saturate(sum44) * saturate(ratio3) + product13);
    float sum50 = dot(float3(0.3103943, 0.18535867, 0.3350757), float3(product5.z, product7, product2.y)) * 56.0 + 28.0
        - lowPrecisionDepthTextureX13 * product11;
    float product14 = (saturate(sum50) * saturate(1.0 / sum50) + (factor1 * saturate(ratio4) + sum39)) * product12;
    float sum51 = dot(float3(-0.059165042, 0.13333796, 0.4655347), float3(product5.z, product7, product2.y)) * 56.0
        + 28.0 - lowPrecisionDepthTextureX14 * product11;
    float product15 = (saturate(sum51) * saturate(1.0 / sum51) + (factor2 * saturate(ratio5) + sum41)) * product12;
    float sum52 = dot(float3(-0.31560308, -0.2915908, 0.10804755), float3(product5.z, product7, product2.y)) * 56.0
        + 28.0 - lowPrecisionDepthTextureX15 * product11;
    float product16 = (saturate(sum52) * saturate(1.0 / sum52) + (factor3 * saturate(ratio6) + sum43)) * product12;
    float sum53 = dot(float3(-0.000062154264, -0.035700236, 0.03080031), float3(product5.z, product7, product2.y))
        * 56.0 + 28.0 - lowPrecisionDepthTextureX16 * product11;
    float factor4 = saturate(sum53);
    float factor5 = saturate(1.0 / sum53);

    output.sv_target0 = float4(min((1.0
        - saturate(dot(float4(1.0, 1.0, 1.0, 1.0),
        float4(product14, product15, product16, (factor4 * factor5 + sum49) * product12)))) * 1.1, 1.0), 1.0, 0.0, 0.0);

    return output;
}

technique COPY_DEPTH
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
            ColorWriteMask0 = RED | GREEN;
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

technique HBAO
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
            StencilFunc = NOTEQUAL;
            StencilFail = KEEP;
            StencilDepthFail = KEEP;
            StencilPass = KEEP;
            StencilRef = 0;
            StencilMask = 240;
            StencilWriteMask = 0;
            ColorWriteMask0 = RED;
            ColorWriteMask1 = NONE;
            ColorWriteMask2 = NONE;
            ColorWriteMask3 = NONE;
            ColorWriteMask4 = NONE;
            MultisampleEnable = false;
            AlphaToCoverage = false;
        };
        VertexShader = compile vs_4_0 fxo_entry0();
        PixelShader = compile ps_4_0 fxo_entry2(g_enableTAA, g_lowQuality, g_useLowPrecisionDepth);
    }
}

technique SSAO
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
            StencilFunc = NOTEQUAL;
            StencilFail = KEEP;
            StencilDepthFail = KEEP;
            StencilPass = KEEP;
            StencilRef = 0;
            StencilMask = 240;
            StencilWriteMask = 0;
            ColorWriteMask0 = RED;
            ColorWriteMask1 = NONE;
            ColorWriteMask2 = NONE;
            ColorWriteMask3 = NONE;
            ColorWriteMask4 = NONE;
            MultisampleEnable = false;
            AlphaToCoverage = false;
        };
        VertexShader = compile vs_4_0 fxo_entry0();
        PixelShader = compile ps_4_0 fxo_entry3(g_enableTAA, g_useLowPrecisionDepth);
    }
}

