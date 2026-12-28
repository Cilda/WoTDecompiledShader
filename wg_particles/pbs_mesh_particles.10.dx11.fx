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
bool dynamicObject < bool exposed = true; string name = "Dynamic Object"; string desc = "Whether this material should be treated as part of a dynamic object or not"; string groupName = "Material Settings.Params"; >;
bool applyOverlay < string name = "Apply overlay material"; string groupName = "Material Settings.Params"; >;
float4x4 g_world : World;
float4x4 g_prevWorld : PrevWorld;
float4x4 g_instancingStream[16] : InstancingStream;
float4 g_albedoConversions < bool exposed = true; string name = "Albedo conversion params"; string desc = "To convert albedo"; string groupName = "Material Settings.Conversion Params"; float4 range = {0, 10, 0.001, 3}; > = float4(0.05, 0.95, 0.7, 0.3);
float4 g_glossConversions < bool exposed = true; string name = "Gloss conversion params"; string desc = "To convert gloss"; string groupName = "Material Settings.Conversion Params"; float4 range = {0, 10, 0.001, 3}; > = float4(0.05, 0.75, 0.5, 2.0);
float4 g_metallicConversions < bool exposed = true; string name = "Metallic conversion params"; string desc = "To convert metallic"; string groupName = "Material Settings.Conversion Params"; float4 range = {0, 10, 0.001, 3}; > = float4(0.02, 0.6, 2.0, 1.5);
float4 g_cloudsShadowParams = float4(1.0, 0.0, 0.0, 0.0);
float4x4 g_cloudsShadowProjMat0;
float4x4 g_cloudsShadowProjMat1;
float g_ditherCoeff < bool exposed = true; string Name = "Dithering coefficient"; string GroupName = "Dithering"; float4 range = {0, 100, 1, 1}; > = 100.0;
bool g_enableVisTunnel < bool exposed = false; string name = "Enable Visibility Tunnel"; string groupName = "Visibility Tunnel"; >;
float4 g_colorRTDRRParams;
float g_aspect_ratio : USER_ASPECT_RATIO = 0.75;
MeshParticleInstance g_meshParticlesInstancingStream[16];
int alphaReference < bool exposed = true; string name = "Reference Value"; string desc = "The alpha value cut-off value"; string groupName = "Material Settings.Alpha Test"; float4 range = {0, 255, 1, 0}; >;
float4 g_mul_color < bool exposed = true; string name = "Color"; string desc = "Color for mesh particles, particle system overrides this parameter in code"; string control = "ColorPicker"; string alphaMode = "Alpha"; > = float4(1.0, 1.0, 1.0, 1.0);
float4 g_lighting_params < bool exposed = true; string name = "Lighting params"; string desc = "Lighting parameters for mesh particles, particle system overrides this parameter in code"; > = float4(0.0, 0.0, 0.0, 1.0);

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
selection int g_particleTransparencyMode = 0 : [0, 1];
selection bool alphaTestEnable < bool exposed = true; string name = "Enable"; string desc = "Whether an alpha test should be performed"; string groupName = "Material Settings.Alpha Test"; > = false : [true, false];
selection bool g_meshParticlesZWriteEnable < bool exposed = true; string name = "Mesh particles ZWRITEENABLE"; string desc = "Enables mesh particles to write into Z-buffer"; > = false : [true, false];

