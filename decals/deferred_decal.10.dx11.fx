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

struct IA2VS_DecalInstancingStream
{
    float4 row0;
    float4 row1;
    float4 row2;
    float4 row3;
    float4 row4;
    float4 row5;
    float4 customField0;
    float4 customField1;
};

struct AFCascade
{
    float4x4 textureMatrix;
    float4x4 cullMatrix;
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

ubuffer DecalInstancingBuffer
{
    IA2VS_DecalInstancingStream g_decalInstancingStream[16];
};

ubuffer VTConstants
{
    float4x4 g_vtFrustum0IndirectionTexMat;
    float4x4 g_vtFrustum1IndirectionTexMat;
    float4 g_vtFrustum0Params;
    float4 g_vtFrustum1Params;
    float4 g_vtAtlas0Params;
    float4 g_vtAtlas1Params;
    float4 g_vtAtlas2Params;
    float4 g_vtSlowCacheAtlas0Params;
    float4 g_vtSlowCacheAtlas1Params;
    float4 g_vtSlowCacheAtlas2Params;
    float4 g_vtParams;
    float4 g_vtSpaceSize;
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
float g_depthMipSkip;
float4 g_texSourceDRRParams;
float4 g_texObjKindDRRParams;
float4 g_depthTextureDRRParams;
float4 g_afAtlasTexture0DRRParams;
float4 g_afAtlasTexture1DRRParams;
float4 g_afAtlasTexture2DRRParams;
float4 g_afAtlasTexture3DRRParams;
float4 g_afAtlasTexturePrevFrame0DRRParams;
float4 g_afAtlasTexturePrevFrame1DRRParams;
float4 g_afAtlasTexturePrevFrame2DRRParams;
float4 g_afAtlasTexturePrevFrame3DRRParams;
float4x4 g_vtHeightMapFrustum0IndirectionTexMat;
float4 g_vtHeightMapFrustum0Params;
float4 g_vtHeightMapAtlas0Params;
float4 g_vtDisplacementFadeParams;
float4 g_vtHeightMapFrustum0IndirectionTextureDRRParams;
float4 g_tessZoomThresholdAndScale = float4(0.0, -0.03, 0.3, 0.2);
float4 g_albedoConversions = float4(0.05, 0.95, 0.7, 0.3);
float4 g_glossConversions = float4(0.05, 0.75, 0.5, 2.0);
float4 g_metallicConversions = float4(0.02, 0.6, 2.0, 1.5);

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
selection int g_anisotropy = 1 : [1, 2, 4, 8, 16];
selection int g_vtColorPassFilter = 9 : [1, 6, 7, 8, 9];
selection bool g_isRenderingVirtualTexture = false : [true, false];
selection bool g_pbsReady = true : [true, false];
selection bool g_simplifiedDeferred = false : [true, false];
selection bool g_cameraIsInsideDecal = false : [true, false];
selection bool g_useStencil = true : [true, false];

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
Texture2D g_map1;
Texture2D g_map2;
Texture2D g_map3;
Texture2D g_map4;
Texture2D g_texSource;
Texture2D g_texObjKind;
Texture2D g_depthTexture;
Texture2D g_vtAtlas0Texture;
Texture2D g_vtAtlas1Texture;
Texture2D g_vtAtlas2Texture;
Texture2D g_vtSlowCacheAtlas0Texture;
Texture2D g_vtSlowCacheAtlas1Texture;
Texture2D g_vtSlowCacheAtlas2Texture;
Texture2D g_vtFrustum0IndirectionTexture;
Texture2D g_vtFrustum1IndirectionTexture;
Texture2D g_afAtlasTexture0;
Texture2D g_afAtlasTexture1;
Texture2D g_afAtlasTexture2;
Texture2D g_afAtlasTexture3;
Texture2D g_afAtlasTexturePrevFrame0;
Texture2D g_afAtlasTexturePrevFrame1;
Texture2D g_afAtlasTexturePrevFrame2;
Texture2D g_afAtlasTexturePrevFrame3;
Texture2D g_vtHeightMapAtlas0Texture;
Texture2D g_vtHeightMapFrustum0IndirectionTexture;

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
sampler atlasIndirectHMSampler = sampler_state
{
    Texture = g_atlasIndirectHM;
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

sampler atlasTilesHMSampler = sampler_state
{
    Texture = g_atlasTilesHM;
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

sampler g_bitwiseLUTMapSmlSampler = sampler_state
{
    Texture = g_bitwiseLUTMap;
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

sampler g_depthSampler = sampler_state
{
    Texture = g_depthTexture;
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

sampler g_atlasMap1SmlSampler = sampler_state
{
    Texture = g_map1;
    SamplerState = SamplerState {
        AddressU = WRAP;
        AddressV = WRAP;
        AddressW = WRAP;
        MinFilter = ANISOTROPIC;
        MagFilter = LINEAR;
        MipFilter = LINEAR;
        MaxAnisotropy = g_anisotropy;
        MipLODBias = (g_mipMapLodBias == 0) ? 0.0 : (g_mipMapLodBias == 1) ? -0.1 : -1.0;
    };
};

sampler g_atlasMap2SmlSampler = sampler_state
{
    Texture = g_map2;
    SamplerState = SamplerState {
        AddressU = WRAP;
        AddressV = WRAP;
        AddressW = WRAP;
        MinFilter = ANISOTROPIC;
        MagFilter = LINEAR;
        MipFilter = LINEAR;
        MaxAnisotropy = g_anisotropy;
        MipLODBias = (g_mipMapLodBias == 0) ? 0.0 : (g_mipMapLodBias == 1) ? -0.1 : -1.0;
    };
};

sampler g_atlasMap3SmlSampler = sampler_state
{
    Texture = g_map3;
    SamplerState = SamplerState {
        AddressU = WRAP;
        AddressV = WRAP;
        AddressW = WRAP;
        MinFilter = ANISOTROPIC;
        MagFilter = LINEAR;
        MipFilter = LINEAR;
        MaxAnisotropy = g_anisotropy;
        MipLODBias = (g_mipMapLodBias == 0) ? 0.0 : (g_mipMapLodBias == 1) ? -0.1 : -1.0;
    };
};

sampler g_atlasMap4SmlSampler = sampler_state
{
    Texture = g_map4;
    SamplerState = SamplerState {
        AddressU = WRAP;
        AddressV = WRAP;
        AddressW = WRAP;
        MinFilter = ANISOTROPIC;
        MagFilter = LINEAR;
        MipFilter = LINEAR;
        MaxAnisotropy = g_anisotropy;
        MipLODBias = (g_mipMapLodBias == 0) ? 0.0 : (g_mipMapLodBias == 1) ? -0.1 : -1.0;
    };
};

sampler smpSourceSampler = sampler_state
{
    Texture = g_texSource;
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

sampler g_vtHeightMapAtlas0TextureSmlOrigSampler = sampler_state
{
    Texture = g_vtHeightMapAtlas0Texture;
    SamplerState = SamplerState {
        AddressU = CLAMP;
        AddressV = CLAMP;
        AddressW = CLAMP;
        MinFilter = (g_vtColorPassFilter == 1) ? LINEAR : ANISOTROPIC;
        MagFilter = LINEAR;
        MipFilter = LINEAR;
        MaxAnisotropy = (g_vtColorPassFilter == 1) ? 1 : (g_vtColorPassFilter == 6) ? 2 : (g_vtColorPassFilter == 7) ? 4 : (g_vtColorPassFilter == 8) ? 8 : 16;
        MipLODBias = 0.0;
    };
};

sampler g_vtHeightMapIndirectionTexture0Sampler = sampler_state
{
    Texture = g_vtHeightMapFrustum0IndirectionTexture;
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
    float4 texcoord0 : TEXCOORD0;
    float4 texcoord1 : TEXCOORD1;
    float4 texcoord2 : TEXCOORD2;
    float4 texcoord3 : TEXCOORD3;
    float4 texcoord4 : TEXCOORD4;
    float4 texcoord5 : TEXCOORD5;
    float4 texcoord6 : TEXCOORD6;
    float4 texcoord7 : TEXCOORD7;
    float4 texcoord8 : TEXCOORD8;
    float4 texcoord9 : TEXCOORD9;
};

struct PS_OUTPUT
{
    float4 sv_target0 : SV_Target0;
};

struct VS_OUTPUT_1
{
    float4 sv_position0 : SV_Position0;
    float2 texcoord0 : TEXCOORD0;
};

struct VS_OUTPUT_2
{
    float4 sv_position0 : SV_Position0;
    float4 texcoord0 : TEXCOORD0;
    float4 texcoord1 : TEXCOORD1;
    float4 texcoord2 : TEXCOORD2;
};

struct PS_OUTPUT_1
{
    float4 sv_target0 : SV_Target0;
    float4 sv_target1 : SV_Target1;
    float4 sv_target2 : SV_Target2;
    float4 sv_target3 : SV_Target3;
};

struct VS_OUTPUT_3
{
    float4 sv_position0 : SV_Position0;
    float4 texcoord0 : TEXCOORD0;
    float3 texcoord1 : TEXCOORD1;
    float4 texcoord2 : TEXCOORD2;
    float4 texcoord3 : TEXCOORD3;
    float2 texcoord4 : TEXCOORD4;
};

struct VS_OUTPUT_4
{
    float4 sv_position0 : SV_Position0;
};

struct VS_OUTPUT_5
{
    float4 sv_position0 : SV_Position0;
    nointerpolation float4 texcoord0 : TEXCOORD0;
    nointerpolation float4 texcoord1 : TEXCOORD1;
    nointerpolation float4 texcoord2 : TEXCOORD2;
    nointerpolation float4 texcoord3 : TEXCOORD3;
    float4 texcoord4 : TEXCOORD4;
};

struct PS_OUTPUT_2
{
    float4 sv_target0 : SV_Target0;
    float4 sv_target1 : SV_Target1;
    float4 sv_target2 : SV_Target2;
    float4 sv_target4 : SV_Target4;
};

struct VS_INPUT
{
    float3 position0 : POSITION0;
    float2 texcoord0 : TEXCOORD0;
    uint normal0 : NORMAL0;
    float texcoord4 : TEXCOORD4;
};

struct VS_INPUT_1
{
    float4 position0 : POSITION0;
    float2 texcoord0 : TEXCOORD0;
};

struct VS_INPUT_2
{
    float4 position0 : POSITION0;
    uint normal0 : NORMAL0;
    uint binormal0 : BINORMAL0;
    uint tangent0 : TANGENT0;
    float2 texcoord0 : TEXCOORD0;
    float4 color0 : COLOR0;
    float texcoord4 : TEXCOORD4;
};

VS_OUTPUT fxo_entry0(VS_INPUT input)
{
    VS_OUTPUT output;
    uint value = uint(input.texcoord4);
    float row0 = g_decalInstancingStream[value].row0.w;
    int value1 = (0.0 < row0 ? 1 : 0) + (row0 < 0.0 ? -1 : 0);
    float3 row01 = g_decalInstancingStream[value].row0.xyz;
    float3 product = float(value1) * sqrt(1.0 - min(dot(row01, row01), 1.0)) * row01;
    float2 product1 = row01.xy * row01.yz;
    float2 sum = product1 - product.zx;
    float2 sum1 = sum * 2.0;
    float product2 = row01.x * row01.z;
    float sum2 = product2 + product.y;
    float sum3 = sum2 * 2.0;
    float row2 = g_decalInstancingStream[value].row2.x;
    float product5 = sum1.x * row2;
    float product6 = sum3 * row2;
    float3 row1 = g_decalInstancingStream[value].row1.xyz;
    float2 sum5 = product1 + product.zx;
    float sum6 = product2 - product.y;
    float sum7 = sum6 * 2.0;
    float2 sum8 = sum5 * 2.0;
    float row21 = g_decalInstancingStream[value].row2.y;
    float product7 = sum8.x * row21;
    float product8 = sum1.y * row21;
    float3 product3 = row01 * row01;
    float2 sum4 = 1.0 - (row01.xy * row01.xy + product3.z) * 2.0;
    float product4 = sum4.y * row2;
    float product9 = sum4.x * row21;
    float sum9 = 1.0 - (product3.y + product3.x) * 2.0;
    float row22 = g_decalInstancingStream[value].row2.z;
    float ratio = 1.0 / row22;
    float ratio1 = 2.0 / row2;
    float ratio2 = 2.0 / row21;
    float4 row4 = g_decalInstancingStream[value].row4;
    float4 value2 = floor(row4);
    float2 blended = lerp(value2.zw * 0.003921569, value2.xy * 0.003921569, input.texcoord0.y);
    output.sv_position0 = mul(float4(float3(dot(float4(input.position0, 1.0),
        float4(product4, product7, sum7 * row22, row1.x)),
        dot(float4(input.position0, 1.0), float4(product5, product9, sum8.y * row22, row1.y)),
        dot(float4(input.position0, 1.0), float4(product6, product8, sum9 * row22, row1.z))), 1.0),
        g_jitteredViewProjMat);
    output.texcoord0 = float4(ratio1 * sum4.y, ratio2 * sum8.x, ratio * sum7, g_decalInstancingStream[value].row1.w);
    output.texcoord1 = float4(ratio1 * sum1.x, ratio2 * sum4.x, ratio * sum8.y, g_decalInstancingStream[value].row2.w);
    output.texcoord2 = float4(ratio1 * sum3, ratio2 * sum1.y, ratio * sum9,
        saturate(lerp(blended.y, blended.x, input.texcoord0.x)) * 0.999 + floor(abs(row0)));
    output.texcoord3 = float4(ratio1 * -dot(float3(sum4.y, sum1.x, sum3), row1), ratio2
        * -dot(float3(sum8.x, sum4.x, sum1.y), row1),
        dot(float2(-dot(float3(sum7, sum8.y, sum9), row1), 1.0), float2(ratio, 0.5)), 0.0);
    output.texcoord4 = g_decalInstancingStream[value].row3;
    output.texcoord5 = (row4 - value2) * 2.004008;
    output.texcoord6 = float4(0.0, 0.0, row2, row21);
    output.texcoord7 = float4(sum4.y, sum1.x, sum3, 1.0);
    output.texcoord8 = float4(-sum7, -sum8.y, -sum9, 0.0);
    output.texcoord9 = 0.0;
    return output;
}

PS_OUTPUT fxo_entry1(VS_OUTPUT input, uniform bool SimplifiedDeferred)
{
    PS_OUTPUT output;
    float4 product = (input.sv_position0.xyxy + float4(1.0, 0.0, 0.0, 1.0)) * g_screen.zwzw;
    float4 sum = product / g_DRRParams.xyxy - g_TAAParams.xyxy;
    float value = trunc(g_depthMipSkip);
    float hierarchicalZMapX;
    if (SimplifiedDeferred)
    {
        hierarchicalZMapX = tex2Dlod(g_hierarchicalZMapSampler, float4(product.xy, 0.0, value)).x;
    }
    else
    {
        hierarchicalZMapX = g_hierarchicalZMap.SampleLevel(SS_FILTER_POINT_ADDRESS_CLAMP_shared, product.xy, value).x;
    }
    float hierarchicalZMapX1;
    if (SimplifiedDeferred)
    {
        hierarchicalZMapX1 = tex2Dlod(g_hierarchicalZMapSampler, float4(product.zw, 0.0, value)).x;
    }
    else
    {
        hierarchicalZMapX1 = g_hierarchicalZMap.SampleLevel(SS_FILTER_POINT_ADDRESS_CLAMP_shared, product.zw, value).x;
    }
    float2 product1 = input.sv_position0.xy * g_screen.zw;
    float hierarchicalZMapX2;
    if (SimplifiedDeferred)
    {
        hierarchicalZMapX2 = tex2Dlod(g_hierarchicalZMapSampler, float4(product1, 0.0, value)).x;
    }
    else
    {
        hierarchicalZMapX2 = g_hierarchicalZMap.SampleLevel(SS_FILTER_POINT_ADDRESS_CLAMP_shared, product1, value).x;
    }
    float2 sum1 = input.texcoord4.zw + input.texcoord4.xy;
    float direction = normalize(input.texcoord8.xyz).y;
    float product2 = frac(input.texcoord2.w) * 1.001001;
    float4 transformed = mul(float4(float3(sum.zw, 1.0 / abs(hierarchicalZMapX1)), 1.0), g_worldReconstructionMat);
    float3 ratio = transformed.xyz / transformed.w;
    float2 product3 = (ratio.x * input.texcoord0.xy
        + (ratio.y * input.texcoord1.xy + (ratio.z * input.texcoord2.xy + input.texcoord3.xy))) * float2(0.5, -0.5);
    float4 transformed1 = mul(float4(float3(sum.xy, 1.0 / abs(hierarchicalZMapX)), 1.0), g_worldReconstructionMat);
    float3 ratio1 = transformed1.xyz / transformed1.w;
    float2 product4 = (ratio1.x * input.texcoord0.xy
        + (ratio1.y * input.texcoord1.xy + (ratio1.z * input.texcoord2.xy + input.texcoord3.xy))) * float2(0.5, -0.5);
    float4 transformed2 = mul(float4(float3(product1 / g_DRRParams.xy - g_TAAParams.xy, 1.0 / abs(hierarchicalZMapX2)),
        1.0), g_worldReconstructionMat);
    float3 ratio2 = transformed2.xyz / transformed2.w;
    float3 sum2 = ratio2.x * input.texcoord0.xyz
        + (ratio2.y * input.texcoord1.xyz + (ratio2.z * input.texcoord2.xyz + input.texcoord3.xyz));
    float2 sum3 = sum2.xy * float2(0.5, -0.5) + 0.5;
    float factor = saturate(sum2.z * 2.0);
    float2 blended = lerp(input.texcoord5.xy, input.texcoord5.zw, sum3.x);
    float sum4 = 1.0 - blended.x - blended.y;
    float ratio3 = (sum3.y - blended.x) / sum4;
    float product5 = input.texcoord0.w * ((product3.x + 0.5 - sum3.x) * abs(input.texcoord6.x));
    float product6 = input.texcoord1.w * (((product3.y - blended.x + 0.5) / sum4 - ratio3) * abs(input.texcoord6.y));
    float product7 = input.texcoord0.w * ((product4.x + 0.5 - sum3.x) * abs(input.texcoord6.x));
    float product8 = input.texcoord1.w * (((product4.y - blended.x + 0.5) / sum4 - ratio3) * abs(input.texcoord6.y));
    float product9 = input.texcoord1.w * ratio3;
    float sum5 = sum3.x * input.texcoord4.z + input.texcoord4.x;
    float sum6 = ratio3 * input.texcoord4.w + input.texcoord4.y;
    bool condition = ratio3 - ratio3 * ratio3 < 0.0;
    float value6 = frac(input.texcoord0.w * sum3.x);
    float product10 = factor
        * sqrt(tex2Dgrad(g_atlasMap4SmlSampler,
        float2(value6 * input.texcoord4.z + input.texcoord4.x, frac(product9) * input.texcoord4.w + input.texcoord4.y),
        float2(product7, product8), float2(product5, product6)).y);
    float sum7 = min(max(sum5, input.texcoord4.x), sum1.x) - sum5;
    float sum8 = min(max(sum6, input.texcoord4.y), sum1.y) - sum6;
    float product11 = direction
        * ((condition ? 0.0 : 1.0) * ((dot(float2(sum7, sum8), float2(sum7, sum8)) != 0.0 ? 0.0 : 1.0) * product10));
    float value4, value5, value7;
    if (!SimplifiedDeferred)
    {
        float value1 = ceil(g_texObjKind.SampleLevel(SS_FILTER_POINT_ADDRESS_CLAMP_shared, product1, 0.0).w * 255.0);
        float value2 = value1 >= 128.0 ? value1 - 128.0 : value1;
        float value3 = value2 >= 64.0 ? value2 - 64.0 : value2;
        value4 = value3 >= 32.0 ? value3 - 32.0 : value3;
        value5 = float(int(value4) / 8);
    }
    else
    {
        value7 = -product11 * product2;
    }
    if (!SimplifiedDeferred)
    {
        value7 = -(product2 * product11)
            * tex2Dlod(g_bitwiseLUTMapSmlSampler,
            float4(float2(floor(input.texcoord2.w) * 0.003921569, (value4 - value5 * 8.0) * 0.14285715), 0.0, 0.0)).x;
    }
    output.sv_target0 = float4(value7 + 1.0, 0.0, 0.0, 1.0);
    return output;
}

VS_OUTPUT_1 fxo_entry2(VS_INPUT_1 input)
{
    VS_OUTPUT_1 output;
    output.sv_position0 = float4(input.position0.xy, 0.0, 1.0);
    output.texcoord0 = input.texcoord0;
    return output;
}

PS_OUTPUT fxo_entry3(VS_OUTPUT_1 input)
{
    PS_OUTPUT output;
    output.sv_target0 = tex2Dlod(smpSourceSampler,
        float4(saturate(input.texcoord0) * g_texSourceDRRParams.xy, 0.0, 0.0)).w;
    return output;
}

PS_OUTPUT fxo_entry4(VS_OUTPUT input)
{
    PS_OUTPUT output;
    int value = int(round(input.texcoord4.z));
    bool3 condition = value == int3(3, 1, 2);
    float3 value1 = condition ? 1.0 : 0.0;
    float2 value2 = condition.xy ? 0.0 : value1.yz;
    bool condition1 = value != 0;
    output.sv_target0 = float4(condition1 ? value2.x : 0.0, condition1 ? value1.x : 0.0, condition1
        ? (condition.x ? 0.0 : value2.y) : 1.0, 0.2);
    return output;
}

PS_OUTPUT fxo_entry5(VS_OUTPUT input)
{
    PS_OUTPUT output;
    float dotProduct = dot(input.texcoord4.x.xx, input.texcoord4.y.xx);
    output.sv_target0 = float4(saturate(dotProduct), max(1.0 - abs(dotProduct - 1.0), 0.0), 0.0, 1.0);
    return output;
}

PS_OUTPUT fxo_entry6(VS_OUTPUT input)
{
    PS_OUTPUT output;
    int value = int(floor(input.texcoord4.w));
    bool2 condition = value == int2(-1, 1);
    bool condition1 = condition.y && false;
    bool condition2 = value != 0;
    output.sv_target0 = float4(condition.x ? 0.0 : condition2 ? (condition.y ? 1.0 : 0.0) : 0.0,
        asfloat(condition.x ? 0 : condition2 ? (condition1 ? -1 : 0) : 1065353216),
        asfloat(condition.x ? 1065353216 : (condition2 ? condition1 : false) ? -1 : 0), 1.0);
    return output;
}

VS_OUTPUT_2 fxo_entry7(VS_INPUT input)
{
    VS_OUTPUT_2 output;
    uint value = uint(input.texcoord4);
    float row0 = g_decalInstancingStream[value].row0.w;
    int value1 = (0.0 < row0 ? 1 : 0) + (row0 < 0.0 ? -1 : 0);
    float3 row01 = g_decalInstancingStream[value].row0.xyz;
    float3 product = float(value1) * sqrt(1.0 - min(dot(row01, row01), 1.0)) * row01;
    float2 product1 = row01.xy * row01.yz;
    float2 sum = product1 - product.zx;
    float2 sum1 = sum * 2.0;
    float product2 = row01.x * row01.z;
    float sum2 = product2 + product.y;
    float row2 = g_decalInstancingStream[value].row2.x;
    float sum4 = row2 * 2.0;
    float product4 = sum2 * 2.0 * sum4;
    float product6 = sum1.x * sum4;
    float sum5 = product2 - product.y;
    float2 sum6 = product1 + product.zx;
    float2 sum7 = sum6 * 2.0;
    float sum8 = sum5 * 2.0;
    float row21 = g_decalInstancingStream[value].row2.y;
    float product8 = sum7.x * row21;
    float product9 = sum1.y * row21;
    float3 product3 = row01 * row01;
    float2 sum3 = 1.0 - (row01.xy * row01.xy + product3.z) * 2.0;
    float product5 = sum3.y * sum4;
    float product7 = sum3.x * row21;
    float sum9 = 1.0 - (product3.y + product3.x) * 2.0;
    float row22 = g_decalInstancingStream[value].row2.z;
    float4 value2 = floor(g_decalInstancingStream[value].row4);
    float2 blended = lerp(value2.zw * 0.003921569, value2.xy * 0.003921569, input.texcoord0.y);
    output.sv_position0 = mul(float4(float3(dot(float4(input.position0, 1.0),
        float4(product5, product8, sum8 * row22, g_decalInstancingStream[value].row1.x)),
        dot(float4(input.position0, 1.0),
        float4(product6, product7, sum7.y * row22, g_decalInstancingStream[value].row1.y)),
        dot(float4(input.position0, 1.0),
        float4(product4, product9, sum9 * row22, g_decalInstancingStream[value].row1.z))), 1.0), g_viewProjMat);
    output.texcoord0 = float4(input.position0.xz, pow(lerp(blended.y, blended.x, input.texcoord0.x), 0.3), 0.0);
    output.texcoord1 = 0.0;
    output.texcoord2 = 0.0;
    return output;
}

PS_OUTPUT fxo_entry8(VS_OUTPUT_2 input)
{
    PS_OUTPUT output;
    float4 transformed = mul(float4(input.texcoord1.xyz, 1.0), g_vtHeightMapFrustum0IndirectionTexMat);
    float2 sum = transformed.xy - floor(transformed.xy);
    bool2 condition = saturate(transformed.zw) == transformed.zw;
    float4 vtHeightMapFrustum0IndirectionTextureXyzw;
    if (condition.y && condition.x)
    {
        vtHeightMapFrustum0IndirectionTextureXyzw = tex2Dlod(g_vtHeightMapIndirectionTexture0Sampler,
            float4(sum, 0.0, 0.0));
    }
    else
    {
        vtHeightMapFrustum0IndirectionTextureXyzw = 0.0;
    }
    float value;
    if (vtHeightMapFrustum0IndirectionTextureXyzw.w != 0.0)
    {
        float factor = saturate(frac((g_vtParams.x + 65536.0 - vtHeightMapFrustum0IndirectionTextureXyzw.z)
            * 0.000015259022) * g_vtParams.z * 300000.0);
        value = factor * (tex2Dlod(g_vtHeightMapAtlas0TextureSmlOrigSampler,
            float4(floor(abs(vtHeightMapFrustum0IndirectionTextureXyzw.w)) * g_vtHeightMapAtlas0Params.xy * sum
            + vtHeightMapFrustum0IndirectionTextureXyzw.xy, 0.0, 0.0)).z - 1.0) + 1.0;
    }
    else
    {
        value = 1.0;
    }
    output.sv_target0 = value * ((1.0 - saturate(abs(input.texcoord0.x) * 2.0 - 0.2)) * input.texcoord0.z);
    return output;
}

VS_OUTPUT fxo_entry9(VS_INPUT input)
{
    VS_OUTPUT output;
    uint value = uint(input.texcoord4);
    float row0 = g_decalInstancingStream[value].row0.w;
    int value1 = (0.0 < row0 ? 1 : 0) + (row0 < 0.0 ? -1 : 0);
    float3 row01 = g_decalInstancingStream[value].row0.xyz;
    float3 product = float(value1) * sqrt(1.0 - min(dot(row01, row01), 1.0)) * row01;
    float2 product1 = row01.xy * row01.yz;
    float2 sum = product1 - product.zx;
    float2 sum1 = sum * 2.0;
    float product2 = row01.x * row01.z;
    float sum2 = product2 + product.y;
    float sum3 = sum2 * 2.0;
    float row2 = g_decalInstancingStream[value].row2.x;
    float product5 = sum1.x * row2;
    float product6 = sum3 * row2;
    float3 row1 = g_decalInstancingStream[value].row1.xyz;
    float2 sum5 = product1 + product.zx;
    float sum6 = product2 - product.y;
    float sum7 = sum6 * 2.0;
    float2 sum8 = sum5 * 2.0;
    float row21 = g_decalInstancingStream[value].row2.y;
    float product7 = sum8.x * row21;
    float product8 = sum1.y * row21;
    float3 product3 = row01 * row01;
    float2 sum4 = 1.0 - (row01.xy * row01.xy + product3.z) * 2.0;
    float product4 = sum4.y * row2;
    float product9 = sum4.x * row21;
    float sum9 = 1.0 - (product3.y + product3.x) * 2.0;
    float row22 = g_decalInstancingStream[value].row2.z;
    float ratio = 1.0 / row22;
    float ratio1 = 2.0 / row2;
    float ratio2 = 2.0 / row21;
    float4 row4 = g_decalInstancingStream[value].row4;
    float4 value2 = floor(row4);
    float2 blended = lerp(value2.zw * 0.003921569, value2.xy * 0.003921569, input.texcoord0.y);
    output.sv_position0 = mul(float4(float3(dot(float4(input.position0, 1.0),
        float4(product4, product7, sum7 * row22, row1.x)),
        dot(float4(input.position0, 1.0), float4(product5, product9, sum8.y * row22, row1.y)),
        dot(float4(input.position0, 1.0), float4(product6, product8, sum9 * row22, row1.z))), 1.0),
        g_jitteredViewProjMat);
    output.texcoord0 = float4(ratio1 * sum4.y, ratio2 * sum8.x, ratio * sum7, g_decalInstancingStream[value].row1.w);
    output.texcoord1 = float4(ratio1 * sum1.x, ratio2 * sum4.x, ratio * sum8.y, g_decalInstancingStream[value].row2.w);
    output.texcoord2 = float4(ratio1 * sum3, ratio2 * sum1.y, ratio * sum9,
        saturate(lerp(blended.y, blended.x, input.texcoord0.x)) * 0.999 + floor(abs(row0)));
    output.texcoord3 = float4(ratio1 * -dot(float3(sum4.y, sum1.x, sum3), row1), ratio2
        * -dot(float3(sum8.x, sum4.x, sum1.y), row1),
        dot(float2(-dot(float3(sum7, sum8.y, sum9), row1), 1.0), float2(ratio, 0.5)), 0.0);
    output.texcoord4 = g_decalInstancingStream[value].row3;
    output.texcoord5 = (row4 - value2) * 2.004008;
    output.texcoord6 = float4(0.0, 0.0, row2, row21);
    output.texcoord7 = float4(sum4.y, sum1.x, sum3, 1.0);
    output.texcoord8 = float4(-sum7, -sum8.y, -sum9, 0.0);
    output.texcoord9 = 0.0;
    return output;
}

PS_OUTPUT_1 fxo_entry10(VS_OUTPUT input, uniform bool IsRenderingVirtualTexture, uniform bool PbsReady,
    uniform bool SimplifiedDeferred)
{
    PS_OUTPUT_1 output;
    float2 product1 = input.sv_position0.xy * g_screen.zw;
    float2 sum2 = input.texcoord4.zw + input.texcoord4.xy;
    float3 sum3 = input.texcoord7.xyz * input.texcoord8.yzx - input.texcoord7.yzx * input.texcoord8.xyz;
    output.sv_target3.xyz = 0.0;
    float product, value, value4;
    float2 product4, product5;
    float3 direction, ratio2, value7, value8, product6;
    int value5;
    if (!IsRenderingVirtualTexture)
    {
        product = frac(input.texcoord2.w) * 1.001001;
        float4 product2 = (input.sv_position0.xyxy + float4(1.0, 0.0, 0.0, 1.0)) * g_screen.zwzw;
        float2 product3 = (input.sv_position0.xy - 1.0) * g_screen.zw;
        float value6 = trunc(g_depthMipSkip);
        float hierarchicalZMapX;
        if (SimplifiedDeferred)
        {
            hierarchicalZMapX = tex2Dlod(g_hierarchicalZMapSampler, float4(product2.xy, 0.0, value6)).x;
        }
        else
        {
            hierarchicalZMapX = g_hierarchicalZMap.SampleLevel(SS_FILTER_POINT_ADDRESS_CLAMP_shared, product2.xy,
                value6).x;
        }
        float4 sum = product2 / g_DRRParams.xyxy - g_TAAParams.xyxy;
        float hierarchicalZMapX1;
        if (SimplifiedDeferred)
        {
            hierarchicalZMapX1 = tex2Dlod(g_hierarchicalZMapSampler, float4(product2.zw, 0.0, value6)).x;
        }
        else
        {
            hierarchicalZMapX1 = g_hierarchicalZMap.SampleLevel(SS_FILTER_POINT_ADDRESS_CLAMP_shared, product2.zw,
                value6).x;
        }
        float hierarchicalZMapX2;
        if (SimplifiedDeferred)
        {
            hierarchicalZMapX2 = tex2Dlod(g_hierarchicalZMapSampler,
                float4(float2(product3.x, product2.y), 0.0, value6)).x;
        }
        else
        {
            hierarchicalZMapX2 = g_hierarchicalZMap.SampleLevel(SS_FILTER_POINT_ADDRESS_CLAMP_shared,
                float2(product3.x, product2.y), value6).x;
        }
        float2 sum1 = product3 / g_DRRParams.xy - g_TAAParams.xy;
        float hierarchicalZMapX3;
        if (SimplifiedDeferred)
        {
            hierarchicalZMapX3 = tex2Dlod(g_hierarchicalZMapSampler,
                float4(float2(product2.z, product3.y), 0.0, value6)).x;
        }
        else
        {
            hierarchicalZMapX3 = g_hierarchicalZMap.SampleLevel(SS_FILTER_POINT_ADDRESS_CLAMP_shared,
                float2(product2.z, product3.y), value6).x;
        }
        float hierarchicalZMapX4;
        if (SimplifiedDeferred)
        {
            hierarchicalZMapX4 = tex2Dlod(g_hierarchicalZMapSampler, float4(product1, 0.0, value6)).x;
        }
        else
        {
            hierarchicalZMapX4 = g_hierarchicalZMap.SampleLevel(SS_FILTER_POINT_ADDRESS_CLAMP_shared, product1,
                value6).x;
        }
        direction = normalize(input.texcoord8.xyz);
        float4 transformed1 = mul(float4(float3(sum.xy, 1.0 / abs(hierarchicalZMapX)), 1.0), g_worldReconstructionMat);
        float3 ratio = transformed1.xyz / transformed1.w;
        product4 = (ratio.x * input.texcoord0.xy
            + (ratio.y * input.texcoord1.xy + (ratio.z * input.texcoord2.xy + input.texcoord3.xy))) * float2(0.5, -0.5);
        float4 transformed2 = mul(float4(float3(sum.zw, 1.0 / abs(hierarchicalZMapX1)), 1.0), g_worldReconstructionMat);
        float3 ratio1 = transformed2.xyz / transformed2.w;
        product5 = (ratio1.x * input.texcoord0.xy
            + (ratio1.y * input.texcoord1.xy + (ratio1.z * input.texcoord2.xy + input.texcoord3.xy)))
            * float2(0.5, -0.5);
        float4 transformed3 = mul(float4(float3(sum1.x, sum.y, 1.0 / abs(hierarchicalZMapX2)), 1.0),
            g_worldReconstructionMat);
        float4 transformed4 = mul(float4(float3(sum.z, sum1.y, 1.0 / abs(hierarchicalZMapX3)), 1.0),
            g_worldReconstructionMat);
        float4 transformed5 = mul(float4(float3(product1 / g_DRRParams.xy - g_TAAParams.xy, 1.0
            / abs(hierarchicalZMapX4)), 1.0), g_worldReconstructionMat);
        ratio2 = transformed5.xyz / transformed5.w;
        float3 sum7 = ratio - ratio2;
        float3 sum8 = ratio2 - transformed3.xyz / transformed3.w;
        value7 = dot(sum7, input.texcoord8.xyz) < dot(sum8, input.texcoord8.xyz) ? sum7 : sum8;
        float3 sum9 = ratio1 - ratio2;
        float3 sum10 = ratio2 - transformed4.xyz / transformed4.w;
        value8 = dot(sum9, input.texcoord8.xyz) < dot(sum10, input.texcoord8.xyz) ? sum9 : sum10;
        product6 = value8 * value7.yzx;
        if (!SimplifiedDeferred)
        {
            value = floor(input.texcoord2.w);
            float value1 = ceil(g_texObjKind.SampleLevel(SS_FILTER_POINT_ADDRESS_CLAMP_shared, product1, 0.0).w
                * 255.0);
            float value2 = value1 >= 128.0 ? value1 - 128.0 : value1;
            float value3 = value2 >= 64.0 ? value2 - 64.0 : value2;
            value4 = value3 >= 32.0 ? value3 - 32.0 : value3;
            value5 = int(value4) / 8;
        }
    }
    else
    {
        float4 transformed = mul(float4(float3(product1 * float2(2.0, -2.0) + float2(-1.0, 1.0),
            tex2Dlod(g_depthSampler, float4(product1, 0.0, 0.0)).x), 1.0), g_invViewProjMat);
        ratio2 = transformed.xyz / transformed.w;
    }
    float3 sum4 = ratio2.x * input.texcoord0.xyz
        + (ratio2.y * input.texcoord1.xyz + (ratio2.z * input.texcoord2.xyz + input.texcoord3.xyz));
    float2 sum5 = sum4.xy * float2(0.5, -0.5) + 0.5;
    float2 blended = lerp(input.texcoord5.xy, input.texcoord5.zw, sum5.x);
    float sum6 = 1.0 - blended.x - blended.y;
    float ratio3 = (sum5.y - blended.x) / sum6;
    float value9 = ratio3 - ratio3 * ratio3 < 0.0 ? 0.0 : 1.0;
    float product7 = sum5.x * input.texcoord0.w;
    float product8 = ratio3 * input.texcoord1.w;
    float sum11 = frac(product7) * input.texcoord4.z + input.texcoord4.x;
    float sum12 = frac(product8) * input.texcoord4.w + input.texcoord4.y;
    float sum15 = sum4.z * 2.0;
    float sum16 = sum5.x * input.texcoord4.z + input.texcoord4.x;
    float sum17 = ratio3 * input.texcoord4.w + input.texcoord4.y;
    float sum18 = min(sum2.x, max(sum16, input.texcoord4.x)) - sum16;
    float sum19 = min(sum2.y, max(sum17, input.texcoord4.y)) - sum17;
    float sum13, value10, sum14;
    if (IsRenderingVirtualTexture)
    {
        sum13 = product7 * input.texcoord4.z + input.texcoord4.x;
        sum14 = product8 * input.texcoord4.w + input.texcoord4.y;
        value10 = ddx(sum13);
    }
    else
    {
        value10 = input.texcoord0.w * ((product4.x + 0.5 - sum5.x) * abs(input.texcoord6.x));
    }
    float value11;
    if (IsRenderingVirtualTexture)
    {
        value11 = ddx(sum14);
    }
    else
    {
        value11 = input.texcoord1.w * (((product4.y - blended.x + 0.5) / sum6 - ratio3) * abs(input.texcoord6.y));
    }
    float value12;
    if (IsRenderingVirtualTexture)
    {
        value12 = ddy(sum13);
    }
    else
    {
        value12 = input.texcoord0.w * ((product5.x + 0.5 - sum5.x) * abs(input.texcoord6.x));
    }
    float value13;
    if (IsRenderingVirtualTexture)
    {
        value13 = ddy(sum14);
    }
    else
    {
        value13 = input.texcoord1.w * (((product5.y - blended.x + 0.5) / sum6 - ratio3) * abs(input.texcoord6.y));
    }
    float4 map1Sample = tex2Dgrad(g_atlasMap1SmlSampler, float2(sum11, sum12), float2(value10, value11),
        float2(value12, value13));
    float product9 = value9 * (saturate(sum15) * map1Sample.w
        * (dot(float2(sum18, sum19), float2(sum18, sum19)) != 0.0 ? 0.0 : 1.0));
    float4 map2Sample = tex2Dgrad(g_atlasMap2SmlSampler, float2(sum11, sum12), float2(value10, value11),
        float2(value12, value13));
    float map2W;
    if (PbsReady)
    {
        map2W = map2Sample.w;
    }
    else
    {
        map2W = map2Sample.x;
    }
    float sum20 = map2W * 2.0 - 1.0;
    float sum21 = map2Sample.y * 2.0 - 1.0;
    if (!PbsReady)
    {
        sum21 = -sum21;
    }
    float value14 = min(dot(float2(sum20, sum21), float2(sum20, sum21)), 1.0);
    output.sv_target1.xyz = normalize(sqrt(1.0 - value14) * input.texcoord8.xyz
        + (sum20 * input.texcoord7.xyz + sum3.yzx * sum21)) * 0.5 + 0.5;
    float product10, product11;
    if (IsRenderingVirtualTexture)
    {
        output.sv_target3.w = product9;
    }
    else
    {
        output.sv_target3.w = 0.0;
        product10 = product * (saturate(dot(normalize(value7.yzx * value8.zxy - product6.yzx), direction) * 2.0 - 1.0)
            * product9);
        if (!SimplifiedDeferred)
        {
            product11 = product10 * tex2Dlod(g_bitwiseLUTMapSmlSampler,
                float4(float2(value * 0.003921569, (value4 - float(value5) * 8.0) * 0.14285715), 0.0, 0.0)).x;
        }
    }
    if (IsRenderingVirtualTexture)
    {
        if (product9 < 0.001)
        {
            discard;
        }
    }
    else if (SimplifiedDeferred)
    {
        if (product10 < 0.001)
        {
            discard;
        }
    }
    else if (product11 < 0.001)
    {
        discard;
    }
    float product12;
    float3 sum22;
    float4 map3Sample;
    if (!PbsReady)
    {
        sum22 = g_albedoConversions.y * pow(map1Sample.xyz, g_albedoConversions.z) + g_albedoConversions.x;
        if (!IsRenderingVirtualTexture)
        {
            product12 = (map1Sample.z + (map1Sample.y + map1Sample.x)) * g_metallicConversions.w;
        }
    }
    else
    {
        map3Sample = tex2Dgrad(g_atlasMap3SmlSampler, float2(sum11, sum12), float2(value10, value11),
            float2(value12, value13));
        if (IsRenderingVirtualTexture)
        {
            output.sv_target0.x = map3Sample.x;
        }
    }
    if (IsRenderingVirtualTexture && !PbsReady)
    {
        output.sv_target0.x = 0.0;
    }
    else if (!IsRenderingVirtualTexture)
    {
        if (PbsReady)
        {
            output.sv_target0.x = saturate(map3Sample.x * 3.0 - 2.0) * 0.23137255;
        }
        else
        {
            output.sv_target0.x = pow(saturate(product12), g_glossConversions.w)
                * pow(saturate(pow(map2Sample.w, g_metallicConversions.z) * g_metallicConversions.y
                + g_metallicConversions.x), 0.45);
        }
    }
    if (!PbsReady)
    {
        output.sv_target0.y = pow(pow(map2Sample.w, g_glossConversions.z) * g_glossConversions.y
            + g_glossConversions.x, 0.625);
    }
    else
    {
        output.sv_target0.y = map3Sample.y;
        if (IsRenderingVirtualTexture)
        {
            output.sv_target0.z = map3Sample.w;
        }
    }
    if (!IsRenderingVirtualTexture || !PbsReady)
    {
        output.sv_target0.z = 0.0;
    }
    if (IsRenderingVirtualTexture)
    {
        output.sv_target0.w = product9;
    }
    else if (SimplifiedDeferred)
    {
        output.sv_target0.w = product10;
    }
    else
    {
        output.sv_target0.w = product11;
        output.sv_target1.w = product11;
    }
    if (IsRenderingVirtualTexture)
    {
        output.sv_target1.w = product9;
    }
    else if (SimplifiedDeferred)
    {
        output.sv_target1.w = product10;
    }
    if (PbsReady)
    {
        output.sv_target2.xyz = map1Sample.xyz;
    }
    else
    {
        output.sv_target2.xyz = max(lerp(sum22, dot(sum22, float3(0.2125, 0.7154, 0.0721)), -g_albedoConversions.w),
            0.0);
    }
    if (IsRenderingVirtualTexture)
    {
        output.sv_target2.w = product9;
    }
    else if (SimplifiedDeferred)
    {
        output.sv_target2.w = product10;
    }
    else
    {
        output.sv_target2.w = product11;
    }
    return output;
}

VS_OUTPUT fxo_entry11(VS_INPUT input)
{
    VS_OUTPUT output;
    uint value = uint(input.texcoord4);
    float row0 = g_decalInstancingStream[value].row0.w;
    int value1 = (0.0 < row0 ? 1 : 0) + (row0 < 0.0 ? -1 : 0);
    float3 row01 = g_decalInstancingStream[value].row0.xyz;
    float3 product = float(value1) * sqrt(1.0 - min(dot(row01, row01), 1.0)) * row01;
    float2 product1 = row01.xy * row01.yz;
    float2 sum = product1 - product.zx;
    float2 sum1 = sum * 2.0;
    float2 sum2 = product1 + product.zx;
    float2 sum3 = sum2 * 2.0;
    float row2 = g_decalInstancingStream[value].row2.y;
    float product3 = sum3.x * row2;
    float product4 = sum1.y * row2;
    float3 row1 = g_decalInstancingStream[value].row1.xyz;
    float product6 = row01.x * row01.z;
    float sum5 = product6 + product.y;
    float sum6 = product6 - product.y;
    float sum7 = sum6 * 2.0;
    float sum8 = sum5 * 2.0;
    float row21 = g_decalInstancingStream[value].row2.x;
    float product8 = sum1.x * row21;
    float product9 = sum8 * row21;
    float3 product2 = row01 * row01;
    float2 sum4 = 1.0 - (row01.xy * row01.xy + product2.z) * 2.0;
    float product5 = sum4.x * row2;
    float product7 = sum4.y * row21;
    float sum9 = 1.0 - (product2.y + product2.x) * 2.0;
    float row22 = g_decalInstancingStream[value].row2.z;
    float ratio = 1.0 / row22;
    float ratio1 = 2.0 / row21;
    float ratio2 = 2.0 / row2;
    float4 row4 = g_decalInstancingStream[value].row4;
    float4 value2 = floor(row4);
    float2 blended = lerp(value2.zw * 0.003921569, value2.xy * 0.003921569, input.texcoord0.y);
    float sum10 = 1.0 + g_decalInstancingStream[value].customField0.x;
    output.sv_position0 = mul(float4(float3(dot(float4(input.position0, 1.0),
        float4(product7, product3, sum7 * row22, row1.x)),
        dot(float4(input.position0, 1.0), float4(product8, product5, sum3.y * row22, row1.y)),
        dot(float4(input.position0, 1.0), float4(product9, product4, sum9 * row22, row1.z))), 1.0),
        g_jitteredViewProjMat);
    output.texcoord0 = float4(ratio1 * sum4.y, ratio2 * sum3.x, ratio * sum7, g_decalInstancingStream[value].row1.w);
    output.texcoord1 = float4(ratio1 * sum1.x, ratio2 * sum4.x, ratio * sum3.y, g_decalInstancingStream[value].row2.w);
    output.texcoord2 = float4(ratio1 * sum8, ratio2 * sum1.y, ratio * sum9,
        saturate(lerp(blended.y, blended.x, input.texcoord0.x)) * 0.999 + floor(abs(row0)));
    output.texcoord3 = float4(ratio1 * -dot(float3(sum4.y, sum1.x, sum8), row1), ratio2
        * -dot(float3(sum3.x, sum4.x, sum1.y), row1),
        dot(float2(-dot(float3(sum7, sum3.y, sum9), row1), 1.0), float2(ratio, 0.5)),
        g_decalInstancingStream[value].customField0.y);
    output.texcoord4 = g_decalInstancingStream[value].row3;
    output.texcoord5 = (row4 - value2) * 2.004008;
    output.texcoord6 = float4(0.0, 0.0, row21, row2);
    output.texcoord7 = float4(sum4.y, sum1.x, sum8, g_decalInstancingStream[value].customField0.z < 0.5 ? -sum10
        : sum10);
    output.texcoord8 = float4(-sum7, -sum3.y, -sum9, g_decalInstancingStream[value].customField0.w);
    output.texcoord9 = 0.0;
    return output;
}

PS_OUTPUT_1 fxo_entry12(VS_OUTPUT input, uniform bool PbsReady, uniform bool SimplifiedDeferred)
{
    PS_OUTPUT_1 output;
    float2 product = input.sv_position0.xy * g_screen.zw;
    float4 transformed = mul(float4(float3(product * float2(2.0, -2.0) + float2(-1.0, 1.0),
        tex2Dlod(g_depthSampler, float4(product, 0.0, 0.0)).x), 1.0), g_invViewProjMat);
    float3 ratio = transformed.xyz / transformed.w;
    float3 sum = ratio.x * input.texcoord0.xyz
        + (ratio.y * input.texcoord1.xyz + (ratio.z * input.texcoord2.xyz + input.texcoord3.xyz));
    float2 sum1 = sum.xy * float2(0.5, -0.5) + 0.5;
    float2 blended = lerp(input.texcoord5.xy, input.texcoord5.zw, sum1.x);
    float ratio1 = (sum1.y - blended.x) / (1.0 - blended.x - blended.y);
    float value = ratio1 - ratio1 * ratio1 < 0.0 ? 0.0 : 1.0;
    float product1 = sum1.x * input.texcoord0.w;
    float product2 = ratio1 * input.texcoord1.w;
    float sum2 = frac(product1) * input.texcoord4.z + input.texcoord4.x;
    float sum3 = frac(product2) * input.texcoord4.w + input.texcoord4.y;
    float sum4 = product1 * input.texcoord4.z + input.texcoord4.x;
    float sum5 = product2 * input.texcoord4.w + input.texcoord4.y;
    float gradientX = ddx(sum4);
    float gradientX1 = ddx(sum5);
    float gradientY = ddy(sum4);
    float gradientY1 = ddy(sum5);
    float4 map1Sample = tex2Dgrad(g_atlasMap1SmlSampler, float2(sum2, sum3), float2(gradientX, gradientX1),
        float2(gradientY, gradientY1));
    float sum6 = sum.z * 2.0;
    float sum7 = sum1.x * input.texcoord4.z + input.texcoord4.x;
    float sum8 = ratio1 * input.texcoord4.w + input.texcoord4.y;
    float2 sum9 = input.texcoord4.zw + input.texcoord4.xy;
    float sum10 = min(sum9.x, max(sum7, input.texcoord4.x)) - sum7;
    float sum11 = min(sum9.y, max(sum8, input.texcoord4.y)) - sum8;
    float product3 = value * (saturate(sum6) * map1Sample.w
        * (dot(float2(sum10, sum11), float2(sum10, sum11)) != 0.0 ? 0.0 : 1.0));
    if (product3 < 0.001)
    {
        discard;
    }
    float3 sum12 = input.texcoord7.xyz * input.texcoord8.yzx - input.texcoord7.yzx * input.texcoord8.xyz;
    bool condition = input.texcoord7.w < 0.0;
    float value1 = condition ? -input.texcoord7.w - 1.0 : input.texcoord7.w - 1.0;
    float4 map2Sample = tex2Dgrad(g_atlasMap2SmlSampler, float2(sum2, sum3), float2(gradientX, gradientX1),
        float2(gradientY, gradientY1));
    float map2W;
    if (PbsReady)
    {
        map2W = map2Sample.w;
    }
    else
    {
        map2W = map2Sample.x;
    }
    float sum13 = map2W * 2.0 - 1.0;
    float sum14 = map2Sample.y * 2.0 - 1.0;
    if (!PbsReady)
    {
        sum14 = -sum14;
    }
    float value2 = min(dot(float2(sum13, sum14), float2(sum13, sum14)), 1.0);
    float value3 = condition ? 1.0 : 0.0;
    output.sv_target0.w = product3;
    output.sv_target1 = float4(normalize(sqrt(1.0 - value2) * input.texcoord8.xyz
        + (sum13 * input.texcoord7.xyz + sum12.yzx * sum14)) * 0.5 + 0.5, product3);
    output.sv_target2.w = product3;
    float3 sum15;
    if (!PbsReady)
    {
        sum15 = g_albedoConversions.y * pow(map1Sample.xyz, g_albedoConversions.z) + g_albedoConversions.x;
    }
    else
    {
        float4 map3Sample = tex2Dgrad(g_atlasMap3SmlSampler, float2(sum2, sum3), float2(gradientX, gradientX1),
            float2(gradientY, gradientY1));
        float product4 = map3Sample.w * input.texcoord8.w;
        value1 += product4 * 0.5;
        output.sv_target0.xyz = float3(map3Sample.xy, product4);
    }
    if (!PbsReady)
    {
        output.sv_target0.xyz = float3(0.0,
            pow(pow(map2Sample.w, g_glossConversions.z) * g_glossConversions.y + g_glossConversions.x, 0.625), 0.0);
        output.sv_target2.xyz = max(lerp(sum15, dot(sum15, float3(0.2125, 0.7154, 0.0721)), -g_albedoConversions.w),
            0.0);
    }
    else
    {
        output.sv_target2.xyz = map1Sample.xyz;
    }
    output.sv_target3 = float4(value3, value1 * value3, value1 - value3 * value1, product3);
    return output;
}

PS_OUTPUT_1 fxo_entry13(VS_OUTPUT input, uniform bool PbsReady, uniform bool SimplifiedDeferred)
{
    PS_OUTPUT_1 output;
    float product = frac(input.texcoord2.w) * 1.001001;
    float3 sum = input.texcoord7.xyz * input.texcoord8.yzx - input.texcoord7.yzx * input.texcoord8.xyz;
    float2 product1 = input.sv_position0.xy * g_screen.zw;
    float4 product2 = (input.sv_position0.xyxy + float4(1.0, 0.0, 0.0, 1.0)) * g_screen.zwzw;
    float2 product3 = (input.sv_position0.xy - 1.0) * g_screen.zw;
    float value6 = trunc(g_depthMipSkip);
    float hierarchicalZMapX;
    if (SimplifiedDeferred)
    {
        hierarchicalZMapX = tex2Dlod(g_hierarchicalZMapSampler, float4(product2.xy, 0.0, value6)).x;
    }
    else
    {
        hierarchicalZMapX = g_hierarchicalZMap.SampleLevel(SS_FILTER_POINT_ADDRESS_CLAMP_shared, product2.xy, value6).x;
    }
    float4 sum1 = product2 / g_DRRParams.xyxy - g_TAAParams.xyxy;
    float hierarchicalZMapX1;
    if (SimplifiedDeferred)
    {
        hierarchicalZMapX1 = tex2Dlod(g_hierarchicalZMapSampler, float4(product2.zw, 0.0, value6)).x;
    }
    else
    {
        hierarchicalZMapX1 = g_hierarchicalZMap.SampleLevel(SS_FILTER_POINT_ADDRESS_CLAMP_shared, product2.zw,
            value6).x;
    }
    float hierarchicalZMapX2;
    if (SimplifiedDeferred)
    {
        hierarchicalZMapX2 = tex2Dlod(g_hierarchicalZMapSampler, float4(float2(product3.x, product2.y), 0.0, value6)).x;
    }
    else
    {
        hierarchicalZMapX2 = g_hierarchicalZMap.SampleLevel(SS_FILTER_POINT_ADDRESS_CLAMP_shared,
            float2(product3.x, product2.y), value6).x;
    }
    float2 sum2 = product3 / g_DRRParams.xy - g_TAAParams.xy;
    float hierarchicalZMapX3;
    if (SimplifiedDeferred)
    {
        hierarchicalZMapX3 = tex2Dlod(g_hierarchicalZMapSampler, float4(float2(product2.z, product3.y), 0.0, value6)).x;
    }
    else
    {
        hierarchicalZMapX3 = g_hierarchicalZMap.SampleLevel(SS_FILTER_POINT_ADDRESS_CLAMP_shared,
            float2(product2.z, product3.y), value6).x;
    }
    float hierarchicalZMapX4;
    if (SimplifiedDeferred)
    {
        hierarchicalZMapX4 = tex2Dlod(g_hierarchicalZMapSampler, float4(product1, 0.0, value6)).x;
    }
    else
    {
        hierarchicalZMapX4 = g_hierarchicalZMap.SampleLevel(SS_FILTER_POINT_ADDRESS_CLAMP_shared, product1, value6).x;
    }
    float product4 = input.texcoord8.w * 0.05;
    float sum3 = product4 - input.texcoord3.w * product4;
    float2 ratio = input.texcoord6.zw / min(input.texcoord6.w, input.texcoord6.z);
    float2 sum4 = input.texcoord4.zw + input.texcoord4.xy;
    output.sv_target0.z = 0.0;
    output.sv_target3 = 0.0;
    float4 transformed = mul(float4(float3(sum1.xy, 1.0 / abs(hierarchicalZMapX)), 1.0), g_worldReconstructionMat);
    float3 ratio1 = transformed.xyz / transformed.w;
    float2 product5 = (ratio1.x * input.texcoord0.xy
        + (ratio1.y * input.texcoord1.xy + (ratio1.z * input.texcoord2.xy + input.texcoord3.xy))) * float2(0.5, -0.5);
    float4 transformed1 = mul(float4(float3(sum1.zw, 1.0 / abs(hierarchicalZMapX1)), 1.0), g_worldReconstructionMat);
    float3 ratio2 = transformed1.xyz / transformed1.w;
    float2 product6 = (ratio2.x * input.texcoord0.xy
        + (ratio2.y * input.texcoord1.xy + (ratio2.z * input.texcoord2.xy + input.texcoord3.xy))) * float2(0.5, -0.5);
    float4 transformed2 = mul(float4(float3(sum2.x, sum1.y, 1.0 / abs(hierarchicalZMapX2)), 1.0),
        g_worldReconstructionMat);
    float4 transformed3 = mul(float4(float3(sum1.z, sum2.y, 1.0 / abs(hierarchicalZMapX3)), 1.0),
        g_worldReconstructionMat);
    float4 transformed4 = mul(float4(float3(product1 / g_DRRParams.xy - g_TAAParams.xy, 1.0 / abs(hierarchicalZMapX4)),
        1.0), g_worldReconstructionMat);
    float3 ratio3 = transformed4.xyz / transformed4.w;
    float3 sum5 = ratio3.x * input.texcoord0.xyz
        + (ratio3.y * input.texcoord1.xyz + (ratio3.z * input.texcoord2.xyz + input.texcoord3.xyz));
    float2 sum6 = sum5.xy * float2(0.5, -0.5) + 0.5;
    float2 blended = lerp(input.texcoord5.xy, input.texcoord5.zw, sum6.x);
    float sum7 = 1.0 - blended.x - blended.y;
    float ratio4 = (sum6.y - blended.x) / sum7;
    float value7 = ratio4 - ratio4 * ratio4 < 0.0 ? 0.0 : 1.0;
    float product7 = input.texcoord0.w * ((product6.x + 0.5 - sum6.x) * abs(input.texcoord6.x));
    float product8 = input.texcoord1.w * (((product6.y - blended.x + 0.5) / sum7 - ratio4) * abs(input.texcoord6.y));
    float product9 = input.texcoord0.w * ((product5.x + 0.5 - sum6.x) * abs(input.texcoord6.x));
    float product10 = input.texcoord1.w * (((product5.y - blended.x + 0.5) / sum7 - ratio4) * abs(input.texcoord6.y));
    float3 sum8 = ratio1 - ratio3;
    float3 sum9 = ratio3 - transformed2.xyz / transformed2.w;
    float3 sum10 = ratio2 - ratio3;
    float3 sum11 = ratio3 - transformed3.xyz / transformed3.w;
    float3 value8 = dot(sum8, input.texcoord8.xyz) < dot(sum9, input.texcoord8.xyz) ? sum8 : sum9;
    float3 value9 = dot(sum10, input.texcoord8.xyz) < dot(sum11, input.texcoord8.xyz) ? sum10 : sum11;
    float factor = saturate(dot(normalize(value8.yzx * value9.zxy - value9.yzx * value8.zxy),
        normalize(input.texcoord8.xyz)) * 2.0 - 1.0);
    float3 direction = normalize(g_cameraPos.xyz - ratio3);
    float3 direction1 = normalize(float3(dot(input.texcoord7.xyz, direction), dot(sum.yzx, direction),
        dot(input.texcoord8.xyz, direction)));
    float ratio5 = 1.0 / trunc(9.0 - direction1.z * 6.0);
    float ratio6 = ratio5 * (input.texcoord0.w * sum3 / ratio.x * -direction1.x) / direction1.z;
    float ratio7 = ratio5 * (input.texcoord1.w * sum3 / ratio.y * -(-direction1.y)) / direction1.z;
    float product11 = input.texcoord0.w * sum6.x;
    float product12 = input.texcoord1.w * ratio4;
    float4 map3Sample = tex2Dgrad(g_atlasMap3SmlSampler,
        float2(frac(product11) * input.texcoord4.z + input.texcoord4.x, frac(product12) * input.texcoord4.w
        + input.texcoord4.y), float2(product9, product10), float2(product7, product8));
    bool condition = map3Sample.w < 1.0;
    float map3W, value10;
    if (condition)
    {
        product11 = sum6.x * input.texcoord0.w + ratio6;
        product12 = ratio4 * input.texcoord1.w + ratio7;
        map3W = tex2Dgrad(g_atlasMap3SmlSampler,
            float2(frac(product11) * input.texcoord4.z + input.texcoord4.x, frac(product12) * input.texcoord4.w
            + input.texcoord4.y), float2(product9, product10), float2(product7, product8)).w;
        value10 = 1.0 - ratio5;
    }
    else
    {
        map3W = map3Sample.w;
        value10 = 1.0;
    }
    bool condition1 = condition && map3W < value10;
    if (condition1)
    {
        product11 += ratio6;
        product12 += ratio7;
        map3W = tex2Dgrad(g_atlasMap3SmlSampler,
            float2(frac(product11) * input.texcoord4.z + input.texcoord4.x, frac(product12) * input.texcoord4.w
            + input.texcoord4.y), float2(product9, product10), float2(product7, product8)).w;
        value10 -= ratio5;
    }
    bool condition2 = condition1 && map3W < value10;
    if (condition2)
    {
        product11 += ratio6;
        product12 += ratio7;
        map3W = tex2Dgrad(g_atlasMap3SmlSampler,
            float2(frac(product11) * input.texcoord4.z + input.texcoord4.x, frac(product12) * input.texcoord4.w
            + input.texcoord4.y), float2(product9, product10), float2(product7, product8)).w;
        value10 -= ratio5;
    }
    bool condition3 = condition2 && map3W < value10;
    if (condition3)
    {
        product11 += ratio6;
        product12 += ratio7;
        map3W = tex2Dgrad(g_atlasMap3SmlSampler,
            float2(frac(product11) * input.texcoord4.z + input.texcoord4.x, frac(product12) * input.texcoord4.w
            + input.texcoord4.y), float2(product9, product10), float2(product7, product8)).w;
        value10 -= ratio5;
    }
    bool condition4 = condition3 && map3W < value10;
    if (condition4)
    {
        product11 += ratio6;
        product12 += ratio7;
        map3W = tex2Dgrad(g_atlasMap3SmlSampler,
            float2(frac(product11) * input.texcoord4.z + input.texcoord4.x, frac(product12) * input.texcoord4.w
            + input.texcoord4.y), float2(product9, product10), float2(product7, product8)).w;
        value10 -= ratio5;
    }
    bool condition5 = condition4 && map3W < value10;
    if (condition5)
    {
        product11 += ratio6;
        product12 += ratio7;
        map3W = tex2Dgrad(g_atlasMap3SmlSampler,
            float2(frac(product11) * input.texcoord4.z + input.texcoord4.x, frac(product12) * input.texcoord4.w
            + input.texcoord4.y), float2(product9, product10), float2(product7, product8)).w;
        value10 -= ratio5;
    }
    bool condition6 = condition5 && map3W < value10;
    if (condition6)
    {
        product11 += ratio6;
        product12 += ratio7;
        map3W = tex2Dgrad(g_atlasMap3SmlSampler,
            float2(frac(product11) * input.texcoord4.z + input.texcoord4.x, frac(product12) * input.texcoord4.w
            + input.texcoord4.y), float2(product9, product10), float2(product7, product8)).w;
        value10 -= ratio5;
    }
    bool condition7 = condition6 && map3W < value10;
    if (condition7)
    {
        product11 += ratio6;
        product12 += ratio7;
        map3W = tex2Dgrad(g_atlasMap3SmlSampler,
            float2(frac(product11) * input.texcoord4.z + input.texcoord4.x, frac(product12) * input.texcoord4.w
            + input.texcoord4.y), float2(product9, product10), float2(product7, product8)).w;
        value10 -= ratio5;
    }
    if (condition7 && map3W < value10)
    {
        product11 += ratio6;
        product12 += ratio7;
        map3W = tex2Dgrad(g_atlasMap3SmlSampler,
            float2(frac(product11) * input.texcoord4.z + input.texcoord4.x, frac(product12) * input.texcoord4.w
            + input.texcoord4.y), float2(product9, product10), float2(product7, product8)).w;
        value10 -= ratio5;
    }
    float value11 = frac(product12 - ratio7);
    float sum12 = frac(product11 - ratio6) * input.texcoord4.z + input.texcoord4.x;
    float sum13 = map3W - value10;
    float ratio8 = sum13 / (sum13
        - (tex2Dgrad(g_atlasMap3SmlSampler, float2(sum12, value11 * input.texcoord4.w + input.texcoord4.y),
        float2(product9, product10), float2(product7, product8)).w - (ratio5 + value10)));
    float sum14 = frac(product11 - ratio8 * ratio6) * input.texcoord4.z + input.texcoord4.x;
    float sum15 = frac(product12 - ratio8 * ratio7) * input.texcoord4.w + input.texcoord4.y;
    float4 map1Sample = tex2Dgrad(g_atlasMap1SmlSampler, float2(sum14, sum15), float2(product9, product10),
        float2(product7, product8));
    float product13 = saturate(sum5.z * 2.0) * map1Sample.w;
    float sum16 = sum6.x * input.texcoord4.z + input.texcoord4.x;
    float sum17 = ratio4 * input.texcoord4.w + input.texcoord4.y;
    float sum18 = min(sum4.x, max(sum16, input.texcoord4.x)) - sum16;
    float sum19 = min(sum4.y, max(sum17, input.texcoord4.y)) - sum17;
    float product14 = product
        * (factor * (value7 * (product13 * (dot(float2(sum18, sum19), float2(sum18, sum19)) != 0.0 ? 0.0 : 1.0))));
    float4 map2Sample = tex2Dgrad(g_atlasMap2SmlSampler, float2(sum14, sum15), float2(product9, product10),
        float2(product7, product8));
    float map2W;
    if (PbsReady)
    {
        map2W = map2Sample.w;
    }
    else
    {
        map2W = map2Sample.x;
    }
    float sum20 = map2W * 2.0 - 1.0;
    float sum21 = map2Sample.y * 2.0 - 1.0;
    if (!PbsReady)
    {
        sum21 = -sum21;
    }
    float value12 = min(dot(float2(sum20, sum21), float2(sum20, sum21)), 1.0);
    output.sv_target1.xyz = normalize(sqrt(1.0 - value12) * input.texcoord8.xyz
        + (sum20 * input.texcoord7.xyz + sum.yzx * sum21)) * 0.5 + 0.5;
    float product15;
    if (!SimplifiedDeferred)
    {
        float value = floor(input.texcoord2.w);
        float value1 = ceil(g_texObjKind.SampleLevel(SS_FILTER_POINT_ADDRESS_CLAMP_shared, product1, 0.0).w * 255.0);
        float value2 = value1 >= 128.0 ? value1 - 128.0 : value1;
        float value3 = value2 >= 64.0 ? value2 - 64.0 : value2;
        float value4 = value3 >= 32.0 ? value3 - 32.0 : value3;
        int value5 = int(value4) / 8;
        product15 = product14 * tex2Dlod(g_bitwiseLUTMapSmlSampler,
            float4(float2(value * 0.003921569, (value4 - float(value5) * 8.0) * 0.14285715), 0.0, 0.0)).x;
    }
    else if (product14 < 0.001)
    {
        discard;
    }
    if (!SimplifiedDeferred)
    {
        if (product15 < 0.001)
        {
            discard;
        }
    }
    float power, product16;
    float3 sum22;
    if (!PbsReady)
    {
        sum22 = g_albedoConversions.y * pow(map1Sample.xyz, g_albedoConversions.z) + g_albedoConversions.x;
        power = pow(pow(map2Sample.w, g_glossConversions.z) * g_glossConversions.y + g_glossConversions.x, 0.625);
        product16 = (map1Sample.z + (map1Sample.y + map1Sample.x)) * g_metallicConversions.w;
    }
    else
    {
        float4 map3Sample1 = tex2Dgrad(g_atlasMap3SmlSampler, float2(sum14, sum15), float2(product9, product10),
            float2(product7, product8));
        output.sv_target0.xy = float2(saturate(map3Sample1.x * 3.0 - 2.0) * 0.23137255, map3Sample1.y);
    }
    if (!PbsReady)
    {
        output.sv_target0.xy = float2(pow(saturate(product16), g_glossConversions.w)
            * pow(saturate(pow(map2Sample.w, g_metallicConversions.z) * g_metallicConversions.y
            + g_metallicConversions.x), 0.45), power);
    }
    if (SimplifiedDeferred)
    {
        output.sv_target0.w = product14;
    }
    else
    {
        output.sv_target0.w = product15;
        output.sv_target1.w = product15;
    }
    if (SimplifiedDeferred)
    {
        output.sv_target1.w = product14;
    }
    if (PbsReady)
    {
        output.sv_target2.xyz = map1Sample.xyz;
    }
    else
    {
        output.sv_target2.xyz = max(lerp(sum22, dot(sum22, float3(0.2125, 0.7154, 0.0721)), -g_albedoConversions.w),
            0.0);
    }
    if (SimplifiedDeferred)
    {
        output.sv_target2.w = product14;
    }
    else
    {
        output.sv_target2.w = product15;
    }
    return output;
}

VS_OUTPUT fxo_entry14(VS_INPUT input)
{
    VS_OUTPUT output;
    uint value = uint(input.texcoord4);
    float row0 = g_decalInstancingStream[value].row0.w;
    int value1 = (0.0 < row0 ? 1 : 0) + (row0 < 0.0 ? -1 : 0);
    float3 row01 = g_decalInstancingStream[value].row0.xyz;
    float3 product = float(value1) * sqrt(1.0 - min(dot(row01, row01), 1.0)) * row01;
    float product1 = row01.x * row01.z;
    float sum = product1 - product.y;
    float sum1 = sum * 2.0;
    float2 product2 = row01.xy * row01.yz;
    float2 sum2 = product2 + product.zx;
    float2 sum3 = sum2 * 2.0;
    float row2 = g_decalInstancingStream[value].row2.z;
    float3 row1 = g_decalInstancingStream[value].row1.xyz;
    float2 sum5 = product2 - product.zx;
    float sum6 = product1 + product.y;
    float sum7 = sum6 * 2.0;
    float2 sum8 = sum5 * 2.0;
    float3 product3 = row01 * row01;
    float sum4 = 1.0 - (product3.y + product3.x) * 2.0;
    float2 sum9 = 1.0 - (row01.xy * row01.xy + product3.z) * 2.0;
    float row21 = g_decalInstancingStream[value].row2.y;
    float row22 = g_decalInstancingStream[value].row2.x;
    float dotProduct = dot(float4(input.position0, 1.0), float4(sum8.x * row22, sum9.x * row21, sum3.y * row2, row1.y));
    float dotProduct1 = dot(float4(input.position0, 1.0), float4(sum9.y * row22, sum3.x * row21, sum1 * row2, row1.x));
    float dotProduct2 = dot(float4(input.position0, 1.0), float4(sum7 * row22, sum8.y * row21, sum4 * row2, row1.z));
    float ratio = 1.0 / row2;
    float ratio1 = 2.0 / row22;
    float ratio2 = 2.0 / row21;
    float4 row4 = g_decalInstancingStream[value].row4;
    float4 value2 = floor(row4);
    float2 blended = lerp(value2.zw * 0.003921569, value2.xy * 0.003921569, input.texcoord0.y);
    output.sv_position0 = mul(float4(float3(dotProduct1, dotProduct, dotProduct2), 1.0), g_jitteredViewProjMat);
    output.texcoord0 = float4(ratio1 * sum9.y, ratio2 * sum3.x, sum1 * ratio, g_decalInstancingStream[value].row1.w);
    output.texcoord1 = float4(ratio1 * sum8.x, ratio2 * sum9.x, sum3.y * ratio, g_decalInstancingStream[value].row2.w);
    output.texcoord2 = float4(ratio1 * sum7, ratio2 * sum8.y, sum4 * ratio,
        saturate(lerp(blended.y, blended.x, input.texcoord0.x)) * 0.999 + floor(abs(row0)));
    output.texcoord3 = float4(ratio1 * -dot(float3(sum9.y, sum8.x, sum7), row1), ratio2
        * -dot(float3(sum3.x, sum9.x, sum8.y), row1),
        dot(float2(-dot(float3(sum1, sum3.y, sum4), row1), 1.0), float2(ratio, 0.5)), 0.0);
    output.texcoord4 = g_decalInstancingStream[value].row3;
    output.texcoord5 = (row4 - value2) * 2.004008;
    output.texcoord6 = float4(g_decalInstancingStream[value].row5.zw * g_decalInstancingStream[value].row5.xy, row22,
        row21);
    output.texcoord7 = float4(sum9.y, sum8.x, sum7, -1.0 - g_decalInstancingStream[value].customField0.w);
    output.texcoord8 = float4(dotProduct1, dotProduct, dotProduct2, g_decalInstancingStream[value].customField0.z);
    output.texcoord9 = float4(g_decalInstancingStream[value].customField0.yx,
        saturate(g_decalInstancingStream[value].customField1.zw) * 0.999
        + floor(999.0 * g_decalInstancingStream[value].customField1.xy));
    return output;
}

PS_OUTPUT_1 fxo_entry15(VS_OUTPUT input, uniform bool IsRenderingVirtualTexture)
{
    PS_OUTPUT_1 output;
    float2 value1 = float2((0.0 < input.texcoord6.xy ? 1 : 0) + (input.texcoord6.xy < 0.0 ? -1 : 0));
    float2 sum = 0.5 - value1 * 0.5;
    float2 value2 = floor(input.texcoord9.zw);
    float2 value3 = frac(input.texcoord9.zw);
    float2 product = value3 * 1.001001;
    float2 product1 = input.sv_position0.xy * g_screen.zw;
    float product5 = -value3.y * 1.001001;
    float2 sum11 = min(max(input.texcoord8.xz, g_atlasDescHM.bound.xy), g_atlasDescHM.bound.zw)
        - g_atlasDescHM.bound.xy;
    float2 sum12 = 1.0 / g_atlasDescHM.grid.zw - 1.0;
    float2 value16 = min(sum12, max(floor(sum11 * g_atlasDescHM.grid.xy), 0.0));
    float2 sum13 = sum11 * g_atlasDescHM.grid.xy - value16;
    float4 atlasIndirectHMSample = tex2Dlod(atlasIndirectHMSampler,
        float4((value16 + 0.5) * g_atlasDescHM.grid.zw, 0.0, 0.0));
    float value17 = floor(atlasIndirectHMSample.x * g_atlasDescHM.grid.z);
    float value18 = floor(atlasIndirectHMSample.x - value17 / g_atlasDescHM.grid.z);
    float product8 = (value18 * g_atlasDescHM.tex.z + g_atlasDescHM.tex.w + 0.5) * g_atlasDescHM.tex.x;
    float product9 = (value17 * g_atlasDescHM.tex.z + g_atlasDescHM.tex.w + 0.5) * g_atlasDescHM.tex.y;
    float sum14 = value17 + 1.0;
    float sum15 = (value18 + 1.0) * g_atlasDescHM.tex.z - g_atlasDescHM.tex.w;
    float4 atlasTilesHMSample = tex2Dlod(atlasTilesHMSampler,
        float4(float2(lerp(product8, (sum15 - 0.5) * g_atlasDescHM.tex.x, sum13.x),
        lerp(product9, (sum14 * g_atlasDescHM.tex.z - g_atlasDescHM.tex.w - 0.5) * g_atlasDescHM.tex.y, sum13.y)), 0.0,
        0.0));
    float4 sum16 = min(max(input.texcoord8.xzxz + float4(0.5, 0.0, 0.0, 0.5), g_atlasDescHM.bound.xyxy),
        g_atlasDescHM.bound.zwzw) - g_atlasDescHM.bound.xyxy;
    float4 value19 = min(sum12.xyxy, max(floor(sum16 * g_atlasDescHM.grid.xyxy), 0.0));
    float4 sum17 = sum16 * g_atlasDescHM.grid.xyxy - value19;
    float4 product10 = (value19 + 0.5) * g_atlasDescHM.grid.zwzw;
    float4 atlasIndirectHMSample1 = tex2Dlod(atlasIndirectHMSampler, float4(product10.xy, 0.0, 0.0));
    float value20 = floor(atlasIndirectHMSample1.x * g_atlasDescHM.grid.z);
    float value21 = floor(atlasIndirectHMSample1.x - value20 / g_atlasDescHM.grid.z);
    float product11 = (value21 * g_atlasDescHM.tex.z + g_atlasDescHM.tex.w + 0.5) * g_atlasDescHM.tex.x;
    float product12 = (value20 * g_atlasDescHM.tex.z + g_atlasDescHM.tex.w + 0.5) * g_atlasDescHM.tex.y;
    float sum18 = (value20 + 1.0) * g_atlasDescHM.tex.z - g_atlasDescHM.tex.w;
    float sum19 = (value21 + 1.0) * g_atlasDescHM.tex.z - g_atlasDescHM.tex.w - 0.5;
    float4 atlasIndirectHMSample2 = tex2Dlod(atlasIndirectHMSampler, float4(product10.zw, 0.0, 0.0));
    float value22 = floor(atlasIndirectHMSample2.x * g_atlasDescHM.grid.z);
    float value23 = floor(atlasIndirectHMSample2.x - value22 / g_atlasDescHM.grid.z);
    float product13 = (value23 * g_atlasDescHM.tex.z + g_atlasDescHM.tex.w + 0.5) * g_atlasDescHM.tex.x;
    float product14 = (value22 * g_atlasDescHM.tex.z + g_atlasDescHM.tex.w + 0.5) * g_atlasDescHM.tex.y;
    float sum20 = (value22 + 1.0) * g_atlasDescHM.tex.z - g_atlasDescHM.tex.w;
    float sum21 = (value23 + 1.0) * g_atlasDescHM.tex.z - g_atlasDescHM.tex.w - 0.5;
    float sum22 = 0.0 - (tex2Dlod(atlasTilesHMSampler,
        float4(float2(lerp(product11, sum19 * g_atlasDescHM.tex.x, sum17.x),
        lerp(product12, (sum18 - 0.5) * g_atlasDescHM.tex.y, sum17.y)), 0.0, 0.0)).x - atlasTilesHMSample.x) * 0.5;
    float sum23 = 0.25 - (input.texcoord8.x - input.texcoord8.x) * 0.0;
    float sum24 = 0.0 - (tex2Dlod(atlasTilesHMSampler,
        float4(float2(lerp(product13, sum21 * g_atlasDescHM.tex.x, sum17.z),
        lerp(product14, (sum20 - 0.5) * g_atlasDescHM.tex.y, sum17.w)), 0.0, 0.0)).x - atlasTilesHMSample.x) * 0.5;
    float3 direction = normalize(float3(sum22, sum23, sum24));
    float3 direction1 = normalize(input.texcoord7.xyz);
    float3 direction2 = normalize(float3(input.texcoord7.y * sum24 - sum23 * input.texcoord7.z, input.texcoord7.z
        * sum22 - sum24 * input.texcoord7.x, input.texcoord7.x * sum23 - sum22 * input.texcoord7.y));
    float3 direction3 = normalize(direction1 - direction * dot(direction, direction1));
    float3 direction4 = normalize(direction3 * dot(direction3, direction2)
        + (direction2 - direction * dot(direction, direction2)));
    bool condition1;
    float value, value7, value25;
    float3 ratio, ratio1, value10;
    float4 transformed2;
    int value8;
    if (!IsRenderingVirtualTexture)
    {
        value = floor(input.texcoord2.w);
        float value4 = ceil(g_texObjKind.SampleLevel(SS_FILTER_POINT_ADDRESS_CLAMP_shared, product1, 0.0).w * 255.0);
        float value5 = value4 >= 128.0 ? value4 - 128.0 : value4;
        float value6 = value5 >= 64.0 ? value5 - 64.0 : value5;
        value7 = value6 >= 32.0 ? value6 - 32.0 : value6;
        value8 = int(value7) / 8;
        float4 product2 = (input.sv_position0.xyxy + float4(1.0, 0.0, 0.0, 1.0)) * g_screen.zwzw;
        float value9 = trunc(g_depthMipSkip);
        float4 sum1 = product2 / g_DRRParams.xyxy - g_TAAParams.xyxy;
        float4 transformed = mul(float4(float3(sum1.xy, 1.0
            / abs(g_hierarchicalZMap.SampleLevel(SS_FILTER_POINT_ADDRESS_CLAMP_shared, product2.xy, value9).x)), 1.0),
            g_worldReconstructionMat);
        ratio = transformed.xyz / transformed.w;
        float4 transformed1 = mul(float4(float3(sum1.zw, 1.0
            / abs(g_hierarchicalZMap.SampleLevel(SS_FILTER_POINT_ADDRESS_CLAMP_shared, product2.zw, value9).x)), 1.0),
            g_worldReconstructionMat);
        ratio1 = transformed1.xyz / transformed1.w;
        transformed2 = mul(float4(float3(product1 / g_DRRParams.xy - g_TAAParams.xy, 1.0
            / abs(g_hierarchicalZMap.SampleLevel(SS_FILTER_POINT_ADDRESS_CLAMP_shared, product1, value9).x)), 1.0),
            g_worldReconstructionMat);
    }
    else
    {
        float4 transformed3 = mul(float4(float3(product1 * float2(2.0, -2.0) + float2(-1.0, 1.0),
            tex2Dlod(g_depthSampler, float4(product1, 0.0, 0.0)).x), 1.0), g_invViewProjMat);
        condition1 = input.texcoord7.w < 0.0;
        value25 = condition1 ? 1.0 : 0.0;
        value10 = transformed3.xyz / transformed3.w;
    }
    if (!IsRenderingVirtualTexture)
    {
        value10 = transformed2.xyz / transformed2.w;
    }
    float2 sum2 = (value10.x * input.texcoord0.xy
        + (value10.y * input.texcoord1.xy + (value10.z * input.texcoord2.xy + input.texcoord3.xy))) * float2(0.5, -0.5)
        + 0.5;
    float2 blended = lerp(input.texcoord5.xy, input.texcoord5.zw, sum2.x);
    float ratio2 = (sum2.y - blended.x) / (1.0 - blended.x - blended.y);
    float value11 = ratio2 - ratio2 * ratio2 < 0.0 ? 0.0 : 1.0;
    float sum3 = value1.x * (sum2.x * input.texcoord0.w + input.texcoord9.x) + sum.x;
    float sum4 = value1.y * (sum2.y * input.texcoord1.w + input.texcoord9.y) + sum.y;
    float sum5 = frac(sum3) * input.texcoord4.z + input.texcoord4.x;
    float sum6 = frac(sum4) * input.texcoord4.w + input.texcoord4.y;
    bool condition = product.y >= sum2.y;
    float blended1 = lerp(value2.x * 0.001001001, value3.x * 1.001001, sum2.y / product.y);
    float blended2 = lerp(product.x, value2.y * 0.001001001, (product5 + sum2.y) / (product5 + 1.0));
    float2 sum9 = sum2 * input.texcoord4.zw + input.texcoord4.xy;
    float2 sum10 = min(input.texcoord4.zw + input.texcoord4.xy, max(sum9, input.texcoord4.xy)) - sum9;
    float sum7, value12, sum8;
    float2 product3, product4;
    if (!IsRenderingVirtualTexture)
    {
        product3 = ((ratio.x * input.texcoord0.xy
            + (ratio.y * input.texcoord1.xy + (ratio.z * input.texcoord2.xy + input.texcoord3.xy))) * float2(0.5, -0.5)
            + 0.5 - sum2) * abs(input.texcoord6.xy);
        product4 = ((ratio1.x * input.texcoord0.xy
            + (ratio1.y * input.texcoord1.xy + (ratio1.z * input.texcoord2.xy + input.texcoord3.xy)))
            * float2(0.5, -0.5) + 0.5 - sum2) * abs(input.texcoord6.xy);
    }
    else
    {
        sum7 = sum3 * input.texcoord4.z + input.texcoord4.x;
        sum8 = sum4 * input.texcoord4.w + input.texcoord4.y;
        value12 = ddx(sum7);
    }
    float value13;
    if (!IsRenderingVirtualTexture)
    {
        value12 = product3.x * input.texcoord0.w;
    }
    else
    {
        value13 = ddx(sum8);
    }
    float value14;
    if (!IsRenderingVirtualTexture)
    {
        value13 = product3.y * input.texcoord1.w;
    }
    else
    {
        value14 = ddy(sum7);
    }
    float value15;
    if (!IsRenderingVirtualTexture)
    {
        value14 = product4.x * input.texcoord0.w;
    }
    else
    {
        value15 = ddy(sum8);
    }
    if (!IsRenderingVirtualTexture)
    {
        value15 = product4.y * input.texcoord1.w;
    }
    float4 map1Sample = tex2Dgrad(g_atlasMap1SmlSampler, float2(sum5, sum6), float2(value12, value13),
        float2(value14, value15));
    float product6 = value11
        * ((dot(sum10, sum10) != 0.0 ? 0.0 : 1.0) * ((condition ? blended1 : blended2) * map1Sample.w));
    float2 sum25 = tex2Dgrad(g_atlasMap2SmlSampler, float2(sum5, sum6), float2(value12, value13),
        float2(value14, value15)).yw * 2.0 - 1.0;
    float value24 = min(dot(sum25.yx, sum25.yx), 1.0);
    float4 map3Sample = tex2Dgrad(g_atlasMap3SmlSampler, float2(sum5, sum6), float2(value12, value13),
        float2(value14, value15));
    output.sv_target0.y = map3Sample.y;
    output.sv_target1.xyz = normalize(sqrt(1.0 - value24) * direction + (sum25.y * direction3 + direction4 * sum25.x))
        * 0.5 + 0.5;
    output.sv_target2.xyz = map1Sample.xyz;
    float product7, product15, sum26;
    if (!IsRenderingVirtualTexture)
    {
        product7 = product6 * tex2Dlod(g_bitwiseLUTMapSmlSampler,
            float4(float2(value * 0.003921569, (value7 - float(value8) * 8.0) * 0.14285715), 0.0, 0.0)).x;
    }
    else
    {
        if (product6 < 0.001)
        {
            discard;
        }
        product15 = map3Sample.w * input.texcoord8.w;
        sum26 = product15 * 0.5 + (condition1 ? -input.texcoord7.w - 1.0 : input.texcoord7.w - 1.0);
    }
    if (!IsRenderingVirtualTexture)
    {
        if (product7 < 0.001)
        {
            discard;
        }
        output.sv_target0.xzw = float3(saturate(map3Sample.x * 3.0 - 2.0) * 0.23137255, 0.0, product7);
    }
    else
    {
        output.sv_target0.xzw = float3(map3Sample.x, product15, product6);
        output.sv_target1.w = product6;
    }
    if (!IsRenderingVirtualTexture)
    {
        output.sv_target1.w = product7;
        output.sv_target2.w = product7;
    }
    else
    {
        output.sv_target2.w = product6;
        output.sv_target3 = float4(value25, sum26 * value25, sum26 - value25 * sum26, product6);
    }
    if (!IsRenderingVirtualTexture)
    {
        output.sv_target3 = 0.0;
    }
    return output;
}

VS_OUTPUT_3 fxo_entry16(VS_INPUT_2 input)
{
    VS_OUTPUT_3 output;
    uint value = input.tangent0 >> 8u & 255u;
    uint value1 = input.tangent0 >> 16u & 255u;
    uint value2 = uint(input.texcoord4);
    float2 row3 = g_decalInstancingStream[value2].row3.zw;
    output.sv_position0 = input.position0.w * g_viewProjMat[3] + mul(input.position0.xyz, (float3x4)g_viewProjMat);
    output.texcoord0 = float4(input.position0.xyz, input.color0.w);
    output.texcoord1 = float3(float(input.tangent0 & 255u) * 0.007874016 - 1.0, float(value) * 0.007874016 - 1.0,
        float(value1) * 0.007874016 - 1.0);
    output.texcoord2 = float4(input.texcoord0, input.texcoord0 * row3);
    output.texcoord3 = float4(g_decalInstancingStream[value2].row3.xy, row3);
    output.texcoord4 = input.color0.xy;
    return output;
}

PS_OUTPUT_1 fxo_entry17(VS_OUTPUT_3 input)
{
    PS_OUTPUT_1 output;
    float2 sum = frac(input.texcoord2.xy) * input.texcoord3.zw + input.texcoord3.xy;
    float2 gradientX = ddx(input.texcoord2.zw);
    float2 gradientY = ddy(input.texcoord2.zw);
    float4 map1Sample = tex2Dgrad(g_atlasMap1SmlSampler, sum, gradientX, gradientY);
    float2 sum1 = min(input.texcoord3.zw + input.texcoord3.xy, max(sum, input.texcoord3.xy)) - sum;
    float product = (dot(sum1, sum1) != 0.0 ? 0.0 : input.texcoord0.w) * map1Sample.w;
    if (product < 0.001)
    {
        discard;
    }
    float2 sum2 = min(max(input.texcoord0.xz, g_atlasDescHM.bound.xy), g_atlasDescHM.bound.zw) - g_atlasDescHM.bound.xy;
    float2 sum3 = 1.0 / g_atlasDescHM.grid.zw - 1.0;
    float2 value = min(sum3, max(floor(sum2 * g_atlasDescHM.grid.xy), 0.0));
    float2 sum4 = sum2 * g_atlasDescHM.grid.xy - value;
    float4 atlasIndirectHMSample = tex2Dlod(atlasIndirectHMSampler,
        float4((value + 0.5) * g_atlasDescHM.grid.zw, 0.0, 0.0));
    float value1 = floor(atlasIndirectHMSample.x * g_atlasDescHM.grid.z);
    float value2 = floor(atlasIndirectHMSample.x - value1 / g_atlasDescHM.grid.z);
    float product1 = (value2 * g_atlasDescHM.tex.z + g_atlasDescHM.tex.w + 0.5) * g_atlasDescHM.tex.x;
    float product2 = (value1 * g_atlasDescHM.tex.z + g_atlasDescHM.tex.w + 0.5) * g_atlasDescHM.tex.y;
    float sum5 = value1 + 1.0;
    float sum6 = (value2 + 1.0) * g_atlasDescHM.tex.z - g_atlasDescHM.tex.w;
    float4 atlasTilesHMSample = tex2Dlod(atlasTilesHMSampler,
        float4(float2(lerp(product1, (sum6 - 0.5) * g_atlasDescHM.tex.x, sum4.x),
        lerp(product2, (sum5 * g_atlasDescHM.tex.z - g_atlasDescHM.tex.w - 0.5) * g_atlasDescHM.tex.y, sum4.y)), 0.0,
        0.0));
    float4 sum7 = min(max(input.texcoord0.xzxz + float4(0.5, 0.0, 0.0, 0.5), g_atlasDescHM.bound.xyxy),
        g_atlasDescHM.bound.zwzw) - g_atlasDescHM.bound.xyxy;
    float4 value3 = min(sum3.xyxy, max(floor(sum7 * g_atlasDescHM.grid.xyxy), 0.0));
    float4 sum8 = sum7 * g_atlasDescHM.grid.xyxy - value3;
    float4 product3 = (value3 + 0.5) * g_atlasDescHM.grid.zwzw;
    float4 atlasIndirectHMSample1 = tex2Dlod(atlasIndirectHMSampler, float4(product3.xy, 0.0, 0.0));
    float value4 = floor(atlasIndirectHMSample1.x * g_atlasDescHM.grid.z);
    float value5 = floor(atlasIndirectHMSample1.x - value4 / g_atlasDescHM.grid.z);
    float product4 = (value5 * g_atlasDescHM.tex.z + g_atlasDescHM.tex.w + 0.5) * g_atlasDescHM.tex.x;
    float product5 = (value4 * g_atlasDescHM.tex.z + g_atlasDescHM.tex.w + 0.5) * g_atlasDescHM.tex.y;
    float sum9 = (value4 + 1.0) * g_atlasDescHM.tex.z - g_atlasDescHM.tex.w;
    float sum10 = (value5 + 1.0) * g_atlasDescHM.tex.z - g_atlasDescHM.tex.w - 0.5;
    float4 atlasIndirectHMSample2 = tex2Dlod(atlasIndirectHMSampler, float4(product3.zw, 0.0, 0.0));
    float value6 = floor(atlasIndirectHMSample2.x * g_atlasDescHM.grid.z);
    float value7 = floor(atlasIndirectHMSample2.x - value6 / g_atlasDescHM.grid.z);
    float product6 = (value7 * g_atlasDescHM.tex.z + g_atlasDescHM.tex.w + 0.5) * g_atlasDescHM.tex.x;
    float product7 = (value6 * g_atlasDescHM.tex.z + g_atlasDescHM.tex.w + 0.5) * g_atlasDescHM.tex.y;
    float sum11 = (value6 + 1.0) * g_atlasDescHM.tex.z - g_atlasDescHM.tex.w;
    float sum12 = (value7 + 1.0) * g_atlasDescHM.tex.z - g_atlasDescHM.tex.w - 0.5;
    float sum13 = 0.0 - (tex2Dlod(atlasTilesHMSampler,
        float4(float2(lerp(product4, sum10 * g_atlasDescHM.tex.x, sum8.x),
        lerp(product5, (sum9 - 0.5) * g_atlasDescHM.tex.y, sum8.y)), 0.0, 0.0)).x - atlasTilesHMSample.x) * 0.5;
    float sum14 = 0.25 - (input.texcoord0.x - input.texcoord0.x) * 0.0;
    float sum15 = 0.0 - (tex2Dlod(atlasTilesHMSampler,
        float4(float2(lerp(product6, sum12 * g_atlasDescHM.tex.x, sum8.z),
        lerp(product7, (sum11 - 0.5) * g_atlasDescHM.tex.y, sum8.w)), 0.0, 0.0)).x - atlasTilesHMSample.x) * 0.5;
    float3 direction = normalize(float3(sum13, sum14, sum15));
    float3 direction1 = normalize(input.texcoord1);
    float3 direction2 = normalize(float3(input.texcoord1.y * sum15 - sum14 * input.texcoord1.z, input.texcoord1.z
        * sum13 - sum15 * input.texcoord1.x, input.texcoord1.x * sum14 - sum13 * input.texcoord1.y));
    float3 direction3 = normalize(direction1 - direction * dot(direction, direction1));
    float3 direction4 = normalize(direction3 * dot(direction3, direction2)
        + (direction2 - direction * dot(direction, direction2)));
    float2 sum16 = tex2Dgrad(g_atlasMap2SmlSampler, sum, gradientX, gradientY).yw * 2.0 - 1.0;
    float value8 = min(dot(sum16.yx, sum16.yx), 1.0);
    float4 map3Sample = tex2Dgrad(g_atlasMap3SmlSampler, sum, gradientX, gradientY);
    float product8 = map3Sample.w * input.texcoord4.y;
    output.sv_target0 = float4(map3Sample.xy, product8, product);
    output.sv_target1 = float4(normalize(sqrt(1.0 - value8) * direction
        + (sum16.y * direction3 + direction4 * sum16.x)) * 0.5 + 0.5, product);
    output.sv_target2 = float4(map1Sample.xyz, product);
    output.sv_target3 = float4(1.0, product8 * 0.5 + input.texcoord4.x, 0.0, product);
    return output;
}

PS_OUTPUT fxo_entry18(VS_OUTPUT input, uniform bool SimplifiedDeferred)
{
    PS_OUTPUT output;
    float4 product = (input.sv_position0.xyxy + float4(1.0, 0.0, 0.0, 1.0)) * g_screen.zwzw;
    float4 sum = product / g_DRRParams.xyxy - g_TAAParams.xyxy;
    float value = trunc(g_depthMipSkip);
    float hierarchicalZMapX;
    if (SimplifiedDeferred)
    {
        hierarchicalZMapX = tex2Dlod(g_hierarchicalZMapSampler, float4(product.xy, 0.0, value)).x;
    }
    else
    {
        hierarchicalZMapX = g_hierarchicalZMap.SampleLevel(SS_FILTER_POINT_ADDRESS_CLAMP_shared, product.xy, value).x;
    }
    float hierarchicalZMapX1;
    if (SimplifiedDeferred)
    {
        hierarchicalZMapX1 = tex2Dlod(g_hierarchicalZMapSampler, float4(product.zw, 0.0, value)).x;
    }
    else
    {
        hierarchicalZMapX1 = g_hierarchicalZMap.SampleLevel(SS_FILTER_POINT_ADDRESS_CLAMP_shared, product.zw, value).x;
    }
    float2 product1 = input.sv_position0.xy * g_screen.zw;
    float hierarchicalZMapX2;
    if (SimplifiedDeferred)
    {
        hierarchicalZMapX2 = tex2Dlod(g_hierarchicalZMapSampler, float4(product1, 0.0, value)).x;
    }
    else
    {
        hierarchicalZMapX2 = g_hierarchicalZMap.SampleLevel(SS_FILTER_POINT_ADDRESS_CLAMP_shared, product1, value).x;
    }
    float2 sum1 = input.texcoord4.zw + input.texcoord4.xy;
    float product2 = frac(input.texcoord2.w) * 1.001001;
    output.sv_target0.xyz = float3(1.0, 0.0, 0.0);
    float4 transformed = mul(float4(float3(sum.zw, 1.0 / abs(hierarchicalZMapX1)), 1.0), g_worldReconstructionMat);
    float3 ratio = transformed.xyz / transformed.w;
    float2 product3 = (ratio.x * input.texcoord0.xy
        + (ratio.y * input.texcoord1.xy + (ratio.z * input.texcoord2.xy + input.texcoord3.xy))) * float2(0.5, -0.5);
    float4 transformed1 = mul(float4(float3(sum.xy, 1.0 / abs(hierarchicalZMapX)), 1.0), g_worldReconstructionMat);
    float3 ratio1 = transformed1.xyz / transformed1.w;
    float2 product4 = (ratio1.x * input.texcoord0.xy
        + (ratio1.y * input.texcoord1.xy + (ratio1.z * input.texcoord2.xy + input.texcoord3.xy))) * float2(0.5, -0.5);
    float4 transformed2 = mul(float4(float3(product1 / g_DRRParams.xy - g_TAAParams.xy, 1.0 / abs(hierarchicalZMapX2)),
        1.0), g_worldReconstructionMat);
    float3 ratio2 = transformed2.xyz / transformed2.w;
    float3 sum2 = ratio2.x * input.texcoord0.xyz
        + (ratio2.y * input.texcoord1.xyz + (ratio2.z * input.texcoord2.xyz + input.texcoord3.xyz));
    float2 sum3 = sum2.xy * float2(0.5, -0.5) + 0.5;
    float factor = saturate(sum2.z * 2.0);
    float2 blended = lerp(input.texcoord5.xy, input.texcoord5.zw, sum3.x);
    float sum4 = 1.0 - blended.x - blended.y;
    float ratio3 = (sum3.y - blended.x) / sum4;
    float product5 = input.texcoord0.w * ((product3.x + 0.5 - sum3.x) * abs(input.texcoord6.x));
    float product6 = input.texcoord1.w * (((product3.y - blended.x + 0.5) / sum4 - ratio3) * abs(input.texcoord6.y));
    float product7 = input.texcoord0.w * ((product4.x + 0.5 - sum3.x) * abs(input.texcoord6.x));
    float product8 = input.texcoord1.w * (((product4.y - blended.x + 0.5) / sum4 - ratio3) * abs(input.texcoord6.y));
    float product9 = input.texcoord1.w * ratio3;
    float sum5 = sum3.x * input.texcoord4.z + input.texcoord4.x;
    float sum6 = ratio3 * input.texcoord4.w + input.texcoord4.y;
    bool condition = ratio3 - ratio3 * ratio3 < 0.0;
    float value6 = frac(input.texcoord0.w * sum3.x);
    float product10 = factor
        * sqrt(tex2Dgrad(g_atlasMap4SmlSampler,
        float2(value6 * input.texcoord4.z + input.texcoord4.x, frac(product9) * input.texcoord4.w + input.texcoord4.y),
        float2(product7, product8), float2(product5, product6)).y);
    float sum7 = min(max(sum5, input.texcoord4.x), sum1.x) - sum5;
    float sum8 = min(max(sum6, input.texcoord4.y), sum1.y) - sum6;
    float product11 = product2
        * ((condition ? 0.0 : 1.0) * ((dot(float2(sum7, sum8), float2(sum7, sum8)) != 0.0 ? 0.0 : 1.0) * product10));
    if (!SimplifiedDeferred)
    {
        float value1 = ceil(g_texObjKind.SampleLevel(SS_FILTER_POINT_ADDRESS_CLAMP_shared, product1, 0.0).w * 255.0);
        float value2 = value1 >= 128.0 ? value1 - 128.0 : value1;
        float value3 = value2 >= 64.0 ? value2 - 64.0 : value2;
        float value4 = value3 >= 32.0 ? value3 - 32.0 : value3;
        float value5 = float(int(value4) / 8);
        output.sv_target0.w = product11
            * tex2Dlod(g_bitwiseLUTMapSmlSampler,
            float4(float2(floor(input.texcoord2.w) * 0.003921569, (value4 - value5 * 8.0) * 0.14285715), 0.0, 0.0)).x;
    }
    else
    {
        output.sv_target0.w = product11;
    }
    return output;
}

VS_OUTPUT_4 fxo_entry19(VS_INPUT input)
{
    VS_OUTPUT_4 output;
    uint value = uint(input.texcoord4);
    float row0 = g_decalInstancingStream[value].row0.w;
    int value1 = (0.0 < row0 ? 1 : 0) + (row0 < 0.0 ? -1 : 0);
    float3 row01 = g_decalInstancingStream[value].row0.xyz;
    float3 product = float(value1) * sqrt(1.0 - min(dot(row01, row01), 1.0)) * row01;
    float2 product1 = row01.xy * row01.yz;
    float2 sum = product1 - product.zx;
    float2 sum1 = sum * 2.0;
    float product2 = row01.x * row01.z;
    float sum2 = product2 + product.y;
    float row2 = g_decalInstancingStream[value].row2.x;
    float product5 = sum1.x * row2;
    float product6 = sum2 * 2.0 * row2;
    float sum4 = product2 - product.y;
    float2 sum5 = product1 + product.zx;
    float2 sum6 = sum5 * 2.0;
    float sum7 = sum4 * 2.0;
    float row21 = g_decalInstancingStream[value].row2.y;
    float product7 = sum6.x * row21;
    float product8 = sum1.y * row21;
    float3 product3 = row01 * row01;
    float2 sum3 = 1.0 - (row01.xy * row01.xy + product3.z) * 2.0;
    float product4 = sum3.y * row2;
    float product9 = sum3.x * row21;
    float sum8 = 1.0 - (product3.y + product3.x) * 2.0;
    float row22 = g_decalInstancingStream[value].row2.z;
    output.sv_position0 = mul(float4(float3(dot(float4(input.position0, 1.0),
        float4(product4, product7, sum7 * row22, g_decalInstancingStream[value].row1.x)),
        dot(float4(input.position0, 1.0),
        float4(product5, product9, sum6.y * row22, g_decalInstancingStream[value].row1.y)),
        dot(float4(input.position0, 1.0),
        float4(product6, product8, sum8 * row22, g_decalInstancingStream[value].row1.z))), 1.0), g_jitteredViewProjMat);
    return output;
}

PS_OUTPUT fxo_entry20(VS_OUTPUT_4 input)
{
    PS_OUTPUT output;
    output.sv_target0 = 0.0;
    return output;
}

VS_OUTPUT_5 fxo_entry21(VS_INPUT input)
{
    VS_OUTPUT_5 output;
    uint value = uint(input.texcoord4);
    bool condition = input.position0.x < 0.0;
    bool2 condition1 = 0.0 < input.position0.yz;
    float3 value1;
    if (condition1.y && condition)
    {
        value1 = g_decalInstancingStream[value].row0.xyz;
    }
    else if (condition1.y && 0.0 < input.position0.x)
    {
        value1 = g_decalInstancingStream[value].row1.xyz;
    }
    else if (input.position0.z < 0.0 && condition)
    {
        value1 = g_decalInstancingStream[value].customField0.xyz;
    }
    else
    {
        value1 = g_decalInstancingStream[value].customField1.xyz;
    }
    output.sv_position0 = mul(float4(float3(value1.x, (condition1.x ? 0.5 : -0.5) + value1.y, value1.z), 1.0),
        g_jitteredViewProjMat);
    output.texcoord0 = float4(g_decalInstancingStream[value].row0.xyz, g_decalInstancingStream[value].row1.w);
    output.texcoord1 = float4(g_decalInstancingStream[value].row1.xyz, g_decalInstancingStream[value].row2.w);
    output.texcoord2 = float4(g_decalInstancingStream[value].customField0.xyz, 0.0);
    output.texcoord3 = float4(g_decalInstancingStream[value].customField1.xyz, 0.0);
    output.texcoord4 = float4(g_decalInstancingStream[value].row3.xy, g_decalInstancingStream[value].customField1.w,
        g_decalInstancingStream[value].row2.x);
    return output;
}

PS_OUTPUT_2 fxo_entry22(VS_OUTPUT_5 input, uniform bool IsRenderingVirtualTexture, uniform bool PbsReady)
{
    PS_OUTPUT_2 output;
    float2 product = input.sv_position0.xy * g_screen.zw;
    float3 transformed = mul(float4(float3(product / g_DRRParams.xy - g_TAAParams.xy, 1.0
        / abs(g_hierarchicalZMap.SampleLevel(SS_FILTER_POINT_ADDRESS_CLAMP_shared, product, 0.0).x)), 1.0),
        g_worldReconstructionMat).xzw;
    float2 sum = transformed.xy / transformed.z - input.texcoord0.xz;
    float2 sum1 = input.texcoord1.xz - input.texcoord0.xz;
    float2 sum2 = input.texcoord2.xz - input.texcoord0.xz;
    float2 sum3 = input.texcoord0.xz - input.texcoord1.xz - input.texcoord2.xz + input.texcoord3.xz;
    float sum4 = sum2.x * sum3.y - sum2.y * sum3.x;
    float sum5 = sum3.x * sum.y - sum.x * sum3.y - (sum1.x * sum2.y - sum2.x * sum1.y);
    float sum6 = sum1.x * sum.y - sum.x * sum1.y;
    bool condition = abs(sum4) < 0.001;
    float sum7 = sum5 * sum5 - sum4 * sum6 * 4.0;
    bool condition1 = sum7 >= 0.0;
    float value = condition ? -sum6 / sum5 : condition1 ? (sqrt(sum7) - sum5) * 0.5 / sum4 : 0.0;
    bool condition2 = condition ? false : !condition1;
    float2 sum8 = value * sum3 + sum1;
    float2 ratio = (sum - sum2 * value) / sum8;
    float value1 = condition2 ? -1.0 : value;
    float value2 = condition2 ? -1.0 : abs(sum8.y) < abs(sum8.x) ? ratio.x : ratio.y;
    bool2 condition3 = value2 < float2(-0.0, -1.0);
    bool2 condition4 = value1 < float2(-0.001, -1.0);
    if (condition4.y || condition3.y || 1.001 < value1 || condition4.x || 1.0 < value2 || condition3.x)
    {
        discard;
    }
    float sum9 = input.texcoord1.y - input.texcoord0.y;
    float3 value3 = dot(float3(sum1.x, sum9, sum1.y), float3(sum1.x, sum9, sum1.y)) == 0.0 ? 0.0
        : normalize(float3(sum1.x, sum9, sum1.y));
    float sum10 = input.texcoord2.y - input.texcoord0.y;
    float3 value4 = dot(float3(sum2.x, sum10, sum2.y), float3(sum2.x, sum10, sum2.y)) == 0.0 ? 0.0
        : normalize(float3(sum2.x, sum10, sum2.y));
    float3 sum11 = value3 * value4.yzx - value3.yzx * value4;
    float3 value5 = dot(sum11.yzx, sum11.yzx) == 0.0 ? 0.0 : normalize(sum11.yzx);
    bool condition5 = value5.y < 0.0;
    float3 sum12 = input.texcoord3.xyz - input.texcoord1.xyz;
    float3 value6 = dot(sum12, sum12) == 0.0 ? 0.0 : normalize(sum12);
    float3 sum13 = value3 * value6.yzx - value3.yzx * value6;
    float3 value7 = condition5 ? value6 : value4;
    float3 value8 = condition5 ? (dot(sum13.yzx, sum13.yzx) == 0.0 ? 0.0 : normalize(sum13.yzx)) : value5;
    bool condition6 = float((0.0 < input.texcoord0.w ? 1 : 0) + (input.texcoord0.w < 0.0 ? -1 : 0)) < 0.0;
    float3 value9 = condition6 ? -value3 : value3;
    bool condition7 = float((0.0 < input.texcoord1.w ? 1 : 0) + (input.texcoord1.w < 0.0 ? -1 : 0)) < 0.0;
    float value10 = condition7 ? 1.0 - value1 : value1;
    float3 value11 = condition7 ? -value9 : value9;
    float sum14 = (condition6 ? 1.0 - value2 : value2) * abs(input.texcoord0.w) + 0.0;
    float sum15 = value10 * abs(input.texcoord1.w) + input.texcoord4.w;
    float gradientX = ddx(sum14);
    float gradientX1 = ddx(sum15);
    float gradientY = ddy(sum14);
    float gradientY1 = ddy(sum15);
    float4 map1Sample = tex2Dgrad(g_atlasMap1SmlSampler, float2(sum14, sum15), float2(gradientX, gradientX1),
        float2(gradientY, gradientY1));
    float blended = lerp(input.texcoord4.x, input.texcoord4.y, value10);
    float4 map2Sample = tex2Dgrad(g_atlasMap2SmlSampler, float2(sum14, sum15), float2(gradientX, gradientX1),
        float2(gradientY, gradientY1));
    float value12 = ceil(input.texcoord4.z);
    float value13 = ceil(g_texObjKind.SampleLevel(SS_FILTER_POINT_ADDRESS_CLAMP_shared, product, 0.0).w * 255.0);
    float value14 = value13 >= 128.0 ? value13 - 128.0 : value13;
    float value15 = value14 >= 64.0 ? value14 - 64.0 : value14;
    float value16 = value15 >= 32.0 ? value15 - 32.0 : value15;
    int value17 = int(value16) / 8;
    float product1 = tex2Dlod(g_bitwiseLUTMapSmlSampler,
        float4(float2(value12 * 0.003921569, (value16 - float(value17) * 8.0) * 0.14285715), 0.0, 0.0)).x * blended;
    float product2 = product1 * map2Sample.x;
    float2 sum16 = map2Sample.yw * 2.0 - 1.0;
    float value18 = min(dot(sum16.yx, sum16.yx), 1.0);
    output.sv_target0 = 0.0;
    output.sv_target1 = float4(normalize(sqrt(1.0 - value18) * value8 + (sum16.y * value11 + value7 * sum16.x)) * 0.5
        + 0.5, product2);
    output.sv_target2 = float4(map1Sample.xyz, product1 * map1Sample.w);
    output.sv_target4 = 0.0;
    return output;
}

VS_OUTPUT_2 fxo_entry23(VS_INPUT input)
{
    VS_OUTPUT_2 output;
    uint value = uint(input.texcoord4);
    bool condition = input.position0.x < 0.0;
    bool2 condition1 = 0.0 < input.position0.yz;
    float value2;
    float2 value1;
    if (condition1.y && condition)
    {
        value1 = g_decalInstancingStream[value].row0.xz;
        value2 = g_decalInstancingStream[value].row0.y;
    }
    else if (condition1.y && 0.0 < input.position0.x)
    {
        value1 = g_decalInstancingStream[value].row1.xz;
        value2 = g_decalInstancingStream[value].row1.y;
    }
    else if (input.position0.z < 0.0 && condition)
    {
        value1 = g_decalInstancingStream[value].customField0.xz;
        value2 = g_decalInstancingStream[value].customField0.y;
    }
    else
    {
        value1 = g_decalInstancingStream[value].customField1.xz;
        value2 = g_decalInstancingStream[value].customField1.y;
    }
    float sum = (condition1.x ? 0.5 : -0.5) + value2;
    output.sv_position0 = mul(float4(float3(value1.x, sum, value1.y), 1.0), g_viewProjMat);
    output.texcoord0 = float4(input.position0.xz, g_decalInstancingStream[value].row4.zw);
    output.texcoord1 = float4(value1.x, sum, value1.y, 0.0);
    output.texcoord2 = input.position0.xyzz;
    return output;
}

PS_OUTPUT fxo_entry24(VS_OUTPUT_2 input)
{
    PS_OUTPUT output;
    float4 transformed = mul(float4(input.texcoord1.xyz, 1.0), g_vtHeightMapFrustum0IndirectionTexMat);
    float2 sum = transformed.xy - floor(transformed.xy);
    bool2 condition = transformed.zw == saturate(transformed.zw);
    float4 vtHeightMapFrustum0IndirectionTextureXyzw;
    if (condition.y && condition.x)
    {
        vtHeightMapFrustum0IndirectionTextureXyzw = tex2Dlod(g_vtHeightMapIndirectionTexture0Sampler,
            float4(sum, 0.0, 0.0));
    }
    else
    {
        vtHeightMapFrustum0IndirectionTextureXyzw = 0.0;
    }
    float value;
    if (vtHeightMapFrustum0IndirectionTextureXyzw.w != 0.0)
    {
        float factor = saturate(frac((g_vtParams.x + 65536.0 - vtHeightMapFrustum0IndirectionTextureXyzw.z)
            * 0.000015259022) * g_vtParams.z * 300000.0);
        value = factor * (tex2Dlod(g_vtHeightMapAtlas0TextureSmlOrigSampler,
            float4(floor(abs(vtHeightMapFrustum0IndirectionTextureXyzw.w)) * g_vtHeightMapAtlas0Params.xy * sum
            + vtHeightMapFrustum0IndirectionTextureXyzw.xy, 0.0, 0.0)).z - 1.0) + 1.0;
    }
    else
    {
        value = 1.0;
    }
    output.sv_target0 = value * lerp(input.texcoord0.w, input.texcoord0.z, input.texcoord2.z * 0.5 + 0.5);
    return output;
}

PS_OUTPUT fxo_entry25(VS_OUTPUT input, uniform bool SimplifiedDeferred)
{
    PS_OUTPUT output;
    float4 product = (input.sv_position0.xyxy + float4(1.0, 0.0, 0.0, 1.0)) * g_screen.zwzw;
    float4 sum = product / g_DRRParams.xyxy - g_TAAParams.xyxy;
    float value = trunc(g_depthMipSkip);
    float hierarchicalZMapX;
    if (SimplifiedDeferred)
    {
        hierarchicalZMapX = tex2Dlod(g_hierarchicalZMapSampler, float4(product.xy, 0.0, value)).x;
    }
    else
    {
        hierarchicalZMapX = g_hierarchicalZMap.SampleLevel(SS_FILTER_POINT_ADDRESS_CLAMP_shared, product.xy, value).x;
    }
    float hierarchicalZMapX1;
    if (SimplifiedDeferred)
    {
        hierarchicalZMapX1 = tex2Dlod(g_hierarchicalZMapSampler, float4(product.zw, 0.0, value)).x;
    }
    else
    {
        hierarchicalZMapX1 = g_hierarchicalZMap.SampleLevel(SS_FILTER_POINT_ADDRESS_CLAMP_shared, product.zw, value).x;
    }
    float2 product1 = input.sv_position0.xy * g_screen.zw;
    float hierarchicalZMapX2;
    if (SimplifiedDeferred)
    {
        hierarchicalZMapX2 = tex2Dlod(g_hierarchicalZMapSampler, float4(product1, 0.0, value)).x;
    }
    else
    {
        hierarchicalZMapX2 = g_hierarchicalZMap.SampleLevel(SS_FILTER_POINT_ADDRESS_CLAMP_shared, product1, value).x;
    }
    float2 sum1 = input.texcoord4.zw + input.texcoord4.xy;
    float product2 = frac(input.texcoord2.w) * 1.001001;
    float4 transformed = mul(float4(float3(sum.zw, 1.0 / abs(hierarchicalZMapX1)), 1.0), g_worldReconstructionMat);
    float3 ratio = transformed.xyz / transformed.w;
    float2 product3 = (ratio.x * input.texcoord0.xy
        + (ratio.y * input.texcoord1.xy + (ratio.z * input.texcoord2.xy + input.texcoord3.xy))) * float2(0.5, -0.5);
    float4 transformed1 = mul(float4(float3(sum.xy, 1.0 / abs(hierarchicalZMapX)), 1.0), g_worldReconstructionMat);
    float3 ratio1 = transformed1.xyz / transformed1.w;
    float2 product4 = (ratio1.x * input.texcoord0.xy
        + (ratio1.y * input.texcoord1.xy + (ratio1.z * input.texcoord2.xy + input.texcoord3.xy))) * float2(0.5, -0.5);
    float4 transformed2 = mul(float4(float3(product1 / g_DRRParams.xy - g_TAAParams.xy, 1.0 / abs(hierarchicalZMapX2)),
        1.0), g_worldReconstructionMat);
    float3 ratio2 = transformed2.xyz / transformed2.w;
    float3 sum2 = ratio2.x * input.texcoord0.xyz
        + (ratio2.y * input.texcoord1.xyz + (ratio2.z * input.texcoord2.xyz + input.texcoord3.xyz));
    float2 sum3 = sum2.xy * float2(0.5, -0.5) + 0.5;
    float factor = saturate(sum2.z * 2.0);
    float2 blended = lerp(input.texcoord5.xy, input.texcoord5.zw, sum3.x);
    float sum4 = 1.0 - blended.x - blended.y;
    float ratio3 = (sum3.y - blended.x) / sum4;
    float product5 = input.texcoord0.w * ((product3.x + 0.5 - sum3.x) * abs(input.texcoord6.x));
    float product6 = input.texcoord1.w * (((product3.y - blended.x + 0.5) / sum4 - ratio3) * abs(input.texcoord6.y));
    float product7 = input.texcoord0.w * ((product4.x + 0.5 - sum3.x) * abs(input.texcoord6.x));
    float product8 = input.texcoord1.w * (((product4.y - blended.x + 0.5) / sum4 - ratio3) * abs(input.texcoord6.y));
    float product9 = input.texcoord0.w * sum3.x;
    float product10 = input.texcoord1.w * ratio3;
    float sum5 = sum3.x * input.texcoord4.z + input.texcoord4.x;
    float sum6 = ratio3 * input.texcoord4.w + input.texcoord4.y;
    bool condition = ratio3 - ratio3 * ratio3 < 0.0;
    float product11 = factor
        * tex2Dgrad(g_atlasMap4SmlSampler,
        float2(frac(product9) * input.texcoord4.z + input.texcoord4.x, frac(product10) * input.texcoord4.w
        + input.texcoord4.y), float2(product7, product8), float2(product5, product6)).x;
    float sum7 = min(max(sum5, input.texcoord4.x), sum1.x) - sum5;
    float sum8 = min(max(sum6, input.texcoord4.y), sum1.y) - sum6;
    float product12 = product2
        * ((condition ? 0.0 : 1.0) * ((dot(float2(sum7, sum8), float2(sum7, sum8)) != 0.0 ? 0.0 : 1.0) * product11));
    if (!SimplifiedDeferred)
    {
        float value1 = ceil(g_texObjKind.SampleLevel(SS_FILTER_POINT_ADDRESS_CLAMP_shared, product1, 0.0).w * 255.0);
        float value2 = value1 >= 128.0 ? value1 - 128.0 : value1;
        float value3 = value2 >= 64.0 ? value2 - 64.0 : value2;
        float value4 = value3 >= 32.0 ? value3 - 32.0 : value3;
        float value5 = float(int(value4) / 8);
        output.sv_target0 = product12
            * tex2Dlod(g_bitwiseLUTMapSmlSampler,
            float4(float2(floor(input.texcoord2.w) * 0.003921569, (value4 - value5 * 8.0) * 0.14285715), 0.0, 0.0)).x;
    }
    else
    {
        output.sv_target0 = product12;
    }
    return output;
}

technique AmbientOcclusion
{
    pass Main
    {
        RenderState = RenderState
        {
            BlendEnable = true;
            SrcBlend = ONE;
            DestBlend = ONE;
            BlendOp = MIN;
            SrcBlendAlpha = ONE;
            DestBlendAlpha = ONE;
            BlendOpAlpha = MIN;
            DepthAccess = (g_isRenderingVirtualTexture) ? NONE : READ;
            DepthBias = 0.0;
            SlopeScaledDepthBias = 0.0;
            DepthFunc = (g_reverseDepthEnable) ? (g_cameraIsInsideDecal) ? LEQUAL : GEQUAL : (g_cameraIsInsideDecal) ? GEQUAL : LEQUAL;
            CullMode = (g_cameraIsInsideDecal) ? CW : CCW;
            FillMode = SOLID;
            StencilFunc = (g_useStencil) ? LESS : DISABLE;
            StencilFail = KEEP;
            StencilDepthFail = DECRSAT;
            StencilPass = KEEP;
            StencilRef = 0;
            StencilMask = 15;
            StencilWriteMask = 15;
            ColorWriteMask0 = RED;
            ColorWriteMask1 = NONE;
            ColorWriteMask2 = NONE;
            ColorWriteMask3 = NONE;
            ColorWriteMask4 = NONE;
            MultisampleEnable = false;
            AlphaToCoverage = false;
        };
        VertexShader = compile vs_4_0 fxo_entry0();
        PixelShader = compile ps_4_0 fxo_entry1(g_simplifiedDeferred);
    }
}

technique CopyTexture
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
            StencilFunc = NOTEQUAL;
            StencilFail = KEEP;
            StencilDepthFail = KEEP;
            StencilPass = KEEP;
            StencilRef = 0;
            StencilMask = 240;
            StencilWriteMask = 0;
            ColorWriteMask0 = ALPHA;
            ColorWriteMask1 = NONE;
            ColorWriteMask2 = NONE;
            ColorWriteMask3 = NONE;
            ColorWriteMask4 = NONE;
            MultisampleEnable = false;
            AlphaToCoverage = false;
        };
        VertexShader = compile vs_4_0 fxo_entry2();
        PixelShader = compile ps_4_0 fxo_entry3();
    }
}

technique DebugModeOverdraw
{
    pass Main
    {
        RenderState = RenderState
        {
            BlendEnable = true;
            SrcBlend = SRC_ALPHA;
            DestBlend = INV_SRC_ALPHA;
            BlendOp = ADD;
            SrcBlendAlpha = ZERO;
            DestBlendAlpha = INV_SRC_ALPHA;
            BlendOpAlpha = ADD;
            DepthAccess = (g_isRenderingVirtualTexture) ? NONE : READ;
            DepthBias = 0.0;
            SlopeScaledDepthBias = 0.0;
            DepthFunc = (g_reverseDepthEnable) ? (g_cameraIsInsideDecal) ? LEQUAL : GEQUAL : (g_cameraIsInsideDecal) ? GEQUAL : LEQUAL;
            CullMode = (g_cameraIsInsideDecal) ? CW : CCW;
            FillMode = SOLID;
            StencilFunc = (g_useStencil) ? LESS : DISABLE;
            StencilFail = KEEP;
            StencilDepthFail = DECRSAT;
            StencilPass = KEEP;
            StencilRef = 0;
            StencilMask = 15;
            StencilWriteMask = 15;
            ColorWriteMask0 = ALL;
            ColorWriteMask1 = NONE;
            ColorWriteMask2 = NONE;
            ColorWriteMask3 = NONE;
            ColorWriteMask4 = NONE;
            MultisampleEnable = false;
            AlphaToCoverage = false;
        };
        VertexShader = compile vs_4_0 fxo_entry0();
        PixelShader = compile ps_4_0 fxo_entry4();
    }
}

technique DebugModeRenderCost
{
    pass Main
    {
        RenderState = RenderState
        {
            BlendEnable = true;
            SrcBlend = SRC_ALPHA;
            DestBlend = INV_SRC_ALPHA;
            BlendOp = ADD;
            SrcBlendAlpha = ZERO;
            DestBlendAlpha = INV_SRC_ALPHA;
            BlendOpAlpha = ADD;
            DepthAccess = (g_isRenderingVirtualTexture) ? NONE : READ;
            DepthBias = 0.0;
            SlopeScaledDepthBias = 0.0;
            DepthFunc = (g_reverseDepthEnable) ? (g_cameraIsInsideDecal) ? LEQUAL : GEQUAL : (g_cameraIsInsideDecal) ? GEQUAL : LEQUAL;
            CullMode = (g_cameraIsInsideDecal) ? CW : CCW;
            FillMode = SOLID;
            StencilFunc = (g_useStencil) ? LESS : DISABLE;
            StencilFail = KEEP;
            StencilDepthFail = DECRSAT;
            StencilPass = KEEP;
            StencilRef = 0;
            StencilMask = 15;
            StencilWriteMask = 15;
            ColorWriteMask0 = ALL;
            ColorWriteMask1 = NONE;
            ColorWriteMask2 = NONE;
            ColorWriteMask3 = NONE;
            ColorWriteMask4 = NONE;
            MultisampleEnable = false;
            AlphaToCoverage = false;
        };
        VertexShader = compile vs_4_0 fxo_entry0();
        PixelShader = compile ps_4_0 fxo_entry5();
    }
}

technique DebugModeTexelDensity
{
    pass Main
    {
        RenderState = RenderState
        {
            BlendEnable = true;
            SrcBlend = SRC_ALPHA;
            DestBlend = INV_SRC_ALPHA;
            BlendOp = ADD;
            SrcBlendAlpha = ZERO;
            DestBlendAlpha = INV_SRC_ALPHA;
            BlendOpAlpha = ADD;
            DepthAccess = (g_isRenderingVirtualTexture) ? NONE : READ;
            DepthBias = 0.0;
            SlopeScaledDepthBias = 0.0;
            DepthFunc = (g_reverseDepthEnable) ? (g_cameraIsInsideDecal) ? LEQUAL : GEQUAL : (g_cameraIsInsideDecal) ? GEQUAL : LEQUAL;
            CullMode = (g_cameraIsInsideDecal) ? CW : CCW;
            FillMode = SOLID;
            StencilFunc = (g_useStencil) ? LESS : DISABLE;
            StencilFail = KEEP;
            StencilDepthFail = DECRSAT;
            StencilPass = KEEP;
            StencilRef = 0;
            StencilMask = 15;
            StencilWriteMask = 15;
            ColorWriteMask0 = ALL;
            ColorWriteMask1 = NONE;
            ColorWriteMask2 = NONE;
            ColorWriteMask3 = NONE;
            ColorWriteMask4 = NONE;
            MultisampleEnable = false;
            AlphaToCoverage = false;
        };
        VertexShader = compile vs_4_0 fxo_entry0();
        PixelShader = compile ps_4_0 fxo_entry6();
    }
}

technique DynamicHeightmap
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
            DepthAccess = (g_isRenderingVirtualTexture) ? NONE : READ;
            DepthBias = 0.0;
            SlopeScaledDepthBias = 0.0;
            DepthFunc = (g_reverseDepthEnable) ? (g_cameraIsInsideDecal) ? LEQUAL : GEQUAL : (g_cameraIsInsideDecal) ? GEQUAL : LEQUAL;
            CullMode = (g_cameraIsInsideDecal) ? CW : CCW;
            FillMode = SOLID;
            StencilFunc = (g_useStencil) ? LESS : DISABLE;
            StencilFail = KEEP;
            StencilDepthFail = DECRSAT;
            StencilPass = KEEP;
            StencilRef = 0;
            StencilMask = 15;
            StencilWriteMask = 15;
            ColorWriteMask0 = RED;
            ColorWriteMask1 = NONE;
            ColorWriteMask2 = NONE;
            ColorWriteMask3 = NONE;
            ColorWriteMask4 = NONE;
            MultisampleEnable = false;
            AlphaToCoverage = false;
        };
        VertexShader = compile vs_4_0 fxo_entry7();
        PixelShader = compile ps_4_0 fxo_entry8();
    }
}

technique PBS
{
    pass Main
    {
        RenderState = RenderState
        {
            BlendEnable = true;
            SrcBlend = SRC_ALPHA;
            DestBlend = INV_SRC_ALPHA;
            BlendOp = ADD;
            SrcBlendAlpha = ZERO;
            DestBlendAlpha = INV_SRC_ALPHA;
            BlendOpAlpha = ADD;
            DepthAccess = (g_isRenderingVirtualTexture) ? NONE : READ;
            DepthBias = 0.0;
            SlopeScaledDepthBias = 0.0;
            DepthFunc = (g_reverseDepthEnable) ? (g_cameraIsInsideDecal) ? LEQUAL : GEQUAL : (g_cameraIsInsideDecal) ? GEQUAL : LEQUAL;
            CullMode = (g_cameraIsInsideDecal) ? CW : CCW;
            FillMode = SOLID;
            StencilFunc = (g_useStencil) ? LESS : DISABLE;
            StencilFail = KEEP;
            StencilDepthFail = DECRSAT;
            StencilPass = KEEP;
            StencilRef = 0;
            StencilMask = 15;
            StencilWriteMask = 15;
            ColorWriteMask0 = (g_isRenderingVirtualTexture) ? RED | GREEN | ALPHA : RED | GREEN;
            ColorWriteMask1 = (g_isRenderingVirtualTexture) ? ALL : RED | GREEN | BLUE;
            ColorWriteMask2 = (g_isRenderingVirtualTexture) ? ALL : RED | GREEN | BLUE;
            ColorWriteMask3 = NONE;
            ColorWriteMask4 = NONE;
            MultisampleEnable = false;
            AlphaToCoverage = false;
        };
        VertexShader = compile vs_4_0 fxo_entry9();
        PixelShader = compile ps_4_0 fxo_entry10(g_isRenderingVirtualTexture, g_pbsReady, g_simplifiedDeferred);
    }
}

technique PBSDisplacement
{
    pass Main
    {
        RenderState = RenderState
        {
            BlendEnable = true;
            SrcBlend = SRC_ALPHA;
            DestBlend = INV_SRC_ALPHA;
            BlendOp = ADD;
            SrcBlendAlpha = ZERO;
            DestBlendAlpha = INV_SRC_ALPHA;
            BlendOpAlpha = ADD;
            DepthAccess = (g_isRenderingVirtualTexture) ? NONE : READ;
            DepthBias = 0.0;
            SlopeScaledDepthBias = 0.0;
            DepthFunc = (g_reverseDepthEnable) ? (g_cameraIsInsideDecal) ? LEQUAL : GEQUAL : (g_cameraIsInsideDecal) ? GEQUAL : LEQUAL;
            CullMode = (g_cameraIsInsideDecal) ? CW : CCW;
            FillMode = SOLID;
            StencilFunc = (g_useStencil) ? LESS : DISABLE;
            StencilFail = KEEP;
            StencilDepthFail = DECRSAT;
            StencilPass = KEEP;
            StencilRef = 0;
            StencilMask = 15;
            StencilWriteMask = 15;
            ColorWriteMask0 = ALL;
            ColorWriteMask1 = (g_isRenderingVirtualTexture) ? ALL : RED | GREEN | BLUE;
            ColorWriteMask2 = (g_isRenderingVirtualTexture) ? ALL : RED | GREEN | BLUE;
            ColorWriteMask3 = (g_isRenderingVirtualTexture) ? ALL : NONE;
            ColorWriteMask4 = NONE;
            MultisampleEnable = false;
            AlphaToCoverage = false;
        };
        VertexShader = compile vs_4_0 fxo_entry11();
        PixelShader = compile ps_4_0 fxo_entry12(g_pbsReady, g_simplifiedDeferred);
    }
}

technique PBSParallax
{
    pass Main
    {
        RenderState = RenderState
        {
            BlendEnable = true;
            SrcBlend = SRC_ALPHA;
            DestBlend = INV_SRC_ALPHA;
            BlendOp = ADD;
            SrcBlendAlpha = ZERO;
            DestBlendAlpha = INV_SRC_ALPHA;
            BlendOpAlpha = ADD;
            DepthAccess = (g_isRenderingVirtualTexture) ? NONE : READ;
            DepthBias = 0.0;
            SlopeScaledDepthBias = 0.0;
            DepthFunc = (g_reverseDepthEnable) ? (g_cameraIsInsideDecal) ? LEQUAL : GEQUAL : (g_cameraIsInsideDecal) ? GEQUAL : LEQUAL;
            CullMode = (g_cameraIsInsideDecal) ? CW : CCW;
            FillMode = SOLID;
            StencilFunc = (g_useStencil) ? LESS : DISABLE;
            StencilFail = KEEP;
            StencilDepthFail = DECRSAT;
            StencilPass = KEEP;
            StencilRef = 0;
            StencilMask = 15;
            StencilWriteMask = 15;
            ColorWriteMask0 = (g_isRenderingVirtualTexture) ? RED | GREEN | ALPHA : RED | GREEN;
            ColorWriteMask1 = (g_isRenderingVirtualTexture) ? ALL : RED | GREEN | BLUE;
            ColorWriteMask2 = (g_isRenderingVirtualTexture) ? ALL : RED | GREEN | BLUE;
            ColorWriteMask3 = NONE;
            ColorWriteMask4 = NONE;
            MultisampleEnable = false;
            AlphaToCoverage = false;
        };
        VertexShader = compile vs_4_0 fxo_entry11();
        PixelShader = compile ps_4_0 fxo_entry13(g_pbsReady, g_simplifiedDeferred);
    }
}

technique PBSRoad
{
    pass Main
    {
        RenderState = RenderState
        {
            BlendEnable = true;
            SrcBlend = SRC_ALPHA;
            DestBlend = INV_SRC_ALPHA;
            BlendOp = ADD;
            SrcBlendAlpha = ZERO;
            DestBlendAlpha = INV_SRC_ALPHA;
            BlendOpAlpha = ADD;
            DepthAccess = (g_isRenderingVirtualTexture) ? NONE : READ;
            DepthBias = 0.0;
            SlopeScaledDepthBias = 0.0;
            DepthFunc = (g_reverseDepthEnable) ? (g_cameraIsInsideDecal) ? LEQUAL : GEQUAL : (g_cameraIsInsideDecal) ? GEQUAL : LEQUAL;
            CullMode = (g_cameraIsInsideDecal) ? CW : CCW;
            FillMode = SOLID;
            StencilFunc = (g_useStencil) ? LESS : DISABLE;
            StencilFail = KEEP;
            StencilDepthFail = DECRSAT;
            StencilPass = KEEP;
            StencilRef = 0;
            StencilMask = 15;
            StencilWriteMask = 15;
            ColorWriteMask0 = ALL;
            ColorWriteMask1 = (g_isRenderingVirtualTexture) ? ALL : RED | GREEN | BLUE;
            ColorWriteMask2 = (g_isRenderingVirtualTexture) ? ALL : RED | GREEN | BLUE;
            ColorWriteMask3 = (g_isRenderingVirtualTexture) ? ALL : NONE;
            ColorWriteMask4 = NONE;
            MultisampleEnable = false;
            AlphaToCoverage = false;
        };
        VertexShader = compile vs_4_0 fxo_entry14();
        PixelShader = compile ps_4_0 fxo_entry15(g_isRenderingVirtualTexture);
    }
}

technique RoadMesh
{
    pass Main
    {
        RenderState = RenderState
        {
            BlendEnable = true;
            SrcBlend = SRC_ALPHA;
            DestBlend = INV_SRC_ALPHA;
            BlendOp = ADD;
            SrcBlendAlpha = ZERO;
            DestBlendAlpha = INV_SRC_ALPHA;
            BlendOpAlpha = ADD;
            DepthAccess = (g_isRenderingVirtualTexture) ? NONE : READ;
            DepthBias = 0.0;
            SlopeScaledDepthBias = 0.0;
            DepthFunc = (g_reverseDepthEnable) ? (g_cameraIsInsideDecal) ? LEQUAL : GEQUAL : (g_cameraIsInsideDecal) ? GEQUAL : LEQUAL;
            CullMode = (g_cameraIsInsideDecal) ? CW : CCW;
            FillMode = SOLID;
            StencilFunc = (g_useStencil) ? LESS : DISABLE;
            StencilFail = KEEP;
            StencilDepthFail = DECRSAT;
            StencilPass = KEEP;
            StencilRef = 0;
            StencilMask = 15;
            StencilWriteMask = 15;
            ColorWriteMask0 = ALL;
            ColorWriteMask1 = (g_isRenderingVirtualTexture) ? ALL : RED | GREEN | BLUE;
            ColorWriteMask2 = (g_isRenderingVirtualTexture) ? ALL : RED | GREEN | BLUE;
            ColorWriteMask3 = (g_isRenderingVirtualTexture) ? ALL : NONE;
            ColorWriteMask4 = NONE;
            MultisampleEnable = false;
            AlphaToCoverage = false;
        };
        VertexShader = compile vs_4_0 fxo_entry16();
        PixelShader = compile ps_4_0 fxo_entry17();
    }
}

technique Shadows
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
            DepthAccess = (g_isRenderingVirtualTexture) ? NONE : READ;
            DepthBias = 0.0;
            SlopeScaledDepthBias = 0.0;
            DepthFunc = (g_reverseDepthEnable) ? (g_cameraIsInsideDecal) ? LEQUAL : GEQUAL : (g_cameraIsInsideDecal) ? GEQUAL : LEQUAL;
            CullMode = (g_cameraIsInsideDecal) ? CW : CCW;
            FillMode = SOLID;
            StencilFunc = (g_useStencil) ? LESS : DISABLE;
            StencilFail = KEEP;
            StencilDepthFail = DECRSAT;
            StencilPass = KEEP;
            StencilRef = 0;
            StencilMask = 15;
            StencilWriteMask = 15;
            ColorWriteMask0 = RED;
            ColorWriteMask1 = NONE;
            ColorWriteMask2 = NONE;
            ColorWriteMask3 = NONE;
            ColorWriteMask4 = NONE;
            MultisampleEnable = false;
            AlphaToCoverage = false;
        };
        VertexShader = compile vs_4_0 fxo_entry0();
        PixelShader = compile ps_4_0 fxo_entry18(g_simplifiedDeferred);
    }
}

