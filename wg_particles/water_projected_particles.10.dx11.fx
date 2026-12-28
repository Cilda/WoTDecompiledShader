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
    float3 sum1 = direction * input.texcoord1.y + input.position0;
    float3 sum2 = input.binormal0 * input.color1.y + (input.normal0 * input.color1.x + input.texcoord6);
    float3 product3 = sum2 * abs(input.texcoord0.x);
    float3 sum3 = product3 + sum1;
    uint value8 = asuint(input.texcoord3.w) >> 16u & 32768u;
    int value9 = 113 - int(asuint(input.texcoord3.w) >> 23u & 255u);
    uint4 value10 = asuint(input.texcoord3.zwww) & uint4(0x7f800000u, 0x7fffffu, 0x7fffffffu, 0x7f800000u);
    uint value11 = value9 < 24 ? value10.y + 0x800000u >> uint(value9) : 0u;
    uint value12 = 0x47ffe000u < value10.z ? 31743u : value10.z < 0x38800000u ? value11 >> 13u : value10.z
        + 0xc8000000u >> 13u;
    uint value13 = (asuint(input.texcoord3.w) >> 13u | asuint(input.texcoord3.w) >> 3u | asuint(input.texcoord3.w))
        & 1023u;
    bool2 condition3 = value10.xw == 0x7f800000u;
    uint value14 = value8 + ((condition3.y ? (value10.y != 0u ? value13 + 31744u : 31744u) : value12) & 32767u) << 16u;
    uint value15 = asuint(input.texcoord3.z) >> 16u & 32768u;
    int value16 = 113 - int(asuint(input.texcoord3.z) >> 23u & 255u);
    uint4 value17 = asuint(input.texcoord3.yyzz) & uint4(0x7fffffffu, 0x7f800000u, 0x7fffffu, 0x7fffffffu);
    uint value18 = (value16 < 24 ? value17.z + 0x800000u >> uint(value16) : 0u) >> 13u;
    uint2 value19 = value17.xw + 0xc8000000u >> 13u;
    bool2 condition4 = value17.xw < 0x38800000u;
    uint value21 = (asuint(input.texcoord3.z) >> 13u | asuint(input.texcoord3.z) >> 3u | asuint(input.texcoord3.z))
        & 1023u;
    uint value23 = asuint(input.texcoord4.w) >> 16u & 32768u;
    int value24 = 113 - int(asuint(input.texcoord4.w) >> 23u & 255u);
    uint4 value25 = asuint(input.texcoord4.zwww) & uint4(0x7f800000u, 0x7fffffu, 0x7fffffffu, 0x7f800000u);
    uint value26 = value24 < 24 ? value25.y + 0x800000u >> uint(value24) : 0u;
    uint value27 = 0x47ffe000u < value25.z ? 31743u : value25.z < 0x38800000u ? value26 >> 13u : value25.z
        + 0xc8000000u >> 13u;
    uint value28 = (asuint(input.texcoord4.w) >> 13u | asuint(input.texcoord4.w) >> 3u | asuint(input.texcoord4.w))
        & 1023u;
    bool2 condition5 = value25.xw == 0x7f800000u;
    uint value29 = value23 + ((condition5.y ? (value25.y != 0u ? value28 + 31744u : 31744u) : value27) & 32767u) << 16u;
    uint value30 = asuint(input.texcoord4.z) >> 16u & 32768u;
    int value31 = 113 - int(asuint(input.texcoord4.z) >> 23u & 255u);
    uint4 value32 = asuint(input.texcoord4.yyzz) & uint4(0x7fffffffu, 0x7f800000u, 0x7fffffu, 0x7fffffffu);
    uint value33 = (value31 < 24 ? value32.z + 0x800000u >> uint(value31) : 0u) >> 13u;
    uint2 value34 = value32.xw + 0xc8000000u >> 13u;
    bool2 condition6 = value32.xw < 0x38800000u;
    uint value36 = (asuint(input.texcoord4.z) >> 13u | asuint(input.texcoord4.z) >> 3u | asuint(input.texcoord4.z))
        & 1023u;
    uint value38 = asuint(input.texcoord3.y) >> 16u & 32768u;
    int value39 = 113 - int(asuint(input.texcoord3.y) >> 23u & 255u);
    uint4 value40 = asuint(input.texcoord3.xxxy) & uint4(0x7fffffu, 0x7fffffffu, 0x7f800000u, 0x7fffffu);
    uint2 value41 = value40.xw + 0x800000u;
    uint2 value20 = 0x47ffe000u < value17.xw ? 31743u : condition4
        ? uint2((value39 < 24 ? value41.y >> uint(value39) : 0u) >> 13u, value18) : value19;
    uint value22 = value14 + (value15
        + ((condition3.x ? (value17.z != 0u ? value21 + 31744u : 31744u) : value20.y) & 32767u));
    uint value42 = ((asuint(input.texcoord3.y) >> 13u | asuint(input.texcoord3.y) >> 3u | asuint(input.texcoord3.y))
        & 1023u) + 31744u;
    uint value45 = asuint(input.texcoord3.x) >> 16u & 32768u;
    int value46 = 113 - int(asuint(input.texcoord3.x) >> 23u & 255u);
    uint value47 = value46 < 24 ? value41.x >> uint(value46) : 0u;
    uint value48 = 0x47ffe000u < value40.y ? 31743u : value40.y < 0x38800000u ? value47 >> 13u : value40.y
        + 0xc8000000u >> 13u;
    uint value49 = asuint(input.texcoord3.x) >> 13u;
    uint2 value43 = value40.xw != 0u
        ? uint2(((value49 | asuint(input.texcoord3.x) >> 3u | asuint(input.texcoord3.x)) & 1023u) + 31744u, value42)
        : 31744u;
    uint value44 = (value17.y == 0x7f800000u ? value43.y : value20.x) & 32767u;
    uint value50 = (value38 + value44 << 16u) + (value45 + ((value40.z == 0x7f800000u ? value43.x : value48) & 32767u));
    uint value51 = asuint(input.texcoord4.y) >> 16u & 32768u;
    int value52 = 113 - int(asuint(input.texcoord4.y) >> 23u & 255u);
    uint4 value53 = asuint(input.texcoord4.xxxy) & uint4(0x7fffffu, 0x7fffffffu, 0x7f800000u, 0x7fffffu);
    uint2 value54 = value53.xw + 0x800000u;
    uint2 value35 = 0x47ffe000u < value32.xw ? 31743u : condition6
        ? uint2((value52 < 24 ? value54.y >> uint(value52) : 0u) >> 13u, value33) : value34;
    uint value37 = value29 + (value30
        + ((condition5.x ? (value32.z != 0u ? value36 + 31744u : 31744u) : value35.y) & 32767u));
    uint value55 = ((asuint(input.texcoord4.y) >> 13u | asuint(input.texcoord4.y) >> 3u | asuint(input.texcoord4.y))
        & 1023u) + 31744u;
    uint value58 = asuint(input.texcoord4.x) >> 16u & 32768u;
    int value59 = 113 - int(asuint(input.texcoord4.x) >> 23u & 255u);
    uint value60 = value59 < 24 ? value54.x >> uint(value59) : 0u;
    uint value61 = 0x47ffe000u < value53.y ? 31743u : value53.y < 0x38800000u ? value60 >> 13u : value53.y
        + 0xc8000000u >> 13u;
    uint value62 = asuint(input.texcoord4.x) >> 13u;
    uint2 value56 = value53.xw != 0u
        ? uint2(((value62 | asuint(input.texcoord4.x) >> 3u | asuint(input.texcoord4.x)) & 1023u) + 31744u, value55)
        : 31744u;
    uint value57 = (value32.y == 0x7f800000u ? value56.y : value35.x) & 32767u;

    output.texcoord0 = input.tangent0.xyxy * input.color1.xyxy + input.texcoord7;
    output.color0.xyz = input.color0.xyz;
    output.texcoord2 = input.texcoord1.xzw;
    output.texcoord3 = float4(input.texcoord2.xy, saturate(input.texcoord2.z), input.texcoord2.w);
    output.texcoord6 = uint4(value50, value22, (value51 + value57 << 16u)
        + (value58 + ((value53.z == 0x7f800000u ? value56.x : value61) & 32767u)), value37);
    output.texcoord8.xyz = sum3;
    output.texcoord9.xzw = input.texcoord5.xzw;
    output.normal0 = g_sh9[0];
    output.binormal0 = g_sh9[1];
    output.tangent0 = g_sh9[2];

    float product;
    float2 product1;

    if (ParticleTransformMode == 2)
    {
        bool condition = input.texcoord0.x < 0.0;
        int value = 0.0 < input.texcoord0.x ? 1 : 0;

        product = sqrt(1.0 - min(dot(input.texcoord0.yz, input.texcoord0.yz), 1.0))
            * float(value + (condition ? -1 : 0));
        product1 = input.texcoord0.yz * sum2.y;
    }

    bool condition1, condition2;
    float sum4, sum5;
    float3 product8;

    if (ParticleQuality != 5)
    {
        float dotProduct = dot(sum, sum);
        float4 factor = saturate((input.position0.xzxz - g_fogParams.m_innerBB) * g_fogParams.m_outerBB);
        float2 value1 = max(factor.yw, factor.xz);
        float value2 = 0.0 != g_fogParams.m_colorEdgeFog.w
            ? saturate((g_fogParams.m_scatterStartEnabled.z - input.position0.y * 0.001)
            * g_fogParams.m_scatterStartEnabled.w) * max(value1.y, value1.x) : 0.0;
        float product4 = (0.001 < abs(sum.y) ? sum.y : 0.001) * g_fogParams.m_densityHeightFalloffDistance.y;
        float ratio = (1.0 - exp2(-product4)) * g_fogParamsView.x / product4;
        float product5 = dotProduct * rsqrt(dotProduct);
        float3 product6 = pow(saturate(dot(direction, -g_sunLight.m_dir)),
            max(g_fogParams.m_scatterColorSunExp.w, 0.0001)) * g_fogParams.m_scatterColorSunExp.xyz;
        float product7 = max(product5 - g_fogParams.m_scatterStartEnabled.x, 0.0) * ratio;
        float blended = lerp(1.0
            - min(exp2(-(ratio * max(product5 - g_fogParams.m_densityHeightFalloffDistance.z, 0.0))), 1.0), 1.0,
            value2);

        product8 = (g_fogParams.m_colorEdgeFog.xyz * blended + lerp(1.0 - min(exp2(-product7), 1.0), 1.0, value2)
            * product6) * g_fogParams.m_scatterStartEnabled.y;
        sum5 = 1.0 - blended * g_fogParams.m_scatterStartEnabled.y;

        if (g_volumetricFogParams.fogEnabled != 0u)
        {
            float3 transformed2 = mul(float4(input.position0, 1.0), g_jitteredViewProjMat).xyw;
            float2 factor1 = saturate(transformed2.xy / transformed2.z * float2(0.5, -0.5) + 0.5);
            float value3 = float(g_volumetricFogParams.fogTextureDepth);
            float sum6 = value3 * (length(sum) / g_volumetricFogParams.fogDistance) / g_volumetricFogParams.curveCConst
                + 1.0;
            float4 volumetricFogTextureSample = g_volumetricFogTexture.SampleLevel(SS_FILTER_LINEAR_ADDRESS_CLAMP_shared, float3(factor1, saturate(log2(sum6) * g_volumetricFogParams.curvePConst * 1.0000002 / value3)), 0.0);

            product8 = product8 * volumetricFogTextureSample.w + volumetricFogTextureSample.xyz;
            sum5 *= volumetricFogTextureSample.w;
        }

        condition1 = 0.0 != g_localFogForwardEnable.x;

        if (ParticleQuality == 4)
        {
            sum4 = input.texcoord5.w + 0.0001;
            condition2 = 0.0 < g_asmParams.x;
        }

        if (ParticleQuality == 1 || ParticleQuality == 2 || ParticleQuality == 3 || ParticleQuality == 4)
        {
            sum1 = direction * (input.texcoord1.y - input.texcoord1.x) + input.position0;
        }
    }

    float factor2, sum7, sum11;
    float2 sum8;
    float4 transformed1, transformed, transformed3;

    if (ParticleTransformMode == 0)
    {
        transformed = mul(float4(sum1, 1.0), g_viewProjMat);

        float3 product2 = abs(input.texcoord0.x) / g_lodCameraPos.w * sum2;

        factor2 = saturate((transformed.w - input.texcoord1.z) / (input.texcoord1.w - input.texcoord1.z));
        sum7 = transformed.x + product2.x * g_aspect_ratio;
        sum8 = transformed.yz + product2.yz;
        sum11 = sum8.y - transformed.w * (0.0001 >= factor2 ? 1.0 : 0.0);
    }
    else if ((ParticleQuality == 5 || ParticleQuality == 0) && ParticleTransformMode == 1)
    {
        transformed1 = mul(float4(sum3, 1.0), g_viewProjMat);
    }
    else
    {
        float value4;
        float2 product9, product10;
        float3 direction1;

        if (ParticleTransformMode == 2)
        {
            float3 sum9 = sum1 - g_cameraPos.xyz;
            float dotProduct1 = dot(sum9, float3(product, input.texcoord0.yz));
            float2 sum10 = sum9.yz - dotProduct1 * input.texcoord0.yz;

            direction1 = normalize(float3(sum10.y, sum9.x - dotProduct1 * product, sum10.x));
            product9 = input.texcoord0.yz * direction1.xy;
            product10 = direction1.yz * input.texcoord0.yz;
        }
        else
        {
            value4 = product3.x;
        }

        float value5;

        if (ParticleTransformMode == 2)
        {
            value4 = (product10.y - product9.x) * sum2.x + product * sum2.y;
        }
        else
        {
            value5 = product3.y;
        }

        float value6;

        if (ParticleTransformMode == 2)
        {
            value5 = (direction1.x * product - product9.y) * sum2.x + product1.x;
        }
        else
        {
            value6 = product3.z;
        }

        if (ParticleTransformMode == 2)
        {
            value6 = (product10.x - product * direction1.z) * sum2.x + product1.y;
        }

        transformed3 = mul(float4(float3(value4 + sum1.x, value5 + sum1.y, value6 + sum1.z), 1.0), g_viewProjMat);
    }

    float value7;

    if ((ParticleQuality == 2 || ParticleQuality == 3 || ParticleQuality == 4) && ParticleTransformMode == 0)
    {
        value7 = transformed.w;
    }
    else if (ParticleQuality == 2 || ParticleQuality == 3 || ParticleQuality == 4)
    {
        value7 = transformed3.w;
    }

    float3 value63;

    if ((ParticleQuality == 2 || ParticleQuality == 3 || ParticleQuality == 4) && ParticleTransformMode == 0)
    {
        value63 = mul(float3(sum7, sum8.x, sum11), (float3x3)g_invViewProjMat);
    }
    else if (ParticleQuality == 2 || ParticleQuality == 3 || ParticleQuality == 4)
    {
        value63 = mul(transformed3.xyz, (float3x3)g_invViewProjMat);
    }

    float value65, dotProduct2;
    float3 sum12, direction2;

    if (ParticleQuality == 2 || ParticleQuality == 3 || ParticleQuality == 4)
    {
        sum12 = value7 * g_invViewProjMat[3].xyz + value63;
        direction2 = normalize(sum12 - (g_cameraDir * (abs(input.texcoord0.x) * input.texcoord4.x) + sum1));

        if (ParticleQuality == 4)
        {
            float value64;

            if (condition2)
            {
                float3 transformed4 = mul(float4(sum12, 1.0), g_asmDistantIndexTexMat).xyz;
                float4 asmDistantIndexTextureSample = tex2Dlod(g_asmDistantIndexSampler,
                    float4(transformed4.xy, 0.0, 0.0));
                float2 sum13 = floor(abs(asmDistantIndexTextureSample.w)) * g_asmParams.xy * transformed4.xy
                    + asmDistantIndexTextureSample.xy;
                float sum14 = transformed4.z + asmDistantIndexTextureSample.z;
                float4 factor3 = saturate(g_asmParams.xyxy * float4(-0.6, -0.6, 0.6, 0.0) + sum13.xyxy);
                float asmDepthAtlasTextureSample = g_asmDepthAtlasTexture.SampleCmpLevelZero(SS_ASMDEPTHATLASSAMPLERLINEAR_shared, factor3.xy, sum14);
                float asmDepthAtlasTextureSample1 = g_asmDepthAtlasTexture.SampleCmpLevelZero(SS_ASMDEPTHATLASSAMPLERLINEAR_shared, factor3.zw, sum14);

                value64 = (g_asmDepthAtlasTexture.SampleCmpLevelZero(SS_ASMDEPTHATLASSAMPLERLINEAR_shared,
                    saturate(g_asmParams.xy * float2(0.0, 0.6) + sum13), sum14)
                    + (asmDepthAtlasTextureSample + asmDepthAtlasTextureSample1)) * 0.33333334;
            }
            else
            {
                value64 = 0.0;
            }

            value65 = condition2 ? value64 : 1.0;
            dotProduct2 = dot(direction2, -g_cameraDir);
        }
    }

    if (ParticleTransformMode == 0)
    {
        output.sv_position0.w = transformed.w;
    }
    else if ((ParticleQuality == 5 || ParticleQuality == 0) && ParticleTransformMode == 1)
    {
        output.sv_position0.w = transformed1.w;
    }
    else
    {
        output.sv_position0.w = transformed3.w;
    }

    if (ParticleQuality == 5)
    {
        output.texcoord1 = 0.0;
    }
    else
    {
        output.texcoord1 = float4(condition1 ? product8 * g_localFogForwardParams.w + g_localFogForwardParams.xyz
            : product8, condition1 ? sum5 * g_localFogForwardParams.w : sum5);
    }

    if (ParticleTransformMode == 0)
    {
        output.color0.w = factor2 * input.color0.w;
    }
    else
    {
        output.color0.w = input.color0.w;
    }

    if (ParticleTransformMode == 0)
    {
        output.texcoord4.w = transformed.w;
    }
    else if ((ParticleQuality == 5 || ParticleQuality == 0) && ParticleTransformMode == 1)
    {
        output.texcoord4.w = transformed1.w;
    }
    else
    {
        output.texcoord4.w = transformed3.w;
        output.sv_position0.xyz = transformed3.xyz;
    }

    if (ParticleTransformMode == 0)
    {
        output.sv_position0.xyz = float3(sum7, sum8.x, sum11);
    }
    else if ((ParticleQuality == 5 || ParticleQuality == 0) && ParticleTransformMode == 1)
    {
        output.sv_position0.xyz = transformed1.xyz;
    }

    if (ParticleQuality == 5 || ParticleQuality == 0 || ParticleQuality == 1)
    {
        output.texcoord4.xyz = float3(0.0, 1.0, 0.0);
    }
    else
    {
        output.texcoord4.xyz = direction2;
    }

    if (ParticleQuality != 4)
    {
        output.texcoord5 = 0.0;
    }
    else
    {
        output.texcoord5 = g_cameraDir * (dotProduct2 * 2.0) + direction2;
        output.texcoord8.w = value65;
    }

    if (ParticleQuality != 4)
    {
        output.texcoord8.w = 1.0;
        output.texcoord9.y = input.texcoord5.y;
    }
    else
    {
        output.texcoord9.y = pow(saturate(dot(normalize(sum12 - g_cameraPos.xyz), -g_sunLight.m_dir)), sum4) * value65
            * input.texcoord5.y;
    }

    return output;
}

