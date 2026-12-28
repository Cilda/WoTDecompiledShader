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
float4 g_colorRTDRRParams;
bool dynamicObject < bool exposed = true; string name = "Dynamic Object"; string desc = "Whether this material should be treated as part of a dynamic object or not"; string groupName = "Material Settings.Params"; >;
bool applyOverlay < string name = "Apply overlay material"; string groupName = "Material Settings.Params"; >;
float4x4 g_world : World;
float4x4 g_prevWorld : PrevWorld;
uint g_objectID : ObjectID;
float g_color_multiplier : COLOR_MULTIPLIER = 1.0;
float g_aspect_ratio : USER_ASPECT_RATIO = 0.75;
int g_passMask = 16777215;
float mvEps = 1e-05;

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
selection int g_offscreenMode = 0 : [0, 1, 2];
selection int g_particleTransparencyMode = 0 : [0, 1];
selection bool g_tracer = false : [false, true];
selection bool g_isScreenSpace = false : [false, true];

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
Texture2D g_particlesScalerRT;
Texture2D g_particlesOverdrawRT;
Texture2D g_colorRT;
Buffer g_particlesContours;
Texture2D g_primaryParticleAtlas;
Texture2D g_lightmapsParticleAtlas;
Texture2D g_depthAtlas;

sampler g_primaryParticleAtlasSampler = sampler_state
{
    Texture = g_primaryParticleAtlas;
    SamplerState = SamplerState {
        AddressU = WRAP;
        AddressV = WRAP;
        AddressW = WRAP;
        MinFilter = LINEAR;
        MagFilter = LINEAR;
        MipFilter = LINEAR;
        MaxAnisotropy = 1;
        MipLODBias = (g_tracer) ? -16.0 : (g_offscreenMode == 1) ? -1.0 : 0.0;
    };
};

