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
float4 g_maskTextureDRRParams;
float4 g_halfResTextureDRRParams;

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
selection int g_usageMask = 0 : [0, 1, 2, 3];
selection bool g_writeDepth = false : [true, false];
selection bool g_useBilinearWeights = true : [true, false];
selection bool g_useBilateralUpscale = true : [true, false];
selection bool g_processOnlyOpaque = true : [true, false];
selection bool g_useMaskRT = false : [true, false];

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
Texture2D g_maskTexture;
Texture2D g_halfResTexture;

sampler g_halfResTexturePOINTSampler = sampler_state
{
    Texture = g_halfResTexture;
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

sampler g_halfResTextureLINEARSampler = sampler_state
{
    Texture = g_halfResTexture;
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

sampler g_maskTextureLINEARSampler = sampler_state
{
    Texture = g_maskTexture;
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

PS_OUTPUT fxo_entry1(VS_OUTPUT input, uniform int fxo_selection0, uniform bool fxo_selection1, uniform bool fxo_selection2, uniform bool fxo_selection3, uniform bool fxo_selection4)
{
    PS_OUTPUT output;
    float4 v0 = 0;
    float4 v1 = 0;
    float4 v2 = 0;
    float4 o0 = 0;
    uint4 r0 = 0u;
    if (fxo_selection4 == true) {
        if (fxo_selection3 == true) {
            if (fxo_selection2 == true) {
                if (fxo_selection1 == true) {
                    if (fxo_selection0 == 0) {
                        uint4 r1 = 0u;
                        uint4 r2 = 0u;
                        uint4 r3 = 0u;
                        uint4 r4 = 0u;
                        uint4 r5 = 0u;
                        uint4 r6 = 0u;
                        static const float4 fxo_icb_1[4] =
                        {
                            asfloat(uint4(1058013184u, 1044381696u, 1044381696u, 1031798784u)),
                            asfloat(uint4(1044381696u, 1058013184u, 1031798784u, 1044381696u)),
                            asfloat(uint4(1044381696u, 1031798784u, 1058013184u, 1044381696u)),
                            asfloat(uint4(1031798784u, 1044381696u, 1044381696u, 1058013184u))
                        };

                        v0.xyzw = input.sv_position0;
                        v1.xyz = input.texcoord0;
                        v2.xy = input.texcoord1;

                        precise float4 fxo_shader_fxo_precise_0 = (-float4(g_maskTextureDRRParams.x, g_maskTextureDRRParams.y, g_maskTextureDRRParams.z, g_maskTextureDRRParams.w).zwzz) + float4(1.0f, 1.0f, 0.0f, 0.0f);
                        r0.xy = asuint((fxo_shader_fxo_precise_0)).xy;
                        r0.xy = asuint((min(asfloat(r0.xyxx), v2.xyxx))).xy;
                        precise float4 fxo_shader_fxo_precise_283 = asfloat(r0.xyxx) * float4(g_maskTextureDRRParams.x, g_maskTextureDRRParams.y, g_maskTextureDRRParams.z, g_maskTextureDRRParams.w).xyxx;
                        r0.xy = asuint((fxo_shader_fxo_precise_283)).xy;
                        r0.xyzw = asuint((tex2Dlod(g_maskTextureLINEARSampler, float4(asfloat(r0.xyxx).xy, 0.0f, (0.0f).xxxx.x)).xyzw)).xyzw;
                        precise float4 fxo_shader_fxo_precise_621 = asfloat(r0.wwww) + (-0.01f).xxxx;
                        r0.x = asuint((fxo_shader_fxo_precise_621)).x;
                        r0.x = asuint((asfloat((asfloat(r0.xxxx) < (0.0f).xxxx) ? 0xffffffffu : 0u))).x;
                        if (asuint((asfloat(r0.xxxx)).x) != 0u) {
                            discard;
                        }
                        precise float4 fxo_shader_fxo_precise_884 = mad(v2.xyxx, float4(g_screen.x, g_screen.y, g_screen.z, g_screen.w).xyxx, float4(1.0f, 1.0f, 0.0f, 0.0f));
                        r0.xy = asuint((fxo_shader_fxo_precise_884)).xy;
                        precise float4 fxo_shader_fxo_precise_1069 = asfloat(r0.xyxx) * float4(0.5f, 0.5f, 0.0f, 0.0f);
                        r0.xy = asuint((fxo_shader_fxo_precise_1069)).xy;
                        r0.xy = asuint((frac(asfloat(r0.xyxx)))).xy;
                        precise float4 fxo_shader_fxo_precise_1252 = asfloat(r0.xyxx) + asfloat(r0.xyxx);
                        r0.xy = asuint((fxo_shader_fxo_precise_1252)).xy;
                        r0.xy = asuint((floor(asfloat(r0.xyxx)))).xy;
                        precise float4 fxo_shader_fxo_precise_1422 = mad(asfloat(r0.yyyy), (2.0f).xxxx, asfloat(r0.xxxx));
                        r0.x = asuint((fxo_shader_fxo_precise_1422)).x;
                        r0.x = asuint((asfloat(int4(asfloat(r0.xxxx))))).x;
                        r0.yz = asuint((saturate(v2.xxyx))).yz;
                        precise float4 fxo_shader_fxo_precise_1657 = asfloat(r0.yyzy) * float4(g_DRRParams.x, g_DRRParams.y, g_DRRParams.z, g_DRRParams.w).xxyx;
                        r0.yz = asuint((fxo_shader_fxo_precise_1657)).yz;
                        r1.xyzw = asuint((tex2Dlod(g_hierarchicalZMapSampler, float4(asfloat(r0.yzyy).xy, 0.0f, (0.0f).xxxx.x)).xyzw)).xyzw;
                        precise float4 fxo_shader_fxo_precise_1953 = mad(float4(g_screen.x, g_screen.y, g_screen.z, g_screen.w).zwzw, float4(1.0f, 1.0f, -1.0f, -1.0f), v2.xyxy);
                        r2.xyzw = asuint((fxo_shader_fxo_precise_1953)).xyzw;
                        r3.xyzw = asuint((saturate(asfloat(r2.zwxw)))).xyzw;
                        r2.xyzw = asuint((saturate(asfloat(r2.zyxy)))).xyzw;
                        precise float4 fxo_shader_fxo_precise_2261 = asfloat(r3.xyzw) * float4(g_DRRParams.x, g_DRRParams.y, g_DRRParams.z, g_DRRParams.w).xyxy;
                        r4.xyzw = asuint((fxo_shader_fxo_precise_2261)).xyzw;
                        precise float4 fxo_shader_fxo_precise_2440 = asfloat(r3.xyzw) * float4(g_halfResTextureDRRParams.x, g_halfResTextureDRRParams.y, g_halfResTextureDRRParams.z, g_halfResTextureDRRParams.w).xyxy;
                        r3.xyzw = asuint((fxo_shader_fxo_precise_2440)).xyzw;
                        r5.xyzw = asuint((tex2Dlod(g_hierarchicalZMapSampler, float4(asfloat(r4.xyxx).xy, 0.0f, (1.0f).xxxx.x)).xyzw)).xyzw;
                        r4.xyzw = asuint((tex2Dlod(g_hierarchicalZMapSampler, float4(asfloat(r4.zwzz).xy, 0.0f, (1.0f).xxxx.x)).xyzw)).xyzw;
                        r4.y = asuint((abs(asfloat(r4.xxxx)))).y;
                        r4.x = asuint((abs(asfloat(r5.xxxx)))).x;
                        precise float4 fxo_shader_fxo_precise_3009 = asfloat(r2.xyzw) * float4(g_DRRParams.x, g_DRRParams.y, g_DRRParams.z, g_DRRParams.w).xyxy;
                        r5.xyzw = asuint((fxo_shader_fxo_precise_3009)).xyzw;
                        precise float4 fxo_shader_fxo_precise_3188 = asfloat(r2.xyzw) * float4(g_halfResTextureDRRParams.x, g_halfResTextureDRRParams.y, g_halfResTextureDRRParams.z, g_halfResTextureDRRParams.w).xyxy;
                        r2.xyzw = asuint((fxo_shader_fxo_precise_3188)).xyzw;
                        r6.xyzw = asuint((tex2Dlod(g_hierarchicalZMapSampler, float4(asfloat(r5.xyxx).xy, 0.0f, (1.0f).xxxx.x)).xyzw)).xyzw;
                        r5.xyzw = asuint((tex2Dlod(g_hierarchicalZMapSampler, float4(asfloat(r5.zwzz).xy, 0.0f, (1.0f).xxxx.x)).xyzw)).xyzw;
                        r4.w = asuint((abs(asfloat(r5.xxxx)))).w;
                        r4.z = asuint((abs(asfloat(r6.xxxx)))).z;
                        precise float4 fxo_shader_fxo_precise_3757 = abs(asfloat(r1.xxxx)) + (-asfloat(r4.xyzw));
                        r4.xyzw = asuint((fxo_shader_fxo_precise_3757)).xyzw;
                        precise float4 fxo_shader_fxo_precise_3889 = abs(asfloat(r1.xxxx)) * (4.0f).xxxx;
                        r0.y = asuint((fxo_shader_fxo_precise_3889)).y;
                        r0.y = asuint((min(asfloat(r0.yyyy), (1.0f).xxxx))).y;
                        r0.y = asuint((rsqrt(asfloat(r0.yyyy)))).y;
                        precise float4 fxo_shader_fxo_precise_4114 = float4(1.0f, 1.0f, 1.0f, 1.0f) / asfloat(r0.yyyy);
                        o0.w = (fxo_shader_fxo_precise_4114).w;
                        precise float4 fxo_shader_fxo_precise_4238 = abs(asfloat(r4.xyzw)) + float4(1e-07f, 1e-07f, 1e-07f, 1e-07f);
                        r1.xyzw = asuint((fxo_shader_fxo_precise_4238)).xyzw;
                        precise float4 fxo_shader_fxo_precise_4381 = float4(1.0f, 1.0f, 1.0f, 1.0f) / asfloat(r1.xyzw);
                        r1.xyzw = asuint((fxo_shader_fxo_precise_4381)).xyzw;
                        precise float4 fxo_shader_fxo_precise_4519 = asfloat(r1.xyzw) * fxo_icb_1[asuint((asfloat(r0.xxxx)).x)].xyzw;
                        r0.xyzw = asuint((fxo_shader_fxo_precise_4519)).xyzw;
                        r1.xyzw = asuint((tex2Dlod(g_halfResTexturePOINTSampler, float4(asfloat(r3.xyxx).xy, 0.0f, (0.0f).xxxx.x)).xyzw)).xyzw;
                        r3.xyzw = asuint((tex2Dlod(g_halfResTexturePOINTSampler, float4(asfloat(r3.zwzz).xy, 0.0f, (0.0f).xxxx.x)).xyzw)).xyzw;
                        r1.y = asuint((asfloat(r3.xxxx))).y;
                        r3.xyzw = asuint((tex2Dlod(g_halfResTexturePOINTSampler, float4(asfloat(r2.xyxx).xy, 0.0f, (0.0f).xxxx.x)).xyzw)).xyzw;
                        r2.xyzw = asuint((tex2Dlod(g_halfResTexturePOINTSampler, float4(asfloat(r2.zwzz).xy, 0.0f, (0.0f).xxxx.x)).xyzw)).xyzw;
                        r1.w = asuint((asfloat(r2.xxxx))).w;
                        r1.z = asuint((asfloat(r3.xxxx))).z;
                        precise float4 fxo_shader_fxo_precise_5290 = asfloat(r0.xyzw) * asfloat(r1.xyzw);
                        r1.xyzw = asuint((fxo_shader_fxo_precise_5290)).xyzw;
                        r0.x = asuint((dot(asfloat(r0.xyzw).xyzw, float4(1.0f, 1.0f, 1.0f, 1.0f).xyzw).xxxx)).x;
                        r0.y = asuint((dot(asfloat(r1.xyzw).xyzw, float4(1.0f, 1.0f, 1.0f, 1.0f).xyzw).xxxx)).y;
                    }
                    else if (fxo_selection0 == 1) {
                        uint4 r1 = 0u;
                        uint4 r2 = 0u;
                        uint4 r3 = 0u;
                        uint4 r4 = 0u;
                        uint4 r5 = 0u;
                        uint4 r6 = 0u;
                        static const float4 fxo_icb_2[4] =
                        {
                            asfloat(uint4(1058013184u, 1044381696u, 1044381696u, 1031798784u)),
                            asfloat(uint4(1044381696u, 1058013184u, 1031798784u, 1044381696u)),
                            asfloat(uint4(1044381696u, 1031798784u, 1058013184u, 1044381696u)),
                            asfloat(uint4(1031798784u, 1044381696u, 1044381696u, 1058013184u))
                        };

                        v0.xyzw = input.sv_position0;
                        v1.xyz = input.texcoord0;
                        v2.xy = input.texcoord1;

                        precise float4 fxo_shader_fxo_precise_0 = (-float4(g_maskTextureDRRParams.x, g_maskTextureDRRParams.y, g_maskTextureDRRParams.z, g_maskTextureDRRParams.w).zwzz) + float4(1.0f, 1.0f, 0.0f, 0.0f);
                        r0.xy = asuint((fxo_shader_fxo_precise_0)).xy;
                        r0.xy = asuint((min(asfloat(r0.xyxx), v2.xyxx))).xy;
                        precise float4 fxo_shader_fxo_precise_283 = asfloat(r0.xyxx) * float4(g_maskTextureDRRParams.x, g_maskTextureDRRParams.y, g_maskTextureDRRParams.z, g_maskTextureDRRParams.w).xyxx;
                        r0.xy = asuint((fxo_shader_fxo_precise_283)).xy;
                        r0.xyzw = asuint((tex2Dlod(g_maskTextureLINEARSampler, float4(asfloat(r0.xyxx).xy, 0.0f, (0.0f).xxxx.x)).xyzw)).xyzw;
                        precise float4 fxo_shader_fxo_precise_621 = asfloat(r0.wwww) + (-0.01f).xxxx;
                        r0.x = asuint((fxo_shader_fxo_precise_621)).x;
                        r0.x = asuint((asfloat((asfloat(r0.xxxx) < (0.0f).xxxx) ? 0xffffffffu : 0u))).x;
                        if (asuint((asfloat(r0.xxxx)).x) != 0u) {
                            discard;
                        }
                        precise float4 fxo_shader_fxo_precise_884 = mad(v2.xyxx, float4(g_screen.x, g_screen.y, g_screen.z, g_screen.w).xyxx, float4(1.0f, 1.0f, 0.0f, 0.0f));
                        r0.xy = asuint((fxo_shader_fxo_precise_884)).xy;
                        precise float4 fxo_shader_fxo_precise_1069 = asfloat(r0.xyxx) * float4(0.5f, 0.5f, 0.0f, 0.0f);
                        r0.xy = asuint((fxo_shader_fxo_precise_1069)).xy;
                        r0.xy = asuint((frac(asfloat(r0.xyxx)))).xy;
                        precise float4 fxo_shader_fxo_precise_1252 = asfloat(r0.xyxx) + asfloat(r0.xyxx);
                        r0.xy = asuint((fxo_shader_fxo_precise_1252)).xy;
                        r0.xy = asuint((floor(asfloat(r0.xyxx)))).xy;
                        precise float4 fxo_shader_fxo_precise_1422 = mad(asfloat(r0.yyyy), (2.0f).xxxx, asfloat(r0.xxxx));
                        r0.x = asuint((fxo_shader_fxo_precise_1422)).x;
                        r0.x = asuint((asfloat(int4(asfloat(r0.xxxx))))).x;
                        r0.yz = asuint((saturate(v2.xxyx))).yz;
                        precise float4 fxo_shader_fxo_precise_1657 = asfloat(r0.yyzy) * float4(g_DRRParams.x, g_DRRParams.y, g_DRRParams.z, g_DRRParams.w).xxyx;
                        r0.yz = asuint((fxo_shader_fxo_precise_1657)).yz;
                        r1.xyzw = asuint((tex2Dlod(g_hierarchicalZMapSampler, float4(asfloat(r0.yzyy).xy, 0.0f, (0.0f).xxxx.x)).xyzw)).xyzw;
                        precise float4 fxo_shader_fxo_precise_1953 = mad(float4(g_screen.x, g_screen.y, g_screen.z, g_screen.w).zwzw, float4(1.0f, 1.0f, -1.0f, -1.0f), v2.xyxy);
                        r2.xyzw = asuint((fxo_shader_fxo_precise_1953)).xyzw;
                        r3.xyzw = asuint((saturate(asfloat(r2.zwxw)))).xyzw;
                        r2.xyzw = asuint((saturate(asfloat(r2.zyxy)))).xyzw;
                        precise float4 fxo_shader_fxo_precise_2261 = asfloat(r3.xyzw) * float4(g_DRRParams.x, g_DRRParams.y, g_DRRParams.z, g_DRRParams.w).xyxy;
                        r4.xyzw = asuint((fxo_shader_fxo_precise_2261)).xyzw;
                        precise float4 fxo_shader_fxo_precise_2440 = asfloat(r3.xyzw) * float4(g_halfResTextureDRRParams.x, g_halfResTextureDRRParams.y, g_halfResTextureDRRParams.z, g_halfResTextureDRRParams.w).xyxy;
                        r3.xyzw = asuint((fxo_shader_fxo_precise_2440)).xyzw;
                        r5.xyzw = asuint((tex2Dlod(g_hierarchicalZMapSampler, float4(asfloat(r4.xyxx).xy, 0.0f, (1.0f).xxxx.x)).xyzw)).xyzw;
                        r4.xyzw = asuint((tex2Dlod(g_hierarchicalZMapSampler, float4(asfloat(r4.zwzz).xy, 0.0f, (1.0f).xxxx.x)).xyzw)).xyzw;
                        r4.y = asuint((abs(asfloat(r4.xxxx)))).y;
                        r4.x = asuint((abs(asfloat(r5.xxxx)))).x;
                        precise float4 fxo_shader_fxo_precise_3009 = asfloat(r2.xyzw) * float4(g_DRRParams.x, g_DRRParams.y, g_DRRParams.z, g_DRRParams.w).xyxy;
                        r5.xyzw = asuint((fxo_shader_fxo_precise_3009)).xyzw;
                        precise float4 fxo_shader_fxo_precise_3188 = asfloat(r2.xyzw) * float4(g_halfResTextureDRRParams.x, g_halfResTextureDRRParams.y, g_halfResTextureDRRParams.z, g_halfResTextureDRRParams.w).xyxy;
                        r2.xyzw = asuint((fxo_shader_fxo_precise_3188)).xyzw;
                        r6.xyzw = asuint((tex2Dlod(g_hierarchicalZMapSampler, float4(asfloat(r5.xyxx).xy, 0.0f, (1.0f).xxxx.x)).xyzw)).xyzw;
                        r5.xyzw = asuint((tex2Dlod(g_hierarchicalZMapSampler, float4(asfloat(r5.zwzz).xy, 0.0f, (1.0f).xxxx.x)).xyzw)).xyzw;
                        r4.w = asuint((abs(asfloat(r5.xxxx)))).w;
                        r4.z = asuint((abs(asfloat(r6.xxxx)))).z;
                        precise float4 fxo_shader_fxo_precise_3757 = abs(asfloat(r1.xxxx)) + (-asfloat(r4.xyzw));
                        r4.xyzw = asuint((fxo_shader_fxo_precise_3757)).xyzw;
                        precise float4 fxo_shader_fxo_precise_3889 = abs(asfloat(r1.xxxx)) * (4.0f).xxxx;
                        r0.y = asuint((fxo_shader_fxo_precise_3889)).y;
                        r0.y = asuint((min(asfloat(r0.yyyy), (1.0f).xxxx))).y;
                        r0.y = asuint((rsqrt(asfloat(r0.yyyy)))).y;
                        precise float4 fxo_shader_fxo_precise_4114 = float4(1.0f, 1.0f, 1.0f, 1.0f) / asfloat(r0.yyyy);
                        o0.w = (fxo_shader_fxo_precise_4114).w;
                        precise float4 fxo_shader_fxo_precise_4238 = abs(asfloat(r4.xyzw)) + float4(1e-07f, 1e-07f, 1e-07f, 1e-07f);
                        r1.xyzw = asuint((fxo_shader_fxo_precise_4238)).xyzw;
                        precise float4 fxo_shader_fxo_precise_4381 = float4(1.0f, 1.0f, 1.0f, 1.0f) / asfloat(r1.xyzw);
                        r1.xyzw = asuint((fxo_shader_fxo_precise_4381)).xyzw;
                        precise float4 fxo_shader_fxo_precise_4519 = asfloat(r1.xyzw) * fxo_icb_2[asuint((asfloat(r0.xxxx)).x)].xyzw;
                        r0.xyzw = asuint((fxo_shader_fxo_precise_4519)).xyzw;
                        r1.xyzw = asuint((tex2Dlod(g_halfResTexturePOINTSampler, float4(asfloat(r3.xyxx).xy, 0.0f, (0.0f).xxxx.x)).yxzw)).xyzw;
                        r3.xyzw = asuint((tex2Dlod(g_halfResTexturePOINTSampler, float4(asfloat(r3.zwzz).xy, 0.0f, (0.0f).xxxx.x)).xyzw)).xyzw;
                        r4.x = asuint((asfloat(r1.yyyy))).x;
                        r4.y = asuint((asfloat(r3.xxxx))).y;
                        r1.y = asuint((asfloat(r3.yyyy))).y;
                        r3.xyzw = asuint((tex2Dlod(g_halfResTexturePOINTSampler, float4(asfloat(r2.xyxx).xy, 0.0f, (0.0f).xxxx.x)).xyzw)).xyzw;
                        r2.xyzw = asuint((tex2Dlod(g_halfResTexturePOINTSampler, float4(asfloat(r2.zwzz).xy, 0.0f, (0.0f).xxxx.x)).xyzw)).xyzw;
                        r4.z = asuint((asfloat(r3.xxxx))).z;
                        r1.z = asuint((asfloat(r3.yyyy))).z;
                        r4.w = asuint((asfloat(r2.xxxx))).w;
                        r1.w = asuint((asfloat(r2.yyyy))).w;
                        precise float4 fxo_shader_fxo_precise_5454 = asfloat(r0.xyzw) * asfloat(r1.xyzw);
                        r1.xyzw = asuint((fxo_shader_fxo_precise_5454)).xyzw;
                        r1.y = asuint((dot(asfloat(r1.xyzw).xyzw, float4(1.0f, 1.0f, 1.0f, 1.0f).xyzw).xxxx)).y;
                        precise float4 fxo_shader_fxo_precise_5671 = asfloat(r0.xyzw) * asfloat(r4.xyzw);
                        r2.xyzw = asuint((fxo_shader_fxo_precise_5671)).xyzw;
                        r0.x = asuint((dot(asfloat(r0.xyzw).xyzw, float4(1.0f, 1.0f, 1.0f, 1.0f).xyzw).xxxx)).x;
                        r1.x = asuint((dot(asfloat(r2.xyzw).xyzw, float4(1.0f, 1.0f, 1.0f, 1.0f).xyzw).xxxx)).x;
                        r1.z = asuint(((0.0f).xxxx)).z;
                        precise float4 fxo_shader_fxo_precise_6017 = asfloat(r1.xyzx) / asfloat(r0.xxxx);
                        o0.xyz = (fxo_shader_fxo_precise_6017).xyz;
                    }
                    else if (fxo_selection0 == 2) {
                        uint4 r1 = 0u;
                        uint4 r2 = 0u;
                        uint4 r3 = 0u;
                        uint4 r4 = 0u;
                        uint4 r5 = 0u;
                        uint4 r6 = 0u;
                        static const float4 fxo_icb_3[4] =
                        {
                            asfloat(uint4(1058013184u, 1044381696u, 1044381696u, 1031798784u)),
                            asfloat(uint4(1044381696u, 1058013184u, 1031798784u, 1044381696u)),
                            asfloat(uint4(1044381696u, 1031798784u, 1058013184u, 1044381696u)),
                            asfloat(uint4(1031798784u, 1044381696u, 1044381696u, 1058013184u))
                        };

                        v0.xyzw = input.sv_position0;
                        v1.xyz = input.texcoord0;
                        v2.xy = input.texcoord1;

                        precise float4 fxo_shader_fxo_precise_0 = (-float4(g_maskTextureDRRParams.x, g_maskTextureDRRParams.y, g_maskTextureDRRParams.z, g_maskTextureDRRParams.w).zwzz) + float4(1.0f, 1.0f, 0.0f, 0.0f);
                        r0.xy = asuint((fxo_shader_fxo_precise_0)).xy;
                        r0.xy = asuint((min(asfloat(r0.xyxx), v2.xyxx))).xy;
                        precise float4 fxo_shader_fxo_precise_283 = asfloat(r0.xyxx) * float4(g_maskTextureDRRParams.x, g_maskTextureDRRParams.y, g_maskTextureDRRParams.z, g_maskTextureDRRParams.w).xyxx;
                        r0.xy = asuint((fxo_shader_fxo_precise_283)).xy;
                        r0.xyzw = asuint((tex2Dlod(g_maskTextureLINEARSampler, float4(asfloat(r0.xyxx).xy, 0.0f, (0.0f).xxxx.x)).xyzw)).xyzw;
                        precise float4 fxo_shader_fxo_precise_621 = asfloat(r0.wwww) + (-0.01f).xxxx;
                        r0.x = asuint((fxo_shader_fxo_precise_621)).x;
                        r0.x = asuint((asfloat((asfloat(r0.xxxx) < (0.0f).xxxx) ? 0xffffffffu : 0u))).x;
                        if (asuint((asfloat(r0.xxxx)).x) != 0u) {
                            discard;
                        }
                        precise float4 fxo_shader_fxo_precise_884 = mad(v2.xyxx, float4(g_screen.x, g_screen.y, g_screen.z, g_screen.w).xyxx, float4(1.0f, 1.0f, 0.0f, 0.0f));
                        r0.xy = asuint((fxo_shader_fxo_precise_884)).xy;
                        precise float4 fxo_shader_fxo_precise_1069 = asfloat(r0.xyxx) * float4(0.5f, 0.5f, 0.0f, 0.0f);
                        r0.xy = asuint((fxo_shader_fxo_precise_1069)).xy;
                        r0.xy = asuint((frac(asfloat(r0.xyxx)))).xy;
                        precise float4 fxo_shader_fxo_precise_1252 = asfloat(r0.xyxx) + asfloat(r0.xyxx);
                        r0.xy = asuint((fxo_shader_fxo_precise_1252)).xy;
                        r0.xy = asuint((floor(asfloat(r0.xyxx)))).xy;
                        precise float4 fxo_shader_fxo_precise_1422 = mad(asfloat(r0.yyyy), (2.0f).xxxx, asfloat(r0.xxxx));
                        r0.x = asuint((fxo_shader_fxo_precise_1422)).x;
                        r0.x = asuint((asfloat(int4(asfloat(r0.xxxx))))).x;
                        r0.yz = asuint((saturate(v2.xxyx))).yz;
                        precise float4 fxo_shader_fxo_precise_1657 = asfloat(r0.yyzy) * float4(g_DRRParams.x, g_DRRParams.y, g_DRRParams.z, g_DRRParams.w).xxyx;
                        r0.yz = asuint((fxo_shader_fxo_precise_1657)).yz;
                        r1.xyzw = asuint((tex2Dlod(g_hierarchicalZMapSampler, float4(asfloat(r0.yzyy).xy, 0.0f, (0.0f).xxxx.x)).xyzw)).xyzw;
                        precise float4 fxo_shader_fxo_precise_1953 = mad(float4(g_screen.x, g_screen.y, g_screen.z, g_screen.w).zwzw, float4(1.0f, 1.0f, -1.0f, -1.0f), v2.xyxy);
                        r2.xyzw = asuint((fxo_shader_fxo_precise_1953)).xyzw;
                        r3.xyzw = asuint((saturate(asfloat(r2.zwxw)))).xyzw;
                        r2.xyzw = asuint((saturate(asfloat(r2.zyxy)))).xyzw;
                        precise float4 fxo_shader_fxo_precise_2261 = asfloat(r3.xyzw) * float4(g_DRRParams.x, g_DRRParams.y, g_DRRParams.z, g_DRRParams.w).xyxy;
                        r4.xyzw = asuint((fxo_shader_fxo_precise_2261)).xyzw;
                        precise float4 fxo_shader_fxo_precise_2440 = asfloat(r3.xyzw) * float4(g_halfResTextureDRRParams.x, g_halfResTextureDRRParams.y, g_halfResTextureDRRParams.z, g_halfResTextureDRRParams.w).xyxy;
                        r3.xyzw = asuint((fxo_shader_fxo_precise_2440)).xyzw;
                        r5.xyzw = asuint((tex2Dlod(g_hierarchicalZMapSampler, float4(asfloat(r4.xyxx).xy, 0.0f, (1.0f).xxxx.x)).xyzw)).xyzw;
                        r4.xyzw = asuint((tex2Dlod(g_hierarchicalZMapSampler, float4(asfloat(r4.zwzz).xy, 0.0f, (1.0f).xxxx.x)).xyzw)).xyzw;
                        r4.y = asuint((abs(asfloat(r4.xxxx)))).y;
                        r4.x = asuint((abs(asfloat(r5.xxxx)))).x;
                        precise float4 fxo_shader_fxo_precise_3009 = asfloat(r2.xyzw) * float4(g_DRRParams.x, g_DRRParams.y, g_DRRParams.z, g_DRRParams.w).xyxy;
                        r5.xyzw = asuint((fxo_shader_fxo_precise_3009)).xyzw;
                        precise float4 fxo_shader_fxo_precise_3188 = asfloat(r2.xyzw) * float4(g_halfResTextureDRRParams.x, g_halfResTextureDRRParams.y, g_halfResTextureDRRParams.z, g_halfResTextureDRRParams.w).xyxy;
                        r2.xyzw = asuint((fxo_shader_fxo_precise_3188)).xyzw;
                        r6.xyzw = asuint((tex2Dlod(g_hierarchicalZMapSampler, float4(asfloat(r5.xyxx).xy, 0.0f, (1.0f).xxxx.x)).xyzw)).xyzw;
                        r5.xyzw = asuint((tex2Dlod(g_hierarchicalZMapSampler, float4(asfloat(r5.zwzz).xy, 0.0f, (1.0f).xxxx.x)).xyzw)).xyzw;
                        r4.w = asuint((abs(asfloat(r5.xxxx)))).w;
                        r4.z = asuint((abs(asfloat(r6.xxxx)))).z;
                        precise float4 fxo_shader_fxo_precise_3757 = abs(asfloat(r1.xxxx)) + (-asfloat(r4.xyzw));
                        r4.xyzw = asuint((fxo_shader_fxo_precise_3757)).xyzw;
                        precise float4 fxo_shader_fxo_precise_3889 = abs(asfloat(r1.xxxx)) * (4.0f).xxxx;
                        r0.y = asuint((fxo_shader_fxo_precise_3889)).y;
                        r0.y = asuint((min(asfloat(r0.yyyy), (1.0f).xxxx))).y;
                        r0.y = asuint((rsqrt(asfloat(r0.yyyy)))).y;
                        precise float4 fxo_shader_fxo_precise_4114 = float4(1.0f, 1.0f, 1.0f, 1.0f) / asfloat(r0.yyyy);
                        o0.w = (fxo_shader_fxo_precise_4114).w;
                        precise float4 fxo_shader_fxo_precise_4238 = abs(asfloat(r4.xyzw)) + float4(1e-07f, 1e-07f, 1e-07f, 1e-07f);
                        r1.xyzw = asuint((fxo_shader_fxo_precise_4238)).xyzw;
                        precise float4 fxo_shader_fxo_precise_4381 = float4(1.0f, 1.0f, 1.0f, 1.0f) / asfloat(r1.xyzw);
                        r1.xyzw = asuint((fxo_shader_fxo_precise_4381)).xyzw;
                        precise float4 fxo_shader_fxo_precise_4519 = asfloat(r1.xyzw) * fxo_icb_3[asuint((asfloat(r0.xxxx)).x)].xyzw;
                        r0.xyzw = asuint((fxo_shader_fxo_precise_4519)).xyzw;
                        r1.x = asuint((dot(asfloat(r0.xyzw).xyzw, float4(1.0f, 1.0f, 1.0f, 1.0f).xyzw).xxxx)).x;
                        r4.xyzw = asuint((tex2Dlod(g_halfResTexturePOINTSampler, float4(asfloat(r3.xyxx).xy, 0.0f, (0.0f).xxxx.x)).yxzw)).xyzw;
                        r3.xyzw = asuint((tex2Dlod(g_halfResTexturePOINTSampler, float4(asfloat(r3.zwzz).xy, 0.0f, (0.0f).xxxx.x)).xzyw)).xyzw;
                        r5.x = asuint((asfloat(r4.yyyy))).x;
                        r5.y = asuint((asfloat(r3.xxxx))).y;
                        r6.xyzw = asuint((tex2Dlod(g_halfResTexturePOINTSampler, float4(asfloat(r2.xyxx).xy, 0.0f, (0.0f).xxxx.x)).xyzw)).xyzw;
                        r2.xyzw = asuint((tex2Dlod(g_halfResTexturePOINTSampler, float4(asfloat(r2.zwzz).xy, 0.0f, (0.0f).xxxx.x)).xyzw)).xyzw;
                        r5.z = asuint((asfloat(r6.xxxx))).z;
                        r5.w = asuint((asfloat(r2.xxxx))).w;
                        precise float4 fxo_shader_fxo_precise_5424 = asfloat(r0.xyzw) * asfloat(r5.xyzw);
                        r5.xyzw = asuint((fxo_shader_fxo_precise_5424)).xyzw;
                        r5.x = asuint((dot(asfloat(r5.xyzw).xyzw, float4(1.0f, 1.0f, 1.0f, 1.0f).xyzw).xxxx)).x;
                        r3.x = asuint((asfloat(r4.zzzz))).x;
                        r4.y = asuint((asfloat(r3.zzzz))).y;
                        r4.z = asuint((asfloat(r6.yyyy))).z;
                        r3.z = asuint((asfloat(r6.zzzz))).z;
                        r4.w = asuint((asfloat(r2.yyyy))).w;
                        r3.w = asuint((asfloat(r2.zzzz))).w;
                        precise float4 fxo_shader_fxo_precise_5887 = asfloat(r0.xyzw) * asfloat(r3.xyzw);
                        r2.xyzw = asuint((fxo_shader_fxo_precise_5887)).xyzw;
                        precise float4 fxo_shader_fxo_precise_6011 = asfloat(r0.xyzw) * asfloat(r4.xyzw);
                        r0.xyzw = asuint((fxo_shader_fxo_precise_6011)).xyzw;
                        r5.y = asuint((dot(asfloat(r0.xyzw).xyzw, float4(1.0f, 1.0f, 1.0f, 1.0f).xyzw).xxxx)).y;
                        r5.z = asuint((dot(asfloat(r2.xyzw).xyzw, float4(1.0f, 1.0f, 1.0f, 1.0f).xyzw).xxxx)).z;
                        precise float4 fxo_shader_fxo_precise_6321 = asfloat(r5.xyzx) / asfloat(r1.xxxx);
                        o0.xyz = (fxo_shader_fxo_precise_6321).xyz;
                    }
                    else {
                        uint4 r1 = 0u;
                        uint4 r2 = 0u;
                        uint4 r3 = 0u;
                        uint4 r4 = 0u;
                        uint4 r5 = 0u;
                        uint4 r6 = 0u;
                        static const float4 fxo_icb_4[4] =
                        {
                            asfloat(uint4(1058013184u, 1044381696u, 1044381696u, 1031798784u)),
                            asfloat(uint4(1044381696u, 1058013184u, 1031798784u, 1044381696u)),
                            asfloat(uint4(1044381696u, 1031798784u, 1058013184u, 1044381696u)),
                            asfloat(uint4(1031798784u, 1044381696u, 1044381696u, 1058013184u))
                        };

                        v0.xyzw = input.sv_position0;
                        v1.xyz = input.texcoord0;
                        v2.xy = input.texcoord1;

                        precise float4 fxo_shader_fxo_precise_0 = (-float4(g_maskTextureDRRParams.x, g_maskTextureDRRParams.y, g_maskTextureDRRParams.z, g_maskTextureDRRParams.w).zwzz) + float4(1.0f, 1.0f, 0.0f, 0.0f);
                        r0.xy = asuint((fxo_shader_fxo_precise_0)).xy;
                        r0.xy = asuint((min(asfloat(r0.xyxx), v2.xyxx))).xy;
                        precise float4 fxo_shader_fxo_precise_283 = asfloat(r0.xyxx) * float4(g_maskTextureDRRParams.x, g_maskTextureDRRParams.y, g_maskTextureDRRParams.z, g_maskTextureDRRParams.w).xyxx;
                        r0.xy = asuint((fxo_shader_fxo_precise_283)).xy;
                        r0.xyzw = asuint((tex2Dlod(g_maskTextureLINEARSampler, float4(asfloat(r0.xyxx).xy, 0.0f, (0.0f).xxxx.x)).xyzw)).xyzw;
                        precise float4 fxo_shader_fxo_precise_621 = asfloat(r0.wwww) + (-0.01f).xxxx;
                        r0.x = asuint((fxo_shader_fxo_precise_621)).x;
                        r0.x = asuint((asfloat((asfloat(r0.xxxx) < (0.0f).xxxx) ? 0xffffffffu : 0u))).x;
                        if (asuint((asfloat(r0.xxxx)).x) != 0u) {
                            discard;
                        }
                        precise float4 fxo_shader_fxo_precise_884 = mad(v2.xyxx, float4(g_screen.x, g_screen.y, g_screen.z, g_screen.w).xyxx, float4(1.0f, 1.0f, 0.0f, 0.0f));
                        r0.xy = asuint((fxo_shader_fxo_precise_884)).xy;
                        precise float4 fxo_shader_fxo_precise_1069 = asfloat(r0.xyxx) * float4(0.5f, 0.5f, 0.0f, 0.0f);
                        r0.xy = asuint((fxo_shader_fxo_precise_1069)).xy;
                        r0.xy = asuint((frac(asfloat(r0.xyxx)))).xy;
                        precise float4 fxo_shader_fxo_precise_1252 = asfloat(r0.xyxx) + asfloat(r0.xyxx);
                        r0.xy = asuint((fxo_shader_fxo_precise_1252)).xy;
                        r0.xy = asuint((floor(asfloat(r0.xyxx)))).xy;
                        precise float4 fxo_shader_fxo_precise_1422 = mad(asfloat(r0.yyyy), (2.0f).xxxx, asfloat(r0.xxxx));
                        r0.x = asuint((fxo_shader_fxo_precise_1422)).x;
                        r0.x = asuint((asfloat(int4(asfloat(r0.xxxx))))).x;
                        r0.yz = asuint((saturate(v2.xxyx))).yz;
                        precise float4 fxo_shader_fxo_precise_1657 = asfloat(r0.yyzy) * float4(g_DRRParams.x, g_DRRParams.y, g_DRRParams.z, g_DRRParams.w).xxyx;
                        r0.yz = asuint((fxo_shader_fxo_precise_1657)).yz;
                        r1.xyzw = asuint((tex2Dlod(g_hierarchicalZMapSampler, float4(asfloat(r0.yzyy).xy, 0.0f, (0.0f).xxxx.x)).xyzw)).xyzw;
                        precise float4 fxo_shader_fxo_precise_1953 = mad(float4(g_screen.x, g_screen.y, g_screen.z, g_screen.w).zwzw, float4(1.0f, 1.0f, -1.0f, -1.0f), v2.xyxy);
                        r2.xyzw = asuint((fxo_shader_fxo_precise_1953)).xyzw;
                        r3.xyzw = asuint((saturate(asfloat(r2.zwxw)))).xyzw;
                        r2.xyzw = asuint((saturate(asfloat(r2.zyxy)))).xyzw;
                        precise float4 fxo_shader_fxo_precise_2261 = asfloat(r3.xyzw) * float4(g_DRRParams.x, g_DRRParams.y, g_DRRParams.z, g_DRRParams.w).xyxy;
                        r4.xyzw = asuint((fxo_shader_fxo_precise_2261)).xyzw;
                        precise float4 fxo_shader_fxo_precise_2440 = asfloat(r3.xyzw) * float4(g_halfResTextureDRRParams.x, g_halfResTextureDRRParams.y, g_halfResTextureDRRParams.z, g_halfResTextureDRRParams.w).xyxy;
                        r3.xyzw = asuint((fxo_shader_fxo_precise_2440)).xyzw;
                        r5.xyzw = asuint((tex2Dlod(g_hierarchicalZMapSampler, float4(asfloat(r4.xyxx).xy, 0.0f, (1.0f).xxxx.x)).xyzw)).xyzw;
                        r4.xyzw = asuint((tex2Dlod(g_hierarchicalZMapSampler, float4(asfloat(r4.zwzz).xy, 0.0f, (1.0f).xxxx.x)).xyzw)).xyzw;
                        r4.y = asuint((abs(asfloat(r4.xxxx)))).y;
                        r4.x = asuint((abs(asfloat(r5.xxxx)))).x;
                        precise float4 fxo_shader_fxo_precise_3009 = asfloat(r2.xyzw) * float4(g_DRRParams.x, g_DRRParams.y, g_DRRParams.z, g_DRRParams.w).xyxy;
                        r5.xyzw = asuint((fxo_shader_fxo_precise_3009)).xyzw;
                        precise float4 fxo_shader_fxo_precise_3188 = asfloat(r2.xyzw) * float4(g_halfResTextureDRRParams.x, g_halfResTextureDRRParams.y, g_halfResTextureDRRParams.z, g_halfResTextureDRRParams.w).xyxy;
                        r2.xyzw = asuint((fxo_shader_fxo_precise_3188)).xyzw;
                        r6.xyzw = asuint((tex2Dlod(g_hierarchicalZMapSampler, float4(asfloat(r5.xyxx).xy, 0.0f, (1.0f).xxxx.x)).xyzw)).xyzw;
                        r5.xyzw = asuint((tex2Dlod(g_hierarchicalZMapSampler, float4(asfloat(r5.zwzz).xy, 0.0f, (1.0f).xxxx.x)).xyzw)).xyzw;
                        r4.w = asuint((abs(asfloat(r5.xxxx)))).w;
                        r4.z = asuint((abs(asfloat(r6.xxxx)))).z;
                        precise float4 fxo_shader_fxo_precise_3757 = abs(asfloat(r1.xxxx)) + (-asfloat(r4.xyzw));
                        r4.xyzw = asuint((fxo_shader_fxo_precise_3757)).xyzw;
                        precise float4 fxo_shader_fxo_precise_3889 = abs(asfloat(r1.xxxx)) * (4.0f).xxxx;
                        r0.y = asuint((fxo_shader_fxo_precise_3889)).y;
                        r0.y = asuint((min(asfloat(r0.yyyy), (1.0f).xxxx))).y;
                        r0.y = asuint((rsqrt(asfloat(r0.yyyy)))).y;
                        precise float4 fxo_shader_fxo_precise_4114 = float4(1.0f, 1.0f, 1.0f, 1.0f) / asfloat(r0.yyyy);
                        o0.w = (fxo_shader_fxo_precise_4114).w;
                        precise float4 fxo_shader_fxo_precise_4238 = abs(asfloat(r4.xyzw)) + float4(1e-07f, 1e-07f, 1e-07f, 1e-07f);
                        r1.xyzw = asuint((fxo_shader_fxo_precise_4238)).xyzw;
                        precise float4 fxo_shader_fxo_precise_4381 = float4(1.0f, 1.0f, 1.0f, 1.0f) / asfloat(r1.xyzw);
                        r1.xyzw = asuint((fxo_shader_fxo_precise_4381)).xyzw;
                        precise float4 fxo_shader_fxo_precise_4519 = asfloat(r1.xyzw) * fxo_icb_4[asuint((asfloat(r0.xxxx)).x)].xyzw;
                        r0.xyzw = asuint((fxo_shader_fxo_precise_4519)).xyzw;
                        r1.x = asuint((dot(asfloat(r0.xyzw).xyzw, float4(1.0f, 1.0f, 1.0f, 1.0f).xyzw).xxxx)).x;
                        r4.xyzw = asuint((tex2Dlod(g_halfResTexturePOINTSampler, float4(asfloat(r3.xyxx).xy, 0.0f, (0.0f).xxxx.x)).yxzw)).xyzw;
                        r3.xyzw = asuint((tex2Dlod(g_halfResTexturePOINTSampler, float4(asfloat(r3.zwzz).xy, 0.0f, (0.0f).xxxx.x)).xzyw)).xyzw;
                        r5.x = asuint((asfloat(r4.yyyy))).x;
                        r5.y = asuint((asfloat(r3.xxxx))).y;
                        r6.xyzw = asuint((tex2Dlod(g_halfResTexturePOINTSampler, float4(asfloat(r2.xyxx).xy, 0.0f, (0.0f).xxxx.x)).xyzw)).xyzw;
                        r2.xyzw = asuint((tex2Dlod(g_halfResTexturePOINTSampler, float4(asfloat(r2.zwzz).xy, 0.0f, (0.0f).xxxx.x)).xyzw)).xyzw;
                        r5.z = asuint((asfloat(r6.xxxx))).z;
                        r5.w = asuint((asfloat(r2.xxxx))).w;
                        precise float4 fxo_shader_fxo_precise_5424 = asfloat(r0.xyzw) * asfloat(r5.xyzw);
                        r5.xyzw = asuint((fxo_shader_fxo_precise_5424)).xyzw;
                        r5.x = asuint((dot(asfloat(r5.xyzw).xyzw, float4(1.0f, 1.0f, 1.0f, 1.0f).xyzw).xxxx)).x;
                        r3.x = asuint((asfloat(r4.zzzz))).x;
                        r4.y = asuint((asfloat(r3.zzzz))).y;
                        r4.z = asuint((asfloat(r6.yyyy))).z;
                        r3.z = asuint((asfloat(r6.zzzz))).z;
                        r4.w = asuint((asfloat(r2.yyyy))).w;
                        r3.w = asuint((asfloat(r2.zzzz))).w;
                        precise float4 fxo_shader_fxo_precise_5887 = asfloat(r0.xyzw) * asfloat(r3.xyzw);
                        r2.xyzw = asuint((fxo_shader_fxo_precise_5887)).xyzw;
                        precise float4 fxo_shader_fxo_precise_6011 = asfloat(r0.xyzw) * asfloat(r4.xyzw);
                        r0.xyzw = asuint((fxo_shader_fxo_precise_6011)).xyzw;
                        r5.y = asuint((dot(asfloat(r0.xyzw).xyzw, float4(1.0f, 1.0f, 1.0f, 1.0f).xyzw).xxxx)).y;
                        r5.z = asuint((dot(asfloat(r2.xyzw).xyzw, float4(1.0f, 1.0f, 1.0f, 1.0f).xyzw).xxxx)).z;
                        precise float4 fxo_shader_fxo_precise_6321 = asfloat(r5.xyzx) / asfloat(r1.xxxx);
                        o0.xyz = (fxo_shader_fxo_precise_6321).xyz;
                    }
                }
            }
            else {
                if (fxo_selection1 == true) {
                    if (fxo_selection0 == 0) {
                        uint4 r1 = 0u;
                        uint4 r2 = 0u;
                        uint4 r3 = 0u;
                        uint4 r4 = 0u;
                        uint4 r5 = 0u;

                        v0.xyzw = input.sv_position0;
                        v1.xyz = input.texcoord0;
                        v2.xy = input.texcoord1;

                        precise float4 fxo_shader_fxo_precise_0 = (-float4(g_maskTextureDRRParams.x, g_maskTextureDRRParams.y, g_maskTextureDRRParams.z, g_maskTextureDRRParams.w).zwzz) + float4(1.0f, 1.0f, 0.0f, 0.0f);
                        r0.xy = asuint((fxo_shader_fxo_precise_0)).xy;
                        r0.xy = asuint((min(asfloat(r0.xyxx), v2.xyxx))).xy;
                        precise float4 fxo_shader_fxo_precise_283 = asfloat(r0.xyxx) * float4(g_maskTextureDRRParams.x, g_maskTextureDRRParams.y, g_maskTextureDRRParams.z, g_maskTextureDRRParams.w).xyxx;
                        r0.xy = asuint((fxo_shader_fxo_precise_283)).xy;
                        r0.xyzw = asuint((tex2Dlod(g_maskTextureLINEARSampler, float4(asfloat(r0.xyxx).xy, 0.0f, (0.0f).xxxx.x)).xyzw)).xyzw;
                        precise float4 fxo_shader_fxo_precise_621 = asfloat(r0.wwww) + (-0.01f).xxxx;
                        r0.x = asuint((fxo_shader_fxo_precise_621)).x;
                        r0.x = asuint((asfloat((asfloat(r0.xxxx) < (0.0f).xxxx) ? 0xffffffffu : 0u))).x;
                        if (asuint((asfloat(r0.xxxx)).x) != 0u) {
                            discard;
                        }
                        r0.xy = asuint((saturate(v2.xyxx))).xy;
                        precise float4 fxo_shader_fxo_precise_928 = asfloat(r0.xyxx) * float4(g_DRRParams.x, g_DRRParams.y, g_DRRParams.z, g_DRRParams.w).xyxx;
                        r0.xy = asuint((fxo_shader_fxo_precise_928)).xy;
                        r0.xyzw = asuint((tex2Dlod(g_hierarchicalZMapSampler, float4(asfloat(r0.xyxx).xy, 0.0f, (0.0f).xxxx.x)).xyzw)).xyzw;
                        precise float4 fxo_shader_fxo_precise_1221 = mad(float4(g_screen.x, g_screen.y, g_screen.z, g_screen.w).zwzw, float4(1.0f, 1.0f, -1.0f, -1.0f), v2.xyxy);
                        r1.xyzw = asuint((fxo_shader_fxo_precise_1221)).xyzw;
                        r2.xyzw = asuint((saturate(asfloat(r1.zwxw)))).xyzw;
                        r1.xyzw = asuint((saturate(asfloat(r1.zyxy)))).xyzw;
                        precise float4 fxo_shader_fxo_precise_1527 = asfloat(r2.xyzw) * float4(g_DRRParams.x, g_DRRParams.y, g_DRRParams.z, g_DRRParams.w).xyxy;
                        r3.xyzw = asuint((fxo_shader_fxo_precise_1527)).xyzw;
                        precise float4 fxo_shader_fxo_precise_1706 = asfloat(r2.xyzw) * float4(g_halfResTextureDRRParams.x, g_halfResTextureDRRParams.y, g_halfResTextureDRRParams.z, g_halfResTextureDRRParams.w).xyxy;
                        r2.xyzw = asuint((fxo_shader_fxo_precise_1706)).xyzw;
                        r4.xyzw = asuint((tex2Dlod(g_hierarchicalZMapSampler, float4(asfloat(r3.xyxx).xy, 0.0f, (1.0f).xxxx.x)).xyzw)).xyzw;
                        r3.xyzw = asuint((tex2Dlod(g_hierarchicalZMapSampler, float4(asfloat(r3.zwzz).xy, 0.0f, (1.0f).xxxx.x)).xyzw)).xyzw;
                        r3.y = asuint((abs(asfloat(r3.xxxx)))).y;
                        r3.x = asuint((abs(asfloat(r4.xxxx)))).x;
                        precise float4 fxo_shader_fxo_precise_2275 = asfloat(r1.xyzw) * float4(g_DRRParams.x, g_DRRParams.y, g_DRRParams.z, g_DRRParams.w).xyxy;
                        r4.xyzw = asuint((fxo_shader_fxo_precise_2275)).xyzw;
                        precise float4 fxo_shader_fxo_precise_2454 = asfloat(r1.xyzw) * float4(g_halfResTextureDRRParams.x, g_halfResTextureDRRParams.y, g_halfResTextureDRRParams.z, g_halfResTextureDRRParams.w).xyxy;
                        r1.xyzw = asuint((fxo_shader_fxo_precise_2454)).xyzw;
                        r5.xyzw = asuint((tex2Dlod(g_hierarchicalZMapSampler, float4(asfloat(r4.xyxx).xy, 0.0f, (1.0f).xxxx.x)).xyzw)).xyzw;
                        r4.xyzw = asuint((tex2Dlod(g_hierarchicalZMapSampler, float4(asfloat(r4.zwzz).xy, 0.0f, (1.0f).xxxx.x)).xyzw)).xyzw;
                        r3.w = asuint((abs(asfloat(r4.xxxx)))).w;
                        r3.z = asuint((abs(asfloat(r5.xxxx)))).z;
                        precise float4 fxo_shader_fxo_precise_3023 = abs(asfloat(r0.xxxx)) + (-asfloat(r3.xyzw));
                        r3.xyzw = asuint((fxo_shader_fxo_precise_3023)).xyzw;
                        precise float4 fxo_shader_fxo_precise_3155 = abs(asfloat(r0.xxxx)) * (4.0f).xxxx;
                        r0.x = asuint((fxo_shader_fxo_precise_3155)).x;
                        r0.x = asuint((min(asfloat(r0.xxxx), (1.0f).xxxx))).x;
                        r0.x = asuint((rsqrt(asfloat(r0.xxxx)))).x;
                        precise float4 fxo_shader_fxo_precise_3380 = float4(1.0f, 1.0f, 1.0f, 1.0f) / asfloat(r0.xxxx);
                        o0.w = (fxo_shader_fxo_precise_3380).w;
                        precise float4 fxo_shader_fxo_precise_3504 = abs(asfloat(r3.xyzw)) + float4(1e-07f, 1e-07f, 1e-07f, 1e-07f);
                        r0.xyzw = asuint((fxo_shader_fxo_precise_3504)).xyzw;
                        precise float4 fxo_shader_fxo_precise_3647 = float4(1.0f, 1.0f, 1.0f, 1.0f) / asfloat(r0.xyzw);
                        r0.xyzw = asuint((fxo_shader_fxo_precise_3647)).xyzw;
                        r3.xyzw = asuint((tex2Dlod(g_halfResTexturePOINTSampler, float4(asfloat(r2.xyxx).xy, 0.0f, (0.0f).xxxx.x)).xyzw)).xyzw;
                        r2.xyzw = asuint((tex2Dlod(g_halfResTexturePOINTSampler, float4(asfloat(r2.zwzz).xy, 0.0f, (0.0f).xxxx.x)).xyzw)).xyzw;
                        r3.y = asuint((asfloat(r2.xxxx))).y;
                        r2.xyzw = asuint((tex2Dlod(g_halfResTexturePOINTSampler, float4(asfloat(r1.xyxx).xy, 0.0f, (0.0f).xxxx.x)).xyzw)).xyzw;
                        r1.xyzw = asuint((tex2Dlod(g_halfResTexturePOINTSampler, float4(asfloat(r1.zwzz).xy, 0.0f, (0.0f).xxxx.x)).xyzw)).xyzw;
                        r3.w = asuint((asfloat(r1.xxxx))).w;
                        r3.z = asuint((asfloat(r2.xxxx))).z;
                        precise float4 fxo_shader_fxo_precise_4404 = asfloat(r0.xyzw) * asfloat(r3.xyzw);
                        r1.xyzw = asuint((fxo_shader_fxo_precise_4404)).xyzw;
                        r0.x = asuint((dot(asfloat(r0.xyzw).xyzw, float4(1.0f, 1.0f, 1.0f, 1.0f).xyzw).xxxx)).x;
                        r0.y = asuint((dot(asfloat(r1.xyzw).xyzw, float4(1.0f, 1.0f, 1.0f, 1.0f).xyzw).xxxx)).y;
                    }
                    else if (fxo_selection0 == 1) {
                        uint4 r1 = 0u;
                        uint4 r2 = 0u;
                        uint4 r3 = 0u;
                        uint4 r4 = 0u;
                        uint4 r5 = 0u;

                        v0.xyzw = input.sv_position0;
                        v1.xyz = input.texcoord0;
                        v2.xy = input.texcoord1;

                        precise float4 fxo_shader_fxo_precise_0 = (-float4(g_maskTextureDRRParams.x, g_maskTextureDRRParams.y, g_maskTextureDRRParams.z, g_maskTextureDRRParams.w).zwzz) + float4(1.0f, 1.0f, 0.0f, 0.0f);
                        r0.xy = asuint((fxo_shader_fxo_precise_0)).xy;
                        r0.xy = asuint((min(asfloat(r0.xyxx), v2.xyxx))).xy;
                        precise float4 fxo_shader_fxo_precise_283 = asfloat(r0.xyxx) * float4(g_maskTextureDRRParams.x, g_maskTextureDRRParams.y, g_maskTextureDRRParams.z, g_maskTextureDRRParams.w).xyxx;
                        r0.xy = asuint((fxo_shader_fxo_precise_283)).xy;
                        r0.xyzw = asuint((tex2Dlod(g_maskTextureLINEARSampler, float4(asfloat(r0.xyxx).xy, 0.0f, (0.0f).xxxx.x)).xyzw)).xyzw;
                        precise float4 fxo_shader_fxo_precise_621 = asfloat(r0.wwww) + (-0.01f).xxxx;
                        r0.x = asuint((fxo_shader_fxo_precise_621)).x;
                        r0.x = asuint((asfloat((asfloat(r0.xxxx) < (0.0f).xxxx) ? 0xffffffffu : 0u))).x;
                        if (asuint((asfloat(r0.xxxx)).x) != 0u) {
                            discard;
                        }
                        r0.xy = asuint((saturate(v2.xyxx))).xy;
                        precise float4 fxo_shader_fxo_precise_928 = asfloat(r0.xyxx) * float4(g_DRRParams.x, g_DRRParams.y, g_DRRParams.z, g_DRRParams.w).xyxx;
                        r0.xy = asuint((fxo_shader_fxo_precise_928)).xy;
                        r0.xyzw = asuint((tex2Dlod(g_hierarchicalZMapSampler, float4(asfloat(r0.xyxx).xy, 0.0f, (0.0f).xxxx.x)).xyzw)).xyzw;
                        precise float4 fxo_shader_fxo_precise_1221 = mad(float4(g_screen.x, g_screen.y, g_screen.z, g_screen.w).zwzw, float4(1.0f, 1.0f, -1.0f, -1.0f), v2.xyxy);
                        r1.xyzw = asuint((fxo_shader_fxo_precise_1221)).xyzw;
                        r2.xyzw = asuint((saturate(asfloat(r1.zwxw)))).xyzw;
                        r1.xyzw = asuint((saturate(asfloat(r1.zyxy)))).xyzw;
                        precise float4 fxo_shader_fxo_precise_1527 = asfloat(r2.xyzw) * float4(g_DRRParams.x, g_DRRParams.y, g_DRRParams.z, g_DRRParams.w).xyxy;
                        r3.xyzw = asuint((fxo_shader_fxo_precise_1527)).xyzw;
                        precise float4 fxo_shader_fxo_precise_1706 = asfloat(r2.xyzw) * float4(g_halfResTextureDRRParams.x, g_halfResTextureDRRParams.y, g_halfResTextureDRRParams.z, g_halfResTextureDRRParams.w).xyxy;
                        r2.xyzw = asuint((fxo_shader_fxo_precise_1706)).xyzw;
                        r4.xyzw = asuint((tex2Dlod(g_hierarchicalZMapSampler, float4(asfloat(r3.xyxx).xy, 0.0f, (1.0f).xxxx.x)).xyzw)).xyzw;
                        r3.xyzw = asuint((tex2Dlod(g_hierarchicalZMapSampler, float4(asfloat(r3.zwzz).xy, 0.0f, (1.0f).xxxx.x)).xyzw)).xyzw;
                        r3.y = asuint((abs(asfloat(r3.xxxx)))).y;
                        r3.x = asuint((abs(asfloat(r4.xxxx)))).x;
                        precise float4 fxo_shader_fxo_precise_2275 = asfloat(r1.xyzw) * float4(g_DRRParams.x, g_DRRParams.y, g_DRRParams.z, g_DRRParams.w).xyxy;
                        r4.xyzw = asuint((fxo_shader_fxo_precise_2275)).xyzw;
                        precise float4 fxo_shader_fxo_precise_2454 = asfloat(r1.xyzw) * float4(g_halfResTextureDRRParams.x, g_halfResTextureDRRParams.y, g_halfResTextureDRRParams.z, g_halfResTextureDRRParams.w).xyxy;
                        r1.xyzw = asuint((fxo_shader_fxo_precise_2454)).xyzw;
                        r5.xyzw = asuint((tex2Dlod(g_hierarchicalZMapSampler, float4(asfloat(r4.xyxx).xy, 0.0f, (1.0f).xxxx.x)).xyzw)).xyzw;
                        r4.xyzw = asuint((tex2Dlod(g_hierarchicalZMapSampler, float4(asfloat(r4.zwzz).xy, 0.0f, (1.0f).xxxx.x)).xyzw)).xyzw;
                        r3.w = asuint((abs(asfloat(r4.xxxx)))).w;
                        r3.z = asuint((abs(asfloat(r5.xxxx)))).z;
                        precise float4 fxo_shader_fxo_precise_3023 = abs(asfloat(r0.xxxx)) + (-asfloat(r3.xyzw));
                        r3.xyzw = asuint((fxo_shader_fxo_precise_3023)).xyzw;
                        precise float4 fxo_shader_fxo_precise_3155 = abs(asfloat(r0.xxxx)) * (4.0f).xxxx;
                        r0.x = asuint((fxo_shader_fxo_precise_3155)).x;
                        r0.x = asuint((min(asfloat(r0.xxxx), (1.0f).xxxx))).x;
                        r0.x = asuint((rsqrt(asfloat(r0.xxxx)))).x;
                        precise float4 fxo_shader_fxo_precise_3380 = float4(1.0f, 1.0f, 1.0f, 1.0f) / asfloat(r0.xxxx);
                        o0.w = (fxo_shader_fxo_precise_3380).w;
                        precise float4 fxo_shader_fxo_precise_3504 = abs(asfloat(r3.xyzw)) + float4(1e-07f, 1e-07f, 1e-07f, 1e-07f);
                        r0.xyzw = asuint((fxo_shader_fxo_precise_3504)).xyzw;
                        precise float4 fxo_shader_fxo_precise_3647 = float4(1.0f, 1.0f, 1.0f, 1.0f) / asfloat(r0.xyzw);
                        r0.xyzw = asuint((fxo_shader_fxo_precise_3647)).xyzw;
                        r3.xyzw = asuint((tex2Dlod(g_halfResTexturePOINTSampler, float4(asfloat(r2.xyxx).xy, 0.0f, (0.0f).xxxx.x)).yxzw)).xyzw;
                        r2.xyzw = asuint((tex2Dlod(g_halfResTexturePOINTSampler, float4(asfloat(r2.zwzz).xy, 0.0f, (0.0f).xxxx.x)).xyzw)).xyzw;
                        r4.x = asuint((asfloat(r3.yyyy))).x;
                        r4.y = asuint((asfloat(r2.xxxx))).y;
                        r3.y = asuint((asfloat(r2.yyyy))).y;
                        r2.xyzw = asuint((tex2Dlod(g_halfResTexturePOINTSampler, float4(asfloat(r1.xyxx).xy, 0.0f, (0.0f).xxxx.x)).xyzw)).xyzw;
                        r1.xyzw = asuint((tex2Dlod(g_halfResTexturePOINTSampler, float4(asfloat(r1.zwzz).xy, 0.0f, (0.0f).xxxx.x)).xyzw)).xyzw;
                        r4.z = asuint((asfloat(r2.xxxx))).z;
                        r3.z = asuint((asfloat(r2.yyyy))).z;
                        r4.w = asuint((asfloat(r1.xxxx))).w;
                        r3.w = asuint((asfloat(r1.yyyy))).w;
                        precise float4 fxo_shader_fxo_precise_4568 = asfloat(r0.xyzw) * asfloat(r3.xyzw);
                        r1.xyzw = asuint((fxo_shader_fxo_precise_4568)).xyzw;
                        r1.y = asuint((dot(asfloat(r1.xyzw).xyzw, float4(1.0f, 1.0f, 1.0f, 1.0f).xyzw).xxxx)).y;
                        precise float4 fxo_shader_fxo_precise_4785 = asfloat(r0.xyzw) * asfloat(r4.xyzw);
                        r2.xyzw = asuint((fxo_shader_fxo_precise_4785)).xyzw;
                        r0.x = asuint((dot(asfloat(r0.xyzw).xyzw, float4(1.0f, 1.0f, 1.0f, 1.0f).xyzw).xxxx)).x;
                        r1.x = asuint((dot(asfloat(r2.xyzw).xyzw, float4(1.0f, 1.0f, 1.0f, 1.0f).xyzw).xxxx)).x;
                        r1.z = asuint(((0.0f).xxxx)).z;
                        precise float4 fxo_shader_fxo_precise_5131 = asfloat(r1.xyzx) / asfloat(r0.xxxx);
                        o0.xyz = (fxo_shader_fxo_precise_5131).xyz;
                    }
                    else {
                        uint4 r1 = 0u;
                        uint4 r2 = 0u;
                        uint4 r3 = 0u;
                        uint4 r4 = 0u;
                        uint4 r5 = 0u;
                        uint4 r6 = 0u;

                        v0.xyzw = input.sv_position0;
                        v1.xyz = input.texcoord0;
                        v2.xy = input.texcoord1;

                        precise float4 fxo_shader_fxo_precise_0 = (-float4(g_maskTextureDRRParams.x, g_maskTextureDRRParams.y, g_maskTextureDRRParams.z, g_maskTextureDRRParams.w).zwzz) + float4(1.0f, 1.0f, 0.0f, 0.0f);
                        r0.xy = asuint((fxo_shader_fxo_precise_0)).xy;
                        r0.xy = asuint((min(asfloat(r0.xyxx), v2.xyxx))).xy;
                        precise float4 fxo_shader_fxo_precise_283 = asfloat(r0.xyxx) * float4(g_maskTextureDRRParams.x, g_maskTextureDRRParams.y, g_maskTextureDRRParams.z, g_maskTextureDRRParams.w).xyxx;
                        r0.xy = asuint((fxo_shader_fxo_precise_283)).xy;
                        r0.xyzw = asuint((tex2Dlod(g_maskTextureLINEARSampler, float4(asfloat(r0.xyxx).xy, 0.0f, (0.0f).xxxx.x)).xyzw)).xyzw;
                        precise float4 fxo_shader_fxo_precise_621 = asfloat(r0.wwww) + (-0.01f).xxxx;
                        r0.x = asuint((fxo_shader_fxo_precise_621)).x;
                        r0.x = asuint((asfloat((asfloat(r0.xxxx) < (0.0f).xxxx) ? 0xffffffffu : 0u))).x;
                        if (asuint((asfloat(r0.xxxx)).x) != 0u) {
                            discard;
                        }
                        r0.xy = asuint((saturate(v2.xyxx))).xy;
                        precise float4 fxo_shader_fxo_precise_928 = asfloat(r0.xyxx) * float4(g_DRRParams.x, g_DRRParams.y, g_DRRParams.z, g_DRRParams.w).xyxx;
                        r0.xy = asuint((fxo_shader_fxo_precise_928)).xy;
                        r0.xyzw = asuint((tex2Dlod(g_hierarchicalZMapSampler, float4(asfloat(r0.xyxx).xy, 0.0f, (0.0f).xxxx.x)).xyzw)).xyzw;
                        precise float4 fxo_shader_fxo_precise_1221 = mad(float4(g_screen.x, g_screen.y, g_screen.z, g_screen.w).zwzw, float4(1.0f, 1.0f, -1.0f, -1.0f), v2.xyxy);
                        r1.xyzw = asuint((fxo_shader_fxo_precise_1221)).xyzw;
                        r2.xyzw = asuint((saturate(asfloat(r1.zwxw)))).xyzw;
                        r1.xyzw = asuint((saturate(asfloat(r1.zyxy)))).xyzw;
                        precise float4 fxo_shader_fxo_precise_1527 = asfloat(r2.xyzw) * float4(g_DRRParams.x, g_DRRParams.y, g_DRRParams.z, g_DRRParams.w).xyxy;
                        r3.xyzw = asuint((fxo_shader_fxo_precise_1527)).xyzw;
                        precise float4 fxo_shader_fxo_precise_1706 = asfloat(r2.xyzw) * float4(g_halfResTextureDRRParams.x, g_halfResTextureDRRParams.y, g_halfResTextureDRRParams.z, g_halfResTextureDRRParams.w).xyxy;
                        r2.xyzw = asuint((fxo_shader_fxo_precise_1706)).xyzw;
                        r4.xyzw = asuint((tex2Dlod(g_hierarchicalZMapSampler, float4(asfloat(r3.xyxx).xy, 0.0f, (1.0f).xxxx.x)).xyzw)).xyzw;
                        r3.xyzw = asuint((tex2Dlod(g_hierarchicalZMapSampler, float4(asfloat(r3.zwzz).xy, 0.0f, (1.0f).xxxx.x)).xyzw)).xyzw;
                        r3.y = asuint((abs(asfloat(r3.xxxx)))).y;
                        r3.x = asuint((abs(asfloat(r4.xxxx)))).x;
                        precise float4 fxo_shader_fxo_precise_2275 = asfloat(r1.xyzw) * float4(g_DRRParams.x, g_DRRParams.y, g_DRRParams.z, g_DRRParams.w).xyxy;
                        r4.xyzw = asuint((fxo_shader_fxo_precise_2275)).xyzw;
                        precise float4 fxo_shader_fxo_precise_2454 = asfloat(r1.xyzw) * float4(g_halfResTextureDRRParams.x, g_halfResTextureDRRParams.y, g_halfResTextureDRRParams.z, g_halfResTextureDRRParams.w).xyxy;
                        r1.xyzw = asuint((fxo_shader_fxo_precise_2454)).xyzw;
                        r5.xyzw = asuint((tex2Dlod(g_hierarchicalZMapSampler, float4(asfloat(r4.xyxx).xy, 0.0f, (1.0f).xxxx.x)).xyzw)).xyzw;
                        r4.xyzw = asuint((tex2Dlod(g_hierarchicalZMapSampler, float4(asfloat(r4.zwzz).xy, 0.0f, (1.0f).xxxx.x)).xyzw)).xyzw;
                        r3.w = asuint((abs(asfloat(r4.xxxx)))).w;
                        r3.z = asuint((abs(asfloat(r5.xxxx)))).z;
                        precise float4 fxo_shader_fxo_precise_3023 = abs(asfloat(r0.xxxx)) + (-asfloat(r3.xyzw));
                        r3.xyzw = asuint((fxo_shader_fxo_precise_3023)).xyzw;
                        precise float4 fxo_shader_fxo_precise_3155 = abs(asfloat(r0.xxxx)) * (4.0f).xxxx;
                        r0.x = asuint((fxo_shader_fxo_precise_3155)).x;
                        r0.x = asuint((min(asfloat(r0.xxxx), (1.0f).xxxx))).x;
                        r0.x = asuint((rsqrt(asfloat(r0.xxxx)))).x;
                        precise float4 fxo_shader_fxo_precise_3380 = float4(1.0f, 1.0f, 1.0f, 1.0f) / asfloat(r0.xxxx);
                        o0.w = (fxo_shader_fxo_precise_3380).w;
                        precise float4 fxo_shader_fxo_precise_3504 = abs(asfloat(r3.xyzw)) + float4(1e-07f, 1e-07f, 1e-07f, 1e-07f);
                        r0.xyzw = asuint((fxo_shader_fxo_precise_3504)).xyzw;
                        precise float4 fxo_shader_fxo_precise_3647 = float4(1.0f, 1.0f, 1.0f, 1.0f) / asfloat(r0.xyzw);
                        r0.xyzw = asuint((fxo_shader_fxo_precise_3647)).xyzw;
                        r3.x = asuint((dot(asfloat(r0.xyzw).xyzw, float4(1.0f, 1.0f, 1.0f, 1.0f).xyzw).xxxx)).x;
                        r4.xyzw = asuint((tex2Dlod(g_halfResTexturePOINTSampler, float4(asfloat(r2.xyxx).xy, 0.0f, (0.0f).xxxx.x)).yxzw)).xyzw;
                        r2.xyzw = asuint((tex2Dlod(g_halfResTexturePOINTSampler, float4(asfloat(r2.zwzz).xy, 0.0f, (0.0f).xxxx.x)).xzyw)).xyzw;
                        r5.x = asuint((asfloat(r4.yyyy))).x;
                        r5.y = asuint((asfloat(r2.xxxx))).y;
                        r6.xyzw = asuint((tex2Dlod(g_halfResTexturePOINTSampler, float4(asfloat(r1.xyxx).xy, 0.0f, (0.0f).xxxx.x)).xyzw)).xyzw;
                        r1.xyzw = asuint((tex2Dlod(g_halfResTexturePOINTSampler, float4(asfloat(r1.zwzz).xy, 0.0f, (0.0f).xxxx.x)).xyzw)).xyzw;
                        r5.z = asuint((asfloat(r6.xxxx))).z;
                        r5.w = asuint((asfloat(r1.xxxx))).w;
                        precise float4 fxo_shader_fxo_precise_4538 = asfloat(r0.xyzw) * asfloat(r5.xyzw);
                        r5.xyzw = asuint((fxo_shader_fxo_precise_4538)).xyzw;
                        r5.x = asuint((dot(asfloat(r5.xyzw).xyzw, float4(1.0f, 1.0f, 1.0f, 1.0f).xyzw).xxxx)).x;
                        r2.x = asuint((asfloat(r4.zzzz))).x;
                        r4.y = asuint((asfloat(r2.zzzz))).y;
                        r4.z = asuint((asfloat(r6.yyyy))).z;
                        r2.z = asuint((asfloat(r6.zzzz))).z;
                        r4.w = asuint((asfloat(r1.yyyy))).w;
                        r2.w = asuint((asfloat(r1.zzzz))).w;
                        precise float4 fxo_shader_fxo_precise_5001 = asfloat(r0.xyzw) * asfloat(r2.xyzw);
                        r1.xyzw = asuint((fxo_shader_fxo_precise_5001)).xyzw;
                        precise float4 fxo_shader_fxo_precise_5125 = asfloat(r0.xyzw) * asfloat(r4.xyzw);
                        r0.xyzw = asuint((fxo_shader_fxo_precise_5125)).xyzw;
                        r5.y = asuint((dot(asfloat(r0.xyzw).xyzw, float4(1.0f, 1.0f, 1.0f, 1.0f).xyzw).xxxx)).y;
                        r5.z = asuint((dot(asfloat(r1.xyzw).xyzw, float4(1.0f, 1.0f, 1.0f, 1.0f).xyzw).xxxx)).z;
                        precise float4 fxo_shader_fxo_precise_5435 = asfloat(r5.xyzx) / asfloat(r3.xxxx);
                        o0.xyz = (fxo_shader_fxo_precise_5435).xyz;
                    }
                }
            }
        }
        else {
            if (fxo_selection2 == true) {
                if (fxo_selection1 == true) {
                    if (fxo_selection0 == 0) {
                        uint4 r1 = 0u;
                        uint4 r2 = 0u;
                        uint4 r3 = 0u;
                        uint4 r4 = 0u;
                        uint4 r5 = 0u;
                        uint4 r6 = 0u;
                        static const float4 fxo_icb_17[4] =
                        {
                            asfloat(uint4(1058013184u, 1044381696u, 1044381696u, 1031798784u)),
                            asfloat(uint4(1044381696u, 1058013184u, 1031798784u, 1044381696u)),
                            asfloat(uint4(1044381696u, 1031798784u, 1058013184u, 1044381696u)),
                            asfloat(uint4(1031798784u, 1044381696u, 1044381696u, 1058013184u))
                        };

                        v0.xyzw = input.sv_position0;
                        v1.xyz = input.texcoord0;
                        v2.xy = input.texcoord1;

                        precise float4 fxo_shader_fxo_precise_0 = mad(v2.xyxx, float4(g_screen.x, g_screen.y, g_screen.z, g_screen.w).xyxx, float4(1.0f, 1.0f, 0.0f, 0.0f));
                        r0.xy = asuint((fxo_shader_fxo_precise_0)).xy;
                        precise float4 fxo_shader_fxo_precise_180 = asfloat(r0.xyxx) * float4(0.5f, 0.5f, 0.0f, 0.0f);
                        r0.xy = asuint((fxo_shader_fxo_precise_180)).xy;
                        r0.xy = asuint((frac(asfloat(r0.xyxx)))).xy;
                        precise float4 fxo_shader_fxo_precise_357 = asfloat(r0.xyxx) + asfloat(r0.xyxx);
                        r0.xy = asuint((fxo_shader_fxo_precise_357)).xy;
                        r0.xy = asuint((floor(asfloat(r0.xyxx)))).xy;
                        precise float4 fxo_shader_fxo_precise_525 = mad(asfloat(r0.yyyy), (2.0f).xxxx, asfloat(r0.xxxx));
                        r0.x = asuint((fxo_shader_fxo_precise_525)).x;
                        r0.x = asuint((asfloat(int4(asfloat(r0.xxxx))))).x;
                        r0.yz = asuint((saturate(v2.xxyx))).yz;
                        precise float4 fxo_shader_fxo_precise_757 = asfloat(r0.yyzy) * float4(g_DRRParams.x, g_DRRParams.y, g_DRRParams.z, g_DRRParams.w).xxyx;
                        r0.yz = asuint((fxo_shader_fxo_precise_757)).yz;
                        r1.xyzw = asuint((tex2Dlod(g_hierarchicalZMapSampler, float4(asfloat(r0.yzyy).xy, 0.0f, (0.0f).xxxx.x)).xyzw)).xyzw;
                        precise float4 fxo_shader_fxo_precise_1050 = mad(float4(g_screen.x, g_screen.y, g_screen.z, g_screen.w).zwzw, float4(1.0f, 1.0f, -1.0f, -1.0f), v2.xyxy);
                        r2.xyzw = asuint((fxo_shader_fxo_precise_1050)).xyzw;
                        r3.xyzw = asuint((saturate(asfloat(r2.zwxw)))).xyzw;
                        r2.xyzw = asuint((saturate(asfloat(r2.zyxy)))).xyzw;
                        precise float4 fxo_shader_fxo_precise_1358 = asfloat(r3.xyzw) * float4(g_DRRParams.x, g_DRRParams.y, g_DRRParams.z, g_DRRParams.w).xyxy;
                        r4.xyzw = asuint((fxo_shader_fxo_precise_1358)).xyzw;
                        precise float4 fxo_shader_fxo_precise_1537 = asfloat(r3.xyzw) * float4(g_halfResTextureDRRParams.x, g_halfResTextureDRRParams.y, g_halfResTextureDRRParams.z, g_halfResTextureDRRParams.w).xyxy;
                        r3.xyzw = asuint((fxo_shader_fxo_precise_1537)).xyzw;
                        r5.xyzw = asuint((tex2Dlod(g_hierarchicalZMapSampler, float4(asfloat(r4.xyxx).xy, 0.0f, (1.0f).xxxx.x)).xyzw)).xyzw;
                        r4.xyzw = asuint((tex2Dlod(g_hierarchicalZMapSampler, float4(asfloat(r4.zwzz).xy, 0.0f, (1.0f).xxxx.x)).xyzw)).xyzw;
                        r4.y = asuint((abs(asfloat(r4.xxxx)))).y;
                        r4.x = asuint((abs(asfloat(r5.xxxx)))).x;
                        precise float4 fxo_shader_fxo_precise_2106 = asfloat(r2.xyzw) * float4(g_DRRParams.x, g_DRRParams.y, g_DRRParams.z, g_DRRParams.w).xyxy;
                        r5.xyzw = asuint((fxo_shader_fxo_precise_2106)).xyzw;
                        precise float4 fxo_shader_fxo_precise_2285 = asfloat(r2.xyzw) * float4(g_halfResTextureDRRParams.x, g_halfResTextureDRRParams.y, g_halfResTextureDRRParams.z, g_halfResTextureDRRParams.w).xyxy;
                        r2.xyzw = asuint((fxo_shader_fxo_precise_2285)).xyzw;
                        r6.xyzw = asuint((tex2Dlod(g_hierarchicalZMapSampler, float4(asfloat(r5.xyxx).xy, 0.0f, (1.0f).xxxx.x)).xyzw)).xyzw;
                        r5.xyzw = asuint((tex2Dlod(g_hierarchicalZMapSampler, float4(asfloat(r5.zwzz).xy, 0.0f, (1.0f).xxxx.x)).xyzw)).xyzw;
                        r4.w = asuint((abs(asfloat(r5.xxxx)))).w;
                        r4.z = asuint((abs(asfloat(r6.xxxx)))).z;
                        precise float4 fxo_shader_fxo_precise_2854 = abs(asfloat(r1.xxxx)) + (-asfloat(r4.xyzw));
                        r4.xyzw = asuint((fxo_shader_fxo_precise_2854)).xyzw;
                        precise float4 fxo_shader_fxo_precise_2986 = abs(asfloat(r1.xxxx)) * (4.0f).xxxx;
                        r0.y = asuint((fxo_shader_fxo_precise_2986)).y;
                        r0.y = asuint((min(asfloat(r0.yyyy), (1.0f).xxxx))).y;
                        r0.y = asuint((rsqrt(asfloat(r0.yyyy)))).y;
                        precise float4 fxo_shader_fxo_precise_3211 = float4(1.0f, 1.0f, 1.0f, 1.0f) / asfloat(r0.yyyy);
                        o0.w = (fxo_shader_fxo_precise_3211).w;
                        precise float4 fxo_shader_fxo_precise_3335 = abs(asfloat(r4.xyzw)) + float4(1e-07f, 1e-07f, 1e-07f, 1e-07f);
                        r1.xyzw = asuint((fxo_shader_fxo_precise_3335)).xyzw;
                        precise float4 fxo_shader_fxo_precise_3478 = float4(1.0f, 1.0f, 1.0f, 1.0f) / asfloat(r1.xyzw);
                        r1.xyzw = asuint((fxo_shader_fxo_precise_3478)).xyzw;
                        precise float4 fxo_shader_fxo_precise_3616 = asfloat(r1.xyzw) * fxo_icb_17[asuint((asfloat(r0.xxxx)).x)].xyzw;
                        r0.xyzw = asuint((fxo_shader_fxo_precise_3616)).xyzw;
                        r1.xyzw = asuint((tex2Dlod(g_halfResTexturePOINTSampler, float4(asfloat(r3.xyxx).xy, 0.0f, (0.0f).xxxx.x)).xyzw)).xyzw;
                        r3.xyzw = asuint((tex2Dlod(g_halfResTexturePOINTSampler, float4(asfloat(r3.zwzz).xy, 0.0f, (0.0f).xxxx.x)).xyzw)).xyzw;
                        r1.y = asuint((asfloat(r3.xxxx))).y;
                        r3.xyzw = asuint((tex2Dlod(g_halfResTexturePOINTSampler, float4(asfloat(r2.xyxx).xy, 0.0f, (0.0f).xxxx.x)).xyzw)).xyzw;
                        r2.xyzw = asuint((tex2Dlod(g_halfResTexturePOINTSampler, float4(asfloat(r2.zwzz).xy, 0.0f, (0.0f).xxxx.x)).xyzw)).xyzw;
                        r1.w = asuint((asfloat(r2.xxxx))).w;
                        r1.z = asuint((asfloat(r3.xxxx))).z;
                        precise float4 fxo_shader_fxo_precise_4388 = asfloat(r0.xyzw) * asfloat(r1.xyzw);
                        r1.xyzw = asuint((fxo_shader_fxo_precise_4388)).xyzw;
                        r0.x = asuint((dot(asfloat(r0.xyzw).xyzw, float4(1.0f, 1.0f, 1.0f, 1.0f).xyzw).xxxx)).x;
                        r0.y = asuint((dot(asfloat(r1.xyzw).xyzw, float4(1.0f, 1.0f, 1.0f, 1.0f).xyzw).xxxx)).y;
                    }
                    else if (fxo_selection0 == 1) {
                        uint4 r1 = 0u;
                        uint4 r2 = 0u;
                        uint4 r3 = 0u;
                        uint4 r4 = 0u;
                        uint4 r5 = 0u;
                        uint4 r6 = 0u;
                        static const float4 fxo_icb_18[4] =
                        {
                            asfloat(uint4(1058013184u, 1044381696u, 1044381696u, 1031798784u)),
                            asfloat(uint4(1044381696u, 1058013184u, 1031798784u, 1044381696u)),
                            asfloat(uint4(1044381696u, 1031798784u, 1058013184u, 1044381696u)),
                            asfloat(uint4(1031798784u, 1044381696u, 1044381696u, 1058013184u))
                        };

                        v0.xyzw = input.sv_position0;
                        v1.xyz = input.texcoord0;
                        v2.xy = input.texcoord1;

                        precise float4 fxo_shader_fxo_precise_0 = mad(v2.xyxx, float4(g_screen.x, g_screen.y, g_screen.z, g_screen.w).xyxx, float4(1.0f, 1.0f, 0.0f, 0.0f));
                        r0.xy = asuint((fxo_shader_fxo_precise_0)).xy;
                        precise float4 fxo_shader_fxo_precise_180 = asfloat(r0.xyxx) * float4(0.5f, 0.5f, 0.0f, 0.0f);
                        r0.xy = asuint((fxo_shader_fxo_precise_180)).xy;
                        r0.xy = asuint((frac(asfloat(r0.xyxx)))).xy;
                        precise float4 fxo_shader_fxo_precise_357 = asfloat(r0.xyxx) + asfloat(r0.xyxx);
                        r0.xy = asuint((fxo_shader_fxo_precise_357)).xy;
                        r0.xy = asuint((floor(asfloat(r0.xyxx)))).xy;
                        precise float4 fxo_shader_fxo_precise_525 = mad(asfloat(r0.yyyy), (2.0f).xxxx, asfloat(r0.xxxx));
                        r0.x = asuint((fxo_shader_fxo_precise_525)).x;
                        r0.x = asuint((asfloat(int4(asfloat(r0.xxxx))))).x;
                        r0.yz = asuint((saturate(v2.xxyx))).yz;
                        precise float4 fxo_shader_fxo_precise_757 = asfloat(r0.yyzy) * float4(g_DRRParams.x, g_DRRParams.y, g_DRRParams.z, g_DRRParams.w).xxyx;
                        r0.yz = asuint((fxo_shader_fxo_precise_757)).yz;
                        r1.xyzw = asuint((tex2Dlod(g_hierarchicalZMapSampler, float4(asfloat(r0.yzyy).xy, 0.0f, (0.0f).xxxx.x)).xyzw)).xyzw;
                        precise float4 fxo_shader_fxo_precise_1050 = mad(float4(g_screen.x, g_screen.y, g_screen.z, g_screen.w).zwzw, float4(1.0f, 1.0f, -1.0f, -1.0f), v2.xyxy);
                        r2.xyzw = asuint((fxo_shader_fxo_precise_1050)).xyzw;
                        r3.xyzw = asuint((saturate(asfloat(r2.zwxw)))).xyzw;
                        r2.xyzw = asuint((saturate(asfloat(r2.zyxy)))).xyzw;
                        precise float4 fxo_shader_fxo_precise_1358 = asfloat(r3.xyzw) * float4(g_DRRParams.x, g_DRRParams.y, g_DRRParams.z, g_DRRParams.w).xyxy;
                        r4.xyzw = asuint((fxo_shader_fxo_precise_1358)).xyzw;
                        precise float4 fxo_shader_fxo_precise_1537 = asfloat(r3.xyzw) * float4(g_halfResTextureDRRParams.x, g_halfResTextureDRRParams.y, g_halfResTextureDRRParams.z, g_halfResTextureDRRParams.w).xyxy;
                        r3.xyzw = asuint((fxo_shader_fxo_precise_1537)).xyzw;
                        r5.xyzw = asuint((tex2Dlod(g_hierarchicalZMapSampler, float4(asfloat(r4.xyxx).xy, 0.0f, (1.0f).xxxx.x)).xyzw)).xyzw;
                        r4.xyzw = asuint((tex2Dlod(g_hierarchicalZMapSampler, float4(asfloat(r4.zwzz).xy, 0.0f, (1.0f).xxxx.x)).xyzw)).xyzw;
                        r4.y = asuint((abs(asfloat(r4.xxxx)))).y;
                        r4.x = asuint((abs(asfloat(r5.xxxx)))).x;
                        precise float4 fxo_shader_fxo_precise_2106 = asfloat(r2.xyzw) * float4(g_DRRParams.x, g_DRRParams.y, g_DRRParams.z, g_DRRParams.w).xyxy;
                        r5.xyzw = asuint((fxo_shader_fxo_precise_2106)).xyzw;
                        precise float4 fxo_shader_fxo_precise_2285 = asfloat(r2.xyzw) * float4(g_halfResTextureDRRParams.x, g_halfResTextureDRRParams.y, g_halfResTextureDRRParams.z, g_halfResTextureDRRParams.w).xyxy;
                        r2.xyzw = asuint((fxo_shader_fxo_precise_2285)).xyzw;
                        r6.xyzw = asuint((tex2Dlod(g_hierarchicalZMapSampler, float4(asfloat(r5.xyxx).xy, 0.0f, (1.0f).xxxx.x)).xyzw)).xyzw;
                        r5.xyzw = asuint((tex2Dlod(g_hierarchicalZMapSampler, float4(asfloat(r5.zwzz).xy, 0.0f, (1.0f).xxxx.x)).xyzw)).xyzw;
                        r4.w = asuint((abs(asfloat(r5.xxxx)))).w;
                        r4.z = asuint((abs(asfloat(r6.xxxx)))).z;
                        precise float4 fxo_shader_fxo_precise_2854 = abs(asfloat(r1.xxxx)) + (-asfloat(r4.xyzw));
                        r4.xyzw = asuint((fxo_shader_fxo_precise_2854)).xyzw;
                        precise float4 fxo_shader_fxo_precise_2986 = abs(asfloat(r1.xxxx)) * (4.0f).xxxx;
                        r0.y = asuint((fxo_shader_fxo_precise_2986)).y;
                        r0.y = asuint((min(asfloat(r0.yyyy), (1.0f).xxxx))).y;
                        r0.y = asuint((rsqrt(asfloat(r0.yyyy)))).y;
                        precise float4 fxo_shader_fxo_precise_3211 = float4(1.0f, 1.0f, 1.0f, 1.0f) / asfloat(r0.yyyy);
                        o0.w = (fxo_shader_fxo_precise_3211).w;
                        precise float4 fxo_shader_fxo_precise_3335 = abs(asfloat(r4.xyzw)) + float4(1e-07f, 1e-07f, 1e-07f, 1e-07f);
                        r1.xyzw = asuint((fxo_shader_fxo_precise_3335)).xyzw;
                        precise float4 fxo_shader_fxo_precise_3478 = float4(1.0f, 1.0f, 1.0f, 1.0f) / asfloat(r1.xyzw);
                        r1.xyzw = asuint((fxo_shader_fxo_precise_3478)).xyzw;
                        precise float4 fxo_shader_fxo_precise_3616 = asfloat(r1.xyzw) * fxo_icb_18[asuint((asfloat(r0.xxxx)).x)].xyzw;
                        r0.xyzw = asuint((fxo_shader_fxo_precise_3616)).xyzw;
                        r1.xyzw = asuint((tex2Dlod(g_halfResTexturePOINTSampler, float4(asfloat(r3.xyxx).xy, 0.0f, (0.0f).xxxx.x)).yxzw)).xyzw;
                        r3.xyzw = asuint((tex2Dlod(g_halfResTexturePOINTSampler, float4(asfloat(r3.zwzz).xy, 0.0f, (0.0f).xxxx.x)).xyzw)).xyzw;
                        r4.x = asuint((asfloat(r1.yyyy))).x;
                        r4.y = asuint((asfloat(r3.xxxx))).y;
                        r1.y = asuint((asfloat(r3.yyyy))).y;
                        r3.xyzw = asuint((tex2Dlod(g_halfResTexturePOINTSampler, float4(asfloat(r2.xyxx).xy, 0.0f, (0.0f).xxxx.x)).xyzw)).xyzw;
                        r2.xyzw = asuint((tex2Dlod(g_halfResTexturePOINTSampler, float4(asfloat(r2.zwzz).xy, 0.0f, (0.0f).xxxx.x)).xyzw)).xyzw;
                        r4.z = asuint((asfloat(r3.xxxx))).z;
                        r1.z = asuint((asfloat(r3.yyyy))).z;
                        r4.w = asuint((asfloat(r2.xxxx))).w;
                        r1.w = asuint((asfloat(r2.yyyy))).w;
                        precise float4 fxo_shader_fxo_precise_4552 = asfloat(r0.xyzw) * asfloat(r1.xyzw);
                        r1.xyzw = asuint((fxo_shader_fxo_precise_4552)).xyzw;
                        r1.y = asuint((dot(asfloat(r1.xyzw).xyzw, float4(1.0f, 1.0f, 1.0f, 1.0f).xyzw).xxxx)).y;
                        precise float4 fxo_shader_fxo_precise_4769 = asfloat(r0.xyzw) * asfloat(r4.xyzw);
                        r2.xyzw = asuint((fxo_shader_fxo_precise_4769)).xyzw;
                        r0.x = asuint((dot(asfloat(r0.xyzw).xyzw, float4(1.0f, 1.0f, 1.0f, 1.0f).xyzw).xxxx)).x;
                        r1.x = asuint((dot(asfloat(r2.xyzw).xyzw, float4(1.0f, 1.0f, 1.0f, 1.0f).xyzw).xxxx)).x;
                        r1.z = asuint(((0.0f).xxxx)).z;
                        precise float4 fxo_shader_fxo_precise_5115 = asfloat(r1.xyzx) / asfloat(r0.xxxx);
                        o0.xyz = (fxo_shader_fxo_precise_5115).xyz;
                    }
                    else if (fxo_selection0 == 2) {
                        uint4 r1 = 0u;
                        uint4 r2 = 0u;
                        uint4 r3 = 0u;
                        uint4 r4 = 0u;
                        uint4 r5 = 0u;
                        uint4 r6 = 0u;
                        static const float4 fxo_icb_19[4] =
                        {
                            asfloat(uint4(1058013184u, 1044381696u, 1044381696u, 1031798784u)),
                            asfloat(uint4(1044381696u, 1058013184u, 1031798784u, 1044381696u)),
                            asfloat(uint4(1044381696u, 1031798784u, 1058013184u, 1044381696u)),
                            asfloat(uint4(1031798784u, 1044381696u, 1044381696u, 1058013184u))
                        };

                        v0.xyzw = input.sv_position0;
                        v1.xyz = input.texcoord0;
                        v2.xy = input.texcoord1;

                        precise float4 fxo_shader_fxo_precise_0 = mad(v2.xyxx, float4(g_screen.x, g_screen.y, g_screen.z, g_screen.w).xyxx, float4(1.0f, 1.0f, 0.0f, 0.0f));
                        r0.xy = asuint((fxo_shader_fxo_precise_0)).xy;
                        precise float4 fxo_shader_fxo_precise_180 = asfloat(r0.xyxx) * float4(0.5f, 0.5f, 0.0f, 0.0f);
                        r0.xy = asuint((fxo_shader_fxo_precise_180)).xy;
                        r0.xy = asuint((frac(asfloat(r0.xyxx)))).xy;
                        precise float4 fxo_shader_fxo_precise_357 = asfloat(r0.xyxx) + asfloat(r0.xyxx);
                        r0.xy = asuint((fxo_shader_fxo_precise_357)).xy;
                        r0.xy = asuint((floor(asfloat(r0.xyxx)))).xy;
                        precise float4 fxo_shader_fxo_precise_525 = mad(asfloat(r0.yyyy), (2.0f).xxxx, asfloat(r0.xxxx));
                        r0.x = asuint((fxo_shader_fxo_precise_525)).x;
                        r0.x = asuint((asfloat(int4(asfloat(r0.xxxx))))).x;
                        r0.yz = asuint((saturate(v2.xxyx))).yz;
                        precise float4 fxo_shader_fxo_precise_757 = asfloat(r0.yyzy) * float4(g_DRRParams.x, g_DRRParams.y, g_DRRParams.z, g_DRRParams.w).xxyx;
                        r0.yz = asuint((fxo_shader_fxo_precise_757)).yz;
                        r1.xyzw = asuint((tex2Dlod(g_hierarchicalZMapSampler, float4(asfloat(r0.yzyy).xy, 0.0f, (0.0f).xxxx.x)).xyzw)).xyzw;
                        precise float4 fxo_shader_fxo_precise_1050 = mad(float4(g_screen.x, g_screen.y, g_screen.z, g_screen.w).zwzw, float4(1.0f, 1.0f, -1.0f, -1.0f), v2.xyxy);
                        r2.xyzw = asuint((fxo_shader_fxo_precise_1050)).xyzw;
                        r3.xyzw = asuint((saturate(asfloat(r2.zwxw)))).xyzw;
                        r2.xyzw = asuint((saturate(asfloat(r2.zyxy)))).xyzw;
                        precise float4 fxo_shader_fxo_precise_1358 = asfloat(r3.xyzw) * float4(g_DRRParams.x, g_DRRParams.y, g_DRRParams.z, g_DRRParams.w).xyxy;
                        r4.xyzw = asuint((fxo_shader_fxo_precise_1358)).xyzw;
                        precise float4 fxo_shader_fxo_precise_1537 = asfloat(r3.xyzw) * float4(g_halfResTextureDRRParams.x, g_halfResTextureDRRParams.y, g_halfResTextureDRRParams.z, g_halfResTextureDRRParams.w).xyxy;
                        r3.xyzw = asuint((fxo_shader_fxo_precise_1537)).xyzw;
                        r5.xyzw = asuint((tex2Dlod(g_hierarchicalZMapSampler, float4(asfloat(r4.xyxx).xy, 0.0f, (1.0f).xxxx.x)).xyzw)).xyzw;
                        r4.xyzw = asuint((tex2Dlod(g_hierarchicalZMapSampler, float4(asfloat(r4.zwzz).xy, 0.0f, (1.0f).xxxx.x)).xyzw)).xyzw;
                        r4.y = asuint((abs(asfloat(r4.xxxx)))).y;
                        r4.x = asuint((abs(asfloat(r5.xxxx)))).x;
                        precise float4 fxo_shader_fxo_precise_2106 = asfloat(r2.xyzw) * float4(g_DRRParams.x, g_DRRParams.y, g_DRRParams.z, g_DRRParams.w).xyxy;
                        r5.xyzw = asuint((fxo_shader_fxo_precise_2106)).xyzw;
                        precise float4 fxo_shader_fxo_precise_2285 = asfloat(r2.xyzw) * float4(g_halfResTextureDRRParams.x, g_halfResTextureDRRParams.y, g_halfResTextureDRRParams.z, g_halfResTextureDRRParams.w).xyxy;
                        r2.xyzw = asuint((fxo_shader_fxo_precise_2285)).xyzw;
                        r6.xyzw = asuint((tex2Dlod(g_hierarchicalZMapSampler, float4(asfloat(r5.xyxx).xy, 0.0f, (1.0f).xxxx.x)).xyzw)).xyzw;
                        r5.xyzw = asuint((tex2Dlod(g_hierarchicalZMapSampler, float4(asfloat(r5.zwzz).xy, 0.0f, (1.0f).xxxx.x)).xyzw)).xyzw;
                        r4.w = asuint((abs(asfloat(r5.xxxx)))).w;
                        r4.z = asuint((abs(asfloat(r6.xxxx)))).z;
                        precise float4 fxo_shader_fxo_precise_2854 = abs(asfloat(r1.xxxx)) + (-asfloat(r4.xyzw));
                        r4.xyzw = asuint((fxo_shader_fxo_precise_2854)).xyzw;
                        precise float4 fxo_shader_fxo_precise_2986 = abs(asfloat(r1.xxxx)) * (4.0f).xxxx;
                        r0.y = asuint((fxo_shader_fxo_precise_2986)).y;
                        r0.y = asuint((min(asfloat(r0.yyyy), (1.0f).xxxx))).y;
                        r0.y = asuint((rsqrt(asfloat(r0.yyyy)))).y;
                        precise float4 fxo_shader_fxo_precise_3211 = float4(1.0f, 1.0f, 1.0f, 1.0f) / asfloat(r0.yyyy);
                        o0.w = (fxo_shader_fxo_precise_3211).w;
                        precise float4 fxo_shader_fxo_precise_3335 = abs(asfloat(r4.xyzw)) + float4(1e-07f, 1e-07f, 1e-07f, 1e-07f);
                        r1.xyzw = asuint((fxo_shader_fxo_precise_3335)).xyzw;
                        precise float4 fxo_shader_fxo_precise_3478 = float4(1.0f, 1.0f, 1.0f, 1.0f) / asfloat(r1.xyzw);
                        r1.xyzw = asuint((fxo_shader_fxo_precise_3478)).xyzw;
                        precise float4 fxo_shader_fxo_precise_3616 = asfloat(r1.xyzw) * fxo_icb_19[asuint((asfloat(r0.xxxx)).x)].xyzw;
                        r0.xyzw = asuint((fxo_shader_fxo_precise_3616)).xyzw;
                        r1.x = asuint((dot(asfloat(r0.xyzw).xyzw, float4(1.0f, 1.0f, 1.0f, 1.0f).xyzw).xxxx)).x;
                        r4.xyzw = asuint((tex2Dlod(g_halfResTexturePOINTSampler, float4(asfloat(r3.xyxx).xy, 0.0f, (0.0f).xxxx.x)).yxzw)).xyzw;
                        r3.xyzw = asuint((tex2Dlod(g_halfResTexturePOINTSampler, float4(asfloat(r3.zwzz).xy, 0.0f, (0.0f).xxxx.x)).xzyw)).xyzw;
                        r5.x = asuint((asfloat(r4.yyyy))).x;
                        r5.y = asuint((asfloat(r3.xxxx))).y;
                        r6.xyzw = asuint((tex2Dlod(g_halfResTexturePOINTSampler, float4(asfloat(r2.xyxx).xy, 0.0f, (0.0f).xxxx.x)).xyzw)).xyzw;
                        r2.xyzw = asuint((tex2Dlod(g_halfResTexturePOINTSampler, float4(asfloat(r2.zwzz).xy, 0.0f, (0.0f).xxxx.x)).xyzw)).xyzw;
                        r5.z = asuint((asfloat(r6.xxxx))).z;
                        r5.w = asuint((asfloat(r2.xxxx))).w;
                        precise float4 fxo_shader_fxo_precise_4522 = asfloat(r0.xyzw) * asfloat(r5.xyzw);
                        r5.xyzw = asuint((fxo_shader_fxo_precise_4522)).xyzw;
                        r5.x = asuint((dot(asfloat(r5.xyzw).xyzw, float4(1.0f, 1.0f, 1.0f, 1.0f).xyzw).xxxx)).x;
                        r3.x = asuint((asfloat(r4.zzzz))).x;
                        r4.y = asuint((asfloat(r3.zzzz))).y;
                        r4.z = asuint((asfloat(r6.yyyy))).z;
                        r3.z = asuint((asfloat(r6.zzzz))).z;
                        r4.w = asuint((asfloat(r2.yyyy))).w;
                        r3.w = asuint((asfloat(r2.zzzz))).w;
                        precise float4 fxo_shader_fxo_precise_4985 = asfloat(r0.xyzw) * asfloat(r3.xyzw);
                        r2.xyzw = asuint((fxo_shader_fxo_precise_4985)).xyzw;
                        precise float4 fxo_shader_fxo_precise_5109 = asfloat(r0.xyzw) * asfloat(r4.xyzw);
                        r0.xyzw = asuint((fxo_shader_fxo_precise_5109)).xyzw;
                        r5.y = asuint((dot(asfloat(r0.xyzw).xyzw, float4(1.0f, 1.0f, 1.0f, 1.0f).xyzw).xxxx)).y;
                        r5.z = asuint((dot(asfloat(r2.xyzw).xyzw, float4(1.0f, 1.0f, 1.0f, 1.0f).xyzw).xxxx)).z;
                        precise float4 fxo_shader_fxo_precise_5419 = asfloat(r5.xyzx) / asfloat(r1.xxxx);
                        o0.xyz = (fxo_shader_fxo_precise_5419).xyz;
                    }
                    else {
                        uint4 r1 = 0u;
                        uint4 r2 = 0u;
                        uint4 r3 = 0u;
                        uint4 r4 = 0u;
                        uint4 r5 = 0u;
                        uint4 r6 = 0u;
                        static const float4 fxo_icb_20[4] =
                        {
                            asfloat(uint4(1058013184u, 1044381696u, 1044381696u, 1031798784u)),
                            asfloat(uint4(1044381696u, 1058013184u, 1031798784u, 1044381696u)),
                            asfloat(uint4(1044381696u, 1031798784u, 1058013184u, 1044381696u)),
                            asfloat(uint4(1031798784u, 1044381696u, 1044381696u, 1058013184u))
                        };

                        v0.xyzw = input.sv_position0;
                        v1.xyz = input.texcoord0;
                        v2.xy = input.texcoord1;

                        precise float4 fxo_shader_fxo_precise_0 = mad(v2.xyxx, float4(g_screen.x, g_screen.y, g_screen.z, g_screen.w).xyxx, float4(1.0f, 1.0f, 0.0f, 0.0f));
                        r0.xy = asuint((fxo_shader_fxo_precise_0)).xy;
                        precise float4 fxo_shader_fxo_precise_180 = asfloat(r0.xyxx) * float4(0.5f, 0.5f, 0.0f, 0.0f);
                        r0.xy = asuint((fxo_shader_fxo_precise_180)).xy;
                        r0.xy = asuint((frac(asfloat(r0.xyxx)))).xy;
                        precise float4 fxo_shader_fxo_precise_357 = asfloat(r0.xyxx) + asfloat(r0.xyxx);
                        r0.xy = asuint((fxo_shader_fxo_precise_357)).xy;
                        r0.xy = asuint((floor(asfloat(r0.xyxx)))).xy;
                        precise float4 fxo_shader_fxo_precise_525 = mad(asfloat(r0.yyyy), (2.0f).xxxx, asfloat(r0.xxxx));
                        r0.x = asuint((fxo_shader_fxo_precise_525)).x;
                        r0.x = asuint((asfloat(int4(asfloat(r0.xxxx))))).x;
                        r0.yz = asuint((saturate(v2.xxyx))).yz;
                        precise float4 fxo_shader_fxo_precise_757 = asfloat(r0.yyzy) * float4(g_DRRParams.x, g_DRRParams.y, g_DRRParams.z, g_DRRParams.w).xxyx;
                        r0.yz = asuint((fxo_shader_fxo_precise_757)).yz;
                        r1.xyzw = asuint((tex2Dlod(g_hierarchicalZMapSampler, float4(asfloat(r0.yzyy).xy, 0.0f, (0.0f).xxxx.x)).xyzw)).xyzw;
                        precise float4 fxo_shader_fxo_precise_1050 = mad(float4(g_screen.x, g_screen.y, g_screen.z, g_screen.w).zwzw, float4(1.0f, 1.0f, -1.0f, -1.0f), v2.xyxy);
                        r2.xyzw = asuint((fxo_shader_fxo_precise_1050)).xyzw;
                        r3.xyzw = asuint((saturate(asfloat(r2.zwxw)))).xyzw;
                        r2.xyzw = asuint((saturate(asfloat(r2.zyxy)))).xyzw;
                        precise float4 fxo_shader_fxo_precise_1358 = asfloat(r3.xyzw) * float4(g_DRRParams.x, g_DRRParams.y, g_DRRParams.z, g_DRRParams.w).xyxy;
                        r4.xyzw = asuint((fxo_shader_fxo_precise_1358)).xyzw;
                        precise float4 fxo_shader_fxo_precise_1537 = asfloat(r3.xyzw) * float4(g_halfResTextureDRRParams.x, g_halfResTextureDRRParams.y, g_halfResTextureDRRParams.z, g_halfResTextureDRRParams.w).xyxy;
                        r3.xyzw = asuint((fxo_shader_fxo_precise_1537)).xyzw;
                        r5.xyzw = asuint((tex2Dlod(g_hierarchicalZMapSampler, float4(asfloat(r4.xyxx).xy, 0.0f, (1.0f).xxxx.x)).xyzw)).xyzw;
                        r4.xyzw = asuint((tex2Dlod(g_hierarchicalZMapSampler, float4(asfloat(r4.zwzz).xy, 0.0f, (1.0f).xxxx.x)).xyzw)).xyzw;
                        r4.y = asuint((abs(asfloat(r4.xxxx)))).y;
                        r4.x = asuint((abs(asfloat(r5.xxxx)))).x;
                        precise float4 fxo_shader_fxo_precise_2106 = asfloat(r2.xyzw) * float4(g_DRRParams.x, g_DRRParams.y, g_DRRParams.z, g_DRRParams.w).xyxy;
                        r5.xyzw = asuint((fxo_shader_fxo_precise_2106)).xyzw;
                        precise float4 fxo_shader_fxo_precise_2285 = asfloat(r2.xyzw) * float4(g_halfResTextureDRRParams.x, g_halfResTextureDRRParams.y, g_halfResTextureDRRParams.z, g_halfResTextureDRRParams.w).xyxy;
                        r2.xyzw = asuint((fxo_shader_fxo_precise_2285)).xyzw;
                        r6.xyzw = asuint((tex2Dlod(g_hierarchicalZMapSampler, float4(asfloat(r5.xyxx).xy, 0.0f, (1.0f).xxxx.x)).xyzw)).xyzw;
                        r5.xyzw = asuint((tex2Dlod(g_hierarchicalZMapSampler, float4(asfloat(r5.zwzz).xy, 0.0f, (1.0f).xxxx.x)).xyzw)).xyzw;
                        r4.w = asuint((abs(asfloat(r5.xxxx)))).w;
                        r4.z = asuint((abs(asfloat(r6.xxxx)))).z;
                        precise float4 fxo_shader_fxo_precise_2854 = abs(asfloat(r1.xxxx)) + (-asfloat(r4.xyzw));
                        r4.xyzw = asuint((fxo_shader_fxo_precise_2854)).xyzw;
                        precise float4 fxo_shader_fxo_precise_2986 = abs(asfloat(r1.xxxx)) * (4.0f).xxxx;
                        r0.y = asuint((fxo_shader_fxo_precise_2986)).y;
                        r0.y = asuint((min(asfloat(r0.yyyy), (1.0f).xxxx))).y;
                        r0.y = asuint((rsqrt(asfloat(r0.yyyy)))).y;
                        precise float4 fxo_shader_fxo_precise_3211 = float4(1.0f, 1.0f, 1.0f, 1.0f) / asfloat(r0.yyyy);
                        o0.w = (fxo_shader_fxo_precise_3211).w;
                        precise float4 fxo_shader_fxo_precise_3335 = abs(asfloat(r4.xyzw)) + float4(1e-07f, 1e-07f, 1e-07f, 1e-07f);
                        r1.xyzw = asuint((fxo_shader_fxo_precise_3335)).xyzw;
                        precise float4 fxo_shader_fxo_precise_3478 = float4(1.0f, 1.0f, 1.0f, 1.0f) / asfloat(r1.xyzw);
                        r1.xyzw = asuint((fxo_shader_fxo_precise_3478)).xyzw;
                        precise float4 fxo_shader_fxo_precise_3616 = asfloat(r1.xyzw) * fxo_icb_20[asuint((asfloat(r0.xxxx)).x)].xyzw;
                        r0.xyzw = asuint((fxo_shader_fxo_precise_3616)).xyzw;
                        r1.x = asuint((dot(asfloat(r0.xyzw).xyzw, float4(1.0f, 1.0f, 1.0f, 1.0f).xyzw).xxxx)).x;
                        r4.xyzw = asuint((tex2Dlod(g_halfResTexturePOINTSampler, float4(asfloat(r3.xyxx).xy, 0.0f, (0.0f).xxxx.x)).yxzw)).xyzw;
                        r3.xyzw = asuint((tex2Dlod(g_halfResTexturePOINTSampler, float4(asfloat(r3.zwzz).xy, 0.0f, (0.0f).xxxx.x)).xzyw)).xyzw;
                        r5.x = asuint((asfloat(r4.yyyy))).x;
                        r5.y = asuint((asfloat(r3.xxxx))).y;
                        r6.xyzw = asuint((tex2Dlod(g_halfResTexturePOINTSampler, float4(asfloat(r2.xyxx).xy, 0.0f, (0.0f).xxxx.x)).xyzw)).xyzw;
                        r2.xyzw = asuint((tex2Dlod(g_halfResTexturePOINTSampler, float4(asfloat(r2.zwzz).xy, 0.0f, (0.0f).xxxx.x)).xyzw)).xyzw;
                        r5.z = asuint((asfloat(r6.xxxx))).z;
                        r5.w = asuint((asfloat(r2.xxxx))).w;
                        precise float4 fxo_shader_fxo_precise_4522 = asfloat(r0.xyzw) * asfloat(r5.xyzw);
                        r5.xyzw = asuint((fxo_shader_fxo_precise_4522)).xyzw;
                        r5.x = asuint((dot(asfloat(r5.xyzw).xyzw, float4(1.0f, 1.0f, 1.0f, 1.0f).xyzw).xxxx)).x;
                        r3.x = asuint((asfloat(r4.zzzz))).x;
                        r4.y = asuint((asfloat(r3.zzzz))).y;
                        r4.z = asuint((asfloat(r6.yyyy))).z;
                        r3.z = asuint((asfloat(r6.zzzz))).z;
                        r4.w = asuint((asfloat(r2.yyyy))).w;
                        r3.w = asuint((asfloat(r2.zzzz))).w;
                        precise float4 fxo_shader_fxo_precise_4985 = asfloat(r0.xyzw) * asfloat(r3.xyzw);
                        r2.xyzw = asuint((fxo_shader_fxo_precise_4985)).xyzw;
                        precise float4 fxo_shader_fxo_precise_5109 = asfloat(r0.xyzw) * asfloat(r4.xyzw);
                        r0.xyzw = asuint((fxo_shader_fxo_precise_5109)).xyzw;
                        r5.y = asuint((dot(asfloat(r0.xyzw).xyzw, float4(1.0f, 1.0f, 1.0f, 1.0f).xyzw).xxxx)).y;
                        r5.z = asuint((dot(asfloat(r2.xyzw).xyzw, float4(1.0f, 1.0f, 1.0f, 1.0f).xyzw).xxxx)).z;
                        precise float4 fxo_shader_fxo_precise_5419 = asfloat(r5.xyzx) / asfloat(r1.xxxx);
                        o0.xyz = (fxo_shader_fxo_precise_5419).xyz;
                    }
                }
            }
            else {
                if (fxo_selection1 == true) {
                    if (fxo_selection0 == 0) {
                        uint4 r1 = 0u;
                        uint4 r2 = 0u;
                        uint4 r3 = 0u;
                        uint4 r4 = 0u;
                        uint4 r5 = 0u;

                        v0.xyzw = input.sv_position0;
                        v1.xyz = input.texcoord0;
                        v2.xy = input.texcoord1;

                        r0.xy = asuint((saturate(v2.xyxx))).xy;
                        precise float4 fxo_shader_fxo_precise_44 = asfloat(r0.xyxx) * float4(g_DRRParams.x, g_DRRParams.y, g_DRRParams.z, g_DRRParams.w).xyxx;
                        r0.xy = asuint((fxo_shader_fxo_precise_44)).xy;
                        r0.xyzw = asuint((tex2Dlod(g_hierarchicalZMapSampler, float4(asfloat(r0.xyxx).xy, 0.0f, (0.0f).xxxx.x)).xyzw)).xyzw;
                        precise float4 fxo_shader_fxo_precise_335 = mad(float4(g_screen.x, g_screen.y, g_screen.z, g_screen.w).zwzw, float4(1.0f, 1.0f, -1.0f, -1.0f), v2.xyxy);
                        r1.xyzw = asuint((fxo_shader_fxo_precise_335)).xyzw;
                        r2.xyzw = asuint((saturate(asfloat(r1.zwxw)))).xyzw;
                        r1.xyzw = asuint((saturate(asfloat(r1.zyxy)))).xyzw;
                        precise float4 fxo_shader_fxo_precise_637 = asfloat(r2.xyzw) * float4(g_DRRParams.x, g_DRRParams.y, g_DRRParams.z, g_DRRParams.w).xyxy;
                        r3.xyzw = asuint((fxo_shader_fxo_precise_637)).xyzw;
                        precise float4 fxo_shader_fxo_precise_814 = asfloat(r2.xyzw) * float4(g_halfResTextureDRRParams.x, g_halfResTextureDRRParams.y, g_halfResTextureDRRParams.z, g_halfResTextureDRRParams.w).xyxy;
                        r2.xyzw = asuint((fxo_shader_fxo_precise_814)).xyzw;
                        r4.xyzw = asuint((tex2Dlod(g_hierarchicalZMapSampler, float4(asfloat(r3.xyxx).xy, 0.0f, (1.0f).xxxx.x)).xyzw)).xyzw;
                        r3.xyzw = asuint((tex2Dlod(g_hierarchicalZMapSampler, float4(asfloat(r3.zwzz).xy, 0.0f, (1.0f).xxxx.x)).xyzw)).xyzw;
                        r3.y = asuint((abs(asfloat(r3.xxxx)))).y;
                        r3.x = asuint((abs(asfloat(r4.xxxx)))).x;
                        precise float4 fxo_shader_fxo_precise_1379 = asfloat(r1.xyzw) * float4(g_DRRParams.x, g_DRRParams.y, g_DRRParams.z, g_DRRParams.w).xyxy;
                        r4.xyzw = asuint((fxo_shader_fxo_precise_1379)).xyzw;
                        precise float4 fxo_shader_fxo_precise_1558 = asfloat(r1.xyzw) * float4(g_halfResTextureDRRParams.x, g_halfResTextureDRRParams.y, g_halfResTextureDRRParams.z, g_halfResTextureDRRParams.w).xyxy;
                        r1.xyzw = asuint((fxo_shader_fxo_precise_1558)).xyzw;
                        r5.xyzw = asuint((tex2Dlod(g_hierarchicalZMapSampler, float4(asfloat(r4.xyxx).xy, 0.0f, (1.0f).xxxx.x)).xyzw)).xyzw;
                        r4.xyzw = asuint((tex2Dlod(g_hierarchicalZMapSampler, float4(asfloat(r4.zwzz).xy, 0.0f, (1.0f).xxxx.x)).xyzw)).xyzw;
                        r3.w = asuint((abs(asfloat(r4.xxxx)))).w;
                        r3.z = asuint((abs(asfloat(r5.xxxx)))).z;
                        precise float4 fxo_shader_fxo_precise_2125 = abs(asfloat(r0.xxxx)) + (-asfloat(r3.xyzw));
                        r3.xyzw = asuint((fxo_shader_fxo_precise_2125)).xyzw;
                        precise float4 fxo_shader_fxo_precise_2257 = abs(asfloat(r0.xxxx)) * (4.0f).xxxx;
                        r0.x = asuint((fxo_shader_fxo_precise_2257)).x;
                        r0.x = asuint((min(asfloat(r0.xxxx), (1.0f).xxxx))).x;
                        r0.x = asuint((rsqrt(asfloat(r0.xxxx)))).x;
                        precise float4 fxo_shader_fxo_precise_2481 = float4(1.0f, 1.0f, 1.0f, 1.0f) / asfloat(r0.xxxx);
                        o0.w = (fxo_shader_fxo_precise_2481).w;
                        precise float4 fxo_shader_fxo_precise_2605 = abs(asfloat(r3.xyzw)) + float4(1e-07f, 1e-07f, 1e-07f, 1e-07f);
                        r0.xyzw = asuint((fxo_shader_fxo_precise_2605)).xyzw;
                        precise float4 fxo_shader_fxo_precise_2748 = float4(1.0f, 1.0f, 1.0f, 1.0f) / asfloat(r0.xyzw);
                        r0.xyzw = asuint((fxo_shader_fxo_precise_2748)).xyzw;
                        r3.xyzw = asuint((tex2Dlod(g_halfResTexturePOINTSampler, float4(asfloat(r2.xyxx).xy, 0.0f, (0.0f).xxxx.x)).xyzw)).xyzw;
                        r2.xyzw = asuint((tex2Dlod(g_halfResTexturePOINTSampler, float4(asfloat(r2.zwzz).xy, 0.0f, (0.0f).xxxx.x)).xyzw)).xyzw;
                        r3.y = asuint((asfloat(r2.xxxx))).y;
                        r2.xyzw = asuint((tex2Dlod(g_halfResTexturePOINTSampler, float4(asfloat(r1.xyxx).xy, 0.0f, (0.0f).xxxx.x)).xyzw)).xyzw;
                        r1.xyzw = asuint((tex2Dlod(g_halfResTexturePOINTSampler, float4(asfloat(r1.zwzz).xy, 0.0f, (0.0f).xxxx.x)).xyzw)).xyzw;
                        r3.w = asuint((asfloat(r1.xxxx))).w;
                        r3.z = asuint((asfloat(r2.xxxx))).z;
                        precise float4 fxo_shader_fxo_precise_3505 = asfloat(r0.xyzw) * asfloat(r3.xyzw);
                        r1.xyzw = asuint((fxo_shader_fxo_precise_3505)).xyzw;
                        r0.x = asuint((dot(asfloat(r0.xyzw).xyzw, float4(1.0f, 1.0f, 1.0f, 1.0f).xyzw).xxxx)).x;
                        r0.y = asuint((dot(asfloat(r1.xyzw).xyzw, float4(1.0f, 1.0f, 1.0f, 1.0f).xyzw).xxxx)).y;
                    }
                    else if (fxo_selection0 == 1) {
                        uint4 r1 = 0u;
                        uint4 r2 = 0u;
                        uint4 r3 = 0u;
                        uint4 r4 = 0u;
                        uint4 r5 = 0u;

                        v0.xyzw = input.sv_position0;
                        v1.xyz = input.texcoord0;
                        v2.xy = input.texcoord1;

                        r0.xy = asuint((saturate(v2.xyxx))).xy;
                        precise float4 fxo_shader_fxo_precise_44 = asfloat(r0.xyxx) * float4(g_DRRParams.x, g_DRRParams.y, g_DRRParams.z, g_DRRParams.w).xyxx;
                        r0.xy = asuint((fxo_shader_fxo_precise_44)).xy;
                        r0.xyzw = asuint((tex2Dlod(g_hierarchicalZMapSampler, float4(asfloat(r0.xyxx).xy, 0.0f, (0.0f).xxxx.x)).xyzw)).xyzw;
                        precise float4 fxo_shader_fxo_precise_335 = mad(float4(g_screen.x, g_screen.y, g_screen.z, g_screen.w).zwzw, float4(1.0f, 1.0f, -1.0f, -1.0f), v2.xyxy);
                        r1.xyzw = asuint((fxo_shader_fxo_precise_335)).xyzw;
                        r2.xyzw = asuint((saturate(asfloat(r1.zwxw)))).xyzw;
                        r1.xyzw = asuint((saturate(asfloat(r1.zyxy)))).xyzw;
                        precise float4 fxo_shader_fxo_precise_637 = asfloat(r2.xyzw) * float4(g_DRRParams.x, g_DRRParams.y, g_DRRParams.z, g_DRRParams.w).xyxy;
                        r3.xyzw = asuint((fxo_shader_fxo_precise_637)).xyzw;
                        precise float4 fxo_shader_fxo_precise_814 = asfloat(r2.xyzw) * float4(g_halfResTextureDRRParams.x, g_halfResTextureDRRParams.y, g_halfResTextureDRRParams.z, g_halfResTextureDRRParams.w).xyxy;
                        r2.xyzw = asuint((fxo_shader_fxo_precise_814)).xyzw;
                        r4.xyzw = asuint((tex2Dlod(g_hierarchicalZMapSampler, float4(asfloat(r3.xyxx).xy, 0.0f, (1.0f).xxxx.x)).xyzw)).xyzw;
                        r3.xyzw = asuint((tex2Dlod(g_hierarchicalZMapSampler, float4(asfloat(r3.zwzz).xy, 0.0f, (1.0f).xxxx.x)).xyzw)).xyzw;
                        r3.y = asuint((abs(asfloat(r3.xxxx)))).y;
                        r3.x = asuint((abs(asfloat(r4.xxxx)))).x;
                        precise float4 fxo_shader_fxo_precise_1379 = asfloat(r1.xyzw) * float4(g_DRRParams.x, g_DRRParams.y, g_DRRParams.z, g_DRRParams.w).xyxy;
                        r4.xyzw = asuint((fxo_shader_fxo_precise_1379)).xyzw;
                        precise float4 fxo_shader_fxo_precise_1558 = asfloat(r1.xyzw) * float4(g_halfResTextureDRRParams.x, g_halfResTextureDRRParams.y, g_halfResTextureDRRParams.z, g_halfResTextureDRRParams.w).xyxy;
                        r1.xyzw = asuint((fxo_shader_fxo_precise_1558)).xyzw;
                        r5.xyzw = asuint((tex2Dlod(g_hierarchicalZMapSampler, float4(asfloat(r4.xyxx).xy, 0.0f, (1.0f).xxxx.x)).xyzw)).xyzw;
                        r4.xyzw = asuint((tex2Dlod(g_hierarchicalZMapSampler, float4(asfloat(r4.zwzz).xy, 0.0f, (1.0f).xxxx.x)).xyzw)).xyzw;
                        r3.w = asuint((abs(asfloat(r4.xxxx)))).w;
                        r3.z = asuint((abs(asfloat(r5.xxxx)))).z;
                        precise float4 fxo_shader_fxo_precise_2125 = abs(asfloat(r0.xxxx)) + (-asfloat(r3.xyzw));
                        r3.xyzw = asuint((fxo_shader_fxo_precise_2125)).xyzw;
                        precise float4 fxo_shader_fxo_precise_2257 = abs(asfloat(r0.xxxx)) * (4.0f).xxxx;
                        r0.x = asuint((fxo_shader_fxo_precise_2257)).x;
                        r0.x = asuint((min(asfloat(r0.xxxx), (1.0f).xxxx))).x;
                        r0.x = asuint((rsqrt(asfloat(r0.xxxx)))).x;
                        precise float4 fxo_shader_fxo_precise_2481 = float4(1.0f, 1.0f, 1.0f, 1.0f) / asfloat(r0.xxxx);
                        o0.w = (fxo_shader_fxo_precise_2481).w;
                        precise float4 fxo_shader_fxo_precise_2605 = abs(asfloat(r3.xyzw)) + float4(1e-07f, 1e-07f, 1e-07f, 1e-07f);
                        r0.xyzw = asuint((fxo_shader_fxo_precise_2605)).xyzw;
                        precise float4 fxo_shader_fxo_precise_2748 = float4(1.0f, 1.0f, 1.0f, 1.0f) / asfloat(r0.xyzw);
                        r0.xyzw = asuint((fxo_shader_fxo_precise_2748)).xyzw;
                        r3.xyzw = asuint((tex2Dlod(g_halfResTexturePOINTSampler, float4(asfloat(r2.xyxx).xy, 0.0f, (0.0f).xxxx.x)).yxzw)).xyzw;
                        r2.xyzw = asuint((tex2Dlod(g_halfResTexturePOINTSampler, float4(asfloat(r2.zwzz).xy, 0.0f, (0.0f).xxxx.x)).xyzw)).xyzw;
                        r4.x = asuint((asfloat(r3.yyyy))).x;
                        r4.y = asuint((asfloat(r2.xxxx))).y;
                        r3.y = asuint((asfloat(r2.yyyy))).y;
                        r2.xyzw = asuint((tex2Dlod(g_halfResTexturePOINTSampler, float4(asfloat(r1.xyxx).xy, 0.0f, (0.0f).xxxx.x)).xyzw)).xyzw;
                        r1.xyzw = asuint((tex2Dlod(g_halfResTexturePOINTSampler, float4(asfloat(r1.zwzz).xy, 0.0f, (0.0f).xxxx.x)).xyzw)).xyzw;
                        r4.z = asuint((asfloat(r2.xxxx))).z;
                        r3.z = asuint((asfloat(r2.yyyy))).z;
                        r4.w = asuint((asfloat(r1.xxxx))).w;
                        r3.w = asuint((asfloat(r1.yyyy))).w;
                        precise float4 fxo_shader_fxo_precise_3669 = asfloat(r0.xyzw) * asfloat(r3.xyzw);
                        r1.xyzw = asuint((fxo_shader_fxo_precise_3669)).xyzw;
                        r1.y = asuint((dot(asfloat(r1.xyzw).xyzw, float4(1.0f, 1.0f, 1.0f, 1.0f).xyzw).xxxx)).y;
                        precise float4 fxo_shader_fxo_precise_3886 = asfloat(r0.xyzw) * asfloat(r4.xyzw);
                        r2.xyzw = asuint((fxo_shader_fxo_precise_3886)).xyzw;
                        r0.x = asuint((dot(asfloat(r0.xyzw).xyzw, float4(1.0f, 1.0f, 1.0f, 1.0f).xyzw).xxxx)).x;
                        r1.x = asuint((dot(asfloat(r2.xyzw).xyzw, float4(1.0f, 1.0f, 1.0f, 1.0f).xyzw).xxxx)).x;
                        r1.z = asuint(((0.0f).xxxx)).z;
                        precise float4 fxo_shader_fxo_precise_4232 = asfloat(r1.xyzx) / asfloat(r0.xxxx);
                        o0.xyz = (fxo_shader_fxo_precise_4232).xyz;
                    }
                    else {
                        uint4 r1 = 0u;
                        uint4 r2 = 0u;
                        uint4 r3 = 0u;
                        uint4 r4 = 0u;
                        uint4 r5 = 0u;
                        uint4 r6 = 0u;

                        v0.xyzw = input.sv_position0;
                        v1.xyz = input.texcoord0;
                        v2.xy = input.texcoord1;

                        r0.xy = asuint((saturate(v2.xyxx))).xy;
                        precise float4 fxo_shader_fxo_precise_44 = asfloat(r0.xyxx) * float4(g_DRRParams.x, g_DRRParams.y, g_DRRParams.z, g_DRRParams.w).xyxx;
                        r0.xy = asuint((fxo_shader_fxo_precise_44)).xy;
                        r0.xyzw = asuint((tex2Dlod(g_hierarchicalZMapSampler, float4(asfloat(r0.xyxx).xy, 0.0f, (0.0f).xxxx.x)).xyzw)).xyzw;
                        precise float4 fxo_shader_fxo_precise_335 = mad(float4(g_screen.x, g_screen.y, g_screen.z, g_screen.w).zwzw, float4(1.0f, 1.0f, -1.0f, -1.0f), v2.xyxy);
                        r1.xyzw = asuint((fxo_shader_fxo_precise_335)).xyzw;
                        r2.xyzw = asuint((saturate(asfloat(r1.zwxw)))).xyzw;
                        r1.xyzw = asuint((saturate(asfloat(r1.zyxy)))).xyzw;
                        precise float4 fxo_shader_fxo_precise_637 = asfloat(r2.xyzw) * float4(g_DRRParams.x, g_DRRParams.y, g_DRRParams.z, g_DRRParams.w).xyxy;
                        r3.xyzw = asuint((fxo_shader_fxo_precise_637)).xyzw;
                        precise float4 fxo_shader_fxo_precise_814 = asfloat(r2.xyzw) * float4(g_halfResTextureDRRParams.x, g_halfResTextureDRRParams.y, g_halfResTextureDRRParams.z, g_halfResTextureDRRParams.w).xyxy;
                        r2.xyzw = asuint((fxo_shader_fxo_precise_814)).xyzw;
                        r4.xyzw = asuint((tex2Dlod(g_hierarchicalZMapSampler, float4(asfloat(r3.xyxx).xy, 0.0f, (1.0f).xxxx.x)).xyzw)).xyzw;
                        r3.xyzw = asuint((tex2Dlod(g_hierarchicalZMapSampler, float4(asfloat(r3.zwzz).xy, 0.0f, (1.0f).xxxx.x)).xyzw)).xyzw;
                        r3.y = asuint((abs(asfloat(r3.xxxx)))).y;
                        r3.x = asuint((abs(asfloat(r4.xxxx)))).x;
                        precise float4 fxo_shader_fxo_precise_1379 = asfloat(r1.xyzw) * float4(g_DRRParams.x, g_DRRParams.y, g_DRRParams.z, g_DRRParams.w).xyxy;
                        r4.xyzw = asuint((fxo_shader_fxo_precise_1379)).xyzw;
                        precise float4 fxo_shader_fxo_precise_1558 = asfloat(r1.xyzw) * float4(g_halfResTextureDRRParams.x, g_halfResTextureDRRParams.y, g_halfResTextureDRRParams.z, g_halfResTextureDRRParams.w).xyxy;
                        r1.xyzw = asuint((fxo_shader_fxo_precise_1558)).xyzw;
                        r5.xyzw = asuint((tex2Dlod(g_hierarchicalZMapSampler, float4(asfloat(r4.xyxx).xy, 0.0f, (1.0f).xxxx.x)).xyzw)).xyzw;
                        r4.xyzw = asuint((tex2Dlod(g_hierarchicalZMapSampler, float4(asfloat(r4.zwzz).xy, 0.0f, (1.0f).xxxx.x)).xyzw)).xyzw;
                        r3.w = asuint((abs(asfloat(r4.xxxx)))).w;
                        r3.z = asuint((abs(asfloat(r5.xxxx)))).z;
                        precise float4 fxo_shader_fxo_precise_2125 = abs(asfloat(r0.xxxx)) + (-asfloat(r3.xyzw));
                        r3.xyzw = asuint((fxo_shader_fxo_precise_2125)).xyzw;
                        precise float4 fxo_shader_fxo_precise_2257 = abs(asfloat(r0.xxxx)) * (4.0f).xxxx;
                        r0.x = asuint((fxo_shader_fxo_precise_2257)).x;
                        r0.x = asuint((min(asfloat(r0.xxxx), (1.0f).xxxx))).x;
                        r0.x = asuint((rsqrt(asfloat(r0.xxxx)))).x;
                        precise float4 fxo_shader_fxo_precise_2481 = float4(1.0f, 1.0f, 1.0f, 1.0f) / asfloat(r0.xxxx);
                        o0.w = (fxo_shader_fxo_precise_2481).w;
                        precise float4 fxo_shader_fxo_precise_2605 = abs(asfloat(r3.xyzw)) + float4(1e-07f, 1e-07f, 1e-07f, 1e-07f);
                        r0.xyzw = asuint((fxo_shader_fxo_precise_2605)).xyzw;
                        precise float4 fxo_shader_fxo_precise_2748 = float4(1.0f, 1.0f, 1.0f, 1.0f) / asfloat(r0.xyzw);
                        r0.xyzw = asuint((fxo_shader_fxo_precise_2748)).xyzw;
                        r3.x = asuint((dot(asfloat(r0.xyzw).xyzw, float4(1.0f, 1.0f, 1.0f, 1.0f).xyzw).xxxx)).x;
                        r4.xyzw = asuint((tex2Dlod(g_halfResTexturePOINTSampler, float4(asfloat(r2.xyxx).xy, 0.0f, (0.0f).xxxx.x)).yxzw)).xyzw;
                        r2.xyzw = asuint((tex2Dlod(g_halfResTexturePOINTSampler, float4(asfloat(r2.zwzz).xy, 0.0f, (0.0f).xxxx.x)).xzyw)).xyzw;
                        r5.x = asuint((asfloat(r4.yyyy))).x;
                        r5.y = asuint((asfloat(r2.xxxx))).y;
                        r6.xyzw = asuint((tex2Dlod(g_halfResTexturePOINTSampler, float4(asfloat(r1.xyxx).xy, 0.0f, (0.0f).xxxx.x)).xyzw)).xyzw;
                        r1.xyzw = asuint((tex2Dlod(g_halfResTexturePOINTSampler, float4(asfloat(r1.zwzz).xy, 0.0f, (0.0f).xxxx.x)).xyzw)).xyzw;
                        r5.z = asuint((asfloat(r6.xxxx))).z;
                        r5.w = asuint((asfloat(r1.xxxx))).w;
                        precise float4 fxo_shader_fxo_precise_3639 = asfloat(r0.xyzw) * asfloat(r5.xyzw);
                        r5.xyzw = asuint((fxo_shader_fxo_precise_3639)).xyzw;
                        r5.x = asuint((dot(asfloat(r5.xyzw).xyzw, float4(1.0f, 1.0f, 1.0f, 1.0f).xyzw).xxxx)).x;
                        r2.x = asuint((asfloat(r4.zzzz))).x;
                        r4.y = asuint((asfloat(r2.zzzz))).y;
                        r4.z = asuint((asfloat(r6.yyyy))).z;
                        r2.z = asuint((asfloat(r6.zzzz))).z;
                        r4.w = asuint((asfloat(r1.yyyy))).w;
                        r2.w = asuint((asfloat(r1.zzzz))).w;
                        precise float4 fxo_shader_fxo_precise_4102 = asfloat(r0.xyzw) * asfloat(r2.xyzw);
                        r1.xyzw = asuint((fxo_shader_fxo_precise_4102)).xyzw;
                        precise float4 fxo_shader_fxo_precise_4226 = asfloat(r0.xyzw) * asfloat(r4.xyzw);
                        r0.xyzw = asuint((fxo_shader_fxo_precise_4226)).xyzw;
                        r5.y = asuint((dot(asfloat(r0.xyzw).xyzw, float4(1.0f, 1.0f, 1.0f, 1.0f).xyzw).xxxx)).y;
                        r5.z = asuint((dot(asfloat(r1.xyzw).xyzw, float4(1.0f, 1.0f, 1.0f, 1.0f).xyzw).xxxx)).z;
                        precise float4 fxo_shader_fxo_precise_4536 = asfloat(r5.xyzx) / asfloat(r3.xxxx);
                        o0.xyz = (fxo_shader_fxo_precise_4536).xyz;
                    }
                }
            }
        }
    }
    else {
        if (fxo_selection3 == true) {
            if (fxo_selection2 == true) {
                if (fxo_selection1 == true) {
                    if (fxo_selection0 == 0) {
                        uint4 r1 = 0u;
                        uint4 r2 = 0u;
                        uint4 r3 = 0u;
                        uint4 r4 = 0u;
                        uint4 r5 = 0u;
                        uint4 r6 = 0u;
                        static const float4 fxo_icb_33[4] =
                        {
                            asfloat(uint4(1058013184u, 1044381696u, 1044381696u, 1031798784u)),
                            asfloat(uint4(1044381696u, 1058013184u, 1031798784u, 1044381696u)),
                            asfloat(uint4(1044381696u, 1031798784u, 1058013184u, 1044381696u)),
                            asfloat(uint4(1031798784u, 1044381696u, 1044381696u, 1058013184u))
                        };

                        v0.xyzw = input.sv_position0;
                        v1.xyz = input.texcoord0;
                        v2.xy = input.texcoord1;

                        precise float4 fxo_shader_fxo_precise_0 = (-float4(g_maskTextureDRRParams.x, g_maskTextureDRRParams.y, g_maskTextureDRRParams.z, g_maskTextureDRRParams.w).zwzz) + float4(1.0f, 1.0f, 0.0f, 0.0f);
                        r0.xy = asuint((fxo_shader_fxo_precise_0)).xy;
                        r0.xy = asuint((min(asfloat(r0.xyxx), v2.xyxx))).xy;
                        precise float4 fxo_shader_fxo_precise_283 = asfloat(r0.xyxx) * float4(g_maskTextureDRRParams.x, g_maskTextureDRRParams.y, g_maskTextureDRRParams.z, g_maskTextureDRRParams.w).xyxx;
                        r0.xy = asuint((fxo_shader_fxo_precise_283)).xy;
                        r0.xyzw = asuint((tex2Dlod(g_maskTextureLINEARSampler, float4(asfloat(r0.xyxx).xy, 0.0f, (0.0f).xxxx.x)).xyzw)).xyzw;
                        precise float4 fxo_shader_fxo_precise_621 = asfloat(r0.wwww) + (-0.01f).xxxx;
                        r0.x = asuint((fxo_shader_fxo_precise_621)).x;
                        r0.x = asuint((asfloat((asfloat(r0.xxxx) < (0.0f).xxxx) ? 0xffffffffu : 0u))).x;
                        if (asuint((asfloat(r0.xxxx)).x) != 0u) {
                            discard;
                        }
                        precise float4 fxo_shader_fxo_precise_884 = mad(v2.xyxx, float4(g_screen.x, g_screen.y, g_screen.z, g_screen.w).xyxx, float4(1.0f, 1.0f, 0.0f, 0.0f));
                        r0.xy = asuint((fxo_shader_fxo_precise_884)).xy;
                        precise float4 fxo_shader_fxo_precise_1069 = asfloat(r0.xyxx) * float4(0.5f, 0.5f, 0.0f, 0.0f);
                        r0.xy = asuint((fxo_shader_fxo_precise_1069)).xy;
                        r0.xy = asuint((frac(asfloat(r0.xyxx)))).xy;
                        precise float4 fxo_shader_fxo_precise_1252 = asfloat(r0.xyxx) + asfloat(r0.xyxx);
                        r0.xy = asuint((fxo_shader_fxo_precise_1252)).xy;
                        r0.xy = asuint((floor(asfloat(r0.xyxx)))).xy;
                        precise float4 fxo_shader_fxo_precise_1422 = mad(asfloat(r0.yyyy), (2.0f).xxxx, asfloat(r0.xxxx));
                        r0.x = asuint((fxo_shader_fxo_precise_1422)).x;
                        r0.x = asuint((asfloat(int4(asfloat(r0.xxxx))))).x;
                        r0.yz = asuint((saturate(v2.xxyx))).yz;
                        precise float4 fxo_shader_fxo_precise_1657 = asfloat(r0.yyzy) * float4(g_DRRParams.x, g_DRRParams.y, g_DRRParams.z, g_DRRParams.w).xxyx;
                        r0.yz = asuint((fxo_shader_fxo_precise_1657)).yz;
                        r1.xyzw = asuint((tex2Dlod(g_hierarchicalZMapSampler, float4(asfloat(r0.yzyy).xy, 0.0f, (0.0f).xxxx.x)).xyzw)).xyzw;
                        precise float4 fxo_shader_fxo_precise_1953 = mad(float4(g_screen.x, g_screen.y, g_screen.z, g_screen.w).zwzw, float4(1.0f, 1.0f, -1.0f, -1.0f), v2.xyxy);
                        r2.xyzw = asuint((fxo_shader_fxo_precise_1953)).xyzw;
                        r3.xyzw = asuint((saturate(asfloat(r2.zwxw)))).xyzw;
                        r2.xyzw = asuint((saturate(asfloat(r2.zyxy)))).xyzw;
                        precise float4 fxo_shader_fxo_precise_2261 = asfloat(r3.xyzw) * float4(g_DRRParams.x, g_DRRParams.y, g_DRRParams.z, g_DRRParams.w).xyxy;
                        r4.xyzw = asuint((fxo_shader_fxo_precise_2261)).xyzw;
                        precise float4 fxo_shader_fxo_precise_2440 = asfloat(r3.xyzw) * float4(g_halfResTextureDRRParams.x, g_halfResTextureDRRParams.y, g_halfResTextureDRRParams.z, g_halfResTextureDRRParams.w).xyxy;
                        r3.xyzw = asuint((fxo_shader_fxo_precise_2440)).xyzw;
                        r5.xyzw = asuint((tex2Dlod(g_hierarchicalZMapSampler, float4(asfloat(r4.xyxx).xy, 0.0f, (1.0f).xxxx.x)).xyzw)).xyzw;
                        r4.xyzw = asuint((tex2Dlod(g_hierarchicalZMapSampler, float4(asfloat(r4.zwzz).xy, 0.0f, (1.0f).xxxx.x)).xyzw)).xyzw;
                        r4.y = asuint((abs(asfloat(r4.xxxx)))).y;
                        r4.x = asuint((abs(asfloat(r5.xxxx)))).x;
                        precise float4 fxo_shader_fxo_precise_3009 = asfloat(r2.xyzw) * float4(g_DRRParams.x, g_DRRParams.y, g_DRRParams.z, g_DRRParams.w).xyxy;
                        r5.xyzw = asuint((fxo_shader_fxo_precise_3009)).xyzw;
                        precise float4 fxo_shader_fxo_precise_3188 = asfloat(r2.xyzw) * float4(g_halfResTextureDRRParams.x, g_halfResTextureDRRParams.y, g_halfResTextureDRRParams.z, g_halfResTextureDRRParams.w).xyxy;
                        r2.xyzw = asuint((fxo_shader_fxo_precise_3188)).xyzw;
                        r6.xyzw = asuint((tex2Dlod(g_hierarchicalZMapSampler, float4(asfloat(r5.xyxx).xy, 0.0f, (1.0f).xxxx.x)).xyzw)).xyzw;
                        r5.xyzw = asuint((tex2Dlod(g_hierarchicalZMapSampler, float4(asfloat(r5.zwzz).xy, 0.0f, (1.0f).xxxx.x)).xyzw)).xyzw;
                        r4.w = asuint((abs(asfloat(r5.xxxx)))).w;
                        r4.z = asuint((abs(asfloat(r6.xxxx)))).z;
                        precise float4 fxo_shader_fxo_precise_3757 = abs(asfloat(r1.xxxx)) + (-asfloat(r4.xyzw));
                        r1.xyzw = asuint((fxo_shader_fxo_precise_3757)).xyzw;
                        precise float4 fxo_shader_fxo_precise_3889 = abs(asfloat(r1.xyzw)) + float4(1e-07f, 1e-07f, 1e-07f, 1e-07f);
                        r1.xyzw = asuint((fxo_shader_fxo_precise_3889)).xyzw;
                        precise float4 fxo_shader_fxo_precise_4032 = float4(1.0f, 1.0f, 1.0f, 1.0f) / asfloat(r1.xyzw);
                        r1.xyzw = asuint((fxo_shader_fxo_precise_4032)).xyzw;
                        precise float4 fxo_shader_fxo_precise_4170 = asfloat(r1.xyzw) * fxo_icb_33[asuint((asfloat(r0.xxxx)).x)].xyzw;
                        r0.xyzw = asuint((fxo_shader_fxo_precise_4170)).xyzw;
                        r1.xyzw = asuint((tex2Dlod(g_halfResTexturePOINTSampler, float4(asfloat(r3.xyxx).xy, 0.0f, (0.0f).xxxx.x)).xyzw)).xyzw;
                        r3.xyzw = asuint((tex2Dlod(g_halfResTexturePOINTSampler, float4(asfloat(r3.zwzz).xy, 0.0f, (0.0f).xxxx.x)).xyzw)).xyzw;
                        r1.y = asuint((asfloat(r3.xxxx))).y;
                        r3.xyzw = asuint((tex2Dlod(g_halfResTexturePOINTSampler, float4(asfloat(r2.xyxx).xy, 0.0f, (0.0f).xxxx.x)).xyzw)).xyzw;
                        r2.xyzw = asuint((tex2Dlod(g_halfResTexturePOINTSampler, float4(asfloat(r2.zwzz).xy, 0.0f, (0.0f).xxxx.x)).xyzw)).xyzw;
                        r1.w = asuint((asfloat(r2.xxxx))).w;
                        r1.z = asuint((asfloat(r3.xxxx))).z;
                        precise float4 fxo_shader_fxo_precise_4942 = asfloat(r0.xyzw) * asfloat(r1.xyzw);
                        r1.xyzw = asuint((fxo_shader_fxo_precise_4942)).xyzw;
                        r0.x = asuint((dot(asfloat(r0.xyzw).xyzw, float4(1.0f, 1.0f, 1.0f, 1.0f).xyzw).xxxx)).x;
                        r0.y = asuint((dot(asfloat(r1.xyzw).xyzw, float4(1.0f, 1.0f, 1.0f, 1.0f).xyzw).xxxx)).y;
                    }
                    else if (fxo_selection0 == 1) {
                        uint4 r1 = 0u;
                        uint4 r2 = 0u;
                        uint4 r3 = 0u;
                        uint4 r4 = 0u;
                        uint4 r5 = 0u;
                        uint4 r6 = 0u;
                        static const float4 fxo_icb_34[4] =
                        {
                            asfloat(uint4(1058013184u, 1044381696u, 1044381696u, 1031798784u)),
                            asfloat(uint4(1044381696u, 1058013184u, 1031798784u, 1044381696u)),
                            asfloat(uint4(1044381696u, 1031798784u, 1058013184u, 1044381696u)),
                            asfloat(uint4(1031798784u, 1044381696u, 1044381696u, 1058013184u))
                        };

                        v0.xyzw = input.sv_position0;
                        v1.xyz = input.texcoord0;
                        v2.xy = input.texcoord1;

                        precise float4 fxo_shader_fxo_precise_0 = (-float4(g_maskTextureDRRParams.x, g_maskTextureDRRParams.y, g_maskTextureDRRParams.z, g_maskTextureDRRParams.w).zwzz) + float4(1.0f, 1.0f, 0.0f, 0.0f);
                        r0.xy = asuint((fxo_shader_fxo_precise_0)).xy;
                        r0.xy = asuint((min(asfloat(r0.xyxx), v2.xyxx))).xy;
                        precise float4 fxo_shader_fxo_precise_283 = asfloat(r0.xyxx) * float4(g_maskTextureDRRParams.x, g_maskTextureDRRParams.y, g_maskTextureDRRParams.z, g_maskTextureDRRParams.w).xyxx;
                        r0.xy = asuint((fxo_shader_fxo_precise_283)).xy;
                        r0.xyzw = asuint((tex2Dlod(g_maskTextureLINEARSampler, float4(asfloat(r0.xyxx).xy, 0.0f, (0.0f).xxxx.x)).xyzw)).xyzw;
                        precise float4 fxo_shader_fxo_precise_621 = asfloat(r0.wwww) + (-0.01f).xxxx;
                        r0.x = asuint((fxo_shader_fxo_precise_621)).x;
                        r0.x = asuint((asfloat((asfloat(r0.xxxx) < (0.0f).xxxx) ? 0xffffffffu : 0u))).x;
                        if (asuint((asfloat(r0.xxxx)).x) != 0u) {
                            discard;
                        }
                        precise float4 fxo_shader_fxo_precise_884 = mad(v2.xyxx, float4(g_screen.x, g_screen.y, g_screen.z, g_screen.w).xyxx, float4(1.0f, 1.0f, 0.0f, 0.0f));
                        r0.xy = asuint((fxo_shader_fxo_precise_884)).xy;
                        precise float4 fxo_shader_fxo_precise_1069 = asfloat(r0.xyxx) * float4(0.5f, 0.5f, 0.0f, 0.0f);
                        r0.xy = asuint((fxo_shader_fxo_precise_1069)).xy;
                        r0.xy = asuint((frac(asfloat(r0.xyxx)))).xy;
                        precise float4 fxo_shader_fxo_precise_1252 = asfloat(r0.xyxx) + asfloat(r0.xyxx);
                        r0.xy = asuint((fxo_shader_fxo_precise_1252)).xy;
                        r0.xy = asuint((floor(asfloat(r0.xyxx)))).xy;
                        precise float4 fxo_shader_fxo_precise_1422 = mad(asfloat(r0.yyyy), (2.0f).xxxx, asfloat(r0.xxxx));
                        r0.x = asuint((fxo_shader_fxo_precise_1422)).x;
                        r0.x = asuint((asfloat(int4(asfloat(r0.xxxx))))).x;
                        r0.yz = asuint((saturate(v2.xxyx))).yz;
                        precise float4 fxo_shader_fxo_precise_1657 = asfloat(r0.yyzy) * float4(g_DRRParams.x, g_DRRParams.y, g_DRRParams.z, g_DRRParams.w).xxyx;
                        r0.yz = asuint((fxo_shader_fxo_precise_1657)).yz;
                        r1.xyzw = asuint((tex2Dlod(g_hierarchicalZMapSampler, float4(asfloat(r0.yzyy).xy, 0.0f, (0.0f).xxxx.x)).xyzw)).xyzw;
                        precise float4 fxo_shader_fxo_precise_1953 = mad(float4(g_screen.x, g_screen.y, g_screen.z, g_screen.w).zwzw, float4(1.0f, 1.0f, -1.0f, -1.0f), v2.xyxy);
                        r2.xyzw = asuint((fxo_shader_fxo_precise_1953)).xyzw;
                        r3.xyzw = asuint((saturate(asfloat(r2.zwxw)))).xyzw;
                        r2.xyzw = asuint((saturate(asfloat(r2.zyxy)))).xyzw;
                        precise float4 fxo_shader_fxo_precise_2261 = asfloat(r3.xyzw) * float4(g_DRRParams.x, g_DRRParams.y, g_DRRParams.z, g_DRRParams.w).xyxy;
                        r4.xyzw = asuint((fxo_shader_fxo_precise_2261)).xyzw;
                        precise float4 fxo_shader_fxo_precise_2440 = asfloat(r3.xyzw) * float4(g_halfResTextureDRRParams.x, g_halfResTextureDRRParams.y, g_halfResTextureDRRParams.z, g_halfResTextureDRRParams.w).xyxy;
                        r3.xyzw = asuint((fxo_shader_fxo_precise_2440)).xyzw;
                        r5.xyzw = asuint((tex2Dlod(g_hierarchicalZMapSampler, float4(asfloat(r4.xyxx).xy, 0.0f, (1.0f).xxxx.x)).xyzw)).xyzw;
                        r4.xyzw = asuint((tex2Dlod(g_hierarchicalZMapSampler, float4(asfloat(r4.zwzz).xy, 0.0f, (1.0f).xxxx.x)).xyzw)).xyzw;
                        r4.y = asuint((abs(asfloat(r4.xxxx)))).y;
                        r4.x = asuint((abs(asfloat(r5.xxxx)))).x;
                        precise float4 fxo_shader_fxo_precise_3009 = asfloat(r2.xyzw) * float4(g_DRRParams.x, g_DRRParams.y, g_DRRParams.z, g_DRRParams.w).xyxy;
                        r5.xyzw = asuint((fxo_shader_fxo_precise_3009)).xyzw;
                        precise float4 fxo_shader_fxo_precise_3188 = asfloat(r2.xyzw) * float4(g_halfResTextureDRRParams.x, g_halfResTextureDRRParams.y, g_halfResTextureDRRParams.z, g_halfResTextureDRRParams.w).xyxy;
                        r2.xyzw = asuint((fxo_shader_fxo_precise_3188)).xyzw;
                        r6.xyzw = asuint((tex2Dlod(g_hierarchicalZMapSampler, float4(asfloat(r5.xyxx).xy, 0.0f, (1.0f).xxxx.x)).xyzw)).xyzw;
                        r5.xyzw = asuint((tex2Dlod(g_hierarchicalZMapSampler, float4(asfloat(r5.zwzz).xy, 0.0f, (1.0f).xxxx.x)).xyzw)).xyzw;
                        r4.w = asuint((abs(asfloat(r5.xxxx)))).w;
                        r4.z = asuint((abs(asfloat(r6.xxxx)))).z;
                        precise float4 fxo_shader_fxo_precise_3757 = abs(asfloat(r1.xxxx)) + (-asfloat(r4.xyzw));
                        r1.xyzw = asuint((fxo_shader_fxo_precise_3757)).xyzw;
                        precise float4 fxo_shader_fxo_precise_3889 = abs(asfloat(r1.xyzw)) + float4(1e-07f, 1e-07f, 1e-07f, 1e-07f);
                        r1.xyzw = asuint((fxo_shader_fxo_precise_3889)).xyzw;
                        precise float4 fxo_shader_fxo_precise_4032 = float4(1.0f, 1.0f, 1.0f, 1.0f) / asfloat(r1.xyzw);
                        r1.xyzw = asuint((fxo_shader_fxo_precise_4032)).xyzw;
                        precise float4 fxo_shader_fxo_precise_4170 = asfloat(r1.xyzw) * fxo_icb_34[asuint((asfloat(r0.xxxx)).x)].xyzw;
                        r0.xyzw = asuint((fxo_shader_fxo_precise_4170)).xyzw;
                        r1.x = asuint((dot(asfloat(r0.xyzw).xyzw, float4(1.0f, 1.0f, 1.0f, 1.0f).xyzw).xxxx)).x;
                        r4.xyzw = asuint((tex2Dlod(g_halfResTexturePOINTSampler, float4(asfloat(r3.xyxx).xy, 0.0f, (0.0f).xxxx.x)).yxzw)).xyzw;
                        r3.xyzw = asuint((tex2Dlod(g_halfResTexturePOINTSampler, float4(asfloat(r3.zwzz).xy, 0.0f, (0.0f).xxxx.x)).xyzw)).xyzw;
                        r5.x = asuint((asfloat(r4.yyyy))).x;
                        r5.y = asuint((asfloat(r3.xxxx))).y;
                        r4.y = asuint((asfloat(r3.yyyy))).y;
                        r3.xyzw = asuint((tex2Dlod(g_halfResTexturePOINTSampler, float4(asfloat(r2.xyxx).xy, 0.0f, (0.0f).xxxx.x)).xyzw)).xyzw;
                        r2.xyzw = asuint((tex2Dlod(g_halfResTexturePOINTSampler, float4(asfloat(r2.zwzz).xy, 0.0f, (0.0f).xxxx.x)).xyzw)).xyzw;
                        r5.z = asuint((asfloat(r3.xxxx))).z;
                        r4.z = asuint((asfloat(r3.yyyy))).z;
                        r5.w = asuint((asfloat(r2.xxxx))).w;
                        r4.w = asuint((asfloat(r2.yyyy))).w;
                        precise float4 fxo_shader_fxo_precise_5199 = asfloat(r0.xyzw) * asfloat(r4.xyzw);
                        r2.xyzw = asuint((fxo_shader_fxo_precise_5199)).xyzw;
                        precise float4 fxo_shader_fxo_precise_5323 = asfloat(r0.xyzw) * asfloat(r5.xyzw);
                        r0.xyzw = asuint((fxo_shader_fxo_precise_5323)).xyzw;
                        r0.x = asuint((dot(asfloat(r0.xyzw).xyzw, float4(1.0f, 1.0f, 1.0f, 1.0f).xyzw).xxxx)).x;
                        r0.y = asuint((dot(asfloat(r2.xyzw).xyzw, float4(1.0f, 1.0f, 1.0f, 1.0f).xyzw).xxxx)).y;
                        r0.zw = asuint((float4(0.0f, 0.0f, 0.0f, 0.0f))).zw;
                        precise float4 fxo_shader_fxo_precise_5690 = asfloat(r0.xyzw) / asfloat(r1.xxxx);
                        o0.xyzw = (fxo_shader_fxo_precise_5690).xyzw;
                    }
                    else if (fxo_selection0 == 2) {
                        uint4 r1 = 0u;
                        uint4 r2 = 0u;
                        uint4 r3 = 0u;
                        uint4 r4 = 0u;
                        uint4 r5 = 0u;
                        uint4 r6 = 0u;
                        static const float4 fxo_icb_35[4] =
                        {
                            asfloat(uint4(1058013184u, 1044381696u, 1044381696u, 1031798784u)),
                            asfloat(uint4(1044381696u, 1058013184u, 1031798784u, 1044381696u)),
                            asfloat(uint4(1044381696u, 1031798784u, 1058013184u, 1044381696u)),
                            asfloat(uint4(1031798784u, 1044381696u, 1044381696u, 1058013184u))
                        };

                        v0.xyzw = input.sv_position0;
                        v1.xyz = input.texcoord0;
                        v2.xy = input.texcoord1;

                        precise float4 fxo_shader_fxo_precise_0 = (-float4(g_maskTextureDRRParams.x, g_maskTextureDRRParams.y, g_maskTextureDRRParams.z, g_maskTextureDRRParams.w).zwzz) + float4(1.0f, 1.0f, 0.0f, 0.0f);
                        r0.xy = asuint((fxo_shader_fxo_precise_0)).xy;
                        r0.xy = asuint((min(asfloat(r0.xyxx), v2.xyxx))).xy;
                        precise float4 fxo_shader_fxo_precise_283 = asfloat(r0.xyxx) * float4(g_maskTextureDRRParams.x, g_maskTextureDRRParams.y, g_maskTextureDRRParams.z, g_maskTextureDRRParams.w).xyxx;
                        r0.xy = asuint((fxo_shader_fxo_precise_283)).xy;
                        r0.xyzw = asuint((tex2Dlod(g_maskTextureLINEARSampler, float4(asfloat(r0.xyxx).xy, 0.0f, (0.0f).xxxx.x)).xyzw)).xyzw;
                        precise float4 fxo_shader_fxo_precise_621 = asfloat(r0.wwww) + (-0.01f).xxxx;
                        r0.x = asuint((fxo_shader_fxo_precise_621)).x;
                        r0.x = asuint((asfloat((asfloat(r0.xxxx) < (0.0f).xxxx) ? 0xffffffffu : 0u))).x;
                        if (asuint((asfloat(r0.xxxx)).x) != 0u) {
                            discard;
                        }
                        precise float4 fxo_shader_fxo_precise_884 = mad(v2.xyxx, float4(g_screen.x, g_screen.y, g_screen.z, g_screen.w).xyxx, float4(1.0f, 1.0f, 0.0f, 0.0f));
                        r0.xy = asuint((fxo_shader_fxo_precise_884)).xy;
                        precise float4 fxo_shader_fxo_precise_1069 = asfloat(r0.xyxx) * float4(0.5f, 0.5f, 0.0f, 0.0f);
                        r0.xy = asuint((fxo_shader_fxo_precise_1069)).xy;
                        r0.xy = asuint((frac(asfloat(r0.xyxx)))).xy;
                        precise float4 fxo_shader_fxo_precise_1252 = asfloat(r0.xyxx) + asfloat(r0.xyxx);
                        r0.xy = asuint((fxo_shader_fxo_precise_1252)).xy;
                        r0.xy = asuint((floor(asfloat(r0.xyxx)))).xy;
                        precise float4 fxo_shader_fxo_precise_1422 = mad(asfloat(r0.yyyy), (2.0f).xxxx, asfloat(r0.xxxx));
                        r0.x = asuint((fxo_shader_fxo_precise_1422)).x;
                        r0.x = asuint((asfloat(int4(asfloat(r0.xxxx))))).x;
                        r0.yz = asuint((saturate(v2.xxyx))).yz;
                        precise float4 fxo_shader_fxo_precise_1657 = asfloat(r0.yyzy) * float4(g_DRRParams.x, g_DRRParams.y, g_DRRParams.z, g_DRRParams.w).xxyx;
                        r0.yz = asuint((fxo_shader_fxo_precise_1657)).yz;
                        r1.xyzw = asuint((tex2Dlod(g_hierarchicalZMapSampler, float4(asfloat(r0.yzyy).xy, 0.0f, (0.0f).xxxx.x)).xyzw)).xyzw;
                        precise float4 fxo_shader_fxo_precise_1953 = mad(float4(g_screen.x, g_screen.y, g_screen.z, g_screen.w).zwzw, float4(1.0f, 1.0f, -1.0f, -1.0f), v2.xyxy);
                        r2.xyzw = asuint((fxo_shader_fxo_precise_1953)).xyzw;
                        r3.xyzw = asuint((saturate(asfloat(r2.zwxw)))).xyzw;
                        r2.xyzw = asuint((saturate(asfloat(r2.zyxy)))).xyzw;
                        precise float4 fxo_shader_fxo_precise_2261 = asfloat(r3.xyzw) * float4(g_DRRParams.x, g_DRRParams.y, g_DRRParams.z, g_DRRParams.w).xyxy;
                        r4.xyzw = asuint((fxo_shader_fxo_precise_2261)).xyzw;
                        precise float4 fxo_shader_fxo_precise_2440 = asfloat(r3.xyzw) * float4(g_halfResTextureDRRParams.x, g_halfResTextureDRRParams.y, g_halfResTextureDRRParams.z, g_halfResTextureDRRParams.w).xyxy;
                        r3.xyzw = asuint((fxo_shader_fxo_precise_2440)).xyzw;
                        r5.xyzw = asuint((tex2Dlod(g_hierarchicalZMapSampler, float4(asfloat(r4.xyxx).xy, 0.0f, (1.0f).xxxx.x)).xyzw)).xyzw;
                        r4.xyzw = asuint((tex2Dlod(g_hierarchicalZMapSampler, float4(asfloat(r4.zwzz).xy, 0.0f, (1.0f).xxxx.x)).xyzw)).xyzw;
                        r4.y = asuint((abs(asfloat(r4.xxxx)))).y;
                        r4.x = asuint((abs(asfloat(r5.xxxx)))).x;
                        precise float4 fxo_shader_fxo_precise_3009 = asfloat(r2.xyzw) * float4(g_DRRParams.x, g_DRRParams.y, g_DRRParams.z, g_DRRParams.w).xyxy;
                        r5.xyzw = asuint((fxo_shader_fxo_precise_3009)).xyzw;
                        precise float4 fxo_shader_fxo_precise_3188 = asfloat(r2.xyzw) * float4(g_halfResTextureDRRParams.x, g_halfResTextureDRRParams.y, g_halfResTextureDRRParams.z, g_halfResTextureDRRParams.w).xyxy;
                        r2.xyzw = asuint((fxo_shader_fxo_precise_3188)).xyzw;
                        r6.xyzw = asuint((tex2Dlod(g_hierarchicalZMapSampler, float4(asfloat(r5.xyxx).xy, 0.0f, (1.0f).xxxx.x)).xyzw)).xyzw;
                        r5.xyzw = asuint((tex2Dlod(g_hierarchicalZMapSampler, float4(asfloat(r5.zwzz).xy, 0.0f, (1.0f).xxxx.x)).xyzw)).xyzw;
                        r4.w = asuint((abs(asfloat(r5.xxxx)))).w;
                        r4.z = asuint((abs(asfloat(r6.xxxx)))).z;
                        precise float4 fxo_shader_fxo_precise_3757 = abs(asfloat(r1.xxxx)) + (-asfloat(r4.xyzw));
                        r1.xyzw = asuint((fxo_shader_fxo_precise_3757)).xyzw;
                        precise float4 fxo_shader_fxo_precise_3889 = abs(asfloat(r1.xyzw)) + float4(1e-07f, 1e-07f, 1e-07f, 1e-07f);
                        r1.xyzw = asuint((fxo_shader_fxo_precise_3889)).xyzw;
                        precise float4 fxo_shader_fxo_precise_4032 = float4(1.0f, 1.0f, 1.0f, 1.0f) / asfloat(r1.xyzw);
                        r1.xyzw = asuint((fxo_shader_fxo_precise_4032)).xyzw;
                        precise float4 fxo_shader_fxo_precise_4170 = asfloat(r1.xyzw) * fxo_icb_35[asuint((asfloat(r0.xxxx)).x)].xyzw;
                        r0.xyzw = asuint((fxo_shader_fxo_precise_4170)).xyzw;
                        r1.x = asuint((dot(asfloat(r0.xyzw).xyzw, float4(1.0f, 1.0f, 1.0f, 1.0f).xyzw).xxxx)).x;
                        r4.xyzw = asuint((tex2Dlod(g_halfResTexturePOINTSampler, float4(asfloat(r3.xyxx).xy, 0.0f, (0.0f).xxxx.x)).yxzw)).xyzw;
                        r3.xyzw = asuint((tex2Dlod(g_halfResTexturePOINTSampler, float4(asfloat(r3.zwzz).xy, 0.0f, (0.0f).xxxx.x)).xzyw)).xyzw;
                        r5.x = asuint((asfloat(r4.yyyy))).x;
                        r5.y = asuint((asfloat(r3.xxxx))).y;
                        r6.xyzw = asuint((tex2Dlod(g_halfResTexturePOINTSampler, float4(asfloat(r2.xyxx).xy, 0.0f, (0.0f).xxxx.x)).xyzw)).xyzw;
                        r2.xyzw = asuint((tex2Dlod(g_halfResTexturePOINTSampler, float4(asfloat(r2.zwzz).xy, 0.0f, (0.0f).xxxx.x)).xyzw)).xyzw;
                        r5.z = asuint((asfloat(r6.xxxx))).z;
                        r5.w = asuint((asfloat(r2.xxxx))).w;
                        precise float4 fxo_shader_fxo_precise_5076 = asfloat(r0.xyzw) * asfloat(r5.xyzw);
                        r5.xyzw = asuint((fxo_shader_fxo_precise_5076)).xyzw;
                        r5.x = asuint((dot(asfloat(r5.xyzw).xyzw, float4(1.0f, 1.0f, 1.0f, 1.0f).xyzw).xxxx)).x;
                        r3.x = asuint((asfloat(r4.zzzz))).x;
                        r4.y = asuint((asfloat(r3.zzzz))).y;
                        r4.z = asuint((asfloat(r6.yyyy))).z;
                        r3.z = asuint((asfloat(r6.zzzz))).z;
                        r4.w = asuint((asfloat(r2.yyyy))).w;
                        r3.w = asuint((asfloat(r2.zzzz))).w;
                        precise float4 fxo_shader_fxo_precise_5539 = asfloat(r0.xyzw) * asfloat(r3.xyzw);
                        r2.xyzw = asuint((fxo_shader_fxo_precise_5539)).xyzw;
                        precise float4 fxo_shader_fxo_precise_5663 = asfloat(r0.xyzw) * asfloat(r4.xyzw);
                        r0.xyzw = asuint((fxo_shader_fxo_precise_5663)).xyzw;
                        r5.y = asuint((dot(asfloat(r0.xyzw).xyzw, float4(1.0f, 1.0f, 1.0f, 1.0f).xyzw).xxxx)).y;
                        r5.z = asuint((dot(asfloat(r2.xyzw).xyzw, float4(1.0f, 1.0f, 1.0f, 1.0f).xyzw).xxxx)).z;
                        r5.w = asuint(((0.0f).xxxx)).w;
                        precise float4 fxo_shader_fxo_precise_6009 = asfloat(r5.xyzw) / asfloat(r1.xxxx);
                        o0.xyzw = (fxo_shader_fxo_precise_6009).xyzw;
                    }
                    else {
                        uint4 r1 = 0u;
                        uint4 r2 = 0u;
                        uint4 r3 = 0u;
                        uint4 r4 = 0u;
                        uint4 r5 = 0u;
                        uint4 r6 = 0u;
                        uint4 r7 = 0u;
                        static const float4 fxo_icb_36[4] =
                        {
                            asfloat(uint4(1058013184u, 1044381696u, 1044381696u, 1031798784u)),
                            asfloat(uint4(1044381696u, 1058013184u, 1031798784u, 1044381696u)),
                            asfloat(uint4(1044381696u, 1031798784u, 1058013184u, 1044381696u)),
                            asfloat(uint4(1031798784u, 1044381696u, 1044381696u, 1058013184u))
                        };

                        v0.xyzw = input.sv_position0;
                        v1.xyz = input.texcoord0;
                        v2.xy = input.texcoord1;

                        precise float4 fxo_shader_fxo_precise_0 = (-float4(g_maskTextureDRRParams.x, g_maskTextureDRRParams.y, g_maskTextureDRRParams.z, g_maskTextureDRRParams.w).zwzz) + float4(1.0f, 1.0f, 0.0f, 0.0f);
                        r0.xy = asuint((fxo_shader_fxo_precise_0)).xy;
                        r0.xy = asuint((min(asfloat(r0.xyxx), v2.xyxx))).xy;
                        precise float4 fxo_shader_fxo_precise_283 = asfloat(r0.xyxx) * float4(g_maskTextureDRRParams.x, g_maskTextureDRRParams.y, g_maskTextureDRRParams.z, g_maskTextureDRRParams.w).xyxx;
                        r0.xy = asuint((fxo_shader_fxo_precise_283)).xy;
                        r0.xyzw = asuint((tex2Dlod(g_maskTextureLINEARSampler, float4(asfloat(r0.xyxx).xy, 0.0f, (0.0f).xxxx.x)).xyzw)).xyzw;
                        precise float4 fxo_shader_fxo_precise_621 = asfloat(r0.wwww) + (-0.01f).xxxx;
                        r0.x = asuint((fxo_shader_fxo_precise_621)).x;
                        r0.x = asuint((asfloat((asfloat(r0.xxxx) < (0.0f).xxxx) ? 0xffffffffu : 0u))).x;
                        if (asuint((asfloat(r0.xxxx)).x) != 0u) {
                            discard;
                        }
                        precise float4 fxo_shader_fxo_precise_884 = mad(v2.xyxx, float4(g_screen.x, g_screen.y, g_screen.z, g_screen.w).xyxx, float4(1.0f, 1.0f, 0.0f, 0.0f));
                        r0.xy = asuint((fxo_shader_fxo_precise_884)).xy;
                        precise float4 fxo_shader_fxo_precise_1069 = asfloat(r0.xyxx) * float4(0.5f, 0.5f, 0.0f, 0.0f);
                        r0.xy = asuint((fxo_shader_fxo_precise_1069)).xy;
                        r0.xy = asuint((frac(asfloat(r0.xyxx)))).xy;
                        precise float4 fxo_shader_fxo_precise_1252 = asfloat(r0.xyxx) + asfloat(r0.xyxx);
                        r0.xy = asuint((fxo_shader_fxo_precise_1252)).xy;
                        r0.xy = asuint((floor(asfloat(r0.xyxx)))).xy;
                        precise float4 fxo_shader_fxo_precise_1422 = mad(asfloat(r0.yyyy), (2.0f).xxxx, asfloat(r0.xxxx));
                        r0.x = asuint((fxo_shader_fxo_precise_1422)).x;
                        r0.x = asuint((asfloat(int4(asfloat(r0.xxxx))))).x;
                        r0.yz = asuint((saturate(v2.xxyx))).yz;
                        precise float4 fxo_shader_fxo_precise_1657 = asfloat(r0.yyzy) * float4(g_DRRParams.x, g_DRRParams.y, g_DRRParams.z, g_DRRParams.w).xxyx;
                        r0.yz = asuint((fxo_shader_fxo_precise_1657)).yz;
                        r1.xyzw = asuint((tex2Dlod(g_hierarchicalZMapSampler, float4(asfloat(r0.yzyy).xy, 0.0f, (0.0f).xxxx.x)).xyzw)).xyzw;
                        precise float4 fxo_shader_fxo_precise_1953 = mad(float4(g_screen.x, g_screen.y, g_screen.z, g_screen.w).zwzw, float4(1.0f, 1.0f, -1.0f, -1.0f), v2.xyxy);
                        r2.xyzw = asuint((fxo_shader_fxo_precise_1953)).xyzw;
                        r3.xyzw = asuint((saturate(asfloat(r2.zwxw)))).xyzw;
                        r2.xyzw = asuint((saturate(asfloat(r2.zyxy)))).xyzw;
                        precise float4 fxo_shader_fxo_precise_2261 = asfloat(r3.xyzw) * float4(g_DRRParams.x, g_DRRParams.y, g_DRRParams.z, g_DRRParams.w).xyxy;
                        r4.xyzw = asuint((fxo_shader_fxo_precise_2261)).xyzw;
                        precise float4 fxo_shader_fxo_precise_2440 = asfloat(r3.xyzw) * float4(g_halfResTextureDRRParams.x, g_halfResTextureDRRParams.y, g_halfResTextureDRRParams.z, g_halfResTextureDRRParams.w).xyxy;
                        r3.xyzw = asuint((fxo_shader_fxo_precise_2440)).xyzw;
                        r5.xyzw = asuint((tex2Dlod(g_hierarchicalZMapSampler, float4(asfloat(r4.xyxx).xy, 0.0f, (1.0f).xxxx.x)).xyzw)).xyzw;
                        r4.xyzw = asuint((tex2Dlod(g_hierarchicalZMapSampler, float4(asfloat(r4.zwzz).xy, 0.0f, (1.0f).xxxx.x)).xyzw)).xyzw;
                        r4.y = asuint((abs(asfloat(r4.xxxx)))).y;
                        r4.x = asuint((abs(asfloat(r5.xxxx)))).x;
                        precise float4 fxo_shader_fxo_precise_3009 = asfloat(r2.xyzw) * float4(g_DRRParams.x, g_DRRParams.y, g_DRRParams.z, g_DRRParams.w).xyxy;
                        r5.xyzw = asuint((fxo_shader_fxo_precise_3009)).xyzw;
                        precise float4 fxo_shader_fxo_precise_3188 = asfloat(r2.xyzw) * float4(g_halfResTextureDRRParams.x, g_halfResTextureDRRParams.y, g_halfResTextureDRRParams.z, g_halfResTextureDRRParams.w).xyxy;
                        r2.xyzw = asuint((fxo_shader_fxo_precise_3188)).xyzw;
                        r6.xyzw = asuint((tex2Dlod(g_hierarchicalZMapSampler, float4(asfloat(r5.xyxx).xy, 0.0f, (1.0f).xxxx.x)).xyzw)).xyzw;
                        r5.xyzw = asuint((tex2Dlod(g_hierarchicalZMapSampler, float4(asfloat(r5.zwzz).xy, 0.0f, (1.0f).xxxx.x)).xyzw)).xyzw;
                        r4.w = asuint((abs(asfloat(r5.xxxx)))).w;
                        r4.z = asuint((abs(asfloat(r6.xxxx)))).z;
                        precise float4 fxo_shader_fxo_precise_3757 = abs(asfloat(r1.xxxx)) + (-asfloat(r4.xyzw));
                        r1.xyzw = asuint((fxo_shader_fxo_precise_3757)).xyzw;
                        precise float4 fxo_shader_fxo_precise_3889 = abs(asfloat(r1.xyzw)) + float4(1e-07f, 1e-07f, 1e-07f, 1e-07f);
                        r1.xyzw = asuint((fxo_shader_fxo_precise_3889)).xyzw;
                        precise float4 fxo_shader_fxo_precise_4032 = float4(1.0f, 1.0f, 1.0f, 1.0f) / asfloat(r1.xyzw);
                        r1.xyzw = asuint((fxo_shader_fxo_precise_4032)).xyzw;
                        precise float4 fxo_shader_fxo_precise_4170 = asfloat(r1.xyzw) * fxo_icb_36[asuint((asfloat(r0.xxxx)).x)].xyzw;
                        r0.xyzw = asuint((fxo_shader_fxo_precise_4170)).xyzw;
                        r1.x = asuint((dot(asfloat(r0.xyzw).xyzw, float4(1.0f, 1.0f, 1.0f, 1.0f).xyzw).xxxx)).x;
                        r4.xyzw = asuint((tex2Dlod(g_halfResTexturePOINTSampler, float4(asfloat(r3.xyxx).xy, 0.0f, (0.0f).xxxx.x)).xyzw)).xyzw;
                        r3.xyzw = asuint((tex2Dlod(g_halfResTexturePOINTSampler, float4(asfloat(r3.zwzz).xy, 0.0f, (0.0f).xxxx.x)).xzyw)).xyzw;
                        r5.x = asuint((asfloat(r4.xxxx))).x;
                        r5.y = asuint((asfloat(r3.xxxx))).y;
                        r6.xyzw = asuint((tex2Dlod(g_halfResTexturePOINTSampler, float4(asfloat(r2.xyxx).xy, 0.0f, (0.0f).xxxx.x)).xywz)).xyzw;
                        r2.xyzw = asuint((tex2Dlod(g_halfResTexturePOINTSampler, float4(asfloat(r2.zwzz).xy, 0.0f, (0.0f).xxxx.x)).xyzw)).xyzw;
                        r5.z = asuint((asfloat(r6.xxxx))).z;
                        r5.w = asuint((asfloat(r2.xxxx))).w;
                        precise float4 fxo_shader_fxo_precise_5076 = asfloat(r0.xyzw) * asfloat(r5.xyzw);
                        r5.xyzw = asuint((fxo_shader_fxo_precise_5076)).xyzw;
                        r5.x = asuint((dot(asfloat(r5.xyzw).xyzw, float4(1.0f, 1.0f, 1.0f, 1.0f).xyzw).xxxx)).x;
                        r7.x = asuint((asfloat(r4.yyyy))).x;
                        r7.y = asuint((asfloat(r3.zzzz))).y;
                        r7.z = asuint((asfloat(r6.yyyy))).z;
                        r7.w = asuint((asfloat(r2.yyyy))).w;
                        precise float4 fxo_shader_fxo_precise_5457 = asfloat(r0.xyzw) * asfloat(r7.xyzw);
                        r7.xyzw = asuint((fxo_shader_fxo_precise_5457)).xyzw;
                        r5.y = asuint((dot(asfloat(r7.xyzw).xyzw, float4(1.0f, 1.0f, 1.0f, 1.0f).xyzw).xxxx)).y;
                        r3.x = asuint((asfloat(r4.zzzz))).x;
                        r6.x = asuint((asfloat(r4.wwww))).x;
                        r6.y = asuint((asfloat(r3.wwww))).y;
                        r3.z = asuint((asfloat(r6.wwww))).z;
                        r3.w = asuint((asfloat(r2.zzzz))).w;
                        r6.w = asuint((asfloat(r2.wwww))).w;
                        precise float4 fxo_shader_fxo_precise_5920 = asfloat(r0.xyzw) * asfloat(r6.xyzw);
                        r2.xyzw = asuint((fxo_shader_fxo_precise_5920)).xyzw;
                        precise float4 fxo_shader_fxo_precise_6044 = asfloat(r0.xyzw) * asfloat(r3.xyzw);
                        r0.xyzw = asuint((fxo_shader_fxo_precise_6044)).xyzw;
                        r5.z = asuint((dot(asfloat(r0.xyzw).xyzw, float4(1.0f, 1.0f, 1.0f, 1.0f).xyzw).xxxx)).z;
                        r5.w = asuint((dot(asfloat(r2.xyzw).xyzw, float4(1.0f, 1.0f, 1.0f, 1.0f).xyzw).xxxx)).w;
                        precise float4 fxo_shader_fxo_precise_6354 = asfloat(r5.xyzw) / asfloat(r1.xxxx);
                        o0.xyzw = (fxo_shader_fxo_precise_6354).xyzw;
                    }
                }
            }
            else {
                if (fxo_selection1 == true) {
                    if (fxo_selection0 == 0) {
                        uint4 r1 = 0u;
                        uint4 r2 = 0u;
                        uint4 r3 = 0u;
                        uint4 r4 = 0u;
                        uint4 r5 = 0u;

                        v0.xyzw = input.sv_position0;
                        v1.xyz = input.texcoord0;
                        v2.xy = input.texcoord1;

                        precise float4 fxo_shader_fxo_precise_0 = (-float4(g_maskTextureDRRParams.x, g_maskTextureDRRParams.y, g_maskTextureDRRParams.z, g_maskTextureDRRParams.w).zwzz) + float4(1.0f, 1.0f, 0.0f, 0.0f);
                        r0.xy = asuint((fxo_shader_fxo_precise_0)).xy;
                        r0.xy = asuint((min(asfloat(r0.xyxx), v2.xyxx))).xy;
                        precise float4 fxo_shader_fxo_precise_283 = asfloat(r0.xyxx) * float4(g_maskTextureDRRParams.x, g_maskTextureDRRParams.y, g_maskTextureDRRParams.z, g_maskTextureDRRParams.w).xyxx;
                        r0.xy = asuint((fxo_shader_fxo_precise_283)).xy;
                        r0.xyzw = asuint((tex2Dlod(g_maskTextureLINEARSampler, float4(asfloat(r0.xyxx).xy, 0.0f, (0.0f).xxxx.x)).xyzw)).xyzw;
                        precise float4 fxo_shader_fxo_precise_621 = asfloat(r0.wwww) + (-0.01f).xxxx;
                        r0.x = asuint((fxo_shader_fxo_precise_621)).x;
                        r0.x = asuint((asfloat((asfloat(r0.xxxx) < (0.0f).xxxx) ? 0xffffffffu : 0u))).x;
                        if (asuint((asfloat(r0.xxxx)).x) != 0u) {
                            discard;
                        }
                        r0.xy = asuint((saturate(v2.xyxx))).xy;
                        precise float4 fxo_shader_fxo_precise_928 = asfloat(r0.xyxx) * float4(g_DRRParams.x, g_DRRParams.y, g_DRRParams.z, g_DRRParams.w).xyxx;
                        r0.xy = asuint((fxo_shader_fxo_precise_928)).xy;
                        r0.xyzw = asuint((tex2Dlod(g_hierarchicalZMapSampler, float4(asfloat(r0.xyxx).xy, 0.0f, (0.0f).xxxx.x)).xyzw)).xyzw;
                        precise float4 fxo_shader_fxo_precise_1221 = mad(float4(g_screen.x, g_screen.y, g_screen.z, g_screen.w).zwzw, float4(1.0f, 1.0f, -1.0f, -1.0f), v2.xyxy);
                        r1.xyzw = asuint((fxo_shader_fxo_precise_1221)).xyzw;
                        r2.xyzw = asuint((saturate(asfloat(r1.zwxw)))).xyzw;
                        r1.xyzw = asuint((saturate(asfloat(r1.zyxy)))).xyzw;
                        precise float4 fxo_shader_fxo_precise_1527 = asfloat(r2.xyzw) * float4(g_DRRParams.x, g_DRRParams.y, g_DRRParams.z, g_DRRParams.w).xyxy;
                        r3.xyzw = asuint((fxo_shader_fxo_precise_1527)).xyzw;
                        precise float4 fxo_shader_fxo_precise_1706 = asfloat(r2.xyzw) * float4(g_halfResTextureDRRParams.x, g_halfResTextureDRRParams.y, g_halfResTextureDRRParams.z, g_halfResTextureDRRParams.w).xyxy;
                        r2.xyzw = asuint((fxo_shader_fxo_precise_1706)).xyzw;
                        r4.xyzw = asuint((tex2Dlod(g_hierarchicalZMapSampler, float4(asfloat(r3.xyxx).xy, 0.0f, (1.0f).xxxx.x)).xyzw)).xyzw;
                        r3.xyzw = asuint((tex2Dlod(g_hierarchicalZMapSampler, float4(asfloat(r3.zwzz).xy, 0.0f, (1.0f).xxxx.x)).xyzw)).xyzw;
                        r3.y = asuint((abs(asfloat(r3.xxxx)))).y;
                        r3.x = asuint((abs(asfloat(r4.xxxx)))).x;
                        precise float4 fxo_shader_fxo_precise_2275 = asfloat(r1.xyzw) * float4(g_DRRParams.x, g_DRRParams.y, g_DRRParams.z, g_DRRParams.w).xyxy;
                        r4.xyzw = asuint((fxo_shader_fxo_precise_2275)).xyzw;
                        precise float4 fxo_shader_fxo_precise_2454 = asfloat(r1.xyzw) * float4(g_halfResTextureDRRParams.x, g_halfResTextureDRRParams.y, g_halfResTextureDRRParams.z, g_halfResTextureDRRParams.w).xyxy;
                        r1.xyzw = asuint((fxo_shader_fxo_precise_2454)).xyzw;
                        r5.xyzw = asuint((tex2Dlod(g_hierarchicalZMapSampler, float4(asfloat(r4.xyxx).xy, 0.0f, (1.0f).xxxx.x)).xyzw)).xyzw;
                        r4.xyzw = asuint((tex2Dlod(g_hierarchicalZMapSampler, float4(asfloat(r4.zwzz).xy, 0.0f, (1.0f).xxxx.x)).xyzw)).xyzw;
                        r3.w = asuint((abs(asfloat(r4.xxxx)))).w;
                        r3.z = asuint((abs(asfloat(r5.xxxx)))).z;
                        precise float4 fxo_shader_fxo_precise_3023 = abs(asfloat(r0.xxxx)) + (-asfloat(r3.xyzw));
                        r0.xyzw = asuint((fxo_shader_fxo_precise_3023)).xyzw;
                        precise float4 fxo_shader_fxo_precise_3155 = abs(asfloat(r0.xyzw)) + float4(1e-07f, 1e-07f, 1e-07f, 1e-07f);
                        r0.xyzw = asuint((fxo_shader_fxo_precise_3155)).xyzw;
                        precise float4 fxo_shader_fxo_precise_3298 = float4(1.0f, 1.0f, 1.0f, 1.0f) / asfloat(r0.xyzw);
                        r0.xyzw = asuint((fxo_shader_fxo_precise_3298)).xyzw;
                        r3.xyzw = asuint((tex2Dlod(g_halfResTexturePOINTSampler, float4(asfloat(r2.xyxx).xy, 0.0f, (0.0f).xxxx.x)).xyzw)).xyzw;
                        r2.xyzw = asuint((tex2Dlod(g_halfResTexturePOINTSampler, float4(asfloat(r2.zwzz).xy, 0.0f, (0.0f).xxxx.x)).xyzw)).xyzw;
                        r3.y = asuint((asfloat(r2.xxxx))).y;
                        r2.xyzw = asuint((tex2Dlod(g_halfResTexturePOINTSampler, float4(asfloat(r1.xyxx).xy, 0.0f, (0.0f).xxxx.x)).xyzw)).xyzw;
                        r1.xyzw = asuint((tex2Dlod(g_halfResTexturePOINTSampler, float4(asfloat(r1.zwzz).xy, 0.0f, (0.0f).xxxx.x)).xyzw)).xyzw;
                        r3.w = asuint((asfloat(r1.xxxx))).w;
                        r3.z = asuint((asfloat(r2.xxxx))).z;
                        precise float4 fxo_shader_fxo_precise_4055 = asfloat(r0.xyzw) * asfloat(r3.xyzw);
                        r1.xyzw = asuint((fxo_shader_fxo_precise_4055)).xyzw;
                        r0.x = asuint((dot(asfloat(r0.xyzw).xyzw, float4(1.0f, 1.0f, 1.0f, 1.0f).xyzw).xxxx)).x;
                        r0.y = asuint((dot(asfloat(r1.xyzw).xyzw, float4(1.0f, 1.0f, 1.0f, 1.0f).xyzw).xxxx)).y;
                    }
                    else if (fxo_selection0 == 1) {
                        uint4 r1 = 0u;
                        uint4 r2 = 0u;
                        uint4 r3 = 0u;
                        uint4 r4 = 0u;
                        uint4 r5 = 0u;

                        v0.xyzw = input.sv_position0;
                        v1.xyz = input.texcoord0;
                        v2.xy = input.texcoord1;

                        precise float4 fxo_shader_fxo_precise_0 = (-float4(g_maskTextureDRRParams.x, g_maskTextureDRRParams.y, g_maskTextureDRRParams.z, g_maskTextureDRRParams.w).zwzz) + float4(1.0f, 1.0f, 0.0f, 0.0f);
                        r0.xy = asuint((fxo_shader_fxo_precise_0)).xy;
                        r0.xy = asuint((min(asfloat(r0.xyxx), v2.xyxx))).xy;
                        precise float4 fxo_shader_fxo_precise_283 = asfloat(r0.xyxx) * float4(g_maskTextureDRRParams.x, g_maskTextureDRRParams.y, g_maskTextureDRRParams.z, g_maskTextureDRRParams.w).xyxx;
                        r0.xy = asuint((fxo_shader_fxo_precise_283)).xy;
                        r0.xyzw = asuint((tex2Dlod(g_maskTextureLINEARSampler, float4(asfloat(r0.xyxx).xy, 0.0f, (0.0f).xxxx.x)).xyzw)).xyzw;
                        precise float4 fxo_shader_fxo_precise_621 = asfloat(r0.wwww) + (-0.01f).xxxx;
                        r0.x = asuint((fxo_shader_fxo_precise_621)).x;
                        r0.x = asuint((asfloat((asfloat(r0.xxxx) < (0.0f).xxxx) ? 0xffffffffu : 0u))).x;
                        if (asuint((asfloat(r0.xxxx)).x) != 0u) {
                            discard;
                        }
                        r0.xy = asuint((saturate(v2.xyxx))).xy;
                        precise float4 fxo_shader_fxo_precise_928 = asfloat(r0.xyxx) * float4(g_DRRParams.x, g_DRRParams.y, g_DRRParams.z, g_DRRParams.w).xyxx;
                        r0.xy = asuint((fxo_shader_fxo_precise_928)).xy;
                        r0.xyzw = asuint((tex2Dlod(g_hierarchicalZMapSampler, float4(asfloat(r0.xyxx).xy, 0.0f, (0.0f).xxxx.x)).xyzw)).xyzw;
                        precise float4 fxo_shader_fxo_precise_1221 = mad(float4(g_screen.x, g_screen.y, g_screen.z, g_screen.w).zwzw, float4(1.0f, 1.0f, -1.0f, -1.0f), v2.xyxy);
                        r1.xyzw = asuint((fxo_shader_fxo_precise_1221)).xyzw;
                        r2.xyzw = asuint((saturate(asfloat(r1.zwxw)))).xyzw;
                        r1.xyzw = asuint((saturate(asfloat(r1.zyxy)))).xyzw;
                        precise float4 fxo_shader_fxo_precise_1527 = asfloat(r2.xyzw) * float4(g_DRRParams.x, g_DRRParams.y, g_DRRParams.z, g_DRRParams.w).xyxy;
                        r3.xyzw = asuint((fxo_shader_fxo_precise_1527)).xyzw;
                        precise float4 fxo_shader_fxo_precise_1706 = asfloat(r2.xyzw) * float4(g_halfResTextureDRRParams.x, g_halfResTextureDRRParams.y, g_halfResTextureDRRParams.z, g_halfResTextureDRRParams.w).xyxy;
                        r2.xyzw = asuint((fxo_shader_fxo_precise_1706)).xyzw;
                        r4.xyzw = asuint((tex2Dlod(g_hierarchicalZMapSampler, float4(asfloat(r3.xyxx).xy, 0.0f, (1.0f).xxxx.x)).xyzw)).xyzw;
                        r3.xyzw = asuint((tex2Dlod(g_hierarchicalZMapSampler, float4(asfloat(r3.zwzz).xy, 0.0f, (1.0f).xxxx.x)).xyzw)).xyzw;
                        r3.y = asuint((abs(asfloat(r3.xxxx)))).y;
                        r3.x = asuint((abs(asfloat(r4.xxxx)))).x;
                        precise float4 fxo_shader_fxo_precise_2275 = asfloat(r1.xyzw) * float4(g_DRRParams.x, g_DRRParams.y, g_DRRParams.z, g_DRRParams.w).xyxy;
                        r4.xyzw = asuint((fxo_shader_fxo_precise_2275)).xyzw;
                        precise float4 fxo_shader_fxo_precise_2454 = asfloat(r1.xyzw) * float4(g_halfResTextureDRRParams.x, g_halfResTextureDRRParams.y, g_halfResTextureDRRParams.z, g_halfResTextureDRRParams.w).xyxy;
                        r1.xyzw = asuint((fxo_shader_fxo_precise_2454)).xyzw;
                        r5.xyzw = asuint((tex2Dlod(g_hierarchicalZMapSampler, float4(asfloat(r4.xyxx).xy, 0.0f, (1.0f).xxxx.x)).xyzw)).xyzw;
                        r4.xyzw = asuint((tex2Dlod(g_hierarchicalZMapSampler, float4(asfloat(r4.zwzz).xy, 0.0f, (1.0f).xxxx.x)).xyzw)).xyzw;
                        r3.w = asuint((abs(asfloat(r4.xxxx)))).w;
                        r3.z = asuint((abs(asfloat(r5.xxxx)))).z;
                        precise float4 fxo_shader_fxo_precise_3023 = abs(asfloat(r0.xxxx)) + (-asfloat(r3.xyzw));
                        r0.xyzw = asuint((fxo_shader_fxo_precise_3023)).xyzw;
                        precise float4 fxo_shader_fxo_precise_3155 = abs(asfloat(r0.xyzw)) + float4(1e-07f, 1e-07f, 1e-07f, 1e-07f);
                        r0.xyzw = asuint((fxo_shader_fxo_precise_3155)).xyzw;
                        precise float4 fxo_shader_fxo_precise_3298 = float4(1.0f, 1.0f, 1.0f, 1.0f) / asfloat(r0.xyzw);
                        r0.xyzw = asuint((fxo_shader_fxo_precise_3298)).xyzw;
                        r3.xyzw = asuint((tex2Dlod(g_halfResTexturePOINTSampler, float4(asfloat(r2.xyxx).xy, 0.0f, (0.0f).xxxx.x)).yxzw)).xyzw;
                        r2.xyzw = asuint((tex2Dlod(g_halfResTexturePOINTSampler, float4(asfloat(r2.zwzz).xy, 0.0f, (0.0f).xxxx.x)).xyzw)).xyzw;
                        r4.x = asuint((asfloat(r3.yyyy))).x;
                        r4.y = asuint((asfloat(r2.xxxx))).y;
                        r3.y = asuint((asfloat(r2.yyyy))).y;
                        r2.xyzw = asuint((tex2Dlod(g_halfResTexturePOINTSampler, float4(asfloat(r1.xyxx).xy, 0.0f, (0.0f).xxxx.x)).xyzw)).xyzw;
                        r1.xyzw = asuint((tex2Dlod(g_halfResTexturePOINTSampler, float4(asfloat(r1.zwzz).xy, 0.0f, (0.0f).xxxx.x)).xyzw)).xyzw;
                        r4.z = asuint((asfloat(r2.xxxx))).z;
                        r3.z = asuint((asfloat(r2.yyyy))).z;
                        r4.w = asuint((asfloat(r1.xxxx))).w;
                        r3.w = asuint((asfloat(r1.yyyy))).w;
                        precise float4 fxo_shader_fxo_precise_4219 = asfloat(r0.xyzw) * asfloat(r3.xyzw);
                        r1.xyzw = asuint((fxo_shader_fxo_precise_4219)).xyzw;
                        r1.y = asuint((dot(asfloat(r1.xyzw).xyzw, float4(1.0f, 1.0f, 1.0f, 1.0f).xyzw).xxxx)).y;
                        precise float4 fxo_shader_fxo_precise_4436 = asfloat(r0.xyzw) * asfloat(r4.xyzw);
                        r2.xyzw = asuint((fxo_shader_fxo_precise_4436)).xyzw;
                        r0.x = asuint((dot(asfloat(r0.xyzw).xyzw, float4(1.0f, 1.0f, 1.0f, 1.0f).xyzw).xxxx)).x;
                        r1.x = asuint((dot(asfloat(r2.xyzw).xyzw, float4(1.0f, 1.0f, 1.0f, 1.0f).xyzw).xxxx)).x;
                        r1.zw = asuint((float4(0.0f, 0.0f, 0.0f, 0.0f))).zw;
                        precise float4 fxo_shader_fxo_precise_4803 = asfloat(r1.xyzw) / asfloat(r0.xxxx);
                        o0.xyzw = (fxo_shader_fxo_precise_4803).xyzw;
                    }
                    else if (fxo_selection0 == 2) {
                        uint4 r1 = 0u;
                        uint4 r2 = 0u;
                        uint4 r3 = 0u;
                        uint4 r4 = 0u;
                        uint4 r5 = 0u;
                        uint4 r6 = 0u;

                        v0.xyzw = input.sv_position0;
                        v1.xyz = input.texcoord0;
                        v2.xy = input.texcoord1;

                        precise float4 fxo_shader_fxo_precise_0 = (-float4(g_maskTextureDRRParams.x, g_maskTextureDRRParams.y, g_maskTextureDRRParams.z, g_maskTextureDRRParams.w).zwzz) + float4(1.0f, 1.0f, 0.0f, 0.0f);
                        r0.xy = asuint((fxo_shader_fxo_precise_0)).xy;
                        r0.xy = asuint((min(asfloat(r0.xyxx), v2.xyxx))).xy;
                        precise float4 fxo_shader_fxo_precise_283 = asfloat(r0.xyxx) * float4(g_maskTextureDRRParams.x, g_maskTextureDRRParams.y, g_maskTextureDRRParams.z, g_maskTextureDRRParams.w).xyxx;
                        r0.xy = asuint((fxo_shader_fxo_precise_283)).xy;
                        r0.xyzw = asuint((tex2Dlod(g_maskTextureLINEARSampler, float4(asfloat(r0.xyxx).xy, 0.0f, (0.0f).xxxx.x)).xyzw)).xyzw;
                        precise float4 fxo_shader_fxo_precise_621 = asfloat(r0.wwww) + (-0.01f).xxxx;
                        r0.x = asuint((fxo_shader_fxo_precise_621)).x;
                        r0.x = asuint((asfloat((asfloat(r0.xxxx) < (0.0f).xxxx) ? 0xffffffffu : 0u))).x;
                        if (asuint((asfloat(r0.xxxx)).x) != 0u) {
                            discard;
                        }
                        r0.xy = asuint((saturate(v2.xyxx))).xy;
                        precise float4 fxo_shader_fxo_precise_928 = asfloat(r0.xyxx) * float4(g_DRRParams.x, g_DRRParams.y, g_DRRParams.z, g_DRRParams.w).xyxx;
                        r0.xy = asuint((fxo_shader_fxo_precise_928)).xy;
                        r0.xyzw = asuint((tex2Dlod(g_hierarchicalZMapSampler, float4(asfloat(r0.xyxx).xy, 0.0f, (0.0f).xxxx.x)).xyzw)).xyzw;
                        precise float4 fxo_shader_fxo_precise_1221 = mad(float4(g_screen.x, g_screen.y, g_screen.z, g_screen.w).zwzw, float4(1.0f, 1.0f, -1.0f, -1.0f), v2.xyxy);
                        r1.xyzw = asuint((fxo_shader_fxo_precise_1221)).xyzw;
                        r2.xyzw = asuint((saturate(asfloat(r1.zwxw)))).xyzw;
                        r1.xyzw = asuint((saturate(asfloat(r1.zyxy)))).xyzw;
                        precise float4 fxo_shader_fxo_precise_1527 = asfloat(r2.xyzw) * float4(g_DRRParams.x, g_DRRParams.y, g_DRRParams.z, g_DRRParams.w).xyxy;
                        r3.xyzw = asuint((fxo_shader_fxo_precise_1527)).xyzw;
                        precise float4 fxo_shader_fxo_precise_1706 = asfloat(r2.xyzw) * float4(g_halfResTextureDRRParams.x, g_halfResTextureDRRParams.y, g_halfResTextureDRRParams.z, g_halfResTextureDRRParams.w).xyxy;
                        r2.xyzw = asuint((fxo_shader_fxo_precise_1706)).xyzw;
                        r4.xyzw = asuint((tex2Dlod(g_hierarchicalZMapSampler, float4(asfloat(r3.xyxx).xy, 0.0f, (1.0f).xxxx.x)).xyzw)).xyzw;
                        r3.xyzw = asuint((tex2Dlod(g_hierarchicalZMapSampler, float4(asfloat(r3.zwzz).xy, 0.0f, (1.0f).xxxx.x)).xyzw)).xyzw;
                        r3.y = asuint((abs(asfloat(r3.xxxx)))).y;
                        r3.x = asuint((abs(asfloat(r4.xxxx)))).x;
                        precise float4 fxo_shader_fxo_precise_2275 = asfloat(r1.xyzw) * float4(g_DRRParams.x, g_DRRParams.y, g_DRRParams.z, g_DRRParams.w).xyxy;
                        r4.xyzw = asuint((fxo_shader_fxo_precise_2275)).xyzw;
                        precise float4 fxo_shader_fxo_precise_2454 = asfloat(r1.xyzw) * float4(g_halfResTextureDRRParams.x, g_halfResTextureDRRParams.y, g_halfResTextureDRRParams.z, g_halfResTextureDRRParams.w).xyxy;
                        r1.xyzw = asuint((fxo_shader_fxo_precise_2454)).xyzw;
                        r5.xyzw = asuint((tex2Dlod(g_hierarchicalZMapSampler, float4(asfloat(r4.xyxx).xy, 0.0f, (1.0f).xxxx.x)).xyzw)).xyzw;
                        r4.xyzw = asuint((tex2Dlod(g_hierarchicalZMapSampler, float4(asfloat(r4.zwzz).xy, 0.0f, (1.0f).xxxx.x)).xyzw)).xyzw;
                        r3.w = asuint((abs(asfloat(r4.xxxx)))).w;
                        r3.z = asuint((abs(asfloat(r5.xxxx)))).z;
                        precise float4 fxo_shader_fxo_precise_3023 = abs(asfloat(r0.xxxx)) + (-asfloat(r3.xyzw));
                        r0.xyzw = asuint((fxo_shader_fxo_precise_3023)).xyzw;
                        precise float4 fxo_shader_fxo_precise_3155 = abs(asfloat(r0.xyzw)) + float4(1e-07f, 1e-07f, 1e-07f, 1e-07f);
                        r0.xyzw = asuint((fxo_shader_fxo_precise_3155)).xyzw;
                        precise float4 fxo_shader_fxo_precise_3298 = float4(1.0f, 1.0f, 1.0f, 1.0f) / asfloat(r0.xyzw);
                        r0.xyzw = asuint((fxo_shader_fxo_precise_3298)).xyzw;
                        r3.x = asuint((dot(asfloat(r0.xyzw).xyzw, float4(1.0f, 1.0f, 1.0f, 1.0f).xyzw).xxxx)).x;
                        r4.xyzw = asuint((tex2Dlod(g_halfResTexturePOINTSampler, float4(asfloat(r2.xyxx).xy, 0.0f, (0.0f).xxxx.x)).yxzw)).xyzw;
                        r2.xyzw = asuint((tex2Dlod(g_halfResTexturePOINTSampler, float4(asfloat(r2.zwzz).xy, 0.0f, (0.0f).xxxx.x)).xzyw)).xyzw;
                        r5.x = asuint((asfloat(r4.yyyy))).x;
                        r5.y = asuint((asfloat(r2.xxxx))).y;
                        r6.xyzw = asuint((tex2Dlod(g_halfResTexturePOINTSampler, float4(asfloat(r1.xyxx).xy, 0.0f, (0.0f).xxxx.x)).xyzw)).xyzw;
                        r1.xyzw = asuint((tex2Dlod(g_halfResTexturePOINTSampler, float4(asfloat(r1.zwzz).xy, 0.0f, (0.0f).xxxx.x)).xyzw)).xyzw;
                        r5.z = asuint((asfloat(r6.xxxx))).z;
                        r5.w = asuint((asfloat(r1.xxxx))).w;
                        precise float4 fxo_shader_fxo_precise_4189 = asfloat(r0.xyzw) * asfloat(r5.xyzw);
                        r5.xyzw = asuint((fxo_shader_fxo_precise_4189)).xyzw;
                        r5.x = asuint((dot(asfloat(r5.xyzw).xyzw, float4(1.0f, 1.0f, 1.0f, 1.0f).xyzw).xxxx)).x;
                        r2.x = asuint((asfloat(r4.zzzz))).x;
                        r4.y = asuint((asfloat(r2.zzzz))).y;
                        r4.z = asuint((asfloat(r6.yyyy))).z;
                        r2.z = asuint((asfloat(r6.zzzz))).z;
                        r4.w = asuint((asfloat(r1.yyyy))).w;
                        r2.w = asuint((asfloat(r1.zzzz))).w;
                        precise float4 fxo_shader_fxo_precise_4652 = asfloat(r0.xyzw) * asfloat(r2.xyzw);
                        r1.xyzw = asuint((fxo_shader_fxo_precise_4652)).xyzw;
                        precise float4 fxo_shader_fxo_precise_4776 = asfloat(r0.xyzw) * asfloat(r4.xyzw);
                        r0.xyzw = asuint((fxo_shader_fxo_precise_4776)).xyzw;
                        r5.y = asuint((dot(asfloat(r0.xyzw).xyzw, float4(1.0f, 1.0f, 1.0f, 1.0f).xyzw).xxxx)).y;
                        r5.z = asuint((dot(asfloat(r1.xyzw).xyzw, float4(1.0f, 1.0f, 1.0f, 1.0f).xyzw).xxxx)).z;
                        r5.w = asuint(((0.0f).xxxx)).w;
                        precise float4 fxo_shader_fxo_precise_5122 = asfloat(r5.xyzw) / asfloat(r3.xxxx);
                        o0.xyzw = (fxo_shader_fxo_precise_5122).xyzw;
                    }
                    else {
                        uint4 r1 = 0u;
                        uint4 r2 = 0u;
                        uint4 r3 = 0u;
                        uint4 r4 = 0u;
                        uint4 r5 = 0u;
                        uint4 r6 = 0u;
                        uint4 r7 = 0u;

                        v0.xyzw = input.sv_position0;
                        v1.xyz = input.texcoord0;
                        v2.xy = input.texcoord1;

                        precise float4 fxo_shader_fxo_precise_0 = (-float4(g_maskTextureDRRParams.x, g_maskTextureDRRParams.y, g_maskTextureDRRParams.z, g_maskTextureDRRParams.w).zwzz) + float4(1.0f, 1.0f, 0.0f, 0.0f);
                        r0.xy = asuint((fxo_shader_fxo_precise_0)).xy;
                        r0.xy = asuint((min(asfloat(r0.xyxx), v2.xyxx))).xy;
                        precise float4 fxo_shader_fxo_precise_283 = asfloat(r0.xyxx) * float4(g_maskTextureDRRParams.x, g_maskTextureDRRParams.y, g_maskTextureDRRParams.z, g_maskTextureDRRParams.w).xyxx;
                        r0.xy = asuint((fxo_shader_fxo_precise_283)).xy;
                        r0.xyzw = asuint((tex2Dlod(g_maskTextureLINEARSampler, float4(asfloat(r0.xyxx).xy, 0.0f, (0.0f).xxxx.x)).xyzw)).xyzw;
                        precise float4 fxo_shader_fxo_precise_621 = asfloat(r0.wwww) + (-0.01f).xxxx;
                        r0.x = asuint((fxo_shader_fxo_precise_621)).x;
                        r0.x = asuint((asfloat((asfloat(r0.xxxx) < (0.0f).xxxx) ? 0xffffffffu : 0u))).x;
                        if (asuint((asfloat(r0.xxxx)).x) != 0u) {
                            discard;
                        }
                        r0.xy = asuint((saturate(v2.xyxx))).xy;
                        precise float4 fxo_shader_fxo_precise_928 = asfloat(r0.xyxx) * float4(g_DRRParams.x, g_DRRParams.y, g_DRRParams.z, g_DRRParams.w).xyxx;
                        r0.xy = asuint((fxo_shader_fxo_precise_928)).xy;
                        r0.xyzw = asuint((tex2Dlod(g_hierarchicalZMapSampler, float4(asfloat(r0.xyxx).xy, 0.0f, (0.0f).xxxx.x)).xyzw)).xyzw;
                        precise float4 fxo_shader_fxo_precise_1221 = mad(float4(g_screen.x, g_screen.y, g_screen.z, g_screen.w).zwzw, float4(1.0f, 1.0f, -1.0f, -1.0f), v2.xyxy);
                        r1.xyzw = asuint((fxo_shader_fxo_precise_1221)).xyzw;
                        r2.xyzw = asuint((saturate(asfloat(r1.zwxw)))).xyzw;
                        r1.xyzw = asuint((saturate(asfloat(r1.zyxy)))).xyzw;
                        precise float4 fxo_shader_fxo_precise_1527 = asfloat(r2.xyzw) * float4(g_DRRParams.x, g_DRRParams.y, g_DRRParams.z, g_DRRParams.w).xyxy;
                        r3.xyzw = asuint((fxo_shader_fxo_precise_1527)).xyzw;
                        precise float4 fxo_shader_fxo_precise_1706 = asfloat(r2.xyzw) * float4(g_halfResTextureDRRParams.x, g_halfResTextureDRRParams.y, g_halfResTextureDRRParams.z, g_halfResTextureDRRParams.w).xyxy;
                        r2.xyzw = asuint((fxo_shader_fxo_precise_1706)).xyzw;
                        r4.xyzw = asuint((tex2Dlod(g_hierarchicalZMapSampler, float4(asfloat(r3.xyxx).xy, 0.0f, (1.0f).xxxx.x)).xyzw)).xyzw;
                        r3.xyzw = asuint((tex2Dlod(g_hierarchicalZMapSampler, float4(asfloat(r3.zwzz).xy, 0.0f, (1.0f).xxxx.x)).xyzw)).xyzw;
                        r3.y = asuint((abs(asfloat(r3.xxxx)))).y;
                        r3.x = asuint((abs(asfloat(r4.xxxx)))).x;
                        precise float4 fxo_shader_fxo_precise_2275 = asfloat(r1.xyzw) * float4(g_DRRParams.x, g_DRRParams.y, g_DRRParams.z, g_DRRParams.w).xyxy;
                        r4.xyzw = asuint((fxo_shader_fxo_precise_2275)).xyzw;
                        precise float4 fxo_shader_fxo_precise_2454 = asfloat(r1.xyzw) * float4(g_halfResTextureDRRParams.x, g_halfResTextureDRRParams.y, g_halfResTextureDRRParams.z, g_halfResTextureDRRParams.w).xyxy;
                        r1.xyzw = asuint((fxo_shader_fxo_precise_2454)).xyzw;
                        r5.xyzw = asuint((tex2Dlod(g_hierarchicalZMapSampler, float4(asfloat(r4.xyxx).xy, 0.0f, (1.0f).xxxx.x)).xyzw)).xyzw;
                        r4.xyzw = asuint((tex2Dlod(g_hierarchicalZMapSampler, float4(asfloat(r4.zwzz).xy, 0.0f, (1.0f).xxxx.x)).xyzw)).xyzw;
                        r3.w = asuint((abs(asfloat(r4.xxxx)))).w;
                        r3.z = asuint((abs(asfloat(r5.xxxx)))).z;
                        precise float4 fxo_shader_fxo_precise_3023 = abs(asfloat(r0.xxxx)) + (-asfloat(r3.xyzw));
                        r0.xyzw = asuint((fxo_shader_fxo_precise_3023)).xyzw;
                        precise float4 fxo_shader_fxo_precise_3155 = abs(asfloat(r0.xyzw)) + float4(1e-07f, 1e-07f, 1e-07f, 1e-07f);
                        r0.xyzw = asuint((fxo_shader_fxo_precise_3155)).xyzw;
                        precise float4 fxo_shader_fxo_precise_3298 = float4(1.0f, 1.0f, 1.0f, 1.0f) / asfloat(r0.xyzw);
                        r0.xyzw = asuint((fxo_shader_fxo_precise_3298)).xyzw;
                        r3.x = asuint((dot(asfloat(r0.xyzw).xyzw, float4(1.0f, 1.0f, 1.0f, 1.0f).xyzw).xxxx)).x;
                        r4.xyzw = asuint((tex2Dlod(g_halfResTexturePOINTSampler, float4(asfloat(r2.xyxx).xy, 0.0f, (0.0f).xxxx.x)).xyzw)).xyzw;
                        r2.xyzw = asuint((tex2Dlod(g_halfResTexturePOINTSampler, float4(asfloat(r2.zwzz).xy, 0.0f, (0.0f).xxxx.x)).xzyw)).xyzw;
                        r5.x = asuint((asfloat(r4.xxxx))).x;
                        r5.y = asuint((asfloat(r2.xxxx))).y;
                        r6.xyzw = asuint((tex2Dlod(g_halfResTexturePOINTSampler, float4(asfloat(r1.xyxx).xy, 0.0f, (0.0f).xxxx.x)).xywz)).xyzw;
                        r1.xyzw = asuint((tex2Dlod(g_halfResTexturePOINTSampler, float4(asfloat(r1.zwzz).xy, 0.0f, (0.0f).xxxx.x)).xyzw)).xyzw;
                        r5.z = asuint((asfloat(r6.xxxx))).z;
                        r5.w = asuint((asfloat(r1.xxxx))).w;
                        precise float4 fxo_shader_fxo_precise_4189 = asfloat(r0.xyzw) * asfloat(r5.xyzw);
                        r5.xyzw = asuint((fxo_shader_fxo_precise_4189)).xyzw;
                        r5.x = asuint((dot(asfloat(r5.xyzw).xyzw, float4(1.0f, 1.0f, 1.0f, 1.0f).xyzw).xxxx)).x;
                        r7.x = asuint((asfloat(r4.yyyy))).x;
                        r7.y = asuint((asfloat(r2.zzzz))).y;
                        r7.z = asuint((asfloat(r6.yyyy))).z;
                        r7.w = asuint((asfloat(r1.yyyy))).w;
                        precise float4 fxo_shader_fxo_precise_4570 = asfloat(r0.xyzw) * asfloat(r7.xyzw);
                        r7.xyzw = asuint((fxo_shader_fxo_precise_4570)).xyzw;
                        r5.y = asuint((dot(asfloat(r7.xyzw).xyzw, float4(1.0f, 1.0f, 1.0f, 1.0f).xyzw).xxxx)).y;
                        r2.x = asuint((asfloat(r4.zzzz))).x;
                        r6.x = asuint((asfloat(r4.wwww))).x;
                        r6.y = asuint((asfloat(r2.wwww))).y;
                        r2.z = asuint((asfloat(r6.wwww))).z;
                        r2.w = asuint((asfloat(r1.zzzz))).w;
                        r6.w = asuint((asfloat(r1.wwww))).w;
                        precise float4 fxo_shader_fxo_precise_5033 = asfloat(r0.xyzw) * asfloat(r6.xyzw);
                        r1.xyzw = asuint((fxo_shader_fxo_precise_5033)).xyzw;
                        precise float4 fxo_shader_fxo_precise_5157 = asfloat(r0.xyzw) * asfloat(r2.xyzw);
                        r0.xyzw = asuint((fxo_shader_fxo_precise_5157)).xyzw;
                        r5.z = asuint((dot(asfloat(r0.xyzw).xyzw, float4(1.0f, 1.0f, 1.0f, 1.0f).xyzw).xxxx)).z;
                        r5.w = asuint((dot(asfloat(r1.xyzw).xyzw, float4(1.0f, 1.0f, 1.0f, 1.0f).xyzw).xxxx)).w;
                        precise float4 fxo_shader_fxo_precise_5467 = asfloat(r5.xyzw) / asfloat(r3.xxxx);
                        o0.xyzw = (fxo_shader_fxo_precise_5467).xyzw;
                    }
                }
            }
        }
        else {
            if (fxo_selection2 == true) {
                if (fxo_selection1 == true) {
                    if (fxo_selection0 == 0) {
                        uint4 r1 = 0u;
                        uint4 r2 = 0u;
                        uint4 r3 = 0u;
                        uint4 r4 = 0u;
                        uint4 r5 = 0u;
                        uint4 r6 = 0u;
                        static const float4 fxo_icb_49[4] =
                        {
                            asfloat(uint4(1058013184u, 1044381696u, 1044381696u, 1031798784u)),
                            asfloat(uint4(1044381696u, 1058013184u, 1031798784u, 1044381696u)),
                            asfloat(uint4(1044381696u, 1031798784u, 1058013184u, 1044381696u)),
                            asfloat(uint4(1031798784u, 1044381696u, 1044381696u, 1058013184u))
                        };

                        v0.xyzw = input.sv_position0;
                        v1.xyz = input.texcoord0;
                        v2.xy = input.texcoord1;

                        precise float4 fxo_shader_fxo_precise_0 = mad(v2.xyxx, float4(g_screen.x, g_screen.y, g_screen.z, g_screen.w).xyxx, float4(1.0f, 1.0f, 0.0f, 0.0f));
                        r0.xy = asuint((fxo_shader_fxo_precise_0)).xy;
                        precise float4 fxo_shader_fxo_precise_180 = asfloat(r0.xyxx) * float4(0.5f, 0.5f, 0.0f, 0.0f);
                        r0.xy = asuint((fxo_shader_fxo_precise_180)).xy;
                        r0.xy = asuint((frac(asfloat(r0.xyxx)))).xy;
                        precise float4 fxo_shader_fxo_precise_357 = asfloat(r0.xyxx) + asfloat(r0.xyxx);
                        r0.xy = asuint((fxo_shader_fxo_precise_357)).xy;
                        r0.xy = asuint((floor(asfloat(r0.xyxx)))).xy;
                        precise float4 fxo_shader_fxo_precise_525 = mad(asfloat(r0.yyyy), (2.0f).xxxx, asfloat(r0.xxxx));
                        r0.x = asuint((fxo_shader_fxo_precise_525)).x;
                        r0.x = asuint((asfloat(int4(asfloat(r0.xxxx))))).x;
                        r0.yz = asuint((saturate(v2.xxyx))).yz;
                        precise float4 fxo_shader_fxo_precise_757 = asfloat(r0.yyzy) * float4(g_DRRParams.x, g_DRRParams.y, g_DRRParams.z, g_DRRParams.w).xxyx;
                        r0.yz = asuint((fxo_shader_fxo_precise_757)).yz;
                        r1.xyzw = asuint((tex2Dlod(g_hierarchicalZMapSampler, float4(asfloat(r0.yzyy).xy, 0.0f, (0.0f).xxxx.x)).xyzw)).xyzw;
                        precise float4 fxo_shader_fxo_precise_1050 = mad(float4(g_screen.x, g_screen.y, g_screen.z, g_screen.w).zwzw, float4(1.0f, 1.0f, -1.0f, -1.0f), v2.xyxy);
                        r2.xyzw = asuint((fxo_shader_fxo_precise_1050)).xyzw;
                        r3.xyzw = asuint((saturate(asfloat(r2.zwxw)))).xyzw;
                        r2.xyzw = asuint((saturate(asfloat(r2.zyxy)))).xyzw;
                        precise float4 fxo_shader_fxo_precise_1358 = asfloat(r3.xyzw) * float4(g_DRRParams.x, g_DRRParams.y, g_DRRParams.z, g_DRRParams.w).xyxy;
                        r4.xyzw = asuint((fxo_shader_fxo_precise_1358)).xyzw;
                        precise float4 fxo_shader_fxo_precise_1537 = asfloat(r3.xyzw) * float4(g_halfResTextureDRRParams.x, g_halfResTextureDRRParams.y, g_halfResTextureDRRParams.z, g_halfResTextureDRRParams.w).xyxy;
                        r3.xyzw = asuint((fxo_shader_fxo_precise_1537)).xyzw;
                        r5.xyzw = asuint((tex2Dlod(g_hierarchicalZMapSampler, float4(asfloat(r4.xyxx).xy, 0.0f, (1.0f).xxxx.x)).xyzw)).xyzw;
                        r4.xyzw = asuint((tex2Dlod(g_hierarchicalZMapSampler, float4(asfloat(r4.zwzz).xy, 0.0f, (1.0f).xxxx.x)).xyzw)).xyzw;
                        r4.y = asuint((abs(asfloat(r4.xxxx)))).y;
                        r4.x = asuint((abs(asfloat(r5.xxxx)))).x;
                        precise float4 fxo_shader_fxo_precise_2106 = asfloat(r2.xyzw) * float4(g_DRRParams.x, g_DRRParams.y, g_DRRParams.z, g_DRRParams.w).xyxy;
                        r5.xyzw = asuint((fxo_shader_fxo_precise_2106)).xyzw;
                        precise float4 fxo_shader_fxo_precise_2285 = asfloat(r2.xyzw) * float4(g_halfResTextureDRRParams.x, g_halfResTextureDRRParams.y, g_halfResTextureDRRParams.z, g_halfResTextureDRRParams.w).xyxy;
                        r2.xyzw = asuint((fxo_shader_fxo_precise_2285)).xyzw;
                        r6.xyzw = asuint((tex2Dlod(g_hierarchicalZMapSampler, float4(asfloat(r5.xyxx).xy, 0.0f, (1.0f).xxxx.x)).xyzw)).xyzw;
                        r5.xyzw = asuint((tex2Dlod(g_hierarchicalZMapSampler, float4(asfloat(r5.zwzz).xy, 0.0f, (1.0f).xxxx.x)).xyzw)).xyzw;
                        r4.w = asuint((abs(asfloat(r5.xxxx)))).w;
                        r4.z = asuint((abs(asfloat(r6.xxxx)))).z;
                        precise float4 fxo_shader_fxo_precise_2854 = abs(asfloat(r1.xxxx)) + (-asfloat(r4.xyzw));
                        r1.xyzw = asuint((fxo_shader_fxo_precise_2854)).xyzw;
                        precise float4 fxo_shader_fxo_precise_2986 = abs(asfloat(r1.xyzw)) + float4(1e-07f, 1e-07f, 1e-07f, 1e-07f);
                        r1.xyzw = asuint((fxo_shader_fxo_precise_2986)).xyzw;
                        precise float4 fxo_shader_fxo_precise_3129 = float4(1.0f, 1.0f, 1.0f, 1.0f) / asfloat(r1.xyzw);
                        r1.xyzw = asuint((fxo_shader_fxo_precise_3129)).xyzw;
                        precise float4 fxo_shader_fxo_precise_3267 = asfloat(r1.xyzw) * fxo_icb_49[asuint((asfloat(r0.xxxx)).x)].xyzw;
                        r0.xyzw = asuint((fxo_shader_fxo_precise_3267)).xyzw;
                        r1.xyzw = asuint((tex2Dlod(g_halfResTexturePOINTSampler, float4(asfloat(r3.xyxx).xy, 0.0f, (0.0f).xxxx.x)).xyzw)).xyzw;
                        r3.xyzw = asuint((tex2Dlod(g_halfResTexturePOINTSampler, float4(asfloat(r3.zwzz).xy, 0.0f, (0.0f).xxxx.x)).xyzw)).xyzw;
                        r1.y = asuint((asfloat(r3.xxxx))).y;
                        r3.xyzw = asuint((tex2Dlod(g_halfResTexturePOINTSampler, float4(asfloat(r2.xyxx).xy, 0.0f, (0.0f).xxxx.x)).xyzw)).xyzw;
                        r2.xyzw = asuint((tex2Dlod(g_halfResTexturePOINTSampler, float4(asfloat(r2.zwzz).xy, 0.0f, (0.0f).xxxx.x)).xyzw)).xyzw;
                        r1.w = asuint((asfloat(r2.xxxx))).w;
                        r1.z = asuint((asfloat(r3.xxxx))).z;
                        precise float4 fxo_shader_fxo_precise_4039 = asfloat(r0.xyzw) * asfloat(r1.xyzw);
                        r1.xyzw = asuint((fxo_shader_fxo_precise_4039)).xyzw;
                        r0.x = asuint((dot(asfloat(r0.xyzw).xyzw, float4(1.0f, 1.0f, 1.0f, 1.0f).xyzw).xxxx)).x;
                        r0.y = asuint((dot(asfloat(r1.xyzw).xyzw, float4(1.0f, 1.0f, 1.0f, 1.0f).xyzw).xxxx)).y;
                    }
                    else if (fxo_selection0 == 1) {
                        uint4 r1 = 0u;
                        uint4 r2 = 0u;
                        uint4 r3 = 0u;
                        uint4 r4 = 0u;
                        uint4 r5 = 0u;
                        uint4 r6 = 0u;
                        static const float4 fxo_icb_50[4] =
                        {
                            asfloat(uint4(1058013184u, 1044381696u, 1044381696u, 1031798784u)),
                            asfloat(uint4(1044381696u, 1058013184u, 1031798784u, 1044381696u)),
                            asfloat(uint4(1044381696u, 1031798784u, 1058013184u, 1044381696u)),
                            asfloat(uint4(1031798784u, 1044381696u, 1044381696u, 1058013184u))
                        };

                        v0.xyzw = input.sv_position0;
                        v1.xyz = input.texcoord0;
                        v2.xy = input.texcoord1;

                        precise float4 fxo_shader_fxo_precise_0 = mad(v2.xyxx, float4(g_screen.x, g_screen.y, g_screen.z, g_screen.w).xyxx, float4(1.0f, 1.0f, 0.0f, 0.0f));
                        r0.xy = asuint((fxo_shader_fxo_precise_0)).xy;
                        precise float4 fxo_shader_fxo_precise_180 = asfloat(r0.xyxx) * float4(0.5f, 0.5f, 0.0f, 0.0f);
                        r0.xy = asuint((fxo_shader_fxo_precise_180)).xy;
                        r0.xy = asuint((frac(asfloat(r0.xyxx)))).xy;
                        precise float4 fxo_shader_fxo_precise_357 = asfloat(r0.xyxx) + asfloat(r0.xyxx);
                        r0.xy = asuint((fxo_shader_fxo_precise_357)).xy;
                        r0.xy = asuint((floor(asfloat(r0.xyxx)))).xy;
                        precise float4 fxo_shader_fxo_precise_525 = mad(asfloat(r0.yyyy), (2.0f).xxxx, asfloat(r0.xxxx));
                        r0.x = asuint((fxo_shader_fxo_precise_525)).x;
                        r0.x = asuint((asfloat(int4(asfloat(r0.xxxx))))).x;
                        r0.yz = asuint((saturate(v2.xxyx))).yz;
                        precise float4 fxo_shader_fxo_precise_757 = asfloat(r0.yyzy) * float4(g_DRRParams.x, g_DRRParams.y, g_DRRParams.z, g_DRRParams.w).xxyx;
                        r0.yz = asuint((fxo_shader_fxo_precise_757)).yz;
                        r1.xyzw = asuint((tex2Dlod(g_hierarchicalZMapSampler, float4(asfloat(r0.yzyy).xy, 0.0f, (0.0f).xxxx.x)).xyzw)).xyzw;
                        precise float4 fxo_shader_fxo_precise_1050 = mad(float4(g_screen.x, g_screen.y, g_screen.z, g_screen.w).zwzw, float4(1.0f, 1.0f, -1.0f, -1.0f), v2.xyxy);
                        r2.xyzw = asuint((fxo_shader_fxo_precise_1050)).xyzw;
                        r3.xyzw = asuint((saturate(asfloat(r2.zwxw)))).xyzw;
                        r2.xyzw = asuint((saturate(asfloat(r2.zyxy)))).xyzw;
                        precise float4 fxo_shader_fxo_precise_1358 = asfloat(r3.xyzw) * float4(g_DRRParams.x, g_DRRParams.y, g_DRRParams.z, g_DRRParams.w).xyxy;
                        r4.xyzw = asuint((fxo_shader_fxo_precise_1358)).xyzw;
                        precise float4 fxo_shader_fxo_precise_1537 = asfloat(r3.xyzw) * float4(g_halfResTextureDRRParams.x, g_halfResTextureDRRParams.y, g_halfResTextureDRRParams.z, g_halfResTextureDRRParams.w).xyxy;
                        r3.xyzw = asuint((fxo_shader_fxo_precise_1537)).xyzw;
                        r5.xyzw = asuint((tex2Dlod(g_hierarchicalZMapSampler, float4(asfloat(r4.xyxx).xy, 0.0f, (1.0f).xxxx.x)).xyzw)).xyzw;
                        r4.xyzw = asuint((tex2Dlod(g_hierarchicalZMapSampler, float4(asfloat(r4.zwzz).xy, 0.0f, (1.0f).xxxx.x)).xyzw)).xyzw;
                        r4.y = asuint((abs(asfloat(r4.xxxx)))).y;
                        r4.x = asuint((abs(asfloat(r5.xxxx)))).x;
                        precise float4 fxo_shader_fxo_precise_2106 = asfloat(r2.xyzw) * float4(g_DRRParams.x, g_DRRParams.y, g_DRRParams.z, g_DRRParams.w).xyxy;
                        r5.xyzw = asuint((fxo_shader_fxo_precise_2106)).xyzw;
                        precise float4 fxo_shader_fxo_precise_2285 = asfloat(r2.xyzw) * float4(g_halfResTextureDRRParams.x, g_halfResTextureDRRParams.y, g_halfResTextureDRRParams.z, g_halfResTextureDRRParams.w).xyxy;
                        r2.xyzw = asuint((fxo_shader_fxo_precise_2285)).xyzw;
                        r6.xyzw = asuint((tex2Dlod(g_hierarchicalZMapSampler, float4(asfloat(r5.xyxx).xy, 0.0f, (1.0f).xxxx.x)).xyzw)).xyzw;
                        r5.xyzw = asuint((tex2Dlod(g_hierarchicalZMapSampler, float4(asfloat(r5.zwzz).xy, 0.0f, (1.0f).xxxx.x)).xyzw)).xyzw;
                        r4.w = asuint((abs(asfloat(r5.xxxx)))).w;
                        r4.z = asuint((abs(asfloat(r6.xxxx)))).z;
                        precise float4 fxo_shader_fxo_precise_2854 = abs(asfloat(r1.xxxx)) + (-asfloat(r4.xyzw));
                        r1.xyzw = asuint((fxo_shader_fxo_precise_2854)).xyzw;
                        precise float4 fxo_shader_fxo_precise_2986 = abs(asfloat(r1.xyzw)) + float4(1e-07f, 1e-07f, 1e-07f, 1e-07f);
                        r1.xyzw = asuint((fxo_shader_fxo_precise_2986)).xyzw;
                        precise float4 fxo_shader_fxo_precise_3129 = float4(1.0f, 1.0f, 1.0f, 1.0f) / asfloat(r1.xyzw);
                        r1.xyzw = asuint((fxo_shader_fxo_precise_3129)).xyzw;
                        precise float4 fxo_shader_fxo_precise_3267 = asfloat(r1.xyzw) * fxo_icb_50[asuint((asfloat(r0.xxxx)).x)].xyzw;
                        r0.xyzw = asuint((fxo_shader_fxo_precise_3267)).xyzw;
                        r1.x = asuint((dot(asfloat(r0.xyzw).xyzw, float4(1.0f, 1.0f, 1.0f, 1.0f).xyzw).xxxx)).x;
                        r4.xyzw = asuint((tex2Dlod(g_halfResTexturePOINTSampler, float4(asfloat(r3.xyxx).xy, 0.0f, (0.0f).xxxx.x)).yxzw)).xyzw;
                        r3.xyzw = asuint((tex2Dlod(g_halfResTexturePOINTSampler, float4(asfloat(r3.zwzz).xy, 0.0f, (0.0f).xxxx.x)).xyzw)).xyzw;
                        r5.x = asuint((asfloat(r4.yyyy))).x;
                        r5.y = asuint((asfloat(r3.xxxx))).y;
                        r4.y = asuint((asfloat(r3.yyyy))).y;
                        r3.xyzw = asuint((tex2Dlod(g_halfResTexturePOINTSampler, float4(asfloat(r2.xyxx).xy, 0.0f, (0.0f).xxxx.x)).xyzw)).xyzw;
                        r2.xyzw = asuint((tex2Dlod(g_halfResTexturePOINTSampler, float4(asfloat(r2.zwzz).xy, 0.0f, (0.0f).xxxx.x)).xyzw)).xyzw;
                        r5.z = asuint((asfloat(r3.xxxx))).z;
                        r4.z = asuint((asfloat(r3.yyyy))).z;
                        r5.w = asuint((asfloat(r2.xxxx))).w;
                        r4.w = asuint((asfloat(r2.yyyy))).w;
                        precise float4 fxo_shader_fxo_precise_4296 = asfloat(r0.xyzw) * asfloat(r4.xyzw);
                        r2.xyzw = asuint((fxo_shader_fxo_precise_4296)).xyzw;
                        precise float4 fxo_shader_fxo_precise_4420 = asfloat(r0.xyzw) * asfloat(r5.xyzw);
                        r0.xyzw = asuint((fxo_shader_fxo_precise_4420)).xyzw;
                        r0.x = asuint((dot(asfloat(r0.xyzw).xyzw, float4(1.0f, 1.0f, 1.0f, 1.0f).xyzw).xxxx)).x;
                        r0.y = asuint((dot(asfloat(r2.xyzw).xyzw, float4(1.0f, 1.0f, 1.0f, 1.0f).xyzw).xxxx)).y;
                        r0.zw = asuint((float4(0.0f, 0.0f, 0.0f, 0.0f))).zw;
                        precise float4 fxo_shader_fxo_precise_4787 = asfloat(r0.xyzw) / asfloat(r1.xxxx);
                        o0.xyzw = (fxo_shader_fxo_precise_4787).xyzw;
                    }
                    else if (fxo_selection0 == 2) {
                        uint4 r1 = 0u;
                        uint4 r2 = 0u;
                        uint4 r3 = 0u;
                        uint4 r4 = 0u;
                        uint4 r5 = 0u;
                        uint4 r6 = 0u;
                        static const float4 fxo_icb_51[4] =
                        {
                            asfloat(uint4(1058013184u, 1044381696u, 1044381696u, 1031798784u)),
                            asfloat(uint4(1044381696u, 1058013184u, 1031798784u, 1044381696u)),
                            asfloat(uint4(1044381696u, 1031798784u, 1058013184u, 1044381696u)),
                            asfloat(uint4(1031798784u, 1044381696u, 1044381696u, 1058013184u))
                        };

                        v0.xyzw = input.sv_position0;
                        v1.xyz = input.texcoord0;
                        v2.xy = input.texcoord1;

                        precise float4 fxo_shader_fxo_precise_0 = mad(v2.xyxx, float4(g_screen.x, g_screen.y, g_screen.z, g_screen.w).xyxx, float4(1.0f, 1.0f, 0.0f, 0.0f));
                        r0.xy = asuint((fxo_shader_fxo_precise_0)).xy;
                        precise float4 fxo_shader_fxo_precise_180 = asfloat(r0.xyxx) * float4(0.5f, 0.5f, 0.0f, 0.0f);
                        r0.xy = asuint((fxo_shader_fxo_precise_180)).xy;
                        r0.xy = asuint((frac(asfloat(r0.xyxx)))).xy;
                        precise float4 fxo_shader_fxo_precise_357 = asfloat(r0.xyxx) + asfloat(r0.xyxx);
                        r0.xy = asuint((fxo_shader_fxo_precise_357)).xy;
                        r0.xy = asuint((floor(asfloat(r0.xyxx)))).xy;
                        precise float4 fxo_shader_fxo_precise_525 = mad(asfloat(r0.yyyy), (2.0f).xxxx, asfloat(r0.xxxx));
                        r0.x = asuint((fxo_shader_fxo_precise_525)).x;
                        r0.x = asuint((asfloat(int4(asfloat(r0.xxxx))))).x;
                        r0.yz = asuint((saturate(v2.xxyx))).yz;
                        precise float4 fxo_shader_fxo_precise_757 = asfloat(r0.yyzy) * float4(g_DRRParams.x, g_DRRParams.y, g_DRRParams.z, g_DRRParams.w).xxyx;
                        r0.yz = asuint((fxo_shader_fxo_precise_757)).yz;
                        r1.xyzw = asuint((tex2Dlod(g_hierarchicalZMapSampler, float4(asfloat(r0.yzyy).xy, 0.0f, (0.0f).xxxx.x)).xyzw)).xyzw;
                        precise float4 fxo_shader_fxo_precise_1050 = mad(float4(g_screen.x, g_screen.y, g_screen.z, g_screen.w).zwzw, float4(1.0f, 1.0f, -1.0f, -1.0f), v2.xyxy);
                        r2.xyzw = asuint((fxo_shader_fxo_precise_1050)).xyzw;
                        r3.xyzw = asuint((saturate(asfloat(r2.zwxw)))).xyzw;
                        r2.xyzw = asuint((saturate(asfloat(r2.zyxy)))).xyzw;
                        precise float4 fxo_shader_fxo_precise_1358 = asfloat(r3.xyzw) * float4(g_DRRParams.x, g_DRRParams.y, g_DRRParams.z, g_DRRParams.w).xyxy;
                        r4.xyzw = asuint((fxo_shader_fxo_precise_1358)).xyzw;
                        precise float4 fxo_shader_fxo_precise_1537 = asfloat(r3.xyzw) * float4(g_halfResTextureDRRParams.x, g_halfResTextureDRRParams.y, g_halfResTextureDRRParams.z, g_halfResTextureDRRParams.w).xyxy;
                        r3.xyzw = asuint((fxo_shader_fxo_precise_1537)).xyzw;
                        r5.xyzw = asuint((tex2Dlod(g_hierarchicalZMapSampler, float4(asfloat(r4.xyxx).xy, 0.0f, (1.0f).xxxx.x)).xyzw)).xyzw;
                        r4.xyzw = asuint((tex2Dlod(g_hierarchicalZMapSampler, float4(asfloat(r4.zwzz).xy, 0.0f, (1.0f).xxxx.x)).xyzw)).xyzw;
                        r4.y = asuint((abs(asfloat(r4.xxxx)))).y;
                        r4.x = asuint((abs(asfloat(r5.xxxx)))).x;
                        precise float4 fxo_shader_fxo_precise_2106 = asfloat(r2.xyzw) * float4(g_DRRParams.x, g_DRRParams.y, g_DRRParams.z, g_DRRParams.w).xyxy;
                        r5.xyzw = asuint((fxo_shader_fxo_precise_2106)).xyzw;
                        precise float4 fxo_shader_fxo_precise_2285 = asfloat(r2.xyzw) * float4(g_halfResTextureDRRParams.x, g_halfResTextureDRRParams.y, g_halfResTextureDRRParams.z, g_halfResTextureDRRParams.w).xyxy;
                        r2.xyzw = asuint((fxo_shader_fxo_precise_2285)).xyzw;
                        r6.xyzw = asuint((tex2Dlod(g_hierarchicalZMapSampler, float4(asfloat(r5.xyxx).xy, 0.0f, (1.0f).xxxx.x)).xyzw)).xyzw;
                        r5.xyzw = asuint((tex2Dlod(g_hierarchicalZMapSampler, float4(asfloat(r5.zwzz).xy, 0.0f, (1.0f).xxxx.x)).xyzw)).xyzw;
                        r4.w = asuint((abs(asfloat(r5.xxxx)))).w;
                        r4.z = asuint((abs(asfloat(r6.xxxx)))).z;
                        precise float4 fxo_shader_fxo_precise_2854 = abs(asfloat(r1.xxxx)) + (-asfloat(r4.xyzw));
                        r1.xyzw = asuint((fxo_shader_fxo_precise_2854)).xyzw;
                        precise float4 fxo_shader_fxo_precise_2986 = abs(asfloat(r1.xyzw)) + float4(1e-07f, 1e-07f, 1e-07f, 1e-07f);
                        r1.xyzw = asuint((fxo_shader_fxo_precise_2986)).xyzw;
                        precise float4 fxo_shader_fxo_precise_3129 = float4(1.0f, 1.0f, 1.0f, 1.0f) / asfloat(r1.xyzw);
                        r1.xyzw = asuint((fxo_shader_fxo_precise_3129)).xyzw;
                        precise float4 fxo_shader_fxo_precise_3267 = asfloat(r1.xyzw) * fxo_icb_51[asuint((asfloat(r0.xxxx)).x)].xyzw;
                        r0.xyzw = asuint((fxo_shader_fxo_precise_3267)).xyzw;
                        r1.x = asuint((dot(asfloat(r0.xyzw).xyzw, float4(1.0f, 1.0f, 1.0f, 1.0f).xyzw).xxxx)).x;
                        r4.xyzw = asuint((tex2Dlod(g_halfResTexturePOINTSampler, float4(asfloat(r3.xyxx).xy, 0.0f, (0.0f).xxxx.x)).yxzw)).xyzw;
                        r3.xyzw = asuint((tex2Dlod(g_halfResTexturePOINTSampler, float4(asfloat(r3.zwzz).xy, 0.0f, (0.0f).xxxx.x)).xzyw)).xyzw;
                        r5.x = asuint((asfloat(r4.yyyy))).x;
                        r5.y = asuint((asfloat(r3.xxxx))).y;
                        r6.xyzw = asuint((tex2Dlod(g_halfResTexturePOINTSampler, float4(asfloat(r2.xyxx).xy, 0.0f, (0.0f).xxxx.x)).xyzw)).xyzw;
                        r2.xyzw = asuint((tex2Dlod(g_halfResTexturePOINTSampler, float4(asfloat(r2.zwzz).xy, 0.0f, (0.0f).xxxx.x)).xyzw)).xyzw;
                        r5.z = asuint((asfloat(r6.xxxx))).z;
                        r5.w = asuint((asfloat(r2.xxxx))).w;
                        precise float4 fxo_shader_fxo_precise_4173 = asfloat(r0.xyzw) * asfloat(r5.xyzw);
                        r5.xyzw = asuint((fxo_shader_fxo_precise_4173)).xyzw;
                        r5.x = asuint((dot(asfloat(r5.xyzw).xyzw, float4(1.0f, 1.0f, 1.0f, 1.0f).xyzw).xxxx)).x;
                        r3.x = asuint((asfloat(r4.zzzz))).x;
                        r4.y = asuint((asfloat(r3.zzzz))).y;
                        r4.z = asuint((asfloat(r6.yyyy))).z;
                        r3.z = asuint((asfloat(r6.zzzz))).z;
                        r4.w = asuint((asfloat(r2.yyyy))).w;
                        r3.w = asuint((asfloat(r2.zzzz))).w;
                        precise float4 fxo_shader_fxo_precise_4636 = asfloat(r0.xyzw) * asfloat(r3.xyzw);
                        r2.xyzw = asuint((fxo_shader_fxo_precise_4636)).xyzw;
                        precise float4 fxo_shader_fxo_precise_4760 = asfloat(r0.xyzw) * asfloat(r4.xyzw);
                        r0.xyzw = asuint((fxo_shader_fxo_precise_4760)).xyzw;
                        r5.y = asuint((dot(asfloat(r0.xyzw).xyzw, float4(1.0f, 1.0f, 1.0f, 1.0f).xyzw).xxxx)).y;
                        r5.z = asuint((dot(asfloat(r2.xyzw).xyzw, float4(1.0f, 1.0f, 1.0f, 1.0f).xyzw).xxxx)).z;
                        r5.w = asuint(((0.0f).xxxx)).w;
                        precise float4 fxo_shader_fxo_precise_5106 = asfloat(r5.xyzw) / asfloat(r1.xxxx);
                        o0.xyzw = (fxo_shader_fxo_precise_5106).xyzw;
                    }
                    else {
                        uint4 r1 = 0u;
                        uint4 r2 = 0u;
                        uint4 r3 = 0u;
                        uint4 r4 = 0u;
                        uint4 r5 = 0u;
                        uint4 r6 = 0u;
                        uint4 r7 = 0u;
                        static const float4 fxo_icb_52[4] =
                        {
                            asfloat(uint4(1058013184u, 1044381696u, 1044381696u, 1031798784u)),
                            asfloat(uint4(1044381696u, 1058013184u, 1031798784u, 1044381696u)),
                            asfloat(uint4(1044381696u, 1031798784u, 1058013184u, 1044381696u)),
                            asfloat(uint4(1031798784u, 1044381696u, 1044381696u, 1058013184u))
                        };

                        v0.xyzw = input.sv_position0;
                        v1.xyz = input.texcoord0;
                        v2.xy = input.texcoord1;

                        precise float4 fxo_shader_fxo_precise_0 = mad(v2.xyxx, float4(g_screen.x, g_screen.y, g_screen.z, g_screen.w).xyxx, float4(1.0f, 1.0f, 0.0f, 0.0f));
                        r0.xy = asuint((fxo_shader_fxo_precise_0)).xy;
                        precise float4 fxo_shader_fxo_precise_180 = asfloat(r0.xyxx) * float4(0.5f, 0.5f, 0.0f, 0.0f);
                        r0.xy = asuint((fxo_shader_fxo_precise_180)).xy;
                        r0.xy = asuint((frac(asfloat(r0.xyxx)))).xy;
                        precise float4 fxo_shader_fxo_precise_357 = asfloat(r0.xyxx) + asfloat(r0.xyxx);
                        r0.xy = asuint((fxo_shader_fxo_precise_357)).xy;
                        r0.xy = asuint((floor(asfloat(r0.xyxx)))).xy;
                        precise float4 fxo_shader_fxo_precise_525 = mad(asfloat(r0.yyyy), (2.0f).xxxx, asfloat(r0.xxxx));
                        r0.x = asuint((fxo_shader_fxo_precise_525)).x;
                        r0.x = asuint((asfloat(int4(asfloat(r0.xxxx))))).x;
                        r0.yz = asuint((saturate(v2.xxyx))).yz;
                        precise float4 fxo_shader_fxo_precise_757 = asfloat(r0.yyzy) * float4(g_DRRParams.x, g_DRRParams.y, g_DRRParams.z, g_DRRParams.w).xxyx;
                        r0.yz = asuint((fxo_shader_fxo_precise_757)).yz;
                        r1.xyzw = asuint((tex2Dlod(g_hierarchicalZMapSampler, float4(asfloat(r0.yzyy).xy, 0.0f, (0.0f).xxxx.x)).xyzw)).xyzw;
                        precise float4 fxo_shader_fxo_precise_1050 = mad(float4(g_screen.x, g_screen.y, g_screen.z, g_screen.w).zwzw, float4(1.0f, 1.0f, -1.0f, -1.0f), v2.xyxy);
                        r2.xyzw = asuint((fxo_shader_fxo_precise_1050)).xyzw;
                        r3.xyzw = asuint((saturate(asfloat(r2.zwxw)))).xyzw;
                        r2.xyzw = asuint((saturate(asfloat(r2.zyxy)))).xyzw;
                        precise float4 fxo_shader_fxo_precise_1358 = asfloat(r3.xyzw) * float4(g_DRRParams.x, g_DRRParams.y, g_DRRParams.z, g_DRRParams.w).xyxy;
                        r4.xyzw = asuint((fxo_shader_fxo_precise_1358)).xyzw;
                        precise float4 fxo_shader_fxo_precise_1537 = asfloat(r3.xyzw) * float4(g_halfResTextureDRRParams.x, g_halfResTextureDRRParams.y, g_halfResTextureDRRParams.z, g_halfResTextureDRRParams.w).xyxy;
                        r3.xyzw = asuint((fxo_shader_fxo_precise_1537)).xyzw;
                        r5.xyzw = asuint((tex2Dlod(g_hierarchicalZMapSampler, float4(asfloat(r4.xyxx).xy, 0.0f, (1.0f).xxxx.x)).xyzw)).xyzw;
                        r4.xyzw = asuint((tex2Dlod(g_hierarchicalZMapSampler, float4(asfloat(r4.zwzz).xy, 0.0f, (1.0f).xxxx.x)).xyzw)).xyzw;
                        r4.y = asuint((abs(asfloat(r4.xxxx)))).y;
                        r4.x = asuint((abs(asfloat(r5.xxxx)))).x;
                        precise float4 fxo_shader_fxo_precise_2106 = asfloat(r2.xyzw) * float4(g_DRRParams.x, g_DRRParams.y, g_DRRParams.z, g_DRRParams.w).xyxy;
                        r5.xyzw = asuint((fxo_shader_fxo_precise_2106)).xyzw;
                        precise float4 fxo_shader_fxo_precise_2285 = asfloat(r2.xyzw) * float4(g_halfResTextureDRRParams.x, g_halfResTextureDRRParams.y, g_halfResTextureDRRParams.z, g_halfResTextureDRRParams.w).xyxy;
                        r2.xyzw = asuint((fxo_shader_fxo_precise_2285)).xyzw;
                        r6.xyzw = asuint((tex2Dlod(g_hierarchicalZMapSampler, float4(asfloat(r5.xyxx).xy, 0.0f, (1.0f).xxxx.x)).xyzw)).xyzw;
                        r5.xyzw = asuint((tex2Dlod(g_hierarchicalZMapSampler, float4(asfloat(r5.zwzz).xy, 0.0f, (1.0f).xxxx.x)).xyzw)).xyzw;
                        r4.w = asuint((abs(asfloat(r5.xxxx)))).w;
                        r4.z = asuint((abs(asfloat(r6.xxxx)))).z;
                        precise float4 fxo_shader_fxo_precise_2854 = abs(asfloat(r1.xxxx)) + (-asfloat(r4.xyzw));
                        r1.xyzw = asuint((fxo_shader_fxo_precise_2854)).xyzw;
                        precise float4 fxo_shader_fxo_precise_2986 = abs(asfloat(r1.xyzw)) + float4(1e-07f, 1e-07f, 1e-07f, 1e-07f);
                        r1.xyzw = asuint((fxo_shader_fxo_precise_2986)).xyzw;
                        precise float4 fxo_shader_fxo_precise_3129 = float4(1.0f, 1.0f, 1.0f, 1.0f) / asfloat(r1.xyzw);
                        r1.xyzw = asuint((fxo_shader_fxo_precise_3129)).xyzw;
                        precise float4 fxo_shader_fxo_precise_3267 = asfloat(r1.xyzw) * fxo_icb_52[asuint((asfloat(r0.xxxx)).x)].xyzw;
                        r0.xyzw = asuint((fxo_shader_fxo_precise_3267)).xyzw;
                        r1.x = asuint((dot(asfloat(r0.xyzw).xyzw, float4(1.0f, 1.0f, 1.0f, 1.0f).xyzw).xxxx)).x;
                        r4.xyzw = asuint((tex2Dlod(g_halfResTexturePOINTSampler, float4(asfloat(r3.xyxx).xy, 0.0f, (0.0f).xxxx.x)).xyzw)).xyzw;
                        r3.xyzw = asuint((tex2Dlod(g_halfResTexturePOINTSampler, float4(asfloat(r3.zwzz).xy, 0.0f, (0.0f).xxxx.x)).xzyw)).xyzw;
                        r5.x = asuint((asfloat(r4.xxxx))).x;
                        r5.y = asuint((asfloat(r3.xxxx))).y;
                        r6.xyzw = asuint((tex2Dlod(g_halfResTexturePOINTSampler, float4(asfloat(r2.xyxx).xy, 0.0f, (0.0f).xxxx.x)).xywz)).xyzw;
                        r2.xyzw = asuint((tex2Dlod(g_halfResTexturePOINTSampler, float4(asfloat(r2.zwzz).xy, 0.0f, (0.0f).xxxx.x)).xyzw)).xyzw;
                        r5.z = asuint((asfloat(r6.xxxx))).z;
                        r5.w = asuint((asfloat(r2.xxxx))).w;
                        precise float4 fxo_shader_fxo_precise_4173 = asfloat(r0.xyzw) * asfloat(r5.xyzw);
                        r5.xyzw = asuint((fxo_shader_fxo_precise_4173)).xyzw;
                        r5.x = asuint((dot(asfloat(r5.xyzw).xyzw, float4(1.0f, 1.0f, 1.0f, 1.0f).xyzw).xxxx)).x;
                        r7.x = asuint((asfloat(r4.yyyy))).x;
                        r7.y = asuint((asfloat(r3.zzzz))).y;
                        r7.z = asuint((asfloat(r6.yyyy))).z;
                        r7.w = asuint((asfloat(r2.yyyy))).w;
                        precise float4 fxo_shader_fxo_precise_4554 = asfloat(r0.xyzw) * asfloat(r7.xyzw);
                        r7.xyzw = asuint((fxo_shader_fxo_precise_4554)).xyzw;
                        r5.y = asuint((dot(asfloat(r7.xyzw).xyzw, float4(1.0f, 1.0f, 1.0f, 1.0f).xyzw).xxxx)).y;
                        r3.x = asuint((asfloat(r4.zzzz))).x;
                        r6.x = asuint((asfloat(r4.wwww))).x;
                        r6.y = asuint((asfloat(r3.wwww))).y;
                        r3.z = asuint((asfloat(r6.wwww))).z;
                        r3.w = asuint((asfloat(r2.zzzz))).w;
                        r6.w = asuint((asfloat(r2.wwww))).w;
                        precise float4 fxo_shader_fxo_precise_5017 = asfloat(r0.xyzw) * asfloat(r6.xyzw);
                        r2.xyzw = asuint((fxo_shader_fxo_precise_5017)).xyzw;
                        precise float4 fxo_shader_fxo_precise_5141 = asfloat(r0.xyzw) * asfloat(r3.xyzw);
                        r0.xyzw = asuint((fxo_shader_fxo_precise_5141)).xyzw;
                        r5.z = asuint((dot(asfloat(r0.xyzw).xyzw, float4(1.0f, 1.0f, 1.0f, 1.0f).xyzw).xxxx)).z;
                        r5.w = asuint((dot(asfloat(r2.xyzw).xyzw, float4(1.0f, 1.0f, 1.0f, 1.0f).xyzw).xxxx)).w;
                        precise float4 fxo_shader_fxo_precise_5451 = asfloat(r5.xyzw) / asfloat(r1.xxxx);
                        o0.xyzw = (fxo_shader_fxo_precise_5451).xyzw;
                    }
                }
            }
            else {
                if (fxo_selection1 == true) {
                    if (fxo_selection0 == 0) {
                        uint4 r1 = 0u;
                        uint4 r2 = 0u;
                        uint4 r3 = 0u;
                        uint4 r4 = 0u;
                        uint4 r5 = 0u;

                        v0.xyzw = input.sv_position0;
                        v1.xyz = input.texcoord0;
                        v2.xy = input.texcoord1;

                        r0.xy = asuint((saturate(v2.xyxx))).xy;
                        precise float4 fxo_shader_fxo_precise_44 = asfloat(r0.xyxx) * float4(g_DRRParams.x, g_DRRParams.y, g_DRRParams.z, g_DRRParams.w).xyxx;
                        r0.xy = asuint((fxo_shader_fxo_precise_44)).xy;
                        r0.xyzw = asuint((tex2Dlod(g_hierarchicalZMapSampler, float4(asfloat(r0.xyxx).xy, 0.0f, (0.0f).xxxx.x)).xyzw)).xyzw;
                        precise float4 fxo_shader_fxo_precise_335 = mad(float4(g_screen.x, g_screen.y, g_screen.z, g_screen.w).zwzw, float4(1.0f, 1.0f, -1.0f, -1.0f), v2.xyxy);
                        r1.xyzw = asuint((fxo_shader_fxo_precise_335)).xyzw;
                        r2.xyzw = asuint((saturate(asfloat(r1.zwxw)))).xyzw;
                        r1.xyzw = asuint((saturate(asfloat(r1.zyxy)))).xyzw;
                        precise float4 fxo_shader_fxo_precise_637 = asfloat(r2.xyzw) * float4(g_DRRParams.x, g_DRRParams.y, g_DRRParams.z, g_DRRParams.w).xyxy;
                        r3.xyzw = asuint((fxo_shader_fxo_precise_637)).xyzw;
                        precise float4 fxo_shader_fxo_precise_814 = asfloat(r2.xyzw) * float4(g_halfResTextureDRRParams.x, g_halfResTextureDRRParams.y, g_halfResTextureDRRParams.z, g_halfResTextureDRRParams.w).xyxy;
                        r2.xyzw = asuint((fxo_shader_fxo_precise_814)).xyzw;
                        r4.xyzw = asuint((tex2Dlod(g_hierarchicalZMapSampler, float4(asfloat(r3.xyxx).xy, 0.0f, (1.0f).xxxx.x)).xyzw)).xyzw;
                        r3.xyzw = asuint((tex2Dlod(g_hierarchicalZMapSampler, float4(asfloat(r3.zwzz).xy, 0.0f, (1.0f).xxxx.x)).xyzw)).xyzw;
                        r3.y = asuint((abs(asfloat(r3.xxxx)))).y;
                        r3.x = asuint((abs(asfloat(r4.xxxx)))).x;
                        precise float4 fxo_shader_fxo_precise_1379 = asfloat(r1.xyzw) * float4(g_DRRParams.x, g_DRRParams.y, g_DRRParams.z, g_DRRParams.w).xyxy;
                        r4.xyzw = asuint((fxo_shader_fxo_precise_1379)).xyzw;
                        precise float4 fxo_shader_fxo_precise_1558 = asfloat(r1.xyzw) * float4(g_halfResTextureDRRParams.x, g_halfResTextureDRRParams.y, g_halfResTextureDRRParams.z, g_halfResTextureDRRParams.w).xyxy;
                        r1.xyzw = asuint((fxo_shader_fxo_precise_1558)).xyzw;
                        r5.xyzw = asuint((tex2Dlod(g_hierarchicalZMapSampler, float4(asfloat(r4.xyxx).xy, 0.0f, (1.0f).xxxx.x)).xyzw)).xyzw;
                        r4.xyzw = asuint((tex2Dlod(g_hierarchicalZMapSampler, float4(asfloat(r4.zwzz).xy, 0.0f, (1.0f).xxxx.x)).xyzw)).xyzw;
                        r3.w = asuint((abs(asfloat(r4.xxxx)))).w;
                        r3.z = asuint((abs(asfloat(r5.xxxx)))).z;
                        precise float4 fxo_shader_fxo_precise_2125 = abs(asfloat(r0.xxxx)) + (-asfloat(r3.xyzw));
                        r0.xyzw = asuint((fxo_shader_fxo_precise_2125)).xyzw;
                        precise float4 fxo_shader_fxo_precise_2257 = abs(asfloat(r0.xyzw)) + float4(1e-07f, 1e-07f, 1e-07f, 1e-07f);
                        r0.xyzw = asuint((fxo_shader_fxo_precise_2257)).xyzw;
                        precise float4 fxo_shader_fxo_precise_2399 = float4(1.0f, 1.0f, 1.0f, 1.0f) / asfloat(r0.xyzw);
                        r0.xyzw = asuint((fxo_shader_fxo_precise_2399)).xyzw;
                        r3.xyzw = asuint((tex2Dlod(g_halfResTexturePOINTSampler, float4(asfloat(r2.xyxx).xy, 0.0f, (0.0f).xxxx.x)).xyzw)).xyzw;
                        r2.xyzw = asuint((tex2Dlod(g_halfResTexturePOINTSampler, float4(asfloat(r2.zwzz).xy, 0.0f, (0.0f).xxxx.x)).xyzw)).xyzw;
                        r3.y = asuint((asfloat(r2.xxxx))).y;
                        r2.xyzw = asuint((tex2Dlod(g_halfResTexturePOINTSampler, float4(asfloat(r1.xyxx).xy, 0.0f, (0.0f).xxxx.x)).xyzw)).xyzw;
                        r1.xyzw = asuint((tex2Dlod(g_halfResTexturePOINTSampler, float4(asfloat(r1.zwzz).xy, 0.0f, (0.0f).xxxx.x)).xyzw)).xyzw;
                        r3.w = asuint((asfloat(r1.xxxx))).w;
                        r3.z = asuint((asfloat(r2.xxxx))).z;
                        precise float4 fxo_shader_fxo_precise_3156 = asfloat(r0.xyzw) * asfloat(r3.xyzw);
                        r1.xyzw = asuint((fxo_shader_fxo_precise_3156)).xyzw;
                        r0.x = asuint((dot(asfloat(r0.xyzw).xyzw, float4(1.0f, 1.0f, 1.0f, 1.0f).xyzw).xxxx)).x;
                        r0.y = asuint((dot(asfloat(r1.xyzw).xyzw, float4(1.0f, 1.0f, 1.0f, 1.0f).xyzw).xxxx)).y;
                    }
                    else if (fxo_selection0 == 1) {
                        uint4 r1 = 0u;
                        uint4 r2 = 0u;
                        uint4 r3 = 0u;
                        uint4 r4 = 0u;
                        uint4 r5 = 0u;

                        v0.xyzw = input.sv_position0;
                        v1.xyz = input.texcoord0;
                        v2.xy = input.texcoord1;

                        r0.xy = asuint((saturate(v2.xyxx))).xy;
                        precise float4 fxo_shader_fxo_precise_44 = asfloat(r0.xyxx) * float4(g_DRRParams.x, g_DRRParams.y, g_DRRParams.z, g_DRRParams.w).xyxx;
                        r0.xy = asuint((fxo_shader_fxo_precise_44)).xy;
                        r0.xyzw = asuint((tex2Dlod(g_hierarchicalZMapSampler, float4(asfloat(r0.xyxx).xy, 0.0f, (0.0f).xxxx.x)).xyzw)).xyzw;
                        precise float4 fxo_shader_fxo_precise_335 = mad(float4(g_screen.x, g_screen.y, g_screen.z, g_screen.w).zwzw, float4(1.0f, 1.0f, -1.0f, -1.0f), v2.xyxy);
                        r1.xyzw = asuint((fxo_shader_fxo_precise_335)).xyzw;
                        r2.xyzw = asuint((saturate(asfloat(r1.zwxw)))).xyzw;
                        r1.xyzw = asuint((saturate(asfloat(r1.zyxy)))).xyzw;
                        precise float4 fxo_shader_fxo_precise_637 = asfloat(r2.xyzw) * float4(g_DRRParams.x, g_DRRParams.y, g_DRRParams.z, g_DRRParams.w).xyxy;
                        r3.xyzw = asuint((fxo_shader_fxo_precise_637)).xyzw;
                        precise float4 fxo_shader_fxo_precise_814 = asfloat(r2.xyzw) * float4(g_halfResTextureDRRParams.x, g_halfResTextureDRRParams.y, g_halfResTextureDRRParams.z, g_halfResTextureDRRParams.w).xyxy;
                        r2.xyzw = asuint((fxo_shader_fxo_precise_814)).xyzw;
                        r4.xyzw = asuint((tex2Dlod(g_hierarchicalZMapSampler, float4(asfloat(r3.xyxx).xy, 0.0f, (1.0f).xxxx.x)).xyzw)).xyzw;
                        r3.xyzw = asuint((tex2Dlod(g_hierarchicalZMapSampler, float4(asfloat(r3.zwzz).xy, 0.0f, (1.0f).xxxx.x)).xyzw)).xyzw;
                        r3.y = asuint((abs(asfloat(r3.xxxx)))).y;
                        r3.x = asuint((abs(asfloat(r4.xxxx)))).x;
                        precise float4 fxo_shader_fxo_precise_1379 = asfloat(r1.xyzw) * float4(g_DRRParams.x, g_DRRParams.y, g_DRRParams.z, g_DRRParams.w).xyxy;
                        r4.xyzw = asuint((fxo_shader_fxo_precise_1379)).xyzw;
                        precise float4 fxo_shader_fxo_precise_1558 = asfloat(r1.xyzw) * float4(g_halfResTextureDRRParams.x, g_halfResTextureDRRParams.y, g_halfResTextureDRRParams.z, g_halfResTextureDRRParams.w).xyxy;
                        r1.xyzw = asuint((fxo_shader_fxo_precise_1558)).xyzw;
                        r5.xyzw = asuint((tex2Dlod(g_hierarchicalZMapSampler, float4(asfloat(r4.xyxx).xy, 0.0f, (1.0f).xxxx.x)).xyzw)).xyzw;
                        r4.xyzw = asuint((tex2Dlod(g_hierarchicalZMapSampler, float4(asfloat(r4.zwzz).xy, 0.0f, (1.0f).xxxx.x)).xyzw)).xyzw;
                        r3.w = asuint((abs(asfloat(r4.xxxx)))).w;
                        r3.z = asuint((abs(asfloat(r5.xxxx)))).z;
                        precise float4 fxo_shader_fxo_precise_2125 = abs(asfloat(r0.xxxx)) + (-asfloat(r3.xyzw));
                        r0.xyzw = asuint((fxo_shader_fxo_precise_2125)).xyzw;
                        precise float4 fxo_shader_fxo_precise_2257 = abs(asfloat(r0.xyzw)) + float4(1e-07f, 1e-07f, 1e-07f, 1e-07f);
                        r0.xyzw = asuint((fxo_shader_fxo_precise_2257)).xyzw;
                        precise float4 fxo_shader_fxo_precise_2399 = float4(1.0f, 1.0f, 1.0f, 1.0f) / asfloat(r0.xyzw);
                        r0.xyzw = asuint((fxo_shader_fxo_precise_2399)).xyzw;
                        r3.xyzw = asuint((tex2Dlod(g_halfResTexturePOINTSampler, float4(asfloat(r2.xyxx).xy, 0.0f, (0.0f).xxxx.x)).yxzw)).xyzw;
                        r2.xyzw = asuint((tex2Dlod(g_halfResTexturePOINTSampler, float4(asfloat(r2.zwzz).xy, 0.0f, (0.0f).xxxx.x)).xyzw)).xyzw;
                        r4.x = asuint((asfloat(r3.yyyy))).x;
                        r4.y = asuint((asfloat(r2.xxxx))).y;
                        r3.y = asuint((asfloat(r2.yyyy))).y;
                        r2.xyzw = asuint((tex2Dlod(g_halfResTexturePOINTSampler, float4(asfloat(r1.xyxx).xy, 0.0f, (0.0f).xxxx.x)).xyzw)).xyzw;
                        r1.xyzw = asuint((tex2Dlod(g_halfResTexturePOINTSampler, float4(asfloat(r1.zwzz).xy, 0.0f, (0.0f).xxxx.x)).xyzw)).xyzw;
                        r4.z = asuint((asfloat(r2.xxxx))).z;
                        r3.z = asuint((asfloat(r2.yyyy))).z;
                        r4.w = asuint((asfloat(r1.xxxx))).w;
                        r3.w = asuint((asfloat(r1.yyyy))).w;
                        precise float4 fxo_shader_fxo_precise_3320 = asfloat(r0.xyzw) * asfloat(r3.xyzw);
                        r1.xyzw = asuint((fxo_shader_fxo_precise_3320)).xyzw;
                        r1.y = asuint((dot(asfloat(r1.xyzw).xyzw, float4(1.0f, 1.0f, 1.0f, 1.0f).xyzw).xxxx)).y;
                        precise float4 fxo_shader_fxo_precise_3537 = asfloat(r0.xyzw) * asfloat(r4.xyzw);
                        r2.xyzw = asuint((fxo_shader_fxo_precise_3537)).xyzw;
                        r0.x = asuint((dot(asfloat(r0.xyzw).xyzw, float4(1.0f, 1.0f, 1.0f, 1.0f).xyzw).xxxx)).x;
                        r1.x = asuint((dot(asfloat(r2.xyzw).xyzw, float4(1.0f, 1.0f, 1.0f, 1.0f).xyzw).xxxx)).x;
                        r1.zw = asuint((float4(0.0f, 0.0f, 0.0f, 0.0f))).zw;
                        precise float4 fxo_shader_fxo_precise_3904 = asfloat(r1.xyzw) / asfloat(r0.xxxx);
                        o0.xyzw = (fxo_shader_fxo_precise_3904).xyzw;
                    }
                    else if (fxo_selection0 == 2) {
                        uint4 r1 = 0u;
                        uint4 r2 = 0u;
                        uint4 r3 = 0u;
                        uint4 r4 = 0u;
                        uint4 r5 = 0u;
                        uint4 r6 = 0u;

                        v0.xyzw = input.sv_position0;
                        v1.xyz = input.texcoord0;
                        v2.xy = input.texcoord1;

                        r0.xy = asuint((saturate(v2.xyxx))).xy;
                        precise float4 fxo_shader_fxo_precise_44 = asfloat(r0.xyxx) * float4(g_DRRParams.x, g_DRRParams.y, g_DRRParams.z, g_DRRParams.w).xyxx;
                        r0.xy = asuint((fxo_shader_fxo_precise_44)).xy;
                        r0.xyzw = asuint((tex2Dlod(g_hierarchicalZMapSampler, float4(asfloat(r0.xyxx).xy, 0.0f, (0.0f).xxxx.x)).xyzw)).xyzw;
                        precise float4 fxo_shader_fxo_precise_335 = mad(float4(g_screen.x, g_screen.y, g_screen.z, g_screen.w).zwzw, float4(1.0f, 1.0f, -1.0f, -1.0f), v2.xyxy);
                        r1.xyzw = asuint((fxo_shader_fxo_precise_335)).xyzw;
                        r2.xyzw = asuint((saturate(asfloat(r1.zwxw)))).xyzw;
                        r1.xyzw = asuint((saturate(asfloat(r1.zyxy)))).xyzw;
                        precise float4 fxo_shader_fxo_precise_637 = asfloat(r2.xyzw) * float4(g_DRRParams.x, g_DRRParams.y, g_DRRParams.z, g_DRRParams.w).xyxy;
                        r3.xyzw = asuint((fxo_shader_fxo_precise_637)).xyzw;
                        precise float4 fxo_shader_fxo_precise_814 = asfloat(r2.xyzw) * float4(g_halfResTextureDRRParams.x, g_halfResTextureDRRParams.y, g_halfResTextureDRRParams.z, g_halfResTextureDRRParams.w).xyxy;
                        r2.xyzw = asuint((fxo_shader_fxo_precise_814)).xyzw;
                        r4.xyzw = asuint((tex2Dlod(g_hierarchicalZMapSampler, float4(asfloat(r3.xyxx).xy, 0.0f, (1.0f).xxxx.x)).xyzw)).xyzw;
                        r3.xyzw = asuint((tex2Dlod(g_hierarchicalZMapSampler, float4(asfloat(r3.zwzz).xy, 0.0f, (1.0f).xxxx.x)).xyzw)).xyzw;
                        r3.y = asuint((abs(asfloat(r3.xxxx)))).y;
                        r3.x = asuint((abs(asfloat(r4.xxxx)))).x;
                        precise float4 fxo_shader_fxo_precise_1379 = asfloat(r1.xyzw) * float4(g_DRRParams.x, g_DRRParams.y, g_DRRParams.z, g_DRRParams.w).xyxy;
                        r4.xyzw = asuint((fxo_shader_fxo_precise_1379)).xyzw;
                        precise float4 fxo_shader_fxo_precise_1558 = asfloat(r1.xyzw) * float4(g_halfResTextureDRRParams.x, g_halfResTextureDRRParams.y, g_halfResTextureDRRParams.z, g_halfResTextureDRRParams.w).xyxy;
                        r1.xyzw = asuint((fxo_shader_fxo_precise_1558)).xyzw;
                        r5.xyzw = asuint((tex2Dlod(g_hierarchicalZMapSampler, float4(asfloat(r4.xyxx).xy, 0.0f, (1.0f).xxxx.x)).xyzw)).xyzw;
                        r4.xyzw = asuint((tex2Dlod(g_hierarchicalZMapSampler, float4(asfloat(r4.zwzz).xy, 0.0f, (1.0f).xxxx.x)).xyzw)).xyzw;
                        r3.w = asuint((abs(asfloat(r4.xxxx)))).w;
                        r3.z = asuint((abs(asfloat(r5.xxxx)))).z;
                        precise float4 fxo_shader_fxo_precise_2125 = abs(asfloat(r0.xxxx)) + (-asfloat(r3.xyzw));
                        r0.xyzw = asuint((fxo_shader_fxo_precise_2125)).xyzw;
                        precise float4 fxo_shader_fxo_precise_2257 = abs(asfloat(r0.xyzw)) + float4(1e-07f, 1e-07f, 1e-07f, 1e-07f);
                        r0.xyzw = asuint((fxo_shader_fxo_precise_2257)).xyzw;
                        precise float4 fxo_shader_fxo_precise_2399 = float4(1.0f, 1.0f, 1.0f, 1.0f) / asfloat(r0.xyzw);
                        r0.xyzw = asuint((fxo_shader_fxo_precise_2399)).xyzw;
                        r3.x = asuint((dot(asfloat(r0.xyzw).xyzw, float4(1.0f, 1.0f, 1.0f, 1.0f).xyzw).xxxx)).x;
                        r4.xyzw = asuint((tex2Dlod(g_halfResTexturePOINTSampler, float4(asfloat(r2.xyxx).xy, 0.0f, (0.0f).xxxx.x)).yxzw)).xyzw;
                        r2.xyzw = asuint((tex2Dlod(g_halfResTexturePOINTSampler, float4(asfloat(r2.zwzz).xy, 0.0f, (0.0f).xxxx.x)).xzyw)).xyzw;
                        r5.x = asuint((asfloat(r4.yyyy))).x;
                        r5.y = asuint((asfloat(r2.xxxx))).y;
                        r6.xyzw = asuint((tex2Dlod(g_halfResTexturePOINTSampler, float4(asfloat(r1.xyxx).xy, 0.0f, (0.0f).xxxx.x)).xyzw)).xyzw;
                        r1.xyzw = asuint((tex2Dlod(g_halfResTexturePOINTSampler, float4(asfloat(r1.zwzz).xy, 0.0f, (0.0f).xxxx.x)).xyzw)).xyzw;
                        r5.z = asuint((asfloat(r6.xxxx))).z;
                        r5.w = asuint((asfloat(r1.xxxx))).w;
                        precise float4 fxo_shader_fxo_precise_3290 = asfloat(r0.xyzw) * asfloat(r5.xyzw);
                        r5.xyzw = asuint((fxo_shader_fxo_precise_3290)).xyzw;
                        r5.x = asuint((dot(asfloat(r5.xyzw).xyzw, float4(1.0f, 1.0f, 1.0f, 1.0f).xyzw).xxxx)).x;
                        r2.x = asuint((asfloat(r4.zzzz))).x;
                        r4.y = asuint((asfloat(r2.zzzz))).y;
                        r4.z = asuint((asfloat(r6.yyyy))).z;
                        r2.z = asuint((asfloat(r6.zzzz))).z;
                        r4.w = asuint((asfloat(r1.yyyy))).w;
                        r2.w = asuint((asfloat(r1.zzzz))).w;
                        precise float4 fxo_shader_fxo_precise_3753 = asfloat(r0.xyzw) * asfloat(r2.xyzw);
                        r1.xyzw = asuint((fxo_shader_fxo_precise_3753)).xyzw;
                        precise float4 fxo_shader_fxo_precise_3877 = asfloat(r0.xyzw) * asfloat(r4.xyzw);
                        r0.xyzw = asuint((fxo_shader_fxo_precise_3877)).xyzw;
                        r5.y = asuint((dot(asfloat(r0.xyzw).xyzw, float4(1.0f, 1.0f, 1.0f, 1.0f).xyzw).xxxx)).y;
                        r5.z = asuint((dot(asfloat(r1.xyzw).xyzw, float4(1.0f, 1.0f, 1.0f, 1.0f).xyzw).xxxx)).z;
                        r5.w = asuint(((0.0f).xxxx)).w;
                        precise float4 fxo_shader_fxo_precise_4223 = asfloat(r5.xyzw) / asfloat(r3.xxxx);
                        o0.xyzw = (fxo_shader_fxo_precise_4223).xyzw;
                    }
                    else {
                        uint4 r1 = 0u;
                        uint4 r2 = 0u;
                        uint4 r3 = 0u;
                        uint4 r4 = 0u;
                        uint4 r5 = 0u;
                        uint4 r6 = 0u;
                        uint4 r7 = 0u;

                        v0.xyzw = input.sv_position0;
                        v1.xyz = input.texcoord0;
                        v2.xy = input.texcoord1;

                        r0.xy = asuint((saturate(v2.xyxx))).xy;
                        precise float4 fxo_shader_fxo_precise_44 = asfloat(r0.xyxx) * float4(g_DRRParams.x, g_DRRParams.y, g_DRRParams.z, g_DRRParams.w).xyxx;
                        r0.xy = asuint((fxo_shader_fxo_precise_44)).xy;
                        r0.xyzw = asuint((tex2Dlod(g_hierarchicalZMapSampler, float4(asfloat(r0.xyxx).xy, 0.0f, (0.0f).xxxx.x)).xyzw)).xyzw;
                        precise float4 fxo_shader_fxo_precise_335 = mad(float4(g_screen.x, g_screen.y, g_screen.z, g_screen.w).zwzw, float4(1.0f, 1.0f, -1.0f, -1.0f), v2.xyxy);
                        r1.xyzw = asuint((fxo_shader_fxo_precise_335)).xyzw;
                        r2.xyzw = asuint((saturate(asfloat(r1.zwxw)))).xyzw;
                        r1.xyzw = asuint((saturate(asfloat(r1.zyxy)))).xyzw;
                        precise float4 fxo_shader_fxo_precise_637 = asfloat(r2.xyzw) * float4(g_DRRParams.x, g_DRRParams.y, g_DRRParams.z, g_DRRParams.w).xyxy;
                        r3.xyzw = asuint((fxo_shader_fxo_precise_637)).xyzw;
                        precise float4 fxo_shader_fxo_precise_814 = asfloat(r2.xyzw) * float4(g_halfResTextureDRRParams.x, g_halfResTextureDRRParams.y, g_halfResTextureDRRParams.z, g_halfResTextureDRRParams.w).xyxy;
                        r2.xyzw = asuint((fxo_shader_fxo_precise_814)).xyzw;
                        r4.xyzw = asuint((tex2Dlod(g_hierarchicalZMapSampler, float4(asfloat(r3.xyxx).xy, 0.0f, (1.0f).xxxx.x)).xyzw)).xyzw;
                        r3.xyzw = asuint((tex2Dlod(g_hierarchicalZMapSampler, float4(asfloat(r3.zwzz).xy, 0.0f, (1.0f).xxxx.x)).xyzw)).xyzw;
                        r3.y = asuint((abs(asfloat(r3.xxxx)))).y;
                        r3.x = asuint((abs(asfloat(r4.xxxx)))).x;
                        precise float4 fxo_shader_fxo_precise_1379 = asfloat(r1.xyzw) * float4(g_DRRParams.x, g_DRRParams.y, g_DRRParams.z, g_DRRParams.w).xyxy;
                        r4.xyzw = asuint((fxo_shader_fxo_precise_1379)).xyzw;
                        precise float4 fxo_shader_fxo_precise_1558 = asfloat(r1.xyzw) * float4(g_halfResTextureDRRParams.x, g_halfResTextureDRRParams.y, g_halfResTextureDRRParams.z, g_halfResTextureDRRParams.w).xyxy;
                        r1.xyzw = asuint((fxo_shader_fxo_precise_1558)).xyzw;
                        r5.xyzw = asuint((tex2Dlod(g_hierarchicalZMapSampler, float4(asfloat(r4.xyxx).xy, 0.0f, (1.0f).xxxx.x)).xyzw)).xyzw;
                        r4.xyzw = asuint((tex2Dlod(g_hierarchicalZMapSampler, float4(asfloat(r4.zwzz).xy, 0.0f, (1.0f).xxxx.x)).xyzw)).xyzw;
                        r3.w = asuint((abs(asfloat(r4.xxxx)))).w;
                        r3.z = asuint((abs(asfloat(r5.xxxx)))).z;
                        precise float4 fxo_shader_fxo_precise_2125 = abs(asfloat(r0.xxxx)) + (-asfloat(r3.xyzw));
                        r0.xyzw = asuint((fxo_shader_fxo_precise_2125)).xyzw;
                        precise float4 fxo_shader_fxo_precise_2257 = abs(asfloat(r0.xyzw)) + float4(1e-07f, 1e-07f, 1e-07f, 1e-07f);
                        r0.xyzw = asuint((fxo_shader_fxo_precise_2257)).xyzw;
                        precise float4 fxo_shader_fxo_precise_2399 = float4(1.0f, 1.0f, 1.0f, 1.0f) / asfloat(r0.xyzw);
                        r0.xyzw = asuint((fxo_shader_fxo_precise_2399)).xyzw;
                        r3.x = asuint((dot(asfloat(r0.xyzw).xyzw, float4(1.0f, 1.0f, 1.0f, 1.0f).xyzw).xxxx)).x;
                        r4.xyzw = asuint((tex2Dlod(g_halfResTexturePOINTSampler, float4(asfloat(r2.xyxx).xy, 0.0f, (0.0f).xxxx.x)).xyzw)).xyzw;
                        r2.xyzw = asuint((tex2Dlod(g_halfResTexturePOINTSampler, float4(asfloat(r2.zwzz).xy, 0.0f, (0.0f).xxxx.x)).xzyw)).xyzw;
                        r5.x = asuint((asfloat(r4.xxxx))).x;
                        r5.y = asuint((asfloat(r2.xxxx))).y;
                        r6.xyzw = asuint((tex2Dlod(g_halfResTexturePOINTSampler, float4(asfloat(r1.xyxx).xy, 0.0f, (0.0f).xxxx.x)).xywz)).xyzw;
                        r1.xyzw = asuint((tex2Dlod(g_halfResTexturePOINTSampler, float4(asfloat(r1.zwzz).xy, 0.0f, (0.0f).xxxx.x)).xyzw)).xyzw;
                        r5.z = asuint((asfloat(r6.xxxx))).z;
                        r5.w = asuint((asfloat(r1.xxxx))).w;
                        precise float4 fxo_shader_fxo_precise_3290 = asfloat(r0.xyzw) * asfloat(r5.xyzw);
                        r5.xyzw = asuint((fxo_shader_fxo_precise_3290)).xyzw;
                        r5.x = asuint((dot(asfloat(r5.xyzw).xyzw, float4(1.0f, 1.0f, 1.0f, 1.0f).xyzw).xxxx)).x;
                        r7.x = asuint((asfloat(r4.yyyy))).x;
                        r7.y = asuint((asfloat(r2.zzzz))).y;
                        r7.z = asuint((asfloat(r6.yyyy))).z;
                        r7.w = asuint((asfloat(r1.yyyy))).w;
                        precise float4 fxo_shader_fxo_precise_3671 = asfloat(r0.xyzw) * asfloat(r7.xyzw);
                        r7.xyzw = asuint((fxo_shader_fxo_precise_3671)).xyzw;
                        r5.y = asuint((dot(asfloat(r7.xyzw).xyzw, float4(1.0f, 1.0f, 1.0f, 1.0f).xyzw).xxxx)).y;
                        r2.x = asuint((asfloat(r4.zzzz))).x;
                        r6.x = asuint((asfloat(r4.wwww))).x;
                        r6.y = asuint((asfloat(r2.wwww))).y;
                        r2.z = asuint((asfloat(r6.wwww))).z;
                        r2.w = asuint((asfloat(r1.zzzz))).w;
                        r6.w = asuint((asfloat(r1.wwww))).w;
                        precise float4 fxo_shader_fxo_precise_4134 = asfloat(r0.xyzw) * asfloat(r6.xyzw);
                        r1.xyzw = asuint((fxo_shader_fxo_precise_4134)).xyzw;
                        precise float4 fxo_shader_fxo_precise_4258 = asfloat(r0.xyzw) * asfloat(r2.xyzw);
                        r0.xyzw = asuint((fxo_shader_fxo_precise_4258)).xyzw;
                        r5.z = asuint((dot(asfloat(r0.xyzw).xyzw, float4(1.0f, 1.0f, 1.0f, 1.0f).xyzw).xxxx)).z;
                        r5.w = asuint((dot(asfloat(r1.xyzw).xyzw, float4(1.0f, 1.0f, 1.0f, 1.0f).xyzw).xxxx)).w;
                        precise float4 fxo_shader_fxo_precise_4568 = asfloat(r5.xyzw) / asfloat(r3.xxxx);
                        o0.xyzw = (fxo_shader_fxo_precise_4568).xyzw;
                    }
                }
            }
        }
    }
    if (fxo_selection4 == true) {
        if (fxo_selection3 == true) {
            if (fxo_selection2 == true) {
                if (fxo_selection1 == true) {
                    if (fxo_selection0 == 0) {
                        precise float4 fxo_shader_fxo_precise_5600 = asfloat(r0.yyyy) / asfloat(r0.xxxx);
                        o0.x = (fxo_shader_fxo_precise_5600).x;
                        o0.yz = (float4(0.0f, 0.0f, 0.0f, 0.0f)).yz;
                    }
                }
                else {

                    v0.xyzw = input.sv_position0;
                    v1.xyz = input.texcoord0;
                    v2.xy = input.texcoord1;

                    precise float4 fxo_shader_fxo_precise_0 = (-float4(g_maskTextureDRRParams.x, g_maskTextureDRRParams.y, g_maskTextureDRRParams.z, g_maskTextureDRRParams.w).zwzz) + float4(1.0f, 1.0f, 0.0f, 0.0f);
                    r0.xy = asuint((fxo_shader_fxo_precise_0)).xy;
                    r0.xy = asuint((min(asfloat(r0.xyxx), v2.xyxx))).xy;
                    precise float4 fxo_shader_fxo_precise_283 = asfloat(r0.xyxx) * float4(g_maskTextureDRRParams.x, g_maskTextureDRRParams.y, g_maskTextureDRRParams.z, g_maskTextureDRRParams.w).xyxx;
                    r0.xy = asuint((fxo_shader_fxo_precise_283)).xy;
                    r0.xyzw = asuint((tex2Dlod(g_maskTextureLINEARSampler, float4(asfloat(r0.xyxx).xy, 0.0f, (0.0f).xxxx.x)).xyzw)).xyzw;
                    precise float4 fxo_shader_fxo_precise_621 = asfloat(r0.wwww) + (-0.01f).xxxx;
                    r0.x = asuint((fxo_shader_fxo_precise_621)).x;
                    r0.x = asuint((asfloat((asfloat(r0.xxxx) < (0.0f).xxxx) ? 0xffffffffu : 0u))).x;
                    if (asuint((asfloat(r0.xxxx)).x) != 0u) {
                        discard;
                    }
                    r0.xy = asuint((saturate(v2.xyxx))).xy;
                    precise float4 fxo_shader_fxo_precise_928 = asfloat(r0.xyxx) * float4(g_DRRParams.x, g_DRRParams.y, g_DRRParams.z, g_DRRParams.w).xyxx;
                    r0.xy = asuint((fxo_shader_fxo_precise_928)).xy;
                    r0.xyzw = asuint((tex2Dlod(g_hierarchicalZMapSampler, float4(asfloat(r0.xyxx).xy, 0.0f, (0.0f).xxxx.x)).xyzw)).xyzw;
                    precise float4 fxo_shader_fxo_precise_1221 = abs(asfloat(r0.xxxx)) * (4.0f).xxxx;
                    r0.x = asuint((fxo_shader_fxo_precise_1221)).x;
                    r0.x = asuint((min(asfloat(r0.xxxx), (1.0f).xxxx))).x;
                    r0.x = asuint((rsqrt(asfloat(r0.xxxx)))).x;
                    precise float4 fxo_shader_fxo_precise_1444 = float4(1.0f, 1.0f, 1.0f, 1.0f) / asfloat(r0.xxxx);
                    o0.w = (fxo_shader_fxo_precise_1444).w;
                    precise float4 fxo_shader_fxo_precise_1568 = (-float4(g_halfResTextureDRRParams.x, g_halfResTextureDRRParams.y, g_halfResTextureDRRParams.z, g_halfResTextureDRRParams.w).zwzz) + float4(1.0f, 1.0f, 0.0f, 0.0f);
                    r0.xy = asuint((fxo_shader_fxo_precise_1568)).xy;
                    r0.xy = asuint((min(asfloat(r0.xyxx), v2.xyxx))).xy;
                    precise float4 fxo_shader_fxo_precise_1873 = asfloat(r0.xyxx) * float4(g_halfResTextureDRRParams.x, g_halfResTextureDRRParams.y, g_halfResTextureDRRParams.z, g_halfResTextureDRRParams.w).xyxx;
                    r0.xy = asuint((fxo_shader_fxo_precise_1873)).xy;
                    r0.xyzw = asuint((tex2Dlod(g_halfResTextureLINEARSampler, float4(asfloat(r0.xyxx).xy, 0.0f, (0.0f).xxxx.x)).xyzw)).xyzw;
                    o0.xyz = (asfloat(r0.xyzx)).xyz;
                }
            }
            else {
                if (fxo_selection1 == true) {
                    if (fxo_selection0 == 0) {
                        precise float4 fxo_shader_fxo_precise_4714 = asfloat(r0.yyyy) / asfloat(r0.xxxx);
                        o0.x = (fxo_shader_fxo_precise_4714).x;
                        o0.yz = (float4(0.0f, 0.0f, 0.0f, 0.0f)).yz;
                    }
                }
                else {

                    v0.xyzw = input.sv_position0;
                    v1.xyz = input.texcoord0;
                    v2.xy = input.texcoord1;

                    precise float4 fxo_shader_fxo_precise_0 = (-float4(g_maskTextureDRRParams.x, g_maskTextureDRRParams.y, g_maskTextureDRRParams.z, g_maskTextureDRRParams.w).zwzz) + float4(1.0f, 1.0f, 0.0f, 0.0f);
                    r0.xy = asuint((fxo_shader_fxo_precise_0)).xy;
                    r0.xy = asuint((min(asfloat(r0.xyxx), v2.xyxx))).xy;
                    precise float4 fxo_shader_fxo_precise_283 = asfloat(r0.xyxx) * float4(g_maskTextureDRRParams.x, g_maskTextureDRRParams.y, g_maskTextureDRRParams.z, g_maskTextureDRRParams.w).xyxx;
                    r0.xy = asuint((fxo_shader_fxo_precise_283)).xy;
                    r0.xyzw = asuint((tex2Dlod(g_maskTextureLINEARSampler, float4(asfloat(r0.xyxx).xy, 0.0f, (0.0f).xxxx.x)).xyzw)).xyzw;
                    precise float4 fxo_shader_fxo_precise_621 = asfloat(r0.wwww) + (-0.01f).xxxx;
                    r0.x = asuint((fxo_shader_fxo_precise_621)).x;
                    r0.x = asuint((asfloat((asfloat(r0.xxxx) < (0.0f).xxxx) ? 0xffffffffu : 0u))).x;
                    if (asuint((asfloat(r0.xxxx)).x) != 0u) {
                        discard;
                    }
                    r0.xy = asuint((saturate(v2.xyxx))).xy;
                    precise float4 fxo_shader_fxo_precise_928 = asfloat(r0.xyxx) * float4(g_DRRParams.x, g_DRRParams.y, g_DRRParams.z, g_DRRParams.w).xyxx;
                    r0.xy = asuint((fxo_shader_fxo_precise_928)).xy;
                    r0.xyzw = asuint((tex2Dlod(g_hierarchicalZMapSampler, float4(asfloat(r0.xyxx).xy, 0.0f, (0.0f).xxxx.x)).xyzw)).xyzw;
                    precise float4 fxo_shader_fxo_precise_1221 = abs(asfloat(r0.xxxx)) * (4.0f).xxxx;
                    r0.x = asuint((fxo_shader_fxo_precise_1221)).x;
                    r0.x = asuint((min(asfloat(r0.xxxx), (1.0f).xxxx))).x;
                    r0.x = asuint((rsqrt(asfloat(r0.xxxx)))).x;
                    precise float4 fxo_shader_fxo_precise_1444 = float4(1.0f, 1.0f, 1.0f, 1.0f) / asfloat(r0.xxxx);
                    o0.w = (fxo_shader_fxo_precise_1444).w;
                    precise float4 fxo_shader_fxo_precise_1568 = (-float4(g_halfResTextureDRRParams.x, g_halfResTextureDRRParams.y, g_halfResTextureDRRParams.z, g_halfResTextureDRRParams.w).zwzz) + float4(1.0f, 1.0f, 0.0f, 0.0f);
                    r0.xy = asuint((fxo_shader_fxo_precise_1568)).xy;
                    r0.xy = asuint((min(asfloat(r0.xyxx), v2.xyxx))).xy;
                    precise float4 fxo_shader_fxo_precise_1873 = asfloat(r0.xyxx) * float4(g_halfResTextureDRRParams.x, g_halfResTextureDRRParams.y, g_halfResTextureDRRParams.z, g_halfResTextureDRRParams.w).xyxx;
                    r0.xy = asuint((fxo_shader_fxo_precise_1873)).xy;
                    r0.xyzw = asuint((tex2Dlod(g_halfResTextureLINEARSampler, float4(asfloat(r0.xyxx).xy, 0.0f, (0.0f).xxxx.x)).xyzw)).xyzw;
                    o0.xyz = (asfloat(r0.xyzx)).xyz;
                }
            }
        }
        else {
            if (fxo_selection2 == true) {
                if (fxo_selection1 == true) {
                    if (fxo_selection0 == 0) {
                        precise float4 fxo_shader_fxo_precise_4698 = asfloat(r0.yyyy) / asfloat(r0.xxxx);
                        o0.x = (fxo_shader_fxo_precise_4698).x;
                        o0.yz = (float4(0.0f, 0.0f, 0.0f, 0.0f)).yz;
                    }
                }
                else {

                    v0.xyzw = input.sv_position0;
                    v1.xyz = input.texcoord0;
                    v2.xy = input.texcoord1;

                    r0.xy = asuint((saturate(v2.xyxx))).xy;
                    precise float4 fxo_shader_fxo_precise_44 = asfloat(r0.xyxx) * float4(g_DRRParams.x, g_DRRParams.y, g_DRRParams.z, g_DRRParams.w).xyxx;
                    r0.xy = asuint((fxo_shader_fxo_precise_44)).xy;
                    r0.xyzw = asuint((tex2Dlod(g_hierarchicalZMapSampler, float4(asfloat(r0.xyxx).xy, 0.0f, (0.0f).xxxx.x)).xyzw)).xyzw;
                    precise float4 fxo_shader_fxo_precise_335 = abs(asfloat(r0.xxxx)) * (4.0f).xxxx;
                    r0.x = asuint((fxo_shader_fxo_precise_335)).x;
                    r0.x = asuint((min(asfloat(r0.xxxx), (1.0f).xxxx))).x;
                    r0.x = asuint((rsqrt(asfloat(r0.xxxx)))).x;
                    precise float4 fxo_shader_fxo_precise_556 = float4(1.0f, 1.0f, 1.0f, 1.0f) / asfloat(r0.xxxx);
                    o0.w = (fxo_shader_fxo_precise_556).w;
                    precise float4 fxo_shader_fxo_precise_674 = (-float4(g_halfResTextureDRRParams.x, g_halfResTextureDRRParams.y, g_halfResTextureDRRParams.z, g_halfResTextureDRRParams.w).zwzz) + float4(1.0f, 1.0f, 0.0f, 0.0f);
                    r0.xy = asuint((fxo_shader_fxo_precise_674)).xy;
                    r0.xy = asuint((min(asfloat(r0.xyxx), v2.xyxx))).xy;
                    precise float4 fxo_shader_fxo_precise_974 = asfloat(r0.xyxx) * float4(g_halfResTextureDRRParams.x, g_halfResTextureDRRParams.y, g_halfResTextureDRRParams.z, g_halfResTextureDRRParams.w).xyxx;
                    r0.xy = asuint((fxo_shader_fxo_precise_974)).xy;
                    r0.xyzw = asuint((tex2Dlod(g_halfResTextureLINEARSampler, float4(asfloat(r0.xyxx).xy, 0.0f, (0.0f).xxxx.x)).xyzw)).xyzw;
                    o0.xyz = (asfloat(r0.xyzx)).xyz;
                }
            }
            else {
                if (fxo_selection1 == true) {
                    if (fxo_selection0 == 0) {
                        precise float4 fxo_shader_fxo_precise_3815 = asfloat(r0.yyyy) / asfloat(r0.xxxx);
                        o0.x = (fxo_shader_fxo_precise_3815).x;
                        o0.yz = (float4(0.0f, 0.0f, 0.0f, 0.0f)).yz;
                    }
                }
                else {

                    v0.xyzw = input.sv_position0;
                    v1.xyz = input.texcoord0;
                    v2.xy = input.texcoord1;

                    r0.xy = asuint((saturate(v2.xyxx))).xy;
                    precise float4 fxo_shader_fxo_precise_44 = asfloat(r0.xyxx) * float4(g_DRRParams.x, g_DRRParams.y, g_DRRParams.z, g_DRRParams.w).xyxx;
                    r0.xy = asuint((fxo_shader_fxo_precise_44)).xy;
                    r0.xyzw = asuint((tex2Dlod(g_hierarchicalZMapSampler, float4(asfloat(r0.xyxx).xy, 0.0f, (0.0f).xxxx.x)).xyzw)).xyzw;
                    precise float4 fxo_shader_fxo_precise_335 = abs(asfloat(r0.xxxx)) * (4.0f).xxxx;
                    r0.x = asuint((fxo_shader_fxo_precise_335)).x;
                    r0.x = asuint((min(asfloat(r0.xxxx), (1.0f).xxxx))).x;
                    r0.x = asuint((rsqrt(asfloat(r0.xxxx)))).x;
                    precise float4 fxo_shader_fxo_precise_556 = float4(1.0f, 1.0f, 1.0f, 1.0f) / asfloat(r0.xxxx);
                    o0.w = (fxo_shader_fxo_precise_556).w;
                    precise float4 fxo_shader_fxo_precise_674 = (-float4(g_halfResTextureDRRParams.x, g_halfResTextureDRRParams.y, g_halfResTextureDRRParams.z, g_halfResTextureDRRParams.w).zwzz) + float4(1.0f, 1.0f, 0.0f, 0.0f);
                    r0.xy = asuint((fxo_shader_fxo_precise_674)).xy;
                    r0.xy = asuint((min(asfloat(r0.xyxx), v2.xyxx))).xy;
                    precise float4 fxo_shader_fxo_precise_974 = asfloat(r0.xyxx) * float4(g_halfResTextureDRRParams.x, g_halfResTextureDRRParams.y, g_halfResTextureDRRParams.z, g_halfResTextureDRRParams.w).xyxx;
                    r0.xy = asuint((fxo_shader_fxo_precise_974)).xy;
                    r0.xyzw = asuint((tex2Dlod(g_halfResTextureLINEARSampler, float4(asfloat(r0.xyxx).xy, 0.0f, (0.0f).xxxx.x)).xyzw)).xyzw;
                    o0.xyz = (asfloat(r0.xyzx)).xyz;
                }
            }
        }
    }
    else {
        if (fxo_selection3 == true) {
            if (fxo_selection2 == true) {
                if (fxo_selection1 == true) {
                    if (fxo_selection0 == 0) {
                        precise float4 fxo_shader_fxo_precise_5252 = asfloat(r0.yyyy) / asfloat(r0.xxxx);
                        o0.x = (fxo_shader_fxo_precise_5252).x;
                        o0.yzw = (float4(0.0f, 0.0f, 0.0f, 0.0f)).yzw;
                    }
                }
                else {

                    v0.xyzw = input.sv_position0;
                    v1.xyz = input.texcoord0;
                    v2.xy = input.texcoord1;

                    precise float4 fxo_shader_fxo_precise_0 = (-float4(g_maskTextureDRRParams.x, g_maskTextureDRRParams.y, g_maskTextureDRRParams.z, g_maskTextureDRRParams.w).zwzz) + float4(1.0f, 1.0f, 0.0f, 0.0f);
                    r0.xy = asuint((fxo_shader_fxo_precise_0)).xy;
                    r0.xy = asuint((min(asfloat(r0.xyxx), v2.xyxx))).xy;
                    precise float4 fxo_shader_fxo_precise_283 = asfloat(r0.xyxx) * float4(g_maskTextureDRRParams.x, g_maskTextureDRRParams.y, g_maskTextureDRRParams.z, g_maskTextureDRRParams.w).xyxx;
                    r0.xy = asuint((fxo_shader_fxo_precise_283)).xy;
                    r0.xyzw = asuint((tex2Dlod(g_maskTextureLINEARSampler, float4(asfloat(r0.xyxx).xy, 0.0f, (0.0f).xxxx.x)).xyzw)).xyzw;
                    precise float4 fxo_shader_fxo_precise_621 = asfloat(r0.wwww) + (-0.01f).xxxx;
                    r0.x = asuint((fxo_shader_fxo_precise_621)).x;
                    r0.x = asuint((asfloat((asfloat(r0.xxxx) < (0.0f).xxxx) ? 0xffffffffu : 0u))).x;
                    if (asuint((asfloat(r0.xxxx)).x) != 0u) {
                        discard;
                    }
                    precise float4 fxo_shader_fxo_precise_884 = (-float4(g_halfResTextureDRRParams.x, g_halfResTextureDRRParams.y, g_halfResTextureDRRParams.z, g_halfResTextureDRRParams.w).zwzz) + float4(1.0f, 1.0f, 0.0f, 0.0f);
                    r0.xy = asuint((fxo_shader_fxo_precise_884)).xy;
                    r0.xy = asuint((min(asfloat(r0.xyxx), v2.xyxx))).xy;
                    precise float4 fxo_shader_fxo_precise_1184 = asfloat(r0.xyxx) * float4(g_halfResTextureDRRParams.x, g_halfResTextureDRRParams.y, g_halfResTextureDRRParams.z, g_halfResTextureDRRParams.w).xyxx;
                    r0.xy = asuint((fxo_shader_fxo_precise_1184)).xy;
                    o0.xyzw = (tex2Dlod(g_halfResTextureLINEARSampler, float4(asfloat(r0.xyxx).xy, 0.0f, (0.0f).xxxx.x)).xyzw).xyzw;
                }
            }
            else {
                if (fxo_selection1 == true) {
                    if (fxo_selection0 == 0) {
                        precise float4 fxo_shader_fxo_precise_4365 = asfloat(r0.yyyy) / asfloat(r0.xxxx);
                        o0.x = (fxo_shader_fxo_precise_4365).x;
                        o0.yzw = (float4(0.0f, 0.0f, 0.0f, 0.0f)).yzw;
                    }
                }
                else {

                    v0.xyzw = input.sv_position0;
                    v1.xyz = input.texcoord0;
                    v2.xy = input.texcoord1;

                    precise float4 fxo_shader_fxo_precise_0 = (-float4(g_maskTextureDRRParams.x, g_maskTextureDRRParams.y, g_maskTextureDRRParams.z, g_maskTextureDRRParams.w).zwzz) + float4(1.0f, 1.0f, 0.0f, 0.0f);
                    r0.xy = asuint((fxo_shader_fxo_precise_0)).xy;
                    r0.xy = asuint((min(asfloat(r0.xyxx), v2.xyxx))).xy;
                    precise float4 fxo_shader_fxo_precise_283 = asfloat(r0.xyxx) * float4(g_maskTextureDRRParams.x, g_maskTextureDRRParams.y, g_maskTextureDRRParams.z, g_maskTextureDRRParams.w).xyxx;
                    r0.xy = asuint((fxo_shader_fxo_precise_283)).xy;
                    r0.xyzw = asuint((tex2Dlod(g_maskTextureLINEARSampler, float4(asfloat(r0.xyxx).xy, 0.0f, (0.0f).xxxx.x)).xyzw)).xyzw;
                    precise float4 fxo_shader_fxo_precise_621 = asfloat(r0.wwww) + (-0.01f).xxxx;
                    r0.x = asuint((fxo_shader_fxo_precise_621)).x;
                    r0.x = asuint((asfloat((asfloat(r0.xxxx) < (0.0f).xxxx) ? 0xffffffffu : 0u))).x;
                    if (asuint((asfloat(r0.xxxx)).x) != 0u) {
                        discard;
                    }
                    precise float4 fxo_shader_fxo_precise_884 = (-float4(g_halfResTextureDRRParams.x, g_halfResTextureDRRParams.y, g_halfResTextureDRRParams.z, g_halfResTextureDRRParams.w).zwzz) + float4(1.0f, 1.0f, 0.0f, 0.0f);
                    r0.xy = asuint((fxo_shader_fxo_precise_884)).xy;
                    r0.xy = asuint((min(asfloat(r0.xyxx), v2.xyxx))).xy;
                    precise float4 fxo_shader_fxo_precise_1184 = asfloat(r0.xyxx) * float4(g_halfResTextureDRRParams.x, g_halfResTextureDRRParams.y, g_halfResTextureDRRParams.z, g_halfResTextureDRRParams.w).xyxx;
                    r0.xy = asuint((fxo_shader_fxo_precise_1184)).xy;
                    o0.xyzw = (tex2Dlod(g_halfResTextureLINEARSampler, float4(asfloat(r0.xyxx).xy, 0.0f, (0.0f).xxxx.x)).xyzw).xyzw;
                }
            }
        }
        else {
            if (fxo_selection2 == true) {
                if (fxo_selection1 == true) {
                    if (fxo_selection0 == 0) {
                        precise float4 fxo_shader_fxo_precise_4349 = asfloat(r0.yyyy) / asfloat(r0.xxxx);
                        o0.x = (fxo_shader_fxo_precise_4349).x;
                        o0.yzw = (float4(0.0f, 0.0f, 0.0f, 0.0f)).yzw;
                    }
                }
                else {

                    v0.xyzw = input.sv_position0;
                    v1.xyz = input.texcoord0;
                    v2.xy = input.texcoord1;

                    precise float4 fxo_shader_fxo_precise_0 = (-float4(g_halfResTextureDRRParams.x, g_halfResTextureDRRParams.y, g_halfResTextureDRRParams.z, g_halfResTextureDRRParams.w).zwzz) + float4(1.0f, 1.0f, 0.0f, 0.0f);
                    r0.xy = asuint((fxo_shader_fxo_precise_0)).xy;
                    r0.xy = asuint((min(asfloat(r0.xyxx), v2.xyxx))).xy;
                    precise float4 fxo_shader_fxo_precise_295 = asfloat(r0.xyxx) * float4(g_halfResTextureDRRParams.x, g_halfResTextureDRRParams.y, g_halfResTextureDRRParams.z, g_halfResTextureDRRParams.w).xyxx;
                    r0.xy = asuint((fxo_shader_fxo_precise_295)).xy;
                    o0.xyzw = (tex2Dlod(g_halfResTextureLINEARSampler, float4(asfloat(r0.xyxx).xy, 0.0f, (0.0f).xxxx.x)).xyzw).xyzw;
                }
            }
            else {
                if (fxo_selection1 == true) {
                    if (fxo_selection0 == 0) {
                        precise float4 fxo_shader_fxo_precise_3466 = asfloat(r0.yyyy) / asfloat(r0.xxxx);
                        o0.x = (fxo_shader_fxo_precise_3466).x;
                        o0.yzw = (float4(0.0f, 0.0f, 0.0f, 0.0f)).yzw;
                    }
                }
                else {

                    v0.xyzw = input.sv_position0;
                    v1.xyz = input.texcoord0;
                    v2.xy = input.texcoord1;

                    precise float4 fxo_shader_fxo_precise_0 = (-float4(g_halfResTextureDRRParams.x, g_halfResTextureDRRParams.y, g_halfResTextureDRRParams.z, g_halfResTextureDRRParams.w).zwzz) + float4(1.0f, 1.0f, 0.0f, 0.0f);
                    r0.xy = asuint((fxo_shader_fxo_precise_0)).xy;
                    r0.xy = asuint((min(asfloat(r0.xyxx), v2.xyxx))).xy;
                    precise float4 fxo_shader_fxo_precise_295 = asfloat(r0.xyxx) * float4(g_halfResTextureDRRParams.x, g_halfResTextureDRRParams.y, g_halfResTextureDRRParams.z, g_halfResTextureDRRParams.w).xyxx;
                    r0.xy = asuint((fxo_shader_fxo_precise_295)).xy;
                    o0.xyzw = (tex2Dlod(g_halfResTextureLINEARSampler, float4(asfloat(r0.xyxx).xy, 0.0f, (0.0f).xxxx.x)).xyzw).xyzw;
                }
            }
        }
    }
    output.sv_target0 = o0.xyzw;
    return output;
}

technique BILATERAL_UPSCALE
{
    pass P0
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
            StencilFunc = ((g_processOnlyOpaque) ? NOTEQUAL : DISABLE);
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
        PixelShader = compile ps_4_0 fxo_entry1(g_usageMask, g_useBilateralUpscale, g_useBilinearWeights, g_useMaskRT, g_writeDepth);
    }
}

