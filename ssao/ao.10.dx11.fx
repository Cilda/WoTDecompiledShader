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
float4 g_packedParams0;
float4 g_packedParams1;
bool g_halfResolution = true;
float g_taaSampleIndex;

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
selection bool g_useLowPrecisionDepth = false : [true, false];
selection bool g_enableTAA = false : [true, false];
selection bool g_lowQuality = false : [true, false];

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

    output.sv_target0 = float4(abs(tex2Dlod(g_hierarchicalZMapSampler, float4(input.texcoord1, 0.0, 0.0)).x), 0.0, 0.0,
        0.0);

    return output;
}

PS_OUTPUT fxo_entry2(VS_OUTPUT input, uniform bool EnableTAA, uniform bool LowQuality,
    uniform bool UseLowPrecisionDepth)
{
    PS_OUTPUT output;
    float product = g_packedParams0.x * g_screen.x * g_DRRParams.x;
    float value149;

    if (product >= 1.0)
    {
        float2 factor = saturate(input.texcoord1);
        float2 product1 = factor * g_DRRParams.xy;
        float2 ratio = product1 / g_DRRParams.xy;
        float value = g_halfResolution ? 1.0 : 0.0;
        float4 hierarchicalZMapSample = tex2Dlod(g_hierarchicalZMapSampler, float4(product1, 0.0, value));
        float4 blended = lerp(g_cameraDirsVS[0], g_cameraDirsVS[1], ratio.y);
        float2 product2 = abs(hierarchicalZMapSample.x) * lerp(blended.xy, blended.zw, ratio.x);
        float product3 = abs(hierarchicalZMapSample.x) * g_farPlane.x;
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
        float2 sum4 = lerp(blended1.xy, blended1.zw, ratio1.x) * abs(hierarchicalZMapSample1.x) - product2;
        float sum5 = g_farPlane.x * abs(hierarchicalZMapSample1.x) - product3;
        float2 sum6 = product2 - lerp(blended1.xy, blended1.zw, sum2 / g_DRRParams.x) * abs(hierarchicalZMapSample2.x);
        float sum7 = product3 - g_farPlane.x * abs(hierarchicalZMapSample2.x);
        bool condition = dot(float3(sum4, sum5), float3(sum4, sum5)) < dot(float3(sum6, sum7), float3(sum6, sum7));
        float2 value1 = condition ? sum4 : sum6;
        float value2 = condition ? sum5 : sum7;
        float2 sum8 = lerp(blended2.xy, blended2.zw, ratio2.x) * abs(hierarchicalZMapSample3.x) - product2;
        float sum9 = g_farPlane.x * abs(hierarchicalZMapSample3.x) - product3;
        float2 sum10 = product2 - lerp(blended3.xy, blended3.zw, ratio2.x) * abs(hierarchicalZMapSample4.x);
        float sum11 = product3 - g_farPlane.x * abs(hierarchicalZMapSample4.x);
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
        float product21 = g_farPlane.x * abs(hierarchicalZMapSample.x);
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
        float sum21 = value9 * g_screen.z + sum16;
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
        float sum33 = round(factor1 * product26 * g_screen.y) * g_screen.w + product1.y;
        float sum34 = round((factor1 * product28 + value15 * g_screen.w) * g_screen.y) * g_screen.w + product1.y;
        float4 blended7 = lerp(g_cameraDirsVS[0], g_cameraDirsVS[1], sum34 / g_DRRParams.y);
        float sum50 = value17 * g_screen.w + sum33;
        float4 blended9 = lerp(g_cameraDirsVS[0], g_cameraDirsVS[1], sum50 / g_DRRParams.y);
        float product42 = noiseMapSSAOY * -1.0;
        float product47 = product10.x * product42;
        float sum69 = round(product47 * factor1 * g_screen.x) * g_screen.z + product1.x;
        float value39 = round(product47 * g_screen.x);
        float product54 = value39 * g_screen.z;
        float sum79 = round((factor1 * product54 + product42 * g_screen.z) * g_screen.x) * g_screen.z + product1.x;
        float ratio23 = sum79 / g_DRRParams.x;
        float sum100 = value39 * g_screen.z + sum69;
        float ratio32 = sum21 / g_DRRParams.x;
        float ratio33 = sum100 / g_DRRParams.x;
        bool condition5, condition10, condition11, condition23, condition24, condition29, condition31, condition33,
            condition34;
        float ratio10, product31, sum83, dotProduct4, ratio29, dotProduct7, product63, dotProduct10, dotProduct11,
            dotProduct13, dotProduct14, ratio49, value65, lowPrecisionDepthTextureX30, dotProduct23, ratio54, ratio57,
            ratio36, dotProduct28, ratio60, sum171, value103, product100, value126, sum13, value66, value102;
        float2 product9, product27, sum40, ratio13, sum42, sum49, ratio16, ratio17, sum54, ratio19, sum58, product56,
            sum119, ratio40, sum159;
        float4 blended24, blended27, blended33, blended39;

        if (!EnableTAA)
        {
            product9 = noiseMapSSAOSample.xy * float2(0.707106, -0.707106);
            sum13 = product12 - product9.y;
            sum12 = product9.x + product11;

            float sum14 = product9.x + product9.y;
            float2 product22 = noiseMapSSAOSample.xy * product10;

            product31 = noiseMapSSAOSample.x * -0.707106;

            float sum45 = product31 - product11;
            float2 product41 = -noiseMapSSAOSample.xy * product10;

            sum58 = noiseMapSSAOSample.y * float2(0.707106, -0.707106) - noiseMapSSAOSample.x * 0.707106;

            float2 product25 = product10 * noiseMapSSAOSample.yx;
            float2 value38 = round(product41 * g_screen.xy);
            float2 sum39 = round(factor1 * product25 * g_screen.xy) * g_screen.zw + product1;
            float2 value16 = round(product25 * g_screen.xy);
            float2 sum59 = round(factor1 * product22 * g_screen.xy) * g_screen.zw + product1;

            product27 = value16 * g_screen.zw;

            float2 sum31 = product27.x * value1 + product29;
            float sum32 = 0.05240778 - (product27.x * value2 + product30) * rsqrt(dot(sum31, sum31));

            ratio10 = sum32 / sqrt(sum32 * sum32 + 1.0);
            sum40 = round((factor1 * product27 + noiseMapSSAOSample.yx * g_screen.zw) * g_screen.xy) * g_screen.zw
                + product1;
            ratio13 = sum40 / g_DRRParams.xy;

            float lowPrecisionDepthTextureX11;

            if (UseLowPrecisionDepth)
            {
                lowPrecisionDepthTextureX11 = tex2Dlod(g_LowPrecisionDepthTexturePOINTSampler,
                    float4(float2(sum79, sum40.y), 0.0, 0.0)).x;
            }
            else
            {
                lowPrecisionDepthTextureX11 = abs(tex2Dlod(g_hierarchicalZMapSampler,
                    float4(float2(sum79, sum40.y), 0.0, value)).x);
            }

            float4 blended20 = lerp(g_cameraDirsVS[0], g_cameraDirsVS[1], ratio13.y);
            float2 product55 = value38 * g_screen.zw;
            float2 sum82 = product55.x * value1 + product6 * product55.y;

            sum83 = 0.05240778 - (product55.x * value2 + product7 * product55.y) * rsqrt(dot(sum82, sum82));
            product56 = factor1 * product55;
            sum79 = round((product56.x - noiseMapSSAOSample.x * g_screen.z) * g_screen.x) * g_screen.z + product1.x;

            float2 sum84 = round(factor1 * product41 * g_screen.xy) * g_screen.zw + product1;

            sum49 = value16 * g_screen.zw + sum39;
            ratio16 = sum49 / g_DRRParams.xy;
            blended27 = lerp(g_cameraDirsVS[0], g_cameraDirsVS[1], ratio16.y);

            float2 sum92 = value38 * g_screen.zw + sum84;
            float2 ratio35 = sum92 / g_DRRParams.xy;
            float4 blended30 = lerp(g_cameraDirsVS[0], g_cameraDirsVS[1], ratio35.y);
            float lowPrecisionDepthTextureX16;

            if (UseLowPrecisionDepth)
            {
                lowPrecisionDepthTextureX16 = tex2Dlod(g_LowPrecisionDepthTexturePOINTSampler,
                    float4(sum92, 0.0, 0.0)).x;
            }
            else
            {
                lowPrecisionDepthTextureX16 = abs(tex2Dlod(g_hierarchicalZMapSampler, float4(sum92, 0.0, value)).x);
            }

            float2 sum104 = lerp(blended30.xy, blended30.zw, ratio35.x) * lowPrecisionDepthTextureX16 - product2;
            float product62 = (product21 - lowPrecisionDepthTextureX16 * g_farPlane.x) * rsqrt(dot(sum104, sum104));

            ratio36 = product62 / sqrt(product62 * product62 + 1.0);

            float product64 = product10.x * sum45;
            float product65 = product10.y * sum14;
            float sum106 = round(product64 * factor1 * g_screen.x) * g_screen.z + product1.x;
            float sum107 = round(product65 * factor1 * g_screen.y) * g_screen.w + product1.y;
            float value55 = round(product64 * g_screen.x);
            float value56 = round(product65 * g_screen.y);
            float product66 = value55 * g_screen.z;
            float product67 = value56 * g_screen.w;
            float2 sum113 = product66 * value1 + product6 * product67;
            float sum114 = 0.05240778 - (product66 * value2 + product7 * product67) * rsqrt(dot(sum113, sum113));
            float ratio37 = sum114 / sqrt(sum114 * sum114 + 1.0);
            float sum115 = round((factor1 * product66 + sum45 * g_screen.z) * g_screen.x) * g_screen.z + product1.x;
            float sum116 = round((factor1 * product67 + sum14 * g_screen.w) * g_screen.y) * g_screen.w + product1.y;
            float4 blended32 = lerp(g_cameraDirsVS[0], g_cameraDirsVS[1], sum116 / g_DRRParams.y);
            float lowPrecisionDepthTextureX18;

            if (UseLowPrecisionDepth)
            {
                lowPrecisionDepthTextureX18 = tex2Dlod(g_LowPrecisionDepthTexturePOINTSampler,
                    float4(float2(sum115, sum116), 0.0, 0.0)).x;
            }
            else
            {
                lowPrecisionDepthTextureX18 = abs(tex2Dlod(g_hierarchicalZMapSampler,
                    float4(float2(sum115, sum116), 0.0, value)).x);
            }

            float2 sum117 = lerp(blended32.xy, blended32.zw, sum115 / g_DRRParams.x) * lowPrecisionDepthTextureX18
                - product2;
            float product68 = rsqrt(dot(sum117, sum117)) * (product21 - lowPrecisionDepthTextureX18 * g_farPlane.x);
            float ratio38 = product68 / sqrt(product68 * product68 + 1.0);
            float2 sum105 = lerp(blended20.xy, blended20.zw, ratio23) * lowPrecisionDepthTextureX11 - product2;
            float sum118 = g_farPlane.x * lowPrecisionDepthTextureX11 - product3;
            float2 value57 = round(product22 * g_screen.xy);

            sum119 = value57 * g_screen.zw + sum59;
            ratio40 = sum119 / g_DRRParams.xy;
            blended33 = lerp(g_cameraDirsVS[0], g_cameraDirsVS[1], ratio40.y);

            float2 product70 = value57 * g_screen.zw;
            float2 sum128 = product70.x * value1 + product6 * product70.y;
            float sum129 = 0.05240778 - (product70.x * value2 + product7 * product70.y) * rsqrt(dot(sum128, sum128));
            float2 sum130 = round((factor1 * product70 + noiseMapSSAOSample.xy * g_screen.zw) * g_screen.xy)
                * g_screen.zw + product1;
            float2 ratio43 = sum130 / g_DRRParams.xy;
            float4 blended36 = lerp(g_cameraDirsVS[0], g_cameraDirsVS[1], ratio43.y);
            float sum134 = lowPrecisionDepthTextureX16 * g_farPlane.x - product3;

            dotProduct14 = dot(float3(sum104, sum134), float3(sum104, sum134));
            condition11 = dotProduct14 < product8;

            float lowPrecisionDepthTextureX25;

            if (UseLowPrecisionDepth)
            {
                lowPrecisionDepthTextureX25 = tex2Dlod(g_LowPrecisionDepthTexturePOINTSampler,
                    float4(sum130, 0.0, 0.0)).x;
            }
            else
            {
                lowPrecisionDepthTextureX25 = abs(tex2Dlod(g_hierarchicalZMapSampler, float4(sum130, 0.0, value)).x);
            }

            float2 sum135 = lerp(blended36.xy, blended36.zw, ratio43.x) * lowPrecisionDepthTextureX25 - product2;
            float product71 = (product21 - lowPrecisionDepthTextureX25 * g_farPlane.x) * rsqrt(dot(sum135, sum135));
            float ratio44 = product71 / sqrt(product71 * product71 + 1.0);
            float sum136 = g_farPlane.x * lowPrecisionDepthTextureX25 - product3;
            float dotProduct15 = dot(float3(sum135, sum136), float3(sum135, sum136));
            bool condition12 = dotProduct15 < product8;
            float ratio52 = sum129 / sqrt(sum129 * sum129 + 1.0);

            value65 = condition12 ? max(ratio44, ratio52) : ratio52;
            value66 = condition12 ? (dotProduct15 * ratio3 + 1.0) * max(ratio44 - ratio52, 0.0) : 0.0;

            float sum154 = value55 * g_screen.z + sum106;
            float sum155 = value56 * g_screen.w + sum107;
            float4 blended42 = lerp(g_cameraDirsVS[0], g_cameraDirsVS[1], sum155 / g_DRRParams.y);

            if (UseLowPrecisionDepth)
            {
                lowPrecisionDepthTextureX30 = tex2Dlod(g_LowPrecisionDepthTexturePOINTSampler,
                    float4(float2(sum154, sum155), 0.0, 0.0)).x;
            }
            else
            {
                lowPrecisionDepthTextureX30 = abs(tex2Dlod(g_hierarchicalZMapSampler,
                    float4(float2(sum154, sum155), 0.0, value)).x);
            }

            sum159 = lerp(blended42.xy, blended42.zw, sum154 / g_DRRParams.x) * lowPrecisionDepthTextureX30 - product2;

            float sum160 = g_farPlane.x * lowPrecisionDepthTextureX30 - product3;

            dotProduct23 = dot(float3(sum159, sum160), float3(sum159, sum160));
            condition23 = dotProduct23 < product8;
            dotProduct28 = dot(float3(sum105, sum118), float3(sum105, sum118));

            float product97 = (product21 - lowPrecisionDepthTextureX11 * g_farPlane.x) * rsqrt(dot(sum105, sum105));

            ratio60 = product97 / sqrt(product97 * product97 + 1.0);

            float sum172 = g_farPlane.x * lowPrecisionDepthTextureX18 - product3;
            float dotProduct30 = dot(float3(sum117, sum172), float3(sum117, sum172));
            bool condition32 = dotProduct30 < product8;

            value102 = condition32 ? max(ratio38, ratio37) : ratio37;
            value103 = condition32 ? (dotProduct30 * ratio3 + 1.0) * max(ratio38 - ratio37, 0.0) : 0.0;
            condition34 = dotProduct28 < product8;

            if (!LowQuality)
            {
                float2 sum86 = product55 * 2.0 + sum84;
                float2 ratio27 = sum86 / g_DRRParams.xy;
                float4 blended22 = lerp(g_cameraDirsVS[0], g_cameraDirsVS[1], ratio27.y);
                float lowPrecisionDepthTextureX12;

                if (UseLowPrecisionDepth)
                {
                    lowPrecisionDepthTextureX12 = tex2Dlod(g_LowPrecisionDepthTexturePOINTSampler,
                        float4(sum86, 0.0, 0.0)).x;
                }
                else
                {
                    lowPrecisionDepthTextureX12 = abs(tex2Dlod(g_hierarchicalZMapSampler, float4(sum86, 0.0, value)).x);
                }

                float2 sum90 = lerp(blended22.xy, blended22.zw, ratio27.x) * lowPrecisionDepthTextureX12 - product2;
                float sum91 = lowPrecisionDepthTextureX12 * g_farPlane.x - product3;

                dotProduct4 = dot(float3(sum90, sum91), float3(sum90, sum91));
                condition5 = dotProduct4 < product8;

                float product59 = (product21 - lowPrecisionDepthTextureX12 * g_farPlane.x) * rsqrt(dot(sum90, sum90));

                ratio29 = product59 / sqrt(product59 * product59 + 1.0);
                sum54 = product27 * 3.0 + sum39;
                ratio19 = sum54 / g_DRRParams.xy;
                blended24 = lerp(g_cameraDirsVS[0], g_cameraDirsVS[1], ratio19.y);

                float2 sum85 = product55 * 3.0 + sum84;
                float2 ratio31 = sum85 / g_DRRParams.xy;
                float4 blended25 = lerp(g_cameraDirsVS[0], g_cameraDirsVS[1], ratio31.y);
                float lowPrecisionDepthTextureX14;

                if (UseLowPrecisionDepth)
                {
                    lowPrecisionDepthTextureX14 = tex2Dlod(g_LowPrecisionDepthTexturePOINTSampler,
                        float4(sum85, 0.0, 0.0)).x;
                }
                else
                {
                    lowPrecisionDepthTextureX14 = abs(tex2Dlod(g_hierarchicalZMapSampler, float4(sum85, 0.0, value)).x);
                }

                float2 sum97 = lerp(blended25.xy, blended25.zw, ratio31.x) * lowPrecisionDepthTextureX14 - product2;
                float sum99 = g_farPlane.x * lowPrecisionDepthTextureX14 - product3;

                dotProduct7 = dot(float3(sum97, sum99), float3(sum97, sum99));
                product63 = (product21 - lowPrecisionDepthTextureX14 * g_farPlane.x) * rsqrt(dot(sum97, sum97));

                float sum108 = product66 * 2.0 + sum106;
                float sum109 = product67 * 2.0 + sum107;
                float4 blended31 = lerp(g_cameraDirsVS[0], g_cameraDirsVS[1], sum109 / g_DRRParams.y);
                float lowPrecisionDepthTextureX17;

                if (UseLowPrecisionDepth)
                {
                    lowPrecisionDepthTextureX17 = tex2Dlod(g_LowPrecisionDepthTexturePOINTSampler,
                        float4(float2(sum108, sum109), 0.0, 0.0)).x;
                }
                else
                {
                    lowPrecisionDepthTextureX17 = abs(tex2Dlod(g_hierarchicalZMapSampler,
                        float4(float2(sum108, sum109), 0.0, value)).x);
                }

                float2 sum110 = lerp(blended31.xy, blended31.zw, sum108 / g_DRRParams.x) * lowPrecisionDepthTextureX17
                    - product2;
                float sum112 = g_farPlane.x * lowPrecisionDepthTextureX17 - product3;

                dotProduct10 = dot(float3(sum110, sum112), float3(sum110, sum112));

                float2 sum120 = product70 * 2.0 + sum59;
                float2 ratio41 = sum120 / g_DRRParams.xy;
                float4 blended34 = lerp(g_cameraDirsVS[0], g_cameraDirsVS[1], ratio41.y);
                float lowPrecisionDepthTextureX20;

                if (UseLowPrecisionDepth)
                {
                    lowPrecisionDepthTextureX20 = tex2Dlod(g_LowPrecisionDepthTexturePOINTSampler,
                        float4(sum120, 0.0, 0.0)).x;
                }
                else
                {
                    lowPrecisionDepthTextureX20 = abs(tex2Dlod(g_hierarchicalZMapSampler,
                        float4(sum120, 0.0, value)).x);
                }

                float2 sum122 = lerp(blended34.xy, blended34.zw, ratio41.x) * lowPrecisionDepthTextureX20 - product2;
                float2 sum121 = product70 * 3.0 + sum59;
                float2 ratio42 = sum121 / g_DRRParams.xy;
                float4 blended35 = lerp(g_cameraDirsVS[0], g_cameraDirsVS[1], ratio42.y);
                float lowPrecisionDepthTextureX21;

                if (UseLowPrecisionDepth)
                {
                    lowPrecisionDepthTextureX21 = tex2Dlod(g_LowPrecisionDepthTexturePOINTSampler,
                        float4(sum121, 0.0, 0.0)).x;
                }
                else
                {
                    lowPrecisionDepthTextureX21 = abs(tex2Dlod(g_hierarchicalZMapSampler,
                        float4(sum121, 0.0, value)).x);
                }

                float sum123 = lowPrecisionDepthTextureX20 * g_farPlane.x - product3;

                dotProduct11 = dot(float3(sum122, sum123), float3(sum122, sum123));

                float2 sum124 = lerp(blended35.xy, blended35.zw, ratio42.x) * lowPrecisionDepthTextureX21 - product2;
                float sum127 = g_farPlane.x * lowPrecisionDepthTextureX21 - product3;

                dotProduct13 = dot(float3(sum124, sum127), float3(sum124, sum127));
                condition10 = dotProduct11 < product8;
                sum42 = product27 * 2.0 + sum39;
                ratio17 = sum42 / g_DRRParams.xy;
                blended39 = lerp(g_cameraDirsVS[0], g_cameraDirsVS[1], ratio17.y);

                float product78 = (product21 - lowPrecisionDepthTextureX20 * g_farPlane.x) * rsqrt(dot(sum122, sum122));

                ratio49 = product78 / sqrt(product78 * product78 + 1.0);

                float sum150 = product66 * 3.0 + sum106;
                float sum151 = product67 * 3.0 + sum107;
                float4 blended41 = lerp(g_cameraDirsVS[0], g_cameraDirsVS[1], sum151 / g_DRRParams.y);
                float lowPrecisionDepthTextureX29;

                if (UseLowPrecisionDepth)
                {
                    lowPrecisionDepthTextureX29 = tex2Dlod(g_LowPrecisionDepthTexturePOINTSampler,
                        float4(float2(sum150, sum151), 0.0, 0.0)).x;
                }
                else
                {
                    lowPrecisionDepthTextureX29 = abs(tex2Dlod(g_hierarchicalZMapSampler,
                        float4(float2(sum150, sum151), 0.0, value)).x);
                }

                float2 sum152 = lerp(blended41.xy, blended41.zw, sum150 / g_DRRParams.x) * lowPrecisionDepthTextureX29
                    - product2;
                float sum153 = g_farPlane.x * lowPrecisionDepthTextureX29 - product3;
                float dotProduct20 = dot(float3(sum152, sum153), float3(sum152, sum153));
                float product86 = (product21 - lowPrecisionDepthTextureX17 * g_farPlane.x) * rsqrt(dot(sum110, sum110));

                ratio54 = product86 / sqrt(product86 * product86 + 1.0);
                condition24 = dotProduct10 < product8;

                float product90 = (product21 - lowPrecisionDepthTextureX21 * g_farPlane.x) * rsqrt(dot(sum124, sum124));

                ratio57 = product90 / sqrt(product90 * product90 + 1.0);
                condition29 = dotProduct13 < product8;
                condition31 = dotProduct20 < product8;
                sum171 = dotProduct20 * ratio3 + 1.0;
                condition33 = dotProduct7 < product8;
                product100 = (product21 - lowPrecisionDepthTextureX29 * g_farPlane.x) * rsqrt(dot(sum152, sum152));
                value126 = sqrt(product100 * product100 + 1.0);
            }
        }

        float sum24, ratio5, ratio7, sum27, sum47, lowPrecisionDepthTextureX3, sum52, sum87, sum93, ratio30, ratio25;
        float4 blended8, blended10;

        if (!LowQuality)
        {
            sum24 = product18 * 2.0 + sum16;
            ratio5 = sum24 / g_DRRParams.x;
            sum27 = product18 * 3.0 + sum16;
            ratio7 = sum27 / g_DRRParams.x;
            sum47 = product28 * 3.0 + sum33;
            blended8 = lerp(g_cameraDirsVS[0], g_cameraDirsVS[1], sum47 / g_DRRParams.y);
            sum52 = product28 * 2.0 + sum33;
            blended10 = lerp(g_cameraDirsVS[0], g_cameraDirsVS[1], sum52 / g_DRRParams.y);
            sum87 = product54 * 2.0 + sum69;
            ratio25 = sum87 / g_DRRParams.x;
            sum93 = product54 * 3.0 + sum69;
            ratio30 = sum93 / g_DRRParams.x;

            if (!EnableTAA)
            {
                if (UseLowPrecisionDepth)
                {
                    lowPrecisionDepthTextureX3 = tex2Dlod(g_LowPrecisionDepthTexturePOINTSampler,
                        float4(float2(sum42.x, sum52), 0.0, 0.0)).x;
                }
                else
                {
                    lowPrecisionDepthTextureX3 = abs(tex2Dlod(g_hierarchicalZMapSampler,
                        float4(float2(sum42.x, sum52), 0.0, value)).x);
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
        float sum19 = value7 * g_screen.z + sum18;
        float ratio4 = sum19 / g_DRRParams.x;
        float sum20 = value8 * g_screen.w + sum15;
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

        float2 sum28 = value13 + product6 * product17;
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

        float sum29 = 0.05240778 - (value14 + product7 * product17) * rsqrt(dot(sum28, sum28));
        float ratio9 = sum29 / sqrt(sum29 * sum29 + 1.0);
        float sum30 = round((factor1 * product16 + value6) * g_screen.x) * g_screen.z + product1.x;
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
        float ratio11 = sum37 / g_DRRParams.x;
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
            value21 = ratio13.x;
        }
        else
        {
            value21 = ratio11;
        }

        float lowPrecisionDepthTextureX1;

        if (UseLowPrecisionDepth)
        {
            lowPrecisionDepthTextureX1 = tex2Dlod(g_LowPrecisionDepthTexturePOINTSampler,
                float4(float2(value20, sum34), 0.0, 0.0)).x;
        }
        else
        {
            lowPrecisionDepthTextureX1 = abs(tex2Dlod(g_hierarchicalZMapSampler,
                float4(float2(value20, sum34), 0.0, value)).x);
        }

        float2 sum41 = lerp(blended7.xy, blended7.zw, value21) * lowPrecisionDepthTextureX1 - product2;
        float product36 = (product21 - lowPrecisionDepthTextureX1 * g_farPlane.x) * rsqrt(dot(sum41, sum41));
        float ratio14 = product36 / sqrt(product36 * product36 + 1.0);
        float sum43 = g_farPlane.x * lowPrecisionDepthTextureX1 - product3;
        float dotProduct = dot(float3(sum41, sum43), float3(sum41, sum43));
        bool condition2 = dotProduct < product8;
        float sum44 = dotProduct * ratio3 + 1.0;
        float sum48 = value19 * g_screen.z + sum38;
        float value22;

        if (!EnableTAA)
        {
            value22 = sum49.x;
        }
        else
        {
            value22 = sum48;
        }

        float lowPrecisionDepthTextureX2;

        if (UseLowPrecisionDepth)
        {
            lowPrecisionDepthTextureX2 = tex2Dlod(g_LowPrecisionDepthTexturePOINTSampler,
                float4(float2(value22, sum50), 0.0, 0.0)).x;
        }
        else
        {
            lowPrecisionDepthTextureX2 = abs(tex2Dlod(g_hierarchicalZMapSampler,
                float4(float2(value22, sum50), 0.0, value)).x);
        }

        float product37 = lowPrecisionDepthTextureX2 * g_farPlane.x;
        float value29;

        if (EnableTAA)
        {
            value29 = noiseMapSSAOY1;
        }
        else
        {
            value29 = sum58.x;
            sum12 = sum58.x;
        }

        float product43 = product10.y * value29;
        float value30 = round(product43 * g_screen.y);
        float product44 = value30 * g_screen.w;
        float product45 = factor1 * product17;
        float product46 = factor1 * product44;
        float value31;

        if (!EnableTAA)
        {
            value31 = product46;
        }
        else
        {
            value31 = product45;
            product45 = product46;
        }

        float sum60 = round((product45 + value5 * g_screen.w) * g_screen.y) * g_screen.w + product1.y;
        float sum61 = round(factor1 * product43 * g_screen.y) * g_screen.w + product1.y;
        float sum62 = value30 * g_screen.w + sum61;
        float value32;

        if (EnableTAA && !UseLowPrecisionDepth || !EnableTAA && UseLowPrecisionDepth)
        {
            value32 = sum62;
        }
        else
        {
            value32 = sum20;
        }

        float value33;

        if (EnableTAA && !UseLowPrecisionDepth || !EnableTAA && UseLowPrecisionDepth)
        {
            value33 = sum20;
        }
        else
        {
            value33 = sum62;
        }

        float4 blended12 = lerp(g_cameraDirsVS[0], g_cameraDirsVS[1], sum62 / g_DRRParams.y);
        float4 blended13 = lerp(g_cameraDirsVS[0], g_cameraDirsVS[1], sum60 / g_DRRParams.y);
        float sum64 = round((value31 + sum12 * g_screen.w) * g_screen.y) * g_screen.w + product1.y;
        float4 blended14 = lerp(g_cameraDirsVS[0], g_cameraDirsVS[1], sum64 / g_DRRParams.y);
        float value36;

        if (EnableTAA)
        {
            value36 = -noiseMapSSAOY1;
        }
        else
        {
            value36 = sum58.y;
        }

        float2 sum67 = product23 + product6 * product44;
        float sum68 = 0.05240778 - (product24 + product7 * product44) * rsqrt(dot(sum67, sum67));
        float ratio21 = sum68 / sqrt(sum68 * sum68 + 1.0);
        float product48 = product10.y * value36;
        float sum70 = round(product48 * factor1 * g_screen.y) * g_screen.w + product1.y;
        float value40 = round(product48 * g_screen.y);
        float product49 = value40 * g_screen.w;
        float2 product50 = product6 * product49;
        float product51 = product7 * product49;
        float product52 = factor1 * product49;
        float2 value41;

        if (!EnableTAA)
        {
            value41 = product6 * product27.y;
        }
        else
        {
            value41 = product50;
        }

        float value42;

        if (!EnableTAA)
        {
            value42 = product7 * product27.y;
        }
        else
        {
            value42 = product51;
        }

        float2 sum80 = product54 * value1 + value41;
        float sum81 = 0.05240778 - (product54 * value2 + value42) * rsqrt(dot(sum80, sum80));
        float ratio24 = sum81 / sqrt(sum81 * sum81 + 1.0);
        float value43;

        if (!EnableTAA)
        {
            value43 = product56.y;
        }
        else
        {
            value43 = product52;
        }

        float value44;

        if (!EnableTAA)
        {
            value44 = sum83 / sqrt(sum83 * sum83 + 1.0);
        }
        else
        {
            value44 = ratio24;
        }

        float value48;

        if (!EnableTAA)
        {
            ratio23 = sum79 / g_DRRParams.x;
            value48 = ratio4;
        }
        else
        {
            value48 = ratio32;
        }

        if (!EnableTAA)
        {
            ratio4 = ratio32;
        }

        float2 blended26 = lerp(blended12.xy, blended12.zw, value48);
        float sum101 = value40 * g_screen.w + sum70;
        float value49;

        if (!EnableTAA)
        {
            value49 = sum49.y;
        }
        else
        {
            value49 = sum101;
        }

        float ratio34 = sum48 / g_DRRParams.x;
        float value50;

        if (!EnableTAA)
        {
            value50 = ratio16.x;
        }
        else
        {
            value50 = ratio34;
            ratio34 = ratio33;
        }

        float4 blended28 = lerp(g_cameraDirsVS[0], g_cameraDirsVS[1], sum101 / g_DRRParams.y);
        float2 blended29 = lerp(blended28.xy, blended28.zw, ratio34);
        float2 value51;

        if (!EnableTAA)
        {
            value51 = lerp(blended27.xy, blended27.zw, ratio33);
        }
        else
        {
            value51 = blended29;
        }

        float lowPrecisionDepthTextureX15;

        if (!EnableTAA)
        {
            if (UseLowPrecisionDepth)
            {
                lowPrecisionDepthTextureX15 = tex2Dlod(g_LowPrecisionDepthTexturePOINTSampler,
                    float4(float2(sum48, sum101), 0.0, 0.0)).x;
            }
            else
            {
                lowPrecisionDepthTextureX15 = abs(tex2Dlod(g_hierarchicalZMapSampler,
                    float4(float2(sum48, sum101), 0.0, value)).x);
            }
        }
        else
        {
            lowPrecisionDepthTextureX15 = lowPrecisionDepthTextureX2;
        }

        float sum102 = g_farPlane.x * lowPrecisionDepthTextureX15 - product3;
        float value52;

        if (!EnableTAA)
        {
            value52 = product37 - product3;
        }
        else
        {
            value52 = sum102;
        }

        float lowPrecisionDepthTextureX22;

        if (UseLowPrecisionDepth)
        {
            lowPrecisionDepthTextureX22 = tex2Dlod(g_LowPrecisionDepthTexturePOINTSampler,
                float4(float2(sum30, sum64), 0.0, 0.0)).x;
        }
        else
        {
            lowPrecisionDepthTextureX22 = abs(tex2Dlod(g_hierarchicalZMapSampler,
                float4(float2(sum30, sum64), 0.0, value)).x);
        }

        float2 sum132 = lerp(blended14.xy, blended14.zw, sum30 / g_DRRParams.x) * lowPrecisionDepthTextureX22
            - product2;
        float4 blended37 = lerp(g_cameraDirsVS[0], g_cameraDirsVS[1], sum20 / g_DRRParams.y);
        float2 blended38 = lerp(blended37.xy, blended37.zw, ratio4);
        float2 value59;

        if (!EnableTAA)
        {
            value59 = blended38;
        }
        else
        {
            value59 = blended26;
            blended26 = blended38;
        }

        float product74 = (product21 - lowPrecisionDepthTextureX22 * g_farPlane.x) * rsqrt(dot(sum132, sum132));
        float ratio46 = product74 / sqrt(product74 * product74 + 1.0);
        float lowPrecisionDepthTextureX28;

        if (!UseLowPrecisionDepth)
        {
            lowPrecisionDepthTextureX28 = abs(tex2Dlod(g_hierarchicalZMapSampler,
                float4(float2(sum19, value33), 0.0, value)).x);
        }
        else
        {
            lowPrecisionDepthTextureX28 = tex2Dlod(g_LowPrecisionDepthTexturePOINTSampler,
                float4(float2(sum19, value32), 0.0, 0.0)).x;
        }

        float sum146 = g_farPlane.x * lowPrecisionDepthTextureX28 - product3;
        float2 sum147 = blended26 * lowPrecisionDepthTextureX28 - product2;
        float dotProduct19 = dot(float3(sum147, sum146), float3(sum147, sum146));
        bool condition15 = dotProduct19 < product8;
        float product76 = (product21 - lowPrecisionDepthTextureX28 * g_farPlane.x) * rsqrt(dot(sum147, sum147));
        float ratio47 = product76 / sqrt(product76 * product76 + 1.0);
        float2 sum148 = lerp(blended9.xy, blended9.zw, value50) * lowPrecisionDepthTextureX2 - product2;
        float value62 = rsqrt(dot(sum148, sum148));
        float sum157 = g_farPlane.x * lowPrecisionDepthTextureX22 - product3;
        float dotProduct22 = dot(float3(sum132, sum157), float3(sum132, sum157));
        bool condition20 = dotProduct22 < product8;
        float sum158 = dotProduct22 * ratio3 + 1.0;
        float lowPrecisionDepthTextureX31;

        if (UseLowPrecisionDepth)
        {
            lowPrecisionDepthTextureX31 = tex2Dlod(g_LowPrecisionDepthTexturePOINTSampler,
                float4(float2(sum100, value49), 0.0, 0.0)).x;
        }
        else
        {
            lowPrecisionDepthTextureX31 = abs(tex2Dlod(g_hierarchicalZMapSampler,
                float4(float2(sum100, value49), 0.0, value)).x);
        }

        float sum165 = g_farPlane.x * lowPrecisionDepthTextureX31 - product3;
        float dotProduct24 = dot(float3(sum148, value52), float3(sum148, value52));
        bool condition25 = dotProduct24 < product8;
        float sum166 = dotProduct24 * ratio3 + 1.0;
        float2 sum168 = value51 * lowPrecisionDepthTextureX31 - product2;
        float dotProduct26 = dot(float3(sum168, sum165), float3(sum168, sum165));
        bool condition27 = dotProduct26 < product8;
        float sum169 = dotProduct26 * ratio3 + 1.0;
        float product92 = (product21 - lowPrecisionDepthTextureX31 * g_farPlane.x) * rsqrt(dot(sum168, sum168));
        float ratio58 = product92 / sqrt(product92 * product92 + 1.0);
        float value96;

        if (EnableTAA)
        {
            ratio36 = ratio58;
        }
        else
        {
            value96 = dotProduct23 * ratio3 + 1.0;
        }

        if (EnableTAA)
        {
            value96 = sum158;
        }

        float sum177 = round((value43 - noiseMapSSAOY1 * g_screen.w) * g_screen.y) * g_screen.w + product1.y;
        float4 blended43 = lerp(g_cameraDirsVS[0], g_cameraDirsVS[1], sum177 / g_DRRParams.y);
        float lowPrecisionDepthTextureX32;

        if (UseLowPrecisionDepth)
        {
            lowPrecisionDepthTextureX32 = tex2Dlod(g_LowPrecisionDepthTexturePOINTSampler,
                float4(float2(sum79, sum177), 0.0, 0.0)).x;
        }
        else
        {
            lowPrecisionDepthTextureX32 = abs(tex2Dlod(g_hierarchicalZMapSampler,
                float4(float2(sum79, sum177), 0.0, value)).x);
        }

        float2 sum178 = lerp(blended43.xy, blended43.zw, ratio23) * lowPrecisionDepthTextureX32 - product2;
        float product102 = rsqrt(dot(sum178, sum178)) * (product21 - lowPrecisionDepthTextureX32 * g_farPlane.x);
        float ratio61 = product102 / sqrt(product102 * product102 + 1.0);
        float sum179 = g_farPlane.x * lowPrecisionDepthTextureX32 - product3;
        float dotProduct31 = dot(float3(sum178, sum179), float3(sum178, sum179));
        bool condition35 = dotProduct31 < product8;
        float value130 = condition35 ? max(ratio61, value44) : value44;
        float value136 = max(ratio36 - value130, 0.0);
        float value139 = condition35 ? (dotProduct31 * ratio3 + 1.0) * max(ratio61 - value44, 0.0) : 0.0;
        bool condition3, condition4, condition6, condition8, condition9, condition13, condition14, condition16,
            condition17, condition18;
        float product38, dotProduct1, dotProduct2, product39, value27, ratio26, sum89, ratio28, product60, sum95,
            dotProduct6, dotProduct9, ratio39, sum126, product72, dotProduct16, ratio45, sum145, value60, ratio48,
            ratio50, value61, sum149, value131;
        float2 sum56;

        if (!LowQuality)
        {
            float sum22 = product16 * 2.0 + sum18;
            float sum23 = product17 * 2.0 + sum15;
            float4 blended4 = lerp(g_cameraDirsVS[0], g_cameraDirsVS[1], sum23 / g_DRRParams.y);
            float ratio6 = sum22 / g_DRRParams.x;
            float value10;

            if (!EnableTAA)
            {
                value10 = ratio5;
            }
            else
            {
                value10 = ratio6;
                ratio6 = ratio5;
            }

            float2 blended5 = lerp(blended4.xy, blended4.zw, value10);
            float sum25 = product16 * 3.0 + sum18;
            float sum26 = product17 * 3.0 + sum15;
            float4 blended6 = lerp(g_cameraDirsVS[0], g_cameraDirsVS[1], sum26 / g_DRRParams.y);
            float value11;

            if (!EnableTAA)
            {
                value11 = sum27;
            }
            else
            {
                value11 = sum25;
            }

            if (!EnableTAA)
            {
                sum27 = sum25;
            }

            float lowPrecisionDepthTextureX;

            if (UseLowPrecisionDepth)
            {
                lowPrecisionDepthTextureX = tex2Dlod(g_LowPrecisionDepthTexturePOINTSampler,
                    float4(float2(value11, sum26), 0.0, 0.0)).x;
            }
            else
            {
                lowPrecisionDepthTextureX = abs(tex2Dlod(g_hierarchicalZMapSampler,
                    float4(float2(value11, sum26), 0.0, value)).x);
            }

            float ratio8 = sum25 / g_DRRParams.x;
            float value12;

            if (!EnableTAA)
            {
                value12 = ratio8;
            }
            else
            {
                value12 = ratio7;
            }

            float sum46 = product33 * 3.0 + sum38;
            float ratio15 = sum46 / g_DRRParams.x;
            float sum51 = product33 * 2.0 + sum38;
            float ratio18 = sum51 / g_DRRParams.x;
            float value24;

            if (!EnableTAA)
            {
                value24 = ratio17.x;
            }
            else
            {
                value24 = ratio18;
            }

            float2 blended11 = lerp(blended10.xy, blended10.zw, value24);
            float value25;

            if (!EnableTAA)
            {
                value25 = sum54.x;
            }
            else
            {
                value25 = sum46;
            }

            float value26;

            if (!EnableTAA)
            {
                value26 = ratio19.x;
            }
            else
            {
                value26 = ratio15;
            }

            float lowPrecisionDepthTextureX4;

            if (UseLowPrecisionDepth)
            {
                lowPrecisionDepthTextureX4 = tex2Dlod(g_LowPrecisionDepthTexturePOINTSampler,
                    float4(float2(value25, sum47), 0.0, 0.0)).x;
            }
            else
            {
                lowPrecisionDepthTextureX4 = abs(tex2Dlod(g_hierarchicalZMapSampler,
                    float4(float2(value25, sum47), 0.0, value)).x);
            }

            if (EnableTAA)
            {
                lowPrecisionDepthTextureX3 = lowPrecisionDepthTextureX4;
            }

            float2 sum55 = lerp(blended8.xy, blended8.zw, value26) * lowPrecisionDepthTextureX4 - product2;

            value27 = rsqrt(dot(sum55, sum55));
            product39 = lowPrecisionDepthTextureX4 * g_farPlane.x;

            float sum57 = g_farPlane.x * lowPrecisionDepthTextureX3 - product3;
            float value28;

            if (!EnableTAA)
            {
                value28 = product39 - product3;
            }
            else
            {
                value28 = sum57;
            }

            dotProduct1 = dot(float3(sum55, value28), float3(sum55, value28));
            condition3 = dotProduct1 < product8;

            float sum63 = product44 * 2.0 + sum61;
            float value34;

            if (!EnableTAA)
            {
                value34 = sum23;
            }
            else
            {
                value34 = sum63;
            }

            if (!EnableTAA)
            {
                sum23 = sum63;
            }

            float lowPrecisionDepthTextureX5;

            if (UseLowPrecisionDepth)
            {
                lowPrecisionDepthTextureX5 = tex2Dlod(g_LowPrecisionDepthTexturePOINTSampler,
                    float4(float2(sum24, value34), 0.0, 0.0)).x;
            }
            else
            {
                lowPrecisionDepthTextureX5 = abs(tex2Dlod(g_hierarchicalZMapSampler,
                    float4(float2(sum24, value34), 0.0, value)).x);
            }

            float4 blended15 = lerp(g_cameraDirsVS[0], g_cameraDirsVS[1], sum63 / g_DRRParams.y);
            float2 blended16 = lerp(blended15.xy, blended15.zw, ratio6);
            float2 value35;

            if (!EnableTAA)
            {
                value35 = blended5;
            }
            else
            {
                value35 = blended16;
                blended16 = blended5;
            }

            float2 sum65 = value35 * lowPrecisionDepthTextureX5 - product2;
            float lowPrecisionDepthTextureX6;

            if (UseLowPrecisionDepth)
            {
                lowPrecisionDepthTextureX6 = tex2Dlod(g_LowPrecisionDepthTexturePOINTSampler,
                    float4(float2(sum22, sum23), 0.0, 0.0)).x;
            }
            else
            {
                lowPrecisionDepthTextureX6 = abs(tex2Dlod(g_hierarchicalZMapSampler,
                    float4(float2(sum22, sum23), 0.0, value)).x);
            }

            float2 value37;

            if (!EnableTAA)
            {
                value37 = lerp(blended6.xy, blended6.zw, ratio7);
            }
            else
            {
                value37 = lerp(blended6.xy, blended6.zw, ratio8);
            }

            float2 sum66 = value37 * lowPrecisionDepthTextureX - product2;
            float sum74 = product49 * 3.0 + sum70;
            float4 blended18 = lerp(g_cameraDirsVS[0], g_cameraDirsVS[1], sum74 / g_DRRParams.y);
            float sum76 = product49 * 2.0 + sum70;

            if (!EnableTAA)
            {
                sum52 = sum76;
            }

            float4 blended19 = lerp(g_cameraDirsVS[0], g_cameraDirsVS[1], sum76 / g_DRRParams.y);
            float lowPrecisionDepthTextureX9;

            if (UseLowPrecisionDepth)
            {
                lowPrecisionDepthTextureX9 = tex2Dlod(g_LowPrecisionDepthTexturePOINTSampler,
                    float4(float2(sum51, sum52), 0.0, 0.0)).x;
            }
            else
            {
                lowPrecisionDepthTextureX9 = abs(tex2Dlod(g_hierarchicalZMapSampler,
                    float4(float2(sum51, sum52), 0.0, value)).x);
            }

            float sum78 = g_farPlane.x * lowPrecisionDepthTextureX9 - product3;

            if (EnableTAA)
            {
                ratio18 = ratio25;
            }

            float2 blended21 = lerp(blended19.xy, blended19.zw, ratio18);
            float2 value45;

            if (!EnableTAA)
            {
                value45 = blended21;
            }
            else
            {
                value45 = blended11;
            }

            float2 sum88 = value45 * lowPrecisionDepthTextureX9 - product2;
            float product57 = (product21 - lowPrecisionDepthTextureX9 * g_farPlane.x) * rsqrt(dot(sum88, sum88));

            ratio26 = product57 / sqrt(product57 * product57 + 1.0);

            float dotProduct3 = dot(float3(sum88, sum78), float3(sum88, sum78));

            condition4 = dotProduct3 < product8;
            sum89 = dotProduct3 * ratio3 + 1.0;

            float product58 = (product21 - lowPrecisionDepthTextureX5 * g_farPlane.x) * rsqrt(dot(sum65, sum65));

            ratio28 = product58 / sqrt(product58 * product58 + 1.0);

            if (EnableTAA)
            {
                ratio15 = ratio30;
            }

            float2 blended23 = lerp(blended18.xy, blended18.zw, ratio15);
            float value46;

            if (!EnableTAA)
            {
                value46 = sum54.y;
            }
            else
            {
                value46 = sum74;
            }

            float lowPrecisionDepthTextureX13;

            if (UseLowPrecisionDepth)
            {
                lowPrecisionDepthTextureX13 = tex2Dlod(g_LowPrecisionDepthTexturePOINTSampler,
                    float4(float2(sum93, value46), 0.0, 0.0)).x;
            }
            else
            {
                lowPrecisionDepthTextureX13 = abs(tex2Dlod(g_hierarchicalZMapSampler,
                    float4(float2(sum93, value46), 0.0, value)).x);
            }

            float2 value47;

            if (!EnableTAA)
            {
                value47 = lerp(blended24.xy, blended24.zw, ratio30);
            }
            else
            {
                value47 = blended23;
            }

            float2 sum96 = value47 * lowPrecisionDepthTextureX13 - product2;
            float sum98 = g_farPlane.x * lowPrecisionDepthTextureX - product3;

            dotProduct6 = dot(float3(sum66, sum98), float3(sum66, sum98));

            float sum111 = g_farPlane.x * lowPrecisionDepthTextureX13 - product3;

            dotProduct9 = dot(float3(sum96, sum111), float3(sum96, sum111));

            float product69 = (product21 - lowPrecisionDepthTextureX * g_farPlane.x) * rsqrt(dot(sum66, sum66));

            ratio39 = product69 / sqrt(product69 * product69 + 1.0);
            condition8 = dotProduct6 < product8;

            float sum125 = g_farPlane.x * lowPrecisionDepthTextureX5 - product3;
            float dotProduct12 = dot(float3(sum65, sum125), float3(sum65, sum125));

            condition9 = dotProduct12 < product8;
            sum126 = dotProduct12 * ratio3 + 1.0;

            if (!EnableTAA)
            {
                sum76 = sum42.y;
            }

            float sum133 = product44 * 3.0 + sum61;

            product72 = (product21 - lowPrecisionDepthTextureX13 * g_farPlane.x) * rsqrt(dot(sum96, sum96));

            if (!EnableTAA)
            {
                blended21 = lerp(blended39.xy, blended39.zw, ratio25);
            }

            float lowPrecisionDepthTextureX26;

            if (UseLowPrecisionDepth)
            {
                lowPrecisionDepthTextureX26 = tex2Dlod(g_LowPrecisionDepthTexturePOINTSampler,
                    float4(float2(sum87, sum76), 0.0, 0.0)).x;
            }
            else
            {
                lowPrecisionDepthTextureX26 = abs(tex2Dlod(g_hierarchicalZMapSampler,
                    float4(float2(sum87, sum76), 0.0, value)).x);
            }

            float2 sum139 = blended21 * lowPrecisionDepthTextureX26 - product2;
            float sum140 = g_farPlane.x * lowPrecisionDepthTextureX26 - product3;

            dotProduct16 = dot(float3(sum139, sum140), float3(sum139, sum140));
            condition13 = dotProduct16 < product8;

            float product73 = (product21 - lowPrecisionDepthTextureX26 * g_farPlane.x) * rsqrt(dot(sum139, sum139));

            ratio45 = product73 / sqrt(product73 * product73 + 1.0);

            float4 blended40 = lerp(g_cameraDirsVS[0], g_cameraDirsVS[1], sum133 / g_DRRParams.y);
            float lowPrecisionDepthTextureX27;

            if (UseLowPrecisionDepth)
            {
                lowPrecisionDepthTextureX27 = tex2Dlod(g_LowPrecisionDepthTexturePOINTSampler,
                    float4(float2(sum27, sum133), 0.0, 0.0)).x;
            }
            else
            {
                lowPrecisionDepthTextureX27 = abs(tex2Dlod(g_hierarchicalZMapSampler,
                    float4(float2(sum27, sum133), 0.0, value)).x);
            }

            float2 sum141 = lerp(blended40.xy, blended40.zw, value12) * lowPrecisionDepthTextureX27 - product2;
            float sum142 = g_farPlane.x * lowPrecisionDepthTextureX27 - product3;
            float dotProduct17 = dot(float3(sum141, sum142), float3(sum141, sum142));
            float2 sum143 = blended16 * lowPrecisionDepthTextureX6 - product2;
            float sum144 = g_farPlane.x * lowPrecisionDepthTextureX6 - product3;
            float dotProduct18 = dot(float3(sum143, sum144), float3(sum143, sum144));

            condition14 = dotProduct18 < product8;
            sum145 = dotProduct18 * ratio3 + 1.0;

            if (!EnableTAA)
            {
                value60 = sum126;
            }
            else
            {
                value60 = sum145;
            }

            float product77 = (product21 - lowPrecisionDepthTextureX27 * g_farPlane.x) * rsqrt(dot(sum141, sum141));

            ratio48 = product77 / sqrt(product77 * product77 + 1.0);
            condition16 = dotProduct9 < product8;

            float product79 = (product21 - lowPrecisionDepthTextureX6 * g_farPlane.x) * rsqrt(dot(sum143, sum143));

            ratio50 = product79 / sqrt(product79 * product79 + 1.0);

            if (!EnableTAA)
            {
                value61 = ratio28;
            }
            else
            {
                value61 = ratio50;
            }

            condition17 = dotProduct17 < product8;
            sum149 = dotProduct17 * ratio3 + 1.0;

            if (!EnableTAA)
            {
                product38 = (product21 - lowPrecisionDepthTextureX4 * g_farPlane.x) * value27;
                sum56 = blended11 * lowPrecisionDepthTextureX3 - product2;
                dotProduct2 = dot(float3(sum56, sum57), float3(sum56, sum57));

                float lowPrecisionDepthTextureX8;

                if (UseLowPrecisionDepth)
                {
                    lowPrecisionDepthTextureX8 = tex2Dlod(g_LowPrecisionDepthTexturePOINTSampler,
                        float4(float2(sum46, sum74), 0.0, 0.0)).x;
                }
                else
                {
                    lowPrecisionDepthTextureX8 = abs(tex2Dlod(g_hierarchicalZMapSampler,
                        float4(float2(sum46, sum74), 0.0, value)).x);
                }

                float sum77 = g_farPlane.x * lowPrecisionDepthTextureX8 - product3;
                float2 sum94 = blended23 * lowPrecisionDepthTextureX8 - product2;
                float dotProduct5 = dot(float3(sum94, sum77), float3(sum94, sum77));

                product60 = (product21 - lowPrecisionDepthTextureX8 * g_farPlane.x) * rsqrt(dot(sum94, sum94));
                condition6 = dotProduct5 < product8;
                sum95 = dotProduct5 * ratio3 + 1.0;
                condition18 = dotProduct2 < product8;
                value131 = condition11 ? max(ratio36, value130) : value130;
            }
        }

        bool condition30;
        float value23, sum72, dotProduct8, product61, ratio51, dotProduct29, value111, value115, value140;
        float4 hierarchicalZMapSample5;

        if (!EnableTAA)
        {
            value23 = condition2 ? max(ratio14, ratio10) : ratio10;

            float2 sum71 = product34 + product50;

            sum72 = 0.05240778 - (product35 + product51) * rsqrt(dot(sum71, sum71));

            float sum73 = round((product52 + sum58.y * g_screen.w) * g_screen.y) * g_screen.w + product1.y;
            float4 blended17 = lerp(g_cameraDirsVS[0], g_cameraDirsVS[1], sum73 / g_DRRParams.y);
            float lowPrecisionDepthTextureX7;

            if (UseLowPrecisionDepth)
            {
                lowPrecisionDepthTextureX7 = tex2Dlod(g_LowPrecisionDepthTexturePOINTSampler,
                    float4(float2(sum37, sum73), 0.0, 0.0)).x;
            }
            else
            {
                lowPrecisionDepthTextureX7 = abs(tex2Dlod(g_hierarchicalZMapSampler,
                    float4(float2(sum37, sum73), 0.0, value)).x);
            }

            float2 sum75 = lerp(blended17.xy, blended17.zw, ratio11) * lowPrecisionDepthTextureX7 - product2;
            float2 sum103 = blended29 * lowPrecisionDepthTextureX15 - product2;

            dotProduct8 = dot(float3(sum103, sum102), float3(sum103, sum102));
            product61 = (product21 - lowPrecisionDepthTextureX15 * g_farPlane.x) * rsqrt(dot(sum103, sum103));

            float product81 = (product21 - lowPrecisionDepthTextureX2 * g_farPlane.x) * value62;

            ratio51 = product81 / sqrt(product81 * product81 + 1.0);

            float value95 = condition2 ? sum44 * max(ratio14 - ratio10, 0.0) : 0.0;
            float sum170 = g_farPlane.x * lowPrecisionDepthTextureX7 - product3;

            dotProduct29 = dot(float3(sum75, sum170), float3(sum75, sum170));
            condition30 = dotProduct29 < product8;
            value111 = condition25 ? sum166 * max(ratio51 - value23, 0.0) + value95 : value95;
            value115 = condition34 ? max(ratio60, ratio24) : ratio24;
            value140 = condition11 ? (dotProduct14 * ratio3 + 1.0) * value136 + value139 : value139;

            if (!UseLowPrecisionDepth)
            {
                hierarchicalZMapSample5 = tex2Dlod(g_hierarchicalZMapSampler, float4(sum119, 0.0, value));
            }

            product39 = lowPrecisionDepthTextureX7 * g_farPlane.x;
            value27 = rsqrt(dot(sum75, sum75));
        }

        bool condition7;
        float value53, value54, ratio22, value63, value82, value116;

        if (!EnableTAA || !LowQuality)
        {
            float product53 = (product21 - product39) * value27;

            ratio22 = product53 / sqrt(product53 * product53 + 1.0);

            if (!EnableTAA)
            {
                condition7 = dotProduct8 < product8;
            }
            else
            {
                condition7 = condition4;
            }

            if (!EnableTAA)
            {
                value53 = dotProduct8 * ratio3 + 1.0;
            }
            else
            {
                value53 = sum89;
            }

            if (!EnableTAA)
            {
                value54 = product61 / sqrt(product61 * product61 + 1.0);
            }
            else
            {
                value54 = ratio26;
                sum158 = sum126;
                condition30 = condition25;
                ratio26 = ratio22;
            }

            if (!LowQuality)
            {
                if (!EnableTAA)
                {
                    value63 = dotProduct2 * ratio3 + 1.0;
                }
                else
                {
                    value63 = sum149;
                }

                if (!EnableTAA)
                {
                    value82 = condition25 ? max(ratio51, value23) : value23;
                    value116 = condition27 ? max(ratio58, value115) : value115;
                    product37 = lowPrecisionDepthTextureX3 * g_farPlane.x;
                }
            }
        }

        float ratio12, ratio20, product80, product103, product104, value141, product105;

        if (EnableTAA || !LowQuality)
        {
            float sum53 = product21 - product37;
            float value104;

            if (EnableTAA)
            {
                sum149 = sum44;
            }
            else
            {
                value104 = dotProduct7 * ratio3 + 1.0;
            }

            float value132, value133;

            if (EnableTAA)
            {
                value104 = sum169;

                float2 sum35 = product34 + product29;
                float sum36 = 0.05240778 - (product35 + product30) * rsqrt(dot(sum35, sum35));

                ratio12 = sum36 / sqrt(sum36 * sum36 + 1.0);
                product80 = sum53 * value62;

                if (!LowQuality)
                {
                    value132 = condition27 ? max(ratio58, value130) : value130;
                }
            }
            else
            {
                value133 = product63 / sqrt(product63 * product63 + 1.0)
                    - (condition5 ? max(ratio29, value131) : value131);
            }

            float value134;

            if (!LowQuality)
            {
                if (EnableTAA)
                {
                    value133 = ratio45 - value132;
                }

                value134 = max(value133, 0.0);

                float value135;

                if (!EnableTAA)
                {
                    value135 = max(ratio45 - value116, 0.0);
                }
                else
                {
                    value135 = value134;
                }

                float value137;

                if (!EnableTAA)
                {
                    value137 = condition13 ? max(ratio45, value116) : value116;
                }
                else
                {
                    value137 = condition13 ? max(ratio45, value132) : value132;
                }

                product104 = (dotProduct16 * ratio3 + 1.0) * value135;
                product105 = (dotProduct9 * ratio3 + 1.0)
                    * max(product72 / sqrt(product72 * product72 + 1.0) - value137, 0.0);

                if (!EnableTAA)
                {
                    float product40 = sum53 * rsqrt(dot(sum56, sum56));

                    ratio20 = product40 / sqrt(product40 * product40 + 1.0);
                }
            }

            if (EnableTAA)
            {
                value134 = value136;
            }

            product103 = value104 * value134;

            if (EnableTAA)
            {
                value141 = condition27 ? product103 + value139 : value139;
            }
        }

        float lowPrecisionDepthTextureX19;
        float4 lowPrecisionDepthTextureSample, lowPrecisionDepthTextureSample1, lowPrecisionDepthTextureSample2;

        if (UseLowPrecisionDepth)
        {
            lowPrecisionDepthTextureSample = tex2Dlod(g_LowPrecisionDepthTexturePOINTSampler,
                float4(float2(sum17, sum60), 0.0, 0.0));
            lowPrecisionDepthTextureSample2 = tex2Dlod(g_LowPrecisionDepthTexturePOINTSampler,
                float4(float2(sum21, value33), 0.0, 0.0));

            if (!EnableTAA)
            {
                lowPrecisionDepthTextureSample1 = tex2Dlod(g_LowPrecisionDepthTexturePOINTSampler,
                    float4(sum119, 0.0, 0.0));
            }
        }
        else if (!EnableTAA)
        {
            lowPrecisionDepthTextureX19 = abs(hierarchicalZMapSample5.x);
        }

        float product88;
        float2 sum167;

        if (!EnableTAA)
        {
            if (UseLowPrecisionDepth)
            {
                lowPrecisionDepthTextureX19 = lowPrecisionDepthTextureSample1.x;
            }

            product88 = lowPrecisionDepthTextureX19 * g_farPlane.x;
            sum167 = lerp(blended33.xy, blended33.zw, ratio40.x) * lowPrecisionDepthTextureX19 - product2;
        }
        else if (UseLowPrecisionDepth)
        {
            lowPrecisionDepthTextureX30 = lowPrecisionDepthTextureSample.x;
        }

        float lowPrecisionDepthTextureX10, sum161, ratio55, value105;

        if (!EnableTAA || UseLowPrecisionDepth)
        {
            sum161 = product21 - lowPrecisionDepthTextureX30 * g_farPlane.x;

            if (!EnableTAA)
            {
                float product87 = rsqrt(dot(sum159, sum159)) * sum161;

                ratio55 = product87 / sqrt(product87 * product87 + 1.0);

                if (!LowQuality)
                {
                    value105 = condition23 ? max(ratio55, value102) : value102;
                }
            }

            if (UseLowPrecisionDepth)
            {
                lowPrecisionDepthTextureX10 = lowPrecisionDepthTextureSample.x;
            }
        }

        if (!UseLowPrecisionDepth)
        {
            lowPrecisionDepthTextureX10 = abs(tex2Dlod(g_hierarchicalZMapSampler,
                float4(float2(sum17, sum60), 0.0, value)).x);
        }

        float2 sum131 = lerp(blended13.xy, blended13.zw, sum17 / g_DRRParams.x) * lowPrecisionDepthTextureX10
            - product2;
        float value58 = rsqrt(dot(sum131, sum131));
        float value64;

        if (EnableTAA)
        {
            ratio22 = product80 / sqrt(product80 * product80 + 1.0);
            value64 = condition2 ? max(ratio14, ratio12) : ratio12;
        }
        else
        {
            value64 = sum72 / sqrt(sum72 * sum72 + 1.0);
        }

        float product82 = lowPrecisionDepthTextureX10 * g_farPlane.x;
        float value67;

        if (!EnableTAA || !UseLowPrecisionDepth)
        {
            value67 = g_farPlane.x * lowPrecisionDepthTextureX10;
        }
        else
        {
            value67 = product82;
        }

        float sum156 = value67 - product3;
        float dotProduct21 = dot(float3(sum131, sum156), float3(sum131, sum156));
        bool condition19 = dotProduct21 < product8;
        bool condition21;

        if (!EnableTAA)
        {
            condition21 = condition20;
        }
        else
        {
            condition21 = condition19;
        }

        bool condition22;

        if (!EnableTAA)
        {
            condition22 = condition19;
        }
        else
        {
            condition22 = condition20;
        }

        if (!EnableTAA)
        {
            sum166 = dotProduct29 * ratio3 + 1.0;
        }

        float product101 = sum166 * max(ratio22 - value64, 0.0);
        float4 hierarchicalZMapSample6;

        if (!UseLowPrecisionDepth)
        {
            hierarchicalZMapSample6 = tex2Dlod(g_hierarchicalZMapSampler, float4(float2(sum21, value32), 0.0, value));
        }

        float ratio53;

        if (!EnableTAA || !UseLowPrecisionDepth)
        {
            float product83 = (product21 - product82) * value58;

            ratio53 = product83 / sqrt(product83 * product83 + 1.0);
        }

        float lowPrecisionDepthTextureX23;

        if (UseLowPrecisionDepth && (!EnableTAA || LowQuality))
        {
            lowPrecisionDepthTextureX23 = lowPrecisionDepthTextureSample2.x;
        }
        else if (!UseLowPrecisionDepth)
        {
            if (LowQuality)
            {
                lowPrecisionDepthTextureX23 = abs(hierarchicalZMapSample6.x);
            }
            else if (!EnableTAA)
            {
                lowPrecisionDepthTextureX23 = abs(hierarchicalZMapSample5.x);
            }
        }

        float sum137;

        if (!EnableTAA || LowQuality)
        {
            sum137 = product21 - lowPrecisionDepthTextureX23 * g_farPlane.x;
        }

        float lowPrecisionDepthTextureX24;

        if (UseLowPrecisionDepth)
        {
            lowPrecisionDepthTextureX24 = lowPrecisionDepthTextureSample2.x;
        }
        else
        {
            lowPrecisionDepthTextureX24 = abs(hierarchicalZMapSample6.x);
        }

        if (EnableTAA || !LowQuality)
        {
            lowPrecisionDepthTextureX19 = lowPrecisionDepthTextureX24;
        }

        float2 sum138 = value59 * lowPrecisionDepthTextureX24 - product2;
        float value68;

        if (!EnableTAA)
        {
            value68 = ratio53;
        }
        else
        {
            value68 = ratio46;
        }

        float value73 = max(value68 - ratio9, 0.0);
        float value74 = condition22 ? max(value68, ratio9) : ratio9;
        float sum164 = g_farPlane.x * lowPrecisionDepthTextureX19 - product3;
        float value106;

        if (EnableTAA)
        {
            value106 = value73;
        }
        else
        {
            value106 = max(ratio55 - value102, 0.0);
        }

        float product98 = value96 * value106;

        if (!EnableTAA && !LowQuality && UseLowPrecisionDepth)
        {
            lowPrecisionDepthTextureX24 = lowPrecisionDepthTextureSample1.x;
        }

        float sum162, sum163, value84, value89, value97, value99, value101, value107, product96;

        if (!EnableTAA || !LowQuality)
        {
            float product75 = lowPrecisionDepthTextureX24 * g_farPlane.x;
            float value75;

            if (EnableTAA || !LowQuality && !UseLowPrecisionDepth)
            {
                value75 = product75;
            }
            else
            {
                value75 = product88;
            }

            sum163 = product21 - value75;
            value97 = condition30 ? max(ratio22, value64) : value64;

            if (!EnableTAA)
            {
                if (!LowQuality && !UseLowPrecisionDepth)
                {
                    product75 = product88;
                }

                sum162 = product75 - product3;

                float value76;

                if (LowQuality || UseLowPrecisionDepth)
                {
                    value76 = sum163;
                }
                else
                {
                    value76 = sum137;
                }

                float value81;

                if (!LowQuality)
                {
                    value81 = sum162;
                }
                else
                {
                    value81 = sum164;
                }

                float dotProduct25 = dot(float3(sum167, value81), float3(sum167, value81));
                bool condition26 = dotProduct25 < product8;
                float product93 = value76 * rsqrt(dot(sum167, sum167));
                float ratio59 = product93 / sqrt(product93 * product93 + 1.0);

                value89 = condition26 ? (dotProduct25 * ratio3 + 1.0) * max(ratio59 - value65, 0.0) + value66 : value66;
                value107 = condition23 ? product98 + value103 : value103;

                if (!LowQuality)
                {
                    value84 = condition26 ? max(ratio59, value65) : value65;
                }
            }

            if (!LowQuality)
            {
                float value98 = condition7 ? max(value54, value97) : value97;

                value99 = max(ratio26 - value98, 0.0);

                float value100;

                if (!EnableTAA)
                {
                    value100 = max(product38 / sqrt(product38 * product38 + 1.0)
                        - (condition18 ? max(ratio20, value82) : value82), 0.0);
                }
                else
                {
                    value100 = value99;
                }

                product96 = (dotProduct1 * ratio3 + 1.0) * value100;

                if (!EnableTAA)
                {
                    value101 = max(product60 / sqrt(product60 * product60 + 1.0)
                        - (condition4 ? max(ratio26, value98) : value98), 0.0);
                }
            }
        }

        if (EnableTAA)
        {
            if (UseLowPrecisionDepth)
            {
                float product84 = sum161 * value58;

                ratio46 = product84 / sqrt(product84 * product84 + 1.0);
            }
            else
            {
                ratio46 = ratio53;
            }
        }

        float value69 = condition21 ? max(ratio46, ratio21) : ratio21;

        if (!LowQuality && (EnableTAA || !UseLowPrecisionDepth))
        {
            sum137 = sum163;
        }

        float product89 = sum137 * rsqrt(dot(sum138, sum138));
        float ratio56 = product89 / sqrt(product89 * product89 + 1.0);
        float value77;

        if (!EnableTAA)
        {
            value77 = ratio47;
        }
        else
        {
            value77 = ratio56;
        }

        float value78;

        if (!EnableTAA)
        {
            value78 = ratio56;
        }
        else
        {
            value78 = ratio47;
        }

        float value79 = max(value77 - value69, 0.0);

        if (!EnableTAA && LowQuality)
        {
            sum164 = sum162;
        }

        float dotProduct27 = dot(float3(sum138, sum164), float3(sum138, sum164));
        bool condition28 = dotProduct27 < product8;
        float value87 = max(value78 - value74, 0.0);
        float value88;

        if (!EnableTAA)
        {
            value88 = value79;
        }
        else
        {
            value88 = value87;
        }

        if (!EnableTAA)
        {
            value79 = value87;
        }

        float value91 = max(ratio46 - ratio21, 0.0);

        if (EnableTAA)
        {
            value73 = value91;
        }

        float value92 = condition19 ? (dotProduct21 * ratio3 + 1.0) * value73 : 0.0;
        float value93 = condition28 ? (dotProduct27 * ratio3 + 1.0) * value79 + value92 : value92;
        float value70, value71;

        if (!EnableTAA && !LowQuality)
        {
            value70 = condition15 ? max(ratio47, value69) : value69;
        }
        else if (EnableTAA)
        {
            value71 = ratio14 - ratio12;
        }

        if (!EnableTAA && !LowQuality)
        {
            value71 = ratio48 - (condition14 ? max(ratio50, value70) : value70);
        }

        float product85, value72, value83, value90, product91, product94;

        if (EnableTAA || !LowQuality)
        {
            product85 = sum149 * max(value71, 0.0);

            float value85;

            if (EnableTAA)
            {
                value72 = condition2 ? product85 : 0.0;

                if (!LowQuality)
                {
                    value85 = condition28 ? max(ratio56, value69) : value69;
                }
            }

            if (!LowQuality)
            {
                float value80;

                if (!EnableTAA || UseLowPrecisionDepth)
                {
                    value80 = max(value78, value74);
                }
                else
                {
                    value80 = max(value74, ratio47);
                }

                if (EnableTAA)
                {
                    condition28 = condition15;
                }

                value83 = condition28 ? value80 : value74;
                product91 = value60 * max(value61 - value83, 0.0);

                float value86;

                if (EnableTAA)
                {
                    value86 = ratio48 - (condition9 ? max(ratio28, value85) : value85);
                }
                else
                {
                    value86 = ratio20 - value82;
                }

                product94 = value63 * max(value86, 0.0);

                if (EnableTAA)
                {
                    if (UseLowPrecisionDepth)
                    {
                        value90 = max(ratio50, value83);
                    }
                    else
                    {
                        value90 = max(value83, ratio50);
                    }

                    value91 = max(ratio28 - value85, 0.0);
                }
            }
        }

        float value108, value113, product99, value117, value94;

        if (!EnableTAA || !LowQuality)
        {
            float product95 = sum158 * value91;
            float value112;

            if (!EnableTAA)
            {
                value112 = ratio60 - ratio24;
            }
            else
            {
                value112 = ratio39 - (condition14 ? value90 : value83);
            }

            value113 = max(value112, 0.0);

            if (!LowQuality)
            {
                float value114;

                if (!EnableTAA)
                {
                    value94 = condition9 ? product91 + value93 : value93;
                    value114 = max(ratio39 - (condition9 ? max(ratio28, value83) : value83), 0.0);
                }
                else
                {
                    value114 = value113;
                }

                product99 = (dotProduct6 * ratio3 + 1.0) * value114;

                if (EnableTAA)
                {
                    value117 = condition9 ? product95 + value93 : value93;
                }
            }

            if (!EnableTAA)
            {
                value108 = condition20 ? product95 : 0.0;
            }
        }

        if (EnableTAA)
        {
            value108 = condition20 ? product98 : 0.0;
        }

        float value109 = condition15 ? (dotProduct19 * ratio3 + 1.0) * value88 + value108 : value108;
        float value127, sum182;

        if (EnableTAA)
        {
            value127 = condition25 ? product101 + value72 : value72;
        }
        else
        {
            value127 = condition30 ? product101 : 0.0;

            float value110;

            if (!LowQuality)
            {
                value110 = condition14 ? sum145 * max(ratio50 - value70, 0.0) + value109 : value109;
            }

            float value118 = condition34 ? (dotProduct28 * ratio3 + 1.0) * value113 : 0.0;
            float value119 = condition27 ? sum169 * max(ratio58 - value115, 0.0) + value118 : value118;
            float value120;

            if (!LowQuality)
            {
                value120 = (dotProduct11 * ratio3 + 1.0) * max(ratio49 - value84, 0.0);
            }
            else
            {
                value120 = value119 + value93;
            }

            product91 = value120 + value89;

            if (!LowQuality)
            {
                float value121 = condition10 ? product91 : value89;
                float value125 = condition29 ? (dotProduct13 * ratio3 + 1.0)
                    * max(ratio57 - (condition10 ? max(ratio49, value84) : value84), 0.0) + value121 : value121;
                float value138 = condition13 ? product104 + value119 : value119;
                float value146 = condition16 ? product105 + value138 : value138;

                sum182 = value146 + (condition8 ? product99 + value94 : value94) + value125
                    + (condition17 ? product85 + value110 : value110);
            }
        }

        if (EnableTAA && LowQuality)
        {
            product91 = value93;
        }

        float sum173, value124;

        if (EnableTAA || LowQuality)
        {
            sum173 = product91 + value109;

            if (!LowQuality)
            {
                value124 = condition14 ? sum173 : value109;
            }
            else if (!EnableTAA)
            {
                product94 = sum173;
            }
        }

        float sum174, value123;

        if (!EnableTAA)
        {
            sum174 = product94 + value111;

            if (!LowQuality)
            {
                float value122 = condition18 ? sum174 : value111;

                value123 = condition3 ? product96 + value122 : value122;
            }
        }

        if (!EnableTAA || !LowQuality)
        {
            sum173 = value53 * max(value54 - value97, 0.0);
        }

        float sum175 = sum173 + value127;

        if (!EnableTAA && LowQuality)
        {
            product96 = sum174;
        }

        float value147, sum181, value144;

        if (!EnableTAA || !LowQuality)
        {
            float value128 = condition7 ? sum175 : value127;
            float sum176, value129;

            if (!EnableTAA && !LowQuality)
            {
                value129 = condition4 ? sum89 * value99 + value128 : value128;
            }
            else
            {
                sum176 = product96 + value128;
            }

            float value143;

            if (!EnableTAA)
            {
                if (!LowQuality)
                {
                    sum176 = (dotProduct4 * ratio3 + 1.0) * max(ratio29 - value131, 0.0);
                }

                float sum180 = sum176 + value140;
                float value142;

                if (!LowQuality)
                {
                    value142 = (dotProduct10 * ratio3 + 1.0) * max(ratio54 - value105, 0.0);
                }
                else
                {
                    value142 = sum180;
                }

                sum181 = value142 + value107;

                if (!LowQuality)
                {
                    value143 = condition5 ? sum180 : value140;
                    value144 = condition24 ? sum181 : value107;
                }
            }
            else
            {
                value147 = (condition8 ? product99 + value124 : value124)
                    + (condition17 ? product94 + value117 : value117) + (condition3 ? sum176 : value128);
            }

            if (!EnableTAA && !LowQuality)
            {
                value147 = sum182 + value123 + (condition6 ? sum95 * value101 + value129 : value129)
                    + (condition33 ? product103 + value143 : value143);
            }
        }
        else
        {
            product104 = sum175;
        }

        float value148;

        if (EnableTAA)
        {
            sum181 = product104 + value141;

            if (!LowQuality)
            {
                float value145 = condition13 ? sum181 : value141;

                value148 = condition16 ? product105 + value145 : value145;
            }
        }
        else if (!LowQuality)
        {
            value148 = condition31 ? sum171
                * max(product100 / value126 - (condition24 ? max(ratio54, value105) : value105), 0.0) + value144
                : value144;
        }

        if (!LowQuality)
        {
            sum181 = value148 + value147;
        }

        value149 = 1.0 - sum181 * (EnableTAA ? 0.25 : 0.125) / (g_packedParams1.x * 1.8);
    }
    else
    {
        value149 = 1.0;
    }

    output.sv_target0 = float4(value149, 1.0, 0.0, 0.0);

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
        lowPrecisionDepthTextureX = abs(g_hierarchicalZMap.SampleLevel(SS_FILTER_POINT_ADDRESS_CLAMP_shared,
            float2(sum2, sum3), value).x);
    }
    else
    {
        lowPrecisionDepthTextureX1 = tex2Dlod(g_LowPrecisionDepthTexturePOINTSampler,
            float4(float2(sum4, sum5), 0.0, 0.0)).x;
    }

    float lowPrecisionDepthTextureX2;

    if (!UseLowPrecisionDepth)
    {
        lowPrecisionDepthTextureX1 = abs(g_hierarchicalZMap.SampleLevel(SS_FILTER_POINT_ADDRESS_CLAMP_shared,
            float2(sum4, sum5), value).x);
    }
    else
    {
        lowPrecisionDepthTextureX2 = tex2Dlod(g_LowPrecisionDepthTexturePOINTSampler,
            float4(float2(sum6, sum7), 0.0, 0.0)).x;
    }

    float lowPrecisionDepthTextureX3;

    if (!UseLowPrecisionDepth)
    {
        lowPrecisionDepthTextureX2 = abs(g_hierarchicalZMap.SampleLevel(SS_FILTER_POINT_ADDRESS_CLAMP_shared,
            float2(sum6, sum7), value).x);
    }
    else
    {
        lowPrecisionDepthTextureX3 = tex2Dlod(g_LowPrecisionDepthTexturePOINTSampler, float4(product, 0.0, 0.0)).x;
    }

    if (!UseLowPrecisionDepth)
    {
        lowPrecisionDepthTextureX3 = abs(g_hierarchicalZMap.SampleLevel(SS_FILTER_POINT_ADDRESS_CLAMP_shared, product,
            value).x);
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
        lowPrecisionDepthTextureX4 = abs(g_hierarchicalZMap.SampleLevel(SS_FILTER_POINT_ADDRESS_CLAMP_shared,
            float2(sum8, sum9), value).x);
    }

    float lowPrecisionDepthTextureX5;

    if (UseLowPrecisionDepth)
    {
        lowPrecisionDepthTextureX5 = tex2Dlod(g_LowPrecisionDepthTexturePOINTSampler,
            float4(float2(sum10, sum11), 0.0, 0.0)).x;
    }
    else
    {
        lowPrecisionDepthTextureX5 = abs(g_hierarchicalZMap.SampleLevel(SS_FILTER_POINT_ADDRESS_CLAMP_shared,
            float2(sum10, sum11), value).x);
    }

    float lowPrecisionDepthTextureX6;

    if (UseLowPrecisionDepth)
    {
        lowPrecisionDepthTextureX6 = tex2Dlod(g_LowPrecisionDepthTexturePOINTSampler,
            float4(float2(sum12, sum13), 0.0, 0.0)).x;
    }
    else
    {
        lowPrecisionDepthTextureX6 = abs(g_hierarchicalZMap.SampleLevel(SS_FILTER_POINT_ADDRESS_CLAMP_shared,
            float2(sum12, sum13), value).x);
    }

    float lowPrecisionDepthTextureX7;

    if (UseLowPrecisionDepth)
    {
        lowPrecisionDepthTextureX7 = tex2Dlod(g_LowPrecisionDepthTexturePOINTSampler,
            float4(float2(sum14, sum15), 0.0, 0.0)).x;
    }
    else
    {
        lowPrecisionDepthTextureX7 = abs(g_hierarchicalZMap.SampleLevel(SS_FILTER_POINT_ADDRESS_CLAMP_shared,
            float2(sum14, sum15), value).x);
    }

    float lowPrecisionDepthTextureX8;

    if (UseLowPrecisionDepth)
    {
        lowPrecisionDepthTextureX8 = tex2Dlod(g_LowPrecisionDepthTexturePOINTSampler,
            float4(float2(sum16, sum17), 0.0, 0.0)).x;
    }
    else
    {
        lowPrecisionDepthTextureX8 = abs(g_hierarchicalZMap.SampleLevel(SS_FILTER_POINT_ADDRESS_CLAMP_shared,
            float2(sum16, sum17), value).x);
    }

    float lowPrecisionDepthTextureX9;

    if (UseLowPrecisionDepth)
    {
        lowPrecisionDepthTextureX9 = tex2Dlod(g_LowPrecisionDepthTexturePOINTSampler,
            float4(float2(sum18, sum19), 0.0, 0.0)).x;
    }
    else
    {
        lowPrecisionDepthTextureX9 = abs(g_hierarchicalZMap.SampleLevel(SS_FILTER_POINT_ADDRESS_CLAMP_shared,
            float2(sum18, sum19), value).x);
    }

    float lowPrecisionDepthTextureX10;

    if (UseLowPrecisionDepth)
    {
        lowPrecisionDepthTextureX10 = tex2Dlod(g_LowPrecisionDepthTexturePOINTSampler,
            float4(float2(sum20, sum21), 0.0, 0.0)).x;
    }
    else
    {
        lowPrecisionDepthTextureX10 = abs(g_hierarchicalZMap.SampleLevel(SS_FILTER_POINT_ADDRESS_CLAMP_shared,
            float2(sum20, sum21), value).x);
    }

    float lowPrecisionDepthTextureX11;

    if (UseLowPrecisionDepth)
    {
        lowPrecisionDepthTextureX11 = tex2Dlod(g_LowPrecisionDepthTexturePOINTSampler,
            float4(float2(sum22, sum23), 0.0, 0.0)).x;
    }
    else
    {
        lowPrecisionDepthTextureX11 = abs(g_hierarchicalZMap.SampleLevel(SS_FILTER_POINT_ADDRESS_CLAMP_shared,
            float2(sum22, sum23), value).x);
    }

    float lowPrecisionDepthTextureX12;

    if (UseLowPrecisionDepth)
    {
        lowPrecisionDepthTextureX12 = tex2Dlod(g_LowPrecisionDepthTexturePOINTSampler,
            float4(float2(sum24, sum25), 0.0, 0.0)).x;
    }
    else
    {
        lowPrecisionDepthTextureX12 = abs(g_hierarchicalZMap.SampleLevel(SS_FILTER_POINT_ADDRESS_CLAMP_shared,
            float2(sum24, sum25), value).x);
    }

    float lowPrecisionDepthTextureX13;

    if (UseLowPrecisionDepth)
    {
        lowPrecisionDepthTextureX13 = tex2Dlod(g_LowPrecisionDepthTexturePOINTSampler,
            float4(float2(sum26, sum27), 0.0, 0.0)).x;
    }
    else
    {
        lowPrecisionDepthTextureX13 = abs(g_hierarchicalZMap.SampleLevel(SS_FILTER_POINT_ADDRESS_CLAMP_shared,
            float2(sum26, sum27), value).x);
    }

    float lowPrecisionDepthTextureX14;

    if (UseLowPrecisionDepth)
    {
        lowPrecisionDepthTextureX14 = tex2Dlod(g_LowPrecisionDepthTexturePOINTSampler,
            float4(float2(sum28, sum29), 0.0, 0.0)).x;
    }
    else
    {
        lowPrecisionDepthTextureX14 = abs(g_hierarchicalZMap.SampleLevel(SS_FILTER_POINT_ADDRESS_CLAMP_shared,
            float2(sum28, sum29), value).x);
    }

    float lowPrecisionDepthTextureX15;

    if (UseLowPrecisionDepth)
    {
        lowPrecisionDepthTextureX15 = tex2Dlod(g_LowPrecisionDepthTexturePOINTSampler,
            float4(float2(sum32, sum33), 0.0, 0.0)).x;
    }
    else
    {
        lowPrecisionDepthTextureX15 = abs(g_hierarchicalZMap.SampleLevel(SS_FILTER_POINT_ADDRESS_CLAMP_shared,
            float2(sum32, sum33), value).x);
    }

    float lowPrecisionDepthTextureX16;

    if (UseLowPrecisionDepth)
    {
        lowPrecisionDepthTextureX16 = tex2Dlod(g_LowPrecisionDepthTexturePOINTSampler,
            float4(float2(sum30, sum31), 0.0, 0.0)).x;
    }
    else
    {
        lowPrecisionDepthTextureX16 = abs(g_hierarchicalZMap.SampleLevel(SS_FILTER_POINT_ADDRESS_CLAMP_shared,
            float2(sum30, sum31), value).x);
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