sampler g_vsmDepthAtlasTextureSampler = sampler_state
{
    Texture = g_vsmDepthAtlasTexture;
    SamplerState = SamplerState {
        AddressU = BORDER;
        AddressV = BORDER;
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
    float2 texcoord0 : TEXCOORD0;
    float texcoord1 : TEXCOORD1;
    float texcoord2 : TEXCOORD2;
    float4 color0 : COLOR0;
};

struct PS_OUTPUT
{
    float4 sv_target0 : SV_Target0;
};

struct VS_INPUT
{
    float4 position0 : POSITION0;
    float4 texcoord0 : TEXCOORD0;
    float4 texcoord1 : TEXCOORD1;
    float4 color0 : COLOR0;
    float4 texcoord2 : TEXCOORD2;
    float4 position1 : POSITION1;
    float4 texcoord6 : TEXCOORD6;
    float3 normal0 : NORMAL0;
    float4 binormal0 : BINORMAL0;
    float4 tangent0 : TANGENT0;
    uint sv_vertexid0 : SV_VertexID0;
};

VS_OUTPUT fxo_entry0(VS_INPUT input)
{
    VS_OUTPUT output;
    float value4, value5;
    float2 value3;
    float4 value6, value2;

    if ((int(input.position1.w) & g_passMask) != 0)
    {
        float4 particlesContoursSample = g_particlesContours.Load(int(asuint(input.position0.w) + input.sv_vertexid0));
        int value = int(input.texcoord0.w);
        float3 sum = input.binormal0.xyz * particlesContoursSample.y
            + (input.normal0 * particlesContoursSample.x + input.position1.xyz);
        float3 sum1 = normalize(input.position0.xyz - g_cameraPos.xyz) * (input.texcoord1.y - input.texcoord1.x)
            + input.position0.xyz;

        if (value == 0)
        {
            float3 product = sum * abs(input.texcoord0.x);
            float4 transformed = mul(float4(sum1, 1.0), g_viewProjMat);
            float sum2 = g_cameraDir.z - g_cameraDir.x * 0.0;

            value2 = float4(length(sum2 * g_viewProjMat[1].xyz + (g_cameraDir.x * 0.0 - g_cameraDir.y)
                * g_viewProjMat[2].xyz) * product.xy + transformed.xy, product.z + transformed.z, transformed.w);
        }
        else if (value == 2)
        {
            bool condition = input.texcoord0.x < 0.0;
            int value1 = 0.0 < input.texcoord0.x ? 1 : 0;
            float product1 = float(value1 + (condition ? -1 : 0))
                * sqrt(1.0 - min(dot(input.texcoord0.yz, input.texcoord0.yz), 1.0));
            float3 sum3 = sum1 - g_cameraPos.xyz;
            float dotProduct = dot(sum3, float3(product1, input.texcoord0.yz));
            float2 sum4 = sum3.yz - dotProduct * input.texcoord0.yz;
            float3 direction = normalize(float3(sum4.y, sum3.x - dotProduct * product1, sum4.x));
            float2 product2 = input.texcoord0.yz * direction.xy;
            float sum6 = direction.x * product1 - product2.y;
            float2 product3 = direction.yz * input.texcoord0.yz;
            float sum5 = product3.y - product2.x;
            float sum7 = product3.x - product1 * direction.z;
            float product4 = sum.y * product1;
            float2 product5 = sum.y * input.texcoord0.yz;

            value2 = mul(float4(float3(sum1.x + (sum5 * sum.x + product4), sum1.y + (sum6 * sum.x + product5.x), sum1.z
                + (sum7 * sum.x + product5.y)), 1.0), g_viewProjMat);
        }
        else
        {
            value2 = mul(float4(sum * abs(input.texcoord0.x) + sum1, 1.0), g_viewProjMat);
        }

        value3 = input.tangent0.xy * particlesContoursSample.xy + input.texcoord6.xy;
        value6 = input.color0;
        value4 = value2.z;
        value5 = input.texcoord1.x;
    }
    else
    {
        value3 = 0.0;
        value6 = 0.0;
        value4 = 0.0;
        value5 = 0.0;
        value2 = 0.0;
    }

    output.sv_position0 = value2;
    output.texcoord0 = value3;
    output.texcoord1 = value4;
    output.texcoord2 = value5;
    output.color0 = value6;

    return output;
}

PS_OUTPUT fxo_entry1(VS_OUTPUT input)
{
    PS_OUTPUT output;
    float2 product = input.sv_position0.xy * g_screen.zw;
    float4 vsmDepthAtlasTextureSample1 = tex2Dlod(g_vsmDepthAtlasTextureSampler,
        float4(input.sv_position0.xy * g_screen.zw, 0.0, 0.0));
    float2 sum1 = product + 0.0;
    float4 vsmDepthAtlasTextureSample2 = tex2Dlod(g_vsmDepthAtlasTextureSampler,
        float4(float2(product.x - g_screen.z, sum1.y), 0.0, 0.0));
    float2 sum = product + g_screen.zw;
    float4 vsmDepthAtlasTextureSample = tex2Dlod(g_vsmDepthAtlasTextureSampler,
        float4(float2(sum.x, sum1.y), 0.0, 0.0));
    float4 vsmDepthAtlasTextureSample3 = tex2Dlod(g_vsmDepthAtlasTextureSampler,
        float4(float2(sum1.x, sum.y), 0.0, 0.0));
    float4 vsmDepthAtlasTextureSample4 = tex2Dlod(g_vsmDepthAtlasTextureSampler,
        float4(float2(sum1.x, product.y - g_screen.w), 0.0, 0.0));
    float value = min(min(min(min(vsmDepthAtlasTextureSample.x, vsmDepthAtlasTextureSample1.x),
        vsmDepthAtlasTextureSample2.x), vsmDepthAtlasTextureSample3.x), vsmDepthAtlasTextureSample4.x);
    float value1 = max(max(max(max(vsmDepthAtlasTextureSample.x, vsmDepthAtlasTextureSample1.x),
        vsmDepthAtlasTextureSample2.x), vsmDepthAtlasTextureSample3.x), vsmDepthAtlasTextureSample4.x);
    float4 primaryParticleAtlasSample = tex2D(g_primaryParticleAtlasSampler, input.texcoord0);
    float ratio = 1.0 / g_projMat[2].z;
    float sum2 = input.texcoord1 * ratio + (1.0 - primaryParticleAtlasSample.w) * input.texcoord2;
    float ratio1 = 1.0 / (input.texcoord2 * 2.0);

    output.sv_target0 = float4(saturate(ratio1 * (value * ratio - sum2)), saturate(ratio1 * (value1 * ratio - sum2)),
        0.0, primaryParticleAtlasSample.w * input.color0.w);

    return output;
}

technique RenderInstanced
{
    pass Opacity
    {
        RenderState = RenderState
        {
            BlendEnable = (g_particleTransparencyMode == 0) ? true : false;
            SrcBlend = SRC_ALPHA;
            DestBlend = INV_SRC_ALPHA;
            BlendOp = ADD;
            SrcBlendAlpha = (g_offscreenMode == 0) ? ZERO : INV_DEST_ALPHA;
            DestBlendAlpha = (g_offscreenMode == 0) ? INV_SRC_ALPHA : ONE;
            BlendOpAlpha = ADD;
            DepthAccess = NONE;
            DepthBias = 0.0;
            SlopeScaledDepthBias = 0.0;
            DepthFunc = ALWAYS;
            CullMode = NONE;
            FillMode = SOLID;
            StencilFunc = (g_offscreenMode == 2) ? EQUAL : ALWAYS;
            StencilFail = KEEP;
            StencilDepthFail = KEEP;
            StencilPass = KEEP;
            StencilRef = 1;
            StencilMask = 7;
            StencilWriteMask = 0;
            ColorWriteMask0 = RED | GREEN;
            ColorWriteMask1 = ALPHA;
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