technique Stencil
{
    pass ClearStencil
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
            DepthAccess = READ;
            DepthBias = 0.0;
            SlopeScaledDepthBias = 0.0;
            DepthFunc = ALWAYS;
            CullMode = NONE;
            FillMode = SOLID;
            StencilFunc = ALWAYS;
            StencilFail = REPLACE;
            StencilDepthFail = REPLACE;
            StencilPass = REPLACE;
            StencilRef = 0;
            StencilMask = 15;
            StencilWriteMask = 15;
            ColorWriteMask0 = NONE;
            ColorWriteMask1 = NONE;
            ColorWriteMask2 = NONE;
            ColorWriteMask3 = NONE;
            ColorWriteMask4 = NONE;
            MultisampleEnable = false;
            AlphaToCoverage = false;
        };
        VertexShader = compile vs_4_0 fxo_entry19();
        PixelShader = compile ps_4_0 fxo_entry20();
    }
    pass FillStencil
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
            DepthAccess = READ;
            DepthBias = 0.0;
            SlopeScaledDepthBias = 0.0;
            DepthFunc = (g_reverseDepthEnable) ? LEQUAL : GEQUAL;
            CullMode = CW;
            FillMode = SOLID;
            StencilFunc = ALWAYS;
            StencilFail = KEEP;
            StencilDepthFail = KEEP;
            StencilPass = INCR;
            StencilRef = 0;
            StencilMask = 15;
            StencilWriteMask = 15;
            ColorWriteMask0 = NONE;
            ColorWriteMask1 = NONE;
            ColorWriteMask2 = NONE;
            ColorWriteMask3 = NONE;
            ColorWriteMask4 = NONE;
            MultisampleEnable = false;
            AlphaToCoverage = false;
        };
        VertexShader = compile vs_4_0 fxo_entry19();
        PixelShader = compile ps_4_0 fxo_entry20();
    }
}

