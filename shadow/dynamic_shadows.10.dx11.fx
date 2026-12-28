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

struct OpaqueCascadeData
{
    float4x4 textureMat;
    float4 packedData1;
    float4 packedData2;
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
float4 g_cloudsShadowParams < bool exposed = true; > = float4(1.0, 0.0, 0.0, 0.0);
float4x4 g_cloudsShadowProjMat0 < bool exposed = true; >;
float4x4 g_cloudsShadowProjMat1 < bool exposed = true; >;
float4x4 g_lightViewSpace;
float4x4 g_lightViewProject;
float4 g_kernelSize;
float4 g_cameraPosLS;
float4 g_lightDir;
OpaqueCascadeData g_cascadeData[4];
float4 g_cascadeParams[4];
float4 g_cascadeBounds[4];
float4 g_normalBiasDistances;
float4 g_normalBiasValues;
float g_normalBiasDetailedAreaValue;
float g_shadowMapMinSideInv;
float4 g_shadowedAreaHalfSizeAndBlendBorder;
float4 g_shadowedAreaCenterLS;
float4 g_detailedAreaCenterAndRadiusWS;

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
selection bool g_lowQuality = false : [true, false];
selection bool g_sparseShadows = false : [true, false];
selection int g_numCascades = 3 : [2, 3, 4];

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
Texture2D g_cloudsShadowMap0 < bool exposed = true; >;
Texture2D g_cloudsShadowMap1 < bool exposed = true; >;
Texture2D g_depthAtlas;
Texture2D g_readableDepth;

SamplerComparisonState SS_DEPTH_ATLAS_shared {
        AddressU = BORDER;
        AddressV = BORDER;
        AddressW = BORDER;
        MinFilter = LINEAR;
        MagFilter = LINEAR;
        MipFilter = POINT;
        MaxAnisotropy = 1;
        MipLODBias = 0.0;
        ComparisonFunc = LESS;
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

struct VS_OUTPUT_1
{
    float4 sv_position0 : SV_Position0;
};

struct VS_INPUT
{
    float4 position0 : POSITION0;
    float2 texcoord0 : TEXCOORD0;
};

struct VS_INPUT_1
{
    float4 position0 : POSITION0;
    uint normal0 : NORMAL0;
    uint sv_instanceid0 : SV_InstanceID0;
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

PS_OUTPUT fxo_entry1(VS_OUTPUT input, uniform bool LowQuality, uniform int NumCascades, uniform bool SparseShadows)
{
    PS_OUTPUT output;
    float4 hierarchicalZMapSample = tex2Dlod(g_hierarchicalZMapSampler,
        float4(saturate(input.texcoord1) * g_DRRParams.xy, 0.0, 0.0));
    float product = hierarchicalZMapSample.x * g_farPlane.x;
    float3 product1 = product * input.texcoord0;
    float3 sum = input.texcoord0 * product + g_cameraPos.xyz;
    float3 gradientX = ddx(product1);
    float3 gradientY = ddy(product1);
    float product2 = product * g_shadowMapMinSideInv;
    float3 sum1 = g_cascadeData[0].packedData2.xyz - g_cascadeData[0].packedData1.w;
    float3 sum3 = g_cascadeData[1].packedData2.xyz - g_cascadeData[1].packedData1.w;

    output.sv_target0.yz = 0.0;

    float factor;
    float3 transformed, factor1;

    if (!LowQuality)
    {
        bool3 condition = product < g_normalBiasDistances.xyz;
        bool condition1 = condition.z || condition.y || condition.x;
        float2 value = condition1
            ? (condition.x ? g_normalBiasValues.x : condition.y ? g_normalBiasValues.xy : g_normalBiasValues.yz)
            : g_normalBiasValues.zw;
        float2 value1 = condition1
            ? (condition.x ? float2(0.0, g_normalBiasDistances.x) : condition.y ? g_normalBiasDistances.xy
            : g_normalBiasDistances.yz) : g_normalBiasDistances.zw;
        float product3 = hierarchicalZMapSample.x * g_farPlane.x;
        float value2 = min(lerp(value.x, value.y, saturate((product3 - value1.x) / (value1.y - value1.x))), product2);

        product2 = lerp(value2, max(value2, product2 * 0.5), saturate((product3 - 200.0) * 0.005));
        transformed = mul(float4(sum, 1.0), g_lightViewSpace).xyz;

        if (NumCascades == 2)
        {
            float3 sum2 = g_cascadeData[1].packedData2.xyz
                - min(min(g_cascadeData[1].packedData2.y, g_cascadeData[1].packedData2.x),
                g_cascadeData[1].packedData2.z) * 0.5;

            factor1 = saturate((abs(transformed - g_cascadeData[1].packedData1.xyz) - sum2)
                / (g_cascadeData[1].packedData2.xyz - sum2));
        }
    }
    else
    {
        factor = saturate(dot(length(sum - g_detailedAreaCenterAndRadiusWS.xyz).xx,
            (1.0 / g_detailedAreaCenterAndRadiusWS.w).xx) - 1.0);
    }

    float3 factor2;

    if (!LowQuality && NumCascades == 3)
    {
        float3 sum4 = g_cascadeData[2].packedData2.xyz
            - min(min(g_cascadeData[2].packedData2.y, g_cascadeData[2].packedData2.x), g_cascadeData[2].packedData2.z)
            * 0.5;

        factor2 = saturate((abs(transformed - g_cascadeData[2].packedData1.xyz) - sum4)
            / (g_cascadeData[2].packedData2.xyz - sum4));
    }

    float value3;
    float3 sum5, factor3;

    if (NumCascades != 2)
    {
        sum5 = g_cascadeData[2].packedData2.xyz - g_cascadeData[2].packedData1.w;

        if (!LowQuality && NumCascades == 4)
        {
            float3 sum6 = g_cascadeData[3].packedData2.xyz
                - min(min(g_cascadeData[3].packedData2.y, g_cascadeData[3].packedData2.x),
                g_cascadeData[3].packedData2.z) * 0.5;

            factor3 = saturate((abs(transformed - g_cascadeData[3].packedData1.xyz) - sum6)
                / (g_cascadeData[3].packedData2.xyz - sum6));
        }
    }
    else if (!LowQuality)
    {
        value3 = max(factor1.z, max(factor1.y, factor1.x));
    }

    float value4;

    if (!LowQuality)
    {
        if (NumCascades == 3)
        {
            value3 = max(factor2.z, max(factor2.y, factor2.x));
        }
        else if (NumCascades == 4)
        {
            value3 = max(factor3.z, max(factor3.y, factor3.x));
        }
    }
    else
    {
        value4 = lerp(g_normalBiasDetailedAreaValue, product * g_shadowMapMinSideInv, factor * factor);
    }

    if (!LowQuality)
    {
        value4 = lerp(g_normalBiasDetailedAreaValue, product2, value3);
    }

    float3 sum7 = normalize(gradientX.yzx * gradientY.zxy - gradientY.yzx * gradientX.zxy)
        * (0.0 >= g_normalBiasDetailedAreaValue ? product2 : value4) + sum;
    float3 transformed1 = mul(float4(sum7, 1.0), g_lightViewSpace).xyz;
    float3 sum8 = transformed1 - g_cascadeData[0].packedData1.xyz;
    bool3 condition2 = 0.0 < g_cascadeData[0].packedData2.xyz - abs(sum8);
    bool condition3 = condition2.z && condition2.y && condition2.x;
    float3 factor4 = saturate((abs(sum8) - sum1) / (g_cascadeData[0].packedData2.xyz - sum1));
    float value5 = product < g_cascadeData[0].packedData2.w ? 0.0 : max(factor4.z, max(factor4.y, factor4.x));
    float3 sum9 = transformed1 - g_cascadeData[1].packedData1.xyz;
    bool3 condition4 = 0.0 < g_cascadeData[1].packedData2.xyz - abs(sum9);
    bool condition5 = condition4.z && condition4.y && condition4.x;
    float3 factor5 = saturate((abs(sum9) - sum3) / (g_cascadeData[1].packedData2.xyz - sum3));
    float value6 = product < g_cascadeData[1].packedData2.w ? 0.0 : max(factor5.z, max(factor5.y, factor5.x));
    int value7 = condition5 ? 1 : !condition3 ? -1 : 0;
    int value8 = condition5 ? (0.0 < value6 ? (!condition3 ? -1 : 0) : 1) : (condition3 ? 0.0 < value5 : true) ? -1 : 0;
    float value9 = condition5 ? value6 : condition3 ? value5 : 0.0;
    float value30, value43, value29, value42;

    if (NumCascades != 2)
    {
        float3 sum10 = transformed1 - g_cascadeData[2].packedData1.xyz;
        bool3 condition6 = 0.0 < g_cascadeData[2].packedData2.xyz - abs(sum10);
        bool condition7 = condition6.z && condition6.y && condition6.x;
        float3 factor6 = saturate((abs(sum10) - sum5) / (g_cascadeData[2].packedData2.xyz - sum5));
        float value10 = product < g_cascadeData[2].packedData2.w ? 0.0 : max(factor6.z, max(factor6.y, factor6.x));
        int value11 = condition7 ? 2 : value7;
        int value12 = condition7 ? (0.0 < value10 ? value7 : 2) : value8;
        float value13 = condition7 ? value10 : value9;

        if (NumCascades == 4)
        {
            float3 sum11 = transformed1 - g_cascadeData[3].packedData1.xyz;
            bool3 condition8 = 0.0 < g_cascadeData[3].packedData2.xyz - abs(sum11);
            bool condition9 = condition8.z && condition8.y && condition8.x;
            float3 sum12 = g_cascadeData[3].packedData2.xyz - g_cascadeData[3].packedData1.w;
            float3 factor7 = saturate((abs(sum11) - sum12) / (g_cascadeData[3].packedData2.xyz - sum12));
            float value14 = product < g_cascadeData[3].packedData2.w ? 0.0 : max(factor7.z, max(factor7.y, factor7.x));
            int value15 = condition9 ? 3 : value11;
            int value16 = condition9 ? (0.0 < value14 ? value11 : 3) : value12;
            float value17 = condition9 ? value14 : value13;
            bool condition10 = value16 >= 0;

            if (value15 < 0)
            {
                value30 = 1.0;
                value29 = 0.0;
            }
            else
            {
                float factor8 = saturate((product / g_cameraPosLS.w - 0.85) * 6.666668);
                int value18 = min(max(value15, 0), 3);
                int value19 = condition10 ? min(max(value16, 0), 3) : value18;
                float value20 = condition10 ? value17 : 0.0;
                uint2 value21 = uint2(input.sv_position0.xy);
                int value22 = frac(frac(dot(float2(value21), float2(0.06711056, 0.00583715))) * 52.982918) < value20
                    ? value19 : value18;
                float3 sum13 = sum7.z * g_cascadeData[value22].textureMat[2].xyz
                    + (sum7.x * g_cascadeData[value22].textureMat[0].xyz + sum7.y
                    * g_cascadeData[value22].textureMat[1].xyz) + g_cascadeData[value22].textureMat[3].xyz;
                float sum15 = g_kernelSize.y * (LowQuality ? -0.6 : 1.2) + sum13.y;
                float2 sum14 = g_kernelSize.x * (LowQuality ? float2(-0.6, 0.6) : float2(-1.2, 0.84)) + sum13.x;
                float sum16 = g_kernelSize.y * 0.0 + sum13.y;
                float value23;

                if (!LowQuality)
                {
                    value23 = sum16;
                }
                else
                {
                    value23 = sum15;
                }

                float depthAtlasSample2 = g_depthAtlas.SampleCmpLevelZero(SS_DEPTH_ATLAS_shared,
                    float2(sum14.x, value23), sum13.z);
                float sum19 = g_kernelSize.x * 0.0 + sum13.x;
                float sum20 = g_kernelSize.y * (LowQuality ? 0.6 : 0.84) + sum13.y;
                float value24, value25;

                if (!LowQuality)
                {
                    value24 = sum20;
                }
                else
                {
                    value24 = sum16;
                    value25 = sum20;
                }

                if (!LowQuality)
                {
                    value25 = sum13.y - g_kernelSize.y * 1.2;
                }

                float depthAtlasSample4 = g_depthAtlas.SampleCmpLevelZero(SS_DEPTH_ATLAS_shared,
                    float2(sum14.y, value24), sum13.z);
                float depthAtlasSample7 = g_depthAtlas.SampleCmpLevelZero(SS_DEPTH_ATLAS_shared,
                    float2(sum19, value25), sum13.z);
                float value26, product4, value27;

                if (!LowQuality)
                {
                    float depthAtlasSample = g_depthAtlas.SampleCmpLevelZero(SS_DEPTH_ATLAS_shared, sum13.xy, sum13.z);
                    float sum17 = sum13.y - g_kernelSize.y * 0.84;
                    float depthAtlasSample1 = g_depthAtlas.SampleCmpLevelZero(SS_DEPTH_ATLAS_shared,
                        float2(sum14.y, sum17), sum13.z);
                    float sum18 = depthAtlasSample2 * 0.110858
                        + (depthAtlasSample * 0.120892
                        + g_depthAtlas.SampleCmpLevelZero(SS_DEPTH_ATLAS_shared,
                        float2(g_kernelSize.x * 1.2 + sum13.x, sum16), sum13.z) * 0.110858);
                    float depthAtlasSample3 = g_depthAtlas.SampleCmpLevelZero(SS_DEPTH_ATLAS_shared,
                        float2(sum19, sum15), sum13.z);
                    float sum21 = sum13.x - g_kernelSize.x * 0.84;
                    float depthAtlasSample5 = g_depthAtlas.SampleCmpLevelZero(SS_DEPTH_ATLAS_shared,
                        float2(sum21, sum20), sum13.z);
                    float depthAtlasSample6 = g_depthAtlas.SampleCmpLevelZero(SS_DEPTH_ATLAS_shared,
                        float2(sum21, sum17), sum13.z);

                    value26 = min(depthAtlasSample1 * 0.11105
                        + (depthAtlasSample6 * 0.11105
                        + (depthAtlasSample5 * 0.11105
                        + (depthAtlasSample4 * 0.11105
                        + (depthAtlasSample7 * 0.110858 + (depthAtlasSample3 * 0.110858 + sum18))))), 1.0);
                }
                else
                {
                    float sum22 = depthAtlasSample7 + (depthAtlasSample4 + depthAtlasSample2);

                    product4 = sum22 * 0.33333334;
                    value27 = sum22 * -0.6666667;
                }

                if (!LowQuality)
                {
                    value27 = value26 * -2.0;
                }

                float sum23 = value27 + 3.0;
                float value28;

                if (LowQuality)
                {
                    value28 = product4 * product4;
                }
                else
                {
                    value28 = value26 * value26;
                }

                value30 = 0.0;
                value29 = 1.0 - (factor8 * factor8 * (3.0 - factor8 * 2.0) * (1.0 - sum23 * value28) + value28 * sum23);
            }
        }
        else
        {
            bool condition11 = value12 >= 0;

            if (value11 < 0)
            {
                value43 = 1.0;
                value42 = 0.0;
            }
            else
            {
                float factor9 = saturate((product / g_cameraPosLS.w - 0.85) * 6.666668);
                int value31 = min(max(value11, 0), 2);
                int value32 = condition11 ? min(max(value12, 0), 2) : value31;
                float value33 = condition11 ? value13 : 0.0;
                uint2 value34 = uint2(input.sv_position0.xy);
                int value35 = frac(frac(dot(float2(value34), float2(0.06711056, 0.00583715))) * 52.982918) < value33
                    ? value32 : value31;
                float3 sum24 = sum7.z * g_cascadeData[value35].textureMat[2].xyz
                    + (sum7.x * g_cascadeData[value35].textureMat[0].xyz + sum7.y
                    * g_cascadeData[value35].textureMat[1].xyz) + g_cascadeData[value35].textureMat[3].xyz;
                float3 sum25 = g_kernelSize.xyx * (LowQuality ? float3(-0.6, -0.6, 0.6) : float3(-1.2, -1.2, 0.84))
                    + sum24.xyx;
                float sum26 = g_kernelSize.y * 0.0 + sum24.y;
                float value36;

                if (!LowQuality)
                {
                    value36 = sum26;
                }
                else
                {
                    value36 = sum25.y;
                }

                float depthAtlasSample10 = g_depthAtlas.SampleCmpLevelZero(SS_DEPTH_ATLAS_shared,
                    float2(sum25.x, value36), sum24.z);
                float sum29 = g_kernelSize.x * 0.0 + sum24.x;
                float sum30 = g_kernelSize.y * (LowQuality ? 0.6 : 0.84) + sum24.y;
                float value37, value38;

                if (!LowQuality)
                {
                    value37 = sum30;
                }
                else
                {
                    value37 = sum26;
                    value38 = sum30;
                }

                if (!LowQuality)
                {
                    value38 = sum25.y;
                }

                float depthAtlasSample12 = g_depthAtlas.SampleCmpLevelZero(SS_DEPTH_ATLAS_shared,
                    float2(sum25.z, value37), sum24.z);
                float depthAtlasSample15 = g_depthAtlas.SampleCmpLevelZero(SS_DEPTH_ATLAS_shared,
                    float2(sum29, value38), sum24.z);
                float value39, product5, value40;

                if (!LowQuality)
                {
                    float depthAtlasSample8 = g_depthAtlas.SampleCmpLevelZero(SS_DEPTH_ATLAS_shared, sum24.xy, sum24.z);
                    float sum27 = sum24.y - g_kernelSize.y * 0.84;
                    float depthAtlasSample9 = g_depthAtlas.SampleCmpLevelZero(SS_DEPTH_ATLAS_shared,
                        float2(sum25.z, sum27), sum24.z);
                    float sum28 = depthAtlasSample10 * 0.110858
                        + (depthAtlasSample8 * 0.120892
                        + g_depthAtlas.SampleCmpLevelZero(SS_DEPTH_ATLAS_shared,
                        float2(g_kernelSize.x * 1.2 + sum24.x, sum26), sum24.z) * 0.110858);
                    float depthAtlasSample11 = g_depthAtlas.SampleCmpLevelZero(SS_DEPTH_ATLAS_shared,
                        float2(sum29, g_kernelSize.y * 1.2 + sum24.y), sum24.z);
                    float sum31 = sum24.x - g_kernelSize.x * 0.84;
                    float depthAtlasSample13 = g_depthAtlas.SampleCmpLevelZero(SS_DEPTH_ATLAS_shared,
                        float2(sum31, sum30), sum24.z);
                    float depthAtlasSample14 = g_depthAtlas.SampleCmpLevelZero(SS_DEPTH_ATLAS_shared,
                        float2(sum31, sum27), sum24.z);

                    value39 = min(depthAtlasSample9 * 0.11105
                        + (depthAtlasSample14 * 0.11105
                        + (depthAtlasSample13 * 0.11105
                        + (depthAtlasSample12 * 0.11105
                        + (depthAtlasSample15 * 0.110858 + (depthAtlasSample11 * 0.110858 + sum28))))), 1.0);
                }
                else
                {
                    float sum32 = depthAtlasSample15 + (depthAtlasSample12 + depthAtlasSample10);

                    product5 = sum32 * 0.33333334;
                    value40 = sum32 * -0.6666667;
                }

                if (!LowQuality)
                {
                    value40 = value39 * -2.0;
                }

                float sum33 = value40 + 3.0;
                float value41;

                if (LowQuality)
                {
                    value41 = product5 * product5;
                }
                else
                {
                    value41 = value39 * value39;
                }

                value43 = 0.0;
                value42 = 1.0 - (factor9 * factor9 * (3.0 - factor9 * 2.0) * (1.0 - sum33 * value41) + value41 * sum33);
            }
        }
    }
    else
    {
        bool condition12 = value8 >= 0;
        float value55, value54;

        if (value7 < 0)
        {
            value55 = 1.0;
            value54 = 0.0;
        }
        else
        {
            float factor10 = saturate((product / g_cameraPosLS.w - 0.85) * 6.666668);
            int value44 = min(max(value7, 0), 1);
            int value45 = condition12 ? min(max(value8, 0), 1) : value44;
            float value46 = condition12 ? value9 : 0.0;
            uint2 value47 = uint2(input.sv_position0.xy);
            int value48 = frac(frac(dot(float2(value47), float2(0.06711056, 0.00583715))) * 52.982918) < value46
                ? value45 : value44;
            float3 sum34 = sum7.z * g_cascadeData[value48].textureMat[2].xyz
                + (sum7.x * g_cascadeData[value48].textureMat[0].xyz + sum7.y
                * g_cascadeData[value48].textureMat[1].xyz) + g_cascadeData[value48].textureMat[3].xyz;
            float3 sum35 = g_kernelSize.xyx * (LowQuality ? float3(-0.6, -0.6, 0.6) : float3(-1.2, -1.2, 0.84))
                + sum34.xyx;
            float sum37 = g_kernelSize.y * 0.0 + sum34.y;
            float value49;

            if (!LowQuality)
            {
                value49 = sum37;
            }
            else
            {
                value49 = sum35.y;
            }

            float depthAtlasSample19 = g_depthAtlas.SampleCmpLevelZero(SS_DEPTH_ATLAS_shared, float2(sum35.x, value49),
                sum34.z);
            float sum39 = g_kernelSize.x * 0.0 + sum34.x;
            float sum40 = g_kernelSize.y * (LowQuality ? 0.6 : -0.84) + sum34.y;
            float value50;

            if (LowQuality)
            {
                value50 = sum40;
            }
            else
            {
                value50 = sum35.y;
            }

            float depthAtlasSample23 = g_depthAtlas.SampleCmpLevelZero(SS_DEPTH_ATLAS_shared, float2(sum39, value50),
                sum34.z);
            float depthAtlasSample18, sum38, depthAtlasSample20, depthAtlasSample21, depthAtlasSample22;

            if (!LowQuality)
            {
                float depthAtlasSample16 = g_depthAtlas.SampleCmpLevelZero(SS_DEPTH_ATLAS_shared, sum34.xy, sum34.z);
                float2 sum36 = g_kernelSize.xy * float2(-0.84, 0.84) + sum34.xy;

                depthAtlasSample18 = g_depthAtlas.SampleCmpLevelZero(SS_DEPTH_ATLAS_shared, sum36, sum34.z);
                sum38 = depthAtlasSample19 * 0.110858
                    + (depthAtlasSample16 * 0.120892
                    + g_depthAtlas.SampleCmpLevelZero(SS_DEPTH_ATLAS_shared,
                    float2(g_kernelSize.x * 1.2 + sum34.x, sum37), sum34.z) * 0.110858);
                depthAtlasSample20 = g_depthAtlas.SampleCmpLevelZero(SS_DEPTH_ATLAS_shared,
                    float2(sum39, g_kernelSize.y * 1.2 + sum34.y), sum34.z);
                depthAtlasSample21 = g_depthAtlas.SampleCmpLevelZero(SS_DEPTH_ATLAS_shared, float2(sum36.x, sum40),
                    sum34.z);
                depthAtlasSample22 = g_depthAtlas.SampleCmpLevelZero(SS_DEPTH_ATLAS_shared, float2(sum35.z, sum40),
                    sum34.z);
                sum37 = sum36.y;
            }

            float depthAtlasSample17 = g_depthAtlas.SampleCmpLevelZero(SS_DEPTH_ATLAS_shared, float2(sum35.z, sum37),
                sum34.z);
            float value51, product6, value52;

            if (!LowQuality)
            {
                value51 = min(depthAtlasSample22 * 0.11105
                    + (depthAtlasSample21 * 0.11105
                    + (depthAtlasSample18 * 0.11105
                    + (depthAtlasSample17 * 0.11105
                    + (depthAtlasSample23 * 0.110858 + (depthAtlasSample20 * 0.110858 + sum38))))), 1.0);
            }
            else
            {
                float sum41 = depthAtlasSample23 + (depthAtlasSample17 + depthAtlasSample19);

                product6 = sum41 * 0.33333334;
                value52 = sum41 * -0.6666667;
            }

            if (!LowQuality)
            {
                value52 = value51 * -2.0;
            }

            float sum42 = value52 + 3.0;
            float value53;

            if (LowQuality)
            {
                value53 = product6 * product6;
            }
            else
            {
                value53 = value51 * value51;
            }

            value55 = 0.0;
            value54 = 1.0 - (factor10 * factor10 * (3.0 - factor10 * 2.0) * (1.0 - sum42 * value53) + value53 * sum42);
        }

        output.sv_target0.xw = float2(value54, value55);
    }

    if (NumCascades == 3)
    {
        output.sv_target0.xw = float2(value42, value43);
    }
    else if (NumCascades == 4)
    {
        output.sv_target0.xw = float2(value29, value30);
    }

    return output;
}

PS_OUTPUT fxo_entry2(VS_OUTPUT input, uniform bool LowQuality, uniform int NumCascades)
{
    PS_OUTPUT output;
    float4 hierarchicalZMapSample = tex2Dlod(g_hierarchicalZMapSampler,
        float4(saturate(input.texcoord1) * g_DRRParams.xy, 0.0, 0.0));
    float product = hierarchicalZMapSample.x * g_farPlane.x;
    float3 sum = input.texcoord0 * product + g_cameraPos.xyz;
    float value = max(g_cameraPosLS.w - g_shadowedAreaHalfSizeAndBlendBorder.w, 0.0);
    float3 transformed = mul(float4(sum, 1.0), g_lightViewSpace).xyz;
    float3 sum1 = g_shadowedAreaHalfSizeAndBlendBorder.xyz - g_shadowedAreaHalfSizeAndBlendBorder.w;
    float3 factor = saturate((abs(transformed - g_shadowedAreaCenterLS.xyz) - sum1)
        * (1.0 / (g_shadowedAreaHalfSizeAndBlendBorder.xyz - sum1)));
    float3 product1 = factor * factor * (3.0 - factor * 2.0);
    float value1 = max(product1.z, max(product1.y, product1.x));
    float sum2 = value1 - (1.0
        - saturate((hierarchicalZMapSample.x * g_farPlane.x - value) / (g_cameraPosLS.w - value))) * value1;

    if (sum2 >= 1.0)
    {
        if (-1 != 0)
        {
            discard;
        }
    }

    float3 sum3 = transformed - g_cascadeData[0].packedData1.xyz;
    bool3 condition = 0.0 < g_cascadeData[0].packedData2.xyz - abs(sum3);
    bool condition1 = condition.z && condition.y && condition.x;
    float3 sum4 = g_cascadeData[0].packedData2.xyz - g_cascadeData[0].packedData1.w;
    float3 factor1 = saturate((abs(sum3) - sum4) / (g_cascadeData[0].packedData2.xyz - sum4));
    float value2 = product < g_cascadeData[0].packedData2.w ? 0.0 : max(factor1.z, max(factor1.y, factor1.x));
    float3 sum5 = transformed - g_cascadeData[1].packedData1.xyz;
    bool3 condition2 = 0.0 < g_cascadeData[1].packedData2.xyz - abs(sum5);
    bool condition3 = condition2.z && condition2.y && condition2.x;
    float3 sum6 = g_cascadeData[1].packedData2.xyz - g_cascadeData[1].packedData1.w;
    float3 factor2 = saturate((abs(sum5) - sum6) / (g_cascadeData[1].packedData2.xyz - sum6));
    float value3 = product < g_cascadeData[1].packedData2.w ? 0.0 : max(factor2.z, max(factor2.y, factor2.x));
    int value4 = condition3 ? 1 : !condition1 ? -1 : 0;
    int value5 = condition3 ? (0.0 < value3 ? (!condition1 ? -1 : 0) : 1) : (condition1 ? 0.0 < value2 : true) ? -1 : 0;
    float value6 = condition3 ? value3 : condition1 ? value2 : 0.0;
    float product2 = frac(dot(float2(uint2(input.sv_position0.xy)), float2(0.06711056, 0.00583715))) * 52.982918;
    int value8;

    if (NumCascades != 2)
    {
        float3 sum7 = transformed - g_cascadeData[2].packedData1.xyz;
        bool3 condition4 = 0.0 < g_cascadeData[2].packedData2.xyz - abs(sum7);
        bool condition5 = condition4.z && condition4.y && condition4.x;
        float3 sum8 = g_cascadeData[2].packedData2.xyz - g_cascadeData[2].packedData1.w;
        float3 factor3 = saturate((abs(sum7) - sum8) / (g_cascadeData[2].packedData2.xyz - sum8));
        float value7 = product < g_cascadeData[2].packedData2.w ? 0.0 : max(factor3.z, max(factor3.y, factor3.x));

        value8 = condition5 ? 2 : value4;
        value5 = condition5 ? (0.0 < value7 ? value4 : 2) : value5;
        value6 = condition5 ? value7 : value6;

        bool condition7;
        float value9;

        if (NumCascades == 4)
        {
            float3 sum9 = transformed - g_cascadeData[3].packedData1.xyz;
            bool3 condition6 = 0.0 < g_cascadeData[3].packedData2.xyz - abs(sum9);

            condition7 = condition6.z && condition6.y && condition6.x;

            float3 sum10 = g_cascadeData[3].packedData2.xyz - g_cascadeData[3].packedData1.w;
            float3 factor4 = saturate((abs(sum9) - sum10) / (g_cascadeData[3].packedData2.xyz - sum10));

            value9 = product < g_cascadeData[3].packedData2.w ? 0.0 : max(factor4.z, max(factor4.y, factor4.x));
            value4 = condition7 ? 3 : value8;
        }
        else
        {
            value4 = value8;
        }

        if (NumCascades == 4)
        {
            value5 = condition7 ? (0.0 < value9 ? value8 : 3) : value5;
            value6 = condition7 ? value9 : value6;
        }
    }

    bool condition8 = value5 >= 0;
    int value10 = min(max(value4, 0), NumCascades == 2 ? 1 : NumCascades == 3 ? 2 : 3);
    int value11 = frac(product2) < (condition8 ? value6 : 0.0)
        ? (condition8 ? min(max(value5, 0), NumCascades == 2 ? 1 : NumCascades == 3 ? 2 : 3) : value10) : value10;
    float3 sum11 = sum.z * g_cascadeData[value11].textureMat[2].xyz
        + (sum.x * g_cascadeData[value11].textureMat[0].xyz + sum.y * g_cascadeData[value11].textureMat[1].xyz)
        + g_cascadeData[value11].textureMat[3].xyz;
    float2 value12;

    if (LowQuality)
    {
        value12 = sum11.xy;
    }
    else
    {
        value12 = g_kernelSize.xy * float2(0.0, 0.6) + sum11.xy;
    }

    float depthAtlasSample = g_depthAtlas.SampleCmpLevelZero(SS_DEPTH_ATLAS_shared, value12, sum11.z);

    if (NumCascades == 2)
    {
        if (value4 < 0)
        {
            discard;
        }
    }
    else if (NumCascades == 3)
    {
        if (value8 < 0)
        {
            discard;
        }
    }
    else if (value4 < 0)
    {
        discard;
    }

    float sum13, value13;

    if (!LowQuality)
    {
        float4 sum12 = g_kernelSize.xyxy * float4(-0.6, -0.6, 0.6, 0.0) + sum11.xyxy;

        sum13 = depthAtlasSample
            + (g_depthAtlas.SampleCmpLevelZero(SS_DEPTH_ATLAS_shared, sum12.zw, sum11.z)
            + g_depthAtlas.SampleCmpLevelZero(SS_DEPTH_ATLAS_shared, sum12.xy, sum11.z));
    }
    else
    {
        value13 = lerp(depthAtlasSample, 1.0, sum2);
    }

    if (!LowQuality)
    {
        value13 = sum2 * (1.0 - sum13 * 0.33333334) + sum13 * 0.33333334;
    }

    output.sv_target0 = float4(1.0 - value13, 0.0, 0.0, 0.0);

    return output;
}

VS_OUTPUT_1 fxo_entry3(VS_INPUT_1 input)
{
    VS_OUTPUT_1 output;
    float sum = float(input.normal0 & 255u) * 0.007874016 - 1.0;
    float sum1 = float(input.normal0 >> 8u & 255u) * 0.007874016 - 1.0;
    float sum2 = float(input.normal0 >> 16u & 255u) * 0.007874016 - 1.0;
    int value = int(input.sv_instanceid0) * g_instancingParams.x + g_instancingParams.y;
    float4 instancingStreamSample = g_instancingStream.Load(value);
    int2 value1 = value + int2(1, 2);
    float4 instancingStreamSample1 = g_instancingStream.Load(value1.x);
    float4 instancingStreamSample2 = g_instancingStream.Load(value1.y);
    bool condition = 0.0 < dot(float3(dot(instancingStreamSample.xyz, float3(sum, sum1, sum2)),
        dot(instancingStreamSample1.xyz, float3(sum, sum1, sum2)),
        dot(instancingStreamSample2.xyz, float3(sum, sum1, sum2))), g_lightDir.xyz);
    float3 product = input.position0.xyz * 100.0;
    float dotProduct = dot(instancingStreamSample1, float4(product, 1.0));
    float dotProduct1 = dot(instancingStreamSample2, float4(product, 1.0));
    float dotProduct2 = dot(instancingStreamSample, float4(product, 1.0));
    float3 product1 = -g_lightDir.xyz * ((dotProduct - g_lightDir.w) / g_lightDir.y);

    output.sv_position0 = mul(float4(float3(condition ? product1.x + dotProduct2 : dotProduct2, condition ? product1.y
        + dotProduct : dotProduct, condition ? product1.z + dotProduct1 : dotProduct1), 1.0), g_jitteredViewProjMat);

    return output;
}

PS_OUTPUT fxo_entry4()
{
    PS_OUTPUT output;

    output.sv_target0 = 0.0;

    return output;
}

technique receive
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
            StencilPass = REPLACE;
            StencilRef = 0;
            StencilMask = (g_sparseShadows) ? 15 : 240;
            StencilWriteMask = 15;
            ColorWriteMask0 = RED | GREEN | ALPHA;
            ColorWriteMask1 = NONE;
            ColorWriteMask2 = NONE;
            ColorWriteMask3 = NONE;
            ColorWriteMask4 = NONE;
            MultisampleEnable = false;
            AlphaToCoverage = false;
        };
        VertexShader = compile vs_4_0 fxo_entry0();
        PixelShader = compile ps_4_0 fxo_entry1(g_lowQuality, g_numCascades, g_sparseShadows);
    }
}

