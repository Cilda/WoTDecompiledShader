// Decompiled by fxopack.

struct fxo_tess_input_9 { float4 field0 : SV_Position0; float3 field1 : TEXCOORD0; float4 field2 : TEXCOORD1; float4 field3 : COLOR0; float4 field4 : TEXCOORD2; float4 field5 : TEXCOORD3; float4 field6 : TEXCOORD4; float4 field7 : TEXCOORD5; float3 field8 : TEXCOORD6; float4 field9 : TEXCOORD7; float4 field10 : TEXCOORD8; };
struct fxo_tess_output_9 { float3 field0 : WORLDPOS0; float3 field1 : TEXCOORD0; float4 field2 : TEXCOORD1; float4 field3 : COLOR0; float4 field4 : TEXCOORD2; float4 field5 : TEXCOORD3; float4 field6 : TEXCOORD4; float4 field7 : TEXCOORD5; float3 field8 : TEXCOORD6; float4 field9 : TEXCOORD7; };
struct fxo_tess_patch_9 { float SV_InsideTessFactor[1] : SV_InsideTessFactor; float SV_TessFactor[3] : SV_TessFactor; };
struct fxo_tess_input_11 { float3 field0 : WORLDPOS0; float3 field1 : TEXCOORD0; float4 field2 : TEXCOORD1; float4 field3 : COLOR0; float4 field4 : TEXCOORD2; float4 field5 : TEXCOORD3; float4 field6 : TEXCOORD4; float4 field7 : TEXCOORD5; float3 field8 : TEXCOORD6; float4 field9 : TEXCOORD7; };
struct fxo_tess_output_11 { float4 field0 : SV_Position0; float4 field1 : TEXCOORD0; float4 field2 : TEXCOORD1; float4 field3 : COLOR0; float4 field4 : TEXCOORD2; float4 field5 : TEXCOORD3; float4 field6 : TEXCOORD4; float3 field7 : TEXCOORD5; float4 field8 : TEXCOORD6; float3 field9 : TEXCOORD7; };
struct fxo_tess_patch_11 { float SV_TessFactor[3] : SV_TessFactor; float SV_InsideTessFactor[1] : SV_InsideTessFactor; };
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
selection int g_cloudsShadowMode = 0 : [0, 1, 2];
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

sampler g_cloudsShadowMap0SmlSampler = sampler_state
{
    Texture = g_cloudsShadowMap0;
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

sampler g_cloudsShadowMap1SmlSampler = sampler_state
{
    Texture = g_cloudsShadowMap1;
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

sampler g_particlesScalerRTSampler = sampler_state
{
    Texture = g_particlesScalerRT;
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

sampler g_visTunnelParticlesSampler = sampler_state
{
    Texture = g_visTunnelParticlesTex;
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

// fxo_hull_patch_begin
fxo_tess_patch_9 fxo_hull_patch_9(InputPatch<fxo_tess_input_9, 3> vertices)
{
    float4 v0[3];
    float4 v1[3];
    float4 v2[3];
    float4 v3[3];
    float4 v4[3];
    float4 v5[3];
    float4 v6[3];
    float4 v7[3];
    float4 v8[3];
    float4 v9[3];
    float4 v10[3];
    fxo_tess_patch_9 patchResult;
    float4 o0 = 0;
    float4 o1 = 0;
    float4 o2 = 0;
    float4 o3 = 0;
    uint4 r0 = 0u;
    uint4 r1 = 0u;
    uint4 r2 = 0u;

    v0[0].xyzw = vertices[0].field0;
    v0[1].xyzw = vertices[1].field0;
    v0[2].xyzw = vertices[2].field0;
    v1[0].xyz = vertices[0].field1;
    v1[1].xyz = vertices[1].field1;
    v1[2].xyz = vertices[2].field1;
    v2[0].xyzw = vertices[0].field2;
    v2[1].xyzw = vertices[1].field2;
    v2[2].xyzw = vertices[2].field2;
    v3[0].xyzw = vertices[0].field3;
    v3[1].xyzw = vertices[1].field3;
    v3[2].xyzw = vertices[2].field3;
    v4[0].xyzw = vertices[0].field4;
    v4[1].xyzw = vertices[1].field4;
    v4[2].xyzw = vertices[2].field4;
    v5[0].xyzw = vertices[0].field5;
    v5[1].xyzw = vertices[1].field5;
    v5[2].xyzw = vertices[2].field5;
    v6[0].xyzw = vertices[0].field6;
    v6[1].xyzw = vertices[1].field6;
    v6[2].xyzw = vertices[2].field6;
    v7[0].xyzw = vertices[0].field7;
    v7[1].xyzw = vertices[1].field7;
    v7[2].xyzw = vertices[2].field7;
    v8[0].xyz = vertices[0].field8;
    v8[1].xyz = vertices[1].field8;
    v8[2].xyz = vertices[2].field8;
    v9[0].xyzw = vertices[0].field9;
    v9[1].xyzw = vertices[1].field9;
    v9[2].xyzw = vertices[2].field9;
    v10[0].xyzw = vertices[0].field10;
    v10[1].xyzw = vertices[1].field10;
    v10[2].xyzw = vertices[2].field10;

    precise float4 fxo_precise_188 = (v10[0].xyxx / v10[0].wwww);
    uint4 fxo_ssa_188_0 = asuint((fxo_precise_188));
    precise float4 fxo_precise_197 = (v10[1].xyxx / v10[1].wwww);
    uint4 fxo_ssa_197_0 = asuint((fxo_precise_197));
    precise float4 fxo_precise_206 = (v10[2].xyxx / v10[2].wwww);
    uint4 fxo_ssa_206_0 = asuint((fxo_precise_206));
    uint4 fxo_expr_0 = asuint(fxo_ssa_188_0);
    uint4 fxo_expr_1 = asuint(fxo_ssa_197_0);
    uint4 fxo_expr_2 = asuint(fxo_ssa_206_0);
    uint4 fxo_expr_3 = uint4(fxo_expr_0.x, fxo_expr_0.x, fxo_expr_1.x, fxo_expr_2.x);
    float4 fxo_expr_4 = asfloat(fxo_expr_3);
    bool4 fxo_expr_5 = (fxo_expr_4 < float4(asfloat(3212836864u), asfloat(0u), asfloat(3212836864u), asfloat(3212836864u)));
    float4 fxo_expr_6 = asfloat((fxo_expr_5) ? 0xffffffffu : 0u);
    uint4 fxo_expr_7 = asuint(fxo_expr_6);
    uint4 fxo_expr_8 = asuint(fxo_ssa_188_0);
    uint fxo_expr_9 = asuint(fxo_ssa_197_0).x;
    uint4 fxo_expr_10 = uint4(fxo_expr_8.x, fxo_expr_8.x, fxo_expr_9, asuint(fxo_ssa_206_0).x);
    bool4 fxo_expr_11 = (asfloat(fxo_expr_10) < float4(asfloat(3212836864u), asfloat(0u), asfloat(3212836864u), asfloat(3212836864u)));
    float4 fxo_expr_12 = asfloat((fxo_expr_11) ? 0xffffffffu : 0u);
    uint4 fxo_expr_13 = uint4(fxo_expr_7.z, fxo_expr_7.z, fxo_expr_7.z, fxo_expr_7.z);
    uint4 fxo_expr_14 = uint4(fxo_expr_7.x, fxo_expr_7.x, fxo_expr_7.x, fxo_expr_7.x);
    uint4 fxo_expr_15 = (fxo_expr_13 & fxo_expr_14);
    r0.xy = asuint(fxo_ssa_188_0).xy;
    r0.z = asuint(fxo_ssa_197_0).x;
    r0.w = asuint(fxo_ssa_206_0).x;
    r1.x = (uint4(asuint(fxo_expr_12).w, asuint(fxo_expr_12).w, asuint(fxo_expr_12).w, asuint(fxo_expr_12).w) & uint4(fxo_expr_15.x, fxo_expr_15.x, fxo_expr_15.x, fxo_expr_15.x)).x;
    r1.y = asuint(fxo_ssa_197_0).y;
    r2.x = asuint(asfloat(((asfloat(uint4(asuint(fxo_ssa_188_0).x, asuint(fxo_ssa_188_0).x, asuint(fxo_ssa_197_0).x, asuint(fxo_ssa_206_0).x)) < float4(asfloat(3212836864u), asfloat(0u), asfloat(3212836864u), asfloat(3212836864u)))) ? 0xffffffffu : 0u)).x;
    r2.y = asuint(fxo_ssa_206_0).y;
    r2.zw = asuint(asfloat(((asfloat(uint4(asuint(fxo_ssa_188_0).x, asuint(fxo_ssa_188_0).x, asuint(fxo_ssa_197_0).x, asuint(fxo_ssa_206_0).x)) < float4(asfloat(3212836864u), asfloat(0u), asfloat(3212836864u), asfloat(3212836864u)))) ? 0xffffffffu : 0u)).zw;
    if (asuint((r1.xxxx).x) != 0u) {
        o0.x = ((asfloat(0u)).xxxx).x;
        o1.x = ((asfloat(0u)).xxxx).x;
        o2.x = ((asfloat(0u)).xxxx).x;
        o3.x = ((asfloat(0u)).xxxx).x;
        patchResult.SV_TessFactor[0] = o0.x;
        patchResult.SV_TessFactor[1] = o1.x;
        patchResult.SV_TessFactor[2] = o2.x;
        patchResult.SV_InsideTessFactor[0] = o3.x;
        return patchResult;
    }
    bool4 fxo_expr_16 = (float4(asfloat(1065353216u), asfloat(0u), asfloat(1065353216u), asfloat(1065353216u)) < asfloat(r0.xxzw));
    float4 fxo_expr_17 = asfloat((fxo_expr_16) ? 0xffffffffu : 0u);
    uint4 fxo_expr_18 = asuint(fxo_expr_17);
    bool4 fxo_expr_19 = (float4(asfloat(1065353216u), asfloat(0u), asfloat(1065353216u), asfloat(1065353216u)) < asfloat(r0.xxzw));
    float4 fxo_expr_20 = asfloat((fxo_expr_19) ? 0xffffffffu : 0u);
    uint4 fxo_expr_21 = uint4(fxo_expr_18.z, fxo_expr_18.z, fxo_expr_18.z, fxo_expr_18.z);
    uint4 fxo_expr_22 = uint4(fxo_expr_18.x, fxo_expr_18.x, fxo_expr_18.x, fxo_expr_18.x);
    uint4 fxo_expr_23 = (fxo_expr_21 & fxo_expr_22);
    uint4 fxo_ssa_0 = asuint(asfloat(((float4(asfloat(1065353216u), asfloat(0u), asfloat(1065353216u), asfloat(1065353216u)) < asfloat(r0.xxzw))) ? 0xffffffffu : 0u));
    r0.x = (uint4(asuint(fxo_expr_20).w, asuint(fxo_expr_20).w, asuint(fxo_expr_20).w, asuint(fxo_expr_20).w) & uint4(fxo_expr_23.x, fxo_expr_23.x, fxo_expr_23.x, fxo_expr_23.x)).x;
    r0.zw = fxo_ssa_0.zw;
    if (asuint((r0.xxxx).x) != 0u) {
        o0.x = ((asfloat(0u)).xxxx).x;
        o1.x = ((asfloat(0u)).xxxx).x;
        o2.x = ((asfloat(0u)).xxxx).x;
        o3.x = ((asfloat(0u)).xxxx).x;
        patchResult.SV_TessFactor[0] = o0.x;
        patchResult.SV_TessFactor[1] = o1.x;
        patchResult.SV_TessFactor[2] = o2.x;
        patchResult.SV_InsideTessFactor[0] = o3.x;
        return patchResult;
    }
    r1.z = r0.yyyy.z;
    r1.w = r2.yyyy.w;
    bool4 fxo_expr_24 = (asfloat(r1.zywz) < float4(asfloat(3212836864u), asfloat(3212836864u), asfloat(3212836864u), asfloat(0u)));
    float4 fxo_expr_25 = asfloat((fxo_expr_24) ? 0xffffffffu : 0u);
    uint4 fxo_expr_26 = asuint(fxo_expr_25);
    bool4 fxo_expr_27 = (asfloat(r1.zywz) < float4(asfloat(3212836864u), asfloat(3212836864u), asfloat(3212836864u), asfloat(0u)));
    float4 fxo_expr_28 = asfloat((fxo_expr_27) ? 0xffffffffu : 0u);
    uint4 fxo_expr_29 = uint4(fxo_expr_26.y, fxo_expr_26.y, fxo_expr_26.y, fxo_expr_26.y);
    uint4 fxo_expr_30 = uint4(fxo_expr_26.x, fxo_expr_26.x, fxo_expr_26.x, fxo_expr_26.x);
    uint4 fxo_expr_31 = (fxo_expr_29 & fxo_expr_30);
    r0.x = (uint4(asuint(fxo_expr_28).z, asuint(fxo_expr_28).z, asuint(fxo_expr_28).z, asuint(fxo_expr_28).z) & uint4(fxo_expr_31.x, fxo_expr_31.x, fxo_expr_31.x, fxo_expr_31.x)).x;
    r0.yz = asuint(asfloat(((asfloat(r1.zywz) < float4(asfloat(3212836864u), asfloat(3212836864u), asfloat(3212836864u), asfloat(0u)))) ? 0xffffffffu : 0u)).yz;
    if (asuint((r0.xxxx).x) != 0u) {
        o0.x = ((asfloat(0u)).xxxx).x;
        o1.x = ((asfloat(0u)).xxxx).x;
        o2.x = ((asfloat(0u)).xxxx).x;
        o3.x = ((asfloat(0u)).xxxx).x;
        patchResult.SV_TessFactor[0] = o0.x;
        patchResult.SV_TessFactor[1] = o1.x;
        patchResult.SV_TessFactor[2] = o2.x;
        patchResult.SV_InsideTessFactor[0] = o3.x;
        return patchResult;
    }
    bool4 fxo_expr_32 = (float4(asfloat(1065353216u), asfloat(1065353216u), asfloat(1065353216u), asfloat(0u)) < asfloat(r1.zywz));
    float4 fxo_expr_33 = asfloat((fxo_expr_32) ? 0xffffffffu : 0u);
    uint4 fxo_expr_34 = asuint(fxo_expr_33);
    bool4 fxo_expr_35 = (float4(asfloat(1065353216u), asfloat(1065353216u), asfloat(1065353216u), asfloat(0u)) < asfloat(r1.zywz));
    float4 fxo_expr_36 = asfloat((fxo_expr_35) ? 0xffffffffu : 0u);
    uint4 fxo_expr_37 = uint4(fxo_expr_34.y, fxo_expr_34.y, fxo_expr_34.y, fxo_expr_34.y);
    uint4 fxo_expr_38 = uint4(fxo_expr_34.x, fxo_expr_34.x, fxo_expr_34.x, fxo_expr_34.x);
    uint4 fxo_expr_39 = (fxo_expr_37 & fxo_expr_38);
    r0.x = (uint4(asuint(fxo_expr_36).z, asuint(fxo_expr_36).z, asuint(fxo_expr_36).z, asuint(fxo_expr_36).z) & uint4(fxo_expr_39.x, fxo_expr_39.x, fxo_expr_39.x, fxo_expr_39.x)).x;
    r0.yz = asuint(asfloat(((float4(asfloat(1065353216u), asfloat(1065353216u), asfloat(1065353216u), asfloat(0u)) < asfloat(r1.zywz))) ? 0xffffffffu : 0u)).yz;
    if (asuint((r0.xxxx).x) != 0u) {
        o0.x = ((asfloat(0u)).xxxx).x;
        o1.x = ((asfloat(0u)).xxxx).x;
        o2.x = ((asfloat(0u)).xxxx).x;
        o3.x = ((asfloat(0u)).xxxx).x;
        patchResult.SV_TessFactor[0] = o0.x;
        patchResult.SV_TessFactor[1] = o1.x;
        patchResult.SV_TessFactor[2] = o2.x;
        patchResult.SV_InsideTessFactor[0] = o3.x;
        return patchResult;
    }
    precise float4 fxo_precise_431 = saturate(((asfloat(1008981770u)).xxxx * v10[0].wwww));
    uint4 fxo_ssa_431_0 = asuint((fxo_precise_431));
    precise float4 fxo_precise_439 = mad(asfloat(uint4(asuint(fxo_ssa_431_0).x, asuint(fxo_ssa_431_0).x, asuint(fxo_ssa_431_0).x, asuint(fxo_ssa_431_0).x)), (asfloat(3242196992u)).xxxx, (asfloat(1097859072u)).xxxx);
    uint4 fxo_ssa_439_0 = asuint((fxo_precise_439));
    precise float4 fxo_precise_448 = (abs(v1[0].xxxx) + abs(v1[0].xxxx));
    uint4 fxo_ssa_448_0 = asuint((fxo_precise_448));
    uint4 fxo_ssa_459_0 = asuint((min(asfloat(uint4(asuint(fxo_ssa_439_0).x, asuint(fxo_ssa_439_0).x, asuint(fxo_ssa_439_0).x, asuint(fxo_ssa_439_0).x)), asfloat(uint4(asuint(fxo_ssa_448_0).y, asuint(fxo_ssa_448_0).y, asuint(fxo_ssa_448_0).y, asuint(fxo_ssa_448_0).y)))));
    r0.x = fxo_ssa_459_0.x;
    r0.y = asuint(fxo_ssa_448_0).y;
    o0.x = (asfloat(r0.xxxx)).x;
    o1.x = (asfloat(r0.xxxx)).x;
    o2.x = (asfloat(r0.xxxx)).x;
    o3.x = (asfloat(r0.xxxx)).x;
    patchResult.SV_TessFactor[0] = o0.x;
    patchResult.SV_TessFactor[1] = o1.x;
    patchResult.SV_TessFactor[2] = o2.x;
    patchResult.SV_InsideTessFactor[0] = o3.x;
    return patchResult;

}
// fxo_hull_patch_end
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
    float4 sv_target1 : SV_Target1;
};

struct VS_OUTPUT_1
{
    float4 sv_position0 : SV_Position0;
    float3 texcoord0 : TEXCOORD0;
    float4 texcoord1 : TEXCOORD1;
    float4 color0 : COLOR0;
    float4 texcoord2 : TEXCOORD2;
    nointerpolation float4 texcoord3 : TEXCOORD3;
    float4 texcoord4 : TEXCOORD4;
    float4 texcoord5 : TEXCOORD5;
    float3 texcoord6 : TEXCOORD6;
    float4 texcoord7 : TEXCOORD7;
    float4 texcoord8 : TEXCOORD8;
};

struct PS_OUTPUT_1
{
    float4 sv_target0 : SV_Target0;
    float2 sv_target1 : SV_Target1;
};

struct PS_OUTPUT_2
{
    float4 sv_target0 : SV_Target0;
    float sv_target1 : SV_Target1;
    float sv_target2 : SV_Target2;
};

struct PS_OUTPUT_3
{
    float2 sv_target0 : SV_Target0;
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

struct PS_INPUT
{
    float4 sv_position0 : SV_Position0;
    float4 texcoord0 : TEXCOORD0;
    float4 texcoord1 : TEXCOORD1;
    float4 color0 : COLOR0;
    float4 texcoord2 : TEXCOORD2;
    nointerpolation float4 texcoord3 : TEXCOORD3;
    float4 texcoord4 : TEXCOORD4;
    float3 texcoord5 : TEXCOORD5;
    float4 texcoord6 : TEXCOORD6;
    float3 texcoord7 : TEXCOORD7;
};

VS_OUTPUT fxo_entry0(VS_INPUT input, uniform int OffscreenMode, uniform int ParticleQuality,
    uniform int ParticleTransformMode, uniform int ParticleTransparencyMode)
{
    VS_OUTPUT output;
    float value74, value77, value82, value84, value85, value86, value87, value21, product6, sum7, sum8, value79,
        value83, value88, value95, sum6;
    float2 value81;
    float3 value76, value78, value80, value89, sum9, value94;
    float4 value75, value96, value97, value98;
    uint value90, value91, value92, value93;

    if (OffscreenMode == 1)
    {
        if (!(0.5 < tex2Dlod(g_particlesScalerRTSampler, float4(float2(0.5, 0.5), 0.0, 0.0)).x))
        {
            float2 sum = input.binormal0.xy * input.color1.y + (input.normal0.xy * input.color1.x + input.texcoord6.xy);
            float value;

            if (ParticleQuality == 5 || ParticleQuality == 0)
            {
                value = input.texcoord1.y;
            }
            else
            {
                value = input.texcoord1.y - input.texcoord1.x;
            }

            float3 sum2 = input.position0 - g_cameraPos.xyz;
            float3 sum3 = normalize(sum2) * value + input.position0;
            uint4 value22 = asuint(input.texcoord3.xxxy) & uint4(0x7fffffu, 0x7fffffffu, 0x7f800000u, 0x7fffffu);
            uint2 value23 = value22.xw + 0x800000u;
            uint value24 = asuint(input.texcoord3.x) >> 16u & 32768u;
            int value25 = 113 - int(asuint(input.texcoord3.x) >> 23u & 255u);
            uint value26 = (value25 < 24 ? value23.x >> uint(value25) : 0u) >> 13u;
            uint value27 = value22.y + 0xc8000000u >> 13u;
            uint value28 = ((asuint(input.texcoord3.x) >> 13u | asuint(input.texcoord3.x) >> 3u
                | asuint(input.texcoord3.x)) & 1023u) + 31744u;
            uint value31 = asuint(input.texcoord3.y) >> 13u;
            uint value32 = asuint(input.texcoord3.y) >> 16u & 32768u;
            int value33 = 113 - int(asuint(input.texcoord3.y) >> 23u & 255u);
            uint value34 = (value33 < 24 ? value23.y >> uint(value33) : 0u) >> 13u;
            uint4 value35 = asuint(input.texcoord3.yyzz) & uint4(0x7fffffffu, 0x7f800000u, 0x7fffffu, 0x7fffffffu);
            uint2 value36 = value35.xw + 0xc8000000u >> 13u;
            bool2 condition3 = value35.xw < 0x38800000u;
            bool2 condition4 = 0x47ffe000u < value35.xw;
            uint2 value29 = value22.xw != 0u
                ? uint2(value28, ((value31 | asuint(input.texcoord3.y) >> 3u | asuint(input.texcoord3.y)) & 1023u)
                + 31744u) : 31744u;
            uint value30 = (value22.z == 0x7f800000u ? value29.x : 0x47ffe000u < value22.y ? 31743u
                : value22.y < 0x38800000u ? value26 : value27) & 32767u;
            uint value38 = asuint(input.texcoord3.z) >> 16u & 32768u;
            int value39 = 113 - int(asuint(input.texcoord3.z) >> 23u & 255u);
            uint4 value40 = asuint(input.texcoord3.zwww) & uint4(0x7f800000u, 0x7fffffu, 0x7fffffffu, 0x7f800000u);
            uint2 value37 = condition4 ? 31743u : condition3
                ? uint2(value34, (value39 < 24 ? value35.z + 0x800000u >> uint(value39) : 0u) >> 13u) : value36;
            uint value41 = asuint(input.texcoord3.z) >> 13u | asuint(input.texcoord3.z) >> 3u
                | asuint(input.texcoord3.z);
            bool2 condition5 = value40.xw == 0x7f800000u;
            uint value42 = value38 + ((condition5.x ? (value35.z != 0u ? (value41 & 1023u) + 31744u : 31744u)
                : value37.y) & 32767u);
            uint value43 = asuint(input.texcoord3.w) >> 16u & 32768u;
            int value44 = 113 - int(asuint(input.texcoord3.w) >> 23u & 255u);
            uint value45 = value44 < 24 ? value40.y + 0x800000u >> uint(value44) : 0u;
            uint value46 = 0x47ffe000u < value40.z ? 31743u : value40.z < 0x38800000u ? value45 >> 13u : value40.z
                + 0xc8000000u >> 13u;
            uint value47 = ((asuint(input.texcoord3.w) >> 13u | asuint(input.texcoord3.w) >> 3u
                | asuint(input.texcoord3.w)) & 1023u) + 31744u;
            uint4 value48 = asuint(input.texcoord4.xxxy) & uint4(0x7fffffu, 0x7fffffffu, 0x7f800000u, 0x7fffffu);
            uint2 value49 = value48.xw + 0x800000u;
            uint value50 = asuint(input.texcoord4.x) >> 16u & 32768u;
            int value51 = 113 - int(asuint(input.texcoord4.x) >> 23u & 255u);
            uint value52 = (value51 < 24 ? value49.x >> uint(value51) : 0u) >> 13u;
            uint value53 = value48.y + 0xc8000000u >> 13u;
            uint value54 = ((asuint(input.texcoord4.x) >> 13u | asuint(input.texcoord4.x) >> 3u
                | asuint(input.texcoord4.x)) & 1023u) + 31744u;
            uint value57 = asuint(input.texcoord4.y) >> 13u;
            uint value58 = asuint(input.texcoord4.y) >> 16u & 32768u;
            int value59 = 113 - int(asuint(input.texcoord4.y) >> 23u & 255u);
            uint value60 = (value59 < 24 ? value49.y >> uint(value59) : 0u) >> 13u;
            uint4 value61 = asuint(input.texcoord4.yyzz) & uint4(0x7fffffffu, 0x7f800000u, 0x7fffffu, 0x7fffffffu);
            uint2 value62 = value61.xw + 0xc8000000u >> 13u;
            bool2 condition6 = value61.xw < 0x38800000u;
            bool2 condition7 = 0x47ffe000u < value61.xw;
            uint2 value55 = value48.xw != 0u
                ? uint2(value54, ((value57 | asuint(input.texcoord4.y) >> 3u | asuint(input.texcoord4.y)) & 1023u)
                + 31744u) : 31744u;
            uint value56 = (value48.z == 0x7f800000u ? value55.x : 0x47ffe000u < value48.y ? 31743u
                : value48.y < 0x38800000u ? value52 : value53) & 32767u;
            uint value64 = asuint(input.texcoord4.z) >> 16u & 32768u;
            int value65 = 113 - int(asuint(input.texcoord4.z) >> 23u & 255u);
            uint4 value66 = asuint(input.texcoord4.zwww) & uint4(0x7f800000u, 0x7fffffu, 0x7fffffffu, 0x7f800000u);
            uint2 value63 = condition7 ? 31743u : condition6
                ? uint2(value60, (value65 < 24 ? value61.z + 0x800000u >> uint(value65) : 0u) >> 13u) : value62;
            uint value67 = asuint(input.texcoord4.z) >> 13u | asuint(input.texcoord4.z) >> 3u
                | asuint(input.texcoord4.z);
            bool2 condition8 = value66.xw == 0x7f800000u;
            uint value68 = value64 + ((condition8.x ? (value61.z != 0u ? (value67 & 1023u) + 31744u : 31744u)
                : value63.y) & 32767u);
            uint value69 = asuint(input.texcoord4.w) >> 16u & 32768u;
            int value70 = 113 - int(asuint(input.texcoord4.w) >> 23u & 255u);
            uint value71 = value70 < 24 ? value66.y + 0x800000u >> uint(value70) : 0u;
            uint value72 = 0x47ffe000u < value66.z ? 31743u : value66.z < 0x38800000u ? value71 >> 13u : value66.z
                + 0xc8000000u >> 13u;
            uint value73 = ((asuint(input.texcoord4.w) >> 13u | asuint(input.texcoord4.w) >> 3u
                | asuint(input.texcoord4.w)) & 1023u) + 31744u;
            float sum1;
            float2 product4;

            if (ParticleTransformMode != 2)
            {
                sum1 = input.binormal0.z * input.color1.y + (input.normal0.z * input.color1.x + input.texcoord6.z);

                if (ParticleTransformMode == 1)
                {
                    product4 = sum * abs(input.texcoord0.x);
                }
            }

            bool condition;
            uint value7, value12, value13, value9;
            uint3 value8;

            if (ParticleTransparencyMode == 0)
            {
                float factor = saturate(length(sum2) * g_lodCameraPos.w / g_visTunnelParticlesParams.workingDistance);
                float factor1 = saturate(input.texcoord2.y);
                uint3 value1 = asuint(factor) & uint3(0x7fffffu, 0x7fffffffu, 0x7f800000u);
                uint value2 = asuint(factor) >> 16u & 32768u;
                int value3 = 113 - int(asuint(factor) >> 23u & 255u);
                uint value4 = value3 < 24 ? value1.x + 0x800000u >> uint(value3) : 0u;
                uint value5 = 0x47ffe000u < value1.y ? 31743u : value1.y < 0x38800000u ? value4 >> 13u : value1.y
                    + 0xc8000000u >> 13u;
                uint value6 = (asuint(factor) | (asuint(factor) >> 13u | asuint(factor) >> 3u)) & 1023u;

                value7 = value2 + ((value1.z == 0x7f800000u ? (value1.x != 0u ? value6 + 31744u : 31744u) : value5)
                    & 32767u);
                value8 = asuint(factor1) & uint3(0x7fffffu, 0x7fffffffu, 0x7f800000u);
                value9 = asuint(factor1) >> 16u & 32768u;

                int value10 = 113 - int(asuint(factor1) >> 23u & 255u);
                uint value11 = value10 < 24 ? value8.x + 0x800000u >> uint(value10) : 0u;

                value12 = 0x47ffe000u < value8.y ? 31743u : value8.y < 0x38800000u ? value11 >> 13u : value8.y
                    + 0xc8000000u >> 13u;
                value13 = ((asuint(factor1) | (asuint(factor1) >> 13u | asuint(factor1) >> 3u)) & 1023u) + 31744u;
                condition = value8.x != 0u;
            }

            float product, value15;
            float2 product1, product2, product3;
            float3 direction;

            if (ParticleTransformMode == 2)
            {
                bool condition1 = input.texcoord0.x < 0.0;
                int value14 = 0.0 < input.texcoord0.x ? 1 : 0;

                product = sqrt(1.0 - min(dot(input.texcoord0.yz, input.texcoord0.yz), 1.0))
                    * float(value14 + (condition1 ? -1 : 0));

                float3 sum4 = sum3 - g_cameraPos.xyz;
                float dotProduct = dot(sum4, float3(product, input.texcoord0.yz));
                float2 sum5 = sum4.yz - dotProduct * input.texcoord0.yz;

                direction = normalize(float3(sum5.y, sum4.x - dotProduct * product, sum5.x));
                product1 = input.texcoord0.yz * direction.xy;
                product2 = direction.yz * input.texcoord0.yz;
                product3 = sum.y * input.texcoord0.yz;
            }
            else if (ParticleTransformMode == 1)
            {
                value15 = product4.x;
            }

            float value16;

            if (ParticleTransformMode == 2)
            {
                value15 = (product2.y - product1.x) * sum.x + sum.y * product;
            }
            else if (ParticleTransformMode == 1)
            {
                value16 = product4.y;
            }

            float value17;

            if (ParticleTransformMode == 2)
            {
                value16 = (direction.x * product - product1.y) * sum.x + product3.x;
            }
            else if (ParticleTransformMode == 1)
            {
                value17 = sum1 * abs(input.texcoord0.x);
            }

            if (ParticleTransformMode == 2)
            {
                value17 = (product2.x - product * direction.z) * sum.x + product3.y;
            }

            float value18, factor2;
            float4 transformed, transformed1;

            if (ParticleTransformMode != 0)
            {
                transformed = mul(float4(float3(value15 + sum3.x, value16 + sum3.y, value17 + sum3.z), 1.0),
                    g_viewProjMat);
            }
            else
            {
                float ratio = abs(input.texcoord0.x) / g_lodCameraPos.w;
                float2 product5 = ratio * sum;

                transformed1 = mul(float4(sum3, 1.0), g_viewProjMat);
                sum6 = product5.x * g_aspect_ratio + transformed1.x;
                sum7 = product5.y + transformed1.y;
                factor2 = saturate((transformed1.w - input.texcoord1.z) / (input.texcoord1.w - input.texcoord1.z));
                sum8 = ratio * sum1 + transformed1.z - transformed1.w * (0.0001 >= factor2 ? 1.0 : 0.0);
                value18 = transformed1.w;
            }

            float3 value19;

            if (ParticleTransformMode != 0)
            {
                value18 = transformed.w;
            }
            else
            {
                value19 = mul(float3(sum6, sum7, sum8), (float3x3)g_invViewProjMat);
            }

            if (ParticleTransformMode != 0)
            {
                value19 = mul(transformed.xyz, (float3x3)g_invViewProjMat);
            }

            sum9 = value18 * g_invViewProjMat[3].xyz + value19;

            float sum12;

            if (ParticleQuality == 4)
            {
                bool condition2 = 0.0 < g_asmParams.x;
                float value20;

                if (condition2)
                {
                    float3 transformed2 = mul(float4(sum9, 1.0), g_asmDistantIndexTexMat).xyz;
                    float4 asmDistantIndexTextureSample = tex2Dlod(g_asmDistantIndexSampler,
                        float4(transformed2.xy, 0.0, 0.0));
                    float2 sum10 = floor(abs(asmDistantIndexTextureSample.w)) * g_asmParams.xy * transformed2.xy
                        + asmDistantIndexTextureSample.xy;
                    float sum11 = transformed2.z + asmDistantIndexTextureSample.z;
                    float4 factor3 = saturate(g_asmParams.xyxy * float4(-0.6, -0.6, 0.6, 0.0) + sum10.xyxy);
                    float asmDepthAtlasTextureSample = g_asmDepthAtlasTexture.SampleCmpLevelZero(SS_ASMDEPTHATLASSAMPLERLINEAR_shared, factor3.xy, sum11);
                    float asmDepthAtlasTextureSample1 = g_asmDepthAtlasTexture.SampleCmpLevelZero(SS_ASMDEPTHATLASSAMPLERLINEAR_shared, factor3.zw, sum11);

                    value20 = (g_asmDepthAtlasTexture.SampleCmpLevelZero(SS_ASMDEPTHATLASSAMPLERLINEAR_shared,
                        saturate(g_asmParams.xy * float2(0.0, 0.6) + sum10), sum11)
                        + (asmDepthAtlasTextureSample + asmDepthAtlasTextureSample1)) * 0.33333334;
                }
                else
                {
                    value20 = 0.0;
                }

                value21 = condition2 ? value20 : 1.0;
                sum12 = input.texcoord5.w + 0.0001;
            }

            float dotProduct1;
            float3 direction1;

            if (ParticleQuality == 2 || ParticleQuality == 3 || ParticleQuality == 4)
            {
                direction1 = normalize(sum9 - (g_cameraDir * (abs(input.texcoord0.x) * input.texcoord4.x) + sum3));

                if (ParticleQuality == 4)
                {
                    dotProduct1 = dot(direction1, -g_cameraDir);
                }
            }

            if (ParticleTransformMode == 0)
            {
                value74 = transformed1.w;
            }
            else
            {
                value74 = transformed.w;
            }

            value75 = input.tangent0.xyxy * input.color1.xyxy + input.texcoord7;

            if (ParticleQuality != 4)
            {
                value76 = 0.0;

                if (ParticleQuality == 5 || ParticleQuality == 0 || ParticleQuality == 1)
                {
                    value77 = 0.0;
                }
            }

            value78 = input.color0.xyz;
            value80 = input.texcoord1.xzw;

            if (ParticleTransparencyMode == 0)
            {
                value82 = asfloat(value7
                    + (value9 + ((value8.z == 0x7f800000u ? (condition ? value13 : 31744u) : value12)
                    & 32767u) << 16u));
            }
            else
            {
                value82 = input.texcoord2.y;
            }

            if (ParticleQuality == 5 || ParticleQuality == 0 || ParticleQuality == 1)
            {
                value84 = 0.0;
            }
            else
            {
                value84 = direction1.x;
                value85 = direction1.y;
            }

            if (ParticleQuality != 4)
            {
                value86 = 1.0;

                if (ParticleQuality == 5)
                {
                    value87 = 0.0;
                }
            }

            if (ParticleQuality == 2 || ParticleQuality == 3 || ParticleQuality == 4)
            {
                value87 = direction1.z;
            }
            else if (ParticleQuality == 5)
            {
                value89 = 0.0;
            }

            if (ParticleQuality == 4)
            {
                value89 = g_cameraDir * (dotProduct1 * 2.0) + direction1;
            }

            value90 = (value32 + ((value35.y == 0x7f800000u ? value29.y : value37.x) & 32767u) << 16u)
                + (value24 + value30);

            if (ParticleQuality == 5 || ParticleQuality == 0 || ParticleQuality == 1)
            {
                value21 = 1.0;
            }

            value94 = input.texcoord5.xzw;
            value96 = g_sh9[0];
            value97 = g_sh9[1];
            value98 = g_sh9[2];

            if (ParticleTransformMode != 0)
            {
                sum7 = transformed.y;
                sum8 = transformed.z;
            }
            else
            {
                value79 = factor2 * input.color0.w;
            }

            if (ParticleTransformMode != 0)
            {
                value79 = input.color0.w;
            }

            value83 = saturate(input.texcoord2.z);
            value81 = input.texcoord2.xw;

            if (ParticleTransformMode == 0)
            {
                value88 = transformed1.w;
            }
            else
            {
                value88 = transformed.w;
            }

            value91 = (value43 + ((condition5.y ? (value40.y != 0u ? value47 : 31744u) : value46) & 32767u) << 16u)
                + value42;
            value92 = (value58 + ((value61.y == 0x7f800000u ? value55.y : value63.x) & 32767u) << 16u)
                + (value50 + value56);
            value93 = (value69 + ((condition8.y ? (value66.y != 0u ? value73 : 31744u) : value72) & 32767u) << 16u)
                + value68;

            if (ParticleQuality != 4)
            {
                value95 = input.texcoord5.y;
            }
            else
            {
                value95 = pow(saturate(dot(normalize(sum9 - g_cameraPos.xyz), -g_sunLight.m_dir)), sum12) * value21
                    * input.texcoord5.y;
            }

            if (ParticleTransformMode != 0)
            {
                sum6 = transformed.x;
            }
        }
        else
        {
            value74 = -1.0;
            value75 = -1.0;

            if (ParticleQuality != 4)
            {
                value76 = -1.0;

                if (ParticleQuality == 5 || ParticleQuality == 0 || ParticleQuality == 1)
                {
                    value77 = -1.0;
                }
            }

            value78 = -1.0;
            value80 = -1.0;
            value82 = -1.0;
            value84 = -1.0;

            if (ParticleQuality == 2 || ParticleQuality == 3 || ParticleQuality == 4)
            {
                value85 = -1.0;
            }

            if (ParticleQuality != 4)
            {
                value86 = -1.0;
            }

            if (ParticleQuality >= 2)
            {
                value87 = -1.0;

                if (ParticleQuality >= 4)
                {
                    value89 = -1.0;
                }
            }

            value90 = 0xffffffffu;
            sum9 = -1.0;

            if (ParticleQuality == 5 || ParticleQuality == 0 || ParticleQuality == 1 || ParticleQuality == 4)
            {
                value21 = -1.0;
            }

            value94 = -1.0;
            value96 = -1.0;
            value97 = -1.0;
            value98 = -1.0;
            sum7 = -1.0;
            sum8 = -1.0;
            value79 = -1.0;
            value83 = -1.0;
            value81 = -1.0;
            value88 = -1.0;
            value91 = 0xffffffffu;
            value92 = 0xffffffffu;
            value93 = 0xffffffffu;
            value95 = -1.0;
            sum6 = -1.0;
        }
    }
    else if (ParticleTransformMode == 2)
    {
        bool condition9 = input.texcoord0.x < 0.0;
        int value99 = 0.0 < input.texcoord0.x ? 1 : 0;

        product6 = sqrt(1.0 - min(dot(input.texcoord0.yz, input.texcoord0.yz), 1.0))
            * float(value99 + (condition9 ? -1 : 0));
    }

    bool condition10, condition15;
    float factor5, sum22, value178, dotProduct4, sum23;
    float3 product16, sum25, direction4;
    float4 transformed3, transformed4;
    uint value111, value116, value117, value132, value147, value163, value170, value174, value112, value164, value171;
    uint2 value169;
    uint3 value114;
    uint4 value166;

    if (OffscreenMode != 1 || ParticleQuality != 5)
    {
        float3 sum13 = input.position0 - g_cameraPos.xyz;
        float3 direction2 = normalize(sum13);
        bool condition16;

        if (ParticleQuality != 5)
        {
            float dotProduct2 = dot(sum13, sum13);
            float4 factor7 = saturate((input.position0.xzxz - g_fogParams.m_innerBB) * g_fogParams.m_outerBB);
            float2 value148 = max(factor7.yw, factor7.xz);
            float value149 = 0.0 != g_fogParams.m_colorEdgeFog.w
                ? saturate((g_fogParams.m_scatterStartEnabled.z - input.position0.y * 0.001)
                * g_fogParams.m_scatterStartEnabled.w) * max(value148.y, value148.x) : 0.0;
            float product12 = (0.001 < abs(sum13.y) ? sum13.y : 0.001) * g_fogParams.m_densityHeightFalloffDistance.y;
            float ratio2 = (1.0 - exp2(-product12)) * g_fogParamsView.x / product12;
            float product13 = dotProduct2 * rsqrt(dotProduct2);
            float3 product14 = pow(saturate(dot(direction2, -g_sunLight.m_dir)),
                max(g_fogParams.m_scatterColorSunExp.w, 0.0001)) * g_fogParams.m_scatterColorSunExp.xyz;
            float product15 = max(product13 - g_fogParams.m_scatterStartEnabled.x, 0.0) * ratio2;
            float blended = lerp(1.0
                - min(exp2(-(max(product13 - g_fogParams.m_densityHeightFalloffDistance.z, 0.0) * ratio2)), 1.0), 1.0,
                value149);

            product16 = (g_fogParams.m_colorEdgeFog.xyz * blended
                + lerp(1.0 - min(exp2(-product15), 1.0), 1.0, value149) * product14)
                * g_fogParams.m_scatterStartEnabled.y;
            sum23 = 1.0 - blended * g_fogParams.m_scatterStartEnabled.y;
            condition15 = 0.0 != g_localFogForwardEnable.x;

            if (OffscreenMode != 1 && ParticleQuality == 4)
            {
                sum22 = input.texcoord5.w + 0.0001;
                condition16 = 0.0 < g_asmParams.x;
            }
        }

        float sum20, sum21, vectorLength, sum19;
        float3 sum16;

        if (OffscreenMode != 1)
        {
            float2 sum14 = input.binormal0.xy * input.color1.y
                + (input.normal0.xy * input.color1.x + input.texcoord6.xy);
            float value100;

            if (ParticleQuality == 5 || ParticleQuality == 0)
            {
                value100 = input.texcoord1.y;
            }
            else
            {
                value100 = input.texcoord1.y - input.texcoord1.x;
            }

            sum16 = direction2 * value100 + input.position0;

            uint value118 = asuint(input.texcoord3.w) >> 16u & 32768u;
            int value119 = 113 - int(asuint(input.texcoord3.w) >> 23u & 255u);
            uint4 value120 = asuint(input.texcoord3.zwww) & uint4(0x7f800000u, 0x7fffffu, 0x7fffffffu, 0x7f800000u);
            uint value121 = value119 < 24 ? value120.y + 0x800000u >> uint(value119) : 0u;
            uint value122 = 0x47ffe000u < value120.z ? 31743u : value120.z < 0x38800000u ? value121 >> 13u : value120.z
                + 0xc8000000u >> 13u;
            uint value123 = (asuint(input.texcoord3.w) >> 13u | asuint(input.texcoord3.w) >> 3u
                | asuint(input.texcoord3.w)) & 1023u;
            bool2 condition11 = value120.xw == 0x7f800000u;
            uint value124 = value118
                + ((condition11.y ? (value120.y != 0u ? value123 + 31744u : 31744u) : value122) & 32767u) << 16u;
            uint value125 = asuint(input.texcoord3.z) >> 16u & 32768u;
            int value126 = 113 - int(asuint(input.texcoord3.z) >> 23u & 255u);
            uint4 value127 = asuint(input.texcoord3.yyzz) & uint4(0x7fffffffu, 0x7f800000u, 0x7fffffu, 0x7fffffffu);
            uint value128 = (value126 < 24 ? value127.z + 0x800000u >> uint(value126) : 0u) >> 13u;
            uint2 value129 = value127.xw + 0xc8000000u >> 13u;
            bool2 condition12 = value127.xw < 0x38800000u;
            uint value131 = (asuint(input.texcoord3.z) >> 13u | asuint(input.texcoord3.z) >> 3u
                | asuint(input.texcoord3.z)) & 1023u;
            uint value133 = asuint(input.texcoord4.w) >> 16u & 32768u;
            int value134 = 113 - int(asuint(input.texcoord4.w) >> 23u & 255u);
            uint4 value135 = asuint(input.texcoord4.zwww) & uint4(0x7f800000u, 0x7fffffu, 0x7fffffffu, 0x7f800000u);
            uint value136 = value134 < 24 ? value135.y + 0x800000u >> uint(value134) : 0u;
            uint value137 = 0x47ffe000u < value135.z ? 31743u : value135.z < 0x38800000u ? value136 >> 13u : value135.z
                + 0xc8000000u >> 13u;
            uint value138 = (asuint(input.texcoord4.w) >> 13u | asuint(input.texcoord4.w) >> 3u
                | asuint(input.texcoord4.w)) & 1023u;
            bool2 condition13 = value135.xw == 0x7f800000u;
            uint value139 = value133
                + ((condition13.y ? (value135.y != 0u ? value138 + 31744u : 31744u) : value137) & 32767u) << 16u;
            uint value140 = asuint(input.texcoord4.z) >> 16u & 32768u;
            int value141 = 113 - int(asuint(input.texcoord4.z) >> 23u & 255u);
            uint4 value142 = asuint(input.texcoord4.yyzz) & uint4(0x7fffffffu, 0x7f800000u, 0x7fffffu, 0x7fffffffu);
            uint value143 = (value141 < 24 ? value142.z + 0x800000u >> uint(value141) : 0u) >> 13u;
            uint2 value144 = value142.xw + 0xc8000000u >> 13u;
            bool2 condition14 = value142.xw < 0x38800000u;
            uint value146 = (asuint(input.texcoord4.z) >> 13u | asuint(input.texcoord4.z) >> 3u
                | asuint(input.texcoord4.z)) & 1023u;
            uint value151 = asuint(input.texcoord3.y) >> 16u & 32768u;
            int value152 = 113 - int(asuint(input.texcoord3.y) >> 23u & 255u);
            uint4 value153 = asuint(input.texcoord3.xxxy) & uint4(0x7fffffu, 0x7fffffffu, 0x7f800000u, 0x7fffffu);
            uint2 value154 = value153.xw + 0x800000u;
            uint2 value130 = 0x47ffe000u < value127.xw ? 31743u : condition12
                ? uint2((value152 < 24 ? value154.y >> uint(value152) : 0u) >> 13u, value128) : value129;

            value132 = value124 + (value125
                + ((condition11.x ? (value127.z != 0u ? value131 + 31744u : 31744u) : value130.y) & 32767u));

            uint value155 = ((asuint(input.texcoord3.y) >> 13u | asuint(input.texcoord3.y) >> 3u
                | asuint(input.texcoord3.y)) & 1023u) + 31744u;
            uint value158 = asuint(input.texcoord3.x) >> 16u & 32768u;
            int value159 = 113 - int(asuint(input.texcoord3.x) >> 23u & 255u);
            uint value160 = value159 < 24 ? value154.x >> uint(value159) : 0u;
            uint value161 = 0x47ffe000u < value153.y ? 31743u : value153.y < 0x38800000u ? value160 >> 13u : value153.y
                + 0xc8000000u >> 13u;
            uint value162 = asuint(input.texcoord3.x) >> 13u;
            uint2 value156 = value153.xw != 0u
                ? uint2(((value162 | asuint(input.texcoord3.x) >> 3u | asuint(input.texcoord3.x)) & 1023u) + 31744u,
                value155) : 31744u;
            uint value157 = (value127.y == 0x7f800000u ? value156.y : value130.x) & 32767u;

            value163 = (value151 + value157 << 16u)
                + (value158 + ((value153.z == 0x7f800000u ? value156.x : value161) & 32767u));
            value164 = asuint(input.texcoord4.y) >> 16u & 32768u;

            int value165 = 113 - int(asuint(input.texcoord4.y) >> 23u & 255u);

            value166 = asuint(input.texcoord4.xxxy) & uint4(0x7fffffu, 0x7fffffffu, 0x7f800000u, 0x7fffffu);

            uint2 value167 = value166.xw + 0x800000u;
            uint2 value145 = 0x47ffe000u < value142.xw ? 31743u : condition14
                ? uint2((value165 < 24 ? value167.y >> uint(value165) : 0u) >> 13u, value143) : value144;

            value147 = value139 + (value140
                + ((condition13.x ? (value142.z != 0u ? value146 + 31744u : 31744u) : value145.y) & 32767u));

            uint value168 = ((asuint(input.texcoord4.y) >> 13u | asuint(input.texcoord4.y) >> 3u
                | asuint(input.texcoord4.y)) & 1023u) + 31744u;

            value171 = asuint(input.texcoord4.x) >> 16u & 32768u;

            int value172 = 113 - int(asuint(input.texcoord4.x) >> 23u & 255u);
            uint value173 = value172 < 24 ? value167.x >> uint(value172) : 0u;

            value174 = 0x47ffe000u < value166.y ? 31743u : value166.y < 0x38800000u ? value173 >> 13u : value166.y
                + 0xc8000000u >> 13u;

            uint value175 = asuint(input.texcoord4.x) >> 13u;

            value169 = value166.xw != 0u
                ? uint2(((value175 | asuint(input.texcoord4.x) >> 3u | asuint(input.texcoord4.x)) & 1023u) + 31744u,
                value168) : 31744u;
            value170 = (value142.y == 0x7f800000u ? value169.y : value145.x) & 32767u;

            if (ParticleTransparencyMode == 0)
            {
                vectorLength = length(sum13);

                float factor4 = saturate(vectorLength * g_lodCameraPos.w / g_visTunnelParticlesParams.workingDistance);
                uint value105 = asuint(factor4) >> 16u & 32768u;
                int value106 = 113 - int(asuint(factor4) >> 23u & 255u);
                uint3 value107 = asuint(factor4) & uint3(0x7fffffu, 0x7fffffffu, 0x7f800000u);
                uint value108 = value106 < 24 ? value107.x + 0x800000u >> uint(value106) : 0u;
                uint value109 = 0x47ffe000u < value107.y ? 31743u : value107.y < 0x38800000u ? value108 >> 13u
                    : value107.y + 0xc8000000u >> 13u;
                uint value110 = (asuint(factor4) | (asuint(factor4) >> 13u | asuint(factor4) >> 3u)) & 1023u;

                value111 = value105 + ((value107.z == 0x7f800000u ? (value107.x != 0u ? value110 + 31744u : 31744u)
                    : value109) & 32767u);

                float factor6 = saturate(input.texcoord2.y);

                value112 = asuint(factor6) >> 16u & 32768u;

                int value113 = 113 - int(asuint(factor6) >> 23u & 255u);

                value114 = asuint(factor6) & uint3(0x7fffffu, 0x7fffffffu, 0x7f800000u);

                uint value115 = value113 < 24 ? value114.x + 0x800000u >> uint(value113) : 0u;

                value116 = 0x47ffe000u < value114.y ? 31743u : value114.y < 0x38800000u ? value115 >> 13u : value114.y
                    + 0xc8000000u >> 13u;
                value117 = ((asuint(factor6) | (asuint(factor6) >> 13u | asuint(factor6) >> 3u)) & 1023u) + 31744u;
                condition10 = value114.x != 0u;
            }

            float sum15, value101;
            float2 product8, product7, product10, product11;
            float3 direction3;

            if (ParticleTransformMode == 2)
            {
                product7 = input.texcoord0.yz * sum14.y;

                float3 sum17 = sum16 - g_cameraPos.xyz;
                float dotProduct3 = dot(sum17, float3(product6, input.texcoord0.yz));
                float2 sum18 = sum17.yz - dotProduct3 * input.texcoord0.yz;

                direction3 = normalize(float3(sum18.y, sum17.x - dotProduct3 * product6, sum18.x));
                product10 = input.texcoord0.yz * direction3.xy;
                product11 = direction3.yz * input.texcoord0.yz;
            }
            else
            {
                sum15 = input.binormal0.z * input.color1.y + (input.normal0.z * input.color1.x + input.texcoord6.z);

                if (ParticleTransformMode == 1)
                {
                    product8 = sum14 * abs(input.texcoord0.x);
                    value101 = product8.x;
                }
            }

            float value102;

            if (ParticleTransformMode == 2)
            {
                value101 = (product11.y - product10.x) * sum14.x + product6 * sum14.y;
            }
            else if (ParticleTransformMode == 1)
            {
                value102 = product8.y;
            }

            float value103;

            if (ParticleTransformMode == 2)
            {
                value102 = (direction3.x * product6 - product10.y) * sum14.x + product7.x;
            }
            else if (ParticleTransformMode == 1)
            {
                value103 = sum15 * abs(input.texcoord0.x);
            }

            if (ParticleTransformMode == 2)
            {
                value103 = (product11.x - product6 * direction3.z) * sum14.x + product7.y;
            }

            float value104;

            if (ParticleTransformMode != 0)
            {
                transformed3 = mul(float4(float3(value101 + sum16.x, value102 + sum16.y, value103 + sum16.z), 1.0),
                    g_viewProjMat);
            }
            else
            {
                float ratio1 = abs(input.texcoord0.x) / g_lodCameraPos.w;
                float2 product9 = sum14 * ratio1;

                transformed4 = mul(float4(sum16, 1.0), g_viewProjMat);
                factor5 = saturate((transformed4.w - input.texcoord1.z) / (input.texcoord1.w - input.texcoord1.z));
                sum19 = transformed4.x + product9.x * g_aspect_ratio;
                sum20 = transformed4.y + product9.y;
                sum21 = transformed4.z + sum15 * ratio1 - transformed4.w * (0.0001 >= factor5 ? 1.0 : 0.0);
                value104 = transformed4.w;
            }

            float3 value176;

            if (ParticleTransformMode != 0)
            {
                value104 = transformed3.w;
            }
            else
            {
                value176 = mul(float3(sum19, sum20, sum21), (float3x3)g_invViewProjMat);
            }

            if (ParticleTransformMode != 0)
            {
                value176 = mul(transformed3.xyz, (float3x3)g_invViewProjMat);
            }

            sum25 = value104 * g_invViewProjMat[3].xyz + value176;

            if (ParticleQuality == 4)
            {
                float value177;

                if (condition16)
                {
                    float3 transformed6 = mul(float4(sum25, 1.0), g_asmDistantIndexTexMat).xyz;
                    float4 asmDistantIndexTextureSample1 = tex2Dlod(g_asmDistantIndexSampler,
                        float4(transformed6.xy, 0.0, 0.0));
                    float2 sum26 = floor(abs(asmDistantIndexTextureSample1.w)) * g_asmParams.xy * transformed6.xy
                        + asmDistantIndexTextureSample1.xy;
                    float sum27 = transformed6.z + asmDistantIndexTextureSample1.z;
                    float4 factor9 = saturate(g_asmParams.xyxy * float4(-0.6, -0.6, 0.6, 0.0) + sum26.xyxy);
                    float asmDepthAtlasTextureSample2 = g_asmDepthAtlasTexture.SampleCmpLevelZero(SS_ASMDEPTHATLASSAMPLERLINEAR_shared, factor9.xy, sum27);
                    float asmDepthAtlasTextureSample3 = g_asmDepthAtlasTexture.SampleCmpLevelZero(SS_ASMDEPTHATLASSAMPLERLINEAR_shared, factor9.zw, sum27);

                    value177 = (g_asmDepthAtlasTexture.SampleCmpLevelZero(SS_ASMDEPTHATLASSAMPLERLINEAR_shared,
                        saturate(g_asmParams.xy * float2(0.0, 0.6) + sum26), sum27)
                        + (asmDepthAtlasTextureSample2 + asmDepthAtlasTextureSample3)) * 0.33333334;
                }
                else
                {
                    value177 = 0.0;
                }

                value178 = condition16 ? value177 : 1.0;
            }
        }

        if (ParticleQuality != 5)
        {
            if (g_volumetricFogParams.fogEnabled != 0u)
            {
                if (OffscreenMode == 1 || ParticleTransparencyMode == 1)
                {
                    vectorLength = length(sum13);
                }

                float3 transformed5 = mul(float4(input.position0, 1.0), g_jitteredViewProjMat).xyw;
                float2 factor8 = saturate(transformed5.xy / transformed5.z * float2(0.5, -0.5) + 0.5);
                float value150 = float(g_volumetricFogParams.fogTextureDepth);
                float sum24 = value150 * (vectorLength / g_volumetricFogParams.fogDistance)
                    / g_volumetricFogParams.curveCConst + 1.0;
                float4 volumetricFogTextureSample = g_volumetricFogTexture.SampleLevel(SS_FILTER_LINEAR_ADDRESS_CLAMP_shared, float3(factor8, saturate(log2(sum24) * g_volumetricFogParams.curvePConst * 1.0000002 / value150)), 0.0);

                product16 = product16 * volumetricFogTextureSample.w + volumetricFogTextureSample.xyz;
                sum23 *= volumetricFogTextureSample.w;
            }

            if (OffscreenMode != 1 && (ParticleQuality == 2 || ParticleQuality == 3 || ParticleQuality == 4))
            {
                direction4 = normalize(sum25 - (g_cameraDir * (abs(input.texcoord0.x) * input.texcoord4.x) + sum16));

                if (ParticleQuality == 4)
                {
                    dotProduct4 = dot(direction4, -g_cameraDir);
                }
            }
        }

        if (OffscreenMode != 1 && ParticleTransformMode == 0)
        {
            output.sv_position0 = float4(sum19, sum20, sum21, transformed4.w);
        }
        else if (OffscreenMode != 1)
        {
            output.sv_position0 = transformed3;
        }
    }

    if (OffscreenMode == 1)
    {
        output.sv_position0 = float4(sum6, sum7, sum8, value74);
        output.texcoord0 = value75;
    }
    else
    {
        output.texcoord0 = input.tangent0.xyxy * input.color1.xyxy + input.texcoord7;

        if (ParticleQuality == 5)
        {
            output.texcoord1 = 0.0;
        }
    }

    if (ParticleQuality != 5)
    {
        output.texcoord1 = float4(condition15 ? product16 * g_localFogForwardParams.w + g_localFogForwardParams.xyz
            : product16, condition15 ? sum23 * g_localFogForwardParams.w : sum23);
    }
    else if (OffscreenMode == 1)
    {
        output.texcoord1 = float4(value76, value77);
    }

    if (OffscreenMode == 1)
    {
        output.color0.xyz = value78;
    }
    else
    {
        output.color0.xyz = input.color0.xyz;

        if (ParticleTransformMode == 0)
        {
            output.color0.w = factor5 * input.color0.w;
        }
        else
        {
            output.color0.w = input.color0.w;
        }
    }

    if (OffscreenMode == 1)
    {
        output.color0.w = value79;
        output.texcoord2 = value80;
    }
    else
    {
        output.texcoord2 = input.texcoord1.xzw;

        if (ParticleTransparencyMode == 0)
        {
            output.texcoord3.y = asfloat((value112
                + ((value114.z == 0x7f800000u ? (condition10 ? value117 : 31744u) : value116) & 32767u) << 16u)
                + value111);
        }
    }

    if (OffscreenMode == 1)
    {
        output.texcoord3.y = value82;
    }
    else
    {
        if (ParticleTransparencyMode == 1)
        {
            output.texcoord3.y = input.texcoord2.y;
        }

        output.texcoord3.xzw = float3(input.texcoord2.x, saturate(input.texcoord2.z), input.texcoord2.w);
    }

    if (OffscreenMode == 1)
    {
        output.texcoord3.xzw = float3(value81.x, value83, value81.y);
    }
    else if (ParticleQuality == 5 || ParticleQuality == 0 || ParticleQuality == 1)
    {
        output.texcoord4.y = 1.0;
    }
    else
    {
        output.texcoord4.y = direction4.y;
    }

    if (OffscreenMode == 1)
    {
        if (ParticleQuality == 5 || ParticleQuality == 0 || ParticleQuality == 1)
        {
            output.texcoord4.y = value86;
        }
        else
        {
            output.texcoord4.y = value85;
        }

        if (ParticleQuality >= 2)
        {
            output.texcoord4.xz = float2(value84, value87);
        }
    }
    else if (ParticleQuality == 5 || ParticleQuality == 0 || ParticleQuality == 1)
    {
        output.texcoord4.xz = 0.0;
    }
    else
    {
        output.texcoord4.xz = direction4.xz;
    }

    if (OffscreenMode == 1)
    {
        if (ParticleQuality <= 1)
        {
            output.texcoord4.xz = value76.xy;
        }

        output.texcoord4.w = value88;
    }
    else
    {
        if (ParticleTransformMode == 0)
        {
            output.texcoord4.w = transformed4.w;
        }
        else
        {
            output.texcoord4.w = transformed3.w;
        }

        if (ParticleQuality != 4)
        {
            output.texcoord5 = 0.0;
        }
        else
        {
            output.texcoord5 = g_cameraDir * (dotProduct4 * 2.0) + direction4;
        }
    }

    if (OffscreenMode == 1)
    {
        if (ParticleQuality >= 4)
        {
            output.texcoord5 = value89;
        }
        else if (ParticleQuality <= 1)
        {
            output.texcoord5 = float3(value76.z, value77, value84);
        }
        else
        {
            output.texcoord5 = value76;
        }

        output.texcoord6 = uint4(value90, value91, value92, value93);
    }
    else
    {
        output.texcoord6 = uint4(value163, value132, (value164 + value170 << 16u)
            + (value171 + ((value166.z == 0x7f800000u ? value169.x : value174) & 32767u)), value147);
        output.texcoord8.xyz = sum25;
    }

    if (OffscreenMode == 1)
    {
        output.texcoord8.xyz = sum9;
    }
    else if (ParticleQuality != 4)
    {
        output.texcoord8.w = 1.0;
    }
    else
    {
        output.texcoord8.w = value178;
    }

    if (OffscreenMode == 1)
    {
        if (ParticleQuality == 5 || ParticleQuality == 0 || ParticleQuality == 1 || ParticleQuality == 4)
        {
            output.texcoord8.w = value21;
        }
        else
        {
            output.texcoord8.w = value86;
        }

        output.texcoord9.y = value95;
    }
    else
    {
        if (ParticleQuality != 4)
        {
            output.texcoord9.y = input.texcoord5.y;
        }
        else
        {
            output.texcoord9.y = pow(saturate(dot(normalize(sum25 - g_cameraPos.xyz), -g_sunLight.m_dir)), sum22)
                * value178 * input.texcoord5.y;
        }

        output.texcoord9.xzw = input.texcoord5.xzw;
    }

    if (OffscreenMode == 1)
    {
        output.texcoord9.xzw = value94;
        output.normal0 = value96;
    }
    else
    {
        output.normal0 = g_sh9[0];
        output.binormal0 = g_sh9[1];
    }

    if (OffscreenMode == 1)
    {
        output.binormal0 = value97;
        output.tangent0 = value98;
    }
    else
    {
        output.tangent0 = g_sh9[2];
    }

    return output;
}

PS_OUTPUT fxo_entry1(VS_OUTPUT input, uniform bool EnableClusteredShading, uniform int OffscreenMode,
    uniform int ParticleDebugMode, uniform int ParticleTransformMode, uniform int ParticleTransparencyMode)
{
    PS_OUTPUT output;
    float4 product = tex2D(ColorSampler, input.texcoord0.xy) * input.color0;
    float2 value3 = f16tof32(input.texcoord6.xy);
    float3 value4 = f16tof32(input.texcoord6.xyw >> 16u);
    float3 product4 = product.xyz * product.xyz * (0.5 < value4.z ? g_envLumMultipliers.y : 1.0);
    float3 product5 = (value4.x * input.texcoord8.w + value3.y * input.texcoord8.w)
        * (g_HDRParams.y * g_sunLight.m_color.xyz);
    float sum = value4.y + (product5.x + value3.x * max(input.normal0.x, 0.0001));
    float sum1 = value4.y + (product5.y + value3.x * max(input.binormal0.x, 0.0001));
    float sum2 = value4.y + (product5.z + value3.x * max(input.tangent0.x, 0.0001));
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
    else if (OffscreenMode != 1 || ParticleTransparencyMode == 0)
    {
        product2 = product.w;
    }

    float product3;

    if (ParticleTransparencyMode == 0)
    {
        float value1 = f16tof32(asuint(input.texcoord3.y) & 65535u);
        float value2 = f16tof32(asuint(input.texcoord3.y) >> 16u);
        float2 ratio = (input.sv_position0.xy * g_screen.zw / g_DRRParams.xy - 0.5)
            / (pow(1.0 - value1, g_visTunnelParticlesParams.opacityPower) * g_visTunnelParticlesParams.nearConeRadius
            + g_visTunnelParticlesParams.farConeRadius);
        float4 visTunnelParticlesTexSample = tex2D(g_visTunnelParticlesSampler,
            float2(min(g_screen.w * g_screen.x, g_visTunnelParticlesParams.maxAspectRatio) * ratio.x + 0.5, ratio.y
            + 0.5));

        product3 = product2 * max(saturate(value1),
            max(max(value2, g_visTunnelParticlesParams.minimumFade),
            min(pow(visTunnelParticlesTexSample.w, g_visTunnelParticlesParams.screenSpaceFactor), 1.0)));

        if (product3 < 0.0001)
        {
            discard;
        }

        product2 = saturate(product3 * input.texcoord3.x);

        if (OffscreenMode == 1)
        {
            if (0.5 < tex2Dlod(g_particlesScalerRTSampler, float4(float2(0.5, 0.5), 0.0, 0.0)).x)
            {
                if (-1 != 0)
                {
                    discard;
                }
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
    else if (product2 < input.texcoord3.y)
    {
        discard;
    }

    float3 value8;

    if (EnableClusteredShading)
    {
        float3 direction = normalize(input.texcoord4.xyz);
        float3 transformed = mul(float4(input.texcoord8.xyz, 1.0), g_jitteredViewProjMat).xyw;
        float2 sum3 = transformed.xy / transformed.z * float2(0.5, -0.5) + 0.5;
        float sum4 = g_clusterShadingParams.z * 0.06 + 1.0;
        float product6 = rcp(log2(sum4) * 0.6931472) * log2(input.texcoord4.w * 0.06 + 1.0) * 0.6931472;
        uint4 localLightsFrustumSample = g_localLightsFrustum.Load(int4(int2(sum3 * g_clusterShadingParams.xy),
            int(uint(saturate(product6) * 16.0)), 0));
        uint value5 = localLightsFrustumSample.x & 0x3ffffu;
        uint value6 = localLightsFrustumSample.x >> 18u & 127u;
        uint value7 = localLightsFrustumSample.x >> 25u;

        value8 = 0.0;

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
                float2 product7 = direction1.yz * rcp(direction1.zy);
                float value13 = condition1 ? product7.y : product7.x;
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
                float3 ratio1 = rcp(abs(sum5));
                bool2 condition3 = condition2.yw && condition2.xz;
                float4 product8 = sum5.zyxz * ratio1.xxyy;
                float2 sum10 = (condition3.x ? product8.xy : condition3.y ? product8.zw : sum5.xy * ratio1.z) * 0.5
                    + 0.5;
                float lightmaskParams1 = g_globalOmniLights[lightIndexList].lightmaskParams.y;
                float value15 = float(65535u & asuint(lightmaskParams1));
                float product9 = sum10.x * float(asuint(lightmaskParams1) >> 16u);
                float2 lightmaskParams2 = g_globalOmniLights[lightIndexList].lightmaskParams.zw;

                factor1 *= g_lightMaskTexture2DArray.SampleLevel(SS_FILTER_LINEAR_ADDRESS_WRAP_shared,
                    float3(product9 * 0.01 + lightmaskParams2.x, sum10.y * value15 * 0.01 + lightmaskParams2.y,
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
            float2 product10 = 0.0 * orientation.yz;
            float2 product11 = orientation.xz * 0.0;
            float orientation1 = g_globalSpotLights[lightIndexList1].orientation.w;
            float product12 = orientation1 * 0.0;
            float sum12 = product12 + (product11.y - orientation.x);
            float sum13 = orientation1 + (product11.x - product10.x);
            float sum14 = product12 + (orientation.y - product10.y);
            float sum15 = (orientation.y * sum13 - sum12 * orientation.z) * 2.0 + 0.0;
            float sum16 = (orientation.z * sum14 - sum13 * orientation.x) * 2.0 + 0.0;
            float sum17 = (orientation.x * sum12 - sum14 * orientation.y) * 2.0 + 1.0;
            float attenuation = g_globalSpotLights[lightIndexList1].attenuation.y;
            float attenuation1 = g_globalSpotLights[lightIndexList1].attenuation.x;
            float value17 = vectorLength1 < 0.6666667 * attenuation ? 1.0 / dot(sum11, sum11) : attenuation1
                * vectorLength1 - attenuation * attenuation1;
            float attenuation2 = g_globalSpotLights[lightIndexList1].attenuation.z;
            float product13 = saturate(value17)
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
                float2 product14 = direction3.yz * rcp(direction3.zy);
                float value22 = condition5 ? product14.x : product14.y;
                float sum20 = 1.0584 - abs(value22) * 0.273;
                float2 value23 = condition4.y ? float2(3.1415925, 1.5707963) : float2(-3.1415925, -1.5707963);
                float sum21 = value22 * sum20 + (direction3.z < 0.0 ? value23.x : 0.0);
                float sum22 = value23.y - value22 * sum20;

                product13 *= g_lightMaskTexture2DArray.SampleLevel(SS_FILTER_LINEAR_ADDRESS_CLAMP_shared,
                    float3(1.0 - value21 * 0.3183099, (condition5 ? sum21 : sum22) * 0.15915495 + 0.5, float(value18)),
                    0.0).x;
            }

            if (value19 != 65535u)
            {
                float product15 = 1.1 * g_globalSpotLights[lightIndexList1].attenuation.w;
                float3 sum23 = orientation1 * sum11 + (-orientation.yzx * sum11.zxy - sum11.yzx * -orientation.zxy);
                float3 sum24 = (-orientation * sum23.yzx - sum23 * -orientation.yzx) * 2.0 + sum11.zxy;
                float2 sum25 = 0.5 - rcp(rcp(attenuation) * sum24.x) * (rcp(product15) * sum24.yz) * 0.5;
                float lightmaskParams4 = g_globalSpotLights[lightIndexList1].lightmaskParams.y;
                float value24 = float(65535u & asuint(lightmaskParams4));
                float product16 = sum25.x * float(asuint(lightmaskParams4) >> 16u);
                float2 lightmaskParams5 = g_globalSpotLights[lightIndexList1].lightmaskParams.zw;

                product13 *= g_lightMaskTexture2DArray.SampleLevel(SS_FILTER_LINEAR_ADDRESS_WRAP_shared,
                    float3(product16 * 0.01 + lightmaskParams5.x, sum25.y * value24 * 0.01 + lightmaskParams5.y,
                    float(value19)), 0.0).x;
            }

            index1 += 1u;
            value8 += product13 * max(dot(direction, direction2), 0.0) * g_globalSpotLights[lightIndexList1].colour.xyz;
        }
    }

    if (ParticleTransparencyMode == 0)
    {
        product4 *= product3;
    }

    if (EnableClusteredShading)
    {
        sum += value8.x;
        sum1 += value8.y;
        sum2 += value8.z;
    }

    output.sv_target0.xyz = float3(product4.x * sum, product4.y * sum1, product4.z * sum2);

    float product17;

    if (OffscreenMode != 1)
    {
        product17 = floor(product2 * 250.0) * 0.004;
        output.sv_target0.w = product17;
    }
    else
    {
        if (ParticleTransformMode != 0 || ParticleTransparencyMode == 0)
        {
            output.sv_target0.w = product2;
        }
        else
        {
            output.sv_target0.w = product.w;
        }

        if (ParticleTransformMode != 0 || ParticleTransparencyMode == 0)
        {
            output.sv_target1 = product2;
        }
    }

    if (OffscreenMode != 1)
    {
        output.sv_target1 = product17;
    }
    else if (ParticleTransformMode == 0 && ParticleTransparencyMode == 1)
    {
        output.sv_target1 = product.w;
    }

    return output;
}

VS_OUTPUT_1 fxo_entry2(VS_INPUT input, uniform int OffscreenMode, uniform int ParticleTransformMode)
{
    VS_OUTPUT_1 output;
    float3 sum = input.binormal0 * input.color1.y + (input.normal0 * input.color1.x + input.texcoord6);
    float3 sum1 = normalize(input.position0 - g_cameraPos.xyz) * input.texcoord1.y + input.position0;

    output.sv_position0 = float4(input.position0, 1.0);
    output.texcoord0 = input.texcoord0;
    output.texcoord1 = input.texcoord1;
    output.color0 = input.color0;
    output.texcoord2 = input.texcoord2;
    output.texcoord3 = input.texcoord3;
    output.texcoord4 = input.texcoord4;
    output.texcoord5 = input.texcoord5;
    output.texcoord6 = sum;
    output.texcoord7 = input.tangent0.xyxy * input.color1.xyxy + input.texcoord7;

    float product2;
    float2 product3, product4, product5;
    float3 product, product1, direction;
    float4 transformed;

    if (ParticleTransformMode == 1)
    {
        product = sum * abs(input.texcoord0.x);
    }
    else if (ParticleTransformMode == 0)
    {
        product1 = abs(input.texcoord0.x) / g_lodCameraPos.w * sum;
        transformed = mul(float4(sum1, 1.0), g_viewProjMat);
    }
    else
    {
        float3 sum2 = sum1 - g_cameraPos.xyz;
        bool condition = input.texcoord0.x < 0.0;
        int value = 0.0 < input.texcoord0.x ? 1 : 0;

        product2 = sqrt(1.0 - min(dot(input.texcoord0.yz, input.texcoord0.yz), 1.0))
            * float(value + (condition ? -1 : 0));

        float dotProduct = dot(sum2, float3(product2, input.texcoord0.yz));
        float2 sum3 = sum2.yz - dotProduct * input.texcoord0.yz;

        direction = normalize(float3(sum3.y, sum2.x - dotProduct * product2, sum3.x));
        product3 = input.texcoord0.yz * direction.xy;
        product4 = direction.yz * input.texcoord0.yz;
        product5 = sum.y * input.texcoord0.yz;
    }

    float value1;

    if (ParticleTransformMode == 1)
    {
        value1 = product.x;
    }
    else if (ParticleTransformMode == 2)
    {
        value1 = (product4.y - product3.x) * sum.x + sum.y * product2;
    }

    float value2;

    if (ParticleTransformMode == 1)
    {
        value2 = product.y;
    }
    else if (ParticleTransformMode == 2)
    {
        value2 = (direction.x * product2 - product3.y) * sum.x + product5.x;
    }

    float value3;

    if (ParticleTransformMode == 1)
    {
        value3 = product.z;
    }
    else if (ParticleTransformMode == 2)
    {
        value3 = (product4.x - product2 * direction.z) * sum.x + product5.y;
    }

    if (ParticleTransformMode != 0)
    {
        output.texcoord8 = mul(float4(float3(value1 + sum1.x, value2 + sum1.y, value3 + sum1.z), 1.0), g_viewProjMat);
    }
    else
    {
        output.texcoord8 = float4(product1.x * g_aspect_ratio + transformed.x, product1.yz + transformed.yz,
            transformed.w);
    }

    return output;
}

PS_OUTPUT fxo_entry3(PS_INPUT input, uniform bool EnableClusteredShading, uniform int OffscreenMode,
    uniform int ParticleDebugMode, uniform int ParticleTransformMode, uniform int ParticleTransparencyMode)
{
    PS_OUTPUT output;
    float4 product = tex2D(ColorSampler, input.texcoord0.xy) * input.color0;
    float3 product4 = product.xyz * product.xyz * (0.5 < input.texcoord2.w ? g_envLumMultipliers.y : 1.0);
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
    else if (OffscreenMode != 1 || ParticleTransparencyMode == 0)
    {
        product2 = product.w;
    }

    float product3;

    if (ParticleTransparencyMode == 0)
    {
        float value1 = f16tof32(asuint(input.texcoord3.y) & 65535u);
        float value2 = f16tof32(asuint(input.texcoord3.y) >> 16u);
        float2 ratio = (input.sv_position0.xy * g_screen.zw / g_DRRParams.xy - 0.5)
            / (pow(1.0 - value1, g_visTunnelParticlesParams.opacityPower) * g_visTunnelParticlesParams.nearConeRadius
            + g_visTunnelParticlesParams.farConeRadius);
        float4 visTunnelParticlesTexSample = tex2D(g_visTunnelParticlesSampler,
            float2(min(g_screen.w * g_screen.x, g_visTunnelParticlesParams.maxAspectRatio) * ratio.x + 0.5, ratio.y
            + 0.5));

        product3 = product2 * max(saturate(value1),
            max(max(value2, g_visTunnelParticlesParams.minimumFade),
            min(pow(visTunnelParticlesTexSample.w, g_visTunnelParticlesParams.screenSpaceFactor), 1.0)));

        if (product3 < 0.0001)
        {
            discard;
        }

        product2 = saturate(product3 * input.texcoord3.x);

        if (OffscreenMode == 1)
        {
            if (0.5 < tex2Dlod(g_particlesScalerRTSampler, float4(float2(0.5, 0.5), 0.0, 0.0)).x)
            {
                if (-1 != 0)
                {
                    discard;
                }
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
    else if (product2 < input.texcoord3.y)
    {
        discard;
    }

    if (ParticleTransparencyMode == 0)
    {
        product4 *= product3;
    }

    output.sv_target0.xyz = product4 * input.texcoord7;

    float product5;

    if (OffscreenMode != 1)
    {
        product5 = floor(product2 * 250.0) * 0.004;
        output.sv_target0.w = product5;
    }
    else
    {
        if (ParticleTransformMode != 0 || ParticleTransparencyMode == 0)
        {
            output.sv_target0.w = product2;
        }
        else
        {
            output.sv_target0.w = product.w;
        }

        if (ParticleTransformMode != 0 || ParticleTransparencyMode == 0)
        {
            output.sv_target1 = product2;
        }
    }

    if (OffscreenMode != 1)
    {
        output.sv_target1 = product5;
    }
    else if (ParticleTransformMode == 0 && ParticleTransparencyMode == 1)
    {
        output.sv_target1 = product.w;
    }

    return output;
}

[domain("tri")]
fxo_tess_output_11 fxo_entry4(fxo_tess_patch_11 patchConstants, float3 domainLocation : SV_DomainLocation,
    const OutputPatch<fxo_tess_input_11, 3> vertices, uniform bool EnableClusteredShading, uniform int OffscreenMode,
    uniform int ParticleTransformMode, uniform int ParticleTransparencyMode)
{
    fxo_tess_output_11 output;
    float3 sum15 = vertices[0].field0 - g_cameraPos.xyz;
    float dotProduct2 = dot(sum15, sum15);
    float3 direction2 = normalize(sum15);
    float4 factor4 = saturate((vertices[0].field0.xzxz - g_fogParams.m_innerBB) * g_fogParams.m_outerBB);
    float2 value36 = max(factor4.yw, factor4.xz);
    float value37 = 0.0 != g_fogParams.m_colorEdgeFog.w
        ? saturate((g_fogParams.m_scatterStartEnabled.z - vertices[0].field0.y * 0.001)
        * g_fogParams.m_scatterStartEnabled.w) * max(value36.y, value36.x) : 0.0;
    float product14 = (0.001 < abs(sum15.y) ? sum15.y : 0.001) * g_fogParams.m_densityHeightFalloffDistance.y;
    float ratio2 = (1.0 - exp2(-product14)) * g_fogParamsView.x / product14;
    float product15 = dotProduct2 * rsqrt(dotProduct2);
    float3 product16 = pow(saturate(dot(direction2, -g_sunLight.m_dir)),
        max(g_fogParams.m_scatterColorSunExp.w, 0.0001)) * g_fogParams.m_scatterColorSunExp.xyz;
    float product17 = max(product15 - g_fogParams.m_scatterStartEnabled.x, 0.0) * ratio2;
    float blended = lerp(1.0
        - min(exp2(-(ratio2 * max(product15 - g_fogParams.m_densityHeightFalloffDistance.z, 0.0))), 1.0), 1.0, value37);
    float3 product18 = (g_fogParams.m_colorEdgeFog.xyz * blended + lerp(1.0 - min(exp2(-product17), 1.0), 1.0, value37)
        * product16) * g_fogParams.m_scatterStartEnabled.y;
    float sum25 = 1.0 - blended * g_fogParams.m_scatterStartEnabled.y;
    bool condition4 = 0.0 != g_localFogForwardEnable.x;
    float3 product26 = g_HDRParams.y * g_sunLight.m_color.xyz;
    float value16, value23, value26, value11, sum28, sum7, sum8, value19, value22, sum6, sum29, sum30;
    float2 value41, value21;
    float3 direction1, value18, value20, value24, sum9, direction5, transformed7, value25;
    float4 value17;

    if (OffscreenMode == 1)
    {
        float value7;
        float4 value12, value13, value14;
        uint2 value10, value15;

        if (!(0.5 < tex2Dlod(g_particlesScalerRTSampler, float4(float2(0.5, 0.5), 0.0, 0.0)).x))
        {
            float2 sum = domainLocation.z * vertices[2].field8.xy
                + (domainLocation.x * vertices[0].field8.xy + domainLocation.y * vertices[1].field8.xy);
            float3 sum2 = vertices[0].field0 - g_cameraPos.xyz;
            float3 sum3 = normalize(sum2) * (vertices[0].field2.y - vertices[0].field2.x) + vertices[0].field0;
            bool condition1 = 0.0 < g_asmParams.x;
            float sum12 = 0.0001 + vertices[0].field7.w;
            uint4 value8 = f32tof16(vertices[0].field5);
            uint4 value9 = f32tof16(vertices[0].field6);
            float sum1;
            float2 product5;

            if (ParticleTransformMode != 2)
            {
                sum1 = domainLocation.z * vertices[2].field8.z
                    + (domainLocation.x * vertices[0].field8.z + domainLocation.y * vertices[1].field8.z);

                if (ParticleTransformMode == 1)
                {
                    product5 = sum * abs(vertices[0].field1.x);
                }
            }

            float product;

            if (ParticleTransparencyMode == 0)
            {
                product = length(sum2) * g_lodCameraPos.w;
            }

            float product1, value1;
            float2 product2, product3, product4;
            float3 direction;

            if (ParticleTransformMode == 2)
            {
                bool condition = vertices[0].field1.x < 0.0;
                int value = 0.0 < vertices[0].field1.x ? 1 : 0;

                product1 = float(value + (condition ? -1 : 0))
                    * sqrt(1.0 - min(dot(vertices[0].field1.yz, vertices[0].field1.yz), 1.0));

                float3 sum4 = sum3 - g_cameraPos.xyz;
                float dotProduct = dot(sum4, float3(product1, vertices[0].field1.yz));
                float2 sum5 = sum4.yz - dotProduct * vertices[0].field1.yz;

                direction = normalize(float3(sum5.y, sum4.x - dotProduct * product1, sum5.x));
                product2 = vertices[0].field1.yz * direction.xy;
                product3 = direction.yz * vertices[0].field1.yz;
                product4 = sum.y * vertices[0].field1.yz;
            }
            else if (ParticleTransformMode == 1)
            {
                value1 = product5.x;
            }

            float value2;

            if (ParticleTransformMode == 2)
            {
                value1 = (product3.y - product2.x) * sum.x + sum.y * product1;
            }
            else if (ParticleTransformMode == 1)
            {
                value2 = product5.y;
            }

            float value3;

            if (ParticleTransformMode == 2)
            {
                value2 = (direction.x * product1 - product2.y) * sum.x + product4.x;
            }
            else if (ParticleTransformMode == 1)
            {
                value3 = sum1 * abs(vertices[0].field1.x);
            }

            if (ParticleTransformMode == 2)
            {
                value3 = (product3.x - product1 * direction.z) * sum.x + product4.y;
            }

            float value4, factor;
            float4 transformed, transformed1;

            if (ParticleTransformMode != 0)
            {
                transformed = mul(float4(float3(value1 + sum3.x, value2 + sum3.y, value3 + sum3.z), 1.0),
                    g_viewProjMat);
            }
            else
            {
                float ratio = abs(vertices[0].field1.x) / g_lodCameraPos.w;
                float2 product6 = ratio * sum;

                transformed1 = mul(float4(sum3, 1.0), g_viewProjMat);
                sum6 = product6.x * g_aspect_ratio + transformed1.x;
                sum7 = product6.y + transformed1.y;
                factor = saturate((transformed1.w - vertices[0].field2.z)
                    / (vertices[0].field2.w - vertices[0].field2.z));
                sum8 = ratio * sum1 + transformed1.z - transformed1.w * (0.0001 >= factor ? 1.0 : 0.0);
                value4 = transformed1.w;
            }

            float3 value5;

            if (ParticleTransformMode != 0)
            {
                value4 = transformed.w;
            }
            else
            {
                value5 = mul(float3(sum6, sum7, sum8), (float3x3)g_invViewProjMat);
            }

            if (ParticleTransformMode != 0)
            {
                value5 = mul(transformed.xyz, (float3x3)g_invViewProjMat);
            }

            sum9 = value4 * g_invViewProjMat[3].xyz + value5;

            float value6;

            if (condition1)
            {
                float3 transformed2 = mul(float4(sum9, 1.0), g_asmDistantIndexTexMat).xyz;
                float4 asmDistantIndexTextureSample = tex2Dlod(g_asmDistantIndexSampler,
                    float4(transformed2.xy, 0.0, 0.0));
                float2 sum10 = floor(abs(asmDistantIndexTextureSample.w)) * g_asmParams.xy * transformed2.xy
                    + asmDistantIndexTextureSample.xy;
                float sum11 = transformed2.z + asmDistantIndexTextureSample.z;
                float4 factor1 = saturate(g_asmParams.xyxy * float4(-0.6, -0.6, 0.6, 0.0) + sum10.xyxy);
                float asmDepthAtlasTextureSample = g_asmDepthAtlasTexture.SampleCmpLevelZero(SS_ASMDEPTHATLASSAMPLERLINEAR_shared, factor1.xy, sum11);
                float asmDepthAtlasTextureSample1 = g_asmDepthAtlasTexture.SampleCmpLevelZero(SS_ASMDEPTHATLASSAMPLERLINEAR_shared, factor1.zw, sum11);

                value6 = (g_asmDepthAtlasTexture.SampleCmpLevelZero(SS_ASMDEPTHATLASSAMPLERLINEAR_shared,
                    saturate(g_asmParams.xy * float2(0.0, 0.6) + sum10), sum11)
                    + (asmDepthAtlasTextureSample1 + asmDepthAtlasTextureSample)) * 0.33333334;
            }
            else
            {
                value6 = 0.0;
            }

            value7 = condition1 ? value6 : 1.0;
            direction1 = normalize(sum9 - (g_cameraDir * (abs(vertices[0].field1.x) * vertices[0].field6.x) + sum3));

            float dotProduct1 = dot(direction1, -g_cameraDir);

            value10 = value9.yw * 0x10000u + value9.xz;
            value12 = g_sh9[0];
            value13 = g_sh9[1];
            value14 = g_sh9[2];
            value15 = value8.yw * 0x10000u + value8.xz;

            if (ParticleTransformMode == 0)
            {
                value16 = transformed1.w;
            }
            else
            {
                value16 = transformed.w;
            }

            value17 = domainLocation.z * vertices[2].field9
                + (domainLocation.x * vertices[0].field9 + domainLocation.y * vertices[1].field9);
            value18 = vertices[0].field3.xyz;
            value20 = vertices[0].field2.xzw;
            value23 = saturate(vertices[0].field4.z);
            value24 = g_cameraDir * (dotProduct1 * 2.0) + direction1;
            value26 = pow(saturate(dot(normalize(sum9 - g_cameraPos.xyz), -g_sunLight.m_dir)), sum12) * value7
                * vertices[0].field7.y;

            if (ParticleTransformMode == 0)
            {
                value11 = transformed1.w;
            }
            else
            {
                value11 = transformed.w;
                sum7 = transformed.y;
                sum8 = transformed.z;
            }

            if (ParticleTransformMode == 0)
            {
                value19 = factor * vertices[0].field3.w;
            }
            else
            {
                value19 = vertices[0].field3.w;
            }

            value21 = vertices[0].field4.xw;

            if (ParticleTransparencyMode == 0)
            {
                value22 = asfloat(f32tof16(saturate(vertices[0].field4.y)) * 0x10000u
                    + f32tof16(saturate(product / g_visTunnelParticlesParams.workingDistance)));
            }
            else
            {
                value22 = vertices[0].field4.y;
            }

            value25 = vertices[0].field7.xzw;

            if (ParticleTransformMode != 0)
            {
                sum6 = transformed.x;
            }
        }
        else
        {
            value10 = 0xffffffffu;
            value7 = -1.0;
            direction1 = -1.0;
            value12 = -1.0;
            value13 = -1.0;
            value14 = -1.0;
            value15 = 0xffffffffu;

            if (EnableClusteredShading)
            {
                sum9 = -1.0;
            }

            value16 = -1.0;
            value17 = -1.0;
            value18 = -1.0;
            value20 = -1.0;
            value23 = -1.0;
            value24 = -1.0;
            value26 = -1.0;
            value11 = -1.0;
            sum7 = -1.0;
            sum8 = -1.0;
            value19 = -1.0;
            value21 = -1.0;
            value22 = -1.0;
            value25 = -1.0;
            sum6 = -1.0;
        }

        direction5 = normalize(direction1);

        float2 value39 = f16tof32(value15);
        float2 value40 = f16tof32(value15 >> 16u);
        float value42 = f16tof32(value10.y);

        value41 = f16tof32(value10 >> 16u);

        float product19 = value7 * value41.x;
        float product20 = value7 * value40.x;
        float product21 = value7 * value39.y;
        float dotProduct5 = dot(direction5, -g_sunLight.m_dir);
        float product22 = dotProduct5 * -1.0;
        float3 product27 = (saturate(dotProduct5) * product19
            + (product20 * (1.0 - pow(saturate(product22), value42 + 0.0001)) + product21)) * product26;

        sum28 = value40.y + (product27.x + value39.x * max(dot(value12, float4(1.0, direction5.yzx)), 0.0001));
        sum29 = value40.y + (product27.y + value39.x * max(dot(value13, float4(1.0, direction5.yzx)), 0.0001));
        sum30 = value40.y + (product27.z + value39.x * max(dot(value14, float4(1.0, direction5.yzx)), 0.0001));

        if (EnableClusteredShading)
        {
            transformed7 = mul(float4(sum9, 1.0), g_jitteredViewProjMat).xyw;
        }
    }

    float sum32;

    if (EnableClusteredShading)
    {
        sum32 = g_clusterShadingParams.z * 0.06 + 1.0;
    }

    float product7, sum20, factor2, sum21, value33, dotProduct4, sum24, vectorLength, sum19;
    float3 direction4, transformed8;
    float4 transformed3, transformed4;
    uint3 value35;

    if (OffscreenMode != 1)
    {
        float2 sum13 = domainLocation.z * vertices[2].field8.xy
            + (domainLocation.x * vertices[0].field8.xy + domainLocation.y * vertices[1].field8.xy);
        float3 sum16 = direction2 * (vertices[0].field2.y - vertices[0].field2.x) + vertices[0].field0;
        bool condition3 = 0.0 < g_asmParams.x;

        sum24 = 0.0001 + vertices[0].field7.w;

        uint4 value34 = f32tof16(vertices[0].field5);

        value35 = f32tof16(vertices[0].field6.yzw);

        float2 value43 = f16tof32(value34.yw * 0x10000u + value34.xz);
        float2 value44 = f16tof32(value34.yw & 65535u);
        float sum27 = f16tof32(value35.z * 0x10000u + value35.y) + 0.0001;
        float sum14;
        float2 product12;

        if (ParticleTransformMode != 2)
        {
            sum14 = domainLocation.z * vertices[2].field8.z
                + (domainLocation.x * vertices[0].field8.z + domainLocation.y * vertices[1].field8.z);

            if (ParticleTransformMode == 1)
            {
                product12 = sum13 * abs(vertices[0].field1.x);
            }
        }

        if (ParticleTransparencyMode == 0)
        {
            vectorLength = length(sum15);
            product7 = vectorLength * g_lodCameraPos.w;
        }

        float product8, value28;
        float2 product9, product10, product11;
        float3 direction3;

        if (ParticleTransformMode == 2)
        {
            bool condition2 = vertices[0].field1.x < 0.0;
            int value27 = 0.0 < vertices[0].field1.x ? 1 : 0;

            product8 = float(value27 + (condition2 ? -1 : 0))
                * sqrt(1.0 - min(dot(vertices[0].field1.yz, vertices[0].field1.yz), 1.0));

            float3 sum17 = sum16 - g_cameraPos.xyz;
            float dotProduct3 = dot(sum17, float3(product8, vertices[0].field1.yz));
            float2 sum18 = sum17.yz - dotProduct3 * vertices[0].field1.yz;

            direction3 = normalize(float3(sum18.y, sum17.x - dotProduct3 * product8, sum18.x));
            product9 = vertices[0].field1.yz * direction3.xy;
            product10 = direction3.yz * vertices[0].field1.yz;
            product11 = sum13.y * vertices[0].field1.yz;
        }
        else if (ParticleTransformMode == 1)
        {
            value28 = product12.x;
        }

        float value29;

        if (ParticleTransformMode == 2)
        {
            value28 = (product10.y - product9.x) * sum13.x + sum13.y * product8;
        }
        else if (ParticleTransformMode == 1)
        {
            value29 = product12.y;
        }

        float value30;

        if (ParticleTransformMode == 2)
        {
            value29 = (direction3.x * product8 - product9.y) * sum13.x + product11.x;
        }
        else if (ParticleTransformMode == 1)
        {
            value30 = sum14 * abs(vertices[0].field1.x);
        }

        if (ParticleTransformMode == 2)
        {
            value30 = (product10.x - product8 * direction3.z) * sum13.x + product11.y;
        }

        if (ParticleTransformMode != 0)
        {
            transformed3 = mul(float4(float3(value28 + sum16.x, value29 + sum16.y, value30 + sum16.z), 1.0),
                g_viewProjMat);
        }
        else
        {
            float ratio1 = abs(vertices[0].field1.x) / g_lodCameraPos.w;
            float2 product13 = sum13 * ratio1;

            transformed4 = mul(float4(sum16, 1.0), g_viewProjMat);
            sum19 = product13.x * g_aspect_ratio + transformed4.x;
            sum20 = product13.y + transformed4.y;
            factor2 = saturate((transformed4.w - vertices[0].field2.z) / (vertices[0].field2.w - vertices[0].field2.z));
            sum21 = sum14 * ratio1 + transformed4.z - transformed4.w * (0.0001 >= factor2 ? 1.0 : 0.0);
            value11 = transformed4.w;
        }

        float3 value31;

        if (ParticleTransformMode != 0)
        {
            value11 = transformed3.w;
        }
        else
        {
            value31 = mul(float3(sum19, sum20, sum21), (float3x3)g_invViewProjMat);
        }

        if (ParticleTransformMode != 0)
        {
            value31 = mul(transformed3.xyz, (float3x3)g_invViewProjMat);
        }

        sum9 = value11 * g_invViewProjMat[3].xyz + value31;

        float value32;

        if (condition3)
        {
            float3 transformed5 = mul(float4(sum9, 1.0), g_asmDistantIndexTexMat).xyz;
            float4 asmDistantIndexTextureSample1 = tex2Dlod(g_asmDistantIndexSampler,
                float4(transformed5.xy, 0.0, 0.0));
            float2 sum22 = floor(abs(asmDistantIndexTextureSample1.w)) * g_asmParams.xy * transformed5.xy
                + asmDistantIndexTextureSample1.xy;
            float sum23 = transformed5.z + asmDistantIndexTextureSample1.z;
            float4 factor3 = saturate(g_asmParams.xyxy * float4(-0.6, -0.6, 0.6, 0.0) + sum22.xyxy);
            float asmDepthAtlasTextureSample2 = g_asmDepthAtlasTexture.SampleCmpLevelZero(SS_ASMDEPTHATLASSAMPLERLINEAR_shared, factor3.xy, sum23);
            float asmDepthAtlasTextureSample3 = g_asmDepthAtlasTexture.SampleCmpLevelZero(SS_ASMDEPTHATLASSAMPLERLINEAR_shared, factor3.zw, sum23);

            value32 = (g_asmDepthAtlasTexture.SampleCmpLevelZero(SS_ASMDEPTHATLASSAMPLERLINEAR_shared,
                saturate(g_asmParams.xy * float2(0.0, 0.6) + sum22), sum23)
                + (asmDepthAtlasTextureSample3 + asmDepthAtlasTextureSample2)) * 0.33333334;
        }
        else
        {
            value32 = 0.0;
        }

        value33 = condition3 ? value32 : 1.0;
        direction4 = normalize(sum9.yzx
            - (g_cameraDir.yzx * (abs(vertices[0].field1.x) * vertices[0].field6.x) + sum16.yzx));
        dotProduct4 = dot(direction4.zxy, -g_cameraDir);

        float product23 = value33 * f16tof32(value35.x);
        float product24 = value33 * value44.x;
        float product25 = value33 * value43.y;
        float dotProduct6 = dot(direction4.zxy, -g_sunLight.m_dir);
        float3 product28 = (saturate(dotProduct6) * product23
            + (product24 * (1.0 - pow(saturate(dotProduct6 * -1.0), sum27)) + product25)) * product26;

        sum28 = value44.y + (product28.x + value43.x * max(dot(g_sh9[0], float4(1.0, direction4)), 0.0001));
        sum29 = value44.y + (product28.y + value43.x * max(dot(g_sh9[1], float4(1.0, direction4)), 0.0001));
        sum30 = value44.y + (product28.z + value43.x * max(dot(g_sh9[2], float4(1.0, direction4)), 0.0001));

        if (EnableClusteredShading)
        {
            transformed8 = mul(float4(sum9, 1.0), g_jitteredViewProjMat).xyw;
        }
    }
    else if (EnableClusteredShading)
    {
        direction4 = direction5.yzx;
    }

    float3 value49;

    if (EnableClusteredShading)
    {
        float2 value45;

        if (OffscreenMode != 1)
        {
            value45 = transformed8.xy / transformed8.z;
        }
        else
        {
            value45 = transformed7.xy / transformed7.z;
        }

        float2 sum31 = value45 * float2(0.5, -0.5) + 0.5;
        float product29 = rcp(log2(sum32) * 0.6931472) * log2(value11 * 0.06 + 1.0) * 0.6931472;
        uint4 localLightsFrustumSample = g_localLightsFrustum.Load(int4(int2(sum31 * g_clusterShadingParams.xy),
            int(uint(saturate(product29) * 16.0)), 0));
        uint value46 = localLightsFrustumSample.x & 0x3ffffu;
        uint value47 = localLightsFrustumSample.x >> 18u & 127u;
        uint value48 = localLightsFrustumSample.x >> 25u;

        value49 = 0.0;

        [loop]
        for (uint index = 0u; index < value47; index++)
        {
            uint lightIndexList = g_lightIndexList[value46 + index];
            float colour = g_globalOmniLights[lightIndexList].colour.w;
            float product30 = 0.6666667 * colour;
            float position = g_globalOmniLights[lightIndexList].position.w;
            float lightmaskParams = g_globalOmniLights[lightIndexList].lightmaskParams.x;
            uint value50 = asuint(lightmaskParams) >> 16u;
            uint value51 = 65535u & asuint(lightmaskParams);
            float3 sum33 = g_globalOmniLights[lightIndexList].position.xyz - sum9;
            float vectorLength1 = length(sum33.yxz);
            float3 direction6 = normalize(sum33.yxz);
            float factor6 = saturate(vectorLength1 < product30 ? 1.0 / dot(sum33.yxz, sum33.yxz) : position
                * vectorLength1 - position * colour);

            if (value50 != 65535u)
            {
                float sum34 = 1.5707963 - abs(direction6.x) * 0.156583;
                float value52 = sqrt(1.0 - abs(direction6.x));
                bool2 condition5 = 0.0 < direction6.xz;
                float value53 = condition5.x ? value52 * sum34 : 3.1415925 - sum34 * value52;
                bool condition6 = abs(direction6.z) < abs(direction6.y);
                float2 product31 = direction6.yz * rcp(direction6.zy);
                float value54 = condition6 ? product31.y : product31.x;
                float sum35 = 1.0584 - abs(value54) * 0.273;
                float2 value55 = condition5.y ? float2(3.1415925, 1.5707963) : float2(-3.1415925, -1.5707963);
                float sum36 = value54 * sum35 + (direction6.y < 0.0 ? value55.x : 0.0);
                float sum37 = value55.y - value54 * sum35;

                factor6 *= g_lightMaskTexture2DArray.SampleLevel(SS_FILTER_LINEAR_ADDRESS_CLAMP_shared,
                    float3(value53 * 0.3183099, (condition6 ? sum36 : sum37) * 0.15915495 + 0.5, float(value50)),
                    0.0).x;
            }

            if (value51 != 65535u)
            {
                bool4 condition7 = abs(sum33.xxyy) >= abs(sum33.yzxz);
                float3 ratio3 = rcp(abs(sum33));
                bool2 condition8 = condition7.yw && condition7.xz;
                float4 product32 = sum33.zyxz * ratio3.xxyy;
                float2 sum38 = (condition8.x ? product32.xy : condition8.y ? product32.zw : sum33.xy * ratio3.z) * 0.5
                    + 0.5;
                float lightmaskParams1 = g_globalOmniLights[lightIndexList].lightmaskParams.y;
                float value56 = float(65535u & asuint(lightmaskParams1));
                float product33 = sum38.x * float(asuint(lightmaskParams1) >> 16u);
                float2 lightmaskParams2 = g_globalOmniLights[lightIndexList].lightmaskParams.zw;

                factor6 *= g_lightMaskTexture2DArray.SampleLevel(SS_FILTER_LINEAR_ADDRESS_WRAP_shared,
                    float3(product33 * 0.01 + lightmaskParams2.x, sum38.y * value56 * 0.01 + lightmaskParams2.y,
                    float(value51)), 0.0).x;
            }

            value49 += factor6 * max(dot(direction4.zxy, direction6.yxz), 0.0)
                * g_globalOmniLights[lightIndexList].colour.xyz;
        }

        uint value57 = value46 + value47;
        uint index1 = 0u;

        [loop]
        while (index1 < value48)
        {
            uint lightIndexList1 = g_lightIndexList[value57 + index1];
            float3 orientation = g_globalSpotLights[lightIndexList1].orientation.xyz;
            float2 product34 = 0.0 * orientation.yz;
            float2 product35 = orientation.xz * 0.0;
            float orientation1 = g_globalSpotLights[lightIndexList1].orientation.w;
            float product36 = orientation1 * 0.0;
            float sum39 = product36 + (product35.y - orientation.x);
            float sum40 = orientation1 + (product35.x - product34.x);
            float sum41 = product36 + (orientation.y - product34.y);
            float sum42 = (orientation.y * sum40 - sum39 * orientation.z) * 2.0 + 0.0;
            float sum43 = (orientation.z * sum41 - sum40 * orientation.x) * 2.0 + 0.0;
            float sum44 = (orientation.x * sum39 - sum41 * orientation.y) * 2.0 + 1.0;
            float attenuation = g_globalSpotLights[lightIndexList1].attenuation.y;
            float attenuation1 = g_globalSpotLights[lightIndexList1].attenuation.x;
            float attenuation2 = g_globalSpotLights[lightIndexList1].attenuation.z;
            float sum45 = 1.0 - attenuation2;
            float lightmaskParams3 = g_globalSpotLights[lightIndexList1].lightmaskParams.x;
            uint value58 = asuint(lightmaskParams3) >> 16u;
            uint value59 = 65535u & asuint(lightmaskParams3);
            float3 sum46 = g_globalSpotLights[lightIndexList1].position.xyz - sum9;
            float vectorLength2 = length(sum46);
            float3 direction7 = normalize(sum46);
            float ratio4 = 1.0 / dot(sum46, sum46);
            float sum47 = attenuation1 * vectorLength2 - attenuation * attenuation1;
            bool condition9 = vectorLength2 < 0.6666667 * attenuation;
            float product37 = saturate(condition9 ? ratio4 : sum47)
                * saturate((dot(float3(-sum42, -sum43, -sum44), direction7) - attenuation2) / sum45);

            if (value58 != 65535u)
            {
                float3 sum48 = orientation1 * sum46 + (-orientation.yzx * sum46.zxy - sum46.yzx * -orientation.zxy);
                float3 direction8 = normalize((-orientation * sum48.yzx - sum48 * -orientation.yzx) * 2.0 + sum46.zxy);
                float sum49 = 1.5707963 - abs(direction8.x) * 0.156583;
                float value60 = sqrt(1.0 - abs(direction8.x));
                bool2 condition10 = 0.0 < direction8.xy;
                float value61 = condition10.x ? sum49 * value60 : 3.1415925 - sum49 * value60;
                bool condition11 = abs(direction8.y) < abs(direction8.z);
                float2 product38 = direction8.yz * rcp(direction8.zy);
                float value62 = condition11 ? product38.x : product38.y;
                float sum50 = 1.0584 - abs(value62) * 0.273;
                float2 value63 = condition10.y ? float2(3.1415925, 1.5707963) : float2(-3.1415925, -1.5707963);
                float sum51 = value62 * sum50 + (direction8.z < 0.0 ? value63.x : 0.0);
                float sum52 = value63.y - value62 * sum50;

                product37 *= g_lightMaskTexture2DArray.SampleLevel(SS_FILTER_LINEAR_ADDRESS_CLAMP_shared,
                    float3(1.0 - value61 * 0.3183099, (condition11 ? sum51 : sum52) * 0.15915495 + 0.5,
                    float(value58)), 0.0).x;
            }

            if (value59 != 65535u)
            {
                float product39 = 1.1 * g_globalSpotLights[lightIndexList1].attenuation.w;
                float3 sum53 = orientation1 * sum46 + (-orientation.yzx * sum46.zxy - sum46.yzx * -orientation.zxy);
                float3 sum54 = (-orientation * sum53.yzx - sum53 * -orientation.yzx) * 2.0 + sum46.zxy;
                float2 sum55 = 0.5 - rcp(rcp(attenuation) * sum54.x) * (rcp(product39) * sum54.yz) * 0.5;
                float lightmaskParams4 = g_globalSpotLights[lightIndexList1].lightmaskParams.y;
                float value64 = float(65535u & asuint(lightmaskParams4));
                float product40 = sum55.x * float(asuint(lightmaskParams4) >> 16u);
                float2 lightmaskParams5 = g_globalSpotLights[lightIndexList1].lightmaskParams.zw;

                product37 *= g_lightMaskTexture2DArray.SampleLevel(SS_FILTER_LINEAR_ADDRESS_WRAP_shared,
                    float3(product40 * 0.01 + lightmaskParams5.x, sum55.y * value64 * 0.01 + lightmaskParams5.y,
                    float(value59)), 0.0).x;
            }

            index1 += 1u;
            value49 += product37 * max(dot(direction4.zxy, direction7), 0.0)
                * g_globalSpotLights[lightIndexList1].colour.xyz;
        }
    }

    if (g_volumetricFogParams.fogEnabled != 0u)
    {
        if (OffscreenMode == 1 || ParticleTransparencyMode == 1)
        {
            vectorLength = length(sum15);
        }

        float3 transformed6 = mul(float4(vertices[0].field0, 1.0), g_jitteredViewProjMat).xyw;
        float2 factor5 = saturate(transformed6.xy / transformed6.z * float2(0.5, -0.5) + 0.5);
        float value38 = float(g_volumetricFogParams.fogTextureDepth);
        float sum26 = vectorLength / g_volumetricFogParams.fogDistance * value38 / g_volumetricFogParams.curveCConst
            + 1.0;
        float4 volumetricFogTextureSample = g_volumetricFogTexture.SampleLevel(SS_FILTER_LINEAR_ADDRESS_CLAMP_shared,
            float3(factor5, saturate(log2(sum26) * g_volumetricFogParams.curvePConst * 1.0000002 / value38)), 0.0);

        product18 = product18 * volumetricFogTextureSample.w + volumetricFogTextureSample.xyz;
        sum25 *= volumetricFogTextureSample.w;
    }

    if (OffscreenMode != 1 && ParticleTransformMode == 0)
    {
        output.field0 = float4(sum19, sum20, sum21, transformed4.w);
    }
    else if (OffscreenMode != 1)
    {
        output.field0 = transformed3;
    }
    else
    {
        output.field0 = float4(sum6, sum7, sum8, value16);
        output.field1 = value17;
    }

    if (OffscreenMode != 1)
    {
        output.field1 = domainLocation.z * vertices[2].field9
            + (domainLocation.x * vertices[0].field9 + domainLocation.y * vertices[1].field9);
    }

    output.field2 = float4(condition4 ? product18 * g_localFogForwardParams.w + g_localFogForwardParams.xyz
        : product18, condition4 ? sum25 * g_localFogForwardParams.w : sum25);

    if (OffscreenMode != 1)
    {
        output.field3.xyz = vertices[0].field3.xyz;
    }
    else
    {
        output.field3.xyz = value18;
        output.field3.w = value19;
    }

    if (OffscreenMode != 1 && ParticleTransformMode == 0)
    {
        output.field3.w = factor2 * vertices[0].field3.w;
    }
    else if (OffscreenMode != 1)
    {
        output.field3.w = vertices[0].field3.w;
    }

    if (OffscreenMode != 1)
    {
        output.field4 = float4(vertices[0].field2.xzw, f16tof32(value35.z & 65535u));
    }
    else
    {
        output.field4 = float4(value20, value41.y);
        output.field5.y = value22;
    }

    if (OffscreenMode != 1 && ParticleTransparencyMode == 0)
    {
        output.field5.y = asfloat(f32tof16(saturate(vertices[0].field4.y)) * 0x10000u
            + f32tof16(saturate(product7 / g_visTunnelParticlesParams.workingDistance)));
    }
    else if (OffscreenMode != 1)
    {
        output.field5.y = vertices[0].field4.y;
    }

    if (OffscreenMode != 1)
    {
        output.field5.xzw = float3(vertices[0].field4.x, saturate(vertices[0].field4.z), vertices[0].field4.w);
    }
    else
    {
        output.field5.xzw = float3(value21.x, value23, value21.y);
        output.field6.xyz = direction1;
    }

    if (OffscreenMode != 1)
    {
        output.field6.xyz = direction4.zxy;

        if (ParticleTransformMode == 0)
        {
            output.field6.w = transformed4.w;
        }
        else
        {
            output.field6.w = transformed3.w;
        }
    }
    else
    {
        output.field6.w = value11;
        output.field7 = value24;
    }

    if (OffscreenMode != 1)
    {
        output.field7 = g_cameraDir * (dotProduct4 * 2.0) + direction4.zxy;
        output.field8 = float4(vertices[0].field7.x, value33
            * pow(saturate(dot(normalize(sum9 - g_cameraPos.xyz), -g_sunLight.m_dir)), sum24) * vertices[0].field7.y,
            vertices[0].field7.zw);
    }
    else
    {
        output.field8 = float4(value25.x, value26, value25.yz);
    }

    if (EnableClusteredShading)
    {
        output.field9 = float3(sum28 + value49.x, sum29 + value49.y, sum30 + value49.z);
    }
    else
    {
        output.field9 = float3(sum28, sum29, sum30);
    }

    return output;
}


[domain("tri")]
[partitioning("fractional_odd")]
[outputtopology("triangle_cw")]
[outputcontrolpoints(3)]
[patchconstantfunc("fxo_hull_patch_9")]
[maxtessfactor(32.000000)]
fxo_tess_output_9 fxo_entry5(InputPatch<fxo_tess_input_9, 3> vertices, uint controlPointID : SV_OutputControlPointID, uniform int ParticleTransparencyMode)
{
    float4 v0[3];
    float4 v1[3];
    float4 v2[3];
    float4 v3[3];
    float4 v4[3];
    float4 v5[3];
    float4 v6[3];
    float4 v7[3];
    float4 v8[3];
    float4 v9[3];
    float4 v10[3];
    float4 o0 = 0;
    float4 o1 = 0;
    float4 o2 = 0;
    float4 o3 = 0;
    float4 o4 = 0;
    float4 o5 = 0;
    float4 o6 = 0;
    float4 o7 = 0;
    float4 o8 = 0;
    float4 o9 = 0;
    fxo_tess_output_9 stageVertex;
    uint4 r0 = 0u;

    v0[0].xyzw = vertices[0].field0;
    v0[1].xyzw = vertices[1].field0;
    v0[2].xyzw = vertices[2].field0;
    v1[0].xyz = vertices[0].field1;
    v1[1].xyz = vertices[1].field1;
    v1[2].xyz = vertices[2].field1;
    v2[0].xyzw = vertices[0].field2;
    v2[1].xyzw = vertices[1].field2;
    v2[2].xyzw = vertices[2].field2;
    v3[0].xyzw = vertices[0].field3;
    v3[1].xyzw = vertices[1].field3;
    v3[2].xyzw = vertices[2].field3;
    v4[0].xyzw = vertices[0].field4;
    v4[1].xyzw = vertices[1].field4;
    v4[2].xyzw = vertices[2].field4;
    v5[0].xyzw = vertices[0].field5;
    v5[1].xyzw = vertices[1].field5;
    v5[2].xyzw = vertices[2].field5;
    v6[0].xyzw = vertices[0].field6;
    v6[1].xyzw = vertices[1].field6;
    v6[2].xyzw = vertices[2].field6;
    v7[0].xyzw = vertices[0].field7;
    v7[1].xyzw = vertices[1].field7;
    v7[2].xyzw = vertices[2].field7;
    v8[0].xyz = vertices[0].field8;
    v8[1].xyz = vertices[1].field8;
    v8[2].xyz = vertices[2].field8;
    v9[0].xyzw = vertices[0].field9;
    v9[1].xyzw = vertices[1].field9;
    v9[2].xyzw = vertices[2].field9;
    v10[0].xyzw = vertices[0].field10;
    v10[1].xyzw = vertices[1].field10;
    v10[2].xyzw = vertices[2].field10;

    uint4 fxo_tmp_ssa_s1 = controlPointID.xxxx;

    o0.xyz = (v0[asuint((asfloat(uint4(fxo_tmp_ssa_s1.x, fxo_tmp_ssa_s1.x, fxo_tmp_ssa_s1.x, fxo_tmp_ssa_s1.x))).x)].xyzx).xyz;
    o1.xyz = (v1[asuint((asfloat(uint4(fxo_tmp_ssa_s1.x, fxo_tmp_ssa_s1.x, fxo_tmp_ssa_s1.x, fxo_tmp_ssa_s1.x))).x)].xyzx).xyz;
    o2.xyzw = (v2[asuint((asfloat(uint4(fxo_tmp_ssa_s1.x, fxo_tmp_ssa_s1.x, fxo_tmp_ssa_s1.x, fxo_tmp_ssa_s1.x))).x)]).xyzw;
    o3.xyzw = (v3[asuint((asfloat(uint4(fxo_tmp_ssa_s1.x, fxo_tmp_ssa_s1.x, fxo_tmp_ssa_s1.x, fxo_tmp_ssa_s1.x))).x)]).xyzw;
    o4.xyzw = (v4[asuint((asfloat(uint4(fxo_tmp_ssa_s1.x, fxo_tmp_ssa_s1.x, fxo_tmp_ssa_s1.x, fxo_tmp_ssa_s1.x))).x)]).xyzw;
    o5.xyzw = (v5[asuint((asfloat(uint4(fxo_tmp_ssa_s1.x, fxo_tmp_ssa_s1.x, fxo_tmp_ssa_s1.x, fxo_tmp_ssa_s1.x))).x)]).xyzw;
    o6.xyzw = (v6[asuint((asfloat(uint4(fxo_tmp_ssa_s1.x, fxo_tmp_ssa_s1.x, fxo_tmp_ssa_s1.x, fxo_tmp_ssa_s1.x))).x)]).xyzw;
    o7.xyzw = (v7[asuint((asfloat(uint4(fxo_tmp_ssa_s1.x, fxo_tmp_ssa_s1.x, fxo_tmp_ssa_s1.x, fxo_tmp_ssa_s1.x))).x)]).xyzw;
    o8.xyz = (v8[asuint((asfloat(uint4(fxo_tmp_ssa_s1.x, fxo_tmp_ssa_s1.x, fxo_tmp_ssa_s1.x, fxo_tmp_ssa_s1.x))).x)].xyzx).xyz;
    o9.xyzw = (v9[asuint((asfloat(uint4(fxo_tmp_ssa_s1.x, fxo_tmp_ssa_s1.x, fxo_tmp_ssa_s1.x, fxo_tmp_ssa_s1.x))).x)]).xyzw;
    r0.x = fxo_tmp_ssa_s1.x;
    stageVertex.field0 = o0.xyz;
    stageVertex.field1 = o1.xyz;
    stageVertex.field2 = o2.xyzw;
    stageVertex.field3 = o3.xyzw;
    stageVertex.field4 = o4.xyzw;
    stageVertex.field5 = o5.xyzw;
    stageVertex.field6 = o6.xyzw;
    stageVertex.field7 = o7.xyzw;
    stageVertex.field8 = o8.xyz;
    stageVertex.field9 = o9.xyzw;

    return stageVertex;
}

VS_OUTPUT_1 fxo_entry6(VS_INPUT input, uniform int OffscreenMode, uniform int ParticleTransformMode)
{
    VS_OUTPUT_1 output;
    float3 sum = input.binormal0 * input.color1.y + (input.normal0 * input.color1.x + input.texcoord6);
    float3 sum1 = normalize(input.position0 - g_cameraPos.xyz) * input.texcoord1.y + input.position0;

    output.sv_position0 = float4(input.position0, 1.0);
    output.texcoord0 = input.texcoord0;
    output.texcoord1 = input.texcoord1;
    output.color0 = input.color0;
    output.texcoord2 = input.texcoord2;
    output.texcoord3 = input.texcoord3;
    output.texcoord4 = input.texcoord4;
    output.texcoord5 = input.texcoord5;
    output.texcoord6 = sum;
    output.texcoord7 = input.tangent0.xyxy * input.color1.xyxy + input.texcoord7;

    float product2;
    float2 product3, product4, product5;
    float3 product, product1, direction;
    float4 transformed;

    if (ParticleTransformMode == 1)
    {
        product = sum * abs(input.texcoord0.x);
    }
    else if (ParticleTransformMode == 0)
    {
        product1 = abs(input.texcoord0.x) / g_lodCameraPos.w * sum;
        transformed = mul(float4(sum1, 1.0), g_viewProjMat);
    }
    else
    {
        float3 sum2 = sum1 - g_cameraPos.xyz;
        bool condition = input.texcoord0.x < 0.0;
        int value = 0.0 < input.texcoord0.x ? 1 : 0;

        product2 = sqrt(1.0 - min(dot(input.texcoord0.yz, input.texcoord0.yz), 1.0))
            * float(value + (condition ? -1 : 0));

        float dotProduct = dot(sum2, float3(product2, input.texcoord0.yz));
        float2 sum3 = sum2.yz - dotProduct * input.texcoord0.yz;

        direction = normalize(float3(sum3.y, sum2.x - dotProduct * product2, sum3.x));
        product3 = input.texcoord0.yz * direction.xy;
        product4 = direction.yz * input.texcoord0.yz;
        product5 = sum.y * input.texcoord0.yz;
    }

    float value1;

    if (ParticleTransformMode == 1)
    {
        value1 = product.x;
    }
    else if (ParticleTransformMode == 2)
    {
        value1 = (product4.y - product3.x) * sum.x + sum.y * product2;
    }

    float value2;

    if (ParticleTransformMode == 1)
    {
        value2 = product.y;
    }
    else if (ParticleTransformMode == 2)
    {
        value2 = (direction.x * product2 - product3.y) * sum.x + product5.x;
    }

    float value3;

    if (ParticleTransformMode == 1)
    {
        value3 = product.z;
    }
    else if (ParticleTransformMode == 2)
    {
        value3 = (product4.x - product2 * direction.z) * sum.x + product5.y;
    }

    if (ParticleTransformMode != 0)
    {
        output.texcoord8 = mul(float4(float3(value1 + sum1.x, value2 + sum1.y, value3 + sum1.z), 1.0), g_viewProjMat);
    }
    else
    {
        output.texcoord8 = float4(product1.x * g_aspect_ratio + transformed.x, product1.yz + transformed.yz,
            transformed.w);
    }

    return output;
}

PS_OUTPUT fxo_entry7(PS_INPUT input, uniform int OffscreenMode, uniform int ParticleDebugMode,
    uniform int ParticleTransformMode, uniform int ParticleTransparencyMode)
{
    PS_OUTPUT output;
    float4 product = tex2D(ColorSampler, input.texcoord0.xy) * input.color0;
    float3 product4 = product.xyz * product.xyz * (0.5 < input.texcoord2.w ? g_envLumMultipliers.y : 1.0);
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
    else if (OffscreenMode != 1 || ParticleTransparencyMode == 0)
    {
        product2 = product.w;
    }

    float product3;

    if (ParticleTransparencyMode == 0)
    {
        uint value1 = asuint(input.texcoord3.y) & 65535u;
        uint value2 = asuint(input.texcoord3.y) >> 16u;
        uint2 value3 = asuint(input.texcoord3.y) & uint2(31744u, 1023u);
        uint2 value4 = value2 & uint2(31744u, 1023u);
        uint value5 = value3.y >> 8u;
        uint value6 = value4.y >> 8u;
        bool condition = value5 != 0u;
        uint value7 = condition ? value5 : value3.y;
        bool condition1 = value6 != 0u;
        uint value8 = condition1 ? value6 : value4.y;
        uint value9 = value7 >> 4u;
        uint value10 = value8 >> 4u;
        bool condition2 = value9 != 0u;
        uint value11 = condition2 ? value9 : value7;
        bool condition3 = value10 != 0u;
        uint value12 = condition3 ? value10 : value8;
        int2 value13 = condition ? int2(8, 12) : int2(0, 4);
        int2 value14 = condition1 ? int2(8, 12) : int2(0, 4);
        int value15 = condition2 ? value13.y : value13.x;
        int value16 = condition3 ? value14.y : value14.x;
        uint value17 = value11 >> 2u;
        uint value18 = value12 >> 2u;
        bool condition4 = value17 != 0u;
        bool condition5 = value18 != 0u;
        int value19 = condition4 ? value15 + 2 : value15;
        int value20 = condition5 ? value16 + 2 : value16;
        bool condition8 = value3.x == 31744u;
        bool condition9 = value4.x == 31744u;
        uint value27 = value1 << 13u & 0x7fe000u;
        uint value28 = value2 << 13u & 0x7fe000u;
        uint value29 = value1 << 16u & 0x80000000u;
        uint value30 = value2 << 16u & 0x80000000u;
        uint value31 = condition8 ? value27 + 0x7f800000u : (value1 >> 10u << 23u & 0xf800000u) + 0x38000000u + value27;
        uint value32 = condition9 ? value28 + 0x7f800000u : (value2 >> 10u << 23u & 0xf800000u) + 0x38000000u + value28;
        bool2 condition6 = value3 != 0u;
        int value21 = condition6.y ? 10 - ((condition4 ? value17 : value11) >> 1u != 0u ? value19 + 1 : value19) : 11;
        int value23 = int(value3.y) << value21;
        int value25 = 947912704 - (value21 << 23);
        bool2 condition7 = value4 != 0u;
        int value22 = condition7.y ? 10 - ((condition5 ? value18 : value12) >> 1u != 0u ? value20 + 1 : value20) : 11;
        int value24 = int(value4.y) << value22;
        int value26 = 947912704 - (value22 << 23);
        uint value33 = value29 + ((condition6.x ? value31
            : uint(condition6.y ? value25 + (value23 << 13 & 8380416) : 0)) & 0x7fffe000u);
        uint value34 = value30 + ((condition7.x ? value32
            : uint(condition7.y ? value26 + (value24 << 13 & 8380416) : 0)) & 0x7fffe000u);
        float2 ratio = (input.sv_position0.xy * g_screen.zw / g_DRRParams.xy - 0.5)
            / (pow(1.0 - asfloat(value33), g_visTunnelParticlesParams.opacityPower)
            * g_visTunnelParticlesParams.nearConeRadius + g_visTunnelParticlesParams.farConeRadius);
        float4 visTunnelParticlesTexSample = tex2D(g_visTunnelParticlesSampler,
            float2(min(g_screen.w * g_screen.x, g_visTunnelParticlesParams.maxAspectRatio) * ratio.x + 0.5, ratio.y
            + 0.5));

        product3 = product2 * max(saturate(asfloat(value33)),
            max(max(asfloat(value34), g_visTunnelParticlesParams.minimumFade),
            min(pow(visTunnelParticlesTexSample.w, g_visTunnelParticlesParams.screenSpaceFactor), 1.0)));

        if (product3 < 0.0001)
        {
            discard;
        }

        product2 = saturate(product3 * input.texcoord3.x);

        if (OffscreenMode == 1)
        {
            if (0.5 < tex2Dlod(g_particlesScalerRTSampler, float4(float2(0.5, 0.5), 0.0, 0.0)).x)
            {
                if (-1 != 0)
                {
                    discard;
                }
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
    else if (product2 < input.texcoord3.y)
    {
        discard;
    }

    if (ParticleTransparencyMode == 0)
    {
        product4 *= product3;
    }

    output.sv_target0.xyz = product4 * input.texcoord7;

    float product5;

    if (OffscreenMode != 1)
    {
        product5 = floor(product2 * 250.0) * 0.004;
        output.sv_target0.w = product5;
    }
    else
    {
        if (ParticleTransformMode != 0 || ParticleTransparencyMode == 0)
        {
            output.sv_target0.w = product2;
        }
        else
        {
            output.sv_target0.w = product.w;
        }

        if (ParticleTransformMode != 0 || ParticleTransparencyMode == 0)
        {
            output.sv_target1 = product2;
        }
    }

    if (OffscreenMode != 1)
    {
        output.sv_target1 = product5;
    }
    else if (ParticleTransformMode == 0 && ParticleTransparencyMode == 1)
    {
        output.sv_target1 = product.w;
    }

    return output;
}

[domain("tri")]
fxo_tess_output_11 fxo_entry8(fxo_tess_patch_11 patchConstants, float3 domainLocation : SV_DomainLocation,
    const OutputPatch<fxo_tess_input_11, 3> vertices, uniform int OffscreenMode, uniform int ParticleTransformMode,
    uniform int ParticleTransparencyMode)
{
    fxo_tess_output_11 output;
    float3 sum15 = vertices[0].field0 - g_cameraPos.xyz;
    float dotProduct2 = dot(sum15, sum15);
    float3 direction2 = normalize(sum15);
    float4 factor4 = saturate((vertices[0].field0.xzxz - g_fogParams.m_innerBB) * g_fogParams.m_outerBB);
    float2 value37 = max(factor4.yw, factor4.xz);
    float value38 = 0.0 != g_fogParams.m_colorEdgeFog.w ? max(value37.y, value37.x)
        * saturate((g_fogParams.m_scatterStartEnabled.z - vertices[0].field0.y * 0.001)
        * g_fogParams.m_scatterStartEnabled.w) : 0.0;
    float product14 = (0.001 < abs(sum15.y) ? sum15.y : 0.001) * g_fogParams.m_densityHeightFalloffDistance.y;
    float ratio2 = (1.0 - exp2(-product14)) * g_fogParamsView.x / product14;
    float product15 = dotProduct2 * rsqrt(dotProduct2);
    float3 product16 = pow(saturate(dot(direction2, -g_sunLight.m_dir)),
        max(g_fogParams.m_scatterColorSunExp.w, 0.0001)) * g_fogParams.m_scatterColorSunExp.xyz;
    float product17 = max(product15 - g_fogParams.m_scatterStartEnabled.x, 0.0) * ratio2;
    float blended = lerp(1.0
        - min(exp2(-(ratio2 * max(product15 - g_fogParams.m_densityHeightFalloffDistance.z, 0.0))), 1.0), 1.0, value38);
    float3 product18 = (g_fogParams.m_colorEdgeFog.xyz * blended + lerp(1.0 - min(exp2(-product17), 1.0), 1.0, value38)
        * product16) * g_fogParams.m_scatterStartEnabled.y;
    float sum26 = 1.0 - blended * g_fogParams.m_scatterStartEnabled.y;
    bool condition4 = 0.0 != g_localFogForwardEnable.x;
    float3 product26 = g_HDRParams.y * g_sunLight.m_color.xyz;
    float value11, value16, value19, value23, value26, product7, sum20, factor2, sum21, value34, dotProduct4, sum25,
        vectorLength, product27, product30, sum6, sum8, value22, sum19, value46, value47, product28, product31, sum7;
    float2 value40, value42, value44, value21, value41, value45;
    float3 value20, value24, sum22, direction4, product29, product32, direction1, value18, value25;
    float4 value17, transformed3, transformed4;
    uint3 value36;

    if (OffscreenMode == 1)
    {
        float value7;
        float4 value12, value13, value14;
        uint2 value10, value15;

        if (!(0.5 < tex2Dlod(g_particlesScalerRTSampler, float4(float2(0.5, 0.5), 0.0, 0.0)).x))
        {
            float2 sum = domainLocation.z * vertices[2].field8.xy
                + (domainLocation.x * vertices[0].field8.xy + domainLocation.y * vertices[1].field8.xy);
            float3 sum2 = vertices[0].field0 - g_cameraPos.xyz;
            float3 sum3 = normalize(sum2) * (vertices[0].field2.y - vertices[0].field2.x) + vertices[0].field0;
            bool condition1 = 0.0 < g_asmParams.x;
            float sum12 = 0.0001 + vertices[0].field7.w;
            uint4 value8 = f32tof16(vertices[0].field5);
            uint4 value9 = f32tof16(vertices[0].field6);
            float sum1;
            float2 product5;

            if (ParticleTransformMode != 2)
            {
                sum1 = domainLocation.z * vertices[2].field8.z
                    + (domainLocation.x * vertices[0].field8.z + domainLocation.y * vertices[1].field8.z);

                if (ParticleTransformMode == 1)
                {
                    product5 = sum * abs(vertices[0].field1.x);
                }
            }

            float product;

            if (ParticleTransparencyMode == 0)
            {
                product = length(sum2) * g_lodCameraPos.w;
            }

            float product1, value1;
            float2 product2, product3, product4;
            float3 direction;

            if (ParticleTransformMode == 2)
            {
                bool condition = vertices[0].field1.x < 0.0;
                int value = 0.0 < vertices[0].field1.x ? 1 : 0;

                product1 = float(value + (condition ? -1 : 0))
                    * sqrt(1.0 - min(dot(vertices[0].field1.yz, vertices[0].field1.yz), 1.0));

                float3 sum4 = sum3 - g_cameraPos.xyz;
                float dotProduct = dot(sum4, float3(product1, vertices[0].field1.yz));
                float2 sum5 = sum4.yz - dotProduct * vertices[0].field1.yz;

                direction = normalize(float3(sum5.y, sum4.x - dotProduct * product1, sum5.x));
                product2 = vertices[0].field1.yz * direction.xy;
                product3 = direction.yz * vertices[0].field1.yz;
                product4 = sum.y * vertices[0].field1.yz;
            }
            else if (ParticleTransformMode == 1)
            {
                value1 = product5.x;
            }

            float value2;

            if (ParticleTransformMode == 2)
            {
                value1 = (product3.y - product2.x) * sum.x + sum.y * product1;
            }
            else if (ParticleTransformMode == 1)
            {
                value2 = product5.y;
            }

            float value3;

            if (ParticleTransformMode == 2)
            {
                value2 = (direction.x * product1 - product2.y) * sum.x + product4.x;
            }
            else if (ParticleTransformMode == 1)
            {
                value3 = sum1 * abs(vertices[0].field1.x);
            }

            if (ParticleTransformMode == 2)
            {
                value3 = (product3.x - product1 * direction.z) * sum.x + product4.y;
            }

            float value4, factor;
            float4 transformed, transformed1;

            if (ParticleTransformMode != 0)
            {
                transformed = mul(float4(float3(value1 + sum3.x, value2 + sum3.y, value3 + sum3.z), 1.0),
                    g_viewProjMat);
            }
            else
            {
                float ratio = abs(vertices[0].field1.x) / g_lodCameraPos.w;
                float2 product6 = ratio * sum;

                transformed1 = mul(float4(sum3, 1.0), g_viewProjMat);
                sum6 = product6.x * g_aspect_ratio + transformed1.x;
                sum7 = product6.y + transformed1.y;
                factor = saturate((transformed1.w - vertices[0].field2.z)
                    / (vertices[0].field2.w - vertices[0].field2.z));
                sum8 = ratio * sum1 + transformed1.z - transformed1.w * (0.0001 >= factor ? 1.0 : 0.0);
                value4 = transformed1.w;
            }

            float3 value5;

            if (ParticleTransformMode != 0)
            {
                value4 = transformed.w;
            }
            else
            {
                value5 = mul(float3(sum6, sum7, sum8), (float3x3)g_invViewProjMat);
            }

            if (ParticleTransformMode != 0)
            {
                value5 = mul(transformed.xyz, (float3x3)g_invViewProjMat);
            }

            float3 sum9 = value4 * g_invViewProjMat[3].xyz + value5;
            float value6;

            if (condition1)
            {
                float3 transformed2 = mul(float4(sum9, 1.0), g_asmDistantIndexTexMat).xyz;
                float4 asmDistantIndexTextureSample = tex2Dlod(g_asmDistantIndexSampler,
                    float4(transformed2.xy, 0.0, 0.0));
                float2 sum10 = floor(abs(asmDistantIndexTextureSample.w)) * g_asmParams.xy * transformed2.xy
                    + asmDistantIndexTextureSample.xy;
                float sum11 = transformed2.z + asmDistantIndexTextureSample.z;
                float4 factor1 = saturate(g_asmParams.xyxy * float4(-0.6, -0.6, 0.6, 0.0) + sum10.xyxy);
                float asmDepthAtlasTextureSample = g_asmDepthAtlasTexture.SampleCmpLevelZero(SS_ASMDEPTHATLASSAMPLERLINEAR_shared, factor1.xy, sum11);
                float asmDepthAtlasTextureSample1 = g_asmDepthAtlasTexture.SampleCmpLevelZero(SS_ASMDEPTHATLASSAMPLERLINEAR_shared, factor1.zw, sum11);

                value6 = (g_asmDepthAtlasTexture.SampleCmpLevelZero(SS_ASMDEPTHATLASSAMPLERLINEAR_shared,
                    saturate(g_asmParams.xy * float2(0.0, 0.6) + sum10), sum11)
                    + (asmDepthAtlasTextureSample + asmDepthAtlasTextureSample1)) * 0.33333334;
            }
            else
            {
                value6 = 0.0;
            }

            value7 = condition1 ? value6 : 1.0;
            direction1 = normalize(sum9 - (g_cameraDir * (abs(vertices[0].field1.x) * vertices[0].field6.x) + sum3));

            float dotProduct1 = dot(direction1, -g_cameraDir);

            value10 = value9.yw * 0x10000u + value9.xz;

            if (ParticleTransformMode == 0)
            {
                value11 = transformed1.w;
            }
            else
            {
                value11 = transformed.w;
            }

            value12 = g_sh9[0];
            value13 = g_sh9[1];
            value14 = g_sh9[2];
            value15 = value8.yw * 0x10000u + value8.xz;

            if (ParticleTransformMode == 0)
            {
                value16 = transformed1.w;
            }
            else
            {
                value16 = transformed.w;
            }

            value17 = domainLocation.z * vertices[2].field9
                + (domainLocation.x * vertices[0].field9 + domainLocation.y * vertices[1].field9);

            if (ParticleTransformMode == 0)
            {
                value19 = factor * vertices[0].field3.w;
            }
            else
            {
                value19 = vertices[0].field3.w;
            }

            value20 = vertices[0].field2.xzw;
            value23 = saturate(vertices[0].field4.z);
            value24 = g_cameraDir * (dotProduct1 * 2.0) + direction1;
            value26 = pow(saturate(dot(normalize(sum9 - g_cameraPos.xyz), -g_sunLight.m_dir)), sum12) * value7
                * vertices[0].field7.y;

            if (ParticleTransformMode != 0)
            {
                sum6 = transformed.x;
                sum8 = transformed.z;
            }

            value18 = vertices[0].field3.xyz;
            value21 = vertices[0].field4.xw;

            if (ParticleTransparencyMode == 0)
            {
                value22 = asfloat(f32tof16(saturate(vertices[0].field4.y)) * 0x10000u
                    + f32tof16(saturate(product / g_visTunnelParticlesParams.workingDistance)));
            }
            else
            {
                value22 = vertices[0].field4.y;
            }

            value25 = vertices[0].field7.xzw;

            if (ParticleTransformMode != 0)
            {
                sum7 = transformed.y;
            }
        }
        else
        {
            value10 = 0xffffffffu;
            value7 = -1.0;
            value11 = -1.0;
            value12 = -1.0;
            value13 = -1.0;
            value14 = -1.0;
            value15 = 0xffffffffu;
            value16 = -1.0;
            value17 = -1.0;
            value19 = -1.0;
            value20 = -1.0;
            value23 = -1.0;
            value24 = -1.0;
            value26 = -1.0;
            direction1 = -1.0;
            sum6 = -1.0;
            sum8 = -1.0;
            value18 = -1.0;
            value21 = -1.0;
            value22 = -1.0;
            value25 = -1.0;
            sum7 = -1.0;
        }

        float3 direction5 = normalize(direction1);

        value40 = f16tof32(value15);
        value41 = f16tof32(value15 >> 16u);

        float value43 = f16tof32(value10.y);

        value42 = f16tof32(value10 >> 16u);

        float product19 = value7 * value42.x;
        float product20 = value7 * value41.x;
        float product21 = value7 * value40.y;
        float dotProduct5 = dot(direction5, -g_sunLight.m_dir);
        float product22 = dotProduct5 * -1.0;

        value46 = max(dot(value14, float4(1.0, direction5.yzx)), 0.0001);
        product27 = value40.x * max(dot(value12, float4(1.0, direction5.yzx)), 0.0001);
        product28 = value40.x * max(dot(value13, float4(1.0, direction5.yzx)), 0.0001);
        product29 = (saturate(dotProduct5) * product19
            + (product20 * (1.0 - pow(saturate(product22), value43 + 0.0001)) + product21)) * product26;
    }
    else
    {
        float2 sum13 = domainLocation.z * vertices[2].field8.xy
            + (domainLocation.x * vertices[0].field8.xy + domainLocation.y * vertices[1].field8.xy);
        float3 sum16 = direction2 * (vertices[0].field2.y - vertices[0].field2.x) + vertices[0].field0;
        bool condition3 = 0.0 < g_asmParams.x;

        sum25 = 0.0001 + vertices[0].field7.w;

        uint4 value35 = f32tof16(vertices[0].field5);

        value36 = f32tof16(vertices[0].field6.yzw);
        value44 = f16tof32(value35.yw * 0x10000u + value35.xz);
        value45 = f16tof32(value35.yw & 65535u);

        float sum28 = f16tof32(value36.z * 0x10000u + value36.y) + 0.0001;
        float sum14;
        float2 product12;

        if (ParticleTransformMode != 2)
        {
            sum14 = domainLocation.z * vertices[2].field8.z
                + (domainLocation.x * vertices[0].field8.z + domainLocation.y * vertices[1].field8.z);

            if (ParticleTransformMode == 1)
            {
                product12 = sum13 * abs(vertices[0].field1.x);
            }
        }

        if (ParticleTransparencyMode == 0)
        {
            vectorLength = length(sum15);
            product7 = vectorLength * g_lodCameraPos.w;
        }

        float product8, value28;
        float2 product9, product10, product11;
        float3 direction3;

        if (ParticleTransformMode == 2)
        {
            bool condition2 = vertices[0].field1.x < 0.0;
            int value27 = 0.0 < vertices[0].field1.x ? 1 : 0;

            product8 = float(value27 + (condition2 ? -1 : 0))
                * sqrt(1.0 - min(dot(vertices[0].field1.yz, vertices[0].field1.yz), 1.0));

            float3 sum17 = sum16 - g_cameraPos.xyz;
            float dotProduct3 = dot(sum17, float3(product8, vertices[0].field1.yz));
            float2 sum18 = sum17.yz - dotProduct3 * vertices[0].field1.yz;

            direction3 = normalize(float3(sum18.y, sum17.x - dotProduct3 * product8, sum18.x));
            product9 = vertices[0].field1.yz * direction3.xy;
            product10 = direction3.yz * vertices[0].field1.yz;
            product11 = sum13.y * vertices[0].field1.yz;
        }
        else if (ParticleTransformMode == 1)
        {
            value28 = product12.x;
        }

        float value29;

        if (ParticleTransformMode == 2)
        {
            value28 = (product10.y - product9.x) * sum13.x + sum13.y * product8;
        }
        else if (ParticleTransformMode == 1)
        {
            value29 = product12.y;
        }

        float value30;

        if (ParticleTransformMode == 2)
        {
            value29 = (direction3.x * product8 - product9.y) * sum13.x + product11.x;
        }
        else if (ParticleTransformMode == 1)
        {
            value30 = sum14 * abs(vertices[0].field1.x);
        }

        if (ParticleTransformMode == 2)
        {
            value30 = (product10.x - product8 * direction3.z) * sum13.x + product11.y;
        }

        float value31;

        if (ParticleTransformMode != 0)
        {
            transformed3 = mul(float4(float3(value28 + sum16.x, value29 + sum16.y, value30 + sum16.z), 1.0),
                g_viewProjMat);
        }
        else
        {
            float ratio1 = abs(vertices[0].field1.x) / g_lodCameraPos.w;
            float2 product13 = sum13 * ratio1;

            transformed4 = mul(float4(sum16, 1.0), g_viewProjMat);
            sum19 = product13.x * g_aspect_ratio + transformed4.x;
            sum20 = product13.y + transformed4.y;
            factor2 = saturate((transformed4.w - vertices[0].field2.z) / (vertices[0].field2.w - vertices[0].field2.z));
            sum21 = sum14 * ratio1 + transformed4.z - transformed4.w * (0.0001 >= factor2 ? 1.0 : 0.0);
            value31 = transformed4.w;
        }

        float3 value32;

        if (ParticleTransformMode != 0)
        {
            value31 = transformed3.w;
        }
        else
        {
            value32 = mul(float3(sum19, sum20, sum21), (float3x3)g_invViewProjMat);
        }

        if (ParticleTransformMode != 0)
        {
            value32 = mul(transformed3.xyz, (float3x3)g_invViewProjMat);
        }

        sum22 = value31 * g_invViewProjMat[3].xyz + value32;

        float value33;

        if (condition3)
        {
            float3 transformed5 = mul(float4(sum22, 1.0), g_asmDistantIndexTexMat).xyz;
            float4 asmDistantIndexTextureSample1 = tex2Dlod(g_asmDistantIndexSampler,
                float4(transformed5.xy, 0.0, 0.0));
            float2 sum23 = floor(abs(asmDistantIndexTextureSample1.w)) * g_asmParams.xy * transformed5.xy
                + asmDistantIndexTextureSample1.xy;
            float sum24 = transformed5.z + asmDistantIndexTextureSample1.z;
            float4 factor3 = saturate(g_asmParams.xyxy * float4(-0.6, -0.6, 0.6, 0.0) + sum23.xyxy);
            float asmDepthAtlasTextureSample2 = g_asmDepthAtlasTexture.SampleCmpLevelZero(SS_ASMDEPTHATLASSAMPLERLINEAR_shared, factor3.xy, sum24);
            float asmDepthAtlasTextureSample3 = g_asmDepthAtlasTexture.SampleCmpLevelZero(SS_ASMDEPTHATLASSAMPLERLINEAR_shared, factor3.zw, sum24);

            value33 = (g_asmDepthAtlasTexture.SampleCmpLevelZero(SS_ASMDEPTHATLASSAMPLERLINEAR_shared,
                saturate(g_asmParams.xy * float2(0.0, 0.6) + sum23), sum24)
                + (asmDepthAtlasTextureSample3 + asmDepthAtlasTextureSample2)) * 0.33333334;
        }
        else
        {
            value33 = 0.0;
        }

        value34 = condition3 ? value33 : 1.0;
        direction4 = normalize(sum22.yzx
            - (g_cameraDir.yzx * (abs(vertices[0].field1.x) * vertices[0].field6.x) + sum16.yzx));
        dotProduct4 = dot(direction4.zxy, -g_cameraDir);

        float product23 = value34 * f16tof32(value36.x);
        float product24 = value34 * value45.x;
        float product25 = value34 * value44.y;
        float dotProduct6 = dot(direction4.zxy, -g_sunLight.m_dir);

        value47 = max(dot(g_sh9[2], float4(1.0, direction4)), 0.0001);
        product30 = value44.x * max(dot(g_sh9[0], float4(1.0, direction4)), 0.0001);
        product31 = value44.x * max(dot(g_sh9[1], float4(1.0, direction4)), 0.0001);
        product32 = (saturate(dotProduct6) * product23
            + (product24 * (1.0 - pow(saturate(dotProduct6 * -1.0), sum28)) + product25)) * product26;
    }

    if (g_volumetricFogParams.fogEnabled != 0u)
    {
        if (OffscreenMode == 1 || ParticleTransparencyMode == 1)
        {
            vectorLength = length(sum15);
        }

        float3 transformed6 = mul(float4(vertices[0].field0, 1.0), g_jitteredViewProjMat).xyw;
        float2 factor5 = saturate(transformed6.xy / transformed6.z * float2(0.5, -0.5) + 0.5);
        float value39 = float(g_volumetricFogParams.fogTextureDepth);
        float sum27 = vectorLength / g_volumetricFogParams.fogDistance * value39 / g_volumetricFogParams.curveCConst
            + 1.0;
        float4 volumetricFogTextureSample = g_volumetricFogTexture.SampleLevel(SS_FILTER_LINEAR_ADDRESS_CLAMP_shared,
            float3(factor5, saturate(log2(sum27) * g_volumetricFogParams.curvePConst * 1.0000002 / value39)), 0.0);

        product18 = product18 * volumetricFogTextureSample.w + volumetricFogTextureSample.xyz;
        sum26 *= volumetricFogTextureSample.w;
    }

    if (OffscreenMode != 1 && ParticleTransformMode == 0)
    {
        output.field0 = float4(sum19, sum20, sum21, transformed4.w);
    }
    else if (OffscreenMode != 1)
    {
        output.field0 = transformed3;
    }
    else
    {
        output.field0 = float4(sum6, sum7, sum8, value16);
        output.field1 = value17;
    }

    if (OffscreenMode != 1)
    {
        output.field1 = domainLocation.z * vertices[2].field9
            + (domainLocation.x * vertices[0].field9 + domainLocation.y * vertices[1].field9);
    }

    output.field2 = float4(condition4 ? product18 * g_localFogForwardParams.w + g_localFogForwardParams.xyz
        : product18, condition4 ? sum26 * g_localFogForwardParams.w : sum26);

    if (OffscreenMode != 1)
    {
        output.field3.xyz = vertices[0].field3.xyz;
    }
    else
    {
        output.field3.xyz = value18;
        output.field3.w = value19;
    }

    if (OffscreenMode != 1 && ParticleTransformMode == 0)
    {
        output.field3.w = factor2 * vertices[0].field3.w;
    }
    else if (OffscreenMode != 1)
    {
        output.field3.w = vertices[0].field3.w;
    }

    if (OffscreenMode != 1)
    {
        output.field4 = float4(vertices[0].field2.xzw, f16tof32(value36.z & 65535u));
    }
    else
    {
        output.field4 = float4(value20, value42.y);
        output.field5.y = value22;
    }

    if (OffscreenMode != 1 && ParticleTransparencyMode == 0)
    {
        output.field5.y = asfloat(f32tof16(saturate(vertices[0].field4.y)) * 0x10000u
            + f32tof16(saturate(product7 / g_visTunnelParticlesParams.workingDistance)));
    }
    else if (OffscreenMode != 1)
    {
        output.field5.y = vertices[0].field4.y;
    }

    if (OffscreenMode != 1)
    {
        output.field5.xzw = float3(vertices[0].field4.x, saturate(vertices[0].field4.z), vertices[0].field4.w);
    }
    else
    {
        output.field5.xzw = float3(value21.x, value23, value21.y);
        output.field6.xyz = direction1;
    }

    if (OffscreenMode != 1)
    {
        output.field6.xyz = direction4.zxy;

        if (ParticleTransformMode == 0)
        {
            output.field6.w = transformed4.w;
        }
        else
        {
            output.field6.w = transformed3.w;
        }
    }
    else
    {
        output.field6.w = value11;
        output.field7 = value24;
    }

    if (OffscreenMode != 1)
    {
        output.field7 = g_cameraDir * (dotProduct4 * 2.0) + direction4.zxy;
        output.field8 = float4(vertices[0].field7.x, value34
            * pow(saturate(dot(normalize(sum22 - g_cameraPos.xyz), -g_sunLight.m_dir)), sum25) * vertices[0].field7.y,
            vertices[0].field7.zw);
    }
    else
    {
        output.field8 = float4(value25.x, value26, value25.yz);
        output.field9 = float3(value41.y + (product29.x + product27), value41.y + (product29.y + product28), value41.y
            + (product29.z + value40.x * value46));
    }

    if (OffscreenMode != 1)
    {
        output.field9 = float3(value45.y + (product32.x + product30), value45.y + (product32.y + product31), value45.y
            + (product32.z + value44.x * value47));
    }

    return output;
}

PS_OUTPUT fxo_entry9(VS_OUTPUT input, uniform int OffscreenMode, uniform int ParticleDebugMode,
    uniform int ParticleTransformMode, uniform int ParticleTransparencyMode)
{
    PS_OUTPUT output;
    float4 product = tex2D(ColorSampler, input.texcoord0.xy) * input.color0;
    uint4 value35 = input.texcoord6.xxxy & uint4(31744u, 1023u, 0x80000000u, 31744u);
    uint value36 = value35.y >> 8u;
    bool condition10 = value36 != 0u;
    uint value37 = condition10 ? value36 : value35.y;
    uint value38 = value37 >> 4u;
    int2 value39 = condition10 ? int2(8, 12) : int2(0, 4);
    bool condition11 = value38 != 0u;
    int value40 = condition11 ? value39.y : value39.x;
    uint value41 = condition11 ? value38 : value37;
    uint value42 = value41 >> 2u;
    bool condition12 = value42 != 0u;
    int value43 = condition12 ? value40 + 2 : value40;
    bool2 condition14 = value35.xw == 31744u;
    uint2 value47 = input.texcoord6.xy >> 16u;
    uint2 value48 = value47 << 13u & 0x7fe000u;
    uint2 value49 = input.texcoord6.xy << 13u & 0x7fe000u;
    uint2 value50 = input.texcoord6.xy << 16u & 0x80000000u;
    uint2 value51 = condition14 ? value49 + 0x7f800000u : (input.texcoord6.xy >> 10u << 23u & 0xf800000u) + 0x38000000u
        + value49;
    uint4 value53 = value47.xxyy & uint4(31744u, 1023u, 31744u, 1023u);
    uint2 value54 = value53.yw >> 8u;
    bool2 condition15 = value54 != 0u;
    uint2 value55 = condition15 ? value54 : value53.yw;
    uint2 value56 = value55 >> 4u;
    bool2 condition16 = value56 != 0u;
    uint2 value57 = condition16 ? value56 : value55;
    int4 value58 = condition15.xxyy ? int4(8, 12, 8, 12) : int4(0, 4, 0, 4);
    int2 value59 = condition16 ? value58.yw : value58.xz;
    uint2 value60 = value57 >> 2u;
    bool2 condition17 = value60 != 0u;
    int2 value61 = condition17 ? value59 + 2 : value59;
    bool2 condition19 = value53.xz == 31744u;
    uint2 value65 = condition19 ? value48 + 0x7f800000u : (value47 >> 10u << 23u & 0xf800000u) + 0x38000000u + value48;
    bool4 condition18 = value53 != 0u;
    int2 value62 = condition18.yw ? 10 - ((condition17 ? value60 : value57) >> 1u != 0u ? value61 + 1 : value61) : 11;
    int2 value63 = value62 << 23;
    int2 value64 = int2(value53.yw) << value62;
    uint2 value66 = (condition18.xz ? value65
        : uint2(condition18.yw ? 947912704 - value63 + (value64 << 13 & 8380416) : 0)) & 0x7fffe000u;
    uint3 value67 = input.texcoord6.yyw & uint3(1023u, 0x80000000u, 0x80000000u);
    uint value68 = value67.x >> 8u;
    bool condition20 = value68 != 0u;
    uint value69 = condition20 ? value68 : value67.x;
    uint value70 = value69 >> 4u;
    bool condition21 = value70 != 0u;
    uint value71 = condition21 ? value70 : value69;
    int2 value72 = condition20 ? int2(8, 12) : int2(0, 4);
    int value73 = condition21 ? value72.y : value72.x;
    uint value74 = value71 >> 2u;
    bool condition22 = value74 != 0u;
    int value75 = condition22 ? value73 + 2 : value73;
    bool condition23 = value67.x != 0u;
    int value76 = condition23 ? 10 - ((condition22 ? value74 : value71) >> 1u != 0u ? value75 + 1 : value75) : 11;
    int value77 = condition23 ? 947912704 - (value76 << 23) + (int(value67.x) << value76 << 13 & 8380416) : 0;
    bool3 condition13 = value35.xyw != 0u;
    int value44 = condition13.y ? 10 - ((condition12 ? value42 : value41) >> 1u != 0u ? value43 + 1 : value43) : 11;
    int value45 = int(value35.y) << value44;
    int value46 = 947912704 - (value44 << 23);
    uint2 value52 = value50 + ((condition13.xz ? value51
        : uint2(uint(condition13.y ? value46 + (value45 << 13 & 8380416) : 0), uint(value77))) & 0x7fffe000u);
    uint value78 = value66.y + value67.y;
    uint value79 = input.texcoord6.w >> 16u;
    uint2 value80 = value79 & uint2(31744u, 1023u);
    uint value81 = value80.y >> 8u;
    bool condition24 = value81 != 0u;
    uint value82 = condition24 ? value81 : value80.y;
    uint value83 = value82 >> 4u;
    bool condition25 = value83 != 0u;
    uint value84 = condition25 ? value83 : value82;
    int2 value85 = condition24 ? int2(8, 12) : int2(0, 4);
    int value86 = condition25 ? value85.y : value85.x;
    uint value87 = value84 >> 2u;
    bool condition26 = value87 != 0u;
    int value88 = condition26 ? value86 + 2 : value86;
    bool condition28 = value80.x == 31744u;
    uint value91 = value79 << 13u & 0x7fe000u;
    uint value92 = condition28 ? value91 + 0x7f800000u : (value79 >> 10u << 23u & 0xf800000u) + 0x38000000u + value91;
    bool2 condition27 = value80 != 0u;
    int value89 = condition27.y ? 10 - ((condition26 ? value87 : value84) >> 1u != 0u ? value88 + 1 : value88) : 11;
    int value90 = condition27.y ? 947912704 - (value89 << 23) + (int(value80.y) << value89 << 13 & 8380416) : 0;
    float3 product4 = product.xyz * product.xyz
        * (0.5 < asfloat(value67.z + ((condition27.x ? value92 : uint(value90)) & 0x7fffe000u)) ? g_envLumMultipliers.y
        : 1.0);
    float product5 = asfloat(value52.x) * max(input.tangent0.x, 0.0001);
    float3 product6 = (asfloat(value35.z + value66.x) * input.texcoord8.w + asfloat(value52.y) * input.texcoord8.w)
        * (g_HDRParams.y * g_sunLight.m_color.xyz);
    float sum = product6.x + asfloat(value52.x) * max(input.normal0.x, 0.0001);
    float sum1 = product6.y + asfloat(value52.x) * max(input.binormal0.x, 0.0001);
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
    else if (OffscreenMode != 1 || ParticleTransparencyMode == 0)
    {
        product2 = product.w;
    }

    float product3;

    if (ParticleTransparencyMode == 0)
    {
        uint value1 = asuint(input.texcoord3.y) & 65535u;
        uint value2 = asuint(input.texcoord3.y) >> 16u;
        uint2 value3 = asuint(input.texcoord3.y) & uint2(31744u, 1023u);
        uint2 value4 = value2 & uint2(31744u, 1023u);
        uint value5 = value3.y >> 8u;
        uint value6 = value4.y >> 8u;
        bool condition = value5 != 0u;
        uint value7 = condition ? value5 : value3.y;
        bool condition1 = value6 != 0u;
        uint value8 = condition1 ? value6 : value4.y;
        uint value9 = value7 >> 4u;
        uint value10 = value8 >> 4u;
        bool condition2 = value9 != 0u;
        uint value11 = condition2 ? value9 : value7;
        bool condition3 = value10 != 0u;
        uint value12 = condition3 ? value10 : value8;
        int2 value13 = condition ? int2(8, 12) : int2(0, 4);
        int2 value14 = condition1 ? int2(8, 12) : int2(0, 4);
        int value15 = condition2 ? value13.y : value13.x;
        int value16 = condition3 ? value14.y : value14.x;
        uint value17 = value11 >> 2u;
        uint value18 = value12 >> 2u;
        bool condition4 = value17 != 0u;
        bool condition5 = value18 != 0u;
        int value19 = condition4 ? value15 + 2 : value15;
        int value20 = condition5 ? value16 + 2 : value16;
        bool condition8 = value3.x == 31744u;
        bool condition9 = value4.x == 31744u;
        uint value27 = value1 << 13u & 0x7fe000u;
        uint value28 = value2 << 13u & 0x7fe000u;
        uint value29 = value1 << 16u & 0x80000000u;
        uint value30 = value2 << 16u & 0x80000000u;
        uint value31 = condition8 ? value27 + 0x7f800000u : (value1 >> 10u << 23u & 0xf800000u) + 0x38000000u + value27;
        uint value32 = condition9 ? value28 + 0x7f800000u : (value2 >> 10u << 23u & 0xf800000u) + 0x38000000u + value28;
        bool2 condition6 = value3 != 0u;
        int value21 = condition6.y ? 10 - ((condition4 ? value17 : value11) >> 1u != 0u ? value19 + 1 : value19) : 11;
        int value23 = int(value3.y) << value21;
        int value25 = 947912704 - (value21 << 23);
        bool2 condition7 = value4 != 0u;
        int value22 = condition7.y ? 10 - ((condition5 ? value18 : value12) >> 1u != 0u ? value20 + 1 : value20) : 11;
        int value24 = int(value4.y) << value22;
        int value26 = 947912704 - (value22 << 23);
        uint value33 = value29 + ((condition6.x ? value31
            : uint(condition6.y ? value25 + (value23 << 13 & 8380416) : 0)) & 0x7fffe000u);
        uint value34 = value30 + ((condition7.x ? value32
            : uint(condition7.y ? value26 + (value24 << 13 & 8380416) : 0)) & 0x7fffe000u);
        float2 ratio = (input.sv_position0.xy * g_screen.zw / g_DRRParams.xy - 0.5)
            / (pow(1.0 - asfloat(value33), g_visTunnelParticlesParams.opacityPower)
            * g_visTunnelParticlesParams.nearConeRadius + g_visTunnelParticlesParams.farConeRadius);
        float4 visTunnelParticlesTexSample = tex2D(g_visTunnelParticlesSampler,
            float2(min(g_screen.w * g_screen.x, g_visTunnelParticlesParams.maxAspectRatio) * ratio.x + 0.5, ratio.y
            + 0.5));

        product3 = product2 * max(saturate(asfloat(value33)),
            max(max(asfloat(value34), g_visTunnelParticlesParams.minimumFade),
            min(pow(visTunnelParticlesTexSample.w, g_visTunnelParticlesParams.screenSpaceFactor), 1.0)));

        if (product3 < 0.0001)
        {
            discard;
        }

        product2 = saturate(product3 * input.texcoord3.x);

        if (OffscreenMode == 1)
        {
            if (0.5 < tex2Dlod(g_particlesScalerRTSampler, float4(float2(0.5, 0.5), 0.0, 0.0)).x)
            {
                if (-1 != 0)
                {
                    discard;
                }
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
    else if (product2 < input.texcoord3.y)
    {
        discard;
    }

    if (ParticleTransparencyMode == 0)
    {
        product4 *= product3;
    }

    output.sv_target0.xyz = float3(product4.x * (asfloat(value78) + sum), product4.y * (asfloat(value78) + sum1),
        product4.z * (asfloat(value78) + (product6.z + product5)));

    float product7;

    if (OffscreenMode != 1)
    {
        product7 = floor(product2 * 250.0) * 0.004;
        output.sv_target0.w = product7;
    }
    else
    {
        if (ParticleTransformMode != 0 || ParticleTransparencyMode == 0)
        {
            output.sv_target0.w = product2;
        }
        else
        {
            output.sv_target0.w = product.w;
        }

        if (ParticleTransformMode != 0 || ParticleTransparencyMode == 0)
        {
            output.sv_target1 = product2;
        }
    }

    if (OffscreenMode != 1)
    {
        output.sv_target1 = product7;
    }
    else if (ParticleTransformMode == 0 && ParticleTransparencyMode == 1)
    {
        output.sv_target1 = product.w;
    }

    return output;
}

VS_OUTPUT fxo_entry10(VS_INPUT input, uniform int OffscreenMode, uniform int ParticleQuality,
    uniform int ParticleTransformMode, uniform int ParticleTransparencyMode, uniform int ShGridQuality)
{
    VS_OUTPUT output;
    float value74, value77, value83, value84, value85, value86, value87, value21, product7, sum7, sum8, value79,
        value82, value88, value95, sum6;
    float2 value81;
    float3 value76, value78, value80, value89, sum9, value94;
    float4 value75, value96, value97, value98;
    uint value90, value91, value92, value93;

    if (OffscreenMode == 1)
    {
        if (!(0.5 < tex2Dlod(g_particlesScalerRTSampler, float4(float2(0.5, 0.5), 0.0, 0.0)).x))
        {
            float2 sum = input.binormal0.xy * input.color1.y + (input.normal0.xy * input.color1.x + input.texcoord6.xy);
            float value;

            if (ParticleQuality == 5 || ParticleQuality == 0)
            {
                value = input.texcoord1.y;
            }
            else
            {
                value = input.texcoord1.y - input.texcoord1.x;
            }

            float3 sum2 = input.position0 - g_cameraPos.xyz;
            float3 sum3 = normalize(sum2) * value + input.position0;
            uint4 value22 = asuint(input.texcoord3.xxxy) & uint4(0x7fffffu, 0x7fffffffu, 0x7f800000u, 0x7fffffu);
            uint2 value23 = value22.xw + 0x800000u;
            uint value24 = asuint(input.texcoord3.x) >> 16u & 32768u;
            int value25 = 113 - int(asuint(input.texcoord3.x) >> 23u & 255u);
            uint value26 = (value25 < 24 ? value23.x >> uint(value25) : 0u) >> 13u;
            uint value27 = value22.y + 0xc8000000u >> 13u;
            uint value28 = ((asuint(input.texcoord3.x) >> 13u | asuint(input.texcoord3.x) >> 3u
                | asuint(input.texcoord3.x)) & 1023u) + 31744u;
            uint value31 = asuint(input.texcoord3.y) >> 13u;
            uint value32 = asuint(input.texcoord3.y) >> 16u & 32768u;
            int value33 = 113 - int(asuint(input.texcoord3.y) >> 23u & 255u);
            uint value34 = (value33 < 24 ? value23.y >> uint(value33) : 0u) >> 13u;
            uint4 value35 = asuint(input.texcoord3.yyzz) & uint4(0x7fffffffu, 0x7f800000u, 0x7fffffu, 0x7fffffffu);
            uint2 value36 = value35.xw + 0xc8000000u >> 13u;
            bool2 condition3 = value35.xw < 0x38800000u;
            bool2 condition4 = 0x47ffe000u < value35.xw;
            uint2 value29 = value22.xw != 0u
                ? uint2(value28, ((value31 | asuint(input.texcoord3.y) >> 3u | asuint(input.texcoord3.y)) & 1023u)
                + 31744u) : 31744u;
            uint value30 = (value22.z == 0x7f800000u ? value29.x : 0x47ffe000u < value22.y ? 31743u
                : value22.y < 0x38800000u ? value26 : value27) & 32767u;
            uint value38 = asuint(input.texcoord3.z) >> 16u & 32768u;
            int value39 = 113 - int(asuint(input.texcoord3.z) >> 23u & 255u);
            uint4 value40 = asuint(input.texcoord3.zwww) & uint4(0x7f800000u, 0x7fffffu, 0x7fffffffu, 0x7f800000u);
            uint2 value37 = condition4 ? 31743u : condition3
                ? uint2(value34, (value39 < 24 ? value35.z + 0x800000u >> uint(value39) : 0u) >> 13u) : value36;
            uint value41 = asuint(input.texcoord3.z) >> 13u | asuint(input.texcoord3.z) >> 3u
                | asuint(input.texcoord3.z);
            bool2 condition5 = value40.xw == 0x7f800000u;
            uint value42 = value38 + ((condition5.x ? (value35.z != 0u ? (value41 & 1023u) + 31744u : 31744u)
                : value37.y) & 32767u);
            uint value43 = asuint(input.texcoord3.w) >> 16u & 32768u;
            int value44 = 113 - int(asuint(input.texcoord3.w) >> 23u & 255u);
            uint value45 = value44 < 24 ? value40.y + 0x800000u >> uint(value44) : 0u;
            uint value46 = 0x47ffe000u < value40.z ? 31743u : value40.z < 0x38800000u ? value45 >> 13u : value40.z
                + 0xc8000000u >> 13u;
            uint value47 = ((asuint(input.texcoord3.w) >> 13u | asuint(input.texcoord3.w) >> 3u
                | asuint(input.texcoord3.w)) & 1023u) + 31744u;
            uint4 value48 = asuint(input.texcoord4.xxxy) & uint4(0x7fffffu, 0x7fffffffu, 0x7f800000u, 0x7fffffu);
            uint2 value49 = value48.xw + 0x800000u;
            uint value50 = asuint(input.texcoord4.x) >> 16u & 32768u;
            int value51 = 113 - int(asuint(input.texcoord4.x) >> 23u & 255u);
            uint value52 = (value51 < 24 ? value49.x >> uint(value51) : 0u) >> 13u;
            uint value53 = value48.y + 0xc8000000u >> 13u;
            uint value54 = ((asuint(input.texcoord4.x) >> 13u | asuint(input.texcoord4.x) >> 3u
                | asuint(input.texcoord4.x)) & 1023u) + 31744u;
            uint value57 = asuint(input.texcoord4.y) >> 13u;
            uint value58 = asuint(input.texcoord4.y) >> 16u & 32768u;
            int value59 = 113 - int(asuint(input.texcoord4.y) >> 23u & 255u);
            uint value60 = (value59 < 24 ? value49.y >> uint(value59) : 0u) >> 13u;
            uint4 value61 = asuint(input.texcoord4.yyzz) & uint4(0x7fffffffu, 0x7f800000u, 0x7fffffu, 0x7fffffffu);
            uint2 value62 = value61.xw + 0xc8000000u >> 13u;
            bool2 condition6 = value61.xw < 0x38800000u;
            bool2 condition7 = 0x47ffe000u < value61.xw;
            uint2 value55 = value48.xw != 0u
                ? uint2(value54, ((value57 | asuint(input.texcoord4.y) >> 3u | asuint(input.texcoord4.y)) & 1023u)
                + 31744u) : 31744u;
            uint value56 = (value48.z == 0x7f800000u ? value55.x : 0x47ffe000u < value48.y ? 31743u
                : value48.y < 0x38800000u ? value52 : value53) & 32767u;
            uint value64 = asuint(input.texcoord4.z) >> 16u & 32768u;
            int value65 = 113 - int(asuint(input.texcoord4.z) >> 23u & 255u);
            uint4 value66 = asuint(input.texcoord4.zwww) & uint4(0x7f800000u, 0x7fffffu, 0x7fffffffu, 0x7f800000u);
            uint2 value63 = condition7 ? 31743u : condition6
                ? uint2(value60, (value65 < 24 ? value61.z + 0x800000u >> uint(value65) : 0u) >> 13u) : value62;
            uint value67 = asuint(input.texcoord4.z) >> 13u | asuint(input.texcoord4.z) >> 3u
                | asuint(input.texcoord4.z);
            bool2 condition8 = value66.xw == 0x7f800000u;
            uint value68 = value64 + ((condition8.x ? (value61.z != 0u ? (value67 & 1023u) + 31744u : 31744u)
                : value63.y) & 32767u);
            uint value69 = asuint(input.texcoord4.w) >> 16u & 32768u;
            int value70 = 113 - int(asuint(input.texcoord4.w) >> 23u & 255u);
            uint value71 = value70 < 24 ? value66.y + 0x800000u >> uint(value70) : 0u;
            uint value72 = 0x47ffe000u < value66.z ? 31743u : value66.z < 0x38800000u ? value71 >> 13u : value66.z
                + 0xc8000000u >> 13u;
            uint value73 = ((asuint(input.texcoord4.w) >> 13u | asuint(input.texcoord4.w) >> 3u
                | asuint(input.texcoord4.w)) & 1023u) + 31744u;
            float sum1;
            float2 product4;

            if (ParticleTransformMode != 2)
            {
                sum1 = input.binormal0.z * input.color1.y + (input.normal0.z * input.color1.x + input.texcoord6.z);

                if (ParticleTransformMode == 1)
                {
                    product4 = sum * abs(input.texcoord0.x);
                }
            }

            bool condition;
            uint value7, value12, value13, value9;
            uint3 value8;

            if (ParticleTransparencyMode == 0)
            {
                float factor = saturate(length(sum2) * g_lodCameraPos.w / g_visTunnelParticlesParams.workingDistance);
                float factor1 = saturate(input.texcoord2.y);
                uint3 value1 = asuint(factor) & uint3(0x7fffffu, 0x7fffffffu, 0x7f800000u);
                uint value2 = asuint(factor) >> 16u & 32768u;
                int value3 = 113 - int(asuint(factor) >> 23u & 255u);
                uint value4 = value3 < 24 ? value1.x + 0x800000u >> uint(value3) : 0u;
                uint value5 = 0x47ffe000u < value1.y ? 31743u : value1.y < 0x38800000u ? value4 >> 13u : value1.y
                    + 0xc8000000u >> 13u;
                uint value6 = (asuint(factor) | (asuint(factor) >> 13u | asuint(factor) >> 3u)) & 1023u;

                value7 = value2 + ((value1.z == 0x7f800000u ? (value1.x != 0u ? value6 + 31744u : 31744u) : value5)
                    & 32767u);
                value8 = asuint(factor1) & uint3(0x7fffffu, 0x7fffffffu, 0x7f800000u);
                value9 = asuint(factor1) >> 16u & 32768u;

                int value10 = 113 - int(asuint(factor1) >> 23u & 255u);
                uint value11 = value10 < 24 ? value8.x + 0x800000u >> uint(value10) : 0u;

                value12 = 0x47ffe000u < value8.y ? 31743u : value8.y < 0x38800000u ? value11 >> 13u : value8.y
                    + 0xc8000000u >> 13u;
                value13 = ((asuint(factor1) | (asuint(factor1) >> 13u | asuint(factor1) >> 3u)) & 1023u) + 31744u;
                condition = value8.x != 0u;
            }

            float product, value15;
            float2 product1, product2, product3;
            float3 direction;

            if (ParticleTransformMode == 2)
            {
                bool condition1 = input.texcoord0.x < 0.0;
                int value14 = 0.0 < input.texcoord0.x ? 1 : 0;

                product = sqrt(1.0 - min(dot(input.texcoord0.yz, input.texcoord0.yz), 1.0))
                    * float(value14 + (condition1 ? -1 : 0));

                float3 sum4 = sum3 - g_cameraPos.xyz;
                float dotProduct = dot(sum4, float3(product, input.texcoord0.yz));
                float2 sum5 = sum4.yz - dotProduct * input.texcoord0.yz;

                direction = normalize(float3(sum5.y, sum4.x - dotProduct * product, sum5.x));
                product1 = input.texcoord0.yz * direction.xy;
                product2 = direction.yz * input.texcoord0.yz;
                product3 = sum.y * input.texcoord0.yz;
            }
            else if (ParticleTransformMode == 1)
            {
                value15 = product4.x;
            }

            float value16;

            if (ParticleTransformMode == 2)
            {
                value15 = (product2.y - product1.x) * sum.x + sum.y * product;
            }
            else if (ParticleTransformMode == 1)
            {
                value16 = product4.y;
            }

            float value17;

            if (ParticleTransformMode == 2)
            {
                value16 = (direction.x * product - product1.y) * sum.x + product3.x;
            }
            else if (ParticleTransformMode == 1)
            {
                value17 = sum1 * abs(input.texcoord0.x);
            }

            if (ParticleTransformMode == 2)
            {
                value17 = (product2.x - product * direction.z) * sum.x + product3.y;
            }

            float value18, factor2;
            float4 transformed, transformed1;

            if (ParticleTransformMode != 0)
            {
                transformed = mul(float4(float3(value15 + sum3.x, value16 + sum3.y, value17 + sum3.z), 1.0),
                    g_viewProjMat);
            }
            else
            {
                float ratio = abs(input.texcoord0.x) / g_lodCameraPos.w;
                float2 product5 = ratio * sum;

                transformed1 = mul(float4(sum3, 1.0), g_viewProjMat);
                sum6 = product5.x * g_aspect_ratio + transformed1.x;
                sum7 = product5.y + transformed1.y;
                factor2 = saturate((transformed1.w - input.texcoord1.z) / (input.texcoord1.w - input.texcoord1.z));
                sum8 = ratio * sum1 + transformed1.z - transformed1.w * (0.0001 >= factor2 ? 1.0 : 0.0);
                value18 = transformed1.w;
            }

            float3 value19;

            if (ParticleTransformMode != 0)
            {
                value18 = transformed.w;
            }
            else
            {
                value19 = mul(float3(sum6, sum7, sum8), (float3x3)g_invViewProjMat);
            }

            if (ParticleTransformMode != 0)
            {
                value19 = mul(transformed.xyz, (float3x3)g_invViewProjMat);
            }

            sum9 = value18 * g_invViewProjMat[3].xyz + value19;

            float sum12;

            if (ParticleQuality == 4)
            {
                bool condition2 = 0.0 < g_asmParams.x;
                float value20;

                if (condition2)
                {
                    float3 transformed2 = mul(float4(sum9, 1.0), g_asmDistantIndexTexMat).xyz;
                    float4 asmDistantIndexTextureSample = tex2Dlod(g_asmDistantIndexSampler,
                        float4(transformed2.xy, 0.0, 0.0));
                    float2 sum10 = floor(abs(asmDistantIndexTextureSample.w)) * g_asmParams.xy * transformed2.xy
                        + asmDistantIndexTextureSample.xy;
                    float sum11 = transformed2.z + asmDistantIndexTextureSample.z;
                    float4 factor3 = saturate(g_asmParams.xyxy * float4(-0.6, -0.6, 0.6, 0.0) + sum10.xyxy);
                    float asmDepthAtlasTextureSample = g_asmDepthAtlasTexture.SampleCmpLevelZero(SS_ASMDEPTHATLASSAMPLERLINEAR_shared, factor3.xy, sum11);
                    float asmDepthAtlasTextureSample1 = g_asmDepthAtlasTexture.SampleCmpLevelZero(SS_ASMDEPTHATLASSAMPLERLINEAR_shared, factor3.zw, sum11);

                    value20 = (g_asmDepthAtlasTexture.SampleCmpLevelZero(SS_ASMDEPTHATLASSAMPLERLINEAR_shared,
                        saturate(g_asmParams.xy * float2(0.0, 0.6) + sum10), sum11)
                        + (asmDepthAtlasTextureSample + asmDepthAtlasTextureSample1)) * 0.33333334;
                }
                else
                {
                    value20 = 0.0;
                }

                value21 = condition2 ? value20 : 1.0;
                sum12 = input.texcoord5.w + 0.0001;
            }

            float dotProduct1, blended;
            float2 sum13;
            float3 direction1;
            float4 product6;

            if (ParticleQuality == 2 || ParticleQuality == 3 || ParticleQuality == 4)
            {
                direction1 = normalize(sum9 - (g_cameraDir * (abs(input.texcoord0.x) * input.texcoord4.x) + sum3));

                if (ParticleQuality == 4)
                {
                    dotProduct1 = dot(direction1, -g_cameraDir);
                }

                if ((ParticleQuality == 3 || ParticleQuality == 4) && ShGridQuality != 3)
                {
                    sum13 = sum9.xz * g_shGridSize.zw - g_shGridSize.xy;
                    product6 = 1.0 / fxo_size_g_shGrid3D(0u).z * float4(0.5, 1.5, 2.5, 6.5);

                    float4 shGrid3DSample = g_shGrid3D.SampleLevel(g_SH3DSml_shared, float3(sum13, product6.w), 0.0);
                    bool2 condition9 = sum13 < 0.0;
                    bool condition10 = condition9.y || condition9.x;
                    bool2 condition11 = 1.0 < sum13;

                    blended = lerp(saturate((sum9.y - shGrid3DSample.w) * g_shGridFade), 1.0, condition11.y
                        || condition11.x || condition10 ? 1.0 : 0.0);
                }
            }

            if (ParticleTransformMode == 0)
            {
                value74 = transformed1.w;
            }
            else
            {
                value74 = transformed.w;
            }

            value75 = input.tangent0.xyxy * input.color1.xyxy + input.texcoord7;

            if (ParticleQuality != 4)
            {
                value76 = 0.0;

                if (ParticleQuality == 5 || ParticleQuality == 0 || ParticleQuality == 1)
                {
                    value77 = 0.0;
                }
            }

            value78 = input.color0.xyz;
            value80 = input.texcoord1.xzw;
            value83 = saturate(input.texcoord2.z);

            if (ParticleQuality == 5 || ParticleQuality == 0 || ParticleQuality == 1)
            {
                value84 = 0.0;
            }
            else
            {
                value84 = direction1.x;
                value85 = direction1.y;
            }

            if (ParticleQuality != 4)
            {
                value86 = 1.0;

                if (ParticleQuality == 5)
                {
                    value87 = 0.0;
                }
            }

            if (ParticleQuality == 2 || ParticleQuality == 3 || ParticleQuality == 4)
            {
                value87 = direction1.z;
            }
            else if (ParticleQuality == 5)
            {
                value89 = 0.0;
            }

            if (ParticleQuality == 4)
            {
                value89 = g_cameraDir * (dotProduct1 * 2.0) + direction1;
            }

            value90 = (value32 + ((value35.y == 0x7f800000u ? value29.y : value37.x) & 32767u) << 16u)
                + (value24 + value30);

            if (ParticleQuality == 5 || ParticleQuality == 0 || ParticleQuality == 1)
            {
                value21 = 1.0;
            }

            value94 = input.texcoord5.xzw;

            if (ParticleQuality == 5 || ParticleQuality == 0 || ParticleQuality == 1 || ParticleQuality == 2
                || ShGridQuality == 3)
            {
                value96 = g_sh9[0];
            }
            else
            {
                value96 = lerp(g_shGrid3D.SampleLevel(g_SH3DSml_shared, float3(sum13, product6.x), 0.0), g_sh9[0],
                    blended);
            }

            if (ParticleQuality == 5 || ParticleQuality == 0 || ParticleQuality == 1 || ParticleQuality == 2
                || ShGridQuality == 3)
            {
                value97 = g_sh9[1];
            }
            else
            {
                value97 = lerp(g_shGrid3D.SampleLevel(g_SH3DSml_shared, float3(sum13, product6.y), 0.0), g_sh9[1],
                    blended);
            }

            if (ParticleQuality == 5 || ParticleQuality == 0 || ParticleQuality == 1 || ParticleQuality == 2
                || ShGridQuality == 3)
            {
                value98 = g_sh9[2];
            }
            else
            {
                value98 = lerp(g_shGrid3D.SampleLevel(g_SH3DSml_shared, float3(sum13, product6.z), 0.0), g_sh9[2],
                    blended);
            }

            if (ParticleTransformMode != 0)
            {
                sum7 = transformed.y;
                sum8 = transformed.z;
            }
            else
            {
                value79 = factor2 * input.color0.w;
            }

            if (ParticleTransformMode != 0)
            {
                value79 = input.color0.w;
            }

            value81 = input.texcoord2.xw;

            if (ParticleTransparencyMode == 0)
            {
                value82 = asfloat(value7
                    + (value9 + ((value8.z == 0x7f800000u ? (condition ? value13 : 31744u) : value12)
                    & 32767u) << 16u));
            }
            else
            {
                value82 = input.texcoord2.y;
            }

            if (ParticleTransformMode == 0)
            {
                value88 = transformed1.w;
            }
            else
            {
                value88 = transformed.w;
            }

            value91 = (value43 + ((condition5.y ? (value40.y != 0u ? value47 : 31744u) : value46) & 32767u) << 16u)
                + value42;
            value92 = (value58 + ((value61.y == 0x7f800000u ? value55.y : value63.x) & 32767u) << 16u)
                + (value50 + value56);
            value93 = (value69 + ((condition8.y ? (value66.y != 0u ? value73 : 31744u) : value72) & 32767u) << 16u)
                + value68;

            if (ParticleQuality != 4)
            {
                value95 = input.texcoord5.y;
            }
            else
            {
                value95 = pow(saturate(dot(normalize(sum9 - g_cameraPos.xyz), -g_sunLight.m_dir)), sum12) * value21
                    * input.texcoord5.y;
            }

            if (ParticleTransformMode != 0)
            {
                sum6 = transformed.x;
            }
        }
        else
        {
            value74 = -1.0;
            value75 = -1.0;

            if (ParticleQuality != 4)
            {
                value76 = -1.0;

                if (ParticleQuality == 5 || ParticleQuality == 0 || ParticleQuality == 1)
                {
                    value77 = -1.0;
                }
            }

            value78 = -1.0;
            value80 = -1.0;
            value83 = -1.0;
            value84 = -1.0;

            if (ParticleQuality == 2 || ParticleQuality == 3 || ParticleQuality == 4)
            {
                value85 = -1.0;
            }

            if (ParticleQuality != 4)
            {
                value86 = -1.0;
            }

            if (ParticleQuality >= 2)
            {
                value87 = -1.0;

                if (ParticleQuality >= 4)
                {
                    value89 = -1.0;
                }
            }

            value90 = 0xffffffffu;
            sum9 = -1.0;

            if (ParticleQuality == 5 || ParticleQuality == 0 || ParticleQuality == 1 || ParticleQuality == 4)
            {
                value21 = -1.0;
            }

            value94 = -1.0;
            value96 = -1.0;
            value97 = -1.0;
            value98 = -1.0;
            sum7 = -1.0;
            sum8 = -1.0;
            value79 = -1.0;
            value81 = -1.0;
            value82 = -1.0;
            value88 = -1.0;
            value91 = 0xffffffffu;
            value92 = 0xffffffffu;
            value93 = 0xffffffffu;
            value95 = -1.0;
            sum6 = -1.0;
        }
    }
    else if (ParticleTransformMode == 2)
    {
        bool condition12 = input.texcoord0.x < 0.0;
        int value99 = 0.0 < input.texcoord0.x ? 1 : 0;

        product7 = sqrt(1.0 - min(dot(input.texcoord0.yz, input.texcoord0.yz), 1.0))
            * float(value99 + (condition12 ? -1 : 0));
    }

    bool condition13, condition18;
    float factor5, sum23, value178, blended2, dotProduct4, sum24;
    float2 sum27;
    float3 product18, sum26, direction4;
    float4 transformed3, transformed4, product13;
    uint value111, value116, value117, value132, value147, value163, value170, value174, value112, value164, value171;
    uint2 value169;
    uint3 value114;
    uint4 value166;

    if (OffscreenMode != 1 || ParticleQuality != 5)
    {
        float3 sum14 = input.position0 - g_cameraPos.xyz;
        float3 direction2 = normalize(sum14);

        if (ParticleQuality != 5)
        {
            float dotProduct2 = dot(sum14, sum14);
            float4 factor7 = saturate((input.position0.xzxz - g_fogParams.m_innerBB) * g_fogParams.m_outerBB);
            float2 value148 = max(factor7.yw, factor7.xz);
            float value149 = 0.0 != g_fogParams.m_colorEdgeFog.w
                ? saturate((g_fogParams.m_scatterStartEnabled.z - input.position0.y * 0.001)
                * g_fogParams.m_scatterStartEnabled.w) * max(value148.y, value148.x) : 0.0;
            float product14 = (0.001 < abs(sum14.y) ? sum14.y : 0.001) * g_fogParams.m_densityHeightFalloffDistance.y;
            float ratio2 = (1.0 - exp2(-product14)) * g_fogParamsView.x / product14;
            float product15 = dotProduct2 * rsqrt(dotProduct2);
            float3 product16 = pow(saturate(dot(direction2, -g_sunLight.m_dir)),
                max(g_fogParams.m_scatterColorSunExp.w, 0.0001)) * g_fogParams.m_scatterColorSunExp.xyz;
            float product17 = max(product15 - g_fogParams.m_scatterStartEnabled.x, 0.0) * ratio2;
            float blended1 = lerp(1.0
                - min(exp2(-(max(product15 - g_fogParams.m_densityHeightFalloffDistance.z, 0.0) * ratio2)), 1.0), 1.0,
                value149);

            product18 = (g_fogParams.m_colorEdgeFog.xyz * blended1
                + lerp(1.0 - min(exp2(-product17), 1.0), 1.0, value149) * product16)
                * g_fogParams.m_scatterStartEnabled.y;
            sum24 = 1.0 - blended1 * g_fogParams.m_scatterStartEnabled.y;
            condition18 = 0.0 != g_localFogForwardEnable.x;

            if (OffscreenMode != 1 && (ParticleQuality == 3 || ParticleQuality == 4) && ShGridQuality != 3)
            {
                product13 = 1.0 / fxo_size_g_shGrid3D(0u).z * float4(0.5, 1.5, 2.5, 6.5);
            }
        }

        float sum21, sum22, vectorLength, sum20;
        float3 sum17;

        if (OffscreenMode != 1)
        {
            float2 sum15 = input.binormal0.xy * input.color1.y
                + (input.normal0.xy * input.color1.x + input.texcoord6.xy);
            float value100;

            if (ParticleQuality == 5 || ParticleQuality == 0)
            {
                value100 = input.texcoord1.y;
            }
            else
            {
                value100 = input.texcoord1.y - input.texcoord1.x;
            }

            sum17 = direction2 * value100 + input.position0;

            uint value118 = asuint(input.texcoord3.w) >> 16u & 32768u;
            int value119 = 113 - int(asuint(input.texcoord3.w) >> 23u & 255u);
            uint4 value120 = asuint(input.texcoord3.zwww) & uint4(0x7f800000u, 0x7fffffu, 0x7fffffffu, 0x7f800000u);
            uint value121 = value119 < 24 ? value120.y + 0x800000u >> uint(value119) : 0u;
            uint value122 = 0x47ffe000u < value120.z ? 31743u : value120.z < 0x38800000u ? value121 >> 13u : value120.z
                + 0xc8000000u >> 13u;
            uint value123 = (asuint(input.texcoord3.w) >> 13u | asuint(input.texcoord3.w) >> 3u
                | asuint(input.texcoord3.w)) & 1023u;
            bool2 condition14 = value120.xw == 0x7f800000u;
            uint value124 = value118
                + ((condition14.y ? (value120.y != 0u ? value123 + 31744u : 31744u) : value122) & 32767u) << 16u;
            uint value125 = asuint(input.texcoord3.z) >> 16u & 32768u;
            int value126 = 113 - int(asuint(input.texcoord3.z) >> 23u & 255u);
            uint4 value127 = asuint(input.texcoord3.yyzz) & uint4(0x7fffffffu, 0x7f800000u, 0x7fffffu, 0x7fffffffu);
            uint value128 = (value126 < 24 ? value127.z + 0x800000u >> uint(value126) : 0u) >> 13u;
            uint2 value129 = value127.xw + 0xc8000000u >> 13u;
            bool2 condition15 = value127.xw < 0x38800000u;
            uint value131 = (asuint(input.texcoord3.z) >> 13u | asuint(input.texcoord3.z) >> 3u
                | asuint(input.texcoord3.z)) & 1023u;
            uint value133 = asuint(input.texcoord4.w) >> 16u & 32768u;
            int value134 = 113 - int(asuint(input.texcoord4.w) >> 23u & 255u);
            uint4 value135 = asuint(input.texcoord4.zwww) & uint4(0x7f800000u, 0x7fffffu, 0x7fffffffu, 0x7f800000u);
            uint value136 = value134 < 24 ? value135.y + 0x800000u >> uint(value134) : 0u;
            uint value137 = 0x47ffe000u < value135.z ? 31743u : value135.z < 0x38800000u ? value136 >> 13u : value135.z
                + 0xc8000000u >> 13u;
            uint value138 = (asuint(input.texcoord4.w) >> 13u | asuint(input.texcoord4.w) >> 3u
                | asuint(input.texcoord4.w)) & 1023u;
            bool2 condition16 = value135.xw == 0x7f800000u;
            uint value139 = value133
                + ((condition16.y ? (value135.y != 0u ? value138 + 31744u : 31744u) : value137) & 32767u) << 16u;
            uint value140 = asuint(input.texcoord4.z) >> 16u & 32768u;
            int value141 = 113 - int(asuint(input.texcoord4.z) >> 23u & 255u);
            uint4 value142 = asuint(input.texcoord4.yyzz) & uint4(0x7fffffffu, 0x7f800000u, 0x7fffffu, 0x7fffffffu);
            uint value143 = (value141 < 24 ? value142.z + 0x800000u >> uint(value141) : 0u) >> 13u;
            uint2 value144 = value142.xw + 0xc8000000u >> 13u;
            bool2 condition17 = value142.xw < 0x38800000u;
            uint value146 = (asuint(input.texcoord4.z) >> 13u | asuint(input.texcoord4.z) >> 3u
                | asuint(input.texcoord4.z)) & 1023u;
            uint value151 = asuint(input.texcoord3.y) >> 16u & 32768u;
            int value152 = 113 - int(asuint(input.texcoord3.y) >> 23u & 255u);
            uint4 value153 = asuint(input.texcoord3.xxxy) & uint4(0x7fffffu, 0x7fffffffu, 0x7f800000u, 0x7fffffu);
            uint2 value154 = value153.xw + 0x800000u;
            uint2 value130 = 0x47ffe000u < value127.xw ? 31743u : condition15
                ? uint2((value152 < 24 ? value154.y >> uint(value152) : 0u) >> 13u, value128) : value129;

            value132 = value124 + (value125
                + ((condition14.x ? (value127.z != 0u ? value131 + 31744u : 31744u) : value130.y) & 32767u));

            uint value155 = ((asuint(input.texcoord3.y) >> 13u | asuint(input.texcoord3.y) >> 3u
                | asuint(input.texcoord3.y)) & 1023u) + 31744u;
            uint value158 = asuint(input.texcoord3.x) >> 16u & 32768u;
            int value159 = 113 - int(asuint(input.texcoord3.x) >> 23u & 255u);
            uint value160 = value159 < 24 ? value154.x >> uint(value159) : 0u;
            uint value161 = 0x47ffe000u < value153.y ? 31743u : value153.y < 0x38800000u ? value160 >> 13u : value153.y
                + 0xc8000000u >> 13u;
            uint value162 = asuint(input.texcoord3.x) >> 13u;
            uint2 value156 = value153.xw != 0u
                ? uint2(((value162 | asuint(input.texcoord3.x) >> 3u | asuint(input.texcoord3.x)) & 1023u) + 31744u,
                value155) : 31744u;
            uint value157 = (value127.y == 0x7f800000u ? value156.y : value130.x) & 32767u;

            value163 = (value151 + value157 << 16u)
                + (value158 + ((value153.z == 0x7f800000u ? value156.x : value161) & 32767u));
            value164 = asuint(input.texcoord4.y) >> 16u & 32768u;

            int value165 = 113 - int(asuint(input.texcoord4.y) >> 23u & 255u);

            value166 = asuint(input.texcoord4.xxxy) & uint4(0x7fffffu, 0x7fffffffu, 0x7f800000u, 0x7fffffu);

            uint2 value167 = value166.xw + 0x800000u;
            uint2 value145 = 0x47ffe000u < value142.xw ? 31743u : condition17
                ? uint2((value165 < 24 ? value167.y >> uint(value165) : 0u) >> 13u, value143) : value144;

            value147 = value139 + (value140
                + ((condition16.x ? (value142.z != 0u ? value146 + 31744u : 31744u) : value145.y) & 32767u));

            uint value168 = ((asuint(input.texcoord4.y) >> 13u | asuint(input.texcoord4.y) >> 3u
                | asuint(input.texcoord4.y)) & 1023u) + 31744u;

            value171 = asuint(input.texcoord4.x) >> 16u & 32768u;

            int value172 = 113 - int(asuint(input.texcoord4.x) >> 23u & 255u);
            uint value173 = value172 < 24 ? value167.x >> uint(value172) : 0u;

            value174 = 0x47ffe000u < value166.y ? 31743u : value166.y < 0x38800000u ? value173 >> 13u : value166.y
                + 0xc8000000u >> 13u;

            uint value175 = asuint(input.texcoord4.x) >> 13u;

            value169 = value166.xw != 0u
                ? uint2(((value175 | asuint(input.texcoord4.x) >> 3u | asuint(input.texcoord4.x)) & 1023u) + 31744u,
                value168) : 31744u;
            value170 = (value142.y == 0x7f800000u ? value169.y : value145.x) & 32767u;

            if (ParticleTransparencyMode == 0)
            {
                vectorLength = length(sum14);

                float factor4 = saturate(vectorLength * g_lodCameraPos.w / g_visTunnelParticlesParams.workingDistance);
                uint value105 = asuint(factor4) >> 16u & 32768u;
                int value106 = 113 - int(asuint(factor4) >> 23u & 255u);
                uint3 value107 = asuint(factor4) & uint3(0x7fffffu, 0x7fffffffu, 0x7f800000u);
                uint value108 = value106 < 24 ? value107.x + 0x800000u >> uint(value106) : 0u;
                uint value109 = 0x47ffe000u < value107.y ? 31743u : value107.y < 0x38800000u ? value108 >> 13u
                    : value107.y + 0xc8000000u >> 13u;
                uint value110 = (asuint(factor4) | (asuint(factor4) >> 13u | asuint(factor4) >> 3u)) & 1023u;

                value111 = value105 + ((value107.z == 0x7f800000u ? (value107.x != 0u ? value110 + 31744u : 31744u)
                    : value109) & 32767u);

                float factor6 = saturate(input.texcoord2.y);

                value112 = asuint(factor6) >> 16u & 32768u;

                int value113 = 113 - int(asuint(factor6) >> 23u & 255u);

                value114 = asuint(factor6) & uint3(0x7fffffu, 0x7fffffffu, 0x7f800000u);

                uint value115 = value113 < 24 ? value114.x + 0x800000u >> uint(value113) : 0u;

                value116 = 0x47ffe000u < value114.y ? 31743u : value114.y < 0x38800000u ? value115 >> 13u : value114.y
                    + 0xc8000000u >> 13u;
                value117 = ((asuint(factor6) | (asuint(factor6) >> 13u | asuint(factor6) >> 3u)) & 1023u) + 31744u;
                condition13 = value114.x != 0u;
            }

            float sum16, value101;
            float2 product9, product8, product11, product12;
            float3 direction3;

            if (ParticleTransformMode == 2)
            {
                product8 = input.texcoord0.yz * sum15.y;

                float3 sum18 = sum17 - g_cameraPos.xyz;
                float dotProduct3 = dot(sum18, float3(product7, input.texcoord0.yz));
                float2 sum19 = sum18.yz - dotProduct3 * input.texcoord0.yz;

                direction3 = normalize(float3(sum19.y, sum18.x - dotProduct3 * product7, sum19.x));
                product11 = input.texcoord0.yz * direction3.xy;
                product12 = direction3.yz * input.texcoord0.yz;
            }
            else
            {
                sum16 = input.binormal0.z * input.color1.y + (input.normal0.z * input.color1.x + input.texcoord6.z);

                if (ParticleTransformMode == 1)
                {
                    product9 = sum15 * abs(input.texcoord0.x);
                    value101 = product9.x;
                }
            }

            float value102;

            if (ParticleTransformMode == 2)
            {
                value101 = (product12.y - product11.x) * sum15.x + product7 * sum15.y;
            }
            else if (ParticleTransformMode == 1)
            {
                value102 = product9.y;
            }

            float value103;

            if (ParticleTransformMode == 2)
            {
                value102 = (direction3.x * product7 - product11.y) * sum15.x + product8.x;
            }
            else if (ParticleTransformMode == 1)
            {
                value103 = sum16 * abs(input.texcoord0.x);
            }

            if (ParticleTransformMode == 2)
            {
                value103 = (product12.x - product7 * direction3.z) * sum15.x + product8.y;
            }

            float value104;

            if (ParticleTransformMode != 0)
            {
                transformed3 = mul(float4(float3(value101 + sum17.x, value102 + sum17.y, value103 + sum17.z), 1.0),
                    g_viewProjMat);
            }
            else
            {
                float ratio1 = abs(input.texcoord0.x) / g_lodCameraPos.w;
                float2 product10 = sum15 * ratio1;

                transformed4 = mul(float4(sum17, 1.0), g_viewProjMat);
                factor5 = saturate((transformed4.w - input.texcoord1.z) / (input.texcoord1.w - input.texcoord1.z));
                sum20 = transformed4.x + product10.x * g_aspect_ratio;
                sum21 = transformed4.y + product10.y;
                sum22 = transformed4.z + sum16 * ratio1 - transformed4.w * (0.0001 >= factor5 ? 1.0 : 0.0);
                value104 = transformed4.w;
            }

            float3 value176;

            if (ParticleTransformMode != 0)
            {
                value104 = transformed3.w;
            }
            else
            {
                value176 = mul(float3(sum20, sum21, sum22), (float3x3)g_invViewProjMat);
            }

            if (ParticleTransformMode != 0)
            {
                value176 = mul(transformed3.xyz, (float3x3)g_invViewProjMat);
            }

            sum26 = value104 * g_invViewProjMat[3].xyz + value176;

            if (ParticleQuality == 4)
            {
                sum23 = input.texcoord5.w + 0.0001;

                bool condition21 = 0.0 < g_asmParams.x;
                float value177;

                if (condition21)
                {
                    float3 transformed6 = mul(float4(sum26, 1.0), g_asmDistantIndexTexMat).xyz;
                    float4 asmDistantIndexTextureSample1 = tex2Dlod(g_asmDistantIndexSampler,
                        float4(transformed6.xy, 0.0, 0.0));
                    float2 sum28 = floor(abs(asmDistantIndexTextureSample1.w)) * g_asmParams.xy * transformed6.xy
                        + asmDistantIndexTextureSample1.xy;
                    float sum29 = transformed6.z + asmDistantIndexTextureSample1.z;
                    float4 factor9 = saturate(g_asmParams.xyxy * float4(-0.6, -0.6, 0.6, 0.0) + sum28.xyxy);
                    float asmDepthAtlasTextureSample2 = g_asmDepthAtlasTexture.SampleCmpLevelZero(SS_ASMDEPTHATLASSAMPLERLINEAR_shared, factor9.xy, sum29);
                    float asmDepthAtlasTextureSample3 = g_asmDepthAtlasTexture.SampleCmpLevelZero(SS_ASMDEPTHATLASSAMPLERLINEAR_shared, factor9.zw, sum29);

                    value177 = (g_asmDepthAtlasTexture.SampleCmpLevelZero(SS_ASMDEPTHATLASSAMPLERLINEAR_shared,
                        saturate(g_asmParams.xy * float2(0.0, 0.6) + sum28), sum29)
                        + (asmDepthAtlasTextureSample2 + asmDepthAtlasTextureSample3)) * 0.33333334;
                }
                else
                {
                    value177 = 0.0;
                }

                value178 = condition21 ? value177 : 1.0;
            }
        }

        if (ParticleQuality != 5)
        {
            if (g_volumetricFogParams.fogEnabled != 0u)
            {
                if (OffscreenMode == 1 || ParticleTransparencyMode == 1)
                {
                    vectorLength = length(sum14);
                }

                float3 transformed5 = mul(float4(input.position0, 1.0), g_jitteredViewProjMat).xyw;
                float2 factor8 = saturate(transformed5.xy / transformed5.z * float2(0.5, -0.5) + 0.5);
                float value150 = float(g_volumetricFogParams.fogTextureDepth);
                float sum25 = value150 * (vectorLength / g_volumetricFogParams.fogDistance)
                    / g_volumetricFogParams.curveCConst + 1.0;
                float4 volumetricFogTextureSample = g_volumetricFogTexture.SampleLevel(SS_FILTER_LINEAR_ADDRESS_CLAMP_shared, float3(factor8, saturate(log2(sum25) * g_volumetricFogParams.curvePConst * 1.0000002 / value150)), 0.0);

                product18 = product18 * volumetricFogTextureSample.w + volumetricFogTextureSample.xyz;
                sum24 *= volumetricFogTextureSample.w;
            }

            if (OffscreenMode != 1 && (ParticleQuality == 3 || ParticleQuality == 4) && ShGridQuality != 3)
            {
                sum27 = sum26.xz * g_shGridSize.zw - g_shGridSize.xy;

                float4 shGrid3DSample1 = g_shGrid3D.SampleLevel(g_SH3DSml_shared, float3(sum27, product13.w), 0.0);
                bool2 condition19 = sum27 < 0.0;
                bool condition22 = condition19.y || condition19.x;
                bool2 condition20 = 1.0 < sum27;

                blended2 = lerp(saturate((sum26.y - shGrid3DSample1.w) * g_shGridFade), 1.0, condition22
                    || condition20.y || condition20.x ? 1.0 : 0.0);
            }

            if (OffscreenMode != 1 && (ParticleQuality == 2 || ParticleQuality == 3 || ParticleQuality == 4))
            {
                direction4 = normalize(sum26 - (g_cameraDir * (abs(input.texcoord0.x) * input.texcoord4.x) + sum17));

                if (ParticleQuality == 4)
                {
                    dotProduct4 = dot(direction4, -g_cameraDir);
                }
            }
        }

        if (OffscreenMode != 1 && ParticleTransformMode == 0)
        {
            output.sv_position0 = float4(sum20, sum21, sum22, transformed4.w);
        }
        else if (OffscreenMode != 1)
        {
            output.sv_position0 = transformed3;
        }
    }

    if (OffscreenMode == 1)
    {
        output.sv_position0 = float4(sum6, sum7, sum8, value74);
        output.texcoord0 = value75;
    }
    else
    {
        output.texcoord0 = input.tangent0.xyxy * input.color1.xyxy + input.texcoord7;

        if (ParticleQuality == 5)
        {
            output.texcoord1 = 0.0;
        }
    }

    if (ParticleQuality != 5)
    {
        output.texcoord1 = float4(condition18 ? product18 * g_localFogForwardParams.w + g_localFogForwardParams.xyz
            : product18, condition18 ? sum24 * g_localFogForwardParams.w : sum24);
    }
    else if (OffscreenMode == 1)
    {
        output.texcoord1 = float4(value76, value77);
    }

    if (OffscreenMode == 1)
    {
        output.color0.xyz = value78;
    }
    else
    {
        output.color0.xyz = input.color0.xyz;

        if (ParticleTransformMode == 0)
        {
            output.color0.w = factor5 * input.color0.w;
        }
        else
        {
            output.color0.w = input.color0.w;
        }
    }

    if (OffscreenMode == 1)
    {
        output.color0.w = value79;
        output.texcoord2 = value80;
    }
    else
    {
        output.texcoord2 = input.texcoord1.xzw;

        if (ParticleTransparencyMode == 0)
        {
            output.texcoord3.y = asfloat((value112
                + ((value114.z == 0x7f800000u ? (condition13 ? value117 : 31744u) : value116) & 32767u) << 16u)
                + value111);
        }
    }

    if (OffscreenMode == 1)
    {
        output.texcoord3.y = value82;
    }
    else
    {
        if (ParticleTransparencyMode == 1)
        {
            output.texcoord3.y = input.texcoord2.y;
        }

        output.texcoord3.xzw = float3(input.texcoord2.x, saturate(input.texcoord2.z), input.texcoord2.w);
    }

    if (OffscreenMode == 1)
    {
        output.texcoord3.xzw = float3(value81.x, value83, value81.y);
    }
    else if (ParticleQuality == 5 || ParticleQuality == 0 || ParticleQuality == 1)
    {
        output.texcoord4.y = 1.0;
    }
    else
    {
        output.texcoord4.y = direction4.y;
    }

    if (OffscreenMode == 1)
    {
        if (ParticleQuality == 5 || ParticleQuality == 0 || ParticleQuality == 1)
        {
            output.texcoord4.y = value86;
        }
        else
        {
            output.texcoord4.y = value85;
        }

        if (ParticleQuality >= 2)
        {
            output.texcoord4.xz = float2(value84, value87);
        }
    }
    else if (ParticleQuality == 5 || ParticleQuality == 0 || ParticleQuality == 1)
    {
        output.texcoord4.xz = 0.0;
    }
    else
    {
        output.texcoord4.xz = direction4.xz;
    }

    if (OffscreenMode == 1)
    {
        if (ParticleQuality <= 1)
        {
            output.texcoord4.xz = value76.xy;
        }

        output.texcoord4.w = value88;
    }
    else
    {
        if (ParticleTransformMode == 0)
        {
            output.texcoord4.w = transformed4.w;
        }
        else
        {
            output.texcoord4.w = transformed3.w;
        }

        if (ParticleQuality != 4)
        {
            output.texcoord5 = 0.0;
        }
        else
        {
            output.texcoord5 = g_cameraDir * (dotProduct4 * 2.0) + direction4;
        }
    }

    if (OffscreenMode == 1)
    {
        if (ParticleQuality >= 4)
        {
            output.texcoord5 = value89;
        }
        else if (ParticleQuality <= 1)
        {
            output.texcoord5 = float3(value76.z, value77, value84);
        }
        else
        {
            output.texcoord5 = value76;
        }

        output.texcoord6 = uint4(value90, value91, value92, value93);
    }
    else
    {
        output.texcoord6 = uint4(value163, value132, (value164 + value170 << 16u)
            + (value171 + ((value166.z == 0x7f800000u ? value169.x : value174) & 32767u)), value147);
        output.texcoord8.xyz = sum26;
    }

    if (OffscreenMode == 1)
    {
        output.texcoord8.xyz = sum9;
    }
    else if (ParticleQuality != 4)
    {
        output.texcoord8.w = 1.0;
    }
    else
    {
        output.texcoord8.w = value178;
    }

    if (OffscreenMode == 1)
    {
        if (ParticleQuality == 5 || ParticleQuality == 0 || ParticleQuality == 1 || ParticleQuality == 4)
        {
            output.texcoord8.w = value21;
        }
        else
        {
            output.texcoord8.w = value86;
        }

        output.texcoord9.y = value95;
    }
    else
    {
        if (ParticleQuality != 4)
        {
            output.texcoord9.y = input.texcoord5.y;
        }
        else
        {
            output.texcoord9.y = pow(saturate(dot(normalize(sum26 - g_cameraPos.xyz), -g_sunLight.m_dir)), sum23)
                * value178 * input.texcoord5.y;
        }

        output.texcoord9.xzw = input.texcoord5.xzw;
    }

    if (OffscreenMode == 1)
    {
        output.texcoord9.xzw = value94;
        output.normal0 = value96;
    }
    else
    {
        if (ParticleQuality == 5 || ParticleQuality == 0 || ParticleQuality == 1 || ParticleQuality == 2
            || ShGridQuality == 3)
        {
            output.normal0 = g_sh9[0];
        }
        else
        {
            output.normal0 = lerp(g_shGrid3D.SampleLevel(g_SH3DSml_shared, float3(sum27, product13.x), 0.0), g_sh9[0],
                blended2);
            output.binormal0 = lerp(g_shGrid3D.SampleLevel(g_SH3DSml_shared, float3(sum27, product13.y), 0.0),
                g_sh9[1], blended2);
        }

        if (ParticleQuality == 5 || ParticleQuality == 0 || ParticleQuality == 1 || ParticleQuality == 2
            || ShGridQuality == 3)
        {
            output.binormal0 = g_sh9[1];
        }
    }

    if (OffscreenMode == 1)
    {
        output.binormal0 = value97;
        output.tangent0 = value98;
    }
    else if (ParticleQuality == 5 || ParticleQuality == 0 || ParticleQuality == 1 || ParticleQuality == 2
        || ShGridQuality == 3)
    {
        output.tangent0 = g_sh9[2];
    }
    else
    {
        output.tangent0 = lerp(g_shGrid3D.SampleLevel(g_SH3DSml_shared, float3(sum27, product13.z), 0.0), g_sh9[2],
            blended2);
    }

    return output;
}

PS_OUTPUT fxo_entry11(VS_OUTPUT input, uniform bool EnableClusteredShading, uniform int OffscreenMode,
    uniform int ParticleQuality, uniform int ParticleTransformMode, uniform int ParticleTransparencyMode)
{
    PS_OUTPUT output;
    float4 diffuseMapSample = tex2D(ColorSampler, input.texcoord0.xy);
    float2 value3 = f16tof32(input.texcoord6.xy);
    float3 value5 = f16tof32(input.texcoord6.xyw >> 16u);
    float product6 = value3.y * input.texcoord8.w;
    float product9 = value5.x * input.texcoord8.w;
    float3 product10 = g_HDRParams.y * g_sunLight.m_color.xyz;
    float3 product23;
    float4 diffuseMapXyzw;

    if (ParticleQuality == 3 || ParticleQuality == 4)
    {
        diffuseMapXyzw = lerp(diffuseMapSample, tex2D(ColorSampler, input.texcoord0.zw), input.texcoord3.z);

        if (ParticleQuality == 4)
        {
            float dotProduct2 = dot(normalize(input.texcoord5), -g_sunLight.m_dir);

            product23 = pow(saturate(dotProduct2), input.texcoord9.z + 0.0001)
                * saturate(input.texcoord9.x - diffuseMapXyzw.w) * input.texcoord9.y * product10;
        }
    }

    float value4, product5, dotProduct, product8;
    float3 direction;

    if (EnableClusteredShading || ParticleQuality == 2 || ParticleQuality == 3 || ParticleQuality == 4)
    {
        direction = normalize(input.texcoord4.xyz);

        if (ParticleQuality == 2 || ParticleQuality == 3 || ParticleQuality == 4)
        {
            value4 = f16tof32(input.texcoord6.w);
            product5 = f16tof32(input.texcoord6.z >> 16u) * input.texcoord8.w;
            dotProduct = dot(direction, -g_sunLight.m_dir);
            product8 = dotProduct * -1.0;
        }
    }

    if (ParticleQuality == 5 || ParticleQuality == 0 || ParticleQuality == 1 || ParticleQuality == 2)
    {
        diffuseMapXyzw = diffuseMapSample;
    }

    float4 product = diffuseMapXyzw * input.color0;
    float3 product7 = product.xyz * product.xyz * (0.5 < value5.z ? g_envLumMultipliers.y : 1.0);
    float value6;

    if (ParticleQuality == 5 || ParticleQuality == 0 || ParticleQuality == 1)
    {
        value6 = product9 + product6;
    }
    else
    {
        value6 = saturate(dotProduct) * product5
            + (product9 * (1.0 - pow(saturate(product8), value4 + 0.0001)) + product6);
    }

    float value7;

    if (ParticleQuality == 5 || ParticleQuality == 0 || ParticleQuality == 1)
    {
        value7 = input.normal0.x;
    }
    else
    {
        value7 = dot(input.normal0, float4(1.0, direction.yzx));
    }

    float value8;

    if (ParticleQuality == 5 || ParticleQuality == 0 || ParticleQuality == 1)
    {
        value8 = input.binormal0.x;
    }
    else
    {
        value8 = dot(input.binormal0, float4(1.0, direction.yzx));
    }

    float value9;

    if (ParticleQuality == 5 || ParticleQuality == 0 || ParticleQuality == 1)
    {
        value9 = input.tangent0.x;
    }
    else
    {
        value9 = dot(input.tangent0, float4(1.0, direction.yzx));
    }

    float3 product11 = value6 * product10;
    float sum1 = value5.y + (product11.x + value3.x * max(value7, 0.0001));
    float sum2 = value5.y + (product11.y + value3.x * max(value8, 0.0001));
    float sum3 = value5.y + (product11.z + value3.x * max(value9, 0.0001));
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
    else if (OffscreenMode != 1 || ParticleTransparencyMode == 0)
    {
        product2 = product.w;
    }

    float product4;
    float2 product3;

    if (ParticleTransparencyMode == 0)
    {
        float value1 = f16tof32(asuint(input.texcoord3.y) & 65535u);
        float value2 = f16tof32(asuint(input.texcoord3.y) >> 16u);

        product3 = input.sv_position0.xy * g_screen.zw;

        float2 ratio = (product3 / g_DRRParams.xy - 0.5)
            / (pow(1.0 - value1, g_visTunnelParticlesParams.opacityPower) * g_visTunnelParticlesParams.nearConeRadius
            + g_visTunnelParticlesParams.farConeRadius);
        float4 visTunnelParticlesTexSample = tex2D(g_visTunnelParticlesSampler,
            float2(min(g_screen.w * g_screen.x, g_visTunnelParticlesParams.maxAspectRatio) * ratio.x + 0.5, ratio.y
            + 0.5));

        product4 = product2 * max(saturate(value1),
            max(max(value2, g_visTunnelParticlesParams.minimumFade),
            min(pow(visTunnelParticlesTexSample.w, g_visTunnelParticlesParams.screenSpaceFactor), 1.0)));

        if (product4 < 0.0001)
        {
            discard;
        }

        if (OffscreenMode == 1)
        {
            if (0.5 < tex2Dlod(g_particlesScalerRTSampler, float4(float2(0.5, 0.5), 0.0, 0.0)).x)
            {
                if (-1 != 0)
                {
                    discard;
                }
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
    else if (product2 < input.texcoord3.y)
    {
        discard;
    }

    if (ParticleTransparencyMode == 0)
    {
        if (ParticleQuality == 1 || ParticleQuality == 2 || ParticleQuality == 3 || ParticleQuality == 4)
        {
            float sum = input.texcoord2.x * 2.0;
            float value30;

            if (ParticleQuality == 1)
            {
                value30 = input.texcoord4.w;
            }
            else
            {
                value30 = (1.0 - diffuseMapXyzw.w) * input.texcoord2.x + input.texcoord4.w;
            }

            product4 *= saturate(rcp(sum)
                * (abs(tex2Dlod(g_hierarchicalZMapSampler, float4(product3, 0.0, OffscreenMode != 1 ? 0.0 : 1.0)).x)
                * g_farNearPlane.x - value30));
        }

        product2 = saturate(product4 * input.texcoord3.x);
    }

    if (EnableClusteredShading)
    {
        float3 transformed = mul(float4(input.texcoord8.xyz, 1.0), g_jitteredViewProjMat).xyw;
        float2 sum4 = transformed.xy / transformed.z * float2(0.5, -0.5) + 0.5;
        float sum5 = g_clusterShadingParams.z * 0.06 + 1.0;
        float product12 = rcp(log2(sum5) * 0.6931472) * log2(input.texcoord4.w * 0.06 + 1.0) * 0.6931472;
        uint4 localLightsFrustumSample = g_localLightsFrustum.Load(int4(int2(sum4 * g_clusterShadingParams.xy),
            int(uint(saturate(product12) * 16.0)), 0));
        uint value10 = localLightsFrustumSample.x & 0x3ffffu;
        uint value11 = localLightsFrustumSample.x >> 18u & 127u;
        uint value12 = localLightsFrustumSample.x >> 25u;
        float3 value13 = 0.0;

        [loop]
        for (uint index = 0u; index < value11; index++)
        {
            uint lightIndexList = g_lightIndexList[value10 + index];
            float3 sum6 = g_globalOmniLights[lightIndexList].position.xyz - input.texcoord8.xyz;
            float dotProduct1 = dot(sum6.yxz, sum6.yxz);
            float vectorLength = length(sum6.yxz);
            float3 direction1 = normalize(sum6.yxz);
            float colour = g_globalOmniLights[lightIndexList].colour.w;
            float position = g_globalOmniLights[lightIndexList].position.w;
            float factor1 = saturate(vectorLength < 0.6666667 * colour ? 1.0 / dotProduct1 : position * vectorLength
                - position * colour);
            float lightmaskParams = g_globalOmniLights[lightIndexList].lightmaskParams.x;
            uint value14 = asuint(lightmaskParams) >> 16u;
            uint value15 = 65535u & asuint(lightmaskParams);

            if (value14 != 65535u)
            {
                float sum7 = 1.5707963 - abs(direction1.x) * 0.156583;
                float value16 = sqrt(1.0 - abs(direction1.x));
                bool2 condition = 0.0 < direction1.xz;
                float value17 = condition.x ? value16 * sum7 : 3.1415925 - sum7 * value16;
                bool condition1 = abs(direction1.z) < abs(direction1.y);
                float2 product13 = direction1.yz * rcp(direction1.zy);
                float value18 = condition1 ? product13.y : product13.x;
                float sum8 = 1.0584 - abs(value18) * 0.273;
                float2 value19 = condition.y ? float2(3.1415925, 1.5707963) : float2(-3.1415925, -1.5707963);
                float sum9 = value18 * sum8 + (direction1.y < 0.0 ? value19.x : 0.0);
                float sum10 = value19.y - value18 * sum8;

                factor1 *= g_lightMaskTexture2DArray.SampleLevel(SS_FILTER_LINEAR_ADDRESS_CLAMP_shared,
                    float3(value17 * 0.3183099, (condition1 ? sum9 : sum10) * 0.15915495 + 0.5, float(value14)), 0.0).x;
            }

            if (value15 != 65535u)
            {
                bool4 condition2 = abs(sum6.xxyy) >= abs(sum6.yzxz);
                float3 ratio1 = rcp(abs(sum6));
                bool2 condition3 = condition2.yw && condition2.xz;
                float4 product14 = sum6.zyxz * ratio1.xxyy;
                float2 sum11 = (condition3.x ? product14.xy : condition3.y ? product14.zw : sum6.xy * ratio1.z) * 0.5
                    + 0.5;
                float lightmaskParams1 = g_globalOmniLights[lightIndexList].lightmaskParams.y;
                float value20 = float(65535u & asuint(lightmaskParams1));
                float product15 = sum11.x * float(asuint(lightmaskParams1) >> 16u);
                float2 lightmaskParams2 = g_globalOmniLights[lightIndexList].lightmaskParams.zw;

                factor1 *= g_lightMaskTexture2DArray.SampleLevel(SS_FILTER_LINEAR_ADDRESS_WRAP_shared,
                    float3(product15 * 0.01 + lightmaskParams2.x, sum11.y * value20 * 0.01 + lightmaskParams2.y,
                    float(value15)), 0.0).x;
            }

            value13 += factor1 * max(dot(direction, direction1.yxz), 0.0)
                * g_globalOmniLights[lightIndexList].colour.xyz;
        }

        uint value21 = value10 + value11;
        uint index1 = 0u;

        [loop]
        while (index1 < value12)
        {
            uint lightIndexList1 = g_lightIndexList[value21 + index1];
            float3 sum12 = g_globalSpotLights[lightIndexList1].position.xyz - input.texcoord8.xyz;
            float vectorLength1 = length(sum12);
            float3 direction2 = normalize(sum12);
            float3 orientation = g_globalSpotLights[lightIndexList1].orientation.xyz;
            float2 product16 = 0.0 * orientation.yz;
            float2 product17 = orientation.xz * 0.0;
            float orientation1 = g_globalSpotLights[lightIndexList1].orientation.w;
            float product18 = orientation1 * 0.0;
            float sum13 = product18 + (product17.y - orientation.x);
            float sum14 = orientation1 + (product17.x - product16.x);
            float sum15 = product18 + (orientation.y - product16.y);
            float sum16 = (orientation.y * sum14 - sum13 * orientation.z) * 2.0 + 0.0;
            float sum17 = (orientation.z * sum15 - sum14 * orientation.x) * 2.0 + 0.0;
            float sum18 = (orientation.x * sum13 - sum15 * orientation.y) * 2.0 + 1.0;
            float attenuation = g_globalSpotLights[lightIndexList1].attenuation.y;
            float attenuation1 = g_globalSpotLights[lightIndexList1].attenuation.x;
            float value22 = vectorLength1 < 0.6666667 * attenuation ? 1.0 / dot(sum12, sum12) : attenuation1
                * vectorLength1 - attenuation * attenuation1;
            float attenuation2 = g_globalSpotLights[lightIndexList1].attenuation.z;
            float product19 = saturate(value22)
                * saturate((dot(float3(-sum16, -sum17, -sum18), direction2) - attenuation2) / (1.0 - attenuation2));
            float lightmaskParams3 = g_globalSpotLights[lightIndexList1].lightmaskParams.x;
            uint value23 = asuint(lightmaskParams3) >> 16u;
            uint value24 = 65535u & asuint(lightmaskParams3);

            if (value23 != 65535u)
            {
                float3 sum19 = orientation1 * sum12 + (-orientation.yzx * sum12.zxy - sum12.yzx * -orientation.zxy);
                float3 direction3 = normalize((-orientation * sum19.yzx - sum19 * -orientation.yzx) * 2.0 + sum12.zxy);
                float sum20 = 1.5707963 - abs(direction3.x) * 0.156583;
                float value25 = sqrt(1.0 - abs(direction3.x));
                bool2 condition4 = 0.0 < direction3.xy;
                float value26 = condition4.x ? value25 * sum20 : 3.1415925 - sum20 * value25;
                bool condition5 = abs(direction3.y) < abs(direction3.z);
                float2 product20 = direction3.yz * rcp(direction3.zy);
                float value27 = condition5 ? product20.x : product20.y;
                float sum21 = 1.0584 - abs(value27) * 0.273;
                float2 value28 = condition4.y ? float2(3.1415925, 1.5707963) : float2(-3.1415925, -1.5707963);
                float sum22 = value27 * sum21 + (direction3.z < 0.0 ? value28.x : 0.0);
                float sum23 = value28.y - value27 * sum21;

                product19 *= g_lightMaskTexture2DArray.SampleLevel(SS_FILTER_LINEAR_ADDRESS_CLAMP_shared,
                    float3(1.0 - value26 * 0.3183099, (condition5 ? sum22 : sum23) * 0.15915495 + 0.5, float(value23)),
                    0.0).x;
            }

            if (value24 != 65535u)
            {
                float product21 = 1.1 * g_globalSpotLights[lightIndexList1].attenuation.w;
                float3 sum24 = orientation1 * sum12 + (-orientation.yzx * sum12.zxy - sum12.yzx * -orientation.zxy);
                float3 sum25 = (-orientation * sum24.yzx - sum24 * -orientation.yzx) * 2.0 + sum12.zxy;
                float2 sum26 = 0.5 - rcp(rcp(attenuation) * sum25.x) * (rcp(product21) * sum25.yz) * 0.5;
                float lightmaskParams4 = g_globalSpotLights[lightIndexList1].lightmaskParams.y;
                float value29 = float(65535u & asuint(lightmaskParams4));
                float product22 = sum26.x * float(asuint(lightmaskParams4) >> 16u);
                float2 lightmaskParams5 = g_globalSpotLights[lightIndexList1].lightmaskParams.zw;

                product19 *= g_lightMaskTexture2DArray.SampleLevel(SS_FILTER_LINEAR_ADDRESS_WRAP_shared,
                    float3(product22 * 0.01 + lightmaskParams5.x, sum26.y * value29 * 0.01 + lightmaskParams5.y,
                    float(value24)), 0.0).x;
            }

            index1 += 1u;
            value13 += product19 * max(dot(direction, direction2), 0.0)
                * g_globalSpotLights[lightIndexList1].colour.xyz;
        }

        sum1 += value13.x;
        sum2 += value13.y;
        sum3 += value13.z;
    }

    if (ParticleQuality == 4)
    {
        sum1 += product23.x;
        sum2 += product23.y;
        sum3 += product23.z;
    }

    if (ParticleTransparencyMode == 0)
    {
        product7 *= product4;
    }

    float product24 = product7.x * sum1;
    float product25 = product7.y * sum2;
    float product26 = product7.z * sum3;

    if (OffscreenMode != 1)
    {
        product2 = floor(product2 * 250.0) * 0.004;
    }

    float3 value31;

    if (ParticleQuality != 5 && ParticleTransparencyMode == 0)
    {
        value31 = product2 * input.texcoord1.xyz;
    }
    else if (ParticleQuality != 5)
    {
        value31 = input.texcoord1.xyz;
    }

    if (ParticleQuality != 5)
    {
        output.sv_target0.xyz = float3(product24 * input.texcoord1.w + value31.x, product25 * input.texcoord1.w
            + value31.y, product26 * input.texcoord1.w + value31.z);
    }
    else
    {
        output.sv_target0.xyz = float3(product24, product25, product26);
    }

    if (OffscreenMode != 1 || ParticleTransformMode != 0 || ParticleTransparencyMode == 0)
    {
        output.sv_target0.w = product2;
    }
    else
    {
        output.sv_target0.w = product.w;
    }

    if (OffscreenMode != 1 || ParticleTransformMode != 0 || ParticleTransparencyMode == 0)
    {
        output.sv_target1 = product2;
    }
    else
    {
        output.sv_target1 = product.w;
    }

    return output;
}

PS_OUTPUT fxo_entry12(PS_INPUT input, uniform bool EnableClusteredShading, uniform int OffscreenMode,
    uniform int ParticleTransformMode, uniform int ParticleTransparencyMode)
{
    PS_OUTPUT output;
    float4 blended = lerp(tex2D(ColorSampler, input.texcoord0.xy), tex2D(ColorSampler, input.texcoord0.zw),
        input.texcoord3.z);
    float4 product = blended * input.color0;
    float3 product5 = (0.5 < input.texcoord2.w ? g_envLumMultipliers.y : 1.0) * (product.xyz * product.xyz);
    float power = pow(saturate(dot(normalize(input.texcoord5), -g_sunLight.m_dir)), input.texcoord6.z + 0.0001);
    float sum2 = input.texcoord6.x - blended.w;
    float value;

    if (ParticleTransformMode == 1)
    {
        value = product.w;
    }
    else if (ParticleTransformMode == 2)
    {
        value = saturate((input.texcoord4.w - input.texcoord2.y) / (input.texcoord2.z - input.texcoord2.y)) * product.w;
    }

    float product2;

    if (ParticleTransformMode != 0)
    {
        float product1 = ddx(input.texcoord4.w) * g_screen.x;
        float gradientY = ddy(input.texcoord4.w);
        float factor = saturate(1.0 / input.texcoord3.w
            * (length(float3(product1, gradientY * g_screen.y, 0.00001)) / input.texcoord4.w - input.texcoord3.w));

        product2 = (1.0 - (3.0 - factor * 2.0) * (factor * factor)) * value;
    }
    else if (OffscreenMode != 1 || ParticleTransparencyMode == 0)
    {
        product2 = product.w;
    }

    float product6;

    if (ParticleTransparencyMode == 0)
    {
        float value1 = f16tof32(asuint(input.texcoord3.y) & 65535u);
        float value2 = f16tof32(asuint(input.texcoord3.y) >> 16u);
        float2 product3 = input.sv_position0.xy * g_screen.zw;
        float2 ratio = (product3 / g_DRRParams.xy - 0.5)
            / (pow(1.0 - value1, g_visTunnelParticlesParams.opacityPower) * g_visTunnelParticlesParams.nearConeRadius
            + g_visTunnelParticlesParams.farConeRadius);
        float4 visTunnelParticlesTexSample = tex2D(g_visTunnelParticlesSampler,
            float2(min(g_screen.w * g_screen.x, g_visTunnelParticlesParams.maxAspectRatio) * ratio.x + 0.5, ratio.y
            + 0.5));
        float product4 = max(saturate(value1),
            max(max(value2, g_visTunnelParticlesParams.minimumFade),
            min(pow(visTunnelParticlesTexSample.w, g_visTunnelParticlesParams.screenSpaceFactor), 1.0))) * product2;

        if (product4 < 0.0001)
        {
            discard;
        }

        float sum = (1.0 - blended.w) * input.texcoord2.x + input.texcoord4.w;
        float sum1 = input.texcoord2.x * 2.0;

        product6 = saturate(rcp(sum1)
            * (abs(tex2Dlod(g_hierarchicalZMapSampler, float4(product3, 0.0, OffscreenMode != 1 ? 0.0 : 1.0)).x)
            * g_farNearPlane.x - sum)) * product4;
        product2 = saturate(product6 * input.texcoord3.x);

        if (OffscreenMode == 1)
        {
            if (0.5 < tex2Dlod(g_particlesScalerRTSampler, float4(float2(0.5, 0.5), 0.0, 0.0)).x)
            {
                if (-1 != 0)
                {
                    discard;
                }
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
    else if (product2 < input.texcoord3.y)
    {
        discard;
    }

    if (ParticleTransparencyMode == 0)
    {
        product5 *= product6;
    }

    if (OffscreenMode != 1)
    {
        product2 = floor(product2 * 250.0) * 0.004;
    }

    float3 value3;

    if (ParticleTransparencyMode == 0)
    {
        value3 = product2 * input.texcoord1.xyz;
    }
    else
    {
        value3 = input.texcoord1.xyz;
    }

    output.sv_target0.xyz = (power * saturate(sum2) * input.texcoord6.y * (g_HDRParams.y * g_sunLight.m_color.xyz)
        + input.texcoord7) * product5 * input.texcoord1.w + value3;

    if (OffscreenMode != 1 || ParticleTransformMode != 0 || ParticleTransparencyMode == 0)
    {
        output.sv_target0.w = product2;
    }
    else
    {
        output.sv_target0.w = product.w;
    }

    if (OffscreenMode != 1 || ParticleTransformMode != 0 || ParticleTransparencyMode == 0)
    {
        output.sv_target1 = product2;
    }
    else
    {
        output.sv_target1 = product.w;
    }

    return output;
}

[domain("tri")]
fxo_tess_output_11 fxo_entry13(fxo_tess_patch_11 patchConstants, float3 domainLocation : SV_DomainLocation,
    const OutputPatch<fxo_tess_input_11, 3> vertices, uniform int CloudsShadowMode,
    uniform bool EnableClusteredShading, uniform int OffscreenMode, uniform int ParticleTransformMode,
    uniform int ParticleTransparencyMode, uniform int ShGridQuality)
{
    fxo_tess_output_11 output;
    float3 sum16 = vertices[0].field0 - g_cameraPos.xyz;
    float dotProduct2 = dot(sum16, sum16);
    float3 direction2 = normalize(sum16);
    float4 factor4 = saturate((vertices[0].field0.xzxz - g_fogParams.m_innerBB) * g_fogParams.m_outerBB);
    float2 value39 = max(factor4.yw, factor4.xz);
    float value40 = 0.0 != g_fogParams.m_colorEdgeFog.w
        ? saturate((g_fogParams.m_scatterStartEnabled.z - vertices[0].field0.y * 0.001)
        * g_fogParams.m_scatterStartEnabled.w) * max(value39.y, value39.x) : 0.0;
    float product20 = (0.001 < abs(sum16.y) ? sum16.y : 0.001) * g_fogParams.m_densityHeightFalloffDistance.y;
    float ratio2 = (1.0 - exp2(-product20)) * g_fogParamsView.x / product20;
    float product21 = dotProduct2 * rsqrt(dotProduct2);
    float3 product22 = pow(saturate(dot(direction2, -g_sunLight.m_dir)),
        max(g_fogParams.m_scatterColorSunExp.w, 0.0001)) * g_fogParams.m_scatterColorSunExp.xyz;
    float product23 = max(product21 - g_fogParams.m_scatterStartEnabled.x, 0.0) * ratio2;
    float blended2 = lerp(1.0
        - min(exp2(-(ratio2 * max(product21 - g_fogParams.m_densityHeightFalloffDistance.z, 0.0))), 1.0), 1.0, value40);
    float3 product24 = (g_fogParams.m_colorEdgeFog.xyz * blended2
        + lerp(1.0 - min(exp2(-product23), 1.0), 1.0, value40) * product22) * g_fogParams.m_scatterStartEnabled.y;
    float sum27 = 1.0 - blended2 * g_fogParams.m_scatterStartEnabled.y;
    bool condition10 = 0.0 != g_localFogForwardEnable.x;
    float3 product32 = g_HDRParams.y * g_sunLight.m_color.xyz;
    float value16, value23, value26, value11, sum30, sum7, sum8, value19, value22, sum6, sum31, sum32;
    float2 value44, value21;
    float3 direction1, value18, value20, value24, sum9, direction5, transformed7, value25;
    float4 value17;

    if (OffscreenMode == 1)
    {
        float value7;
        float4 value12, value13, value14;
        uint2 value10, value15;

        if (!(0.5 < tex2Dlod(g_particlesScalerRTSampler, float4(float2(0.5, 0.5), 0.0, 0.0)).x))
        {
            float2 sum = domainLocation.z * vertices[2].field8.xy
                + (domainLocation.x * vertices[0].field8.xy + domainLocation.y * vertices[1].field8.xy);
            float3 sum2 = vertices[0].field0 - g_cameraPos.xyz;
            float3 sum3 = normalize(sum2) * (vertices[0].field2.y - vertices[0].field2.x) + vertices[0].field0;
            bool condition1 = 0.0 < g_asmParams.x;
            float sum12 = 0.0001 + vertices[0].field7.w;
            uint4 value8 = f32tof16(vertices[0].field5);
            uint4 value9 = f32tof16(vertices[0].field6);
            float sum1;
            float2 product5;

            if (ParticleTransformMode != 2)
            {
                sum1 = domainLocation.z * vertices[2].field8.z
                    + (domainLocation.x * vertices[0].field8.z + domainLocation.y * vertices[1].field8.z);

                if (ParticleTransformMode == 1)
                {
                    product5 = sum * abs(vertices[0].field1.x);
                }
            }

            float product;

            if (ParticleTransparencyMode == 0)
            {
                product = length(sum2) * g_lodCameraPos.w;
            }

            float product1, value1;
            float2 product2, product3, product4;
            float3 direction;

            if (ParticleTransformMode == 2)
            {
                bool condition = vertices[0].field1.x < 0.0;
                int value = 0.0 < vertices[0].field1.x ? 1 : 0;

                product1 = float(value + (condition ? -1 : 0))
                    * sqrt(1.0 - min(dot(vertices[0].field1.yz, vertices[0].field1.yz), 1.0));

                float3 sum4 = sum3 - g_cameraPos.xyz;
                float dotProduct = dot(sum4, float3(product1, vertices[0].field1.yz));
                float2 sum5 = sum4.yz - dotProduct * vertices[0].field1.yz;

                direction = normalize(float3(sum5.y, sum4.x - dotProduct * product1, sum5.x));
                product2 = vertices[0].field1.yz * direction.xy;
                product3 = direction.yz * vertices[0].field1.yz;
                product4 = sum.y * vertices[0].field1.yz;
            }
            else if (ParticleTransformMode == 1)
            {
                value1 = product5.x;
            }

            float value2;

            if (ParticleTransformMode == 2)
            {
                value1 = (product3.y - product2.x) * sum.x + sum.y * product1;
            }
            else if (ParticleTransformMode == 1)
            {
                value2 = product5.y;
            }

            float value3;

            if (ParticleTransformMode == 2)
            {
                value2 = (direction.x * product1 - product2.y) * sum.x + product4.x;
            }
            else if (ParticleTransformMode == 1)
            {
                value3 = sum1 * abs(vertices[0].field1.x);
            }

            if (ParticleTransformMode == 2)
            {
                value3 = (product3.x - product1 * direction.z) * sum.x + product4.y;
            }

            float value4, factor;
            float4 transformed, transformed1;

            if (ParticleTransformMode != 0)
            {
                transformed = mul(float4(float3(value1 + sum3.x, value2 + sum3.y, value3 + sum3.z), 1.0),
                    g_viewProjMat);
            }
            else
            {
                float ratio = abs(vertices[0].field1.x) / g_lodCameraPos.w;
                float2 product6 = ratio * sum;

                transformed1 = mul(float4(sum3, 1.0), g_viewProjMat);
                sum6 = product6.x * g_aspect_ratio + transformed1.x;
                sum7 = product6.y + transformed1.y;
                factor = saturate((transformed1.w - vertices[0].field2.z)
                    / (vertices[0].field2.w - vertices[0].field2.z));
                sum8 = ratio * sum1 + transformed1.z - transformed1.w * (0.0001 >= factor ? 1.0 : 0.0);
                value4 = transformed1.w;
            }

            float3 value5;

            if (ParticleTransformMode != 0)
            {
                value4 = transformed.w;
            }
            else
            {
                value5 = mul(float3(sum6, sum7, sum8), (float3x3)g_invViewProjMat);
            }

            if (ParticleTransformMode != 0)
            {
                value5 = mul(transformed.xyz, (float3x3)g_invViewProjMat);
            }

            sum9 = value4 * g_invViewProjMat[3].xyz + value5;

            float product7;

            if (condition1)
            {
                float3 transformed2 = mul(float4(sum9, 1.0), g_asmDistantIndexTexMat).xyz;
                float4 asmDistantIndexTextureSample = tex2Dlod(g_asmDistantIndexSampler,
                    float4(transformed2.xy, 0.0, 0.0));
                float2 sum10 = floor(abs(asmDistantIndexTextureSample.w)) * g_asmParams.xy * transformed2.xy
                    + asmDistantIndexTextureSample.xy;
                float sum11 = transformed2.z + asmDistantIndexTextureSample.z;
                float4 factor1 = saturate(g_asmParams.xyxy * float4(-0.6, -0.6, 0.6, 0.0) + sum10.xyxy);
                float asmDepthAtlasTextureSample = g_asmDepthAtlasTexture.SampleCmpLevelZero(SS_ASMDEPTHATLASSAMPLERLINEAR_shared, factor1.xy, sum11);
                float asmDepthAtlasTextureSample1 = g_asmDepthAtlasTexture.SampleCmpLevelZero(SS_ASMDEPTHATLASSAMPLERLINEAR_shared, factor1.zw, sum11);

                product7 = (g_asmDepthAtlasTexture.SampleCmpLevelZero(SS_ASMDEPTHATLASSAMPLERLINEAR_shared,
                    saturate(g_asmParams.xy * float2(0.0, 0.6) + sum10), sum11)
                    + (asmDepthAtlasTextureSample1 + asmDepthAtlasTextureSample)) * 0.33333334;

                if (CloudsShadowMode != 0)
                {
                    float product8 = tex2Dlod(g_cloudsShadowMap0SmlSampler,
                        float4(mul(float4(sum9, 1.0), g_cloudsShadowProjMat0).xy, 0.0, 0.0)).w * g_cloudsShadowParams.x;
                    float value6;

                    if (CloudsShadowMode == 1)
                    {
                        value6 = saturate(product8);
                    }
                    else
                    {
                        value6 = saturate(product8
                            + tex2Dlod(g_cloudsShadowMap1SmlSampler,
                            float4(mul(float4(sum9, 1.0), g_cloudsShadowProjMat1).xy, 0.0, 0.0)).w
                            * g_cloudsShadowParams.y);
                    }

                    product7 *= 1.0 - value6;
                }
            }
            else
            {
                product7 = 0.0;
            }

            value7 = condition1 ? product7 : 1.0;
            direction1 = normalize(sum9 - (g_cameraDir * (abs(vertices[0].field1.x) * vertices[0].field6.x) + sum3));

            float dotProduct1 = dot(direction1, -g_cameraDir);
            float blended;
            float2 sum13;
            float4 product9;

            if (ShGridQuality != 3)
            {
                sum13 = sum9.xz * g_shGridSize.zw - g_shGridSize.xy;
                product9 = 1.0 / fxo_size_g_shGrid3D(0u).z * float4(0.5, 1.5, 2.5, 6.5);

                float4 shGrid3DSample = g_shGrid3D.SampleLevel(g_SH3DSml_shared, float3(sum13, product9.w), 0.0);
                bool2 condition2 = sum13 < 0.0;
                bool condition3 = condition2.y || condition2.x;
                bool2 condition4 = 1.0 < sum13;

                blended = lerp(saturate((sum9.y - shGrid3DSample.w) * g_shGridFade), 1.0, condition4.y || condition4.x
                    || condition3 ? 1.0 : 0.0);
            }

            value10 = value9.yw * 0x10000u + value9.xz;

            if (ShGridQuality != 3)
            {
                value12 = lerp(g_shGrid3D.SampleLevel(g_SH3DSml_shared, float3(sum13, product9.x), 0.0), g_sh9[0],
                    blended);
            }
            else
            {
                value12 = g_sh9[0];
            }

            if (ShGridQuality != 3)
            {
                value13 = lerp(g_shGrid3D.SampleLevel(g_SH3DSml_shared, float3(sum13, product9.y), 0.0), g_sh9[1],
                    blended);
            }
            else
            {
                value13 = g_sh9[1];
            }

            if (ShGridQuality != 3)
            {
                value14 = lerp(g_shGrid3D.SampleLevel(g_SH3DSml_shared, float3(sum13, product9.z), 0.0), g_sh9[2],
                    blended);
            }
            else
            {
                value14 = g_sh9[2];
            }

            value15 = value8.yw * 0x10000u + value8.xz;

            if (ParticleTransformMode == 0)
            {
                value16 = transformed1.w;
            }
            else
            {
                value16 = transformed.w;
            }

            value17 = domainLocation.z * vertices[2].field9
                + (domainLocation.x * vertices[0].field9 + domainLocation.y * vertices[1].field9);
            value18 = vertices[0].field3.xyz;
            value20 = vertices[0].field2.xzw;
            value23 = saturate(vertices[0].field4.z);
            value24 = g_cameraDir * (dotProduct1 * 2.0) + direction1;
            value26 = pow(saturate(dot(normalize(sum9 - g_cameraPos.xyz), -g_sunLight.m_dir)), sum12) * value7
                * vertices[0].field7.y;

            if (ParticleTransformMode == 0)
            {
                value11 = transformed1.w;
            }
            else
            {
                value11 = transformed.w;
                sum7 = transformed.y;
                sum8 = transformed.z;
            }

            if (ParticleTransformMode == 0)
            {
                value19 = factor * vertices[0].field3.w;
            }
            else
            {
                value19 = vertices[0].field3.w;
            }

            value21 = vertices[0].field4.xw;

            if (ParticleTransparencyMode == 0)
            {
                value22 = asfloat(f32tof16(saturate(vertices[0].field4.y)) * 0x10000u
                    + f32tof16(saturate(product / g_visTunnelParticlesParams.workingDistance)));
            }
            else
            {
                value22 = vertices[0].field4.y;
            }

            value25 = vertices[0].field7.xzw;

            if (ParticleTransformMode != 0)
            {
                sum6 = transformed.x;
            }
        }
        else
        {
            value10 = 0xffffffffu;
            value7 = -1.0;
            direction1 = -1.0;
            value12 = -1.0;
            value13 = -1.0;
            value14 = -1.0;
            value15 = 0xffffffffu;

            if (EnableClusteredShading)
            {
                sum9 = -1.0;
            }

            value16 = -1.0;
            value17 = -1.0;
            value18 = -1.0;
            value20 = -1.0;
            value23 = -1.0;
            value24 = -1.0;
            value26 = -1.0;
            value11 = -1.0;
            sum7 = -1.0;
            sum8 = -1.0;
            value19 = -1.0;
            value21 = -1.0;
            value22 = -1.0;
            value25 = -1.0;
            sum6 = -1.0;
        }

        direction5 = normalize(direction1);

        float2 value42 = f16tof32(value15);
        float2 value43 = f16tof32(value15 >> 16u);
        float value45 = f16tof32(value10.y);

        value44 = f16tof32(value10 >> 16u);

        float product25 = value7 * value44.x;
        float product26 = value7 * value43.x;
        float product27 = value7 * value42.y;
        float dotProduct5 = dot(direction5, -g_sunLight.m_dir);
        float product28 = dotProduct5 * -1.0;
        float3 product33 = (saturate(dotProduct5) * product25
            + (product26 * (1.0 - pow(saturate(product28), value45 + 0.0001)) + product27)) * product32;

        sum30 = value43.y + (product33.x + value42.x * max(dot(value12, float4(1.0, direction5.yzx)), 0.0001));
        sum31 = value43.y + (product33.y + value42.x * max(dot(value13, float4(1.0, direction5.yzx)), 0.0001));
        sum32 = value43.y + (product33.z + value42.x * max(dot(value14, float4(1.0, direction5.yzx)), 0.0001));

        if (EnableClusteredShading)
        {
            transformed7 = mul(float4(sum9, 1.0), g_jitteredViewProjMat).xyw;
        }
    }

    float sum34;

    if (EnableClusteredShading)
    {
        sum34 = g_clusterShadingParams.z * 0.06 + 1.0;
    }

    float product10, sum21, factor2, sum22, value33, dotProduct4, sum25, vectorLength, sum20;
    float3 direction4, transformed8;
    float4 transformed3, transformed4;
    uint3 value35;

    if (OffscreenMode != 1)
    {
        float2 sum14 = domainLocation.z * vertices[2].field8.xy
            + (domainLocation.x * vertices[0].field8.xy + domainLocation.y * vertices[1].field8.xy);
        float3 sum17 = direction2 * (vertices[0].field2.y - vertices[0].field2.x) + vertices[0].field0;
        bool condition6 = 0.0 < g_asmParams.x;

        sum25 = 0.0001 + vertices[0].field7.w;

        uint4 value34 = f32tof16(vertices[0].field5);

        value35 = f32tof16(vertices[0].field6.yzw);

        float2 value46 = f16tof32(value34.yw * 0x10000u + value34.xz);
        float2 value47 = f16tof32(value34.yw & 65535u);
        float sum29 = f16tof32(value35.z * 0x10000u + value35.y) + 0.0001;
        float sum15;
        float2 product15;

        if (ParticleTransformMode != 2)
        {
            sum15 = domainLocation.z * vertices[2].field8.z
                + (domainLocation.x * vertices[0].field8.z + domainLocation.y * vertices[1].field8.z);

            if (ParticleTransformMode == 1)
            {
                product15 = sum14 * abs(vertices[0].field1.x);
            }
        }

        if (ParticleTransparencyMode == 0)
        {
            vectorLength = length(sum16);
            product10 = vectorLength * g_lodCameraPos.w;
        }

        float product11, value28;
        float2 product12, product13, product14;
        float3 direction3;

        if (ParticleTransformMode == 2)
        {
            bool condition5 = vertices[0].field1.x < 0.0;
            int value27 = 0.0 < vertices[0].field1.x ? 1 : 0;

            product11 = float(value27 + (condition5 ? -1 : 0))
                * sqrt(1.0 - min(dot(vertices[0].field1.yz, vertices[0].field1.yz), 1.0));

            float3 sum18 = sum17 - g_cameraPos.xyz;
            float dotProduct3 = dot(sum18, float3(product11, vertices[0].field1.yz));
            float2 sum19 = sum18.yz - dotProduct3 * vertices[0].field1.yz;

            direction3 = normalize(float3(sum19.y, sum18.x - dotProduct3 * product11, sum19.x));
            product12 = vertices[0].field1.yz * direction3.xy;
            product13 = direction3.yz * vertices[0].field1.yz;
            product14 = sum14.y * vertices[0].field1.yz;
        }
        else if (ParticleTransformMode == 1)
        {
            value28 = product15.x;
        }

        float value29;

        if (ParticleTransformMode == 2)
        {
            value28 = (product13.y - product12.x) * sum14.x + sum14.y * product11;
        }
        else if (ParticleTransformMode == 1)
        {
            value29 = product15.y;
        }

        float value30;

        if (ParticleTransformMode == 2)
        {
            value29 = (direction3.x * product11 - product12.y) * sum14.x + product14.x;
        }
        else if (ParticleTransformMode == 1)
        {
            value30 = sum15 * abs(vertices[0].field1.x);
        }

        if (ParticleTransformMode == 2)
        {
            value30 = (product13.x - product11 * direction3.z) * sum14.x + product14.y;
        }

        if (ParticleTransformMode != 0)
        {
            transformed3 = mul(float4(float3(value28 + sum17.x, value29 + sum17.y, value30 + sum17.z), 1.0),
                g_viewProjMat);
        }
        else
        {
            float ratio1 = abs(vertices[0].field1.x) / g_lodCameraPos.w;
            float2 product16 = sum14 * ratio1;

            transformed4 = mul(float4(sum17, 1.0), g_viewProjMat);
            sum20 = product16.x * g_aspect_ratio + transformed4.x;
            sum21 = product16.y + transformed4.y;
            factor2 = saturate((transformed4.w - vertices[0].field2.z) / (vertices[0].field2.w - vertices[0].field2.z));
            sum22 = sum15 * ratio1 + transformed4.z - transformed4.w * (0.0001 >= factor2 ? 1.0 : 0.0);
            value11 = transformed4.w;
        }

        float3 value31;

        if (ParticleTransformMode != 0)
        {
            value11 = transformed3.w;
        }
        else
        {
            value31 = mul(float3(sum20, sum21, sum22), (float3x3)g_invViewProjMat);
        }

        if (ParticleTransformMode != 0)
        {
            value31 = mul(transformed3.xyz, (float3x3)g_invViewProjMat);
        }

        sum9 = value11 * g_invViewProjMat[3].xyz + value31;

        float product17;

        if (condition6)
        {
            float3 transformed5 = mul(float4(sum9, 1.0), g_asmDistantIndexTexMat).xyz;
            float4 asmDistantIndexTextureSample1 = tex2Dlod(g_asmDistantIndexSampler,
                float4(transformed5.xy, 0.0, 0.0));
            float2 sum23 = floor(abs(asmDistantIndexTextureSample1.w)) * g_asmParams.xy * transformed5.xy
                + asmDistantIndexTextureSample1.xy;
            float sum24 = transformed5.z + asmDistantIndexTextureSample1.z;
            float4 factor3 = saturate(g_asmParams.xyxy * float4(-0.6, -0.6, 0.6, 0.0) + sum23.xyxy);
            float asmDepthAtlasTextureSample2 = g_asmDepthAtlasTexture.SampleCmpLevelZero(SS_ASMDEPTHATLASSAMPLERLINEAR_shared, factor3.xy, sum24);
            float asmDepthAtlasTextureSample3 = g_asmDepthAtlasTexture.SampleCmpLevelZero(SS_ASMDEPTHATLASSAMPLERLINEAR_shared, factor3.zw, sum24);

            product17 = (g_asmDepthAtlasTexture.SampleCmpLevelZero(SS_ASMDEPTHATLASSAMPLERLINEAR_shared,
                saturate(g_asmParams.xy * float2(0.0, 0.6) + sum23), sum24)
                + (asmDepthAtlasTextureSample3 + asmDepthAtlasTextureSample2)) * 0.33333334;

            if (CloudsShadowMode != 0)
            {
                float product18 = tex2Dlod(g_cloudsShadowMap0SmlSampler,
                    float4(mul(float4(sum9, 1.0), g_cloudsShadowProjMat0).xy, 0.0, 0.0)).w * g_cloudsShadowParams.x;
                float value32;

                if (CloudsShadowMode == 1)
                {
                    value32 = saturate(product18);
                }
                else
                {
                    value32 = saturate(product18
                        + tex2Dlod(g_cloudsShadowMap1SmlSampler,
                        float4(mul(float4(sum9, 1.0), g_cloudsShadowProjMat1).xy, 0.0, 0.0)).w
                        * g_cloudsShadowParams.y);
                }

                product17 *= 1.0 - value32;
            }
        }
        else
        {
            product17 = 0.0;
        }

        value33 = condition6 ? product17 : 1.0;
        direction4 = normalize(sum9.yzx
            - (g_cameraDir.yzx * (abs(vertices[0].field1.x) * vertices[0].field6.x) + sum17.yzx));
        dotProduct4 = dot(direction4.zxy, -g_cameraDir);

        float product29 = value33 * f16tof32(value35.x);
        float product30 = value33 * value47.x;
        float product31 = value33 * value46.y;
        float dotProduct6 = dot(direction4.zxy, -g_sunLight.m_dir);
        float3 product34 = (saturate(dotProduct6) * product29
            + (product30 * (1.0 - pow(saturate(dotProduct6 * -1.0), sum29)) + product31)) * product32;
        float blended1;
        float2 sum26;
        float4 product19, value36;

        if (ShGridQuality != 3)
        {
            sum26 = sum9.xz * g_shGridSize.zw - g_shGridSize.xy;
            product19 = 1.0 / fxo_size_g_shGrid3D(0u).z * float4(0.5, 1.5, 2.5, 6.5);

            float4 shGrid3DSample1 = g_shGrid3D.SampleLevel(g_SH3DSml_shared, float3(sum26, product19.w), 0.0);
            bool2 condition7 = sum26 < 0.0;
            bool condition8 = condition7.y || condition7.x;
            bool2 condition9 = 1.0 < sum26;

            blended1 = lerp(saturate((sum9.y - shGrid3DSample1.w) * g_shGridFade), 1.0, condition9.y || condition9.x
                || condition8 ? 1.0 : 0.0);
            value36 = lerp(g_shGrid3D.SampleLevel(g_SH3DSml_shared, float3(sum26, product19.x), 0.0), g_sh9[0],
                blended1);
        }
        else
        {
            value36 = g_sh9[0];
        }

        float4 value37;

        if (ShGridQuality != 3)
        {
            value37 = lerp(g_shGrid3D.SampleLevel(g_SH3DSml_shared, float3(sum26, product19.y), 0.0), g_sh9[1],
                blended1);
        }
        else
        {
            value37 = g_sh9[1];
        }

        float4 value38;

        if (ShGridQuality != 3)
        {
            value38 = lerp(g_shGrid3D.SampleLevel(g_SH3DSml_shared, float3(sum26, product19.z), 0.0), g_sh9[2],
                blended1);
        }
        else
        {
            value38 = g_sh9[2];
        }

        sum30 = value47.y + (product34.x + value46.x * max(dot(value36, float4(1.0, direction4)), 0.0001));
        sum31 = value47.y + (product34.y + value46.x * max(dot(value37, float4(1.0, direction4)), 0.0001));
        sum32 = value47.y + (product34.z + value46.x * max(dot(value38, float4(1.0, direction4)), 0.0001));

        if (EnableClusteredShading)
        {
            transformed8 = mul(float4(sum9, 1.0), g_jitteredViewProjMat).xyw;
        }
    }
    else if (EnableClusteredShading)
    {
        direction4 = direction5.yzx;
    }

    float3 value52;

    if (EnableClusteredShading)
    {
        float2 value48;

        if (OffscreenMode != 1)
        {
            value48 = transformed8.xy / transformed8.z;
        }
        else
        {
            value48 = transformed7.xy / transformed7.z;
        }

        float2 sum33 = value48 * float2(0.5, -0.5) + 0.5;
        float product35 = rcp(log2(sum34) * 0.6931472) * log2(value11 * 0.06 + 1.0) * 0.6931472;
        uint4 localLightsFrustumSample = g_localLightsFrustum.Load(int4(int2(sum33 * g_clusterShadingParams.xy),
            int(uint(saturate(product35) * 16.0)), 0));
        uint value49 = localLightsFrustumSample.x & 0x3ffffu;
        uint value50 = localLightsFrustumSample.x >> 18u & 127u;
        uint value51 = localLightsFrustumSample.x >> 25u;

        value52 = 0.0;

        [loop]
        for (uint index = 0u; index < value50; index++)
        {
            uint lightIndexList = g_lightIndexList[value49 + index];
            float colour = g_globalOmniLights[lightIndexList].colour.w;
            float product36 = 0.6666667 * colour;
            float position = g_globalOmniLights[lightIndexList].position.w;
            float lightmaskParams = g_globalOmniLights[lightIndexList].lightmaskParams.x;
            uint value53 = asuint(lightmaskParams) >> 16u;
            uint value54 = 65535u & asuint(lightmaskParams);
            float3 sum35 = g_globalOmniLights[lightIndexList].position.xyz - sum9;
            float vectorLength1 = length(sum35.yxz);
            float3 direction6 = normalize(sum35.yxz);
            float factor6 = saturate(vectorLength1 < product36 ? 1.0 / dot(sum35.yxz, sum35.yxz) : position
                * vectorLength1 - position * colour);

            if (value53 != 65535u)
            {
                float sum36 = 1.5707963 - abs(direction6.x) * 0.156583;
                float value55 = sqrt(1.0 - abs(direction6.x));
                bool2 condition11 = 0.0 < direction6.xz;
                float value56 = condition11.x ? value55 * sum36 : 3.1415925 - sum36 * value55;
                bool condition12 = abs(direction6.z) < abs(direction6.y);
                float2 product37 = direction6.yz * rcp(direction6.zy);
                float value57 = condition12 ? product37.y : product37.x;
                float sum37 = 1.0584 - abs(value57) * 0.273;
                float2 value58 = condition11.y ? float2(3.1415925, 1.5707963) : float2(-3.1415925, -1.5707963);
                float sum38 = value57 * sum37 + (direction6.y < 0.0 ? value58.x : 0.0);
                float sum39 = value58.y - value57 * sum37;

                factor6 *= g_lightMaskTexture2DArray.SampleLevel(SS_FILTER_LINEAR_ADDRESS_CLAMP_shared,
                    float3(value56 * 0.3183099, (condition12 ? sum38 : sum39) * 0.15915495 + 0.5, float(value53)),
                    0.0).x;
            }

            if (value54 != 65535u)
            {
                bool4 condition13 = abs(sum35.xxyy) >= abs(sum35.yzxz);
                float3 ratio3 = rcp(abs(sum35));
                bool2 condition14 = condition13.yw && condition13.xz;
                float4 product38 = sum35.zyxz * ratio3.xxyy;
                float2 sum40 = (condition14.x ? product38.xy : condition14.y ? product38.zw : sum35.xy * ratio3.z)
                    * 0.5 + 0.5;
                float lightmaskParams1 = g_globalOmniLights[lightIndexList].lightmaskParams.y;
                float value59 = float(65535u & asuint(lightmaskParams1));
                float product39 = sum40.x * float(asuint(lightmaskParams1) >> 16u);
                float2 lightmaskParams2 = g_globalOmniLights[lightIndexList].lightmaskParams.zw;

                factor6 *= g_lightMaskTexture2DArray.SampleLevel(SS_FILTER_LINEAR_ADDRESS_WRAP_shared,
                    float3(product39 * 0.01 + lightmaskParams2.x, sum40.y * value59 * 0.01 + lightmaskParams2.y,
                    float(value54)), 0.0).x;
            }

            value52 += factor6 * max(dot(direction4.zxy, direction6.yxz), 0.0)
                * g_globalOmniLights[lightIndexList].colour.xyz;
        }

        uint value60 = value49 + value50;
        uint index1 = 0u;

        [loop]
        while (index1 < value51)
        {
            uint lightIndexList1 = g_lightIndexList[value60 + index1];
            float3 orientation = g_globalSpotLights[lightIndexList1].orientation.xyz;
            float2 product40 = 0.0 * orientation.yz;
            float2 product41 = orientation.xz * 0.0;
            float orientation1 = g_globalSpotLights[lightIndexList1].orientation.w;
            float product42 = orientation1 * 0.0;
            float sum41 = product42 + (product41.y - orientation.x);
            float sum42 = orientation1 + (product41.x - product40.x);
            float sum43 = product42 + (orientation.y - product40.y);
            float sum44 = (orientation.y * sum42 - sum41 * orientation.z) * 2.0 + 0.0;
            float sum45 = (orientation.z * sum43 - sum42 * orientation.x) * 2.0 + 0.0;
            float sum46 = (orientation.x * sum41 - sum43 * orientation.y) * 2.0 + 1.0;
            float attenuation = g_globalSpotLights[lightIndexList1].attenuation.y;
            float attenuation1 = g_globalSpotLights[lightIndexList1].attenuation.x;
            float attenuation2 = g_globalSpotLights[lightIndexList1].attenuation.z;
            float sum47 = 1.0 - attenuation2;
            float lightmaskParams3 = g_globalSpotLights[lightIndexList1].lightmaskParams.x;
            uint value61 = asuint(lightmaskParams3) >> 16u;
            uint value62 = 65535u & asuint(lightmaskParams3);
            float3 sum48 = g_globalSpotLights[lightIndexList1].position.xyz - sum9;
            float vectorLength2 = length(sum48);
            float3 direction7 = normalize(sum48);
            float ratio4 = 1.0 / dot(sum48, sum48);
            float sum49 = attenuation1 * vectorLength2 - attenuation * attenuation1;
            bool condition15 = vectorLength2 < 0.6666667 * attenuation;
            float product43 = saturate(condition15 ? ratio4 : sum49)
                * saturate((dot(float3(-sum44, -sum45, -sum46), direction7) - attenuation2) / sum47);

            if (value61 != 65535u)
            {
                float3 sum50 = orientation1 * sum48 + (-orientation.yzx * sum48.zxy - sum48.yzx * -orientation.zxy);
                float3 direction8 = normalize((-orientation * sum50.yzx - sum50 * -orientation.yzx) * 2.0 + sum48.zxy);
                float sum51 = 1.5707963 - abs(direction8.x) * 0.156583;
                float value63 = sqrt(1.0 - abs(direction8.x));
                bool2 condition16 = 0.0 < direction8.xy;
                float value64 = condition16.x ? sum51 * value63 : 3.1415925 - sum51 * value63;
                bool condition17 = abs(direction8.y) < abs(direction8.z);
                float2 product44 = direction8.yz * rcp(direction8.zy);
                float value65 = condition17 ? product44.x : product44.y;
                float sum52 = 1.0584 - abs(value65) * 0.273;
                float2 value66 = condition16.y ? float2(3.1415925, 1.5707963) : float2(-3.1415925, -1.5707963);
                float sum53 = value65 * sum52 + (direction8.z < 0.0 ? value66.x : 0.0);
                float sum54 = value66.y - value65 * sum52;

                product43 *= g_lightMaskTexture2DArray.SampleLevel(SS_FILTER_LINEAR_ADDRESS_CLAMP_shared,
                    float3(1.0 - value64 * 0.3183099, (condition17 ? sum53 : sum54) * 0.15915495 + 0.5,
                    float(value61)), 0.0).x;
            }

            if (value62 != 65535u)
            {
                float product45 = 1.1 * g_globalSpotLights[lightIndexList1].attenuation.w;
                float3 sum55 = orientation1 * sum48 + (-orientation.yzx * sum48.zxy - sum48.yzx * -orientation.zxy);
                float3 sum56 = (-orientation * sum55.yzx - sum55 * -orientation.yzx) * 2.0 + sum48.zxy;
                float2 sum57 = 0.5 - rcp(rcp(attenuation) * sum56.x) * (rcp(product45) * sum56.yz) * 0.5;
                float lightmaskParams4 = g_globalSpotLights[lightIndexList1].lightmaskParams.y;
                float value67 = float(65535u & asuint(lightmaskParams4));
                float product46 = sum57.x * float(asuint(lightmaskParams4) >> 16u);
                float2 lightmaskParams5 = g_globalSpotLights[lightIndexList1].lightmaskParams.zw;

                product43 *= g_lightMaskTexture2DArray.SampleLevel(SS_FILTER_LINEAR_ADDRESS_WRAP_shared,
                    float3(product46 * 0.01 + lightmaskParams5.x, sum57.y * value67 * 0.01 + lightmaskParams5.y,
                    float(value62)), 0.0).x;
            }

            index1 += 1u;
            value52 += product43 * max(dot(direction4.zxy, direction7), 0.0)
                * g_globalSpotLights[lightIndexList1].colour.xyz;
        }
    }

    if (g_volumetricFogParams.fogEnabled != 0u)
    {
        if (OffscreenMode == 1 || ParticleTransparencyMode == 1)
        {
            vectorLength = length(sum16);
        }

        float3 transformed6 = mul(float4(vertices[0].field0, 1.0), g_jitteredViewProjMat).xyw;
        float2 factor5 = saturate(transformed6.xy / transformed6.z * float2(0.5, -0.5) + 0.5);
        float value41 = float(g_volumetricFogParams.fogTextureDepth);
        float sum28 = vectorLength / g_volumetricFogParams.fogDistance * value41 / g_volumetricFogParams.curveCConst
            + 1.0;
        float4 volumetricFogTextureSample = g_volumetricFogTexture.SampleLevel(SS_FILTER_LINEAR_ADDRESS_CLAMP_shared,
            float3(factor5, saturate(log2(sum28) * g_volumetricFogParams.curvePConst * 1.0000002 / value41)), 0.0);

        product24 = product24 * volumetricFogTextureSample.w + volumetricFogTextureSample.xyz;
        sum27 *= volumetricFogTextureSample.w;
    }

    if (OffscreenMode != 1 && ParticleTransformMode == 0)
    {
        output.field0 = float4(sum20, sum21, sum22, transformed4.w);
    }
    else if (OffscreenMode != 1)
    {
        output.field0 = transformed3;
    }
    else
    {
        output.field0 = float4(sum6, sum7, sum8, value16);
        output.field1 = value17;
    }

    if (OffscreenMode != 1)
    {
        output.field1 = domainLocation.z * vertices[2].field9
            + (domainLocation.x * vertices[0].field9 + domainLocation.y * vertices[1].field9);
    }

    output.field2 = float4(condition10 ? product24 * g_localFogForwardParams.w + g_localFogForwardParams.xyz
        : product24, condition10 ? sum27 * g_localFogForwardParams.w : sum27);

    if (OffscreenMode != 1)
    {
        output.field3.xyz = vertices[0].field3.xyz;
    }
    else
    {
        output.field3.xyz = value18;
        output.field3.w = value19;
    }

    if (OffscreenMode != 1 && ParticleTransformMode == 0)
    {
        output.field3.w = factor2 * vertices[0].field3.w;
    }
    else if (OffscreenMode != 1)
    {
        output.field3.w = vertices[0].field3.w;
    }

    if (OffscreenMode != 1)
    {
        output.field4 = float4(vertices[0].field2.xzw, f16tof32(value35.z & 65535u));
    }
    else
    {
        output.field4 = float4(value20, value44.y);
        output.field5.y = value22;
    }

    if (OffscreenMode != 1 && ParticleTransparencyMode == 0)
    {
        output.field5.y = asfloat(f32tof16(saturate(vertices[0].field4.y)) * 0x10000u
            + f32tof16(saturate(product10 / g_visTunnelParticlesParams.workingDistance)));
    }
    else if (OffscreenMode != 1)
    {
        output.field5.y = vertices[0].field4.y;
    }

    if (OffscreenMode != 1)
    {
        output.field5.xzw = float3(vertices[0].field4.x, saturate(vertices[0].field4.z), vertices[0].field4.w);
    }
    else
    {
        output.field5.xzw = float3(value21.x, value23, value21.y);
        output.field6.xyz = direction1;
    }

    if (OffscreenMode != 1)
    {
        output.field6.xyz = direction4.zxy;

        if (ParticleTransformMode == 0)
        {
            output.field6.w = transformed4.w;
        }
        else
        {
            output.field6.w = transformed3.w;
        }
    }
    else
    {
        output.field6.w = value11;
        output.field7 = value24;
    }

    if (OffscreenMode != 1)
    {
        output.field7 = g_cameraDir * (dotProduct4 * 2.0) + direction4.zxy;
        output.field8 = float4(vertices[0].field7.x, value33
            * pow(saturate(dot(normalize(sum9 - g_cameraPos.xyz), -g_sunLight.m_dir)), sum25) * vertices[0].field7.y,
            vertices[0].field7.zw);
    }
    else
    {
        output.field8 = float4(value25.x, value26, value25.yz);
    }

    if (EnableClusteredShading)
    {
        output.field9 = float3(sum30 + value52.x, sum31 + value52.y, sum32 + value52.z);
    }
    else
    {
        output.field9 = float3(sum30, sum31, sum32);
    }

    return output;
}

PS_OUTPUT fxo_entry14(PS_INPUT input, uniform int OffscreenMode, uniform int ParticleTransformMode,
    uniform int ParticleTransparencyMode)
{
    PS_OUTPUT output;
    float4 blended = lerp(tex2D(ColorSampler, input.texcoord0.xy), tex2D(ColorSampler, input.texcoord0.zw),
        input.texcoord3.z);
    float4 product = blended * input.color0;
    float3 product5 = (0.5 < input.texcoord2.w ? g_envLumMultipliers.y : 1.0) * (product.xyz * product.xyz);
    float power = pow(saturate(dot(normalize(input.texcoord5), -g_sunLight.m_dir)), input.texcoord6.z + 0.0001);
    float sum2 = input.texcoord6.x - blended.w;
    float value;

    if (ParticleTransformMode == 1)
    {
        value = product.w;
    }
    else if (ParticleTransformMode == 2)
    {
        value = saturate((input.texcoord4.w - input.texcoord2.y) / (input.texcoord2.z - input.texcoord2.y)) * product.w;
    }

    float product2;

    if (ParticleTransformMode != 0)
    {
        float product1 = ddx(input.texcoord4.w) * g_screen.x;
        float gradientY = ddy(input.texcoord4.w);
        float factor = saturate(1.0 / input.texcoord3.w
            * (length(float3(product1, gradientY * g_screen.y, 0.00001)) / input.texcoord4.w - input.texcoord3.w));

        product2 = (1.0 - (3.0 - factor * 2.0) * (factor * factor)) * value;
    }
    else if (OffscreenMode != 1 || ParticleTransparencyMode == 0)
    {
        product2 = product.w;
    }

    float product6;

    if (ParticleTransparencyMode == 0)
    {
        uint value1 = asuint(input.texcoord3.y) & 65535u;
        uint value2 = asuint(input.texcoord3.y) >> 16u;
        uint2 value3 = asuint(input.texcoord3.y) & uint2(31744u, 1023u);
        uint2 value4 = value2 & uint2(31744u, 1023u);
        uint value5 = value3.y >> 8u;
        uint value6 = value4.y >> 8u;
        bool condition = value5 != 0u;
        uint value7 = condition ? value5 : value3.y;
        bool condition1 = value6 != 0u;
        uint value8 = condition1 ? value6 : value4.y;
        uint value9 = value7 >> 4u;
        uint value10 = value8 >> 4u;
        bool condition2 = value9 != 0u;
        uint value11 = condition2 ? value9 : value7;
        bool condition3 = value10 != 0u;
        uint value12 = condition3 ? value10 : value8;
        int2 value13 = condition ? int2(8, 12) : int2(0, 4);
        int2 value14 = condition1 ? int2(8, 12) : int2(0, 4);
        int value15 = condition2 ? value13.y : value13.x;
        int value16 = condition3 ? value14.y : value14.x;
        uint value17 = value11 >> 2u;
        uint value18 = value12 >> 2u;
        bool condition4 = value17 != 0u;
        bool condition5 = value18 != 0u;
        int value19 = condition4 ? value15 + 2 : value15;
        int value20 = condition5 ? value16 + 2 : value16;
        bool condition8 = value3.x == 31744u;
        bool condition9 = value4.x == 31744u;
        uint value27 = value1 << 13u & 0x7fe000u;
        uint value28 = value2 << 13u & 0x7fe000u;
        uint value29 = value1 << 16u & 0x80000000u;
        uint value30 = value2 << 16u & 0x80000000u;
        uint value31 = condition8 ? value27 + 0x7f800000u : (value1 >> 10u << 23u & 0xf800000u) + 0x38000000u + value27;
        uint value32 = condition9 ? value28 + 0x7f800000u : (value2 >> 10u << 23u & 0xf800000u) + 0x38000000u + value28;
        bool2 condition6 = value3 != 0u;
        int value21 = condition6.y ? 10 - ((condition4 ? value17 : value11) >> 1u != 0u ? value19 + 1 : value19) : 11;
        int value23 = int(value3.y) << value21;
        int value25 = 947912704 - (value21 << 23);
        bool2 condition7 = value4 != 0u;
        int value22 = condition7.y ? 10 - ((condition5 ? value18 : value12) >> 1u != 0u ? value20 + 1 : value20) : 11;
        int value24 = int(value4.y) << value22;
        int value26 = 947912704 - (value22 << 23);
        uint value33 = value29 + ((condition6.x ? value31
            : uint(condition6.y ? value25 + (value23 << 13 & 8380416) : 0)) & 0x7fffe000u);
        uint value34 = value30 + ((condition7.x ? value32
            : uint(condition7.y ? value26 + (value24 << 13 & 8380416) : 0)) & 0x7fffe000u);
        float2 product3 = input.sv_position0.xy * g_screen.zw;
        float2 ratio = (product3 / g_DRRParams.xy - 0.5)
            / (pow(1.0 - asfloat(value33), g_visTunnelParticlesParams.opacityPower)
            * g_visTunnelParticlesParams.nearConeRadius + g_visTunnelParticlesParams.farConeRadius);
        float4 visTunnelParticlesTexSample = tex2D(g_visTunnelParticlesSampler,
            float2(min(g_screen.w * g_screen.x, g_visTunnelParticlesParams.maxAspectRatio) * ratio.x + 0.5, ratio.y
            + 0.5));
        float product4 = max(saturate(asfloat(value33)),
            max(max(asfloat(value34), g_visTunnelParticlesParams.minimumFade),
            min(pow(visTunnelParticlesTexSample.w, g_visTunnelParticlesParams.screenSpaceFactor), 1.0))) * product2;

        if (product4 < 0.0001)
        {
            discard;
        }

        float sum = (1.0 - blended.w) * input.texcoord2.x + input.texcoord4.w;
        float sum1 = input.texcoord2.x * 2.0;

        product6 = saturate(1.0 / sum1
            * (abs(tex2Dlod(g_hierarchicalZMapSampler, float4(product3, 0.0, OffscreenMode != 1 ? 0.0 : 1.0)).x)
            * g_farNearPlane.x - sum)) * product4;
        product2 = saturate(product6 * input.texcoord3.x);

        if (OffscreenMode == 1)
        {
            if (0.5 < tex2Dlod(g_particlesScalerRTSampler, float4(float2(0.5, 0.5), 0.0, 0.0)).x)
            {
                if (-1 != 0)
                {
                    discard;
                }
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
    else if (product2 < input.texcoord3.y)
    {
        discard;
    }

    if (ParticleTransparencyMode == 0)
    {
        product5 *= product6;
    }

    if (OffscreenMode != 1)
    {
        product2 = floor(product2 * 250.0) * 0.004;
    }

    float3 value35;

    if (ParticleTransparencyMode == 0)
    {
        value35 = product2 * input.texcoord1.xyz;
    }
    else
    {
        value35 = input.texcoord1.xyz;
    }

    output.sv_target0.xyz = (power * saturate(sum2) * input.texcoord6.y * (g_HDRParams.y * g_sunLight.m_color.xyz)
        + input.texcoord7) * product5 * input.texcoord1.w + value35;

    if (OffscreenMode != 1 || ParticleTransformMode != 0 || ParticleTransparencyMode == 0)
    {
        output.sv_target0.w = product2;
    }
    else
    {
        output.sv_target0.w = product.w;
    }

    if (OffscreenMode != 1 || ParticleTransformMode != 0 || ParticleTransparencyMode == 0)
    {
        output.sv_target1 = product2;
    }
    else
    {
        output.sv_target1 = product.w;
    }

    return output;
}

[domain("tri")]
fxo_tess_output_11 fxo_entry15(fxo_tess_patch_11 patchConstants, float3 domainLocation : SV_DomainLocation,
    const OutputPatch<fxo_tess_input_11, 3> vertices, uniform int CloudsShadowMode, uniform int OffscreenMode,
    uniform int ParticleTransformMode, uniform int ParticleTransparencyMode, uniform int ShGridQuality)
{
    fxo_tess_output_11 output;
    float3 sum16 = vertices[0].field0 - g_cameraPos.xyz;
    float dotProduct2 = dot(sum16, sum16);
    float3 direction2 = normalize(sum16);
    float4 factor4 = saturate((vertices[0].field0.xzxz - g_fogParams.m_innerBB) * g_fogParams.m_outerBB);
    float2 value40 = max(factor4.yw, factor4.xz);
    float value41 = 0.0 != g_fogParams.m_colorEdgeFog.w ? max(value40.y, value40.x)
        * saturate((g_fogParams.m_scatterStartEnabled.z - vertices[0].field0.y * 0.001)
        * g_fogParams.m_scatterStartEnabled.w) : 0.0;
    float product20 = (0.001 < abs(sum16.y) ? sum16.y : 0.001) * g_fogParams.m_densityHeightFalloffDistance.y;
    float ratio2 = (1.0 - exp2(-product20)) * g_fogParamsView.x / product20;
    float product21 = dotProduct2 * rsqrt(dotProduct2);
    float3 product22 = pow(saturate(dot(direction2, -g_sunLight.m_dir)),
        max(g_fogParams.m_scatterColorSunExp.w, 0.0001)) * g_fogParams.m_scatterColorSunExp.xyz;
    float product23 = max(product21 - g_fogParams.m_scatterStartEnabled.x, 0.0) * ratio2;
    float blended2 = lerp(1.0
        - min(exp2(-(ratio2 * max(product21 - g_fogParams.m_densityHeightFalloffDistance.z, 0.0))), 1.0), 1.0, value41);
    float3 product24 = (g_fogParams.m_colorEdgeFog.xyz * blended2
        + lerp(1.0 - min(exp2(-product23), 1.0), 1.0, value41) * product22) * g_fogParams.m_scatterStartEnabled.y;
    float sum28 = 1.0 - blended2 * g_fogParams.m_scatterStartEnabled.y;
    bool condition10 = 0.0 != g_localFogForwardEnable.x;
    float3 product32 = g_HDRParams.y * g_sunLight.m_color.xyz;
    float value11, value16, value19, value23, value26, product10, sum21, factor2, sum22, value34, dotProduct4, sum26,
        vectorLength, product33, product36, sum6, sum8, value22, sum20, value49, value50, product34, product37, sum7;
    float2 value43, value45, value47, value21, value44, value48;
    float3 value20, value24, sum23, direction4, product35, product38, direction1, value18, value25;
    float4 value17, transformed3, transformed4;
    uint3 value36;

    if (OffscreenMode == 1)
    {
        float value7;
        float4 value12, value13, value14;
        uint2 value10, value15;

        if (!(0.5 < tex2Dlod(g_particlesScalerRTSampler, float4(float2(0.5, 0.5), 0.0, 0.0)).x))
        {
            float2 sum = domainLocation.z * vertices[2].field8.xy
                + (domainLocation.x * vertices[0].field8.xy + domainLocation.y * vertices[1].field8.xy);
            float3 sum2 = vertices[0].field0 - g_cameraPos.xyz;
            float3 sum3 = normalize(sum2) * (vertices[0].field2.y - vertices[0].field2.x) + vertices[0].field0;
            bool condition1 = 0.0 < g_asmParams.x;
            float sum12 = 0.0001 + vertices[0].field7.w;
            uint4 value8 = f32tof16(vertices[0].field5);
            uint4 value9 = f32tof16(vertices[0].field6);
            float sum1;
            float2 product5;

            if (ParticleTransformMode != 2)
            {
                sum1 = domainLocation.z * vertices[2].field8.z
                    + (domainLocation.x * vertices[0].field8.z + domainLocation.y * vertices[1].field8.z);

                if (ParticleTransformMode == 1)
                {
                    product5 = sum * abs(vertices[0].field1.x);
                }
            }

            float product;

            if (ParticleTransparencyMode == 0)
            {
                product = length(sum2) * g_lodCameraPos.w;
            }

            float product1, value1;
            float2 product2, product3, product4;
            float3 direction;

            if (ParticleTransformMode == 2)
            {
                bool condition = vertices[0].field1.x < 0.0;
                int value = 0.0 < vertices[0].field1.x ? 1 : 0;

                product1 = float(value + (condition ? -1 : 0))
                    * sqrt(1.0 - min(dot(vertices[0].field1.yz, vertices[0].field1.yz), 1.0));

                float3 sum4 = sum3 - g_cameraPos.xyz;
                float dotProduct = dot(sum4, float3(product1, vertices[0].field1.yz));
                float2 sum5 = sum4.yz - dotProduct * vertices[0].field1.yz;

                direction = normalize(float3(sum5.y, sum4.x - dotProduct * product1, sum5.x));
                product2 = vertices[0].field1.yz * direction.xy;
                product3 = direction.yz * vertices[0].field1.yz;
                product4 = sum.y * vertices[0].field1.yz;
            }
            else if (ParticleTransformMode == 1)
            {
                value1 = product5.x;
            }

            float value2;

            if (ParticleTransformMode == 2)
            {
                value1 = (product3.y - product2.x) * sum.x + sum.y * product1;
            }
            else if (ParticleTransformMode == 1)
            {
                value2 = product5.y;
            }

            float value3;

            if (ParticleTransformMode == 2)
            {
                value2 = (direction.x * product1 - product2.y) * sum.x + product4.x;
            }
            else if (ParticleTransformMode == 1)
            {
                value3 = sum1 * abs(vertices[0].field1.x);
            }

            if (ParticleTransformMode == 2)
            {
                value3 = (product3.x - product1 * direction.z) * sum.x + product4.y;
            }

            float value4, factor;
            float4 transformed, transformed1;

            if (ParticleTransformMode != 0)
            {
                transformed = mul(float4(float3(value1 + sum3.x, value2 + sum3.y, value3 + sum3.z), 1.0),
                    g_viewProjMat);
            }
            else
            {
                float ratio = abs(vertices[0].field1.x) / g_lodCameraPos.w;
                float2 product6 = ratio * sum;

                transformed1 = mul(float4(sum3, 1.0), g_viewProjMat);
                sum6 = product6.x * g_aspect_ratio + transformed1.x;
                sum7 = product6.y + transformed1.y;
                factor = saturate((transformed1.w - vertices[0].field2.z)
                    / (vertices[0].field2.w - vertices[0].field2.z));
                sum8 = ratio * sum1 + transformed1.z - transformed1.w * (0.0001 >= factor ? 1.0 : 0.0);
                value4 = transformed1.w;
            }

            float3 value5;

            if (ParticleTransformMode != 0)
            {
                value4 = transformed.w;
            }
            else
            {
                value5 = mul(float3(sum6, sum7, sum8), (float3x3)g_invViewProjMat);
            }

            if (ParticleTransformMode != 0)
            {
                value5 = mul(transformed.xyz, (float3x3)g_invViewProjMat);
            }

            float3 sum9 = value4 * g_invViewProjMat[3].xyz + value5;
            float product7;

            if (condition1)
            {
                float3 transformed2 = mul(float4(sum9, 1.0), g_asmDistantIndexTexMat).xyz;
                float4 asmDistantIndexTextureSample = tex2Dlod(g_asmDistantIndexSampler,
                    float4(transformed2.xy, 0.0, 0.0));
                float2 sum10 = floor(abs(asmDistantIndexTextureSample.w)) * g_asmParams.xy * transformed2.xy
                    + asmDistantIndexTextureSample.xy;
                float sum11 = transformed2.z + asmDistantIndexTextureSample.z;
                float4 factor1 = saturate(g_asmParams.xyxy * float4(-0.6, -0.6, 0.6, 0.0) + sum10.xyxy);
                float asmDepthAtlasTextureSample = g_asmDepthAtlasTexture.SampleCmpLevelZero(SS_ASMDEPTHATLASSAMPLERLINEAR_shared, factor1.xy, sum11);
                float asmDepthAtlasTextureSample1 = g_asmDepthAtlasTexture.SampleCmpLevelZero(SS_ASMDEPTHATLASSAMPLERLINEAR_shared, factor1.zw, sum11);

                product7 = (g_asmDepthAtlasTexture.SampleCmpLevelZero(SS_ASMDEPTHATLASSAMPLERLINEAR_shared,
                    saturate(g_asmParams.xy * float2(0.0, 0.6) + sum10), sum11)
                    + (asmDepthAtlasTextureSample + asmDepthAtlasTextureSample1)) * 0.33333334;

                if (CloudsShadowMode != 0)
                {
                    float product8 = tex2Dlod(g_cloudsShadowMap0SmlSampler,
                        float4(mul(float4(sum9, 1.0), g_cloudsShadowProjMat0).xy, 0.0, 0.0)).w * g_cloudsShadowParams.x;
                    float value6;

                    if (CloudsShadowMode == 1)
                    {
                        value6 = saturate(product8);
                    }
                    else
                    {
                        value6 = saturate(product8
                            + tex2Dlod(g_cloudsShadowMap1SmlSampler,
                            float4(mul(float4(sum9, 1.0), g_cloudsShadowProjMat1).xy, 0.0, 0.0)).w
                            * g_cloudsShadowParams.y);
                    }

                    product7 *= 1.0 - value6;
                }
            }
            else
            {
                product7 = 0.0;
            }

            value7 = condition1 ? product7 : 1.0;
            direction1 = normalize(sum9 - (g_cameraDir * (abs(vertices[0].field1.x) * vertices[0].field6.x) + sum3));

            float dotProduct1 = dot(direction1, -g_cameraDir);
            float blended;
            float2 sum13;
            float4 product9;

            if (ShGridQuality != 3)
            {
                sum13 = sum9.xz * g_shGridSize.zw - g_shGridSize.xy;
                product9 = 1.0 / fxo_size_g_shGrid3D(0u).z * float4(0.5, 1.5, 2.5, 6.5);

                float4 shGrid3DSample = g_shGrid3D.SampleLevel(g_SH3DSml_shared, float3(sum13, product9.w), 0.0);
                bool2 condition2 = sum13 < 0.0;
                bool condition3 = condition2.y || condition2.x;
                bool2 condition4 = 1.0 < sum13;

                blended = lerp(saturate((sum9.y - shGrid3DSample.w) * g_shGridFade), 1.0, condition4.y || condition4.x
                    || condition3 ? 1.0 : 0.0);
            }

            value10 = value9.yw * 0x10000u + value9.xz;

            if (ParticleTransformMode == 0)
            {
                value11 = transformed1.w;
            }
            else
            {
                value11 = transformed.w;
            }

            if (ShGridQuality != 3)
            {
                value12 = lerp(g_shGrid3D.SampleLevel(g_SH3DSml_shared, float3(sum13, product9.x), 0.0), g_sh9[0],
                    blended);
            }
            else
            {
                value12 = g_sh9[0];
            }

            if (ShGridQuality != 3)
            {
                value13 = lerp(g_shGrid3D.SampleLevel(g_SH3DSml_shared, float3(sum13, product9.y), 0.0), g_sh9[1],
                    blended);
            }
            else
            {
                value13 = g_sh9[1];
            }

            if (ShGridQuality != 3)
            {
                value14 = lerp(g_shGrid3D.SampleLevel(g_SH3DSml_shared, float3(sum13, product9.z), 0.0), g_sh9[2],
                    blended);
            }
            else
            {
                value14 = g_sh9[2];
            }

            value15 = value8.yw * 0x10000u + value8.xz;

            if (ParticleTransformMode == 0)
            {
                value16 = transformed1.w;
            }
            else
            {
                value16 = transformed.w;
            }

            value17 = domainLocation.z * vertices[2].field9
                + (domainLocation.x * vertices[0].field9 + domainLocation.y * vertices[1].field9);

            if (ParticleTransformMode == 0)
            {
                value19 = factor * vertices[0].field3.w;
            }
            else
            {
                value19 = vertices[0].field3.w;
            }

            value20 = vertices[0].field2.xzw;
            value23 = saturate(vertices[0].field4.z);
            value24 = g_cameraDir * (dotProduct1 * 2.0) + direction1;
            value26 = pow(saturate(dot(normalize(sum9 - g_cameraPos.xyz), -g_sunLight.m_dir)), sum12) * value7
                * vertices[0].field7.y;

            if (ParticleTransformMode != 0)
            {
                sum6 = transformed.x;
                sum8 = transformed.z;
            }

            value18 = vertices[0].field3.xyz;
            value21 = vertices[0].field4.xw;

            if (ParticleTransparencyMode == 0)
            {
                value22 = asfloat(f32tof16(saturate(vertices[0].field4.y)) * 0x10000u
                    + f32tof16(saturate(product / g_visTunnelParticlesParams.workingDistance)));
            }
            else
            {
                value22 = vertices[0].field4.y;
            }

            value25 = vertices[0].field7.xzw;

            if (ParticleTransformMode != 0)
            {
                sum7 = transformed.y;
            }
        }
        else
        {
            value10 = 0xffffffffu;
            value7 = -1.0;
            value11 = -1.0;
            value12 = -1.0;
            value13 = -1.0;
            value14 = -1.0;
            value15 = 0xffffffffu;
            value16 = -1.0;
            value17 = -1.0;
            value19 = -1.0;
            value20 = -1.0;
            value23 = -1.0;
            value24 = -1.0;
            value26 = -1.0;
            direction1 = -1.0;
            sum6 = -1.0;
            sum8 = -1.0;
            value18 = -1.0;
            value21 = -1.0;
            value22 = -1.0;
            value25 = -1.0;
            sum7 = -1.0;
        }

        float3 direction5 = normalize(direction1);

        value43 = f16tof32(value15);
        value44 = f16tof32(value15 >> 16u);

        float value46 = f16tof32(value10.y);

        value45 = f16tof32(value10 >> 16u);

        float product25 = value7 * value45.x;
        float product26 = value7 * value44.x;
        float product27 = value7 * value43.y;
        float dotProduct5 = dot(direction5, -g_sunLight.m_dir);
        float product28 = dotProduct5 * -1.0;

        value49 = max(dot(value14, float4(1.0, direction5.yzx)), 0.0001);
        product33 = value43.x * max(dot(value12, float4(1.0, direction5.yzx)), 0.0001);
        product34 = value43.x * max(dot(value13, float4(1.0, direction5.yzx)), 0.0001);
        product35 = (saturate(dotProduct5) * product25
            + (product26 * (1.0 - pow(saturate(product28), value46 + 0.0001)) + product27)) * product32;
    }
    else
    {
        float2 sum14 = domainLocation.z * vertices[2].field8.xy
            + (domainLocation.x * vertices[0].field8.xy + domainLocation.y * vertices[1].field8.xy);
        float3 sum17 = direction2 * (vertices[0].field2.y - vertices[0].field2.x) + vertices[0].field0;
        bool condition6 = 0.0 < g_asmParams.x;

        sum26 = 0.0001 + vertices[0].field7.w;

        uint4 value35 = f32tof16(vertices[0].field5);

        value36 = f32tof16(vertices[0].field6.yzw);
        value47 = f16tof32(value35.yw * 0x10000u + value35.xz);
        value48 = f16tof32(value35.yw & 65535u);

        float sum30 = f16tof32(value36.z * 0x10000u + value36.y) + 0.0001;
        float sum15;
        float2 product15;

        if (ParticleTransformMode != 2)
        {
            sum15 = domainLocation.z * vertices[2].field8.z
                + (domainLocation.x * vertices[0].field8.z + domainLocation.y * vertices[1].field8.z);

            if (ParticleTransformMode == 1)
            {
                product15 = sum14 * abs(vertices[0].field1.x);
            }
        }

        if (ParticleTransparencyMode == 0)
        {
            vectorLength = length(sum16);
            product10 = vectorLength * g_lodCameraPos.w;
        }

        float product11, value28;
        float2 product12, product13, product14;
        float3 direction3;

        if (ParticleTransformMode == 2)
        {
            bool condition5 = vertices[0].field1.x < 0.0;
            int value27 = 0.0 < vertices[0].field1.x ? 1 : 0;

            product11 = float(value27 + (condition5 ? -1 : 0))
                * sqrt(1.0 - min(dot(vertices[0].field1.yz, vertices[0].field1.yz), 1.0));

            float3 sum18 = sum17 - g_cameraPos.xyz;
            float dotProduct3 = dot(sum18, float3(product11, vertices[0].field1.yz));
            float2 sum19 = sum18.yz - dotProduct3 * vertices[0].field1.yz;

            direction3 = normalize(float3(sum19.y, sum18.x - dotProduct3 * product11, sum19.x));
            product12 = vertices[0].field1.yz * direction3.xy;
            product13 = direction3.yz * vertices[0].field1.yz;
            product14 = sum14.y * vertices[0].field1.yz;
        }
        else if (ParticleTransformMode == 1)
        {
            value28 = product15.x;
        }

        float value29;

        if (ParticleTransformMode == 2)
        {
            value28 = (product13.y - product12.x) * sum14.x + sum14.y * product11;
        }
        else if (ParticleTransformMode == 1)
        {
            value29 = product15.y;
        }

        float value30;

        if (ParticleTransformMode == 2)
        {
            value29 = (direction3.x * product11 - product12.y) * sum14.x + product14.x;
        }
        else if (ParticleTransformMode == 1)
        {
            value30 = sum15 * abs(vertices[0].field1.x);
        }

        if (ParticleTransformMode == 2)
        {
            value30 = (product13.x - product11 * direction3.z) * sum14.x + product14.y;
        }

        float value31;

        if (ParticleTransformMode != 0)
        {
            transformed3 = mul(float4(float3(value28 + sum17.x, value29 + sum17.y, value30 + sum17.z), 1.0),
                g_viewProjMat);
        }
        else
        {
            float ratio1 = abs(vertices[0].field1.x) / g_lodCameraPos.w;
            float2 product16 = sum14 * ratio1;

            transformed4 = mul(float4(sum17, 1.0), g_viewProjMat);
            sum20 = product16.x * g_aspect_ratio + transformed4.x;
            sum21 = product16.y + transformed4.y;
            factor2 = saturate((transformed4.w - vertices[0].field2.z) / (vertices[0].field2.w - vertices[0].field2.z));
            sum22 = sum15 * ratio1 + transformed4.z - transformed4.w * (0.0001 >= factor2 ? 1.0 : 0.0);
            value31 = transformed4.w;
        }

        float3 value32;

        if (ParticleTransformMode != 0)
        {
            value31 = transformed3.w;
        }
        else
        {
            value32 = mul(float3(sum20, sum21, sum22), (float3x3)g_invViewProjMat);
        }

        if (ParticleTransformMode != 0)
        {
            value32 = mul(transformed3.xyz, (float3x3)g_invViewProjMat);
        }

        sum23 = value31 * g_invViewProjMat[3].xyz + value32;

        float product17;

        if (condition6)
        {
            float3 transformed5 = mul(float4(sum23, 1.0), g_asmDistantIndexTexMat).xyz;
            float4 asmDistantIndexTextureSample1 = tex2Dlod(g_asmDistantIndexSampler,
                float4(transformed5.xy, 0.0, 0.0));
            float2 sum24 = floor(abs(asmDistantIndexTextureSample1.w)) * g_asmParams.xy * transformed5.xy
                + asmDistantIndexTextureSample1.xy;
            float sum25 = transformed5.z + asmDistantIndexTextureSample1.z;
            float4 factor3 = saturate(g_asmParams.xyxy * float4(-0.6, -0.6, 0.6, 0.0) + sum24.xyxy);
            float asmDepthAtlasTextureSample2 = g_asmDepthAtlasTexture.SampleCmpLevelZero(SS_ASMDEPTHATLASSAMPLERLINEAR_shared, factor3.xy, sum25);
            float asmDepthAtlasTextureSample3 = g_asmDepthAtlasTexture.SampleCmpLevelZero(SS_ASMDEPTHATLASSAMPLERLINEAR_shared, factor3.zw, sum25);

            product17 = (g_asmDepthAtlasTexture.SampleCmpLevelZero(SS_ASMDEPTHATLASSAMPLERLINEAR_shared,
                saturate(g_asmParams.xy * float2(0.0, 0.6) + sum24), sum25)
                + (asmDepthAtlasTextureSample3 + asmDepthAtlasTextureSample2)) * 0.33333334;

            if (CloudsShadowMode != 0)
            {
                float product18 = tex2Dlod(g_cloudsShadowMap0SmlSampler,
                    float4(mul(float4(sum23, 1.0), g_cloudsShadowProjMat0).xy, 0.0, 0.0)).w * g_cloudsShadowParams.x;
                float value33;

                if (CloudsShadowMode == 1)
                {
                    value33 = saturate(product18);
                }
                else
                {
                    value33 = saturate(product18
                        + tex2Dlod(g_cloudsShadowMap1SmlSampler,
                        float4(mul(float4(sum23, 1.0), g_cloudsShadowProjMat1).xy, 0.0, 0.0)).w
                        * g_cloudsShadowParams.y);
                }

                product17 *= 1.0 - value33;
            }
        }
        else
        {
            product17 = 0.0;
        }

        value34 = condition6 ? product17 : 1.0;
        direction4 = normalize(sum23.yzx
            - (g_cameraDir.yzx * (abs(vertices[0].field1.x) * vertices[0].field6.x) + sum17.yzx));
        dotProduct4 = dot(direction4.zxy, -g_cameraDir);

        float product29 = value34 * f16tof32(value36.x);
        float product30 = value34 * value48.x;
        float product31 = value34 * value47.y;
        float dotProduct6 = dot(direction4.zxy, -g_sunLight.m_dir);

        product38 = (saturate(dotProduct6) * product29
            + (product30 * (1.0 - pow(saturate(dotProduct6 * -1.0), sum30)) + product31)) * product32;

        float blended1;
        float2 sum27;
        float4 product19, value37;

        if (ShGridQuality != 3)
        {
            sum27 = sum23.xz * g_shGridSize.zw - g_shGridSize.xy;
            product19 = 1.0 / fxo_size_g_shGrid3D(0u).z * float4(0.5, 1.5, 2.5, 6.5);

            float4 shGrid3DSample1 = g_shGrid3D.SampleLevel(g_SH3DSml_shared, float3(sum27, product19.w), 0.0);
            bool2 condition7 = sum27 < 0.0;
            bool condition8 = condition7.y || condition7.x;
            bool2 condition9 = 1.0 < sum27;

            blended1 = lerp(saturate((sum23.y - shGrid3DSample1.w) * g_shGridFade), 1.0, condition9.y || condition9.x
                || condition8 ? 1.0 : 0.0);
            value37 = lerp(g_shGrid3D.SampleLevel(g_SH3DSml_shared, float3(sum27, product19.x), 0.0), g_sh9[0],
                blended1);
        }
        else
        {
            value37 = g_sh9[0];
        }

        float4 value38;

        if (ShGridQuality != 3)
        {
            value38 = lerp(g_shGrid3D.SampleLevel(g_SH3DSml_shared, float3(sum27, product19.y), 0.0), g_sh9[1],
                blended1);
        }
        else
        {
            value38 = g_sh9[1];
        }

        float4 value39;

        if (ShGridQuality != 3)
        {
            value39 = lerp(g_shGrid3D.SampleLevel(g_SH3DSml_shared, float3(sum27, product19.z), 0.0), g_sh9[2],
                blended1);
        }
        else
        {
            value39 = g_sh9[2];
        }

        value50 = max(dot(value39, float4(1.0, direction4)), 0.0001);
        product36 = value47.x * max(dot(value37, float4(1.0, direction4)), 0.0001);
        product37 = value47.x * max(dot(value38, float4(1.0, direction4)), 0.0001);
    }

    if (g_volumetricFogParams.fogEnabled != 0u)
    {
        if (OffscreenMode == 1 || ParticleTransparencyMode == 1)
        {
            vectorLength = length(sum16);
        }

        float3 transformed6 = mul(float4(vertices[0].field0, 1.0), g_jitteredViewProjMat).xyw;
        float2 factor5 = saturate(transformed6.xy / transformed6.z * float2(0.5, -0.5) + 0.5);
        float value42 = float(g_volumetricFogParams.fogTextureDepth);
        float sum29 = vectorLength / g_volumetricFogParams.fogDistance * value42 / g_volumetricFogParams.curveCConst
            + 1.0;
        float4 volumetricFogTextureSample = g_volumetricFogTexture.SampleLevel(SS_FILTER_LINEAR_ADDRESS_CLAMP_shared,
            float3(factor5, saturate(log2(sum29) * g_volumetricFogParams.curvePConst * 1.0000002 / value42)), 0.0);

        product24 = product24 * volumetricFogTextureSample.w + volumetricFogTextureSample.xyz;
        sum28 *= volumetricFogTextureSample.w;
    }

    if (OffscreenMode != 1 && ParticleTransformMode == 0)
    {
        output.field0 = float4(sum20, sum21, sum22, transformed4.w);
    }
    else if (OffscreenMode != 1)
    {
        output.field0 = transformed3;
    }
    else
    {
        output.field0 = float4(sum6, sum7, sum8, value16);
        output.field1 = value17;
    }

    if (OffscreenMode != 1)
    {
        output.field1 = domainLocation.z * vertices[2].field9
            + (domainLocation.x * vertices[0].field9 + domainLocation.y * vertices[1].field9);
    }

    output.field2 = float4(condition10 ? product24 * g_localFogForwardParams.w + g_localFogForwardParams.xyz
        : product24, condition10 ? sum28 * g_localFogForwardParams.w : sum28);

    if (OffscreenMode != 1)
    {
        output.field3.xyz = vertices[0].field3.xyz;
    }
    else
    {
        output.field3.xyz = value18;
        output.field3.w = value19;
    }

    if (OffscreenMode != 1 && ParticleTransformMode == 0)
    {
        output.field3.w = factor2 * vertices[0].field3.w;
    }
    else if (OffscreenMode != 1)
    {
        output.field3.w = vertices[0].field3.w;
    }

    if (OffscreenMode != 1)
    {
        output.field4 = float4(vertices[0].field2.xzw, f16tof32(value36.z & 65535u));
    }
    else
    {
        output.field4 = float4(value20, value45.y);
        output.field5.y = value22;
    }

    if (OffscreenMode != 1 && ParticleTransparencyMode == 0)
    {
        output.field5.y = asfloat(f32tof16(saturate(vertices[0].field4.y)) * 0x10000u
            + f32tof16(saturate(product10 / g_visTunnelParticlesParams.workingDistance)));
    }
    else if (OffscreenMode != 1)
    {
        output.field5.y = vertices[0].field4.y;
    }

    if (OffscreenMode != 1)
    {
        output.field5.xzw = float3(vertices[0].field4.x, saturate(vertices[0].field4.z), vertices[0].field4.w);
    }
    else
    {
        output.field5.xzw = float3(value21.x, value23, value21.y);
        output.field6.xyz = direction1;
    }

    if (OffscreenMode != 1)
    {
        output.field6.xyz = direction4.zxy;

        if (ParticleTransformMode == 0)
        {
            output.field6.w = transformed4.w;
        }
        else
        {
            output.field6.w = transformed3.w;
        }
    }
    else
    {
        output.field6.w = value11;
        output.field7 = value24;
    }

    if (OffscreenMode != 1)
    {
        output.field7 = g_cameraDir * (dotProduct4 * 2.0) + direction4.zxy;
        output.field8 = float4(vertices[0].field7.x, value34
            * pow(saturate(dot(normalize(sum23 - g_cameraPos.xyz), -g_sunLight.m_dir)), sum26) * vertices[0].field7.y,
            vertices[0].field7.zw);
    }
    else
    {
        output.field8 = float4(value25.x, value26, value25.yz);
        output.field9 = float3(value44.y + (product35.x + product33), value44.y + (product35.y + product34), value44.y
            + (product35.z + value43.x * value49));
    }

    if (OffscreenMode != 1)
    {
        output.field9 = float3(value48.y + (product38.x + product36), value48.y + (product38.y + product37), value48.y
            + (product38.z + value47.x * value50));
    }

    return output;
}

PS_OUTPUT fxo_entry16(VS_OUTPUT input, uniform int OffscreenMode, uniform int ParticleQuality,
    uniform int ParticleTransformMode, uniform int ParticleTransparencyMode)
{
    PS_OUTPUT output;
    float4 diffuseMapSample = tex2D(ColorSampler, input.texcoord0.xy);
    uint4 value35 = input.texcoord6.xxxy & uint4(31744u, 1023u, 0x80000000u, 31744u);
    uint value36 = value35.y >> 8u;
    bool condition10 = value36 != 0u;
    uint value37 = condition10 ? value36 : value35.y;
    uint value38 = value37 >> 4u;
    int2 value39 = condition10 ? int2(8, 12) : int2(0, 4);
    bool condition11 = value38 != 0u;
    int value40 = condition11 ? value39.y : value39.x;
    uint value41 = condition11 ? value38 : value37;
    uint value42 = value41 >> 2u;
    bool condition12 = value42 != 0u;
    int value43 = condition12 ? value40 + 2 : value40;
    bool2 condition14 = value35.xw == 31744u;
    uint2 value47 = input.texcoord6.xy >> 16u;
    uint2 value48 = value47 << 13u & 0x7fe000u;
    uint2 value49 = input.texcoord6.xy << 13u & 0x7fe000u;
    uint2 value50 = input.texcoord6.xy << 16u & 0x80000000u;
    uint2 value51 = condition14 ? value49 + 0x7f800000u : (input.texcoord6.xy >> 10u << 23u & 0xf800000u) + 0x38000000u
        + value49;
    uint4 value53 = value47.xxyy & uint4(31744u, 1023u, 31744u, 1023u);
    uint2 value54 = value53.yw >> 8u;
    bool2 condition15 = value54 != 0u;
    uint2 value55 = condition15 ? value54 : value53.yw;
    uint2 value56 = value55 >> 4u;
    bool2 condition16 = value56 != 0u;
    uint2 value57 = condition16 ? value56 : value55;
    int4 value58 = condition15.xxyy ? int4(8, 12, 8, 12) : int4(0, 4, 0, 4);
    int2 value59 = condition16 ? value58.yw : value58.xz;
    uint2 value60 = value57 >> 2u;
    bool2 condition17 = value60 != 0u;
    int2 value61 = condition17 ? value59 + 2 : value59;
    bool2 condition19 = value53.xz == 31744u;
    uint2 value65 = condition19 ? value48 + 0x7f800000u : (value47 >> 10u << 23u & 0xf800000u) + 0x38000000u + value48;
    bool4 condition18 = value53 != 0u;
    int2 value62 = condition18.yw ? 10 - ((condition17 ? value60 : value57) >> 1u != 0u ? value61 + 1 : value61) : 11;
    int2 value63 = value62 << 23;
    int2 value64 = int2(value53.yw) << value62;
    uint2 value66 = (condition18.xz ? value65
        : uint2(condition18.yw ? 947912704 - value63 + (value64 << 13 & 8380416) : 0)) & 0x7fffe000u;
    uint3 value67 = input.texcoord6.yyw & uint3(1023u, 0x80000000u, 0x80000000u);
    uint value71 = value67.x >> 8u;
    bool condition22 = value71 != 0u;
    uint value72 = condition22 ? value71 : value67.x;
    uint value73 = value72 >> 4u;
    bool condition23 = value73 != 0u;
    uint value74 = condition23 ? value73 : value72;
    int2 value75 = condition22 ? int2(8, 12) : int2(0, 4);
    int value76 = condition23 ? value75.y : value75.x;
    uint value77 = value74 >> 2u;
    bool condition24 = value77 != 0u;
    int value78 = condition24 ? value76 + 2 : value76;
    bool condition25 = value67.x != 0u;
    int value79 = condition25 ? 10 - ((condition24 ? value77 : value74) >> 1u != 0u ? value78 + 1 : value78) : 11;
    int value80 = condition25 ? 947912704 - (value79 << 23) + (int(value67.x) << value79 << 13 & 8380416) : 0;
    bool3 condition13 = value35.xyw != 0u;
    int value44 = condition13.y ? 10 - ((condition12 ? value42 : value41) >> 1u != 0u ? value43 + 1 : value43) : 11;
    int value45 = int(value35.y) << value44;
    int value46 = 947912704 - (value44 << 23);
    uint2 value52 = value50 + ((condition13.xz ? value51
        : uint2(uint(condition13.y ? value46 + (value45 << 13 & 8380416) : 0), uint(value80))) & 0x7fffe000u);
    uint value81 = value66.y + value67.y;
    uint value83 = input.texcoord6.w >> 16u;
    uint2 value85 = value83 & uint2(31744u, 1023u);
    uint value87 = value85.y >> 8u;
    bool condition27 = value87 != 0u;
    uint value89 = condition27 ? value87 : value85.y;
    uint value91 = value89 >> 4u;
    bool condition29 = value91 != 0u;
    uint value93 = condition29 ? value91 : value89;
    int2 value95 = condition27 ? int2(8, 12) : int2(0, 4);
    int value97 = condition29 ? value95.y : value95.x;
    uint value99 = value93 >> 2u;
    bool condition31 = value99 != 0u;
    int value101 = condition31 ? value97 + 2 : value97;
    bool condition35 = value85.x == 31744u;
    uint value109 = value83 << 13u & 0x7fe000u;
    uint value111 = condition35 ? value109 + 0x7f800000u : (value83 >> 10u << 23u & 0xf800000u) + 0x38000000u
        + value109;
    bool2 condition33 = value85 != 0u;
    int value103 = condition33.y ? 10 - ((condition31 ? value99 : value93) >> 1u != 0u ? value101 + 1 : value101) : 11;
    int value106 = condition33.y ? 947912704 - (value103 << 23) + (int(value85.y) << value103 << 13 & 8380416) : 0;
    float product6 = asfloat(value52.y) * input.texcoord8.w;
    float product9 = asfloat(value35.z + value66.x) * input.texcoord8.w;
    float3 product10 = g_HDRParams.y * g_sunLight.m_color.xyz;
    float3 product12;
    float4 diffuseMapXyzw;

    if (ParticleQuality == 3 || ParticleQuality == 4)
    {
        diffuseMapXyzw = lerp(diffuseMapSample, tex2D(ColorSampler, input.texcoord0.zw), input.texcoord3.z);

        if (ParticleQuality == 4)
        {
            float dotProduct1 = dot(normalize(input.texcoord5), -g_sunLight.m_dir);

            product12 = pow(saturate(dotProduct1), input.texcoord9.z + 0.0001)
                * saturate(input.texcoord9.x - diffuseMapXyzw.w) * input.texcoord9.y * product10;
        }
    }

    float product5, dotProduct, product8;
    float3 direction;
    uint value124;

    if (ParticleQuality == 2 || ParticleQuality == 3 || ParticleQuality == 4)
    {
        direction = normalize(input.texcoord4.xyz);

        uint2 value68 = input.texcoord6.zw & uint2(0x80000000u, 31744u);
        bool condition20 = value68.y == 31744u;
        uint value69 = input.texcoord6.w << 13u & 0x7fe000u;
        uint value70 = input.texcoord6.w << 16u & 0x80000000u;
        bool condition21 = value68.y != 0u;
        uint value82 = input.texcoord6.z >> 16u;
        uint2 value84 = value82 & uint2(31744u, 1023u);
        uint value86 = value84.y >> 8u;
        bool condition26 = value86 != 0u;
        uint value88 = condition26 ? value86 : value84.y;
        uint value90 = value88 >> 4u;
        bool condition28 = value90 != 0u;
        uint value92 = condition28 ? value90 : value88;
        int2 value94 = condition26 ? int2(8, 12) : int2(0, 4);
        int value96 = condition28 ? value94.y : value94.x;
        uint value98 = value92 >> 2u;
        bool condition30 = value98 != 0u;
        int value100 = condition30 ? value96 + 2 : value96;
        bool condition34 = value84.x == 31744u;
        uint value107 = value82 << 13u & 0x7fe000u;
        uint value108 = condition20 ? value69 + 0x7f800000u : (input.texcoord6.w >> 10u << 23u & 0xf800000u)
            + 0x38000000u + value69;
        uint value110 = condition34 ? value107 + 0x7f800000u : (value82 >> 10u << 23u & 0xf800000u) + 0x38000000u
            + value107;
        bool2 condition32 = value84 != 0u;
        int value102 = condition32.y ? 10 - ((condition30 ? value98 : value92) >> 1u != 0u ? value100 + 1 : value100)
            : 11;
        int value104 = 947912704 - (value102 << 23);
        int value105 = int(value84.y) << value102 << 13;
        uint value112 = input.texcoord6.w & 1023u;
        uint value113 = value112 >> 8u;
        bool condition36 = value113 != 0u;
        uint value114 = condition36 ? value113 : value112;
        uint value115 = value114 >> 4u;
        bool condition37 = value115 != 0u;
        uint value116 = condition37 ? value115 : value114;
        int2 value117 = condition36 ? int2(8, 12) : int2(0, 4);
        int value118 = condition37 ? value117.y : value117.x;
        uint value119 = value116 >> 2u;
        bool condition38 = value119 != 0u;
        int value120 = condition38 ? value118 + 2 : value118;
        bool condition39 = value112 != 0u;
        int value121 = condition39 ? 10 - ((condition38 ? value119 : value116) >> 1u != 0u ? value120 + 1 : value120)
            : 11;
        int value122 = int(value112) << value121;
        int value123 = 947912704 - (value121 << 23);

        value124 = value70 + ((condition21 ? value108 : uint(condition39 ? value123 + (value122 << 13 & 8380416) : 0))
            & 0x7fffe000u);
        product5 = asfloat(value68.x
            + ((condition32.x ? value110 : uint(condition32.y ? value104 + (value105 & 8380416) : 0)) & 0x7fffe000u))
            * input.texcoord8.w;
        dotProduct = dot(direction, -g_sunLight.m_dir);
        product8 = dotProduct * -1.0;
    }

    if (ParticleQuality == 5 || ParticleQuality == 0 || ParticleQuality == 1 || ParticleQuality == 2)
    {
        diffuseMapXyzw = diffuseMapSample;
    }

    float4 product = diffuseMapXyzw * input.color0;
    float3 product7 = product.xyz * product.xyz
        * (0.5 < asfloat(value67.z + ((condition33.x ? value111 : uint(value106)) & 0x7fffe000u))
        ? g_envLumMultipliers.y : 1.0);
    float value125;

    if (ParticleQuality == 5 || ParticleQuality == 0 || ParticleQuality == 1)
    {
        value125 = product9 + product6;
    }
    else
    {
        value125 = saturate(dotProduct) * product5
            + (product9 * (1.0 - pow(saturate(product8), asfloat(value124) + 0.0001)) + product6);
    }

    float value126;

    if (ParticleQuality == 5 || ParticleQuality == 0 || ParticleQuality == 1)
    {
        value126 = input.normal0.x;
    }
    else
    {
        value126 = dot(input.normal0, float4(1.0, direction.yzx));
    }

    float value127;

    if (ParticleQuality == 5 || ParticleQuality == 0 || ParticleQuality == 1)
    {
        value127 = input.binormal0.x;
    }
    else
    {
        value127 = dot(input.binormal0, float4(1.0, direction.yzx));
    }

    float value128;

    if (ParticleQuality == 5 || ParticleQuality == 0 || ParticleQuality == 1)
    {
        value128 = input.tangent0.x;
    }
    else
    {
        value128 = dot(input.tangent0, float4(1.0, direction.yzx));
    }

    float3 product11 = value125 * product10;
    float sum1 = asfloat(value81) + (product11.x + asfloat(value52.x) * max(value126, 0.0001));
    float sum2 = asfloat(value81) + (product11.y + asfloat(value52.x) * max(value127, 0.0001));
    float sum3 = asfloat(value81) + (product11.z + asfloat(value52.x) * max(value128, 0.0001));

    if (ParticleQuality == 4)
    {
        sum1 += product12.x;
        sum2 += product12.y;
        sum3 += product12.z;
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
    else if (OffscreenMode != 1 || ParticleTransparencyMode == 0)
    {
        product2 = product.w;
    }

    float product4;
    float2 product3;

    if (ParticleTransparencyMode == 0)
    {
        uint value1 = asuint(input.texcoord3.y) & 65535u;
        uint value2 = asuint(input.texcoord3.y) >> 16u;
        uint2 value3 = asuint(input.texcoord3.y) & uint2(31744u, 1023u);
        uint2 value4 = value2 & uint2(31744u, 1023u);
        uint value5 = value3.y >> 8u;
        uint value6 = value4.y >> 8u;
        bool condition = value5 != 0u;
        uint value7 = condition ? value5 : value3.y;
        bool condition1 = value6 != 0u;
        uint value8 = condition1 ? value6 : value4.y;
        uint value9 = value7 >> 4u;
        uint value10 = value8 >> 4u;
        bool condition2 = value9 != 0u;
        uint value11 = condition2 ? value9 : value7;
        bool condition3 = value10 != 0u;
        uint value12 = condition3 ? value10 : value8;
        int2 value13 = condition ? int2(8, 12) : int2(0, 4);
        int2 value14 = condition1 ? int2(8, 12) : int2(0, 4);
        int value15 = condition2 ? value13.y : value13.x;
        int value16 = condition3 ? value14.y : value14.x;
        uint value17 = value11 >> 2u;
        uint value18 = value12 >> 2u;
        bool condition4 = value17 != 0u;
        bool condition5 = value18 != 0u;
        int value19 = condition4 ? value15 + 2 : value15;
        int value20 = condition5 ? value16 + 2 : value16;
        bool condition8 = value3.x == 31744u;
        bool condition9 = value4.x == 31744u;
        uint value27 = value1 << 13u & 0x7fe000u;
        uint value28 = value2 << 13u & 0x7fe000u;
        uint value29 = value1 << 16u & 0x80000000u;
        uint value30 = value2 << 16u & 0x80000000u;
        uint value31 = condition8 ? value27 + 0x7f800000u : (value1 >> 10u << 23u & 0xf800000u) + 0x38000000u + value27;
        uint value32 = condition9 ? value28 + 0x7f800000u : (value2 >> 10u << 23u & 0xf800000u) + 0x38000000u + value28;
        bool2 condition6 = value3 != 0u;
        int value21 = condition6.y ? 10 - ((condition4 ? value17 : value11) >> 1u != 0u ? value19 + 1 : value19) : 11;
        int value23 = int(value3.y) << value21;
        int value25 = 947912704 - (value21 << 23);
        bool2 condition7 = value4 != 0u;
        int value22 = condition7.y ? 10 - ((condition5 ? value18 : value12) >> 1u != 0u ? value20 + 1 : value20) : 11;
        int value24 = int(value4.y) << value22;
        int value26 = 947912704 - (value22 << 23);
        uint value33 = value29 + ((condition6.x ? value31
            : uint(condition6.y ? value25 + (value23 << 13 & 8380416) : 0)) & 0x7fffe000u);
        uint value34 = value30 + ((condition7.x ? value32
            : uint(condition7.y ? value26 + (value24 << 13 & 8380416) : 0)) & 0x7fffe000u);

        product3 = input.sv_position0.xy * g_screen.zw;

        float2 ratio = (product3 / g_DRRParams.xy - 0.5)
            / (pow(1.0 - asfloat(value33), g_visTunnelParticlesParams.opacityPower)
            * g_visTunnelParticlesParams.nearConeRadius + g_visTunnelParticlesParams.farConeRadius);
        float4 visTunnelParticlesTexSample = tex2D(g_visTunnelParticlesSampler,
            float2(min(g_screen.w * g_screen.x, g_visTunnelParticlesParams.maxAspectRatio) * ratio.x + 0.5, ratio.y
            + 0.5));

        product4 = product2 * max(saturate(asfloat(value33)),
            max(max(asfloat(value34), g_visTunnelParticlesParams.minimumFade),
            min(pow(visTunnelParticlesTexSample.w, g_visTunnelParticlesParams.screenSpaceFactor), 1.0)));

        if (product4 < 0.0001)
        {
            discard;
        }

        if (OffscreenMode == 1)
        {
            if (0.5 < tex2Dlod(g_particlesScalerRTSampler, float4(float2(0.5, 0.5), 0.0, 0.0)).x)
            {
                if (-1 != 0)
                {
                    discard;
                }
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
    else if (product2 < input.texcoord3.y)
    {
        discard;
    }

    if (ParticleTransparencyMode == 0)
    {
        if (ParticleQuality == 1 || ParticleQuality == 2 || ParticleQuality == 3 || ParticleQuality == 4)
        {
            float sum = input.texcoord2.x * 2.0;
            float value129;

            if (ParticleQuality == 1)
            {
                value129 = input.texcoord4.w;
            }
            else
            {
                value129 = (1.0 - diffuseMapXyzw.w) * input.texcoord2.x + input.texcoord4.w;
            }

            product4 *= saturate(1.0 / sum
                * (abs(tex2Dlod(g_hierarchicalZMapSampler, float4(product3, 0.0, OffscreenMode != 1 ? 0.0 : 1.0)).x)
                * g_farNearPlane.x - value129));
        }

        product2 = saturate(product4 * input.texcoord3.x);
        product7 *= product4;
    }

    float product13 = product7.x * sum1;
    float product14 = product7.y * sum2;
    float product15 = product7.z * sum3;

    if (OffscreenMode != 1)
    {
        product2 = floor(product2 * 250.0) * 0.004;
    }

    float3 value130;

    if (ParticleQuality != 5 && ParticleTransparencyMode == 0)
    {
        value130 = product2 * input.texcoord1.xyz;
    }
    else if (ParticleQuality != 5)
    {
        value130 = input.texcoord1.xyz;
    }

    if (ParticleQuality != 5)
    {
        output.sv_target0.xyz = float3(product13 * input.texcoord1.w + value130.x, product14 * input.texcoord1.w
            + value130.y, product15 * input.texcoord1.w + value130.z);
    }
    else
    {
        output.sv_target0.xyz = float3(product13, product14, product15);
    }

    if (OffscreenMode != 1 || ParticleTransformMode != 0 || ParticleTransparencyMode == 0)
    {
        output.sv_target0.w = product2;
    }
    else
    {
        output.sv_target0.w = product.w;
    }

    if (OffscreenMode != 1 || ParticleTransformMode != 0 || ParticleTransparencyMode == 0)
    {
        output.sv_target1 = product2;
    }
    else
    {
        output.sv_target1 = product.w;
    }

    return output;
}

VS_OUTPUT fxo_entry17(VS_INPUT input, uniform int ParticleQuality, uniform int ParticleTransformMode,
    uniform int ParticleTransparencyMode, uniform int ShGridQuality)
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
    uint value19 = asuint(input.texcoord3.w) >> 16u & 32768u;
    int value20 = 113 - int(asuint(input.texcoord3.w) >> 23u & 255u);
    uint4 value21 = asuint(input.texcoord3.zwww) & uint4(0x7f800000u, 0x7fffffu, 0x7fffffffu, 0x7f800000u);
    uint value22 = value20 < 24 ? value21.y + 0x800000u >> uint(value20) : 0u;
    uint value23 = 0x47ffe000u < value21.z ? 31743u : value21.z < 0x38800000u ? value22 >> 13u : value21.z
        + 0xc8000000u >> 13u;
    uint value24 = (asuint(input.texcoord3.w) >> 13u | asuint(input.texcoord3.w) >> 3u | asuint(input.texcoord3.w))
        & 1023u;
    bool2 condition2 = value21.xw == 0x7f800000u;
    uint value25 = value19 + ((condition2.y ? (value21.y != 0u ? value24 + 31744u : 31744u) : value23) & 32767u) << 16u;
    uint value26 = asuint(input.texcoord3.z) >> 16u & 32768u;
    int value27 = 113 - int(asuint(input.texcoord3.z) >> 23u & 255u);
    uint4 value28 = asuint(input.texcoord3.yyzz) & uint4(0x7fffffffu, 0x7f800000u, 0x7fffffu, 0x7fffffffu);
    uint value29 = (value27 < 24 ? value28.z + 0x800000u >> uint(value27) : 0u) >> 13u;
    uint2 value30 = value28.xw + 0xc8000000u >> 13u;
    bool2 condition3 = value28.xw < 0x38800000u;
    uint value32 = (asuint(input.texcoord3.z) >> 13u | asuint(input.texcoord3.z) >> 3u | asuint(input.texcoord3.z))
        & 1023u;
    uint value34 = asuint(input.texcoord4.w) >> 16u & 32768u;
    int value35 = 113 - int(asuint(input.texcoord4.w) >> 23u & 255u);
    uint4 value36 = asuint(input.texcoord4.zwww) & uint4(0x7f800000u, 0x7fffffu, 0x7fffffffu, 0x7f800000u);
    uint value37 = value35 < 24 ? value36.y + 0x800000u >> uint(value35) : 0u;
    uint value38 = 0x47ffe000u < value36.z ? 31743u : value36.z < 0x38800000u ? value37 >> 13u : value36.z
        + 0xc8000000u >> 13u;
    uint value39 = (asuint(input.texcoord4.w) >> 13u | asuint(input.texcoord4.w) >> 3u | asuint(input.texcoord4.w))
        & 1023u;
    bool2 condition4 = value36.xw == 0x7f800000u;
    uint value40 = value34 + ((condition4.y ? (value36.y != 0u ? value39 + 31744u : 31744u) : value38) & 32767u) << 16u;
    uint value41 = asuint(input.texcoord4.z) >> 16u & 32768u;
    int value42 = 113 - int(asuint(input.texcoord4.z) >> 23u & 255u);
    uint4 value43 = asuint(input.texcoord4.yyzz) & uint4(0x7fffffffu, 0x7f800000u, 0x7fffffu, 0x7fffffffu);
    uint value44 = (value42 < 24 ? value43.z + 0x800000u >> uint(value42) : 0u) >> 13u;
    uint2 value45 = value43.xw + 0xc8000000u >> 13u;
    bool2 condition5 = value43.xw < 0x38800000u;
    uint value47 = (asuint(input.texcoord4.z) >> 13u | asuint(input.texcoord4.z) >> 3u | asuint(input.texcoord4.z))
        & 1023u;
    uint value52 = asuint(input.texcoord3.y) >> 16u & 32768u;
    int value53 = 113 - int(asuint(input.texcoord3.y) >> 23u & 255u);
    uint4 value54 = asuint(input.texcoord3.xxxy) & uint4(0x7fffffu, 0x7fffffffu, 0x7f800000u, 0x7fffffu);
    uint2 value55 = value54.xw + 0x800000u;
    uint2 value31 = 0x47ffe000u < value28.xw ? 31743u : condition3
        ? uint2((value53 < 24 ? value55.y >> uint(value53) : 0u) >> 13u, value29) : value30;
    uint value33 = value25 + (value26
        + ((condition2.x ? (value28.z != 0u ? value32 + 31744u : 31744u) : value31.y) & 32767u));
    uint value56 = ((asuint(input.texcoord3.y) >> 13u | asuint(input.texcoord3.y) >> 3u | asuint(input.texcoord3.y))
        & 1023u) + 31744u;
    uint value59 = asuint(input.texcoord3.x) >> 16u & 32768u;
    int value60 = 113 - int(asuint(input.texcoord3.x) >> 23u & 255u);
    uint value61 = value60 < 24 ? value55.x >> uint(value60) : 0u;
    uint value62 = 0x47ffe000u < value54.y ? 31743u : value54.y < 0x38800000u ? value61 >> 13u : value54.y
        + 0xc8000000u >> 13u;
    uint value63 = asuint(input.texcoord3.x) >> 13u;
    uint2 value57 = value54.xw != 0u
        ? uint2(((value63 | asuint(input.texcoord3.x) >> 3u | asuint(input.texcoord3.x)) & 1023u) + 31744u, value56)
        : 31744u;
    uint value58 = (value28.y == 0x7f800000u ? value57.y : value31.x) & 32767u;
    uint value64 = (value52 + value58 << 16u) + (value59 + ((value54.z == 0x7f800000u ? value57.x : value62) & 32767u));
    uint value65 = asuint(input.texcoord4.y) >> 16u & 32768u;
    int value66 = 113 - int(asuint(input.texcoord4.y) >> 23u & 255u);
    uint4 value67 = asuint(input.texcoord4.xxxy) & uint4(0x7fffffu, 0x7fffffffu, 0x7f800000u, 0x7fffffu);
    uint2 value68 = value67.xw + 0x800000u;
    uint2 value46 = 0x47ffe000u < value43.xw ? 31743u : condition5
        ? uint2((value66 < 24 ? value68.y >> uint(value66) : 0u) >> 13u, value44) : value45;
    uint value48 = value40 + (value41
        + ((condition4.x ? (value43.z != 0u ? value47 + 31744u : 31744u) : value46.y) & 32767u));
    uint value69 = ((asuint(input.texcoord4.y) >> 13u | asuint(input.texcoord4.y) >> 3u | asuint(input.texcoord4.y))
        & 1023u) + 31744u;
    uint value72 = asuint(input.texcoord4.x) >> 16u & 32768u;
    int value73 = 113 - int(asuint(input.texcoord4.x) >> 23u & 255u);
    uint value74 = value73 < 24 ? value68.x >> uint(value73) : 0u;
    uint value75 = 0x47ffe000u < value67.y ? 31743u : value67.y < 0x38800000u ? value74 >> 13u : value67.y
        + 0xc8000000u >> 13u;
    uint value76 = asuint(input.texcoord4.x) >> 13u;
    uint2 value70 = value67.xw != 0u
        ? uint2(((value76 | asuint(input.texcoord4.x) >> 3u | asuint(input.texcoord4.x)) & 1023u) + 31744u, value69)
        : 31744u;
    uint value71 = (value43.y == 0x7f800000u ? value70.y : value46.x) & 32767u;

    output.texcoord0 = input.tangent0.xyxy * input.color1.xyxy + input.texcoord7;
    output.color0.xyz = input.color0.xyz;
    output.texcoord2 = input.texcoord1.xzw;
    output.texcoord3.xzw = float3(input.texcoord2.x, saturate(input.texcoord2.z), input.texcoord2.w);
    output.texcoord6 = uint4(value64, value33, (value65 + value71 << 16u)
        + (value72 + ((value67.z == 0x7f800000u ? value70.x : value75) & 32767u)), value48);
    output.texcoord9.xzw = input.texcoord5.xzw;

    float product;
    float2 product1, product4, product5;
    float3 direction1;

    if (ParticleTransformMode == 2)
    {
        bool condition = input.texcoord0.x < 0.0;
        int value = 0.0 < input.texcoord0.x ? 1 : 0;

        product = sqrt(1.0 - min(dot(input.texcoord0.yz, input.texcoord0.yz), 1.0))
            * float(value + (condition ? -1 : 0));
        product1 = input.texcoord0.yz * sum1.y;

        float3 sum4 = sum3 - g_cameraPos.xyz;
        float dotProduct1 = dot(sum4, float3(product, input.texcoord0.yz));
        float2 sum5 = sum4.yz - dotProduct1 * input.texcoord0.yz;

        direction1 = normalize(float3(sum5.y, sum4.x - dotProduct1 * product, sum5.x));
        product4 = input.texcoord0.yz * direction1.xy;
        product5 = direction1.yz * input.texcoord0.yz;
    }

    bool condition6;
    float sum10;
    float3 product11;
    float4 product6;

    if (ParticleQuality != 5)
    {
        float dotProduct = dot(sum, sum);
        float4 factor3 = saturate((input.position0.xzxz - g_fogParams.m_innerBB) * g_fogParams.m_outerBB);
        float2 value49 = max(factor3.yw, factor3.xz);
        float value50 = 0.0 != g_fogParams.m_colorEdgeFog.w
            ? saturate((g_fogParams.m_scatterStartEnabled.z - input.position0.y * 0.001)
            * g_fogParams.m_scatterStartEnabled.w) * max(value49.y, value49.x) : 0.0;
        float product7 = (0.001 < abs(sum.y) ? sum.y : 0.001) * g_fogParams.m_densityHeightFalloffDistance.y;
        float ratio1 = (1.0 - exp2(-product7)) * g_fogParamsView.x / product7;
        float product8 = dotProduct * rsqrt(dotProduct);
        float3 product9 = pow(saturate(dot(direction, -g_sunLight.m_dir)),
            max(g_fogParams.m_scatterColorSunExp.w, 0.0001)) * g_fogParams.m_scatterColorSunExp.xyz;
        float product10 = max(product8 - g_fogParams.m_scatterStartEnabled.x, 0.0) * ratio1;
        float blended = lerp(1.0
            - min(exp2(-(max(product8 - g_fogParams.m_densityHeightFalloffDistance.z, 0.0) * ratio1)), 1.0), 1.0,
            value50);

        product11 = (g_fogParams.m_colorEdgeFog.xyz * blended + lerp(1.0 - min(exp2(-product10), 1.0), 1.0, value50)
            * product9) * g_fogParams.m_scatterStartEnabled.y;
        sum10 = 1.0 - blended * g_fogParams.m_scatterStartEnabled.y;
        condition6 = 0.0 != g_localFogForwardEnable.x;

        if ((ParticleQuality == 3 || ParticleQuality == 4) && ShGridQuality != 3)
        {
            product6 = 1.0 / fxo_size_g_shGrid3D(0u).z * float4(0.5, 1.5, 2.5, 6.5);
        }
    }

    bool condition1;
    float vectorLength;
    uint value12, value17, value18, value13;
    uint3 value15;

    if (ParticleTransparencyMode == 0)
    {
        vectorLength = length(sum);

        float factor = saturate(vectorLength * g_lodCameraPos.w / g_visTunnelParticlesParams.workingDistance);
        uint value6 = asuint(factor) >> 16u & 32768u;
        int value7 = 113 - int(asuint(factor) >> 23u & 255u);
        uint3 value8 = asuint(factor) & uint3(0x7fffffu, 0x7fffffffu, 0x7f800000u);
        uint value9 = value7 < 24 ? value8.x + 0x800000u >> uint(value7) : 0u;
        uint value10 = 0x47ffe000u < value8.y ? 31743u : value8.y < 0x38800000u ? value9 >> 13u : value8.y
            + 0xc8000000u >> 13u;
        uint value11 = (asuint(factor) | (asuint(factor) >> 13u | asuint(factor) >> 3u)) & 1023u;

        value12 = value6 + ((value8.z == 0x7f800000u ? (value8.x != 0u ? value11 + 31744u : 31744u) : value10)
            & 32767u);

        float factor2 = saturate(input.texcoord2.y);

        value13 = asuint(factor2) >> 16u & 32768u;

        int value14 = 113 - int(asuint(factor2) >> 23u & 255u);

        value15 = asuint(factor2) & uint3(0x7fffffu, 0x7fffffffu, 0x7f800000u);

        uint value16 = value14 < 24 ? value15.x + 0x800000u >> uint(value14) : 0u;

        value17 = 0x47ffe000u < value15.y ? 31743u : value15.y < 0x38800000u ? value16 >> 13u : value15.y
            + 0xc8000000u >> 13u;
        value18 = ((asuint(factor2) | (asuint(factor2) >> 13u | asuint(factor2) >> 3u)) & 1023u) + 31744u;
        condition1 = value15.x != 0u;
    }

    float sum2, value2;
    float2 product2;

    if (ParticleTransformMode != 2)
    {
        sum2 = input.binormal0.z * input.color1.y + (input.normal0.z * input.color1.x + input.texcoord6.z);

        if (ParticleTransformMode == 1)
        {
            product2 = sum1 * abs(input.texcoord0.x);
            value2 = product2.x;
        }
    }
    else
    {
        value2 = (product5.y - product4.x) * sum1.x + product * sum1.y;
    }

    float value3;

    if (ParticleTransformMode == 1)
    {
        value3 = product2.y;
    }
    else if (ParticleTransformMode == 2)
    {
        value3 = (direction1.x * product - product4.y) * sum1.x + product1.x;
    }

    float value4;

    if (ParticleTransformMode == 1)
    {
        value4 = sum2 * abs(input.texcoord0.x);
    }
    else if (ParticleTransformMode == 2)
    {
        value4 = (product5.x - product * direction1.z) * sum1.x + product1.y;
    }

    float value5, factor1, sum7, sum8, sum6;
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
        factor1 = saturate((transformed1.w - input.texcoord1.z) / (input.texcoord1.w - input.texcoord1.z));
        sum6 = transformed1.x + product3.x * g_aspect_ratio;
        sum7 = transformed1.y + product3.y;
        sum8 = transformed1.z + sum2 * ratio - transformed1.w * (0.0001 >= factor1 ? 1.0 : 0.0);
        value5 = transformed1.w;
    }

    float3 value77;

    if (ParticleTransformMode != 0)
    {
        value5 = transformed.w;
    }
    else
    {
        value77 = mul(float3(sum6, sum7, sum8), (float3x3)g_invViewProjMat);
    }

    if (ParticleTransformMode != 0)
    {
        value77 = mul(transformed.xyz, (float3x3)g_invViewProjMat);
    }

    float3 sum12 = value5 * g_invViewProjMat[3].xyz + value77;

    if (ParticleTransformMode == 0)
    {
        output.sv_position0 = float4(sum6, sum7, sum8, transformed1.w);
    }
    else
    {
        output.sv_position0 = transformed;
        output.color0.w = input.color0.w;
    }

    if (ParticleTransformMode == 0)
    {
        output.color0.w = factor1 * input.color0.w;
    }

    if (ParticleTransparencyMode == 0)
    {
        output.texcoord3.y = asfloat((value13
            + ((value15.z == 0x7f800000u ? (condition1 ? value18 : 31744u) : value17) & 32767u) << 16u) + value12);
    }
    else
    {
        output.texcoord3.y = input.texcoord2.y;
    }

    if (ParticleTransformMode == 0)
    {
        output.texcoord4.w = transformed1.w;
    }
    else
    {
        output.texcoord4.w = transformed.w;
    }

    output.texcoord8.xyz = sum12;

    float sum9, value79;

    if (ParticleQuality == 4)
    {
        sum9 = input.texcoord5.w + 0.0001;

        bool condition9 = 0.0 < g_asmParams.x;
        float value78;

        if (condition9)
        {
            float3 transformed3 = mul(float4(sum12, 1.0), g_asmDistantIndexTexMat).xyz;
            float4 asmDistantIndexTextureSample = tex2Dlod(g_asmDistantIndexSampler, float4(transformed3.xy, 0.0, 0.0));
            float2 sum14 = floor(abs(asmDistantIndexTextureSample.w)) * g_asmParams.xy * transformed3.xy
                + asmDistantIndexTextureSample.xy;
            float sum15 = transformed3.z + asmDistantIndexTextureSample.z;
            float4 factor5 = saturate(g_asmParams.xyxy * float4(-0.6, -0.6, 0.6, 0.0) + sum14.xyxy);
            float asmDepthAtlasTextureSample = g_asmDepthAtlasTexture.SampleCmpLevelZero(SS_ASMDEPTHATLASSAMPLERLINEAR_shared, factor5.xy, sum15);
            float asmDepthAtlasTextureSample1 = g_asmDepthAtlasTexture.SampleCmpLevelZero(SS_ASMDEPTHATLASSAMPLERLINEAR_shared, factor5.zw, sum15);

            value78 = (g_asmDepthAtlasTexture.SampleCmpLevelZero(SS_ASMDEPTHATLASSAMPLERLINEAR_shared,
                saturate(g_asmParams.xy * float2(0.0, 0.6) + sum14), sum15)
                + (asmDepthAtlasTextureSample + asmDepthAtlasTextureSample1)) * 0.33333334;
        }
        else
        {
            value78 = 0.0;
        }

        value79 = condition9 ? value78 : 1.0;
    }

    float blended1, dotProduct2;
    float2 sum13;
    float3 direction2;

    if (ParticleQuality != 5)
    {
        if (g_volumetricFogParams.fogEnabled != 0u)
        {
            if (ParticleTransparencyMode == 1)
            {
                vectorLength = length(sum);
            }

            float3 transformed2 = mul(float4(input.position0, 1.0), g_jitteredViewProjMat).xyw;
            float2 factor4 = saturate(transformed2.xy / transformed2.z * float2(0.5, -0.5) + 0.5);
            float value51 = float(g_volumetricFogParams.fogTextureDepth);
            float sum11 = value51 * (vectorLength / g_volumetricFogParams.fogDistance)
                / g_volumetricFogParams.curveCConst + 1.0;
            float4 volumetricFogTextureSample = g_volumetricFogTexture.SampleLevel(SS_FILTER_LINEAR_ADDRESS_CLAMP_shared, float3(factor4, saturate(log2(sum11) * g_volumetricFogParams.curvePConst * 1.0000002 / value51)), 0.0);

            product11 = product11 * volumetricFogTextureSample.w + volumetricFogTextureSample.xyz;
            sum10 *= volumetricFogTextureSample.w;
        }

        if ((ParticleQuality == 3 || ParticleQuality == 4) && ShGridQuality != 3)
        {
            sum13 = sum12.xz * g_shGridSize.zw - g_shGridSize.xy;

            float4 shGrid3DSample = g_shGrid3D.SampleLevel(g_SH3DSml_shared, float3(sum13, product6.w), 0.0);
            bool2 condition7 = sum13 < 0.0;
            bool condition10 = condition7.y || condition7.x;
            bool2 condition8 = 1.0 < sum13;

            blended1 = lerp(saturate((sum12.y - shGrid3DSample.w) * g_shGridFade), 1.0, condition10 || condition8.y
                || condition8.x ? 1.0 : 0.0);
        }

        if (ParticleQuality == 2 || ParticleQuality == 3 || ParticleQuality == 4)
        {
            direction2 = normalize(sum12 - (g_cameraDir * (abs(input.texcoord0.x) * input.texcoord4.x) + sum3));

            if (ParticleQuality == 4)
            {
                dotProduct2 = dot(direction2, -g_cameraDir);
            }
        }

        output.texcoord1 = float4(condition6 ? product11 * g_localFogForwardParams.w + g_localFogForwardParams.xyz
            : product11, condition6 ? sum10 * g_localFogForwardParams.w : sum10);
    }
    else
    {
        output.texcoord1 = 0.0;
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
        output.texcoord8.w = value79;
    }

    if (ParticleQuality != 4)
    {
        output.texcoord8.w = 1.0;
        output.texcoord9.y = input.texcoord5.y;
    }
    else
    {
        output.texcoord9.y = pow(saturate(dot(normalize(sum12 - g_cameraPos.xyz), -g_sunLight.m_dir)), sum9) * value79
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

PS_OUTPUT_1 fxo_entry18(VS_OUTPUT input, uniform bool EnableClusteredShading, uniform int ParticleQuality,
    uniform int ParticleTransformMode, uniform int ParticleTransparencyMode)
{
    PS_OUTPUT_1 output;
    float4 diffuseMapSample = tex2D(ColorSampler, input.texcoord0.xy);
    float2 product3 = input.sv_position0.xy * g_screen.zw;
    float2 value3 = f16tof32(input.texcoord6.xy);
    float3 value5 = f16tof32(input.texcoord6.xyw >> 16u);
    float product6 = value3.y * input.texcoord8.w;
    float product9 = value5.x * input.texcoord8.w;
    float3 product10 = g_HDRParams.y * g_sunLight.m_color.xyz;
    float2 product24 = rcp(g_DRRParams.xy) * product3;
    float value30 = input.texcoord3.x < 0.001 ? 0.001 : 0.0;
    float4 opticalDepthSample = g_opticalDepth.SampleLevel(SS_FILTER_LINEAR_ADDRESS_CLAMP_shared, product24, 0.0);
    float value35;

    if (opticalDepthSample.x != 0.0)
    {
        float sum27 = log2(max(input.sv_position0.w, 0.1) * 10.0) * 0.15051499 - 1.0;
        float4 blended = lerp(g_moments.SampleLevel(SS_FILTER_LINEAR_ADDRESS_CLAMP_shared, product24, 0.0)
            / max(opticalDepthSample.x, 0.001), float4(0.0, 0.0675, 0.0, 0.0675), 0.01);
        float3 sum28 = blended.zyw - blended.xxy * blended.yxy;
        float ratio2 = 1.0 / sum28.y;
        float product25 = ratio2 * sum28.x;
        float sum29 = sum27 - blended.x;
        float product26 = sum28.y / dot(float2(-sum28.x, sum28.z), sum28.xy)
            * (sum27 * sum27 - (product25 * sum29 + blended.y));
        float sum30 = sum29 * ratio2 - product25 * product26;
        float ratio3 = sum30 / product26;
        float product27 = ratio3 * -0.5;
        float value31 = sqrt(max(product27 * product27 - (1.0 - dot(float2(sum30, product26), blended.xy)) / product26,
            0.0));
        float product28 = ratio3 * -0.5;
        float sum31 = product28 - value31;
        float sum32 = product28 + value31;
        bool condition6 = sum32 < sum27;
        bool condition7 = sum31 < sum27;
        float value32 = condition6 ? sum31 : condition7 ? sum27 : 0.0;
        int value33 = condition6 ? 1065353216 : condition7 && false ? -1 : 0;
        float value34 = condition6 ? 1.0 : condition7 ? 1.0 : 0.0;
        float sum33 = value32 * sum32 + blended.y - blended.x * (sum32 + value32);
        float product29 = (sum27 - sum31) * (sum32 - (condition6 ? sum27 : condition7 ? sum31 : 0.0));

        value35 = min(exp2(opticalDepthSample.x * -saturate(value34 * (sum33 / product29) + asfloat(value33))
            * 1.442695), 1.0);
    }
    else
    {
        value35 = 1.0;
    }

    float3 product23;
    float4 diffuseMapXyzw;

    if (ParticleQuality == 3 || ParticleQuality == 4)
    {
        diffuseMapXyzw = lerp(diffuseMapSample, tex2D(ColorSampler, input.texcoord0.zw), input.texcoord3.z);

        if (ParticleQuality == 4)
        {
            float dotProduct2 = dot(normalize(input.texcoord5), -g_sunLight.m_dir);

            product23 = pow(saturate(dotProduct2), input.texcoord9.z + 0.0001)
                * saturate(input.texcoord9.x - diffuseMapXyzw.w) * input.texcoord9.y * product10;
        }
    }

    float value4, product5, dotProduct, product8;
    float3 direction;

    if (EnableClusteredShading || ParticleQuality == 2 || ParticleQuality == 3 || ParticleQuality == 4)
    {
        direction = normalize(input.texcoord4.xyz);

        if (ParticleQuality == 2 || ParticleQuality == 3 || ParticleQuality == 4)
        {
            value4 = f16tof32(input.texcoord6.w);
            product5 = f16tof32(input.texcoord6.z >> 16u) * input.texcoord8.w;
            dotProduct = dot(direction, -g_sunLight.m_dir);
            product8 = dotProduct * -1.0;
        }
    }

    if (ParticleQuality == 5 || ParticleQuality == 0 || ParticleQuality == 1 || ParticleQuality == 2)
    {
        diffuseMapXyzw = diffuseMapSample;
    }

    float4 product = diffuseMapXyzw * input.color0;
    float3 product7 = product.xyz * product.xyz * (0.5 < value5.z ? g_envLumMultipliers.y : 1.0);
    float value6;

    if (ParticleQuality == 5 || ParticleQuality == 0 || ParticleQuality == 1)
    {
        value6 = product9 + product6;
    }
    else
    {
        value6 = saturate(dotProduct) * product5
            + (product9 * (1.0 - pow(saturate(product8), value4 + 0.0001)) + product6);
    }

    float value7;

    if (ParticleQuality == 5 || ParticleQuality == 0 || ParticleQuality == 1)
    {
        value7 = input.normal0.x;
    }
    else
    {
        value7 = dot(input.normal0, float4(1.0, direction.yzx));
    }

    float value8;

    if (ParticleQuality == 5 || ParticleQuality == 0 || ParticleQuality == 1)
    {
        value8 = input.binormal0.x;
    }
    else
    {
        value8 = dot(input.binormal0, float4(1.0, direction.yzx));
    }

    float value9;

    if (ParticleQuality == 5 || ParticleQuality == 0 || ParticleQuality == 1)
    {
        value9 = input.tangent0.x;
    }
    else
    {
        value9 = dot(input.tangent0, float4(1.0, direction.yzx));
    }

    float3 product11 = value6 * product10;
    float sum1 = value5.y + (product11.x + value3.x * max(value7, 0.0001));
    float sum2 = value5.y + (product11.y + value3.x * max(value8, 0.0001));
    float sum3 = value5.y + (product11.z + value3.x * max(value9, 0.0001));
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

    float product4;

    if (ParticleTransparencyMode == 0)
    {
        float value1 = f16tof32(asuint(input.texcoord3.y) & 65535u);
        float value2 = f16tof32(asuint(input.texcoord3.y) >> 16u);
        float2 ratio = (product3 / g_DRRParams.xy - 0.5)
            / (pow(1.0 - value1, g_visTunnelParticlesParams.opacityPower) * g_visTunnelParticlesParams.nearConeRadius
            + g_visTunnelParticlesParams.farConeRadius);
        float4 visTunnelParticlesTexSample = tex2D(g_visTunnelParticlesSampler,
            float2(min(g_screen.w * g_screen.x, g_visTunnelParticlesParams.maxAspectRatio) * ratio.x + 0.5, ratio.y
            + 0.5));

        product4 = product2 * max(saturate(value1),
            max(max(value2, g_visTunnelParticlesParams.minimumFade),
            min(pow(visTunnelParticlesTexSample.w, g_visTunnelParticlesParams.screenSpaceFactor), 1.0)));

        if (product4 < 0.0001)
        {
            discard;
        }

        if (ParticleQuality == 1 || ParticleQuality == 2 || ParticleQuality == 3 || ParticleQuality == 4)
        {
            float sum = input.texcoord2.x * 2.0;
            float value36;

            if (ParticleQuality == 1)
            {
                value36 = input.texcoord4.w;
            }
            else
            {
                value36 = (1.0 - diffuseMapXyzw.w) * input.texcoord2.x + input.texcoord4.w;
            }

            product4 *= saturate(rcp(sum)
                * (abs(tex2Dlod(g_hierarchicalZMapSampler, float4(product3, 0.0, 0.0)).x) * g_farNearPlane.x
                - value36));
        }

        product2 = saturate(product4 * input.texcoord3.x);
    }
    else if (ParticleTransformMode == 0)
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

    if (EnableClusteredShading)
    {
        float3 transformed = mul(float4(input.texcoord8.xyz, 1.0), g_jitteredViewProjMat).xyw;
        float2 sum4 = transformed.xy / transformed.z * float2(0.5, -0.5) + 0.5;
        float sum5 = g_clusterShadingParams.z * 0.06 + 1.0;
        float product12 = rcp(log2(sum5) * 0.6931472) * log2(input.texcoord4.w * 0.06 + 1.0) * 0.6931472;
        uint4 localLightsFrustumSample = g_localLightsFrustum.Load(int4(int2(sum4 * g_clusterShadingParams.xy),
            int(uint(saturate(product12) * 16.0)), 0));
        uint value10 = localLightsFrustumSample.x & 0x3ffffu;
        uint value11 = localLightsFrustumSample.x >> 18u & 127u;
        uint value12 = localLightsFrustumSample.x >> 25u;
        uint index = 0u;
        float3 value13 = 0.0;

        [loop]
        while (index < value11)
        {
            uint lightIndexList = g_lightIndexList[value10 + index];
            float3 sum6 = g_globalOmniLights[lightIndexList].position.xyz - input.texcoord8.xyz;
            float dotProduct1 = dot(sum6.yxz, sum6.yxz);
            float vectorLength = length(sum6.yxz);
            float3 direction1 = normalize(sum6.yxz);
            float colour = g_globalOmniLights[lightIndexList].colour.w;
            float position = g_globalOmniLights[lightIndexList].position.w;
            float factor1 = saturate(vectorLength < 0.6666667 * colour ? 1.0 / dotProduct1 : position * vectorLength
                - position * colour);
            float lightmaskParams = g_globalOmniLights[lightIndexList].lightmaskParams.x;
            uint value14 = asuint(lightmaskParams) >> 16u;
            uint value15 = 65535u & asuint(lightmaskParams);

            if (value14 != 65535u)
            {
                float sum7 = 1.5707963 - abs(direction1.x) * 0.156583;
                float value16 = sqrt(1.0 - abs(direction1.x));
                bool2 condition = 0.0 < direction1.xz;
                float value17 = condition.x ? sum7 * value16 : 3.1415925 - sum7 * value16;
                bool condition1 = abs(direction1.z) < abs(direction1.y);
                float2 product13 = direction1.yz * rcp(direction1.zy);
                float value18 = condition1 ? product13.y : product13.x;
                float sum8 = 1.0584 - abs(value18) * 0.273;
                float2 value19 = condition.y ? float2(3.1415925, 1.5707963) : float2(-3.1415925, -1.5707963);
                float sum9 = value18 * sum8 + (direction1.y < 0.0 ? value19.x : 0.0);
                float sum10 = value19.y - value18 * sum8;

                factor1 *= g_lightMaskTexture2DArray.SampleLevel(SS_FILTER_LINEAR_ADDRESS_CLAMP_shared,
                    float3(value17 * 0.3183099, (condition1 ? sum9 : sum10) * 0.15915495 + 0.5, float(value14)), 0.0).x;
            }

            if (value15 != 65535u)
            {
                bool4 condition2 = abs(sum6.xxyy) >= abs(sum6.yzxz);
                float3 ratio1 = rcp(abs(sum6));
                bool2 condition3 = condition2.yw && condition2.xz;
                float4 product14 = sum6.zyxz * ratio1.xxyy;
                float2 sum11 = (condition3.x ? product14.xy : condition3.y ? product14.zw : sum6.xy * ratio1.z) * 0.5
                    + 0.5;
                float lightmaskParams1 = g_globalOmniLights[lightIndexList].lightmaskParams.y;
                float value20 = float(65535u & asuint(lightmaskParams1));
                float product15 = sum11.x * float(asuint(lightmaskParams1) >> 16u);
                float2 lightmaskParams2 = g_globalOmniLights[lightIndexList].lightmaskParams.zw;

                factor1 *= g_lightMaskTexture2DArray.SampleLevel(SS_FILTER_LINEAR_ADDRESS_WRAP_shared,
                    float3(product15 * 0.01 + lightmaskParams2.x, sum11.y * value20 * 0.01 + lightmaskParams2.y,
                    float(value15)), 0.0).x;
            }

            index += 1u;
            value13 += factor1 * max(dot(direction, direction1.yxz), 0.0)
                * g_globalOmniLights[lightIndexList].colour.xyz;
        }

        uint value21 = value10 + value11;
        uint index1 = 0u;

        [loop]
        while (index1 < value12)
        {
            uint lightIndexList1 = g_lightIndexList[value21 + index1];
            float3 sum12 = g_globalSpotLights[lightIndexList1].position.xyz - input.texcoord8.xyz;
            float vectorLength1 = length(sum12);
            float3 direction2 = normalize(sum12);
            float3 orientation = g_globalSpotLights[lightIndexList1].orientation.xyz;
            float2 product16 = 0.0 * orientation.yz;
            float2 product17 = orientation.xz * 0.0;
            float orientation1 = g_globalSpotLights[lightIndexList1].orientation.w;
            float product18 = orientation1 * 0.0;
            float sum13 = product18 + (product17.y - orientation.x);
            float sum14 = orientation1 + (product17.x - product16.x);
            float sum15 = product18 + (orientation.y - product16.y);
            float sum16 = (orientation.y * sum14 - sum13 * orientation.z) * 2.0 + 0.0;
            float sum17 = (orientation.z * sum15 - sum14 * orientation.x) * 2.0 + 0.0;
            float sum18 = (orientation.x * sum13 - sum15 * orientation.y) * 2.0 + 1.0;
            float attenuation = g_globalSpotLights[lightIndexList1].attenuation.y;
            float attenuation1 = g_globalSpotLights[lightIndexList1].attenuation.x;
            float value22 = vectorLength1 < 0.6666667 * attenuation ? 1.0 / dot(sum12, sum12) : attenuation1
                * vectorLength1 - attenuation * attenuation1;
            float attenuation2 = g_globalSpotLights[lightIndexList1].attenuation.z;
            float product19 = saturate(value22)
                * saturate((dot(float3(-sum16, -sum17, -sum18), direction2) - attenuation2) / (1.0 - attenuation2));
            float lightmaskParams3 = g_globalSpotLights[lightIndexList1].lightmaskParams.x;
            uint value23 = asuint(lightmaskParams3) >> 16u;
            uint value24 = 65535u & asuint(lightmaskParams3);

            if (value23 != 65535u)
            {
                float3 sum19 = orientation1 * sum12 + (-orientation.yzx * sum12.zxy - sum12.yzx * -orientation.zxy);
                float3 direction3 = normalize((-orientation * sum19.yzx - sum19 * -orientation.yzx) * 2.0 + sum12.zxy);
                float sum20 = 1.5707963 - abs(direction3.x) * 0.156583;
                float value25 = sqrt(1.0 - abs(direction3.x));
                bool2 condition4 = 0.0 < direction3.xy;
                float value26 = condition4.x ? sum20 * value25 : 3.1415925 - sum20 * value25;
                bool condition5 = abs(direction3.y) < abs(direction3.z);
                float2 product20 = direction3.yz * rcp(direction3.zy);
                float value27 = condition5 ? product20.x : product20.y;
                float sum21 = 1.0584 - abs(value27) * 0.273;
                float2 value28 = condition4.y ? float2(3.1415925, 1.5707963) : float2(-3.1415925, -1.5707963);
                float sum22 = value27 * sum21 + (direction3.z < 0.0 ? value28.x : 0.0);
                float sum23 = value28.y - value27 * sum21;

                product19 *= g_lightMaskTexture2DArray.SampleLevel(SS_FILTER_LINEAR_ADDRESS_CLAMP_shared,
                    float3(1.0 - value26 * 0.3183099, (condition5 ? sum22 : sum23) * 0.15915495 + 0.5, float(value23)),
                    0.0).x;
            }

            if (value24 != 65535u)
            {
                float product21 = 1.1 * g_globalSpotLights[lightIndexList1].attenuation.w;
                float3 sum24 = orientation1 * sum12 + (-orientation.yzx * sum12.zxy - sum12.yzx * -orientation.zxy);
                float3 sum25 = (-orientation * sum24.yzx - sum24 * -orientation.yzx) * 2.0 + sum12.zxy;
                float2 sum26 = 0.5 - rcp(rcp(attenuation) * sum25.x) * (rcp(product21) * sum25.yz) * 0.5;
                float lightmaskParams4 = g_globalSpotLights[lightIndexList1].lightmaskParams.y;
                float value29 = float(65535u & asuint(lightmaskParams4));
                float product22 = sum26.x * float(asuint(lightmaskParams4) >> 16u);
                float2 lightmaskParams5 = g_globalSpotLights[lightIndexList1].lightmaskParams.zw;

                product19 *= g_lightMaskTexture2DArray.SampleLevel(SS_FILTER_LINEAR_ADDRESS_WRAP_shared,
                    float3(product22 * 0.01 + lightmaskParams5.x, sum26.y * value29 * 0.01 + lightmaskParams5.y,
                    float(value24)), 0.0).x;
            }

            index1 += 1u;
            value13 += product19 * max(dot(direction, direction2), 0.0)
                * g_globalSpotLights[lightIndexList1].colour.xyz;
        }

        sum1 += value13.x;
        sum2 += value13.y;
        sum3 += value13.z;
    }

    if (ParticleQuality == 4)
    {
        sum1 += product23.x;
        sum2 += product23.y;
        sum3 += product23.z;
    }

    if (ParticleTransparencyMode == 0)
    {
        product7 *= product4;
    }

    float product30 = sum1 * product7.x;
    float product31 = sum2 * product7.y;
    float product32 = sum3 * product7.z;
    float3 value37;

    if (ParticleQuality != 5 && ParticleTransparencyMode == 0)
    {
        value37 = product2 * input.texcoord1.xyz;
    }
    else if (ParticleQuality != 5)
    {
        value37 = input.texcoord1.xyz;
    }

    float value38;

    if (ParticleQuality != 5)
    {
        value38 = max(value30, product2);
        product30 = product30 * input.texcoord1.w + value37.x;
        product31 = product31 * input.texcoord1.w + value37.y;
        product32 = product32 * input.texcoord1.w + value37.z;
    }
    else
    {
        value38 = max(product2, value30);

        if (value38 - 0.00001 < 0.0)
        {
            discard;
        }
    }

    float product33 = value38 * value35;

    output.sv_target0 = float4(product30 * value35, product31 * value35, product32 * value35, product33);
    output.sv_target1 = float2(-(log2(1.0 - min(value38, 0.9980469)) * 0.6931472), product33);

    if (ParticleQuality != 5)
    {
        if (value38 - 0.00001 < 0.0)
        {
            discard;
        }
    }

    return output;
}

VS_OUTPUT fxo_entry19(VS_INPUT input, uniform int ParticleTransformMode, uniform int ParticleTransparencyMode)
{
    VS_OUTPUT output;
    float2 sum = input.binormal0.xy * input.color1.y + (input.normal0.xy * input.color1.x + input.texcoord6.xy);
    float3 sum2 = input.position0 - g_cameraPos.xyz;
    float dotProduct = dot(sum2, sum2);
    float3 direction = normalize(sum2);
    float3 sum3 = direction * (input.texcoord1.y - input.texcoord1.x) + input.position0;
    uint4 value6 = f32tof16(input.texcoord3);
    uint4 value7 = f32tof16(input.texcoord4);
    float4 factor1 = saturate((input.position0.xzxz - g_fogParams.m_innerBB) * g_fogParams.m_outerBB);
    float2 value8 = max(factor1.yw, factor1.xz);
    float value9 = 0.0 != g_fogParams.m_colorEdgeFog.w
        ? saturate((g_fogParams.m_scatterStartEnabled.z - input.position0.y * 0.001)
        * g_fogParams.m_scatterStartEnabled.w) * max(value8.y, value8.x) : 0.0;
    float product7 = (0.001 < abs(sum2.y) ? sum2.y : 0.001) * g_fogParams.m_densityHeightFalloffDistance.y;
    float ratio1 = (1.0 - exp2(-product7)) * g_fogParamsView.x / product7;
    float product8 = dotProduct * rsqrt(dotProduct);
    float3 product9 = pow(saturate(dot(direction, -g_sunLight.m_dir)), max(g_fogParams.m_scatterColorSunExp.w, 0.0001))
        * g_fogParams.m_scatterColorSunExp.xyz;
    float product10 = max(product8 - g_fogParams.m_scatterStartEnabled.x, 0.0) * ratio1;
    float blended = lerp(1.0
        - min(exp2(-(ratio1 * max(product8 - g_fogParams.m_densityHeightFalloffDistance.z, 0.0))), 1.0), 1.0, value9);
    float3 product11 = (g_fogParams.m_colorEdgeFog.xyz * blended + lerp(1.0 - min(exp2(-product10), 1.0), 1.0, value9)
        * product9) * g_fogParams.m_scatterStartEnabled.y;
    float sum9 = 1.0 - blended * g_fogParams.m_scatterStartEnabled.y;
    bool condition1 = 0.0 != g_localFogForwardEnable.x;

    output.texcoord0 = input.tangent0.xyxy * input.color1.xyxy + input.texcoord7;
    output.color0.xyz = input.color0.xyz;
    output.texcoord2 = input.texcoord1.xzw;
    output.texcoord3.xzw = float3(input.texcoord2.x, saturate(input.texcoord2.z), input.texcoord2.w);
    output.texcoord4.xyz = float3(0.0, 1.0, 0.0);
    output.texcoord5 = 0.0;
    output.texcoord6 = uint4(value6.yw * 0x10000u + value6.xz, value7.yw * 0x10000u + value7.xz);
    output.texcoord9 = input.texcoord5;
    output.normal0 = g_sh9[0];
    output.binormal0 = g_sh9[1];
    output.tangent0 = g_sh9[2];

    float sum1;
    float2 product5;

    if (ParticleTransformMode != 2)
    {
        sum1 = input.binormal0.z * input.color1.y + (input.normal0.z * input.color1.x + input.texcoord6.z);

        if (ParticleTransformMode == 1)
        {
            product5 = sum * abs(input.texcoord0.x);
        }
    }

    float product, vectorLength;

    if (ParticleTransparencyMode == 0)
    {
        vectorLength = length(sum2);
        product = vectorLength * g_lodCameraPos.w;
    }

    float product1, value1;
    float2 product2, product3, product4;
    float3 direction1;

    if (ParticleTransformMode == 2)
    {
        bool condition = input.texcoord0.x < 0.0;
        int value = 0.0 < input.texcoord0.x ? 1 : 0;

        product1 = float(value + (condition ? -1 : 0))
            * sqrt(1.0 - min(dot(input.texcoord0.yz, input.texcoord0.yz), 1.0));

        float3 sum4 = sum3 - g_cameraPos.xyz;
        float dotProduct1 = dot(sum4, float3(product1, input.texcoord0.yz));
        float2 sum5 = sum4.yz - dotProduct1 * input.texcoord0.yz;

        direction1 = normalize(float3(sum5.y, sum4.x - dotProduct1 * product1, sum5.x));
        product2 = input.texcoord0.yz * direction1.xy;
        product3 = direction1.yz * input.texcoord0.yz;
        product4 = sum.y * input.texcoord0.yz;
    }
    else if (ParticleTransformMode == 1)
    {
        value1 = product5.x;
    }

    float value2;

    if (ParticleTransformMode == 2)
    {
        value1 = (product3.y - product2.x) * sum.x + sum.y * product1;
    }
    else if (ParticleTransformMode == 1)
    {
        value2 = product5.y;
    }

    float value3;

    if (ParticleTransformMode == 2)
    {
        value2 = (direction1.x * product1 - product2.y) * sum.x + product4.x;
    }
    else if (ParticleTransformMode == 1)
    {
        value3 = sum1 * abs(input.texcoord0.x);
    }

    if (ParticleTransformMode == 2)
    {
        value3 = (product3.x - product1 * direction1.z) * sum.x + product4.y;
    }

    float value4, factor, sum8, sum6, sum7;
    float4 transformed, transformed1;

    if (ParticleTransformMode != 0)
    {
        transformed = mul(float4(float3(value1 + sum3.x, value2 + sum3.y, value3 + sum3.z), 1.0), g_viewProjMat);
    }
    else
    {
        float ratio = abs(input.texcoord0.x) / g_lodCameraPos.w;
        float2 product6 = sum * ratio;

        transformed1 = mul(float4(sum3, 1.0), g_viewProjMat);
        sum6 = product6.x * g_aspect_ratio + transformed1.x;
        sum7 = product6.y + transformed1.y;
        factor = saturate((transformed1.w - input.texcoord1.z) / (input.texcoord1.w - input.texcoord1.z));
        sum8 = sum1 * ratio + transformed1.z - transformed1.w * (0.0001 >= factor ? 1.0 : 0.0);
        value4 = transformed1.w;
    }

    float3 value5;

    if (ParticleTransformMode != 0)
    {
        value4 = transformed.w;
    }
    else
    {
        value5 = mul(float3(sum6, sum7, sum8), (float3x3)g_invViewProjMat);
    }

    if (ParticleTransformMode != 0)
    {
        value5 = mul(transformed.xyz, (float3x3)g_invViewProjMat);
    }

    if (g_volumetricFogParams.fogEnabled != 0u)
    {
        if (ParticleTransparencyMode == 1)
        {
            vectorLength = length(sum2);
        }

        float3 transformed2 = mul(float4(input.position0, 1.0), g_jitteredViewProjMat).xyw;
        float2 factor2 = saturate(transformed2.xy / transformed2.z * float2(0.5, -0.5) + 0.5);
        float value10 = float(g_volumetricFogParams.fogTextureDepth);
        float sum10 = value10 * (vectorLength / g_volumetricFogParams.fogDistance) / g_volumetricFogParams.curveCConst
            + 1.0;
        float4 volumetricFogTextureSample = g_volumetricFogTexture.SampleLevel(SS_FILTER_LINEAR_ADDRESS_CLAMP_shared,
            float3(factor2, saturate(log2(sum10) * g_volumetricFogParams.curvePConst * 1.0000002 / value10)), 0.0);

        product11 = product11 * volumetricFogTextureSample.w + volumetricFogTextureSample.xyz;
        sum9 *= volumetricFogTextureSample.w;
    }

    if (ParticleTransformMode == 0)
    {
        output.sv_position0 = float4(sum6, sum7, sum8, transformed1.w);
    }
    else
    {
        output.sv_position0 = transformed;
    }

    output.texcoord1 = float4(condition1 ? product11 * g_localFogForwardParams.w + g_localFogForwardParams.xyz
        : product11, condition1 ? sum9 * g_localFogForwardParams.w : sum9);

    if (ParticleTransformMode == 0)
    {
        output.color0.w = factor * input.color0.w;
    }
    else
    {
        output.color0.w = input.color0.w;
    }

    if (ParticleTransparencyMode == 0)
    {
        output.texcoord3.y = asfloat(f32tof16(saturate(input.texcoord2.y)) * 0x10000u
            + f32tof16(saturate(product / g_visTunnelParticlesParams.workingDistance)));
    }
    else
    {
        output.texcoord3.y = input.texcoord2.y;
    }

    if (ParticleTransformMode == 0)
    {
        output.texcoord4.w = transformed1.w;
    }
    else
    {
        output.texcoord4.w = transformed.w;
    }

    output.texcoord8 = float4(value4 * g_invViewProjMat[3].xyz + value5, 1.0);

    return output;
}

PS_OUTPUT_1 fxo_entry20(VS_OUTPUT input, uniform int ParticleTransformMode, uniform int ParticleTransparencyMode)
{
    PS_OUTPUT_1 output;
    float4 product = tex2D(ColorSampler, input.texcoord0.xy) * input.color0;
    float2 value3 = f16tof32(input.texcoord6.xy);
    float3 value4 = f16tof32(input.texcoord6.xyw >> 16u);
    float3 product5 = product.xyz * product.xyz * (0.5 < value4.z ? g_envLumMultipliers.y : 1.0);
    float3 product7 = (value4.x * input.texcoord8.w + value3.y * input.texcoord8.w)
        * (g_HDRParams.y * g_sunLight.m_color.xyz);
    float sum1 = value4.y + (product7.z + value3.x * max(input.tangent0.x, 0.0001));
    float value6 = input.texcoord3.x < 0.99 ? 1.0 : 0.0;
    float sum2 = (log2(max(input.sv_position0.w, 0.1) * 10.0) * 0.15051499 - 1.0) * 0.5 + 0.5;
    float ratio1 = rcp(sum2 * sum2 * 10.0 + 1.0);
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

    float factor1;

    if (ParticleTransparencyMode == 0)
    {
        float value1 = f16tof32(asuint(input.texcoord3.y) & 65535u);
        float value2 = f16tof32(asuint(input.texcoord3.y) >> 16u);
        float2 product3 = input.sv_position0.xy * g_screen.zw;
        float2 ratio = (product3 / g_DRRParams.xy - 0.5)
            / (pow(1.0 - value1, g_visTunnelParticlesParams.opacityPower) * g_visTunnelParticlesParams.nearConeRadius
            + g_visTunnelParticlesParams.farConeRadius);
        float4 visTunnelParticlesTexSample = tex2D(g_visTunnelParticlesSampler,
            float2(min(g_screen.w * g_screen.x, g_visTunnelParticlesParams.maxAspectRatio) * ratio.x + 0.5, ratio.y
            + 0.5));
        float product4 = product2
            * max(saturate(value1), max(max(value2, g_visTunnelParticlesParams.minimumFade),
            min(pow(visTunnelParticlesTexSample.w, g_visTunnelParticlesParams.screenSpaceFactor), 1.0)));

        if (product4 < 0.0001)
        {
            discard;
        }

        float sum = input.texcoord2.x * 2.0;
        float product6 = product4
            * saturate(rcp(sum) * (abs(tex2Dlod(g_hierarchicalZMapSampler, float4(product3, 0.0, 0.0)).x)
            * g_farNearPlane.x - input.texcoord4.w));

        factor1 = saturate(product6 * input.texcoord3.x);

        if (factor1 + value6 - 0.00001 < 0.0)
        {
            discard;
        }

        product5 *= product6;
    }
    else
    {
        factor1 = product2;
    }

    float product8 = (value4.y + (product7.x + value3.x * max(input.normal0.x, 0.0001))) * product5.x;
    float product9 = (value4.y + (product7.y + value3.x * max(input.binormal0.x, 0.0001))) * product5.y;
    float3 value5;

    if (ParticleTransparencyMode == 0)
    {
        value5 = factor1 * input.texcoord1.xyz;
    }
    else
    {
        value5 = input.texcoord1.xyz;
    }

    float product10 = ratio1 * factor1;

    output.sv_target0 = float4(ratio1 * (product8 * input.texcoord1.w + value5.x), ratio1
        * (product9 * input.texcoord1.w + value5.y), ratio1 * (sum1 * product5.z * input.texcoord1.w + value5.z),
        product10);
    output.sv_target1 = float2(-(log2(1.0 - min(factor1, 0.9980469)) * 0.6931472), product10);

    if (ParticleTransparencyMode == 1)
    {
        if (ParticleTransformMode == 0)
        {
            if (product.w < input.texcoord3.y)
            {
                discard;
            }

            if (product.w + value6 - 0.00001 < 0.0)
            {
                discard;
            }
        }
        else
        {
            if (product2 < input.texcoord3.y)
            {
                discard;
            }

            if (product2 + value6 - 0.00001 < 0.0)
            {
                discard;
            }
        }
    }

    return output;
}

VS_OUTPUT_1 fxo_entry21(VS_INPUT input, uniform int ParticleTransformMode)
{
    VS_OUTPUT_1 output;
    float3 sum = input.binormal0 * input.color1.y + (input.normal0 * input.color1.x + input.texcoord6);
    float3 sum1 = normalize(input.position0 - g_cameraPos.xyz) * input.texcoord1.y + input.position0;

    output.sv_position0 = float4(input.position0, 1.0);
    output.texcoord0 = input.texcoord0;
    output.texcoord1 = input.texcoord1;
    output.color0 = input.color0;
    output.texcoord2 = input.texcoord2;
    output.texcoord3 = input.texcoord3;
    output.texcoord4 = input.texcoord4;
    output.texcoord5 = input.texcoord5;
    output.texcoord6 = sum;
    output.texcoord7 = input.tangent0.xyxy * input.color1.xyxy + input.texcoord7;

    float product2;
    float2 product3, product4, product5;
    float3 product, product1, direction;
    float4 transformed;

    if (ParticleTransformMode == 1)
    {
        product = sum * abs(input.texcoord0.x);
    }
    else if (ParticleTransformMode == 0)
    {
        product1 = abs(input.texcoord0.x) / g_lodCameraPos.w * sum;
        transformed = mul(float4(sum1, 1.0), g_viewProjMat);
    }
    else
    {
        float3 sum2 = sum1 - g_cameraPos.xyz;
        bool condition = input.texcoord0.x < 0.0;
        int value = 0.0 < input.texcoord0.x ? 1 : 0;

        product2 = sqrt(1.0 - min(dot(input.texcoord0.yz, input.texcoord0.yz), 1.0))
            * float(value + (condition ? -1 : 0));

        float dotProduct = dot(sum2, float3(product2, input.texcoord0.yz));
        float2 sum3 = sum2.yz - dotProduct * input.texcoord0.yz;

        direction = normalize(float3(sum3.y, sum2.x - dotProduct * product2, sum3.x));
        product3 = input.texcoord0.yz * direction.xy;
        product4 = direction.yz * input.texcoord0.yz;
        product5 = sum.y * input.texcoord0.yz;
    }

    float value1;

    if (ParticleTransformMode == 1)
    {
        value1 = product.x;
    }
    else if (ParticleTransformMode == 2)
    {
        value1 = (product4.y - product3.x) * sum.x + sum.y * product2;
    }

    float value2;

    if (ParticleTransformMode == 1)
    {
        value2 = product.y;
    }
    else if (ParticleTransformMode == 2)
    {
        value2 = (direction.x * product2 - product3.y) * sum.x + product5.x;
    }

    float value3;

    if (ParticleTransformMode == 1)
    {
        value3 = product.z;
    }
    else if (ParticleTransformMode == 2)
    {
        value3 = (product4.x - product2 * direction.z) * sum.x + product5.y;
    }

    if (ParticleTransformMode != 0)
    {
        output.texcoord8 = mul(float4(float3(value1 + sum1.x, value2 + sum1.y, value3 + sum1.z), 1.0), g_viewProjMat);
    }
    else
    {
        output.texcoord8 = float4(product1.x * g_aspect_ratio + transformed.x, product1.yz + transformed.yz,
            transformed.w);
    }

    return output;
}

PS_OUTPUT_1 fxo_entry22(PS_INPUT input, uniform bool EnableClusteredShading, uniform int ParticleTransformMode,
    uniform int ParticleTransparencyMode)
{
    PS_OUTPUT_1 output;
    float4 blended = lerp(tex2D(ColorSampler, input.texcoord0.xy), tex2D(ColorSampler, input.texcoord0.zw),
        input.texcoord3.z);
    float4 product = blended * input.color0;
    float2 product3 = input.sv_position0.xy * g_screen.zw;
    float3 product5 = (0.5 < input.texcoord2.w ? g_envLumMultipliers.y : 1.0) * (product.xyz * product.xyz);
    float power = pow(saturate(dot(normalize(input.texcoord5), -g_sunLight.m_dir)), input.texcoord6.z + 0.0001);
    float factor1 = saturate(input.texcoord6.x - blended.w);
    float2 product7 = rcp(g_DRRParams.xy) * product3;
    float4 opticalDepthSample = g_opticalDepth.SampleLevel(SS_FILTER_LINEAR_ADDRESS_CLAMP_shared, product7, 0.0);
    float value9;

    if (opticalDepthSample.x != 0.0)
    {
        float sum2 = log2(max(input.sv_position0.w, 0.1) * 10.0) * 0.15051499 - 1.0;
        float4 blended1 = lerp(g_moments.SampleLevel(SS_FILTER_LINEAR_ADDRESS_CLAMP_shared, product7, 0.0)
            / max(opticalDepthSample.x, 0.001), float4(0.0, 0.0675, 0.0, 0.0675), 0.01);
        float3 sum3 = blended1.zyw - blended1.xxy * blended1.yxy;
        float ratio1 = 1.0 / sum3.y;
        float product8 = ratio1 * sum3.x;
        float sum4 = sum2 - blended1.x;
        float product9 = sum3.y / dot(float2(-sum3.x, sum3.z), sum3.xy)
            * (sum2 * sum2 - (product8 * sum4 + blended1.y));
        float sum5 = sum4 * ratio1 - product8 * product9;
        float ratio2 = sum5 / product9;
        float product10 = ratio2 * -0.5;
        float value5 = sqrt(max(product10 * product10 - (1.0 - dot(float2(sum5, product9), blended1.xy)) / product9,
            0.0));
        float product11 = ratio2 * -0.5;
        float sum6 = product11 - value5;
        float sum7 = product11 + value5;
        bool condition = sum7 < sum2;
        bool condition1 = sum6 < sum2;
        float value6 = condition ? sum6 : condition1 ? sum2 : 0.0;
        int value7 = condition ? 1065353216 : condition1 && false ? -1 : 0;
        float value8 = condition ? 1.0 : condition1 ? 1.0 : 0.0;
        float sum8 = value6 * sum7 + blended1.y - blended1.x * (sum7 + value6);
        float product12 = (sum2 - sum6) * (sum7 - (condition ? sum2 : condition1 ? sum6 : 0.0));

        value9 = min(exp2(opticalDepthSample.x * -saturate(value8 * (sum8 / product12) + asfloat(value7)) * 1.442695),
            1.0);
    }
    else
    {
        value9 = 1.0;
    }

    float value;

    if (ParticleTransformMode == 1)
    {
        value = product.w;
    }
    else if (ParticleTransformMode == 2)
    {
        value = saturate((input.texcoord4.w - input.texcoord2.y) / (input.texcoord2.z - input.texcoord2.y)) * product.w;
    }

    float product2;

    if (ParticleTransformMode != 0)
    {
        float product1 = ddx(input.texcoord4.w) * g_screen.x;
        float gradientY = ddy(input.texcoord4.w);
        float factor = saturate(1.0 / input.texcoord3.w
            * (length(float3(product1, gradientY * g_screen.y, 0.00001)) / input.texcoord4.w - input.texcoord3.w));

        product2 = (1.0 - (3.0 - factor * 2.0) * (factor * factor)) * value;
    }
    else
    {
        product2 = product.w;
    }

    float product6;

    if (ParticleTransparencyMode == 0)
    {
        float value1 = f16tof32(asuint(input.texcoord3.y) & 65535u);
        float value2 = f16tof32(asuint(input.texcoord3.y) >> 16u);
        float2 ratio = (product3 / g_DRRParams.xy - 0.5)
            / (pow(1.0 - value1, g_visTunnelParticlesParams.opacityPower) * g_visTunnelParticlesParams.nearConeRadius
            + g_visTunnelParticlesParams.farConeRadius);
        float4 visTunnelParticlesTexSample = tex2D(g_visTunnelParticlesSampler,
            float2(min(g_screen.w * g_screen.x, g_visTunnelParticlesParams.maxAspectRatio) * ratio.x + 0.5, ratio.y
            + 0.5));
        float product4 = max(saturate(value1),
            max(max(value2, g_visTunnelParticlesParams.minimumFade),
            min(pow(visTunnelParticlesTexSample.w, g_visTunnelParticlesParams.screenSpaceFactor), 1.0))) * product2;

        if (product4 < 0.0001)
        {
            discard;
        }

        float sum = (1.0 - blended.w) * input.texcoord2.x + input.texcoord4.w;
        float sum1 = input.texcoord2.x * 2.0;

        product6 = saturate(rcp(sum1)
            * (abs(tex2Dlod(g_hierarchicalZMapSampler, float4(product3, 0.0, 0.0)).x) * g_farNearPlane.x - sum))
            * product4;
        product2 = saturate(product6 * input.texcoord3.x);
    }
    else if (ParticleTransformMode == 0)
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

    float3 value3;

    if (ParticleTransparencyMode == 0)
    {
        product5 *= product6;
        value3 = product2 * input.texcoord1.xyz;
    }
    else
    {
        value3 = input.texcoord1.xyz;
    }

    float value4 = max(input.texcoord3.x < 0.001 ? 0.001 : 0.0, product2);

    if (value4 - 0.00001 < 0.0)
    {
        discard;
    }

    float product13 = value9 * value4;

    output.sv_target0 = float4(value9
        * ((power * factor1 * input.texcoord6.y * (g_HDRParams.y * g_sunLight.m_color.xyz) + input.texcoord7)
        * product5 * input.texcoord1.w + value3), product13);
    output.sv_target1 = float2(-(log2(1.0 - min(value4, 0.9980469)) * 0.6931472), product13);

    return output;
}

[domain("tri")]
fxo_tess_output_11 fxo_entry23(fxo_tess_patch_11 patchConstants, float3 domainLocation : SV_DomainLocation,
    const OutputPatch<fxo_tess_input_11, 3> vertices, uniform int CloudsShadowMode,
    uniform bool EnableClusteredShading, uniform int ParticleTransformMode, uniform int ParticleTransparencyMode,
    uniform int ShGridQuality)
{
    fxo_tess_output_11 output;
    float2 sum = domainLocation.z * vertices[2].field8.xy
        + (domainLocation.x * vertices[0].field8.xy + domainLocation.y * vertices[1].field8.xy);
    float3 sum2 = vertices[0].field0 - g_cameraPos.xyz;
    float dotProduct = dot(sum2, sum2);
    float3 direction = normalize(sum2);
    float3 sum3 = direction * (vertices[0].field2.y - vertices[0].field2.x) + vertices[0].field0;
    bool condition1 = 0.0 < g_asmParams.x;
    float sum12 = 0.0001 + vertices[0].field7.w;
    uint4 value8 = f32tof16(vertices[0].field5);
    uint3 value9 = f32tof16(vertices[0].field6.yzw);
    float4 factor2 = saturate((vertices[0].field0.xzxz - g_fogParams.m_innerBB) * g_fogParams.m_outerBB);
    float2 value13 = max(factor2.yw, factor2.xz);
    float value14 = 0.0 != g_fogParams.m_colorEdgeFog.w
        ? saturate((g_fogParams.m_scatterStartEnabled.z - vertices[0].field0.y * 0.001)
        * g_fogParams.m_scatterStartEnabled.w) * max(value13.y, value13.x) : 0.0;
    float product10 = (0.001 < abs(sum2.y) ? sum2.y : 0.001) * g_fogParams.m_densityHeightFalloffDistance.y;
    float ratio1 = (1.0 - exp2(-product10)) * g_fogParamsView.x / product10;
    float product11 = dotProduct * rsqrt(dotProduct);
    float3 product12 = pow(saturate(dot(direction, -g_sunLight.m_dir)),
        max(g_fogParams.m_scatterColorSunExp.w, 0.0001)) * g_fogParams.m_scatterColorSunExp.xyz;
    float product13 = max(product11 - g_fogParams.m_scatterStartEnabled.x, 0.0) * ratio1;
    float blended1 = lerp(1.0
        - min(exp2(-(ratio1 * max(product11 - g_fogParams.m_densityHeightFalloffDistance.z, 0.0))), 1.0), 1.0, value14);
    float3 product14 = (g_fogParams.m_colorEdgeFog.xyz * blended1
        + lerp(1.0 - min(exp2(-product13), 1.0), 1.0, value14) * product12) * g_fogParams.m_scatterStartEnabled.y;
    float sum14 = 1.0 - blended1 * g_fogParams.m_scatterStartEnabled.y;
    bool condition5 = 0.0 != g_localFogForwardEnable.x;
    float2 value16 = f16tof32(value8.yw * 0x10000u + value8.xz);
    float2 value17 = f16tof32(value8.yw & 65535u);
    float sum16 = f16tof32(value9.z * 0x10000u + value9.y) + 0.0001;
    float3 product18 = g_HDRParams.y * g_sunLight.m_color.xyz;

    output.field1 = domainLocation.z * vertices[2].field9
        + (domainLocation.x * vertices[0].field9 + domainLocation.y * vertices[1].field9);
    output.field3.xyz = vertices[0].field3.xyz;
    output.field4 = float4(vertices[0].field2.xzw, f16tof32(value9.z & 65535u));
    output.field5.xzw = float3(vertices[0].field4.x, saturate(vertices[0].field4.z), vertices[0].field4.w);

    float sum1;
    float2 product5;

    if (ParticleTransformMode != 2)
    {
        sum1 = domainLocation.z * vertices[2].field8.z
            + (domainLocation.x * vertices[0].field8.z + domainLocation.y * vertices[1].field8.z);

        if (ParticleTransformMode == 1)
        {
            product5 = sum * abs(vertices[0].field1.x);
        }
    }

    float product, vectorLength;

    if (ParticleTransparencyMode == 0)
    {
        vectorLength = length(sum2);
        product = vectorLength * g_lodCameraPos.w;
    }

    float product1, value1;
    float2 product2, product3, product4;
    float3 direction1;

    if (ParticleTransformMode == 2)
    {
        bool condition = vertices[0].field1.x < 0.0;
        int value = 0.0 < vertices[0].field1.x ? 1 : 0;

        product1 = float(value + (condition ? -1 : 0))
            * sqrt(1.0 - min(dot(vertices[0].field1.yz, vertices[0].field1.yz), 1.0));

        float3 sum4 = sum3 - g_cameraPos.xyz;
        float dotProduct1 = dot(sum4, float3(product1, vertices[0].field1.yz));
        float2 sum5 = sum4.yz - dotProduct1 * vertices[0].field1.yz;

        direction1 = normalize(float3(sum5.y, sum4.x - dotProduct1 * product1, sum5.x));
        product2 = vertices[0].field1.yz * direction1.xy;
        product3 = direction1.yz * vertices[0].field1.yz;
        product4 = sum.y * vertices[0].field1.yz;
    }
    else if (ParticleTransformMode == 1)
    {
        value1 = product5.x;
    }

    float value2;

    if (ParticleTransformMode == 2)
    {
        value1 = (product3.y - product2.x) * sum.x + sum.y * product1;
    }
    else if (ParticleTransformMode == 1)
    {
        value2 = product5.y;
    }

    float value3;

    if (ParticleTransformMode == 2)
    {
        value2 = (direction1.x * product1 - product2.y) * sum.x + product4.x;
    }
    else if (ParticleTransformMode == 1)
    {
        value3 = sum1 * abs(vertices[0].field1.x);
    }

    if (ParticleTransformMode == 2)
    {
        value3 = (product3.x - product1 * direction1.z) * sum.x + product4.y;
    }

    float value4, factor, sum8, sum6, sum7;
    float4 transformed, transformed1;

    if (ParticleTransformMode != 0)
    {
        transformed = mul(float4(float3(value1 + sum3.x, value2 + sum3.y, value3 + sum3.z), 1.0), g_viewProjMat);
    }
    else
    {
        float ratio = abs(vertices[0].field1.x) / g_lodCameraPos.w;
        float2 product6 = sum * ratio;

        transformed1 = mul(float4(sum3, 1.0), g_viewProjMat);
        sum6 = product6.x * g_aspect_ratio + transformed1.x;
        sum7 = product6.y + transformed1.y;
        factor = saturate((transformed1.w - vertices[0].field2.z) / (vertices[0].field2.w - vertices[0].field2.z));
        sum8 = sum1 * ratio + transformed1.z - transformed1.w * (0.0001 >= factor ? 1.0 : 0.0);
        value4 = transformed1.w;
    }

    float3 value5;

    if (ParticleTransformMode != 0)
    {
        value4 = transformed.w;
    }
    else
    {
        value5 = mul(float3(sum6, sum7, sum8), (float3x3)g_invViewProjMat);
    }

    if (ParticleTransformMode != 0)
    {
        value5 = mul(transformed.xyz, (float3x3)g_invViewProjMat);
    }

    float3 sum9 = value4 * g_invViewProjMat[3].xyz + value5;
    float product7;

    if (condition1)
    {
        float3 transformed2 = mul(float4(sum9, 1.0), g_asmDistantIndexTexMat).xyz;
        float4 asmDistantIndexTextureSample = tex2Dlod(g_asmDistantIndexSampler, float4(transformed2.xy, 0.0, 0.0));
        float2 sum10 = floor(abs(asmDistantIndexTextureSample.w)) * g_asmParams.xy * transformed2.xy
            + asmDistantIndexTextureSample.xy;
        float sum11 = transformed2.z + asmDistantIndexTextureSample.z;
        float4 factor1 = saturate(g_asmParams.xyxy * float4(-0.6, -0.6, 0.6, 0.0) + sum10.xyxy);
        float asmDepthAtlasTextureSample = g_asmDepthAtlasTexture.SampleCmpLevelZero(SS_ASMDEPTHATLASSAMPLERLINEAR_shared, factor1.xy, sum11);
        float asmDepthAtlasTextureSample1 = g_asmDepthAtlasTexture.SampleCmpLevelZero(SS_ASMDEPTHATLASSAMPLERLINEAR_shared, factor1.zw, sum11);

        product7 = (g_asmDepthAtlasTexture.SampleCmpLevelZero(SS_ASMDEPTHATLASSAMPLERLINEAR_shared,
            saturate(g_asmParams.xy * float2(0.0, 0.6) + sum10), sum11)
            + (asmDepthAtlasTextureSample1 + asmDepthAtlasTextureSample)) * 0.33333334;

        if (CloudsShadowMode != 0)
        {
            float product8 = tex2Dlod(g_cloudsShadowMap0SmlSampler,
                float4(mul(float4(sum9, 1.0), g_cloudsShadowProjMat0).xy, 0.0, 0.0)).w * g_cloudsShadowParams.x;
            float value6;

            if (CloudsShadowMode == 1)
            {
                value6 = saturate(product8);
            }
            else
            {
                value6 = saturate(product8
                    + tex2Dlod(g_cloudsShadowMap1SmlSampler,
                    float4(mul(float4(sum9, 1.0), g_cloudsShadowProjMat1).xy, 0.0, 0.0)).w * g_cloudsShadowParams.y);
            }

            product7 *= 1.0 - value6;
        }
    }
    else
    {
        product7 = 0.0;
    }

    float value7 = condition1 ? product7 : 1.0;
    float3 direction2 = normalize(sum9.yzx
        - (g_cameraDir.yzx * (abs(vertices[0].field1.x) * vertices[0].field6.x) + sum3.yzx));
    float dotProduct2 = dot(direction2.zxy, -g_cameraDir);

    if (g_volumetricFogParams.fogEnabled != 0u)
    {
        if (ParticleTransparencyMode == 1)
        {
            vectorLength = length(sum2);
        }

        float3 transformed3 = mul(float4(vertices[0].field0, 1.0), g_jitteredViewProjMat).xyw;
        float2 factor3 = saturate(transformed3.xy / transformed3.z * float2(0.5, -0.5) + 0.5);
        float value15 = float(g_volumetricFogParams.fogTextureDepth);
        float sum15 = vectorLength / g_volumetricFogParams.fogDistance * value15 / g_volumetricFogParams.curveCConst
            + 1.0;
        float4 volumetricFogTextureSample = g_volumetricFogTexture.SampleLevel(SS_FILTER_LINEAR_ADDRESS_CLAMP_shared,
            float3(factor3, saturate(log2(sum15) * g_volumetricFogParams.curvePConst * 1.0000002 / value15)), 0.0);

        product14 = product14 * volumetricFogTextureSample.w + volumetricFogTextureSample.xyz;
        sum14 *= volumetricFogTextureSample.w;
    }

    float product15 = value7 * f16tof32(value9.x);
    float product16 = value7 * value17.x;
    float product17 = value7 * value16.y;
    float dotProduct3 = dot(direction2.zxy, -g_sunLight.m_dir);
    float3 product19 = (saturate(dotProduct3) * product15
        + (product16 * (1.0 - pow(saturate(dotProduct3 * -1.0), sum16)) + product17)) * product18;

    if (ParticleTransformMode == 0)
    {
        output.field0 = float4(sum6, sum7, sum8, transformed1.w);
    }
    else
    {
        output.field0 = transformed;
    }

    output.field2 = float4(condition5 ? product14 * g_localFogForwardParams.w + g_localFogForwardParams.xyz
        : product14, condition5 ? sum14 * g_localFogForwardParams.w : sum14);

    if (ParticleTransformMode == 0)
    {
        output.field3.w = factor * vertices[0].field3.w;
    }
    else
    {
        output.field3.w = vertices[0].field3.w;
    }

    if (ParticleTransparencyMode == 0)
    {
        output.field5.y = asfloat(f32tof16(saturate(vertices[0].field4.y)) * 0x10000u
            + f32tof16(saturate(product / g_visTunnelParticlesParams.workingDistance)));
    }
    else
    {
        output.field5.y = vertices[0].field4.y;
    }

    output.field6.xyz = direction2.zxy;

    if (ParticleTransformMode == 0)
    {
        output.field6.w = transformed1.w;
    }
    else
    {
        output.field6.w = transformed.w;
    }

    output.field7 = g_cameraDir * (dotProduct2 * 2.0) + direction2.zxy;
    output.field8 = float4(vertices[0].field7.x, value7
        * pow(saturate(dot(normalize(sum9 - g_cameraPos.xyz), -g_sunLight.m_dir)), sum12) * vertices[0].field7.y,
        vertices[0].field7.zw);

    float blended;
    float2 sum13;
    float4 product9, value10;

    if (ShGridQuality != 3)
    {
        sum13 = sum9.xz * g_shGridSize.zw - g_shGridSize.xy;
        product9 = 1.0 / fxo_size_g_shGrid3D(0u).z * float4(0.5, 1.5, 2.5, 6.5);

        float4 shGrid3DSample = g_shGrid3D.SampleLevel(g_SH3DSml_shared, float3(sum13, product9.w), 0.0);
        bool2 condition2 = sum13 < 0.0;
        bool condition3 = condition2.y || condition2.x;
        bool2 condition4 = 1.0 < sum13;

        blended = lerp(saturate((sum9.y - shGrid3DSample.w) * g_shGridFade), 1.0, condition4.y || condition4.x
            || condition3 ? 1.0 : 0.0);
        value10 = lerp(g_shGrid3D.SampleLevel(g_SH3DSml_shared, float3(sum13, product9.x), 0.0), g_sh9[0], blended);
    }
    else
    {
        value10 = g_sh9[0];
    }

    float4 value11;

    if (ShGridQuality != 3)
    {
        value11 = lerp(g_shGrid3D.SampleLevel(g_SH3DSml_shared, float3(sum13, product9.y), 0.0), g_sh9[1], blended);
    }
    else
    {
        value11 = g_sh9[1];
    }

    float4 value12;

    if (ShGridQuality != 3)
    {
        value12 = lerp(g_shGrid3D.SampleLevel(g_SH3DSml_shared, float3(sum13, product9.z), 0.0), g_sh9[2], blended);
    }
    else
    {
        value12 = g_sh9[2];
    }

    float sum17 = value17.y + (product19.x + value16.x * max(dot(value10, float4(1.0, direction2)), 0.0001));
    float sum18 = value17.y + (product19.y + value16.x * max(dot(value11, float4(1.0, direction2)), 0.0001));
    float sum19 = value17.y + (product19.z + value16.x * max(dot(value12, float4(1.0, direction2)), 0.0001));

    if (EnableClusteredShading)
    {
        float3 transformed4 = mul(float4(sum9, 1.0), g_jitteredViewProjMat).xyw;
        float2 sum20 = transformed4.xy / transformed4.z * float2(0.5, -0.5) + 0.5;
        float sum21 = g_clusterShadingParams.z * 0.06 + 1.0;
        float product20 = rcp(log2(sum21) * 0.6931472) * log2(value4 * 0.06 + 1.0) * 0.6931472;
        uint4 localLightsFrustumSample = g_localLightsFrustum.Load(int4(int2(sum20 * g_clusterShadingParams.xy),
            int(uint(saturate(product20) * 16.0)), 0));
        uint value18 = localLightsFrustumSample.x & 0x3ffffu;
        uint value19 = localLightsFrustumSample.x >> 18u & 127u;
        uint value20 = localLightsFrustumSample.x >> 25u;
        float3 value21 = 0.0;

        [loop]
        for (uint index = 0u; index < value19; index++)
        {
            uint lightIndexList = g_lightIndexList[value18 + index];
            float3 sum22 = g_globalOmniLights[lightIndexList].position.xyz - sum9;
            float dotProduct4 = dot(sum22.yxz, sum22.yxz);
            float vectorLength1 = length(sum22.yxz);
            float3 direction3 = normalize(sum22.yxz);
            float colour = g_globalOmniLights[lightIndexList].colour.w;
            float position = g_globalOmniLights[lightIndexList].position.w;
            float factor4 = saturate(vectorLength1 < 0.6666667 * colour ? 1.0 / dotProduct4 : position * vectorLength1
                - position * colour);
            float lightmaskParams = g_globalOmniLights[lightIndexList].lightmaskParams.x;
            uint value22 = asuint(lightmaskParams) >> 16u;
            uint value23 = 65535u & asuint(lightmaskParams);

            if (value22 != 65535u)
            {
                float sum23 = 1.5707963 - abs(direction3.x) * 0.156583;
                float value24 = sqrt(1.0 - abs(direction3.x));
                bool2 condition6 = 0.0 < direction3.xz;
                float value25 = condition6.x ? value24 * sum23 : 3.1415925 - sum23 * value24;
                bool condition7 = abs(direction3.z) < abs(direction3.y);
                float2 product21 = direction3.yz * rcp(direction3.zy);
                float value26 = condition7 ? product21.y : product21.x;
                float sum24 = 1.0584 - abs(value26) * 0.273;
                float2 value27 = condition6.y ? float2(3.1415925, 1.5707963) : float2(-3.1415925, -1.5707963);
                float sum25 = value26 * sum24 + (direction3.y < 0.0 ? value27.x : 0.0);
                float sum26 = value27.y - value26 * sum24;

                factor4 *= g_lightMaskTexture2DArray.SampleLevel(SS_FILTER_LINEAR_ADDRESS_CLAMP_shared,
                    float3(value25 * 0.3183099, (condition7 ? sum25 : sum26) * 0.15915495 + 0.5, float(value22)),
                    0.0).x;
            }

            if (value23 != 65535u)
            {
                bool4 condition8 = abs(sum22.xxyy) >= abs(sum22.yzxz);
                float3 ratio2 = rcp(abs(sum22));
                bool2 condition9 = condition8.yw && condition8.xz;
                float4 product22 = sum22.zyxz * ratio2.xxyy;
                float2 sum27 = (condition9.x ? product22.xy : condition9.y ? product22.zw : sum22.xy * ratio2.z) * 0.5
                    + 0.5;
                float lightmaskParams1 = g_globalOmniLights[lightIndexList].lightmaskParams.y;
                float value28 = float(65535u & asuint(lightmaskParams1));
                float product23 = sum27.x * float(asuint(lightmaskParams1) >> 16u);
                float2 lightmaskParams2 = g_globalOmniLights[lightIndexList].lightmaskParams.zw;

                factor4 *= g_lightMaskTexture2DArray.SampleLevel(SS_FILTER_LINEAR_ADDRESS_WRAP_shared,
                    float3(product23 * 0.01 + lightmaskParams2.x, sum27.y * value28 * 0.01 + lightmaskParams2.y,
                    float(value23)), 0.0).x;
            }

            value21 += factor4 * max(dot(direction2.zxy, direction3.yxz), 0.0)
                * g_globalOmniLights[lightIndexList].colour.xyz;
        }

        uint value29 = value18 + value19;
        uint index1 = 0u;

        [loop]
        while (index1 < value20)
        {
            uint lightIndexList1 = g_lightIndexList[value29 + index1];
            float3 sum28 = g_globalSpotLights[lightIndexList1].position.xyz - sum9;
            float vectorLength2 = length(sum28);
            float3 direction4 = normalize(sum28);
            float3 orientation = g_globalSpotLights[lightIndexList1].orientation.xyz;
            float2 product24 = 0.0 * orientation.yz;
            float2 product25 = orientation.xz * 0.0;
            float orientation1 = g_globalSpotLights[lightIndexList1].orientation.w;
            float product26 = orientation1 * 0.0;
            float sum29 = product26 + (product25.y - orientation.x);
            float sum30 = orientation1 + (product25.x - product24.x);
            float sum31 = product26 + (orientation.y - product24.y);
            float sum32 = (orientation.y * sum30 - sum29 * orientation.z) * 2.0 + 0.0;
            float sum33 = (orientation.z * sum31 - sum30 * orientation.x) * 2.0 + 0.0;
            float sum34 = (orientation.x * sum29 - sum31 * orientation.y) * 2.0 + 1.0;
            float attenuation = g_globalSpotLights[lightIndexList1].attenuation.y;
            float attenuation1 = g_globalSpotLights[lightIndexList1].attenuation.x;
            float value30 = vectorLength2 < 0.6666667 * attenuation ? 1.0 / dot(sum28, sum28) : attenuation1
                * vectorLength2 - attenuation * attenuation1;
            float attenuation2 = g_globalSpotLights[lightIndexList1].attenuation.z;
            float product27 = saturate(value30)
                * saturate((dot(float3(-sum32, -sum33, -sum34), direction4) - attenuation2) / (1.0 - attenuation2));
            float lightmaskParams3 = g_globalSpotLights[lightIndexList1].lightmaskParams.x;
            uint value31 = asuint(lightmaskParams3) >> 16u;
            uint value32 = 65535u & asuint(lightmaskParams3);

            if (value31 != 65535u)
            {
                float3 sum35 = orientation1 * sum28 + (-orientation.yzx * sum28.zxy - sum28.yzx * -orientation.zxy);
                float3 direction5 = normalize((-orientation * sum35.yzx - sum35 * -orientation.yzx) * 2.0 + sum28.zxy);
                float sum36 = 1.5707963 - abs(direction5.x) * 0.156583;
                float value33 = sqrt(1.0 - abs(direction5.x));
                bool2 condition10 = 0.0 < direction5.xy;
                float value34 = condition10.x ? sum36 * value33 : 3.1415925 - sum36 * value33;
                bool condition11 = abs(direction5.y) < abs(direction5.z);
                float2 product28 = direction5.yz * rcp(direction5.zy);
                float value35 = condition11 ? product28.x : product28.y;
                float sum37 = 1.0584 - abs(value35) * 0.273;
                float2 value36 = condition10.y ? float2(3.1415925, 1.5707963) : float2(-3.1415925, -1.5707963);
                float sum38 = value35 * sum37 + (direction5.z < 0.0 ? value36.x : 0.0);
                float sum39 = value36.y - value35 * sum37;

                product27 *= g_lightMaskTexture2DArray.SampleLevel(SS_FILTER_LINEAR_ADDRESS_CLAMP_shared,
                    float3(1.0 - value34 * 0.3183099, (condition11 ? sum38 : sum39) * 0.15915495 + 0.5,
                    float(value31)), 0.0).x;
            }

            if (value32 != 65535u)
            {
                float product29 = 1.1 * g_globalSpotLights[lightIndexList1].attenuation.w;
                float3 sum40 = orientation1 * sum28 + (-orientation.yzx * sum28.zxy - sum28.yzx * -orientation.zxy);
                float3 sum41 = (-orientation * sum40.yzx - sum40 * -orientation.yzx) * 2.0 + sum28.zxy;
                float2 sum42 = 0.5 - rcp(rcp(attenuation) * sum41.x) * (rcp(product29) * sum41.yz) * 0.5;
                float lightmaskParams4 = g_globalSpotLights[lightIndexList1].lightmaskParams.y;
                float value37 = float(65535u & asuint(lightmaskParams4));
                float product30 = sum42.x * float(asuint(lightmaskParams4) >> 16u);
                float2 lightmaskParams5 = g_globalSpotLights[lightIndexList1].lightmaskParams.zw;

                product27 *= g_lightMaskTexture2DArray.SampleLevel(SS_FILTER_LINEAR_ADDRESS_WRAP_shared,
                    float3(product30 * 0.01 + lightmaskParams5.x, sum42.y * value37 * 0.01 + lightmaskParams5.y,
                    float(value32)), 0.0).x;
            }

            index1 += 1u;
            value21 += product27 * max(dot(direction2.zxy, direction4), 0.0)
                * g_globalSpotLights[lightIndexList1].colour.xyz;
        }

        output.field9 = float3(sum17 + value21.x, sum18 + value21.y, sum19 + value21.z);
    }
    else
    {
        output.field9 = float3(sum17, sum18, sum19);
    }

    return output;
}

VS_OUTPUT fxo_entry24(VS_INPUT input, uniform int ParticleQuality, uniform int ParticleTransformMode,
    uniform int ParticleTransparencyMode)
{
    VS_OUTPUT output;
    float2 sum = input.binormal0.xy * input.color1.y + (input.normal0.xy * input.color1.x + input.texcoord6.xy);
    float3 sum2 = input.position0 - g_cameraPos.xyz;
    float3 direction = normalize(sum2);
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
    float3 transformed = mul(float4(sum3, 1.0), g_viewProjMat).xyw;
    float value2 = max(transformed.z, 0.0001);
    float2 ratio1 = transformed.xy / value2;
    uint value24 = asuint(input.texcoord3.w) >> 16u & 32768u;
    int value25 = 113 - int(asuint(input.texcoord3.w) >> 23u & 255u);
    uint4 value26 = asuint(input.texcoord3.zwww) & uint4(0x7f800000u, 0x7fffffu, 0x7fffffffu, 0x7f800000u);
    uint value27 = value25 < 24 ? value26.y + 0x800000u >> uint(value25) : 0u;
    uint value28 = 0x47ffe000u < value26.z ? 31743u : value26.z < 0x38800000u ? value27 >> 13u : value26.z
        + 0xc8000000u >> 13u;
    uint value29 = (asuint(input.texcoord3.w) >> 13u | asuint(input.texcoord3.w) >> 3u | asuint(input.texcoord3.w))
        & 1023u;
    bool2 condition5 = value26.xw == 0x7f800000u;
    uint value30 = value24 + ((condition5.y ? (value26.y != 0u ? value29 + 31744u : 31744u) : value28) & 32767u) << 16u;
    uint value31 = asuint(input.texcoord3.z) >> 16u & 32768u;
    int value32 = 113 - int(asuint(input.texcoord3.z) >> 23u & 255u);
    uint4 value33 = asuint(input.texcoord3.yyzz) & uint4(0x7fffffffu, 0x7f800000u, 0x7fffffu, 0x7fffffffu);
    uint value34 = (value32 < 24 ? value33.z + 0x800000u >> uint(value32) : 0u) >> 13u;
    uint2 value35 = value33.xw + 0xc8000000u >> 13u;
    bool2 condition6 = value33.xw < 0x38800000u;
    uint value37 = (asuint(input.texcoord3.z) >> 13u | asuint(input.texcoord3.z) >> 3u | asuint(input.texcoord3.z))
        & 1023u;
    uint value39 = asuint(input.texcoord4.w) >> 16u & 32768u;
    int value40 = 113 - int(asuint(input.texcoord4.w) >> 23u & 255u);
    uint4 value41 = asuint(input.texcoord4.zwww) & uint4(0x7f800000u, 0x7fffffu, 0x7fffffffu, 0x7f800000u);
    uint value42 = value40 < 24 ? value41.y + 0x800000u >> uint(value40) : 0u;
    uint value43 = 0x47ffe000u < value41.z ? 31743u : value41.z < 0x38800000u ? value42 >> 13u : value41.z
        + 0xc8000000u >> 13u;
    uint value44 = (asuint(input.texcoord4.w) >> 13u | asuint(input.texcoord4.w) >> 3u | asuint(input.texcoord4.w))
        & 1023u;
    bool2 condition7 = value41.xw == 0x7f800000u;
    uint value45 = value39 + ((condition7.y ? (value41.y != 0u ? value44 + 31744u : 31744u) : value43) & 32767u) << 16u;
    uint value46 = asuint(input.texcoord4.z) >> 16u & 32768u;
    int value47 = 113 - int(asuint(input.texcoord4.z) >> 23u & 255u);
    uint4 value48 = asuint(input.texcoord4.yyzz) & uint4(0x7fffffffu, 0x7f800000u, 0x7fffffu, 0x7fffffffu);
    uint value49 = (value47 < 24 ? value48.z + 0x800000u >> uint(value47) : 0u) >> 13u;
    uint2 value50 = value48.xw + 0xc8000000u >> 13u;
    bool2 condition8 = value48.xw < 0x38800000u;
    uint value52 = (asuint(input.texcoord4.z) >> 13u | asuint(input.texcoord4.z) >> 3u | asuint(input.texcoord4.z))
        & 1023u;
    uint value57 = asuint(input.texcoord3.y) >> 16u & 32768u;
    int value58 = 113 - int(asuint(input.texcoord3.y) >> 23u & 255u);
    uint4 value59 = asuint(input.texcoord3.xxxy) & uint4(0x7fffffu, 0x7fffffffu, 0x7f800000u, 0x7fffffu);
    uint2 value60 = value59.xw + 0x800000u;
    uint2 value36 = 0x47ffe000u < value33.xw ? 31743u : condition6
        ? uint2((value58 < 24 ? value60.y >> uint(value58) : 0u) >> 13u, value34) : value35;
    uint value38 = value30 + (value31
        + ((condition5.x ? (value33.z != 0u ? value37 + 31744u : 31744u) : value36.y) & 32767u));
    uint value61 = ((asuint(input.texcoord3.y) >> 13u | asuint(input.texcoord3.y) >> 3u | asuint(input.texcoord3.y))
        & 1023u) + 31744u;
    uint value64 = asuint(input.texcoord3.x) >> 16u & 32768u;
    int value65 = 113 - int(asuint(input.texcoord3.x) >> 23u & 255u);
    uint value66 = value65 < 24 ? value60.x >> uint(value65) : 0u;
    uint value67 = 0x47ffe000u < value59.y ? 31743u : value59.y < 0x38800000u ? value66 >> 13u : value59.y
        + 0xc8000000u >> 13u;
    uint value68 = asuint(input.texcoord3.x) >> 13u;
    uint2 value62 = value59.xw != 0u
        ? uint2(((value68 | asuint(input.texcoord3.x) >> 3u | asuint(input.texcoord3.x)) & 1023u) + 31744u, value61)
        : 31744u;
    uint value63 = (value33.y == 0x7f800000u ? value62.y : value36.x) & 32767u;
    uint value69 = (value57 + value63 << 16u) + (value64 + ((value59.z == 0x7f800000u ? value62.x : value67) & 32767u));
    uint value70 = asuint(input.texcoord4.y) >> 16u & 32768u;
    int value71 = 113 - int(asuint(input.texcoord4.y) >> 23u & 255u);
    uint4 value72 = asuint(input.texcoord4.xxxy) & uint4(0x7fffffu, 0x7fffffffu, 0x7f800000u, 0x7fffffu);
    uint2 value73 = value72.xw + 0x800000u;
    uint2 value51 = 0x47ffe000u < value48.xw ? 31743u : condition8
        ? uint2((value71 < 24 ? value73.y >> uint(value71) : 0u) >> 13u, value49) : value50;
    uint value53 = value45 + (value46
        + ((condition7.x ? (value48.z != 0u ? value52 + 31744u : 31744u) : value51.y) & 32767u));
    uint value74 = ((asuint(input.texcoord4.y) >> 13u | asuint(input.texcoord4.y) >> 3u | asuint(input.texcoord4.y))
        & 1023u) + 31744u;
    uint value77 = asuint(input.texcoord4.x) >> 16u & 32768u;
    int value78 = 113 - int(asuint(input.texcoord4.x) >> 23u & 255u);
    uint value79 = value78 < 24 ? value73.x >> uint(value78) : 0u;
    uint value80 = 0x47ffe000u < value72.y ? 31743u : value72.y < 0x38800000u ? value79 >> 13u : value72.y
        + 0xc8000000u >> 13u;
    uint value81 = asuint(input.texcoord4.x) >> 13u;
    uint2 value75 = value72.xw != 0u
        ? uint2(((value81 | asuint(input.texcoord4.x) >> 3u | asuint(input.texcoord4.x)) & 1023u) + 31744u, value74)
        : 31744u;
    uint value76 = (value48.y == 0x7f800000u ? value75.y : value51.x) & 32767u;

    output.texcoord0 = input.tangent0.xyxy * input.color1.xyxy + input.texcoord7;
    output.texcoord2 = input.texcoord1.xzw;
    output.texcoord3.xzw = float3(input.texcoord2.x, saturate(input.texcoord2.z), input.texcoord2.w);
    output.texcoord6 = uint4(value69, value38, (value70 + value76 << 16u)
        + (value77 + ((value72.z == 0x7f800000u ? value75.x : value80) & 32767u)), value53);
    output.texcoord9.xzw = input.texcoord5.xzw;
    output.normal0 = g_sh9[0];
    output.binormal0 = g_sh9[1];
    output.tangent0 = g_sh9[2];

    float sum1, product3, value3;
    float2 product1, product, product4, product5;
    float3 direction1;

    if (ParticleTransformMode == 2)
    {
        product = sum.y * input.texcoord0.yz;

        bool condition = input.texcoord0.x < 0.0;
        int value = 0.0 < input.texcoord0.x ? 1 : 0;

        product3 = sqrt(1.0 - min(dot(input.texcoord0.yz, input.texcoord0.yz), 1.0))
            * float(value + (condition ? -1 : 0));

        float3 sum6 = sum3 - g_cameraPos.xyz;
        float dotProduct1 = dot(sum6, float3(product3, input.texcoord0.yz));
        float2 sum7 = sum6.yz - dotProduct1 * input.texcoord0.yz;

        direction1 = normalize(float3(sum7.y, sum6.x - dotProduct1 * product3, sum7.x));
        product4 = input.texcoord0.yz * direction1.xy;
        product5 = direction1.yz * input.texcoord0.yz;
    }
    else
    {
        sum1 = input.binormal0.z * input.color1.y + (input.normal0.z * input.color1.x + input.texcoord6.z);

        if (ParticleTransformMode == 1)
        {
            product1 = sum * abs(input.texcoord0.x);
            value3 = product1.x;
        }
    }

    float value4;

    if (ParticleTransformMode == 2)
    {
        value3 = (product5.y - product4.x) * sum.x + sum.y * product3;
    }
    else if (ParticleTransformMode == 1)
    {
        value4 = product1.y;
    }

    float value5;

    if (ParticleTransformMode == 2)
    {
        value4 = (direction1.x * product3 - product4.y) * sum.x + product.x;
    }
    else if (ParticleTransformMode == 1)
    {
        value5 = sum1 * abs(input.texcoord0.x);
    }

    if (ParticleTransformMode == 2)
    {
        value5 = (product5.x - product3 * direction1.z) * sum.x + product.y;
    }

    float sum5, factor1, sum8, sum4;
    float2 ratio2;
    float4 transformed1;

    if (ParticleTransformMode != 0)
    {
        transformed1 = mul(float4(float3(value3 + sum3.x, value4 + sum3.y, value5 + sum3.z), 1.0), g_viewProjMat);
        ratio2 = transformed1.xy / max(transformed1.w, 0.0001);
    }
    else
    {
        float ratio = abs(input.texcoord0.x) / g_lodCameraPos.w;
        float2 product2 = ratio * sum;

        sum4 = product2.x * g_aspect_ratio + transformed.x;
        sum5 = product2.y + transformed.y;
        factor1 = saturate((transformed.z - input.texcoord1.z) / (input.texcoord1.w - input.texcoord1.z));
        sum8 = ratio * sum1 + mul(float4(sum3, 1.0), g_viewProjMat).z - transformed.z * (0.0001 >= factor1 ? 1.0 : 0.0);
    }

    bool condition9, condition10;
    float sum9, sum10;
    float3 product12;

    if (ParticleQuality != 5)
    {
        float dotProduct = dot(sum2, sum2);
        float4 factor3 = saturate((input.position0.xzxz - g_fogParams.m_innerBB) * g_fogParams.m_outerBB);
        float2 value54 = max(factor3.yw, factor3.xz);
        float value55 = 0.0 != g_fogParams.m_colorEdgeFog.w
            ? saturate((g_fogParams.m_scatterStartEnabled.z - input.position0.y * 0.001)
            * g_fogParams.m_scatterStartEnabled.w) * max(value54.y, value54.x) : 0.0;
        float product8 = (0.001 < abs(sum2.y) ? sum2.y : 0.001) * g_fogParams.m_densityHeightFalloffDistance.y;
        float ratio3 = (1.0 - exp2(-product8)) * g_fogParamsView.x / product8;
        float product9 = dotProduct * rsqrt(dotProduct);
        float3 product10 = pow(saturate(dot(direction, -g_sunLight.m_dir)),
            max(g_fogParams.m_scatterColorSunExp.w, 0.0001)) * g_fogParams.m_scatterColorSunExp.xyz;
        float product11 = max(product9 - g_fogParams.m_scatterStartEnabled.x, 0.0) * ratio3;
        float blended = lerp(1.0
            - min(exp2(-(ratio3 * max(product9 - g_fogParams.m_densityHeightFalloffDistance.z, 0.0))), 1.0), 1.0,
            value55);

        product12 = (g_fogParams.m_colorEdgeFog.xyz * blended + lerp(1.0 - min(exp2(-product11), 1.0), 1.0, value55)
            * product10) * g_fogParams.m_scatterStartEnabled.y;
        sum10 = 1.0 - blended * g_fogParams.m_scatterStartEnabled.y;
        condition9 = 0.0 != g_localFogForwardEnable.x;

        if (ParticleQuality == 4)
        {
            sum9 = input.texcoord5.w + 0.0001;
            condition10 = 0.0 < g_asmParams.x;
        }
    }

    bool condition4;
    float vectorLength;
    uint value17, value22, value23, value18;
    uint3 value20;

    if (ParticleTransparencyMode == 0)
    {
        vectorLength = length(sum2);

        float factor = saturate(vectorLength * g_lodCameraPos.w / g_visTunnelParticlesParams.workingDistance);
        uint value11 = asuint(factor) >> 16u & 32768u;
        int value12 = 113 - int(asuint(factor) >> 23u & 255u);
        uint3 value13 = asuint(factor) & uint3(0x7fffffu, 0x7fffffffu, 0x7f800000u);
        uint value14 = value12 < 24 ? value13.x + 0x800000u >> uint(value12) : 0u;
        uint value15 = 0x47ffe000u < value13.y ? 31743u : value13.y < 0x38800000u ? value14 >> 13u : value13.y
            + 0xc8000000u >> 13u;
        uint value16 = (asuint(factor) | (asuint(factor) >> 13u | asuint(factor) >> 3u)) & 1023u;

        value17 = value11 + ((value13.z == 0x7f800000u ? (value13.x != 0u ? value16 + 31744u : 31744u) : value15)
            & 32767u);

        float factor2 = saturate(input.texcoord2.y);

        value18 = asuint(factor2) >> 16u & 32768u;

        int value19 = 113 - int(asuint(factor2) >> 23u & 255u);

        value20 = asuint(factor2) & uint3(0x7fffffu, 0x7fffffffu, 0x7f800000u);

        uint value21 = value19 < 24 ? value20.x + 0x800000u >> uint(value19) : 0u;

        value22 = 0x47ffe000u < value20.y ? 31743u : value20.y < 0x38800000u ? value21 >> 13u : value20.y
            + 0xc8000000u >> 13u;
        value23 = ((asuint(factor2) | (asuint(factor2) >> 13u | asuint(factor2) >> 3u)) & 1023u) + 31744u;
        condition4 = value20.x != 0u;
    }

    float value6;

    if (ParticleTransformMode != 0)
    {
        sum4 = transformed1.x;
        sum5 = transformed1.y;
    }
    else
    {
        value6 = transformed.z;
    }

    float value7;

    if (ParticleTransformMode != 0)
    {
        value6 = transformed1.w;
    }
    else
    {
        value7 = sum4 / value2;
    }

    float value8;

    if (ParticleTransformMode != 0)
    {
        value7 = ratio2.x;
    }
    else
    {
        value8 = sum5 / value2;
    }

    if (ParticleTransformMode != 0)
    {
        value8 = ratio2.y;
    }

    float product6 = (value7 - ratio1.x) * g_screen.x * 0.5;
    float product7 = (value8 - ratio1.y) * g_screen.y * 0.5;
    float value9 = max(rsqrt(max(dot(float2(product6, product7), float2(product6, product7)), 0.0001)), 1.0);
    bool condition1 = 0.0001 >= value6;
    bool condition2 = value7 < -1.0;
    bool condition3 = 1.0 < value8 || 1.0 < value7 || value8 < -1.0 || condition2 || condition1;
    float value10;

    if (ParticleTransformMode == 0)
    {
        value10 = factor1 * input.color0.w;
    }
    else
    {
        value10 = input.color0.w;
    }

    float3 value82;

    if (ParticleTransformMode == 0)
    {
        value82 = mul(float3(sum4, sum5, sum8), (float3x3)g_invViewProjMat);
    }
    else
    {
        value82 = mul(transformed1.xyz, (float3x3)g_invViewProjMat);
    }

    float3 sum12 = value6 * g_invViewProjMat[3].xyz + value82;

    output.sv_position0.xy = float2(condition3 ? sum4 : value6 * lerp(ratio1.x, value7, value9), condition3 ? sum5
        : value6 * lerp(ratio1.y, value8, value9));

    if (ParticleTransformMode == 0)
    {
        output.sv_position0.zw = float2(sum8, transformed.z);
    }
    else
    {
        output.sv_position0.zw = transformed1.zw;
    }

    output.color0 = float4(input.color0.xyz, 1.0 / min(value9 * value9, 16.0) * value10);

    if (ParticleTransparencyMode == 0)
    {
        output.texcoord3.y = asfloat((value18
            + ((value20.z == 0x7f800000u ? (condition4 ? value23 : 31744u) : value22) & 32767u) << 16u) + value17);
    }
    else
    {
        output.texcoord3.y = input.texcoord2.y;
    }

    if (ParticleTransformMode == 0)
    {
        output.texcoord4.w = transformed.z;
    }
    else
    {
        output.texcoord4.w = transformed1.w;
    }

    output.texcoord8.xyz = sum12;

    float value84, dotProduct2;
    float3 direction2;

    if (ParticleQuality != 5)
    {
        if (g_volumetricFogParams.fogEnabled != 0u)
        {
            if (ParticleTransparencyMode == 1)
            {
                vectorLength = length(sum2);
            }

            float3 transformed2 = mul(float4(input.position0, 1.0), g_jitteredViewProjMat).xyw;
            float2 factor4 = saturate(transformed2.xy / transformed2.z * float2(0.5, -0.5) + 0.5);
            float value56 = float(g_volumetricFogParams.fogTextureDepth);
            float sum11 = value56 * (vectorLength / g_volumetricFogParams.fogDistance)
                / g_volumetricFogParams.curveCConst + 1.0;
            float4 volumetricFogTextureSample = g_volumetricFogTexture.SampleLevel(SS_FILTER_LINEAR_ADDRESS_CLAMP_shared, float3(factor4, saturate(log2(sum11) * g_volumetricFogParams.curvePConst * 1.0000002 / value56)), 0.0);

            product12 = product12 * volumetricFogTextureSample.w + volumetricFogTextureSample.xyz;
            sum10 *= volumetricFogTextureSample.w;
        }

        if (ParticleQuality == 4)
        {
            float value83;

            if (condition10)
            {
                float3 transformed3 = mul(float4(sum12, 1.0), g_asmDistantIndexTexMat).xyz;
                float4 asmDistantIndexTextureSample = tex2Dlod(g_asmDistantIndexSampler,
                    float4(transformed3.xy, 0.0, 0.0));
                float2 sum13 = floor(abs(asmDistantIndexTextureSample.w)) * g_asmParams.xy * transformed3.xy
                    + asmDistantIndexTextureSample.xy;
                float sum14 = transformed3.z + asmDistantIndexTextureSample.z;
                float4 factor5 = saturate(g_asmParams.xyxy * float4(-0.6, -0.6, 0.6, 0.0) + sum13.xyxy);
                float asmDepthAtlasTextureSample = g_asmDepthAtlasTexture.SampleCmpLevelZero(SS_ASMDEPTHATLASSAMPLERLINEAR_shared, factor5.xy, sum14);
                float asmDepthAtlasTextureSample1 = g_asmDepthAtlasTexture.SampleCmpLevelZero(SS_ASMDEPTHATLASSAMPLERLINEAR_shared, factor5.zw, sum14);

                value83 = (g_asmDepthAtlasTexture.SampleCmpLevelZero(SS_ASMDEPTHATLASSAMPLERLINEAR_shared,
                    saturate(g_asmParams.xy * float2(0.0, 0.6) + sum13), sum14)
                    + (asmDepthAtlasTextureSample1 + asmDepthAtlasTextureSample)) * 0.33333334;
            }
            else
            {
                value83 = 0.0;
            }

            value84 = condition10 ? value83 : 1.0;
        }

        if (ParticleQuality == 2 || ParticleQuality == 3 || ParticleQuality == 4)
        {
            direction2 = normalize(sum12 - (g_cameraDir * (abs(input.texcoord0.x) * input.texcoord4.x) + sum3));

            if (ParticleQuality == 4)
            {
                dotProduct2 = dot(direction2, -g_cameraDir);
            }
        }

        output.texcoord1 = float4(condition9 ? product12 * g_localFogForwardParams.w + g_localFogForwardParams.xyz
            : product12, condition9 ? sum10 * g_localFogForwardParams.w : sum10);
    }
    else
    {
        output.texcoord1 = 0.0;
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
        output.texcoord8.w = value84;
    }

    if (ParticleQuality != 4)
    {
        output.texcoord8.w = 1.0;
        output.texcoord9.y = input.texcoord5.y;
    }
    else
    {
        output.texcoord9.y = pow(saturate(dot(normalize(sum12 - g_cameraPos.xyz), -g_sunLight.m_dir)), sum9) * value84
            * input.texcoord5.y;
    }

    return output;
}

PS_OUTPUT_2 fxo_entry25(VS_OUTPUT input, uniform int ParticleQuality, uniform int ParticleTransformMode,
    uniform int ParticleTransparencyMode)
{
    PS_OUTPUT_2 output;
    float4 diffuseMapSample = tex2D(ColorSampler, input.texcoord0.xy);
    float diffuseMapW;

    if (ParticleQuality == 5 || ParticleQuality == 0 || ParticleQuality == 1 || ParticleQuality == 2)
    {
        diffuseMapW = diffuseMapSample.w;
    }
    else
    {
        diffuseMapW = lerp(diffuseMapSample.w, tex2D(ColorSampler, input.texcoord0.zw).w, input.texcoord3.z);
    }

    float product = diffuseMapW * input.color0.w;
    float sum = log2(max(input.sv_position0.w, 0.1) * 10.0) * 0.15051499 - 1.0;
    float product4 = sum * sum;

    output.sv_target2 = 1.0;

    if (ParticleTransformMode == 2)
    {
        product *= saturate((input.texcoord4.w - input.texcoord2.y) / (input.texcoord2.z - input.texcoord2.y));
    }

    if (ParticleTransformMode != 0)
    {
        float product1 = ddx(input.texcoord4.w) * g_screen.x;
        float gradientY = ddy(input.texcoord4.w);
        float factor = saturate(1.0 / input.texcoord3.w
            * (length(float3(product1, gradientY * g_screen.y, 0.00001)) / input.texcoord4.w - input.texcoord3.w));

        product *= 1.0 - (3.0 - factor * 2.0) * (factor * factor);
    }

    float product2;

    if (ParticleTransparencyMode == 0)
    {
        float value = f16tof32(asuint(input.texcoord3.y) & 65535u);
        float value1 = f16tof32(asuint(input.texcoord3.y) >> 16u);
        float2 ratio = (input.sv_position0.xy * g_screen.zw / g_DRRParams.xy - 0.5)
            / (pow(1.0 - value, g_visTunnelParticlesParams.opacityPower) * g_visTunnelParticlesParams.nearConeRadius
            + g_visTunnelParticlesParams.farConeRadius);
        float4 visTunnelParticlesTexSample = tex2D(g_visTunnelParticlesSampler,
            float2(min(g_screen.w * g_screen.x, g_visTunnelParticlesParams.maxAspectRatio) * ratio.x + 0.5, ratio.y
            + 0.5));

        product2 = max(saturate(value),
            max(max(value1, g_visTunnelParticlesParams.minimumFade),
            min(pow(visTunnelParticlesTexSample.w, g_visTunnelParticlesParams.screenSpaceFactor), 1.0))) * product;

        if (product2 < 0.0001)
        {
            discard;
        }
    }
    else
    {
        product2 = product;
    }

    float value2 = max(input.texcoord3.x < 0.001 ? 0.001 : 0.0, product2);
    float product3 = log2(1.0 - min(value2, 0.9980469)) * 0.6931472;

    output.sv_target0 = float4(-product3 * sum, -product3 * product4, -product3 * (sum * product4), -product3
        * (product4 * product4));
    output.sv_target1 = -product3;

    if (ParticleTransparencyMode == 1)
    {
        if (ParticleTransformMode == 0)
        {
            if (product < 0.0001)
            {
                discard;
            }
        }
        else if (product < 0.0001)
        {
            discard;
        }
    }

    if (value2 - 0.00001 < 0.0)
    {
        discard;
    }

    return output;
}

PS_OUTPUT_3 fxo_entry26(VS_OUTPUT input, uniform int ParticleTransformMode, uniform int ParticleTransparencyMode)
{
    PS_OUTPUT_3 output;
    float product = tex2D(ColorSampler, input.texcoord0.xy).w * input.color0.w;
    float sum = (log2(max(input.sv_position0.w, 0.1) * 10.0) * 0.15051499 - 1.0) * 0.5 + 0.5;

    if (ParticleTransformMode == 2)
    {
        product *= saturate((input.texcoord4.w - input.texcoord2.y) / (input.texcoord2.z - input.texcoord2.y));
    }

    if (ParticleTransformMode != 0)
    {
        float product1 = ddx(input.texcoord4.w) * g_screen.x;
        float gradientY = ddy(input.texcoord4.w);
        float factor = saturate(1.0 / input.texcoord3.w
            * (length(float3(product1, gradientY * g_screen.y, 0.00001)) / input.texcoord4.w - input.texcoord3.w));

        product *= 1.0 - (3.0 - factor * 2.0) * (factor * factor);
    }

    float product2;

    if (ParticleTransparencyMode == 0)
    {
        float value = f16tof32(asuint(input.texcoord3.y) & 65535u);
        float value1 = f16tof32(asuint(input.texcoord3.y) >> 16u);
        float2 ratio = (input.sv_position0.xy * g_screen.zw / g_DRRParams.xy - 0.5)
            / (pow(1.0 - value, g_visTunnelParticlesParams.opacityPower) * g_visTunnelParticlesParams.nearConeRadius
            + g_visTunnelParticlesParams.farConeRadius);
        float4 visTunnelParticlesTexSample = tex2D(g_visTunnelParticlesSampler,
            float2(min(g_screen.w * g_screen.x, g_visTunnelParticlesParams.maxAspectRatio) * ratio.x + 0.5, ratio.y
            + 0.5));

        product2 = max(saturate(value),
            max(max(value1, g_visTunnelParticlesParams.minimumFade),
            min(pow(visTunnelParticlesTexSample.w, g_visTunnelParticlesParams.screenSpaceFactor), 1.0))) * product;

        if (product2 < 0.0001)
        {
            discard;
        }
    }
    else
    {
        product2 = product;
    }

    bool condition = product2 >= 0.00001;
    float product3 = log2(1.0 - min(max(product2, 0.0), 0.9980469)) * 0.6931472;

    output.sv_target0 = float2(condition ? -product3 : 0.0, condition ? rcp(sum * sum * 10.0 + 1.0) * -product3 : 0.0);

    if (ParticleTransparencyMode == 1)
    {
        if (ParticleTransformMode == 0)
        {
            if (product < 0.0001)
            {
                discard;
            }
        }
        else if (product < 0.0001)
        {
            discard;
        }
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
        VertexShader = compile vs_4_0 fxo_entry0(g_offscreenMode, g_particleQuality, g_particleTransformMode, g_particleTransparencyMode);
        PixelShader = compile ps_5 fxo_entry1(g_enableClusteredShading, g_offscreenMode, g_particleDebugMode, g_particleTransformMode, g_particleTransparencyMode);
    }
}

technique DebugInstancedUltraWithShadows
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
        VertexShader = compile vs_5 fxo_entry2(g_offscreenMode, g_particleTransformMode);
        PixelShader = compile ps_5 fxo_entry3(g_enableClusteredShading, g_offscreenMode, g_particleDebugMode, g_particleTransformMode, g_particleTransparencyMode);
        HullShader = compile hs_5_0 fxo_entry5(g_particleTransparencyMode);
        DomainShader = compile ds_5_0 fxo_entry4(g_enableClusteredShading, g_offscreenMode, g_particleTransformMode, g_particleTransparencyMode);
    }
}

technique DebugInstancedUltraWithShadowsWithoutClustered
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
        VertexShader = compile vs_4_0 fxo_entry6(g_offscreenMode, g_particleTransformMode);
        PixelShader = compile ps_4_0 fxo_entry7(g_offscreenMode, g_particleDebugMode, g_particleTransformMode, g_particleTransparencyMode);
        HullShader = compile hs_5_0 fxo_entry5(g_particleTransparencyMode);
        DomainShader = compile ds_5_0 fxo_entry8(g_offscreenMode, g_particleTransformMode, g_particleTransparencyMode);
    }
}

technique DebugInstancedWithoutClustered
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
        VertexShader = compile vs_4_0 fxo_entry0(g_offscreenMode, g_particleQuality, g_particleTransformMode, g_particleTransparencyMode);
        PixelShader = compile ps_4_0 fxo_entry9(g_offscreenMode, g_particleDebugMode, g_particleTransformMode, g_particleTransparencyMode);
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
            ColorWriteMask0 = (g_offscreenMode == 1) ? RED | GREEN | BLUE : ALL;
            ColorWriteMask1 = (g_offscreenMode == 1) ? ALPHA : NONE;
            ColorWriteMask2 = NONE;
            ColorWriteMask3 = NONE;
            ColorWriteMask4 = NONE;
            MultisampleEnable = false;
            AlphaToCoverage = false;
        };
        VertexShader = compile vs_4_0 fxo_entry10(g_offscreenMode, g_particleQuality, g_particleTransformMode, g_particleTransparencyMode, g_shGridQuality);
        PixelShader = compile ps_5 fxo_entry11(g_enableClusteredShading, g_offscreenMode, g_particleQuality, g_particleTransformMode, g_particleTransparencyMode);
    }
}

technique RenderInstancedUltraWithShadows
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
            ColorWriteMask0 = (g_offscreenMode == 1) ? RED | GREEN | BLUE : ALL;
            ColorWriteMask1 = (g_offscreenMode == 1) ? ALPHA : NONE;
            ColorWriteMask2 = NONE;
            ColorWriteMask3 = NONE;
            ColorWriteMask4 = NONE;
            MultisampleEnable = false;
            AlphaToCoverage = false;
        };
        VertexShader = compile vs_5 fxo_entry2(g_offscreenMode, g_particleTransformMode);
        PixelShader = compile ps_5 fxo_entry12(g_enableClusteredShading, g_offscreenMode, g_particleTransformMode, g_particleTransparencyMode);
        HullShader = compile hs_5_0 fxo_entry5(g_particleTransparencyMode);
        DomainShader = compile ds_5_0 fxo_entry13(g_cloudsShadowMode, g_enableClusteredShading, g_offscreenMode, g_particleTransformMode, g_particleTransparencyMode, g_shGridQuality);
    }
}

technique RenderInstancedUltraWithShadowsWithoutClustered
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
            ColorWriteMask0 = (g_offscreenMode == 1) ? RED | GREEN | BLUE : ALL;
            ColorWriteMask1 = (g_offscreenMode == 1) ? ALPHA : NONE;
            ColorWriteMask2 = NONE;
            ColorWriteMask3 = NONE;
            ColorWriteMask4 = NONE;
            MultisampleEnable = false;
            AlphaToCoverage = false;
        };
        VertexShader = compile vs_4_0 fxo_entry6(g_offscreenMode, g_particleTransformMode);
        PixelShader = compile ps_4_0 fxo_entry14(g_offscreenMode, g_particleTransformMode, g_particleTransparencyMode);
        HullShader = compile hs_5_0 fxo_entry5(g_particleTransparencyMode);
        DomainShader = compile ds_5_0 fxo_entry15(g_cloudsShadowMode, g_offscreenMode, g_particleTransformMode, g_particleTransparencyMode, g_shGridQuality);
    }
}

technique RenderInstancedWithoutClustered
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
            ColorWriteMask0 = (g_offscreenMode == 1) ? RED | GREEN | BLUE : ALL;
            ColorWriteMask1 = (g_offscreenMode == 1) ? ALPHA : NONE;
            ColorWriteMask2 = NONE;
            ColorWriteMask3 = NONE;
            ColorWriteMask4 = NONE;
            MultisampleEnable = false;
            AlphaToCoverage = false;
        };
        VertexShader = compile vs_4_0 fxo_entry10(g_offscreenMode, g_particleQuality, g_particleTransformMode, g_particleTransparencyMode, g_shGridQuality);
        PixelShader = compile ps_4_0 fxo_entry16(g_offscreenMode, g_particleQuality, g_particleTransformMode, g_particleTransparencyMode);
    }
}

technique RenderOITColor
{
    pass P0
    {
        RenderState = RenderState
        {
            BlendEnable = (g_particleTransparencyMode == 0) ? true : false;
            SrcBlend = ONE;
            DestBlend = ONE;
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
            StencilFunc = EQUAL;
            StencilFail = KEEP;
            StencilDepthFail = KEEP;
            StencilPass = KEEP;
            StencilRef = 1;
            StencilMask = 15;
            StencilWriteMask = 0;
            ColorWriteMask0 = RED | GREEN | BLUE;
            ColorWriteMask1 = RED | GREEN;
            ColorWriteMask2 = NONE;
            ColorWriteMask3 = NONE;
            ColorWriteMask4 = NONE;
            MultisampleEnable = false;
            AlphaToCoverage = false;
        };
        VertexShader = compile vs_4_0 fxo_entry17(g_particleQuality, g_particleTransformMode, g_particleTransparencyMode, g_shGridQuality);
        PixelShader = compile ps_5 fxo_entry18(g_enableClusteredShading, g_particleQuality, g_particleTransformMode, g_particleTransparencyMode);
    }
}

technique RenderOITColorLow
{
    pass P0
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
            ColorWriteMask0 = RED | GREEN | BLUE;
            ColorWriteMask1 = RED | GREEN;
            ColorWriteMask2 = NONE;
            ColorWriteMask3 = NONE;
            ColorWriteMask4 = NONE;
            MultisampleEnable = false;
            AlphaToCoverage = false;
        };
        VertexShader = compile vs_5 fxo_entry19(g_particleTransformMode, g_particleTransparencyMode);
        PixelShader = compile ps_5 fxo_entry20(g_particleTransformMode, g_particleTransparencyMode);
    }
}

technique RenderOITColorUltraWithShadows
{
    pass P0
    {
        RenderState = RenderState
        {
            BlendEnable = (g_particleTransparencyMode == 0) ? true : false;
            SrcBlend = ONE;
            DestBlend = ONE;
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
            StencilFunc = EQUAL;
            StencilFail = KEEP;
            StencilDepthFail = KEEP;
            StencilPass = KEEP;
            StencilRef = 1;
            StencilMask = 15;
            StencilWriteMask = 0;
            ColorWriteMask0 = ALL;
            ColorWriteMask1 = ALL;
            ColorWriteMask2 = NONE;
            ColorWriteMask3 = NONE;
            ColorWriteMask4 = NONE;
            MultisampleEnable = false;
            AlphaToCoverage = false;
        };
        VertexShader = compile vs_5 fxo_entry21(g_particleTransformMode);
        PixelShader = compile ps_5 fxo_entry22(g_enableClusteredShading, g_particleTransformMode, g_particleTransparencyMode);
        HullShader = compile hs_5_0 fxo_entry5(g_particleTransparencyMode);
        DomainShader = compile ds_5_0 fxo_entry23(g_cloudsShadowMode, g_enableClusteredShading, g_particleTransformMode, g_particleTransparencyMode, g_shGridQuality);
    }
}

technique RenderOITTransmittance
{
    pass P0
    {
        RenderState = RenderState
        {
            BlendEnable = (g_particleTransparencyMode == 0) ? true : false;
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
            StencilRef = 1;
            StencilMask = 15;
            StencilWriteMask = 0;
            ColorWriteMask0 = ALL;
            ColorWriteMask1 = ALL;
            ColorWriteMask2 = RED;
            ColorWriteMask3 = NONE;
            ColorWriteMask4 = NONE;
            MultisampleEnable = false;
            AlphaToCoverage = false;
        };
        VertexShader = compile vs_4_0 fxo_entry24(g_particleQuality, g_particleTransformMode, g_particleTransparencyMode);
        PixelShader = compile ps_5 fxo_entry25(g_particleQuality, g_particleTransformMode, g_particleTransparencyMode);
    }
}

technique RenderOITTransmittanceLow
{
    pass P0
    {
        RenderState = RenderState
        {
            BlendEnable = (g_particleTransparencyMode == 0) ? true : false;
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
            StencilRef = 1;
            StencilMask = 15;
            StencilWriteMask = 0;
            ColorWriteMask0 = RED | GREEN;
            ColorWriteMask1 = (g_offscreenMode == 1) ? ALPHA : NONE;
            ColorWriteMask2 = NONE;
            ColorWriteMask3 = NONE;
            ColorWriteMask4 = NONE;
            MultisampleEnable = false;
            AlphaToCoverage = false;
        };
        VertexShader = compile vs_5 fxo_entry19(g_particleTransformMode, g_particleTransparencyMode);
        PixelShader = compile ps_5 fxo_entry26(g_particleTransformMode, g_particleTransparencyMode);
    }
}

