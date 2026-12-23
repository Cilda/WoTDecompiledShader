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

ubuffer HierarchicalDepth
{
    uint g_groupsCountX;
    uint g_groupsCountY;
    uint g_curMipWidth;
    uint g_curMipHeight;
    uint g_prevMipWidth;
    uint g_prevMipHeight;
};

ubuffer Debug
{
    uint g_debugMip;
    float g_debugRemapRangeStart;
    float g_debugRemapRangeEnd;
};

// --- loose global constants ($Globals) ---
float2 g_FSQuadTCAdjust;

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
selection bool g_swizzleThreads = true : [true, false];
selection bool g_debugLinearDepth = false : [true, false];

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
Texture2D g_deviceDepthSRV;
Texture2D g_prevMipSRV;
Texture2D g_prevWaterMipSRV;
Texture2D g_mip0SRV;
Texture2D g_waterMip0SRV;
Texture2D g_mip1SRV;
Texture2D g_waterMip1SRV;
Texture2D g_curWaterMipSRV;
Texture2D g_debugSRV;
RWTexture2D g_mip0UAV;
RWTexture2D g_waterMip0UAV;
RWTexture2D g_curMipUAV;
RWTexture2D g_curWaterMipUAV;
RWTexture2D g_mip1UAV;
RWTexture2D g_waterMip1UAV;
RWTexture2D g_waterMip2UAV;
RWTexture2D g_waterMip3UAV;
RWTexture2D g_waterMip4UAV;
RWTexture2D g_waterMip5UAV;

