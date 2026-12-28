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
float4 g_srcMapDRRParams;
float4 g_prevMipMapDRRParams;
float4 g_paramsPS;
float4 g_halfPixelSize;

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
selection bool g_useAdvancedFiltering = true : [true, false];
selection bool g_isBrightPass = true : [true, false];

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
Texture2D g_srcMap;
Texture2D g_prevMipMap;
Texture2D g_avgLumMap;

sampler g_avgLumMapSampler = sampler_state
{
    Texture = g_avgLumMap;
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

sampler g_prevMipMapLINEARSampler = sampler_state
{
    Texture = g_prevMipMap;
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

PS_OUTPUT fxo_entry1(VS_OUTPUT input, uniform bool IsBrightPass, uniform bool UseAdvancedFiltering)
{
    PS_OUTPUT output;
    float2 sum = 1.0 - g_srcMapDRRParams.zw;
    float2 product = min(sum, input.texcoord1) * g_srcMapDRRParams.xy;
    float4 srcMapSample = tex2Dlod(g_srcMapLINEARSampler, float4(product, 0.0, 0.0));
    float srcMapW;
    float3 sum1, sum3;
    float4 srcMapSample6, srcMapSample9, srcMapSample10, srcMapSample11, srcMapSample12;

    if (UseAdvancedFiltering)
    {
        float2 ratio = g_halfPixelSize.xy / g_DRRParams.xy;
        float2 product1 = min(sum, input.texcoord1 - ratio) * g_srcMapDRRParams.xy;
        float4 srcMapSample1 = tex2Dlod(g_srcMapLINEARSampler, float4(product1, 0.0, 0.0));
        float2 product2 = min(sum, ratio + input.texcoord1) * g_srcMapDRRParams.xy;
        float4 srcMapSample2 = tex2Dlod(g_srcMapLINEARSampler, float4(product2, 0.0, 0.0));
        float4 srcMapSample3 = tex2Dlod(g_srcMapLINEARSampler, float4(float2(product1.x, product2.y), 0.0, 0.0));
        float4 srcMapSample4 = tex2Dlod(g_srcMapLINEARSampler, float4(float2(product2.x, product1.y), 0.0, 0.0));

        sum1 = srcMapSample2.xyz + (srcMapSample4.xyz + (srcMapSample.xyz + srcMapSample1.xyz + srcMapSample3.xyz));

        float2 product3 = min(sum, ratio * 2.0 + input.texcoord1) * g_srcMapDRRParams.xy;

        srcMapSample6 = tex2Dlod(g_srcMapLINEARSampler, float4(product3, 0.0, 0.0));

        float2 product4 = min(sum, input.texcoord1 - ratio * 2.0) * g_srcMapDRRParams.xy;
        float4 srcMapSample5 = tex2Dlod(g_srcMapLINEARSampler, float4(float2(product3.x, product4.y), 0.0, 0.0));
        float4 srcMapSample7 = tex2Dlod(g_srcMapLINEARSampler, float4(product4, 0.0, 0.0));
        float4 srcMapSample8 = tex2Dlod(g_srcMapLINEARSampler, float4(float2(product4.x, product3.y), 0.0, 0.0));

        sum3 = srcMapSample5.xyz + srcMapSample7.xyz + srcMapSample8.xyz;
        srcMapSample9 = tex2Dlod(g_srcMapLINEARSampler, float4(float2(product.x, product4.y), 0.0, 0.0));
        srcMapSample10 = tex2Dlod(g_srcMapLINEARSampler, float4(float2(product4.x, product.y), 0.0, 0.0));
        srcMapSample11 = tex2Dlod(g_srcMapLINEARSampler, float4(float2(product3.x, product.y), 0.0, 0.0));
        srcMapSample12 = tex2Dlod(g_srcMapLINEARSampler, float4(float2(product.x, product3.y), 0.0, 0.0));

        if (!IsBrightPass)
        {
            float sum2 = srcMapSample2.w + (srcMapSample4.w + (srcMapSample.w + srcMapSample1.w + srcMapSample3.w));
            float sum4 = srcMapSample5.w + srcMapSample7.w + srcMapSample8.w;

            srcMapW = (srcMapSample12.w + (srcMapSample11.w + (srcMapSample10.w + srcMapSample9.w))) * 0.0625
                + (sum2 * 0.125 + (srcMapSample6.w + sum4) * 0.03125);
        }
    }
    else if (!IsBrightPass)
    {
        srcMapW = srcMapSample.w;
    }

    float3 srcMapXyz;

    if (UseAdvancedFiltering)
    {
        srcMapXyz = (srcMapSample12.xyz + (srcMapSample11.xyz + (srcMapSample10.xyz + srcMapSample9.xyz))) * 0.0625
            + (sum1 * 0.125 + (srcMapSample6.xyz + sum3) * 0.03125);
    }
    else
    {
        srcMapXyz = srcMapSample.xyz;
    }

    float3 value = max(srcMapXyz, 0.0);
    float factor;

    if (IsBrightPass)
    {
        factor = saturate((dot(srcMapXyz, float3(0.2125, 0.7154, 0.0721)) - g_paramsPS.z
            * tex2D(g_avgLumMapSampler, float2(0.0, 0.0)).x) * 2.5);
    }
    else
    {
        factor = max(srcMapW, 0.0);
    }

    if (IsBrightPass)
    {
        value *= factor;
    }

    output.sv_target0 = float4(min(value, 65536.0), min(factor, 65536.0));

    return output;
}

PS_OUTPUT fxo_entry2(VS_OUTPUT input)
{
    PS_OUTPUT output;
    float2 value = max(g_paramsPS.xy - 1.0, 1.0);
    float2 ratio = g_halfPixelSize.xy / g_DRRParams.xy;
    float2 sum = input.texcoord1 - ratio * value;
    float2 product = value * ratio;
    float2 sum1 = 1.0 - g_prevMipMapDRRParams.zw;
    float product2 = min(sum1.y, input.texcoord1.y - product.y) * g_prevMipMapDRRParams.y;
    float2 product1 = min(sum1, product + input.texcoord1) * g_prevMipMapDRRParams.xy;
    float4 prevMipMapSample = tex2D(g_prevMipMapLINEARSampler, product1);
    float4 sum2 = tex2D(g_prevMipMapLINEARSampler, min(sum1, sum) * g_prevMipMapDRRParams.xy)
        + tex2D(g_prevMipMapLINEARSampler, float2(product1.x, product2));
    float4 sum3 = prevMipMapSample
        + (sum2 + tex2D(g_prevMipMapLINEARSampler,
        float2(min(sum1.x, input.texcoord1.x - product.x * 1.0) * g_prevMipMapDRRParams.x, product1.y)));
    float2 product3 = min(sum1, 0.0 + input.texcoord1) * g_prevMipMapDRRParams.xy;
    float4 prevMipMapSample1 = tex2D(g_prevMipMapLINEARSampler, float2(product3.x, product2));
    float4 prevMipMapSample2 = tex2D(g_prevMipMapLINEARSampler,
        float2(min(sum1.x, input.texcoord1.x - product.x) * g_prevMipMapDRRParams.x, product3.y));
    float4 prevMipMapSample3 = tex2D(g_prevMipMapLINEARSampler, min(sum1, input.texcoord1) * g_prevMipMapDRRParams.xy);
    float4 prevMipMapSample4 = tex2D(g_prevMipMapLINEARSampler, float2(product1.x, product3.y));
    float4 sum4 = sum3 * 0.0625
        + (tex2D(g_prevMipMapLINEARSampler, float2(product3.x, product1.y))
        + (prevMipMapSample2 + prevMipMapSample1 + prevMipMapSample4)) * 0.125;

    output.sv_target0 = prevMipMapSample3 * 0.25 + sum4
        + tex2D(g_srcMapLINEARSampler, min(1.0 - g_srcMapDRRParams.zw, input.texcoord1) * g_srcMapDRRParams.xy);

    return output;
}

technique Downsample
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
            ColorWriteMask0 = ALL;
            ColorWriteMask1 = NONE;
            ColorWriteMask2 = NONE;
            ColorWriteMask3 = NONE;
            ColorWriteMask4 = NONE;
            MultisampleEnable = false;
            AlphaToCoverage = false;
        };
        VertexShader = compile vs_5 fxo_entry0();
        PixelShader = compile ps_5 fxo_entry1(g_isBrightPass, g_useAdvancedFiltering);
    }
}

technique Upsample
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
            ColorWriteMask0 = ALL;
            ColorWriteMask1 = NONE;
            ColorWriteMask2 = NONE;
            ColorWriteMask3 = NONE;
            ColorWriteMask4 = NONE;
            MultisampleEnable = false;
            AlphaToCoverage = false;
        };
        VertexShader = compile vs_5 fxo_entry0();
        PixelShader = compile ps_5 fxo_entry2();
    }
}

