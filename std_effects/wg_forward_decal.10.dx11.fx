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
bool dynamicObject < bool exposed = true; string name = "Dynamic Object"; string desc = "Whether this material should be treated as part of a dynamic object or not"; string groupName = "Material Settings.Params"; >;
bool applyOverlay < string name = "Apply overlay material"; string groupName = "Material Settings.Params"; >;
float4x4 g_world : World;
float4x4 g_prevWorld : PrevWorld;
float4x4 g_instancingStream[16] : InstancingStream;
float g_edgeDrawerData < bool exposedRuntime = true; >;
int alphaReference < bool exposed = true; string name = "Reference Value"; string desc = "The alpha value cut-off value"; string groupName = "Material Settings.Alpha Test"; float4 range = {0, 255, 1, 0}; >;
float4 g_albedoConversions < bool exposed = true; string name = "Albedo conversion params"; string desc = "To convert albedo"; string groupName = "Material Settings.Conversion Params"; float4 range = {0, 10, 0.001, 3}; > = float4(0.05, 0.95, 0.7, 0.3);
float4 g_glossConversions < bool exposed = true; string name = "Gloss conversion params"; string desc = "To convert gloss"; string groupName = "Material Settings.Conversion Params"; float4 range = {0, 10, 0.001, 3}; > = float4(0.05, 0.75, 0.5, 2.0);
float4 g_metallicConversions < bool exposed = true; string name = "Metallic conversion params"; string desc = "To convert metallic"; string groupName = "Material Settings.Conversion Params"; float4 range = {0, 10, 0.001, 3}; > = float4(0.02, 0.6, 2.0, 1.5);
float4 g_emissionParams;
uint g_receiverId;
float4 g_atlasSize;
float4x4 worldSticker;
float4 g_uv;
float alpha;
float4 g_letter0;
float4 g_letter1;
float4 g_letter2;
float4 g_letter3;
float4 g_letter4;
float4 g_lettersBounds12;
float4 g_lettersBounds34;
float4 g_lettersBounds5;
float3 g_lettersYBounds;
float2 g_shadedLettersBounds;
float4 g_stickerColor;
float2 g_stickerLuminance;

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
selection int g_edgeDrawerMode < bool exposedRuntime = true; > = 0 : [0, 1, 2, 4];
selection bool g_stencilUsageTerrain = true : [true, false];
selection bool g_useBias < bool exposed = true; > = false : [true, false];
selection bool g_isMirrored = false : [true, false];
selection bool g_isParallaxEnabled = true : [true, false];
selection bool g_tankClanEmblem = false : [true, false];
selection int g_lettersCount = 0 : [0, 1, 2, 3, 4, 5];
selection bool g_maskEnabled = false : [true, false];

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
shared Texture2D<uint4> g_decalsBuffer3 : DecalsBuffer3;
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
Texture2D diffuseMap < bool exposed = true; string name = "Albedo Map"; string desc = "The albedo map for the material"; string groupName = "Texture Maps"; string fileFilter = "*_AM.png;*_AM.tga;*_AM.dds;*_BAM.dds"; >;
Texture2D g_atlasMap0;
Texture2D g_atlasMap1;
Texture2D g_atlasMap2;
Texture2D g_emissionTexture;
Texture2D g_backbufferDepth;
Texture2D g_fontMap;
Texture2D g_fontMask;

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
sampler g_atlasMap0SmlSampler = sampler_state
{
    Texture = g_atlasMap0;
    SamplerState = SamplerState {
        AddressU = BORDER;
        AddressV = BORDER;
        AddressW = BORDER;
        MinFilter = g_minMagFilter;
        MagFilter = LINEAR;
        MipFilter = g_mipFilter;
        MaxAnisotropy = g_maxAnisotropy;
        MipLODBias = 0.0;
        BorderColor = 0;
    };
};

sampler g_atlasMap1SmlSampler = sampler_state
{
    Texture = g_atlasMap1;
    SamplerState = SamplerState {
        AddressU = BORDER;
        AddressV = BORDER;
        AddressW = BORDER;
        MinFilter = g_minMagFilter;
        MagFilter = LINEAR;
        MipFilter = g_mipFilter;
        MaxAnisotropy = g_maxAnisotropy;
        MipLODBias = 0.0;
        BorderColor = 0;
    };
};

sampler g_atlasMap2SmlSampler = sampler_state
{
    Texture = g_atlasMap2;
    SamplerState = SamplerState {
        AddressU = BORDER;
        AddressV = BORDER;
        AddressW = BORDER;
        MinFilter = g_minMagFilter;
        MagFilter = LINEAR;
        MipFilter = g_mipFilter;
        MaxAnisotropy = g_maxAnisotropy;
        MipLODBias = 0.0;
        BorderColor = 0;
    };
};

sampler g_emissionTextureSampler = sampler_state
{
    Texture = g_emissionTexture;
    SamplerState = SamplerState {
        AddressU = (texAddressMode == 1) ? WRAP : (texAddressMode == 2) ? MIRROR : CLAMP;
        AddressV = (texAddressMode == 1) ? WRAP : (texAddressMode == 2) ? MIRROR : CLAMP;
        AddressW = (texAddressMode == 1) ? WRAP : (texAddressMode == 2) ? MIRROR : CLAMP;
        MinFilter = LINEAR;
        MagFilter = LINEAR;
        MipFilter = LINEAR;
        MaxAnisotropy = 1;
        MipLODBias = 0.0;
    };
};

sampler g_fontMapSmlSampler = sampler_state
{
    Texture = g_fontMap;
    SamplerState = SamplerState {
        AddressU = BORDER;
        AddressV = BORDER;
        AddressW = BORDER;
        MinFilter = g_minMagFilter;
        MagFilter = LINEAR;
        MipFilter = g_mipFilter;
        MaxAnisotropy = g_maxAnisotropy;
        MipLODBias = 0.0;
        BorderColor = 0;
    };
};

sampler g_fontMaskSmlSampler = sampler_state
{
    Texture = g_fontMask;
    SamplerState = SamplerState {
        AddressU = BORDER;
        AddressV = BORDER;
        AddressW = BORDER;
        MinFilter = g_minMagFilter;
        MagFilter = LINEAR;
        MipFilter = g_mipFilter;
        MaxAnisotropy = g_maxAnisotropy;
        MipLODBias = 0.0;
        BorderColor = 0;
    };
};

struct VS_OUTPUT
{
    float4 sv_position0 : SV_Position0;
    float2 texcoord0 : TEXCOORD0;
};

struct PS_OUTPUT
{
    float4 sv_target0 : SV_Target0;
    float4 sv_target1 : SV_Target1;
    float4 sv_target2 : SV_Target2;
    float4 sv_target4 : SV_Target4;
};

struct VS_OUTPUT_1
{
    float4 sv_position0 : SV_Position0;
    float4 texcoord0 : TEXCOORD0;
    float3 texcoord1 : TEXCOORD1;
    float4 texcoord2 : TEXCOORD2;
    float3 texcoord3 : TEXCOORD3;
};

struct PS_OUTPUT_1
{
    float4 sv_target0 : SV_Target0;
};

struct PS_OUTPUT_2
{
    uint sv_target3 : SV_Target3;
};

struct VS_INPUT
{
    float4 position0 : POSITION0;
    float2 texcoord0 : TEXCOORD0;
};

struct VS_INPUT_1
{
    float4 position0 : POSITION0;
    uint normal0 : NORMAL0;
    float2 texcoord0 : TEXCOORD0;
    float4 color0 : COLOR0;
};

VS_OUTPUT fxo_entry0(VS_INPUT input)
{
    VS_OUTPUT output;

    output.sv_position0 = float4(input.position0.xy, 0.0, 1.0);
    output.texcoord0 = input.texcoord0;

    return output;
}

PS_OUTPUT fxo_entry1(VS_OUTPUT input)
{
    PS_OUTPUT output;
    float2 product = saturate(input.texcoord0) * g_DRRParams.xy;
    float4 decalsBufferDepthSample = g_decalsBufferDepth.Sample(SS_FILTER_POINT_ADDRESS_CLAMP_shared, product);
    float4 backbufferDepthSample = g_backbufferDepth.Sample(SS_FILTER_POINT_ADDRESS_CLAMP_shared, product);
    float4 decalsBuffer0Sample = g_decalsBuffer0.Sample(SS_FILTER_POINT_ADDRESS_CLAMP_shared, product);
    float4 decalsBuffer1Sample = g_decalsBuffer1.Sample(SS_FILTER_POINT_ADDRESS_CLAMP_shared, product);
    float4 decalsBuffer2Sample = g_decalsBuffer2.Sample(SS_FILTER_POINT_ADDRESS_CLAMP_shared, product);
    float decalsBuffer2W;
    float2 decalsBuffer0Xy;
    float4 decalsBuffer1Xyzw, decalsBuffer2Xyzw;

    if (decalsBufferDepthSample.x >= backbufferDepthSample.x
        && g_decalsBuffer3.Load(int3(int2(product * g_screen.xy), 0)).x == 65535u)
    {
        decalsBuffer0Xy = decalsBuffer0Sample.xy;
        decalsBuffer1Xyzw = decalsBuffer1Sample;
        decalsBuffer2Xyzw = decalsBuffer2Sample;
        decalsBuffer2W = decalsBuffer2Sample.w;
    }
    else
    {
        decalsBuffer0Xy = 0.0;
        decalsBuffer1Xyzw = 0.0;
        decalsBuffer2Xyzw = 0.0;
        decalsBuffer2W = 0.0;
    }

    output.sv_target0 = float4(decalsBuffer0Xy, 0.0, decalsBuffer2W);
    output.sv_target1 = decalsBuffer1Xyzw;
    output.sv_target2 = decalsBuffer2Xyzw;
    output.sv_target4 = 0.0;

    return output;
}

