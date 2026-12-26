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
float g_ditherCoeff < bool exposed = true; string Name = "Dithering coefficient"; string GroupName = "Dithering"; float4 range = {0, 100, 1, 1}; > = 100.0;
bool g_enableVisTunnel < bool exposed = false; string name = "Enable Visibility Tunnel"; string groupName = "Visibility Tunnel"; >;
int alphaReference < bool exposed = true; string name = "Reference Value"; string desc = "The alpha value cut-off value"; string groupName = "Material Settings.Alpha Test"; float4 range = {0, 255, 1, 0}; >;
float4 TintlColor < bool exposed = true; string name = "Tint Color"; string groupName = "Volumetric Settings.Diffuse Map"; string control = "ColorPicker"; string alphaMode = "Alpha"; > = float4(1.0, 1.0, 1.0, 1.0);
float4 diffuseUVSpeedAlphaOffset < bool exposed = true; string xyName = "Diffuse UV Speed"; string zName = "Distortion Vertex Alpha Modulate"; string wName = "Camera Offset"; string xyGroupName = "Volumetric Settings.Diffuse Map"; string zGroupName = "Volumetric Settings.Distortion Map"; string wGroupName = "Volumetric Settings.Other"; >;
float4 distortion_UV_Speed_Amount < bool exposed = true; string xyName = "Distortion UV Speed"; string zwName = "Distortion UV Amount"; string groupName = "Volumetric Settings.Distortion Map"; >;
float4 lightMultipliers < bool exposed = true; string xName = "HDR Multiplier"; string yName = "Scattered Light Multiplier"; string zName = "Indirect Light Multiplier"; string groupName = "Volumetric Settings.Lighting"; > = float4(1.0, 0.0, 0.0, 0.0);
float3 selfIllumLight < bool exposed = true; string name = "Self Illum Light"; string desc = "Coloured Self Illumination Light"; string groupName = "Volumetric Settings.Lighting"; string control = "ColorPicker"; >;
float g_visibilityTunnelCompensation < bool exposed = true; string name = "Vis. Tunnel compensation"; string desc = "Amplifies the effect of the visibility tunnel. The higher the value, the more aggressively the tunnel reduces object transparency."; string groupName = "Volumetric Settings.Lighting"; > = 1.0;
float4 FreshnelColor < bool exposed = true; string name = "Freshnel Color"; string groupName = "Volumetric Settings.Alpha Freshnel"; string control = "ColorPicker"; string alphaMode = "None"; > = float4(1.0, 1.0, 1.0, 1.0);
float4 alphaFadeAmountFresnel < bool exposed = true; string xName = "Fade Min Alpha"; string yName = "Alpha Trim Amount"; string zName = "Fresnel Falloff"; string wName = "Fresnel Offset"; string xGroupName = "Volumetric Settings.Other"; string yGroupName = "Volumetric Settings.Alpha Trim"; string zwGroupName = "Volumetric Settings.Alpha Freshnel"; > = float4(1.0, 0.0, 1.0, 0.0);
float softFactor < bool exposed = true; string name = "Soft Factor"; string groupName = "Volumetric Settings.Other"; > = 1.0;
float fadeMinDistance < bool exposed = true; string name = "Fade Min Distance"; string groupName = "Volumetric Settings.Other"; > = 0.01;
float fadeMaxDistance < bool exposed = true; string name = "Fade Max Distance"; string groupName = "Volumetric Settings.Other"; > = 1.0;
float fogAdjustBlend < bool exposed = true; string name = "Fog Adjust Blend"; string groupName = "Fog Settings"; string control = "Slider"; string desc = "Влияние тумана, настроенного в Environment:

0 - туман влияет на эффект в полной мере
(рекомендуется для non-emissive эффектов - дымы, туманы etc).

