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
float g_backBufferWidth;
float g_backBufferHeight;
float4 g_gfViewRect;
float4 g_spriteRect;
float4x4 g_transform;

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
selection int g_blendMode = 0 : [0, 1, 2, 3, 4, 5, 6, 7, 8, 9, 10, 11, 12, 13, 14, 15, 16];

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
Texture2D g_spriteRT;
Texture2D g_backBufferRT;

sampler g_backBufferSampler = sampler_state
{
    Texture = g_backBufferRT;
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

sampler g_spriteSampler = sampler_state
{
    Texture = g_spriteRT;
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
    float2 texcoord0 : TEXCOORD0;
};

struct PS_OUTPUT
{
    float4 sv_target0 : SV_Target0;
};

struct VS_OUTPUT_1
{
    float4 sv_position0 : SV_Position0;
    float2 texcoord0 : TEXCOORD0;
    float2 texcoord1 : TEXCOORD1;
};

struct VS_INPUT
{
    uint sv_vertexid0 : SV_VertexID0;
};

static const float2 fxo_table0_0[6] = {
    float2(0.0, 1.0), float2(1.0, 1.0), float2(0.0, 0.0), float2(0.0, 0.0), float2(1.0, 1.0), float2(1.0, 0.0)
};

VS_OUTPUT fxo_entry0(VS_INPUT input)
{
    VS_OUTPUT output;
    float value = input.sv_vertexid0 == 1u ? 1.0 : 0.0;
    float2 sum = g_gfViewRect.zw + g_gfViewRect.xy;
    bool condition = input.sv_vertexid0 != 0u;
    float2 product = value * sum;
    float4 value1 = input.sv_vertexid0 == uint4(2u, 3u, 4u, 5u) ? 1.0 : 0.0;
    float2 product1 = value1.x * g_gfViewRect.xy;
    float2 product2 = value1.y * g_gfViewRect.xy;
    float2 product3 = value1.z * sum;
    float sum1 = product3.y + (product2.y + (product1.y + (product.y + (condition ? 0.0 : sum.y))));
    float sum2 = value1.w * sum.x
        + (product3.x + (product2.x + (product1.x + (product.x + (condition ? 0.0 : g_gfViewRect.x)))));
    float sum3 = value1.w + (value1.z + (value1.y + (value1.x + (value + (condition ? 0.0 : 1.0)))));
    float ratio = 2.0 / g_backBufferWidth;
    float ratio1 = 2.0 / g_backBufferHeight;

    output.sv_position0 = float4(dot(float2(sum2, sum3), float2(ratio, ratio * -(0.5 * g_backBufferWidth))),
        dot(float2(value1.w * g_gfViewRect.y + sum1, sum3), float2(-ratio1, ratio1 * g_backBufferHeight * 0.5)), 0.0,
        1.0);
    output.texcoord0 = fxo_table0_0[input.sv_vertexid0];

    return output;
}

PS_OUTPUT fxo_entry1(VS_OUTPUT input)
{
    PS_OUTPUT output;

    output.sv_target0 = saturate(tex2Dlod(g_spriteSampler, float4(input.texcoord0, 0.0, 0.0)));

    return output;
}

static const float2 fxo_table2_0[6] = {
    float2(0.0, 1.0), float2(1.0, 1.0), float2(0.0, 0.0), float2(0.0, 0.0), float2(1.0, 1.0), float2(1.0, 0.0)
};

VS_OUTPUT_1 fxo_entry2(VS_INPUT input)
{
    VS_OUTPUT_1 output;
    float value = input.sv_vertexid0 == 1u ? 1.0 : 0.0;
    float2 sum = g_spriteRect.zw + g_spriteRect.xy;
    bool condition = input.sv_vertexid0 != 0u;
    float2 product = value * sum;
    float4 value1 = input.sv_vertexid0 == uint4(2u, 3u, 4u, 5u) ? 1.0 : 0.0;
    float2 product1 = value1.x * g_spriteRect.xy;
    float2 product2 = value1.y * g_spriteRect.xy;
    float2 product3 = value1.z * sum;
    float sum1 = value1.w * sum.x
        + (product3.x + (product2.x + (product1.x + (product.x + (condition ? 0.0 : g_spriteRect.x)))));
    float sum2 = value1.w * g_spriteRect.y
        + (product3.y + (product2.y + (product1.y + (product.y + (condition ? 0.0 : sum.y)))));
    float sum3 = value1.w + (value1.z + (value1.y + (value1.x + (value + (condition ? 0.0 : 1.0)))));
    float dotProduct = dot(float3(sum1, sum2, sum3), float3(-g_transform[0].z, -g_transform[1].z, -g_transform[3].z));
    float dotProduct1 = dot(float3(sum1, sum2, sum3), float3(g_transform[0].w, g_transform[1].w, g_transform[3].w));
    float2 ratio = 2.0 / g_gfViewRect.zw;
    float product4 = ratio.x * -(0.5 * g_gfViewRect.z);
    float product5 = ratio.y * g_gfViewRect.w * 0.5;
    float dotProduct2 = dot(g_transform[0].xw, float2(ratio.x, product4));
    float ratio1 = 2.0 / g_backBufferWidth;
    float ratio2 = 2.0 / g_backBufferHeight;
    float product6 = ratio1 * -(0.5 * g_backBufferWidth);
    float product7 = ratio2 * g_backBufferHeight * 0.5;
    float dotProduct3 = dot(float3(sum1, sum2, sum3),
        float3(dot(float2(dot(g_transform[0].xw, float2(1.0, g_gfViewRect.x)), g_transform[0].w),
        float2(ratio1, product6)),
        dot(float2(dot(g_transform[1].xw, float2(1.0, g_gfViewRect.x)), g_transform[1].w), float2(ratio1, product6)),
        dot(float2(dot(g_transform[3].xw, float2(1.0, g_gfViewRect.x)), g_transform[3].w), float2(ratio1, product6))));
    float dotProduct4 = dot(float2(dot(g_transform[0].yw, float2(1.0, g_gfViewRect.y)), g_transform[0].w),
        float2(-ratio2, product7));
    float dotProduct5 = dot(float2(dot(g_transform[3].yw, float2(1.0, g_gfViewRect.y)), g_transform[3].w),
        float2(-ratio2, product7));
    float dotProduct6 = dot(float2(dot(g_transform[1].yw, float2(1.0, g_gfViewRect.y)), g_transform[1].w),
        float2(-ratio2, product7));

    output.sv_position0 = float4(dot(float3(sum1, sum2, sum3),
        float3(dotProduct2, dot(g_transform[1].xw, float2(ratio.x, product4)),
        dot(g_transform[3].xw, float2(ratio.x, product4)))),
        dot(float3(sum1, sum2, sum3),
        float3(dot(g_transform[0].yw, float2(-ratio.y, product5)), dot(g_transform[1].yw, float2(-ratio.y, product5)),
        dot(g_transform[3].yw, float2(-ratio.y, product5)))), dotProduct, dotProduct1);
    output.texcoord0 = fxo_table2_0[input.sv_vertexid0];
    output.texcoord1 = float2((dotProduct3 + 1.0) * 0.5 * 1.0 + 0.0, 1.0
        - (dot(float3(sum1, sum2, sum3), float3(dotProduct4, dotProduct6, dotProduct5)) + 1.0) * 0.5 * 1.0);

    return output;
}

PS_OUTPUT fxo_entry3(VS_OUTPUT_1 input, uniform int BlendMode)
{
    PS_OUTPUT output;
    float4 spriteRTSample = tex2Dlod(g_spriteSampler, float4(input.texcoord0, 0.0, 0.0));
    float3 factor1 = saturate(spriteRTSample.xyz);
    bool condition13;
    float dotProduct2, ratio, value22, value21, value23;
    float3 factor, sum, value, sum14, sum15, sum16, product;

    if (BlendMode == 0)
    {
        output.sv_target0.w = saturate(spriteRTSample.w);
    }
    else
    {
        output.sv_target0.w = 1.0;
        factor = saturate(tex2Dlod(g_backBufferSampler, float4(input.texcoord1, 0.0, 0.0)).xyz);

        if (BlendMode == 2 || BlendMode == 3 || BlendMode == 7 || BlendMode == 8 || BlendMode == 9)
        {
            sum = 1.0 - factor;

            if (BlendMode == 3)
            {
                value = factor;
            }
            else if (BlendMode == 8)
            {
                value = factor1;
            }
        }

        float3 value20;

        if (BlendMode == 2 || BlendMode == 3 || BlendMode == 6 || BlendMode == 9)
        {
            value20 = -factor1;
        }
        else if (BlendMode == 8)
        {
            value20 = -(factor1 - 0.5) * 2.0;
        }

        if (BlendMode == 2 || BlendMode == 3 || BlendMode == 6 || BlendMode == 8 || BlendMode == 9)
        {
            sum15 = value20 + 1.0;

            if (BlendMode == 2 || BlendMode == 8 || BlendMode == 9)
            {
                sum16 = 1.0 - sum * sum15;
            }
        }
        else
        {
            float value8, value7, value9;

            if (BlendMode == 13)
            {
                float sum1 = max(max(factor1.z, factor1.y), factor1.x) - min(min(factor1.z, factor1.y), factor1.x);
                bool2 condition = factor.yz >= factor.x;

                if (condition.y && condition.x)
                {
                    bool condition1 = factor.z >= factor.y;
                    bool2 condition2 = factor.x < factor.yz;
                    float2 sum2 = factor.yz - factor.x;
                    float2 value2 = condition2 ? sum1 : 0.0;
                    float2 value1 = condition2 ? sum1 * sum2.yx / sum2 : 0.0;

                    value9 = condition1 ? value2.y : value1.x;
                    value8 = condition1 ? value1.y : value2.x;
                    value7 = condition1 ? 0.0 : 0.0;
                }
                else
                {
                    bool2 condition3 = factor.xz >= factor.y;

                    if (condition3.y && condition3.x)
                    {
                        bool2 condition4 = factor.y < factor.xz;
                        float2 sum3 = factor.xz - factor.y;
                        float2 value4 = condition4 ? sum1 : 0.0;
                        float2 value3 = condition4 ? sum1 * sum3.yx / sum3 : 0.0;

                        value8 = 0.0;
                        value9 = condition.y ? value4.y : value3.x;
                        value7 = condition.y ? value3.y : value4.x;
                    }
                    else
                    {
                        bool2 condition5 = factor.z < factor.xy;
                        float2 sum4 = factor.xy - factor.z;
                        float2 value6 = condition5 ? sum1 : 0.0;
                        float2 value5 = condition5 ? sum1 * sum4.yx / sum4 : 0.0;

                        value8 = condition.x ? value6.y : value5.x;
                        value9 = 0.0;
                        value7 = condition.x ? value5.y : value6.x;
                    }
                }
            }

            if (BlendMode == 12 || BlendMode == 13 || BlendMode == 14 || BlendMode == 15)
            {
                float dotProduct = dot(factor, float3(0.3, 0.59, 0.11));

                if (BlendMode == 12)
                {
                    float sum5 = max(max(factor.z, factor.y), factor.x) - min(factor.x, min(factor.z, factor.y));
                    bool2 condition6 = factor1.yz >= factor1.x;

                    if (condition6.y && condition6.x)
                    {
                        bool condition7 = factor1.z >= factor1.y;
                        bool2 condition8 = factor1.x < factor1.yz;
                        float2 sum6 = factor1.yz - factor1.x;
                        float2 value11 = condition8 ? sum5 : 0.0;
                        float2 value10 = condition8 ? sum5 * sum6.yx / sum6 : 0.0;

                        value9 = condition7 ? value11.y : value10.x;
                        value8 = condition7 ? value10.y : value11.x;
                        value7 = condition7 ? 0.0 : 0.0;
                    }
                    else
                    {
                        bool2 condition9 = factor1.xz >= factor1.y;

                        if (condition9.y && condition9.x)
                        {
                            bool2 condition10 = factor1.y < factor1.xz;
                            float2 sum7 = factor1.xz - factor1.y;
                            float2 value13 = condition10 ? sum5 : 0.0;
                            float2 value12 = condition10 ? sum5 * sum7.yx / sum7 : 0.0;

                            value8 = 0.0;
                            value9 = condition6.y ? value13.y : value12.x;
                            value7 = condition6.y ? value12.y : value13.x;
                        }
                        else
                        {
                            bool2 condition11 = factor1.z < factor1.xy;
                            float2 sum8 = factor1.xy - factor1.z;
                            float2 value15 = condition11 ? sum5 : 0.0;
                            float2 value14 = condition11 ? sum5 * sum8.yx / sum8 : 0.0;

                            value8 = condition6.x ? value15.y : value14.x;
                            value9 = 0.0;
                            value7 = condition6.x ? value14.y : value15.x;
                        }
                    }
                }
                else if (BlendMode == 14 || BlendMode == 15)
                {
                    value7 = factor1.x;
                    value8 = factor1.y;
                    value9 = factor1.z;
                }

                float dotProduct1 = dot(float3(value7, value8, value9), float3(0.3, 0.59, 0.11));
                float sum13, value16, value18, sum12, sum11;
                float3 sum9;

                if (BlendMode == 15)
                {
                    sum9 = dotProduct1 - dotProduct + factor;
                }
                else
                {
                    float sum10 = dotProduct - dotProduct1;

                    sum11 = sum10 + value7;
                    sum12 = sum10 + value8;
                    sum13 = sum10 + value9;
                    value16 = min(sum13, sum12);
                    value18 = max(sum13, sum12);
                }

                if (BlendMode == 15)
                {
                    sum11 = sum9.x;
                    sum12 = sum9.y;
                    sum13 = sum9.z;
                }

                dotProduct2 = dot(float3(sum11, sum12, sum13), float3(0.3, 0.59, 0.11));

                float value17;

                if (BlendMode == 12 || BlendMode == 13)
                {
                    value17 = min(sum11, value16);
                }
                else if (BlendMode == 14)
                {
                    value17 = min(value16, sum11);
                }
                else
                {
                    value17 = min(min(sum9.z, sum9.y), sum9.x);
                }

                bool condition12 = value17 < 0.0;
                float value19;

                if (BlendMode == 12 || BlendMode == 13)
                {
                    value19 = max(sum11, value18);
                }
                else if (BlendMode == 14)
                {
                    value19 = max(value18, sum11);
                }
                else
                {
                    value19 = max(max(sum9.z, sum9.y), sum9.x);
                }

                condition13 = 1.0 < value19;
                ratio = (1.0 - dotProduct2) / (value19 - dotProduct2);

                float ratio1 = dotProduct2 / (dotProduct2 - value17);

                value21 = condition12 ? lerp(dotProduct2, sum11, ratio1) : sum11;
                value22 = condition12 ? lerp(dotProduct2, sum12, ratio1) : sum12;
                value23 = condition12 ? lerp(dotProduct2, sum13, ratio1) : sum13;
            }
            else if (BlendMode == 11 || BlendMode == 16)
            {
                sum14 = factor + factor1;
            }
        }

        if (BlendMode == 3)
        {
            sum16 = 1.0 - sum * 2.0 * sum15;
        }

        if (BlendMode == 1 || BlendMode == 3 || BlendMode == 8 || BlendMode == 11)
        {
            product = factor * factor1;
        }
    }

    if (BlendMode == 0)
    {
        output.sv_target0.xyz = factor1;
    }
    else if (BlendMode == 1)
    {
        output.sv_target0.xyz = product;
    }
    else if (BlendMode == 2)
    {
        output.sv_target0.xyz = sum16;
    }
    else if (BlendMode == 3 || BlendMode == 8)
    {
        output.sv_target0.xyz = 0.5 < value ? sum16 : product * 2.0;
    }
    else if (BlendMode == 4)
    {
        output.sv_target0.xyz = min(factor, factor1);
    }
    else if (BlendMode == 5)
    {
        output.sv_target0.xyz = max(factor, factor1);
    }
    else if (BlendMode == 6)
    {
        output.sv_target0.xyz = min(factor / sum15, 1.0);
    }
    else if (BlendMode == 7)
    {
        output.sv_target0.xyz = max(1.0 - sum / factor1, 0.0);
    }
    else if (BlendMode == 9)
    {
        output.sv_target0.xyz = factor * sum * factor1 + sum16 * factor;
    }
    else if (BlendMode == 10)
    {
        output.sv_target0.xyz = abs(factor - factor1);
    }
    else if (BlendMode == 11)
    {
        output.sv_target0.xyz = sum14 - product * 2.0;
    }
    else if (BlendMode == 12 || BlendMode == 13 || BlendMode == 14 || BlendMode == 15)
    {
        output.sv_target0.xyz = float3(condition13 ? lerp(dotProduct2, value21, ratio) : value21, condition13
            ? lerp(dotProduct2, value22, ratio) : value22, condition13 ? lerp(dotProduct2, value23, ratio) : value23);
    }
    else
    {
        output.sv_target0.xyz = sum14;
    }

    return output;
}

static const float2 fxo_table4_0[6] = {
    float2(0.0, 1.0), float2(1.0, 1.0), float2(0.0, 0.0), float2(0.0, 0.0), float2(1.0, 1.0), float2(1.0, 0.0)
};

VS_OUTPUT fxo_entry4(VS_INPUT input)
{
    VS_OUTPUT output;
    float product = g_backBufferWidth * 0.6666666;
    bool condition = input.sv_vertexid0 != 0u;
    float value = input.sv_vertexid0 == 1u ? 1.0 : 0.0;
    float4 value1 = input.sv_vertexid0 == uint4(2u, 3u, 4u, 5u) ? 1.0 : 0.0;
    float2 product1 = value1.xy * product;
    float sum1 = g_backBufferWidth * value1.w
        + (value1.z * g_backBufferWidth
        + (product1.y + (product1.x + (value * g_backBufferWidth + (condition ? 0.0 : product)))));
    float3 product2 = value1.xyw * (g_backBufferHeight * 0.6666666);
    float sum = value1.z * g_backBufferHeight
        + (product2.y + (product2.x + (value * g_backBufferHeight + (condition ? 0.0 : g_backBufferHeight))));
    float sum2 = value1.w + (value1.z + (value1.y + (value1.x + (value + (condition ? 0.0 : 1.0)))));
    float ratio = 2.0 / g_backBufferWidth;
    float ratio1 = 2.0 / g_backBufferHeight;

    output.sv_position0 = float4(dot(float2(sum1, sum2), float2(ratio, ratio * -(0.5 * g_backBufferWidth))),
        dot(float2(product2.z + sum, sum2), float2(-ratio1, ratio1 * g_backBufferHeight * 0.5)), 0.0, 1.0);
    output.texcoord0 = fxo_table4_0[input.sv_vertexid0];

    return output;
}

PS_OUTPUT fxo_entry5(VS_OUTPUT input)
{
    PS_OUTPUT output;

    output.sv_target0 = float4(saturate(tex2Dlod(g_spriteSampler, float4(input.texcoord0, 0.0, 0.0)).xyz), 1.0);

    return output;
}

technique AlphaBlend
{
    pass Main
    {
        RenderState = RenderState
        {
            BlendEnable = true;
            SrcBlend = SRC_ALPHA;
            DestBlend = INV_SRC_ALPHA;
            BlendOp = ADD;
            SrcBlendAlpha = ONE;
            DestBlendAlpha = INV_SRC_ALPHA;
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
            ColorWriteMask1 = ALL;
            ColorWriteMask2 = ALL;
            ColorWriteMask3 = ALL;
            ColorWriteMask4 = NONE;
            MultisampleEnable = false;
            AlphaToCoverage = false;
        };
        VertexShader = compile vs_4_0 fxo_entry0();
        PixelShader = compile ps_4_0 fxo_entry1();
    }
}

technique Blend
{
    pass Main
    {
        RenderState = RenderState
        {
            BlendEnable = false;
            SrcBlend = ONE;
            DestBlend = INV_SRC_ALPHA;
            BlendOp = ADD;
            SrcBlendAlpha = ONE;
            DestBlendAlpha = INV_SRC_ALPHA;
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
            ColorWriteMask1 = ALL;
            ColorWriteMask2 = ALL;
            ColorWriteMask3 = ALL;
            ColorWriteMask4 = NONE;
            MultisampleEnable = false;
            AlphaToCoverage = false;
        };
        VertexShader = compile vs_4_0 fxo_entry2();
        PixelShader = compile ps_4_0 fxo_entry3(g_blendMode);
    }
}

technique Debug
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
        VertexShader = compile vs_4_0 fxo_entry4();
        PixelShader = compile ps_4_0 fxo_entry5();
    }
}

