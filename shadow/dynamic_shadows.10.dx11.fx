// Decompiled by fxopack.

struct FogParams
{
    float4 m_densityHeightFalloffDistance;
    float4 m_colorEdgeFog;
    float4 m_scatterColorSunExp;
    float4 m_outerBB;
    float4 m_innerBB;
    float4 m_scatterStartEnabled;
};

struct VFogParams
{
    float fogStart;
    float fogDistance;
    uint fogTextureDepth;
    uint fogEnabled;
    float curveCConst;
    float curvePConst;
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
    float4 m_ambientTint;
    float3 m_dir;
};

struct VisibilityTunnelParams
{
    float workingDistance;
    float screenSpaceFactor;
    float nearConeRadius;
    float farConeRadius;
    float opacityPower;
    float maxAspectRatio;
    float minimumFade;
    int enabled;
};

struct AtlasDesc
{
    float4 bound;
    float4 grid;
    float4 tex;
};

struct SimplifiedDeferredParams
{
    float terrainBakedShadowFactor;
    float bakedAOToShadowsMult;
    float bakedAOPower;
    float vegetationMetallicMult;
    float transmissionMult;
    float simplifiedRenderer;
    float waterReflectionAttenuation;
};

struct PointLight
{
    float4 position;
    float4 colour;
    float4 lightmaskParams;
};

struct SpotLight
{
    float4 position;
    float4 colour;
    float4 attenuation;
    float4 orientation;
    float4 lightmaskParams;
};

shared ubuffer PerFrame
{
    float g_sunVisibility : SunVisibility;
    int g_lightingQuality : LightingQuality;
    bool g_writeGBufferVelocityBranch : WriteGBufferVelocityBranch;
    bool g_decalsBufferEnable : DecalsBufferEnable;
    float4 g_textureQuality : TextureQuality;
    float4 g_time : Time;
    float4 g_TAAParams : TAAParams;
    float4x4 g_reprojectionMat : ReprojectionMat;
    float4 g_DRRParams : DRRParams;
    float4 g_localFogForwardParams : LocalFogForwardParams;
    float4 g_localFogForwardEnable : LocalFogForwardEnable;
    FogParams g_fogParams : FogParams;
    VFogParams g_volumetricFogParams : VolumetricFogParams;
    WindParamsPack g_windParams : WindParams;
    float4 g_HDRParams : HDRParams = float4(0.0, 1.0, 1.0, 1.0);
    float4 g_envLumMultipliers : EnvLumMultipliers = float4(1.0, 1.0, 1.0, 1.0);
    float4 g_gammaCorrection : GammaCorrection = float4(1.0, 1.0, 0.0, 0.0);
    float4 g_shadowBlendParams : ShadowBlendParams;
    float4 g_asmParams : AsmParams;
    float4 g_specularParams : SpecularParams;
    float4 g_PMREMMipsNumber : PMREMMipsNumber;
    float4 g_flakesParams : FlakesParams;
    float4 g_SSRparams : SSRparams;
    float4x4 g_SSAOParams : SSAOParams;
    SunLight g_sunLight : SunLight;
    float4 g_particlesParams : ParticlesParams;
    float g_maxDetailDistance : MaxDetailDistance;
    VisibilityTunnelParams g_visTunnelParticlesParams : VisibilityTunnelParticlesParams;
    VisibilityTunnelParams g_visTunnelObjectsParams : VisibilityTunnelObjectsParams;
    float4 g_shGridSize : SHGridSize;
    float g_shGridFade : SHGridFade;
    float4 g_sh9[7] : REM_SH9;
    float4 g_remSHParams : REM_SH_PARAMS;
    float4 g_envDirtColor : DirtColor;
    float4x4 g_forceFieldMatrix : ForceFieldMatrix;
    float4x4 g_forceFieldPrevMatrix : ForceFieldPrevMatrix;
    AtlasDesc g_atlasDescHM : TerrainAtlasDescHM;
    float4 g_worldXZBounds : WorldXZBounds;
    float4 g_clusterShadingParams : ClusterShadingParams;
    SimplifiedDeferredParams g_simplifiedDeferredParams : SimplifiedDeferredParams;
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
    float4 g_lastCameraPos : LastCameraPos;
    float4 g_lodCameraPos : LodCameraPos;
    float3 g_cameraDir : CameraDir;
    float4 g_farNearPlane : FarNearPlanes;
    float4 g_farPlane : FarPlane;
    float4 g_shadowAlgoParams : ShadowAlgoParams;
    float4 g_clipPlane : ClipPlane;
    bool g_clipPlaneEnable : ClipPlaneEnable;
};

ubuffer PerObject
{
    PointLight g_globalOmniLights[128] : GlobalOmniLights;
    SpotLight g_globalSpotLights[128] : GlobalSpotLights;
};

// --- loose global constants ($Globals) ---
float2 g_FSQuadTCAdjust;
float4x4 g_lightViewSpace;
float4 g_kernelSize;
float4 g_penumbraParams;
float4 g_cameraPosLS;
float4 g_lightDir;
float4 g_cascadeData[35];
float4 g_cascadeParams[5];
float4 g_cascadeBounds[5];

// --- selection variables ($Selection) ---
shared selection bool g_reverseDepthEnable : ReverseDepthEnabled = false : [true, false];
shared selection bool g_writeGBufferVelocity : WriteGBufferVelocity = false : [true, false];
shared selection TexFilterType g_mipFilter : MipFilter = LINEAR : [LINEAR, POINT, NONE];
shared selection TexFilterType g_minMagFilter : MinMagFilter = LINEAR : [ANISOTROPIC, LINEAR, POINT];
shared selection int g_maxAnisotropy : MaxAnisotropy = 1 : [16, 8, 4, 2, 1];
shared selection int g_mipMapLodBias : MipMapLodBias = 0 : [0, 1, 2];
shared selection StateColorMask g_shadowColorWriteMask : ShadowColorWriteMask = ALL : [ALL, NONE];
shared selection bool g_useSlopeScaledDepthBias : UseSlopeScaledDepthBias = false : [true, false];
shared selection bool g_useWireFrame : UseWireFrame = false : [true, false];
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
selection int texAddressMode < bool exposed = true; string name = "Texture Address Mode"; string desc = "D3D Texture Address Mode"; string groupName = "Material Settings.Shading"; string control = "ComboBox"; string values = "('Wrap', 1);
('Mirror', 2);
('Clamp', 3);"; > = 1 : [1, 2, 3];
selection bool g_usePCSS = false : [true, false];
selection bool g_lowQuality = false : [true, false];
selection bool g_intercascadeBlending = true : [true, false];
selection bool g_useThreeCascades = false : [true, false];
selection int g_numCascades = 2 : [2];