technique Trace
{
    pass Main
    {
        RenderState = RenderState
        {
            BlendEnable = true;
            SrcBlend = SRC_ALPHA;
            DestBlend = INV_SRC_ALPHA;
            BlendOp = ADD;
            SrcBlendAlpha = ZERO;
            DestBlendAlpha = INV_SRC_ALPHA;
            BlendOpAlpha = ADD;
            DepthAccess = (g_isRenderingVirtualTexture) ? NONE : READ;
            DepthBias = 0.0;
            SlopeScaledDepthBias = 0.0;
            DepthFunc = (g_reverseDepthEnable) ? (g_cameraIsInsideDecal) ? LEQUAL : GEQUAL : (g_cameraIsInsideDecal) ? GEQUAL : LEQUAL;
            CullMode = CCW;
            FillMode = SOLID;
            StencilFunc = (g_useStencil) ? LESS : DISABLE;
            StencilFail = KEEP;
            StencilDepthFail = DECRSAT;
            StencilPass = KEEP;
            StencilRef = 0;
            StencilMask = 15;
            StencilWriteMask = 15;
            ColorWriteMask0 = NONE;
            ColorWriteMask1 = RED | GREEN | BLUE;
            ColorWriteMask2 = RED | GREEN | BLUE;
            ColorWriteMask3 = NONE;
            ColorWriteMask4 = NONE;
            MultisampleEnable = false;
            AlphaToCoverage = false;
        };
        VertexShader = compile vs_4_0 fxo_entry21();
        PixelShader = compile ps_4_0 fxo_entry22(g_isRenderingVirtualTexture, g_pbsReady);
    }
}