PS_OUTPUT fxo_entry1(VS_OUTPUT input, uniform bool EnableClusteredShading, uniform int ParticleDebugMode,
    uniform int ParticleTransformMode, uniform int ParticleTransparencyMode)
{
    PS_OUTPUT output;
    float4 product = tex2D(ColorSampler, input.texcoord0.xy) * input.color0;
    uint4 value1 = input.texcoord6.xxxy & uint4(31744u, 1023u, 0x80000000u, 31744u);
    uint value2 = value1.y >> 8u;
    bool condition = value2 != 0u;
    uint value3 = condition ? value2 : value1.y;
    uint value4 = value3 >> 4u;
    bool condition1 = value4 != 0u;
    uint value5 = condition1 ? value4 : value3;
    int2 value6 = condition ? int2(8, 12) : int2(0, 4);
    int value7 = condition1 ? value6.y : value6.x;
    uint value8 = value5 >> 2u;
    bool condition2 = value8 != 0u;
    int value9 = condition2 ? value7 + 2 : value7;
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
    uint value43 = value32.y + value33.y;
    int value44 = condition13 ? (int(value33.x) << value42 << 13 & 8380416) + (947912704 - (value42 << 23)) : 0;
    bool3 condition3 = value1.xyw != 0u;
    int value10 = condition3.y ? 10 - ((condition2 ? value8 : value5) >> 1u != 0u ? value9 + 1 : value9) : 11;
    int value11 = int(value1.y) << value10;
    int value12 = 947912704 - (value10 << 23);
    uint2 value18 = value16 + ((condition3.xz ? value17
        : uint2(uint(condition3.y ? value12 + (value11 << 13 & 8380416) : 0), uint(value44))) & 0x7fffe000u);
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

    float3 product4 = (asfloat(value1.z + value32.x) * input.texcoord8.w + asfloat(value18.y) * input.texcoord8.w)
        * (g_HDRParams.y * g_sunLight.m_color.xyz);
    float sum = asfloat(value43) + (product4.x + asfloat(value18.x) * max(input.normal0.x, 0.0001));
    float sum1 = asfloat(value43) + (product4.z + asfloat(value18.x) * max(input.tangent0.x, 0.0001));
    float sum2 = asfloat(value43) + (product4.y + asfloat(value18.x) * max(input.binormal0.x, 0.0001));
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

    float product16 = product2 * value45;
    float value67;

    if (ParticleTransparencyMode == 0)
    {
        value67 = product16;
    }
    else
    {
        value67 = product3.x;
    }

    if (ParticleTransparencyMode == 0)
    {
        product16 = saturate(product2 * input.texcoord3.x) * 250.0;

        if (ParticleTransformMode == 0)
        {
            if (product.w < 0.0001)
            {
                discard;
            }
        }
    }
    else if (ParticleTransformMode == 0)
    {
        if (product.w < input.texcoord3.y)
        {
            discard;
        }
    }

    if (ParticleTransformMode != 0 && ParticleTransparencyMode == 0)
    {
        if (product2 < 0.0001)
        {
            discard;
        }
    }
    else if (ParticleTransformMode != 0)
    {
        if (product2 < input.texcoord3.y)
        {
            discard;
        }
    }

    if (EnableClusteredShading)
    {
        float3 direction = normalize(input.texcoord4.xyz);
        float3 transformed = mul(float4(input.texcoord8.xyz, 1.0), g_jitteredViewProjMat).xyw;
        float2 sum3 = transformed.xy / transformed.z * float2(0.5, -0.5) + 0.5;
        float sum4 = g_clusterShadingParams.z * 0.06 + 1.0;
        float product5 = 1.0 / (log2(sum4) * 0.6931472) * log2(input.texcoord4.w * 0.06 + 1.0) * 0.6931472;
        uint4 localLightsFrustumSample = g_localLightsFrustum.Load(int4(int2(sum3 * g_clusterShadingParams.xy),
            int(uint(saturate(product5) * 16.0)), 0));
        uint value47 = localLightsFrustumSample.x & 0x3ffffu;
        uint value48 = localLightsFrustumSample.x >> 25u;
        uint value49 = localLightsFrustumSample.x >> 18u & 127u;
        float3 value50 = 0.0;

        [loop]
        for (uint index = 0u; index < value49; index++)
        {
            uint lightIndexList = g_lightIndexList[value47 + index];
            float3 sum5 = g_globalOmniLights[lightIndexList].position.xyz - input.texcoord8.xyz;
            float dotProduct = dot(sum5.yxz, sum5.yxz);
            float vectorLength = length(sum5.yxz);
            float3 direction1 = normalize(sum5.yxz);
            float colour = g_globalOmniLights[lightIndexList].colour.w;
            float position = g_globalOmniLights[lightIndexList].position.w;
            float factor1 = saturate(vectorLength < 0.6666667 * colour ? 1.0 / dotProduct : position * vectorLength
                - position * colour);
            float lightmaskParams = g_globalOmniLights[lightIndexList].lightmaskParams.x;
            uint value51 = asuint(lightmaskParams) >> 16u;
            uint value52 = 65535u & asuint(lightmaskParams);

            if (value51 != 65535u)
            {
                float sum6 = 1.5707963 - abs(direction1.x) * 0.156583;
                float value53 = sqrt(1.0 - abs(direction1.x));
                bool2 condition14 = 0.0 < direction1.xz;
                float value54 = condition14.x ? value53 * sum6 : 3.1415925 - sum6 * value53;
                bool condition15 = abs(direction1.z) < abs(direction1.y);
                float2 product6 = direction1.yz * (1.0 / direction1.zy);
                float value55 = condition15 ? product6.y : product6.x;
                float sum7 = 1.0584 - abs(value55) * 0.273;
                float2 value56 = condition14.y ? float2(3.1415925, 1.5707963) : float2(-3.1415925, -1.5707963);
                float sum8 = value55 * sum7 + (direction1.y < 0.0 ? value56.x : 0.0);
                float sum9 = value56.y - value55 * sum7;

                factor1 *= g_lightMaskTexture2DArray.SampleLevel(SS_FILTER_LINEAR_ADDRESS_CLAMP_shared,
                    float3(value54 * 0.3183099, (condition15 ? sum8 : sum9) * 0.15915495 + 0.5, float(value51)), 0.0).x;
            }

            if (value52 != 65535u)
            {
                bool4 condition16 = abs(sum5.xxyy) >= abs(sum5.yzxz);
                float3 ratio = 1.0 / abs(sum5);
                bool2 condition17 = condition16.yw && condition16.xz;
                float4 product7 = sum5.zyxz * ratio.xxyy;
                float2 sum10 = (condition17.x ? product7.xy : condition17.y ? product7.zw : sum5.xy * ratio.z) * 0.5
                    + 0.5;
                float lightmaskParams1 = g_globalOmniLights[lightIndexList].lightmaskParams.y;
                float value57 = float(65535u & asuint(lightmaskParams1));
                float product8 = sum10.x * float(asuint(lightmaskParams1) >> 16u);
                float2 lightmaskParams2 = g_globalOmniLights[lightIndexList].lightmaskParams.zw;

                factor1 *= g_lightMaskTexture2DArray.SampleLevel(SS_FILTER_LINEAR_ADDRESS_WRAP_shared,
                    float3(product8 * 0.01 + lightmaskParams2.x, sum10.y * value57 * 0.01 + lightmaskParams2.y,
                    float(value52)), 0.0).x;
            }

            value50 += factor1 * max(dot(direction, direction1.yxz), 0.0)
                * g_globalOmniLights[lightIndexList].colour.xyz;
        }

        uint value58 = value47 + value49;
        uint index1 = 0u;

        [loop]
        while (index1 < value48)
        {
            uint lightIndexList1 = g_lightIndexList[value58 + index1];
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
            float value59 = vectorLength1 < 0.6666667 * attenuation ? 1.0 / dot(sum11, sum11) : attenuation1
                * vectorLength1 - attenuation * attenuation1;
            float attenuation2 = g_globalSpotLights[lightIndexList1].attenuation.z;
            float product12 = saturate(value59)
                * saturate((dot(float3(-sum15, -sum16, -sum17), direction2) - attenuation2) / (1.0 - attenuation2));
            float lightmaskParams3 = g_globalSpotLights[lightIndexList1].lightmaskParams.x;
            uint value60 = asuint(lightmaskParams3) >> 16u;
            uint value61 = 65535u & asuint(lightmaskParams3);

            if (value60 != 65535u)
            {
                float3 sum18 = orientation1 * sum11 + (-orientation.yzx * sum11.zxy - sum11.yzx * -orientation.zxy);
                float3 direction3 = normalize((-orientation * sum18.yzx - sum18 * -orientation.yzx) * 2.0 + sum11.zxy);
                float sum19 = 1.5707963 - abs(direction3.x) * 0.156583;
                float value62 = sqrt(1.0 - abs(direction3.x));
                bool2 condition18 = 0.0 < direction3.xy;
                float value63 = condition18.x ? value62 * sum19 : 3.1415925 - sum19 * value62;
                bool condition19 = abs(direction3.y) < abs(direction3.z);
                float2 product13 = direction3.yz * (1.0 / direction3.zy);
                float value64 = condition19 ? product13.x : product13.y;
                float sum20 = 1.0584 - abs(value64) * 0.273;
                float2 value65 = condition18.y ? float2(3.1415925, 1.5707963) : float2(-3.1415925, -1.5707963);
                float sum21 = value64 * sum20 + (direction3.z < 0.0 ? value65.x : 0.0);
                float sum22 = value65.y - value64 * sum20;

                product12 *= g_lightMaskTexture2DArray.SampleLevel(SS_FILTER_LINEAR_ADDRESS_CLAMP_shared,
                    float3(1.0 - value63 * 0.3183099, (condition19 ? sum21 : sum22) * 0.15915495 + 0.5,
                    float(value60)), 0.0).x;
            }

            if (value61 != 65535u)
            {
                float product14 = 1.1 * g_globalSpotLights[lightIndexList1].attenuation.w;
                float3 sum23 = orientation1 * sum11 + (-orientation.yzx * sum11.zxy - sum11.yzx * -orientation.zxy);
                float3 sum24 = (-orientation * sum23.yzx - sum23 * -orientation.yzx) * 2.0 + sum11.zxy;
                float2 sum25 = 0.5 - 1.0 / (1.0 / attenuation * sum24.x) * (1.0 / product14 * sum24.yz) * 0.5;
                float lightmaskParams4 = g_globalSpotLights[lightIndexList1].lightmaskParams.y;
                float value66 = float(65535u & asuint(lightmaskParams4));
                float product15 = sum25.x * float(asuint(lightmaskParams4) >> 16u);
                float2 lightmaskParams5 = g_globalSpotLights[lightIndexList1].lightmaskParams.zw;

                product12 *= g_lightMaskTexture2DArray.SampleLevel(SS_FILTER_LINEAR_ADDRESS_WRAP_shared,
                    float3(product15 * 0.01 + lightmaskParams5.x, sum25.y * value66 * 0.01 + lightmaskParams5.y,
                    float(value61)), 0.0).x;
            }

            index1 += 1u;
            value50 += product12 * max(dot(direction, direction2), 0.0)
                * g_globalSpotLights[lightIndexList1].colour.xyz;
        }

        sum += value50.x;
        sum1 += value50.z;
        sum2 += value50.y;
    }

    output.sv_target0 = float4(value67 * sum, value46.y * sum1, value46.x * sum2, floor(product16) * 0.004);

    return output;
}

