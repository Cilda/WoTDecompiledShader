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
float4 g_hdrInputTextureDRRParams;
float4 g_prePassInputTextureDRRParams;
float4 g_motionBlurParams;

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
selection int g_quality = 0 : [0, 1];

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
Texture2D g_hdrInputTexture;
Texture2D g_prePassInputTexture;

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
    float2 product = prePassInputTextureSample.xy * g_motionBlurParams.z;
    float4 hdrInputTextureSample = tex2Dlod(g_hdrInputTexturePOINTSampler,
        float4(saturate(input.texcoord1) * g_hdrInputTextureDRRParams.xy, 0.0, 0.0));
    float3 hdrInputTextureXyz1;

    if (dot(product, product) < g_motionBlurParams.w)
    {
        hdrInputTextureXyz1 = hdrInputTextureSample.xyz;
    }
    else
    {
        float3 hdrInputTextureXyz = hdrInputTextureSample.xyz;
        bool condition = prePassInputTextureSample.z < 0.0;
        float value = 1.0;
        float value1;

        if (Quality == 0)
        {
            value1 = -0.875;
        }
        else
        {
            value1 = -0.75;
        }

        [loop]
        while (!(value1 >= 1.0))
        {
            float2 sum1 = product * value1 + input.texcoord1;
            float4 hdrInputTextureSample1 = tex2Dlod(g_hdrInputTexturePOINTSampler,
                float4(saturate(sum1) * g_hdrInputTextureDRRParams.xy, 0.0, 0.0));
            float4 prePassInputTextureSample1 = g_prePassInputTexture.GatherBlue(SS_FILTER_POINT_ADDRESS_CLAMP_shared,
                min(sum, sum1) * g_prePassInputTextureDRRParams.xy);
            bool4 condition1 = prePassInputTextureSample1 < 0.0;
            bool2 condition2 = condition1.zw || condition1.xy;

            condition = condition || condition2.y || condition2.x;

            float value2 = (-prePassInputTextureSample.z >= prePassInputTextureSample1.y || !condition)
                && prePassInputTextureSample1.y >= 0.0 ? 1.0 : 0.0;
            float sum2 = (rcp(max(hdrInputTextureSample1.x, max(hdrInputTextureSample1.z, hdrInputTextureSample1.y))
                + 1.0) - 1.0) * 0.75 + 1.0;

            hdrInputTextureXyz += hdrInputTextureSample1.xyz * (value2 * sum2);
            value += sum2 * value2;
            value1 += Quality == 0 ? 0.25 : 0.5;
        }

        hdrInputTextureXyz1 = hdrInputTextureXyz / value;
    }

    output.sv_target0 = float4(hdrInputTextureXyz1, 1.0);

    return output;
}