sampler g_debugSRVSampler = sampler_state
{
    Texture = g_debugSRV;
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

struct VS_OUTPUT_1
{
    float4 sv_position0 : SV_Position0;
    float2 texcoord0 : TEXCOORD0;
};

struct PS_OUTPUT_1
{
    float sv_target0 : SV_Target0;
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
    float4 fxo_shader_fxo_cb_0[74];
    fxo_shader_fxo_cb_0[0] = float4(g_viewMat[0][0], g_viewMat[0][1], g_viewMat[0][2], g_viewMat[0][3]);
    fxo_shader_fxo_cb_0[1] = float4(g_viewMat[1][0], g_viewMat[1][1], g_viewMat[1][2], g_viewMat[1][3]);
    fxo_shader_fxo_cb_0[2] = float4(g_viewMat[2][0], g_viewMat[2][1], g_viewMat[2][2], g_viewMat[2][3]);
    fxo_shader_fxo_cb_0[3] = float4(g_viewMat[3][0], g_viewMat[3][1], g_viewMat[3][2], g_viewMat[3][3]);
    fxo_shader_fxo_cb_0[4] = float4(g_invViewMat[0][0], g_invViewMat[0][1], g_invViewMat[0][2], g_invViewMat[0][3]);
    fxo_shader_fxo_cb_0[5] = float4(g_invViewMat[1][0], g_invViewMat[1][1], g_invViewMat[1][2], g_invViewMat[1][3]);
    fxo_shader_fxo_cb_0[6] = float4(g_invViewMat[2][0], g_invViewMat[2][1], g_invViewMat[2][2], g_invViewMat[2][3]);
    fxo_shader_fxo_cb_0[7] = float4(g_invViewMat[3][0], g_invViewMat[3][1], g_invViewMat[3][2], g_invViewMat[3][3]);
    fxo_shader_fxo_cb_0[8] = float4(g_projMat[0][0], g_projMat[0][1], g_projMat[0][2], g_projMat[0][3]);
    fxo_shader_fxo_cb_0[9] = float4(g_projMat[1][0], g_projMat[1][1], g_projMat[1][2], g_projMat[1][3]);
    fxo_shader_fxo_cb_0[10] = float4(g_projMat[2][0], g_projMat[2][1], g_projMat[2][2], g_projMat[2][3]);
    fxo_shader_fxo_cb_0[11] = float4(g_projMat[3][0], g_projMat[3][1], g_projMat[3][2], g_projMat[3][3]);
    fxo_shader_fxo_cb_0[12] = float4(g_viewProjMat[0][0], g_viewProjMat[0][1], g_viewProjMat[0][2], g_viewProjMat[0][3]);
    fxo_shader_fxo_cb_0[13] = float4(g_viewProjMat[1][0], g_viewProjMat[1][1], g_viewProjMat[1][2], g_viewProjMat[1][3]);
    fxo_shader_fxo_cb_0[14] = float4(g_viewProjMat[2][0], g_viewProjMat[2][1], g_viewProjMat[2][2], g_viewProjMat[2][3]);
    fxo_shader_fxo_cb_0[15] = float4(g_viewProjMat[3][0], g_viewProjMat[3][1], g_viewProjMat[3][2], g_viewProjMat[3][3]);
    fxo_shader_fxo_cb_0[16] = float4(g_invViewProjMat[0][0], g_invViewProjMat[0][1], g_invViewProjMat[0][2], g_invViewProjMat[0][3]);
    fxo_shader_fxo_cb_0[17] = float4(g_invViewProjMat[1][0], g_invViewProjMat[1][1], g_invViewProjMat[1][2], g_invViewProjMat[1][3]);
    fxo_shader_fxo_cb_0[18] = float4(g_invViewProjMat[2][0], g_invViewProjMat[2][1], g_invViewProjMat[2][2], g_invViewProjMat[2][3]);
    fxo_shader_fxo_cb_0[19] = float4(g_invViewProjMat[3][0], g_invViewProjMat[3][1], g_invViewProjMat[3][2], g_invViewProjMat[3][3]);
    fxo_shader_fxo_cb_0[20] = float4(g_lastViewProjMat[0][0], g_lastViewProjMat[0][1], g_lastViewProjMat[0][2], g_lastViewProjMat[0][3]);
    fxo_shader_fxo_cb_0[21] = float4(g_lastViewProjMat[1][0], g_lastViewProjMat[1][1], g_lastViewProjMat[1][2], g_lastViewProjMat[1][3]);
    fxo_shader_fxo_cb_0[22] = float4(g_lastViewProjMat[2][0], g_lastViewProjMat[2][1], g_lastViewProjMat[2][2], g_lastViewProjMat[2][3]);
    fxo_shader_fxo_cb_0[23] = float4(g_lastViewProjMat[3][0], g_lastViewProjMat[3][1], g_lastViewProjMat[3][2], g_lastViewProjMat[3][3]);
    fxo_shader_fxo_cb_0[24] = float4(g_jitteredViewProjMat[0][0], g_jitteredViewProjMat[0][1], g_jitteredViewProjMat[0][2], g_jitteredViewProjMat[0][3]);
    fxo_shader_fxo_cb_0[25] = float4(g_jitteredViewProjMat[1][0], g_jitteredViewProjMat[1][1], g_jitteredViewProjMat[1][2], g_jitteredViewProjMat[1][3]);
    fxo_shader_fxo_cb_0[26] = float4(g_jitteredViewProjMat[2][0], g_jitteredViewProjMat[2][1], g_jitteredViewProjMat[2][2], g_jitteredViewProjMat[2][3]);
    fxo_shader_fxo_cb_0[27] = float4(g_jitteredViewProjMat[3][0], g_jitteredViewProjMat[3][1], g_jitteredViewProjMat[3][2], g_jitteredViewProjMat[3][3]);
    fxo_shader_fxo_cb_0[28] = float4(g_jitteredProjMat[0][0], g_jitteredProjMat[0][1], g_jitteredProjMat[0][2], g_jitteredProjMat[0][3]);
    fxo_shader_fxo_cb_0[29] = float4(g_jitteredProjMat[1][0], g_jitteredProjMat[1][1], g_jitteredProjMat[1][2], g_jitteredProjMat[1][3]);
    fxo_shader_fxo_cb_0[30] = float4(g_jitteredProjMat[2][0], g_jitteredProjMat[2][1], g_jitteredProjMat[2][2], g_jitteredProjMat[2][3]);
    fxo_shader_fxo_cb_0[31] = float4(g_jitteredProjMat[3][0], g_jitteredProjMat[3][1], g_jitteredProjMat[3][2], g_jitteredProjMat[3][3]);
    fxo_shader_fxo_cb_0[32] = float4(g_environmentMat[0][0], g_environmentMat[0][1], g_environmentMat[0][2], g_environmentMat[0][3]);
    fxo_shader_fxo_cb_0[33] = float4(g_environmentMat[1][0], g_environmentMat[1][1], g_environmentMat[1][2], g_environmentMat[1][3]);
    fxo_shader_fxo_cb_0[34] = float4(g_environmentMat[2][0], g_environmentMat[2][1], g_environmentMat[2][2], g_environmentMat[2][3]);
    fxo_shader_fxo_cb_0[35] = float4(g_environmentMat[3][0], g_environmentMat[3][1], g_environmentMat[3][2], g_environmentMat[3][3]);
    fxo_shader_fxo_cb_0[36] = float4(g_cameraDirsWS[0][0], g_cameraDirsWS[0][1], g_cameraDirsWS[0][2], g_cameraDirsWS[0][3]);
    fxo_shader_fxo_cb_0[37] = float4(g_cameraDirsWS[1][0], g_cameraDirsWS[1][1], g_cameraDirsWS[1][2], g_cameraDirsWS[1][3]);
    fxo_shader_fxo_cb_0[38] = float4(g_cameraDirsWS[2][0], g_cameraDirsWS[2][1], g_cameraDirsWS[2][2], g_cameraDirsWS[2][3]);
    fxo_shader_fxo_cb_0[39] = float4(g_cameraDirsWS[3][0], g_cameraDirsWS[3][1], g_cameraDirsWS[3][2], g_cameraDirsWS[3][3]);
    fxo_shader_fxo_cb_0[40] = float4(g_cameraDirsVS[0][0], g_cameraDirsVS[0][1], g_cameraDirsVS[0][2], g_cameraDirsVS[0][3]);
    fxo_shader_fxo_cb_0[41] = float4(g_cameraDirsVS[1][0], g_cameraDirsVS[1][1], g_cameraDirsVS[1][2], g_cameraDirsVS[1][3]);
    fxo_shader_fxo_cb_0[42] = float4(g_cameraDirsVS[2][0], g_cameraDirsVS[2][1], g_cameraDirsVS[2][2], g_cameraDirsVS[2][3]);
    fxo_shader_fxo_cb_0[43] = float4(g_cameraDirsVS[3][0], g_cameraDirsVS[3][1], g_cameraDirsVS[3][2], g_cameraDirsVS[3][3]);
    fxo_shader_fxo_cb_0[44] = float4(g_asmDistantIndexTexMat[0][0], g_asmDistantIndexTexMat[0][1], g_asmDistantIndexTexMat[0][2], g_asmDistantIndexTexMat[0][3]);
    fxo_shader_fxo_cb_0[45] = float4(g_asmDistantIndexTexMat[1][0], g_asmDistantIndexTexMat[1][1], g_asmDistantIndexTexMat[1][2], g_asmDistantIndexTexMat[1][3]);
    fxo_shader_fxo_cb_0[46] = float4(g_asmDistantIndexTexMat[2][0], g_asmDistantIndexTexMat[2][1], g_asmDistantIndexTexMat[2][2], g_asmDistantIndexTexMat[2][3]);
    fxo_shader_fxo_cb_0[47] = float4(g_asmDistantIndexTexMat[3][0], g_asmDistantIndexTexMat[3][1], g_asmDistantIndexTexMat[3][2], g_asmDistantIndexTexMat[3][3]);
    fxo_shader_fxo_cb_0[48] = float4(g_asmIndexTexMat[0][0], g_asmIndexTexMat[0][1], g_asmIndexTexMat[0][2], g_asmIndexTexMat[0][3]);
    fxo_shader_fxo_cb_0[49] = float4(g_asmIndexTexMat[1][0], g_asmIndexTexMat[1][1], g_asmIndexTexMat[1][2], g_asmIndexTexMat[1][3]);
    fxo_shader_fxo_cb_0[50] = float4(g_asmIndexTexMat[2][0], g_asmIndexTexMat[2][1], g_asmIndexTexMat[2][2], g_asmIndexTexMat[2][3]);
    fxo_shader_fxo_cb_0[51] = float4(g_asmIndexTexMat[3][0], g_asmIndexTexMat[3][1], g_asmIndexTexMat[3][2], g_asmIndexTexMat[3][3]);
    fxo_shader_fxo_cb_0[52] = float4(g_asmInvDistantIndexTexMat[0][0], g_asmInvDistantIndexTexMat[0][1], g_asmInvDistantIndexTexMat[0][2], g_asmInvDistantIndexTexMat[0][3]);
    fxo_shader_fxo_cb_0[53] = float4(g_asmInvDistantIndexTexMat[1][0], g_asmInvDistantIndexTexMat[1][1], g_asmInvDistantIndexTexMat[1][2], g_asmInvDistantIndexTexMat[1][3]);
    fxo_shader_fxo_cb_0[54] = float4(g_asmInvDistantIndexTexMat[2][0], g_asmInvDistantIndexTexMat[2][1], g_asmInvDistantIndexTexMat[2][2], g_asmInvDistantIndexTexMat[2][3]);
    fxo_shader_fxo_cb_0[55] = float4(g_asmInvDistantIndexTexMat[3][0], g_asmInvDistantIndexTexMat[3][1], g_asmInvDistantIndexTexMat[3][2], g_asmInvDistantIndexTexMat[3][3]);
    fxo_shader_fxo_cb_0[56] = float4(g_asmInvIndexTexMat[0][0], g_asmInvIndexTexMat[0][1], g_asmInvIndexTexMat[0][2], g_asmInvIndexTexMat[0][3]);
    fxo_shader_fxo_cb_0[57] = float4(g_asmInvIndexTexMat[1][0], g_asmInvIndexTexMat[1][1], g_asmInvIndexTexMat[1][2], g_asmInvIndexTexMat[1][3]);
    fxo_shader_fxo_cb_0[58] = float4(g_asmInvIndexTexMat[2][0], g_asmInvIndexTexMat[2][1], g_asmInvIndexTexMat[2][2], g_asmInvIndexTexMat[2][3]);
    fxo_shader_fxo_cb_0[59] = float4(g_asmInvIndexTexMat[3][0], g_asmInvIndexTexMat[3][1], g_asmInvIndexTexMat[3][2], g_asmInvIndexTexMat[3][3]);
    fxo_shader_fxo_cb_0[60] = float4(g_worldReconstructionMat[0][0], g_worldReconstructionMat[0][1], g_worldReconstructionMat[0][2], g_worldReconstructionMat[0][3]);
    fxo_shader_fxo_cb_0[61] = float4(g_worldReconstructionMat[1][0], g_worldReconstructionMat[1][1], g_worldReconstructionMat[1][2], g_worldReconstructionMat[1][3]);
    fxo_shader_fxo_cb_0[62] = float4(g_worldReconstructionMat[2][0], g_worldReconstructionMat[2][1], g_worldReconstructionMat[2][2], g_worldReconstructionMat[2][3]);
    fxo_shader_fxo_cb_0[63] = float4(g_worldReconstructionMat[3][0], g_worldReconstructionMat[3][1], g_worldReconstructionMat[3][2], g_worldReconstructionMat[3][3]);
    fxo_shader_fxo_cb_0[64] = float4(g_fogParamsView.x, g_fogParamsView.y, g_fogParamsView.z, g_fogParamsView.w);
    fxo_shader_fxo_cb_0[65] = float4(g_cameraPos.x, g_cameraPos.y, g_cameraPos.z, g_cameraPos.w);
    fxo_shader_fxo_cb_0[66] = float4(g_lastCameraPos.x, g_lastCameraPos.y, g_lastCameraPos.z, g_lastCameraPos.w);
    fxo_shader_fxo_cb_0[67] = float4(g_lodCameraPos.x, g_lodCameraPos.y, g_lodCameraPos.z, g_lodCameraPos.w);
    fxo_shader_fxo_cb_0[68] = float4(g_cameraDir.x, g_cameraDir.y, g_cameraDir.z, 0.0f);
    fxo_shader_fxo_cb_0[69] = float4(g_farNearPlane.x, g_farNearPlane.y, g_farNearPlane.z, g_farNearPlane.w);
    fxo_shader_fxo_cb_0[70] = float4(g_farPlane.x, g_farPlane.y, g_farPlane.z, g_farPlane.w);
    fxo_shader_fxo_cb_0[71] = float4(g_shadowAlgoParams.x, g_shadowAlgoParams.y, g_shadowAlgoParams.z, g_shadowAlgoParams.w);
    fxo_shader_fxo_cb_0[72] = float4(g_clipPlane.x, g_clipPlane.y, g_clipPlane.z, g_clipPlane.w);
    fxo_shader_fxo_cb_0[73] = float4(asfloat((g_clipPlaneEnable) ? 0xffffffffu : 0u), 0.0f, 0.0f, 0.0f);

    v0.xyzw = input.position0;
    v1.xy = input.texcoord0;

    o0.xy = (v0.xyxx).xy;
    o0.zw = (float4(0.0f, 0.0f, 0.0f, 1.0f)).zw;
    r0.x = asuint((asfloat(uint4(v0.zzzz)))).x;
    o1.xyz = (fxo_shader_fxo_cb_0[(36 + asuint((asfloat(r0.xxxx)).x))].xyzx).xyz;
    o2.xy = (v1.xyxx).xy;
    output.sv_position0 = o0.xyzw;
    output.texcoord0 = o1.xyz;
    output.texcoord1 = o2.xy;
    return output;
}

PS_OUTPUT fxo_entry1(VS_OUTPUT input, uniform bool fxo_selection0)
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

    r0.x = asuint((float4(asuint(float4(asfloat(g_debugMip), g_debugRemapRangeStart, g_debugRemapRangeEnd, 0.0f).xxxx)))).x;
    if (fxo_selection0 == true) {
        r0.x = asuint((tex2Dlod(g_debugSRVSampler, float4(v2.xyxx.xy, 0.0f, asfloat(r0.xxxx).x)).xyzw)).x;
    }
    else {
        r0.x = asuint((tex2Dlod(g_debugSRVSampler, float4(v2.xyxx.xy, 0.0f, asfloat(r0.xxxx).x)).yxzw)).x;
    }
    r0.x = asuint((min(abs(asfloat(r0.xxxx)), float4(asfloat(g_debugMip), g_debugRemapRangeStart, g_debugRemapRangeEnd, 0.0f).zzzz))).x;
    precise float4 fxo_shader_fxo_precise_365 = asfloat(r0.xxxx) + (-float4(asfloat(g_debugMip), g_debugRemapRangeStart, g_debugRemapRangeEnd, 0.0f).yyyy);
    r0.x = asuint((fxo_shader_fxo_precise_365)).x;
    precise float4 fxo_shader_fxo_precise_552 = asfloat(r0.xxxx) / float4(asfloat(g_debugMip), g_debugRemapRangeStart, g_debugRemapRangeEnd, 0.0f).zzzz;
    o0.xyzw = (fxo_shader_fxo_precise_552).xyzw;
    output.sv_target0 = o0.xyzw;
    return output;
}