VS_OUTPUT_1 fxo_entry2(VS_INPUT_1 input, uniform bool IsMirrored)
{
    VS_OUTPUT_1 output;
    float value = float(input.normal0 >> 8u & 255u);
    float value1 = float(input.normal0 >> 16u & 255u);
    float3 direction = normalize(mul(float3(float(input.normal0 & 255u) * 0.007874016 - 1.0, value * 0.007874016 - 1.0,
        value1 * 0.007874016 - 1.0), (float3x3)worldSticker));
    float4 sum = input.position0.w * worldSticker[3] + mul(input.position0.xyz, (float3x4)worldSticker);
    float3 sum1 = g_cameraPos.xyz - sum.xyz;
    float dotProduct = dot(sum1, direction);
    float value2 = min(dot(sum1, sum1), 144.0);
    float3 sum2 = (g_decalsBufferEnable ? value2 * 0.00034722223 + dotProduct * 0.14400001 / value2 : value2
        * 0.00034722223) * normalize(sum1) + sum.xyz;
    float4 factor = saturate((sum2.xzxz - g_fogParams.m_innerBB) * g_fogParams.m_outerBB);
    float2 value3 = max(factor.yw, factor.xz);
    float value4 = 0.0 != g_fogParams.m_colorEdgeFog.w ? max(value3.y, value3.x)
        * saturate((g_fogParams.m_scatterStartEnabled.z - sum2.y * 0.001) * g_fogParams.m_scatterStartEnabled.w) : 0.0;
    float3 sum4 = sum2 - g_cameraPos.xyz;
    float dotProduct1 = dot(sum4, sum4);
    float product = (0.001 < abs(sum4.y) ? sum4.y : 0.001) * g_fogParams.m_densityHeightFalloffDistance.y;
    float ratio = (1.0 - exp2(-product)) * g_fogParamsView.x / product;
    float value5 = rsqrt(dotProduct1);
    float blended = lerp(1.0
        - min(exp2(-(max(dotProduct1 * value5 - g_fogParams.m_densityHeightFalloffDistance.z, 0.0) * ratio)), 1.0),
        1.0, value4);
    float sum5 = 1.0 - blended * g_fogParams.m_scatterStartEnabled.y;
    float3 product1 = blended * g_fogParams.m_colorEdgeFog.xyz * g_fogParams.m_scatterStartEnabled.y;
    bool condition = 0.0 != g_localFogForwardEnable.x;

    output.sv_position0 = sum.w * g_jitteredViewProjMat[3] + mul(sum2, (float3x4)g_jitteredViewProjMat);
    output.texcoord1 = direction;
    output.texcoord2 = float4(condition ? product1 * g_localFogForwardParams.w + g_localFogForwardParams.xyz
        : product1, condition ? sum5 * g_localFogForwardParams.w : sum5);
    output.texcoord3 = sum2;

    float2 sum3;

    if (IsMirrored)
    {
        sum3 = input.texcoord0 * float2(-1.0, 1.0) + float2(1.0, 0.0);
    }
    else
    {
        sum3 = input.texcoord0;
    }

    output.texcoord0.xy = sum3 * g_uv.xy + g_uv.zw;

    if (IsMirrored)
    {
        output.texcoord0.zw = sum3;
    }
    else
    {
        output.texcoord0.zw = input.texcoord0;
    }

    return output;
}

PS_OUTPUT fxo_entry3(VS_OUTPUT_1 input, uniform bool TankClanEmblem)
{
    PS_OUTPUT output;
    float4 atlasMap0Sample = tex2D(g_atlasMap0SmlSampler, input.texcoord0.xy);
    float4 emissionTextureSample = tex2D(g_emissionTextureSampler, input.texcoord0.zw);

    output.sv_target1 = float4(0.5, 0.5, 0.5, 0.0);

    float atlasMap0W;

    if (TankClanEmblem)
    {
        float factor = saturate((atlasMap0Sample.w - 0.1) * 1.1111112);

        atlasMap0W = factor * factor * (3.0 - factor * 2.0);
    }
    else
    {
        atlasMap0W = atlasMap0Sample.w;
    }

    float product = atlasMap0W * alpha;

    output.sv_target0 = float4(0.2, 0.15, 0.0, product);
    output.sv_target2 = float4(atlasMap0Sample.xyz, product);
    output.sv_target4 = float4(min(emissionTextureSample.xyz * g_emissionParams.x, 5.0) * 0.2,
        g_emissionParams.z < 0.0001 ? product : emissionTextureSample.w);

    return output;
}

PS_OUTPUT fxo_entry4(VS_OUTPUT_1 input, uniform bool TankClanEmblem)
{
    PS_OUTPUT output;

    if (g_decalsBuffer3.Load(int3(int2(input.sv_position0.xy), 0)).x != g_receiverId)
    {
        discard;
    }

    float4 atlasMap0Sample = tex2D(g_atlasMap0SmlSampler, input.texcoord0.xy);
    float4 emissionTextureSample = tex2D(g_emissionTextureSampler, input.texcoord0.zw);

    output.sv_target1 = float4(0.5, 0.5, 0.5, 0.0);

    float atlasMap0W;

    if (TankClanEmblem)
    {
        float factor = saturate((atlasMap0Sample.w - 0.1) * 1.1111112);

        atlasMap0W = factor * factor * (3.0 - factor * 2.0);
    }
    else
    {
        atlasMap0W = atlasMap0Sample.w;
    }

    float product = atlasMap0W * alpha;

    output.sv_target0 = float4(0.2, 0.15, 0.0, product);
    output.sv_target2 = float4(atlasMap0Sample.xyz, product);
    output.sv_target4 = float4(min(emissionTextureSample.xyz * g_emissionParams.x, 5.0) * 0.2,
        g_emissionParams.z < 0.0001 ? product : emissionTextureSample.w);

    return output;
}

PS_OUTPUT fxo_entry5(VS_OUTPUT_1 input, uniform int LettersCount, uniform bool MaskEnabled)
{
    PS_OUTPUT output;

    output.sv_target0.xyz = float3(0.2, 0.15, 0.0);
    output.sv_target1 = float4(0.5, 0.5, 0.5, 0.0);
    output.sv_target4.xyz = 0.0;

    float ratio, value4, product1, product;
    float2 product2, product3;

    if (LettersCount != 0)
    {
        bool condition = g_lettersYBounds.x < input.texcoord0.y;
        bool condition1 = input.texcoord0.y < g_lettersYBounds.y;
        float value = condition1 && condition && input.texcoord0.x < g_lettersBounds12.y
            && g_lettersBounds12.x < input.texcoord0.x ? 1.0 : 0.0;

        ratio = (input.texcoord0.y - g_lettersYBounds.x) / (g_lettersYBounds.y - g_lettersYBounds.x);
        product = value * lerp(g_letter0.x, g_letter0.z, (input.texcoord0.x - g_lettersBounds12.x)
            / (g_lettersBounds12.y - g_lettersBounds12.x));
        product1 = value * lerp(g_letter0.y, g_letter0.w, ratio);
        product2 = value * (g_letter0.zw - g_letter0.xy);

        if (LettersCount >= 2)
        {
            float value1 = condition1 && condition && input.texcoord0.x < g_lettersBounds12.w
                && g_lettersBounds12.z < input.texcoord0.x ? 1.0 : 0.0;

            product += value1 * lerp(g_letter1.x, g_letter1.z, (input.texcoord0.x - g_lettersBounds12.z)
                / (g_lettersBounds12.w - g_lettersBounds12.z));
            product1 += value1 * lerp(g_letter1.y, g_letter1.w, ratio);
            product2 += value1 * (g_letter1.zw - g_letter1.xy);

            if (LettersCount >= 3)
            {
                float value2 = condition1 && condition && input.texcoord0.x < g_lettersBounds34.y
                    && g_lettersBounds34.x < input.texcoord0.x ? 1.0 : 0.0;

                product += lerp(g_letter2.x, g_letter2.z, (input.texcoord0.x - g_lettersBounds34.x)
                    / (g_lettersBounds34.y - g_lettersBounds34.x)) * value2;
                product1 += lerp(g_letter2.y, g_letter2.w, ratio) * value2;
                product2 += (g_letter2.zw - g_letter2.xy) * value2;

                if (LettersCount >= 4)
                {
                    float value3 = condition1 && condition && g_lettersBounds34.z < input.texcoord0.x
                        && input.texcoord0.x < g_lettersBounds34.w ? 1.0 : 0.0;

                    product += lerp(g_letter3.x, g_letter3.z, (input.texcoord0.x - g_lettersBounds34.z)
                        / (g_lettersBounds34.w - g_lettersBounds34.z)) * value3;
                    product1 += lerp(g_letter3.y, g_letter3.w, ratio) * value3;
                    product2 += (g_letter3.zw - g_letter3.xy) * value3;

                    if (LettersCount == 5)
                    {
                        value4 = condition1 && condition && input.texcoord0.x < g_lettersBounds5.y
                            && g_lettersBounds5.x < input.texcoord0.x ? 1.0 : 0.0;
                        product2 += (g_letter4.zw - g_letter4.xy) * value4;
                    }
                }
            }
        }

        product3 = product2 * ddx(input.texcoord0.xy);
    }
    else
    {
        product = 0.0;
    }

    if (LettersCount == 5)
    {
        product += lerp(g_letter4.x, g_letter4.z, (input.texcoord0.x - g_lettersBounds5.x)
            / (g_lettersBounds5.y - g_lettersBounds5.x)) * value4;
    }
    else if (LettersCount == 0)
    {
        product1 = 0.0;
    }

    float2 value5;

    if (LettersCount == 5)
    {
        product1 += lerp(g_letter4.y, g_letter4.w, ratio) * value4;
    }
    else if (LettersCount == 0)
    {
        value5 = 0.0;
    }

    float value6;

    if (LettersCount != 0)
    {
        value5 = product2 * ddy(input.texcoord0.xy);
    }
    else
    {
        value6 = 0.0;
    }

    float value7;

    if (LettersCount != 0)
    {
        value6 = product3.y;
    }
    else
    {
        value7 = 0.0;
    }

    if (LettersCount != 0)
    {
        value7 = product3.x * g_lettersYBounds.z;
    }

    float4 fontMapSample = tex2Dgrad(g_fontMapSmlSampler, float2(product, product1), float2(value7, value6), value5);
    float product4 = fontMapSample.w * alpha;
    float value8 = input.texcoord0.x < g_shadedLettersBounds.y && g_shadedLettersBounds.x < input.texcoord0.x
        ? product4 * 0.2580645 : product4;

    output.sv_target2.xyz = fontMapSample.xyz;

    float product5;

    if (MaskEnabled)
    {
        product5 = value8 * tex2D(g_fontMaskSmlSampler, input.texcoord0.xy).x;
        output.sv_target0.w = product5;
    }
    else
    {
        output.sv_target0.w = value8;
        output.sv_target2.w = value8;
    }

    if (MaskEnabled)
    {
        output.sv_target2.w = product5;
        output.sv_target4.w = product5;
    }
    else
    {
        output.sv_target4.w = value8;
    }

    return output;
}

