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
Texture2D g_bbCopyMap;

sampler g_bbCopyMapSampler = sampler_state
{
    Texture = g_bbCopyMap;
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

PS_OUTPUT fxo_entry1(VS_OUTPUT input)
{
    PS_OUTPUT output;
    float2 value = min(1.0 - g_DRRParams.zw, input.texcoord1);
    float2 product = value * g_DRRParams.xy;
    float4 bbCopyMapSample = tex2Dlod(g_bbCopyMapSampler, float4(product, 0.0, 0.0));
    float2 sum1 = g_screen.zw + product;
    float2 sum = g_screen.zw * 0.0 + product;
    float4 bbCopyMapSample1 = tex2Dlod(g_bbCopyMapSampler, float4(float2(sum.x, sum1.y), 0.0, 0.0));
    float4 bbCopyMapSample2 = tex2Dlod(g_bbCopyMapSampler, float4(float2(sum1.x, sum.y), 0.0, 0.0));
    float2 sum2 = product - g_screen.zw * 1.0;
    float4 bbCopyMapSample3 = tex2Dlod(g_bbCopyMapSampler, float4(float2(sum.x, sum2.y), 0.0, 0.0));
    float4 bbCopyMapSample4 = tex2Dlod(g_bbCopyMapSampler, float4(float2(sum2.x, sum.y), 0.0, 0.0));
    float value1 = max(max(max(bbCopyMapSample.w, bbCopyMapSample1.w), bbCopyMapSample2.w),
        max(bbCopyMapSample4.w, bbCopyMapSample3.w));
    float sum3 = value1 - min(min(min(bbCopyMapSample.w, bbCopyMapSample1.w), bbCopyMapSample2.w),
        min(bbCopyMapSample4.w, bbCopyMapSample3.w));

    if (sum3 < max(value1 * 0.06, 0.06))
    {
        discard;
    }

    float2 product1 = value * g_DRRParams.xy;
    float4 bbCopyMapSample5 = tex2Dlod(g_bbCopyMapSampler, float4(product1 - g_screen.zw, 0.0, 0.0));
    float4 bbCopyMapSample6 = tex2Dlod(g_bbCopyMapSampler, float4(product1 + g_screen.zw, 0.0, 0.0));
    float4 bbCopyMapSample7 = tex2Dlod(g_bbCopyMapSampler, float4(float2(sum1.x, sum2.y), 0.0, 0.0));
    float4 bbCopyMapSample8 = tex2Dlod(g_bbCopyMapSampler, float4(float2(sum2.x, sum1.y), 0.0, 0.0));
    float sum4 = bbCopyMapSample1.w + bbCopyMapSample3.w;
    float sum5 = bbCopyMapSample2.w + bbCopyMapSample4.w;
    float product2 = bbCopyMapSample.w * -2.0;
    float sum6 = product2 + sum4;
    float sum7 = product2 + sum5;
    float sum8 = bbCopyMapSample6.w + bbCopyMapSample7.w;
    float sum9 = sum8 - bbCopyMapSample2.w * 2.0;
    float sum10 = bbCopyMapSample5.w + bbCopyMapSample7.w - bbCopyMapSample3.w * 2.0;
    float sum11 = bbCopyMapSample5.w + bbCopyMapSample8.w;
    float sum12 = bbCopyMapSample6.w + bbCopyMapSample8.w;
    bool condition = abs(sum6) * 2.0 + abs(sum9) + abs(sum11 - bbCopyMapSample4.w * 2.0) >= abs(sum7) * 2.0
        + abs(sum10) + abs(sum12 - bbCopyMapSample1.w * 2.0);
    float value2 = condition ? bbCopyMapSample3.w : bbCopyMapSample4.w;
    float value3 = condition ? bbCopyMapSample1.w : bbCopyMapSample2.w;
    float sum13 = value2 - bbCopyMapSample.w;
    float sum14 = value3 - bbCopyMapSample.w;
    bool condition1 = abs(sum13) >= abs(sum14);
    float factor = saturate(1.0 / sum3 * abs(((sum5 + sum4) * 2.0 + (sum8 + sum11)) * 0.083333336 - bbCopyMapSample.w));
    float2 value4 = condition ? g_screen.zw : float2(0.0, g_screen.z);
    float value5 = condition1 ? -value4.y : value4.y;
    float value6 = condition ? 0.0 : g_screen.w;
    float2 sum15 = value5 * 0.5 + product;
    float value7 = condition ? product.x : sum15.x;
    float value8 = condition ? sum15.y : product.y;
    float sum16 = value7 - value4.x;
    float sum17 = value8 - value6;
    float sum18 = value4.x + value7;
    float sum19 = value6 + value8;
    float product3 = max(abs(sum13), abs(sum14)) * 0.25;
    float product4 = -(condition1 ? bbCopyMapSample.w + value2 : bbCopyMapSample.w + value3) * 0.5;
    float product5 = factor * factor * (3.0 - factor * 2.0);
    bool condition2 = product4 + bbCopyMapSample.w < 0.0;
    float bbCopyMapW = product4 + tex2Dlod(g_bbCopyMapSampler, float4(float2(sum16, sum17), 0.0, 0.0)).w;
    float bbCopyMapW1 = product4 + tex2Dlod(g_bbCopyMapSampler, float4(float2(sum18, sum19), 0.0, 0.0)).w;
    bool condition3 = abs(bbCopyMapW) >= product3;
    bool condition4 = abs(bbCopyMapW1) >= product3;
    float value9 = condition3 ? sum16 : sum16 - value4.x * 1.5;
    float value10 = condition3 ? sum17 : sum17 - value6 * 1.5;
    float value11 = condition4 ? sum18 : value4.x * 1.5 + sum18;
    float value12 = condition4 ? sum19 : value6 * 1.5 + sum19;

    if (!condition4 || !condition3)
    {
        if (!condition3)
        {
            bbCopyMapW = tex2Dlod(g_bbCopyMapSampler, float4(float2(value9, value10), 0.0, 0.0)).w;
        }

        if (!condition4)
        {
            bbCopyMapW1 = tex2Dlod(g_bbCopyMapSampler, float4(float2(value11, value12), 0.0, 0.0)).w;
        }

        bbCopyMapW = condition3 ? bbCopyMapW : product4 + bbCopyMapW;
        bbCopyMapW1 = condition4 ? bbCopyMapW1 : product4 + bbCopyMapW1;

        bool condition5 = abs(bbCopyMapW) >= product3;
        bool condition6 = abs(bbCopyMapW1) >= product3;

        value9 = condition5 ? value9 : value9 - value4.x * 2.0;
        value10 = condition5 ? value10 : value10 - value6 * 2.0;
        value11 = condition6 ? value11 : value4.x * 2.0 + value11;
        value12 = condition6 ? value12 : value6 * 2.0 + value12;

        if (!condition6 || !condition5)
        {
            if (!condition5)
            {
                bbCopyMapW = tex2Dlod(g_bbCopyMapSampler, float4(float2(value9, value10), 0.0, 0.0)).w;
            }

            if (!condition6)
            {
                bbCopyMapW1 = tex2Dlod(g_bbCopyMapSampler, float4(float2(value11, value12), 0.0, 0.0)).w;
            }

            bbCopyMapW = condition5 ? bbCopyMapW : product4 + bbCopyMapW;
            bbCopyMapW1 = condition6 ? bbCopyMapW1 : product4 + bbCopyMapW1;

            bool condition7 = abs(bbCopyMapW) >= product3;
            bool condition8 = abs(bbCopyMapW1) >= product3;

            value9 = condition7 ? value9 : value9 - value4.x * 4.0;
            value10 = condition7 ? value10 : value10 - value6 * 4.0;
            value11 = condition8 ? value11 : value4.x * 4.0 + value11;
            value12 = condition8 ? value12 : value6 * 4.0 + value12;

            if (!condition8 || !condition7)
            {
                if (!condition7)
                {
                    bbCopyMapW = tex2Dlod(g_bbCopyMapSampler, float4(float2(value9, value10), 0.0, 0.0)).w;
                }

                if (!condition8)
                {
                    bbCopyMapW1 = tex2Dlod(g_bbCopyMapSampler, float4(float2(value11, value12), 0.0, 0.0)).w;
                }

                bbCopyMapW = condition7 ? bbCopyMapW : product4 + bbCopyMapW;
                bbCopyMapW1 = condition8 ? bbCopyMapW1 : product4 + bbCopyMapW1;

                bool condition9 = abs(bbCopyMapW) >= product3;
                bool condition10 = abs(bbCopyMapW1) >= product3;

                value9 = condition9 ? value9 : value9 - value4.x * 12.0;
                value10 = condition9 ? value10 : value10 - value6 * 12.0;
                value11 = condition10 ? value11 : value4.x * 12.0 + value11;
                value12 = condition10 ? value12 : value6 * 12.0 + value12;
            }
        }
    }

    float value13 = condition ? product1.x - value9 : product1.y - value10;
    float2 product6 = -value * g_DRRParams.xy;
    float value14 = condition ? product6.x + value11 : product6.y + value12;
    bool condition11 = condition2 != bbCopyMapW < 0.0;
    bool condition12 = condition2 != bbCopyMapW1 < 0.0;
    float ratio = 1.0 / (value13 + value14);
    bool condition13 = value13 < value14;
    float value15 = min(value14, value13);
    float2 sum20 = max(product5 * product5 * 0.25, (condition13 ? condition11 : condition12) ? 0.5 - value15 * ratio
        : 0.0) * value5 + product;

    output.sv_target0 = float4(tex2Dlod(g_bbCopyMapSampler,
        float4(float2(condition ? product.x : sum20.x, condition ? sum20.y : product.y), 0.0, 0.0)).xyz, 1.0);

    return output;
}

technique fxaa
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
        VertexShader = compile vs_4_0 fxo_entry0();
        PixelShader = compile ps_4_0 fxo_entry1();
    }
}