VS_OUTPUT_1 fxo_entry2(VS_INPUT input)
{
    VS_OUTPUT_1 output;
    float4 v0 = 0;
    float4 v1 = 0;
    float4 o0 = 0;
    float4 o1 = 0;

    v0.xyzw = input.position0;
    v1.xy = input.texcoord0;

    o0.xy = (v0.xyxx).xy;
    o0.zw = (float4(0.0f, 0.0f, 0.0f, 1.0f)).zw;
    o1.xy = (v1.xyxx).xy;
    output.sv_position0 = o0.xyzw;
    output.texcoord0 = o1.xy;
    return output;
}

PS_OUTPUT_1 fxo_entry3(VS_OUTPUT_1 input)
{
    PS_OUTPUT_1 output;
    float4 v0 = 0;
    float4 v1 = 0;
    float4 o0 = 0;
    uint4 r0 = 0u;

    v0.xyzw = input.sv_position0;
    v1.xy = input.texcoord0;

    r0.xy = asuint((asfloat(int4(v0.xyxx)))).xy;
    r0.zw = asuint((float4(0.0f, 0.0f, 0.0f, 0.0f))).zw;
    r0.x = asuint((g_deviceDepthSRV.Load(asint(asfloat(r0.xyzw)).xyz).xyzw)).x;
    precise float4 fxo_shader_fxo_precise_182 = asfloat(r0.xxxx) + (-1e-04f).xxxx;
    r0.y = asuint((fxo_shader_fxo_precise_182)).y;
    precise float4 fxo_shader_fxo_precise_292 = (-asfloat(r0.xxxx)) + (1.0f).xxxx;
    r0.x = asuint((fxo_shader_fxo_precise_292)).x;
    r0.y = asuint((asfloat((asfloat(r0.yyyy) < (0.0f).xxxx) ? 0xffffffffu : 0u))).y;
    if (asuint((asfloat(r0.yyyy)).x) != 0u) {
        discard;
    }
    precise float4 fxo_shader_fxo_precise_558 = (-float4(g_farNearPlane.x, g_farNearPlane.y, g_farNearPlane.z, g_farNearPlane.w).xxxx) + float4(g_farNearPlane.x, g_farNearPlane.y, g_farNearPlane.z, g_farNearPlane.w).zzzz;
    r0.y = asuint((fxo_shader_fxo_precise_558)).y;
    precise float4 fxo_shader_fxo_precise_811 = mad(asfloat(r0.xxxx), asfloat(r0.yyyy), float4(g_farNearPlane.x, g_farNearPlane.y, g_farNearPlane.z, g_farNearPlane.w).xxxx);
    r0.x = asuint((fxo_shader_fxo_precise_811)).x;
    precise float4 fxo_shader_fxo_precise_1016 = float4(g_farNearPlane.x, g_farNearPlane.y, g_farNearPlane.z, g_farNearPlane.w).zzzz / asfloat(r0.xxxx);
    o0.x = (fxo_shader_fxo_precise_1016).x;
    output.sv_target0 = o0.x;
    return output;
}