technique TraceDisplacement
{
    pass Main
    {
        RenderState = RenderState
        {
            BlendEnable = true;
            SrcBlend = SRC_ALPHA;
            DestBlend = INV_SRC_ALPHA;
            BlendOp = ADD;
            SrcBlendAlpha = ZERO;
            DestBlendAlpha = INV_SRC_ALPHA;
            BlendOpAlpha = ADD;
            DepthAccess = (g_isRenderingVirtualTexture) ? NONE : READ;
            DepthBias = 0.0;
            SlopeScaledDepthBias = 0.0;
            DepthFunc = (g_reverseDepthEnable) ? (g_cameraIsInsideDecal) ? LEQUAL : GEQUAL : (g_cameraIsInsideDecal) ? GEQUAL : LEQUAL;
            CullMode = (g_cameraIsInsideDecal) ? CW : CCW;
            FillMode = SOLID;
            StencilFunc = (g_useStencil) ? LESS : DISABLE;
            StencilFail = KEEP;
            StencilDepthFail = DECRSAT;
            StencilPass = KEEP;
            StencilRef = 0;
            StencilMask = 15;
            StencilWriteMask = 15;
            ColorWriteMask0 = ALL;
            ColorWriteMask1 = (g_isRenderingVirtualTexture) ? ALL : RED | GREEN | BLUE;
            ColorWriteMask2 = (g_isRenderingVirtualTexture) ? ALL : RED | GREEN | BLUE;
            ColorWriteMask3 = (g_isRenderingVirtualTexture) ? ALL : NONE;
            ColorWriteMask4 = NONE;
            MultisampleEnable = false;
            AlphaToCoverage = false;
        };
        VertexShader = compile vs_4_0 fxo_entry21();
        PixelShader = compile ps_4_0 fxo_entry22(g_isRenderingVirtualTexture, g_pbsReady);
    }
}

