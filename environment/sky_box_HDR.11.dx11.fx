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
float parallax < bool exposed = true; string name = "Vertical Parallax"; string desc = "How much the cloud layer moves up and down with the camera"; float4 range = {0, 0.1, 0.01, 3}; > = 0.01;
int occlusionAlphaRef : EnvironmentOcclusionAlphaRef;
float2 windScale = float2(-0.0019, 0.0019);
bool isBWSkyBox = true;
float4x4 g_world : World;
float g_starsTiling < bool exposed = true; string name = "Stars Tiling"; string desc = "Stars map repeat multiplier"; float4 range = {0.125, 32, 0, 3}; string control = "Slider"; > = 4.0;
float g_starsExposure < bool exposed = true; string name = "Stars Exposure"; string desc = "Stars exposure"; float4 range = {0, 100, 0, 2}; string control = "Slider"; > = 10.0;
float g_starsBlinkNoiseTiling < bool exposed = true; string name = "Stars Blink Noise Tiling"; string desc = "Stars Blink Noise Tiling"; float4 range = {1, 50, 0, 1}; string control = "Slider"; > = 2.0;
float g_starsBlinkNoiseScrollSpeed < bool exposed = true; string name = "Stars Blink Noise Scroll Speed"; string desc = "Stars Blink Noise Scroll Speed"; float4 range = {0, 1, 0, 2}; string control = "Slider"; > = 0.75;
float g_yBias < bool exposed = true; string name = "Height texture scaling"; string desc = "Height texture scaling because of cutting skybox textures at the bottom"; float4 range = {0.1, 2, 0.001, 3}; > = 1.5;
float g_xBias < bool exposed = true; string name = "Skybox rotation"; string desc = "Skybox rotation. The same as the geometry at -0.25(-90 degrees)."; float4 range = {-1, 1, 0.001, 3}; > = -0.25;
float g_frequency < bool exposed = true; string name = "Frequency"; float4 range = {0, 1, 0.0001, 4}; > = 0.09;
float g_speed < bool exposed = true; string name = "Speed"; float4 range = {0, 3, 0.001, 3}; > = 1.5;
float g_horizon < bool exposed = true; string name = "Animation Height"; float4 range = {0, 0.5, 0.001, 3}; > = 0.02;
float g_direction < bool exposed = true; string name = "Direction"; float4 range = {0, 360, 0.001, 3}; >;
float g_flip < bool exposed = true; string name = "Flip second layer"; > = 1.0;
float g_horizontalFlip < bool exposed = true; string name = "Flip u-coordinate"; >;
float g_secondLDir < bool exposed = true; string name = "Second Layer Rotation"; float4 range = {0, 360, 0.001, 3}; >;
float g_toneMapExposureForward < bool exposed = true; string name = "Tone map exposure forward"; float4 range = {0, 100, 0.001, 3}; > = 2.0;
float g_toneMapBurnValueForward < bool exposed = true; string name = "Tone map burn value forward"; float4 range = {0, 100, 0.001, 3}; > = 1.0;

// --- selection variables ($Selection) ---
shared selection bool g_writeGBufferVelocity : WriteGBufferVelocity = false : [true, false];
shared selection int g_mipMapLodBias : MipMapLodBias = 0 : [0, 1, 2];
shared selection StateColorMask g_shadowColorWriteMask : ShadowColorWriteMask = ALL : [ALL, NONE];
shared selection bool g_useSlopeScaledDepthBias : UseSlopeScaledDepthBias = false : [true, false];
shared selection bool g_skyAnimationEnable : SkyAnimationEnable = false : [true, false];
shared selection bool g_orthoCameraEnable : OrthoCameraEnable = false : [true, false];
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
selection bool g_occlusionTest : EnvironmentOcclusionTest = false : [true, false];
selection bool g_enableStars < bool exposed = true; string name = "Stars Enabled"; string desc = "Enable Stars feature"; > = false : [true, false];
selection bool g_enableStarsBlink < bool exposed = true; string name = "Stars Enabled"; string desc = "Enable Stars feature"; > = false : [true, false];
selection bool g_enableAnimatedSkybox < bool exposed = true; string name = "Enable Skybox Animation"; > = false : [true, false];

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
Texture2D diffuseMap < bool exposed = true; string name = "Cloud Map"; string desc = "The texture map for the cloud layer.  Alpha represents cloud density."; string groupName = "Textures Maps"; >;
Texture2D g_maskMap;
Texture2D g_starsMap < bool exposed = true; string name = "Stars Tiles Map"; string desc = "The texture map for stars layer."; string groupName = "Textures Maps"; >;
Texture2D g_starsMaskMap < bool exposed = true; string name = "Stars Tiles Map"; string desc = "The texture map for stars layer"; string groupName = "Textures Maps"; >;

