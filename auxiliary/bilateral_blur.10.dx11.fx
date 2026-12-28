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
int g_depthMip;
float g_sharpness;
float g_blurMip;
float4 g_blurScreen;
float g_alpha = 1.0;
float g_maskAspectRatio = 1.0;
float4 g_maskTextureDRRParams;
float4 g_srcMapDRRParams;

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
selection int g_depthMode = 1 : [0, 1, 2, 3, 4];
selection bool g_useMaskRT = false : [true, false];
selection bool g_useBilateralFilter = false : [true, false];
selection bool g_bilateralFilterLowQuality = false : [true, false];
selection bool g_bilateralFilterConsiderSurfacePlane = false : [true, false];
selection bool g_processOnlyOpaque = false : [true, false];
selection bool g_maskEnabled = false : [true, false];
selection bool g_alphaBlendingEnabled = true : [true, false];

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
Texture2D g_maskTexture;
Texture2D g_srcMap;
Texture2D g_blendMask;

sampler g_blendMaskSmlSampler = sampler_state
{
    Texture = g_blendMask;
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

sampler g_HZBSmlSampler = sampler_state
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

sampler g_maskTextureLINEARSampler = sampler_state
{
    Texture = g_maskTexture;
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

sampler g_srcMapLINEARSampler = sampler_state
{
    Texture = g_srcMap;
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

PS_OUTPUT fxo_entry1(VS_OUTPUT input, uniform bool AlphaBlendingEnabled,
    uniform bool BilateralFilterConsiderSurfacePlane, uniform int DepthMode, uniform bool MaskEnabled,
    uniform bool UseBilateralFilter, uniform bool UseMaskRT)
{
    PS_OUTPUT output;
    float2 sum = 1.0 - g_srcMapDRRParams.zw;
    float4 srcMapSample = tex2Dlod(g_srcMapLINEARSampler,
        float4(min(sum, input.texcoord1) * g_srcMapDRRParams.xy, 0.0, g_blurMip));
    float2 sum1 = g_blurScreen.z * float2(1.3846154, 3.2307692) + input.texcoord1.x;
    float2 sum2 = float2(1.3846154, 3.2307692) * 0.0 + input.texcoord1.y;
    float2 sum3 = input.texcoord1.x - g_blurScreen.z * float2(1.3846154, 3.2307692);
    float2 sum4 = float2(-1.3846154, -3.2307692) * 0.0 + input.texcoord1.y;

    if (UseMaskRT)
    {
        if (tex2Dlod(g_maskTextureLINEARSampler,
            float4(min(1.0 - g_maskTextureDRRParams.zw, input.texcoord1) * g_maskTextureDRRParams.xy, 0.0, 0.0)).w
            - 0.01 < 0.0)
        {
            discard;
        }
    }

    float ratio, ratio1, product1, ratio2, ratio3, ratio4, product10, product11, product16, product19, product20,
        product23, product24, value11, factor, factor2, factor1;
    float2 value2, value10, value1, value9;
    float4 hierarchicalZMapSample1, hierarchicalZMapSample2, hierarchicalZMapSample3, hierarchicalZMapSample4;

    if (UseBilateralFilter)
    {
        if (DepthMode == 4)
        {
            float value = float(g_depthMip);
            float4 hierarchicalZMapSample = tex2Dlod(g_HZBSmlSampler,
                float4(saturate(input.texcoord1) * g_DRRParams.xy, 0.0, value));

            ratio = 1.0 / hierarchicalZMapSample.x;

            float2 product4 = saturate(sum1) * g_DRRParams.x;
            float2 product5 = saturate(sum2) * g_DRRParams.y;

            hierarchicalZMapSample1 = tex2Dlod(g_HZBSmlSampler, float4(float2(product4.x, product5.x), 0.0, value));

            float2 product6 = saturate(sum3) * g_DRRParams.x;
            float2 product7 = saturate(sum4) * g_DRRParams.y;

            hierarchicalZMapSample2 = tex2Dlod(g_HZBSmlSampler, float4(float2(product6.x, product7.x), 0.0, value));
            hierarchicalZMapSample3 = tex2Dlod(g_HZBSmlSampler, float4(float2(product4.y, product5.y), 0.0, value));
            hierarchicalZMapSample4 = tex2Dlod(g_HZBSmlSampler, float4(float2(product6.y, product7.y), 0.0, value));

            if (BilateralFilterConsiderSurfacePlane)
            {
                float product8 = hierarchicalZMapSample.x * 0.026;
                float product9 = hierarchicalZMapSample.x * 2.0;

                if (abs(product9 - (hierarchicalZMapSample1.x + hierarchicalZMapSample2.x)) < product8)
                {
                    factor = 1.0;
                    value11 = 1.0;
                }
                else
                {
                    factor = saturate(1.0 - abs(hierarchicalZMapSample2.x * ratio - 1.0) * g_sharpness);
                    value11 = saturate(1.0 - abs(hierarchicalZMapSample1.x * ratio - 1.0) * g_sharpness);
                }

                if (abs(product9 - (hierarchicalZMapSample4.x + hierarchicalZMapSample3.x)) < product8)
                {
                    factor1 = 1.0;
                    factor2 = 1.0;
                }
                else
                {
                    factor1 = saturate(1.0 - abs(hierarchicalZMapSample3.x * ratio - 1.0) * g_sharpness);
                    factor2 = saturate(1.0 - abs(hierarchicalZMapSample4.x * ratio - 1.0) * g_sharpness);
                }
            }
        }

        if (BilateralFilterConsiderSurfacePlane || AlphaBlendingEnabled && DepthMode == 2)
        {
            value1 = min(sum.x, sum1);
            value2 = min(sum.y, sum2);
            value9 = min(sum.x, sum3);
            value10 = min(sum.y, sum4);
        }

        if (DepthMode == 3)
        {
            float dotProduct = dot(srcMapSample.zw, float2(0.99609375, 0.0038909912));

            ratio1 = 1.0 / dotProduct;

            if (BilateralFilterConsiderSurfacePlane)
            {
                product10 = dotProduct * 0.026;
                product11 = dotProduct * 2.0;
            }
        }
        else if (DepthMode == 2)
        {
            float product = srcMapSample.w * srcMapSample.w;

            ratio2 = 1.0 / (product * 0.25);

            if (BilateralFilterConsiderSurfacePlane)
            {
                product1 = product * 0.0065;
                product16 = product * 0.5;
            }
        }
        else if (DepthMode == 1)
        {
            float product2 = srcMapSample.z * srcMapSample.z;

            ratio3 = 1.0 / product2;

            if (BilateralFilterConsiderSurfacePlane)
            {
                product19 = product2 * 0.026;
                product20 = product2 * 2.0;
            }
        }
        else if (DepthMode == 0)
        {
            float product3 = srcMapSample.y * srcMapSample.y;

            ratio4 = 1.0 / product3;

            if (BilateralFilterConsiderSurfacePlane)
            {
                product23 = product3 * 0.026;
                product24 = product3 * 2.0;
            }
        }
    }

    float value4;
    float2 value5, value14, value3, value12;

    if (!BilateralFilterConsiderSurfacePlane && (!AlphaBlendingEnabled || DepthMode != 2) || !UseBilateralFilter)
    {
        value3 = min(sum1, sum.x);
        value5 = min(sum2, sum.y);
        value12 = min(sum3, sum.x);
        value14 = min(sum4, sum.y);
        value4 = value3.x;
    }
    else
    {
        value4 = value1.y;
    }

    float value6, value7;

    if (!BilateralFilterConsiderSurfacePlane && (!AlphaBlendingEnabled || DepthMode != 2) || !UseBilateralFilter)
    {
        value6 = value5.x;
    }
    else
    {
        value6 = value2.y;
        value7 = value1.x;
    }

    float value8;

    if (!BilateralFilterConsiderSurfacePlane && (!AlphaBlendingEnabled || DepthMode != 2) || !UseBilateralFilter)
    {
        value7 = value3.y;
    }
    else
    {
        value8 = value2.x;
    }

    if (!BilateralFilterConsiderSurfacePlane && (!AlphaBlendingEnabled || DepthMode != 2) || !UseBilateralFilter)
    {
        value8 = value5.y;
    }

    float4 srcMapSample1 = tex2Dlod(g_srcMapLINEARSampler,
        float4(float2(value7 * g_srcMapDRRParams.x, value8 * g_srcMapDRRParams.y), 0.0, g_blurMip));
    float value13;

    if (!BilateralFilterConsiderSurfacePlane && (!AlphaBlendingEnabled || DepthMode != 2) || !UseBilateralFilter)
    {
        value13 = value12.x;
    }
    else
    {
        value13 = value9.x;
    }

    float value15;

    if (!BilateralFilterConsiderSurfacePlane && (!AlphaBlendingEnabled || DepthMode != 2) || !UseBilateralFilter)
    {
        value15 = value14.x;
    }
    else
    {
        value15 = value10.x;
    }

    float4 srcMapSample2 = tex2Dlod(g_srcMapLINEARSampler,
        float4(float2(value13 * g_srcMapDRRParams.x, value15 * g_srcMapDRRParams.y), 0.0, g_blurMip));
    float value16;

    if (UseBilateralFilter && (BilateralFilterConsiderSurfacePlane || AlphaBlendingEnabled && DepthMode == 2))
    {
        value16 = value9.y;
    }
    else
    {
        value16 = value12.y;
    }

    float value17;

    if (UseBilateralFilter && (BilateralFilterConsiderSurfacePlane || AlphaBlendingEnabled && DepthMode == 2))
    {
        value17 = value10.y;
    }
    else
    {
        value17 = value14.y;
    }

    float4 srcMapSample3 = tex2Dlod(g_srcMapLINEARSampler,
        float4(float2(value4 * g_srcMapDRRParams.x, value6 * g_srcMapDRRParams.y), 0.0, g_blurMip));
    float srcMapX;

    if (UseBilateralFilter)
    {
        if (BilateralFilterConsiderSurfacePlane && (MaskEnabled || !UseMaskRT) || AlphaBlendingEnabled
            && DepthMode == 2 && (MaskEnabled || !UseMaskRT))
        {
            srcMapX = srcMapSample1.x;
        }
        else if (MaskEnabled && DepthMode == 3 || !MaskEnabled && UseMaskRT)
        {
            srcMapX = srcMapSample2.x;
        }
    }

    if (!BilateralFilterConsiderSurfacePlane
        && (MaskEnabled && DepthMode != 3 && (!AlphaBlendingEnabled || DepthMode != 2) || !MaskEnabled && !UseMaskRT
        && (!AlphaBlendingEnabled || DepthMode != 2)) || !UseBilateralFilter)
    {
        srcMapX = srcMapSample3.x;
    }

    float srcMapX1;

    if (MaskEnabled && (BilateralFilterConsiderSurfacePlane || DepthMode != 3) || !MaskEnabled && !UseMaskRT
        || !UseBilateralFilter)
    {
        srcMapX1 = srcMapSample2.x;
    }
    else if (!BilateralFilterConsiderSurfacePlane && (!AlphaBlendingEnabled || DepthMode != 2))
    {
        srcMapX1 = srcMapSample3.x;
    }
    else
    {
        srcMapX1 = srcMapSample1.x;
    }

    float4 srcMapSample4 = tex2Dlod(g_srcMapLINEARSampler,
        float4(float2(value16 * g_srcMapDRRParams.x, value17 * g_srcMapDRRParams.y), 0.0, g_blurMip));
    float dotProduct1, dotProduct2, srcMapY, dotProduct3, dotProduct4;

    if (UseBilateralFilter)
    {
        if (DepthMode == 3)
        {
            dotProduct1 = dot(srcMapSample1.zw, float2(0.99609375, 0.0038909912));
            dotProduct2 = dot(srcMapSample2.zw, float2(0.99609375, 0.0038909912));
            dotProduct3 = dot(srcMapSample3.zw, float2(0.99609375, 0.0038909912));
            dotProduct4 = dot(srcMapSample4.zw, float2(0.99609375, 0.0038909912));

            if (BilateralFilterConsiderSurfacePlane)
            {
                if (abs(product11 - (dotProduct2 + dotProduct1)) < product10)
                {
                    factor = 1.0;
                    value11 = 1.0;
                }
                else
                {
                    factor = saturate(1.0 - abs(dotProduct2 * ratio1 - 1.0) * g_sharpness);
                    value11 = saturate(1.0 - abs(dotProduct1 * ratio1 - 1.0) * g_sharpness);
                }

                if (abs(product11 - (dotProduct4 + dotProduct3)) < product10)
                {
                    factor1 = 1.0;
                    factor2 = 1.0;
                }
                else
                {
                    factor1 = saturate(1.0 - abs(dotProduct3 * ratio1 - 1.0) * g_sharpness);
                    factor2 = saturate(1.0 - abs(dotProduct4 * ratio1 - 1.0) * g_sharpness);
                }
            }
        }

        if (BilateralFilterConsiderSurfacePlane && DepthMode != 0 && (MaskEnabled || !UseMaskRT)
            || AlphaBlendingEnabled && DepthMode == 2 && (MaskEnabled || !UseMaskRT))
        {
            srcMapY = srcMapSample1.y;
        }
        else if (MaskEnabled && DepthMode == 3 || !MaskEnabled && DepthMode != 0 && UseMaskRT)
        {
            srcMapY = srcMapSample2.y;
        }
    }

    if (!BilateralFilterConsiderSurfacePlane && DepthMode != 0
        && (MaskEnabled && DepthMode != 3 && (!AlphaBlendingEnabled || DepthMode != 2) || !MaskEnabled && !UseMaskRT
        && (!AlphaBlendingEnabled || DepthMode != 2)) || !UseBilateralFilter)
    {
        srcMapY = srcMapSample3.y;
    }

    float srcMapY1;

    if (UseBilateralFilter)
    {
        if (DepthMode != 0 && (MaskEnabled && (BilateralFilterConsiderSurfacePlane || DepthMode != 3) || !MaskEnabled
            && !UseMaskRT))
        {
            srcMapY1 = srcMapSample2.y;
        }
        else if (DepthMode != 0 && (BilateralFilterConsiderSurfacePlane || DepthMode == 2 && AlphaBlendingEnabled
            || MaskEnabled))
        {
            srcMapY1 = srcMapSample3.y;
        }
    }

    if (!BilateralFilterConsiderSurfacePlane && DepthMode != 0 && !MaskEnabled && UseMaskRT
        && (!AlphaBlendingEnabled || DepthMode != 2) || !UseBilateralFilter)
    {
        srcMapY1 = srcMapSample1.y;
    }

    float product12, product13, product17, product21, srcMapY2, srcMapZ, product25, product27, product29, product31,
        product18, product22, product30, product32;

    if (UseBilateralFilter)
    {
        if (DepthMode == 2)
        {
            product12 = srcMapSample1.w * srcMapSample1.w;
            product13 = srcMapSample2.w * srcMapSample2.w;
            product25 = srcMapSample3.w * srcMapSample3.w;
            product27 = srcMapSample4.w * srcMapSample4.w;

            if (BilateralFilterConsiderSurfacePlane)
            {
                float product14 = product12 * 0.25;
                float product15 = product13 * 0.25;

                if (abs(product16 - (product12 * 0.25 + product15)) < product1)
                {
                    value11 = 1.0;
                    factor = 1.0;
                }
                else
                {
                    value11 = saturate(1.0 - abs(product14 * ratio2 - 1.0) * g_sharpness);
                    factor = saturate(1.0 - abs(product15 * ratio2 - 1.0) * g_sharpness);
                }

                float product26 = product25 * 0.25;
                float product28 = product27 * 0.25;

                if (abs(product16 - (product25 * 0.25 + product28)) < product1)
                {
                    factor1 = 1.0;
                    factor2 = 1.0;
                }
                else
                {
                    factor1 = saturate(1.0 - abs(product26 * ratio2 - 1.0) * g_sharpness);
                    factor2 = saturate(1.0 - abs(product28 * ratio2 - 1.0) * g_sharpness);
                }
            }
        }

        if (DepthMode != 0 && (BilateralFilterConsiderSurfacePlane && (MaskEnabled || !UseMaskRT)
            || !BilateralFilterConsiderSurfacePlane
            && (AlphaBlendingEnabled
            && (DepthMode == 2 && (MaskEnabled || !UseMaskRT) || DepthMode != 2 && !MaskEnabled && UseMaskRT)
            || !AlphaBlendingEnabled && !MaskEnabled && UseMaskRT)))
        {
            srcMapY2 = srcMapSample3.y;
        }
        else if (DepthMode != 0)
        {
            srcMapY2 = srcMapSample1.y;
        }

        if (DepthMode == 1)
        {
            product17 = srcMapSample1.z * srcMapSample1.z;
            product18 = srcMapSample2.z * srcMapSample2.z;
            product29 = srcMapSample3.z * srcMapSample3.z;
            product30 = srcMapSample4.z * srcMapSample4.z;

            if (BilateralFilterConsiderSurfacePlane)
            {
                if (abs(product20 - (product18 + product17)) < product19)
                {
                    value11 = 1.0;
                    factor = 1.0;
                }
                else
                {
                    value11 = saturate(1.0 - abs(product17 * ratio3 - 1.0) * g_sharpness);
                    factor = saturate(1.0 - abs(product18 * ratio3 - 1.0) * g_sharpness);
                }

                if (abs(product20 - (product30 + product29)) < product19)
                {
                    factor1 = 1.0;
                    factor2 = 1.0;
                }
                else
                {
                    factor1 = saturate(1.0 - abs(product29 * ratio3 - 1.0) * g_sharpness);
                    factor2 = saturate(1.0 - abs(product30 * ratio3 - 1.0) * g_sharpness);
                }
            }
        }
        else
        {
            if (DepthMode == 0)
            {
                product21 = srcMapSample1.y * srcMapSample1.y;
                product22 = srcMapSample2.y * srcMapSample2.y;
                product31 = srcMapSample3.y * srcMapSample3.y;
                product32 = srcMapSample4.y * srcMapSample4.y;

                if (BilateralFilterConsiderSurfacePlane)
                {
                    if (abs(product24 - (product22 + product21)) < product23)
                    {
                        factor = 1.0;
                        value11 = 1.0;
                    }
                    else
                    {
                        factor = saturate(1.0 - abs(product22 * ratio4 - 1.0) * g_sharpness);
                        value11 = saturate(1.0 - abs(product21 * ratio4 - 1.0) * g_sharpness);
                    }

                    if (abs(product24 - (product32 + product31)) < product23)
                    {
                        factor1 = 1.0;
                        factor2 = 1.0;
                    }
                    else
                    {
                        factor1 = saturate(1.0 - abs(product31 * ratio4 - 1.0) * g_sharpness);
                        factor2 = saturate(1.0 - abs(product32 * ratio4 - 1.0) * g_sharpness);
                    }
                }
            }

            if (BilateralFilterConsiderSurfacePlane && DepthMode != 3 && (MaskEnabled || !UseMaskRT)
                || AlphaBlendingEnabled && DepthMode == 2 && (MaskEnabled || !UseMaskRT))
            {
                srcMapZ = srcMapSample1.z;
            }
            else if (DepthMode != 3 && (BilateralFilterConsiderSurfacePlane || DepthMode != 4 && !MaskEnabled
                && UseMaskRT))
            {
                srcMapZ = srcMapSample2.z;
            }
        }
    }

    if (!BilateralFilterConsiderSurfacePlane
        && (DepthMode == 0 && (MaskEnabled || !UseMaskRT) || DepthMode == 2 && !AlphaBlendingEnabled
        && (MaskEnabled || !UseMaskRT) || DepthMode == 4) || !UseBilateralFilter)
    {
        srcMapZ = srcMapSample3.z;
    }

    float srcMapZ1;

    if (UseBilateralFilter)
    {
        if (DepthMode != 1 && DepthMode != 3 && (MaskEnabled || !UseMaskRT))
        {
            srcMapZ1 = srcMapSample2.z;
        }
        else if (DepthMode != 1 && DepthMode != 3
            && (BilateralFilterConsiderSurfacePlane || AlphaBlendingEnabled && DepthMode == 2))
        {
            srcMapZ1 = srcMapSample3.z;
        }
    }

    if (!BilateralFilterConsiderSurfacePlane && DepthMode != 1 && DepthMode != 3 && !MaskEnabled && UseMaskRT
        && (!AlphaBlendingEnabled || DepthMode != 2) || !UseBilateralFilter)
    {
        srcMapZ1 = srcMapSample1.z;
    }

    float srcMapZ2;

    if (DepthMode != 1 && DepthMode != 3 && UseBilateralFilter
        && (BilateralFilterConsiderSurfacePlane && (MaskEnabled || !UseMaskRT) || !BilateralFilterConsiderSurfacePlane
        && (DepthMode == 0 && !MaskEnabled && UseMaskRT || DepthMode == 2
        && (AlphaBlendingEnabled && (MaskEnabled || !UseMaskRT) || !AlphaBlendingEnabled && !MaskEnabled
        && UseMaskRT))))
    {
        srcMapZ2 = srcMapSample3.z;
    }
    else if (!BilateralFilterConsiderSurfacePlane && DepthMode == 4 && !MaskEnabled && UseMaskRT || !UseBilateralFilter)
    {
        srcMapZ2 = srcMapSample2.z;
    }
    else if (DepthMode == 0 || DepthMode == 2 || DepthMode == 4)
    {
        srcMapZ2 = srcMapSample1.z;
    }

    float srcMapX2, value18;

    if (AlphaBlendingEnabled && !BilateralFilterConsiderSurfacePlane && DepthMode == 2 && UseBilateralFilter)
    {
        srcMapX2 = srcMapSample3.x;
    }
    else if (!BilateralFilterConsiderSurfacePlane || !UseBilateralFilter)
    {
        srcMapX2 = srcMapSample1.x;

        if (!BilateralFilterConsiderSurfacePlane)
        {
            if (UseBilateralFilter)
            {
                if (DepthMode == 0)
                {
                    value18 = product22 * ratio4;
                }
                else if (DepthMode == 1)
                {
                    value18 = product18 * ratio3;
                }
            }
        }
    }

    float srcMapW, product34, value26, product39, product35, product33, value36;

    if (UseBilateralFilter)
    {
        float factor3, value20;

        if (!BilateralFilterConsiderSurfacePlane)
        {
            float value19;

            if (DepthMode == 2)
            {
                value18 = product13 * ratio2 * 0.25;
            }
            else if (DepthMode == 3)
            {
                value18 = dotProduct2 * ratio1;
            }
            else if (DepthMode == 4)
            {
                value18 = hierarchicalZMapSample1.x * ratio;
            }
            else if (DepthMode == 0)
            {
                value19 = product31 * ratio4;
            }
            else
            {
                value19 = product29 * ratio3;
            }

            if (DepthMode == 2)
            {
                value19 = product25 * ratio2 * 0.25;
            }
            else if (DepthMode == 3)
            {
                value19 = dotProduct3 * ratio1;
            }
            else if (DepthMode == 4)
            {
                value19 = hierarchicalZMapSample2.x * ratio;
            }

            factor3 = saturate(1.0 - abs(value19 - 1.0) * g_sharpness);
            factor = saturate(1.0 - abs(value18 - 1.0) * g_sharpness);

            if (MaskEnabled && DepthMode <= 1 || !MaskEnabled && DepthMode != 2 && UseMaskRT)
            {
                value20 = factor3;
            }
            else
            {
                value20 = factor;
            }

            float value21;

            if (DepthMode == 0)
            {
                value21 = product32 * ratio4;
            }
            else if (DepthMode == 1)
            {
                value21 = product30 * ratio3;
            }
            else if (DepthMode == 2)
            {
                value21 = product12 * ratio2 * 0.25;
            }
            else if (DepthMode == 3)
            {
                value21 = dotProduct1 * ratio1;
            }
            else
            {
                value21 = hierarchicalZMapSample3.x * ratio;
            }

            factor2 = saturate(1.0 - abs(value21 - 1.0) * g_sharpness);

            float value25;

            if (DepthMode == 0)
            {
                value25 = product21 * ratio4;
            }
            else if (DepthMode == 1)
            {
                value25 = product17 * ratio3;
            }
            else if (DepthMode == 2)
            {
                value25 = product27 * ratio2 * 0.25;
            }
            else if (DepthMode == 3)
            {
                value25 = dotProduct4 * ratio1;
            }
            else
            {
                value25 = hierarchicalZMapSample4.x * ratio;
            }

            factor1 = saturate(1.0 - abs(value25 - 1.0) * g_sharpness);

            if (!AlphaBlendingEnabled || DepthMode != 2)
            {
                value11 = factor3;
            }
            else
            {
                value11 = factor2;
            }
        }

        product33 = value11 * 0.31621623;
        product34 = factor * 0.31621623;

        if (AlphaBlendingEnabled && !BilateralFilterConsiderSurfacePlane && DepthMode == 2)
        {
            factor2 = factor3;
        }

        product35 = factor1 * 0.07027027;
        product39 = factor2 * 0.07027027;
        value36 = factor2 + factor1;

        if (!BilateralFilterConsiderSurfacePlane
            && (DepthMode == 2 || MaskEnabled && DepthMode >= 3 || !MaskEnabled && !UseMaskRT))
        {
            factor = value11;
        }
        else if (BilateralFilterConsiderSurfacePlane)
        {
            value26 = factor + value11;
        }

        if (!BilateralFilterConsiderSurfacePlane)
        {
            value26 = factor + value20;
        }

        if (!AlphaBlendingEnabled && DepthMode != 2 && DepthMode != 3
            && (BilateralFilterConsiderSurfacePlane || !MaskEnabled && !UseMaskRT))
        {
            srcMapW = srcMapSample2.w;
        }
    }

    float value24, product46;

    if (!AlphaBlendingEnabled)
    {
        float srcMapW1;

        if (!BilateralFilterConsiderSurfacePlane && DepthMode != 2 && DepthMode != 3 && (MaskEnabled || UseMaskRT)
            || !UseBilateralFilter)
        {
            srcMapW = srcMapSample3.w;
        }
        else if (DepthMode == 0 || DepthMode == 1 || DepthMode == 4)
        {
            srcMapW1 = srcMapSample3.w;
        }

        if (!BilateralFilterConsiderSurfacePlane && DepthMode != 2 && DepthMode != 3 && (MaskEnabled || UseMaskRT)
            || !UseBilateralFilter)
        {
            srcMapW1 = srcMapSample2.w;
        }

        if (UseBilateralFilter)
        {
            if (DepthMode != 2 && DepthMode != 3
                && (BilateralFilterConsiderSurfacePlane || DepthMode == 4 && (MaskEnabled || UseMaskRT)
                || DepthMode != 4 && !MaskEnabled && !UseMaskRT))
            {
                value24 = product34;
            }
            else if (DepthMode == 0 || DepthMode == 1 || DepthMode == 4)
            {
                value24 = product33;
            }
        }
        else
        {
            value24 = 0.31621623;
        }

        float value27;

        if (UseBilateralFilter)
        {
            if (BilateralFilterConsiderSurfacePlane && (DepthMode == 0 || DepthMode == 1 || DepthMode == 4))
            {
                value27 = product35;
            }
            else if (!BilateralFilterConsiderSurfacePlane)
            {
                if (DepthMode == 4 && (MaskEnabled || UseMaskRT) || DepthMode <= 1 && !MaskEnabled && !UseMaskRT)
                {
                    value27 = product33;
                }
                else if (DepthMode == 0 || DepthMode == 1 || DepthMode == 4)
                {
                    value27 = product34;
                }
            }
        }
        else
        {
            value27 = 0.31621623;
        }

        if (DepthMode == 0 || DepthMode == 1 || DepthMode == 4 || !UseBilateralFilter)
        {
            product46 = srcMapW1 * value27;
        }
    }

    float value30;

    if (UseBilateralFilter)
    {
        if (!BilateralFilterConsiderSurfacePlane && DepthMode >= 2)
        {
            value30 = product39;
        }
        else if (!AlphaBlendingEnabled && BilateralFilterConsiderSurfacePlane
            && (DepthMode == 0 || DepthMode == 1 || DepthMode == 4))
        {
            value30 = product33;
        }
        else if (!BilateralFilterConsiderSurfacePlane)
        {
            value30 = product35;
        }
    }
    else
    {
        value30 = 0.07027027;
    }

    float value35;

    if (!AlphaBlendingEnabled && (DepthMode == 0 || DepthMode == 1 || DepthMode == 4 || !UseBilateralFilter))
    {
        float product43 = srcMapSample1.w * value30;

        if (BilateralFilterConsiderSurfacePlane && UseBilateralFilter)
        {
            value35 = product43;
        }
        else
        {
            value35 = product46;
            product46 = product43;
        }
    }

    float value22;

    if (UseBilateralFilter)
    {
        if (BilateralFilterConsiderSurfacePlane && (MaskEnabled || !UseMaskRT) || !BilateralFilterConsiderSurfacePlane
            && (MaskEnabled && DepthMode <= 2 || !MaskEnabled
            && (DepthMode == 4 && UseMaskRT || DepthMode != 4 && !UseMaskRT)))
        {
            value22 = product33;
        }
        else
        {
            value22 = product34;
        }
    }
    else
    {
        value22 = 0.31621623;
    }

    float value23;

    if (UseBilateralFilter)
    {
        if (BilateralFilterConsiderSurfacePlane && (MaskEnabled || !UseMaskRT) || !BilateralFilterConsiderSurfacePlane
            && (MaskEnabled && DepthMode <= 2 || !MaskEnabled
            && (DepthMode == 4 && UseMaskRT || DepthMode != 4 && !UseMaskRT)))
        {
            value23 = product34;
        }
        else
        {
            value23 = product33;
        }
    }
    else
    {
        value23 = 0.31621623;
    }

    float product36 = srcMapX * value22;
    float product38 = value23 * srcMapX1;
    float value28;

    if (BilateralFilterConsiderSurfacePlane || DepthMode != 3 || MaskEnabled || !UseBilateralFilter || !UseMaskRT)
    {
        value28 = product36;
    }
    else
    {
        value28 = product38;
        product38 = product36;
    }

    float value31;

    if (UseBilateralFilter)
    {
        if (!BilateralFilterConsiderSurfacePlane && DepthMode >= 2)
        {
            value31 = product35;
        }
        else
        {
            value31 = product39;
        }
    }
    else
    {
        value31 = 0.07027027;
    }

    float value32;

    if (BilateralFilterConsiderSurfacePlane && UseBilateralFilter)
    {
        value32 = srcMapSample3.x * product35;
    }
    else
    {
        value32 = srcMapX2 * value30;
    }

    float value37;

    if (UseBilateralFilter)
    {
        value37 = 0.85945946 - value26 * 0.31621623 - value36 * 0.07027027 + 0.14054054;
    }
    else
    {
        value37 = 0.22702701;
    }

    output.sv_target0.x = srcMapSample.x * value37 + (srcMapSample4.x * value31 + (value32 + (value28 + product38)));

    if (DepthMode != 1 && DepthMode != 3
        && (BilateralFilterConsiderSurfacePlane && (MaskEnabled || !UseMaskRT) || DepthMode != 4
        && (MaskEnabled || !UseMaskRT)) || !UseBilateralFilter)
    {
        product34 = value22;
    }

    float product37;

    if (DepthMode == 0 || DepthMode == 2 || DepthMode == 4 || !UseBilateralFilter)
    {
        product37 = srcMapZ * product34;
    }

    float value29;

    if (!MaskEnabled)
    {
        if (UseBilateralFilter)
        {
            if (UseMaskRT)
            {
                if (BilateralFilterConsiderSurfacePlane || DepthMode <= 1)
                {
                    value29 = product35;
                }
                else
                {
                    value29 = product39;
                }
            }
        }
    }

    if (!UseBilateralFilter)
    {
        value29 = 0.07027027;
    }
    else if (DepthMode != 0 && (MaskEnabled || !UseMaskRT))
    {
        value29 = value23;
    }

    float product41, product40;

    if (DepthMode != 0 || !UseBilateralFilter)
    {
        product40 = srcMapY * value22;
        product41 = value29 * srcMapY1;
    }

    if (DepthMode != 1 && DepthMode != 3 && UseBilateralFilter && (MaskEnabled || !UseMaskRT))
    {
        value29 = value23;
    }

    float product42;

    if (DepthMode == 0 || DepthMode == 2 || DepthMode == 4 || !UseBilateralFilter)
    {
        product42 = value29 * srcMapZ1;
    }

    float product44;

    if (UseBilateralFilter)
    {
        if (!BilateralFilterConsiderSurfacePlane && (MaskEnabled && DepthMode >= 2 || DepthMode >= 2 && !UseMaskRT))
        {
            product35 = product39;
        }
        else if (DepthMode != 0 && !MaskEnabled && UseMaskRT)
        {
            product35 = value23;
        }

        if (DepthMode != 0)
        {
            product44 = srcMapY2 * product35;
        }
    }

    float value33;

    if (DepthMode != 0 && (BilateralFilterConsiderSurfacePlane || DepthMode != 3 || MaskEnabled || !UseMaskRT)
        || !UseBilateralFilter)
    {
        value33 = product40;
    }
    else if (DepthMode == 3)
    {
        value33 = product44;
    }

    if (UseBilateralFilter)
    {
        if (DepthMode != 0 && (MaskEnabled || !UseMaskRT))
        {
            product40 = product41;
        }
        else if (DepthMode != 0 && (BilateralFilterConsiderSurfacePlane || DepthMode != 3))
        {
            product40 = product44;
        }
    }
    else
    {
        product40 = srcMapSample2.y * 0.31621623;
    }

    if (DepthMode != 0 && !MaskEnabled && UseMaskRT || !UseBilateralFilter)
    {
        product44 = product41;

        if (!UseBilateralFilter)
        {
            product33 = 0.31621623;
        }
    }
    else if (DepthMode != 1 && DepthMode != 3 && (MaskEnabled || !UseMaskRT))
    {
        product33 = product35;
    }

    float value34, product45;

    if (DepthMode == 0 || DepthMode == 2 || DepthMode == 4 || !UseBilateralFilter)
    {
        product45 = srcMapZ2 * product33;

        if (BilateralFilterConsiderSurfacePlane || DepthMode != 4 || MaskEnabled || !UseBilateralFilter || !UseMaskRT)
        {
            value34 = product37;
        }
        else
        {
            value34 = product45;
        }

        if (UseBilateralFilter && (MaskEnabled || !UseMaskRT))
        {
            product37 = product42;
        }
        else
        {
            if (BilateralFilterConsiderSurfacePlane || DepthMode != 4 || !UseBilateralFilter)
            {
                product37 = product45;
            }

            product45 = product42;
        }
    }

    float srcMapW2;

    if (!AlphaBlendingEnabled && (DepthMode == 0 || DepthMode == 1 || DepthMode == 4 || !UseBilateralFilter))
    {
        srcMapW2 = srcMapSample.w * value37 + (srcMapSample4.w * value31 + (product46 + (value35 + value24 * srcMapW)));
    }
    else if (MaskEnabled)
    {
        if (AlphaBlendingEnabled)
        {
            srcMapW2 = g_alpha;
        }
        else
        {
            srcMapW2 = srcMapSample.w;
        }
    }

    if (DepthMode != 0 || !UseBilateralFilter)
    {
        output.sv_target0.y = srcMapSample.y * value37
            + (srcMapSample4.y * value31 + (product44 + (value33 + product40)));
    }
    else
    {
        output.sv_target0.y = srcMapSample.y;
    }

    if (DepthMode == 0 || DepthMode == 2 || DepthMode == 4 || !UseBilateralFilter)
    {
        output.sv_target0.z = srcMapSample.z * value37
            + (srcMapSample4.z * value31 + (product45 + (value34 + product37)));
    }
    else
    {
        output.sv_target0.z = srcMapSample.z;
    }

    if (MaskEnabled)
    {
        output.sv_target0.w = (1.0
            - tex2Dlod(g_blendMaskSmlSampler,
            float4(float2(input.texcoord1.x, input.texcoord1.y * g_maskAspectRatio + (1.0 - g_maskAspectRatio) * 0.5),
            0.0, 0.0)).x) * srcMapW2;
    }
    else if (AlphaBlendingEnabled)
    {
        output.sv_target0.w = g_alpha;
    }
    else if (DepthMode == 0 || DepthMode == 1 || DepthMode == 4 || !UseBilateralFilter)
    {
        output.sv_target0.w = srcMapW2;
    }
    else
    {
        output.sv_target0.w = srcMapSample.w;
    }

    return output;
}

PS_OUTPUT fxo_entry2(VS_OUTPUT input, uniform int DepthMode)
{
    PS_OUTPUT output;
    float value;

    if (DepthMode == 1 || DepthMode == 2)
    {
        value = float(g_depthMip);
    }
    else if (DepthMode == 3)
    {
        value = 0.0;
    }

    float ratio;
    float2 value2;

    if (DepthMode == 1 || DepthMode == 2 || DepthMode == 3)
    {
        float4 hierarchicalZMapSample = tex2Dlod(g_HZBSmlSampler,
            float4(saturate(input.texcoord1) * g_DRRParams.xy, 0.0, value));
        float value1;

        if (DepthMode == 1 || DepthMode == 3)
        {
            value1 = rsqrt(hierarchicalZMapSample.x);
        }
        else
        {
            value1 = rsqrt(saturate(hierarchicalZMapSample.x * 4.0));
        }

        ratio = 1.0 / value1;

        if (DepthMode == 3)
        {
            value2 = floor(ratio * float2(255.9961, 65535.0));
        }
    }

    if (DepthMode == 0 || DepthMode == 3 || DepthMode == 4)
    {
        output.sv_target0.xy = 0.0;
    }
    else
    {
        output.sv_target0.xy = ratio;
        output.sv_target0.zw = ratio;
    }

    if (DepthMode == 0 || DepthMode == 4)
    {
        output.sv_target0.zw = 0.0;
    }
    else if (DepthMode == 3)
    {
        output.sv_target0.zw = value2 * 0.003921569 - value2.x * float2(0.0, 1.0039216);
    }

    return output;
}

PS_OUTPUT fxo_entry3(VS_OUTPUT input, uniform bool AlphaBlendingEnabled,
    uniform bool BilateralFilterConsiderSurfacePlane, uniform bool BilateralFilterLowQuality, uniform int DepthMode,
    uniform bool MaskEnabled, uniform bool UseBilateralFilter, uniform bool UseMaskRT)
{
    PS_OUTPUT output;

    if (UseMaskRT)
    {
        if (UseBilateralFilter)
        {
            if (tex2Dlod(g_maskTextureLINEARSampler,
                float4(min(1.0 - g_maskTextureDRRParams.zw, input.texcoord1) * g_maskTextureDRRParams.xy, 0.0, 0.0)).w
                - 0.01 < 0.0)
            {
                discard;
            }

            float2 sum = 1.0 - g_srcMapDRRParams.zw;
            float4 srcMapSample = tex2Dlod(g_srcMapLINEARSampler,
                float4(min(sum, input.texcoord1) * g_srcMapDRRParams.xy, 0.0, g_blurMip));
            float2 sum1 = float2(1.3846154, 3.2307692) * 0.0 + input.texcoord1.x;
            float2 sum2 = float2(1.3846154, 3.2307692) * g_blurScreen.w + input.texcoord1.y;
            float2 value3;

            if (BilateralFilterConsiderSurfacePlane || BilateralFilterLowQuality
                && (DepthMode == 2 || DepthMode == 3 && (AlphaBlendingEnabled || !MaskEnabled)) || AlphaBlendingEnabled
                && DepthMode == 2)
            {
                value3 = min(sum.y, sum2);
            }
            else
            {
                value3 = min(sum2.yx, sum.y);
            }

            float2 sum3 = float2(-1.3846154, -3.2307692) * 0.0 + input.texcoord1.x;
            float2 sum4 = float2(-1.3846154, -3.2307692) * g_blurScreen.w + input.texcoord1.y;
            float2 product3 = value3 * g_srcMapDRRParams.y;
            float dotProduct, product, ratio, product10, product11, ratio1;
            float4 hierarchicalZMapSample, hierarchicalZMapSample1, hierarchicalZMapSample2, hierarchicalZMapSample3,
                hierarchicalZMapSample4;

            if (DepthMode == 4)
            {
                float value = float(g_depthMip);

                hierarchicalZMapSample = tex2Dlod(g_HZBSmlSampler,
                    float4(saturate(input.texcoord1) * g_DRRParams.xy, 0.0, value));
                hierarchicalZMapSample1 = tex2Dlod(g_HZBSmlSampler,
                    float4(float2(saturate(sum1.x) * g_DRRParams.x, saturate(sum2.x) * g_DRRParams.y), 0.0, value));
                hierarchicalZMapSample2 = tex2Dlod(g_HZBSmlSampler,
                    float4(float2(saturate(sum3.x) * g_DRRParams.x, saturate(sum4.x) * g_DRRParams.y), 0.0, value));

                if (!BilateralFilterConsiderSurfacePlane || !BilateralFilterLowQuality)
                {
                    ratio = 1.0 / hierarchicalZMapSample.x;

                    if (!BilateralFilterLowQuality)
                    {
                        hierarchicalZMapSample3 = tex2Dlod(g_HZBSmlSampler,
                            float4(float2(saturate(sum1.y) * g_DRRParams.x, saturate(sum2.y) * g_DRRParams.y), 0.0,
                            value));
                        hierarchicalZMapSample4 = tex2Dlod(g_HZBSmlSampler,
                            float4(float2(saturate(sum3.y) * g_DRRParams.x, saturate(sum4.y) * g_DRRParams.y), 0.0,
                            value));
                    }
                }
            }
            else if (DepthMode == 3)
            {
                dotProduct = dot(srcMapSample.zw, float2(0.99609375, 0.0038909912));

                if (!BilateralFilterConsiderSurfacePlane || !BilateralFilterLowQuality)
                {
                    ratio1 = 1.0 / dotProduct;
                }
            }
            else if (DepthMode == 2)
            {
                product = srcMapSample.w * srcMapSample.w;

                if (BilateralFilterConsiderSurfacePlane)
                {
                    product10 = product * 0.0065;
                    product11 = product * 0.5;
                }
            }

            float factor, factor1, factor3, factor2;
            float2 value1, value5, value7;

            if (BilateralFilterConsiderSurfacePlane || BilateralFilterLowQuality
                && (DepthMode == 2 || DepthMode == 3 && (AlphaBlendingEnabled || !MaskEnabled)) || AlphaBlendingEnabled
                && DepthMode == 2)
            {
                value1 = min(sum.x, sum1);
                value5 = min(sum.x, sum3);
                value7 = min(sum.y, sum4);

                if (DepthMode == 4)
                {
                    float product4 = hierarchicalZMapSample.x * 0.026;
                    float product5 = hierarchicalZMapSample.x * 2.0;

                    if (abs(product5 - (hierarchicalZMapSample2.x + hierarchicalZMapSample1.x)) < product4)
                    {
                        factor1 = 1.0;
                        factor = 1.0;
                    }
                    else
                    {
                        if (BilateralFilterLowQuality)
                        {
                            ratio = 1.0 / hierarchicalZMapSample.x;
                        }

                        factor1 = saturate(1.0 - abs(hierarchicalZMapSample2.x * ratio - 1.0) * g_sharpness);
                        factor = saturate(1.0 - abs(hierarchicalZMapSample1.x * ratio - 1.0) * g_sharpness);
                    }

                    if (!BilateralFilterLowQuality)
                    {
                        if (abs(product5 - (hierarchicalZMapSample4.x + hierarchicalZMapSample3.x)) < product4)
                        {
                            factor2 = 1.0;
                            factor3 = 1.0;
                        }
                        else
                        {
                            factor2 = saturate(1.0 - abs(hierarchicalZMapSample3.x * ratio - 1.0) * g_sharpness);
                            factor3 = saturate(1.0 - abs(hierarchicalZMapSample4.x * ratio - 1.0) * g_sharpness);
                        }
                    }
                }
            }

            float product1, product2, ratio3, ratio2;

            if (DepthMode == 1)
            {
                product1 = srcMapSample.z * srcMapSample.z;

                if (!BilateralFilterConsiderSurfacePlane || !BilateralFilterLowQuality)
                {
                    ratio2 = 1.0 / product1;
                }
            }
            else if (DepthMode == 0)
            {
                product2 = srcMapSample.y * srcMapSample.y;

                if (!BilateralFilterConsiderSurfacePlane || !BilateralFilterLowQuality)
                {
                    ratio3 = 1.0 / product2;
                }
            }

            float value4;
            float2 value2, value11, value8;

            if (!BilateralFilterConsiderSurfacePlane
                && (DepthMode != 2 && (!AlphaBlendingEnabled && MaskEnabled || DepthMode != 3)
                || !BilateralFilterLowQuality && (!AlphaBlendingEnabled || DepthMode != 2)))
            {
                value2 = min(sum1, sum.x);
                value8 = min(sum4, sum.y);
                value11 = min(sum3, sum.x);
                value4 = value2.y;
            }
            else
            {
                value4 = value1.x;
            }

            float value6;

            if (!BilateralFilterConsiderSurfacePlane
                && (DepthMode != 2 && (!AlphaBlendingEnabled && MaskEnabled || DepthMode != 3)
                || !BilateralFilterLowQuality && (!AlphaBlendingEnabled || DepthMode != 2)))
            {
                value6 = value2.x;
            }
            else
            {
                value6 = value5.x;
            }

            float value9, value10;

            if (!BilateralFilterConsiderSurfacePlane
                && (DepthMode != 2 && (!AlphaBlendingEnabled && MaskEnabled || DepthMode != 3)
                || !BilateralFilterLowQuality && (!AlphaBlendingEnabled || DepthMode != 2)))
            {
                value9 = value8.x * g_srcMapDRRParams.y;
            }
            else
            {
                value9 = product3.y;
                value10 = value7.x * g_srcMapDRRParams.y;
            }

            if (!BilateralFilterConsiderSurfacePlane
                && (DepthMode != 2 && (!AlphaBlendingEnabled && MaskEnabled || DepthMode != 3)
                || !BilateralFilterLowQuality && (!AlphaBlendingEnabled || DepthMode != 2)))
            {
                value10 = product3.y;
            }

            float4 srcMapSample1 = tex2Dlod(g_srcMapLINEARSampler,
                float4(float2(value6 * g_srcMapDRRParams.x, value10), 0.0, g_blurMip));
            float value12;

            if (BilateralFilterConsiderSurfacePlane || BilateralFilterLowQuality
                && (DepthMode == 2 || DepthMode == 3 && (AlphaBlendingEnabled || !MaskEnabled)) || AlphaBlendingEnabled
                && DepthMode == 2)
            {
                value12 = value5.y;
            }
            else
            {
                value12 = value11.y;
            }

            float value13;

            if (BilateralFilterConsiderSurfacePlane || BilateralFilterLowQuality
                && (DepthMode == 2 || DepthMode == 3 && (AlphaBlendingEnabled || !MaskEnabled)) || AlphaBlendingEnabled
                && DepthMode == 2)
            {
                value13 = value7.y;
            }
            else
            {
                value13 = value8.y;
            }

            float4 srcMapSample2 = tex2Dlod(g_srcMapLINEARSampler,
                float4(float2(value4 * g_srcMapDRRParams.x, product3.x), 0.0, g_blurMip));
            float value14;

            if (!BilateralFilterConsiderSurfacePlane
                && (DepthMode != 2 && (!AlphaBlendingEnabled && MaskEnabled || DepthMode != 3)
                || !BilateralFilterLowQuality && (!AlphaBlendingEnabled || DepthMode != 2)))
            {
                value14 = value11.x;
            }
            else
            {
                value14 = value1.y;
            }

            float4 srcMapSample3 = tex2Dlod(g_srcMapLINEARSampler,
                float4(float2(value14 * g_srcMapDRRParams.x, value9), 0.0, g_blurMip));
            float4 srcMapSample4 = tex2Dlod(g_srcMapLINEARSampler,
                float4(float2(value12 * g_srcMapDRRParams.x, value13 * g_srcMapDRRParams.y), 0.0, g_blurMip));
            bool condition2;
            float product6, product7, dotProduct1, dotProduct2, dotProduct4;

            if (DepthMode == 3)
            {
                if (BilateralFilterConsiderSurfacePlane)
                {
                    product6 = dotProduct * 0.026;
                    product7 = dotProduct * 2.0;
                }

                if (AlphaBlendingEnabled || BilateralFilterConsiderSurfacePlane || !BilateralFilterLowQuality
                    || !MaskEnabled)
                {
                    dotProduct1 = dot(srcMapSample2.zw, float2(0.99609375, 0.0038909912));

                    if (!BilateralFilterLowQuality)
                    {
                        dotProduct4 = dot(srcMapSample4.zw, float2(0.99609375, 0.0038909912));
                    }
                }

                dotProduct2 = dot(srcMapSample1.zw, float2(0.99609375, 0.0038909912));

                if (BilateralFilterConsiderSurfacePlane)
                {
                    condition2 = abs(product7 - (dotProduct2 + dotProduct1)) < product6;

                    if (!BilateralFilterLowQuality)
                    {
                        if (condition2)
                        {
                            factor1 = 1.0;
                            factor = 1.0;
                        }
                        else
                        {
                            factor1 = saturate(1.0 - abs(dotProduct2 * ratio1 - 1.0) * g_sharpness);
                            factor = saturate(1.0 - abs(dotProduct1 * ratio1 - 1.0) * g_sharpness);
                        }
                    }
                }
            }

            float srcMapY;

            if (DepthMode != 0 && (BilateralFilterLowQuality
                && (BilateralFilterConsiderSurfacePlane || DepthMode == 4 && MaskEnabled || DepthMode != 4
                && (!AlphaBlendingEnabled && DepthMode == 3 || !MaskEnabled)) || !BilateralFilterLowQuality
                && !BilateralFilterConsiderSurfacePlane
                && (MaskEnabled && (DepthMode == 2 && AlphaBlendingEnabled || DepthMode == 3) || !MaskEnabled
                && DepthMode != 3 && (!AlphaBlendingEnabled || DepthMode != 2))))
            {
                srcMapY = srcMapSample1.y;
            }
            else if (!BilateralFilterConsiderSurfacePlane && DepthMode != 0
                && (DepthMode == 1 || MaskEnabled && !BilateralFilterLowQuality || !MaskEnabled && DepthMode >= 3))
            {
                srcMapY = srcMapSample3.y;
            }
            else if (DepthMode != 0)
            {
                srcMapY = srcMapSample2.y;
            }

            float srcMapY1;

            if (!BilateralFilterConsiderSurfacePlane
                && (MaskEnabled && (DepthMode == 3 && (!AlphaBlendingEnabled || !BilateralFilterLowQuality)
                || BilateralFilterLowQuality && DepthMode == 4) || !MaskEnabled
                && (DepthMode == 1 || !BilateralFilterLowQuality
                && (DepthMode == 2 && !AlphaBlendingEnabled || DepthMode == 4))))
            {
                srcMapY1 = srcMapSample3.y;
            }
            else if (BilateralFilterLowQuality
                && (BilateralFilterConsiderSurfacePlane && DepthMode != 0 || (DepthMode == 2 || DepthMode == 3)
                && !MaskEnabled) || !BilateralFilterLowQuality && AlphaBlendingEnabled
                && !BilateralFilterConsiderSurfacePlane && DepthMode == 2 && MaskEnabled)
            {
                srcMapY1 = srcMapSample2.y;
            }
            else if (DepthMode != 0)
            {
                srcMapY1 = srcMapSample1.y;
            }

            float srcMapY2;

            if (!BilateralFilterConsiderSurfacePlane && DepthMode != 0
                && (DepthMode != 2 && (!AlphaBlendingEnabled && MaskEnabled || DepthMode != 3)
                || !BilateralFilterLowQuality && (!AlphaBlendingEnabled || DepthMode != 2)))
            {
                srcMapY2 = srcMapSample2.y;
            }
            else if (DepthMode != 0)
            {
                srcMapY2 = srcMapSample3.y;
            }

            bool condition1;
            float product8, product9, product19, product20;

            if (DepthMode == 2)
            {
                product8 = srcMapSample1.w * srcMapSample1.w;
                product19 = srcMapSample2.w * srcMapSample2.w;

                if (BilateralFilterConsiderSurfacePlane)
                {
                    product9 = product8 * 0.25;
                    product20 = product19 * 0.25;
                    condition1 = abs(product11 - (product19 * 0.25 + product9)) < product10;
                }
            }

            float srcMapZ;

            if (DepthMode != 1 && DepthMode != 3
                && (BilateralFilterLowQuality
                && (BilateralFilterConsiderSurfacePlane || DepthMode != 2 || !MaskEnabled)
                || !BilateralFilterLowQuality && !BilateralFilterConsiderSurfacePlane
                && (!AlphaBlendingEnabled || DepthMode != 2 || MaskEnabled)))
            {
                srcMapZ = srcMapSample2.z;
            }
            else if (DepthMode == 0 || DepthMode == 2 || DepthMode == 4)
            {
                srcMapZ = srcMapSample1.z;
            }

            float srcMapZ1;

            if (DepthMode != 1 && (BilateralFilterLowQuality
                && (DepthMode == 4 || DepthMode != 3 && (BilateralFilterConsiderSurfacePlane || !MaskEnabled))
                || !BilateralFilterLowQuality && !BilateralFilterConsiderSurfacePlane
                && (MaskEnabled && AlphaBlendingEnabled && DepthMode == 2 || !MaskEnabled && DepthMode != 3
                && (!AlphaBlendingEnabled || DepthMode != 2))))
            {
                srcMapZ1 = srcMapSample1.z;
            }
            else if (!BilateralFilterConsiderSurfacePlane
                && (DepthMode == 2 && !BilateralFilterLowQuality && MaskEnabled || DepthMode == 0 || DepthMode == 4))
            {
                srcMapZ1 = srcMapSample3.z;
            }
            else if (DepthMode == 0 || DepthMode == 2 || DepthMode == 4)
            {
                srcMapZ1 = srcMapSample2.z;
            }

            float srcMapZ2;

            if (DepthMode != 1 && DepthMode != 3
                && (BilateralFilterConsiderSurfacePlane || DepthMode != 0
                && (BilateralFilterLowQuality || AlphaBlendingEnabled && DepthMode == 2) || !MaskEnabled))
            {
                srcMapZ2 = srcMapSample3.z;
            }
            else if (DepthMode == 0 || DepthMode == 2 || DepthMode == 4)
            {
                srcMapZ2 = srcMapSample1.z;
            }

            float srcMapZ3;

            if (DepthMode == 0 || DepthMode != 1 && DepthMode != 3
                && (BilateralFilterConsiderSurfacePlane || BilateralFilterLowQuality
                && (DepthMode != 4 || !MaskEnabled)))
            {
                srcMapZ3 = srcMapSample4.z;
            }
            else if (DepthMode == 2 || DepthMode == 4)
            {
                srcMapZ3 = srcMapSample3.x;
            }

            float product21, product26, ratio4;

            if (DepthMode == 2)
            {
                float product27;

                if (!BilateralFilterConsiderSurfacePlane || !BilateralFilterLowQuality)
                {
                    ratio4 = 1.0 / (product * 0.25);

                    if (!BilateralFilterLowQuality)
                    {
                        if (BilateralFilterConsiderSurfacePlane)
                        {
                            if (condition1)
                            {
                                factor1 = 1.0;
                                factor = 1.0;
                            }
                            else
                            {
                                factor1 = saturate(1.0 - abs(product9 * ratio4 - 1.0) * g_sharpness);
                                factor = saturate(1.0 - abs(product20 * ratio4 - 1.0) * g_sharpness);
                            }
                        }

                        product21 = srcMapSample3.w * srcMapSample3.w;
                        product26 = srcMapSample4.w * srcMapSample4.w;

                        if (BilateralFilterConsiderSurfacePlane)
                        {
                            product27 = product26 * 0.25;
                            product20 = product21 * 0.25;
                            condition1 = abs(product11 - (product21 * 0.25 + product27)) < product10;
                        }
                    }
                }

                if (BilateralFilterConsiderSurfacePlane)
                {
                    if (condition1)
                    {
                        factor2 = 1.0;
                        factor3 = 1.0;
                    }
                    else
                    {
                        float value18;

                        if (BilateralFilterLowQuality)
                        {
                            ratio4 = 1.0 / (product * 0.25);
                            value18 = product9 * ratio4;
                        }
                        else
                        {
                            value18 = product27 * ratio4;
                        }

                        factor2 = saturate(1.0 - abs(product20 * ratio4 - 1.0) * g_sharpness);
                        factor3 = saturate(1.0 - abs(value18 - 1.0) * g_sharpness);
                    }
                }
            }

            float srcMapX1;

            if (BilateralFilterConsiderSurfacePlane || BilateralFilterLowQuality || DepthMode <= 1)
            {
                srcMapX1 = srcMapSample4.x;
            }
            else if (!AlphaBlendingEnabled && DepthMode == 4)
            {
                srcMapX1 = srcMapSample2.w;
            }

            float product12, product13, product14;

            if (DepthMode == 1)
            {
                product12 = srcMapSample1.z * srcMapSample1.z;

                if (BilateralFilterConsiderSurfacePlane)
                {
                    product13 = product1 * 0.026;
                    product14 = product1 * 2.0;
                }
            }

            float srcMapX2;

            if (BilateralFilterConsiderSurfacePlane || DepthMode != 4 && (BilateralFilterLowQuality || DepthMode != 2))
            {
                srcMapX2 = srcMapSample3.x;
            }
            else if (!BilateralFilterLowQuality || MaskEnabled)
            {
                srcMapX2 = srcMapSample4.z;
            }

            bool condition;
            float product15, product16, product17, product18, product23, product24;

            if (DepthMode == 0)
            {
                product15 = srcMapSample1.y * srcMapSample1.y;

                if (BilateralFilterConsiderSurfacePlane)
                {
                    product16 = product2 * 0.026;
                    product17 = product2 * 2.0;
                }

                if (BilateralFilterConsiderSurfacePlane || !BilateralFilterLowQuality)
                {
                    product18 = srcMapSample2.y * srcMapSample2.y;

                    if (BilateralFilterConsiderSurfacePlane)
                    {
                        condition = abs(product17 - (product15 + product18)) < product16;

                        if (!BilateralFilterLowQuality)
                        {
                            if (condition)
                            {
                                factor = 1.0;
                                factor1 = 1.0;
                            }
                            else
                            {
                                factor = saturate(1.0 - abs(product18 * ratio3 - 1.0) * g_sharpness);
                                factor1 = saturate(1.0 - abs(product15 * ratio3 - 1.0) * g_sharpness);
                            }
                        }
                    }
                }

                if (!BilateralFilterConsiderSurfacePlane || !BilateralFilterLowQuality)
                {
                    product23 = srcMapSample3.y * srcMapSample3.y;

                    if (!BilateralFilterLowQuality)
                    {
                        product24 = srcMapSample4.y * srcMapSample4.y;
                    }
                }
            }

            float srcMapW, srcMapW1;

            if (!AlphaBlendingEnabled)
            {
                if (DepthMode != 2 && DepthMode != 3
                    && (!BilateralFilterConsiderSurfacePlane || !BilateralFilterLowQuality))
                {
                    srcMapW = srcMapSample3.w;
                }
                else if (DepthMode <= 1)
                {
                    srcMapW = srcMapSample2.w;
                }

                if (BilateralFilterLowQuality)
                {
                    if (!BilateralFilterConsiderSurfacePlane && (DepthMode == 0 || DepthMode == 1 || DepthMode == 4))
                    {
                        srcMapW1 = srcMapSample2.w;
                    }
                    else if (DepthMode == 0 || DepthMode == 1 || DepthMode == 4)
                    {
                        srcMapW1 = srcMapSample3.w;
                    }
                }
            }

            float dotProduct3, value15;

            if (DepthMode == 3)
            {
                if (!AlphaBlendingEnabled && !BilateralFilterConsiderSurfacePlane && MaskEnabled
                    || !BilateralFilterLowQuality)
                {
                    dotProduct3 = dot(srcMapSample3.zw, float2(0.99609375, 0.0038909912));
                }
                else if (BilateralFilterConsiderSurfacePlane)
                {
                    dotProduct3 = dotProduct1;
                }

                if (BilateralFilterConsiderSurfacePlane)
                {
                    if (!BilateralFilterLowQuality)
                    {
                        condition2 = abs(product7 - (dotProduct4 + dotProduct3)) < product6;
                    }

                    if (condition2)
                    {
                        factor2 = 1.0;
                        factor3 = 1.0;
                    }
                    else
                    {
                        float value17;

                        if (BilateralFilterLowQuality)
                        {
                            ratio1 = 1.0 / dotProduct;
                            value17 = dotProduct2 * ratio1;
                        }
                        else
                        {
                            value17 = dotProduct4 * ratio1;
                        }

                        factor2 = saturate(1.0 - abs(dotProduct3 * ratio1 - 1.0) * g_sharpness);
                        factor3 = saturate(1.0 - abs(value17 - 1.0) * g_sharpness);
                    }
                }
                else
                {
                    value15 = dotProduct2 * ratio1;
                }
            }
            else if (!BilateralFilterConsiderSurfacePlane)
            {
                if (DepthMode == 0)
                {
                    value15 = product15 * ratio3;
                }
                else if (!BilateralFilterLowQuality && DepthMode == 2)
                {
                    value15 = product21 * ratio4 * 0.25;
                }
                else if (DepthMode == 4)
                {
                    value15 = hierarchicalZMapSample2.x * ratio;
                }
                else if (DepthMode == 1)
                {
                    value15 = product12 * ratio2;
                }
            }

            if (!BilateralFilterConsiderSurfacePlane && (!BilateralFilterLowQuality || DepthMode != 2))
            {
                factor3 = saturate(1.0 - abs(value15 - 1.0) * g_sharpness);
            }

            float product25, product28, product22;

            if (DepthMode == 1)
            {
                if (!BilateralFilterConsiderSurfacePlane || !BilateralFilterLowQuality)
                {
                    product22 = srcMapSample3.z * srcMapSample3.z;

                    if (!BilateralFilterLowQuality)
                    {
                        product25 = srcMapSample4.z * srcMapSample4.z;
                    }
                }

                if (BilateralFilterConsiderSurfacePlane || !BilateralFilterLowQuality)
                {
                    product28 = srcMapSample2.z * srcMapSample2.z;

                    if (BilateralFilterConsiderSurfacePlane)
                    {
                        if (BilateralFilterLowQuality)
                        {
                            product22 = product28;
                        }

                        bool condition3 = abs(product14 - (product12 + product28)) < product13;
                        bool condition4;

                        if (!BilateralFilterLowQuality)
                        {
                            condition4 = abs(product14 - (product25 + product22)) < product13;
                        }
                        else
                        {
                            condition4 = condition3;
                        }

                        if (condition4)
                        {
                            factor2 = 1.0;
                            factor3 = 1.0;
                        }
                        else
                        {
                            float value21;

                            if (BilateralFilterLowQuality)
                            {
                                ratio2 = 1.0 / product1;
                                value21 = product12 * ratio2;
                            }
                            else
                            {
                                value21 = product25 * ratio2;
                            }

                            factor2 = saturate(1.0 - abs(product22 * ratio2 - 1.0) * g_sharpness);
                            factor3 = saturate(1.0 - abs(value21 - 1.0) * g_sharpness);
                        }

                        if (!BilateralFilterLowQuality)
                        {
                            if (condition3)
                            {
                                factor = 1.0;
                                factor1 = 1.0;
                            }
                            else
                            {
                                factor = saturate(1.0 - abs(product28 * ratio2 - 1.0) * g_sharpness);
                                factor1 = saturate(1.0 - abs(product12 * ratio2 - 1.0) * g_sharpness);
                            }
                        }
                    }
                }
            }
            else if (BilateralFilterConsiderSurfacePlane)
            {
                if (DepthMode == 0)
                {
                    if (BilateralFilterLowQuality)
                    {
                        product23 = product18;
                    }
                    else
                    {
                        condition = abs(product17 - (product24 + product23)) < product16;
                    }

                    if (condition)
                    {
                        factor2 = 1.0;
                        factor3 = 1.0;
                    }
                    else
                    {
                        float value16;

                        if (BilateralFilterLowQuality)
                        {
                            ratio3 = 1.0 / product2;
                            value16 = product15 * ratio3;
                        }
                        else
                        {
                            value16 = product24 * ratio3;
                        }

                        factor2 = saturate(1.0 - abs(product23 * ratio3 - 1.0) * g_sharpness);
                        factor3 = saturate(1.0 - abs(value16 - 1.0) * g_sharpness);
                    }
                }
            }

            float srcMapX, product31, product30;

            if (BilateralFilterConsiderSurfacePlane && DepthMode != 4 || !BilateralFilterConsiderSurfacePlane
                && DepthMode != 2 || !BilateralFilterLowQuality)
            {
                product31 = factor3 * (!BilateralFilterLowQuality
                    && (BilateralFilterConsiderSurfacePlane || AlphaBlendingEnabled && DepthMode == 2) ? 0.07027027
                    : 0.31621623);

                if (!BilateralFilterConsiderSurfacePlane)
                {
                    float value22;

                    if (DepthMode == 3 && (!AlphaBlendingEnabled && MaskEnabled || !BilateralFilterLowQuality))
                    {
                        value22 = dotProduct3 * ratio1;
                    }
                    else if (DepthMode == 2)
                    {
                        value22 = product26 * ratio4 * 0.25;
                    }
                    else if (DepthMode == 4)
                    {
                        value22 = hierarchicalZMapSample1.x * ratio;
                    }
                    else if (!BilateralFilterLowQuality)
                    {
                        if (DepthMode == 0)
                        {
                            value22 = product18 * ratio3;
                        }
                        else
                        {
                            value22 = product28 * ratio2;
                        }
                    }

                    if (DepthMode == 3 && !AlphaBlendingEnabled && MaskEnabled || DepthMode == 4
                        || !BilateralFilterLowQuality)
                    {
                        factor2 = saturate(1.0 - abs(value22 - 1.0) * g_sharpness);
                    }
                }

                if (BilateralFilterConsiderSurfacePlane || DepthMode == 3 && !AlphaBlendingEnabled && MaskEnabled
                    || DepthMode == 4 || !BilateralFilterLowQuality)
                {
                    product30 = factor2 * ((BilateralFilterLowQuality || !BilateralFilterConsiderSurfacePlane
                        && DepthMode >= 3) ? 0.31621623 : 0.07027027);
                }

                if (BilateralFilterLowQuality)
                {
                    if (BilateralFilterConsiderSurfacePlane || DepthMode == 3 || DepthMode <= 1 && !MaskEnabled)
                    {
                        srcMapX = srcMapSample1.x;
                    }
                    else if (!MaskEnabled)
                    {
                        srcMapX = srcMapSample3.x;
                    }
                }
            }

            float value19;

            if (!AlphaBlendingEnabled
                && (DepthMode == 4 && BilateralFilterConsiderSurfacePlane || !BilateralFilterLowQuality
                && DepthMode <= 1))
            {
                srcMapX = srcMapSample2.w;
            }
            else if (!BilateralFilterConsiderSurfacePlane && !BilateralFilterLowQuality && DepthMode >= 2)
            {
                srcMapX = srcMapSample4.x;

                if (DepthMode == 3)
                {
                    value19 = dotProduct4 * ratio1;
                }
                else if (DepthMode == 4)
                {
                    value19 = hierarchicalZMapSample4.x * ratio;
                }
            }

            float value23;

            if (!BilateralFilterConsiderSurfacePlane)
            {
                if (DepthMode == 0)
                {
                    value19 = product23 * ratio3;
                }
                else if (DepthMode == 1)
                {
                    value19 = product22 * ratio2;
                }
                else if (DepthMode == 2)
                {
                    value19 = product8 * ratio4 * 0.25;
                }

                float value20;

                if (!BilateralFilterLowQuality || DepthMode <= 2)
                {
                    factor = saturate(1.0 - abs(value19 - 1.0) * g_sharpness);

                    if (DepthMode == 2 && (AlphaBlendingEnabled || BilateralFilterLowQuality) || DepthMode >= 3)
                    {
                        value23 = factor;
                    }
                    else if (!BilateralFilterLowQuality)
                    {
                        value23 = factor2;

                        if (DepthMode == 0)
                        {
                            value20 = product24 * ratio3;
                        }
                        else if (DepthMode == 1)
                        {
                            value20 = product25 * ratio2;
                        }
                    }

                    if (DepthMode == 2)
                    {
                        value20 = product19 * ratio4 * 0.25;
                    }
                }

                if (DepthMode == 3 && (AlphaBlendingEnabled || !BilateralFilterLowQuality || !MaskEnabled))
                {
                    value20 = dotProduct1 * ratio1;
                }
                else if (!BilateralFilterLowQuality && DepthMode == 4)
                {
                    value20 = hierarchicalZMapSample3.x * ratio;
                }

                if (DepthMode == 2 || DepthMode == 3 && (AlphaBlendingEnabled || !MaskEnabled)
                    || !BilateralFilterLowQuality)
                {
                    factor1 = saturate(1.0 - abs(value20 - 1.0) * g_sharpness);
                }
            }

            float product33, product43;

            if (BilateralFilterConsiderSurfacePlane && DepthMode == 4 || !BilateralFilterConsiderSurfacePlane
                && (DepthMode == 2 || DepthMode == 3 && (AlphaBlendingEnabled || !MaskEnabled))
                || !BilateralFilterLowQuality)
            {
                product33 = factor1 * ((BilateralFilterConsiderSurfacePlane || BilateralFilterLowQuality
                    || AlphaBlendingEnabled && DepthMode == 2) ? 0.31621623 : 0.07027027);

                float value25;

                if (BilateralFilterConsiderSurfacePlane)
                {
                    value25 = factor1 + factor;
                }
                else if (!BilateralFilterLowQuality || DepthMode != 3)
                {
                    value25 = factor1 + value23;
                }

                if (!BilateralFilterLowQuality || DepthMode != 3)
                {
                    product43 = -value25 * ((BilateralFilterConsiderSurfacePlane || AlphaBlendingEnabled
                        && DepthMode == 2 || BilateralFilterLowQuality) ? 0.31621623 : 0.07027027);
                }
            }

            float product29;

            if (BilateralFilterConsiderSurfacePlane && DepthMode == 4 || !BilateralFilterConsiderSurfacePlane
                && DepthMode <= 2 || !BilateralFilterLowQuality)
            {
                product29 = factor * ((BilateralFilterConsiderSurfacePlane || DepthMode <= 2) ? 0.31621623
                    : 0.07027027);
            }

            float value24;

            if (!AlphaBlendingEnabled && !BilateralFilterConsiderSurfacePlane && DepthMode == 3 && MaskEnabled
                || !BilateralFilterLowQuality
                && (BilateralFilterConsiderSurfacePlane || DepthMode == 2 || DepthMode == 3))
            {
                value24 = product30;
            }
            else if (!BilateralFilterConsiderSurfacePlane && DepthMode <= 1 || !BilateralFilterLowQuality)
            {
                value24 = product29;
            }
            else if (BilateralFilterConsiderSurfacePlane || DepthMode != 4 || MaskEnabled)
            {
                value24 = 0.07027027;
            }

            float product32;

            if (BilateralFilterConsiderSurfacePlane || !BilateralFilterLowQuality || DepthMode != 4 || MaskEnabled)
            {
                product32 = srcMapX2 * value24;

                if (!BilateralFilterConsiderSurfacePlane)
                {
                    if (DepthMode == 2 && !AlphaBlendingEnabled && !BilateralFilterLowQuality || DepthMode <= 1)
                    {
                        factor2 = factor;
                    }
                    else if (BilateralFilterLowQuality && DepthMode == 3 && (AlphaBlendingEnabled || !MaskEnabled))
                    {
                        factor2 = factor1;
                    }
                }
            }

            float value32;

            if (BilateralFilterLowQuality)
            {
                value32 = 0.07027027;
            }
            else if (BilateralFilterConsiderSurfacePlane && DepthMode != 0 || DepthMode == 1)
            {
                value32 = product30;
            }
            else if (!BilateralFilterConsiderSurfacePlane)
            {
                if (AlphaBlendingEnabled && DepthMode == 2)
                {
                    value32 = product31;
                }
                else
                {
                    value32 = product33;
                }
            }

            float value30;

            if (BilateralFilterConsiderSurfacePlane && BilateralFilterLowQuality && DepthMode != 4
                || !BilateralFilterConsiderSurfacePlane
                && (BilateralFilterLowQuality
                && (DepthMode == 3 && !AlphaBlendingEnabled && MaskEnabled || DepthMode == 4 && !MaskEnabled)
                || !BilateralFilterLowQuality && (DepthMode == 0 || DepthMode >= 3 && MaskEnabled)))
            {
                value30 = product30;
            }
            else if (!BilateralFilterConsiderSurfacePlane
                && (DepthMode == 1 && MaskEnabled || DepthMode != 1
                && (DepthMode >= 3 && MaskEnabled || !BilateralFilterLowQuality
                && (DepthMode >= 3 || !AlphaBlendingEnabled && !MaskEnabled))))
            {
                value30 = product31;
            }
            else if (DepthMode == 3 || BilateralFilterLowQuality && DepthMode == 2 && !MaskEnabled
                || !BilateralFilterLowQuality && DepthMode != 0
                && (BilateralFilterConsiderSurfacePlane || AlphaBlendingEnabled && MaskEnabled))
            {
                value30 = product33;
            }
            else if (DepthMode == 1 || DepthMode == 2 || DepthMode == 4)
            {
                value30 = product29;
            }

            float value26;

            if (BilateralFilterLowQuality
                && (BilateralFilterConsiderSurfacePlane && DepthMode != 4 || !BilateralFilterConsiderSurfacePlane
                && (DepthMode == 3 || !MaskEnabled && DepthMode != 2)))
            {
                value26 = product31;
            }
            else if (!BilateralFilterConsiderSurfacePlane && !BilateralFilterLowQuality
                && (DepthMode == 2 || !AlphaBlendingEnabled && DepthMode <= 2))
            {
                value26 = product30;
            }
            else if (BilateralFilterConsiderSurfacePlane && !AlphaBlendingEnabled
                && (DepthMode == 0 || DepthMode == 1 || DepthMode == 4) || !BilateralFilterConsiderSurfacePlane
                && !BilateralFilterLowQuality && DepthMode >= 3)
            {
                value26 = product29;
            }

            float value27, product35;

            if (BilateralFilterConsiderSurfacePlane
                && (DepthMode == 4 && !AlphaBlendingEnabled || DepthMode != 4
                && (BilateralFilterLowQuality || !AlphaBlendingEnabled && DepthMode <= 1))
                || !BilateralFilterConsiderSurfacePlane
                && (BilateralFilterLowQuality && (DepthMode == 3 || !MaskEnabled && DepthMode != 2)
                || !BilateralFilterLowQuality && (!AlphaBlendingEnabled || DepthMode >= 2)))
            {
                product35 = value26 * srcMapX;

                if (!AlphaBlendingEnabled && BilateralFilterConsiderSurfacePlane
                    && (!BilateralFilterLowQuality || DepthMode <= 1))
                {
                    value27 = product30;
                }
            }

            float product37;

            if (!AlphaBlendingEnabled)
            {
                if (!BilateralFilterConsiderSurfacePlane)
                {
                    if (DepthMode == 4)
                    {
                        value27 = product31;
                    }
                    else if (DepthMode <= 1)
                    {
                        value27 = product29;
                    }
                }

                if (DepthMode == 4 && (!BilateralFilterConsiderSurfacePlane || !BilateralFilterLowQuality)
                    || DepthMode <= 1)
                {
                    product37 = srcMapW * value27;
                }
            }

            float value29;

            if (DepthMode != 2 && DepthMode != 4
                && (BilateralFilterLowQuality && DepthMode != 3
                && (!BilateralFilterConsiderSurfacePlane && MaskEnabled || !AlphaBlendingEnabled)
                || !BilateralFilterLowQuality && !BilateralFilterConsiderSurfacePlane))
            {
                value29 = product31;
            }
            else if (BilateralFilterConsiderSurfacePlane && (!BilateralFilterLowQuality || DepthMode == 4))
            {
                value29 = product33;
            }
            else if (DepthMode == 4)
            {
                value29 = product30;
            }

            float value35;

            if (!AlphaBlendingEnabled)
            {
                if (DepthMode != 2 && DepthMode != 3
                    && (BilateralFilterLowQuality && DepthMode <= 1 || !BilateralFilterConsiderSurfacePlane))
                {
                    value35 = product37;
                }
                else if (DepthMode == 0 || DepthMode == 1 || DepthMode == 4)
                {
                    value35 = product35;
                }
            }

            float value33;

            if (BilateralFilterLowQuality)
            {
                value33 = 0.07027027;
            }
            else if (BilateralFilterConsiderSurfacePlane)
            {
                value33 = product31;
            }
            else if (DepthMode == 4 && !AlphaBlendingEnabled || DepthMode <= 1)
            {
                value33 = product33;
            }

            float value28, product40;

            if (BilateralFilterConsiderSurfacePlane || BilateralFilterLowQuality || DepthMode == 4
                && !AlphaBlendingEnabled || DepthMode <= 1)
            {
                product40 = srcMapX1 * value33;

                if (!AlphaBlendingEnabled)
                {
                    if (!BilateralFilterConsiderSurfacePlane && !BilateralFilterLowQuality && DepthMode == 4)
                    {
                        value33 = product29;
                    }
                    else if (BilateralFilterLowQuality && (DepthMode == 0 || DepthMode == 1 || DepthMode == 4))
                    {
                        product37 = srcMapW1 * 0.07027027;
                    }

                    if (!BilateralFilterConsiderSurfacePlane)
                    {
                        if (!BilateralFilterLowQuality)
                        {
                            if (DepthMode == 4)
                            {
                                product37 = product40;
                            }
                            else
                            {
                                product37 = product35;
                            }
                        }
                    }
                }

                if (BilateralFilterLowQuality
                    && (DepthMode == 2 || BilateralFilterConsiderSurfacePlane && (DepthMode == 0 || DepthMode == 4)))
                {
                    value28 = 0.07027027;
                }
            }

            if (!BilateralFilterLowQuality && DepthMode != 1 && DepthMode != 3
                && (BilateralFilterConsiderSurfacePlane || DepthMode == 4 && MaskEnabled))
            {
                value28 = product30;
            }
            else if (!BilateralFilterConsiderSurfacePlane)
            {
                if (DepthMode == 0 && MaskEnabled || DepthMode == 2 && !BilateralFilterLowQuality
                    && (AlphaBlendingEnabled || !MaskEnabled) || DepthMode == 4)
                {
                    value28 = product31;
                }
                else if (DepthMode == 0 || !BilateralFilterLowQuality && DepthMode == 2)
                {
                    value28 = product29;
                }
            }

            float value31;

            if (BilateralFilterLowQuality && !BilateralFilterConsiderSurfacePlane && DepthMode == 2 && !MaskEnabled
                || !BilateralFilterLowQuality && DepthMode != 1 && DepthMode != 3
                && (BilateralFilterConsiderSurfacePlane || DepthMode != 0
                && (!AlphaBlendingEnabled || DepthMode != 2 || MaskEnabled)))
            {
                value31 = product33;
            }
            else if (!BilateralFilterConsiderSurfacePlane && BilateralFilterLowQuality
                && (DepthMode == 0 || DepthMode == 4))
            {
                value31 = 0.07027027;
            }
            else if (DepthMode == 0 || DepthMode == 2 || DepthMode == 4)
            {
                value31 = value30;
            }

            float value34;

            if (!BilateralFilterConsiderSurfacePlane && DepthMode == 4 && MaskEnabled || !BilateralFilterLowQuality
                && (DepthMode == 0 && BilateralFilterConsiderSurfacePlane || DepthMode == 2 || DepthMode == 4))
            {
                value34 = product31;
            }
            else if (DepthMode == 0 || DepthMode == 2 || DepthMode == 4)
            {
                value34 = value32;
            }

            float value36, product39, product41, value38;

            if (DepthMode == 0 || DepthMode == 2 || DepthMode == 4)
            {
                float product36 = srcMapZ * value31;

                product39 = srcMapZ2 * value28;

                if (BilateralFilterConsiderSurfacePlane || DepthMode == 2
                    && (AlphaBlendingEnabled || BilateralFilterLowQuality))
                {
                    value36 = product36;
                }
                else
                {
                    value36 = product39;
                    product39 = product36;
                }

                product41 = srcMapZ3 * value34;

                if (BilateralFilterConsiderSurfacePlane || BilateralFilterLowQuality
                    && (DepthMode != 4 || !MaskEnabled) || DepthMode == 0)
                {
                    value38 = product41;
                }
                else
                {
                    value38 = product32;
                }

                if (!BilateralFilterConsiderSurfacePlane && DepthMode == 2)
                {
                    value29 = product29;
                }
            }

            float product34;

            if (DepthMode == 4 || !BilateralFilterConsiderSurfacePlane && DepthMode != 3
                && (DepthMode >= 2 || MaskEnabled) || !BilateralFilterLowQuality)
            {
                product34 = srcMapSample1.x * value29;
            }

            if (BilateralFilterConsiderSurfacePlane && BilateralFilterLowQuality && DepthMode == 4
                || !BilateralFilterConsiderSurfacePlane
                && (BilateralFilterLowQuality && MaskEnabled
                && (DepthMode == 2 || AlphaBlendingEnabled && DepthMode == 3) || !BilateralFilterLowQuality
                && AlphaBlendingEnabled && DepthMode == 2 && !MaskEnabled))
            {
                product31 = product33;
            }
            else
            {
                if (BilateralFilterLowQuality && DepthMode == 4 && MaskEnabled || !BilateralFilterLowQuality
                    && !BilateralFilterConsiderSurfacePlane && DepthMode >= 3 && !MaskEnabled)
                {
                    product31 = product30;
                }
                else if (BilateralFilterConsiderSurfacePlane && !BilateralFilterLowQuality
                    || !BilateralFilterConsiderSurfacePlane
                    && (DepthMode == 2 && (AlphaBlendingEnabled || !MaskEnabled) || DepthMode <= 1 && MaskEnabled))
                {
                    product31 = product29;
                }

                if (!BilateralFilterConsiderSurfacePlane && DepthMode != 2 && BilateralFilterLowQuality
                    && (DepthMode != 3 || MaskEnabled))
                {
                    product33 = 0.07027027;
                }
                else if (BilateralFilterConsiderSurfacePlane && BilateralFilterLowQuality
                    || !BilateralFilterConsiderSurfacePlane && DepthMode <= 1)
                {
                    product33 = product30;
                }
            }

            if (BilateralFilterConsiderSurfacePlane && (!BilateralFilterLowQuality || DepthMode == 4))
            {
                product33 = product29;
            }

            float product38 = srcMapSample2.x * product33;
            float value37;

            if (!BilateralFilterConsiderSurfacePlane)
            {
                if (!BilateralFilterLowQuality && DepthMode >= 2)
                {
                    product40 = product35;
                }

                if (DepthMode == 3 && MaskEnabled && (!AlphaBlendingEnabled || !BilateralFilterLowQuality)
                    || DepthMode <= 1 && !MaskEnabled)
                {
                    value37 = product32;
                }
                else if (BilateralFilterLowQuality && DepthMode == 4 && MaskEnabled || !BilateralFilterLowQuality
                    && DepthMode != 3 && !MaskEnabled && (!AlphaBlendingEnabled || DepthMode != 2))
                {
                    value37 = product41;
                }
            }

            if (BilateralFilterConsiderSurfacePlane || BilateralFilterLowQuality
                && (DepthMode == 2 || DepthMode == 3 && (AlphaBlendingEnabled || !MaskEnabled)) || AlphaBlendingEnabled
                && DepthMode == 2 && MaskEnabled)
            {
                value37 = product38;
            }
            else if (MaskEnabled && (DepthMode <= 1 || !BilateralFilterLowQuality && DepthMode != 3) || !MaskEnabled
                && (BilateralFilterLowQuality && DepthMode == 4 || DepthMode == 2 && AlphaBlendingEnabled
                || DepthMode == 3))
            {
                value37 = product34;
            }

            if (BilateralFilterLowQuality
                && (DepthMode == 2 && !BilateralFilterConsiderSurfacePlane || DepthMode == 4
                && (BilateralFilterConsiderSurfacePlane || MaskEnabled)) || !BilateralFilterLowQuality
                && (BilateralFilterConsiderSurfacePlane || MaskEnabled
                && (DepthMode == 2 && AlphaBlendingEnabled || DepthMode == 3) || !MaskEnabled && DepthMode != 3
                && (!AlphaBlendingEnabled || DepthMode != 2)))
            {
                product35 = product34;
            }
            else if (!BilateralFilterConsiderSurfacePlane)
            {
                if (DepthMode == 3 && !BilateralFilterLowQuality || DepthMode <= 1 && MaskEnabled)
                {
                    product35 = product32;
                }
                else if (!BilateralFilterLowQuality)
                {
                    if (MaskEnabled)
                    {
                        product35 = product41;
                    }
                    else
                    {
                        product35 = product38;
                    }
                }
            }

            if (BilateralFilterConsiderSurfacePlane || BilateralFilterLowQuality
                && (DepthMode == 2 || DepthMode == 3 && (AlphaBlendingEnabled || !MaskEnabled)))
            {
                product38 = product32;
            }
            else if (AlphaBlendingEnabled && DepthMode == 2)
            {
                product38 = product41;
            }

            if (DepthMode == 0 || DepthMode == 2 || DepthMode == 4
                && (BilateralFilterConsiderSurfacePlane || !BilateralFilterLowQuality && MaskEnabled))
            {
                product30 = product31;
            }

            if (DepthMode != 0 && (BilateralFilterConsiderSurfacePlane || BilateralFilterLowQuality || DepthMode <= 1))
            {
                value26 = value33;
            }

            float product42, value40;

            if (BilateralFilterConsiderSurfacePlane && DepthMode != 4 || !BilateralFilterConsiderSurfacePlane
                && DepthMode != 2 || !BilateralFilterLowQuality)
            {
                float value39 = factor3 + factor2;

                product42 = -value39 * (!BilateralFilterLowQuality
                    && (BilateralFilterConsiderSurfacePlane || AlphaBlendingEnabled && DepthMode == 2) ? 0.07027027
                    : 0.31621623);

                if (!BilateralFilterLowQuality)
                {
                    if (BilateralFilterConsiderSurfacePlane || AlphaBlendingEnabled && DepthMode == 2)
                    {
                        value40 = product42;
                    }
                    else
                    {
                        value40 = product43;
                    }
                }
            }

            if (BilateralFilterConsiderSurfacePlane && (!BilateralFilterLowQuality || DepthMode == 4)
                || !BilateralFilterConsiderSurfacePlane && DepthMode == 2
                && (AlphaBlendingEnabled || BilateralFilterLowQuality))
            {
                product42 = product43;
            }

            float sum5 = product42 + 0.85945946;

            if (!BilateralFilterLowQuality)
            {
                sum5 = value40 + sum5 + 0.14054054;
            }

            output.sv_target0.x = srcMapSample.x * sum5 + (product40 + (product38 + (value37 + product35)));

            if (DepthMode == 0)
            {
                output.sv_target0.y = srcMapSample.y;
            }
            else
            {
                output.sv_target0.y = srcMapSample.y * sum5
                    + (srcMapSample4.y * value26 + (srcMapY2 * value32 + (srcMapY1 * value30 + product31 * srcMapY)));
            }

            if (DepthMode == 0 || DepthMode == 2 || DepthMode == 4)
            {
                output.sv_target0.z = srcMapSample.z * sum5
                    + (value38 + (product39 + (value36 + product30 * srcMapZ1)));
            }
            else
            {
                output.sv_target0.z = srcMapSample.z;
            }

            float srcMapW2;

            if (!AlphaBlendingEnabled && (DepthMode == 0 || DepthMode == 1 || DepthMode == 4))
            {
                srcMapW2 = srcMapSample.w * sum5
                    + (srcMapSample4.w * value33 + (product37 + (value35 + value29 * srcMapSample1.w)));
            }
            else if (MaskEnabled)
            {
                if (AlphaBlendingEnabled)
                {
                    srcMapW2 = g_alpha;
                }
                else
                {
                    srcMapW2 = srcMapSample.w;
                }
            }

            if (MaskEnabled)
            {
                output.sv_target0.w = (1.0
                    - tex2Dlod(g_blendMaskSmlSampler,
                    float4(float2(input.texcoord1.x, input.texcoord1.y * g_maskAspectRatio + (1.0 - g_maskAspectRatio)
                    * 0.5), 0.0, 0.0)).x) * srcMapW2;
            }
            else if (AlphaBlendingEnabled)
            {
                output.sv_target0.w = g_alpha;
            }
            else if (DepthMode == 0 || DepthMode == 1 || DepthMode == 4)
            {
                output.sv_target0.w = srcMapW2;
            }
            else
            {
                output.sv_target0.w = srcMapSample.w;
            }
        }
        else
        {
            if (tex2Dlod(g_maskTextureLINEARSampler,
                float4(min(1.0 - g_maskTextureDRRParams.zw, input.texcoord1) * g_maskTextureDRRParams.xy, 0.0, 0.0)).w
                - 0.01 < 0.0)
            {
                discard;
            }

            float2 sum = 1.0 - g_srcMapDRRParams.zw;
            float2 product = min(float2(-1.3846154, -3.2307692) * 0.0 + input.texcoord1.x, sum.x) * g_srcMapDRRParams.x;
            float2 product1 = min(float2(-1.3846154, -3.2307692) * g_blurScreen.w + input.texcoord1.y, sum.y)
                * g_srcMapDRRParams.y;
            float4 srcMapSample = tex2Dlod(g_srcMapLINEARSampler,
                float4(float2(product.x, product1.x), 0.0, g_blurMip));
            float4 srcMapSample1 = tex2Dlod(g_srcMapLINEARSampler,
                float4(float2(product.y, product1.y), 0.0, g_blurMip));
            float4 srcMapSample2 = tex2Dlod(g_srcMapLINEARSampler,
                float4(min(sum, input.texcoord1) * g_srcMapDRRParams.xy, 0.0, g_blurMip));
            float2 product2 = min(float2(1.3846154, 3.2307692) * 0.0 + input.texcoord1.x, sum.x) * g_srcMapDRRParams.x;
            float2 product3 = min(float2(1.3846154, 3.2307692) * g_blurScreen.w + input.texcoord1.y, sum.y)
                * g_srcMapDRRParams.y;
            float4 srcMapSample3 = tex2Dlod(g_srcMapLINEARSampler,
                float4(float2(product2.x, product3.x), 0.0, g_blurMip));
            float4 srcMapSample4 = tex2Dlod(g_srcMapLINEARSampler,
                float4(float2(product2.y, product3.y), 0.0, g_blurMip));

            output.sv_target0.xyz = srcMapSample2.xyz * 0.22702701
                + (srcMapSample1.xyz * 0.07027027
                + (srcMapSample4.xyz * 0.07027027 + (srcMapSample3.xyz * 0.31621623 + srcMapSample.xyz * 0.31621623)));

            float sum1;

            if (!AlphaBlendingEnabled)
            {
                sum1 = srcMapSample2.w * 0.22702701
                    + (srcMapSample1.w * 0.07027027
                    + (srcMapSample4.w * 0.07027027 + (srcMapSample3.w * 0.31621623 + srcMapSample.w * 0.31621623)));
            }
            else if (MaskEnabled)
            {
                sum1 = g_alpha;
            }

            if (MaskEnabled)
            {
                output.sv_target0.w = (1.0
                    - tex2Dlod(g_blendMaskSmlSampler,
                    float4(float2(input.texcoord1.x, input.texcoord1.y * g_maskAspectRatio + (1.0 - g_maskAspectRatio)
                    * 0.5), 0.0, 0.0)).x) * sum1;
            }
            else if (AlphaBlendingEnabled)
            {
                output.sv_target0.w = g_alpha;
            }
            else
            {
                output.sv_target0.w = sum1;
            }
        }
    }
    else
    {
        float2 sum = 1.0 - g_srcMapDRRParams.zw;
        float4 srcMapSample = tex2Dlod(g_srcMapLINEARSampler,
            float4(min(sum, input.texcoord1) * g_srcMapDRRParams.xy, 0.0, g_blurMip));
        float2 sum1 = float2(1.3846154, 3.2307692) * 0.0 + input.texcoord1.x;
        float2 sum2 = float2(1.3846154, 3.2307692) * g_blurScreen.w + input.texcoord1.y;
        float2 value2, value1;

        if (!BilateralFilterConsiderSurfacePlane
            && (DepthMode != 2 && (!AlphaBlendingEnabled && MaskEnabled || DepthMode != 3)
            || !BilateralFilterLowQuality && (!AlphaBlendingEnabled || DepthMode != 2)) || !UseBilateralFilter)
        {
            value1 = min(sum1, sum.x);
        }
        else
        {
            value1 = min(sum.x, sum1.yx);
            value2 = min(sum.y, sum2);
        }

        if (!BilateralFilterConsiderSurfacePlane
            && (DepthMode != 2 && (!AlphaBlendingEnabled && MaskEnabled || DepthMode != 3)
            || !BilateralFilterLowQuality && (!AlphaBlendingEnabled || DepthMode != 2)) || !UseBilateralFilter)
        {
            value2 = min(sum2.yx, sum.y);
        }

        float2 sum3 = float2(-1.3846154, -3.2307692) * 0.0 + input.texcoord1.x;
        float2 sum4 = float2(-1.3846154, -3.2307692) * g_blurScreen.w + input.texcoord1.y;
        float2 product3 = value1 * g_srcMapDRRParams.x;
        float2 product4 = value2 * g_srcMapDRRParams.y;
        float4 srcMapSample1 = tex2Dlod(g_srcMapLINEARSampler, float4(float2(product3.y, product4.x), 0.0, g_blurMip));
        float4 srcMapSample3 = tex2Dlod(g_srcMapLINEARSampler, float4(float2(product3.x, product4.y), 0.0, g_blurMip));
        float srcMapX2;

        if (!BilateralFilterConsiderSurfacePlane
            && (DepthMode != 2 && (!AlphaBlendingEnabled && MaskEnabled || DepthMode != 3)
            || !BilateralFilterLowQuality && (!AlphaBlendingEnabled || DepthMode != 2)) || !UseBilateralFilter)
        {
            srcMapX2 = srcMapSample1.x;
        }
        else
        {
            srcMapX2 = srcMapSample3.x;
        }

        float ratio;
        float4 hierarchicalZMapSample, hierarchicalZMapSample1, hierarchicalZMapSample2, hierarchicalZMapSample3,
            hierarchicalZMapSample4;

        if (DepthMode == 4 && UseBilateralFilter)
        {
            float value = float(g_depthMip);

            hierarchicalZMapSample = tex2Dlod(g_HZBSmlSampler,
                float4(saturate(input.texcoord1) * g_DRRParams.xy, 0.0, value));
            hierarchicalZMapSample1 = tex2Dlod(g_HZBSmlSampler,
                float4(float2(saturate(sum1.x) * g_DRRParams.x, saturate(sum2.x) * g_DRRParams.y), 0.0, value));
            hierarchicalZMapSample2 = tex2Dlod(g_HZBSmlSampler,
                float4(float2(saturate(sum3.x) * g_DRRParams.x, saturate(sum4.x) * g_DRRParams.y), 0.0, value));

            if (!BilateralFilterConsiderSurfacePlane || !BilateralFilterLowQuality)
            {
                ratio = 1.0 / hierarchicalZMapSample.x;

                if (!BilateralFilterLowQuality)
                {
                    hierarchicalZMapSample3 = tex2Dlod(g_HZBSmlSampler,
                        float4(float2(saturate(sum1.y) * g_DRRParams.x, saturate(sum2.y) * g_DRRParams.y), 0.0, value));
                    hierarchicalZMapSample4 = tex2Dlod(g_HZBSmlSampler,
                        float4(float2(saturate(sum3.y) * g_DRRParams.x, saturate(sum4.y) * g_DRRParams.y), 0.0, value));
                }
            }
        }

        float srcMapY2;

        if (!BilateralFilterConsiderSurfacePlane && DepthMode != 0
            && (DepthMode != 2 && (!AlphaBlendingEnabled && MaskEnabled || DepthMode != 3)
            || !BilateralFilterLowQuality && (!AlphaBlendingEnabled || DepthMode != 2)) || !UseBilateralFilter)
        {
            srcMapY2 = srcMapSample1.y;
        }
        else if (DepthMode != 0)
        {
            srcMapY2 = srcMapSample3.y;
        }

        float dotProduct, ratio1, product, product9, product10, product16, product17, dotProduct3, factor1, factor,
            value10, factor2;
        float2 value3, value4;

        if (UseBilateralFilter)
        {
            if (DepthMode == 3)
            {
                dotProduct = dot(srcMapSample.zw, float2(0.99609375, 0.0038909912));

                if (!BilateralFilterConsiderSurfacePlane || !BilateralFilterLowQuality)
                {
                    ratio1 = 1.0 / dotProduct;

                    if (!AlphaBlendingEnabled && MaskEnabled || !BilateralFilterLowQuality)
                    {
                        dotProduct3 = dot(srcMapSample3.zw, float2(0.99609375, 0.0038909912));
                    }
                }
            }
            else if (DepthMode == 2)
            {
                product = srcMapSample.w * srcMapSample.w;
                product16 = srcMapSample1.w * srcMapSample1.w;

                if (BilateralFilterConsiderSurfacePlane)
                {
                    product9 = product * 0.0065;
                    product10 = product * 0.5;
                    product17 = product16 * 0.25;
                }
            }

            if (BilateralFilterConsiderSurfacePlane || BilateralFilterLowQuality
                && (DepthMode == 2 || DepthMode == 3 && (AlphaBlendingEnabled || !MaskEnabled)) || AlphaBlendingEnabled
                && DepthMode == 2)
            {
                value3 = min(sum.x, sum3);
                value4 = min(sum.y, sum4);

                if (DepthMode == 4)
                {
                    float product5 = hierarchicalZMapSample.x * 0.026;
                    float product6 = hierarchicalZMapSample.x * 2.0;

                    if (abs(product6 - (hierarchicalZMapSample2.x + hierarchicalZMapSample1.x)) < product5)
                    {
                        factor = 1.0;
                        value10 = 1.0;
                    }
                    else
                    {
                        if (BilateralFilterLowQuality)
                        {
                            ratio = 1.0 / hierarchicalZMapSample.x;
                        }

                        factor = saturate(1.0 - abs(hierarchicalZMapSample2.x * ratio - 1.0) * g_sharpness);
                        value10 = saturate(1.0 - abs(hierarchicalZMapSample1.x * ratio - 1.0) * g_sharpness);
                    }

                    if (!BilateralFilterLowQuality)
                    {
                        if (abs(product6 - (hierarchicalZMapSample4.x + hierarchicalZMapSample3.x)) < product5)
                        {
                            factor1 = 1.0;
                            factor2 = 1.0;
                        }
                        else
                        {
                            factor1 = saturate(1.0 - abs(hierarchicalZMapSample3.x * ratio - 1.0) * g_sharpness);
                            factor2 = saturate(1.0 - abs(hierarchicalZMapSample4.x * ratio - 1.0) * g_sharpness);
                        }
                    }
                }
            }
        }

        float srcMapZ2;

        if (!BilateralFilterConsiderSurfacePlane
            && (DepthMode == 0 || DepthMode == 2 && !AlphaBlendingEnabled && !BilateralFilterLowQuality
            || DepthMode == 4) || !UseBilateralFilter)
        {
            srcMapZ2 = srcMapSample1.z;
        }
        else if (DepthMode == 0 || DepthMode == 2 || DepthMode == 4)
        {
            srcMapZ2 = srcMapSample3.z;
        }

        float product1, ratio2, product2, ratio3, product24, product25;

        if (UseBilateralFilter)
        {
            if (DepthMode == 0)
            {
                product2 = srcMapSample.y * srcMapSample.y;

                if (!BilateralFilterConsiderSurfacePlane || !BilateralFilterLowQuality)
                {
                    ratio3 = 1.0 / product2;
                    product25 = srcMapSample3.y * srcMapSample3.y;
                }
            }
            else if (DepthMode == 1)
            {
                product1 = srcMapSample.z * srcMapSample.z;

                if (!BilateralFilterConsiderSurfacePlane || !BilateralFilterLowQuality)
                {
                    ratio2 = 1.0 / product1;
                    product24 = srcMapSample3.z * srcMapSample3.z;
                }
            }
        }

        float value6;
        float2 value7, value5;

        if (!BilateralFilterConsiderSurfacePlane
            && (DepthMode != 2 && (!AlphaBlendingEnabled && MaskEnabled || DepthMode != 3)
            || !BilateralFilterLowQuality && (!AlphaBlendingEnabled || DepthMode != 2)) || !UseBilateralFilter)
        {
            value5 = min(sum4, sum.y);
            value7 = min(sum3, sum.x);
        }
        else
        {
            value6 = value4.x * g_srcMapDRRParams.y;
        }

        float value8;

        if (!BilateralFilterConsiderSurfacePlane
            && (DepthMode != 2 && (!AlphaBlendingEnabled && MaskEnabled || DepthMode != 3)
            || !BilateralFilterLowQuality && (!AlphaBlendingEnabled || DepthMode != 2)) || !UseBilateralFilter)
        {
            value6 = value5.x * g_srcMapDRRParams.y;
        }
        else
        {
            value8 = value3.y;
        }

        float value9;

        if (!BilateralFilterConsiderSurfacePlane
            && (DepthMode != 2 && (!AlphaBlendingEnabled && MaskEnabled || DepthMode != 3)
            || !BilateralFilterLowQuality && (!AlphaBlendingEnabled || DepthMode != 2)) || !UseBilateralFilter)
        {
            value8 = value7.y;
        }
        else
        {
            value9 = value4.y;
        }

        float value11;

        if (!BilateralFilterConsiderSurfacePlane
            && (DepthMode != 2 && (!AlphaBlendingEnabled && MaskEnabled || DepthMode != 3)
            || !BilateralFilterLowQuality && (!AlphaBlendingEnabled || DepthMode != 2)) || !UseBilateralFilter)
        {
            value9 = value5.y;
            value11 = value7.x;
        }
        else
        {
            value11 = value3.x;
        }

        float4 srcMapSample2 = tex2Dlod(g_srcMapLINEARSampler,
            float4(float2(value11 * g_srcMapDRRParams.x, value6), 0.0, g_blurMip));
        float srcMapX;

        if (UseBilateralFilter && (BilateralFilterConsiderSurfacePlane || BilateralFilterLowQuality
            && (AlphaBlendingEnabled && DepthMode != 4 || DepthMode <= 2) || !BilateralFilterLowQuality
            && DepthMode != 3 || !MaskEnabled))
        {
            srcMapX = srcMapSample2.x;
        }
        else
        {
            srcMapX = srcMapSample3.x;
        }

        float srcMapX1;

        if (!BilateralFilterConsiderSurfacePlane && UseBilateralFilter
            && (DepthMode == 4 && !MaskEnabled || DepthMode <= 1 || !BilateralFilterLowQuality
            && (DepthMode == 2 && !AlphaBlendingEnabled || DepthMode != 2 && (DepthMode != 3 || !MaskEnabled))))
        {
            srcMapX1 = srcMapSample3.x;
        }
        else if (!BilateralFilterConsiderSurfacePlane && DepthMode != 2
            && (!BilateralFilterLowQuality || DepthMode != 3 || !AlphaBlendingEnabled && MaskEnabled)
            || !UseBilateralFilter)
        {
            srcMapX1 = srcMapSample2.x;
        }
        else
        {
            srcMapX1 = srcMapSample1.x;
        }

        float4 srcMapSample4 = tex2Dlod(g_srcMapLINEARSampler,
            float4(float2(value8 * g_srcMapDRRParams.x, value9 * g_srcMapDRRParams.y), 0.0, g_blurMip));
        bool condition2;
        float product7, product8, dotProduct1, dotProduct2, srcMapY, dotProduct4;

        if (UseBilateralFilter)
        {
            if (DepthMode == 3)
            {
                if (BilateralFilterConsiderSurfacePlane)
                {
                    product7 = dotProduct * 0.026;
                    product8 = dotProduct * 2.0;
                }

                if (AlphaBlendingEnabled || BilateralFilterConsiderSurfacePlane || !BilateralFilterLowQuality
                    || !MaskEnabled)
                {
                    dotProduct1 = dot(srcMapSample1.zw, float2(0.99609375, 0.0038909912));

                    if (!BilateralFilterLowQuality)
                    {
                        dotProduct4 = dot(srcMapSample4.zw, float2(0.99609375, 0.0038909912));
                    }
                }

                dotProduct2 = dot(srcMapSample2.zw, float2(0.99609375, 0.0038909912));

                if (BilateralFilterConsiderSurfacePlane)
                {
                    float value16;

                    if (BilateralFilterLowQuality || MaskEnabled)
                    {
                        value16 = dotProduct2;
                    }
                    else
                    {
                        value16 = dotProduct1;
                    }

                    float value17;

                    if (BilateralFilterLowQuality || MaskEnabled)
                    {
                        value17 = dotProduct1;
                    }
                    else
                    {
                        value17 = dotProduct2;
                    }

                    condition2 = abs(product8 - (value16 + value17)) < product7;

                    if (!BilateralFilterLowQuality || !MaskEnabled)
                    {
                        if (condition2)
                        {
                            factor = 1.0;
                            value10 = 1.0;
                        }
                        else
                        {
                            float ratio6, value18;

                            if (BilateralFilterLowQuality)
                            {
                                ratio6 = 1.0 / dotProduct;
                            }
                            else
                            {
                                value18 = dotProduct1 * ratio1;
                            }

                            float value19;

                            if (BilateralFilterLowQuality)
                            {
                                value18 = dotProduct1 * ratio6;
                            }
                            else
                            {
                                value19 = dotProduct2 * ratio1;
                            }

                            if (BilateralFilterLowQuality)
                            {
                                value19 = dotProduct2 * ratio6;
                            }

                            factor = saturate(1.0 - abs(value19 - 1.0) * g_sharpness);
                            value10 = saturate(1.0 - abs(value18 - 1.0) * g_sharpness);
                        }
                    }
                }
            }

            if (DepthMode != 0 && (BilateralFilterLowQuality
                && (BilateralFilterConsiderSurfacePlane || DepthMode == 1 || AlphaBlendingEnabled && DepthMode == 3)
                || !BilateralFilterLowQuality && !BilateralFilterConsiderSurfacePlane && DepthMode == 3
                || !MaskEnabled))
            {
                srcMapY = srcMapSample2.y;
            }
        }

        float srcMapY1;

        if (!BilateralFilterConsiderSurfacePlane && MaskEnabled
            && (DepthMode == 4 || BilateralFilterLowQuality && !AlphaBlendingEnabled && DepthMode == 3
            || !BilateralFilterLowQuality && (DepthMode == 1 || !AlphaBlendingEnabled && DepthMode == 2))
            || !UseBilateralFilter)
        {
            srcMapY = srcMapSample3.y;
        }
        else if (DepthMode != 0 && MaskEnabled
            && (BilateralFilterConsiderSurfacePlane && !BilateralFilterLowQuality
            || !BilateralFilterConsiderSurfacePlane && DepthMode == 2))
        {
            srcMapY = srcMapSample1.y;
        }
        else if (!BilateralFilterConsiderSurfacePlane
            && (DepthMode == 1 || DepthMode == 4 || !BilateralFilterLowQuality && DepthMode != 0
            && (!AlphaBlendingEnabled || DepthMode != 2)))
        {
            srcMapY1 = srcMapSample3.y;
        }

        if (DepthMode != 0 && MaskEnabled
            && (BilateralFilterLowQuality && !BilateralFilterConsiderSurfacePlane && DepthMode != 1
            && (!AlphaBlendingEnabled || DepthMode != 3) || !BilateralFilterLowQuality
            && (BilateralFilterConsiderSurfacePlane || DepthMode != 3)) || !UseBilateralFilter)
        {
            srcMapY1 = srcMapSample2.y;
        }
        else if (BilateralFilterConsiderSurfacePlane && DepthMode != 0 || BilateralFilterLowQuality
            && (DepthMode == 2 || DepthMode == 3) || AlphaBlendingEnabled && DepthMode == 2)
        {
            srcMapY1 = srcMapSample1.y;
        }

        bool condition1;
        float ratio4, product18, product19, srcMapZ, product22, product23, product27, product28;

        if (UseBilateralFilter)
        {
            if (DepthMode == 2)
            {
                if (!BilateralFilterConsiderSurfacePlane || !BilateralFilterLowQuality)
                {
                    ratio4 = 1.0 / (product * 0.25);

                    if (!BilateralFilterLowQuality)
                    {
                        product22 = srcMapSample3.w * srcMapSample3.w;
                        product27 = srcMapSample4.w * srcMapSample4.w;

                        if (BilateralFilterConsiderSurfacePlane)
                        {
                            product23 = product22 * 0.25;
                            product28 = product27 * 0.25;
                        }
                    }
                }

                product18 = srcMapSample2.w * srcMapSample2.w;

                if (BilateralFilterConsiderSurfacePlane)
                {
                    product19 = product18 * 0.25;
                    condition1 = abs(product10 - (product16 * 0.25 + product19)) < product9;

                    if (!BilateralFilterLowQuality || !MaskEnabled)
                    {
                        if (condition1)
                        {
                            factor = 1.0;
                            value10 = 1.0;
                        }
                        else
                        {
                            float ratio5, value14;

                            if (BilateralFilterLowQuality)
                            {
                                ratio5 = 1.0 / (product * 0.25);
                            }
                            else
                            {
                                value14 = product17 * ratio4;
                            }

                            float value15;

                            if (BilateralFilterLowQuality)
                            {
                                value14 = product17 * ratio5;
                            }
                            else
                            {
                                value15 = product19 * ratio4;
                            }

                            if (BilateralFilterLowQuality)
                            {
                                value15 = product19 * ratio5;
                            }

                            factor = saturate(1.0 - abs(value15 - 1.0) * g_sharpness);
                            value10 = saturate(1.0 - abs(value14 - 1.0) * g_sharpness);
                        }
                    }
                }
            }

            if (DepthMode != 1 && DepthMode != 3
                && (BilateralFilterConsiderSurfacePlane && MaskEnabled || !BilateralFilterConsiderSurfacePlane
                && (DepthMode == 0 || DepthMode == 4 && !MaskEnabled) || !BilateralFilterLowQuality))
            {
                srcMapZ = srcMapSample2.z;
            }
        }

        float srcMapZ1;

        if (!BilateralFilterConsiderSurfacePlane && BilateralFilterLowQuality && DepthMode == 4 && MaskEnabled
            || !UseBilateralFilter)
        {
            srcMapZ = srcMapSample3.z;
        }
        else if (BilateralFilterLowQuality && DepthMode != 1 && DepthMode != 3
            && (BilateralFilterConsiderSurfacePlane && !MaskEnabled || !BilateralFilterConsiderSurfacePlane
            && DepthMode == 2))
        {
            srcMapZ = srcMapSample1.z;
        }
        else if (!BilateralFilterConsiderSurfacePlane
            && (DepthMode == 0 || DepthMode == 2 && !AlphaBlendingEnabled || DepthMode == 4))
        {
            srcMapZ1 = srcMapSample3.z;
        }

        if (BilateralFilterLowQuality && DepthMode != 1 && DepthMode != 3
            && (BilateralFilterConsiderSurfacePlane && !MaskEnabled || !BilateralFilterConsiderSurfacePlane
            && (DepthMode == 2 || DepthMode == 4 && MaskEnabled)) || !UseBilateralFilter)
        {
            srcMapZ1 = srcMapSample2.z;
        }
        else if (DepthMode != 1 && DepthMode != 3
            && (BilateralFilterConsiderSurfacePlane || AlphaBlendingEnabled && DepthMode == 2))
        {
            srcMapZ1 = srcMapSample1.z;
        }

        bool condition3;
        float product20, srcMapW, product29, factor3, value25;

        if (UseBilateralFilter)
        {
            float product15, product21, value20, product26, product30;

            if (DepthMode == 0)
            {
                float product13, product14;

                if (BilateralFilterConsiderSurfacePlane)
                {
                    product13 = product2 * 0.026;
                    product14 = product2 * 2.0;
                }

                if (BilateralFilterConsiderSurfacePlane || !BilateralFilterLowQuality)
                {
                    product15 = srcMapSample1.y * srcMapSample1.y;

                    if (!BilateralFilterLowQuality)
                    {
                        product30 = srcMapSample4.y * srcMapSample4.y;
                    }
                }

                product21 = srcMapSample2.y * srcMapSample2.y;

                if (BilateralFilterConsiderSurfacePlane)
                {
                    float value12;

                    if (BilateralFilterLowQuality || MaskEnabled)
                    {
                        value12 = product21;
                    }
                    else
                    {
                        value12 = product15;
                    }

                    float value13;

                    if (BilateralFilterLowQuality || MaskEnabled)
                    {
                        value13 = product15;
                    }
                    else
                    {
                        value13 = product21;
                    }

                    bool condition = abs(product14 - (value12 + value13)) < product13;
                    bool condition5;

                    if (!BilateralFilterLowQuality)
                    {
                        condition5 = abs(product14 - (product30 + product25)) < product13;
                    }
                    else
                    {
                        condition5 = condition;
                    }

                    if (condition5)
                    {
                        if (!BilateralFilterLowQuality)
                        {
                            factor1 = 1.0;
                        }
                        else
                        {
                            value10 = 1.0;
                        }

                        if (!BilateralFilterLowQuality)
                        {
                            factor2 = 1.0;
                        }
                        else
                        {
                            factor = 1.0;
                        }
                    }
                    else
                    {
                        float ratio10;

                        if (BilateralFilterLowQuality)
                        {
                            ratio10 = 1.0 / product2;
                        }
                        else
                        {
                            factor1 = saturate(1.0 - abs(product25 * ratio3 - 1.0) * g_sharpness);
                        }

                        if (BilateralFilterLowQuality)
                        {
                            value10 = saturate(1.0 - abs(product15 * ratio10 - 1.0) * g_sharpness);
                        }
                        else
                        {
                            factor2 = saturate(1.0 - abs(product30 * ratio3 - 1.0) * g_sharpness);
                        }

                        if (BilateralFilterLowQuality)
                        {
                            factor = saturate(1.0 - abs(product21 * ratio10 - 1.0) * g_sharpness);
                        }
                    }

                    if (!BilateralFilterLowQuality)
                    {
                        if (condition)
                        {
                            factor = 1.0;
                            value10 = 1.0;
                        }
                        else
                        {
                            factor = saturate(1.0 - abs(product21 * ratio3 - 1.0) * g_sharpness);
                            value10 = saturate(1.0 - abs(product15 * ratio3 - 1.0) * g_sharpness);
                        }
                    }
                }
            }
            else if (DepthMode == 1)
            {
                float product11, product12;

                if (BilateralFilterConsiderSurfacePlane)
                {
                    product11 = product1 * 0.026;
                    product12 = product1 * 2.0;
                }

                product20 = srcMapSample2.z * srcMapSample2.z;

                if (!BilateralFilterLowQuality)
                {
                    product26 = srcMapSample4.z * srcMapSample4.z;
                }

                if (BilateralFilterConsiderSurfacePlane || !BilateralFilterLowQuality)
                {
                    product29 = srcMapSample1.z * srcMapSample1.z;

                    if (BilateralFilterConsiderSurfacePlane)
                    {
                        float value22;

                        if (BilateralFilterLowQuality || MaskEnabled)
                        {
                            value22 = product20;
                        }
                        else
                        {
                            value22 = product29;
                        }

                        float value23;

                        if (BilateralFilterLowQuality || MaskEnabled)
                        {
                            value23 = product29;
                        }
                        else
                        {
                            value23 = product20;
                        }

                        condition3 = abs(product12 - (value22 + value23)) < product11;

                        bool condition4;

                        if (BilateralFilterLowQuality)
                        {
                            condition4 = condition3;
                        }
                        else
                        {
                            condition4 = abs(product12 - (product26 + product24)) < product11;
                        }

                        if (condition4)
                        {
                            if (!BilateralFilterLowQuality)
                            {
                                factor1 = 1.0;
                            }
                            else
                            {
                                value10 = 1.0;
                            }

                            if (!BilateralFilterLowQuality)
                            {
                                factor2 = 1.0;
                            }
                            else
                            {
                                factor = 1.0;
                            }
                        }
                        else
                        {
                            float ratio9;

                            if (BilateralFilterLowQuality)
                            {
                                ratio9 = 1.0 / product1;
                            }
                            else
                            {
                                factor1 = saturate(1.0 - abs(product24 * ratio2 - 1.0) * g_sharpness);
                            }

                            if (BilateralFilterLowQuality)
                            {
                                value10 = saturate(1.0 - abs(product29 * ratio9 - 1.0) * g_sharpness);
                            }
                            else
                            {
                                factor2 = saturate(1.0 - abs(product26 * ratio2 - 1.0) * g_sharpness);
                            }

                            if (BilateralFilterLowQuality)
                            {
                                factor = saturate(1.0 - abs(product20 * ratio9 - 1.0) * g_sharpness);
                            }
                        }

                        if (!BilateralFilterLowQuality && !MaskEnabled)
                        {
                            if (condition3)
                            {
                                value10 = 1.0;
                                factor = 1.0;
                            }
                            else
                            {
                                value10 = saturate(1.0 - abs(product29 * ratio2 - 1.0) * g_sharpness);
                                factor = saturate(1.0 - abs(product20 * ratio2 - 1.0) * g_sharpness);
                            }
                        }
                    }
                }
            }
            else if (!BilateralFilterConsiderSurfacePlane)
            {
                if (DepthMode == 2)
                {
                    value20 = product18 * ratio4 * 0.25;
                }
                else if (DepthMode == 3)
                {
                    value20 = dotProduct2 * ratio1;
                }
                else
                {
                    value20 = hierarchicalZMapSample1.x * ratio;
                }
            }

            if (!BilateralFilterConsiderSurfacePlane)
            {
                if (DepthMode == 0)
                {
                    value20 = product21 * ratio3;
                }
                else if (DepthMode == 1)
                {
                    value20 = product20 * ratio2;
                }

                factor = saturate(1.0 - abs(value20 - 1.0) * g_sharpness);

                float value21;

                if (!BilateralFilterLowQuality && DepthMode == 2)
                {
                    value21 = product22 * ratio4 * 0.25;
                }
                else if (DepthMode == 3 && (!AlphaBlendingEnabled && MaskEnabled || !BilateralFilterLowQuality))
                {
                    value21 = dotProduct3 * ratio1;
                }
                else if (DepthMode == 4)
                {
                    value21 = hierarchicalZMapSample2.x * ratio;
                }
                else if (DepthMode == 0)
                {
                    value21 = product25 * ratio3;
                }
                else if (DepthMode == 1)
                {
                    value21 = product24 * ratio2;
                }

                float value24;

                if (DepthMode != 2 && (!AlphaBlendingEnabled && MaskEnabled || DepthMode != 3)
                    || !BilateralFilterLowQuality)
                {
                    factor3 = saturate(1.0 - abs(value21 - 1.0) * g_sharpness);

                    if (!BilateralFilterLowQuality)
                    {
                        float value33;

                        if (DepthMode == 0)
                        {
                            value33 = product15 * ratio3;
                        }
                        else if (DepthMode == 1)
                        {
                            value33 = product29 * ratio2;
                        }
                        else if (DepthMode == 2)
                        {
                            value33 = product27 * ratio4 * 0.25;
                        }
                        else if (DepthMode == 3)
                        {
                            value33 = dotProduct4 * ratio1;
                        }
                        else
                        {
                            value33 = hierarchicalZMapSample4.x * ratio;
                        }

                        factor1 = saturate(1.0 - abs(value33 - 1.0) * g_sharpness);

                        if (DepthMode == 0)
                        {
                            value24 = product30 * ratio3;
                        }
                        else if (DepthMode == 1)
                        {
                            value24 = product26 * ratio2;
                        }
                    }
                }

                if (DepthMode == 2)
                {
                    value24 = product16 * ratio4 * 0.25;
                }
                else if (DepthMode == 3 && (AlphaBlendingEnabled || !BilateralFilterLowQuality || !MaskEnabled))
                {
                    value24 = dotProduct1 * ratio1;
                }
                else if (!BilateralFilterLowQuality && DepthMode == 4)
                {
                    value24 = hierarchicalZMapSample3.x * ratio;
                }

                if (DepthMode == 2 || DepthMode == 3 && (AlphaBlendingEnabled || !MaskEnabled)
                    || !BilateralFilterLowQuality)
                {
                    factor2 = saturate(1.0 - abs(value24 - 1.0) * g_sharpness);
                }

                if (DepthMode >= 2 || !MaskEnabled)
                {
                    value25 = factor;
                }
                else
                {
                    value25 = factor3;
                }
            }

            if (!AlphaBlendingEnabled && DepthMode != 2 && DepthMode != 3
                && (BilateralFilterConsiderSurfacePlane || !MaskEnabled))
            {
                srcMapW = srcMapSample2.w;
            }
        }

        float srcMapW1, srcMapW2;

        if (!AlphaBlendingEnabled)
        {
            if (!BilateralFilterConsiderSurfacePlane && (DepthMode == 0 || DepthMode == 1 || DepthMode == 4)
                && MaskEnabled || !UseBilateralFilter)
            {
                srcMapW = srcMapSample3.w;
            }
            else if (DepthMode != 2 && DepthMode != 3
                && (!BilateralFilterConsiderSurfacePlane || !BilateralFilterLowQuality))
            {
                srcMapW1 = srcMapSample3.w;
            }

            if (!BilateralFilterConsiderSurfacePlane && (DepthMode == 0 || DepthMode == 1 || DepthMode == 4)
                && MaskEnabled || !UseBilateralFilter)
            {
                srcMapW1 = srcMapSample2.w;
            }

            if (!BilateralFilterConsiderSurfacePlane && BilateralFilterLowQuality
                && (DepthMode == 0 || DepthMode == 1 || DepthMode == 4) || !UseBilateralFilter)
            {
                srcMapW2 = srcMapSample1.w;
            }
            else if (BilateralFilterLowQuality && (DepthMode == 0 || DepthMode == 1 || DepthMode == 4))
            {
                srcMapW2 = srcMapSample3.w;
            }
        }

        float product39, value27, product31, product33, product32, product40, value38, sum5;

        if (UseBilateralFilter)
        {
            if (BilateralFilterConsiderSurfacePlane)
            {
                if (DepthMode == 3)
                {
                    if (!BilateralFilterLowQuality)
                    {
                        condition2 = abs(product8 - (dotProduct4 + dotProduct3)) < product7;
                    }

                    if (!BilateralFilterLowQuality || MaskEnabled)
                    {
                        if (condition2)
                        {
                            if (!BilateralFilterLowQuality)
                            {
                                factor1 = 1.0;
                            }
                            else
                            {
                                factor = 1.0;
                            }

                            if (!BilateralFilterLowQuality)
                            {
                                factor2 = 1.0;
                            }
                            else
                            {
                                value10 = 1.0;
                            }
                        }
                        else
                        {
                            float ratio7;

                            if (BilateralFilterLowQuality)
                            {
                                ratio7 = 1.0 / dotProduct;
                            }
                            else
                            {
                                factor1 = saturate(1.0 - abs(dotProduct3 * ratio1 - 1.0) * g_sharpness);
                            }

                            if (BilateralFilterLowQuality)
                            {
                                factor = saturate(1.0 - abs(dotProduct2 * ratio7 - 1.0) * g_sharpness);
                            }
                            else
                            {
                                factor2 = saturate(1.0 - abs(dotProduct4 * ratio1 - 1.0) * g_sharpness);
                            }

                            if (BilateralFilterLowQuality)
                            {
                                value10 = saturate(1.0 - abs(dotProduct1 * ratio7 - 1.0) * g_sharpness);
                            }
                        }
                    }
                }
                else if (DepthMode == 2)
                {
                    if (!BilateralFilterLowQuality)
                    {
                        condition1 = abs(product10 - (product22 * 0.25 + product28)) < product9;
                    }

                    if (!BilateralFilterLowQuality || MaskEnabled)
                    {
                        if (condition1)
                        {
                            if (!BilateralFilterLowQuality)
                            {
                                factor1 = 1.0;
                            }
                            else
                            {
                                value10 = 1.0;
                            }

                            if (!BilateralFilterLowQuality)
                            {
                                factor2 = 1.0;
                            }
                            else
                            {
                                factor = 1.0;
                            }
                        }
                        else
                        {
                            float ratio8;

                            if (BilateralFilterLowQuality)
                            {
                                ratio8 = 1.0 / (product * 0.25);
                            }
                            else
                            {
                                factor1 = saturate(1.0 - abs(product23 * ratio4 - 1.0) * g_sharpness);
                            }

                            if (BilateralFilterLowQuality)
                            {
                                value10 = saturate(1.0 - abs(product17 * ratio8 - 1.0) * g_sharpness);
                            }
                            else
                            {
                                factor2 = saturate(1.0 - abs(product28 * ratio4 - 1.0) * g_sharpness);
                            }

                            if (BilateralFilterLowQuality)
                            {
                                factor = saturate(1.0 - abs(product19 * ratio8 - 1.0) * g_sharpness);
                            }
                        }
                    }
                }
                else if (!BilateralFilterLowQuality && DepthMode == 1 && MaskEnabled)
                {
                    if (condition3)
                    {
                        value10 = 1.0;
                        factor = 1.0;
                    }
                    else
                    {
                        value10 = saturate(1.0 - abs(product29 * ratio2 - 1.0) * g_sharpness);
                        factor = saturate(1.0 - abs(product20 * ratio2 - 1.0) * g_sharpness);
                    }
                }
            }
            else if (BilateralFilterLowQuality
                && (DepthMode == 2 || DepthMode == 3 && (AlphaBlendingEnabled || !MaskEnabled)) || AlphaBlendingEnabled
                && DepthMode == 2)
            {
                value10 = factor2;
            }
            else
            {
                value10 = factor3;
            }

            product31 = value10 * 0.31621623;
            product33 = factor * 0.31621623;

            if (!BilateralFilterLowQuality)
            {
                if (AlphaBlendingEnabled && !BilateralFilterConsiderSurfacePlane && DepthMode == 2)
                {
                    factor2 = factor3;
                }

                product32 = factor2 * 0.07027027;
                product39 = factor1 * 0.07027027;
                value38 = factor2 + factor1;
            }

            float value36;

            if (!BilateralFilterConsiderSurfacePlane && (DepthMode >= 2 || !MaskEnabled))
            {
                factor = value10;
            }
            else if (BilateralFilterConsiderSurfacePlane)
            {
                value36 = factor + value10;
            }

            if (!BilateralFilterConsiderSurfacePlane)
            {
                value36 = factor + value25;
            }

            sum5 = 0.85945946 - value36 * 0.31621623;

            if (!AlphaBlendingEnabled)
            {
                float value34;

                if (BilateralFilterConsiderSurfacePlane && (DepthMode == 0 || DepthMode == 1 || DepthMode == 4))
                {
                    value34 = product31;
                }
                else if (!BilateralFilterConsiderSurfacePlane)
                {
                    if (!BilateralFilterLowQuality)
                    {
                        if (DepthMode <= 1)
                        {
                            value34 = product39;
                        }
                        else if (DepthMode == 4)
                        {
                            value34 = product32;
                        }
                    }
                }

                if (DepthMode != 2 && DepthMode != 3
                    && (BilateralFilterConsiderSurfacePlane || !BilateralFilterLowQuality))
                {
                    product40 = value34 * srcMapSample1.w;
                }

                if (DepthMode != 2 && DepthMode != 3
                    && (BilateralFilterConsiderSurfacePlane || DepthMode == 4 && MaskEnabled || DepthMode != 4
                    && !MaskEnabled))
                {
                    value27 = product33;
                }
                else if (DepthMode == 0 || DepthMode == 1 || DepthMode == 4)
                {
                    value27 = product31;
                }
            }
        }
        else if (!AlphaBlendingEnabled)
        {
            value27 = 0.31621623;
        }

        float product34;

        if (!AlphaBlendingEnabled && (DepthMode == 0 || DepthMode == 1 || DepthMode == 4 || !UseBilateralFilter))
        {
            product34 = value27 * srcMapW;
        }

        float value26;

        if (UseBilateralFilter)
        {
            if (DepthMode != 1 && DepthMode != 3
                && (BilateralFilterLowQuality
                && (MaskEnabled && (BilateralFilterConsiderSurfacePlane || DepthMode != 2)
                || !BilateralFilterConsiderSurfacePlane && DepthMode == 0) || !BilateralFilterLowQuality
                && (BilateralFilterConsiderSurfacePlane || DepthMode != 4)))
            {
                value26 = product33;
            }
            else if (DepthMode != 1 && (!BilateralFilterConsiderSurfacePlane && MaskEnabled
                && (!AlphaBlendingEnabled || !BilateralFilterLowQuality) || DepthMode != 3))
            {
                value26 = product31;
            }
        }
        else
        {
            value26 = 0.31621623;
        }

        float value28;

        if (UseBilateralFilter && (BilateralFilterConsiderSurfacePlane || MaskEnabled
            && (BilateralFilterLowQuality && (AlphaBlendingEnabled || DepthMode != 3) || DepthMode <= 2)
            || !MaskEnabled && DepthMode != 4))
        {
            value28 = product33;
        }
        else
        {
            value28 = value26;
        }

        float value30;

        if (UseBilateralFilter)
        {
            if (BilateralFilterConsiderSurfacePlane || MaskEnabled
                && (BilateralFilterLowQuality && (AlphaBlendingEnabled || DepthMode != 3) || DepthMode <= 2)
                || !MaskEnabled && DepthMode != 4)
            {
                value30 = product31;
            }
            else
            {
                value30 = product33;
            }
        }
        else
        {
            value30 = 0.31621623;
        }

        float product35 = value28 * srcMapX;
        float product37 = srcMapX1 * value30;
        float value31;

        if (BilateralFilterLowQuality && UseBilateralFilter
            && (BilateralFilterConsiderSurfacePlane || MaskEnabled
            && (DepthMode == 2 || AlphaBlendingEnabled && DepthMode == 3) || !MaskEnabled && DepthMode <= 1))
        {
            value31 = product37;
        }
        else
        {
            value31 = product35;
            product35 = product37;
        }

        float value35;

        if (BilateralFilterLowQuality || !UseBilateralFilter)
        {
            value35 = 0.07027027;
        }
        else if (BilateralFilterConsiderSurfacePlane || DepthMode <= 1)
        {
            value35 = product39;
        }
        else
        {
            value35 = product32;
        }

        if (BilateralFilterLowQuality || !UseBilateralFilter)
        {
            product32 = 0.07027027;
        }
        else
        {
            if (!BilateralFilterConsiderSurfacePlane && DepthMode >= 2)
            {
                product32 = product39;
            }

            sum5 = sum5 - value38 * 0.07027027 + 0.14054054;
        }

        if (!UseBilateralFilter)
        {
            sum5 = 0.22702701;
        }

        output.sv_target0.x = srcMapSample.x * sum5
            + (srcMapSample4.x * product32 + (srcMapX2 * value35 + (value31 + product35)));

        float value29;

        if (UseBilateralFilter)
        {
            if (DepthMode != 0 && (MaskEnabled
                && (BilateralFilterLowQuality
                && (BilateralFilterConsiderSurfacePlane || DepthMode != 2 && (AlphaBlendingEnabled || DepthMode != 3))
                || !BilateralFilterLowQuality && !BilateralFilterConsiderSurfacePlane && DepthMode >= 3)
                || !MaskEnabled && (BilateralFilterConsiderSurfacePlane || DepthMode != 4)))
            {
                value29 = product33;
            }
            else if (DepthMode != 0)
            {
                value29 = product31;
            }
        }
        else
        {
            value29 = 0.31621623;
        }

        float value32, product36;

        if (DepthMode != 0 || !UseBilateralFilter)
        {
            product36 = value29 * srcMapY;

            if (UseBilateralFilter && (MaskEnabled
                && (BilateralFilterLowQuality && !BilateralFilterConsiderSurfacePlane
                && (DepthMode == 2 || !AlphaBlendingEnabled && DepthMode == 3) || !BilateralFilterLowQuality
                && (BilateralFilterConsiderSurfacePlane || DepthMode <= 2)) || !MaskEnabled
                && !BilateralFilterConsiderSurfacePlane && DepthMode == 4))
            {
                product31 = product33;
            }
            else if (!UseBilateralFilter)
            {
                product31 = 0.31621623;
            }

            float product38 = srcMapY1 * product31;

            if (BilateralFilterLowQuality && UseBilateralFilter
                && (BilateralFilterConsiderSurfacePlane || DepthMode == 1 || MaskEnabled
                && (!AlphaBlendingEnabled || DepthMode != 3)))
            {
                value32 = product38;
            }
            else
            {
                value32 = product36;
                product36 = product38;
            }
        }

        if (UseBilateralFilter)
        {
            if (DepthMode != 1 && DepthMode != 3
                && (BilateralFilterConsiderSurfacePlane && BilateralFilterLowQuality && !MaskEnabled
                || !BilateralFilterConsiderSurfacePlane
                && (DepthMode == 4 && (!BilateralFilterLowQuality || !MaskEnabled) || BilateralFilterLowQuality
                && DepthMode == 2)))
            {
                value30 = product33;
            }
            else if (!AlphaBlendingEnabled && BilateralFilterConsiderSurfacePlane && !BilateralFilterLowQuality
                && (DepthMode == 0 || DepthMode == 1 || DepthMode == 4))
            {
                product33 = product39;
            }
        }

        float srcMapW3;

        if (!AlphaBlendingEnabled)
        {
            if (!BilateralFilterConsiderSurfacePlane
                && (DepthMode == 4 && MaskEnabled || DepthMode <= 1 && !MaskEnabled) || !UseBilateralFilter)
            {
                product33 = product31;
            }

            float value37, product41;

            if (DepthMode != 2 && DepthMode != 3
                && (!BilateralFilterConsiderSurfacePlane || !BilateralFilterLowQuality) || !UseBilateralFilter)
            {
                product41 = srcMapW1 * product33;

                if (!BilateralFilterConsiderSurfacePlane && MaskEnabled && UseBilateralFilter)
                {
                    value37 = product41;
                }
            }

            if (BilateralFilterConsiderSurfacePlane && DepthMode != 2 && DepthMode != 3 && UseBilateralFilter
                && (BilateralFilterLowQuality || MaskEnabled))
            {
                value37 = product40;
            }
            else if ((DepthMode == 0 || DepthMode == 1 || DepthMode == 4) && !MaskEnabled || !UseBilateralFilter)
            {
                value37 = product34;

                if (!BilateralFilterConsiderSurfacePlane || !UseBilateralFilter)
                {
                    product34 = product41;
                }
                else
                {
                    product34 = product40;
                }
            }

            if (BilateralFilterLowQuality && (DepthMode == 0 || DepthMode == 1 || DepthMode == 4)
                || !UseBilateralFilter)
            {
                product41 = srcMapW2 * 0.07027027;
            }
            else if (!BilateralFilterConsiderSurfacePlane && (DepthMode == 0 || DepthMode == 1 || DepthMode == 4))
            {
                product41 = product40;
            }

            if (DepthMode == 0 || DepthMode == 1 || DepthMode == 4 || !UseBilateralFilter)
            {
                srcMapW3 = srcMapSample.w * sum5 + (srcMapSample4.w * product32 + (product41 + (value37 + product34)));
            }
        }
        else if (MaskEnabled)
        {
            srcMapW3 = g_alpha;
        }

        if (!AlphaBlendingEnabled && (DepthMode == 2 || DepthMode == 3) && MaskEnabled && UseBilateralFilter)
        {
            srcMapW3 = srcMapSample.w;
        }

        if (DepthMode != 0 || !UseBilateralFilter)
        {
            output.sv_target0.y = srcMapSample.y * sum5
                + (srcMapSample4.y * product32 + (srcMapY2 * value35 + (value32 + product36)));
        }
        else
        {
            output.sv_target0.y = srcMapSample.y;
        }

        if (DepthMode == 0 || DepthMode == 2 || DepthMode == 4 || !UseBilateralFilter)
        {
            output.sv_target0.z = srcMapSample.z * sum5
                + (srcMapSample4.z * product32 + (srcMapZ2 * value35 + (srcMapZ1 * value30 + value26 * srcMapZ)));
        }
        else
        {
            output.sv_target0.z = srcMapSample.z;
        }

        if (MaskEnabled)
        {
            output.sv_target0.w = (1.0
                - tex2Dlod(g_blendMaskSmlSampler,
                float4(float2(input.texcoord1.x, input.texcoord1.y * g_maskAspectRatio + (1.0 - g_maskAspectRatio)
                * 0.5), 0.0, 0.0)).x) * srcMapW3;
        }
        else if (AlphaBlendingEnabled)
        {
            output.sv_target0.w = g_alpha;
        }
        else if (DepthMode == 0 || DepthMode == 1 || DepthMode == 4 || !UseBilateralFilter)
        {
            output.sv_target0.w = srcMapW3;
        }
        else
        {
            output.sv_target0.w = srcMapSample.w;
        }
    }

    return output;
}

technique HORIZONTAL_PASS
{
    pass Main
    {
        RenderState = RenderState
        {
            BlendEnable = (g_maskEnabled) ? true : (g_alphaBlendingEnabled) ? true : false;
            SrcBlend = SRC_ALPHA;
            DestBlend = INV_SRC_ALPHA;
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
            StencilFunc = (g_processOnlyOpaque) ? NOTEQUAL : DISABLE;
            StencilFail = KEEP;
            StencilDepthFail = KEEP;
            StencilPass = KEEP;
            StencilRef = 0;
            StencilMask = 240;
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
        PixelShader = compile ps_4_0 fxo_entry1(g_alphaBlendingEnabled, g_bilateralFilterConsiderSurfacePlane, g_depthMode, g_maskEnabled, g_useBilateralFilter, g_useMaskRT);
    }
}

technique PREPARE_BILATERAL_BLUR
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
            ColorWriteMask0 = (g_depthMode == 0) ? GREEN : (g_depthMode == 1) ? BLUE : (g_depthMode == 2) ? ALPHA : (g_depthMode == 3) ? BLUE | ALPHA : NONE;
            ColorWriteMask1 = NONE;
            ColorWriteMask2 = NONE;
            ColorWriteMask3 = NONE;
            ColorWriteMask4 = NONE;
            MultisampleEnable = false;
            AlphaToCoverage = false;
        };
        VertexShader = compile vs_4_0 fxo_entry0();
        PixelShader = compile ps_4_0 fxo_entry2(g_depthMode);
    }
}

technique VERTICAL_PASS
{
    pass Main
    {
        RenderState = RenderState
        {
            BlendEnable = (g_maskEnabled) ? true : (g_alphaBlendingEnabled) ? true : false;
            SrcBlend = SRC_ALPHA;
            DestBlend = INV_SRC_ALPHA;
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
            StencilFunc = (g_processOnlyOpaque) ? NOTEQUAL : DISABLE;
            StencilFail = KEEP;
            StencilDepthFail = KEEP;
            StencilPass = KEEP;
            StencilRef = 0;
            StencilMask = 240;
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
        PixelShader = compile ps_4_0 fxo_entry3(g_alphaBlendingEnabled, g_bilateralFilterConsiderSurfacePlane, g_bilateralFilterLowQuality, g_depthMode, g_maskEnabled, g_useBilateralFilter, g_useMaskRT);
    }
}