shared Texture2D g_GBufferChannel0 : GBufferChannel0;
shared Texture2D g_GBufferChannel1 : GBufferChannel1;
shared Texture2D g_GBufferChannel2 : GBufferChannel2;
shared Texture2D g_GBufferChannel3 : GBufferChannel3;
shared Texture2D g_GBufferChannel4 : GBufferChannel4;
shared TextureCube g_PMREM : PMREM;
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
Texture2D g_cloudsShadowMap0;
Texture2D g_cloudsShadowMap1;
Texture2D g_particlesScalerRT;
Texture2D g_particlesOverdrawRT;
Texture2D g_colorRT;
Texture2D diffuseMap < bool exposed = true; string name = "Albedo Map"; string desc = "The albedo map for the material"; string groupName = "Texture Maps"; string fileFilter = "*_AM.png;*_AM.tga;*_AM.dds;*_BAM.dds"; >;
Texture2D pbsMap < bool exposed = true; string name = "PBS Map"; string desc = "R - Gloss, G - Metallic, B - Normal Y, A - Normal X"; string groupName = "Texture Maps"; >;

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
SamplerState g_PMREMSml_shared {
        AddressU = CLAMP;
        AddressV = CLAMP;
        AddressW = CLAMP;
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
sampler diffuseSampler = sampler_state
{
    Texture = diffuseMap;
    SamplerState = SamplerState {
        AddressU = (texAddressMode == 1) ? WRAP : (texAddressMode == 2) ? MIRROR : CLAMP;
        AddressV = (texAddressMode == 1) ? WRAP : (texAddressMode == 2) ? MIRROR : CLAMP;
        AddressW = (texAddressMode == 1) ? WRAP : (texAddressMode == 2) ? MIRROR : CLAMP;
        MinFilter = g_minMagFilter;
        MagFilter = LINEAR;
        MipFilter = g_mipFilter;
        MaxAnisotropy = g_maxAnisotropy;
        MipLODBias = (g_mipMapLodBias == 0) ? 0.0 : (g_mipMapLodBias == 1) ? -0.1 : -1.0;
    };
};

sampler g_EnvBRDFLutSampler = sampler_state
{
    Texture = g_EnvBRDFLut;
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

sampler pbsSmlSampler = sampler_state
{
    Texture = pbsMap;
    SamplerState = SamplerState {
        AddressU = (texAddressMode == 1) ? WRAP : (texAddressMode == 2) ? MIRROR : CLAMP;
        AddressV = (texAddressMode == 1) ? WRAP : (texAddressMode == 2) ? MIRROR : CLAMP;
        AddressW = (texAddressMode == 1) ? WRAP : (texAddressMode == 2) ? MIRROR : CLAMP;
        MinFilter = g_minMagFilter;
        MagFilter = LINEAR;
        MipFilter = g_mipFilter;
        MaxAnisotropy = g_maxAnisotropy;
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
    float2 texcoord0 : TEXCOORD0;
    float texcoord7 : TEXCOORD7;
    float3 texcoord1 : TEXCOORD1;
    float3 texcoord2 : TEXCOORD2;
    float3 texcoord3 : TEXCOORD3;
    float3 texcoord4 : TEXCOORD4;
    float4 texcoord5 : TEXCOORD5;
    float4 texcoord8 : TEXCOORD8;
    float4 texcoord9 : TEXCOORD9;
    float4 texcoord10 : TEXCOORD10;
    float4 texcoord11 : TEXCOORD11;
    float4 texcoord12 : TEXCOORD12;
};

struct PS_OUTPUT
{
    float4 sv_target0 : SV_Target0;
    float4 sv_target1 : SV_Target1;
};

struct VS_INPUT
{
    float4 position0 : POSITION0;
    uint normal0 : NORMAL0;
    uint binormal0 : BINORMAL0;
    uint tangent0 : TANGENT0;
    float2 texcoord0 : TEXCOORD0;
    float4 color0 : COLOR0;
};

struct VS_INPUT_1
{
    float4 position0 : POSITION0;
    uint normal0 : NORMAL0;
    uint binormal0 : BINORMAL0;
    uint tangent0 : TANGENT0;
    float2 texcoord0 : TEXCOORD0;
    float4 color0 : COLOR0;
    float texcoord4 : TEXCOORD4;
};

VS_OUTPUT fxo_entry0(VS_INPUT input, uniform int ParticleQuality, uniform int ShGridQuality)
{
    VS_OUTPUT output;
    float3 transformed = mul(float4(input.position0.xyz, 1.0), g_world).xyz;
    float value = float(input.normal0 >> 8u & 255u);
    float value1 = float(input.normal0 >> 16u & 255u);
    float value2 = float(input.tangent0 >> 8u & 255u);
    float value3 = float(input.tangent0 >> 16u & 255u);
    float value4 = float(input.binormal0 >> 8u & 255u);
    float value5 = float(input.binormal0 >> 16u & 255u);
    float4 factor = saturate((transformed.xzxz - g_fogParams.m_innerBB) * g_fogParams.m_outerBB);
    float2 value6 = max(factor.yw, factor.xz);
    float value7 = 0.0 != g_fogParams.m_colorEdgeFog.w
        ? saturate((g_fogParams.m_scatterStartEnabled.z - transformed.y * 0.001) * g_fogParams.m_scatterStartEnabled.w)
        * max(value6.y, value6.x) : 0.0;
    float3 sum = transformed - g_cameraPos.xyz;
    float dotProduct = dot(sum, sum);
    float product = (0.001 < abs(sum.y) ? sum.y : 0.001) * g_fogParams.m_densityHeightFalloffDistance.y;
    float ratio = (1.0 - exp2(-product)) * g_fogParamsView.x / product;
    float product1 = dotProduct * rsqrt(dotProduct);
    float3 product2 = pow(saturate(dot(normalize(sum), -g_sunLight.m_dir)),
        max(g_fogParams.m_scatterColorSunExp.w, 0.0001)) * g_fogParams.m_scatterColorSunExp.xyz;
    float product3 = max(product1 - g_fogParams.m_scatterStartEnabled.x, 0.0) * ratio;
    float blended = lerp(1.0
        - min(exp2(-(max(product1 - g_fogParams.m_densityHeightFalloffDistance.z, 0.0) * ratio)), 1.0), 1.0, value7);
    float3 product4 = (g_fogParams.m_colorEdgeFog.xyz * blended + lerp(1.0 - min(exp2(-product3), 1.0), 1.0, value7)
        * product2) * g_fogParams.m_scatterStartEnabled.y;
    float sum1 = 1.0 - blended * g_fogParams.m_scatterStartEnabled.y;

    if (g_volumetricFogParams.fogEnabled != 0u)
    {
        float3 transformed1 = mul(float4(transformed, 1.0), g_jitteredViewProjMat).xyw;
        float2 factor1 = saturate(transformed1.xy / transformed1.z * float2(0.5, -0.5) + 0.5);
        float value8 = float(g_volumetricFogParams.fogTextureDepth);
        float sum2 = length(sum) / g_volumetricFogParams.fogDistance * value8 / g_volumetricFogParams.curveCConst + 1.0;
        float4 volumetricFogTextureSample = g_volumetricFogTexture.SampleLevel(SS_FILTER_LINEAR_ADDRESS_CLAMP_shared,
            float3(factor1, saturate(log2(sum2) * g_volumetricFogParams.curvePConst * 1.0000002 / value8)), 0.0);

        product4 = product4 * volumetricFogTextureSample.w + volumetricFogTextureSample.xyz;
        sum1 *= volumetricFogTextureSample.w;
    }

    bool condition = 0.0 != g_localFogForwardEnable.x;

    output.sv_position0 = mul(float4(transformed, 1.0), g_viewProjMat);
    output.texcoord0 = input.texcoord0;
    output.texcoord1 = normalize(mul(float3(float(input.normal0 & 255u) * 0.007874016 - 1.0, value * 0.007874016 - 1.0,
        value1 * 0.007874016 - 1.0), (float3x3)g_world));
    output.texcoord2 = normalize(mul(float3(float(input.tangent0 & 255u) * 0.007874016 - 1.0, value2 * 0.007874016
        - 1.0, value3 * 0.007874016 - 1.0), (float3x3)g_world));
    output.texcoord3 = normalize(mul(float3(float(input.binormal0 & 255u) * 0.007874016 - 1.0, value4 * 0.007874016
        - 1.0, value5 * 0.007874016 - 1.0), (float3x3)g_world));
    output.texcoord4 = transformed;
    output.texcoord5 = float4(condition ? product4 * g_localFogForwardParams.w + g_localFogForwardParams.xyz
        : product4, condition ? sum1 * g_localFogForwardParams.w : sum1);
    output.texcoord8 = g_mul_color;
    output.texcoord9 = g_lighting_params;

    float blended1;
    float2 sum3;
    float4 product5;

    if ((ParticleQuality == 3 || ParticleQuality == 4) && ShGridQuality != 3)
    {
        sum3 = transformed.xz * g_shGridSize.zw - g_shGridSize.xy;
        product5 = 1.0 / fxo_size_g_shGrid3D(0u).z * float4(0.5, 1.5, 2.5, 6.5);

        float4 shGrid3DSample = g_shGrid3D.SampleLevel(g_SH3DSml_shared, float3(sum3, product5.w), 0.0);
        bool2 condition1 = sum3 < 0.0;
        bool condition2 = condition1.y || condition1.x;
        bool2 condition3 = 1.0 < sum3;

        blended1 = lerp(saturate((transformed.y - shGrid3DSample.w) * g_shGridFade), 1.0, condition2 || condition3.y
            || condition3.x ? 1.0 : 0.0);
    }

    if (ParticleQuality == 4)
    {
        bool condition4 = 0.0 < g_asmParams.x;
        float value9;

        if (condition4)
        {
            float3 transformed2 = mul(float4(transformed, 1.0), g_asmDistantIndexTexMat).xyz;
            float4 asmDistantIndexTextureSample = tex2Dlod(g_asmDistantIndexSampler, float4(transformed2.xy, 0.0, 0.0));
            float2 sum4 = floor(abs(asmDistantIndexTextureSample.w)) * g_asmParams.xy * transformed2.xy
                + asmDistantIndexTextureSample.xy;
            float sum5 = transformed2.z + asmDistantIndexTextureSample.z;
            float4 factor2 = saturate(g_asmParams.xyxy * float4(-0.6, -0.6, 0.6, 0.0) + sum4.xyxy);
            float asmDepthAtlasTextureSample = g_asmDepthAtlasTexture.SampleCmpLevelZero(SS_ASMDEPTHATLASSAMPLERLINEAR_shared, factor2.xy, sum5);
            float asmDepthAtlasTextureSample1 = g_asmDepthAtlasTexture.SampleCmpLevelZero(SS_ASMDEPTHATLASSAMPLERLINEAR_shared, factor2.zw, sum5);

            value9 = (g_asmDepthAtlasTexture.SampleCmpLevelZero(SS_ASMDEPTHATLASSAMPLERLINEAR_shared,
                saturate(g_asmParams.xy * float2(0.0, 0.6) + sum4), sum5)
                + (asmDepthAtlasTextureSample + asmDepthAtlasTextureSample1)) * 0.33333334;
        }
        else
        {
            value9 = 0.0;
        }

        output.texcoord7 = condition4 ? value9 : 1.0;
    }
    else
    {
        output.texcoord7 = 1.0;
    }

    if (ParticleQuality == 5 || ParticleQuality == 0 || ParticleQuality == 1 || ParticleQuality == 2
        || ShGridQuality == 3)
    {
        output.texcoord10 = g_sh9[0];
    }
    else
    {
        output.texcoord10 = lerp(g_shGrid3D.SampleLevel(g_SH3DSml_shared, float3(sum3, product5.x), 0.0), g_sh9[0],
            blended1);
        output.texcoord11 = lerp(g_shGrid3D.SampleLevel(g_SH3DSml_shared, float3(sum3, product5.y), 0.0), g_sh9[1],
            blended1);
    }

    if (ParticleQuality == 5 || ParticleQuality == 0 || ParticleQuality == 1 || ParticleQuality == 2
        || ShGridQuality == 3)
    {
        output.texcoord11 = g_sh9[1];
        output.texcoord12 = g_sh9[2];
    }
    else
    {
        output.texcoord12 = lerp(g_shGrid3D.SampleLevel(g_SH3DSml_shared, float3(sum3, product5.z), 0.0), g_sh9[2],
            blended1);
    }

    return output;
}

PS_OUTPUT fxo_entry1(VS_OUTPUT input, bool input13 : SV_IsFrontFace, uniform bool AlphaTestEnable,
    uniform int ShGridQuality)
{
    PS_OUTPUT output;
    float4 product = tex2D(diffuseSampler, input.texcoord0) * input.texcoord8;
    float3 direction = normalize(g_cameraPos.xyz - input.texcoord4);
    float3 direction1 = normalize(direction - g_sunLight.m_dir);
    float dotProduct = dot(-g_sunLight.m_dir, direction1);
    float value = exp2(dotProduct * (dotProduct * -5.55473 - 6.98316));
    float3 power = pow(product.xyz, g_gammaCorrection.x);
    float3 ratio = power / (power.x + 0.004);
    float4 pbsMapSample = tex2D(pbsSmlSampler, input.texcoord0);
    float power1 = pow(pbsMapSample.y, g_gammaCorrection.x);
    float value1 = min(power1 * power1 * 3.2, 1.0);
    float3 sum = value1 * (ratio - 1.0) + 1.0;
    bool condition = g_lightingQuality >= 2;
    float3 value2 = condition ? ratio * power1 + (1.0 - power1) : sum;
    float sum1 = 1.0 - (condition ? power1 : value1);
    float3 value3 = condition ? lerp(power1, 1.0, value) * value2 : (1.0 - power1 * value2) * value + value2 * power1;
    float3 value4 = min(max((input13 ? 1.0 : -1.0) * input.texcoord1, -1.0), 1.0);
    float3 value5 = min(max(input.texcoord2, -1.0), 1.0);
    float3 value6 = min(max(input.texcoord3, -1.0), 1.0);
    float2 sum2 = saturate(pbsMapSample.zw) * 2.0 - 1.0;
    float3 sum3 = sqrt(1.0 - min(dot(sum2.yx, sum2.yx), 1.0)) * value4 + (sum2.y * value5 + value6 * sum2.x);
    float dotProduct1 = dot(sum3, sum3);
    float3 direction2 = normalize(sum3);
    float factor = saturate(dot(direction2, direction1));
    float sum4 = 1.0 - pbsMapSample.x * pbsMapSample.x;
    float sum5 = sum4 * sum4 + max(0.3 - abs(pbsMapSample.x) * 1.3, 0.0);
    float value7 = max(sum5, 0.01597927);
    float product1 = value7 * value7;
    float product2 = product1 * product1;
    float sum6 = (factor * product2 - factor) * factor + 1.0;
    float ratio1 = product2 / (sum6 * sum6 * 3.1415925);
    float product3 = sum5 * sum5;
    float sum7 = dotProduct * dotProduct * sum5 * 2.5 - 1.0;
    float product4 = product3 * 0.5;
    float sum8 = 1.0 - product3 * 0.5;
    float dotProduct2 = dot(direction, direction2);
    float factor1 = saturate(dot(direction2, -g_sunLight.m_dir));
    float ratio2 = 0.25 / ((abs(dotProduct2) * sum8 + product4) * (factor1 * sum8 + product4) + 1.1755e-38);
    float value8 = min(power1 * 50.0, 1.0);
    float3 product5 = factor1
        * (value8 * ((condition ? 0.25 / max(abs(dotProduct2), factor1) : ratio2) * ratio1) * value3);
    float sum9 = factor1 * -5.55473 - 6.98316;
    float product6 = abs(dotProduct2) * (abs(dotProduct2) * -5.55473 - 6.98316);
    float product7 = (sum7 * exp2(factor1 * sum9) + 1.0) * (sum7 * exp2(product6) + 1.0) * 0.3183099;
    float dotProduct3 = dot(-direction, direction2);
    float3 sum10 = saturate(pbsMapSample.x * 1.35)
        * (direction2 * -(dotProduct3 * 2.0) - direction - sum3 * rsqrt(dotProduct1)) + direction2;
    float sum11 = abs(dotProduct2) * 2.0;
    float4 envBRDFLutSample = tex2Dlod(g_EnvBRDFLutSampler, float4(float2(sum4, abs(dotProduct2)), 0.0, 0.0));
    float product8 = sum4 * sum4;
    float4 pMREMSample = g_PMREM.SampleLevel(g_PMREMSml_shared, sum10, (min(sum11, 1.0) * 0.5 + 0.5)
        * max(product8 * g_PMREMMipsNumber.x + g_PMREMMipsNumber.y, 0.0));
    float3 product9 = pMREMSample.xyz * pMREMSample.xyz;
    float product10 = pMREMSample.w * 9.0;
    float factor2 = saturate(envBRDFLutSample.z - value1);
    float3 product11 = exp2(product10) * product9 * sum * lerp(envBRDFLutSample.y, envBRDFLutSample.x, power1) * value8
        * 0.125;
    float sum12 = power.z * (max(dot(ShGridQuality != 3 ? input.texcoord12.wyz : g_sh9[2].wyz, direction2)
        + (ShGridQuality != 3 ? input.texcoord12.x : g_sh9[2].x), 0.0001) * g_sunLight.m_ambientTint.z) * factor2
        + product11.z;
    float3 product12 = (power * max(factor1 * (sum1 * (condition ? 0.3183099 : product7)), 0.0) + product5)
        * (g_HDRParams.y * g_sunLight.m_color.xyz) * input.texcoord7;
    float sum13 = product12.x
        + (power.x * (max(dot(ShGridQuality != 3 ? input.texcoord10.wyz : g_sh9[0].wyz, direction2)
        + (ShGridQuality != 3 ? input.texcoord10.x : g_sh9[0].x), 0.0001) * g_sunLight.m_ambientTint.x) * factor2
        + product11.x);
    float sum14 = product12.y
        + (power.y * (max(dot(ShGridQuality != 3 ? input.texcoord11.wyz : g_sh9[1].wyz, direction2)
        + (ShGridQuality != 3 ? input.texcoord11.x : g_sh9[1].x), 0.0001) * g_sunLight.m_ambientTint.y) * factor2
        + product11.y);
    float3 product13 = product.xyz * input.texcoord9.w;

    output.sv_target0 = float4((sum13 * input.texcoord9.x + product13.x) * input.texcoord5.w + input.texcoord5.x,
        (sum14 * input.texcoord9.x + product13.y) * input.texcoord5.w + input.texcoord5.y,
        ((product12.z + sum12) * input.texcoord9.x + product13.z) * input.texcoord5.w + input.texcoord5.z, product.w);
    output.sv_target1 = product.w;

    if (AlphaTestEnable)
    {
        if (product.w - float(alphaReference) * 0.003921569 < 0.0)
        {
            discard;
        }
    }

    return output;
}

VS_OUTPUT fxo_entry2(VS_INPUT_1 input, uniform int ParticleQuality, uniform int ShGridQuality)
{
    VS_OUTPUT output;
    uint value = uint(input.texcoord4);
    float4 instancingStream = g_instancingStream[value][0];
    float dotProduct = dot(instancingStream, float4(input.position0.xyz, 1.0));
    float4 instancingStream1 = g_instancingStream[value][1];
    float dotProduct1 = dot(instancingStream1, float4(input.position0.xyz, 1.0));
    float4 instancingStream2 = g_instancingStream[value][2];
    float dotProduct2 = dot(instancingStream2, float4(input.position0.xyz, 1.0));
    float sum = float(input.normal0 & 255u) * 0.007874016 - 1.0;
    float sum1 = float(input.normal0 >> 8u & 255u) * 0.007874016 - 1.0;
    float sum2 = float(input.normal0 >> 16u & 255u) * 0.007874016 - 1.0;
    float sum3 = float(input.tangent0 & 255u) * 0.007874016 - 1.0;
    float sum4 = float(input.tangent0 >> 8u & 255u) * 0.007874016 - 1.0;
    float sum5 = float(input.tangent0 >> 16u & 255u) * 0.007874016 - 1.0;
    float sum6 = float(input.binormal0 & 255u) * 0.007874016 - 1.0;
    float sum7 = float(input.binormal0 >> 8u & 255u) * 0.007874016 - 1.0;
    float sum8 = float(input.binormal0 >> 16u & 255u) * 0.007874016 - 1.0;
    float2 value1 = max(saturate((dotProduct2 - g_fogParams.m_innerBB.yw) * g_fogParams.m_outerBB.yw),
        saturate((dotProduct - g_fogParams.m_innerBB.xz) * g_fogParams.m_outerBB.xz));
    float value2 = 0.0 != g_fogParams.m_colorEdgeFog.w
        ? saturate((g_fogParams.m_scatterStartEnabled.z - dotProduct1 * 0.001) * g_fogParams.m_scatterStartEnabled.w)
        * max(value1.y, value1.x) : 0.0;
    float sum9 = dotProduct - g_cameraPos.x;
    float sum10 = dotProduct1 - g_cameraPos.y;
    float sum11 = dotProduct2 - g_cameraPos.z;
    float dotProduct3 = dot(float3(sum9, sum10, sum11), float3(sum9, sum10, sum11));
    float product = (0.001 < abs(sum10) ? sum10 : 0.001) * g_fogParams.m_densityHeightFalloffDistance.y;
    float ratio = (1.0 - exp2(-product)) * g_fogParamsView.x / product;
    float product1 = dotProduct3 * rsqrt(dotProduct3);
    float3 product2 = pow(saturate(dot(normalize(float3(sum9, sum10, sum11)), -g_sunLight.m_dir)),
        max(g_fogParams.m_scatterColorSunExp.w, 0.0001)) * g_fogParams.m_scatterColorSunExp.xyz;
    float product3 = max(product1 - g_fogParams.m_scatterStartEnabled.x, 0.0) * ratio;
    float blended = lerp(1.0
        - min(exp2(-(max(product1 - g_fogParams.m_densityHeightFalloffDistance.z, 0.0) * ratio)), 1.0), 1.0, value2);
    float3 product4 = (g_fogParams.m_colorEdgeFog.xyz * blended + lerp(1.0 - min(exp2(-product3), 1.0), 1.0, value2)
        * product2) * g_fogParams.m_scatterStartEnabled.y;
    float sum12 = 1.0 - blended * g_fogParams.m_scatterStartEnabled.y;

    if (g_volumetricFogParams.fogEnabled != 0u)
    {
        float3 transformed = mul(float4(float3(dotProduct, dotProduct1, dotProduct2), 1.0), g_jitteredViewProjMat).xyw;
        float2 factor = saturate(transformed.xy / transformed.z * float2(0.5, -0.5) + 0.5);
        float value3 = float(g_volumetricFogParams.fogTextureDepth);
        float sum13 = value3 * (length(float3(sum9, sum10, sum11)) / g_volumetricFogParams.fogDistance)
            / g_volumetricFogParams.curveCConst + 1.0;
        float4 volumetricFogTextureSample = g_volumetricFogTexture.SampleLevel(SS_FILTER_LINEAR_ADDRESS_CLAMP_shared,
            float3(factor, saturate(log2(sum13) * g_volumetricFogParams.curvePConst * 1.0000002 / value3)), 0.0);

        product4 = product4 * volumetricFogTextureSample.w + volumetricFogTextureSample.xyz;
        sum12 *= volumetricFogTextureSample.w;
    }

    bool condition = 0.0 != g_localFogForwardEnable.x;

    output.sv_position0 = mul(float4(float3(dotProduct, dotProduct1, dotProduct2), 1.0), g_viewProjMat);
    output.texcoord0 = input.texcoord0;
    output.texcoord1 = normalize(float3(dot(instancingStream.xyz, float3(sum, sum1, sum2)),
        dot(instancingStream1.xyz, float3(sum, sum1, sum2)), dot(instancingStream2.xyz, float3(sum, sum1, sum2))));
    output.texcoord2 = normalize(float3(dot(instancingStream.xyz, float3(sum3, sum4, sum5)),
        dot(instancingStream1.xyz, float3(sum3, sum4, sum5)), dot(instancingStream2.xyz, float3(sum3, sum4, sum5))));
    output.texcoord3 = normalize(float3(dot(instancingStream.xyz, float3(sum6, sum7, sum8)),
        dot(instancingStream1.xyz, float3(sum6, sum7, sum8)), dot(instancingStream2.xyz, float3(sum6, sum7, sum8))));
    output.texcoord4 = float3(dotProduct, dotProduct1, dotProduct2);
    output.texcoord5 = float4(condition ? product4 * g_localFogForwardParams.w + g_localFogForwardParams.xyz
        : product4, condition ? sum12 * g_localFogForwardParams.w : sum12);
    output.texcoord8 = g_meshParticlesInstancingStream[value].mulColor;
    output.texcoord9 = g_meshParticlesInstancingStream[value].lightingParams;

    float sum14, blended1, sum15;
    float4 product5;

    if ((ParticleQuality == 3 || ParticleQuality == 4) && ShGridQuality != 3)
    {
        sum14 = dotProduct * g_shGridSize.z - g_shGridSize.x;
        sum15 = dotProduct2 * g_shGridSize.w - g_shGridSize.y;
        product5 = 1.0 / fxo_size_g_shGrid3D(0u).z * float4(0.5, 1.5, 2.5, 6.5);

        float4 shGrid3DSample = g_shGrid3D.SampleLevel(g_SH3DSml_shared, float3(sum14, sum15, product5.w), 0.0);
        bool condition1 = sum15 < 0.0 || sum14 < 0.0;
        bool condition2 = 1.0 < sum14;
        bool condition3 = 1.0 < sum15;

        blended1 = lerp(saturate((dotProduct1 - shGrid3DSample.w) * g_shGridFade), 1.0, condition3 || condition2
            || condition1 ? 1.0 : 0.0);
    }

    if (ParticleQuality == 4)
    {
        bool condition4 = 0.0 < g_asmParams.x;
        float value4;

        if (condition4)
        {
            float3 transformed1 = mul(float4(float3(dotProduct, dotProduct1, dotProduct2), 1.0),
                g_asmDistantIndexTexMat).xyz;
            float4 asmDistantIndexTextureSample = tex2Dlod(g_asmDistantIndexSampler, float4(transformed1.xy, 0.0, 0.0));
            float2 sum16 = floor(abs(asmDistantIndexTextureSample.w)) * g_asmParams.xy * transformed1.xy
                + asmDistantIndexTextureSample.xy;
            float sum17 = transformed1.z + asmDistantIndexTextureSample.z;
            float4 factor1 = saturate(g_asmParams.xyxy * float4(-0.6, -0.6, 0.6, 0.0) + sum16.xyxy);
            float asmDepthAtlasTextureSample = g_asmDepthAtlasTexture.SampleCmpLevelZero(SS_ASMDEPTHATLASSAMPLERLINEAR_shared, factor1.xy, sum17);
            float asmDepthAtlasTextureSample1 = g_asmDepthAtlasTexture.SampleCmpLevelZero(SS_ASMDEPTHATLASSAMPLERLINEAR_shared, factor1.zw, sum17);

            value4 = (g_asmDepthAtlasTexture.SampleCmpLevelZero(SS_ASMDEPTHATLASSAMPLERLINEAR_shared,
                saturate(g_asmParams.xy * float2(0.0, 0.6) + sum16), sum17)
                + (asmDepthAtlasTextureSample1 + asmDepthAtlasTextureSample)) * 0.33333334;
        }
        else
        {
            value4 = 0.0;
        }

        output.texcoord7 = condition4 ? value4 : 1.0;
    }
    else
    {
        output.texcoord7 = 1.0;
    }

    if (ParticleQuality == 5 || ParticleQuality == 0 || ParticleQuality == 1 || ParticleQuality == 2
        || ShGridQuality == 3)
    {
        output.texcoord10 = g_sh9[0];
    }
    else
    {
        output.texcoord10 = lerp(g_shGrid3D.SampleLevel(g_SH3DSml_shared, float3(sum14, sum15, product5.x), 0.0),
            g_sh9[0], blended1);
        output.texcoord11 = lerp(g_shGrid3D.SampleLevel(g_SH3DSml_shared, float3(sum14, sum15, product5.y), 0.0),
            g_sh9[1], blended1);
    }

    if (ParticleQuality == 5 || ParticleQuality == 0 || ParticleQuality == 1 || ParticleQuality == 2
        || ShGridQuality == 3)
    {
        output.texcoord11 = g_sh9[1];
        output.texcoord12 = g_sh9[2];
    }
    else
    {
        output.texcoord12 = lerp(g_shGrid3D.SampleLevel(g_SH3DSml_shared, float3(sum14, sum15, product5.z), 0.0),
            g_sh9[2], blended1);
    }

    return output;
}

technique ColorTransparent < int renderType = 0; int channelType = 1; bool skinned = false; bool instanced = false; bool dualUV = false; >
{
    pass Main
    {
        RenderState = RenderState
        {
            BlendEnable = (g_particleTransparencyMode == 0) ? true : false;
            SrcBlend = (g_offscreenMode == 1) ? ONE : SRC_ALPHA;
            DestBlend = INV_SRC_ALPHA;
            BlendOp = ADD;
            SrcBlendAlpha = (g_offscreenMode == 1) ? INV_DEST_ALPHA : ONE;
            DestBlendAlpha = ONE;
            BlendOpAlpha = ADD;
            DepthAccess = (g_meshParticlesZWriteEnable) ? READ_WRITE : READ;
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
        VertexShader = compile vs_4_0 fxo_entry0(g_particleQuality, g_shGridQuality);
        PixelShader = compile ps_4_0 fxo_entry1(alphaTestEnable, g_shGridQuality);
    }
}

technique ColorTransparentInstanced < int renderType = 0; int channelType = 1; bool skinned = false; bool instanced = true; bool dualUV = false; >
{
    pass Main
    {
        RenderState = RenderState
        {
            BlendEnable = (g_particleTransparencyMode == 0) ? true : false;
            SrcBlend = (g_offscreenMode == 1) ? ONE : SRC_ALPHA;
            DestBlend = INV_SRC_ALPHA;
            BlendOp = ADD;
            SrcBlendAlpha = (g_offscreenMode == 1) ? INV_DEST_ALPHA : ONE;
            DestBlendAlpha = ONE;
            BlendOpAlpha = ADD;
            DepthAccess = (g_meshParticlesZWriteEnable) ? READ_WRITE : READ;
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
        VertexShader = compile vs_4_0 fxo_entry2(g_particleQuality, g_shGridQuality);
        PixelShader = compile ps_4_0 fxo_entry1(alphaTestEnable, g_shGridQuality);
    }
}

