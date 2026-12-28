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
float4 g_colorRTDRRParams;
int g_depthMip;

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
selection bool g_resolveHalfRes = false : [false, true];
selection bool g_resolveQuarterRes = false : [false, true];
selection bool g_resolveAdaptive = false : [false, true];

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
Texture2D g_particlesScalerRT;
Texture2D g_particlesOverdrawRT;
Texture2D g_colorRT;
Texture2D g_accumulatedColor;
Texture2D g_revealage;
Texture2D g_depthMap;
Texture2D<uint4> g_overdraw;

SamplerState SS_FILTER_LINEAR_ADDRESS_CLAMP_shared {
        AddressU = CLAMP;
        AddressV = CLAMP;
        AddressW = CLAMP;
        MinFilter = LINEAR;
        MagFilter = LINEAR;
        MipFilter = LINEAR;
        MaxAnisotropy = 1;
        MipLODBias = 0.0;
};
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
sampler g_revealageSampler = sampler_state
{
    Texture = g_revealage;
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
    float sv_depth0 : SV_Depth0;
};

struct PS_OUTPUT_1
{
    float sv_target0 : SV_Target0;
};

struct PS_OUTPUT_2
{
    float4 sv_target0 : SV_Target0;
};

struct VS_INPUT
{
    uint sv_vertexid0 : SV_VertexID0;
};

VS_OUTPUT fxo_entry0(VS_INPUT input)
{
    VS_OUTPUT output;
    float value = float(((input.sv_vertexid0 & 1u) << 1) | 0u);
    float value1 = float(input.sv_vertexid0 & 2u);

    output.sv_position0 = float4(value * 2.0 - 1.0, 1.0 - value1 * 2.0, 0.0, 1.0);
    output.texcoord0 = float2(value, value1);

    return output;
}

void fxo_entry1(VS_OUTPUT input)
{
}

PS_OUTPUT fxo_entry2(VS_OUTPUT input)
{
    PS_OUTPUT output;

    output.sv_depth0 = g_depthMap.Load(int3(int2(input.sv_position0.xy), g_depthMip)).x;

    return output;
}

VS_OUTPUT fxo_entry3(VS_INPUT input)
{
    VS_OUTPUT output;
    float value = float(((input.sv_vertexid0 & 1u) << 1) | 0u);
    float value1 = float(input.sv_vertexid0 & 2u);

    output.sv_position0 = float4(value * 2.0 - 1.0, 1.0 - value1 * 2.0, 0.0, 1.0);
    output.texcoord0 = float2(value, value1);

    return output;
}

PS_OUTPUT_1 fxo_entry4(VS_OUTPUT input)
{
    PS_OUTPUT_1 output;

    if (0.001 < abs(tex2Dlod(g_revealageSampler, float4(input.texcoord0, 0.0, 0.0)).x))
    {
        discard;
    }

    output.sv_target0 = 0.0;

    return output;
}

