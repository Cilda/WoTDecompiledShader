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

struct AFCascade
{
    float4x4 textureMatrix;
    float4x4 cullMatrix;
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
bool g_useTAA;
bool g_visualizeSplits;
AFCascade g_afCascade0[3];
AFCascade g_afCascade1[3];
AFCascade g_afCascade2[3];
AFCascade g_afCascade3[3];
AFCascade g_afCascadeHistory0[3];
AFCascade g_afCascadeHistory1[3];
AFCascade g_afCascadeHistory2[3];
AFCascade g_afCascadeHistory3[3];
float g_afElementsMask[11];
float4 g_afAtlasTexture0DRRParams;
float4 g_afAtlasTexture1DRRParams;
float4 g_afAtlasTexture2DRRParams;
float4 g_afAtlasTexture3DRRParams;
float4 g_afAtlasTexturePrevFrame0DRRParams;
float4 g_afAtlasTexturePrevFrame1DRRParams;
float4 g_afAtlasTexturePrevFrame2DRRParams;
float4 g_afAtlasTexturePrevFrame3DRRParams;
float4x4 g_mainCameraViewProj;
float g_roughnessScale;
float g_sunshineGlossiness;
float g_sunshineIntensity = 1.0;
float4 g_sunshineColor;
float g_baseWaterRoughness;
float g_baseWaterRoughness2;
float g_sunshineColorMode;
float4 g_heightMapDRRParams;
float4 g_flowMap0DRRParams;
float4 g_flowMap1DRRParams;
float4 g_deformationParticlesDRRParams;
bool g_foamColored;
float4x4 g_worldToPlane;
float4 g_spaceBounds;
float4 g_foamScrollAndFlowParameters;
float4 g_foamContrastScale;
float g_foamSoftDepth;
float g_foamLightingType;
float4 g_flowMapParameters;
float4 g_scaleParameters2;
float4 g_flowMapParameters2;
float4 g_scaleParameters;
float4x4 g_positionToTexture;
float4 g_scrollParameters;
float4 g_fogColorAndInvDepth;
float4 g_textureRotation;
float g_rampDepth;
float g_softDepth;
float4 g_outlandCorners;
float g_simpleReflectionIntensity;
float g_animationInterpolator;
float g_animationInterpolator2;
float g_waterLevel;

// --- selection variables ($Selection) ---
shared selection bool g_writeGBufferVelocity : WriteGBufferVelocity = false : [true, false];
shared selection int g_maxAnisotropy : MaxAnisotropy = 1 : [16, 8, 4, 2, 1];
shared selection int g_mipMapLodBias : MipMapLodBias = 0 : [0, 1, 2];
shared selection StateColorMask g_shadowColorWriteMask : ShadowColorWriteMask = ALL : [ALL, NONE];
shared selection int g_shGridQuality : SHGridQuality = 3 : [0, 1, 2, 3];
shared selection bool g_useSlopeScaledDepthBias : UseSlopeScaledDepthBias = false : [true, false];
shared selection bool g_enableClusteredShading : EnableClusteredShading = false : [true, false];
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
selection int g_particleQuality = 4 : [5, 0, 1, 2, 3, 4];
selection int g_particleTransparencyMode = 0 : [0, 1];
selection int g_particleDebugMode = 0 : [0, 1, 2, 3, 4];
selection bool g_tracer = false : [false, true];
selection bool g_isScreenSpace = false : [false, true];
selection bool g_wireFrame = false : [true, false];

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
shared Texture3D<uint4> g_localLightsFrustum : LocalLightsFrustum;
StructuredBuffer<uint> g_lightIndexList : LightIndexList;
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
Texture2D g_afAtlasTexture0;
Texture2D g_afAtlasTexture1;
Texture2D g_afAtlasTexture2;
Texture2D g_afAtlasTexture3;
Texture2D g_afAtlasTexturePrevFrame0;
Texture2D g_afAtlasTexturePrevFrame1;
Texture2D g_afAtlasTexturePrevFrame2;
Texture2D g_afAtlasTexturePrevFrame3;
Texture2D smallWavesTexture;
Texture2D g_heightMap;
Texture2D g_flowMap0;
Texture2D g_flowMap1;
Texture2D g_deformationParticles;
Texture2D g_refractionMap;
Texture2D g_reflectionMap;
Texture2D g_underWater;
TextureCube g_reflectionTexture;
Texture2D g_coastFoamMap;
Texture2D g_waterNoiseMap;
Texture2D g_normalMap1;
Texture2D g_normalMap2;
Texture2D g_normalMap21;
Texture2D g_normalMap22;
Texture2D g_waveHeightMapTexture1;
Texture2D g_waveHeightMapTexture2;
Texture2D g_waveHeightMapTexture21;
Texture2D g_waveHeightMapTexture22;
Texture2D g_rampTexture;
Texture2D g_foamTiled;
Texture2D g_outlandTintMap;
Texture2D g_waterDepth;
Texture2D g_foamParticles;
Texture2D g_underWaterParticles;

SamplerState SS_ATLAS_SAMPLER_shared {
        AddressU = WRAP;
        AddressV = WRAP;
        AddressW = WRAP;
        MinFilter = LINEAR;
        MagFilter = LINEAR;
        MipFilter = LINEAR;
        MaxAnisotropy = 1;
        MipLODBias = (g_tracer) ? -16.0 : (g_offscreenMode == 1) ? -1.0 : 0.0;
};
SamplerState g_SH3DSml_shared {
        AddressU = CLAMP;
        AddressV = CLAMP;
        AddressW = CLAMP;
        MinFilter = LINEAR;
        MagFilter = LINEAR;
        MipFilter = LINEAR;
        MaxAnisotropy = 1;
        MipLODBias = 0.0;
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

sampler g_rampSampler = sampler_state
{
    Texture = g_rampTexture;
    SamplerState = SamplerState {
        AddressU = CLAMP;
        AddressV = CLAMP;
        AddressW = CLAMP;
        MinFilter = ANISOTROPIC;
        MagFilter = LINEAR;
        MipFilter = LINEAR;
        MaxAnisotropy = 4;
        MipLODBias = 0.0;
    };
};

uint4 fxo_size_g_lightmapsParticleAtlas_uint(uint level)
{
    uint fxo_width, fxo_height, fxo_levels;
    g_lightmapsParticleAtlas.GetDimensions(level, fxo_width, fxo_height, fxo_levels);
    return uint4(fxo_width, fxo_height, 0u, fxo_levels);
}

uint4 fxo_size_g_primaryParticleAtlas_uint(uint level)
{
    uint fxo_width, fxo_height, fxo_levels;
    g_primaryParticleAtlas.GetDimensions(level, fxo_width, fxo_height, fxo_levels);
    return uint4(fxo_width, fxo_height, 0u, fxo_levels);
}

float4 fxo_size_g_shGrid3D(uint level)
{
    float fxo_width, fxo_height, fxo_depth, fxo_levels;
    g_shGrid3D.GetDimensions(level, fxo_width, fxo_height, fxo_depth, fxo_levels);
    return float4(fxo_width, fxo_height, fxo_depth, fxo_levels);
}

struct VS_OUTPUT
{
    float4 sv_position0 : SV_Position0;
    float4 texcoord0 : TEXCOORD0;
    float4 texcoord1 : TEXCOORD1;
    nointerpolation float4 texcoord2 : TEXCOORD2;
    float4 texcoord3 : TEXCOORD3;
    float4 color0 : COLOR0;
    float4 texcoord4 : TEXCOORD4;
    float4 texcoord5 : TEXCOORD5;
    nointerpolation float4 texcoord6 : TEXCOORD6;
    float4 texcoord7 : TEXCOORD7;
    float4 texcoord8 : TEXCOORD8;
    nointerpolation float3 texcoord9 : TEXCOORD9;
    float4 texcoord10 : TEXCOORD10;
    float4 normal0 : NORMAL0;
    float4 binormal0 : BINORMAL0;
    float4 tangent0 : TANGENT0;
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
    float4 texcoord3 : TEXCOORD3;
    float3 texcoord4 : TEXCOORD4;
    float4 texcoord5 : TEXCOORD5;
    float4 position1 : POSITION1;
    float4 texcoord6 : TEXCOORD6;
    float4 texcoord7 : TEXCOORD7;
    float4 texcoord8 : TEXCOORD8;
    float3 normal0 : NORMAL0;
    float4 binormal0 : BINORMAL0;
    float4 tangent0 : TANGENT0;
    uint sv_vertexid0 : SV_VertexID0;
};

VS_OUTPUT fxo_entry0(VS_INPUT input, uniform int ParticleQuality)
{
    VS_OUTPUT output;
    float4 particlesContoursSample = g_particlesContours.Load(int(asuint(input.position0.w) + input.sv_vertexid0));
    int value = int(input.texcoord0.w);
    float3 sum = input.binormal0.xyz * particlesContoursSample.y
        + (input.normal0 * particlesContoursSample.x + input.position1.xyz);
    bool condition = 0.0 < input.texcoord8.x;
    float value1;

    if (ParticleQuality == 5 || ParticleQuality == 0 || ParticleQuality == 1)
    {
        value1 = input.texcoord1.y;
    }
    else
    {
        value1 = input.texcoord1.y - input.texcoord1.x;
    }

    float3 direction = normalize(input.normal0);
    float3 direction1 = normalize(input.binormal0.xyz);
    float3 sum1 = normalize(input.position0.xyz - g_cameraPos.xyz) * value1 + input.position0.xyz;
    bool condition1 = value != 0;
    float4 value3;

    if (!condition1)
    {
        float3 product = abs(input.texcoord0.x) / g_lodCameraPos.w * sum;
        float4 transformed = mul(float4(sum1, 1.0), g_viewProjMat);

        direction = mul(direction, (float3x3)g_invViewMat);
        direction1 = mul(direction1, (float3x3)g_invViewMat);
        value3 = float4(product.x * g_aspect_ratio + transformed.x, product.yz + transformed.yz, transformed.w);
    }
    else if (value == 2)
    {
        bool condition2 = input.texcoord0.x < 0.0;
        int value2 = 0.0 < input.texcoord0.x ? 1 : 0;
        float product1 = sqrt(1.0 - min(dot(input.texcoord0.yz, input.texcoord0.yz), 1.0))
            * float(value2 + (condition2 ? -1 : 0));
        float3 sum2 = sum1 - g_cameraPos.xyz;
        float dotProduct = dot(sum2, float3(product1, input.texcoord0.yz));
        float2 sum3 = sum2.yz - dotProduct * input.texcoord0.yz;
        float3 direction2 = normalize(float3(sum3.y, sum2.x - dotProduct * product1, sum3.x));
        float2 product2 = input.texcoord0.yz * direction2.xy;
        float sum5 = direction2.x * product1 - product2.y;
        float2 product3 = direction2.yz * input.texcoord0.yz;
        float sum4 = product3.y - product2.x;
        float sum6 = product3.x - product1 * direction2.z;
        float product4 = sum.y * product1;
        float2 product5 = sum.y * input.texcoord0.yz;

        direction = normalize(float3(product1, input.texcoord0.yz));
        direction1 = normalize(float3(sum4, sum5, sum6));
        value3 = mul(float4(float3(sum1.x + (sum4 * sum.x + product4), sum1.y + (sum5 * sum.x + product5.x), sum1.z
            + (sum6 * sum.x + product5.y)), 1.0), g_viewProjMat);
    }
    else
    {
        value3 = mul(float4(sum * abs(input.texcoord0.x) + sum1, 1.0), g_viewProjMat);
    }

    float value4, value5, value6;

    if (condition)
    {
        float3 sum7 = direction * direction1.yzx - direction.yzx * direction1;

        value4 = dot(direction, -g_sunLight.m_dir);
        value5 = dot(direction1, -g_sunLight.m_dir);
        value6 = dot(dot(sum7.yzx, -g_cameraDir) < 0.0 ? -sum7.yzx : sum7.yzx, -g_sunLight.m_dir);
    }
    else
    {
        value4 = 0.0;
        value5 = 0.0;
        value6 = 0.0;
    }

    float value9, value7, value8;

    if (!condition1)
    {
        float factor = saturate((value3.w * min(max(g_cameraPos.w, 0.125), 1.0) - input.texcoord1.z)
            / (input.texcoord1.w - input.texcoord1.z + 0.01));

        value9 = value3.z - value3.w * (0.0001 >= factor ? 1.0 : 0.0);
        value7 = factor * input.color0.w;
        value8 = 1.0;
    }
    else
    {
        if (value == 2)
        {
            float dotProduct1 = dot(direction.yzx * direction1.zxy - direction.zxy * direction1.yzx,
                normalize(g_cameraPos.xyz - input.position0.xyz));
            float sum8 = 1.0 - abs(dotProduct1);
            float factor1 = saturate(1.0 / (input.texcoord2.w * 0.66)
                * (sum8 / (abs(dotProduct1) + 0.001) - input.texcoord2.w * 0.66));

            value7 = (1.0 - (3.0 - factor1 * 2.0) * (factor1 * factor1)) * input.color0.w;
            value8 = (value3.w * min(max(g_cameraPos.w, 0.125), 1.0) - input.texcoord1.z)
                / (input.texcoord1.w - input.texcoord1.z + 0.01);
        }
        else
        {
            float dotProduct2 = dot(direction.yzx * direction1.zxy - direction.zxy * direction1.yzx,
                normalize(g_cameraPos.xyz - input.position0.xyz));
            float sum9 = 1.0 - abs(dotProduct2);
            float factor2 = saturate(1.0 / (input.texcoord2.w * 0.66)
                * (sum9 / (abs(dotProduct2) + 0.001) - input.texcoord2.w * 0.66));

            value7 = (1.0 - (3.0 - factor2 * 2.0) * (factor2 * factor2)) * input.color0.w;
            value8 = 1.0;
        }

        value9 = value3.z;
    }

    float3 sum10 = value3.w * g_invViewProjMat[3].xyz + mul(float3(value3.xy, value9), (float3x3)g_invViewProjMat);

    output.sv_position0 = float4(value3.xy, value9, value3.w);
    output.texcoord0 = input.tangent0.xyxy * particlesContoursSample.xyxy + input.texcoord6;
    output.texcoord1 = input.tangent0.zwzw * particlesContoursSample.xyxy + input.texcoord7;
    output.texcoord2 = float4(condition ? 1.0 : 0.0, input.texcoord8.yzw);
    output.color0 = float4(input.color0.xyz * g_color_multiplier, value7);
    output.texcoord4 = float4(input.texcoord2.xy, saturate(input.texcoord2.z), input.binormal0.w);

    if (ParticleQuality == 5 || ParticleQuality == 0 || ParticleQuality == 1)
    {
        output.texcoord5.xyz = float3(0.0, 1.0, 0.0);
    }
    else
    {
        output.texcoord5.xyz = sum10 - (g_cameraDir * (abs(input.texcoord0.x) * input.texcoord4.x) + sum1);
    }

    output.texcoord5.w = value3.w;
    output.texcoord6 = float4(input.texcoord3.x * g_PSLightMult.m_PsIndirLightMultDeferred, input.texcoord3.yz
        * g_PSLightMult.m_PsDirLightMultDeferred, input.texcoord3.w * g_PSLightMult.m_PsIllumMultDeferred);
    output.texcoord7 = float4(input.texcoord4.x, input.texcoord4.y * g_PSLightMult.m_PsDirLightMultDeferred,
        input.texcoord4.z, input.texcoord1.x);
    output.texcoord8 = float4(sum10, value8);
    output.texcoord9 = float3(value4, value5, value6);
    output.texcoord10 = input.texcoord5;
    output.normal0 = g_sh9[0];
    output.binormal0 = g_sh9[1];
    output.tangent0 = g_sh9[2];

    if (ParticleQuality != 5)
    {
        float4 factor3 = saturate((input.position0.xzxz - g_fogParams.m_innerBB) * g_fogParams.m_outerBB);
        float2 value10 = max(factor3.yw, factor3.xz);
        float value11 = 0.0 != g_fogParams.m_colorEdgeFog.w
            ? saturate((g_fogParams.m_scatterStartEnabled.z - input.position0.y * 0.001)
            * g_fogParams.m_scatterStartEnabled.w) * max(value10.y, value10.x) : 0.0;
        float3 sum11 = input.position0.xyz - g_fogParams.m_centerPosition.xyz;
        float dotProduct3 = dot(sum11, sum11);
        float product6 = (0.001 < abs(sum11.y) ? sum11.y : 0.001) * g_fogParams.m_densityHeightFalloffDistance.y;
        float ratio = (1.0 - exp2(-product6)) * g_fogParamsView.x / product6;
        float product7 = dotProduct3 * rsqrt(dotProduct3);
        float3 product8 = pow(saturate(dot(normalize(sum11), -g_sunLight.m_dir)),
            max(g_fogParams.m_scatterColorSunExp.w, 0.0001)) * g_fogParams.m_scatterColorSunExp.xyz;
        float value12 = exp2(-(max(product7 - g_fogParams.m_scatterStartEnabled.x, 0.0) * ratio));
        float blended = lerp(1.0
            - min(exp2(-(ratio * max(product7 - g_fogParams.m_densityHeightFalloffDistance.z, 0.0))), 1.0), 1.0,
            value11);

        output.texcoord3 = float4((g_fogParams.m_colorEdgeFog.xyz * blended
            + lerp(1.0 - min(value12, 1.0), 1.0, value11) * product8) * g_fogParams.m_scatterStartEnabled.y, 1.0
            - blended * g_fogParams.m_scatterStartEnabled.y);
    }
    else
    {
        output.texcoord3 = 0.0;
    }

    return output;
}

PS_OUTPUT fxo_entry1(VS_OUTPUT input, uniform bool EnableClusteredShading, uniform int ParticleDebugMode,
    uniform int ParticleTransparencyMode)
{
    PS_OUTPUT output;

    if (g_waterLevel < input.texcoord8.y)
    {
        discard;
    }

    float value6, product, value7, value8;

    if (0.0 < input.texcoord2.x)
    {
        float4 lightmapsParticleAtlasSample = g_lightmapsParticleAtlas.Sample(SS_ATLAS_SAMPLER_shared,
            input.texcoord1.xy);
        float4 primaryParticleAtlasSample = g_primaryParticleAtlas.Sample(SS_ATLAS_SAMPLER_shared, input.texcoord0.xy);

        product = primaryParticleAtlasSample.w * input.color0.w;

        float value = min(pow(dot(float4(0.25, 0.25, 0.25, 0.25), lightmapsParticleAtlasSample), 0.625), 1.0);
        float sum = (EnableClusteredShading ? 1.0 : input.texcoord6.z) - pow(product, input.texcoord6.y)
            + (EnableClusteredShading ? input.texcoord6.z : 1.0);
        bool3 condition = 0.0 < input.texcoord9;
        float3 product1 = input.texcoord9 * input.texcoord9;
        float2 product2 = (condition.xy ? lightmapsParticleAtlasSample.xw : lightmapsParticleAtlasSample.yz)
            * product1.xy;
        float3 product3 = g_HDRParams.y * g_sunLight.m_color.xyz
            * saturate((condition.z ? value : sum) * product1.z + (product2.y + product2.x)) * input.texcoord7.y * 0.5;
        float4 primaryParticleAtlasSample1 = g_primaryParticleAtlas.SampleLevel(SS_ATLAS_SAMPLER_shared,
            float2(lerp(input.texcoord2.y, input.texcoord2.z, 1.0 - primaryParticleAtlasSample.x), input.texcoord2.w),
            0.0);
        float3 product4 = primaryParticleAtlasSample1.w * primaryParticleAtlasSample1.xyz * input.texcoord6.w;

        value6 = (product3.x + max(input.normal0.x, 0.0001) * input.texcoord6.x * value) * input.color0.x + product4.x;
        value7 = (product3.y + max(input.binormal0.x, 0.0001) * input.texcoord6.x * value) * input.color0.y
            + product4.y;
        value8 = (product3.z + max(input.tangent0.x, 0.0001) * input.texcoord6.x * value) * input.color0.z + product4.z;
    }
    else
    {
        float4 product5 = g_primaryParticleAtlas.Sample(SS_ATLAS_SAMPLER_shared, input.texcoord0.xy) * input.color0;
        float3 product6 = product5.xyz * product5.xyz;
        float3 product7 = (input.texcoord6.z + input.texcoord6.y) * (g_HDRParams.y * g_sunLight.m_color.xyz);
        float sum1 = product7.x + max(input.normal0.x, 0.0001) * input.texcoord6.x + input.texcoord6.w;
        float sum2 = product7.y + max(input.binormal0.x, 0.0001) * input.texcoord6.x + input.texcoord6.w;
        float sum3 = product7.z + max(input.tangent0.x, 0.0001) * input.texcoord6.x + input.texcoord6.w;

        if (EnableClusteredShading)
        {
            float3 direction = normalize(input.texcoord5.xyz);
            float3 transformed = mul(float4(input.texcoord8.xyz, 1.0), g_jitteredViewProjMat).xyw;
            float2 sum4 = transformed.xy / transformed.z * float2(0.5, -0.5) + 0.5;
            float sum5 = input.texcoord5.w * 0.06 + 1.0;
            uint4 localLightsFrustumSample = g_localLightsFrustum.Load(int4(int2(sum4 * g_clusterUVSize.xy),
                int(uint(log2(sum5) * 3.2295854)), 0));
            uint value1 = localLightsFrustumSample.x & 0x3ffffu;
            uint value2 = localLightsFrustumSample.x >> 18u & 127u;
            uint value3 = localLightsFrustumSample.x >> 25u;
            float3 value4 = 0.0;

            [loop]
            for (uint index = 0u; index < value2; index++)
            {
                uint lightIndexList = g_lightIndexList[value1 + index];
                float3 sum6 = g_globalOmniLights[lightIndexList].position.xyz - input.texcoord8.xyz;
                float vectorLength = length(sum6);
                float3 direction1 = normalize(sum6);
                float colour = g_globalOmniLights[lightIndexList].colour.w;
                float product8 = 0.6666667 * colour;
                float ratio = 1.0 / dot(sum6, sum6);
                float position = g_globalOmniLights[lightIndexList].position.w;
                float sum7 = position * vectorLength - position * colour;

                value4 += saturate(vectorLength < product8 ? ratio : sum7) * max(dot(direction, direction1), 0.0)
                    * g_globalOmniLights[lightIndexList].colour.xyz;
            }

            uint value5 = value1 + value2;
            uint index1 = 0u;

            [loop]
            while (index1 < value3)
            {
                uint lightIndexList1 = g_lightIndexList[value5 + index1];
                float3 sum8 = g_globalSpotLights[lightIndexList1].position.xyz - input.texcoord8.xyz;
                float dotProduct = dot(sum8, sum8);
                float vectorLength1 = length(sum8);
                float3 direction2 = normalize(sum8);
                float3 orientation = g_globalSpotLights[lightIndexList1].orientation.xyz;
                float2 product9 = 0.0 * orientation.yz;
                float2 product10 = orientation.xz * 0.0;
                float orientation1 = g_globalSpotLights[lightIndexList1].orientation.w;
                float product11 = orientation1 * 0.0;
                float sum9 = product11 + (product10.y - orientation.x);
                float sum10 = orientation1 + (product10.x - product9.x);
                float sum11 = product11 + (orientation.y - product9.y);
                float product12 = sum10 * orientation.x;
                float product13 = sum11 * orientation.y;
                float sum12 = orientation.y * sum10 - sum9 * orientation.z;
                float attenuation = g_globalSpotLights[lightIndexList1].attenuation.y;
                float attenuation1 = g_globalSpotLights[lightIndexList1].attenuation.x;
                float factor = saturate(vectorLength1 < 0.6666667 * attenuation ? 1.0 / dotProduct : attenuation1
                    * vectorLength1 - attenuation * attenuation1);
                float attenuation2 = g_globalSpotLights[lightIndexList1].attenuation.z;
                float sum13 = dot(float3(-(sum12 * 2.0 + 0.0), -((orientation.z * sum11 - product12) * 2.0 + 0.0),
                    -((orientation.x * sum9 - product13) * 2.0 + 1.0)), direction2) - attenuation2;
                float sum14 = 1.0 - attenuation2;

                index1 += 1u;
                value4 += factor * saturate(sum13 / sum14) * max(dot(direction, direction2), 0.0)
                    * g_globalSpotLights[lightIndexList1].colour.xyz;
            }

            sum1 += value4.x;
            sum2 += value4.y;
            sum3 += value4.z;
        }

        value6 = sum1 * product6.x;
        product = product5.w;
        value7 = sum2 * product6.y;
        value8 = sum3 * product6.z;
    }

    float product14 = saturate(input.texcoord8.w) * product;

    if (ParticleTransparencyMode == 0)
    {
        value6 *= product14;
        value7 *= product14;
        value8 *= product14;
    }

    float3 direction3 = normalize(input.texcoord8.xyz - g_cameraPos.xyz);
    float sum15 = g_cameraPos.y - g_waterLevel;
    float3 value9 = sum15 >= 0.0 ? g_cameraPos.xyz - sum15 * direction3 / direction3.y : 0.0;
    float sum16 = g_waterLevel - input.texcoord8.y;
    float3 sum17 = value9 - input.texcoord8.xyz;
    float vectorLength2 = length(sum17);
    float sum18 = abs(sum16) + vectorLength2;
    float product15 = -sum18 / g_rampDepth * 1.442695;
    float3 product16 = exp2(product15)
        * pow(tex2Dlod(g_rampSampler, float4(float2(saturate(sum18 / g_rampDepth), 0.5), 0.0, 0.0)).xyz, 2.2);
    float product17 = value6 * product16.x;
    float product18 = value7 * product16.y;
    float product19 = (normalize(input.texcoord8.xyz - value9).y - 1.0) * g_fogColorAndInvDepth.w;
    float value10 = min(exp2(-(vectorLength2 + sum17.y) * g_fogColorAndInvDepth.w * 1.442695), 1.0);
    float3 product20 = (exp2(vectorLength2 * product19 * 1.442695) - 1.0) / product19 * g_fogColorAndInvDepth.xyz
        * g_fogColorAndInvDepth.w;
    float value11 = min(abs(sum16) * 5.0, 1.0);
    float product21 = value11 * value11 * (3.0 - value11 * 2.0);
    float product22 = product14 * product21;

    output.sv_target0 = float4((product17 * value10 + product20.x) * product21, (product18 * value10 + product20.y)
        * product21, (value8 * product16.z * value10 + product20.z) * product21, product22);

    if (ParticleTransparencyMode == 0)
    {
        if (product14 < 0.006)
        {
            discard;
        }
    }
    else if (product14 < input.texcoord4.y)
    {
        discard;
    }

    return output;
}

PS_OUTPUT fxo_entry2(VS_OUTPUT input, uniform int ParticleDebugMode, uniform int ParticleTransparencyMode)
{
    PS_OUTPUT output;

    if (g_waterLevel < input.texcoord8.y)
    {
        discard;
    }

    float value1, product, value2, value3;

    if (0.0 < input.texcoord2.x)
    {
        float4 lightmapsParticleAtlasSample = g_lightmapsParticleAtlas.Sample(SS_ATLAS_SAMPLER_shared,
            input.texcoord1.xy);
        float4 primaryParticleAtlasSample = g_primaryParticleAtlas.Sample(SS_ATLAS_SAMPLER_shared, input.texcoord0.xy);

        product = primaryParticleAtlasSample.w * input.color0.w;

        float value = min(pow(dot(float4(0.25, 0.25, 0.25, 0.25), lightmapsParticleAtlasSample), 0.625), 1.0);
        float sum = input.texcoord6.z - pow(product, input.texcoord6.y) + 1.0;
        bool3 condition = 0.0 < input.texcoord9;
        float3 product1 = input.texcoord9 * input.texcoord9;
        float2 product2 = (condition.xy ? lightmapsParticleAtlasSample.xw : lightmapsParticleAtlasSample.yz)
            * product1.xy;
        float3 product3 = g_HDRParams.y * g_sunLight.m_color.xyz
            * saturate((condition.z ? value : sum) * product1.z + (product2.y + product2.x)) * input.texcoord7.y * 0.5;
        float4 primaryParticleAtlasSample1 = g_primaryParticleAtlas.SampleLevel(SS_ATLAS_SAMPLER_shared,
            float2(lerp(input.texcoord2.y, input.texcoord2.z, 1.0 - primaryParticleAtlasSample.x), input.texcoord2.w),
            0.0);
        float3 product4 = primaryParticleAtlasSample1.w * primaryParticleAtlasSample1.xyz * input.texcoord6.w;

        value3 = (product3.z + max(input.tangent0.x, 0.0001) * input.texcoord6.x * value) * input.color0.z + product4.z;
        value1 = (product3.x + max(input.normal0.x, 0.0001) * input.texcoord6.x * value) * input.color0.x + product4.x;
        value2 = (product3.y + max(input.binormal0.x, 0.0001) * input.texcoord6.x * value) * input.color0.y
            + product4.y;
    }
    else
    {
        float4 product5 = g_primaryParticleAtlas.Sample(SS_ATLAS_SAMPLER_shared, input.texcoord0.xy) * input.color0;
        float3 product6 = product5.xyz * product5.xyz;
        float3 product7 = (input.texcoord6.z + input.texcoord6.y) * (g_HDRParams.y * g_sunLight.m_color.xyz);

        value3 = product6.z * (product7.z + max(input.tangent0.x, 0.0001) * input.texcoord6.x + input.texcoord6.w);
        product = product5.w;
        value1 = product6.x * (product7.x + max(input.normal0.x, 0.0001) * input.texcoord6.x + input.texcoord6.w);
        value2 = product6.y * (product7.y + max(input.binormal0.x, 0.0001) * input.texcoord6.x + input.texcoord6.w);
    }

    float product8 = saturate(input.texcoord8.w) * product;

    if (ParticleTransparencyMode == 0)
    {
        value1 *= product8;
        value2 *= product8;
        value3 *= product8;
    }

    float3 direction = normalize(input.texcoord8.xyz - g_cameraPos.xyz);
    float sum1 = g_cameraPos.y - g_waterLevel;
    float3 value4 = sum1 >= 0.0 ? g_cameraPos.xyz - sum1 * direction / direction.y : 0.0;
    float sum2 = g_waterLevel - input.texcoord8.y;
    float3 sum3 = value4 - input.texcoord8.xyz;
    float vectorLength = length(sum3);
    float sum4 = abs(sum2) + vectorLength;
    float product9 = -sum4 / g_rampDepth * 1.442695;
    float3 product10 = exp2(product9)
        * pow(tex2Dlod(g_rampSampler, float4(float2(saturate(sum4 / g_rampDepth), 0.5), 0.0, 0.0)).xyz, 2.2);
    float product11 = value1 * product10.x;
    float product12 = value2 * product10.y;
    float product13 = (normalize(input.texcoord8.xyz - value4).y - 1.0) * g_fogColorAndInvDepth.w;
    float value5 = min(exp2(-(vectorLength + sum3.y) * g_fogColorAndInvDepth.w * 1.442695), 1.0);
    float3 product14 = (exp2(vectorLength * product13 * 1.442695) - 1.0) / product13 * g_fogColorAndInvDepth.xyz
        * g_fogColorAndInvDepth.w;
    float value6 = min(abs(sum2) * 5.0, 1.0);
    float product15 = value6 * value6 * (3.0 - value6 * 2.0);
    float product16 = product8 * product15;

    output.sv_target0 = float4((product11 * value5 + product14.x) * product15, (product12 * value5 + product14.y)
        * product15, (value3 * product10.z * value5 + product14.z) * product15, product16);

    if (ParticleTransparencyMode == 0)
    {
        if (product8 < 0.006)
        {
            discard;
        }
    }
    else if (product8 < input.texcoord4.y)
    {
        discard;
    }

    return output;
}

VS_OUTPUT fxo_entry3(VS_INPUT input, uniform int ParticleQuality, uniform int ShGridQuality)
{
    VS_OUTPUT output;
    float4 particlesContoursSample = g_particlesContours.Load(int(asuint(input.position0.w) + input.sv_vertexid0));
    int value = int(input.texcoord0.w);
    float3 sum = input.binormal0.xyz * particlesContoursSample.y
        + (input.normal0 * particlesContoursSample.x + input.position1.xyz);
    bool condition = 0.0 < input.texcoord8.x;
    float value1;

    if (ParticleQuality == 5 || ParticleQuality == 0 || ParticleQuality == 1)
    {
        value1 = input.texcoord1.y;
    }
    else
    {
        value1 = input.texcoord1.y - input.texcoord1.x;
    }

    float3 direction = normalize(input.normal0);
    float3 direction1 = normalize(input.binormal0.xyz);
    float3 sum1 = normalize(input.position0.xyz - g_cameraPos.xyz) * value1 + input.position0.xyz;
    bool condition1 = value != 0;
    float4 value3;

    if (!condition1)
    {
        float3 product = abs(input.texcoord0.x) / g_lodCameraPos.w * sum;
        float4 transformed = mul(float4(sum1, 1.0), g_viewProjMat);

        direction = mul(direction, (float3x3)g_invViewMat);
        direction1 = mul(direction1, (float3x3)g_invViewMat);
        value3 = float4(product.x * g_aspect_ratio + transformed.x, product.yz + transformed.yz, transformed.w);
    }
    else if (value == 2)
    {
        bool condition2 = input.texcoord0.x < 0.0;
        int value2 = 0.0 < input.texcoord0.x ? 1 : 0;
        float product1 = sqrt(1.0 - min(dot(input.texcoord0.yz, input.texcoord0.yz), 1.0))
            * float(value2 + (condition2 ? -1 : 0));
        float3 sum2 = sum1 - g_cameraPos.xyz;
        float dotProduct = dot(sum2, float3(product1, input.texcoord0.yz));
        float2 sum3 = sum2.yz - dotProduct * input.texcoord0.yz;
        float3 direction2 = normalize(float3(sum3.y, sum2.x - dotProduct * product1, sum3.x));
        float2 product2 = input.texcoord0.yz * direction2.xy;
        float sum5 = direction2.x * product1 - product2.y;
        float2 product3 = direction2.yz * input.texcoord0.yz;
        float sum4 = product3.y - product2.x;
        float sum6 = product3.x - product1 * direction2.z;
        float product4 = sum.y * product1;
        float2 product5 = sum.y * input.texcoord0.yz;

        direction = normalize(float3(product1, input.texcoord0.yz));
        direction1 = normalize(float3(sum4, sum5, sum6));
        value3 = mul(float4(float3(sum1.x + (sum4 * sum.x + product4), sum1.y + (sum5 * sum.x + product5.x), sum1.z
            + (sum6 * sum.x + product5.y)), 1.0), g_viewProjMat);
    }
    else
    {
        value3 = mul(float4(sum * abs(input.texcoord0.x) + sum1, 1.0), g_viewProjMat);
    }

    float value4, value5, value6;

    if (condition)
    {
        float3 sum7 = direction * direction1.yzx - direction.yzx * direction1;

        value4 = dot(direction, -g_sunLight.m_dir);
        value5 = dot(direction1, -g_sunLight.m_dir);
        value6 = dot(dot(sum7.yzx, -g_cameraDir) < 0.0 ? -sum7.yzx : sum7.yzx, -g_sunLight.m_dir);
    }
    else
    {
        value4 = 0.0;
        value5 = 0.0;
        value6 = 0.0;
    }

    float value9, value7, value8;

    if (!condition1)
    {
        float factor = saturate((value3.w * min(max(g_cameraPos.w, 0.125), 1.0) - input.texcoord1.z)
            / (input.texcoord1.w - input.texcoord1.z + 0.01));

        value9 = value3.z - value3.w * (0.0001 >= factor ? 1.0 : 0.0);
        value7 = factor * input.color0.w;
        value8 = 1.0;
    }
    else
    {
        if (value == 2)
        {
            float dotProduct1 = dot(direction.yzx * direction1.zxy - direction.zxy * direction1.yzx,
                normalize(g_cameraPos.xyz - input.position0.xyz));
            float sum8 = 1.0 - abs(dotProduct1);
            float factor1 = saturate(1.0 / (input.texcoord2.w * 0.66)
                * (sum8 / (abs(dotProduct1) + 0.001) - input.texcoord2.w * 0.66));

            value7 = (1.0 - (3.0 - factor1 * 2.0) * (factor1 * factor1)) * input.color0.w;
            value8 = (value3.w * min(max(g_cameraPos.w, 0.125), 1.0) - input.texcoord1.z)
                / (input.texcoord1.w - input.texcoord1.z + 0.01);
        }
        else
        {
            float dotProduct2 = dot(direction.yzx * direction1.zxy - direction.zxy * direction1.yzx,
                normalize(g_cameraPos.xyz - input.position0.xyz));
            float sum9 = 1.0 - abs(dotProduct2);
            float factor2 = saturate(1.0 / (input.texcoord2.w * 0.66)
                * (sum9 / (abs(dotProduct2) + 0.001) - input.texcoord2.w * 0.66));

            value7 = (1.0 - (3.0 - factor2 * 2.0) * (factor2 * factor2)) * input.color0.w;
            value8 = 1.0;
        }

        value9 = value3.z;
    }

    float3 sum10 = value3.w * g_invViewProjMat[3].xyz + mul(float3(value3.xy, value9), (float3x3)g_invViewProjMat);

    output.sv_position0 = float4(value3.xy, value9, value3.w);
    output.texcoord0 = input.tangent0.xyxy * particlesContoursSample.xyxy + input.texcoord6;
    output.texcoord1 = input.tangent0.zwzw * particlesContoursSample.xyxy + input.texcoord7;
    output.texcoord2 = float4(condition ? 1.0 : 0.0, input.texcoord8.yzw);
    output.color0 = float4(input.color0.xyz * g_color_multiplier, value7);
    output.texcoord4 = float4(input.texcoord2.xy, saturate(input.texcoord2.z), input.binormal0.w);

    if (ParticleQuality == 5 || ParticleQuality == 0 || ParticleQuality == 1)
    {
        output.texcoord5.xyz = float3(0.0, 1.0, 0.0);
    }
    else
    {
        output.texcoord5.xyz = sum10 - (g_cameraDir * (abs(input.texcoord0.x) * input.texcoord4.x) + sum1);
    }

    output.texcoord5.w = value3.w;
    output.texcoord6 = float4(input.texcoord3.x * g_PSLightMult.m_PsIndirLightMultDeferred, input.texcoord3.yz
        * g_PSLightMult.m_PsDirLightMultDeferred, input.texcoord3.w * g_PSLightMult.m_PsIllumMultDeferred);
    output.texcoord7 = float4(input.texcoord4.x, input.texcoord4.y * g_PSLightMult.m_PsDirLightMultDeferred,
        input.texcoord4.z, input.texcoord1.x);
    output.texcoord8 = float4(sum10, value8);
    output.texcoord9 = float3(value4, value5, value6);
    output.texcoord10 = input.texcoord5;

    float blended;
    float2 sum11;
    float4 product6;

    if ((ParticleQuality == 3 || ParticleQuality == 4) && ShGridQuality != 3)
    {
        sum11 = sum10.xz * g_shGridSize.zw - g_shGridSize.xy;
        product6 = 1.0 / fxo_size_g_shGrid3D(0u).z * float4(0.5, 1.5, 2.5, 6.5);

        float4 shGrid3DSample = g_shGrid3D.SampleLevel(g_SH3DSml_shared, float3(sum11, product6.w), 0.0);
        bool2 condition3 = sum11 < 0.0;
        bool2 condition4 = 1.0 < sum11;
        bool condition5 = condition4.y || condition4.x;

        blended = lerp(saturate((sum10.y - shGrid3DSample.w) * g_shGridFade), 1.0, condition5 || condition3.y
            || condition3.x ? 1.0 : 0.0);
    }

    if (ParticleQuality != 5)
    {
        float4 factor3 = saturate((input.position0.xzxz - g_fogParams.m_innerBB) * g_fogParams.m_outerBB);
        float2 value10 = max(factor3.yw, factor3.xz);
        float value11 = 0.0 != g_fogParams.m_colorEdgeFog.w
            ? saturate((g_fogParams.m_scatterStartEnabled.z - input.position0.y * 0.001)
            * g_fogParams.m_scatterStartEnabled.w) * max(value10.y, value10.x) : 0.0;
        float3 sum12 = input.position0.xyz - g_fogParams.m_centerPosition.xyz;
        float dotProduct3 = dot(sum12, sum12);
        float product7 = (0.001 < abs(sum12.y) ? sum12.y : 0.001) * g_fogParams.m_densityHeightFalloffDistance.y;
        float ratio = (1.0 - exp2(-product7)) * g_fogParamsView.x / product7;
        float product8 = dotProduct3 * rsqrt(dotProduct3);
        float3 product9 = pow(saturate(dot(normalize(sum12), -g_sunLight.m_dir)),
            max(g_fogParams.m_scatterColorSunExp.w, 0.0001)) * g_fogParams.m_scatterColorSunExp.xyz;
        float value12 = exp2(-(max(product8 - g_fogParams.m_scatterStartEnabled.x, 0.0) * ratio));
        float blended1 = lerp(1.0
            - min(exp2(-(ratio * max(product8 - g_fogParams.m_densityHeightFalloffDistance.z, 0.0))), 1.0), 1.0,
            value11);

        output.texcoord3 = float4((g_fogParams.m_colorEdgeFog.xyz * blended1
            + lerp(1.0 - min(value12, 1.0), 1.0, value11) * product9) * g_fogParams.m_scatterStartEnabled.y, 1.0
            - blended1 * g_fogParams.m_scatterStartEnabled.y);
    }
    else
    {
        output.texcoord3 = 0.0;
    }

    if (ParticleQuality == 5 || ParticleQuality == 0 || ParticleQuality == 1 || ParticleQuality == 2
        || ShGridQuality == 3)
    {
        output.normal0 = g_sh9[0];
    }
    else
    {
        output.normal0 = lerp(g_shGrid3D.SampleLevel(g_SH3DSml_shared, float3(sum11, product6.x), 0.0), g_sh9[0],
            blended);
        output.binormal0 = lerp(g_shGrid3D.SampleLevel(g_SH3DSml_shared, float3(sum11, product6.y), 0.0), g_sh9[1],
            blended);
    }

    if (ParticleQuality == 5 || ParticleQuality == 0 || ParticleQuality == 1 || ParticleQuality == 2
        || ShGridQuality == 3)
    {
        output.binormal0 = g_sh9[1];
        output.tangent0 = g_sh9[2];
    }
    else
    {
        output.tangent0 = lerp(g_shGrid3D.SampleLevel(g_SH3DSml_shared, float3(sum11, product6.z), 0.0), g_sh9[2],
            blended);
    }

    return output;
}

PS_OUTPUT fxo_entry4(VS_OUTPUT input, uniform bool EnableClusteredShading, uniform int ParticleQuality,
    uniform int ParticleTransparencyMode)
{
    PS_OUTPUT output;

    if (g_waterLevel < input.texcoord8.y)
    {
        discard;
    }

    float3 direction3 = normalize(input.texcoord8.xyz - g_cameraPos.xyz);
    float sum18 = g_cameraPos.y - g_waterLevel;
    float3 value19 = sum18 >= 0.0 ? g_cameraPos.xyz - sum18 * direction3 / direction3.y : 0.0;
    float sum19 = g_waterLevel - input.texcoord8.y;
    float3 sum20 = value19 - input.texcoord8.xyz;
    float vectorLength2 = length(sum20);
    float sum21 = abs(sum19) + vectorLength2;
    float product22 = -sum21 / g_rampDepth * 1.442695;
    float3 product23 = exp2(product22)
        * pow(tex2Dlod(g_rampSampler, float4(float2(saturate(sum21 / g_rampDepth), 0.5), 0.0, 0.0)).xyz, 2.2);
    float product24 = (normalize(input.texcoord8.xyz - value19).y - 1.0) * g_fogColorAndInvDepth.w;
    float value20 = min(exp2(-(vectorLength2 + sum20.y) * g_fogColorAndInvDepth.w * 1.442695), 1.0);
    float3 product25 = (exp2(vectorLength2 * product24 * 1.442695) - 1.0) / product24 * g_fogColorAndInvDepth.xyz
        * g_fogColorAndInvDepth.w;
    float value21 = min(abs(sum19) * 5.0, 1.0);
    float product26 = value21 * value21 * (3.0 - value21 * 2.0);
    float sum17;
    float2 product21;
    float3 direction;

    if (ParticleQuality == 2 || ParticleQuality == 3 || ParticleQuality == 4)
    {
        direction = normalize(input.texcoord5.xyz);

        if (ParticleTransparencyMode == 0)
        {
            sum17 = input.texcoord7.w * 2.0;
            product21 = input.sv_position0.xy * g_screen.zw;
        }
    }

    float product2, value17, value15, value16, value14;

    if (0.0 < input.texcoord2.x)
    {
        float value;

        if (ParticleQuality == 5 || ParticleQuality == 0 || ParticleQuality == 1)
        {
            value = input.normal0.x;
        }
        else
        {
            value = dot(input.normal0, float4(1.0, direction.yzx));
        }

        float value1;

        if (ParticleQuality == 5 || ParticleQuality == 0 || ParticleQuality == 1)
        {
            value1 = input.binormal0.x;
        }
        else
        {
            value1 = dot(input.binormal0, float4(1.0, direction.yzx));
        }

        float value2;

        if (ParticleQuality == 5 || ParticleQuality == 0 || ParticleQuality == 1)
        {
            value2 = input.tangent0.x;
        }
        else
        {
            value2 = dot(input.tangent0, float4(1.0, direction.yzx));
        }

        float4 lightmapsParticleAtlasSample = g_lightmapsParticleAtlas.Sample(SS_ATLAS_SAMPLER_shared,
            input.texcoord1.xy);
        float4 primaryParticleAtlasSample1 = g_primaryParticleAtlas.Sample(SS_ATLAS_SAMPLER_shared, input.texcoord0.xy);
        bool3 condition1 = 0.0 < input.texcoord9;
        float3 product3 = input.texcoord9 * input.texcoord9;
        float3 product5 = g_HDRParams.y * g_sunLight.m_color.xyz;
        float2 primaryParticleAtlasXw;
        float4 lightmapsParticleAtlasXyzw;

        if (ParticleQuality == 1 || ParticleQuality == 2 || ParticleQuality == 3 || ParticleQuality == 4)
        {
            bool condition = abs(input.texcoord4.w) < mvEps;

            if (condition)
            {
                lightmapsParticleAtlasXyzw = lerp(lightmapsParticleAtlasSample,
                    g_lightmapsParticleAtlas.Sample(SS_ATLAS_SAMPLER_shared, input.texcoord1.zw), input.texcoord4.z);
            }
            else
            {
                lightmapsParticleAtlasXyzw = 0.0;
            }

            if (!condition)
            {
                float4 primaryParticleAtlasSample = g_primaryParticleAtlas.Sample(SS_ATLAS_SAMPLER_shared,
                    input.texcoord0.xy);
                float2 product = input.texcoord4.w / float2(fxo_size_g_lightmapsParticleAtlas_uint(0u).xy)
                    * (primaryParticleAtlasSample.yz * 2.0 - 1.0);
                float2 sum = product * input.texcoord4.z + input.texcoord1.xy;

                lightmapsParticleAtlasXyzw = lerp(g_lightmapsParticleAtlas.Sample(SS_ATLAS_SAMPLER_shared, sum),
                    g_lightmapsParticleAtlas.Sample(SS_ATLAS_SAMPLER_shared, input.texcoord1.zw - product
                    * (1.0 - input.texcoord4.z)), input.texcoord4.z);
            }

            if (condition)
            {
                primaryParticleAtlasXw = lerp(primaryParticleAtlasSample1.xw,
                    g_primaryParticleAtlas.Sample(SS_ATLAS_SAMPLER_shared, input.texcoord0.zw).xw, input.texcoord4.z);
            }
            else
            {
                primaryParticleAtlasXw = 0.0;
            }

            if (!condition)
            {
                float2 product1 = (primaryParticleAtlasSample1.yz * 2.0 - 1.0)
                    * (input.texcoord4.w / float2(fxo_size_g_primaryParticleAtlas_uint(0u).xy));
                float2 sum1 = product1 * input.texcoord4.z + input.texcoord0.xy;

                primaryParticleAtlasXw = lerp(g_primaryParticleAtlas.Sample(SS_ATLAS_SAMPLER_shared, sum1).xw,
                    g_primaryParticleAtlas.Sample(SS_ATLAS_SAMPLER_shared, input.texcoord0.zw - product1
                    * (1.0 - input.texcoord4.z)).xw, input.texcoord4.z);
            }
        }
        else
        {
            lightmapsParticleAtlasXyzw = lightmapsParticleAtlasSample;
            primaryParticleAtlasXw = primaryParticleAtlasSample1.xw;
        }

        product2 = primaryParticleAtlasXw.y * input.color0.w;

        float value3 = min(pow(dot(float4(0.25, 0.25, 0.25, 0.25), lightmapsParticleAtlasXyzw), 0.625), 1.0);
        float sum2 = ((ParticleQuality == 1 && !EnableClusteredShading || EnableClusteredShading
            && (ParticleQuality == 5 || ParticleQuality == 0) || ParticleQuality == 0 && ParticleTransparencyMode == 0)
            ? 1.0 : input.texcoord6.z) - pow(product2, input.texcoord6.y);
        float2 value4;

        if (ParticleQuality == 5 || ParticleQuality == 0)
        {
            value4 = condition1.xy ? lightmapsParticleAtlasSample.xw : lightmapsParticleAtlasSample.yz;
        }
        else
        {
            value4 = condition1.xy ? lightmapsParticleAtlasXyzw.xw : lightmapsParticleAtlasXyzw.yz;
        }

        float2 product4 = value4 * product3.xy;
        float3 product6 = product5
            * saturate((condition1.z ? value3 : sum2
            + ((ParticleQuality == 1 && !EnableClusteredShading || EnableClusteredShading
            && (ParticleQuality == 5 || ParticleQuality == 0) || ParticleQuality == 0 && ParticleTransparencyMode == 0)
            ? input.texcoord6.z : 1.0)) * product3.z + (product4.y + product4.x)) * input.texcoord7.y * 0.5;
        float4 primaryParticleAtlasSample2 = g_primaryParticleAtlas.SampleLevel(SS_ATLAS_SAMPLER_shared,
            float2(lerp(input.texcoord2.y, input.texcoord2.z, 1.0 - primaryParticleAtlasXw.x), input.texcoord2.w), 0.0);
        float3 product7 = primaryParticleAtlasSample2.w * primaryParticleAtlasSample2.xyz * input.texcoord6.w;

        value17 = product2;
        value15 = (product6.y + max(value1, 0.0001) * input.texcoord6.x * value3) * input.color0.y + product7.y;
        value16 = (product6.z + max(value2, 0.0001) * input.texcoord6.x * value3) * input.color0.z + product7.z;
        value14 = (product6.x + max(value, 0.0001) * input.texcoord6.x * value3) * input.color0.x + product7.x;
    }
    else
    {
        float4 primaryParticleAtlasSample3 = g_primaryParticleAtlas.Sample(SS_ATLAS_SAMPLER_shared, input.texcoord0.xy);
        float3 product11 = g_HDRParams.y * g_sunLight.m_color.xyz;
        float value6;

        if (ParticleQuality == 5 || ParticleQuality == 0 || ParticleQuality == 1)
        {
            value6 = input.normal0.x;
        }
        else
        {
            value6 = dot(input.normal0, float4(1.0, direction.yzx));
        }

        float value7;

        if (ParticleQuality == 5 || ParticleQuality == 0 || ParticleQuality == 1)
        {
            value7 = input.binormal0.x;
        }
        else
        {
            value7 = dot(input.binormal0, float4(1.0, direction.yzx));
        }

        float dotProduct3, value8;

        if (ParticleQuality == 5 || ParticleQuality == 0 || ParticleQuality == 1)
        {
            value8 = input.tangent0.x;
        }
        else
        {
            value8 = dot(input.tangent0, float4(1.0, direction.yzx));

            if (ParticleQuality == 4)
            {
                float dotProduct = dot(direction, -g_cameraDir);

                dotProduct3 = dot(normalize(g_cameraDir * (dotProduct * 2.0) + direction), -g_sunLight.m_dir);
            }
        }

        float dotProduct1, product10;
        float3 product19;
        float4 primaryParticleAtlasXyzw;

        if (ParticleQuality == 1 || ParticleQuality == 2 || ParticleQuality == 3 || ParticleQuality == 4)
        {
            primaryParticleAtlasXyzw = lerp(primaryParticleAtlasSample3,
                g_primaryParticleAtlas.Sample(SS_ATLAS_SAMPLER_shared, input.texcoord0.zw), input.texcoord4.z);

            if (ParticleQuality == 2 || ParticleQuality == 3 || ParticleQuality == 4)
            {
                dotProduct1 = dot(direction, -g_sunLight.m_dir);
                product10 = dotProduct1 * -1.0;

                if (ParticleQuality == 4)
                {
                    product19 = pow(saturate(dotProduct3), input.texcoord10.z + 0.0001)
                        * saturate(input.texcoord10.x - primaryParticleAtlasXyzw.w) * input.texcoord10.y * product11;
                }
            }
        }

        float3 value12;

        if (EnableClusteredShading)
        {
            if (ParticleQuality == 5 || ParticleQuality == 0 || ParticleQuality == 1)
            {
                direction = normalize(input.texcoord5.xyz);
            }

            float3 transformed = mul(float4(input.texcoord8.xyz, 1.0), g_jitteredViewProjMat).xyw;
            float2 sum6 = transformed.xy / transformed.z * float2(0.5, -0.5) + 0.5;
            float sum7 = input.texcoord5.w * 0.06 + 1.0;
            uint4 localLightsFrustumSample = g_localLightsFrustum.Load(int4(int2(sum6 * g_clusterUVSize.xy),
                int(uint(log2(sum7) * 3.2295854)), 0));
            uint value9 = localLightsFrustumSample.x & 0x3ffffu;
            uint value10 = localLightsFrustumSample.x >> 18u & 127u;
            uint value11 = localLightsFrustumSample.x >> 25u;

            value12 = 0.0;

            [loop]
            for (uint index = 0u; index < value10; index++)
            {
                uint lightIndexList = g_lightIndexList[value9 + index];
                float3 sum8 = g_globalOmniLights[lightIndexList].position.xyz - input.texcoord8.xyz;
                float vectorLength = length(sum8);
                float3 direction1 = normalize(sum8);
                float colour = g_globalOmniLights[lightIndexList].colour.w;
                float product13 = 0.6666667 * colour;
                float ratio = 1.0 / dot(sum8, sum8);
                float position = g_globalOmniLights[lightIndexList].position.w;
                float sum9 = position * vectorLength - position * colour;

                value12 += saturate(vectorLength < product13 ? ratio : sum9) * max(dot(direction, direction1), 0.0)
                    * g_globalOmniLights[lightIndexList].colour.xyz;
            }

            uint value13 = value9 + value10;
            uint index1 = 0u;

            [loop]
            while (index1 < value11)
            {
                uint lightIndexList1 = g_lightIndexList[value13 + index1];
                float3 sum10 = g_globalSpotLights[lightIndexList1].position.xyz - input.texcoord8.xyz;
                float dotProduct2 = dot(sum10, sum10);
                float vectorLength1 = length(sum10);
                float3 direction2 = normalize(sum10);
                float3 orientation = g_globalSpotLights[lightIndexList1].orientation.xyz;
                float2 product14 = 0.0 * orientation.yz;
                float2 product15 = orientation.xz * 0.0;
                float orientation1 = g_globalSpotLights[lightIndexList1].orientation.w;
                float product16 = orientation1 * 0.0;
                float sum11 = product16 + (product15.y - orientation.x);
                float sum12 = orientation1 + (product15.x - product14.x);
                float sum13 = product16 + (orientation.y - product14.y);
                float product17 = sum12 * orientation.x;
                float product18 = sum13 * orientation.y;
                float sum14 = orientation.y * sum12 - sum11 * orientation.z;
                float attenuation = g_globalSpotLights[lightIndexList1].attenuation.y;
                float attenuation1 = g_globalSpotLights[lightIndexList1].attenuation.x;
                float factor = saturate(vectorLength1 < 0.6666667 * attenuation ? 1.0 / dotProduct2 : attenuation1
                    * vectorLength1 - attenuation * attenuation1);
                float attenuation2 = g_globalSpotLights[lightIndexList1].attenuation.z;
                float sum15 = dot(float3(-(sum14 * 2.0 + 0.0), -((orientation.z * sum13 - product17) * 2.0 + 0.0),
                    -((orientation.x * sum11 - product18) * 2.0 + 1.0)), direction2) - attenuation2;
                float sum16 = 1.0 - attenuation2;

                index1 += 1u;
                value12 += factor * saturate(sum15 / sum16) * max(dot(direction, direction2), 0.0)
                    * g_globalSpotLights[lightIndexList1].colour.xyz;
            }
        }

        if (ParticleQuality == 5 || ParticleQuality == 0)
        {
            primaryParticleAtlasXyzw = primaryParticleAtlasSample3;
        }

        float4 product8 = primaryParticleAtlasXyzw * input.color0;
        float3 product9 = product8.xyz * product8.xyz;
        float value5;

        if (ParticleQuality == 5 || ParticleQuality == 0 || ParticleQuality == 1)
        {
            value5 = input.texcoord6.z + input.texcoord6.y;
        }
        else
        {
            value5 = saturate(dotProduct1) * input.texcoord7.y
                + (input.texcoord6.y * (1.0 - pow(saturate(product10), input.texcoord7.z + 0.0001))
                + input.texcoord6.z);
        }

        float3 product12 = value5 * product11;
        float sum3 = product12.x + max(value6, 0.0001) * input.texcoord6.x + input.texcoord6.w;
        float sum4 = product12.y + max(value7, 0.0001) * input.texcoord6.x + input.texcoord6.w;
        float sum5 = product12.z + max(value8, 0.0001) * input.texcoord6.x + input.texcoord6.w;

        if (EnableClusteredShading)
        {
            sum3 += value12.x;
            sum4 += value12.y;
            sum5 += value12.z;
        }

        if (ParticleQuality == 4)
        {
            sum3 += product19.x;
            sum4 += product19.y;
            sum5 += product19.z;

            if (ParticleTransparencyMode == 0)
            {
                product2 = primaryParticleAtlasXyzw.w;
            }
        }

        value17 = product8.w;
        value15 = sum4 * product9.y;
        value16 = sum5 * product9.z;
        value14 = sum3 * product9.x;
    }

    float product20 = saturate(input.texcoord8.w) * value17;
    float value18;

    if (ParticleTransparencyMode == 0)
    {
        if (product20 < 0.006)
        {
            discard;
        }

        if (ParticleQuality == 2 || ParticleQuality == 3)
        {
            value18 = input.texcoord5.w;
        }
        else if (ParticleQuality == 4)
        {
            value18 = (1.0 - product2) * input.texcoord7.w + input.texcoord5.w;
        }
    }
    else if (product20 < input.texcoord4.y)
    {
        discard;
    }

    if (ParticleTransparencyMode == 0)
    {
        if (ParticleQuality == 2 || ParticleQuality == 3 || ParticleQuality == 4)
        {
            product20 *= saturate(rcp(sum17)
                * (tex2Dlod(g_hierarchicalZMapSampler, float4(product21, 0.0, 0.0)).x * g_farNearPlane.x - value18));
        }

        value14 *= product20;
        value15 *= product20;
        value16 *= product20;
    }

    float product27 = (value14 * product23.x * value20 + product25.x) * product26;
    float product28 = (value15 * product23.y * value20 + product25.y) * product26;
    float product29 = (value16 * product23.z * value20 + product25.z) * product26;
    float product30 = product20 * product26;

    output.sv_target0.w = product30;

    float3 value22;

    if (ParticleQuality != 5 && ParticleTransparencyMode == 0)
    {
        value22 = product30 * input.texcoord3.xyz;
    }
    else if (ParticleQuality != 5)
    {
        value22 = input.texcoord3.xyz;
    }

    if (ParticleQuality != 5)
    {
        output.sv_target0.xyz = float3(product27 * input.texcoord3.w + value22.x, product28 * input.texcoord3.w
            + value22.y, product29 * input.texcoord3.w + value22.z);
    }
    else
    {
        output.sv_target0.xyz = float3(product27, product28, product29);
    }

    return output;
}

PS_OUTPUT fxo_entry5(VS_OUTPUT input, uniform int ParticleQuality, uniform int ParticleTransparencyMode)
{
    PS_OUTPUT output;

    if (g_waterLevel < input.texcoord8.y)
    {
        discard;
    }

    float3 direction1 = normalize(input.texcoord8.xyz - g_cameraPos.xyz);
    float sum7 = g_cameraPos.y - g_waterLevel;
    float3 value14 = sum7 >= 0.0 ? g_cameraPos.xyz - sum7 * direction1 / direction1.y : 0.0;
    float sum8 = g_waterLevel - input.texcoord8.y;
    float3 sum9 = value14 - input.texcoord8.xyz;
    float vectorLength = length(sum9);
    float sum10 = abs(sum8) + vectorLength;
    float product16 = -sum10 / g_rampDepth * 1.442695;
    float3 product17 = exp2(product16)
        * pow(tex2Dlod(g_rampSampler, float4(float2(saturate(sum10 / g_rampDepth), 0.5), 0.0, 0.0)).xyz, 2.2);
    float product18 = (normalize(input.texcoord8.xyz - value14).y - 1.0) * g_fogColorAndInvDepth.w;
    float value15 = min(exp2(-(vectorLength + sum9.y) * g_fogColorAndInvDepth.w * 1.442695), 1.0);
    float3 product19 = (exp2(vectorLength * product18 * 1.442695) - 1.0) / product18 * g_fogColorAndInvDepth.xyz
        * g_fogColorAndInvDepth.w;
    float value16 = min(abs(sum8) * 5.0, 1.0);
    float product20 = value16 * value16 * (3.0 - value16 * 2.0);
    float sum6;
    float2 product15;
    float3 direction;

    if (ParticleQuality == 2 || ParticleQuality == 3 || ParticleQuality == 4)
    {
        direction = normalize(input.texcoord5.xyz);

        if (ParticleTransparencyMode == 0)
        {
            sum6 = input.texcoord7.w * 2.0;
            product15 = input.sv_position0.xy * g_screen.zw;
        }
    }

    float product2, value12, value10, value11, value9;

    if (0.0 < input.texcoord2.x)
    {
        float value;

        if (ParticleQuality == 5 || ParticleQuality == 0 || ParticleQuality == 1)
        {
            value = input.normal0.x;
        }
        else
        {
            value = dot(input.normal0, float4(1.0, direction.yzx));
        }

        float value1;

        if (ParticleQuality == 5 || ParticleQuality == 0 || ParticleQuality == 1)
        {
            value1 = input.binormal0.x;
        }
        else
        {
            value1 = dot(input.binormal0, float4(1.0, direction.yzx));
        }

        float value2;

        if (ParticleQuality == 5 || ParticleQuality == 0 || ParticleQuality == 1)
        {
            value2 = input.tangent0.x;
        }
        else
        {
            value2 = dot(input.tangent0, float4(1.0, direction.yzx));
        }

        float4 lightmapsParticleAtlasSample = g_lightmapsParticleAtlas.Sample(SS_ATLAS_SAMPLER_shared,
            input.texcoord1.xy);
        float4 primaryParticleAtlasSample1 = g_primaryParticleAtlas.Sample(SS_ATLAS_SAMPLER_shared, input.texcoord0.xy);
        bool3 condition1 = 0.0 < input.texcoord9;
        float3 product3 = input.texcoord9 * input.texcoord9;
        float3 product5 = g_HDRParams.y * g_sunLight.m_color.xyz;
        float2 primaryParticleAtlasXw;
        float4 lightmapsParticleAtlasXyzw;

        if (ParticleQuality == 1 || ParticleQuality == 2 || ParticleQuality == 3 || ParticleQuality == 4)
        {
            bool condition = abs(input.texcoord4.w) < mvEps;

            if (condition)
            {
                lightmapsParticleAtlasXyzw = lerp(lightmapsParticleAtlasSample,
                    g_lightmapsParticleAtlas.Sample(SS_ATLAS_SAMPLER_shared, input.texcoord1.zw), input.texcoord4.z);
            }
            else
            {
                lightmapsParticleAtlasXyzw = 0.0;
            }

            if (!condition)
            {
                float4 primaryParticleAtlasSample = g_primaryParticleAtlas.Sample(SS_ATLAS_SAMPLER_shared,
                    input.texcoord0.xy);
                float2 product = input.texcoord4.w / float2(fxo_size_g_lightmapsParticleAtlas_uint(0u).xy)
                    * (primaryParticleAtlasSample.yz * 2.0 - 1.0);
                float2 sum = product * input.texcoord4.z + input.texcoord1.xy;

                lightmapsParticleAtlasXyzw = lerp(g_lightmapsParticleAtlas.Sample(SS_ATLAS_SAMPLER_shared, sum),
                    g_lightmapsParticleAtlas.Sample(SS_ATLAS_SAMPLER_shared, input.texcoord1.zw - product
                    * (1.0 - input.texcoord4.z)), input.texcoord4.z);
            }

            if (condition)
            {
                primaryParticleAtlasXw = lerp(primaryParticleAtlasSample1.xw,
                    g_primaryParticleAtlas.Sample(SS_ATLAS_SAMPLER_shared, input.texcoord0.zw).xw, input.texcoord4.z);
            }
            else
            {
                primaryParticleAtlasXw = 0.0;
            }

            if (!condition)
            {
                float2 product1 = (primaryParticleAtlasSample1.yz * 2.0 - 1.0)
                    * (input.texcoord4.w / float2(fxo_size_g_primaryParticleAtlas_uint(0u).xy));
                float2 sum1 = product1 * input.texcoord4.z + input.texcoord0.xy;

                primaryParticleAtlasXw = lerp(g_primaryParticleAtlas.Sample(SS_ATLAS_SAMPLER_shared, sum1).xw,
                    g_primaryParticleAtlas.Sample(SS_ATLAS_SAMPLER_shared, input.texcoord0.zw - product1
                    * (1.0 - input.texcoord4.z)).xw, input.texcoord4.z);
            }
        }
        else
        {
            lightmapsParticleAtlasXyzw = lightmapsParticleAtlasSample;
            primaryParticleAtlasXw = primaryParticleAtlasSample1.xw;
        }

        product2 = primaryParticleAtlasXw.y * input.color0.w;

        float value3 = min(pow(dot(float4(0.25, 0.25, 0.25, 0.25), lightmapsParticleAtlasXyzw), 0.625), 1.0);
        float sum2 = ((ParticleQuality == 0 && ParticleTransparencyMode == 1 || ParticleQuality >= 2)
            ? input.texcoord6.z : 1.0) - pow(product2, input.texcoord6.y);
        float2 value4;

        if (ParticleQuality == 5 || ParticleQuality == 0)
        {
            value4 = condition1.xy ? lightmapsParticleAtlasSample.xw : lightmapsParticleAtlasSample.yz;
        }
        else
        {
            value4 = condition1.xy ? lightmapsParticleAtlasXyzw.xw : lightmapsParticleAtlasXyzw.yz;
        }

        float2 product4 = value4 * product3.xy;
        float3 product6 = product5
            * saturate((condition1.z ? value3 : sum2
            + ((ParticleQuality == 0 && ParticleTransparencyMode == 1 || ParticleQuality >= 2) ? 1.0
            : input.texcoord6.z)) * product3.z + (product4.y + product4.x)) * input.texcoord7.y * 0.5;
        float4 primaryParticleAtlasSample2 = g_primaryParticleAtlas.SampleLevel(SS_ATLAS_SAMPLER_shared,
            float2(lerp(input.texcoord2.y, input.texcoord2.z, 1.0 - primaryParticleAtlasXw.x), input.texcoord2.w), 0.0);
        float3 product7 = primaryParticleAtlasSample2.w * primaryParticleAtlasSample2.xyz * input.texcoord6.w;

        value12 = product2;
        value10 = (product6.y + max(value1, 0.0001) * input.texcoord6.x * value3) * input.color0.y + product7.y;
        value11 = (product6.z + max(value2, 0.0001) * input.texcoord6.x * value3) * input.color0.z + product7.z;
        value9 = (product6.x + max(value, 0.0001) * input.texcoord6.x * value3) * input.color0.x + product7.x;
    }
    else
    {
        float4 primaryParticleAtlasSample3 = g_primaryParticleAtlas.Sample(SS_ATLAS_SAMPLER_shared, input.texcoord0.xy);
        float3 product11 = g_HDRParams.y * g_sunLight.m_color.xyz;
        float value6;

        if (ParticleQuality == 5 || ParticleQuality == 0 || ParticleQuality == 1)
        {
            value6 = input.normal0.x;
        }
        else
        {
            value6 = dot(input.normal0, float4(1.0, direction.yzx));
        }

        float value7;

        if (ParticleQuality == 5 || ParticleQuality == 0 || ParticleQuality == 1)
        {
            value7 = input.binormal0.x;
        }
        else
        {
            value7 = dot(input.binormal0, float4(1.0, direction.yzx));
        }

        float dotProduct2, value8;

        if (ParticleQuality == 5 || ParticleQuality == 0 || ParticleQuality == 1)
        {
            value8 = input.tangent0.x;
        }
        else
        {
            value8 = dot(input.tangent0, float4(1.0, direction.yzx));

            if (ParticleQuality == 4)
            {
                float dotProduct = dot(direction, -g_cameraDir);

                dotProduct2 = dot(normalize(g_cameraDir * (dotProduct * 2.0) + direction), -g_sunLight.m_dir);
            }
        }

        float dotProduct1, product10;
        float3 product13;
        float4 primaryParticleAtlasXyzw;

        if (ParticleQuality == 1 || ParticleQuality == 2 || ParticleQuality == 3 || ParticleQuality == 4)
        {
            primaryParticleAtlasXyzw = lerp(primaryParticleAtlasSample3,
                g_primaryParticleAtlas.Sample(SS_ATLAS_SAMPLER_shared, input.texcoord0.zw), input.texcoord4.z);

            if (ParticleQuality == 2 || ParticleQuality == 3 || ParticleQuality == 4)
            {
                dotProduct1 = dot(direction, -g_sunLight.m_dir);
                product10 = dotProduct1 * -1.0;

                if (ParticleQuality == 4)
                {
                    product13 = pow(saturate(dotProduct2), input.texcoord10.z + 0.0001)
                        * saturate(input.texcoord10.x - primaryParticleAtlasXyzw.w) * input.texcoord10.y * product11;
                }
            }
        }
        else
        {
            primaryParticleAtlasXyzw = primaryParticleAtlasSample3;
        }

        float4 product8 = primaryParticleAtlasXyzw * input.color0;
        float3 product9 = product8.xyz * product8.xyz;
        float value5;

        if (ParticleQuality == 5 || ParticleQuality == 0 || ParticleQuality == 1)
        {
            value5 = input.texcoord6.z + input.texcoord6.y;
        }
        else
        {
            value5 = saturate(dotProduct1) * input.texcoord7.y
                + (input.texcoord6.y * (1.0 - pow(saturate(product10), input.texcoord7.z + 0.0001))
                + input.texcoord6.z);
        }

        float3 product12 = value5 * product11;
        float sum3 = product12.x + max(value6, 0.0001) * input.texcoord6.x + input.texcoord6.w;
        float sum4 = product12.y + max(value7, 0.0001) * input.texcoord6.x + input.texcoord6.w;
        float sum5 = product12.z + max(value8, 0.0001) * input.texcoord6.x + input.texcoord6.w;

        if (ParticleQuality == 4)
        {
            sum3 += product13.x;
            sum4 += product13.y;
            sum5 += product13.z;

            if (ParticleTransparencyMode == 0)
            {
                product2 = primaryParticleAtlasXyzw.w;
            }
        }

        value12 = product8.w;
        value10 = product9.y * sum4;
        value11 = product9.z * sum5;
        value9 = product9.x * sum3;
    }

    float product14 = saturate(input.texcoord8.w) * value12;
    float value13;

    if (ParticleTransparencyMode == 0)
    {
        if (product14 < 0.006)
        {
            discard;
        }

        if (ParticleQuality == 2 || ParticleQuality == 3)
        {
            value13 = input.texcoord5.w;
        }
        else if (ParticleQuality == 4)
        {
            value13 = (1.0 - product2) * input.texcoord7.w + input.texcoord5.w;
        }
    }
    else if (product14 < input.texcoord4.y)
    {
        discard;
    }

    if (ParticleTransparencyMode == 0)
    {
        if (ParticleQuality == 2 || ParticleQuality == 3 || ParticleQuality == 4)
        {
            product14 *= saturate(1.0 / sum6
                * (tex2Dlod(g_hierarchicalZMapSampler, float4(product15, 0.0, 0.0)).x * g_farNearPlane.x - value13));
        }

        value9 *= product14;
        value10 *= product14;
        value11 *= product14;
    }

    float product21 = (value9 * product17.x * value15 + product19.x) * product20;
    float product22 = (value10 * product17.y * value15 + product19.y) * product20;
    float product23 = (value11 * product17.z * value15 + product19.z) * product20;
    float product24 = product14 * product20;

    output.sv_target0.w = product24;

    float3 value17;

    if (ParticleQuality != 5 && ParticleTransparencyMode == 0)
    {
        value17 = product24 * input.texcoord3.xyz;
    }
    else if (ParticleQuality != 5)
    {
        value17 = input.texcoord3.xyz;
    }

    if (ParticleQuality != 5)
    {
        output.sv_target0.xyz = float3(product21 * input.texcoord3.w + value17.x, product22 * input.texcoord3.w
            + value17.y, product23 * input.texcoord3.w + value17.z);
    }
    else
    {
        output.sv_target0.xyz = float3(product21, product22, product23);
    }

    return output;
}

technique DebugInstanced
{
    pass P0
    {
        RenderState = RenderState
        {
            BlendEnable = true;
            SrcBlend = SRC_ALPHA;
            DestBlend = INV_SRC_ALPHA;
            BlendOp = ADD;
            SrcBlendAlpha = ONE;
            DestBlendAlpha = ONE;
            BlendOpAlpha = ADD;
            DepthAccess = (g_isScreenSpace) ? NONE : READ;
            DepthBias = 0.0;
            SlopeScaledDepthBias = 0.0;
            DepthFunc = GEQUAL;
            CullMode = NONE;
            FillMode = SOLID;
            StencilFunc = (g_offscreenMode == 2) ? EQUAL : ALWAYS;
            StencilFail = KEEP;
            StencilDepthFail = KEEP;
            StencilPass = KEEP;
            StencilRef = 1;
            StencilMask = 7;
            StencilWriteMask = 0;
            ColorWriteMask0 = (g_offscreenMode == 1) ? RED | GREEN | BLUE : ALL;
            ColorWriteMask1 = ALPHA;
            ColorWriteMask2 = NONE;
            ColorWriteMask3 = NONE;
            ColorWriteMask4 = NONE;
            MultisampleEnable = false;
            AlphaToCoverage = false;
        };
        VertexShader = compile vs_4_0 fxo_entry0(g_particleQuality);
        PixelShader = compile ps_5 fxo_entry1(g_enableClusteredShading, g_particleDebugMode, g_particleTransparencyMode);
    }
}

technique DebugInstancedWithoutClustered
{
    pass P0
    {
        RenderState = RenderState
        {
            BlendEnable = true;
            SrcBlend = SRC_ALPHA;
            DestBlend = INV_SRC_ALPHA;
            BlendOp = ADD;
            SrcBlendAlpha = ONE;
            DestBlendAlpha = ONE;
            BlendOpAlpha = ADD;
            DepthAccess = (g_isScreenSpace) ? NONE : READ;
            DepthBias = 0.0;
            SlopeScaledDepthBias = 0.0;
            DepthFunc = GEQUAL;
            CullMode = NONE;
            FillMode = SOLID;
            StencilFunc = (g_offscreenMode == 2) ? EQUAL : ALWAYS;
            StencilFail = KEEP;
            StencilDepthFail = KEEP;
            StencilPass = KEEP;
            StencilRef = 1;
            StencilMask = 7;
            StencilWriteMask = 0;
            ColorWriteMask0 = (g_offscreenMode == 1) ? RED | GREEN | BLUE : ALL;
            ColorWriteMask1 = ALPHA;
            ColorWriteMask2 = NONE;
            ColorWriteMask3 = NONE;
            ColorWriteMask4 = NONE;
            MultisampleEnable = false;
            AlphaToCoverage = false;
        };
        VertexShader = compile vs_4_0 fxo_entry0(g_particleQuality);
        PixelShader = compile ps_4_0 fxo_entry2(g_particleDebugMode, g_particleTransparencyMode);
    }
}

technique RenderInstanced
{
    pass P0
    {
        RenderState = RenderState
        {
            BlendEnable = (g_particleTransparencyMode == 0) ? true : false;
            SrcBlend = SRC_ALPHA;
            DestBlend = INV_SRC_ALPHA;
            BlendOp = ADD;
            SrcBlendAlpha = ONE;
            DestBlendAlpha = ONE;
            BlendOpAlpha = ADD;
            DepthAccess = (g_isScreenSpace) ? NONE : READ;
            DepthBias = 0.0;
            SlopeScaledDepthBias = 0.0;
            DepthFunc = GEQUAL;
            CullMode = NONE;
            FillMode = SOLID;
            StencilFunc = (g_offscreenMode == 2) ? EQUAL : ALWAYS;
            StencilFail = KEEP;
            StencilDepthFail = KEEP;
            StencilPass = KEEP;
            StencilRef = 1;
            StencilMask = 7;
            StencilWriteMask = 0;
            ColorWriteMask0 = (g_offscreenMode == 1) ? RED | GREEN | BLUE : ALL;
            ColorWriteMask1 = ALPHA;
            ColorWriteMask2 = NONE;
            ColorWriteMask3 = NONE;
            ColorWriteMask4 = NONE;
            MultisampleEnable = false;
            AlphaToCoverage = false;
        };
        VertexShader = compile vs_4_0 fxo_entry3(g_particleQuality, g_shGridQuality);
        PixelShader = compile ps_5 fxo_entry4(g_enableClusteredShading, g_particleQuality, g_particleTransparencyMode);
    }
}

technique RenderInstancedWithoutClustered
{
    pass P0
    {
        RenderState = RenderState
        {
            BlendEnable = (g_particleTransparencyMode == 0) ? true : false;
            SrcBlend = SRC_ALPHA;
            DestBlend = INV_SRC_ALPHA;
            BlendOp = ADD;
            SrcBlendAlpha = ONE;
            DestBlendAlpha = ONE;
            BlendOpAlpha = ADD;
            DepthAccess = (g_isScreenSpace) ? NONE : READ;
            DepthBias = 0.0;
            SlopeScaledDepthBias = 0.0;
            DepthFunc = GEQUAL;
            CullMode = NONE;
            FillMode = SOLID;
            StencilFunc = (g_offscreenMode == 2) ? EQUAL : ALWAYS;
            StencilFail = KEEP;
            StencilDepthFail = KEEP;
            StencilPass = KEEP;
            StencilRef = 1;
            StencilMask = 7;
            StencilWriteMask = 0;
            ColorWriteMask0 = (g_offscreenMode == 1) ? RED | GREEN | BLUE : ALL;
            ColorWriteMask1 = ALPHA;
            ColorWriteMask2 = NONE;
            ColorWriteMask3 = NONE;
            ColorWriteMask4 = NONE;
            MultisampleEnable = false;
            AlphaToCoverage = false;
        };
        VertexShader = compile vs_4_0 fxo_entry3(g_particleQuality, g_shGridQuality);
        PixelShader = compile ps_4_0 fxo_entry5(g_particleQuality, g_particleTransparencyMode);
    }
}