VS_OUTPUT fxo_entry2(VS_INPUT input, uniform int ParticleQuality, uniform int ParticleTransformMode,
    uniform int ShGridQuality)
{
    VS_OUTPUT output;
    float3 sum = input.position0 - g_cameraPos.xyz;
    float3 direction = normalize(sum);
    float3 sum1 = direction * input.texcoord1.y + input.position0;
    float3 sum2 = input.binormal0 * input.color1.y + (input.normal0 * input.color1.x + input.texcoord6);
    float3 product3 = sum2 * abs(input.texcoord0.x);
    float3 sum3 = product3 + sum1;
    uint value8 = asuint(input.texcoord3.w) >> 16u & 32768u;
    int value9 = 113 - int(asuint(input.texcoord3.w) >> 23u & 255u);
    uint4 value10 = asuint(input.texcoord3.zwww) & uint4(0x7f800000u, 0x7fffffu, 0x7fffffffu, 0x7f800000u);
    uint value11 = value9 < 24 ? value10.y + 0x800000u >> uint(value9) : 0u;
    uint value12 = 0x47ffe000u < value10.z ? 31743u : value10.z < 0x38800000u ? value11 >> 13u : value10.z
        + 0xc8000000u >> 13u;
    uint value13 = (asuint(input.texcoord3.w) >> 13u | asuint(input.texcoord3.w) >> 3u | asuint(input.texcoord3.w))
        & 1023u;
    bool2 condition3 = value10.xw == 0x7f800000u;
    uint value14 = value8 + ((condition3.y ? (value10.y != 0u ? value13 + 31744u : 31744u) : value12) & 32767u) << 16u;
    uint value15 = asuint(input.texcoord3.z) >> 16u & 32768u;
    int value16 = 113 - int(asuint(input.texcoord3.z) >> 23u & 255u);
    uint4 value17 = asuint(input.texcoord3.yyzz) & uint4(0x7fffffffu, 0x7f800000u, 0x7fffffu, 0x7fffffffu);
    uint value18 = (value16 < 24 ? value17.z + 0x800000u >> uint(value16) : 0u) >> 13u;
    uint2 value19 = value17.xw + 0xc8000000u >> 13u;
    bool2 condition4 = value17.xw < 0x38800000u;
    uint value21 = (asuint(input.texcoord3.z) >> 13u | asuint(input.texcoord3.z) >> 3u | asuint(input.texcoord3.z))
        & 1023u;
    uint value23 = asuint(input.texcoord4.w) >> 16u & 32768u;
    int value24 = 113 - int(asuint(input.texcoord4.w) >> 23u & 255u);
    uint4 value25 = asuint(input.texcoord4.zwww) & uint4(0x7f800000u, 0x7fffffu, 0x7fffffffu, 0x7f800000u);
    uint value26 = value24 < 24 ? value25.y + 0x800000u >> uint(value24) : 0u;
    uint value27 = 0x47ffe000u < value25.z ? 31743u : value25.z < 0x38800000u ? value26 >> 13u : value25.z
        + 0xc8000000u >> 13u;
    uint value28 = (asuint(input.texcoord4.w) >> 13u | asuint(input.texcoord4.w) >> 3u | asuint(input.texcoord4.w))
        & 1023u;
    bool2 condition5 = value25.xw == 0x7f800000u;
    uint value29 = value23 + ((condition5.y ? (value25.y != 0u ? value28 + 31744u : 31744u) : value27) & 32767u) << 16u;
    uint value30 = asuint(input.texcoord4.z) >> 16u & 32768u;
    int value31 = 113 - int(asuint(input.texcoord4.z) >> 23u & 255u);
    uint4 value32 = asuint(input.texcoord4.yyzz) & uint4(0x7fffffffu, 0x7f800000u, 0x7fffffu, 0x7fffffffu);
    uint value33 = (value31 < 24 ? value32.z + 0x800000u >> uint(value31) : 0u) >> 13u;
    uint2 value34 = value32.xw + 0xc8000000u >> 13u;
    bool2 condition6 = value32.xw < 0x38800000u;
    uint value36 = (asuint(input.texcoord4.z) >> 13u | asuint(input.texcoord4.z) >> 3u | asuint(input.texcoord4.z))
        & 1023u;
    uint value38 = asuint(input.texcoord3.y) >> 16u & 32768u;
    int value39 = 113 - int(asuint(input.texcoord3.y) >> 23u & 255u);
    uint4 value40 = asuint(input.texcoord3.xxxy) & uint4(0x7fffffu, 0x7fffffffu, 0x7f800000u, 0x7fffffu);
    uint2 value41 = value40.xw + 0x800000u;
    uint2 value20 = 0x47ffe000u < value17.xw ? 31743u : condition4
        ? uint2((value39 < 24 ? value41.y >> uint(value39) : 0u) >> 13u, value18) : value19;
    uint value22 = value14 + (value15
        + ((condition3.x ? (value17.z != 0u ? value21 + 31744u : 31744u) : value20.y) & 32767u));
    uint value42 = ((asuint(input.texcoord3.y) >> 13u | asuint(input.texcoord3.y) >> 3u | asuint(input.texcoord3.y))
        & 1023u) + 31744u;
    uint value45 = asuint(input.texcoord3.x) >> 16u & 32768u;
    int value46 = 113 - int(asuint(input.texcoord3.x) >> 23u & 255u);
    uint value47 = value46 < 24 ? value41.x >> uint(value46) : 0u;
    uint value48 = 0x47ffe000u < value40.y ? 31743u : value40.y < 0x38800000u ? value47 >> 13u : value40.y
        + 0xc8000000u >> 13u;
    uint value49 = asuint(input.texcoord3.x) >> 13u;
    uint2 value43 = value40.xw != 0u
        ? uint2(((value49 | asuint(input.texcoord3.x) >> 3u | asuint(input.texcoord3.x)) & 1023u) + 31744u, value42)
        : 31744u;
    uint value44 = (value17.y == 0x7f800000u ? value43.y : value20.x) & 32767u;
    uint value50 = (value38 + value44 << 16u) + (value45 + ((value40.z == 0x7f800000u ? value43.x : value48) & 32767u));
    uint value51 = asuint(input.texcoord4.y) >> 16u & 32768u;
    int value52 = 113 - int(asuint(input.texcoord4.y) >> 23u & 255u);
    uint4 value53 = asuint(input.texcoord4.xxxy) & uint4(0x7fffffu, 0x7fffffffu, 0x7f800000u, 0x7fffffu);
    uint2 value54 = value53.xw + 0x800000u;
    uint2 value35 = 0x47ffe000u < value32.xw ? 31743u : condition6
        ? uint2((value52 < 24 ? value54.y >> uint(value52) : 0u) >> 13u, value33) : value34;
    uint value37 = value29 + (value30
        + ((condition5.x ? (value32.z != 0u ? value36 + 31744u : 31744u) : value35.y) & 32767u));
    uint value55 = ((asuint(input.texcoord4.y) >> 13u | asuint(input.texcoord4.y) >> 3u | asuint(input.texcoord4.y))
        & 1023u) + 31744u;
    uint value58 = asuint(input.texcoord4.x) >> 16u & 32768u;
    int value59 = 113 - int(asuint(input.texcoord4.x) >> 23u & 255u);
    uint value60 = value59 < 24 ? value54.x >> uint(value59) : 0u;
    uint value61 = 0x47ffe000u < value53.y ? 31743u : value53.y < 0x38800000u ? value60 >> 13u : value53.y
        + 0xc8000000u >> 13u;
    uint value62 = asuint(input.texcoord4.x) >> 13u;
    uint2 value56 = value53.xw != 0u
        ? uint2(((value62 | asuint(input.texcoord4.x) >> 3u | asuint(input.texcoord4.x)) & 1023u) + 31744u, value55)
        : 31744u;
    uint value57 = (value32.y == 0x7f800000u ? value56.y : value35.x) & 32767u;

    output.texcoord0 = input.tangent0.xyxy * input.color1.xyxy + input.texcoord7;
    output.color0.xyz = input.color0.xyz;
    output.texcoord2 = input.texcoord1.xzw;
    output.texcoord3 = float4(input.texcoord2.xy, saturate(input.texcoord2.z), input.texcoord2.w);
    output.texcoord6 = uint4(value50, value22, (value51 + value57 << 16u)
        + (value58 + ((value53.z == 0x7f800000u ? value56.x : value61) & 32767u)), value37);
    output.texcoord8.xyz = sum3;
    output.texcoord9.xzw = input.texcoord5.xzw;

    float product;
    float2 product1;

    if (ParticleTransformMode == 2)
    {
        bool condition = input.texcoord0.x < 0.0;
        int value = 0.0 < input.texcoord0.x ? 1 : 0;

        product = sqrt(1.0 - min(dot(input.texcoord0.yz, input.texcoord0.yz), 1.0))
            * float(value + (condition ? -1 : 0));
        product1 = input.texcoord0.yz * sum2.y;
    }

    bool condition1, condition2;
    float sum4, sum5;
    float3 product8;

    if (ParticleQuality != 5)
    {
        float dotProduct = dot(sum, sum);
        float4 factor = saturate((input.position0.xzxz - g_fogParams.m_innerBB) * g_fogParams.m_outerBB);
        float2 value1 = max(factor.yw, factor.xz);
        float value2 = 0.0 != g_fogParams.m_colorEdgeFog.w
            ? saturate((g_fogParams.m_scatterStartEnabled.z - input.position0.y * 0.001)
            * g_fogParams.m_scatterStartEnabled.w) * max(value1.y, value1.x) : 0.0;
        float product4 = (0.001 < abs(sum.y) ? sum.y : 0.001) * g_fogParams.m_densityHeightFalloffDistance.y;
        float ratio = (1.0 - exp2(-product4)) * g_fogParamsView.x / product4;
        float product5 = dotProduct * rsqrt(dotProduct);
        float3 product6 = pow(saturate(dot(direction, -g_sunLight.m_dir)),
            max(g_fogParams.m_scatterColorSunExp.w, 0.0001)) * g_fogParams.m_scatterColorSunExp.xyz;
        float product7 = max(product5 - g_fogParams.m_scatterStartEnabled.x, 0.0) * ratio;
        float blended = lerp(1.0
            - min(exp2(-(ratio * max(product5 - g_fogParams.m_densityHeightFalloffDistance.z, 0.0))), 1.0), 1.0,
            value2);

        product8 = (g_fogParams.m_colorEdgeFog.xyz * blended + lerp(1.0 - min(exp2(-product7), 1.0), 1.0, value2)
            * product6) * g_fogParams.m_scatterStartEnabled.y;
        sum5 = 1.0 - blended * g_fogParams.m_scatterStartEnabled.y;

        if (g_volumetricFogParams.fogEnabled != 0u)
        {
            float3 transformed2 = mul(float4(input.position0, 1.0), g_jitteredViewProjMat).xyw;
            float2 factor1 = saturate(transformed2.xy / transformed2.z * float2(0.5, -0.5) + 0.5);
            float value3 = float(g_volumetricFogParams.fogTextureDepth);
            float sum6 = value3 * (length(sum) / g_volumetricFogParams.fogDistance) / g_volumetricFogParams.curveCConst
                + 1.0;
            float4 volumetricFogTextureSample = g_volumetricFogTexture.SampleLevel(SS_FILTER_LINEAR_ADDRESS_CLAMP_shared, float3(factor1, saturate(log2(sum6) * g_volumetricFogParams.curvePConst * 1.0000002 / value3)), 0.0);

            product8 = product8 * volumetricFogTextureSample.w + volumetricFogTextureSample.xyz;
            sum5 *= volumetricFogTextureSample.w;
        }

        condition1 = 0.0 != g_localFogForwardEnable.x;

        if (ParticleQuality == 4)
        {
            sum4 = input.texcoord5.w + 0.0001;
            condition2 = 0.0 < g_asmParams.x;
        }

        if (ParticleQuality == 1 || ParticleQuality == 2 || ParticleQuality == 3 || ParticleQuality == 4)
        {
            sum1 = direction * (input.texcoord1.y - input.texcoord1.x) + input.position0;
        }
    }

    float factor2, sum7, sum11;
    float2 sum8;
    float4 transformed1, transformed, transformed3;

    if (ParticleTransformMode == 0)
    {
        transformed = mul(float4(sum1, 1.0), g_viewProjMat);

        float3 product2 = abs(input.texcoord0.x) / g_lodCameraPos.w * sum2;

        factor2 = saturate((transformed.w - input.texcoord1.z) / (input.texcoord1.w - input.texcoord1.z));
        sum7 = transformed.x + product2.x * g_aspect_ratio;
        sum8 = transformed.yz + product2.yz;
        sum11 = sum8.y - transformed.w * (0.0001 >= factor2 ? 1.0 : 0.0);
    }
    else if ((ParticleQuality == 5 || ParticleQuality == 0) && ParticleTransformMode == 1)
    {
        transformed1 = mul(float4(sum3, 1.0), g_viewProjMat);
    }
    else
    {
        float value4;
        float2 product9, product10;
        float3 direction1;

        if (ParticleTransformMode == 2)
        {
            float3 sum9 = sum1 - g_cameraPos.xyz;
            float dotProduct1 = dot(sum9, float3(product, input.texcoord0.yz));
            float2 sum10 = sum9.yz - dotProduct1 * input.texcoord0.yz;

            direction1 = normalize(float3(sum10.y, sum9.x - dotProduct1 * product, sum10.x));
            product9 = input.texcoord0.yz * direction1.xy;
            product10 = direction1.yz * input.texcoord0.yz;
        }
        else
        {
            value4 = product3.x;
        }

        float value5;

        if (ParticleTransformMode == 2)
        {
            value4 = (product10.y - product9.x) * sum2.x + product * sum2.y;
        }
        else
        {
            value5 = product3.y;
        }

        float value6;

        if (ParticleTransformMode == 2)
        {
            value5 = (direction1.x * product - product9.y) * sum2.x + product1.x;
        }
        else
        {
            value6 = product3.z;
        }

        if (ParticleTransformMode == 2)
        {
            value6 = (product10.x - product * direction1.z) * sum2.x + product1.y;
        }

        transformed3 = mul(float4(float3(value4 + sum1.x, value5 + sum1.y, value6 + sum1.z), 1.0), g_viewProjMat);
    }

    float value7;

    if ((ParticleQuality == 2 || ParticleQuality == 3 || ParticleQuality == 4) && ParticleTransformMode == 0)
    {
        value7 = transformed.w;
    }
    else if (ParticleQuality == 2 || ParticleQuality == 3 || ParticleQuality == 4)
    {
        value7 = transformed3.w;
    }

    float3 value63;

    if ((ParticleQuality == 2 || ParticleQuality == 3 || ParticleQuality == 4) && ParticleTransformMode == 0)
    {
        value63 = mul(float3(sum7, sum8.x, sum11), (float3x3)g_invViewProjMat);
    }
    else if (ParticleQuality == 2 || ParticleQuality == 3 || ParticleQuality == 4)
    {
        value63 = mul(transformed3.xyz, (float3x3)g_invViewProjMat);
    }

    float blended1;
    float2 sum15;
    float3 sum12, direction2;
    float4 product11;

    if (ParticleQuality == 2 || ParticleQuality == 3 || ParticleQuality == 4)
    {
        sum12 = value7 * g_invViewProjMat[3].xyz + value63;
        direction2 = normalize(sum12 - (g_cameraDir * (abs(input.texcoord0.x) * input.texcoord4.x) + sum1));

        if ((ParticleQuality == 3 || ParticleQuality == 4) && ShGridQuality != 3)
        {
            product11 = 1.0 / fxo_size_g_shGrid3D(0u).z * float4(0.5, 1.5, 2.5, 6.5);
            sum15 = sum12.xz * g_shGridSize.zw - g_shGridSize.xy;

            float4 shGrid3DSample = g_shGrid3D.SampleLevel(g_SH3DSml_shared, float3(sum15, product11.w), 0.0);
            bool2 condition7 = sum15 < 0.0;
            bool condition8 = condition7.y || condition7.x;
            bool2 condition9 = 1.0 < sum15;

            blended1 = lerp(saturate((sum12.y - shGrid3DSample.w) * g_shGridFade), 1.0, condition9.y || condition9.x
                || condition8 ? 1.0 : 0.0);
        }
    }

    if (ParticleTransformMode == 0)
    {
        output.sv_position0.w = transformed.w;
    }
    else if ((ParticleQuality == 5 || ParticleQuality == 0) && ParticleTransformMode == 1)
    {
        output.sv_position0.w = transformed1.w;
    }
    else
    {
        output.sv_position0.w = transformed3.w;
    }

    if (ParticleQuality == 5)
    {
        output.texcoord1 = 0.0;
    }
    else
    {
        output.texcoord1 = float4(condition1 ? product8 * g_localFogForwardParams.w + g_localFogForwardParams.xyz
            : product8, condition1 ? sum5 * g_localFogForwardParams.w : sum5);
    }

    if (ParticleTransformMode == 0)
    {
        output.color0.w = factor2 * input.color0.w;
    }
    else
    {
        output.color0.w = input.color0.w;
    }

    if (ParticleTransformMode == 0)
    {
        output.texcoord4.w = transformed.w;
    }
    else if ((ParticleQuality == 5 || ParticleQuality == 0) && ParticleTransformMode == 1)
    {
        output.texcoord4.w = transformed1.w;
    }
    else
    {
        output.texcoord4.w = transformed3.w;
        output.sv_position0.xyz = transformed3.xyz;
    }

    if (ParticleTransformMode == 0)
    {
        output.sv_position0.xyz = float3(sum7, sum8.x, sum11);
    }
    else if ((ParticleQuality == 5 || ParticleQuality == 0) && ParticleTransformMode == 1)
    {
        output.sv_position0.xyz = transformed1.xyz;
    }

    if (ParticleQuality == 5 || ParticleQuality == 0 || ParticleQuality == 1)
    {
        output.texcoord4.xyz = float3(0.0, 1.0, 0.0);
    }
    else
    {
        output.texcoord4.xyz = direction2;
    }

    if (ParticleQuality == 5 || ParticleQuality == 0 || ParticleQuality == 1 || ParticleQuality == 2
        || ShGridQuality == 3)
    {
        output.normal0 = g_sh9[0];
    }
    else
    {
        output.normal0 = lerp(g_shGrid3D.SampleLevel(g_SH3DSml_shared, float3(sum15, product11.x), 0.0), g_sh9[0],
            blended1);
        output.binormal0 = lerp(g_shGrid3D.SampleLevel(g_SH3DSml_shared, float3(sum15, product11.y), 0.0), g_sh9[1],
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
        output.tangent0 = lerp(g_shGrid3D.SampleLevel(g_SH3DSml_shared, float3(sum15, product11.z), 0.0), g_sh9[2],
            blended1);
    }

    float value65;

    if (ParticleQuality == 4)
    {
        float value64;

        if (condition2)
        {
            float3 transformed4 = mul(float4(sum12, 1.0), g_asmDistantIndexTexMat).xyz;
            float4 asmDistantIndexTextureSample = tex2Dlod(g_asmDistantIndexSampler, float4(transformed4.xy, 0.0, 0.0));
            float2 sum13 = floor(abs(asmDistantIndexTextureSample.w)) * g_asmParams.xy * transformed4.xy
                + asmDistantIndexTextureSample.xy;
            float sum14 = transformed4.z + asmDistantIndexTextureSample.z;
            float4 factor3 = saturate(g_asmParams.xyxy * float4(-0.6, -0.6, 0.6, 0.0) + sum13.xyxy);
            float asmDepthAtlasTextureSample = g_asmDepthAtlasTexture.SampleCmpLevelZero(SS_ASMDEPTHATLASSAMPLERLINEAR_shared, factor3.xy, sum14);
            float asmDepthAtlasTextureSample1 = g_asmDepthAtlasTexture.SampleCmpLevelZero(SS_ASMDEPTHATLASSAMPLERLINEAR_shared, factor3.zw, sum14);

            value64 = (g_asmDepthAtlasTexture.SampleCmpLevelZero(SS_ASMDEPTHATLASSAMPLERLINEAR_shared,
                saturate(g_asmParams.xy * float2(0.0, 0.6) + sum13), sum14)
                + (asmDepthAtlasTextureSample + asmDepthAtlasTextureSample1)) * 0.33333334;
        }
        else
        {
            value64 = 0.0;
        }

        value65 = condition2 ? value64 : 1.0;

        float dotProduct2 = dot(direction2, -g_cameraDir);

        output.texcoord5 = g_cameraDir * (dotProduct2 * 2.0) + direction2;
    }
    else
    {
        output.texcoord5 = 0.0;
        output.texcoord8.w = 1.0;
    }

    if (ParticleQuality == 4)
    {
        output.texcoord8.w = value65;
        output.texcoord9.y = value65 * pow(saturate(dot(normalize(sum12 - g_cameraPos.xyz), -g_sunLight.m_dir)), sum4)
            * input.texcoord5.y;
    }
    else
    {
        output.texcoord9.y = input.texcoord5.y;
    }

    return output;
}

PS_OUTPUT fxo_entry3(VS_OUTPUT input, uniform bool EnableClusteredShading, uniform int ParticleQuality,
    uniform int ParticleTransformMode, uniform int ParticleTransparencyMode)
{
    PS_OUTPUT output;
    float4 diffuseMapSample = tex2D(ColorSampler, input.texcoord0.xy);
    uint4 value1 = input.texcoord6.xxxy & uint4(31744u, 1023u, 0x80000000u, 31744u);
    uint value2 = value1.y >> 8u;
    bool condition = value2 != 0u;
    uint value3 = condition ? value2 : value1.y;
    uint value4 = value3 >> 4u;
    bool condition1 = value4 != 0u;
    uint value5 = condition1 ? value4 : value3;
    int2 value6 = condition ? int2(8, 12) : int2(0, 4);
    int value7 = condition1 ? value6.y : value6.x;
    uint value8 = value5 >> 2u;
    bool condition2 = value8 != 0u;
    int value9 = condition2 ? value7 + 2 : value7;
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
    uint value44 = value32.y + value33.y;
    int value75 = condition13 ? (int(value33.x) << value43 << 13 & 8380416) + (947912704 - (value43 << 23)) : 0;
    bool3 condition3 = value1.xyw != 0u;
    int value10 = condition3.y ? 10 - ((condition2 ? value8 : value5) >> 1u != 0u ? value9 + 1 : value9) : 11;
    int value11 = int(value1.y) << value10;
    int value12 = 947912704 - (value10 << 23);
    uint2 value18 = value16 + ((condition3.xz ? value17
        : uint2(uint(condition3.y ? value12 + (value11 << 13 & 8380416) : 0), uint(value75))) & 0x7fffe000u);
    float product4 = asfloat(value18.y) * input.texcoord8.w;
    float product7 = asfloat(value1.z + value32.x) * input.texcoord8.w;
    float3 product8 = g_HDRParams.y * g_sunLight.m_color.xyz;
    float3 product21;
    float4 diffuseMapXyzw;

    if (ParticleQuality == 3 || ParticleQuality == 4)
    {
        diffuseMapXyzw = lerp(diffuseMapSample, tex2D(ColorSampler, input.texcoord0.zw), input.texcoord3.z);

        if (ParticleQuality == 4)
        {
            float dotProduct2 = dot(normalize(input.texcoord5), -g_sunLight.m_dir);

            product21 = pow(saturate(dotProduct2), input.texcoord9.z + 0.0001)
                * saturate(input.texcoord9.x - diffuseMapXyzw.w) * input.texcoord9.y * product8;
        }
    }

    float product3, dotProduct, product6;
    float3 direction;
    uint value74;

    if (EnableClusteredShading || ParticleQuality == 2 || ParticleQuality == 3 || ParticleQuality == 4)
    {
        direction = normalize(input.texcoord4.xyz);

        if (ParticleQuality == 2 || ParticleQuality == 3 || ParticleQuality == 4)
        {
            uint2 value34 = input.texcoord6.zw & uint2(0x80000000u, 31744u);
            uint value45 = input.texcoord6.z >> 16u;
            uint2 value46 = value45 & uint2(31744u, 1023u);
            uint value47 = value46.y >> 8u;
            bool condition14 = value47 != 0u;
            uint value48 = condition14 ? value47 : value46.y;
            uint value49 = value48 >> 4u;
            bool condition15 = value49 != 0u;
            uint value50 = condition15 ? value49 : value48;
            int2 value51 = condition14 ? int2(8, 12) : int2(0, 4);
            int value52 = condition15 ? value51.y : value51.x;
            uint value53 = value50 >> 2u;
            bool condition16 = value53 != 0u;
            int value54 = condition16 ? value52 + 2 : value52;
            bool condition18 = value46.x == 31744u;
            uint value58 = value45 << 13u & 0x7fe000u;
            uint value59 = (input.texcoord6.w >> 10u << 23u & 0xf800000u) + 0x38000000u;
            uint value60 = condition18 ? value58 + 0x7f800000u : (value45 >> 10u << 23u & 0xf800000u) + 0x38000000u
                + value58;
            bool2 condition17 = value46 != 0u;
            int value55 = condition17.y ? 10 - ((condition16 ? value53 : value50) >> 1u != 0u ? value54 + 1 : value54)
                : 11;
            int value56 = 947912704 - (value55 << 23);
            int value57 = int(value46.y) << value55 << 13;
            uint value61 = input.texcoord6.w & 1023u;
            uint value62 = value61 >> 8u;
            bool condition19 = value62 != 0u;
            uint value63 = condition19 ? value62 : value61;
            uint value64 = value63 >> 4u;
            bool condition20 = value64 != 0u;
            uint value65 = condition20 ? value64 : value63;
            int2 value66 = condition19 ? int2(8, 12) : int2(0, 4);
            int value67 = condition20 ? value66.y : value66.x;
            uint value68 = value65 >> 2u;
            bool condition21 = value68 != 0u;
            int value69 = condition21 ? value67 + 2 : value67;
            bool condition22 = value61 != 0u;
            int value70 = condition22 ? 10 - ((condition21 ? value68 : value65) >> 1u != 0u ? value69 + 1 : value69)
                : 11;
            int value71 = condition22 ? 947912704 - (value70 << 23) + (int(value61) << value70 << 13 & 8380416) : 0;
            bool condition23 = value34.y == 31744u;
            uint value72 = input.texcoord6.w << 13u & 0x7fe000u;
            uint value73 = input.texcoord6.w << 16u & 0x80000000u;

            value74 = value73 + ((value34.y != 0u ? (condition23 ? value72 + 0x7f800000u : value59 + value72)
                : uint(value71)) & 0x7fffe000u);
            product3 = asfloat(value34.x
                + ((condition17.x ? value60 : uint(condition17.y ? value56 + (value57 & 8380416) : 0)) & 0x7fffe000u))
                * input.texcoord8.w;
            dotProduct = dot(direction, -g_sunLight.m_dir);
            product6 = dotProduct * -1.0;
        }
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
        value76 = product5.z;
    }

    float value77;

    if (ParticleQuality == 5 || ParticleQuality == 0 || ParticleQuality == 1)
    {
        value77 = product7 + product4;
    }
    else
    {
        value77 = saturate(dotProduct) * product3
            + (product7 * (1.0 - pow(saturate(product6), asfloat(value74) + 0.0001)) + product4);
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
    float sum1 = asfloat(value44) + (product9.x + asfloat(value18.x) * max(value78, 0.0001));
    float sum2 = asfloat(value44) + (product9.z + asfloat(value18.x) * max(value80, 0.0001));
    float sum3 = asfloat(value44) + (product9.y + asfloat(value18.x) * max(value79, 0.0001));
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

    float product22;

    if (ParticleTransparencyMode == 0)
    {
        float sum, value101, value102;

        if (ParticleQuality == 1 || ParticleQuality == 2 || ParticleQuality == 3 || ParticleQuality == 4)
        {
            sum = input.texcoord2.x * 2.0;

            if (ParticleQuality == 1)
            {
                value101 = input.texcoord4.w;
            }
            else
            {
                value101 = (1.0 - diffuseMapXyzw.w) * input.texcoord2.x + input.texcoord4.w;
            }
        }
        else
        {
            value102 = product5.x;
        }

        if (ParticleQuality == 1 || ParticleQuality == 2 || ParticleQuality == 3 || ParticleQuality == 4)
        {
            value102 = saturate(1.0 / sum
                * (abs(tex2Dlod(g_hierarchicalZMapSampler, float4(input.sv_position0.xy * g_screen.zw, 0.0, 0.0)).x)
                * g_farNearPlane.x - value101));
        }

        product22 = value102 * product2;
    }

    if (EnableClusteredShading)
    {
        float3 transformed = mul(float4(input.texcoord8.xyz, 1.0), g_jitteredViewProjMat).xyw;
        float2 sum4 = transformed.xy / transformed.z * float2(0.5, -0.5) + 0.5;
        float sum5 = g_clusterShadingParams.z * 0.06 + 1.0;
        float product10 = 1.0 / (log2(sum5) * 0.6931472) * log2(input.texcoord4.w * 0.06 + 1.0) * 0.6931472;
        uint4 localLightsFrustumSample = g_localLightsFrustum.Load(int4(int2(sum4 * g_clusterShadingParams.xy),
            int(uint(saturate(product10) * 16.0)), 0));
        uint value81 = localLightsFrustumSample.x & 0x3ffffu;
        uint value82 = localLightsFrustumSample.x >> 25u;
        uint value83 = localLightsFrustumSample.x >> 18u & 127u;
        float3 value84 = 0.0;

        [loop]
        for (uint index = 0u; index < value83; index++)
        {
            uint lightIndexList = g_lightIndexList[value81 + index];
            float3 sum6 = g_globalOmniLights[lightIndexList].position.xyz - input.texcoord8.xyz;
            float dotProduct1 = dot(sum6.yxz, sum6.yxz);
            float vectorLength = length(sum6.yxz);
            float3 direction1 = normalize(sum6.yxz);
            float colour = g_globalOmniLights[lightIndexList].colour.w;
            float position = g_globalOmniLights[lightIndexList].position.w;
            float factor1 = saturate(vectorLength < 0.6666667 * colour ? 1.0 / dotProduct1 : position * vectorLength
                - position * colour);
            float lightmaskParams = g_globalOmniLights[lightIndexList].lightmaskParams.x;
            uint value85 = asuint(lightmaskParams) >> 16u;
            uint value86 = 65535u & asuint(lightmaskParams);

            if (value85 != 65535u)
            {
                float sum7 = 1.5707963 - abs(direction1.x) * 0.156583;
                float value87 = sqrt(1.0 - abs(direction1.x));
                bool2 condition24 = 0.0 < direction1.xz;
                float value88 = condition24.x ? value87 * sum7 : 3.1415925 - sum7 * value87;
                bool condition25 = abs(direction1.z) < abs(direction1.y);
                float2 product11 = direction1.yz * (1.0 / direction1.zy);
                float value89 = condition25 ? product11.y : product11.x;
                float sum8 = 1.0584 - abs(value89) * 0.273;
                float2 value90 = condition24.y ? float2(3.1415925, 1.5707963) : float2(-3.1415925, -1.5707963);
                float sum9 = value89 * sum8 + (direction1.y < 0.0 ? value90.x : 0.0);
                float sum10 = value90.y - value89 * sum8;

                factor1 *= g_lightMaskTexture2DArray.SampleLevel(SS_FILTER_LINEAR_ADDRESS_CLAMP_shared,
                    float3(value88 * 0.3183099, (condition25 ? sum9 : sum10) * 0.15915495 + 0.5, float(value85)),
                    0.0).x;
            }

            if (value86 != 65535u)
            {
                bool4 condition26 = abs(sum6.xxyy) >= abs(sum6.yzxz);
                float3 ratio = 1.0 / abs(sum6);
                bool2 condition27 = condition26.yw && condition26.xz;
                float4 product12 = sum6.zyxz * ratio.xxyy;
                float2 sum11 = (condition27.x ? product12.xy : condition27.y ? product12.zw : sum6.xy * ratio.z) * 0.5
                    + 0.5;
                float lightmaskParams1 = g_globalOmniLights[lightIndexList].lightmaskParams.y;
                float value91 = float(65535u & asuint(lightmaskParams1));
                float product13 = sum11.x * float(asuint(lightmaskParams1) >> 16u);
                float2 lightmaskParams2 = g_globalOmniLights[lightIndexList].lightmaskParams.zw;

                factor1 *= g_lightMaskTexture2DArray.SampleLevel(SS_FILTER_LINEAR_ADDRESS_WRAP_shared,
                    float3(product13 * 0.01 + lightmaskParams2.x, sum11.y * value91 * 0.01 + lightmaskParams2.y,
                    float(value86)), 0.0).x;
            }

            value84 += factor1 * max(dot(direction, direction1.yxz), 0.0)
                * g_globalOmniLights[lightIndexList].colour.xyz;
        }

        uint value92 = value81 + value83;
        uint index1 = 0u;

        [loop]
        while (index1 < value82)
        {
            uint lightIndexList1 = g_lightIndexList[value92 + index1];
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
            float value93 = vectorLength1 < 0.6666667 * attenuation ? 1.0 / dot(sum12, sum12) : attenuation1
                * vectorLength1 - attenuation * attenuation1;
            float attenuation2 = g_globalSpotLights[lightIndexList1].attenuation.z;
            float product17 = saturate(value93)
                * saturate((dot(float3(-sum16, -sum17, -sum18), direction2) - attenuation2) / (1.0 - attenuation2));
            float lightmaskParams3 = g_globalSpotLights[lightIndexList1].lightmaskParams.x;
            uint value94 = asuint(lightmaskParams3) >> 16u;
            uint value95 = 65535u & asuint(lightmaskParams3);

            if (value94 != 65535u)
            {
                float3 sum19 = orientation1 * sum12 + (-orientation.yzx * sum12.zxy - sum12.yzx * -orientation.zxy);
                float3 direction3 = normalize((-orientation * sum19.yzx - sum19 * -orientation.yzx) * 2.0 + sum12.zxy);
                float sum20 = 1.5707963 - abs(direction3.x) * 0.156583;
                float value96 = sqrt(1.0 - abs(direction3.x));
                bool2 condition28 = 0.0 < direction3.xy;
                float value97 = condition28.x ? value96 * sum20 : 3.1415925 - sum20 * value96;
                bool condition29 = abs(direction3.y) < abs(direction3.z);
                float2 product18 = direction3.yz * (1.0 / direction3.zy);
                float value98 = condition29 ? product18.x : product18.y;
                float sum21 = 1.0584 - abs(value98) * 0.273;
                float2 value99 = condition28.y ? float2(3.1415925, 1.5707963) : float2(-3.1415925, -1.5707963);
                float sum22 = value98 * sum21 + (direction3.z < 0.0 ? value99.x : 0.0);
                float sum23 = value99.y - value98 * sum21;

                product17 *= g_lightMaskTexture2DArray.SampleLevel(SS_FILTER_LINEAR_ADDRESS_CLAMP_shared,
                    float3(1.0 - value97 * 0.3183099, (condition29 ? sum22 : sum23) * 0.15915495 + 0.5,
                    float(value94)), 0.0).x;
            }

            if (value95 != 65535u)
            {
                float product19 = 1.1 * g_globalSpotLights[lightIndexList1].attenuation.w;
                float3 sum24 = orientation1 * sum12 + (-orientation.yzx * sum12.zxy - sum12.yzx * -orientation.zxy);
                float3 sum25 = (-orientation * sum24.yzx - sum24 * -orientation.yzx) * 2.0 + sum12.zxy;
                float2 sum26 = 0.5 - 1.0 / (1.0 / attenuation * sum25.x) * (1.0 / product19 * sum25.yz) * 0.5;
                float lightmaskParams4 = g_globalSpotLights[lightIndexList1].lightmaskParams.y;
                float value100 = float(65535u & asuint(lightmaskParams4));
                float product20 = sum26.x * float(asuint(lightmaskParams4) >> 16u);
                float2 lightmaskParams5 = g_globalSpotLights[lightIndexList1].lightmaskParams.zw;

                product17 *= g_lightMaskTexture2DArray.SampleLevel(SS_FILTER_LINEAR_ADDRESS_WRAP_shared,
                    float3(product20 * 0.01 + lightmaskParams5.x, sum26.y * value100 * 0.01 + lightmaskParams5.y,
                    float(value95)), 0.0).x;
            }

            index1 += 1u;
            value84 += product17 * max(dot(direction, direction2), 0.0)
                * g_globalSpotLights[lightIndexList1].colour.xyz;
        }

        sum1 += value84.x;
        sum2 += value84.z;
        sum3 += value84.y;
    }

    if (ParticleQuality == 4)
    {
        sum1 += product21.x;
        sum2 += product21.z;
        sum3 += product21.y;
    }

    if ((ParticleQuality == 1 || ParticleQuality == 2 || ParticleQuality == 3 || ParticleQuality == 4)
        && ParticleTransparencyMode == 0)
    {
        product2 = product22;
        product22 *= product5.x;
    }
    else if (ParticleTransparencyMode == 1)
    {
        product22 = product5.x;
    }

    float value103;

    if (ParticleTransparencyMode == 0)
    {
        value103 = product5.y * product2;
    }
    else
    {
        value103 = product5.y;
    }

    float product23 = product22 * sum1;
    float product24 = value103 * sum3;
    float product25 = product2 * value76;
    float value104;

    if (ParticleTransparencyMode == 0)
    {
        value104 = product25;
    }
    else
    {
        value104 = product5.z;
    }

    if (ParticleTransparencyMode == 0)
    {
        product25 = saturate(product2 * input.texcoord3.x) * 250.0;
    }

    float product26 = value104 * sum2;
    float product27 = floor(product25) * 0.004;

    output.sv_target0.w = product27;

    float3 value105;

    if (ParticleQuality != 5 && ParticleTransparencyMode == 0)
    {
        value105 = product27 * input.texcoord1.xyz;
    }
    else if (ParticleQuality != 5)
    {
        value105 = input.texcoord1.xyz;
    }

    if (ParticleQuality != 5)
    {
        output.sv_target0.xyz = float3(product23 * input.texcoord1.w + value105.x, product26 * input.texcoord1.w
            + value105.z, product24 * input.texcoord1.w + value105.y);
    }
    else
    {
        output.sv_target0.xyz = float3(product23, product26, product24);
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
            SrcBlend = ONE;
            DestBlend = INV_SRC_ALPHA;
            BlendOp = ADD;
            SrcBlendAlpha = (g_offscreenMode == 1) ? INV_DEST_ALPHA : ONE;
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
        PixelShader = compile ps_4_0 fxo_entry1(g_enableClusteredShading, g_particleDebugMode, g_particleTransformMode, g_particleTransparencyMode);
    }
}

technique RenderInstanced
{
    pass P0
    {
        RenderState = RenderState
        {
            BlendEnable = (g_particleTransparencyMode == 0) ? true : false;
            SrcBlend = ONE;
            DestBlend = INV_SRC_ALPHA;
            BlendOp = ADD;
            SrcBlendAlpha = (g_offscreenMode == 1) ? INV_DEST_ALPHA : ONE;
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
            ColorWriteMask0 = BLUE;
            ColorWriteMask1 = (g_offscreenMode == 1) ? ALPHA : NONE;
            ColorWriteMask2 = NONE;
            ColorWriteMask3 = NONE;
            ColorWriteMask4 = NONE;
            MultisampleEnable = false;
            AlphaToCoverage = false;
        };
        VertexShader = compile vs_4_0 fxo_entry2(g_particleQuality, g_particleTransformMode, g_shGridQuality);
        PixelShader = compile ps_4_0 fxo_entry3(g_enableClusteredShading, g_particleQuality, g_particleTransformMode, g_particleTransparencyMode);
    }
}

