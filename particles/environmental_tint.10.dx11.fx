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
float4x4 g_vtFrustum0IndirectionTexMat;
float4x4 g_vtFrustum1IndirectionTexMat;
float4 g_vtFrustum0Params;
float4 g_vtFrustum1Params;
float4 g_vtAtlas0Params;
float4 g_vtAtlas1Params;
float4 g_vtAtlas2Params;
float4 g_vtSlowCacheAtlas0Params;
float4 g_vtSlowCacheAtlas1Params;
float4 g_vtSlowCacheAtlas2Params;
float4 g_vtParams;
float4 g_vtSpaceSize;
float g_globalAMMip;
float4 g_terrainScaleOffset;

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
selection bool g_vtUseSlowAndFastCaches = true : [false, true];
selection bool g_vtSingleIndirectionTex = false : [false, true];
selection int g_vtColorPassFilter = 9 : [1, 6, 7, 8, 9];
selection bool g_vtIsReady = false : [true, false];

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
Texture2D g_vtAtlas0Texture;
Texture2D g_vtAtlas1Texture;
Texture2D g_vtAtlas2Texture;
Texture2D g_vtSlowCacheAtlas0Texture;
Texture2D g_vtSlowCacheAtlas1Texture;
Texture2D g_vtSlowCacheAtlas2Texture;
Texture2D g_vtFrustum0IndirectionTexture;
Texture2D g_vtFrustum1IndirectionTexture;
Texture2D g_tintMap;
Texture2D g_globalAM;

