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
float4 g_hdrInputTextureDRRParams;
float4 g_prePassInputTextureDRRParams;
float4 g_motionBlurParams;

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
selection int g_quality = 0 : [0, 1, 2];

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
Texture2D g_hdrInputTexture;
Texture2D g_prePassInputTexture;
Texture2D g_offscreenParticlesColorBuffer;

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
sampler g_hdrInputTexturePOINTSampler = sampler_state
{
    Texture = g_hdrInputTexture;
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

sampler g_offscreenParticlesColorSampler = sampler_state
{
    Texture = g_offscreenParticlesColorBuffer;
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

sampler g_prePassInputTexturePOINTSampler = sampler_state
{
    Texture = g_prePassInputTexture;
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

PS_OUTPUT fxo_entry1(VS_OUTPUT input, uniform int Quality)
{
    PS_OUTPUT output;
    float2 sum = 1.0 - g_prePassInputTextureDRRParams.zw;
    float4 prePassInputTextureSample = tex2Dlod(g_prePassInputTexturePOINTSampler,
        float4(min(sum, input.texcoord1) * g_prePassInputTextureDRRParams.xy, 0.0, 0.0));
    float vectorLength = length(prePassInputTextureSample.xy);
    float4 hdrInputTextureSample = tex2Dlod(g_hdrInputTexturePOINTSampler,
        float4(saturate(input.texcoord1) * g_hdrInputTextureDRRParams.xy, 0.0, 0.0));
    float3 hdrInputTextureXyz;

    if (vectorLength < g_motionBlurParams.w)
    {
        hdrInputTextureXyz = hdrInputTextureSample.xyz;
    }
    else
    {
        float2 sum2 = prePassInputTextureSample.xy * (Quality == 0 ? -0.0625 : Quality == 1 ? -0.125 : -0.375)
            + input.texcoord1;
        float4 prePassInputTextureSample2 = tex2Dlod(g_prePassInputTexturePOINTSampler,
            float4(min(sum, sum2) * g_prePassInputTextureDRRParams.xy, 0.0, 0.0));
        float vectorLength2 = length(prePassInputTextureSample2.xy);
        float product2 = min(vectorLength2 / vectorLength, 1.0)
            * (prePassInputTextureSample.z * prePassInputTextureSample2.z);
        float value1 = max(dot(prePassInputTextureSample2.xy, prePassInputTextureSample.xy)
            / (vectorLength * vectorLength2), 0.0);
        float3 product3 = tex2Dlod(g_hdrInputTexturePOINTSampler,
            float4(saturate(sum2) * g_hdrInputTextureDRRParams.xy, 0.0, 0.0)).xyz * (value1 * product2);
        float2 sum5 = prePassInputTextureSample.xy * (Quality == 0 ? 0.1875 : 0.375) + input.texcoord1;
        float4 prePassInputTextureSample4 = tex2Dlod(g_prePassInputTexturePOINTSampler,
            float4(min(sum, sum5) * g_prePassInputTextureDRRParams.xy, 0.0, 0.0));
        float vectorLength4 = length(prePassInputTextureSample4.xy);
        float product6 = min(vectorLength4 / vectorLength, 1.0)
            * (prePassInputTextureSample.z * prePassInputTextureSample4.z);
        float value5 = max(dot(prePassInputTextureSample4.xy, prePassInputTextureSample.xy)
            / (vectorLength * vectorLength4), 0.0);
        float product5, product4, value4;
        float2 sum4;
        float3 product1, value2;

        if (Quality != 2)
        {
            float2 sum1 = prePassInputTextureSample.xy * (Quality == 0 ? -0.1875 : 0.125) + input.texcoord1;
            float4 prePassInputTextureSample1 = tex2Dlod(g_prePassInputTexturePOINTSampler,
                float4(min(sum, sum1) * g_prePassInputTextureDRRParams.xy, 0.0, 0.0));
            float vectorLength1 = length(prePassInputTextureSample1.xy);
            float product = prePassInputTextureSample.z * prePassInputTextureSample1.z
                * min(vectorLength1 / vectorLength, 1.0);
            float value = max(dot(prePassInputTextureSample1.xy, prePassInputTextureSample.xy)
                / (vectorLength * vectorLength1), 0.0);

            product1 = tex2Dlod(g_hdrInputTexturePOINTSampler,
                float4(saturate(sum1) * g_hdrInputTextureDRRParams.xy, 0.0, 0.0)).xyz * (value * product);

            if (Quality == 1)
            {
                value2 = product1;
            }
            else
            {
                value2 = product3;
            }

            product4 = product * value;

            if (Quality == 0)
            {
                sum4 = prePassInputTextureSample.xy * 0.0625 + input.texcoord1;

                float4 prePassInputTextureSample3 = tex2Dlod(g_prePassInputTexturePOINTSampler,
                    float4(min(sum, sum4) * g_prePassInputTextureDRRParams.xy, 0.0, 0.0));
                float vectorLength3 = length(prePassInputTextureSample3.xy);

                product5 = prePassInputTextureSample.z * prePassInputTextureSample3.z
                    * min(vectorLength3 / vectorLength, 1.0);
                value4 = max(dot(prePassInputTextureSample3.xy, prePassInputTextureSample.xy)
                    / (vectorLength * vectorLength3), 0.0);
            }
        }
        else
        {
            product5 = product6;
            value4 = value5;
        }

        float product7;

        if (Quality != 1)
        {
            product7 = value4 * product5;
        }

        if (Quality != 0)
        {
            product1 = product3;
        }

        float3 sum3 = product1 + hdrInputTextureSample.xyz;
        float value3;

        if (Quality == 0)
        {
            value3 = product4 + 1.0;
        }
        else
        {
            value3 = 1.0;
        }

        float sum6 = product2 * value1 + value3;
        float value6;

        if (Quality != 2)
        {
            sum3 += value2;

            if (Quality == 0)
            {
                product4 = product5 * value4;
                sum3 += tex2Dlod(g_hdrInputTexturePOINTSampler,
                    float4(saturate(sum4) * g_hdrInputTextureDRRParams.xy, 0.0, 0.0)).xyz * product7;
            }

            value6 = product6 * value5 + (product4 + sum6);
        }
        else
        {
            value6 = product7 + sum6;
        }

        hdrInputTextureXyz = (tex2Dlod(g_hdrInputTexturePOINTSampler,
            float4(saturate(sum5) * g_hdrInputTextureDRRParams.xy, 0.0, 0.0)).xyz * (value5 * product6) + sum3)
            / value6;
    }

    output.sv_target0 = float4(hdrInputTextureXyz, 1.0);

    return output;
}

PS_OUTPUT fxo_entry2(VS_OUTPUT input, uniform int Quality)
{
    PS_OUTPUT output;
    float2 sum = 1.0 - g_prePassInputTextureDRRParams.zw;
    float4 prePassInputTextureSample = tex2Dlod(g_prePassInputTexturePOINTSampler,
        float4(min(sum, input.texcoord1) * g_prePassInputTextureDRRParams.xy, 0.0, 0.0));
    float vectorLength = length(prePassInputTextureSample.xy);

    if (vectorLength < g_motionBlurParams.w)
    {
        if (-1 != 0)
        {
            discard;
        }
    }

    float2 value;

    if (Quality != 1)
    {
        value = -prePassInputTextureSample.xy;
    }
    else
    {
        value = prePassInputTextureSample.xy * 1.5;
    }

    float2 sum1 = value + input.texcoord1;
    float4 prePassInputTextureSample2 = tex2Dlod(g_prePassInputTexturePOINTSampler,
        float4(min(sum, sum1) * g_prePassInputTextureDRRParams.xy, 0.0, 0.0));
    float vectorLength2 = length(prePassInputTextureSample2.xy);
    float product7 = prePassInputTextureSample.z * prePassInputTextureSample2.z
        * min(vectorLength2 / vectorLength, 1.0);
    float value4 = max(dot(prePassInputTextureSample2.xy, prePassInputTextureSample.xy)
        / (vectorLength * vectorLength2), 0.0);
    float product8 = value4 * product7;
    float product9 = product7 * value4;
    float value5;

    if (Quality != 2)
    {
        value5 = product8;
    }
    else
    {
        value5 = product9;
    }

    float3 product10 = tex2Dlod(g_hdrInputTexturePOINTSampler,
        float4(saturate(sum1) * g_hdrInputTextureDRRParams.xy, 0.0, 0.0)).xyz * value5;
    float product2, value1, sum5;
    float3 product4, value7;
    float4 product;

    if (Quality != 2)
    {
        float4 sum2 = prePassInputTextureSample.xyxy
            * (Quality == 0 ? float4(-0.3333333, -0.3333333, 0.33333337, 0.33333337) : float4(0.5, 0.5, -0.5, -0.5))
            + input.texcoord1.xyxy;

        product = saturate(sum2) * g_hdrInputTextureDRRParams.xyxy;

        float4 product1 = min(sum.xyxy, sum2) * g_prePassInputTextureDRRParams.xyxy;
        float4 prePassInputTextureSample1 = tex2Dlod(g_prePassInputTexturePOINTSampler, float4(product1.xy, 0.0, 0.0));
        float vectorLength1 = length(prePassInputTextureSample1.xy);

        product2 = prePassInputTextureSample.z * prePassInputTextureSample1.z * min(vectorLength1 / vectorLength, 1.0);

        float4 prePassInputTextureSample3 = tex2Dlod(g_prePassInputTexturePOINTSampler, float4(product1.zw, 0.0, 0.0));

        value1 = max(dot(prePassInputTextureSample1.xy, prePassInputTextureSample.xy) / (vectorLength * vectorLength1),
            0.0);

        float vectorLength3 = length(prePassInputTextureSample3.xy);
        float product3 = prePassInputTextureSample.z * prePassInputTextureSample3.z
            * min(vectorLength3 / vectorLength, 1.0);
        float value2 = max(dot(prePassInputTextureSample3.xy, prePassInputTextureSample.xy)
            / (vectorLength * vectorLength3), 0.0);

        product4 = tex2Dlod(g_hdrInputTexturePOINTSampler, float4(product.zw, 0.0, 0.0)).xyz * (value2 * product3);

        float product5 = product3 * value2;
        float value6;

        if (Quality == 1)
        {
            value6 = product5;
        }
        else
        {
            value6 = product9;
            product9 = product5;
        }

        if (Quality == 1)
        {
            value7 = product10;
        }
        else
        {
            value7 = product4;
        }

        sum5 = product9 + (product2 * value1 + (value6 + 1.0));
    }

    float product6, value3;
    float2 sum3;

    if (Quality != 1)
    {
        sum3 = prePassInputTextureSample.xy + input.texcoord1;

        float4 prePassInputTextureSample4 = tex2Dlod(g_prePassInputTexturePOINTSampler,
            float4(min(sum, sum3) * g_prePassInputTextureDRRParams.xy, 0.0, 0.0));
        float vectorLength4 = length(prePassInputTextureSample4.xy);

        product6 = prePassInputTextureSample.z * prePassInputTextureSample4.z * min(vectorLength4 / vectorLength, 1.0);
        value3 = max(dot(prePassInputTextureSample4.xy, prePassInputTextureSample.xy) / (vectorLength * vectorLength4),
            0.0);

        if (Quality == 2)
        {
            sum5 = product8 + 1.0;
        }

        product4 = product10;
    }

    float3 sum4 = product4 + tex2Dlod(g_hdrInputTexturePOINTSampler,
        float4(saturate(input.texcoord1) * g_hdrInputTextureDRRParams.xy, 0.0, 0.0)).xyz;

    if (Quality != 1)
    {
        sum5 += product6 * value3;
    }

    if (Quality != 2)
    {
        sum4 = value7 + (tex2Dlod(g_hdrInputTexturePOINTSampler, float4(product.xy, 0.0, 0.0)).xyz
            * (value1 * product2) + sum4);
    }

    if (Quality != 1)
    {
        sum4 += tex2Dlod(g_hdrInputTexturePOINTSampler,
            float4(saturate(sum3) * g_hdrInputTextureDRRParams.xy, 0.0, 0.0)).xyz * (value3 * product6);
    }

    output.sv_target0 = float4(sum4 / sum5, 1.0);

    return output;
}

PS_OUTPUT fxo_entry3(VS_OUTPUT input)
{
    PS_OUTPUT output;
    float value8, value5, value7, value6;

    if (g_motionBlurParams.y < 0.001)
    {
        value8 = 0.0;
        value5 = 0.0;
        value7 = 0.0;
        value6 = 0.0;
    }
    else
    {
        float2 product = saturate(input.texcoord1) * g_DRRParams.xy;
        float4 transformed = mul(float4(float3(input.texcoord1 - g_TAAParams.xy, 1.0
            / g_hierarchicalZMap.SampleLevel(SS_FILTER_POINT_ADDRESS_CLAMP_shared, product, 0.0).x), 1.0),
            g_worldReconstructionMat);
        float3 transformed1 = mul(float4(transformed.xyz / transformed.w, 1.0), g_lastViewProjMat).xyw;
        float2 sum = input.texcoord1 * float2(2.0, -2.0) + float2(-1.0, 1.0) - transformed1.xy / transformed1.z;
        float dotProduct = dot(sum, sum);
        float vectorLength = length(sum);
        float2 value = dotProduct == 0.0 ? 0.0 : min(max(vectorLength * g_motionBlurParams.x, -0.08), 0.08)
            * normalize(sum);
        float sum1 = frac(sin(dot(input.texcoord1, float2(12.9898, 78.233)) * 1024.0) * 43758.547) * 0.5 + 0.5;
        float value1 = ceil(g_GBufferChannel0.SampleLevel(SS_FILTER_POINT_ADDRESS_CLAMP_shared, product, 0.0).w
            * 255.0);
        float value2 = value1 >= 128.0 ? value1 - 128.0 : value1;
        float value3 = value2 >= 64.0 ? value2 - 64.0 : value2;
        float value4 = value3 >= 32.0 ? value3 - 32.0 : value3;
        bool condition = value4 - float(int(value4) / 8) * 8.0 == 5.0;
        float4 offscreenParticlesColorBufferSample = tex2Dlod(g_offscreenParticlesColorSampler,
            float4(input.texcoord1, 0.0, 0.0));

        value8 = 1.0;
        value5 = value.x * g_motionBlurParams.z * sum1;
        value7 = (1.0 - min(max(max(offscreenParticlesColorBufferSample.z, offscreenParticlesColorBufferSample.y),
            offscreenParticlesColorBufferSample.x) * 10.0, 1.0)) * (condition ? 0.0 : 1.0);
        value6 = -value.y * g_motionBlurParams.z * sum1;
    }

    output.sv_target0 = float4(value5, value6, value7, value8);

    return output;
}

technique BlurPass1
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
        PixelShader = compile ps_4_0 fxo_entry1(g_quality);
    }
}

technique BlurPass2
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
            ColorWriteMask0 = RED | GREEN | BLUE;
            ColorWriteMask1 = NONE;
            ColorWriteMask2 = NONE;
            ColorWriteMask3 = NONE;
            ColorWriteMask4 = NONE;
            MultisampleEnable = false;
            AlphaToCoverage = false;
        };
        VertexShader = compile vs_4_0 fxo_entry0();
        PixelShader = compile ps_4_0 fxo_entry2(g_quality);
    }
}

technique MotionBlurPrePass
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
            ColorWriteMask0 = RED | GREEN | BLUE;
            ColorWriteMask1 = NONE;
            ColorWriteMask2 = NONE;
            ColorWriteMask3 = NONE;
            ColorWriteMask4 = NONE;
            MultisampleEnable = false;
            AlphaToCoverage = false;
        };
        VertexShader = compile vs_4_0 fxo_entry0();
        PixelShader = compile ps_4_0 fxo_entry3();
    }
}

