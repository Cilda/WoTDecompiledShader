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
Texture2D g_bbCopyMap;

sampler g_bbCopyMapSampler = sampler_state
{
    Texture = g_bbCopyMap;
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
    uint4 r2 = 0u;
    uint4 r3 = 0u;
    uint4 r4 = 0u;
    uint4 r5 = 0u;
    uint4 r6 = 0u;
    uint4 r7 = 0u;
    uint4 r8 = 0u;
    uint4 r9 = 0u;

    v0.xyzw = input.sv_position0;
    v1.xyz = input.texcoord0;
    v2.xy = input.texcoord1;

    precise float4 fxo_shader_fxo_precise_0 = (-float4(g_DRRParams.x, g_DRRParams.y, g_DRRParams.z, g_DRRParams.w).zwzz) + float4(1.0f, 1.0f, 0.0f, 0.0f);
    r0.xy = asuint((fxo_shader_fxo_precise_0)).xy;
    r0.xy = asuint((min(asfloat(r0.xyxx), v2.xyxx))).xy;
    precise float4 fxo_shader_fxo_precise_239 = asfloat(r0.xxxy) * float4(g_DRRParams.x, g_DRRParams.y, g_DRRParams.z, g_DRRParams.w).xxxy;
    r0.zw = asuint((fxo_shader_fxo_precise_239)).zw;
    r1.xyzw = asuint((tex2Dlod(g_bbCopyMapSampler, float4(asfloat(r0.zwzz).xy, 0.0f, (0.0f).xxxx.x)).xyzw)).xyzw;
    precise float4 fxo_shader_fxo_precise_525 = mad(float4(g_screen.x, g_screen.y, g_screen.z, g_screen.w).zwzw, float4(0.0f, 1.0f, 1.0f, 0.0f), asfloat(r0.zwzw));
    r2.xyzw = asuint((fxo_shader_fxo_precise_525)).xyzw;
    r3.xyzw = asuint((tex2Dlod(g_bbCopyMapSampler, float4(asfloat(r2.xyxx).xy, 0.0f, (0.0f).xxxx.x)).xyzw)).xyzw;
    r2.xyzw = asuint((tex2Dlod(g_bbCopyMapSampler, float4(asfloat(r2.zwzz).xy, 0.0f, (0.0f).xxxx.x)).xyzw)).xyzw;
    precise float4 fxo_shader_fxo_precise_949 = mad(float4(g_screen.x, g_screen.y, g_screen.z, g_screen.w).zwzw, float4(0.0f, -1.0f, -1.0f, 0.0f), asfloat(r0.zwzw));
    r4.xyzw = asuint((fxo_shader_fxo_precise_949)).xyzw;
    r5.xyzw = asuint((tex2Dlod(g_bbCopyMapSampler, float4(asfloat(r4.xyxx).xy, 0.0f, (0.0f).xxxx.x)).xyzw)).xyzw;
    r4.xyzw = asuint((tex2Dlod(g_bbCopyMapSampler, float4(asfloat(r4.zwzz).xy, 0.0f, (0.0f).xxxx.x)).xyzw)).xyzw;
    r1.x = asuint((max(asfloat(r1.wwww), asfloat(r3.wwww)))).x;
    r1.y = asuint((min(asfloat(r1.wwww), asfloat(r3.wwww)))).y;
    r1.x = asuint((max(asfloat(r1.xxxx), asfloat(r2.wwww)))).x;
    r1.y = asuint((min(asfloat(r1.yyyy), asfloat(r2.wwww)))).y;
    r1.z = asuint((max(asfloat(r4.wwww), asfloat(r5.wwww)))).z;
    r2.x = asuint((min(asfloat(r4.wwww), asfloat(r5.wwww)))).x;
    r1.x = asuint((max(asfloat(r1.xxxx), asfloat(r1.zzzz)))).x;
    r1.y = asuint((min(asfloat(r1.yyyy), asfloat(r2.xxxx)))).y;
    precise float4 fxo_shader_fxo_precise_1890 = asfloat(r1.xxxx) * (0.06f).xxxx;
    r1.z = asuint((fxo_shader_fxo_precise_1890)).z;
    precise float4 fxo_shader_fxo_precise_2003 = (-asfloat(r1.yyyy)) + asfloat(r1.xxxx);
    r1.x = asuint((fxo_shader_fxo_precise_2003)).x;
    r1.y = asuint((max(asfloat(r1.zzzz), (0.06f).xxxx))).y;
    r1.y = asuint((asfloat((asfloat(r1.xxxx) < asfloat(r1.yyyy)) ? 0xffffffffu : 0u))).y;
    if (asuint((asfloat(r1.yyyy)).x) != 0u) {
        discard;
    }
    precise float4 fxo_shader_fxo_precise_2342 = mad(asfloat(r0.xxyx), float4(g_DRRParams.x, g_DRRParams.y, g_DRRParams.z, g_DRRParams.w).xxyx, (-float4(g_screen.x, g_screen.y, g_screen.z, g_screen.w).zzwz));
    r1.yz = asuint((fxo_shader_fxo_precise_2342)).yz;
    r6.xyzw = asuint((tex2Dlod(g_bbCopyMapSampler, float4(asfloat(r1.yzyy).xy, 0.0f, (0.0f).xxxx.x)).xyzw)).xyzw;
    precise float4 fxo_shader_fxo_precise_2699 = mad(asfloat(r0.xxyx), float4(g_DRRParams.x, g_DRRParams.y, g_DRRParams.z, g_DRRParams.w).xxyx, float4(g_screen.x, g_screen.y, g_screen.z, g_screen.w).zzwz);
    r1.yz = asuint((fxo_shader_fxo_precise_2699)).yz;
    r7.xyzw = asuint((tex2Dlod(g_bbCopyMapSampler, float4(asfloat(r1.yzyy).xy, 0.0f, (0.0f).xxxx.x)).xyzw)).xyzw;
    precise float4 fxo_shader_fxo_precise_3053 = mad(float4(g_screen.x, g_screen.y, g_screen.z, g_screen.w).zwzw, float4(1.0f, -1.0f, -1.0f, 1.0f), asfloat(r0.zwzw));
    r8.xyzw = asuint((fxo_shader_fxo_precise_3053)).xyzw;
    r9.xyzw = asuint((tex2Dlod(g_bbCopyMapSampler, float4(asfloat(r8.xyxx).xy, 0.0f, (0.0f).xxxx.x)).xyzw)).xyzw;
    r8.xyzw = asuint((tex2Dlod(g_bbCopyMapSampler, float4(asfloat(r8.zwzz).xy, 0.0f, (0.0f).xxxx.x)).xyzw)).xyzw;
    precise float4 fxo_shader_fxo_precise_3484 = asfloat(r3.wwww) + asfloat(r5.wwww);
    r1.y = asuint((fxo_shader_fxo_precise_3484)).y;
    precise float4 fxo_shader_fxo_precise_3602 = asfloat(r2.wwww) + asfloat(r4.wwww);
    r1.z = asuint((fxo_shader_fxo_precise_3602)).z;
    precise float4 fxo_shader_fxo_precise_3720 = float4(1.0f, 1.0f, 1.0f, 1.0f) / asfloat(r1.xxxx);
    r1.x = asuint((fxo_shader_fxo_precise_3720)).x;
    precise float4 fxo_shader_fxo_precise_3852 = asfloat(r1.zzzz) + asfloat(r1.yyyy);
    r2.x = asuint((fxo_shader_fxo_precise_3852)).x;
    precise float4 fxo_shader_fxo_precise_3970 = mad(asfloat(r1.wwww), (-2.0f).xxxx, asfloat(r1.yyyy));
    r1.y = asuint((fxo_shader_fxo_precise_3970)).y;
    precise float4 fxo_shader_fxo_precise_4105 = mad(asfloat(r1.wwww), (-2.0f).xxxx, asfloat(r1.zzzz));
    r1.z = asuint((fxo_shader_fxo_precise_4105)).z;
    precise float4 fxo_shader_fxo_precise_4240 = asfloat(r7.wwww) + asfloat(r9.wwww);
    r2.y = asuint((fxo_shader_fxo_precise_4240)).y;
    precise float4 fxo_shader_fxo_precise_4358 = asfloat(r6.wwww) + asfloat(r9.wwww);
    r2.z = asuint((fxo_shader_fxo_precise_4358)).z;
    precise float4 fxo_shader_fxo_precise_4476 = mad(asfloat(r2.wwww), (-2.0f).xxxx, asfloat(r2.yyyy));
    r3.x = asuint((fxo_shader_fxo_precise_4476)).x;
    precise float4 fxo_shader_fxo_precise_4611 = mad(asfloat(r5.wwww), (-2.0f).xxxx, asfloat(r2.zzzz));
    r2.z = asuint((fxo_shader_fxo_precise_4611)).z;
    precise float4 fxo_shader_fxo_precise_4746 = asfloat(r6.wwww) + asfloat(r8.wwww);
    r3.y = asuint((fxo_shader_fxo_precise_4746)).y;
    precise float4 fxo_shader_fxo_precise_4864 = asfloat(r7.wwww) + asfloat(r8.wwww);
    r3.z = asuint((fxo_shader_fxo_precise_4864)).z;
    precise float4 fxo_shader_fxo_precise_4982 = mad(abs(asfloat(r1.yyyy)), (2.0f).xxxx, abs(asfloat(r3.xxxx)));
    r1.y = asuint((fxo_shader_fxo_precise_4982)).y;
    precise float4 fxo_shader_fxo_precise_5127 = mad(abs(asfloat(r1.zzzz)), (2.0f).xxxx, abs(asfloat(r2.zzzz)));
    r1.z = asuint((fxo_shader_fxo_precise_5127)).z;
    precise float4 fxo_shader_fxo_precise_5272 = mad(asfloat(r4.wwww), (-2.0f).xxxx, asfloat(r3.yyyy));
    r2.z = asuint((fxo_shader_fxo_precise_5272)).z;
    precise float4 fxo_shader_fxo_precise_5407 = mad(asfloat(r3.wwww), (-2.0f).xxxx, asfloat(r3.zzzz));
    r3.x = asuint((fxo_shader_fxo_precise_5407)).x;
    precise float4 fxo_shader_fxo_precise_5542 = asfloat(r1.yyyy) + abs(asfloat(r2.zzzz));
    r1.y = asuint((fxo_shader_fxo_precise_5542)).y;
    precise float4 fxo_shader_fxo_precise_5665 = asfloat(r1.zzzz) + abs(asfloat(r3.xxxx));
    r1.z = asuint((fxo_shader_fxo_precise_5665)).z;
    precise float4 fxo_shader_fxo_precise_5788 = asfloat(r2.yyyy) + asfloat(r3.yyyy);
    r2.y = asuint((fxo_shader_fxo_precise_5788)).y;
    r1.y = asuint((asfloat((asfloat(r1.yyyy) >= asfloat(r1.zzzz)) ? 0xffffffffu : 0u))).y;
    precise float4 fxo_shader_fxo_precise_5997 = mad(asfloat(r2.xxxx), (2.0f).xxxx, asfloat(r2.yyyy));
    r1.z = asuint((fxo_shader_fxo_precise_5997)).z;
    r2.x = asuint((asuint(asfloat(r1.yyyy)) != 0u ? asfloat(r5.wwww) : asfloat(r4.wwww))).x;
    r2.y = asuint((asuint(asfloat(r1.yyyy)) != 0u ? asfloat(r3.wwww) : asfloat(r2.wwww))).y;
    r2.z = asuint((asuint(asfloat(r1.yyyy)) != 0u ? float4(g_screen.x, g_screen.y, g_screen.z, g_screen.w).wwww : float4(g_screen.x, g_screen.y, g_screen.z, g_screen.w).zzzz)).z;
    precise float4 fxo_shader_fxo_precise_6497 = mad(asfloat(r1.zzzz), (0.083333336f).xxxx, (-asfloat(r1.wwww)));
    r1.z = asuint((fxo_shader_fxo_precise_6497)).z;
    precise float4 fxo_shader_fxo_precise_6635 = (-asfloat(r1.wwww)) + asfloat(r2.xxxx);
    r2.w = asuint((fxo_shader_fxo_precise_6635)).w;
    precise float4 fxo_shader_fxo_precise_6756 = (-asfloat(r1.wwww)) + asfloat(r2.yyyy);
    r3.x = asuint((fxo_shader_fxo_precise_6756)).x;
    precise float4 fxo_shader_fxo_precise_6877 = asfloat(r1.wwww) + asfloat(r2.xyxx);
    r2.xy = asuint((fxo_shader_fxo_precise_6877)).xy;
    r3.y = asuint((asfloat((abs(asfloat(r2.wwww)) >= abs(asfloat(r3.xxxx))) ? 0xffffffffu : 0u))).y;
    r2.w = asuint((((abs(asfloat(r2.wwww)) >= abs(asfloat(r3.xxxx)) || isnan(abs(asfloat(r3.xxxx)))) ? abs(asfloat(r2.wwww)) : abs(asfloat(r3.xxxx))))).w;
    r2.z = asuint((asuint(asfloat(r3.yyyy)) != 0u ? (-asfloat(r2.zzzz)) : asfloat(r2.zzzz))).z;
    precise float4 fxo_shader_fxo_precise_7349 = saturate(asfloat(r1.xxxx) * abs(asfloat(r1.zzzz)));
    r1.x = asuint((fxo_shader_fxo_precise_7349)).x;
    r1.z = (r1.yyyy & asuint(float4(g_screen.x, g_screen.y, g_screen.z, g_screen.w).zzzz)).z;
    r3.x = asuint((asuint(asfloat(r1.yyyy)) != 0u ? (0.0f).xxxx : float4(g_screen.x, g_screen.y, g_screen.z, g_screen.w).wwww)).x;
    precise float4 fxo_shader_fxo_precise_7707 = mad(asfloat(r2.zzzz), float4(0.0f, 0.0f, 0.5f, 0.5f), asfloat(r0.zzzw));
    r3.zw = asuint((fxo_shader_fxo_precise_7707)).zw;
    r3.z = asuint((asuint(asfloat(r1.yyyy)) != 0u ? asfloat(r0.zzzz) : asfloat(r3.zzzz))).z;
    r3.w = asuint((asuint(asfloat(r1.yyyy)) != 0u ? asfloat(r3.wwww) : asfloat(r0.wwww))).w;
    precise float4 fxo_shader_fxo_precise_8049 = (-asfloat(r1.zzzz)) + asfloat(r3.zzzz);
    r4.x = asuint((fxo_shader_fxo_precise_8049)).x;
    precise float4 fxo_shader_fxo_precise_8170 = (-asfloat(r3.xxxx)) + asfloat(r3.wwww);
    r4.y = asuint((fxo_shader_fxo_precise_8170)).y;
    precise float4 fxo_shader_fxo_precise_8291 = asfloat(r1.zzzz) + asfloat(r3.zzzz);
    r5.x = asuint((fxo_shader_fxo_precise_8291)).x;
    precise float4 fxo_shader_fxo_precise_8409 = asfloat(r3.xxxx) + asfloat(r3.wwww);
    r5.y = asuint((fxo_shader_fxo_precise_8409)).y;
    precise float4 fxo_shader_fxo_precise_8527 = mad(asfloat(r1.xxxx), (-2.0f).xxxx, (3.0f).xxxx);
    r3.z = asuint((fxo_shader_fxo_precise_8527)).z;
    r6.xyzw = asuint((tex2Dlod(g_bbCopyMapSampler, float4(asfloat(r4.xyxx).xy, 0.0f, (0.0f).xxxx.x)).xyzw)).xyzw;
    precise float4 fxo_shader_fxo_precise_8771 = asfloat(r1.xxxx) * asfloat(r1.xxxx);
    r1.x = asuint((fxo_shader_fxo_precise_8771)).x;
    r7.xyzw = asuint((tex2Dlod(g_bbCopyMapSampler, float4(asfloat(r5.xyxx).xy, 0.0f, (0.0f).xxxx.x)).xyzw)).xyzw;
    r2.x = asuint((asuint(asfloat(r3.yyyy)) != 0u ? asfloat(r2.xxxx) : asfloat(r2.yyyy))).x;
    precise float4 fxo_shader_fxo_precise_9096 = asfloat(r2.wwww) * (0.25f).xxxx;
    r2.y = asuint((fxo_shader_fxo_precise_9096)).y;
    precise float4 fxo_shader_fxo_precise_9209 = mad((-asfloat(r2.xxxx)), (0.5f).xxxx, asfloat(r1.wwww));
    r1.w = asuint((fxo_shader_fxo_precise_9209)).w;
    precise float4 fxo_shader_fxo_precise_9347 = asfloat(r1.xxxx) * asfloat(r3.zzzz);
    r1.x = asuint((fxo_shader_fxo_precise_9347)).x;
    r1.w = asuint((asfloat((asfloat(r1.wwww) < (0.0f).xxxx) ? 0xffffffffu : 0u))).w;
    precise float4 fxo_shader_fxo_precise_9550 = mad((-asfloat(r2.xxxx)), (0.5f).xxxx, asfloat(r6.wwww));
    r6.y = asuint((fxo_shader_fxo_precise_9550)).y;
    precise float4 fxo_shader_fxo_precise_9688 = mad((-asfloat(r2.xxxx)), (0.5f).xxxx, asfloat(r7.wwww));
    r6.x = asuint((fxo_shader_fxo_precise_9688)).x;
    r3.yz = asuint((asfloat((abs(asfloat(r6.yyxy)) >= asfloat(r2.yyyy)) ? 0xffffffffu : 0u))).yz;
    precise float4 fxo_shader_fxo_precise_9924 = mad((-asfloat(r1.zzzz)), (1.5f).xxxx, asfloat(r4.xxxx));
    r2.w = asuint((fxo_shader_fxo_precise_9924)).w;
    r4.x = asuint((asuint(asfloat(r3.yyyy)) != 0u ? asfloat(r4.xxxx) : asfloat(r2.wwww))).x;
    precise float4 fxo_shader_fxo_precise_10155 = mad((-asfloat(r3.xxxx)), (1.5f).xxxx, asfloat(r4.yyyy));
    r2.w = asuint((fxo_shader_fxo_precise_10155)).w;
    r4.z = asuint((asuint(asfloat(r3.yyyy)) != 0u ? asfloat(r4.yyyy) : asfloat(r2.wwww))).z;
    r4.yw = asuint((asfloat(~asuint(asfloat(r3.yyyz))))).yw;
    r2.w = asuint((asfloat(asuint(asfloat(r4.wwww)) | asuint(asfloat(r4.yyyy))))).w;
    precise float4 fxo_shader_fxo_precise_10534 = mad(asfloat(r1.zzzz), (1.5f).xxxx, asfloat(r5.xxxx));
    r3.w = asuint((fxo_shader_fxo_precise_10534)).w;
    r4.y = asuint((asuint(asfloat(r3.zzzz)) != 0u ? asfloat(r5.xxxx) : asfloat(r3.wwww))).y;
    precise float4 fxo_shader_fxo_precise_10764 = mad(asfloat(r3.xxxx), (1.5f).xxxx, asfloat(r5.yyyy));
    r3.w = asuint((fxo_shader_fxo_precise_10764)).w;
    r4.w = asuint((asuint(asfloat(r3.zzzz)) != 0u ? asfloat(r5.yyyy) : asfloat(r3.wwww))).w;
    if (asuint((asfloat(r2.wwww)).x) != 0u) {
        if (asuint((asfloat(r3.yyyy)).x) == 0u) {
            r5.xyzw = asuint((tex2Dlod(g_bbCopyMapSampler, float4(asfloat(r4.xzxx).xy, 0.0f, (0.0f).xxxx.x)).wxyz)).xyzw;
        }
        else {
            r5.x = asuint((asfloat(r6.yyyy))).x;
        }
        if (asuint((asfloat(r3.zzzz)).x) == 0u) {
            r6.xyzw = asuint((tex2Dlod(g_bbCopyMapSampler, float4(asfloat(r4.ywyy).xy, 0.0f, (0.0f).xxxx.x)).wxyz)).xyzw;
        }
        precise float4 fxo_shader_fxo_precise_11478 = mad((-asfloat(r2.xxxx)), (0.5f).xxxx, asfloat(r5.xxxx));
        r2.w = asuint((fxo_shader_fxo_precise_11478)).w;
        r6.y = asuint((asuint(asfloat(r3.yyyy)) != 0u ? asfloat(r5.xxxx) : asfloat(r2.wwww))).y;
        precise float4 fxo_shader_fxo_precise_11723 = mad((-asfloat(r2.xxxx)), (0.5f).xxxx, asfloat(r6.xxxx));
        r2.w = asuint((fxo_shader_fxo_precise_11723)).w;
        r6.x = asuint((asuint(asfloat(r3.zzzz)) != 0u ? asfloat(r6.xxxx) : asfloat(r2.wwww))).x;
        r3.yz = asuint((asfloat((abs(asfloat(r6.yyxy)) >= asfloat(r2.yyyy)) ? 0xffffffffu : 0u))).yz;
        precise float4 fxo_shader_fxo_precise_12070 = mad((-asfloat(r1.zzzz)), (2.0f).xxxx, asfloat(r4.xxxx));
        r2.w = asuint((fxo_shader_fxo_precise_12070)).w;
        r4.x = asuint((asuint(asfloat(r3.yyyy)) != 0u ? asfloat(r4.xxxx) : asfloat(r2.wwww))).x;
        precise float4 fxo_shader_fxo_precise_12315 = mad((-asfloat(r3.xxxx)), (2.0f).xxxx, asfloat(r4.zzzz));
        r2.w = asuint((fxo_shader_fxo_precise_12315)).w;
        r4.z = asuint((asuint(asfloat(r3.yyyy)) != 0u ? asfloat(r4.zzzz) : asfloat(r2.wwww))).z;
        r5.xy = asuint((asfloat(~asuint(asfloat(r3.yzyy))))).xy;
        r2.w = asuint((asfloat(asuint(asfloat(r5.yyyy)) | asuint(asfloat(r5.xxxx))))).w;
        precise float4 fxo_shader_fxo_precise_12714 = mad(asfloat(r1.zzzz), (2.0f).xxxx, asfloat(r4.yyyy));
        r3.w = asuint((fxo_shader_fxo_precise_12714)).w;
        r4.y = asuint((asuint(asfloat(r3.zzzz)) != 0u ? asfloat(r4.yyyy) : asfloat(r3.wwww))).y;
        precise float4 fxo_shader_fxo_precise_12956 = mad(asfloat(r3.xxxx), (2.0f).xxxx, asfloat(r4.wwww));
        r3.w = asuint((fxo_shader_fxo_precise_12956)).w;
        r4.w = asuint((asuint(asfloat(r3.zzzz)) != 0u ? asfloat(r4.wwww) : asfloat(r3.wwww))).w;
        if (asuint((asfloat(r2.wwww)).x) != 0u) {
            if (asuint((asfloat(r3.yyyy)).x) == 0u) {
                r5.xyzw = asuint((tex2Dlod(g_bbCopyMapSampler, float4(asfloat(r4.xzxx).xy, 0.0f, (0.0f).xxxx.x)).wxyz)).xyzw;
            }
            else {
                r5.x = asuint((asfloat(r6.yyyy))).x;
            }
            if (asuint((asfloat(r3.zzzz)).x) == 0u) {
                r6.xyzw = asuint((tex2Dlod(g_bbCopyMapSampler, float4(asfloat(r4.ywyy).xy, 0.0f, (0.0f).xxxx.x)).wxyz)).xyzw;
            }
            precise float4 fxo_shader_fxo_precise_13722 = mad((-asfloat(r2.xxxx)), (0.5f).xxxx, asfloat(r5.xxxx));
            r2.w = asuint((fxo_shader_fxo_precise_13722)).w;
            r6.y = asuint((asuint(asfloat(r3.yyyy)) != 0u ? asfloat(r5.xxxx) : asfloat(r2.wwww))).y;
            precise float4 fxo_shader_fxo_precise_13979 = mad((-asfloat(r2.xxxx)), (0.5f).xxxx, asfloat(r6.xxxx));
            r2.w = asuint((fxo_shader_fxo_precise_13979)).w;
            r6.x = asuint((asuint(asfloat(r3.zzzz)) != 0u ? asfloat(r6.xxxx) : asfloat(r2.wwww))).x;
            r3.yz = asuint((asfloat((abs(asfloat(r6.yyxy)) >= asfloat(r2.yyyy)) ? 0xffffffffu : 0u))).yz;
            precise float4 fxo_shader_fxo_precise_14342 = mad((-asfloat(r1.zzzz)), (4.0f).xxxx, asfloat(r4.xxxx));
            r2.w = asuint((fxo_shader_fxo_precise_14342)).w;
            r4.x = asuint((asuint(asfloat(r3.yyyy)) != 0u ? asfloat(r4.xxxx) : asfloat(r2.wwww))).x;
            precise float4 fxo_shader_fxo_precise_14599 = mad((-asfloat(r3.xxxx)), (4.0f).xxxx, asfloat(r4.zzzz));
            r2.w = asuint((fxo_shader_fxo_precise_14599)).w;
            r4.z = asuint((asuint(asfloat(r3.yyyy)) != 0u ? asfloat(r4.zzzz) : asfloat(r2.wwww))).z;
            r5.xy = asuint((asfloat(~asuint(asfloat(r3.yzyy))))).xy;
            r2.w = asuint((asfloat(asuint(asfloat(r5.yyyy)) | asuint(asfloat(r5.xxxx))))).w;
            precise float4 fxo_shader_fxo_precise_15018 = mad(asfloat(r1.zzzz), (4.0f).xxxx, asfloat(r4.yyyy));
            r3.w = asuint((fxo_shader_fxo_precise_15018)).w;
            r4.y = asuint((asuint(asfloat(r3.zzzz)) != 0u ? asfloat(r4.yyyy) : asfloat(r3.wwww))).y;
            precise float4 fxo_shader_fxo_precise_15272 = mad(asfloat(r3.xxxx), (4.0f).xxxx, asfloat(r4.wwww));
            r3.w = asuint((fxo_shader_fxo_precise_15272)).w;
            r4.w = asuint((asuint(asfloat(r3.zzzz)) != 0u ? asfloat(r4.wwww) : asfloat(r3.wwww))).w;
            if (asuint((asfloat(r2.wwww)).x) != 0u) {
                if (asuint((asfloat(r3.yyyy)).x) == 0u) {
                    r5.xyzw = asuint((tex2Dlod(g_bbCopyMapSampler, float4(asfloat(r4.xzxx).xy, 0.0f, (0.0f).xxxx.x)).wxyz)).xyzw;
                }
                else {
                    r5.x = asuint((asfloat(r6.yyyy))).x;
                }
                if (asuint((asfloat(r3.zzzz)).x) == 0u) {
                    r6.xyzw = asuint((tex2Dlod(g_bbCopyMapSampler, float4(asfloat(r4.ywyy).xy, 0.0f, (0.0f).xxxx.x)).wxyz)).xyzw;
                }
                precise float4 fxo_shader_fxo_precise_16090 = mad((-asfloat(r2.xxxx)), (0.5f).xxxx, asfloat(r5.xxxx));
                r2.w = asuint((fxo_shader_fxo_precise_16090)).w;
                r6.y = asuint((asuint(asfloat(r3.yyyy)) != 0u ? asfloat(r5.xxxx) : asfloat(r2.wwww))).y;
                precise float4 fxo_shader_fxo_precise_16359 = mad((-asfloat(r2.xxxx)), (0.5f).xxxx, asfloat(r6.xxxx));
                r2.x = asuint((fxo_shader_fxo_precise_16359)).x;
                r6.x = asuint((asuint(asfloat(r3.zzzz)) != 0u ? asfloat(r6.xxxx) : asfloat(r2.xxxx))).x;
                r2.xy = asuint((asfloat((abs(asfloat(r6.yxyy)) >= asfloat(r2.yyyy)) ? 0xffffffffu : 0u))).xy;
                precise float4 fxo_shader_fxo_precise_16738 = mad((-asfloat(r1.zzzz)), (12.0f).xxxx, asfloat(r4.xxxx));
                r2.w = asuint((fxo_shader_fxo_precise_16738)).w;
                r4.x = asuint((asuint(asfloat(r2.xxxx)) != 0u ? asfloat(r4.xxxx) : asfloat(r2.wwww))).x;
                precise float4 fxo_shader_fxo_precise_17007 = mad((-asfloat(r3.xxxx)), (12.0f).xxxx, asfloat(r4.zzzz));
                r2.w = asuint((fxo_shader_fxo_precise_17007)).w;
                r4.z = asuint((asuint(asfloat(r2.xxxx)) != 0u ? asfloat(r4.zzzz) : asfloat(r2.wwww))).z;
                precise float4 fxo_shader_fxo_precise_17276 = mad(asfloat(r1.zzzz), (12.0f).xxxx, asfloat(r4.yyyy));
                r1.z = asuint((fxo_shader_fxo_precise_17276)).z;
                r4.y = asuint((asuint(asfloat(r2.yyyy)) != 0u ? asfloat(r4.yyyy) : asfloat(r1.zzzz))).y;
                precise float4 fxo_shader_fxo_precise_17542 = mad(asfloat(r3.xxxx), (12.0f).xxxx, asfloat(r4.wwww));
                r1.z = asuint((fxo_shader_fxo_precise_17542)).z;
                r4.w = asuint((asuint(asfloat(r2.yyyy)) != 0u ? asfloat(r4.wwww) : asfloat(r1.zzzz))).w;
            }
        }
    }
    precise float4 fxo_shader_fxo_precise_17838 = mad(asfloat(r0.xxxx), float4(g_DRRParams.x, g_DRRParams.y, g_DRRParams.z, g_DRRParams.w).xxxx, (-asfloat(r4.xxxx)));
    r1.z = asuint((fxo_shader_fxo_precise_17838)).z;
    precise float4 fxo_shader_fxo_precise_18038 = mad((-asfloat(r0.xxxx)), float4(g_DRRParams.x, g_DRRParams.y, g_DRRParams.z, g_DRRParams.w).xxxx, asfloat(r4.yyyy));
    r0.x = asuint((fxo_shader_fxo_precise_18038)).x;
    precise float4 fxo_shader_fxo_precise_18238 = mad(asfloat(r0.yyyy), float4(g_DRRParams.x, g_DRRParams.y, g_DRRParams.z, g_DRRParams.w).yyyy, (-asfloat(r4.zzzz)));
    r2.x = asuint((fxo_shader_fxo_precise_18238)).x;
    r1.z = asuint((asuint(asfloat(r1.yyyy)) != 0u ? asfloat(r1.zzzz) : asfloat(r2.xxxx))).z;
    precise float4 fxo_shader_fxo_precise_18531 = mad((-asfloat(r0.yyyy)), float4(g_DRRParams.x, g_DRRParams.y, g_DRRParams.z, g_DRRParams.w).yyyy, asfloat(r4.wwww));
    r0.y = asuint((fxo_shader_fxo_precise_18531)).y;
    r0.x = asuint((asuint(asfloat(r1.yyyy)) != 0u ? asfloat(r0.xxxx) : asfloat(r0.yyyy))).x;
    r2.xy = asuint((asfloat((asfloat(r6.yxyy) < float4(0.0f, 0.0f, 0.0f, 0.0f)) ? 0xffffffffu : 0u))).xy;
    precise float4 fxo_shader_fxo_precise_18930 = asfloat(r1.zzzz) + asfloat(r0.xxxx);
    r0.y = asuint((fxo_shader_fxo_precise_18930)).y;
    r2.xy = asuint((asfloat((asint(asfloat(r1.wwww)) != asint(asfloat(r2.xyxx))) ? 0xffffffffu : 0u))).xy;
    precise float4 fxo_shader_fxo_precise_19157 = float4(1.0f, 1.0f, 1.0f, 1.0f) / asfloat(r0.yyyy);
    r0.y = asuint((fxo_shader_fxo_precise_19157)).y;
    r1.w = asuint((asfloat((asfloat(r1.zzzz) < asfloat(r0.xxxx)) ? 0xffffffffu : 0u))).w;
    r0.x = asuint((min(asfloat(r0.xxxx), asfloat(r1.zzzz)))).x;
    r1.z = asuint((asuint(asfloat(r1.wwww)) != 0u ? asfloat(r2.xxxx) : asfloat(r2.yyyy))).z;
    precise float4 fxo_shader_fxo_precise_19538 = asfloat(r1.xxxx) * asfloat(r1.xxxx);
    r1.x = asuint((fxo_shader_fxo_precise_19538)).x;
    precise float4 fxo_shader_fxo_precise_19658 = mad(asfloat(r0.xxxx), (-asfloat(r0.yyyy)), (0.5f).xxxx);
    r0.x = asuint((fxo_shader_fxo_precise_19658)).x;
    precise float4 fxo_shader_fxo_precise_19798 = asfloat(r1.xxxx) * (0.25f).xxxx;
    r0.y = asuint((fxo_shader_fxo_precise_19798)).y;
    r0.x = (r0.xxxx & r1.zzzz).x;
    r0.x = asuint((max(asfloat(r0.yyyy), asfloat(r0.xxxx)))).x;
    precise float4 fxo_shader_fxo_precise_20011 = mad(asfloat(r0.xxxx), asfloat(r2.zzzz), asfloat(r0.zwzz));
    r0.xy = asuint((fxo_shader_fxo_precise_20011)).xy;
    r2.xy = asuint((asuint(asfloat(r1.yyyy)) != 0u ? asfloat(r0.zyzz) : asfloat(r0.xwxx))).xy;
    r0.xyzw = asuint((tex2Dlod(g_bbCopyMapSampler, float4(asfloat(r2.xyxx).xy, 0.0f, (0.0f).xxxx.x)).xyzw)).xyzw;
    o0.xyz = (asfloat(r0.xyzx)).xyz;
    o0.w = ((1.0f).xxxx).w;
    output.sv_target0 = o0.xyzw;
    return output;
}

technique fxaa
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