#define FXO_MAXANISOTROPY(x0) (x0 == 1) ? 1 : (x0 == 6) ? 2 : (x0 == 7) ? 4 : (x0 == 8) ? 8 : 16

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
SamplerState g_vtAtlasSampler_shared {
        AddressU = CLAMP;
        AddressV = CLAMP;
        AddressW = CLAMP;
        MinFilter = (g_vtColorPassFilter == 1) ? LINEAR : ANISOTROPIC;
        MagFilter = LINEAR;
        MipFilter = LINEAR;
        MaxAnisotropy = FXO_MAXANISOTROPY(g_vtColorPassFilter);
        MipLODBias = 0.0;
};
sampler g_albedoSampler = sampler_state
{
    Texture = g_globalAM;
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

sampler g_tintSampler = sampler_state
{
    Texture = g_tintMap;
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

sampler g_vtAtlasSampler = sampler_state
{
    Texture = g_vtAtlas0Texture;
    SamplerState = SamplerState {
        AddressU = CLAMP;
        AddressV = CLAMP;
        AddressW = CLAMP;
        MinFilter = (g_vtColorPassFilter == 1) ? LINEAR : ANISOTROPIC;
        MagFilter = LINEAR;
        MipFilter = LINEAR;
        MaxAnisotropy = FXO_MAXANISOTROPY(g_vtColorPassFilter);
        MipLODBias = 0.0;
    };
};

sampler g_vtAtlasSamplerShiftSampler = sampler_state
{
    Texture = g_vtAtlas0Texture;
    SamplerState = SamplerState {
        AddressU = CLAMP;
        AddressV = CLAMP;
        AddressW = CLAMP;
        MinFilter = (g_vtColorPassFilter == 1) ? LINEAR : ANISOTROPIC;
        MagFilter = LINEAR;
        MipFilter = LINEAR;
        MaxAnisotropy = FXO_MAXANISOTROPY(g_vtColorPassFilter);
        MipLODBias = 0.0;
    };
};

sampler g_vtFrustum0IndirectionTextureSampler = sampler_state
{
    Texture = g_vtFrustum0IndirectionTexture;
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
    float texcoord2 : TEXCOORD2;
    float texcoord3 : TEXCOORD3;
};

struct PS_OUTPUT
{
    float4 sv_target0 : SV_Target0;
};

struct VS_INPUT
{
    uint sv_instanceid0 : SV_InstanceID0;
};

VS_OUTPUT fxo_entry0(VS_INPUT input)
{
    VS_OUTPUT output;
    float value = float(uint(int(input.sv_instanceid0) * g_instancingParams.x + g_instancingParams.y));
    float4 instancingStreamSample = g_instancingStream.Load(int(value + 1.0));
    float4 instancingStreamSample1 = g_instancingStream.Load(int(value));
    uint value1 = asuint(instancingStreamSample1.w) & 255u;

    output.sv_position0 = float4((float(value1) + 0.5) * 0.0078125 - 1.0, 1.0
        - (float(asuint(instancingStreamSample1.w) >> 8u) + 0.5) * 0.0078125, 1.0, 1.0);
    output.texcoord0 = instancingStreamSample1.xyz;
    output.texcoord2 = instancingStreamSample.x;
    output.texcoord3 = instancingStreamSample.y;

    return output;
}

PS_OUTPUT fxo_entry1(VS_OUTPUT input, uniform int VtColorPassFilter, uniform bool VtIsReady,
    uniform bool VtSingleIndirectionTex, uniform bool VtUseSlowAndFastCaches)
{
    PS_OUTPUT output;
    float2 sum = input.texcoord0.xz * g_terrainScaleOffset.xy + g_terrainScaleOffset.zw;
    float sum4 = 1.0 - sum.y;
    float4 tintMapSample = tex2Dlod(g_tintSampler, float4(float2(sum.x, sum4), 0.0, 0.0));
    float3 globalAMXyz;

    if (VtIsReady)
    {
        bool2 condition;
        float dotProduct, dotProduct1, dotProduct2, dotProduct3, value;
        float2 sum1, gradientX, gradientY, sum2;

        if (VtSingleIndirectionTex)
        {
            float2 transformed = mul(float4(input.texcoord0, 1.0), g_vtFrustum0IndirectionTexMat).xy;

            sum1 = transformed - floor(transformed);

            float2 product = transformed * g_vtFrustum0Params.x;

            gradientX = ddx(product);
            gradientY = ddy(product);
            dotProduct = dot(gradientX, gradientX);
            dotProduct1 = dot(gradientY, gradientY);
        }
        else
        {
            float4 transformed1 = mul(float4(input.texcoord0, 1.0), g_vtFrustum1IndirectionTexMat);

            sum2 = transformed1.xy - floor(transformed1.xy);

            float2 product1 = transformed1.xy * g_vtFrustum1Params.x;

            gradientX = ddx(product1);
            gradientY = ddy(product1);
            dotProduct2 = dot(gradientX, gradientX);
            dotProduct3 = dot(gradientY, gradientY);
            condition = transformed1.zw == saturate(transformed1.zw);
            value = log2(max(dotProduct3, dotProduct2));
        }

        if (VtSingleIndirectionTex)
        {
            value = log2(max(dotProduct1, dotProduct));
        }

        float sum3 = max(value * 0.5, 4.0);
        float value1;

        if (VtColorPassFilter != 1 && !VtSingleIndirectionTex)
        {
            value1 = log2(min(dotProduct3, dotProduct2));
        }
        else if (VtColorPassFilter != 1)
        {
            value1 = log2(min(dotProduct1, dotProduct));
        }

        if (VtColorPassFilter != 1)
        {
            sum3 -= min(sum3 - max(value1 * 0.5, 4.0), VtColorPassFilter == 6 ? 1.0 : VtColorPassFilter == 7 ? 2.0
                : VtColorPassFilter == 8 ? 3.0 : 4.0);
        }

        float value3;
        float4 vtFrustum0IndirectionTextureSample, vtFrustum1IndirectionTextureXyzw;

        if (!VtSingleIndirectionTex)
        {
            if (condition.y && condition.x && sum3 < g_vtFrustum1Params.y)
            {
                float value4 = floor(sum3);

                vtFrustum1IndirectionTextureXyzw = g_vtFrustum1IndirectionTexture.SampleLevel(SS_FILTER_POINT_ADDRESS_CLAMP_shared, sum2, value4);
            }
            else
            {
                vtFrustum1IndirectionTextureXyzw = 0.0;
            }

            if (vtFrustum1IndirectionTextureXyzw.w == 0.0)
            {
                float2 transformed2 = mul(float4(input.texcoord0, 1.0), g_vtFrustum0IndirectionTexMat).xy;

                sum2 = transformed2 - floor(transformed2);
                vtFrustum1IndirectionTextureXyzw = g_vtFrustum0IndirectionTexture.SampleLevel(SS_FILTER_POINT_ADDRESS_CLAMP_shared, sum2, floor(sum3 - g_vtFrustum1Params.y));
            }

            value3 = frac(abs(vtFrustum1IndirectionTextureXyzw.w));
        }
        else
        {
            float value2 = floor(sum3);

            vtFrustum0IndirectionTextureSample = tex2Dlod(g_vtFrustum0IndirectionTextureSampler,
                float4(sum1, 0.0, value2));
            value3 = frac(abs(vtFrustum0IndirectionTextureSample.w));
        }

        float vtFrustum0IndirectionTextureZ;

        if (!VtSingleIndirectionTex)
        {
            vtFrustum0IndirectionTextureZ = vtFrustum1IndirectionTextureXyzw.z;
        }
        else
        {
            vtFrustum0IndirectionTextureZ = vtFrustum0IndirectionTextureSample.z;
        }

        float factor = saturate(saturate((g_vtParams.x + 32767.0 - vtFrustum0IndirectionTextureZ) * 0.000015259022)
            * g_vtParams.y * g_vtParams.z);
        float product2;
        float2 product4, product5;

        if (VtColorPassFilter != 1)
        {
            product2 = value3 * 16.0;

            if (!VtUseSlowAndFastCaches)
            {
                float4 product3 = exp2(-product2) * g_vtAtlas0Params.xyxy
                    * (min(max(g_screen.xxyy * float4(0.00052083336, 0.00052083336, 0.0009259259, 0.0009259259), 1.0),
                    2.5) * float4(1.06, 1.06, 0.138, 0.138) + float4(0.164, 0.164, 0.839, 0.839));

                product4 = gradientX * product3.xy;
                product5 = gradientY * product3.zw;
            }
        }

        float2 value5;

        if (!VtUseSlowAndFastCaches)
        {
            if (!VtSingleIndirectionTex)
            {
                value5 = floor(abs(vtFrustum1IndirectionTextureXyzw.w)) * g_vtAtlas0Params.xy * sum2
                    + vtFrustum1IndirectionTextureXyzw.xy;
            }
            else
            {
                value5 = floor(abs(vtFrustum0IndirectionTextureSample.w)) * g_vtAtlas0Params.xy * sum1
                    + vtFrustum0IndirectionTextureSample.xy;
            }

            if (VtColorPassFilter != 1)
            {
                globalAMXyz = lerp(tex2Dgrad(g_vtAtlasSamplerShiftSampler, value5, product4, product5).xyz,
                    tex2Dgrad(g_vtAtlasSampler, value5, product4, product5).xyz, factor);

                bool3 condition3 = globalAMXyz == float3(1.0, 0.0, 1.0);

                if (condition3.z && condition3.y && condition3.x)
                {
                    globalAMXyz = tex2Dlod(g_albedoSampler, float4(float2(sum.x, 1.0 - sum.y), 0.0, g_globalAMMip)).xyz;
                }
            }
        }
        else if (VtSingleIndirectionTex)
        {
            if (vtFrustum0IndirectionTextureSample.w < 0.0)
            {
                float2 sum5 = floor(abs(vtFrustum0IndirectionTextureSample.w)) * g_vtSlowCacheAtlas0Params.xy * sum1
                    + vtFrustum0IndirectionTextureSample.xy;

                globalAMXyz = g_vtSlowCacheAtlas0Texture.SampleLevel(g_vtAtlasSampler_shared, sum5,
                    min(1.0 - factor + max(sum3 - value3 * 16.0, 0.0), 1.0)).xyz;
            }
            else
            {
                float2 sum6 = floor(abs(vtFrustum0IndirectionTextureSample.w)) * g_vtAtlas0Params.xy * sum1
                    + vtFrustum0IndirectionTextureSample.xy;
                float2 product7, product8;

                if (VtColorPassFilter != 1)
                {
                    float4 product6 = exp2(-product2) * g_vtAtlas0Params.xyxy
                        * (min(max(g_screen.xxyy * float4(0.00052083336, 0.00052083336, 0.0009259259, 0.0009259259),
                        1.0), 2.5) * float4(1.06, 1.06, 0.138, 0.138) + float4(0.164, 0.164, 0.839, 0.839));

                    product7 = gradientX * product6.xy;
                    product8 = gradientY * product6.zw;
                }
                else
                {
                    globalAMXyz = g_vtAtlas0Texture.SampleLevel(g_vtAtlasSampler_shared, sum6,
                        min(1.0 - factor + max(sum3 - value3 * 16.0, 0.0), 1.0)).xyz;
                }

                if (VtColorPassFilter != 1)
                {
                    globalAMXyz = lerp(tex2Dgrad(g_vtAtlasSamplerShiftSampler, sum6, product7, product8).xyz,
                        g_vtAtlas0Texture.SampleGrad(g_vtAtlasSampler_shared, sum6, product7, product8).xyz, factor);
                }
            }

            bool3 condition1 = globalAMXyz == float3(1.0, 0.0, 1.0);

            if (condition1.z && condition1.y && condition1.x)
            {
                globalAMXyz = tex2Dlod(g_albedoSampler, float4(float2(sum.x, 1.0 - sum.y), 0.0, g_globalAMMip)).xyz;
            }
        }
        else
        {
            if (vtFrustum1IndirectionTextureXyzw.w < 0.0)
            {
                float2 sum7 = floor(abs(vtFrustum1IndirectionTextureXyzw.w)) * g_vtSlowCacheAtlas0Params.xy * sum2
                    + vtFrustum1IndirectionTextureXyzw.xy;

                globalAMXyz = g_vtSlowCacheAtlas0Texture.SampleLevel(g_vtAtlasSampler_shared, sum7,
                    min(1.0 - factor + max(sum3 - value3 * 16.0, 0.0), 1.0)).xyz;
            }
            else
            {
                float2 sum8 = floor(abs(vtFrustum1IndirectionTextureXyzw.w)) * g_vtAtlas0Params.xy * sum2
                    + vtFrustum1IndirectionTextureXyzw.xy;
                float2 product10, product11;

                if (VtColorPassFilter != 1)
                {
                    float4 product9 = exp2(-product2) * g_vtAtlas0Params.xyxy
                        * (min(max(g_screen.xxyy * float4(0.00052083336, 0.00052083336, 0.0009259259, 0.0009259259),
                        1.0), 2.5) * float4(1.06, 1.06, 0.138, 0.138) + float4(0.164, 0.164, 0.839, 0.839));

                    product10 = gradientX * product9.xy;
                    product11 = gradientY * product9.zw;
                }
                else
                {
                    globalAMXyz = g_vtAtlas0Texture.SampleLevel(g_vtAtlasSampler_shared, sum8,
                        min(1.0 - factor + max(sum3 - value3 * 16.0, 0.0), 1.0)).xyz;
                }

                if (VtColorPassFilter != 1)
                {
                    globalAMXyz = lerp(tex2Dgrad(g_vtAtlasSamplerShiftSampler, sum8, product10, product11).xyz,
                        g_vtAtlas0Texture.SampleGrad(g_vtAtlasSampler_shared, sum8, product10, product11).xyz, factor);
                }
            }

            bool3 condition2 = globalAMXyz == float3(1.0, 0.0, 1.0);

            if (condition2.z && condition2.y && condition2.x)
            {
                globalAMXyz = tex2Dlod(g_albedoSampler, float4(float2(sum.x, 1.0 - sum.y), 0.0, g_globalAMMip)).xyz;
            }
        }

        if (VtColorPassFilter == 1 && !VtUseSlowAndFastCaches)
        {
            float4 vtAtlas0TextureSample = tex2Dlod(g_vtAtlasSampler,
                float4(value5, 0.0, min(1.0 - factor + max(sum3 - value3 * 16.0, 0.0), 1.0)));
            bool3 condition4 = vtAtlas0TextureSample.xyz == float3(1.0, 0.0, 1.0);

            if (condition4.z && condition4.y && condition4.x)
            {
                globalAMXyz = tex2Dlod(g_albedoSampler, float4(float2(sum.x, 1.0 - sum.y), 0.0, g_globalAMMip)).xyz;
            }
            else
            {
                globalAMXyz = vtAtlas0TextureSample.xyz;
            }
        }
    }
    else
    {
        globalAMXyz = tex2Dlod(g_albedoSampler, float4(float2(sum.x, sum4), 0.0, g_globalAMMip)).xyz;
    }

    output.sv_target0 = float4(tintMapSample.w
        * ((lerp(globalAMXyz, tintMapSample.xyz, input.texcoord3) - 1.0) * input.texcoord2) + 1.0, 1.0);

    return output;
}

technique ENVIRONMENTAL_TINT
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
        PixelShader = compile ps_4_0 fxo_entry1(g_vtColorPassFilter, g_vtIsReady, g_vtSingleIndirectionTex, g_vtUseSlowAndFastCaches);
    }
}