[numthreads(16, 16, 1)]
void fxo_entry4(uint3 groupID : SV_GroupID, uint3 groupThreadID : SV_GroupThreadID, uint3 dispatchThreadID : SV_DispatchThreadID, uniform bool fxo_selection0)
{
    uint4 r0 = 0u;
    if (fxo_selection0 == true) {
        uint4 r1 = 0u;
        uint4 r2 = 0u;
        uint4 r3 = 0u;
        uint4 r4 = 0u;

        r0.x = (asuint(float4(asfloat(g_groupsCountX), asfloat(g_groupsCountY), asfloat(g_curMipWidth), asfloat(g_curMipHeight)).yyyy) << ((5u).xxxx & 31u)).x;
        r0.yz = (asuint(float4(asfloat(g_groupsCountX), asfloat(g_groupsCountY), asfloat(g_curMipWidth), asfloat(g_curMipHeight)).xxxx) & uint4(0u, 4294967264u, 31u, 0u)).yz;
        uint4 fxo_shader_fxo_mul_left_327 = asuint(asfloat(r0.yyyy));
        uint4 fxo_shader_fxo_mul_right_327 = asuint(float4(asfloat(g_groupsCountX), asfloat(g_groupsCountY), asfloat(g_curMipWidth), asfloat(g_curMipHeight)).yyyy);
        uint4 fxo_shader_fxo_mul_partial_low_327 = (fxo_shader_fxo_mul_left_327 & 0xffffu) * (fxo_shader_fxo_mul_right_327 & 0xffffu);
        uint4 fxo_shader_fxo_mul_partial_high_left_327 = (fxo_shader_fxo_mul_left_327 >> 16) * (fxo_shader_fxo_mul_right_327 & 0xffffu);
        uint4 fxo_shader_fxo_mul_partial_high_right_327 = (fxo_shader_fxo_mul_left_327 & 0xffffu) * (fxo_shader_fxo_mul_right_327 >> 16);
        uint4 fxo_shader_fxo_mul_carry_327 = (fxo_shader_fxo_mul_partial_low_327 >> 16) + (fxo_shader_fxo_mul_partial_high_left_327 & 0xffffu) + (fxo_shader_fxo_mul_partial_high_right_327 & 0xffffu);
        uint4 fxo_shader_fxo_mul_low_327 = (fxo_shader_fxo_mul_partial_low_327 & 0xffffu) | (fxo_shader_fxo_mul_carry_327 << 16);
        uint4 fxo_shader_fxo_mul_high_327 = (fxo_shader_fxo_mul_left_327 >> 16) * (fxo_shader_fxo_mul_right_327 >> 16) + (fxo_shader_fxo_mul_partial_high_left_327 >> 16) + (fxo_shader_fxo_mul_partial_high_right_327 >> 16) + (fxo_shader_fxo_mul_carry_327 >> 16);
        fxo_shader_fxo_mul_high_327 -= ((asint(fxo_shader_fxo_mul_left_327) < 0) ? fxo_shader_fxo_mul_right_327 : (0u).xxxx) + ((asint(fxo_shader_fxo_mul_right_327) < 0) ? fxo_shader_fxo_mul_left_327 : (0u).xxxx);
        r0.y = (fxo_shader_fxo_mul_low_327).y;
        r0.w = (asuint(float4(asfloat(g_groupsCountX), asfloat(g_groupsCountY), asfloat(g_curMipWidth), asfloat(g_curMipHeight)).xxxx) * asuint(asfloat(uint4(groupID, 0u)).yyyy) + asuint(asfloat(uint4(groupID, 0u)).xxxx)).w;
        const uint4 fxo_shader_fxo_dividend_65 = asuint(asfloat(r0.wwww));
        const uint4 fxo_shader_fxo_divisor_65 = asuint(asfloat(r0.xxxx));
        const uint4 fxo_shader_fxo_safe_divisor_65 = max(fxo_shader_fxo_divisor_65, 1u);
        r0.x = (fxo_shader_fxo_divisor_65 == 0u ? 0xffffffffu : fxo_shader_fxo_dividend_65 / fxo_shader_fxo_safe_divisor_65).x;
        r1.x = (fxo_shader_fxo_divisor_65 == 0u ? 0xffffffffu : fxo_shader_fxo_dividend_65 % fxo_shader_fxo_safe_divisor_65).x;
        r0.y = asuint((asfloat((asuint(asfloat(r0.wwww)) >= asuint(asfloat(r0.yyyy))) ? 0xffffffffu : 0u))).y;
        r0.z = asuint((asfloat(max(asuint(asfloat(r0.zzzz)), asuint((asfloat(1u)).xxxx))))).z;
        const uint4 fxo_shader_fxo_dividend_88 = asuint(asfloat(r1.xxxx));
        const uint4 fxo_shader_fxo_divisor_88 = asuint(asfloat(r0.zzzz));
        const uint4 fxo_shader_fxo_safe_divisor_88 = max(fxo_shader_fxo_divisor_88, 1u);
        r2.x = (fxo_shader_fxo_divisor_88 == 0u ? 0xffffffffu : fxo_shader_fxo_dividend_88 / fxo_shader_fxo_safe_divisor_88).x;
        r3.x = (fxo_shader_fxo_divisor_88 == 0u ? 0xffffffffu : fxo_shader_fxo_dividend_88 % fxo_shader_fxo_safe_divisor_88).x;
        r4.x = (r1.xxxx >> ((5u).xxxx & 31u)).x;
        r4.y = (r1.xxxx & (31u).xxxx).y;
        r2.y = asuint((asfloat(r3.xxxx))).y;
        r0.yz = asuint((asuint(asfloat(r0.yyyy)) != 0u ? asfloat(r2.xxyx) : asfloat(r4.xxyx))).yz;
        r0.x = (r0.xxxx << ((5u).xxxx & 31u)).x;
        r0.x = (r0.yyyy * asuint(float4(asfloat(g_groupsCountX), asfloat(g_groupsCountY), asfloat(g_curMipWidth), asfloat(g_curMipHeight)).xxxx) + r0.xxxx).x;
        r0.x = (r0.zzzz + r0.xxxx).x;
        const uint4 fxo_shader_fxo_dividend_149 = asuint(asfloat(r0.xxxx));
        const uint4 fxo_shader_fxo_divisor_149 = asuint(float4(asfloat(g_groupsCountX), asfloat(g_groupsCountY), asfloat(g_curMipWidth), asfloat(g_curMipHeight)).xxxx);
        const uint4 fxo_shader_fxo_safe_divisor_149 = max(fxo_shader_fxo_divisor_149, 1u);
        r0.x = (fxo_shader_fxo_divisor_149 == 0u ? 0xffffffffu : fxo_shader_fxo_dividend_149 / fxo_shader_fxo_safe_divisor_149).x;
        r1.x = (fxo_shader_fxo_divisor_149 == 0u ? 0xffffffffu : fxo_shader_fxo_dividend_149 % fxo_shader_fxo_safe_divisor_149).x;
        r1.y = asuint((asfloat(r0.xxxx))).y;
        r0.xy = asuint((asfloat((asuint(asfloat(uint4(groupThreadID, 0u)).xyxx) & ~(((0xffffffffu >> ((32u - min(asuint(float4(asfloat(28u), asfloat(28u), 0.0f, 0.0f)), 32u)) & 31u)) & ((0u).xxxx - uint4(min(asuint(float4(asfloat(28u), asfloat(28u), 0.0f, 0.0f)), 32u) != 0u))) << (asuint(float4(asfloat(4u), asfloat(4u), 0.0f, 0.0f)) & 31u))) | ((asuint(asfloat(r1.xyxx)) << (asuint(float4(asfloat(4u), asfloat(4u), 0.0f, 0.0f)) & 31u)) & (((0xffffffffu >> ((32u - min(asuint(float4(asfloat(28u), asfloat(28u), 0.0f, 0.0f)), 32u)) & 31u)) & ((0u).xxxx - uint4(min(asuint(float4(asfloat(28u), asfloat(28u), 0.0f, 0.0f)), 32u) != 0u))) << (asuint(float4(asfloat(4u), asfloat(4u), 0.0f, 0.0f)) & 31u)))))).xy;
        r1.xy = asuint((asfloat((asuint(asfloat(r0.xyxx)) >= asuint(float4(asfloat(g_groupsCountX), asfloat(g_groupsCountY), asfloat(g_curMipWidth), asfloat(g_curMipHeight)).zwzz)) ? 0xffffffffu : 0u))).xy;
        r1.x = asuint((asfloat(asuint(asfloat(r1.yyyy)) | asuint(asfloat(r1.xxxx))))).x;
        if (asuint((asfloat(r1.xxxx)).x) == 0u) {
            r0.zw = asuint((float4(0.0f, 0.0f, 0.0f, 0.0f))).zw;
            r0.z = asuint((g_deviceDepthSRV.Load(asint(asfloat(r0.xyzw)).xyz).yzxw)).z;
            precise float4 fxo_shader_fxo_precise_4663 = (-asfloat(r0.zzzz)) + (1.0f).xxxx;
            r0.z = asuint((fxo_shader_fxo_precise_4663)).z;
            precise float4 fxo_shader_fxo_precise_4787 = (-float4(g_farNearPlane.x, g_farNearPlane.y, g_farNearPlane.z, g_farNearPlane.w).xxxx) + float4(g_farNearPlane.x, g_farNearPlane.y, g_farNearPlane.z, g_farNearPlane.w).zzzz;
            r0.w = asuint((fxo_shader_fxo_precise_4787)).w;
            precise float4 fxo_shader_fxo_precise_5050 = mad(asfloat(r0.zzzz), asfloat(r0.wwww), float4(g_farNearPlane.x, g_farNearPlane.y, g_farNearPlane.z, g_farNearPlane.w).xxxx);
            r0.z = asuint((fxo_shader_fxo_precise_5050)).z;
            precise float4 fxo_shader_fxo_precise_5265 = float4(g_farNearPlane.x, g_farNearPlane.y, g_farNearPlane.z, g_farNearPlane.w).zzzz / asfloat(r0.zzzz);
            r0.z = asuint((fxo_shader_fxo_precise_5265)).z;
            g_mip0UAV[asuint(asfloat(r0.xyyy)).xy] = asfloat(r0.zzzz);
        }
    }
    else {

        r0.xy = asuint((asfloat((asuint(asfloat(uint4(dispatchThreadID, 0u)).xyxx) >= asuint(float4(asfloat(g_groupsCountX), asfloat(g_groupsCountY), asfloat(g_curMipWidth), asfloat(g_curMipHeight)).zwzz)) ? 0xffffffffu : 0u))).xy;
        r0.x = asuint((asfloat(asuint(asfloat(r0.yyyy)) | asuint(asfloat(r0.xxxx))))).x;
        if (asuint((asfloat(r0.xxxx)).x) == 0u) {
            r0.xy = asuint((asfloat(uint4(dispatchThreadID, 0u)).xyxx)).xy;
            r0.zw = asuint((float4(0.0f, 0.0f, 0.0f, 0.0f))).zw;
            r0.x = asuint((g_deviceDepthSRV.Load(asint(asfloat(r0.xyzw)).xyz).xyzw)).x;
            precise float4 fxo_shader_fxo_precise_572 = (-asfloat(r0.xxxx)) + (1.0f).xxxx;
            r0.x = asuint((fxo_shader_fxo_precise_572)).x;
            precise float4 fxo_shader_fxo_precise_693 = (-float4(g_farNearPlane.x, g_farNearPlane.y, g_farNearPlane.z, g_farNearPlane.w).xxxx) + float4(g_farNearPlane.x, g_farNearPlane.y, g_farNearPlane.z, g_farNearPlane.w).zzzz;
            r0.y = asuint((fxo_shader_fxo_precise_693)).y;
            precise float4 fxo_shader_fxo_precise_954 = mad(asfloat(r0.xxxx), asfloat(r0.yyyy), float4(g_farNearPlane.x, g_farNearPlane.y, g_farNearPlane.z, g_farNearPlane.w).xxxx);
            r0.x = asuint((fxo_shader_fxo_precise_954)).x;
            precise float4 fxo_shader_fxo_precise_1167 = float4(g_farNearPlane.x, g_farNearPlane.y, g_farNearPlane.z, g_farNearPlane.w).zzzz / asfloat(r0.xxxx);
            r0.x = asuint((fxo_shader_fxo_precise_1167)).x;
            g_mip0UAV[uint2(dispatchThreadID.x, dispatchThreadID.y)] = asfloat(r0.xxxx);
        }
    }
    return;
}

technique DebugDraw
{
    pass Pass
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
        VertexShader = compile vs_5 fxo_entry0();
        PixelShader = compile ps_5 fxo_entry1(g_debugLinearDepth);
    }
}

technique GraphicsUnpack
{
    pass Pass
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
            ColorWriteMask0 = RED;
            ColorWriteMask1 = NONE;
            ColorWriteMask2 = NONE;
            ColorWriteMask3 = NONE;
            ColorWriteMask4 = NONE;
            MultisampleEnable = false;
            AlphaToCoverage = false;
        };
        VertexShader = compile vs_5 fxo_entry2();
        PixelShader = compile ps_5 fxo_entry3();
    }
}

technique Unpack16
{
    pass Pass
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
            DepthFunc = ((g_reverseDepthEnable) ? GEQUAL : LEQUAL);
            CullMode = CCW;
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
            ColorWriteMask2 = ALL;
            ColorWriteMask3 = ALL;
            ColorWriteMask4 = NONE;
            MultisampleEnable = false;
            AlphaToCoverage = false;
        };
        ComputeShader = compile cs_5_0 fxo_entry4(g_swizzleThreads);
    }
}

