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

struct AFCascade
{
    float4x4 textureMatrix;
    float4x4 cullMatrix;
};

struct MeshParticleInstance
{
    float4 mulColor;
    float4 lightingParams;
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

ubuffer ActionFieldConstants
{
    AFCascade g_afCascade0[3];
    AFCascade g_afCascade1[3];
    AFCascade g_afCascade2[3];
    AFCascade g_afCascade3[3];
    AFCascade g_afCascadeHistory0[3];
    AFCascade g_afCascadeHistory1[3];
    AFCascade g_afCascadeHistory2[3];
    AFCascade g_afCascadeHistory3[3];
    float g_afElementsMask[11];
};

// --- loose global constants ($Globals) ---
float2 g_FSQuadTCAdjust;
float4 g_cloudsShadowParams = float4(1.0, 0.0, 0.0, 0.0);
float4x4 g_cloudsShadowProjMat0;
float4x4 g_cloudsShadowProjMat1;
float g_ditherCoeff < bool exposed = true; string Name = "Dithering coefficient"; string GroupName = "Dithering"; float4 range = {0, 100, 1, 1}; > = 100.0;
bool g_enableVisTunnel < bool exposed = false; string name = "Enable Visibility Tunnel"; string groupName = "Visibility Tunnel"; >;
float4 g_colorRTDRRParams;
float g_aspect_ratio : USER_ASPECT_RATIO = 0.75;
MeshParticleInstance g_meshParticlesInstancingStream[16];
bool g_useTAA;
bool g_visualizeSplits;
float4 g_afAtlasTexture0DRRParams;
float4 g_afAtlasTexture1DRRParams;
float4 g_afAtlasTexture2DRRParams;
float4 g_afAtlasTexture3DRRParams;
float4 g_afAtlasTexturePrevFrame0DRRParams;
float4 g_afAtlasTexturePrevFrame1DRRParams;
float4 g_afAtlasTexturePrevFrame2DRRParams;
float4 g_afAtlasTexturePrevFrame3DRRParams;
float4x4 g_mainCameraViewProj;
float4 g_heightMapDRRParams;
float4 flowMap0DRRParams;
float4 flowMap1DRRParams;
float4 g_deformationParticlesDRRParams;
float4x4 worldToPlane;
float4x4 world;
float4 g_spaceBounds;
float4 g_foamScrollAndFlowParameters;
float4 g_foamContrastScale;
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
float animationInterpolator;
float animationInterpolator2;
float4 bbCopy2DRRParams;
float4 reflectionMapDRRParams;
float4 g_underWaterDRRParams;
float4 reflectionTextureDRRParams;
float4 waterDepthDRRParams;
float4 g_foamParticlesDRRParams;
float4 g_underWaterParticlesDRRParams;
float g_waterLevel;

// --- selection variables ($Selection) ---
shared selection bool g_reverseDepthEnable : ReverseDepthEnabled = false : [true, false];
shared selection bool g_writeGBufferVelocity : WriteGBufferVelocity = false : [true, false];
shared selection TexFilterType g_mipFilter : MipFilter = LINEAR : [LINEAR, POINT, NONE];
shared selection TexFilterType g_minMagFilter : MinMagFilter = LINEAR : [ANISOTROPIC, LINEAR, POINT];
shared selection int g_maxAnisotropy : MaxAnisotropy = 1 : [16, 8, 4, 2, 1];
shared selection int g_mipMapLodBias : MipMapLodBias = 0 : [0, 1, 2];
shared selection StateColorMask g_shadowColorWriteMask : ShadowColorWriteMask = ALL : [ALL, NONE];
shared selection int g_shGridQuality : SHGridQuality = 3 : [0, 1, 2, 3];
shared selection bool g_useSlopeScaledDepthBias : UseSlopeScaledDepthBias = false : [true, false];
shared selection bool g_useWireFrame : UseWireFrame = false : [true, false];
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
selection int texAddressMode < bool exposed = true; string name = "Texture Address Mode"; string desc = "D3D Texture Address Mode"; string groupName = "Material Settings.Shading"; string control = "ComboBox"; string values = "('Wrap', 1);
('Mirror', 2);
('Clamp', 3);"; > = 1 : [1, 2, 3];
selection int g_offscreenMode = 0 : [0, 1, 2];
selection int g_particleQuality = 4 : [5, 0, 1, 2, 3, 4];
selection int g_particleTransformMode = 0 : [0, 1, 2];
selection int g_particleTransparencyMode = 0 : [0, 1];
selection int g_particleDebugMode = 0 : [0, 1, 2, 3, 4];
selection bool g_wireFrame = false : [true, false];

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
shared Texture3D<uint4> g_localLightsFrustum : LocalLightsFrustum;
StructuredBuffer<uint> g_lightIndexList : LightIndexList;
shared Texture2D g_forceFieldTexture : ForceFieldTexture;
shared Texture2D g_forceFieldPrevTexture : ForceFieldPrevTexture;
shared Texture2D g_atlasTilesHM : TerrainAtlasHM;
shared Texture2D g_atlasIndirectHM : TerrainAtlasIndirectHM;
shared Texture2D g_lastFrameAvgLumMap : LastFrameAvgLumMap;
shared Texture2D g_visTunnelParticlesTex : VisibilityTunnelParticlesTexture;
shared Texture2D g_visTunnelObjectsTex : VisibilityTunnelObjectsTexture;
shared Texture2DArray g_lightMaskTexture2DArray : LightMaskTexture2DArray;
Texture2D g_cloudsShadowMap0;
Texture2D g_cloudsShadowMap1;
Texture2D g_particlesScalerRT;
Texture2D g_particlesOverdrawRT;
Texture2D g_colorRT;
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
Texture2D flowMap0;
Texture2D flowMap1;
Texture2D g_deformationParticles;
Texture2D bbCopy2;
Texture2D reflectionMap;
Texture2D g_underWater;
Texture2D reflectionTexture;
Texture2D coastFoamMap;
Texture2D noiseMap;
Texture2D normalMap1;
Texture2D normalMap2;
Texture2D normalMap21;
Texture2D normalMap22;
Texture2D g_waveHeightMapTexture1;
Texture2D g_waveHeightMapTexture2;
Texture2D g_waveHeightMapTexture21;
Texture2D g_waveHeightMapTexture22;
Texture2D rampTexture;
Texture2D g_foamTiled;
Texture2D g_outlandTintMap;
Texture2D waterDepth;
Texture2D g_foamParticles;
Texture2D g_underWaterParticles;
Texture2D diffuseMap;

SamplerComparisonState SS_ASMDEPTHATLASSAMPLERLINEAR_shared {
        AddressU = BORDER;
        AddressV = BORDER;
        AddressW = BORDER;
        MinFilter = POINT;
        MagFilter = LINEAR;
        MipFilter = LINEAR;
        MaxAnisotropy = 1;
        MipLODBias = 0.0;
        BorderColor = 0;
        ComparisonFunc = LEQUAL;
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
SamplerState SS_FILTER_LINEAR_ADDRESS_WRAP_shared {
        AddressU = WRAP;
        AddressV = WRAP;
        AddressW = WRAP;
        MinFilter = LINEAR;
        MagFilter = LINEAR;
        MipFilter = LINEAR;
        MaxAnisotropy = 1;
        MipLODBias = 0.0;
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
sampler ColorSampler = sampler_state
{
    Texture = diffuseMap;
    SamplerState = SamplerState {
        AddressU = WRAP;
        AddressV = WRAP;
        AddressW = WRAP;
        MinFilter = LINEAR;
        MagFilter = LINEAR;
        MipFilter = LINEAR;
        MaxAnisotropy = 1;
        MipLODBias = (g_offscreenMode == 0) ? 0.0 : -1.0;
    };
};

sampler g_asmDistantIndexSampler = sampler_state
{
    Texture = g_asmDistantIndexTexture;
    SamplerState = SamplerState {
        AddressU = BORDER;
        AddressV = BORDER;
        AddressW = BORDER;
        MinFilter = POINT;
        MagFilter = POINT;
        MipFilter = POINT;
        MaxAnisotropy = 1;
        MipLODBias = 0.0;
        BorderColor = 0;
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

sampler g_rampSampler = sampler_state
{
    Texture = rampTexture;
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
    float4 color0 : COLOR0;
    nointerpolation float3 texcoord2 : TEXCOORD2;
    nointerpolation float4 texcoord3 : TEXCOORD3;
    float4 texcoord4 : TEXCOORD4;
    float3 texcoord5 : TEXCOORD5;
    uint4 texcoord6 : TEXCOORD6;
    float4 texcoord8 : TEXCOORD8;
    float4 texcoord9 : TEXCOORD9;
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
    float3 position0 : POSITION0;
    float3 texcoord0 : TEXCOORD0;
    float4 texcoord1 : TEXCOORD1;
    float4 color0 : COLOR0;
    float4 texcoord2 : TEXCOORD2;
    float4 texcoord3 : TEXCOORD3;
    float4 texcoord4 : TEXCOORD4;
    float4 texcoord5 : TEXCOORD5;
    float3 texcoord6 : TEXCOORD6;
    float4 texcoord7 : TEXCOORD7;
    float3 normal0 : NORMAL0;
    float3 binormal0 : BINORMAL0;
    float2 tangent0 : TANGENT0;
    float2 color1 : COLOR1;
};

VS_OUTPUT fxo_entry0(VS_INPUT input, uniform int ParticleQuality, uniform int ParticleTransformMode)
{
    VS_OUTPUT output;
    float3 sum = input.position0 - g_cameraPos.xyz;
    float3 direction = normalize(sum);
    float2 sum1 = input.binormal0.xy * input.color1.y + (input.normal0.xy * input.color1.x + input.texcoord6.xy);
    float value1;

    if (ParticleQuality == 5 || ParticleQuality == 0)
    {
        value1 = input.texcoord1.y;
    }
    else
    {
        value1 = input.texcoord1.y - input.texcoord1.x;
    }

    float3 sum3 = direction * value1 + input.position0;
    uint value6 = asuint(input.texcoord3.w) >> 16u & 32768u;
    int value7 = 113 - int(asuint(input.texcoord3.w) >> 23u & 255u);
    uint4 value8 = asuint(input.texcoord3.zwww) & uint4(0x7f800000u, 0x7fffffu, 0x7fffffffu, 0x7f800000u);
    uint value9 = value7 < 24 ? value8.y + 0x800000u >> uint(value7) : 0u;
    uint value10 = 0x47ffe000u < value8.z ? 31743u : value8.z < 0x38800000u ? value9 >> 13u : value8.z
        + 0xc8000000u >> 13u;
    uint value11 = (asuint(input.texcoord3.w) >> 13u | asuint(input.texcoord3.w) >> 3u | asuint(input.texcoord3.w))
        & 1023u;
    bool2 condition1 = value8.xw == 0x7f800000u;
    uint value12 = value6 + ((condition1.y ? (value8.y != 0u ? value11 + 31744u : 31744u) : value10) & 32767u) << 16u;
    uint value13 = asuint(input.texcoord3.z) >> 16u & 32768u;
    int value14 = 113 - int(asuint(input.texcoord3.z) >> 23u & 255u);
    uint4 value15 = asuint(input.texcoord3.yyzz) & uint4(0x7fffffffu, 0x7f800000u, 0x7fffffu, 0x7fffffffu);
    uint value16 = (value14 < 24 ? value15.z + 0x800000u >> uint(value14) : 0u) >> 13u;
    uint2 value17 = value15.xw + 0xc8000000u >> 13u;
    bool2 condition2 = value15.xw < 0x38800000u;
    uint value19 = (asuint(input.texcoord3.z) >> 13u | asuint(input.texcoord3.z) >> 3u | asuint(input.texcoord3.z))
        & 1023u;
    uint value21 = asuint(input.texcoord4.w) >> 16u & 32768u;
    int value22 = 113 - int(asuint(input.texcoord4.w) >> 23u & 255u);
    uint4 value23 = asuint(input.texcoord4.zwww) & uint4(0x7f800000u, 0x7fffffu, 0x7fffffffu, 0x7f800000u);
    uint value24 = value22 < 24 ? value23.y + 0x800000u >> uint(value22) : 0u;
    uint value25 = 0x47ffe000u < value23.z ? 31743u : value23.z < 0x38800000u ? value24 >> 13u : value23.z
        + 0xc8000000u >> 13u;
    uint value26 = (asuint(input.texcoord4.w) >> 13u | asuint(input.texcoord4.w) >> 3u | asuint(input.texcoord4.w))
        & 1023u;
    bool2 condition3 = value23.xw == 0x7f800000u;
    uint value27 = value21 + ((condition3.y ? (value23.y != 0u ? value26 + 31744u : 31744u) : value25) & 32767u) << 16u;
    uint value28 = asuint(input.texcoord4.z) >> 16u & 32768u;
    int value29 = 113 - int(asuint(input.texcoord4.z) >> 23u & 255u);
    uint4 value30 = asuint(input.texcoord4.yyzz) & uint4(0x7fffffffu, 0x7f800000u, 0x7fffffu, 0x7fffffffu);
    uint value31 = (value29 < 24 ? value30.z + 0x800000u >> uint(value29) : 0u) >> 13u;
    uint2 value32 = value30.xw + 0xc8000000u >> 13u;
    bool2 condition4 = value30.xw < 0x38800000u;
    uint value34 = (asuint(input.texcoord4.z) >> 13u | asuint(input.texcoord4.z) >> 3u | asuint(input.texcoord4.z))
        & 1023u;
    uint value39 = asuint(input.texcoord3.y) >> 16u & 32768u;
    int value40 = 113 - int(asuint(input.texcoord3.y) >> 23u & 255u);
    uint4 value41 = asuint(input.texcoord3.xxxy) & uint4(0x7fffffu, 0x7fffffffu, 0x7f800000u, 0x7fffffu);
    uint2 value42 = value41.xw + 0x800000u;
    uint2 value18 = 0x47ffe000u < value15.xw ? 31743u : condition2
        ? uint2((value40 < 24 ? value42.y >> uint(value40) : 0u) >> 13u, value16) : value17;
    uint value20 = value12 + (value13
        + ((condition1.x ? (value15.z != 0u ? value19 + 31744u : 31744u) : value18.y) & 32767u));
    uint value43 = ((asuint(input.texcoord3.y) >> 13u | asuint(input.texcoord3.y) >> 3u | asuint(input.texcoord3.y))
        & 1023u) + 31744u;
    uint value46 = asuint(input.texcoord3.x) >> 16u & 32768u;
    int value47 = 113 - int(asuint(input.texcoord3.x) >> 23u & 255u);
    uint value48 = value47 < 24 ? value42.x >> uint(value47) : 0u;
    uint value49 = 0x47ffe000u < value41.y ? 31743u : value41.y < 0x38800000u ? value48 >> 13u : value41.y
        + 0xc8000000u >> 13u;
    uint value50 = asuint(input.texcoord3.x) >> 13u;
    uint2 value44 = value41.xw != 0u
        ? uint2(((value50 | asuint(input.texcoord3.x) >> 3u | asuint(input.texcoord3.x)) & 1023u) + 31744u, value43)
        : 31744u;
    uint value45 = (value15.y == 0x7f800000u ? value44.y : value18.x) & 32767u;
    uint value51 = (value39 + value45 << 16u) + (value46 + ((value41.z == 0x7f800000u ? value44.x : value49) & 32767u));
    uint value52 = asuint(input.texcoord4.y) >> 16u & 32768u;
    int value53 = 113 - int(asuint(input.texcoord4.y) >> 23u & 255u);
    uint4 value54 = asuint(input.texcoord4.xxxy) & uint4(0x7fffffu, 0x7fffffffu, 0x7f800000u, 0x7fffffu);
    uint2 value55 = value54.xw + 0x800000u;
    uint2 value33 = 0x47ffe000u < value30.xw ? 31743u : condition4
        ? uint2((value53 < 24 ? value55.y >> uint(value53) : 0u) >> 13u, value31) : value32;
    uint value35 = value27 + (value28
        + ((condition3.x ? (value30.z != 0u ? value34 + 31744u : 31744u) : value33.y) & 32767u));
    uint value56 = ((asuint(input.texcoord4.y) >> 13u | asuint(input.texcoord4.y) >> 3u | asuint(input.texcoord4.y))
        & 1023u) + 31744u;
    uint value59 = asuint(input.texcoord4.x) >> 16u & 32768u;
    int value60 = 113 - int(asuint(input.texcoord4.x) >> 23u & 255u);
    uint value61 = value60 < 24 ? value55.x >> uint(value60) : 0u;
    uint value62 = 0x47ffe000u < value54.y ? 31743u : value54.y < 0x38800000u ? value61 >> 13u : value54.y
        + 0xc8000000u >> 13u;
    uint value63 = asuint(input.texcoord4.x) >> 13u;
    uint2 value57 = value54.xw != 0u
        ? uint2(((value63 | asuint(input.texcoord4.x) >> 3u | asuint(input.texcoord4.x)) & 1023u) + 31744u, value56)
        : 31744u;
    uint value58 = (value30.y == 0x7f800000u ? value57.y : value33.x) & 32767u;

    output.texcoord0 = input.tangent0.xyxy * input.color1.xyxy + input.texcoord7;
    output.color0.xyz = input.color0.xyz;
    output.texcoord2 = input.texcoord1.xzw;
    output.texcoord3 = float4(input.texcoord2.xy, saturate(input.texcoord2.z), input.texcoord2.w);
    output.texcoord6 = uint4(value51, value20, (value52 + value58 << 16u)
        + (value59 + ((value54.z == 0x7f800000u ? value57.x : value62) & 32767u)), value35);
    output.texcoord9.xzw = input.texcoord5.xzw;
    output.normal0 = g_sh9[0];
    output.binormal0 = g_sh9[1];
    output.tangent0 = g_sh9[2];

    bool condition5, condition6;
    float sum9, sum10;
    float3 product10;

    if (ParticleQuality != 5)
    {
        float dotProduct = dot(sum, sum);
        float4 factor1 = saturate((input.position0.xzxz - g_fogParams.m_innerBB) * g_fogParams.m_outerBB);
        float2 value36 = max(factor1.yw, factor1.xz);
        float value37 = 0.0 != g_fogParams.m_colorEdgeFog.w
            ? saturate((g_fogParams.m_scatterStartEnabled.z - input.position0.y * 0.001)
            * g_fogParams.m_scatterStartEnabled.w) * max(value36.y, value36.x) : 0.0;
        float product6 = (0.001 < abs(sum.y) ? sum.y : 0.001) * g_fogParams.m_densityHeightFalloffDistance.y;
        float ratio1 = (1.0 - exp2(-product6)) * g_fogParamsView.x / product6;
        float product7 = dotProduct * rsqrt(dotProduct);
        float3 product8 = pow(saturate(dot(direction, -g_sunLight.m_dir)),
            max(g_fogParams.m_scatterColorSunExp.w, 0.0001)) * g_fogParams.m_scatterColorSunExp.xyz;
        float product9 = max(product7 - g_fogParams.m_scatterStartEnabled.x, 0.0) * ratio1;
        float blended = lerp(1.0
            - min(exp2(-(max(product7 - g_fogParams.m_densityHeightFalloffDistance.z, 0.0) * ratio1)), 1.0), 1.0,
            value37);

        product10 = (g_fogParams.m_colorEdgeFog.xyz * blended + lerp(1.0 - min(exp2(-product9), 1.0), 1.0, value37)
            * product8) * g_fogParams.m_scatterStartEnabled.y;
        sum10 = 1.0 - blended * g_fogParams.m_scatterStartEnabled.y;

        if (g_volumetricFogParams.fogEnabled != 0u)
        {
            float3 transformed2 = mul(float4(input.position0, 1.0), g_jitteredViewProjMat).xyw;
            float2 factor2 = saturate(transformed2.xy / transformed2.z * float2(0.5, -0.5) + 0.5);
            float value38 = float(g_volumetricFogParams.fogTextureDepth);
            float sum11 = value38 * (length(sum) / g_volumetricFogParams.fogDistance)
                / g_volumetricFogParams.curveCConst + 1.0;
            float4 volumetricFogTextureSample = g_volumetricFogTexture.SampleLevel(SS_FILTER_LINEAR_ADDRESS_CLAMP_shared, float3(factor2, saturate(log2(sum11) * g_volumetricFogParams.curvePConst * 1.0000002 / value38)), 0.0);

            product10 = product10 * volumetricFogTextureSample.w + volumetricFogTextureSample.xyz;
            sum10 *= volumetricFogTextureSample.w;
        }

        condition5 = 0.0 != g_localFogForwardEnable.x;

        if (ParticleQuality == 4)
        {
            sum9 = input.texcoord5.w + 0.0001;
            condition6 = 0.0 < g_asmParams.x;
        }
    }

    float product, sum2, value2;
    float2 product2, product1, product4, product5;
    float3 direction1;

    if (ParticleTransformMode == 2)
    {
        bool condition = input.texcoord0.x < 0.0;
        int value = 0.0 < input.texcoord0.x ? 1 : 0;

        product = float(value + (condition ? -1 : 0))
            * sqrt(1.0 - min(dot(input.texcoord0.yz, input.texcoord0.yz), 1.0));
        product1 = input.texcoord0.yz * sum1.y;

        float3 sum4 = sum3 - g_cameraPos.xyz;
        float dotProduct1 = dot(sum4, float3(product, input.texcoord0.yz));
        float2 sum5 = sum4.yz - dotProduct1 * input.texcoord0.yz;

        direction1 = normalize(float3(sum5.y, sum4.x - dotProduct1 * product, sum5.x));
        product4 = input.texcoord0.yz * direction1.xy;
        product5 = direction1.yz * input.texcoord0.yz;
    }
    else
    {
        sum2 = input.binormal0.z * input.color1.y + (input.normal0.z * input.color1.x + input.texcoord6.z);

        if (ParticleTransformMode == 1)
        {
            product2 = sum1 * abs(input.texcoord0.x);
            value2 = product2.x;
        }
    }

    float value3;

    if (ParticleTransformMode == 2)
    {
        value2 = (product5.y - product4.x) * sum1.x + product * sum1.y;
    }
    else if (ParticleTransformMode == 1)
    {
        value3 = product2.y;
    }

    float value4;

    if (ParticleTransformMode == 2)
    {
        value3 = (direction1.x * product - product4.y) * sum1.x + product1.x;
    }
    else if (ParticleTransformMode == 1)
    {
        value4 = sum2 * abs(input.texcoord0.x);
    }

    if (ParticleTransformMode == 2)
    {
        value4 = (product5.x - product * direction1.z) * sum1.x + product1.y;
    }

    float value5, factor, sum7, sum8, sum6;
    float4 transformed, transformed1;

    if (ParticleTransformMode != 0)
    {
        transformed = mul(float4(float3(value2 + sum3.x, value3 + sum3.y, value4 + sum3.z), 1.0), g_viewProjMat);
    }
    else
    {
        float ratio = abs(input.texcoord0.x) / g_lodCameraPos.w;
        float2 product3 = sum1 * ratio;

        transformed1 = mul(float4(sum3, 1.0), g_viewProjMat);
        factor = saturate((transformed1.w - input.texcoord1.z) / (input.texcoord1.w - input.texcoord1.z));
        sum6 = transformed1.x + product3.x * g_aspect_ratio;
        sum7 = transformed1.y + product3.y;
        sum8 = transformed1.z + sum2 * ratio - transformed1.w * (0.0001 >= factor ? 1.0 : 0.0);
        value5 = transformed1.w;
    }

    float3 value64;

    if (ParticleTransformMode != 0)
    {
        value5 = transformed.w;
    }
    else
    {
        value64 = mul(float3(sum6, sum7, sum8), (float3x3)g_invViewProjMat);
    }

    if (ParticleTransformMode != 0)
    {
        value64 = mul(transformed.xyz, (float3x3)g_invViewProjMat);
    }

    float3 sum12 = value5 * g_invViewProjMat[3].xyz + value64;

    if (ParticleTransformMode == 0)
    {
        output.sv_position0 = float4(sum6, sum7, sum8, transformed1.w);
    }
    else
    {
        output.sv_position0 = transformed;
    }

    if (ParticleQuality == 5)
    {
        output.texcoord1 = 0.0;
    }
    else
    {
        output.texcoord1 = float4(condition5 ? product10 * g_localFogForwardParams.w + g_localFogForwardParams.xyz
            : product10, condition5 ? sum10 * g_localFogForwardParams.w : sum10);
    }

    if (ParticleTransformMode == 0)
    {
        output.color0.w = factor * input.color0.w;
    }
    else
    {
        output.color0.w = input.color0.w;
        output.texcoord4.w = transformed.w;
    }

    if (ParticleTransformMode == 0)
    {
        output.texcoord4.w = transformed1.w;
    }

    output.texcoord8.xyz = sum12;

    float value66;

    if (ParticleQuality == 4)
    {
        float value65;

        if (condition6)
        {
            float3 transformed3 = mul(float4(sum12, 1.0), g_asmDistantIndexTexMat).xyz;
            float4 asmDistantIndexTextureSample = tex2Dlod(g_asmDistantIndexSampler, float4(transformed3.xy, 0.0, 0.0));
            float2 sum13 = floor(abs(asmDistantIndexTextureSample.w)) * g_asmParams.xy * transformed3.xy
                + asmDistantIndexTextureSample.xy;
            float sum14 = transformed3.z + asmDistantIndexTextureSample.z;
            float4 factor3 = saturate(g_asmParams.xyxy * float4(-0.6, -0.6, 0.6, 0.0) + sum13.xyxy);
            float asmDepthAtlasTextureSample = g_asmDepthAtlasTexture.SampleCmpLevelZero(SS_ASMDEPTHATLASSAMPLERLINEAR_shared, factor3.xy, sum14);
            float asmDepthAtlasTextureSample1 = g_asmDepthAtlasTexture.SampleCmpLevelZero(SS_ASMDEPTHATLASSAMPLERLINEAR_shared, factor3.zw, sum14);

            value65 = (g_asmDepthAtlasTexture.SampleCmpLevelZero(SS_ASMDEPTHATLASSAMPLERLINEAR_shared,
                saturate(g_asmParams.xy * float2(0.0, 0.6) + sum13), sum14)
                + (asmDepthAtlasTextureSample + asmDepthAtlasTextureSample1)) * 0.33333334;
        }
        else
        {
            value65 = 0.0;
        }

        value66 = condition6 ? value65 : 1.0;
    }

    float dotProduct2;
    float3 direction2;

    if (ParticleQuality == 2 || ParticleQuality == 3 || ParticleQuality == 4)
    {
        direction2 = normalize(sum12 - (g_cameraDir * (abs(input.texcoord0.x) * input.texcoord4.x) + sum3));

        if (ParticleQuality == 4)
        {
            dotProduct2 = dot(direction2, -g_cameraDir);
        }

        output.texcoord4.xyz = direction2;
    }
    else
    {
        output.texcoord4.xyz = float3(0.0, 1.0, 0.0);
    }

    if (ParticleQuality != 4)
    {
        output.texcoord5 = 0.0;
    }
    else
    {
        output.texcoord5 = g_cameraDir * (dotProduct2 * 2.0) + direction2;
        output.texcoord8.w = value66;
    }

    if (ParticleQuality != 4)
    {
        output.texcoord8.w = 1.0;
        output.texcoord9.y = input.texcoord5.y;
    }
    else
    {
        output.texcoord9.y = pow(saturate(dot(normalize(sum12 - g_cameraPos.xyz), -g_sunLight.m_dir)), sum9) * value66
            * input.texcoord5.y;
    }

    return output;
}

PS_OUTPUT fxo_entry1(VS_OUTPUT input, uniform bool EnableClusteredShading, uniform int ParticleDebugMode,
    uniform int ParticleTransformMode, uniform int ParticleTransparencyMode)
{
    PS_OUTPUT output;

    if (g_waterLevel < input.texcoord8.y)
    {
        discard;
    }

    float4 product = tex2D(ColorSampler, input.texcoord0.xy) * input.color0;
    float2 value1 = f16tof32(input.texcoord6.xy);
    float2 value2 = f16tof32(input.texcoord6.xy >> 16u);
    float3 product3 = product.xyz * product.xyz;
    float value3;

    if (ParticleTransparencyMode == 1)
    {
        value3 = 250.0;
    }
    else
    {
        value3 = product3.x;
    }

    float3 product4 = (value2.x * input.texcoord8.w + value1.y * input.texcoord8.w)
        * (g_HDRParams.y * g_sunLight.m_color.xyz);
    float sum = value2.y + (product4.x + value1.x * max(input.normal0.x, 0.0001));
    float sum1 = value2.y + (product4.y + value1.x * max(input.binormal0.x, 0.0001));
    float sum2 = value2.y + (product4.z + value1.x * max(input.tangent0.x, 0.0001));
    float3 direction4 = normalize(input.texcoord8.xyz - g_cameraPos.xyz);
    float sum26 = g_cameraPos.y - g_waterLevel;
    float3 value26 = sum26 >= 0.0 ? g_cameraPos.xyz - sum26 * direction4 / direction4.y : 0.0;
    float sum27 = g_waterLevel - input.texcoord8.y;
    float3 sum28 = value26 - input.texcoord8.xyz;
    float vectorLength2 = length(sum28);
    float sum29 = abs(sum27) + vectorLength2;
    float product18 = -sum29 / g_rampDepth * 1.442695;
    float3 product19 = exp2(product18)
        * pow(tex2Dlod(g_rampSampler, float4(float2(saturate(sum29 / g_rampDepth), 0.5), 0.0, 0.0)).xyz, 2.2);
    float product23 = (normalize(input.texcoord8.xyz - value26).y - 1.0) * g_fogColorAndInvDepth.w;
    float value27 = min(exp2(-(vectorLength2 + sum28.y) * g_fogColorAndInvDepth.w * 1.442695), 1.0);
    float3 product24 = (exp2(vectorLength2 * product23 * 1.442695) - 1.0) / product23 * g_fogColorAndInvDepth.xyz
        * g_fogColorAndInvDepth.w;
    float value28 = min(abs(sum27) * 5.0, 1.0);
    float product25 = value28 * value28 * (3.0 - value28 * 2.0);
    float value;

    if (ParticleTransformMode == 1)
    {
        value = product.w;
    }
    else if (ParticleTransformMode == 2)
    {
        value = product.w * saturate((input.texcoord4.w - input.texcoord2.y) / (input.texcoord2.z - input.texcoord2.y));
    }

    float product2;

    if (ParticleTransformMode != 0)
    {
        float gradientY = ddy(input.texcoord4.w);
        float product1 = ddx(input.texcoord4.w) * g_screen.x;
        float factor = saturate(1.0 / input.texcoord3.w
            * (length(float3(product1, gradientY * g_screen.y, 0.00001)) / input.texcoord4.w - input.texcoord3.w));

        product2 = value * (1.0 - (3.0 - factor * 2.0) * (factor * factor));
    }
    else
    {
        product2 = product.w;
    }

    float2 value4;

    if (ParticleTransparencyMode == 0)
    {
        value4 = product3.yz * product2;
    }
    else
    {
        value4 = product3.yz;
    }

    float product16 = product2 * value3;
    float value25;

    if (ParticleTransparencyMode == 0)
    {
        value25 = product16;
    }
    else
    {
        value25 = product3.x;
    }

    if (ParticleTransparencyMode == 0)
    {
        product16 = saturate(product2 * input.texcoord3.x) * 250.0;
    }

    float product17 = floor(product16) * 0.004;

    if (ParticleTransformMode == 0)
    {
        if (ParticleTransparencyMode == 0)
        {
            if (product.w < 0.0001)
            {
                discard;
            }
        }
        else if (product.w < input.texcoord3.y)
        {
            discard;
        }
    }
    else if (ParticleTransparencyMode == 0)
    {
        if (product2 < 0.0001)
        {
            discard;
        }
    }
    else if (product2 < input.texcoord3.y)
    {
        discard;
    }

    if (EnableClusteredShading)
    {
        float3 direction = normalize(input.texcoord4.xyz);
        float3 transformed = mul(float4(input.texcoord8.xyz, 1.0), g_jitteredViewProjMat).xyw;
        float2 sum3 = transformed.xy / transformed.z * float2(0.5, -0.5) + 0.5;
        float sum4 = g_clusterShadingParams.z * 0.06 + 1.0;
        float product5 = rcp(log2(sum4) * 0.6931472) * log2(input.texcoord4.w * 0.06 + 1.0) * 0.6931472;
        uint4 localLightsFrustumSample = g_localLightsFrustum.Load(int4(int2(sum3 * g_clusterShadingParams.xy),
            int(uint(saturate(product5) * 16.0)), 0));
        uint value5 = localLightsFrustumSample.x & 0x3ffffu;
        uint value6 = localLightsFrustumSample.x >> 18u & 127u;
        uint value7 = localLightsFrustumSample.x >> 25u;
        float3 value8 = 0.0;

        [loop]
        for (uint index = 0u; index < value6; index++)
        {
            uint lightIndexList = g_lightIndexList[value5 + index];
            float3 sum5 = g_globalOmniLights[lightIndexList].position.xyz - input.texcoord8.xyz;
            float dotProduct = dot(sum5.yxz, sum5.yxz);
            float vectorLength = length(sum5.yxz);
            float3 direction1 = normalize(sum5.yxz);
            float colour = g_globalOmniLights[lightIndexList].colour.w;
            float position = g_globalOmniLights[lightIndexList].position.w;
            float factor1 = saturate(vectorLength < 0.6666667 * colour ? 1.0 / dotProduct : position * vectorLength
                - position * colour);
            float lightmaskParams = g_globalOmniLights[lightIndexList].lightmaskParams.x;
            uint value9 = asuint(lightmaskParams) >> 16u;
            uint value10 = 65535u & asuint(lightmaskParams);

            if (value9 != 65535u)
            {
                float sum6 = 1.5707963 - abs(direction1.x) * 0.156583;
                float value11 = sqrt(1.0 - abs(direction1.x));
                bool2 condition = 0.0 < direction1.xz;
                float value12 = condition.x ? value11 * sum6 : 3.1415925 - sum6 * value11;
                bool condition1 = abs(direction1.z) < abs(direction1.y);
                float2 product6 = direction1.yz * rcp(direction1.zy);
                float value13 = condition1 ? product6.y : product6.x;
                float sum7 = 1.0584 - abs(value13) * 0.273;
                float2 value14 = condition.y ? float2(3.1415925, 1.5707963) : float2(-3.1415925, -1.5707963);
                float sum8 = value13 * sum7 + (direction1.y < 0.0 ? value14.x : 0.0);
                float sum9 = value14.y - value13 * sum7;

                factor1 *= g_lightMaskTexture2DArray.SampleLevel(SS_FILTER_LINEAR_ADDRESS_CLAMP_shared,
                    float3(value12 * 0.3183099, (condition1 ? sum8 : sum9) * 0.15915495 + 0.5, float(value9)), 0.0).x;
            }

            if (value10 != 65535u)
            {
                bool4 condition2 = abs(sum5.xxyy) >= abs(sum5.yzxz);
                float3 ratio = rcp(abs(sum5));
                bool2 condition3 = condition2.yw && condition2.xz;
                float4 product7 = sum5.zyxz * ratio.xxyy;
                float2 sum10 = (condition3.x ? product7.xy : condition3.y ? product7.zw : sum5.xy * ratio.z) * 0.5
                    + 0.5;
                float lightmaskParams1 = g_globalOmniLights[lightIndexList].lightmaskParams.y;
                float value15 = float(65535u & asuint(lightmaskParams1));
                float product8 = sum10.x * float(asuint(lightmaskParams1) >> 16u);
                float2 lightmaskParams2 = g_globalOmniLights[lightIndexList].lightmaskParams.zw;

                factor1 *= g_lightMaskTexture2DArray.SampleLevel(SS_FILTER_LINEAR_ADDRESS_WRAP_shared,
                    float3(product8 * 0.01 + lightmaskParams2.x, sum10.y * value15 * 0.01 + lightmaskParams2.y,
                    float(value10)), 0.0).x;
            }

            value8 += factor1 * max(dot(direction, direction1.yxz), 0.0)
                * g_globalOmniLights[lightIndexList].colour.xyz;
        }

        uint value16 = value5 + value6;
        uint index1 = 0u;

        [loop]
        while (index1 < value7)
        {
            uint lightIndexList1 = g_lightIndexList[value16 + index1];
            float3 sum11 = g_globalSpotLights[lightIndexList1].position.xyz - input.texcoord8.xyz;
            float vectorLength1 = length(sum11);
            float3 direction2 = normalize(sum11);
            float3 orientation = g_globalSpotLights[lightIndexList1].orientation.xyz;
            float2 product9 = 0.0 * orientation.yz;
            float2 product10 = orientation.xz * 0.0;
            float orientation1 = g_globalSpotLights[lightIndexList1].orientation.w;
            float product11 = orientation1 * 0.0;
            float sum12 = product11 + (product10.y - orientation.x);
            float sum13 = orientation1 + (product10.x - product9.x);
            float sum14 = product11 + (orientation.y - product9.y);
            float sum15 = (orientation.y * sum13 - sum12 * orientation.z) * 2.0 + 0.0;
            float sum16 = (orientation.z * sum14 - sum13 * orientation.x) * 2.0 + 0.0;
            float sum17 = (orientation.x * sum12 - sum14 * orientation.y) * 2.0 + 1.0;
            float attenuation = g_globalSpotLights[lightIndexList1].attenuation.y;
            float attenuation1 = g_globalSpotLights[lightIndexList1].attenuation.x;
            float value17 = vectorLength1 < 0.6666667 * attenuation ? 1.0 / dot(sum11, sum11) : attenuation1
                * vectorLength1 - attenuation * attenuation1;
            float attenuation2 = g_globalSpotLights[lightIndexList1].attenuation.z;
            float product12 = saturate(value17)
                * saturate((dot(float3(-sum15, -sum16, -sum17), direction2) - attenuation2) / (1.0 - attenuation2));
            float lightmaskParams3 = g_globalSpotLights[lightIndexList1].lightmaskParams.x;
            uint value18 = asuint(lightmaskParams3) >> 16u;
            uint value19 = 65535u & asuint(lightmaskParams3);

            if (value18 != 65535u)
            {
                float3 sum18 = orientation1 * sum11 + (-orientation.yzx * sum11.zxy - sum11.yzx * -orientation.zxy);
                float3 direction3 = normalize((-orientation * sum18.yzx - sum18 * -orientation.yzx) * 2.0 + sum11.zxy);
                float sum19 = 1.5707963 - abs(direction3.x) * 0.156583;
                float value20 = sqrt(1.0 - abs(direction3.x));
                bool2 condition4 = 0.0 < direction3.xy;
                float value21 = condition4.x ? value20 * sum19 : 3.1415925 - sum19 * value20;
                bool condition5 = abs(direction3.y) < abs(direction3.z);
                float2 product13 = direction3.yz * rcp(direction3.zy);
                float value22 = condition5 ? product13.x : product13.y;
                float sum20 = 1.0584 - abs(value22) * 0.273;
                float2 value23 = condition4.y ? float2(3.1415925, 1.5707963) : float2(-3.1415925, -1.5707963);
                float sum21 = value22 * sum20 + (direction3.z < 0.0 ? value23.x : 0.0);
                float sum22 = value23.y - value22 * sum20;

                product12 *= g_lightMaskTexture2DArray.SampleLevel(SS_FILTER_LINEAR_ADDRESS_CLAMP_shared,
                    float3(1.0 - value21 * 0.3183099, (condition5 ? sum21 : sum22) * 0.15915495 + 0.5, float(value18)),
                    0.0).x;
            }

            if (value19 != 65535u)
            {
                float product14 = 1.1 * g_globalSpotLights[lightIndexList1].attenuation.w;
                float3 sum23 = orientation1 * sum11 + (-orientation.yzx * sum11.zxy - sum11.yzx * -orientation.zxy);
                float3 sum24 = (-orientation * sum23.yzx - sum23 * -orientation.yzx) * 2.0 + sum11.zxy;
                float2 sum25 = 0.5 - rcp(rcp(attenuation) * sum24.x) * (rcp(product14) * sum24.yz) * 0.5;
                float lightmaskParams4 = g_globalSpotLights[lightIndexList1].lightmaskParams.y;
                float value24 = float(65535u & asuint(lightmaskParams4));
                float product15 = sum25.x * float(asuint(lightmaskParams4) >> 16u);
                float2 lightmaskParams5 = g_globalSpotLights[lightIndexList1].lightmaskParams.zw;

                product12 *= g_lightMaskTexture2DArray.SampleLevel(SS_FILTER_LINEAR_ADDRESS_WRAP_shared,
                    float3(product15 * 0.01 + lightmaskParams5.x, sum25.y * value24 * 0.01 + lightmaskParams5.y,
                    float(value19)), 0.0).x;
            }

            index1 += 1u;
            value8 += product12 * max(dot(direction, direction2), 0.0) * g_globalSpotLights[lightIndexList1].colour.xyz;
        }

        sum += value8.x;
        sum1 += value8.y;
        sum2 += value8.z;
    }

    float product20 = value25 * sum * product19.x;
    float product21 = value4.x * sum1 * product19.y;
    float product22 = value4.y * sum2 * product19.z;

    output.sv_target0 = float4(product25 * (product20 * value27 + product24.x), product25
        * (product21 * value27 + product24.y), product25 * (product22 * value27 + product24.z), product25 * product17);

    return output;
}

PS_OUTPUT fxo_entry2(VS_OUTPUT input, uniform int ParticleDebugMode, uniform int ParticleTransformMode,
    uniform int ParticleTransparencyMode)
{
    PS_OUTPUT output;

    if (g_waterLevel < input.texcoord8.y)
    {
        discard;
    }

    float4 product = tex2D(ColorSampler, input.texcoord0.xy) * input.color0;
    uint4 value1 = input.texcoord6.xxxy & uint4(31744u, 1023u, 0x80000000u, 31744u);
    uint value2 = value1.y >> 8u;
    bool condition = value2 != 0u;
    uint value3 = condition ? value2 : value1.y;
    uint value4 = value3 >> 4u;
    int2 value5 = condition ? int2(8, 12) : int2(0, 4);
    bool condition1 = value4 != 0u;
    int value6 = condition1 ? value5.y : value5.x;
    uint value7 = condition1 ? value4 : value3;
    uint value8 = value7 >> 2u;
    bool condition2 = value8 != 0u;
    int value9 = condition2 ? value6 + 2 : value6;
    bool2 condition4 = value1.xw == 31744u;
    uint2 value13 = input.texcoord6.xy >> 16u;
    uint2 value14 = value13 << 13u & 0x7fe000u;
    uint2 value15 = input.texcoord6.xy << 13u & 0x7fe000u;
    uint2 value16 = input.texcoord6.xy << 16u & 0x80000000u;
    uint2 value17 = condition4 ? value15 + 0x7f800000u : (input.texcoord6.xy >> 10u << 23u & 0xf800000u) + 0x38000000u
        + value15;
    uint4 value19 = value13.xxyy & uint4(31744u, 1023u, 31744u, 1023u);
    uint2 value20 = value19.yw >> 8u;
    bool2 condition5 = value20 != 0u;
    uint2 value21 = condition5 ? value20 : value19.yw;
    uint2 value22 = value21 >> 4u;
    bool2 condition6 = value22 != 0u;
    uint2 value23 = condition6 ? value22 : value21;
    int4 value24 = condition5.xxyy ? int4(8, 12, 8, 12) : int4(0, 4, 0, 4);
    int2 value25 = condition6 ? value24.yw : value24.xz;
    uint2 value26 = value23 >> 2u;
    bool2 condition7 = value26 != 0u;
    int2 value27 = condition7 ? value25 + 2 : value25;
    bool2 condition9 = value19.xz == 31744u;
    uint2 value31 = condition9 ? value14 + 0x7f800000u : (value13 >> 10u << 23u & 0xf800000u) + 0x38000000u + value14;
    bool4 condition8 = value19 != 0u;
    int2 value28 = condition8.yw ? 10 - ((condition7 ? value26 : value23) >> 1u != 0u ? value27 + 1 : value27) : 11;
    int2 value29 = value28 << 23;
    int2 value30 = int2(value19.yw) << value28;
    uint2 value32 = (condition8.xz ? value31
        : uint2(condition8.yw ? 947912704 - value29 + (value30 << 13 & 8380416) : 0)) & 0x7fffe000u;
    uint2 value33 = input.texcoord6.y & uint2(1023u, 0x80000000u);
    uint value34 = value33.x >> 8u;
    bool condition10 = value34 != 0u;
    uint value35 = condition10 ? value34 : value33.x;
    uint value36 = value35 >> 4u;
    bool condition11 = value36 != 0u;
    uint value37 = condition11 ? value36 : value35;
    int2 value38 = condition10 ? int2(8, 12) : int2(0, 4);
    int value39 = condition11 ? value38.y : value38.x;
    uint value40 = value37 >> 2u;
    bool condition12 = value40 != 0u;
    int value41 = condition12 ? value39 + 2 : value39;
    bool condition13 = value33.x != 0u;
    int value42 = condition13 ? 10 - ((condition12 ? value40 : value37) >> 1u != 0u ? value41 + 1 : value41) : 11;
    int value43 = condition13 ? 947912704 - (value42 << 23) + (int(value33.x) << value42 << 13 & 8380416) : 0;
    bool3 condition3 = value1.xyw != 0u;
    int value10 = condition3.y ? 10 - ((condition2 ? value8 : value7) >> 1u != 0u ? value9 + 1 : value9) : 11;
    int value11 = int(value1.y) << value10;
    int value12 = 947912704 - (value10 << 23);
    uint2 value18 = value16 + ((condition3.xz ? value17
        : uint2(uint(condition3.y ? value12 + (value11 << 13 & 8380416) : 0), uint(value43))) & 0x7fffe000u);
    uint value44 = value33.y + value32.y;
    float3 product3 = product.xyz * product.xyz;
    float value45;

    if (ParticleTransparencyMode == 1)
    {
        value45 = 250.0;
    }
    else
    {
        value45 = product3.x;
    }

    float value47 = max(input.normal0.x, 0.0001);
    float3 product4 = (asfloat(value1.z + value32.x) * input.texcoord8.w + asfloat(value18.y) * input.texcoord8.w)
        * (g_HDRParams.y * g_sunLight.m_color.xyz);
    float3 direction = normalize(input.texcoord8.xyz - g_cameraPos.xyz);
    float sum = g_cameraPos.y - g_waterLevel;
    float3 value49 = sum >= 0.0 ? g_cameraPos.xyz - sum * direction / direction.y : 0.0;
    float sum1 = g_waterLevel - input.texcoord8.y;
    float3 sum2 = value49 - input.texcoord8.xyz;
    float vectorLength = length(sum2);
    float sum3 = abs(sum1) + vectorLength;
    float product9 = -sum3 / g_rampDepth * 1.442695;
    float3 product10 = exp2(product9)
        * pow(tex2Dlod(g_rampSampler, float4(float2(saturate(sum3 / g_rampDepth), 0.5), 0.0, 0.0)).xyz, 2.2);
    float product11 = (normalize(input.texcoord8.xyz - value49).y - 1.0) * g_fogColorAndInvDepth.w;
    float value50 = min(exp2(-(vectorLength + sum2.y) * g_fogColorAndInvDepth.w * 1.442695), 1.0);
    float3 product12 = (exp2(vectorLength * product11 * 1.442695) - 1.0) / product11 * g_fogColorAndInvDepth.xyz
        * g_fogColorAndInvDepth.w;
    float value51 = min(abs(sum1) * 5.0, 1.0);
    float product13 = value51 * value51 * (3.0 - value51 * 2.0);
    float value;

    if (ParticleTransformMode == 1)
    {
        value = product.w;
    }
    else if (ParticleTransformMode == 2)
    {
        value = product.w * saturate((input.texcoord4.w - input.texcoord2.y) / (input.texcoord2.z - input.texcoord2.y));
    }

    float product2;

    if (ParticleTransformMode != 0)
    {
        float gradientY = ddy(input.texcoord4.w);
        float product1 = ddx(input.texcoord4.w) * g_screen.x;
        float factor = saturate(1.0 / input.texcoord3.w
            * (length(float3(product1, gradientY * g_screen.y, 0.00001)) / input.texcoord4.w - input.texcoord3.w));

        product2 = value * (1.0 - (3.0 - factor * 2.0) * (factor * factor));
    }
    else
    {
        product2 = product.w;
    }

    float2 value46;

    if (ParticleTransparencyMode == 0)
    {
        value46 = product3.yz * product2;
    }
    else
    {
        value46 = product3.yz;
    }

    float product5 = value46.x
        * (asfloat(value44) + (product4.y + asfloat(value18.x) * max(input.binormal0.x, 0.0001)));
    float product6 = value46.y * (asfloat(value44) + (product4.z + asfloat(value18.x) * max(input.tangent0.x, 0.0001)));
    float product7 = product2 * value45;
    float value48;

    if (ParticleTransparencyMode == 0)
    {
        value48 = product7;
    }
    else
    {
        value48 = product3.x;
    }

    if (ParticleTransparencyMode == 0)
    {
        product7 = saturate(product2 * input.texcoord3.x) * 250.0;
    }

    float product8 = floor(product7) * 0.004;
    float product14 = product13
        * (value48 * (asfloat(value44) + (product4.x + asfloat(value18.x) * value47)) * product10.x * value50
        + product12.x);

    output.sv_target0 = float4(product14, product13 * (product5 * product10.y * value50 + product12.y), product13
        * (product6 * product10.z * value50 + product12.z), product13 * product8);

    if (ParticleTransformMode == 0)
    {
        if (ParticleTransparencyMode == 0)
        {
            if (product.w < 0.0001)
            {
                discard;
            }
        }
        else if (product.w < input.texcoord3.y)
        {
            discard;
        }
    }
    else if (ParticleTransparencyMode == 0)
    {
        if (product2 < 0.0001)
        {
            discard;
        }
    }
    else if (product2 < input.texcoord3.y)
    {
        discard;
    }

    return output;
}

VS_OUTPUT fxo_entry3(VS_INPUT input, uniform int ParticleQuality, uniform int ParticleTransformMode,
    uniform int ShGridQuality)
{
    VS_OUTPUT output;
    float3 sum = input.position0 - g_cameraPos.xyz;
    float3 direction = normalize(sum);
    float2 sum1 = input.binormal0.xy * input.color1.y + (input.normal0.xy * input.color1.x + input.texcoord6.xy);
    float value1;

    if (ParticleQuality == 5 || ParticleQuality == 0)
    {
        value1 = input.texcoord1.y;
    }
    else
    {
        value1 = input.texcoord1.y - input.texcoord1.x;
    }

    float3 sum3 = direction * value1 + input.position0;
    uint value6 = asuint(input.texcoord3.w) >> 16u & 32768u;
    int value7 = 113 - int(asuint(input.texcoord3.w) >> 23u & 255u);
    uint4 value8 = asuint(input.texcoord3.zwww) & uint4(0x7f800000u, 0x7fffffu, 0x7fffffffu, 0x7f800000u);
    uint value9 = value7 < 24 ? value8.y + 0x800000u >> uint(value7) : 0u;
    uint value10 = 0x47ffe000u < value8.z ? 31743u : value8.z < 0x38800000u ? value9 >> 13u : value8.z
        + 0xc8000000u >> 13u;
    uint value11 = (asuint(input.texcoord3.w) >> 13u | asuint(input.texcoord3.w) >> 3u | asuint(input.texcoord3.w))
        & 1023u;
    bool2 condition1 = value8.xw == 0x7f800000u;
    uint value12 = value6 + ((condition1.y ? (value8.y != 0u ? value11 + 31744u : 31744u) : value10) & 32767u) << 16u;
    uint value13 = asuint(input.texcoord3.z) >> 16u & 32768u;
    int value14 = 113 - int(asuint(input.texcoord3.z) >> 23u & 255u);
    uint4 value15 = asuint(input.texcoord3.yyzz) & uint4(0x7fffffffu, 0x7f800000u, 0x7fffffu, 0x7fffffffu);
    uint value16 = (value14 < 24 ? value15.z + 0x800000u >> uint(value14) : 0u) >> 13u;
    uint2 value17 = value15.xw + 0xc8000000u >> 13u;
    bool2 condition2 = value15.xw < 0x38800000u;
    uint value19 = (asuint(input.texcoord3.z) >> 13u | asuint(input.texcoord3.z) >> 3u | asuint(input.texcoord3.z))
        & 1023u;
    uint value21 = asuint(input.texcoord4.w) >> 16u & 32768u;
    int value22 = 113 - int(asuint(input.texcoord4.w) >> 23u & 255u);
    uint4 value23 = asuint(input.texcoord4.zwww) & uint4(0x7f800000u, 0x7fffffu, 0x7fffffffu, 0x7f800000u);
    uint value24 = value22 < 24 ? value23.y + 0x800000u >> uint(value22) : 0u;
    uint value25 = 0x47ffe000u < value23.z ? 31743u : value23.z < 0x38800000u ? value24 >> 13u : value23.z
        + 0xc8000000u >> 13u;
    uint value26 = (asuint(input.texcoord4.w) >> 13u | asuint(input.texcoord4.w) >> 3u | asuint(input.texcoord4.w))
        & 1023u;
    bool2 condition3 = value23.xw == 0x7f800000u;
    uint value27 = value21 + ((condition3.y ? (value23.y != 0u ? value26 + 31744u : 31744u) : value25) & 32767u) << 16u;
    uint value28 = asuint(input.texcoord4.z) >> 16u & 32768u;
    int value29 = 113 - int(asuint(input.texcoord4.z) >> 23u & 255u);
    uint4 value30 = asuint(input.texcoord4.yyzz) & uint4(0x7fffffffu, 0x7f800000u, 0x7fffffu, 0x7fffffffu);
    uint value31 = (value29 < 24 ? value30.z + 0x800000u >> uint(value29) : 0u) >> 13u;
    uint2 value32 = value30.xw + 0xc8000000u >> 13u;
    bool2 condition4 = value30.xw < 0x38800000u;
    uint value34 = (asuint(input.texcoord4.z) >> 13u | asuint(input.texcoord4.z) >> 3u | asuint(input.texcoord4.z))
        & 1023u;
    uint value39 = asuint(input.texcoord3.y) >> 16u & 32768u;
    int value40 = 113 - int(asuint(input.texcoord3.y) >> 23u & 255u);
    uint4 value41 = asuint(input.texcoord3.xxxy) & uint4(0x7fffffu, 0x7fffffffu, 0x7f800000u, 0x7fffffu);
    uint2 value42 = value41.xw + 0x800000u;
    uint2 value18 = 0x47ffe000u < value15.xw ? 31743u : condition2
        ? uint2((value40 < 24 ? value42.y >> uint(value40) : 0u) >> 13u, value16) : value17;
    uint value20 = value12 + (value13
        + ((condition1.x ? (value15.z != 0u ? value19 + 31744u : 31744u) : value18.y) & 32767u));
    uint value43 = ((asuint(input.texcoord3.y) >> 13u | asuint(input.texcoord3.y) >> 3u | asuint(input.texcoord3.y))
        & 1023u) + 31744u;
    uint value46 = asuint(input.texcoord3.x) >> 16u & 32768u;
    int value47 = 113 - int(asuint(input.texcoord3.x) >> 23u & 255u);
    uint value48 = value47 < 24 ? value42.x >> uint(value47) : 0u;
    uint value49 = 0x47ffe000u < value41.y ? 31743u : value41.y < 0x38800000u ? value48 >> 13u : value41.y
        + 0xc8000000u >> 13u;
    uint value50 = asuint(input.texcoord3.x) >> 13u;
    uint2 value44 = value41.xw != 0u
        ? uint2(((value50 | asuint(input.texcoord3.x) >> 3u | asuint(input.texcoord3.x)) & 1023u) + 31744u, value43)
        : 31744u;
    uint value45 = (value15.y == 0x7f800000u ? value44.y : value18.x) & 32767u;
    uint value51 = (value39 + value45 << 16u) + (value46 + ((value41.z == 0x7f800000u ? value44.x : value49) & 32767u));
    uint value52 = asuint(input.texcoord4.y) >> 16u & 32768u;
    int value53 = 113 - int(asuint(input.texcoord4.y) >> 23u & 255u);
    uint4 value54 = asuint(input.texcoord4.xxxy) & uint4(0x7fffffu, 0x7fffffffu, 0x7f800000u, 0x7fffffu);
    uint2 value55 = value54.xw + 0x800000u;
    uint2 value33 = 0x47ffe000u < value30.xw ? 31743u : condition4
        ? uint2((value53 < 24 ? value55.y >> uint(value53) : 0u) >> 13u, value31) : value32;
    uint value35 = value27 + (value28
        + ((condition3.x ? (value30.z != 0u ? value34 + 31744u : 31744u) : value33.y) & 32767u));
    uint value56 = ((asuint(input.texcoord4.y) >> 13u | asuint(input.texcoord4.y) >> 3u | asuint(input.texcoord4.y))
        & 1023u) + 31744u;
    uint value59 = asuint(input.texcoord4.x) >> 16u & 32768u;
    int value60 = 113 - int(asuint(input.texcoord4.x) >> 23u & 255u);
    uint value61 = value60 < 24 ? value55.x >> uint(value60) : 0u;
    uint value62 = 0x47ffe000u < value54.y ? 31743u : value54.y < 0x38800000u ? value61 >> 13u : value54.y
        + 0xc8000000u >> 13u;
    uint value63 = asuint(input.texcoord4.x) >> 13u;
    uint2 value57 = value54.xw != 0u
        ? uint2(((value63 | asuint(input.texcoord4.x) >> 3u | asuint(input.texcoord4.x)) & 1023u) + 31744u, value56)
        : 31744u;
    uint value58 = (value30.y == 0x7f800000u ? value57.y : value33.x) & 32767u;

    output.texcoord0 = input.tangent0.xyxy * input.color1.xyxy + input.texcoord7;
    output.color0.xyz = input.color0.xyz;
    output.texcoord2 = input.texcoord1.xzw;
    output.texcoord3 = float4(input.texcoord2.xy, saturate(input.texcoord2.z), input.texcoord2.w);
    output.texcoord6 = uint4(value51, value20, (value52 + value58 << 16u)
        + (value59 + ((value54.z == 0x7f800000u ? value57.x : value62) & 32767u)), value35);
    output.texcoord9.xzw = input.texcoord5.xzw;

    bool condition5;
    float sum10;
    float3 product11;
    float4 product6;

    if (ParticleQuality != 5)
    {
        float dotProduct = dot(sum, sum);
        float4 factor1 = saturate((input.position0.xzxz - g_fogParams.m_innerBB) * g_fogParams.m_outerBB);
        float2 value36 = max(factor1.yw, factor1.xz);
        float value37 = 0.0 != g_fogParams.m_colorEdgeFog.w
            ? saturate((g_fogParams.m_scatterStartEnabled.z - input.position0.y * 0.001)
            * g_fogParams.m_scatterStartEnabled.w) * max(value36.y, value36.x) : 0.0;
        float product7 = (0.001 < abs(sum.y) ? sum.y : 0.001) * g_fogParams.m_densityHeightFalloffDistance.y;
        float ratio1 = (1.0 - exp2(-product7)) * g_fogParamsView.x / product7;
        float product8 = dotProduct * rsqrt(dotProduct);
        float3 product9 = pow(saturate(dot(direction, -g_sunLight.m_dir)),
            max(g_fogParams.m_scatterColorSunExp.w, 0.0001)) * g_fogParams.m_scatterColorSunExp.xyz;
        float product10 = max(product8 - g_fogParams.m_scatterStartEnabled.x, 0.0) * ratio1;
        float blended = lerp(1.0
            - min(exp2(-(max(product8 - g_fogParams.m_densityHeightFalloffDistance.z, 0.0) * ratio1)), 1.0), 1.0,
            value37);

        product11 = (g_fogParams.m_colorEdgeFog.xyz * blended + lerp(1.0 - min(exp2(-product10), 1.0), 1.0, value37)
            * product9) * g_fogParams.m_scatterStartEnabled.y;
        sum10 = 1.0 - blended * g_fogParams.m_scatterStartEnabled.y;

        if (g_volumetricFogParams.fogEnabled != 0u)
        {
            float3 transformed2 = mul(float4(input.position0, 1.0), g_jitteredViewProjMat).xyw;
            float2 factor2 = saturate(transformed2.xy / transformed2.z * float2(0.5, -0.5) + 0.5);
            float value38 = float(g_volumetricFogParams.fogTextureDepth);
            float sum11 = value38 * (length(sum) / g_volumetricFogParams.fogDistance)
                / g_volumetricFogParams.curveCConst + 1.0;
            float4 volumetricFogTextureSample = g_volumetricFogTexture.SampleLevel(SS_FILTER_LINEAR_ADDRESS_CLAMP_shared, float3(factor2, saturate(log2(sum11) * g_volumetricFogParams.curvePConst * 1.0000002 / value38)), 0.0);

            product11 = product11 * volumetricFogTextureSample.w + volumetricFogTextureSample.xyz;
            sum10 *= volumetricFogTextureSample.w;
        }

        condition5 = 0.0 != g_localFogForwardEnable.x;

        if ((ParticleQuality == 3 || ParticleQuality == 4) && ShGridQuality != 3)
        {
            product6 = 1.0 / fxo_size_g_shGrid3D(0u).z * float4(0.5, 1.5, 2.5, 6.5);
        }
    }

    float product, sum2, value2;
    float2 product2, product1, product4, product5;
    float3 direction1;

    if (ParticleTransformMode == 2)
    {
        bool condition = input.texcoord0.x < 0.0;
        int value = 0.0 < input.texcoord0.x ? 1 : 0;

        product = float(value + (condition ? -1 : 0))
            * sqrt(1.0 - min(dot(input.texcoord0.yz, input.texcoord0.yz), 1.0));
        product1 = input.texcoord0.yz * sum1.y;

        float3 sum4 = sum3 - g_cameraPos.xyz;
        float dotProduct1 = dot(sum4, float3(product, input.texcoord0.yz));
        float2 sum5 = sum4.yz - dotProduct1 * input.texcoord0.yz;

        direction1 = normalize(float3(sum5.y, sum4.x - dotProduct1 * product, sum5.x));
        product4 = input.texcoord0.yz * direction1.xy;
        product5 = direction1.yz * input.texcoord0.yz;
    }
    else
    {
        sum2 = input.binormal0.z * input.color1.y + (input.normal0.z * input.color1.x + input.texcoord6.z);

        if (ParticleTransformMode == 1)
        {
            product2 = sum1 * abs(input.texcoord0.x);
            value2 = product2.x;
        }
    }

    float value3;

    if (ParticleTransformMode == 2)
    {
        value2 = (product5.y - product4.x) * sum1.x + product * sum1.y;
    }
    else if (ParticleTransformMode == 1)
    {
        value3 = product2.y;
    }

    float value4;

    if (ParticleTransformMode == 2)
    {
        value3 = (direction1.x * product - product4.y) * sum1.x + product1.x;
    }
    else if (ParticleTransformMode == 1)
    {
        value4 = sum2 * abs(input.texcoord0.x);
    }

    if (ParticleTransformMode == 2)
    {
        value4 = (product5.x - product * direction1.z) * sum1.x + product1.y;
    }

    float value5, factor, sum7, sum8, sum6;
    float4 transformed, transformed1;

    if (ParticleTransformMode != 0)
    {
        transformed = mul(float4(float3(value2 + sum3.x, value3 + sum3.y, value4 + sum3.z), 1.0), g_viewProjMat);
    }
    else
    {
        float ratio = abs(input.texcoord0.x) / g_lodCameraPos.w;
        float2 product3 = sum1 * ratio;

        transformed1 = mul(float4(sum3, 1.0), g_viewProjMat);
        factor = saturate((transformed1.w - input.texcoord1.z) / (input.texcoord1.w - input.texcoord1.z));
        sum6 = transformed1.x + product3.x * g_aspect_ratio;
        sum7 = transformed1.y + product3.y;
        sum8 = transformed1.z + sum2 * ratio - transformed1.w * (0.0001 >= factor ? 1.0 : 0.0);
        value5 = transformed1.w;
    }

    float3 value64;

    if (ParticleTransformMode != 0)
    {
        value5 = transformed.w;
    }
    else
    {
        value64 = mul(float3(sum6, sum7, sum8), (float3x3)g_invViewProjMat);
    }

    if (ParticleTransformMode != 0)
    {
        value64 = mul(transformed.xyz, (float3x3)g_invViewProjMat);
    }

    float3 sum12 = value5 * g_invViewProjMat[3].xyz + value64;

    if (ParticleTransformMode == 0)
    {
        output.sv_position0 = float4(sum6, sum7, sum8, transformed1.w);
    }
    else
    {
        output.sv_position0 = transformed;
    }

    if (ParticleQuality == 5)
    {
        output.texcoord1 = 0.0;
    }
    else
    {
        output.texcoord1 = float4(condition5 ? product11 * g_localFogForwardParams.w + g_localFogForwardParams.xyz
            : product11, condition5 ? sum10 * g_localFogForwardParams.w : sum10);
    }

    if (ParticleTransformMode == 0)
    {
        output.color0.w = factor * input.color0.w;
    }
    else
    {
        output.color0.w = input.color0.w;
        output.texcoord4.w = transformed.w;
    }

    if (ParticleTransformMode == 0)
    {
        output.texcoord4.w = transformed1.w;
    }

    output.texcoord8.xyz = sum12;

    float sum9, value66;

    if (ParticleQuality == 4)
    {
        sum9 = input.texcoord5.w + 0.0001;

        bool condition8 = 0.0 < g_asmParams.x;
        float value65;

        if (condition8)
        {
            float3 transformed3 = mul(float4(sum12, 1.0), g_asmDistantIndexTexMat).xyz;
            float4 asmDistantIndexTextureSample = tex2Dlod(g_asmDistantIndexSampler, float4(transformed3.xy, 0.0, 0.0));
            float2 sum14 = floor(abs(asmDistantIndexTextureSample.w)) * g_asmParams.xy * transformed3.xy
                + asmDistantIndexTextureSample.xy;
            float sum15 = transformed3.z + asmDistantIndexTextureSample.z;
            float4 factor3 = saturate(g_asmParams.xyxy * float4(-0.6, -0.6, 0.6, 0.0) + sum14.xyxy);
            float asmDepthAtlasTextureSample = g_asmDepthAtlasTexture.SampleCmpLevelZero(SS_ASMDEPTHATLASSAMPLERLINEAR_shared, factor3.xy, sum15);
            float asmDepthAtlasTextureSample1 = g_asmDepthAtlasTexture.SampleCmpLevelZero(SS_ASMDEPTHATLASSAMPLERLINEAR_shared, factor3.zw, sum15);

            value65 = (g_asmDepthAtlasTexture.SampleCmpLevelZero(SS_ASMDEPTHATLASSAMPLERLINEAR_shared,
                saturate(g_asmParams.xy * float2(0.0, 0.6) + sum14), sum15)
                + (asmDepthAtlasTextureSample + asmDepthAtlasTextureSample1)) * 0.33333334;
        }
        else
        {
            value65 = 0.0;
        }

        value66 = condition8 ? value65 : 1.0;
    }

    float blended1, dotProduct2;
    float2 sum13;
    float3 direction2;

    if (ParticleQuality == 2 || ParticleQuality == 3 || ParticleQuality == 4)
    {
        direction2 = normalize(sum12 - (g_cameraDir * (abs(input.texcoord0.x) * input.texcoord4.x) + sum3));

        if ((ParticleQuality == 3 || ParticleQuality == 4) && ShGridQuality != 3)
        {
            sum13 = sum12.xz * g_shGridSize.zw - g_shGridSize.xy;

            float4 shGrid3DSample = g_shGrid3D.SampleLevel(g_SH3DSml_shared, float3(sum13, product6.w), 0.0);
            bool2 condition6 = sum13 < 0.0;
            bool condition9 = condition6.y || condition6.x;
            bool2 condition7 = 1.0 < sum13;

            blended1 = lerp(saturate((sum12.y - shGrid3DSample.w) * g_shGridFade), 1.0, condition9 || condition7.y
                || condition7.x ? 1.0 : 0.0);
        }

        if (ParticleQuality == 4)
        {
            dotProduct2 = dot(direction2, -g_cameraDir);
        }

        output.texcoord4.xyz = direction2;
    }
    else
    {
        output.texcoord4.xyz = float3(0.0, 1.0, 0.0);
    }

    if (ParticleQuality != 4)
    {
        output.texcoord5 = 0.0;
    }
    else
    {
        output.texcoord5 = g_cameraDir * (dotProduct2 * 2.0) + direction2;
        output.texcoord8.w = value66;
    }

    if (ParticleQuality != 4)
    {
        output.texcoord8.w = 1.0;
        output.texcoord9.y = input.texcoord5.y;
    }
    else
    {
        output.texcoord9.y = pow(saturate(dot(normalize(sum12 - g_cameraPos.xyz), -g_sunLight.m_dir)), sum9) * value66
            * input.texcoord5.y;
    }

    if (ParticleQuality == 5 || ParticleQuality == 0 || ParticleQuality == 1 || ParticleQuality == 2
        || ShGridQuality == 3)
    {
        output.normal0 = g_sh9[0];
    }
    else
    {
        output.normal0 = lerp(g_shGrid3D.SampleLevel(g_SH3DSml_shared, float3(sum13, product6.x), 0.0), g_sh9[0],
            blended1);
        output.binormal0 = lerp(g_shGrid3D.SampleLevel(g_SH3DSml_shared, float3(sum13, product6.y), 0.0), g_sh9[1],
            blended1);
    }

    if (ParticleQuality == 5 || ParticleQuality == 0 || ParticleQuality == 1 || ParticleQuality == 2
        || ShGridQuality == 3)
    {
        output.binormal0 = g_sh9[1];
        output.tangent0 = g_sh9[2];
    }
    else
    {
        output.tangent0 = lerp(g_shGrid3D.SampleLevel(g_SH3DSml_shared, float3(sum13, product6.z), 0.0), g_sh9[2],
            blended1);
    }

    return output;
}

PS_OUTPUT fxo_entry4(VS_OUTPUT input, uniform bool EnableClusteredShading, uniform int ParticleQuality,
    uniform int ParticleTransformMode, uniform int ParticleTransparencyMode)
{
    PS_OUTPUT output;

    if (g_waterLevel < input.texcoord8.y)
    {
        discard;
    }

    float4 diffuseMapSample = tex2D(ColorSampler, input.texcoord0.xy);
    float2 value = f16tof32(input.texcoord6.xy);
    float2 value2 = f16tof32(input.texcoord6.xy >> 16u);
    float product4 = value.y * input.texcoord8.w;
    float product7 = value2.x * input.texcoord8.w;
    float3 product8 = g_HDRParams.y * g_sunLight.m_color.xyz;
    float3 direction4 = normalize(input.texcoord8.xyz - g_cameraPos.xyz);
    float sum27 = g_cameraPos.y - g_waterLevel;
    float3 value28 = sum27 >= 0.0 ? g_cameraPos.xyz - sum27 * direction4 / direction4.y : 0.0;
    float sum28 = g_waterLevel - input.texcoord8.y;
    float3 sum29 = value28 - input.texcoord8.xyz;
    float vectorLength2 = length(sum29);
    float sum30 = abs(sum28) + vectorLength2;
    float product22 = -sum30 / g_rampDepth * 1.442695;
    float3 product23 = exp2(product22)
        * pow(tex2Dlod(g_rampSampler, float4(float2(saturate(sum30 / g_rampDepth), 0.5), 0.0, 0.0)).xyz, 2.2);
    float product24 = (normalize(input.texcoord8.xyz - value28).y - 1.0) * g_fogColorAndInvDepth.w;
    float value29 = min(exp2(-(vectorLength2 + sum29.y) * g_fogColorAndInvDepth.w * 1.442695), 1.0);
    float3 product25 = (exp2(vectorLength2 * product24 * 1.442695) - 1.0) / product24 * g_fogColorAndInvDepth.xyz
        * g_fogColorAndInvDepth.w;
    float value30 = min(abs(sum28) * 5.0, 1.0);
    float product26 = value30 * value30 * (3.0 - value30 * 2.0);
    float3 product21;
    float4 blended;

    if (ParticleQuality == 3 || ParticleQuality == 4)
    {
        blended = lerp(diffuseMapSample, tex2D(ColorSampler, input.texcoord0.zw), input.texcoord3.z);

        if (ParticleQuality == 4)
        {
            float dotProduct2 = dot(normalize(input.texcoord5), -g_sunLight.m_dir);

            product21 = pow(saturate(dotProduct2), input.texcoord9.z + 0.0001)
                * saturate(input.texcoord9.x - blended.w) * input.texcoord9.y * product8;
        }
    }

    float value1, product3, dotProduct, product6;
    float3 direction;

    if (EnableClusteredShading || ParticleQuality == 2 || ParticleQuality == 3 || ParticleQuality == 4)
    {
        direction = normalize(input.texcoord4.xyz);

        if (ParticleQuality == 2 || ParticleQuality == 3 || ParticleQuality == 4)
        {
            value1 = f16tof32(input.texcoord6.w);
            product3 = f16tof32(input.texcoord6.z >> 16u) * input.texcoord8.w;
            dotProduct = dot(direction, -g_sunLight.m_dir);
            product6 = dotProduct * -1.0;
        }
    }

    float diffuseMapW;
    float3 diffuseMapXyz;

    if (ParticleQuality == 5 || ParticleQuality == 0 || ParticleQuality == 1 || ParticleQuality == 2)
    {
        diffuseMapXyz = diffuseMapSample.xyz;
    }
    else
    {
        diffuseMapXyz = blended.xyz;
        diffuseMapW = blended.w;
    }

    if (ParticleQuality == 5 || ParticleQuality == 0 || ParticleQuality == 1 || ParticleQuality == 2)
    {
        diffuseMapW = diffuseMapSample.w;
    }

    float3 product = diffuseMapXyz * input.color0.xyz;
    float product1 = diffuseMapW * input.color0.w;
    float3 product5 = product * product;
    float value3;

    if (ParticleTransparencyMode == 1)
    {
        value3 = 250.0;
    }
    else
    {
        value3 = product5.y;
    }

    float value4;

    if (ParticleQuality == 5 || ParticleQuality == 0 || ParticleQuality == 1)
    {
        value4 = product7 + product4;
    }
    else
    {
        value4 = saturate(dotProduct) * product3
            + (product7 * (1.0 - pow(saturate(product6), value1 + 0.0001)) + product4);
    }

    float value5;

    if (ParticleQuality == 5 || ParticleQuality == 0 || ParticleQuality == 1)
    {
        value5 = input.normal0.x;
    }
    else
    {
        value5 = dot(input.normal0, float4(1.0, direction.yzx));
    }

    float value6;

    if (ParticleQuality == 5 || ParticleQuality == 0 || ParticleQuality == 1)
    {
        value6 = input.binormal0.x;
    }
    else
    {
        value6 = dot(input.binormal0, float4(1.0, direction.yzx));
    }

    float value7;

    if (ParticleQuality == 5 || ParticleQuality == 0 || ParticleQuality == 1)
    {
        value7 = input.tangent0.x;
    }
    else
    {
        value7 = dot(input.tangent0, float4(1.0, direction.yzx));
    }

    float3 product9 = value4 * product8;
    float sum1 = value2.y + (product9.x + value.x * max(value5, 0.0001));
    float sum2 = value2.y + (product9.y + value.x * max(value6, 0.0001));
    float sum3 = value2.y + (product9.z + value.x * max(value7, 0.0001));

    if (ParticleTransformMode == 2)
    {
        product1 *= saturate((input.texcoord4.w - input.texcoord2.y) / (input.texcoord2.z - input.texcoord2.y));
    }

    if (ParticleTransformMode != 0)
    {
        float gradientY = ddy(input.texcoord4.w);
        float product2 = ddx(input.texcoord4.w) * g_screen.x;
        float factor = saturate(1.0 / input.texcoord3.w
            * (length(float3(product2, gradientY * g_screen.y, 0.00001)) / input.texcoord4.w - input.texcoord3.w));

        product1 *= 1.0 - (3.0 - factor * 2.0) * (factor * factor);
    }
    else if (ParticleTransparencyMode == 0)
    {
        bool condition = product1 < 0.0001;

        if (ParticleQuality == 5 || ParticleQuality == 0 || ParticleQuality == 1 || ParticleQuality == 2)
        {
            if (condition)
            {
                discard;
            }
        }
        else if (condition)
        {
            discard;
        }
    }

    float product27;

    if (ParticleTransparencyMode == 0)
    {
        float sum, value31, value32;

        if (ParticleQuality == 1 || ParticleQuality == 2 || ParticleQuality == 3 || ParticleQuality == 4)
        {
            sum = input.texcoord2.x * 2.0;

            if (ParticleQuality == 1)
            {
                value31 = input.texcoord4.w;
            }
            else
            {
                value31 = (1.0 - diffuseMapW) * input.texcoord2.x + input.texcoord4.w;
            }
        }
        else
        {
            value32 = product5.x;
        }

        if (ParticleQuality == 1 || ParticleQuality == 2 || ParticleQuality == 3 || ParticleQuality == 4)
        {
            value32 = saturate(rcp(sum)
                * (abs(tex2Dlod(g_hierarchicalZMapSampler, float4(input.sv_position0.xy * g_screen.zw, 0.0, 0.0)).x)
                * g_farNearPlane.x - value31));
        }

        product27 = value32 * product1;

        if (ParticleTransformMode != 0)
        {
            if (product1 < 0.0001)
            {
                discard;
            }
        }
    }
    else if (ParticleTransformMode == 0)
    {
        if (product1 < input.texcoord3.y)
        {
            discard;
        }
    }
    else if (product1 < input.texcoord3.y)
    {
        discard;
    }

    if (EnableClusteredShading)
    {
        float3 transformed = mul(float4(input.texcoord8.xyz, 1.0), g_jitteredViewProjMat).xyw;
        float2 sum4 = transformed.xy / transformed.z * float2(0.5, -0.5) + 0.5;
        float sum5 = g_clusterShadingParams.z * 0.06 + 1.0;
        float product10 = rcp(log2(sum5) * 0.6931472) * log2(input.texcoord4.w * 0.06 + 1.0) * 0.6931472;
        uint4 localLightsFrustumSample = g_localLightsFrustum.Load(int4(int2(sum4 * g_clusterShadingParams.xy),
            int(uint(saturate(product10) * 16.0)), 0));
        uint value8 = localLightsFrustumSample.x & 0x3ffffu;
        uint value9 = localLightsFrustumSample.x >> 18u & 127u;
        uint value10 = localLightsFrustumSample.x >> 25u;
        float3 value11 = 0.0;

        [loop]
        for (uint index = 0u; index < value9; index++)
        {
            uint lightIndexList = g_lightIndexList[value8 + index];
            float3 sum6 = g_globalOmniLights[lightIndexList].position.xyz - input.texcoord8.xyz;
            float dotProduct1 = dot(sum6.yxz, sum6.yxz);
            float vectorLength = length(sum6.yxz);
            float3 direction1 = normalize(sum6.yxz);
            float colour = g_globalOmniLights[lightIndexList].colour.w;
            float position = g_globalOmniLights[lightIndexList].position.w;
            float factor1 = saturate(vectorLength < 0.6666667 * colour ? 1.0 / dotProduct1 : position * vectorLength
                - position * colour);
            float lightmaskParams = g_globalOmniLights[lightIndexList].lightmaskParams.x;
            uint value12 = asuint(lightmaskParams) >> 16u;
            uint value13 = 65535u & asuint(lightmaskParams);

            if (value12 != 65535u)
            {
                float sum7 = 1.5707963 - abs(direction1.x) * 0.156583;
                float value14 = sqrt(1.0 - abs(direction1.x));
                bool2 condition1 = 0.0 < direction1.xz;
                float value15 = condition1.x ? value14 * sum7 : 3.1415925 - sum7 * value14;
                bool condition2 = abs(direction1.z) < abs(direction1.y);
                float2 product11 = direction1.yz * rcp(direction1.zy);
                float value16 = condition2 ? product11.y : product11.x;
                float sum8 = 1.0584 - abs(value16) * 0.273;
                float2 value17 = condition1.y ? float2(3.1415925, 1.5707963) : float2(-3.1415925, -1.5707963);
                float sum9 = value16 * sum8 + (direction1.y < 0.0 ? value17.x : 0.0);
                float sum10 = value17.y - value16 * sum8;

                factor1 *= g_lightMaskTexture2DArray.SampleLevel(SS_FILTER_LINEAR_ADDRESS_CLAMP_shared,
                    float3(value15 * 0.3183099, (condition2 ? sum9 : sum10) * 0.15915495 + 0.5, float(value12)), 0.0).x;
            }

            if (value13 != 65535u)
            {
                bool4 condition3 = abs(sum6.xxyy) >= abs(sum6.yzxz);
                float3 ratio = rcp(abs(sum6));
                bool2 condition4 = condition3.yw && condition3.xz;
                float4 product12 = sum6.zyxz * ratio.xxyy;
                float2 sum11 = (condition4.x ? product12.xy : condition4.y ? product12.zw : sum6.xy * ratio.z) * 0.5
                    + 0.5;
                float lightmaskParams1 = g_globalOmniLights[lightIndexList].lightmaskParams.y;
                float value18 = float(65535u & asuint(lightmaskParams1));
                float product13 = sum11.x * float(asuint(lightmaskParams1) >> 16u);
                float2 lightmaskParams2 = g_globalOmniLights[lightIndexList].lightmaskParams.zw;

                factor1 *= g_lightMaskTexture2DArray.SampleLevel(SS_FILTER_LINEAR_ADDRESS_WRAP_shared,
                    float3(product13 * 0.01 + lightmaskParams2.x, sum11.y * value18 * 0.01 + lightmaskParams2.y,
                    float(value13)), 0.0).x;
            }

            value11 += factor1 * max(dot(direction, direction1.yxz), 0.0)
                * g_globalOmniLights[lightIndexList].colour.xyz;
        }

        uint value19 = value8 + value9;
        uint index1 = 0u;

        [loop]
        while (index1 < value10)
        {
            uint lightIndexList1 = g_lightIndexList[value19 + index1];
            float3 sum12 = g_globalSpotLights[lightIndexList1].position.xyz - input.texcoord8.xyz;
            float vectorLength1 = length(sum12);
            float3 direction2 = normalize(sum12);
            float3 orientation = g_globalSpotLights[lightIndexList1].orientation.xyz;
            float2 product14 = 0.0 * orientation.yz;
            float2 product15 = orientation.xz * 0.0;
            float orientation1 = g_globalSpotLights[lightIndexList1].orientation.w;
            float product16 = orientation1 * 0.0;
            float sum13 = product16 + (product15.y - orientation.x);
            float sum14 = orientation1 + (product15.x - product14.x);
            float sum15 = product16 + (orientation.y - product14.y);
            float sum16 = (orientation.y * sum14 - sum13 * orientation.z) * 2.0 + 0.0;
            float sum17 = (orientation.z * sum15 - sum14 * orientation.x) * 2.0 + 0.0;
            float sum18 = (orientation.x * sum13 - sum15 * orientation.y) * 2.0 + 1.0;
            float attenuation = g_globalSpotLights[lightIndexList1].attenuation.y;
            float attenuation1 = g_globalSpotLights[lightIndexList1].attenuation.x;
            float value20 = vectorLength1 < 0.6666667 * attenuation ? 1.0 / dot(sum12, sum12) : attenuation1
                * vectorLength1 - attenuation * attenuation1;
            float attenuation2 = g_globalSpotLights[lightIndexList1].attenuation.z;
            float product17 = saturate(value20)
                * saturate((dot(float3(-sum16, -sum17, -sum18), direction2) - attenuation2) / (1.0 - attenuation2));
            float lightmaskParams3 = g_globalSpotLights[lightIndexList1].lightmaskParams.x;
            uint value21 = asuint(lightmaskParams3) >> 16u;
            uint value22 = 65535u & asuint(lightmaskParams3);

            if (value21 != 65535u)
            {
                float3 sum19 = orientation1 * sum12 + (-orientation.yzx * sum12.zxy - sum12.yzx * -orientation.zxy);
                float3 direction3 = normalize((-orientation * sum19.yzx - sum19 * -orientation.yzx) * 2.0 + sum12.zxy);
                float sum20 = 1.5707963 - abs(direction3.x) * 0.156583;
                float value23 = sqrt(1.0 - abs(direction3.x));
                bool2 condition5 = 0.0 < direction3.xy;
                float value24 = condition5.x ? value23 * sum20 : 3.1415925 - sum20 * value23;
                bool condition6 = abs(direction3.y) < abs(direction3.z);
                float2 product18 = direction3.yz * rcp(direction3.zy);
                float value25 = condition6 ? product18.x : product18.y;
                float sum21 = 1.0584 - abs(value25) * 0.273;
                float2 value26 = condition5.y ? float2(3.1415925, 1.5707963) : float2(-3.1415925, -1.5707963);
                float sum22 = value25 * sum21 + (direction3.z < 0.0 ? value26.x : 0.0);
                float sum23 = value26.y - value25 * sum21;

                product17 *= g_lightMaskTexture2DArray.SampleLevel(SS_FILTER_LINEAR_ADDRESS_CLAMP_shared,
                    float3(1.0 - value24 * 0.3183099, (condition6 ? sum22 : sum23) * 0.15915495 + 0.5, float(value21)),
                    0.0).x;
            }

            if (value22 != 65535u)
            {
                float product19 = 1.1 * g_globalSpotLights[lightIndexList1].attenuation.w;
                float3 sum24 = orientation1 * sum12 + (-orientation.yzx * sum12.zxy - sum12.yzx * -orientation.zxy);
                float3 sum25 = (-orientation * sum24.yzx - sum24 * -orientation.yzx) * 2.0 + sum12.zxy;
                float2 sum26 = 0.5 - rcp(rcp(attenuation) * sum25.x) * (rcp(product19) * sum25.yz) * 0.5;
                float lightmaskParams4 = g_globalSpotLights[lightIndexList1].lightmaskParams.y;
                float value27 = float(65535u & asuint(lightmaskParams4));
                float product20 = sum26.x * float(asuint(lightmaskParams4) >> 16u);
                float2 lightmaskParams5 = g_globalSpotLights[lightIndexList1].lightmaskParams.zw;

                product17 *= g_lightMaskTexture2DArray.SampleLevel(SS_FILTER_LINEAR_ADDRESS_WRAP_shared,
                    float3(product20 * 0.01 + lightmaskParams5.x, sum26.y * value27 * 0.01 + lightmaskParams5.y,
                    float(value22)), 0.0).x;
            }

            index1 += 1u;
            value11 += product17 * max(dot(direction, direction2), 0.0)
                * g_globalSpotLights[lightIndexList1].colour.xyz;
        }

        sum1 += value11.x;
        sum2 += value11.y;
        sum3 += value11.z;
    }

    if (ParticleQuality == 4)
    {
        sum1 += product21.x;
        sum2 += product21.y;
        sum3 += product21.z;
    }

    if ((ParticleQuality == 1 || ParticleQuality == 2 || ParticleQuality == 3 || ParticleQuality == 4)
        && ParticleTransparencyMode == 0)
    {
        product1 = product27;
        product27 *= product5.x;
    }
    else if (ParticleTransparencyMode == 1)
    {
        product27 = product5.x;
    }

    float value33;

    if (ParticleTransparencyMode == 0)
    {
        value33 = product5.z * product1;
    }
    else
    {
        value33 = product5.z;
    }

    float product28 = product1 * value3;
    float value34;

    if (ParticleTransparencyMode == 0)
    {
        value34 = product28;
    }
    else
    {
        value34 = product5.y;
    }

    if (ParticleTransparencyMode == 0)
    {
        product28 = saturate(product1 * input.texcoord3.x) * 250.0;
    }

    float product29 = product26 * (product27 * sum1 * product23.x * value29 + product25.x);
    float product30 = product26 * (value34 * sum2 * product23.y * value29 + product25.y);
    float product31 = product26 * (value33 * sum3 * product23.z * value29 + product25.z);
    float product32 = product26 * (floor(product28) * 0.004);

    output.sv_target0.w = product32;

    float3 value35;

    if (ParticleQuality != 5 && ParticleTransparencyMode == 0)
    {
        value35 = product32 * input.texcoord1.xyz;
    }
    else if (ParticleQuality != 5)
    {
        value35 = input.texcoord1.xyz;
    }

    if (ParticleQuality != 5)
    {
        output.sv_target0.xyz = float3(product29 * input.texcoord1.w + value35.x, product30 * input.texcoord1.w
            + value35.y, product31 * input.texcoord1.w + value35.z);
    }
    else
    {
        output.sv_target0.xyz = float3(product29, product30, product31);
    }

    return output;
}

PS_OUTPUT fxo_entry5(VS_OUTPUT input, uniform int ParticleQuality, uniform int ParticleTransformMode,
    uniform int ParticleTransparencyMode)
{
    PS_OUTPUT output;

    if (g_waterLevel < input.texcoord8.y)
    {
        discard;
    }

    float4 diffuseMapSample = tex2D(ColorSampler, input.texcoord0.xy);
    uint4 value1 = input.texcoord6.xxxy & uint4(31744u, 1023u, 0x80000000u, 31744u);
    uint value2 = value1.y >> 8u;
    bool condition = value2 != 0u;
    uint value3 = condition ? value2 : value1.y;
    uint value4 = value3 >> 4u;
    int2 value5 = condition ? int2(8, 12) : int2(0, 4);
    bool condition1 = value4 != 0u;
    int value6 = condition1 ? value5.y : value5.x;
    uint value7 = condition1 ? value4 : value3;
    uint value8 = value7 >> 2u;
    bool condition2 = value8 != 0u;
    int value9 = condition2 ? value6 + 2 : value6;
    bool2 condition4 = value1.xw == 31744u;
    uint2 value13 = input.texcoord6.xy >> 16u;
    uint2 value14 = value13 << 13u & 0x7fe000u;
    uint2 value15 = input.texcoord6.xy << 13u & 0x7fe000u;
    uint2 value16 = input.texcoord6.xy << 16u & 0x80000000u;
    uint2 value17 = condition4 ? value15 + 0x7f800000u : (input.texcoord6.xy >> 10u << 23u & 0xf800000u) + 0x38000000u
        + value15;
    uint4 value19 = value13.xxyy & uint4(31744u, 1023u, 31744u, 1023u);
    uint2 value20 = value19.yw >> 8u;
    bool2 condition5 = value20 != 0u;
    uint2 value21 = condition5 ? value20 : value19.yw;
    uint2 value22 = value21 >> 4u;
    bool2 condition6 = value22 != 0u;
    uint2 value23 = condition6 ? value22 : value21;
    int4 value24 = condition5.xxyy ? int4(8, 12, 8, 12) : int4(0, 4, 0, 4);
    int2 value25 = condition6 ? value24.yw : value24.xz;
    uint2 value26 = value23 >> 2u;
    bool2 condition7 = value26 != 0u;
    int2 value27 = condition7 ? value25 + 2 : value25;
    bool2 condition9 = value19.xz == 31744u;
    uint2 value31 = condition9 ? value14 + 0x7f800000u : (value13 >> 10u << 23u & 0xf800000u) + 0x38000000u + value14;
    bool4 condition8 = value19 != 0u;
    int2 value28 = condition8.yw ? 10 - ((condition7 ? value26 : value23) >> 1u != 0u ? value27 + 1 : value27) : 11;
    int2 value29 = value28 << 23;
    int2 value30 = int2(value19.yw) << value28;
    uint2 value32 = (condition8.xz ? value31
        : uint2(condition8.yw ? 947912704 - value29 + (value30 << 13 & 8380416) : 0)) & 0x7fffe000u;
    uint2 value33 = input.texcoord6.y & uint2(1023u, 0x80000000u);
    uint value35 = value33.x >> 8u;
    bool condition10 = value35 != 0u;
    uint value36 = condition10 ? value35 : value33.x;
    uint value37 = value36 >> 4u;
    bool condition11 = value37 != 0u;
    uint value38 = condition11 ? value37 : value36;
    int2 value39 = condition10 ? int2(8, 12) : int2(0, 4);
    int value40 = condition11 ? value39.y : value39.x;
    uint value41 = value38 >> 2u;
    bool condition12 = value41 != 0u;
    int value42 = condition12 ? value40 + 2 : value40;
    bool condition13 = value33.x != 0u;
    int value43 = condition13 ? 10 - ((condition12 ? value41 : value38) >> 1u != 0u ? value42 + 1 : value42) : 11;
    int value44 = condition13 ? 947912704 - (value43 << 23) + (int(value33.x) << value43 << 13 & 8380416) : 0;
    bool3 condition3 = value1.xyw != 0u;
    int value10 = condition3.y ? 10 - ((condition2 ? value8 : value7) >> 1u != 0u ? value9 + 1 : value9) : 11;
    int value11 = int(value1.y) << value10;
    int value12 = 947912704 - (value10 << 23);
    uint2 value18 = value16 + ((condition3.xz ? value17
        : uint2(uint(condition3.y ? value12 + (value11 << 13 & 8380416) : 0), uint(value44))) & 0x7fffe000u);
    uint value45 = value33.y + value32.y;
    float product4 = asfloat(value18.y) * input.texcoord8.w;
    float product7 = asfloat(value1.z + value32.x) * input.texcoord8.w;
    float3 product8 = g_HDRParams.y * g_sunLight.m_color.xyz;
    float3 direction1 = normalize(input.texcoord8.xyz - g_cameraPos.xyz);
    float sum4 = g_cameraPos.y - g_waterLevel;
    float3 value81 = sum4 >= 0.0 ? g_cameraPos.xyz - sum4 * direction1 / direction1.y : 0.0;
    float sum5 = g_waterLevel - input.texcoord8.y;
    float3 sum6 = value81 - input.texcoord8.xyz;
    float vectorLength = length(sum6);
    float sum7 = abs(sum5) + vectorLength;
    float product11 = -sum7 / g_rampDepth * 1.442695;
    float3 product12 = exp2(product11)
        * pow(tex2Dlod(g_rampSampler, float4(float2(saturate(sum7 / g_rampDepth), 0.5), 0.0, 0.0)).xyz, 2.2);
    float product13 = (normalize(input.texcoord8.xyz - value81).y - 1.0) * g_fogColorAndInvDepth.w;
    float value82 = min(exp2(-(vectorLength + sum6.y) * g_fogColorAndInvDepth.w * 1.442695), 1.0);
    float3 product14 = (exp2(vectorLength * product13 * 1.442695) - 1.0) / product13 * g_fogColorAndInvDepth.xyz
        * g_fogColorAndInvDepth.w;
    float value83 = min(abs(sum5) * 5.0, 1.0);
    float product15 = value83 * value83 * (3.0 - value83 * 2.0);
    float3 product10;
    float4 diffuseMapXyzw;

    if (ParticleQuality == 3 || ParticleQuality == 4)
    {
        diffuseMapXyzw = lerp(diffuseMapSample, tex2D(ColorSampler, input.texcoord0.zw), input.texcoord3.z);

        if (ParticleQuality == 4)
        {
            float dotProduct1 = dot(normalize(input.texcoord5), -g_sunLight.m_dir);

            product10 = pow(saturate(dotProduct1), input.texcoord9.z + 0.0001)
                * saturate(input.texcoord9.x - diffuseMapXyzw.w) * input.texcoord9.y * product8;
        }
    }

    float product3, dotProduct, product6;
    float3 direction;
    uint value75;

    if (ParticleQuality == 2 || ParticleQuality == 3 || ParticleQuality == 4)
    {
        direction = normalize(input.texcoord4.xyz);

        uint2 value34 = input.texcoord6.zw & uint2(0x80000000u, 31744u);
        uint value46 = input.texcoord6.z >> 16u;
        uint2 value47 = value46 & uint2(31744u, 1023u);
        uint value48 = value47.y >> 8u;
        bool condition14 = value48 != 0u;
        uint value49 = condition14 ? value48 : value47.y;
        uint value50 = value49 >> 4u;
        bool condition15 = value50 != 0u;
        uint value51 = condition15 ? value50 : value49;
        int2 value52 = condition14 ? int2(8, 12) : int2(0, 4);
        int value53 = condition15 ? value52.y : value52.x;
        uint value54 = value51 >> 2u;
        bool condition16 = value54 != 0u;
        int value55 = condition16 ? value53 + 2 : value53;
        bool condition18 = value47.x == 31744u;
        uint value59 = value46 << 13u & 0x7fe000u;
        uint value60 = (input.texcoord6.w >> 10u << 23u & 0xf800000u) + 0x38000000u;
        uint value61 = condition18 ? value59 + 0x7f800000u : (value46 >> 10u << 23u & 0xf800000u) + 0x38000000u
            + value59;
        bool2 condition17 = value47 != 0u;
        int value56 = condition17.y ? 10 - ((condition16 ? value54 : value51) >> 1u != 0u ? value55 + 1 : value55) : 11;
        int value57 = 947912704 - (value56 << 23);
        int value58 = int(value47.y) << value56 << 13;
        uint value62 = input.texcoord6.w & 1023u;
        uint value63 = value62 >> 8u;
        bool condition19 = value63 != 0u;
        uint value64 = condition19 ? value63 : value62;
        uint value65 = value64 >> 4u;
        bool condition20 = value65 != 0u;
        uint value66 = condition20 ? value65 : value64;
        int2 value67 = condition19 ? int2(8, 12) : int2(0, 4);
        int value68 = condition20 ? value67.y : value67.x;
        uint value69 = value66 >> 2u;
        bool condition21 = value69 != 0u;
        int value70 = condition21 ? value68 + 2 : value68;
        bool condition22 = value62 != 0u;
        int value71 = condition22 ? 10 - ((condition21 ? value69 : value66) >> 1u != 0u ? value70 + 1 : value70) : 11;
        int value72 = condition22 ? 947912704 - (value71 << 23) + (int(value62) << value71 << 13 & 8380416) : 0;
        bool condition23 = value34.y == 31744u;
        uint value73 = input.texcoord6.w << 13u & 0x7fe000u;
        uint value74 = input.texcoord6.w << 16u & 0x80000000u;

        value75 = value74 + ((value34.y != 0u ? (condition23 ? value73 + 0x7f800000u : value60 + value73)
            : uint(value72)) & 0x7fffe000u);
        product3 = asfloat(value34.x
            + ((condition17.x ? value61 : uint(condition17.y ? value57 + (value58 & 8380416) : 0)) & 0x7fffe000u))
            * input.texcoord8.w;
        dotProduct = dot(direction, -g_sunLight.m_dir);
        product6 = dotProduct * -1.0;
    }

    if (ParticleQuality == 5 || ParticleQuality == 0 || ParticleQuality == 1 || ParticleQuality == 2)
    {
        diffuseMapXyzw = diffuseMapSample;
    }

    float4 product = diffuseMapXyzw * input.color0;
    float3 product5 = product.xyz * product.xyz;
    float value76;

    if (ParticleTransparencyMode == 1)
    {
        value76 = 250.0;
    }
    else
    {
        value76 = product5.y;
    }

    float value77;

    if (ParticleQuality == 5 || ParticleQuality == 0 || ParticleQuality == 1)
    {
        value77 = product7 + product4;
    }
    else
    {
        value77 = saturate(dotProduct) * product3
            + (product7 * (1.0 - pow(saturate(product6), asfloat(value75) + 0.0001)) + product4);
    }

    float value78;

    if (ParticleQuality == 5 || ParticleQuality == 0 || ParticleQuality == 1)
    {
        value78 = input.normal0.x;
    }
    else
    {
        value78 = dot(input.normal0, float4(1.0, direction.yzx));
    }

    float value79;

    if (ParticleQuality == 5 || ParticleQuality == 0 || ParticleQuality == 1)
    {
        value79 = input.binormal0.x;
    }
    else
    {
        value79 = dot(input.binormal0, float4(1.0, direction.yzx));
    }

    float value80;

    if (ParticleQuality == 5 || ParticleQuality == 0 || ParticleQuality == 1)
    {
        value80 = input.tangent0.x;
    }
    else
    {
        value80 = dot(input.tangent0, float4(1.0, direction.yzx));
    }

    float3 product9 = value77 * product8;
    float sum1 = asfloat(value45) + (product9.x + asfloat(value18.x) * max(value78, 0.0001));
    float sum2 = asfloat(value45) + (product9.y + asfloat(value18.x) * max(value79, 0.0001));
    float sum3 = asfloat(value45) + (product9.z + asfloat(value18.x) * max(value80, 0.0001));

    if (ParticleQuality == 4)
    {
        sum1 += product10.x;
        sum2 += product10.y;
        sum3 += product10.z;
    }

    float value;

    if (ParticleTransformMode == 1)
    {
        value = product.w;
    }
    else if (ParticleTransformMode == 2)
    {
        value = product.w * saturate((input.texcoord4.w - input.texcoord2.y) / (input.texcoord2.z - input.texcoord2.y));
    }

    float product2;

    if (ParticleTransformMode != 0)
    {
        float gradientY = ddy(input.texcoord4.w);
        float product1 = ddx(input.texcoord4.w) * g_screen.x;
        float factor = saturate(1.0 / input.texcoord3.w
            * (length(float3(product1, gradientY * g_screen.y, 0.00001)) / input.texcoord4.w - input.texcoord3.w));

        product2 = value * (1.0 - (3.0 - factor * 2.0) * (factor * factor));
    }
    else
    {
        product2 = product.w;

        if (ParticleTransparencyMode == 0)
        {
            if (product.w < 0.0001)
            {
                discard;
            }
        }
    }

    if (ParticleTransformMode != 0 && ParticleTransparencyMode == 0)
    {
        if (product2 < 0.0001)
        {
            discard;
        }
    }
    else if (ParticleTransparencyMode == 1)
    {
        if (ParticleTransformMode == 0)
        {
            if (product.w < input.texcoord3.y)
            {
                discard;
            }
        }
        else if (product2 < input.texcoord3.y)
        {
            discard;
        }
    }

    float product16;

    if (ParticleTransparencyMode == 0)
    {
        float sum, value84, value85;

        if (ParticleQuality == 1 || ParticleQuality == 2 || ParticleQuality == 3 || ParticleQuality == 4)
        {
            sum = input.texcoord2.x * 2.0;

            if (ParticleQuality == 1)
            {
                value84 = input.texcoord4.w;
            }
            else
            {
                value84 = (1.0 - diffuseMapXyzw.w) * input.texcoord2.x + input.texcoord4.w;
            }
        }
        else
        {
            value85 = product5.x;
        }

        if (ParticleQuality == 1 || ParticleQuality == 2 || ParticleQuality == 3 || ParticleQuality == 4)
        {
            value85 = saturate(1.0 / sum
                * (abs(tex2Dlod(g_hierarchicalZMapSampler, float4(input.sv_position0.xy * g_screen.zw, 0.0, 0.0)).x)
                * g_farNearPlane.x - value84));
        }

        product16 = value85 * product2;

        if (ParticleQuality == 1 || ParticleQuality == 2 || ParticleQuality == 3 || ParticleQuality == 4)
        {
            product2 = product16;
            product16 *= product5.x;
        }
    }
    else
    {
        product16 = product5.x;
    }

    float value86;

    if (ParticleTransparencyMode == 0)
    {
        value86 = product5.z * product2;
    }
    else
    {
        value86 = product5.z;
    }

    float product17 = product2 * value76;
    float value87;

    if (ParticleTransparencyMode == 0)
    {
        value87 = product17;
    }
    else
    {
        value87 = product5.y;
    }

    if (ParticleTransparencyMode == 0)
    {
        product17 = saturate(product2 * input.texcoord3.x) * 250.0;
    }

    float product18 = product15 * (product16 * sum1 * product12.x * value82 + product14.x);
    float product19 = product15 * (value87 * sum2 * product12.y * value82 + product14.y);
    float product20 = product15 * (value86 * sum3 * product12.z * value82 + product14.z);
    float product21 = product15 * (floor(product17) * 0.004);

    output.sv_target0.w = product21;

    float3 value88;

    if (ParticleQuality != 5 && ParticleTransparencyMode == 0)
    {
        value88 = product21 * input.texcoord1.xyz;
    }
    else if (ParticleQuality != 5)
    {
        value88 = input.texcoord1.xyz;
    }

    if (ParticleQuality != 5)
    {
        output.sv_target0.xyz = float3(product18 * input.texcoord1.w + value88.x, product19 * input.texcoord1.w
            + value88.y, product20 * input.texcoord1.w + value88.z);
    }
    else
    {
        output.sv_target0.xyz = float3(product18, product19, product20);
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
            DepthAccess = READ;
            DepthBias = 0.0;
            SlopeScaledDepthBias = 0.0;
            DepthFunc = (g_reverseDepthEnable) ? GEQUAL : LEQUAL;
            CullMode = NONE;
            FillMode = SOLID;
            StencilFunc = (g_offscreenMode == 2) ? EQUAL : ALWAYS;
            StencilFail = KEEP;
            StencilDepthFail = KEEP;
            StencilPass = KEEP;
            StencilRef = 1;
            StencilMask = 15;
            StencilWriteMask = 0;
            ColorWriteMask0 = (g_offscreenMode == 1) ? RED | GREEN | BLUE : ALL;
            ColorWriteMask1 = (g_offscreenMode == 1) ? ALPHA : NONE;
            ColorWriteMask2 = NONE;
            ColorWriteMask3 = NONE;
            ColorWriteMask4 = NONE;
            MultisampleEnable = false;
            AlphaToCoverage = false;
        };
        VertexShader = compile vs_4_0 fxo_entry0(g_particleQuality, g_particleTransformMode);
        PixelShader = compile ps_5 fxo_entry1(g_enableClusteredShading, g_particleDebugMode, g_particleTransformMode, g_particleTransparencyMode);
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
            DepthAccess = READ;
            DepthBias = 0.0;
            SlopeScaledDepthBias = 0.0;
            DepthFunc = (g_reverseDepthEnable) ? GEQUAL : LEQUAL;
            CullMode = NONE;
            FillMode = SOLID;
            StencilFunc = (g_offscreenMode == 2) ? EQUAL : ALWAYS;
            StencilFail = KEEP;
            StencilDepthFail = KEEP;
            StencilPass = KEEP;
            StencilRef = 1;
            StencilMask = 15;
            StencilWriteMask = 0;
            ColorWriteMask0 = (g_offscreenMode == 1) ? RED | GREEN | BLUE : ALL;
            ColorWriteMask1 = (g_offscreenMode == 1) ? ALPHA : NONE;
            ColorWriteMask2 = NONE;
            ColorWriteMask3 = NONE;
            ColorWriteMask4 = NONE;
            MultisampleEnable = false;
            AlphaToCoverage = false;
        };
        VertexShader = compile vs_4_0 fxo_entry0(g_particleQuality, g_particleTransformMode);
        PixelShader = compile ps_4_0 fxo_entry2(g_particleDebugMode, g_particleTransformMode, g_particleTransparencyMode);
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
            DepthAccess = READ;
            DepthBias = 0.0;
            SlopeScaledDepthBias = 0.0;
            DepthFunc = (g_reverseDepthEnable) ? GEQUAL : LEQUAL;
            CullMode = NONE;
            FillMode = SOLID;
            StencilFunc = (g_offscreenMode == 2) ? EQUAL : ALWAYS;
            StencilFail = KEEP;
            StencilDepthFail = KEEP;
            StencilPass = KEEP;
            StencilRef = 1;
            StencilMask = 15;
            StencilWriteMask = 0;
            ColorWriteMask0 = (g_offscreenMode == 1) ? RED | GREEN | BLUE : ALL;
            ColorWriteMask1 = (g_offscreenMode == 1) ? ALPHA : NONE;
            ColorWriteMask2 = NONE;
            ColorWriteMask3 = NONE;
            ColorWriteMask4 = NONE;
            MultisampleEnable = false;
            AlphaToCoverage = false;
        };
        VertexShader = compile vs_4_0 fxo_entry3(g_particleQuality, g_particleTransformMode, g_shGridQuality);
        PixelShader = compile ps_5 fxo_entry4(g_enableClusteredShading, g_particleQuality, g_particleTransformMode, g_particleTransparencyMode);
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
            DepthAccess = READ;
            DepthBias = 0.0;
            SlopeScaledDepthBias = 0.0;
            DepthFunc = (g_reverseDepthEnable) ? GEQUAL : LEQUAL;
            CullMode = NONE;
            FillMode = SOLID;
            StencilFunc = (g_offscreenMode == 2) ? EQUAL : ALWAYS;
            StencilFail = KEEP;
            StencilDepthFail = KEEP;
            StencilPass = KEEP;
            StencilRef = 1;
            StencilMask = 15;
            StencilWriteMask = 0;
            ColorWriteMask0 = (g_offscreenMode == 1) ? RED | GREEN | BLUE : ALL;
            ColorWriteMask1 = (g_offscreenMode == 1) ? ALPHA : NONE;
            ColorWriteMask2 = NONE;
            ColorWriteMask3 = NONE;
            ColorWriteMask4 = NONE;
            MultisampleEnable = false;
            AlphaToCoverage = false;
        };
        VertexShader = compile vs_4_0 fxo_entry3(g_particleQuality, g_particleTransformMode, g_shGridQuality);
        PixelShader = compile ps_4_0 fxo_entry5(g_particleQuality, g_particleTransformMode, g_particleTransparencyMode);
    }
}