PS_OUTPUT fxo_entry2(VS_OUTPUT input, uniform int Quality)
{
    PS_OUTPUT output;
    float2 sum = 1.0 - g_prePassInputTextureDRRParams.zw;
    float4 prePassInputTextureSample = tex2Dlod(g_prePassInputTexturePOINTSampler,
        float4(min(sum, input.texcoord1) * g_prePassInputTextureDRRParams.xy, 0.0, 0.0));
    float2 product = prePassInputTextureSample.xy * g_motionBlurParams.z;

    if (dot(product, product) < g_motionBlurParams.w)
    {
        if (-1 != 0)
        {
            discard;
        }
    }

    bool condition = prePassInputTextureSample.z < 0.0;
    float3 hdrInputTextureXyz = tex2Dlod(g_hdrInputTexturePOINTSampler,
        float4(saturate(input.texcoord1) * g_hdrInputTextureDRRParams.xy, 0.0, 0.0)).xyz;
    float value = 1.0;
    float value1;

    if (Quality == 0)
    {
        value1 = -0.875;
    }
    else
    {
        value1 = -0.75;
    }

    [loop]
    while (!(value1 >= 1.0))
    {
        float2 sum1 = product * value1 + input.texcoord1;
        float4 hdrInputTextureSample = tex2Dlod(g_hdrInputTexturePOINTSampler,
            float4(saturate(sum1) * g_hdrInputTextureDRRParams.xy, 0.0, 0.0));
        float4 prePassInputTextureSample1 = g_prePassInputTexture.GatherBlue(SS_FILTER_POINT_ADDRESS_CLAMP_shared,
            min(sum, sum1) * g_prePassInputTextureDRRParams.xy);
        bool4 condition1 = prePassInputTextureSample1 < 0.0;
        bool2 condition2 = condition1.zw || condition1.xy;

        condition = condition || condition2.y || condition2.x;

        float value2 = (-prePassInputTextureSample.z >= prePassInputTextureSample1.y || !condition)
            && prePassInputTextureSample1.y >= 0.0 ? 1.0 : 0.0;
        float sum2 = (rcp(max(hdrInputTextureSample.x, max(hdrInputTextureSample.z, hdrInputTextureSample.y)) + 1.0)
            - 1.0) * 0.75 + 1.0;

        hdrInputTextureXyz += hdrInputTextureSample.xyz * (value2 * sum2);
        value += sum2 * value2;
        value1 += Quality == 0 ? 0.25 : 0.5;
    }

    output.sv_target0 = float4(hdrInputTextureXyz / value, 1.0);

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
            / abs(g_hierarchicalZMap.SampleLevel(SS_FILTER_POINT_ADDRESS_CLAMP_shared, product, 0.0).x)), 1.0),
            g_worldReconstructionMat);
        float3 ratio = transformed.xyz / transformed.w;
        float3 transformed1 = mul(float4(ratio, 1.0), g_lastViewProjMat).xyw;
        float2 sum = input.texcoord1 * float2(2.0, -2.0) + float2(-1.0, 1.0) - transformed1.xy / transformed1.z;
        float dotProduct = dot(sum, sum);
        float vectorLength = length(sum);
        float2 value = dotProduct == 0.0 ? 0.0 : min(max(vectorLength * g_motionBlurParams.x, -0.08), 0.08)
            * normalize(sum);
        float sum1 = frac(sin(dot(input.texcoord1, float2(25.9796, 156.466))) * 43758.547) * 0.2 + 0.8;
        float factor = saturate(length(ratio - g_cameraPos.xyz) * g_farPlane.y * 10.0 + 0.001);
        float value1 = ceil(g_GBufferChannel0.SampleLevel(SS_FILTER_POINT_ADDRESS_CLAMP_shared, product, 0.0).w
            * 255.0);
        float value2 = value1 >= 128.0 ? value1 - 128.0 : value1;
        float value3 = value2 >= 64.0 ? value2 - 64.0 : value2;
        float value4 = value3 >= 32.0 ? value3 - 32.0 : value3;

        value8 = 1.0;
        value5 = sum1 * value.x;
        value7 = value4 - float(int(value4) / 8) * 8.0 == 5.0 ? -factor : factor;
        value6 = sum1 * -value.y;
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
            ColorWriteMask0 = RED | GREEN | BLUE;
            ColorWriteMask1 = NONE;
            ColorWriteMask2 = NONE;
            ColorWriteMask3 = NONE;
            ColorWriteMask4 = NONE;
            MultisampleEnable = false;
            AlphaToCoverage = false;
        };
        VertexShader = compile vs_5 fxo_entry0();
        PixelShader = compile ps_5 fxo_entry1(g_quality);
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
            ColorWriteMask0 = RED | GREEN | BLUE;
            ColorWriteMask1 = NONE;
            ColorWriteMask2 = NONE;
            ColorWriteMask3 = NONE;
            ColorWriteMask4 = NONE;
            MultisampleEnable = false;
            AlphaToCoverage = false;
        };
        VertexShader = compile vs_5 fxo_entry0();
        PixelShader = compile ps_5 fxo_entry2(g_quality);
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
            ColorWriteMask0 = RED | GREEN | BLUE;
            ColorWriteMask1 = NONE;
            ColorWriteMask2 = NONE;
            ColorWriteMask3 = NONE;
            ColorWriteMask4 = NONE;
            MultisampleEnable = false;
            AlphaToCoverage = false;
        };
        VertexShader = compile vs_5 fxo_entry0();
        PixelShader = compile ps_5 fxo_entry3();
    }
}

