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
float4 g_maskTextureDRRParams;
float4 g_halfResTextureDRRParams;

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
selection int g_usageMask = 0 : [0, 1, 2, 3];
selection bool g_writeDepth = false : [true, false];
selection bool g_useBilinearWeights = true : [true, false];
selection bool g_useBilateralUpscale = true : [true, false];
selection bool g_processOnlyOpaque = true : [true, false];
selection bool g_useMaskRT = false : [true, false];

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
Texture2D g_halfResTexture;

sampler g_halfResTexturePOINTSampler = sampler_state
{
    Texture = g_halfResTexture;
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

sampler g_halfResTextureLINEARSampler = sampler_state
{
    Texture = g_halfResTexture;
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

static const float4 fxo_table1_0[4] = {
    float4(0.5625, 0.1875, 0.1875, 0.0625), float4(0.1875, 0.5625, 0.0625, 0.1875),
    float4(0.1875, 0.0625, 0.5625, 0.1875), float4(0.0625, 0.1875, 0.1875, 0.5625)
};

PS_OUTPUT fxo_entry1(VS_OUTPUT input, uniform int UsageMask, uniform bool UseBilateralUpscale,
    uniform bool UseBilinearWeights, uniform bool UseMaskRT, uniform bool WriteDepth)
{
    PS_OUTPUT output;

    if (UseMaskRT)
    {
        if (tex2Dlod(g_maskTextureLINEARSampler,
            float4(min(1.0 - g_maskTextureDRRParams.zw, input.texcoord1) * g_maskTextureDRRParams.xy, 0.0, 0.0)).w
            - 0.01 < 0.0)
        {
            discard;
        }
    }

    float4 tableValue;

    if (UseBilateralUpscale && UseBilinearWeights)
    {
        float2 value = frac((input.texcoord1 * g_screen.xy + 1.0) * 0.5);
        float2 value1 = floor(value * 2.0);

        tableValue = fxo_table1_0[int(value1.y * 2.0 + value1.x)];
    }

    float ratio, dotProduct, ratio4, ratio1, ratio2, ratio3;
    float4 hierarchicalZMapSample, halfResTextureSample1, halfResTextureSample2, halfResTextureSample3,
        halfResTextureSample4;

    if (UseBilateralUpscale || WriteDepth)
    {
        hierarchicalZMapSample = tex2Dlod(g_hierarchicalZMapSampler,
            float4(saturate(input.texcoord1) * g_DRRParams.xy, 0.0, 0.0));

        if (UseBilateralUpscale)
        {
            float2 factor = saturate(input.texcoord1 - g_screen.zw * 1.0);
            float2 factor1 = saturate(g_screen.zw + input.texcoord1);
            float2 product = factor * g_DRRParams.xy;
            float2 product2 = factor * g_halfResTextureDRRParams.xy;
            float2 product1 = factor1 * g_DRRParams.xy;
            float2 product3 = factor1 * g_halfResTextureDRRParams.xy;

            ratio = 1.0 / (abs(abs(hierarchicalZMapSample.x)
                - abs(tex2Dlod(g_hierarchicalZMapSampler, float4(product, 0.0, 1.0)).x)) + 1e-07);
            ratio1 = 1.0 / (abs(abs(hierarchicalZMapSample.x)
                - abs(tex2Dlod(g_hierarchicalZMapSampler, float4(float2(product1.x, product.y), 0.0, 1.0)).x)) + 1e-07);
            ratio2 = 1.0 / (abs(abs(hierarchicalZMapSample.x)
                - abs(tex2Dlod(g_hierarchicalZMapSampler, float4(float2(product.x, product1.y), 0.0, 1.0)).x)) + 1e-07);
            ratio3 = 1.0 / (abs(abs(hierarchicalZMapSample.x)
                - abs(tex2Dlod(g_hierarchicalZMapSampler, float4(product1, 0.0, 1.0)).x)) + 1e-07);

            if (UseBilinearWeights)
            {
                ratio *= tableValue.x;
                ratio1 *= tableValue.y;
                ratio2 *= tableValue.z;
                ratio3 *= tableValue.w;
            }

            halfResTextureSample1 = tex2Dlod(g_halfResTexturePOINTSampler, float4(product2, 0.0, 0.0));
            halfResTextureSample2 = tex2Dlod(g_halfResTexturePOINTSampler,
                float4(float2(product3.x, product2.y), 0.0, 0.0));
            halfResTextureSample3 = tex2Dlod(g_halfResTexturePOINTSampler,
                float4(float2(product2.x, product3.y), 0.0, 0.0));
            halfResTextureSample4 = tex2Dlod(g_halfResTexturePOINTSampler, float4(product3, 0.0, 0.0));
            dotProduct = dot(float4(ratio, ratio1, ratio2, ratio3), float4(1.0, 1.0, 1.0, 1.0));

            float value2;

            if (UsageMask == 1 || UsageMask == 2 && !WriteDepth)
            {
                value2 = 0.0;
            }
            else if (UsageMask == 3 && !WriteDepth)
            {
                value2 = dot(float4(ratio * halfResTextureSample1.w, ratio1 * halfResTextureSample2.w, ratio2
                    * halfResTextureSample3.w, ratio3 * halfResTextureSample4.w), float4(1.0, 1.0, 1.0, 1.0));
            }

            if (UsageMask == 1 || UsageMask >= 2 && !WriteDepth)
            {
                ratio4 = value2 / dotProduct;
            }
        }
    }

    float4 halfResTextureSample;

    if (!UseBilateralUpscale)
    {
        halfResTextureSample = tex2Dlod(g_halfResTextureLINEARSampler,
            float4(min(1.0 - g_halfResTextureDRRParams.zw, input.texcoord1) * g_halfResTextureDRRParams.xy, 0.0, 0.0));
        output.sv_target0.x = halfResTextureSample.x;
    }
    else
    {
        output.sv_target0.x = dot(float4(ratio * halfResTextureSample1.x, ratio1 * halfResTextureSample2.x, ratio2
            * halfResTextureSample3.x, ratio3 * halfResTextureSample4.x), float4(1.0, 1.0, 1.0, 1.0)) / dotProduct;

        if (UsageMask == 0)
        {
            output.sv_target0.y = 0.0;
        }
        else
        {
            output.sv_target0.y = dot(float4(ratio * halfResTextureSample1.y, ratio1 * halfResTextureSample2.y, ratio2
                * halfResTextureSample3.y, ratio3 * halfResTextureSample4.y), float4(1.0, 1.0, 1.0, 1.0)) / dotProduct;
        }
    }

    if (!UseBilateralUpscale)
    {
        output.sv_target0.y = halfResTextureSample.y;
        output.sv_target0.z = halfResTextureSample.z;
    }
    else if (UsageMask == 0)
    {
        output.sv_target0.z = 0.0;
    }
    else if (UsageMask >= 2)
    {
        output.sv_target0.z = dot(float4(ratio * halfResTextureSample1.z, ratio1 * halfResTextureSample2.z, ratio2
            * halfResTextureSample3.z, ratio3 * halfResTextureSample4.z), float4(1.0, 1.0, 1.0, 1.0)) / dotProduct;
    }
    else
    {
        output.sv_target0.z = ratio4;
    }

    if (WriteDepth)
    {
        output.sv_target0.w = 1.0 / rsqrt(min(abs(hierarchicalZMapSample.x) * 4.0, 1.0));
    }
    else if (UseBilateralUpscale)
    {
        if (UsageMask == 0)
        {
            output.sv_target0.w = 0.0;
        }
        else
        {
            output.sv_target0.w = ratio4;
        }
    }
    else
    {
        output.sv_target0.w = halfResTextureSample.w;
    }

    return output;
}

technique BILATERAL_UPSCALE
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
        PixelShader = compile ps_4_0 fxo_entry1(g_usageMask, g_useBilateralUpscale, g_useBilinearWeights, g_useMaskRT, g_writeDepth);
    }
}

