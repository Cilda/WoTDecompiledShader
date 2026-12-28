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

struct AFCascade
{
    float4x4 textureMatrix;
    float4x4 cullMatrix;
};

struct InstanceAligned
{
    float4 pos;
    float4 right_lod;
    float4 up_opacity;
    float4 scale_ndist;
    float4 tint;
};

struct WindAnimationParams
{
    float4 global;
    float4 branch;
    float4 branchTwitch;
    float4 branchAdherences;
    float4 leaf1Ripple;
    float4 leaf1Tumble;
    float4 leaf1Twitch;
    float4 leaf1Roll;
    float4 frondRipple;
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

ubuffer WindSamplingParams
{
    float4 g_worldCenter;
    float4 g_worldCorner;
    float4 g_worldBounds;
    float4 g_worldBoundsInv;
    uint4 g_windMapDimensions;
    int4 g_cameraShift;
    float g_windDeltaTime;
    float g_windGrassInfluence;
    float g_windPadding2;
    float g_windPadding3;
};

ubuffer InstancingBuffer
{
    InstanceAligned g_instances[20];
};

ubuffer WindAnimation
{
    WindAnimationParams g_windAnimationParams;
    WindAnimationParams g_prevWindAnimationParams;
    bool g_windBranchOscComplex;
    float4 g_windVector;
};

// --- loose global constants ($Globals) ---
float2 g_FSQuadTCAdjust;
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
int g_modelType;
float g_modelHeightUnscaled;
int g_lightingModel = 1;
bool g_computeFaceNormal;
bool g_mirrorFaceNormal;
bool g_normalMapEnabled;
bool g_detailMapEnabled;
bool g_tintMapEnabled;
int g_tintMapType;
int g_windQuality;
bool g_grassCrossFade = true;
bool g_sniperMode;
int g_forceFieldMode = 1;
float4 g_cameraTarget;
float4 g_spaceBound;
float4 g_spaceBorder;
float4 g_grassExtent;
float4 g_lodProfile = float4(0.0, 100.0, 400.0, 800.0);
float g_alphaThreshold = 0.25;
float4 g_materialUsage;
float2 g_floraDeform;
float2 g_tintProj;
float2 g_tintParams = float2(1.0, 1.0);
float4 g_terrainBlendParams = float4(40.0, 80.0, 20.0, 0.0);
float4 g_terrainBlendMaterial = float4(0.2, 0.2, 0.0, 0.0);
float4 g_windUV;
float4 g_windUVPrev;
float4 g_windGrass;
float2 g_windGrassOscillation;
float4 g_grassScaleParams;
float g_grassScaleDistance;
int g_grassSniperModeBhvr;
float g_displaceDistance;
float g_grassDegenDisplThreshold;
float g_billboardConvexity = 1.0;
float4 g_billboardCameraPosition = float4(0.0, 0.0, 0.0, 1.0);
float4 g_billboardCameraRotation = float4(1.0, 0.0, 0.0, 1.0);
float g_frameTimestamp;
float g_hangingGrassThreshold = 0.2;
float4x4 g_collisionBody;
int g_forceAnimationType;
float g_forceFactor = 1.0;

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
selection bool g_gbufferDepthClip = false : [true, false];
selection int g_drawMode = 0 : [0];
selection int g_sptMipLodBias = 0 : [0, 1];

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
Texture3D g_windMap;
Texture2D g_diffuseMap;
Texture2D g_normalMap;
Texture2D g_specularMap;
Texture2D g_tintMap;
Texture2D g_detailDiffuseMap;
Texture2D g_detailNormalMap;
RWTexture3D g_windInputXRW;
RWTexture3D g_windInputYRW;
RWTexture3D g_windInputZRW;

sampler diffuseSamplerLeavesSampler = sampler_state
{
    Texture = g_diffuseMap;
    SamplerState = SamplerState {
        AddressU = WRAP;
        AddressV = WRAP;
        AddressW = WRAP;
        MinFilter = g_minMagFilter;
        MagFilter = LINEAR;
        MipFilter = g_mipFilter;
        MaxAnisotropy = (g_maxAnisotropy == 16) ? 8 : (g_maxAnisotropy == 8) ? 4 : (g_maxAnisotropy == 4) ? 2 : 1;
        MipLODBias = (g_sptMipLodBias == 0) ? (g_mipMapLodBias == 0) ? 0.0 : (g_mipMapLodBias == 1) ? -0.1 : -1.0 : (g_mipMapLodBias == 0) ? -0.5 : (g_mipMapLodBias == 1) ? -0.6 : -1.5;
    };
};

sampler noiseMapSampler = sampler_state
{
    Texture = g_noiseMap;
    SamplerState = SamplerState {
        AddressU = WRAP;
        AddressV = WRAP;
        AddressW = WRAP;
        MinFilter = LINEAR;
        MagFilter = LINEAR;
        MipFilter = POINT;
        MaxAnisotropy = 1;
        MipLODBias = 0.0;
    };
};

struct VS_OUTPUT
{
    float4 sv_position0 : SV_Position0;
    float3 texcoord0 : TEXCOORD0;
};

struct PS_OUTPUT
{
    float4 sv_target0 : SV_Target0;
};

struct VS_OUTPUT_1
{
    float4 sv_position0 : SV_Position0;
    float4 texcoord0 : TEXCOORD0;
    float3 texcoord1 : TEXCOORD1;
    float3 texcoord2 : TEXCOORD2;
};

struct VS_OUTPUT_2
{
    float4 sv_position0 : SV_Position0;
    float4 color0 : COLOR0;
    float3 texcoord0 : TEXCOORD0;
    float4 texcoord1 : TEXCOORD1;
    float3 color1 : COLOR1;
    float4 texcoord2 : TEXCOORD2;
};

struct VS_INPUT
{
    float4 position0 : POSITION0;
    float4 position1 : POSITION1;
    float4 position2 : POSITION2;
    float2 texcoord0 : TEXCOORD0;
    float4 texcoord1 : TEXCOORD1;
    float4 texcoord2 : TEXCOORD2;
    float4 normal0 : NORMAL0;
    float4 tangent0 : TANGENT0;
};

struct VS_INPUT_1
{
    float4 position0 : POSITION0;
    float4 position1 : POSITION1;
    float4 position2 : POSITION2;
    float2 texcoord0 : TEXCOORD0;
    float4 texcoord1 : TEXCOORD1;
    float4 texcoord2 : TEXCOORD2;
    float4 normal0 : NORMAL0;
    float4 tangent0 : TANGENT0;
    float4 texcoord3 : TEXCOORD3;
    float4 texcoord4 : TEXCOORD4;
    float4 texcoord5 : TEXCOORD5;
    float4 texcoord6 : TEXCOORD6;
    float4 texcoord7 : TEXCOORD7;
};

VS_OUTPUT fxo_entry0(VS_INPUT input)
{
    VS_OUTPUT output;
    float3 blended = lerp(input.position0.xyz, input.position1.xyz, g_instances[0].right_lod.w
        - floor(g_instances[0].right_lod.w));
    float3 product = blended.y * g_instances[0].up_opacity.xyz;
    float2 product1 = g_instances[0].scale_ndist.x / g_instances[0].scale_ndist.y * blended.xz;

    output.sv_position0 = mul(float4((product1.y
        * (g_instances[0].right_lod.yzx * g_instances[0].up_opacity.zxy - g_instances[0].right_lod.zxy
        * g_instances[0].up_opacity.yzx) + (product1.x * g_instances[0].right_lod.xyz + product))
        * g_instances[0].scale_ndist.y + g_instances[0].pos.xyz, 1.0), g_viewProjMat) + float4(-0.025, 0.0, 0.0, 0.0);
    output.texcoord0 = float3(input.texcoord0, input.normal0.w);

    return output;
}

PS_OUTPUT fxo_entry1(VS_OUTPUT input)
{
    PS_OUTPUT output;
    float4 diffuseMapSample = tex2D(diffuseSamplerLeavesSampler, input.texcoord0.xy);

    if (diffuseMapSample.w - g_alphaThreshold < 0.0)
    {
        discard;
    }

    output.sv_target0 = float4(diffuseMapSample.xyz * max(input.texcoord0.z, 0.4), diffuseMapSample.w);

    return output;
}

VS_OUTPUT fxo_entry2(VS_INPUT input)
{
    VS_OUTPUT output;
    float3 blended = lerp(input.position0.xyz, input.position1.xyz, g_instances[0].right_lod.w
        - floor(g_instances[0].right_lod.w));
    float3 product = blended.y * g_instances[0].up_opacity.xyz;
    float2 product1 = g_instances[0].scale_ndist.x / g_instances[0].scale_ndist.y * blended.xz;

    output.sv_position0 = mul(float4((product1.y
        * (g_instances[0].right_lod.yzx * g_instances[0].up_opacity.zxy - g_instances[0].right_lod.zxy
        * g_instances[0].up_opacity.yzx) + (product1.x * g_instances[0].right_lod.xyz + product))
        * g_instances[0].scale_ndist.y + g_instances[0].pos.xyz, 1.0), g_viewProjMat) + float4(0.025, 0.0, 0.0, 0.0);
    output.texcoord0 = float3(input.texcoord0, input.normal0.w);

    return output;
}

VS_OUTPUT fxo_entry3(VS_INPUT input)
{
    VS_OUTPUT output;
    float3 blended = lerp(input.position0.xyz, input.position1.xyz, g_instances[0].right_lod.w
        - floor(g_instances[0].right_lod.w));
    float3 product = blended.y * g_instances[0].up_opacity.xyz;
    float2 product1 = g_instances[0].scale_ndist.x / g_instances[0].scale_ndist.y * blended.xz;

    output.sv_position0 = mul(float4((product1.y
        * (g_instances[0].right_lod.yzx * g_instances[0].up_opacity.zxy - g_instances[0].right_lod.zxy
        * g_instances[0].up_opacity.yzx) + (product1.x * g_instances[0].right_lod.xyz + product))
        * g_instances[0].scale_ndist.y + g_instances[0].pos.xyz, 1.0), g_viewProjMat) + float4(0.0, -0.025, 0.0, 0.0);
    output.texcoord0 = float3(input.texcoord0, input.normal0.w);

    return output;
}

VS_OUTPUT fxo_entry4(VS_INPUT input)
{
    VS_OUTPUT output;
    float3 blended = lerp(input.position0.xyz, input.position1.xyz, g_instances[0].right_lod.w
        - floor(g_instances[0].right_lod.w));
    float3 product = blended.y * g_instances[0].up_opacity.xyz;
    float2 product1 = g_instances[0].scale_ndist.x / g_instances[0].scale_ndist.y * blended.xz;

    output.sv_position0 = mul(float4((product1.y
        * (g_instances[0].right_lod.yzx * g_instances[0].up_opacity.zxy - g_instances[0].right_lod.zxy
        * g_instances[0].up_opacity.yzx) + (product1.x * g_instances[0].right_lod.xyz + product))
        * g_instances[0].scale_ndist.y + g_instances[0].pos.xyz, 1.0), g_viewProjMat) + float4(0.0, 0.025, 0.0, 0.0);
    output.texcoord0 = float3(input.texcoord0, input.normal0.w);

    return output;
}

VS_OUTPUT fxo_entry5(VS_INPUT input)
{
    VS_OUTPUT output;
    float3 blended = lerp(input.position0.xyz, input.position1.xyz, g_instances[0].right_lod.w
        - floor(g_instances[0].right_lod.w));
    float2 product = g_instances[0].scale_ndist.x / g_instances[0].scale_ndist.y * blended.xz;

    output.sv_position0 = mul(float4((product.y
        * (g_instances[0].right_lod.yzx * g_instances[0].up_opacity.zxy - g_instances[0].right_lod.zxy
        * g_instances[0].up_opacity.yzx)
        + (product.x * g_instances[0].right_lod.xyz + blended.y * g_instances[0].up_opacity.xyz))
        * g_instances[0].scale_ndist.y + g_instances[0].pos.xyz, 1.0), g_viewProjMat);
    output.texcoord0 = float3(input.texcoord0, input.normal0.w);

    return output;
}

VS_OUTPUT_1 fxo_entry6(VS_INPUT input)
{
    VS_OUTPUT_1 output;
    float3 blended = lerp(input.position0.xyz, input.position1.xyz, g_instances[0].right_lod.w
        - floor(g_instances[0].right_lod.w));
    float2 product = g_instances[0].scale_ndist.x / g_instances[0].scale_ndist.y * blended.xz;
    float3 sum = g_instances[0].right_lod.xyz * g_instances[0].up_opacity.yzx - g_instances[0].right_lod.yzx
        * g_instances[0].up_opacity.xyz;
    float3 sum1 = (product.y * sum
        + (product.x * g_instances[0].right_lod.zxy + blended.y * g_instances[0].up_opacity.zxy))
        * g_instances[0].scale_ndist.y + g_instances[0].pos.zxy;
    float4 transformed = mul(float4(sum1.yzx, 1.0), g_viewProjMat);

    output.sv_position0 = transformed;
    output.texcoord0 = float4(input.texcoord0, saturate(g_instances[0].right_lod.w - 2.0), transformed.w);
    output.texcoord1 = sum1.yzx;
    output.texcoord2 = input.normal0.z * sum.yzx
        + (input.normal0.x * g_instances[0].right_lod.xyz + input.normal0.y * g_instances[0].up_opacity.xyz);

    return output;
}

PS_OUTPUT fxo_entry7(VS_OUTPUT_1 input)
{
    PS_OUTPUT output;
    float sum = 1.0 - input.texcoord0.z;
    float4 noiseMapSample = tex2D(noiseMapSampler, input.sv_position0.xy * 0.0078125);
    float value;

    if (sum < 0.9375)
    {
        value = floor(sum + noiseMapSample.y);
    }
    else
    {
        value = 1.0;
    }

    if (tex2D(diffuseSamplerLeavesSampler, input.texcoord0.xy).w * value - g_alphaThreshold < 0.0)
    {
        discard;
    }

    output.sv_target0 = 0.0;

    return output;
}

VS_OUTPUT_2 fxo_entry8(VS_INPUT input)
{
    VS_OUTPUT_2 output;
    float3 blended = lerp(input.position0.xyz, input.position1.xyz, g_instances[0].right_lod.w
        - floor(g_instances[0].right_lod.w));
    float2 product = g_instances[0].scale_ndist.x / g_instances[0].scale_ndist.y * blended.xz;
    float3 sum = g_instances[0].right_lod.xyz * g_instances[0].up_opacity.yzx - g_instances[0].right_lod.yzx
        * g_instances[0].up_opacity.xyz;
    float3 sum1 = (product.y * sum
        + (product.x * g_instances[0].right_lod.zxy + blended.y * g_instances[0].up_opacity.zxy))
        * g_instances[0].scale_ndist.y + g_instances[0].pos.zxy;
    float sum2 = g_instances[0].tint.w * 5.0 - 4.0;
    float sum3 = 0.5 - g_instances[0].tint.w;
    float4 factor = saturate((sum1.yxyx - g_fogParams.m_innerBB) * g_fogParams.m_outerBB);
    float2 value = max(factor.yw, factor.xz);
    float3 sum4 = sum1 - g_cameraPos.zxy;
    float value1 = 0.0 != g_fogParams.m_colorEdgeFog.w ? max(value.y, value.x)
        * saturate((g_fogParams.m_scatterStartEnabled.z - sum1.z * 0.001) * g_fogParams.m_scatterStartEnabled.w) : 0.0;
    float dotProduct = dot(sum4.yzx, sum4.yzx);
    float product1 = (0.001 < abs(sum4.z) ? sum4.z : 0.001) * g_fogParams.m_densityHeightFalloffDistance.y;
    float ratio = (1.0 - exp2(-product1)) * g_fogParamsView.x / product1;
    float value2 = rsqrt(dotProduct);
    float blended1 = lerp(1.0
        - min(exp2(-(max(dotProduct * value2 - g_fogParams.m_densityHeightFalloffDistance.z, 0.0) * ratio)), 1.0), 1.0,
        value1);
    float sum5 = 1.0 - blended1 * g_fogParams.m_scatterStartEnabled.y;
    float3 product2 = blended1 * g_fogParams.m_colorEdgeFog.xyz * g_fogParams.m_scatterStartEnabled.y;
    bool condition = 0.0 != g_localFogForwardEnable.x;

    output.sv_position0 = mul(float4(sum1.yzx, 1.0), g_viewProjMat);
    output.color0 = float4(g_instances[0].tint.xyz, g_instances[0].up_opacity.w);
    output.texcoord0 = float3(input.texcoord0, saturate(g_instances[0].right_lod.w - 2.0));
    output.texcoord1 = float4(normalize(lerp(input.normal0.z * sum.yzx
        + (input.normal0.x * g_instances[0].right_lod.xyz + input.normal0.y * g_instances[0].up_opacity.xyz),
        normalize(g_cameraPos.xyz - g_instances[0].pos.xyz), g_instances[0].scale_ndist.z)),
        g_instances[0].scale_ndist.z);
    output.color1 = float3(max(sum3 * 2.0, 0.0),
        max((input.position0.y / g_modelHeightUnscaled - sum2) / (1.0 - sum2), 0.0), input.normal0.w);
    output.texcoord2 = float4(condition ? product2 * g_localFogForwardParams.w + g_localFogForwardParams.xyz
        : product2, condition ? sum5 * g_localFogForwardParams.w : sum5);

    return output;
}

PS_OUTPUT fxo_entry9(VS_OUTPUT_2 input)
{
    PS_OUTPUT output;
    float4 diffuseMapSample = tex2D(diffuseSamplerLeavesSampler, input.texcoord0.xy);

    if (diffuseMapSample.w - g_alphaThreshold < 0.0)
    {
        discard;
    }

    if (diffuseMapSample.w * (1.0 - input.texcoord0.z) - g_alphaThreshold < 0.0)
    {
        discard;
    }

    float3 product = diffuseMapSample.xyz * input.color0.xyz;
    float value = max(0.95 - diffuseMapSample.w, 0.0);
    float3 blended = lerp(diffuseMapSample.xyz, product * 2.0, (value * value != 0.0 ? 1.0 : 0.0) * g_materialUsage.w
        * input.color1.y * 0.5);
    float3 product1 = g_sunLight.m_color.xyz * max(dot(-g_sunLight.m_dir, input.texcoord1.xyz), 0.0);
    float sum = product1.z + max(dot(g_sh9[2], float4(1.0, input.texcoord1.yzx)), 0.0001);
    float product2 = blended.x * (product1.x + max(dot(g_sh9[0], float4(1.0, input.texcoord1.yzx)), 0.0001));
    float product3 = blended.y * (product1.y + max(dot(g_sh9[1], float4(1.0, input.texcoord1.yzx)), 0.0001));
    float value1 = max(input.color1.z, 0.4);

    output.sv_target0 = float4(value1 * product2 * input.texcoord2.w + input.texcoord2.x, value1 * product3
        * input.texcoord2.w + input.texcoord2.y, value1 * (blended.z * sum) * input.texcoord2.w + input.texcoord2.z,
        input.color0.w);

    return output;
}

VS_OUTPUT_2 fxo_entry10(VS_INPUT input)
{
    VS_OUTPUT_2 output;
    float3 blended = lerp(input.position0.xyz, input.position1.xyz, g_instances[0].right_lod.w
        - floor(g_instances[0].right_lod.w));
    float2 product = g_instances[0].scale_ndist.x / g_instances[0].scale_ndist.y * blended.xz;
    float3 sum = g_instances[0].right_lod.xyz * g_instances[0].up_opacity.yzx - g_instances[0].right_lod.yzx
        * g_instances[0].up_opacity.xyz;
    float3 sum1 = (product.y * sum
        + (product.x * g_instances[0].right_lod.zxy + blended.y * g_instances[0].up_opacity.zxy))
        * g_instances[0].scale_ndist.y + g_instances[0].pos.zxy;
    float sum2 = g_instances[0].tint.w * 5.0 - 4.0;
    float sum3 = 0.5 - g_instances[0].tint.w;
    float4 factor = saturate((sum1.yxyx - g_fogParams.m_innerBB) * g_fogParams.m_outerBB);
    float2 value = max(factor.yw, factor.xz);
    float3 sum4 = sum1 - g_cameraPos.zxy;
    float value1 = 0.0 != g_fogParams.m_colorEdgeFog.w ? max(value.y, value.x)
        * saturate((g_fogParams.m_scatterStartEnabled.z - sum1.z * 0.001) * g_fogParams.m_scatterStartEnabled.w) : 0.0;
    float dotProduct = dot(sum4.yzx, sum4.yzx);
    float product1 = (0.001 < abs(sum4.z) ? sum4.z : 0.001) * g_fogParams.m_densityHeightFalloffDistance.y;
    float ratio = (1.0 - exp2(-product1)) * g_fogParamsView.x / product1;
    float value2 = rsqrt(dotProduct);
    float blended1 = lerp(1.0
        - min(exp2(-(max(dotProduct * value2 - g_fogParams.m_densityHeightFalloffDistance.z, 0.0) * ratio)), 1.0), 1.0,
        value1);
    float sum5 = 1.0 - blended1 * g_fogParams.m_scatterStartEnabled.y;
    float3 product2 = blended1 * g_fogParams.m_colorEdgeFog.xyz * g_fogParams.m_scatterStartEnabled.y;
    bool condition = 0.0 != g_localFogForwardEnable.x;

    output.sv_position0 = mul(float4(sum1.yzx, 1.0), g_viewProjMat);
    output.color0 = float4(g_instances[0].tint.xyz, g_instances[0].up_opacity.w);
    output.texcoord0 = float3(input.texcoord0, saturate(g_instances[0].right_lod.w - 2.0));
    output.texcoord1 = float4(normalize(lerp(input.normal0.z * sum.yzx
        + (input.normal0.x * g_instances[0].right_lod.xyz + input.normal0.y * g_instances[0].up_opacity.xyz),
        normalize(g_cameraPos.xyz - g_instances[0].pos.xyz), g_instances[0].scale_ndist.z)),
        g_instances[0].scale_ndist.z);
    output.color1 = float3(max(sum3 * 2.0, 0.0),
        max((input.position0.y / g_modelHeightUnscaled - sum2) / (1.0 - sum2), 0.0), input.normal0.w);
    output.texcoord2 = float4(condition ? product2 * g_localFogForwardParams.w + g_localFogForwardParams.xyz
        : product2, condition ? sum5 * g_localFogForwardParams.w : sum5);

    return output;
}

PS_OUTPUT fxo_entry11(VS_OUTPUT_2 input, bool input6 : SV_IsFrontFace)
{
    PS_OUTPUT output;
    float4 diffuseMapSample = tex2D(diffuseSamplerLeavesSampler, input.texcoord0.xy);
    float value = max(0.95 - diffuseMapSample.w, 0.0);
    float product = value * value;
    float3 blended = lerp(diffuseMapSample.xyz, diffuseMapSample.xyz * input.color0.xyz * 2.0,
        (product != 0.0 ? 1.0 : 0.0) * g_materialUsage.w * input.color1.y * 0.5);
    float3 product1 = max(dot(-g_sunLight.m_dir, input.texcoord1.xyz) + 0.75, 0.0) * g_sunLight.m_color.xyz * 0.5714286;
    float sum = product1.z + max(dot(g_sh9[2], float4(1.0, input.texcoord1.yzx)), 0.0001);
    float product2 = blended.x * (product1.x + max(dot(g_sh9[0], float4(1.0, input.texcoord1.yzx)), 0.0001));
    float product3 = blended.y * (product1.y + max(dot(g_sh9[1], float4(1.0, input.texcoord1.yzx)), 0.0001));
    float value1 = max(input.color1.z, 0.4);

    output.sv_target0 = float4(value1 * product2 * input.texcoord2.w + input.texcoord2.x, value1 * product3
        * input.texcoord2.w + input.texcoord2.y, value1 * (blended.z * sum) * input.texcoord2.w + input.texcoord2.z,
        1.0);

    return output;
}

VS_OUTPUT_1 fxo_entry12(VS_INPUT_1 input)
{
    VS_OUTPUT_1 output;
    float3 blended = lerp(input.position0.xyz, input.position1.xyz, input.texcoord4.w - floor(input.texcoord4.w));
    float2 product = input.texcoord6.x / input.texcoord6.y * blended.xz;
    float3 sum = input.texcoord4.xyz * input.texcoord5.yzx - input.texcoord4.yzx * input.texcoord5.xyz;
    float3 sum1 = (product.y * sum + (product.x * input.texcoord4.zxy + blended.y * input.texcoord5.zxy))
        * input.texcoord6.y + input.texcoord3.zxy;
    float4 transformed = mul(float4(sum1.yzx, 1.0), g_viewProjMat);

    output.sv_position0 = transformed;
    output.texcoord0 = float4(input.texcoord0, saturate(input.texcoord4.w - 2.0), transformed.w);
    output.texcoord1 = sum1.yzx;
    output.texcoord2 = input.normal0.z * sum.yzx
        + (input.normal0.x * input.texcoord4.xyz + input.normal0.y * input.texcoord5.xyz);

    return output;
}

VS_OUTPUT_2 fxo_entry13(VS_INPUT_1 input)
{
    VS_OUTPUT_2 output;
    float3 blended = lerp(input.position0.xyz, input.position1.xyz, input.texcoord4.w - floor(input.texcoord4.w));
    float2 product = input.texcoord6.x / input.texcoord6.y * blended.xz;
    float3 sum = input.texcoord4.xyz * input.texcoord5.yzx - input.texcoord4.yzx * input.texcoord5.xyz;
    float3 sum1 = (product.y * sum + (product.x * input.texcoord4.zxy + blended.y * input.texcoord5.zxy))
        * input.texcoord6.y + input.texcoord3.zxy;
    float sum2 = input.texcoord7.w * 5.0 - 4.0;
    float sum3 = 0.5 - input.texcoord7.w;
    float4 factor = saturate((sum1.yxyx - g_fogParams.m_innerBB) * g_fogParams.m_outerBB);
    float2 value = max(factor.yw, factor.xz);
    float3 sum4 = sum1 - g_cameraPos.zxy;
    float value1 = 0.0 != g_fogParams.m_colorEdgeFog.w ? max(value.y, value.x)
        * saturate((g_fogParams.m_scatterStartEnabled.z - sum1.z * 0.001) * g_fogParams.m_scatterStartEnabled.w) : 0.0;
    float dotProduct = dot(sum4.yzx, sum4.yzx);
    float product1 = (0.001 < abs(sum4.z) ? sum4.z : 0.001) * g_fogParams.m_densityHeightFalloffDistance.y;
    float ratio = (1.0 - exp2(-product1)) * g_fogParamsView.x / product1;
    float value2 = rsqrt(dotProduct);
    float blended1 = lerp(1.0
        - min(exp2(-(max(dotProduct * value2 - g_fogParams.m_densityHeightFalloffDistance.z, 0.0) * ratio)), 1.0), 1.0,
        value1);
    float sum5 = 1.0 - blended1 * g_fogParams.m_scatterStartEnabled.y;
    float3 product2 = blended1 * g_fogParams.m_colorEdgeFog.xyz * g_fogParams.m_scatterStartEnabled.y;
    bool condition = 0.0 != g_localFogForwardEnable.x;

    output.sv_position0 = mul(float4(sum1.yzx, 1.0), g_viewProjMat);
    output.color0 = float4(input.texcoord7.xyz, input.texcoord5.w);
    output.texcoord0 = float3(input.texcoord0, saturate(input.texcoord4.w - 2.0));
    output.texcoord1 = float4(normalize(lerp(input.normal0.z * sum.yzx
        + (input.normal0.x * input.texcoord4.xyz + input.normal0.y * input.texcoord5.xyz),
        normalize(g_cameraPos.xyz - input.texcoord3.xyz), input.texcoord6.z)), input.texcoord6.z);
    output.color1 = float3(max(sum3 * 2.0, 0.0),
        max((input.position0.y / g_modelHeightUnscaled - sum2) / (1.0 - sum2), 0.0), input.normal0.w);
    output.texcoord2 = float4(condition ? product2 * g_localFogForwardParams.w + g_localFogForwardParams.xyz
        : product2, condition ? sum5 * g_localFogForwardParams.w : sum5);

    return output;
}

technique ALBEDO
{
    pass Pass_MARGIN_OFS_XN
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
            FillMode = (g_useWireFrame) ? WIREFRAME : SOLID;
            StencilFunc = EQUAL;
            StencilFail = KEEP;
            StencilDepthFail = KEEP;
            StencilPass = KEEP;
            StencilRef = 0;
            StencilMask = 240;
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
    pass Pass_MARGIN_OFS_XP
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
            FillMode = (g_useWireFrame) ? WIREFRAME : SOLID;
            StencilFunc = EQUAL;
            StencilFail = KEEP;
            StencilDepthFail = KEEP;
            StencilPass = KEEP;
            StencilRef = 0;
            StencilMask = 240;
            StencilWriteMask = 0;
            ColorWriteMask0 = RED | GREEN | BLUE;
            ColorWriteMask1 = NONE;
            ColorWriteMask2 = NONE;
            ColorWriteMask3 = NONE;
            ColorWriteMask4 = NONE;
            MultisampleEnable = false;
            AlphaToCoverage = false;
        };
        VertexShader = compile vs_4_0 fxo_entry2();
        PixelShader = compile ps_4_0 fxo_entry1();
    }
    pass Pass_MARGIN_OFS_YN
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
            FillMode = (g_useWireFrame) ? WIREFRAME : SOLID;
            StencilFunc = EQUAL;
            StencilFail = KEEP;
            StencilDepthFail = KEEP;
            StencilPass = KEEP;
            StencilRef = 0;
            StencilMask = 240;
            StencilWriteMask = 0;
            ColorWriteMask0 = RED | GREEN | BLUE;
            ColorWriteMask1 = NONE;
            ColorWriteMask2 = NONE;
            ColorWriteMask3 = NONE;
            ColorWriteMask4 = NONE;
            MultisampleEnable = false;
            AlphaToCoverage = false;
        };
        VertexShader = compile vs_4_0 fxo_entry3();
        PixelShader = compile ps_4_0 fxo_entry1();
    }
    pass Pass_MARGIN_OFS_YP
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
            FillMode = (g_useWireFrame) ? WIREFRAME : SOLID;
            StencilFunc = EQUAL;
            StencilFail = KEEP;
            StencilDepthFail = KEEP;
            StencilPass = KEEP;
            StencilRef = 0;
            StencilMask = 240;
            StencilWriteMask = 0;
            ColorWriteMask0 = RED | GREEN | BLUE;
            ColorWriteMask1 = NONE;
            ColorWriteMask2 = NONE;
            ColorWriteMask3 = NONE;
            ColorWriteMask4 = NONE;
            MultisampleEnable = false;
            AlphaToCoverage = false;
        };
        VertexShader = compile vs_4_0 fxo_entry4();
        PixelShader = compile ps_4_0 fxo_entry1();
    }
    pass Pass_MARGIN_NONE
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
            CullMode = NONE;
            FillMode = (g_useWireFrame) ? WIREFRAME : SOLID;
            StencilFunc = ALWAYS;
            StencilFail = KEEP;
            StencilDepthFail = KEEP;
            StencilPass = KEEP;
            StencilRef = 240;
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
        VertexShader = compile vs_4_0 fxo_entry5();
        PixelShader = compile ps_4_0 fxo_entry1();
    }
}