technique TraceDynamicHeightmap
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
            DepthAccess = (g_isRenderingVirtualTexture) ? NONE : READ;
            DepthBias = 0.0;
            SlopeScaledDepthBias = 0.0;
            DepthFunc = (g_reverseDepthEnable) ? (g_cameraIsInsideDecal) ? LEQUAL : GEQUAL : (g_cameraIsInsideDecal) ? GEQUAL : LEQUAL;
            CullMode = (g_cameraIsInsideDecal) ? CW : CCW;
            FillMode = SOLID;
            StencilFunc = (g_useStencil) ? LESS : DISABLE;
            StencilFail = KEEP;
            StencilDepthFail = DECRSAT;
            StencilPass = KEEP;
            StencilRef = 0;
            StencilMask = 15;
            StencilWriteMask = 15;
            ColorWriteMask0 = RED;
            ColorWriteMask1 = NONE;
            ColorWriteMask2 = NONE;
            ColorWriteMask3 = NONE;
            ColorWriteMask4 = NONE;
            MultisampleEnable = false;
            AlphaToCoverage = false;
        };
        VertexShader = compile vs_4_0 fxo_entry23();
        PixelShader = compile ps_4_0 fxo_entry24();
    }
}

technique Wetness
{
    pass Main
    {
        RenderState = RenderState
        {
            BlendEnable = true;
            SrcBlend = ONE;
            DestBlend = ONE;
            BlendOp = ADD;
            SrcBlendAlpha = ONE;
            DestBlendAlpha = ONE;
            BlendOpAlpha = ADD;
            DepthAccess = (g_isRenderingVirtualTexture) ? NONE : READ;
            DepthBias = 0.0;
            SlopeScaledDepthBias = 0.0;
            DepthFunc = (g_reverseDepthEnable) ? (g_cameraIsInsideDecal) ? LEQUAL : GEQUAL : (g_cameraIsInsideDecal) ? GEQUAL : LEQUAL;
            CullMode = (g_cameraIsInsideDecal) ? CW : CCW;
            FillMode = SOLID;
            StencilFunc = (g_useStencil) ? LESS : DISABLE;
            StencilFail = KEEP;
            StencilDepthFail = DECRSAT;
            StencilPass = KEEP;
            StencilRef = 0;
            StencilMask = 15;
            StencilWriteMask = 15;
            ColorWriteMask0 = RED;
            ColorWriteMask1 = NONE;
            ColorWriteMask2 = NONE;
            ColorWriteMask3 = NONE;
            ColorWriteMask4 = NONE;
            MultisampleEnable = false;
            AlphaToCoverage = false;
        };
        VertexShader = compile vs_4_0 fxo_entry0();
        PixelShader = compile ps_4_0 fxo_entry25(g_simplifiedDeferred);
    }
}