PS_OUTPUT fxo_entry6(VS_OUTPUT_1 input, uniform int LettersCount, uniform bool MaskEnabled)
{
    PS_OUTPUT output;

    if (g_decalsBuffer3.Load(int3(int2(input.sv_position0.xy), 0)).x != g_receiverId)
    {
        discard;
    }

    output.sv_target0.xyz = float3(0.2, 0.15, 0.0);
    output.sv_target1 = float4(0.5, 0.5, 0.5, 0.0);
    output.sv_target4.xyz = 0.0;

    float ratio, value4, product, product1;
    float2 product2, product3;

    if (LettersCount != 0)
    {
        ratio = (input.texcoord0.y - g_lettersYBounds.x) / (g_lettersYBounds.y - g_lettersYBounds.x);

        bool condition = g_lettersYBounds.x < input.texcoord0.y;
        bool condition1 = input.texcoord0.y < g_lettersYBounds.y;
        float value = condition1 && condition && input.texcoord0.x < g_lettersBounds12.y
            && g_lettersBounds12.x < input.texcoord0.x ? 1.0 : 0.0;

        product = value * lerp(g_letter0.x, g_letter0.z, (input.texcoord0.x - g_lettersBounds12.x)
            / (g_lettersBounds12.y - g_lettersBounds12.x));
        product1 = value * lerp(g_letter0.y, g_letter0.w, ratio);
        product2 = value * (g_letter0.zw - g_letter0.xy);

        if (LettersCount >= 2)
        {
            float value1 = g_lettersBounds12.z < input.texcoord0.x && input.texcoord0.x < g_lettersBounds12.w
                && condition && condition1 ? 1.0 : 0.0;

            product += value1 * lerp(g_letter1.x, g_letter1.z, (input.texcoord0.x - g_lettersBounds12.z)
                / (g_lettersBounds12.w - g_lettersBounds12.z));
            product1 += value1 * lerp(g_letter1.y, g_letter1.w, ratio);
            product2 += value1 * (g_letter1.zw - g_letter1.xy);

            if (LettersCount >= 3)
            {
                float value2 = condition1 && condition && input.texcoord0.x < g_lettersBounds34.y
                    && g_lettersBounds34.x < input.texcoord0.x ? 1.0 : 0.0;

                product += lerp(g_letter2.x, g_letter2.z, (input.texcoord0.x - g_lettersBounds34.x)
                    / (g_lettersBounds34.y - g_lettersBounds34.x)) * value2;
                product1 += lerp(g_letter2.y, g_letter2.w, ratio) * value2;
                product2 += (g_letter2.zw - g_letter2.xy) * value2;

                if (LettersCount >= 4)
                {
                    float value3 = condition1 && condition && g_lettersBounds34.z < input.texcoord0.x
                        && input.texcoord0.x < g_lettersBounds34.w ? 1.0 : 0.0;

                    product += lerp(g_letter3.x, g_letter3.z, (input.texcoord0.x - g_lettersBounds34.z)
                        / (g_lettersBounds34.w - g_lettersBounds34.z)) * value3;
                    product1 += lerp(g_letter3.y, g_letter3.w, ratio) * value3;
                    product2 += (g_letter3.zw - g_letter3.xy) * value3;

                    if (LettersCount == 5)
                    {
                        value4 = condition1 && condition && input.texcoord0.x < g_lettersBounds5.y
                            && g_lettersBounds5.x < input.texcoord0.x ? 1.0 : 0.0;
                        product2 += (g_letter4.zw - g_letter4.xy) * value4;
                    }
                }
            }
        }

        product3 = product2 * ddx(input.texcoord0.xy);
    }
    else
    {
        product = 0.0;
    }

    if (LettersCount == 5)
    {
        product += lerp(g_letter4.x, g_letter4.z, (input.texcoord0.x - g_lettersBounds5.x)
            / (g_lettersBounds5.y - g_lettersBounds5.x)) * value4;
    }
    else if (LettersCount == 0)
    {
        product1 = 0.0;
    }

    float value5;

    if (LettersCount == 5)
    {
        product1 += lerp(g_letter4.y, g_letter4.w, ratio) * value4;
    }
    else if (LettersCount == 0)
    {
        value5 = 0.0;
    }

    float value6;

    if (LettersCount != 0)
    {
        value5 = product3.y;
    }
    else
    {
        value6 = 0.0;
    }

    float2 value7;

    if (LettersCount != 0)
    {
        value6 = product3.x * g_lettersYBounds.z;
    }
    else
    {
        value7 = 0.0;
    }

    if (LettersCount != 0)
    {
        value7 = product2 * ddy(input.texcoord0.xy);
    }

    float4 fontMapSample = tex2Dgrad(g_fontMapSmlSampler, float2(product, product1), float2(value6, value5), value7);
    float product4 = fontMapSample.w * alpha;
    float value8 = input.texcoord0.x < g_shadedLettersBounds.y && g_shadedLettersBounds.x < input.texcoord0.x
        ? product4 * 0.2580645 : product4;

    output.sv_target2.xyz = fontMapSample.xyz;

    float product5;

    if (MaskEnabled)
    {
        product5 = value8 * tex2D(g_fontMaskSmlSampler, input.texcoord0.xy).x;
        output.sv_target0.w = product5;
    }
    else
    {
        output.sv_target0.w = value8;
        output.sv_target2.w = value8;
    }

    if (MaskEnabled)
    {
        output.sv_target2.w = product5;
        output.sv_target4.w = product5;
    }
    else
    {
        output.sv_target4.w = value8;
    }

    return output;
}