technique COLOR_SEMITRANSPARENT < int renderType = -1; int channelType = 0; bool skinned = false; bool instanced = false; bool dualUV = false; >
{
    pass Pass_0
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
            CullMode = NONE;
            FillMode = (g_useWireFrame) ? WIREFRAME : SOLID;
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
            ColorWriteMask3 = NONE;
            ColorWriteMask4 = NONE;
            MultisampleEnable = false;
            AlphaToCoverage = false;
        };
        VertexShader = compile vs_4_0 fxo_entry6();
        PixelShader = compile ps_4_0 fxo_entry7();
    }
    pass Pass_1
    {
        RenderState = RenderState
        {
            BlendEnable = (g_gbufferDepthClip) ? false : true;
            SrcBlend = SRC_ALPHA;
            DestBlend = INV_SRC_ALPHA;
            BlendOp = ADD;
            SrcBlendAlpha = SRC_ALPHA;
            DestBlendAlpha = INV_SRC_ALPHA;
            BlendOpAlpha = ADD;
            DepthAccess = READ;
            DepthBias = 0.0;
            SlopeScaledDepthBias = 0.0;
            DepthFunc = EQUAL;
            CullMode = NONE;
            FillMode = (g_useWireFrame) ? WIREFRAME : SOLID;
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
        VertexShader = compile vs_4_0 fxo_entry8();
        PixelShader = compile ps_4_0 fxo_entry9();
    }
}

