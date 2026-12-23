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
    float4 g_HDRParams : HDRParams;
    float4 g_envLumMultipliers : EnvLumMultipliers;
    float4 g_gammaCorrection : GammaCorrection;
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
int g_debugMode;
float4 g_neighborhoodSampleOffsets[5];
float4 g_neighborhoodSampleWeights[3];
float4 g_neighborhoodLowPassKernelWeights[3];
float4 g_historyBufferDRRParams;
float4 g_downsampledVelocityBufferDRRParams;
float4 g_prevDownsampledVelocityBufferDRRParams;
float4 g_toneMapperParams;
float g_accAlpha;

// --- selection variables ($Selection) ---
selection bool g_reverseDepthEnable : ReverseDepthEnabled = false : [true, false];
selection bool g_writeGBufferVelocity : WriteGBufferVelocity = false : [true, false];
selection TexFilterType g_mipFilter : MipFilter = LINEAR : [LINEAR, POINT, NONE];
selection TexFilterType g_minMagFilter : MinMagFilter = LINEAR : [ANISOTROPIC, LINEAR, POINT];
selection int g_maxAnisotropy : MaxAnisotropy = 1 : [16, 8, 4, 2, 1];
selection int g_mipMapLodBias : MipMapLodBias = 0 : [0, 1, 2];
selection StateColorMask g_shadowColorWriteMask : ShadowColorWriteMask = ALL : [ALL, NONE];
selection bool g_useSlopeScaledDepthBias : UseSlopeScaledDepthBias = false : [true, false];
selection bool g_useWireFrame : UseWireFrame = false : [true, false];
selection bool doubleSided < int exposed = 1; string name = "Double Sided"; string desc = "Whether the material is draw on both sides"; string groupName = "Material Settings.Params"; > = false : [true, false];
selection int srcBlend < int exposed = 1; string name = "Source Blend"; string desc = "D3D Source blend factor for blending with backbuffer"; string groupName = "Material Settings.Blend"; string control = "ComboBox"; string values = "('ZERO', 1);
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
selection int destBlend < int exposed = 1; string name = "Destination Blend"; string desc = "D3D Destination blend factor for blending with backbuffer"; string groupName = "Material Settings.Blend"; string control = "ComboBox"; string values = "('ZERO', 1);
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
selection int texAddressMode < int exposed = 1; string name = "Texture Address Mode"; string desc = "D3D Texture Address Mode"; string groupName = "Material Settings.Shading"; string control = "ComboBox"; string values = "('Wrap', 1);
('Mirror', 2);
('Clamp', 3);"; > = 1 : [1, 2, 3];
selection int g_scalarDownsampleLevel = 0 : [0, 1, 2];
selection bool g_opaqueOnly = false : [true, false];
selection bool g_oitParticles = false : [true, false];