PS_OUTPUT_1 fxo_entry5(VS_OUTPUT input, uniform bool ResolveAdaptive)
{
    PS_OUTPUT_1 output;

    output.sv_target0 = 0.0;

    bool value4;

    if (ResolveAdaptive)
    {
        float2 factor = saturate(input.texcoord0);
        float2 product = factor * g_DRRParams.xy;

        if (g_overdraw.Load(int3(int2(product * g_screen.xy), 0)).x != 0u)
        {
            float4 hierarchicalZMapSample = g_hierarchicalZMap.SampleLevel(SS_FILTER_POINT_ADDRESS_CLAMP_shared,
                product, 0.0);
            float value = ceil(g_GBufferChannel0.SampleLevel(SS_FILTER_POINT_ADDRESS_CLAMP_shared, product, 0.0).w
                * 255.0);
            float value1 = value >= 128.0 ? value - 128.0 : value;
            float value2 = value1 >= 64.0 ? value1 - 64.0 : value1;
            float value3 = value2 >= 32.0 ? value2 - 32.0 : value2;
            bool2 condition = int(value3 - float(int(value3) / 8) * 8.0) == int2(5, 4);
            float2 product1 = (condition.x ? 0.5 : condition.y ? 0.5 : 0.25) * g_screen.zw;
            float2 product2 = factor * g_DRRParams.xy;
            float4 hierarchicalZMapSample1 = g_hierarchicalZMap.SampleLevel(SS_FILTER_POINT_ADDRESS_CLAMP_shared,
                product2 - product1, 0.0);
            float product3 = abs(hierarchicalZMapSample.x)
                * (condition.x ? 0.005 : condition.y ? 0.05 : abs(hierarchicalZMapSample.x) < 0.01 ? 0.25 : 0.5);
            float2 sum = product1 * float2(0.0, -1.0) + product;
            bool condition1 = product3 < abs(abs(hierarchicalZMapSample.x) - abs(hierarchicalZMapSample1.x))
                || product3 < abs(abs(hierarchicalZMapSample.x)
                - abs(g_hierarchicalZMap.SampleLevel(SS_FILTER_POINT_ADDRESS_CLAMP_shared, sum, 0.0).x));
            float2 sum2 = product1 * float2(-1.0, 0.0) + product;
            float sum3 = abs(hierarchicalZMapSample.x)
                - abs(g_hierarchicalZMap.SampleLevel(SS_FILTER_POINT_ADDRESS_CLAMP_shared, sum2, 0.0).x);
            float2 sum1 = product1 + product;
            bool condition2 = condition1
                || product3 < abs(abs(hierarchicalZMapSample.x)
                - abs(g_hierarchicalZMap.SampleLevel(SS_FILTER_POINT_ADDRESS_CLAMP_shared, float2(sum1.x, sum.y),
                0.0).x)) || product3 < abs(sum3);
            float sum4 = abs(hierarchicalZMapSample.x)
                - abs(g_hierarchicalZMap.SampleLevel(SS_FILTER_POINT_ADDRESS_CLAMP_shared, float2(sum1.x, sum2.y),
                0.0).x);
            bool condition3 = condition2 || product3 < abs(sum4)
                || product3 < abs(abs(hierarchicalZMapSample.x)
                - abs(g_hierarchicalZMap.SampleLevel(SS_FILTER_POINT_ADDRESS_CLAMP_shared, float2(sum2.x, sum1.y),
                0.0).x));
            bool condition4 = product3 < abs(abs(hierarchicalZMapSample.x)
                - abs(g_hierarchicalZMap.SampleLevel(SS_FILTER_POINT_ADDRESS_CLAMP_shared, float2(sum.x, sum1.y),
                0.0).x));

            value4 = condition3 || condition4
                || product3 < abs(abs(hierarchicalZMapSample.x)
                - abs(g_hierarchicalZMap.SampleLevel(SS_FILTER_POINT_ADDRESS_CLAMP_shared, product2 + product1,
                0.0).x));
        }
        else
        {
            value4 = false;
        }
    }
    else if (g_overdraw.Load(int3(int2(input.texcoord0 * g_screen.xy), 0)).x != 0u)
    {
        discard;
    }

    if (ResolveAdaptive)
    {
        if (value4)
        {
            discard;
        }
    }

    return output;
}