PS_OUTPUT fxo_entry7(VS_OUTPUT_1 input, uniform bool IsParallaxEnabled)
{
    PS_OUTPUT output;
    float3 gradientX = ddx(input.texcoord3);
    float3 gradientY = ddy(input.texcoord3);
    float2 gradientX1 = ddx(input.texcoord0.zw);
    float2 gradientY1 = ddy(input.texcoord0.zw);
    float3 sum = gradientX * gradientY.yzx - gradientX.yzx * gradientY;
    float dotProduct = dot(sum.yzx, sum.yzx);
    float3 product = gradientY * sum.zxy;
    float3 product1 = sum * gradientX;
    float2 ratio = (product.yz - sum.zx * gradientY.zx) / dotProduct;
    float ratio2 = (product.x - gradientY.y * sum.y) / dotProduct;
    float2 ratio1 = (product1.xz - gradientX.zy * sum.yx) / dotProduct;
    float ratio3 = (product1.y - sum.z * gradientX.x) / dotProduct;
    float dotProduct1 = dot(float2(ratio.x, ratio1.y), float2(gradientX1.x, gradientY1.x));
    float dotProduct2 = dot(float2(ratio.y, ratio1.x), float2(gradientX1.x, gradientY1.x));
    float dotProduct3 = dot(float2(ratio2, ratio3), float2(gradientX1.x, gradientY1.x));
    float dotProduct4 = dot(float2(ratio.x, ratio1.y), float2(gradientX1.y, gradientY1.y));
    float dotProduct5 = dot(float2(ratio.y, ratio1.x), float2(gradientX1.y, gradientY1.y));
    float dotProduct6 = dot(float2(ratio2, ratio3), float2(gradientX1.y, gradientY1.y));
    float value = max(length(float3(dotProduct4, dotProduct5, dotProduct6)),
        length(float3(dotProduct1, dotProduct2, dotProduct3)));
    float ratio4 = dotProduct1 / value;
    float ratio5 = dotProduct2 / value;
    float ratio6 = dotProduct3 / value;
    float ratio7 = -dotProduct4 / value;
    float ratio8 = -dotProduct5 / value;
    float ratio9 = -dotProduct6 / value;

    output.sv_target4.xyz = 0.0;

    bool condition9, condition8;
    float sum6, sum5;
    float2 sum10;

    if (IsParallaxEnabled)
    {
        float3 direction = normalize(g_cameraPos.xyz - input.texcoord3);
        float3 direction1 = normalize(float3(dot(float3(ratio4, ratio5, ratio6), direction),
            dot(float3(ratio7, ratio8, ratio9), direction), dot(input.texcoord1, direction)));
        float ratio10 = 1.0 / trunc(9.0 - direction1.z * 6.0);
        float2 ratio11 = 0.032 / g_uv.xy;
        float ratio12 = ratio10 * (-direction1.x * ratio11.x) / direction1.z;
        float ratio13 = ratio10 * (-(-direction1.y) * ratio11.y) / direction1.z;
        float4 atlasMap2Sample = tex2Dgrad(g_atlasMap2SmlSampler, frac(input.texcoord0.zw) * g_uv.xy + g_uv.zw,
            float2(0.0, 0.0), float2(0.0, 0.0));
        bool condition = atlasMap2Sample.w < 1.0;
        float sum2, atlasMap2W, value1, sum1;

        if (condition)
        {
            sum1 = ratio12 + input.texcoord0.z;
            sum2 = ratio13 + input.texcoord0.w;
            atlasMap2W = tex2Dgrad(g_atlasMap2SmlSampler,
                float2(frac(sum1) * g_uv.x + g_uv.z, frac(sum2) * g_uv.y + g_uv.w), float2(0.0, 0.0),
                float2(0.0, 0.0)).w;
            value1 = 1.0 - ratio10;
        }
        else
        {
            sum1 = input.texcoord0.z;
            atlasMap2W = atlasMap2Sample.w;
            value1 = 1.0;
            sum2 = input.texcoord0.w;
        }

        bool condition1 = condition && atlasMap2W < value1;

        if (condition1)
        {
            sum1 += ratio12;
            sum2 += ratio13;
            atlasMap2W = tex2Dgrad(g_atlasMap2SmlSampler,
                float2(frac(sum1) * g_uv.x + g_uv.z, frac(sum2) * g_uv.y + g_uv.w), float2(0.0, 0.0),
                float2(0.0, 0.0)).w;
            value1 -= ratio10;
        }

        bool condition2 = condition1 && atlasMap2W < value1;

        if (condition2)
        {
            sum1 += ratio12;
            sum2 += ratio13;
            atlasMap2W = tex2Dgrad(g_atlasMap2SmlSampler,
                float2(frac(sum1) * g_uv.x + g_uv.z, frac(sum2) * g_uv.y + g_uv.w), float2(0.0, 0.0),
                float2(0.0, 0.0)).w;
            value1 -= ratio10;
        }

        bool condition3 = condition2 && atlasMap2W < value1;

        if (condition3)
        {
            sum1 += ratio12;
            sum2 += ratio13;
            atlasMap2W = tex2Dgrad(g_atlasMap2SmlSampler,
                float2(frac(sum1) * g_uv.x + g_uv.z, frac(sum2) * g_uv.y + g_uv.w), float2(0.0, 0.0),
                float2(0.0, 0.0)).w;
            value1 -= ratio10;
        }

        bool condition4 = condition3 && atlasMap2W < value1;

        if (condition4)
        {
            sum1 += ratio12;
            sum2 += ratio13;
            atlasMap2W = tex2Dgrad(g_atlasMap2SmlSampler,
                float2(frac(sum1) * g_uv.x + g_uv.z, frac(sum2) * g_uv.y + g_uv.w), float2(0.0, 0.0),
                float2(0.0, 0.0)).w;
            value1 -= ratio10;
        }

        bool condition5 = condition4 && atlasMap2W < value1;

        if (condition5)
        {
            sum1 += ratio12;
            sum2 += ratio13;
            atlasMap2W = tex2Dgrad(g_atlasMap2SmlSampler,
                float2(frac(sum1) * g_uv.x + g_uv.z, frac(sum2) * g_uv.y + g_uv.w), float2(0.0, 0.0),
                float2(0.0, 0.0)).w;
            value1 -= ratio10;
        }

        bool condition6 = condition5 && atlasMap2W < value1;

        if (condition6)
        {
            sum1 += ratio12;
            sum2 += ratio13;
            atlasMap2W = tex2Dgrad(g_atlasMap2SmlSampler,
                float2(frac(sum1) * g_uv.x + g_uv.z, frac(sum2) * g_uv.y + g_uv.w), float2(0.0, 0.0),
                float2(0.0, 0.0)).w;
            value1 -= ratio10;
        }

        bool condition7 = condition6 && atlasMap2W < value1;

        if (condition7)
        {
            sum1 += ratio12;
            sum2 += ratio13;
            atlasMap2W = tex2Dgrad(g_atlasMap2SmlSampler,
                float2(frac(sum1) * g_uv.x + g_uv.z, frac(sum2) * g_uv.y + g_uv.w), float2(0.0, 0.0),
                float2(0.0, 0.0)).w;
            value1 -= ratio10;
        }

        if (condition7 && atlasMap2W < value1)
        {
            sum1 += ratio12;
            sum2 += ratio13;
            atlasMap2W = tex2Dgrad(g_atlasMap2SmlSampler,
                float2(frac(sum1) * g_uv.x + g_uv.z, frac(sum2) * g_uv.y + g_uv.w), float2(0.0, 0.0),
                float2(0.0, 0.0)).w;
            value1 -= ratio10;
        }

        float value2 = frac(sum2 - ratio13);
        float sum3 = frac(sum1 - ratio12) * g_uv.x + g_uv.z;
        float sum4 = atlasMap2W - value1;
        float ratio14 = sum4 / (sum4
            - (tex2Dgrad(g_atlasMap2SmlSampler, float2(sum3, value2 * g_uv.y + g_uv.w), float2(0.0, 0.0),
            float2(0.0, 0.0)).w - (ratio10 + value1)));

        sum5 = frac(sum1 - ratio14 * ratio12) * g_uv.x + g_uv.z;
        sum6 = frac(sum2 - ratio14 * ratio13) * g_uv.y + g_uv.w;

        float2 sum9 = g_uv.zw + 0.0078;

        condition8 = sum9.x < sum5;
        condition9 = sum9.y < sum6;
        sum10 = g_uv.xy + g_uv.zw - 0.0078;
    }
    else
    {
        sum5 = input.texcoord0.x;
        sum6 = input.texcoord0.y;
    }

    float4 atlasMap0Sample = tex2D(g_atlasMap0SmlSampler, float2(sum5, sum6));
    float2 sum7 = tex2D(g_atlasMap1SmlSampler, float2(sum5, sum6)).yw * 2.0 - 1.0;
    float product2 = ratio8 * sum7.x;
    float product3 = ratio9 * sum7.x;
    float sum8 = sum7.y * ratio4 + ratio7 * sum7.x;
    float3 product4 = sqrt(1.0 - min(dot(sum7.yx, sum7.yx), 1.0)) * input.texcoord1;
    float product5 = atlasMap0Sample.w * alpha;

    output.sv_target0.xyz = float3(tex2D(g_atlasMap2SmlSampler, float2(sum5, sum6)).xy, 0.0);
    output.sv_target1.xyz = normalize(float3(product4.x + sum8, product4.y + (sum7.y * ratio5 + product2), product4.z
        + (sum7.y * ratio6 + product3))) * 0.5 + 0.5;
    output.sv_target2.xyz = atlasMap0Sample.xyz;

    float product6;

    if (IsParallaxEnabled)
    {
        product6 = product5 * (sum6 < sum10.y && condition9 && sum5 < sum10.x && condition8 ? 1.0 : 0.0);
        output.sv_target0.w = product6;
    }
    else
    {
        output.sv_target0.w = product5;
        output.sv_target1.w = product5;
    }

    if (IsParallaxEnabled)
    {
        output.sv_target1.w = product6;
        output.sv_target2.w = product6;
    }
    else
    {
        output.sv_target2.w = product5;
        output.sv_target4.w = product5;
    }

    if (IsParallaxEnabled)
    {
        output.sv_target4.w = product6;
    }

    return output;
}