Texture2D g_GBufferChannel0 : GBufferChannel0;
Texture2D g_GBufferChannel1 : GBufferChannel1;
Texture2D g_GBufferChannel2 : GBufferChannel2;
Texture2D g_GBufferChannel3 : GBufferChannel3;
Texture2D g_GBufferChannel4 : GBufferChannel4;
Texture2D g_PMREM : PMREM;
Texture2D g_EnvBRDFLut : EnvBRDFLut;
Texture2D g_normalsGGXRough : NormalsGGXRough;
Texture2D g_hierarchicalZMap : HierarchicalZMap;
Texture2D g_staticDirtNormalMap : StaticDirtNormal;
Texture2D g_hammersleyLUT : HammersleyLUT;
Texture2D g_noiseMap : NoiseMap;
Texture2D g_bitwiseLUTMap : BitwiseLUTMap;
Texture2D g_speedTreeMaterialsMap : SpeedTreeMaterials;
Texture2D g_speedTreePropertyAtlas : SpeedTreeProperties;
Texture2D g_ssShadowMap : ShadowScreenSpaceMap;
Texture2D g_depthBasedEffectsTexture : DepthBasedEffectsTexture;
Texture2D g_SSRMap : SSRmap;
Texture2D g_SSRSourceMap : SSRSourcemap;
Texture2D g_decalsBuffer0 : DecalsBuffer0;
Texture2D g_decalsBuffer1 : DecalsBuffer1;
Texture2D g_decalsBuffer2 : DecalsBuffer2;
Texture2D g_decalsBuffer3 : DecalsBuffer3;
Texture2D g_decalsBufferDepth : DecalsBufferDepth;
Texture2DArray g_gpuDecalsGradientsAtlas : GpuDecalsGradients;
Texture2DArray g_defaultMicroDetailAtlas : DefaultMicroDetailAtlas;
Texture2D g_ditherTexture : DitherTexture;
Texture2D g_moments : OITMoments;
Texture2D g_opticalDepth : OITOpticalDepth;
Texture3D g_volumetricFogTexture : VolumetricFogTexture;
Texture2D g_asmIndexTexture : AsmIndexTexture;
Texture2D g_asmDistantIndexTexture : AsmDistantIndexTexture;
Texture2D g_asmDemTexture : AsmDemTexture;
Texture2D g_asmDepthAtlasTexture : AsmDepthAtlasTexture;
Texture2D g_vsmDepthAtlasTexture : VsmDepthAtlasTexture;
Texture3D g_shGrid3D : SHGrid;
Texture3D g_localLightsFrustum : LocalLightsFrustum;
StructuredBuffer g_lightIndexList : LightIndexList;
Texture2D g_forceFieldTexture : ForceFieldTexture;
Texture2D g_forceFieldPrevTexture : ForceFieldPrevTexture;
Texture2D g_atlasTilesHM : TerrainAtlasHM;
Texture2D g_atlasIndirectHM : TerrainAtlasIndirectHM;
Texture2D g_lastFrameAvgLumMap : LastFrameAvgLumMap;
Texture2D g_visTunnelParticlesTex : VisibilityTunnelParticlesTexture;
Texture2D g_visTunnelObjectsTex : VisibilityTunnelObjectsTexture;
Texture2DArray g_lightMaskTexture2DArray : LightMaskTexture2DArray;
Texture2D g_srcBuffer;
Texture2D g_historyBuffer;
Texture2D g_avgLumBuffer;
Texture2D g_downsampledVelocityBuffer;
Texture2D g_prevDownsampledVelocityBuffer;
Texture2D g_offscreenParticlesColorBuffer;
Texture2D g_offscreenParticlesAlphaBuffer;
Texture2D g_stencilBuffer;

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
sampler g_avgLumBufferSampler = sampler_state
{
    Texture = g_avgLumBuffer;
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

sampler g_downsampledVelocitySampler = sampler_state
{
    Texture = g_downsampledVelocityBuffer;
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

sampler g_historyBufferSampler = sampler_state
{
    Texture = g_historyBuffer;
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

sampler g_offscreenParticlesColorSampler = sampler_state
{
    Texture = g_offscreenParticlesColorBuffer;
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

sampler g_prevDownsampledVelocitySampler = sampler_state
{
    Texture = g_prevDownsampledVelocityBuffer;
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

sampler g_srcBufferSampler = sampler_state
{
    Texture = g_srcBuffer;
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
    float3 texcoord0 : TEXCOORD0;
    float2 texcoord1 : TEXCOORD1;
};

struct PS_OUTPUT
{
    float4 sv_target0 : SV_Target0;
};

struct PS_OUTPUT_1
{
    float4 sv_target0 : SV_Target0;
    float4 sv_target1 : SV_Target1;
};

struct VS_INPUT
{
    float4 position0 : POSITION0;
    float2 texcoord0 : TEXCOORD0;
};

VS_OUTPUT fxo_entry0(VS_INPUT input)
{
    VS_OUTPUT output;
    float4 v0 = 0;
    float4 v1 = 0;
    float4 o0 = 0;
    float4 o1 = 0;
    float4 o2 = 0;
    uint4 r0 = 0u;
    uint4 r1 = 0u;
    float4 fxo_shader_fxo_cb_1[74];
    fxo_shader_fxo_cb_1[0] = float4(g_viewMat[0][0], g_viewMat[0][1], g_viewMat[0][2], g_viewMat[0][3]);
    fxo_shader_fxo_cb_1[1] = float4(g_viewMat[1][0], g_viewMat[1][1], g_viewMat[1][2], g_viewMat[1][3]);
    fxo_shader_fxo_cb_1[2] = float4(g_viewMat[2][0], g_viewMat[2][1], g_viewMat[2][2], g_viewMat[2][3]);
    fxo_shader_fxo_cb_1[3] = float4(g_viewMat[3][0], g_viewMat[3][1], g_viewMat[3][2], g_viewMat[3][3]);
    fxo_shader_fxo_cb_1[4] = float4(g_invViewMat[0][0], g_invViewMat[0][1], g_invViewMat[0][2], g_invViewMat[0][3]);
    fxo_shader_fxo_cb_1[5] = float4(g_invViewMat[1][0], g_invViewMat[1][1], g_invViewMat[1][2], g_invViewMat[1][3]);
    fxo_shader_fxo_cb_1[6] = float4(g_invViewMat[2][0], g_invViewMat[2][1], g_invViewMat[2][2], g_invViewMat[2][3]);
    fxo_shader_fxo_cb_1[7] = float4(g_invViewMat[3][0], g_invViewMat[3][1], g_invViewMat[3][2], g_invViewMat[3][3]);
    fxo_shader_fxo_cb_1[8] = float4(g_projMat[0][0], g_projMat[0][1], g_projMat[0][2], g_projMat[0][3]);
    fxo_shader_fxo_cb_1[9] = float4(g_projMat[1][0], g_projMat[1][1], g_projMat[1][2], g_projMat[1][3]);
    fxo_shader_fxo_cb_1[10] = float4(g_projMat[2][0], g_projMat[2][1], g_projMat[2][2], g_projMat[2][3]);
    fxo_shader_fxo_cb_1[11] = float4(g_projMat[3][0], g_projMat[3][1], g_projMat[3][2], g_projMat[3][3]);
    fxo_shader_fxo_cb_1[12] = float4(g_viewProjMat[0][0], g_viewProjMat[0][1], g_viewProjMat[0][2], g_viewProjMat[0][3]);
    fxo_shader_fxo_cb_1[13] = float4(g_viewProjMat[1][0], g_viewProjMat[1][1], g_viewProjMat[1][2], g_viewProjMat[1][3]);
    fxo_shader_fxo_cb_1[14] = float4(g_viewProjMat[2][0], g_viewProjMat[2][1], g_viewProjMat[2][2], g_viewProjMat[2][3]);
    fxo_shader_fxo_cb_1[15] = float4(g_viewProjMat[3][0], g_viewProjMat[3][1], g_viewProjMat[3][2], g_viewProjMat[3][3]);
    fxo_shader_fxo_cb_1[16] = float4(g_invViewProjMat[0][0], g_invViewProjMat[0][1], g_invViewProjMat[0][2], g_invViewProjMat[0][3]);
    fxo_shader_fxo_cb_1[17] = float4(g_invViewProjMat[1][0], g_invViewProjMat[1][1], g_invViewProjMat[1][2], g_invViewProjMat[1][3]);
    fxo_shader_fxo_cb_1[18] = float4(g_invViewProjMat[2][0], g_invViewProjMat[2][1], g_invViewProjMat[2][2], g_invViewProjMat[2][3]);
    fxo_shader_fxo_cb_1[19] = float4(g_invViewProjMat[3][0], g_invViewProjMat[3][1], g_invViewProjMat[3][2], g_invViewProjMat[3][3]);
    fxo_shader_fxo_cb_1[20] = float4(g_lastViewProjMat[0][0], g_lastViewProjMat[0][1], g_lastViewProjMat[0][2], g_lastViewProjMat[0][3]);
    fxo_shader_fxo_cb_1[21] = float4(g_lastViewProjMat[1][0], g_lastViewProjMat[1][1], g_lastViewProjMat[1][2], g_lastViewProjMat[1][3]);
    fxo_shader_fxo_cb_1[22] = float4(g_lastViewProjMat[2][0], g_lastViewProjMat[2][1], g_lastViewProjMat[2][2], g_lastViewProjMat[2][3]);
    fxo_shader_fxo_cb_1[23] = float4(g_lastViewProjMat[3][0], g_lastViewProjMat[3][1], g_lastViewProjMat[3][2], g_lastViewProjMat[3][3]);
    fxo_shader_fxo_cb_1[24] = float4(g_jitteredViewProjMat[0][0], g_jitteredViewProjMat[0][1], g_jitteredViewProjMat[0][2], g_jitteredViewProjMat[0][3]);
    fxo_shader_fxo_cb_1[25] = float4(g_jitteredViewProjMat[1][0], g_jitteredViewProjMat[1][1], g_jitteredViewProjMat[1][2], g_jitteredViewProjMat[1][3]);
    fxo_shader_fxo_cb_1[26] = float4(g_jitteredViewProjMat[2][0], g_jitteredViewProjMat[2][1], g_jitteredViewProjMat[2][2], g_jitteredViewProjMat[2][3]);
    fxo_shader_fxo_cb_1[27] = float4(g_jitteredViewProjMat[3][0], g_jitteredViewProjMat[3][1], g_jitteredViewProjMat[3][2], g_jitteredViewProjMat[3][3]);
    fxo_shader_fxo_cb_1[28] = float4(g_jitteredProjMat[0][0], g_jitteredProjMat[0][1], g_jitteredProjMat[0][2], g_jitteredProjMat[0][3]);
    fxo_shader_fxo_cb_1[29] = float4(g_jitteredProjMat[1][0], g_jitteredProjMat[1][1], g_jitteredProjMat[1][2], g_jitteredProjMat[1][3]);
    fxo_shader_fxo_cb_1[30] = float4(g_jitteredProjMat[2][0], g_jitteredProjMat[2][1], g_jitteredProjMat[2][2], g_jitteredProjMat[2][3]);
    fxo_shader_fxo_cb_1[31] = float4(g_jitteredProjMat[3][0], g_jitteredProjMat[3][1], g_jitteredProjMat[3][2], g_jitteredProjMat[3][3]);
    fxo_shader_fxo_cb_1[32] = float4(g_environmentMat[0][0], g_environmentMat[0][1], g_environmentMat[0][2], g_environmentMat[0][3]);
    fxo_shader_fxo_cb_1[33] = float4(g_environmentMat[1][0], g_environmentMat[1][1], g_environmentMat[1][2], g_environmentMat[1][3]);
    fxo_shader_fxo_cb_1[34] = float4(g_environmentMat[2][0], g_environmentMat[2][1], g_environmentMat[2][2], g_environmentMat[2][3]);
    fxo_shader_fxo_cb_1[35] = float4(g_environmentMat[3][0], g_environmentMat[3][1], g_environmentMat[3][2], g_environmentMat[3][3]);
    fxo_shader_fxo_cb_1[36] = float4(g_cameraDirsWS[0][0], g_cameraDirsWS[0][1], g_cameraDirsWS[0][2], g_cameraDirsWS[0][3]);
    fxo_shader_fxo_cb_1[37] = float4(g_cameraDirsWS[1][0], g_cameraDirsWS[1][1], g_cameraDirsWS[1][2], g_cameraDirsWS[1][3]);
    fxo_shader_fxo_cb_1[38] = float4(g_cameraDirsWS[2][0], g_cameraDirsWS[2][1], g_cameraDirsWS[2][2], g_cameraDirsWS[2][3]);
    fxo_shader_fxo_cb_1[39] = float4(g_cameraDirsWS[3][0], g_cameraDirsWS[3][1], g_cameraDirsWS[3][2], g_cameraDirsWS[3][3]);
    fxo_shader_fxo_cb_1[40] = float4(g_cameraDirsVS[0][0], g_cameraDirsVS[0][1], g_cameraDirsVS[0][2], g_cameraDirsVS[0][3]);
    fxo_shader_fxo_cb_1[41] = float4(g_cameraDirsVS[1][0], g_cameraDirsVS[1][1], g_cameraDirsVS[1][2], g_cameraDirsVS[1][3]);
    fxo_shader_fxo_cb_1[42] = float4(g_cameraDirsVS[2][0], g_cameraDirsVS[2][1], g_cameraDirsVS[2][2], g_cameraDirsVS[2][3]);
    fxo_shader_fxo_cb_1[43] = float4(g_cameraDirsVS[3][0], g_cameraDirsVS[3][1], g_cameraDirsVS[3][2], g_cameraDirsVS[3][3]);
    fxo_shader_fxo_cb_1[44] = float4(g_asmDistantIndexTexMat[0][0], g_asmDistantIndexTexMat[0][1], g_asmDistantIndexTexMat[0][2], g_asmDistantIndexTexMat[0][3]);
    fxo_shader_fxo_cb_1[45] = float4(g_asmDistantIndexTexMat[1][0], g_asmDistantIndexTexMat[1][1], g_asmDistantIndexTexMat[1][2], g_asmDistantIndexTexMat[1][3]);
    fxo_shader_fxo_cb_1[46] = float4(g_asmDistantIndexTexMat[2][0], g_asmDistantIndexTexMat[2][1], g_asmDistantIndexTexMat[2][2], g_asmDistantIndexTexMat[2][3]);
    fxo_shader_fxo_cb_1[47] = float4(g_asmDistantIndexTexMat[3][0], g_asmDistantIndexTexMat[3][1], g_asmDistantIndexTexMat[3][2], g_asmDistantIndexTexMat[3][3]);
    fxo_shader_fxo_cb_1[48] = float4(g_asmIndexTexMat[0][0], g_asmIndexTexMat[0][1], g_asmIndexTexMat[0][2], g_asmIndexTexMat[0][3]);
    fxo_shader_fxo_cb_1[49] = float4(g_asmIndexTexMat[1][0], g_asmIndexTexMat[1][1], g_asmIndexTexMat[1][2], g_asmIndexTexMat[1][3]);
    fxo_shader_fxo_cb_1[50] = float4(g_asmIndexTexMat[2][0], g_asmIndexTexMat[2][1], g_asmIndexTexMat[2][2], g_asmIndexTexMat[2][3]);
    fxo_shader_fxo_cb_1[51] = float4(g_asmIndexTexMat[3][0], g_asmIndexTexMat[3][1], g_asmIndexTexMat[3][2], g_asmIndexTexMat[3][3]);
    fxo_shader_fxo_cb_1[52] = float4(g_asmInvDistantIndexTexMat[0][0], g_asmInvDistantIndexTexMat[0][1], g_asmInvDistantIndexTexMat[0][2], g_asmInvDistantIndexTexMat[0][3]);
    fxo_shader_fxo_cb_1[53] = float4(g_asmInvDistantIndexTexMat[1][0], g_asmInvDistantIndexTexMat[1][1], g_asmInvDistantIndexTexMat[1][2], g_asmInvDistantIndexTexMat[1][3]);
    fxo_shader_fxo_cb_1[54] = float4(g_asmInvDistantIndexTexMat[2][0], g_asmInvDistantIndexTexMat[2][1], g_asmInvDistantIndexTexMat[2][2], g_asmInvDistantIndexTexMat[2][3]);
    fxo_shader_fxo_cb_1[55] = float4(g_asmInvDistantIndexTexMat[3][0], g_asmInvDistantIndexTexMat[3][1], g_asmInvDistantIndexTexMat[3][2], g_asmInvDistantIndexTexMat[3][3]);
    fxo_shader_fxo_cb_1[56] = float4(g_asmInvIndexTexMat[0][0], g_asmInvIndexTexMat[0][1], g_asmInvIndexTexMat[0][2], g_asmInvIndexTexMat[0][3]);
    fxo_shader_fxo_cb_1[57] = float4(g_asmInvIndexTexMat[1][0], g_asmInvIndexTexMat[1][1], g_asmInvIndexTexMat[1][2], g_asmInvIndexTexMat[1][3]);
    fxo_shader_fxo_cb_1[58] = float4(g_asmInvIndexTexMat[2][0], g_asmInvIndexTexMat[2][1], g_asmInvIndexTexMat[2][2], g_asmInvIndexTexMat[2][3]);
    fxo_shader_fxo_cb_1[59] = float4(g_asmInvIndexTexMat[3][0], g_asmInvIndexTexMat[3][1], g_asmInvIndexTexMat[3][2], g_asmInvIndexTexMat[3][3]);
    fxo_shader_fxo_cb_1[60] = float4(g_worldReconstructionMat[0][0], g_worldReconstructionMat[0][1], g_worldReconstructionMat[0][2], g_worldReconstructionMat[0][3]);
    fxo_shader_fxo_cb_1[61] = float4(g_worldReconstructionMat[1][0], g_worldReconstructionMat[1][1], g_worldReconstructionMat[1][2], g_worldReconstructionMat[1][3]);
    fxo_shader_fxo_cb_1[62] = float4(g_worldReconstructionMat[2][0], g_worldReconstructionMat[2][1], g_worldReconstructionMat[2][2], g_worldReconstructionMat[2][3]);
    fxo_shader_fxo_cb_1[63] = float4(g_worldReconstructionMat[3][0], g_worldReconstructionMat[3][1], g_worldReconstructionMat[3][2], g_worldReconstructionMat[3][3]);
    fxo_shader_fxo_cb_1[64] = float4(g_fogParamsView.x, g_fogParamsView.y, g_fogParamsView.z, g_fogParamsView.w);
    fxo_shader_fxo_cb_1[65] = float4(g_cameraPos.x, g_cameraPos.y, g_cameraPos.z, g_cameraPos.w);
    fxo_shader_fxo_cb_1[66] = float4(g_lastCameraPos.x, g_lastCameraPos.y, g_lastCameraPos.z, g_lastCameraPos.w);
    fxo_shader_fxo_cb_1[67] = float4(g_lodCameraPos.x, g_lodCameraPos.y, g_lodCameraPos.z, g_lodCameraPos.w);
    fxo_shader_fxo_cb_1[68] = float4(g_cameraDir.x, g_cameraDir.y, g_cameraDir.z, 0.0f);
    fxo_shader_fxo_cb_1[69] = float4(g_farNearPlane.x, g_farNearPlane.y, g_farNearPlane.z, g_farNearPlane.w);
    fxo_shader_fxo_cb_1[70] = float4(g_farPlane.x, g_farPlane.y, g_farPlane.z, g_farPlane.w);
    fxo_shader_fxo_cb_1[71] = float4(g_shadowAlgoParams.x, g_shadowAlgoParams.y, g_shadowAlgoParams.z, g_shadowAlgoParams.w);
    fxo_shader_fxo_cb_1[72] = float4(g_clipPlane.x, g_clipPlane.y, g_clipPlane.z, g_clipPlane.w);
    fxo_shader_fxo_cb_1[73] = float4(asfloat((g_clipPlaneEnable) ? 0xffffffffu : 0u), 0.0f, 0.0f, 0.0f);

    v0.xyzw = input.position0;
    v1.xy = input.texcoord0;

    o0.xy = (v0.xyxx).xy;
    o0.zw = (float4(0.0f, 0.0f, 0.0f, 1.0f)).zw;
    precise float4 fxo_shader_fxo_precise_71 = (-float4(g_cameraDirsWS[0][0], g_cameraDirsWS[0][1], g_cameraDirsWS[0][2], g_cameraDirsWS[0][3]).xyzx) + float4(g_cameraDirsWS[1][0], g_cameraDirsWS[1][1], g_cameraDirsWS[1][2], g_cameraDirsWS[1][3]).xyzx;
    r0.xyz = asuint((fxo_shader_fxo_precise_71)).xyz;
    precise float4 fxo_shader_fxo_precise_358 = asfloat(r0.xyzx) * float4(g_TAAParams.x, g_TAAParams.y, g_TAAParams.z, g_TAAParams.w).yyyy;
    r0.xyz = asuint((fxo_shader_fxo_precise_358)).xyz;
    precise float4 fxo_shader_fxo_precise_533 = (-float4(g_cameraDirsWS[0][0], g_cameraDirsWS[0][1], g_cameraDirsWS[0][2], g_cameraDirsWS[0][3]).xyzx) + float4(g_cameraDirsWS[2][0], g_cameraDirsWS[2][1], g_cameraDirsWS[2][2], g_cameraDirsWS[2][3]).xyzx;
    r1.xyz = asuint((fxo_shader_fxo_precise_533)).xyz;
    precise float4 fxo_shader_fxo_precise_822 = mad(asfloat(r1.xyzx), float4(g_TAAParams.x, g_TAAParams.y, g_TAAParams.z, g_TAAParams.w).xxxx, asfloat(r0.xyzx));
    r0.xyz = asuint((fxo_shader_fxo_precise_822)).xyz;
    r0.w = asuint((asfloat(uint4(v0.zzzz)))).w;
    precise float4 fxo_shader_fxo_precise_1067 = (-asfloat(r0.xyzx)) + fxo_shader_fxo_cb_1[(36 + asuint((asfloat(r0.wwww)).x))].xyzx;
    o1.xyz = (fxo_shader_fxo_precise_1067).xyz;
    o2.xy = (v1.xyxx).xy;
    output.sv_position0 = o0.xyzw;
    output.texcoord0 = o1.xyz;
    output.texcoord1 = o2.xy;
    return output;
}

PS_OUTPUT fxo_entry1(VS_OUTPUT input)
{
    PS_OUTPUT output;
    float4 v0 = 0;
    float4 v1 = 0;
    float4 v2 = 0;
    float4 o0 = 0;
    uint4 r0 = 0u;
    uint4 r1 = 0u;

    v0.xyzw = input.sv_position0;
    v1.xyz = input.texcoord0;
    v2.xy = input.texcoord1;

    r0.xy = asuint((saturate(v2.xyxx))).xy;
    precise float4 fxo_shader_fxo_precise_44 = asfloat(r0.xyxx) * float4(g_DRRParams.x, g_DRRParams.y, g_DRRParams.z, g_DRRParams.w).xyxx;
    r0.xy = asuint((fxo_shader_fxo_precise_44)).xy;
    r0.xyzw = asuint((tex2Dlod(g_srcBufferSampler, float4(asfloat(r0.xyxx).xy, 0.0f, (0.0f).xxxx.x)).xyzw)).xyzw;
    r0.w = asuint((dot(asfloat(r0.xyzx).xyz, float4(0.299f, 0.587f, 0.114f, 0.0f).xyz).xxxx)).w;
    precise float4 fxo_shader_fxo_precise_415 = (-asfloat(r0.wwww)) + (1.0f).xxxx;
    r0.w = asuint((fxo_shader_fxo_precise_415)).w;
    precise float4 fxo_shader_fxo_precise_528 = asfloat(r0.xyzx) / asfloat(r0.wwww);
    r0.xyz = asuint((fxo_shader_fxo_precise_528)).xyz;
    precise float4 fxo_shader_fxo_precise_648 = asfloat(r0.xyzx) * asfloat(r0.xyzx);
    r0.xyz = asuint((fxo_shader_fxo_precise_648)).xyz;
    r1.xyzw = asuint((tex2Dlod(g_avgLumBufferSampler, float4(float4(0.0f, 0.0f, 0.0f, 0.0f).xy, 0.0f, (0.0f).xxxx.x)).xyzw)).xyzw;
    precise float4 fxo_shader_fxo_precise_895 = asfloat(r1.xxxx) / float4(g_toneMapperParams.x, g_toneMapperParams.y, g_toneMapperParams.z, g_toneMapperParams.w).xxxx;
    r0.w = asuint((fxo_shader_fxo_precise_895)).w;
    precise float4 fxo_shader_fxo_precise_1094 = asfloat(r0.wwww) * asfloat(r0.xyzx);
    o0.xyz = (fxo_shader_fxo_precise_1094).xyz;
    o0.w = ((0.0f).xxxx).w;
    output.sv_target0 = o0.xyzw;
    return output;
}

PS_OUTPUT fxo_entry2(VS_OUTPUT input)
{
    PS_OUTPUT output;
    float4 v0 = 0;
    float4 v1 = 0;
    float4 v2 = 0;
    float4 o0 = 0;
    uint4 r0 = 0u;
    uint4 r1 = 0u;

    v0.xyzw = input.sv_position0;
    v1.xyz = input.texcoord0;
    v2.xy = input.texcoord1;

    precise float4 fxo_shader_fxo_precise_0 = saturate(v0.xyxx * float4(g_TAAParams.x, g_TAAParams.y, g_TAAParams.z, g_TAAParams.w).zwzz);
    r0.xy = asuint((fxo_shader_fxo_precise_0)).xy;
    precise float4 fxo_shader_fxo_precise_170 = asfloat(r0.xyxx) * float4(g_DRRParams.x, g_DRRParams.y, g_DRRParams.z, g_DRRParams.w).xyxx;
    r0.xy = asuint((fxo_shader_fxo_precise_170)).xy;
    r0.xyzw = asuint((tex2Dlod(g_srcBufferSampler, float4(asfloat(r0.xyxx).xy, 0.0f, (0.0f).xxxx.x)).xyzw)).xyzw;
    r1.xyzw = asuint((tex2Dlod(g_avgLumBufferSampler, float4(float4(0.0f, 0.0f, 0.0f, 0.0f).xy, 0.0f, (0.0f).xxxx.x)).xyzw)).xyzw;
    precise float4 fxo_shader_fxo_precise_582 = float4(g_toneMapperParams.x, g_toneMapperParams.y, g_toneMapperParams.z, g_toneMapperParams.w).xxxx / asfloat(r1.xxxx);
    r0.w = asuint((fxo_shader_fxo_precise_582)).w;
    precise float4 fxo_shader_fxo_precise_781 = asfloat(r0.wwww) * asfloat(r0.xyzx);
    r0.xyz = asuint((fxo_shader_fxo_precise_781)).xyz;
    r0.xyz = asuint((rsqrt(asfloat(r0.xyzx)))).xyz;
    precise float4 fxo_shader_fxo_precise_953 = float4(1.0f, 1.0f, 1.0f, 1.0f) / asfloat(r0.xyzx);
    r0.xyz = asuint((fxo_shader_fxo_precise_953)).xyz;
    r0.w = asuint((dot(asfloat(r0.xyzx).xyz, float4(0.299f, 0.587f, 0.114f, 0.0f).xyz).xxxx)).w;
    precise float4 fxo_shader_fxo_precise_1174 = asfloat(r0.wwww) + (1.0f).xxxx;
    r0.w = asuint((fxo_shader_fxo_precise_1174)).w;
    precise float4 fxo_shader_fxo_precise_1287 = asfloat(r0.xyzx) / asfloat(r0.wwww);
    o0.xyz = (fxo_shader_fxo_precise_1287).xyz;
    o0.w = ((1.0f).xxxx).w;
    output.sv_target0 = o0.xyzw;
    return output;
}

PS_OUTPUT fxo_entry3(VS_OUTPUT input, uniform bool fxo_selection0)
{
    PS_OUTPUT output;
    float4 v0 = 0;
    float4 v1 = 0;
    float4 v2 = 0;
    float4 o0 = 0;
    uint4 r0 = 0u;
    uint4 r1 = 0u;
    uint4 r2 = 0u;
    uint4 r3 = 0u;
    uint4 r4 = 0u;
    uint4 r5 = 0u;
    uint4 r6 = 0u;
    uint4 r7 = 0u;
    uint4 r8 = 0u;
    uint4 r9 = 0u;
    uint4 r10 = 0u;
    uint4 r11 = 0u;
    uint4 r12 = 0u;
    uint4 r13 = 0u;
    uint4 r14 = 0u;
    uint4 r15 = 0u;
    uint4 r16 = 0u;
    uint4 r17 = 0u;

    v0.xyzw = input.sv_position0;
    v1.xyz = input.texcoord0;
    v2.xy = input.texcoord1;

    r0.xy = asuint((saturate(v2.xyxx))).xy;
    precise float4 fxo_shader_fxo_precise_44 = asfloat(r0.xxxy) * float4(g_DRRParams.x, g_DRRParams.y, g_DRRParams.z, g_DRRParams.w).xxxy;
    r0.zw = asuint((fxo_shader_fxo_precise_44)).zw;
    r1.xyzw = asuint((tex2Dlod(g_srcBufferSampler, float4(asfloat(r0.zwzz).xy, 0.0f, (0.0f).xxxx.x)).xyzw)).xyzw;
    precise float4 fxo_shader_fxo_precise_328 = mad(asfloat(r0.xyxx), float4(g_DRRParams.x, g_DRRParams.y, g_DRRParams.z, g_DRRParams.w).xyxx, float4(g_neighborhoodSampleOffsets[0].x, g_neighborhoodSampleOffsets[0].y, g_neighborhoodSampleOffsets[0].z, g_neighborhoodSampleOffsets[0].w).zwzz);
    r2.xy = asuint((fxo_shader_fxo_precise_328)).xy;
    r2.xyzw = asuint((tex2Dlod(g_srcBufferSampler, float4(asfloat(r2.xyxx).xy, 0.0f, (0.0f).xxxx.x)).xyzw)).xyzw;
    precise float4 fxo_shader_fxo_precise_767 = asfloat(r2.xyzw) * float4(g_neighborhoodSampleWeights[0].x, g_neighborhoodSampleWeights[0].y, g_neighborhoodSampleWeights[0].z, g_neighborhoodSampleWeights[0].w).yyyy;
    r3.xyzw = asuint((fxo_shader_fxo_precise_767)).xyzw;
    precise float4 fxo_shader_fxo_precise_1020 = mad(float4(g_neighborhoodSampleWeights[0].x, g_neighborhoodSampleWeights[0].y, g_neighborhoodSampleWeights[0].z, g_neighborhoodSampleWeights[0].w).xxxx, asfloat(r1.xyzw), asfloat(r3.xyzw));
    r3.xyzw = asuint((fxo_shader_fxo_precise_1020)).xyzw;
    precise float4 fxo_shader_fxo_precise_1297 = mad(asfloat(r0.xyxy), float4(g_DRRParams.x, g_DRRParams.y, g_DRRParams.z, g_DRRParams.w).xyxy, float4(g_neighborhoodSampleOffsets[1].x, g_neighborhoodSampleOffsets[1].y, g_neighborhoodSampleOffsets[1].z, g_neighborhoodSampleOffsets[1].w).xyzw);
    r4.xyzw = asuint((fxo_shader_fxo_precise_1297)).xyzw;
    r5.xyzw = asuint((tex2Dlod(g_srcBufferSampler, float4(asfloat(r4.xyxx).xy, 0.0f, (0.0f).xxxx.x)).xyzw)).xyzw;
    precise float4 fxo_shader_fxo_precise_1742 = mad(float4(g_neighborhoodSampleWeights[0].x, g_neighborhoodSampleWeights[0].y, g_neighborhoodSampleWeights[0].z, g_neighborhoodSampleWeights[0].w).zzzz, asfloat(r5.xyzw), asfloat(r3.xyzw));
    r3.xyzw = asuint((fxo_shader_fxo_precise_1742)).xyzw;
    r4.xyzw = asuint((tex2Dlod(g_srcBufferSampler, float4(asfloat(r4.zwzz).xy, 0.0f, (0.0f).xxxx.x)).xyzw)).xyzw;
    precise float4 fxo_shader_fxo_precise_2132 = mad(float4(g_neighborhoodSampleWeights[0].x, g_neighborhoodSampleWeights[0].y, g_neighborhoodSampleWeights[0].z, g_neighborhoodSampleWeights[0].w).wwww, asfloat(r4.xyzw), asfloat(r3.xyzw));
    r3.xyzw = asuint((fxo_shader_fxo_precise_2132)).xyzw;
    precise float4 fxo_shader_fxo_precise_2409 = mad(asfloat(r0.xyxy), float4(g_DRRParams.x, g_DRRParams.y, g_DRRParams.z, g_DRRParams.w).xyxy, float4(g_neighborhoodSampleOffsets[2].x, g_neighborhoodSampleOffsets[2].y, g_neighborhoodSampleOffsets[2].z, g_neighborhoodSampleOffsets[2].w).xyzw);
    r6.xyzw = asuint((fxo_shader_fxo_precise_2409)).xyzw;
    r7.xyzw = asuint((tex2Dlod(g_srcBufferSampler, float4(asfloat(r6.xyxx).xy, 0.0f, (0.0f).xxxx.x)).xyzw)).xyzw;
    precise float4 fxo_shader_fxo_precise_2854 = mad(float4(g_neighborhoodSampleWeights[1].x, g_neighborhoodSampleWeights[1].y, g_neighborhoodSampleWeights[1].z, g_neighborhoodSampleWeights[1].w).xxxx, asfloat(r7.xyzw), asfloat(r3.xyzw));
    r3.xyzw = asuint((fxo_shader_fxo_precise_2854)).xyzw;
    r6.xyzw = asuint((tex2Dlod(g_srcBufferSampler, float4(asfloat(r6.zwzz).xy, 0.0f, (0.0f).xxxx.x)).xyzw)).xyzw;
    precise float4 fxo_shader_fxo_precise_3244 = mad(float4(g_neighborhoodSampleWeights[1].x, g_neighborhoodSampleWeights[1].y, g_neighborhoodSampleWeights[1].z, g_neighborhoodSampleWeights[1].w).yyyy, asfloat(r6.xyzw), asfloat(r3.xyzw));
    r3.xyzw = asuint((fxo_shader_fxo_precise_3244)).xyzw;
    precise float4 fxo_shader_fxo_precise_3521 = mad(asfloat(r0.xyxy), float4(g_DRRParams.x, g_DRRParams.y, g_DRRParams.z, g_DRRParams.w).xyxy, float4(g_neighborhoodSampleOffsets[3].x, g_neighborhoodSampleOffsets[3].y, g_neighborhoodSampleOffsets[3].z, g_neighborhoodSampleOffsets[3].w).xyzw);
    r8.xyzw = asuint((fxo_shader_fxo_precise_3521)).xyzw;
    r9.xyzw = asuint((tex2Dlod(g_srcBufferSampler, float4(asfloat(r8.xyxx).xy, 0.0f, (0.0f).xxxx.x)).xyzw)).xyzw;
    precise float4 fxo_shader_fxo_precise_3966 = mad(float4(g_neighborhoodSampleWeights[1].x, g_neighborhoodSampleWeights[1].y, g_neighborhoodSampleWeights[1].z, g_neighborhoodSampleWeights[1].w).zzzz, asfloat(r9.xyzw), asfloat(r3.xyzw));
    r3.xyzw = asuint((fxo_shader_fxo_precise_3966)).xyzw;
    r8.xyzw = asuint((tex2Dlod(g_srcBufferSampler, float4(asfloat(r8.zwzz).xy, 0.0f, (0.0f).xxxx.x)).xyzw)).xyzw;
    precise float4 fxo_shader_fxo_precise_4356 = mad(float4(g_neighborhoodSampleWeights[1].x, g_neighborhoodSampleWeights[1].y, g_neighborhoodSampleWeights[1].z, g_neighborhoodSampleWeights[1].w).wwww, asfloat(r8.xyzw), asfloat(r3.xyzw));
    r3.xyzw = asuint((fxo_shader_fxo_precise_4356)).xyzw;
    precise float4 fxo_shader_fxo_precise_4633 = mad(asfloat(r0.xyxx), float4(g_DRRParams.x, g_DRRParams.y, g_DRRParams.z, g_DRRParams.w).xyxx, float4(g_neighborhoodSampleOffsets[4].x, g_neighborhoodSampleOffsets[4].y, g_neighborhoodSampleOffsets[4].z, g_neighborhoodSampleOffsets[4].w).xyxx);
    r10.xy = asuint((fxo_shader_fxo_precise_4633)).xy;
    r10.xyzw = asuint((tex2Dlod(g_srcBufferSampler, float4(asfloat(r10.xyxx).xy, 0.0f, (0.0f).xxxx.x)).xyzw)).xyzw;
    precise float4 fxo_shader_fxo_precise_5077 = mad(float4(g_neighborhoodSampleWeights[2].x, g_neighborhoodSampleWeights[2].y, g_neighborhoodSampleWeights[2].z, g_neighborhoodSampleWeights[2].w).xxxx, asfloat(r10.xyzw), asfloat(r3.xyzw));
    r3.xyzw = asuint((fxo_shader_fxo_precise_5077)).xyzw;
    r11.xyzw = asuint((g_hierarchicalZMap.SampleLevel(SS_FILTER_POINT_ADDRESS_CLAMP_shared, asfloat(r0.zwzz).xy, (0.0f).xxxx.x).xyzw)).xyzw;
    r11.x = asuint((abs(asfloat(r11.xxxx)))).x;
    precise float4 fxo_shader_fxo_precise_5543 = mad(float4(g_TAAParams.x, g_TAAParams.y, g_TAAParams.z, g_TAAParams.w).zzwz, float4(0.0f, 2.0f, 2.0f, 0.0f), v2.xxyx);
    r12.yz = asuint((fxo_shader_fxo_precise_5543)).yz;
    r13.xy = asuint((saturate(asfloat(r12.yzyy)))).xy;
    precise float4 fxo_shader_fxo_precise_5801 = asfloat(r13.xyxx) * float4(g_DRRParams.x, g_DRRParams.y, g_DRRParams.z, g_DRRParams.w).xyxx;
    r13.xy = asuint((fxo_shader_fxo_precise_5801)).xy;
    r13.xyzw = asuint((g_hierarchicalZMap.SampleLevel(SS_FILTER_POINT_ADDRESS_CLAMP_shared, asfloat(r13.xyxx).xy, (0.0f).xxxx.x).xyzw)).xyzw;
    r12.x = asuint((abs(asfloat(r13.xxxx)))).x;
    r11.w = asuint((asfloat((asfloat(r12.xxxx) < asfloat(r11.xxxx)) ? 0xffffffffu : 0u))).w;
    r11.yz = asuint((v2.xxyx)).yz;
    r11.yzw = asuint((asuint(asfloat(r11.wwww)) != 0u ? asfloat(r12.xxyz) : asfloat(r11.xxyz))).yzw;
    precise float4 fxo_shader_fxo_precise_6397 = mad(float4(g_TAAParams.x, g_TAAParams.y, g_TAAParams.z, g_TAAParams.w).zzww, float4(-2.0f, -2.0f, -2.0f, 2.0f), v2.xxyy);
    r13.xyzw = asuint((fxo_shader_fxo_precise_6397)).xyzw;
    r14.xyzw = asuint((saturate(asfloat(r13.xwyz)))).xyzw;
    precise float4 fxo_shader_fxo_precise_6663 = asfloat(r14.xyzw) * float4(g_DRRParams.x, g_DRRParams.y, g_DRRParams.z, g_DRRParams.w).xyxy;
    r14.xyzw = asuint((fxo_shader_fxo_precise_6663)).xyzw;
    r15.xyzw = asuint((g_hierarchicalZMap.SampleLevel(SS_FILTER_POINT_ADDRESS_CLAMP_shared, asfloat(r14.xyxx).xy, (0.0f).xxxx.x).xyzw)).xyzw;
    r15.x = asuint((abs(asfloat(r15.xxxx)))).x;
    r12.y = asuint((asfloat((asfloat(r15.xxxx) < asfloat(r11.yyyy)) ? 0xffffffffu : 0u))).y;
    r15.yz = asuint((asfloat(r13.xxwx))).yz;
    r11.yzw = asuint((asuint(asfloat(r12.yyyy)) != 0u ? asfloat(r15.xxyz) : asfloat(r11.yyzw))).yzw;
    r14.xyzw = asuint((g_hierarchicalZMap.SampleLevel(SS_FILTER_POINT_ADDRESS_CLAMP_shared, asfloat(r14.zwzz).xy, (0.0f).xxxx.x).xyzw)).xyzw;
    r13.x = asuint((abs(asfloat(r14.xxxx)))).x;
    r12.y = asuint((asfloat((asfloat(r13.xxxx) < asfloat(r11.yyyy)) ? 0xffffffffu : 0u))).y;
    r11.yzw = asuint((asuint(asfloat(r12.yyyy)) != 0u ? asfloat(r13.xxyz) : asfloat(r11.yyzw))).yzw;
    precise float4 fxo_shader_fxo_precise_7657 = mad(float4(g_TAAParams.x, g_TAAParams.y, g_TAAParams.z, g_TAAParams.w).zzwz, float4(0.0f, 2.0f, -2.0f, 0.0f), v2.xxyx);
    r14.yz = asuint((fxo_shader_fxo_precise_7657)).yz;
    r12.yz = asuint((saturate(asfloat(r14.yyzy)))).yz;
    precise float4 fxo_shader_fxo_precise_7915 = asfloat(r12.yyzy) * float4(g_DRRParams.x, g_DRRParams.y, g_DRRParams.z, g_DRRParams.w).xxyx;
    r12.yz = asuint((fxo_shader_fxo_precise_7915)).yz;
    r16.xyzw = asuint((g_hierarchicalZMap.SampleLevel(SS_FILTER_POINT_ADDRESS_CLAMP_shared, asfloat(r12.yzyy).xy, (0.0f).xxxx.x).xyzw)).xyzw;
    r14.x = asuint((abs(asfloat(r16.xxxx)))).x;
    r12.y = asuint((asfloat((asfloat(r14.xxxx) < asfloat(r11.yyyy)) ? 0xffffffffu : 0u))).y;
    r11.yzw = asuint((asuint(asfloat(r12.yyyy)) != 0u ? asfloat(r14.yyzx) : asfloat(r11.zzwy))).yzw;
    r11.yz = asuint((saturate(asfloat(r11.yyzy)))).yz;
    precise float4 fxo_shader_fxo_precise_8531 = asfloat(r11.yyzy) * float4(g_DRRParams.x, g_DRRParams.y, g_DRRParams.z, g_DRRParams.w).xxyx;
    r11.yz = asuint((fxo_shader_fxo_precise_8531)).yz;
    r16.xyzw = asuint((g_GBufferChannel3.SampleLevel(SS_FILTER_POINT_ADDRESS_CLAMP_shared, asfloat(r11.yzyy).xy, (0.0f).xxxx.x).xyzw)).xyzw;
    precise float4 fxo_shader_fxo_precise_8849 = mad(asfloat(r0.xyxx), float4(g_DRRParams.x, g_DRRParams.y, g_DRRParams.z, g_DRRParams.w).xyxx, (-asfloat(r16.xyxx)));
    r0.xy = asuint((fxo_shader_fxo_precise_8849)).xy;
    r17.xyzw = asuint((g_hierarchicalZMap.SampleLevel(SS_FILTER_POINT_ADDRESS_CLAMP_shared, asfloat(r0.xyxx).xy, (0.0f).xxxx.x).xyzw)).xyzw;
    precise float4 fxo_shader_fxo_precise_9191 = float4(g_farNearPlane.x, g_farNearPlane.y, g_farNearPlane.z, g_farNearPlane.w).zzzz * (1.0001f).xxxx;
    r0.x = asuint((fxo_shader_fxo_precise_9191)).x;
    precise float4 fxo_shader_fxo_precise_9371 = asfloat(r0.xxxx) / float4(g_farPlane.x, g_farPlane.y, g_farPlane.z, g_farPlane.w).xxxx;
    r0.x = asuint((fxo_shader_fxo_precise_9371)).x;
    r0.x = asuint((asfloat((asfloat(r0.xxxx) < abs(asfloat(r17.xxxx))) ? 0xffffffffu : 0u))).x;
    if (asuint((asfloat(r0.xxxx)).x) != 0u) {
        if (fxo_selection0 == true) {
            precise float4 fxo_shader_fxo_precise_9682 = asfloat(r0.zwzz) * float4(g_screen.x, g_screen.y, g_screen.z, g_screen.w).xyxx;
            r0.xy = asuint((fxo_shader_fxo_precise_9682)).xy;
            r0.xy = asuint((asfloat(int4(asfloat(r0.xyxx))))).xy;
            r0.zw = asuint((float4(0.0f, 0.0f, 0.0f, 0.0f))).zw;
            r0.xyzw = asuint((g_stencilBuffer.Load(asint(asfloat(r0.xyzw)).xyz).xyzw)).xyzw;
            r0.x = (r0.yyyy & (15u).xxxx).x;
            r0.x = asuint((asfloat((asint(asfloat(r0.xxxx)) == asint((asfloat(11u)).xxxx)) ? 0xffffffffu : 0u))).x;
        }
        else {
            r0.xyzw = asuint((tex2Dlod(g_offscreenParticlesColorSampler, float4(asfloat(r0.zwzz).xy, 0.0f, (0.0f).xxxx.x)).xyzw)).xyzw;
            r0.y = asuint((max(asfloat(r0.zzzz), asfloat(r0.yyyy)))).y;
            r0.x = asuint((max(asfloat(r0.yyyy), asfloat(r0.xxxx)))).x;
            r0.x = asuint((max(asfloat(r0.xxxx), (0.0f).xxxx))).x;
            r0.x = asuint((asfloat(((13.0f).xxxx < asfloat(r0.xxxx)) ? 0xffffffffu : 0u))).x;
        }
        r0.y = (r0.xxxx & (1051931443u).xxxx).y;
        if (fxo_selection0 == true) {
            precise float4 fxo_shader_fxo_precise_10259 = asfloat(r2.xxyz) * float4(g_neighborhoodLowPassKernelWeights[0].x, g_neighborhoodLowPassKernelWeights[0].y, g_neighborhoodLowPassKernelWeights[0].z, g_neighborhoodLowPassKernelWeights[0].w).yyyy;
            r12.yzw = asuint((fxo_shader_fxo_precise_10259)).yzw;
            precise float4 fxo_shader_fxo_precise_10551 = mad(float4(g_neighborhoodLowPassKernelWeights[0].x, g_neighborhoodLowPassKernelWeights[0].y, g_neighborhoodLowPassKernelWeights[0].z, g_neighborhoodLowPassKernelWeights[0].w).xxxx, asfloat(r1.xxyz), asfloat(r12.yyzw));
            r12.yzw = asuint((fxo_shader_fxo_precise_10551)).yzw;
        }
        else {
            precise float4 fxo_shader_fxo_precise_10151 = asfloat(r2.xxyz) * float4(g_neighborhoodLowPassKernelWeights[0].x, g_neighborhoodLowPassKernelWeights[0].y, g_neighborhoodLowPassKernelWeights[0].z, g_neighborhoodLowPassKernelWeights[0].w).yyyy;
            r12.yzw = asuint((fxo_shader_fxo_precise_10151)).yzw;
            precise float4 fxo_shader_fxo_precise_10443 = mad(float4(g_neighborhoodLowPassKernelWeights[0].x, g_neighborhoodLowPassKernelWeights[0].y, g_neighborhoodLowPassKernelWeights[0].z, g_neighborhoodLowPassKernelWeights[0].w).xxxx, asfloat(r1.xxyz), asfloat(r12.yyzw));
            r12.yzw = asuint((fxo_shader_fxo_precise_10443)).yzw;
        }
        r17.xyzw = asuint((min(asfloat(r1.xyzw), asfloat(r2.xyzw)))).xyzw;
        r2.xyzw = asuint((max(asfloat(r1.xyzw), asfloat(r2.xyzw)))).xyzw;
        if (fxo_selection0 == true) {
            precise float4 fxo_shader_fxo_precise_11015 = mad(float4(g_neighborhoodLowPassKernelWeights[0].x, g_neighborhoodLowPassKernelWeights[0].y, g_neighborhoodLowPassKernelWeights[0].z, g_neighborhoodLowPassKernelWeights[0].w).zzzz, asfloat(r5.xxyz), asfloat(r12.yyzw));
            r12.yzw = asuint((fxo_shader_fxo_precise_11015)).yzw;
        }
        else {
            precise float4 fxo_shader_fxo_precise_10907 = mad(float4(g_neighborhoodLowPassKernelWeights[0].x, g_neighborhoodLowPassKernelWeights[0].y, g_neighborhoodLowPassKernelWeights[0].z, g_neighborhoodLowPassKernelWeights[0].w).zzzz, asfloat(r5.xxyz), asfloat(r12.yyzw));
            r12.yzw = asuint((fxo_shader_fxo_precise_10907)).yzw;
        }
        r17.xyzw = asuint((min(asfloat(r5.xyzw), asfloat(r17.xyzw)))).xyzw;
        r2.xyzw = asuint((max(asfloat(r5.xyzw), asfloat(r2.xyzw)))).xyzw;
        if (fxo_selection0 == true) {
            precise float4 fxo_shader_fxo_precise_11480 = mad(float4(g_neighborhoodLowPassKernelWeights[0].x, g_neighborhoodLowPassKernelWeights[0].y, g_neighborhoodLowPassKernelWeights[0].z, g_neighborhoodLowPassKernelWeights[0].w).wwww, asfloat(r4.xyzx), asfloat(r12.yzwy));
            r5.xyz = asuint((fxo_shader_fxo_precise_11480)).xyz;
        }
        else {
            precise float4 fxo_shader_fxo_precise_11372 = mad(float4(g_neighborhoodLowPassKernelWeights[0].x, g_neighborhoodLowPassKernelWeights[0].y, g_neighborhoodLowPassKernelWeights[0].z, g_neighborhoodLowPassKernelWeights[0].w).wwww, asfloat(r4.xyzx), asfloat(r12.yzwy));
            r5.xyz = asuint((fxo_shader_fxo_precise_11372)).xyz;
        }
        r17.xyzw = asuint((min(asfloat(r4.xyzw), asfloat(r17.xyzw)))).xyzw;
        r2.xyzw = asuint((max(asfloat(r4.xyzw), asfloat(r2.xyzw)))).xyzw;
        if (fxo_selection0 == true) {
            precise float4 fxo_shader_fxo_precise_11944 = mad(float4(g_neighborhoodLowPassKernelWeights[1].x, g_neighborhoodLowPassKernelWeights[1].y, g_neighborhoodLowPassKernelWeights[1].z, g_neighborhoodLowPassKernelWeights[1].w).xxxx, asfloat(r7.xyzx), asfloat(r5.xyzx));
            r4.xyz = asuint((fxo_shader_fxo_precise_11944)).xyz;
        }
        else {
            precise float4 fxo_shader_fxo_precise_11836 = mad(float4(g_neighborhoodLowPassKernelWeights[1].x, g_neighborhoodLowPassKernelWeights[1].y, g_neighborhoodLowPassKernelWeights[1].z, g_neighborhoodLowPassKernelWeights[1].w).xxxx, asfloat(r7.xyzx), asfloat(r5.xyzx));
            r4.xyz = asuint((fxo_shader_fxo_precise_11836)).xyz;
        }
        r5.xyzw = asuint((min(asfloat(r7.xyzw), asfloat(r17.xyzw)))).xyzw;
        r2.xyzw = asuint((max(asfloat(r7.xyzw), asfloat(r2.xyzw)))).xyzw;
        if (fxo_selection0 == true) {
            precise float4 fxo_shader_fxo_precise_12406 = mad(float4(g_neighborhoodLowPassKernelWeights[1].x, g_neighborhoodLowPassKernelWeights[1].y, g_neighborhoodLowPassKernelWeights[1].z, g_neighborhoodLowPassKernelWeights[1].w).yyyy, asfloat(r6.xyzx), asfloat(r4.xyzx));
            r4.xyz = asuint((fxo_shader_fxo_precise_12406)).xyz;
        }
        else {
            precise float4 fxo_shader_fxo_precise_12298 = mad(float4(g_neighborhoodLowPassKernelWeights[1].x, g_neighborhoodLowPassKernelWeights[1].y, g_neighborhoodLowPassKernelWeights[1].z, g_neighborhoodLowPassKernelWeights[1].w).yyyy, asfloat(r6.xyzx), asfloat(r4.xyzx));
            r4.xyz = asuint((fxo_shader_fxo_precise_12298)).xyz;
        }
        r5.xyzw = asuint((min(asfloat(r6.xyzw), asfloat(r5.xyzw)))).xyzw;
        r2.xyzw = asuint((max(asfloat(r6.xyzw), asfloat(r2.xyzw)))).xyzw;
        if (fxo_selection0 == true) {
            precise float4 fxo_shader_fxo_precise_12867 = mad(float4(g_neighborhoodLowPassKernelWeights[1].x, g_neighborhoodLowPassKernelWeights[1].y, g_neighborhoodLowPassKernelWeights[1].z, g_neighborhoodLowPassKernelWeights[1].w).zzzz, asfloat(r9.xyzx), asfloat(r4.xyzx));
            r4.xyz = asuint((fxo_shader_fxo_precise_12867)).xyz;
        }
        else {
            precise float4 fxo_shader_fxo_precise_12759 = mad(float4(g_neighborhoodLowPassKernelWeights[1].x, g_neighborhoodLowPassKernelWeights[1].y, g_neighborhoodLowPassKernelWeights[1].z, g_neighborhoodLowPassKernelWeights[1].w).zzzz, asfloat(r9.xyzx), asfloat(r4.xyzx));
            r4.xyz = asuint((fxo_shader_fxo_precise_12759)).xyz;
        }
        r5.xyzw = asuint((min(asfloat(r9.xyzw), asfloat(r5.xyzw)))).xyzw;
        r2.xyzw = asuint((max(asfloat(r9.xyzw), asfloat(r2.xyzw)))).xyzw;
        if (fxo_selection0 == true) {
            precise float4 fxo_shader_fxo_precise_13328 = mad(float4(g_neighborhoodLowPassKernelWeights[1].x, g_neighborhoodLowPassKernelWeights[1].y, g_neighborhoodLowPassKernelWeights[1].z, g_neighborhoodLowPassKernelWeights[1].w).wwww, asfloat(r8.xyzx), asfloat(r4.xyzx));
            r4.xyz = asuint((fxo_shader_fxo_precise_13328)).xyz;
        }
        else {
            precise float4 fxo_shader_fxo_precise_13220 = mad(float4(g_neighborhoodLowPassKernelWeights[1].x, g_neighborhoodLowPassKernelWeights[1].y, g_neighborhoodLowPassKernelWeights[1].z, g_neighborhoodLowPassKernelWeights[1].w).wwww, asfloat(r8.xyzx), asfloat(r4.xyzx));
            r4.xyz = asuint((fxo_shader_fxo_precise_13220)).xyz;
        }
        r5.xyzw = asuint((min(asfloat(r8.xyzw), asfloat(r5.xyzw)))).xyzw;
        r2.xyzw = asuint((max(asfloat(r8.xyzw), asfloat(r2.xyzw)))).xyzw;
        if (fxo_selection0 == true) {
            precise float4 fxo_shader_fxo_precise_13789 = mad(float4(g_neighborhoodLowPassKernelWeights[2].x, g_neighborhoodLowPassKernelWeights[2].y, g_neighborhoodLowPassKernelWeights[2].z, g_neighborhoodLowPassKernelWeights[2].w).xxxx, asfloat(r10.xyzx), asfloat(r4.xyzx));
            r4.xyz = asuint((fxo_shader_fxo_precise_13789)).xyz;
        }
        else {
            precise float4 fxo_shader_fxo_precise_13681 = mad(float4(g_neighborhoodLowPassKernelWeights[2].x, g_neighborhoodLowPassKernelWeights[2].y, g_neighborhoodLowPassKernelWeights[2].z, g_neighborhoodLowPassKernelWeights[2].w).xxxx, asfloat(r10.xyzx), asfloat(r4.xyzx));
            r4.xyz = asuint((fxo_shader_fxo_precise_13681)).xyz;
        }
        r5.xyzw = asuint((min(asfloat(r10.xyzw), asfloat(r5.xyzw)))).xyzw;
        r2.xyzw = asuint((max(asfloat(r10.xyzw), asfloat(r2.xyzw)))).xyzw;
        r0.z = asuint((max(asfloat(r11.xxxx), asfloat(r12.xxxx)))).z;
        r0.z = asuint((max(asfloat(r15.xxxx), asfloat(r0.zzzz)))).z;
        r0.z = asuint((max(asfloat(r13.xxxx), asfloat(r0.zzzz)))).z;
        r0.z = asuint((max(asfloat(r14.xxxx), asfloat(r0.zzzz)))).z;
        if (fxo_selection0 == true) {
            precise float4 fxo_shader_fxo_precise_14530 = (-asfloat(r16.xyxx)) + v2.xyxx;
            r6.xy = asuint((fxo_shader_fxo_precise_14530)).xy;
        }
        else {
            precise float4 fxo_shader_fxo_precise_14422 = (-asfloat(r16.xyxx)) + v2.xyxx;
            r6.xy = asuint((fxo_shader_fxo_precise_14422)).xy;
        }
        r6.zw = asuint((saturate(asfloat(r6.xxxy)))).zw;
        r6.zw = asuint((asfloat((asfloat(r6.xxxy) == asfloat(r6.zzzw)) ? 0xffffffffu : 0u))).zw;
        r0.w = (r6.wwww & r6.zzzz).w;
        if (fxo_selection0 == true) {
            precise float4 fxo_shader_fxo_precise_14847 = (-float4(g_historyBufferDRRParams.x, g_historyBufferDRRParams.y, g_historyBufferDRRParams.z, g_historyBufferDRRParams.w).zzzw) + float4(0.0f, 0.0f, 1.0f, 1.0f);
            r6.zw = asuint((fxo_shader_fxo_precise_14847)).zw;
        }
        else {
            precise float4 fxo_shader_fxo_precise_14739 = (-float4(g_historyBufferDRRParams.x, g_historyBufferDRRParams.y, g_historyBufferDRRParams.z, g_historyBufferDRRParams.w).zzzw) + float4(0.0f, 0.0f, 1.0f, 1.0f);
            r6.zw = asuint((fxo_shader_fxo_precise_14739)).zw;
        }
        r6.xy = asuint((min(asfloat(r6.zwzz), asfloat(r6.xyxx)))).xy;
        if (fxo_selection0 == true) {
            precise float4 fxo_shader_fxo_precise_15171 = asfloat(r6.xyxx) * float4(g_historyBufferDRRParams.x, g_historyBufferDRRParams.y, g_historyBufferDRRParams.z, g_historyBufferDRRParams.w).xyxx;
            r6.xy = asuint((fxo_shader_fxo_precise_15171)).xy;
        }
        else {
            precise float4 fxo_shader_fxo_precise_15063 = asfloat(r6.xyxx) * float4(g_historyBufferDRRParams.x, g_historyBufferDRRParams.y, g_historyBufferDRRParams.z, g_historyBufferDRRParams.w).xyxx;
            r6.xy = asuint((fxo_shader_fxo_precise_15063)).xy;
        }
        r6.xyzw = asuint((tex2Dlod(g_historyBufferSampler, float4(asfloat(r6.xyxx).xy, 0.0f, (0.0f).xxxx.x)).xyzw)).xyzw;
        r6.xyzw = asuint((asuint(asfloat(r0.wwww)) != 0u ? asfloat(r6.xyzw) : asfloat(r3.xyzw))).xyzw;
        r0.w = asuint((asfloat((asfloat(r2.wwww) == (1.0f).xxxx) ? 0xffffffffu : 0u))).w;
        r1.w = asuint((asfloat((asfloat(r5.wwww) == (-1.0f).xxxx) ? 0xffffffffu : 0u))).w;
        r0.w = asuint((asfloat(asuint(asfloat(r0.wwww)) | asuint(asfloat(r1.wwww))))).w;
        r1.w = asuint((asfloat((asfloat(r6.wwww) < (0.0f).xxxx) ? 0xffffffffu : 0u))).w;
        if (fxo_selection0 == true) {
            precise float4 fxo_shader_fxo_precise_15991 = asfloat(r16.xyxx) * float4(g_screen.x, g_screen.y, g_screen.z, g_screen.w).xyxx;
            r7.xy = asuint((fxo_shader_fxo_precise_15991)).xy;
        }
        else {
            precise float4 fxo_shader_fxo_precise_15883 = asfloat(r16.xyxx) * float4(g_screen.x, g_screen.y, g_screen.z, g_screen.w).xyxx;
            r7.xy = asuint((fxo_shader_fxo_precise_15883)).xy;
        }
        r2.w = asuint((dot(asfloat(r7.xyxx).xy, asfloat(r7.xyxx).xy).xxxx)).w;
        r2.w = asuint((sqrt(asfloat(r2.wwww)))).w;
        r4.w = asuint((dot(abs(asfloat(r7.xyxx)).xy, float4(2.0f, 2.0f, 0.0f, 0.0f).xy).xxxx)).w;
        r4.w = asuint((min(asfloat(r4.wwww), (1.0f).xxxx))).w;
        r5.w = asuint((dot(asfloat(r6.xyzx).xyz, float4(0.299f, 0.587f, 0.114f, 0.0f).xyz).xxxx)).w;
        r7.x = asuint((dot(asfloat(r2.xyzx).xyz, float4(0.299f, 0.587f, 0.114f, 0.0f).xyz).xxxx)).x;
        r7.y = asuint((dot(asfloat(r5.xyzx).xyz, float4(0.299f, 0.587f, 0.114f, 0.0f).xyz).xxxx)).y;
        if (fxo_selection0 == true) {
            precise float4 fxo_shader_fxo_precise_16741 = (-asfloat(r7.yyyy)) + asfloat(r7.xxxx);
            r7.x = asuint((fxo_shader_fxo_precise_16741)).x;
            precise float4 fxo_shader_fxo_precise_16872 = mad(asfloat(r7.xxxx), (3.0f).xxxx, (1.0f).xxxx);
            r7.y = asuint((fxo_shader_fxo_precise_16872)).y;
            precise float4 fxo_shader_fxo_precise_17012 = float4(1.0f, 1.0f, 1.0f, 1.0f) / asfloat(r7.yyyy);
            r7.y = asuint((fxo_shader_fxo_precise_17012)).y;
            precise float4 fxo_shader_fxo_precise_17154 = saturate(mad(asfloat(r4.wwww), (0.5f).xxxx, asfloat(r7.yyyy)));
            r7.y = asuint((fxo_shader_fxo_precise_17154)).y;
            precise float4 fxo_shader_fxo_precise_17309 = abs(asfloat(r6.wwww)) * (0.5f).xxxx;
            r7.z = asuint((fxo_shader_fxo_precise_17309)).z;
            precise float4 fxo_shader_fxo_precise_17437 = asfloat(r2.wwww) + asfloat(r2.wwww);
            r7.w = asuint((fxo_shader_fxo_precise_17437)).w;
        }
        else {
            precise float4 fxo_shader_fxo_precise_16633 = (-asfloat(r7.yyyy)) + asfloat(r7.xxxx);
            r7.x = asuint((fxo_shader_fxo_precise_16633)).x;
            precise float4 fxo_shader_fxo_precise_16764 = mad(asfloat(r7.xxxx), (3.0f).xxxx, (1.0f).xxxx);
            r7.y = asuint((fxo_shader_fxo_precise_16764)).y;
            precise float4 fxo_shader_fxo_precise_16904 = float4(1.0f, 1.0f, 1.0f, 1.0f) / asfloat(r7.yyyy);
            r7.y = asuint((fxo_shader_fxo_precise_16904)).y;
            precise float4 fxo_shader_fxo_precise_17046 = saturate(mad(asfloat(r4.wwww), (0.5f).xxxx, asfloat(r7.yyyy)));
            r7.y = asuint((fxo_shader_fxo_precise_17046)).y;
            precise float4 fxo_shader_fxo_precise_17201 = abs(asfloat(r6.wwww)) * (0.5f).xxxx;
            r7.z = asuint((fxo_shader_fxo_precise_17201)).z;
            precise float4 fxo_shader_fxo_precise_17329 = asfloat(r2.wwww) + asfloat(r2.wwww);
            r7.w = asuint((fxo_shader_fxo_precise_17329)).w;
        }
        r7.z = asuint((max(asfloat(r7.wwww), asfloat(r7.zzzz)))).z;
        if (fxo_selection0 == true) {
            precise float4 fxo_shader_fxo_precise_17633 = asfloat(r2.wwww) + (-asfloat(r7.zzzz));
            r7.w = asuint((fxo_shader_fxo_precise_17633)).w;
        }
        else {
            precise float4 fxo_shader_fxo_precise_17525 = asfloat(r2.wwww) + (-asfloat(r7.zzzz));
            r7.w = asuint((fxo_shader_fxo_precise_17525)).w;
        }
        r7.z = asuint((max(asfloat(r2.wwww), asfloat(r7.zzzz)))).z;
        r7.z = asuint((max(asfloat(r7.zzzz), (1.0f).xxxx))).z;
        if (fxo_selection0 == true) {
            precise float4 fxo_shader_fxo_precise_17895 = abs(asfloat(r7.wwww)) / asfloat(r7.zzzz);
            r7.z = asuint((fxo_shader_fxo_precise_17895)).z;
            precise float4 fxo_shader_fxo_precise_18028 = mad(asfloat(r4.wwww), (0.125f).xxxx, (0.125f).xxxx);
            r7.w = asuint((fxo_shader_fxo_precise_18028)).w;
            precise float4 fxo_shader_fxo_precise_18168 = asfloat(r5.wwww) * asfloat(r7.wwww);
            r8.x = asuint((fxo_shader_fxo_precise_18168)).x;
            precise float4 fxo_shader_fxo_precise_18296 = asfloat(r4.wwww) * asfloat(r7.wwww);
            r4.w = asuint((fxo_shader_fxo_precise_18296)).w;
            precise float4 fxo_shader_fxo_precise_18424 = mad(asfloat(r4.wwww), (4.0f).xxxx, (1.0f).xxxx);
            r4.w = asuint((fxo_shader_fxo_precise_18424)).w;
            precise float4 fxo_shader_fxo_precise_18564 = asfloat(r4.wwww) * asfloat(r8.xxxx);
            r4.w = asuint((fxo_shader_fxo_precise_18564)).w;
            precise float4 fxo_shader_fxo_precise_18692 = asfloat(r5.wwww) + asfloat(r7.xxxx);
            r5.w = asuint((fxo_shader_fxo_precise_18692)).w;
            precise float4 fxo_shader_fxo_precise_18820 = saturate(asfloat(r4.wwww) / asfloat(r5.wwww));
            r4.w = asuint((fxo_shader_fxo_precise_18820)).w;
            precise float4 fxo_shader_fxo_precise_18958 = asfloat(r7.zzzz) * (0.125f).xxxx;
            r5.w = asuint((fxo_shader_fxo_precise_18958)).w;
        }
        else {
            precise float4 fxo_shader_fxo_precise_17787 = abs(asfloat(r7.wwww)) / asfloat(r7.zzzz);
            r7.z = asuint((fxo_shader_fxo_precise_17787)).z;
            precise float4 fxo_shader_fxo_precise_17920 = mad(asfloat(r4.wwww), (0.125f).xxxx, (0.125f).xxxx);
            r7.w = asuint((fxo_shader_fxo_precise_17920)).w;
            precise float4 fxo_shader_fxo_precise_18060 = asfloat(r5.wwww) * asfloat(r7.wwww);
            r8.x = asuint((fxo_shader_fxo_precise_18060)).x;
            precise float4 fxo_shader_fxo_precise_18188 = asfloat(r4.wwww) * asfloat(r7.wwww);
            r4.w = asuint((fxo_shader_fxo_precise_18188)).w;
            precise float4 fxo_shader_fxo_precise_18316 = mad(asfloat(r4.wwww), (4.0f).xxxx, (1.0f).xxxx);
            r4.w = asuint((fxo_shader_fxo_precise_18316)).w;
            precise float4 fxo_shader_fxo_precise_18456 = asfloat(r4.wwww) * asfloat(r8.xxxx);
            r4.w = asuint((fxo_shader_fxo_precise_18456)).w;
            precise float4 fxo_shader_fxo_precise_18584 = asfloat(r5.wwww) + asfloat(r7.xxxx);
            r5.w = asuint((fxo_shader_fxo_precise_18584)).w;
            precise float4 fxo_shader_fxo_precise_18712 = saturate(asfloat(r4.wwww) / asfloat(r5.wwww));
            r4.w = asuint((fxo_shader_fxo_precise_18712)).w;
            precise float4 fxo_shader_fxo_precise_18850 = asfloat(r7.zzzz) * (0.125f).xxxx;
            r5.w = asuint((fxo_shader_fxo_precise_18850)).w;
        }
        r4.w = asuint((max(asfloat(r4.wwww), asfloat(r5.wwww)))).w;
        r4.w = asuint((min(asfloat(r4.wwww), (0.5f).xxxx))).w;
        if (fxo_selection0 == true) {
            precise float4 fxo_shader_fxo_precise_19212 = (-asfloat(r4.wwww)) + (1.0f).xxxx;
            r5.w = asuint((fxo_shader_fxo_precise_19212)).w;
            precise float4 fxo_shader_fxo_precise_19338 = mad(asfloat(r0.yyyy), asfloat(r5.wwww), asfloat(r4.wwww));
            r0.y = asuint((fxo_shader_fxo_precise_19338)).y;
            precise float4 fxo_shader_fxo_precise_19488 = asfloat(r1.xyzx) + (-asfloat(r3.xyzx));
            r1.xyz = asuint((fxo_shader_fxo_precise_19488)).xyz;
            precise float4 fxo_shader_fxo_precise_19623 = mad(asfloat(r7.yyyy), asfloat(r1.xyzx), asfloat(r3.xyzx));
            r1.xyz = asuint((fxo_shader_fxo_precise_19623)).xyz;
            precise float4 fxo_shader_fxo_precise_19777 = abs(asfloat(r6.wwww)) + asfloat(r2.wwww);
            r2.w = asuint((fxo_shader_fxo_precise_19777)).w;
            precise float4 fxo_shader_fxo_precise_19910 = asfloat(r2.wwww) * (10.0f).xxxx;
            r2.w = asuint((fxo_shader_fxo_precise_19910)).w;
        }
        else {
            precise float4 fxo_shader_fxo_precise_19104 = (-asfloat(r4.wwww)) + (1.0f).xxxx;
            r5.w = asuint((fxo_shader_fxo_precise_19104)).w;
            precise float4 fxo_shader_fxo_precise_19230 = mad(asfloat(r0.yyyy), asfloat(r5.wwww), asfloat(r4.wwww));
            r0.y = asuint((fxo_shader_fxo_precise_19230)).y;
            precise float4 fxo_shader_fxo_precise_19380 = asfloat(r1.xyzx) + (-asfloat(r3.xyzx));
            r1.xyz = asuint((fxo_shader_fxo_precise_19380)).xyz;
            precise float4 fxo_shader_fxo_precise_19515 = mad(asfloat(r7.yyyy), asfloat(r1.xyzx), asfloat(r3.xyzx));
            r1.xyz = asuint((fxo_shader_fxo_precise_19515)).xyz;
            precise float4 fxo_shader_fxo_precise_19669 = abs(asfloat(r6.wwww)) + asfloat(r2.wwww);
            r2.w = asuint((fxo_shader_fxo_precise_19669)).w;
            precise float4 fxo_shader_fxo_precise_19802 = asfloat(r2.wwww) * (10.0f).xxxx;
            r2.w = asuint((fxo_shader_fxo_precise_19802)).w;
        }
        r2.w = asuint((min(asfloat(r2.wwww), (1.0f).xxxx))).w;
        if (fxo_selection0 == true) {
            precise float4 fxo_shader_fxo_precise_20096 = asfloat(r2.wwww) + (1.0f).xxxx;
            r2.w = asuint((fxo_shader_fxo_precise_20096)).w;
            precise float4 fxo_shader_fxo_precise_20219 = (-asfloat(r11.wwww)) + asfloat(r0.zzzz);
            r0.z = asuint((fxo_shader_fxo_precise_20219)).z;
            precise float4 fxo_shader_fxo_precise_20351 = saturate(asfloat(r0.zzzz) * (1000.0f).xxxx);
            r0.z = asuint((fxo_shader_fxo_precise_20351)).z;
            precise float4 fxo_shader_fxo_precise_20484 = (-asfloat(r0.zzzz)) + asfloat(r2.wwww);
            r0.z = asuint((fxo_shader_fxo_precise_20484)).z;
        }
        else {
            precise float4 fxo_shader_fxo_precise_19988 = asfloat(r2.wwww) + (1.0f).xxxx;
            r2.w = asuint((fxo_shader_fxo_precise_19988)).w;
            precise float4 fxo_shader_fxo_precise_20111 = (-asfloat(r11.wwww)) + asfloat(r0.zzzz);
            r0.z = asuint((fxo_shader_fxo_precise_20111)).z;
            precise float4 fxo_shader_fxo_precise_20243 = saturate(asfloat(r0.zzzz) * (1000.0f).xxxx);
            r0.z = asuint((fxo_shader_fxo_precise_20243)).z;
            precise float4 fxo_shader_fxo_precise_20376 = (-asfloat(r0.zzzz)) + asfloat(r2.wwww);
            r0.z = asuint((fxo_shader_fxo_precise_20376)).z;
        }
        r0.z = asuint((min(asfloat(r0.zzzz), (1.0f).xxxx))).z;
        r0.x = asuint((asuint(asfloat(r0.xxxx)) != 0u ? (1.0f).xxxx : asfloat(r0.zzzz))).x;
        r0.z = asuint((asfloat(~asuint(asfloat(r0.wwww))))).z;
        r0.z = (r1.wwww & r0.zzzz).z;
        r7.xyz = asuint((min(asfloat(r2.xyzx), asfloat(r5.xyzx)))).xyz;
        r7.xyz = asuint((min(asfloat(r1.xyzx), asfloat(r7.xyzx)))).xyz;
        r2.xyz = asuint((max(asfloat(r2.xyzx), asfloat(r5.xyzx)))).xyz;
        r2.xyz = asuint((max(asfloat(r1.xyzx), asfloat(r2.xyzx)))).xyz;
        if (fxo_selection0 == true) {
            precise float4 fxo_shader_fxo_precise_21159 = asfloat(r7.xyzx) + asfloat(r2.xyzx);
            r5.xyz = asuint((fxo_shader_fxo_precise_21159)).xyz;
            precise float4 fxo_shader_fxo_precise_21291 = (-asfloat(r6.xyzx)) + asfloat(r1.xyzx);
            r7.xyz = asuint((fxo_shader_fxo_precise_21291)).xyz;
            precise float4 fxo_shader_fxo_precise_21426 = mad((-asfloat(r5.xyzx)), float4(0.5f, 0.5f, 0.5f, 0.0f), asfloat(r6.xyzx));
            r8.xyz = asuint((fxo_shader_fxo_precise_21426)).xyz;
            precise float4 fxo_shader_fxo_precise_21597 = mad((-asfloat(r5.xyzx)), float4(0.5f, 0.5f, 0.5f, 0.0f), asfloat(r2.xyzx));
            r2.xyz = asuint((fxo_shader_fxo_precise_21597)).xyz;
            precise float4 fxo_shader_fxo_precise_21768 = float4(1.0f, 1.0f, 1.0f, 1.0f) / asfloat(r7.xyzx);
            r5.xyz = asuint((fxo_shader_fxo_precise_21768)).xyz;
            precise float4 fxo_shader_fxo_precise_21914 = (-asfloat(r8.xyzx)) + asfloat(r2.xyzx);
            r7.xyz = asuint((fxo_shader_fxo_precise_21914)).xyz;
            precise float4 fxo_shader_fxo_precise_22049 = asfloat(r5.xyzx) * asfloat(r7.xyzx);
            r7.xyz = asuint((fxo_shader_fxo_precise_22049)).xyz;
            precise float4 fxo_shader_fxo_precise_22181 = (-asfloat(r8.xyzx)) + (-asfloat(r2.xyzx));
            r2.xyz = asuint((fxo_shader_fxo_precise_22181)).xyz;
            precise float4 fxo_shader_fxo_precise_22319 = asfloat(r5.xyzx) * asfloat(r2.xyzx);
            r2.xyz = asuint((fxo_shader_fxo_precise_22319)).xyz;
        }
        else {
            precise float4 fxo_shader_fxo_precise_21051 = asfloat(r7.xyzx) + asfloat(r2.xyzx);
            r5.xyz = asuint((fxo_shader_fxo_precise_21051)).xyz;
            precise float4 fxo_shader_fxo_precise_21183 = (-asfloat(r6.xyzx)) + asfloat(r1.xyzx);
            r7.xyz = asuint((fxo_shader_fxo_precise_21183)).xyz;
            precise float4 fxo_shader_fxo_precise_21318 = mad((-asfloat(r5.xyzx)), float4(0.5f, 0.5f, 0.5f, 0.0f), asfloat(r6.xyzx));
            r8.xyz = asuint((fxo_shader_fxo_precise_21318)).xyz;
            precise float4 fxo_shader_fxo_precise_21489 = mad((-asfloat(r5.xyzx)), float4(0.5f, 0.5f, 0.5f, 0.0f), asfloat(r2.xyzx));
            r2.xyz = asuint((fxo_shader_fxo_precise_21489)).xyz;
            precise float4 fxo_shader_fxo_precise_21660 = float4(1.0f, 1.0f, 1.0f, 1.0f) / asfloat(r7.xyzx);
            r5.xyz = asuint((fxo_shader_fxo_precise_21660)).xyz;
            precise float4 fxo_shader_fxo_precise_21806 = (-asfloat(r8.xyzx)) + asfloat(r2.xyzx);
            r7.xyz = asuint((fxo_shader_fxo_precise_21806)).xyz;
            precise float4 fxo_shader_fxo_precise_21941 = asfloat(r5.xyzx) * asfloat(r7.xyzx);
            r7.xyz = asuint((fxo_shader_fxo_precise_21941)).xyz;
            precise float4 fxo_shader_fxo_precise_22073 = (-asfloat(r8.xyzx)) + (-asfloat(r2.xyzx));
            r2.xyz = asuint((fxo_shader_fxo_precise_22073)).xyz;
            precise float4 fxo_shader_fxo_precise_22211 = asfloat(r5.xyzx) * asfloat(r2.xyzx);
            r2.xyz = asuint((fxo_shader_fxo_precise_22211)).xyz;
        }
        r2.xyz = asuint((min(asfloat(r2.xyzx), asfloat(r7.xyzx)))).xyz;
        r0.w = asuint((max(asfloat(r2.yyyy), asfloat(r2.xxxx)))).w;
        r0.w = asuint((saturate(max(asfloat(r2.zzzz), asfloat(r0.wwww))))).w;
        if (fxo_selection0 == true) {
            precise float4 fxo_shader_fxo_precise_22669 = asfloat(r0.xxxx) * asfloat(r0.wwww);
            r0.x = asuint((fxo_shader_fxo_precise_22669)).x;
        }
        else {
            precise float4 fxo_shader_fxo_precise_22561 = asfloat(r0.xxxx) * asfloat(r0.wwww);
            r0.x = asuint((fxo_shader_fxo_precise_22561)).x;
        }
        r0.x = asuint((asuint(asfloat(r0.zzzz)) != 0u ? (1.0f).xxxx : asfloat(r0.xxxx))).x;
        if (fxo_selection0 == true) {
            precise float4 fxo_shader_fxo_precise_22889 = asfloat(r4.xyzx) + (-asfloat(r6.xyzx));
            r2.xyz = asuint((fxo_shader_fxo_precise_22889)).xyz;
            precise float4 fxo_shader_fxo_precise_23024 = mad(asfloat(r0.xxxx), asfloat(r2.xxyz), asfloat(r6.xxyz));
            r0.xzw = asuint((fxo_shader_fxo_precise_23024)).xzw;
            precise float4 fxo_shader_fxo_precise_23178 = (-asfloat(r0.xzwx)) + asfloat(r1.xyzx);
            r1.xyz = asuint((fxo_shader_fxo_precise_23178)).xyz;
            precise float4 fxo_shader_fxo_precise_23313 = mad(asfloat(r0.yyyy), asfloat(r1.xyzx), asfloat(r0.xzwx));
            r0.xyz = asuint((fxo_shader_fxo_precise_23313)).xyz;
        }
        else {
            precise float4 fxo_shader_fxo_precise_22781 = asfloat(r4.xyzx) + (-asfloat(r6.xyzx));
            r2.xyz = asuint((fxo_shader_fxo_precise_22781)).xyz;
            precise float4 fxo_shader_fxo_precise_22916 = mad(asfloat(r0.xxxx), asfloat(r2.xxyz), asfloat(r6.xxyz));
            r0.xzw = asuint((fxo_shader_fxo_precise_22916)).xzw;
            precise float4 fxo_shader_fxo_precise_23070 = (-asfloat(r0.xzwx)) + asfloat(r1.xyzx);
            r1.xyz = asuint((fxo_shader_fxo_precise_23070)).xyz;
            precise float4 fxo_shader_fxo_precise_23205 = mad(asfloat(r0.yyyy), asfloat(r1.xyzx), asfloat(r0.xzwx));
            r0.xyz = asuint((fxo_shader_fxo_precise_23205)).xyz;
        }
        r0.xyz = asuint((min((-asfloat(r0.xyzx)), float4(0.0f, 0.0f, 0.0f, 0.0f)))).xyz;
        o0.xyz = ((-asfloat(r0.xyzx))).xyz;
        o0.w = ((1.0f).xxxx).w;
    }
    else {
        o0.xyzw = (asfloat(r3.xyzw)).xyzw;
    }
    output.sv_target0 = o0.xyzw;
    return output;
}

PS_OUTPUT_1 fxo_entry4(VS_OUTPUT input, uniform bool fxo_selection0)
{
    PS_OUTPUT_1 output;
    float4 v0 = 0;
    float4 v1 = 0;
    float4 v2 = 0;
    float4 o0 = 0;
    float4 o1 = 0;
    uint4 r0 = 0u;
    uint4 r1 = 0u;
    uint4 r2 = 0u;
    uint4 r3 = 0u;
    uint4 r4 = 0u;
    uint4 r5 = 0u;
    uint4 r6 = 0u;
    uint4 r7 = 0u;
    uint4 r8 = 0u;
    uint4 r9 = 0u;
    uint4 r10 = 0u;
    uint4 r11 = 0u;
    uint4 r12 = 0u;
    uint4 r13 = 0u;
    uint4 r14 = 0u;
    uint4 r15 = 0u;
    uint4 r16 = 0u;
    uint4 r17 = 0u;

    v0.xyzw = input.sv_position0;
    v1.xyz = input.texcoord0;
    v2.xy = input.texcoord1;

    r0.xy = asuint((saturate(v2.xyxx))).xy;
    precise float4 fxo_shader_fxo_precise_44 = asfloat(r0.xxxy) * float4(g_DRRParams.x, g_DRRParams.y, g_DRRParams.z, g_DRRParams.w).xxxy;
    r0.zw = asuint((fxo_shader_fxo_precise_44)).zw;
    r1.xyzw = asuint((tex2Dlod(g_srcBufferSampler, float4(asfloat(r0.zwzz).xy, 0.0f, (0.0f).xxxx.x)).xyzw)).xyzw;
    precise float4 fxo_shader_fxo_precise_328 = mad(asfloat(r0.xyxx), float4(g_DRRParams.x, g_DRRParams.y, g_DRRParams.z, g_DRRParams.w).xyxx, float4(g_neighborhoodSampleOffsets[0].x, g_neighborhoodSampleOffsets[0].y, g_neighborhoodSampleOffsets[0].z, g_neighborhoodSampleOffsets[0].w).zwzz);
    r2.xy = asuint((fxo_shader_fxo_precise_328)).xy;
    r2.xyzw = asuint((tex2Dlod(g_srcBufferSampler, float4(asfloat(r2.xyxx).xy, 0.0f, (0.0f).xxxx.x)).xyzw)).xyzw;
    precise float4 fxo_shader_fxo_precise_767 = asfloat(r2.xyzw) * float4(g_neighborhoodSampleWeights[0].x, g_neighborhoodSampleWeights[0].y, g_neighborhoodSampleWeights[0].z, g_neighborhoodSampleWeights[0].w).yyyy;
    r3.xyzw = asuint((fxo_shader_fxo_precise_767)).xyzw;
    precise float4 fxo_shader_fxo_precise_1020 = mad(float4(g_neighborhoodSampleWeights[0].x, g_neighborhoodSampleWeights[0].y, g_neighborhoodSampleWeights[0].z, g_neighborhoodSampleWeights[0].w).xxxx, asfloat(r1.xyzw), asfloat(r3.xyzw));
    r3.xyzw = asuint((fxo_shader_fxo_precise_1020)).xyzw;
    precise float4 fxo_shader_fxo_precise_1297 = mad(asfloat(r0.xyxy), float4(g_DRRParams.x, g_DRRParams.y, g_DRRParams.z, g_DRRParams.w).xyxy, float4(g_neighborhoodSampleOffsets[1].x, g_neighborhoodSampleOffsets[1].y, g_neighborhoodSampleOffsets[1].z, g_neighborhoodSampleOffsets[1].w).xyzw);
    r4.xyzw = asuint((fxo_shader_fxo_precise_1297)).xyzw;
    r5.xyzw = asuint((tex2Dlod(g_srcBufferSampler, float4(asfloat(r4.xyxx).xy, 0.0f, (0.0f).xxxx.x)).xyzw)).xyzw;
    precise float4 fxo_shader_fxo_precise_1742 = mad(float4(g_neighborhoodSampleWeights[0].x, g_neighborhoodSampleWeights[0].y, g_neighborhoodSampleWeights[0].z, g_neighborhoodSampleWeights[0].w).zzzz, asfloat(r5.xyzw), asfloat(r3.xyzw));
    r3.xyzw = asuint((fxo_shader_fxo_precise_1742)).xyzw;
    r4.xyzw = asuint((tex2Dlod(g_srcBufferSampler, float4(asfloat(r4.zwzz).xy, 0.0f, (0.0f).xxxx.x)).xyzw)).xyzw;
    precise float4 fxo_shader_fxo_precise_2132 = mad(float4(g_neighborhoodSampleWeights[0].x, g_neighborhoodSampleWeights[0].y, g_neighborhoodSampleWeights[0].z, g_neighborhoodSampleWeights[0].w).wwww, asfloat(r4.xyzw), asfloat(r3.xyzw));
    r3.xyzw = asuint((fxo_shader_fxo_precise_2132)).xyzw;
    precise float4 fxo_shader_fxo_precise_2409 = mad(asfloat(r0.xyxy), float4(g_DRRParams.x, g_DRRParams.y, g_DRRParams.z, g_DRRParams.w).xyxy, float4(g_neighborhoodSampleOffsets[2].x, g_neighborhoodSampleOffsets[2].y, g_neighborhoodSampleOffsets[2].z, g_neighborhoodSampleOffsets[2].w).xyzw);
    r6.xyzw = asuint((fxo_shader_fxo_precise_2409)).xyzw;
    r7.xyzw = asuint((tex2Dlod(g_srcBufferSampler, float4(asfloat(r6.xyxx).xy, 0.0f, (0.0f).xxxx.x)).xyzw)).xyzw;
    precise float4 fxo_shader_fxo_precise_2854 = mad(float4(g_neighborhoodSampleWeights[1].x, g_neighborhoodSampleWeights[1].y, g_neighborhoodSampleWeights[1].z, g_neighborhoodSampleWeights[1].w).xxxx, asfloat(r7.xyzw), asfloat(r3.xyzw));
    r3.xyzw = asuint((fxo_shader_fxo_precise_2854)).xyzw;
    r6.xyzw = asuint((tex2Dlod(g_srcBufferSampler, float4(asfloat(r6.zwzz).xy, 0.0f, (0.0f).xxxx.x)).xyzw)).xyzw;
    precise float4 fxo_shader_fxo_precise_3244 = mad(float4(g_neighborhoodSampleWeights[1].x, g_neighborhoodSampleWeights[1].y, g_neighborhoodSampleWeights[1].z, g_neighborhoodSampleWeights[1].w).yyyy, asfloat(r6.xyzw), asfloat(r3.xyzw));
    r3.xyzw = asuint((fxo_shader_fxo_precise_3244)).xyzw;
    precise float4 fxo_shader_fxo_precise_3521 = mad(asfloat(r0.xyxy), float4(g_DRRParams.x, g_DRRParams.y, g_DRRParams.z, g_DRRParams.w).xyxy, float4(g_neighborhoodSampleOffsets[3].x, g_neighborhoodSampleOffsets[3].y, g_neighborhoodSampleOffsets[3].z, g_neighborhoodSampleOffsets[3].w).xyzw);
    r8.xyzw = asuint((fxo_shader_fxo_precise_3521)).xyzw;
    r9.xyzw = asuint((tex2Dlod(g_srcBufferSampler, float4(asfloat(r8.xyxx).xy, 0.0f, (0.0f).xxxx.x)).xyzw)).xyzw;
    precise float4 fxo_shader_fxo_precise_3966 = mad(float4(g_neighborhoodSampleWeights[1].x, g_neighborhoodSampleWeights[1].y, g_neighborhoodSampleWeights[1].z, g_neighborhoodSampleWeights[1].w).zzzz, asfloat(r9.xyzw), asfloat(r3.xyzw));
    r3.xyzw = asuint((fxo_shader_fxo_precise_3966)).xyzw;
    r8.xyzw = asuint((tex2Dlod(g_srcBufferSampler, float4(asfloat(r8.zwzz).xy, 0.0f, (0.0f).xxxx.x)).xyzw)).xyzw;
    precise float4 fxo_shader_fxo_precise_4356 = mad(float4(g_neighborhoodSampleWeights[1].x, g_neighborhoodSampleWeights[1].y, g_neighborhoodSampleWeights[1].z, g_neighborhoodSampleWeights[1].w).wwww, asfloat(r8.xyzw), asfloat(r3.xyzw));
    r3.xyzw = asuint((fxo_shader_fxo_precise_4356)).xyzw;
    precise float4 fxo_shader_fxo_precise_4633 = mad(asfloat(r0.xyxx), float4(g_DRRParams.x, g_DRRParams.y, g_DRRParams.z, g_DRRParams.w).xyxx, float4(g_neighborhoodSampleOffsets[4].x, g_neighborhoodSampleOffsets[4].y, g_neighborhoodSampleOffsets[4].z, g_neighborhoodSampleOffsets[4].w).xyxx);
    r10.xy = asuint((fxo_shader_fxo_precise_4633)).xy;
    r10.xyzw = asuint((tex2Dlod(g_srcBufferSampler, float4(asfloat(r10.xyxx).xy, 0.0f, (0.0f).xxxx.x)).xyzw)).xyzw;
    precise float4 fxo_shader_fxo_precise_5077 = mad(float4(g_neighborhoodSampleWeights[2].x, g_neighborhoodSampleWeights[2].y, g_neighborhoodSampleWeights[2].z, g_neighborhoodSampleWeights[2].w).xxxx, asfloat(r10.xyzw), asfloat(r3.xyzw));
    r3.xyzw = asuint((fxo_shader_fxo_precise_5077)).xyzw;
    r11.xyzw = asuint((g_hierarchicalZMap.SampleLevel(SS_FILTER_POINT_ADDRESS_CLAMP_shared, asfloat(r0.zwzz).xy, (0.0f).xxxx.x).xyzw)).xyzw;
    r11.x = asuint((abs(asfloat(r11.xxxx)))).x;
    precise float4 fxo_shader_fxo_precise_5543 = mad(float4(g_TAAParams.x, g_TAAParams.y, g_TAAParams.z, g_TAAParams.w).zzwz, float4(0.0f, 2.0f, 2.0f, 0.0f), v2.xxyx);
    r12.yz = asuint((fxo_shader_fxo_precise_5543)).yz;
    r13.xy = asuint((saturate(asfloat(r12.yzyy)))).xy;
    precise float4 fxo_shader_fxo_precise_5801 = asfloat(r13.xyxx) * float4(g_DRRParams.x, g_DRRParams.y, g_DRRParams.z, g_DRRParams.w).xyxx;
    r13.xy = asuint((fxo_shader_fxo_precise_5801)).xy;
    r13.xyzw = asuint((g_hierarchicalZMap.SampleLevel(SS_FILTER_POINT_ADDRESS_CLAMP_shared, asfloat(r13.xyxx).xy, (0.0f).xxxx.x).xyzw)).xyzw;
    r12.x = asuint((abs(asfloat(r13.xxxx)))).x;
    r11.w = asuint((asfloat((asfloat(r12.xxxx) < asfloat(r11.xxxx)) ? 0xffffffffu : 0u))).w;
    r11.yz = asuint((v2.xxyx)).yz;
    r11.yzw = asuint((asuint(asfloat(r11.wwww)) != 0u ? asfloat(r12.xxyz) : asfloat(r11.xxyz))).yzw;
    precise float4 fxo_shader_fxo_precise_6397 = mad(float4(g_TAAParams.x, g_TAAParams.y, g_TAAParams.z, g_TAAParams.w).zzww, float4(-2.0f, -2.0f, -2.0f, 2.0f), v2.xxyy);
    r13.xyzw = asuint((fxo_shader_fxo_precise_6397)).xyzw;
    r14.xyzw = asuint((saturate(asfloat(r13.xwyz)))).xyzw;
    precise float4 fxo_shader_fxo_precise_6663 = asfloat(r14.xyzw) * float4(g_DRRParams.x, g_DRRParams.y, g_DRRParams.z, g_DRRParams.w).xyxy;
    r14.xyzw = asuint((fxo_shader_fxo_precise_6663)).xyzw;
    r15.xyzw = asuint((g_hierarchicalZMap.SampleLevel(SS_FILTER_POINT_ADDRESS_CLAMP_shared, asfloat(r14.xyxx).xy, (0.0f).xxxx.x).xyzw)).xyzw;
    r15.x = asuint((abs(asfloat(r15.xxxx)))).x;
    r12.y = asuint((asfloat((asfloat(r15.xxxx) < asfloat(r11.yyyy)) ? 0xffffffffu : 0u))).y;
    r15.yz = asuint((asfloat(r13.xxwx))).yz;
    r11.yzw = asuint((asuint(asfloat(r12.yyyy)) != 0u ? asfloat(r15.xxyz) : asfloat(r11.yyzw))).yzw;
    r14.xyzw = asuint((g_hierarchicalZMap.SampleLevel(SS_FILTER_POINT_ADDRESS_CLAMP_shared, asfloat(r14.zwzz).xy, (0.0f).xxxx.x).xyzw)).xyzw;
    r13.x = asuint((abs(asfloat(r14.xxxx)))).x;
    r12.y = asuint((asfloat((asfloat(r13.xxxx) < asfloat(r11.yyyy)) ? 0xffffffffu : 0u))).y;
    r11.yzw = asuint((asuint(asfloat(r12.yyyy)) != 0u ? asfloat(r13.xxyz) : asfloat(r11.yyzw))).yzw;
    precise float4 fxo_shader_fxo_precise_7657 = mad(float4(g_TAAParams.x, g_TAAParams.y, g_TAAParams.z, g_TAAParams.w).zzwz, float4(0.0f, 2.0f, -2.0f, 0.0f), v2.xxyx);
    r14.yz = asuint((fxo_shader_fxo_precise_7657)).yz;
    r12.yz = asuint((saturate(asfloat(r14.yyzy)))).yz;
    precise float4 fxo_shader_fxo_precise_7915 = asfloat(r12.yyzy) * float4(g_DRRParams.x, g_DRRParams.y, g_DRRParams.z, g_DRRParams.w).xxyx;
    r12.yz = asuint((fxo_shader_fxo_precise_7915)).yz;
    r16.xyzw = asuint((g_hierarchicalZMap.SampleLevel(SS_FILTER_POINT_ADDRESS_CLAMP_shared, asfloat(r12.yzyy).xy, (0.0f).xxxx.x).xyzw)).xyzw;
    r14.x = asuint((abs(asfloat(r16.xxxx)))).x;
    r12.y = asuint((asfloat((asfloat(r14.xxxx) < asfloat(r11.yyyy)) ? 0xffffffffu : 0u))).y;
    r11.yzw = asuint((asuint(asfloat(r12.yyyy)) != 0u ? asfloat(r14.yyzx) : asfloat(r11.zzwy))).yzw;
    r11.yz = asuint((saturate(asfloat(r11.yyzy)))).yz;
    precise float4 fxo_shader_fxo_precise_8531 = asfloat(r11.yyzy) * float4(g_DRRParams.x, g_DRRParams.y, g_DRRParams.z, g_DRRParams.w).xxyx;
    r11.yz = asuint((fxo_shader_fxo_precise_8531)).yz;
    r16.xyzw = asuint((g_GBufferChannel3.SampleLevel(SS_FILTER_POINT_ADDRESS_CLAMP_shared, asfloat(r11.yzyy).xy, (0.0f).xxxx.x).xyzw)).xyzw;
    precise float4 fxo_shader_fxo_precise_8849 = mad(asfloat(r0.xyxx), float4(g_DRRParams.x, g_DRRParams.y, g_DRRParams.z, g_DRRParams.w).xyxx, (-asfloat(r16.xyxx)));
    r0.xy = asuint((fxo_shader_fxo_precise_8849)).xy;
    r17.xyzw = asuint((g_hierarchicalZMap.SampleLevel(SS_FILTER_POINT_ADDRESS_CLAMP_shared, asfloat(r0.xyxx).xy, (0.0f).xxxx.x).xyzw)).xyzw;
    precise float4 fxo_shader_fxo_precise_9191 = float4(g_farNearPlane.x, g_farNearPlane.y, g_farNearPlane.z, g_farNearPlane.w).zzzz * (1.0001f).xxxx;
    r0.x = asuint((fxo_shader_fxo_precise_9191)).x;
    precise float4 fxo_shader_fxo_precise_9371 = asfloat(r0.xxxx) / float4(g_farPlane.x, g_farPlane.y, g_farPlane.z, g_farPlane.w).xxxx;
    r0.x = asuint((fxo_shader_fxo_precise_9371)).x;
    r0.x = asuint((asfloat((asfloat(r0.xxxx) < abs(asfloat(r17.xxxx))) ? 0xffffffffu : 0u))).x;
    if (asuint((asfloat(r0.xxxx)).x) != 0u) {
        if (fxo_selection0 == true) {
            precise float4 fxo_shader_fxo_precise_9682 = asfloat(r0.zwzz) * float4(g_screen.x, g_screen.y, g_screen.z, g_screen.w).xyxx;
            r0.xy = asuint((fxo_shader_fxo_precise_9682)).xy;
            r0.xy = asuint((asfloat(int4(asfloat(r0.xyxx))))).xy;
            r0.zw = asuint((float4(0.0f, 0.0f, 0.0f, 0.0f))).zw;
            r0.xyzw = asuint((g_stencilBuffer.Load(asint(asfloat(r0.xyzw)).xyz).xyzw)).xyzw;
            r0.x = (r0.yyyy & (15u).xxxx).x;
            r0.x = asuint((asfloat((asint(asfloat(r0.xxxx)) == asint((asfloat(11u)).xxxx)) ? 0xffffffffu : 0u))).x;
        }
        else {
            r0.xyzw = asuint((tex2Dlod(g_offscreenParticlesColorSampler, float4(asfloat(r0.zwzz).xy, 0.0f, (0.0f).xxxx.x)).xyzw)).xyzw;
            r0.y = asuint((max(asfloat(r0.zzzz), asfloat(r0.yyyy)))).y;
            r0.x = asuint((max(asfloat(r0.yyyy), asfloat(r0.xxxx)))).x;
            r0.x = asuint((max(asfloat(r0.xxxx), (0.0f).xxxx))).x;
            r0.x = asuint((asfloat(((13.0f).xxxx < asfloat(r0.xxxx)) ? 0xffffffffu : 0u))).x;
        }
        r0.y = (r0.xxxx & (1051931443u).xxxx).y;
        if (fxo_selection0 == true) {
            precise float4 fxo_shader_fxo_precise_10259 = asfloat(r2.xxyz) * float4(g_neighborhoodLowPassKernelWeights[0].x, g_neighborhoodLowPassKernelWeights[0].y, g_neighborhoodLowPassKernelWeights[0].z, g_neighborhoodLowPassKernelWeights[0].w).yyyy;
            r12.yzw = asuint((fxo_shader_fxo_precise_10259)).yzw;
            precise float4 fxo_shader_fxo_precise_10551 = mad(float4(g_neighborhoodLowPassKernelWeights[0].x, g_neighborhoodLowPassKernelWeights[0].y, g_neighborhoodLowPassKernelWeights[0].z, g_neighborhoodLowPassKernelWeights[0].w).xxxx, asfloat(r1.xxyz), asfloat(r12.yyzw));
            r12.yzw = asuint((fxo_shader_fxo_precise_10551)).yzw;
        }
        else {
            precise float4 fxo_shader_fxo_precise_10151 = asfloat(r2.xxyz) * float4(g_neighborhoodLowPassKernelWeights[0].x, g_neighborhoodLowPassKernelWeights[0].y, g_neighborhoodLowPassKernelWeights[0].z, g_neighborhoodLowPassKernelWeights[0].w).yyyy;
            r12.yzw = asuint((fxo_shader_fxo_precise_10151)).yzw;
            precise float4 fxo_shader_fxo_precise_10443 = mad(float4(g_neighborhoodLowPassKernelWeights[0].x, g_neighborhoodLowPassKernelWeights[0].y, g_neighborhoodLowPassKernelWeights[0].z, g_neighborhoodLowPassKernelWeights[0].w).xxxx, asfloat(r1.xxyz), asfloat(r12.yyzw));
            r12.yzw = asuint((fxo_shader_fxo_precise_10443)).yzw;
        }
        r17.xyzw = asuint((min(asfloat(r1.xyzw), asfloat(r2.xyzw)))).xyzw;
        r2.xyzw = asuint((max(asfloat(r1.xyzw), asfloat(r2.xyzw)))).xyzw;
        if (fxo_selection0 == true) {
            precise float4 fxo_shader_fxo_precise_11015 = mad(float4(g_neighborhoodLowPassKernelWeights[0].x, g_neighborhoodLowPassKernelWeights[0].y, g_neighborhoodLowPassKernelWeights[0].z, g_neighborhoodLowPassKernelWeights[0].w).zzzz, asfloat(r5.xxyz), asfloat(r12.yyzw));
            r12.yzw = asuint((fxo_shader_fxo_precise_11015)).yzw;
        }
        else {
            precise float4 fxo_shader_fxo_precise_10907 = mad(float4(g_neighborhoodLowPassKernelWeights[0].x, g_neighborhoodLowPassKernelWeights[0].y, g_neighborhoodLowPassKernelWeights[0].z, g_neighborhoodLowPassKernelWeights[0].w).zzzz, asfloat(r5.xxyz), asfloat(r12.yyzw));
            r12.yzw = asuint((fxo_shader_fxo_precise_10907)).yzw;
        }
        r17.xyzw = asuint((min(asfloat(r5.xyzw), asfloat(r17.xyzw)))).xyzw;
        r2.xyzw = asuint((max(asfloat(r5.xyzw), asfloat(r2.xyzw)))).xyzw;
        if (fxo_selection0 == true) {
            precise float4 fxo_shader_fxo_precise_11480 = mad(float4(g_neighborhoodLowPassKernelWeights[0].x, g_neighborhoodLowPassKernelWeights[0].y, g_neighborhoodLowPassKernelWeights[0].z, g_neighborhoodLowPassKernelWeights[0].w).wwww, asfloat(r4.xyzx), asfloat(r12.yzwy));
            r5.xyz = asuint((fxo_shader_fxo_precise_11480)).xyz;
        }
        else {
            precise float4 fxo_shader_fxo_precise_11372 = mad(float4(g_neighborhoodLowPassKernelWeights[0].x, g_neighborhoodLowPassKernelWeights[0].y, g_neighborhoodLowPassKernelWeights[0].z, g_neighborhoodLowPassKernelWeights[0].w).wwww, asfloat(r4.xyzx), asfloat(r12.yzwy));
            r5.xyz = asuint((fxo_shader_fxo_precise_11372)).xyz;
        }
        r17.xyzw = asuint((min(asfloat(r4.xyzw), asfloat(r17.xyzw)))).xyzw;
        r2.xyzw = asuint((max(asfloat(r4.xyzw), asfloat(r2.xyzw)))).xyzw;
        if (fxo_selection0 == true) {
            precise float4 fxo_shader_fxo_precise_11944 = mad(float4(g_neighborhoodLowPassKernelWeights[1].x, g_neighborhoodLowPassKernelWeights[1].y, g_neighborhoodLowPassKernelWeights[1].z, g_neighborhoodLowPassKernelWeights[1].w).xxxx, asfloat(r7.xyzx), asfloat(r5.xyzx));
            r4.xyz = asuint((fxo_shader_fxo_precise_11944)).xyz;
        }
        else {
            precise float4 fxo_shader_fxo_precise_11836 = mad(float4(g_neighborhoodLowPassKernelWeights[1].x, g_neighborhoodLowPassKernelWeights[1].y, g_neighborhoodLowPassKernelWeights[1].z, g_neighborhoodLowPassKernelWeights[1].w).xxxx, asfloat(r7.xyzx), asfloat(r5.xyzx));
            r4.xyz = asuint((fxo_shader_fxo_precise_11836)).xyz;
        }
        r5.xyzw = asuint((min(asfloat(r7.xyzw), asfloat(r17.xyzw)))).xyzw;
        r2.xyzw = asuint((max(asfloat(r7.xyzw), asfloat(r2.xyzw)))).xyzw;
        if (fxo_selection0 == true) {
            precise float4 fxo_shader_fxo_precise_12406 = mad(float4(g_neighborhoodLowPassKernelWeights[1].x, g_neighborhoodLowPassKernelWeights[1].y, g_neighborhoodLowPassKernelWeights[1].z, g_neighborhoodLowPassKernelWeights[1].w).yyyy, asfloat(r6.xyzx), asfloat(r4.xyzx));
            r4.xyz = asuint((fxo_shader_fxo_precise_12406)).xyz;
        }
        else {
            precise float4 fxo_shader_fxo_precise_12298 = mad(float4(g_neighborhoodLowPassKernelWeights[1].x, g_neighborhoodLowPassKernelWeights[1].y, g_neighborhoodLowPassKernelWeights[1].z, g_neighborhoodLowPassKernelWeights[1].w).yyyy, asfloat(r6.xyzx), asfloat(r4.xyzx));
            r4.xyz = asuint((fxo_shader_fxo_precise_12298)).xyz;
        }
        r5.xyzw = asuint((min(asfloat(r6.xyzw), asfloat(r5.xyzw)))).xyzw;
        r2.xyzw = asuint((max(asfloat(r6.xyzw), asfloat(r2.xyzw)))).xyzw;
        if (fxo_selection0 == true) {
            precise float4 fxo_shader_fxo_precise_12867 = mad(float4(g_neighborhoodLowPassKernelWeights[1].x, g_neighborhoodLowPassKernelWeights[1].y, g_neighborhoodLowPassKernelWeights[1].z, g_neighborhoodLowPassKernelWeights[1].w).zzzz, asfloat(r9.xyzx), asfloat(r4.xyzx));
            r4.xyz = asuint((fxo_shader_fxo_precise_12867)).xyz;
        }
        else {
            precise float4 fxo_shader_fxo_precise_12759 = mad(float4(g_neighborhoodLowPassKernelWeights[1].x, g_neighborhoodLowPassKernelWeights[1].y, g_neighborhoodLowPassKernelWeights[1].z, g_neighborhoodLowPassKernelWeights[1].w).zzzz, asfloat(r9.xyzx), asfloat(r4.xyzx));
            r4.xyz = asuint((fxo_shader_fxo_precise_12759)).xyz;
        }
        r5.xyzw = asuint((min(asfloat(r9.xyzw), asfloat(r5.xyzw)))).xyzw;
        r2.xyzw = asuint((max(asfloat(r9.xyzw), asfloat(r2.xyzw)))).xyzw;
        if (fxo_selection0 == true) {
            precise float4 fxo_shader_fxo_precise_13328 = mad(float4(g_neighborhoodLowPassKernelWeights[1].x, g_neighborhoodLowPassKernelWeights[1].y, g_neighborhoodLowPassKernelWeights[1].z, g_neighborhoodLowPassKernelWeights[1].w).wwww, asfloat(r8.xyzx), asfloat(r4.xyzx));
            r4.xyz = asuint((fxo_shader_fxo_precise_13328)).xyz;
        }
        else {
            precise float4 fxo_shader_fxo_precise_13220 = mad(float4(g_neighborhoodLowPassKernelWeights[1].x, g_neighborhoodLowPassKernelWeights[1].y, g_neighborhoodLowPassKernelWeights[1].z, g_neighborhoodLowPassKernelWeights[1].w).wwww, asfloat(r8.xyzx), asfloat(r4.xyzx));
            r4.xyz = asuint((fxo_shader_fxo_precise_13220)).xyz;
        }
        r5.xyzw = asuint((min(asfloat(r8.xyzw), asfloat(r5.xyzw)))).xyzw;
        r2.xyzw = asuint((max(asfloat(r8.xyzw), asfloat(r2.xyzw)))).xyzw;
        if (fxo_selection0 == true) {
            precise float4 fxo_shader_fxo_precise_13789 = mad(float4(g_neighborhoodLowPassKernelWeights[2].x, g_neighborhoodLowPassKernelWeights[2].y, g_neighborhoodLowPassKernelWeights[2].z, g_neighborhoodLowPassKernelWeights[2].w).xxxx, asfloat(r10.xyzx), asfloat(r4.xyzx));
            r4.xyz = asuint((fxo_shader_fxo_precise_13789)).xyz;
        }
        else {
            precise float4 fxo_shader_fxo_precise_13681 = mad(float4(g_neighborhoodLowPassKernelWeights[2].x, g_neighborhoodLowPassKernelWeights[2].y, g_neighborhoodLowPassKernelWeights[2].z, g_neighborhoodLowPassKernelWeights[2].w).xxxx, asfloat(r10.xyzx), asfloat(r4.xyzx));
            r4.xyz = asuint((fxo_shader_fxo_precise_13681)).xyz;
        }
        r5.xyzw = asuint((min(asfloat(r10.xyzw), asfloat(r5.xyzw)))).xyzw;
        r2.xyzw = asuint((max(asfloat(r10.xyzw), asfloat(r2.xyzw)))).xyzw;
        r0.z = asuint((max(asfloat(r11.xxxx), asfloat(r12.xxxx)))).z;
        r0.z = asuint((max(asfloat(r15.xxxx), asfloat(r0.zzzz)))).z;
        r0.z = asuint((max(asfloat(r13.xxxx), asfloat(r0.zzzz)))).z;
        r0.z = asuint((max(asfloat(r14.xxxx), asfloat(r0.zzzz)))).z;
        if (fxo_selection0 == true) {
            precise float4 fxo_shader_fxo_precise_14530 = (-asfloat(r16.xyxx)) + v2.xyxx;
            r6.xy = asuint((fxo_shader_fxo_precise_14530)).xy;
        }
        else {
            precise float4 fxo_shader_fxo_precise_14422 = (-asfloat(r16.xyxx)) + v2.xyxx;
            r6.xy = asuint((fxo_shader_fxo_precise_14422)).xy;
        }
        r6.zw = asuint((saturate(asfloat(r6.xxxy)))).zw;
        r6.zw = asuint((asfloat((asfloat(r6.xxxy) == asfloat(r6.zzzw)) ? 0xffffffffu : 0u))).zw;
        r0.w = (r6.wwww & r6.zzzz).w;
        if (fxo_selection0 == true) {
            precise float4 fxo_shader_fxo_precise_14847 = (-float4(g_historyBufferDRRParams.x, g_historyBufferDRRParams.y, g_historyBufferDRRParams.z, g_historyBufferDRRParams.w).zzzw) + float4(0.0f, 0.0f, 1.0f, 1.0f);
            r6.zw = asuint((fxo_shader_fxo_precise_14847)).zw;
        }
        else {
            precise float4 fxo_shader_fxo_precise_14739 = (-float4(g_historyBufferDRRParams.x, g_historyBufferDRRParams.y, g_historyBufferDRRParams.z, g_historyBufferDRRParams.w).zzzw) + float4(0.0f, 0.0f, 1.0f, 1.0f);
            r6.zw = asuint((fxo_shader_fxo_precise_14739)).zw;
        }
        r6.xy = asuint((min(asfloat(r6.zwzz), asfloat(r6.xyxx)))).xy;
        if (fxo_selection0 == true) {
            precise float4 fxo_shader_fxo_precise_15171 = asfloat(r6.xyxx) * float4(g_historyBufferDRRParams.x, g_historyBufferDRRParams.y, g_historyBufferDRRParams.z, g_historyBufferDRRParams.w).xyxx;
            r6.xy = asuint((fxo_shader_fxo_precise_15171)).xy;
        }
        else {
            precise float4 fxo_shader_fxo_precise_15063 = asfloat(r6.xyxx) * float4(g_historyBufferDRRParams.x, g_historyBufferDRRParams.y, g_historyBufferDRRParams.z, g_historyBufferDRRParams.w).xyxx;
            r6.xy = asuint((fxo_shader_fxo_precise_15063)).xy;
        }
        r6.xyzw = asuint((tex2Dlod(g_historyBufferSampler, float4(asfloat(r6.xyxx).xy, 0.0f, (0.0f).xxxx.x)).xyzw)).xyzw;
        r6.xyzw = asuint((asuint(asfloat(r0.wwww)) != 0u ? asfloat(r6.xyzw) : asfloat(r3.xyzw))).xyzw;
        r0.w = asuint((asfloat((asfloat(r2.wwww) == (1.0f).xxxx) ? 0xffffffffu : 0u))).w;
        r1.w = asuint((asfloat((asfloat(r5.wwww) == (-1.0f).xxxx) ? 0xffffffffu : 0u))).w;
        r0.w = asuint((asfloat(asuint(asfloat(r0.wwww)) | asuint(asfloat(r1.wwww))))).w;
        r1.w = asuint((asfloat((asfloat(r6.wwww) < (0.0f).xxxx) ? 0xffffffffu : 0u))).w;
        if (fxo_selection0 == true) {
            precise float4 fxo_shader_fxo_precise_15991 = asfloat(r16.xyxx) * float4(g_screen.x, g_screen.y, g_screen.z, g_screen.w).xyxx;
            r7.xy = asuint((fxo_shader_fxo_precise_15991)).xy;
        }
        else {
            precise float4 fxo_shader_fxo_precise_15883 = asfloat(r16.xyxx) * float4(g_screen.x, g_screen.y, g_screen.z, g_screen.w).xyxx;
            r7.xy = asuint((fxo_shader_fxo_precise_15883)).xy;
        }
        r2.w = asuint((dot(asfloat(r7.xyxx).xy, asfloat(r7.xyxx).xy).xxxx)).w;
        r2.w = asuint((sqrt(asfloat(r2.wwww)))).w;
        r4.w = asuint((dot(abs(asfloat(r7.xyxx)).xy, float4(2.0f, 2.0f, 0.0f, 0.0f).xy).xxxx)).w;
        r4.w = asuint((min(asfloat(r4.wwww), (1.0f).xxxx))).w;
        r5.w = asuint((dot(asfloat(r6.xyzx).xyz, float4(0.299f, 0.587f, 0.114f, 0.0f).xyz).xxxx)).w;
        r7.x = asuint((dot(asfloat(r2.xyzx).xyz, float4(0.299f, 0.587f, 0.114f, 0.0f).xyz).xxxx)).x;
        r7.y = asuint((dot(asfloat(r5.xyzx).xyz, float4(0.299f, 0.587f, 0.114f, 0.0f).xyz).xxxx)).y;
        if (fxo_selection0 == true) {
            precise float4 fxo_shader_fxo_precise_16741 = (-asfloat(r7.yyyy)) + asfloat(r7.xxxx);
            r7.x = asuint((fxo_shader_fxo_precise_16741)).x;
            precise float4 fxo_shader_fxo_precise_16872 = mad(asfloat(r7.xxxx), (3.0f).xxxx, (1.0f).xxxx);
            r7.y = asuint((fxo_shader_fxo_precise_16872)).y;
            precise float4 fxo_shader_fxo_precise_17012 = float4(1.0f, 1.0f, 1.0f, 1.0f) / asfloat(r7.yyyy);
            r7.y = asuint((fxo_shader_fxo_precise_17012)).y;
            precise float4 fxo_shader_fxo_precise_17154 = saturate(mad(asfloat(r4.wwww), (0.5f).xxxx, asfloat(r7.yyyy)));
            r7.y = asuint((fxo_shader_fxo_precise_17154)).y;
            precise float4 fxo_shader_fxo_precise_17309 = abs(asfloat(r6.wwww)) * (0.5f).xxxx;
            r7.z = asuint((fxo_shader_fxo_precise_17309)).z;
            precise float4 fxo_shader_fxo_precise_17437 = asfloat(r2.wwww) + asfloat(r2.wwww);
            r7.w = asuint((fxo_shader_fxo_precise_17437)).w;
        }
        else {
            precise float4 fxo_shader_fxo_precise_16633 = (-asfloat(r7.yyyy)) + asfloat(r7.xxxx);
            r7.x = asuint((fxo_shader_fxo_precise_16633)).x;
            precise float4 fxo_shader_fxo_precise_16764 = mad(asfloat(r7.xxxx), (3.0f).xxxx, (1.0f).xxxx);
            r7.y = asuint((fxo_shader_fxo_precise_16764)).y;
            precise float4 fxo_shader_fxo_precise_16904 = float4(1.0f, 1.0f, 1.0f, 1.0f) / asfloat(r7.yyyy);
            r7.y = asuint((fxo_shader_fxo_precise_16904)).y;
            precise float4 fxo_shader_fxo_precise_17046 = saturate(mad(asfloat(r4.wwww), (0.5f).xxxx, asfloat(r7.yyyy)));
            r7.y = asuint((fxo_shader_fxo_precise_17046)).y;
            precise float4 fxo_shader_fxo_precise_17201 = abs(asfloat(r6.wwww)) * (0.5f).xxxx;
            r7.z = asuint((fxo_shader_fxo_precise_17201)).z;
            precise float4 fxo_shader_fxo_precise_17329 = asfloat(r2.wwww) + asfloat(r2.wwww);
            r7.w = asuint((fxo_shader_fxo_precise_17329)).w;
        }
        r7.z = asuint((max(asfloat(r7.wwww), asfloat(r7.zzzz)))).z;
        if (fxo_selection0 == true) {
            precise float4 fxo_shader_fxo_precise_17633 = asfloat(r2.wwww) + (-asfloat(r7.zzzz));
            r7.w = asuint((fxo_shader_fxo_precise_17633)).w;
        }
        else {
            precise float4 fxo_shader_fxo_precise_17525 = asfloat(r2.wwww) + (-asfloat(r7.zzzz));
            r7.w = asuint((fxo_shader_fxo_precise_17525)).w;
        }
        r7.z = asuint((max(asfloat(r2.wwww), asfloat(r7.zzzz)))).z;
        r7.z = asuint((max(asfloat(r7.zzzz), (1.0f).xxxx))).z;
        if (fxo_selection0 == true) {
            precise float4 fxo_shader_fxo_precise_17895 = abs(asfloat(r7.wwww)) / asfloat(r7.zzzz);
            r7.z = asuint((fxo_shader_fxo_precise_17895)).z;
            precise float4 fxo_shader_fxo_precise_18028 = mad(asfloat(r4.wwww), (0.125f).xxxx, (0.125f).xxxx);
            r7.w = asuint((fxo_shader_fxo_precise_18028)).w;
            precise float4 fxo_shader_fxo_precise_18168 = asfloat(r5.wwww) * asfloat(r7.wwww);
            r8.x = asuint((fxo_shader_fxo_precise_18168)).x;
            precise float4 fxo_shader_fxo_precise_18296 = asfloat(r4.wwww) * asfloat(r7.wwww);
            r4.w = asuint((fxo_shader_fxo_precise_18296)).w;
            precise float4 fxo_shader_fxo_precise_18424 = mad(asfloat(r4.wwww), (4.0f).xxxx, (1.0f).xxxx);
            r4.w = asuint((fxo_shader_fxo_precise_18424)).w;
            precise float4 fxo_shader_fxo_precise_18564 = asfloat(r4.wwww) * asfloat(r8.xxxx);
            r4.w = asuint((fxo_shader_fxo_precise_18564)).w;
            precise float4 fxo_shader_fxo_precise_18692 = asfloat(r5.wwww) + asfloat(r7.xxxx);
            r5.w = asuint((fxo_shader_fxo_precise_18692)).w;
            precise float4 fxo_shader_fxo_precise_18820 = saturate(asfloat(r4.wwww) / asfloat(r5.wwww));
            r4.w = asuint((fxo_shader_fxo_precise_18820)).w;
            precise float4 fxo_shader_fxo_precise_18958 = asfloat(r7.zzzz) * (0.125f).xxxx;
            r5.w = asuint((fxo_shader_fxo_precise_18958)).w;
        }
        else {
            precise float4 fxo_shader_fxo_precise_17787 = abs(asfloat(r7.wwww)) / asfloat(r7.zzzz);
            r7.z = asuint((fxo_shader_fxo_precise_17787)).z;
            precise float4 fxo_shader_fxo_precise_17920 = mad(asfloat(r4.wwww), (0.125f).xxxx, (0.125f).xxxx);
            r7.w = asuint((fxo_shader_fxo_precise_17920)).w;
            precise float4 fxo_shader_fxo_precise_18060 = asfloat(r5.wwww) * asfloat(r7.wwww);
            r8.x = asuint((fxo_shader_fxo_precise_18060)).x;
            precise float4 fxo_shader_fxo_precise_18188 = asfloat(r4.wwww) * asfloat(r7.wwww);
            r4.w = asuint((fxo_shader_fxo_precise_18188)).w;
            precise float4 fxo_shader_fxo_precise_18316 = mad(asfloat(r4.wwww), (4.0f).xxxx, (1.0f).xxxx);
            r4.w = asuint((fxo_shader_fxo_precise_18316)).w;
            precise float4 fxo_shader_fxo_precise_18456 = asfloat(r4.wwww) * asfloat(r8.xxxx);
            r4.w = asuint((fxo_shader_fxo_precise_18456)).w;
            precise float4 fxo_shader_fxo_precise_18584 = asfloat(r5.wwww) + asfloat(r7.xxxx);
            r5.w = asuint((fxo_shader_fxo_precise_18584)).w;
            precise float4 fxo_shader_fxo_precise_18712 = saturate(asfloat(r4.wwww) / asfloat(r5.wwww));
            r4.w = asuint((fxo_shader_fxo_precise_18712)).w;
            precise float4 fxo_shader_fxo_precise_18850 = asfloat(r7.zzzz) * (0.125f).xxxx;
            r5.w = asuint((fxo_shader_fxo_precise_18850)).w;
        }
        r4.w = asuint((max(asfloat(r4.wwww), asfloat(r5.wwww)))).w;
        r4.w = asuint((min(asfloat(r4.wwww), (0.5f).xxxx))).w;
        if (fxo_selection0 == true) {
            precise float4 fxo_shader_fxo_precise_19212 = (-asfloat(r4.wwww)) + (1.0f).xxxx;
            r5.w = asuint((fxo_shader_fxo_precise_19212)).w;
            precise float4 fxo_shader_fxo_precise_19338 = mad(asfloat(r0.yyyy), asfloat(r5.wwww), asfloat(r4.wwww));
            r0.y = asuint((fxo_shader_fxo_precise_19338)).y;
            precise float4 fxo_shader_fxo_precise_19488 = asfloat(r1.xyzx) + (-asfloat(r3.xyzx));
            r1.xyz = asuint((fxo_shader_fxo_precise_19488)).xyz;
            precise float4 fxo_shader_fxo_precise_19623 = mad(asfloat(r7.yyyy), asfloat(r1.xyzx), asfloat(r3.xyzx));
            r1.xyz = asuint((fxo_shader_fxo_precise_19623)).xyz;
            precise float4 fxo_shader_fxo_precise_19777 = abs(asfloat(r6.wwww)) + asfloat(r2.wwww);
            r2.w = asuint((fxo_shader_fxo_precise_19777)).w;
            precise float4 fxo_shader_fxo_precise_19910 = asfloat(r2.wwww) * (10.0f).xxxx;
            r2.w = asuint((fxo_shader_fxo_precise_19910)).w;
        }
        else {
            precise float4 fxo_shader_fxo_precise_19104 = (-asfloat(r4.wwww)) + (1.0f).xxxx;
            r5.w = asuint((fxo_shader_fxo_precise_19104)).w;
            precise float4 fxo_shader_fxo_precise_19230 = mad(asfloat(r0.yyyy), asfloat(r5.wwww), asfloat(r4.wwww));
            r0.y = asuint((fxo_shader_fxo_precise_19230)).y;
            precise float4 fxo_shader_fxo_precise_19380 = asfloat(r1.xyzx) + (-asfloat(r3.xyzx));
            r1.xyz = asuint((fxo_shader_fxo_precise_19380)).xyz;
            precise float4 fxo_shader_fxo_precise_19515 = mad(asfloat(r7.yyyy), asfloat(r1.xyzx), asfloat(r3.xyzx));
            r1.xyz = asuint((fxo_shader_fxo_precise_19515)).xyz;
            precise float4 fxo_shader_fxo_precise_19669 = abs(asfloat(r6.wwww)) + asfloat(r2.wwww);
            r2.w = asuint((fxo_shader_fxo_precise_19669)).w;
            precise float4 fxo_shader_fxo_precise_19802 = asfloat(r2.wwww) * (10.0f).xxxx;
            r2.w = asuint((fxo_shader_fxo_precise_19802)).w;
        }
        r2.w = asuint((min(asfloat(r2.wwww), (1.0f).xxxx))).w;
        if (fxo_selection0 == true) {
            precise float4 fxo_shader_fxo_precise_20096 = asfloat(r2.wwww) + (1.0f).xxxx;
            r2.w = asuint((fxo_shader_fxo_precise_20096)).w;
            precise float4 fxo_shader_fxo_precise_20219 = (-asfloat(r11.wwww)) + asfloat(r0.zzzz);
            r0.z = asuint((fxo_shader_fxo_precise_20219)).z;
            precise float4 fxo_shader_fxo_precise_20351 = saturate(asfloat(r0.zzzz) * (1000.0f).xxxx);
            r0.z = asuint((fxo_shader_fxo_precise_20351)).z;
            precise float4 fxo_shader_fxo_precise_20484 = (-asfloat(r0.zzzz)) + asfloat(r2.wwww);
            r0.z = asuint((fxo_shader_fxo_precise_20484)).z;
        }
        else {
            precise float4 fxo_shader_fxo_precise_19988 = asfloat(r2.wwww) + (1.0f).xxxx;
            r2.w = asuint((fxo_shader_fxo_precise_19988)).w;
            precise float4 fxo_shader_fxo_precise_20111 = (-asfloat(r11.wwww)) + asfloat(r0.zzzz);
            r0.z = asuint((fxo_shader_fxo_precise_20111)).z;
            precise float4 fxo_shader_fxo_precise_20243 = saturate(asfloat(r0.zzzz) * (1000.0f).xxxx);
            r0.z = asuint((fxo_shader_fxo_precise_20243)).z;
            precise float4 fxo_shader_fxo_precise_20376 = (-asfloat(r0.zzzz)) + asfloat(r2.wwww);
            r0.z = asuint((fxo_shader_fxo_precise_20376)).z;
        }
        r0.z = asuint((min(asfloat(r0.zzzz), (1.0f).xxxx))).z;
        r0.x = asuint((asuint(asfloat(r0.xxxx)) != 0u ? (1.0f).xxxx : asfloat(r0.zzzz))).x;
        r0.z = asuint((asfloat(~asuint(asfloat(r0.wwww))))).z;
        r0.z = (r1.wwww & r0.zzzz).z;
        r7.xyz = asuint((min(asfloat(r2.xyzx), asfloat(r5.xyzx)))).xyz;
        r7.xyz = asuint((min(asfloat(r1.xyzx), asfloat(r7.xyzx)))).xyz;
        r2.xyz = asuint((max(asfloat(r2.xyzx), asfloat(r5.xyzx)))).xyz;
        r2.xyz = asuint((max(asfloat(r1.xyzx), asfloat(r2.xyzx)))).xyz;
        if (fxo_selection0 == true) {
            precise float4 fxo_shader_fxo_precise_21159 = asfloat(r7.xyzx) + asfloat(r2.xyzx);
            r5.xyz = asuint((fxo_shader_fxo_precise_21159)).xyz;
            precise float4 fxo_shader_fxo_precise_21291 = (-asfloat(r6.xyzx)) + asfloat(r1.xyzx);
            r7.xyz = asuint((fxo_shader_fxo_precise_21291)).xyz;
            precise float4 fxo_shader_fxo_precise_21426 = mad((-asfloat(r5.xyzx)), float4(0.5f, 0.5f, 0.5f, 0.0f), asfloat(r6.xyzx));
            r8.xyz = asuint((fxo_shader_fxo_precise_21426)).xyz;
            precise float4 fxo_shader_fxo_precise_21597 = mad((-asfloat(r5.xyzx)), float4(0.5f, 0.5f, 0.5f, 0.0f), asfloat(r2.xyzx));
            r2.xyz = asuint((fxo_shader_fxo_precise_21597)).xyz;
            precise float4 fxo_shader_fxo_precise_21768 = float4(1.0f, 1.0f, 1.0f, 1.0f) / asfloat(r7.xyzx);
            r5.xyz = asuint((fxo_shader_fxo_precise_21768)).xyz;
            precise float4 fxo_shader_fxo_precise_21914 = (-asfloat(r8.xyzx)) + asfloat(r2.xyzx);
            r7.xyz = asuint((fxo_shader_fxo_precise_21914)).xyz;
            precise float4 fxo_shader_fxo_precise_22049 = asfloat(r5.xyzx) * asfloat(r7.xyzx);
            r7.xyz = asuint((fxo_shader_fxo_precise_22049)).xyz;
            precise float4 fxo_shader_fxo_precise_22181 = (-asfloat(r8.xyzx)) + (-asfloat(r2.xyzx));
            r2.xyz = asuint((fxo_shader_fxo_precise_22181)).xyz;
            precise float4 fxo_shader_fxo_precise_22319 = asfloat(r5.xyzx) * asfloat(r2.xyzx);
            r2.xyz = asuint((fxo_shader_fxo_precise_22319)).xyz;
        }
        else {
            precise float4 fxo_shader_fxo_precise_21051 = asfloat(r7.xyzx) + asfloat(r2.xyzx);
            r5.xyz = asuint((fxo_shader_fxo_precise_21051)).xyz;
            precise float4 fxo_shader_fxo_precise_21183 = (-asfloat(r6.xyzx)) + asfloat(r1.xyzx);
            r7.xyz = asuint((fxo_shader_fxo_precise_21183)).xyz;
            precise float4 fxo_shader_fxo_precise_21318 = mad((-asfloat(r5.xyzx)), float4(0.5f, 0.5f, 0.5f, 0.0f), asfloat(r6.xyzx));
            r8.xyz = asuint((fxo_shader_fxo_precise_21318)).xyz;
            precise float4 fxo_shader_fxo_precise_21489 = mad((-asfloat(r5.xyzx)), float4(0.5f, 0.5f, 0.5f, 0.0f), asfloat(r2.xyzx));
            r2.xyz = asuint((fxo_shader_fxo_precise_21489)).xyz;
            precise float4 fxo_shader_fxo_precise_21660 = float4(1.0f, 1.0f, 1.0f, 1.0f) / asfloat(r7.xyzx);
            r5.xyz = asuint((fxo_shader_fxo_precise_21660)).xyz;
            precise float4 fxo_shader_fxo_precise_21806 = (-asfloat(r8.xyzx)) + asfloat(r2.xyzx);
            r7.xyz = asuint((fxo_shader_fxo_precise_21806)).xyz;
            precise float4 fxo_shader_fxo_precise_21941 = asfloat(r5.xyzx) * asfloat(r7.xyzx);
            r7.xyz = asuint((fxo_shader_fxo_precise_21941)).xyz;
            precise float4 fxo_shader_fxo_precise_22073 = (-asfloat(r8.xyzx)) + (-asfloat(r2.xyzx));
            r2.xyz = asuint((fxo_shader_fxo_precise_22073)).xyz;
            precise float4 fxo_shader_fxo_precise_22211 = asfloat(r5.xyzx) * asfloat(r2.xyzx);
            r2.xyz = asuint((fxo_shader_fxo_precise_22211)).xyz;
        }
        r2.xyz = asuint((min(asfloat(r2.xyzx), asfloat(r7.xyzx)))).xyz;
        r0.w = asuint((max(asfloat(r2.yyyy), asfloat(r2.xxxx)))).w;
        r0.w = asuint((saturate(max(asfloat(r2.zzzz), asfloat(r0.wwww))))).w;
        if (fxo_selection0 == true) {
            precise float4 fxo_shader_fxo_precise_22669 = asfloat(r0.xxxx) * asfloat(r0.wwww);
            r0.x = asuint((fxo_shader_fxo_precise_22669)).x;
        }
        else {
            precise float4 fxo_shader_fxo_precise_22561 = asfloat(r0.xxxx) * asfloat(r0.wwww);
            r0.x = asuint((fxo_shader_fxo_precise_22561)).x;
        }
        r0.x = asuint((asuint(asfloat(r0.zzzz)) != 0u ? (1.0f).xxxx : asfloat(r0.xxxx))).x;
        if (fxo_selection0 == true) {
            precise float4 fxo_shader_fxo_precise_22889 = asfloat(r4.xyzx) + (-asfloat(r6.xyzx));
            r2.xyz = asuint((fxo_shader_fxo_precise_22889)).xyz;
            precise float4 fxo_shader_fxo_precise_23024 = mad(asfloat(r0.xxxx), asfloat(r2.xxyz), asfloat(r6.xxyz));
            r0.xzw = asuint((fxo_shader_fxo_precise_23024)).xzw;
            precise float4 fxo_shader_fxo_precise_23178 = (-asfloat(r0.xzwx)) + asfloat(r1.xyzx);
            r1.xyz = asuint((fxo_shader_fxo_precise_23178)).xyz;
            precise float4 fxo_shader_fxo_precise_23313 = mad(asfloat(r0.yyyy), asfloat(r1.xyzx), asfloat(r0.xzwx));
            r0.xyz = asuint((fxo_shader_fxo_precise_23313)).xyz;
        }
        else {
            precise float4 fxo_shader_fxo_precise_22781 = asfloat(r4.xyzx) + (-asfloat(r6.xyzx));
            r2.xyz = asuint((fxo_shader_fxo_precise_22781)).xyz;
            precise float4 fxo_shader_fxo_precise_22916 = mad(asfloat(r0.xxxx), asfloat(r2.xxyz), asfloat(r6.xxyz));
            r0.xzw = asuint((fxo_shader_fxo_precise_22916)).xzw;
            precise float4 fxo_shader_fxo_precise_23070 = (-asfloat(r0.xzwx)) + asfloat(r1.xyzx);
            r1.xyz = asuint((fxo_shader_fxo_precise_23070)).xyz;
            precise float4 fxo_shader_fxo_precise_23205 = mad(asfloat(r0.yyyy), asfloat(r1.xyzx), asfloat(r0.xzwx));
            r0.xyz = asuint((fxo_shader_fxo_precise_23205)).xyz;
        }
        r0.xyz = asuint((min((-asfloat(r0.xyzx)), float4(0.0f, 0.0f, 0.0f, 0.0f)))).xyz;
        o0.xyz = ((-asfloat(r0.xyzx))).xyz;
        o0.w = ((1.0f).xxxx).w;
    }
    else {
        o0.xyzw = (asfloat(r3.xyzw)).xyzw;
    }
    o1.xyzw = (float4(0.0f, 0.0f, 0.0f, 0.0f)).xyzw;
    output.sv_target0 = o0.xyzw;
    output.sv_target1 = o1.xyzw;
    return output;
}

PS_OUTPUT fxo_entry5(VS_OUTPUT input, uniform int fxo_selection0)
{
    PS_OUTPUT output;
    float4 v0 = 0;
    float4 v1 = 0;
    float4 v2 = 0;
    float4 o0 = 0;
    uint4 r0 = 0u;
    uint4 r1 = 0u;
    uint4 r2 = 0u;
    uint4 r3 = 0u;
    uint4 r4 = 0u;
    uint4 r5 = 0u;
    uint4 r6 = 0u;
    uint4 r7 = 0u;
    uint4 r8 = 0u;
    uint4 r9 = 0u;
    uint4 r10 = 0u;
    uint4 r11 = 0u;

    v0.xyzw = input.sv_position0;
    v1.xyz = input.texcoord0;
    v2.xy = input.texcoord1;

    r0.xy = asuint((saturate(v2.xyxx))).xy;
    if (fxo_selection0 == 0) {
        precise float4 fxo_shader_fxo_precise_44 = mad(asfloat(r0.xxxy), float4(g_DRRParams.x, g_DRRParams.y, g_DRRParams.z, g_DRRParams.w).xxxy, float4(g_neighborhoodSampleOffsets[0].x, g_neighborhoodSampleOffsets[0].y, g_neighborhoodSampleOffsets[0].z, g_neighborhoodSampleOffsets[0].w).zzzw);
        r0.zw = asuint((fxo_shader_fxo_precise_44)).zw;
        r1.xyzw = asuint((tex2Dlod(g_srcBufferSampler, float4(asfloat(r0.zwzz).xy, 0.0f, (0.0f).xxxx.x)).xyzw)).xyzw;
        precise float4 fxo_shader_fxo_precise_481 = asfloat(r0.xxxy) * float4(g_DRRParams.x, g_DRRParams.y, g_DRRParams.z, g_DRRParams.w).xxxy;
        r0.zw = asuint((fxo_shader_fxo_precise_481)).zw;
        r2.xyzw = asuint((tex2Dlod(g_srcBufferSampler, float4(asfloat(r0.zwzz).xy, 0.0f, (0.0f).xxxx.x)).xyzw)).xyzw;
        r3.xyzw = asuint((min(asfloat(r1.xyzw), asfloat(r2.xyzw)))).xyzw;
        precise float4 fxo_shader_fxo_precise_837 = mad(asfloat(r0.xyxy), float4(g_DRRParams.x, g_DRRParams.y, g_DRRParams.z, g_DRRParams.w).xyxy, float4(g_neighborhoodSampleOffsets[1].x, g_neighborhoodSampleOffsets[1].y, g_neighborhoodSampleOffsets[1].z, g_neighborhoodSampleOffsets[1].w).xyzw);
        r4.xyzw = asuint((fxo_shader_fxo_precise_837)).xyzw;
        r5.xyzw = asuint((tex2Dlod(g_srcBufferSampler, float4(asfloat(r4.xyxx).xy, 0.0f, (0.0f).xxxx.x)).xyzw)).xyzw;
        r4.xyzw = asuint((tex2Dlod(g_srcBufferSampler, float4(asfloat(r4.zwzz).xy, 0.0f, (0.0f).xxxx.x)).xyzw)).xyzw;
        r3.xyzw = asuint((min(asfloat(r3.xyzw), asfloat(r5.xyzw)))).xyzw;
        r3.xyzw = asuint((min(asfloat(r4.xyzw), asfloat(r3.xyzw)))).xyzw;
        precise float4 fxo_shader_fxo_precise_1533 = mad(asfloat(r0.xyxy), float4(g_DRRParams.x, g_DRRParams.y, g_DRRParams.z, g_DRRParams.w).xyxy, float4(g_neighborhoodSampleOffsets[2].x, g_neighborhoodSampleOffsets[2].y, g_neighborhoodSampleOffsets[2].z, g_neighborhoodSampleOffsets[2].w).xyzw);
        r6.xyzw = asuint((fxo_shader_fxo_precise_1533)).xyzw;
        r7.xyzw = asuint((tex2Dlod(g_srcBufferSampler, float4(asfloat(r6.xyxx).xy, 0.0f, (0.0f).xxxx.x)).xyzw)).xyzw;
        r6.xyzw = asuint((tex2Dlod(g_srcBufferSampler, float4(asfloat(r6.zwzz).xy, 0.0f, (0.0f).xxxx.x)).xyzw)).xyzw;
        r3.xyzw = asuint((min(asfloat(r3.xyzw), asfloat(r7.xyzw)))).xyzw;
        r3.xyzw = asuint((min(asfloat(r6.xyzw), asfloat(r3.xyzw)))).xyzw;
        precise float4 fxo_shader_fxo_precise_2231 = mad(asfloat(r0.xyxy), float4(g_DRRParams.x, g_DRRParams.y, g_DRRParams.z, g_DRRParams.w).xyxy, float4(g_neighborhoodSampleOffsets[3].x, g_neighborhoodSampleOffsets[3].y, g_neighborhoodSampleOffsets[3].z, g_neighborhoodSampleOffsets[3].w).xyzw);
        r8.xyzw = asuint((fxo_shader_fxo_precise_2231)).xyzw;
        r9.xyzw = asuint((tex2Dlod(g_srcBufferSampler, float4(asfloat(r8.xyxx).xy, 0.0f, (0.0f).xxxx.x)).xyzw)).xyzw;
        r8.xyzw = asuint((tex2Dlod(g_srcBufferSampler, float4(asfloat(r8.zwzz).xy, 0.0f, (0.0f).xxxx.x)).xyzw)).xyzw;
        r3.xyzw = asuint((min(asfloat(r3.xyzw), asfloat(r9.xyzw)))).xyzw;
        r3.xyzw = asuint((min(asfloat(r8.xyzw), asfloat(r3.xyzw)))).xyzw;
        precise float4 fxo_shader_fxo_precise_2929 = mad(asfloat(r0.xxxy), float4(g_DRRParams.x, g_DRRParams.y, g_DRRParams.z, g_DRRParams.w).xxxy, float4(g_neighborhoodSampleOffsets[4].x, g_neighborhoodSampleOffsets[4].y, g_neighborhoodSampleOffsets[4].z, g_neighborhoodSampleOffsets[4].w).xxxy);
        r0.zw = asuint((fxo_shader_fxo_precise_2929)).zw;
        precise float4 fxo_shader_fxo_precise_3257 = asfloat(r0.xyxx) * float4(g_downsampledVelocityBufferDRRParams.x, g_downsampledVelocityBufferDRRParams.y, g_downsampledVelocityBufferDRRParams.z, g_downsampledVelocityBufferDRRParams.w).xyxx;
        r0.xy = asuint((fxo_shader_fxo_precise_3257)).xy;
        r10.xyzw = asuint((tex2Dlod(g_downsampledVelocitySampler, float4(asfloat(r0.xyxx).xy, 0.0f, (0.0f).xxxx.x)).xyzw)).xyzw;
        r0.xyzw = asuint((tex2Dlod(g_srcBufferSampler, float4(asfloat(r0.zwzz).xy, 0.0f, (0.0f).xxxx.x)).xyzw)).xyzw;
        r3.xyzw = asuint((min(asfloat(r0.xyzw), asfloat(r3.xyzw)))).xyzw;
        r11.xyzw = asuint((max(asfloat(r1.xyzw), asfloat(r2.xyzw)))).xyzw;
        precise float4 fxo_shader_fxo_precise_3910 = asfloat(r1.xyzw) * float4(g_neighborhoodSampleWeights[0].x, g_neighborhoodSampleWeights[0].y, g_neighborhoodSampleWeights[0].z, g_neighborhoodSampleWeights[0].w).yyyy;
        r1.xyzw = asuint((fxo_shader_fxo_precise_3910)).xyzw;
        precise float4 fxo_shader_fxo_precise_4165 = mad(float4(g_neighborhoodSampleWeights[0].x, g_neighborhoodSampleWeights[0].y, g_neighborhoodSampleWeights[0].z, g_neighborhoodSampleWeights[0].w).xxxx, asfloat(r2.xyzw), asfloat(r1.xyzw));
        r1.xyzw = asuint((fxo_shader_fxo_precise_4165)).xyzw;
        precise float4 fxo_shader_fxo_precise_4442 = mad(float4(g_neighborhoodSampleWeights[0].x, g_neighborhoodSampleWeights[0].y, g_neighborhoodSampleWeights[0].z, g_neighborhoodSampleWeights[0].w).zzzz, asfloat(r5.xyzw), asfloat(r1.xyzw));
        r1.xyzw = asuint((fxo_shader_fxo_precise_4442)).xyzw;
        r5.xyzw = asuint((max(asfloat(r5.xyzw), asfloat(r11.xyzw)))).xyzw;
        r5.xyzw = asuint((max(asfloat(r4.xyzw), asfloat(r5.xyzw)))).xyzw;
        precise float4 fxo_shader_fxo_precise_4860 = mad(float4(g_neighborhoodSampleWeights[0].x, g_neighborhoodSampleWeights[0].y, g_neighborhoodSampleWeights[0].z, g_neighborhoodSampleWeights[0].w).wwww, asfloat(r4.xyzw), asfloat(r1.xyzw));
        r1.xyzw = asuint((fxo_shader_fxo_precise_4860)).xyzw;
        precise float4 fxo_shader_fxo_precise_5137 = mad(float4(g_neighborhoodSampleWeights[1].x, g_neighborhoodSampleWeights[1].y, g_neighborhoodSampleWeights[1].z, g_neighborhoodSampleWeights[1].w).xxxx, asfloat(r7.xyzw), asfloat(r1.xyzw));
        r1.xyzw = asuint((fxo_shader_fxo_precise_5137)).xyzw;
        r4.xyzw = asuint((max(asfloat(r7.xyzw), asfloat(r5.xyzw)))).xyzw;
        r4.xyzw = asuint((max(asfloat(r6.xyzw), asfloat(r4.xyzw)))).xyzw;
        precise float4 fxo_shader_fxo_precise_5554 = mad(float4(g_neighborhoodSampleWeights[1].x, g_neighborhoodSampleWeights[1].y, g_neighborhoodSampleWeights[1].z, g_neighborhoodSampleWeights[1].w).yyyy, asfloat(r6.xyzw), asfloat(r1.xyzw));
        r1.xyzw = asuint((fxo_shader_fxo_precise_5554)).xyzw;
        precise float4 fxo_shader_fxo_precise_5831 = mad(float4(g_neighborhoodSampleWeights[1].x, g_neighborhoodSampleWeights[1].y, g_neighborhoodSampleWeights[1].z, g_neighborhoodSampleWeights[1].w).zzzz, asfloat(r9.xyzw), asfloat(r1.xyzw));
        r1.xyzw = asuint((fxo_shader_fxo_precise_5831)).xyzw;
        r4.xyzw = asuint((max(asfloat(r9.xyzw), asfloat(r4.xyzw)))).xyzw;
        r4.xyzw = asuint((max(asfloat(r8.xyzw), asfloat(r4.xyzw)))).xyzw;
        precise float4 fxo_shader_fxo_precise_6248 = mad(float4(g_neighborhoodSampleWeights[1].x, g_neighborhoodSampleWeights[1].y, g_neighborhoodSampleWeights[1].z, g_neighborhoodSampleWeights[1].w).wwww, asfloat(r8.xyzw), asfloat(r1.xyzw));
        r1.xyzw = asuint((fxo_shader_fxo_precise_6248)).xyzw;
        precise float4 fxo_shader_fxo_precise_6525 = mad(float4(g_neighborhoodSampleWeights[2].x, g_neighborhoodSampleWeights[2].y, g_neighborhoodSampleWeights[2].z, g_neighborhoodSampleWeights[2].w).xxxx, asfloat(r0.xyzw), asfloat(r1.xyzw));
        r1.xyzw = asuint((fxo_shader_fxo_precise_6525)).xyzw;
        r0.xyzw = asuint((max(asfloat(r0.xyzw), asfloat(r4.xyzw)))).xyzw;
        precise float4 fxo_shader_fxo_precise_6872 = (-asfloat(r1.xyzw)) + asfloat(r2.xyzw);
        r2.xyzw = asuint((fxo_shader_fxo_precise_6872)).xyzw;
        precise float4 fxo_shader_fxo_precise_6999 = (-asfloat(r3.xyzw)) + asfloat(r0.xyzw);
        r4.xyzw = asuint((fxo_shader_fxo_precise_6999)).xyzw;
        precise float4 fxo_shader_fxo_precise_7126 = (-asfloat(r10.xyxx)) + v2.xyxx;
        r5.xy = asuint((fxo_shader_fxo_precise_7126)).xy;
        r5.zw = asuint((saturate(asfloat(r5.xxxy)))).zw;
        r5.zw = asuint((asfloat((asfloat(r5.xxxy) == asfloat(r5.zzzw)) ? 0xffffffffu : 0u))).zw;
        r5.z = (r5.wwww & r5.zzzz).z;
        precise float4 fxo_shader_fxo_precise_7421 = (-float4(g_historyBufferDRRParams.x, g_historyBufferDRRParams.y, g_historyBufferDRRParams.z, g_historyBufferDRRParams.w).zwzz) + float4(1.0f, 1.0f, 0.0f, 0.0f);
        r6.xy = asuint((fxo_shader_fxo_precise_7421)).xy;
        r5.xy = asuint((min(asfloat(r5.xyxx), asfloat(r6.xyxx)))).xy;
        precise float4 fxo_shader_fxo_precise_7731 = asfloat(r5.xyxx) * float4(g_historyBufferDRRParams.x, g_historyBufferDRRParams.y, g_historyBufferDRRParams.z, g_historyBufferDRRParams.w).xyxx;
        r5.xy = asuint((fxo_shader_fxo_precise_7731)).xy;
        r6.xyzw = asuint((tex2Dlod(g_historyBufferSampler, float4(asfloat(r5.xyxx).xy, 0.0f, (0.0f).xxxx.x)).xyzw)).xyzw;
        r5.xyzw = asuint((asuint(asfloat(r5.zzzz)) != 0u ? asfloat(r6.xyzw) : asfloat(r1.xyzw))).xyzw;
        precise float4 fxo_shader_fxo_precise_8175 = asfloat(r5.xyzw) * float4(4.0f, 4.0f, 4.0f, 4.0f);
        r6.xyzw = asuint((fxo_shader_fxo_precise_8175)).xyzw;
        r3.xyzw = asuint((max(asfloat(r3.xyzw), asfloat(r5.xyzw)))).xyzw;
        r0.xyzw = asuint((min(asfloat(r0.xyzw), asfloat(r3.xyzw)))).xyzw;
        precise float4 fxo_shader_fxo_precise_8453 = mad(asfloat(r4.xyzw), float4(4.0f, 4.0f, 4.0f, 4.0f), asfloat(r6.xyzw));
        r3.xyzw = asuint((fxo_shader_fxo_precise_8453)).xyzw;
        precise float4 fxo_shader_fxo_precise_8613 = mad(asfloat(r4.xyzw), float4(16.0f, 16.0f, 16.0f, 16.0f), float4(1.0f, 1.0f, 1.0f, 1.0f));
        r4.xyzw = asuint((fxo_shader_fxo_precise_8613)).xyzw;
        precise float4 fxo_shader_fxo_precise_8787 = float4(1.0f, 1.0f, 1.0f, 1.0f) / asfloat(r4.xyzw);
        r4.xyzw = asuint((fxo_shader_fxo_precise_8787)).xyzw;
        precise float4 fxo_shader_fxo_precise_8925 = asfloat(r10.xyxx) * float4(g_screen.x, g_screen.y, g_screen.z, g_screen.w).xyxx;
        r5.xy = asuint((fxo_shader_fxo_precise_8925)).xy;
        precise float4 fxo_shader_fxo_precise_9089 = mad((-asfloat(r10.xxxy)), float4(g_screen.x, g_screen.y, g_screen.z, g_screen.w).xxxy, v2.xxxy);
        r5.zw = asuint((fxo_shader_fxo_precise_9089)).zw;
        r7.x = asuint((dot(abs(asfloat(r5.xyxx)).xy, float4(2.0f, 2.0f, 0.0f, 0.0f).xy).xxxx)).x;
        r5.x = asuint((dot(asfloat(r5.xyxx).xy, asfloat(r5.xyxx).xy).xxxx)).x;
        r5.x = asuint((sqrt(asfloat(r5.xxxx)))).x;
        r5.y = asuint((min(asfloat(r7.xxxx), (1.0f).xxxx))).y;
        precise float4 fxo_shader_fxo_precise_9544 = mad(asfloat(r5.yyyy), (0.125f).xxxx, (0.125f).xxxx);
        r7.x = asuint((fxo_shader_fxo_precise_9544)).x;
        precise float4 fxo_shader_fxo_precise_9674 = asfloat(r6.xyzw) * asfloat(r7.xxxx);
        r6.xyzw = asuint((fxo_shader_fxo_precise_9674)).xyzw;
        precise float4 fxo_shader_fxo_precise_9798 = asfloat(r5.yyyy) * asfloat(r7.xxxx);
        r7.x = asuint((fxo_shader_fxo_precise_9798)).x;
        precise float4 fxo_shader_fxo_precise_9916 = saturate(mad(asfloat(r5.yyyy), float4(0.5f, 0.5f, 0.5f, 0.5f), asfloat(r4.xyzw)));
        r4.xyzw = asuint((fxo_shader_fxo_precise_9916)).xyzw;
        precise float4 fxo_shader_fxo_precise_10086 = mad(asfloat(r4.xyzw), asfloat(r2.xyzw), asfloat(r1.xyzw));
        r1.xyzw = asuint((fxo_shader_fxo_precise_10086)).xyzw;
        precise float4 fxo_shader_fxo_precise_10234 = (-asfloat(r0.xyzw)) + asfloat(r1.xyzw);
        r1.xyzw = asuint((fxo_shader_fxo_precise_10234)).xyzw;
        precise float4 fxo_shader_fxo_precise_10363 = mad(asfloat(r7.xxxx), (4.0f).xxxx, (1.0f).xxxx);
        r2.x = asuint((fxo_shader_fxo_precise_10363)).x;
        precise float4 fxo_shader_fxo_precise_10495 = asfloat(r2.xxxx) * asfloat(r6.xyzw);
        r2.xyzw = asuint((fxo_shader_fxo_precise_10495)).xyzw;
        precise float4 fxo_shader_fxo_precise_10621 = saturate(asfloat(r2.xyzw) / asfloat(r3.xyzw));
        r2.xyzw = asuint((fxo_shader_fxo_precise_10621)).xyzw;
        r3.xy = asuint((saturate(asfloat(r5.zwzz)))).xy;
        r3.xy = asuint((asfloat((asfloat(r5.zwzz) == asfloat(r3.xyxx)) ? 0xffffffffu : 0u))).xy;
        r3.x = (r3.yyyy & r3.xxxx).x;
        precise float4 fxo_shader_fxo_precise_10937 = (-float4(g_prevDownsampledVelocityBufferDRRParams.x, g_prevDownsampledVelocityBufferDRRParams.y, g_prevDownsampledVelocityBufferDRRParams.z, g_prevDownsampledVelocityBufferDRRParams.w).zzwz) + float4(0.0f, 1.0f, 1.0f, 0.0f);
        r3.yz = asuint((fxo_shader_fxo_precise_10937)).yz;
        r3.yz = asuint((min(asfloat(r3.yyzy), asfloat(r5.zzwz)))).yz;
        precise float4 fxo_shader_fxo_precise_11313 = asfloat(r3.yyzy) * float4(g_prevDownsampledVelocityBufferDRRParams.x, g_prevDownsampledVelocityBufferDRRParams.y, g_prevDownsampledVelocityBufferDRRParams.z, g_prevDownsampledVelocityBufferDRRParams.w).xxyx;
        r3.yz = asuint((fxo_shader_fxo_precise_11313)).yz;
        r4.xyzw = asuint((tex2Dlod(g_prevDownsampledVelocitySampler, float4(asfloat(r3.yzyy).xy, 0.0f, (0.0f).xxxx.x)).xyzw)).xyzw;
        r3.xy = (r3.xxxx & r4.xyxx).xy;
        precise float4 fxo_shader_fxo_precise_11770 = asfloat(r3.xyxx) * float4(g_screen.x, g_screen.y, g_screen.z, g_screen.w).xyxx;
        r3.xy = asuint((fxo_shader_fxo_precise_11770)).xy;
        r3.x = asuint((dot(asfloat(r3.xyxx).xy, asfloat(r3.xyxx).xy).xxxx)).x;
        r3.x = asuint((sqrt(asfloat(r3.xxxx)))).x;
        precise float4 fxo_shader_fxo_precise_12057 = asfloat(r3.xxxx) * (0.5f).xxxx;
        r3.x = asuint((fxo_shader_fxo_precise_12057)).x;
        precise float4 fxo_shader_fxo_precise_12172 = asfloat(r5.xxxx) + asfloat(r5.xxxx);
        r3.y = asuint((fxo_shader_fxo_precise_12172)).y;
        r3.x = asuint((max(asfloat(r3.yyyy), asfloat(r3.xxxx)))).x;
        precise float4 fxo_shader_fxo_precise_12356 = (-asfloat(r3.xxxx)) + asfloat(r5.xxxx);
        r3.y = asuint((fxo_shader_fxo_precise_12356)).y;
        r3.x = asuint((max(asfloat(r3.xxxx), asfloat(r5.xxxx)))).x;
        r3.x = asuint((max(asfloat(r3.xxxx), (1.0f).xxxx))).x;
        precise float4 fxo_shader_fxo_precise_12602 = abs(asfloat(r3.yyyy)) / asfloat(r3.xxxx);
        r3.x = asuint((fxo_shader_fxo_precise_12602)).x;
        precise float4 fxo_shader_fxo_precise_12727 = asfloat(r3.xxxx) * (0.125f).xxxx;
        r3.x = asuint((fxo_shader_fxo_precise_12727)).x;
        r2.xyzw = asuint((max(asfloat(r2.xyzw), asfloat(r3.xxxx)))).xyzw;
        r2.xyzw = asuint((min(asfloat(r2.xyzw), float4(0.1f, 0.1f, 0.1f, 0.1f)))).xyzw;
        precise float4 fxo_shader_fxo_precise_12996 = mad(asfloat(r2.xyzw), asfloat(r1.xyzw), asfloat(r0.xyzw));
        r0.xyzw = asuint((fxo_shader_fxo_precise_12996)).xyzw;
    }
    else if (fxo_selection0 == 1) {
        precise float4 fxo_shader_fxo_precise_44 = asfloat(r0.xyxx) * float4(g_downsampledVelocityBufferDRRParams.x, g_downsampledVelocityBufferDRRParams.y, g_downsampledVelocityBufferDRRParams.z, g_downsampledVelocityBufferDRRParams.w).xyxx;
        r0.xy = asuint((fxo_shader_fxo_precise_44)).xy;
        r0.xyzw = asuint((tex2Dlod(g_downsampledVelocitySampler, float4(asfloat(r0.xyxx).xy, 0.0f, (0.0f).xxxx.x)).xyzw)).xyzw;
        precise float4 fxo_shader_fxo_precise_438 = float4(g_screen.x, g_screen.y, g_screen.z, g_screen.w).xxxy + float4(g_screen.x, g_screen.y, g_screen.z, g_screen.w).xxxy;
        r0.zw = asuint((fxo_shader_fxo_precise_438)).zw;
        precise float4 fxo_shader_fxo_precise_642 = mad((-asfloat(r0.xyxx)), asfloat(r0.zwzz), v2.xyxx);
        r1.xy = asuint((fxo_shader_fxo_precise_642)).xy;
        r1.zw = asuint((saturate(asfloat(r1.xxxy)))).zw;
        r1.zw = asuint((asfloat((asfloat(r1.xxxy) == asfloat(r1.zzzw)) ? 0xffffffffu : 0u))).zw;
        r1.z = (r1.wwww & r1.zzzz).z;
        precise float4 fxo_shader_fxo_precise_956 = (-float4(g_prevDownsampledVelocityBufferDRRParams.x, g_prevDownsampledVelocityBufferDRRParams.y, g_prevDownsampledVelocityBufferDRRParams.z, g_prevDownsampledVelocityBufferDRRParams.w).zwzz) + float4(1.0f, 1.0f, 0.0f, 0.0f);
        r2.xy = asuint((fxo_shader_fxo_precise_956)).xy;
        r1.xy = asuint((min(asfloat(r1.xyxx), asfloat(r2.xyxx)))).xy;
        precise float4 fxo_shader_fxo_precise_1324 = asfloat(r1.xyxx) * float4(g_prevDownsampledVelocityBufferDRRParams.x, g_prevDownsampledVelocityBufferDRRParams.y, g_prevDownsampledVelocityBufferDRRParams.z, g_prevDownsampledVelocityBufferDRRParams.w).xyxx;
        r1.xy = asuint((fxo_shader_fxo_precise_1324)).xy;
        r2.xyzw = asuint((tex2Dlod(g_prevDownsampledVelocitySampler, float4(asfloat(r1.xyxx).xy, 0.0f, (0.0f).xxxx.x)).xyzw)).xyzw;
        r1.xy = (r1.zzzz & r2.xyxx).xy;
        precise float4 fxo_shader_fxo_precise_1778 = asfloat(r0.zwzz) * asfloat(r1.xyxx);
        r1.xy = asuint((fxo_shader_fxo_precise_1778)).xy;
        precise float4 fxo_shader_fxo_precise_1898 = asfloat(r0.zzzw) * asfloat(r0.xxxy);
        r0.zw = asuint((fxo_shader_fxo_precise_1898)).zw;
        precise float4 fxo_shader_fxo_precise_2018 = (-asfloat(r0.xyxx)) + v2.xyxx;
        r0.xy = asuint((fxo_shader_fxo_precise_2018)).xy;
        r1.x = asuint((dot(asfloat(r1.xyxx).xy, asfloat(r1.xyxx).xy).xxxx)).x;
        r1.x = asuint((sqrt(asfloat(r1.xxxx)))).x;
        precise float4 fxo_shader_fxo_precise_2254 = asfloat(r1.xxxx) * (0.5f).xxxx;
        r1.x = asuint((fxo_shader_fxo_precise_2254)).x;
        r1.y = asuint((dot(asfloat(r0.zwzz).xy, asfloat(r0.zwzz).xy).xxxx)).y;
        r0.z = asuint((dot(abs(asfloat(r0.zwzz)).xy, float4(2.0f, 2.0f, 0.0f, 0.0f).xy).xxxx)).z;
        r0.z = asuint((min(asfloat(r0.zzzz), (1.0f).xxxx))).z;
        r0.w = asuint((sqrt(asfloat(r1.yyyy)))).w;
        precise float4 fxo_shader_fxo_precise_2638 = asfloat(r0.wwww) + asfloat(r0.wwww);
        r1.y = asuint((fxo_shader_fxo_precise_2638)).y;
        r1.x = asuint((max(asfloat(r1.yyyy), asfloat(r1.xxxx)))).x;
        r1.y = asuint((max(asfloat(r0.wwww), asfloat(r1.xxxx)))).y;
        precise float4 fxo_shader_fxo_precise_2884 = asfloat(r0.wwww) + (-asfloat(r1.xxxx));
        r0.w = asuint((fxo_shader_fxo_precise_2884)).w;
        r1.x = asuint((max(asfloat(r1.yyyy), (1.0f).xxxx))).x;
        precise float4 fxo_shader_fxo_precise_3064 = abs(asfloat(r0.wwww)) / asfloat(r1.xxxx);
        r0.w = asuint((fxo_shader_fxo_precise_3064)).w;
        precise float4 fxo_shader_fxo_precise_3187 = asfloat(r0.wwww) * (0.125f).xxxx;
        r0.w = asuint((fxo_shader_fxo_precise_3187)).w;
        precise float4 fxo_shader_fxo_precise_3300 = saturate(mad(float4(g_TAAParams.x, g_TAAParams.y, g_TAAParams.z, g_TAAParams.w).zwzz, float4(-0.5f, -0.5f, 0.0f, 0.0f), v2.xyxx));
        r1.xy = asuint((fxo_shader_fxo_precise_3300)).xy;
        precise float4 fxo_shader_fxo_precise_3512 = mad(asfloat(r1.xxxy), float4(g_DRRParams.x, g_DRRParams.y, g_DRRParams.z, g_DRRParams.w).xxxy, float4(g_neighborhoodSampleOffsets[0].x, g_neighborhoodSampleOffsets[0].y, g_neighborhoodSampleOffsets[0].z, g_neighborhoodSampleOffsets[0].w).zzzw);
        r1.zw = asuint((fxo_shader_fxo_precise_3512)).zw;
        r2.xyzw = asuint((tex2Dlod(g_srcBufferSampler, float4(asfloat(r1.zwzz).xy, 0.0f, (0.0f).xxxx.x)).xyzw)).xyzw;
        precise float4 fxo_shader_fxo_precise_3954 = asfloat(r1.xxxy) * float4(g_DRRParams.x, g_DRRParams.y, g_DRRParams.z, g_DRRParams.w).xxxy;
        r1.zw = asuint((fxo_shader_fxo_precise_3954)).zw;
        r3.xyzw = asuint((tex2Dlod(g_srcBufferSampler, float4(asfloat(r1.zwzz).xy, 0.0f, (0.0f).xxxx.x)).xyzw)).xyzw;
        r4.xyzw = asuint((min(asfloat(r2.xyzw), asfloat(r3.xyzw)))).xyzw;
        precise float4 fxo_shader_fxo_precise_4313 = mad(asfloat(r1.xyxy), float4(g_DRRParams.x, g_DRRParams.y, g_DRRParams.z, g_DRRParams.w).xyxy, float4(g_neighborhoodSampleOffsets[1].x, g_neighborhoodSampleOffsets[1].y, g_neighborhoodSampleOffsets[1].z, g_neighborhoodSampleOffsets[1].w).xyzw);
        r5.xyzw = asuint((fxo_shader_fxo_precise_4313)).xyzw;
        r6.xyzw = asuint((tex2Dlod(g_srcBufferSampler, float4(asfloat(r5.xyxx).xy, 0.0f, (0.0f).xxxx.x)).xyzw)).xyzw;
        r5.xyzw = asuint((tex2Dlod(g_srcBufferSampler, float4(asfloat(r5.zwzz).xy, 0.0f, (0.0f).xxxx.x)).xyzw)).xyzw;
        r4.xyzw = asuint((min(asfloat(r4.xyzw), asfloat(r6.xyzw)))).xyzw;
        r4.xyzw = asuint((min(asfloat(r5.xyzw), asfloat(r4.xyzw)))).xyzw;
        precise float4 fxo_shader_fxo_precise_5013 = mad(asfloat(r1.xyxy), float4(g_DRRParams.x, g_DRRParams.y, g_DRRParams.z, g_DRRParams.w).xyxy, float4(g_neighborhoodSampleOffsets[2].x, g_neighborhoodSampleOffsets[2].y, g_neighborhoodSampleOffsets[2].z, g_neighborhoodSampleOffsets[2].w).xyzw);
        r7.xyzw = asuint((fxo_shader_fxo_precise_5013)).xyzw;
        r8.xyzw = asuint((tex2Dlod(g_srcBufferSampler, float4(asfloat(r7.xyxx).xy, 0.0f, (0.0f).xxxx.x)).xyzw)).xyzw;
        r7.xyzw = asuint((tex2Dlod(g_srcBufferSampler, float4(asfloat(r7.zwzz).xy, 0.0f, (0.0f).xxxx.x)).xyzw)).xyzw;
        r4.xyzw = asuint((min(asfloat(r4.xyzw), asfloat(r8.xyzw)))).xyzw;
        r4.xyzw = asuint((min(asfloat(r7.xyzw), asfloat(r4.xyzw)))).xyzw;
        precise float4 fxo_shader_fxo_precise_5713 = mad(asfloat(r1.xyxy), float4(g_DRRParams.x, g_DRRParams.y, g_DRRParams.z, g_DRRParams.w).xyxy, float4(g_neighborhoodSampleOffsets[3].x, g_neighborhoodSampleOffsets[3].y, g_neighborhoodSampleOffsets[3].z, g_neighborhoodSampleOffsets[3].w).xyzw);
        r9.xyzw = asuint((fxo_shader_fxo_precise_5713)).xyzw;
        precise float4 fxo_shader_fxo_precise_6045 = mad(asfloat(r1.xyxx), float4(g_DRRParams.x, g_DRRParams.y, g_DRRParams.z, g_DRRParams.w).xyxx, float4(g_neighborhoodSampleOffsets[4].x, g_neighborhoodSampleOffsets[4].y, g_neighborhoodSampleOffsets[4].z, g_neighborhoodSampleOffsets[4].w).xyxx);
        r1.xy = asuint((fxo_shader_fxo_precise_6045)).xy;
        r1.xyzw = asuint((tex2Dlod(g_srcBufferSampler, float4(asfloat(r1.xyxx).xy, 0.0f, (0.0f).xxxx.x)).xyzw)).xyzw;
        r10.xyzw = asuint((tex2Dlod(g_srcBufferSampler, float4(asfloat(r9.xyxx).xy, 0.0f, (0.0f).xxxx.x)).xyzw)).xyzw;
        r9.xyzw = asuint((tex2Dlod(g_srcBufferSampler, float4(asfloat(r9.zwzz).xy, 0.0f, (0.0f).xxxx.x)).xyzw)).xyzw;
        r4.xyzw = asuint((min(asfloat(r4.xyzw), asfloat(r10.xyzw)))).xyzw;
        r4.xyzw = asuint((min(asfloat(r9.xyzw), asfloat(r4.xyzw)))).xyzw;
        r4.xyzw = asuint((min(asfloat(r1.xyzw), asfloat(r4.xyzw)))).xyzw;
        r11.xyzw = asuint((max(asfloat(r2.xyzw), asfloat(r3.xyzw)))).xyzw;
        precise float4 fxo_shader_fxo_precise_6998 = asfloat(r2.xyzw) * float4(g_neighborhoodSampleWeights[0].x, g_neighborhoodSampleWeights[0].y, g_neighborhoodSampleWeights[0].z, g_neighborhoodSampleWeights[0].w).yyyy;
        r2.xyzw = asuint((fxo_shader_fxo_precise_6998)).xyzw;
        precise float4 fxo_shader_fxo_precise_7253 = mad(float4(g_neighborhoodSampleWeights[0].x, g_neighborhoodSampleWeights[0].y, g_neighborhoodSampleWeights[0].z, g_neighborhoodSampleWeights[0].w).xxxx, asfloat(r3.xyzw), asfloat(r2.xyzw));
        r2.xyzw = asuint((fxo_shader_fxo_precise_7253)).xyzw;
        precise float4 fxo_shader_fxo_precise_7530 = mad(float4(g_neighborhoodSampleWeights[0].x, g_neighborhoodSampleWeights[0].y, g_neighborhoodSampleWeights[0].z, g_neighborhoodSampleWeights[0].w).zzzz, asfloat(r6.xyzw), asfloat(r2.xyzw));
        r2.xyzw = asuint((fxo_shader_fxo_precise_7530)).xyzw;
        r6.xyzw = asuint((max(asfloat(r6.xyzw), asfloat(r11.xyzw)))).xyzw;
        r6.xyzw = asuint((max(asfloat(r5.xyzw), asfloat(r6.xyzw)))).xyzw;
        precise float4 fxo_shader_fxo_precise_7948 = mad(float4(g_neighborhoodSampleWeights[0].x, g_neighborhoodSampleWeights[0].y, g_neighborhoodSampleWeights[0].z, g_neighborhoodSampleWeights[0].w).wwww, asfloat(r5.xyzw), asfloat(r2.xyzw));
        r2.xyzw = asuint((fxo_shader_fxo_precise_7948)).xyzw;
        precise float4 fxo_shader_fxo_precise_8225 = mad(float4(g_neighborhoodSampleWeights[1].x, g_neighborhoodSampleWeights[1].y, g_neighborhoodSampleWeights[1].z, g_neighborhoodSampleWeights[1].w).xxxx, asfloat(r8.xyzw), asfloat(r2.xyzw));
        r2.xyzw = asuint((fxo_shader_fxo_precise_8225)).xyzw;
        r5.xyzw = asuint((max(asfloat(r8.xyzw), asfloat(r6.xyzw)))).xyzw;
        r5.xyzw = asuint((max(asfloat(r7.xyzw), asfloat(r5.xyzw)))).xyzw;
        precise float4 fxo_shader_fxo_precise_8642 = mad(float4(g_neighborhoodSampleWeights[1].x, g_neighborhoodSampleWeights[1].y, g_neighborhoodSampleWeights[1].z, g_neighborhoodSampleWeights[1].w).yyyy, asfloat(r7.xyzw), asfloat(r2.xyzw));
        r2.xyzw = asuint((fxo_shader_fxo_precise_8642)).xyzw;
        precise float4 fxo_shader_fxo_precise_8919 = mad(float4(g_neighborhoodSampleWeights[1].x, g_neighborhoodSampleWeights[1].y, g_neighborhoodSampleWeights[1].z, g_neighborhoodSampleWeights[1].w).zzzz, asfloat(r10.xyzw), asfloat(r2.xyzw));
        r2.xyzw = asuint((fxo_shader_fxo_precise_8919)).xyzw;
        r5.xyzw = asuint((max(asfloat(r10.xyzw), asfloat(r5.xyzw)))).xyzw;
        r5.xyzw = asuint((max(asfloat(r9.xyzw), asfloat(r5.xyzw)))).xyzw;
        precise float4 fxo_shader_fxo_precise_9338 = mad(float4(g_neighborhoodSampleWeights[1].x, g_neighborhoodSampleWeights[1].y, g_neighborhoodSampleWeights[1].z, g_neighborhoodSampleWeights[1].w).wwww, asfloat(r9.xyzw), asfloat(r2.xyzw));
        r2.xyzw = asuint((fxo_shader_fxo_precise_9338)).xyzw;
        precise float4 fxo_shader_fxo_precise_9615 = mad(float4(g_neighborhoodSampleWeights[2].x, g_neighborhoodSampleWeights[2].y, g_neighborhoodSampleWeights[2].z, g_neighborhoodSampleWeights[2].w).xxxx, asfloat(r1.xyzw), asfloat(r2.xyzw));
        r2.xyzw = asuint((fxo_shader_fxo_precise_9615)).xyzw;
        r1.xyzw = asuint((max(asfloat(r1.xyzw), asfloat(r5.xyzw)))).xyzw;
        precise float4 fxo_shader_fxo_precise_9962 = (-asfloat(r2.xyzw)) + asfloat(r3.xyzw);
        r3.xyzw = asuint((fxo_shader_fxo_precise_9962)).xyzw;
        precise float4 fxo_shader_fxo_precise_10089 = (-asfloat(r4.xyzw)) + asfloat(r1.xyzw);
        r5.xyzw = asuint((fxo_shader_fxo_precise_10089)).xyzw;
        r6.xy = asuint((saturate(asfloat(r0.xyxx)))).xy;
        r6.xy = asuint((asfloat((asfloat(r0.xyxx) == asfloat(r6.xyxx)) ? 0xffffffffu : 0u))).xy;
        r6.x = (r6.yyyy & r6.xxxx).x;
        precise float4 fxo_shader_fxo_precise_10398 = (-float4(g_historyBufferDRRParams.x, g_historyBufferDRRParams.y, g_historyBufferDRRParams.z, g_historyBufferDRRParams.w).zzwz) + float4(0.0f, 1.0f, 1.0f, 0.0f);
        r6.yz = asuint((fxo_shader_fxo_precise_10398)).yz;
        r0.xy = asuint((min(asfloat(r0.xyxx), asfloat(r6.yzyy)))).xy;
        precise float4 fxo_shader_fxo_precise_10710 = asfloat(r0.xyxx) * float4(g_historyBufferDRRParams.x, g_historyBufferDRRParams.y, g_historyBufferDRRParams.z, g_historyBufferDRRParams.w).xyxx;
        r0.xy = asuint((fxo_shader_fxo_precise_10710)).xy;
        r7.xyzw = asuint((tex2Dlod(g_historyBufferSampler, float4(asfloat(r0.xyxx).xy, 0.0f, (0.0f).xxxx.x)).xyzw)).xyzw;
        r6.xyzw = asuint((asuint(asfloat(r6.xxxx)) != 0u ? asfloat(r7.xyzw) : asfloat(r2.xyzw))).xyzw;
        precise float4 fxo_shader_fxo_precise_11156 = asfloat(r6.xyzw) * float4(4.0f, 4.0f, 4.0f, 4.0f);
        r7.xyzw = asuint((fxo_shader_fxo_precise_11156)).xyzw;
        r4.xyzw = asuint((max(asfloat(r4.xyzw), asfloat(r6.xyzw)))).xyzw;
        r1.xyzw = asuint((min(asfloat(r1.xyzw), asfloat(r4.xyzw)))).xyzw;
        precise float4 fxo_shader_fxo_precise_11436 = mad(asfloat(r5.xyzw), float4(4.0f, 4.0f, 4.0f, 4.0f), asfloat(r7.xyzw));
        r4.xyzw = asuint((fxo_shader_fxo_precise_11436)).xyzw;
        precise float4 fxo_shader_fxo_precise_11598 = mad(asfloat(r5.xyzw), float4(16.0f, 16.0f, 16.0f, 16.0f), float4(1.0f, 1.0f, 1.0f, 1.0f));
        r5.xyzw = asuint((fxo_shader_fxo_precise_11598)).xyzw;
        precise float4 fxo_shader_fxo_precise_11774 = float4(1.0f, 1.0f, 1.0f, 1.0f) / asfloat(r5.xyzw);
        r5.xyzw = asuint((fxo_shader_fxo_precise_11774)).xyzw;
        precise float4 fxo_shader_fxo_precise_11914 = saturate(mad(asfloat(r0.zzzz), float4(0.5f, 0.5f, 0.5f, 0.5f), asfloat(r5.xyzw)));
        r5.xyzw = asuint((fxo_shader_fxo_precise_11914)).xyzw;
        precise float4 fxo_shader_fxo_precise_12086 = mad(asfloat(r5.xyzw), asfloat(r3.xyzw), asfloat(r2.xyzw));
        r2.xyzw = asuint((fxo_shader_fxo_precise_12086)).xyzw;
        precise float4 fxo_shader_fxo_precise_12234 = (-asfloat(r1.xyzw)) + asfloat(r2.xyzw);
        r2.xyzw = asuint((fxo_shader_fxo_precise_12234)).xyzw;
        precise float4 fxo_shader_fxo_precise_12363 = mad(asfloat(r0.zzzz), (0.125f).xxxx, (0.125f).xxxx);
        r0.x = asuint((fxo_shader_fxo_precise_12363)).x;
        precise float4 fxo_shader_fxo_precise_12495 = asfloat(r0.zzzz) * asfloat(r0.xxxx);
        r0.y = asuint((fxo_shader_fxo_precise_12495)).y;
        precise float4 fxo_shader_fxo_precise_12615 = asfloat(r0.xxxx) * asfloat(r7.xyzw);
        r3.xyzw = asuint((fxo_shader_fxo_precise_12615)).xyzw;
        precise float4 fxo_shader_fxo_precise_12741 = mad(asfloat(r0.yyyy), (4.0f).xxxx, (1.0f).xxxx);
        r0.x = asuint((fxo_shader_fxo_precise_12741)).x;
        precise float4 fxo_shader_fxo_precise_12873 = asfloat(r0.xxxx) * asfloat(r3.xyzw);
        r3.xyzw = asuint((fxo_shader_fxo_precise_12873)).xyzw;
        precise float4 fxo_shader_fxo_precise_12999 = saturate(asfloat(r3.xyzw) / asfloat(r4.xyzw));
        r3.xyzw = asuint((fxo_shader_fxo_precise_12999)).xyzw;
        r0.xyzw = asuint((max(asfloat(r0.wwww), asfloat(r3.xyzw)))).xyzw;
        r0.xyzw = asuint((min(asfloat(r0.xyzw), float4(0.1f, 0.1f, 0.1f, 0.1f)))).xyzw;
        precise float4 fxo_shader_fxo_precise_13289 = mad(asfloat(r0.xyzw), asfloat(r2.xyzw), asfloat(r1.xyzw));
        r0.xyzw = asuint((fxo_shader_fxo_precise_13289)).xyzw;
    }
    else {
        precise float4 fxo_shader_fxo_precise_44 = asfloat(r0.xyxx) * float4(g_downsampledVelocityBufferDRRParams.x, g_downsampledVelocityBufferDRRParams.y, g_downsampledVelocityBufferDRRParams.z, g_downsampledVelocityBufferDRRParams.w).xyxx;
        r0.xy = asuint((fxo_shader_fxo_precise_44)).xy;
        r0.xyzw = asuint((tex2Dlod(g_downsampledVelocitySampler, float4(asfloat(r0.xyxx).xy, 0.0f, (0.0f).xxxx.x)).xyzw)).xyzw;
        precise float4 fxo_shader_fxo_precise_438 = float4(g_screen.x, g_screen.y, g_screen.z, g_screen.w).xxxy * float4(0.0f, 0.0f, 4.0f, 4.0f);
        r0.zw = asuint((fxo_shader_fxo_precise_438)).zw;
        precise float4 fxo_shader_fxo_precise_609 = mad((-asfloat(r0.xyxx)), asfloat(r0.zwzz), v2.xyxx);
        r1.xy = asuint((fxo_shader_fxo_precise_609)).xy;
        r1.zw = asuint((saturate(asfloat(r1.xxxy)))).zw;
        r1.zw = asuint((asfloat((asfloat(r1.xxxy) == asfloat(r1.zzzw)) ? 0xffffffffu : 0u))).zw;
        r1.z = (r1.wwww & r1.zzzz).z;
        precise float4 fxo_shader_fxo_precise_923 = (-float4(g_prevDownsampledVelocityBufferDRRParams.x, g_prevDownsampledVelocityBufferDRRParams.y, g_prevDownsampledVelocityBufferDRRParams.z, g_prevDownsampledVelocityBufferDRRParams.w).zwzz) + float4(1.0f, 1.0f, 0.0f, 0.0f);
        r2.xy = asuint((fxo_shader_fxo_precise_923)).xy;
        r1.xy = asuint((min(asfloat(r1.xyxx), asfloat(r2.xyxx)))).xy;
        precise float4 fxo_shader_fxo_precise_1291 = asfloat(r1.xyxx) * float4(g_prevDownsampledVelocityBufferDRRParams.x, g_prevDownsampledVelocityBufferDRRParams.y, g_prevDownsampledVelocityBufferDRRParams.z, g_prevDownsampledVelocityBufferDRRParams.w).xyxx;
        r1.xy = asuint((fxo_shader_fxo_precise_1291)).xy;
        r2.xyzw = asuint((tex2Dlod(g_prevDownsampledVelocitySampler, float4(asfloat(r1.xyxx).xy, 0.0f, (0.0f).xxxx.x)).xyzw)).xyzw;
        r1.xy = (r1.zzzz & r2.xyxx).xy;
        precise float4 fxo_shader_fxo_precise_1745 = asfloat(r0.zwzz) * asfloat(r1.xyxx);
        r1.xy = asuint((fxo_shader_fxo_precise_1745)).xy;
        precise float4 fxo_shader_fxo_precise_1865 = asfloat(r0.zzzw) * asfloat(r0.xxxy);
        r0.zw = asuint((fxo_shader_fxo_precise_1865)).zw;
        precise float4 fxo_shader_fxo_precise_1985 = (-asfloat(r0.xyxx)) + v2.xyxx;
        r0.xy = asuint((fxo_shader_fxo_precise_1985)).xy;
        r1.x = asuint((dot(asfloat(r1.xyxx).xy, asfloat(r1.xyxx).xy).xxxx)).x;
        r1.x = asuint((sqrt(asfloat(r1.xxxx)))).x;
        precise float4 fxo_shader_fxo_precise_2221 = asfloat(r1.xxxx) * (0.5f).xxxx;
        r1.x = asuint((fxo_shader_fxo_precise_2221)).x;
        r1.y = asuint((dot(asfloat(r0.zwzz).xy, asfloat(r0.zwzz).xy).xxxx)).y;
        r0.z = asuint((dot(abs(asfloat(r0.zwzz)).xy, float4(2.0f, 2.0f, 0.0f, 0.0f).xy).xxxx)).z;
        r0.z = asuint((min(asfloat(r0.zzzz), (1.0f).xxxx))).z;
        r0.w = asuint((sqrt(asfloat(r1.yyyy)))).w;
        precise float4 fxo_shader_fxo_precise_2609 = asfloat(r0.wwww) + asfloat(r0.wwww);
        r1.y = asuint((fxo_shader_fxo_precise_2609)).y;
        r1.x = asuint((max(asfloat(r1.yyyy), asfloat(r1.xxxx)))).x;
        r1.y = asuint((max(asfloat(r0.wwww), asfloat(r1.xxxx)))).y;
        precise float4 fxo_shader_fxo_precise_2855 = asfloat(r0.wwww) + (-asfloat(r1.xxxx));
        r0.w = asuint((fxo_shader_fxo_precise_2855)).w;
        r1.x = asuint((max(asfloat(r1.yyyy), (1.0f).xxxx))).x;
        precise float4 fxo_shader_fxo_precise_3035 = abs(asfloat(r0.wwww)) / asfloat(r1.xxxx);
        r0.w = asuint((fxo_shader_fxo_precise_3035)).w;
        precise float4 fxo_shader_fxo_precise_3158 = asfloat(r0.wwww) * (0.125f).xxxx;
        r0.w = asuint((fxo_shader_fxo_precise_3158)).w;
        precise float4 fxo_shader_fxo_precise_3271 = saturate(mad(float4(g_TAAParams.x, g_TAAParams.y, g_TAAParams.z, g_TAAParams.w).zwzz, float4(-1.5f, -1.5f, 0.0f, 0.0f), v2.xyxx));
        r1.xy = asuint((fxo_shader_fxo_precise_3271)).xy;
        precise float4 fxo_shader_fxo_precise_3483 = mad(asfloat(r1.xxxy), float4(g_DRRParams.x, g_DRRParams.y, g_DRRParams.z, g_DRRParams.w).xxxy, float4(g_neighborhoodSampleOffsets[0].x, g_neighborhoodSampleOffsets[0].y, g_neighborhoodSampleOffsets[0].z, g_neighborhoodSampleOffsets[0].w).zzzw);
        r1.zw = asuint((fxo_shader_fxo_precise_3483)).zw;
        r2.xyzw = asuint((tex2Dlod(g_srcBufferSampler, float4(asfloat(r1.zwzz).xy, 0.0f, (0.0f).xxxx.x)).xyzw)).xyzw;
        precise float4 fxo_shader_fxo_precise_3925 = asfloat(r1.xxxy) * float4(g_DRRParams.x, g_DRRParams.y, g_DRRParams.z, g_DRRParams.w).xxxy;
        r1.zw = asuint((fxo_shader_fxo_precise_3925)).zw;
        r3.xyzw = asuint((tex2Dlod(g_srcBufferSampler, float4(asfloat(r1.zwzz).xy, 0.0f, (0.0f).xxxx.x)).xyzw)).xyzw;
        r4.xyzw = asuint((min(asfloat(r2.xyzw), asfloat(r3.xyzw)))).xyzw;
        precise float4 fxo_shader_fxo_precise_4284 = mad(asfloat(r1.xyxy), float4(g_DRRParams.x, g_DRRParams.y, g_DRRParams.z, g_DRRParams.w).xyxy, float4(g_neighborhoodSampleOffsets[1].x, g_neighborhoodSampleOffsets[1].y, g_neighborhoodSampleOffsets[1].z, g_neighborhoodSampleOffsets[1].w).xyzw);
        r5.xyzw = asuint((fxo_shader_fxo_precise_4284)).xyzw;
        r6.xyzw = asuint((tex2Dlod(g_srcBufferSampler, float4(asfloat(r5.xyxx).xy, 0.0f, (0.0f).xxxx.x)).xyzw)).xyzw;
        r5.xyzw = asuint((tex2Dlod(g_srcBufferSampler, float4(asfloat(r5.zwzz).xy, 0.0f, (0.0f).xxxx.x)).xyzw)).xyzw;
        r4.xyzw = asuint((min(asfloat(r4.xyzw), asfloat(r6.xyzw)))).xyzw;
        r4.xyzw = asuint((min(asfloat(r5.xyzw), asfloat(r4.xyzw)))).xyzw;
        precise float4 fxo_shader_fxo_precise_4984 = mad(asfloat(r1.xyxy), float4(g_DRRParams.x, g_DRRParams.y, g_DRRParams.z, g_DRRParams.w).xyxy, float4(g_neighborhoodSampleOffsets[2].x, g_neighborhoodSampleOffsets[2].y, g_neighborhoodSampleOffsets[2].z, g_neighborhoodSampleOffsets[2].w).xyzw);
        r7.xyzw = asuint((fxo_shader_fxo_precise_4984)).xyzw;
        r8.xyzw = asuint((tex2Dlod(g_srcBufferSampler, float4(asfloat(r7.xyxx).xy, 0.0f, (0.0f).xxxx.x)).xyzw)).xyzw;
        r7.xyzw = asuint((tex2Dlod(g_srcBufferSampler, float4(asfloat(r7.zwzz).xy, 0.0f, (0.0f).xxxx.x)).xyzw)).xyzw;
        r4.xyzw = asuint((min(asfloat(r4.xyzw), asfloat(r8.xyzw)))).xyzw;
        r4.xyzw = asuint((min(asfloat(r7.xyzw), asfloat(r4.xyzw)))).xyzw;
        precise float4 fxo_shader_fxo_precise_5684 = mad(asfloat(r1.xyxy), float4(g_DRRParams.x, g_DRRParams.y, g_DRRParams.z, g_DRRParams.w).xyxy, float4(g_neighborhoodSampleOffsets[3].x, g_neighborhoodSampleOffsets[3].y, g_neighborhoodSampleOffsets[3].z, g_neighborhoodSampleOffsets[3].w).xyzw);
        r9.xyzw = asuint((fxo_shader_fxo_precise_5684)).xyzw;
        precise float4 fxo_shader_fxo_precise_6016 = mad(asfloat(r1.xyxx), float4(g_DRRParams.x, g_DRRParams.y, g_DRRParams.z, g_DRRParams.w).xyxx, float4(g_neighborhoodSampleOffsets[4].x, g_neighborhoodSampleOffsets[4].y, g_neighborhoodSampleOffsets[4].z, g_neighborhoodSampleOffsets[4].w).xyxx);
        r1.xy = asuint((fxo_shader_fxo_precise_6016)).xy;
        r1.xyzw = asuint((tex2Dlod(g_srcBufferSampler, float4(asfloat(r1.xyxx).xy, 0.0f, (0.0f).xxxx.x)).xyzw)).xyzw;
        r10.xyzw = asuint((tex2Dlod(g_srcBufferSampler, float4(asfloat(r9.xyxx).xy, 0.0f, (0.0f).xxxx.x)).xyzw)).xyzw;
        r9.xyzw = asuint((tex2Dlod(g_srcBufferSampler, float4(asfloat(r9.zwzz).xy, 0.0f, (0.0f).xxxx.x)).xyzw)).xyzw;
        r4.xyzw = asuint((min(asfloat(r4.xyzw), asfloat(r10.xyzw)))).xyzw;
        r4.xyzw = asuint((min(asfloat(r9.xyzw), asfloat(r4.xyzw)))).xyzw;
        r4.xyzw = asuint((min(asfloat(r1.xyzw), asfloat(r4.xyzw)))).xyzw;
        r11.xyzw = asuint((max(asfloat(r2.xyzw), asfloat(r3.xyzw)))).xyzw;
        precise float4 fxo_shader_fxo_precise_6969 = asfloat(r2.xyzw) * float4(g_neighborhoodSampleWeights[0].x, g_neighborhoodSampleWeights[0].y, g_neighborhoodSampleWeights[0].z, g_neighborhoodSampleWeights[0].w).yyyy;
        r2.xyzw = asuint((fxo_shader_fxo_precise_6969)).xyzw;
        precise float4 fxo_shader_fxo_precise_7224 = mad(float4(g_neighborhoodSampleWeights[0].x, g_neighborhoodSampleWeights[0].y, g_neighborhoodSampleWeights[0].z, g_neighborhoodSampleWeights[0].w).xxxx, asfloat(r3.xyzw), asfloat(r2.xyzw));
        r2.xyzw = asuint((fxo_shader_fxo_precise_7224)).xyzw;
        precise float4 fxo_shader_fxo_precise_7501 = mad(float4(g_neighborhoodSampleWeights[0].x, g_neighborhoodSampleWeights[0].y, g_neighborhoodSampleWeights[0].z, g_neighborhoodSampleWeights[0].w).zzzz, asfloat(r6.xyzw), asfloat(r2.xyzw));
        r2.xyzw = asuint((fxo_shader_fxo_precise_7501)).xyzw;
        r6.xyzw = asuint((max(asfloat(r6.xyzw), asfloat(r11.xyzw)))).xyzw;
        r6.xyzw = asuint((max(asfloat(r5.xyzw), asfloat(r6.xyzw)))).xyzw;
        precise float4 fxo_shader_fxo_precise_7919 = mad(float4(g_neighborhoodSampleWeights[0].x, g_neighborhoodSampleWeights[0].y, g_neighborhoodSampleWeights[0].z, g_neighborhoodSampleWeights[0].w).wwww, asfloat(r5.xyzw), asfloat(r2.xyzw));
        r2.xyzw = asuint((fxo_shader_fxo_precise_7919)).xyzw;
        precise float4 fxo_shader_fxo_precise_8196 = mad(float4(g_neighborhoodSampleWeights[1].x, g_neighborhoodSampleWeights[1].y, g_neighborhoodSampleWeights[1].z, g_neighborhoodSampleWeights[1].w).xxxx, asfloat(r8.xyzw), asfloat(r2.xyzw));
        r2.xyzw = asuint((fxo_shader_fxo_precise_8196)).xyzw;
        r5.xyzw = asuint((max(asfloat(r8.xyzw), asfloat(r6.xyzw)))).xyzw;
        r5.xyzw = asuint((max(asfloat(r7.xyzw), asfloat(r5.xyzw)))).xyzw;
        precise float4 fxo_shader_fxo_precise_8613 = mad(float4(g_neighborhoodSampleWeights[1].x, g_neighborhoodSampleWeights[1].y, g_neighborhoodSampleWeights[1].z, g_neighborhoodSampleWeights[1].w).yyyy, asfloat(r7.xyzw), asfloat(r2.xyzw));
        r2.xyzw = asuint((fxo_shader_fxo_precise_8613)).xyzw;
        precise float4 fxo_shader_fxo_precise_8890 = mad(float4(g_neighborhoodSampleWeights[1].x, g_neighborhoodSampleWeights[1].y, g_neighborhoodSampleWeights[1].z, g_neighborhoodSampleWeights[1].w).zzzz, asfloat(r10.xyzw), asfloat(r2.xyzw));
        r2.xyzw = asuint((fxo_shader_fxo_precise_8890)).xyzw;
        r5.xyzw = asuint((max(asfloat(r10.xyzw), asfloat(r5.xyzw)))).xyzw;
        r5.xyzw = asuint((max(asfloat(r9.xyzw), asfloat(r5.xyzw)))).xyzw;
        precise float4 fxo_shader_fxo_precise_9309 = mad(float4(g_neighborhoodSampleWeights[1].x, g_neighborhoodSampleWeights[1].y, g_neighborhoodSampleWeights[1].z, g_neighborhoodSampleWeights[1].w).wwww, asfloat(r9.xyzw), asfloat(r2.xyzw));
        r2.xyzw = asuint((fxo_shader_fxo_precise_9309)).xyzw;
        precise float4 fxo_shader_fxo_precise_9586 = mad(float4(g_neighborhoodSampleWeights[2].x, g_neighborhoodSampleWeights[2].y, g_neighborhoodSampleWeights[2].z, g_neighborhoodSampleWeights[2].w).xxxx, asfloat(r1.xyzw), asfloat(r2.xyzw));
        r2.xyzw = asuint((fxo_shader_fxo_precise_9586)).xyzw;
        r1.xyzw = asuint((max(asfloat(r1.xyzw), asfloat(r5.xyzw)))).xyzw;
        precise float4 fxo_shader_fxo_precise_9933 = (-asfloat(r2.xyzw)) + asfloat(r3.xyzw);
        r3.xyzw = asuint((fxo_shader_fxo_precise_9933)).xyzw;
        precise float4 fxo_shader_fxo_precise_10060 = (-asfloat(r4.xyzw)) + asfloat(r1.xyzw);
        r5.xyzw = asuint((fxo_shader_fxo_precise_10060)).xyzw;
        r6.xy = asuint((saturate(asfloat(r0.xyxx)))).xy;
        r6.xy = asuint((asfloat((asfloat(r0.xyxx) == asfloat(r6.xyxx)) ? 0xffffffffu : 0u))).xy;
        r6.x = (r6.yyyy & r6.xxxx).x;
        precise float4 fxo_shader_fxo_precise_10369 = (-float4(g_historyBufferDRRParams.x, g_historyBufferDRRParams.y, g_historyBufferDRRParams.z, g_historyBufferDRRParams.w).zzwz) + float4(0.0f, 1.0f, 1.0f, 0.0f);
        r6.yz = asuint((fxo_shader_fxo_precise_10369)).yz;
        r0.xy = asuint((min(asfloat(r0.xyxx), asfloat(r6.yzyy)))).xy;
        precise float4 fxo_shader_fxo_precise_10681 = asfloat(r0.xyxx) * float4(g_historyBufferDRRParams.x, g_historyBufferDRRParams.y, g_historyBufferDRRParams.z, g_historyBufferDRRParams.w).xyxx;
        r0.xy = asuint((fxo_shader_fxo_precise_10681)).xy;
        r7.xyzw = asuint((tex2Dlod(g_historyBufferSampler, float4(asfloat(r0.xyxx).xy, 0.0f, (0.0f).xxxx.x)).xyzw)).xyzw;
        r6.xyzw = asuint((asuint(asfloat(r6.xxxx)) != 0u ? asfloat(r7.xyzw) : asfloat(r2.xyzw))).xyzw;
        precise float4 fxo_shader_fxo_precise_11127 = asfloat(r6.xyzw) * float4(4.0f, 4.0f, 4.0f, 4.0f);
        r7.xyzw = asuint((fxo_shader_fxo_precise_11127)).xyzw;
        r4.xyzw = asuint((max(asfloat(r4.xyzw), asfloat(r6.xyzw)))).xyzw;
        r1.xyzw = asuint((min(asfloat(r1.xyzw), asfloat(r4.xyzw)))).xyzw;
        precise float4 fxo_shader_fxo_precise_11407 = mad(asfloat(r5.xyzw), float4(4.0f, 4.0f, 4.0f, 4.0f), asfloat(r7.xyzw));
        r4.xyzw = asuint((fxo_shader_fxo_precise_11407)).xyzw;
        precise float4 fxo_shader_fxo_precise_11569 = mad(asfloat(r5.xyzw), float4(16.0f, 16.0f, 16.0f, 16.0f), float4(1.0f, 1.0f, 1.0f, 1.0f));
        r5.xyzw = asuint((fxo_shader_fxo_precise_11569)).xyzw;
        precise float4 fxo_shader_fxo_precise_11745 = float4(1.0f, 1.0f, 1.0f, 1.0f) / asfloat(r5.xyzw);
        r5.xyzw = asuint((fxo_shader_fxo_precise_11745)).xyzw;
        precise float4 fxo_shader_fxo_precise_11885 = saturate(mad(asfloat(r0.zzzz), float4(0.5f, 0.5f, 0.5f, 0.5f), asfloat(r5.xyzw)));
        r5.xyzw = asuint((fxo_shader_fxo_precise_11885)).xyzw;
        precise float4 fxo_shader_fxo_precise_12057 = mad(asfloat(r5.xyzw), asfloat(r3.xyzw), asfloat(r2.xyzw));
        r2.xyzw = asuint((fxo_shader_fxo_precise_12057)).xyzw;
        precise float4 fxo_shader_fxo_precise_12205 = (-asfloat(r1.xyzw)) + asfloat(r2.xyzw);
        r2.xyzw = asuint((fxo_shader_fxo_precise_12205)).xyzw;
        precise float4 fxo_shader_fxo_precise_12334 = mad(asfloat(r0.zzzz), (0.125f).xxxx, (0.125f).xxxx);
        r0.x = asuint((fxo_shader_fxo_precise_12334)).x;
        precise float4 fxo_shader_fxo_precise_12466 = asfloat(r0.zzzz) * asfloat(r0.xxxx);
        r0.y = asuint((fxo_shader_fxo_precise_12466)).y;
        precise float4 fxo_shader_fxo_precise_12586 = asfloat(r0.xxxx) * asfloat(r7.xyzw);
        r3.xyzw = asuint((fxo_shader_fxo_precise_12586)).xyzw;
        precise float4 fxo_shader_fxo_precise_12712 = mad(asfloat(r0.yyyy), (4.0f).xxxx, (1.0f).xxxx);
        r0.x = asuint((fxo_shader_fxo_precise_12712)).x;
        precise float4 fxo_shader_fxo_precise_12844 = asfloat(r0.xxxx) * asfloat(r3.xyzw);
        r3.xyzw = asuint((fxo_shader_fxo_precise_12844)).xyzw;
        precise float4 fxo_shader_fxo_precise_12970 = saturate(asfloat(r3.xyzw) / asfloat(r4.xyzw));
        r3.xyzw = asuint((fxo_shader_fxo_precise_12970)).xyzw;
        r0.xyzw = asuint((max(asfloat(r0.wwww), asfloat(r3.xyzw)))).xyzw;
        r0.xyzw = asuint((min(asfloat(r0.xyzw), float4(0.1f, 0.1f, 0.1f, 0.1f)))).xyzw;
        precise float4 fxo_shader_fxo_precise_13260 = mad(asfloat(r0.xyzw), asfloat(r2.xyzw), asfloat(r1.xyzw));
        r0.xyzw = asuint((fxo_shader_fxo_precise_13260)).xyzw;
    }
    r0.xyzw = asuint((min((-asfloat(r0.xyzw)), float4(0.0f, 0.0f, 0.0f, 0.0f)))).xyzw;
    o0.xyzw = ((-asfloat(r0.xyzw))).xyzw;
    output.sv_target0 = o0.xyzw;
    return output;
}

PS_OUTPUT fxo_entry6(VS_OUTPUT input)
{
    PS_OUTPUT output;
    float4 v0 = 0;
    float4 v1 = 0;
    float4 v2 = 0;
    float4 o0 = 0;
    uint4 r0 = 0u;

    v0.xyzw = input.sv_position0;
    v1.xyz = input.texcoord0;
    v2.xy = input.texcoord1;

    r0.xy = asuint((saturate(v2.xyxx))).xy;
    precise float4 fxo_shader_fxo_precise_44 = asfloat(r0.xyxx) * float4(g_DRRParams.x, g_DRRParams.y, g_DRRParams.z, g_DRRParams.w).xyxx;
    r0.xy = asuint((fxo_shader_fxo_precise_44)).xy;
    r0.xyzw = asuint((tex2Dlod(g_srcBufferSampler, float4(asfloat(r0.xyxx).xy, 0.0f, (0.0f).xxxx.x)).xyzw)).xyzw;
    o0.xyz = (asfloat(r0.xyzx)).xyz;
    o0.w = (float4(g_accAlpha, 0.0f, 0.0f, 0.0f).xxxx).w;
    output.sv_target0 = o0.xyzw;
    return output;
}

technique copyResult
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
            DepthFunc = ((g_reverseDepthEnable) ? GEQUAL : LEQUAL);
            CullMode = NONE;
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
        VertexShader = compile vs_4_0 fxo_entry0();
        PixelShader = compile ps_4_0 fxo_entry1();
    }
}

technique fillInputColor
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
            DepthFunc = ((g_reverseDepthEnable) ? GEQUAL : LEQUAL);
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
        PixelShader = compile ps_4_0 fxo_entry2();
    }
}

technique taaColor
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
            DepthFunc = ((g_reverseDepthEnable) ? GEQUAL : LEQUAL);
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
        PixelShader = compile ps_4_0 fxo_entry3(g_oitParticles);
    }
}