PS_OUTPUT_2 fxo_entry6(VS_OUTPUT input, uniform bool ResolveAdaptive, uniform bool ResolveHalfRes,
    uniform bool ResolveQuarterRes)
{
    PS_OUTPUT_2 output;
    float2 factor = saturate(input.texcoord0);
    float2 product = factor * g_DRRParams.xy;
    float4 accumulatedColorSample = g_accumulatedColor.SampleLevel(SS_FILTER_LINEAR_ADDRESS_CLAMP_shared, product,
        ResolveQuarterRes ? 2.0 : 0.0);
    float4 revealageSample = g_revealage.SampleLevel(SS_FILTER_LINEAR_ADDRESS_CLAMP_shared, product, ResolveQuarterRes
        ? 2.0 : 0.0);
    float2 revealageXy;
    float3 accumulatedColorXyz;

    if (ResolveAdaptive && ResolveHalfRes && !ResolveQuarterRes)
    {
        bool value4;

        if (g_overdraw.Load(int3(int2(product * g_screen.xy), 0)).x != 0u)
        {
            float4 hierarchicalZMapSample = g_hierarchicalZMap.SampleLevel(SS_FILTER_POINT_ADDRESS_CLAMP_shared,
                product, 0.0);
            float value = ceil(g_GBufferChannel0.SampleLevel(SS_FILTER_POINT_ADDRESS_CLAMP_shared, product, 0.0).w
                * 255.0);
            float value1 = value >= 128.0 ? value - 128.0 : value;
            float value2 = value1 >= 64.0 ? value1 - 64.0 : value1;
            float value3 = value2 >= 32.0 ? value2 - 32.0 : value2;
            bool2 condition = int(value3 - float(int(value3) / 8) * 8.0) == int2(5, 4);
            float2 product1 = (condition.x ? 0.5 : condition.y ? 0.5 : 0.25) * g_screen.zw;
            float2 product2 = factor * g_DRRParams.xy;
            float4 hierarchicalZMapSample1 = g_hierarchicalZMap.SampleLevel(SS_FILTER_POINT_ADDRESS_CLAMP_shared,
                product2 - product1, 0.0);
            float product3 = abs(hierarchicalZMapSample.x)
                * (condition.x ? 0.005 : condition.y ? 0.05 : abs(hierarchicalZMapSample.x) < 0.01 ? 0.25 : 0.5);
            float2 sum = product1 * float2(0.0, -1.0) + product;
            bool condition1 = product3 < abs(abs(hierarchicalZMapSample.x) - abs(hierarchicalZMapSample1.x))
                || product3 < abs(abs(hierarchicalZMapSample.x)
                - abs(g_hierarchicalZMap.SampleLevel(SS_FILTER_POINT_ADDRESS_CLAMP_shared, sum, 0.0).x));
            float2 sum2 = product1 * float2(-1.0, 0.0) + product;
            float sum3 = abs(hierarchicalZMapSample.x)
                - abs(g_hierarchicalZMap.SampleLevel(SS_FILTER_POINT_ADDRESS_CLAMP_shared, sum2, 0.0).x);
            float2 sum1 = product1 + product;
            bool condition2 = condition1
                || product3 < abs(abs(hierarchicalZMapSample.x)
                - abs(g_hierarchicalZMap.SampleLevel(SS_FILTER_POINT_ADDRESS_CLAMP_shared, float2(sum1.x, sum.y),
                0.0).x)) || product3 < abs(sum3);
            float sum4 = abs(hierarchicalZMapSample.x)
                - abs(g_hierarchicalZMap.SampleLevel(SS_FILTER_POINT_ADDRESS_CLAMP_shared, float2(sum1.x, sum2.y),
                0.0).x);
            bool condition3 = condition2 || product3 < abs(sum4)
                || product3 < abs(abs(hierarchicalZMapSample.x)
                - abs(g_hierarchicalZMap.SampleLevel(SS_FILTER_POINT_ADDRESS_CLAMP_shared, float2(sum2.x, sum1.y),
                0.0).x));
            bool condition4 = product3 < abs(abs(hierarchicalZMapSample.x)
                - abs(g_hierarchicalZMap.SampleLevel(SS_FILTER_POINT_ADDRESS_CLAMP_shared, float2(sum.x, sum1.y),
                0.0).x));

            value4 = condition3 || condition4
                || product3 < abs(abs(hierarchicalZMapSample.x)
                - abs(g_hierarchicalZMap.SampleLevel(SS_FILTER_POINT_ADDRESS_CLAMP_shared, product2 + product1,
                0.0).x));
        }
        else
        {
            value4 = false;
        }

        if (!value4)
        {
            revealageXy = g_revealage.SampleLevel(SS_FILTER_LINEAR_ADDRESS_CLAMP_shared, product, 1.0).xy
                + revealageSample.xy;
            accumulatedColorXyz = g_accumulatedColor.SampleLevel(SS_FILTER_LINEAR_ADDRESS_CLAMP_shared, product,
                1.0).xyz + accumulatedColorSample.xyz;
        }
        else
        {
            revealageXy = revealageSample.xy;
            accumulatedColorXyz = accumulatedColorSample.xyz;
        }
    }
    else
    {
        if (!ResolveHalfRes || ResolveQuarterRes)
        {
            accumulatedColorXyz = accumulatedColorSample.xyz;
        }
        else
        {
            accumulatedColorXyz = accumulatedColorSample.xyz
                + g_accumulatedColor.SampleLevel(SS_FILTER_LINEAR_ADDRESS_CLAMP_shared, product, 1.0).xyz;
        }

        if (!ResolveHalfRes || ResolveQuarterRes)
        {
            revealageXy = revealageSample.xy;
        }
        else
        {
            revealageXy = g_revealage.SampleLevel(SS_FILTER_LINEAR_ADDRESS_CLAMP_shared, product, 1.0).xy
                + revealageSample.xy;
        }
    }

    output.sv_target0 = float4(accumulatedColorXyz / max(revealageXy.y, 0.001),
        min(exp2(revealageXy.x * -1.442695), 1.0));

    return output;
}