PS_OUTPUT fxo_entry8(VS_OUTPUT_1 input, uniform bool IsParallaxEnabled)
{
    PS_OUTPUT output;

    if (g_decalsBuffer3.Load(int3(int2(input.sv_position0.xy), 0)).x != g_receiverId)
    {
        discard;
    }

    float3 gradientX = ddx(input.texcoord3);
    float3 gradientY = ddy(input.texcoord3);
    float2 gradientX1 = ddx(input.texcoord0.zw);
    float2 gradientY1 = ddy(input.texcoord0.zw);
    float3 sum = gradientX * gradientY.yzx - gradientX.yzx * gradientY;
    float dotProduct = dot(sum.yzx, sum.yzx);
    float3 product = gradientY * sum.zxy;
    float3 product1 = sum * gradientX;
    float2 ratio = (product.yz - sum.zx * gradientY.zx) / dotProduct;
    float ratio2 = (product.x - gradientY.y * sum.y) / dotProduct;
    float2 ratio1 = (product1.xz - gradientX.zy * sum.yx) / dotProduct;
    float ratio3 = (product1.y - sum.z * gradientX.x) / dotProduct;
    float dotProduct1 = dot(float2(ratio.x, ratio1.y), float2(gradientX1.x, gradientY1.x));
    float dotProduct2 = dot(float2(ratio.y, ratio1.x), float2(gradientX1.x, gradientY1.x));
    float dotProduct3 = dot(float2(ratio2, ratio3), float2(gradientX1.x, gradientY1.x));
    float dotProduct4 = dot(float2(ratio.x, ratio1.y), float2(gradientX1.y, gradientY1.y));
    float dotProduct5 = dot(float2(ratio.y, ratio1.x), float2(gradientX1.y, gradientY1.y));
    float dotProduct6 = dot(float2(ratio2, ratio3), float2(gradientX1.y, gradientY1.y));
    float value = max(length(float3(dotProduct4, dotProduct5, dotProduct6)),
        length(float3(dotProduct1, dotProduct2, dotProduct3)));
    float ratio4 = dotProduct1 / value;
    float ratio5 = dotProduct2 / value;
    float ratio6 = dotProduct3 / value;
    float ratio7 = -dotProduct4 / value;
    float ratio8 = -dotProduct5 / value;
    float ratio9 = -dotProduct6 / value;

    output.sv_target4.xyz = 0.0;

    bool condition9, condition8;
    float sum6, sum5;
    float2 sum10;

    if (IsParallaxEnabled)
    {
        float3 direction = normalize(g_cameraPos.xyz - input.texcoord3);
        float3 direction1 = normalize(float3(dot(float3(ratio4, ratio5, ratio6), direction),
            dot(float3(ratio7, ratio8, ratio9), direction), dot(input.texcoord1, direction)));
        float ratio10 = 1.0 / trunc(9.0 - direction1.z * 6.0);
        float2 ratio11 = 0.032 / g_uv.xy;
        float ratio12 = ratio10 * (-direction1.x * ratio11.x) / direction1.z;
        float ratio13 = ratio10 * (-(-direction1.y) * ratio11.y) / direction1.z;
        float4 atlasMap2Sample = tex2Dgrad(g_atlasMap2SmlSampler, frac(input.texcoord0.zw) * g_uv.xy + g_uv.zw,
            float2(0.0, 0.0), float2(0.0, 0.0));
        bool condition = atlasMap2Sample.w < 1.0;
        float sum2, atlasMap2W, value1, sum1;

        if (condition)
        {
            sum1 = ratio12 + input.texcoord0.z;
            sum2 = ratio13 + input.texcoord0.w;
            atlasMap2W = tex2Dgrad(g_atlasMap2SmlSampler,
                float2(frac(sum1) * g_uv.x + g_uv.z, frac(sum2) * g_uv.y + g_uv.w), float2(0.0, 0.0),
                float2(0.0, 0.0)).w;
            value1 = 1.0 - ratio10;
        }
        else
        {
            sum1 = input.texcoord0.z;
            atlasMap2W = atlasMap2Sample.w;
            value1 = 1.0;
            sum2 = input.texcoord0.w;
        }

        bool condition1 = condition && atlasMap2W < value1;

        if (condition1)
        {
            sum1 += ratio12;
            sum2 += ratio13;
            atlasMap2W = tex2Dgrad(g_atlasMap2SmlSampler,
                float2(frac(sum1) * g_uv.x + g_uv.z, frac(sum2) * g_uv.y + g_uv.w), float2(0.0, 0.0),
                float2(0.0, 0.0)).w;
            value1 -= ratio10;
        }

        bool condition2 = condition1 && atlasMap2W < value1;

        if (condition2)
        {
            sum1 += ratio12;
            sum2 += ratio13;
            atlasMap2W = tex2Dgrad(g_atlasMap2SmlSampler,
                float2(frac(sum1) * g_uv.x + g_uv.z, frac(sum2) * g_uv.y + g_uv.w), float2(0.0, 0.0),
                float2(0.0, 0.0)).w;
            value1 -= ratio10;
        }

        bool condition3 = condition2 && atlasMap2W < value1;

        if (condition3)
        {
            sum1 += ratio12;
            sum2 += ratio13;
            atlasMap2W = tex2Dgrad(g_atlasMap2SmlSampler,
                float2(frac(sum1) * g_uv.x + g_uv.z, frac(sum2) * g_uv.y + g_uv.w), float2(0.0, 0.0),
                float2(0.0, 0.0)).w;
            value1 -= ratio10;
        }

        bool condition4 = condition3 && atlasMap2W < value1;

        if (condition4)
        {
            sum1 += ratio12;
            sum2 += ratio13;
            atlasMap2W = tex2Dgrad(g_atlasMap2SmlSampler,
                float2(frac(sum1) * g_uv.x + g_uv.z, frac(sum2) * g_uv.y + g_uv.w), float2(0.0, 0.0),
                float2(0.0, 0.0)).w;
            value1 -= ratio10;
        }

        bool condition5 = condition4 && atlasMap2W < value1;

        if (condition5)
        {
            sum1 += ratio12;
            sum2 += ratio13;
            atlasMap2W = tex2Dgrad(g_atlasMap2SmlSampler,
                float2(frac(sum1) * g_uv.x + g_uv.z, frac(sum2) * g_uv.y + g_uv.w), float2(0.0, 0.0),
                float2(0.0, 0.0)).w;
            value1 -= ratio10;
        }

        bool condition6 = condition5 && atlasMap2W < value1;

        if (condition6)
        {
            sum1 += ratio12;
            sum2 += ratio13;
            atlasMap2W = tex2Dgrad(g_atlasMap2SmlSampler,
                float2(frac(sum1) * g_uv.x + g_uv.z, frac(sum2) * g_uv.y + g_uv.w), float2(0.0, 0.0),
                float2(0.0, 0.0)).w;
            value1 -= ratio10;
        }

        bool condition7 = condition6 && atlasMap2W < value1;

        if (condition7)
        {
            sum1 += ratio12;
            sum2 += ratio13;
            atlasMap2W = tex2Dgrad(g_atlasMap2SmlSampler,
                float2(frac(sum1) * g_uv.x + g_uv.z, frac(sum2) * g_uv.y + g_uv.w), float2(0.0, 0.0),
                float2(0.0, 0.0)).w;
            value1 -= ratio10;
        }

        if (condition7 && atlasMap2W < value1)
        {
            sum1 += ratio12;
            sum2 += ratio13;
            atlasMap2W = tex2Dgrad(g_atlasMap2SmlSampler,
                float2(frac(sum1) * g_uv.x + g_uv.z, frac(sum2) * g_uv.y + g_uv.w), float2(0.0, 0.0),
                float2(0.0, 0.0)).w;
            value1 -= ratio10;
        }

        float value2 = frac(sum2 - ratio13);
        float sum3 = frac(sum1 - ratio12) * g_uv.x + g_uv.z;
        float sum4 = atlasMap2W - value1;
        float ratio14 = sum4 / (sum4
            - (tex2Dgrad(g_atlasMap2SmlSampler, float2(sum3, value2 * g_uv.y + g_uv.w), float2(0.0, 0.0),
            float2(0.0, 0.0)).w - (ratio10 + value1)));

        sum5 = frac(sum1 - ratio14 * ratio12) * g_uv.x + g_uv.z;
        sum6 = frac(sum2 - ratio14 * ratio13) * g_uv.y + g_uv.w;

        float2 sum9 = g_uv.zw + 0.0078;

        condition8 = sum9.x < sum5;
        condition9 = sum9.y < sum6;
        sum10 = g_uv.xy + g_uv.zw - 0.0078;
    }
    else
    {
        sum5 = input.texcoord0.x;
        sum6 = input.texcoord0.y;
    }

    float4 atlasMap0Sample = tex2D(g_atlasMap0SmlSampler, float2(sum5, sum6));
    float2 sum7 = tex2D(g_atlasMap1SmlSampler, float2(sum5, sum6)).yw * 2.0 - 1.0;
    float product2 = ratio8 * sum7.x;
    float product3 = ratio9 * sum7.x;
    float sum8 = sum7.y * ratio4 + ratio7 * sum7.x;
    float3 product4 = sqrt(1.0 - min(dot(sum7.yx, sum7.yx), 1.0)) * input.texcoord1;
    float product5 = atlasMap0Sample.w * alpha;

    output.sv_target0.xyz = float3(tex2D(g_atlasMap2SmlSampler, float2(sum5, sum6)).xy, 0.0);
    output.sv_target1.xyz = normalize(float3(product4.x + sum8, product4.y + (sum7.y * ratio5 + product2), product4.z
        + (sum7.y * ratio6 + product3))) * 0.5 + 0.5;
    output.sv_target2.xyz = atlasMap0Sample.xyz;

    float product6;

    if (IsParallaxEnabled)
    {
        product6 = product5 * (sum6 < sum10.y && condition9 && sum5 < sum10.x && condition8 ? 1.0 : 0.0);
        output.sv_target0.w = product6;
    }
    else
    {
        output.sv_target0.w = product5;
        output.sv_target1.w = product5;
    }

    if (IsParallaxEnabled)
    {
        output.sv_target1.w = product6;
        output.sv_target2.w = product6;
    }
    else
    {
        output.sv_target2.w = product5;
        output.sv_target4.w = product5;
    }

    if (IsParallaxEnabled)
    {
        output.sv_target4.w = product6;
    }

    return output;
}

