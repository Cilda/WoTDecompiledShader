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

ubuffer Debug
{
    float g_debugRemapRangeStart;
    float g_debugRemapRangeEnd;
};

// --- loose global constants ($Globals) ---
float2 g_FSQuadTCAdjust;
float4 g_prevMipMapDRRParams;
float4 g_hardwareDepthMapDRRParams;
float4 g_mipInvSize;
float g_mip;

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
Texture2D g_prevMipMap;
Texture2D g_hardwareDepthMap;
Texture2D g_debugSRV;

sampler g_GBufferChannel0Sampler = sampler_state
{
    Texture = g_GBufferChannel0;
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

sampler g_hardwareDepthMapPOINTSampler = sampler_state
{
    Texture = g_hardwareDepthMap;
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

sampler g_prevMipMapPOINTSampler = sampler_state
{
    Texture = g_prevMipMap;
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
    float4 sv_target0 : SV_Target0;
    float sv_depth0 : SV_Depth0;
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

    v0.xyzw = input.sv_position0;
    v1.xyz = input.texcoord0;
    v2.xy = input.texcoord1;

    r0.x = asuint((trunc(float4(g_mip, 0.0f, 0.0f, 0.0f).xxxx))).x;
    r0.x = asuint((tex2Dlod(g_debugSRVSampler, float4(v2.xyxx.xy, 0.0f, asfloat(r0.xxxx).x)).xyzw)).x;
    r0.x = asuint((min(asfloat(r0.xxxx), float4(g_debugRemapRangeStart, g_debugRemapRangeEnd, 0.0f, 0.0f).yyyy))).x;
    precise float4 fxo_shader_fxo_precise_288 = asfloat(r0.xxxx) + (-float4(g_debugRemapRangeStart, g_debugRemapRangeEnd, 0.0f, 0.0f).xxxx);
    r0.x = asuint((fxo_shader_fxo_precise_288)).x;
    precise float4 fxo_shader_fxo_precise_460 = asfloat(r0.xxxx) / float4(g_debugRemapRangeStart, g_debugRemapRangeEnd, 0.0f, 0.0f).yyyy;
    o0.xyzw = (fxo_shader_fxo_precise_460).xyzw;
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
    float4 oDepth = 0;
    uint4 r0 = 0u;
    uint4 r1 = 0u;
    uint4 r2 = 0u;
    uint4 r3 = 0u;

    v0.xyzw = input.sv_position0;
    v1.xy = input.texcoord0;

    r0.xw = asuint((float4(g_TAAParams.x, g_TAAParams.y, g_TAAParams.z, g_TAAParams.w).zzzw)).xw;
    r0.yz = asuint((float4(0.0f, 0.0f, 0.0f, 0.0f))).yz;
    precise float4 fxo_shader_fxo_precise_151 = mad(float4(g_TAAParams.x, g_TAAParams.y, g_TAAParams.z, g_TAAParams.w).zwzz, float4(-0.5f, -0.5f, 0.0f, 0.0f), v1.xyxx);
    r1.xy = asuint((fxo_shader_fxo_precise_151)).xy;
    precise float4 fxo_shader_fxo_precise_347 = saturate(asfloat(r0.xyzw) + asfloat(r1.xyxy));
    r0.xyzw = asuint((fxo_shader_fxo_precise_347)).xyzw;
    precise float4 fxo_shader_fxo_precise_479 = asfloat(r0.xyzw) * float4(g_prevMipMapDRRParams.x, g_prevMipMapDRRParams.y, g_prevMipMapDRRParams.z, g_prevMipMapDRRParams.w).xyxy;
    r0.xyzw = asuint((fxo_shader_fxo_precise_479)).xyzw;
    r2.xyzw = asuint((tex2Dlod(g_prevMipMapPOINTSampler, float4(asfloat(r0.zwzz).xy, 0.0f, (0.0f).xxxx.x)).xyzw)).xyzw;
    r0.xyzw = asuint((tex2Dlod(g_prevMipMapPOINTSampler, float4(asfloat(r0.xyxx).xy, 0.0f, (0.0f).xxxx.x)).xyzw)).xyzw;
    r0.yz = asuint((saturate(asfloat(r1.xxyx)))).yz;
    precise float4 fxo_shader_fxo_precise_987 = saturate(asfloat(r1.xyxx) + float4(g_TAAParams.x, g_TAAParams.y, g_TAAParams.z, g_TAAParams.w).zwzz);
    r1.xy = asuint((fxo_shader_fxo_precise_987)).xy;
    precise float4 fxo_shader_fxo_precise_1170 = asfloat(r1.xyxx) * float4(g_prevMipMapDRRParams.x, g_prevMipMapDRRParams.y, g_prevMipMapDRRParams.z, g_prevMipMapDRRParams.w).xyxx;
    r1.xy = asuint((fxo_shader_fxo_precise_1170)).xy;
    r1.xyzw = asuint((tex2Dlod(g_prevMipMapPOINTSampler, float4(asfloat(r1.xyxx).xy, 0.0f, (0.0f).xxxx.x)).xyzw)).xyzw;
    precise float4 fxo_shader_fxo_precise_1505 = asfloat(r0.yyzy) * float4(g_prevMipMapDRRParams.x, g_prevMipMapDRRParams.y, g_prevMipMapDRRParams.z, g_prevMipMapDRRParams.w).xxyx;
    r0.yz = asuint((fxo_shader_fxo_precise_1505)).yz;
    r3.xyzw = asuint((tex2Dlod(g_prevMipMapPOINTSampler, float4(asfloat(r0.yzyy).xy, 0.0f, (0.0f).xxxx.x)).xyzw)).xyzw;
    r0.y = asuint((max(asfloat(r2.xxxx), asfloat(r3.xxxx)))).y;
    r0.x = asuint((max(asfloat(r0.yyyy), asfloat(r0.xxxx)))).x;
    r0.xyzw = asuint((max(asfloat(r0.xxxx), asfloat(r1.xxxx)))).xyzw;
    precise float4 fxo_shader_fxo_precise_2038 = (-abs(asfloat(r0.wwww))) + (0.999f).xxxx;
    r1.x = asuint((fxo_shader_fxo_precise_2038)).x;
    r1.x = asuint((asfloat((asfloat(r1.xxxx) < (0.0f).xxxx) ? 0xffffffffu : 0u))).x;
    if (asuint((asfloat(r1.xxxx)).x) != 0u) {
        discard;
    }
    o0.xyzw = (asfloat(r0.xyzw)).xyzw;
    precise float4 fxo_shader_fxo_precise_2352 = (-float4(g_farNearPlane.x, g_farNearPlane.y, g_farNearPlane.z, g_farNearPlane.w).zxzz) + float4(g_farNearPlane.x, g_farNearPlane.y, g_farNearPlane.z, g_farNearPlane.w).xzxx;
    r0.xy = asuint((fxo_shader_fxo_precise_2352)).xy;
    precise float4 fxo_shader_fxo_precise_2609 = float4(g_farNearPlane.x, g_farNearPlane.y, g_farNearPlane.z, g_farNearPlane.w).xzxx / asfloat(r0.xyxx);
    r0.xy = asuint((fxo_shader_fxo_precise_2609)).xy;
    precise float4 fxo_shader_fxo_precise_2796 = asfloat(r0.yyyy) / asfloat(r0.wwww);
    r0.y = asuint((fxo_shader_fxo_precise_2796)).y;
    precise float4 fxo_shader_fxo_precise_2914 = asfloat(r0.xxxx) + asfloat(r0.yyyy);
    r0.x = asuint((fxo_shader_fxo_precise_2914)).x;
    precise float4 fxo_shader_fxo_precise_3032 = (-asfloat(r0.xxxx)) + (1.0f).xxxx;
    oDepth.x = (fxo_shader_fxo_precise_3032).x;
    output.sv_target0 = o0.xyzw;
    output.sv_depth0 = oDepth.x;
    return output;
}

VS_OUTPUT fxo_entry4(VS_INPUT input)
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

PS_OUTPUT fxo_entry5(VS_OUTPUT input)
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

    v0.xyzw = input.sv_position0;
    v1.xyz = input.texcoord0;
    v2.xy = input.texcoord1;

    precise float4 fxo_shader_fxo_precise_0 = mad((-float4(g_mipInvSize.x, g_mipInvSize.y, g_mipInvSize.z, g_mipInvSize.w).xyxx), float4(0.5f, 0.5f, 0.0f, 0.0f), v2.xyxx);
    r0.xy = asuint((fxo_shader_fxo_precise_0)).xy;
    r1.xyzw = asuint((tex2Dlod(g_prevMipMapPOINTSampler, float4(asfloat(r0.xyxx).xy, 0.0f, float4(g_mip, 0.0f, 0.0f, 0.0f).xxxx.x)).xyzw)).xyzw;
    r0.z = asuint((float4(g_mip, 0.0f, 0.0f, 0.0f).xxxx)).z;
    r2.xy = asuint((float4(g_mipInvSize.x, g_mipInvSize.y, g_mipInvSize.z, g_mipInvSize.w).xyxx)).xy;
    r2.z = asuint(((0.0f).xxxx)).z;
    precise float4 fxo_shader_fxo_precise_542 = asfloat(r0.xxyz) + asfloat(r2.zzyz);
    r1.yzw = asuint((fxo_shader_fxo_precise_542)).yzw;
    r3.xyzw = asuint((tex2Dlod(g_prevMipMapPOINTSampler, float4(asfloat(r1.yzyy).xy, 0.0f, asfloat(r1.wwww).x)).xyzw)).xyzw;
    r0.w = asuint((max(asfloat(r1.xxxx), asfloat(r3.xxxx)))).w;
    precise float4 fxo_shader_fxo_precise_851 = asfloat(r0.xyzx) + asfloat(r2.xzzx);
    r1.xyz = asuint((fxo_shader_fxo_precise_851)).xyz;
    precise float4 fxo_shader_fxo_precise_971 = asfloat(r0.xyzx) + asfloat(r2.xyzx);
    r0.xyz = asuint((fxo_shader_fxo_precise_971)).xyz;
    r2.xyzw = asuint((tex2Dlod(g_prevMipMapPOINTSampler, float4(asfloat(r0.xyxx).xy, 0.0f, asfloat(r0.zzzz).x)).xyzw)).xyzw;
    r1.xyzw = asuint((tex2Dlod(g_prevMipMapPOINTSampler, float4(asfloat(r1.xyxx).xy, 0.0f, asfloat(r1.zzzz).x)).xyzw)).xyzw;
    r0.x = asuint((max(asfloat(r0.wwww), asfloat(r1.xxxx)))).x;
    o0.xyzw = (max(asfloat(r0.xxxx), asfloat(r2.xxxx))).xyzw;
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
    uint4 r1 = 0u;
    uint4 r2 = 0u;

    v0.xyzw = input.sv_position0;
    v1.xyz = input.texcoord0;
    v2.xy = input.texcoord1;

    r0.xw = asuint((float4(g_mipInvSize.x, g_mipInvSize.y, g_mipInvSize.z, g_mipInvSize.w).xxxy)).xw;
    r0.yz = asuint((float4(0.0f, 0.0f, 0.0f, 0.0f))).yz;
    precise float4 fxo_shader_fxo_precise_155 = mad((-float4(g_mipInvSize.x, g_mipInvSize.y, g_mipInvSize.z, g_mipInvSize.w).xyxx), float4(0.5f, 0.5f, 0.0f, 0.0f), v2.xyxx);
    r1.xy = asuint((fxo_shader_fxo_precise_155)).xy;
    precise float4 fxo_shader_fxo_precise_358 = asfloat(r0.xyzw) + asfloat(r1.xyxy);
    r0.xyzw = asuint((fxo_shader_fxo_precise_358)).xyzw;
    r2.xyzw = asuint((tex2Dlod(g_prevMipMapPOINTSampler, float4(asfloat(r0.zwzz).xy, 0.0f, (0.0f).xxxx.x)).xyzw)).xyzw;
    r0.xyzw = asuint((tex2Dlod(g_prevMipMapPOINTSampler, float4(asfloat(r0.xyxx).xy, 0.0f, (0.0f).xxxx.x)).xyzw)).xyzw;
    precise float4 fxo_shader_fxo_precise_718 = (-float4(g_farNearPlane.x, g_farNearPlane.y, g_farNearPlane.z, g_farNearPlane.w).xxxx) + float4(g_farNearPlane.x, g_farNearPlane.y, g_farNearPlane.z, g_farNearPlane.w).zzzz;
    r0.y = asuint((fxo_shader_fxo_precise_718)).y;
    precise float4 fxo_shader_fxo_precise_971 = mad(asfloat(r2.xxxx), asfloat(r0.yyyy), float4(g_farNearPlane.x, g_farNearPlane.y, g_farNearPlane.z, g_farNearPlane.w).xxxx);
    r0.z = asuint((fxo_shader_fxo_precise_971)).z;
    r2.xyzw = asuint((tex2Dlod(g_prevMipMapPOINTSampler, float4(asfloat(r1.xyxx).xy, 0.0f, (0.0f).xxxx.x)).xyzw)).xyzw;
    precise float4 fxo_shader_fxo_precise_1296 = asfloat(r1.xyxx) + float4(g_mipInvSize.x, g_mipInvSize.y, g_mipInvSize.z, g_mipInvSize.w).xyxx;
    r1.xy = asuint((fxo_shader_fxo_precise_1296)).xy;
    r1.xyzw = asuint((tex2Dlod(g_prevMipMapPOINTSampler, float4(asfloat(r1.xyxx).xy, 0.0f, (0.0f).xxxx.x)).xyzw)).xyzw;
    precise float4 fxo_shader_fxo_precise_1595 = mad(asfloat(r1.xxxx), asfloat(r0.yyyy), float4(g_farNearPlane.x, g_farNearPlane.y, g_farNearPlane.z, g_farNearPlane.w).xxxx);
    r0.w = asuint((fxo_shader_fxo_precise_1595)).w;
    precise float4 fxo_shader_fxo_precise_1802 = mad(asfloat(r2.xxxx), asfloat(r0.yyyy), float4(g_farNearPlane.x, g_farNearPlane.y, g_farNearPlane.z, g_farNearPlane.w).xxxx);
    r1.x = asuint((fxo_shader_fxo_precise_1802)).x;
    precise float4 fxo_shader_fxo_precise_2009 = mad(asfloat(r0.xxxx), asfloat(r0.yyyy), float4(g_farNearPlane.x, g_farNearPlane.y, g_farNearPlane.z, g_farNearPlane.w).xxxx);
    r0.x = asuint((fxo_shader_fxo_precise_2009)).x;
    precise float4 fxo_shader_fxo_precise_2216 = float4(g_farNearPlane.x, g_farNearPlane.y, g_farNearPlane.z, g_farNearPlane.w).zzzz / asfloat(r0.xxzw);
    r0.xzw = asuint((fxo_shader_fxo_precise_2216)).xzw;
    precise float4 fxo_shader_fxo_precise_2405 = float4(g_farNearPlane.x, g_farNearPlane.y, g_farNearPlane.z, g_farNearPlane.w).zzzz / asfloat(r1.xxxx);
    r0.y = asuint((fxo_shader_fxo_precise_2405)).y;
    r0.y = asuint((max(asfloat(r0.yyyy), asfloat(r0.zzzz)))).y;
    r0.x = asuint((max(asfloat(r0.yyyy), asfloat(r0.xxxx)))).x;
    o0.xyzw = (max(asfloat(r0.xxxx), asfloat(r0.wwww))).xyzw;
    output.sv_target0 = o0.xyzw;
    return output;
}

PS_OUTPUT fxo_entry7(VS_OUTPUT_1 input)
{
    PS_OUTPUT output;
    float4 v0 = 0;
    float4 v1 = 0;
    float4 o0 = 0;
    uint4 r0 = 0u;

    v0.xyzw = input.sv_position0;
    v1.xy = input.texcoord0;

    r0.xy = asuint((saturate(v1.xyxx))).xy;
    precise float4 fxo_shader_fxo_precise_44 = asfloat(r0.xyxx) * float4(g_DRRParams.x, g_DRRParams.y, g_DRRParams.z, g_DRRParams.w).xyxx;
    r0.xy = asuint((fxo_shader_fxo_precise_44)).xy;
    r0.xyzw = asuint((tex2Dlod(g_GBufferChannel0Sampler, float4(asfloat(r0.xyxx).xy, 0.0f, (0.0f).xxxx.x)).xyzw)).xyzw;
    precise float4 fxo_shader_fxo_precise_334 = asfloat(r0.wwww) * (255.0f).xxxx;
    r0.x = asuint((fxo_shader_fxo_precise_334)).x;
    r0.x = asuint((ceil(asfloat(r0.xxxx)))).x;
    r0.y = asuint((asfloat((asfloat(r0.xxxx) >= (128.0f).xxxx) ? 0xffffffffu : 0u))).y;
    precise float4 fxo_shader_fxo_precise_576 = asfloat(r0.xxxx) + (-128.0f).xxxx;
    r0.z = asuint((fxo_shader_fxo_precise_576)).z;
    r0.x = asuint((asuint(asfloat(r0.yyyy)) != 0u ? asfloat(r0.zzzz) : asfloat(r0.xxxx))).x;
    r0.y = asuint((asfloat((asfloat(r0.xxxx) >= (64.0f).xxxx) ? 0xffffffffu : 0u))).y;
    precise float4 fxo_shader_fxo_precise_864 = asfloat(r0.xxxx) + (-64.0f).xxxx;
    r0.z = asuint((fxo_shader_fxo_precise_864)).z;
    r0.x = asuint((asuint(asfloat(r0.yyyy)) != 0u ? asfloat(r0.zzzz) : asfloat(r0.xxxx))).x;
    r0.y = asuint((asfloat((asfloat(r0.xxxx) >= (32.0f).xxxx) ? 0xffffffffu : 0u))).y;
    precise float4 fxo_shader_fxo_precise_1152 = asfloat(r0.xxxx) + (-32.0f).xxxx;
    r0.z = asuint((fxo_shader_fxo_precise_1152)).z;
    r0.x = asuint((asuint(asfloat(r0.yyyy)) != 0u ? asfloat(r0.zzzz) : asfloat(r0.xxxx))).x;
    r0.y = asuint((asfloat(int4(asfloat(r0.xxxx))))).y;
    r0.z = asuint((asfloat(asuint(asfloat(r0.yyyy)) ^ asuint((asfloat(8u)).xxxx)))).z;
    r0.y = asuint((asfloat(asuint(max(asint(asfloat(r0.yyyy)), asint((-asfloat(r0.yyyy)))))))).y;
    r0.y = (r0.yyyy >> ((3u).xxxx & 31u)).y;
    r0.w = asuint((asfloat(0u - asuint(asfloat(r0.yyyy))))).w;
    r0.z = (r0.zzzz & (2147483648u).xxxx).z;
    r0.y = asuint((asuint(asfloat(r0.zzzz)) != 0u ? asfloat(r0.wwww) : asfloat(r0.yyyy))).y;
    r0.y = asuint((float4(asint(r0.yyyy)))).y;
    precise float4 fxo_shader_fxo_precise_1883 = mad((-asfloat(r0.yyyy)), (8.0f).xxxx, asfloat(r0.xxxx));
    r0.x = asuint((fxo_shader_fxo_precise_1883)).x;
    r0.xy = asuint((asfloat((asfloat(r0.xxxx) != float4(3.0f, 7.0f, 0.0f, 0.0f)) ? 0xffffffffu : 0u))).xy;
    r0.x = (r0.yyyy & r0.xxxx).x;
    if (asuint((asfloat(r0.xxxx)).x) != 0u) {
        discard;
    }
    o0.xyzw = (float4(0.0f, 0.0f, 0.0f, 0.0f)).xyzw;
    output.sv_target0 = o0.xyzw;
    return output;
}

PS_OUTPUT fxo_entry8(VS_OUTPUT_1 input)
{
    PS_OUTPUT output;
    float4 v0 = 0;
    float4 v1 = 0;
    float4 o0 = 0;
    uint4 r0 = 0u;
    uint4 r1 = 0u;

    v0.xyzw = input.sv_position0;
    v1.xy = input.texcoord0;

    r0.xy = asuint((saturate(v1.xyxx))).xy;
    precise float4 fxo_shader_fxo_precise_44 = asfloat(r0.xyxx) * float4(g_DRRParams.x, g_DRRParams.y, g_DRRParams.z, g_DRRParams.w).xyxx;
    r0.xy = asuint((fxo_shader_fxo_precise_44)).xy;
    r0.xyzw = asuint((tex2Dlod(g_GBufferChannel0Sampler, float4(asfloat(r0.xyxx).xy, 0.0f, (0.0f).xxxx.x)).xyzw)).xyzw;
    precise float4 fxo_shader_fxo_precise_334 = asfloat(r0.wwww) * (255.0f).xxxx;
    r0.x = asuint((fxo_shader_fxo_precise_334)).x;
    r0.x = asuint((ceil(asfloat(r0.xxxx)))).x;
    r0.y = asuint((asfloat((asfloat(r0.xxxx) >= (128.0f).xxxx) ? 0xffffffffu : 0u))).y;
    precise float4 fxo_shader_fxo_precise_576 = asfloat(r0.xxxx) + (-128.0f).xxxx;
    r0.z = asuint((fxo_shader_fxo_precise_576)).z;
    r0.x = asuint((asuint(asfloat(r0.yyyy)) != 0u ? asfloat(r0.zzzz) : asfloat(r0.xxxx))).x;
    r0.z = asuint((asfloat((asfloat(r0.xxxx) >= (64.0f).xxxx) ? 0xffffffffu : 0u))).z;
    precise float4 fxo_shader_fxo_precise_864 = asfloat(r0.xxxx) + (-64.0f).xxxx;
    r0.w = asuint((fxo_shader_fxo_precise_864)).w;
    r0.x = asuint((asuint(asfloat(r0.zzzz)) != 0u ? asfloat(r0.wwww) : asfloat(r0.xxxx))).x;
    r0.z = asuint((asfloat((asfloat(r0.xxxx) >= (32.0f).xxxx) ? 0xffffffffu : 0u))).z;
    precise float4 fxo_shader_fxo_precise_1152 = asfloat(r0.xxxx) + (-32.0f).xxxx;
    r0.w = asuint((fxo_shader_fxo_precise_1152)).w;
    r0.x = asuint((asuint(asfloat(r0.zzzz)) != 0u ? asfloat(r0.wwww) : asfloat(r0.xxxx))).x;
    r0.z = asuint((asfloat(int4(asfloat(r0.xxxx))))).z;
    r0.w = asuint((asfloat(asuint(asfloat(r0.zzzz)) ^ asuint((asfloat(8u)).xxxx)))).w;
    r0.z = asuint((asfloat(asuint(max(asint(asfloat(r0.zzzz)), asint((-asfloat(r0.zzzz)))))))).z;
    r0.z = (r0.zzzz >> ((3u).xxxx & 31u)).z;
    r1.x = asuint((asfloat(0u - asuint(asfloat(r0.zzzz))))).x;
    r0.w = (r0.wwww & (2147483648u).xxxx).w;
    r0.z = asuint((asuint(asfloat(r0.wwww)) != 0u ? asfloat(r1.xxxx) : asfloat(r0.zzzz))).z;
    r0.z = asuint((float4(asint(r0.zzzz)))).z;
    precise float4 fxo_shader_fxo_precise_1883 = mad((-asfloat(r0.zzzz)), (8.0f).xxxx, asfloat(r0.xxxx));
    r0.x = asuint((fxo_shader_fxo_precise_1883)).x;
    r0.xz = asuint((asfloat((asfloat(r0.xxxx) != float4(4.0f, 0.0f, 5.0f, 0.0f)) ? 0xffffffffu : 0u))).xz;
    r0.x = (r0.zzzz & r0.xxxx).x;
    r0.y = asuint((asfloat(~asuint(asfloat(r0.yyyy))))).y;
    r0.x = (r0.yyyy & r0.xxxx).x;
    if (asuint((asfloat(r0.xxxx)).x) != 0u) {
        discard;
    }
    o0.xyzw = (float4(0.0f, 0.0f, 0.0f, 0.0f)).xyzw;
    output.sv_target0 = o0.xyzw;
    return output;
}

PS_OUTPUT fxo_entry9(VS_OUTPUT_1 input)
{
    PS_OUTPUT output;
    float4 v0 = 0;
    float4 v1 = 0;
    float4 o0 = 0;
    uint4 r0 = 0u;

    v0.xyzw = input.sv_position0;
    v1.xy = input.texcoord0;

    r0.xy = asuint((saturate(v1.xyxx))).xy;
    precise float4 fxo_shader_fxo_precise_44 = asfloat(r0.xyxx) * float4(g_DRRParams.x, g_DRRParams.y, g_DRRParams.z, g_DRRParams.w).xyxx;
    r0.xy = asuint((fxo_shader_fxo_precise_44)).xy;
    r0.xyzw = asuint((tex2Dlod(g_GBufferChannel0Sampler, float4(asfloat(r0.xyxx).xy, 0.0f, (0.0f).xxxx.x)).xyzw)).xyzw;
    precise float4 fxo_shader_fxo_precise_334 = asfloat(r0.wwww) * (255.0f).xxxx;
    r0.x = asuint((fxo_shader_fxo_precise_334)).x;
    r0.x = asuint((ceil(asfloat(r0.xxxx)))).x;
    r0.y = asuint((asfloat((asfloat(r0.xxxx) >= (128.0f).xxxx) ? 0xffffffffu : 0u))).y;
    precise float4 fxo_shader_fxo_precise_576 = asfloat(r0.xxxx) + (-128.0f).xxxx;
    r0.z = asuint((fxo_shader_fxo_precise_576)).z;
    r0.x = asuint((asuint(asfloat(r0.yyyy)) != 0u ? asfloat(r0.zzzz) : asfloat(r0.xxxx))).x;
    r0.y = asuint((asfloat((asfloat(r0.xxxx) >= (64.0f).xxxx) ? 0xffffffffu : 0u))).y;
    precise float4 fxo_shader_fxo_precise_864 = asfloat(r0.xxxx) + (-64.0f).xxxx;
    r0.z = asuint((fxo_shader_fxo_precise_864)).z;
    r0.x = asuint((asuint(asfloat(r0.yyyy)) != 0u ? asfloat(r0.zzzz) : asfloat(r0.xxxx))).x;
    r0.y = asuint((asfloat((asfloat(r0.xxxx) >= (32.0f).xxxx) ? 0xffffffffu : 0u))).y;
    precise float4 fxo_shader_fxo_precise_1152 = asfloat(r0.xxxx) + (-32.0f).xxxx;
    r0.z = asuint((fxo_shader_fxo_precise_1152)).z;
    r0.x = asuint((asuint(asfloat(r0.yyyy)) != 0u ? asfloat(r0.zzzz) : asfloat(r0.xxxx))).x;
    r0.y = asuint((asfloat(int4(asfloat(r0.xxxx))))).y;
    r0.z = asuint((asfloat(asuint(asfloat(r0.yyyy)) ^ asuint((asfloat(8u)).xxxx)))).z;
    r0.y = asuint((asfloat(asuint(max(asint(asfloat(r0.yyyy)), asint((-asfloat(r0.yyyy)))))))).y;
    r0.y = (r0.yyyy >> ((3u).xxxx & 31u)).y;
    r0.w = asuint((asfloat(0u - asuint(asfloat(r0.yyyy))))).w;
    r0.z = (r0.zzzz & (2147483648u).xxxx).z;
    r0.y = asuint((asuint(asfloat(r0.zzzz)) != 0u ? asfloat(r0.wwww) : asfloat(r0.yyyy))).y;
    r0.y = asuint((float4(asint(r0.yyyy)))).y;
    precise float4 fxo_shader_fxo_precise_1883 = mad((-asfloat(r0.yyyy)), (8.0f).xxxx, asfloat(r0.xxxx));
    r0.x = asuint((fxo_shader_fxo_precise_1883)).x;
    r0.x = asuint((asfloat((asfloat(r0.xxxx) != (1.0f).xxxx) ? 0xffffffffu : 0u))).x;
    if (asuint((asfloat(r0.xxxx)).x) != 0u) {
        discard;
    }
    o0.xyzw = (float4(0.0f, 0.0f, 0.0f, 0.0f)).xyzw;
    output.sv_target0 = o0.xyzw;
    return output;
}

PS_OUTPUT fxo_entry10(VS_OUTPUT_1 input)
{
    PS_OUTPUT output;
    float4 v0 = 0;
    float4 v1 = 0;
    float4 o0 = 0;
    uint4 r0 = 0u;

    v0.xyzw = input.sv_position0;
    v1.xy = input.texcoord0;

    r0.xy = asuint((saturate(v1.xyxx))).xy;
    precise float4 fxo_shader_fxo_precise_44 = asfloat(r0.xyxx) * float4(g_DRRParams.x, g_DRRParams.y, g_DRRParams.z, g_DRRParams.w).xyxx;
    r0.xy = asuint((fxo_shader_fxo_precise_44)).xy;
    r0.xyzw = asuint((tex2Dlod(g_GBufferChannel0Sampler, float4(asfloat(r0.xyxx).xy, 0.0f, (0.0f).xxxx.x)).xyzw)).xyzw;
    precise float4 fxo_shader_fxo_precise_334 = asfloat(r0.wwww) * (255.0f).xxxx;
    r0.x = asuint((fxo_shader_fxo_precise_334)).x;
    r0.x = asuint((ceil(asfloat(r0.xxxx)))).x;
    r0.y = asuint((asfloat((asfloat(r0.xxxx) >= (128.0f).xxxx) ? 0xffffffffu : 0u))).y;
    precise float4 fxo_shader_fxo_precise_576 = asfloat(r0.xxxx) + (-128.0f).xxxx;
    r0.z = asuint((fxo_shader_fxo_precise_576)).z;
    r0.x = asuint((asuint(asfloat(r0.yyyy)) != 0u ? asfloat(r0.zzzz) : asfloat(r0.xxxx))).x;
    r0.y = asuint((asfloat((asfloat(r0.xxxx) >= (64.0f).xxxx) ? 0xffffffffu : 0u))).y;
    precise float4 fxo_shader_fxo_precise_864 = asfloat(r0.xxxx) + (-64.0f).xxxx;
    r0.z = asuint((fxo_shader_fxo_precise_864)).z;
    r0.x = asuint((asuint(asfloat(r0.yyyy)) != 0u ? asfloat(r0.zzzz) : asfloat(r0.xxxx))).x;
    r0.y = asuint((asfloat((asfloat(r0.xxxx) >= (32.0f).xxxx) ? 0xffffffffu : 0u))).y;
    precise float4 fxo_shader_fxo_precise_1152 = asfloat(r0.xxxx) + (-32.0f).xxxx;
    r0.z = asuint((fxo_shader_fxo_precise_1152)).z;
    r0.x = asuint((asuint(asfloat(r0.yyyy)) != 0u ? asfloat(r0.zzzz) : asfloat(r0.xxxx))).x;
    r0.y = asuint((asfloat(int4(asfloat(r0.xxxx))))).y;
    r0.z = asuint((asfloat(asuint(asfloat(r0.yyyy)) ^ asuint((asfloat(8u)).xxxx)))).z;
    r0.y = asuint((asfloat(asuint(max(asint(asfloat(r0.yyyy)), asint((-asfloat(r0.yyyy)))))))).y;
    r0.y = (r0.yyyy >> ((3u).xxxx & 31u)).y;
    r0.w = asuint((asfloat(0u - asuint(asfloat(r0.yyyy))))).w;
    r0.z = (r0.zzzz & (2147483648u).xxxx).z;
    r0.y = asuint((asuint(asfloat(r0.zzzz)) != 0u ? asfloat(r0.wwww) : asfloat(r0.yyyy))).y;
    r0.y = asuint((float4(asint(r0.yyyy)))).y;
    precise float4 fxo_shader_fxo_precise_1883 = mad((-asfloat(r0.yyyy)), (8.0f).xxxx, asfloat(r0.xxxx));
    r0.x = asuint((fxo_shader_fxo_precise_1883)).x;
    r0.x = asuint((asfloat((asfloat(r0.xxxx) != (2.0f).xxxx) ? 0xffffffffu : 0u))).x;
    if (asuint((asfloat(r0.xxxx)).x) != 0u) {
        discard;
    }
    o0.xyzw = (float4(0.0f, 0.0f, 0.0f, 0.0f)).xyzw;
    output.sv_target0 = o0.xyzw;
    return output;
}

PS_OUTPUT fxo_entry11(VS_OUTPUT_1 input)
{
    PS_OUTPUT output;
    float4 v0 = 0;
    float4 v1 = 0;
    float4 o0 = 0;
    uint4 r0 = 0u;

    v0.xyzw = input.sv_position0;
    v1.xy = input.texcoord0;

    r0.xy = asuint((saturate(v1.xyxx))).xy;
    precise float4 fxo_shader_fxo_precise_44 = asfloat(r0.xyxx) * float4(g_hardwareDepthMapDRRParams.x, g_hardwareDepthMapDRRParams.y, g_hardwareDepthMapDRRParams.z, g_hardwareDepthMapDRRParams.w).xyxx;
    r0.xy = asuint((fxo_shader_fxo_precise_44)).xy;
    r0.xyzw = asuint((tex2D(g_hardwareDepthMapPOINTSampler, asfloat(r0.xyxx).xy).xyzw)).xyzw;
    precise float4 fxo_shader_fxo_precise_373 = (-asfloat(r0.xxxx)) + (1.0f).xxxx;
    r0.x = asuint((fxo_shader_fxo_precise_373)).x;
    precise float4 fxo_shader_fxo_precise_486 = (-float4(g_farNearPlane.x, g_farNearPlane.y, g_farNearPlane.z, g_farNearPlane.w).xxxx) + float4(g_farNearPlane.x, g_farNearPlane.y, g_farNearPlane.z, g_farNearPlane.w).zzzz;
    r0.y = asuint((fxo_shader_fxo_precise_486)).y;
    precise float4 fxo_shader_fxo_precise_739 = mad(asfloat(r0.xxxx), asfloat(r0.yyyy), float4(g_farNearPlane.x, g_farNearPlane.y, g_farNearPlane.z, g_farNearPlane.w).xxxx);
    r0.x = asuint((fxo_shader_fxo_precise_739)).x;
    precise float4 fxo_shader_fxo_precise_944 = float4(g_farNearPlane.x, g_farNearPlane.y, g_farNearPlane.z, g_farNearPlane.w).zzzz / asfloat(r0.xxxx);
    o0.xyzw = (fxo_shader_fxo_precise_944).xyzw;
    output.sv_target0 = o0.xyzw;
    return output;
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
        PixelShader = compile ps_5 fxo_entry1();
    }
}