1 - настройки тумана игнорируются эффектом 
(рекомендуется для emissive эффектов, например пламени)"; float4 range = {0, 1, 0.01, 2}; >;
bool g_enableEnvMultiplier < bool exposed = true; string name = "Enable Environment Luminance Multipliers"; string groupName = "Environment override"; string desc = "Controls whether VFX models multiplier parameter from Environment settings is applied"; >;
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
float g_snapMinHeight < bool exposed = true; string name = "Vehicle Min Offset"; string groupName = "Terrain Snapping"; string desc = "Minimum possible offset from vehicle Y position"; > = -1.5;
float g_snapMaxHeight < bool exposed = true; string name = "Vehicle Max Offset"; string groupName = "Terrain Snapping"; string desc = "Maximum possible offset from vehicle Y position"; > = 1.5;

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
selection bool enableLighting < bool exposed = true; string name = "Enable Lighting"; string desc = "Enable lighting for smoke, sand, etc."; string groupName = "Volumetric Settings.Lighting"; > = false : [true, false];
selection bool alphaFreshnelEnable < bool exposed = true; string name = "Useb Alpha Freshnel"; string groupName = "Volumetric Settings.Alpha Freshnel"; > = false : [true, false];
selection bool alphaAdditiveEnable < bool exposed = true; string name = "Use Alpha Trim"; string groupName = "Volumetric Settings.Alpha Trim"; > = false : [true, false];
selection bool g_useTime < bool exposed = true; string name = "Use Time"; string groupName = "Volumetric Settings.Other"; > = true : [true, false];
selection int g_vtColorPassFilter = 9 : [1, 6, 7, 8, 9];
selection bool g_snapToTerrain < bool exposed = true; string name = "Enabled"; string groupName = "Terrain Snapping"; > = true : [true, false];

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
texture2D diffuseMap < bool exposed = true; string name = "Diffuse Map"; string desc = "The albedo map for the material"; string groupName = "Volumetric Settings.Diffuse Map"; >;
Texture2D distortionMap < bool exposed = true; string name = "Distortion Map"; string desc = "The distortion map for the material"; string groupName = "Volumetric Settings.Distortion Map"; >;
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
sampler diffuseSampler = sampler_state
{
    Texture = diffuseMap;
    SamplerState = SamplerState {
        AddressU = (texAddressMode == 1) ? WRAP : (texAddressMode == 2) ? MIRROR : CLAMP;
        AddressV = (texAddressMode == 1) ? WRAP : (texAddressMode == 2) ? MIRROR : CLAMP;
        AddressW = (texAddressMode == 1) ? WRAP : (texAddressMode == 2) ? MIRROR : CLAMP;
        MinFilter = g_minMagFilter;
        MagFilter = LINEAR;
        MipFilter = g_mipFilter;
        MaxAnisotropy = g_maxAnisotropy;
        MipLODBias = 0.0;
    };
};