PS_OUTPUT_1 fxo_entry9(VS_OUTPUT_1 input, uniform int LettersCount, uniform bool MaskEnabled)
{
    PS_OUTPUT_1 output;
    bool condition2 = 2 >= g_lightingQuality;
    float ratio, value4, product, product1;
    float2 product2, product3;

    if (LettersCount != 0)
    {
        bool condition = g_lettersYBounds.x < input.texcoord0.y;
        bool condition1 = input.texcoord0.y < g_lettersYBounds.y;
        float value = condition1 && condition && input.texcoord0.x < g_lettersBounds12.y
            && g_lettersBounds12.x < input.texcoord0.x ? 1.0 : 0.0;

        ratio = (input.texcoord0.y - g_lettersYBounds.x) / (g_lettersYBounds.y - g_lettersYBounds.x);
        product = value * lerp(g_letter0.x, g_letter0.z, (input.texcoord0.x - g_lettersBounds12.x)
            / (g_lettersBounds12.y - g_lettersBounds12.x));
        product1 = value * lerp(g_letter0.y, g_letter0.w, ratio);
        product2 = value * (g_letter0.zw - g_letter0.xy);

        if (LettersCount >= 2)
        {
            float value1 = condition1 && condition && input.texcoord0.x < g_lettersBounds12.w
                && g_lettersBounds12.z < input.texcoord0.x ? 1.0 : 0.0;

            product += value1 * lerp(g_letter1.x, g_letter1.z, (input.texcoord0.x - g_lettersBounds12.z)
                / (g_lettersBounds12.w - g_lettersBounds12.z));
            product1 += value1 * lerp(g_letter1.y, g_letter1.w, ratio);
            product2 += value1 * (g_letter1.zw - g_letter1.xy);

            if (LettersCount >= 3)
            {
                float value2 = condition1 && condition && input.texcoord0.x < g_lettersBounds34.y
                    && g_lettersBounds34.x < input.texcoord0.x ? 1.0 : 0.0;

                product += lerp(g_letter2.x, g_letter2.z, (input.texcoord0.x - g_lettersBounds34.x)
                    / (g_lettersBounds34.y - g_lettersBounds34.x)) * value2;
                product1 += lerp(g_letter2.y, g_letter2.w, ratio) * value2;
                product2 += (g_letter2.zw - g_letter2.xy) * value2;

                if (LettersCount >= 4)
                {
                    float value3 = condition1 && condition && g_lettersBounds34.z < input.texcoord0.x
                        && input.texcoord0.x < g_lettersBounds34.w ? 1.0 : 0.0;

                    product += lerp(g_letter3.x, g_letter3.z, (input.texcoord0.x - g_lettersBounds34.z)
                        / (g_lettersBounds34.w - g_lettersBounds34.z)) * value3;
                    product1 += lerp(g_letter3.y, g_letter3.w, ratio) * value3;
                    product2 += (g_letter3.zw - g_letter3.xy) * value3;

                    if (LettersCount == 5)
                    {
                        value4 = condition1 && condition && input.texcoord0.x < g_lettersBounds5.y
                            && g_lettersBounds5.x < input.texcoord0.x ? 1.0 : 0.0;
                        product2 += (g_letter4.zw - g_letter4.xy) * value4;
                    }
                }
            }
        }

        product3 = product2 * ddx(input.texcoord0.xy);
    }
    else
    {
        product = 0.0;
    }

    if (LettersCount == 5)
    {
        product += lerp(g_letter4.x, g_letter4.z, (input.texcoord0.x - g_lettersBounds5.x)
            / (g_lettersBounds5.y - g_lettersBounds5.x)) * value4;
    }
    else if (LettersCount == 0)
    {
        product1 = 0.0;
    }

    float2 value5;

    if (LettersCount == 5)
    {
        product1 += lerp(g_letter4.y, g_letter4.w, ratio) * value4;
    }
    else if (LettersCount == 0)
    {
        value5 = 0.0;
    }

    float value6;

    if (LettersCount != 0)
    {
        value5 = product2 * ddy(input.texcoord0.xy);
    }
    else
    {
        value6 = 0.0;
    }

    float value7;

    if (LettersCount != 0)
    {
        value6 = product3.y;
    }
    else
    {
        value7 = 0.0;
    }

    if (LettersCount != 0)
    {
        value7 = product3.x * g_lettersYBounds.z;
    }

    float4 fontMapSample = tex2Dgrad(g_fontMapSmlSampler, float2(product, product1), float2(value7, value6), value5);
    float product4 = fontMapSample.w * alpha;
    float value8 = input.texcoord0.x < g_shadedLettersBounds.y && g_shadedLettersBounds.x < input.texcoord0.x
        ? product4 * 0.2580645 : product4;

    output.sv_target0.xyz = (g_stickerLuminance.x * (condition2 ? 1.0 : 0.0)
        + (condition2 ? 0.0 : g_stickerLuminance.y) + 1.0) * (fontMapSample.x * g_stickerColor.xyz);

    if (MaskEnabled)
    {
        output.sv_target0.w = value8 * tex2D(g_fontMaskSmlSampler, input.texcoord0.xy).x;
    }
    else
    {
        output.sv_target0.w = value8;
    }

    return output;
}

