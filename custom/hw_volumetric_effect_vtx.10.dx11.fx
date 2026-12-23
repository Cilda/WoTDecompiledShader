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
bool dynamicObject < int exposed = 1; string name = "Dynamic Object"; string desc = "Whether this material should be treated as part of a dynamic object or not"; string groupName = "Material Settings.Params"; >;
bool applyOverlay < string name = "Apply overlay material"; string groupName = "Material Settings.Params"; >;
float4x4 g_world : World;
float4x4 g_prevWorld : PrevWorld;
float4x4 g_instancingStream[16] : InstancingStream;
float g_ditherCoeff < int exposed = 1; string Name = "Dithering coefficient"; string GroupName = "Dithering"; float4 range = {0, 100, 1, 1}; >;
bool g_enableVisTunnel < int exposed = 0; string name = "Enable Visibility Tunnel"; string groupName = "Visibility Tunnel"; >;
int alphaReference < int exposed = 1; string name = "Reference Value"; string desc = "The alpha value cut-off value"; string groupName = "Material Settings.Alpha Test"; float4 range = {0, 255, 1, 0}; >;
float4 TintlColor < int exposed = 1; string name = "Tint Color"; string groupName = "Volumetric Settings.Diffuse Map"; string control = "ColorPicker"; string alphaMode = "Alpha"; >;
float4 diffuseUVSpeedAlphaOffset < int exposed = 1; string xyName = "Diffuse UV Speed"; string zName = "Distortion Vertex Alpha Modulate"; string wName = "Camera Offset"; string xyGroupName = "Volumetric Settings.Diffuse Map"; string zGroupName = "Volumetric Settings.Distortion Map"; string wGroupName = "Volumetric Settings.Other"; >;
float4 distortion_UV_Speed_Amount < int exposed = 1; string xyName = "Distortion UV Speed"; string zwName = "Distortion UV Amount"; string groupName = "Volumetric Settings.Distortion Map"; >;
float4 lightMultipliers < int exposed = 1; string xName = "HDR Multiplier"; string yName = "Scattered Light Multiplier"; string zName = "Indirect Light Multiplier"; string groupName = "Volumetric Settings.Lighting"; >;
float3 selfIllumLight < int exposed = 1; string name = "Self Illum Light"; string desc = "Coloured Self Illumination Light"; string groupName = "Volumetric Settings.Lighting"; string control = "ColorPicker"; >;
float g_visibilityTunnelCompensation < int exposed = 1; string name = "Vis. Tunnel compensation"; string desc = "Amplifies the effect of the visibility tunnel. The higher the value, the more aggressively the tunnel reduces object transparency."; string groupName = "Volumetric Settings.Lighting"; >;
float4 FreshnelColor < int exposed = 1; string name = "Freshnel Color"; string groupName = "Volumetric Settings.Alpha Freshnel"; string control = "ColorPicker"; string alphaMode = "None"; >;
float4 alphaFadeAmountFresnel < int exposed = 1; string xName = "Fade Min Alpha"; string yName = "Alpha Trim Amount"; string zName = "Fresnel Falloff"; string wName = "Fresnel Offset"; string xGroupName = "Volumetric Settings.Other"; string yGroupName = "Volumetric Settings.Alpha Trim"; string zwGroupName = "Volumetric Settings.Alpha Freshnel"; >;
float softFactor < int exposed = 1; string name = "Soft Factor"; string groupName = "Volumetric Settings.Other"; >;
float fadeMinDistance < int exposed = 1; string name = "Fade Min Distance"; string groupName = "Volumetric Settings.Other"; >;
float fadeMaxDistance < int exposed = 1; string name = "Fade Max Distance"; string groupName = "Volumetric Settings.Other"; >;
float fogAdjustBlend < int exposed = 1; string name = "Fog Adjust Blend"; string groupName = "Fog Settings"; string control = "Slider"; string desc = "Влияние тумана, настроенного в Environment:

0 - туман влияет на эффект в полной мере
(рекомендуется для non-emissive эффектов - дымы, туманы etc).

1 - настройки тумана игнорируются эффектом 
(рекомендуется для emissive эффектов, например пламени)"; float4 range = {0, 1, 0.01, 2}; >;
bool g_enableEnvMultiplier < int exposed = 1; string name = "Enable Environment Luminance Multipliers"; string groupName = "Environment override"; string desc = "Controls whether VFX models multiplier parameter from Environment settings is applied"; >;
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
float4 g_tessZoomThresholdAndScale;
float g_snapMinHeight < int exposed = 1; string name = "Vehicle Min Offset"; string groupName = "Terrain Snapping"; string desc = "Minimum possible offset from vehicle Y position"; >;
float g_snapMaxHeight < int exposed = 1; string name = "Vehicle Max Offset"; string groupName = "Terrain Snapping"; string desc = "Maximum possible offset from vehicle Y position"; >;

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
selection bool enableLighting < int exposed = 1; string name = "Enable Lighting"; string desc = "Enable lighting for smoke, sand, etc."; string groupName = "Volumetric Settings.Lighting"; > = false : [true, false];
selection bool alphaFreshnelEnable < int exposed = 1; string name = "Useb Alpha Freshnel"; string groupName = "Volumetric Settings.Alpha Freshnel"; > = false : [true, false];
selection bool alphaAdditiveEnable < int exposed = 1; string name = "Use Alpha Trim"; string groupName = "Volumetric Settings.Alpha Trim"; > = false : [true, false];
selection bool g_useTime < int exposed = 1; string name = "Use Time"; string groupName = "Volumetric Settings.Other"; > = true : [true, false];
selection int g_vtColorPassFilter = 9 : [1, 6, 7, 8, 9];
selection bool g_snapToTerrain < int exposed = 1; string name = "Enabled"; string groupName = "Terrain Snapping"; > = true : [true, false];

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
texture2D diffuseMap < int exposed = 1; string name = "Diffuse Map"; string desc = "The albedo map for the material"; string groupName = "Volumetric Settings.Diffuse Map"; >;
Texture2D distortionMap < int exposed = 1; string name = "Distortion Map"; string desc = "The distortion map for the material"; string groupName = "Volumetric Settings.Distortion Map"; >;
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
        AddressU = ((texAddressMode == 1) ? WRAP : ((texAddressMode == 2) ? MIRROR : CLAMP));
        AddressV = ((texAddressMode == 1) ? WRAP : ((texAddressMode == 2) ? MIRROR : CLAMP));
        AddressW = ((texAddressMode == 1) ? WRAP : ((texAddressMode == 2) ? MIRROR : CLAMP));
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
        AddressU = ((texAddressMode == 1) ? WRAP : ((texAddressMode == 2) ? MIRROR : CLAMP));
        AddressV = ((texAddressMode == 1) ? WRAP : ((texAddressMode == 2) ? MIRROR : CLAMP));
        AddressW = ((texAddressMode == 1) ? WRAP : ((texAddressMode == 2) ? MIRROR : CLAMP));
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

VS_OUTPUT fxo_entry0(VS_INPUT input, uniform bool fxo_selection0, uniform bool fxo_selection1, uniform bool fxo_selection2, uniform bool fxo_selection3)
{
    VS_OUTPUT output;
    float4 v0 = 0;
    float4 v1 = 0;
    float4 v2 = 0;
    float4 v3 = 0;
    float4 o0 = 0;
    float4 o1 = 0;
    float4 o2 = 0;
    float4 o3 = 0;
    float4 o4 = 0;
    float4 o5 = 0;
    uint4 r0 = 0u;
    uint4 r1 = 0u;
    uint4 r2 = 0u;
    uint4 r3 = 0u;
    uint4 r4 = 0u;
    if (fxo_selection3 == true) {
        if (fxo_selection2 == true) {
            if (fxo_selection1 == true) {
                if (fxo_selection0 == true) {
                    uint4 r5 = 0u;

                    v0.xyzw = input.position0;
                    v1.x = asfloat(input.normal0);
                    v2.xyzw = input.color0;
                    v3.xy = input.texcoord0;

                    r0.x = asuint((dot(float4(g_world[0][0], g_world[0][1], g_world[0][2], g_world[0][3]).xyzx.xyz, float4(g_world[0][0], g_world[0][1], g_world[0][2], g_world[0][3]).xyzx.xyz).xxxx)).x;
                    r0.x = asuint((sqrt(asfloat(r0.xxxx)))).x;
                    r1.x = asuint((dot(float4(g_world[1][0], g_world[1][1], g_world[1][2], g_world[1][3]).xyzx.xyz, float4(g_world[1][0], g_world[1][1], g_world[1][2], g_world[1][3]).xyzx.xyz).xxxx)).x;
                    r1.x = asuint((sqrt(asfloat(r1.xxxx)))).x;
                    r1.z = asuint((dot(float4(g_world[2][0], g_world[2][1], g_world[2][2], g_world[2][3]).xyzx.xyz, float4(g_world[2][0], g_world[2][1], g_world[2][2], g_world[2][3]).xyzx.xyz).xxxx)).z;
                    r0.z = asuint((sqrt(asfloat(r1.zzzz)))).z;
                    r2.xz = asuint((v0.xxzx)).xz;
                    r2.yw = asuint((float4(0.0f, 1.0f, 0.0f, 1.0f))).yw;
                    r0.yw = asuint((float4(g_world[3][0], g_world[3][1], g_world[3][2], g_world[3][3]).xxxz)).yw;
                    r3.x = asuint((dot(asfloat(r2.xyxx).xy, asfloat(r0.xyxx).xy).xxxx)).x;
                    r3.z = asuint((dot(asfloat(r2.zwzz).xy, asfloat(r0.zwzz).xy).xxxx)).z;
                    r0.yw = asuint((max(asfloat(r3.xxxz), float4(g_atlasDescHM.bound.x, g_atlasDescHM.bound.y, g_atlasDescHM.bound.z, g_atlasDescHM.bound.w).xxxy))).yw;
                    r0.yw = asuint((min(asfloat(r0.yyyw), float4(g_atlasDescHM.bound.x, g_atlasDescHM.bound.y, g_atlasDescHM.bound.z, g_atlasDescHM.bound.w).zzzw))).yw;
                    precise float4 fxo_shader_fxo_precise_1343 = asfloat(r0.yyyw) + (-float4(g_atlasDescHM.bound.x, g_atlasDescHM.bound.y, g_atlasDescHM.bound.z, g_atlasDescHM.bound.w).xxxy);
                    r0.yw = asuint((fxo_shader_fxo_precise_1343)).yw;
                    precise float4 fxo_shader_fxo_precise_1553 = asfloat(r0.yyyw) * float4(g_atlasDescHM.grid.x, g_atlasDescHM.grid.y, g_atlasDescHM.grid.z, g_atlasDescHM.grid.w).xxxy;
                    r1.zw = asuint((fxo_shader_fxo_precise_1553)).zw;
                    r1.zw = asuint((floor(asfloat(r1.zzzw)))).zw;
                    precise float4 fxo_shader_fxo_precise_1806 = float4(1.0f, 1.0f, 1.0f, 1.0f) / float4(g_atlasDescHM.grid.x, g_atlasDescHM.grid.y, g_atlasDescHM.grid.z, g_atlasDescHM.grid.w).zwzz;
                    r2.xy = asuint((fxo_shader_fxo_precise_1806)).xy;
                    precise float4 fxo_shader_fxo_precise_2019 = asfloat(r2.xyxx) + float4(-1.0f, -1.0f, 0.0f, 0.0f);
                    r2.xy = asuint((fxo_shader_fxo_precise_2019)).xy;
                    r1.zw = asuint((max(asfloat(r1.zzzw), float4(0.0f, 0.0f, 0.0f, 0.0f)))).zw;
                    r1.zw = asuint((min(asfloat(r2.xxxy), asfloat(r1.zzzw)))).zw;
                    precise float4 fxo_shader_fxo_precise_2297 = mad(asfloat(r0.yyyw), float4(g_atlasDescHM.grid.x, g_atlasDescHM.grid.y, g_atlasDescHM.grid.z, g_atlasDescHM.grid.w).xxxy, (-asfloat(r1.zzzw)));
                    r0.yw = asuint((fxo_shader_fxo_precise_2297)).yw;
                    precise float4 fxo_shader_fxo_precise_2525 = asfloat(r1.zzzw) + float4(0.0f, 0.0f, 0.5f, 0.5f);
                    r1.zw = asuint((fxo_shader_fxo_precise_2525)).zw;
                    precise float4 fxo_shader_fxo_precise_2659 = asfloat(r1.zzzw) * float4(g_atlasDescHM.grid.x, g_atlasDescHM.grid.y, g_atlasDescHM.grid.z, g_atlasDescHM.grid.w).zzzw;
                    r1.zw = asuint((fxo_shader_fxo_precise_2659)).zw;
                    r2.xyzw = asuint((tex2Dlod(atlasIndirectHMSampler, float4(asfloat(r1.zwzz).xy, 0.0f, (0.0f).xxxx.x)).xyzw)).xyzw;
                    precise float4 fxo_shader_fxo_precise_2980 = asfloat(r2.xxxx) * float4(g_atlasDescHM.grid.x, g_atlasDescHM.grid.y, g_atlasDescHM.grid.z, g_atlasDescHM.grid.w).zzzz;
                    r1.z = asuint((fxo_shader_fxo_precise_2980)).z;
                    r4.y = asuint((floor(asfloat(r1.zzzz)))).y;
                    precise float4 fxo_shader_fxo_precise_3229 = asfloat(r4.yyyy) / float4(g_atlasDescHM.grid.x, g_atlasDescHM.grid.y, g_atlasDescHM.grid.z, g_atlasDescHM.grid.w).zzzz;
                    r1.z = asuint((fxo_shader_fxo_precise_3229)).z;
                    precise float4 fxo_shader_fxo_precise_3430 = (-asfloat(r1.zzzz)) + asfloat(r2.xxxx);
                    r1.z = asuint((fxo_shader_fxo_precise_3430)).z;
                    r4.x = asuint((floor(asfloat(r1.zzzz)))).x;
                    precise float4 fxo_shader_fxo_precise_3599 = mad(asfloat(r4.xxxy), float4(g_atlasDescHM.tex.x, g_atlasDescHM.tex.y, g_atlasDescHM.tex.z, g_atlasDescHM.tex.w).zzzz, float4(g_atlasDescHM.tex.x, g_atlasDescHM.tex.y, g_atlasDescHM.tex.z, g_atlasDescHM.tex.w).wwww);
                    r1.zw = asuint((fxo_shader_fxo_precise_3599)).zw;
                    precise float4 fxo_shader_fxo_precise_3899 = asfloat(r1.zzzw) + float4(0.0f, 0.0f, 0.5f, 0.5f);
                    r1.zw = asuint((fxo_shader_fxo_precise_3899)).zw;
                    precise float4 fxo_shader_fxo_precise_4033 = asfloat(r1.zzzw) * float4(g_atlasDescHM.tex.x, g_atlasDescHM.tex.y, g_atlasDescHM.tex.z, g_atlasDescHM.tex.w).xxxy;
                    r1.zw = asuint((fxo_shader_fxo_precise_4033)).zw;
                    precise float4 fxo_shader_fxo_precise_4232 = asfloat(r4.xyxx) + float4(1.0f, 1.0f, 0.0f, 0.0f);
                    r2.xy = asuint((fxo_shader_fxo_precise_4232)).xy;
                    precise float4 fxo_shader_fxo_precise_4366 = mad(asfloat(r2.xyxx), float4(g_atlasDescHM.tex.x, g_atlasDescHM.tex.y, g_atlasDescHM.tex.z, g_atlasDescHM.tex.w).zzzz, (-float4(g_atlasDescHM.tex.x, g_atlasDescHM.tex.y, g_atlasDescHM.tex.z, g_atlasDescHM.tex.w).wwww));
                    r2.xy = asuint((fxo_shader_fxo_precise_4366)).xy;
                    precise float4 fxo_shader_fxo_precise_4669 = asfloat(r2.xyxx) + float4(-0.5f, -0.5f, 0.0f, 0.0f);
                    r2.xy = asuint((fxo_shader_fxo_precise_4669)).xy;
                    precise float4 fxo_shader_fxo_precise_4803 = mad(asfloat(r2.xyxx), float4(g_atlasDescHM.tex.x, g_atlasDescHM.tex.y, g_atlasDescHM.tex.z, g_atlasDescHM.tex.w).xyxx, (-asfloat(r1.zwzz)));
                    r2.xy = asuint((fxo_shader_fxo_precise_4803)).xy;
                    precise float4 fxo_shader_fxo_precise_5027 = mad(asfloat(r0.yyyw), asfloat(r2.xxxy), asfloat(r1.zzzw));
                    r0.yw = asuint((fxo_shader_fxo_precise_5027)).yw;
                    r2.xyzw = asuint((tex2Dlod(atlasTilesHMSampler, float4(asfloat(r0.ywyy).xy, 0.0f, (0.0f).xxxx.x)).xyzw)).xyzw;
                    precise float4 fxo_shader_fxo_precise_5284 = float4(g_world[3][0], g_world[3][1], g_world[3][2], g_world[3][3]).yyyy + float4(g_snapMinHeight, g_snapMaxHeight, 0.0f, 0.0f).xxxy;
                    r0.yw = asuint((fxo_shader_fxo_precise_5284)).yw;
                    r0.y = asuint((max(asfloat(r0.yyyy), asfloat(r2.xxxx)))).y;
                    r1.y = asuint((min(asfloat(r0.wwww), asfloat(r0.yyyy)))).y;
                    r2.x = asuint((v0.yyyy)).x;
                    r2.y = asuint(((1.0f).xxxx)).y;
                    r3.y = asuint((dot(asfloat(r2.xyxx).xy, asfloat(r1.xyxx).xy).xxxx)).y;
                    r1.y = (asuint(v1.xxxx) >> ((8u).xxxx & 31u)).y;
                    r1.z = (asuint(v1.xxxx) >> ((16u).xxxx & 31u)).z;
                    r0.yw = (r1.yyyz & uint4(0u, 255u, 0u, 255u)).yw;
                    r2.yz = asuint((float4(r0.yywy))).yz;
                    r0.y = (asuint(v1.xxxx) & (255u).xxxx).y;
                    r2.x = asuint((float4(r0.yyyy))).x;
                    precise float4 fxo_shader_fxo_precise_6060 = mad(asfloat(r2.xxyz), float4(0.0f, 0.007874016f, 0.007874016f, 0.007874016f), float4(0.0f, -1.0f, -1.0f, -1.0f));
                    r1.yzw = asuint((fxo_shader_fxo_precise_6060)).yzw;
                    precise float4 fxo_shader_fxo_precise_6232 = asfloat(r1.xxxx) * asfloat(r1.zzzz);
                    r2.y = asuint((fxo_shader_fxo_precise_6232)).y;
                    precise float4 fxo_shader_fxo_precise_6350 = asfloat(r0.zzzx) * asfloat(r1.wwwy);
                    r2.zw = asuint((fxo_shader_fxo_precise_6350)).zw;
                    r0.x = asuint((dot(asfloat(r2.yzwy).xyz, asfloat(r2.yzwy).xyz).xxxx)).x;
                    r0.x = asuint((rsqrt(asfloat(r0.xxxx)))).x;
                    precise float4 fxo_shader_fxo_precise_6595 = asfloat(r0.xxxx) * asfloat(r2.yyzw);
                    r0.yzw = asuint((fxo_shader_fxo_precise_6595)).yzw;
                    precise float4 fxo_shader_fxo_precise_6717 = asfloat(r3.yyyy) * float4(g_viewProjMat[1][0], g_viewProjMat[1][1], g_viewProjMat[1][2], g_viewProjMat[1][3]).xyzw;
                    r1.xyzw = asuint((fxo_shader_fxo_precise_6717)).xyzw;
                    precise float4 fxo_shader_fxo_precise_6920 = mad(asfloat(r3.xxxx), float4(g_viewProjMat[0][0], g_viewProjMat[0][1], g_viewProjMat[0][2], g_viewProjMat[0][3]).xyzw, asfloat(r1.xyzw));
                    r1.xyzw = asuint((fxo_shader_fxo_precise_6920)).xyzw;
                    precise float4 fxo_shader_fxo_precise_7145 = mad(asfloat(r3.zzzz), float4(g_viewProjMat[2][0], g_viewProjMat[2][1], g_viewProjMat[2][2], g_viewProjMat[2][3]).xyzw, asfloat(r1.xyzw));
                    r1.xyzw = asuint((fxo_shader_fxo_precise_7145)).xyzw;
                    precise float4 fxo_shader_fxo_precise_7370 = asfloat(r1.xyzw) + float4(g_viewProjMat[3][0], g_viewProjMat[3][1], g_viewProjMat[3][2], g_viewProjMat[3][3]).xyzw;
                    r1.xyzw = asuint((fxo_shader_fxo_precise_7370)).xyzw;
                    precise float4 fxo_shader_fxo_precise_7573 = asfloat(r1.zzzz) + (-float4(diffuseUVSpeedAlphaOffset.x, diffuseUVSpeedAlphaOffset.y, diffuseUVSpeedAlphaOffset.z, diffuseUVSpeedAlphaOffset.w).wwww);
                    o0.z = (fxo_shader_fxo_precise_7573).z;
                    precise float4 fxo_shader_fxo_precise_7797 = (-asfloat(r3.xyzx)) + float4(g_cameraPos.x, g_cameraPos.y, g_cameraPos.z, g_cameraPos.w).xyzx;
                    r2.xyz = asuint((fxo_shader_fxo_precise_7797)).xyz;
                    r1.z = asuint((dot(asfloat(r2.xyzx).xyz, asfloat(r2.xyzx).xyz).xxxx)).z;
                    r1.z = asuint((rsqrt(asfloat(r1.zzzz)))).z;
                    precise float4 fxo_shader_fxo_precise_8102 = asfloat(r1.zzzz) * asfloat(r2.xyzx);
                    r2.xyz = asuint((fxo_shader_fxo_precise_8102)).xyz;
                    r1.z = asuint((dot(asfloat(r2.yzxy).xyz, asfloat(r0.yzwy).xyz).xxxx)).z;
                    precise float4 fxo_shader_fxo_precise_8301 = (-abs(asfloat(r1.zzzz))) + (1.0f).xxxx;
                    r1.z = asuint((fxo_shader_fxo_precise_8301)).z;
                    r1.z = asuint((log2(asfloat(r1.zzzz)))).z;
                    precise float4 fxo_shader_fxo_precise_8469 = asfloat(r1.zzzz) * float4(alphaFadeAmountFresnel.x, alphaFadeAmountFresnel.y, alphaFadeAmountFresnel.z, alphaFadeAmountFresnel.w).zzzz;
                    r1.z = asuint((fxo_shader_fxo_precise_8469)).z;
                    r1.z = asuint((exp2(asfloat(r1.zzzz)))).z;
                    precise float4 fxo_shader_fxo_precise_8733 = (-v2.xyzx) + float4(FreshnelColor.x, FreshnelColor.y, FreshnelColor.z, FreshnelColor.w).xyzx;
                    r2.xyz = asuint((fxo_shader_fxo_precise_8733)).xyz;
                    precise float4 fxo_shader_fxo_precise_8912 = mad((-v2.wwww), float4(alphaFadeAmountFresnel.x, alphaFadeAmountFresnel.y, alphaFadeAmountFresnel.z, alphaFadeAmountFresnel.w).wwww, (-v2.wwww));
                    r2.w = asuint((fxo_shader_fxo_precise_8912)).w;
                    precise float4 fxo_shader_fxo_precise_9139 = mad(asfloat(r1.zzzz), asfloat(r2.xyzw), v2.xyzw);
                    r2.xyzw = asuint((fxo_shader_fxo_precise_9139)).xyzw;
                    precise float4 fxo_shader_fxo_precise_9276 = mad(float4(g_time.x, g_time.y, g_time.z, g_time.w).xxxx, float4(distortion_UV_Speed_Amount.x, distortion_UV_Speed_Amount.y, distortion_UV_Speed_Amount.z, distortion_UV_Speed_Amount.w).xyxx, v3.xyxx);
                    o2.xy = (fxo_shader_fxo_precise_9276).xy;
                    precise float4 fxo_shader_fxo_precise_9551 = mad(float4(g_time.x, g_time.y, g_time.z, g_time.w).xxxx, float4(diffuseUVSpeedAlphaOffset.x, diffuseUVSpeedAlphaOffset.y, diffuseUVSpeedAlphaOffset.z, diffuseUVSpeedAlphaOffset.w).xyxx, v3.xyxx);
                    r4.xy = asuint((fxo_shader_fxo_precise_9551)).xy;
                    precise float4 fxo_shader_fxo_precise_9830 = (-asfloat(r2.wwww)) + float4(diffuseUVSpeedAlphaOffset.x, diffuseUVSpeedAlphaOffset.y, diffuseUVSpeedAlphaOffset.z, diffuseUVSpeedAlphaOffset.w).zzzz;
                    r1.z = asuint((fxo_shader_fxo_precise_9830)).z;
                    precise float4 fxo_shader_fxo_precise_10062 = abs(asfloat(r1.zzzz)) * float4(distortion_UV_Speed_Amount.x, distortion_UV_Speed_Amount.y, distortion_UV_Speed_Amount.z, distortion_UV_Speed_Amount.w).zzzw;
                    r4.zw = asuint((fxo_shader_fxo_precise_10062)).zw;
                    precise float4 fxo_shader_fxo_precise_10304 = mad(asfloat(r4.zwzz), float4(0.5f, 0.5f, 0.0f, 0.0f), asfloat(r4.xyxx));
                    o1.xy = (fxo_shader_fxo_precise_10304).xy;
                    o1.zw = ((-asfloat(r4.zzzw))).zw;
                    precise float4 fxo_shader_fxo_precise_10492 = float4(g_HDRParams.x, g_HDRParams.y, g_HDRParams.z, g_HDRParams.w).yyyy * float4(g_sunLight.m_color.x, g_sunLight.m_color.y, g_sunLight.m_color.z, g_sunLight.m_color.w).xyzx;
                    r4.xyz = asuint((fxo_shader_fxo_precise_10492)).xyz;
                    r0.x = asuint(((1.0f).xxxx)).x;
                    r5.x = asuint((dot(float4(g_sh9[0].x, g_sh9[0].y, g_sh9[0].z, g_sh9[0].w).xyzw.xyzw, asfloat(r0.xyzw).xyzw).xxxx)).x;
                    r5.y = asuint((dot(float4(g_sh9[1].x, g_sh9[1].y, g_sh9[1].z, g_sh9[1].w).xyzw.xyzw, asfloat(r0.xyzw).xyzw).xxxx)).y;
                    r5.z = asuint((dot(float4(g_sh9[2].x, g_sh9[2].y, g_sh9[2].z, g_sh9[2].w).xyzw.xyzw, asfloat(r0.xyzw).xyzw).xxxx)).z;
                    r0.xyz = asuint((max(asfloat(r5.xyzx), float4(1e-04f, 1e-04f, 1e-04f, 0.0f)))).xyz;
                }
            }
        }
        else {
            if (fxo_selection1 == true) {
                if (fxo_selection0 == true) {
                    uint4 r5 = 0u;

                    v0.xyzw = input.position0;
                    v1.x = asfloat(input.normal0);
                    v2.xyzw = input.color0;
                    v3.xy = input.texcoord0;

                    r0.x = asuint((dot(float4(g_world[0][0], g_world[0][1], g_world[0][2], g_world[0][3]).xyzx.xyz, float4(g_world[0][0], g_world[0][1], g_world[0][2], g_world[0][3]).xyzx.xyz).xxxx)).x;
                    r0.x = asuint((sqrt(asfloat(r0.xxxx)))).x;
                    r1.x = asuint((dot(float4(g_world[1][0], g_world[1][1], g_world[1][2], g_world[1][3]).xyzx.xyz, float4(g_world[1][0], g_world[1][1], g_world[1][2], g_world[1][3]).xyzx.xyz).xxxx)).x;
                    r0.z = asuint((sqrt(asfloat(r1.xxxx)))).z;
                    r1.x = asuint((dot(float4(g_world[2][0], g_world[2][1], g_world[2][2], g_world[2][3]).xyzx.xyz, float4(g_world[2][0], g_world[2][1], g_world[2][2], g_world[2][3]).xyzx.xyz).xxxx)).x;
                    r1.x = asuint((sqrt(asfloat(r1.xxxx)))).x;
                    r2.xz = asuint((v0.xxyx)).xz;
                    r2.yw = asuint((float4(0.0f, 1.0f, 0.0f, 1.0f))).yw;
                    r0.yw = asuint((float4(g_world[3][0], g_world[3][1], g_world[3][2], g_world[3][3]).xxxy)).yw;
                    r3.x = asuint((dot(asfloat(r2.xyxx).xy, asfloat(r0.xyxx).xy).xxxx)).x;
                    r3.y = asuint((dot(asfloat(r2.zwzz).xy, asfloat(r0.zwzz).xy).xxxx)).y;
                    r2.x = asuint((v0.zzzz)).x;
                    r2.y = asuint(((1.0f).xxxx)).y;
                    r1.y = asuint((float4(g_world[3][0], g_world[3][1], g_world[3][2], g_world[3][3]).zzzz)).y;
                    r3.z = asuint((dot(asfloat(r2.xyxx).xy, asfloat(r1.xyxx).xy).xxxx)).z;
                    r1.y = (asuint(v1.xxxx) >> ((8u).xxxx & 31u)).y;
                    r1.z = (asuint(v1.xxxx) >> ((16u).xxxx & 31u)).z;
                    r0.yw = (r1.yyyz & uint4(0u, 255u, 0u, 255u)).yw;
                    r2.yz = asuint((float4(r0.yywy))).yz;
                    r0.y = (asuint(v1.xxxx) & (255u).xxxx).y;
                    r2.x = asuint((float4(r0.yyyy))).x;
                    precise float4 fxo_shader_fxo_precise_1564 = mad(asfloat(r2.xxyz), float4(0.0f, 0.007874016f, 0.007874016f, 0.007874016f), float4(0.0f, -1.0f, -1.0f, -1.0f));
                    r1.yzw = asuint((fxo_shader_fxo_precise_1564)).yzw;
                    precise float4 fxo_shader_fxo_precise_1731 = asfloat(r0.zzzx) * asfloat(r1.zzzy);
                    r0.yw = asuint((fxo_shader_fxo_precise_1731)).yw;
                    precise float4 fxo_shader_fxo_precise_1851 = asfloat(r1.xxxx) * asfloat(r1.wwww);
                    r0.z = asuint((fxo_shader_fxo_precise_1851)).z;
                    r0.x = asuint((dot(asfloat(r0.yzwy).xyz, asfloat(r0.yzwy).xyz).xxxx)).x;
                    r0.x = asuint((rsqrt(asfloat(r0.xxxx)))).x;
                    precise float4 fxo_shader_fxo_precise_2094 = asfloat(r0.xxxx) * asfloat(r0.yyzw);
                    r0.yzw = asuint((fxo_shader_fxo_precise_2094)).yzw;
                    precise float4 fxo_shader_fxo_precise_2216 = asfloat(r3.yyyy) * float4(g_viewProjMat[1][0], g_viewProjMat[1][1], g_viewProjMat[1][2], g_viewProjMat[1][3]).xyzw;
                    r1.xyzw = asuint((fxo_shader_fxo_precise_2216)).xyzw;
                    precise float4 fxo_shader_fxo_precise_2419 = mad(asfloat(r3.xxxx), float4(g_viewProjMat[0][0], g_viewProjMat[0][1], g_viewProjMat[0][2], g_viewProjMat[0][3]).xyzw, asfloat(r1.xyzw));
                    r1.xyzw = asuint((fxo_shader_fxo_precise_2419)).xyzw;
                    precise float4 fxo_shader_fxo_precise_2644 = mad(asfloat(r3.zzzz), float4(g_viewProjMat[2][0], g_viewProjMat[2][1], g_viewProjMat[2][2], g_viewProjMat[2][3]).xyzw, asfloat(r1.xyzw));
                    r1.xyzw = asuint((fxo_shader_fxo_precise_2644)).xyzw;
                    precise float4 fxo_shader_fxo_precise_2869 = asfloat(r1.xyzw) + float4(g_viewProjMat[3][0], g_viewProjMat[3][1], g_viewProjMat[3][2], g_viewProjMat[3][3]).xyzw;
                    r1.xyzw = asuint((fxo_shader_fxo_precise_2869)).xyzw;
                    precise float4 fxo_shader_fxo_precise_3072 = asfloat(r1.zzzz) + (-float4(diffuseUVSpeedAlphaOffset.x, diffuseUVSpeedAlphaOffset.y, diffuseUVSpeedAlphaOffset.z, diffuseUVSpeedAlphaOffset.w).wwww);
                    o0.z = (fxo_shader_fxo_precise_3072).z;
                    precise float4 fxo_shader_fxo_precise_3296 = (-asfloat(r3.xyzx)) + float4(g_cameraPos.x, g_cameraPos.y, g_cameraPos.z, g_cameraPos.w).xyzx;
                    r2.xyz = asuint((fxo_shader_fxo_precise_3296)).xyz;
                    r1.z = asuint((dot(asfloat(r2.xyzx).xyz, asfloat(r2.xyzx).xyz).xxxx)).z;
                    r1.z = asuint((rsqrt(asfloat(r1.zzzz)))).z;
                    precise float4 fxo_shader_fxo_precise_3601 = asfloat(r1.zzzz) * asfloat(r2.xyzx);
                    r2.xyz = asuint((fxo_shader_fxo_precise_3601)).xyz;
                    r1.z = asuint((dot(asfloat(r2.yzxy).xyz, asfloat(r0.yzwy).xyz).xxxx)).z;
                    precise float4 fxo_shader_fxo_precise_3800 = (-abs(asfloat(r1.zzzz))) + (1.0f).xxxx;
                    r1.z = asuint((fxo_shader_fxo_precise_3800)).z;
                    r1.z = asuint((log2(asfloat(r1.zzzz)))).z;
                    precise float4 fxo_shader_fxo_precise_3968 = asfloat(r1.zzzz) * float4(alphaFadeAmountFresnel.x, alphaFadeAmountFresnel.y, alphaFadeAmountFresnel.z, alphaFadeAmountFresnel.w).zzzz;
                    r1.z = asuint((fxo_shader_fxo_precise_3968)).z;
                    r1.z = asuint((exp2(asfloat(r1.zzzz)))).z;
                    precise float4 fxo_shader_fxo_precise_4232 = (-v2.xyzx) + float4(FreshnelColor.x, FreshnelColor.y, FreshnelColor.z, FreshnelColor.w).xyzx;
                    r2.xyz = asuint((fxo_shader_fxo_precise_4232)).xyz;
                    precise float4 fxo_shader_fxo_precise_4411 = mad((-v2.wwww), float4(alphaFadeAmountFresnel.x, alphaFadeAmountFresnel.y, alphaFadeAmountFresnel.z, alphaFadeAmountFresnel.w).wwww, (-v2.wwww));
                    r2.w = asuint((fxo_shader_fxo_precise_4411)).w;
                    precise float4 fxo_shader_fxo_precise_4638 = mad(asfloat(r1.zzzz), asfloat(r2.xyzw), v2.xyzw);
                    r2.xyzw = asuint((fxo_shader_fxo_precise_4638)).xyzw;
                    precise float4 fxo_shader_fxo_precise_4775 = mad(float4(g_time.x, g_time.y, g_time.z, g_time.w).xxxx, float4(distortion_UV_Speed_Amount.x, distortion_UV_Speed_Amount.y, distortion_UV_Speed_Amount.z, distortion_UV_Speed_Amount.w).xyxx, v3.xyxx);
                    o2.xy = (fxo_shader_fxo_precise_4775).xy;
                    precise float4 fxo_shader_fxo_precise_5050 = mad(float4(g_time.x, g_time.y, g_time.z, g_time.w).xxxx, float4(diffuseUVSpeedAlphaOffset.x, diffuseUVSpeedAlphaOffset.y, diffuseUVSpeedAlphaOffset.z, diffuseUVSpeedAlphaOffset.w).xyxx, v3.xyxx);
                    r4.xy = asuint((fxo_shader_fxo_precise_5050)).xy;
                    precise float4 fxo_shader_fxo_precise_5329 = (-asfloat(r2.wwww)) + float4(diffuseUVSpeedAlphaOffset.x, diffuseUVSpeedAlphaOffset.y, diffuseUVSpeedAlphaOffset.z, diffuseUVSpeedAlphaOffset.w).zzzz;
                    r1.z = asuint((fxo_shader_fxo_precise_5329)).z;
                    precise float4 fxo_shader_fxo_precise_5561 = abs(asfloat(r1.zzzz)) * float4(distortion_UV_Speed_Amount.x, distortion_UV_Speed_Amount.y, distortion_UV_Speed_Amount.z, distortion_UV_Speed_Amount.w).zzzw;
                    r4.zw = asuint((fxo_shader_fxo_precise_5561)).zw;
                    precise float4 fxo_shader_fxo_precise_5801 = mad(asfloat(r4.zwzz), float4(0.5f, 0.5f, 0.0f, 0.0f), asfloat(r4.xyxx));
                    o1.xy = (fxo_shader_fxo_precise_5801).xy;
                    o1.zw = ((-asfloat(r4.zzzw))).zw;
                    precise float4 fxo_shader_fxo_precise_5987 = float4(g_HDRParams.x, g_HDRParams.y, g_HDRParams.z, g_HDRParams.w).yyyy * float4(g_sunLight.m_color.x, g_sunLight.m_color.y, g_sunLight.m_color.z, g_sunLight.m_color.w).xyzx;
                    r4.xyz = asuint((fxo_shader_fxo_precise_5987)).xyz;
                    r0.x = asuint(((1.0f).xxxx)).x;
                    r5.x = asuint((dot(float4(g_sh9[0].x, g_sh9[0].y, g_sh9[0].z, g_sh9[0].w).xyzw.xyzw, asfloat(r0.xyzw).xyzw).xxxx)).x;
                    r5.y = asuint((dot(float4(g_sh9[1].x, g_sh9[1].y, g_sh9[1].z, g_sh9[1].w).xyzw.xyzw, asfloat(r0.xyzw).xyzw).xxxx)).y;
                    r5.z = asuint((dot(float4(g_sh9[2].x, g_sh9[2].y, g_sh9[2].z, g_sh9[2].w).xyzw.xyzw, asfloat(r0.xyzw).xyzw).xxxx)).z;
                    r0.xyz = asuint((max(asfloat(r5.xyzx), float4(1e-04f, 1e-04f, 1e-04f, 0.0f)))).xyz;
                }
            }
        }
    }
    else {
        if (fxo_selection2 == true) {
            if (fxo_selection1 == true) {
                if (fxo_selection0 == true) {
                    uint4 r5 = 0u;

                    v0.xyzw = input.position0;
                    v1.x = asfloat(input.normal0);
                    v2.xyzw = input.color0;
                    v3.xy = input.texcoord0;

                    r0.x = asuint((dot(float4(g_world[0][0], g_world[0][1], g_world[0][2], g_world[0][3]).xyzx.xyz, float4(g_world[0][0], g_world[0][1], g_world[0][2], g_world[0][3]).xyzx.xyz).xxxx)).x;
                    r0.x = asuint((sqrt(asfloat(r0.xxxx)))).x;
                    r1.x = asuint((dot(float4(g_world[1][0], g_world[1][1], g_world[1][2], g_world[1][3]).xyzx.xyz, float4(g_world[1][0], g_world[1][1], g_world[1][2], g_world[1][3]).xyzx.xyz).xxxx)).x;
                    r1.x = asuint((sqrt(asfloat(r1.xxxx)))).x;
                    r1.z = asuint((dot(float4(g_world[2][0], g_world[2][1], g_world[2][2], g_world[2][3]).xyzx.xyz, float4(g_world[2][0], g_world[2][1], g_world[2][2], g_world[2][3]).xyzx.xyz).xxxx)).z;
                    r0.z = asuint((sqrt(asfloat(r1.zzzz)))).z;
                    r2.xz = asuint((v0.xxzx)).xz;
                    r2.yw = asuint((float4(0.0f, 1.0f, 0.0f, 1.0f))).yw;
                    r0.yw = asuint((float4(g_world[3][0], g_world[3][1], g_world[3][2], g_world[3][3]).xxxz)).yw;
                    r3.x = asuint((dot(asfloat(r2.xyxx).xy, asfloat(r0.xyxx).xy).xxxx)).x;
                    r3.z = asuint((dot(asfloat(r2.zwzz).xy, asfloat(r0.zwzz).xy).xxxx)).z;
                    r0.yw = asuint((max(asfloat(r3.xxxz), float4(g_atlasDescHM.bound.x, g_atlasDescHM.bound.y, g_atlasDescHM.bound.z, g_atlasDescHM.bound.w).xxxy))).yw;
                    r0.yw = asuint((min(asfloat(r0.yyyw), float4(g_atlasDescHM.bound.x, g_atlasDescHM.bound.y, g_atlasDescHM.bound.z, g_atlasDescHM.bound.w).zzzw))).yw;
                    precise float4 fxo_shader_fxo_precise_1343 = asfloat(r0.yyyw) + (-float4(g_atlasDescHM.bound.x, g_atlasDescHM.bound.y, g_atlasDescHM.bound.z, g_atlasDescHM.bound.w).xxxy);
                    r0.yw = asuint((fxo_shader_fxo_precise_1343)).yw;
                    precise float4 fxo_shader_fxo_precise_1553 = asfloat(r0.yyyw) * float4(g_atlasDescHM.grid.x, g_atlasDescHM.grid.y, g_atlasDescHM.grid.z, g_atlasDescHM.grid.w).xxxy;
                    r1.zw = asuint((fxo_shader_fxo_precise_1553)).zw;
                    r1.zw = asuint((floor(asfloat(r1.zzzw)))).zw;
                    precise float4 fxo_shader_fxo_precise_1806 = float4(1.0f, 1.0f, 1.0f, 1.0f) / float4(g_atlasDescHM.grid.x, g_atlasDescHM.grid.y, g_atlasDescHM.grid.z, g_atlasDescHM.grid.w).zwzz;
                    r2.xy = asuint((fxo_shader_fxo_precise_1806)).xy;
                    precise float4 fxo_shader_fxo_precise_2019 = asfloat(r2.xyxx) + float4(-1.0f, -1.0f, 0.0f, 0.0f);
                    r2.xy = asuint((fxo_shader_fxo_precise_2019)).xy;
                    r1.zw = asuint((max(asfloat(r1.zzzw), float4(0.0f, 0.0f, 0.0f, 0.0f)))).zw;
                    r1.zw = asuint((min(asfloat(r2.xxxy), asfloat(r1.zzzw)))).zw;
                    precise float4 fxo_shader_fxo_precise_2297 = mad(asfloat(r0.yyyw), float4(g_atlasDescHM.grid.x, g_atlasDescHM.grid.y, g_atlasDescHM.grid.z, g_atlasDescHM.grid.w).xxxy, (-asfloat(r1.zzzw)));
                    r0.yw = asuint((fxo_shader_fxo_precise_2297)).yw;
                    precise float4 fxo_shader_fxo_precise_2525 = asfloat(r1.zzzw) + float4(0.0f, 0.0f, 0.5f, 0.5f);
                    r1.zw = asuint((fxo_shader_fxo_precise_2525)).zw;
                    precise float4 fxo_shader_fxo_precise_2659 = asfloat(r1.zzzw) * float4(g_atlasDescHM.grid.x, g_atlasDescHM.grid.y, g_atlasDescHM.grid.z, g_atlasDescHM.grid.w).zzzw;
                    r1.zw = asuint((fxo_shader_fxo_precise_2659)).zw;
                    r2.xyzw = asuint((tex2Dlod(atlasIndirectHMSampler, float4(asfloat(r1.zwzz).xy, 0.0f, (0.0f).xxxx.x)).xyzw)).xyzw;
                    precise float4 fxo_shader_fxo_precise_2980 = asfloat(r2.xxxx) * float4(g_atlasDescHM.grid.x, g_atlasDescHM.grid.y, g_atlasDescHM.grid.z, g_atlasDescHM.grid.w).zzzz;
                    r1.z = asuint((fxo_shader_fxo_precise_2980)).z;
                    r4.y = asuint((floor(asfloat(r1.zzzz)))).y;
                    precise float4 fxo_shader_fxo_precise_3229 = asfloat(r4.yyyy) / float4(g_atlasDescHM.grid.x, g_atlasDescHM.grid.y, g_atlasDescHM.grid.z, g_atlasDescHM.grid.w).zzzz;
                    r1.z = asuint((fxo_shader_fxo_precise_3229)).z;
                    precise float4 fxo_shader_fxo_precise_3430 = (-asfloat(r1.zzzz)) + asfloat(r2.xxxx);
                    r1.z = asuint((fxo_shader_fxo_precise_3430)).z;
                    r4.x = asuint((floor(asfloat(r1.zzzz)))).x;
                    precise float4 fxo_shader_fxo_precise_3599 = mad(asfloat(r4.xxxy), float4(g_atlasDescHM.tex.x, g_atlasDescHM.tex.y, g_atlasDescHM.tex.z, g_atlasDescHM.tex.w).zzzz, float4(g_atlasDescHM.tex.x, g_atlasDescHM.tex.y, g_atlasDescHM.tex.z, g_atlasDescHM.tex.w).wwww);
                    r1.zw = asuint((fxo_shader_fxo_precise_3599)).zw;
                    precise float4 fxo_shader_fxo_precise_3899 = asfloat(r1.zzzw) + float4(0.0f, 0.0f, 0.5f, 0.5f);
                    r1.zw = asuint((fxo_shader_fxo_precise_3899)).zw;
                    precise float4 fxo_shader_fxo_precise_4033 = asfloat(r1.zzzw) * float4(g_atlasDescHM.tex.x, g_atlasDescHM.tex.y, g_atlasDescHM.tex.z, g_atlasDescHM.tex.w).xxxy;
                    r1.zw = asuint((fxo_shader_fxo_precise_4033)).zw;
                    precise float4 fxo_shader_fxo_precise_4232 = asfloat(r4.xyxx) + float4(1.0f, 1.0f, 0.0f, 0.0f);
                    r2.xy = asuint((fxo_shader_fxo_precise_4232)).xy;
                    precise float4 fxo_shader_fxo_precise_4366 = mad(asfloat(r2.xyxx), float4(g_atlasDescHM.tex.x, g_atlasDescHM.tex.y, g_atlasDescHM.tex.z, g_atlasDescHM.tex.w).zzzz, (-float4(g_atlasDescHM.tex.x, g_atlasDescHM.tex.y, g_atlasDescHM.tex.z, g_atlasDescHM.tex.w).wwww));
                    r2.xy = asuint((fxo_shader_fxo_precise_4366)).xy;
                    precise float4 fxo_shader_fxo_precise_4669 = asfloat(r2.xyxx) + float4(-0.5f, -0.5f, 0.0f, 0.0f);
                    r2.xy = asuint((fxo_shader_fxo_precise_4669)).xy;
                    precise float4 fxo_shader_fxo_precise_4803 = mad(asfloat(r2.xyxx), float4(g_atlasDescHM.tex.x, g_atlasDescHM.tex.y, g_atlasDescHM.tex.z, g_atlasDescHM.tex.w).xyxx, (-asfloat(r1.zwzz)));
                    r2.xy = asuint((fxo_shader_fxo_precise_4803)).xy;
                    precise float4 fxo_shader_fxo_precise_5027 = mad(asfloat(r0.yyyw), asfloat(r2.xxxy), asfloat(r1.zzzw));
                    r0.yw = asuint((fxo_shader_fxo_precise_5027)).yw;
                    r2.xyzw = asuint((tex2Dlod(atlasTilesHMSampler, float4(asfloat(r0.ywyy).xy, 0.0f, (0.0f).xxxx.x)).xyzw)).xyzw;
                    precise float4 fxo_shader_fxo_precise_5284 = float4(g_world[3][0], g_world[3][1], g_world[3][2], g_world[3][3]).yyyy + float4(g_snapMinHeight, g_snapMaxHeight, 0.0f, 0.0f).xxxy;
                    r0.yw = asuint((fxo_shader_fxo_precise_5284)).yw;
                    r0.y = asuint((max(asfloat(r0.yyyy), asfloat(r2.xxxx)))).y;
                    r1.y = asuint((min(asfloat(r0.wwww), asfloat(r0.yyyy)))).y;
                    r2.x = asuint((v0.yyyy)).x;
                    r2.y = asuint(((1.0f).xxxx)).y;
                    r3.y = asuint((dot(asfloat(r2.xyxx).xy, asfloat(r1.xyxx).xy).xxxx)).y;
                    r1.y = (asuint(v1.xxxx) >> ((8u).xxxx & 31u)).y;
                    r1.z = (asuint(v1.xxxx) >> ((16u).xxxx & 31u)).z;
                    r0.yw = (r1.yyyz & uint4(0u, 255u, 0u, 255u)).yw;
                    r2.yz = asuint((float4(r0.yywy))).yz;
                    r0.y = (asuint(v1.xxxx) & (255u).xxxx).y;
                    r2.x = asuint((float4(r0.yyyy))).x;
                    precise float4 fxo_shader_fxo_precise_6060 = mad(asfloat(r2.xxyz), float4(0.0f, 0.007874016f, 0.007874016f, 0.007874016f), float4(0.0f, -1.0f, -1.0f, -1.0f));
                    r1.yzw = asuint((fxo_shader_fxo_precise_6060)).yzw;
                    precise float4 fxo_shader_fxo_precise_6232 = asfloat(r1.xxxx) * asfloat(r1.zzzz);
                    r2.y = asuint((fxo_shader_fxo_precise_6232)).y;
                    precise float4 fxo_shader_fxo_precise_6350 = asfloat(r0.zzzx) * asfloat(r1.wwwy);
                    r2.zw = asuint((fxo_shader_fxo_precise_6350)).zw;
                    r0.x = asuint((dot(asfloat(r2.yzwy).xyz, asfloat(r2.yzwy).xyz).xxxx)).x;
                    r0.x = asuint((rsqrt(asfloat(r0.xxxx)))).x;
                    precise float4 fxo_shader_fxo_precise_6595 = asfloat(r0.xxxx) * asfloat(r2.yyzw);
                    r0.yzw = asuint((fxo_shader_fxo_precise_6595)).yzw;
                    precise float4 fxo_shader_fxo_precise_6717 = asfloat(r3.yyyy) * float4(g_viewProjMat[1][0], g_viewProjMat[1][1], g_viewProjMat[1][2], g_viewProjMat[1][3]).xyzw;
                    r1.xyzw = asuint((fxo_shader_fxo_precise_6717)).xyzw;
                    precise float4 fxo_shader_fxo_precise_6920 = mad(asfloat(r3.xxxx), float4(g_viewProjMat[0][0], g_viewProjMat[0][1], g_viewProjMat[0][2], g_viewProjMat[0][3]).xyzw, asfloat(r1.xyzw));
                    r1.xyzw = asuint((fxo_shader_fxo_precise_6920)).xyzw;
                    precise float4 fxo_shader_fxo_precise_7145 = mad(asfloat(r3.zzzz), float4(g_viewProjMat[2][0], g_viewProjMat[2][1], g_viewProjMat[2][2], g_viewProjMat[2][3]).xyzw, asfloat(r1.xyzw));
                    r1.xyzw = asuint((fxo_shader_fxo_precise_7145)).xyzw;
                    precise float4 fxo_shader_fxo_precise_7370 = asfloat(r1.xyzw) + float4(g_viewProjMat[3][0], g_viewProjMat[3][1], g_viewProjMat[3][2], g_viewProjMat[3][3]).xyzw;
                    r1.xyzw = asuint((fxo_shader_fxo_precise_7370)).xyzw;
                    precise float4 fxo_shader_fxo_precise_7573 = asfloat(r1.zzzz) + (-float4(diffuseUVSpeedAlphaOffset.x, diffuseUVSpeedAlphaOffset.y, diffuseUVSpeedAlphaOffset.z, diffuseUVSpeedAlphaOffset.w).wwww);
                    o0.z = (fxo_shader_fxo_precise_7573).z;
                    precise float4 fxo_shader_fxo_precise_7797 = (-asfloat(r3.xyzx)) + float4(g_cameraPos.x, g_cameraPos.y, g_cameraPos.z, g_cameraPos.w).xyzx;
                    r2.xyz = asuint((fxo_shader_fxo_precise_7797)).xyz;
                    r1.z = asuint((dot(asfloat(r2.xyzx).xyz, asfloat(r2.xyzx).xyz).xxxx)).z;
                    r1.z = asuint((rsqrt(asfloat(r1.zzzz)))).z;
                    precise float4 fxo_shader_fxo_precise_8102 = asfloat(r1.zzzz) * asfloat(r2.xyzx);
                    r2.xyz = asuint((fxo_shader_fxo_precise_8102)).xyz;
                    r1.z = asuint((dot(asfloat(r2.yzxy).xyz, asfloat(r0.yzwy).xyz).xxxx)).z;
                    precise float4 fxo_shader_fxo_precise_8301 = (-abs(asfloat(r1.zzzz))) + (1.0f).xxxx;
                    r1.z = asuint((fxo_shader_fxo_precise_8301)).z;
                    r1.z = asuint((log2(asfloat(r1.zzzz)))).z;
                    precise float4 fxo_shader_fxo_precise_8469 = asfloat(r1.zzzz) * float4(alphaFadeAmountFresnel.x, alphaFadeAmountFresnel.y, alphaFadeAmountFresnel.z, alphaFadeAmountFresnel.w).zzzz;
                    r1.z = asuint((fxo_shader_fxo_precise_8469)).z;
                    r1.z = asuint((exp2(asfloat(r1.zzzz)))).z;
                    precise float4 fxo_shader_fxo_precise_8733 = (-v2.xyzx) + float4(FreshnelColor.x, FreshnelColor.y, FreshnelColor.z, FreshnelColor.w).xyzx;
                    r2.xyz = asuint((fxo_shader_fxo_precise_8733)).xyz;
                    precise float4 fxo_shader_fxo_precise_8912 = mad((-v2.wwww), float4(alphaFadeAmountFresnel.x, alphaFadeAmountFresnel.y, alphaFadeAmountFresnel.z, alphaFadeAmountFresnel.w).wwww, (-v2.wwww));
                    r2.w = asuint((fxo_shader_fxo_precise_8912)).w;
                    precise float4 fxo_shader_fxo_precise_9139 = mad(asfloat(r1.zzzz), asfloat(r2.xyzw), v2.xyzw);
                    r2.xyzw = asuint((fxo_shader_fxo_precise_9139)).xyzw;
                    precise float4 fxo_shader_fxo_precise_9276 = v3.xyxx + float4(distortion_UV_Speed_Amount.x, distortion_UV_Speed_Amount.y, distortion_UV_Speed_Amount.z, distortion_UV_Speed_Amount.w).xyxx;
                    o2.xy = (fxo_shader_fxo_precise_9276).xy;
                    precise float4 fxo_shader_fxo_precise_9494 = v3.xyxx + float4(diffuseUVSpeedAlphaOffset.x, diffuseUVSpeedAlphaOffset.y, diffuseUVSpeedAlphaOffset.z, diffuseUVSpeedAlphaOffset.w).xyxx;
                    r4.xy = asuint((fxo_shader_fxo_precise_9494)).xy;
                    precise float4 fxo_shader_fxo_precise_9716 = (-asfloat(r2.wwww)) + float4(diffuseUVSpeedAlphaOffset.x, diffuseUVSpeedAlphaOffset.y, diffuseUVSpeedAlphaOffset.z, diffuseUVSpeedAlphaOffset.w).zzzz;
                    r1.z = asuint((fxo_shader_fxo_precise_9716)).z;
                    precise float4 fxo_shader_fxo_precise_9948 = abs(asfloat(r1.zzzz)) * float4(distortion_UV_Speed_Amount.x, distortion_UV_Speed_Amount.y, distortion_UV_Speed_Amount.z, distortion_UV_Speed_Amount.w).zzzw;
                    r4.zw = asuint((fxo_shader_fxo_precise_9948)).zw;
                    precise float4 fxo_shader_fxo_precise_10188 = mad(asfloat(r4.zwzz), float4(0.5f, 0.5f, 0.0f, 0.0f), asfloat(r4.xyxx));
                    o1.xy = (fxo_shader_fxo_precise_10188).xy;
                    o1.zw = ((-asfloat(r4.zzzw))).zw;
                    precise float4 fxo_shader_fxo_precise_10376 = float4(g_HDRParams.x, g_HDRParams.y, g_HDRParams.z, g_HDRParams.w).yyyy * float4(g_sunLight.m_color.x, g_sunLight.m_color.y, g_sunLight.m_color.z, g_sunLight.m_color.w).xyzx;
                    r4.xyz = asuint((fxo_shader_fxo_precise_10376)).xyz;
                    r0.x = asuint(((1.0f).xxxx)).x;
                    r5.x = asuint((dot(float4(g_sh9[0].x, g_sh9[0].y, g_sh9[0].z, g_sh9[0].w).xyzw.xyzw, asfloat(r0.xyzw).xyzw).xxxx)).x;
                    r5.y = asuint((dot(float4(g_sh9[1].x, g_sh9[1].y, g_sh9[1].z, g_sh9[1].w).xyzw.xyzw, asfloat(r0.xyzw).xyzw).xxxx)).y;
                    r5.z = asuint((dot(float4(g_sh9[2].x, g_sh9[2].y, g_sh9[2].z, g_sh9[2].w).xyzw.xyzw, asfloat(r0.xyzw).xyzw).xxxx)).z;
                    r0.xyz = asuint((max(asfloat(r5.xyzx), float4(1e-04f, 1e-04f, 1e-04f, 0.0f)))).xyz;
                }
            }
        }
        else {
            if (fxo_selection1 == true) {
                if (fxo_selection0 == true) {
                    uint4 r5 = 0u;

                    v0.xyzw = input.position0;
                    v1.x = asfloat(input.normal0);
                    v2.xyzw = input.color0;
                    v3.xy = input.texcoord0;

                    r0.x = asuint((dot(float4(g_world[0][0], g_world[0][1], g_world[0][2], g_world[0][3]).xyzx.xyz, float4(g_world[0][0], g_world[0][1], g_world[0][2], g_world[0][3]).xyzx.xyz).xxxx)).x;
                    r0.x = asuint((sqrt(asfloat(r0.xxxx)))).x;
                    r1.x = asuint((dot(float4(g_world[1][0], g_world[1][1], g_world[1][2], g_world[1][3]).xyzx.xyz, float4(g_world[1][0], g_world[1][1], g_world[1][2], g_world[1][3]).xyzx.xyz).xxxx)).x;
                    r0.z = asuint((sqrt(asfloat(r1.xxxx)))).z;
                    r1.x = asuint((dot(float4(g_world[2][0], g_world[2][1], g_world[2][2], g_world[2][3]).xyzx.xyz, float4(g_world[2][0], g_world[2][1], g_world[2][2], g_world[2][3]).xyzx.xyz).xxxx)).x;
                    r1.x = asuint((sqrt(asfloat(r1.xxxx)))).x;
                    r2.xz = asuint((v0.xxyx)).xz;
                    r2.yw = asuint((float4(0.0f, 1.0f, 0.0f, 1.0f))).yw;
                    r0.yw = asuint((float4(g_world[3][0], g_world[3][1], g_world[3][2], g_world[3][3]).xxxy)).yw;
                    r3.x = asuint((dot(asfloat(r2.xyxx).xy, asfloat(r0.xyxx).xy).xxxx)).x;
                    r3.y = asuint((dot(asfloat(r2.zwzz).xy, asfloat(r0.zwzz).xy).xxxx)).y;
                    r2.x = asuint((v0.zzzz)).x;
                    r2.y = asuint(((1.0f).xxxx)).y;
                    r1.y = asuint((float4(g_world[3][0], g_world[3][1], g_world[3][2], g_world[3][3]).zzzz)).y;
                    r3.z = asuint((dot(asfloat(r2.xyxx).xy, asfloat(r1.xyxx).xy).xxxx)).z;
                    r1.y = (asuint(v1.xxxx) >> ((8u).xxxx & 31u)).y;
                    r1.z = (asuint(v1.xxxx) >> ((16u).xxxx & 31u)).z;
                    r0.yw = (r1.yyyz & uint4(0u, 255u, 0u, 255u)).yw;
                    r2.yz = asuint((float4(r0.yywy))).yz;
                    r0.y = (asuint(v1.xxxx) & (255u).xxxx).y;
                    r2.x = asuint((float4(r0.yyyy))).x;
                    precise float4 fxo_shader_fxo_precise_1564 = mad(asfloat(r2.xxyz), float4(0.0f, 0.007874016f, 0.007874016f, 0.007874016f), float4(0.0f, -1.0f, -1.0f, -1.0f));
                    r1.yzw = asuint((fxo_shader_fxo_precise_1564)).yzw;
                    precise float4 fxo_shader_fxo_precise_1731 = asfloat(r0.zzzx) * asfloat(r1.zzzy);
                    r0.yw = asuint((fxo_shader_fxo_precise_1731)).yw;
                    precise float4 fxo_shader_fxo_precise_1851 = asfloat(r1.xxxx) * asfloat(r1.wwww);
                    r0.z = asuint((fxo_shader_fxo_precise_1851)).z;
                    r0.x = asuint((dot(asfloat(r0.yzwy).xyz, asfloat(r0.yzwy).xyz).xxxx)).x;
                    r0.x = asuint((rsqrt(asfloat(r0.xxxx)))).x;
                    precise float4 fxo_shader_fxo_precise_2094 = asfloat(r0.xxxx) * asfloat(r0.yyzw);
                    r0.yzw = asuint((fxo_shader_fxo_precise_2094)).yzw;
                    precise float4 fxo_shader_fxo_precise_2216 = asfloat(r3.yyyy) * float4(g_viewProjMat[1][0], g_viewProjMat[1][1], g_viewProjMat[1][2], g_viewProjMat[1][3]).xyzw;
                    r1.xyzw = asuint((fxo_shader_fxo_precise_2216)).xyzw;
                    precise float4 fxo_shader_fxo_precise_2419 = mad(asfloat(r3.xxxx), float4(g_viewProjMat[0][0], g_viewProjMat[0][1], g_viewProjMat[0][2], g_viewProjMat[0][3]).xyzw, asfloat(r1.xyzw));
                    r1.xyzw = asuint((fxo_shader_fxo_precise_2419)).xyzw;
                    precise float4 fxo_shader_fxo_precise_2644 = mad(asfloat(r3.zzzz), float4(g_viewProjMat[2][0], g_viewProjMat[2][1], g_viewProjMat[2][2], g_viewProjMat[2][3]).xyzw, asfloat(r1.xyzw));
                    r1.xyzw = asuint((fxo_shader_fxo_precise_2644)).xyzw;
                    precise float4 fxo_shader_fxo_precise_2869 = asfloat(r1.xyzw) + float4(g_viewProjMat[3][0], g_viewProjMat[3][1], g_viewProjMat[3][2], g_viewProjMat[3][3]).xyzw;
                    r1.xyzw = asuint((fxo_shader_fxo_precise_2869)).xyzw;
                    precise float4 fxo_shader_fxo_precise_3072 = asfloat(r1.zzzz) + (-float4(diffuseUVSpeedAlphaOffset.x, diffuseUVSpeedAlphaOffset.y, diffuseUVSpeedAlphaOffset.z, diffuseUVSpeedAlphaOffset.w).wwww);
                    o0.z = (fxo_shader_fxo_precise_3072).z;
                    precise float4 fxo_shader_fxo_precise_3296 = (-asfloat(r3.xyzx)) + float4(g_cameraPos.x, g_cameraPos.y, g_cameraPos.z, g_cameraPos.w).xyzx;
                    r2.xyz = asuint((fxo_shader_fxo_precise_3296)).xyz;
                    r1.z = asuint((dot(asfloat(r2.xyzx).xyz, asfloat(r2.xyzx).xyz).xxxx)).z;
                    r1.z = asuint((rsqrt(asfloat(r1.zzzz)))).z;
                    precise float4 fxo_shader_fxo_precise_3601 = asfloat(r1.zzzz) * asfloat(r2.xyzx);
                    r2.xyz = asuint((fxo_shader_fxo_precise_3601)).xyz;
                    r1.z = asuint((dot(asfloat(r2.yzxy).xyz, asfloat(r0.yzwy).xyz).xxxx)).z;
                    precise float4 fxo_shader_fxo_precise_3800 = (-abs(asfloat(r1.zzzz))) + (1.0f).xxxx;
                    r1.z = asuint((fxo_shader_fxo_precise_3800)).z;
                    r1.z = asuint((log2(asfloat(r1.zzzz)))).z;
                    precise float4 fxo_shader_fxo_precise_3968 = asfloat(r1.zzzz) * float4(alphaFadeAmountFresnel.x, alphaFadeAmountFresnel.y, alphaFadeAmountFresnel.z, alphaFadeAmountFresnel.w).zzzz;
                    r1.z = asuint((fxo_shader_fxo_precise_3968)).z;
                    r1.z = asuint((exp2(asfloat(r1.zzzz)))).z;
                    precise float4 fxo_shader_fxo_precise_4232 = (-v2.xyzx) + float4(FreshnelColor.x, FreshnelColor.y, FreshnelColor.z, FreshnelColor.w).xyzx;
                    r2.xyz = asuint((fxo_shader_fxo_precise_4232)).xyz;
                    precise float4 fxo_shader_fxo_precise_4411 = mad((-v2.wwww), float4(alphaFadeAmountFresnel.x, alphaFadeAmountFresnel.y, alphaFadeAmountFresnel.z, alphaFadeAmountFresnel.w).wwww, (-v2.wwww));
                    r2.w = asuint((fxo_shader_fxo_precise_4411)).w;
                    precise float4 fxo_shader_fxo_precise_4638 = mad(asfloat(r1.zzzz), asfloat(r2.xyzw), v2.xyzw);
                    r2.xyzw = asuint((fxo_shader_fxo_precise_4638)).xyzw;
                    precise float4 fxo_shader_fxo_precise_4775 = v3.xyxx + float4(distortion_UV_Speed_Amount.x, distortion_UV_Speed_Amount.y, distortion_UV_Speed_Amount.z, distortion_UV_Speed_Amount.w).xyxx;
                    o2.xy = (fxo_shader_fxo_precise_4775).xy;
                    precise float4 fxo_shader_fxo_precise_4993 = v3.xyxx + float4(diffuseUVSpeedAlphaOffset.x, diffuseUVSpeedAlphaOffset.y, diffuseUVSpeedAlphaOffset.z, diffuseUVSpeedAlphaOffset.w).xyxx;
                    r4.xy = asuint((fxo_shader_fxo_precise_4993)).xy;
                    precise float4 fxo_shader_fxo_precise_5215 = (-asfloat(r2.wwww)) + float4(diffuseUVSpeedAlphaOffset.x, diffuseUVSpeedAlphaOffset.y, diffuseUVSpeedAlphaOffset.z, diffuseUVSpeedAlphaOffset.w).zzzz;
                    r1.z = asuint((fxo_shader_fxo_precise_5215)).z;
                    precise float4 fxo_shader_fxo_precise_5447 = abs(asfloat(r1.zzzz)) * float4(distortion_UV_Speed_Amount.x, distortion_UV_Speed_Amount.y, distortion_UV_Speed_Amount.z, distortion_UV_Speed_Amount.w).zzzw;
                    r4.zw = asuint((fxo_shader_fxo_precise_5447)).zw;
                    precise float4 fxo_shader_fxo_precise_5687 = mad(asfloat(r4.zwzz), float4(0.5f, 0.5f, 0.0f, 0.0f), asfloat(r4.xyxx));
                    o1.xy = (fxo_shader_fxo_precise_5687).xy;
                    o1.zw = ((-asfloat(r4.zzzw))).zw;
                    precise float4 fxo_shader_fxo_precise_5873 = float4(g_HDRParams.x, g_HDRParams.y, g_HDRParams.z, g_HDRParams.w).yyyy * float4(g_sunLight.m_color.x, g_sunLight.m_color.y, g_sunLight.m_color.z, g_sunLight.m_color.w).xyzx;
                    r4.xyz = asuint((fxo_shader_fxo_precise_5873)).xyz;
                    r0.x = asuint(((1.0f).xxxx)).x;
                    r5.x = asuint((dot(float4(g_sh9[0].x, g_sh9[0].y, g_sh9[0].z, g_sh9[0].w).xyzw.xyzw, asfloat(r0.xyzw).xyzw).xxxx)).x;
                    r5.y = asuint((dot(float4(g_sh9[1].x, g_sh9[1].y, g_sh9[1].z, g_sh9[1].w).xyzw.xyzw, asfloat(r0.xyzw).xyzw).xxxx)).y;
                    r5.z = asuint((dot(float4(g_sh9[2].x, g_sh9[2].y, g_sh9[2].z, g_sh9[2].w).xyzw.xyzw, asfloat(r0.xyzw).xyzw).xxxx)).z;
                    r0.xyz = asuint((max(asfloat(r5.xyzx), float4(1e-04f, 1e-04f, 1e-04f, 0.0f)))).xyz;
                }
            }
        }
    }
    if (fxo_selection3 == true) {
        if (fxo_selection2 == true) {
            if (fxo_selection1 == true) {
                if (fxo_selection0 == true) {
                    precise float4 fxo_shader_fxo_precise_11238 = asfloat(r0.xyzx) * float4(lightMultipliers.x, lightMultipliers.y, lightMultipliers.z, lightMultipliers.w).zzzz;
                    r0.xyz = asuint((fxo_shader_fxo_precise_11238)).xyz;
                    precise float4 fxo_shader_fxo_precise_11437 = mad(float4(lightMultipliers.x, lightMultipliers.y, lightMultipliers.z, lightMultipliers.w).yyyy, asfloat(r4.xyzx), asfloat(r0.xyzx));
                    r0.xyz = asuint((fxo_shader_fxo_precise_11437)).xyz;
                    precise float4 fxo_shader_fxo_precise_11658 = asfloat(r0.xyzx) + float4(selfIllumLight.x, selfIllumLight.y, selfIllumLight.z, g_visibilityTunnelCompensation).xyzx;
                    r0.xyz = asuint((fxo_shader_fxo_precise_11658)).xyz;
                    precise float4 fxo_shader_fxo_precise_11863 = asfloat(r0.xyzx) * asfloat(r2.xyzx);
                    r2.xyz = asuint((fxo_shader_fxo_precise_11863)).xyz;
                    precise float4 fxo_shader_fxo_precise_11987 = asfloat(r2.xyzw) * float4(TintlColor.x, TintlColor.y, TintlColor.z, TintlColor.w).xyzw;
                    r0.xyzw = asuint((fxo_shader_fxo_precise_11987)).xyzw;
                    precise float4 fxo_shader_fxo_precise_12164 = asfloat(r0.xyzx) * float4(lightMultipliers.x, lightMultipliers.y, lightMultipliers.z, lightMultipliers.w).xxxx;
                    o3.xyz = (fxo_shader_fxo_precise_12164).xyz;
                    r0.x = asuint((asfloat((float4(0.0f, 0.0f, 0.0f, 0.0f) != float4(g_fogParams.m_colorEdgeFog.x, g_fogParams.m_colorEdgeFog.y, g_fogParams.m_colorEdgeFog.z, g_fogParams.m_colorEdgeFog.w).wwww) ? 0xffffffffu : 0u))).x;
                    precise float4 fxo_shader_fxo_precise_12575 = asfloat(r3.xzxz) + (-float4(g_fogParams.m_innerBB.x, g_fogParams.m_innerBB.y, g_fogParams.m_innerBB.z, g_fogParams.m_innerBB.w).xyzw);
                    r2.xyzw = asuint((fxo_shader_fxo_precise_12575)).xyzw;
                    precise float4 fxo_shader_fxo_precise_12799 = saturate(asfloat(r2.xyzw) * float4(g_fogParams.m_outerBB.x, g_fogParams.m_outerBB.y, g_fogParams.m_outerBB.z, g_fogParams.m_outerBB.w).xyzw);
                    r2.xyzw = asuint((fxo_shader_fxo_precise_12799)).xyzw;
                    r0.yz = asuint((max(asfloat(r2.yywy), asfloat(r2.xxzx)))).yz;
                    r0.y = asuint((max(asfloat(r0.zzzz), asfloat(r0.yyyy)))).y;
                    precise float4 fxo_shader_fxo_precise_13160 = mad((-asfloat(r3.yyyy)), (0.001f).xxxx, float4(g_fogParams.m_scatterStartEnabled.x, g_fogParams.m_scatterStartEnabled.y, g_fogParams.m_scatterStartEnabled.z, g_fogParams.m_scatterStartEnabled.w).zzzz);
                    r0.z = asuint((fxo_shader_fxo_precise_13160)).z;
                    precise float4 fxo_shader_fxo_precise_13443 = saturate(asfloat(r0.zzzz) * float4(g_fogParams.m_scatterStartEnabled.x, g_fogParams.m_scatterStartEnabled.y, g_fogParams.m_scatterStartEnabled.z, g_fogParams.m_scatterStartEnabled.w).wwww);
                    r0.z = asuint((fxo_shader_fxo_precise_13443)).z;
                    precise float4 fxo_shader_fxo_precise_13716 = asfloat(r0.zzzz) * asfloat(r0.yyyy);
                    r0.y = asuint((fxo_shader_fxo_precise_13716)).y;
                    r0.x = (r0.yyyy & r0.xxxx).x;
                    r0.y = asuint((max(float4(g_fogParams.m_scatterColorSunExp.x, g_fogParams.m_scatterColorSunExp.y, g_fogParams.m_scatterColorSunExp.z, g_fogParams.m_scatterColorSunExp.w).wwww, (1e-04f).xxxx))).y;
                    precise float4 fxo_shader_fxo_precise_14068 = asfloat(r3.xyzx) + (-float4(g_cameraPos.x, g_cameraPos.y, g_cameraPos.z, g_cameraPos.w).xyzx);
                    r2.xyz = asuint((fxo_shader_fxo_precise_14068)).xyz;
                    r0.z = asuint((dot(asfloat(r2.xyzx).xyz, asfloat(r2.xyzx).xyz).xxxx)).z;
                    r1.z = asuint((rsqrt(asfloat(r0.zzzz)))).z;
                    precise float4 fxo_shader_fxo_precise_14375 = asfloat(r1.zzzz) * asfloat(r2.xxyz);
                    r2.xzw = asuint((fxo_shader_fxo_precise_14375)).xzw;
                }
                else {

                    v0.xyzw = input.position0;
                    v1.x = asfloat(input.normal0);
                    v2.xyzw = input.color0;
                    v3.xy = input.texcoord0;

                    r0.x = asuint((dot(float4(g_world[0][0], g_world[0][1], g_world[0][2], g_world[0][3]).xyzx.xyz, float4(g_world[0][0], g_world[0][1], g_world[0][2], g_world[0][3]).xyzx.xyz).xxxx)).x;
                    r0.x = asuint((sqrt(asfloat(r0.xxxx)))).x;
                    r1.x = asuint((dot(float4(g_world[1][0], g_world[1][1], g_world[1][2], g_world[1][3]).xyzx.xyz, float4(g_world[1][0], g_world[1][1], g_world[1][2], g_world[1][3]).xyzx.xyz).xxxx)).x;
                    r1.x = asuint((sqrt(asfloat(r1.xxxx)))).x;
                    r1.z = asuint((dot(float4(g_world[2][0], g_world[2][1], g_world[2][2], g_world[2][3]).xyzx.xyz, float4(g_world[2][0], g_world[2][1], g_world[2][2], g_world[2][3]).xyzx.xyz).xxxx)).z;
                    r0.z = asuint((sqrt(asfloat(r1.zzzz)))).z;
                    r2.xz = asuint((v0.xxzx)).xz;
                    r2.yw = asuint((float4(0.0f, 1.0f, 0.0f, 1.0f))).yw;
                    r0.yw = asuint((float4(g_world[3][0], g_world[3][1], g_world[3][2], g_world[3][3]).xxxz)).yw;
                    r3.x = asuint((dot(asfloat(r2.xyxx).xy, asfloat(r0.xyxx).xy).xxxx)).x;
                    r3.z = asuint((dot(asfloat(r2.zwzz).xy, asfloat(r0.zwzz).xy).xxxx)).z;
                    r0.yw = asuint((max(asfloat(r3.xxxz), float4(g_atlasDescHM.bound.x, g_atlasDescHM.bound.y, g_atlasDescHM.bound.z, g_atlasDescHM.bound.w).xxxy))).yw;
                    r0.yw = asuint((min(asfloat(r0.yyyw), float4(g_atlasDescHM.bound.x, g_atlasDescHM.bound.y, g_atlasDescHM.bound.z, g_atlasDescHM.bound.w).zzzw))).yw;
                    precise float4 fxo_shader_fxo_precise_1343 = asfloat(r0.yyyw) + (-float4(g_atlasDescHM.bound.x, g_atlasDescHM.bound.y, g_atlasDescHM.bound.z, g_atlasDescHM.bound.w).xxxy);
                    r0.yw = asuint((fxo_shader_fxo_precise_1343)).yw;
                    precise float4 fxo_shader_fxo_precise_1553 = asfloat(r0.yyyw) * float4(g_atlasDescHM.grid.x, g_atlasDescHM.grid.y, g_atlasDescHM.grid.z, g_atlasDescHM.grid.w).xxxy;
                    r1.zw = asuint((fxo_shader_fxo_precise_1553)).zw;
                    r1.zw = asuint((floor(asfloat(r1.zzzw)))).zw;
                    precise float4 fxo_shader_fxo_precise_1806 = float4(1.0f, 1.0f, 1.0f, 1.0f) / float4(g_atlasDescHM.grid.x, g_atlasDescHM.grid.y, g_atlasDescHM.grid.z, g_atlasDescHM.grid.w).zwzz;
                    r2.xy = asuint((fxo_shader_fxo_precise_1806)).xy;
                    precise float4 fxo_shader_fxo_precise_2019 = asfloat(r2.xyxx) + float4(-1.0f, -1.0f, 0.0f, 0.0f);
                    r2.xy = asuint((fxo_shader_fxo_precise_2019)).xy;
                    r1.zw = asuint((max(asfloat(r1.zzzw), float4(0.0f, 0.0f, 0.0f, 0.0f)))).zw;
                    r1.zw = asuint((min(asfloat(r2.xxxy), asfloat(r1.zzzw)))).zw;
                    precise float4 fxo_shader_fxo_precise_2297 = mad(asfloat(r0.yyyw), float4(g_atlasDescHM.grid.x, g_atlasDescHM.grid.y, g_atlasDescHM.grid.z, g_atlasDescHM.grid.w).xxxy, (-asfloat(r1.zzzw)));
                    r0.yw = asuint((fxo_shader_fxo_precise_2297)).yw;
                    precise float4 fxo_shader_fxo_precise_2525 = asfloat(r1.zzzw) + float4(0.0f, 0.0f, 0.5f, 0.5f);
                    r1.zw = asuint((fxo_shader_fxo_precise_2525)).zw;
                    precise float4 fxo_shader_fxo_precise_2659 = asfloat(r1.zzzw) * float4(g_atlasDescHM.grid.x, g_atlasDescHM.grid.y, g_atlasDescHM.grid.z, g_atlasDescHM.grid.w).zzzw;
                    r1.zw = asuint((fxo_shader_fxo_precise_2659)).zw;
                    r2.xyzw = asuint((tex2Dlod(atlasIndirectHMSampler, float4(asfloat(r1.zwzz).xy, 0.0f, (0.0f).xxxx.x)).xyzw)).xyzw;
                    precise float4 fxo_shader_fxo_precise_2980 = asfloat(r2.xxxx) * float4(g_atlasDescHM.grid.x, g_atlasDescHM.grid.y, g_atlasDescHM.grid.z, g_atlasDescHM.grid.w).zzzz;
                    r1.z = asuint((fxo_shader_fxo_precise_2980)).z;
                    r4.y = asuint((floor(asfloat(r1.zzzz)))).y;
                    precise float4 fxo_shader_fxo_precise_3229 = asfloat(r4.yyyy) / float4(g_atlasDescHM.grid.x, g_atlasDescHM.grid.y, g_atlasDescHM.grid.z, g_atlasDescHM.grid.w).zzzz;
                    r1.z = asuint((fxo_shader_fxo_precise_3229)).z;
                    precise float4 fxo_shader_fxo_precise_3430 = (-asfloat(r1.zzzz)) + asfloat(r2.xxxx);
                    r1.z = asuint((fxo_shader_fxo_precise_3430)).z;
                    r4.x = asuint((floor(asfloat(r1.zzzz)))).x;
                    precise float4 fxo_shader_fxo_precise_3599 = mad(asfloat(r4.xxxy), float4(g_atlasDescHM.tex.x, g_atlasDescHM.tex.y, g_atlasDescHM.tex.z, g_atlasDescHM.tex.w).zzzz, float4(g_atlasDescHM.tex.x, g_atlasDescHM.tex.y, g_atlasDescHM.tex.z, g_atlasDescHM.tex.w).wwww);
                    r1.zw = asuint((fxo_shader_fxo_precise_3599)).zw;
                    precise float4 fxo_shader_fxo_precise_3899 = asfloat(r1.zzzw) + float4(0.0f, 0.0f, 0.5f, 0.5f);
                    r1.zw = asuint((fxo_shader_fxo_precise_3899)).zw;
                    precise float4 fxo_shader_fxo_precise_4033 = asfloat(r1.zzzw) * float4(g_atlasDescHM.tex.x, g_atlasDescHM.tex.y, g_atlasDescHM.tex.z, g_atlasDescHM.tex.w).xxxy;
                    r1.zw = asuint((fxo_shader_fxo_precise_4033)).zw;
                    precise float4 fxo_shader_fxo_precise_4232 = asfloat(r4.xyxx) + float4(1.0f, 1.0f, 0.0f, 0.0f);
                    r2.xy = asuint((fxo_shader_fxo_precise_4232)).xy;
                    precise float4 fxo_shader_fxo_precise_4366 = mad(asfloat(r2.xyxx), float4(g_atlasDescHM.tex.x, g_atlasDescHM.tex.y, g_atlasDescHM.tex.z, g_atlasDescHM.tex.w).zzzz, (-float4(g_atlasDescHM.tex.x, g_atlasDescHM.tex.y, g_atlasDescHM.tex.z, g_atlasDescHM.tex.w).wwww));
                    r2.xy = asuint((fxo_shader_fxo_precise_4366)).xy;
                    precise float4 fxo_shader_fxo_precise_4669 = asfloat(r2.xyxx) + float4(-0.5f, -0.5f, 0.0f, 0.0f);
                    r2.xy = asuint((fxo_shader_fxo_precise_4669)).xy;
                    precise float4 fxo_shader_fxo_precise_4803 = mad(asfloat(r2.xyxx), float4(g_atlasDescHM.tex.x, g_atlasDescHM.tex.y, g_atlasDescHM.tex.z, g_atlasDescHM.tex.w).xyxx, (-asfloat(r1.zwzz)));
                    r2.xy = asuint((fxo_shader_fxo_precise_4803)).xy;
                    precise float4 fxo_shader_fxo_precise_5027 = mad(asfloat(r0.yyyw), asfloat(r2.xxxy), asfloat(r1.zzzw));
                    r0.yw = asuint((fxo_shader_fxo_precise_5027)).yw;
                    r2.xyzw = asuint((tex2Dlod(atlasTilesHMSampler, float4(asfloat(r0.ywyy).xy, 0.0f, (0.0f).xxxx.x)).xyzw)).xyzw;
                    precise float4 fxo_shader_fxo_precise_5284 = float4(g_world[3][0], g_world[3][1], g_world[3][2], g_world[3][3]).yyyy + float4(g_snapMinHeight, g_snapMaxHeight, 0.0f, 0.0f).xxxy;
                    r0.yw = asuint((fxo_shader_fxo_precise_5284)).yw;
                    r0.y = asuint((max(asfloat(r0.yyyy), asfloat(r2.xxxx)))).y;
                    r1.y = asuint((min(asfloat(r0.wwww), asfloat(r0.yyyy)))).y;
                    r2.x = asuint((v0.yyyy)).x;
                    r2.y = asuint(((1.0f).xxxx)).y;
                    r3.y = asuint((dot(asfloat(r2.xyxx).xy, asfloat(r1.xyxx).xy).xxxx)).y;
                    r1.y = (asuint(v1.xxxx) >> ((8u).xxxx & 31u)).y;
                    r1.z = (asuint(v1.xxxx) >> ((16u).xxxx & 31u)).z;
                    r0.yw = (r1.yyyz & uint4(0u, 255u, 0u, 255u)).yw;
                    r2.yz = asuint((float4(r0.yywy))).yz;
                    r0.y = (asuint(v1.xxxx) & (255u).xxxx).y;
                    r2.x = asuint((float4(r0.yyyy))).x;
                    precise float4 fxo_shader_fxo_precise_6060 = mad(asfloat(r2.xxyz), float4(0.0f, 0.007874016f, 0.007874016f, 0.007874016f), float4(0.0f, -1.0f, -1.0f, -1.0f));
                    r1.yzw = asuint((fxo_shader_fxo_precise_6060)).yzw;
                    precise float4 fxo_shader_fxo_precise_6232 = asfloat(r1.xxxx) * asfloat(r1.zzzz);
                    r2.y = asuint((fxo_shader_fxo_precise_6232)).y;
                    precise float4 fxo_shader_fxo_precise_6350 = asfloat(r0.zzzx) * asfloat(r1.wwwy);
                    r2.zw = asuint((fxo_shader_fxo_precise_6350)).zw;
                    r0.x = asuint((dot(asfloat(r2.yzwy).xyz, asfloat(r2.yzwy).xyz).xxxx)).x;
                    r0.x = asuint((rsqrt(asfloat(r0.xxxx)))).x;
                    precise float4 fxo_shader_fxo_precise_6595 = asfloat(r0.xxxx) * asfloat(r2.yyzw);
                    r0.yzw = asuint((fxo_shader_fxo_precise_6595)).yzw;
                    precise float4 fxo_shader_fxo_precise_6717 = asfloat(r3.yyyy) * float4(g_viewProjMat[1][0], g_viewProjMat[1][1], g_viewProjMat[1][2], g_viewProjMat[1][3]).xyzw;
                    r1.xyzw = asuint((fxo_shader_fxo_precise_6717)).xyzw;
                    precise float4 fxo_shader_fxo_precise_6920 = mad(asfloat(r3.xxxx), float4(g_viewProjMat[0][0], g_viewProjMat[0][1], g_viewProjMat[0][2], g_viewProjMat[0][3]).xyzw, asfloat(r1.xyzw));
                    r1.xyzw = asuint((fxo_shader_fxo_precise_6920)).xyzw;
                    precise float4 fxo_shader_fxo_precise_7145 = mad(asfloat(r3.zzzz), float4(g_viewProjMat[2][0], g_viewProjMat[2][1], g_viewProjMat[2][2], g_viewProjMat[2][3]).xyzw, asfloat(r1.xyzw));
                    r1.xyzw = asuint((fxo_shader_fxo_precise_7145)).xyzw;
                    precise float4 fxo_shader_fxo_precise_7370 = asfloat(r1.xyzw) + float4(g_viewProjMat[3][0], g_viewProjMat[3][1], g_viewProjMat[3][2], g_viewProjMat[3][3]).xyzw;
                    r1.xyzw = asuint((fxo_shader_fxo_precise_7370)).xyzw;
                    precise float4 fxo_shader_fxo_precise_7573 = asfloat(r1.zzzz) + (-float4(diffuseUVSpeedAlphaOffset.x, diffuseUVSpeedAlphaOffset.y, diffuseUVSpeedAlphaOffset.z, diffuseUVSpeedAlphaOffset.w).wwww);
                    o0.z = (fxo_shader_fxo_precise_7573).z;
                    precise float4 fxo_shader_fxo_precise_7797 = mad(float4(g_time.x, g_time.y, g_time.z, g_time.w).xxxx, float4(distortion_UV_Speed_Amount.x, distortion_UV_Speed_Amount.y, distortion_UV_Speed_Amount.z, distortion_UV_Speed_Amount.w).xyxx, v3.xyxx);
                    o2.xy = (fxo_shader_fxo_precise_7797).xy;
                    precise float4 fxo_shader_fxo_precise_8072 = mad(float4(g_time.x, g_time.y, g_time.z, g_time.w).xxxx, float4(diffuseUVSpeedAlphaOffset.x, diffuseUVSpeedAlphaOffset.y, diffuseUVSpeedAlphaOffset.z, diffuseUVSpeedAlphaOffset.w).xyxx, v3.xyxx);
                    r2.xy = asuint((fxo_shader_fxo_precise_8072)).xy;
                    precise float4 fxo_shader_fxo_precise_8351 = (-v2.wwww) + float4(diffuseUVSpeedAlphaOffset.x, diffuseUVSpeedAlphaOffset.y, diffuseUVSpeedAlphaOffset.z, diffuseUVSpeedAlphaOffset.w).zzzz;
                    r1.z = asuint((fxo_shader_fxo_precise_8351)).z;
                    precise float4 fxo_shader_fxo_precise_8574 = abs(asfloat(r1.zzzz)) * float4(distortion_UV_Speed_Amount.x, distortion_UV_Speed_Amount.y, distortion_UV_Speed_Amount.z, distortion_UV_Speed_Amount.w).zzzw;
                    r2.zw = asuint((fxo_shader_fxo_precise_8574)).zw;
                    precise float4 fxo_shader_fxo_precise_8814 = mad(asfloat(r2.zwzz), float4(0.5f, 0.5f, 0.0f, 0.0f), asfloat(r2.xyxx));
                    o1.xy = (fxo_shader_fxo_precise_8814).xy;
                    o1.zw = ((-asfloat(r2.zzzw))).zw;
                    precise float4 fxo_shader_fxo_precise_9000 = float4(g_HDRParams.x, g_HDRParams.y, g_HDRParams.z, g_HDRParams.w).yyyy * float4(g_sunLight.m_color.x, g_sunLight.m_color.y, g_sunLight.m_color.z, g_sunLight.m_color.w).xyzx;
                    r2.xyz = asuint((fxo_shader_fxo_precise_9000)).xyz;
                    r0.x = asuint(((1.0f).xxxx)).x;
                    r4.x = asuint((dot(float4(g_sh9[0].x, g_sh9[0].y, g_sh9[0].z, g_sh9[0].w).xyzw.xyzw, asfloat(r0.xyzw).xyzw).xxxx)).x;
                    r4.y = asuint((dot(float4(g_sh9[1].x, g_sh9[1].y, g_sh9[1].z, g_sh9[1].w).xyzw.xyzw, asfloat(r0.xyzw).xyzw).xxxx)).y;
                    r4.z = asuint((dot(float4(g_sh9[2].x, g_sh9[2].y, g_sh9[2].z, g_sh9[2].w).xyzw.xyzw, asfloat(r0.xyzw).xyzw).xxxx)).z;
                    r0.xyz = asuint((max(asfloat(r4.xyzx), float4(1e-04f, 1e-04f, 1e-04f, 0.0f)))).xyz;
                    precise float4 fxo_shader_fxo_precise_9744 = asfloat(r0.xyzx) * float4(lightMultipliers.x, lightMultipliers.y, lightMultipliers.z, lightMultipliers.w).zzzz;
                    r0.xyz = asuint((fxo_shader_fxo_precise_9744)).xyz;
                    precise float4 fxo_shader_fxo_precise_9941 = mad(float4(lightMultipliers.x, lightMultipliers.y, lightMultipliers.z, lightMultipliers.w).yyyy, asfloat(r2.xyzx), asfloat(r0.xyzx));
                    r0.xyz = asuint((fxo_shader_fxo_precise_9941)).xyz;
                    precise float4 fxo_shader_fxo_precise_10160 = asfloat(r0.xyzx) + float4(selfIllumLight.x, selfIllumLight.y, selfIllumLight.z, g_visibilityTunnelCompensation).xyzx;
                    r0.xyz = asuint((fxo_shader_fxo_precise_10160)).xyz;
                    precise float4 fxo_shader_fxo_precise_10365 = asfloat(r0.xyzx) * v2.xyzx;
                    r0.xyz = asuint((fxo_shader_fxo_precise_10365)).xyz;
                    r0.w = asuint((v2.wwww)).w;
                    precise float4 fxo_shader_fxo_precise_10512 = asfloat(r0.xyzw) * float4(TintlColor.x, TintlColor.y, TintlColor.z, TintlColor.w).xyzw;
                    r0.xyzw = asuint((fxo_shader_fxo_precise_10512)).xyzw;
                    precise float4 fxo_shader_fxo_precise_10689 = asfloat(r0.xyzx) * float4(lightMultipliers.x, lightMultipliers.y, lightMultipliers.z, lightMultipliers.w).xxxx;
                    o3.xyz = (fxo_shader_fxo_precise_10689).xyz;
                    r0.x = asuint((asfloat((float4(0.0f, 0.0f, 0.0f, 0.0f) != float4(g_fogParams.m_colorEdgeFog.x, g_fogParams.m_colorEdgeFog.y, g_fogParams.m_colorEdgeFog.z, g_fogParams.m_colorEdgeFog.w).wwww) ? 0xffffffffu : 0u))).x;
                    precise float4 fxo_shader_fxo_precise_11100 = asfloat(r3.xzxz) + (-float4(g_fogParams.m_innerBB.x, g_fogParams.m_innerBB.y, g_fogParams.m_innerBB.z, g_fogParams.m_innerBB.w).xyzw);
                    r2.xyzw = asuint((fxo_shader_fxo_precise_11100)).xyzw;
                    precise float4 fxo_shader_fxo_precise_11324 = saturate(asfloat(r2.xyzw) * float4(g_fogParams.m_outerBB.x, g_fogParams.m_outerBB.y, g_fogParams.m_outerBB.z, g_fogParams.m_outerBB.w).xyzw);
                    r2.xyzw = asuint((fxo_shader_fxo_precise_11324)).xyzw;
                    r0.yz = asuint((max(asfloat(r2.yywy), asfloat(r2.xxzx)))).yz;
                    r0.y = asuint((max(asfloat(r0.zzzz), asfloat(r0.yyyy)))).y;
                    precise float4 fxo_shader_fxo_precise_11685 = mad((-asfloat(r3.yyyy)), (0.001f).xxxx, float4(g_fogParams.m_scatterStartEnabled.x, g_fogParams.m_scatterStartEnabled.y, g_fogParams.m_scatterStartEnabled.z, g_fogParams.m_scatterStartEnabled.w).zzzz);
                    r0.z = asuint((fxo_shader_fxo_precise_11685)).z;
                    precise float4 fxo_shader_fxo_precise_11968 = saturate(asfloat(r0.zzzz) * float4(g_fogParams.m_scatterStartEnabled.x, g_fogParams.m_scatterStartEnabled.y, g_fogParams.m_scatterStartEnabled.z, g_fogParams.m_scatterStartEnabled.w).wwww);
                    r0.z = asuint((fxo_shader_fxo_precise_11968)).z;
                    precise float4 fxo_shader_fxo_precise_12241 = asfloat(r0.zzzz) * asfloat(r0.yyyy);
                    r0.y = asuint((fxo_shader_fxo_precise_12241)).y;
                    r0.x = (r0.yyyy & r0.xxxx).x;
                    r0.y = asuint((max(float4(g_fogParams.m_scatterColorSunExp.x, g_fogParams.m_scatterColorSunExp.y, g_fogParams.m_scatterColorSunExp.z, g_fogParams.m_scatterColorSunExp.w).wwww, (1e-04f).xxxx))).y;
                    precise float4 fxo_shader_fxo_precise_12593 = asfloat(r3.xyzx) + (-float4(g_cameraPos.x, g_cameraPos.y, g_cameraPos.z, g_cameraPos.w).xyzx);
                    r2.xyz = asuint((fxo_shader_fxo_precise_12593)).xyz;
                    r0.z = asuint((dot(asfloat(r2.xyzx).xyz, asfloat(r2.xyzx).xyz).xxxx)).z;
                    r1.z = asuint((rsqrt(asfloat(r0.zzzz)))).z;
                    precise float4 fxo_shader_fxo_precise_12900 = asfloat(r1.zzzz) * asfloat(r2.xxyz);
                    r2.xzw = asuint((fxo_shader_fxo_precise_12900)).xzw;
                }
            }
            else {
                if (fxo_selection0 == true) {

                    v0.xyzw = input.position0;
                    v1.x = asfloat(input.normal0);
                    v2.xyzw = input.color0;
                    v3.xy = input.texcoord0;

                    r0.x = asuint((dot(float4(g_world[0][0], g_world[0][1], g_world[0][2], g_world[0][3]).xyzx.xyz, float4(g_world[0][0], g_world[0][1], g_world[0][2], g_world[0][3]).xyzx.xyz).xxxx)).x;
                    r0.x = asuint((sqrt(asfloat(r0.xxxx)))).x;
                    r1.x = asuint((dot(float4(g_world[1][0], g_world[1][1], g_world[1][2], g_world[1][3]).xyzx.xyz, float4(g_world[1][0], g_world[1][1], g_world[1][2], g_world[1][3]).xyzx.xyz).xxxx)).x;
                    r1.x = asuint((sqrt(asfloat(r1.xxxx)))).x;
                    r1.z = asuint((dot(float4(g_world[2][0], g_world[2][1], g_world[2][2], g_world[2][3]).xyzx.xyz, float4(g_world[2][0], g_world[2][1], g_world[2][2], g_world[2][3]).xyzx.xyz).xxxx)).z;
                    r0.z = asuint((sqrt(asfloat(r1.zzzz)))).z;
                    r2.xz = asuint((v0.xxzx)).xz;
                    r2.yw = asuint((float4(0.0f, 1.0f, 0.0f, 1.0f))).yw;
                    r0.yw = asuint((float4(g_world[3][0], g_world[3][1], g_world[3][2], g_world[3][3]).xxxz)).yw;
                    r3.x = asuint((dot(asfloat(r2.xyxx).xy, asfloat(r0.xyxx).xy).xxxx)).x;
                    r3.z = asuint((dot(asfloat(r2.zwzz).xy, asfloat(r0.zwzz).xy).xxxx)).z;
                    r0.yw = asuint((max(asfloat(r3.xxxz), float4(g_atlasDescHM.bound.x, g_atlasDescHM.bound.y, g_atlasDescHM.bound.z, g_atlasDescHM.bound.w).xxxy))).yw;
                    r0.yw = asuint((min(asfloat(r0.yyyw), float4(g_atlasDescHM.bound.x, g_atlasDescHM.bound.y, g_atlasDescHM.bound.z, g_atlasDescHM.bound.w).zzzw))).yw;
                    precise float4 fxo_shader_fxo_precise_1343 = asfloat(r0.yyyw) + (-float4(g_atlasDescHM.bound.x, g_atlasDescHM.bound.y, g_atlasDescHM.bound.z, g_atlasDescHM.bound.w).xxxy);
                    r0.yw = asuint((fxo_shader_fxo_precise_1343)).yw;
                    precise float4 fxo_shader_fxo_precise_1553 = asfloat(r0.yyyw) * float4(g_atlasDescHM.grid.x, g_atlasDescHM.grid.y, g_atlasDescHM.grid.z, g_atlasDescHM.grid.w).xxxy;
                    r1.zw = asuint((fxo_shader_fxo_precise_1553)).zw;
                    r1.zw = asuint((floor(asfloat(r1.zzzw)))).zw;
                    precise float4 fxo_shader_fxo_precise_1806 = float4(1.0f, 1.0f, 1.0f, 1.0f) / float4(g_atlasDescHM.grid.x, g_atlasDescHM.grid.y, g_atlasDescHM.grid.z, g_atlasDescHM.grid.w).zwzz;
                    r2.xy = asuint((fxo_shader_fxo_precise_1806)).xy;
                    precise float4 fxo_shader_fxo_precise_2019 = asfloat(r2.xyxx) + float4(-1.0f, -1.0f, 0.0f, 0.0f);
                    r2.xy = asuint((fxo_shader_fxo_precise_2019)).xy;
                    r1.zw = asuint((max(asfloat(r1.zzzw), float4(0.0f, 0.0f, 0.0f, 0.0f)))).zw;
                    r1.zw = asuint((min(asfloat(r2.xxxy), asfloat(r1.zzzw)))).zw;
                    precise float4 fxo_shader_fxo_precise_2297 = mad(asfloat(r0.yyyw), float4(g_atlasDescHM.grid.x, g_atlasDescHM.grid.y, g_atlasDescHM.grid.z, g_atlasDescHM.grid.w).xxxy, (-asfloat(r1.zzzw)));
                    r0.yw = asuint((fxo_shader_fxo_precise_2297)).yw;
                    precise float4 fxo_shader_fxo_precise_2525 = asfloat(r1.zzzw) + float4(0.0f, 0.0f, 0.5f, 0.5f);
                    r1.zw = asuint((fxo_shader_fxo_precise_2525)).zw;
                    precise float4 fxo_shader_fxo_precise_2659 = asfloat(r1.zzzw) * float4(g_atlasDescHM.grid.x, g_atlasDescHM.grid.y, g_atlasDescHM.grid.z, g_atlasDescHM.grid.w).zzzw;
                    r1.zw = asuint((fxo_shader_fxo_precise_2659)).zw;
                    r2.xyzw = asuint((tex2Dlod(atlasIndirectHMSampler, float4(asfloat(r1.zwzz).xy, 0.0f, (0.0f).xxxx.x)).xyzw)).xyzw;
                    precise float4 fxo_shader_fxo_precise_2980 = asfloat(r2.xxxx) * float4(g_atlasDescHM.grid.x, g_atlasDescHM.grid.y, g_atlasDescHM.grid.z, g_atlasDescHM.grid.w).zzzz;
                    r1.z = asuint((fxo_shader_fxo_precise_2980)).z;
                    r4.y = asuint((floor(asfloat(r1.zzzz)))).y;
                    precise float4 fxo_shader_fxo_precise_3229 = asfloat(r4.yyyy) / float4(g_atlasDescHM.grid.x, g_atlasDescHM.grid.y, g_atlasDescHM.grid.z, g_atlasDescHM.grid.w).zzzz;
                    r1.z = asuint((fxo_shader_fxo_precise_3229)).z;
                    precise float4 fxo_shader_fxo_precise_3430 = (-asfloat(r1.zzzz)) + asfloat(r2.xxxx);
                    r1.z = asuint((fxo_shader_fxo_precise_3430)).z;
                    r4.x = asuint((floor(asfloat(r1.zzzz)))).x;
                    precise float4 fxo_shader_fxo_precise_3599 = mad(asfloat(r4.xxxy), float4(g_atlasDescHM.tex.x, g_atlasDescHM.tex.y, g_atlasDescHM.tex.z, g_atlasDescHM.tex.w).zzzz, float4(g_atlasDescHM.tex.x, g_atlasDescHM.tex.y, g_atlasDescHM.tex.z, g_atlasDescHM.tex.w).wwww);
                    r1.zw = asuint((fxo_shader_fxo_precise_3599)).zw;
                    precise float4 fxo_shader_fxo_precise_3899 = asfloat(r1.zzzw) + float4(0.0f, 0.0f, 0.5f, 0.5f);
                    r1.zw = asuint((fxo_shader_fxo_precise_3899)).zw;
                    precise float4 fxo_shader_fxo_precise_4033 = asfloat(r1.zzzw) * float4(g_atlasDescHM.tex.x, g_atlasDescHM.tex.y, g_atlasDescHM.tex.z, g_atlasDescHM.tex.w).xxxy;
                    r1.zw = asuint((fxo_shader_fxo_precise_4033)).zw;
                    precise float4 fxo_shader_fxo_precise_4232 = asfloat(r4.xyxx) + float4(1.0f, 1.0f, 0.0f, 0.0f);
                    r2.xy = asuint((fxo_shader_fxo_precise_4232)).xy;
                    precise float4 fxo_shader_fxo_precise_4366 = mad(asfloat(r2.xyxx), float4(g_atlasDescHM.tex.x, g_atlasDescHM.tex.y, g_atlasDescHM.tex.z, g_atlasDescHM.tex.w).zzzz, (-float4(g_atlasDescHM.tex.x, g_atlasDescHM.tex.y, g_atlasDescHM.tex.z, g_atlasDescHM.tex.w).wwww));
                    r2.xy = asuint((fxo_shader_fxo_precise_4366)).xy;
                    precise float4 fxo_shader_fxo_precise_4669 = asfloat(r2.xyxx) + float4(-0.5f, -0.5f, 0.0f, 0.0f);
                    r2.xy = asuint((fxo_shader_fxo_precise_4669)).xy;
                    precise float4 fxo_shader_fxo_precise_4803 = mad(asfloat(r2.xyxx), float4(g_atlasDescHM.tex.x, g_atlasDescHM.tex.y, g_atlasDescHM.tex.z, g_atlasDescHM.tex.w).xyxx, (-asfloat(r1.zwzz)));
                    r2.xy = asuint((fxo_shader_fxo_precise_4803)).xy;
                    precise float4 fxo_shader_fxo_precise_5027 = mad(asfloat(r0.yyyw), asfloat(r2.xxxy), asfloat(r1.zzzw));
                    r0.yw = asuint((fxo_shader_fxo_precise_5027)).yw;
                    r2.xyzw = asuint((tex2Dlod(atlasTilesHMSampler, float4(asfloat(r0.ywyy).xy, 0.0f, (0.0f).xxxx.x)).xyzw)).xyzw;
                    precise float4 fxo_shader_fxo_precise_5284 = float4(g_world[3][0], g_world[3][1], g_world[3][2], g_world[3][3]).yyyy + float4(g_snapMinHeight, g_snapMaxHeight, 0.0f, 0.0f).xxxy;
                    r0.yw = asuint((fxo_shader_fxo_precise_5284)).yw;
                    r0.y = asuint((max(asfloat(r0.yyyy), asfloat(r2.xxxx)))).y;
                    r1.y = asuint((min(asfloat(r0.wwww), asfloat(r0.yyyy)))).y;
                    r2.x = asuint((v0.yyyy)).x;
                    r2.y = asuint(((1.0f).xxxx)).y;
                    r3.y = asuint((dot(asfloat(r2.xyxx).xy, asfloat(r1.xyxx).xy).xxxx)).y;
                    r1.y = (asuint(v1.xxxx) >> ((8u).xxxx & 31u)).y;
                    r1.z = (asuint(v1.xxxx) >> ((16u).xxxx & 31u)).z;
                    r0.yw = (r1.yyyz & uint4(0u, 255u, 0u, 255u)).yw;
                    r2.yz = asuint((float4(r0.yywy))).yz;
                    r0.y = (asuint(v1.xxxx) & (255u).xxxx).y;
                    r2.x = asuint((float4(r0.yyyy))).x;
                    precise float4 fxo_shader_fxo_precise_6060 = mad(asfloat(r2.xxyz), float4(0.0f, 0.007874016f, 0.007874016f, 0.007874016f), float4(0.0f, -1.0f, -1.0f, -1.0f));
                    r1.yzw = asuint((fxo_shader_fxo_precise_6060)).yzw;
                    precise float4 fxo_shader_fxo_precise_6232 = asfloat(r1.xxxx) * asfloat(r1.zzzz);
                    r2.y = asuint((fxo_shader_fxo_precise_6232)).y;
                    precise float4 fxo_shader_fxo_precise_6350 = asfloat(r0.xxzx) * asfloat(r1.yywy);
                    r2.xz = asuint((fxo_shader_fxo_precise_6350)).xz;
                    r0.x = asuint((dot(asfloat(r2.xyzx).xyz, asfloat(r2.xyzx).xyz).xxxx)).x;
                    r0.x = asuint((rsqrt(asfloat(r0.xxxx)))).x;
                    precise float4 fxo_shader_fxo_precise_6595 = asfloat(r0.xxxx) * asfloat(r2.xyzx);
                    r0.xyz = asuint((fxo_shader_fxo_precise_6595)).xyz;
                    precise float4 fxo_shader_fxo_precise_6717 = asfloat(r3.yyyy) * float4(g_viewProjMat[1][0], g_viewProjMat[1][1], g_viewProjMat[1][2], g_viewProjMat[1][3]).xyzw;
                    r1.xyzw = asuint((fxo_shader_fxo_precise_6717)).xyzw;
                    precise float4 fxo_shader_fxo_precise_6920 = mad(asfloat(r3.xxxx), float4(g_viewProjMat[0][0], g_viewProjMat[0][1], g_viewProjMat[0][2], g_viewProjMat[0][3]).xyzw, asfloat(r1.xyzw));
                    r1.xyzw = asuint((fxo_shader_fxo_precise_6920)).xyzw;
                    precise float4 fxo_shader_fxo_precise_7145 = mad(asfloat(r3.zzzz), float4(g_viewProjMat[2][0], g_viewProjMat[2][1], g_viewProjMat[2][2], g_viewProjMat[2][3]).xyzw, asfloat(r1.xyzw));
                    r1.xyzw = asuint((fxo_shader_fxo_precise_7145)).xyzw;
                    precise float4 fxo_shader_fxo_precise_7370 = asfloat(r1.xyzw) + float4(g_viewProjMat[3][0], g_viewProjMat[3][1], g_viewProjMat[3][2], g_viewProjMat[3][3]).xyzw;
                    r1.xyzw = asuint((fxo_shader_fxo_precise_7370)).xyzw;
                    precise float4 fxo_shader_fxo_precise_7573 = asfloat(r1.zzzz) + (-float4(diffuseUVSpeedAlphaOffset.x, diffuseUVSpeedAlphaOffset.y, diffuseUVSpeedAlphaOffset.z, diffuseUVSpeedAlphaOffset.w).wwww);
                    o0.z = (fxo_shader_fxo_precise_7573).z;
                    precise float4 fxo_shader_fxo_precise_7797 = (-asfloat(r3.xyzx)) + float4(g_cameraPos.x, g_cameraPos.y, g_cameraPos.z, g_cameraPos.w).xyzx;
                    r2.xyz = asuint((fxo_shader_fxo_precise_7797)).xyz;
                    r0.w = asuint((dot(asfloat(r2.xyzx).xyz, asfloat(r2.xyzx).xyz).xxxx)).w;
                    r0.w = asuint((rsqrt(asfloat(r0.wwww)))).w;
                    precise float4 fxo_shader_fxo_precise_8102 = asfloat(r0.wwww) * asfloat(r2.xyzx);
                    r2.xyz = asuint((fxo_shader_fxo_precise_8102)).xyz;
                    r0.x = asuint((dot(asfloat(r2.xyzx).xyz, asfloat(r0.xyzx).xyz).xxxx)).x;
                    precise float4 fxo_shader_fxo_precise_8301 = (-abs(asfloat(r0.xxxx))) + (1.0f).xxxx;
                    r0.x = asuint((fxo_shader_fxo_precise_8301)).x;
                    r0.x = asuint((log2(asfloat(r0.xxxx)))).x;
                    precise float4 fxo_shader_fxo_precise_8469 = asfloat(r0.xxxx) * float4(alphaFadeAmountFresnel.x, alphaFadeAmountFresnel.y, alphaFadeAmountFresnel.z, alphaFadeAmountFresnel.w).zzzz;
                    r0.x = asuint((fxo_shader_fxo_precise_8469)).x;
                    r0.x = asuint((exp2(asfloat(r0.xxxx)))).x;
                    precise float4 fxo_shader_fxo_precise_8733 = (-v2.xyzx) + float4(FreshnelColor.x, FreshnelColor.y, FreshnelColor.z, FreshnelColor.w).xyzx;
                    r2.xyz = asuint((fxo_shader_fxo_precise_8733)).xyz;
                    precise float4 fxo_shader_fxo_precise_8912 = mad((-v2.wwww), float4(alphaFadeAmountFresnel.x, alphaFadeAmountFresnel.y, alphaFadeAmountFresnel.z, alphaFadeAmountFresnel.w).wwww, (-v2.wwww));
                    r2.w = asuint((fxo_shader_fxo_precise_8912)).w;
                    precise float4 fxo_shader_fxo_precise_9139 = mad(asfloat(r0.xxxx), asfloat(r2.xyzw), v2.xyzw);
                    r0.xyzw = asuint((fxo_shader_fxo_precise_9139)).xyzw;
                    precise float4 fxo_shader_fxo_precise_9276 = mad(float4(g_time.x, g_time.y, g_time.z, g_time.w).xxxx, float4(distortion_UV_Speed_Amount.x, distortion_UV_Speed_Amount.y, distortion_UV_Speed_Amount.z, distortion_UV_Speed_Amount.w).xyxx, v3.xyxx);
                    o2.xy = (fxo_shader_fxo_precise_9276).xy;
                    precise float4 fxo_shader_fxo_precise_9551 = mad(float4(g_time.x, g_time.y, g_time.z, g_time.w).xxxx, float4(diffuseUVSpeedAlphaOffset.x, diffuseUVSpeedAlphaOffset.y, diffuseUVSpeedAlphaOffset.z, diffuseUVSpeedAlphaOffset.w).xyxx, v3.xyxx);
                    r2.xy = asuint((fxo_shader_fxo_precise_9551)).xy;
                    precise float4 fxo_shader_fxo_precise_9830 = (-asfloat(r0.wwww)) + float4(diffuseUVSpeedAlphaOffset.x, diffuseUVSpeedAlphaOffset.y, diffuseUVSpeedAlphaOffset.z, diffuseUVSpeedAlphaOffset.w).zzzz;
                    r1.z = asuint((fxo_shader_fxo_precise_9830)).z;
                    precise float4 fxo_shader_fxo_precise_10062 = abs(asfloat(r1.zzzz)) * float4(distortion_UV_Speed_Amount.x, distortion_UV_Speed_Amount.y, distortion_UV_Speed_Amount.z, distortion_UV_Speed_Amount.w).zzzw;
                    r2.zw = asuint((fxo_shader_fxo_precise_10062)).zw;
                    precise float4 fxo_shader_fxo_precise_10304 = mad(asfloat(r2.zwzz), float4(0.5f, 0.5f, 0.0f, 0.0f), asfloat(r2.xyxx));
                    o1.xy = (fxo_shader_fxo_precise_10304).xy;
                    o1.zw = ((-asfloat(r2.zzzw))).zw;
                    precise float4 fxo_shader_fxo_precise_10492 = asfloat(r0.xyzw) * float4(TintlColor.x, TintlColor.y, TintlColor.z, TintlColor.w).xyzw;
                    r0.xyzw = asuint((fxo_shader_fxo_precise_10492)).xyzw;
                    precise float4 fxo_shader_fxo_precise_10669 = asfloat(r0.xyzx) * float4(lightMultipliers.x, lightMultipliers.y, lightMultipliers.z, lightMultipliers.w).xxxx;
                    o3.xyz = (fxo_shader_fxo_precise_10669).xyz;
                    r0.x = asuint((asfloat((float4(0.0f, 0.0f, 0.0f, 0.0f) != float4(g_fogParams.m_colorEdgeFog.x, g_fogParams.m_colorEdgeFog.y, g_fogParams.m_colorEdgeFog.z, g_fogParams.m_colorEdgeFog.w).wwww) ? 0xffffffffu : 0u))).x;
                    precise float4 fxo_shader_fxo_precise_11080 = asfloat(r3.xzxz) + (-float4(g_fogParams.m_innerBB.x, g_fogParams.m_innerBB.y, g_fogParams.m_innerBB.z, g_fogParams.m_innerBB.w).xyzw);
                    r2.xyzw = asuint((fxo_shader_fxo_precise_11080)).xyzw;
                    precise float4 fxo_shader_fxo_precise_11304 = saturate(asfloat(r2.xyzw) * float4(g_fogParams.m_outerBB.x, g_fogParams.m_outerBB.y, g_fogParams.m_outerBB.z, g_fogParams.m_outerBB.w).xyzw);
                    r2.xyzw = asuint((fxo_shader_fxo_precise_11304)).xyzw;
                    r0.yz = asuint((max(asfloat(r2.yywy), asfloat(r2.xxzx)))).yz;
                    r0.y = asuint((max(asfloat(r0.zzzz), asfloat(r0.yyyy)))).y;
                    precise float4 fxo_shader_fxo_precise_11665 = mad((-asfloat(r3.yyyy)), (0.001f).xxxx, float4(g_fogParams.m_scatterStartEnabled.x, g_fogParams.m_scatterStartEnabled.y, g_fogParams.m_scatterStartEnabled.z, g_fogParams.m_scatterStartEnabled.w).zzzz);
                    r0.z = asuint((fxo_shader_fxo_precise_11665)).z;
                    precise float4 fxo_shader_fxo_precise_11948 = saturate(asfloat(r0.zzzz) * float4(g_fogParams.m_scatterStartEnabled.x, g_fogParams.m_scatterStartEnabled.y, g_fogParams.m_scatterStartEnabled.z, g_fogParams.m_scatterStartEnabled.w).wwww);
                    r0.z = asuint((fxo_shader_fxo_precise_11948)).z;
                    precise float4 fxo_shader_fxo_precise_12221 = asfloat(r0.zzzz) * asfloat(r0.yyyy);
                    r0.y = asuint((fxo_shader_fxo_precise_12221)).y;
                    r0.x = (r0.yyyy & r0.xxxx).x;
                    r0.y = asuint((max(float4(g_fogParams.m_scatterColorSunExp.x, g_fogParams.m_scatterColorSunExp.y, g_fogParams.m_scatterColorSunExp.z, g_fogParams.m_scatterColorSunExp.w).wwww, (1e-04f).xxxx))).y;
                    precise float4 fxo_shader_fxo_precise_12573 = asfloat(r3.xyzx) + (-float4(g_cameraPos.x, g_cameraPos.y, g_cameraPos.z, g_cameraPos.w).xyzx);
                    r2.xyz = asuint((fxo_shader_fxo_precise_12573)).xyz;
                    r0.z = asuint((dot(asfloat(r2.xyzx).xyz, asfloat(r2.xyzx).xyz).xxxx)).z;
                    r1.z = asuint((rsqrt(asfloat(r0.zzzz)))).z;
                    precise float4 fxo_shader_fxo_precise_12880 = asfloat(r1.zzzz) * asfloat(r2.xxyz);
                    r2.xzw = asuint((fxo_shader_fxo_precise_12880)).xzw;
                }
                else {

                    v0.xyzw = input.position0;
                    v1.x = asfloat(input.normal0);
                    v2.xyzw = input.color0;
                    v3.xy = input.texcoord0;

                    r0.x = asuint((dot(float4(g_world[0][0], g_world[0][1], g_world[0][2], g_world[0][3]).xyzx.xyz, float4(g_world[0][0], g_world[0][1], g_world[0][2], g_world[0][3]).xyzx.xyz).xxxx)).x;
                    r0.x = asuint((sqrt(asfloat(r0.xxxx)))).x;
                    r1.x = asuint((dot(float4(g_world[1][0], g_world[1][1], g_world[1][2], g_world[1][3]).xyzx.xyz, float4(g_world[1][0], g_world[1][1], g_world[1][2], g_world[1][3]).xyzx.xyz).xxxx)).x;
                    r1.x = asuint((sqrt(asfloat(r1.xxxx)))).x;
                    r1.z = asuint((dot(float4(g_world[2][0], g_world[2][1], g_world[2][2], g_world[2][3]).xyzx.xyz, float4(g_world[2][0], g_world[2][1], g_world[2][2], g_world[2][3]).xyzx.xyz).xxxx)).z;
                    r0.z = asuint((sqrt(asfloat(r1.zzzz)))).z;
                    r2.xz = asuint((v0.xxzx)).xz;
                    r2.yw = asuint((float4(0.0f, 1.0f, 0.0f, 1.0f))).yw;
                    r0.yw = asuint((float4(g_world[3][0], g_world[3][1], g_world[3][2], g_world[3][3]).xxxz)).yw;
                    r3.x = asuint((dot(asfloat(r2.xyxx).xy, asfloat(r0.xyxx).xy).xxxx)).x;
                    r3.z = asuint((dot(asfloat(r2.zwzz).xy, asfloat(r0.zwzz).xy).xxxx)).z;
                    r0.xy = asuint((max(asfloat(r3.xzxx), float4(g_atlasDescHM.bound.x, g_atlasDescHM.bound.y, g_atlasDescHM.bound.z, g_atlasDescHM.bound.w).xyxx))).xy;
                    r0.xy = asuint((min(asfloat(r0.xyxx), float4(g_atlasDescHM.bound.x, g_atlasDescHM.bound.y, g_atlasDescHM.bound.z, g_atlasDescHM.bound.w).zwzz))).xy;
                    precise float4 fxo_shader_fxo_precise_1343 = asfloat(r0.xyxx) + (-float4(g_atlasDescHM.bound.x, g_atlasDescHM.bound.y, g_atlasDescHM.bound.z, g_atlasDescHM.bound.w).xyxx);
                    r0.xy = asuint((fxo_shader_fxo_precise_1343)).xy;
                    precise float4 fxo_shader_fxo_precise_1553 = asfloat(r0.xxxy) * float4(g_atlasDescHM.grid.x, g_atlasDescHM.grid.y, g_atlasDescHM.grid.z, g_atlasDescHM.grid.w).xxxy;
                    r0.zw = asuint((fxo_shader_fxo_precise_1553)).zw;
                    r0.zw = asuint((floor(asfloat(r0.zzzw)))).zw;
                    precise float4 fxo_shader_fxo_precise_1806 = float4(1.0f, 1.0f, 1.0f, 1.0f) / float4(g_atlasDescHM.grid.x, g_atlasDescHM.grid.y, g_atlasDescHM.grid.z, g_atlasDescHM.grid.w).zzzw;
                    r1.zw = asuint((fxo_shader_fxo_precise_1806)).zw;
                    precise float4 fxo_shader_fxo_precise_2019 = asfloat(r1.zzzw) + float4(0.0f, 0.0f, -1.0f, -1.0f);
                    r1.zw = asuint((fxo_shader_fxo_precise_2019)).zw;
                    r0.zw = asuint((max(asfloat(r0.zzzw), float4(0.0f, 0.0f, 0.0f, 0.0f)))).zw;
                    r0.zw = asuint((min(asfloat(r1.zzzw), asfloat(r0.zzzw)))).zw;
                    precise float4 fxo_shader_fxo_precise_2297 = mad(asfloat(r0.xyxx), float4(g_atlasDescHM.grid.x, g_atlasDescHM.grid.y, g_atlasDescHM.grid.z, g_atlasDescHM.grid.w).xyxx, (-asfloat(r0.zwzz)));
                    r0.xy = asuint((fxo_shader_fxo_precise_2297)).xy;
                    precise float4 fxo_shader_fxo_precise_2525 = asfloat(r0.zzzw) + float4(0.0f, 0.0f, 0.5f, 0.5f);
                    r0.zw = asuint((fxo_shader_fxo_precise_2525)).zw;
                    precise float4 fxo_shader_fxo_precise_2659 = asfloat(r0.zzzw) * float4(g_atlasDescHM.grid.x, g_atlasDescHM.grid.y, g_atlasDescHM.grid.z, g_atlasDescHM.grid.w).zzzw;
                    r0.zw = asuint((fxo_shader_fxo_precise_2659)).zw;
                    r2.xyzw = asuint((tex2Dlod(atlasIndirectHMSampler, float4(asfloat(r0.zwzz).xy, 0.0f, (0.0f).xxxx.x)).xyzw)).xyzw;
                    precise float4 fxo_shader_fxo_precise_2980 = asfloat(r2.xxxx) * float4(g_atlasDescHM.grid.x, g_atlasDescHM.grid.y, g_atlasDescHM.grid.z, g_atlasDescHM.grid.w).zzzz;
                    r0.z = asuint((fxo_shader_fxo_precise_2980)).z;
                    r4.y = asuint((floor(asfloat(r0.zzzz)))).y;
                    precise float4 fxo_shader_fxo_precise_3229 = asfloat(r4.yyyy) / float4(g_atlasDescHM.grid.x, g_atlasDescHM.grid.y, g_atlasDescHM.grid.z, g_atlasDescHM.grid.w).zzzz;
                    r0.z = asuint((fxo_shader_fxo_precise_3229)).z;
                    precise float4 fxo_shader_fxo_precise_3430 = (-asfloat(r0.zzzz)) + asfloat(r2.xxxx);
                    r0.z = asuint((fxo_shader_fxo_precise_3430)).z;
                    r4.x = asuint((floor(asfloat(r0.zzzz)))).x;
                    precise float4 fxo_shader_fxo_precise_3599 = mad(asfloat(r4.xxxy), float4(g_atlasDescHM.tex.x, g_atlasDescHM.tex.y, g_atlasDescHM.tex.z, g_atlasDescHM.tex.w).zzzz, float4(g_atlasDescHM.tex.x, g_atlasDescHM.tex.y, g_atlasDescHM.tex.z, g_atlasDescHM.tex.w).wwww);
                    r0.zw = asuint((fxo_shader_fxo_precise_3599)).zw;
                    precise float4 fxo_shader_fxo_precise_3899 = asfloat(r0.zzzw) + float4(0.0f, 0.0f, 0.5f, 0.5f);
                    r0.zw = asuint((fxo_shader_fxo_precise_3899)).zw;
                    precise float4 fxo_shader_fxo_precise_4033 = asfloat(r0.zzzw) * float4(g_atlasDescHM.tex.x, g_atlasDescHM.tex.y, g_atlasDescHM.tex.z, g_atlasDescHM.tex.w).xxxy;
                    r0.zw = asuint((fxo_shader_fxo_precise_4033)).zw;
                    precise float4 fxo_shader_fxo_precise_4232 = asfloat(r4.xxxy) + float4(0.0f, 0.0f, 1.0f, 1.0f);
                    r1.zw = asuint((fxo_shader_fxo_precise_4232)).zw;
                    precise float4 fxo_shader_fxo_precise_4366 = mad(asfloat(r1.zzzw), float4(g_atlasDescHM.tex.x, g_atlasDescHM.tex.y, g_atlasDescHM.tex.z, g_atlasDescHM.tex.w).zzzz, (-float4(g_atlasDescHM.tex.x, g_atlasDescHM.tex.y, g_atlasDescHM.tex.z, g_atlasDescHM.tex.w).wwww));
                    r1.zw = asuint((fxo_shader_fxo_precise_4366)).zw;
                    precise float4 fxo_shader_fxo_precise_4669 = asfloat(r1.zzzw) + float4(0.0f, 0.0f, -0.5f, -0.5f);
                    r1.zw = asuint((fxo_shader_fxo_precise_4669)).zw;
                    precise float4 fxo_shader_fxo_precise_4803 = mad(asfloat(r1.zzzw), float4(g_atlasDescHM.tex.x, g_atlasDescHM.tex.y, g_atlasDescHM.tex.z, g_atlasDescHM.tex.w).xxxy, (-asfloat(r0.zzzw)));
                    r1.zw = asuint((fxo_shader_fxo_precise_4803)).zw;
                    precise float4 fxo_shader_fxo_precise_5027 = mad(asfloat(r0.xyxx), asfloat(r1.zwzz), asfloat(r0.zwzz));
                    r0.xy = asuint((fxo_shader_fxo_precise_5027)).xy;
                    r0.xyzw = asuint((tex2Dlod(atlasTilesHMSampler, float4(asfloat(r0.xyxx).xy, 0.0f, (0.0f).xxxx.x)).xyzw)).xyzw;
                    precise float4 fxo_shader_fxo_precise_5284 = float4(g_world[3][0], g_world[3][1], g_world[3][2], g_world[3][3]).yyyy + float4(g_snapMinHeight, g_snapMaxHeight, 0.0f, 0.0f).xxyx;
                    r0.yz = asuint((fxo_shader_fxo_precise_5284)).yz;
                    r0.x = asuint((max(asfloat(r0.yyyy), asfloat(r0.xxxx)))).x;
                    r1.y = asuint((min(asfloat(r0.zzzz), asfloat(r0.xxxx)))).y;
                    r0.x = asuint((v0.yyyy)).x;
                    r0.y = asuint(((1.0f).xxxx)).y;
                    r3.y = asuint((dot(asfloat(r0.xyxx).xy, asfloat(r1.xyxx).xy).xxxx)).y;
                    precise float4 fxo_shader_fxo_precise_5771 = asfloat(r3.yyyy) * float4(g_viewProjMat[1][0], g_viewProjMat[1][1], g_viewProjMat[1][2], g_viewProjMat[1][3]).xyzw;
                    r0.xyzw = asuint((fxo_shader_fxo_precise_5771)).xyzw;
                    precise float4 fxo_shader_fxo_precise_5974 = mad(asfloat(r3.xxxx), float4(g_viewProjMat[0][0], g_viewProjMat[0][1], g_viewProjMat[0][2], g_viewProjMat[0][3]).xyzw, asfloat(r0.xyzw));
                    r0.xyzw = asuint((fxo_shader_fxo_precise_5974)).xyzw;
                    precise float4 fxo_shader_fxo_precise_6199 = mad(asfloat(r3.zzzz), float4(g_viewProjMat[2][0], g_viewProjMat[2][1], g_viewProjMat[2][2], g_viewProjMat[2][3]).xyzw, asfloat(r0.xyzw));
                    r0.xyzw = asuint((fxo_shader_fxo_precise_6199)).xyzw;
                    precise float4 fxo_shader_fxo_precise_6424 = asfloat(r0.xyzw) + float4(g_viewProjMat[3][0], g_viewProjMat[3][1], g_viewProjMat[3][2], g_viewProjMat[3][3]).xyzw;
                    r0.xyzw = asuint((fxo_shader_fxo_precise_6424)).xyzw;
                    precise float4 fxo_shader_fxo_precise_6627 = asfloat(r0.zzzz) + (-float4(diffuseUVSpeedAlphaOffset.x, diffuseUVSpeedAlphaOffset.y, diffuseUVSpeedAlphaOffset.z, diffuseUVSpeedAlphaOffset.w).wwww);
                    o0.z = (fxo_shader_fxo_precise_6627).z;
                    precise float4 fxo_shader_fxo_precise_6851 = mad(float4(g_time.x, g_time.y, g_time.z, g_time.w).xxxx, float4(distortion_UV_Speed_Amount.x, distortion_UV_Speed_Amount.y, distortion_UV_Speed_Amount.z, distortion_UV_Speed_Amount.w).xyxx, v3.xyxx);
                    o2.xy = (fxo_shader_fxo_precise_6851).xy;
                    precise float4 fxo_shader_fxo_precise_7126 = mad(float4(g_time.x, g_time.y, g_time.z, g_time.w).xxxx, float4(diffuseUVSpeedAlphaOffset.x, diffuseUVSpeedAlphaOffset.y, diffuseUVSpeedAlphaOffset.z, diffuseUVSpeedAlphaOffset.w).xyxx, v3.xyxx);
                    r1.xy = asuint((fxo_shader_fxo_precise_7126)).xy;
                    precise float4 fxo_shader_fxo_precise_7405 = (-v2.wwww) + float4(diffuseUVSpeedAlphaOffset.x, diffuseUVSpeedAlphaOffset.y, diffuseUVSpeedAlphaOffset.z, diffuseUVSpeedAlphaOffset.w).zzzz;
                    r0.z = asuint((fxo_shader_fxo_precise_7405)).z;
                    precise float4 fxo_shader_fxo_precise_7628 = abs(asfloat(r0.zzzz)) * float4(distortion_UV_Speed_Amount.x, distortion_UV_Speed_Amount.y, distortion_UV_Speed_Amount.z, distortion_UV_Speed_Amount.w).zzzw;
                    r1.zw = asuint((fxo_shader_fxo_precise_7628)).zw;
                    precise float4 fxo_shader_fxo_precise_7868 = mad(asfloat(r1.zwzz), float4(0.5f, 0.5f, 0.0f, 0.0f), asfloat(r1.xyxx));
                    o1.xy = (fxo_shader_fxo_precise_7868).xy;
                    o1.zw = ((-asfloat(r1.zzzw))).zw;
                    precise float4 fxo_shader_fxo_precise_8054 = v2.xyzw * float4(TintlColor.x, TintlColor.y, TintlColor.z, TintlColor.w).xyzw;
                    r1.xyzw = asuint((fxo_shader_fxo_precise_8054)).xyzw;
                    precise float4 fxo_shader_fxo_precise_8220 = asfloat(r1.xyzx) * float4(lightMultipliers.x, lightMultipliers.y, lightMultipliers.z, lightMultipliers.w).xxxx;
                    o3.xyz = (fxo_shader_fxo_precise_8220).xyz;
                    r0.z = asuint((asfloat((float4(0.0f, 0.0f, 0.0f, 0.0f) != float4(g_fogParams.m_colorEdgeFog.x, g_fogParams.m_colorEdgeFog.y, g_fogParams.m_colorEdgeFog.z, g_fogParams.m_colorEdgeFog.w).wwww) ? 0xffffffffu : 0u))).z;
                    precise float4 fxo_shader_fxo_precise_8629 = asfloat(r3.xzxz) + (-float4(g_fogParams.m_innerBB.x, g_fogParams.m_innerBB.y, g_fogParams.m_innerBB.z, g_fogParams.m_innerBB.w).xyzw);
                    r2.xyzw = asuint((fxo_shader_fxo_precise_8629)).xyzw;
                    precise float4 fxo_shader_fxo_precise_8851 = saturate(asfloat(r2.xyzw) * float4(g_fogParams.m_outerBB.x, g_fogParams.m_outerBB.y, g_fogParams.m_outerBB.z, g_fogParams.m_outerBB.w).xyzw);
                    r2.xyzw = asuint((fxo_shader_fxo_precise_8851)).xyzw;
                    r1.xy = asuint((max(asfloat(r2.ywyy), asfloat(r2.xzxx)))).xy;
                    r1.x = asuint((max(asfloat(r1.yyyy), asfloat(r1.xxxx)))).x;
                    precise float4 fxo_shader_fxo_precise_9210 = mad((-asfloat(r3.yyyy)), (0.001f).xxxx, float4(g_fogParams.m_scatterStartEnabled.x, g_fogParams.m_scatterStartEnabled.y, g_fogParams.m_scatterStartEnabled.z, g_fogParams.m_scatterStartEnabled.w).zzzz);
                    r1.y = asuint((fxo_shader_fxo_precise_9210)).y;
                    precise float4 fxo_shader_fxo_precise_9491 = saturate(asfloat(r1.yyyy) * float4(g_fogParams.m_scatterStartEnabled.x, g_fogParams.m_scatterStartEnabled.y, g_fogParams.m_scatterStartEnabled.z, g_fogParams.m_scatterStartEnabled.w).wwww);
                    r1.y = asuint((fxo_shader_fxo_precise_9491)).y;
                    precise float4 fxo_shader_fxo_precise_9762 = asfloat(r1.yyyy) * asfloat(r1.xxxx);
                    r1.x = asuint((fxo_shader_fxo_precise_9762)).x;
                    r0.z = (r0.zzzz & r1.xxxx).z;
                    r1.x = asuint((max(float4(g_fogParams.m_scatterColorSunExp.x, g_fogParams.m_scatterColorSunExp.y, g_fogParams.m_scatterColorSunExp.z, g_fogParams.m_scatterColorSunExp.w).wwww, (1e-04f).xxxx))).x;
                    precise float4 fxo_shader_fxo_precise_10112 = asfloat(r3.xyzx) + (-float4(g_cameraPos.x, g_cameraPos.y, g_cameraPos.z, g_cameraPos.w).xyzx);
                    r2.xyz = asuint((fxo_shader_fxo_precise_10112)).xyz;
                    r1.y = asuint((dot(asfloat(r2.xyzx).xyz, asfloat(r2.xyzx).xyz).xxxx)).y;
                    r1.z = asuint((rsqrt(asfloat(r1.yyyy)))).z;
                    precise float4 fxo_shader_fxo_precise_10419 = asfloat(r1.zzzz) * asfloat(r2.xxyz);
                    r2.xzw = asuint((fxo_shader_fxo_precise_10419)).xzw;
                    r3.w = asuint((asfloat(((0.001f).xxxx < abs(asfloat(r2.yyyy))) ? 0xffffffffu : 0u))).w;
                    r2.y = asuint((asuint(asfloat(r3.wwww)) != 0u ? asfloat(r2.yyyy) : (0.001f).xxxx)).y;
                    precise float4 fxo_shader_fxo_precise_10721 = asfloat(r2.yyyy) * float4(g_fogParams.m_densityHeightFalloffDistance.x, g_fogParams.m_densityHeightFalloffDistance.y, g_fogParams.m_densityHeightFalloffDistance.z, g_fogParams.m_densityHeightFalloffDistance.w).yyyy;
                    r2.y = asuint((fxo_shader_fxo_precise_10721)).y;
                    r3.w = asuint((exp2((-asfloat(r2.yyyy))))).w;
                    precise float4 fxo_shader_fxo_precise_11070 = (-asfloat(r3.wwww)) + (1.0f).xxxx;
                    r3.w = asuint((fxo_shader_fxo_precise_11070)).w;
                    precise float4 fxo_shader_fxo_precise_11188 = asfloat(r3.wwww) * float4(g_fogParamsView.x, g_fogParamsView.y, g_fogParamsView.z, g_fogParamsView.w).xxxx;
                    r3.w = asuint((fxo_shader_fxo_precise_11188)).w;
                }
            }
        }
        else {
            if (fxo_selection1 == true) {
                if (fxo_selection0 == true) {
                    precise float4 fxo_shader_fxo_precise_6731 = asfloat(r0.xyzx) * float4(lightMultipliers.x, lightMultipliers.y, lightMultipliers.z, lightMultipliers.w).zzzz;
                    r0.xyz = asuint((fxo_shader_fxo_precise_6731)).xyz;
                    precise float4 fxo_shader_fxo_precise_6928 = mad(float4(lightMultipliers.x, lightMultipliers.y, lightMultipliers.z, lightMultipliers.w).yyyy, asfloat(r4.xyzx), asfloat(r0.xyzx));
                    r0.xyz = asuint((fxo_shader_fxo_precise_6928)).xyz;
                    precise float4 fxo_shader_fxo_precise_7147 = asfloat(r0.xyzx) + float4(selfIllumLight.x, selfIllumLight.y, selfIllumLight.z, g_visibilityTunnelCompensation).xyzx;
                    r0.xyz = asuint((fxo_shader_fxo_precise_7147)).xyz;
                    precise float4 fxo_shader_fxo_precise_7350 = asfloat(r0.xyzx) * asfloat(r2.xyzx);
                    r2.xyz = asuint((fxo_shader_fxo_precise_7350)).xyz;
                    precise float4 fxo_shader_fxo_precise_7472 = asfloat(r2.xyzw) * float4(TintlColor.x, TintlColor.y, TintlColor.z, TintlColor.w).xyzw;
                    r0.xyzw = asuint((fxo_shader_fxo_precise_7472)).xyzw;
                    precise float4 fxo_shader_fxo_precise_7647 = asfloat(r0.xyzx) * float4(lightMultipliers.x, lightMultipliers.y, lightMultipliers.z, lightMultipliers.w).xxxx;
                    o3.xyz = (fxo_shader_fxo_precise_7647).xyz;
                    r0.x = asuint((asfloat((float4(0.0f, 0.0f, 0.0f, 0.0f) != float4(g_fogParams.m_colorEdgeFog.x, g_fogParams.m_colorEdgeFog.y, g_fogParams.m_colorEdgeFog.z, g_fogParams.m_colorEdgeFog.w).wwww) ? 0xffffffffu : 0u))).x;
                    precise float4 fxo_shader_fxo_precise_8056 = asfloat(r3.xzxz) + (-float4(g_fogParams.m_innerBB.x, g_fogParams.m_innerBB.y, g_fogParams.m_innerBB.z, g_fogParams.m_innerBB.w).xyzw);
                    r2.xyzw = asuint((fxo_shader_fxo_precise_8056)).xyzw;
                    precise float4 fxo_shader_fxo_precise_8278 = saturate(asfloat(r2.xyzw) * float4(g_fogParams.m_outerBB.x, g_fogParams.m_outerBB.y, g_fogParams.m_outerBB.z, g_fogParams.m_outerBB.w).xyzw);
                    r2.xyzw = asuint((fxo_shader_fxo_precise_8278)).xyzw;
                    r0.yz = asuint((max(asfloat(r2.yywy), asfloat(r2.xxzx)))).yz;
                    r0.y = asuint((max(asfloat(r0.zzzz), asfloat(r0.yyyy)))).y;
                    precise float4 fxo_shader_fxo_precise_8637 = mad((-asfloat(r3.yyyy)), (0.001f).xxxx, float4(g_fogParams.m_scatterStartEnabled.x, g_fogParams.m_scatterStartEnabled.y, g_fogParams.m_scatterStartEnabled.z, g_fogParams.m_scatterStartEnabled.w).zzzz);
                    r0.z = asuint((fxo_shader_fxo_precise_8637)).z;
                    precise float4 fxo_shader_fxo_precise_8918 = saturate(asfloat(r0.zzzz) * float4(g_fogParams.m_scatterStartEnabled.x, g_fogParams.m_scatterStartEnabled.y, g_fogParams.m_scatterStartEnabled.z, g_fogParams.m_scatterStartEnabled.w).wwww);
                    r0.z = asuint((fxo_shader_fxo_precise_8918)).z;
                    precise float4 fxo_shader_fxo_precise_9189 = asfloat(r0.zzzz) * asfloat(r0.yyyy);
                    r0.y = asuint((fxo_shader_fxo_precise_9189)).y;
                    r0.x = (r0.yyyy & r0.xxxx).x;
                    r0.y = asuint((max(float4(g_fogParams.m_scatterColorSunExp.x, g_fogParams.m_scatterColorSunExp.y, g_fogParams.m_scatterColorSunExp.z, g_fogParams.m_scatterColorSunExp.w).wwww, (1e-04f).xxxx))).y;
                    precise float4 fxo_shader_fxo_precise_9539 = asfloat(r3.xyzx) + (-float4(g_cameraPos.x, g_cameraPos.y, g_cameraPos.z, g_cameraPos.w).xyzx);
                    r2.xyz = asuint((fxo_shader_fxo_precise_9539)).xyz;
                    r0.z = asuint((dot(asfloat(r2.xyzx).xyz, asfloat(r2.xyzx).xyz).xxxx)).z;
                    r1.z = asuint((rsqrt(asfloat(r0.zzzz)))).z;
                    precise float4 fxo_shader_fxo_precise_9844 = asfloat(r1.zzzz) * asfloat(r2.xxyz);
                    r2.xzw = asuint((fxo_shader_fxo_precise_9844)).xzw;
                }
                else {

                    v0.xyzw = input.position0;
                    v1.x = asfloat(input.normal0);
                    v2.xyzw = input.color0;
                    v3.xy = input.texcoord0;

                    r0.x = asuint((dot(float4(g_world[0][0], g_world[0][1], g_world[0][2], g_world[0][3]).xyzx.xyz, float4(g_world[0][0], g_world[0][1], g_world[0][2], g_world[0][3]).xyzx.xyz).xxxx)).x;
                    r0.x = asuint((sqrt(asfloat(r0.xxxx)))).x;
                    r1.x = asuint((dot(float4(g_world[1][0], g_world[1][1], g_world[1][2], g_world[1][3]).xyzx.xyz, float4(g_world[1][0], g_world[1][1], g_world[1][2], g_world[1][3]).xyzx.xyz).xxxx)).x;
                    r0.z = asuint((sqrt(asfloat(r1.xxxx)))).z;
                    r1.x = asuint((dot(float4(g_world[2][0], g_world[2][1], g_world[2][2], g_world[2][3]).xyzx.xyz, float4(g_world[2][0], g_world[2][1], g_world[2][2], g_world[2][3]).xyzx.xyz).xxxx)).x;
                    r1.x = asuint((sqrt(asfloat(r1.xxxx)))).x;
                    r2.xz = asuint((v0.xxyx)).xz;
                    r2.yw = asuint((float4(0.0f, 1.0f, 0.0f, 1.0f))).yw;
                    r0.yw = asuint((float4(g_world[3][0], g_world[3][1], g_world[3][2], g_world[3][3]).xxxy)).yw;
                    r3.x = asuint((dot(asfloat(r2.xyxx).xy, asfloat(r0.xyxx).xy).xxxx)).x;
                    r3.y = asuint((dot(asfloat(r2.zwzz).xy, asfloat(r0.zwzz).xy).xxxx)).y;
                    r2.x = asuint((v0.zzzz)).x;
                    r2.y = asuint(((1.0f).xxxx)).y;
                    r1.y = asuint((float4(g_world[3][0], g_world[3][1], g_world[3][2], g_world[3][3]).zzzz)).y;
                    r3.z = asuint((dot(asfloat(r2.xyxx).xy, asfloat(r1.xyxx).xy).xxxx)).z;
                    r1.y = (asuint(v1.xxxx) >> ((8u).xxxx & 31u)).y;
                    r1.z = (asuint(v1.xxxx) >> ((16u).xxxx & 31u)).z;
                    r0.yw = (r1.yyyz & uint4(0u, 255u, 0u, 255u)).yw;
                    r2.yz = asuint((float4(r0.yywy))).yz;
                    r0.y = (asuint(v1.xxxx) & (255u).xxxx).y;
                    r2.x = asuint((float4(r0.yyyy))).x;
                    precise float4 fxo_shader_fxo_precise_1564 = mad(asfloat(r2.xxyz), float4(0.0f, 0.007874016f, 0.007874016f, 0.007874016f), float4(0.0f, -1.0f, -1.0f, -1.0f));
                    r1.yzw = asuint((fxo_shader_fxo_precise_1564)).yzw;
                    precise float4 fxo_shader_fxo_precise_1731 = asfloat(r0.zzzx) * asfloat(r1.zzzy);
                    r0.yw = asuint((fxo_shader_fxo_precise_1731)).yw;
                    precise float4 fxo_shader_fxo_precise_1851 = asfloat(r1.xxxx) * asfloat(r1.wwww);
                    r0.z = asuint((fxo_shader_fxo_precise_1851)).z;
                    r0.x = asuint((dot(asfloat(r0.yzwy).xyz, asfloat(r0.yzwy).xyz).xxxx)).x;
                    r0.x = asuint((rsqrt(asfloat(r0.xxxx)))).x;
                    precise float4 fxo_shader_fxo_precise_2094 = asfloat(r0.xxxx) * asfloat(r0.yyzw);
                    r0.yzw = asuint((fxo_shader_fxo_precise_2094)).yzw;
                    precise float4 fxo_shader_fxo_precise_2216 = asfloat(r3.yyyy) * float4(g_viewProjMat[1][0], g_viewProjMat[1][1], g_viewProjMat[1][2], g_viewProjMat[1][3]).xyzw;
                    r1.xyzw = asuint((fxo_shader_fxo_precise_2216)).xyzw;
                    precise float4 fxo_shader_fxo_precise_2419 = mad(asfloat(r3.xxxx), float4(g_viewProjMat[0][0], g_viewProjMat[0][1], g_viewProjMat[0][2], g_viewProjMat[0][3]).xyzw, asfloat(r1.xyzw));
                    r1.xyzw = asuint((fxo_shader_fxo_precise_2419)).xyzw;
                    precise float4 fxo_shader_fxo_precise_2644 = mad(asfloat(r3.zzzz), float4(g_viewProjMat[2][0], g_viewProjMat[2][1], g_viewProjMat[2][2], g_viewProjMat[2][3]).xyzw, asfloat(r1.xyzw));
                    r1.xyzw = asuint((fxo_shader_fxo_precise_2644)).xyzw;
                    precise float4 fxo_shader_fxo_precise_2869 = asfloat(r1.xyzw) + float4(g_viewProjMat[3][0], g_viewProjMat[3][1], g_viewProjMat[3][2], g_viewProjMat[3][3]).xyzw;
                    r1.xyzw = asuint((fxo_shader_fxo_precise_2869)).xyzw;
                    precise float4 fxo_shader_fxo_precise_3072 = asfloat(r1.zzzz) + (-float4(diffuseUVSpeedAlphaOffset.x, diffuseUVSpeedAlphaOffset.y, diffuseUVSpeedAlphaOffset.z, diffuseUVSpeedAlphaOffset.w).wwww);
                    o0.z = (fxo_shader_fxo_precise_3072).z;
                    precise float4 fxo_shader_fxo_precise_3296 = mad(float4(g_time.x, g_time.y, g_time.z, g_time.w).xxxx, float4(distortion_UV_Speed_Amount.x, distortion_UV_Speed_Amount.y, distortion_UV_Speed_Amount.z, distortion_UV_Speed_Amount.w).xyxx, v3.xyxx);
                    o2.xy = (fxo_shader_fxo_precise_3296).xy;
                    precise float4 fxo_shader_fxo_precise_3571 = mad(float4(g_time.x, g_time.y, g_time.z, g_time.w).xxxx, float4(diffuseUVSpeedAlphaOffset.x, diffuseUVSpeedAlphaOffset.y, diffuseUVSpeedAlphaOffset.z, diffuseUVSpeedAlphaOffset.w).xyxx, v3.xyxx);
                    r2.xy = asuint((fxo_shader_fxo_precise_3571)).xy;
                    precise float4 fxo_shader_fxo_precise_3850 = (-v2.wwww) + float4(diffuseUVSpeedAlphaOffset.x, diffuseUVSpeedAlphaOffset.y, diffuseUVSpeedAlphaOffset.z, diffuseUVSpeedAlphaOffset.w).zzzz;
                    r1.z = asuint((fxo_shader_fxo_precise_3850)).z;
                    precise float4 fxo_shader_fxo_precise_4073 = abs(asfloat(r1.zzzz)) * float4(distortion_UV_Speed_Amount.x, distortion_UV_Speed_Amount.y, distortion_UV_Speed_Amount.z, distortion_UV_Speed_Amount.w).zzzw;
                    r2.zw = asuint((fxo_shader_fxo_precise_4073)).zw;
                    precise float4 fxo_shader_fxo_precise_4313 = mad(asfloat(r2.zwzz), float4(0.5f, 0.5f, 0.0f, 0.0f), asfloat(r2.xyxx));
                    o1.xy = (fxo_shader_fxo_precise_4313).xy;
                    o1.zw = ((-asfloat(r2.zzzw))).zw;
                    precise float4 fxo_shader_fxo_precise_4499 = float4(g_HDRParams.x, g_HDRParams.y, g_HDRParams.z, g_HDRParams.w).yyyy * float4(g_sunLight.m_color.x, g_sunLight.m_color.y, g_sunLight.m_color.z, g_sunLight.m_color.w).xyzx;
                    r2.xyz = asuint((fxo_shader_fxo_precise_4499)).xyz;
                    r0.x = asuint(((1.0f).xxxx)).x;
                    r4.x = asuint((dot(float4(g_sh9[0].x, g_sh9[0].y, g_sh9[0].z, g_sh9[0].w).xyzw.xyzw, asfloat(r0.xyzw).xyzw).xxxx)).x;
                    r4.y = asuint((dot(float4(g_sh9[1].x, g_sh9[1].y, g_sh9[1].z, g_sh9[1].w).xyzw.xyzw, asfloat(r0.xyzw).xyzw).xxxx)).y;
                    r4.z = asuint((dot(float4(g_sh9[2].x, g_sh9[2].y, g_sh9[2].z, g_sh9[2].w).xyzw.xyzw, asfloat(r0.xyzw).xyzw).xxxx)).z;
                    r0.xyz = asuint((max(asfloat(r4.xyzx), float4(1e-04f, 1e-04f, 1e-04f, 0.0f)))).xyz;
                    precise float4 fxo_shader_fxo_precise_5243 = asfloat(r0.xyzx) * float4(lightMultipliers.x, lightMultipliers.y, lightMultipliers.z, lightMultipliers.w).zzzz;
                    r0.xyz = asuint((fxo_shader_fxo_precise_5243)).xyz;
                    precise float4 fxo_shader_fxo_precise_5440 = mad(float4(lightMultipliers.x, lightMultipliers.y, lightMultipliers.z, lightMultipliers.w).yyyy, asfloat(r2.xyzx), asfloat(r0.xyzx));
                    r0.xyz = asuint((fxo_shader_fxo_precise_5440)).xyz;
                    precise float4 fxo_shader_fxo_precise_5659 = asfloat(r0.xyzx) + float4(selfIllumLight.x, selfIllumLight.y, selfIllumLight.z, g_visibilityTunnelCompensation).xyzx;
                    r0.xyz = asuint((fxo_shader_fxo_precise_5659)).xyz;
                    precise float4 fxo_shader_fxo_precise_5862 = asfloat(r0.xyzx) * v2.xyzx;
                    r0.xyz = asuint((fxo_shader_fxo_precise_5862)).xyz;
                    r0.w = asuint((v2.wwww)).w;
                    precise float4 fxo_shader_fxo_precise_6007 = asfloat(r0.xyzw) * float4(TintlColor.x, TintlColor.y, TintlColor.z, TintlColor.w).xyzw;
                    r0.xyzw = asuint((fxo_shader_fxo_precise_6007)).xyzw;
                    precise float4 fxo_shader_fxo_precise_6182 = asfloat(r0.xyzx) * float4(lightMultipliers.x, lightMultipliers.y, lightMultipliers.z, lightMultipliers.w).xxxx;
                    o3.xyz = (fxo_shader_fxo_precise_6182).xyz;
                    r0.x = asuint((asfloat((float4(0.0f, 0.0f, 0.0f, 0.0f) != float4(g_fogParams.m_colorEdgeFog.x, g_fogParams.m_colorEdgeFog.y, g_fogParams.m_colorEdgeFog.z, g_fogParams.m_colorEdgeFog.w).wwww) ? 0xffffffffu : 0u))).x;
                    precise float4 fxo_shader_fxo_precise_6591 = asfloat(r3.xzxz) + (-float4(g_fogParams.m_innerBB.x, g_fogParams.m_innerBB.y, g_fogParams.m_innerBB.z, g_fogParams.m_innerBB.w).xyzw);
                    r2.xyzw = asuint((fxo_shader_fxo_precise_6591)).xyzw;
                    precise float4 fxo_shader_fxo_precise_6813 = saturate(asfloat(r2.xyzw) * float4(g_fogParams.m_outerBB.x, g_fogParams.m_outerBB.y, g_fogParams.m_outerBB.z, g_fogParams.m_outerBB.w).xyzw);
                    r2.xyzw = asuint((fxo_shader_fxo_precise_6813)).xyzw;
                    r0.yz = asuint((max(asfloat(r2.yywy), asfloat(r2.xxzx)))).yz;
                    r0.y = asuint((max(asfloat(r0.zzzz), asfloat(r0.yyyy)))).y;
                    precise float4 fxo_shader_fxo_precise_7172 = mad((-asfloat(r3.yyyy)), (0.001f).xxxx, float4(g_fogParams.m_scatterStartEnabled.x, g_fogParams.m_scatterStartEnabled.y, g_fogParams.m_scatterStartEnabled.z, g_fogParams.m_scatterStartEnabled.w).zzzz);
                    r0.z = asuint((fxo_shader_fxo_precise_7172)).z;
                    precise float4 fxo_shader_fxo_precise_7453 = saturate(asfloat(r0.zzzz) * float4(g_fogParams.m_scatterStartEnabled.x, g_fogParams.m_scatterStartEnabled.y, g_fogParams.m_scatterStartEnabled.z, g_fogParams.m_scatterStartEnabled.w).wwww);
                    r0.z = asuint((fxo_shader_fxo_precise_7453)).z;
                    precise float4 fxo_shader_fxo_precise_7724 = asfloat(r0.zzzz) * asfloat(r0.yyyy);
                    r0.y = asuint((fxo_shader_fxo_precise_7724)).y;
                    r0.x = (r0.yyyy & r0.xxxx).x;
                    r0.y = asuint((max(float4(g_fogParams.m_scatterColorSunExp.x, g_fogParams.m_scatterColorSunExp.y, g_fogParams.m_scatterColorSunExp.z, g_fogParams.m_scatterColorSunExp.w).wwww, (1e-04f).xxxx))).y;
                    precise float4 fxo_shader_fxo_precise_8074 = asfloat(r3.xyzx) + (-float4(g_cameraPos.x, g_cameraPos.y, g_cameraPos.z, g_cameraPos.w).xyzx);
                    r2.xyz = asuint((fxo_shader_fxo_precise_8074)).xyz;
                    r0.z = asuint((dot(asfloat(r2.xyzx).xyz, asfloat(r2.xyzx).xyz).xxxx)).z;
                    r1.z = asuint((rsqrt(asfloat(r0.zzzz)))).z;
                    precise float4 fxo_shader_fxo_precise_8379 = asfloat(r1.zzzz) * asfloat(r2.xxyz);
                    r2.xzw = asuint((fxo_shader_fxo_precise_8379)).xzw;
                    r3.w = asuint((asfloat(((0.001f).xxxx < abs(asfloat(r2.yyyy))) ? 0xffffffffu : 0u))).w;
                    r2.y = asuint((asuint(asfloat(r3.wwww)) != 0u ? asfloat(r2.yyyy) : (0.001f).xxxx)).y;
                    precise float4 fxo_shader_fxo_precise_8679 = asfloat(r2.yyyy) * float4(g_fogParams.m_densityHeightFalloffDistance.x, g_fogParams.m_densityHeightFalloffDistance.y, g_fogParams.m_densityHeightFalloffDistance.z, g_fogParams.m_densityHeightFalloffDistance.w).yyyy;
                    r2.y = asuint((fxo_shader_fxo_precise_8679)).y;
                    r3.w = asuint((exp2((-asfloat(r2.yyyy))))).w;
                    precise float4 fxo_shader_fxo_precise_9026 = (-asfloat(r3.wwww)) + (1.0f).xxxx;
                    r3.w = asuint((fxo_shader_fxo_precise_9026)).w;
                    precise float4 fxo_shader_fxo_precise_9142 = asfloat(r3.wwww) * float4(g_fogParamsView.x, g_fogParamsView.y, g_fogParamsView.z, g_fogParamsView.w).xxxx;
                    r3.w = asuint((fxo_shader_fxo_precise_9142)).w;
                    precise float4 fxo_shader_fxo_precise_9331 = asfloat(r3.wwww) / asfloat(r2.yyyy);
                    r2.y = asuint((fxo_shader_fxo_precise_9331)).y;
                    precise float4 fxo_shader_fxo_precise_9449 = mad(asfloat(r0.zzzz), asfloat(r1.zzzz), (-float4(g_fogParams.m_densityHeightFalloffDistance.x, g_fogParams.m_densityHeightFalloffDistance.y, g_fogParams.m_densityHeightFalloffDistance.z, g_fogParams.m_densityHeightFalloffDistance.w).zzzz));
                    r3.w = asuint((fxo_shader_fxo_precise_9449)).w;
                    r3.w = asuint((max(asfloat(r3.wwww), (0.0f).xxxx))).w;
                    precise float4 fxo_shader_fxo_precise_9830 = asfloat(r2.yyyy) * asfloat(r3.wwww);
                    r3.w = asuint((fxo_shader_fxo_precise_9830)).w;
                }
            }
            else {
                if (fxo_selection0 == true) {

                    v0.xyzw = input.position0;
                    v1.x = asfloat(input.normal0);
                    v2.xyzw = input.color0;
                    v3.xy = input.texcoord0;

                    r0.x = asuint((dot(float4(g_world[0][0], g_world[0][1], g_world[0][2], g_world[0][3]).xyzx.xyz, float4(g_world[0][0], g_world[0][1], g_world[0][2], g_world[0][3]).xyzx.xyz).xxxx)).x;
                    r0.x = asuint((sqrt(asfloat(r0.xxxx)))).x;
                    r1.x = asuint((dot(float4(g_world[1][0], g_world[1][1], g_world[1][2], g_world[1][3]).xyzx.xyz, float4(g_world[1][0], g_world[1][1], g_world[1][2], g_world[1][3]).xyzx.xyz).xxxx)).x;
                    r0.z = asuint((sqrt(asfloat(r1.xxxx)))).z;
                    r1.x = asuint((dot(float4(g_world[2][0], g_world[2][1], g_world[2][2], g_world[2][3]).xyzx.xyz, float4(g_world[2][0], g_world[2][1], g_world[2][2], g_world[2][3]).xyzx.xyz).xxxx)).x;
                    r1.x = asuint((sqrt(asfloat(r1.xxxx)))).x;
                    r2.xz = asuint((v0.xxyx)).xz;
                    r2.yw = asuint((float4(0.0f, 1.0f, 0.0f, 1.0f))).yw;
                    r0.yw = asuint((float4(g_world[3][0], g_world[3][1], g_world[3][2], g_world[3][3]).xxxy)).yw;
                    r3.x = asuint((dot(asfloat(r2.xyxx).xy, asfloat(r0.xyxx).xy).xxxx)).x;
                    r3.y = asuint((dot(asfloat(r2.zwzz).xy, asfloat(r0.zwzz).xy).xxxx)).y;
                    r2.x = asuint((v0.zzzz)).x;
                    r2.y = asuint(((1.0f).xxxx)).y;
                    r1.y = asuint((float4(g_world[3][0], g_world[3][1], g_world[3][2], g_world[3][3]).zzzz)).y;
                    r3.z = asuint((dot(asfloat(r2.xyxx).xy, asfloat(r1.xyxx).xy).xxxx)).z;
                    r1.y = (asuint(v1.xxxx) >> ((8u).xxxx & 31u)).y;
                    r1.z = (asuint(v1.xxxx) >> ((16u).xxxx & 31u)).z;
                    r0.yw = (r1.yyyz & uint4(0u, 255u, 0u, 255u)).yw;
                    r2.yz = asuint((float4(r0.yywy))).yz;
                    r0.y = (asuint(v1.xxxx) & (255u).xxxx).y;
                    r2.x = asuint((float4(r0.yyyy))).x;
                    precise float4 fxo_shader_fxo_precise_1564 = mad(asfloat(r2.xxyz), float4(0.0f, 0.007874016f, 0.007874016f, 0.007874016f), float4(0.0f, -1.0f, -1.0f, -1.0f));
                    r1.yzw = asuint((fxo_shader_fxo_precise_1564)).yzw;
                    precise float4 fxo_shader_fxo_precise_1731 = asfloat(r0.xzxx) * asfloat(r1.yzyy);
                    r0.xy = asuint((fxo_shader_fxo_precise_1731)).xy;
                    precise float4 fxo_shader_fxo_precise_1851 = asfloat(r1.xxxx) * asfloat(r1.wwww);
                    r0.z = asuint((fxo_shader_fxo_precise_1851)).z;
                    r0.w = asuint((dot(asfloat(r0.xyzx).xyz, asfloat(r0.xyzx).xyz).xxxx)).w;
                    r0.w = asuint((rsqrt(asfloat(r0.wwww)))).w;
                    precise float4 fxo_shader_fxo_precise_2094 = asfloat(r0.wwww) * asfloat(r0.xyzx);
                    r0.xyz = asuint((fxo_shader_fxo_precise_2094)).xyz;
                    precise float4 fxo_shader_fxo_precise_2216 = asfloat(r3.yyyy) * float4(g_viewProjMat[1][0], g_viewProjMat[1][1], g_viewProjMat[1][2], g_viewProjMat[1][3]).xyzw;
                    r1.xyzw = asuint((fxo_shader_fxo_precise_2216)).xyzw;
                    precise float4 fxo_shader_fxo_precise_2419 = mad(asfloat(r3.xxxx), float4(g_viewProjMat[0][0], g_viewProjMat[0][1], g_viewProjMat[0][2], g_viewProjMat[0][3]).xyzw, asfloat(r1.xyzw));
                    r1.xyzw = asuint((fxo_shader_fxo_precise_2419)).xyzw;
                    precise float4 fxo_shader_fxo_precise_2644 = mad(asfloat(r3.zzzz), float4(g_viewProjMat[2][0], g_viewProjMat[2][1], g_viewProjMat[2][2], g_viewProjMat[2][3]).xyzw, asfloat(r1.xyzw));
                    r1.xyzw = asuint((fxo_shader_fxo_precise_2644)).xyzw;
                    precise float4 fxo_shader_fxo_precise_2869 = asfloat(r1.xyzw) + float4(g_viewProjMat[3][0], g_viewProjMat[3][1], g_viewProjMat[3][2], g_viewProjMat[3][3]).xyzw;
                    r1.xyzw = asuint((fxo_shader_fxo_precise_2869)).xyzw;
                    precise float4 fxo_shader_fxo_precise_3072 = asfloat(r1.zzzz) + (-float4(diffuseUVSpeedAlphaOffset.x, diffuseUVSpeedAlphaOffset.y, diffuseUVSpeedAlphaOffset.z, diffuseUVSpeedAlphaOffset.w).wwww);
                    o0.z = (fxo_shader_fxo_precise_3072).z;
                    precise float4 fxo_shader_fxo_precise_3296 = (-asfloat(r3.xyzx)) + float4(g_cameraPos.x, g_cameraPos.y, g_cameraPos.z, g_cameraPos.w).xyzx;
                    r2.xyz = asuint((fxo_shader_fxo_precise_3296)).xyz;
                    r0.w = asuint((dot(asfloat(r2.xyzx).xyz, asfloat(r2.xyzx).xyz).xxxx)).w;
                    r0.w = asuint((rsqrt(asfloat(r0.wwww)))).w;
                    precise float4 fxo_shader_fxo_precise_3601 = asfloat(r0.wwww) * asfloat(r2.xyzx);
                    r2.xyz = asuint((fxo_shader_fxo_precise_3601)).xyz;
                    r0.x = asuint((dot(asfloat(r2.xyzx).xyz, asfloat(r0.xyzx).xyz).xxxx)).x;
                    precise float4 fxo_shader_fxo_precise_3800 = (-abs(asfloat(r0.xxxx))) + (1.0f).xxxx;
                    r0.x = asuint((fxo_shader_fxo_precise_3800)).x;
                    r0.x = asuint((log2(asfloat(r0.xxxx)))).x;
                    precise float4 fxo_shader_fxo_precise_3968 = asfloat(r0.xxxx) * float4(alphaFadeAmountFresnel.x, alphaFadeAmountFresnel.y, alphaFadeAmountFresnel.z, alphaFadeAmountFresnel.w).zzzz;
                    r0.x = asuint((fxo_shader_fxo_precise_3968)).x;
                    r0.x = asuint((exp2(asfloat(r0.xxxx)))).x;
                    precise float4 fxo_shader_fxo_precise_4232 = (-v2.xyzx) + float4(FreshnelColor.x, FreshnelColor.y, FreshnelColor.z, FreshnelColor.w).xyzx;
                    r2.xyz = asuint((fxo_shader_fxo_precise_4232)).xyz;
                    precise float4 fxo_shader_fxo_precise_4411 = mad((-v2.wwww), float4(alphaFadeAmountFresnel.x, alphaFadeAmountFresnel.y, alphaFadeAmountFresnel.z, alphaFadeAmountFresnel.w).wwww, (-v2.wwww));
                    r2.w = asuint((fxo_shader_fxo_precise_4411)).w;
                    precise float4 fxo_shader_fxo_precise_4638 = mad(asfloat(r0.xxxx), asfloat(r2.xyzw), v2.xyzw);
                    r0.xyzw = asuint((fxo_shader_fxo_precise_4638)).xyzw;
                    precise float4 fxo_shader_fxo_precise_4775 = mad(float4(g_time.x, g_time.y, g_time.z, g_time.w).xxxx, float4(distortion_UV_Speed_Amount.x, distortion_UV_Speed_Amount.y, distortion_UV_Speed_Amount.z, distortion_UV_Speed_Amount.w).xyxx, v3.xyxx);
                    o2.xy = (fxo_shader_fxo_precise_4775).xy;
                    precise float4 fxo_shader_fxo_precise_5050 = mad(float4(g_time.x, g_time.y, g_time.z, g_time.w).xxxx, float4(diffuseUVSpeedAlphaOffset.x, diffuseUVSpeedAlphaOffset.y, diffuseUVSpeedAlphaOffset.z, diffuseUVSpeedAlphaOffset.w).xyxx, v3.xyxx);
                    r2.xy = asuint((fxo_shader_fxo_precise_5050)).xy;
                    precise float4 fxo_shader_fxo_precise_5329 = (-asfloat(r0.wwww)) + float4(diffuseUVSpeedAlphaOffset.x, diffuseUVSpeedAlphaOffset.y, diffuseUVSpeedAlphaOffset.z, diffuseUVSpeedAlphaOffset.w).zzzz;
                    r1.z = asuint((fxo_shader_fxo_precise_5329)).z;
                    precise float4 fxo_shader_fxo_precise_5561 = abs(asfloat(r1.zzzz)) * float4(distortion_UV_Speed_Amount.x, distortion_UV_Speed_Amount.y, distortion_UV_Speed_Amount.z, distortion_UV_Speed_Amount.w).zzzw;
                    r2.zw = asuint((fxo_shader_fxo_precise_5561)).zw;
                    precise float4 fxo_shader_fxo_precise_5801 = mad(asfloat(r2.zwzz), float4(0.5f, 0.5f, 0.0f, 0.0f), asfloat(r2.xyxx));
                    o1.xy = (fxo_shader_fxo_precise_5801).xy;
                    o1.zw = ((-asfloat(r2.zzzw))).zw;
                    precise float4 fxo_shader_fxo_precise_5987 = asfloat(r0.xyzw) * float4(TintlColor.x, TintlColor.y, TintlColor.z, TintlColor.w).xyzw;
                    r0.xyzw = asuint((fxo_shader_fxo_precise_5987)).xyzw;
                    precise float4 fxo_shader_fxo_precise_6162 = asfloat(r0.xyzx) * float4(lightMultipliers.x, lightMultipliers.y, lightMultipliers.z, lightMultipliers.w).xxxx;
                    o3.xyz = (fxo_shader_fxo_precise_6162).xyz;
                    r0.x = asuint((asfloat((float4(0.0f, 0.0f, 0.0f, 0.0f) != float4(g_fogParams.m_colorEdgeFog.x, g_fogParams.m_colorEdgeFog.y, g_fogParams.m_colorEdgeFog.z, g_fogParams.m_colorEdgeFog.w).wwww) ? 0xffffffffu : 0u))).x;
                    precise float4 fxo_shader_fxo_precise_6571 = asfloat(r3.xzxz) + (-float4(g_fogParams.m_innerBB.x, g_fogParams.m_innerBB.y, g_fogParams.m_innerBB.z, g_fogParams.m_innerBB.w).xyzw);
                    r2.xyzw = asuint((fxo_shader_fxo_precise_6571)).xyzw;
                    precise float4 fxo_shader_fxo_precise_6793 = saturate(asfloat(r2.xyzw) * float4(g_fogParams.m_outerBB.x, g_fogParams.m_outerBB.y, g_fogParams.m_outerBB.z, g_fogParams.m_outerBB.w).xyzw);
                    r2.xyzw = asuint((fxo_shader_fxo_precise_6793)).xyzw;
                    r0.yz = asuint((max(asfloat(r2.yywy), asfloat(r2.xxzx)))).yz;
                    r0.y = asuint((max(asfloat(r0.zzzz), asfloat(r0.yyyy)))).y;
                    precise float4 fxo_shader_fxo_precise_7152 = mad((-asfloat(r3.yyyy)), (0.001f).xxxx, float4(g_fogParams.m_scatterStartEnabled.x, g_fogParams.m_scatterStartEnabled.y, g_fogParams.m_scatterStartEnabled.z, g_fogParams.m_scatterStartEnabled.w).zzzz);
                    r0.z = asuint((fxo_shader_fxo_precise_7152)).z;
                    precise float4 fxo_shader_fxo_precise_7433 = saturate(asfloat(r0.zzzz) * float4(g_fogParams.m_scatterStartEnabled.x, g_fogParams.m_scatterStartEnabled.y, g_fogParams.m_scatterStartEnabled.z, g_fogParams.m_scatterStartEnabled.w).wwww);
                    r0.z = asuint((fxo_shader_fxo_precise_7433)).z;
                    precise float4 fxo_shader_fxo_precise_7704 = asfloat(r0.zzzz) * asfloat(r0.yyyy);
                    r0.y = asuint((fxo_shader_fxo_precise_7704)).y;
                    r0.x = (r0.yyyy & r0.xxxx).x;
                    r0.y = asuint((max(float4(g_fogParams.m_scatterColorSunExp.x, g_fogParams.m_scatterColorSunExp.y, g_fogParams.m_scatterColorSunExp.z, g_fogParams.m_scatterColorSunExp.w).wwww, (1e-04f).xxxx))).y;
                    precise float4 fxo_shader_fxo_precise_8054 = asfloat(r3.xyzx) + (-float4(g_cameraPos.x, g_cameraPos.y, g_cameraPos.z, g_cameraPos.w).xyzx);
                    r2.xyz = asuint((fxo_shader_fxo_precise_8054)).xyz;
                    r0.z = asuint((dot(asfloat(r2.xyzx).xyz, asfloat(r2.xyzx).xyz).xxxx)).z;
                    r1.z = asuint((rsqrt(asfloat(r0.zzzz)))).z;
                    precise float4 fxo_shader_fxo_precise_8359 = asfloat(r1.zzzz) * asfloat(r2.xxyz);
                    r2.xzw = asuint((fxo_shader_fxo_precise_8359)).xzw;
                }
                else {

                    v0.xyzw = input.position0;
                    v1.x = asfloat(input.normal0);
                    v2.xyzw = input.color0;
                    v3.xy = input.texcoord0;

                    r0.x = asuint((dot(float4(g_world[0][0], g_world[0][1], g_world[0][2], g_world[0][3]).xyzx.xyz, float4(g_world[0][0], g_world[0][1], g_world[0][2], g_world[0][3]).xyzx.xyz).xxxx)).x;
                    r0.x = asuint((sqrt(asfloat(r0.xxxx)))).x;
                    r1.x = asuint((dot(float4(g_world[1][0], g_world[1][1], g_world[1][2], g_world[1][3]).xyzx.xyz, float4(g_world[1][0], g_world[1][1], g_world[1][2], g_world[1][3]).xyzx.xyz).xxxx)).x;
                    r0.z = asuint((sqrt(asfloat(r1.xxxx)))).z;
                    r1.x = asuint((dot(float4(g_world[2][0], g_world[2][1], g_world[2][2], g_world[2][3]).xyzx.xyz, float4(g_world[2][0], g_world[2][1], g_world[2][2], g_world[2][3]).xyzx.xyz).xxxx)).x;
                    r1.x = asuint((sqrt(asfloat(r1.xxxx)))).x;
                    r2.xz = asuint((v0.xxyx)).xz;
                    r2.yw = asuint((float4(0.0f, 1.0f, 0.0f, 1.0f))).yw;
                    r0.yw = asuint((float4(g_world[3][0], g_world[3][1], g_world[3][2], g_world[3][3]).xxxy)).yw;
                    r3.x = asuint((dot(asfloat(r2.xyxx).xy, asfloat(r0.xyxx).xy).xxxx)).x;
                    r3.y = asuint((dot(asfloat(r2.zwzz).xy, asfloat(r0.zwzz).xy).xxxx)).y;
                    r0.x = asuint((v0.zzzz)).x;
                    r0.y = asuint(((1.0f).xxxx)).y;
                    r1.y = asuint((float4(g_world[3][0], g_world[3][1], g_world[3][2], g_world[3][3]).zzzz)).y;
                    r3.z = asuint((dot(asfloat(r0.xyxx).xy, asfloat(r1.xyxx).xy).xxxx)).z;
                    precise float4 fxo_shader_fxo_precise_1275 = asfloat(r3.yyyy) * float4(g_viewProjMat[1][0], g_viewProjMat[1][1], g_viewProjMat[1][2], g_viewProjMat[1][3]).xyzw;
                    r0.xyzw = asuint((fxo_shader_fxo_precise_1275)).xyzw;
                    precise float4 fxo_shader_fxo_precise_1478 = mad(asfloat(r3.xxxx), float4(g_viewProjMat[0][0], g_viewProjMat[0][1], g_viewProjMat[0][2], g_viewProjMat[0][3]).xyzw, asfloat(r0.xyzw));
                    r0.xyzw = asuint((fxo_shader_fxo_precise_1478)).xyzw;
                    precise float4 fxo_shader_fxo_precise_1703 = mad(asfloat(r3.zzzz), float4(g_viewProjMat[2][0], g_viewProjMat[2][1], g_viewProjMat[2][2], g_viewProjMat[2][3]).xyzw, asfloat(r0.xyzw));
                    r0.xyzw = asuint((fxo_shader_fxo_precise_1703)).xyzw;
                    precise float4 fxo_shader_fxo_precise_1928 = asfloat(r0.xyzw) + float4(g_viewProjMat[3][0], g_viewProjMat[3][1], g_viewProjMat[3][2], g_viewProjMat[3][3]).xyzw;
                    r0.xyzw = asuint((fxo_shader_fxo_precise_1928)).xyzw;
                    precise float4 fxo_shader_fxo_precise_2131 = asfloat(r0.zzzz) + (-float4(diffuseUVSpeedAlphaOffset.x, diffuseUVSpeedAlphaOffset.y, diffuseUVSpeedAlphaOffset.z, diffuseUVSpeedAlphaOffset.w).wwww);
                    o0.z = (fxo_shader_fxo_precise_2131).z;
                    precise float4 fxo_shader_fxo_precise_2355 = mad(float4(g_time.x, g_time.y, g_time.z, g_time.w).xxxx, float4(distortion_UV_Speed_Amount.x, distortion_UV_Speed_Amount.y, distortion_UV_Speed_Amount.z, distortion_UV_Speed_Amount.w).xyxx, v3.xyxx);
                    o2.xy = (fxo_shader_fxo_precise_2355).xy;
                    precise float4 fxo_shader_fxo_precise_2630 = mad(float4(g_time.x, g_time.y, g_time.z, g_time.w).xxxx, float4(diffuseUVSpeedAlphaOffset.x, diffuseUVSpeedAlphaOffset.y, diffuseUVSpeedAlphaOffset.z, diffuseUVSpeedAlphaOffset.w).xyxx, v3.xyxx);
                    r1.xy = asuint((fxo_shader_fxo_precise_2630)).xy;
                    precise float4 fxo_shader_fxo_precise_2909 = (-v2.wwww) + float4(diffuseUVSpeedAlphaOffset.x, diffuseUVSpeedAlphaOffset.y, diffuseUVSpeedAlphaOffset.z, diffuseUVSpeedAlphaOffset.w).zzzz;
                    r0.z = asuint((fxo_shader_fxo_precise_2909)).z;
                    precise float4 fxo_shader_fxo_precise_3132 = abs(asfloat(r0.zzzz)) * float4(distortion_UV_Speed_Amount.x, distortion_UV_Speed_Amount.y, distortion_UV_Speed_Amount.z, distortion_UV_Speed_Amount.w).zzzw;
                    r1.zw = asuint((fxo_shader_fxo_precise_3132)).zw;
                    precise float4 fxo_shader_fxo_precise_3372 = mad(asfloat(r1.zwzz), float4(0.5f, 0.5f, 0.0f, 0.0f), asfloat(r1.xyxx));
                    o1.xy = (fxo_shader_fxo_precise_3372).xy;
                    o1.zw = ((-asfloat(r1.zzzw))).zw;
                    precise float4 fxo_shader_fxo_precise_3554 = v2.xyzw * float4(TintlColor.x, TintlColor.y, TintlColor.z, TintlColor.w).xyzw;
                    r1.xyzw = asuint((fxo_shader_fxo_precise_3554)).xyzw;
                    precise float4 fxo_shader_fxo_precise_3720 = asfloat(r1.xyzx) * float4(lightMultipliers.x, lightMultipliers.y, lightMultipliers.z, lightMultipliers.w).xxxx;
                    o3.xyz = (fxo_shader_fxo_precise_3720).xyz;
                    r0.z = asuint((asfloat((float4(0.0f, 0.0f, 0.0f, 0.0f) != float4(g_fogParams.m_colorEdgeFog.x, g_fogParams.m_colorEdgeFog.y, g_fogParams.m_colorEdgeFog.z, g_fogParams.m_colorEdgeFog.w).wwww) ? 0xffffffffu : 0u))).z;
                    precise float4 fxo_shader_fxo_precise_4128 = asfloat(r3.xzxz) + (-float4(g_fogParams.m_innerBB.x, g_fogParams.m_innerBB.y, g_fogParams.m_innerBB.z, g_fogParams.m_innerBB.w).xyzw);
                    r2.xyzw = asuint((fxo_shader_fxo_precise_4128)).xyzw;
                    precise float4 fxo_shader_fxo_precise_4350 = saturate(asfloat(r2.xyzw) * float4(g_fogParams.m_outerBB.x, g_fogParams.m_outerBB.y, g_fogParams.m_outerBB.z, g_fogParams.m_outerBB.w).xyzw);
                    r2.xyzw = asuint((fxo_shader_fxo_precise_4350)).xyzw;
                    r1.xy = asuint((max(asfloat(r2.ywyy), asfloat(r2.xzxx)))).xy;
                    r1.x = asuint((max(asfloat(r1.yyyy), asfloat(r1.xxxx)))).x;
                    precise float4 fxo_shader_fxo_precise_4709 = mad((-asfloat(r3.yyyy)), (0.001f).xxxx, float4(g_fogParams.m_scatterStartEnabled.x, g_fogParams.m_scatterStartEnabled.y, g_fogParams.m_scatterStartEnabled.z, g_fogParams.m_scatterStartEnabled.w).zzzz);
                    r1.y = asuint((fxo_shader_fxo_precise_4709)).y;
                    precise float4 fxo_shader_fxo_precise_4990 = saturate(asfloat(r1.yyyy) * float4(g_fogParams.m_scatterStartEnabled.x, g_fogParams.m_scatterStartEnabled.y, g_fogParams.m_scatterStartEnabled.z, g_fogParams.m_scatterStartEnabled.w).wwww);
                    r1.y = asuint((fxo_shader_fxo_precise_4990)).y;
                    precise float4 fxo_shader_fxo_precise_5261 = asfloat(r1.yyyy) * asfloat(r1.xxxx);
                    r1.x = asuint((fxo_shader_fxo_precise_5261)).x;
                    r0.z = (r0.zzzz & r1.xxxx).z;
                    r1.x = asuint((max(float4(g_fogParams.m_scatterColorSunExp.x, g_fogParams.m_scatterColorSunExp.y, g_fogParams.m_scatterColorSunExp.z, g_fogParams.m_scatterColorSunExp.w).wwww, (1e-04f).xxxx))).x;
                    precise float4 fxo_shader_fxo_precise_5611 = asfloat(r3.xyzx) + (-float4(g_cameraPos.x, g_cameraPos.y, g_cameraPos.z, g_cameraPos.w).xyzx);
                    r2.xyz = asuint((fxo_shader_fxo_precise_5611)).xyz;
                    r1.y = asuint((dot(asfloat(r2.xyzx).xyz, asfloat(r2.xyzx).xyz).xxxx)).y;
                    r1.z = asuint((rsqrt(asfloat(r1.yyyy)))).z;
                    precise float4 fxo_shader_fxo_precise_5916 = asfloat(r1.zzzz) * asfloat(r2.xxyz);
                    r2.xzw = asuint((fxo_shader_fxo_precise_5916)).xzw;
                    r3.w = asuint((asfloat(((0.001f).xxxx < abs(asfloat(r2.yyyy))) ? 0xffffffffu : 0u))).w;
                    r2.y = asuint((asuint(asfloat(r3.wwww)) != 0u ? asfloat(r2.yyyy) : (0.001f).xxxx)).y;
                    precise float4 fxo_shader_fxo_precise_6216 = asfloat(r2.yyyy) * float4(g_fogParams.m_densityHeightFalloffDistance.x, g_fogParams.m_densityHeightFalloffDistance.y, g_fogParams.m_densityHeightFalloffDistance.z, g_fogParams.m_densityHeightFalloffDistance.w).yyyy;
                    r2.y = asuint((fxo_shader_fxo_precise_6216)).y;
                    r3.w = asuint((exp2((-asfloat(r2.yyyy))))).w;
                    precise float4 fxo_shader_fxo_precise_6563 = (-asfloat(r3.wwww)) + (1.0f).xxxx;
                    r3.w = asuint((fxo_shader_fxo_precise_6563)).w;
                    precise float4 fxo_shader_fxo_precise_6679 = asfloat(r3.wwww) * float4(g_fogParamsView.x, g_fogParamsView.y, g_fogParamsView.z, g_fogParamsView.w).xxxx;
                    r3.w = asuint((fxo_shader_fxo_precise_6679)).w;
                }
            }
        }
    }
    else {
        if (fxo_selection2 == true) {
            if (fxo_selection1 == true) {
                if (fxo_selection0 == true) {
                    precise float4 fxo_shader_fxo_precise_11122 = asfloat(r0.xyzx) * float4(lightMultipliers.x, lightMultipliers.y, lightMultipliers.z, lightMultipliers.w).zzzz;
                    r0.xyz = asuint((fxo_shader_fxo_precise_11122)).xyz;
                    precise float4 fxo_shader_fxo_precise_11321 = mad(float4(lightMultipliers.x, lightMultipliers.y, lightMultipliers.z, lightMultipliers.w).yyyy, asfloat(r4.xyzx), asfloat(r0.xyzx));
                    r0.xyz = asuint((fxo_shader_fxo_precise_11321)).xyz;
                    precise float4 fxo_shader_fxo_precise_11542 = asfloat(r0.xyzx) + float4(selfIllumLight.x, selfIllumLight.y, selfIllumLight.z, g_visibilityTunnelCompensation).xyzx;
                    r0.xyz = asuint((fxo_shader_fxo_precise_11542)).xyz;
                    precise float4 fxo_shader_fxo_precise_11747 = asfloat(r0.xyzx) * asfloat(r2.xyzx);
                    r2.xyz = asuint((fxo_shader_fxo_precise_11747)).xyz;
                    precise float4 fxo_shader_fxo_precise_11871 = asfloat(r2.xyzw) * float4(TintlColor.x, TintlColor.y, TintlColor.z, TintlColor.w).xyzw;
                    r0.xyzw = asuint((fxo_shader_fxo_precise_11871)).xyzw;
                    precise float4 fxo_shader_fxo_precise_12048 = asfloat(r0.xyzx) * float4(lightMultipliers.x, lightMultipliers.y, lightMultipliers.z, lightMultipliers.w).xxxx;
                    o3.xyz = (fxo_shader_fxo_precise_12048).xyz;
                    r0.x = asuint((asfloat((float4(0.0f, 0.0f, 0.0f, 0.0f) != float4(g_fogParams.m_colorEdgeFog.x, g_fogParams.m_colorEdgeFog.y, g_fogParams.m_colorEdgeFog.z, g_fogParams.m_colorEdgeFog.w).wwww) ? 0xffffffffu : 0u))).x;
                    precise float4 fxo_shader_fxo_precise_12459 = asfloat(r3.xzxz) + (-float4(g_fogParams.m_innerBB.x, g_fogParams.m_innerBB.y, g_fogParams.m_innerBB.z, g_fogParams.m_innerBB.w).xyzw);
                    r2.xyzw = asuint((fxo_shader_fxo_precise_12459)).xyzw;
                    precise float4 fxo_shader_fxo_precise_12683 = saturate(asfloat(r2.xyzw) * float4(g_fogParams.m_outerBB.x, g_fogParams.m_outerBB.y, g_fogParams.m_outerBB.z, g_fogParams.m_outerBB.w).xyzw);
                    r2.xyzw = asuint((fxo_shader_fxo_precise_12683)).xyzw;
                    r0.yz = asuint((max(asfloat(r2.yywy), asfloat(r2.xxzx)))).yz;
                    r0.y = asuint((max(asfloat(r0.zzzz), asfloat(r0.yyyy)))).y;
                    precise float4 fxo_shader_fxo_precise_13044 = mad((-asfloat(r3.yyyy)), (0.001f).xxxx, float4(g_fogParams.m_scatterStartEnabled.x, g_fogParams.m_scatterStartEnabled.y, g_fogParams.m_scatterStartEnabled.z, g_fogParams.m_scatterStartEnabled.w).zzzz);
                    r0.z = asuint((fxo_shader_fxo_precise_13044)).z;
                    precise float4 fxo_shader_fxo_precise_13327 = saturate(asfloat(r0.zzzz) * float4(g_fogParams.m_scatterStartEnabled.x, g_fogParams.m_scatterStartEnabled.y, g_fogParams.m_scatterStartEnabled.z, g_fogParams.m_scatterStartEnabled.w).wwww);
                    r0.z = asuint((fxo_shader_fxo_precise_13327)).z;
                    precise float4 fxo_shader_fxo_precise_13600 = asfloat(r0.zzzz) * asfloat(r0.yyyy);
                    r0.y = asuint((fxo_shader_fxo_precise_13600)).y;
                    r0.x = (r0.yyyy & r0.xxxx).x;
                    r0.y = asuint((max(float4(g_fogParams.m_scatterColorSunExp.x, g_fogParams.m_scatterColorSunExp.y, g_fogParams.m_scatterColorSunExp.z, g_fogParams.m_scatterColorSunExp.w).wwww, (1e-04f).xxxx))).y;
                    precise float4 fxo_shader_fxo_precise_13952 = asfloat(r3.xyzx) + (-float4(g_cameraPos.x, g_cameraPos.y, g_cameraPos.z, g_cameraPos.w).xyzx);
                    r2.xyz = asuint((fxo_shader_fxo_precise_13952)).xyz;
                    r0.z = asuint((dot(asfloat(r2.xyzx).xyz, asfloat(r2.xyzx).xyz).xxxx)).z;
                    r1.z = asuint((rsqrt(asfloat(r0.zzzz)))).z;
                    precise float4 fxo_shader_fxo_precise_14259 = asfloat(r1.zzzz) * asfloat(r2.xxyz);
                    r2.xzw = asuint((fxo_shader_fxo_precise_14259)).xzw;
                }
                else {

                    v0.xyzw = input.position0;
                    v1.x = asfloat(input.normal0);
                    v2.xyzw = input.color0;
                    v3.xy = input.texcoord0;

                    r0.x = asuint((dot(float4(g_world[0][0], g_world[0][1], g_world[0][2], g_world[0][3]).xyzx.xyz, float4(g_world[0][0], g_world[0][1], g_world[0][2], g_world[0][3]).xyzx.xyz).xxxx)).x;
                    r0.x = asuint((sqrt(asfloat(r0.xxxx)))).x;
                    r1.x = asuint((dot(float4(g_world[1][0], g_world[1][1], g_world[1][2], g_world[1][3]).xyzx.xyz, float4(g_world[1][0], g_world[1][1], g_world[1][2], g_world[1][3]).xyzx.xyz).xxxx)).x;
                    r1.x = asuint((sqrt(asfloat(r1.xxxx)))).x;
                    r1.z = asuint((dot(float4(g_world[2][0], g_world[2][1], g_world[2][2], g_world[2][3]).xyzx.xyz, float4(g_world[2][0], g_world[2][1], g_world[2][2], g_world[2][3]).xyzx.xyz).xxxx)).z;
                    r0.z = asuint((sqrt(asfloat(r1.zzzz)))).z;
                    r2.xz = asuint((v0.xxzx)).xz;
                    r2.yw = asuint((float4(0.0f, 1.0f, 0.0f, 1.0f))).yw;
                    r0.yw = asuint((float4(g_world[3][0], g_world[3][1], g_world[3][2], g_world[3][3]).xxxz)).yw;
                    r3.x = asuint((dot(asfloat(r2.xyxx).xy, asfloat(r0.xyxx).xy).xxxx)).x;
                    r3.z = asuint((dot(asfloat(r2.zwzz).xy, asfloat(r0.zwzz).xy).xxxx)).z;
                    r0.yw = asuint((max(asfloat(r3.xxxz), float4(g_atlasDescHM.bound.x, g_atlasDescHM.bound.y, g_atlasDescHM.bound.z, g_atlasDescHM.bound.w).xxxy))).yw;
                    r0.yw = asuint((min(asfloat(r0.yyyw), float4(g_atlasDescHM.bound.x, g_atlasDescHM.bound.y, g_atlasDescHM.bound.z, g_atlasDescHM.bound.w).zzzw))).yw;
                    precise float4 fxo_shader_fxo_precise_1343 = asfloat(r0.yyyw) + (-float4(g_atlasDescHM.bound.x, g_atlasDescHM.bound.y, g_atlasDescHM.bound.z, g_atlasDescHM.bound.w).xxxy);
                    r0.yw = asuint((fxo_shader_fxo_precise_1343)).yw;
                    precise float4 fxo_shader_fxo_precise_1553 = asfloat(r0.yyyw) * float4(g_atlasDescHM.grid.x, g_atlasDescHM.grid.y, g_atlasDescHM.grid.z, g_atlasDescHM.grid.w).xxxy;
                    r1.zw = asuint((fxo_shader_fxo_precise_1553)).zw;
                    r1.zw = asuint((floor(asfloat(r1.zzzw)))).zw;
                    precise float4 fxo_shader_fxo_precise_1806 = float4(1.0f, 1.0f, 1.0f, 1.0f) / float4(g_atlasDescHM.grid.x, g_atlasDescHM.grid.y, g_atlasDescHM.grid.z, g_atlasDescHM.grid.w).zwzz;
                    r2.xy = asuint((fxo_shader_fxo_precise_1806)).xy;
                    precise float4 fxo_shader_fxo_precise_2019 = asfloat(r2.xyxx) + float4(-1.0f, -1.0f, 0.0f, 0.0f);
                    r2.xy = asuint((fxo_shader_fxo_precise_2019)).xy;
                    r1.zw = asuint((max(asfloat(r1.zzzw), float4(0.0f, 0.0f, 0.0f, 0.0f)))).zw;
                    r1.zw = asuint((min(asfloat(r2.xxxy), asfloat(r1.zzzw)))).zw;
                    precise float4 fxo_shader_fxo_precise_2297 = mad(asfloat(r0.yyyw), float4(g_atlasDescHM.grid.x, g_atlasDescHM.grid.y, g_atlasDescHM.grid.z, g_atlasDescHM.grid.w).xxxy, (-asfloat(r1.zzzw)));
                    r0.yw = asuint((fxo_shader_fxo_precise_2297)).yw;
                    precise float4 fxo_shader_fxo_precise_2525 = asfloat(r1.zzzw) + float4(0.0f, 0.0f, 0.5f, 0.5f);
                    r1.zw = asuint((fxo_shader_fxo_precise_2525)).zw;
                    precise float4 fxo_shader_fxo_precise_2659 = asfloat(r1.zzzw) * float4(g_atlasDescHM.grid.x, g_atlasDescHM.grid.y, g_atlasDescHM.grid.z, g_atlasDescHM.grid.w).zzzw;
                    r1.zw = asuint((fxo_shader_fxo_precise_2659)).zw;
                    r2.xyzw = asuint((tex2Dlod(atlasIndirectHMSampler, float4(asfloat(r1.zwzz).xy, 0.0f, (0.0f).xxxx.x)).xyzw)).xyzw;
                    precise float4 fxo_shader_fxo_precise_2980 = asfloat(r2.xxxx) * float4(g_atlasDescHM.grid.x, g_atlasDescHM.grid.y, g_atlasDescHM.grid.z, g_atlasDescHM.grid.w).zzzz;
                    r1.z = asuint((fxo_shader_fxo_precise_2980)).z;
                    r4.y = asuint((floor(asfloat(r1.zzzz)))).y;
                    precise float4 fxo_shader_fxo_precise_3229 = asfloat(r4.yyyy) / float4(g_atlasDescHM.grid.x, g_atlasDescHM.grid.y, g_atlasDescHM.grid.z, g_atlasDescHM.grid.w).zzzz;
                    r1.z = asuint((fxo_shader_fxo_precise_3229)).z;
                    precise float4 fxo_shader_fxo_precise_3430 = (-asfloat(r1.zzzz)) + asfloat(r2.xxxx);
                    r1.z = asuint((fxo_shader_fxo_precise_3430)).z;
                    r4.x = asuint((floor(asfloat(r1.zzzz)))).x;
                    precise float4 fxo_shader_fxo_precise_3599 = mad(asfloat(r4.xxxy), float4(g_atlasDescHM.tex.x, g_atlasDescHM.tex.y, g_atlasDescHM.tex.z, g_atlasDescHM.tex.w).zzzz, float4(g_atlasDescHM.tex.x, g_atlasDescHM.tex.y, g_atlasDescHM.tex.z, g_atlasDescHM.tex.w).wwww);
                    r1.zw = asuint((fxo_shader_fxo_precise_3599)).zw;
                    precise float4 fxo_shader_fxo_precise_3899 = asfloat(r1.zzzw) + float4(0.0f, 0.0f, 0.5f, 0.5f);
                    r1.zw = asuint((fxo_shader_fxo_precise_3899)).zw;
                    precise float4 fxo_shader_fxo_precise_4033 = asfloat(r1.zzzw) * float4(g_atlasDescHM.tex.x, g_atlasDescHM.tex.y, g_atlasDescHM.tex.z, g_atlasDescHM.tex.w).xxxy;
                    r1.zw = asuint((fxo_shader_fxo_precise_4033)).zw;
                    precise float4 fxo_shader_fxo_precise_4232 = asfloat(r4.xyxx) + float4(1.0f, 1.0f, 0.0f, 0.0f);
                    r2.xy = asuint((fxo_shader_fxo_precise_4232)).xy;
                    precise float4 fxo_shader_fxo_precise_4366 = mad(asfloat(r2.xyxx), float4(g_atlasDescHM.tex.x, g_atlasDescHM.tex.y, g_atlasDescHM.tex.z, g_atlasDescHM.tex.w).zzzz, (-float4(g_atlasDescHM.tex.x, g_atlasDescHM.tex.y, g_atlasDescHM.tex.z, g_atlasDescHM.tex.w).wwww));
                    r2.xy = asuint((fxo_shader_fxo_precise_4366)).xy;
                    precise float4 fxo_shader_fxo_precise_4669 = asfloat(r2.xyxx) + float4(-0.5f, -0.5f, 0.0f, 0.0f);
                    r2.xy = asuint((fxo_shader_fxo_precise_4669)).xy;
                    precise float4 fxo_shader_fxo_precise_4803 = mad(asfloat(r2.xyxx), float4(g_atlasDescHM.tex.x, g_atlasDescHM.tex.y, g_atlasDescHM.tex.z, g_atlasDescHM.tex.w).xyxx, (-asfloat(r1.zwzz)));
                    r2.xy = asuint((fxo_shader_fxo_precise_4803)).xy;
                    precise float4 fxo_shader_fxo_precise_5027 = mad(asfloat(r0.yyyw), asfloat(r2.xxxy), asfloat(r1.zzzw));
                    r0.yw = asuint((fxo_shader_fxo_precise_5027)).yw;
                    r2.xyzw = asuint((tex2Dlod(atlasTilesHMSampler, float4(asfloat(r0.ywyy).xy, 0.0f, (0.0f).xxxx.x)).xyzw)).xyzw;
                    precise float4 fxo_shader_fxo_precise_5284 = float4(g_world[3][0], g_world[3][1], g_world[3][2], g_world[3][3]).yyyy + float4(g_snapMinHeight, g_snapMaxHeight, 0.0f, 0.0f).xxxy;
                    r0.yw = asuint((fxo_shader_fxo_precise_5284)).yw;
                    r0.y = asuint((max(asfloat(r0.yyyy), asfloat(r2.xxxx)))).y;
                    r1.y = asuint((min(asfloat(r0.wwww), asfloat(r0.yyyy)))).y;
                    r2.x = asuint((v0.yyyy)).x;
                    r2.y = asuint(((1.0f).xxxx)).y;
                    r3.y = asuint((dot(asfloat(r2.xyxx).xy, asfloat(r1.xyxx).xy).xxxx)).y;
                    r1.y = (asuint(v1.xxxx) >> ((8u).xxxx & 31u)).y;
                    r1.z = (asuint(v1.xxxx) >> ((16u).xxxx & 31u)).z;
                    r0.yw = (r1.yyyz & uint4(0u, 255u, 0u, 255u)).yw;
                    r2.yz = asuint((float4(r0.yywy))).yz;
                    r0.y = (asuint(v1.xxxx) & (255u).xxxx).y;
                    r2.x = asuint((float4(r0.yyyy))).x;
                    precise float4 fxo_shader_fxo_precise_6060 = mad(asfloat(r2.xxyz), float4(0.0f, 0.007874016f, 0.007874016f, 0.007874016f), float4(0.0f, -1.0f, -1.0f, -1.0f));
                    r1.yzw = asuint((fxo_shader_fxo_precise_6060)).yzw;
                    precise float4 fxo_shader_fxo_precise_6232 = asfloat(r1.xxxx) * asfloat(r1.zzzz);
                    r2.y = asuint((fxo_shader_fxo_precise_6232)).y;
                    precise float4 fxo_shader_fxo_precise_6350 = asfloat(r0.zzzx) * asfloat(r1.wwwy);
                    r2.zw = asuint((fxo_shader_fxo_precise_6350)).zw;
                    r0.x = asuint((dot(asfloat(r2.yzwy).xyz, asfloat(r2.yzwy).xyz).xxxx)).x;
                    r0.x = asuint((rsqrt(asfloat(r0.xxxx)))).x;
                    precise float4 fxo_shader_fxo_precise_6595 = asfloat(r0.xxxx) * asfloat(r2.yyzw);
                    r0.yzw = asuint((fxo_shader_fxo_precise_6595)).yzw;
                    precise float4 fxo_shader_fxo_precise_6717 = asfloat(r3.yyyy) * float4(g_viewProjMat[1][0], g_viewProjMat[1][1], g_viewProjMat[1][2], g_viewProjMat[1][3]).xyzw;
                    r1.xyzw = asuint((fxo_shader_fxo_precise_6717)).xyzw;
                    precise float4 fxo_shader_fxo_precise_6920 = mad(asfloat(r3.xxxx), float4(g_viewProjMat[0][0], g_viewProjMat[0][1], g_viewProjMat[0][2], g_viewProjMat[0][3]).xyzw, asfloat(r1.xyzw));
                    r1.xyzw = asuint((fxo_shader_fxo_precise_6920)).xyzw;
                    precise float4 fxo_shader_fxo_precise_7145 = mad(asfloat(r3.zzzz), float4(g_viewProjMat[2][0], g_viewProjMat[2][1], g_viewProjMat[2][2], g_viewProjMat[2][3]).xyzw, asfloat(r1.xyzw));
                    r1.xyzw = asuint((fxo_shader_fxo_precise_7145)).xyzw;
                    precise float4 fxo_shader_fxo_precise_7370 = asfloat(r1.xyzw) + float4(g_viewProjMat[3][0], g_viewProjMat[3][1], g_viewProjMat[3][2], g_viewProjMat[3][3]).xyzw;
                    r1.xyzw = asuint((fxo_shader_fxo_precise_7370)).xyzw;
                    precise float4 fxo_shader_fxo_precise_7573 = asfloat(r1.zzzz) + (-float4(diffuseUVSpeedAlphaOffset.x, diffuseUVSpeedAlphaOffset.y, diffuseUVSpeedAlphaOffset.z, diffuseUVSpeedAlphaOffset.w).wwww);
                    o0.z = (fxo_shader_fxo_precise_7573).z;
                    precise float4 fxo_shader_fxo_precise_7797 = v3.xyxx + float4(distortion_UV_Speed_Amount.x, distortion_UV_Speed_Amount.y, distortion_UV_Speed_Amount.z, distortion_UV_Speed_Amount.w).xyxx;
                    o2.xy = (fxo_shader_fxo_precise_7797).xy;
                    precise float4 fxo_shader_fxo_precise_8015 = v3.xyxx + float4(diffuseUVSpeedAlphaOffset.x, diffuseUVSpeedAlphaOffset.y, diffuseUVSpeedAlphaOffset.z, diffuseUVSpeedAlphaOffset.w).xyxx;
                    r2.xy = asuint((fxo_shader_fxo_precise_8015)).xy;
                    precise float4 fxo_shader_fxo_precise_8237 = (-v2.wwww) + float4(diffuseUVSpeedAlphaOffset.x, diffuseUVSpeedAlphaOffset.y, diffuseUVSpeedAlphaOffset.z, diffuseUVSpeedAlphaOffset.w).zzzz;
                    r1.z = asuint((fxo_shader_fxo_precise_8237)).z;
                    precise float4 fxo_shader_fxo_precise_8460 = abs(asfloat(r1.zzzz)) * float4(distortion_UV_Speed_Amount.x, distortion_UV_Speed_Amount.y, distortion_UV_Speed_Amount.z, distortion_UV_Speed_Amount.w).zzzw;
                    r2.zw = asuint((fxo_shader_fxo_precise_8460)).zw;
                    precise float4 fxo_shader_fxo_precise_8700 = mad(asfloat(r2.zwzz), float4(0.5f, 0.5f, 0.0f, 0.0f), asfloat(r2.xyxx));
                    o1.xy = (fxo_shader_fxo_precise_8700).xy;
                    o1.zw = ((-asfloat(r2.zzzw))).zw;
                    precise float4 fxo_shader_fxo_precise_8886 = float4(g_HDRParams.x, g_HDRParams.y, g_HDRParams.z, g_HDRParams.w).yyyy * float4(g_sunLight.m_color.x, g_sunLight.m_color.y, g_sunLight.m_color.z, g_sunLight.m_color.w).xyzx;
                    r2.xyz = asuint((fxo_shader_fxo_precise_8886)).xyz;
                    r0.x = asuint(((1.0f).xxxx)).x;
                    r4.x = asuint((dot(float4(g_sh9[0].x, g_sh9[0].y, g_sh9[0].z, g_sh9[0].w).xyzw.xyzw, asfloat(r0.xyzw).xyzw).xxxx)).x;
                    r4.y = asuint((dot(float4(g_sh9[1].x, g_sh9[1].y, g_sh9[1].z, g_sh9[1].w).xyzw.xyzw, asfloat(r0.xyzw).xyzw).xxxx)).y;
                    r4.z = asuint((dot(float4(g_sh9[2].x, g_sh9[2].y, g_sh9[2].z, g_sh9[2].w).xyzw.xyzw, asfloat(r0.xyzw).xyzw).xxxx)).z;
                    r0.xyz = asuint((max(asfloat(r4.xyzx), float4(1e-04f, 1e-04f, 1e-04f, 0.0f)))).xyz;
                    precise float4 fxo_shader_fxo_precise_9630 = asfloat(r0.xyzx) * float4(lightMultipliers.x, lightMultipliers.y, lightMultipliers.z, lightMultipliers.w).zzzz;
                    r0.xyz = asuint((fxo_shader_fxo_precise_9630)).xyz;
                    precise float4 fxo_shader_fxo_precise_9827 = mad(float4(lightMultipliers.x, lightMultipliers.y, lightMultipliers.z, lightMultipliers.w).yyyy, asfloat(r2.xyzx), asfloat(r0.xyzx));
                    r0.xyz = asuint((fxo_shader_fxo_precise_9827)).xyz;
                    precise float4 fxo_shader_fxo_precise_10046 = asfloat(r0.xyzx) + float4(selfIllumLight.x, selfIllumLight.y, selfIllumLight.z, g_visibilityTunnelCompensation).xyzx;
                    r0.xyz = asuint((fxo_shader_fxo_precise_10046)).xyz;
                    precise float4 fxo_shader_fxo_precise_10251 = asfloat(r0.xyzx) * v2.xyzx;
                    r0.xyz = asuint((fxo_shader_fxo_precise_10251)).xyz;
                    r0.w = asuint((v2.wwww)).w;
                    precise float4 fxo_shader_fxo_precise_10398 = asfloat(r0.xyzw) * float4(TintlColor.x, TintlColor.y, TintlColor.z, TintlColor.w).xyzw;
                    r0.xyzw = asuint((fxo_shader_fxo_precise_10398)).xyzw;
                    precise float4 fxo_shader_fxo_precise_10575 = asfloat(r0.xyzx) * float4(lightMultipliers.x, lightMultipliers.y, lightMultipliers.z, lightMultipliers.w).xxxx;
                    o3.xyz = (fxo_shader_fxo_precise_10575).xyz;
                    r0.x = asuint((asfloat((float4(0.0f, 0.0f, 0.0f, 0.0f) != float4(g_fogParams.m_colorEdgeFog.x, g_fogParams.m_colorEdgeFog.y, g_fogParams.m_colorEdgeFog.z, g_fogParams.m_colorEdgeFog.w).wwww) ? 0xffffffffu : 0u))).x;
                    precise float4 fxo_shader_fxo_precise_10986 = asfloat(r3.xzxz) + (-float4(g_fogParams.m_innerBB.x, g_fogParams.m_innerBB.y, g_fogParams.m_innerBB.z, g_fogParams.m_innerBB.w).xyzw);
                    r2.xyzw = asuint((fxo_shader_fxo_precise_10986)).xyzw;
                    precise float4 fxo_shader_fxo_precise_11210 = saturate(asfloat(r2.xyzw) * float4(g_fogParams.m_outerBB.x, g_fogParams.m_outerBB.y, g_fogParams.m_outerBB.z, g_fogParams.m_outerBB.w).xyzw);
                    r2.xyzw = asuint((fxo_shader_fxo_precise_11210)).xyzw;
                    r0.yz = asuint((max(asfloat(r2.yywy), asfloat(r2.xxzx)))).yz;
                    r0.y = asuint((max(asfloat(r0.zzzz), asfloat(r0.yyyy)))).y;
                    precise float4 fxo_shader_fxo_precise_11571 = mad((-asfloat(r3.yyyy)), (0.001f).xxxx, float4(g_fogParams.m_scatterStartEnabled.x, g_fogParams.m_scatterStartEnabled.y, g_fogParams.m_scatterStartEnabled.z, g_fogParams.m_scatterStartEnabled.w).zzzz);
                    r0.z = asuint((fxo_shader_fxo_precise_11571)).z;
                    precise float4 fxo_shader_fxo_precise_11854 = saturate(asfloat(r0.zzzz) * float4(g_fogParams.m_scatterStartEnabled.x, g_fogParams.m_scatterStartEnabled.y, g_fogParams.m_scatterStartEnabled.z, g_fogParams.m_scatterStartEnabled.w).wwww);
                    r0.z = asuint((fxo_shader_fxo_precise_11854)).z;
                    precise float4 fxo_shader_fxo_precise_12127 = asfloat(r0.zzzz) * asfloat(r0.yyyy);
                    r0.y = asuint((fxo_shader_fxo_precise_12127)).y;
                    r0.x = (r0.yyyy & r0.xxxx).x;
                    r0.y = asuint((max(float4(g_fogParams.m_scatterColorSunExp.x, g_fogParams.m_scatterColorSunExp.y, g_fogParams.m_scatterColorSunExp.z, g_fogParams.m_scatterColorSunExp.w).wwww, (1e-04f).xxxx))).y;
                    precise float4 fxo_shader_fxo_precise_12479 = asfloat(r3.xyzx) + (-float4(g_cameraPos.x, g_cameraPos.y, g_cameraPos.z, g_cameraPos.w).xyzx);
                    r2.xyz = asuint((fxo_shader_fxo_precise_12479)).xyz;
                    r0.z = asuint((dot(asfloat(r2.xyzx).xyz, asfloat(r2.xyzx).xyz).xxxx)).z;
                    r1.z = asuint((rsqrt(asfloat(r0.zzzz)))).z;
                    precise float4 fxo_shader_fxo_precise_12786 = asfloat(r1.zzzz) * asfloat(r2.xxyz);
                    r2.xzw = asuint((fxo_shader_fxo_precise_12786)).xzw;
                }
            }
            else {
                if (fxo_selection0 == true) {

                    v0.xyzw = input.position0;
                    v1.x = asfloat(input.normal0);
                    v2.xyzw = input.color0;
                    v3.xy = input.texcoord0;

                    r0.x = asuint((dot(float4(g_world[0][0], g_world[0][1], g_world[0][2], g_world[0][3]).xyzx.xyz, float4(g_world[0][0], g_world[0][1], g_world[0][2], g_world[0][3]).xyzx.xyz).xxxx)).x;
                    r0.x = asuint((sqrt(asfloat(r0.xxxx)))).x;
                    r1.x = asuint((dot(float4(g_world[1][0], g_world[1][1], g_world[1][2], g_world[1][3]).xyzx.xyz, float4(g_world[1][0], g_world[1][1], g_world[1][2], g_world[1][3]).xyzx.xyz).xxxx)).x;
                    r1.x = asuint((sqrt(asfloat(r1.xxxx)))).x;
                    r1.z = asuint((dot(float4(g_world[2][0], g_world[2][1], g_world[2][2], g_world[2][3]).xyzx.xyz, float4(g_world[2][0], g_world[2][1], g_world[2][2], g_world[2][3]).xyzx.xyz).xxxx)).z;
                    r0.z = asuint((sqrt(asfloat(r1.zzzz)))).z;
                    r2.xz = asuint((v0.xxzx)).xz;
                    r2.yw = asuint((float4(0.0f, 1.0f, 0.0f, 1.0f))).yw;
                    r0.yw = asuint((float4(g_world[3][0], g_world[3][1], g_world[3][2], g_world[3][3]).xxxz)).yw;
                    r3.x = asuint((dot(asfloat(r2.xyxx).xy, asfloat(r0.xyxx).xy).xxxx)).x;
                    r3.z = asuint((dot(asfloat(r2.zwzz).xy, asfloat(r0.zwzz).xy).xxxx)).z;
                    r0.yw = asuint((max(asfloat(r3.xxxz), float4(g_atlasDescHM.bound.x, g_atlasDescHM.bound.y, g_atlasDescHM.bound.z, g_atlasDescHM.bound.w).xxxy))).yw;
                    r0.yw = asuint((min(asfloat(r0.yyyw), float4(g_atlasDescHM.bound.x, g_atlasDescHM.bound.y, g_atlasDescHM.bound.z, g_atlasDescHM.bound.w).zzzw))).yw;
                    precise float4 fxo_shader_fxo_precise_1343 = asfloat(r0.yyyw) + (-float4(g_atlasDescHM.bound.x, g_atlasDescHM.bound.y, g_atlasDescHM.bound.z, g_atlasDescHM.bound.w).xxxy);
                    r0.yw = asuint((fxo_shader_fxo_precise_1343)).yw;
                    precise float4 fxo_shader_fxo_precise_1553 = asfloat(r0.yyyw) * float4(g_atlasDescHM.grid.x, g_atlasDescHM.grid.y, g_atlasDescHM.grid.z, g_atlasDescHM.grid.w).xxxy;
                    r1.zw = asuint((fxo_shader_fxo_precise_1553)).zw;
                    r1.zw = asuint((floor(asfloat(r1.zzzw)))).zw;
                    precise float4 fxo_shader_fxo_precise_1806 = float4(1.0f, 1.0f, 1.0f, 1.0f) / float4(g_atlasDescHM.grid.x, g_atlasDescHM.grid.y, g_atlasDescHM.grid.z, g_atlasDescHM.grid.w).zwzz;
                    r2.xy = asuint((fxo_shader_fxo_precise_1806)).xy;
                    precise float4 fxo_shader_fxo_precise_2019 = asfloat(r2.xyxx) + float4(-1.0f, -1.0f, 0.0f, 0.0f);
                    r2.xy = asuint((fxo_shader_fxo_precise_2019)).xy;
                    r1.zw = asuint((max(asfloat(r1.zzzw), float4(0.0f, 0.0f, 0.0f, 0.0f)))).zw;
                    r1.zw = asuint((min(asfloat(r2.xxxy), asfloat(r1.zzzw)))).zw;
                    precise float4 fxo_shader_fxo_precise_2297 = mad(asfloat(r0.yyyw), float4(g_atlasDescHM.grid.x, g_atlasDescHM.grid.y, g_atlasDescHM.grid.z, g_atlasDescHM.grid.w).xxxy, (-asfloat(r1.zzzw)));
                    r0.yw = asuint((fxo_shader_fxo_precise_2297)).yw;
                    precise float4 fxo_shader_fxo_precise_2525 = asfloat(r1.zzzw) + float4(0.0f, 0.0f, 0.5f, 0.5f);
                    r1.zw = asuint((fxo_shader_fxo_precise_2525)).zw;
                    precise float4 fxo_shader_fxo_precise_2659 = asfloat(r1.zzzw) * float4(g_atlasDescHM.grid.x, g_atlasDescHM.grid.y, g_atlasDescHM.grid.z, g_atlasDescHM.grid.w).zzzw;
                    r1.zw = asuint((fxo_shader_fxo_precise_2659)).zw;
                    r2.xyzw = asuint((tex2Dlod(atlasIndirectHMSampler, float4(asfloat(r1.zwzz).xy, 0.0f, (0.0f).xxxx.x)).xyzw)).xyzw;
                    precise float4 fxo_shader_fxo_precise_2980 = asfloat(r2.xxxx) * float4(g_atlasDescHM.grid.x, g_atlasDescHM.grid.y, g_atlasDescHM.grid.z, g_atlasDescHM.grid.w).zzzz;
                    r1.z = asuint((fxo_shader_fxo_precise_2980)).z;
                    r4.y = asuint((floor(asfloat(r1.zzzz)))).y;
                    precise float4 fxo_shader_fxo_precise_3229 = asfloat(r4.yyyy) / float4(g_atlasDescHM.grid.x, g_atlasDescHM.grid.y, g_atlasDescHM.grid.z, g_atlasDescHM.grid.w).zzzz;
                    r1.z = asuint((fxo_shader_fxo_precise_3229)).z;
                    precise float4 fxo_shader_fxo_precise_3430 = (-asfloat(r1.zzzz)) + asfloat(r2.xxxx);
                    r1.z = asuint((fxo_shader_fxo_precise_3430)).z;
                    r4.x = asuint((floor(asfloat(r1.zzzz)))).x;
                    precise float4 fxo_shader_fxo_precise_3599 = mad(asfloat(r4.xxxy), float4(g_atlasDescHM.tex.x, g_atlasDescHM.tex.y, g_atlasDescHM.tex.z, g_atlasDescHM.tex.w).zzzz, float4(g_atlasDescHM.tex.x, g_atlasDescHM.tex.y, g_atlasDescHM.tex.z, g_atlasDescHM.tex.w).wwww);
                    r1.zw = asuint((fxo_shader_fxo_precise_3599)).zw;
                    precise float4 fxo_shader_fxo_precise_3899 = asfloat(r1.zzzw) + float4(0.0f, 0.0f, 0.5f, 0.5f);
                    r1.zw = asuint((fxo_shader_fxo_precise_3899)).zw;
                    precise float4 fxo_shader_fxo_precise_4033 = asfloat(r1.zzzw) * float4(g_atlasDescHM.tex.x, g_atlasDescHM.tex.y, g_atlasDescHM.tex.z, g_atlasDescHM.tex.w).xxxy;
                    r1.zw = asuint((fxo_shader_fxo_precise_4033)).zw;
                    precise float4 fxo_shader_fxo_precise_4232 = asfloat(r4.xyxx) + float4(1.0f, 1.0f, 0.0f, 0.0f);
                    r2.xy = asuint((fxo_shader_fxo_precise_4232)).xy;
                    precise float4 fxo_shader_fxo_precise_4366 = mad(asfloat(r2.xyxx), float4(g_atlasDescHM.tex.x, g_atlasDescHM.tex.y, g_atlasDescHM.tex.z, g_atlasDescHM.tex.w).zzzz, (-float4(g_atlasDescHM.tex.x, g_atlasDescHM.tex.y, g_atlasDescHM.tex.z, g_atlasDescHM.tex.w).wwww));
                    r2.xy = asuint((fxo_shader_fxo_precise_4366)).xy;
                    precise float4 fxo_shader_fxo_precise_4669 = asfloat(r2.xyxx) + float4(-0.5f, -0.5f, 0.0f, 0.0f);
                    r2.xy = asuint((fxo_shader_fxo_precise_4669)).xy;
                    precise float4 fxo_shader_fxo_precise_4803 = mad(asfloat(r2.xyxx), float4(g_atlasDescHM.tex.x, g_atlasDescHM.tex.y, g_atlasDescHM.tex.z, g_atlasDescHM.tex.w).xyxx, (-asfloat(r1.zwzz)));
                    r2.xy = asuint((fxo_shader_fxo_precise_4803)).xy;
                    precise float4 fxo_shader_fxo_precise_5027 = mad(asfloat(r0.yyyw), asfloat(r2.xxxy), asfloat(r1.zzzw));
                    r0.yw = asuint((fxo_shader_fxo_precise_5027)).yw;
                    r2.xyzw = asuint((tex2Dlod(atlasTilesHMSampler, float4(asfloat(r0.ywyy).xy, 0.0f, (0.0f).xxxx.x)).xyzw)).xyzw;
                    precise float4 fxo_shader_fxo_precise_5284 = float4(g_world[3][0], g_world[3][1], g_world[3][2], g_world[3][3]).yyyy + float4(g_snapMinHeight, g_snapMaxHeight, 0.0f, 0.0f).xxxy;
                    r0.yw = asuint((fxo_shader_fxo_precise_5284)).yw;
                    r0.y = asuint((max(asfloat(r0.yyyy), asfloat(r2.xxxx)))).y;
                    r1.y = asuint((min(asfloat(r0.wwww), asfloat(r0.yyyy)))).y;
                    r2.x = asuint((v0.yyyy)).x;
                    r2.y = asuint(((1.0f).xxxx)).y;
                    r3.y = asuint((dot(asfloat(r2.xyxx).xy, asfloat(r1.xyxx).xy).xxxx)).y;
                    r1.y = (asuint(v1.xxxx) >> ((8u).xxxx & 31u)).y;
                    r1.z = (asuint(v1.xxxx) >> ((16u).xxxx & 31u)).z;
                    r0.yw = (r1.yyyz & uint4(0u, 255u, 0u, 255u)).yw;
                    r2.yz = asuint((float4(r0.yywy))).yz;
                    r0.y = (asuint(v1.xxxx) & (255u).xxxx).y;
                    r2.x = asuint((float4(r0.yyyy))).x;
                    precise float4 fxo_shader_fxo_precise_6060 = mad(asfloat(r2.xxyz), float4(0.0f, 0.007874016f, 0.007874016f, 0.007874016f), float4(0.0f, -1.0f, -1.0f, -1.0f));
                    r1.yzw = asuint((fxo_shader_fxo_precise_6060)).yzw;
                    precise float4 fxo_shader_fxo_precise_6232 = asfloat(r1.xxxx) * asfloat(r1.zzzz);
                    r2.y = asuint((fxo_shader_fxo_precise_6232)).y;
                    precise float4 fxo_shader_fxo_precise_6350 = asfloat(r0.xxzx) * asfloat(r1.yywy);
                    r2.xz = asuint((fxo_shader_fxo_precise_6350)).xz;
                    r0.x = asuint((dot(asfloat(r2.xyzx).xyz, asfloat(r2.xyzx).xyz).xxxx)).x;
                    r0.x = asuint((rsqrt(asfloat(r0.xxxx)))).x;
                    precise float4 fxo_shader_fxo_precise_6595 = asfloat(r0.xxxx) * asfloat(r2.xyzx);
                    r0.xyz = asuint((fxo_shader_fxo_precise_6595)).xyz;
                    precise float4 fxo_shader_fxo_precise_6717 = asfloat(r3.yyyy) * float4(g_viewProjMat[1][0], g_viewProjMat[1][1], g_viewProjMat[1][2], g_viewProjMat[1][3]).xyzw;
                    r1.xyzw = asuint((fxo_shader_fxo_precise_6717)).xyzw;
                    precise float4 fxo_shader_fxo_precise_6920 = mad(asfloat(r3.xxxx), float4(g_viewProjMat[0][0], g_viewProjMat[0][1], g_viewProjMat[0][2], g_viewProjMat[0][3]).xyzw, asfloat(r1.xyzw));
                    r1.xyzw = asuint((fxo_shader_fxo_precise_6920)).xyzw;
                    precise float4 fxo_shader_fxo_precise_7145 = mad(asfloat(r3.zzzz), float4(g_viewProjMat[2][0], g_viewProjMat[2][1], g_viewProjMat[2][2], g_viewProjMat[2][3]).xyzw, asfloat(r1.xyzw));
                    r1.xyzw = asuint((fxo_shader_fxo_precise_7145)).xyzw;
                    precise float4 fxo_shader_fxo_precise_7370 = asfloat(r1.xyzw) + float4(g_viewProjMat[3][0], g_viewProjMat[3][1], g_viewProjMat[3][2], g_viewProjMat[3][3]).xyzw;
                    r1.xyzw = asuint((fxo_shader_fxo_precise_7370)).xyzw;
                    precise float4 fxo_shader_fxo_precise_7573 = asfloat(r1.zzzz) + (-float4(diffuseUVSpeedAlphaOffset.x, diffuseUVSpeedAlphaOffset.y, diffuseUVSpeedAlphaOffset.z, diffuseUVSpeedAlphaOffset.w).wwww);
                    o0.z = (fxo_shader_fxo_precise_7573).z;
                    precise float4 fxo_shader_fxo_precise_7797 = (-asfloat(r3.xyzx)) + float4(g_cameraPos.x, g_cameraPos.y, g_cameraPos.z, g_cameraPos.w).xyzx;
                    r2.xyz = asuint((fxo_shader_fxo_precise_7797)).xyz;
                    r0.w = asuint((dot(asfloat(r2.xyzx).xyz, asfloat(r2.xyzx).xyz).xxxx)).w;
                    r0.w = asuint((rsqrt(asfloat(r0.wwww)))).w;
                    precise float4 fxo_shader_fxo_precise_8102 = asfloat(r0.wwww) * asfloat(r2.xyzx);
                    r2.xyz = asuint((fxo_shader_fxo_precise_8102)).xyz;
                    r0.x = asuint((dot(asfloat(r2.xyzx).xyz, asfloat(r0.xyzx).xyz).xxxx)).x;
                    precise float4 fxo_shader_fxo_precise_8301 = (-abs(asfloat(r0.xxxx))) + (1.0f).xxxx;
                    r0.x = asuint((fxo_shader_fxo_precise_8301)).x;
                    r0.x = asuint((log2(asfloat(r0.xxxx)))).x;
                    precise float4 fxo_shader_fxo_precise_8469 = asfloat(r0.xxxx) * float4(alphaFadeAmountFresnel.x, alphaFadeAmountFresnel.y, alphaFadeAmountFresnel.z, alphaFadeAmountFresnel.w).zzzz;
                    r0.x = asuint((fxo_shader_fxo_precise_8469)).x;
                    r0.x = asuint((exp2(asfloat(r0.xxxx)))).x;
                    precise float4 fxo_shader_fxo_precise_8733 = (-v2.xyzx) + float4(FreshnelColor.x, FreshnelColor.y, FreshnelColor.z, FreshnelColor.w).xyzx;
                    r2.xyz = asuint((fxo_shader_fxo_precise_8733)).xyz;
                    precise float4 fxo_shader_fxo_precise_8912 = mad((-v2.wwww), float4(alphaFadeAmountFresnel.x, alphaFadeAmountFresnel.y, alphaFadeAmountFresnel.z, alphaFadeAmountFresnel.w).wwww, (-v2.wwww));
                    r2.w = asuint((fxo_shader_fxo_precise_8912)).w;
                    precise float4 fxo_shader_fxo_precise_9139 = mad(asfloat(r0.xxxx), asfloat(r2.xyzw), v2.xyzw);
                    r0.xyzw = asuint((fxo_shader_fxo_precise_9139)).xyzw;
                    precise float4 fxo_shader_fxo_precise_9276 = v3.xyxx + float4(distortion_UV_Speed_Amount.x, distortion_UV_Speed_Amount.y, distortion_UV_Speed_Amount.z, distortion_UV_Speed_Amount.w).xyxx;
                    o2.xy = (fxo_shader_fxo_precise_9276).xy;
                    precise float4 fxo_shader_fxo_precise_9494 = v3.xyxx + float4(diffuseUVSpeedAlphaOffset.x, diffuseUVSpeedAlphaOffset.y, diffuseUVSpeedAlphaOffset.z, diffuseUVSpeedAlphaOffset.w).xyxx;
                    r2.xy = asuint((fxo_shader_fxo_precise_9494)).xy;
                    precise float4 fxo_shader_fxo_precise_9716 = (-asfloat(r0.wwww)) + float4(diffuseUVSpeedAlphaOffset.x, diffuseUVSpeedAlphaOffset.y, diffuseUVSpeedAlphaOffset.z, diffuseUVSpeedAlphaOffset.w).zzzz;
                    r1.z = asuint((fxo_shader_fxo_precise_9716)).z;
                    precise float4 fxo_shader_fxo_precise_9948 = abs(asfloat(r1.zzzz)) * float4(distortion_UV_Speed_Amount.x, distortion_UV_Speed_Amount.y, distortion_UV_Speed_Amount.z, distortion_UV_Speed_Amount.w).zzzw;
                    r2.zw = asuint((fxo_shader_fxo_precise_9948)).zw;
                    precise float4 fxo_shader_fxo_precise_10188 = mad(asfloat(r2.zwzz), float4(0.5f, 0.5f, 0.0f, 0.0f), asfloat(r2.xyxx));
                    o1.xy = (fxo_shader_fxo_precise_10188).xy;
                    o1.zw = ((-asfloat(r2.zzzw))).zw;
                    precise float4 fxo_shader_fxo_precise_10376 = asfloat(r0.xyzw) * float4(TintlColor.x, TintlColor.y, TintlColor.z, TintlColor.w).xyzw;
                    r0.xyzw = asuint((fxo_shader_fxo_precise_10376)).xyzw;
                    precise float4 fxo_shader_fxo_precise_10553 = asfloat(r0.xyzx) * float4(lightMultipliers.x, lightMultipliers.y, lightMultipliers.z, lightMultipliers.w).xxxx;
                    o3.xyz = (fxo_shader_fxo_precise_10553).xyz;
                    r0.x = asuint((asfloat((float4(0.0f, 0.0f, 0.0f, 0.0f) != float4(g_fogParams.m_colorEdgeFog.x, g_fogParams.m_colorEdgeFog.y, g_fogParams.m_colorEdgeFog.z, g_fogParams.m_colorEdgeFog.w).wwww) ? 0xffffffffu : 0u))).x;
                    precise float4 fxo_shader_fxo_precise_10964 = asfloat(r3.xzxz) + (-float4(g_fogParams.m_innerBB.x, g_fogParams.m_innerBB.y, g_fogParams.m_innerBB.z, g_fogParams.m_innerBB.w).xyzw);
                    r2.xyzw = asuint((fxo_shader_fxo_precise_10964)).xyzw;
                    precise float4 fxo_shader_fxo_precise_11188 = saturate(asfloat(r2.xyzw) * float4(g_fogParams.m_outerBB.x, g_fogParams.m_outerBB.y, g_fogParams.m_outerBB.z, g_fogParams.m_outerBB.w).xyzw);
                    r2.xyzw = asuint((fxo_shader_fxo_precise_11188)).xyzw;
                    r0.yz = asuint((max(asfloat(r2.yywy), asfloat(r2.xxzx)))).yz;
                    r0.y = asuint((max(asfloat(r0.zzzz), asfloat(r0.yyyy)))).y;
                    precise float4 fxo_shader_fxo_precise_11549 = mad((-asfloat(r3.yyyy)), (0.001f).xxxx, float4(g_fogParams.m_scatterStartEnabled.x, g_fogParams.m_scatterStartEnabled.y, g_fogParams.m_scatterStartEnabled.z, g_fogParams.m_scatterStartEnabled.w).zzzz);
                    r0.z = asuint((fxo_shader_fxo_precise_11549)).z;
                    precise float4 fxo_shader_fxo_precise_11832 = saturate(asfloat(r0.zzzz) * float4(g_fogParams.m_scatterStartEnabled.x, g_fogParams.m_scatterStartEnabled.y, g_fogParams.m_scatterStartEnabled.z, g_fogParams.m_scatterStartEnabled.w).wwww);
                    r0.z = asuint((fxo_shader_fxo_precise_11832)).z;
                    precise float4 fxo_shader_fxo_precise_12105 = asfloat(r0.zzzz) * asfloat(r0.yyyy);
                    r0.y = asuint((fxo_shader_fxo_precise_12105)).y;
                    r0.x = (r0.yyyy & r0.xxxx).x;
                    r0.y = asuint((max(float4(g_fogParams.m_scatterColorSunExp.x, g_fogParams.m_scatterColorSunExp.y, g_fogParams.m_scatterColorSunExp.z, g_fogParams.m_scatterColorSunExp.w).wwww, (1e-04f).xxxx))).y;
                    precise float4 fxo_shader_fxo_precise_12457 = asfloat(r3.xyzx) + (-float4(g_cameraPos.x, g_cameraPos.y, g_cameraPos.z, g_cameraPos.w).xyzx);
                    r2.xyz = asuint((fxo_shader_fxo_precise_12457)).xyz;
                    r0.z = asuint((dot(asfloat(r2.xyzx).xyz, asfloat(r2.xyzx).xyz).xxxx)).z;
                    r1.z = asuint((rsqrt(asfloat(r0.zzzz)))).z;
                    precise float4 fxo_shader_fxo_precise_12764 = asfloat(r1.zzzz) * asfloat(r2.xxyz);
                    r2.xzw = asuint((fxo_shader_fxo_precise_12764)).xzw;
                }
                else {

                    v0.xyzw = input.position0;
                    v1.x = asfloat(input.normal0);
                    v2.xyzw = input.color0;
                    v3.xy = input.texcoord0;

                    r0.x = asuint((dot(float4(g_world[0][0], g_world[0][1], g_world[0][2], g_world[0][3]).xyzx.xyz, float4(g_world[0][0], g_world[0][1], g_world[0][2], g_world[0][3]).xyzx.xyz).xxxx)).x;
                    r0.x = asuint((sqrt(asfloat(r0.xxxx)))).x;
                    r1.x = asuint((dot(float4(g_world[1][0], g_world[1][1], g_world[1][2], g_world[1][3]).xyzx.xyz, float4(g_world[1][0], g_world[1][1], g_world[1][2], g_world[1][3]).xyzx.xyz).xxxx)).x;
                    r1.x = asuint((sqrt(asfloat(r1.xxxx)))).x;
                    r1.z = asuint((dot(float4(g_world[2][0], g_world[2][1], g_world[2][2], g_world[2][3]).xyzx.xyz, float4(g_world[2][0], g_world[2][1], g_world[2][2], g_world[2][3]).xyzx.xyz).xxxx)).z;
                    r0.z = asuint((sqrt(asfloat(r1.zzzz)))).z;
                    r2.xz = asuint((v0.xxzx)).xz;
                    r2.yw = asuint((float4(0.0f, 1.0f, 0.0f, 1.0f))).yw;
                    r0.yw = asuint((float4(g_world[3][0], g_world[3][1], g_world[3][2], g_world[3][3]).xxxz)).yw;
                    r3.x = asuint((dot(asfloat(r2.xyxx).xy, asfloat(r0.xyxx).xy).xxxx)).x;
                    r3.z = asuint((dot(asfloat(r2.zwzz).xy, asfloat(r0.zwzz).xy).xxxx)).z;
                    r0.xy = asuint((max(asfloat(r3.xzxx), float4(g_atlasDescHM.bound.x, g_atlasDescHM.bound.y, g_atlasDescHM.bound.z, g_atlasDescHM.bound.w).xyxx))).xy;
                    r0.xy = asuint((min(asfloat(r0.xyxx), float4(g_atlasDescHM.bound.x, g_atlasDescHM.bound.y, g_atlasDescHM.bound.z, g_atlasDescHM.bound.w).zwzz))).xy;
                    precise float4 fxo_shader_fxo_precise_1343 = asfloat(r0.xyxx) + (-float4(g_atlasDescHM.bound.x, g_atlasDescHM.bound.y, g_atlasDescHM.bound.z, g_atlasDescHM.bound.w).xyxx);
                    r0.xy = asuint((fxo_shader_fxo_precise_1343)).xy;
                    precise float4 fxo_shader_fxo_precise_1553 = asfloat(r0.xxxy) * float4(g_atlasDescHM.grid.x, g_atlasDescHM.grid.y, g_atlasDescHM.grid.z, g_atlasDescHM.grid.w).xxxy;
                    r0.zw = asuint((fxo_shader_fxo_precise_1553)).zw;
                    r0.zw = asuint((floor(asfloat(r0.zzzw)))).zw;
                    precise float4 fxo_shader_fxo_precise_1806 = float4(1.0f, 1.0f, 1.0f, 1.0f) / float4(g_atlasDescHM.grid.x, g_atlasDescHM.grid.y, g_atlasDescHM.grid.z, g_atlasDescHM.grid.w).zzzw;
                    r1.zw = asuint((fxo_shader_fxo_precise_1806)).zw;
                    precise float4 fxo_shader_fxo_precise_2019 = asfloat(r1.zzzw) + float4(0.0f, 0.0f, -1.0f, -1.0f);
                    r1.zw = asuint((fxo_shader_fxo_precise_2019)).zw;
                    r0.zw = asuint((max(asfloat(r0.zzzw), float4(0.0f, 0.0f, 0.0f, 0.0f)))).zw;
                    r0.zw = asuint((min(asfloat(r1.zzzw), asfloat(r0.zzzw)))).zw;
                    precise float4 fxo_shader_fxo_precise_2297 = mad(asfloat(r0.xyxx), float4(g_atlasDescHM.grid.x, g_atlasDescHM.grid.y, g_atlasDescHM.grid.z, g_atlasDescHM.grid.w).xyxx, (-asfloat(r0.zwzz)));
                    r0.xy = asuint((fxo_shader_fxo_precise_2297)).xy;
                    precise float4 fxo_shader_fxo_precise_2525 = asfloat(r0.zzzw) + float4(0.0f, 0.0f, 0.5f, 0.5f);
                    r0.zw = asuint((fxo_shader_fxo_precise_2525)).zw;
                    precise float4 fxo_shader_fxo_precise_2659 = asfloat(r0.zzzw) * float4(g_atlasDescHM.grid.x, g_atlasDescHM.grid.y, g_atlasDescHM.grid.z, g_atlasDescHM.grid.w).zzzw;
                    r0.zw = asuint((fxo_shader_fxo_precise_2659)).zw;
                    r2.xyzw = asuint((tex2Dlod(atlasIndirectHMSampler, float4(asfloat(r0.zwzz).xy, 0.0f, (0.0f).xxxx.x)).xyzw)).xyzw;
                    precise float4 fxo_shader_fxo_precise_2980 = asfloat(r2.xxxx) * float4(g_atlasDescHM.grid.x, g_atlasDescHM.grid.y, g_atlasDescHM.grid.z, g_atlasDescHM.grid.w).zzzz;
                    r0.z = asuint((fxo_shader_fxo_precise_2980)).z;
                    r4.y = asuint((floor(asfloat(r0.zzzz)))).y;
                    precise float4 fxo_shader_fxo_precise_3229 = asfloat(r4.yyyy) / float4(g_atlasDescHM.grid.x, g_atlasDescHM.grid.y, g_atlasDescHM.grid.z, g_atlasDescHM.grid.w).zzzz;
                    r0.z = asuint((fxo_shader_fxo_precise_3229)).z;
                    precise float4 fxo_shader_fxo_precise_3430 = (-asfloat(r0.zzzz)) + asfloat(r2.xxxx);
                    r0.z = asuint((fxo_shader_fxo_precise_3430)).z;
                    r4.x = asuint((floor(asfloat(r0.zzzz)))).x;
                    precise float4 fxo_shader_fxo_precise_3599 = mad(asfloat(r4.xxxy), float4(g_atlasDescHM.tex.x, g_atlasDescHM.tex.y, g_atlasDescHM.tex.z, g_atlasDescHM.tex.w).zzzz, float4(g_atlasDescHM.tex.x, g_atlasDescHM.tex.y, g_atlasDescHM.tex.z, g_atlasDescHM.tex.w).wwww);
                    r0.zw = asuint((fxo_shader_fxo_precise_3599)).zw;
                    precise float4 fxo_shader_fxo_precise_3899 = asfloat(r0.zzzw) + float4(0.0f, 0.0f, 0.5f, 0.5f);
                    r0.zw = asuint((fxo_shader_fxo_precise_3899)).zw;
                    precise float4 fxo_shader_fxo_precise_4033 = asfloat(r0.zzzw) * float4(g_atlasDescHM.tex.x, g_atlasDescHM.tex.y, g_atlasDescHM.tex.z, g_atlasDescHM.tex.w).xxxy;
                    r0.zw = asuint((fxo_shader_fxo_precise_4033)).zw;
                    precise float4 fxo_shader_fxo_precise_4232 = asfloat(r4.xxxy) + float4(0.0f, 0.0f, 1.0f, 1.0f);
                    r1.zw = asuint((fxo_shader_fxo_precise_4232)).zw;
                    precise float4 fxo_shader_fxo_precise_4366 = mad(asfloat(r1.zzzw), float4(g_atlasDescHM.tex.x, g_atlasDescHM.tex.y, g_atlasDescHM.tex.z, g_atlasDescHM.tex.w).zzzz, (-float4(g_atlasDescHM.tex.x, g_atlasDescHM.tex.y, g_atlasDescHM.tex.z, g_atlasDescHM.tex.w).wwww));
                    r1.zw = asuint((fxo_shader_fxo_precise_4366)).zw;
                    precise float4 fxo_shader_fxo_precise_4669 = asfloat(r1.zzzw) + float4(0.0f, 0.0f, -0.5f, -0.5f);
                    r1.zw = asuint((fxo_shader_fxo_precise_4669)).zw;
                    precise float4 fxo_shader_fxo_precise_4803 = mad(asfloat(r1.zzzw), float4(g_atlasDescHM.tex.x, g_atlasDescHM.tex.y, g_atlasDescHM.tex.z, g_atlasDescHM.tex.w).xxxy, (-asfloat(r0.zzzw)));
                    r1.zw = asuint((fxo_shader_fxo_precise_4803)).zw;
                    precise float4 fxo_shader_fxo_precise_5027 = mad(asfloat(r0.xyxx), asfloat(r1.zwzz), asfloat(r0.zwzz));
                    r0.xy = asuint((fxo_shader_fxo_precise_5027)).xy;
                    r0.xyzw = asuint((tex2Dlod(atlasTilesHMSampler, float4(asfloat(r0.xyxx).xy, 0.0f, (0.0f).xxxx.x)).xyzw)).xyzw;
                    precise float4 fxo_shader_fxo_precise_5284 = float4(g_world[3][0], g_world[3][1], g_world[3][2], g_world[3][3]).yyyy + float4(g_snapMinHeight, g_snapMaxHeight, 0.0f, 0.0f).xxyx;
                    r0.yz = asuint((fxo_shader_fxo_precise_5284)).yz;
                    r0.x = asuint((max(asfloat(r0.yyyy), asfloat(r0.xxxx)))).x;
                    r1.y = asuint((min(asfloat(r0.zzzz), asfloat(r0.xxxx)))).y;
                    r0.x = asuint((v0.yyyy)).x;
                    r0.y = asuint(((1.0f).xxxx)).y;
                    r3.y = asuint((dot(asfloat(r0.xyxx).xy, asfloat(r1.xyxx).xy).xxxx)).y;
                    precise float4 fxo_shader_fxo_precise_5771 = asfloat(r3.yyyy) * float4(g_viewProjMat[1][0], g_viewProjMat[1][1], g_viewProjMat[1][2], g_viewProjMat[1][3]).xyzw;
                    r0.xyzw = asuint((fxo_shader_fxo_precise_5771)).xyzw;
                    precise float4 fxo_shader_fxo_precise_5974 = mad(asfloat(r3.xxxx), float4(g_viewProjMat[0][0], g_viewProjMat[0][1], g_viewProjMat[0][2], g_viewProjMat[0][3]).xyzw, asfloat(r0.xyzw));
                    r0.xyzw = asuint((fxo_shader_fxo_precise_5974)).xyzw;
                    precise float4 fxo_shader_fxo_precise_6199 = mad(asfloat(r3.zzzz), float4(g_viewProjMat[2][0], g_viewProjMat[2][1], g_viewProjMat[2][2], g_viewProjMat[2][3]).xyzw, asfloat(r0.xyzw));
                    r0.xyzw = asuint((fxo_shader_fxo_precise_6199)).xyzw;
                    precise float4 fxo_shader_fxo_precise_6424 = asfloat(r0.xyzw) + float4(g_viewProjMat[3][0], g_viewProjMat[3][1], g_viewProjMat[3][2], g_viewProjMat[3][3]).xyzw;
                    r0.xyzw = asuint((fxo_shader_fxo_precise_6424)).xyzw;
                    precise float4 fxo_shader_fxo_precise_6627 = asfloat(r0.zzzz) + (-float4(diffuseUVSpeedAlphaOffset.x, diffuseUVSpeedAlphaOffset.y, diffuseUVSpeedAlphaOffset.z, diffuseUVSpeedAlphaOffset.w).wwww);
                    o0.z = (fxo_shader_fxo_precise_6627).z;
                    precise float4 fxo_shader_fxo_precise_6851 = v3.xyxx + float4(distortion_UV_Speed_Amount.x, distortion_UV_Speed_Amount.y, distortion_UV_Speed_Amount.z, distortion_UV_Speed_Amount.w).xyxx;
                    o2.xy = (fxo_shader_fxo_precise_6851).xy;
                    precise float4 fxo_shader_fxo_precise_7069 = v3.xyxx + float4(diffuseUVSpeedAlphaOffset.x, diffuseUVSpeedAlphaOffset.y, diffuseUVSpeedAlphaOffset.z, diffuseUVSpeedAlphaOffset.w).xyxx;
                    r1.xy = asuint((fxo_shader_fxo_precise_7069)).xy;
                    precise float4 fxo_shader_fxo_precise_7291 = (-v2.wwww) + float4(diffuseUVSpeedAlphaOffset.x, diffuseUVSpeedAlphaOffset.y, diffuseUVSpeedAlphaOffset.z, diffuseUVSpeedAlphaOffset.w).zzzz;
                    r0.z = asuint((fxo_shader_fxo_precise_7291)).z;
                    precise float4 fxo_shader_fxo_precise_7514 = abs(asfloat(r0.zzzz)) * float4(distortion_UV_Speed_Amount.x, distortion_UV_Speed_Amount.y, distortion_UV_Speed_Amount.z, distortion_UV_Speed_Amount.w).zzzw;
                    r1.zw = asuint((fxo_shader_fxo_precise_7514)).zw;
                    precise float4 fxo_shader_fxo_precise_7754 = mad(asfloat(r1.zwzz), float4(0.5f, 0.5f, 0.0f, 0.0f), asfloat(r1.xyxx));
                    o1.xy = (fxo_shader_fxo_precise_7754).xy;
                    o1.zw = ((-asfloat(r1.zzzw))).zw;
                    precise float4 fxo_shader_fxo_precise_7940 = v2.xyzw * float4(TintlColor.x, TintlColor.y, TintlColor.z, TintlColor.w).xyzw;
                    r1.xyzw = asuint((fxo_shader_fxo_precise_7940)).xyzw;
                    precise float4 fxo_shader_fxo_precise_8106 = asfloat(r1.xyzx) * float4(lightMultipliers.x, lightMultipliers.y, lightMultipliers.z, lightMultipliers.w).xxxx;
                    o3.xyz = (fxo_shader_fxo_precise_8106).xyz;
                    r0.z = asuint((asfloat((float4(0.0f, 0.0f, 0.0f, 0.0f) != float4(g_fogParams.m_colorEdgeFog.x, g_fogParams.m_colorEdgeFog.y, g_fogParams.m_colorEdgeFog.z, g_fogParams.m_colorEdgeFog.w).wwww) ? 0xffffffffu : 0u))).z;
                    precise float4 fxo_shader_fxo_precise_8515 = asfloat(r3.xzxz) + (-float4(g_fogParams.m_innerBB.x, g_fogParams.m_innerBB.y, g_fogParams.m_innerBB.z, g_fogParams.m_innerBB.w).xyzw);
                    r2.xyzw = asuint((fxo_shader_fxo_precise_8515)).xyzw;
                    precise float4 fxo_shader_fxo_precise_8737 = saturate(asfloat(r2.xyzw) * float4(g_fogParams.m_outerBB.x, g_fogParams.m_outerBB.y, g_fogParams.m_outerBB.z, g_fogParams.m_outerBB.w).xyzw);
                    r2.xyzw = asuint((fxo_shader_fxo_precise_8737)).xyzw;
                    r1.xy = asuint((max(asfloat(r2.ywyy), asfloat(r2.xzxx)))).xy;
                    r1.x = asuint((max(asfloat(r1.yyyy), asfloat(r1.xxxx)))).x;
                    precise float4 fxo_shader_fxo_precise_9096 = mad((-asfloat(r3.yyyy)), (0.001f).xxxx, float4(g_fogParams.m_scatterStartEnabled.x, g_fogParams.m_scatterStartEnabled.y, g_fogParams.m_scatterStartEnabled.z, g_fogParams.m_scatterStartEnabled.w).zzzz);
                    r1.y = asuint((fxo_shader_fxo_precise_9096)).y;
                    precise float4 fxo_shader_fxo_precise_9377 = saturate(asfloat(r1.yyyy) * float4(g_fogParams.m_scatterStartEnabled.x, g_fogParams.m_scatterStartEnabled.y, g_fogParams.m_scatterStartEnabled.z, g_fogParams.m_scatterStartEnabled.w).wwww);
                    r1.y = asuint((fxo_shader_fxo_precise_9377)).y;
                    precise float4 fxo_shader_fxo_precise_9648 = asfloat(r1.yyyy) * asfloat(r1.xxxx);
                    r1.x = asuint((fxo_shader_fxo_precise_9648)).x;
                    r0.z = (r0.zzzz & r1.xxxx).z;
                    r1.x = asuint((max(float4(g_fogParams.m_scatterColorSunExp.x, g_fogParams.m_scatterColorSunExp.y, g_fogParams.m_scatterColorSunExp.z, g_fogParams.m_scatterColorSunExp.w).wwww, (1e-04f).xxxx))).x;
                    precise float4 fxo_shader_fxo_precise_9998 = asfloat(r3.xyzx) + (-float4(g_cameraPos.x, g_cameraPos.y, g_cameraPos.z, g_cameraPos.w).xyzx);
                    r2.xyz = asuint((fxo_shader_fxo_precise_9998)).xyz;
                    r1.y = asuint((dot(asfloat(r2.xyzx).xyz, asfloat(r2.xyzx).xyz).xxxx)).y;
                    r1.z = asuint((rsqrt(asfloat(r1.yyyy)))).z;
                    precise float4 fxo_shader_fxo_precise_10303 = asfloat(r1.zzzz) * asfloat(r2.xxyz);
                    r2.xzw = asuint((fxo_shader_fxo_precise_10303)).xzw;
                }
            }
        }
        else {
            if (fxo_selection1 == true) {
                if (fxo_selection0 == true) {
                    precise float4 fxo_shader_fxo_precise_6617 = asfloat(r0.xyzx) * float4(lightMultipliers.x, lightMultipliers.y, lightMultipliers.z, lightMultipliers.w).zzzz;
                    r0.xyz = asuint((fxo_shader_fxo_precise_6617)).xyz;
                    precise float4 fxo_shader_fxo_precise_6814 = mad(float4(lightMultipliers.x, lightMultipliers.y, lightMultipliers.z, lightMultipliers.w).yyyy, asfloat(r4.xyzx), asfloat(r0.xyzx));
                    r0.xyz = asuint((fxo_shader_fxo_precise_6814)).xyz;
                    precise float4 fxo_shader_fxo_precise_7033 = asfloat(r0.xyzx) + float4(selfIllumLight.x, selfIllumLight.y, selfIllumLight.z, g_visibilityTunnelCompensation).xyzx;
                    r0.xyz = asuint((fxo_shader_fxo_precise_7033)).xyz;
                    precise float4 fxo_shader_fxo_precise_7236 = asfloat(r0.xyzx) * asfloat(r2.xyzx);
                    r2.xyz = asuint((fxo_shader_fxo_precise_7236)).xyz;
                    precise float4 fxo_shader_fxo_precise_7358 = asfloat(r2.xyzw) * float4(TintlColor.x, TintlColor.y, TintlColor.z, TintlColor.w).xyzw;
                    r0.xyzw = asuint((fxo_shader_fxo_precise_7358)).xyzw;
                    precise float4 fxo_shader_fxo_precise_7533 = asfloat(r0.xyzx) * float4(lightMultipliers.x, lightMultipliers.y, lightMultipliers.z, lightMultipliers.w).xxxx;
                    o3.xyz = (fxo_shader_fxo_precise_7533).xyz;
                    r0.x = asuint((asfloat((float4(0.0f, 0.0f, 0.0f, 0.0f) != float4(g_fogParams.m_colorEdgeFog.x, g_fogParams.m_colorEdgeFog.y, g_fogParams.m_colorEdgeFog.z, g_fogParams.m_colorEdgeFog.w).wwww) ? 0xffffffffu : 0u))).x;
                    precise float4 fxo_shader_fxo_precise_7942 = asfloat(r3.xzxz) + (-float4(g_fogParams.m_innerBB.x, g_fogParams.m_innerBB.y, g_fogParams.m_innerBB.z, g_fogParams.m_innerBB.w).xyzw);
                    r2.xyzw = asuint((fxo_shader_fxo_precise_7942)).xyzw;
                    precise float4 fxo_shader_fxo_precise_8164 = saturate(asfloat(r2.xyzw) * float4(g_fogParams.m_outerBB.x, g_fogParams.m_outerBB.y, g_fogParams.m_outerBB.z, g_fogParams.m_outerBB.w).xyzw);
                    r2.xyzw = asuint((fxo_shader_fxo_precise_8164)).xyzw;
                    r0.yz = asuint((max(asfloat(r2.yywy), asfloat(r2.xxzx)))).yz;
                    r0.y = asuint((max(asfloat(r0.zzzz), asfloat(r0.yyyy)))).y;
                    precise float4 fxo_shader_fxo_precise_8523 = mad((-asfloat(r3.yyyy)), (0.001f).xxxx, float4(g_fogParams.m_scatterStartEnabled.x, g_fogParams.m_scatterStartEnabled.y, g_fogParams.m_scatterStartEnabled.z, g_fogParams.m_scatterStartEnabled.w).zzzz);
                    r0.z = asuint((fxo_shader_fxo_precise_8523)).z;
                    precise float4 fxo_shader_fxo_precise_8804 = saturate(asfloat(r0.zzzz) * float4(g_fogParams.m_scatterStartEnabled.x, g_fogParams.m_scatterStartEnabled.y, g_fogParams.m_scatterStartEnabled.z, g_fogParams.m_scatterStartEnabled.w).wwww);
                    r0.z = asuint((fxo_shader_fxo_precise_8804)).z;
                    precise float4 fxo_shader_fxo_precise_9075 = asfloat(r0.zzzz) * asfloat(r0.yyyy);
                    r0.y = asuint((fxo_shader_fxo_precise_9075)).y;
                    r0.x = (r0.yyyy & r0.xxxx).x;
                    r0.y = asuint((max(float4(g_fogParams.m_scatterColorSunExp.x, g_fogParams.m_scatterColorSunExp.y, g_fogParams.m_scatterColorSunExp.z, g_fogParams.m_scatterColorSunExp.w).wwww, (1e-04f).xxxx))).y;
                    precise float4 fxo_shader_fxo_precise_9425 = asfloat(r3.xyzx) + (-float4(g_cameraPos.x, g_cameraPos.y, g_cameraPos.z, g_cameraPos.w).xyzx);
                    r2.xyz = asuint((fxo_shader_fxo_precise_9425)).xyz;
                    r0.z = asuint((dot(asfloat(r2.xyzx).xyz, asfloat(r2.xyzx).xyz).xxxx)).z;
                    r1.z = asuint((rsqrt(asfloat(r0.zzzz)))).z;
                    precise float4 fxo_shader_fxo_precise_9730 = asfloat(r1.zzzz) * asfloat(r2.xxyz);
                    r2.xzw = asuint((fxo_shader_fxo_precise_9730)).xzw;
                }
                else {

                    v0.xyzw = input.position0;
                    v1.x = asfloat(input.normal0);
                    v2.xyzw = input.color0;
                    v3.xy = input.texcoord0;

                    r0.x = asuint((dot(float4(g_world[0][0], g_world[0][1], g_world[0][2], g_world[0][3]).xyzx.xyz, float4(g_world[0][0], g_world[0][1], g_world[0][2], g_world[0][3]).xyzx.xyz).xxxx)).x;
                    r0.x = asuint((sqrt(asfloat(r0.xxxx)))).x;
                    r1.x = asuint((dot(float4(g_world[1][0], g_world[1][1], g_world[1][2], g_world[1][3]).xyzx.xyz, float4(g_world[1][0], g_world[1][1], g_world[1][2], g_world[1][3]).xyzx.xyz).xxxx)).x;
                    r0.z = asuint((sqrt(asfloat(r1.xxxx)))).z;
                    r1.x = asuint((dot(float4(g_world[2][0], g_world[2][1], g_world[2][2], g_world[2][3]).xyzx.xyz, float4(g_world[2][0], g_world[2][1], g_world[2][2], g_world[2][3]).xyzx.xyz).xxxx)).x;
                    r1.x = asuint((sqrt(asfloat(r1.xxxx)))).x;
                    r2.xz = asuint((v0.xxyx)).xz;
                    r2.yw = asuint((float4(0.0f, 1.0f, 0.0f, 1.0f))).yw;
                    r0.yw = asuint((float4(g_world[3][0], g_world[3][1], g_world[3][2], g_world[3][3]).xxxy)).yw;
                    r3.x = asuint((dot(asfloat(r2.xyxx).xy, asfloat(r0.xyxx).xy).xxxx)).x;
                    r3.y = asuint((dot(asfloat(r2.zwzz).xy, asfloat(r0.zwzz).xy).xxxx)).y;
                    r2.x = asuint((v0.zzzz)).x;
                    r2.y = asuint(((1.0f).xxxx)).y;
                    r1.y = asuint((float4(g_world[3][0], g_world[3][1], g_world[3][2], g_world[3][3]).zzzz)).y;
                    r3.z = asuint((dot(asfloat(r2.xyxx).xy, asfloat(r1.xyxx).xy).xxxx)).z;
                    r1.y = (asuint(v1.xxxx) >> ((8u).xxxx & 31u)).y;
                    r1.z = (asuint(v1.xxxx) >> ((16u).xxxx & 31u)).z;
                    r0.yw = (r1.yyyz & uint4(0u, 255u, 0u, 255u)).yw;
                    r2.yz = asuint((float4(r0.yywy))).yz;
                    r0.y = (asuint(v1.xxxx) & (255u).xxxx).y;
                    r2.x = asuint((float4(r0.yyyy))).x;
                    precise float4 fxo_shader_fxo_precise_1564 = mad(asfloat(r2.xxyz), float4(0.0f, 0.007874016f, 0.007874016f, 0.007874016f), float4(0.0f, -1.0f, -1.0f, -1.0f));
                    r1.yzw = asuint((fxo_shader_fxo_precise_1564)).yzw;
                    precise float4 fxo_shader_fxo_precise_1731 = asfloat(r0.zzzx) * asfloat(r1.zzzy);
                    r0.yw = asuint((fxo_shader_fxo_precise_1731)).yw;
                    precise float4 fxo_shader_fxo_precise_1851 = asfloat(r1.xxxx) * asfloat(r1.wwww);
                    r0.z = asuint((fxo_shader_fxo_precise_1851)).z;
                    r0.x = asuint((dot(asfloat(r0.yzwy).xyz, asfloat(r0.yzwy).xyz).xxxx)).x;
                    r0.x = asuint((rsqrt(asfloat(r0.xxxx)))).x;
                    precise float4 fxo_shader_fxo_precise_2094 = asfloat(r0.xxxx) * asfloat(r0.yyzw);
                    r0.yzw = asuint((fxo_shader_fxo_precise_2094)).yzw;
                    precise float4 fxo_shader_fxo_precise_2216 = asfloat(r3.yyyy) * float4(g_viewProjMat[1][0], g_viewProjMat[1][1], g_viewProjMat[1][2], g_viewProjMat[1][3]).xyzw;
                    r1.xyzw = asuint((fxo_shader_fxo_precise_2216)).xyzw;
                    precise float4 fxo_shader_fxo_precise_2419 = mad(asfloat(r3.xxxx), float4(g_viewProjMat[0][0], g_viewProjMat[0][1], g_viewProjMat[0][2], g_viewProjMat[0][3]).xyzw, asfloat(r1.xyzw));
                    r1.xyzw = asuint((fxo_shader_fxo_precise_2419)).xyzw;
                    precise float4 fxo_shader_fxo_precise_2644 = mad(asfloat(r3.zzzz), float4(g_viewProjMat[2][0], g_viewProjMat[2][1], g_viewProjMat[2][2], g_viewProjMat[2][3]).xyzw, asfloat(r1.xyzw));
                    r1.xyzw = asuint((fxo_shader_fxo_precise_2644)).xyzw;
                    precise float4 fxo_shader_fxo_precise_2869 = asfloat(r1.xyzw) + float4(g_viewProjMat[3][0], g_viewProjMat[3][1], g_viewProjMat[3][2], g_viewProjMat[3][3]).xyzw;
                    r1.xyzw = asuint((fxo_shader_fxo_precise_2869)).xyzw;
                    precise float4 fxo_shader_fxo_precise_3072 = asfloat(r1.zzzz) + (-float4(diffuseUVSpeedAlphaOffset.x, diffuseUVSpeedAlphaOffset.y, diffuseUVSpeedAlphaOffset.z, diffuseUVSpeedAlphaOffset.w).wwww);
                    o0.z = (fxo_shader_fxo_precise_3072).z;
                    precise float4 fxo_shader_fxo_precise_3296 = v3.xyxx + float4(distortion_UV_Speed_Amount.x, distortion_UV_Speed_Amount.y, distortion_UV_Speed_Amount.z, distortion_UV_Speed_Amount.w).xyxx;
                    o2.xy = (fxo_shader_fxo_precise_3296).xy;
                    precise float4 fxo_shader_fxo_precise_3514 = v3.xyxx + float4(diffuseUVSpeedAlphaOffset.x, diffuseUVSpeedAlphaOffset.y, diffuseUVSpeedAlphaOffset.z, diffuseUVSpeedAlphaOffset.w).xyxx;
                    r2.xy = asuint((fxo_shader_fxo_precise_3514)).xy;
                    precise float4 fxo_shader_fxo_precise_3736 = (-v2.wwww) + float4(diffuseUVSpeedAlphaOffset.x, diffuseUVSpeedAlphaOffset.y, diffuseUVSpeedAlphaOffset.z, diffuseUVSpeedAlphaOffset.w).zzzz;
                    r1.z = asuint((fxo_shader_fxo_precise_3736)).z;
                    precise float4 fxo_shader_fxo_precise_3959 = abs(asfloat(r1.zzzz)) * float4(distortion_UV_Speed_Amount.x, distortion_UV_Speed_Amount.y, distortion_UV_Speed_Amount.z, distortion_UV_Speed_Amount.w).zzzw;
                    r2.zw = asuint((fxo_shader_fxo_precise_3959)).zw;
                    precise float4 fxo_shader_fxo_precise_4199 = mad(asfloat(r2.zwzz), float4(0.5f, 0.5f, 0.0f, 0.0f), asfloat(r2.xyxx));
                    o1.xy = (fxo_shader_fxo_precise_4199).xy;
                    o1.zw = ((-asfloat(r2.zzzw))).zw;
                    precise float4 fxo_shader_fxo_precise_4385 = float4(g_HDRParams.x, g_HDRParams.y, g_HDRParams.z, g_HDRParams.w).yyyy * float4(g_sunLight.m_color.x, g_sunLight.m_color.y, g_sunLight.m_color.z, g_sunLight.m_color.w).xyzx;
                    r2.xyz = asuint((fxo_shader_fxo_precise_4385)).xyz;
                    r0.x = asuint(((1.0f).xxxx)).x;
                    r4.x = asuint((dot(float4(g_sh9[0].x, g_sh9[0].y, g_sh9[0].z, g_sh9[0].w).xyzw.xyzw, asfloat(r0.xyzw).xyzw).xxxx)).x;
                    r4.y = asuint((dot(float4(g_sh9[1].x, g_sh9[1].y, g_sh9[1].z, g_sh9[1].w).xyzw.xyzw, asfloat(r0.xyzw).xyzw).xxxx)).y;
                    r4.z = asuint((dot(float4(g_sh9[2].x, g_sh9[2].y, g_sh9[2].z, g_sh9[2].w).xyzw.xyzw, asfloat(r0.xyzw).xyzw).xxxx)).z;
                    r0.xyz = asuint((max(asfloat(r4.xyzx), float4(1e-04f, 1e-04f, 1e-04f, 0.0f)))).xyz;
                    precise float4 fxo_shader_fxo_precise_5129 = asfloat(r0.xyzx) * float4(lightMultipliers.x, lightMultipliers.y, lightMultipliers.z, lightMultipliers.w).zzzz;
                    r0.xyz = asuint((fxo_shader_fxo_precise_5129)).xyz;
                    precise float4 fxo_shader_fxo_precise_5326 = mad(float4(lightMultipliers.x, lightMultipliers.y, lightMultipliers.z, lightMultipliers.w).yyyy, asfloat(r2.xyzx), asfloat(r0.xyzx));
                    r0.xyz = asuint((fxo_shader_fxo_precise_5326)).xyz;
                    precise float4 fxo_shader_fxo_precise_5545 = asfloat(r0.xyzx) + float4(selfIllumLight.x, selfIllumLight.y, selfIllumLight.z, g_visibilityTunnelCompensation).xyzx;
                    r0.xyz = asuint((fxo_shader_fxo_precise_5545)).xyz;
                    precise float4 fxo_shader_fxo_precise_5748 = asfloat(r0.xyzx) * v2.xyzx;
                    r0.xyz = asuint((fxo_shader_fxo_precise_5748)).xyz;
                    r0.w = asuint((v2.wwww)).w;
                    precise float4 fxo_shader_fxo_precise_5893 = asfloat(r0.xyzw) * float4(TintlColor.x, TintlColor.y, TintlColor.z, TintlColor.w).xyzw;
                    r0.xyzw = asuint((fxo_shader_fxo_precise_5893)).xyzw;
                    precise float4 fxo_shader_fxo_precise_6068 = asfloat(r0.xyzx) * float4(lightMultipliers.x, lightMultipliers.y, lightMultipliers.z, lightMultipliers.w).xxxx;
                    o3.xyz = (fxo_shader_fxo_precise_6068).xyz;
                    r0.x = asuint((asfloat((float4(0.0f, 0.0f, 0.0f, 0.0f) != float4(g_fogParams.m_colorEdgeFog.x, g_fogParams.m_colorEdgeFog.y, g_fogParams.m_colorEdgeFog.z, g_fogParams.m_colorEdgeFog.w).wwww) ? 0xffffffffu : 0u))).x;
                    precise float4 fxo_shader_fxo_precise_6477 = asfloat(r3.xzxz) + (-float4(g_fogParams.m_innerBB.x, g_fogParams.m_innerBB.y, g_fogParams.m_innerBB.z, g_fogParams.m_innerBB.w).xyzw);
                    r2.xyzw = asuint((fxo_shader_fxo_precise_6477)).xyzw;
                    precise float4 fxo_shader_fxo_precise_6699 = saturate(asfloat(r2.xyzw) * float4(g_fogParams.m_outerBB.x, g_fogParams.m_outerBB.y, g_fogParams.m_outerBB.z, g_fogParams.m_outerBB.w).xyzw);
                    r2.xyzw = asuint((fxo_shader_fxo_precise_6699)).xyzw;
                    r0.yz = asuint((max(asfloat(r2.yywy), asfloat(r2.xxzx)))).yz;
                    r0.y = asuint((max(asfloat(r0.zzzz), asfloat(r0.yyyy)))).y;
                    precise float4 fxo_shader_fxo_precise_7058 = mad((-asfloat(r3.yyyy)), (0.001f).xxxx, float4(g_fogParams.m_scatterStartEnabled.x, g_fogParams.m_scatterStartEnabled.y, g_fogParams.m_scatterStartEnabled.z, g_fogParams.m_scatterStartEnabled.w).zzzz);
                    r0.z = asuint((fxo_shader_fxo_precise_7058)).z;
                    precise float4 fxo_shader_fxo_precise_7339 = saturate(asfloat(r0.zzzz) * float4(g_fogParams.m_scatterStartEnabled.x, g_fogParams.m_scatterStartEnabled.y, g_fogParams.m_scatterStartEnabled.z, g_fogParams.m_scatterStartEnabled.w).wwww);
                    r0.z = asuint((fxo_shader_fxo_precise_7339)).z;
                    precise float4 fxo_shader_fxo_precise_7610 = asfloat(r0.zzzz) * asfloat(r0.yyyy);
                    r0.y = asuint((fxo_shader_fxo_precise_7610)).y;
                    r0.x = (r0.yyyy & r0.xxxx).x;
                    r0.y = asuint((max(float4(g_fogParams.m_scatterColorSunExp.x, g_fogParams.m_scatterColorSunExp.y, g_fogParams.m_scatterColorSunExp.z, g_fogParams.m_scatterColorSunExp.w).wwww, (1e-04f).xxxx))).y;
                    precise float4 fxo_shader_fxo_precise_7960 = asfloat(r3.xyzx) + (-float4(g_cameraPos.x, g_cameraPos.y, g_cameraPos.z, g_cameraPos.w).xyzx);
                    r2.xyz = asuint((fxo_shader_fxo_precise_7960)).xyz;
                    r0.z = asuint((dot(asfloat(r2.xyzx).xyz, asfloat(r2.xyzx).xyz).xxxx)).z;
                    r1.z = asuint((rsqrt(asfloat(r0.zzzz)))).z;
                    precise float4 fxo_shader_fxo_precise_8265 = asfloat(r1.zzzz) * asfloat(r2.xxyz);
                    r2.xzw = asuint((fxo_shader_fxo_precise_8265)).xzw;
                    r3.w = asuint((asfloat(((0.001f).xxxx < abs(asfloat(r2.yyyy))) ? 0xffffffffu : 0u))).w;
                    r2.y = asuint((asuint(asfloat(r3.wwww)) != 0u ? asfloat(r2.yyyy) : (0.001f).xxxx)).y;
                    precise float4 fxo_shader_fxo_precise_8565 = asfloat(r2.yyyy) * float4(g_fogParams.m_densityHeightFalloffDistance.x, g_fogParams.m_densityHeightFalloffDistance.y, g_fogParams.m_densityHeightFalloffDistance.z, g_fogParams.m_densityHeightFalloffDistance.w).yyyy;
                    r2.y = asuint((fxo_shader_fxo_precise_8565)).y;
                    r3.w = asuint((exp2((-asfloat(r2.yyyy))))).w;
                    precise float4 fxo_shader_fxo_precise_8912 = (-asfloat(r3.wwww)) + (1.0f).xxxx;
                    r3.w = asuint((fxo_shader_fxo_precise_8912)).w;
                    precise float4 fxo_shader_fxo_precise_9028 = asfloat(r3.wwww) * float4(g_fogParamsView.x, g_fogParamsView.y, g_fogParamsView.z, g_fogParamsView.w).xxxx;
                    r3.w = asuint((fxo_shader_fxo_precise_9028)).w;
                    precise float4 fxo_shader_fxo_precise_9217 = asfloat(r3.wwww) / asfloat(r2.yyyy);
                    r2.y = asuint((fxo_shader_fxo_precise_9217)).y;
                    precise float4 fxo_shader_fxo_precise_9335 = mad(asfloat(r0.zzzz), asfloat(r1.zzzz), (-float4(g_fogParams.m_densityHeightFalloffDistance.x, g_fogParams.m_densityHeightFalloffDistance.y, g_fogParams.m_densityHeightFalloffDistance.z, g_fogParams.m_densityHeightFalloffDistance.w).zzzz));
                    r3.w = asuint((fxo_shader_fxo_precise_9335)).w;
                    r3.w = asuint((max(asfloat(r3.wwww), (0.0f).xxxx))).w;
                    precise float4 fxo_shader_fxo_precise_9716 = asfloat(r2.yyyy) * asfloat(r3.wwww);
                    r3.w = asuint((fxo_shader_fxo_precise_9716)).w;
                }
            }
            else {
                if (fxo_selection0 == true) {

                    v0.xyzw = input.position0;
                    v1.x = asfloat(input.normal0);
                    v2.xyzw = input.color0;
                    v3.xy = input.texcoord0;

                    r0.x = asuint((dot(float4(g_world[0][0], g_world[0][1], g_world[0][2], g_world[0][3]).xyzx.xyz, float4(g_world[0][0], g_world[0][1], g_world[0][2], g_world[0][3]).xyzx.xyz).xxxx)).x;
                    r0.x = asuint((sqrt(asfloat(r0.xxxx)))).x;
                    r1.x = asuint((dot(float4(g_world[1][0], g_world[1][1], g_world[1][2], g_world[1][3]).xyzx.xyz, float4(g_world[1][0], g_world[1][1], g_world[1][2], g_world[1][3]).xyzx.xyz).xxxx)).x;
                    r0.z = asuint((sqrt(asfloat(r1.xxxx)))).z;
                    r1.x = asuint((dot(float4(g_world[2][0], g_world[2][1], g_world[2][2], g_world[2][3]).xyzx.xyz, float4(g_world[2][0], g_world[2][1], g_world[2][2], g_world[2][3]).xyzx.xyz).xxxx)).x;
                    r1.x = asuint((sqrt(asfloat(r1.xxxx)))).x;
                    r2.xz = asuint((v0.xxyx)).xz;
                    r2.yw = asuint((float4(0.0f, 1.0f, 0.0f, 1.0f))).yw;
                    r0.yw = asuint((float4(g_world[3][0], g_world[3][1], g_world[3][2], g_world[3][3]).xxxy)).yw;
                    r3.x = asuint((dot(asfloat(r2.xyxx).xy, asfloat(r0.xyxx).xy).xxxx)).x;
                    r3.y = asuint((dot(asfloat(r2.zwzz).xy, asfloat(r0.zwzz).xy).xxxx)).y;
                    r2.x = asuint((v0.zzzz)).x;
                    r2.y = asuint(((1.0f).xxxx)).y;
                    r1.y = asuint((float4(g_world[3][0], g_world[3][1], g_world[3][2], g_world[3][3]).zzzz)).y;
                    r3.z = asuint((dot(asfloat(r2.xyxx).xy, asfloat(r1.xyxx).xy).xxxx)).z;
                    r1.y = (asuint(v1.xxxx) >> ((8u).xxxx & 31u)).y;
                    r1.z = (asuint(v1.xxxx) >> ((16u).xxxx & 31u)).z;
                    r0.yw = (r1.yyyz & uint4(0u, 255u, 0u, 255u)).yw;
                    r2.yz = asuint((float4(r0.yywy))).yz;
                    r0.y = (asuint(v1.xxxx) & (255u).xxxx).y;
                    r2.x = asuint((float4(r0.yyyy))).x;
                    precise float4 fxo_shader_fxo_precise_1564 = mad(asfloat(r2.xxyz), float4(0.0f, 0.007874016f, 0.007874016f, 0.007874016f), float4(0.0f, -1.0f, -1.0f, -1.0f));
                    r1.yzw = asuint((fxo_shader_fxo_precise_1564)).yzw;
                    precise float4 fxo_shader_fxo_precise_1731 = asfloat(r0.xzxx) * asfloat(r1.yzyy);
                    r0.xy = asuint((fxo_shader_fxo_precise_1731)).xy;
                    precise float4 fxo_shader_fxo_precise_1851 = asfloat(r1.xxxx) * asfloat(r1.wwww);
                    r0.z = asuint((fxo_shader_fxo_precise_1851)).z;
                    r0.w = asuint((dot(asfloat(r0.xyzx).xyz, asfloat(r0.xyzx).xyz).xxxx)).w;
                    r0.w = asuint((rsqrt(asfloat(r0.wwww)))).w;
                    precise float4 fxo_shader_fxo_precise_2094 = asfloat(r0.wwww) * asfloat(r0.xyzx);
                    r0.xyz = asuint((fxo_shader_fxo_precise_2094)).xyz;
                    precise float4 fxo_shader_fxo_precise_2216 = asfloat(r3.yyyy) * float4(g_viewProjMat[1][0], g_viewProjMat[1][1], g_viewProjMat[1][2], g_viewProjMat[1][3]).xyzw;
                    r1.xyzw = asuint((fxo_shader_fxo_precise_2216)).xyzw;
                    precise float4 fxo_shader_fxo_precise_2419 = mad(asfloat(r3.xxxx), float4(g_viewProjMat[0][0], g_viewProjMat[0][1], g_viewProjMat[0][2], g_viewProjMat[0][3]).xyzw, asfloat(r1.xyzw));
                    r1.xyzw = asuint((fxo_shader_fxo_precise_2419)).xyzw;
                    precise float4 fxo_shader_fxo_precise_2644 = mad(asfloat(r3.zzzz), float4(g_viewProjMat[2][0], g_viewProjMat[2][1], g_viewProjMat[2][2], g_viewProjMat[2][3]).xyzw, asfloat(r1.xyzw));
                    r1.xyzw = asuint((fxo_shader_fxo_precise_2644)).xyzw;
                    precise float4 fxo_shader_fxo_precise_2869 = asfloat(r1.xyzw) + float4(g_viewProjMat[3][0], g_viewProjMat[3][1], g_viewProjMat[3][2], g_viewProjMat[3][3]).xyzw;
                    r1.xyzw = asuint((fxo_shader_fxo_precise_2869)).xyzw;
                    precise float4 fxo_shader_fxo_precise_3072 = asfloat(r1.zzzz) + (-float4(diffuseUVSpeedAlphaOffset.x, diffuseUVSpeedAlphaOffset.y, diffuseUVSpeedAlphaOffset.z, diffuseUVSpeedAlphaOffset.w).wwww);
                    o0.z = (fxo_shader_fxo_precise_3072).z;
                    precise float4 fxo_shader_fxo_precise_3296 = (-asfloat(r3.xyzx)) + float4(g_cameraPos.x, g_cameraPos.y, g_cameraPos.z, g_cameraPos.w).xyzx;
                    r2.xyz = asuint((fxo_shader_fxo_precise_3296)).xyz;
                    r0.w = asuint((dot(asfloat(r2.xyzx).xyz, asfloat(r2.xyzx).xyz).xxxx)).w;
                    r0.w = asuint((rsqrt(asfloat(r0.wwww)))).w;
                    precise float4 fxo_shader_fxo_precise_3601 = asfloat(r0.wwww) * asfloat(r2.xyzx);
                    r2.xyz = asuint((fxo_shader_fxo_precise_3601)).xyz;
                    r0.x = asuint((dot(asfloat(r2.xyzx).xyz, asfloat(r0.xyzx).xyz).xxxx)).x;
                    precise float4 fxo_shader_fxo_precise_3800 = (-abs(asfloat(r0.xxxx))) + (1.0f).xxxx;
                    r0.x = asuint((fxo_shader_fxo_precise_3800)).x;
                    r0.x = asuint((log2(asfloat(r0.xxxx)))).x;
                    precise float4 fxo_shader_fxo_precise_3968 = asfloat(r0.xxxx) * float4(alphaFadeAmountFresnel.x, alphaFadeAmountFresnel.y, alphaFadeAmountFresnel.z, alphaFadeAmountFresnel.w).zzzz;
                    r0.x = asuint((fxo_shader_fxo_precise_3968)).x;
                    r0.x = asuint((exp2(asfloat(r0.xxxx)))).x;
                    precise float4 fxo_shader_fxo_precise_4232 = (-v2.xyzx) + float4(FreshnelColor.x, FreshnelColor.y, FreshnelColor.z, FreshnelColor.w).xyzx;
                    r2.xyz = asuint((fxo_shader_fxo_precise_4232)).xyz;
                    precise float4 fxo_shader_fxo_precise_4411 = mad((-v2.wwww), float4(alphaFadeAmountFresnel.x, alphaFadeAmountFresnel.y, alphaFadeAmountFresnel.z, alphaFadeAmountFresnel.w).wwww, (-v2.wwww));
                    r2.w = asuint((fxo_shader_fxo_precise_4411)).w;
                    precise float4 fxo_shader_fxo_precise_4638 = mad(asfloat(r0.xxxx), asfloat(r2.xyzw), v2.xyzw);
                    r0.xyzw = asuint((fxo_shader_fxo_precise_4638)).xyzw;
                    precise float4 fxo_shader_fxo_precise_4775 = v3.xyxx + float4(distortion_UV_Speed_Amount.x, distortion_UV_Speed_Amount.y, distortion_UV_Speed_Amount.z, distortion_UV_Speed_Amount.w).xyxx;
                    o2.xy = (fxo_shader_fxo_precise_4775).xy;
                    precise float4 fxo_shader_fxo_precise_4993 = v3.xyxx + float4(diffuseUVSpeedAlphaOffset.x, diffuseUVSpeedAlphaOffset.y, diffuseUVSpeedAlphaOffset.z, diffuseUVSpeedAlphaOffset.w).xyxx;
                    r2.xy = asuint((fxo_shader_fxo_precise_4993)).xy;
                    precise float4 fxo_shader_fxo_precise_5215 = (-asfloat(r0.wwww)) + float4(diffuseUVSpeedAlphaOffset.x, diffuseUVSpeedAlphaOffset.y, diffuseUVSpeedAlphaOffset.z, diffuseUVSpeedAlphaOffset.w).zzzz;
                    r1.z = asuint((fxo_shader_fxo_precise_5215)).z;
                    precise float4 fxo_shader_fxo_precise_5447 = abs(asfloat(r1.zzzz)) * float4(distortion_UV_Speed_Amount.x, distortion_UV_Speed_Amount.y, distortion_UV_Speed_Amount.z, distortion_UV_Speed_Amount.w).zzzw;
                    r2.zw = asuint((fxo_shader_fxo_precise_5447)).zw;
                    precise float4 fxo_shader_fxo_precise_5687 = mad(asfloat(r2.zwzz), float4(0.5f, 0.5f, 0.0f, 0.0f), asfloat(r2.xyxx));
                    o1.xy = (fxo_shader_fxo_precise_5687).xy;
                    o1.zw = ((-asfloat(r2.zzzw))).zw;
                    precise float4 fxo_shader_fxo_precise_5873 = asfloat(r0.xyzw) * float4(TintlColor.x, TintlColor.y, TintlColor.z, TintlColor.w).xyzw;
                    r0.xyzw = asuint((fxo_shader_fxo_precise_5873)).xyzw;
                    precise float4 fxo_shader_fxo_precise_6048 = asfloat(r0.xyzx) * float4(lightMultipliers.x, lightMultipliers.y, lightMultipliers.z, lightMultipliers.w).xxxx;
                    o3.xyz = (fxo_shader_fxo_precise_6048).xyz;
                    r0.x = asuint((asfloat((float4(0.0f, 0.0f, 0.0f, 0.0f) != float4(g_fogParams.m_colorEdgeFog.x, g_fogParams.m_colorEdgeFog.y, g_fogParams.m_colorEdgeFog.z, g_fogParams.m_colorEdgeFog.w).wwww) ? 0xffffffffu : 0u))).x;
                    precise float4 fxo_shader_fxo_precise_6457 = asfloat(r3.xzxz) + (-float4(g_fogParams.m_innerBB.x, g_fogParams.m_innerBB.y, g_fogParams.m_innerBB.z, g_fogParams.m_innerBB.w).xyzw);
                    r2.xyzw = asuint((fxo_shader_fxo_precise_6457)).xyzw;
                    precise float4 fxo_shader_fxo_precise_6679 = saturate(asfloat(r2.xyzw) * float4(g_fogParams.m_outerBB.x, g_fogParams.m_outerBB.y, g_fogParams.m_outerBB.z, g_fogParams.m_outerBB.w).xyzw);
                    r2.xyzw = asuint((fxo_shader_fxo_precise_6679)).xyzw;
                    r0.yz = asuint((max(asfloat(r2.yywy), asfloat(r2.xxzx)))).yz;
                    r0.y = asuint((max(asfloat(r0.zzzz), asfloat(r0.yyyy)))).y;
                    precise float4 fxo_shader_fxo_precise_7038 = mad((-asfloat(r3.yyyy)), (0.001f).xxxx, float4(g_fogParams.m_scatterStartEnabled.x, g_fogParams.m_scatterStartEnabled.y, g_fogParams.m_scatterStartEnabled.z, g_fogParams.m_scatterStartEnabled.w).zzzz);
                    r0.z = asuint((fxo_shader_fxo_precise_7038)).z;
                    precise float4 fxo_shader_fxo_precise_7319 = saturate(asfloat(r0.zzzz) * float4(g_fogParams.m_scatterStartEnabled.x, g_fogParams.m_scatterStartEnabled.y, g_fogParams.m_scatterStartEnabled.z, g_fogParams.m_scatterStartEnabled.w).wwww);
                    r0.z = asuint((fxo_shader_fxo_precise_7319)).z;
                    precise float4 fxo_shader_fxo_precise_7590 = asfloat(r0.zzzz) * asfloat(r0.yyyy);
                    r0.y = asuint((fxo_shader_fxo_precise_7590)).y;
                    r0.x = (r0.yyyy & r0.xxxx).x;
                    r0.y = asuint((max(float4(g_fogParams.m_scatterColorSunExp.x, g_fogParams.m_scatterColorSunExp.y, g_fogParams.m_scatterColorSunExp.z, g_fogParams.m_scatterColorSunExp.w).wwww, (1e-04f).xxxx))).y;
                    precise float4 fxo_shader_fxo_precise_7940 = asfloat(r3.xyzx) + (-float4(g_cameraPos.x, g_cameraPos.y, g_cameraPos.z, g_cameraPos.w).xyzx);
                    r2.xyz = asuint((fxo_shader_fxo_precise_7940)).xyz;
                    r0.z = asuint((dot(asfloat(r2.xyzx).xyz, asfloat(r2.xyzx).xyz).xxxx)).z;
                    r1.z = asuint((rsqrt(asfloat(r0.zzzz)))).z;
                    precise float4 fxo_shader_fxo_precise_8245 = asfloat(r1.zzzz) * asfloat(r2.xxyz);
                    r2.xzw = asuint((fxo_shader_fxo_precise_8245)).xzw;
                    r3.w = asuint((asfloat(((0.001f).xxxx < abs(asfloat(r2.yyyy))) ? 0xffffffffu : 0u))).w;
                    r2.y = asuint((asuint(asfloat(r3.wwww)) != 0u ? asfloat(r2.yyyy) : (0.001f).xxxx)).y;
                    precise float4 fxo_shader_fxo_precise_8545 = asfloat(r2.yyyy) * float4(g_fogParams.m_densityHeightFalloffDistance.x, g_fogParams.m_densityHeightFalloffDistance.y, g_fogParams.m_densityHeightFalloffDistance.z, g_fogParams.m_densityHeightFalloffDistance.w).yyyy;
                    r2.y = asuint((fxo_shader_fxo_precise_8545)).y;
                    r3.w = asuint((exp2((-asfloat(r2.yyyy))))).w;
                    precise float4 fxo_shader_fxo_precise_8892 = (-asfloat(r3.wwww)) + (1.0f).xxxx;
                    r3.w = asuint((fxo_shader_fxo_precise_8892)).w;
                    precise float4 fxo_shader_fxo_precise_9008 = asfloat(r3.wwww) * float4(g_fogParamsView.x, g_fogParamsView.y, g_fogParamsView.z, g_fogParamsView.w).xxxx;
                    r3.w = asuint((fxo_shader_fxo_precise_9008)).w;
                    precise float4 fxo_shader_fxo_precise_9197 = asfloat(r3.wwww) / asfloat(r2.yyyy);
                    r2.y = asuint((fxo_shader_fxo_precise_9197)).y;
                    precise float4 fxo_shader_fxo_precise_9315 = mad(asfloat(r0.zzzz), asfloat(r1.zzzz), (-float4(g_fogParams.m_densityHeightFalloffDistance.x, g_fogParams.m_densityHeightFalloffDistance.y, g_fogParams.m_densityHeightFalloffDistance.z, g_fogParams.m_densityHeightFalloffDistance.w).zzzz));
                    r3.w = asuint((fxo_shader_fxo_precise_9315)).w;
                    r3.w = asuint((max(asfloat(r3.wwww), (0.0f).xxxx))).w;
                    precise float4 fxo_shader_fxo_precise_9696 = asfloat(r2.yyyy) * asfloat(r3.wwww);
                    r3.w = asuint((fxo_shader_fxo_precise_9696)).w;
                    r2.x = asuint((saturate(dot(asfloat(r2.xzwx).xyz, (-float4(g_sunLight.m_dir.x, g_sunLight.m_dir.y, g_sunLight.m_dir.z, 0.0f).xyzx).xyz).xxxx))).x;
                    r2.x = asuint((log2(asfloat(r2.xxxx)))).x;
                    precise float4 fxo_shader_fxo_precise_10012 = asfloat(r0.yyyy) * asfloat(r2.xxxx);
                    r0.y = asuint((fxo_shader_fxo_precise_10012)).y;
                    r0.y = asuint((exp2(asfloat(r0.yyyy)))).y;
                    precise float4 fxo_shader_fxo_precise_10179 = asfloat(r0.yyyy) * float4(g_fogParams.m_scatterColorSunExp.x, g_fogParams.m_scatterColorSunExp.y, g_fogParams.m_scatterColorSunExp.z, g_fogParams.m_scatterColorSunExp.w).xxyz;
                    r2.xzw = asuint((fxo_shader_fxo_precise_10179)).xzw;
                    precise float4 fxo_shader_fxo_precise_10442 = mad(asfloat(r0.zzzz), asfloat(r1.zzzz), (-float4(g_fogParams.m_scatterStartEnabled.x, g_fogParams.m_scatterStartEnabled.y, g_fogParams.m_scatterStartEnabled.z, g_fogParams.m_scatterStartEnabled.w).xxxx));
                    r0.y = asuint((fxo_shader_fxo_precise_10442)).y;
                    r0.y = asuint((max(asfloat(r0.yyyy), (0.0f).xxxx))).y;
                    precise float4 fxo_shader_fxo_precise_10789 = asfloat(r0.yyyy) * asfloat(r2.yyyy);
                    r0.y = asuint((fxo_shader_fxo_precise_10789)).y;
                    r0.y = asuint((exp2((-asfloat(r0.yyyy))))).y;
                    r0.y = asuint((min(asfloat(r0.yyyy), (1.0f).xxxx))).y;
                    precise float4 fxo_shader_fxo_precise_11018 = (-asfloat(r0.yyyy)) + (1.0f).xxxx;
                    r0.y = asuint((fxo_shader_fxo_precise_11018)).y;
                    precise float4 fxo_shader_fxo_precise_11136 = (-asfloat(r0.yyyy)) + (1.0f).xxxx;
                    r1.z = asuint((fxo_shader_fxo_precise_11136)).z;
                    precise float4 fxo_shader_fxo_precise_11254 = mad(asfloat(r0.xxxx), asfloat(r1.zzzz), asfloat(r0.yyyy));
                    r0.y = asuint((fxo_shader_fxo_precise_11254)).y;
                    precise float4 fxo_shader_fxo_precise_11396 = asfloat(r0.yyyy) * asfloat(r2.xzwx);
                    r2.xyz = asuint((fxo_shader_fxo_precise_11396)).xyz;
                    r0.y = asuint((exp2((-asfloat(r3.wwww))))).y;
                    r0.y = asuint((min(asfloat(r0.yyyy), (1.0f).xxxx))).y;
                    precise float4 fxo_shader_fxo_precise_11629 = (-asfloat(r0.yyyy)) + (1.0f).xxxx;
                    r0.y = asuint((fxo_shader_fxo_precise_11629)).y;
                    precise float4 fxo_shader_fxo_precise_11747 = (-asfloat(r0.yyyy)) + (1.0f).xxxx;
                    r1.z = asuint((fxo_shader_fxo_precise_11747)).z;
                }
                else {

                    v0.xyzw = input.position0;
                    v1.x = asfloat(input.normal0);
                    v2.xyzw = input.color0;
                    v3.xy = input.texcoord0;

                    r0.x = asuint((dot(float4(g_world[0][0], g_world[0][1], g_world[0][2], g_world[0][3]).xyzx.xyz, float4(g_world[0][0], g_world[0][1], g_world[0][2], g_world[0][3]).xyzx.xyz).xxxx)).x;
                    r0.x = asuint((sqrt(asfloat(r0.xxxx)))).x;
                    r1.x = asuint((dot(float4(g_world[1][0], g_world[1][1], g_world[1][2], g_world[1][3]).xyzx.xyz, float4(g_world[1][0], g_world[1][1], g_world[1][2], g_world[1][3]).xyzx.xyz).xxxx)).x;
                    r0.z = asuint((sqrt(asfloat(r1.xxxx)))).z;
                    r1.x = asuint((dot(float4(g_world[2][0], g_world[2][1], g_world[2][2], g_world[2][3]).xyzx.xyz, float4(g_world[2][0], g_world[2][1], g_world[2][2], g_world[2][3]).xyzx.xyz).xxxx)).x;
                    r1.x = asuint((sqrt(asfloat(r1.xxxx)))).x;
                    r2.xz = asuint((v0.xxyx)).xz;
                    r2.yw = asuint((float4(0.0f, 1.0f, 0.0f, 1.0f))).yw;
                    r0.yw = asuint((float4(g_world[3][0], g_world[3][1], g_world[3][2], g_world[3][3]).xxxy)).yw;
                    r3.x = asuint((dot(asfloat(r2.xyxx).xy, asfloat(r0.xyxx).xy).xxxx)).x;
                    r3.y = asuint((dot(asfloat(r2.zwzz).xy, asfloat(r0.zwzz).xy).xxxx)).y;
                    r0.x = asuint((v0.zzzz)).x;
                    r0.y = asuint(((1.0f).xxxx)).y;
                    r1.y = asuint((float4(g_world[3][0], g_world[3][1], g_world[3][2], g_world[3][3]).zzzz)).y;
                    r3.z = asuint((dot(asfloat(r0.xyxx).xy, asfloat(r1.xyxx).xy).xxxx)).z;
                    precise float4 fxo_shader_fxo_precise_1275 = asfloat(r3.yyyy) * float4(g_viewProjMat[1][0], g_viewProjMat[1][1], g_viewProjMat[1][2], g_viewProjMat[1][3]).xyzw;
                    r0.xyzw = asuint((fxo_shader_fxo_precise_1275)).xyzw;
                    precise float4 fxo_shader_fxo_precise_1478 = mad(asfloat(r3.xxxx), float4(g_viewProjMat[0][0], g_viewProjMat[0][1], g_viewProjMat[0][2], g_viewProjMat[0][3]).xyzw, asfloat(r0.xyzw));
                    r0.xyzw = asuint((fxo_shader_fxo_precise_1478)).xyzw;
                    precise float4 fxo_shader_fxo_precise_1703 = mad(asfloat(r3.zzzz), float4(g_viewProjMat[2][0], g_viewProjMat[2][1], g_viewProjMat[2][2], g_viewProjMat[2][3]).xyzw, asfloat(r0.xyzw));
                    r0.xyzw = asuint((fxo_shader_fxo_precise_1703)).xyzw;
                    precise float4 fxo_shader_fxo_precise_1928 = asfloat(r0.xyzw) + float4(g_viewProjMat[3][0], g_viewProjMat[3][1], g_viewProjMat[3][2], g_viewProjMat[3][3]).xyzw;
                    r0.xyzw = asuint((fxo_shader_fxo_precise_1928)).xyzw;
                    precise float4 fxo_shader_fxo_precise_2131 = asfloat(r0.zzzz) + (-float4(diffuseUVSpeedAlphaOffset.x, diffuseUVSpeedAlphaOffset.y, diffuseUVSpeedAlphaOffset.z, diffuseUVSpeedAlphaOffset.w).wwww);
                    o0.z = (fxo_shader_fxo_precise_2131).z;
                    precise float4 fxo_shader_fxo_precise_2355 = v3.xyxx + float4(distortion_UV_Speed_Amount.x, distortion_UV_Speed_Amount.y, distortion_UV_Speed_Amount.z, distortion_UV_Speed_Amount.w).xyxx;
                    o2.xy = (fxo_shader_fxo_precise_2355).xy;
                    precise float4 fxo_shader_fxo_precise_2573 = v3.xyxx + float4(diffuseUVSpeedAlphaOffset.x, diffuseUVSpeedAlphaOffset.y, diffuseUVSpeedAlphaOffset.z, diffuseUVSpeedAlphaOffset.w).xyxx;
                    r1.xy = asuint((fxo_shader_fxo_precise_2573)).xy;
                    precise float4 fxo_shader_fxo_precise_2795 = (-v2.wwww) + float4(diffuseUVSpeedAlphaOffset.x, diffuseUVSpeedAlphaOffset.y, diffuseUVSpeedAlphaOffset.z, diffuseUVSpeedAlphaOffset.w).zzzz;
                    r0.z = asuint((fxo_shader_fxo_precise_2795)).z;
                    precise float4 fxo_shader_fxo_precise_3018 = abs(asfloat(r0.zzzz)) * float4(distortion_UV_Speed_Amount.x, distortion_UV_Speed_Amount.y, distortion_UV_Speed_Amount.z, distortion_UV_Speed_Amount.w).zzzw;
                    r1.zw = asuint((fxo_shader_fxo_precise_3018)).zw;
                    precise float4 fxo_shader_fxo_precise_3258 = mad(asfloat(r1.zwzz), float4(0.5f, 0.5f, 0.0f, 0.0f), asfloat(r1.xyxx));
                    o1.xy = (fxo_shader_fxo_precise_3258).xy;
                    o1.zw = ((-asfloat(r1.zzzw))).zw;
                    precise float4 fxo_shader_fxo_precise_3440 = v2.xyzw * float4(TintlColor.x, TintlColor.y, TintlColor.z, TintlColor.w).xyzw;
                    r1.xyzw = asuint((fxo_shader_fxo_precise_3440)).xyzw;
                    precise float4 fxo_shader_fxo_precise_3606 = asfloat(r1.xyzx) * float4(lightMultipliers.x, lightMultipliers.y, lightMultipliers.z, lightMultipliers.w).xxxx;
                    o3.xyz = (fxo_shader_fxo_precise_3606).xyz;
                    r0.z = asuint((asfloat((float4(0.0f, 0.0f, 0.0f, 0.0f) != float4(g_fogParams.m_colorEdgeFog.x, g_fogParams.m_colorEdgeFog.y, g_fogParams.m_colorEdgeFog.z, g_fogParams.m_colorEdgeFog.w).wwww) ? 0xffffffffu : 0u))).z;
                    precise float4 fxo_shader_fxo_precise_4014 = asfloat(r3.xzxz) + (-float4(g_fogParams.m_innerBB.x, g_fogParams.m_innerBB.y, g_fogParams.m_innerBB.z, g_fogParams.m_innerBB.w).xyzw);
                    r2.xyzw = asuint((fxo_shader_fxo_precise_4014)).xyzw;
                    precise float4 fxo_shader_fxo_precise_4236 = saturate(asfloat(r2.xyzw) * float4(g_fogParams.m_outerBB.x, g_fogParams.m_outerBB.y, g_fogParams.m_outerBB.z, g_fogParams.m_outerBB.w).xyzw);
                    r2.xyzw = asuint((fxo_shader_fxo_precise_4236)).xyzw;
                    r1.xy = asuint((max(asfloat(r2.ywyy), asfloat(r2.xzxx)))).xy;
                    r1.x = asuint((max(asfloat(r1.yyyy), asfloat(r1.xxxx)))).x;
                    precise float4 fxo_shader_fxo_precise_4595 = mad((-asfloat(r3.yyyy)), (0.001f).xxxx, float4(g_fogParams.m_scatterStartEnabled.x, g_fogParams.m_scatterStartEnabled.y, g_fogParams.m_scatterStartEnabled.z, g_fogParams.m_scatterStartEnabled.w).zzzz);
                    r1.y = asuint((fxo_shader_fxo_precise_4595)).y;
                    precise float4 fxo_shader_fxo_precise_4876 = saturate(asfloat(r1.yyyy) * float4(g_fogParams.m_scatterStartEnabled.x, g_fogParams.m_scatterStartEnabled.y, g_fogParams.m_scatterStartEnabled.z, g_fogParams.m_scatterStartEnabled.w).wwww);
                    r1.y = asuint((fxo_shader_fxo_precise_4876)).y;
                    precise float4 fxo_shader_fxo_precise_5147 = asfloat(r1.yyyy) * asfloat(r1.xxxx);
                    r1.x = asuint((fxo_shader_fxo_precise_5147)).x;
                    r0.z = (r0.zzzz & r1.xxxx).z;
                    r1.x = asuint((max(float4(g_fogParams.m_scatterColorSunExp.x, g_fogParams.m_scatterColorSunExp.y, g_fogParams.m_scatterColorSunExp.z, g_fogParams.m_scatterColorSunExp.w).wwww, (1e-04f).xxxx))).x;
                    precise float4 fxo_shader_fxo_precise_5497 = asfloat(r3.xyzx) + (-float4(g_cameraPos.x, g_cameraPos.y, g_cameraPos.z, g_cameraPos.w).xyzx);
                    r2.xyz = asuint((fxo_shader_fxo_precise_5497)).xyz;
                    r1.y = asuint((dot(asfloat(r2.xyzx).xyz, asfloat(r2.xyzx).xyz).xxxx)).y;
                    r1.z = asuint((rsqrt(asfloat(r1.yyyy)))).z;
                    precise float4 fxo_shader_fxo_precise_5802 = asfloat(r1.zzzz) * asfloat(r2.xxyz);
                    r2.xzw = asuint((fxo_shader_fxo_precise_5802)).xzw;
                }
            }
        }
    }
    if (fxo_selection3 == true) {
        if (fxo_selection2 == true) {
            if (fxo_selection1 == true) {
                if (fxo_selection0 == true) {
                    r3.w = asuint((asfloat(((0.001f).xxxx < abs(asfloat(r2.yyyy))) ? 0xffffffffu : 0u))).w;
                    r2.y = asuint((asuint(asfloat(r3.wwww)) != 0u ? asfloat(r2.yyyy) : (0.001f).xxxx)).y;
                    precise float4 fxo_shader_fxo_precise_14677 = asfloat(r2.yyyy) * float4(g_fogParams.m_densityHeightFalloffDistance.x, g_fogParams.m_densityHeightFalloffDistance.y, g_fogParams.m_densityHeightFalloffDistance.z, g_fogParams.m_densityHeightFalloffDistance.w).yyyy;
                    r2.y = asuint((fxo_shader_fxo_precise_14677)).y;
                    r3.w = asuint((exp2((-asfloat(r2.yyyy))))).w;
                    precise float4 fxo_shader_fxo_precise_15026 = (-asfloat(r3.wwww)) + (1.0f).xxxx;
                    r3.w = asuint((fxo_shader_fxo_precise_15026)).w;
                    precise float4 fxo_shader_fxo_precise_15144 = asfloat(r3.wwww) * float4(g_fogParamsView.x, g_fogParamsView.y, g_fogParamsView.z, g_fogParamsView.w).xxxx;
                    r3.w = asuint((fxo_shader_fxo_precise_15144)).w;
                    precise float4 fxo_shader_fxo_precise_15335 = asfloat(r3.wwww) / asfloat(r2.yyyy);
                    r2.y = asuint((fxo_shader_fxo_precise_15335)).y;
                    precise float4 fxo_shader_fxo_precise_15455 = mad(asfloat(r0.zzzz), asfloat(r1.zzzz), (-float4(g_fogParams.m_densityHeightFalloffDistance.x, g_fogParams.m_densityHeightFalloffDistance.y, g_fogParams.m_densityHeightFalloffDistance.z, g_fogParams.m_densityHeightFalloffDistance.w).zzzz));
                    r3.w = asuint((fxo_shader_fxo_precise_15455)).w;
                    r3.w = asuint((max(asfloat(r3.wwww), (0.0f).xxxx))).w;
                    precise float4 fxo_shader_fxo_precise_15838 = asfloat(r2.yyyy) * asfloat(r3.wwww);
                    r3.w = asuint((fxo_shader_fxo_precise_15838)).w;
                    r2.x = asuint((saturate(dot(asfloat(r2.xzwx).xyz, (-float4(g_sunLight.m_dir.x, g_sunLight.m_dir.y, g_sunLight.m_dir.z, 0.0f).xyzx).xyz).xxxx))).x;
                    r2.x = asuint((log2(asfloat(r2.xxxx)))).x;
                    precise float4 fxo_shader_fxo_precise_16156 = asfloat(r0.yyyy) * asfloat(r2.xxxx);
                    r0.y = asuint((fxo_shader_fxo_precise_16156)).y;
                    r0.y = asuint((exp2(asfloat(r0.yyyy)))).y;
                    precise float4 fxo_shader_fxo_precise_16323 = asfloat(r0.yyyy) * float4(g_fogParams.m_scatterColorSunExp.x, g_fogParams.m_scatterColorSunExp.y, g_fogParams.m_scatterColorSunExp.z, g_fogParams.m_scatterColorSunExp.w).xxyz;
                    r2.xzw = asuint((fxo_shader_fxo_precise_16323)).xzw;
                    precise float4 fxo_shader_fxo_precise_16586 = mad(asfloat(r0.zzzz), asfloat(r1.zzzz), (-float4(g_fogParams.m_scatterStartEnabled.x, g_fogParams.m_scatterStartEnabled.y, g_fogParams.m_scatterStartEnabled.z, g_fogParams.m_scatterStartEnabled.w).xxxx));
                    r0.y = asuint((fxo_shader_fxo_precise_16586)).y;
                    r0.y = asuint((max(asfloat(r0.yyyy), (0.0f).xxxx))).y;
                    precise float4 fxo_shader_fxo_precise_16933 = asfloat(r0.yyyy) * asfloat(r2.yyyy);
                    r0.y = asuint((fxo_shader_fxo_precise_16933)).y;
                    r0.y = asuint((exp2((-asfloat(r0.yyyy))))).y;
                    r0.y = asuint((min(asfloat(r0.yyyy), (1.0f).xxxx))).y;
                    precise float4 fxo_shader_fxo_precise_17162 = (-asfloat(r0.yyyy)) + (1.0f).xxxx;
                    r0.y = asuint((fxo_shader_fxo_precise_17162)).y;
                    precise float4 fxo_shader_fxo_precise_17280 = (-asfloat(r0.yyyy)) + (1.0f).xxxx;
                    r1.z = asuint((fxo_shader_fxo_precise_17280)).z;
                    precise float4 fxo_shader_fxo_precise_17398 = mad(asfloat(r0.xxxx), asfloat(r1.zzzz), asfloat(r0.yyyy));
                    r0.y = asuint((fxo_shader_fxo_precise_17398)).y;
                    precise float4 fxo_shader_fxo_precise_17540 = asfloat(r0.yyyy) * asfloat(r2.xzwx);
                    r2.xyz = asuint((fxo_shader_fxo_precise_17540)).xyz;
                    r0.y = asuint((exp2((-asfloat(r3.wwww))))).y;
                    r0.y = asuint((min(asfloat(r0.yyyy), (1.0f).xxxx))).y;
                    precise float4 fxo_shader_fxo_precise_17773 = (-asfloat(r0.yyyy)) + (1.0f).xxxx;
                    r0.y = asuint((fxo_shader_fxo_precise_17773)).y;
                    precise float4 fxo_shader_fxo_precise_17891 = (-asfloat(r0.yyyy)) + (1.0f).xxxx;
                    r1.z = asuint((fxo_shader_fxo_precise_17891)).z;
                    precise float4 fxo_shader_fxo_precise_18009 = mad(asfloat(r0.xxxx), asfloat(r1.zzzz), asfloat(r0.yyyy));
                    r0.x = asuint((fxo_shader_fxo_precise_18009)).x;
                    precise float4 fxo_shader_fxo_precise_18151 = mad(float4(g_fogParams.m_colorEdgeFog.x, g_fogParams.m_colorEdgeFog.y, g_fogParams.m_colorEdgeFog.z, g_fogParams.m_colorEdgeFog.w).xyzx, asfloat(r0.xxxx), asfloat(r2.xyzx));
                    r2.xyz = asuint((fxo_shader_fxo_precise_18151)).xyz;
                    precise float4 fxo_shader_fxo_precise_18412 = asfloat(r2.xyzx) * float4(g_fogParams.m_scatterStartEnabled.x, g_fogParams.m_scatterStartEnabled.y, g_fogParams.m_scatterStartEnabled.z, g_fogParams.m_scatterStartEnabled.w).yyyy;
                    r2.xyz = asuint((fxo_shader_fxo_precise_18412)).xyz;
                    precise float4 fxo_shader_fxo_precise_18679 = mad((-asfloat(r0.xxxx)), float4(g_fogParams.m_scatterStartEnabled.x, g_fogParams.m_scatterStartEnabled.y, g_fogParams.m_scatterStartEnabled.z, g_fogParams.m_scatterStartEnabled.w).yyyy, (1.0f).xxxx);
                    r2.w = asuint((fxo_shader_fxo_precise_18679)).w;
                }
                else {
                    r3.w = asuint((asfloat(((0.001f).xxxx < abs(asfloat(r2.yyyy))) ? 0xffffffffu : 0u))).w;
                    r2.y = asuint((asuint(asfloat(r3.wwww)) != 0u ? asfloat(r2.yyyy) : (0.001f).xxxx)).y;
                    precise float4 fxo_shader_fxo_precise_13202 = asfloat(r2.yyyy) * float4(g_fogParams.m_densityHeightFalloffDistance.x, g_fogParams.m_densityHeightFalloffDistance.y, g_fogParams.m_densityHeightFalloffDistance.z, g_fogParams.m_densityHeightFalloffDistance.w).yyyy;
                    r2.y = asuint((fxo_shader_fxo_precise_13202)).y;
                    r3.w = asuint((exp2((-asfloat(r2.yyyy))))).w;
                    precise float4 fxo_shader_fxo_precise_13551 = (-asfloat(r3.wwww)) + (1.0f).xxxx;
                    r3.w = asuint((fxo_shader_fxo_precise_13551)).w;
                    precise float4 fxo_shader_fxo_precise_13669 = asfloat(r3.wwww) * float4(g_fogParamsView.x, g_fogParamsView.y, g_fogParamsView.z, g_fogParamsView.w).xxxx;
                    r3.w = asuint((fxo_shader_fxo_precise_13669)).w;
                    precise float4 fxo_shader_fxo_precise_13860 = asfloat(r3.wwww) / asfloat(r2.yyyy);
                    r2.y = asuint((fxo_shader_fxo_precise_13860)).y;
                    precise float4 fxo_shader_fxo_precise_13980 = mad(asfloat(r0.zzzz), asfloat(r1.zzzz), (-float4(g_fogParams.m_densityHeightFalloffDistance.x, g_fogParams.m_densityHeightFalloffDistance.y, g_fogParams.m_densityHeightFalloffDistance.z, g_fogParams.m_densityHeightFalloffDistance.w).zzzz));
                    r3.w = asuint((fxo_shader_fxo_precise_13980)).w;
                    r3.w = asuint((max(asfloat(r3.wwww), (0.0f).xxxx))).w;
                    precise float4 fxo_shader_fxo_precise_14363 = asfloat(r2.yyyy) * asfloat(r3.wwww);
                    r3.w = asuint((fxo_shader_fxo_precise_14363)).w;
                    r2.x = asuint((saturate(dot(asfloat(r2.xzwx).xyz, (-float4(g_sunLight.m_dir.x, g_sunLight.m_dir.y, g_sunLight.m_dir.z, 0.0f).xyzx).xyz).xxxx))).x;
                    r2.x = asuint((log2(asfloat(r2.xxxx)))).x;
                    precise float4 fxo_shader_fxo_precise_14681 = asfloat(r0.yyyy) * asfloat(r2.xxxx);
                    r0.y = asuint((fxo_shader_fxo_precise_14681)).y;
                    r0.y = asuint((exp2(asfloat(r0.yyyy)))).y;
                    precise float4 fxo_shader_fxo_precise_14848 = asfloat(r0.yyyy) * float4(g_fogParams.m_scatterColorSunExp.x, g_fogParams.m_scatterColorSunExp.y, g_fogParams.m_scatterColorSunExp.z, g_fogParams.m_scatterColorSunExp.w).xxyz;
                    r2.xzw = asuint((fxo_shader_fxo_precise_14848)).xzw;
                    precise float4 fxo_shader_fxo_precise_15111 = mad(asfloat(r0.zzzz), asfloat(r1.zzzz), (-float4(g_fogParams.m_scatterStartEnabled.x, g_fogParams.m_scatterStartEnabled.y, g_fogParams.m_scatterStartEnabled.z, g_fogParams.m_scatterStartEnabled.w).xxxx));
                    r0.y = asuint((fxo_shader_fxo_precise_15111)).y;
                    r0.y = asuint((max(asfloat(r0.yyyy), (0.0f).xxxx))).y;
                    precise float4 fxo_shader_fxo_precise_15458 = asfloat(r0.yyyy) * asfloat(r2.yyyy);
                    r0.y = asuint((fxo_shader_fxo_precise_15458)).y;
                    r0.y = asuint((exp2((-asfloat(r0.yyyy))))).y;
                    r0.y = asuint((min(asfloat(r0.yyyy), (1.0f).xxxx))).y;
                    precise float4 fxo_shader_fxo_precise_15687 = (-asfloat(r0.yyyy)) + (1.0f).xxxx;
                    r0.y = asuint((fxo_shader_fxo_precise_15687)).y;
                    precise float4 fxo_shader_fxo_precise_15805 = (-asfloat(r0.yyyy)) + (1.0f).xxxx;
                    r1.z = asuint((fxo_shader_fxo_precise_15805)).z;
                    precise float4 fxo_shader_fxo_precise_15923 = mad(asfloat(r0.xxxx), asfloat(r1.zzzz), asfloat(r0.yyyy));
                    r0.y = asuint((fxo_shader_fxo_precise_15923)).y;
                    precise float4 fxo_shader_fxo_precise_16065 = asfloat(r0.yyyy) * asfloat(r2.xzwx);
                    r2.xyz = asuint((fxo_shader_fxo_precise_16065)).xyz;
                    r0.y = asuint((exp2((-asfloat(r3.wwww))))).y;
                    r0.y = asuint((min(asfloat(r0.yyyy), (1.0f).xxxx))).y;
                    precise float4 fxo_shader_fxo_precise_16298 = (-asfloat(r0.yyyy)) + (1.0f).xxxx;
                    r0.y = asuint((fxo_shader_fxo_precise_16298)).y;
                    precise float4 fxo_shader_fxo_precise_16416 = (-asfloat(r0.yyyy)) + (1.0f).xxxx;
                    r1.z = asuint((fxo_shader_fxo_precise_16416)).z;
                    precise float4 fxo_shader_fxo_precise_16534 = mad(asfloat(r0.xxxx), asfloat(r1.zzzz), asfloat(r0.yyyy));
                    r0.x = asuint((fxo_shader_fxo_precise_16534)).x;
                    precise float4 fxo_shader_fxo_precise_16676 = mad(float4(g_fogParams.m_colorEdgeFog.x, g_fogParams.m_colorEdgeFog.y, g_fogParams.m_colorEdgeFog.z, g_fogParams.m_colorEdgeFog.w).xyzx, asfloat(r0.xxxx), asfloat(r2.xyzx));
                    r2.xyz = asuint((fxo_shader_fxo_precise_16676)).xyz;
                    precise float4 fxo_shader_fxo_precise_16937 = asfloat(r2.xyzx) * float4(g_fogParams.m_scatterStartEnabled.x, g_fogParams.m_scatterStartEnabled.y, g_fogParams.m_scatterStartEnabled.z, g_fogParams.m_scatterStartEnabled.w).yyyy;
                    r2.xyz = asuint((fxo_shader_fxo_precise_16937)).xyz;
                    precise float4 fxo_shader_fxo_precise_17204 = mad((-asfloat(r0.xxxx)), float4(g_fogParams.m_scatterStartEnabled.x, g_fogParams.m_scatterStartEnabled.y, g_fogParams.m_scatterStartEnabled.z, g_fogParams.m_scatterStartEnabled.w).yyyy, (1.0f).xxxx);
                    r2.w = asuint((fxo_shader_fxo_precise_17204)).w;
                }
            }
            else {
                if (fxo_selection0 == true) {
                    r3.w = asuint((asfloat(((0.001f).xxxx < abs(asfloat(r2.yyyy))) ? 0xffffffffu : 0u))).w;
                    r2.y = asuint((asuint(asfloat(r3.wwww)) != 0u ? asfloat(r2.yyyy) : (0.001f).xxxx)).y;
                    precise float4 fxo_shader_fxo_precise_13182 = asfloat(r2.yyyy) * float4(g_fogParams.m_densityHeightFalloffDistance.x, g_fogParams.m_densityHeightFalloffDistance.y, g_fogParams.m_densityHeightFalloffDistance.z, g_fogParams.m_densityHeightFalloffDistance.w).yyyy;
                    r2.y = asuint((fxo_shader_fxo_precise_13182)).y;
                    r3.w = asuint((exp2((-asfloat(r2.yyyy))))).w;
                    precise float4 fxo_shader_fxo_precise_13531 = (-asfloat(r3.wwww)) + (1.0f).xxxx;
                    r3.w = asuint((fxo_shader_fxo_precise_13531)).w;
                    precise float4 fxo_shader_fxo_precise_13649 = asfloat(r3.wwww) * float4(g_fogParamsView.x, g_fogParamsView.y, g_fogParamsView.z, g_fogParamsView.w).xxxx;
                    r3.w = asuint((fxo_shader_fxo_precise_13649)).w;
                    precise float4 fxo_shader_fxo_precise_13840 = asfloat(r3.wwww) / asfloat(r2.yyyy);
                    r2.y = asuint((fxo_shader_fxo_precise_13840)).y;
                    precise float4 fxo_shader_fxo_precise_13960 = mad(asfloat(r0.zzzz), asfloat(r1.zzzz), (-float4(g_fogParams.m_densityHeightFalloffDistance.x, g_fogParams.m_densityHeightFalloffDistance.y, g_fogParams.m_densityHeightFalloffDistance.z, g_fogParams.m_densityHeightFalloffDistance.w).zzzz));
                    r3.w = asuint((fxo_shader_fxo_precise_13960)).w;
                    r3.w = asuint((max(asfloat(r3.wwww), (0.0f).xxxx))).w;
                    precise float4 fxo_shader_fxo_precise_14343 = asfloat(r2.yyyy) * asfloat(r3.wwww);
                    r3.w = asuint((fxo_shader_fxo_precise_14343)).w;
                    r2.x = asuint((saturate(dot(asfloat(r2.xzwx).xyz, (-float4(g_sunLight.m_dir.x, g_sunLight.m_dir.y, g_sunLight.m_dir.z, 0.0f).xyzx).xyz).xxxx))).x;
                    r2.x = asuint((log2(asfloat(r2.xxxx)))).x;
                    precise float4 fxo_shader_fxo_precise_14661 = asfloat(r0.yyyy) * asfloat(r2.xxxx);
                    r0.y = asuint((fxo_shader_fxo_precise_14661)).y;
                    r0.y = asuint((exp2(asfloat(r0.yyyy)))).y;
                    precise float4 fxo_shader_fxo_precise_14828 = asfloat(r0.yyyy) * float4(g_fogParams.m_scatterColorSunExp.x, g_fogParams.m_scatterColorSunExp.y, g_fogParams.m_scatterColorSunExp.z, g_fogParams.m_scatterColorSunExp.w).xxyz;
                    r2.xzw = asuint((fxo_shader_fxo_precise_14828)).xzw;
                    precise float4 fxo_shader_fxo_precise_15091 = mad(asfloat(r0.zzzz), asfloat(r1.zzzz), (-float4(g_fogParams.m_scatterStartEnabled.x, g_fogParams.m_scatterStartEnabled.y, g_fogParams.m_scatterStartEnabled.z, g_fogParams.m_scatterStartEnabled.w).xxxx));
                    r0.y = asuint((fxo_shader_fxo_precise_15091)).y;
                    r0.y = asuint((max(asfloat(r0.yyyy), (0.0f).xxxx))).y;
                    precise float4 fxo_shader_fxo_precise_15438 = asfloat(r0.yyyy) * asfloat(r2.yyyy);
                    r0.y = asuint((fxo_shader_fxo_precise_15438)).y;
                    r0.y = asuint((exp2((-asfloat(r0.yyyy))))).y;
                    r0.y = asuint((min(asfloat(r0.yyyy), (1.0f).xxxx))).y;
                    precise float4 fxo_shader_fxo_precise_15667 = (-asfloat(r0.yyyy)) + (1.0f).xxxx;
                    r0.y = asuint((fxo_shader_fxo_precise_15667)).y;
                    precise float4 fxo_shader_fxo_precise_15785 = (-asfloat(r0.yyyy)) + (1.0f).xxxx;
                    r1.z = asuint((fxo_shader_fxo_precise_15785)).z;
                    precise float4 fxo_shader_fxo_precise_15903 = mad(asfloat(r0.xxxx), asfloat(r1.zzzz), asfloat(r0.yyyy));
                    r0.y = asuint((fxo_shader_fxo_precise_15903)).y;
                    precise float4 fxo_shader_fxo_precise_16045 = asfloat(r0.yyyy) * asfloat(r2.xzwx);
                    r2.xyz = asuint((fxo_shader_fxo_precise_16045)).xyz;
                    r0.y = asuint((exp2((-asfloat(r3.wwww))))).y;
                    r0.y = asuint((min(asfloat(r0.yyyy), (1.0f).xxxx))).y;
                    precise float4 fxo_shader_fxo_precise_16278 = (-asfloat(r0.yyyy)) + (1.0f).xxxx;
                    r0.y = asuint((fxo_shader_fxo_precise_16278)).y;
                    precise float4 fxo_shader_fxo_precise_16396 = (-asfloat(r0.yyyy)) + (1.0f).xxxx;
                    r1.z = asuint((fxo_shader_fxo_precise_16396)).z;
                    precise float4 fxo_shader_fxo_precise_16514 = mad(asfloat(r0.xxxx), asfloat(r1.zzzz), asfloat(r0.yyyy));
                    r0.x = asuint((fxo_shader_fxo_precise_16514)).x;
                    precise float4 fxo_shader_fxo_precise_16656 = mad(float4(g_fogParams.m_colorEdgeFog.x, g_fogParams.m_colorEdgeFog.y, g_fogParams.m_colorEdgeFog.z, g_fogParams.m_colorEdgeFog.w).xyzx, asfloat(r0.xxxx), asfloat(r2.xyzx));
                    r2.xyz = asuint((fxo_shader_fxo_precise_16656)).xyz;
                    precise float4 fxo_shader_fxo_precise_16917 = asfloat(r2.xyzx) * float4(g_fogParams.m_scatterStartEnabled.x, g_fogParams.m_scatterStartEnabled.y, g_fogParams.m_scatterStartEnabled.z, g_fogParams.m_scatterStartEnabled.w).yyyy;
                    r2.xyz = asuint((fxo_shader_fxo_precise_16917)).xyz;
                    precise float4 fxo_shader_fxo_precise_17184 = mad((-asfloat(r0.xxxx)), float4(g_fogParams.m_scatterStartEnabled.x, g_fogParams.m_scatterStartEnabled.y, g_fogParams.m_scatterStartEnabled.z, g_fogParams.m_scatterStartEnabled.w).yyyy, (1.0f).xxxx);
                    r2.w = asuint((fxo_shader_fxo_precise_17184)).w;
                }
                else {
                    precise float4 fxo_shader_fxo_precise_11379 = asfloat(r3.wwww) / asfloat(r2.yyyy);
                    r2.y = asuint((fxo_shader_fxo_precise_11379)).y;
                    precise float4 fxo_shader_fxo_precise_11499 = mad(asfloat(r1.yyyy), asfloat(r1.zzzz), (-float4(g_fogParams.m_densityHeightFalloffDistance.x, g_fogParams.m_densityHeightFalloffDistance.y, g_fogParams.m_densityHeightFalloffDistance.z, g_fogParams.m_densityHeightFalloffDistance.w).zzzz));
                    r3.w = asuint((fxo_shader_fxo_precise_11499)).w;
                    r3.w = asuint((max(asfloat(r3.wwww), (0.0f).xxxx))).w;
                    precise float4 fxo_shader_fxo_precise_11882 = asfloat(r2.yyyy) * asfloat(r3.wwww);
                    r3.w = asuint((fxo_shader_fxo_precise_11882)).w;
                    r2.x = asuint((saturate(dot(asfloat(r2.xzwx).xyz, (-float4(g_sunLight.m_dir.x, g_sunLight.m_dir.y, g_sunLight.m_dir.z, 0.0f).xyzx).xyz).xxxx))).x;
                    r2.x = asuint((log2(asfloat(r2.xxxx)))).x;
                    precise float4 fxo_shader_fxo_precise_12200 = asfloat(r1.xxxx) * asfloat(r2.xxxx);
                    r1.x = asuint((fxo_shader_fxo_precise_12200)).x;
                    r1.x = asuint((exp2(asfloat(r1.xxxx)))).x;
                    precise float4 fxo_shader_fxo_precise_12367 = asfloat(r1.xxxx) * float4(g_fogParams.m_scatterColorSunExp.x, g_fogParams.m_scatterColorSunExp.y, g_fogParams.m_scatterColorSunExp.z, g_fogParams.m_scatterColorSunExp.w).xxyz;
                    r2.xzw = asuint((fxo_shader_fxo_precise_12367)).xzw;
                    precise float4 fxo_shader_fxo_precise_12630 = mad(asfloat(r1.yyyy), asfloat(r1.zzzz), (-float4(g_fogParams.m_scatterStartEnabled.x, g_fogParams.m_scatterStartEnabled.y, g_fogParams.m_scatterStartEnabled.z, g_fogParams.m_scatterStartEnabled.w).xxxx));
                    r1.x = asuint((fxo_shader_fxo_precise_12630)).x;
                    r1.x = asuint((max(asfloat(r1.xxxx), (0.0f).xxxx))).x;
                    precise float4 fxo_shader_fxo_precise_12977 = asfloat(r1.xxxx) * asfloat(r2.yyyy);
                    r1.x = asuint((fxo_shader_fxo_precise_12977)).x;
                    r1.x = asuint((exp2((-asfloat(r1.xxxx))))).x;
                    r1.x = asuint((min(asfloat(r1.xxxx), (1.0f).xxxx))).x;
                    precise float4 fxo_shader_fxo_precise_13206 = (-asfloat(r1.xxxx)) + (1.0f).xxxx;
                    r1.x = asuint((fxo_shader_fxo_precise_13206)).x;
                    precise float4 fxo_shader_fxo_precise_13324 = (-asfloat(r1.xxxx)) + (1.0f).xxxx;
                    r1.z = asuint((fxo_shader_fxo_precise_13324)).z;
                    precise float4 fxo_shader_fxo_precise_13442 = mad(asfloat(r0.zzzz), asfloat(r1.zzzz), asfloat(r1.xxxx));
                    r1.x = asuint((fxo_shader_fxo_precise_13442)).x;
                    precise float4 fxo_shader_fxo_precise_13584 = asfloat(r1.xxxx) * asfloat(r2.xzwx);
                    r2.xyz = asuint((fxo_shader_fxo_precise_13584)).xyz;
                    r1.x = asuint((exp2((-asfloat(r3.wwww))))).x;
                    r1.x = asuint((min(asfloat(r1.xxxx), (1.0f).xxxx))).x;
                    precise float4 fxo_shader_fxo_precise_13817 = (-asfloat(r1.xxxx)) + (1.0f).xxxx;
                    r1.x = asuint((fxo_shader_fxo_precise_13817)).x;
                    precise float4 fxo_shader_fxo_precise_13935 = (-asfloat(r1.xxxx)) + (1.0f).xxxx;
                    r1.z = asuint((fxo_shader_fxo_precise_13935)).z;
                    precise float4 fxo_shader_fxo_precise_14053 = mad(asfloat(r0.zzzz), asfloat(r1.zzzz), asfloat(r1.xxxx));
                    r0.z = asuint((fxo_shader_fxo_precise_14053)).z;
                    precise float4 fxo_shader_fxo_precise_14195 = mad(float4(g_fogParams.m_colorEdgeFog.x, g_fogParams.m_colorEdgeFog.y, g_fogParams.m_colorEdgeFog.z, g_fogParams.m_colorEdgeFog.w).xyzx, asfloat(r0.zzzz), asfloat(r2.xyzx));
                    r2.xyz = asuint((fxo_shader_fxo_precise_14195)).xyz;
                    precise float4 fxo_shader_fxo_precise_14456 = asfloat(r2.xyzx) * float4(g_fogParams.m_scatterStartEnabled.x, g_fogParams.m_scatterStartEnabled.y, g_fogParams.m_scatterStartEnabled.z, g_fogParams.m_scatterStartEnabled.w).yyyy;
                    r2.xyz = asuint((fxo_shader_fxo_precise_14456)).xyz;
                    precise float4 fxo_shader_fxo_precise_14723 = mad((-asfloat(r0.zzzz)), float4(g_fogParams.m_scatterStartEnabled.x, g_fogParams.m_scatterStartEnabled.y, g_fogParams.m_scatterStartEnabled.z, g_fogParams.m_scatterStartEnabled.w).yyyy, (1.0f).xxxx);
                    r2.w = asuint((fxo_shader_fxo_precise_14723)).w;
                    if (asuint((float4(g_volumetricFogParams.fogStart, g_volumetricFogParams.fogDistance, asfloat(g_volumetricFogParams.fogTextureDepth), asfloat(g_volumetricFogParams.fogEnabled)).wwww).x) != 0u) {
                        r0.z = asuint((sqrt(asfloat(r1.yyyy)))).z;
                        precise float4 fxo_shader_fxo_precise_15256 = asfloat(r0.zzzz) / float4(g_volumetricFogParams.fogStart, g_volumetricFogParams.fogDistance, asfloat(g_volumetricFogParams.fogTextureDepth), asfloat(g_volumetricFogParams.fogEnabled)).yyyy;
                        r0.z = asuint((fxo_shader_fxo_precise_15256)).z;
                        precise float4 fxo_shader_fxo_precise_15537 = asfloat(r3.yyyy) * float4(g_jitteredViewProjMat[1][0], g_jitteredViewProjMat[1][1], g_jitteredViewProjMat[1][2], g_jitteredViewProjMat[1][3]).xywx;
                        r1.xyz = asuint((fxo_shader_fxo_precise_15537)).xyz;
                        precise float4 fxo_shader_fxo_precise_15780 = mad(asfloat(r3.xxxx), float4(g_jitteredViewProjMat[0][0], g_jitteredViewProjMat[0][1], g_jitteredViewProjMat[0][2], g_jitteredViewProjMat[0][3]).xywx, asfloat(r1.xyzx));
                        r1.xyz = asuint((fxo_shader_fxo_precise_15780)).xyz;
                        precise float4 fxo_shader_fxo_precise_16045 = mad(asfloat(r3.zzzz), float4(g_jitteredViewProjMat[2][0], g_jitteredViewProjMat[2][1], g_jitteredViewProjMat[2][2], g_jitteredViewProjMat[2][3]).xywx, asfloat(r1.xyzx));
                        r1.xyz = asuint((fxo_shader_fxo_precise_16045)).xyz;
                        precise float4 fxo_shader_fxo_precise_16310 = asfloat(r1.xyzx) + float4(g_jitteredViewProjMat[3][0], g_jitteredViewProjMat[3][1], g_jitteredViewProjMat[3][2], g_jitteredViewProjMat[3][3]).xywx;
                        r1.xyz = asuint((fxo_shader_fxo_precise_16310)).xyz;
                        precise float4 fxo_shader_fxo_precise_16553 = asfloat(r1.xyxx) / asfloat(r1.zzzz);
                        r1.xy = asuint((fxo_shader_fxo_precise_16553)).xy;
                        precise float4 fxo_shader_fxo_precise_16683 = saturate(mad(asfloat(r1.xyxx), float4(0.5f, -0.5f, 0.0f, 0.0f), float4(0.5f, 0.5f, 0.0f, 0.0f)));
                        r1.xy = asuint((fxo_shader_fxo_precise_16683)).xy;
                        r3.w = asuint((float4(asuint(float4(g_volumetricFogParams.fogStart, g_volumetricFogParams.fogDistance, asfloat(g_volumetricFogParams.fogTextureDepth), asfloat(g_volumetricFogParams.fogEnabled)).zzzz)))).w;
                        precise float4 fxo_shader_fxo_precise_17087 = asfloat(r0.zzzz) * asfloat(r3.wwww);
                        r0.z = asuint((fxo_shader_fxo_precise_17087)).z;
                        precise float4 fxo_shader_fxo_precise_17215 = asfloat(r0.zzzz) / float4(g_volumetricFogParams.curveCConst, g_volumetricFogParams.curvePConst, 0.0f, 0.0f).xxxx;
                        r0.z = asuint((fxo_shader_fxo_precise_17215)).z;
                        precise float4 fxo_shader_fxo_precise_17420 = asfloat(r0.zzzz) + (1.0f).xxxx;
                        r0.z = asuint((fxo_shader_fxo_precise_17420)).z;
                        r0.z = asuint((log2(asfloat(r0.zzzz)))).z;
                        precise float4 fxo_shader_fxo_precise_17594 = asfloat(r0.zzzz) * float4(g_volumetricFogParams.curveCConst, g_volumetricFogParams.curvePConst, 0.0f, 0.0f).yyyy;
                        r0.z = asuint((fxo_shader_fxo_precise_17594)).z;
                        precise float4 fxo_shader_fxo_precise_17799 = asfloat(r0.zzzz) * (1.0000002f).xxxx;
                        r0.z = asuint((fxo_shader_fxo_precise_17799)).z;
                        precise float4 fxo_shader_fxo_precise_17922 = saturate(asfloat(r0.zzzz) / asfloat(r3.wwww));
                        r1.z = asuint((fxo_shader_fxo_precise_17922)).z;
                        r4.xyzw = asuint((g_volumetricFogTexture.SampleLevel(SS_FILTER_LINEAR_ADDRESS_CLAMP_shared, asfloat(r1.xyzx).xyz, (0.0f).xxxx.x).xyzw)).xyzw;
                        precise float4 fxo_shader_fxo_precise_18210 = mad(asfloat(r2.xyzx), asfloat(r4.wwww), asfloat(r4.xyzx));
                        r2.xyz = asuint((fxo_shader_fxo_precise_18210)).xyz;
                        precise float4 fxo_shader_fxo_precise_18364 = asfloat(r2.wwww) * asfloat(r4.wwww);
                        r2.w = asuint((fxo_shader_fxo_precise_18364)).w;
                    }
                }
            }
        }
        else {
            if (fxo_selection1 == true) {
                if (fxo_selection0 == true) {
                    r3.w = asuint((asfloat(((0.001f).xxxx < abs(asfloat(r2.yyyy))) ? 0xffffffffu : 0u))).w;
                    r2.y = asuint((asuint(asfloat(r3.wwww)) != 0u ? asfloat(r2.yyyy) : (0.001f).xxxx)).y;
                    precise float4 fxo_shader_fxo_precise_10144 = asfloat(r2.yyyy) * float4(g_fogParams.m_densityHeightFalloffDistance.x, g_fogParams.m_densityHeightFalloffDistance.y, g_fogParams.m_densityHeightFalloffDistance.z, g_fogParams.m_densityHeightFalloffDistance.w).yyyy;
                    r2.y = asuint((fxo_shader_fxo_precise_10144)).y;
                    r3.w = asuint((exp2((-asfloat(r2.yyyy))))).w;
                    precise float4 fxo_shader_fxo_precise_10493 = (-asfloat(r3.wwww)) + (1.0f).xxxx;
                    r3.w = asuint((fxo_shader_fxo_precise_10493)).w;
                    precise float4 fxo_shader_fxo_precise_10611 = asfloat(r3.wwww) * float4(g_fogParamsView.x, g_fogParamsView.y, g_fogParamsView.z, g_fogParamsView.w).xxxx;
                    r3.w = asuint((fxo_shader_fxo_precise_10611)).w;
                    precise float4 fxo_shader_fxo_precise_10802 = asfloat(r3.wwww) / asfloat(r2.yyyy);
                    r2.y = asuint((fxo_shader_fxo_precise_10802)).y;
                    precise float4 fxo_shader_fxo_precise_10922 = mad(asfloat(r0.zzzz), asfloat(r1.zzzz), (-float4(g_fogParams.m_densityHeightFalloffDistance.x, g_fogParams.m_densityHeightFalloffDistance.y, g_fogParams.m_densityHeightFalloffDistance.z, g_fogParams.m_densityHeightFalloffDistance.w).zzzz));
                    r3.w = asuint((fxo_shader_fxo_precise_10922)).w;
                    r3.w = asuint((max(asfloat(r3.wwww), (0.0f).xxxx))).w;
                    precise float4 fxo_shader_fxo_precise_11305 = asfloat(r2.yyyy) * asfloat(r3.wwww);
                    r3.w = asuint((fxo_shader_fxo_precise_11305)).w;
                    r2.x = asuint((saturate(dot(asfloat(r2.xzwx).xyz, (-float4(g_sunLight.m_dir.x, g_sunLight.m_dir.y, g_sunLight.m_dir.z, 0.0f).xyzx).xyz).xxxx))).x;
                    r2.x = asuint((log2(asfloat(r2.xxxx)))).x;
                    precise float4 fxo_shader_fxo_precise_11623 = asfloat(r0.yyyy) * asfloat(r2.xxxx);
                    r0.y = asuint((fxo_shader_fxo_precise_11623)).y;
                    r0.y = asuint((exp2(asfloat(r0.yyyy)))).y;
                    precise float4 fxo_shader_fxo_precise_11790 = asfloat(r0.yyyy) * float4(g_fogParams.m_scatterColorSunExp.x, g_fogParams.m_scatterColorSunExp.y, g_fogParams.m_scatterColorSunExp.z, g_fogParams.m_scatterColorSunExp.w).xxyz;
                    r2.xzw = asuint((fxo_shader_fxo_precise_11790)).xzw;
                    precise float4 fxo_shader_fxo_precise_12053 = mad(asfloat(r0.zzzz), asfloat(r1.zzzz), (-float4(g_fogParams.m_scatterStartEnabled.x, g_fogParams.m_scatterStartEnabled.y, g_fogParams.m_scatterStartEnabled.z, g_fogParams.m_scatterStartEnabled.w).xxxx));
                    r0.y = asuint((fxo_shader_fxo_precise_12053)).y;
                    r0.y = asuint((max(asfloat(r0.yyyy), (0.0f).xxxx))).y;
                    precise float4 fxo_shader_fxo_precise_12400 = asfloat(r0.yyyy) * asfloat(r2.yyyy);
                    r0.y = asuint((fxo_shader_fxo_precise_12400)).y;
                    r0.y = asuint((exp2((-asfloat(r0.yyyy))))).y;
                    r0.y = asuint((min(asfloat(r0.yyyy), (1.0f).xxxx))).y;
                    precise float4 fxo_shader_fxo_precise_12629 = (-asfloat(r0.yyyy)) + (1.0f).xxxx;
                    r0.y = asuint((fxo_shader_fxo_precise_12629)).y;
                    precise float4 fxo_shader_fxo_precise_12747 = (-asfloat(r0.yyyy)) + (1.0f).xxxx;
                    r1.z = asuint((fxo_shader_fxo_precise_12747)).z;
                    precise float4 fxo_shader_fxo_precise_12865 = mad(asfloat(r0.xxxx), asfloat(r1.zzzz), asfloat(r0.yyyy));
                    r0.y = asuint((fxo_shader_fxo_precise_12865)).y;
                    precise float4 fxo_shader_fxo_precise_13007 = asfloat(r0.yyyy) * asfloat(r2.xzwx);
                    r2.xyz = asuint((fxo_shader_fxo_precise_13007)).xyz;
                    r0.y = asuint((exp2((-asfloat(r3.wwww))))).y;
                    r0.y = asuint((min(asfloat(r0.yyyy), (1.0f).xxxx))).y;
                    precise float4 fxo_shader_fxo_precise_13240 = (-asfloat(r0.yyyy)) + (1.0f).xxxx;
                    r0.y = asuint((fxo_shader_fxo_precise_13240)).y;
                    precise float4 fxo_shader_fxo_precise_13358 = (-asfloat(r0.yyyy)) + (1.0f).xxxx;
                    r1.z = asuint((fxo_shader_fxo_precise_13358)).z;
                    precise float4 fxo_shader_fxo_precise_13476 = mad(asfloat(r0.xxxx), asfloat(r1.zzzz), asfloat(r0.yyyy));
                    r0.x = asuint((fxo_shader_fxo_precise_13476)).x;
                    precise float4 fxo_shader_fxo_precise_13618 = mad(float4(g_fogParams.m_colorEdgeFog.x, g_fogParams.m_colorEdgeFog.y, g_fogParams.m_colorEdgeFog.z, g_fogParams.m_colorEdgeFog.w).xyzx, asfloat(r0.xxxx), asfloat(r2.xyzx));
                    r2.xyz = asuint((fxo_shader_fxo_precise_13618)).xyz;
                    precise float4 fxo_shader_fxo_precise_13879 = asfloat(r2.xyzx) * float4(g_fogParams.m_scatterStartEnabled.x, g_fogParams.m_scatterStartEnabled.y, g_fogParams.m_scatterStartEnabled.z, g_fogParams.m_scatterStartEnabled.w).yyyy;
                    r2.xyz = asuint((fxo_shader_fxo_precise_13879)).xyz;
                    precise float4 fxo_shader_fxo_precise_14146 = mad((-asfloat(r0.xxxx)), float4(g_fogParams.m_scatterStartEnabled.x, g_fogParams.m_scatterStartEnabled.y, g_fogParams.m_scatterStartEnabled.z, g_fogParams.m_scatterStartEnabled.w).yyyy, (1.0f).xxxx);
                    r2.w = asuint((fxo_shader_fxo_precise_14146)).w;
                }
                else {
                    r2.x = asuint((saturate(dot(asfloat(r2.xzwx).xyz, (-float4(g_sunLight.m_dir.x, g_sunLight.m_dir.y, g_sunLight.m_dir.z, 0.0f).xyzx).xyz).xxxx))).x;
                    r2.x = asuint((log2(asfloat(r2.xxxx)))).x;
                    precise float4 fxo_shader_fxo_precise_10146 = asfloat(r0.yyyy) * asfloat(r2.xxxx);
                    r0.y = asuint((fxo_shader_fxo_precise_10146)).y;
                    r0.y = asuint((exp2(asfloat(r0.yyyy)))).y;
                    precise float4 fxo_shader_fxo_precise_10313 = asfloat(r0.yyyy) * float4(g_fogParams.m_scatterColorSunExp.x, g_fogParams.m_scatterColorSunExp.y, g_fogParams.m_scatterColorSunExp.z, g_fogParams.m_scatterColorSunExp.w).xxyz;
                    r2.xzw = asuint((fxo_shader_fxo_precise_10313)).xzw;
                    precise float4 fxo_shader_fxo_precise_10576 = mad(asfloat(r0.zzzz), asfloat(r1.zzzz), (-float4(g_fogParams.m_scatterStartEnabled.x, g_fogParams.m_scatterStartEnabled.y, g_fogParams.m_scatterStartEnabled.z, g_fogParams.m_scatterStartEnabled.w).xxxx));
                    r0.y = asuint((fxo_shader_fxo_precise_10576)).y;
                    r0.y = asuint((max(asfloat(r0.yyyy), (0.0f).xxxx))).y;
                    precise float4 fxo_shader_fxo_precise_10923 = asfloat(r0.yyyy) * asfloat(r2.yyyy);
                    r0.y = asuint((fxo_shader_fxo_precise_10923)).y;
                    r0.y = asuint((exp2((-asfloat(r0.yyyy))))).y;
                    r0.y = asuint((min(asfloat(r0.yyyy), (1.0f).xxxx))).y;
                    precise float4 fxo_shader_fxo_precise_11152 = (-asfloat(r0.yyyy)) + (1.0f).xxxx;
                    r0.y = asuint((fxo_shader_fxo_precise_11152)).y;
                    precise float4 fxo_shader_fxo_precise_11270 = (-asfloat(r0.yyyy)) + (1.0f).xxxx;
                    r1.z = asuint((fxo_shader_fxo_precise_11270)).z;
                    precise float4 fxo_shader_fxo_precise_11388 = mad(asfloat(r0.xxxx), asfloat(r1.zzzz), asfloat(r0.yyyy));
                    r0.y = asuint((fxo_shader_fxo_precise_11388)).y;
                    precise float4 fxo_shader_fxo_precise_11530 = asfloat(r0.yyyy) * asfloat(r2.xzwx);
                    r2.xyz = asuint((fxo_shader_fxo_precise_11530)).xyz;
                    r0.y = asuint((exp2((-asfloat(r3.wwww))))).y;
                    r0.y = asuint((min(asfloat(r0.yyyy), (1.0f).xxxx))).y;
                    precise float4 fxo_shader_fxo_precise_11763 = (-asfloat(r0.yyyy)) + (1.0f).xxxx;
                    r0.y = asuint((fxo_shader_fxo_precise_11763)).y;
                    precise float4 fxo_shader_fxo_precise_11881 = (-asfloat(r0.yyyy)) + (1.0f).xxxx;
                    r1.z = asuint((fxo_shader_fxo_precise_11881)).z;
                    precise float4 fxo_shader_fxo_precise_11999 = mad(asfloat(r0.xxxx), asfloat(r1.zzzz), asfloat(r0.yyyy));
                    r0.x = asuint((fxo_shader_fxo_precise_11999)).x;
                    precise float4 fxo_shader_fxo_precise_12141 = mad(float4(g_fogParams.m_colorEdgeFog.x, g_fogParams.m_colorEdgeFog.y, g_fogParams.m_colorEdgeFog.z, g_fogParams.m_colorEdgeFog.w).xyzx, asfloat(r0.xxxx), asfloat(r2.xyzx));
                    r2.xyz = asuint((fxo_shader_fxo_precise_12141)).xyz;
                    precise float4 fxo_shader_fxo_precise_12402 = asfloat(r2.xyzx) * float4(g_fogParams.m_scatterStartEnabled.x, g_fogParams.m_scatterStartEnabled.y, g_fogParams.m_scatterStartEnabled.z, g_fogParams.m_scatterStartEnabled.w).yyyy;
                    r2.xyz = asuint((fxo_shader_fxo_precise_12402)).xyz;
                    precise float4 fxo_shader_fxo_precise_12669 = mad((-asfloat(r0.xxxx)), float4(g_fogParams.m_scatterStartEnabled.x, g_fogParams.m_scatterStartEnabled.y, g_fogParams.m_scatterStartEnabled.z, g_fogParams.m_scatterStartEnabled.w).yyyy, (1.0f).xxxx);
                    r2.w = asuint((fxo_shader_fxo_precise_12669)).w;
                    if (asuint((float4(g_volumetricFogParams.fogStart, g_volumetricFogParams.fogDistance, asfloat(g_volumetricFogParams.fogTextureDepth), asfloat(g_volumetricFogParams.fogEnabled)).wwww).x) != 0u) {
                        r0.x = asuint((sqrt(asfloat(r0.zzzz)))).x;
                        precise float4 fxo_shader_fxo_precise_13202 = asfloat(r0.xxxx) / float4(g_volumetricFogParams.fogStart, g_volumetricFogParams.fogDistance, asfloat(g_volumetricFogParams.fogTextureDepth), asfloat(g_volumetricFogParams.fogEnabled)).yyyy;
                        r0.x = asuint((fxo_shader_fxo_precise_13202)).x;
                        precise float4 fxo_shader_fxo_precise_13483 = asfloat(r3.yyyy) * float4(g_jitteredViewProjMat[1][0], g_jitteredViewProjMat[1][1], g_jitteredViewProjMat[1][2], g_jitteredViewProjMat[1][3]).xywx;
                        r4.xyz = asuint((fxo_shader_fxo_precise_13483)).xyz;
                        precise float4 fxo_shader_fxo_precise_13726 = mad(asfloat(r3.xxxx), float4(g_jitteredViewProjMat[0][0], g_jitteredViewProjMat[0][1], g_jitteredViewProjMat[0][2], g_jitteredViewProjMat[0][3]).xywx, asfloat(r4.xyzx));
                        r4.xyz = asuint((fxo_shader_fxo_precise_13726)).xyz;
                        precise float4 fxo_shader_fxo_precise_13991 = mad(asfloat(r3.zzzz), float4(g_jitteredViewProjMat[2][0], g_jitteredViewProjMat[2][1], g_jitteredViewProjMat[2][2], g_jitteredViewProjMat[2][3]).xywx, asfloat(r4.xyzx));
                        r4.xyz = asuint((fxo_shader_fxo_precise_13991)).xyz;
                        precise float4 fxo_shader_fxo_precise_14256 = asfloat(r4.xyzx) + float4(g_jitteredViewProjMat[3][0], g_jitteredViewProjMat[3][1], g_jitteredViewProjMat[3][2], g_jitteredViewProjMat[3][3]).xywx;
                        r4.xyz = asuint((fxo_shader_fxo_precise_14256)).xyz;
                        precise float4 fxo_shader_fxo_precise_14499 = asfloat(r4.xxyx) / asfloat(r4.zzzz);
                        r0.yz = asuint((fxo_shader_fxo_precise_14499)).yz;
                        precise float4 fxo_shader_fxo_precise_14629 = saturate(mad(asfloat(r0.yzyy), float4(0.5f, -0.5f, 0.0f, 0.0f), float4(0.5f, 0.5f, 0.0f, 0.0f)));
                        r4.xy = asuint((fxo_shader_fxo_precise_14629)).xy;
                        r0.y = asuint((float4(asuint(float4(g_volumetricFogParams.fogStart, g_volumetricFogParams.fogDistance, asfloat(g_volumetricFogParams.fogTextureDepth), asfloat(g_volumetricFogParams.fogEnabled)).zzzz)))).y;
                        precise float4 fxo_shader_fxo_precise_15033 = asfloat(r0.yyyy) * asfloat(r0.xxxx);
                        r0.x = asuint((fxo_shader_fxo_precise_15033)).x;
                        precise float4 fxo_shader_fxo_precise_15161 = asfloat(r0.xxxx) / float4(g_volumetricFogParams.curveCConst, g_volumetricFogParams.curvePConst, 0.0f, 0.0f).xxxx;
                        r0.x = asuint((fxo_shader_fxo_precise_15161)).x;
                        precise float4 fxo_shader_fxo_precise_15366 = asfloat(r0.xxxx) + (1.0f).xxxx;
                        r0.x = asuint((fxo_shader_fxo_precise_15366)).x;
                        r0.x = asuint((log2(asfloat(r0.xxxx)))).x;
                        precise float4 fxo_shader_fxo_precise_15540 = asfloat(r0.xxxx) * float4(g_volumetricFogParams.curveCConst, g_volumetricFogParams.curvePConst, 0.0f, 0.0f).yyyy;
                        r0.x = asuint((fxo_shader_fxo_precise_15540)).x;
                        precise float4 fxo_shader_fxo_precise_15745 = asfloat(r0.xxxx) * (1.0000002f).xxxx;
                        r0.x = asuint((fxo_shader_fxo_precise_15745)).x;
                        precise float4 fxo_shader_fxo_precise_15868 = saturate(asfloat(r0.xxxx) / asfloat(r0.yyyy));
                        r4.z = asuint((fxo_shader_fxo_precise_15868)).z;
                        r4.xyzw = asuint((g_volumetricFogTexture.SampleLevel(SS_FILTER_LINEAR_ADDRESS_CLAMP_shared, asfloat(r4.xyzx).xyz, (0.0f).xxxx.x).xyzw)).xyzw;
                        precise float4 fxo_shader_fxo_precise_16156 = mad(asfloat(r2.xyzx), asfloat(r4.wwww), asfloat(r4.xyzx));
                        r2.xyz = asuint((fxo_shader_fxo_precise_16156)).xyz;
                        precise float4 fxo_shader_fxo_precise_16310 = asfloat(r2.wwww) * asfloat(r4.wwww);
                        r2.w = asuint((fxo_shader_fxo_precise_16310)).w;
                    }
                }
            }
            else {
                if (fxo_selection0 == true) {
                    r3.w = asuint((asfloat(((0.001f).xxxx < abs(asfloat(r2.yyyy))) ? 0xffffffffu : 0u))).w;
                    r2.y = asuint((asuint(asfloat(r3.wwww)) != 0u ? asfloat(r2.yyyy) : (0.001f).xxxx)).y;
                    precise float4 fxo_shader_fxo_precise_8659 = asfloat(r2.yyyy) * float4(g_fogParams.m_densityHeightFalloffDistance.x, g_fogParams.m_densityHeightFalloffDistance.y, g_fogParams.m_densityHeightFalloffDistance.z, g_fogParams.m_densityHeightFalloffDistance.w).yyyy;
                    r2.y = asuint((fxo_shader_fxo_precise_8659)).y;
                    r3.w = asuint((exp2((-asfloat(r2.yyyy))))).w;
                    precise float4 fxo_shader_fxo_precise_9006 = (-asfloat(r3.wwww)) + (1.0f).xxxx;
                    r3.w = asuint((fxo_shader_fxo_precise_9006)).w;
                    precise float4 fxo_shader_fxo_precise_9122 = asfloat(r3.wwww) * float4(g_fogParamsView.x, g_fogParamsView.y, g_fogParamsView.z, g_fogParamsView.w).xxxx;
                    r3.w = asuint((fxo_shader_fxo_precise_9122)).w;
                    precise float4 fxo_shader_fxo_precise_9311 = asfloat(r3.wwww) / asfloat(r2.yyyy);
                    r2.y = asuint((fxo_shader_fxo_precise_9311)).y;
                    precise float4 fxo_shader_fxo_precise_9429 = mad(asfloat(r0.zzzz), asfloat(r1.zzzz), (-float4(g_fogParams.m_densityHeightFalloffDistance.x, g_fogParams.m_densityHeightFalloffDistance.y, g_fogParams.m_densityHeightFalloffDistance.z, g_fogParams.m_densityHeightFalloffDistance.w).zzzz));
                    r3.w = asuint((fxo_shader_fxo_precise_9429)).w;
                    r3.w = asuint((max(asfloat(r3.wwww), (0.0f).xxxx))).w;
                    precise float4 fxo_shader_fxo_precise_9810 = asfloat(r2.yyyy) * asfloat(r3.wwww);
                    r3.w = asuint((fxo_shader_fxo_precise_9810)).w;
                    r2.x = asuint((saturate(dot(asfloat(r2.xzwx).xyz, (-float4(g_sunLight.m_dir.x, g_sunLight.m_dir.y, g_sunLight.m_dir.z, 0.0f).xyzx).xyz).xxxx))).x;
                    r2.x = asuint((log2(asfloat(r2.xxxx)))).x;
                    precise float4 fxo_shader_fxo_precise_10126 = asfloat(r0.yyyy) * asfloat(r2.xxxx);
                    r0.y = asuint((fxo_shader_fxo_precise_10126)).y;
                    r0.y = asuint((exp2(asfloat(r0.yyyy)))).y;
                    precise float4 fxo_shader_fxo_precise_10293 = asfloat(r0.yyyy) * float4(g_fogParams.m_scatterColorSunExp.x, g_fogParams.m_scatterColorSunExp.y, g_fogParams.m_scatterColorSunExp.z, g_fogParams.m_scatterColorSunExp.w).xxyz;
                    r2.xzw = asuint((fxo_shader_fxo_precise_10293)).xzw;
                    precise float4 fxo_shader_fxo_precise_10556 = mad(asfloat(r0.zzzz), asfloat(r1.zzzz), (-float4(g_fogParams.m_scatterStartEnabled.x, g_fogParams.m_scatterStartEnabled.y, g_fogParams.m_scatterStartEnabled.z, g_fogParams.m_scatterStartEnabled.w).xxxx));
                    r0.y = asuint((fxo_shader_fxo_precise_10556)).y;
                    r0.y = asuint((max(asfloat(r0.yyyy), (0.0f).xxxx))).y;
                    precise float4 fxo_shader_fxo_precise_10903 = asfloat(r0.yyyy) * asfloat(r2.yyyy);
                    r0.y = asuint((fxo_shader_fxo_precise_10903)).y;
                    r0.y = asuint((exp2((-asfloat(r0.yyyy))))).y;
                    r0.y = asuint((min(asfloat(r0.yyyy), (1.0f).xxxx))).y;
                    precise float4 fxo_shader_fxo_precise_11132 = (-asfloat(r0.yyyy)) + (1.0f).xxxx;
                    r0.y = asuint((fxo_shader_fxo_precise_11132)).y;
                    precise float4 fxo_shader_fxo_precise_11250 = (-asfloat(r0.yyyy)) + (1.0f).xxxx;
                    r1.z = asuint((fxo_shader_fxo_precise_11250)).z;
                    precise float4 fxo_shader_fxo_precise_11368 = mad(asfloat(r0.xxxx), asfloat(r1.zzzz), asfloat(r0.yyyy));
                    r0.y = asuint((fxo_shader_fxo_precise_11368)).y;
                    precise float4 fxo_shader_fxo_precise_11510 = asfloat(r0.yyyy) * asfloat(r2.xzwx);
                    r2.xyz = asuint((fxo_shader_fxo_precise_11510)).xyz;
                    r0.y = asuint((exp2((-asfloat(r3.wwww))))).y;
                    r0.y = asuint((min(asfloat(r0.yyyy), (1.0f).xxxx))).y;
                    precise float4 fxo_shader_fxo_precise_11743 = (-asfloat(r0.yyyy)) + (1.0f).xxxx;
                    r0.y = asuint((fxo_shader_fxo_precise_11743)).y;
                    precise float4 fxo_shader_fxo_precise_11861 = (-asfloat(r0.yyyy)) + (1.0f).xxxx;
                    r1.z = asuint((fxo_shader_fxo_precise_11861)).z;
                    precise float4 fxo_shader_fxo_precise_11979 = mad(asfloat(r0.xxxx), asfloat(r1.zzzz), asfloat(r0.yyyy));
                    r0.x = asuint((fxo_shader_fxo_precise_11979)).x;
                    precise float4 fxo_shader_fxo_precise_12121 = mad(float4(g_fogParams.m_colorEdgeFog.x, g_fogParams.m_colorEdgeFog.y, g_fogParams.m_colorEdgeFog.z, g_fogParams.m_colorEdgeFog.w).xyzx, asfloat(r0.xxxx), asfloat(r2.xyzx));
                    r2.xyz = asuint((fxo_shader_fxo_precise_12121)).xyz;
                    precise float4 fxo_shader_fxo_precise_12382 = asfloat(r2.xyzx) * float4(g_fogParams.m_scatterStartEnabled.x, g_fogParams.m_scatterStartEnabled.y, g_fogParams.m_scatterStartEnabled.z, g_fogParams.m_scatterStartEnabled.w).yyyy;
                    r2.xyz = asuint((fxo_shader_fxo_precise_12382)).xyz;
                    precise float4 fxo_shader_fxo_precise_12649 = mad((-asfloat(r0.xxxx)), float4(g_fogParams.m_scatterStartEnabled.x, g_fogParams.m_scatterStartEnabled.y, g_fogParams.m_scatterStartEnabled.z, g_fogParams.m_scatterStartEnabled.w).yyyy, (1.0f).xxxx);
                    r2.w = asuint((fxo_shader_fxo_precise_12649)).w;
                    if (asuint((float4(g_volumetricFogParams.fogStart, g_volumetricFogParams.fogDistance, asfloat(g_volumetricFogParams.fogTextureDepth), asfloat(g_volumetricFogParams.fogEnabled)).wwww).x) != 0u) {
                        r0.x = asuint((sqrt(asfloat(r0.zzzz)))).x;
                        precise float4 fxo_shader_fxo_precise_13182 = asfloat(r0.xxxx) / float4(g_volumetricFogParams.fogStart, g_volumetricFogParams.fogDistance, asfloat(g_volumetricFogParams.fogTextureDepth), asfloat(g_volumetricFogParams.fogEnabled)).yyyy;
                        r0.x = asuint((fxo_shader_fxo_precise_13182)).x;
                        precise float4 fxo_shader_fxo_precise_13463 = asfloat(r3.yyyy) * float4(g_jitteredViewProjMat[1][0], g_jitteredViewProjMat[1][1], g_jitteredViewProjMat[1][2], g_jitteredViewProjMat[1][3]).xywx;
                        r4.xyz = asuint((fxo_shader_fxo_precise_13463)).xyz;
                        precise float4 fxo_shader_fxo_precise_13706 = mad(asfloat(r3.xxxx), float4(g_jitteredViewProjMat[0][0], g_jitteredViewProjMat[0][1], g_jitteredViewProjMat[0][2], g_jitteredViewProjMat[0][3]).xywx, asfloat(r4.xyzx));
                        r4.xyz = asuint((fxo_shader_fxo_precise_13706)).xyz;
                        precise float4 fxo_shader_fxo_precise_13971 = mad(asfloat(r3.zzzz), float4(g_jitteredViewProjMat[2][0], g_jitteredViewProjMat[2][1], g_jitteredViewProjMat[2][2], g_jitteredViewProjMat[2][3]).xywx, asfloat(r4.xyzx));
                        r4.xyz = asuint((fxo_shader_fxo_precise_13971)).xyz;
                        precise float4 fxo_shader_fxo_precise_14236 = asfloat(r4.xyzx) + float4(g_jitteredViewProjMat[3][0], g_jitteredViewProjMat[3][1], g_jitteredViewProjMat[3][2], g_jitteredViewProjMat[3][3]).xywx;
                        r4.xyz = asuint((fxo_shader_fxo_precise_14236)).xyz;
                        precise float4 fxo_shader_fxo_precise_14479 = asfloat(r4.xxyx) / asfloat(r4.zzzz);
                        r0.yz = asuint((fxo_shader_fxo_precise_14479)).yz;
                        precise float4 fxo_shader_fxo_precise_14609 = saturate(mad(asfloat(r0.yzyy), float4(0.5f, -0.5f, 0.0f, 0.0f), float4(0.5f, 0.5f, 0.0f, 0.0f)));
                        r4.xy = asuint((fxo_shader_fxo_precise_14609)).xy;
                        r0.y = asuint((float4(asuint(float4(g_volumetricFogParams.fogStart, g_volumetricFogParams.fogDistance, asfloat(g_volumetricFogParams.fogTextureDepth), asfloat(g_volumetricFogParams.fogEnabled)).zzzz)))).y;
                        precise float4 fxo_shader_fxo_precise_15013 = asfloat(r0.yyyy) * asfloat(r0.xxxx);
                        r0.x = asuint((fxo_shader_fxo_precise_15013)).x;
                        precise float4 fxo_shader_fxo_precise_15141 = asfloat(r0.xxxx) / float4(g_volumetricFogParams.curveCConst, g_volumetricFogParams.curvePConst, 0.0f, 0.0f).xxxx;
                        r0.x = asuint((fxo_shader_fxo_precise_15141)).x;
                        precise float4 fxo_shader_fxo_precise_15346 = asfloat(r0.xxxx) + (1.0f).xxxx;
                        r0.x = asuint((fxo_shader_fxo_precise_15346)).x;
                        r0.x = asuint((log2(asfloat(r0.xxxx)))).x;
                        precise float4 fxo_shader_fxo_precise_15520 = asfloat(r0.xxxx) * float4(g_volumetricFogParams.curveCConst, g_volumetricFogParams.curvePConst, 0.0f, 0.0f).yyyy;
                        r0.x = asuint((fxo_shader_fxo_precise_15520)).x;
                        precise float4 fxo_shader_fxo_precise_15725 = asfloat(r0.xxxx) * (1.0000002f).xxxx;
                        r0.x = asuint((fxo_shader_fxo_precise_15725)).x;
                        precise float4 fxo_shader_fxo_precise_15848 = saturate(asfloat(r0.xxxx) / asfloat(r0.yyyy));
                        r4.z = asuint((fxo_shader_fxo_precise_15848)).z;
                        r4.xyzw = asuint((g_volumetricFogTexture.SampleLevel(SS_FILTER_LINEAR_ADDRESS_CLAMP_shared, asfloat(r4.xyzx).xyz, (0.0f).xxxx.x).xyzw)).xyzw;
                        precise float4 fxo_shader_fxo_precise_16136 = mad(asfloat(r2.xyzx), asfloat(r4.wwww), asfloat(r4.xyzx));
                        r2.xyz = asuint((fxo_shader_fxo_precise_16136)).xyz;
                        precise float4 fxo_shader_fxo_precise_16290 = asfloat(r2.wwww) * asfloat(r4.wwww);
                        r2.w = asuint((fxo_shader_fxo_precise_16290)).w;
                    }
                }
                else {
                    precise float4 fxo_shader_fxo_precise_6868 = asfloat(r3.wwww) / asfloat(r2.yyyy);
                    r2.y = asuint((fxo_shader_fxo_precise_6868)).y;
                    precise float4 fxo_shader_fxo_precise_6986 = mad(asfloat(r1.yyyy), asfloat(r1.zzzz), (-float4(g_fogParams.m_densityHeightFalloffDistance.x, g_fogParams.m_densityHeightFalloffDistance.y, g_fogParams.m_densityHeightFalloffDistance.z, g_fogParams.m_densityHeightFalloffDistance.w).zzzz));
                    r3.w = asuint((fxo_shader_fxo_precise_6986)).w;
                    r3.w = asuint((max(asfloat(r3.wwww), (0.0f).xxxx))).w;
                    precise float4 fxo_shader_fxo_precise_7367 = asfloat(r2.yyyy) * asfloat(r3.wwww);
                    r3.w = asuint((fxo_shader_fxo_precise_7367)).w;
                    r2.x = asuint((saturate(dot(asfloat(r2.xzwx).xyz, (-float4(g_sunLight.m_dir.x, g_sunLight.m_dir.y, g_sunLight.m_dir.z, 0.0f).xyzx).xyz).xxxx))).x;
                    r2.x = asuint((log2(asfloat(r2.xxxx)))).x;
                    precise float4 fxo_shader_fxo_precise_7683 = asfloat(r1.xxxx) * asfloat(r2.xxxx);
                    r1.x = asuint((fxo_shader_fxo_precise_7683)).x;
                    r1.x = asuint((exp2(asfloat(r1.xxxx)))).x;
                    precise float4 fxo_shader_fxo_precise_7848 = asfloat(r1.xxxx) * float4(g_fogParams.m_scatterColorSunExp.x, g_fogParams.m_scatterColorSunExp.y, g_fogParams.m_scatterColorSunExp.z, g_fogParams.m_scatterColorSunExp.w).xxyz;
                    r2.xzw = asuint((fxo_shader_fxo_precise_7848)).xzw;
                    precise float4 fxo_shader_fxo_precise_8109 = mad(asfloat(r1.yyyy), asfloat(r1.zzzz), (-float4(g_fogParams.m_scatterStartEnabled.x, g_fogParams.m_scatterStartEnabled.y, g_fogParams.m_scatterStartEnabled.z, g_fogParams.m_scatterStartEnabled.w).xxxx));
                    r1.x = asuint((fxo_shader_fxo_precise_8109)).x;
                    r1.x = asuint((max(asfloat(r1.xxxx), (0.0f).xxxx))).x;
                    precise float4 fxo_shader_fxo_precise_8454 = asfloat(r1.xxxx) * asfloat(r2.yyyy);
                    r1.x = asuint((fxo_shader_fxo_precise_8454)).x;
                    r1.x = asuint((exp2((-asfloat(r1.xxxx))))).x;
                    r1.x = asuint((min(asfloat(r1.xxxx), (1.0f).xxxx))).x;
                    precise float4 fxo_shader_fxo_precise_8681 = (-asfloat(r1.xxxx)) + (1.0f).xxxx;
                    r1.x = asuint((fxo_shader_fxo_precise_8681)).x;
                    precise float4 fxo_shader_fxo_precise_8797 = (-asfloat(r1.xxxx)) + (1.0f).xxxx;
                    r1.z = asuint((fxo_shader_fxo_precise_8797)).z;
                    precise float4 fxo_shader_fxo_precise_8913 = mad(asfloat(r0.zzzz), asfloat(r1.zzzz), asfloat(r1.xxxx));
                    r1.x = asuint((fxo_shader_fxo_precise_8913)).x;
                    precise float4 fxo_shader_fxo_precise_9053 = asfloat(r1.xxxx) * asfloat(r2.xzwx);
                    r2.xyz = asuint((fxo_shader_fxo_precise_9053)).xyz;
                    r1.x = asuint((exp2((-asfloat(r3.wwww))))).x;
                    r1.x = asuint((min(asfloat(r1.xxxx), (1.0f).xxxx))).x;
                    precise float4 fxo_shader_fxo_precise_9284 = (-asfloat(r1.xxxx)) + (1.0f).xxxx;
                    r1.x = asuint((fxo_shader_fxo_precise_9284)).x;
                    precise float4 fxo_shader_fxo_precise_9400 = (-asfloat(r1.xxxx)) + (1.0f).xxxx;
                    r1.z = asuint((fxo_shader_fxo_precise_9400)).z;
                    precise float4 fxo_shader_fxo_precise_9516 = mad(asfloat(r0.zzzz), asfloat(r1.zzzz), asfloat(r1.xxxx));
                    r0.z = asuint((fxo_shader_fxo_precise_9516)).z;
                    precise float4 fxo_shader_fxo_precise_9656 = mad(float4(g_fogParams.m_colorEdgeFog.x, g_fogParams.m_colorEdgeFog.y, g_fogParams.m_colorEdgeFog.z, g_fogParams.m_colorEdgeFog.w).xyzx, asfloat(r0.zzzz), asfloat(r2.xyzx));
                    r2.xyz = asuint((fxo_shader_fxo_precise_9656)).xyz;
                    precise float4 fxo_shader_fxo_precise_9915 = asfloat(r2.xyzx) * float4(g_fogParams.m_scatterStartEnabled.x, g_fogParams.m_scatterStartEnabled.y, g_fogParams.m_scatterStartEnabled.z, g_fogParams.m_scatterStartEnabled.w).yyyy;
                    r2.xyz = asuint((fxo_shader_fxo_precise_9915)).xyz;
                    precise float4 fxo_shader_fxo_precise_10180 = mad((-asfloat(r0.zzzz)), float4(g_fogParams.m_scatterStartEnabled.x, g_fogParams.m_scatterStartEnabled.y, g_fogParams.m_scatterStartEnabled.z, g_fogParams.m_scatterStartEnabled.w).yyyy, (1.0f).xxxx);
                    r2.w = asuint((fxo_shader_fxo_precise_10180)).w;
                    if (asuint((float4(g_volumetricFogParams.fogStart, g_volumetricFogParams.fogDistance, asfloat(g_volumetricFogParams.fogTextureDepth), asfloat(g_volumetricFogParams.fogEnabled)).wwww).x) != 0u) {
                        r0.z = asuint((sqrt(asfloat(r1.yyyy)))).z;
                        precise float4 fxo_shader_fxo_precise_10713 = asfloat(r0.zzzz) / float4(g_volumetricFogParams.fogStart, g_volumetricFogParams.fogDistance, asfloat(g_volumetricFogParams.fogTextureDepth), asfloat(g_volumetricFogParams.fogEnabled)).yyyy;
                        r0.z = asuint((fxo_shader_fxo_precise_10713)).z;
                        precise float4 fxo_shader_fxo_precise_10994 = asfloat(r3.yyyy) * float4(g_jitteredViewProjMat[1][0], g_jitteredViewProjMat[1][1], g_jitteredViewProjMat[1][2], g_jitteredViewProjMat[1][3]).xywx;
                        r1.xyz = asuint((fxo_shader_fxo_precise_10994)).xyz;
                        precise float4 fxo_shader_fxo_precise_11237 = mad(asfloat(r3.xxxx), float4(g_jitteredViewProjMat[0][0], g_jitteredViewProjMat[0][1], g_jitteredViewProjMat[0][2], g_jitteredViewProjMat[0][3]).xywx, asfloat(r1.xyzx));
                        r1.xyz = asuint((fxo_shader_fxo_precise_11237)).xyz;
                        precise float4 fxo_shader_fxo_precise_11502 = mad(asfloat(r3.zzzz), float4(g_jitteredViewProjMat[2][0], g_jitteredViewProjMat[2][1], g_jitteredViewProjMat[2][2], g_jitteredViewProjMat[2][3]).xywx, asfloat(r1.xyzx));
                        r1.xyz = asuint((fxo_shader_fxo_precise_11502)).xyz;
                        precise float4 fxo_shader_fxo_precise_11767 = asfloat(r1.xyzx) + float4(g_jitteredViewProjMat[3][0], g_jitteredViewProjMat[3][1], g_jitteredViewProjMat[3][2], g_jitteredViewProjMat[3][3]).xywx;
                        r1.xyz = asuint((fxo_shader_fxo_precise_11767)).xyz;
                        precise float4 fxo_shader_fxo_precise_12010 = asfloat(r1.xyxx) / asfloat(r1.zzzz);
                        r1.xy = asuint((fxo_shader_fxo_precise_12010)).xy;
                        precise float4 fxo_shader_fxo_precise_12140 = saturate(mad(asfloat(r1.xyxx), float4(0.5f, -0.5f, 0.0f, 0.0f), float4(0.5f, 0.5f, 0.0f, 0.0f)));
                        r1.xy = asuint((fxo_shader_fxo_precise_12140)).xy;
                        r3.w = asuint((float4(asuint(float4(g_volumetricFogParams.fogStart, g_volumetricFogParams.fogDistance, asfloat(g_volumetricFogParams.fogTextureDepth), asfloat(g_volumetricFogParams.fogEnabled)).zzzz)))).w;
                        precise float4 fxo_shader_fxo_precise_12544 = asfloat(r0.zzzz) * asfloat(r3.wwww);
                        r0.z = asuint((fxo_shader_fxo_precise_12544)).z;
                        precise float4 fxo_shader_fxo_precise_12672 = asfloat(r0.zzzz) / float4(g_volumetricFogParams.curveCConst, g_volumetricFogParams.curvePConst, 0.0f, 0.0f).xxxx;
                        r0.z = asuint((fxo_shader_fxo_precise_12672)).z;
                        precise float4 fxo_shader_fxo_precise_12877 = asfloat(r0.zzzz) + (1.0f).xxxx;
                        r0.z = asuint((fxo_shader_fxo_precise_12877)).z;
                        r0.z = asuint((log2(asfloat(r0.zzzz)))).z;
                        precise float4 fxo_shader_fxo_precise_13051 = asfloat(r0.zzzz) * float4(g_volumetricFogParams.curveCConst, g_volumetricFogParams.curvePConst, 0.0f, 0.0f).yyyy;
                        r0.z = asuint((fxo_shader_fxo_precise_13051)).z;
                        precise float4 fxo_shader_fxo_precise_13256 = asfloat(r0.zzzz) * (1.0000002f).xxxx;
                        r0.z = asuint((fxo_shader_fxo_precise_13256)).z;
                        precise float4 fxo_shader_fxo_precise_13379 = saturate(asfloat(r0.zzzz) / asfloat(r3.wwww));
                        r1.z = asuint((fxo_shader_fxo_precise_13379)).z;
                        r4.xyzw = asuint((g_volumetricFogTexture.SampleLevel(SS_FILTER_LINEAR_ADDRESS_CLAMP_shared, asfloat(r1.xyzx).xyz, (0.0f).xxxx.x).xyzw)).xyzw;
                        precise float4 fxo_shader_fxo_precise_13667 = mad(asfloat(r2.xyzx), asfloat(r4.wwww), asfloat(r4.xyzx));
                        r2.xyz = asuint((fxo_shader_fxo_precise_13667)).xyz;
                        precise float4 fxo_shader_fxo_precise_13821 = asfloat(r2.wwww) * asfloat(r4.wwww);
                        r2.w = asuint((fxo_shader_fxo_precise_13821)).w;
                    }
                }
            }
        }
    }
    else {
        if (fxo_selection2 == true) {
            if (fxo_selection1 == true) {
                if (fxo_selection0 == true) {
                    r3.w = asuint((asfloat(((0.001f).xxxx < abs(asfloat(r2.yyyy))) ? 0xffffffffu : 0u))).w;
                    r2.y = asuint((asuint(asfloat(r3.wwww)) != 0u ? asfloat(r2.yyyy) : (0.001f).xxxx)).y;
                    precise float4 fxo_shader_fxo_precise_14561 = asfloat(r2.yyyy) * float4(g_fogParams.m_densityHeightFalloffDistance.x, g_fogParams.m_densityHeightFalloffDistance.y, g_fogParams.m_densityHeightFalloffDistance.z, g_fogParams.m_densityHeightFalloffDistance.w).yyyy;
                    r2.y = asuint((fxo_shader_fxo_precise_14561)).y;
                    r3.w = asuint((exp2((-asfloat(r2.yyyy))))).w;
                    precise float4 fxo_shader_fxo_precise_14910 = (-asfloat(r3.wwww)) + (1.0f).xxxx;
                    r3.w = asuint((fxo_shader_fxo_precise_14910)).w;
                    precise float4 fxo_shader_fxo_precise_15028 = asfloat(r3.wwww) * float4(g_fogParamsView.x, g_fogParamsView.y, g_fogParamsView.z, g_fogParamsView.w).xxxx;
                    r3.w = asuint((fxo_shader_fxo_precise_15028)).w;
                    precise float4 fxo_shader_fxo_precise_15219 = asfloat(r3.wwww) / asfloat(r2.yyyy);
                    r2.y = asuint((fxo_shader_fxo_precise_15219)).y;
                    precise float4 fxo_shader_fxo_precise_15339 = mad(asfloat(r0.zzzz), asfloat(r1.zzzz), (-float4(g_fogParams.m_densityHeightFalloffDistance.x, g_fogParams.m_densityHeightFalloffDistance.y, g_fogParams.m_densityHeightFalloffDistance.z, g_fogParams.m_densityHeightFalloffDistance.w).zzzz));
                    r3.w = asuint((fxo_shader_fxo_precise_15339)).w;
                    r3.w = asuint((max(asfloat(r3.wwww), (0.0f).xxxx))).w;
                    precise float4 fxo_shader_fxo_precise_15722 = asfloat(r2.yyyy) * asfloat(r3.wwww);
                    r3.w = asuint((fxo_shader_fxo_precise_15722)).w;
                    r2.x = asuint((saturate(dot(asfloat(r2.xzwx).xyz, (-float4(g_sunLight.m_dir.x, g_sunLight.m_dir.y, g_sunLight.m_dir.z, 0.0f).xyzx).xyz).xxxx))).x;
                    r2.x = asuint((log2(asfloat(r2.xxxx)))).x;
                    precise float4 fxo_shader_fxo_precise_16040 = asfloat(r0.yyyy) * asfloat(r2.xxxx);
                    r0.y = asuint((fxo_shader_fxo_precise_16040)).y;
                    r0.y = asuint((exp2(asfloat(r0.yyyy)))).y;
                    precise float4 fxo_shader_fxo_precise_16207 = asfloat(r0.yyyy) * float4(g_fogParams.m_scatterColorSunExp.x, g_fogParams.m_scatterColorSunExp.y, g_fogParams.m_scatterColorSunExp.z, g_fogParams.m_scatterColorSunExp.w).xxyz;
                    r2.xzw = asuint((fxo_shader_fxo_precise_16207)).xzw;
                    precise float4 fxo_shader_fxo_precise_16470 = mad(asfloat(r0.zzzz), asfloat(r1.zzzz), (-float4(g_fogParams.m_scatterStartEnabled.x, g_fogParams.m_scatterStartEnabled.y, g_fogParams.m_scatterStartEnabled.z, g_fogParams.m_scatterStartEnabled.w).xxxx));
                    r0.y = asuint((fxo_shader_fxo_precise_16470)).y;
                    r0.y = asuint((max(asfloat(r0.yyyy), (0.0f).xxxx))).y;
                    precise float4 fxo_shader_fxo_precise_16817 = asfloat(r0.yyyy) * asfloat(r2.yyyy);
                    r0.y = asuint((fxo_shader_fxo_precise_16817)).y;
                    r0.y = asuint((exp2((-asfloat(r0.yyyy))))).y;
                    r0.y = asuint((min(asfloat(r0.yyyy), (1.0f).xxxx))).y;
                    precise float4 fxo_shader_fxo_precise_17046 = (-asfloat(r0.yyyy)) + (1.0f).xxxx;
                    r0.y = asuint((fxo_shader_fxo_precise_17046)).y;
                    precise float4 fxo_shader_fxo_precise_17164 = (-asfloat(r0.yyyy)) + (1.0f).xxxx;
                    r1.z = asuint((fxo_shader_fxo_precise_17164)).z;
                    precise float4 fxo_shader_fxo_precise_17282 = mad(asfloat(r0.xxxx), asfloat(r1.zzzz), asfloat(r0.yyyy));
                    r0.y = asuint((fxo_shader_fxo_precise_17282)).y;
                    precise float4 fxo_shader_fxo_precise_17424 = asfloat(r0.yyyy) * asfloat(r2.xzwx);
                    r2.xyz = asuint((fxo_shader_fxo_precise_17424)).xyz;
                    r0.y = asuint((exp2((-asfloat(r3.wwww))))).y;
                    r0.y = asuint((min(asfloat(r0.yyyy), (1.0f).xxxx))).y;
                    precise float4 fxo_shader_fxo_precise_17657 = (-asfloat(r0.yyyy)) + (1.0f).xxxx;
                    r0.y = asuint((fxo_shader_fxo_precise_17657)).y;
                    precise float4 fxo_shader_fxo_precise_17775 = (-asfloat(r0.yyyy)) + (1.0f).xxxx;
                    r1.z = asuint((fxo_shader_fxo_precise_17775)).z;
                    precise float4 fxo_shader_fxo_precise_17893 = mad(asfloat(r0.xxxx), asfloat(r1.zzzz), asfloat(r0.yyyy));
                    r0.x = asuint((fxo_shader_fxo_precise_17893)).x;
                    precise float4 fxo_shader_fxo_precise_18035 = mad(float4(g_fogParams.m_colorEdgeFog.x, g_fogParams.m_colorEdgeFog.y, g_fogParams.m_colorEdgeFog.z, g_fogParams.m_colorEdgeFog.w).xyzx, asfloat(r0.xxxx), asfloat(r2.xyzx));
                    r2.xyz = asuint((fxo_shader_fxo_precise_18035)).xyz;
                    precise float4 fxo_shader_fxo_precise_18296 = asfloat(r2.xyzx) * float4(g_fogParams.m_scatterStartEnabled.x, g_fogParams.m_scatterStartEnabled.y, g_fogParams.m_scatterStartEnabled.z, g_fogParams.m_scatterStartEnabled.w).yyyy;
                    r2.xyz = asuint((fxo_shader_fxo_precise_18296)).xyz;
                    precise float4 fxo_shader_fxo_precise_18563 = mad((-asfloat(r0.xxxx)), float4(g_fogParams.m_scatterStartEnabled.x, g_fogParams.m_scatterStartEnabled.y, g_fogParams.m_scatterStartEnabled.z, g_fogParams.m_scatterStartEnabled.w).yyyy, (1.0f).xxxx);
                    r2.w = asuint((fxo_shader_fxo_precise_18563)).w;
                }
                else {
                    r3.w = asuint((asfloat(((0.001f).xxxx < abs(asfloat(r2.yyyy))) ? 0xffffffffu : 0u))).w;
                    r2.y = asuint((asuint(asfloat(r3.wwww)) != 0u ? asfloat(r2.yyyy) : (0.001f).xxxx)).y;
                    precise float4 fxo_shader_fxo_precise_13088 = asfloat(r2.yyyy) * float4(g_fogParams.m_densityHeightFalloffDistance.x, g_fogParams.m_densityHeightFalloffDistance.y, g_fogParams.m_densityHeightFalloffDistance.z, g_fogParams.m_densityHeightFalloffDistance.w).yyyy;
                    r2.y = asuint((fxo_shader_fxo_precise_13088)).y;
                    r3.w = asuint((exp2((-asfloat(r2.yyyy))))).w;
                    precise float4 fxo_shader_fxo_precise_13437 = (-asfloat(r3.wwww)) + (1.0f).xxxx;
                    r3.w = asuint((fxo_shader_fxo_precise_13437)).w;
                    precise float4 fxo_shader_fxo_precise_13555 = asfloat(r3.wwww) * float4(g_fogParamsView.x, g_fogParamsView.y, g_fogParamsView.z, g_fogParamsView.w).xxxx;
                    r3.w = asuint((fxo_shader_fxo_precise_13555)).w;
                    precise float4 fxo_shader_fxo_precise_13746 = asfloat(r3.wwww) / asfloat(r2.yyyy);
                    r2.y = asuint((fxo_shader_fxo_precise_13746)).y;
                    precise float4 fxo_shader_fxo_precise_13866 = mad(asfloat(r0.zzzz), asfloat(r1.zzzz), (-float4(g_fogParams.m_densityHeightFalloffDistance.x, g_fogParams.m_densityHeightFalloffDistance.y, g_fogParams.m_densityHeightFalloffDistance.z, g_fogParams.m_densityHeightFalloffDistance.w).zzzz));
                    r3.w = asuint((fxo_shader_fxo_precise_13866)).w;
                    r3.w = asuint((max(asfloat(r3.wwww), (0.0f).xxxx))).w;
                    precise float4 fxo_shader_fxo_precise_14249 = asfloat(r2.yyyy) * asfloat(r3.wwww);
                    r3.w = asuint((fxo_shader_fxo_precise_14249)).w;
                    r2.x = asuint((saturate(dot(asfloat(r2.xzwx).xyz, (-float4(g_sunLight.m_dir.x, g_sunLight.m_dir.y, g_sunLight.m_dir.z, 0.0f).xyzx).xyz).xxxx))).x;
                    r2.x = asuint((log2(asfloat(r2.xxxx)))).x;
                    precise float4 fxo_shader_fxo_precise_14567 = asfloat(r0.yyyy) * asfloat(r2.xxxx);
                    r0.y = asuint((fxo_shader_fxo_precise_14567)).y;
                    r0.y = asuint((exp2(asfloat(r0.yyyy)))).y;
                    precise float4 fxo_shader_fxo_precise_14734 = asfloat(r0.yyyy) * float4(g_fogParams.m_scatterColorSunExp.x, g_fogParams.m_scatterColorSunExp.y, g_fogParams.m_scatterColorSunExp.z, g_fogParams.m_scatterColorSunExp.w).xxyz;
                    r2.xzw = asuint((fxo_shader_fxo_precise_14734)).xzw;
                    precise float4 fxo_shader_fxo_precise_14997 = mad(asfloat(r0.zzzz), asfloat(r1.zzzz), (-float4(g_fogParams.m_scatterStartEnabled.x, g_fogParams.m_scatterStartEnabled.y, g_fogParams.m_scatterStartEnabled.z, g_fogParams.m_scatterStartEnabled.w).xxxx));
                    r0.y = asuint((fxo_shader_fxo_precise_14997)).y;
                    r0.y = asuint((max(asfloat(r0.yyyy), (0.0f).xxxx))).y;
                    precise float4 fxo_shader_fxo_precise_15344 = asfloat(r0.yyyy) * asfloat(r2.yyyy);
                    r0.y = asuint((fxo_shader_fxo_precise_15344)).y;
                    r0.y = asuint((exp2((-asfloat(r0.yyyy))))).y;
                    r0.y = asuint((min(asfloat(r0.yyyy), (1.0f).xxxx))).y;
                    precise float4 fxo_shader_fxo_precise_15573 = (-asfloat(r0.yyyy)) + (1.0f).xxxx;
                    r0.y = asuint((fxo_shader_fxo_precise_15573)).y;
                    precise float4 fxo_shader_fxo_precise_15691 = (-asfloat(r0.yyyy)) + (1.0f).xxxx;
                    r1.z = asuint((fxo_shader_fxo_precise_15691)).z;
                    precise float4 fxo_shader_fxo_precise_15809 = mad(asfloat(r0.xxxx), asfloat(r1.zzzz), asfloat(r0.yyyy));
                    r0.y = asuint((fxo_shader_fxo_precise_15809)).y;
                    precise float4 fxo_shader_fxo_precise_15951 = asfloat(r0.yyyy) * asfloat(r2.xzwx);
                    r2.xyz = asuint((fxo_shader_fxo_precise_15951)).xyz;
                    r0.y = asuint((exp2((-asfloat(r3.wwww))))).y;
                    r0.y = asuint((min(asfloat(r0.yyyy), (1.0f).xxxx))).y;
                    precise float4 fxo_shader_fxo_precise_16184 = (-asfloat(r0.yyyy)) + (1.0f).xxxx;
                    r0.y = asuint((fxo_shader_fxo_precise_16184)).y;
                    precise float4 fxo_shader_fxo_precise_16302 = (-asfloat(r0.yyyy)) + (1.0f).xxxx;
                    r1.z = asuint((fxo_shader_fxo_precise_16302)).z;
                    precise float4 fxo_shader_fxo_precise_16420 = mad(asfloat(r0.xxxx), asfloat(r1.zzzz), asfloat(r0.yyyy));
                    r0.x = asuint((fxo_shader_fxo_precise_16420)).x;
                    precise float4 fxo_shader_fxo_precise_16562 = mad(float4(g_fogParams.m_colorEdgeFog.x, g_fogParams.m_colorEdgeFog.y, g_fogParams.m_colorEdgeFog.z, g_fogParams.m_colorEdgeFog.w).xyzx, asfloat(r0.xxxx), asfloat(r2.xyzx));
                    r2.xyz = asuint((fxo_shader_fxo_precise_16562)).xyz;
                    precise float4 fxo_shader_fxo_precise_16823 = asfloat(r2.xyzx) * float4(g_fogParams.m_scatterStartEnabled.x, g_fogParams.m_scatterStartEnabled.y, g_fogParams.m_scatterStartEnabled.z, g_fogParams.m_scatterStartEnabled.w).yyyy;
                    r2.xyz = asuint((fxo_shader_fxo_precise_16823)).xyz;
                    precise float4 fxo_shader_fxo_precise_17090 = mad((-asfloat(r0.xxxx)), float4(g_fogParams.m_scatterStartEnabled.x, g_fogParams.m_scatterStartEnabled.y, g_fogParams.m_scatterStartEnabled.z, g_fogParams.m_scatterStartEnabled.w).yyyy, (1.0f).xxxx);
                    r2.w = asuint((fxo_shader_fxo_precise_17090)).w;
                    if (asuint((float4(g_volumetricFogParams.fogStart, g_volumetricFogParams.fogDistance, asfloat(g_volumetricFogParams.fogTextureDepth), asfloat(g_volumetricFogParams.fogEnabled)).wwww).x) != 0u) {
                        r0.x = asuint((sqrt(asfloat(r0.zzzz)))).x;
                        precise float4 fxo_shader_fxo_precise_17623 = asfloat(r0.xxxx) / float4(g_volumetricFogParams.fogStart, g_volumetricFogParams.fogDistance, asfloat(g_volumetricFogParams.fogTextureDepth), asfloat(g_volumetricFogParams.fogEnabled)).yyyy;
                        r0.x = asuint((fxo_shader_fxo_precise_17623)).x;
                        precise float4 fxo_shader_fxo_precise_17904 = asfloat(r3.yyyy) * float4(g_jitteredViewProjMat[1][0], g_jitteredViewProjMat[1][1], g_jitteredViewProjMat[1][2], g_jitteredViewProjMat[1][3]).xywx;
                        r4.xyz = asuint((fxo_shader_fxo_precise_17904)).xyz;
                        precise float4 fxo_shader_fxo_precise_18147 = mad(asfloat(r3.xxxx), float4(g_jitteredViewProjMat[0][0], g_jitteredViewProjMat[0][1], g_jitteredViewProjMat[0][2], g_jitteredViewProjMat[0][3]).xywx, asfloat(r4.xyzx));
                        r4.xyz = asuint((fxo_shader_fxo_precise_18147)).xyz;
                        precise float4 fxo_shader_fxo_precise_18412 = mad(asfloat(r3.zzzz), float4(g_jitteredViewProjMat[2][0], g_jitteredViewProjMat[2][1], g_jitteredViewProjMat[2][2], g_jitteredViewProjMat[2][3]).xywx, asfloat(r4.xyzx));
                        r4.xyz = asuint((fxo_shader_fxo_precise_18412)).xyz;
                        precise float4 fxo_shader_fxo_precise_18677 = asfloat(r4.xyzx) + float4(g_jitteredViewProjMat[3][0], g_jitteredViewProjMat[3][1], g_jitteredViewProjMat[3][2], g_jitteredViewProjMat[3][3]).xywx;
                        r4.xyz = asuint((fxo_shader_fxo_precise_18677)).xyz;
                        precise float4 fxo_shader_fxo_precise_18920 = asfloat(r4.xxyx) / asfloat(r4.zzzz);
                        r0.yz = asuint((fxo_shader_fxo_precise_18920)).yz;
                        precise float4 fxo_shader_fxo_precise_19050 = saturate(mad(asfloat(r0.yzyy), float4(0.5f, -0.5f, 0.0f, 0.0f), float4(0.5f, 0.5f, 0.0f, 0.0f)));
                        r4.xy = asuint((fxo_shader_fxo_precise_19050)).xy;
                        r0.y = asuint((float4(asuint(float4(g_volumetricFogParams.fogStart, g_volumetricFogParams.fogDistance, asfloat(g_volumetricFogParams.fogTextureDepth), asfloat(g_volumetricFogParams.fogEnabled)).zzzz)))).y;
                        precise float4 fxo_shader_fxo_precise_19454 = asfloat(r0.yyyy) * asfloat(r0.xxxx);
                        r0.x = asuint((fxo_shader_fxo_precise_19454)).x;
                        precise float4 fxo_shader_fxo_precise_19582 = asfloat(r0.xxxx) / float4(g_volumetricFogParams.curveCConst, g_volumetricFogParams.curvePConst, 0.0f, 0.0f).xxxx;
                        r0.x = asuint((fxo_shader_fxo_precise_19582)).x;
                        precise float4 fxo_shader_fxo_precise_19787 = asfloat(r0.xxxx) + (1.0f).xxxx;
                        r0.x = asuint((fxo_shader_fxo_precise_19787)).x;
                        r0.x = asuint((log2(asfloat(r0.xxxx)))).x;
                        precise float4 fxo_shader_fxo_precise_19961 = asfloat(r0.xxxx) * float4(g_volumetricFogParams.curveCConst, g_volumetricFogParams.curvePConst, 0.0f, 0.0f).yyyy;
                        r0.x = asuint((fxo_shader_fxo_precise_19961)).x;
                        precise float4 fxo_shader_fxo_precise_20166 = asfloat(r0.xxxx) * (1.0000002f).xxxx;
                        r0.x = asuint((fxo_shader_fxo_precise_20166)).x;
                        precise float4 fxo_shader_fxo_precise_20289 = saturate(asfloat(r0.xxxx) / asfloat(r0.yyyy));
                        r4.z = asuint((fxo_shader_fxo_precise_20289)).z;
                        r4.xyzw = asuint((g_volumetricFogTexture.SampleLevel(SS_FILTER_LINEAR_ADDRESS_CLAMP_shared, asfloat(r4.xyzx).xyz, (0.0f).xxxx.x).xyzw)).xyzw;
                        precise float4 fxo_shader_fxo_precise_20577 = mad(asfloat(r2.xyzx), asfloat(r4.wwww), asfloat(r4.xyzx));
                        r2.xyz = asuint((fxo_shader_fxo_precise_20577)).xyz;
                        precise float4 fxo_shader_fxo_precise_20731 = asfloat(r2.wwww) * asfloat(r4.wwww);
                        r2.w = asuint((fxo_shader_fxo_precise_20731)).w;
                    }
                }
            }
            else {
                if (fxo_selection0 == true) {
                    r3.w = asuint((asfloat(((0.001f).xxxx < abs(asfloat(r2.yyyy))) ? 0xffffffffu : 0u))).w;
                    r2.y = asuint((asuint(asfloat(r3.wwww)) != 0u ? asfloat(r2.yyyy) : (0.001f).xxxx)).y;
                    precise float4 fxo_shader_fxo_precise_13066 = asfloat(r2.yyyy) * float4(g_fogParams.m_densityHeightFalloffDistance.x, g_fogParams.m_densityHeightFalloffDistance.y, g_fogParams.m_densityHeightFalloffDistance.z, g_fogParams.m_densityHeightFalloffDistance.w).yyyy;
                    r2.y = asuint((fxo_shader_fxo_precise_13066)).y;
                    r3.w = asuint((exp2((-asfloat(r2.yyyy))))).w;
                    precise float4 fxo_shader_fxo_precise_13415 = (-asfloat(r3.wwww)) + (1.0f).xxxx;
                    r3.w = asuint((fxo_shader_fxo_precise_13415)).w;
                    precise float4 fxo_shader_fxo_precise_13533 = asfloat(r3.wwww) * float4(g_fogParamsView.x, g_fogParamsView.y, g_fogParamsView.z, g_fogParamsView.w).xxxx;
                    r3.w = asuint((fxo_shader_fxo_precise_13533)).w;
                    precise float4 fxo_shader_fxo_precise_13724 = asfloat(r3.wwww) / asfloat(r2.yyyy);
                    r2.y = asuint((fxo_shader_fxo_precise_13724)).y;
                    precise float4 fxo_shader_fxo_precise_13844 = mad(asfloat(r0.zzzz), asfloat(r1.zzzz), (-float4(g_fogParams.m_densityHeightFalloffDistance.x, g_fogParams.m_densityHeightFalloffDistance.y, g_fogParams.m_densityHeightFalloffDistance.z, g_fogParams.m_densityHeightFalloffDistance.w).zzzz));
                    r3.w = asuint((fxo_shader_fxo_precise_13844)).w;
                    r3.w = asuint((max(asfloat(r3.wwww), (0.0f).xxxx))).w;
                    precise float4 fxo_shader_fxo_precise_14227 = asfloat(r2.yyyy) * asfloat(r3.wwww);
                    r3.w = asuint((fxo_shader_fxo_precise_14227)).w;
                    r2.x = asuint((saturate(dot(asfloat(r2.xzwx).xyz, (-float4(g_sunLight.m_dir.x, g_sunLight.m_dir.y, g_sunLight.m_dir.z, 0.0f).xyzx).xyz).xxxx))).x;
                    r2.x = asuint((log2(asfloat(r2.xxxx)))).x;
                    precise float4 fxo_shader_fxo_precise_14545 = asfloat(r0.yyyy) * asfloat(r2.xxxx);
                    r0.y = asuint((fxo_shader_fxo_precise_14545)).y;
                    r0.y = asuint((exp2(asfloat(r0.yyyy)))).y;
                    precise float4 fxo_shader_fxo_precise_14712 = asfloat(r0.yyyy) * float4(g_fogParams.m_scatterColorSunExp.x, g_fogParams.m_scatterColorSunExp.y, g_fogParams.m_scatterColorSunExp.z, g_fogParams.m_scatterColorSunExp.w).xxyz;
                    r2.xzw = asuint((fxo_shader_fxo_precise_14712)).xzw;
                    precise float4 fxo_shader_fxo_precise_14975 = mad(asfloat(r0.zzzz), asfloat(r1.zzzz), (-float4(g_fogParams.m_scatterStartEnabled.x, g_fogParams.m_scatterStartEnabled.y, g_fogParams.m_scatterStartEnabled.z, g_fogParams.m_scatterStartEnabled.w).xxxx));
                    r0.y = asuint((fxo_shader_fxo_precise_14975)).y;
                    r0.y = asuint((max(asfloat(r0.yyyy), (0.0f).xxxx))).y;
                    precise float4 fxo_shader_fxo_precise_15322 = asfloat(r0.yyyy) * asfloat(r2.yyyy);
                    r0.y = asuint((fxo_shader_fxo_precise_15322)).y;
                    r0.y = asuint((exp2((-asfloat(r0.yyyy))))).y;
                    r0.y = asuint((min(asfloat(r0.yyyy), (1.0f).xxxx))).y;
                    precise float4 fxo_shader_fxo_precise_15551 = (-asfloat(r0.yyyy)) + (1.0f).xxxx;
                    r0.y = asuint((fxo_shader_fxo_precise_15551)).y;
                    precise float4 fxo_shader_fxo_precise_15669 = (-asfloat(r0.yyyy)) + (1.0f).xxxx;
                    r1.z = asuint((fxo_shader_fxo_precise_15669)).z;
                    precise float4 fxo_shader_fxo_precise_15787 = mad(asfloat(r0.xxxx), asfloat(r1.zzzz), asfloat(r0.yyyy));
                    r0.y = asuint((fxo_shader_fxo_precise_15787)).y;
                    precise float4 fxo_shader_fxo_precise_15929 = asfloat(r0.yyyy) * asfloat(r2.xzwx);
                    r2.xyz = asuint((fxo_shader_fxo_precise_15929)).xyz;
                    r0.y = asuint((exp2((-asfloat(r3.wwww))))).y;
                    r0.y = asuint((min(asfloat(r0.yyyy), (1.0f).xxxx))).y;
                    precise float4 fxo_shader_fxo_precise_16162 = (-asfloat(r0.yyyy)) + (1.0f).xxxx;
                    r0.y = asuint((fxo_shader_fxo_precise_16162)).y;
                    precise float4 fxo_shader_fxo_precise_16280 = (-asfloat(r0.yyyy)) + (1.0f).xxxx;
                    r1.z = asuint((fxo_shader_fxo_precise_16280)).z;
                    precise float4 fxo_shader_fxo_precise_16398 = mad(asfloat(r0.xxxx), asfloat(r1.zzzz), asfloat(r0.yyyy));
                    r0.x = asuint((fxo_shader_fxo_precise_16398)).x;
                    precise float4 fxo_shader_fxo_precise_16540 = mad(float4(g_fogParams.m_colorEdgeFog.x, g_fogParams.m_colorEdgeFog.y, g_fogParams.m_colorEdgeFog.z, g_fogParams.m_colorEdgeFog.w).xyzx, asfloat(r0.xxxx), asfloat(r2.xyzx));
                    r2.xyz = asuint((fxo_shader_fxo_precise_16540)).xyz;
                    precise float4 fxo_shader_fxo_precise_16801 = asfloat(r2.xyzx) * float4(g_fogParams.m_scatterStartEnabled.x, g_fogParams.m_scatterStartEnabled.y, g_fogParams.m_scatterStartEnabled.z, g_fogParams.m_scatterStartEnabled.w).yyyy;
                    r2.xyz = asuint((fxo_shader_fxo_precise_16801)).xyz;
                    precise float4 fxo_shader_fxo_precise_17068 = mad((-asfloat(r0.xxxx)), float4(g_fogParams.m_scatterStartEnabled.x, g_fogParams.m_scatterStartEnabled.y, g_fogParams.m_scatterStartEnabled.z, g_fogParams.m_scatterStartEnabled.w).yyyy, (1.0f).xxxx);
                    r2.w = asuint((fxo_shader_fxo_precise_17068)).w;
                }
                else {
                    r3.w = asuint((asfloat(((0.001f).xxxx < abs(asfloat(r2.yyyy))) ? 0xffffffffu : 0u))).w;
                    r2.y = asuint((asuint(asfloat(r3.wwww)) != 0u ? asfloat(r2.yyyy) : (0.001f).xxxx)).y;
                    precise float4 fxo_shader_fxo_precise_10605 = asfloat(r2.yyyy) * float4(g_fogParams.m_densityHeightFalloffDistance.x, g_fogParams.m_densityHeightFalloffDistance.y, g_fogParams.m_densityHeightFalloffDistance.z, g_fogParams.m_densityHeightFalloffDistance.w).yyyy;
                    r2.y = asuint((fxo_shader_fxo_precise_10605)).y;
                    r3.w = asuint((exp2((-asfloat(r2.yyyy))))).w;
                    precise float4 fxo_shader_fxo_precise_10954 = (-asfloat(r3.wwww)) + (1.0f).xxxx;
                    r3.w = asuint((fxo_shader_fxo_precise_10954)).w;
                    precise float4 fxo_shader_fxo_precise_11072 = asfloat(r3.wwww) * float4(g_fogParamsView.x, g_fogParamsView.y, g_fogParamsView.z, g_fogParamsView.w).xxxx;
                    r3.w = asuint((fxo_shader_fxo_precise_11072)).w;
                    precise float4 fxo_shader_fxo_precise_11263 = asfloat(r3.wwww) / asfloat(r2.yyyy);
                    r2.y = asuint((fxo_shader_fxo_precise_11263)).y;
                    precise float4 fxo_shader_fxo_precise_11383 = mad(asfloat(r1.yyyy), asfloat(r1.zzzz), (-float4(g_fogParams.m_densityHeightFalloffDistance.x, g_fogParams.m_densityHeightFalloffDistance.y, g_fogParams.m_densityHeightFalloffDistance.z, g_fogParams.m_densityHeightFalloffDistance.w).zzzz));
                    r3.w = asuint((fxo_shader_fxo_precise_11383)).w;
                    r3.w = asuint((max(asfloat(r3.wwww), (0.0f).xxxx))).w;
                    precise float4 fxo_shader_fxo_precise_11766 = asfloat(r2.yyyy) * asfloat(r3.wwww);
                    r3.w = asuint((fxo_shader_fxo_precise_11766)).w;
                    r2.x = asuint((saturate(dot(asfloat(r2.xzwx).xyz, (-float4(g_sunLight.m_dir.x, g_sunLight.m_dir.y, g_sunLight.m_dir.z, 0.0f).xyzx).xyz).xxxx))).x;
                    r2.x = asuint((log2(asfloat(r2.xxxx)))).x;
                    precise float4 fxo_shader_fxo_precise_12084 = asfloat(r1.xxxx) * asfloat(r2.xxxx);
                    r1.x = asuint((fxo_shader_fxo_precise_12084)).x;
                    r1.x = asuint((exp2(asfloat(r1.xxxx)))).x;
                    precise float4 fxo_shader_fxo_precise_12251 = asfloat(r1.xxxx) * float4(g_fogParams.m_scatterColorSunExp.x, g_fogParams.m_scatterColorSunExp.y, g_fogParams.m_scatterColorSunExp.z, g_fogParams.m_scatterColorSunExp.w).xxyz;
                    r2.xzw = asuint((fxo_shader_fxo_precise_12251)).xzw;
                    precise float4 fxo_shader_fxo_precise_12514 = mad(asfloat(r1.yyyy), asfloat(r1.zzzz), (-float4(g_fogParams.m_scatterStartEnabled.x, g_fogParams.m_scatterStartEnabled.y, g_fogParams.m_scatterStartEnabled.z, g_fogParams.m_scatterStartEnabled.w).xxxx));
                    r1.x = asuint((fxo_shader_fxo_precise_12514)).x;
                    r1.x = asuint((max(asfloat(r1.xxxx), (0.0f).xxxx))).x;
                    precise float4 fxo_shader_fxo_precise_12861 = asfloat(r1.xxxx) * asfloat(r2.yyyy);
                    r1.x = asuint((fxo_shader_fxo_precise_12861)).x;
                    r1.x = asuint((exp2((-asfloat(r1.xxxx))))).x;
                    r1.x = asuint((min(asfloat(r1.xxxx), (1.0f).xxxx))).x;
                    precise float4 fxo_shader_fxo_precise_13090 = (-asfloat(r1.xxxx)) + (1.0f).xxxx;
                    r1.x = asuint((fxo_shader_fxo_precise_13090)).x;
                    precise float4 fxo_shader_fxo_precise_13208 = (-asfloat(r1.xxxx)) + (1.0f).xxxx;
                    r1.z = asuint((fxo_shader_fxo_precise_13208)).z;
                    precise float4 fxo_shader_fxo_precise_13326 = mad(asfloat(r0.zzzz), asfloat(r1.zzzz), asfloat(r1.xxxx));
                    r1.x = asuint((fxo_shader_fxo_precise_13326)).x;
                    precise float4 fxo_shader_fxo_precise_13468 = asfloat(r1.xxxx) * asfloat(r2.xzwx);
                    r2.xyz = asuint((fxo_shader_fxo_precise_13468)).xyz;
                    r1.x = asuint((exp2((-asfloat(r3.wwww))))).x;
                    r1.x = asuint((min(asfloat(r1.xxxx), (1.0f).xxxx))).x;
                    precise float4 fxo_shader_fxo_precise_13701 = (-asfloat(r1.xxxx)) + (1.0f).xxxx;
                    r1.x = asuint((fxo_shader_fxo_precise_13701)).x;
                    precise float4 fxo_shader_fxo_precise_13819 = (-asfloat(r1.xxxx)) + (1.0f).xxxx;
                    r1.z = asuint((fxo_shader_fxo_precise_13819)).z;
                    precise float4 fxo_shader_fxo_precise_13937 = mad(asfloat(r0.zzzz), asfloat(r1.zzzz), asfloat(r1.xxxx));
                    r0.z = asuint((fxo_shader_fxo_precise_13937)).z;
                    precise float4 fxo_shader_fxo_precise_14079 = mad(float4(g_fogParams.m_colorEdgeFog.x, g_fogParams.m_colorEdgeFog.y, g_fogParams.m_colorEdgeFog.z, g_fogParams.m_colorEdgeFog.w).xyzx, asfloat(r0.zzzz), asfloat(r2.xyzx));
                    r2.xyz = asuint((fxo_shader_fxo_precise_14079)).xyz;
                    precise float4 fxo_shader_fxo_precise_14340 = asfloat(r2.xyzx) * float4(g_fogParams.m_scatterStartEnabled.x, g_fogParams.m_scatterStartEnabled.y, g_fogParams.m_scatterStartEnabled.z, g_fogParams.m_scatterStartEnabled.w).yyyy;
                    r2.xyz = asuint((fxo_shader_fxo_precise_14340)).xyz;
                    precise float4 fxo_shader_fxo_precise_14607 = mad((-asfloat(r0.zzzz)), float4(g_fogParams.m_scatterStartEnabled.x, g_fogParams.m_scatterStartEnabled.y, g_fogParams.m_scatterStartEnabled.z, g_fogParams.m_scatterStartEnabled.w).yyyy, (1.0f).xxxx);
                    r2.w = asuint((fxo_shader_fxo_precise_14607)).w;
                    if (asuint((float4(g_volumetricFogParams.fogStart, g_volumetricFogParams.fogDistance, asfloat(g_volumetricFogParams.fogTextureDepth), asfloat(g_volumetricFogParams.fogEnabled)).wwww).x) != 0u) {
                        r0.z = asuint((sqrt(asfloat(r1.yyyy)))).z;
                        precise float4 fxo_shader_fxo_precise_15140 = asfloat(r0.zzzz) / float4(g_volumetricFogParams.fogStart, g_volumetricFogParams.fogDistance, asfloat(g_volumetricFogParams.fogTextureDepth), asfloat(g_volumetricFogParams.fogEnabled)).yyyy;
                        r0.z = asuint((fxo_shader_fxo_precise_15140)).z;
                        precise float4 fxo_shader_fxo_precise_15421 = asfloat(r3.yyyy) * float4(g_jitteredViewProjMat[1][0], g_jitteredViewProjMat[1][1], g_jitteredViewProjMat[1][2], g_jitteredViewProjMat[1][3]).xywx;
                        r1.xyz = asuint((fxo_shader_fxo_precise_15421)).xyz;
                        precise float4 fxo_shader_fxo_precise_15664 = mad(asfloat(r3.xxxx), float4(g_jitteredViewProjMat[0][0], g_jitteredViewProjMat[0][1], g_jitteredViewProjMat[0][2], g_jitteredViewProjMat[0][3]).xywx, asfloat(r1.xyzx));
                        r1.xyz = asuint((fxo_shader_fxo_precise_15664)).xyz;
                        precise float4 fxo_shader_fxo_precise_15929 = mad(asfloat(r3.zzzz), float4(g_jitteredViewProjMat[2][0], g_jitteredViewProjMat[2][1], g_jitteredViewProjMat[2][2], g_jitteredViewProjMat[2][3]).xywx, asfloat(r1.xyzx));
                        r1.xyz = asuint((fxo_shader_fxo_precise_15929)).xyz;
                        precise float4 fxo_shader_fxo_precise_16194 = asfloat(r1.xyzx) + float4(g_jitteredViewProjMat[3][0], g_jitteredViewProjMat[3][1], g_jitteredViewProjMat[3][2], g_jitteredViewProjMat[3][3]).xywx;
                        r1.xyz = asuint((fxo_shader_fxo_precise_16194)).xyz;
                        precise float4 fxo_shader_fxo_precise_16437 = asfloat(r1.xyxx) / asfloat(r1.zzzz);
                        r1.xy = asuint((fxo_shader_fxo_precise_16437)).xy;
                        precise float4 fxo_shader_fxo_precise_16567 = saturate(mad(asfloat(r1.xyxx), float4(0.5f, -0.5f, 0.0f, 0.0f), float4(0.5f, 0.5f, 0.0f, 0.0f)));
                        r1.xy = asuint((fxo_shader_fxo_precise_16567)).xy;
                        r3.w = asuint((float4(asuint(float4(g_volumetricFogParams.fogStart, g_volumetricFogParams.fogDistance, asfloat(g_volumetricFogParams.fogTextureDepth), asfloat(g_volumetricFogParams.fogEnabled)).zzzz)))).w;
                        precise float4 fxo_shader_fxo_precise_16971 = asfloat(r0.zzzz) * asfloat(r3.wwww);
                        r0.z = asuint((fxo_shader_fxo_precise_16971)).z;
                        precise float4 fxo_shader_fxo_precise_17099 = asfloat(r0.zzzz) / float4(g_volumetricFogParams.curveCConst, g_volumetricFogParams.curvePConst, 0.0f, 0.0f).xxxx;
                        r0.z = asuint((fxo_shader_fxo_precise_17099)).z;
                        precise float4 fxo_shader_fxo_precise_17304 = asfloat(r0.zzzz) + (1.0f).xxxx;
                        r0.z = asuint((fxo_shader_fxo_precise_17304)).z;
                        r0.z = asuint((log2(asfloat(r0.zzzz)))).z;
                        precise float4 fxo_shader_fxo_precise_17478 = asfloat(r0.zzzz) * float4(g_volumetricFogParams.curveCConst, g_volumetricFogParams.curvePConst, 0.0f, 0.0f).yyyy;
                        r0.z = asuint((fxo_shader_fxo_precise_17478)).z;
                        precise float4 fxo_shader_fxo_precise_17683 = asfloat(r0.zzzz) * (1.0000002f).xxxx;
                        r0.z = asuint((fxo_shader_fxo_precise_17683)).z;
                        precise float4 fxo_shader_fxo_precise_17806 = saturate(asfloat(r0.zzzz) / asfloat(r3.wwww));
                        r1.z = asuint((fxo_shader_fxo_precise_17806)).z;
                        r4.xyzw = asuint((g_volumetricFogTexture.SampleLevel(SS_FILTER_LINEAR_ADDRESS_CLAMP_shared, asfloat(r1.xyzx).xyz, (0.0f).xxxx.x).xyzw)).xyzw;
                        precise float4 fxo_shader_fxo_precise_18094 = mad(asfloat(r2.xyzx), asfloat(r4.wwww), asfloat(r4.xyzx));
                        r2.xyz = asuint((fxo_shader_fxo_precise_18094)).xyz;
                        precise float4 fxo_shader_fxo_precise_18248 = asfloat(r2.wwww) * asfloat(r4.wwww);
                        r2.w = asuint((fxo_shader_fxo_precise_18248)).w;
                    }
                }
            }
        }
        else {
            if (fxo_selection1 == true) {
                if (fxo_selection0 == true) {
                    r3.w = asuint((asfloat(((0.001f).xxxx < abs(asfloat(r2.yyyy))) ? 0xffffffffu : 0u))).w;
                    r2.y = asuint((asuint(asfloat(r3.wwww)) != 0u ? asfloat(r2.yyyy) : (0.001f).xxxx)).y;
                    precise float4 fxo_shader_fxo_precise_10030 = asfloat(r2.yyyy) * float4(g_fogParams.m_densityHeightFalloffDistance.x, g_fogParams.m_densityHeightFalloffDistance.y, g_fogParams.m_densityHeightFalloffDistance.z, g_fogParams.m_densityHeightFalloffDistance.w).yyyy;
                    r2.y = asuint((fxo_shader_fxo_precise_10030)).y;
                    r3.w = asuint((exp2((-asfloat(r2.yyyy))))).w;
                    precise float4 fxo_shader_fxo_precise_10379 = (-asfloat(r3.wwww)) + (1.0f).xxxx;
                    r3.w = asuint((fxo_shader_fxo_precise_10379)).w;
                    precise float4 fxo_shader_fxo_precise_10497 = asfloat(r3.wwww) * float4(g_fogParamsView.x, g_fogParamsView.y, g_fogParamsView.z, g_fogParamsView.w).xxxx;
                    r3.w = asuint((fxo_shader_fxo_precise_10497)).w;
                    precise float4 fxo_shader_fxo_precise_10688 = asfloat(r3.wwww) / asfloat(r2.yyyy);
                    r2.y = asuint((fxo_shader_fxo_precise_10688)).y;
                    precise float4 fxo_shader_fxo_precise_10808 = mad(asfloat(r0.zzzz), asfloat(r1.zzzz), (-float4(g_fogParams.m_densityHeightFalloffDistance.x, g_fogParams.m_densityHeightFalloffDistance.y, g_fogParams.m_densityHeightFalloffDistance.z, g_fogParams.m_densityHeightFalloffDistance.w).zzzz));
                    r3.w = asuint((fxo_shader_fxo_precise_10808)).w;
                    r3.w = asuint((max(asfloat(r3.wwww), (0.0f).xxxx))).w;
                    precise float4 fxo_shader_fxo_precise_11191 = asfloat(r2.yyyy) * asfloat(r3.wwww);
                    r3.w = asuint((fxo_shader_fxo_precise_11191)).w;
                    r2.x = asuint((saturate(dot(asfloat(r2.xzwx).xyz, (-float4(g_sunLight.m_dir.x, g_sunLight.m_dir.y, g_sunLight.m_dir.z, 0.0f).xyzx).xyz).xxxx))).x;
                    r2.x = asuint((log2(asfloat(r2.xxxx)))).x;
                    precise float4 fxo_shader_fxo_precise_11509 = asfloat(r0.yyyy) * asfloat(r2.xxxx);
                    r0.y = asuint((fxo_shader_fxo_precise_11509)).y;
                    r0.y = asuint((exp2(asfloat(r0.yyyy)))).y;
                    precise float4 fxo_shader_fxo_precise_11676 = asfloat(r0.yyyy) * float4(g_fogParams.m_scatterColorSunExp.x, g_fogParams.m_scatterColorSunExp.y, g_fogParams.m_scatterColorSunExp.z, g_fogParams.m_scatterColorSunExp.w).xxyz;
                    r2.xzw = asuint((fxo_shader_fxo_precise_11676)).xzw;
                    precise float4 fxo_shader_fxo_precise_11939 = mad(asfloat(r0.zzzz), asfloat(r1.zzzz), (-float4(g_fogParams.m_scatterStartEnabled.x, g_fogParams.m_scatterStartEnabled.y, g_fogParams.m_scatterStartEnabled.z, g_fogParams.m_scatterStartEnabled.w).xxxx));
                    r0.y = asuint((fxo_shader_fxo_precise_11939)).y;
                    r0.y = asuint((max(asfloat(r0.yyyy), (0.0f).xxxx))).y;
                    precise float4 fxo_shader_fxo_precise_12286 = asfloat(r0.yyyy) * asfloat(r2.yyyy);
                    r0.y = asuint((fxo_shader_fxo_precise_12286)).y;
                    r0.y = asuint((exp2((-asfloat(r0.yyyy))))).y;
                    r0.y = asuint((min(asfloat(r0.yyyy), (1.0f).xxxx))).y;
                    precise float4 fxo_shader_fxo_precise_12515 = (-asfloat(r0.yyyy)) + (1.0f).xxxx;
                    r0.y = asuint((fxo_shader_fxo_precise_12515)).y;
                    precise float4 fxo_shader_fxo_precise_12633 = (-asfloat(r0.yyyy)) + (1.0f).xxxx;
                    r1.z = asuint((fxo_shader_fxo_precise_12633)).z;
                    precise float4 fxo_shader_fxo_precise_12751 = mad(asfloat(r0.xxxx), asfloat(r1.zzzz), asfloat(r0.yyyy));
                    r0.y = asuint((fxo_shader_fxo_precise_12751)).y;
                    precise float4 fxo_shader_fxo_precise_12893 = asfloat(r0.yyyy) * asfloat(r2.xzwx);
                    r2.xyz = asuint((fxo_shader_fxo_precise_12893)).xyz;
                    r0.y = asuint((exp2((-asfloat(r3.wwww))))).y;
                    r0.y = asuint((min(asfloat(r0.yyyy), (1.0f).xxxx))).y;
                    precise float4 fxo_shader_fxo_precise_13126 = (-asfloat(r0.yyyy)) + (1.0f).xxxx;
                    r0.y = asuint((fxo_shader_fxo_precise_13126)).y;
                    precise float4 fxo_shader_fxo_precise_13244 = (-asfloat(r0.yyyy)) + (1.0f).xxxx;
                    r1.z = asuint((fxo_shader_fxo_precise_13244)).z;
                    precise float4 fxo_shader_fxo_precise_13362 = mad(asfloat(r0.xxxx), asfloat(r1.zzzz), asfloat(r0.yyyy));
                    r0.x = asuint((fxo_shader_fxo_precise_13362)).x;
                    precise float4 fxo_shader_fxo_precise_13504 = mad(float4(g_fogParams.m_colorEdgeFog.x, g_fogParams.m_colorEdgeFog.y, g_fogParams.m_colorEdgeFog.z, g_fogParams.m_colorEdgeFog.w).xyzx, asfloat(r0.xxxx), asfloat(r2.xyzx));
                    r2.xyz = asuint((fxo_shader_fxo_precise_13504)).xyz;
                    precise float4 fxo_shader_fxo_precise_13765 = asfloat(r2.xyzx) * float4(g_fogParams.m_scatterStartEnabled.x, g_fogParams.m_scatterStartEnabled.y, g_fogParams.m_scatterStartEnabled.z, g_fogParams.m_scatterStartEnabled.w).yyyy;
                    r2.xyz = asuint((fxo_shader_fxo_precise_13765)).xyz;
                    precise float4 fxo_shader_fxo_precise_14032 = mad((-asfloat(r0.xxxx)), float4(g_fogParams.m_scatterStartEnabled.x, g_fogParams.m_scatterStartEnabled.y, g_fogParams.m_scatterStartEnabled.z, g_fogParams.m_scatterStartEnabled.w).yyyy, (1.0f).xxxx);
                    r2.w = asuint((fxo_shader_fxo_precise_14032)).w;
                    if (asuint((float4(g_volumetricFogParams.fogStart, g_volumetricFogParams.fogDistance, asfloat(g_volumetricFogParams.fogTextureDepth), asfloat(g_volumetricFogParams.fogEnabled)).wwww).x) != 0u) {
                        r0.x = asuint((sqrt(asfloat(r0.zzzz)))).x;
                        precise float4 fxo_shader_fxo_precise_14565 = asfloat(r0.xxxx) / float4(g_volumetricFogParams.fogStart, g_volumetricFogParams.fogDistance, asfloat(g_volumetricFogParams.fogTextureDepth), asfloat(g_volumetricFogParams.fogEnabled)).yyyy;
                        r0.x = asuint((fxo_shader_fxo_precise_14565)).x;
                        precise float4 fxo_shader_fxo_precise_14846 = asfloat(r3.yyyy) * float4(g_jitteredViewProjMat[1][0], g_jitteredViewProjMat[1][1], g_jitteredViewProjMat[1][2], g_jitteredViewProjMat[1][3]).xywx;
                        r4.xyz = asuint((fxo_shader_fxo_precise_14846)).xyz;
                        precise float4 fxo_shader_fxo_precise_15089 = mad(asfloat(r3.xxxx), float4(g_jitteredViewProjMat[0][0], g_jitteredViewProjMat[0][1], g_jitteredViewProjMat[0][2], g_jitteredViewProjMat[0][3]).xywx, asfloat(r4.xyzx));
                        r4.xyz = asuint((fxo_shader_fxo_precise_15089)).xyz;
                        precise float4 fxo_shader_fxo_precise_15354 = mad(asfloat(r3.zzzz), float4(g_jitteredViewProjMat[2][0], g_jitteredViewProjMat[2][1], g_jitteredViewProjMat[2][2], g_jitteredViewProjMat[2][3]).xywx, asfloat(r4.xyzx));
                        r4.xyz = asuint((fxo_shader_fxo_precise_15354)).xyz;
                        precise float4 fxo_shader_fxo_precise_15619 = asfloat(r4.xyzx) + float4(g_jitteredViewProjMat[3][0], g_jitteredViewProjMat[3][1], g_jitteredViewProjMat[3][2], g_jitteredViewProjMat[3][3]).xywx;
                        r4.xyz = asuint((fxo_shader_fxo_precise_15619)).xyz;
                        precise float4 fxo_shader_fxo_precise_15862 = asfloat(r4.xxyx) / asfloat(r4.zzzz);
                        r0.yz = asuint((fxo_shader_fxo_precise_15862)).yz;
                        precise float4 fxo_shader_fxo_precise_15992 = saturate(mad(asfloat(r0.yzyy), float4(0.5f, -0.5f, 0.0f, 0.0f), float4(0.5f, 0.5f, 0.0f, 0.0f)));
                        r4.xy = asuint((fxo_shader_fxo_precise_15992)).xy;
                        r0.y = asuint((float4(asuint(float4(g_volumetricFogParams.fogStart, g_volumetricFogParams.fogDistance, asfloat(g_volumetricFogParams.fogTextureDepth), asfloat(g_volumetricFogParams.fogEnabled)).zzzz)))).y;
                        precise float4 fxo_shader_fxo_precise_16396 = asfloat(r0.yyyy) * asfloat(r0.xxxx);
                        r0.x = asuint((fxo_shader_fxo_precise_16396)).x;
                        precise float4 fxo_shader_fxo_precise_16524 = asfloat(r0.xxxx) / float4(g_volumetricFogParams.curveCConst, g_volumetricFogParams.curvePConst, 0.0f, 0.0f).xxxx;
                        r0.x = asuint((fxo_shader_fxo_precise_16524)).x;
                        precise float4 fxo_shader_fxo_precise_16729 = asfloat(r0.xxxx) + (1.0f).xxxx;
                        r0.x = asuint((fxo_shader_fxo_precise_16729)).x;
                        r0.x = asuint((log2(asfloat(r0.xxxx)))).x;
                        precise float4 fxo_shader_fxo_precise_16903 = asfloat(r0.xxxx) * float4(g_volumetricFogParams.curveCConst, g_volumetricFogParams.curvePConst, 0.0f, 0.0f).yyyy;
                        r0.x = asuint((fxo_shader_fxo_precise_16903)).x;
                        precise float4 fxo_shader_fxo_precise_17108 = asfloat(r0.xxxx) * (1.0000002f).xxxx;
                        r0.x = asuint((fxo_shader_fxo_precise_17108)).x;
                        precise float4 fxo_shader_fxo_precise_17231 = saturate(asfloat(r0.xxxx) / asfloat(r0.yyyy));
                        r4.z = asuint((fxo_shader_fxo_precise_17231)).z;
                        r4.xyzw = asuint((g_volumetricFogTexture.SampleLevel(SS_FILTER_LINEAR_ADDRESS_CLAMP_shared, asfloat(r4.xyzx).xyz, (0.0f).xxxx.x).xyzw)).xyzw;
                        precise float4 fxo_shader_fxo_precise_17519 = mad(asfloat(r2.xyzx), asfloat(r4.wwww), asfloat(r4.xyzx));
                        r2.xyz = asuint((fxo_shader_fxo_precise_17519)).xyz;
                        precise float4 fxo_shader_fxo_precise_17673 = asfloat(r2.wwww) * asfloat(r4.wwww);
                        r2.w = asuint((fxo_shader_fxo_precise_17673)).w;
                    }
                }
                else {
                    r2.x = asuint((saturate(dot(asfloat(r2.xzwx).xyz, (-float4(g_sunLight.m_dir.x, g_sunLight.m_dir.y, g_sunLight.m_dir.z, 0.0f).xyzx).xyz).xxxx))).x;
                    r2.x = asuint((log2(asfloat(r2.xxxx)))).x;
                    precise float4 fxo_shader_fxo_precise_10032 = asfloat(r0.yyyy) * asfloat(r2.xxxx);
                    r0.y = asuint((fxo_shader_fxo_precise_10032)).y;
                    r0.y = asuint((exp2(asfloat(r0.yyyy)))).y;
                    precise float4 fxo_shader_fxo_precise_10199 = asfloat(r0.yyyy) * float4(g_fogParams.m_scatterColorSunExp.x, g_fogParams.m_scatterColorSunExp.y, g_fogParams.m_scatterColorSunExp.z, g_fogParams.m_scatterColorSunExp.w).xxyz;
                    r2.xzw = asuint((fxo_shader_fxo_precise_10199)).xzw;
                    precise float4 fxo_shader_fxo_precise_10462 = mad(asfloat(r0.zzzz), asfloat(r1.zzzz), (-float4(g_fogParams.m_scatterStartEnabled.x, g_fogParams.m_scatterStartEnabled.y, g_fogParams.m_scatterStartEnabled.z, g_fogParams.m_scatterStartEnabled.w).xxxx));
                    r0.y = asuint((fxo_shader_fxo_precise_10462)).y;
                    r0.y = asuint((max(asfloat(r0.yyyy), (0.0f).xxxx))).y;
                    precise float4 fxo_shader_fxo_precise_10809 = asfloat(r0.yyyy) * asfloat(r2.yyyy);
                    r0.y = asuint((fxo_shader_fxo_precise_10809)).y;
                    r0.y = asuint((exp2((-asfloat(r0.yyyy))))).y;
                    r0.y = asuint((min(asfloat(r0.yyyy), (1.0f).xxxx))).y;
                    precise float4 fxo_shader_fxo_precise_11038 = (-asfloat(r0.yyyy)) + (1.0f).xxxx;
                    r0.y = asuint((fxo_shader_fxo_precise_11038)).y;
                    precise float4 fxo_shader_fxo_precise_11156 = (-asfloat(r0.yyyy)) + (1.0f).xxxx;
                    r1.z = asuint((fxo_shader_fxo_precise_11156)).z;
                    precise float4 fxo_shader_fxo_precise_11274 = mad(asfloat(r0.xxxx), asfloat(r1.zzzz), asfloat(r0.yyyy));
                    r0.y = asuint((fxo_shader_fxo_precise_11274)).y;
                    precise float4 fxo_shader_fxo_precise_11416 = asfloat(r0.yyyy) * asfloat(r2.xzwx);
                    r2.xyz = asuint((fxo_shader_fxo_precise_11416)).xyz;
                    r0.y = asuint((exp2((-asfloat(r3.wwww))))).y;
                    r0.y = asuint((min(asfloat(r0.yyyy), (1.0f).xxxx))).y;
                    precise float4 fxo_shader_fxo_precise_11649 = (-asfloat(r0.yyyy)) + (1.0f).xxxx;
                    r0.y = asuint((fxo_shader_fxo_precise_11649)).y;
                    precise float4 fxo_shader_fxo_precise_11767 = (-asfloat(r0.yyyy)) + (1.0f).xxxx;
                    r1.z = asuint((fxo_shader_fxo_precise_11767)).z;
                    precise float4 fxo_shader_fxo_precise_11885 = mad(asfloat(r0.xxxx), asfloat(r1.zzzz), asfloat(r0.yyyy));
                    r0.x = asuint((fxo_shader_fxo_precise_11885)).x;
                    precise float4 fxo_shader_fxo_precise_12027 = mad(float4(g_fogParams.m_colorEdgeFog.x, g_fogParams.m_colorEdgeFog.y, g_fogParams.m_colorEdgeFog.z, g_fogParams.m_colorEdgeFog.w).xyzx, asfloat(r0.xxxx), asfloat(r2.xyzx));
                    r2.xyz = asuint((fxo_shader_fxo_precise_12027)).xyz;
                    precise float4 fxo_shader_fxo_precise_12288 = asfloat(r2.xyzx) * float4(g_fogParams.m_scatterStartEnabled.x, g_fogParams.m_scatterStartEnabled.y, g_fogParams.m_scatterStartEnabled.z, g_fogParams.m_scatterStartEnabled.w).yyyy;
                    r2.xyz = asuint((fxo_shader_fxo_precise_12288)).xyz;
                    precise float4 fxo_shader_fxo_precise_12555 = mad((-asfloat(r0.xxxx)), float4(g_fogParams.m_scatterStartEnabled.x, g_fogParams.m_scatterStartEnabled.y, g_fogParams.m_scatterStartEnabled.z, g_fogParams.m_scatterStartEnabled.w).yyyy, (1.0f).xxxx);
                    r2.w = asuint((fxo_shader_fxo_precise_12555)).w;
                    if (asuint((float4(g_volumetricFogParams.fogStart, g_volumetricFogParams.fogDistance, asfloat(g_volumetricFogParams.fogTextureDepth), asfloat(g_volumetricFogParams.fogEnabled)).wwww).x) != 0u) {
                        r0.x = asuint((sqrt(asfloat(r0.zzzz)))).x;
                        precise float4 fxo_shader_fxo_precise_13088 = asfloat(r0.xxxx) / float4(g_volumetricFogParams.fogStart, g_volumetricFogParams.fogDistance, asfloat(g_volumetricFogParams.fogTextureDepth), asfloat(g_volumetricFogParams.fogEnabled)).yyyy;
                        r0.x = asuint((fxo_shader_fxo_precise_13088)).x;
                        precise float4 fxo_shader_fxo_precise_13369 = asfloat(r3.yyyy) * float4(g_jitteredViewProjMat[1][0], g_jitteredViewProjMat[1][1], g_jitteredViewProjMat[1][2], g_jitteredViewProjMat[1][3]).xywx;
                        r4.xyz = asuint((fxo_shader_fxo_precise_13369)).xyz;
                        precise float4 fxo_shader_fxo_precise_13612 = mad(asfloat(r3.xxxx), float4(g_jitteredViewProjMat[0][0], g_jitteredViewProjMat[0][1], g_jitteredViewProjMat[0][2], g_jitteredViewProjMat[0][3]).xywx, asfloat(r4.xyzx));
                        r4.xyz = asuint((fxo_shader_fxo_precise_13612)).xyz;
                        precise float4 fxo_shader_fxo_precise_13877 = mad(asfloat(r3.zzzz), float4(g_jitteredViewProjMat[2][0], g_jitteredViewProjMat[2][1], g_jitteredViewProjMat[2][2], g_jitteredViewProjMat[2][3]).xywx, asfloat(r4.xyzx));
                        r4.xyz = asuint((fxo_shader_fxo_precise_13877)).xyz;
                        precise float4 fxo_shader_fxo_precise_14142 = asfloat(r4.xyzx) + float4(g_jitteredViewProjMat[3][0], g_jitteredViewProjMat[3][1], g_jitteredViewProjMat[3][2], g_jitteredViewProjMat[3][3]).xywx;
                        r4.xyz = asuint((fxo_shader_fxo_precise_14142)).xyz;
                        precise float4 fxo_shader_fxo_precise_14385 = asfloat(r4.xxyx) / asfloat(r4.zzzz);
                        r0.yz = asuint((fxo_shader_fxo_precise_14385)).yz;
                        precise float4 fxo_shader_fxo_precise_14515 = saturate(mad(asfloat(r0.yzyy), float4(0.5f, -0.5f, 0.0f, 0.0f), float4(0.5f, 0.5f, 0.0f, 0.0f)));
                        r4.xy = asuint((fxo_shader_fxo_precise_14515)).xy;
                        r0.y = asuint((float4(asuint(float4(g_volumetricFogParams.fogStart, g_volumetricFogParams.fogDistance, asfloat(g_volumetricFogParams.fogTextureDepth), asfloat(g_volumetricFogParams.fogEnabled)).zzzz)))).y;
                        precise float4 fxo_shader_fxo_precise_14919 = asfloat(r0.yyyy) * asfloat(r0.xxxx);
                        r0.x = asuint((fxo_shader_fxo_precise_14919)).x;
                        precise float4 fxo_shader_fxo_precise_15047 = asfloat(r0.xxxx) / float4(g_volumetricFogParams.curveCConst, g_volumetricFogParams.curvePConst, 0.0f, 0.0f).xxxx;
                        r0.x = asuint((fxo_shader_fxo_precise_15047)).x;
                        precise float4 fxo_shader_fxo_precise_15252 = asfloat(r0.xxxx) + (1.0f).xxxx;
                        r0.x = asuint((fxo_shader_fxo_precise_15252)).x;
                        r0.x = asuint((log2(asfloat(r0.xxxx)))).x;
                        precise float4 fxo_shader_fxo_precise_15426 = asfloat(r0.xxxx) * float4(g_volumetricFogParams.curveCConst, g_volumetricFogParams.curvePConst, 0.0f, 0.0f).yyyy;
                        r0.x = asuint((fxo_shader_fxo_precise_15426)).x;
                        precise float4 fxo_shader_fxo_precise_15631 = asfloat(r0.xxxx) * (1.0000002f).xxxx;
                        r0.x = asuint((fxo_shader_fxo_precise_15631)).x;
                        precise float4 fxo_shader_fxo_precise_15754 = saturate(asfloat(r0.xxxx) / asfloat(r0.yyyy));
                        r4.z = asuint((fxo_shader_fxo_precise_15754)).z;
                        r4.xyzw = asuint((g_volumetricFogTexture.SampleLevel(SS_FILTER_LINEAR_ADDRESS_CLAMP_shared, asfloat(r4.xyzx).xyz, (0.0f).xxxx.x).xyzw)).xyzw;
                        precise float4 fxo_shader_fxo_precise_16042 = mad(asfloat(r2.xyzx), asfloat(r4.wwww), asfloat(r4.xyzx));
                        r2.xyz = asuint((fxo_shader_fxo_precise_16042)).xyz;
                        precise float4 fxo_shader_fxo_precise_16196 = asfloat(r2.wwww) * asfloat(r4.wwww);
                        r2.w = asuint((fxo_shader_fxo_precise_16196)).w;
                    }
                }
            }
            else {
                if (fxo_selection0 == true) {
                    precise float4 fxo_shader_fxo_precise_11865 = mad(asfloat(r0.xxxx), asfloat(r1.zzzz), asfloat(r0.yyyy));
                    r0.x = asuint((fxo_shader_fxo_precise_11865)).x;
                    precise float4 fxo_shader_fxo_precise_12007 = mad(float4(g_fogParams.m_colorEdgeFog.x, g_fogParams.m_colorEdgeFog.y, g_fogParams.m_colorEdgeFog.z, g_fogParams.m_colorEdgeFog.w).xyzx, asfloat(r0.xxxx), asfloat(r2.xyzx));
                    r2.xyz = asuint((fxo_shader_fxo_precise_12007)).xyz;
                    precise float4 fxo_shader_fxo_precise_12268 = asfloat(r2.xyzx) * float4(g_fogParams.m_scatterStartEnabled.x, g_fogParams.m_scatterStartEnabled.y, g_fogParams.m_scatterStartEnabled.z, g_fogParams.m_scatterStartEnabled.w).yyyy;
                    r2.xyz = asuint((fxo_shader_fxo_precise_12268)).xyz;
                    precise float4 fxo_shader_fxo_precise_12535 = mad((-asfloat(r0.xxxx)), float4(g_fogParams.m_scatterStartEnabled.x, g_fogParams.m_scatterStartEnabled.y, g_fogParams.m_scatterStartEnabled.z, g_fogParams.m_scatterStartEnabled.w).yyyy, (1.0f).xxxx);
                    r2.w = asuint((fxo_shader_fxo_precise_12535)).w;
                }
                else {
                    r3.w = asuint((asfloat(((0.001f).xxxx < abs(asfloat(r2.yyyy))) ? 0xffffffffu : 0u))).w;
                    r2.y = asuint((asuint(asfloat(r3.wwww)) != 0u ? asfloat(r2.yyyy) : (0.001f).xxxx)).y;
                    precise float4 fxo_shader_fxo_precise_6102 = asfloat(r2.yyyy) * float4(g_fogParams.m_densityHeightFalloffDistance.x, g_fogParams.m_densityHeightFalloffDistance.y, g_fogParams.m_densityHeightFalloffDistance.z, g_fogParams.m_densityHeightFalloffDistance.w).yyyy;
                    r2.y = asuint((fxo_shader_fxo_precise_6102)).y;
                    r3.w = asuint((exp2((-asfloat(r2.yyyy))))).w;
                    precise float4 fxo_shader_fxo_precise_6449 = (-asfloat(r3.wwww)) + (1.0f).xxxx;
                    r3.w = asuint((fxo_shader_fxo_precise_6449)).w;
                    precise float4 fxo_shader_fxo_precise_6565 = asfloat(r3.wwww) * float4(g_fogParamsView.x, g_fogParamsView.y, g_fogParamsView.z, g_fogParamsView.w).xxxx;
                    r3.w = asuint((fxo_shader_fxo_precise_6565)).w;
                    precise float4 fxo_shader_fxo_precise_6754 = asfloat(r3.wwww) / asfloat(r2.yyyy);
                    r2.y = asuint((fxo_shader_fxo_precise_6754)).y;
                    precise float4 fxo_shader_fxo_precise_6872 = mad(asfloat(r1.yyyy), asfloat(r1.zzzz), (-float4(g_fogParams.m_densityHeightFalloffDistance.x, g_fogParams.m_densityHeightFalloffDistance.y, g_fogParams.m_densityHeightFalloffDistance.z, g_fogParams.m_densityHeightFalloffDistance.w).zzzz));
                    r3.w = asuint((fxo_shader_fxo_precise_6872)).w;
                    r3.w = asuint((max(asfloat(r3.wwww), (0.0f).xxxx))).w;
                    precise float4 fxo_shader_fxo_precise_7253 = asfloat(r2.yyyy) * asfloat(r3.wwww);
                    r3.w = asuint((fxo_shader_fxo_precise_7253)).w;
                    r2.x = asuint((saturate(dot(asfloat(r2.xzwx).xyz, (-float4(g_sunLight.m_dir.x, g_sunLight.m_dir.y, g_sunLight.m_dir.z, 0.0f).xyzx).xyz).xxxx))).x;
                    r2.x = asuint((log2(asfloat(r2.xxxx)))).x;
                    precise float4 fxo_shader_fxo_precise_7569 = asfloat(r1.xxxx) * asfloat(r2.xxxx);
                    r1.x = asuint((fxo_shader_fxo_precise_7569)).x;
                    r1.x = asuint((exp2(asfloat(r1.xxxx)))).x;
                    precise float4 fxo_shader_fxo_precise_7734 = asfloat(r1.xxxx) * float4(g_fogParams.m_scatterColorSunExp.x, g_fogParams.m_scatterColorSunExp.y, g_fogParams.m_scatterColorSunExp.z, g_fogParams.m_scatterColorSunExp.w).xxyz;
                    r2.xzw = asuint((fxo_shader_fxo_precise_7734)).xzw;
                    precise float4 fxo_shader_fxo_precise_7995 = mad(asfloat(r1.yyyy), asfloat(r1.zzzz), (-float4(g_fogParams.m_scatterStartEnabled.x, g_fogParams.m_scatterStartEnabled.y, g_fogParams.m_scatterStartEnabled.z, g_fogParams.m_scatterStartEnabled.w).xxxx));
                    r1.x = asuint((fxo_shader_fxo_precise_7995)).x;
                    r1.x = asuint((max(asfloat(r1.xxxx), (0.0f).xxxx))).x;
                    precise float4 fxo_shader_fxo_precise_8340 = asfloat(r1.xxxx) * asfloat(r2.yyyy);
                    r1.x = asuint((fxo_shader_fxo_precise_8340)).x;
                    r1.x = asuint((exp2((-asfloat(r1.xxxx))))).x;
                    r1.x = asuint((min(asfloat(r1.xxxx), (1.0f).xxxx))).x;
                    precise float4 fxo_shader_fxo_precise_8567 = (-asfloat(r1.xxxx)) + (1.0f).xxxx;
                    r1.x = asuint((fxo_shader_fxo_precise_8567)).x;
                    precise float4 fxo_shader_fxo_precise_8683 = (-asfloat(r1.xxxx)) + (1.0f).xxxx;
                    r1.z = asuint((fxo_shader_fxo_precise_8683)).z;
                    precise float4 fxo_shader_fxo_precise_8799 = mad(asfloat(r0.zzzz), asfloat(r1.zzzz), asfloat(r1.xxxx));
                    r1.x = asuint((fxo_shader_fxo_precise_8799)).x;
                    precise float4 fxo_shader_fxo_precise_8939 = asfloat(r1.xxxx) * asfloat(r2.xzwx);
                    r2.xyz = asuint((fxo_shader_fxo_precise_8939)).xyz;
                    r1.x = asuint((exp2((-asfloat(r3.wwww))))).x;
                    r1.x = asuint((min(asfloat(r1.xxxx), (1.0f).xxxx))).x;
                    precise float4 fxo_shader_fxo_precise_9170 = (-asfloat(r1.xxxx)) + (1.0f).xxxx;
                    r1.x = asuint((fxo_shader_fxo_precise_9170)).x;
                    precise float4 fxo_shader_fxo_precise_9286 = (-asfloat(r1.xxxx)) + (1.0f).xxxx;
                    r1.z = asuint((fxo_shader_fxo_precise_9286)).z;
                    precise float4 fxo_shader_fxo_precise_9402 = mad(asfloat(r0.zzzz), asfloat(r1.zzzz), asfloat(r1.xxxx));
                    r0.z = asuint((fxo_shader_fxo_precise_9402)).z;
                    precise float4 fxo_shader_fxo_precise_9542 = mad(float4(g_fogParams.m_colorEdgeFog.x, g_fogParams.m_colorEdgeFog.y, g_fogParams.m_colorEdgeFog.z, g_fogParams.m_colorEdgeFog.w).xyzx, asfloat(r0.zzzz), asfloat(r2.xyzx));
                    r2.xyz = asuint((fxo_shader_fxo_precise_9542)).xyz;
                    precise float4 fxo_shader_fxo_precise_9801 = asfloat(r2.xyzx) * float4(g_fogParams.m_scatterStartEnabled.x, g_fogParams.m_scatterStartEnabled.y, g_fogParams.m_scatterStartEnabled.z, g_fogParams.m_scatterStartEnabled.w).yyyy;
                    r2.xyz = asuint((fxo_shader_fxo_precise_9801)).xyz;
                    precise float4 fxo_shader_fxo_precise_10066 = mad((-asfloat(r0.zzzz)), float4(g_fogParams.m_scatterStartEnabled.x, g_fogParams.m_scatterStartEnabled.y, g_fogParams.m_scatterStartEnabled.z, g_fogParams.m_scatterStartEnabled.w).yyyy, (1.0f).xxxx);
                    r2.w = asuint((fxo_shader_fxo_precise_10066)).w;
                    if (asuint((float4(g_volumetricFogParams.fogStart, g_volumetricFogParams.fogDistance, asfloat(g_volumetricFogParams.fogTextureDepth), asfloat(g_volumetricFogParams.fogEnabled)).wwww).x) != 0u) {
                        r0.z = asuint((sqrt(asfloat(r1.yyyy)))).z;
                        precise float4 fxo_shader_fxo_precise_10599 = asfloat(r0.zzzz) / float4(g_volumetricFogParams.fogStart, g_volumetricFogParams.fogDistance, asfloat(g_volumetricFogParams.fogTextureDepth), asfloat(g_volumetricFogParams.fogEnabled)).yyyy;
                        r0.z = asuint((fxo_shader_fxo_precise_10599)).z;
                        precise float4 fxo_shader_fxo_precise_10880 = asfloat(r3.yyyy) * float4(g_jitteredViewProjMat[1][0], g_jitteredViewProjMat[1][1], g_jitteredViewProjMat[1][2], g_jitteredViewProjMat[1][3]).xywx;
                        r1.xyz = asuint((fxo_shader_fxo_precise_10880)).xyz;
                        precise float4 fxo_shader_fxo_precise_11123 = mad(asfloat(r3.xxxx), float4(g_jitteredViewProjMat[0][0], g_jitteredViewProjMat[0][1], g_jitteredViewProjMat[0][2], g_jitteredViewProjMat[0][3]).xywx, asfloat(r1.xyzx));
                        r1.xyz = asuint((fxo_shader_fxo_precise_11123)).xyz;
                        precise float4 fxo_shader_fxo_precise_11388 = mad(asfloat(r3.zzzz), float4(g_jitteredViewProjMat[2][0], g_jitteredViewProjMat[2][1], g_jitteredViewProjMat[2][2], g_jitteredViewProjMat[2][3]).xywx, asfloat(r1.xyzx));
                        r1.xyz = asuint((fxo_shader_fxo_precise_11388)).xyz;
                        precise float4 fxo_shader_fxo_precise_11653 = asfloat(r1.xyzx) + float4(g_jitteredViewProjMat[3][0], g_jitteredViewProjMat[3][1], g_jitteredViewProjMat[3][2], g_jitteredViewProjMat[3][3]).xywx;
                        r1.xyz = asuint((fxo_shader_fxo_precise_11653)).xyz;
                        precise float4 fxo_shader_fxo_precise_11896 = asfloat(r1.xyxx) / asfloat(r1.zzzz);
                        r1.xy = asuint((fxo_shader_fxo_precise_11896)).xy;
                        precise float4 fxo_shader_fxo_precise_12026 = saturate(mad(asfloat(r1.xyxx), float4(0.5f, -0.5f, 0.0f, 0.0f), float4(0.5f, 0.5f, 0.0f, 0.0f)));
                        r1.xy = asuint((fxo_shader_fxo_precise_12026)).xy;
                        r3.w = asuint((float4(asuint(float4(g_volumetricFogParams.fogStart, g_volumetricFogParams.fogDistance, asfloat(g_volumetricFogParams.fogTextureDepth), asfloat(g_volumetricFogParams.fogEnabled)).zzzz)))).w;
                        precise float4 fxo_shader_fxo_precise_12430 = asfloat(r0.zzzz) * asfloat(r3.wwww);
                        r0.z = asuint((fxo_shader_fxo_precise_12430)).z;
                        precise float4 fxo_shader_fxo_precise_12558 = asfloat(r0.zzzz) / float4(g_volumetricFogParams.curveCConst, g_volumetricFogParams.curvePConst, 0.0f, 0.0f).xxxx;
                        r0.z = asuint((fxo_shader_fxo_precise_12558)).z;
                        precise float4 fxo_shader_fxo_precise_12763 = asfloat(r0.zzzz) + (1.0f).xxxx;
                        r0.z = asuint((fxo_shader_fxo_precise_12763)).z;
                        r0.z = asuint((log2(asfloat(r0.zzzz)))).z;
                        precise float4 fxo_shader_fxo_precise_12937 = asfloat(r0.zzzz) * float4(g_volumetricFogParams.curveCConst, g_volumetricFogParams.curvePConst, 0.0f, 0.0f).yyyy;
                        r0.z = asuint((fxo_shader_fxo_precise_12937)).z;
                        precise float4 fxo_shader_fxo_precise_13142 = asfloat(r0.zzzz) * (1.0000002f).xxxx;
                        r0.z = asuint((fxo_shader_fxo_precise_13142)).z;
                        precise float4 fxo_shader_fxo_precise_13265 = saturate(asfloat(r0.zzzz) / asfloat(r3.wwww));
                        r1.z = asuint((fxo_shader_fxo_precise_13265)).z;
                        r4.xyzw = asuint((g_volumetricFogTexture.SampleLevel(SS_FILTER_LINEAR_ADDRESS_CLAMP_shared, asfloat(r1.xyzx).xyz, (0.0f).xxxx.x).xyzw)).xyzw;
                        precise float4 fxo_shader_fxo_precise_13553 = mad(asfloat(r2.xyzx), asfloat(r4.wwww), asfloat(r4.xyzx));
                        r2.xyz = asuint((fxo_shader_fxo_precise_13553)).xyz;
                        precise float4 fxo_shader_fxo_precise_13707 = asfloat(r2.wwww) * asfloat(r4.wwww);
                        r2.w = asuint((fxo_shader_fxo_precise_13707)).w;
                    }
                }
            }
        }
    }
    if (fxo_selection3 == true) {
        if (fxo_selection2 == true) {
            if (fxo_selection1 == true) {
                if (fxo_selection0 == true) {
                    if (asuint((float4(g_volumetricFogParams.fogStart, g_volumetricFogParams.fogDistance, asfloat(g_volumetricFogParams.fogTextureDepth), asfloat(g_volumetricFogParams.fogEnabled)).wwww).x) != 0u) {
                        r0.x = asuint((sqrt(asfloat(r0.zzzz)))).x;
                        precise float4 fxo_shader_fxo_precise_19212 = asfloat(r0.xxxx) / float4(g_volumetricFogParams.fogStart, g_volumetricFogParams.fogDistance, asfloat(g_volumetricFogParams.fogTextureDepth), asfloat(g_volumetricFogParams.fogEnabled)).yyyy;
                        r0.x = asuint((fxo_shader_fxo_precise_19212)).x;
                        precise float4 fxo_shader_fxo_precise_19493 = asfloat(r3.yyyy) * float4(g_jitteredViewProjMat[1][0], g_jitteredViewProjMat[1][1], g_jitteredViewProjMat[1][2], g_jitteredViewProjMat[1][3]).xywx;
                        r4.xyz = asuint((fxo_shader_fxo_precise_19493)).xyz;
                        precise float4 fxo_shader_fxo_precise_19736 = mad(asfloat(r3.xxxx), float4(g_jitteredViewProjMat[0][0], g_jitteredViewProjMat[0][1], g_jitteredViewProjMat[0][2], g_jitteredViewProjMat[0][3]).xywx, asfloat(r4.xyzx));
                        r4.xyz = asuint((fxo_shader_fxo_precise_19736)).xyz;
                        precise float4 fxo_shader_fxo_precise_20001 = mad(asfloat(r3.zzzz), float4(g_jitteredViewProjMat[2][0], g_jitteredViewProjMat[2][1], g_jitteredViewProjMat[2][2], g_jitteredViewProjMat[2][3]).xywx, asfloat(r4.xyzx));
                        r4.xyz = asuint((fxo_shader_fxo_precise_20001)).xyz;
                        precise float4 fxo_shader_fxo_precise_20266 = asfloat(r4.xyzx) + float4(g_jitteredViewProjMat[3][0], g_jitteredViewProjMat[3][1], g_jitteredViewProjMat[3][2], g_jitteredViewProjMat[3][3]).xywx;
                        r4.xyz = asuint((fxo_shader_fxo_precise_20266)).xyz;
                        precise float4 fxo_shader_fxo_precise_20509 = asfloat(r4.xxyx) / asfloat(r4.zzzz);
                        r0.yz = asuint((fxo_shader_fxo_precise_20509)).yz;
                        precise float4 fxo_shader_fxo_precise_20639 = saturate(mad(asfloat(r0.yzyy), float4(0.5f, -0.5f, 0.0f, 0.0f), float4(0.5f, 0.5f, 0.0f, 0.0f)));
                        r4.xy = asuint((fxo_shader_fxo_precise_20639)).xy;
                        r0.y = asuint((float4(asuint(float4(g_volumetricFogParams.fogStart, g_volumetricFogParams.fogDistance, asfloat(g_volumetricFogParams.fogTextureDepth), asfloat(g_volumetricFogParams.fogEnabled)).zzzz)))).y;
                        precise float4 fxo_shader_fxo_precise_21043 = asfloat(r0.yyyy) * asfloat(r0.xxxx);
                        r0.x = asuint((fxo_shader_fxo_precise_21043)).x;
                        precise float4 fxo_shader_fxo_precise_21171 = asfloat(r0.xxxx) / float4(g_volumetricFogParams.curveCConst, g_volumetricFogParams.curvePConst, 0.0f, 0.0f).xxxx;
                        r0.x = asuint((fxo_shader_fxo_precise_21171)).x;
                        precise float4 fxo_shader_fxo_precise_21376 = asfloat(r0.xxxx) + (1.0f).xxxx;
                        r0.x = asuint((fxo_shader_fxo_precise_21376)).x;
                        r0.x = asuint((log2(asfloat(r0.xxxx)))).x;
                        precise float4 fxo_shader_fxo_precise_21550 = asfloat(r0.xxxx) * float4(g_volumetricFogParams.curveCConst, g_volumetricFogParams.curvePConst, 0.0f, 0.0f).yyyy;
                        r0.x = asuint((fxo_shader_fxo_precise_21550)).x;
                        precise float4 fxo_shader_fxo_precise_21755 = asfloat(r0.xxxx) * (1.0000002f).xxxx;
                        r0.x = asuint((fxo_shader_fxo_precise_21755)).x;
                        precise float4 fxo_shader_fxo_precise_21878 = saturate(asfloat(r0.xxxx) / asfloat(r0.yyyy));
                        r4.z = asuint((fxo_shader_fxo_precise_21878)).z;
                        r4.xyzw = asuint((g_volumetricFogTexture.SampleLevel(SS_FILTER_LINEAR_ADDRESS_CLAMP_shared, asfloat(r4.xyzx).xyz, (0.0f).xxxx.x).xyzw)).xyzw;
                        precise float4 fxo_shader_fxo_precise_22166 = mad(asfloat(r2.xyzx), asfloat(r4.wwww), asfloat(r4.xyzx));
                        r2.xyz = asuint((fxo_shader_fxo_precise_22166)).xyz;
                        precise float4 fxo_shader_fxo_precise_22320 = asfloat(r2.wwww) * asfloat(r4.wwww);
                        r2.w = asuint((fxo_shader_fxo_precise_22320)).w;
                    }
                    r0.x = asuint((asfloat((float4(0.0f, 0.0f, 0.0f, 0.0f) != float4(g_localFogForwardEnable.x, g_localFogForwardEnable.y, g_localFogForwardEnable.z, g_localFogForwardEnable.w).xxxx) ? 0xffffffffu : 0u))).x;
                    precise float4 fxo_shader_fxo_precise_22662 = mad(asfloat(r2.xyzx), float4(g_localFogForwardParams.x, g_localFogForwardParams.y, g_localFogForwardParams.z, g_localFogForwardParams.w).wwww, float4(g_localFogForwardParams.x, g_localFogForwardParams.y, g_localFogForwardParams.z, g_localFogForwardParams.w).xyzx);
                    r4.xyz = asuint((fxo_shader_fxo_precise_22662)).xyz;
                    precise float4 fxo_shader_fxo_precise_23014 = asfloat(r2.wwww) * float4(g_localFogForwardParams.x, g_localFogForwardParams.y, g_localFogForwardParams.z, g_localFogForwardParams.w).wwww;
                    r4.w = asuint((fxo_shader_fxo_precise_23014)).w;
                    o4.xyzw = (asuint(asfloat(r0.xxxx)) != 0u ? asfloat(r4.xyzw) : asfloat(r2.xyzw)).xyzw;
                    o0.xyw = (asfloat(r1.xyxw)).xyw;
                    o3.w = (asfloat(r0.wwww)).w;
                    o5.w = (asfloat(r1.wwww)).w;
                }
                else {
                    if (asuint((float4(g_volumetricFogParams.fogStart, g_volumetricFogParams.fogDistance, asfloat(g_volumetricFogParams.fogTextureDepth), asfloat(g_volumetricFogParams.fogEnabled)).wwww).x) != 0u) {
                        r0.x = asuint((sqrt(asfloat(r0.zzzz)))).x;
                        precise float4 fxo_shader_fxo_precise_17737 = asfloat(r0.xxxx) / float4(g_volumetricFogParams.fogStart, g_volumetricFogParams.fogDistance, asfloat(g_volumetricFogParams.fogTextureDepth), asfloat(g_volumetricFogParams.fogEnabled)).yyyy;
                        r0.x = asuint((fxo_shader_fxo_precise_17737)).x;
                        precise float4 fxo_shader_fxo_precise_18018 = asfloat(r3.yyyy) * float4(g_jitteredViewProjMat[1][0], g_jitteredViewProjMat[1][1], g_jitteredViewProjMat[1][2], g_jitteredViewProjMat[1][3]).xywx;
                        r4.xyz = asuint((fxo_shader_fxo_precise_18018)).xyz;
                        precise float4 fxo_shader_fxo_precise_18261 = mad(asfloat(r3.xxxx), float4(g_jitteredViewProjMat[0][0], g_jitteredViewProjMat[0][1], g_jitteredViewProjMat[0][2], g_jitteredViewProjMat[0][3]).xywx, asfloat(r4.xyzx));
                        r4.xyz = asuint((fxo_shader_fxo_precise_18261)).xyz;
                        precise float4 fxo_shader_fxo_precise_18526 = mad(asfloat(r3.zzzz), float4(g_jitteredViewProjMat[2][0], g_jitteredViewProjMat[2][1], g_jitteredViewProjMat[2][2], g_jitteredViewProjMat[2][3]).xywx, asfloat(r4.xyzx));
                        r4.xyz = asuint((fxo_shader_fxo_precise_18526)).xyz;
                        precise float4 fxo_shader_fxo_precise_18791 = asfloat(r4.xyzx) + float4(g_jitteredViewProjMat[3][0], g_jitteredViewProjMat[3][1], g_jitteredViewProjMat[3][2], g_jitteredViewProjMat[3][3]).xywx;
                        r4.xyz = asuint((fxo_shader_fxo_precise_18791)).xyz;
                        precise float4 fxo_shader_fxo_precise_19034 = asfloat(r4.xxyx) / asfloat(r4.zzzz);
                        r0.yz = asuint((fxo_shader_fxo_precise_19034)).yz;
                        precise float4 fxo_shader_fxo_precise_19164 = saturate(mad(asfloat(r0.yzyy), float4(0.5f, -0.5f, 0.0f, 0.0f), float4(0.5f, 0.5f, 0.0f, 0.0f)));
                        r4.xy = asuint((fxo_shader_fxo_precise_19164)).xy;
                        r0.y = asuint((float4(asuint(float4(g_volumetricFogParams.fogStart, g_volumetricFogParams.fogDistance, asfloat(g_volumetricFogParams.fogTextureDepth), asfloat(g_volumetricFogParams.fogEnabled)).zzzz)))).y;
                        precise float4 fxo_shader_fxo_precise_19568 = asfloat(r0.yyyy) * asfloat(r0.xxxx);
                        r0.x = asuint((fxo_shader_fxo_precise_19568)).x;
                        precise float4 fxo_shader_fxo_precise_19696 = asfloat(r0.xxxx) / float4(g_volumetricFogParams.curveCConst, g_volumetricFogParams.curvePConst, 0.0f, 0.0f).xxxx;
                        r0.x = asuint((fxo_shader_fxo_precise_19696)).x;
                        precise float4 fxo_shader_fxo_precise_19901 = asfloat(r0.xxxx) + (1.0f).xxxx;
                        r0.x = asuint((fxo_shader_fxo_precise_19901)).x;
                        r0.x = asuint((log2(asfloat(r0.xxxx)))).x;
                        precise float4 fxo_shader_fxo_precise_20075 = asfloat(r0.xxxx) * float4(g_volumetricFogParams.curveCConst, g_volumetricFogParams.curvePConst, 0.0f, 0.0f).yyyy;
                        r0.x = asuint((fxo_shader_fxo_precise_20075)).x;
                        precise float4 fxo_shader_fxo_precise_20280 = asfloat(r0.xxxx) * (1.0000002f).xxxx;
                        r0.x = asuint((fxo_shader_fxo_precise_20280)).x;
                        precise float4 fxo_shader_fxo_precise_20403 = saturate(asfloat(r0.xxxx) / asfloat(r0.yyyy));
                        r4.z = asuint((fxo_shader_fxo_precise_20403)).z;
                        r4.xyzw = asuint((g_volumetricFogTexture.SampleLevel(SS_FILTER_LINEAR_ADDRESS_CLAMP_shared, asfloat(r4.xyzx).xyz, (0.0f).xxxx.x).xyzw)).xyzw;
                        precise float4 fxo_shader_fxo_precise_20691 = mad(asfloat(r2.xyzx), asfloat(r4.wwww), asfloat(r4.xyzx));
                        r2.xyz = asuint((fxo_shader_fxo_precise_20691)).xyz;
                        precise float4 fxo_shader_fxo_precise_20845 = asfloat(r2.wwww) * asfloat(r4.wwww);
                        r2.w = asuint((fxo_shader_fxo_precise_20845)).w;
                    }
                    r0.x = asuint((asfloat((float4(0.0f, 0.0f, 0.0f, 0.0f) != float4(g_localFogForwardEnable.x, g_localFogForwardEnable.y, g_localFogForwardEnable.z, g_localFogForwardEnable.w).xxxx) ? 0xffffffffu : 0u))).x;
                    precise float4 fxo_shader_fxo_precise_21187 = mad(asfloat(r2.xyzx), float4(g_localFogForwardParams.x, g_localFogForwardParams.y, g_localFogForwardParams.z, g_localFogForwardParams.w).wwww, float4(g_localFogForwardParams.x, g_localFogForwardParams.y, g_localFogForwardParams.z, g_localFogForwardParams.w).xyzx);
                    r4.xyz = asuint((fxo_shader_fxo_precise_21187)).xyz;
                    precise float4 fxo_shader_fxo_precise_21539 = asfloat(r2.wwww) * float4(g_localFogForwardParams.x, g_localFogForwardParams.y, g_localFogForwardParams.z, g_localFogForwardParams.w).wwww;
                    r4.w = asuint((fxo_shader_fxo_precise_21539)).w;
                    o4.xyzw = (asuint(asfloat(r0.xxxx)) != 0u ? asfloat(r4.xyzw) : asfloat(r2.xyzw)).xyzw;
                    o0.xyw = (asfloat(r1.xyxw)).xyw;
                    o3.w = (asfloat(r0.wwww)).w;
                    o5.w = (asfloat(r1.wwww)).w;
                }
            }
            else {
                if (fxo_selection0 == true) {
                    if (asuint((float4(g_volumetricFogParams.fogStart, g_volumetricFogParams.fogDistance, asfloat(g_volumetricFogParams.fogTextureDepth), asfloat(g_volumetricFogParams.fogEnabled)).wwww).x) != 0u) {
                        r0.x = asuint((sqrt(asfloat(r0.zzzz)))).x;
                        precise float4 fxo_shader_fxo_precise_17717 = asfloat(r0.xxxx) / float4(g_volumetricFogParams.fogStart, g_volumetricFogParams.fogDistance, asfloat(g_volumetricFogParams.fogTextureDepth), asfloat(g_volumetricFogParams.fogEnabled)).yyyy;
                        r0.x = asuint((fxo_shader_fxo_precise_17717)).x;
                        precise float4 fxo_shader_fxo_precise_17998 = asfloat(r3.yyyy) * float4(g_jitteredViewProjMat[1][0], g_jitteredViewProjMat[1][1], g_jitteredViewProjMat[1][2], g_jitteredViewProjMat[1][3]).xywx;
                        r4.xyz = asuint((fxo_shader_fxo_precise_17998)).xyz;
                        precise float4 fxo_shader_fxo_precise_18241 = mad(asfloat(r3.xxxx), float4(g_jitteredViewProjMat[0][0], g_jitteredViewProjMat[0][1], g_jitteredViewProjMat[0][2], g_jitteredViewProjMat[0][3]).xywx, asfloat(r4.xyzx));
                        r4.xyz = asuint((fxo_shader_fxo_precise_18241)).xyz;
                        precise float4 fxo_shader_fxo_precise_18506 = mad(asfloat(r3.zzzz), float4(g_jitteredViewProjMat[2][0], g_jitteredViewProjMat[2][1], g_jitteredViewProjMat[2][2], g_jitteredViewProjMat[2][3]).xywx, asfloat(r4.xyzx));
                        r4.xyz = asuint((fxo_shader_fxo_precise_18506)).xyz;
                        precise float4 fxo_shader_fxo_precise_18771 = asfloat(r4.xyzx) + float4(g_jitteredViewProjMat[3][0], g_jitteredViewProjMat[3][1], g_jitteredViewProjMat[3][2], g_jitteredViewProjMat[3][3]).xywx;
                        r4.xyz = asuint((fxo_shader_fxo_precise_18771)).xyz;
                        precise float4 fxo_shader_fxo_precise_19014 = asfloat(r4.xxyx) / asfloat(r4.zzzz);
                        r0.yz = asuint((fxo_shader_fxo_precise_19014)).yz;
                        precise float4 fxo_shader_fxo_precise_19144 = saturate(mad(asfloat(r0.yzyy), float4(0.5f, -0.5f, 0.0f, 0.0f), float4(0.5f, 0.5f, 0.0f, 0.0f)));
                        r4.xy = asuint((fxo_shader_fxo_precise_19144)).xy;
                        r0.y = asuint((float4(asuint(float4(g_volumetricFogParams.fogStart, g_volumetricFogParams.fogDistance, asfloat(g_volumetricFogParams.fogTextureDepth), asfloat(g_volumetricFogParams.fogEnabled)).zzzz)))).y;
                        precise float4 fxo_shader_fxo_precise_19548 = asfloat(r0.yyyy) * asfloat(r0.xxxx);
                        r0.x = asuint((fxo_shader_fxo_precise_19548)).x;
                        precise float4 fxo_shader_fxo_precise_19676 = asfloat(r0.xxxx) / float4(g_volumetricFogParams.curveCConst, g_volumetricFogParams.curvePConst, 0.0f, 0.0f).xxxx;
                        r0.x = asuint((fxo_shader_fxo_precise_19676)).x;
                        precise float4 fxo_shader_fxo_precise_19881 = asfloat(r0.xxxx) + (1.0f).xxxx;
                        r0.x = asuint((fxo_shader_fxo_precise_19881)).x;
                        r0.x = asuint((log2(asfloat(r0.xxxx)))).x;
                        precise float4 fxo_shader_fxo_precise_20055 = asfloat(r0.xxxx) * float4(g_volumetricFogParams.curveCConst, g_volumetricFogParams.curvePConst, 0.0f, 0.0f).yyyy;
                        r0.x = asuint((fxo_shader_fxo_precise_20055)).x;
                        precise float4 fxo_shader_fxo_precise_20260 = asfloat(r0.xxxx) * (1.0000002f).xxxx;
                        r0.x = asuint((fxo_shader_fxo_precise_20260)).x;
                        precise float4 fxo_shader_fxo_precise_20383 = saturate(asfloat(r0.xxxx) / asfloat(r0.yyyy));
                        r4.z = asuint((fxo_shader_fxo_precise_20383)).z;
                        r4.xyzw = asuint((g_volumetricFogTexture.SampleLevel(SS_FILTER_LINEAR_ADDRESS_CLAMP_shared, asfloat(r4.xyzx).xyz, (0.0f).xxxx.x).xyzw)).xyzw;
                        precise float4 fxo_shader_fxo_precise_20671 = mad(asfloat(r2.xyzx), asfloat(r4.wwww), asfloat(r4.xyzx));
                        r2.xyz = asuint((fxo_shader_fxo_precise_20671)).xyz;
                        precise float4 fxo_shader_fxo_precise_20825 = asfloat(r2.wwww) * asfloat(r4.wwww);
                        r2.w = asuint((fxo_shader_fxo_precise_20825)).w;
                    }
                    r0.x = asuint((asfloat((float4(0.0f, 0.0f, 0.0f, 0.0f) != float4(g_localFogForwardEnable.x, g_localFogForwardEnable.y, g_localFogForwardEnable.z, g_localFogForwardEnable.w).xxxx) ? 0xffffffffu : 0u))).x;
                    precise float4 fxo_shader_fxo_precise_21167 = mad(asfloat(r2.xyzx), float4(g_localFogForwardParams.x, g_localFogForwardParams.y, g_localFogForwardParams.z, g_localFogForwardParams.w).wwww, float4(g_localFogForwardParams.x, g_localFogForwardParams.y, g_localFogForwardParams.z, g_localFogForwardParams.w).xyzx);
                    r4.xyz = asuint((fxo_shader_fxo_precise_21167)).xyz;
                    precise float4 fxo_shader_fxo_precise_21519 = asfloat(r2.wwww) * float4(g_localFogForwardParams.x, g_localFogForwardParams.y, g_localFogForwardParams.z, g_localFogForwardParams.w).wwww;
                    r4.w = asuint((fxo_shader_fxo_precise_21519)).w;
                    o4.xyzw = (asuint(asfloat(r0.xxxx)) != 0u ? asfloat(r4.xyzw) : asfloat(r2.xyzw)).xyzw;
                    o0.xyw = (asfloat(r1.xyxw)).xyw;
                    o3.w = (asfloat(r0.wwww)).w;
                    o5.w = (asfloat(r1.wwww)).w;
                }
                else {
                    r0.z = asuint((asfloat((float4(0.0f, 0.0f, 0.0f, 0.0f) != float4(g_localFogForwardEnable.x, g_localFogForwardEnable.y, g_localFogForwardEnable.z, g_localFogForwardEnable.w).xxxx) ? 0xffffffffu : 0u))).z;
                    precise float4 fxo_shader_fxo_precise_18706 = mad(asfloat(r2.xyzx), float4(g_localFogForwardParams.x, g_localFogForwardParams.y, g_localFogForwardParams.z, g_localFogForwardParams.w).wwww, float4(g_localFogForwardParams.x, g_localFogForwardParams.y, g_localFogForwardParams.z, g_localFogForwardParams.w).xyzx);
                    r4.xyz = asuint((fxo_shader_fxo_precise_18706)).xyz;
                    precise float4 fxo_shader_fxo_precise_19058 = asfloat(r2.wwww) * float4(g_localFogForwardParams.x, g_localFogForwardParams.y, g_localFogForwardParams.z, g_localFogForwardParams.w).wwww;
                    r4.w = asuint((fxo_shader_fxo_precise_19058)).w;
                    o4.xyzw = (asuint(asfloat(r0.zzzz)) != 0u ? asfloat(r4.xyzw) : asfloat(r2.xyzw)).xyzw;
                    o0.xyw = (asfloat(r0.xyxw)).xyw;
                    o3.w = (asfloat(r1.wwww)).w;
                    o5.w = (asfloat(r0.wwww)).w;
                }
            }
        }
        else {
            if (fxo_selection1 == true) {
                if (fxo_selection0 == true) {
                    if (asuint((float4(g_volumetricFogParams.fogStart, g_volumetricFogParams.fogDistance, asfloat(g_volumetricFogParams.fogTextureDepth), asfloat(g_volumetricFogParams.fogEnabled)).wwww).x) != 0u) {
                        r0.x = asuint((sqrt(asfloat(r0.zzzz)))).x;
                        precise float4 fxo_shader_fxo_precise_14679 = asfloat(r0.xxxx) / float4(g_volumetricFogParams.fogStart, g_volumetricFogParams.fogDistance, asfloat(g_volumetricFogParams.fogTextureDepth), asfloat(g_volumetricFogParams.fogEnabled)).yyyy;
                        r0.x = asuint((fxo_shader_fxo_precise_14679)).x;
                        precise float4 fxo_shader_fxo_precise_14960 = asfloat(r3.yyyy) * float4(g_jitteredViewProjMat[1][0], g_jitteredViewProjMat[1][1], g_jitteredViewProjMat[1][2], g_jitteredViewProjMat[1][3]).xywx;
                        r4.xyz = asuint((fxo_shader_fxo_precise_14960)).xyz;
                        precise float4 fxo_shader_fxo_precise_15203 = mad(asfloat(r3.xxxx), float4(g_jitteredViewProjMat[0][0], g_jitteredViewProjMat[0][1], g_jitteredViewProjMat[0][2], g_jitteredViewProjMat[0][3]).xywx, asfloat(r4.xyzx));
                        r4.xyz = asuint((fxo_shader_fxo_precise_15203)).xyz;
                        precise float4 fxo_shader_fxo_precise_15468 = mad(asfloat(r3.zzzz), float4(g_jitteredViewProjMat[2][0], g_jitteredViewProjMat[2][1], g_jitteredViewProjMat[2][2], g_jitteredViewProjMat[2][3]).xywx, asfloat(r4.xyzx));
                        r4.xyz = asuint((fxo_shader_fxo_precise_15468)).xyz;
                        precise float4 fxo_shader_fxo_precise_15733 = asfloat(r4.xyzx) + float4(g_jitteredViewProjMat[3][0], g_jitteredViewProjMat[3][1], g_jitteredViewProjMat[3][2], g_jitteredViewProjMat[3][3]).xywx;
                        r4.xyz = asuint((fxo_shader_fxo_precise_15733)).xyz;
                        precise float4 fxo_shader_fxo_precise_15976 = asfloat(r4.xxyx) / asfloat(r4.zzzz);
                        r0.yz = asuint((fxo_shader_fxo_precise_15976)).yz;
                        precise float4 fxo_shader_fxo_precise_16106 = saturate(mad(asfloat(r0.yzyy), float4(0.5f, -0.5f, 0.0f, 0.0f), float4(0.5f, 0.5f, 0.0f, 0.0f)));
                        r4.xy = asuint((fxo_shader_fxo_precise_16106)).xy;
                        r0.y = asuint((float4(asuint(float4(g_volumetricFogParams.fogStart, g_volumetricFogParams.fogDistance, asfloat(g_volumetricFogParams.fogTextureDepth), asfloat(g_volumetricFogParams.fogEnabled)).zzzz)))).y;
                        precise float4 fxo_shader_fxo_precise_16510 = asfloat(r0.yyyy) * asfloat(r0.xxxx);
                        r0.x = asuint((fxo_shader_fxo_precise_16510)).x;
                        precise float4 fxo_shader_fxo_precise_16638 = asfloat(r0.xxxx) / float4(g_volumetricFogParams.curveCConst, g_volumetricFogParams.curvePConst, 0.0f, 0.0f).xxxx;
                        r0.x = asuint((fxo_shader_fxo_precise_16638)).x;
                        precise float4 fxo_shader_fxo_precise_16843 = asfloat(r0.xxxx) + (1.0f).xxxx;
                        r0.x = asuint((fxo_shader_fxo_precise_16843)).x;
                        r0.x = asuint((log2(asfloat(r0.xxxx)))).x;
                        precise float4 fxo_shader_fxo_precise_17017 = asfloat(r0.xxxx) * float4(g_volumetricFogParams.curveCConst, g_volumetricFogParams.curvePConst, 0.0f, 0.0f).yyyy;
                        r0.x = asuint((fxo_shader_fxo_precise_17017)).x;
                        precise float4 fxo_shader_fxo_precise_17222 = asfloat(r0.xxxx) * (1.0000002f).xxxx;
                        r0.x = asuint((fxo_shader_fxo_precise_17222)).x;
                        precise float4 fxo_shader_fxo_precise_17345 = saturate(asfloat(r0.xxxx) / asfloat(r0.yyyy));
                        r4.z = asuint((fxo_shader_fxo_precise_17345)).z;
                        r4.xyzw = asuint((g_volumetricFogTexture.SampleLevel(SS_FILTER_LINEAR_ADDRESS_CLAMP_shared, asfloat(r4.xyzx).xyz, (0.0f).xxxx.x).xyzw)).xyzw;
                        precise float4 fxo_shader_fxo_precise_17633 = mad(asfloat(r2.xyzx), asfloat(r4.wwww), asfloat(r4.xyzx));
                        r2.xyz = asuint((fxo_shader_fxo_precise_17633)).xyz;
                        precise float4 fxo_shader_fxo_precise_17787 = asfloat(r2.wwww) * asfloat(r4.wwww);
                        r2.w = asuint((fxo_shader_fxo_precise_17787)).w;
                    }
                    r0.x = asuint((asfloat((float4(0.0f, 0.0f, 0.0f, 0.0f) != float4(g_localFogForwardEnable.x, g_localFogForwardEnable.y, g_localFogForwardEnable.z, g_localFogForwardEnable.w).xxxx) ? 0xffffffffu : 0u))).x;
                    precise float4 fxo_shader_fxo_precise_18129 = mad(asfloat(r2.xyzx), float4(g_localFogForwardParams.x, g_localFogForwardParams.y, g_localFogForwardParams.z, g_localFogForwardParams.w).wwww, float4(g_localFogForwardParams.x, g_localFogForwardParams.y, g_localFogForwardParams.z, g_localFogForwardParams.w).xyzx);
                    r4.xyz = asuint((fxo_shader_fxo_precise_18129)).xyz;
                    precise float4 fxo_shader_fxo_precise_18481 = asfloat(r2.wwww) * float4(g_localFogForwardParams.x, g_localFogForwardParams.y, g_localFogForwardParams.z, g_localFogForwardParams.w).wwww;
                    r4.w = asuint((fxo_shader_fxo_precise_18481)).w;
                    o4.xyzw = (asuint(asfloat(r0.xxxx)) != 0u ? asfloat(r4.xyzw) : asfloat(r2.xyzw)).xyzw;
                    o0.xyw = (asfloat(r1.xyxw)).xyw;
                    o3.w = (asfloat(r0.wwww)).w;
                    o5.w = (asfloat(r1.wwww)).w;
                }
                else {
                    r0.x = asuint((asfloat((float4(0.0f, 0.0f, 0.0f, 0.0f) != float4(g_localFogForwardEnable.x, g_localFogForwardEnable.y, g_localFogForwardEnable.z, g_localFogForwardEnable.w).xxxx) ? 0xffffffffu : 0u))).x;
                    precise float4 fxo_shader_fxo_precise_16652 = mad(asfloat(r2.xyzx), float4(g_localFogForwardParams.x, g_localFogForwardParams.y, g_localFogForwardParams.z, g_localFogForwardParams.w).wwww, float4(g_localFogForwardParams.x, g_localFogForwardParams.y, g_localFogForwardParams.z, g_localFogForwardParams.w).xyzx);
                    r4.xyz = asuint((fxo_shader_fxo_precise_16652)).xyz;
                    precise float4 fxo_shader_fxo_precise_17004 = asfloat(r2.wwww) * float4(g_localFogForwardParams.x, g_localFogForwardParams.y, g_localFogForwardParams.z, g_localFogForwardParams.w).wwww;
                    r4.w = asuint((fxo_shader_fxo_precise_17004)).w;
                    o4.xyzw = (asuint(asfloat(r0.xxxx)) != 0u ? asfloat(r4.xyzw) : asfloat(r2.xyzw)).xyzw;
                    o0.xyw = (asfloat(r1.xyxw)).xyw;
                    o3.w = (asfloat(r0.wwww)).w;
                    o5.w = (asfloat(r1.wwww)).w;
                }
            }
            else {
                if (fxo_selection0 == true) {
                    r0.x = asuint((asfloat((float4(0.0f, 0.0f, 0.0f, 0.0f) != float4(g_localFogForwardEnable.x, g_localFogForwardEnable.y, g_localFogForwardEnable.z, g_localFogForwardEnable.w).xxxx) ? 0xffffffffu : 0u))).x;
                    precise float4 fxo_shader_fxo_precise_16632 = mad(asfloat(r2.xyzx), float4(g_localFogForwardParams.x, g_localFogForwardParams.y, g_localFogForwardParams.z, g_localFogForwardParams.w).wwww, float4(g_localFogForwardParams.x, g_localFogForwardParams.y, g_localFogForwardParams.z, g_localFogForwardParams.w).xyzx);
                    r4.xyz = asuint((fxo_shader_fxo_precise_16632)).xyz;
                    precise float4 fxo_shader_fxo_precise_16984 = asfloat(r2.wwww) * float4(g_localFogForwardParams.x, g_localFogForwardParams.y, g_localFogForwardParams.z, g_localFogForwardParams.w).wwww;
                    r4.w = asuint((fxo_shader_fxo_precise_16984)).w;
                    o4.xyzw = (asuint(asfloat(r0.xxxx)) != 0u ? asfloat(r4.xyzw) : asfloat(r2.xyzw)).xyzw;
                    o0.xyw = (asfloat(r1.xyxw)).xyw;
                    o3.w = (asfloat(r0.wwww)).w;
                    o5.w = (asfloat(r1.wwww)).w;
                }
                else {
                    r0.z = asuint((asfloat((float4(0.0f, 0.0f, 0.0f, 0.0f) != float4(g_localFogForwardEnable.x, g_localFogForwardEnable.y, g_localFogForwardEnable.z, g_localFogForwardEnable.w).xxxx) ? 0xffffffffu : 0u))).z;
                    precise float4 fxo_shader_fxo_precise_14163 = mad(asfloat(r2.xyzx), float4(g_localFogForwardParams.x, g_localFogForwardParams.y, g_localFogForwardParams.z, g_localFogForwardParams.w).wwww, float4(g_localFogForwardParams.x, g_localFogForwardParams.y, g_localFogForwardParams.z, g_localFogForwardParams.w).xyzx);
                    r4.xyz = asuint((fxo_shader_fxo_precise_14163)).xyz;
                    precise float4 fxo_shader_fxo_precise_14515 = asfloat(r2.wwww) * float4(g_localFogForwardParams.x, g_localFogForwardParams.y, g_localFogForwardParams.z, g_localFogForwardParams.w).wwww;
                    r4.w = asuint((fxo_shader_fxo_precise_14515)).w;
                    o4.xyzw = (asuint(asfloat(r0.zzzz)) != 0u ? asfloat(r4.xyzw) : asfloat(r2.xyzw)).xyzw;
                    o0.xyw = (asfloat(r0.xyxw)).xyw;
                    o3.w = (asfloat(r1.wwww)).w;
                    o5.w = (asfloat(r0.wwww)).w;
                }
            }
        }
    }
    else {
        if (fxo_selection2 == true) {
            if (fxo_selection1 == true) {
                if (fxo_selection0 == true) {
                    if (asuint((float4(g_volumetricFogParams.fogStart, g_volumetricFogParams.fogDistance, asfloat(g_volumetricFogParams.fogTextureDepth), asfloat(g_volumetricFogParams.fogEnabled)).wwww).x) != 0u) {
                        r0.x = asuint((sqrt(asfloat(r0.zzzz)))).x;
                        precise float4 fxo_shader_fxo_precise_19096 = asfloat(r0.xxxx) / float4(g_volumetricFogParams.fogStart, g_volumetricFogParams.fogDistance, asfloat(g_volumetricFogParams.fogTextureDepth), asfloat(g_volumetricFogParams.fogEnabled)).yyyy;
                        r0.x = asuint((fxo_shader_fxo_precise_19096)).x;
                        precise float4 fxo_shader_fxo_precise_19377 = asfloat(r3.yyyy) * float4(g_jitteredViewProjMat[1][0], g_jitteredViewProjMat[1][1], g_jitteredViewProjMat[1][2], g_jitteredViewProjMat[1][3]).xywx;
                        r4.xyz = asuint((fxo_shader_fxo_precise_19377)).xyz;
                        precise float4 fxo_shader_fxo_precise_19620 = mad(asfloat(r3.xxxx), float4(g_jitteredViewProjMat[0][0], g_jitteredViewProjMat[0][1], g_jitteredViewProjMat[0][2], g_jitteredViewProjMat[0][3]).xywx, asfloat(r4.xyzx));
                        r4.xyz = asuint((fxo_shader_fxo_precise_19620)).xyz;
                        precise float4 fxo_shader_fxo_precise_19885 = mad(asfloat(r3.zzzz), float4(g_jitteredViewProjMat[2][0], g_jitteredViewProjMat[2][1], g_jitteredViewProjMat[2][2], g_jitteredViewProjMat[2][3]).xywx, asfloat(r4.xyzx));
                        r4.xyz = asuint((fxo_shader_fxo_precise_19885)).xyz;
                        precise float4 fxo_shader_fxo_precise_20150 = asfloat(r4.xyzx) + float4(g_jitteredViewProjMat[3][0], g_jitteredViewProjMat[3][1], g_jitteredViewProjMat[3][2], g_jitteredViewProjMat[3][3]).xywx;
                        r4.xyz = asuint((fxo_shader_fxo_precise_20150)).xyz;
                        precise float4 fxo_shader_fxo_precise_20393 = asfloat(r4.xxyx) / asfloat(r4.zzzz);
                        r0.yz = asuint((fxo_shader_fxo_precise_20393)).yz;
                        precise float4 fxo_shader_fxo_precise_20523 = saturate(mad(asfloat(r0.yzyy), float4(0.5f, -0.5f, 0.0f, 0.0f), float4(0.5f, 0.5f, 0.0f, 0.0f)));
                        r4.xy = asuint((fxo_shader_fxo_precise_20523)).xy;
                        r0.y = asuint((float4(asuint(float4(g_volumetricFogParams.fogStart, g_volumetricFogParams.fogDistance, asfloat(g_volumetricFogParams.fogTextureDepth), asfloat(g_volumetricFogParams.fogEnabled)).zzzz)))).y;
                        precise float4 fxo_shader_fxo_precise_20927 = asfloat(r0.yyyy) * asfloat(r0.xxxx);
                        r0.x = asuint((fxo_shader_fxo_precise_20927)).x;
                        precise float4 fxo_shader_fxo_precise_21055 = asfloat(r0.xxxx) / float4(g_volumetricFogParams.curveCConst, g_volumetricFogParams.curvePConst, 0.0f, 0.0f).xxxx;
                        r0.x = asuint((fxo_shader_fxo_precise_21055)).x;
                        precise float4 fxo_shader_fxo_precise_21260 = asfloat(r0.xxxx) + (1.0f).xxxx;
                        r0.x = asuint((fxo_shader_fxo_precise_21260)).x;
                        r0.x = asuint((log2(asfloat(r0.xxxx)))).x;
                        precise float4 fxo_shader_fxo_precise_21434 = asfloat(r0.xxxx) * float4(g_volumetricFogParams.curveCConst, g_volumetricFogParams.curvePConst, 0.0f, 0.0f).yyyy;
                        r0.x = asuint((fxo_shader_fxo_precise_21434)).x;
                        precise float4 fxo_shader_fxo_precise_21639 = asfloat(r0.xxxx) * (1.0000002f).xxxx;
                        r0.x = asuint((fxo_shader_fxo_precise_21639)).x;
                        precise float4 fxo_shader_fxo_precise_21762 = saturate(asfloat(r0.xxxx) / asfloat(r0.yyyy));
                        r4.z = asuint((fxo_shader_fxo_precise_21762)).z;
                        r4.xyzw = asuint((g_volumetricFogTexture.SampleLevel(SS_FILTER_LINEAR_ADDRESS_CLAMP_shared, asfloat(r4.xyzx).xyz, (0.0f).xxxx.x).xyzw)).xyzw;
                        precise float4 fxo_shader_fxo_precise_22050 = mad(asfloat(r2.xyzx), asfloat(r4.wwww), asfloat(r4.xyzx));
                        r2.xyz = asuint((fxo_shader_fxo_precise_22050)).xyz;
                        precise float4 fxo_shader_fxo_precise_22204 = asfloat(r2.wwww) * asfloat(r4.wwww);
                        r2.w = asuint((fxo_shader_fxo_precise_22204)).w;
                    }
                    r0.x = asuint((asfloat((float4(0.0f, 0.0f, 0.0f, 0.0f) != float4(g_localFogForwardEnable.x, g_localFogForwardEnable.y, g_localFogForwardEnable.z, g_localFogForwardEnable.w).xxxx) ? 0xffffffffu : 0u))).x;
                    precise float4 fxo_shader_fxo_precise_22546 = mad(asfloat(r2.xyzx), float4(g_localFogForwardParams.x, g_localFogForwardParams.y, g_localFogForwardParams.z, g_localFogForwardParams.w).wwww, float4(g_localFogForwardParams.x, g_localFogForwardParams.y, g_localFogForwardParams.z, g_localFogForwardParams.w).xyzx);
                    r4.xyz = asuint((fxo_shader_fxo_precise_22546)).xyz;
                    precise float4 fxo_shader_fxo_precise_22898 = asfloat(r2.wwww) * float4(g_localFogForwardParams.x, g_localFogForwardParams.y, g_localFogForwardParams.z, g_localFogForwardParams.w).wwww;
                    r4.w = asuint((fxo_shader_fxo_precise_22898)).w;
                    o4.xyzw = (asuint(asfloat(r0.xxxx)) != 0u ? asfloat(r4.xyzw) : asfloat(r2.xyzw)).xyzw;
                    o0.xyw = (asfloat(r1.xyxw)).xyw;
                    o3.w = (asfloat(r0.wwww)).w;
                    o5.w = (asfloat(r1.wwww)).w;
                }
                else {
                    r0.x = asuint((asfloat((float4(0.0f, 0.0f, 0.0f, 0.0f) != float4(g_localFogForwardEnable.x, g_localFogForwardEnable.y, g_localFogForwardEnable.z, g_localFogForwardEnable.w).xxxx) ? 0xffffffffu : 0u))).x;
                    precise float4 fxo_shader_fxo_precise_21073 = mad(asfloat(r2.xyzx), float4(g_localFogForwardParams.x, g_localFogForwardParams.y, g_localFogForwardParams.z, g_localFogForwardParams.w).wwww, float4(g_localFogForwardParams.x, g_localFogForwardParams.y, g_localFogForwardParams.z, g_localFogForwardParams.w).xyzx);
                    r4.xyz = asuint((fxo_shader_fxo_precise_21073)).xyz;
                    precise float4 fxo_shader_fxo_precise_21425 = asfloat(r2.wwww) * float4(g_localFogForwardParams.x, g_localFogForwardParams.y, g_localFogForwardParams.z, g_localFogForwardParams.w).wwww;
                    r4.w = asuint((fxo_shader_fxo_precise_21425)).w;
                    o4.xyzw = (asuint(asfloat(r0.xxxx)) != 0u ? asfloat(r4.xyzw) : asfloat(r2.xyzw)).xyzw;
                    o0.xyw = (asfloat(r1.xyxw)).xyw;
                    o3.w = (asfloat(r0.wwww)).w;
                    o5.w = (asfloat(r1.wwww)).w;
                }
            }
            else {
                if (fxo_selection0 == true) {
                    if (asuint((float4(g_volumetricFogParams.fogStart, g_volumetricFogParams.fogDistance, asfloat(g_volumetricFogParams.fogTextureDepth), asfloat(g_volumetricFogParams.fogEnabled)).wwww).x) != 0u) {
                        r0.x = asuint((sqrt(asfloat(r0.zzzz)))).x;
                        precise float4 fxo_shader_fxo_precise_17601 = asfloat(r0.xxxx) / float4(g_volumetricFogParams.fogStart, g_volumetricFogParams.fogDistance, asfloat(g_volumetricFogParams.fogTextureDepth), asfloat(g_volumetricFogParams.fogEnabled)).yyyy;
                        r0.x = asuint((fxo_shader_fxo_precise_17601)).x;
                        precise float4 fxo_shader_fxo_precise_17882 = asfloat(r3.yyyy) * float4(g_jitteredViewProjMat[1][0], g_jitteredViewProjMat[1][1], g_jitteredViewProjMat[1][2], g_jitteredViewProjMat[1][3]).xywx;
                        r4.xyz = asuint((fxo_shader_fxo_precise_17882)).xyz;
                        precise float4 fxo_shader_fxo_precise_18125 = mad(asfloat(r3.xxxx), float4(g_jitteredViewProjMat[0][0], g_jitteredViewProjMat[0][1], g_jitteredViewProjMat[0][2], g_jitteredViewProjMat[0][3]).xywx, asfloat(r4.xyzx));
                        r4.xyz = asuint((fxo_shader_fxo_precise_18125)).xyz;
                        precise float4 fxo_shader_fxo_precise_18390 = mad(asfloat(r3.zzzz), float4(g_jitteredViewProjMat[2][0], g_jitteredViewProjMat[2][1], g_jitteredViewProjMat[2][2], g_jitteredViewProjMat[2][3]).xywx, asfloat(r4.xyzx));
                        r4.xyz = asuint((fxo_shader_fxo_precise_18390)).xyz;
                        precise float4 fxo_shader_fxo_precise_18655 = asfloat(r4.xyzx) + float4(g_jitteredViewProjMat[3][0], g_jitteredViewProjMat[3][1], g_jitteredViewProjMat[3][2], g_jitteredViewProjMat[3][3]).xywx;
                        r4.xyz = asuint((fxo_shader_fxo_precise_18655)).xyz;
                        precise float4 fxo_shader_fxo_precise_18898 = asfloat(r4.xxyx) / asfloat(r4.zzzz);
                        r0.yz = asuint((fxo_shader_fxo_precise_18898)).yz;
                        precise float4 fxo_shader_fxo_precise_19028 = saturate(mad(asfloat(r0.yzyy), float4(0.5f, -0.5f, 0.0f, 0.0f), float4(0.5f, 0.5f, 0.0f, 0.0f)));
                        r4.xy = asuint((fxo_shader_fxo_precise_19028)).xy;
                        r0.y = asuint((float4(asuint(float4(g_volumetricFogParams.fogStart, g_volumetricFogParams.fogDistance, asfloat(g_volumetricFogParams.fogTextureDepth), asfloat(g_volumetricFogParams.fogEnabled)).zzzz)))).y;
                        precise float4 fxo_shader_fxo_precise_19432 = asfloat(r0.yyyy) * asfloat(r0.xxxx);
                        r0.x = asuint((fxo_shader_fxo_precise_19432)).x;
                        precise float4 fxo_shader_fxo_precise_19560 = asfloat(r0.xxxx) / float4(g_volumetricFogParams.curveCConst, g_volumetricFogParams.curvePConst, 0.0f, 0.0f).xxxx;
                        r0.x = asuint((fxo_shader_fxo_precise_19560)).x;
                        precise float4 fxo_shader_fxo_precise_19765 = asfloat(r0.xxxx) + (1.0f).xxxx;
                        r0.x = asuint((fxo_shader_fxo_precise_19765)).x;
                        r0.x = asuint((log2(asfloat(r0.xxxx)))).x;
                        precise float4 fxo_shader_fxo_precise_19939 = asfloat(r0.xxxx) * float4(g_volumetricFogParams.curveCConst, g_volumetricFogParams.curvePConst, 0.0f, 0.0f).yyyy;
                        r0.x = asuint((fxo_shader_fxo_precise_19939)).x;
                        precise float4 fxo_shader_fxo_precise_20144 = asfloat(r0.xxxx) * (1.0000002f).xxxx;
                        r0.x = asuint((fxo_shader_fxo_precise_20144)).x;
                        precise float4 fxo_shader_fxo_precise_20267 = saturate(asfloat(r0.xxxx) / asfloat(r0.yyyy));
                        r4.z = asuint((fxo_shader_fxo_precise_20267)).z;
                        r4.xyzw = asuint((g_volumetricFogTexture.SampleLevel(SS_FILTER_LINEAR_ADDRESS_CLAMP_shared, asfloat(r4.xyzx).xyz, (0.0f).xxxx.x).xyzw)).xyzw;
                        precise float4 fxo_shader_fxo_precise_20555 = mad(asfloat(r2.xyzx), asfloat(r4.wwww), asfloat(r4.xyzx));
                        r2.xyz = asuint((fxo_shader_fxo_precise_20555)).xyz;
                        precise float4 fxo_shader_fxo_precise_20709 = asfloat(r2.wwww) * asfloat(r4.wwww);
                        r2.w = asuint((fxo_shader_fxo_precise_20709)).w;
                    }
                    r0.x = asuint((asfloat((float4(0.0f, 0.0f, 0.0f, 0.0f) != float4(g_localFogForwardEnable.x, g_localFogForwardEnable.y, g_localFogForwardEnable.z, g_localFogForwardEnable.w).xxxx) ? 0xffffffffu : 0u))).x;
                    precise float4 fxo_shader_fxo_precise_21051 = mad(asfloat(r2.xyzx), float4(g_localFogForwardParams.x, g_localFogForwardParams.y, g_localFogForwardParams.z, g_localFogForwardParams.w).wwww, float4(g_localFogForwardParams.x, g_localFogForwardParams.y, g_localFogForwardParams.z, g_localFogForwardParams.w).xyzx);
                    r4.xyz = asuint((fxo_shader_fxo_precise_21051)).xyz;
                    precise float4 fxo_shader_fxo_precise_21403 = asfloat(r2.wwww) * float4(g_localFogForwardParams.x, g_localFogForwardParams.y, g_localFogForwardParams.z, g_localFogForwardParams.w).wwww;
                    r4.w = asuint((fxo_shader_fxo_precise_21403)).w;
                    o4.xyzw = (asuint(asfloat(r0.xxxx)) != 0u ? asfloat(r4.xyzw) : asfloat(r2.xyzw)).xyzw;
                    o0.xyw = (asfloat(r1.xyxw)).xyw;
                    o3.w = (asfloat(r0.wwww)).w;
                    o5.w = (asfloat(r1.wwww)).w;
                }
                else {
                    r0.z = asuint((asfloat((float4(0.0f, 0.0f, 0.0f, 0.0f) != float4(g_localFogForwardEnable.x, g_localFogForwardEnable.y, g_localFogForwardEnable.z, g_localFogForwardEnable.w).xxxx) ? 0xffffffffu : 0u))).z;
                    precise float4 fxo_shader_fxo_precise_18590 = mad(asfloat(r2.xyzx), float4(g_localFogForwardParams.x, g_localFogForwardParams.y, g_localFogForwardParams.z, g_localFogForwardParams.w).wwww, float4(g_localFogForwardParams.x, g_localFogForwardParams.y, g_localFogForwardParams.z, g_localFogForwardParams.w).xyzx);
                    r4.xyz = asuint((fxo_shader_fxo_precise_18590)).xyz;
                    precise float4 fxo_shader_fxo_precise_18942 = asfloat(r2.wwww) * float4(g_localFogForwardParams.x, g_localFogForwardParams.y, g_localFogForwardParams.z, g_localFogForwardParams.w).wwww;
                    r4.w = asuint((fxo_shader_fxo_precise_18942)).w;
                    o4.xyzw = (asuint(asfloat(r0.zzzz)) != 0u ? asfloat(r4.xyzw) : asfloat(r2.xyzw)).xyzw;
                    o0.xyw = (asfloat(r0.xyxw)).xyw;
                    o3.w = (asfloat(r1.wwww)).w;
                    o5.w = (asfloat(r0.wwww)).w;
                }
            }
        }
        else {
            if (fxo_selection1 == true) {
                if (fxo_selection0 == true) {
                    r0.x = asuint((asfloat((float4(0.0f, 0.0f, 0.0f, 0.0f) != float4(g_localFogForwardEnable.x, g_localFogForwardEnable.y, g_localFogForwardEnable.z, g_localFogForwardEnable.w).xxxx) ? 0xffffffffu : 0u))).x;
                    precise float4 fxo_shader_fxo_precise_18015 = mad(asfloat(r2.xyzx), float4(g_localFogForwardParams.x, g_localFogForwardParams.y, g_localFogForwardParams.z, g_localFogForwardParams.w).wwww, float4(g_localFogForwardParams.x, g_localFogForwardParams.y, g_localFogForwardParams.z, g_localFogForwardParams.w).xyzx);
                    r4.xyz = asuint((fxo_shader_fxo_precise_18015)).xyz;
                    precise float4 fxo_shader_fxo_precise_18367 = asfloat(r2.wwww) * float4(g_localFogForwardParams.x, g_localFogForwardParams.y, g_localFogForwardParams.z, g_localFogForwardParams.w).wwww;
                    r4.w = asuint((fxo_shader_fxo_precise_18367)).w;
                    o4.xyzw = (asuint(asfloat(r0.xxxx)) != 0u ? asfloat(r4.xyzw) : asfloat(r2.xyzw)).xyzw;
                    o0.xyw = (asfloat(r1.xyxw)).xyw;
                    o3.w = (asfloat(r0.wwww)).w;
                    o5.w = (asfloat(r1.wwww)).w;
                }
                else {
                    r0.x = asuint((asfloat((float4(0.0f, 0.0f, 0.0f, 0.0f) != float4(g_localFogForwardEnable.x, g_localFogForwardEnable.y, g_localFogForwardEnable.z, g_localFogForwardEnable.w).xxxx) ? 0xffffffffu : 0u))).x;
                    precise float4 fxo_shader_fxo_precise_16538 = mad(asfloat(r2.xyzx), float4(g_localFogForwardParams.x, g_localFogForwardParams.y, g_localFogForwardParams.z, g_localFogForwardParams.w).wwww, float4(g_localFogForwardParams.x, g_localFogForwardParams.y, g_localFogForwardParams.z, g_localFogForwardParams.w).xyzx);
                    r4.xyz = asuint((fxo_shader_fxo_precise_16538)).xyz;
                    precise float4 fxo_shader_fxo_precise_16890 = asfloat(r2.wwww) * float4(g_localFogForwardParams.x, g_localFogForwardParams.y, g_localFogForwardParams.z, g_localFogForwardParams.w).wwww;
                    r4.w = asuint((fxo_shader_fxo_precise_16890)).w;
                    o4.xyzw = (asuint(asfloat(r0.xxxx)) != 0u ? asfloat(r4.xyzw) : asfloat(r2.xyzw)).xyzw;
                    o0.xyw = (asfloat(r1.xyxw)).xyw;
                    o3.w = (asfloat(r0.wwww)).w;
                    o5.w = (asfloat(r1.wwww)).w;
                }
            }
            else {
                if (fxo_selection0 == true) {
                    if (asuint((float4(g_volumetricFogParams.fogStart, g_volumetricFogParams.fogDistance, asfloat(g_volumetricFogParams.fogTextureDepth), asfloat(g_volumetricFogParams.fogEnabled)).wwww).x) != 0u) {
                        r0.x = asuint((sqrt(asfloat(r0.zzzz)))).x;
                        precise float4 fxo_shader_fxo_precise_13068 = asfloat(r0.xxxx) / float4(g_volumetricFogParams.fogStart, g_volumetricFogParams.fogDistance, asfloat(g_volumetricFogParams.fogTextureDepth), asfloat(g_volumetricFogParams.fogEnabled)).yyyy;
                        r0.x = asuint((fxo_shader_fxo_precise_13068)).x;
                        precise float4 fxo_shader_fxo_precise_13349 = asfloat(r3.yyyy) * float4(g_jitteredViewProjMat[1][0], g_jitteredViewProjMat[1][1], g_jitteredViewProjMat[1][2], g_jitteredViewProjMat[1][3]).xywx;
                        r4.xyz = asuint((fxo_shader_fxo_precise_13349)).xyz;
                        precise float4 fxo_shader_fxo_precise_13592 = mad(asfloat(r3.xxxx), float4(g_jitteredViewProjMat[0][0], g_jitteredViewProjMat[0][1], g_jitteredViewProjMat[0][2], g_jitteredViewProjMat[0][3]).xywx, asfloat(r4.xyzx));
                        r4.xyz = asuint((fxo_shader_fxo_precise_13592)).xyz;
                        precise float4 fxo_shader_fxo_precise_13857 = mad(asfloat(r3.zzzz), float4(g_jitteredViewProjMat[2][0], g_jitteredViewProjMat[2][1], g_jitteredViewProjMat[2][2], g_jitteredViewProjMat[2][3]).xywx, asfloat(r4.xyzx));
                        r4.xyz = asuint((fxo_shader_fxo_precise_13857)).xyz;
                        precise float4 fxo_shader_fxo_precise_14122 = asfloat(r4.xyzx) + float4(g_jitteredViewProjMat[3][0], g_jitteredViewProjMat[3][1], g_jitteredViewProjMat[3][2], g_jitteredViewProjMat[3][3]).xywx;
                        r4.xyz = asuint((fxo_shader_fxo_precise_14122)).xyz;
                        precise float4 fxo_shader_fxo_precise_14365 = asfloat(r4.xxyx) / asfloat(r4.zzzz);
                        r0.yz = asuint((fxo_shader_fxo_precise_14365)).yz;
                        precise float4 fxo_shader_fxo_precise_14495 = saturate(mad(asfloat(r0.yzyy), float4(0.5f, -0.5f, 0.0f, 0.0f), float4(0.5f, 0.5f, 0.0f, 0.0f)));
                        r4.xy = asuint((fxo_shader_fxo_precise_14495)).xy;
                        r0.y = asuint((float4(asuint(float4(g_volumetricFogParams.fogStart, g_volumetricFogParams.fogDistance, asfloat(g_volumetricFogParams.fogTextureDepth), asfloat(g_volumetricFogParams.fogEnabled)).zzzz)))).y;
                        precise float4 fxo_shader_fxo_precise_14899 = asfloat(r0.yyyy) * asfloat(r0.xxxx);
                        r0.x = asuint((fxo_shader_fxo_precise_14899)).x;
                        precise float4 fxo_shader_fxo_precise_15027 = asfloat(r0.xxxx) / float4(g_volumetricFogParams.curveCConst, g_volumetricFogParams.curvePConst, 0.0f, 0.0f).xxxx;
                        r0.x = asuint((fxo_shader_fxo_precise_15027)).x;
                        precise float4 fxo_shader_fxo_precise_15232 = asfloat(r0.xxxx) + (1.0f).xxxx;
                        r0.x = asuint((fxo_shader_fxo_precise_15232)).x;
                        r0.x = asuint((log2(asfloat(r0.xxxx)))).x;
                        precise float4 fxo_shader_fxo_precise_15406 = asfloat(r0.xxxx) * float4(g_volumetricFogParams.curveCConst, g_volumetricFogParams.curvePConst, 0.0f, 0.0f).yyyy;
                        r0.x = asuint((fxo_shader_fxo_precise_15406)).x;
                        precise float4 fxo_shader_fxo_precise_15611 = asfloat(r0.xxxx) * (1.0000002f).xxxx;
                        r0.x = asuint((fxo_shader_fxo_precise_15611)).x;
                        precise float4 fxo_shader_fxo_precise_15734 = saturate(asfloat(r0.xxxx) / asfloat(r0.yyyy));
                        r4.z = asuint((fxo_shader_fxo_precise_15734)).z;
                        r4.xyzw = asuint((g_volumetricFogTexture.SampleLevel(SS_FILTER_LINEAR_ADDRESS_CLAMP_shared, asfloat(r4.xyzx).xyz, (0.0f).xxxx.x).xyzw)).xyzw;
                        precise float4 fxo_shader_fxo_precise_16022 = mad(asfloat(r2.xyzx), asfloat(r4.wwww), asfloat(r4.xyzx));
                        r2.xyz = asuint((fxo_shader_fxo_precise_16022)).xyz;
                        precise float4 fxo_shader_fxo_precise_16176 = asfloat(r2.wwww) * asfloat(r4.wwww);
                        r2.w = asuint((fxo_shader_fxo_precise_16176)).w;
                    }
                    r0.x = asuint((asfloat((float4(0.0f, 0.0f, 0.0f, 0.0f) != float4(g_localFogForwardEnable.x, g_localFogForwardEnable.y, g_localFogForwardEnable.z, g_localFogForwardEnable.w).xxxx) ? 0xffffffffu : 0u))).x;
                    precise float4 fxo_shader_fxo_precise_16518 = mad(asfloat(r2.xyzx), float4(g_localFogForwardParams.x, g_localFogForwardParams.y, g_localFogForwardParams.z, g_localFogForwardParams.w).wwww, float4(g_localFogForwardParams.x, g_localFogForwardParams.y, g_localFogForwardParams.z, g_localFogForwardParams.w).xyzx);
                    r4.xyz = asuint((fxo_shader_fxo_precise_16518)).xyz;
                    precise float4 fxo_shader_fxo_precise_16870 = asfloat(r2.wwww) * float4(g_localFogForwardParams.x, g_localFogForwardParams.y, g_localFogForwardParams.z, g_localFogForwardParams.w).wwww;
                    r4.w = asuint((fxo_shader_fxo_precise_16870)).w;
                    o4.xyzw = (asuint(asfloat(r0.xxxx)) != 0u ? asfloat(r4.xyzw) : asfloat(r2.xyzw)).xyzw;
                    o0.xyw = (asfloat(r1.xyxw)).xyw;
                    o3.w = (asfloat(r0.wwww)).w;
                    o5.w = (asfloat(r1.wwww)).w;
                }
                else {
                    r0.z = asuint((asfloat((float4(0.0f, 0.0f, 0.0f, 0.0f) != float4(g_localFogForwardEnable.x, g_localFogForwardEnable.y, g_localFogForwardEnable.z, g_localFogForwardEnable.w).xxxx) ? 0xffffffffu : 0u))).z;
                    precise float4 fxo_shader_fxo_precise_14049 = mad(asfloat(r2.xyzx), float4(g_localFogForwardParams.x, g_localFogForwardParams.y, g_localFogForwardParams.z, g_localFogForwardParams.w).wwww, float4(g_localFogForwardParams.x, g_localFogForwardParams.y, g_localFogForwardParams.z, g_localFogForwardParams.w).xyzx);
                    r4.xyz = asuint((fxo_shader_fxo_precise_14049)).xyz;
                    precise float4 fxo_shader_fxo_precise_14401 = asfloat(r2.wwww) * float4(g_localFogForwardParams.x, g_localFogForwardParams.y, g_localFogForwardParams.z, g_localFogForwardParams.w).wwww;
                    r4.w = asuint((fxo_shader_fxo_precise_14401)).w;
                    o4.xyzw = (asuint(asfloat(r0.zzzz)) != 0u ? asfloat(r4.xyzw) : asfloat(r2.xyzw)).xyzw;
                    o0.xyw = (asfloat(r0.xyxw)).xyw;
                    o3.w = (asfloat(r1.wwww)).w;
                    o5.w = (asfloat(r0.wwww)).w;
                }
            }
        }
    }
    o5.xyz = (asfloat(r3.xyzx)).xyz;
    output.sv_position0 = o0.xyzw;
    output.texcoord0 = o1.xyzw;
    output.texcoord1 = o2.xy;
    output.texcoord2 = o3.xyzw;
    output.texcoord3 = o4.xyzw;
    output.texcoord4 = o5.xyzw;
    return output;
}

PS_OUTPUT fxo_entry1(VS_OUTPUT input, uniform bool fxo_selection0)
{
    PS_OUTPUT output;
    float4 v0 = 0;
    float4 v1 = 0;
    float4 v2 = 0;
    float4 v3 = 0;
    float4 v4 = 0;
    float4 v5 = 0;
    float4 o0 = 0;
    uint4 r0 = 0u;
    uint4 r1 = 0u;
    uint4 r2 = 0u;
    if (fxo_selection0 == true) {
        static const float4 fxo_icb_16[4] =
        {
            asfloat(uint4(1065353216u, 0u, 0u, 0u)),
            asfloat(uint4(0u, 3212836864u, 1065353216u, 0u)),
            asfloat(uint4(3212836864u, 0u, 0u, 0u)),
            asfloat(uint4(0u, 1065353216u, 3212836864u, 0u))
        };
    }
    else {
        static const float4 fxo_icb_17[4] =
        {
            asfloat(uint4(1065353216u, 0u, 0u, 0u)),
            asfloat(uint4(0u, 3212836864u, 1065353216u, 0u)),
            asfloat(uint4(3212836864u, 0u, 0u, 0u)),
            asfloat(uint4(0u, 1065353216u, 3212836864u, 0u))
        };
    }

    v0.xyzw = input.sv_position0;
    v1.xyzw = input.texcoord0;
    v2.xy = input.texcoord1;
    v3.xyzw = input.texcoord2;
    v4.xyzw = input.texcoord3;
    v5.xyzw = input.texcoord4;

    r0.xyzw = asuint((tex2D(distortionSampler, v2.xyxx.xy).xyzw)).xyzw;
    precise float4 fxo_shader_fxo_precise_72 = mad(asfloat(r0.xyxx), v1.zwzz, v1.xyxx);
    r0.xy = asuint((fxo_shader_fxo_precise_72)).xy;
    r0.xyzw = asuint((tex2D(diffuseSampler, asfloat(r0.xyxx).xy).xyzw)).xyzw;
    r0.xyz = asuint((log2(asfloat(r0.xyzx)))).xyz;
    precise float4 fxo_shader_fxo_precise_321 = asfloat(r0.xyzx) * float4(g_gammaCorrection.x, g_gammaCorrection.y, g_gammaCorrection.z, g_gammaCorrection.w).xxxx;
    r0.xyz = asuint((fxo_shader_fxo_precise_321)).xyz;
    r0.xyz = asuint((exp2(asfloat(r0.xyzx)))).xyz;
    precise float4 fxo_shader_fxo_precise_571 = v5.wwww + (-float4(softFactor, fadeMinDistance, fadeMaxDistance, fogAdjustBlend).yyyy);
    r1.x = asuint((fxo_shader_fxo_precise_571)).x;
    precise float4 fxo_shader_fxo_precise_738 = (-float4(softFactor, fadeMinDistance, fadeMaxDistance, fogAdjustBlend).yyyy) + float4(softFactor, fadeMinDistance, fadeMaxDistance, fogAdjustBlend).zzzz;
    r1.y = asuint((fxo_shader_fxo_precise_738)).y;
    precise float4 fxo_shader_fxo_precise_971 = saturate(asfloat(r1.xxxx) / asfloat(r1.yyyy));
    r1.x = asuint((fxo_shader_fxo_precise_971)).x;
    r1.y = asuint((max(float4(softFactor, fadeMinDistance, fadeMaxDistance, fogAdjustBlend).xxxx, (1e-04f).xxxx))).y;
    precise float4 fxo_shader_fxo_precise_1212 = v0.xxxy * float4(g_screen.x, g_screen.y, g_screen.z, g_screen.w).zzzw;
    r1.zw = asuint((fxo_shader_fxo_precise_1212)).zw;
    r2.xyzw = asuint((tex2Dlod(g_hierarchicalZMapSampler, float4(asfloat(r1.zwzz).xy, 0.0f, (0.0f).xxxx.x)).xyzw)).xyzw;
    precise float4 fxo_shader_fxo_precise_1486 = mad(abs(asfloat(r2.xxxx)), float4(g_farNearPlane.x, g_farNearPlane.y, g_farNearPlane.z, g_farNearPlane.w).xxxx, (-v5.wwww));
    r2.x = asuint((fxo_shader_fxo_precise_1486)).x;
    precise float4 fxo_shader_fxo_precise_1692 = float4(1.0f, 1.0f, 1.0f, 1.0f) / asfloat(r1.yyyy);
    r1.y = asuint((fxo_shader_fxo_precise_1692)).y;
    precise float4 fxo_shader_fxo_precise_1820 = saturate(asfloat(r1.yyyy) * asfloat(r2.xxxx));
    r1.y = asuint((fxo_shader_fxo_precise_1820)).y;
    precise float4 fxo_shader_fxo_precise_1948 = saturate(asfloat(r1.xxxx) + float4(alphaFadeAmountFresnel.x, alphaFadeAmountFresnel.y, alphaFadeAmountFresnel.z, alphaFadeAmountFresnel.w).xxxx);
    r1.x = asuint((fxo_shader_fxo_precise_1948)).x;
    precise float4 fxo_shader_fxo_precise_2175 = asfloat(r1.xxxx) * v3.wwww;
    r1.x = asuint((fxo_shader_fxo_precise_2175)).x;
    if (fxo_selection0 == true) {
        precise float4 fxo_shader_fxo_precise_2284 = mad(asfloat(r1.xxxx), asfloat(r1.yyyy), asfloat(r0.wwww));
        r0.w = asuint((fxo_shader_fxo_precise_2284)).w;
        precise float4 fxo_shader_fxo_precise_2424 = asfloat(r0.wwww) + (-1.0f).xxxx;
        r0.w = asuint((fxo_shader_fxo_precise_2424)).w;
        precise float4 fxo_shader_fxo_precise_2536 = saturate(asfloat(r0.wwww) * float4(alphaFadeAmountFresnel.x, alphaFadeAmountFresnel.y, alphaFadeAmountFresnel.z, alphaFadeAmountFresnel.w).yyyy);
        r0.w = asuint((fxo_shader_fxo_precise_2536)).w;
    }
    else {
        precise float4 fxo_shader_fxo_precise_2284 = asfloat(r1.yyyy) * asfloat(r1.xxxx);
        r1.x = asuint((fxo_shader_fxo_precise_2284)).x;
        precise float4 fxo_shader_fxo_precise_2402 = saturate(asfloat(r0.wwww) * asfloat(r1.xxxx));
        r0.w = asuint((fxo_shader_fxo_precise_2402)).w;
    }
    r1.x = asuint((asfloat((asint(float4(g_ditherCoeff, asfloat((g_enableVisTunnel) ? 0xffffffffu : 0u), asfloat(alphaReference), 0.0f).yyyy) != asint((0.0f).xxxx)) ? 0xffffffffu : 0u))).x;
    r1.y = asuint((asfloat((asint(float4(g_visTunnelObjectsParams.opacityPower, g_visTunnelObjectsParams.maxAspectRatio, g_visTunnelObjectsParams.minimumFade, asfloat(g_visTunnelObjectsParams.enabled)).wwww) != asint((0.0f).xxxx)) ? 0xffffffffu : 0u))).y;
    r1.x = (r1.yyyy & r1.xxxx).x;
    if (asuint((asfloat(r1.xxxx)).x) != 0u) {
        if (fxo_selection0 == true) {
            precise float4 fxo_shader_fxo_precise_3287 = v5.xyzx + (-float4(g_lodCameraPos.x, g_lodCameraPos.y, g_lodCameraPos.z, g_lodCameraPos.w).xyzx);
            r2.xyz = asuint((fxo_shader_fxo_precise_3287)).xyz;
        }
        else {
            precise float4 fxo_shader_fxo_precise_3054 = v5.xyzx + (-float4(g_lodCameraPos.x, g_lodCameraPos.y, g_lodCameraPos.z, g_lodCameraPos.w).xyzx);
            r2.xyz = asuint((fxo_shader_fxo_precise_3054)).xyz;
        }
        r1.x = asuint((dot(asfloat(r2.xyzx).xyz, asfloat(r2.xyzx).xyz).xxxx)).x;
        r1.x = asuint((sqrt(asfloat(r1.xxxx)))).x;
        if (fxo_selection0 == true) {
            precise float4 fxo_shader_fxo_precise_3610 = asfloat(r1.xxxx) * float4(g_lodCameraPos.x, g_lodCameraPos.y, g_lodCameraPos.z, g_lodCameraPos.w).wwww;
            r1.x = asuint((fxo_shader_fxo_precise_3610)).x;
            precise float4 fxo_shader_fxo_precise_3803 = saturate(asfloat(r1.xxxx) / float4(g_visTunnelObjectsParams.workingDistance, g_visTunnelObjectsParams.screenSpaceFactor, g_visTunnelObjectsParams.nearConeRadius, g_visTunnelObjectsParams.farConeRadius).xxxx);
            r1.x = asuint((fxo_shader_fxo_precise_3803)).x;
            precise float4 fxo_shader_fxo_precise_4101 = float4(g_screen.x, g_screen.y, g_screen.z, g_screen.w).wwww * float4(g_screen.x, g_screen.y, g_screen.z, g_screen.w).xxxx;
            r1.y = asuint((fxo_shader_fxo_precise_4101)).y;
            precise float4 fxo_shader_fxo_precise_4313 = asfloat(r1.zzzw) / float4(g_DRRParams.x, g_DRRParams.y, g_DRRParams.z, g_DRRParams.w).xxxy;
            r1.zw = asuint((fxo_shader_fxo_precise_4313)).zw;
            precise float4 fxo_shader_fxo_precise_4496 = asfloat(r1.zzzw) + float4(0.0f, 0.0f, -0.5f, -0.5f);
            r1.zw = asuint((fxo_shader_fxo_precise_4496)).zw;
            precise float4 fxo_shader_fxo_precise_4637 = (-asfloat(r1.xxxx)) + (1.0f).xxxx;
            r2.x = asuint((fxo_shader_fxo_precise_4637)).x;
        }
        else {
            precise float4 fxo_shader_fxo_precise_3377 = asfloat(r1.xxxx) * float4(g_lodCameraPos.x, g_lodCameraPos.y, g_lodCameraPos.z, g_lodCameraPos.w).wwww;
            r1.x = asuint((fxo_shader_fxo_precise_3377)).x;
            precise float4 fxo_shader_fxo_precise_3570 = saturate(asfloat(r1.xxxx) / float4(g_visTunnelObjectsParams.workingDistance, g_visTunnelObjectsParams.screenSpaceFactor, g_visTunnelObjectsParams.nearConeRadius, g_visTunnelObjectsParams.farConeRadius).xxxx);
            r1.x = asuint((fxo_shader_fxo_precise_3570)).x;
            precise float4 fxo_shader_fxo_precise_3868 = float4(g_screen.x, g_screen.y, g_screen.z, g_screen.w).wwww * float4(g_screen.x, g_screen.y, g_screen.z, g_screen.w).xxxx;
            r1.y = asuint((fxo_shader_fxo_precise_3868)).y;
            precise float4 fxo_shader_fxo_precise_4080 = asfloat(r1.zzzw) / float4(g_DRRParams.x, g_DRRParams.y, g_DRRParams.z, g_DRRParams.w).xxxy;
            r1.zw = asuint((fxo_shader_fxo_precise_4080)).zw;
            precise float4 fxo_shader_fxo_precise_4263 = asfloat(r1.zzzw) + float4(0.0f, 0.0f, -0.5f, -0.5f);
            r1.zw = asuint((fxo_shader_fxo_precise_4263)).zw;
            precise float4 fxo_shader_fxo_precise_4403 = (-asfloat(r1.xxxx)) + (1.0f).xxxx;
            r2.x = asuint((fxo_shader_fxo_precise_4403)).x;
        }
        r2.x = asuint((log2(asfloat(r2.xxxx)))).x;
        if (fxo_selection0 == true) {
            precise float4 fxo_shader_fxo_precise_4812 = asfloat(r2.xxxx) * float4(g_visTunnelObjectsParams.opacityPower, g_visTunnelObjectsParams.maxAspectRatio, g_visTunnelObjectsParams.minimumFade, asfloat(g_visTunnelObjectsParams.enabled)).xxxx;
            r2.x = asuint((fxo_shader_fxo_precise_4812)).x;
        }
        else {
            precise float4 fxo_shader_fxo_precise_4578 = asfloat(r2.xxxx) * float4(g_visTunnelObjectsParams.opacityPower, g_visTunnelObjectsParams.maxAspectRatio, g_visTunnelObjectsParams.minimumFade, asfloat(g_visTunnelObjectsParams.enabled)).xxxx;
            r2.x = asuint((fxo_shader_fxo_precise_4578)).x;
        }
        r2.x = asuint((exp2(asfloat(r2.xxxx)))).x;
        if (fxo_selection0 == true) {
            precise float4 fxo_shader_fxo_precise_5145 = mad(asfloat(r2.xxxx), float4(g_visTunnelObjectsParams.workingDistance, g_visTunnelObjectsParams.screenSpaceFactor, g_visTunnelObjectsParams.nearConeRadius, g_visTunnelObjectsParams.farConeRadius).zzzz, float4(g_visTunnelObjectsParams.workingDistance, g_visTunnelObjectsParams.screenSpaceFactor, g_visTunnelObjectsParams.nearConeRadius, g_visTunnelObjectsParams.farConeRadius).wwww);
            r2.x = asuint((fxo_shader_fxo_precise_5145)).x;
            precise float4 fxo_shader_fxo_precise_5617 = asfloat(r1.zzwz) / asfloat(r2.xxxx);
            r2.yz = asuint((fxo_shader_fxo_precise_5617)).yz;
        }
        else {
            precise float4 fxo_shader_fxo_precise_4911 = mad(asfloat(r2.xxxx), float4(g_visTunnelObjectsParams.workingDistance, g_visTunnelObjectsParams.screenSpaceFactor, g_visTunnelObjectsParams.nearConeRadius, g_visTunnelObjectsParams.farConeRadius).zzzz, float4(g_visTunnelObjectsParams.workingDistance, g_visTunnelObjectsParams.screenSpaceFactor, g_visTunnelObjectsParams.nearConeRadius, g_visTunnelObjectsParams.farConeRadius).wwww);
            r2.x = asuint((fxo_shader_fxo_precise_4911)).x;
            precise float4 fxo_shader_fxo_precise_5383 = asfloat(r1.zzwz) / asfloat(r2.xxxx);
            r2.yz = asuint((fxo_shader_fxo_precise_5383)).yz;
        }
        r1.y = asuint((min(asfloat(r1.yyyy), float4(g_visTunnelObjectsParams.opacityPower, g_visTunnelObjectsParams.maxAspectRatio, g_visTunnelObjectsParams.minimumFade, asfloat(g_visTunnelObjectsParams.enabled)).yyyy))).y;
        if (fxo_selection0 == true) {
            precise float4 fxo_shader_fxo_precise_5969 = asfloat(r1.yyyy) * asfloat(r2.yyyy);
            r2.x = asuint((fxo_shader_fxo_precise_5969)).x;
            precise float4 fxo_shader_fxo_precise_6095 = asfloat(r2.xxzx) + float4(0.0f, 0.5f, 0.5f, 0.0f);
            r1.yz = asuint((fxo_shader_fxo_precise_6095)).yz;
        }
        else {
            precise float4 fxo_shader_fxo_precise_5735 = asfloat(r1.yyyy) * asfloat(r2.yyyy);
            r2.x = asuint((fxo_shader_fxo_precise_5735)).x;
            precise float4 fxo_shader_fxo_precise_5861 = asfloat(r2.xxzx) + float4(0.0f, 0.5f, 0.5f, 0.0f);
            r1.yz = asuint((fxo_shader_fxo_precise_5861)).yz;
        }
        r2.xyzw = asuint((tex2D(g_visTunnelObjectsSampler, asfloat(r1.yzyy).xy).xyzw)).xyzw;
        r1.y = asuint((log2(asfloat(r2.wwww)))).y;
        if (fxo_selection0 == true) {
            precise float4 fxo_shader_fxo_precise_6381 = asfloat(r1.yyyy) * float4(g_visTunnelObjectsParams.workingDistance, g_visTunnelObjectsParams.screenSpaceFactor, g_visTunnelObjectsParams.nearConeRadius, g_visTunnelObjectsParams.farConeRadius).yyyy;
            r1.y = asuint((fxo_shader_fxo_precise_6381)).y;
        }
        else {
            precise float4 fxo_shader_fxo_precise_6147 = asfloat(r1.yyyy) * float4(g_visTunnelObjectsParams.workingDistance, g_visTunnelObjectsParams.screenSpaceFactor, g_visTunnelObjectsParams.nearConeRadius, g_visTunnelObjectsParams.farConeRadius).yyyy;
            r1.y = asuint((fxo_shader_fxo_precise_6147)).y;
        }
        r1.y = asuint((exp2(asfloat(r1.yyyy)))).y;
        r1.y = asuint((min(asfloat(r1.yyyy), (1.0f).xxxx))).y;
        r1.z = asuint((max(float4(g_visTunnelObjectsParams.opacityPower, g_visTunnelObjectsParams.maxAspectRatio, g_visTunnelObjectsParams.minimumFade, asfloat(g_visTunnelObjectsParams.enabled)).zzzz, (0.1f).xxxx))).z;
        r1.y = asuint((max(asfloat(r1.zzzz), asfloat(r1.yyyy)))).y;
        r1.x = asuint((max(asfloat(r1.xxxx), asfloat(r1.yyyy)))).x;
        if (fxo_selection0 == true) {
            precise float4 fxo_shader_fxo_precise_7138 = float4(g_time.x, g_time.y, g_time.z, g_time.w).zzzz * float4(g_TAAParams2.x, g_TAAParams2.y, g_TAAParams2.z, g_TAAParams2.w).yyyy;
            r1.y = asuint((fxo_shader_fxo_precise_7138)).y;
        }
        else {
            precise float4 fxo_shader_fxo_precise_6904 = float4(g_time.x, g_time.y, g_time.z, g_time.w).zzzz * float4(g_TAAParams2.x, g_TAAParams2.y, g_TAAParams2.z, g_TAAParams2.w).yyyy;
            r1.y = asuint((fxo_shader_fxo_precise_6904)).y;
        }
        r1.z = asuint((asfloat(uint4(asfloat(r1.yyyy))))).z;
        r1.z = (r1.zzzz & (3u).xxxx).z;
        if (fxo_selection0 == true) {
            r1.w = asuint((dot(fxo_icb_16[asuint((asfloat(r1.zzzz)).x)].xyxx.xy, v0.xyxx.xy).xxxx)).w;
            r1.z = asuint((dot(fxo_icb_16[asuint((asfloat(r1.zzzz)).x)].zxzz.xy, v0.xyxx.xy).xxxx)).z;
            precise float4 fxo_shader_fxo_precise_7657 = asfloat(r1.zzzz) * (0.5698403f).xxxx;
            r1.z = asuint((fxo_shader_fxo_precise_7657)).z;
            precise float4 fxo_shader_fxo_precise_7778 = mad(asfloat(r1.wwww), (0.7548777f).xxxx, asfloat(r1.zzzz));
            r1.z = asuint((fxo_shader_fxo_precise_7778)).z;
            precise float4 fxo_shader_fxo_precise_7921 = mad(asfloat(r1.yyyy), (0.41421357f).xxxx, asfloat(r1.zzzz));
            r1.y = asuint((fxo_shader_fxo_precise_7921)).y;
        }
        else {
            r1.w = asuint((dot(fxo_icb_17[asuint((asfloat(r1.zzzz)).x)].xyxx.xy, v0.xyxx.xy).xxxx)).w;
            r1.z = asuint((dot(fxo_icb_17[asuint((asfloat(r1.zzzz)).x)].zxzz.xy, v0.xyxx.xy).xxxx)).z;
            precise float4 fxo_shader_fxo_precise_7423 = asfloat(r1.zzzz) * (0.5698403f).xxxx;
            r1.z = asuint((fxo_shader_fxo_precise_7423)).z;
            precise float4 fxo_shader_fxo_precise_7544 = mad(asfloat(r1.wwww), (0.7548777f).xxxx, asfloat(r1.zzzz));
            r1.z = asuint((fxo_shader_fxo_precise_7544)).z;
            precise float4 fxo_shader_fxo_precise_7687 = mad(asfloat(r1.yyyy), (0.41421357f).xxxx, asfloat(r1.zzzz));
            r1.y = asuint((fxo_shader_fxo_precise_7687)).y;
        }
        r1.y = asuint((frac(asfloat(r1.yyyy)))).y;
        if (fxo_selection0 == true) {
            precise float4 fxo_shader_fxo_precise_8115 = (-asfloat(r1.yyyy)) + asfloat(r1.xxxx);
            r1.x = asuint((fxo_shader_fxo_precise_8115)).x;
        }
        else {
            precise float4 fxo_shader_fxo_precise_7881 = (-asfloat(r1.yyyy)) + asfloat(r1.xxxx);
            r1.x = asuint((fxo_shader_fxo_precise_7881)).x;
        }
        r1.x = asuint((log2(asfloat(r1.xxxx)))).x;
        if (fxo_selection0 == true) {
            precise float4 fxo_shader_fxo_precise_8295 = asfloat(r1.xxxx) * float4(selfIllumLight.x, selfIllumLight.y, selfIllumLight.z, g_visibilityTunnelCompensation).wwww;
            r1.x = asuint((fxo_shader_fxo_precise_8295)).x;
        }
        else {
            precise float4 fxo_shader_fxo_precise_8061 = asfloat(r1.xxxx) * float4(selfIllumLight.x, selfIllumLight.y, selfIllumLight.z, g_visibilityTunnelCompensation).wwww;
            r1.x = asuint((fxo_shader_fxo_precise_8061)).x;
        }
        r1.x = asuint((exp2(asfloat(r1.xxxx)))).x;
        r1.x = asuint((asfloat((asfloat(r1.xxxx) >= (1e-04f).xxxx) ? 0xffffffffu : 0u))).x;
        r1.x = (r1.xxxx & (1065353216u).xxxx).x;
        if (fxo_selection0 == true) {
            precise float4 fxo_shader_fxo_precise_8692 = asfloat(r0.wwww) * asfloat(r1.xxxx);
            o0.w = (fxo_shader_fxo_precise_8692).w;
        }
        else {
            precise float4 fxo_shader_fxo_precise_8458 = asfloat(r0.wwww) * asfloat(r1.xxxx);
            o0.w = (fxo_shader_fxo_precise_8458).w;
        }
    }
    else {
        o0.w = (asfloat(r0.wwww)).w;
    }
    if (fxo_selection0 == true) {
        precise float4 fxo_shader_fxo_precise_8870 = asfloat(r0.xyzx) * v3.xyzx;
        r0.xyz = asuint((fxo_shader_fxo_precise_8870)).xyz;
    }
    else {
        precise float4 fxo_shader_fxo_precise_8636 = asfloat(r0.xyzx) * v3.xyzx;
        r0.xyz = asuint((fxo_shader_fxo_precise_8636)).xyz;
    }
    r0.w = asuint((asuint(float4(asfloat((g_enableEnvMultiplier) ? 0xffffffffu : 0u), 0.0f, 0.0f, 0.0f).xxxx) != 0u ? float4(g_envLumMultipliers.x, g_envLumMultipliers.y, g_envLumMultipliers.z, g_envLumMultipliers.w).xxxx : (1.0f).xxxx)).w;
    if (fxo_selection0 == true) {
        precise float4 fxo_shader_fxo_precise_9224 = asfloat(r0.wwww) * asfloat(r0.xyzx);
        r1.xyz = asuint((fxo_shader_fxo_precise_9224)).xyz;
        precise float4 fxo_shader_fxo_precise_9346 = mad(asfloat(r1.xyzx), v4.wwww, v4.xyzx);
        r2.xyz = asuint((fxo_shader_fxo_precise_9346)).xyz;
    }
    else {
        precise float4 fxo_shader_fxo_precise_8990 = asfloat(r0.wwww) * asfloat(r0.xyzx);
        r1.xyz = asuint((fxo_shader_fxo_precise_8990)).xyz;
        precise float4 fxo_shader_fxo_precise_9112 = mad(asfloat(r1.xyzx), v4.wwww, v4.xyzx);
        r2.xyz = asuint((fxo_shader_fxo_precise_9112)).xyz;
        r1.w = asuint((saturate(float4(softFactor, fadeMinDistance, fadeMaxDistance, fogAdjustBlend).wwww))).w;
        precise float4 fxo_shader_fxo_precise_9346 = (-asfloat(r1.wwww)) + (1.0f).xxxx;
        r1.w = asuint((fxo_shader_fxo_precise_9346)).w;
    }
    if (fxo_selection0 == true) {
        r1.w = asuint((saturate(float4(softFactor, fadeMinDistance, fadeMaxDistance, fogAdjustBlend).wwww))).w;
        precise float4 fxo_shader_fxo_precise_9580 = (-asfloat(r1.wwww)) + (1.0f).xxxx;
        r1.w = asuint((fxo_shader_fxo_precise_9580)).w;
        precise float4 fxo_shader_fxo_precise_9696 = mad((-asfloat(r0.xyzx)), asfloat(r0.wwww), asfloat(r2.xyzx));
        r0.xyz = asuint((fxo_shader_fxo_precise_9696)).xyz;
        precise float4 fxo_shader_fxo_precise_9843 = mad(asfloat(r1.wwww), asfloat(r0.xyzx), asfloat(r1.xyzx));
        o0.xyz = (fxo_shader_fxo_precise_9843).xyz;
    }
    else {
        precise float4 fxo_shader_fxo_precise_9462 = mad((-asfloat(r0.xyzx)), asfloat(r0.wwww), asfloat(r2.xyzx));
        r0.xyz = asuint((fxo_shader_fxo_precise_9462)).xyz;
        precise float4 fxo_shader_fxo_precise_9609 = mad(asfloat(r1.wwww), asfloat(r0.xyzx), asfloat(r1.xyzx));
        o0.xyz = (fxo_shader_fxo_precise_9609).xyz;
    }
    output.sv_target0 = o0.xyzw;
    return output;
}

technique ColorTransparent < int renderType = 0; int channelType = 1; int skinned = 0; int instanced = 0; int dualUV = 0; >
{
    pass Main
    {
        RenderState = RenderState
        {
            BlendEnable = true;
            SrcBlend = ((srcBlend == 1) ? ZERO : ((srcBlend == 2) ? ONE : ((srcBlend == 3) ? SRC_COLOR : ((srcBlend == 4) ? INV_SRC_COLOR : ((srcBlend == 5) ? SRC_ALPHA : ((srcBlend == 6) ? INV_SRC_ALPHA : ((srcBlend == 7) ? DEST_ALPHA : ((srcBlend == 8) ? INV_DEST_ALPHA : ((srcBlend == 9) ? DEST_COLOR : ((srcBlend == 10) ? INV_DEST_COLOR : SRC_ALPHA_SAT))))))))));
            DestBlend = ((destBlend == 1) ? ZERO : ((destBlend == 2) ? ONE : ((destBlend == 3) ? SRC_COLOR : ((destBlend == 4) ? INV_SRC_COLOR : ((destBlend == 5) ? SRC_ALPHA : ((destBlend == 6) ? INV_SRC_ALPHA : ((destBlend == 7) ? DEST_ALPHA : ((destBlend == 8) ? INV_DEST_ALPHA : ((destBlend == 9) ? DEST_COLOR : ((destBlend == 10) ? INV_DEST_COLOR : SRC_ALPHA_SAT))))))))));
            BlendOp = ADD;
            SrcBlendAlpha = ((srcBlend == 1) ? ZERO : ((srcBlend == 2) ? ONE : ((srcBlend == 3) ? SRC_ALPHA : ((srcBlend == 4) ? INV_SRC_ALPHA : ((srcBlend == 5) ? SRC_ALPHA : ((srcBlend == 6) ? INV_SRC_ALPHA : ((srcBlend == 7) ? DEST_ALPHA : ((srcBlend == 8) ? INV_DEST_ALPHA : ((srcBlend == 9) ? DEST_ALPHA : ((srcBlend == 10) ? INV_DEST_ALPHA : SRC_ALPHA_SAT))))))))));
            DestBlendAlpha = ((destBlend == 1) ? ZERO : ((destBlend == 2) ? ONE : ((destBlend == 3) ? SRC_ALPHA : ((destBlend == 4) ? INV_SRC_ALPHA : ((destBlend == 5) ? SRC_ALPHA : ((destBlend == 6) ? INV_SRC_ALPHA : ((destBlend == 7) ? DEST_ALPHA : ((destBlend == 8) ? INV_DEST_ALPHA : ((destBlend == 9) ? DEST_ALPHA : ((destBlend == 10) ? INV_DEST_ALPHA : SRC_ALPHA_SAT))))))))));
            BlendOpAlpha = ADD;
            DepthAccess = READ;
            DepthBias = 0.0;
            SlopeScaledDepthBias = 0.0;
            DepthFunc = ((g_reverseDepthEnable) ? GEQUAL : LEQUAL);
            CullMode = ((doubleSided) ? NONE : CCW);
            FillMode = ((g_useWireFrame) ? WIREFRAME : SOLID);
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

