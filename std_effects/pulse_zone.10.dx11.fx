// Decompiled by fxopack.

struct fxo_tess_input_1 { float4 field0 : SV_Position0; float2 field1 : TEXCOORD0; };
struct fxo_tess_output_1 { float4 field0 : POSITION_SV0; float2 field1 : TEXCOORD0; };
struct fxo_tess_patch_1 { float SV_InsideTessFactor[1] : SV_InsideTessFactor; float SV_TessFactor[3] : SV_TessFactor; };
struct fxo_tess_input_2 { float4 field0 : POSITION_SV0; float2 field1 : TEXCOORD0; };
struct fxo_tess_output_2 { float4 field0 : SV_Position0; float2 field1 : TEXCOORD0; };
struct fxo_tess_patch_2 { float SV_TessFactor[3] : SV_TessFactor; float SV_InsideTessFactor[1] : SV_InsideTessFactor; };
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
bool dynamicObject < bool exposed = true; string name = "Dynamic Object"; string desc = "Whether this material should be treated as part of a dynamic object or not"; string groupName = "Material Settings.Params"; >;
bool applyOverlay < string name = "Apply overlay material"; string groupName = "Material Settings.Params"; >;
float4x4 g_world : World;
float4x4 g_prevWorld : PrevWorld;
float4x4 g_instancingStream[16] : InstancingStream;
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
float g_pulseFade = 3.0;
float g_pulseIntensity = 2.0;
float g_pulseTerrainOffset = 0.1;
float g_tessellationFactor = 10.0;
float g_height;
float3 g_transform;
bool g_groundAttached = true;
float4 g_pulseColor = float4(1.0, 0.0, 0.0, 0.5);
bool g_isColorBlind;
float4 g_zoneColorBlindness = float4(0.5137, 0.4745, 0.996, 1.0);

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
selection int g_vtColorPassFilter = 9 : [1, 6, 7, 8, 9];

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