PS_OUTPUT_1 fxo_entry10(VS_OUTPUT_1 input, uniform int LettersCount, uniform bool MaskEnabled)
{
    PS_OUTPUT_1 output;
    bool condition2 = 2 >= g_lightingQuality;
    float ratio, value4, product, product1;
    float2 product2, product3;

    if (LettersCount != 0)
    {
        bool condition = g_lettersYBounds.x < input.texcoord0.y;
        bool condition1 = input.texcoord0.y < g_lettersYBounds.y;
        float value = condition1 && condition && input.texcoord0.x < g_lettersBounds12.y
            && g_lettersBounds12.x < input.texcoord0.x ? 1.0 : 0.0;

        ratio = (input.texcoord0.y - g_lettersYBounds.x) / (g_lettersYBounds.y - g_lettersYBounds.x);
        product = value * lerp(g_letter0.x, g_letter0.z, (input.texcoord0.x - g_lettersBounds12.x)
            / (g_lettersBounds12.y - g_lettersBounds12.x));
        product1 = value * lerp(g_letter0.y, g_letter0.w, ratio);
        product2 = value * (g_letter0.zw - g_letter0.xy);

        if (LettersCount >= 2)
        {
            float value1 = condition1 && condition && input.texcoord0.x < g_lettersBounds12.w
                && g_lettersBounds12.z < input.texcoord0.x ? 1.0 : 0.0;

            product += value1 * lerp(g_letter1.x, g_letter1.z, (input.texcoord0.x - g_lettersBounds12.z)
                / (g_lettersBounds12.w - g_lettersBounds12.z));
            product1 += value1 * lerp(g_letter1.y, g_letter1.w, ratio);
            product2 += value1 * (g_letter1.zw - g_letter1.xy);

            if (LettersCount >= 3)
            {
                float value2 = condition1 && condition && input.texcoord0.x < g_lettersBounds34.y
                    && g_lettersBounds34.x < input.texcoord0.x ? 1.0 : 0.0;

                product += lerp(g_letter2.x, g_letter2.z, (input.texcoord0.x - g_lettersBounds34.x)
                    / (g_lettersBounds34.y - g_lettersBounds34.x)) * value2;
                product1 += lerp(g_letter2.y, g_letter2.w, ratio) * value2;
                product2 += (g_letter2.zw - g_letter2.xy) * value2;

                if (LettersCount >= 4)
                {
                    float value3 = condition1 && condition && g_lettersBounds34.z < input.texcoord0.x
                        && input.texcoord0.x < g_lettersBounds34.w ? 1.0 : 0.0;

                    product += lerp(g_letter3.x, g_letter3.z, (input.texcoord0.x - g_lettersBounds34.z)
                        / (g_lettersBounds34.w - g_lettersBounds34.z)) * value3;
                    product1 += lerp(g_letter3.y, g_letter3.w, ratio) * value3;
                    product2 += (g_letter3.zw - g_letter3.xy) * value3;

                    if (LettersCount == 5)
                    {
                        value4 = condition1 && condition && input.texcoord0.x < g_lettersBounds5.y
                            && g_lettersBounds5.x < input.texcoord0.x ? 1.0 : 0.0;
                        product2 += (g_letter4.zw - g_letter4.xy) * value4;
                    }
                }
            }
        }

        product3 = product2 * ddx(input.texcoord0.xy);
    }
    else
    {
        product = 0.0;
    }

    if (LettersCount == 5)
    {
        product += lerp(g_letter4.x, g_letter4.z, (input.texcoord0.x - g_lettersBounds5.x)
            / (g_lettersBounds5.y - g_lettersBounds5.x)) * value4;
    }
    else if (LettersCount == 0)
    {
        product1 = 0.0;
    }

    float2 value5;

    if (LettersCount == 5)
    {
        product1 += lerp(g_letter4.y, g_letter4.w, ratio) * value4;
    }
    else if (LettersCount == 0)
    {
        value5 = 0.0;
    }

    float value6;

    if (LettersCount != 0)
    {
        value5 = product2 * ddy(input.texcoord0.xy);
    }
    else
    {
        value6 = 0.0;
    }

    float value7;

    if (LettersCount != 0)
    {
        value6 = product3.y;
    }
    else
    {
        value7 = 0.0;
    }

    if (LettersCount != 0)
    {
        value7 = product3.x * g_lettersYBounds.z;
    }

    float4 fontMapSample = tex2Dgrad(g_fontMapSmlSampler, float2(product, product1), float2(value7, value6), value5);
    float product4 = fontMapSample.w * alpha;
    float value8 = input.texcoord0.x < g_shadedLettersBounds.y && g_shadedLettersBounds.x < input.texcoord0.x
        ? product4 * 0.2580645 : product4;

    output.sv_target0.xyz = (g_stickerLuminance.x * (condition2 ? 1.0 : 0.0)
        + (condition2 ? 0.0 : g_stickerLuminance.y) + 1.0) * (fontMapSample.x * g_stickerColor.xyz);

    if (MaskEnabled)
    {
        output.sv_target0.w = value8 * tex2D(g_fontMaskSmlSampler, input.texcoord0.xy).x;
    }
    else
    {
        output.sv_target0.w = value8;
    }

    return output;
}

VS_OUTPUT_1 fxo_entry11(VS_INPUT_1 input, uniform bool IsMirrored)
{
    VS_OUTPUT_1 output;
    float4 sum = input.position0.w * worldSticker[3] + mul(input.position0.xyz, (float3x4)worldSticker);
    float3 sum1 = g_cameraPos.xyz - sum.xyz;
    float3 sum2 = min(dot(sum1, sum1), 144.0) * 0.00034722223 * normalize(sum1) + sum.xyz;
    float value = float(input.normal0 >> 8u & 255u);
    float value1 = float(input.normal0 >> 16u & 255u);
    float4 factor = saturate((sum2.xzxz - g_fogParams.m_innerBB) * g_fogParams.m_outerBB);
    float2 value2 = max(factor.yw, factor.xz);
    float value3 = 0.0 != g_fogParams.m_colorEdgeFog.w ? max(value2.y, value2.x)
        * saturate((g_fogParams.m_scatterStartEnabled.z - sum2.y * 0.001) * g_fogParams.m_scatterStartEnabled.w) : 0.0;
    float3 sum4 = sum2 - g_cameraPos.xyz;
    float dotProduct = dot(sum4, sum4);
    float product = (0.001 < abs(sum4.y) ? sum4.y : 0.001) * g_fogParams.m_densityHeightFalloffDistance.y;
    float ratio = (1.0 - exp2(-product)) * g_fogParamsView.x / product;
    float value4 = rsqrt(dotProduct);
    float blended = lerp(1.0
        - min(exp2(-(max(dotProduct * value4 - g_fogParams.m_densityHeightFalloffDistance.z, 0.0) * ratio)), 1.0), 1.0,
        value3);
    float sum5 = 1.0 - blended * g_fogParams.m_scatterStartEnabled.y;
    float3 product1 = blended * g_fogParams.m_colorEdgeFog.xyz * g_fogParams.m_scatterStartEnabled.y;
    bool condition = 0.0 != g_localFogForwardEnable.x;

    output.sv_position0 = sum.w * g_jitteredViewProjMat[3] + mul(sum2, (float3x4)g_jitteredViewProjMat);
    output.texcoord1 = normalize(mul(float3(float(input.normal0 & 255u) * 0.007874016 - 1.0, value * 0.007874016 - 1.0,
        value1 * 0.007874016 - 1.0), (float3x3)worldSticker));
    output.texcoord2 = float4(condition ? product1 * g_localFogForwardParams.w + g_localFogForwardParams.xyz
        : product1, condition ? sum5 * g_localFogForwardParams.w : sum5);
    output.texcoord3 = sum2;

    float2 sum3;

    if (IsMirrored)
    {
        sum3 = input.texcoord0 * float2(-1.0, 1.0) + float2(1.0, 0.0);
    }
    else
    {
        sum3 = input.texcoord0;
    }

    output.texcoord0.xy = sum3 * g_uv.xy + g_uv.zw;

    if (IsMirrored)
    {
        output.texcoord0.zw = sum3;
    }
    else
    {
        output.texcoord0.zw = input.texcoord0;
    }

    return output;
}

PS_OUTPUT_2 fxo_entry12(VS_OUTPUT_1 input)
{
    PS_OUTPUT_2 output;

    output.sv_target3 = g_receiverId;

    return output;
}

technique DBufferResolve
{
    pass Main
    {
        RenderState = RenderState
        {
            BlendEnable = true;
            SrcBlend = ONE;
            DestBlend = INV_SRC_ALPHA;
            BlendOp = ADD;
            SrcBlendAlpha = ONE;
            DestBlendAlpha = ONE;
            BlendOpAlpha = ADD;
            DepthAccess = NONE;
            DepthBias = 0.0;
            SlopeScaledDepthBias = 0.0;
            DepthFunc = (g_reverseDepthEnable) ? GEQUAL : LEQUAL;
            CullMode = CCW;
            FillMode = SOLID;
            StencilFunc = DISABLE;
            StencilFail = KEEP;
            StencilDepthFail = KEEP;
            StencilPass = KEEP;
            StencilRef = 0;
            StencilMask = 0;
            StencilWriteMask = 0;
            ColorWriteMask0 = RED | GREEN;
            ColorWriteMask1 = RED | GREEN | BLUE;
            ColorWriteMask2 = RED | GREEN | BLUE;
            ColorWriteMask3 = NONE;
            ColorWriteMask4 = NONE;
            MultisampleEnable = false;
            AlphaToCoverage = false;
        };
        VertexShader = compile vs_4_0 fxo_entry0();
        PixelShader = compile ps_4_0 fxo_entry1();
    }
}

technique Deferred
{
    pass Main
    {
        RenderState = RenderState
        {
            BlendEnable = true;
            SrcBlend = SRC_ALPHA;
            DestBlend = INV_SRC_ALPHA;
            BlendOp = ADD;
            SrcBlendAlpha = SRC_ALPHA;
            DestBlendAlpha = INV_SRC_ALPHA;
            BlendOpAlpha = ADD;
            DepthAccess = READ;
            DepthBias = 0.0;
            SlopeScaledDepthBias = 0.0;
            DepthFunc = (g_reverseDepthEnable) ? GEQUAL : LEQUAL;
            CullMode = CCW;
            FillMode = SOLID;
            StencilFunc = DISABLE;
            StencilFail = KEEP;
            StencilDepthFail = KEEP;
            StencilPass = KEEP;
            StencilRef = 0;
            StencilMask = 0;
            StencilWriteMask = 0;
            ColorWriteMask0 = RED | GREEN;
            ColorWriteMask1 = NONE;
            ColorWriteMask2 = RED | GREEN | BLUE;
            ColorWriteMask3 = NONE;
            ColorWriteMask4 = RED | GREEN | BLUE;
            MultisampleEnable = false;
            AlphaToCoverage = false;
        };
        VertexShader = compile vs_4_0 fxo_entry2(g_isMirrored);
        PixelShader = compile ps_4_0 fxo_entry3(g_tankClanEmblem);
    }
}