technique taaColorDebug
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
            DepthFunc = ((g_reverseDepthEnable) ? GEQUAL : LEQUAL);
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
            ColorWriteMask1 = ALL;
            ColorWriteMask2 = NONE;
            ColorWriteMask3 = NONE;
            ColorWriteMask4 = NONE;
            MultisampleEnable = false;
            AlphaToCoverage = false;
        };
        VertexShader = compile vs_4_0 fxo_entry0();
        PixelShader = compile ps_4_0 fxo_entry4(g_oitParticles);
    }
}

technique taaScalar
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
            DepthFunc = ((g_reverseDepthEnable) ? GEQUAL : LEQUAL);
            CullMode = NONE;
            FillMode = SOLID;
            StencilFunc = ((g_opaqueOnly) ? NOTEQUAL : DISABLE);
            StencilFail = KEEP;
            StencilDepthFail = KEEP;
            StencilPass = KEEP;
            StencilRef = 0;
            StencilMask = 240;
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
        PixelShader = compile ps_4_0 fxo_entry5(g_scalarDownsampleLevel);
    }
}

technique taaStaticImage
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
            DepthAccess = NONE;
            DepthBias = 0.0;
            SlopeScaledDepthBias = 0.0;
            DepthFunc = ((g_reverseDepthEnable) ? GEQUAL : LEQUAL);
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
        PixelShader = compile ps_4_0 fxo_entry6();
    }
}