// fxo_hull_patch_begin
fxo_tess_patch_1 fxo_hull_patch_1(InputPatch<fxo_tess_input_1, 3> vertices)
{
    float4 v0[3];
    float4 v1[3];
    fxo_tess_patch_1 patchResult;
    float4 o0 = 0;
    float4 o1 = 0;
    float4 o2 = 0;
    float4 o3 = 0;
    uint4 r0 = 0u;
    uint4 r1 = 0u;

    v0[0].xyzw = vertices[0].field0;
    v0[1].xyzw = vertices[1].field0;
    v0[2].xyzw = vertices[2].field0;
    v1[0].xy = vertices[0].field1;
    v1[1].xy = vertices[1].field1;
    v1[2].xy = vertices[2].field1;

    precise float4 fxo_precise_36 = ((-v0[1].xyzx) + v0[0].xyzx);
    uint4 fxo_ssa_36_0 = asuint((fxo_precise_36));
    uint4 fxo_expr_0 = asuint(fxo_ssa_36_0);
    uint4 fxo_expr_1 = uint4(fxo_expr_0.x, fxo_expr_0.y, fxo_expr_0.z, fxo_expr_0.x);
    precise float4 fxo_precise_53 = ((-v0[2].xxyz) + v0[1].xxyz);
    uint4 fxo_ssa_53_0 = asuint((fxo_precise_53));
    uint4 fxo_expr_2 = asuint(fxo_ssa_53_0);
    uint4 fxo_expr_3 = uint4(fxo_expr_2.y, fxo_expr_2.z, fxo_expr_2.w, fxo_expr_2.y);
    float4 fxo_expr_4 = asfloat(fxo_expr_1);
    float4 fxo_expr_5 = dot(fxo_expr_4.xyz, fxo_expr_4.xyz).xxxx;
    uint4 fxo_ssa_70_0 = asuint((sqrt(asfloat(uint4(asuint(fxo_expr_5).x, asuint(dot(asfloat(fxo_expr_3).xyz, asfloat(fxo_expr_3).xyz).xxxx).y, asuint(fxo_expr_5).x, asuint(fxo_expr_5).x)))));
    precise float4 fxo_precise_75 = (asfloat(uint4(fxo_ssa_70_0.y, fxo_ssa_70_0.y, fxo_ssa_70_0.y, fxo_ssa_70_0.y)) + asfloat(uint4(fxo_ssa_70_0.x, fxo_ssa_70_0.x, fxo_ssa_70_0.x, fxo_ssa_70_0.x)));
    uint4 fxo_ssa_75_0 = asuint((fxo_precise_75));
    precise float4 fxo_precise_82 = ((-v0[0].xyzx) + v0[2].xyzx);
    uint4 fxo_ssa_82_0 = asuint((fxo_precise_82));
    uint4 fxo_expr_6 = asuint(fxo_ssa_82_0);
    uint4 fxo_expr_7 = uint4(fxo_expr_6.x, fxo_expr_6.y, fxo_expr_6.z, fxo_expr_6.x);
    float4 fxo_expr_8 = asfloat(fxo_expr_7);
    float4 fxo_expr_9 = dot(fxo_expr_8.xyz, fxo_expr_8.xyz).xxxx;
    uint4 fxo_ssa_99_0 = asuint((sqrt(asfloat(uint4(asuint(fxo_expr_9).w, asuint(fxo_expr_9).w, asuint(fxo_expr_9).w, asuint(fxo_expr_9).w)))));
    precise float4 fxo_precise_104 = (asfloat(uint4(fxo_ssa_99_0.w, fxo_ssa_99_0.w, fxo_ssa_99_0.w, fxo_ssa_99_0.w)) + asfloat(uint4(asuint(fxo_ssa_75_0).z, asuint(fxo_ssa_75_0).z, asuint(fxo_ssa_75_0).z, asuint(fxo_ssa_75_0).z)));
    uint4 fxo_ssa_104_0 = asuint((fxo_precise_104));
    precise float4 fxo_precise_111 = mad(asfloat(uint4(asuint(fxo_ssa_104_0).z, asuint(fxo_ssa_104_0).z, asuint(fxo_ssa_104_0).z, asuint(fxo_ssa_104_0).z)), (asfloat(1056964608u)).xxxx, (-asfloat(uint4(fxo_ssa_99_0.w, fxo_ssa_99_0.w, fxo_ssa_99_0.w, fxo_ssa_99_0.w))));
    uint4 fxo_ssa_111_0 = asuint((fxo_precise_111));
    precise float4 fxo_precise_121 = mad(asfloat(uint4(asuint(fxo_ssa_104_0).z, asuint(fxo_ssa_104_0).z, asuint(fxo_ssa_104_0).z, asuint(fxo_ssa_104_0).z)), (asfloat(1056964608u)).xxxx, (-asfloat(uint4(fxo_ssa_70_0.x, fxo_ssa_70_0.x, fxo_ssa_70_0.x, fxo_ssa_70_0.x))));
    uint4 fxo_ssa_121_0 = asuint((fxo_precise_121));
    precise float4 fxo_precise_131 = (asfloat(uint4(asuint(fxo_ssa_104_0).z, asuint(fxo_ssa_104_0).z, asuint(fxo_ssa_104_0).z, asuint(fxo_ssa_104_0).z)) * (asfloat(1056964608u)).xxxx);
    uint4 fxo_ssa_131_0 = asuint((fxo_precise_131));
    precise float4 fxo_precise_138 = mad(asfloat(uint4(asuint(fxo_ssa_104_0).z, asuint(fxo_ssa_104_0).z, asuint(fxo_ssa_104_0).z, asuint(fxo_ssa_104_0).z)), (asfloat(1056964608u)).xxxx, (-asfloat(uint4(fxo_ssa_70_0.y, fxo_ssa_70_0.y, fxo_ssa_70_0.y, fxo_ssa_70_0.y))));
    uint4 fxo_ssa_138_0 = asuint((fxo_precise_138));
    precise float4 fxo_precise_148 = (asfloat(uint4(asuint(fxo_ssa_121_0).x, asuint(fxo_ssa_121_0).x, asuint(fxo_ssa_121_0).x, asuint(fxo_ssa_121_0).x)) * asfloat(uint4(asuint(fxo_ssa_131_0).x, asuint(fxo_ssa_131_0).x, asuint(fxo_ssa_131_0).x, asuint(fxo_ssa_131_0).x)));
    uint4 fxo_ssa_148_0 = asuint((fxo_precise_148));
    precise float4 fxo_precise_155 = (asfloat(uint4(asuint(fxo_ssa_138_0).y, asuint(fxo_ssa_138_0).y, asuint(fxo_ssa_138_0).y, asuint(fxo_ssa_138_0).y)) * asfloat(uint4(asuint(fxo_ssa_148_0).x, asuint(fxo_ssa_148_0).x, asuint(fxo_ssa_148_0).x, asuint(fxo_ssa_148_0).x)));
    uint4 fxo_ssa_155_0 = asuint((fxo_precise_155));
    precise float4 fxo_precise_162 = (asfloat(uint4(asuint(fxo_ssa_111_0).w, asuint(fxo_ssa_111_0).w, asuint(fxo_ssa_111_0).w, asuint(fxo_ssa_111_0).w)) * asfloat(uint4(asuint(fxo_ssa_155_0).x, asuint(fxo_ssa_155_0).x, asuint(fxo_ssa_155_0).x, asuint(fxo_ssa_155_0).x)));
    uint4 fxo_ssa_162_0 = asuint((fxo_precise_162));
    uint4 fxo_ssa_169_0 = asuint((sqrt(asfloat(uint4(asuint(fxo_ssa_162_0).x, asuint(fxo_ssa_162_0).x, asuint(fxo_ssa_162_0).x, asuint(fxo_ssa_162_0).x)))));
    precise float4 fxo_precise_174 = (asfloat(uint4(fxo_ssa_169_0.x, fxo_ssa_169_0.x, fxo_ssa_169_0.x, fxo_ssa_169_0.x)) / float4(g_pulseFade, g_pulseIntensity, g_pulseTerrainOffset, g_tessellationFactor).wwww);
    uint4 fxo_ssa_174_0 = asuint((fxo_precise_174));
    r0.x = asuint(fxo_ssa_174_0).x;
    r0.y = asuint(fxo_ssa_138_0).y;
    r0.z = asuint(fxo_ssa_104_0).z;
    r0.w = asuint(fxo_ssa_111_0).w;
    r1.x = asuint(fxo_ssa_131_0).x;
    r1.yz = asuint(fxo_ssa_82_0).yz;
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
struct VS_OUTPUT
{
    float4 sv_position0 : SV_Position0;
    float2 texcoord0 : TEXCOORD0;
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
    float2 sum = input.position0.xz + g_transform.xz;
    output.sv_position0 = float4(sum.x, input.position0.y, sum.y, input.position0.w);
    output.texcoord0 = input.texcoord0;
    return output;
}

PS_OUTPUT fxo_entry1(VS_OUTPUT input)
{
    PS_OUTPUT output;
    output.sv_target0 = float4(g_isColorBlind ? g_zoneColorBlindness.xyz : g_pulseColor.xyz,
        (sin(g_pulseIntensity * g_time.x) + 1.0) / g_pulseFade);
    return output;
}


[domain("tri")]
fxo_tess_output_2 fxo_entry2(fxo_tess_patch_2 patchConstants, float3 domainLocation : SV_DomainLocation, const OutputPatch<fxo_tess_input_2, 3> vertices)
{
    float4 v0[3];
    float4 v1[3];
    float4 o0 = 0;
    float4 o1 = 0;
    fxo_tess_output_2 stageVertex;
    float4 patch0 = 0;
    float4 patch1 = 0;
    float4 patch2 = 0;
    float4 patch3 = 0;
    float4 domainPoint = float4(domainLocation, 0.0f);
    uint4 r0 = 0u;
    uint4 r1 = 0u;
    uint4 r2 = 0u;

    v0[0].xyzw = vertices[0].field0;
    v0[1].xyzw = vertices[1].field0;
    v0[2].xyzw = vertices[2].field0;
    v1[0].xy = vertices[0].field1;
    v1[1].xy = vertices[1].field1;
    v1[2].xy = vertices[2].field1;
    patch0.x = patchConstants.SV_TessFactor[0];
    patch1.x = patchConstants.SV_TessFactor[1];
    patch2.x = patchConstants.SV_TessFactor[2];
    patch3.x = patchConstants.SV_InsideTessFactor[0];

    precise float4 fxo_tmp_precise_s1 = (float4(1.0f, 1.0f, 1.0f, 1.0f) / float4(g_atlasDescHM.grid.x, g_atlasDescHM.grid.y, g_atlasDescHM.grid.z, g_atlasDescHM.grid.w).zwzz);
    uint4 fxo_tmp_ssa_s2 = asuint((fxo_tmp_precise_s1));
    precise float4 fxo_tmp_precise_s3 = (asfloat(uint4(asuint(fxo_tmp_ssa_s2).x, asuint(fxo_tmp_ssa_s2).y, asuint(fxo_tmp_ssa_s2).x, asuint(fxo_tmp_ssa_s2).x)) + float4(-1.0f, -1.0f, 0.0f, 0.0f));
    uint4 fxo_tmp_ssa_s4 = asuint((fxo_tmp_precise_s3));
    precise float4 fxo_tmp_precise_s5 = (domainPoint.yyyy * v0[1].xxxz);
    uint4 fxo_tmp_ssa_s6 = asuint((fxo_tmp_precise_s5));
    precise float4 fxo_tmp_precise_s7 = mad(v0[0].xxxz, domainPoint.xxxx, asfloat(uint4(asuint(fxo_tmp_ssa_s6).z, asuint(fxo_tmp_ssa_s6).z, asuint(fxo_tmp_ssa_s6).z, asuint(fxo_tmp_ssa_s6).w)));
    uint4 fxo_tmp_ssa_s8 = asuint((fxo_tmp_precise_s7));
    precise float4 fxo_tmp_precise_s9 = mad(domainPoint.zzzz, v0[2].xxxz, asfloat(uint4(asuint(fxo_tmp_ssa_s8).z, asuint(fxo_tmp_ssa_s8).z, asuint(fxo_tmp_ssa_s8).z, asuint(fxo_tmp_ssa_s8).w)));
    uint4 fxo_tmp_ssa_s10 = asuint((fxo_tmp_precise_s9));
    uint4 fxo_tmp_ssa_s11 = asuint((max(asfloat(uint4(asuint(fxo_tmp_ssa_s10).z, asuint(fxo_tmp_ssa_s10).w, asuint(fxo_tmp_ssa_s10).z, asuint(fxo_tmp_ssa_s10).z)), float4(g_atlasDescHM.bound.x, g_atlasDescHM.bound.y, g_atlasDescHM.bound.z, g_atlasDescHM.bound.w).xyxx)));
    uint4 fxo_tmp_ssa_s12 = asuint((min(asfloat(uint4(fxo_tmp_ssa_s11.x, fxo_tmp_ssa_s11.y, fxo_tmp_ssa_s11.x, fxo_tmp_ssa_s11.x)), float4(g_atlasDescHM.bound.x, g_atlasDescHM.bound.y, g_atlasDescHM.bound.z, g_atlasDescHM.bound.w).zwzz)));
    precise float4 fxo_tmp_precise_s13 = (asfloat(uint4(fxo_tmp_ssa_s12.x, fxo_tmp_ssa_s12.y, fxo_tmp_ssa_s12.x, fxo_tmp_ssa_s12.x)) + (-float4(g_atlasDescHM.bound.x, g_atlasDescHM.bound.y, g_atlasDescHM.bound.z, g_atlasDescHM.bound.w).xyxx));
    uint4 fxo_tmp_ssa_s14 = asuint((fxo_tmp_precise_s13));
    precise float4 fxo_tmp_precise_s15 = (asfloat(uint4(asuint(fxo_tmp_ssa_s14).x, asuint(fxo_tmp_ssa_s14).x, asuint(fxo_tmp_ssa_s14).x, asuint(fxo_tmp_ssa_s14).y)) * float4(g_atlasDescHM.grid.x, g_atlasDescHM.grid.y, g_atlasDescHM.grid.z, g_atlasDescHM.grid.w).xxxy);
    uint4 fxo_tmp_ssa_s16 = asuint((fxo_tmp_precise_s15));
    uint4 fxo_tmp_ssa_s17 = asuint((floor(asfloat(uint4(asuint(fxo_tmp_ssa_s16).z, asuint(fxo_tmp_ssa_s16).z, asuint(fxo_tmp_ssa_s16).z, asuint(fxo_tmp_ssa_s16).w)))));
    uint4 fxo_tmp_ssa_s18 = asuint((max(asfloat(uint4(fxo_tmp_ssa_s17.z, fxo_tmp_ssa_s17.z, fxo_tmp_ssa_s17.z, fxo_tmp_ssa_s17.w)), float4(0.0f, 0.0f, 0.0f, 0.0f))));
    uint4 fxo_tmp_ssa_s19 = asuint((min(asfloat(uint4(asuint(fxo_tmp_ssa_s4).x, asuint(fxo_tmp_ssa_s4).y, asuint(fxo_tmp_ssa_s4).x, asuint(fxo_tmp_ssa_s4).x)), asfloat(uint4(fxo_tmp_ssa_s18.z, fxo_tmp_ssa_s18.w, fxo_tmp_ssa_s18.z, fxo_tmp_ssa_s18.z)))));
    precise float4 fxo_tmp_precise_s20 = (asfloat(uint4(fxo_tmp_ssa_s19.x, fxo_tmp_ssa_s19.x, fxo_tmp_ssa_s19.x, fxo_tmp_ssa_s19.y)) + float4(0.0f, 0.0f, 0.5f, 0.5f));
    uint4 fxo_tmp_ssa_s21 = asuint((fxo_tmp_precise_s20));
    precise float4 fxo_tmp_precise_s22 = mad(asfloat(uint4(asuint(fxo_tmp_ssa_s14).x, asuint(fxo_tmp_ssa_s14).y, asuint(fxo_tmp_ssa_s14).x, asuint(fxo_tmp_ssa_s14).x)), float4(g_atlasDescHM.grid.x, g_atlasDescHM.grid.y, g_atlasDescHM.grid.z, g_atlasDescHM.grid.w).xyxx, (-asfloat(uint4(fxo_tmp_ssa_s19.x, fxo_tmp_ssa_s19.y, fxo_tmp_ssa_s19.x, fxo_tmp_ssa_s19.x))));
    uint4 fxo_tmp_ssa_s23 = asuint((fxo_tmp_precise_s22));
    precise float4 fxo_tmp_precise_s24 = (asfloat(uint4(asuint(fxo_tmp_ssa_s21).z, asuint(fxo_tmp_ssa_s21).w, asuint(fxo_tmp_ssa_s21).z, asuint(fxo_tmp_ssa_s21).z)) * float4(g_atlasDescHM.grid.x, g_atlasDescHM.grid.y, g_atlasDescHM.grid.z, g_atlasDescHM.grid.w).zwzz);
    uint4 fxo_tmp_ssa_s25 = asuint((fxo_tmp_precise_s24));
    uint4 fxo_tmp_ssa_s26 = asuint((tex2Dlod(atlasIndirectHMSampler, float4(asfloat(uint4(asuint(fxo_tmp_ssa_s25).x, asuint(fxo_tmp_ssa_s25).y, asuint(fxo_tmp_ssa_s25).x, asuint(fxo_tmp_ssa_s25).x)).xy, 0.0f, (0.0f).xxxx.x)).xyzw));
    precise float4 fxo_tmp_precise_s27 = (asfloat(uint4(fxo_tmp_ssa_s26.x, fxo_tmp_ssa_s26.x, fxo_tmp_ssa_s26.x, fxo_tmp_ssa_s26.x)) * float4(g_atlasDescHM.grid.x, g_atlasDescHM.grid.y, g_atlasDescHM.grid.z, g_atlasDescHM.grid.w).zzzz);
    uint4 fxo_tmp_ssa_s28 = asuint((fxo_tmp_precise_s27));
    uint fxo_tmp_expr_s29 = asuint(fxo_tmp_ssa_s28).y;
    uint4 fxo_tmp_ssa_s30 = asuint((floor(asfloat(uint4(fxo_tmp_expr_s29, fxo_tmp_expr_s29, fxo_tmp_expr_s29, fxo_tmp_expr_s29)))));
    precise float4 fxo_tmp_precise_s31 = (asfloat(uint4(fxo_tmp_ssa_s30.y, fxo_tmp_ssa_s30.y, fxo_tmp_ssa_s30.y, fxo_tmp_ssa_s30.y)) / float4(g_atlasDescHM.grid.x, g_atlasDescHM.grid.y, g_atlasDescHM.grid.z, g_atlasDescHM.grid.w).zzzz);
    uint4 fxo_tmp_ssa_s32 = asuint((fxo_tmp_precise_s31));
    uint fxo_tmp_expr_s33 = asuint(fxo_tmp_ssa_s32).y;
    precise float4 fxo_tmp_precise_s34 = ((-asfloat(uint4(fxo_tmp_expr_s33, fxo_tmp_expr_s33, fxo_tmp_expr_s33, fxo_tmp_expr_s33))) + asfloat(uint4(fxo_tmp_ssa_s26.x, fxo_tmp_ssa_s26.x, fxo_tmp_ssa_s26.x, fxo_tmp_ssa_s26.x)));
    uint4 fxo_tmp_ssa_s35 = asuint((fxo_tmp_precise_s34));
    uint fxo_tmp_expr_s36 = asuint(fxo_tmp_ssa_s35).x;
    uint4 fxo_tmp_ssa_s37 = asuint((floor(asfloat(uint4(fxo_tmp_expr_s36, fxo_tmp_expr_s36, fxo_tmp_expr_s36, fxo_tmp_expr_s36)))));
    precise float4 fxo_tmp_precise_s38 = (asfloat(uint4(fxo_tmp_ssa_s37.x, fxo_tmp_ssa_s30.y, fxo_tmp_ssa_s37.x, fxo_tmp_ssa_s37.x)) + float4(1.0f, 1.0f, 0.0f, 0.0f));
    uint4 fxo_tmp_ssa_s39 = asuint((fxo_tmp_precise_s38));
    precise float4 fxo_tmp_precise_s40 = mad(asfloat(uint4(fxo_tmp_ssa_s37.x, fxo_tmp_ssa_s37.x, fxo_tmp_ssa_s37.x, fxo_tmp_ssa_s30.y)), float4(g_atlasDescHM.tex.x, g_atlasDescHM.tex.y, g_atlasDescHM.tex.z, g_atlasDescHM.tex.w).zzzz, float4(g_atlasDescHM.tex.x, g_atlasDescHM.tex.y, g_atlasDescHM.tex.z, g_atlasDescHM.tex.w).wwww);
    uint4 fxo_tmp_ssa_s41 = asuint((fxo_tmp_precise_s40));
    precise float4 fxo_tmp_precise_s42 = (asfloat(uint4(asuint(fxo_tmp_ssa_s41).z, asuint(fxo_tmp_ssa_s41).z, asuint(fxo_tmp_ssa_s41).z, asuint(fxo_tmp_ssa_s41).w)) + float4(0.0f, 0.0f, 0.5f, 0.5f));
    uint4 fxo_tmp_ssa_s43 = asuint((fxo_tmp_precise_s42));
    precise float4 fxo_tmp_precise_s44 = (asfloat(uint4(asuint(fxo_tmp_ssa_s43).z, asuint(fxo_tmp_ssa_s43).z, asuint(fxo_tmp_ssa_s43).z, asuint(fxo_tmp_ssa_s43).w)) * float4(g_atlasDescHM.tex.x, g_atlasDescHM.tex.y, g_atlasDescHM.tex.z, g_atlasDescHM.tex.w).xxxy);
    uint4 fxo_tmp_ssa_s45 = asuint((fxo_tmp_precise_s44));
    precise float4 fxo_tmp_precise_s46 = mad(asfloat(uint4(asuint(fxo_tmp_ssa_s39).x, asuint(fxo_tmp_ssa_s39).y, asuint(fxo_tmp_ssa_s39).x, asuint(fxo_tmp_ssa_s39).x)), float4(g_atlasDescHM.tex.x, g_atlasDescHM.tex.y, g_atlasDescHM.tex.z, g_atlasDescHM.tex.w).zzzz, (-float4(g_atlasDescHM.tex.x, g_atlasDescHM.tex.y, g_atlasDescHM.tex.z, g_atlasDescHM.tex.w).wwww));
    uint4 fxo_tmp_ssa_s47 = asuint((fxo_tmp_precise_s46));
    precise float4 fxo_tmp_precise_s48 = (asfloat(uint4(asuint(fxo_tmp_ssa_s47).x, asuint(fxo_tmp_ssa_s47).y, asuint(fxo_tmp_ssa_s47).x, asuint(fxo_tmp_ssa_s47).x)) + float4(-0.5f, -0.5f, 0.0f, 0.0f));
    uint4 fxo_tmp_ssa_s49 = asuint((fxo_tmp_precise_s48));
    precise float4 fxo_tmp_precise_s50 = mad(asfloat(uint4(asuint(fxo_tmp_ssa_s49).x, asuint(fxo_tmp_ssa_s49).y, asuint(fxo_tmp_ssa_s49).x, asuint(fxo_tmp_ssa_s49).x)), float4(g_atlasDescHM.tex.x, g_atlasDescHM.tex.y, g_atlasDescHM.tex.z, g_atlasDescHM.tex.w).xyxx, (-asfloat(uint4(asuint(fxo_tmp_ssa_s45).z, asuint(fxo_tmp_ssa_s45).w, asuint(fxo_tmp_ssa_s45).z, asuint(fxo_tmp_ssa_s45).z))));
    uint4 fxo_tmp_ssa_s51 = asuint((fxo_tmp_precise_s50));
    precise float4 fxo_tmp_precise_s52 = mad(asfloat(uint4(asuint(fxo_tmp_ssa_s23).x, asuint(fxo_tmp_ssa_s23).y, asuint(fxo_tmp_ssa_s23).x, asuint(fxo_tmp_ssa_s23).x)), asfloat(uint4(asuint(fxo_tmp_ssa_s51).x, asuint(fxo_tmp_ssa_s51).y, asuint(fxo_tmp_ssa_s51).x, asuint(fxo_tmp_ssa_s51).x)), asfloat(uint4(asuint(fxo_tmp_ssa_s45).z, asuint(fxo_tmp_ssa_s45).w, asuint(fxo_tmp_ssa_s45).z, asuint(fxo_tmp_ssa_s45).z)));
    uint4 fxo_tmp_ssa_s53 = asuint((fxo_tmp_precise_s52));
    uint4 fxo_tmp_ssa_s54 = asuint((tex2Dlod(atlasTilesHMSampler, float4(asfloat(uint4(asuint(fxo_tmp_ssa_s53).x, asuint(fxo_tmp_ssa_s53).y, asuint(fxo_tmp_ssa_s53).x, asuint(fxo_tmp_ssa_s53).x)).xy, 0.0f, (0.0f).xxxx.x)).xyzw));
    precise float4 fxo_tmp_precise_s55 = (asfloat(uint4(fxo_tmp_ssa_s54.x, fxo_tmp_ssa_s54.x, fxo_tmp_ssa_s54.x, fxo_tmp_ssa_s54.x)) + float4(g_pulseFade, g_pulseIntensity, g_pulseTerrainOffset, g_tessellationFactor).zzzz);
    uint4 fxo_tmp_ssa_s56 = asuint((fxo_tmp_precise_s55));
    precise float4 fxo_tmp_expr_s57 = float4(g_height, g_transform.x, g_transform.y, g_transform.z);
    precise float4 fxo_tmp_precise_s58 = (fxo_tmp_expr_s57.zzzz + fxo_tmp_expr_s57.xxxx);
    uint4 fxo_tmp_ssa_s59 = asuint((fxo_tmp_precise_s58));
    uint fxo_tmp_expr_s60 = asuint(fxo_tmp_ssa_s56).x;
    uint fxo_tmp_expr_s61 = asuint(fxo_tmp_ssa_s59).y;
    uint4 fxo_tmp_ssa_s62 = asuint((asuint(float4(asfloat((g_groundAttached) ? 0xffffffffu : 0u), 0.0f, 0.0f, 0.0f).xxxx) != 0u ? asfloat(uint4(fxo_tmp_expr_s60, fxo_tmp_expr_s60, fxo_tmp_expr_s60, fxo_tmp_expr_s60)) : asfloat(uint4(fxo_tmp_expr_s61, fxo_tmp_expr_s61, fxo_tmp_expr_s61, fxo_tmp_expr_s61))));
    precise float4 fxo_tmp_precise_s63 = (asfloat(uint4(fxo_tmp_ssa_s62.x, fxo_tmp_ssa_s62.x, fxo_tmp_ssa_s62.x, fxo_tmp_ssa_s62.x)) * float4(g_viewProjMat[1][0], g_viewProjMat[1][1], g_viewProjMat[1][2], g_viewProjMat[1][3]));
    uint fxo_tmp_expr_s64 = asuint(fxo_tmp_ssa_s10).z;
    precise float4 fxo_tmp_precise_s65 = mad(asfloat(uint4(fxo_tmp_expr_s64, fxo_tmp_expr_s64, fxo_tmp_expr_s64, fxo_tmp_expr_s64)), float4(g_viewProjMat[0][0], g_viewProjMat[0][1], g_viewProjMat[0][2], g_viewProjMat[0][3]), fxo_tmp_precise_s63);
    uint fxo_tmp_expr_s66 = asuint(fxo_tmp_ssa_s10).w;
    precise float4 fxo_tmp_precise_s67 = mad(asfloat(uint4(fxo_tmp_expr_s66, fxo_tmp_expr_s66, fxo_tmp_expr_s66, fxo_tmp_expr_s66)), float4(g_viewProjMat[2][0], g_viewProjMat[2][1], g_viewProjMat[2][2], g_viewProjMat[2][3]), fxo_tmp_precise_s65);
    precise float4 fxo_tmp_precise_s68 = (fxo_tmp_precise_s67 + float4(g_viewProjMat[3][0], g_viewProjMat[3][1], g_viewProjMat[3][2], g_viewProjMat[3][3]));
    o0.xyzw = (fxo_tmp_precise_s68).xyzw;
    o1.xy = (v1[0].xyxx).xy;
    r0.xyzw = asuint(fxo_tmp_precise_s67).xyzw;
    r1.xyzw = asuint(fxo_tmp_precise_s65).xyzw;
    r2.x = fxo_tmp_ssa_s37.x;
    r2.y = fxo_tmp_ssa_s30.y;
    stageVertex.field0 = o0.xyzw;
    stageVertex.field1 = o1.xy;
    return stageVertex;
}


[domain("tri")]
[partitioning("integer")]
[outputtopology("triangle_cw")]
[outputcontrolpoints(3)]
[patchconstantfunc("fxo_hull_patch_1")]
fxo_tess_output_1 fxo_entry3(InputPatch<fxo_tess_input_1, 3> vertices, uint controlPointID : SV_OutputControlPointID)
{
    fxo_tess_output_1 stageVertex;
    stageVertex.field0 = vertices[controlPointID].field0;
    stageVertex.field1 = vertices[controlPointID].field1;
    return stageVertex;
}

technique ColorTransparent < int renderType = 0; int channelType = 1; bool skinned = false; bool instanced = false; bool dualUV = false; >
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
            CullMode = NONE;
            FillMode = SOLID;
            StencilFunc = ALWAYS;
            StencilFail = KEEP;
            StencilDepthFail = KEEP;
            StencilPass = REPLACE;
            StencilRef = 128;
            StencilMask = 240;
            StencilWriteMask = 240;
            ColorWriteMask0 = RED | GREEN | BLUE;
            ColorWriteMask1 = ALL;
            ColorWriteMask2 = ALL;
            ColorWriteMask3 = ALL;
            ColorWriteMask4 = NONE;
            MultisampleEnable = false;
            AlphaToCoverage = false;
        };
        VertexShader = compile vs_4_0 fxo_entry0();
        PixelShader = compile ps_4_0 fxo_entry1();
        HullShader = compile hs_5_0 fxo_entry3();
        DomainShader = compile ds_5_0 fxo_entry2();
    }
}