sampler diffuseSampler = sampler_state
{
    Texture = diffuseMap;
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

sampler g_starsSampler = sampler_state
{
    Texture = g_starsMap;
    SamplerState = SamplerState {
        AddressU = WRAP;
        AddressV = WRAP;
        AddressW = WRAP;
        MinFilter = LINEAR;
        MagFilter = LINEAR;
        MipFilter = LINEAR;
        MaxAnisotropy = 1;
        MipLODBias = 0.0;
    };
};

sampler g_starsMaskSampler = sampler_state
{
    Texture = g_starsMaskMap;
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
    float4 texcoord0 : TEXCOORD0;
    float2 texcoord1 : TEXCOORD1;
    float4 texcoord2 : TEXCOORD2;
    float4 texcoord3 : TEXCOORD3;
    float4 texcoord4 : TEXCOORD4;
    float4 texcoord5 : TEXCOORD5;
    float4 texcoord6 : TEXCOORD6;
};

struct PS_OUTPUT
{
    float4 sv_target0 : SV_Target0;
};

struct VS_INPUT
{
    float4 position0 : POSITION0;
    uint normal0 : NORMAL0;
    float2 texcoord0 : TEXCOORD0;
    float4 color0 : COLOR0;
};

VS_OUTPUT fxo_entry0(VS_INPUT input, uniform bool EnableAnimatedSkybox, uniform bool SkyAnimationEnable)
{
    VS_OUTPUT output;
    float2 product = input.position0.xz * g_farPlane.x * 0.04;
    float4 transformed = mul(float4(float3(product.x, (input.position0.y - g_cameraPos.y * parallax) * g_farPlane.x
        * 0.04, product.y), 1.0), g_world);
    float3 sum = transformed.w * g_environmentMat[3].xyw + mul(transformed.xyz, (float3x4)g_environmentMat).xyw;

    output.sv_position0 = float4(sum.xy, 0.0, sum.z);
    output.texcoord0 = float4(transformed.xyz + g_cameraPos.xyz, normalize(input.position0.xyz).y);
    output.texcoord1 = input.texcoord0;
    output.texcoord2 = 0.0;
    output.texcoord3 = 0.0;
    output.texcoord4 = 0.0;
    output.texcoord5 = 0.0;
    output.texcoord6 = 0.0;

    return output;
}

PS_OUTPUT fxo_entry1(VS_OUTPUT input, uniform bool EnableAnimatedSkybox, uniform bool EnableStars,
    uniform bool EnableStarsBlink, uniform bool OcclusionTest, uniform bool SkyAnimationEnable)
{
    PS_OUTPUT output;
    float4 diffuseMapSample = tex2D(diffuseSampler, input.texcoord1);
    float3 value4 = 0.0 < g_PMREMSettings.z ? diffuseMapSample.xyz : exp2(diffuseMapSample.w * 9.0)
        * (diffuseMapSample.xyz * diffuseMapSample.xyz) * 0.125;
    float factor;
    float3 power;

    if (!OcclusionTest)
    {
        if (EnableStars)
        {
            float sum8, value2, product11, value3;
            float3 sum2, product1;

            if (EnableStarsBlink)
            {
                float3 sum = normalize(input.texcoord0.xyz - g_cameraPos.xyz) * g_starsBlinkNoiseTiling * 10.0
                    + g_starsBlinkNoiseScrollSpeed * g_time.x;
                float3 value = frac(sum);
                float3 value1 = floor(sum);
                float3 product = value * value;
                float3 sum1 = 3.0 - value * 2.0;

                sum2 = 1.0 - product * sum1;
                product1 = sum1 * product;

                float product2 = sum2.y * sum2.x;
                float product3 = sum2.z * product2;
                float product4 = product1.z * product2;
                float product5 = sin(dot(value1, float3(127.1, 311.7, 74.7))) * 43758.547;
                float3 sum3 = value1 + float3(0.0, 0.0, 1.0);
                float sum4 = product3 * frac(product5) + product4
                    * frac(sin(dot(sum3, float3(127.1, 311.7, 74.7))) * 43758.547);
                float2 sum5 = value1.yz + float2(1.0, 0.0);
                float product6 = sin(dot(float3(sum3.x, sum5), float3(127.1, 311.7, 74.7))) * 43758.547;
                float2 product7 = product1.xy * sum2.yx;
                float2 product8 = sum2.z * product7;
                float2 product9 = product1.z * product7;
                float sum6 = product9.y * frac(sin(dot(float3(sum3.x, sum5.x, sum3.z), float3(127.1, 311.7, 74.7)))
                    * 43758.547) + (product8.y * frac(product6) + sum4);
                float sum7 = value1.x + 1.0;
                float product10 = sin(dot(float3(sum7, sum3.y, sum5.y), float3(127.1, 311.7, 74.7))) * 43758.547;

                sum8 = product9.x * frac(sin(dot(float3(sum7, sum3.yz), float3(127.1, 311.7, 74.7))) * 43758.547)
                    + (product8.x * frac(product10) + sum6);
                value2 = frac(sin(dot(float3(sum7, sum5.x, sum3.z), float3(127.1, 311.7, 74.7))) * 43758.547);
                value3 = frac(sin(dot(float3(sum7, sum5), float3(127.1, 311.7, 74.7))) * 43758.547);
                product11 = product1.y * product1.x;
            }

            float product12 = input.texcoord1.x * g_starsTiling * 2.0;
            float3 product13 = tex2Dlod(g_starsSampler,
                float4(float2(product12, input.texcoord1.y * g_starsTiling), 0.0, 0.0)).xyz
                * tex2D(g_starsMaskSampler, input.texcoord1).x * g_starsExposure;

            if (EnableStarsBlink)
            {
                product13 *= saturate((product1.z * product11 * value2 + (sum2.z * product11 * value3 + sum8)) * 2.0
                    - 1.0) * 0.8 + 0.2;
            }

            value4 += product13;
        }

        float3 product14 = value4 * g_toneMapExposureForward;

        power = pow(product14 / (g_toneMapBurnValueForward * product14 + 1.0), 0.45454547);
        factor = saturate((g_fogParams.m_scatterStartEnabled.z - input.texcoord0.w)
            * g_fogParams.m_scatterStartEnabled.w);
    }
    else
    {
        if (diffuseMapSample.w - float(occlusionAlphaRef) * 0.003921569 < 0.0)
        {
            discard;
        }

        output.sv_target0 = float4(value4, diffuseMapSample.w);
    }

    if (!OcclusionTest)
    {
        output.sv_target0 = float4(factor * factor * g_fogParams.m_scatterStartEnabled.y
            * (g_fogParams.m_colorEdgeFog.xyz - power * g_HDRParams.x) + power * g_HDRParams.x, 1.0);
    }

    return output;
}

technique Color < int renderType = 0; int channelType = 0; bool skinned = false; bool instanced = false; bool dualUV = false; >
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
            DepthAccess = (g_occlusionTest) ? NONE : READ;
            DepthBias = 0.0;
            SlopeScaledDepthBias = 0.0;
            DepthFunc = GEQUAL;
            CullMode = (g_orthoCameraEnable) ? CCW : NONE;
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
        VertexShader = compile vs_4_0 fxo_entry0(g_enableAnimatedSkybox, g_skyAnimationEnable);
        PixelShader = compile ps_4_0 fxo_entry1(g_enableAnimatedSkybox, g_enableStars, g_enableStarsBlink, g_occlusionTest, g_skyAnimationEnable);
    }
}

