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

struct VolumetricCascadeData
{
    float4x4 textureMat;
    float4 obbCenterLS;
    float4 obbRotLS;
    float4 obbHalfSizeLS;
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
float4 g_cameraPosLS;
VolumetricCascadeData g_cascadeData[4];
float4 g_cascadeWorldSpaceData[40];
float g_shadowDistance;
OpaqueCascadeData g_csmCascadeData[4];
float4x4 g_csmInvTextureMat[4];
float4 g_csmCameraPosLS;
float4x4 g_csmLightViewSpace;
uint g_fillCascadeIdx;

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
selection int g_csmNumCascades = 3 : [2, 3, 4];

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
Texture2D g_densityMap;
Texture2D g_depthAtlas;
Texture2D g_csmDepthAtlasTexture;

sampler g_asmDepthAtlasSamplerPointSampler = sampler_state
{
    Texture = g_asmDepthAtlasTexture;
    SamplerState = SamplerState {
        AddressU = BORDER;
        AddressV = BORDER;
        AddressW = BORDER;
        MinFilter = POINT;
        MagFilter = POINT;
        MipFilter = POINT;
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

sampler g_csmDepthAtlasSampler = sampler_state
{
    Texture = g_csmDepthAtlasTexture;
    SamplerState = SamplerState {
        AddressU = BORDER;
        AddressV = BORDER;
        AddressW = BORDER;
        MinFilter = POINT;
        MagFilter = POINT;
        MipFilter = POINT;
        MaxAnisotropy = 1;
        MipLODBias = 0.0;
    };
};

sampler g_densitySampler = sampler_state
{
    Texture = g_densityMap;
    SamplerState = SamplerState {
        AddressU = BORDER;
        AddressV = BORDER;
        AddressW = BORDER;
        MinFilter = LINEAR;
        MagFilter = LINEAR;
        MipFilter = LINEAR;
        MaxAnisotropy = 1;
        MipLODBias = 0.0;
    };
};

sampler g_depthAtlasSampler = sampler_state
{
    Texture = g_depthAtlas;
    SamplerState = SamplerState {
        AddressU = BORDER;
        AddressV = BORDER;
        AddressW = BORDER;
        MinFilter = LINEAR;
        MagFilter = LINEAR;
        MipFilter = LINEAR;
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

struct VS_OUTPUT
{
    float4 sv_position0 : SV_Position0;
    float3 texcoord0 : TEXCOORD0;
    float2 texcoord1 : TEXCOORD1;
};

struct PS_OUTPUT
{
    float sv_depth0 : SV_Depth0;
};

struct PS_OUTPUT_1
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

PS_OUTPUT fxo_entry1(VS_OUTPUT input, uniform int CsmNumCascades)
{
    PS_OUTPUT output;
    uint value = g_fillCascadeIdx * 10u;
    uint value1 = value + 4u;
    uint value2 = value + 3u;
    float3 sum = g_cascadeWorldSpaceData[value + 5u].xyz
        * (input.texcoord1.y * 0.5 + float(uint(1 - int(g_fillCascadeIdx))) * 0.5)
        + (g_cascadeWorldSpaceData[value1].xyz * input.texcoord1.x + g_cascadeWorldSpaceData[value2].xyz);
    float2 transformed = mul(float4(sum, 1.0), g_asmDistantIndexTexMat).xy;
    float4 asmDistantIndexTextureSample = tex2Dlod(g_asmDistantIndexSampler, float4(transformed, 0.0, 0.0));
    float value4;

    if (asmDistantIndexTextureSample.w != 0.0)
    {
        float2 transformed1 = mul(float4(sum, 1.0), g_asmIndexTexMat).xy;
        float4 asmIndexTextureSample = tex2Dlod(g_asmIndexSampler, float4(transformed1, 0.0, 0.0));
        float3 value3;

        if (asmIndexTextureSample.w == 0.0)
        {
            value3 = mul(float4(float3(transformed,
                tex2Dlod(g_asmDepthAtlasSamplerPointSampler,
                float4(floor(abs(asmDistantIndexTextureSample.w)) * g_asmParams.xy * transformed
                + asmDistantIndexTextureSample.xy, 0.0, 0.0)).x - asmDistantIndexTextureSample.z), 1.0),
                g_asmInvDistantIndexTexMat).xyz;
        }
        else
        {
            value3 = mul(float4(float3(transformed1,
                tex2Dlod(g_asmDepthAtlasSamplerPointSampler,
                float4(floor(abs(asmIndexTextureSample.w)) * g_asmParams.xy * transformed1 + asmIndexTextureSample.xy,
                0.0, 0.0)).x - asmIndexTextureSample.z), 1.0), g_asmInvIndexTexMat).xyz;
        }

        value4 = mul(float4(value3, 1.0), g_viewProjMat).z;
    }
    else
    {
        value4 = 1.0;
    }

    float2 transformed2 = mul(float4(sum, 1.0), g_csmLightViewSpace).xy;
    bool2 condition = 0.0 < g_csmCascadeData[0].packedData2.xy - abs(transformed2 - g_csmCascadeData[0].packedData1.xy);
    bool2 condition1 = 0.0 < g_csmCascadeData[1].packedData2.xy
        - abs(transformed2 - g_csmCascadeData[1].packedData1.xy);
    int value5 = condition1.y && condition1.x ? 1 : !(condition.y && condition.x) ? -1 : 0;
    float value10;

    if (CsmNumCascades != 2)
    {
        bool2 condition2 = 0.0 < g_csmCascadeData[2].packedData2.xy
            - abs(transformed2 - g_csmCascadeData[2].packedData1.xy);
        int value6 = condition2.y && condition2.x ? 2 : value5;

        if (CsmNumCascades == 4)
        {
            bool2 condition3 = 0.0 < g_csmCascadeData[3].packedData2.xy
                - abs(transformed2 - g_csmCascadeData[3].packedData1.xy);
            int value7 = condition3.y && condition3.x ? 3 : value6;

            if (value7 >= 0)
            {
                int value8 = min(max(value7, 0), 3);
                float2 transformed3 = mul(float4(sum, 1.0), g_csmCascadeData[0].textureMat).xy;
                float2 transformed4 = mul(float4(sum, 1.0), g_csmCascadeData[1].textureMat).xy;
                float2 transformed5 = mul(float4(sum, 1.0), g_csmCascadeData[2].textureMat).xy;
                float2 value9 = value8 == 0 ? transformed3 : value8 == 1 ? transformed4 : value8 == 2 ? transformed5
                    : mul(float4(sum, 1.0), g_csmCascadeData[3].textureMat).xy;
                float4 csmDepthAtlasTextureSample = tex2Dlod(g_csmDepthAtlasSampler, float4(value9, 0.0, 0.0));

                value10 = csmDepthAtlasTextureSample.x < 1.0
                    ? mul(float4(csmDepthAtlasTextureSample.x * g_csmInvTextureMat[value8][2].xyz
                    + (value9.x * g_csmInvTextureMat[value8][0].xyz + value9.y * g_csmInvTextureMat[value8][1].xyz)
                    + g_csmInvTextureMat[value8][3].xyz, 1.0), g_viewProjMat).z : 1.0;
            }
            else
            {
                value10 = 1.0;
            }
        }
        else if (value6 >= 0)
        {
            int value11 = min(max(value6, 0), 2);
            float2 value12 = value11 == 0 ? mul(float4(sum, 1.0), g_csmCascadeData[0].textureMat).xy : value11 == 1
                ? mul(float4(sum, 1.0), g_csmCascadeData[1].textureMat).xy
                : mul(float4(sum, 1.0), g_csmCascadeData[2].textureMat).xy;
            float4 csmDepthAtlasTextureSample1 = tex2Dlod(g_csmDepthAtlasSampler, float4(value12, 0.0, 0.0));

            value10 = csmDepthAtlasTextureSample1.x < 1.0
                ? mul(float4(csmDepthAtlasTextureSample1.x * g_csmInvTextureMat[value11][2].xyz
                + (value12.x * g_csmInvTextureMat[value11][0].xyz + value12.y * g_csmInvTextureMat[value11][1].xyz)
                + g_csmInvTextureMat[value11][3].xyz, 1.0), g_viewProjMat).z : 1.0;
        }
        else
        {
            value10 = 1.0;
        }
    }
    else if (value5 >= 0)
    {
        int value13 = min(max(value5, 0), 1);
        float2 value14 = value13 == 0 ? mul(float4(sum, 1.0), g_csmCascadeData[0].textureMat).xy
            : mul(float4(sum, 1.0), g_csmCascadeData[1].textureMat).xy;
        float4 csmDepthAtlasTextureSample2 = tex2Dlod(g_csmDepthAtlasSampler, float4(value14, 0.0, 0.0));

        value10 = csmDepthAtlasTextureSample2.x < 1.0
            ? mul(float4(csmDepthAtlasTextureSample2.x * g_csmInvTextureMat[value13][2].xyz
            + (value14.x * g_csmInvTextureMat[value13][0].xyz + value14.y * g_csmInvTextureMat[value13][1].xyz)
            + g_csmInvTextureMat[value13][3].xyz, 1.0), g_viewProjMat).z : 1.0;
    }
    else
    {
        value10 = 1.0;
    }

    output.sv_depth0 = min(value10, value4);

    return output;
}

PS_OUTPUT_1 fxo_entry2(VS_OUTPUT input)
{
    PS_OUTPUT_1 output;
    float4 hierarchicalZMapSample = tex2Dlod(g_hierarchicalZMapSampler,
        float4(saturate(input.texcoord1) * g_DRRParams.xy, 0.0, 0.0));
    float4 transformed = mul(float4(float3(input.texcoord1 - g_TAAParams.xy, 1.0 / hierarchicalZMapSample.x), 1.0),
        g_worldReconstructionMat);
    float3 ratio = transformed.xyz / transformed.w;
    float3 transformed1 = mul(float4(ratio, 1.0), g_lightViewSpace).xyz;
    float3 sum = transformed1 - g_cascadeData[0].obbCenterLS.xyz;
    float4 product = sum.xyxy * g_cascadeData[0].obbRotLS;
    bool2 condition = 0.0 < g_cascadeData[0].obbHalfSizeLS.xy - abs(product.yw + product.xz);
    bool condition1 = 0.0 < g_cascadeData[0].obbHalfSizeLS.z - abs(sum.z);
    float3 sum1 = transformed1 - g_cascadeData[1].obbCenterLS.xyz;
    float4 product1 = sum1.xyxy * g_cascadeData[1].obbRotLS;
    bool2 condition2 = 0.0 < g_cascadeData[1].obbHalfSizeLS.xy - abs(product1.yw + product1.xz);
    int value = 0.0 < g_cascadeData[1].obbHalfSizeLS.z - abs(sum1.z) && condition2.y && condition2.x ? 1
        : !(condition1 && condition.y && condition.x) ? -1 : 0;

    if (value < 0)
    {
        discard;
    }

    float3 value1 = min(max(value, 0), 1) == 0 ? mul(float4(ratio, 1.0), g_cascadeData[0].textureMat).xyz
        : mul(float4(ratio, 1.0), g_cascadeData[1].textureMat).xyz;
    float4 depthAtlasSample = tex2Dlod(g_depthAtlasSampler, float4(value1.xy, 0.0, 0.0));
    bool condition3 = value1.z < depthAtlasSample.x;
    float4 densityMapSample = tex2Dlod(g_densitySampler, float4(value1.xy, 0.0, 0.0));
    float blended = lerp(densityMapSample.x, densityMapSample.y,
        saturate(saturate(value1.z - depthAtlasSample.x) * (g_cascadeData[0].obbHalfSizeLS.z * 2.0) - 1.0));
    float2 product2 = g_shadowDistance * float2(0.9, 0.100000024);

    output.sv_target0 = float4((1.0 - saturate((hierarchicalZMapSample.x * g_farPlane.x - product2.x) / product2.y))
        * blended * (condition3 ? 0.0 : 1.0), 0.0, 0.0, 0.0);

    return output;
}

technique FillZ
{
    pass P0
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
            DepthFunc = ALWAYS;
            CullMode = CCW;
            FillMode = SOLID;
            StencilFunc = DISABLE;
            StencilFail = KEEP;
            StencilDepthFail = KEEP;
            StencilPass = KEEP;
            StencilRef = 0;
            StencilMask = 0;
            StencilWriteMask = 0;
            ColorWriteMask0 = NONE;
            ColorWriteMask1 = NONE;
            ColorWriteMask2 = NONE;
            ColorWriteMask3 = NONE;
            ColorWriteMask4 = NONE;
            MultisampleEnable = false;
            AlphaToCoverage = false;
        };
        VertexShader = compile vs_4_0 fxo_entry0();
        PixelShader = compile ps_4_0 fxo_entry1(g_csmNumCascades);
    }
}

technique receive
{
    pass P0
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
        PixelShader = compile ps_4_0 fxo_entry2();
    }
}