technique Downsample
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
            DepthFunc = ALWAYS;
            CullMode = NONE;
            FillMode = SOLID;
            StencilFunc = ALWAYS;
            StencilFail = KEEP;
            StencilDepthFail = KEEP;
            StencilPass = REPLACE;
            StencilRef = 255;
            StencilMask = 240;
            StencilWriteMask = 255;
            ColorWriteMask0 = ALL;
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

technique DownsampleNoStencil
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
        VertexShader = compile vs_4_0 fxo_entry4();
        PixelShader = compile ps_4_0 fxo_entry5();
    }
}

technique DownsampleUnpack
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
        VertexShader = compile vs_4_0 fxo_entry4();
        PixelShader = compile ps_4_0 fxo_entry6();
    }
}

technique StencilFill
{
    pass SpeedTree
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
            StencilFunc = NOTEQUAL;
            StencilFail = KEEP;
            StencilDepthFail = KEEP;
            StencilPass = REPLACE;
            StencilRef = 32;
            StencilMask = 240;
            StencilWriteMask = 240;
            ColorWriteMask0 = NONE;
            ColorWriteMask1 = NONE;
            ColorWriteMask2 = NONE;
            ColorWriteMask3 = NONE;
            ColorWriteMask4 = NONE;
            MultisampleEnable = false;
            AlphaToCoverage = false;
        };
        VertexShader = compile vs_4_0 fxo_entry2();
        PixelShader = compile ps_4_0 fxo_entry7();
    }
    pass OtherOpaque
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
            StencilFunc = NOTEQUAL;
            StencilFail = KEEP;
            StencilDepthFail = KEEP;
            StencilPass = REPLACE;
            StencilRef = 128;
            StencilMask = 240;
            StencilWriteMask = 240;
            ColorWriteMask0 = NONE;
            ColorWriteMask1 = NONE;
            ColorWriteMask2 = NONE;
            ColorWriteMask3 = NONE;
            ColorWriteMask4 = NONE;
            MultisampleEnable = false;
            AlphaToCoverage = false;
        };
        VertexShader = compile vs_4_0 fxo_entry2();
        PixelShader = compile ps_4_0 fxo_entry8();
    }
    pass Terrain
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
            StencilFunc = NOTEQUAL;
            StencilFail = KEEP;
            StencilDepthFail = KEEP;
            StencilPass = REPLACE;
            StencilRef = 16;
            StencilMask = 240;
            StencilWriteMask = 240;
            ColorWriteMask0 = NONE;
            ColorWriteMask1 = NONE;
            ColorWriteMask2 = NONE;
            ColorWriteMask3 = NONE;
            ColorWriteMask4 = NONE;
            MultisampleEnable = false;
            AlphaToCoverage = false;
        };
        VertexShader = compile vs_4_0 fxo_entry2();
        PixelShader = compile ps_4_0 fxo_entry9();
    }
    pass Flora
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
            StencilFunc = NOTEQUAL;
            StencilFail = KEEP;
            StencilDepthFail = KEEP;
            StencilPass = REPLACE;
            StencilRef = 64;
            StencilMask = 240;
            StencilWriteMask = 240;
            ColorWriteMask0 = NONE;
            ColorWriteMask1 = NONE;
            ColorWriteMask2 = NONE;
            ColorWriteMask3 = NONE;
            ColorWriteMask4 = NONE;
            MultisampleEnable = false;
            AlphaToCoverage = false;
        };
        VertexShader = compile vs_4_0 fxo_entry2();
        PixelShader = compile ps_4_0 fxo_entry10();
    }
}

technique Unpack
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
            StencilFunc = NOTEQUAL;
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
        VertexShader = compile vs_4_0 fxo_entry2();
        PixelShader = compile ps_4_0 fxo_entry11();
    }
}