technique Color < int renderType = 0; int channelType = 0; bool skinned = false; bool instanced = false; bool dualUV = false; >
{
    pass Pass_0
    {
        RenderState = RenderState
        {
            BlendEnable = false;
            SrcBlend = SRC_ALPHA;
            DestBlend = INV_SRC_ALPHA;
            BlendOp = ADD;
            SrcBlendAlpha = SRC_ALPHA;
            DestBlendAlpha = INV_SRC_ALPHA;
            BlendOpAlpha = ADD;
            DepthAccess = READ_WRITE;
            DepthBias = 0.0;
            SlopeScaledDepthBias = 0.0;
            DepthFunc = (g_reverseDepthEnable) ? GEQUAL : LEQUAL;
            CullMode = NONE;
            FillMode = (g_useWireFrame) ? WIREFRAME : SOLID;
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
        VertexShader = compile vs_4_0 fxo_entry10();
        PixelShader = compile ps_4_0 fxo_entry11();
    }
}

technique ColorInstanced < int renderType = 0; int channelType = 0; bool skinned = false; bool instanced = true; bool dualUV = false; >
{
    pass Pass_0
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
            CullMode = NONE;
            FillMode = (g_useWireFrame) ? WIREFRAME : SOLID;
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
            ColorWriteMask3 = NONE;
            ColorWriteMask4 = NONE;
            MultisampleEnable = false;
            AlphaToCoverage = false;
        };
        VertexShader = compile vs_4_0 fxo_entry12();
        PixelShader = compile ps_4_0 fxo_entry7();
    }
    pass Pass_1
    {
        RenderState = RenderState
        {
            BlendEnable = false;
            SrcBlend = SRC_ALPHA;
            DestBlend = INV_SRC_ALPHA;
            BlendOp = ADD;
            SrcBlendAlpha = SRC_ALPHA;
            DestBlendAlpha = INV_SRC_ALPHA;
            BlendOpAlpha = ADD;
            DepthAccess = READ;
            DepthBias = 0.0;
            SlopeScaledDepthBias = 0.0;
            DepthFunc = EQUAL;
            CullMode = NONE;
            FillMode = (g_useWireFrame) ? WIREFRAME : SOLID;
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
        VertexShader = compile vs_4_0 fxo_entry13();
        PixelShader = compile ps_4_0 fxo_entry11();
    }
}

