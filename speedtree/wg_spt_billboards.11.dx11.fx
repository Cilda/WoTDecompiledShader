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

sampler diffuseSamplerBBSampler = sampler_state
{
    Texture = g_diffuseMap;
    SamplerState = SamplerState {
        AddressU = WRAP;
        AddressV = WRAP;
        AddressW = WRAP;
        MinFilter = LINEAR;
        MagFilter = LINEAR;
        MipFilter = POINT;
        MaxAnisotropy = 1;
        MipLODBias = -1.5;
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
    float4 color0 : COLOR0;
    float3 texcoord0 : TEXCOORD0;
    float4 texcoord1 : TEXCOORD1;
    float3 color1 : COLOR1;
    float4 texcoord2 : TEXCOORD2;
    float4 texcoord6 : TEXCOORD6;
};

struct PS_OUTPUT
{
    float4 sv_target0 : SV_Target0;
};

struct VS_INPUT
{
    float4 position0 : POSITION0;
    float4 texcoord10 : TEXCOORD10;
    float4 texcoord11 : TEXCOORD11;
    float4 texcoord12 : TEXCOORD12;
    float4 texcoord13 : TEXCOORD13;
};

struct VS_INPUT_1
{
    float4 position0 : POSITION0;
    float4 texcoord10 : TEXCOORD10;
    float4 texcoord11 : TEXCOORD11;
    float4 texcoord12 : TEXCOORD12;
    float4 texcoord13 : TEXCOORD13;
    float4 texcoord3 : TEXCOORD3;
    float4 texcoord4 : TEXCOORD4;
    float4 texcoord5 : TEXCOORD5;
    float4 texcoord6 : TEXCOORD6;
    float4 texcoord7 : TEXCOORD7;
};

VS_OUTPUT fxo_entry0(VS_INPUT input)
{
    VS_OUTPUT output;
    float3 direction = normalize(g_instances[0].pos.xyz - g_cameraPos.xyz);
    float3 direction1 = normalize(g_instances[0].up_opacity.xyz * direction.yzx - direction
        * g_instances[0].up_opacity.yzx);
    float3 sum = g_instances[0].right_lod.xyz * g_instances[0].up_opacity.yzx - g_instances[0].right_lod.yzx
        * g_instances[0].up_opacity.xyz;
    float ratio = g_instances[0].scale_ndist.x / g_instances[0].scale_ndist.y;
    float product = ratio * input.position0.x;
    float product1 = ratio * lerp(input.position0.z, input.position0.z * g_billboardConvexity, input.position0.w);
    float3 blended = lerp(g_instances[0].right_lod.xyz, direction1.yzx, input.position0.w);
    float3 blended1 = lerp(g_instances[0].up_opacity.xyz, g_instances[0].up_opacity.xyz, input.position0.w);
    float3 blended2 = lerp(sum, direction1.yzx * g_instances[0].up_opacity.yzx - direction1.zxy
        * g_instances[0].up_opacity.xyz, input.position0.w);
    float sum1 = dot(float3(product, input.position0.y, product1), float3(blended.x, blended1.x, blended2.y))
        * g_instances[0].scale_ndist.y + g_instances[0].pos.x;
    float sum2 = dot(float3(product, input.position0.y, product1), float3(blended.y, blended1.y, blended2.z))
        * g_instances[0].scale_ndist.y + g_instances[0].pos.y;
    float sum3 = dot(float3(product, input.position0.y, product1), float3(blended.z, blended1.z, blended2.x))
        * g_instances[0].scale_ndist.y + g_instances[0].pos.z;
    float3 direction2 = normalize(g_instances[0].pos.xyz - g_billboardCameraPosition.xyz);
    float2 direction3 = normalize(float2(dot(-direction2, g_instances[0].right_lod.xyz), dot(-direction2, sum.yzx)));
    float sum4 = (direction3.x * direction3.x * -0.6981317 - 0.87266463) * direction3.x + 1.5707964;
    int value = int(floor((0.0 < direction3.y ? sum4 : 6.283185 - sum4) * 1.2732396));
    bool condition = value == 6;
    bool condition1 = value == 5;
    bool condition2 = value == 4;
    bool condition3 = value == 3;
    bool condition4 = value == 2;
    bool condition5 = value == 1;
    bool condition6 = value == 0;
    float2 value1 = value == 7 ? input.texcoord13.zw : input.texcoord10.xy;
    float2 value2 = condition6 ? input.texcoord10.xy : condition5 ? input.texcoord10.zw : condition4
        ? input.texcoord11.xy : condition3 ? input.texcoord11.zw : condition2 ? input.texcoord12.xy : condition1
        ? input.texcoord12.zw : condition ? input.texcoord13.xy : value1;
    float2 sum5 = float2(1.0, 0.0) - input.position0.w;
    float dotProduct = dot(float3(lerp(g_instances[0].up_opacity.x, dot(sum5, float2(blended1.x, blended2.y)),
        input.position0.w), lerp(g_instances[0].up_opacity.y, dot(sum5, float2(blended1.y, blended2.z)),
        input.position0.w), lerp(g_instances[0].up_opacity.z, dot(sum5, float2(blended1.z, blended2.x)),
        input.position0.w)), -direction2);
    float sum6 = input.position0.w * 0.35000002 + 1.15;
    float sum7 = g_instances[0].tint.w * 5.0 - 4.0;
    float sum8 = 0.5 - g_instances[0].tint.w;
    float2 value3 = max(saturate((sum3 - g_fogParams.m_innerBB.yw) * g_fogParams.m_outerBB.yw),
        saturate((sum1 - g_fogParams.m_innerBB.xz) * g_fogParams.m_outerBB.xz));
    float sum9 = sum1 - g_cameraPos.x;
    float sum10 = sum2 - g_cameraPos.y;
    float sum11 = sum3 - g_cameraPos.z;
    float value4 = 0.0 != g_fogParams.m_colorEdgeFog.w
        ? saturate((g_fogParams.m_scatterStartEnabled.z - sum2 * 0.001) * g_fogParams.m_scatterStartEnabled.w)
        * max(value3.y, value3.x) : 0.0;
    float dotProduct1 = dot(float3(sum9, sum10, sum11), float3(sum9, sum10, sum11));
    float product2 = (0.001 < abs(sum10) ? sum10 : 0.001) * g_fogParams.m_densityHeightFalloffDistance.y;
    float ratio1 = (1.0 - exp2(-product2)) * g_fogParamsView.x / product2;
    float value5 = rsqrt(dotProduct1);
    float blended3 = lerp(1.0
        - min(exp2(-(max(dotProduct1 * value5 - g_fogParams.m_densityHeightFalloffDistance.z, 0.0) * ratio1)), 1.0),
        1.0, value4);
    float sum12 = 1.0 - blended3 * g_fogParams.m_scatterStartEnabled.y;
    float3 product3 = blended3 * g_fogParams.m_colorEdgeFog.xyz * g_fogParams.m_scatterStartEnabled.y;
    bool condition7 = 0.0 != g_localFogForwardEnable.x;

    output.sv_position0 = mul(float4(float3(sum1, sum2, sum3), 1.0), g_viewProjMat);
    output.color0 = float4(g_instances[0].tint.xyz, 1.0);
    output.texcoord0 = float3(value2,
        max(1.0 - saturate(sum6 * abs(dotProduct)), 1.0 - saturate(g_instances[0].right_lod.w - 2.0)));
    output.texcoord1 = float4(normalize(g_cameraPos.xyz - g_instances[0].pos.xyz), 1.0);
    output.color1 = float3(max(sum8 * 2.0, 0.0),
        max((input.position0.y / g_modelHeightUnscaled - sum7) / (1.0 - sum7), 0.0), 1.0);
    output.texcoord2 = float4(condition7 ? product3 * g_localFogForwardParams.w + g_localFogForwardParams.xyz
        : product3, condition7 ? sum12 * g_localFogForwardParams.w : sum12);
    output.texcoord6 = 0.0;

    return output;
}

PS_OUTPUT fxo_entry1(VS_OUTPUT input)
{
    PS_OUTPUT output;
    float4 diffuseMapSample = tex2D(diffuseSamplerBBSampler, input.texcoord0.xy);
    float value = max(0.95 - diffuseMapSample.w, 0.0);
    float sum = 1.0 - (1.0 - input.texcoord0.z);
    float4 noiseMapSample = tex2D(noiseMapSampler, input.sv_position0.xy * 0.0078125);
    float value1;

    if (sum < 0.9375)
    {
        value1 = floor(sum + noiseMapSample.y);
    }
    else
    {
        value1 = 1.0;
    }

    if (diffuseMapSample.w * (1.0 - value1) - g_alphaThreshold < 0.0)
    {
        discard;
    }

    float3 blended = lerp(diffuseMapSample.xyz, diffuseMapSample.xyz * input.color0.xyz * 2.0,
        (value * value != 0.0 ? 1.0 : 0.0) * input.color1.y * 0.5);
    float3 product = max(dot(-g_sunLight.m_dir, input.texcoord1.xyz) + 1.0, 0.0) * g_sunLight.m_color.xyz * 0.5;
    float sum1 = product.z + max(dot(g_sh9[2], float4(1.0, input.texcoord1.yzx)), 0.0001);
    float product1 = blended.x * (product.x + max(dot(g_sh9[0], float4(1.0, input.texcoord1.yzx)), 0.0001));
    float product2 = blended.y * (product.y + max(dot(g_sh9[1], float4(1.0, input.texcoord1.yzx)), 0.0001));
    float value2 = max(input.color1.z, 0.4);

    output.sv_target0 = float4(value2 * product1 * input.texcoord2.w + input.texcoord2.x, value2 * product2
        * input.texcoord2.w + input.texcoord2.y, value2 * (blended.z * sum1) * input.texcoord2.w + input.texcoord2.z,
        1.0);

    return output;
}

VS_OUTPUT fxo_entry2(VS_INPUT_1 input)
{
    VS_OUTPUT output;
    float3 direction = normalize(input.texcoord3.xyz - g_cameraPos.xyz);
    float3 direction1 = normalize(input.texcoord5.xyz * direction.yzx - direction * input.texcoord5.yzx);
    float3 sum = input.texcoord4.xyz * input.texcoord5.yzx - input.texcoord4.yzx * input.texcoord5.xyz;
    float blended1 = lerp(input.texcoord5.x, input.texcoord5.x, input.position0.w);
    float ratio = input.texcoord6.x / input.texcoord6.y;
    float product = ratio * input.position0.x;
    float product1 = ratio * lerp(input.position0.z, input.position0.z * g_billboardConvexity, input.position0.w);
    float blended3 = lerp(input.texcoord5.y, input.texcoord5.y, input.position0.w);
    float3 blended = lerp(input.texcoord4.xyz, direction1.yzx, input.position0.w);
    float blended4 = lerp(input.texcoord5.z, input.texcoord5.z, input.position0.w);
    float3 blended2 = lerp(sum, direction1.yzx * input.texcoord5.yzx - direction1.zxy * input.texcoord5.xyz,
        input.position0.w);
    float sum1 = dot(float3(product, input.position0.y, product1), float3(blended.x, blended1, blended2.y))
        * input.texcoord6.y + input.texcoord3.x;
    float sum2 = dot(float3(product, input.position0.y, product1), float3(blended.y, blended3, blended2.z))
        * input.texcoord6.y + input.texcoord3.y;
    float sum3 = dot(float3(product, input.position0.y, product1), float3(blended.z, blended4, blended2.x))
        * input.texcoord6.y + input.texcoord3.z;
    float3 direction2 = normalize(input.texcoord3.xyz - g_billboardCameraPosition.xyz);
    float2 direction3 = normalize(float2(dot(-direction2, input.texcoord4.xyz), dot(-direction2, sum.yzx)));
    float sum4 = (direction3.x * direction3.x * -0.6981317 - 0.87266463) * direction3.x + 1.5707964;
    int value = int(floor((0.0 < direction3.y ? sum4 : 6.283185 - sum4) * 1.2732396));
    bool condition = value == 6;
    bool condition1 = value == 5;
    bool condition2 = value == 4;
    bool condition3 = value == 3;
    bool condition4 = value == 2;
    bool condition5 = value == 1;
    bool condition6 = value == 0;
    float2 value1 = value == 7 ? input.texcoord13.zw : input.texcoord10.xy;
    float2 value2 = condition6 ? input.texcoord10.xy : condition5 ? input.texcoord10.zw : condition4
        ? input.texcoord11.xy : condition3 ? input.texcoord11.zw : condition2 ? input.texcoord12.xy : condition1
        ? input.texcoord12.zw : condition ? input.texcoord13.xy : value1;
    float2 sum5 = float2(1.0, 0.0) - input.position0.w;
    float dotProduct = dot(float3(lerp(input.texcoord5.x, dot(sum5, float2(blended1, blended2.y)), input.position0.w),
        lerp(input.texcoord5.y, dot(sum5, float2(blended3, blended2.z)), input.position0.w),
        lerp(input.texcoord5.z, dot(sum5, float2(blended4, blended2.x)), input.position0.w)), -direction2);
    float sum6 = input.position0.w * 0.35000002 + 1.15;
    float sum7 = input.texcoord7.w * 5.0 - 4.0;
    float sum8 = 0.5 - input.texcoord7.w;
    float2 value3 = max(saturate((sum3 - g_fogParams.m_innerBB.yw) * g_fogParams.m_outerBB.yw),
        saturate((sum1 - g_fogParams.m_innerBB.xz) * g_fogParams.m_outerBB.xz));
    float sum9 = sum1 - g_cameraPos.x;
    float sum10 = sum2 - g_cameraPos.y;
    float sum11 = sum3 - g_cameraPos.z;
    float value4 = 0.0 != g_fogParams.m_colorEdgeFog.w
        ? saturate((g_fogParams.m_scatterStartEnabled.z - sum2 * 0.001) * g_fogParams.m_scatterStartEnabled.w)
        * max(value3.y, value3.x) : 0.0;
    float dotProduct1 = dot(float3(sum9, sum10, sum11), float3(sum9, sum10, sum11));
    float product2 = (0.001 < abs(sum10) ? sum10 : 0.001) * g_fogParams.m_densityHeightFalloffDistance.y;
    float ratio1 = (1.0 - exp2(-product2)) * g_fogParamsView.x / product2;
    float value5 = rsqrt(dotProduct1);
    float blended5 = lerp(1.0
        - min(exp2(-(max(dotProduct1 * value5 - g_fogParams.m_densityHeightFalloffDistance.z, 0.0) * ratio1)), 1.0),
        1.0, value4);
    float sum12 = 1.0 - blended5 * g_fogParams.m_scatterStartEnabled.y;
    float3 product3 = blended5 * g_fogParams.m_colorEdgeFog.xyz * g_fogParams.m_scatterStartEnabled.y;
    bool condition7 = 0.0 != g_localFogForwardEnable.x;

    output.sv_position0 = mul(float4(float3(sum1, sum2, sum3), 1.0), g_viewProjMat);
    output.color0 = float4(input.texcoord7.xyz, 1.0);
    output.texcoord0 = float3(value2,
        max(1.0 - saturate(sum6 * abs(dotProduct)), 1.0 - saturate(input.texcoord4.w - 2.0)));
    output.texcoord1 = float4(normalize(g_cameraPos.xyz - input.texcoord3.xyz), 1.0);
    output.color1 = float3(max(sum8 * 2.0, 0.0),
        max((input.position0.y / g_modelHeightUnscaled - sum7) / (1.0 - sum7), 0.0), 1.0);
    output.texcoord2 = float4(condition7 ? product3 * g_localFogForwardParams.w + g_localFogForwardParams.xyz
        : product3, condition7 ? sum12 * g_localFogForwardParams.w : sum12);
    output.texcoord6 = 0.0;

    return output;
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
        VertexShader = compile vs_4_0 fxo_entry0();
        PixelShader = compile ps_4_0 fxo_entry1();
    }
}

technique ColorInstanced < int renderType = 0; int channelType = 0; bool skinned = false; bool instanced = true; bool dualUV = false; >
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
        VertexShader = compile vs_4_0 fxo_entry2();
        PixelShader = compile ps_4_0 fxo_entry1();
    }
}