sampler distortionSampler = sampler_state
{
    Texture = distortionMap;
    SamplerState = SamplerState {
        AddressU = (texAddressMode == 1) ? WRAP : (texAddressMode == 2) ? MIRROR : CLAMP;
        AddressV = (texAddressMode == 1) ? WRAP : (texAddressMode == 2) ? MIRROR : CLAMP;
        AddressW = (texAddressMode == 1) ? WRAP : (texAddressMode == 2) ? MIRROR : CLAMP;
        MinFilter = g_minMagFilter;
        MagFilter = LINEAR;
        MipFilter = g_mipFilter;
        MaxAnisotropy = g_maxAnisotropy;
        MipLODBias = 0.0;
    };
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

sampler g_visTunnelObjectsSampler = sampler_state
{
    Texture = g_visTunnelObjectsTex;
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
    float4 texcoord0 : TEXCOORD0;
    float2 texcoord1 : TEXCOORD1;
    float4 texcoord2 : TEXCOORD2;
    float4 texcoord3 : TEXCOORD3;
    float4 texcoord4 : TEXCOORD4;
};

struct PS_OUTPUT
{
    float4 sv_target0 : SV_Target0;
};

struct VS_INPUT
{
    float4 position0 : POSITION0;
    uint normal0 : NORMAL0;
    float4 color0 : COLOR0;
    float2 texcoord0 : TEXCOORD0;
};

VS_OUTPUT fxo_entry0(VS_INPUT input, uniform bool AlphaFreshnelEnable, uniform bool EnableLighting,
    uniform bool SnapToTerrain, uniform bool UseTime)
{
    VS_OUTPUT output;
    float vectorLength = length(g_world[0].xyz);
    float vectorLength1 = length(g_world[1].xyz);
    float vectorLength2 = length(g_world[2].xyz);
    float dotProduct = dot(float2(input.position0.x, 1.0), float2(vectorLength, g_world[3].x));
    float dotProduct1 = dot(float2(input.position0.z, 1.0), float2(vectorLength2, g_world[3].z));
    float2 value6;
    if (UseTime)
    {
        value6 = g_time.x * distortion_UV_Speed_Amount.xy;
    }
    else
    {
        value6 = distortion_UV_Speed_Amount.xy;
    }
    float2 value7;
    if (UseTime)
    {
        value7 = g_time.x * diffuseUVSpeedAlphaOffset.xy;
    }
    else
    {
        value7 = diffuseUVSpeedAlphaOffset.xy;
    }
    float2 value11 = max(saturate((dotProduct1 - g_fogParams.m_innerBB.yw) * g_fogParams.m_outerBB.yw),
        saturate((dotProduct - g_fogParams.m_innerBB.xz) * g_fogParams.m_outerBB.xz));
    float sum6 = dotProduct - g_cameraPos.x;
    float sum8 = dotProduct1 - g_cameraPos.z;
    bool condition = 0.0 != g_localFogForwardEnable.x;
    output.texcoord1 = value6 + input.texcoord0;
    float value4;
    if (SnapToTerrain)
    {
        float sum = min(max(dotProduct, g_atlasDescHM.bound.x), g_atlasDescHM.bound.z) - g_atlasDescHM.bound.x;
        float sum1 = min(max(dotProduct1, g_atlasDescHM.bound.y), g_atlasDescHM.bound.w) - g_atlasDescHM.bound.y;
        float2 sum2 = 1.0 / g_atlasDescHM.grid.zw - 1.0;
        float value = min(sum2.x, max(floor(sum * g_atlasDescHM.grid.x), 0.0));
        float value1 = min(sum2.y, max(floor(sum1 * g_atlasDescHM.grid.y), 0.0));
        float sum3 = sum * g_atlasDescHM.grid.x - value;
        float sum4 = sum1 * g_atlasDescHM.grid.y - value1;
        float4 atlasIndirectHMSample = tex2Dlod(atlasIndirectHMSampler,
            float4(float2((value + 0.5) * g_atlasDescHM.grid.z, (value1 + 0.5) * g_atlasDescHM.grid.w), 0.0, 0.0));
        float value2 = floor(atlasIndirectHMSample.x * g_atlasDescHM.grid.z);
        float value3 = floor(atlasIndirectHMSample.x - value2 / g_atlasDescHM.grid.z);
        float product = (value2 * g_atlasDescHM.tex.z + g_atlasDescHM.tex.w + 0.5) * g_atlasDescHM.tex.y;
        float sum5 = (value2 + 1.0) * g_atlasDescHM.tex.z - g_atlasDescHM.tex.w - 0.5;
        float blended = lerp((value3 * g_atlasDescHM.tex.z + g_atlasDescHM.tex.w + 0.5) * g_atlasDescHM.tex.x,
            ((value3 + 1.0) * g_atlasDescHM.tex.z - g_atlasDescHM.tex.w - 0.5) * g_atlasDescHM.tex.x, sum3);
        value4 = min(g_world[3].y + g_snapMaxHeight,
            max(g_world[3].y + g_snapMinHeight,
            tex2Dlod(atlasTilesHMSampler,
            float4(float2(blended, lerp(product, sum5 * g_atlasDescHM.tex.y, sum4)), 0.0, 0.0)).x));
    }
    else
    {
        value4 = g_world[3].y;
    }
    float dotProduct2 = dot(float2(input.position0.y, 1.0), float2(vectorLength1, value4));
    float4 transformed = mul(float4(float3(dotProduct, dotProduct2, dotProduct1), 1.0), g_viewProjMat);
    float value12 = 0.0 != g_fogParams.m_colorEdgeFog.w
        ? saturate((g_fogParams.m_scatterStartEnabled.z - dotProduct2 * 0.001) * g_fogParams.m_scatterStartEnabled.w)
        * max(value11.y, value11.x) : 0.0;
    float sum7 = dotProduct2 - g_cameraPos.y;
    float dotProduct3 = dot(float3(sum6, sum7, sum8), float3(sum6, sum7, sum8));
    float product5 = (0.001 < abs(sum7) ? sum7 : 0.001) * g_fogParams.m_densityHeightFalloffDistance.y;
    float ratio = (1.0 - exp2(-product5)) * g_fogParamsView.x / product5;
    float product6 = dotProduct3 * rsqrt(dotProduct3);
    float3 product7 = pow(saturate(dot(normalize(float3(sum6, sum7, sum8)), -g_sunLight.m_dir)),
        max(g_fogParams.m_scatterColorSunExp.w, 0.0001)) * g_fogParams.m_scatterColorSunExp.xyz;
    float product8 = max(product6 - g_fogParams.m_scatterStartEnabled.x, 0.0) * ratio;
    float blended1 = lerp(1.0
        - min(exp2(-(ratio * max(product6 - g_fogParams.m_densityHeightFalloffDistance.z, 0.0))), 1.0), 1.0, value12);
    float3 product9 = (g_fogParams.m_colorEdgeFog.xyz * blended1 + lerp(1.0 - min(exp2(-product8), 1.0), 1.0, value12)
        * product7) * g_fogParams.m_scatterStartEnabled.y;
    float sum9 = 1.0 - blended1 * g_fogParams.m_scatterStartEnabled.y;
    if (g_volumetricFogParams.fogEnabled != 0u)
    {
        float3 transformed1 = mul(float4(float3(dotProduct, dotProduct2, dotProduct1), 1.0), g_jitteredViewProjMat).xyw;
        float2 factor = saturate(transformed1.xy / transformed1.z * float2(0.5, -0.5) + 0.5);
        float value13 = float(g_volumetricFogParams.fogTextureDepth);
        float sum10 = value13 * (length(float3(sum6, sum7, sum8)) / g_volumetricFogParams.fogDistance)
            / g_volumetricFogParams.curveCConst + 1.0;
        float4 volumetricFogTextureSample = g_volumetricFogTexture.SampleLevel(SS_FILTER_LINEAR_ADDRESS_CLAMP_shared,
            float3(factor, saturate(log2(sum10) * g_volumetricFogParams.curvePConst * 1.0000002 / value13)), 0.0);
        product9 = product9 * volumetricFogTextureSample.w + volumetricFogTextureSample.xyz;
        sum9 *= volumetricFogTextureSample.w;
    }
    output.sv_position0 = float4(transformed.xy, transformed.z - diffuseUVSpeedAlphaOffset.w, transformed.w);
    output.texcoord3 = float4(condition ? product9 * g_localFogForwardParams.w + g_localFogForwardParams.xyz
        : product9, condition ? sum9 * g_localFogForwardParams.w : sum9);
    output.texcoord4 = float4(dotProduct, dotProduct2, dotProduct1, transformed.w);
    float power;
    float3 direction, product4;
    if (AlphaFreshnelEnable || EnableLighting)
    {
        float product1 = vectorLength1 * (float(input.normal0 >> 8u & 255u) * 0.007874016 - 1.0);
        float product2 = vectorLength2 * (float(input.normal0 >> 16u & 255u) * 0.007874016 - 1.0);
        float product3 = vectorLength * (float(input.normal0 & 255u) * 0.007874016 - 1.0);
        if (EnableLighting)
        {
            direction = normalize(float3(product1, product2, product3));
            product4 = lightMultipliers.y * (g_HDRParams.y * g_sunLight.m_color.xyz);
        }
        if (AlphaFreshnelEnable)
        {
            float3 direction1 = normalize(float3(g_cameraPos.x - dotProduct, g_cameraPos.y - dotProduct2, g_cameraPos.z
                - dotProduct1));
            float value5;
            if (EnableLighting)
            {
                value5 = dot(direction1.yzx, direction);
            }
            else
            {
                value5 = dot(direction1, normalize(float3(product3, product1, product2)));
            }
            power = pow(1.0 - abs(value5), alphaFadeAmountFresnel.z);
        }
    }
    float value8;
    if (!EnableLighting)
    {
        value8 = TintlColor.x;
    }
    else
    {
        value8 = product4.x + max(dot(g_sh9[0], float4(1.0, direction)), 0.0001) * lightMultipliers.z
            + selfIllumLight.x;
    }
    float value9;
    if (!EnableLighting)
    {
        value9 = TintlColor.y;
    }
    else
    {
        value9 = product4.y + max(dot(g_sh9[1], float4(1.0, direction)), 0.0001) * lightMultipliers.z
            + selfIllumLight.y;
    }
    float value10;
    if (!EnableLighting)
    {
        value10 = TintlColor.z;
    }
    else
    {
        value10 = product4.z + max(dot(g_sh9[2], float4(1.0, direction)), 0.0001) * lightMultipliers.z
            + selfIllumLight.z;
    }
    float3 value14;
    if (AlphaFreshnelEnable)
    {
        value14 = lerp(input.color0.xyz, FreshnelColor.xyz, power);
    }
    else
    {
        value14 = input.color0.xyz;
    }
    float value15;
    if (AlphaFreshnelEnable)
    {
        value15 = lerp(input.color0.w, -input.color0.w * alphaFadeAmountFresnel.w, power);
    }
    else
    {
        value15 = input.color0.w;
    }
    float product10 = value14.x * value8;
    if (EnableLighting)
    {
        product10 *= TintlColor.x;
    }
    float product11 = value14.y * value9;
    if (EnableLighting)
    {
        product11 *= TintlColor.y;
    }
    float product12 = value14.z * value10;
    if (EnableLighting)
    {
        product12 *= TintlColor.z;
    }
    output.texcoord2 = float4(product10 * lightMultipliers.x, product11 * lightMultipliers.x, product12
        * lightMultipliers.x, value15 * TintlColor.w);
    float2 product13 = abs(diffuseUVSpeedAlphaOffset.z - value15) * distortion_UV_Speed_Amount.zw;
    output.texcoord0 = float4(product13 * 0.5 + (value7 + input.texcoord0), -product13);
    return output;
}

static const float2 fxo_table1_0[4] = {
    float2(1.0, 0.0), float2(0.0, -1.0), float2(-1.0, 0.0), float2(0.0, 1.0)
};
static const float fxo_table1_1[4] = {
    0.0, 1.0, 0.0, -1.0
};

PS_OUTPUT fxo_entry1(VS_OUTPUT input, uniform bool AlphaAdditiveEnable)
{
    PS_OUTPUT output;
    float4 diffuseMapSample = tex2D(diffuseSampler, tex2D(distortionSampler, input.texcoord1).xy * input.texcoord0.zw
        + input.texcoord0.xy);
    float factor = saturate((input.texcoord4.w - fadeMinDistance) / (fadeMaxDistance - fadeMinDistance));
    float value = max(softFactor, 0.0001);
    float2 product = input.sv_position0.xy * g_screen.zw;
    float4 hierarchicalZMapSample = tex2Dlod(g_hierarchicalZMapSampler, float4(product, 0.0, 0.0));
    float product1 = saturate(factor + alphaFadeAmountFresnel.x) * input.texcoord2.w
        * saturate(1.0 / value * (abs(hierarchicalZMapSample.x) * g_farNearPlane.x - input.texcoord4.w));
    float value1;
    if (AlphaAdditiveEnable)
    {
        value1 = saturate((product1 + diffuseMapSample.w - 1.0) * alphaFadeAmountFresnel.y);
    }
    else
    {
        value1 = saturate(diffuseMapSample.w * product1);
    }
    if (g_visTunnelObjectsParams.enabled != 0 && g_enableVisTunnel)
    {
        float factor1 = saturate(length(input.texcoord4.xyz - g_lodCameraPos.xyz) * g_lodCameraPos.w
            / g_visTunnelObjectsParams.workingDistance);
        float2 ratio = (product / g_DRRParams.xy - 0.5)
            / (pow(1.0 - factor1, g_visTunnelObjectsParams.opacityPower) * g_visTunnelObjectsParams.nearConeRadius
            + g_visTunnelObjectsParams.farConeRadius);
        float sum = min(g_screen.w * g_screen.x, g_visTunnelObjectsParams.maxAspectRatio) * ratio.x + 0.5;
        float sum1 = ratio.y + 0.5;
        float value2 = max(factor1,
            max(max(g_visTunnelObjectsParams.minimumFade, 0.1),
            min(pow(tex2D(g_visTunnelObjectsSampler, float2(sum, sum1)).w, g_visTunnelObjectsParams.screenSpaceFactor),
            1.0)));
        float product2 = g_time.z * g_TAAParams2.y;
        uint value3 = uint(product2) & 3u;
        float2 tableValue = fxo_table1_0[value3];
        float sum2 = dot(tableValue, input.sv_position0.xy) * 0.7548777
            + dot(float2(fxo_table1_1[value3], tableValue.x), input.sv_position0.xy) * 0.5698403;
        value1 *= pow(value2 - frac(product2 * 0.41421357 + sum2), g_visibilityTunnelCompensation) >= 0.0001 ? 1.0
            : 0.0;
    }
    float3 product3 = pow(diffuseMapSample.xyz, g_gammaCorrection.x) * input.texcoord2.xyz;
    float value4 = g_enableEnvMultiplier ? g_envLumMultipliers.x : 1.0;
    float3 product4 = value4 * product3;
    output.sv_target0 = float4((1.0 - saturate(fogAdjustBlend))
        * (product4 * input.texcoord3.w + input.texcoord3.xyz - product3 * value4) + product4, value1);
    return output;
}

technique ColorTransparent < int renderType = 0; int channelType = 1; bool skinned = false; bool instanced = false; bool dualUV = false; >
{
    pass Main
    {
        RenderState = RenderState
        {
            BlendEnable = true;
            SrcBlend = (srcBlend < 6) ? (srcBlend < 3) ? (srcBlend < 2) ? ZERO : ONE : (srcBlend < 4) ? SRC_COLOR : (srcBlend < 5) ? INV_SRC_COLOR : SRC_ALPHA : (srcBlend < 9) ? (srcBlend < 7) ? INV_SRC_ALPHA : (srcBlend < 8) ? DEST_ALPHA : INV_DEST_ALPHA : (srcBlend < 10) ? DEST_COLOR : (srcBlend < 11) ? INV_DEST_COLOR : SRC_ALPHA_SAT;
            DestBlend = (destBlend < 6) ? (destBlend < 3) ? (destBlend < 2) ? ZERO : ONE : (destBlend < 4) ? SRC_COLOR : (destBlend < 5) ? INV_SRC_COLOR : SRC_ALPHA : (destBlend < 9) ? (destBlend < 7) ? INV_SRC_ALPHA : (destBlend < 8) ? DEST_ALPHA : INV_DEST_ALPHA : (destBlend < 10) ? DEST_COLOR : (destBlend < 11) ? INV_DEST_COLOR : SRC_ALPHA_SAT;
            BlendOp = ADD;
            SrcBlendAlpha = (srcBlend < 6) ? (srcBlend < 3) ? (srcBlend < 2) ? ZERO : ONE : (srcBlend < 4) ? SRC_ALPHA : (srcBlend < 5) ? INV_SRC_ALPHA : SRC_ALPHA : (srcBlend < 9) ? (srcBlend < 7) ? INV_SRC_ALPHA : (srcBlend < 8) ? DEST_ALPHA : INV_DEST_ALPHA : (srcBlend < 10) ? DEST_ALPHA : (srcBlend < 11) ? INV_DEST_ALPHA : SRC_ALPHA_SAT;
            DestBlendAlpha = (destBlend < 6) ? (destBlend < 3) ? (destBlend < 2) ? ZERO : ONE : (destBlend < 4) ? SRC_ALPHA : (destBlend < 5) ? INV_SRC_ALPHA : SRC_ALPHA : (destBlend < 9) ? (destBlend < 7) ? INV_SRC_ALPHA : (destBlend < 8) ? DEST_ALPHA : INV_DEST_ALPHA : (destBlend < 10) ? DEST_ALPHA : (destBlend < 11) ? INV_DEST_ALPHA : SRC_ALPHA_SAT;
            BlendOpAlpha = ADD;
            DepthAccess = READ;
            DepthBias = 0.0;
            SlopeScaledDepthBias = 0.0;
            DepthFunc = (g_reverseDepthEnable) ? GEQUAL : LEQUAL;
            CullMode = (doubleSided) ? NONE : CCW;
            FillMode = (g_useWireFrame) ? WIREFRAME : SOLID;
            StencilFunc = DISABLE;
            StencilFail = KEEP;
            StencilDepthFail = KEEP;
            StencilPass = KEEP;
            StencilRef = 0;
            StencilMask = 0;
            StencilWriteMask = 0;
            ColorWriteMask0 = RED | GREEN | BLUE;
            ColorWriteMask1 = ALL;
            ColorWriteMask2 = ALL;
            ColorWriteMask3 = ALL;
            ColorWriteMask4 = NONE;
            MultisampleEnable = false;
            AlphaToCoverage = false;
        };
        VertexShader = compile vs_4_0 fxo_entry0(alphaFreshnelEnable, enableLighting, g_snapToTerrain, g_useTime);
        PixelShader = compile ps_4_0 fxo_entry1(alphaAdditiveEnable);
    }
}