technique DeferredBuffer
{
    pass Main
    {
        RenderState = RenderState
        {
            BlendEnable = true;
            SrcBlend = SRC_ALPHA;
            DestBlend = INV_SRC_ALPHA;
            BlendOp = ADD;
            SrcBlendAlpha = ONE;
            DestBlendAlpha = INV_SRC_ALPHA;
            BlendOpAlpha = ADD;
            DepthAccess = READ;
            DepthBias = 0.0;
            SlopeScaledDepthBias = 0.0;
            DepthFunc = (g_reverseDepthEnable) ? GEQUAL : LEQUAL;
            CullMode = CCW;
            FillMode = SOLID;
            StencilFunc = DISABLE;
            StencilFail = KEEP;
            StencilDepthFail = KEEP;
            StencilPass = KEEP;
            StencilRef = 0;
            StencilMask = 0;
            StencilWriteMask = 0;
            ColorWriteMask0 = RED | GREEN;
            ColorWriteMask1 = NONE;
            ColorWriteMask2 = ALL;
            ColorWriteMask3 = NONE;
            ColorWriteMask4 = NONE;
            MultisampleEnable = false;
            AlphaToCoverage = false;
        };
        VertexShader = compile vs_4_0 fxo_entry2(g_isMirrored);
        PixelShader = compile ps_4_0 fxo_entry4(g_tankClanEmblem);
    }
}

technique DeferredCounterSticker
{
    pass Main
    {
        RenderState = RenderState
        {
            BlendEnable = true;
            SrcBlend = SRC_ALPHA;
            DestBlend = INV_SRC_ALPHA;
            BlendOp = ADD;
            SrcBlendAlpha = SRC_ALPHA;
            DestBlendAlpha = INV_SRC_ALPHA;
            BlendOpAlpha = ADD;
            DepthAccess = READ;
            DepthBias = 0.0;
            SlopeScaledDepthBias = 0.0;
            DepthFunc = (g_reverseDepthEnable) ? GEQUAL : LEQUAL;
            CullMode = CCW;
            FillMode = SOLID;
            StencilFunc = DISABLE;
            StencilFail = KEEP;
            StencilDepthFail = KEEP;
            StencilPass = KEEP;
            StencilRef = 0;
            StencilMask = 0;
            StencilWriteMask = 0;
            ColorWriteMask0 = RED | GREEN;
            ColorWriteMask1 = NONE;
            ColorWriteMask2 = RED | GREEN | BLUE;
            ColorWriteMask3 = NONE;
            ColorWriteMask4 = RED | GREEN | BLUE;
            MultisampleEnable = false;
            AlphaToCoverage = false;
        };
        VertexShader = compile vs_4_0 fxo_entry2(g_isMirrored);
        PixelShader = compile ps_4_0 fxo_entry5(g_lettersCount, g_maskEnabled);
    }
}

technique DeferredCounterStickerBuffer
{
    pass Main
    {
        RenderState = RenderState
        {
            BlendEnable = true;
            SrcBlend = SRC_ALPHA;
            DestBlend = INV_SRC_ALPHA;
            BlendOp = ADD;
            SrcBlendAlpha = ONE;
            DestBlendAlpha = INV_SRC_ALPHA;
            BlendOpAlpha = ADD;
            DepthAccess = READ;
            DepthBias = 0.0;
            SlopeScaledDepthBias = 0.0;
            DepthFunc = (g_reverseDepthEnable) ? GEQUAL : LEQUAL;
            CullMode = CCW;
            FillMode = SOLID;
            StencilFunc = DISABLE;
            StencilFail = KEEP;
            StencilDepthFail = KEEP;
            StencilPass = KEEP;
            StencilRef = 0;
            StencilMask = 0;
            StencilWriteMask = 0;
            ColorWriteMask0 = RED | GREEN;
            ColorWriteMask1 = NONE;
            ColorWriteMask2 = ALL;
            ColorWriteMask3 = NONE;
            ColorWriteMask4 = NONE;
            MultisampleEnable = false;
            AlphaToCoverage = false;
        };
        VertexShader = compile vs_4_0 fxo_entry2(g_isMirrored);
        PixelShader = compile ps_4_0 fxo_entry6(g_lettersCount, g_maskEnabled);
    }
}

technique DeferredDamageSticker
{
    pass Main
    {
        RenderState = RenderState
        {
            BlendEnable = true;
            SrcBlend = SRC_ALPHA;
            DestBlend = INV_SRC_ALPHA;
            BlendOp = ADD;
            SrcBlendAlpha = SRC_ALPHA;
            DestBlendAlpha = INV_SRC_ALPHA;
            BlendOpAlpha = ADD;
            DepthAccess = READ;
            DepthBias = 0.0;
            SlopeScaledDepthBias = 0.0;
            DepthFunc = (g_reverseDepthEnable) ? GEQUAL : LEQUAL;
            CullMode = CCW;
            FillMode = SOLID;
            StencilFunc = DISABLE;
            StencilFail = KEEP;
            StencilDepthFail = KEEP;
            StencilPass = KEEP;
            StencilRef = 0;
            StencilMask = 0;
            StencilWriteMask = 0;
            ColorWriteMask0 = RED | GREEN | BLUE;
            ColorWriteMask1 = RED | GREEN | BLUE;
            ColorWriteMask2 = RED | GREEN | BLUE;
            ColorWriteMask3 = NONE;
            ColorWriteMask4 = RED | GREEN | BLUE;
            MultisampleEnable = false;
            AlphaToCoverage = false;
        };
        VertexShader = compile vs_4_0 fxo_entry2(g_isMirrored);
        PixelShader = compile ps_4_0 fxo_entry7(g_isParallaxEnabled);
    }
}

technique DeferredDamageStickerBuffer
{
    pass Main
    {
        RenderState = RenderState
        {
            BlendEnable = true;
            SrcBlend = SRC_ALPHA;
            DestBlend = INV_SRC_ALPHA;
            BlendOp = ADD;
            SrcBlendAlpha = ONE;
            DestBlendAlpha = INV_SRC_ALPHA;
            BlendOpAlpha = ADD;
            DepthAccess = READ;
            DepthBias = 0.0;
            SlopeScaledDepthBias = 0.0;
            DepthFunc = (g_reverseDepthEnable) ? GEQUAL : LEQUAL;
            CullMode = CCW;
            FillMode = SOLID;
            StencilFunc = DISABLE;
            StencilFail = KEEP;
            StencilDepthFail = KEEP;
            StencilPass = KEEP;
            StencilRef = 0;
            StencilMask = 0;
            StencilWriteMask = 0;
            ColorWriteMask0 = RED | GREEN;
            ColorWriteMask1 = ALL;
            ColorWriteMask2 = ALL;
            ColorWriteMask3 = NONE;
            ColorWriteMask4 = NONE;
            MultisampleEnable = false;
            AlphaToCoverage = false;
        };
        VertexShader = compile vs_4_0 fxo_entry2(g_isMirrored);
        PixelShader = compile ps_4_0 fxo_entry8(g_isParallaxEnabled);
    }
}

technique DeferredEmissiveCounterSticker
{
    pass Main
    {
        RenderState = RenderState
        {
            BlendEnable = true;
            SrcBlend = SRC_ALPHA;
            DestBlend = INV_SRC_ALPHA;
            BlendOp = ADD;
            SrcBlendAlpha = SRC_ALPHA;
            DestBlendAlpha = INV_SRC_ALPHA;
            BlendOpAlpha = ADD;
            DepthAccess = READ;
            DepthBias = 0.0;
            SlopeScaledDepthBias = 0.0;
            DepthFunc = (g_reverseDepthEnable) ? GEQUAL : LEQUAL;
            CullMode = CCW;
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
        VertexShader = compile vs_4_0 fxo_entry2(g_isMirrored);
        PixelShader = compile ps_4_0 fxo_entry9(g_lettersCount, g_maskEnabled);
    }
}

technique DeferredEmissiveCounterStickerBuffer
{
    pass Main
    {
        RenderState = RenderState
        {
            BlendEnable = true;
            SrcBlend = SRC_ALPHA;
            DestBlend = INV_SRC_ALPHA;
            BlendOp = ADD;
            SrcBlendAlpha = SRC_ALPHA;
            DestBlendAlpha = INV_SRC_ALPHA;
            BlendOpAlpha = ADD;
            DepthAccess = READ;
            DepthBias = 0.0;
            SlopeScaledDepthBias = 0.0;
            DepthFunc = (g_reverseDepthEnable) ? GEQUAL : LEQUAL;
            CullMode = CCW;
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
        VertexShader = compile vs_4_0 fxo_entry2(g_isMirrored);
        PixelShader = compile ps_4_0 fxo_entry10(g_lettersCount, g_maskEnabled);
    }
}

technique DepthPrepass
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
            DepthAccess = READ_WRITE;
            DepthBias = 0.0;
            SlopeScaledDepthBias = 0.0;
            DepthFunc = (g_reverseDepthEnable) ? GEQUAL : LEQUAL;
            CullMode = CCW;
            FillMode = SOLID;
            StencilFunc = DISABLE;
            StencilFail = KEEP;
            StencilDepthFail = KEEP;
            StencilPass = KEEP;
            StencilRef = 0;
            StencilMask = 0;
            StencilWriteMask = 0;
            ColorWriteMask0 = NONE;
            ColorWriteMask1 = NONE;
            ColorWriteMask2 = NONE;
            ColorWriteMask3 = ALL;
            ColorWriteMask4 = NONE;
            MultisampleEnable = false;
            AlphaToCoverage = false;
        };
        VertexShader = compile vs_4_0 fxo_entry11(g_isMirrored);
        PixelShader = compile ps_4_0 fxo_entry12();
    }
}