PS_OUTPUT_2 fxo_entry7(VS_OUTPUT input)
{
    PS_OUTPUT_2 output;
    float2 product = saturate(input.texcoord0) * g_DRRParams.xy;
    float4 revealageSample = g_revealage.SampleLevel(SS_FILTER_LINEAR_ADDRESS_CLAMP_shared, product, 0.0);

    output.sv_target0 = float4(g_accumulatedColor.SampleLevel(SS_FILTER_LINEAR_ADDRESS_CLAMP_shared, product, 0.0).xyz
        / max(revealageSample.y, 0.001), min(exp2(revealageSample.x * -1.442695), 1.0));

    return output;
}

technique ClearStencil
{
    pass Clear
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
            StencilFunc = ALWAYS;
            StencilFail = KEEP;
            StencilDepthFail = KEEP;
            StencilPass = REPLACE;
            StencilRef = 1;
            StencilMask = 15;
            StencilWriteMask = 15;
            ColorWriteMask0 = NONE;
            ColorWriteMask1 = ALL;
            ColorWriteMask2 = ALL;
            ColorWriteMask3 = ALL;
            ColorWriteMask4 = NONE;
            MultisampleEnable = false;
            AlphaToCoverage = false;
        };
        VertexShader = compile vs_5 fxo_entry0();
        PixelShader = compile ps_5 fxo_entry1();
    }
}

technique CopyDepth
{
    pass Main
    {
        RenderState = RenderState
        {
            BlendEnable = false;
            SrcBlend = ONE;
            DestBlend = SRC_ALPHA;
            BlendOp = ADD;
            SrcBlendAlpha = ONE;
            DestBlendAlpha = ONE;
            BlendOpAlpha = ADD;
            DepthAccess = READ_WRITE;
            DepthBias = 0.0;
            SlopeScaledDepthBias = 0.0;
            DepthFunc = (g_reverseDepthEnable) ? GEQUAL : LEQUAL;
            CullMode = NONE;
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
            ColorWriteMask2 = ALL;
            ColorWriteMask3 = ALL;
            ColorWriteMask4 = NONE;
            MultisampleEnable = false;
            AlphaToCoverage = false;
        };
        VertexShader = compile vs_5 fxo_entry0();
        PixelShader = compile ps_5 fxo_entry2();
    }
}

technique FillHalfResStencil
{
    pass Fill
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
            StencilFunc = ALWAYS;
            StencilFail = KEEP;
            StencilDepthFail = KEEP;
            StencilPass = REPLACE;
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
        VertexShader = compile vs_5 fxo_entry3();
        PixelShader = compile ps_5 fxo_entry4();
    }
}

technique FillStencil
{
    pass Fill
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
            StencilFunc = ALWAYS;
            StencilFail = KEEP;
            StencilDepthFail = KEEP;
            StencilPass = REPLACE;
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
        VertexShader = compile vs_5 fxo_entry3();
        PixelShader = compile ps_5 fxo_entry5(g_resolveAdaptive);
    }
}

technique Resolve
{
    pass Main
    {
        RenderState = RenderState
        {
            BlendEnable = true;
            SrcBlend = INV_SRC_ALPHA;
            DestBlend = SRC_ALPHA;
            BlendOp = ADD;
            SrcBlendAlpha = ZERO;
            DestBlendAlpha = INV_SRC_ALPHA;
            BlendOpAlpha = ADD;
            DepthAccess = NONE;
            DepthBias = 0.0;
            SlopeScaledDepthBias = 0.0;
            DepthFunc = (g_reverseDepthEnable) ? GEQUAL : LEQUAL;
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
        VertexShader = compile vs_5 fxo_entry0();
        PixelShader = compile ps_5 fxo_entry6(g_resolveAdaptive, g_resolveHalfRes, g_resolveQuarterRes);
    }
}

technique ResolveSimplified
{
    pass Main
    {
        RenderState = RenderState
        {
            BlendEnable = true;
            SrcBlend = INV_SRC_ALPHA;
            DestBlend = SRC_ALPHA;
            BlendOp = ADD;
            SrcBlendAlpha = ZERO;
            DestBlendAlpha = INV_SRC_ALPHA;
            BlendOpAlpha = ADD;
            DepthAccess = NONE;
            DepthBias = 0.0;
            SlopeScaledDepthBias = 0.0;
            DepthFunc = (g_reverseDepthEnable) ? GEQUAL : LEQUAL;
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
        VertexShader = compile vs_5 fxo_entry0();
        PixelShader = compile ps_5 fxo_entry7();
    }
}