technique receiveTrees
{
    pass Main
    {
        RenderState = RenderState
        {
            BlendEnable = true;
            SrcBlend = SRC_COLOR;
            DestBlend = DEST_COLOR;
            BlendOp = MAX;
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
            StencilMask = 32;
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
        PixelShader = compile ps_4_0 fxo_entry2(g_lowQuality, g_numCascades);
    }
}

technique shadowVolume
{
    pass Pass_0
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
            DepthFunc = GEQUAL;
            CullMode = CW;
            FillMode = SOLID;
            StencilFunc = NOTEQUAL;
            StencilFail = KEEP;
            StencilDepthFail = INCR;
            StencilPass = KEEP;
            StencilRef = 15;
            StencilMask = 15;
            StencilWriteMask = 15;
            ColorWriteMask0 = NONE;
            ColorWriteMask1 = NONE;
            ColorWriteMask2 = NONE;
            ColorWriteMask3 = NONE;
            ColorWriteMask4 = NONE;
            MultisampleEnable = false;
            AlphaToCoverage = false;
        };
        VertexShader = compile vs_4_0 fxo_entry3();
        PixelShader = compile ps_4_0 fxo_entry4();
    }
    pass Pass_1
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
            DepthFunc = GEQUAL;
            CullMode = CCW;
            FillMode = SOLID;
            StencilFunc = NOTEQUAL;
            StencilFail = KEEP;
            StencilDepthFail = DECR;
            StencilPass = KEEP;
            StencilRef = 15;
            StencilMask = 15;
            StencilWriteMask = 15;
            ColorWriteMask0 = NONE;
            ColorWriteMask1 = NONE;
            ColorWriteMask2 = NONE;
            ColorWriteMask3 = NONE;
            ColorWriteMask4 = NONE;
            MultisampleEnable = false;
            AlphaToCoverage = false;
        };
        VertexShader = compile vs_4_0 fxo_entry3();
        PixelShader = compile ps_4_0 fxo_entry4();
    }
}

