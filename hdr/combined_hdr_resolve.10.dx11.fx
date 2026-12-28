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

struct ColorGradingPackedParams
{
    float4 param0;
    float4 param1;
    float4 param2;
    float4 param3;
    float4 param4;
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
float4 g_colorGradingDebug;
float4 g_colorGradingBorders;
ColorGradingPackedParams g_colorGradingShadows;
ColorGradingPackedParams g_colorGradingMidtones;
ColorGradingPackedParams g_colorGradingHighlights;
float4 g_grainParameters1;
float4 g_grainParameters2;
float3 PYROMETER_TANK_COLOR = float3(0.91411763, 0.48496732, 0.35686275);
uint g_binocularsType;
float g_binocularsCenterX;
float g_binocularsCenterY;
float g_binocularsAberrationRadius;
float g_binocularsDistortAmount;
float g_binocularsOffsetGreen;
float g_binocularsOffsetBlue;
bool g_binocularsEnableLensEffects;
float4 g_pyrometerColor;
bool g_pyrometerUsingTaa;
bool g_enablePyrometer;
float4 g_pyrometerTankMaskTextureDRRParams;
float4 g_HDRMapDRRParams;
float4 g_bloomMapDRRParams;
float4 g_godRaysMapDRRParams;
float4 g_lensFlareMapDRRParams;
float4 g_distortionTextureDRRParams;
float4 g_bloomParams1;
float4 g_bloomParams2;
float4 g_chromaticAberrationParams;
float4 g_vignetteParams;
float4 g_godRaysColor;
float4 g_rainTileParams;
float4 g_rainStrengthParams;
float4 g_dripTileParams;
float g_dripFrequency;
float g_dropsFrequency;
bool g_enableRainDistortion;
bool g_enableGodRays;
bool g_enableLensFlare;
bool g_enableFilmGrainSettings;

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
selection uint g_binocularsTypeSelection = 0 : [0, 1, 2];
selection bool g_enableBloom = true : [false, true];
selection int g_postSettingsQuality = 0 : [0, 1, 2];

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
Texture2D g_binocularsVignetteTexture;
Texture2D g_binocularsRGBCubeTexture;
Texture2D g_binocularsDistortNormalMap;
Texture2D g_pyrometerTankMaskTexture;
Texture2D g_HDRMap;
Texture2D g_bloomMap;
Texture2D g_godRaysMap;
Texture2D g_lensFlareMap;
Texture2D g_distortionTexture;
Texture2D g_avgLumMap;
Texture2D g_rainDistMap;
Texture2D g_dirtMap;
Texture3D g_HdrLut;

SamplerState SS_FILTER_LINEAR_shared {
        AddressU = CLAMP;
        AddressV = CLAMP;
        AddressW = CLAMP;
        MinFilter = LINEAR;
        MagFilter = LINEAR;
        MipFilter = LINEAR;
        MaxAnisotropy = 1;
        MipLODBias = 0.0;
};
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
sampler g_GBufferChannel0Sampler = sampler_state
{
    Texture = g_GBufferChannel0;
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

sampler g_HDRMapLINEARSampler = sampler_state
{
    Texture = g_HDRMap;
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

sampler g_binocularsVignetteTextureSampler = sampler_state
{
    Texture = g_binocularsVignetteTexture;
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

sampler g_bloomMapLINEARSampler = sampler_state
{
    Texture = g_bloomMap;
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

sampler dirtSampler = sampler_state
{
    Texture = g_dirtMap;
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

sampler g_distortionTextureLINEARSampler = sampler_state
{
    Texture = g_distortionTexture;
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

sampler g_godRaysMapLINEARSampler = sampler_state
{
    Texture = g_godRaysMap;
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

sampler g_lensFlareMapLINEARSampler = sampler_state
{
    Texture = g_lensFlareMap;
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

sampler g_rainDistMapSampler = sampler_state
{
    Texture = g_rainDistMap;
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

uint4 fxo_size_g_HdrLut_uint(uint level)
{
    uint fxo_width, fxo_height, fxo_depth, fxo_levels;
    g_HdrLut.GetDimensions(level, fxo_width, fxo_height, fxo_depth, fxo_levels);
    return uint4(fxo_width, fxo_height, fxo_depth, fxo_levels);
}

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

PS_OUTPUT fxo_entry1(VS_OUTPUT input, uniform uint BinocularsTypeSelection, uniform bool EnableBloom,
    uniform int PostSettingsQuality)
{
    PS_OUTPUT output;
    float2 sum1 = 1.0 - g_HDRMapDRRParams.zw;
    float4 avgLumMapSample = tex2D(g_avgLumMapSampler, float2(0.0, 0.0));
    float value30 = float(fxo_size_g_HdrLut_uint(0u).z);
    float sum26 = value30 - 1.0;
    float sum30 = g_blueNoiseMap.Load(int3(int2(uint2(input.sv_position0.xy) & 63u), 0)).x * 2.0 - 1.0;
    float value37 = sqrt(abs(sum30));
    float sum3, sum5, sum8, sum4, sum7, sum6;
    float2 sum;

    if (PostSettingsQuality == 0)
    {
        sum = tex2Dlod(g_distortionTextureLINEARSampler,
            float4(min(1.0 - g_distortionTextureDRRParams.zw, input.texcoord1) * g_distortionTextureDRRParams.xy, 0.0,
            0.0)).xy + input.texcoord1;

        float4 ratio = floor(input.texcoord1.xyxy * g_screen.xyxy * float4(0.5, 0.5, 0.75, 0.75)) / g_screen.xyxy;

        sum3 = ratio.x + g_grainParameters1.x;
        sum4 = ratio.y + g_grainParameters2.x;
        sum5 = g_grainParameters1.x - ratio.z + 1.0;
        sum6 = g_grainParameters2.x - ratio.w + 1.0;
        sum7 = g_grainParameters1.x + input.texcoord1.x;
        sum8 = 1.0 + (g_grainParameters2.x - input.texcoord1.y);
    }

    float sum9, product26;

    if (BinocularsTypeSelection != 0 || PostSettingsQuality != 2)
    {
        sum9 = input.texcoord1.x * 2.0 - 1.0;

        if (PostSettingsQuality == 0)
        {
            if (g_enableRainDistortion)
            {
                float3 sum10 = input.texcoord1.xyy + float3(-0.5, -0.5, 0.15);
                float factor1 = saturate(dot((1.0 - sum10.z).xx, saturate(length(sum10.xy) - 0.32).xx));
                bool condition = 0.001 < factor1;
                float value23, value22;

                if (condition)
                {
                    float value;

                    if (BinocularsTypeSelection == 0)
                    {
                        value = input.texcoord1.x * 2.0 - 1.0;
                    }
                    else
                    {
                        value = sum9;
                    }

                    float product2 = value * g_rainTileParams.x;
                    float product3 = sum10.y * g_rainTileParams.x;
                    float4 rainDistMapSample = tex2D(g_rainDistMapSampler, input.texcoord1);
                    float product4 = input.texcoord1.x * g_dripTileParams.x;
                    float value1 = frac(input.texcoord1.y);
                    float value2 = ceil(product4);
                    float value3 = ceil(input.texcoord1.y);
                    float value4 = frac(sin(dot(dot(float2(value2, value3), float2(10.0, 300.0)).xxx,
                        float3(127.1, 311.7, 783.089))) * 43758.547);
                    float product5 = sin(dot(dot(float2(value2, value3), float2(25.0, 150.0)).xxx,
                        float3(127.1, 311.7, 783.089))) * 43758.547;
                    float product6 = g_dripTileParams.y * 0.5;
                    float value5 = frac(frac(product4));
                    float value6 = frac(value1 * (value4 * product6 + product6)
                        - lerp(g_dripTileParams.z, g_dripTileParams.w, frac(product5)) * g_time.x * 0.25);
                    float product7 = value6 * g_dripFrequency;
                    float value7 = min(value5 * (1.0 - value5) * 3.0, 1.0);
                    float sum11 = 1.0 - value6 * g_dripFrequency;
                    float2 product8 = g_time.x * float2(0.035, 0.025);
                    float4 rainDistMapSample1 = tex2Dlod(g_rainDistMapSampler,
                        float4(float2(sin(product8.y) * 0.5 + input.texcoord1.x * g_rainTileParams.z, input.texcoord1.y
                        * g_rainTileParams.w - product8.x), 0.0, g_rainTileParams.y));
                    float value9 = floor(product3);
                    float ratio1 = 1.0 / (g_rainStrengthParams.w - g_rainStrengthParams.z);
                    float product9 = value * g_rainTileParams.x;
                    float2 product17 = saturate(product7 * sum11 * 3.0) * value7 * rainDistMapSample.z
                        * rainDistMapSample.xy * g_rainStrengthParams.y * factor1;
                    float value8, value17;
                    float2 value13, value14;

                    if (BinocularsTypeSelection != 2)
                    {
                        value8 = floor(product2);
                        value14 = frac(product9 + float2(0.0, 0.001));
                        value17 = value14.y;
                    }
                    else
                    {
                        value17 = frac(product9);
                        value8 = floor(product9);
                        value13 = frac(product2 + float2(0.001, 0.0));
                    }

                    float value10 = value8 * 2.0;
                    float value11 = frac(sin(dot((value9 * 100.0 + value10).xxx, float3(127.1, 311.7, 783.089)))
                        * 43758.547);
                    float product10 = (value11 - 0.5) * 0.65;
                    float product11 = (frac(sin(dot(dot(float2(value8, value9), float2(50.0, 500.0)).xxx,
                        float3(127.1, 311.7, 783.089))) * 43758.547) - 0.5) * 0.65;
                    float sum12 = product11 - (frac(product3) - 0.5);
                    float product12 = (value11 + 0.6) * 20.0;
                    float value12 = frac(g_time.x * g_dropsFrequency
                        + frac(sin(dot(dot(float2(value8, value9), float2(25.0, 250.0)).xxx,
                        float3(127.1, 311.7, 783.089))) * 43758.547));
                    float factor2 = saturate((2.0 - value12 * 3.0) * (value12 * 3.0));
                    float value15;

                    if (BinocularsTypeSelection != 2)
                    {
                        value15 = value14.x;
                    }
                    else
                    {
                        value15 = value13.x;
                    }

                    float value16;

                    if (BinocularsTypeSelection != 2)
                    {
                        value16 = frac(product2);
                    }
                    else
                    {
                        value16 = value13.y;
                    }

                    float sum13 = product10 - (value16 - 0.5);
                    float sum14 = product10 - (value15 - 0.5);
                    float value18;

                    if (BinocularsTypeSelection != 2)
                    {
                        value18 = sum14;
                    }
                    else
                    {
                        value18 = sum13;
                    }

                    float sum16 = product10 - (value17 - 0.5);

                    if (BinocularsTypeSelection == 2)
                    {
                        sum13 = sum16;
                        sum16 = sum14;
                    }

                    float2 sum15 = product11 - (frac(sum10.y * g_rainTileParams.x + float2(0.0, 0.001)) - 0.5);
                    float factor3 = saturate((dot(float2(sum13, sum12), float2(sum13, sum12)) * product12
                        - g_rainStrengthParams.z) * ratio1);
                    float product13 = factor2 * (factor3 * factor3 * (3.0 - factor3 * 2.0));
                    float factor4 = saturate(ratio1
                        * (dot(float2(value18, sum15.y), float2(value18, sum15.y)) * product12
                        - g_rainStrengthParams.z));
                    float factor5 = saturate(ratio1
                        * (dot(float2(sum16, sum15.x), float2(sum16, sum15.x)) * product12 - g_rainStrengthParams.z));
                    float sum17 = 3.0 - factor5 * 2.0;
                    float product14 = factor2 * (factor4 * factor4 * (3.0 - factor4 * 2.0));
                    float value19;

                    if (BinocularsTypeSelection != 2)
                    {
                        value19 = product13;
                    }
                    else
                    {
                        value19 = product14;
                        product14 = product13;
                    }

                    float product15 = rainDistMapSample1.w * value19;
                    float product16 = product14 * rainDistMapSample1.w;
                    float value20;

                    if (BinocularsTypeSelection != 2)
                    {
                        value20 = product15;
                    }
                    else
                    {
                        value20 = product16;
                    }

                    float value21;

                    if (BinocularsTypeSelection != 2)
                    {
                        value21 = product16 - product15;
                    }
                    else
                    {
                        value21 = product15 - product16;
                    }

                    value23 = product17.y + factor1 * (value21 * g_rainStrengthParams.x);
                    value22 = product17.x + factor1
                        * ((factor2 * (factor5 * factor5 * sum17) * rainDistMapSample1.w - value20)
                        * g_rainStrengthParams.x);
                }
                else
                {
                    value23 = 0.0;
                    value22 = 0.0;
                }

                sum = float2((condition ? value22 : 0.0) + sum.x, (condition ? value23 : 0.0) + sum.y);
            }
        }

        if (PostSettingsQuality != 2)
        {
            float product24 = sum9 * g_vignetteParams.w;
            float product25 = (1.0 - input.texcoord1.y * 2.0) * g_vignetteParams.w;
            float ratio2 = 1.0 / (dot(float2(product24, product25), float2(product24, product25)) + 1.0);

            product26 = ratio2 * ratio2;
        }
    }

    float sum2;
    float3 product1;
    float4 dirtMapSample;

    if (EnableBloom)
    {
        dirtMapSample = tex2Dlod(dirtSampler, float4(input.texcoord1, 0.0, 0.0));

        float4 product = tex2Dlod(g_bloomMapLINEARSampler,
            float4(min(1.0 - g_bloomMapDRRParams.zw, input.texcoord1) * g_bloomMapDRRParams.xy, 0.0, 0.0))
            * g_bloomParams2.y;
        float factor = saturate((g_bloomParams2.z * (dot(dirtMapSample.xyz, float3(0.2125, 0.7154, 0.0721)) - 1.0)
            + 1.0) * g_bloomParams2.x);

        sum2 = 1.0 - saturate(product.w) * factor;
        product1 = factor * (product.xyz * g_bloomParams1.xyz);
    }

    float sum22, value25, pyrometerTankMaskTextureW, sum29, sum20;
    float2 product22, value26;
    float4 hDRMapSample, binocularsVignetteTextureSample;

    if (BinocularsTypeSelection != 0)
    {
        float sum18 = sum9 - g_binocularsCenterX;
        float sum19 = g_screen.y / g_screen.x * (input.texcoord1.y * 2.0 - 1.0) - g_binocularsCenterY;

        sum20 = sum18 * 0.5 + 0.5;
        sum22 = sum19 * 0.5 + 0.5;

        if (BinocularsTypeSelection != 1 || PostSettingsQuality == 0)
        {
            float product18 = sum20 * (BinocularsTypeSelection == 1 ? 2.0 : 1000.0);
            float product19 = sum22 * (BinocularsTypeSelection == 1 ? 2.0 : 1000.0);

            binocularsVignetteTextureSample = g_binocularsVignetteTexture.Sample(SS_FILTER_LINEAR_ADDRESS_CLAMP_shared,
                float2(sum20, sum22));

            if (PostSettingsQuality == 0)
            {
                if (BinocularsTypeSelection == 1)
                {
                    float sum21 = product18 - 1.0;
                    float2 value24;

                    if (g_binocularsEnableLensEffects)
                    {
                        value24 = (g_binocularsDistortNormalMap.Sample(SS_FILTER_LINEAR_ADDRESS_CLAMP_shared,
                            float2(sum20, sum22)).xy * 2.0 - 1.0) * g_binocularsDistortAmount;
                    }
                    else
                    {
                        value24 = 0.0;
                    }

                    sum += g_binocularsEnableLensEffects ? value24 : 0.0;

                    float sum23 = product19 - 1.0;

                    product22 = -normalize(float2(sum18 * 0.5, sum19 * 0.5))
                        * (dot(float2(sum21, sum23), float2(sum21, sum23)) * g_binocularsAberrationRadius)
                        * g_screen.zw;
                }

                hDRMapSample = tex2Dlod(g_HDRMapLINEARSampler, float4(min(sum, sum1) * g_HDRMapDRRParams.xy, 0.0, 0.0));
            }

            if (BinocularsTypeSelection == 2)
            {
                float product20 = floor(product19) * g_time.x;
                float product21 = floor(product18) * g_time.x * 0.001;

                value25 = frac(sin(dot(float2(sin(product21), sin(product20 * 0.001)), float2(12.9898, 78.233)))
                    * 143758.55);

                if (g_pyrometerUsingTaa)
                {
                    pyrometerTankMaskTextureW = g_pyrometerTankMaskTexture.SampleLevel(SS_FILTER_LINEAR_ADDRESS_CLAMP_shared, min(1.0 - g_pyrometerTankMaskTextureDRRParams.zw, input.texcoord1) * g_pyrometerTankMaskTextureDRRParams.xy, 0.0).w;
                }
                else
                {
                    float value31 = ceil(tex2Dlod(g_GBufferChannel0Sampler,
                        float4(saturate(input.texcoord1) * g_DRRParams.xy, 0.0, 0.0)).w * 255.0);
                    float value32 = value31 >= 128.0 ? value31 - 128.0 : value31;
                    float value33 = value32 >= 64.0 ? value32 - 64.0 : value32;
                    float value34 = value33 >= 32.0 ? value33 - 32.0 : value33;
                    float value35 = float(int(value34) / 8);

                    pyrometerTankMaskTextureW = value34 - value35 * 8.0 == 5.0 && value35 == 3.0 ? 1.0 : 0.0;
                }

                sum29 = sin(input.texcoord1.y * 628.3185) * 0.5 + 0.5;
            }
        }
    }
    else if (PostSettingsQuality == 0)
    {
        value26 = sum;
    }

    if (BinocularsTypeSelection == 1 && PostSettingsQuality == 0)
    {
        value26 = product22 * g_binocularsOffsetGreen + sum;
    }
    else if (PostSettingsQuality != 0)
    {
        value26 = input.texcoord1;
    }

    float hDRMapX;
    float4 hDRMapSample1, binocularsVignetteTextureSample1;

    if (BinocularsTypeSelection != 2 || PostSettingsQuality != 0)
    {
        hDRMapSample1 = tex2Dlod(g_HDRMapLINEARSampler, float4(min(sum1, value26) * g_HDRMapDRRParams.xy, 0.0, 0.0));

        if (BinocularsTypeSelection == 1 && PostSettingsQuality != 0)
        {
            binocularsVignetteTextureSample1 = tex2D(g_binocularsVignetteTextureSampler, float2(sum20, sum22));
        }

        if (BinocularsTypeSelection != 1 || PostSettingsQuality != 0)
        {
            hDRMapX = hDRMapSample1.x;
        }
    }

    if (BinocularsTypeSelection != 0 && PostSettingsQuality == 0)
    {
        hDRMapX = hDRMapSample.x;
    }

    float hDRMapY;

    if (BinocularsTypeSelection != 2 || PostSettingsQuality != 0)
    {
        hDRMapY = hDRMapSample1.y;
    }
    else
    {
        hDRMapY = hDRMapSample.y;
    }

    float hDRMapZ;

    if (BinocularsTypeSelection == 0 || PostSettingsQuality != 0)
    {
        hDRMapZ = hDRMapSample1.z;
    }
    else if (BinocularsTypeSelection == 1)
    {
        hDRMapZ = tex2Dlod(g_HDRMapLINEARSampler,
            float4(min(sum1, product22 * g_binocularsOffsetBlue + sum) * g_HDRMapDRRParams.xy, 0.0, 0.0)).z;
    }
    else
    {
        hDRMapZ = hDRMapSample.z;
    }

    if (EnableBloom)
    {
        hDRMapX = hDRMapX * sum2 + product1.x;
        hDRMapY = hDRMapY * sum2 + product1.y;
        hDRMapZ = hDRMapZ * sum2 + product1.z;
    }

    if (g_enableLensFlare)
    {
        float2 sum24 = 1.0 - g_lensFlareMapDRRParams.zw;
        float3 value27;

        if (!EnableBloom)
        {
            float4 dirtMapSample1 = tex2Dlod(dirtSampler, float4(input.texcoord1, 0.0, 0.0));

            value27 = dirtMapSample1.xyz * dirtMapSample1.xyz;
        }
        else
        {
            value27 = dirtMapSample.xyz * dirtMapSample.xyz;
        }

        float3 product23 = (value27 + 0.05) * 20.0
            * max(tex2D(g_lensFlareMapLINEARSampler, min(sum24, input.texcoord1) * g_lensFlareMapDRRParams.xy).xyz,
            0.0);

        hDRMapY += product23.y;
        hDRMapX += product23.x;
        hDRMapZ += product23.z;
    }

    if (g_enableGodRays)
    {
        float2 sum25 = 1.0 - g_godRaysMapDRRParams.zw;
        float2 value28;

        if (BinocularsTypeSelection == 0 || PostSettingsQuality != 0)
        {
            value28 = min(sum25, value26);
        }
        else
        {
            value28 = min(sum, sum25);
        }

        float3 value29 = max(tex2D(g_godRaysMapLINEARSampler, value28 * g_godRaysMapDRRParams.xy).x
            * g_godRaysColor.xyz, 0.0);

        hDRMapY += value29.y;
        hDRMapX += value29.x;
        hDRMapZ += value29.z;
    }

    if (PostSettingsQuality == 0)
    {
        hDRMapX = g_enableFilmGrainSettings
            ? (frac(sin(sum4 * 543.31 + sum3) * 493013.0) * g_grainParameters1.y + g_grainParameters2.y) * hDRMapX
            : hDRMapX;
        hDRMapY = g_enableFilmGrainSettings
            ? (frac(sin(sum6 * 543.31 + sum5) * 493013.0) * g_grainParameters1.z + g_grainParameters2.z) * hDRMapY
            : hDRMapY;
        hDRMapZ = g_enableFilmGrainSettings
            ? (frac(sin(sum8 * 543.31 + sum7) * 493013.0) * g_grainParameters1.w + g_grainParameters2.w) * hDRMapZ
            : hDRMapZ;
    }

    if (PostSettingsQuality != 2)
    {
        hDRMapX = lerp(g_vignetteParams.x, hDRMapX, product26);
        hDRMapY = lerp(g_vignetteParams.y, hDRMapY, product26);
        hDRMapZ = lerp(g_vignetteParams.z, hDRMapZ, product26);
    }

    float power = pow(hDRMapX / avgLumMapSample.x * 0.0625, 0.15930176);
    float power1 = pow(hDRMapY / avgLumMapSample.x * 0.0625, 0.15930176);
    float power2 = pow(hDRMapZ / avgLumMapSample.x * 0.0625, 0.15930176);
    float power3 = pow((power1 * 18.851562 + 0.8359375) / (power1 * 18.6875 + 1.0), 78.84375);
    float power4 = pow((power2 * 18.851562 + 0.8359375) / (power2 * 18.6875 + 1.0), 78.84375);
    float sum27 = pow((power * 18.851562 + 0.8359375) / (power * 18.6875 + 1.0), 78.84375) * sum26 + 0.5;
    float4 hdrLutSample = g_HdrLut.Sample(SS_FILTER_LINEAR_shared,
        float3(sum27 / value30, (power3 * sum26 + 0.5) / value30, (power4 * sum26 + 0.5) / value30));
    float sum28, value36;
    float3 hdrLutXyz;

    if (BinocularsTypeSelection == 2)
    {
        sum28 = hdrLutSample.z + (hdrLutSample.y + hdrLutSample.x);

        float factor6 = saturate(sum28 * 0.33333334);

        value36 = sqrt(factor6 * factor6 * (3.0 - factor6 * 2.0));
    }
    else if (BinocularsTypeSelection == 1 && PostSettingsQuality == 0)
    {
        hdrLutXyz = hdrLutSample.xyz;
    }

    float3 hdrLutXyz1;

    if (BinocularsTypeSelection == 2)
    {
        hdrLutXyz = saturate(value25 * 0.08
            + (sum29 * 0.05 + lerp(sum28 * g_pyrometerColor.xyz, value36 * 1.7 * PYROMETER_TANK_COLOR,
            pyrometerTankMaskTextureW)) - 0.04);
    }
    else if (BinocularsTypeSelection == 0)
    {
        hdrLutXyz1 = hdrLutSample.xyz;
    }

    if (BinocularsTypeSelection == 1 && PostSettingsQuality == 0 || BinocularsTypeSelection == 2)
    {
        hdrLutXyz1 = lerp(hdrLutXyz, binocularsVignetteTextureSample.xyz, binocularsVignetteTextureSample.w);
    }
    else if (BinocularsTypeSelection == 1)
    {
        hdrLutXyz1 = lerp(hdrLutSample.xyz, binocularsVignetteTextureSample1.xyz, binocularsVignetteTextureSample1.w);
    }

    output.sv_target0 = float4(((sum30 >= 0.0 ? -1.0 : 1.0) + max(sum30 / value37, -1.0) + 0.5) * 0.003921569
        + hdrLutXyz1, 0.0);

    return output;
}

technique CombinedHDRResolve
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
            DepthFunc = GEQUAL;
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
        VertexShader = compile vs_4_0 fxo_entry0();
        PixelShader = compile ps_4_0 fxo_entry1(g_binocularsTypeSelection, g_enableBloom, g_postSettingsQuality);
    }
}