shared Texture2D g_GBufferChannel0 : GBufferChannel0;
shared Texture2D g_GBufferChannel1 : GBufferChannel1;
shared Texture2D g_GBufferChannel2 : GBufferChannel2;
shared Texture2D g_GBufferChannel3 : GBufferChannel3;
shared Texture2D g_GBufferChannel4 : GBufferChannel4;
shared Texture2D g_PMREM : PMREM;
shared Texture2D g_EnvBRDFLut : EnvBRDFLut;
shared Texture2D g_normalsGGXRough : NormalsGGXRough;
shared Texture2D g_hierarchicalZMap : HierarchicalZMap;
shared Texture2D g_staticDirtNormalMap : StaticDirtNormal;
shared Texture2D g_hammersleyLUT : HammersleyLUT;
shared Texture2D g_noiseMap : NoiseMap;
shared Texture2D g_bitwiseLUTMap : BitwiseLUTMap;
shared Texture2D g_speedTreeMaterialsMap : SpeedTreeMaterials;
shared Texture2D g_speedTreePropertyAtlas : SpeedTreeProperties;
shared Texture2D g_ssShadowMap : ShadowScreenSpaceMap;
shared Texture2D g_depthBasedEffectsTexture : DepthBasedEffectsTexture;
shared Texture2D g_SSRMap : SSRmap;
shared Texture2D g_SSRSourceMap : SSRSourcemap;
shared Texture2D g_decalsBuffer0 : DecalsBuffer0;
shared Texture2D g_decalsBuffer1 : DecalsBuffer1;
shared Texture2D g_decalsBuffer2 : DecalsBuffer2;
shared Texture2D g_decalsBuffer3 : DecalsBuffer3;
shared Texture2D g_decalsBufferDepth : DecalsBufferDepth;
shared Texture2DArray g_gpuDecalsGradientsAtlas : GpuDecalsGradients;
shared Texture2DArray g_defaultMicroDetailAtlas : DefaultMicroDetailAtlas;
shared Texture2D g_ditherTexture : DitherTexture;
shared Texture2D g_moments : OITMoments;
shared Texture2D g_opticalDepth : OITOpticalDepth;
shared Texture3D g_volumetricFogTexture : VolumetricFogTexture;
shared Texture2D g_asmIndexTexture : AsmIndexTexture;
shared Texture2D g_asmDistantIndexTexture : AsmDistantIndexTexture;
shared Texture2D g_asmDemTexture : AsmDemTexture;
shared Texture2D g_asmDepthAtlasTexture : AsmDepthAtlasTexture;
shared Texture2D g_vsmDepthAtlasTexture : VsmDepthAtlasTexture;
shared Texture3D g_shGrid3D : SHGrid;
shared Texture3D g_localLightsFrustum : LocalLightsFrustum;
StructuredBuffer g_lightIndexList : LightIndexList;
shared Texture2D g_forceFieldTexture : ForceFieldTexture;
shared Texture2D g_forceFieldPrevTexture : ForceFieldPrevTexture;
shared Texture2D g_atlasTilesHM : TerrainAtlasHM;
shared Texture2D g_atlasIndirectHM : TerrainAtlasIndirectHM;
shared Texture2D g_lastFrameAvgLumMap : LastFrameAvgLumMap;
shared Texture2D g_visTunnelParticlesTex : VisibilityTunnelParticlesTexture;
shared Texture2D g_visTunnelObjectsTex : VisibilityTunnelObjectsTexture;
shared Texture2DArray g_lightMaskTexture2DArray : LightMaskTexture2DArray;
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
sampler g_readableDepthSampler = sampler_state
{
    Texture = g_depthAtlas;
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
    float4 texcoord4 : TEXCOORD4;
    float4 texcoord5 : TEXCOORD5;
    float4 texcoord6 : TEXCOORD6;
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

PS_OUTPUT fxo_entry1(VS_OUTPUT input, uniform bool IntercascadeBlending, uniform bool LowQuality, uniform bool UsePCSS,
    uniform bool UseThreeCascades)
{
    PS_OUTPUT output;
    float3 sum = input.texcoord0
        * (abs(tex2Dlod(g_hierarchicalZMapSampler, float4(saturate(input.texcoord1) * g_DRRParams.xy, 0.0, 0.0)).x)
        * g_farPlane.x) + g_cameraPos.xyz;
    float3 transformed = mul(float4(sum, 1.0), g_lightViewSpace).xyz;
    float3 sum1 = transformed - g_cascadeData[4].xyz;
    float4 product = sum1.xyxy * g_cascadeData[5];
    float2 sum2 = g_cascadeData[6].xy - abs(product.yw + product.xz);
    float sum3 = g_cascadeData[6].z - abs(sum1.z);
    bool2 condition = 0.0 < sum2;
    bool condition1 = 0.0 < sum3 && condition.y && condition.x;
    float2 factor = saturate(sum2 * 0.14285715);
    float sum4 = 1.0 - min(saturate(sum3 * 0.14285715), min(factor.y, factor.x));
    float value = condition1 ? sum4 : 0.0;
    float3 sum5 = transformed - g_cascadeData[11].xyz;
    float4 product1 = sum5.xyxy * g_cascadeData[12];
    float2 sum6 = g_cascadeData[13].xy - abs(product1.yw + product1.xz);
    float sum7 = g_cascadeData[13].z - abs(sum5.z);
    bool2 condition3 = 0.0 < sum6;
    bool condition4 = 0.0 < sum7 && condition3.y && condition3.x;
    int value1 = condition4 ? 1 : !condition1 ? -1 : 0;
    float3 sum9 = transformed - g_cascadeData[18].xyz;
    float4 product2 = sum9.xyxy * g_cascadeData[19];
    float2 sum10 = g_cascadeData[20].xy - abs(product2.yw + product2.xz);
    float sum11 = g_cascadeData[20].z - abs(sum9.z);
    bool2 condition5 = 0.0 < sum10;
    bool condition6 = 0.0 < sum11 && condition5.y && condition5.x;
    int value2 = condition6 ? 2 : value1;
    float3 sum21 = g_cameraPosLS.xyz - transformed;
    float3 sum22 = sum.z * g_cascadeData[2].xyz + (sum.x * g_cascadeData[0].xyz + sum.y * g_cascadeData[1].xyz)
        + g_cascadeData[3].xyz;
    float3 sum23 = sum.z * g_cascadeData[9].xyz + (sum.x * g_cascadeData[7].xyz + sum.y * g_cascadeData[8].xyz)
        + g_cascadeData[10].xyz;
    float3 sum24 = sum.z * g_cascadeData[16].xyz + (sum.x * g_cascadeData[14].xyz + sum.y * g_cascadeData[15].xyz)
        + g_cascadeData[17].xyz;
    bool condition12;
    float value4, factor5, value10;
    int value3;

    if (IntercascadeBlending)
    {
        bool condition2 = 0.0 < sum4;
        float2 factor1 = saturate(sum6 * 0.14285715);
        float sum8 = 1.0 - min(saturate(sum7 * 0.14285715), min(factor1.y, factor1.x));
        float2 factor2 = saturate(sum10 * 0.25);
        float sum12 = 1.0 - min(saturate(sum11 * 0.25), min(factor2.y, factor2.x));

        value3 = condition6 ? (0.0 < sum12 ? value1 : 2) : condition4 ? (0.0 < sum8 ? (!condition1 ? -1 : 0) : 1)
            : (condition1 ? condition2 : true) ? -1 : 0;
        value4 = condition6 ? sum12 : condition4 ? sum8 : value;
        factor5 = saturate(dot(sum21 * float3(0.05, 0.05, 0.005), sum21));

        if (UseThreeCascades)
        {
            condition12 = value3 >= 0;

            if (value2 < 0)
            {
                discard;
            }

            value10 = condition12 ? factor5 * value4 : 0.0;
        }
    }

    float2 cascadeBounds, cascadeBounds1;
    float3 sum25, sum26;
    int value6, value8, value9;

    if (UseThreeCascades)
    {
        value8 = min(max(value2, 0), 2);
        cascadeBounds = g_cascadeBounds[value8].xy;
        cascadeBounds1 = g_cascadeBounds[value8].zw;

        if (IntercascadeBlending)
        {
            value9 = condition12 ? min(max(value3, 0), 2) : value8;
        }
    }
    else
    {
        float3 sum13 = transformed - g_cascadeData[25].xyz;
        float4 product3 = sum13.xyxy * g_cascadeData[26];
        float2 sum14 = g_cascadeData[27].xy - abs(product3.yw + product3.xz);
        float sum15 = g_cascadeData[27].z - abs(sum13.z);
        bool2 condition7 = 0.0 < sum14;
        bool condition8 = 0.0 < sum15 && condition7.y && condition7.x;
        int value5 = condition8 ? 3 : value2;
        float3 sum17 = transformed - g_cascadeData[32].xyz;
        float4 product4 = sum17.xyxy * g_cascadeData[33];
        float2 sum18 = g_cascadeData[34].xy - abs(product4.yw + product4.xz);
        float sum19 = g_cascadeData[34].z - abs(sum17.z);
        bool2 condition9 = 0.0 < sum18;
        bool condition10 = 0.0 < sum19 && condition9.y && condition9.x;

        value6 = condition10 ? 4 : value5;
        value8 = min(max(value6, 0), 4);
        sum25 = sum.z * g_cascadeData[23].xyz + (sum.x * g_cascadeData[21].xyz + sum.y * g_cascadeData[22].xyz)
            + g_cascadeData[24].xyz;
        sum26 = sum.z * g_cascadeData[30].xyz + (sum.x * g_cascadeData[28].xyz + sum.y * g_cascadeData[29].xyz)
            + g_cascadeData[31].xyz;
        cascadeBounds = g_cascadeBounds[value8].xy;
        cascadeBounds1 = g_cascadeBounds[value8].zw;

        if (IntercascadeBlending)
        {
            float2 factor3 = saturate(sum14 * 0.5);
            float sum16 = 1.0 - min(saturate(sum15 * 0.5), min(factor3.y, factor3.x));
            float2 factor4 = saturate(sum18 * 0.58823526);
            float sum20 = 1.0 - min(saturate(sum19 * 0.58823526), min(factor4.y, factor4.x));
            int value7 = condition10 ? (0.0 < sum20 ? value5 : 4) : condition8 ? (0.0 < sum16 ? value2 : 3) : value3;
            bool condition11 = value7 >= 0;

            if (value6 < 0)
            {
                discard;
            }

            value9 = condition11 ? min(max(value7, 0), 4) : value8;
            value10 = condition11 ? factor5 * (condition10 ? sum20 : condition8 ? sum16 : value4) : 0.0;
        }
    }

    if (!IntercascadeBlending)
    {
        if (UseThreeCascades)
        {
            if (value2 < 0)
            {
                discard;
            }
        }
        else if (value6 < 0)
        {
            discard;
        }
    }

    float3 value11;

    if (UseThreeCascades)
    {
        value11 = sum24;
    }
    else
    {
        value11 = value8 == 2 ? sum24 : value8 == 3 ? sum25 : sum26;
    }

    float3 value12 = value8 == 0 ? sum22 : value8 == 1 ? sum23 : value11;
    bool condition16, condition17, condition25, condition29, condition30, condition32, condition33, condition34,
        condition39, condition40, condition41, condition42;
    float product9, product7, product11, product12, product14, value77, value61, product16;
    float2 cascadeParams, value14, product10, product15, product5, product6, product8;
    float4 depthAtlasSample8, depthAtlasSample9, depthAtlasSample10, depthAtlasSample11, depthAtlasSample12,
        depthAtlasSample13, depthAtlasSample14, depthAtlasSample15, depthAtlasSample16, depthAtlasSample17, product13;

    if (!UsePCSS)
    {
        product11 = g_kernelSize.y * (LowQuality ? -0.6 : -1.2);
        product12 = g_kernelSize.x * 0.0;
        product14 = g_kernelSize.y * 0.0;
        product16 = g_kernelSize.y * (LowQuality ? 0.6 : -0.84);
        product5 = g_kernelSize.x * (LowQuality ? float2(-0.6, 0.6) : float2(-0.84, 0.84));

        if (!LowQuality)
        {
            product7 = g_kernelSize.y * 1.2;
            product9 = g_kernelSize.y * 0.84;
            product15 = g_kernelSize.x * float2(1.2, -1.2);
        }
    }
    else
    {
        cascadeParams = g_cascadeParams[value8].xy;

        float2 value13 = max(g_penumbraParams.y * cascadeParams, g_kernelSize.xy);
        float4 sum27 = value13.xyxy
            * (LowQuality ? float4(-0.512634, 0.578115, 0.0401603, 0.366545)
            : float4(-0.182714, 0.321329, -0.142613, -0.0227363)) + value12.xyxy;
        float4 sum28 = value13.xyxy
            * (LowQuality ? float4(-0.106727, 0.770193, 0.670724, 0.389655)
            : float4(0.0381787, -0.728996, 0.639332, 0.0284127)) + value12.xyxy;
        float3 value21 = max(sum28.xzw, cascadeBounds.xxy);

        depthAtlasSample8 = tex2Dlod(g_readableDepthSampler,
            float4(min(max(sum27.xy, cascadeBounds), cascadeBounds1), 0.0, 0.0));
        depthAtlasSample9 = tex2Dlod(g_readableDepthSampler, float4(min(value21.yz, cascadeBounds1), 0.0, 0.0));

        float4 value22 = min(max(value13.xyxy
            * (LowQuality ? float4(0.50023, -0.30106, 0.441198, -0.659625)
            : float4(0.991882, -0.657338, 0.369549, -0.655019)) + value12.xyxy, cascadeBounds.xyxy),
            cascadeBounds1.xyxy);

        depthAtlasSample10 = tex2Dlod(g_readableDepthSampler, float4(value22.zw, 0.0, 0.0));
        depthAtlasSample11 = tex2Dlod(g_readableDepthSampler, float4(value22.xy, 0.0, 0.0));

        float4 sum29 = value13.xyxy
            * (LowQuality ? float4(0.0641413, -0.352609, -0.030447, -0.775235)
            : float4(0.566027, -0.94048893, 0.530747, -0.364971)) + value12.xyxy;

        depthAtlasSample12 = tex2Dlod(g_readableDepthSampler,
            float4(min(max(sum29.zw, cascadeBounds), cascadeBounds1), 0.0, 0.0));

        float4 sum30 = value13.xyxy
            * (LowQuality ? float4(-0.750843, 0.181926, 0.341729, 0.108233)
            : float4(0.652089, 0.669668, 0.773797, 0.345012)) + value12.xyxy;

        depthAtlasSample13 = tex2Dlod(g_readableDepthSampler,
            float4(min(max(sum30.xy, cascadeBounds), cascadeBounds1), 0.0, 0.0));
        depthAtlasSample14 = tex2Dlod(g_readableDepthSampler,
            float4(min(max(sum30.zw, cascadeBounds), cascadeBounds1), 0.0, 0.0));
        depthAtlasSample15 = tex2Dlod(g_readableDepthSampler,
            float4(min(max(sum29.xy, cascadeBounds), cascadeBounds1), 0.0, 0.0));
        condition16 = depthAtlasSample10.x < value12.z;
        product6 = value13 * (LowQuality ? float2(-0.444221, -0.627103) : float2(0.253639, 0.71953505));
        depthAtlasSample16 = tex2Dlod(g_readableDepthSampler,
            float4(min(max(value13 * (LowQuality ? float2(-0.730512, -0.266452) : float2(0.968871, 0.840449))
            + value12.xy, cascadeBounds), cascadeBounds1), 0.0, 0.0));
        condition17 = depthAtlasSample9.x < value12.z;
        depthAtlasSample17 = tex2Dlod(g_readableDepthSampler,
            float4(float2(min(value21.x, cascadeBounds1.x), min(max(sum28.y, cascadeBounds.y), cascadeBounds1.y)), 0.0,
            0.0));
        product8 = value13 * (LowQuality ? float2(0.346231, 0.686211) : float2(-0.0185858, 0.918882));
        product10 = value13 * (LowQuality ? float2(-0.316059, 0.190378) : float2(0.423627, 0.429975));
        product13 = value13.xyxy
            * (LowQuality ? float4(-0.305232, -0.206824, 0.789564, -0.081073)
            : float4(0.16599, 0.093112, -0.0564287, -0.36729));
        condition29 = depthAtlasSample13.x < value12.z;
        condition30 = depthAtlasSample11.x < value12.z;
        condition32 = depthAtlasSample17.x < value12.z;
        condition33 = depthAtlasSample12.x < value12.z;
        condition34 = depthAtlasSample14.x < value12.z;
        condition39 = depthAtlasSample16.x < value12.z;
        condition40 = depthAtlasSample15.x < value12.z;
        condition41 = depthAtlasSample8.x < value12.z;

        if (!LowQuality)
        {
            condition42 = condition41;
        }
        else
        {
            condition42 = condition39;
        }

        if (!LowQuality)
        {
            float4 value15 = min(max(value13.xyxy * float4(-0.978698, -0.0884121, -0.841121, 0.521165) + value12.xyxy,
                cascadeBounds.xyxy), cascadeBounds1.xyxy);
            float4 depthAtlasSample = tex2Dlod(g_readableDepthSampler, float4(value15.xy, 0.0, 0.0));
            float4 depthAtlasSample1 = tex2Dlod(g_readableDepthSampler, float4(value15.zw, 0.0, 0.0));
            float4 value16 = min(max(value13.xyxy * float4(-0.71746, -0.50322, -0.702933, 0.903134) + value12.xyxy,
                cascadeBounds.xyxy), cascadeBounds1.xyxy);
            float4 depthAtlasSample2 = tex2Dlod(g_readableDepthSampler, float4(value16.xy, 0.0, 0.0));
            float4 depthAtlasSample3 = tex2Dlod(g_readableDepthSampler, float4(value16.zw, 0.0, 0.0));
            float4 value17 = min(max(value13.xyxy * float4(-0.663198, 0.15482, -0.495102, -0.232887) + value12.xyxy,
                cascadeBounds.xyxy), cascadeBounds1.xyxy);
            float4 depthAtlasSample4 = tex2Dlod(g_readableDepthSampler, float4(value17.xy, 0.0, 0.0));
            float4 depthAtlasSample5 = tex2Dlod(g_readableDepthSampler, float4(value17.zw, 0.0, 0.0));
            bool condition13 = depthAtlasSample4.x < value12.z;
            float4 value18 = min(max(value13.xyxy * float4(-0.364238, -0.96179104, -0.345866, -0.564379)
                + value12.xyxy, cascadeBounds.xyxy), cascadeBounds1.xyxy);
            float4 depthAtlasSample6 = tex2Dlod(g_readableDepthSampler, float4(value18.xy, 0.0, 0.0));
            bool condition14 = depthAtlasSample.x < value12.z;
            float value19 = condition14 ? depthAtlasSample.x : 0.0;
            float4 depthAtlasSample7 = tex2Dlod(g_readableDepthSampler, float4(value18.zw, 0.0, 0.0));
            bool condition15 = depthAtlasSample1.x < value12.z;
            float value20 = condition15 ? (condition14 ? 2.0 : 1.0) : condition14 ? 1.0 : 0.0;
            float value23 = condition15 ? value19 + depthAtlasSample1.x : value19;
            bool condition18 = depthAtlasSample7.x < value12.z;
            bool condition19 = depthAtlasSample6.x < value12.z;
            float4 depthAtlasSample36 = tex2Dlod(g_readableDepthSampler,
                float4(min(max(value13 * float2(-0.325663, 0.64037) + value12.xy, cascadeBounds), cascadeBounds1), 0.0,
                0.0));

            condition25 = depthAtlasSample36.x < value12.z;

            bool condition26 = depthAtlasSample3.x < value12.z;
            bool condition27 = depthAtlasSample5.x < value12.z;
            bool condition35 = depthAtlasSample2.x < value12.z;
            float value49 = condition35 ? value23 + depthAtlasSample2.x : value23;
            float value50 = condition26 ? value49 + depthAtlasSample3.x : value49;
            float value51 = condition13 ? value50 + depthAtlasSample4.x : value50;
            float value52 = condition27 ? value51 + depthAtlasSample5.x : value51;
            float value53 = condition19 ? value52 + depthAtlasSample6.x : value52;
            float value54 = condition18 ? value53 + depthAtlasSample7.x : value53;
            float value55 = condition25 ? value54 + depthAtlasSample36.x : value54;
            float value56 = condition35 ? value20 + 1.0 : value20;
            float value57 = condition26 ? value56 + 1.0 : value56;
            float value58 = condition13 ? value57 + 1.0 : value57;
            float value59 = condition27 ? value58 + 1.0 : value58;
            float value60 = condition19 ? value59 + 1.0 : value59;

            value61 = condition18 ? value60 + 1.0 : value60;
            value77 = condition41 ? value55 + depthAtlasSample8.x : value55;
        }

        value14 = sum27.zw;
    }

    if (!LowQuality && !UsePCSS)
    {
        value14 = value12.xy;
    }
    else if (UsePCSS)
    {
        product9 = product6.y;
    }

    bool condition21, condition28, condition31;
    float value24, value29, value65, value66, value27, value47;
    float2 value33;
    float4 depthAtlasSample20, depthAtlasSample37;

    if (!LowQuality || UsePCSS)
    {
        value24 = min(max(product9 + value12.y, cascadeBounds.y), cascadeBounds1.y);

        if (UsePCSS)
        {
            product7 = product10.y;
        }

        value27 = min(max(product7 + value12.y, cascadeBounds.y), cascadeBounds1.y);

        float value28;

        if (UsePCSS)
        {
            value28 = product10.x;
        }
        else
        {
            value28 = product15.y;
        }

        value29 = min(max(value28 + value12.x, cascadeBounds.x), cascadeBounds1.x);
        value33 = min(max(value14, cascadeBounds), cascadeBounds1);

        float value34;

        if (UsePCSS)
        {
            value34 = product8.x;
        }
        else
        {
            value34 = product15.x;
        }

        value47 = min(max(value34 + value12.x, cascadeBounds.x), cascadeBounds1.x);

        if (UsePCSS)
        {
            depthAtlasSample20 = tex2Dlod(g_readableDepthSampler, float4(float2(value29, value27), 0.0, 0.0));
            condition21 = depthAtlasSample20.x < value12.z;
            depthAtlasSample37 = tex2Dlod(g_readableDepthSampler, float4(value33, 0.0, 0.0));
            condition28 = depthAtlasSample37.x < value12.z;

            if (!LowQuality)
            {
                condition31 = condition28;
            }
            else
            {
                condition31 = condition30;

                float value62 = condition41 ? depthAtlasSample8.x : 0.0;
                float value63 = condition28 ? (condition41 ? 2.0 : 1.0) : condition41 ? 1.0 : 0.0;
                float value64 = condition28 ? value62 + depthAtlasSample37.x : value62;

                value65 = condition32 ? value63 + 1.0 : value63;
                value66 = condition32 ? value64 + depthAtlasSample17.x : value64;
            }

            product11 = product8.y;
        }
    }

    float value25 = min(max(product11 + value12.y, cascadeBounds.y), cascadeBounds1.y);

    if (UsePCSS)
    {
        product12 = product6.x;
    }

    float value26 = min(max(product12 + value12.x, cascadeBounds.x), cascadeBounds1.x);

    if (UsePCSS)
    {
        product14 = product13.y;
    }

    float value30 = min(max(product14 + value12.y, cascadeBounds.y), cascadeBounds1.y);
    float2 value31;

    if (UsePCSS)
    {
        product16 = product13.w;
        value31 = product13.xz;
    }
    else
    {
        value31 = product5.yx;
    }

    float2 value32 = min(max(value31 + value12.x, cascadeBounds.x), cascadeBounds1.x);
    float value48 = min(max(product16 + value12.y, cascadeBounds.y), cascadeBounds1.y);
    bool condition43;
    float depthAtlasSample22, depthAtlasSample34, depthAtlasSample35, value109, value113, value114, depthAtlasX;

    if (!UsePCSS)
    {
        if (LowQuality)
        {
            value24 = value25;
            value29 = value32.x;
        }

        depthAtlasSample22 = g_depthAtlas.SampleCmpLevelZero(SS_DEPTH_ATLAS_shared, float2(value29, value30),
            value12.z);
        depthAtlasSample34 = g_depthAtlas.SampleCmpLevelZero(SS_DEPTH_ATLAS_shared, float2(value32.y, value24),
            value12.z);

        if (LowQuality)
        {
            value25 = value48;
        }

        depthAtlasSample35 = g_depthAtlas.SampleCmpLevelZero(SS_DEPTH_ATLAS_shared, float2(value26, value25),
            value12.z);

        if (!LowQuality)
        {
            float depthAtlasSample19 = g_depthAtlas.SampleCmpLevelZero(SS_DEPTH_ATLAS_shared, float2(value26, value27),
                value12.z);
            float depthAtlasSample21 = g_depthAtlas.SampleCmpLevelZero(SS_DEPTH_ATLAS_shared,
                float2(value32.x, value24), value12.z);
            float depthAtlasSample24 = g_depthAtlas.SampleCmpLevelZero(SS_DEPTH_ATLAS_shared, value33, value12.z);
            float depthAtlasSample32 = g_depthAtlas.SampleCmpLevelZero(SS_DEPTH_ATLAS_shared, float2(value47, value30),
                value12.z);
            float sum32 = depthAtlasSample21 * 0.11105
                + (depthAtlasSample35 * 0.110858
                + (depthAtlasSample19 * 0.110858
                + (depthAtlasSample22 * 0.110858 + (depthAtlasSample24 * 0.120892 + depthAtlasSample32 * 0.110858))));

            depthAtlasX = g_depthAtlas.SampleCmpLevelZero(SS_DEPTH_ATLAS_shared, float2(value32.x, value48), value12.z)
                * 0.11105 + (g_depthAtlas.SampleCmpLevelZero(SS_DEPTH_ATLAS_shared, float2(value32.y, value48),
                value12.z) * 0.11105 + (depthAtlasSample34 * 0.11105 + sum32));
        }
    }
    else
    {
        float4 depthAtlasSample18 = tex2Dlod(g_readableDepthSampler, float4(float2(value26, value24), 0.0, 0.0));
        bool condition20 = depthAtlasSample18.x < value12.z;
        float4 depthAtlasSample23 = tex2Dlod(g_readableDepthSampler, float4(float2(value32.x, value30), 0.0, 0.0));
        bool condition22 = depthAtlasSample23.x < value12.z;
        float4 depthAtlasSample33 = tex2Dlod(g_readableDepthSampler, float4(float2(value47, value25), 0.0, 0.0));
        bool condition23 = depthAtlasSample33.x < value12.z;
        bool condition24;

        if (!LowQuality)
        {
            condition24 = condition23;
        }
        else
        {
            condition24 = condition21;
            condition32 = condition22;
        }

        float4 depthAtlasSample38 = tex2Dlod(g_readableDepthSampler, float4(float2(value32.y, value48), 0.0, 0.0));
        bool condition36 = depthAtlasSample38.x < value12.z;
        bool condition37;

        if (LowQuality)
        {
            condition37 = condition17;
        }
        else
        {
            condition37 = condition36;
        }

        bool condition38;

        if (LowQuality)
        {
            condition38 = condition36;
        }
        else
        {
            condition38 = condition22;
        }

        float value75, value100;

        if (LowQuality)
        {
            float value67 = condition23 ? value66 + depthAtlasSample33.x : value66;
            float value68 = condition20 ? value67 + depthAtlasSample18.x : value67;
            float value69 = condition23 ? value65 + 1.0 : value65;
            float value70 = condition20 ? value69 + 1.0 : value69;
            float value71 = condition16 ? value70 + 1.0 : value70;
            float value72 = condition40 ? value71 + 1.0 : value71;
            float value73 = condition33 ? value72 + 1.0 : value72;
            float value74 = condition29 ? value73 + 1.0 : value73;
            float value94 = condition16 ? value68 + depthAtlasSample10.x : value68;
            float value101 = condition40 ? value94 + depthAtlasSample15.x : value94;
            float value102 = condition33 ? value101 + depthAtlasSample12.x : value101;

            value100 = condition29 ? value102 + depthAtlasSample13.x : value102;
            value75 = condition34 ? value74 + 1.0 : value74;
        }
        else
        {
            value75 = condition25 ? value61 + 1.0 : value61;
        }

        float value76 = condition42 ? value75 + 1.0 : value75;
        float value78 = condition31 ? value76 + 1.0 : value76;
        float value80 = condition37 ? value78 + 1.0 : value78;
        float value82 = condition24 ? value80 + 1.0 : value80;
        float value84 = condition32 ? value82 + 1.0 : value82;
        float value86 = condition38 ? value84 + 1.0 : value84;

        if (!LowQuality)
        {
            float value79 = condition28 ? value77 + depthAtlasSample37.x : value77;
            float value81 = condition36 ? value79 + depthAtlasSample38.x : value79;
            float value83 = condition23 ? value81 + depthAtlasSample33.x : value81;
            float value85 = condition32 ? value83 + depthAtlasSample17.x : value83;
            float value87 = condition22 ? value85 + depthAtlasSample23.x : value85;
            float value88 = condition20 ? value86 + 1.0 : value86;
            float value89 = condition20 ? value87 + depthAtlasSample18.x : value87;
            float value90 = condition16 ? value89 + depthAtlasSample10.x : value89;
            float value91 = condition21 ? value90 + depthAtlasSample20.x : value90;
            float value92 = condition33 ? value91 + depthAtlasSample12.x : value91;
            float value93 = condition40 ? value92 + depthAtlasSample15.x : value92;
            float value95 = condition16 ? value88 + 1.0 : value88;
            float value96 = condition21 ? value95 + 1.0 : value95;
            float value97 = condition33 ? value96 + 1.0 : value96;
            float value98 = condition40 ? value97 + 1.0 : value97;
            float value99 = condition17 ? value93 + depthAtlasSample9.x : value93;

            value100 = condition29 ? value99 + depthAtlasSample13.x : value99;

            float value103 = condition17 ? value98 + 1.0 : value98;
            float value104 = condition29 ? value103 + 1.0 : value103;
            float value105 = condition34 ? value104 + 1.0 : value104;
            float value106 = condition39 ? value105 + 1.0 : value105;

            value113 = condition30 ? value106 + 1.0 : value106;
        }

        float sum34 = value100 + depthAtlasSample14.x;
        float value107 = condition34 ? sum34 : value100;
        float value108 = condition39 ? value107 + depthAtlasSample16.x : value107;

        value109 = condition30 ? value108 + depthAtlasSample11.x : value108;

        if (LowQuality)
        {
            float value110 = condition17 ? value109 + depthAtlasSample9.x : value109;
            float value111 = condition21 ? value110 + depthAtlasSample20.x : value110;
            float value112 = condition22 ? value111 + depthAtlasSample23.x : value111;

            value114 = 0.0 < value86 ? (condition36 ? value112 + depthAtlasSample38.x : value112) / value86 : 0.0;
            condition43 = 0.0 < value114;

            if (!IntercascadeBlending && !UseThreeCascades)
            {
                if (condition43)
                {
                    float cascadeParams1 = g_cascadeParams[value8].z;
                    float cascadeParams2 = g_cascadeParams[value8].w;
                    float sum35 = value114 * cascadeParams1 + cascadeParams2;
                    float2 value115 = max(min((value12.z * cascadeParams1 + cascadeParams2 - sum35) / sum35
                        * g_penumbraParams.x, g_penumbraParams.y) * cascadeParams, g_kernelSize.zw);
                    float4 value116 = min(max(value115.xyxy * float4(-0.512634, 0.578115, 0.0401603, 0.366545)
                        + value12.xyxy, cascadeBounds.xyxy), cascadeBounds1.xyxy);
                    float sum36 = g_depthAtlas.SampleCmpLevelZero(SS_DEPTH_ATLAS_shared, value116.zw, value12.z)
                        + g_depthAtlas.SampleCmpLevelZero(SS_DEPTH_ATLAS_shared, value116.xy, value12.z);
                    float4 value117 = min(max(value115.xyxy * float4(-0.106727, 0.770193, 0.346231, 0.686211)
                        + value12.xyxy, cascadeBounds.xyxy), cascadeBounds1.xyxy);
                    float depthAtlasSample39 = g_depthAtlas.SampleCmpLevelZero(SS_DEPTH_ATLAS_shared, value117.xy,
                        value12.z);
                    float4 value118 = min(max(value115.xyxy * float4(-0.444221, -0.627103, 0.441198, -0.659625)
                        + value12.xyxy, cascadeBounds.xyxy), cascadeBounds1.xyxy);
                    float sum37 = g_depthAtlas.SampleCmpLevelZero(SS_DEPTH_ATLAS_shared, value118.xy, value12.z)
                        + (g_depthAtlas.SampleCmpLevelZero(SS_DEPTH_ATLAS_shared, value117.zw, value12.z)
                        + (depthAtlasSample39 + sum36));
                    float depthAtlasSample40 = g_depthAtlas.SampleCmpLevelZero(SS_DEPTH_ATLAS_shared, value118.zw,
                        value12.z);
                    float4 value119 = min(max(value115.xyxy * float4(0.0641413, -0.352609, -0.030447, -0.775235)
                        + value12.xyxy, cascadeBounds.xyxy), cascadeBounds1.xyxy);
                    float sum38 = g_depthAtlas.SampleCmpLevelZero(SS_DEPTH_ATLAS_shared, value119.zw, value12.z)
                        + (g_depthAtlas.SampleCmpLevelZero(SS_DEPTH_ATLAS_shared, value119.xy, value12.z)
                        + (depthAtlasSample40 + sum37));
                    float4 value120 = min(max(value115.xyxy * float4(-0.750843, 0.181926, 0.341729, 0.108233)
                        + value12.xyxy, cascadeBounds.xyxy), cascadeBounds1.xyxy);
                    float depthAtlasSample41 = g_depthAtlas.SampleCmpLevelZero(SS_DEPTH_ATLAS_shared, value120.xy,
                        value12.z);
                    float4 value121 = min(max(value115.xyxy * float4(-0.730512, -0.266452, 0.50023, -0.30106)
                        + value12.xyxy, cascadeBounds.xyxy), cascadeBounds1.xyxy);
                    float sum39 = g_depthAtlas.SampleCmpLevelZero(SS_DEPTH_ATLAS_shared, value121.xy, value12.z)
                        + (g_depthAtlas.SampleCmpLevelZero(SS_DEPTH_ATLAS_shared, value120.zw, value12.z)
                        + (depthAtlasSample41 + sum38));
                    float depthAtlasSample42 = g_depthAtlas.SampleCmpLevelZero(SS_DEPTH_ATLAS_shared, value121.zw,
                        value12.z);
                    float4 value122 = min(max(value115.xyxy * float4(0.670724, 0.389655, -0.316059, 0.190378)
                        + value12.xyxy, cascadeBounds.xyxy), cascadeBounds1.xyxy);
                    float sum40 = g_depthAtlas.SampleCmpLevelZero(SS_DEPTH_ATLAS_shared, value122.zw, value12.z)
                        + (g_depthAtlas.SampleCmpLevelZero(SS_DEPTH_ATLAS_shared, value122.xy, value12.z)
                        + (depthAtlasSample42 + sum39));
                    float4 value123 = min(max(value115.xyxy * float4(-0.305232, -0.206824, 0.789564, -0.081073)
                        + value12.xyxy, cascadeBounds.xyxy), cascadeBounds1.xyxy);

                    depthAtlasX = (g_depthAtlas.SampleCmpLevelZero(SS_DEPTH_ATLAS_shared, value123.zw, value12.z)
                        + (g_depthAtlas.SampleCmpLevelZero(SS_DEPTH_ATLAS_shared, value123.xy, value12.z) + sum40))
                        * 0.0625;
                }
                else
                {
                    depthAtlasX = g_depthAtlas.SampleCmpLevelZero(SS_DEPTH_ATLAS_shared, value12.xy, value12.z);
                }
            }
        }
    }

    float value46, product17;

    if (!UsePCSS)
    {
        float value256;

        if (IntercascadeBlending)
        {
            if (0.0 < value10)
            {
                if (!UseThreeCascades)
                {
                    sum24 = value9 == 2 ? sum24 : value9 == 3 ? sum25 : sum26;
                }

                float3 value35 = value9 == 0 ? sum22 : value9 == 1 ? sum23 : sum24;
                float2 cascadeBounds2 = g_cascadeBounds[value9].xy;
                float2 cascadeBounds3 = g_cascadeBounds[value9].zw;
                float2 value37 = min(max(product5 + value35.x, cascadeBounds2.x), cascadeBounds3.x);
                float value40 = min(max(product14 + value35.y, cascadeBounds2.y), cascadeBounds3.y);
                float value42 = min(max(product12 + value35.x, cascadeBounds2.x), cascadeBounds3.x);
                float value43 = min(max(product11 + value35.y, cascadeBounds2.y), cascadeBounds3.y);
                float value44 = min(max(product16 + value35.y, cascadeBounds2.y), cascadeBounds3.y);
                float value45;

                if (!LowQuality)
                {
                    value45 = value44;
                }
                else
                {
                    value45 = value43;
                    value43 = value44;
                }

                float depthAtlasSample29 = g_depthAtlas.SampleCmpLevelZero(SS_DEPTH_ATLAS_shared,
                    float2(value37.x, value45), value35.z);
                float depthAtlasSample31 = g_depthAtlas.SampleCmpLevelZero(SS_DEPTH_ATLAS_shared,
                    float2(value42, value43), value35.z);
                float value41, sum31, depthAtlasSample25, depthAtlasSample26, depthAtlasSample28, depthAtlasSample30;
                float2 value38;

                if (!LowQuality)
                {
                    float2 value36 = max(value35.xy, cascadeBounds2);
                    float value39 = min(max(product9 + value35.y, cascadeBounds2.y), cascadeBounds3.y);

                    value38 = min(max(product15 + value35.x, cascadeBounds2.x), cascadeBounds3.x);
                    sum31 = g_depthAtlas.SampleCmpLevelZero(SS_DEPTH_ATLAS_shared, min(value36, cascadeBounds3),
                        value35.z) * 0.120892 + g_depthAtlas.SampleCmpLevelZero(SS_DEPTH_ATLAS_shared,
                        float2(value38.x, value40), value35.z) * 0.110858;
                    depthAtlasSample25 = g_depthAtlas.SampleCmpLevelZero(SS_DEPTH_ATLAS_shared,
                        float2(value37.y, value39), value35.z);
                    depthAtlasSample26 = g_depthAtlas.SampleCmpLevelZero(SS_DEPTH_ATLAS_shared,
                        float2(value37.x, value39), value35.z);
                    depthAtlasSample28 = g_depthAtlas.SampleCmpLevelZero(SS_DEPTH_ATLAS_shared,
                        float2(value42, min(max(product7 + value35.y, cascadeBounds2.y), cascadeBounds3.y)), value35.z);
                    depthAtlasSample30 = g_depthAtlas.SampleCmpLevelZero(SS_DEPTH_ATLAS_shared,
                        float2(value37.y, value44), value35.z);
                }
                else
                {
                    value41 = value37.y;
                }

                if (!LowQuality)
                {
                    value41 = value38.y;
                }

                float depthAtlasSample27 = g_depthAtlas.SampleCmpLevelZero(SS_DEPTH_ATLAS_shared,
                    float2(value41, value40), value35.z);

                if (!LowQuality)
                {
                    value46 = depthAtlasSample30 * 0.11105
                        + (depthAtlasSample29 * 0.11105
                        + (depthAtlasSample26 * 0.11105
                        + (depthAtlasSample25 * 0.11105
                        + (depthAtlasSample31 * 0.110858
                        + (depthAtlasSample28 * 0.110858 + (depthAtlasSample27 * 0.110858 + sum31))))));
                }
                else
                {
                    value256 = (depthAtlasSample29 + depthAtlasSample27 + depthAtlasSample31) * 0.33333334;
                }
            }
            else if (!LowQuality)
            {
                value46 = 1.0;
            }
            else
            {
                value256 = 1.0;
            }
        }

        if (LowQuality)
        {
            float sum33 = depthAtlasSample35 + (depthAtlasSample22 + depthAtlasSample34);

            depthAtlasX = sum33 * 0.33333334;
            product17 = -sum33 * 0.33333334;

            if (IntercascadeBlending)
            {
                depthAtlasX += value10 * (product17 + value256);
            }
        }
    }
    else if (!IntercascadeBlending && LowQuality && UseThreeCascades)
    {
        if (condition43)
        {
            float cascadeParams3 = g_cascadeParams[value8].z;
            float cascadeParams4 = g_cascadeParams[value8].w;
            float sum41 = value114 * cascadeParams3 + cascadeParams4;
            float2 value124 = max(min((value12.z * cascadeParams3 + cascadeParams4 - sum41) / sum41
                * g_penumbraParams.x, g_penumbraParams.y) * cascadeParams, g_kernelSize.zw);
            float4 value125 = min(max(value124.xyxy * float4(-0.512634, 0.578115, 0.0401603, 0.366545) + value12.xyxy,
                cascadeBounds.xyxy), cascadeBounds1.xyxy);
            float sum42 = g_depthAtlas.SampleCmpLevelZero(SS_DEPTH_ATLAS_shared, value125.zw, value12.z)
                + g_depthAtlas.SampleCmpLevelZero(SS_DEPTH_ATLAS_shared, value125.xy, value12.z);
            float4 value126 = min(max(value124.xyxy * float4(-0.106727, 0.770193, 0.346231, 0.686211) + value12.xyxy,
                cascadeBounds.xyxy), cascadeBounds1.xyxy);
            float depthAtlasSample43 = g_depthAtlas.SampleCmpLevelZero(SS_DEPTH_ATLAS_shared, value126.xy, value12.z);
            float4 value127 = min(max(value124.xyxy * float4(-0.444221, -0.627103, 0.441198, -0.659625) + value12.xyxy,
                cascadeBounds.xyxy), cascadeBounds1.xyxy);
            float sum43 = g_depthAtlas.SampleCmpLevelZero(SS_DEPTH_ATLAS_shared, value127.xy, value12.z)
                + (g_depthAtlas.SampleCmpLevelZero(SS_DEPTH_ATLAS_shared, value126.zw, value12.z)
                + (depthAtlasSample43 + sum42));
            float depthAtlasSample44 = g_depthAtlas.SampleCmpLevelZero(SS_DEPTH_ATLAS_shared, value127.zw, value12.z);
            float4 value128 = min(max(value124.xyxy * float4(0.0641413, -0.352609, -0.030447, -0.775235)
                + value12.xyxy, cascadeBounds.xyxy), cascadeBounds1.xyxy);
            float sum44 = g_depthAtlas.SampleCmpLevelZero(SS_DEPTH_ATLAS_shared, value128.zw, value12.z)
                + (g_depthAtlas.SampleCmpLevelZero(SS_DEPTH_ATLAS_shared, value128.xy, value12.z)
                + (depthAtlasSample44 + sum43));
            float4 value129 = min(max(value124.xyxy * float4(-0.750843, 0.181926, 0.341729, 0.108233) + value12.xyxy,
                cascadeBounds.xyxy), cascadeBounds1.xyxy);
            float depthAtlasSample45 = g_depthAtlas.SampleCmpLevelZero(SS_DEPTH_ATLAS_shared, value129.xy, value12.z);
            float4 value130 = min(max(value124.xyxy * float4(-0.730512, -0.266452, 0.50023, -0.30106) + value12.xyxy,
                cascadeBounds.xyxy), cascadeBounds1.xyxy);
            float sum45 = g_depthAtlas.SampleCmpLevelZero(SS_DEPTH_ATLAS_shared, value130.xy, value12.z)
                + (g_depthAtlas.SampleCmpLevelZero(SS_DEPTH_ATLAS_shared, value129.zw, value12.z)
                + (depthAtlasSample45 + sum44));
            float depthAtlasSample46 = g_depthAtlas.SampleCmpLevelZero(SS_DEPTH_ATLAS_shared, value130.zw, value12.z);
            float4 value131 = min(max(value124.xyxy * float4(0.670724, 0.389655, -0.316059, 0.190378) + value12.xyxy,
                cascadeBounds.xyxy), cascadeBounds1.xyxy);
            float sum46 = g_depthAtlas.SampleCmpLevelZero(SS_DEPTH_ATLAS_shared, value131.zw, value12.z)
                + (g_depthAtlas.SampleCmpLevelZero(SS_DEPTH_ATLAS_shared, value131.xy, value12.z)
                + (depthAtlasSample46 + sum45));
            float4 value132 = min(max(value124.xyxy * float4(-0.305232, -0.206824, 0.789564, -0.081073) + value12.xyxy,
                cascadeBounds.xyxy), cascadeBounds1.xyxy);

            depthAtlasX = (g_depthAtlas.SampleCmpLevelZero(SS_DEPTH_ATLAS_shared, value132.zw, value12.z)
                + (g_depthAtlas.SampleCmpLevelZero(SS_DEPTH_ATLAS_shared, value132.xy, value12.z) + sum46)) * 0.0625;
        }
        else
        {
            depthAtlasX = g_depthAtlas.SampleCmpLevelZero(SS_DEPTH_ATLAS_shared, value12.xy, value12.z);
        }
    }
    else
    {
        bool condition44;
        float value133, depthAtlasX2, depthAtlasX1;

        if (!LowQuality)
        {
            value133 = 0.0 < value113 ? value109 / value113 : 0.0;
            condition44 = 0.0 < value133;

            if (!IntercascadeBlending)
            {
                if (!UseThreeCascades)
                {
                    if (condition44)
                    {
                        float cascadeParams5 = g_cascadeParams[value8].z;
                        float cascadeParams6 = g_cascadeParams[value8].w;
                        float sum47 = value133 * cascadeParams5 + cascadeParams6;
                        float2 value134 = max(min((value12.z * cascadeParams5 + cascadeParams6 - sum47) / sum47
                            * g_penumbraParams.x, g_penumbraParams.y) * cascadeParams, g_kernelSize.zw);
                        float4 value135 = min(max(value134.xyxy * float4(-0.978698, -0.0884121, -0.841121, 0.521165)
                            + value12.xyxy, cascadeBounds.xyxy), cascadeBounds1.xyxy);
                        float depthAtlasSample47 = g_depthAtlas.SampleCmpLevelZero(SS_DEPTH_ATLAS_shared, value135.xy,
                            value12.z);
                        float4 value136 = min(max(value134.xyxy * float4(-0.71746, -0.50322, -0.702933, 0.903134)
                            + value12.xyxy, cascadeBounds.xyxy), cascadeBounds1.xyxy);
                        float sum48 = g_depthAtlas.SampleCmpLevelZero(SS_DEPTH_ATLAS_shared, value136.xy, value12.z)
                            + (g_depthAtlas.SampleCmpLevelZero(SS_DEPTH_ATLAS_shared, value135.zw, value12.z)
                            + depthAtlasSample47);
                        float depthAtlasSample48 = g_depthAtlas.SampleCmpLevelZero(SS_DEPTH_ATLAS_shared, value136.zw,
                            value12.z);
                        float4 value137 = min(max(value134.xyxy * float4(-0.663198, 0.15482, -0.495102, -0.232887)
                            + value12.xyxy, cascadeBounds.xyxy), cascadeBounds1.xyxy);
                        float sum49 = g_depthAtlas.SampleCmpLevelZero(SS_DEPTH_ATLAS_shared, value137.zw, value12.z)
                            + (g_depthAtlas.SampleCmpLevelZero(SS_DEPTH_ATLAS_shared, value137.xy, value12.z)
                            + (depthAtlasSample48 + sum48));
                        float4 value138 = min(max(value134.xyxy * float4(-0.364238, -0.96179104, -0.345866, -0.564379)
                            + value12.xyxy, cascadeBounds.xyxy), cascadeBounds1.xyxy);
                        float depthAtlasSample49 = g_depthAtlas.SampleCmpLevelZero(SS_DEPTH_ATLAS_shared, value138.xy,
                            value12.z);
                        float4 value139 = min(max(value134.xyxy * float4(-0.325663, 0.64037, -0.182714, 0.321329)
                            + value12.xyxy, cascadeBounds.xyxy), cascadeBounds1.xyxy);
                        float sum50 = g_depthAtlas.SampleCmpLevelZero(SS_DEPTH_ATLAS_shared, value139.xy, value12.z)
                            + (g_depthAtlas.SampleCmpLevelZero(SS_DEPTH_ATLAS_shared, value138.zw, value12.z)
                            + (depthAtlasSample49 + sum49));
                        float depthAtlasSample50 = g_depthAtlas.SampleCmpLevelZero(SS_DEPTH_ATLAS_shared, value139.zw,
                            value12.z);
                        float4 value140 = min(max(value134.xyxy * float4(-0.142613, -0.0227363, -0.0564287, -0.36729)
                            + value12.xyxy, cascadeBounds.xyxy), cascadeBounds1.xyxy);
                        float sum51 = g_depthAtlas.SampleCmpLevelZero(SS_DEPTH_ATLAS_shared, value140.zw, value12.z)
                            + (g_depthAtlas.SampleCmpLevelZero(SS_DEPTH_ATLAS_shared, value140.xy, value12.z)
                            + (depthAtlasSample50 + sum50));
                        float4 value141 = min(max(value134.xyxy * float4(-0.0185858, 0.918882, 0.0381787, -0.728996)
                            + value12.xyxy, cascadeBounds.xyxy), cascadeBounds1.xyxy);
                        float depthAtlasSample51 = g_depthAtlas.SampleCmpLevelZero(SS_DEPTH_ATLAS_shared, value141.xy,
                            value12.z);
                        float4 value142 = min(max(value134.xyxy * float4(0.16599, 0.093112, 0.253639, 0.71953505)
                            + value12.xyxy, cascadeBounds.xyxy), cascadeBounds1.xyxy);
                        float sum52 = g_depthAtlas.SampleCmpLevelZero(SS_DEPTH_ATLAS_shared, value142.xy, value12.z)
                            + (g_depthAtlas.SampleCmpLevelZero(SS_DEPTH_ATLAS_shared, value141.zw, value12.z)
                            + (depthAtlasSample51 + sum51));
                        float depthAtlasSample52 = g_depthAtlas.SampleCmpLevelZero(SS_DEPTH_ATLAS_shared, value142.zw,
                            value12.z);
                        float4 value143 = min(max(value134.xyxy * float4(0.369549, -0.655019, 0.423627, 0.429975)
                            + value12.xyxy, cascadeBounds.xyxy), cascadeBounds1.xyxy);
                        float sum53 = g_depthAtlas.SampleCmpLevelZero(SS_DEPTH_ATLAS_shared, value143.zw, value12.z)
                            + (g_depthAtlas.SampleCmpLevelZero(SS_DEPTH_ATLAS_shared, value143.xy, value12.z)
                            + (depthAtlasSample52 + sum52));
                        float4 value144 = min(max(value134.xyxy * float4(0.530747, -0.364971, 0.566027, -0.94048893)
                            + value12.xyxy, cascadeBounds.xyxy), cascadeBounds1.xyxy);
                        float depthAtlasSample53 = g_depthAtlas.SampleCmpLevelZero(SS_DEPTH_ATLAS_shared, value144.xy,
                            value12.z);
                        float4 value145 = min(max(value134.xyxy * float4(0.639332, 0.0284127, 0.652089, 0.669668)
                            + value12.xyxy, cascadeBounds.xyxy), cascadeBounds1.xyxy);
                        float sum54 = g_depthAtlas.SampleCmpLevelZero(SS_DEPTH_ATLAS_shared, value145.xy, value12.z)
                            + (g_depthAtlas.SampleCmpLevelZero(SS_DEPTH_ATLAS_shared, value144.zw, value12.z)
                            + (depthAtlasSample53 + sum53));
                        float depthAtlasSample54 = g_depthAtlas.SampleCmpLevelZero(SS_DEPTH_ATLAS_shared, value145.zw,
                            value12.z);
                        float4 value146 = min(max(value134.xyxy * float4(0.773797, 0.345012, 0.968871, 0.840449)
                            + value12.xyxy, cascadeBounds.xyxy), cascadeBounds1.xyxy);
                        float sum55 = g_depthAtlas.SampleCmpLevelZero(SS_DEPTH_ATLAS_shared, value146.zw, value12.z)
                            + (g_depthAtlas.SampleCmpLevelZero(SS_DEPTH_ATLAS_shared, value146.xy, value12.z)
                            + (depthAtlasSample54 + sum54));

                        depthAtlasX = (g_depthAtlas.SampleCmpLevelZero(SS_DEPTH_ATLAS_shared,
                            min(max(value134 * float2(0.991882, -0.657338) + value12.xy, cascadeBounds),
                            cascadeBounds1), value12.z) + sum55) * 0.04;
                    }
                    else
                    {
                        depthAtlasX = g_depthAtlas.SampleCmpLevelZero(SS_DEPTH_ATLAS_shared, value12.xy, value12.z);
                    }
                }
                else if (condition44)
                {
                    float cascadeParams7 = g_cascadeParams[value8].z;
                    float cascadeParams8 = g_cascadeParams[value8].w;
                    float sum56 = value133 * cascadeParams7 + cascadeParams8;
                    float2 value147 = max(min((value12.z * cascadeParams7 + cascadeParams8 - sum56) / sum56
                        * g_penumbraParams.x, g_penumbraParams.y) * cascadeParams, g_kernelSize.zw);
                    float4 value148 = min(max(value147.xyxy * float4(-0.978698, -0.0884121, -0.841121, 0.521165)
                        + value12.xyxy, cascadeBounds.xyxy), cascadeBounds1.xyxy);
                    float depthAtlasSample55 = g_depthAtlas.SampleCmpLevelZero(SS_DEPTH_ATLAS_shared, value148.xy,
                        value12.z);
                    float4 value149 = min(max(value147.xyxy * float4(-0.71746, -0.50322, -0.702933, 0.903134)
                        + value12.xyxy, cascadeBounds.xyxy), cascadeBounds1.xyxy);
                    float sum57 = g_depthAtlas.SampleCmpLevelZero(SS_DEPTH_ATLAS_shared, value149.xy, value12.z)
                        + (g_depthAtlas.SampleCmpLevelZero(SS_DEPTH_ATLAS_shared, value148.zw, value12.z)
                        + depthAtlasSample55);
                    float depthAtlasSample56 = g_depthAtlas.SampleCmpLevelZero(SS_DEPTH_ATLAS_shared, value149.zw,
                        value12.z);
                    float4 value150 = min(max(value147.xyxy * float4(-0.663198, 0.15482, -0.495102, -0.232887)
                        + value12.xyxy, cascadeBounds.xyxy), cascadeBounds1.xyxy);
                    float sum58 = g_depthAtlas.SampleCmpLevelZero(SS_DEPTH_ATLAS_shared, value150.zw, value12.z)
                        + (g_depthAtlas.SampleCmpLevelZero(SS_DEPTH_ATLAS_shared, value150.xy, value12.z)
                        + (depthAtlasSample56 + sum57));
                    float4 value151 = min(max(value147.xyxy * float4(-0.364238, -0.96179104, -0.345866, -0.564379)
                        + value12.xyxy, cascadeBounds.xyxy), cascadeBounds1.xyxy);
                    float depthAtlasSample57 = g_depthAtlas.SampleCmpLevelZero(SS_DEPTH_ATLAS_shared, value151.xy,
                        value12.z);
                    float4 value152 = min(max(value147.xyxy * float4(-0.325663, 0.64037, -0.182714, 0.321329)
                        + value12.xyxy, cascadeBounds.xyxy), cascadeBounds1.xyxy);
                    float sum59 = g_depthAtlas.SampleCmpLevelZero(SS_DEPTH_ATLAS_shared, value152.xy, value12.z)
                        + (g_depthAtlas.SampleCmpLevelZero(SS_DEPTH_ATLAS_shared, value151.zw, value12.z)
                        + (depthAtlasSample57 + sum58));
                    float depthAtlasSample58 = g_depthAtlas.SampleCmpLevelZero(SS_DEPTH_ATLAS_shared, value152.zw,
                        value12.z);
                    float4 value153 = min(max(value147.xyxy * float4(-0.142613, -0.0227363, -0.0564287, -0.36729)
                        + value12.xyxy, cascadeBounds.xyxy), cascadeBounds1.xyxy);
                    float sum60 = g_depthAtlas.SampleCmpLevelZero(SS_DEPTH_ATLAS_shared, value153.zw, value12.z)
                        + (g_depthAtlas.SampleCmpLevelZero(SS_DEPTH_ATLAS_shared, value153.xy, value12.z)
                        + (depthAtlasSample58 + sum59));
                    float4 value154 = min(max(value147.xyxy * float4(-0.0185858, 0.918882, 0.0381787, -0.728996)
                        + value12.xyxy, cascadeBounds.xyxy), cascadeBounds1.xyxy);
                    float depthAtlasSample59 = g_depthAtlas.SampleCmpLevelZero(SS_DEPTH_ATLAS_shared, value154.xy,
                        value12.z);
                    float4 value155 = min(max(value147.xyxy * float4(0.16599, 0.093112, 0.253639, 0.71953505)
                        + value12.xyxy, cascadeBounds.xyxy), cascadeBounds1.xyxy);
                    float sum61 = g_depthAtlas.SampleCmpLevelZero(SS_DEPTH_ATLAS_shared, value155.xy, value12.z)
                        + (g_depthAtlas.SampleCmpLevelZero(SS_DEPTH_ATLAS_shared, value154.zw, value12.z)
                        + (depthAtlasSample59 + sum60));
                    float depthAtlasSample60 = g_depthAtlas.SampleCmpLevelZero(SS_DEPTH_ATLAS_shared, value155.zw,
                        value12.z);
                    float4 value156 = min(max(value147.xyxy * float4(0.369549, -0.655019, 0.423627, 0.429975)
                        + value12.xyxy, cascadeBounds.xyxy), cascadeBounds1.xyxy);
                    float sum62 = g_depthAtlas.SampleCmpLevelZero(SS_DEPTH_ATLAS_shared, value156.zw, value12.z)
                        + (g_depthAtlas.SampleCmpLevelZero(SS_DEPTH_ATLAS_shared, value156.xy, value12.z)
                        + (depthAtlasSample60 + sum61));
                    float4 value157 = min(max(value147.xyxy * float4(0.530747, -0.364971, 0.566027, -0.94048893)
                        + value12.xyxy, cascadeBounds.xyxy), cascadeBounds1.xyxy);
                    float depthAtlasSample61 = g_depthAtlas.SampleCmpLevelZero(SS_DEPTH_ATLAS_shared, value157.xy,
                        value12.z);
                    float4 value158 = min(max(value147.xyxy * float4(0.639332, 0.0284127, 0.652089, 0.669668)
                        + value12.xyxy, cascadeBounds.xyxy), cascadeBounds1.xyxy);
                    float sum63 = g_depthAtlas.SampleCmpLevelZero(SS_DEPTH_ATLAS_shared, value158.xy, value12.z)
                        + (g_depthAtlas.SampleCmpLevelZero(SS_DEPTH_ATLAS_shared, value157.zw, value12.z)
                        + (depthAtlasSample61 + sum62));
                    float depthAtlasSample62 = g_depthAtlas.SampleCmpLevelZero(SS_DEPTH_ATLAS_shared, value158.zw,
                        value12.z);
                    float4 value159 = min(max(value147.xyxy * float4(0.773797, 0.345012, 0.968871, 0.840449)
                        + value12.xyxy, cascadeBounds.xyxy), cascadeBounds1.xyxy);
                    float sum64 = g_depthAtlas.SampleCmpLevelZero(SS_DEPTH_ATLAS_shared, value159.zw, value12.z)
                        + (g_depthAtlas.SampleCmpLevelZero(SS_DEPTH_ATLAS_shared, value159.xy, value12.z)
                        + (depthAtlasSample62 + sum63));

                    depthAtlasX = (g_depthAtlas.SampleCmpLevelZero(SS_DEPTH_ATLAS_shared,
                        min(max(value147 * float2(0.991882, -0.657338) + value12.xy, cascadeBounds), cascadeBounds1),
                        value12.z) + sum64) * 0.04;
                }
                else
                {
                    depthAtlasX = g_depthAtlas.SampleCmpLevelZero(SS_DEPTH_ATLAS_shared, value12.xy, value12.z);
                }
            }
            else if (!UseThreeCascades)
            {
                if (condition44)
                {
                    float cascadeParams9 = g_cascadeParams[value8].z;
                    float cascadeParams10 = g_cascadeParams[value8].w;
                    float sum65 = value133 * cascadeParams9 + cascadeParams10;
                    float value160 = min((value12.z * cascadeParams9 + cascadeParams10 - sum65) / sum65
                        * g_penumbraParams.x, g_penumbraParams.y);
                    float2 value161 = max(value160 * cascadeParams, g_kernelSize.zw);
                    float4 value162 = min(max(value161.xyxy * float4(-0.978698, -0.0884121, -0.841121, 0.521165)
                        + value12.xyxy, cascadeBounds.xyxy), cascadeBounds1.xyxy);
                    float depthAtlasSample63 = g_depthAtlas.SampleCmpLevelZero(SS_DEPTH_ATLAS_shared, value162.xy,
                        value12.z);
                    float4 value163 = min(max(value161.xyxy * float4(-0.71746, -0.50322, -0.702933, 0.903134)
                        + value12.xyxy, cascadeBounds.xyxy), cascadeBounds1.xyxy);
                    float sum66 = depthAtlasSample63
                        + g_depthAtlas.SampleCmpLevelZero(SS_DEPTH_ATLAS_shared, value162.zw, value12.z)
                        + g_depthAtlas.SampleCmpLevelZero(SS_DEPTH_ATLAS_shared, value163.xy, value12.z);
                    float depthAtlasSample64 = g_depthAtlas.SampleCmpLevelZero(SS_DEPTH_ATLAS_shared, value163.zw,
                        value12.z);
                    float4 value164 = min(max(value161.xyxy * float4(-0.663198, 0.15482, -0.495102, -0.232887)
                        + value12.xyxy, cascadeBounds.xyxy), cascadeBounds1.xyxy);
                    float sum67 = sum66 + depthAtlasSample64
                        + g_depthAtlas.SampleCmpLevelZero(SS_DEPTH_ATLAS_shared, value164.xy, value12.z)
                        + g_depthAtlas.SampleCmpLevelZero(SS_DEPTH_ATLAS_shared, value164.zw, value12.z);
                    float4 value165 = min(max(value161.xyxy * float4(-0.364238, -0.96179104, -0.345866, -0.564379)
                        + value12.xyxy, cascadeBounds.xyxy), cascadeBounds1.xyxy);
                    float depthAtlasSample65 = g_depthAtlas.SampleCmpLevelZero(SS_DEPTH_ATLAS_shared, value165.xy,
                        value12.z);
                    float4 value166 = min(max(value161.xyxy * float4(-0.325663, 0.64037, -0.182714, 0.321329)
                        + value12.xyxy, cascadeBounds.xyxy), cascadeBounds1.xyxy);
                    float sum68 = sum67 + depthAtlasSample65
                        + g_depthAtlas.SampleCmpLevelZero(SS_DEPTH_ATLAS_shared, value165.zw, value12.z)
                        + g_depthAtlas.SampleCmpLevelZero(SS_DEPTH_ATLAS_shared, value166.xy, value12.z);
                    float depthAtlasSample66 = g_depthAtlas.SampleCmpLevelZero(SS_DEPTH_ATLAS_shared, value166.zw,
                        value12.z);
                    float4 value167 = min(max(value161.xyxy * float4(-0.142613, -0.0227363, -0.0564287, -0.36729)
                        + value12.xyxy, cascadeBounds.xyxy), cascadeBounds1.xyxy);
                    float sum69 = sum68 + depthAtlasSample66
                        + g_depthAtlas.SampleCmpLevelZero(SS_DEPTH_ATLAS_shared, value167.xy, value12.z)
                        + g_depthAtlas.SampleCmpLevelZero(SS_DEPTH_ATLAS_shared, value167.zw, value12.z);
                    float4 value168 = min(max(value161.xyxy * float4(-0.0185858, 0.918882, 0.0381787, -0.728996)
                        + value12.xyxy, cascadeBounds.xyxy), cascadeBounds1.xyxy);
                    float depthAtlasSample67 = g_depthAtlas.SampleCmpLevelZero(SS_DEPTH_ATLAS_shared, value168.xy,
                        value12.z);
                    float4 value169 = min(max(value161.xyxy * float4(0.16599, 0.093112, 0.253639, 0.71953505)
                        + value12.xyxy, cascadeBounds.xyxy), cascadeBounds1.xyxy);
                    float sum70 = sum69 + depthAtlasSample67
                        + g_depthAtlas.SampleCmpLevelZero(SS_DEPTH_ATLAS_shared, value168.zw, value12.z)
                        + g_depthAtlas.SampleCmpLevelZero(SS_DEPTH_ATLAS_shared, value169.xy, value12.z);
                    float depthAtlasSample68 = g_depthAtlas.SampleCmpLevelZero(SS_DEPTH_ATLAS_shared, value169.zw,
                        value12.z);
                    float4 value170 = min(max(value161.xyxy * float4(0.369549, -0.655019, 0.423627, 0.429975)
                        + value12.xyxy, cascadeBounds.xyxy), cascadeBounds1.xyxy);
                    float sum71 = sum70 + depthAtlasSample68
                        + g_depthAtlas.SampleCmpLevelZero(SS_DEPTH_ATLAS_shared, value170.xy, value12.z)
                        + g_depthAtlas.SampleCmpLevelZero(SS_DEPTH_ATLAS_shared, value170.zw, value12.z);
                    float4 value171 = min(max(value161.xyxy * float4(0.530747, -0.364971, 0.566027, -0.94048893)
                        + value12.xyxy, cascadeBounds.xyxy), cascadeBounds1.xyxy);
                    float depthAtlasSample69 = g_depthAtlas.SampleCmpLevelZero(SS_DEPTH_ATLAS_shared, value171.xy,
                        value12.z);
                    float4 value172 = min(max(value161.xyxy * float4(0.639332, 0.0284127, 0.652089, 0.669668)
                        + value12.xyxy, cascadeBounds.xyxy), cascadeBounds1.xyxy);
                    float sum72 = sum71 + depthAtlasSample69
                        + g_depthAtlas.SampleCmpLevelZero(SS_DEPTH_ATLAS_shared, value171.zw, value12.z)
                        + g_depthAtlas.SampleCmpLevelZero(SS_DEPTH_ATLAS_shared, value172.xy, value12.z);
                    float depthAtlasSample70 = g_depthAtlas.SampleCmpLevelZero(SS_DEPTH_ATLAS_shared, value172.zw,
                        value12.z);
                    float4 value173 = min(max(value161.xyxy * float4(0.773797, 0.345012, 0.968871, 0.840449)
                        + value12.xyxy, cascadeBounds.xyxy), cascadeBounds1.xyxy);
                    float sum73 = sum72 + depthAtlasSample70
                        + g_depthAtlas.SampleCmpLevelZero(SS_DEPTH_ATLAS_shared, value173.xy, value12.z)
                        + g_depthAtlas.SampleCmpLevelZero(SS_DEPTH_ATLAS_shared, value173.zw, value12.z);

                    if (0.0 < value10)
                    {
                        bool condition45 = value9 == 3;
                        float3 value174 = value9 == 0 ? sum22 : value9 == 1 ? sum23 : value9 == 2 ? sum24 : condition45
                            ? sum25 : sum26;
                        float2 value175 = max(value160 * g_cascadeParams[value9].xy, g_kernelSize.zw);
                        float2 cascadeBounds4 = g_cascadeBounds[value9].xy;
                        float2 cascadeBounds5 = g_cascadeBounds[value9].zw;
                        float4 value176 = min(max(value175.xyxy * float4(-0.978698, -0.0884121, -0.841121, 0.521165)
                            + value174.xyxy, cascadeBounds4.xyxy), cascadeBounds5.xyxy);
                        float depthAtlasSample71 = g_depthAtlas.SampleCmpLevelZero(SS_DEPTH_ATLAS_shared, value176.xy,
                            value174.z);
                        float4 value177 = min(max(value175.xyxy * float4(-0.71746, -0.50322, -0.702933, 0.903134)
                            + value174.xyxy, cascadeBounds4.xyxy), cascadeBounds5.xyxy);
                        float sum74 = g_depthAtlas.SampleCmpLevelZero(SS_DEPTH_ATLAS_shared, value177.xy, value174.z)
                            + (g_depthAtlas.SampleCmpLevelZero(SS_DEPTH_ATLAS_shared, value176.zw, value174.z)
                            + depthAtlasSample71);
                        float depthAtlasSample72 = g_depthAtlas.SampleCmpLevelZero(SS_DEPTH_ATLAS_shared, value177.zw,
                            value174.z);
                        float4 value178 = min(max(value175.xyxy * float4(-0.663198, 0.15482, -0.495102, -0.232887)
                            + value174.xyxy, cascadeBounds4.xyxy), cascadeBounds5.xyxy);
                        float sum75 = g_depthAtlas.SampleCmpLevelZero(SS_DEPTH_ATLAS_shared, value178.zw, value174.z)
                            + (g_depthAtlas.SampleCmpLevelZero(SS_DEPTH_ATLAS_shared, value178.xy, value174.z)
                            + (depthAtlasSample72 + sum74));
                        float4 value179 = min(max(value175.xyxy * float4(-0.364238, -0.96179104, -0.345866, -0.564379)
                            + value174.xyxy, cascadeBounds4.xyxy), cascadeBounds5.xyxy);
                        float depthAtlasSample73 = g_depthAtlas.SampleCmpLevelZero(SS_DEPTH_ATLAS_shared, value179.xy,
                            value174.z);
                        float4 value180 = min(max(value175.xyxy * float4(-0.325663, 0.64037, -0.182714, 0.321329)
                            + value174.xyxy, cascadeBounds4.xyxy), cascadeBounds5.xyxy);
                        float sum76 = g_depthAtlas.SampleCmpLevelZero(SS_DEPTH_ATLAS_shared, value180.xy, value174.z)
                            + (g_depthAtlas.SampleCmpLevelZero(SS_DEPTH_ATLAS_shared, value179.zw, value174.z)
                            + (depthAtlasSample73 + sum75));
                        float depthAtlasSample74 = g_depthAtlas.SampleCmpLevelZero(SS_DEPTH_ATLAS_shared, value180.zw,
                            value174.z);
                        float4 value181 = min(max(value175.xyxy * float4(-0.142613, -0.0227363, -0.0564287, -0.36729)
                            + value174.xyxy, cascadeBounds4.xyxy), cascadeBounds5.xyxy);
                        float sum77 = g_depthAtlas.SampleCmpLevelZero(SS_DEPTH_ATLAS_shared, value181.zw, value174.z)
                            + (g_depthAtlas.SampleCmpLevelZero(SS_DEPTH_ATLAS_shared, value181.xy, value174.z)
                            + (depthAtlasSample74 + sum76));
                        float4 value182 = min(max(value175.xyxy * float4(-0.0185858, 0.918882, 0.0381787, -0.728996)
                            + value174.xyxy, cascadeBounds4.xyxy), cascadeBounds5.xyxy);
                        float depthAtlasSample75 = g_depthAtlas.SampleCmpLevelZero(SS_DEPTH_ATLAS_shared, value182.xy,
                            value174.z);
                        float4 value183 = min(max(value175.xyxy * float4(0.16599, 0.093112, 0.253639, 0.71953505)
                            + value174.xyxy, cascadeBounds4.xyxy), cascadeBounds5.xyxy);
                        float sum78 = g_depthAtlas.SampleCmpLevelZero(SS_DEPTH_ATLAS_shared, value183.xy, value174.z)
                            + (g_depthAtlas.SampleCmpLevelZero(SS_DEPTH_ATLAS_shared, value182.zw, value174.z)
                            + (depthAtlasSample75 + sum77));
                        float depthAtlasSample76 = g_depthAtlas.SampleCmpLevelZero(SS_DEPTH_ATLAS_shared, value183.zw,
                            value174.z);
                        float4 value184 = min(max(value175.xyxy * float4(0.369549, -0.655019, 0.423627, 0.429975)
                            + value174.xyxy, cascadeBounds4.xyxy), cascadeBounds5.xyxy);
                        float sum79 = g_depthAtlas.SampleCmpLevelZero(SS_DEPTH_ATLAS_shared, value184.zw, value174.z)
                            + (g_depthAtlas.SampleCmpLevelZero(SS_DEPTH_ATLAS_shared, value184.xy, value174.z)
                            + (depthAtlasSample76 + sum78));
                        float4 value185 = min(max(value175.xyxy * float4(0.530747, -0.364971, 0.566027, -0.94048893)
                            + value174.xyxy, cascadeBounds4.xyxy), cascadeBounds5.xyxy);
                        float depthAtlasSample77 = g_depthAtlas.SampleCmpLevelZero(SS_DEPTH_ATLAS_shared, value185.xy,
                            value174.z);
                        float4 value186 = min(max(value175.xyxy * float4(0.639332, 0.0284127, 0.652089, 0.669668)
                            + value174.xyxy, cascadeBounds4.xyxy), cascadeBounds5.xyxy);
                        float sum80 = g_depthAtlas.SampleCmpLevelZero(SS_DEPTH_ATLAS_shared, value186.xy, value174.z)
                            + (g_depthAtlas.SampleCmpLevelZero(SS_DEPTH_ATLAS_shared, value185.zw, value174.z)
                            + (depthAtlasSample77 + sum79));
                        float depthAtlasSample78 = g_depthAtlas.SampleCmpLevelZero(SS_DEPTH_ATLAS_shared, value186.zw,
                            value174.z);
                        float4 value187 = min(max(value175.xyxy * float4(0.773797, 0.345012, 0.968871, 0.840449)
                            + value174.xyxy, cascadeBounds4.xyxy), cascadeBounds5.xyxy);
                        float sum81 = g_depthAtlas.SampleCmpLevelZero(SS_DEPTH_ATLAS_shared, value187.zw, value174.z)
                            + (g_depthAtlas.SampleCmpLevelZero(SS_DEPTH_ATLAS_shared, value187.xy, value174.z)
                            + (depthAtlasSample78 + sum80));

                        depthAtlasX1 = (g_depthAtlas.SampleCmpLevelZero(SS_DEPTH_ATLAS_shared,
                            min(max(value175 * float2(0.991882, -0.657338) + value174.xy, cascadeBounds4),
                            cascadeBounds5), value174.z) + sum81) * 0.04;
                    }
                    else
                    {
                        depthAtlasX1 = 1.0;
                    }

                    depthAtlasX2 = (sum73 + g_depthAtlas.SampleCmpLevelZero(SS_DEPTH_ATLAS_shared,
                        min(max(value161 * float2(0.991882, -0.657338) + value12.xy, cascadeBounds), cascadeBounds1),
                        value12.z)) * 0.04;
                }
                else
                {
                    float depthAtlasSample79 = g_depthAtlas.SampleCmpLevelZero(SS_DEPTH_ATLAS_shared, value12.xy,
                        value12.z);

                    depthAtlasX2 = depthAtlasSample79;
                    depthAtlasX1 = depthAtlasSample79;
                }
            }
        }
        else if (IntercascadeBlending && !UseThreeCascades)
        {
            float depthAtlasX4, depthAtlasX3;

            if (condition43)
            {
                float cascadeParams11 = g_cascadeParams[value8].z;
                float cascadeParams12 = g_cascadeParams[value8].w;
                float sum82 = value114 * cascadeParams11 + cascadeParams12;
                float value188 = min((value12.z * cascadeParams11 + cascadeParams12 - sum82) / sum82
                    * g_penumbraParams.x, g_penumbraParams.y);
                float2 value189 = max(value188 * cascadeParams, g_kernelSize.zw);
                float4 value190 = min(max(value189.xyxy * float4(-0.512634, 0.578115, 0.0401603, 0.366545)
                    + value12.xyxy, cascadeBounds.xyxy), cascadeBounds1.xyxy);
                float sum83 = g_depthAtlas.SampleCmpLevelZero(SS_DEPTH_ATLAS_shared, value190.xy, value12.z)
                    + g_depthAtlas.SampleCmpLevelZero(SS_DEPTH_ATLAS_shared, value190.zw, value12.z);
                float4 value191 = min(max(value189.xyxy * float4(-0.106727, 0.770193, 0.346231, 0.686211)
                    + value12.xyxy, cascadeBounds.xyxy), cascadeBounds1.xyxy);
                float depthAtlasSample80 = g_depthAtlas.SampleCmpLevelZero(SS_DEPTH_ATLAS_shared, value191.xy,
                    value12.z);
                float4 value192 = min(max(value189.xyxy * float4(-0.444221, -0.627103, 0.441198, -0.659625)
                    + value12.xyxy, cascadeBounds.xyxy), cascadeBounds1.xyxy);
                float sum84 = sum83 + depthAtlasSample80
                    + g_depthAtlas.SampleCmpLevelZero(SS_DEPTH_ATLAS_shared, value191.zw, value12.z)
                    + g_depthAtlas.SampleCmpLevelZero(SS_DEPTH_ATLAS_shared, value192.xy, value12.z);
                float depthAtlasSample81 = g_depthAtlas.SampleCmpLevelZero(SS_DEPTH_ATLAS_shared, value192.zw,
                    value12.z);
                float4 value193 = min(max(value189.xyxy * float4(0.0641413, -0.352609, -0.030447, -0.775235)
                    + value12.xyxy, cascadeBounds.xyxy), cascadeBounds1.xyxy);
                float sum85 = sum84 + depthAtlasSample81
                    + g_depthAtlas.SampleCmpLevelZero(SS_DEPTH_ATLAS_shared, value193.xy, value12.z)
                    + g_depthAtlas.SampleCmpLevelZero(SS_DEPTH_ATLAS_shared, value193.zw, value12.z);
                float4 value194 = min(max(value189.xyxy * float4(-0.750843, 0.181926, 0.341729, 0.108233)
                    + value12.xyxy, cascadeBounds.xyxy), cascadeBounds1.xyxy);
                float depthAtlasSample82 = g_depthAtlas.SampleCmpLevelZero(SS_DEPTH_ATLAS_shared, value194.xy,
                    value12.z);
                float4 value195 = min(max(value189.xyxy * float4(-0.730512, -0.266452, 0.50023, -0.30106)
                    + value12.xyxy, cascadeBounds.xyxy), cascadeBounds1.xyxy);
                float sum86 = sum85 + depthAtlasSample82
                    + g_depthAtlas.SampleCmpLevelZero(SS_DEPTH_ATLAS_shared, value194.zw, value12.z)
                    + g_depthAtlas.SampleCmpLevelZero(SS_DEPTH_ATLAS_shared, value195.xy, value12.z);
                float depthAtlasSample83 = g_depthAtlas.SampleCmpLevelZero(SS_DEPTH_ATLAS_shared, value195.zw,
                    value12.z);
                float4 value196 = min(max(value189.xyxy * float4(0.670724, 0.389655, -0.316059, 0.190378)
                    + value12.xyxy, cascadeBounds.xyxy), cascadeBounds1.xyxy);
                float sum87 = sum86 + depthAtlasSample83
                    + g_depthAtlas.SampleCmpLevelZero(SS_DEPTH_ATLAS_shared, value196.xy, value12.z)
                    + g_depthAtlas.SampleCmpLevelZero(SS_DEPTH_ATLAS_shared, value196.zw, value12.z);
                float4 value197 = min(max(value189.xyxy * float4(-0.305232, -0.206824, 0.789564, -0.081073)
                    + value12.xyxy, cascadeBounds.xyxy), cascadeBounds1.xyxy);

                if (0.0 < value10)
                {
                    bool condition46 = value9 == 3;
                    float3 value198 = value9 == 0 ? sum22 : value9 == 1 ? sum23 : value9 == 2 ? sum24 : condition46
                        ? sum25 : sum26;
                    float2 value199 = max(value188 * g_cascadeParams[value9].xy, g_kernelSize.zw);
                    float2 cascadeBounds6 = g_cascadeBounds[value9].xy;
                    float2 cascadeBounds7 = g_cascadeBounds[value9].zw;
                    float4 value200 = min(max(value199.xyxy * float4(-0.512634, 0.578115, 0.0401603, 0.366545)
                        + value198.xyxy, cascadeBounds6.xyxy), cascadeBounds7.xyxy);
                    float sum88 = g_depthAtlas.SampleCmpLevelZero(SS_DEPTH_ATLAS_shared, value200.zw, value198.z)
                        + g_depthAtlas.SampleCmpLevelZero(SS_DEPTH_ATLAS_shared, value200.xy, value198.z);
                    float4 value201 = min(max(value199.xyxy * float4(-0.106727, 0.770193, 0.346231, 0.686211)
                        + value198.xyxy, cascadeBounds6.xyxy), cascadeBounds7.xyxy);
                    float depthAtlasSample84 = g_depthAtlas.SampleCmpLevelZero(SS_DEPTH_ATLAS_shared, value201.xy,
                        value198.z);
                    float4 value202 = min(max(value199.xyxy * float4(-0.444221, -0.627103, 0.441198, -0.659625)
                        + value198.xyxy, cascadeBounds6.xyxy), cascadeBounds7.xyxy);
                    float sum89 = g_depthAtlas.SampleCmpLevelZero(SS_DEPTH_ATLAS_shared, value202.xy, value198.z)
                        + (g_depthAtlas.SampleCmpLevelZero(SS_DEPTH_ATLAS_shared, value201.zw, value198.z)
                        + (depthAtlasSample84 + sum88));
                    float depthAtlasSample85 = g_depthAtlas.SampleCmpLevelZero(SS_DEPTH_ATLAS_shared, value202.zw,
                        value198.z);
                    float4 value203 = min(max(value199.xyxy * float4(0.0641413, -0.352609, -0.030447, -0.775235)
                        + value198.xyxy, cascadeBounds6.xyxy), cascadeBounds7.xyxy);
                    float sum90 = g_depthAtlas.SampleCmpLevelZero(SS_DEPTH_ATLAS_shared, value203.zw, value198.z)
                        + (g_depthAtlas.SampleCmpLevelZero(SS_DEPTH_ATLAS_shared, value203.xy, value198.z)
                        + (depthAtlasSample85 + sum89));
                    float4 value204 = min(max(value199.xyxy * float4(-0.750843, 0.181926, 0.341729, 0.108233)
                        + value198.xyxy, cascadeBounds6.xyxy), cascadeBounds7.xyxy);
                    float depthAtlasSample86 = g_depthAtlas.SampleCmpLevelZero(SS_DEPTH_ATLAS_shared, value204.xy,
                        value198.z);
                    float4 value205 = min(max(value199.xyxy * float4(-0.730512, -0.266452, 0.50023, -0.30106)
                        + value198.xyxy, cascadeBounds6.xyxy), cascadeBounds7.xyxy);
                    float sum91 = g_depthAtlas.SampleCmpLevelZero(SS_DEPTH_ATLAS_shared, value205.xy, value198.z)
                        + (g_depthAtlas.SampleCmpLevelZero(SS_DEPTH_ATLAS_shared, value204.zw, value198.z)
                        + (depthAtlasSample86 + sum90));
                    float depthAtlasSample87 = g_depthAtlas.SampleCmpLevelZero(SS_DEPTH_ATLAS_shared, value205.zw,
                        value198.z);
                    float4 value206 = min(max(value199.xyxy * float4(0.670724, 0.389655, -0.316059, 0.190378)
                        + value198.xyxy, cascadeBounds6.xyxy), cascadeBounds7.xyxy);
                    float sum92 = g_depthAtlas.SampleCmpLevelZero(SS_DEPTH_ATLAS_shared, value206.zw, value198.z)
                        + (g_depthAtlas.SampleCmpLevelZero(SS_DEPTH_ATLAS_shared, value206.xy, value198.z)
                        + (depthAtlasSample87 + sum91));
                    float4 value207 = min(max(value199.xyxy * float4(-0.305232, -0.206824, 0.789564, -0.081073)
                        + value198.xyxy, cascadeBounds6.xyxy), cascadeBounds7.xyxy);

                    depthAtlasX3 = (g_depthAtlas.SampleCmpLevelZero(SS_DEPTH_ATLAS_shared, value207.zw, value198.z)
                        + (g_depthAtlas.SampleCmpLevelZero(SS_DEPTH_ATLAS_shared, value207.xy, value198.z) + sum92))
                        * 0.0625;
                }
                else
                {
                    depthAtlasX3 = 1.0;
                }

                depthAtlasX4 = (sum87 + g_depthAtlas.SampleCmpLevelZero(SS_DEPTH_ATLAS_shared, value197.xy, value12.z)
                    + g_depthAtlas.SampleCmpLevelZero(SS_DEPTH_ATLAS_shared, value197.zw, value12.z)) * 0.0625;
            }
            else
            {
                float depthAtlasSample88 = g_depthAtlas.SampleCmpLevelZero(SS_DEPTH_ATLAS_shared, value12.xy,
                    value12.z);

                depthAtlasX4 = depthAtlasSample88;
                depthAtlasX3 = depthAtlasSample88;
            }

            depthAtlasX = lerp(depthAtlasX4, depthAtlasX3, value10);
        }

        if (IntercascadeBlending)
        {
            float depthAtlasX6, depthAtlasX5;

            if (!LowQuality)
            {
                if (!UseThreeCascades)
                {
                    depthAtlasX = lerp(depthAtlasX2, depthAtlasX1, value10);
                }
                else if (condition44)
                {
                    float cascadeParams13 = g_cascadeParams[value8].z;
                    float cascadeParams14 = g_cascadeParams[value8].w;
                    float sum93 = value133 * cascadeParams13 + cascadeParams14;
                    float value208 = min((value12.z * cascadeParams13 + cascadeParams14 - sum93) / sum93
                        * g_penumbraParams.x, g_penumbraParams.y);
                    float2 value209 = max(value208 * cascadeParams, g_kernelSize.zw);
                    float4 value210 = min(max(value209.xyxy * float4(-0.978698, -0.0884121, -0.841121, 0.521165)
                        + value12.xyxy, cascadeBounds.xyxy), cascadeBounds1.xyxy);
                    float depthAtlasSample89 = g_depthAtlas.SampleCmpLevelZero(SS_DEPTH_ATLAS_shared, value210.xy,
                        value12.z);
                    float4 value211 = min(max(value209.xyxy * float4(-0.71746, -0.50322, -0.702933, 0.903134)
                        + value12.xyxy, cascadeBounds.xyxy), cascadeBounds1.xyxy);
                    float sum94 = depthAtlasSample89
                        + g_depthAtlas.SampleCmpLevelZero(SS_DEPTH_ATLAS_shared, value210.zw, value12.z)
                        + g_depthAtlas.SampleCmpLevelZero(SS_DEPTH_ATLAS_shared, value211.xy, value12.z);
                    float depthAtlasSample90 = g_depthAtlas.SampleCmpLevelZero(SS_DEPTH_ATLAS_shared, value211.zw,
                        value12.z);
                    float4 value212 = min(max(value209.xyxy * float4(-0.663198, 0.15482, -0.495102, -0.232887)
                        + value12.xyxy, cascadeBounds.xyxy), cascadeBounds1.xyxy);
                    float sum95 = sum94 + depthAtlasSample90
                        + g_depthAtlas.SampleCmpLevelZero(SS_DEPTH_ATLAS_shared, value212.xy, value12.z)
                        + g_depthAtlas.SampleCmpLevelZero(SS_DEPTH_ATLAS_shared, value212.zw, value12.z);
                    float4 value213 = min(max(value209.xyxy * float4(-0.364238, -0.96179104, -0.345866, -0.564379)
                        + value12.xyxy, cascadeBounds.xyxy), cascadeBounds1.xyxy);
                    float depthAtlasSample91 = g_depthAtlas.SampleCmpLevelZero(SS_DEPTH_ATLAS_shared, value213.xy,
                        value12.z);
                    float4 value214 = min(max(value209.xyxy * float4(-0.325663, 0.64037, -0.182714, 0.321329)
                        + value12.xyxy, cascadeBounds.xyxy), cascadeBounds1.xyxy);
                    float sum96 = sum95 + depthAtlasSample91
                        + g_depthAtlas.SampleCmpLevelZero(SS_DEPTH_ATLAS_shared, value213.zw, value12.z)
                        + g_depthAtlas.SampleCmpLevelZero(SS_DEPTH_ATLAS_shared, value214.xy, value12.z);
                    float depthAtlasSample92 = g_depthAtlas.SampleCmpLevelZero(SS_DEPTH_ATLAS_shared, value214.zw,
                        value12.z);
                    float4 value215 = min(max(value209.xyxy * float4(-0.142613, -0.0227363, -0.0564287, -0.36729)
                        + value12.xyxy, cascadeBounds.xyxy), cascadeBounds1.xyxy);
                    float sum97 = sum96 + depthAtlasSample92
                        + g_depthAtlas.SampleCmpLevelZero(SS_DEPTH_ATLAS_shared, value215.xy, value12.z)
                        + g_depthAtlas.SampleCmpLevelZero(SS_DEPTH_ATLAS_shared, value215.zw, value12.z);
                    float4 value216 = min(max(value209.xyxy * float4(-0.0185858, 0.918882, 0.0381787, -0.728996)
                        + value12.xyxy, cascadeBounds.xyxy), cascadeBounds1.xyxy);
                    float depthAtlasSample93 = g_depthAtlas.SampleCmpLevelZero(SS_DEPTH_ATLAS_shared, value216.xy,
                        value12.z);
                    float4 value217 = min(max(value209.xyxy * float4(0.16599, 0.093112, 0.253639, 0.71953505)
                        + value12.xyxy, cascadeBounds.xyxy), cascadeBounds1.xyxy);
                    float sum98 = sum97 + depthAtlasSample93
                        + g_depthAtlas.SampleCmpLevelZero(SS_DEPTH_ATLAS_shared, value216.zw, value12.z)
                        + g_depthAtlas.SampleCmpLevelZero(SS_DEPTH_ATLAS_shared, value217.xy, value12.z);
                    float depthAtlasSample94 = g_depthAtlas.SampleCmpLevelZero(SS_DEPTH_ATLAS_shared, value217.zw,
                        value12.z);
                    float4 value218 = min(max(value209.xyxy * float4(0.369549, -0.655019, 0.423627, 0.429975)
                        + value12.xyxy, cascadeBounds.xyxy), cascadeBounds1.xyxy);
                    float sum99 = sum98 + depthAtlasSample94
                        + g_depthAtlas.SampleCmpLevelZero(SS_DEPTH_ATLAS_shared, value218.xy, value12.z)
                        + g_depthAtlas.SampleCmpLevelZero(SS_DEPTH_ATLAS_shared, value218.zw, value12.z);
                    float4 value219 = min(max(value209.xyxy * float4(0.530747, -0.364971, 0.566027, -0.94048893)
                        + value12.xyxy, cascadeBounds.xyxy), cascadeBounds1.xyxy);
                    float depthAtlasSample95 = g_depthAtlas.SampleCmpLevelZero(SS_DEPTH_ATLAS_shared, value219.xy,
                        value12.z);
                    float4 value220 = min(max(value209.xyxy * float4(0.639332, 0.0284127, 0.652089, 0.669668)
                        + value12.xyxy, cascadeBounds.xyxy), cascadeBounds1.xyxy);
                    float sum100 = sum99 + depthAtlasSample95
                        + g_depthAtlas.SampleCmpLevelZero(SS_DEPTH_ATLAS_shared, value219.zw, value12.z)
                        + g_depthAtlas.SampleCmpLevelZero(SS_DEPTH_ATLAS_shared, value220.xy, value12.z);
                    float depthAtlasSample96 = g_depthAtlas.SampleCmpLevelZero(SS_DEPTH_ATLAS_shared, value220.zw,
                        value12.z);
                    float4 value221 = min(max(value209.xyxy * float4(0.773797, 0.345012, 0.968871, 0.840449)
                        + value12.xyxy, cascadeBounds.xyxy), cascadeBounds1.xyxy);
                    float sum101 = sum100 + depthAtlasSample96
                        + g_depthAtlas.SampleCmpLevelZero(SS_DEPTH_ATLAS_shared, value221.xy, value12.z)
                        + g_depthAtlas.SampleCmpLevelZero(SS_DEPTH_ATLAS_shared, value221.zw, value12.z);

                    if (0.0 < value10)
                    {
                        float3 value222 = value9 == 0 ? sum22 : value9 == 1 ? sum23 : sum24;
                        float2 value223 = max(value208 * g_cascadeParams[value9].xy, g_kernelSize.zw);
                        float2 cascadeBounds8 = g_cascadeBounds[value9].xy;
                        float2 cascadeBounds9 = g_cascadeBounds[value9].zw;
                        float4 value224 = min(max(value223.xyxy * float4(-0.978698, -0.0884121, -0.841121, 0.521165)
                            + value222.xyxy, cascadeBounds8.xyxy), cascadeBounds9.xyxy);
                        float depthAtlasSample97 = g_depthAtlas.SampleCmpLevelZero(SS_DEPTH_ATLAS_shared, value224.xy,
                            value222.z);
                        float4 value225 = min(max(value223.xyxy * float4(-0.71746, -0.50322, -0.702933, 0.903134)
                            + value222.xyxy, cascadeBounds8.xyxy), cascadeBounds9.xyxy);
                        float sum102 = g_depthAtlas.SampleCmpLevelZero(SS_DEPTH_ATLAS_shared, value225.xy, value222.z)
                            + (g_depthAtlas.SampleCmpLevelZero(SS_DEPTH_ATLAS_shared, value224.zw, value222.z)
                            + depthAtlasSample97);
                        float depthAtlasSample98 = g_depthAtlas.SampleCmpLevelZero(SS_DEPTH_ATLAS_shared, value225.zw,
                            value222.z);
                        float4 value226 = min(max(value223.xyxy * float4(-0.663198, 0.15482, -0.495102, -0.232887)
                            + value222.xyxy, cascadeBounds8.xyxy), cascadeBounds9.xyxy);
                        float sum103 = g_depthAtlas.SampleCmpLevelZero(SS_DEPTH_ATLAS_shared, value226.zw, value222.z)
                            + (g_depthAtlas.SampleCmpLevelZero(SS_DEPTH_ATLAS_shared, value226.xy, value222.z)
                            + (depthAtlasSample98 + sum102));
                        float4 value227 = min(max(value223.xyxy * float4(-0.364238, -0.96179104, -0.345866, -0.564379)
                            + value222.xyxy, cascadeBounds8.xyxy), cascadeBounds9.xyxy);
                        float depthAtlasSample99 = g_depthAtlas.SampleCmpLevelZero(SS_DEPTH_ATLAS_shared, value227.xy,
                            value222.z);
                        float4 value228 = min(max(value223.xyxy * float4(-0.325663, 0.64037, -0.182714, 0.321329)
                            + value222.xyxy, cascadeBounds8.xyxy), cascadeBounds9.xyxy);
                        float sum104 = g_depthAtlas.SampleCmpLevelZero(SS_DEPTH_ATLAS_shared, value228.xy, value222.z)
                            + (g_depthAtlas.SampleCmpLevelZero(SS_DEPTH_ATLAS_shared, value227.zw, value222.z)
                            + (depthAtlasSample99 + sum103));
                        float depthAtlasSample100 = g_depthAtlas.SampleCmpLevelZero(SS_DEPTH_ATLAS_shared, value228.zw,
                            value222.z);
                        float4 value229 = min(max(value223.xyxy * float4(-0.142613, -0.0227363, -0.0564287, -0.36729)
                            + value222.xyxy, cascadeBounds8.xyxy), cascadeBounds9.xyxy);
                        float sum105 = g_depthAtlas.SampleCmpLevelZero(SS_DEPTH_ATLAS_shared, value229.zw, value222.z)
                            + (g_depthAtlas.SampleCmpLevelZero(SS_DEPTH_ATLAS_shared, value229.xy, value222.z)
                            + (depthAtlasSample100 + sum104));
                        float4 value230 = min(max(value223.xyxy * float4(-0.0185858, 0.918882, 0.0381787, -0.728996)
                            + value222.xyxy, cascadeBounds8.xyxy), cascadeBounds9.xyxy);
                        float depthAtlasSample101 = g_depthAtlas.SampleCmpLevelZero(SS_DEPTH_ATLAS_shared, value230.xy,
                            value222.z);
                        float4 value231 = min(max(value223.xyxy * float4(0.16599, 0.093112, 0.253639, 0.71953505)
                            + value222.xyxy, cascadeBounds8.xyxy), cascadeBounds9.xyxy);
                        float sum106 = g_depthAtlas.SampleCmpLevelZero(SS_DEPTH_ATLAS_shared, value231.xy, value222.z)
                            + (g_depthAtlas.SampleCmpLevelZero(SS_DEPTH_ATLAS_shared, value230.zw, value222.z)
                            + (depthAtlasSample101 + sum105));
                        float depthAtlasSample102 = g_depthAtlas.SampleCmpLevelZero(SS_DEPTH_ATLAS_shared, value231.zw,
                            value222.z);
                        float4 value232 = min(max(value223.xyxy * float4(0.369549, -0.655019, 0.423627, 0.429975)
                            + value222.xyxy, cascadeBounds8.xyxy), cascadeBounds9.xyxy);
                        float sum107 = g_depthAtlas.SampleCmpLevelZero(SS_DEPTH_ATLAS_shared, value232.zw, value222.z)
                            + (g_depthAtlas.SampleCmpLevelZero(SS_DEPTH_ATLAS_shared, value232.xy, value222.z)
                            + (depthAtlasSample102 + sum106));
                        float4 value233 = min(max(value223.xyxy * float4(0.530747, -0.364971, 0.566027, -0.94048893)
                            + value222.xyxy, cascadeBounds8.xyxy), cascadeBounds9.xyxy);
                        float depthAtlasSample103 = g_depthAtlas.SampleCmpLevelZero(SS_DEPTH_ATLAS_shared, value233.xy,
                            value222.z);
                        float4 value234 = min(max(value223.xyxy * float4(0.639332, 0.0284127, 0.652089, 0.669668)
                            + value222.xyxy, cascadeBounds8.xyxy), cascadeBounds9.xyxy);
                        float sum108 = g_depthAtlas.SampleCmpLevelZero(SS_DEPTH_ATLAS_shared, value234.xy, value222.z)
                            + (g_depthAtlas.SampleCmpLevelZero(SS_DEPTH_ATLAS_shared, value233.zw, value222.z)
                            + (depthAtlasSample103 + sum107));
                        float depthAtlasSample104 = g_depthAtlas.SampleCmpLevelZero(SS_DEPTH_ATLAS_shared, value234.zw,
                            value222.z);
                        float4 value235 = min(max(value223.xyxy * float4(0.773797, 0.345012, 0.968871, 0.840449)
                            + value222.xyxy, cascadeBounds8.xyxy), cascadeBounds9.xyxy);
                        float sum109 = g_depthAtlas.SampleCmpLevelZero(SS_DEPTH_ATLAS_shared, value235.zw, value222.z)
                            + (g_depthAtlas.SampleCmpLevelZero(SS_DEPTH_ATLAS_shared, value235.xy, value222.z)
                            + (depthAtlasSample104 + sum108));

                        depthAtlasX5 = (g_depthAtlas.SampleCmpLevelZero(SS_DEPTH_ATLAS_shared,
                            min(max(value223 * float2(0.991882, -0.657338) + value222.xy, cascadeBounds8),
                            cascadeBounds9), value222.z) + sum109) * 0.04;
                    }
                    else
                    {
                        depthAtlasX5 = 1.0;
                    }

                    depthAtlasX6 = (sum101 + g_depthAtlas.SampleCmpLevelZero(SS_DEPTH_ATLAS_shared,
                        min(max(value209 * float2(0.991882, -0.657338) + value12.xy, cascadeBounds), cascadeBounds1),
                        value12.z)) * 0.04;
                }
                else
                {
                    float depthAtlasSample105 = g_depthAtlas.SampleCmpLevelZero(SS_DEPTH_ATLAS_shared, value12.xy,
                        value12.z);

                    depthAtlasX6 = depthAtlasSample105;
                    depthAtlasX5 = depthAtlasSample105;
                }
            }
            else if (UseThreeCascades)
            {
                float depthAtlasX8, depthAtlasX7;

                if (condition43)
                {
                    float cascadeParams15 = g_cascadeParams[value8].z;
                    float cascadeParams16 = g_cascadeParams[value8].w;
                    float sum110 = value114 * cascadeParams15 + cascadeParams16;
                    float value236 = min((value12.z * cascadeParams15 + cascadeParams16 - sum110) / sum110
                        * g_penumbraParams.x, g_penumbraParams.y);
                    float2 value237 = max(value236 * cascadeParams, g_kernelSize.zw);
                    float4 value238 = min(max(value237.xyxy * float4(-0.512634, 0.578115, 0.0401603, 0.366545)
                        + value12.xyxy, cascadeBounds.xyxy), cascadeBounds1.xyxy);
                    float sum111 = g_depthAtlas.SampleCmpLevelZero(SS_DEPTH_ATLAS_shared, value238.xy, value12.z)
                        + g_depthAtlas.SampleCmpLevelZero(SS_DEPTH_ATLAS_shared, value238.zw, value12.z);
                    float4 value239 = min(max(value237.xyxy * float4(-0.106727, 0.770193, 0.346231, 0.686211)
                        + value12.xyxy, cascadeBounds.xyxy), cascadeBounds1.xyxy);
                    float depthAtlasSample106 = g_depthAtlas.SampleCmpLevelZero(SS_DEPTH_ATLAS_shared, value239.xy,
                        value12.z);
                    float4 value240 = min(max(value237.xyxy * float4(-0.444221, -0.627103, 0.441198, -0.659625)
                        + value12.xyxy, cascadeBounds.xyxy), cascadeBounds1.xyxy);
                    float sum112 = sum111 + depthAtlasSample106
                        + g_depthAtlas.SampleCmpLevelZero(SS_DEPTH_ATLAS_shared, value239.zw, value12.z)
                        + g_depthAtlas.SampleCmpLevelZero(SS_DEPTH_ATLAS_shared, value240.xy, value12.z);
                    float depthAtlasSample107 = g_depthAtlas.SampleCmpLevelZero(SS_DEPTH_ATLAS_shared, value240.zw,
                        value12.z);
                    float4 value241 = min(max(value237.xyxy * float4(0.0641413, -0.352609, -0.030447, -0.775235)
                        + value12.xyxy, cascadeBounds.xyxy), cascadeBounds1.xyxy);
                    float sum113 = sum112 + depthAtlasSample107
                        + g_depthAtlas.SampleCmpLevelZero(SS_DEPTH_ATLAS_shared, value241.xy, value12.z)
                        + g_depthAtlas.SampleCmpLevelZero(SS_DEPTH_ATLAS_shared, value241.zw, value12.z);
                    float4 value242 = min(max(value237.xyxy * float4(-0.750843, 0.181926, 0.341729, 0.108233)
                        + value12.xyxy, cascadeBounds.xyxy), cascadeBounds1.xyxy);
                    float depthAtlasSample108 = g_depthAtlas.SampleCmpLevelZero(SS_DEPTH_ATLAS_shared, value242.xy,
                        value12.z);
                    float4 value243 = min(max(value237.xyxy * float4(-0.730512, -0.266452, 0.50023, -0.30106)
                        + value12.xyxy, cascadeBounds.xyxy), cascadeBounds1.xyxy);
                    float sum114 = sum113 + depthAtlasSample108
                        + g_depthAtlas.SampleCmpLevelZero(SS_DEPTH_ATLAS_shared, value242.zw, value12.z)
                        + g_depthAtlas.SampleCmpLevelZero(SS_DEPTH_ATLAS_shared, value243.xy, value12.z);
                    float depthAtlasSample109 = g_depthAtlas.SampleCmpLevelZero(SS_DEPTH_ATLAS_shared, value243.zw,
                        value12.z);
                    float4 value244 = min(max(value237.xyxy * float4(0.670724, 0.389655, -0.316059, 0.190378)
                        + value12.xyxy, cascadeBounds.xyxy), cascadeBounds1.xyxy);
                    float sum115 = sum114 + depthAtlasSample109
                        + g_depthAtlas.SampleCmpLevelZero(SS_DEPTH_ATLAS_shared, value244.xy, value12.z)
                        + g_depthAtlas.SampleCmpLevelZero(SS_DEPTH_ATLAS_shared, value244.zw, value12.z);
                    float4 value245 = min(max(value237.xyxy * float4(-0.305232, -0.206824, 0.789564, -0.081073)
                        + value12.xyxy, cascadeBounds.xyxy), cascadeBounds1.xyxy);

                    if (0.0 < value10)
                    {
                        float3 value246 = value9 == 0 ? sum22 : value9 == 1 ? sum23 : sum24;
                        float2 value247 = max(value236 * g_cascadeParams[value9].xy, g_kernelSize.zw);
                        float2 cascadeBounds10 = g_cascadeBounds[value9].xy;
                        float2 cascadeBounds11 = g_cascadeBounds[value9].zw;
                        float4 value248 = min(max(value247.xyxy * float4(-0.512634, 0.578115, 0.0401603, 0.366545)
                            + value246.xyxy, cascadeBounds10.xyxy), cascadeBounds11.xyxy);
                        float sum116 = g_depthAtlas.SampleCmpLevelZero(SS_DEPTH_ATLAS_shared, value248.zw, value246.z)
                            + g_depthAtlas.SampleCmpLevelZero(SS_DEPTH_ATLAS_shared, value248.xy, value246.z);
                        float4 value249 = min(max(value247.xyxy * float4(-0.106727, 0.770193, 0.346231, 0.686211)
                            + value246.xyxy, cascadeBounds10.xyxy), cascadeBounds11.xyxy);
                        float depthAtlasSample110 = g_depthAtlas.SampleCmpLevelZero(SS_DEPTH_ATLAS_shared, value249.xy,
                            value246.z);
                        float4 value250 = min(max(value247.xyxy * float4(-0.444221, -0.627103, 0.441198, -0.659625)
                            + value246.xyxy, cascadeBounds10.xyxy), cascadeBounds11.xyxy);
                        float sum117 = g_depthAtlas.SampleCmpLevelZero(SS_DEPTH_ATLAS_shared, value250.xy, value246.z)
                            + (g_depthAtlas.SampleCmpLevelZero(SS_DEPTH_ATLAS_shared, value249.zw, value246.z)
                            + (depthAtlasSample110 + sum116));
                        float depthAtlasSample111 = g_depthAtlas.SampleCmpLevelZero(SS_DEPTH_ATLAS_shared, value250.zw,
                            value246.z);
                        float4 value251 = min(max(value247.xyxy * float4(0.0641413, -0.352609, -0.030447, -0.775235)
                            + value246.xyxy, cascadeBounds10.xyxy), cascadeBounds11.xyxy);
                        float sum118 = g_depthAtlas.SampleCmpLevelZero(SS_DEPTH_ATLAS_shared, value251.zw, value246.z)
                            + (g_depthAtlas.SampleCmpLevelZero(SS_DEPTH_ATLAS_shared, value251.xy, value246.z)
                            + (depthAtlasSample111 + sum117));
                        float4 value252 = min(max(value247.xyxy * float4(-0.750843, 0.181926, 0.341729, 0.108233)
                            + value246.xyxy, cascadeBounds10.xyxy), cascadeBounds11.xyxy);
                        float depthAtlasSample112 = g_depthAtlas.SampleCmpLevelZero(SS_DEPTH_ATLAS_shared, value252.xy,
                            value246.z);
                        float4 value253 = min(max(value247.xyxy * float4(-0.730512, -0.266452, 0.50023, -0.30106)
                            + value246.xyxy, cascadeBounds10.xyxy), cascadeBounds11.xyxy);
                        float sum119 = g_depthAtlas.SampleCmpLevelZero(SS_DEPTH_ATLAS_shared, value253.xy, value246.z)
                            + (g_depthAtlas.SampleCmpLevelZero(SS_DEPTH_ATLAS_shared, value252.zw, value246.z)
                            + (depthAtlasSample112 + sum118));
                        float depthAtlasSample113 = g_depthAtlas.SampleCmpLevelZero(SS_DEPTH_ATLAS_shared, value253.zw,
                            value246.z);
                        float4 value254 = min(max(value247.xyxy * float4(0.670724, 0.389655, -0.316059, 0.190378)
                            + value246.xyxy, cascadeBounds10.xyxy), cascadeBounds11.xyxy);
                        float sum120 = g_depthAtlas.SampleCmpLevelZero(SS_DEPTH_ATLAS_shared, value254.zw, value246.z)
                            + (g_depthAtlas.SampleCmpLevelZero(SS_DEPTH_ATLAS_shared, value254.xy, value246.z)
                            + (depthAtlasSample113 + sum119));
                        float4 value255 = min(max(value247.xyxy * float4(-0.305232, -0.206824, 0.789564, -0.081073)
                            + value246.xyxy, cascadeBounds10.xyxy), cascadeBounds11.xyxy);

                        depthAtlasX7 = (g_depthAtlas.SampleCmpLevelZero(SS_DEPTH_ATLAS_shared, value255.zw, value246.z)
                            + (g_depthAtlas.SampleCmpLevelZero(SS_DEPTH_ATLAS_shared, value255.xy, value246.z)
                            + sum120)) * 0.0625;
                    }
                    else
                    {
                        depthAtlasX7 = 1.0;
                    }

                    depthAtlasX8 = (sum115 + g_depthAtlas.SampleCmpLevelZero(SS_DEPTH_ATLAS_shared, value245.xy,
                        value12.z) + g_depthAtlas.SampleCmpLevelZero(SS_DEPTH_ATLAS_shared, value245.zw, value12.z))
                        * 0.0625;
                }
                else
                {
                    float depthAtlasSample114 = g_depthAtlas.SampleCmpLevelZero(SS_DEPTH_ATLAS_shared, value12.xy,
                        value12.z);

                    depthAtlasX8 = depthAtlasSample114;
                    depthAtlasX7 = depthAtlasSample114;
                }

                depthAtlasX = lerp(depthAtlasX8, depthAtlasX7, value10);
            }

            if (!LowQuality && UseThreeCascades)
            {
                depthAtlasX = lerp(depthAtlasX6, depthAtlasX5, value10);
            }
        }
    }

    if (IntercascadeBlending && !LowQuality && !UsePCSS)
    {
        depthAtlasX = lerp(depthAtlasX, value46, value10);
    }

    if (IntercascadeBlending || !LowQuality || UsePCSS)
    {
        product17 = -depthAtlasX;
    }

    output.sv_target0 = float4(1.0
        - ((dot(sum21, sum21) < g_cameraPosLS.w ? 0.0 : (product17 + 1.0) * value) + depthAtlasX), 0.0, 0.0, 0.0);

    return output;
}

PS_OUTPUT fxo_entry2(VS_OUTPUT input, uniform bool LowQuality, uniform int NumCascades)
{
    PS_OUTPUT output;
    float3 sum = input.texcoord0
        * (abs(tex2Dlod(g_hierarchicalZMapSampler, float4(saturate(input.texcoord1) * g_DRRParams.xy, 0.0, 0.0)).x)
        * g_farPlane.x) + g_cameraPos.xyz;
    float3 transformed = mul(float4(sum, 1.0), g_lightViewSpace).xyz;
    float3 sum1 = transformed - g_cascadeData[4].xyz;
    float4 product = sum1.xyxy * g_cascadeData[5];
    float2 sum2 = g_cascadeData[6].xy - abs(product.yw + product.xz);
    float sum3 = g_cascadeData[6].z - abs(sum1.z);
    bool2 condition = 0.0 < sum2;
    bool condition1 = 0.0 < sum3;
    float3 sum4 = transformed - g_cascadeData[11].xyz;
    float4 product1 = sum4.xyxy * g_cascadeData[12];
    bool2 condition2 = 0.0 < g_cascadeData[13].xy - abs(product1.yw + product1.xz);
    int value = 0.0 < g_cascadeData[13].z - abs(sum4.z) && condition2.y && condition2.x ? 1
        : !(condition1 && condition.y && condition.x) ? -1 : 0;

    if (value < 0)
    {
        discard;
    }

    int value1 = min(max(value, 0), 1);
    float3 sum5 = sum.z * g_cascadeData[2].xyz + (sum.x * g_cascadeData[0].xyz + sum.y * g_cascadeData[1].xyz);
    float3 value2 = value1 == 0 ? sum5 + g_cascadeData[3].xyz : sum.z * g_cascadeData[9].xyz
        + (sum.x * g_cascadeData[7].xyz + sum.y * g_cascadeData[8].xyz) + g_cascadeData[10].xyz;
    float2 value3;

    if (LowQuality)
    {
        value3 = value2.xy;
    }
    else
    {
        value3 = saturate(g_kernelSize.xy * float2(0.0, 0.6) + value2.xy);
    }

    float depthAtlasSample = g_depthAtlas.SampleCmpLevelZero(SS_DEPTH_ATLAS_shared, value3, value2.z);
    float sum6, sum8, depthAtlasX;
    float3 sum7;

    if (!LowQuality)
    {
        float2 factor = saturate(sum2 * 0.14285715);

        sum6 = 1.0 - min(saturate(sum3 * 0.14285715), min(factor.y, factor.x));
        sum7 = g_cameraPosLS.xyz - transformed;

        float4 factor1 = saturate(g_kernelSize.xyxy * float4(-0.6, -0.6, 0.6, 0.0) + value2.xyxy);

        sum8 = depthAtlasSample + (g_depthAtlas.SampleCmpLevelZero(SS_DEPTH_ATLAS_shared, factor1.zw, value2.z)
            + g_depthAtlas.SampleCmpLevelZero(SS_DEPTH_ATLAS_shared, factor1.xy, value2.z));
    }
    else
    {
        depthAtlasX = depthAtlasSample;
    }

    if (!LowQuality)
    {
        depthAtlasX = sum6 * saturate(dot(sum7 * float3(0.05, 0.05, 0.005), sum7)) * (1.0 - sum8 * 0.33333334) + sum8
            * 0.33333334;
    }

    output.sv_target0 = float4(1.0 - depthAtlasX, 0.0, 0.0, 0.0);

    return output;
}

VS_OUTPUT_1 fxo_entry3(VS_INPUT_1 input)
{
    VS_OUTPUT_1 output;
    float sum = float(input.normal0 & 255u) * 0.007874016 - 1.0;
    float sum1 = float(input.normal0 >> 8u & 255u) * 0.007874016 - 1.0;
    float sum2 = float(input.normal0 >> 16u & 255u) * 0.007874016 - 1.0;
    bool condition = 0.0 < dot(float3(dot(input.texcoord4.xyz, float3(sum, sum1, sum2)),
        dot(input.texcoord5.xyz, float3(sum, sum1, sum2)), dot(input.texcoord6.xyz, float3(sum, sum1, sum2))),
        g_lightDir.xyz);
    float3 product = input.position0.xyz * 100.0;
    float dotProduct = dot(input.texcoord5, float4(product, 1.0));
    float dotProduct1 = dot(input.texcoord4, float4(product, 1.0));
    float dotProduct2 = dot(input.texcoord6, float4(product, 1.0));
    float3 product1 = -g_lightDir.xyz * ((dotProduct - g_lightDir.w) / g_lightDir.y);

    output.sv_position0 = mul(float4(float3(condition ? product1.x + dotProduct1 : dotProduct1, condition ? product1.y
        + dotProduct : dotProduct, condition ? product1.z + dotProduct2 : dotProduct2), 1.0), g_jitteredViewProjMat);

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
            DepthFunc = (g_reverseDepthEnable) ? GEQUAL : LEQUAL;
            CullMode = NONE;
            FillMode = SOLID;
            StencilFunc = NOTEQUAL;
            StencilFail = KEEP;
            StencilDepthFail = KEEP;
            StencilPass = KEEP;
            StencilRef = 0;
            StencilMask = 240;
            StencilWriteMask = 0;
            ColorWriteMask0 = RED | GREEN | ALPHA;
            ColorWriteMask1 = NONE;
            ColorWriteMask2 = NONE;
            ColorWriteMask3 = NONE;
            ColorWriteMask4 = NONE;
            MultisampleEnable = false;
            AlphaToCoverage = false;
        };
        VertexShader = compile vs_4_0 fxo_entry0();
        PixelShader = compile ps_4_0 fxo_entry1(g_intercascadeBlending, g_lowQuality, g_usePCSS, g_useThreeCascades);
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
            DepthFunc = (g_reverseDepthEnable) ? GEQUAL : LEQUAL;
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
            DepthFunc = (g_reverseDepthEnable) ? GEQUAL : LEQUAL;
            CullMode = CW;
            FillMode = SOLID;
            StencilFunc = ALWAYS;
            StencilFail = KEEP;
            StencilDepthFail = INCR;
            StencilPass = KEEP;
            StencilRef = 0;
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
            DepthFunc = (g_reverseDepthEnable) ? GEQUAL : LEQUAL;
            CullMode = CCW;
            FillMode = SOLID;
            StencilFunc = ALWAYS;
            StencilFail = KEEP;
            StencilDepthFail = DECR;
            StencilPass = KEEP;
            StencilRef = 0;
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

