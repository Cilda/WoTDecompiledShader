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
    if (fxo_selection2 == true) {
        if (fxo_selection1 == true) {
            uint4 r4 = 0u;

            v0.xyzw = input.position0;
            v1.x = asfloat(input.normal0);
            v2.xyzw = input.color0;
            v3.xy = input.texcoord0;

            precise float4 fxo_shader_fxo_precise_0 = float4(1.0f, 1.0f, 1.0f, 1.0f) / float4(g_atlasDescHM.grid.x, g_atlasDescHM.grid.y, g_atlasDescHM.grid.z, g_atlasDescHM.grid.w).zwzz;
            r0.xy = asuint((fxo_shader_fxo_precise_0)).xy;
            precise float4 fxo_shader_fxo_precise_207 = asfloat(r0.xyxx) + float4(-1.0f, -1.0f, 0.0f, 0.0f);
            r0.xy = asuint((fxo_shader_fxo_precise_207)).xy;
            r0.z = asuint((dot(float4(g_world[0][0], g_world[0][1], g_world[0][2], g_world[0][3]).xyzx.xyz, float4(g_world[0][0], g_world[0][1], g_world[0][2], g_world[0][3]).xyzx.xyz).xxxx)).z;
            r1.x = asuint((sqrt(asfloat(r0.zzzz)))).x;
            r2.xz = asuint((v0.xxzx)).xz;
            r2.yw = asuint((float4(0.0f, 1.0f, 0.0f, 1.0f))).yw;
            r1.yw = asuint((float4(g_world[3][0], g_world[3][1], g_world[3][2], g_world[3][3]).xxxz)).yw;
            r3.x = asuint((dot(asfloat(r2.xyxx).xy, asfloat(r1.xyxx).xy).xxxx)).x;
            r0.z = asuint((dot(float4(g_world[2][0], g_world[2][1], g_world[2][2], g_world[2][3]).xyzx.xyz, float4(g_world[2][0], g_world[2][1], g_world[2][2], g_world[2][3]).xyzx.xyz).xxxx)).z;
            r1.z = asuint((sqrt(asfloat(r0.zzzz)))).z;
            r3.z = asuint((dot(asfloat(r2.zwzz).xy, asfloat(r1.zwzz).xy).xxxx)).z;
            r0.zw = asuint((max(asfloat(r3.xxxz), float4(g_atlasDescHM.bound.x, g_atlasDescHM.bound.y, g_atlasDescHM.bound.z, g_atlasDescHM.bound.w).xxxy))).zw;
            r0.zw = asuint((min(asfloat(r0.zzzw), float4(g_atlasDescHM.bound.x, g_atlasDescHM.bound.y, g_atlasDescHM.bound.z, g_atlasDescHM.bound.w).zzzw))).zw;
            precise float4 fxo_shader_fxo_precise_1446 = asfloat(r0.zzzw) + (-float4(g_atlasDescHM.bound.x, g_atlasDescHM.bound.y, g_atlasDescHM.bound.z, g_atlasDescHM.bound.w).xxxy);
            r0.zw = asuint((fxo_shader_fxo_precise_1446)).zw;
            precise float4 fxo_shader_fxo_precise_1656 = asfloat(r0.zzzw) * float4(g_atlasDescHM.grid.x, g_atlasDescHM.grid.y, g_atlasDescHM.grid.z, g_atlasDescHM.grid.w).xxxy;
            r1.yw = asuint((fxo_shader_fxo_precise_1656)).yw;
            r1.yw = asuint((floor(asfloat(r1.yyyw)))).yw;
            r1.yw = asuint((max(asfloat(r1.yyyw), float4(0.0f, 0.0f, 0.0f, 0.0f)))).yw;
            r0.xy = asuint((min(asfloat(r0.xyxx), asfloat(r1.ywyy)))).xy;
            precise float4 fxo_shader_fxo_precise_2055 = asfloat(r0.xxxy) + float4(0.0f, 0.5f, 0.0f, 0.5f);
            r1.yw = asuint((fxo_shader_fxo_precise_2055)).yw;
            precise float4 fxo_shader_fxo_precise_2189 = mad(asfloat(r0.zwzz), float4(g_atlasDescHM.grid.x, g_atlasDescHM.grid.y, g_atlasDescHM.grid.z, g_atlasDescHM.grid.w).xyxx, (-asfloat(r0.xyxx)));
            r0.xy = asuint((fxo_shader_fxo_precise_2189)).xy;
            precise float4 fxo_shader_fxo_precise_2417 = asfloat(r1.yyyw) * float4(g_atlasDescHM.grid.x, g_atlasDescHM.grid.y, g_atlasDescHM.grid.z, g_atlasDescHM.grid.w).zzzw;
            r0.zw = asuint((fxo_shader_fxo_precise_2417)).zw;
            r2.xyzw = asuint((tex2Dlod(atlasIndirectHMSampler, float4(asfloat(r0.zwzz).xy, 0.0f, (0.0f).xxxx.x)).xyzw)).xyzw;
            precise float4 fxo_shader_fxo_precise_2738 = asfloat(r2.xxxx) * float4(g_atlasDescHM.grid.x, g_atlasDescHM.grid.y, g_atlasDescHM.grid.z, g_atlasDescHM.grid.w).zzzz;
            r0.z = asuint((fxo_shader_fxo_precise_2738)).z;
            r4.y = asuint((floor(asfloat(r0.zzzz)))).y;
            precise float4 fxo_shader_fxo_precise_2987 = asfloat(r4.yyyy) / float4(g_atlasDescHM.grid.x, g_atlasDescHM.grid.y, g_atlasDescHM.grid.z, g_atlasDescHM.grid.w).zzzz;
            r0.z = asuint((fxo_shader_fxo_precise_2987)).z;
            precise float4 fxo_shader_fxo_precise_3188 = (-asfloat(r0.zzzz)) + asfloat(r2.xxxx);
            r0.z = asuint((fxo_shader_fxo_precise_3188)).z;
            r4.x = asuint((floor(asfloat(r0.zzzz)))).x;
            precise float4 fxo_shader_fxo_precise_3357 = asfloat(r4.xxxy) + float4(0.0f, 0.0f, 1.0f, 1.0f);
            r0.zw = asuint((fxo_shader_fxo_precise_3357)).zw;
            precise float4 fxo_shader_fxo_precise_3491 = mad(asfloat(r4.xxxy), float4(g_atlasDescHM.tex.x, g_atlasDescHM.tex.y, g_atlasDescHM.tex.z, g_atlasDescHM.tex.w).zzzz, float4(g_atlasDescHM.tex.x, g_atlasDescHM.tex.y, g_atlasDescHM.tex.z, g_atlasDescHM.tex.w).wwww);
            r1.yw = asuint((fxo_shader_fxo_precise_3491)).yw;
        }
        else {
            if (fxo_selection0 == true) {
                uint4 r4 = 0u;

                v0.xyzw = input.position0;
                v1.x = asfloat(input.normal0);
                v2.xyzw = input.color0;
                v3.xy = input.texcoord0;

                precise float4 fxo_shader_fxo_precise_0 = float4(1.0f, 1.0f, 1.0f, 1.0f) / float4(g_atlasDescHM.grid.x, g_atlasDescHM.grid.y, g_atlasDescHM.grid.z, g_atlasDescHM.grid.w).zwzz;
                r0.xy = asuint((fxo_shader_fxo_precise_0)).xy;
                precise float4 fxo_shader_fxo_precise_207 = asfloat(r0.xyxx) + float4(-1.0f, -1.0f, 0.0f, 0.0f);
                r0.xy = asuint((fxo_shader_fxo_precise_207)).xy;
                r0.z = asuint((dot(float4(g_world[0][0], g_world[0][1], g_world[0][2], g_world[0][3]).xyzx.xyz, float4(g_world[0][0], g_world[0][1], g_world[0][2], g_world[0][3]).xyzx.xyz).xxxx)).z;
                r1.x = asuint((sqrt(asfloat(r0.zzzz)))).x;
                r2.xz = asuint((v0.xxzx)).xz;
                r2.yw = asuint((float4(0.0f, 1.0f, 0.0f, 1.0f))).yw;
                r1.yw = asuint((float4(g_world[3][0], g_world[3][1], g_world[3][2], g_world[3][3]).xxxz)).yw;
                r3.x = asuint((dot(asfloat(r2.xyxx).xy, asfloat(r1.xyxx).xy).xxxx)).x;
                r0.z = asuint((dot(float4(g_world[2][0], g_world[2][1], g_world[2][2], g_world[2][3]).xyzx.xyz, float4(g_world[2][0], g_world[2][1], g_world[2][2], g_world[2][3]).xyzx.xyz).xxxx)).z;
                r1.z = asuint((sqrt(asfloat(r0.zzzz)))).z;
                r3.z = asuint((dot(asfloat(r2.zwzz).xy, asfloat(r1.zwzz).xy).xxxx)).z;
                r0.zw = asuint((max(asfloat(r3.xxxz), float4(g_atlasDescHM.bound.x, g_atlasDescHM.bound.y, g_atlasDescHM.bound.z, g_atlasDescHM.bound.w).xxxy))).zw;
                r0.zw = asuint((min(asfloat(r0.zzzw), float4(g_atlasDescHM.bound.x, g_atlasDescHM.bound.y, g_atlasDescHM.bound.z, g_atlasDescHM.bound.w).zzzw))).zw;
                precise float4 fxo_shader_fxo_precise_1446 = asfloat(r0.zzzw) + (-float4(g_atlasDescHM.bound.x, g_atlasDescHM.bound.y, g_atlasDescHM.bound.z, g_atlasDescHM.bound.w).xxxy);
                r0.zw = asuint((fxo_shader_fxo_precise_1446)).zw;
                precise float4 fxo_shader_fxo_precise_1656 = asfloat(r0.zzzw) * float4(g_atlasDescHM.grid.x, g_atlasDescHM.grid.y, g_atlasDescHM.grid.z, g_atlasDescHM.grid.w).xxxy;
                r1.yw = asuint((fxo_shader_fxo_precise_1656)).yw;
                r1.yw = asuint((floor(asfloat(r1.yyyw)))).yw;
                r1.yw = asuint((max(asfloat(r1.yyyw), float4(0.0f, 0.0f, 0.0f, 0.0f)))).yw;
                r0.xy = asuint((min(asfloat(r0.xyxx), asfloat(r1.ywyy)))).xy;
                precise float4 fxo_shader_fxo_precise_2055 = asfloat(r0.xxxy) + float4(0.0f, 0.5f, 0.0f, 0.5f);
                r1.yw = asuint((fxo_shader_fxo_precise_2055)).yw;
                precise float4 fxo_shader_fxo_precise_2189 = mad(asfloat(r0.zwzz), float4(g_atlasDescHM.grid.x, g_atlasDescHM.grid.y, g_atlasDescHM.grid.z, g_atlasDescHM.grid.w).xyxx, (-asfloat(r0.xyxx)));
                r0.xy = asuint((fxo_shader_fxo_precise_2189)).xy;
                precise float4 fxo_shader_fxo_precise_2417 = asfloat(r1.yyyw) * float4(g_atlasDescHM.grid.x, g_atlasDescHM.grid.y, g_atlasDescHM.grid.z, g_atlasDescHM.grid.w).zzzw;
                r0.zw = asuint((fxo_shader_fxo_precise_2417)).zw;
                r2.xyzw = asuint((tex2Dlod(atlasIndirectHMSampler, float4(asfloat(r0.zwzz).xy, 0.0f, (0.0f).xxxx.x)).xyzw)).xyzw;
                precise float4 fxo_shader_fxo_precise_2738 = asfloat(r2.xxxx) * float4(g_atlasDescHM.grid.x, g_atlasDescHM.grid.y, g_atlasDescHM.grid.z, g_atlasDescHM.grid.w).zzzz;
                r0.z = asuint((fxo_shader_fxo_precise_2738)).z;
                r4.y = asuint((floor(asfloat(r0.zzzz)))).y;
                precise float4 fxo_shader_fxo_precise_2987 = asfloat(r4.yyyy) / float4(g_atlasDescHM.grid.x, g_atlasDescHM.grid.y, g_atlasDescHM.grid.z, g_atlasDescHM.grid.w).zzzz;
                r0.z = asuint((fxo_shader_fxo_precise_2987)).z;
                precise float4 fxo_shader_fxo_precise_3188 = (-asfloat(r0.zzzz)) + asfloat(r2.xxxx);
                r0.z = asuint((fxo_shader_fxo_precise_3188)).z;
                r4.x = asuint((floor(asfloat(r0.zzzz)))).x;
                precise float4 fxo_shader_fxo_precise_3357 = asfloat(r4.xxxy) + float4(0.0f, 0.0f, 1.0f, 1.0f);
                r0.zw = asuint((fxo_shader_fxo_precise_3357)).zw;
                precise float4 fxo_shader_fxo_precise_3491 = mad(asfloat(r4.xxxy), float4(g_atlasDescHM.tex.x, g_atlasDescHM.tex.y, g_atlasDescHM.tex.z, g_atlasDescHM.tex.w).zzzz, float4(g_atlasDescHM.tex.x, g_atlasDescHM.tex.y, g_atlasDescHM.tex.z, g_atlasDescHM.tex.w).wwww);
                r1.yw = asuint((fxo_shader_fxo_precise_3491)).yw;
            }
        }
    }
    else {
        if (fxo_selection1 == true) {
            uint4 r4 = 0u;

            v0.xyzw = input.position0;
            v1.x = asfloat(input.normal0);
            v2.xyzw = input.color0;
            v3.xy = input.texcoord0;

            r0.x = asuint((v0.zzzz)).x;
            r0.y = asuint(((1.0f).xxxx)).y;
            r1.y = asuint((float4(g_world[3][0], g_world[3][1], g_world[3][2], g_world[3][3]).zzzz)).y;
            r0.z = asuint((dot(float4(g_world[2][0], g_world[2][1], g_world[2][2], g_world[2][3]).xyzx.xyz, float4(g_world[2][0], g_world[2][1], g_world[2][2], g_world[2][3]).xyzx.xyz).xxxx)).z;
            r1.x = asuint((sqrt(asfloat(r0.zzzz)))).x;
            r0.z = asuint((dot(asfloat(r0.xyxx).xy, asfloat(r1.xyxx).xy).xxxx)).z;
            r0.w = asuint((dot(float4(g_world[1][0], g_world[1][1], g_world[1][2], g_world[1][3]).xyzx.xyz, float4(g_world[1][0], g_world[1][1], g_world[1][2], g_world[1][3]).xyzx.xyz).xxxx)).w;
            r2.z = asuint((sqrt(asfloat(r0.wwww)))).z;
            r3.xz = asuint((v0.xxyx)).xz;
            r3.yw = asuint((float4(0.0f, 1.0f, 0.0f, 1.0f))).yw;
            r2.yw = asuint((float4(g_world[3][0], g_world[3][1], g_world[3][2], g_world[3][3]).xxxy)).yw;
            r0.y = asuint((dot(asfloat(r3.zwzz).xy, asfloat(r2.zwzz).xy).xxxx)).y;
            precise float4 fxo_shader_fxo_precise_966 = asfloat(r0.yyyy) * float4(g_viewProjMat[1][0], g_viewProjMat[1][1], g_viewProjMat[1][2], g_viewProjMat[1][3]).xyzw;
            r4.xyzw = asuint((fxo_shader_fxo_precise_966)).xyzw;
            r0.w = asuint((dot(float4(g_world[0][0], g_world[0][1], g_world[0][2], g_world[0][3]).xyzx.xyz, float4(g_world[0][0], g_world[0][1], g_world[0][2], g_world[0][3]).xyzx.xyz).xxxx)).w;
            r2.x = asuint((sqrt(asfloat(r0.wwww)))).x;
            r0.x = asuint((dot(asfloat(r3.xyxx).xy, asfloat(r2.xyxx).xy).xxxx)).x;
            precise float4 fxo_shader_fxo_precise_1476 = mad(asfloat(r0.xxxx), float4(g_viewProjMat[0][0], g_viewProjMat[0][1], g_viewProjMat[0][2], g_viewProjMat[0][3]).xyzw, asfloat(r4.xyzw));
            r3.xyzw = asuint((fxo_shader_fxo_precise_1476)).xyzw;
        }
        else {
            if (fxo_selection0 == true) {
                uint4 r4 = 0u;

                v0.xyzw = input.position0;
                v1.x = asfloat(input.normal0);
                v2.xyzw = input.color0;
                v3.xy = input.texcoord0;

                r0.x = asuint((v0.zzzz)).x;
                r0.y = asuint(((1.0f).xxxx)).y;
                r1.y = asuint((float4(g_world[3][0], g_world[3][1], g_world[3][2], g_world[3][3]).zzzz)).y;
                r0.z = asuint((dot(float4(g_world[2][0], g_world[2][1], g_world[2][2], g_world[2][3]).xyzx.xyz, float4(g_world[2][0], g_world[2][1], g_world[2][2], g_world[2][3]).xyzx.xyz).xxxx)).z;
                r1.x = asuint((sqrt(asfloat(r0.zzzz)))).x;
                r0.z = asuint((dot(asfloat(r0.xyxx).xy, asfloat(r1.xyxx).xy).xxxx)).z;
                r0.w = asuint((dot(float4(g_world[1][0], g_world[1][1], g_world[1][2], g_world[1][3]).xyzx.xyz, float4(g_world[1][0], g_world[1][1], g_world[1][2], g_world[1][3]).xyzx.xyz).xxxx)).w;
                r2.z = asuint((sqrt(asfloat(r0.wwww)))).z;
                r3.xz = asuint((v0.xxyx)).xz;
                r3.yw = asuint((float4(0.0f, 1.0f, 0.0f, 1.0f))).yw;
                r2.yw = asuint((float4(g_world[3][0], g_world[3][1], g_world[3][2], g_world[3][3]).xxxy)).yw;
                r0.y = asuint((dot(asfloat(r3.zwzz).xy, asfloat(r2.zwzz).xy).xxxx)).y;
                precise float4 fxo_shader_fxo_precise_966 = asfloat(r0.yyyy) * float4(g_viewProjMat[1][0], g_viewProjMat[1][1], g_viewProjMat[1][2], g_viewProjMat[1][3]).xyzw;
                r4.xyzw = asuint((fxo_shader_fxo_precise_966)).xyzw;
                r0.w = asuint((dot(float4(g_world[0][0], g_world[0][1], g_world[0][2], g_world[0][3]).xyzx.xyz, float4(g_world[0][0], g_world[0][1], g_world[0][2], g_world[0][3]).xyzx.xyz).xxxx)).w;
                r2.x = asuint((sqrt(asfloat(r0.wwww)))).x;
                r0.x = asuint((dot(asfloat(r3.xyxx).xy, asfloat(r2.xyxx).xy).xxxx)).x;
                precise float4 fxo_shader_fxo_precise_1476 = mad(asfloat(r0.xxxx), float4(g_viewProjMat[0][0], g_viewProjMat[0][1], g_viewProjMat[0][2], g_viewProjMat[0][3]).xyzw, asfloat(r4.xyzw));
                r3.xyzw = asuint((fxo_shader_fxo_precise_1476)).xyzw;
            }
        }
    }
    if (fxo_selection3 == true) {
        if (fxo_selection2 == true) {
            if (fxo_selection1 == true) {
                if (fxo_selection0 == true) {
                    precise float4 fxo_shader_fxo_precise_3791 = asfloat(r1.yyyw) + float4(0.0f, 0.5f, 0.0f, 0.5f);
                    r1.yw = asuint((fxo_shader_fxo_precise_3791)).yw;
                    precise float4 fxo_shader_fxo_precise_3925 = asfloat(r1.yyyw) * float4(g_atlasDescHM.tex.x, g_atlasDescHM.tex.y, g_atlasDescHM.tex.z, g_atlasDescHM.tex.w).xxxy;
                    r1.yw = asuint((fxo_shader_fxo_precise_3925)).yw;
                    precise float4 fxo_shader_fxo_precise_4124 = mad(asfloat(r0.zzzw), float4(g_atlasDescHM.tex.x, g_atlasDescHM.tex.y, g_atlasDescHM.tex.z, g_atlasDescHM.tex.w).zzzz, (-float4(g_atlasDescHM.tex.x, g_atlasDescHM.tex.y, g_atlasDescHM.tex.z, g_atlasDescHM.tex.w).wwww));
                    r0.zw = asuint((fxo_shader_fxo_precise_4124)).zw;
                    precise float4 fxo_shader_fxo_precise_4427 = asfloat(r0.zzzw) + float4(0.0f, 0.0f, -0.5f, -0.5f);
                    r0.zw = asuint((fxo_shader_fxo_precise_4427)).zw;
                    precise float4 fxo_shader_fxo_precise_4561 = mad(asfloat(r0.zzzw), float4(g_atlasDescHM.tex.x, g_atlasDescHM.tex.y, g_atlasDescHM.tex.z, g_atlasDescHM.tex.w).xxxy, (-asfloat(r1.yyyw)));
                    r0.zw = asuint((fxo_shader_fxo_precise_4561)).zw;
                    precise float4 fxo_shader_fxo_precise_4785 = mad(asfloat(r0.xyxx), asfloat(r0.zwzz), asfloat(r1.ywyy));
                    r0.xy = asuint((fxo_shader_fxo_precise_4785)).xy;
                    r0.xyzw = asuint((tex2Dlod(atlasTilesHMSampler, float4(asfloat(r0.xyxx).xy, 0.0f, (0.0f).xxxx.x)).xyzw)).xyzw;
                    precise float4 fxo_shader_fxo_precise_5042 = float4(g_world[3][0], g_world[3][1], g_world[3][2], g_world[3][3]).yyyy + float4(g_snapMinHeight, g_snapMaxHeight, 0.0f, 0.0f).xxyx;
                    r0.yz = asuint((fxo_shader_fxo_precise_5042)).yz;
                    r0.x = asuint((max(asfloat(r0.yyyy), asfloat(r0.xxxx)))).x;
                    r0.y = asuint((min(asfloat(r0.zzzz), asfloat(r0.xxxx)))).y;
                    r2.x = asuint((v0.yyyy)).x;
                    r2.y = asuint(((1.0f).xxxx)).y;
                    r0.z = asuint((dot(float4(g_world[1][0], g_world[1][1], g_world[1][2], g_world[1][3]).xyzx.xyz, float4(g_world[1][0], g_world[1][1], g_world[1][2], g_world[1][3]).xyzx.xyz).xxxx)).z;
                    r0.x = asuint((sqrt(asfloat(r0.zzzz)))).x;
                    r3.y = asuint((dot(asfloat(r2.xyxx).xy, asfloat(r0.xyxx).xy).xxxx)).y;
                    precise float4 fxo_shader_fxo_precise_5763 = asfloat(r3.yyyy) * float4(g_viewProjMat[1][0], g_viewProjMat[1][1], g_viewProjMat[1][2], g_viewProjMat[1][3]).xyzw;
                    r2.xyzw = asuint((fxo_shader_fxo_precise_5763)).xyzw;
                    precise float4 fxo_shader_fxo_precise_5966 = mad(asfloat(r3.xxxx), float4(g_viewProjMat[0][0], g_viewProjMat[0][1], g_viewProjMat[0][2], g_viewProjMat[0][3]).xyzw, asfloat(r2.xyzw));
                    r2.xyzw = asuint((fxo_shader_fxo_precise_5966)).xyzw;
                    precise float4 fxo_shader_fxo_precise_6191 = mad(asfloat(r3.zzzz), float4(g_viewProjMat[2][0], g_viewProjMat[2][1], g_viewProjMat[2][2], g_viewProjMat[2][3]).xyzw, asfloat(r2.xyzw));
                    r2.xyzw = asuint((fxo_shader_fxo_precise_6191)).xyzw;
                    precise float4 fxo_shader_fxo_precise_6416 = asfloat(r2.xyzw) + float4(g_viewProjMat[3][0], g_viewProjMat[3][1], g_viewProjMat[3][2], g_viewProjMat[3][3]).xyzw;
                    r2.xyzw = asuint((fxo_shader_fxo_precise_6416)).xyzw;
                    precise float4 fxo_shader_fxo_precise_6619 = asfloat(r2.zzzz) + (-float4(diffuseUVSpeedAlphaOffset.x, diffuseUVSpeedAlphaOffset.y, diffuseUVSpeedAlphaOffset.z, diffuseUVSpeedAlphaOffset.w).wwww);
                    o0.z = (fxo_shader_fxo_precise_6619).z;
                    o0.xyw = (asfloat(r2.xyxw)).xyw;
                    o5.w = (asfloat(r2.wwww)).w;
                    r0.y = (asuint(v1.xxxx) >> ((8u).xxxx & 31u)).y;
                    r0.z = (asuint(v1.xxxx) >> ((16u).xxxx & 31u)).z;
                    r0.yz = (r0.yyzy & uint4(0u, 255u, 255u, 0u)).yz;
                    r2.yz = asuint((float4(r0.yyzy))).yz;
                    r0.y = (asuint(v1.xxxx) & (255u).xxxx).y;
                    r2.x = asuint((float4(r0.yyyy))).x;
                    precise float4 fxo_shader_fxo_precise_7202 = mad(asfloat(r2.xxyz), float4(0.0f, 0.007874016f, 0.007874016f, 0.007874016f), float4(0.0f, -1.0f, -1.0f, -1.0f));
                    r0.yzw = asuint((fxo_shader_fxo_precise_7202)).yzw;
                    precise float4 fxo_shader_fxo_precise_7374 = asfloat(r1.zzzx) * asfloat(r0.wwwy);
                    r1.zw = asuint((fxo_shader_fxo_precise_7374)).zw;
                    precise float4 fxo_shader_fxo_precise_7494 = asfloat(r0.xxxx) * asfloat(r0.zzzz);
                    r1.y = asuint((fxo_shader_fxo_precise_7494)).y;
                    r0.x = asuint((dot(asfloat(r1.yzwy).xyz, asfloat(r1.yzwy).xyz).xxxx)).x;
                    r0.x = asuint((rsqrt(asfloat(r0.xxxx)))).x;
                    precise float4 fxo_shader_fxo_precise_7737 = asfloat(r0.xxxx) * asfloat(r1.yyzw);
                    r0.yzw = asuint((fxo_shader_fxo_precise_7737)).yzw;
                    precise float4 fxo_shader_fxo_precise_7859 = (-asfloat(r3.xyzx)) + float4(g_cameraPos.x, g_cameraPos.y, g_cameraPos.z, g_cameraPos.w).xyzx;
                    r1.xyz = asuint((fxo_shader_fxo_precise_7859)).xyz;
                    r1.w = asuint((dot(asfloat(r1.xyzx).xyz, asfloat(r1.xyzx).xyz).xxxx)).w;
                    r1.w = asuint((rsqrt(asfloat(r1.wwww)))).w;
                    precise float4 fxo_shader_fxo_precise_8164 = asfloat(r1.wwww) * asfloat(r1.xyzx);
                    r1.xyz = asuint((fxo_shader_fxo_precise_8164)).xyz;
                    r1.x = asuint((dot(asfloat(r1.yzxy).xyz, asfloat(r0.yzwy).xyz).xxxx)).x;
                    precise float4 fxo_shader_fxo_precise_8363 = (-abs(asfloat(r1.xxxx))) + (1.0f).xxxx;
                    r1.x = asuint((fxo_shader_fxo_precise_8363)).x;
                    r1.x = asuint((log2(asfloat(r1.xxxx)))).x;
                    precise float4 fxo_shader_fxo_precise_8531 = asfloat(r1.xxxx) * float4(alphaFadeAmountFresnel.x, alphaFadeAmountFresnel.y, alphaFadeAmountFresnel.z, alphaFadeAmountFresnel.w).zzzz;
                    r1.x = asuint((fxo_shader_fxo_precise_8531)).x;
                    r1.x = asuint((exp2(asfloat(r1.xxxx)))).x;
                    precise float4 fxo_shader_fxo_precise_8795 = (-v2.xyzx) + float4(FreshnelColor.x, FreshnelColor.y, FreshnelColor.z, FreshnelColor.w).xyzx;
                    r2.xyz = asuint((fxo_shader_fxo_precise_8795)).xyz;
                    precise float4 fxo_shader_fxo_precise_8974 = mad((-v2.wwww), float4(alphaFadeAmountFresnel.x, alphaFadeAmountFresnel.y, alphaFadeAmountFresnel.z, alphaFadeAmountFresnel.w).wwww, (-v2.wwww));
                    r2.w = asuint((fxo_shader_fxo_precise_8974)).w;
                    precise float4 fxo_shader_fxo_precise_9201 = mad(asfloat(r1.xxxx), asfloat(r2.xyzw), v2.xyzw);
                    r1.xyzw = asuint((fxo_shader_fxo_precise_9201)).xyzw;
                    precise float4 fxo_shader_fxo_precise_9338 = (-asfloat(r1.wwww)) + float4(diffuseUVSpeedAlphaOffset.x, diffuseUVSpeedAlphaOffset.y, diffuseUVSpeedAlphaOffset.z, diffuseUVSpeedAlphaOffset.w).zzzz;
                    r2.x = asuint((fxo_shader_fxo_precise_9338)).x;
                    precise float4 fxo_shader_fxo_precise_9570 = abs(asfloat(r2.xxxx)) * float4(distortion_UV_Speed_Amount.x, distortion_UV_Speed_Amount.y, distortion_UV_Speed_Amount.z, distortion_UV_Speed_Amount.w).zwzz;
                    r2.xy = asuint((fxo_shader_fxo_precise_9570)).xy;
                    precise float4 fxo_shader_fxo_precise_9810 = mad(float4(g_time.x, g_time.y, g_time.z, g_time.w).xxxx, float4(diffuseUVSpeedAlphaOffset.x, diffuseUVSpeedAlphaOffset.y, diffuseUVSpeedAlphaOffset.z, diffuseUVSpeedAlphaOffset.w).xxxy, v3.xxxy);
                    r2.zw = asuint((fxo_shader_fxo_precise_9810)).zw;
                    precise float4 fxo_shader_fxo_precise_10089 = mad(asfloat(r2.xyxx), float4(0.5f, 0.5f, 0.0f, 0.0f), asfloat(r2.zwzz));
                    o1.xy = (fxo_shader_fxo_precise_10089).xy;
                    o1.zw = ((-asfloat(r2.xxxy))).zw;
                    precise float4 fxo_shader_fxo_precise_10277 = mad(float4(g_time.x, g_time.y, g_time.z, g_time.w).xxxx, float4(distortion_UV_Speed_Amount.x, distortion_UV_Speed_Amount.y, distortion_UV_Speed_Amount.z, distortion_UV_Speed_Amount.w).xyxx, v3.xyxx);
                    o2.xy = (fxo_shader_fxo_precise_10277).xy;
                    r0.x = asuint(((1.0f).xxxx)).x;
                    r2.x = asuint((dot(float4(g_sh9[0].x, g_sh9[0].y, g_sh9[0].z, g_sh9[0].w).xyzw.xyzw, asfloat(r0.xyzw).xyzw).xxxx)).x;
                    r2.y = asuint((dot(float4(g_sh9[1].x, g_sh9[1].y, g_sh9[1].z, g_sh9[1].w).xyzw.xyzw, asfloat(r0.xyzw).xyzw).xxxx)).y;
                    r2.z = asuint((dot(float4(g_sh9[2].x, g_sh9[2].y, g_sh9[2].z, g_sh9[2].w).xyzw.xyzw, asfloat(r0.xyzw).xyzw).xxxx)).z;
                    r0.xyz = asuint((max(asfloat(r2.xyzx), float4(1e-04f, 1e-04f, 1e-04f, 0.0f)))).xyz;
                    precise float4 fxo_shader_fxo_precise_11038 = asfloat(r0.xyzx) * float4(lightMultipliers.x, lightMultipliers.y, lightMultipliers.z, lightMultipliers.w).zzzz;
                    r0.xyz = asuint((fxo_shader_fxo_precise_11038)).xyz;
                    precise float4 fxo_shader_fxo_precise_11237 = mad(float4(lightMultipliers.x, lightMultipliers.y, lightMultipliers.z, lightMultipliers.w).yyyy, float4(g_sunLight.m_color.x, g_sunLight.m_color.y, g_sunLight.m_color.z, g_sunLight.m_color.w).xyzx, asfloat(r0.xyzx));
                    r0.xyz = asuint((fxo_shader_fxo_precise_11237)).xyz;
                    precise float4 fxo_shader_fxo_precise_11541 = asfloat(r0.xyzx) + float4(selfIllumLight.x, selfIllumLight.y, selfIllumLight.z, g_visibilityTunnelCompensation).xyzx;
                    r0.xyz = asuint((fxo_shader_fxo_precise_11541)).xyz;
                    precise float4 fxo_shader_fxo_precise_11746 = asfloat(r0.xyzx) * asfloat(r1.xyzx);
                    r1.xyz = asuint((fxo_shader_fxo_precise_11746)).xyz;
                    precise float4 fxo_shader_fxo_precise_11870 = asfloat(r1.xyzw) * float4(TintlColor.x, TintlColor.y, TintlColor.z, TintlColor.w).xyzw;
                    o3.xyzw = (fxo_shader_fxo_precise_11870).xyzw;
                    precise float4 fxo_shader_fxo_precise_12039 = mad((-asfloat(r3.yyyy)), (0.001f).xxxx, float4(g_fogParams.m_scatterStartEnabled.x, g_fogParams.m_scatterStartEnabled.y, g_fogParams.m_scatterStartEnabled.z, g_fogParams.m_scatterStartEnabled.w).zzzz);
                    r0.x = asuint((fxo_shader_fxo_precise_12039)).x;
                    precise float4 fxo_shader_fxo_precise_12322 = saturate(asfloat(r0.xxxx) * float4(g_fogParams.m_scatterStartEnabled.x, g_fogParams.m_scatterStartEnabled.y, g_fogParams.m_scatterStartEnabled.z, g_fogParams.m_scatterStartEnabled.w).wwww);
                    r0.x = asuint((fxo_shader_fxo_precise_12322)).x;
                    precise float4 fxo_shader_fxo_precise_12595 = asfloat(r3.xzxz) + (-float4(g_fogParams.m_innerBB.x, g_fogParams.m_innerBB.y, g_fogParams.m_innerBB.z, g_fogParams.m_innerBB.w).xyzw);
                    r1.xyzw = asuint((fxo_shader_fxo_precise_12595)).xyzw;
                    precise float4 fxo_shader_fxo_precise_12819 = saturate(asfloat(r1.xyzw) * float4(g_fogParams.m_outerBB.x, g_fogParams.m_outerBB.y, g_fogParams.m_outerBB.z, g_fogParams.m_outerBB.w).xyzw);
                    r1.xyzw = asuint((fxo_shader_fxo_precise_12819)).xyzw;
                    r0.yz = asuint((max(asfloat(r1.yywy), asfloat(r1.xxzx)))).yz;
                }
                else {
                    precise float4 fxo_shader_fxo_precise_3791 = asfloat(r1.yyyw) + float4(0.0f, 0.5f, 0.0f, 0.5f);
                    r1.yw = asuint((fxo_shader_fxo_precise_3791)).yw;
                    precise float4 fxo_shader_fxo_precise_3925 = asfloat(r1.yyyw) * float4(g_atlasDescHM.tex.x, g_atlasDescHM.tex.y, g_atlasDescHM.tex.z, g_atlasDescHM.tex.w).xxxy;
                    r1.yw = asuint((fxo_shader_fxo_precise_3925)).yw;
                    precise float4 fxo_shader_fxo_precise_4124 = mad(asfloat(r0.zzzw), float4(g_atlasDescHM.tex.x, g_atlasDescHM.tex.y, g_atlasDescHM.tex.z, g_atlasDescHM.tex.w).zzzz, (-float4(g_atlasDescHM.tex.x, g_atlasDescHM.tex.y, g_atlasDescHM.tex.z, g_atlasDescHM.tex.w).wwww));
                    r0.zw = asuint((fxo_shader_fxo_precise_4124)).zw;
                    precise float4 fxo_shader_fxo_precise_4427 = asfloat(r0.zzzw) + float4(0.0f, 0.0f, -0.5f, -0.5f);
                    r0.zw = asuint((fxo_shader_fxo_precise_4427)).zw;
                    precise float4 fxo_shader_fxo_precise_4561 = mad(asfloat(r0.zzzw), float4(g_atlasDescHM.tex.x, g_atlasDescHM.tex.y, g_atlasDescHM.tex.z, g_atlasDescHM.tex.w).xxxy, (-asfloat(r1.yyyw)));
                    r0.zw = asuint((fxo_shader_fxo_precise_4561)).zw;
                    precise float4 fxo_shader_fxo_precise_4785 = mad(asfloat(r0.xyxx), asfloat(r0.zwzz), asfloat(r1.ywyy));
                    r0.xy = asuint((fxo_shader_fxo_precise_4785)).xy;
                    r0.xyzw = asuint((tex2Dlod(atlasTilesHMSampler, float4(asfloat(r0.xyxx).xy, 0.0f, (0.0f).xxxx.x)).xyzw)).xyzw;
                    precise float4 fxo_shader_fxo_precise_5042 = float4(g_world[3][0], g_world[3][1], g_world[3][2], g_world[3][3]).yyyy + float4(g_snapMinHeight, g_snapMaxHeight, 0.0f, 0.0f).xxyx;
                    r0.yz = asuint((fxo_shader_fxo_precise_5042)).yz;
                    r0.x = asuint((max(asfloat(r0.yyyy), asfloat(r0.xxxx)))).x;
                    r0.y = asuint((min(asfloat(r0.zzzz), asfloat(r0.xxxx)))).y;
                    r2.x = asuint((v0.yyyy)).x;
                    r2.y = asuint(((1.0f).xxxx)).y;
                    r0.z = asuint((dot(float4(g_world[1][0], g_world[1][1], g_world[1][2], g_world[1][3]).xyzx.xyz, float4(g_world[1][0], g_world[1][1], g_world[1][2], g_world[1][3]).xyzx.xyz).xxxx)).z;
                    r0.x = asuint((sqrt(asfloat(r0.zzzz)))).x;
                    r3.y = asuint((dot(asfloat(r2.xyxx).xy, asfloat(r0.xyxx).xy).xxxx)).y;
                    precise float4 fxo_shader_fxo_precise_5763 = asfloat(r3.yyyy) * float4(g_viewProjMat[1][0], g_viewProjMat[1][1], g_viewProjMat[1][2], g_viewProjMat[1][3]).xyzw;
                    r2.xyzw = asuint((fxo_shader_fxo_precise_5763)).xyzw;
                    precise float4 fxo_shader_fxo_precise_5966 = mad(asfloat(r3.xxxx), float4(g_viewProjMat[0][0], g_viewProjMat[0][1], g_viewProjMat[0][2], g_viewProjMat[0][3]).xyzw, asfloat(r2.xyzw));
                    r2.xyzw = asuint((fxo_shader_fxo_precise_5966)).xyzw;
                    precise float4 fxo_shader_fxo_precise_6191 = mad(asfloat(r3.zzzz), float4(g_viewProjMat[2][0], g_viewProjMat[2][1], g_viewProjMat[2][2], g_viewProjMat[2][3]).xyzw, asfloat(r2.xyzw));
                    r2.xyzw = asuint((fxo_shader_fxo_precise_6191)).xyzw;
                    precise float4 fxo_shader_fxo_precise_6416 = asfloat(r2.xyzw) + float4(g_viewProjMat[3][0], g_viewProjMat[3][1], g_viewProjMat[3][2], g_viewProjMat[3][3]).xyzw;
                    r2.xyzw = asuint((fxo_shader_fxo_precise_6416)).xyzw;
                    precise float4 fxo_shader_fxo_precise_6619 = asfloat(r2.zzzz) + (-float4(diffuseUVSpeedAlphaOffset.x, diffuseUVSpeedAlphaOffset.y, diffuseUVSpeedAlphaOffset.z, diffuseUVSpeedAlphaOffset.w).wwww);
                    o0.z = (fxo_shader_fxo_precise_6619).z;
                    o0.xyw = (asfloat(r2.xyxw)).xyw;
                    o5.w = (asfloat(r2.wwww)).w;
                    precise float4 fxo_shader_fxo_precise_6913 = mad(float4(g_time.x, g_time.y, g_time.z, g_time.w).xxxx, float4(diffuseUVSpeedAlphaOffset.x, diffuseUVSpeedAlphaOffset.y, diffuseUVSpeedAlphaOffset.z, diffuseUVSpeedAlphaOffset.w).xxyx, v3.xxyx);
                    r0.yz = asuint((fxo_shader_fxo_precise_6913)).yz;
                    precise float4 fxo_shader_fxo_precise_7192 = (-v2.wwww) + float4(diffuseUVSpeedAlphaOffset.x, diffuseUVSpeedAlphaOffset.y, diffuseUVSpeedAlphaOffset.z, diffuseUVSpeedAlphaOffset.w).zzzz;
                    r0.w = asuint((fxo_shader_fxo_precise_7192)).w;
                    precise float4 fxo_shader_fxo_precise_7415 = abs(asfloat(r0.wwww)) * float4(distortion_UV_Speed_Amount.x, distortion_UV_Speed_Amount.y, distortion_UV_Speed_Amount.z, distortion_UV_Speed_Amount.w).zzzw;
                    r1.yw = asuint((fxo_shader_fxo_precise_7415)).yw;
                    precise float4 fxo_shader_fxo_precise_7655 = mad(asfloat(r1.ywyy), float4(0.5f, 0.5f, 0.0f, 0.0f), asfloat(r0.yzyy));
                    o1.xy = (fxo_shader_fxo_precise_7655).xy;
                    o1.zw = ((-asfloat(r1.yyyw))).zw;
                    precise float4 fxo_shader_fxo_precise_7841 = mad(float4(g_time.x, g_time.y, g_time.z, g_time.w).xxxx, float4(distortion_UV_Speed_Amount.x, distortion_UV_Speed_Amount.y, distortion_UV_Speed_Amount.z, distortion_UV_Speed_Amount.w).xyxx, v3.xyxx);
                    o2.xy = (fxo_shader_fxo_precise_7841).xy;
                    r0.y = (asuint(v1.xxxx) >> ((8u).xxxx & 31u)).y;
                    r0.z = (asuint(v1.xxxx) >> ((16u).xxxx & 31u)).z;
                    r0.yz = (r0.yyzy & uint4(0u, 255u, 255u, 0u)).yz;
                    r2.yz = asuint((float4(r0.yyzy))).yz;
                    r0.y = (asuint(v1.xxxx) & (255u).xxxx).y;
                    r2.x = asuint((float4(r0.yyyy))).x;
                    precise float4 fxo_shader_fxo_precise_8405 = mad(asfloat(r2.xxyz), float4(0.0f, 0.007874016f, 0.007874016f, 0.007874016f), float4(0.0f, -1.0f, -1.0f, -1.0f));
                    r0.yzw = asuint((fxo_shader_fxo_precise_8405)).yzw;
                    precise float4 fxo_shader_fxo_precise_8577 = asfloat(r1.zzzx) * asfloat(r0.wwwy);
                    r1.zw = asuint((fxo_shader_fxo_precise_8577)).zw;
                    precise float4 fxo_shader_fxo_precise_8697 = asfloat(r0.xxxx) * asfloat(r0.zzzz);
                    r1.y = asuint((fxo_shader_fxo_precise_8697)).y;
                    r0.x = asuint((dot(asfloat(r1.yzwy).xyz, asfloat(r1.yzwy).xyz).xxxx)).x;
                    r0.x = asuint((rsqrt(asfloat(r0.xxxx)))).x;
                    precise float4 fxo_shader_fxo_precise_8940 = asfloat(r0.xxxx) * asfloat(r1.yyzw);
                    r0.yzw = asuint((fxo_shader_fxo_precise_8940)).yzw;
                    r0.x = asuint(((1.0f).xxxx)).x;
                    r1.x = asuint((dot(float4(g_sh9[0].x, g_sh9[0].y, g_sh9[0].z, g_sh9[0].w).xyzw.xyzw, asfloat(r0.xyzw).xyzw).xxxx)).x;
                    r1.y = asuint((dot(float4(g_sh9[1].x, g_sh9[1].y, g_sh9[1].z, g_sh9[1].w).xyzw.xyzw, asfloat(r0.xyzw).xyzw).xxxx)).y;
                    r1.z = asuint((dot(float4(g_sh9[2].x, g_sh9[2].y, g_sh9[2].z, g_sh9[2].w).xyzw.xyzw, asfloat(r0.xyzw).xyzw).xxxx)).z;
                    r0.xyz = asuint((max(asfloat(r1.xyzx), float4(1e-04f, 1e-04f, 1e-04f, 0.0f)))).xyz;
                    precise float4 fxo_shader_fxo_precise_9546 = asfloat(r0.xyzx) * float4(lightMultipliers.x, lightMultipliers.y, lightMultipliers.z, lightMultipliers.w).zzzz;
                    r0.xyz = asuint((fxo_shader_fxo_precise_9546)).xyz;
                    precise float4 fxo_shader_fxo_precise_9743 = mad(float4(lightMultipliers.x, lightMultipliers.y, lightMultipliers.z, lightMultipliers.w).yyyy, float4(g_sunLight.m_color.x, g_sunLight.m_color.y, g_sunLight.m_color.z, g_sunLight.m_color.w).xyzx, asfloat(r0.xyzx));
                    r0.xyz = asuint((fxo_shader_fxo_precise_9743)).xyz;
                    precise float4 fxo_shader_fxo_precise_10045 = asfloat(r0.xyzx) + float4(selfIllumLight.x, selfIllumLight.y, selfIllumLight.z, g_visibilityTunnelCompensation).xyzx;
                    r0.xyz = asuint((fxo_shader_fxo_precise_10045)).xyz;
                    precise float4 fxo_shader_fxo_precise_10250 = asfloat(r0.xyzx) * v2.xyzx;
                    r0.xyz = asuint((fxo_shader_fxo_precise_10250)).xyz;
                    r0.w = asuint((v2.wwww)).w;
                    precise float4 fxo_shader_fxo_precise_10397 = asfloat(r0.xyzw) * float4(TintlColor.x, TintlColor.y, TintlColor.z, TintlColor.w).xyzw;
                    o3.xyzw = (fxo_shader_fxo_precise_10397).xyzw;
                    precise float4 fxo_shader_fxo_precise_10566 = mad((-asfloat(r3.yyyy)), (0.001f).xxxx, float4(g_fogParams.m_scatterStartEnabled.x, g_fogParams.m_scatterStartEnabled.y, g_fogParams.m_scatterStartEnabled.z, g_fogParams.m_scatterStartEnabled.w).zzzz);
                    r0.x = asuint((fxo_shader_fxo_precise_10566)).x;
                    precise float4 fxo_shader_fxo_precise_10849 = saturate(asfloat(r0.xxxx) * float4(g_fogParams.m_scatterStartEnabled.x, g_fogParams.m_scatterStartEnabled.y, g_fogParams.m_scatterStartEnabled.z, g_fogParams.m_scatterStartEnabled.w).wwww);
                    r0.x = asuint((fxo_shader_fxo_precise_10849)).x;
                    precise float4 fxo_shader_fxo_precise_11122 = asfloat(r3.xzxz) + (-float4(g_fogParams.m_innerBB.x, g_fogParams.m_innerBB.y, g_fogParams.m_innerBB.z, g_fogParams.m_innerBB.w).xyzw);
                    r1.xyzw = asuint((fxo_shader_fxo_precise_11122)).xyzw;
                    precise float4 fxo_shader_fxo_precise_11346 = saturate(asfloat(r1.xyzw) * float4(g_fogParams.m_outerBB.x, g_fogParams.m_outerBB.y, g_fogParams.m_outerBB.z, g_fogParams.m_outerBB.w).xyzw);
                    r1.xyzw = asuint((fxo_shader_fxo_precise_11346)).xyzw;
                    r0.yz = asuint((max(asfloat(r1.yywy), asfloat(r1.xxzx)))).yz;
                }
            }
            else {
                if (fxo_selection0 == true) {
                    precise float4 fxo_shader_fxo_precise_3791 = asfloat(r1.yyyw) + float4(0.0f, 0.5f, 0.0f, 0.5f);
                    r1.yw = asuint((fxo_shader_fxo_precise_3791)).yw;
                    precise float4 fxo_shader_fxo_precise_3925 = asfloat(r1.yyyw) * float4(g_atlasDescHM.tex.x, g_atlasDescHM.tex.y, g_atlasDescHM.tex.z, g_atlasDescHM.tex.w).xxxy;
                    r1.yw = asuint((fxo_shader_fxo_precise_3925)).yw;
                    precise float4 fxo_shader_fxo_precise_4124 = mad(asfloat(r0.zzzw), float4(g_atlasDescHM.tex.x, g_atlasDescHM.tex.y, g_atlasDescHM.tex.z, g_atlasDescHM.tex.w).zzzz, (-float4(g_atlasDescHM.tex.x, g_atlasDescHM.tex.y, g_atlasDescHM.tex.z, g_atlasDescHM.tex.w).wwww));
                    r0.zw = asuint((fxo_shader_fxo_precise_4124)).zw;
                    precise float4 fxo_shader_fxo_precise_4427 = asfloat(r0.zzzw) + float4(0.0f, 0.0f, -0.5f, -0.5f);
                    r0.zw = asuint((fxo_shader_fxo_precise_4427)).zw;
                    precise float4 fxo_shader_fxo_precise_4561 = mad(asfloat(r0.zzzw), float4(g_atlasDescHM.tex.x, g_atlasDescHM.tex.y, g_atlasDescHM.tex.z, g_atlasDescHM.tex.w).xxxy, (-asfloat(r1.yyyw)));
                    r0.zw = asuint((fxo_shader_fxo_precise_4561)).zw;
                    precise float4 fxo_shader_fxo_precise_4785 = mad(asfloat(r0.xyxx), asfloat(r0.zwzz), asfloat(r1.ywyy));
                    r0.xy = asuint((fxo_shader_fxo_precise_4785)).xy;
                    r0.xyzw = asuint((tex2Dlod(atlasTilesHMSampler, float4(asfloat(r0.xyxx).xy, 0.0f, (0.0f).xxxx.x)).xyzw)).xyzw;
                    precise float4 fxo_shader_fxo_precise_5042 = float4(g_world[3][0], g_world[3][1], g_world[3][2], g_world[3][3]).yyyy + float4(g_snapMinHeight, g_snapMaxHeight, 0.0f, 0.0f).xxyx;
                    r0.yz = asuint((fxo_shader_fxo_precise_5042)).yz;
                    r0.x = asuint((max(asfloat(r0.yyyy), asfloat(r0.xxxx)))).x;
                    r0.y = asuint((min(asfloat(r0.zzzz), asfloat(r0.xxxx)))).y;
                    r2.x = asuint((v0.yyyy)).x;
                    r2.y = asuint(((1.0f).xxxx)).y;
                    r0.z = asuint((dot(float4(g_world[1][0], g_world[1][1], g_world[1][2], g_world[1][3]).xyzx.xyz, float4(g_world[1][0], g_world[1][1], g_world[1][2], g_world[1][3]).xyzx.xyz).xxxx)).z;
                    r0.x = asuint((sqrt(asfloat(r0.zzzz)))).x;
                    r3.y = asuint((dot(asfloat(r2.xyxx).xy, asfloat(r0.xyxx).xy).xxxx)).y;
                    precise float4 fxo_shader_fxo_precise_5763 = asfloat(r3.yyyy) * float4(g_viewProjMat[1][0], g_viewProjMat[1][1], g_viewProjMat[1][2], g_viewProjMat[1][3]).xyzw;
                    r2.xyzw = asuint((fxo_shader_fxo_precise_5763)).xyzw;
                    precise float4 fxo_shader_fxo_precise_5966 = mad(asfloat(r3.xxxx), float4(g_viewProjMat[0][0], g_viewProjMat[0][1], g_viewProjMat[0][2], g_viewProjMat[0][3]).xyzw, asfloat(r2.xyzw));
                    r2.xyzw = asuint((fxo_shader_fxo_precise_5966)).xyzw;
                    precise float4 fxo_shader_fxo_precise_6191 = mad(asfloat(r3.zzzz), float4(g_viewProjMat[2][0], g_viewProjMat[2][1], g_viewProjMat[2][2], g_viewProjMat[2][3]).xyzw, asfloat(r2.xyzw));
                    r2.xyzw = asuint((fxo_shader_fxo_precise_6191)).xyzw;
                    precise float4 fxo_shader_fxo_precise_6416 = asfloat(r2.xyzw) + float4(g_viewProjMat[3][0], g_viewProjMat[3][1], g_viewProjMat[3][2], g_viewProjMat[3][3]).xyzw;
                    r2.xyzw = asuint((fxo_shader_fxo_precise_6416)).xyzw;
                    precise float4 fxo_shader_fxo_precise_6619 = asfloat(r2.zzzz) + (-float4(diffuseUVSpeedAlphaOffset.x, diffuseUVSpeedAlphaOffset.y, diffuseUVSpeedAlphaOffset.z, diffuseUVSpeedAlphaOffset.w).wwww);
                    o0.z = (fxo_shader_fxo_precise_6619).z;
                    o0.xyw = (asfloat(r2.xyxw)).xyw;
                    o5.w = (asfloat(r2.wwww)).w;
                    r0.y = (asuint(v1.xxxx) >> ((8u).xxxx & 31u)).y;
                    r0.z = (asuint(v1.xxxx) >> ((16u).xxxx & 31u)).z;
                    r0.yz = (r0.yyzy & uint4(0u, 255u, 255u, 0u)).yz;
                    r2.yz = asuint((float4(r0.yyzy))).yz;
                    r0.y = (asuint(v1.xxxx) & (255u).xxxx).y;
                    r2.x = asuint((float4(r0.yyyy))).x;
                    precise float4 fxo_shader_fxo_precise_7202 = mad(asfloat(r2.xxyz), float4(0.0f, 0.007874016f, 0.007874016f, 0.007874016f), float4(0.0f, -1.0f, -1.0f, -1.0f));
                    r0.yzw = asuint((fxo_shader_fxo_precise_7202)).yzw;
                    precise float4 fxo_shader_fxo_precise_7374 = asfloat(r1.xxzx) * asfloat(r0.yywy);
                    r1.xz = asuint((fxo_shader_fxo_precise_7374)).xz;
                    precise float4 fxo_shader_fxo_precise_7494 = asfloat(r0.xxxx) * asfloat(r0.zzzz);
                    r1.y = asuint((fxo_shader_fxo_precise_7494)).y;
                    r0.x = asuint((dot(asfloat(r1.xyzx).xyz, asfloat(r1.xyzx).xyz).xxxx)).x;
                    r0.x = asuint((rsqrt(asfloat(r0.xxxx)))).x;
                    precise float4 fxo_shader_fxo_precise_7737 = asfloat(r0.xxxx) * asfloat(r1.xyzx);
                    r0.xyz = asuint((fxo_shader_fxo_precise_7737)).xyz;
                    precise float4 fxo_shader_fxo_precise_7859 = (-asfloat(r3.xyzx)) + float4(g_cameraPos.x, g_cameraPos.y, g_cameraPos.z, g_cameraPos.w).xyzx;
                    r1.xyz = asuint((fxo_shader_fxo_precise_7859)).xyz;
                    r0.w = asuint((dot(asfloat(r1.xyzx).xyz, asfloat(r1.xyzx).xyz).xxxx)).w;
                    r0.w = asuint((rsqrt(asfloat(r0.wwww)))).w;
                    precise float4 fxo_shader_fxo_precise_8164 = asfloat(r0.wwww) * asfloat(r1.xyzx);
                    r1.xyz = asuint((fxo_shader_fxo_precise_8164)).xyz;
                    r0.x = asuint((dot(asfloat(r1.xyzx).xyz, asfloat(r0.xyzx).xyz).xxxx)).x;
                    precise float4 fxo_shader_fxo_precise_8363 = (-abs(asfloat(r0.xxxx))) + (1.0f).xxxx;
                    r0.x = asuint((fxo_shader_fxo_precise_8363)).x;
                    r0.x = asuint((log2(asfloat(r0.xxxx)))).x;
                    precise float4 fxo_shader_fxo_precise_8531 = asfloat(r0.xxxx) * float4(alphaFadeAmountFresnel.x, alphaFadeAmountFresnel.y, alphaFadeAmountFresnel.z, alphaFadeAmountFresnel.w).zzzz;
                    r0.x = asuint((fxo_shader_fxo_precise_8531)).x;
                    r0.x = asuint((exp2(asfloat(r0.xxxx)))).x;
                    precise float4 fxo_shader_fxo_precise_8795 = (-v2.xyzx) + float4(FreshnelColor.x, FreshnelColor.y, FreshnelColor.z, FreshnelColor.w).xyzx;
                    r1.xyz = asuint((fxo_shader_fxo_precise_8795)).xyz;
                    precise float4 fxo_shader_fxo_precise_8974 = mad((-v2.wwww), float4(alphaFadeAmountFresnel.x, alphaFadeAmountFresnel.y, alphaFadeAmountFresnel.z, alphaFadeAmountFresnel.w).wwww, (-v2.wwww));
                    r1.w = asuint((fxo_shader_fxo_precise_8974)).w;
                    precise float4 fxo_shader_fxo_precise_9201 = mad(asfloat(r0.xxxx), asfloat(r1.xyzw), v2.xyzw);
                    r0.xyzw = asuint((fxo_shader_fxo_precise_9201)).xyzw;
                    precise float4 fxo_shader_fxo_precise_9338 = (-asfloat(r0.wwww)) + float4(diffuseUVSpeedAlphaOffset.x, diffuseUVSpeedAlphaOffset.y, diffuseUVSpeedAlphaOffset.z, diffuseUVSpeedAlphaOffset.w).zzzz;
                    r1.x = asuint((fxo_shader_fxo_precise_9338)).x;
                    precise float4 fxo_shader_fxo_precise_9570 = asfloat(r0.xyzw) * float4(TintlColor.x, TintlColor.y, TintlColor.z, TintlColor.w).xyzw;
                    o3.xyzw = (fxo_shader_fxo_precise_9570).xyzw;
                    precise float4 fxo_shader_fxo_precise_9737 = abs(asfloat(r1.xxxx)) * float4(distortion_UV_Speed_Amount.x, distortion_UV_Speed_Amount.y, distortion_UV_Speed_Amount.z, distortion_UV_Speed_Amount.w).zwzz;
                    r0.xy = asuint((fxo_shader_fxo_precise_9737)).xy;
                    precise float4 fxo_shader_fxo_precise_9977 = mad(float4(g_time.x, g_time.y, g_time.z, g_time.w).xxxx, float4(diffuseUVSpeedAlphaOffset.x, diffuseUVSpeedAlphaOffset.y, diffuseUVSpeedAlphaOffset.z, diffuseUVSpeedAlphaOffset.w).xxxy, v3.xxxy);
                    r0.zw = asuint((fxo_shader_fxo_precise_9977)).zw;
                    precise float4 fxo_shader_fxo_precise_10256 = mad(asfloat(r0.xyxx), float4(0.5f, 0.5f, 0.0f, 0.0f), asfloat(r0.zwzz));
                    o1.xy = (fxo_shader_fxo_precise_10256).xy;
                    o1.zw = ((-asfloat(r0.xxxy))).zw;
                    precise float4 fxo_shader_fxo_precise_10444 = mad(float4(g_time.x, g_time.y, g_time.z, g_time.w).xxxx, float4(distortion_UV_Speed_Amount.x, distortion_UV_Speed_Amount.y, distortion_UV_Speed_Amount.z, distortion_UV_Speed_Amount.w).xyxx, v3.xyxx);
                    o2.xy = (fxo_shader_fxo_precise_10444).xy;
                    precise float4 fxo_shader_fxo_precise_10721 = mad((-asfloat(r3.yyyy)), (0.001f).xxxx, float4(g_fogParams.m_scatterStartEnabled.x, g_fogParams.m_scatterStartEnabled.y, g_fogParams.m_scatterStartEnabled.z, g_fogParams.m_scatterStartEnabled.w).zzzz);
                    r0.x = asuint((fxo_shader_fxo_precise_10721)).x;
                    precise float4 fxo_shader_fxo_precise_11004 = saturate(asfloat(r0.xxxx) * float4(g_fogParams.m_scatterStartEnabled.x, g_fogParams.m_scatterStartEnabled.y, g_fogParams.m_scatterStartEnabled.z, g_fogParams.m_scatterStartEnabled.w).wwww);
                    r0.x = asuint((fxo_shader_fxo_precise_11004)).x;
                    precise float4 fxo_shader_fxo_precise_11277 = asfloat(r3.xzxz) + (-float4(g_fogParams.m_innerBB.x, g_fogParams.m_innerBB.y, g_fogParams.m_innerBB.z, g_fogParams.m_innerBB.w).xyzw);
                    r1.xyzw = asuint((fxo_shader_fxo_precise_11277)).xyzw;
                    precise float4 fxo_shader_fxo_precise_11501 = saturate(asfloat(r1.xyzw) * float4(g_fogParams.m_outerBB.x, g_fogParams.m_outerBB.y, g_fogParams.m_outerBB.z, g_fogParams.m_outerBB.w).xyzw);
                    r1.xyzw = asuint((fxo_shader_fxo_precise_11501)).xyzw;
                    r0.yz = asuint((max(asfloat(r1.yywy), asfloat(r1.xxzx)))).yz;
                }
                else {

                    v0.xyzw = input.position0;
                    v1.x = asfloat(input.normal0);
                    v2.xyzw = input.color0;
                    v3.xy = input.texcoord0;

                    precise float4 fxo_shader_fxo_precise_0 = float4(1.0f, 1.0f, 1.0f, 1.0f) / float4(g_atlasDescHM.grid.x, g_atlasDescHM.grid.y, g_atlasDescHM.grid.z, g_atlasDescHM.grid.w).zwzz;
                    r0.xy = asuint((fxo_shader_fxo_precise_0)).xy;
                    precise float4 fxo_shader_fxo_precise_207 = asfloat(r0.xyxx) + float4(-1.0f, -1.0f, 0.0f, 0.0f);
                    r0.xy = asuint((fxo_shader_fxo_precise_207)).xy;
                    r0.z = asuint((dot(float4(g_world[0][0], g_world[0][1], g_world[0][2], g_world[0][3]).xyzx.xyz, float4(g_world[0][0], g_world[0][1], g_world[0][2], g_world[0][3]).xyzx.xyz).xxxx)).z;
                    r1.x = asuint((sqrt(asfloat(r0.zzzz)))).x;
                    r2.xz = asuint((v0.xxzx)).xz;
                    r2.yw = asuint((float4(0.0f, 1.0f, 0.0f, 1.0f))).yw;
                    r1.yw = asuint((float4(g_world[3][0], g_world[3][1], g_world[3][2], g_world[3][3]).xxxz)).yw;
                    r3.x = asuint((dot(asfloat(r2.xyxx).xy, asfloat(r1.xyxx).xy).xxxx)).x;
                    r0.z = asuint((dot(float4(g_world[2][0], g_world[2][1], g_world[2][2], g_world[2][3]).xyzx.xyz, float4(g_world[2][0], g_world[2][1], g_world[2][2], g_world[2][3]).xyzx.xyz).xxxx)).z;
                    r1.z = asuint((sqrt(asfloat(r0.zzzz)))).z;
                    r3.z = asuint((dot(asfloat(r2.zwzz).xy, asfloat(r1.zwzz).xy).xxxx)).z;
                    r0.zw = asuint((max(asfloat(r3.xxxz), float4(g_atlasDescHM.bound.x, g_atlasDescHM.bound.y, g_atlasDescHM.bound.z, g_atlasDescHM.bound.w).xxxy))).zw;
                    r0.zw = asuint((min(asfloat(r0.zzzw), float4(g_atlasDescHM.bound.x, g_atlasDescHM.bound.y, g_atlasDescHM.bound.z, g_atlasDescHM.bound.w).zzzw))).zw;
                    precise float4 fxo_shader_fxo_precise_1446 = asfloat(r0.zzzw) + (-float4(g_atlasDescHM.bound.x, g_atlasDescHM.bound.y, g_atlasDescHM.bound.z, g_atlasDescHM.bound.w).xxxy);
                    r0.zw = asuint((fxo_shader_fxo_precise_1446)).zw;
                    precise float4 fxo_shader_fxo_precise_1656 = asfloat(r0.zwzz) * float4(g_atlasDescHM.grid.x, g_atlasDescHM.grid.y, g_atlasDescHM.grid.z, g_atlasDescHM.grid.w).xyxx;
                    r1.xy = asuint((fxo_shader_fxo_precise_1656)).xy;
                    r1.xy = asuint((floor(asfloat(r1.xyxx)))).xy;
                    r1.xy = asuint((max(asfloat(r1.xyxx), float4(0.0f, 0.0f, 0.0f, 0.0f)))).xy;
                    r0.xy = asuint((min(asfloat(r0.xyxx), asfloat(r1.xyxx)))).xy;
                    precise float4 fxo_shader_fxo_precise_2055 = asfloat(r0.xyxx) + float4(0.5f, 0.5f, 0.0f, 0.0f);
                    r1.xy = asuint((fxo_shader_fxo_precise_2055)).xy;
                    precise float4 fxo_shader_fxo_precise_2189 = mad(asfloat(r0.zwzz), float4(g_atlasDescHM.grid.x, g_atlasDescHM.grid.y, g_atlasDescHM.grid.z, g_atlasDescHM.grid.w).xyxx, (-asfloat(r0.xyxx)));
                    r0.xy = asuint((fxo_shader_fxo_precise_2189)).xy;
                    precise float4 fxo_shader_fxo_precise_2417 = asfloat(r1.xxxy) * float4(g_atlasDescHM.grid.x, g_atlasDescHM.grid.y, g_atlasDescHM.grid.z, g_atlasDescHM.grid.w).zzzw;
                    r0.zw = asuint((fxo_shader_fxo_precise_2417)).zw;
                    r1.xyzw = asuint((tex2Dlod(atlasIndirectHMSampler, float4(asfloat(r0.zwzz).xy, 0.0f, (0.0f).xxxx.x)).xyzw)).xyzw;
                    precise float4 fxo_shader_fxo_precise_2738 = asfloat(r1.xxxx) * float4(g_atlasDescHM.grid.x, g_atlasDescHM.grid.y, g_atlasDescHM.grid.z, g_atlasDescHM.grid.w).zzzz;
                    r0.z = asuint((fxo_shader_fxo_precise_2738)).z;
                    r2.y = asuint((floor(asfloat(r0.zzzz)))).y;
                    precise float4 fxo_shader_fxo_precise_2987 = asfloat(r2.yyyy) / float4(g_atlasDescHM.grid.x, g_atlasDescHM.grid.y, g_atlasDescHM.grid.z, g_atlasDescHM.grid.w).zzzz;
                    r0.z = asuint((fxo_shader_fxo_precise_2987)).z;
                    precise float4 fxo_shader_fxo_precise_3188 = (-asfloat(r0.zzzz)) + asfloat(r1.xxxx);
                    r0.z = asuint((fxo_shader_fxo_precise_3188)).z;
                    r2.x = asuint((floor(asfloat(r0.zzzz)))).x;
                    precise float4 fxo_shader_fxo_precise_3357 = asfloat(r2.xxxy) + float4(0.0f, 0.0f, 1.0f, 1.0f);
                    r0.zw = asuint((fxo_shader_fxo_precise_3357)).zw;
                    precise float4 fxo_shader_fxo_precise_3491 = mad(asfloat(r2.xyxx), float4(g_atlasDescHM.tex.x, g_atlasDescHM.tex.y, g_atlasDescHM.tex.z, g_atlasDescHM.tex.w).zzzz, float4(g_atlasDescHM.tex.x, g_atlasDescHM.tex.y, g_atlasDescHM.tex.z, g_atlasDescHM.tex.w).wwww);
                    r1.xy = asuint((fxo_shader_fxo_precise_3491)).xy;
                    precise float4 fxo_shader_fxo_precise_3791 = asfloat(r1.xyxx) + float4(0.5f, 0.5f, 0.0f, 0.0f);
                    r1.xy = asuint((fxo_shader_fxo_precise_3791)).xy;
                    precise float4 fxo_shader_fxo_precise_3925 = asfloat(r1.xyxx) * float4(g_atlasDescHM.tex.x, g_atlasDescHM.tex.y, g_atlasDescHM.tex.z, g_atlasDescHM.tex.w).xyxx;
                    r1.xy = asuint((fxo_shader_fxo_precise_3925)).xy;
                    precise float4 fxo_shader_fxo_precise_4124 = mad(asfloat(r0.zzzw), float4(g_atlasDescHM.tex.x, g_atlasDescHM.tex.y, g_atlasDescHM.tex.z, g_atlasDescHM.tex.w).zzzz, (-float4(g_atlasDescHM.tex.x, g_atlasDescHM.tex.y, g_atlasDescHM.tex.z, g_atlasDescHM.tex.w).wwww));
                    r0.zw = asuint((fxo_shader_fxo_precise_4124)).zw;
                    precise float4 fxo_shader_fxo_precise_4427 = asfloat(r0.zzzw) + float4(0.0f, 0.0f, -0.5f, -0.5f);
                    r0.zw = asuint((fxo_shader_fxo_precise_4427)).zw;
                    precise float4 fxo_shader_fxo_precise_4561 = mad(asfloat(r0.zzzw), float4(g_atlasDescHM.tex.x, g_atlasDescHM.tex.y, g_atlasDescHM.tex.z, g_atlasDescHM.tex.w).xxxy, (-asfloat(r1.xxxy)));
                    r0.zw = asuint((fxo_shader_fxo_precise_4561)).zw;
                    precise float4 fxo_shader_fxo_precise_4785 = mad(asfloat(r0.xyxx), asfloat(r0.zwzz), asfloat(r1.xyxx));
                    r0.xy = asuint((fxo_shader_fxo_precise_4785)).xy;
                    r0.xyzw = asuint((tex2Dlod(atlasTilesHMSampler, float4(asfloat(r0.xyxx).xy, 0.0f, (0.0f).xxxx.x)).xyzw)).xyzw;
                    precise float4 fxo_shader_fxo_precise_5042 = float4(g_world[3][0], g_world[3][1], g_world[3][2], g_world[3][3]).yyyy + float4(g_snapMinHeight, g_snapMaxHeight, 0.0f, 0.0f).xxyx;
                    r0.yz = asuint((fxo_shader_fxo_precise_5042)).yz;
                    r0.x = asuint((max(asfloat(r0.yyyy), asfloat(r0.xxxx)))).x;
                    r0.y = asuint((min(asfloat(r0.zzzz), asfloat(r0.xxxx)))).y;
                    r0.z = asuint((dot(float4(g_world[1][0], g_world[1][1], g_world[1][2], g_world[1][3]).xyzx.xyz, float4(g_world[1][0], g_world[1][1], g_world[1][2], g_world[1][3]).xyzx.xyz).xxxx)).z;
                    r0.x = asuint((sqrt(asfloat(r0.zzzz)))).x;
                    r1.x = asuint((v0.yyyy)).x;
                    r1.y = asuint(((1.0f).xxxx)).y;
                    r3.y = asuint((dot(asfloat(r1.xyxx).xy, asfloat(r0.xyxx).xy).xxxx)).y;
                    precise float4 fxo_shader_fxo_precise_5763 = asfloat(r3.yyyy) * float4(g_viewProjMat[1][0], g_viewProjMat[1][1], g_viewProjMat[1][2], g_viewProjMat[1][3]).xyzw;
                    r0.xyzw = asuint((fxo_shader_fxo_precise_5763)).xyzw;
                    precise float4 fxo_shader_fxo_precise_5966 = mad(asfloat(r3.xxxx), float4(g_viewProjMat[0][0], g_viewProjMat[0][1], g_viewProjMat[0][2], g_viewProjMat[0][3]).xyzw, asfloat(r0.xyzw));
                    r0.xyzw = asuint((fxo_shader_fxo_precise_5966)).xyzw;
                    precise float4 fxo_shader_fxo_precise_6191 = mad(asfloat(r3.zzzz), float4(g_viewProjMat[2][0], g_viewProjMat[2][1], g_viewProjMat[2][2], g_viewProjMat[2][3]).xyzw, asfloat(r0.xyzw));
                    r0.xyzw = asuint((fxo_shader_fxo_precise_6191)).xyzw;
                    precise float4 fxo_shader_fxo_precise_6416 = asfloat(r0.xyzw) + float4(g_viewProjMat[3][0], g_viewProjMat[3][1], g_viewProjMat[3][2], g_viewProjMat[3][3]).xyzw;
                    r0.xyzw = asuint((fxo_shader_fxo_precise_6416)).xyzw;
                    precise float4 fxo_shader_fxo_precise_6619 = asfloat(r0.zzzz) + (-float4(diffuseUVSpeedAlphaOffset.x, diffuseUVSpeedAlphaOffset.y, diffuseUVSpeedAlphaOffset.z, diffuseUVSpeedAlphaOffset.w).wwww);
                    o0.z = (fxo_shader_fxo_precise_6619).z;
                    o0.xyw = (asfloat(r0.xyxw)).xyw;
                    o5.w = (asfloat(r0.wwww)).w;
                    precise float4 fxo_shader_fxo_precise_6913 = mad(float4(g_time.x, g_time.y, g_time.z, g_time.w).xxxx, float4(diffuseUVSpeedAlphaOffset.x, diffuseUVSpeedAlphaOffset.y, diffuseUVSpeedAlphaOffset.z, diffuseUVSpeedAlphaOffset.w).xyxx, v3.xyxx);
                    r0.xy = asuint((fxo_shader_fxo_precise_6913)).xy;
                    precise float4 fxo_shader_fxo_precise_7192 = (-v2.wwww) + float4(diffuseUVSpeedAlphaOffset.x, diffuseUVSpeedAlphaOffset.y, diffuseUVSpeedAlphaOffset.z, diffuseUVSpeedAlphaOffset.w).zzzz;
                    r0.z = asuint((fxo_shader_fxo_precise_7192)).z;
                    precise float4 fxo_shader_fxo_precise_7415 = abs(asfloat(r0.zzzz)) * float4(distortion_UV_Speed_Amount.x, distortion_UV_Speed_Amount.y, distortion_UV_Speed_Amount.z, distortion_UV_Speed_Amount.w).zzzw;
                    r0.zw = asuint((fxo_shader_fxo_precise_7415)).zw;
                    precise float4 fxo_shader_fxo_precise_7655 = mad(asfloat(r0.zwzz), float4(0.5f, 0.5f, 0.0f, 0.0f), asfloat(r0.xyxx));
                    o1.xy = (fxo_shader_fxo_precise_7655).xy;
                    o1.zw = ((-asfloat(r0.zzzw))).zw;
                    precise float4 fxo_shader_fxo_precise_7841 = mad(float4(g_time.x, g_time.y, g_time.z, g_time.w).xxxx, float4(distortion_UV_Speed_Amount.x, distortion_UV_Speed_Amount.y, distortion_UV_Speed_Amount.z, distortion_UV_Speed_Amount.w).xyxx, v3.xyxx);
                    o2.xy = (fxo_shader_fxo_precise_7841).xy;
                    precise float4 fxo_shader_fxo_precise_8116 = v2.xyzw * float4(TintlColor.x, TintlColor.y, TintlColor.z, TintlColor.w).xyzw;
                    o3.xyzw = (fxo_shader_fxo_precise_8116).xyzw;
                    precise float4 fxo_shader_fxo_precise_8274 = mad((-asfloat(r3.yyyy)), (0.001f).xxxx, float4(g_fogParams.m_scatterStartEnabled.x, g_fogParams.m_scatterStartEnabled.y, g_fogParams.m_scatterStartEnabled.z, g_fogParams.m_scatterStartEnabled.w).zzzz);
                    r0.x = asuint((fxo_shader_fxo_precise_8274)).x;
                    precise float4 fxo_shader_fxo_precise_8555 = saturate(asfloat(r0.xxxx) * float4(g_fogParams.m_scatterStartEnabled.x, g_fogParams.m_scatterStartEnabled.y, g_fogParams.m_scatterStartEnabled.z, g_fogParams.m_scatterStartEnabled.w).wwww);
                    r0.x = asuint((fxo_shader_fxo_precise_8555)).x;
                    precise float4 fxo_shader_fxo_precise_8826 = asfloat(r3.xzxz) + (-float4(g_fogParams.m_innerBB.x, g_fogParams.m_innerBB.y, g_fogParams.m_innerBB.z, g_fogParams.m_innerBB.w).xyzw);
                    r1.xyzw = asuint((fxo_shader_fxo_precise_8826)).xyzw;
                    precise float4 fxo_shader_fxo_precise_9048 = saturate(asfloat(r1.xyzw) * float4(g_fogParams.m_outerBB.x, g_fogParams.m_outerBB.y, g_fogParams.m_outerBB.z, g_fogParams.m_outerBB.w).xyzw);
                    r1.xyzw = asuint((fxo_shader_fxo_precise_9048)).xyzw;
                    r0.yz = asuint((max(asfloat(r1.yywy), asfloat(r1.xxzx)))).yz;
                    r0.y = asuint((max(asfloat(r0.zzzz), asfloat(r0.yyyy)))).y;
                    precise float4 fxo_shader_fxo_precise_9407 = asfloat(r0.xxxx) * asfloat(r0.yyyy);
                    r0.x = asuint((fxo_shader_fxo_precise_9407)).x;
                    r0.y = asuint((asfloat((float4(0.0f, 0.0f, 0.0f, 0.0f) != float4(g_fogParams.m_colorEdgeFog.x, g_fogParams.m_colorEdgeFog.y, g_fogParams.m_colorEdgeFog.z, g_fogParams.m_colorEdgeFog.w).wwww) ? 0xffffffffu : 0u))).y;
                    r0.x = (r0.xxxx & r0.yyyy).x;
                    precise float4 fxo_shader_fxo_precise_9779 = asfloat(r3.xxyz) + (-float4(g_cameraPos.x, g_cameraPos.y, g_cameraPos.z, g_cameraPos.w).xxyz);
                    r0.yzw = asuint((fxo_shader_fxo_precise_9779)).yzw;
                    o5.xyz = (asfloat(r3.xyzx)).xyz;
                    r1.x = asuint((asfloat(((0.001f).xxxx < abs(asfloat(r0.zzzz))) ? 0xffffffffu : 0u))).x;
                    r1.x = asuint((asuint(asfloat(r1.xxxx)) != 0u ? asfloat(r0.zzzz) : (0.001f).xxxx)).x;
                    r0.y = asuint((dot(asfloat(r0.yzwy).xyz, asfloat(r0.yzwy).xyz).xxxx)).y;
                    precise float4 fxo_shader_fxo_precise_10251 = asfloat(r1.xxxx) * float4(g_fogParams.m_densityHeightFalloffDistance.x, g_fogParams.m_densityHeightFalloffDistance.y, g_fogParams.m_densityHeightFalloffDistance.z, g_fogParams.m_densityHeightFalloffDistance.w).yyyy;
                    r0.z = asuint((fxo_shader_fxo_precise_10251)).z;
                    r0.w = asuint((exp2((-asfloat(r0.zzzz))))).w;
                    precise float4 fxo_shader_fxo_precise_10600 = (-asfloat(r0.wwww)) + (1.0f).xxxx;
                    r0.w = asuint((fxo_shader_fxo_precise_10600)).w;
                    precise float4 fxo_shader_fxo_precise_10718 = asfloat(r0.wwww) * float4(g_fogParamsView.x, g_fogParamsView.y, g_fogParamsView.z, g_fogParamsView.w).xxxx;
                    r0.w = asuint((fxo_shader_fxo_precise_10718)).w;
                    precise float4 fxo_shader_fxo_precise_10909 = asfloat(r0.wwww) / asfloat(r0.zzzz);
                    r0.z = asuint((fxo_shader_fxo_precise_10909)).z;
                    r0.w = asuint((rsqrt(asfloat(r0.yyyy)))).w;
                    precise float4 fxo_shader_fxo_precise_11077 = mad(asfloat(r0.yyyy), asfloat(r0.wwww), (-float4(g_fogParams.m_densityHeightFalloffDistance.x, g_fogParams.m_densityHeightFalloffDistance.y, g_fogParams.m_densityHeightFalloffDistance.z, g_fogParams.m_densityHeightFalloffDistance.w).zzzz));
                    r0.y = asuint((fxo_shader_fxo_precise_11077)).y;
                    r0.y = asuint((max(asfloat(r0.yyyy), (0.0f).xxxx))).y;
                    precise float4 fxo_shader_fxo_precise_11460 = asfloat(r0.yyyy) * asfloat(r0.zzzz);
                    r0.y = asuint((fxo_shader_fxo_precise_11460)).y;
                    r0.y = asuint((exp2((-asfloat(r0.yyyy))))).y;
                    r0.y = asuint((min(asfloat(r0.yyyy), (1.0f).xxxx))).y;
                    precise float4 fxo_shader_fxo_precise_11689 = (-asfloat(r0.yyyy)) + (1.0f).xxxx;
                    r0.y = asuint((fxo_shader_fxo_precise_11689)).y;
                    precise float4 fxo_shader_fxo_precise_11807 = (-asfloat(r0.yyyy)) + (1.0f).xxxx;
                    r0.z = asuint((fxo_shader_fxo_precise_11807)).z;
                    precise float4 fxo_shader_fxo_precise_11925 = mad(asfloat(r0.xxxx), asfloat(r0.zzzz), asfloat(r0.yyyy));
                    r0.x = asuint((fxo_shader_fxo_precise_11925)).x;
                }
            }
        }
        else {
            if (fxo_selection1 == true) {
                if (fxo_selection0 == true) {
                    precise float4 fxo_shader_fxo_precise_1701 = mad(asfloat(r0.zzzz), float4(g_viewProjMat[2][0], g_viewProjMat[2][1], g_viewProjMat[2][2], g_viewProjMat[2][3]).xyzw, asfloat(r3.xyzw));
                    r3.xyzw = asuint((fxo_shader_fxo_precise_1701)).xyzw;
                    precise float4 fxo_shader_fxo_precise_1926 = asfloat(r3.xyzw) + float4(g_viewProjMat[3][0], g_viewProjMat[3][1], g_viewProjMat[3][2], g_viewProjMat[3][3]).xyzw;
                    r3.xyzw = asuint((fxo_shader_fxo_precise_1926)).xyzw;
                    precise float4 fxo_shader_fxo_precise_2129 = asfloat(r3.zzzz) + (-float4(diffuseUVSpeedAlphaOffset.x, diffuseUVSpeedAlphaOffset.y, diffuseUVSpeedAlphaOffset.z, diffuseUVSpeedAlphaOffset.w).wwww);
                    o0.z = (fxo_shader_fxo_precise_2129).z;
                    o0.xyw = (asfloat(r3.xyxw)).xyw;
                    o5.w = (asfloat(r3.wwww)).w;
                    r1.y = (asuint(v1.xxxx) >> ((8u).xxxx & 31u)).y;
                    r1.z = (asuint(v1.xxxx) >> ((16u).xxxx & 31u)).z;
                    r1.yz = (r1.yyzy & uint4(0u, 255u, 255u, 0u)).yz;
                    r3.yz = asuint((float4(r1.yyzy))).yz;
                    r0.w = (asuint(v1.xxxx) & (255u).xxxx).w;
                    r3.x = asuint((float4(r0.wwww))).x;
                    precise float4 fxo_shader_fxo_precise_2712 = mad(asfloat(r3.xxyz), float4(0.0f, 0.007874016f, 0.007874016f, 0.007874016f), float4(0.0f, -1.0f, -1.0f, -1.0f));
                    r1.yzw = asuint((fxo_shader_fxo_precise_2712)).yzw;
                    precise float4 fxo_shader_fxo_precise_2879 = asfloat(r2.zzzx) * asfloat(r1.zzzy);
                    r2.yw = asuint((fxo_shader_fxo_precise_2879)).yw;
                    precise float4 fxo_shader_fxo_precise_2999 = asfloat(r1.xxxx) * asfloat(r1.wwww);
                    r2.z = asuint((fxo_shader_fxo_precise_2999)).z;
                    r0.w = asuint((dot(asfloat(r2.yzwy).xyz, asfloat(r2.yzwy).xyz).xxxx)).w;
                    r0.w = asuint((rsqrt(asfloat(r0.wwww)))).w;
                    precise float4 fxo_shader_fxo_precise_3242 = asfloat(r0.wwww) * asfloat(r2.yyzw);
                    r1.yzw = asuint((fxo_shader_fxo_precise_3242)).yzw;
                    precise float4 fxo_shader_fxo_precise_3364 = (-asfloat(r0.xyzx)) + float4(g_cameraPos.x, g_cameraPos.y, g_cameraPos.z, g_cameraPos.w).xyzx;
                    r2.xyz = asuint((fxo_shader_fxo_precise_3364)).xyz;
                    r0.w = asuint((dot(asfloat(r2.xyzx).xyz, asfloat(r2.xyzx).xyz).xxxx)).w;
                    r0.w = asuint((rsqrt(asfloat(r0.wwww)))).w;
                    precise float4 fxo_shader_fxo_precise_3669 = asfloat(r0.wwww) * asfloat(r2.xyzx);
                    r2.xyz = asuint((fxo_shader_fxo_precise_3669)).xyz;
                    r0.w = asuint((dot(asfloat(r2.yzxy).xyz, asfloat(r1.yzwy).xyz).xxxx)).w;
                    precise float4 fxo_shader_fxo_precise_3868 = (-abs(asfloat(r0.wwww))) + (1.0f).xxxx;
                    r0.w = asuint((fxo_shader_fxo_precise_3868)).w;
                    r0.w = asuint((log2(asfloat(r0.wwww)))).w;
                    precise float4 fxo_shader_fxo_precise_4036 = asfloat(r0.wwww) * float4(alphaFadeAmountFresnel.x, alphaFadeAmountFresnel.y, alphaFadeAmountFresnel.z, alphaFadeAmountFresnel.w).zzzz;
                    r0.w = asuint((fxo_shader_fxo_precise_4036)).w;
                    r0.w = asuint((exp2(asfloat(r0.wwww)))).w;
                    precise float4 fxo_shader_fxo_precise_4300 = (-v2.xyzx) + float4(FreshnelColor.x, FreshnelColor.y, FreshnelColor.z, FreshnelColor.w).xyzx;
                    r2.xyz = asuint((fxo_shader_fxo_precise_4300)).xyz;
                    precise float4 fxo_shader_fxo_precise_4479 = mad((-v2.wwww), float4(alphaFadeAmountFresnel.x, alphaFadeAmountFresnel.y, alphaFadeAmountFresnel.z, alphaFadeAmountFresnel.w).wwww, (-v2.wwww));
                    r2.w = asuint((fxo_shader_fxo_precise_4479)).w;
                    precise float4 fxo_shader_fxo_precise_4706 = mad(asfloat(r0.wwww), asfloat(r2.xyzw), v2.xyzw);
                    r2.xyzw = asuint((fxo_shader_fxo_precise_4706)).xyzw;
                    precise float4 fxo_shader_fxo_precise_4843 = (-asfloat(r2.wwww)) + float4(diffuseUVSpeedAlphaOffset.x, diffuseUVSpeedAlphaOffset.y, diffuseUVSpeedAlphaOffset.z, diffuseUVSpeedAlphaOffset.w).zzzz;
                    r0.w = asuint((fxo_shader_fxo_precise_4843)).w;
                    precise float4 fxo_shader_fxo_precise_5075 = abs(asfloat(r0.wwww)) * float4(distortion_UV_Speed_Amount.x, distortion_UV_Speed_Amount.y, distortion_UV_Speed_Amount.z, distortion_UV_Speed_Amount.w).zwzz;
                    r3.xy = asuint((fxo_shader_fxo_precise_5075)).xy;
                    precise float4 fxo_shader_fxo_precise_5315 = mad(float4(g_time.x, g_time.y, g_time.z, g_time.w).xxxx, float4(diffuseUVSpeedAlphaOffset.x, diffuseUVSpeedAlphaOffset.y, diffuseUVSpeedAlphaOffset.z, diffuseUVSpeedAlphaOffset.w).xxxy, v3.xxxy);
                    r3.zw = asuint((fxo_shader_fxo_precise_5315)).zw;
                    precise float4 fxo_shader_fxo_precise_5594 = mad(asfloat(r3.xyxx), float4(0.5f, 0.5f, 0.0f, 0.0f), asfloat(r3.zwzz));
                    o1.xy = (fxo_shader_fxo_precise_5594).xy;
                    o1.zw = ((-asfloat(r3.xxxy))).zw;
                    precise float4 fxo_shader_fxo_precise_5780 = mad(float4(g_time.x, g_time.y, g_time.z, g_time.w).xxxx, float4(distortion_UV_Speed_Amount.x, distortion_UV_Speed_Amount.y, distortion_UV_Speed_Amount.z, distortion_UV_Speed_Amount.w).xyxx, v3.xyxx);
                    o2.xy = (fxo_shader_fxo_precise_5780).xy;
                    r1.x = asuint(((1.0f).xxxx)).x;
                    r3.x = asuint((dot(float4(g_sh9[0].x, g_sh9[0].y, g_sh9[0].z, g_sh9[0].w).xyzw.xyzw, asfloat(r1.xyzw).xyzw).xxxx)).x;
                    r3.y = asuint((dot(float4(g_sh9[1].x, g_sh9[1].y, g_sh9[1].z, g_sh9[1].w).xyzw.xyzw, asfloat(r1.xyzw).xyzw).xxxx)).y;
                    r3.z = asuint((dot(float4(g_sh9[2].x, g_sh9[2].y, g_sh9[2].z, g_sh9[2].w).xyzw.xyzw, asfloat(r1.xyzw).xyzw).xxxx)).z;
                    r1.xyz = asuint((max(asfloat(r3.xyzx), float4(1e-04f, 1e-04f, 1e-04f, 0.0f)))).xyz;
                    precise float4 fxo_shader_fxo_precise_6539 = asfloat(r1.xyzx) * float4(lightMultipliers.x, lightMultipliers.y, lightMultipliers.z, lightMultipliers.w).zzzz;
                    r1.xyz = asuint((fxo_shader_fxo_precise_6539)).xyz;
                    precise float4 fxo_shader_fxo_precise_6736 = mad(float4(lightMultipliers.x, lightMultipliers.y, lightMultipliers.z, lightMultipliers.w).yyyy, float4(g_sunLight.m_color.x, g_sunLight.m_color.y, g_sunLight.m_color.z, g_sunLight.m_color.w).xyzx, asfloat(r1.xyzx));
                    r1.xyz = asuint((fxo_shader_fxo_precise_6736)).xyz;
                    precise float4 fxo_shader_fxo_precise_7038 = asfloat(r1.xyzx) + float4(selfIllumLight.x, selfIllumLight.y, selfIllumLight.z, g_visibilityTunnelCompensation).xyzx;
                    r1.xyz = asuint((fxo_shader_fxo_precise_7038)).xyz;
                    precise float4 fxo_shader_fxo_precise_7241 = asfloat(r1.xyzx) * asfloat(r2.xyzx);
                    r2.xyz = asuint((fxo_shader_fxo_precise_7241)).xyz;
                    precise float4 fxo_shader_fxo_precise_7363 = asfloat(r2.xyzw) * float4(TintlColor.x, TintlColor.y, TintlColor.z, TintlColor.w).xyzw;
                    o3.xyzw = (fxo_shader_fxo_precise_7363).xyzw;
                    precise float4 fxo_shader_fxo_precise_7530 = asfloat(r0.xyzx) + (-float4(g_cameraPos.x, g_cameraPos.y, g_cameraPos.z, g_cameraPos.w).xyzx);
                    r1.xyz = asuint((fxo_shader_fxo_precise_7530)).xyz;
                    r0.w = asuint((asfloat(((0.001f).xxxx < abs(asfloat(r1.yyyy))) ? 0xffffffffu : 0u))).w;
                    r0.w = asuint((asuint(asfloat(r0.wwww)) != 0u ? asfloat(r1.yyyy) : (0.001f).xxxx)).w;
                    r1.x = asuint((dot(asfloat(r1.xyzx).xyz, asfloat(r1.xyzx).xyz).xxxx)).x;
                    precise float4 fxo_shader_fxo_precise_7965 = asfloat(r0.wwww) * float4(g_fogParams.m_densityHeightFalloffDistance.x, g_fogParams.m_densityHeightFalloffDistance.y, g_fogParams.m_densityHeightFalloffDistance.z, g_fogParams.m_densityHeightFalloffDistance.w).yyyy;
                    r0.w = asuint((fxo_shader_fxo_precise_7965)).w;
                    r1.y = asuint((exp2((-asfloat(r0.wwww))))).y;
                    precise float4 fxo_shader_fxo_precise_8312 = (-asfloat(r1.yyyy)) + (1.0f).xxxx;
                    r1.y = asuint((fxo_shader_fxo_precise_8312)).y;
                    precise float4 fxo_shader_fxo_precise_8428 = asfloat(r1.yyyy) * float4(g_fogParamsView.x, g_fogParamsView.y, g_fogParamsView.z, g_fogParamsView.w).xxxx;
                    r1.y = asuint((fxo_shader_fxo_precise_8428)).y;
                    precise float4 fxo_shader_fxo_precise_8617 = asfloat(r1.yyyy) / asfloat(r0.wwww);
                    r0.w = asuint((fxo_shader_fxo_precise_8617)).w;
                    r1.y = asuint((rsqrt(asfloat(r1.xxxx)))).y;
                    precise float4 fxo_shader_fxo_precise_8783 = mad(asfloat(r1.xxxx), asfloat(r1.yyyy), (-float4(g_fogParams.m_densityHeightFalloffDistance.x, g_fogParams.m_densityHeightFalloffDistance.y, g_fogParams.m_densityHeightFalloffDistance.z, g_fogParams.m_densityHeightFalloffDistance.w).zzzz));
                    r1.x = asuint((fxo_shader_fxo_precise_8783)).x;
                    r1.x = asuint((max(asfloat(r1.xxxx), (0.0f).xxxx))).x;
                    precise float4 fxo_shader_fxo_precise_9164 = asfloat(r0.wwww) * asfloat(r1.xxxx);
                    r0.w = asuint((fxo_shader_fxo_precise_9164)).w;
                    r0.w = asuint((exp2((-asfloat(r0.wwww))))).w;
                    r0.w = asuint((min(asfloat(r0.wwww), (1.0f).xxxx))).w;
                    precise float4 fxo_shader_fxo_precise_9391 = (-asfloat(r0.wwww)) + (1.0f).xxxx;
                    r0.w = asuint((fxo_shader_fxo_precise_9391)).w;
                    precise float4 fxo_shader_fxo_precise_9507 = (-asfloat(r0.wwww)) + (1.0f).xxxx;
                    r1.x = asuint((fxo_shader_fxo_precise_9507)).x;
                    precise float4 fxo_shader_fxo_precise_9623 = asfloat(r0.xzxz) + (-float4(g_fogParams.m_innerBB.x, g_fogParams.m_innerBB.y, g_fogParams.m_innerBB.z, g_fogParams.m_innerBB.w).xyzw);
                    r2.xyzw = asuint((fxo_shader_fxo_precise_9623)).xyzw;
                    o5.xyz = (asfloat(r0.xyzx)).xyz;
                    precise float4 fxo_shader_fxo_precise_9882 = mad((-asfloat(r0.yyyy)), (0.001f).xxxx, float4(g_fogParams.m_scatterStartEnabled.x, g_fogParams.m_scatterStartEnabled.y, g_fogParams.m_scatterStartEnabled.z, g_fogParams.m_scatterStartEnabled.w).zzzz);
                    r0.x = asuint((fxo_shader_fxo_precise_9882)).x;
                    precise float4 fxo_shader_fxo_precise_10163 = saturate(asfloat(r0.xxxx) * float4(g_fogParams.m_scatterStartEnabled.x, g_fogParams.m_scatterStartEnabled.y, g_fogParams.m_scatterStartEnabled.z, g_fogParams.m_scatterStartEnabled.w).wwww);
                    r0.x = asuint((fxo_shader_fxo_precise_10163)).x;
                    precise float4 fxo_shader_fxo_precise_10436 = saturate(asfloat(r2.xyzw) * float4(g_fogParams.m_outerBB.x, g_fogParams.m_outerBB.y, g_fogParams.m_outerBB.z, g_fogParams.m_outerBB.w).xyzw);
                    r2.xyzw = asuint((fxo_shader_fxo_precise_10436)).xyzw;
                    r0.yz = asuint((max(asfloat(r2.yywy), asfloat(r2.xxzx)))).yz;
                }
                else {
                    precise float4 fxo_shader_fxo_precise_1701 = mad(asfloat(r0.zzzz), float4(g_viewProjMat[2][0], g_viewProjMat[2][1], g_viewProjMat[2][2], g_viewProjMat[2][3]).xyzw, asfloat(r3.xyzw));
                    r3.xyzw = asuint((fxo_shader_fxo_precise_1701)).xyzw;
                    precise float4 fxo_shader_fxo_precise_1926 = asfloat(r3.xyzw) + float4(g_viewProjMat[3][0], g_viewProjMat[3][1], g_viewProjMat[3][2], g_viewProjMat[3][3]).xyzw;
                    r3.xyzw = asuint((fxo_shader_fxo_precise_1926)).xyzw;
                    precise float4 fxo_shader_fxo_precise_2129 = asfloat(r3.zzzz) + (-float4(diffuseUVSpeedAlphaOffset.x, diffuseUVSpeedAlphaOffset.y, diffuseUVSpeedAlphaOffset.z, diffuseUVSpeedAlphaOffset.w).wwww);
                    o0.z = (fxo_shader_fxo_precise_2129).z;
                    o0.xyw = (asfloat(r3.xyxw)).xyw;
                    o5.w = (asfloat(r3.wwww)).w;
                    precise float4 fxo_shader_fxo_precise_2423 = mad(float4(g_time.x, g_time.y, g_time.z, g_time.w).xxxx, float4(diffuseUVSpeedAlphaOffset.x, diffuseUVSpeedAlphaOffset.y, diffuseUVSpeedAlphaOffset.z, diffuseUVSpeedAlphaOffset.w).xxyx, v3.xxyx);
                    r1.yz = asuint((fxo_shader_fxo_precise_2423)).yz;
                    precise float4 fxo_shader_fxo_precise_2702 = (-v2.wwww) + float4(diffuseUVSpeedAlphaOffset.x, diffuseUVSpeedAlphaOffset.y, diffuseUVSpeedAlphaOffset.z, diffuseUVSpeedAlphaOffset.w).zzzz;
                    r0.w = asuint((fxo_shader_fxo_precise_2702)).w;
                    precise float4 fxo_shader_fxo_precise_2925 = abs(asfloat(r0.wwww)) * float4(distortion_UV_Speed_Amount.x, distortion_UV_Speed_Amount.y, distortion_UV_Speed_Amount.z, distortion_UV_Speed_Amount.w).zzzw;
                    r2.yw = asuint((fxo_shader_fxo_precise_2925)).yw;
                    precise float4 fxo_shader_fxo_precise_3165 = mad(asfloat(r2.ywyy), float4(0.5f, 0.5f, 0.0f, 0.0f), asfloat(r1.yzyy));
                    o1.xy = (fxo_shader_fxo_precise_3165).xy;
                    o1.zw = ((-asfloat(r2.yyyw))).zw;
                    precise float4 fxo_shader_fxo_precise_3347 = mad(float4(g_time.x, g_time.y, g_time.z, g_time.w).xxxx, float4(distortion_UV_Speed_Amount.x, distortion_UV_Speed_Amount.y, distortion_UV_Speed_Amount.z, distortion_UV_Speed_Amount.w).xyxx, v3.xyxx);
                    o2.xy = (fxo_shader_fxo_precise_3347).xy;
                    r1.y = (asuint(v1.xxxx) >> ((8u).xxxx & 31u)).y;
                    r1.z = (asuint(v1.xxxx) >> ((16u).xxxx & 31u)).z;
                    r1.yz = (r1.yyzy & uint4(0u, 255u, 255u, 0u)).yz;
                    r3.yz = asuint((float4(r1.yyzy))).yz;
                    r0.w = (asuint(v1.xxxx) & (255u).xxxx).w;
                    r3.x = asuint((float4(r0.wwww))).x;
                    precise float4 fxo_shader_fxo_precise_3911 = mad(asfloat(r3.xxyz), float4(0.0f, 0.007874016f, 0.007874016f, 0.007874016f), float4(0.0f, -1.0f, -1.0f, -1.0f));
                    r1.yzw = asuint((fxo_shader_fxo_precise_3911)).yzw;
                    precise float4 fxo_shader_fxo_precise_4082 = asfloat(r2.zzzx) * asfloat(r1.zzzy);
                    r2.yw = asuint((fxo_shader_fxo_precise_4082)).yw;
                    precise float4 fxo_shader_fxo_precise_4202 = asfloat(r1.xxxx) * asfloat(r1.wwww);
                    r2.z = asuint((fxo_shader_fxo_precise_4202)).z;
                    r0.w = asuint((dot(asfloat(r2.yzwy).xyz, asfloat(r2.yzwy).xyz).xxxx)).w;
                    r0.w = asuint((rsqrt(asfloat(r0.wwww)))).w;
                    precise float4 fxo_shader_fxo_precise_4445 = asfloat(r0.wwww) * asfloat(r2.yyzw);
                    r1.yzw = asuint((fxo_shader_fxo_precise_4445)).yzw;
                    r1.x = asuint(((1.0f).xxxx)).x;
                    r2.x = asuint((dot(float4(g_sh9[0].x, g_sh9[0].y, g_sh9[0].z, g_sh9[0].w).xyzw.xyzw, asfloat(r1.xyzw).xyzw).xxxx)).x;
                    r2.y = asuint((dot(float4(g_sh9[1].x, g_sh9[1].y, g_sh9[1].z, g_sh9[1].w).xyzw.xyzw, asfloat(r1.xyzw).xyzw).xxxx)).y;
                    r2.z = asuint((dot(float4(g_sh9[2].x, g_sh9[2].y, g_sh9[2].z, g_sh9[2].w).xyzw.xyzw, asfloat(r1.xyzw).xyzw).xxxx)).z;
                    r1.xyz = asuint((max(asfloat(r2.xyzx), float4(1e-04f, 1e-04f, 1e-04f, 0.0f)))).xyz;
                    precise float4 fxo_shader_fxo_precise_5051 = asfloat(r1.xyzx) * float4(lightMultipliers.x, lightMultipliers.y, lightMultipliers.z, lightMultipliers.w).zzzz;
                    r1.xyz = asuint((fxo_shader_fxo_precise_5051)).xyz;
                    precise float4 fxo_shader_fxo_precise_5248 = mad(float4(lightMultipliers.x, lightMultipliers.y, lightMultipliers.z, lightMultipliers.w).yyyy, float4(g_sunLight.m_color.x, g_sunLight.m_color.y, g_sunLight.m_color.z, g_sunLight.m_color.w).xyzx, asfloat(r1.xyzx));
                    r1.xyz = asuint((fxo_shader_fxo_precise_5248)).xyz;
                    precise float4 fxo_shader_fxo_precise_5550 = asfloat(r1.xyzx) + float4(selfIllumLight.x, selfIllumLight.y, selfIllumLight.z, g_visibilityTunnelCompensation).xyzx;
                    r1.xyz = asuint((fxo_shader_fxo_precise_5550)).xyz;
                    precise float4 fxo_shader_fxo_precise_5753 = asfloat(r1.xyzx) * v2.xyzx;
                    r1.xyz = asuint((fxo_shader_fxo_precise_5753)).xyz;
                    r1.w = asuint((v2.wwww)).w;
                    precise float4 fxo_shader_fxo_precise_5898 = asfloat(r1.xyzw) * float4(TintlColor.x, TintlColor.y, TintlColor.z, TintlColor.w).xyzw;
                    o3.xyzw = (fxo_shader_fxo_precise_5898).xyzw;
                    precise float4 fxo_shader_fxo_precise_6065 = asfloat(r0.xyzx) + (-float4(g_cameraPos.x, g_cameraPos.y, g_cameraPos.z, g_cameraPos.w).xyzx);
                    r1.xyz = asuint((fxo_shader_fxo_precise_6065)).xyz;
                    r0.w = asuint((asfloat(((0.001f).xxxx < abs(asfloat(r1.yyyy))) ? 0xffffffffu : 0u))).w;
                    r0.w = asuint((asuint(asfloat(r0.wwww)) != 0u ? asfloat(r1.yyyy) : (0.001f).xxxx)).w;
                    r1.x = asuint((dot(asfloat(r1.xyzx).xyz, asfloat(r1.xyzx).xyz).xxxx)).x;
                    precise float4 fxo_shader_fxo_precise_6500 = asfloat(r0.wwww) * float4(g_fogParams.m_densityHeightFalloffDistance.x, g_fogParams.m_densityHeightFalloffDistance.y, g_fogParams.m_densityHeightFalloffDistance.z, g_fogParams.m_densityHeightFalloffDistance.w).yyyy;
                    r0.w = asuint((fxo_shader_fxo_precise_6500)).w;
                    r1.y = asuint((exp2((-asfloat(r0.wwww))))).y;
                    precise float4 fxo_shader_fxo_precise_6847 = (-asfloat(r1.yyyy)) + (1.0f).xxxx;
                    r1.y = asuint((fxo_shader_fxo_precise_6847)).y;
                    precise float4 fxo_shader_fxo_precise_6963 = asfloat(r1.yyyy) * float4(g_fogParamsView.x, g_fogParamsView.y, g_fogParamsView.z, g_fogParamsView.w).xxxx;
                    r1.y = asuint((fxo_shader_fxo_precise_6963)).y;
                    precise float4 fxo_shader_fxo_precise_7152 = asfloat(r1.yyyy) / asfloat(r0.wwww);
                    r0.w = asuint((fxo_shader_fxo_precise_7152)).w;
                    r1.y = asuint((rsqrt(asfloat(r1.xxxx)))).y;
                    precise float4 fxo_shader_fxo_precise_7318 = mad(asfloat(r1.xxxx), asfloat(r1.yyyy), (-float4(g_fogParams.m_densityHeightFalloffDistance.x, g_fogParams.m_densityHeightFalloffDistance.y, g_fogParams.m_densityHeightFalloffDistance.z, g_fogParams.m_densityHeightFalloffDistance.w).zzzz));
                    r1.x = asuint((fxo_shader_fxo_precise_7318)).x;
                    r1.x = asuint((max(asfloat(r1.xxxx), (0.0f).xxxx))).x;
                    precise float4 fxo_shader_fxo_precise_7699 = asfloat(r0.wwww) * asfloat(r1.xxxx);
                    r0.w = asuint((fxo_shader_fxo_precise_7699)).w;
                    r0.w = asuint((exp2((-asfloat(r0.wwww))))).w;
                    r0.w = asuint((min(asfloat(r0.wwww), (1.0f).xxxx))).w;
                    precise float4 fxo_shader_fxo_precise_7926 = (-asfloat(r0.wwww)) + (1.0f).xxxx;
                    r0.w = asuint((fxo_shader_fxo_precise_7926)).w;
                    precise float4 fxo_shader_fxo_precise_8042 = (-asfloat(r0.wwww)) + (1.0f).xxxx;
                    r1.x = asuint((fxo_shader_fxo_precise_8042)).x;
                    precise float4 fxo_shader_fxo_precise_8158 = asfloat(r0.xzxz) + (-float4(g_fogParams.m_innerBB.x, g_fogParams.m_innerBB.y, g_fogParams.m_innerBB.z, g_fogParams.m_innerBB.w).xyzw);
                    r2.xyzw = asuint((fxo_shader_fxo_precise_8158)).xyzw;
                    o5.xyz = (asfloat(r0.xyzx)).xyz;
                    precise float4 fxo_shader_fxo_precise_8417 = mad((-asfloat(r0.yyyy)), (0.001f).xxxx, float4(g_fogParams.m_scatterStartEnabled.x, g_fogParams.m_scatterStartEnabled.y, g_fogParams.m_scatterStartEnabled.z, g_fogParams.m_scatterStartEnabled.w).zzzz);
                    r0.x = asuint((fxo_shader_fxo_precise_8417)).x;
                    precise float4 fxo_shader_fxo_precise_8698 = saturate(asfloat(r0.xxxx) * float4(g_fogParams.m_scatterStartEnabled.x, g_fogParams.m_scatterStartEnabled.y, g_fogParams.m_scatterStartEnabled.z, g_fogParams.m_scatterStartEnabled.w).wwww);
                    r0.x = asuint((fxo_shader_fxo_precise_8698)).x;
                    precise float4 fxo_shader_fxo_precise_8969 = saturate(asfloat(r2.xyzw) * float4(g_fogParams.m_outerBB.x, g_fogParams.m_outerBB.y, g_fogParams.m_outerBB.z, g_fogParams.m_outerBB.w).xyzw);
                    r2.xyzw = asuint((fxo_shader_fxo_precise_8969)).xyzw;
                    r0.yz = asuint((max(asfloat(r2.yywy), asfloat(r2.xxzx)))).yz;
                }
            }
            else {
                if (fxo_selection0 == true) {
                    precise float4 fxo_shader_fxo_precise_1701 = mad(asfloat(r0.zzzz), float4(g_viewProjMat[2][0], g_viewProjMat[2][1], g_viewProjMat[2][2], g_viewProjMat[2][3]).xyzw, asfloat(r3.xyzw));
                    r3.xyzw = asuint((fxo_shader_fxo_precise_1701)).xyzw;
                    precise float4 fxo_shader_fxo_precise_1926 = asfloat(r3.xyzw) + float4(g_viewProjMat[3][0], g_viewProjMat[3][1], g_viewProjMat[3][2], g_viewProjMat[3][3]).xyzw;
                    r3.xyzw = asuint((fxo_shader_fxo_precise_1926)).xyzw;
                    precise float4 fxo_shader_fxo_precise_2129 = asfloat(r3.zzzz) + (-float4(diffuseUVSpeedAlphaOffset.x, diffuseUVSpeedAlphaOffset.y, diffuseUVSpeedAlphaOffset.z, diffuseUVSpeedAlphaOffset.w).wwww);
                    o0.z = (fxo_shader_fxo_precise_2129).z;
                    o0.xyw = (asfloat(r3.xyxw)).xyw;
                    o5.w = (asfloat(r3.wwww)).w;
                    r1.y = (asuint(v1.xxxx) >> ((8u).xxxx & 31u)).y;
                    r1.z = (asuint(v1.xxxx) >> ((16u).xxxx & 31u)).z;
                    r1.yz = (r1.yyzy & uint4(0u, 255u, 255u, 0u)).yz;
                    r3.yz = asuint((float4(r1.yyzy))).yz;
                    r0.w = (asuint(v1.xxxx) & (255u).xxxx).w;
                    r3.x = asuint((float4(r0.wwww))).x;
                    precise float4 fxo_shader_fxo_precise_2712 = mad(asfloat(r3.xxyz), float4(0.0f, 0.007874016f, 0.007874016f, 0.007874016f), float4(0.0f, -1.0f, -1.0f, -1.0f));
                    r1.yzw = asuint((fxo_shader_fxo_precise_2712)).yzw;
                    precise float4 fxo_shader_fxo_precise_2879 = asfloat(r2.xzxx) * asfloat(r1.yzyy);
                    r2.xy = asuint((fxo_shader_fxo_precise_2879)).xy;
                    precise float4 fxo_shader_fxo_precise_2999 = asfloat(r1.xxxx) * asfloat(r1.wwww);
                    r2.z = asuint((fxo_shader_fxo_precise_2999)).z;
                    r0.w = asuint((dot(asfloat(r2.xyzx).xyz, asfloat(r2.xyzx).xyz).xxxx)).w;
                    r0.w = asuint((rsqrt(asfloat(r0.wwww)))).w;
                    precise float4 fxo_shader_fxo_precise_3242 = asfloat(r0.wwww) * asfloat(r2.xyzx);
                    r1.xyz = asuint((fxo_shader_fxo_precise_3242)).xyz;
                    precise float4 fxo_shader_fxo_precise_3364 = (-asfloat(r0.xyzx)) + float4(g_cameraPos.x, g_cameraPos.y, g_cameraPos.z, g_cameraPos.w).xyzx;
                    r2.xyz = asuint((fxo_shader_fxo_precise_3364)).xyz;
                    r0.w = asuint((dot(asfloat(r2.xyzx).xyz, asfloat(r2.xyzx).xyz).xxxx)).w;
                    r0.w = asuint((rsqrt(asfloat(r0.wwww)))).w;
                    precise float4 fxo_shader_fxo_precise_3669 = asfloat(r0.wwww) * asfloat(r2.xyzx);
                    r2.xyz = asuint((fxo_shader_fxo_precise_3669)).xyz;
                    r0.w = asuint((dot(asfloat(r2.xyzx).xyz, asfloat(r1.xyzx).xyz).xxxx)).w;
                    precise float4 fxo_shader_fxo_precise_3868 = (-abs(asfloat(r0.wwww))) + (1.0f).xxxx;
                    r0.w = asuint((fxo_shader_fxo_precise_3868)).w;
                    r0.w = asuint((log2(asfloat(r0.wwww)))).w;
                    precise float4 fxo_shader_fxo_precise_4036 = asfloat(r0.wwww) * float4(alphaFadeAmountFresnel.x, alphaFadeAmountFresnel.y, alphaFadeAmountFresnel.z, alphaFadeAmountFresnel.w).zzzz;
                    r0.w = asuint((fxo_shader_fxo_precise_4036)).w;
                    r0.w = asuint((exp2(asfloat(r0.wwww)))).w;
                    precise float4 fxo_shader_fxo_precise_4300 = (-v2.xyzx) + float4(FreshnelColor.x, FreshnelColor.y, FreshnelColor.z, FreshnelColor.w).xyzx;
                    r1.xyz = asuint((fxo_shader_fxo_precise_4300)).xyz;
                    precise float4 fxo_shader_fxo_precise_4479 = mad((-v2.wwww), float4(alphaFadeAmountFresnel.x, alphaFadeAmountFresnel.y, alphaFadeAmountFresnel.z, alphaFadeAmountFresnel.w).wwww, (-v2.wwww));
                    r1.w = asuint((fxo_shader_fxo_precise_4479)).w;
                    precise float4 fxo_shader_fxo_precise_4706 = mad(asfloat(r0.wwww), asfloat(r1.xyzw), v2.xyzw);
                    r1.xyzw = asuint((fxo_shader_fxo_precise_4706)).xyzw;
                    precise float4 fxo_shader_fxo_precise_4843 = (-asfloat(r1.wwww)) + float4(diffuseUVSpeedAlphaOffset.x, diffuseUVSpeedAlphaOffset.y, diffuseUVSpeedAlphaOffset.z, diffuseUVSpeedAlphaOffset.w).zzzz;
                    r0.w = asuint((fxo_shader_fxo_precise_4843)).w;
                    precise float4 fxo_shader_fxo_precise_5075 = asfloat(r1.xyzw) * float4(TintlColor.x, TintlColor.y, TintlColor.z, TintlColor.w).xyzw;
                    o3.xyzw = (fxo_shader_fxo_precise_5075).xyzw;
                    precise float4 fxo_shader_fxo_precise_5242 = abs(asfloat(r0.wwww)) * float4(distortion_UV_Speed_Amount.x, distortion_UV_Speed_Amount.y, distortion_UV_Speed_Amount.z, distortion_UV_Speed_Amount.w).zwzz;
                    r1.xy = asuint((fxo_shader_fxo_precise_5242)).xy;
                    precise float4 fxo_shader_fxo_precise_5482 = mad(float4(g_time.x, g_time.y, g_time.z, g_time.w).xxxx, float4(diffuseUVSpeedAlphaOffset.x, diffuseUVSpeedAlphaOffset.y, diffuseUVSpeedAlphaOffset.z, diffuseUVSpeedAlphaOffset.w).xxxy, v3.xxxy);
                    r1.zw = asuint((fxo_shader_fxo_precise_5482)).zw;
                    precise float4 fxo_shader_fxo_precise_5761 = mad(asfloat(r1.xyxx), float4(0.5f, 0.5f, 0.0f, 0.0f), asfloat(r1.zwzz));
                    o1.xy = (fxo_shader_fxo_precise_5761).xy;
                    o1.zw = ((-asfloat(r1.xxxy))).zw;
                    precise float4 fxo_shader_fxo_precise_5947 = mad(float4(g_time.x, g_time.y, g_time.z, g_time.w).xxxx, float4(distortion_UV_Speed_Amount.x, distortion_UV_Speed_Amount.y, distortion_UV_Speed_Amount.z, distortion_UV_Speed_Amount.w).xyxx, v3.xyxx);
                    o2.xy = (fxo_shader_fxo_precise_5947).xy;
                    precise float4 fxo_shader_fxo_precise_6222 = asfloat(r0.xyzx) + (-float4(g_cameraPos.x, g_cameraPos.y, g_cameraPos.z, g_cameraPos.w).xyzx);
                    r1.xyz = asuint((fxo_shader_fxo_precise_6222)).xyz;
                    r0.w = asuint((asfloat(((0.001f).xxxx < abs(asfloat(r1.yyyy))) ? 0xffffffffu : 0u))).w;
                    r0.w = asuint((asuint(asfloat(r0.wwww)) != 0u ? asfloat(r1.yyyy) : (0.001f).xxxx)).w;
                    r1.x = asuint((dot(asfloat(r1.xyzx).xyz, asfloat(r1.xyzx).xyz).xxxx)).x;
                    precise float4 fxo_shader_fxo_precise_6657 = asfloat(r0.wwww) * float4(g_fogParams.m_densityHeightFalloffDistance.x, g_fogParams.m_densityHeightFalloffDistance.y, g_fogParams.m_densityHeightFalloffDistance.z, g_fogParams.m_densityHeightFalloffDistance.w).yyyy;
                    r0.w = asuint((fxo_shader_fxo_precise_6657)).w;
                    r1.y = asuint((exp2((-asfloat(r0.wwww))))).y;
                    precise float4 fxo_shader_fxo_precise_7004 = (-asfloat(r1.yyyy)) + (1.0f).xxxx;
                    r1.y = asuint((fxo_shader_fxo_precise_7004)).y;
                    precise float4 fxo_shader_fxo_precise_7120 = asfloat(r1.yyyy) * float4(g_fogParamsView.x, g_fogParamsView.y, g_fogParamsView.z, g_fogParamsView.w).xxxx;
                    r1.y = asuint((fxo_shader_fxo_precise_7120)).y;
                    precise float4 fxo_shader_fxo_precise_7309 = asfloat(r1.yyyy) / asfloat(r0.wwww);
                    r0.w = asuint((fxo_shader_fxo_precise_7309)).w;
                    r1.y = asuint((rsqrt(asfloat(r1.xxxx)))).y;
                    precise float4 fxo_shader_fxo_precise_7475 = mad(asfloat(r1.xxxx), asfloat(r1.yyyy), (-float4(g_fogParams.m_densityHeightFalloffDistance.x, g_fogParams.m_densityHeightFalloffDistance.y, g_fogParams.m_densityHeightFalloffDistance.z, g_fogParams.m_densityHeightFalloffDistance.w).zzzz));
                    r1.x = asuint((fxo_shader_fxo_precise_7475)).x;
                    r1.x = asuint((max(asfloat(r1.xxxx), (0.0f).xxxx))).x;
                    precise float4 fxo_shader_fxo_precise_7856 = asfloat(r0.wwww) * asfloat(r1.xxxx);
                    r0.w = asuint((fxo_shader_fxo_precise_7856)).w;
                    r0.w = asuint((exp2((-asfloat(r0.wwww))))).w;
                    r0.w = asuint((min(asfloat(r0.wwww), (1.0f).xxxx))).w;
                    precise float4 fxo_shader_fxo_precise_8083 = (-asfloat(r0.wwww)) + (1.0f).xxxx;
                    r0.w = asuint((fxo_shader_fxo_precise_8083)).w;
                    precise float4 fxo_shader_fxo_precise_8199 = (-asfloat(r0.wwww)) + (1.0f).xxxx;
                    r1.x = asuint((fxo_shader_fxo_precise_8199)).x;
                    precise float4 fxo_shader_fxo_precise_8315 = asfloat(r0.xzxz) + (-float4(g_fogParams.m_innerBB.x, g_fogParams.m_innerBB.y, g_fogParams.m_innerBB.z, g_fogParams.m_innerBB.w).xyzw);
                    r2.xyzw = asuint((fxo_shader_fxo_precise_8315)).xyzw;
                    o5.xyz = (asfloat(r0.xyzx)).xyz;
                    precise float4 fxo_shader_fxo_precise_8574 = mad((-asfloat(r0.yyyy)), (0.001f).xxxx, float4(g_fogParams.m_scatterStartEnabled.x, g_fogParams.m_scatterStartEnabled.y, g_fogParams.m_scatterStartEnabled.z, g_fogParams.m_scatterStartEnabled.w).zzzz);
                    r0.x = asuint((fxo_shader_fxo_precise_8574)).x;
                    precise float4 fxo_shader_fxo_precise_8855 = saturate(asfloat(r0.xxxx) * float4(g_fogParams.m_scatterStartEnabled.x, g_fogParams.m_scatterStartEnabled.y, g_fogParams.m_scatterStartEnabled.z, g_fogParams.m_scatterStartEnabled.w).wwww);
                    r0.x = asuint((fxo_shader_fxo_precise_8855)).x;
                    precise float4 fxo_shader_fxo_precise_9126 = saturate(asfloat(r2.xyzw) * float4(g_fogParams.m_outerBB.x, g_fogParams.m_outerBB.y, g_fogParams.m_outerBB.z, g_fogParams.m_outerBB.w).xyzw);
                    r2.xyzw = asuint((fxo_shader_fxo_precise_9126)).xyzw;
                    r0.yz = asuint((max(asfloat(r2.yywy), asfloat(r2.xxzx)))).yz;
                }
                else {

                    v0.xyzw = input.position0;
                    v1.x = asfloat(input.normal0);
                    v2.xyzw = input.color0;
                    v3.xy = input.texcoord0;

                    r0.x = asuint((dot(float4(g_world[2][0], g_world[2][1], g_world[2][2], g_world[2][3]).xyzx.xyz, float4(g_world[2][0], g_world[2][1], g_world[2][2], g_world[2][3]).xyzx.xyz).xxxx)).x;
                    r0.x = asuint((sqrt(asfloat(r0.xxxx)))).x;
                    r1.x = asuint((v0.zzzz)).x;
                    r1.y = asuint(((1.0f).xxxx)).y;
                    r0.y = asuint((float4(g_world[3][0], g_world[3][1], g_world[3][2], g_world[3][3]).zzzz)).y;
                    r0.z = asuint((dot(asfloat(r1.xyxx).xy, asfloat(r0.xyxx).xy).xxxx)).z;
                    r0.w = asuint((dot(float4(g_world[1][0], g_world[1][1], g_world[1][2], g_world[1][3]).xyzx.xyz, float4(g_world[1][0], g_world[1][1], g_world[1][2], g_world[1][3]).xyzx.xyz).xxxx)).w;
                    r1.z = asuint((sqrt(asfloat(r0.wwww)))).z;
                    r2.xz = asuint((v0.xxyx)).xz;
                    r2.yw = asuint((float4(0.0f, 1.0f, 0.0f, 1.0f))).yw;
                    r1.yw = asuint((float4(g_world[3][0], g_world[3][1], g_world[3][2], g_world[3][3]).xxxy)).yw;
                    r0.y = asuint((dot(asfloat(r2.zwzz).xy, asfloat(r1.zwzz).xy).xxxx)).y;
                    precise float4 fxo_shader_fxo_precise_966 = asfloat(r0.yyyy) * float4(g_viewProjMat[1][0], g_viewProjMat[1][1], g_viewProjMat[1][2], g_viewProjMat[1][3]).xyzw;
                    r3.xyzw = asuint((fxo_shader_fxo_precise_966)).xyzw;
                    r0.w = asuint((dot(float4(g_world[0][0], g_world[0][1], g_world[0][2], g_world[0][3]).xyzx.xyz, float4(g_world[0][0], g_world[0][1], g_world[0][2], g_world[0][3]).xyzx.xyz).xxxx)).w;
                    r1.x = asuint((sqrt(asfloat(r0.wwww)))).x;
                    r0.x = asuint((dot(asfloat(r2.xyxx).xy, asfloat(r1.xyxx).xy).xxxx)).x;
                    precise float4 fxo_shader_fxo_precise_1476 = mad(asfloat(r0.xxxx), float4(g_viewProjMat[0][0], g_viewProjMat[0][1], g_viewProjMat[0][2], g_viewProjMat[0][3]).xyzw, asfloat(r3.xyzw));
                    r1.xyzw = asuint((fxo_shader_fxo_precise_1476)).xyzw;
                    precise float4 fxo_shader_fxo_precise_1701 = mad(asfloat(r0.zzzz), float4(g_viewProjMat[2][0], g_viewProjMat[2][1], g_viewProjMat[2][2], g_viewProjMat[2][3]).xyzw, asfloat(r1.xyzw));
                    r1.xyzw = asuint((fxo_shader_fxo_precise_1701)).xyzw;
                    precise float4 fxo_shader_fxo_precise_1926 = asfloat(r1.xyzw) + float4(g_viewProjMat[3][0], g_viewProjMat[3][1], g_viewProjMat[3][2], g_viewProjMat[3][3]).xyzw;
                    r1.xyzw = asuint((fxo_shader_fxo_precise_1926)).xyzw;
                    precise float4 fxo_shader_fxo_precise_2129 = asfloat(r1.zzzz) + (-float4(diffuseUVSpeedAlphaOffset.x, diffuseUVSpeedAlphaOffset.y, diffuseUVSpeedAlphaOffset.z, diffuseUVSpeedAlphaOffset.w).wwww);
                    o0.z = (fxo_shader_fxo_precise_2129).z;
                    o0.xyw = (asfloat(r1.xyxw)).xyw;
                    o5.w = (asfloat(r1.wwww)).w;
                    precise float4 fxo_shader_fxo_precise_2423 = mad(float4(g_time.x, g_time.y, g_time.z, g_time.w).xxxx, float4(diffuseUVSpeedAlphaOffset.x, diffuseUVSpeedAlphaOffset.y, diffuseUVSpeedAlphaOffset.z, diffuseUVSpeedAlphaOffset.w).xyxx, v3.xyxx);
                    r1.xy = asuint((fxo_shader_fxo_precise_2423)).xy;
                    precise float4 fxo_shader_fxo_precise_2702 = (-v2.wwww) + float4(diffuseUVSpeedAlphaOffset.x, diffuseUVSpeedAlphaOffset.y, diffuseUVSpeedAlphaOffset.z, diffuseUVSpeedAlphaOffset.w).zzzz;
                    r0.w = asuint((fxo_shader_fxo_precise_2702)).w;
                    precise float4 fxo_shader_fxo_precise_2925 = abs(asfloat(r0.wwww)) * float4(distortion_UV_Speed_Amount.x, distortion_UV_Speed_Amount.y, distortion_UV_Speed_Amount.z, distortion_UV_Speed_Amount.w).zzzw;
                    r1.zw = asuint((fxo_shader_fxo_precise_2925)).zw;
                    precise float4 fxo_shader_fxo_precise_3165 = mad(asfloat(r1.zwzz), float4(0.5f, 0.5f, 0.0f, 0.0f), asfloat(r1.xyxx));
                    o1.xy = (fxo_shader_fxo_precise_3165).xy;
                    o1.zw = ((-asfloat(r1.zzzw))).zw;
                    precise float4 fxo_shader_fxo_precise_3347 = mad(float4(g_time.x, g_time.y, g_time.z, g_time.w).xxxx, float4(distortion_UV_Speed_Amount.x, distortion_UV_Speed_Amount.y, distortion_UV_Speed_Amount.z, distortion_UV_Speed_Amount.w).xyxx, v3.xyxx);
                    o2.xy = (fxo_shader_fxo_precise_3347).xy;
                    precise float4 fxo_shader_fxo_precise_3622 = v2.xyzw * float4(TintlColor.x, TintlColor.y, TintlColor.z, TintlColor.w).xyzw;
                    o3.xyzw = (fxo_shader_fxo_precise_3622).xyzw;
                    precise float4 fxo_shader_fxo_precise_3780 = asfloat(r0.xyzx) + (-float4(g_cameraPos.x, g_cameraPos.y, g_cameraPos.z, g_cameraPos.w).xyzx);
                    r1.xyz = asuint((fxo_shader_fxo_precise_3780)).xyz;
                    r0.w = asuint((asfloat(((0.001f).xxxx < abs(asfloat(r1.yyyy))) ? 0xffffffffu : 0u))).w;
                    r0.w = asuint((asuint(asfloat(r0.wwww)) != 0u ? asfloat(r1.yyyy) : (0.001f).xxxx)).w;
                    r1.x = asuint((dot(asfloat(r1.xyzx).xyz, asfloat(r1.xyzx).xyz).xxxx)).x;
                    precise float4 fxo_shader_fxo_precise_4214 = asfloat(r0.wwww) * float4(g_fogParams.m_densityHeightFalloffDistance.x, g_fogParams.m_densityHeightFalloffDistance.y, g_fogParams.m_densityHeightFalloffDistance.z, g_fogParams.m_densityHeightFalloffDistance.w).yyyy;
                    r0.w = asuint((fxo_shader_fxo_precise_4214)).w;
                    r1.y = asuint((exp2((-asfloat(r0.wwww))))).y;
                    precise float4 fxo_shader_fxo_precise_4561 = (-asfloat(r1.yyyy)) + (1.0f).xxxx;
                    r1.y = asuint((fxo_shader_fxo_precise_4561)).y;
                    precise float4 fxo_shader_fxo_precise_4677 = asfloat(r1.yyyy) * float4(g_fogParamsView.x, g_fogParamsView.y, g_fogParamsView.z, g_fogParamsView.w).xxxx;
                    r1.y = asuint((fxo_shader_fxo_precise_4677)).y;
                    precise float4 fxo_shader_fxo_precise_4866 = asfloat(r1.yyyy) / asfloat(r0.wwww);
                    r0.w = asuint((fxo_shader_fxo_precise_4866)).w;
                    r1.y = asuint((rsqrt(asfloat(r1.xxxx)))).y;
                    precise float4 fxo_shader_fxo_precise_5032 = mad(asfloat(r1.xxxx), asfloat(r1.yyyy), (-float4(g_fogParams.m_densityHeightFalloffDistance.x, g_fogParams.m_densityHeightFalloffDistance.y, g_fogParams.m_densityHeightFalloffDistance.z, g_fogParams.m_densityHeightFalloffDistance.w).zzzz));
                    r1.x = asuint((fxo_shader_fxo_precise_5032)).x;
                    r1.x = asuint((max(asfloat(r1.xxxx), (0.0f).xxxx))).x;
                    precise float4 fxo_shader_fxo_precise_5413 = asfloat(r0.wwww) * asfloat(r1.xxxx);
                    r0.w = asuint((fxo_shader_fxo_precise_5413)).w;
                    r0.w = asuint((exp2((-asfloat(r0.wwww))))).w;
                    r0.w = asuint((min(asfloat(r0.wwww), (1.0f).xxxx))).w;
                    precise float4 fxo_shader_fxo_precise_5640 = (-asfloat(r0.wwww)) + (1.0f).xxxx;
                    r0.w = asuint((fxo_shader_fxo_precise_5640)).w;
                    precise float4 fxo_shader_fxo_precise_5756 = (-asfloat(r0.wwww)) + (1.0f).xxxx;
                    r1.x = asuint((fxo_shader_fxo_precise_5756)).x;
                    precise float4 fxo_shader_fxo_precise_5872 = asfloat(r0.xzxz) + (-float4(g_fogParams.m_innerBB.x, g_fogParams.m_innerBB.y, g_fogParams.m_innerBB.z, g_fogParams.m_innerBB.w).xyzw);
                    r2.xyzw = asuint((fxo_shader_fxo_precise_5872)).xyzw;
                    o5.xyz = (asfloat(r0.xyzx)).xyz;
                    precise float4 fxo_shader_fxo_precise_6131 = mad((-asfloat(r0.yyyy)), (0.001f).xxxx, float4(g_fogParams.m_scatterStartEnabled.x, g_fogParams.m_scatterStartEnabled.y, g_fogParams.m_scatterStartEnabled.z, g_fogParams.m_scatterStartEnabled.w).zzzz);
                    r0.x = asuint((fxo_shader_fxo_precise_6131)).x;
                    precise float4 fxo_shader_fxo_precise_6412 = saturate(asfloat(r0.xxxx) * float4(g_fogParams.m_scatterStartEnabled.x, g_fogParams.m_scatterStartEnabled.y, g_fogParams.m_scatterStartEnabled.z, g_fogParams.m_scatterStartEnabled.w).wwww);
                    r0.x = asuint((fxo_shader_fxo_precise_6412)).x;
                    precise float4 fxo_shader_fxo_precise_6683 = saturate(asfloat(r2.xyzw) * float4(g_fogParams.m_outerBB.x, g_fogParams.m_outerBB.y, g_fogParams.m_outerBB.z, g_fogParams.m_outerBB.w).xyzw);
                    r2.xyzw = asuint((fxo_shader_fxo_precise_6683)).xyzw;
                    r0.yz = asuint((max(asfloat(r2.yywy), asfloat(r2.xxzx)))).yz;
                }
            }
        }
    }
    else {
        if (fxo_selection2 == true) {
            if (fxo_selection1 == true) {
                if (fxo_selection0 == true) {
                    precise float4 fxo_shader_fxo_precise_3791 = asfloat(r1.yyyw) + float4(0.0f, 0.5f, 0.0f, 0.5f);
                    r1.yw = asuint((fxo_shader_fxo_precise_3791)).yw;
                    precise float4 fxo_shader_fxo_precise_3925 = asfloat(r1.yyyw) * float4(g_atlasDescHM.tex.x, g_atlasDescHM.tex.y, g_atlasDescHM.tex.z, g_atlasDescHM.tex.w).xxxy;
                    r1.yw = asuint((fxo_shader_fxo_precise_3925)).yw;
                    precise float4 fxo_shader_fxo_precise_4124 = mad(asfloat(r0.zzzw), float4(g_atlasDescHM.tex.x, g_atlasDescHM.tex.y, g_atlasDescHM.tex.z, g_atlasDescHM.tex.w).zzzz, (-float4(g_atlasDescHM.tex.x, g_atlasDescHM.tex.y, g_atlasDescHM.tex.z, g_atlasDescHM.tex.w).wwww));
                    r0.zw = asuint((fxo_shader_fxo_precise_4124)).zw;
                    precise float4 fxo_shader_fxo_precise_4427 = asfloat(r0.zzzw) + float4(0.0f, 0.0f, -0.5f, -0.5f);
                    r0.zw = asuint((fxo_shader_fxo_precise_4427)).zw;
                    precise float4 fxo_shader_fxo_precise_4561 = mad(asfloat(r0.zzzw), float4(g_atlasDescHM.tex.x, g_atlasDescHM.tex.y, g_atlasDescHM.tex.z, g_atlasDescHM.tex.w).xxxy, (-asfloat(r1.yyyw)));
                    r0.zw = asuint((fxo_shader_fxo_precise_4561)).zw;
                    precise float4 fxo_shader_fxo_precise_4785 = mad(asfloat(r0.xyxx), asfloat(r0.zwzz), asfloat(r1.ywyy));
                    r0.xy = asuint((fxo_shader_fxo_precise_4785)).xy;
                    r0.xyzw = asuint((tex2Dlod(atlasTilesHMSampler, float4(asfloat(r0.xyxx).xy, 0.0f, (0.0f).xxxx.x)).xyzw)).xyzw;
                    precise float4 fxo_shader_fxo_precise_5042 = float4(g_world[3][0], g_world[3][1], g_world[3][2], g_world[3][3]).yyyy + float4(g_snapMinHeight, g_snapMaxHeight, 0.0f, 0.0f).xxyx;
                    r0.yz = asuint((fxo_shader_fxo_precise_5042)).yz;
                    r0.x = asuint((max(asfloat(r0.yyyy), asfloat(r0.xxxx)))).x;
                    r0.y = asuint((min(asfloat(r0.zzzz), asfloat(r0.xxxx)))).y;
                    r2.x = asuint((v0.yyyy)).x;
                    r2.y = asuint(((1.0f).xxxx)).y;
                    r0.z = asuint((dot(float4(g_world[1][0], g_world[1][1], g_world[1][2], g_world[1][3]).xyzx.xyz, float4(g_world[1][0], g_world[1][1], g_world[1][2], g_world[1][3]).xyzx.xyz).xxxx)).z;
                    r0.x = asuint((sqrt(asfloat(r0.zzzz)))).x;
                    r3.y = asuint((dot(asfloat(r2.xyxx).xy, asfloat(r0.xyxx).xy).xxxx)).y;
                    precise float4 fxo_shader_fxo_precise_5763 = asfloat(r3.yyyy) * float4(g_viewProjMat[1][0], g_viewProjMat[1][1], g_viewProjMat[1][2], g_viewProjMat[1][3]).xyzw;
                    r2.xyzw = asuint((fxo_shader_fxo_precise_5763)).xyzw;
                    precise float4 fxo_shader_fxo_precise_5966 = mad(asfloat(r3.xxxx), float4(g_viewProjMat[0][0], g_viewProjMat[0][1], g_viewProjMat[0][2], g_viewProjMat[0][3]).xyzw, asfloat(r2.xyzw));
                    r2.xyzw = asuint((fxo_shader_fxo_precise_5966)).xyzw;
                    precise float4 fxo_shader_fxo_precise_6191 = mad(asfloat(r3.zzzz), float4(g_viewProjMat[2][0], g_viewProjMat[2][1], g_viewProjMat[2][2], g_viewProjMat[2][3]).xyzw, asfloat(r2.xyzw));
                    r2.xyzw = asuint((fxo_shader_fxo_precise_6191)).xyzw;
                    precise float4 fxo_shader_fxo_precise_6416 = asfloat(r2.xyzw) + float4(g_viewProjMat[3][0], g_viewProjMat[3][1], g_viewProjMat[3][2], g_viewProjMat[3][3]).xyzw;
                    r2.xyzw = asuint((fxo_shader_fxo_precise_6416)).xyzw;
                    precise float4 fxo_shader_fxo_precise_6619 = asfloat(r2.zzzz) + (-float4(diffuseUVSpeedAlphaOffset.x, diffuseUVSpeedAlphaOffset.y, diffuseUVSpeedAlphaOffset.z, diffuseUVSpeedAlphaOffset.w).wwww);
                    o0.z = (fxo_shader_fxo_precise_6619).z;
                    o0.xyw = (asfloat(r2.xyxw)).xyw;
                    o5.w = (asfloat(r2.wwww)).w;
                    r0.y = (asuint(v1.xxxx) >> ((8u).xxxx & 31u)).y;
                    r0.z = (asuint(v1.xxxx) >> ((16u).xxxx & 31u)).z;
                    r0.yz = (r0.yyzy & uint4(0u, 255u, 255u, 0u)).yz;
                    r2.yz = asuint((float4(r0.yyzy))).yz;
                    r0.y = (asuint(v1.xxxx) & (255u).xxxx).y;
                    r2.x = asuint((float4(r0.yyyy))).x;
                    precise float4 fxo_shader_fxo_precise_7202 = mad(asfloat(r2.xxyz), float4(0.0f, 0.007874016f, 0.007874016f, 0.007874016f), float4(0.0f, -1.0f, -1.0f, -1.0f));
                    r0.yzw = asuint((fxo_shader_fxo_precise_7202)).yzw;
                    precise float4 fxo_shader_fxo_precise_7374 = asfloat(r1.zzzx) * asfloat(r0.wwwy);
                    r1.zw = asuint((fxo_shader_fxo_precise_7374)).zw;
                    precise float4 fxo_shader_fxo_precise_7494 = asfloat(r0.xxxx) * asfloat(r0.zzzz);
                    r1.y = asuint((fxo_shader_fxo_precise_7494)).y;
                    r0.x = asuint((dot(asfloat(r1.yzwy).xyz, asfloat(r1.yzwy).xyz).xxxx)).x;
                    r0.x = asuint((rsqrt(asfloat(r0.xxxx)))).x;
                    precise float4 fxo_shader_fxo_precise_7737 = asfloat(r0.xxxx) * asfloat(r1.yyzw);
                    r0.yzw = asuint((fxo_shader_fxo_precise_7737)).yzw;
                    precise float4 fxo_shader_fxo_precise_7859 = (-asfloat(r3.xyzx)) + float4(g_cameraPos.x, g_cameraPos.y, g_cameraPos.z, g_cameraPos.w).xyzx;
                    r1.xyz = asuint((fxo_shader_fxo_precise_7859)).xyz;
                    r1.w = asuint((dot(asfloat(r1.xyzx).xyz, asfloat(r1.xyzx).xyz).xxxx)).w;
                    r1.w = asuint((rsqrt(asfloat(r1.wwww)))).w;
                    precise float4 fxo_shader_fxo_precise_8164 = asfloat(r1.wwww) * asfloat(r1.xyzx);
                    r1.xyz = asuint((fxo_shader_fxo_precise_8164)).xyz;
                    r1.x = asuint((dot(asfloat(r1.yzxy).xyz, asfloat(r0.yzwy).xyz).xxxx)).x;
                    precise float4 fxo_shader_fxo_precise_8363 = (-abs(asfloat(r1.xxxx))) + (1.0f).xxxx;
                    r1.x = asuint((fxo_shader_fxo_precise_8363)).x;
                    r1.x = asuint((log2(asfloat(r1.xxxx)))).x;
                    precise float4 fxo_shader_fxo_precise_8531 = asfloat(r1.xxxx) * float4(alphaFadeAmountFresnel.x, alphaFadeAmountFresnel.y, alphaFadeAmountFresnel.z, alphaFadeAmountFresnel.w).zzzz;
                    r1.x = asuint((fxo_shader_fxo_precise_8531)).x;
                    r1.x = asuint((exp2(asfloat(r1.xxxx)))).x;
                    precise float4 fxo_shader_fxo_precise_8795 = (-v2.xyzx) + float4(FreshnelColor.x, FreshnelColor.y, FreshnelColor.z, FreshnelColor.w).xyzx;
                    r2.xyz = asuint((fxo_shader_fxo_precise_8795)).xyz;
                    precise float4 fxo_shader_fxo_precise_8974 = mad((-v2.wwww), float4(alphaFadeAmountFresnel.x, alphaFadeAmountFresnel.y, alphaFadeAmountFresnel.z, alphaFadeAmountFresnel.w).wwww, (-v2.wwww));
                    r2.w = asuint((fxo_shader_fxo_precise_8974)).w;
                    precise float4 fxo_shader_fxo_precise_9201 = mad(asfloat(r1.xxxx), asfloat(r2.xyzw), v2.xyzw);
                    r1.xyzw = asuint((fxo_shader_fxo_precise_9201)).xyzw;
                    precise float4 fxo_shader_fxo_precise_9338 = (-asfloat(r1.wwww)) + float4(diffuseUVSpeedAlphaOffset.x, diffuseUVSpeedAlphaOffset.y, diffuseUVSpeedAlphaOffset.z, diffuseUVSpeedAlphaOffset.w).zzzz;
                    r2.x = asuint((fxo_shader_fxo_precise_9338)).x;
                    precise float4 fxo_shader_fxo_precise_9570 = abs(asfloat(r2.xxxx)) * float4(distortion_UV_Speed_Amount.x, distortion_UV_Speed_Amount.y, distortion_UV_Speed_Amount.z, distortion_UV_Speed_Amount.w).zwzz;
                    r2.xy = asuint((fxo_shader_fxo_precise_9570)).xy;
                    precise float4 fxo_shader_fxo_precise_9810 = v3.xxxy + float4(diffuseUVSpeedAlphaOffset.x, diffuseUVSpeedAlphaOffset.y, diffuseUVSpeedAlphaOffset.z, diffuseUVSpeedAlphaOffset.w).xxxy;
                    r2.zw = asuint((fxo_shader_fxo_precise_9810)).zw;
                    precise float4 fxo_shader_fxo_precise_10032 = mad(asfloat(r2.xyxx), float4(0.5f, 0.5f, 0.0f, 0.0f), asfloat(r2.zwzz));
                    o1.xy = (fxo_shader_fxo_precise_10032).xy;
                    o1.zw = ((-asfloat(r2.xxxy))).zw;
                    precise float4 fxo_shader_fxo_precise_10220 = v3.xyxx + float4(distortion_UV_Speed_Amount.x, distortion_UV_Speed_Amount.y, distortion_UV_Speed_Amount.z, distortion_UV_Speed_Amount.w).xyxx;
                    o2.xy = (fxo_shader_fxo_precise_10220).xy;
                    r0.x = asuint(((1.0f).xxxx)).x;
                    r2.x = asuint((dot(float4(g_sh9[0].x, g_sh9[0].y, g_sh9[0].z, g_sh9[0].w).xyzw.xyzw, asfloat(r0.xyzw).xyzw).xxxx)).x;
                    r2.y = asuint((dot(float4(g_sh9[1].x, g_sh9[1].y, g_sh9[1].z, g_sh9[1].w).xyzw.xyzw, asfloat(r0.xyzw).xyzw).xxxx)).y;
                    r2.z = asuint((dot(float4(g_sh9[2].x, g_sh9[2].y, g_sh9[2].z, g_sh9[2].w).xyzw.xyzw, asfloat(r0.xyzw).xyzw).xxxx)).z;
                    r0.xyz = asuint((max(asfloat(r2.xyzx), float4(1e-04f, 1e-04f, 1e-04f, 0.0f)))).xyz;
                    precise float4 fxo_shader_fxo_precise_10924 = asfloat(r0.xyzx) * float4(lightMultipliers.x, lightMultipliers.y, lightMultipliers.z, lightMultipliers.w).zzzz;
                    r0.xyz = asuint((fxo_shader_fxo_precise_10924)).xyz;
                    precise float4 fxo_shader_fxo_precise_11123 = mad(float4(lightMultipliers.x, lightMultipliers.y, lightMultipliers.z, lightMultipliers.w).yyyy, float4(g_sunLight.m_color.x, g_sunLight.m_color.y, g_sunLight.m_color.z, g_sunLight.m_color.w).xyzx, asfloat(r0.xyzx));
                    r0.xyz = asuint((fxo_shader_fxo_precise_11123)).xyz;
                    precise float4 fxo_shader_fxo_precise_11427 = asfloat(r0.xyzx) + float4(selfIllumLight.x, selfIllumLight.y, selfIllumLight.z, g_visibilityTunnelCompensation).xyzx;
                    r0.xyz = asuint((fxo_shader_fxo_precise_11427)).xyz;
                    precise float4 fxo_shader_fxo_precise_11632 = asfloat(r0.xyzx) * asfloat(r1.xyzx);
                    r1.xyz = asuint((fxo_shader_fxo_precise_11632)).xyz;
                    precise float4 fxo_shader_fxo_precise_11756 = asfloat(r1.xyzw) * float4(TintlColor.x, TintlColor.y, TintlColor.z, TintlColor.w).xyzw;
                    o3.xyzw = (fxo_shader_fxo_precise_11756).xyzw;
                    precise float4 fxo_shader_fxo_precise_11925 = mad((-asfloat(r3.yyyy)), (0.001f).xxxx, float4(g_fogParams.m_scatterStartEnabled.x, g_fogParams.m_scatterStartEnabled.y, g_fogParams.m_scatterStartEnabled.z, g_fogParams.m_scatterStartEnabled.w).zzzz);
                    r0.x = asuint((fxo_shader_fxo_precise_11925)).x;
                    precise float4 fxo_shader_fxo_precise_12208 = saturate(asfloat(r0.xxxx) * float4(g_fogParams.m_scatterStartEnabled.x, g_fogParams.m_scatterStartEnabled.y, g_fogParams.m_scatterStartEnabled.z, g_fogParams.m_scatterStartEnabled.w).wwww);
                    r0.x = asuint((fxo_shader_fxo_precise_12208)).x;
                    precise float4 fxo_shader_fxo_precise_12481 = asfloat(r3.xzxz) + (-float4(g_fogParams.m_innerBB.x, g_fogParams.m_innerBB.y, g_fogParams.m_innerBB.z, g_fogParams.m_innerBB.w).xyzw);
                    r1.xyzw = asuint((fxo_shader_fxo_precise_12481)).xyzw;
                    precise float4 fxo_shader_fxo_precise_12705 = saturate(asfloat(r1.xyzw) * float4(g_fogParams.m_outerBB.x, g_fogParams.m_outerBB.y, g_fogParams.m_outerBB.z, g_fogParams.m_outerBB.w).xyzw);
                    r1.xyzw = asuint((fxo_shader_fxo_precise_12705)).xyzw;
                    r0.yz = asuint((max(asfloat(r1.yywy), asfloat(r1.xxzx)))).yz;
                }
                else {
                    precise float4 fxo_shader_fxo_precise_3791 = asfloat(r1.yyyw) + float4(0.0f, 0.5f, 0.0f, 0.5f);
                    r1.yw = asuint((fxo_shader_fxo_precise_3791)).yw;
                    precise float4 fxo_shader_fxo_precise_3925 = asfloat(r1.yyyw) * float4(g_atlasDescHM.tex.x, g_atlasDescHM.tex.y, g_atlasDescHM.tex.z, g_atlasDescHM.tex.w).xxxy;
                    r1.yw = asuint((fxo_shader_fxo_precise_3925)).yw;
                    precise float4 fxo_shader_fxo_precise_4124 = mad(asfloat(r0.zzzw), float4(g_atlasDescHM.tex.x, g_atlasDescHM.tex.y, g_atlasDescHM.tex.z, g_atlasDescHM.tex.w).zzzz, (-float4(g_atlasDescHM.tex.x, g_atlasDescHM.tex.y, g_atlasDescHM.tex.z, g_atlasDescHM.tex.w).wwww));
                    r0.zw = asuint((fxo_shader_fxo_precise_4124)).zw;
                    precise float4 fxo_shader_fxo_precise_4427 = asfloat(r0.zzzw) + float4(0.0f, 0.0f, -0.5f, -0.5f);
                    r0.zw = asuint((fxo_shader_fxo_precise_4427)).zw;
                    precise float4 fxo_shader_fxo_precise_4561 = mad(asfloat(r0.zzzw), float4(g_atlasDescHM.tex.x, g_atlasDescHM.tex.y, g_atlasDescHM.tex.z, g_atlasDescHM.tex.w).xxxy, (-asfloat(r1.yyyw)));
                    r0.zw = asuint((fxo_shader_fxo_precise_4561)).zw;
                    precise float4 fxo_shader_fxo_precise_4785 = mad(asfloat(r0.xyxx), asfloat(r0.zwzz), asfloat(r1.ywyy));
                    r0.xy = asuint((fxo_shader_fxo_precise_4785)).xy;
                    r0.xyzw = asuint((tex2Dlod(atlasTilesHMSampler, float4(asfloat(r0.xyxx).xy, 0.0f, (0.0f).xxxx.x)).xyzw)).xyzw;
                    precise float4 fxo_shader_fxo_precise_5042 = float4(g_world[3][0], g_world[3][1], g_world[3][2], g_world[3][3]).yyyy + float4(g_snapMinHeight, g_snapMaxHeight, 0.0f, 0.0f).xxyx;
                    r0.yz = asuint((fxo_shader_fxo_precise_5042)).yz;
                    r0.x = asuint((max(asfloat(r0.yyyy), asfloat(r0.xxxx)))).x;
                    r0.y = asuint((min(asfloat(r0.zzzz), asfloat(r0.xxxx)))).y;
                    r2.x = asuint((v0.yyyy)).x;
                    r2.y = asuint(((1.0f).xxxx)).y;
                    r0.z = asuint((dot(float4(g_world[1][0], g_world[1][1], g_world[1][2], g_world[1][3]).xyzx.xyz, float4(g_world[1][0], g_world[1][1], g_world[1][2], g_world[1][3]).xyzx.xyz).xxxx)).z;
                    r0.x = asuint((sqrt(asfloat(r0.zzzz)))).x;
                    r3.y = asuint((dot(asfloat(r2.xyxx).xy, asfloat(r0.xyxx).xy).xxxx)).y;
                    precise float4 fxo_shader_fxo_precise_5763 = asfloat(r3.yyyy) * float4(g_viewProjMat[1][0], g_viewProjMat[1][1], g_viewProjMat[1][2], g_viewProjMat[1][3]).xyzw;
                    r2.xyzw = asuint((fxo_shader_fxo_precise_5763)).xyzw;
                    precise float4 fxo_shader_fxo_precise_5966 = mad(asfloat(r3.xxxx), float4(g_viewProjMat[0][0], g_viewProjMat[0][1], g_viewProjMat[0][2], g_viewProjMat[0][3]).xyzw, asfloat(r2.xyzw));
                    r2.xyzw = asuint((fxo_shader_fxo_precise_5966)).xyzw;
                    precise float4 fxo_shader_fxo_precise_6191 = mad(asfloat(r3.zzzz), float4(g_viewProjMat[2][0], g_viewProjMat[2][1], g_viewProjMat[2][2], g_viewProjMat[2][3]).xyzw, asfloat(r2.xyzw));
                    r2.xyzw = asuint((fxo_shader_fxo_precise_6191)).xyzw;
                    precise float4 fxo_shader_fxo_precise_6416 = asfloat(r2.xyzw) + float4(g_viewProjMat[3][0], g_viewProjMat[3][1], g_viewProjMat[3][2], g_viewProjMat[3][3]).xyzw;
                    r2.xyzw = asuint((fxo_shader_fxo_precise_6416)).xyzw;
                    precise float4 fxo_shader_fxo_precise_6619 = asfloat(r2.zzzz) + (-float4(diffuseUVSpeedAlphaOffset.x, diffuseUVSpeedAlphaOffset.y, diffuseUVSpeedAlphaOffset.z, diffuseUVSpeedAlphaOffset.w).wwww);
                    o0.z = (fxo_shader_fxo_precise_6619).z;
                    o0.xyw = (asfloat(r2.xyxw)).xyw;
                    o5.w = (asfloat(r2.wwww)).w;
                    precise float4 fxo_shader_fxo_precise_6913 = v3.xxyx + float4(diffuseUVSpeedAlphaOffset.x, diffuseUVSpeedAlphaOffset.y, diffuseUVSpeedAlphaOffset.z, diffuseUVSpeedAlphaOffset.w).xxyx;
                    r0.yz = asuint((fxo_shader_fxo_precise_6913)).yz;
                    precise float4 fxo_shader_fxo_precise_7135 = (-v2.wwww) + float4(diffuseUVSpeedAlphaOffset.x, diffuseUVSpeedAlphaOffset.y, diffuseUVSpeedAlphaOffset.z, diffuseUVSpeedAlphaOffset.w).zzzz;
                    r0.w = asuint((fxo_shader_fxo_precise_7135)).w;
                    precise float4 fxo_shader_fxo_precise_7358 = abs(asfloat(r0.wwww)) * float4(distortion_UV_Speed_Amount.x, distortion_UV_Speed_Amount.y, distortion_UV_Speed_Amount.z, distortion_UV_Speed_Amount.w).zzzw;
                    r1.yw = asuint((fxo_shader_fxo_precise_7358)).yw;
                    precise float4 fxo_shader_fxo_precise_7598 = mad(asfloat(r1.ywyy), float4(0.5f, 0.5f, 0.0f, 0.0f), asfloat(r0.yzyy));
                    o1.xy = (fxo_shader_fxo_precise_7598).xy;
                    o1.zw = ((-asfloat(r1.yyyw))).zw;
                    precise float4 fxo_shader_fxo_precise_7784 = v3.xyxx + float4(distortion_UV_Speed_Amount.x, distortion_UV_Speed_Amount.y, distortion_UV_Speed_Amount.z, distortion_UV_Speed_Amount.w).xyxx;
                    o2.xy = (fxo_shader_fxo_precise_7784).xy;
                    r0.y = (asuint(v1.xxxx) >> ((8u).xxxx & 31u)).y;
                    r0.z = (asuint(v1.xxxx) >> ((16u).xxxx & 31u)).z;
                    r0.yz = (r0.yyzy & uint4(0u, 255u, 255u, 0u)).yz;
                    r2.yz = asuint((float4(r0.yyzy))).yz;
                    r0.y = (asuint(v1.xxxx) & (255u).xxxx).y;
                    r2.x = asuint((float4(r0.yyyy))).x;
                    precise float4 fxo_shader_fxo_precise_8291 = mad(asfloat(r2.xxyz), float4(0.0f, 0.007874016f, 0.007874016f, 0.007874016f), float4(0.0f, -1.0f, -1.0f, -1.0f));
                    r0.yzw = asuint((fxo_shader_fxo_precise_8291)).yzw;
                    precise float4 fxo_shader_fxo_precise_8463 = asfloat(r1.zzzx) * asfloat(r0.wwwy);
                    r1.zw = asuint((fxo_shader_fxo_precise_8463)).zw;
                    precise float4 fxo_shader_fxo_precise_8583 = asfloat(r0.xxxx) * asfloat(r0.zzzz);
                    r1.y = asuint((fxo_shader_fxo_precise_8583)).y;
                    r0.x = asuint((dot(asfloat(r1.yzwy).xyz, asfloat(r1.yzwy).xyz).xxxx)).x;
                    r0.x = asuint((rsqrt(asfloat(r0.xxxx)))).x;
                    precise float4 fxo_shader_fxo_precise_8826 = asfloat(r0.xxxx) * asfloat(r1.yyzw);
                    r0.yzw = asuint((fxo_shader_fxo_precise_8826)).yzw;
                    r0.x = asuint(((1.0f).xxxx)).x;
                    r1.x = asuint((dot(float4(g_sh9[0].x, g_sh9[0].y, g_sh9[0].z, g_sh9[0].w).xyzw.xyzw, asfloat(r0.xyzw).xyzw).xxxx)).x;
                    r1.y = asuint((dot(float4(g_sh9[1].x, g_sh9[1].y, g_sh9[1].z, g_sh9[1].w).xyzw.xyzw, asfloat(r0.xyzw).xyzw).xxxx)).y;
                    r1.z = asuint((dot(float4(g_sh9[2].x, g_sh9[2].y, g_sh9[2].z, g_sh9[2].w).xyzw.xyzw, asfloat(r0.xyzw).xyzw).xxxx)).z;
                    r0.xyz = asuint((max(asfloat(r1.xyzx), float4(1e-04f, 1e-04f, 1e-04f, 0.0f)))).xyz;
                    precise float4 fxo_shader_fxo_precise_9432 = asfloat(r0.xyzx) * float4(lightMultipliers.x, lightMultipliers.y, lightMultipliers.z, lightMultipliers.w).zzzz;
                    r0.xyz = asuint((fxo_shader_fxo_precise_9432)).xyz;
                    precise float4 fxo_shader_fxo_precise_9629 = mad(float4(lightMultipliers.x, lightMultipliers.y, lightMultipliers.z, lightMultipliers.w).yyyy, float4(g_sunLight.m_color.x, g_sunLight.m_color.y, g_sunLight.m_color.z, g_sunLight.m_color.w).xyzx, asfloat(r0.xyzx));
                    r0.xyz = asuint((fxo_shader_fxo_precise_9629)).xyz;
                    precise float4 fxo_shader_fxo_precise_9931 = asfloat(r0.xyzx) + float4(selfIllumLight.x, selfIllumLight.y, selfIllumLight.z, g_visibilityTunnelCompensation).xyzx;
                    r0.xyz = asuint((fxo_shader_fxo_precise_9931)).xyz;
                    precise float4 fxo_shader_fxo_precise_10134 = asfloat(r0.xyzx) * v2.xyzx;
                    r0.xyz = asuint((fxo_shader_fxo_precise_10134)).xyz;
                    r0.w = asuint((v2.wwww)).w;
                    precise float4 fxo_shader_fxo_precise_10281 = asfloat(r0.xyzw) * float4(TintlColor.x, TintlColor.y, TintlColor.z, TintlColor.w).xyzw;
                    o3.xyzw = (fxo_shader_fxo_precise_10281).xyzw;
                    precise float4 fxo_shader_fxo_precise_10450 = mad((-asfloat(r3.yyyy)), (0.001f).xxxx, float4(g_fogParams.m_scatterStartEnabled.x, g_fogParams.m_scatterStartEnabled.y, g_fogParams.m_scatterStartEnabled.z, g_fogParams.m_scatterStartEnabled.w).zzzz);
                    r0.x = asuint((fxo_shader_fxo_precise_10450)).x;
                    precise float4 fxo_shader_fxo_precise_10733 = saturate(asfloat(r0.xxxx) * float4(g_fogParams.m_scatterStartEnabled.x, g_fogParams.m_scatterStartEnabled.y, g_fogParams.m_scatterStartEnabled.z, g_fogParams.m_scatterStartEnabled.w).wwww);
                    r0.x = asuint((fxo_shader_fxo_precise_10733)).x;
                    precise float4 fxo_shader_fxo_precise_11006 = asfloat(r3.xzxz) + (-float4(g_fogParams.m_innerBB.x, g_fogParams.m_innerBB.y, g_fogParams.m_innerBB.z, g_fogParams.m_innerBB.w).xyzw);
                    r1.xyzw = asuint((fxo_shader_fxo_precise_11006)).xyzw;
                    precise float4 fxo_shader_fxo_precise_11230 = saturate(asfloat(r1.xyzw) * float4(g_fogParams.m_outerBB.x, g_fogParams.m_outerBB.y, g_fogParams.m_outerBB.z, g_fogParams.m_outerBB.w).xyzw);
                    r1.xyzw = asuint((fxo_shader_fxo_precise_11230)).xyzw;
                    r0.yz = asuint((max(asfloat(r1.yywy), asfloat(r1.xxzx)))).yz;
                }
            }
            else {
                if (fxo_selection0 == true) {
                    precise float4 fxo_shader_fxo_precise_3791 = asfloat(r1.yyyw) + float4(0.0f, 0.5f, 0.0f, 0.5f);
                    r1.yw = asuint((fxo_shader_fxo_precise_3791)).yw;
                    precise float4 fxo_shader_fxo_precise_3925 = asfloat(r1.yyyw) * float4(g_atlasDescHM.tex.x, g_atlasDescHM.tex.y, g_atlasDescHM.tex.z, g_atlasDescHM.tex.w).xxxy;
                    r1.yw = asuint((fxo_shader_fxo_precise_3925)).yw;
                    precise float4 fxo_shader_fxo_precise_4124 = mad(asfloat(r0.zzzw), float4(g_atlasDescHM.tex.x, g_atlasDescHM.tex.y, g_atlasDescHM.tex.z, g_atlasDescHM.tex.w).zzzz, (-float4(g_atlasDescHM.tex.x, g_atlasDescHM.tex.y, g_atlasDescHM.tex.z, g_atlasDescHM.tex.w).wwww));
                    r0.zw = asuint((fxo_shader_fxo_precise_4124)).zw;
                    precise float4 fxo_shader_fxo_precise_4427 = asfloat(r0.zzzw) + float4(0.0f, 0.0f, -0.5f, -0.5f);
                    r0.zw = asuint((fxo_shader_fxo_precise_4427)).zw;
                    precise float4 fxo_shader_fxo_precise_4561 = mad(asfloat(r0.zzzw), float4(g_atlasDescHM.tex.x, g_atlasDescHM.tex.y, g_atlasDescHM.tex.z, g_atlasDescHM.tex.w).xxxy, (-asfloat(r1.yyyw)));
                    r0.zw = asuint((fxo_shader_fxo_precise_4561)).zw;
                    precise float4 fxo_shader_fxo_precise_4785 = mad(asfloat(r0.xyxx), asfloat(r0.zwzz), asfloat(r1.ywyy));
                    r0.xy = asuint((fxo_shader_fxo_precise_4785)).xy;
                    r0.xyzw = asuint((tex2Dlod(atlasTilesHMSampler, float4(asfloat(r0.xyxx).xy, 0.0f, (0.0f).xxxx.x)).xyzw)).xyzw;
                    precise float4 fxo_shader_fxo_precise_5042 = float4(g_world[3][0], g_world[3][1], g_world[3][2], g_world[3][3]).yyyy + float4(g_snapMinHeight, g_snapMaxHeight, 0.0f, 0.0f).xxyx;
                    r0.yz = asuint((fxo_shader_fxo_precise_5042)).yz;
                    r0.x = asuint((max(asfloat(r0.yyyy), asfloat(r0.xxxx)))).x;
                    r0.y = asuint((min(asfloat(r0.zzzz), asfloat(r0.xxxx)))).y;
                    r2.x = asuint((v0.yyyy)).x;
                    r2.y = asuint(((1.0f).xxxx)).y;
                    r0.z = asuint((dot(float4(g_world[1][0], g_world[1][1], g_world[1][2], g_world[1][3]).xyzx.xyz, float4(g_world[1][0], g_world[1][1], g_world[1][2], g_world[1][3]).xyzx.xyz).xxxx)).z;
                    r0.x = asuint((sqrt(asfloat(r0.zzzz)))).x;
                    r3.y = asuint((dot(asfloat(r2.xyxx).xy, asfloat(r0.xyxx).xy).xxxx)).y;
                    precise float4 fxo_shader_fxo_precise_5763 = asfloat(r3.yyyy) * float4(g_viewProjMat[1][0], g_viewProjMat[1][1], g_viewProjMat[1][2], g_viewProjMat[1][3]).xyzw;
                    r2.xyzw = asuint((fxo_shader_fxo_precise_5763)).xyzw;
                    precise float4 fxo_shader_fxo_precise_5966 = mad(asfloat(r3.xxxx), float4(g_viewProjMat[0][0], g_viewProjMat[0][1], g_viewProjMat[0][2], g_viewProjMat[0][3]).xyzw, asfloat(r2.xyzw));
                    r2.xyzw = asuint((fxo_shader_fxo_precise_5966)).xyzw;
                    precise float4 fxo_shader_fxo_precise_6191 = mad(asfloat(r3.zzzz), float4(g_viewProjMat[2][0], g_viewProjMat[2][1], g_viewProjMat[2][2], g_viewProjMat[2][3]).xyzw, asfloat(r2.xyzw));
                    r2.xyzw = asuint((fxo_shader_fxo_precise_6191)).xyzw;
                    precise float4 fxo_shader_fxo_precise_6416 = asfloat(r2.xyzw) + float4(g_viewProjMat[3][0], g_viewProjMat[3][1], g_viewProjMat[3][2], g_viewProjMat[3][3]).xyzw;
                    r2.xyzw = asuint((fxo_shader_fxo_precise_6416)).xyzw;
                    precise float4 fxo_shader_fxo_precise_6619 = asfloat(r2.zzzz) + (-float4(diffuseUVSpeedAlphaOffset.x, diffuseUVSpeedAlphaOffset.y, diffuseUVSpeedAlphaOffset.z, diffuseUVSpeedAlphaOffset.w).wwww);
                    o0.z = (fxo_shader_fxo_precise_6619).z;
                    o0.xyw = (asfloat(r2.xyxw)).xyw;
                    o5.w = (asfloat(r2.wwww)).w;
                    r0.y = (asuint(v1.xxxx) >> ((8u).xxxx & 31u)).y;
                    r0.z = (asuint(v1.xxxx) >> ((16u).xxxx & 31u)).z;
                    r0.yz = (r0.yyzy & uint4(0u, 255u, 255u, 0u)).yz;
                    r2.yz = asuint((float4(r0.yyzy))).yz;
                    r0.y = (asuint(v1.xxxx) & (255u).xxxx).y;
                    r2.x = asuint((float4(r0.yyyy))).x;
                    precise float4 fxo_shader_fxo_precise_7202 = mad(asfloat(r2.xxyz), float4(0.0f, 0.007874016f, 0.007874016f, 0.007874016f), float4(0.0f, -1.0f, -1.0f, -1.0f));
                    r0.yzw = asuint((fxo_shader_fxo_precise_7202)).yzw;
                    precise float4 fxo_shader_fxo_precise_7374 = asfloat(r1.xxzx) * asfloat(r0.yywy);
                    r1.xz = asuint((fxo_shader_fxo_precise_7374)).xz;
                    precise float4 fxo_shader_fxo_precise_7494 = asfloat(r0.xxxx) * asfloat(r0.zzzz);
                    r1.y = asuint((fxo_shader_fxo_precise_7494)).y;
                    r0.x = asuint((dot(asfloat(r1.xyzx).xyz, asfloat(r1.xyzx).xyz).xxxx)).x;
                    r0.x = asuint((rsqrt(asfloat(r0.xxxx)))).x;
                    precise float4 fxo_shader_fxo_precise_7737 = asfloat(r0.xxxx) * asfloat(r1.xyzx);
                    r0.xyz = asuint((fxo_shader_fxo_precise_7737)).xyz;
                    precise float4 fxo_shader_fxo_precise_7859 = (-asfloat(r3.xyzx)) + float4(g_cameraPos.x, g_cameraPos.y, g_cameraPos.z, g_cameraPos.w).xyzx;
                    r1.xyz = asuint((fxo_shader_fxo_precise_7859)).xyz;
                    r0.w = asuint((dot(asfloat(r1.xyzx).xyz, asfloat(r1.xyzx).xyz).xxxx)).w;
                    r0.w = asuint((rsqrt(asfloat(r0.wwww)))).w;
                    precise float4 fxo_shader_fxo_precise_8164 = asfloat(r0.wwww) * asfloat(r1.xyzx);
                    r1.xyz = asuint((fxo_shader_fxo_precise_8164)).xyz;
                    r0.x = asuint((dot(asfloat(r1.xyzx).xyz, asfloat(r0.xyzx).xyz).xxxx)).x;
                    precise float4 fxo_shader_fxo_precise_8363 = (-abs(asfloat(r0.xxxx))) + (1.0f).xxxx;
                    r0.x = asuint((fxo_shader_fxo_precise_8363)).x;
                    r0.x = asuint((log2(asfloat(r0.xxxx)))).x;
                    precise float4 fxo_shader_fxo_precise_8531 = asfloat(r0.xxxx) * float4(alphaFadeAmountFresnel.x, alphaFadeAmountFresnel.y, alphaFadeAmountFresnel.z, alphaFadeAmountFresnel.w).zzzz;
                    r0.x = asuint((fxo_shader_fxo_precise_8531)).x;
                    r0.x = asuint((exp2(asfloat(r0.xxxx)))).x;
                    precise float4 fxo_shader_fxo_precise_8795 = (-v2.xyzx) + float4(FreshnelColor.x, FreshnelColor.y, FreshnelColor.z, FreshnelColor.w).xyzx;
                    r1.xyz = asuint((fxo_shader_fxo_precise_8795)).xyz;
                    precise float4 fxo_shader_fxo_precise_8974 = mad((-v2.wwww), float4(alphaFadeAmountFresnel.x, alphaFadeAmountFresnel.y, alphaFadeAmountFresnel.z, alphaFadeAmountFresnel.w).wwww, (-v2.wwww));
                    r1.w = asuint((fxo_shader_fxo_precise_8974)).w;
                    precise float4 fxo_shader_fxo_precise_9201 = mad(asfloat(r0.xxxx), asfloat(r1.xyzw), v2.xyzw);
                    r0.xyzw = asuint((fxo_shader_fxo_precise_9201)).xyzw;
                    precise float4 fxo_shader_fxo_precise_9338 = (-asfloat(r0.wwww)) + float4(diffuseUVSpeedAlphaOffset.x, diffuseUVSpeedAlphaOffset.y, diffuseUVSpeedAlphaOffset.z, diffuseUVSpeedAlphaOffset.w).zzzz;
                    r1.x = asuint((fxo_shader_fxo_precise_9338)).x;
                    precise float4 fxo_shader_fxo_precise_9570 = asfloat(r0.xyzw) * float4(TintlColor.x, TintlColor.y, TintlColor.z, TintlColor.w).xyzw;
                    o3.xyzw = (fxo_shader_fxo_precise_9570).xyzw;
                    precise float4 fxo_shader_fxo_precise_9737 = abs(asfloat(r1.xxxx)) * float4(distortion_UV_Speed_Amount.x, distortion_UV_Speed_Amount.y, distortion_UV_Speed_Amount.z, distortion_UV_Speed_Amount.w).zwzz;
                    r0.xy = asuint((fxo_shader_fxo_precise_9737)).xy;
                    precise float4 fxo_shader_fxo_precise_9977 = v3.xxxy + float4(diffuseUVSpeedAlphaOffset.x, diffuseUVSpeedAlphaOffset.y, diffuseUVSpeedAlphaOffset.z, diffuseUVSpeedAlphaOffset.w).xxxy;
                    r0.zw = asuint((fxo_shader_fxo_precise_9977)).zw;
                    precise float4 fxo_shader_fxo_precise_10199 = mad(asfloat(r0.xyxx), float4(0.5f, 0.5f, 0.0f, 0.0f), asfloat(r0.zwzz));
                    o1.xy = (fxo_shader_fxo_precise_10199).xy;
                    o1.zw = ((-asfloat(r0.xxxy))).zw;
                    precise float4 fxo_shader_fxo_precise_10387 = v3.xyxx + float4(distortion_UV_Speed_Amount.x, distortion_UV_Speed_Amount.y, distortion_UV_Speed_Amount.z, distortion_UV_Speed_Amount.w).xyxx;
                    o2.xy = (fxo_shader_fxo_precise_10387).xy;
                    precise float4 fxo_shader_fxo_precise_10607 = mad((-asfloat(r3.yyyy)), (0.001f).xxxx, float4(g_fogParams.m_scatterStartEnabled.x, g_fogParams.m_scatterStartEnabled.y, g_fogParams.m_scatterStartEnabled.z, g_fogParams.m_scatterStartEnabled.w).zzzz);
                    r0.x = asuint((fxo_shader_fxo_precise_10607)).x;
                    precise float4 fxo_shader_fxo_precise_10890 = saturate(asfloat(r0.xxxx) * float4(g_fogParams.m_scatterStartEnabled.x, g_fogParams.m_scatterStartEnabled.y, g_fogParams.m_scatterStartEnabled.z, g_fogParams.m_scatterStartEnabled.w).wwww);
                    r0.x = asuint((fxo_shader_fxo_precise_10890)).x;
                    precise float4 fxo_shader_fxo_precise_11163 = asfloat(r3.xzxz) + (-float4(g_fogParams.m_innerBB.x, g_fogParams.m_innerBB.y, g_fogParams.m_innerBB.z, g_fogParams.m_innerBB.w).xyzw);
                    r1.xyzw = asuint((fxo_shader_fxo_precise_11163)).xyzw;
                    precise float4 fxo_shader_fxo_precise_11387 = saturate(asfloat(r1.xyzw) * float4(g_fogParams.m_outerBB.x, g_fogParams.m_outerBB.y, g_fogParams.m_outerBB.z, g_fogParams.m_outerBB.w).xyzw);
                    r1.xyzw = asuint((fxo_shader_fxo_precise_11387)).xyzw;
                    r0.yz = asuint((max(asfloat(r1.yywy), asfloat(r1.xxzx)))).yz;
                }
                else {

                    v0.xyzw = input.position0;
                    v1.x = asfloat(input.normal0);
                    v2.xyzw = input.color0;
                    v3.xy = input.texcoord0;

                    precise float4 fxo_shader_fxo_precise_0 = float4(1.0f, 1.0f, 1.0f, 1.0f) / float4(g_atlasDescHM.grid.x, g_atlasDescHM.grid.y, g_atlasDescHM.grid.z, g_atlasDescHM.grid.w).zwzz;
                    r0.xy = asuint((fxo_shader_fxo_precise_0)).xy;
                    precise float4 fxo_shader_fxo_precise_207 = asfloat(r0.xyxx) + float4(-1.0f, -1.0f, 0.0f, 0.0f);
                    r0.xy = asuint((fxo_shader_fxo_precise_207)).xy;
                    r0.z = asuint((dot(float4(g_world[0][0], g_world[0][1], g_world[0][2], g_world[0][3]).xyzx.xyz, float4(g_world[0][0], g_world[0][1], g_world[0][2], g_world[0][3]).xyzx.xyz).xxxx)).z;
                    r1.x = asuint((sqrt(asfloat(r0.zzzz)))).x;
                    r2.xz = asuint((v0.xxzx)).xz;
                    r2.yw = asuint((float4(0.0f, 1.0f, 0.0f, 1.0f))).yw;
                    r1.yw = asuint((float4(g_world[3][0], g_world[3][1], g_world[3][2], g_world[3][3]).xxxz)).yw;
                    r3.x = asuint((dot(asfloat(r2.xyxx).xy, asfloat(r1.xyxx).xy).xxxx)).x;
                    r0.z = asuint((dot(float4(g_world[2][0], g_world[2][1], g_world[2][2], g_world[2][3]).xyzx.xyz, float4(g_world[2][0], g_world[2][1], g_world[2][2], g_world[2][3]).xyzx.xyz).xxxx)).z;
                    r1.z = asuint((sqrt(asfloat(r0.zzzz)))).z;
                    r3.z = asuint((dot(asfloat(r2.zwzz).xy, asfloat(r1.zwzz).xy).xxxx)).z;
                    r0.zw = asuint((max(asfloat(r3.xxxz), float4(g_atlasDescHM.bound.x, g_atlasDescHM.bound.y, g_atlasDescHM.bound.z, g_atlasDescHM.bound.w).xxxy))).zw;
                    r0.zw = asuint((min(asfloat(r0.zzzw), float4(g_atlasDescHM.bound.x, g_atlasDescHM.bound.y, g_atlasDescHM.bound.z, g_atlasDescHM.bound.w).zzzw))).zw;
                    precise float4 fxo_shader_fxo_precise_1446 = asfloat(r0.zzzw) + (-float4(g_atlasDescHM.bound.x, g_atlasDescHM.bound.y, g_atlasDescHM.bound.z, g_atlasDescHM.bound.w).xxxy);
                    r0.zw = asuint((fxo_shader_fxo_precise_1446)).zw;
                    precise float4 fxo_shader_fxo_precise_1656 = asfloat(r0.zwzz) * float4(g_atlasDescHM.grid.x, g_atlasDescHM.grid.y, g_atlasDescHM.grid.z, g_atlasDescHM.grid.w).xyxx;
                    r1.xy = asuint((fxo_shader_fxo_precise_1656)).xy;
                    r1.xy = asuint((floor(asfloat(r1.xyxx)))).xy;
                    r1.xy = asuint((max(asfloat(r1.xyxx), float4(0.0f, 0.0f, 0.0f, 0.0f)))).xy;
                    r0.xy = asuint((min(asfloat(r0.xyxx), asfloat(r1.xyxx)))).xy;
                    precise float4 fxo_shader_fxo_precise_2055 = asfloat(r0.xyxx) + float4(0.5f, 0.5f, 0.0f, 0.0f);
                    r1.xy = asuint((fxo_shader_fxo_precise_2055)).xy;
                    precise float4 fxo_shader_fxo_precise_2189 = mad(asfloat(r0.zwzz), float4(g_atlasDescHM.grid.x, g_atlasDescHM.grid.y, g_atlasDescHM.grid.z, g_atlasDescHM.grid.w).xyxx, (-asfloat(r0.xyxx)));
                    r0.xy = asuint((fxo_shader_fxo_precise_2189)).xy;
                    precise float4 fxo_shader_fxo_precise_2417 = asfloat(r1.xxxy) * float4(g_atlasDescHM.grid.x, g_atlasDescHM.grid.y, g_atlasDescHM.grid.z, g_atlasDescHM.grid.w).zzzw;
                    r0.zw = asuint((fxo_shader_fxo_precise_2417)).zw;
                    r1.xyzw = asuint((tex2Dlod(atlasIndirectHMSampler, float4(asfloat(r0.zwzz).xy, 0.0f, (0.0f).xxxx.x)).xyzw)).xyzw;
                    precise float4 fxo_shader_fxo_precise_2738 = asfloat(r1.xxxx) * float4(g_atlasDescHM.grid.x, g_atlasDescHM.grid.y, g_atlasDescHM.grid.z, g_atlasDescHM.grid.w).zzzz;
                    r0.z = asuint((fxo_shader_fxo_precise_2738)).z;
                    r2.y = asuint((floor(asfloat(r0.zzzz)))).y;
                    precise float4 fxo_shader_fxo_precise_2987 = asfloat(r2.yyyy) / float4(g_atlasDescHM.grid.x, g_atlasDescHM.grid.y, g_atlasDescHM.grid.z, g_atlasDescHM.grid.w).zzzz;
                    r0.z = asuint((fxo_shader_fxo_precise_2987)).z;
                    precise float4 fxo_shader_fxo_precise_3188 = (-asfloat(r0.zzzz)) + asfloat(r1.xxxx);
                    r0.z = asuint((fxo_shader_fxo_precise_3188)).z;
                    r2.x = asuint((floor(asfloat(r0.zzzz)))).x;
                    precise float4 fxo_shader_fxo_precise_3357 = asfloat(r2.xxxy) + float4(0.0f, 0.0f, 1.0f, 1.0f);
                    r0.zw = asuint((fxo_shader_fxo_precise_3357)).zw;
                    precise float4 fxo_shader_fxo_precise_3491 = mad(asfloat(r2.xyxx), float4(g_atlasDescHM.tex.x, g_atlasDescHM.tex.y, g_atlasDescHM.tex.z, g_atlasDescHM.tex.w).zzzz, float4(g_atlasDescHM.tex.x, g_atlasDescHM.tex.y, g_atlasDescHM.tex.z, g_atlasDescHM.tex.w).wwww);
                    r1.xy = asuint((fxo_shader_fxo_precise_3491)).xy;
                    precise float4 fxo_shader_fxo_precise_3791 = asfloat(r1.xyxx) + float4(0.5f, 0.5f, 0.0f, 0.0f);
                    r1.xy = asuint((fxo_shader_fxo_precise_3791)).xy;
                    precise float4 fxo_shader_fxo_precise_3925 = asfloat(r1.xyxx) * float4(g_atlasDescHM.tex.x, g_atlasDescHM.tex.y, g_atlasDescHM.tex.z, g_atlasDescHM.tex.w).xyxx;
                    r1.xy = asuint((fxo_shader_fxo_precise_3925)).xy;
                    precise float4 fxo_shader_fxo_precise_4124 = mad(asfloat(r0.zzzw), float4(g_atlasDescHM.tex.x, g_atlasDescHM.tex.y, g_atlasDescHM.tex.z, g_atlasDescHM.tex.w).zzzz, (-float4(g_atlasDescHM.tex.x, g_atlasDescHM.tex.y, g_atlasDescHM.tex.z, g_atlasDescHM.tex.w).wwww));
                    r0.zw = asuint((fxo_shader_fxo_precise_4124)).zw;
                    precise float4 fxo_shader_fxo_precise_4427 = asfloat(r0.zzzw) + float4(0.0f, 0.0f, -0.5f, -0.5f);
                    r0.zw = asuint((fxo_shader_fxo_precise_4427)).zw;
                    precise float4 fxo_shader_fxo_precise_4561 = mad(asfloat(r0.zzzw), float4(g_atlasDescHM.tex.x, g_atlasDescHM.tex.y, g_atlasDescHM.tex.z, g_atlasDescHM.tex.w).xxxy, (-asfloat(r1.xxxy)));
                    r0.zw = asuint((fxo_shader_fxo_precise_4561)).zw;
                    precise float4 fxo_shader_fxo_precise_4785 = mad(asfloat(r0.xyxx), asfloat(r0.zwzz), asfloat(r1.xyxx));
                    r0.xy = asuint((fxo_shader_fxo_precise_4785)).xy;
                    r0.xyzw = asuint((tex2Dlod(atlasTilesHMSampler, float4(asfloat(r0.xyxx).xy, 0.0f, (0.0f).xxxx.x)).xyzw)).xyzw;
                    precise float4 fxo_shader_fxo_precise_5042 = float4(g_world[3][0], g_world[3][1], g_world[3][2], g_world[3][3]).yyyy + float4(g_snapMinHeight, g_snapMaxHeight, 0.0f, 0.0f).xxyx;
                    r0.yz = asuint((fxo_shader_fxo_precise_5042)).yz;
                    r0.x = asuint((max(asfloat(r0.yyyy), asfloat(r0.xxxx)))).x;
                    r0.y = asuint((min(asfloat(r0.zzzz), asfloat(r0.xxxx)))).y;
                    r0.z = asuint((dot(float4(g_world[1][0], g_world[1][1], g_world[1][2], g_world[1][3]).xyzx.xyz, float4(g_world[1][0], g_world[1][1], g_world[1][2], g_world[1][3]).xyzx.xyz).xxxx)).z;
                    r0.x = asuint((sqrt(asfloat(r0.zzzz)))).x;
                    r1.x = asuint((v0.yyyy)).x;
                    r1.y = asuint(((1.0f).xxxx)).y;
                    r3.y = asuint((dot(asfloat(r1.xyxx).xy, asfloat(r0.xyxx).xy).xxxx)).y;
                    precise float4 fxo_shader_fxo_precise_5763 = asfloat(r3.yyyy) * float4(g_viewProjMat[1][0], g_viewProjMat[1][1], g_viewProjMat[1][2], g_viewProjMat[1][3]).xyzw;
                    r0.xyzw = asuint((fxo_shader_fxo_precise_5763)).xyzw;
                    precise float4 fxo_shader_fxo_precise_5966 = mad(asfloat(r3.xxxx), float4(g_viewProjMat[0][0], g_viewProjMat[0][1], g_viewProjMat[0][2], g_viewProjMat[0][3]).xyzw, asfloat(r0.xyzw));
                    r0.xyzw = asuint((fxo_shader_fxo_precise_5966)).xyzw;
                    precise float4 fxo_shader_fxo_precise_6191 = mad(asfloat(r3.zzzz), float4(g_viewProjMat[2][0], g_viewProjMat[2][1], g_viewProjMat[2][2], g_viewProjMat[2][3]).xyzw, asfloat(r0.xyzw));
                    r0.xyzw = asuint((fxo_shader_fxo_precise_6191)).xyzw;
                    precise float4 fxo_shader_fxo_precise_6416 = asfloat(r0.xyzw) + float4(g_viewProjMat[3][0], g_viewProjMat[3][1], g_viewProjMat[3][2], g_viewProjMat[3][3]).xyzw;
                    r0.xyzw = asuint((fxo_shader_fxo_precise_6416)).xyzw;
                    precise float4 fxo_shader_fxo_precise_6619 = asfloat(r0.zzzz) + (-float4(diffuseUVSpeedAlphaOffset.x, diffuseUVSpeedAlphaOffset.y, diffuseUVSpeedAlphaOffset.z, diffuseUVSpeedAlphaOffset.w).wwww);
                    o0.z = (fxo_shader_fxo_precise_6619).z;
                    o0.xyw = (asfloat(r0.xyxw)).xyw;
                    o5.w = (asfloat(r0.wwww)).w;
                    precise float4 fxo_shader_fxo_precise_6913 = v3.xyxx + float4(diffuseUVSpeedAlphaOffset.x, diffuseUVSpeedAlphaOffset.y, diffuseUVSpeedAlphaOffset.z, diffuseUVSpeedAlphaOffset.w).xyxx;
                    r0.xy = asuint((fxo_shader_fxo_precise_6913)).xy;
                    precise float4 fxo_shader_fxo_precise_7135 = (-v2.wwww) + float4(diffuseUVSpeedAlphaOffset.x, diffuseUVSpeedAlphaOffset.y, diffuseUVSpeedAlphaOffset.z, diffuseUVSpeedAlphaOffset.w).zzzz;
                    r0.z = asuint((fxo_shader_fxo_precise_7135)).z;
                    precise float4 fxo_shader_fxo_precise_7358 = abs(asfloat(r0.zzzz)) * float4(distortion_UV_Speed_Amount.x, distortion_UV_Speed_Amount.y, distortion_UV_Speed_Amount.z, distortion_UV_Speed_Amount.w).zzzw;
                    r0.zw = asuint((fxo_shader_fxo_precise_7358)).zw;
                    precise float4 fxo_shader_fxo_precise_7598 = mad(asfloat(r0.zwzz), float4(0.5f, 0.5f, 0.0f, 0.0f), asfloat(r0.xyxx));
                    o1.xy = (fxo_shader_fxo_precise_7598).xy;
                    o1.zw = ((-asfloat(r0.zzzw))).zw;
                    precise float4 fxo_shader_fxo_precise_7784 = v3.xyxx + float4(distortion_UV_Speed_Amount.x, distortion_UV_Speed_Amount.y, distortion_UV_Speed_Amount.z, distortion_UV_Speed_Amount.w).xyxx;
                    o2.xy = (fxo_shader_fxo_precise_7784).xy;
                    precise float4 fxo_shader_fxo_precise_8002 = v2.xyzw * float4(TintlColor.x, TintlColor.y, TintlColor.z, TintlColor.w).xyzw;
                    o3.xyzw = (fxo_shader_fxo_precise_8002).xyzw;
                    precise float4 fxo_shader_fxo_precise_8160 = mad((-asfloat(r3.yyyy)), (0.001f).xxxx, float4(g_fogParams.m_scatterStartEnabled.x, g_fogParams.m_scatterStartEnabled.y, g_fogParams.m_scatterStartEnabled.z, g_fogParams.m_scatterStartEnabled.w).zzzz);
                    r0.x = asuint((fxo_shader_fxo_precise_8160)).x;
                    precise float4 fxo_shader_fxo_precise_8441 = saturate(asfloat(r0.xxxx) * float4(g_fogParams.m_scatterStartEnabled.x, g_fogParams.m_scatterStartEnabled.y, g_fogParams.m_scatterStartEnabled.z, g_fogParams.m_scatterStartEnabled.w).wwww);
                    r0.x = asuint((fxo_shader_fxo_precise_8441)).x;
                    precise float4 fxo_shader_fxo_precise_8712 = asfloat(r3.xzxz) + (-float4(g_fogParams.m_innerBB.x, g_fogParams.m_innerBB.y, g_fogParams.m_innerBB.z, g_fogParams.m_innerBB.w).xyzw);
                    r1.xyzw = asuint((fxo_shader_fxo_precise_8712)).xyzw;
                    precise float4 fxo_shader_fxo_precise_8934 = saturate(asfloat(r1.xyzw) * float4(g_fogParams.m_outerBB.x, g_fogParams.m_outerBB.y, g_fogParams.m_outerBB.z, g_fogParams.m_outerBB.w).xyzw);
                    r1.xyzw = asuint((fxo_shader_fxo_precise_8934)).xyzw;
                    r0.yz = asuint((max(asfloat(r1.yywy), asfloat(r1.xxzx)))).yz;
                    r0.y = asuint((max(asfloat(r0.zzzz), asfloat(r0.yyyy)))).y;
                    precise float4 fxo_shader_fxo_precise_9293 = asfloat(r0.xxxx) * asfloat(r0.yyyy);
                    r0.x = asuint((fxo_shader_fxo_precise_9293)).x;
                    r0.y = asuint((asfloat((float4(0.0f, 0.0f, 0.0f, 0.0f) != float4(g_fogParams.m_colorEdgeFog.x, g_fogParams.m_colorEdgeFog.y, g_fogParams.m_colorEdgeFog.z, g_fogParams.m_colorEdgeFog.w).wwww) ? 0xffffffffu : 0u))).y;
                    r0.x = (r0.xxxx & r0.yyyy).x;
                    precise float4 fxo_shader_fxo_precise_9665 = asfloat(r3.xxyz) + (-float4(g_cameraPos.x, g_cameraPos.y, g_cameraPos.z, g_cameraPos.w).xxyz);
                    r0.yzw = asuint((fxo_shader_fxo_precise_9665)).yzw;
                    o5.xyz = (asfloat(r3.xyzx)).xyz;
                    r1.x = asuint((asfloat(((0.001f).xxxx < abs(asfloat(r0.zzzz))) ? 0xffffffffu : 0u))).x;
                    r1.x = asuint((asuint(asfloat(r1.xxxx)) != 0u ? asfloat(r0.zzzz) : (0.001f).xxxx)).x;
                    r0.y = asuint((dot(asfloat(r0.yzwy).xyz, asfloat(r0.yzwy).xyz).xxxx)).y;
                    precise float4 fxo_shader_fxo_precise_10137 = asfloat(r1.xxxx) * float4(g_fogParams.m_densityHeightFalloffDistance.x, g_fogParams.m_densityHeightFalloffDistance.y, g_fogParams.m_densityHeightFalloffDistance.z, g_fogParams.m_densityHeightFalloffDistance.w).yyyy;
                    r0.z = asuint((fxo_shader_fxo_precise_10137)).z;
                    r0.w = asuint((exp2((-asfloat(r0.zzzz))))).w;
                    precise float4 fxo_shader_fxo_precise_10486 = (-asfloat(r0.wwww)) + (1.0f).xxxx;
                    r0.w = asuint((fxo_shader_fxo_precise_10486)).w;
                    precise float4 fxo_shader_fxo_precise_10604 = asfloat(r0.wwww) * float4(g_fogParamsView.x, g_fogParamsView.y, g_fogParamsView.z, g_fogParamsView.w).xxxx;
                    r0.w = asuint((fxo_shader_fxo_precise_10604)).w;
                    precise float4 fxo_shader_fxo_precise_10795 = asfloat(r0.wwww) / asfloat(r0.zzzz);
                    r0.z = asuint((fxo_shader_fxo_precise_10795)).z;
                    r0.w = asuint((rsqrt(asfloat(r0.yyyy)))).w;
                    precise float4 fxo_shader_fxo_precise_10963 = mad(asfloat(r0.yyyy), asfloat(r0.wwww), (-float4(g_fogParams.m_densityHeightFalloffDistance.x, g_fogParams.m_densityHeightFalloffDistance.y, g_fogParams.m_densityHeightFalloffDistance.z, g_fogParams.m_densityHeightFalloffDistance.w).zzzz));
                    r0.y = asuint((fxo_shader_fxo_precise_10963)).y;
                    r0.y = asuint((max(asfloat(r0.yyyy), (0.0f).xxxx))).y;
                    precise float4 fxo_shader_fxo_precise_11346 = asfloat(r0.yyyy) * asfloat(r0.zzzz);
                    r0.y = asuint((fxo_shader_fxo_precise_11346)).y;
                }
            }
        }
        else {
            if (fxo_selection1 == true) {
                if (fxo_selection0 == true) {
                    precise float4 fxo_shader_fxo_precise_1701 = mad(asfloat(r0.zzzz), float4(g_viewProjMat[2][0], g_viewProjMat[2][1], g_viewProjMat[2][2], g_viewProjMat[2][3]).xyzw, asfloat(r3.xyzw));
                    r3.xyzw = asuint((fxo_shader_fxo_precise_1701)).xyzw;
                    precise float4 fxo_shader_fxo_precise_1926 = asfloat(r3.xyzw) + float4(g_viewProjMat[3][0], g_viewProjMat[3][1], g_viewProjMat[3][2], g_viewProjMat[3][3]).xyzw;
                    r3.xyzw = asuint((fxo_shader_fxo_precise_1926)).xyzw;
                    precise float4 fxo_shader_fxo_precise_2129 = asfloat(r3.zzzz) + (-float4(diffuseUVSpeedAlphaOffset.x, diffuseUVSpeedAlphaOffset.y, diffuseUVSpeedAlphaOffset.z, diffuseUVSpeedAlphaOffset.w).wwww);
                    o0.z = (fxo_shader_fxo_precise_2129).z;
                    o0.xyw = (asfloat(r3.xyxw)).xyw;
                    o5.w = (asfloat(r3.wwww)).w;
                    r1.y = (asuint(v1.xxxx) >> ((8u).xxxx & 31u)).y;
                    r1.z = (asuint(v1.xxxx) >> ((16u).xxxx & 31u)).z;
                    r1.yz = (r1.yyzy & uint4(0u, 255u, 255u, 0u)).yz;
                    r3.yz = asuint((float4(r1.yyzy))).yz;
                    r0.w = (asuint(v1.xxxx) & (255u).xxxx).w;
                    r3.x = asuint((float4(r0.wwww))).x;
                    precise float4 fxo_shader_fxo_precise_2712 = mad(asfloat(r3.xxyz), float4(0.0f, 0.007874016f, 0.007874016f, 0.007874016f), float4(0.0f, -1.0f, -1.0f, -1.0f));
                    r1.yzw = asuint((fxo_shader_fxo_precise_2712)).yzw;
                    precise float4 fxo_shader_fxo_precise_2879 = asfloat(r2.zzzx) * asfloat(r1.zzzy);
                    r2.yw = asuint((fxo_shader_fxo_precise_2879)).yw;
                    precise float4 fxo_shader_fxo_precise_2999 = asfloat(r1.xxxx) * asfloat(r1.wwww);
                    r2.z = asuint((fxo_shader_fxo_precise_2999)).z;
                    r0.w = asuint((dot(asfloat(r2.yzwy).xyz, asfloat(r2.yzwy).xyz).xxxx)).w;
                    r0.w = asuint((rsqrt(asfloat(r0.wwww)))).w;
                    precise float4 fxo_shader_fxo_precise_3242 = asfloat(r0.wwww) * asfloat(r2.yyzw);
                    r1.yzw = asuint((fxo_shader_fxo_precise_3242)).yzw;
                    precise float4 fxo_shader_fxo_precise_3364 = (-asfloat(r0.xyzx)) + float4(g_cameraPos.x, g_cameraPos.y, g_cameraPos.z, g_cameraPos.w).xyzx;
                    r2.xyz = asuint((fxo_shader_fxo_precise_3364)).xyz;
                    r0.w = asuint((dot(asfloat(r2.xyzx).xyz, asfloat(r2.xyzx).xyz).xxxx)).w;
                    r0.w = asuint((rsqrt(asfloat(r0.wwww)))).w;
                    precise float4 fxo_shader_fxo_precise_3669 = asfloat(r0.wwww) * asfloat(r2.xyzx);
                    r2.xyz = asuint((fxo_shader_fxo_precise_3669)).xyz;
                    r0.w = asuint((dot(asfloat(r2.yzxy).xyz, asfloat(r1.yzwy).xyz).xxxx)).w;
                    precise float4 fxo_shader_fxo_precise_3868 = (-abs(asfloat(r0.wwww))) + (1.0f).xxxx;
                    r0.w = asuint((fxo_shader_fxo_precise_3868)).w;
                    r0.w = asuint((log2(asfloat(r0.wwww)))).w;
                    precise float4 fxo_shader_fxo_precise_4036 = asfloat(r0.wwww) * float4(alphaFadeAmountFresnel.x, alphaFadeAmountFresnel.y, alphaFadeAmountFresnel.z, alphaFadeAmountFresnel.w).zzzz;
                    r0.w = asuint((fxo_shader_fxo_precise_4036)).w;
                    r0.w = asuint((exp2(asfloat(r0.wwww)))).w;
                    precise float4 fxo_shader_fxo_precise_4300 = (-v2.xyzx) + float4(FreshnelColor.x, FreshnelColor.y, FreshnelColor.z, FreshnelColor.w).xyzx;
                    r2.xyz = asuint((fxo_shader_fxo_precise_4300)).xyz;
                    precise float4 fxo_shader_fxo_precise_4479 = mad((-v2.wwww), float4(alphaFadeAmountFresnel.x, alphaFadeAmountFresnel.y, alphaFadeAmountFresnel.z, alphaFadeAmountFresnel.w).wwww, (-v2.wwww));
                    r2.w = asuint((fxo_shader_fxo_precise_4479)).w;
                    precise float4 fxo_shader_fxo_precise_4706 = mad(asfloat(r0.wwww), asfloat(r2.xyzw), v2.xyzw);
                    r2.xyzw = asuint((fxo_shader_fxo_precise_4706)).xyzw;
                    precise float4 fxo_shader_fxo_precise_4843 = (-asfloat(r2.wwww)) + float4(diffuseUVSpeedAlphaOffset.x, diffuseUVSpeedAlphaOffset.y, diffuseUVSpeedAlphaOffset.z, diffuseUVSpeedAlphaOffset.w).zzzz;
                    r0.w = asuint((fxo_shader_fxo_precise_4843)).w;
                    precise float4 fxo_shader_fxo_precise_5075 = abs(asfloat(r0.wwww)) * float4(distortion_UV_Speed_Amount.x, distortion_UV_Speed_Amount.y, distortion_UV_Speed_Amount.z, distortion_UV_Speed_Amount.w).zwzz;
                    r3.xy = asuint((fxo_shader_fxo_precise_5075)).xy;
                    precise float4 fxo_shader_fxo_precise_5315 = v3.xxxy + float4(diffuseUVSpeedAlphaOffset.x, diffuseUVSpeedAlphaOffset.y, diffuseUVSpeedAlphaOffset.z, diffuseUVSpeedAlphaOffset.w).xxxy;
                    r3.zw = asuint((fxo_shader_fxo_precise_5315)).zw;
                    precise float4 fxo_shader_fxo_precise_5537 = mad(asfloat(r3.xyxx), float4(0.5f, 0.5f, 0.0f, 0.0f), asfloat(r3.zwzz));
                    o1.xy = (fxo_shader_fxo_precise_5537).xy;
                    o1.zw = ((-asfloat(r3.xxxy))).zw;
                    precise float4 fxo_shader_fxo_precise_5723 = v3.xyxx + float4(distortion_UV_Speed_Amount.x, distortion_UV_Speed_Amount.y, distortion_UV_Speed_Amount.z, distortion_UV_Speed_Amount.w).xyxx;
                    o2.xy = (fxo_shader_fxo_precise_5723).xy;
                    r1.x = asuint(((1.0f).xxxx)).x;
                    r3.x = asuint((dot(float4(g_sh9[0].x, g_sh9[0].y, g_sh9[0].z, g_sh9[0].w).xyzw.xyzw, asfloat(r1.xyzw).xyzw).xxxx)).x;
                    r3.y = asuint((dot(float4(g_sh9[1].x, g_sh9[1].y, g_sh9[1].z, g_sh9[1].w).xyzw.xyzw, asfloat(r1.xyzw).xyzw).xxxx)).y;
                    r3.z = asuint((dot(float4(g_sh9[2].x, g_sh9[2].y, g_sh9[2].z, g_sh9[2].w).xyzw.xyzw, asfloat(r1.xyzw).xyzw).xxxx)).z;
                    r1.xyz = asuint((max(asfloat(r3.xyzx), float4(1e-04f, 1e-04f, 1e-04f, 0.0f)))).xyz;
                    precise float4 fxo_shader_fxo_precise_6425 = asfloat(r1.xyzx) * float4(lightMultipliers.x, lightMultipliers.y, lightMultipliers.z, lightMultipliers.w).zzzz;
                    r1.xyz = asuint((fxo_shader_fxo_precise_6425)).xyz;
                    precise float4 fxo_shader_fxo_precise_6622 = mad(float4(lightMultipliers.x, lightMultipliers.y, lightMultipliers.z, lightMultipliers.w).yyyy, float4(g_sunLight.m_color.x, g_sunLight.m_color.y, g_sunLight.m_color.z, g_sunLight.m_color.w).xyzx, asfloat(r1.xyzx));
                    r1.xyz = asuint((fxo_shader_fxo_precise_6622)).xyz;
                    precise float4 fxo_shader_fxo_precise_6924 = asfloat(r1.xyzx) + float4(selfIllumLight.x, selfIllumLight.y, selfIllumLight.z, g_visibilityTunnelCompensation).xyzx;
                    r1.xyz = asuint((fxo_shader_fxo_precise_6924)).xyz;
                    precise float4 fxo_shader_fxo_precise_7127 = asfloat(r1.xyzx) * asfloat(r2.xyzx);
                    r2.xyz = asuint((fxo_shader_fxo_precise_7127)).xyz;
                    precise float4 fxo_shader_fxo_precise_7249 = asfloat(r2.xyzw) * float4(TintlColor.x, TintlColor.y, TintlColor.z, TintlColor.w).xyzw;
                    o3.xyzw = (fxo_shader_fxo_precise_7249).xyzw;
                    precise float4 fxo_shader_fxo_precise_7416 = asfloat(r0.xyzx) + (-float4(g_cameraPos.x, g_cameraPos.y, g_cameraPos.z, g_cameraPos.w).xyzx);
                    r1.xyz = asuint((fxo_shader_fxo_precise_7416)).xyz;
                    r0.w = asuint((asfloat(((0.001f).xxxx < abs(asfloat(r1.yyyy))) ? 0xffffffffu : 0u))).w;
                    r0.w = asuint((asuint(asfloat(r0.wwww)) != 0u ? asfloat(r1.yyyy) : (0.001f).xxxx)).w;
                    r1.x = asuint((dot(asfloat(r1.xyzx).xyz, asfloat(r1.xyzx).xyz).xxxx)).x;
                    precise float4 fxo_shader_fxo_precise_7851 = asfloat(r0.wwww) * float4(g_fogParams.m_densityHeightFalloffDistance.x, g_fogParams.m_densityHeightFalloffDistance.y, g_fogParams.m_densityHeightFalloffDistance.z, g_fogParams.m_densityHeightFalloffDistance.w).yyyy;
                    r0.w = asuint((fxo_shader_fxo_precise_7851)).w;
                    r1.y = asuint((exp2((-asfloat(r0.wwww))))).y;
                    precise float4 fxo_shader_fxo_precise_8198 = (-asfloat(r1.yyyy)) + (1.0f).xxxx;
                    r1.y = asuint((fxo_shader_fxo_precise_8198)).y;
                    precise float4 fxo_shader_fxo_precise_8314 = asfloat(r1.yyyy) * float4(g_fogParamsView.x, g_fogParamsView.y, g_fogParamsView.z, g_fogParamsView.w).xxxx;
                    r1.y = asuint((fxo_shader_fxo_precise_8314)).y;
                    precise float4 fxo_shader_fxo_precise_8503 = asfloat(r1.yyyy) / asfloat(r0.wwww);
                    r0.w = asuint((fxo_shader_fxo_precise_8503)).w;
                    r1.y = asuint((rsqrt(asfloat(r1.xxxx)))).y;
                    precise float4 fxo_shader_fxo_precise_8669 = mad(asfloat(r1.xxxx), asfloat(r1.yyyy), (-float4(g_fogParams.m_densityHeightFalloffDistance.x, g_fogParams.m_densityHeightFalloffDistance.y, g_fogParams.m_densityHeightFalloffDistance.z, g_fogParams.m_densityHeightFalloffDistance.w).zzzz));
                    r1.x = asuint((fxo_shader_fxo_precise_8669)).x;
                    r1.x = asuint((max(asfloat(r1.xxxx), (0.0f).xxxx))).x;
                    precise float4 fxo_shader_fxo_precise_9050 = asfloat(r0.wwww) * asfloat(r1.xxxx);
                    r0.w = asuint((fxo_shader_fxo_precise_9050)).w;
                    r0.w = asuint((exp2((-asfloat(r0.wwww))))).w;
                    r0.w = asuint((min(asfloat(r0.wwww), (1.0f).xxxx))).w;
                    precise float4 fxo_shader_fxo_precise_9277 = (-asfloat(r0.wwww)) + (1.0f).xxxx;
                    r0.w = asuint((fxo_shader_fxo_precise_9277)).w;
                    precise float4 fxo_shader_fxo_precise_9393 = (-asfloat(r0.wwww)) + (1.0f).xxxx;
                    r1.x = asuint((fxo_shader_fxo_precise_9393)).x;
                    precise float4 fxo_shader_fxo_precise_9509 = asfloat(r0.xzxz) + (-float4(g_fogParams.m_innerBB.x, g_fogParams.m_innerBB.y, g_fogParams.m_innerBB.z, g_fogParams.m_innerBB.w).xyzw);
                    r2.xyzw = asuint((fxo_shader_fxo_precise_9509)).xyzw;
                    o5.xyz = (asfloat(r0.xyzx)).xyz;
                    precise float4 fxo_shader_fxo_precise_9768 = mad((-asfloat(r0.yyyy)), (0.001f).xxxx, float4(g_fogParams.m_scatterStartEnabled.x, g_fogParams.m_scatterStartEnabled.y, g_fogParams.m_scatterStartEnabled.z, g_fogParams.m_scatterStartEnabled.w).zzzz);
                    r0.x = asuint((fxo_shader_fxo_precise_9768)).x;
                    precise float4 fxo_shader_fxo_precise_10049 = saturate(asfloat(r0.xxxx) * float4(g_fogParams.m_scatterStartEnabled.x, g_fogParams.m_scatterStartEnabled.y, g_fogParams.m_scatterStartEnabled.z, g_fogParams.m_scatterStartEnabled.w).wwww);
                    r0.x = asuint((fxo_shader_fxo_precise_10049)).x;
                    precise float4 fxo_shader_fxo_precise_10322 = saturate(asfloat(r2.xyzw) * float4(g_fogParams.m_outerBB.x, g_fogParams.m_outerBB.y, g_fogParams.m_outerBB.z, g_fogParams.m_outerBB.w).xyzw);
                    r2.xyzw = asuint((fxo_shader_fxo_precise_10322)).xyzw;
                    r0.yz = asuint((max(asfloat(r2.yywy), asfloat(r2.xxzx)))).yz;
                }
                else {
                    precise float4 fxo_shader_fxo_precise_1701 = mad(asfloat(r0.zzzz), float4(g_viewProjMat[2][0], g_viewProjMat[2][1], g_viewProjMat[2][2], g_viewProjMat[2][3]).xyzw, asfloat(r3.xyzw));
                    r3.xyzw = asuint((fxo_shader_fxo_precise_1701)).xyzw;
                    precise float4 fxo_shader_fxo_precise_1926 = asfloat(r3.xyzw) + float4(g_viewProjMat[3][0], g_viewProjMat[3][1], g_viewProjMat[3][2], g_viewProjMat[3][3]).xyzw;
                    r3.xyzw = asuint((fxo_shader_fxo_precise_1926)).xyzw;
                    precise float4 fxo_shader_fxo_precise_2129 = asfloat(r3.zzzz) + (-float4(diffuseUVSpeedAlphaOffset.x, diffuseUVSpeedAlphaOffset.y, diffuseUVSpeedAlphaOffset.z, diffuseUVSpeedAlphaOffset.w).wwww);
                    o0.z = (fxo_shader_fxo_precise_2129).z;
                    o0.xyw = (asfloat(r3.xyxw)).xyw;
                    o5.w = (asfloat(r3.wwww)).w;
                    precise float4 fxo_shader_fxo_precise_2423 = v3.xxyx + float4(diffuseUVSpeedAlphaOffset.x, diffuseUVSpeedAlphaOffset.y, diffuseUVSpeedAlphaOffset.z, diffuseUVSpeedAlphaOffset.w).xxyx;
                    r1.yz = asuint((fxo_shader_fxo_precise_2423)).yz;
                    precise float4 fxo_shader_fxo_precise_2645 = (-v2.wwww) + float4(diffuseUVSpeedAlphaOffset.x, diffuseUVSpeedAlphaOffset.y, diffuseUVSpeedAlphaOffset.z, diffuseUVSpeedAlphaOffset.w).zzzz;
                    r0.w = asuint((fxo_shader_fxo_precise_2645)).w;
                    precise float4 fxo_shader_fxo_precise_2868 = abs(asfloat(r0.wwww)) * float4(distortion_UV_Speed_Amount.x, distortion_UV_Speed_Amount.y, distortion_UV_Speed_Amount.z, distortion_UV_Speed_Amount.w).zzzw;
                    r2.yw = asuint((fxo_shader_fxo_precise_2868)).yw;
                    precise float4 fxo_shader_fxo_precise_3108 = mad(asfloat(r2.ywyy), float4(0.5f, 0.5f, 0.0f, 0.0f), asfloat(r1.yzyy));
                    o1.xy = (fxo_shader_fxo_precise_3108).xy;
                    o1.zw = ((-asfloat(r2.yyyw))).zw;
                    precise float4 fxo_shader_fxo_precise_3290 = v3.xyxx + float4(distortion_UV_Speed_Amount.x, distortion_UV_Speed_Amount.y, distortion_UV_Speed_Amount.z, distortion_UV_Speed_Amount.w).xyxx;
                    o2.xy = (fxo_shader_fxo_precise_3290).xy;
                    r1.y = (asuint(v1.xxxx) >> ((8u).xxxx & 31u)).y;
                    r1.z = (asuint(v1.xxxx) >> ((16u).xxxx & 31u)).z;
                    r1.yz = (r1.yyzy & uint4(0u, 255u, 255u, 0u)).yz;
                    r3.yz = asuint((float4(r1.yyzy))).yz;
                    r0.w = (asuint(v1.xxxx) & (255u).xxxx).w;
                    r3.x = asuint((float4(r0.wwww))).x;
                    precise float4 fxo_shader_fxo_precise_3797 = mad(asfloat(r3.xxyz), float4(0.0f, 0.007874016f, 0.007874016f, 0.007874016f), float4(0.0f, -1.0f, -1.0f, -1.0f));
                    r1.yzw = asuint((fxo_shader_fxo_precise_3797)).yzw;
                    precise float4 fxo_shader_fxo_precise_3968 = asfloat(r2.zzzx) * asfloat(r1.zzzy);
                    r2.yw = asuint((fxo_shader_fxo_precise_3968)).yw;
                    precise float4 fxo_shader_fxo_precise_4088 = asfloat(r1.xxxx) * asfloat(r1.wwww);
                    r2.z = asuint((fxo_shader_fxo_precise_4088)).z;
                    r0.w = asuint((dot(asfloat(r2.yzwy).xyz, asfloat(r2.yzwy).xyz).xxxx)).w;
                    r0.w = asuint((rsqrt(asfloat(r0.wwww)))).w;
                    precise float4 fxo_shader_fxo_precise_4331 = asfloat(r0.wwww) * asfloat(r2.yyzw);
                    r1.yzw = asuint((fxo_shader_fxo_precise_4331)).yzw;
                    r1.x = asuint(((1.0f).xxxx)).x;
                    r2.x = asuint((dot(float4(g_sh9[0].x, g_sh9[0].y, g_sh9[0].z, g_sh9[0].w).xyzw.xyzw, asfloat(r1.xyzw).xyzw).xxxx)).x;
                    r2.y = asuint((dot(float4(g_sh9[1].x, g_sh9[1].y, g_sh9[1].z, g_sh9[1].w).xyzw.xyzw, asfloat(r1.xyzw).xyzw).xxxx)).y;
                    r2.z = asuint((dot(float4(g_sh9[2].x, g_sh9[2].y, g_sh9[2].z, g_sh9[2].w).xyzw.xyzw, asfloat(r1.xyzw).xyzw).xxxx)).z;
                    r1.xyz = asuint((max(asfloat(r2.xyzx), float4(1e-04f, 1e-04f, 1e-04f, 0.0f)))).xyz;
                    precise float4 fxo_shader_fxo_precise_4937 = asfloat(r1.xyzx) * float4(lightMultipliers.x, lightMultipliers.y, lightMultipliers.z, lightMultipliers.w).zzzz;
                    r1.xyz = asuint((fxo_shader_fxo_precise_4937)).xyz;
                    precise float4 fxo_shader_fxo_precise_5134 = mad(float4(lightMultipliers.x, lightMultipliers.y, lightMultipliers.z, lightMultipliers.w).yyyy, float4(g_sunLight.m_color.x, g_sunLight.m_color.y, g_sunLight.m_color.z, g_sunLight.m_color.w).xyzx, asfloat(r1.xyzx));
                    r1.xyz = asuint((fxo_shader_fxo_precise_5134)).xyz;
                    precise float4 fxo_shader_fxo_precise_5436 = asfloat(r1.xyzx) + float4(selfIllumLight.x, selfIllumLight.y, selfIllumLight.z, g_visibilityTunnelCompensation).xyzx;
                    r1.xyz = asuint((fxo_shader_fxo_precise_5436)).xyz;
                    precise float4 fxo_shader_fxo_precise_5639 = asfloat(r1.xyzx) * v2.xyzx;
                    r1.xyz = asuint((fxo_shader_fxo_precise_5639)).xyz;
                    r1.w = asuint((v2.wwww)).w;
                    precise float4 fxo_shader_fxo_precise_5784 = asfloat(r1.xyzw) * float4(TintlColor.x, TintlColor.y, TintlColor.z, TintlColor.w).xyzw;
                    o3.xyzw = (fxo_shader_fxo_precise_5784).xyzw;
                    precise float4 fxo_shader_fxo_precise_5951 = asfloat(r0.xyzx) + (-float4(g_cameraPos.x, g_cameraPos.y, g_cameraPos.z, g_cameraPos.w).xyzx);
                    r1.xyz = asuint((fxo_shader_fxo_precise_5951)).xyz;
                    r0.w = asuint((asfloat(((0.001f).xxxx < abs(asfloat(r1.yyyy))) ? 0xffffffffu : 0u))).w;
                    r0.w = asuint((asuint(asfloat(r0.wwww)) != 0u ? asfloat(r1.yyyy) : (0.001f).xxxx)).w;
                    r1.x = asuint((dot(asfloat(r1.xyzx).xyz, asfloat(r1.xyzx).xyz).xxxx)).x;
                    precise float4 fxo_shader_fxo_precise_6386 = asfloat(r0.wwww) * float4(g_fogParams.m_densityHeightFalloffDistance.x, g_fogParams.m_densityHeightFalloffDistance.y, g_fogParams.m_densityHeightFalloffDistance.z, g_fogParams.m_densityHeightFalloffDistance.w).yyyy;
                    r0.w = asuint((fxo_shader_fxo_precise_6386)).w;
                    r1.y = asuint((exp2((-asfloat(r0.wwww))))).y;
                    precise float4 fxo_shader_fxo_precise_6733 = (-asfloat(r1.yyyy)) + (1.0f).xxxx;
                    r1.y = asuint((fxo_shader_fxo_precise_6733)).y;
                    precise float4 fxo_shader_fxo_precise_6849 = asfloat(r1.yyyy) * float4(g_fogParamsView.x, g_fogParamsView.y, g_fogParamsView.z, g_fogParamsView.w).xxxx;
                    r1.y = asuint((fxo_shader_fxo_precise_6849)).y;
                    precise float4 fxo_shader_fxo_precise_7038 = asfloat(r1.yyyy) / asfloat(r0.wwww);
                    r0.w = asuint((fxo_shader_fxo_precise_7038)).w;
                    r1.y = asuint((rsqrt(asfloat(r1.xxxx)))).y;
                    precise float4 fxo_shader_fxo_precise_7204 = mad(asfloat(r1.xxxx), asfloat(r1.yyyy), (-float4(g_fogParams.m_densityHeightFalloffDistance.x, g_fogParams.m_densityHeightFalloffDistance.y, g_fogParams.m_densityHeightFalloffDistance.z, g_fogParams.m_densityHeightFalloffDistance.w).zzzz));
                    r1.x = asuint((fxo_shader_fxo_precise_7204)).x;
                    r1.x = asuint((max(asfloat(r1.xxxx), (0.0f).xxxx))).x;
                    precise float4 fxo_shader_fxo_precise_7585 = asfloat(r0.wwww) * asfloat(r1.xxxx);
                    r0.w = asuint((fxo_shader_fxo_precise_7585)).w;
                    r0.w = asuint((exp2((-asfloat(r0.wwww))))).w;
                    r0.w = asuint((min(asfloat(r0.wwww), (1.0f).xxxx))).w;
                    precise float4 fxo_shader_fxo_precise_7812 = (-asfloat(r0.wwww)) + (1.0f).xxxx;
                    r0.w = asuint((fxo_shader_fxo_precise_7812)).w;
                    precise float4 fxo_shader_fxo_precise_7928 = (-asfloat(r0.wwww)) + (1.0f).xxxx;
                    r1.x = asuint((fxo_shader_fxo_precise_7928)).x;
                    precise float4 fxo_shader_fxo_precise_8044 = asfloat(r0.xzxz) + (-float4(g_fogParams.m_innerBB.x, g_fogParams.m_innerBB.y, g_fogParams.m_innerBB.z, g_fogParams.m_innerBB.w).xyzw);
                    r2.xyzw = asuint((fxo_shader_fxo_precise_8044)).xyzw;
                    o5.xyz = (asfloat(r0.xyzx)).xyz;
                    precise float4 fxo_shader_fxo_precise_8303 = mad((-asfloat(r0.yyyy)), (0.001f).xxxx, float4(g_fogParams.m_scatterStartEnabled.x, g_fogParams.m_scatterStartEnabled.y, g_fogParams.m_scatterStartEnabled.z, g_fogParams.m_scatterStartEnabled.w).zzzz);
                    r0.x = asuint((fxo_shader_fxo_precise_8303)).x;
                    precise float4 fxo_shader_fxo_precise_8584 = saturate(asfloat(r0.xxxx) * float4(g_fogParams.m_scatterStartEnabled.x, g_fogParams.m_scatterStartEnabled.y, g_fogParams.m_scatterStartEnabled.z, g_fogParams.m_scatterStartEnabled.w).wwww);
                    r0.x = asuint((fxo_shader_fxo_precise_8584)).x;
                    precise float4 fxo_shader_fxo_precise_8855 = saturate(asfloat(r2.xyzw) * float4(g_fogParams.m_outerBB.x, g_fogParams.m_outerBB.y, g_fogParams.m_outerBB.z, g_fogParams.m_outerBB.w).xyzw);
                    r2.xyzw = asuint((fxo_shader_fxo_precise_8855)).xyzw;
                    r0.yz = asuint((max(asfloat(r2.yywy), asfloat(r2.xxzx)))).yz;
                }
            }
            else {
                if (fxo_selection0 == true) {
                    precise float4 fxo_shader_fxo_precise_1701 = mad(asfloat(r0.zzzz), float4(g_viewProjMat[2][0], g_viewProjMat[2][1], g_viewProjMat[2][2], g_viewProjMat[2][3]).xyzw, asfloat(r3.xyzw));
                    r3.xyzw = asuint((fxo_shader_fxo_precise_1701)).xyzw;
                    precise float4 fxo_shader_fxo_precise_1926 = asfloat(r3.xyzw) + float4(g_viewProjMat[3][0], g_viewProjMat[3][1], g_viewProjMat[3][2], g_viewProjMat[3][3]).xyzw;
                    r3.xyzw = asuint((fxo_shader_fxo_precise_1926)).xyzw;
                    precise float4 fxo_shader_fxo_precise_2129 = asfloat(r3.zzzz) + (-float4(diffuseUVSpeedAlphaOffset.x, diffuseUVSpeedAlphaOffset.y, diffuseUVSpeedAlphaOffset.z, diffuseUVSpeedAlphaOffset.w).wwww);
                    o0.z = (fxo_shader_fxo_precise_2129).z;
                    o0.xyw = (asfloat(r3.xyxw)).xyw;
                    o5.w = (asfloat(r3.wwww)).w;
                    r1.y = (asuint(v1.xxxx) >> ((8u).xxxx & 31u)).y;
                    r1.z = (asuint(v1.xxxx) >> ((16u).xxxx & 31u)).z;
                    r1.yz = (r1.yyzy & uint4(0u, 255u, 255u, 0u)).yz;
                    r3.yz = asuint((float4(r1.yyzy))).yz;
                    r0.w = (asuint(v1.xxxx) & (255u).xxxx).w;
                    r3.x = asuint((float4(r0.wwww))).x;
                    precise float4 fxo_shader_fxo_precise_2712 = mad(asfloat(r3.xxyz), float4(0.0f, 0.007874016f, 0.007874016f, 0.007874016f), float4(0.0f, -1.0f, -1.0f, -1.0f));
                    r1.yzw = asuint((fxo_shader_fxo_precise_2712)).yzw;
                    precise float4 fxo_shader_fxo_precise_2879 = asfloat(r2.xzxx) * asfloat(r1.yzyy);
                    r2.xy = asuint((fxo_shader_fxo_precise_2879)).xy;
                    precise float4 fxo_shader_fxo_precise_2999 = asfloat(r1.xxxx) * asfloat(r1.wwww);
                    r2.z = asuint((fxo_shader_fxo_precise_2999)).z;
                    r0.w = asuint((dot(asfloat(r2.xyzx).xyz, asfloat(r2.xyzx).xyz).xxxx)).w;
                    r0.w = asuint((rsqrt(asfloat(r0.wwww)))).w;
                    precise float4 fxo_shader_fxo_precise_3242 = asfloat(r0.wwww) * asfloat(r2.xyzx);
                    r1.xyz = asuint((fxo_shader_fxo_precise_3242)).xyz;
                    precise float4 fxo_shader_fxo_precise_3364 = (-asfloat(r0.xyzx)) + float4(g_cameraPos.x, g_cameraPos.y, g_cameraPos.z, g_cameraPos.w).xyzx;
                    r2.xyz = asuint((fxo_shader_fxo_precise_3364)).xyz;
                    r0.w = asuint((dot(asfloat(r2.xyzx).xyz, asfloat(r2.xyzx).xyz).xxxx)).w;
                    r0.w = asuint((rsqrt(asfloat(r0.wwww)))).w;
                    precise float4 fxo_shader_fxo_precise_3669 = asfloat(r0.wwww) * asfloat(r2.xyzx);
                    r2.xyz = asuint((fxo_shader_fxo_precise_3669)).xyz;
                    r0.w = asuint((dot(asfloat(r2.xyzx).xyz, asfloat(r1.xyzx).xyz).xxxx)).w;
                    precise float4 fxo_shader_fxo_precise_3868 = (-abs(asfloat(r0.wwww))) + (1.0f).xxxx;
                    r0.w = asuint((fxo_shader_fxo_precise_3868)).w;
                    r0.w = asuint((log2(asfloat(r0.wwww)))).w;
                    precise float4 fxo_shader_fxo_precise_4036 = asfloat(r0.wwww) * float4(alphaFadeAmountFresnel.x, alphaFadeAmountFresnel.y, alphaFadeAmountFresnel.z, alphaFadeAmountFresnel.w).zzzz;
                    r0.w = asuint((fxo_shader_fxo_precise_4036)).w;
                    r0.w = asuint((exp2(asfloat(r0.wwww)))).w;
                    precise float4 fxo_shader_fxo_precise_4300 = (-v2.xyzx) + float4(FreshnelColor.x, FreshnelColor.y, FreshnelColor.z, FreshnelColor.w).xyzx;
                    r1.xyz = asuint((fxo_shader_fxo_precise_4300)).xyz;
                    precise float4 fxo_shader_fxo_precise_4479 = mad((-v2.wwww), float4(alphaFadeAmountFresnel.x, alphaFadeAmountFresnel.y, alphaFadeAmountFresnel.z, alphaFadeAmountFresnel.w).wwww, (-v2.wwww));
                    r1.w = asuint((fxo_shader_fxo_precise_4479)).w;
                    precise float4 fxo_shader_fxo_precise_4706 = mad(asfloat(r0.wwww), asfloat(r1.xyzw), v2.xyzw);
                    r1.xyzw = asuint((fxo_shader_fxo_precise_4706)).xyzw;
                    precise float4 fxo_shader_fxo_precise_4843 = (-asfloat(r1.wwww)) + float4(diffuseUVSpeedAlphaOffset.x, diffuseUVSpeedAlphaOffset.y, diffuseUVSpeedAlphaOffset.z, diffuseUVSpeedAlphaOffset.w).zzzz;
                    r0.w = asuint((fxo_shader_fxo_precise_4843)).w;
                    precise float4 fxo_shader_fxo_precise_5075 = asfloat(r1.xyzw) * float4(TintlColor.x, TintlColor.y, TintlColor.z, TintlColor.w).xyzw;
                    o3.xyzw = (fxo_shader_fxo_precise_5075).xyzw;
                    precise float4 fxo_shader_fxo_precise_5242 = abs(asfloat(r0.wwww)) * float4(distortion_UV_Speed_Amount.x, distortion_UV_Speed_Amount.y, distortion_UV_Speed_Amount.z, distortion_UV_Speed_Amount.w).zwzz;
                    r1.xy = asuint((fxo_shader_fxo_precise_5242)).xy;
                    precise float4 fxo_shader_fxo_precise_5482 = v3.xxxy + float4(diffuseUVSpeedAlphaOffset.x, diffuseUVSpeedAlphaOffset.y, diffuseUVSpeedAlphaOffset.z, diffuseUVSpeedAlphaOffset.w).xxxy;
                    r1.zw = asuint((fxo_shader_fxo_precise_5482)).zw;
                    precise float4 fxo_shader_fxo_precise_5704 = mad(asfloat(r1.xyxx), float4(0.5f, 0.5f, 0.0f, 0.0f), asfloat(r1.zwzz));
                    o1.xy = (fxo_shader_fxo_precise_5704).xy;
                    o1.zw = ((-asfloat(r1.xxxy))).zw;
                    precise float4 fxo_shader_fxo_precise_5890 = v3.xyxx + float4(distortion_UV_Speed_Amount.x, distortion_UV_Speed_Amount.y, distortion_UV_Speed_Amount.z, distortion_UV_Speed_Amount.w).xyxx;
                    o2.xy = (fxo_shader_fxo_precise_5890).xy;
                    precise float4 fxo_shader_fxo_precise_6108 = asfloat(r0.xyzx) + (-float4(g_cameraPos.x, g_cameraPos.y, g_cameraPos.z, g_cameraPos.w).xyzx);
                    r1.xyz = asuint((fxo_shader_fxo_precise_6108)).xyz;
                    r0.w = asuint((asfloat(((0.001f).xxxx < abs(asfloat(r1.yyyy))) ? 0xffffffffu : 0u))).w;
                    r0.w = asuint((asuint(asfloat(r0.wwww)) != 0u ? asfloat(r1.yyyy) : (0.001f).xxxx)).w;
                    r1.x = asuint((dot(asfloat(r1.xyzx).xyz, asfloat(r1.xyzx).xyz).xxxx)).x;
                    precise float4 fxo_shader_fxo_precise_6543 = asfloat(r0.wwww) * float4(g_fogParams.m_densityHeightFalloffDistance.x, g_fogParams.m_densityHeightFalloffDistance.y, g_fogParams.m_densityHeightFalloffDistance.z, g_fogParams.m_densityHeightFalloffDistance.w).yyyy;
                    r0.w = asuint((fxo_shader_fxo_precise_6543)).w;
                    r1.y = asuint((exp2((-asfloat(r0.wwww))))).y;
                    precise float4 fxo_shader_fxo_precise_6890 = (-asfloat(r1.yyyy)) + (1.0f).xxxx;
                    r1.y = asuint((fxo_shader_fxo_precise_6890)).y;
                    precise float4 fxo_shader_fxo_precise_7006 = asfloat(r1.yyyy) * float4(g_fogParamsView.x, g_fogParamsView.y, g_fogParamsView.z, g_fogParamsView.w).xxxx;
                    r1.y = asuint((fxo_shader_fxo_precise_7006)).y;
                    precise float4 fxo_shader_fxo_precise_7195 = asfloat(r1.yyyy) / asfloat(r0.wwww);
                    r0.w = asuint((fxo_shader_fxo_precise_7195)).w;
                    r1.y = asuint((rsqrt(asfloat(r1.xxxx)))).y;
                    precise float4 fxo_shader_fxo_precise_7361 = mad(asfloat(r1.xxxx), asfloat(r1.yyyy), (-float4(g_fogParams.m_densityHeightFalloffDistance.x, g_fogParams.m_densityHeightFalloffDistance.y, g_fogParams.m_densityHeightFalloffDistance.z, g_fogParams.m_densityHeightFalloffDistance.w).zzzz));
                    r1.x = asuint((fxo_shader_fxo_precise_7361)).x;
                    r1.x = asuint((max(asfloat(r1.xxxx), (0.0f).xxxx))).x;
                    precise float4 fxo_shader_fxo_precise_7742 = asfloat(r0.wwww) * asfloat(r1.xxxx);
                    r0.w = asuint((fxo_shader_fxo_precise_7742)).w;
                    r0.w = asuint((exp2((-asfloat(r0.wwww))))).w;
                    r0.w = asuint((min(asfloat(r0.wwww), (1.0f).xxxx))).w;
                    precise float4 fxo_shader_fxo_precise_7969 = (-asfloat(r0.wwww)) + (1.0f).xxxx;
                    r0.w = asuint((fxo_shader_fxo_precise_7969)).w;
                    precise float4 fxo_shader_fxo_precise_8085 = (-asfloat(r0.wwww)) + (1.0f).xxxx;
                    r1.x = asuint((fxo_shader_fxo_precise_8085)).x;
                    precise float4 fxo_shader_fxo_precise_8201 = asfloat(r0.xzxz) + (-float4(g_fogParams.m_innerBB.x, g_fogParams.m_innerBB.y, g_fogParams.m_innerBB.z, g_fogParams.m_innerBB.w).xyzw);
                    r2.xyzw = asuint((fxo_shader_fxo_precise_8201)).xyzw;
                    o5.xyz = (asfloat(r0.xyzx)).xyz;
                    precise float4 fxo_shader_fxo_precise_8460 = mad((-asfloat(r0.yyyy)), (0.001f).xxxx, float4(g_fogParams.m_scatterStartEnabled.x, g_fogParams.m_scatterStartEnabled.y, g_fogParams.m_scatterStartEnabled.z, g_fogParams.m_scatterStartEnabled.w).zzzz);
                    r0.x = asuint((fxo_shader_fxo_precise_8460)).x;
                    precise float4 fxo_shader_fxo_precise_8741 = saturate(asfloat(r0.xxxx) * float4(g_fogParams.m_scatterStartEnabled.x, g_fogParams.m_scatterStartEnabled.y, g_fogParams.m_scatterStartEnabled.z, g_fogParams.m_scatterStartEnabled.w).wwww);
                    r0.x = asuint((fxo_shader_fxo_precise_8741)).x;
                    precise float4 fxo_shader_fxo_precise_9012 = saturate(asfloat(r2.xyzw) * float4(g_fogParams.m_outerBB.x, g_fogParams.m_outerBB.y, g_fogParams.m_outerBB.z, g_fogParams.m_outerBB.w).xyzw);
                    r2.xyzw = asuint((fxo_shader_fxo_precise_9012)).xyzw;
                    r0.yz = asuint((max(asfloat(r2.yywy), asfloat(r2.xxzx)))).yz;
                    r0.y = asuint((max(asfloat(r0.zzzz), asfloat(r0.yyyy)))).y;
                    precise float4 fxo_shader_fxo_precise_9371 = asfloat(r0.xxxx) * asfloat(r0.yyyy);
                    r0.x = asuint((fxo_shader_fxo_precise_9371)).x;
                    r0.y = asuint((asfloat((float4(0.0f, 0.0f, 0.0f, 0.0f) != float4(g_fogParams.m_colorEdgeFog.x, g_fogParams.m_colorEdgeFog.y, g_fogParams.m_colorEdgeFog.z, g_fogParams.m_colorEdgeFog.w).wwww) ? 0xffffffffu : 0u))).y;
                    r0.x = (r0.xxxx & r0.yyyy).x;
                    precise float4 fxo_shader_fxo_precise_9743 = mad(asfloat(r0.xxxx), asfloat(r1.xxxx), asfloat(r0.wwww));
                    r0.x = asuint((fxo_shader_fxo_precise_9743)).x;
                }
                else {

                    v0.xyzw = input.position0;
                    v1.x = asfloat(input.normal0);
                    v2.xyzw = input.color0;
                    v3.xy = input.texcoord0;

                    r0.x = asuint((dot(float4(g_world[2][0], g_world[2][1], g_world[2][2], g_world[2][3]).xyzx.xyz, float4(g_world[2][0], g_world[2][1], g_world[2][2], g_world[2][3]).xyzx.xyz).xxxx)).x;
                    r0.x = asuint((sqrt(asfloat(r0.xxxx)))).x;
                    r1.x = asuint((v0.zzzz)).x;
                    r1.y = asuint(((1.0f).xxxx)).y;
                    r0.y = asuint((float4(g_world[3][0], g_world[3][1], g_world[3][2], g_world[3][3]).zzzz)).y;
                    r0.z = asuint((dot(asfloat(r1.xyxx).xy, asfloat(r0.xyxx).xy).xxxx)).z;
                    r0.w = asuint((dot(float4(g_world[1][0], g_world[1][1], g_world[1][2], g_world[1][3]).xyzx.xyz, float4(g_world[1][0], g_world[1][1], g_world[1][2], g_world[1][3]).xyzx.xyz).xxxx)).w;
                    r1.z = asuint((sqrt(asfloat(r0.wwww)))).z;
                    r2.xz = asuint((v0.xxyx)).xz;
                    r2.yw = asuint((float4(0.0f, 1.0f, 0.0f, 1.0f))).yw;
                    r1.yw = asuint((float4(g_world[3][0], g_world[3][1], g_world[3][2], g_world[3][3]).xxxy)).yw;
                    r0.y = asuint((dot(asfloat(r2.zwzz).xy, asfloat(r1.zwzz).xy).xxxx)).y;
                    precise float4 fxo_shader_fxo_precise_966 = asfloat(r0.yyyy) * float4(g_viewProjMat[1][0], g_viewProjMat[1][1], g_viewProjMat[1][2], g_viewProjMat[1][3]).xyzw;
                    r3.xyzw = asuint((fxo_shader_fxo_precise_966)).xyzw;
                    r0.w = asuint((dot(float4(g_world[0][0], g_world[0][1], g_world[0][2], g_world[0][3]).xyzx.xyz, float4(g_world[0][0], g_world[0][1], g_world[0][2], g_world[0][3]).xyzx.xyz).xxxx)).w;
                    r1.x = asuint((sqrt(asfloat(r0.wwww)))).x;
                    r0.x = asuint((dot(asfloat(r2.xyxx).xy, asfloat(r1.xyxx).xy).xxxx)).x;
                    precise float4 fxo_shader_fxo_precise_1476 = mad(asfloat(r0.xxxx), float4(g_viewProjMat[0][0], g_viewProjMat[0][1], g_viewProjMat[0][2], g_viewProjMat[0][3]).xyzw, asfloat(r3.xyzw));
                    r1.xyzw = asuint((fxo_shader_fxo_precise_1476)).xyzw;
                    precise float4 fxo_shader_fxo_precise_1701 = mad(asfloat(r0.zzzz), float4(g_viewProjMat[2][0], g_viewProjMat[2][1], g_viewProjMat[2][2], g_viewProjMat[2][3]).xyzw, asfloat(r1.xyzw));
                    r1.xyzw = asuint((fxo_shader_fxo_precise_1701)).xyzw;
                    precise float4 fxo_shader_fxo_precise_1926 = asfloat(r1.xyzw) + float4(g_viewProjMat[3][0], g_viewProjMat[3][1], g_viewProjMat[3][2], g_viewProjMat[3][3]).xyzw;
                    r1.xyzw = asuint((fxo_shader_fxo_precise_1926)).xyzw;
                    precise float4 fxo_shader_fxo_precise_2129 = asfloat(r1.zzzz) + (-float4(diffuseUVSpeedAlphaOffset.x, diffuseUVSpeedAlphaOffset.y, diffuseUVSpeedAlphaOffset.z, diffuseUVSpeedAlphaOffset.w).wwww);
                    o0.z = (fxo_shader_fxo_precise_2129).z;
                    o0.xyw = (asfloat(r1.xyxw)).xyw;
                    o5.w = (asfloat(r1.wwww)).w;
                    precise float4 fxo_shader_fxo_precise_2423 = v3.xyxx + float4(diffuseUVSpeedAlphaOffset.x, diffuseUVSpeedAlphaOffset.y, diffuseUVSpeedAlphaOffset.z, diffuseUVSpeedAlphaOffset.w).xyxx;
                    r1.xy = asuint((fxo_shader_fxo_precise_2423)).xy;
                    precise float4 fxo_shader_fxo_precise_2645 = (-v2.wwww) + float4(diffuseUVSpeedAlphaOffset.x, diffuseUVSpeedAlphaOffset.y, diffuseUVSpeedAlphaOffset.z, diffuseUVSpeedAlphaOffset.w).zzzz;
                    r0.w = asuint((fxo_shader_fxo_precise_2645)).w;
                    precise float4 fxo_shader_fxo_precise_2868 = abs(asfloat(r0.wwww)) * float4(distortion_UV_Speed_Amount.x, distortion_UV_Speed_Amount.y, distortion_UV_Speed_Amount.z, distortion_UV_Speed_Amount.w).zzzw;
                    r1.zw = asuint((fxo_shader_fxo_precise_2868)).zw;
                    precise float4 fxo_shader_fxo_precise_3108 = mad(asfloat(r1.zwzz), float4(0.5f, 0.5f, 0.0f, 0.0f), asfloat(r1.xyxx));
                    o1.xy = (fxo_shader_fxo_precise_3108).xy;
                    o1.zw = ((-asfloat(r1.zzzw))).zw;
                    precise float4 fxo_shader_fxo_precise_3290 = v3.xyxx + float4(distortion_UV_Speed_Amount.x, distortion_UV_Speed_Amount.y, distortion_UV_Speed_Amount.z, distortion_UV_Speed_Amount.w).xyxx;
                    o2.xy = (fxo_shader_fxo_precise_3290).xy;
                    precise float4 fxo_shader_fxo_precise_3508 = v2.xyzw * float4(TintlColor.x, TintlColor.y, TintlColor.z, TintlColor.w).xyzw;
                    o3.xyzw = (fxo_shader_fxo_precise_3508).xyzw;
                    precise float4 fxo_shader_fxo_precise_3666 = asfloat(r0.xyzx) + (-float4(g_cameraPos.x, g_cameraPos.y, g_cameraPos.z, g_cameraPos.w).xyzx);
                    r1.xyz = asuint((fxo_shader_fxo_precise_3666)).xyz;
                    r0.w = asuint((asfloat(((0.001f).xxxx < abs(asfloat(r1.yyyy))) ? 0xffffffffu : 0u))).w;
                    r0.w = asuint((asuint(asfloat(r0.wwww)) != 0u ? asfloat(r1.yyyy) : (0.001f).xxxx)).w;
                    r1.x = asuint((dot(asfloat(r1.xyzx).xyz, asfloat(r1.xyzx).xyz).xxxx)).x;
                    precise float4 fxo_shader_fxo_precise_4100 = asfloat(r0.wwww) * float4(g_fogParams.m_densityHeightFalloffDistance.x, g_fogParams.m_densityHeightFalloffDistance.y, g_fogParams.m_densityHeightFalloffDistance.z, g_fogParams.m_densityHeightFalloffDistance.w).yyyy;
                    r0.w = asuint((fxo_shader_fxo_precise_4100)).w;
                    r1.y = asuint((exp2((-asfloat(r0.wwww))))).y;
                    precise float4 fxo_shader_fxo_precise_4447 = (-asfloat(r1.yyyy)) + (1.0f).xxxx;
                    r1.y = asuint((fxo_shader_fxo_precise_4447)).y;
                    precise float4 fxo_shader_fxo_precise_4563 = asfloat(r1.yyyy) * float4(g_fogParamsView.x, g_fogParamsView.y, g_fogParamsView.z, g_fogParamsView.w).xxxx;
                    r1.y = asuint((fxo_shader_fxo_precise_4563)).y;
                    precise float4 fxo_shader_fxo_precise_4752 = asfloat(r1.yyyy) / asfloat(r0.wwww);
                    r0.w = asuint((fxo_shader_fxo_precise_4752)).w;
                    r1.y = asuint((rsqrt(asfloat(r1.xxxx)))).y;
                    precise float4 fxo_shader_fxo_precise_4918 = mad(asfloat(r1.xxxx), asfloat(r1.yyyy), (-float4(g_fogParams.m_densityHeightFalloffDistance.x, g_fogParams.m_densityHeightFalloffDistance.y, g_fogParams.m_densityHeightFalloffDistance.z, g_fogParams.m_densityHeightFalloffDistance.w).zzzz));
                    r1.x = asuint((fxo_shader_fxo_precise_4918)).x;
                    r1.x = asuint((max(asfloat(r1.xxxx), (0.0f).xxxx))).x;
                    precise float4 fxo_shader_fxo_precise_5299 = asfloat(r0.wwww) * asfloat(r1.xxxx);
                    r0.w = asuint((fxo_shader_fxo_precise_5299)).w;
                    r0.w = asuint((exp2((-asfloat(r0.wwww))))).w;
                    r0.w = asuint((min(asfloat(r0.wwww), (1.0f).xxxx))).w;
                    precise float4 fxo_shader_fxo_precise_5526 = (-asfloat(r0.wwww)) + (1.0f).xxxx;
                    r0.w = asuint((fxo_shader_fxo_precise_5526)).w;
                    precise float4 fxo_shader_fxo_precise_5642 = (-asfloat(r0.wwww)) + (1.0f).xxxx;
                    r1.x = asuint((fxo_shader_fxo_precise_5642)).x;
                    precise float4 fxo_shader_fxo_precise_5758 = asfloat(r0.xzxz) + (-float4(g_fogParams.m_innerBB.x, g_fogParams.m_innerBB.y, g_fogParams.m_innerBB.z, g_fogParams.m_innerBB.w).xyzw);
                    r2.xyzw = asuint((fxo_shader_fxo_precise_5758)).xyzw;
                    o5.xyz = (asfloat(r0.xyzx)).xyz;
                    precise float4 fxo_shader_fxo_precise_6017 = mad((-asfloat(r0.yyyy)), (0.001f).xxxx, float4(g_fogParams.m_scatterStartEnabled.x, g_fogParams.m_scatterStartEnabled.y, g_fogParams.m_scatterStartEnabled.z, g_fogParams.m_scatterStartEnabled.w).zzzz);
                    r0.x = asuint((fxo_shader_fxo_precise_6017)).x;
                    precise float4 fxo_shader_fxo_precise_6298 = saturate(asfloat(r0.xxxx) * float4(g_fogParams.m_scatterStartEnabled.x, g_fogParams.m_scatterStartEnabled.y, g_fogParams.m_scatterStartEnabled.z, g_fogParams.m_scatterStartEnabled.w).wwww);
                    r0.x = asuint((fxo_shader_fxo_precise_6298)).x;
                    precise float4 fxo_shader_fxo_precise_6569 = saturate(asfloat(r2.xyzw) * float4(g_fogParams.m_outerBB.x, g_fogParams.m_outerBB.y, g_fogParams.m_outerBB.z, g_fogParams.m_outerBB.w).xyzw);
                    r2.xyzw = asuint((fxo_shader_fxo_precise_6569)).xyzw;
                    r0.yz = asuint((max(asfloat(r2.yywy), asfloat(r2.xxzx)))).yz;
                }
            }
        }
    }
    if (fxo_selection3 == true) {
        if (fxo_selection2 == true) {
            if (fxo_selection1 == true) {
                if (fxo_selection0 == true) {
                    r0.y = asuint((max(asfloat(r0.zzzz), asfloat(r0.yyyy)))).y;
                    precise float4 fxo_shader_fxo_precise_13180 = asfloat(r0.xxxx) * asfloat(r0.yyyy);
                    r0.x = asuint((fxo_shader_fxo_precise_13180)).x;
                    r0.y = asuint((asfloat((float4(0.0f, 0.0f, 0.0f, 0.0f) != float4(g_fogParams.m_colorEdgeFog.x, g_fogParams.m_colorEdgeFog.y, g_fogParams.m_colorEdgeFog.z, g_fogParams.m_colorEdgeFog.w).wwww) ? 0xffffffffu : 0u))).y;
                    r0.x = (r0.xxxx & r0.yyyy).x;
                    precise float4 fxo_shader_fxo_precise_13554 = asfloat(r3.xxyz) + (-float4(g_cameraPos.x, g_cameraPos.y, g_cameraPos.z, g_cameraPos.w).xxyz);
                    r0.yzw = asuint((fxo_shader_fxo_precise_13554)).yzw;
                    o5.xyz = (asfloat(r3.xyzx)).xyz;
                    r1.x = asuint((asfloat(((0.001f).xxxx < abs(asfloat(r0.zzzz))) ? 0xffffffffu : 0u))).x;
                    r1.x = asuint((asuint(asfloat(r1.xxxx)) != 0u ? asfloat(r0.zzzz) : (0.001f).xxxx)).x;
                    r0.y = asuint((dot(asfloat(r0.yzwy).xyz, asfloat(r0.yzwy).xyz).xxxx)).y;
                    precise float4 fxo_shader_fxo_precise_14028 = asfloat(r1.xxxx) * float4(g_fogParams.m_densityHeightFalloffDistance.x, g_fogParams.m_densityHeightFalloffDistance.y, g_fogParams.m_densityHeightFalloffDistance.z, g_fogParams.m_densityHeightFalloffDistance.w).yyyy;
                    r0.z = asuint((fxo_shader_fxo_precise_14028)).z;
                    r0.w = asuint((exp2((-asfloat(r0.zzzz))))).w;
                    precise float4 fxo_shader_fxo_precise_14377 = (-asfloat(r0.wwww)) + (1.0f).xxxx;
                    r0.w = asuint((fxo_shader_fxo_precise_14377)).w;
                    precise float4 fxo_shader_fxo_precise_14495 = asfloat(r0.wwww) * float4(g_fogParamsView.x, g_fogParamsView.y, g_fogParamsView.z, g_fogParamsView.w).xxxx;
                    r0.w = asuint((fxo_shader_fxo_precise_14495)).w;
                    precise float4 fxo_shader_fxo_precise_14686 = asfloat(r0.wwww) / asfloat(r0.zzzz);
                    r0.z = asuint((fxo_shader_fxo_precise_14686)).z;
                    r0.w = asuint((rsqrt(asfloat(r0.yyyy)))).w;
                    precise float4 fxo_shader_fxo_precise_14854 = mad(asfloat(r0.yyyy), asfloat(r0.wwww), (-float4(g_fogParams.m_densityHeightFalloffDistance.x, g_fogParams.m_densityHeightFalloffDistance.y, g_fogParams.m_densityHeightFalloffDistance.z, g_fogParams.m_densityHeightFalloffDistance.w).zzzz));
                    r0.y = asuint((fxo_shader_fxo_precise_14854)).y;
                    r0.y = asuint((max(asfloat(r0.yyyy), (0.0f).xxxx))).y;
                    precise float4 fxo_shader_fxo_precise_15237 = asfloat(r0.yyyy) * asfloat(r0.zzzz);
                    r0.y = asuint((fxo_shader_fxo_precise_15237)).y;
                    r0.y = asuint((exp2((-asfloat(r0.yyyy))))).y;
                    r0.y = asuint((min(asfloat(r0.yyyy), (1.0f).xxxx))).y;
                    precise float4 fxo_shader_fxo_precise_15466 = (-asfloat(r0.yyyy)) + (1.0f).xxxx;
                    r0.y = asuint((fxo_shader_fxo_precise_15466)).y;
                    precise float4 fxo_shader_fxo_precise_15584 = (-asfloat(r0.yyyy)) + (1.0f).xxxx;
                    r0.z = asuint((fxo_shader_fxo_precise_15584)).z;
                    precise float4 fxo_shader_fxo_precise_15702 = mad(asfloat(r0.xxxx), asfloat(r0.zzzz), asfloat(r0.yyyy));
                    r0.x = asuint((fxo_shader_fxo_precise_15702)).x;
                    precise float4 fxo_shader_fxo_precise_15844 = asfloat(r0.xxxx) * float4(g_fogParams.m_colorEdgeFog.x, g_fogParams.m_colorEdgeFog.y, g_fogParams.m_colorEdgeFog.z, g_fogParams.m_colorEdgeFog.w).xxyz;
                    r0.yzw = asuint((fxo_shader_fxo_precise_15844)).yzw;
                    precise float4 fxo_shader_fxo_precise_16083 = mad((-asfloat(r0.xxxx)), float4(g_fogParams.m_scatterStartEnabled.x, g_fogParams.m_scatterStartEnabled.y, g_fogParams.m_scatterStartEnabled.z, g_fogParams.m_scatterStartEnabled.w).yyyy, (1.0f).xxxx);
                    r1.w = asuint((fxo_shader_fxo_precise_16083)).w;
                    precise float4 fxo_shader_fxo_precise_16366 = asfloat(r0.yzwy) * float4(g_fogParams.m_scatterStartEnabled.x, g_fogParams.m_scatterStartEnabled.y, g_fogParams.m_scatterStartEnabled.z, g_fogParams.m_scatterStartEnabled.w).yyyy;
                    r1.xyz = asuint((fxo_shader_fxo_precise_16366)).xyz;
                    precise float4 fxo_shader_fxo_precise_16633 = mad(asfloat(r1.xyzx), float4(g_localFogForwardParams.x, g_localFogForwardParams.y, g_localFogForwardParams.z, g_localFogForwardParams.w).wwww, float4(g_localFogForwardParams.x, g_localFogForwardParams.y, g_localFogForwardParams.z, g_localFogForwardParams.w).xyzx);
                    r0.xyz = asuint((fxo_shader_fxo_precise_16633)).xyz;
                    precise float4 fxo_shader_fxo_precise_16985 = asfloat(r1.wwww) * float4(g_localFogForwardParams.x, g_localFogForwardParams.y, g_localFogForwardParams.z, g_localFogForwardParams.w).wwww;
                    r0.w = asuint((fxo_shader_fxo_precise_16985)).w;
                }
                else {
                    r0.y = asuint((max(asfloat(r0.zzzz), asfloat(r0.yyyy)))).y;
                    precise float4 fxo_shader_fxo_precise_11707 = asfloat(r0.xxxx) * asfloat(r0.yyyy);
                    r0.x = asuint((fxo_shader_fxo_precise_11707)).x;
                    r0.y = asuint((asfloat((float4(0.0f, 0.0f, 0.0f, 0.0f) != float4(g_fogParams.m_colorEdgeFog.x, g_fogParams.m_colorEdgeFog.y, g_fogParams.m_colorEdgeFog.z, g_fogParams.m_colorEdgeFog.w).wwww) ? 0xffffffffu : 0u))).y;
                    r0.x = (r0.xxxx & r0.yyyy).x;
                    precise float4 fxo_shader_fxo_precise_12081 = asfloat(r3.xxyz) + (-float4(g_cameraPos.x, g_cameraPos.y, g_cameraPos.z, g_cameraPos.w).xxyz);
                    r0.yzw = asuint((fxo_shader_fxo_precise_12081)).yzw;
                    o5.xyz = (asfloat(r3.xyzx)).xyz;
                    r1.x = asuint((asfloat(((0.001f).xxxx < abs(asfloat(r0.zzzz))) ? 0xffffffffu : 0u))).x;
                    r1.x = asuint((asuint(asfloat(r1.xxxx)) != 0u ? asfloat(r0.zzzz) : (0.001f).xxxx)).x;
                    r0.y = asuint((dot(asfloat(r0.yzwy).xyz, asfloat(r0.yzwy).xyz).xxxx)).y;
                    precise float4 fxo_shader_fxo_precise_12555 = asfloat(r1.xxxx) * float4(g_fogParams.m_densityHeightFalloffDistance.x, g_fogParams.m_densityHeightFalloffDistance.y, g_fogParams.m_densityHeightFalloffDistance.z, g_fogParams.m_densityHeightFalloffDistance.w).yyyy;
                    r0.z = asuint((fxo_shader_fxo_precise_12555)).z;
                    r0.w = asuint((exp2((-asfloat(r0.zzzz))))).w;
                    precise float4 fxo_shader_fxo_precise_12904 = (-asfloat(r0.wwww)) + (1.0f).xxxx;
                    r0.w = asuint((fxo_shader_fxo_precise_12904)).w;
                    precise float4 fxo_shader_fxo_precise_13022 = asfloat(r0.wwww) * float4(g_fogParamsView.x, g_fogParamsView.y, g_fogParamsView.z, g_fogParamsView.w).xxxx;
                    r0.w = asuint((fxo_shader_fxo_precise_13022)).w;
                    precise float4 fxo_shader_fxo_precise_13213 = asfloat(r0.wwww) / asfloat(r0.zzzz);
                    r0.z = asuint((fxo_shader_fxo_precise_13213)).z;
                    r0.w = asuint((rsqrt(asfloat(r0.yyyy)))).w;
                    precise float4 fxo_shader_fxo_precise_13381 = mad(asfloat(r0.yyyy), asfloat(r0.wwww), (-float4(g_fogParams.m_densityHeightFalloffDistance.x, g_fogParams.m_densityHeightFalloffDistance.y, g_fogParams.m_densityHeightFalloffDistance.z, g_fogParams.m_densityHeightFalloffDistance.w).zzzz));
                    r0.y = asuint((fxo_shader_fxo_precise_13381)).y;
                    r0.y = asuint((max(asfloat(r0.yyyy), (0.0f).xxxx))).y;
                    precise float4 fxo_shader_fxo_precise_13764 = asfloat(r0.yyyy) * asfloat(r0.zzzz);
                    r0.y = asuint((fxo_shader_fxo_precise_13764)).y;
                    r0.y = asuint((exp2((-asfloat(r0.yyyy))))).y;
                    r0.y = asuint((min(asfloat(r0.yyyy), (1.0f).xxxx))).y;
                    precise float4 fxo_shader_fxo_precise_13993 = (-asfloat(r0.yyyy)) + (1.0f).xxxx;
                    r0.y = asuint((fxo_shader_fxo_precise_13993)).y;
                    precise float4 fxo_shader_fxo_precise_14111 = (-asfloat(r0.yyyy)) + (1.0f).xxxx;
                    r0.z = asuint((fxo_shader_fxo_precise_14111)).z;
                    precise float4 fxo_shader_fxo_precise_14229 = mad(asfloat(r0.xxxx), asfloat(r0.zzzz), asfloat(r0.yyyy));
                    r0.x = asuint((fxo_shader_fxo_precise_14229)).x;
                    precise float4 fxo_shader_fxo_precise_14371 = asfloat(r0.xxxx) * float4(g_fogParams.m_colorEdgeFog.x, g_fogParams.m_colorEdgeFog.y, g_fogParams.m_colorEdgeFog.z, g_fogParams.m_colorEdgeFog.w).xxyz;
                    r0.yzw = asuint((fxo_shader_fxo_precise_14371)).yzw;
                    precise float4 fxo_shader_fxo_precise_14610 = mad((-asfloat(r0.xxxx)), float4(g_fogParams.m_scatterStartEnabled.x, g_fogParams.m_scatterStartEnabled.y, g_fogParams.m_scatterStartEnabled.z, g_fogParams.m_scatterStartEnabled.w).yyyy, (1.0f).xxxx);
                    r1.w = asuint((fxo_shader_fxo_precise_14610)).w;
                    precise float4 fxo_shader_fxo_precise_14893 = asfloat(r0.yzwy) * float4(g_fogParams.m_scatterStartEnabled.x, g_fogParams.m_scatterStartEnabled.y, g_fogParams.m_scatterStartEnabled.z, g_fogParams.m_scatterStartEnabled.w).yyyy;
                    r1.xyz = asuint((fxo_shader_fxo_precise_14893)).xyz;
                    precise float4 fxo_shader_fxo_precise_15160 = mad(asfloat(r1.xyzx), float4(g_localFogForwardParams.x, g_localFogForwardParams.y, g_localFogForwardParams.z, g_localFogForwardParams.w).wwww, float4(g_localFogForwardParams.x, g_localFogForwardParams.y, g_localFogForwardParams.z, g_localFogForwardParams.w).xyzx);
                    r0.xyz = asuint((fxo_shader_fxo_precise_15160)).xyz;
                    precise float4 fxo_shader_fxo_precise_15512 = asfloat(r1.wwww) * float4(g_localFogForwardParams.x, g_localFogForwardParams.y, g_localFogForwardParams.z, g_localFogForwardParams.w).wwww;
                    r0.w = asuint((fxo_shader_fxo_precise_15512)).w;
                }
            }
            else {
                if (fxo_selection0 == true) {
                    r0.y = asuint((max(asfloat(r0.zzzz), asfloat(r0.yyyy)))).y;
                    precise float4 fxo_shader_fxo_precise_11862 = asfloat(r0.xxxx) * asfloat(r0.yyyy);
                    r0.x = asuint((fxo_shader_fxo_precise_11862)).x;
                    r0.y = asuint((asfloat((float4(0.0f, 0.0f, 0.0f, 0.0f) != float4(g_fogParams.m_colorEdgeFog.x, g_fogParams.m_colorEdgeFog.y, g_fogParams.m_colorEdgeFog.z, g_fogParams.m_colorEdgeFog.w).wwww) ? 0xffffffffu : 0u))).y;
                    r0.x = (r0.xxxx & r0.yyyy).x;
                    precise float4 fxo_shader_fxo_precise_12236 = asfloat(r3.xxyz) + (-float4(g_cameraPos.x, g_cameraPos.y, g_cameraPos.z, g_cameraPos.w).xxyz);
                    r0.yzw = asuint((fxo_shader_fxo_precise_12236)).yzw;
                    o5.xyz = (asfloat(r3.xyzx)).xyz;
                    r1.x = asuint((asfloat(((0.001f).xxxx < abs(asfloat(r0.zzzz))) ? 0xffffffffu : 0u))).x;
                    r1.x = asuint((asuint(asfloat(r1.xxxx)) != 0u ? asfloat(r0.zzzz) : (0.001f).xxxx)).x;
                    r0.y = asuint((dot(asfloat(r0.yzwy).xyz, asfloat(r0.yzwy).xyz).xxxx)).y;
                    precise float4 fxo_shader_fxo_precise_12710 = asfloat(r1.xxxx) * float4(g_fogParams.m_densityHeightFalloffDistance.x, g_fogParams.m_densityHeightFalloffDistance.y, g_fogParams.m_densityHeightFalloffDistance.z, g_fogParams.m_densityHeightFalloffDistance.w).yyyy;
                    r0.z = asuint((fxo_shader_fxo_precise_12710)).z;
                    r0.w = asuint((exp2((-asfloat(r0.zzzz))))).w;
                    precise float4 fxo_shader_fxo_precise_13059 = (-asfloat(r0.wwww)) + (1.0f).xxxx;
                    r0.w = asuint((fxo_shader_fxo_precise_13059)).w;
                    precise float4 fxo_shader_fxo_precise_13177 = asfloat(r0.wwww) * float4(g_fogParamsView.x, g_fogParamsView.y, g_fogParamsView.z, g_fogParamsView.w).xxxx;
                    r0.w = asuint((fxo_shader_fxo_precise_13177)).w;
                    precise float4 fxo_shader_fxo_precise_13368 = asfloat(r0.wwww) / asfloat(r0.zzzz);
                    r0.z = asuint((fxo_shader_fxo_precise_13368)).z;
                    r0.w = asuint((rsqrt(asfloat(r0.yyyy)))).w;
                    precise float4 fxo_shader_fxo_precise_13536 = mad(asfloat(r0.yyyy), asfloat(r0.wwww), (-float4(g_fogParams.m_densityHeightFalloffDistance.x, g_fogParams.m_densityHeightFalloffDistance.y, g_fogParams.m_densityHeightFalloffDistance.z, g_fogParams.m_densityHeightFalloffDistance.w).zzzz));
                    r0.y = asuint((fxo_shader_fxo_precise_13536)).y;
                    r0.y = asuint((max(asfloat(r0.yyyy), (0.0f).xxxx))).y;
                    precise float4 fxo_shader_fxo_precise_13919 = asfloat(r0.yyyy) * asfloat(r0.zzzz);
                    r0.y = asuint((fxo_shader_fxo_precise_13919)).y;
                    r0.y = asuint((exp2((-asfloat(r0.yyyy))))).y;
                    r0.y = asuint((min(asfloat(r0.yyyy), (1.0f).xxxx))).y;
                    precise float4 fxo_shader_fxo_precise_14148 = (-asfloat(r0.yyyy)) + (1.0f).xxxx;
                    r0.y = asuint((fxo_shader_fxo_precise_14148)).y;
                    precise float4 fxo_shader_fxo_precise_14266 = (-asfloat(r0.yyyy)) + (1.0f).xxxx;
                    r0.z = asuint((fxo_shader_fxo_precise_14266)).z;
                    precise float4 fxo_shader_fxo_precise_14384 = mad(asfloat(r0.xxxx), asfloat(r0.zzzz), asfloat(r0.yyyy));
                    r0.x = asuint((fxo_shader_fxo_precise_14384)).x;
                    precise float4 fxo_shader_fxo_precise_14526 = asfloat(r0.xxxx) * float4(g_fogParams.m_colorEdgeFog.x, g_fogParams.m_colorEdgeFog.y, g_fogParams.m_colorEdgeFog.z, g_fogParams.m_colorEdgeFog.w).xxyz;
                    r0.yzw = asuint((fxo_shader_fxo_precise_14526)).yzw;
                    precise float4 fxo_shader_fxo_precise_14765 = mad((-asfloat(r0.xxxx)), float4(g_fogParams.m_scatterStartEnabled.x, g_fogParams.m_scatterStartEnabled.y, g_fogParams.m_scatterStartEnabled.z, g_fogParams.m_scatterStartEnabled.w).yyyy, (1.0f).xxxx);
                    r1.w = asuint((fxo_shader_fxo_precise_14765)).w;
                    precise float4 fxo_shader_fxo_precise_15048 = asfloat(r0.yzwy) * float4(g_fogParams.m_scatterStartEnabled.x, g_fogParams.m_scatterStartEnabled.y, g_fogParams.m_scatterStartEnabled.z, g_fogParams.m_scatterStartEnabled.w).yyyy;
                    r1.xyz = asuint((fxo_shader_fxo_precise_15048)).xyz;
                    precise float4 fxo_shader_fxo_precise_15315 = mad(asfloat(r1.xyzx), float4(g_localFogForwardParams.x, g_localFogForwardParams.y, g_localFogForwardParams.z, g_localFogForwardParams.w).wwww, float4(g_localFogForwardParams.x, g_localFogForwardParams.y, g_localFogForwardParams.z, g_localFogForwardParams.w).xyzx);
                    r0.xyz = asuint((fxo_shader_fxo_precise_15315)).xyz;
                    precise float4 fxo_shader_fxo_precise_15667 = asfloat(r1.wwww) * float4(g_localFogForwardParams.x, g_localFogForwardParams.y, g_localFogForwardParams.z, g_localFogForwardParams.w).wwww;
                    r0.w = asuint((fxo_shader_fxo_precise_15667)).w;
                }
                else {
                    precise float4 fxo_shader_fxo_precise_12067 = asfloat(r0.xxxx) * float4(g_fogParams.m_colorEdgeFog.x, g_fogParams.m_colorEdgeFog.y, g_fogParams.m_colorEdgeFog.z, g_fogParams.m_colorEdgeFog.w).xxyz;
                    r0.yzw = asuint((fxo_shader_fxo_precise_12067)).yzw;
                    precise float4 fxo_shader_fxo_precise_12306 = mad((-asfloat(r0.xxxx)), float4(g_fogParams.m_scatterStartEnabled.x, g_fogParams.m_scatterStartEnabled.y, g_fogParams.m_scatterStartEnabled.z, g_fogParams.m_scatterStartEnabled.w).yyyy, (1.0f).xxxx);
                    r1.w = asuint((fxo_shader_fxo_precise_12306)).w;
                    precise float4 fxo_shader_fxo_precise_12589 = asfloat(r0.yzwy) * float4(g_fogParams.m_scatterStartEnabled.x, g_fogParams.m_scatterStartEnabled.y, g_fogParams.m_scatterStartEnabled.z, g_fogParams.m_scatterStartEnabled.w).yyyy;
                    r1.xyz = asuint((fxo_shader_fxo_precise_12589)).xyz;
                    precise float4 fxo_shader_fxo_precise_12856 = mad(asfloat(r1.xyzx), float4(g_localFogForwardParams.x, g_localFogForwardParams.y, g_localFogForwardParams.z, g_localFogForwardParams.w).wwww, float4(g_localFogForwardParams.x, g_localFogForwardParams.y, g_localFogForwardParams.z, g_localFogForwardParams.w).xyzx);
                    r0.xyz = asuint((fxo_shader_fxo_precise_12856)).xyz;
                    precise float4 fxo_shader_fxo_precise_13208 = asfloat(r1.wwww) * float4(g_localFogForwardParams.x, g_localFogForwardParams.y, g_localFogForwardParams.z, g_localFogForwardParams.w).wwww;
                    r0.w = asuint((fxo_shader_fxo_precise_13208)).w;
                }
            }
        }
        else {
            if (fxo_selection1 == true) {
                if (fxo_selection0 == true) {
                    r0.y = asuint((max(asfloat(r0.zzzz), asfloat(r0.yyyy)))).y;
                    precise float4 fxo_shader_fxo_precise_10797 = asfloat(r0.xxxx) * asfloat(r0.yyyy);
                    r0.x = asuint((fxo_shader_fxo_precise_10797)).x;
                    r0.y = asuint((asfloat((float4(0.0f, 0.0f, 0.0f, 0.0f) != float4(g_fogParams.m_colorEdgeFog.x, g_fogParams.m_colorEdgeFog.y, g_fogParams.m_colorEdgeFog.z, g_fogParams.m_colorEdgeFog.w).wwww) ? 0xffffffffu : 0u))).y;
                    r0.x = (r0.xxxx & r0.yyyy).x;
                    precise float4 fxo_shader_fxo_precise_11171 = mad(asfloat(r0.xxxx), asfloat(r1.xxxx), asfloat(r0.wwww));
                    r0.x = asuint((fxo_shader_fxo_precise_11171)).x;
                    precise float4 fxo_shader_fxo_precise_11313 = asfloat(r0.xxxx) * float4(g_fogParams.m_colorEdgeFog.x, g_fogParams.m_colorEdgeFog.y, g_fogParams.m_colorEdgeFog.z, g_fogParams.m_colorEdgeFog.w).xxyz;
                    r0.yzw = asuint((fxo_shader_fxo_precise_11313)).yzw;
                    precise float4 fxo_shader_fxo_precise_11552 = mad((-asfloat(r0.xxxx)), float4(g_fogParams.m_scatterStartEnabled.x, g_fogParams.m_scatterStartEnabled.y, g_fogParams.m_scatterStartEnabled.z, g_fogParams.m_scatterStartEnabled.w).yyyy, (1.0f).xxxx);
                    r1.w = asuint((fxo_shader_fxo_precise_11552)).w;
                    precise float4 fxo_shader_fxo_precise_11835 = asfloat(r0.yzwy) * float4(g_fogParams.m_scatterStartEnabled.x, g_fogParams.m_scatterStartEnabled.y, g_fogParams.m_scatterStartEnabled.z, g_fogParams.m_scatterStartEnabled.w).yyyy;
                    r1.xyz = asuint((fxo_shader_fxo_precise_11835)).xyz;
                    precise float4 fxo_shader_fxo_precise_12102 = mad(asfloat(r1.xyzx), float4(g_localFogForwardParams.x, g_localFogForwardParams.y, g_localFogForwardParams.z, g_localFogForwardParams.w).wwww, float4(g_localFogForwardParams.x, g_localFogForwardParams.y, g_localFogForwardParams.z, g_localFogForwardParams.w).xyzx);
                    r0.xyz = asuint((fxo_shader_fxo_precise_12102)).xyz;
                    precise float4 fxo_shader_fxo_precise_12454 = asfloat(r1.wwww) * float4(g_localFogForwardParams.x, g_localFogForwardParams.y, g_localFogForwardParams.z, g_localFogForwardParams.w).wwww;
                    r0.w = asuint((fxo_shader_fxo_precise_12454)).w;
                }
                else {
                    r0.y = asuint((max(asfloat(r0.zzzz), asfloat(r0.yyyy)))).y;
                    precise float4 fxo_shader_fxo_precise_9328 = asfloat(r0.xxxx) * asfloat(r0.yyyy);
                    r0.x = asuint((fxo_shader_fxo_precise_9328)).x;
                    r0.y = asuint((asfloat((float4(0.0f, 0.0f, 0.0f, 0.0f) != float4(g_fogParams.m_colorEdgeFog.x, g_fogParams.m_colorEdgeFog.y, g_fogParams.m_colorEdgeFog.z, g_fogParams.m_colorEdgeFog.w).wwww) ? 0xffffffffu : 0u))).y;
                    r0.x = (r0.xxxx & r0.yyyy).x;
                    precise float4 fxo_shader_fxo_precise_9700 = mad(asfloat(r0.xxxx), asfloat(r1.xxxx), asfloat(r0.wwww));
                    r0.x = asuint((fxo_shader_fxo_precise_9700)).x;
                    precise float4 fxo_shader_fxo_precise_9840 = asfloat(r0.xxxx) * float4(g_fogParams.m_colorEdgeFog.x, g_fogParams.m_colorEdgeFog.y, g_fogParams.m_colorEdgeFog.z, g_fogParams.m_colorEdgeFog.w).xxyz;
                    r0.yzw = asuint((fxo_shader_fxo_precise_9840)).yzw;
                    precise float4 fxo_shader_fxo_precise_10077 = mad((-asfloat(r0.xxxx)), float4(g_fogParams.m_scatterStartEnabled.x, g_fogParams.m_scatterStartEnabled.y, g_fogParams.m_scatterStartEnabled.z, g_fogParams.m_scatterStartEnabled.w).yyyy, (1.0f).xxxx);
                    r1.w = asuint((fxo_shader_fxo_precise_10077)).w;
                    precise float4 fxo_shader_fxo_precise_10360 = asfloat(r0.yzwy) * float4(g_fogParams.m_scatterStartEnabled.x, g_fogParams.m_scatterStartEnabled.y, g_fogParams.m_scatterStartEnabled.z, g_fogParams.m_scatterStartEnabled.w).yyyy;
                    r1.xyz = asuint((fxo_shader_fxo_precise_10360)).xyz;
                    precise float4 fxo_shader_fxo_precise_10627 = mad(asfloat(r1.xyzx), float4(g_localFogForwardParams.x, g_localFogForwardParams.y, g_localFogForwardParams.z, g_localFogForwardParams.w).wwww, float4(g_localFogForwardParams.x, g_localFogForwardParams.y, g_localFogForwardParams.z, g_localFogForwardParams.w).xyzx);
                    r0.xyz = asuint((fxo_shader_fxo_precise_10627)).xyz;
                    precise float4 fxo_shader_fxo_precise_10979 = asfloat(r1.wwww) * float4(g_localFogForwardParams.x, g_localFogForwardParams.y, g_localFogForwardParams.z, g_localFogForwardParams.w).wwww;
                    r0.w = asuint((fxo_shader_fxo_precise_10979)).w;
                }
            }
            else {
                if (fxo_selection0 == true) {
                    r0.y = asuint((max(asfloat(r0.zzzz), asfloat(r0.yyyy)))).y;
                    precise float4 fxo_shader_fxo_precise_9485 = asfloat(r0.xxxx) * asfloat(r0.yyyy);
                    r0.x = asuint((fxo_shader_fxo_precise_9485)).x;
                    r0.y = asuint((asfloat((float4(0.0f, 0.0f, 0.0f, 0.0f) != float4(g_fogParams.m_colorEdgeFog.x, g_fogParams.m_colorEdgeFog.y, g_fogParams.m_colorEdgeFog.z, g_fogParams.m_colorEdgeFog.w).wwww) ? 0xffffffffu : 0u))).y;
                    r0.x = (r0.xxxx & r0.yyyy).x;
                    precise float4 fxo_shader_fxo_precise_9857 = mad(asfloat(r0.xxxx), asfloat(r1.xxxx), asfloat(r0.wwww));
                    r0.x = asuint((fxo_shader_fxo_precise_9857)).x;
                    precise float4 fxo_shader_fxo_precise_9997 = asfloat(r0.xxxx) * float4(g_fogParams.m_colorEdgeFog.x, g_fogParams.m_colorEdgeFog.y, g_fogParams.m_colorEdgeFog.z, g_fogParams.m_colorEdgeFog.w).xxyz;
                    r0.yzw = asuint((fxo_shader_fxo_precise_9997)).yzw;
                    precise float4 fxo_shader_fxo_precise_10234 = mad((-asfloat(r0.xxxx)), float4(g_fogParams.m_scatterStartEnabled.x, g_fogParams.m_scatterStartEnabled.y, g_fogParams.m_scatterStartEnabled.z, g_fogParams.m_scatterStartEnabled.w).yyyy, (1.0f).xxxx);
                    r1.w = asuint((fxo_shader_fxo_precise_10234)).w;
                    precise float4 fxo_shader_fxo_precise_10517 = asfloat(r0.yzwy) * float4(g_fogParams.m_scatterStartEnabled.x, g_fogParams.m_scatterStartEnabled.y, g_fogParams.m_scatterStartEnabled.z, g_fogParams.m_scatterStartEnabled.w).yyyy;
                    r1.xyz = asuint((fxo_shader_fxo_precise_10517)).xyz;
                    precise float4 fxo_shader_fxo_precise_10784 = mad(asfloat(r1.xyzx), float4(g_localFogForwardParams.x, g_localFogForwardParams.y, g_localFogForwardParams.z, g_localFogForwardParams.w).wwww, float4(g_localFogForwardParams.x, g_localFogForwardParams.y, g_localFogForwardParams.z, g_localFogForwardParams.w).xyzx);
                    r0.xyz = asuint((fxo_shader_fxo_precise_10784)).xyz;
                    precise float4 fxo_shader_fxo_precise_11136 = asfloat(r1.wwww) * float4(g_localFogForwardParams.x, g_localFogForwardParams.y, g_localFogForwardParams.z, g_localFogForwardParams.w).wwww;
                    r0.w = asuint((fxo_shader_fxo_precise_11136)).w;
                }
                else {
                    r0.y = asuint((max(asfloat(r0.zzzz), asfloat(r0.yyyy)))).y;
                    precise float4 fxo_shader_fxo_precise_7042 = asfloat(r0.xxxx) * asfloat(r0.yyyy);
                    r0.x = asuint((fxo_shader_fxo_precise_7042)).x;
                    r0.y = asuint((asfloat((float4(0.0f, 0.0f, 0.0f, 0.0f) != float4(g_fogParams.m_colorEdgeFog.x, g_fogParams.m_colorEdgeFog.y, g_fogParams.m_colorEdgeFog.z, g_fogParams.m_colorEdgeFog.w).wwww) ? 0xffffffffu : 0u))).y;
                    r0.x = (r0.xxxx & r0.yyyy).x;
                    precise float4 fxo_shader_fxo_precise_7414 = mad(asfloat(r0.xxxx), asfloat(r1.xxxx), asfloat(r0.wwww));
                    r0.x = asuint((fxo_shader_fxo_precise_7414)).x;
                    precise float4 fxo_shader_fxo_precise_7554 = asfloat(r0.xxxx) * float4(g_fogParams.m_colorEdgeFog.x, g_fogParams.m_colorEdgeFog.y, g_fogParams.m_colorEdgeFog.z, g_fogParams.m_colorEdgeFog.w).xxyz;
                    r0.yzw = asuint((fxo_shader_fxo_precise_7554)).yzw;
                    precise float4 fxo_shader_fxo_precise_7791 = mad((-asfloat(r0.xxxx)), float4(g_fogParams.m_scatterStartEnabled.x, g_fogParams.m_scatterStartEnabled.y, g_fogParams.m_scatterStartEnabled.z, g_fogParams.m_scatterStartEnabled.w).yyyy, (1.0f).xxxx);
                    r1.w = asuint((fxo_shader_fxo_precise_7791)).w;
                    precise float4 fxo_shader_fxo_precise_8072 = asfloat(r0.yzwy) * float4(g_fogParams.m_scatterStartEnabled.x, g_fogParams.m_scatterStartEnabled.y, g_fogParams.m_scatterStartEnabled.z, g_fogParams.m_scatterStartEnabled.w).yyyy;
                    r1.xyz = asuint((fxo_shader_fxo_precise_8072)).xyz;
                    precise float4 fxo_shader_fxo_precise_8337 = mad(asfloat(r1.xyzx), float4(g_localFogForwardParams.x, g_localFogForwardParams.y, g_localFogForwardParams.z, g_localFogForwardParams.w).wwww, float4(g_localFogForwardParams.x, g_localFogForwardParams.y, g_localFogForwardParams.z, g_localFogForwardParams.w).xyzx);
                    r0.xyz = asuint((fxo_shader_fxo_precise_8337)).xyz;
                    precise float4 fxo_shader_fxo_precise_8687 = asfloat(r1.wwww) * float4(g_localFogForwardParams.x, g_localFogForwardParams.y, g_localFogForwardParams.z, g_localFogForwardParams.w).wwww;
                    r0.w = asuint((fxo_shader_fxo_precise_8687)).w;
                }
            }
        }
    }
    else {
        if (fxo_selection2 == true) {
            if (fxo_selection1 == true) {
                if (fxo_selection0 == true) {
                    r0.y = asuint((max(asfloat(r0.zzzz), asfloat(r0.yyyy)))).y;
                    precise float4 fxo_shader_fxo_precise_13066 = asfloat(r0.xxxx) * asfloat(r0.yyyy);
                    r0.x = asuint((fxo_shader_fxo_precise_13066)).x;
                    r0.y = asuint((asfloat((float4(0.0f, 0.0f, 0.0f, 0.0f) != float4(g_fogParams.m_colorEdgeFog.x, g_fogParams.m_colorEdgeFog.y, g_fogParams.m_colorEdgeFog.z, g_fogParams.m_colorEdgeFog.w).wwww) ? 0xffffffffu : 0u))).y;
                    r0.x = (r0.xxxx & r0.yyyy).x;
                    precise float4 fxo_shader_fxo_precise_13440 = asfloat(r3.xxyz) + (-float4(g_cameraPos.x, g_cameraPos.y, g_cameraPos.z, g_cameraPos.w).xxyz);
                    r0.yzw = asuint((fxo_shader_fxo_precise_13440)).yzw;
                    o5.xyz = (asfloat(r3.xyzx)).xyz;
                    r1.x = asuint((asfloat(((0.001f).xxxx < abs(asfloat(r0.zzzz))) ? 0xffffffffu : 0u))).x;
                    r1.x = asuint((asuint(asfloat(r1.xxxx)) != 0u ? asfloat(r0.zzzz) : (0.001f).xxxx)).x;
                    r0.y = asuint((dot(asfloat(r0.yzwy).xyz, asfloat(r0.yzwy).xyz).xxxx)).y;
                    precise float4 fxo_shader_fxo_precise_13914 = asfloat(r1.xxxx) * float4(g_fogParams.m_densityHeightFalloffDistance.x, g_fogParams.m_densityHeightFalloffDistance.y, g_fogParams.m_densityHeightFalloffDistance.z, g_fogParams.m_densityHeightFalloffDistance.w).yyyy;
                    r0.z = asuint((fxo_shader_fxo_precise_13914)).z;
                    r0.w = asuint((exp2((-asfloat(r0.zzzz))))).w;
                    precise float4 fxo_shader_fxo_precise_14263 = (-asfloat(r0.wwww)) + (1.0f).xxxx;
                    r0.w = asuint((fxo_shader_fxo_precise_14263)).w;
                    precise float4 fxo_shader_fxo_precise_14381 = asfloat(r0.wwww) * float4(g_fogParamsView.x, g_fogParamsView.y, g_fogParamsView.z, g_fogParamsView.w).xxxx;
                    r0.w = asuint((fxo_shader_fxo_precise_14381)).w;
                    precise float4 fxo_shader_fxo_precise_14572 = asfloat(r0.wwww) / asfloat(r0.zzzz);
                    r0.z = asuint((fxo_shader_fxo_precise_14572)).z;
                    r0.w = asuint((rsqrt(asfloat(r0.yyyy)))).w;
                    precise float4 fxo_shader_fxo_precise_14740 = mad(asfloat(r0.yyyy), asfloat(r0.wwww), (-float4(g_fogParams.m_densityHeightFalloffDistance.x, g_fogParams.m_densityHeightFalloffDistance.y, g_fogParams.m_densityHeightFalloffDistance.z, g_fogParams.m_densityHeightFalloffDistance.w).zzzz));
                    r0.y = asuint((fxo_shader_fxo_precise_14740)).y;
                    r0.y = asuint((max(asfloat(r0.yyyy), (0.0f).xxxx))).y;
                    precise float4 fxo_shader_fxo_precise_15123 = asfloat(r0.yyyy) * asfloat(r0.zzzz);
                    r0.y = asuint((fxo_shader_fxo_precise_15123)).y;
                    r0.y = asuint((exp2((-asfloat(r0.yyyy))))).y;
                    r0.y = asuint((min(asfloat(r0.yyyy), (1.0f).xxxx))).y;
                    precise float4 fxo_shader_fxo_precise_15352 = (-asfloat(r0.yyyy)) + (1.0f).xxxx;
                    r0.y = asuint((fxo_shader_fxo_precise_15352)).y;
                    precise float4 fxo_shader_fxo_precise_15470 = (-asfloat(r0.yyyy)) + (1.0f).xxxx;
                    r0.z = asuint((fxo_shader_fxo_precise_15470)).z;
                    precise float4 fxo_shader_fxo_precise_15588 = mad(asfloat(r0.xxxx), asfloat(r0.zzzz), asfloat(r0.yyyy));
                    r0.x = asuint((fxo_shader_fxo_precise_15588)).x;
                    precise float4 fxo_shader_fxo_precise_15730 = asfloat(r0.xxxx) * float4(g_fogParams.m_colorEdgeFog.x, g_fogParams.m_colorEdgeFog.y, g_fogParams.m_colorEdgeFog.z, g_fogParams.m_colorEdgeFog.w).xxyz;
                    r0.yzw = asuint((fxo_shader_fxo_precise_15730)).yzw;
                    precise float4 fxo_shader_fxo_precise_15969 = mad((-asfloat(r0.xxxx)), float4(g_fogParams.m_scatterStartEnabled.x, g_fogParams.m_scatterStartEnabled.y, g_fogParams.m_scatterStartEnabled.z, g_fogParams.m_scatterStartEnabled.w).yyyy, (1.0f).xxxx);
                    r1.w = asuint((fxo_shader_fxo_precise_15969)).w;
                    precise float4 fxo_shader_fxo_precise_16252 = asfloat(r0.yzwy) * float4(g_fogParams.m_scatterStartEnabled.x, g_fogParams.m_scatterStartEnabled.y, g_fogParams.m_scatterStartEnabled.z, g_fogParams.m_scatterStartEnabled.w).yyyy;
                    r1.xyz = asuint((fxo_shader_fxo_precise_16252)).xyz;
                    precise float4 fxo_shader_fxo_precise_16519 = mad(asfloat(r1.xyzx), float4(g_localFogForwardParams.x, g_localFogForwardParams.y, g_localFogForwardParams.z, g_localFogForwardParams.w).wwww, float4(g_localFogForwardParams.x, g_localFogForwardParams.y, g_localFogForwardParams.z, g_localFogForwardParams.w).xyzx);
                    r0.xyz = asuint((fxo_shader_fxo_precise_16519)).xyz;
                    precise float4 fxo_shader_fxo_precise_16871 = asfloat(r1.wwww) * float4(g_localFogForwardParams.x, g_localFogForwardParams.y, g_localFogForwardParams.z, g_localFogForwardParams.w).wwww;
                    r0.w = asuint((fxo_shader_fxo_precise_16871)).w;
                }
                else {
                    r0.y = asuint((max(asfloat(r0.zzzz), asfloat(r0.yyyy)))).y;
                    precise float4 fxo_shader_fxo_precise_11591 = asfloat(r0.xxxx) * asfloat(r0.yyyy);
                    r0.x = asuint((fxo_shader_fxo_precise_11591)).x;
                    r0.y = asuint((asfloat((float4(0.0f, 0.0f, 0.0f, 0.0f) != float4(g_fogParams.m_colorEdgeFog.x, g_fogParams.m_colorEdgeFog.y, g_fogParams.m_colorEdgeFog.z, g_fogParams.m_colorEdgeFog.w).wwww) ? 0xffffffffu : 0u))).y;
                    r0.x = (r0.xxxx & r0.yyyy).x;
                    precise float4 fxo_shader_fxo_precise_11965 = asfloat(r3.xxyz) + (-float4(g_cameraPos.x, g_cameraPos.y, g_cameraPos.z, g_cameraPos.w).xxyz);
                    r0.yzw = asuint((fxo_shader_fxo_precise_11965)).yzw;
                    o5.xyz = (asfloat(r3.xyzx)).xyz;
                    r1.x = asuint((asfloat(((0.001f).xxxx < abs(asfloat(r0.zzzz))) ? 0xffffffffu : 0u))).x;
                    r1.x = asuint((asuint(asfloat(r1.xxxx)) != 0u ? asfloat(r0.zzzz) : (0.001f).xxxx)).x;
                    r0.y = asuint((dot(asfloat(r0.yzwy).xyz, asfloat(r0.yzwy).xyz).xxxx)).y;
                    precise float4 fxo_shader_fxo_precise_12439 = asfloat(r1.xxxx) * float4(g_fogParams.m_densityHeightFalloffDistance.x, g_fogParams.m_densityHeightFalloffDistance.y, g_fogParams.m_densityHeightFalloffDistance.z, g_fogParams.m_densityHeightFalloffDistance.w).yyyy;
                    r0.z = asuint((fxo_shader_fxo_precise_12439)).z;
                    r0.w = asuint((exp2((-asfloat(r0.zzzz))))).w;
                    precise float4 fxo_shader_fxo_precise_12788 = (-asfloat(r0.wwww)) + (1.0f).xxxx;
                    r0.w = asuint((fxo_shader_fxo_precise_12788)).w;
                    precise float4 fxo_shader_fxo_precise_12906 = asfloat(r0.wwww) * float4(g_fogParamsView.x, g_fogParamsView.y, g_fogParamsView.z, g_fogParamsView.w).xxxx;
                    r0.w = asuint((fxo_shader_fxo_precise_12906)).w;
                    precise float4 fxo_shader_fxo_precise_13097 = asfloat(r0.wwww) / asfloat(r0.zzzz);
                    r0.z = asuint((fxo_shader_fxo_precise_13097)).z;
                    r0.w = asuint((rsqrt(asfloat(r0.yyyy)))).w;
                    precise float4 fxo_shader_fxo_precise_13265 = mad(asfloat(r0.yyyy), asfloat(r0.wwww), (-float4(g_fogParams.m_densityHeightFalloffDistance.x, g_fogParams.m_densityHeightFalloffDistance.y, g_fogParams.m_densityHeightFalloffDistance.z, g_fogParams.m_densityHeightFalloffDistance.w).zzzz));
                    r0.y = asuint((fxo_shader_fxo_precise_13265)).y;
                    r0.y = asuint((max(asfloat(r0.yyyy), (0.0f).xxxx))).y;
                    precise float4 fxo_shader_fxo_precise_13648 = asfloat(r0.yyyy) * asfloat(r0.zzzz);
                    r0.y = asuint((fxo_shader_fxo_precise_13648)).y;
                    r0.y = asuint((exp2((-asfloat(r0.yyyy))))).y;
                    r0.y = asuint((min(asfloat(r0.yyyy), (1.0f).xxxx))).y;
                    precise float4 fxo_shader_fxo_precise_13877 = (-asfloat(r0.yyyy)) + (1.0f).xxxx;
                    r0.y = asuint((fxo_shader_fxo_precise_13877)).y;
                    precise float4 fxo_shader_fxo_precise_13995 = (-asfloat(r0.yyyy)) + (1.0f).xxxx;
                    r0.z = asuint((fxo_shader_fxo_precise_13995)).z;
                    precise float4 fxo_shader_fxo_precise_14113 = mad(asfloat(r0.xxxx), asfloat(r0.zzzz), asfloat(r0.yyyy));
                    r0.x = asuint((fxo_shader_fxo_precise_14113)).x;
                    precise float4 fxo_shader_fxo_precise_14255 = asfloat(r0.xxxx) * float4(g_fogParams.m_colorEdgeFog.x, g_fogParams.m_colorEdgeFog.y, g_fogParams.m_colorEdgeFog.z, g_fogParams.m_colorEdgeFog.w).xxyz;
                    r0.yzw = asuint((fxo_shader_fxo_precise_14255)).yzw;
                    precise float4 fxo_shader_fxo_precise_14494 = mad((-asfloat(r0.xxxx)), float4(g_fogParams.m_scatterStartEnabled.x, g_fogParams.m_scatterStartEnabled.y, g_fogParams.m_scatterStartEnabled.z, g_fogParams.m_scatterStartEnabled.w).yyyy, (1.0f).xxxx);
                    r1.w = asuint((fxo_shader_fxo_precise_14494)).w;
                    precise float4 fxo_shader_fxo_precise_14777 = asfloat(r0.yzwy) * float4(g_fogParams.m_scatterStartEnabled.x, g_fogParams.m_scatterStartEnabled.y, g_fogParams.m_scatterStartEnabled.z, g_fogParams.m_scatterStartEnabled.w).yyyy;
                    r1.xyz = asuint((fxo_shader_fxo_precise_14777)).xyz;
                    precise float4 fxo_shader_fxo_precise_15044 = mad(asfloat(r1.xyzx), float4(g_localFogForwardParams.x, g_localFogForwardParams.y, g_localFogForwardParams.z, g_localFogForwardParams.w).wwww, float4(g_localFogForwardParams.x, g_localFogForwardParams.y, g_localFogForwardParams.z, g_localFogForwardParams.w).xyzx);
                    r0.xyz = asuint((fxo_shader_fxo_precise_15044)).xyz;
                    precise float4 fxo_shader_fxo_precise_15396 = asfloat(r1.wwww) * float4(g_localFogForwardParams.x, g_localFogForwardParams.y, g_localFogForwardParams.z, g_localFogForwardParams.w).wwww;
                    r0.w = asuint((fxo_shader_fxo_precise_15396)).w;
                }
            }
            else {
                if (fxo_selection0 == true) {
                    r0.y = asuint((max(asfloat(r0.zzzz), asfloat(r0.yyyy)))).y;
                    precise float4 fxo_shader_fxo_precise_11748 = asfloat(r0.xxxx) * asfloat(r0.yyyy);
                    r0.x = asuint((fxo_shader_fxo_precise_11748)).x;
                    r0.y = asuint((asfloat((float4(0.0f, 0.0f, 0.0f, 0.0f) != float4(g_fogParams.m_colorEdgeFog.x, g_fogParams.m_colorEdgeFog.y, g_fogParams.m_colorEdgeFog.z, g_fogParams.m_colorEdgeFog.w).wwww) ? 0xffffffffu : 0u))).y;
                    r0.x = (r0.xxxx & r0.yyyy).x;
                    precise float4 fxo_shader_fxo_precise_12122 = asfloat(r3.xxyz) + (-float4(g_cameraPos.x, g_cameraPos.y, g_cameraPos.z, g_cameraPos.w).xxyz);
                    r0.yzw = asuint((fxo_shader_fxo_precise_12122)).yzw;
                    o5.xyz = (asfloat(r3.xyzx)).xyz;
                    r1.x = asuint((asfloat(((0.001f).xxxx < abs(asfloat(r0.zzzz))) ? 0xffffffffu : 0u))).x;
                    r1.x = asuint((asuint(asfloat(r1.xxxx)) != 0u ? asfloat(r0.zzzz) : (0.001f).xxxx)).x;
                    r0.y = asuint((dot(asfloat(r0.yzwy).xyz, asfloat(r0.yzwy).xyz).xxxx)).y;
                    precise float4 fxo_shader_fxo_precise_12596 = asfloat(r1.xxxx) * float4(g_fogParams.m_densityHeightFalloffDistance.x, g_fogParams.m_densityHeightFalloffDistance.y, g_fogParams.m_densityHeightFalloffDistance.z, g_fogParams.m_densityHeightFalloffDistance.w).yyyy;
                    r0.z = asuint((fxo_shader_fxo_precise_12596)).z;
                    r0.w = asuint((exp2((-asfloat(r0.zzzz))))).w;
                    precise float4 fxo_shader_fxo_precise_12945 = (-asfloat(r0.wwww)) + (1.0f).xxxx;
                    r0.w = asuint((fxo_shader_fxo_precise_12945)).w;
                    precise float4 fxo_shader_fxo_precise_13063 = asfloat(r0.wwww) * float4(g_fogParamsView.x, g_fogParamsView.y, g_fogParamsView.z, g_fogParamsView.w).xxxx;
                    r0.w = asuint((fxo_shader_fxo_precise_13063)).w;
                    precise float4 fxo_shader_fxo_precise_13254 = asfloat(r0.wwww) / asfloat(r0.zzzz);
                    r0.z = asuint((fxo_shader_fxo_precise_13254)).z;
                    r0.w = asuint((rsqrt(asfloat(r0.yyyy)))).w;
                    precise float4 fxo_shader_fxo_precise_13422 = mad(asfloat(r0.yyyy), asfloat(r0.wwww), (-float4(g_fogParams.m_densityHeightFalloffDistance.x, g_fogParams.m_densityHeightFalloffDistance.y, g_fogParams.m_densityHeightFalloffDistance.z, g_fogParams.m_densityHeightFalloffDistance.w).zzzz));
                    r0.y = asuint((fxo_shader_fxo_precise_13422)).y;
                    r0.y = asuint((max(asfloat(r0.yyyy), (0.0f).xxxx))).y;
                    precise float4 fxo_shader_fxo_precise_13805 = asfloat(r0.yyyy) * asfloat(r0.zzzz);
                    r0.y = asuint((fxo_shader_fxo_precise_13805)).y;
                    r0.y = asuint((exp2((-asfloat(r0.yyyy))))).y;
                    r0.y = asuint((min(asfloat(r0.yyyy), (1.0f).xxxx))).y;
                    precise float4 fxo_shader_fxo_precise_14034 = (-asfloat(r0.yyyy)) + (1.0f).xxxx;
                    r0.y = asuint((fxo_shader_fxo_precise_14034)).y;
                    precise float4 fxo_shader_fxo_precise_14152 = (-asfloat(r0.yyyy)) + (1.0f).xxxx;
                    r0.z = asuint((fxo_shader_fxo_precise_14152)).z;
                    precise float4 fxo_shader_fxo_precise_14270 = mad(asfloat(r0.xxxx), asfloat(r0.zzzz), asfloat(r0.yyyy));
                    r0.x = asuint((fxo_shader_fxo_precise_14270)).x;
                    precise float4 fxo_shader_fxo_precise_14412 = asfloat(r0.xxxx) * float4(g_fogParams.m_colorEdgeFog.x, g_fogParams.m_colorEdgeFog.y, g_fogParams.m_colorEdgeFog.z, g_fogParams.m_colorEdgeFog.w).xxyz;
                    r0.yzw = asuint((fxo_shader_fxo_precise_14412)).yzw;
                    precise float4 fxo_shader_fxo_precise_14651 = mad((-asfloat(r0.xxxx)), float4(g_fogParams.m_scatterStartEnabled.x, g_fogParams.m_scatterStartEnabled.y, g_fogParams.m_scatterStartEnabled.z, g_fogParams.m_scatterStartEnabled.w).yyyy, (1.0f).xxxx);
                    r1.w = asuint((fxo_shader_fxo_precise_14651)).w;
                    precise float4 fxo_shader_fxo_precise_14934 = asfloat(r0.yzwy) * float4(g_fogParams.m_scatterStartEnabled.x, g_fogParams.m_scatterStartEnabled.y, g_fogParams.m_scatterStartEnabled.z, g_fogParams.m_scatterStartEnabled.w).yyyy;
                    r1.xyz = asuint((fxo_shader_fxo_precise_14934)).xyz;
                    precise float4 fxo_shader_fxo_precise_15201 = mad(asfloat(r1.xyzx), float4(g_localFogForwardParams.x, g_localFogForwardParams.y, g_localFogForwardParams.z, g_localFogForwardParams.w).wwww, float4(g_localFogForwardParams.x, g_localFogForwardParams.y, g_localFogForwardParams.z, g_localFogForwardParams.w).xyzx);
                    r0.xyz = asuint((fxo_shader_fxo_precise_15201)).xyz;
                    precise float4 fxo_shader_fxo_precise_15553 = asfloat(r1.wwww) * float4(g_localFogForwardParams.x, g_localFogForwardParams.y, g_localFogForwardParams.z, g_localFogForwardParams.w).wwww;
                    r0.w = asuint((fxo_shader_fxo_precise_15553)).w;
                }
                else {
                    r0.y = asuint((exp2((-asfloat(r0.yyyy))))).y;
                    r0.y = asuint((min(asfloat(r0.yyyy), (1.0f).xxxx))).y;
                    precise float4 fxo_shader_fxo_precise_11575 = (-asfloat(r0.yyyy)) + (1.0f).xxxx;
                    r0.y = asuint((fxo_shader_fxo_precise_11575)).y;
                    precise float4 fxo_shader_fxo_precise_11693 = (-asfloat(r0.yyyy)) + (1.0f).xxxx;
                    r0.z = asuint((fxo_shader_fxo_precise_11693)).z;
                    precise float4 fxo_shader_fxo_precise_11811 = mad(asfloat(r0.xxxx), asfloat(r0.zzzz), asfloat(r0.yyyy));
                    r0.x = asuint((fxo_shader_fxo_precise_11811)).x;
                    precise float4 fxo_shader_fxo_precise_11953 = asfloat(r0.xxxx) * float4(g_fogParams.m_colorEdgeFog.x, g_fogParams.m_colorEdgeFog.y, g_fogParams.m_colorEdgeFog.z, g_fogParams.m_colorEdgeFog.w).xxyz;
                    r0.yzw = asuint((fxo_shader_fxo_precise_11953)).yzw;
                    precise float4 fxo_shader_fxo_precise_12192 = mad((-asfloat(r0.xxxx)), float4(g_fogParams.m_scatterStartEnabled.x, g_fogParams.m_scatterStartEnabled.y, g_fogParams.m_scatterStartEnabled.z, g_fogParams.m_scatterStartEnabled.w).yyyy, (1.0f).xxxx);
                    r1.w = asuint((fxo_shader_fxo_precise_12192)).w;
                    precise float4 fxo_shader_fxo_precise_12475 = asfloat(r0.yzwy) * float4(g_fogParams.m_scatterStartEnabled.x, g_fogParams.m_scatterStartEnabled.y, g_fogParams.m_scatterStartEnabled.z, g_fogParams.m_scatterStartEnabled.w).yyyy;
                    r1.xyz = asuint((fxo_shader_fxo_precise_12475)).xyz;
                    precise float4 fxo_shader_fxo_precise_12742 = mad(asfloat(r1.xyzx), float4(g_localFogForwardParams.x, g_localFogForwardParams.y, g_localFogForwardParams.z, g_localFogForwardParams.w).wwww, float4(g_localFogForwardParams.x, g_localFogForwardParams.y, g_localFogForwardParams.z, g_localFogForwardParams.w).xyzx);
                    r0.xyz = asuint((fxo_shader_fxo_precise_12742)).xyz;
                    precise float4 fxo_shader_fxo_precise_13094 = asfloat(r1.wwww) * float4(g_localFogForwardParams.x, g_localFogForwardParams.y, g_localFogForwardParams.z, g_localFogForwardParams.w).wwww;
                    r0.w = asuint((fxo_shader_fxo_precise_13094)).w;
                }
            }
        }
        else {
            if (fxo_selection1 == true) {
                if (fxo_selection0 == true) {
                    r0.y = asuint((max(asfloat(r0.zzzz), asfloat(r0.yyyy)))).y;
                    precise float4 fxo_shader_fxo_precise_10683 = asfloat(r0.xxxx) * asfloat(r0.yyyy);
                    r0.x = asuint((fxo_shader_fxo_precise_10683)).x;
                    r0.y = asuint((asfloat((float4(0.0f, 0.0f, 0.0f, 0.0f) != float4(g_fogParams.m_colorEdgeFog.x, g_fogParams.m_colorEdgeFog.y, g_fogParams.m_colorEdgeFog.z, g_fogParams.m_colorEdgeFog.w).wwww) ? 0xffffffffu : 0u))).y;
                    r0.x = (r0.xxxx & r0.yyyy).x;
                    precise float4 fxo_shader_fxo_precise_11057 = mad(asfloat(r0.xxxx), asfloat(r1.xxxx), asfloat(r0.wwww));
                    r0.x = asuint((fxo_shader_fxo_precise_11057)).x;
                    precise float4 fxo_shader_fxo_precise_11199 = asfloat(r0.xxxx) * float4(g_fogParams.m_colorEdgeFog.x, g_fogParams.m_colorEdgeFog.y, g_fogParams.m_colorEdgeFog.z, g_fogParams.m_colorEdgeFog.w).xxyz;
                    r0.yzw = asuint((fxo_shader_fxo_precise_11199)).yzw;
                    precise float4 fxo_shader_fxo_precise_11438 = mad((-asfloat(r0.xxxx)), float4(g_fogParams.m_scatterStartEnabled.x, g_fogParams.m_scatterStartEnabled.y, g_fogParams.m_scatterStartEnabled.z, g_fogParams.m_scatterStartEnabled.w).yyyy, (1.0f).xxxx);
                    r1.w = asuint((fxo_shader_fxo_precise_11438)).w;
                    precise float4 fxo_shader_fxo_precise_11721 = asfloat(r0.yzwy) * float4(g_fogParams.m_scatterStartEnabled.x, g_fogParams.m_scatterStartEnabled.y, g_fogParams.m_scatterStartEnabled.z, g_fogParams.m_scatterStartEnabled.w).yyyy;
                    r1.xyz = asuint((fxo_shader_fxo_precise_11721)).xyz;
                    precise float4 fxo_shader_fxo_precise_11988 = mad(asfloat(r1.xyzx), float4(g_localFogForwardParams.x, g_localFogForwardParams.y, g_localFogForwardParams.z, g_localFogForwardParams.w).wwww, float4(g_localFogForwardParams.x, g_localFogForwardParams.y, g_localFogForwardParams.z, g_localFogForwardParams.w).xyzx);
                    r0.xyz = asuint((fxo_shader_fxo_precise_11988)).xyz;
                    precise float4 fxo_shader_fxo_precise_12340 = asfloat(r1.wwww) * float4(g_localFogForwardParams.x, g_localFogForwardParams.y, g_localFogForwardParams.z, g_localFogForwardParams.w).wwww;
                    r0.w = asuint((fxo_shader_fxo_precise_12340)).w;
                }
                else {
                    r0.y = asuint((max(asfloat(r0.zzzz), asfloat(r0.yyyy)))).y;
                    precise float4 fxo_shader_fxo_precise_9214 = asfloat(r0.xxxx) * asfloat(r0.yyyy);
                    r0.x = asuint((fxo_shader_fxo_precise_9214)).x;
                    r0.y = asuint((asfloat((float4(0.0f, 0.0f, 0.0f, 0.0f) != float4(g_fogParams.m_colorEdgeFog.x, g_fogParams.m_colorEdgeFog.y, g_fogParams.m_colorEdgeFog.z, g_fogParams.m_colorEdgeFog.w).wwww) ? 0xffffffffu : 0u))).y;
                    r0.x = (r0.xxxx & r0.yyyy).x;
                    precise float4 fxo_shader_fxo_precise_9586 = mad(asfloat(r0.xxxx), asfloat(r1.xxxx), asfloat(r0.wwww));
                    r0.x = asuint((fxo_shader_fxo_precise_9586)).x;
                    precise float4 fxo_shader_fxo_precise_9726 = asfloat(r0.xxxx) * float4(g_fogParams.m_colorEdgeFog.x, g_fogParams.m_colorEdgeFog.y, g_fogParams.m_colorEdgeFog.z, g_fogParams.m_colorEdgeFog.w).xxyz;
                    r0.yzw = asuint((fxo_shader_fxo_precise_9726)).yzw;
                    precise float4 fxo_shader_fxo_precise_9963 = mad((-asfloat(r0.xxxx)), float4(g_fogParams.m_scatterStartEnabled.x, g_fogParams.m_scatterStartEnabled.y, g_fogParams.m_scatterStartEnabled.z, g_fogParams.m_scatterStartEnabled.w).yyyy, (1.0f).xxxx);
                    r1.w = asuint((fxo_shader_fxo_precise_9963)).w;
                    precise float4 fxo_shader_fxo_precise_10244 = asfloat(r0.yzwy) * float4(g_fogParams.m_scatterStartEnabled.x, g_fogParams.m_scatterStartEnabled.y, g_fogParams.m_scatterStartEnabled.z, g_fogParams.m_scatterStartEnabled.w).yyyy;
                    r1.xyz = asuint((fxo_shader_fxo_precise_10244)).xyz;
                    precise float4 fxo_shader_fxo_precise_10511 = mad(asfloat(r1.xyzx), float4(g_localFogForwardParams.x, g_localFogForwardParams.y, g_localFogForwardParams.z, g_localFogForwardParams.w).wwww, float4(g_localFogForwardParams.x, g_localFogForwardParams.y, g_localFogForwardParams.z, g_localFogForwardParams.w).xyzx);
                    r0.xyz = asuint((fxo_shader_fxo_precise_10511)).xyz;
                    precise float4 fxo_shader_fxo_precise_10863 = asfloat(r1.wwww) * float4(g_localFogForwardParams.x, g_localFogForwardParams.y, g_localFogForwardParams.z, g_localFogForwardParams.w).wwww;
                    r0.w = asuint((fxo_shader_fxo_precise_10863)).w;
                }
            }
            else {
                if (fxo_selection0 == true) {
                    precise float4 fxo_shader_fxo_precise_9883 = asfloat(r0.xxxx) * float4(g_fogParams.m_colorEdgeFog.x, g_fogParams.m_colorEdgeFog.y, g_fogParams.m_colorEdgeFog.z, g_fogParams.m_colorEdgeFog.w).xxyz;
                    r0.yzw = asuint((fxo_shader_fxo_precise_9883)).yzw;
                    precise float4 fxo_shader_fxo_precise_10120 = mad((-asfloat(r0.xxxx)), float4(g_fogParams.m_scatterStartEnabled.x, g_fogParams.m_scatterStartEnabled.y, g_fogParams.m_scatterStartEnabled.z, g_fogParams.m_scatterStartEnabled.w).yyyy, (1.0f).xxxx);
                    r1.w = asuint((fxo_shader_fxo_precise_10120)).w;
                    precise float4 fxo_shader_fxo_precise_10403 = asfloat(r0.yzwy) * float4(g_fogParams.m_scatterStartEnabled.x, g_fogParams.m_scatterStartEnabled.y, g_fogParams.m_scatterStartEnabled.z, g_fogParams.m_scatterStartEnabled.w).yyyy;
                    r1.xyz = asuint((fxo_shader_fxo_precise_10403)).xyz;
                    precise float4 fxo_shader_fxo_precise_10670 = mad(asfloat(r1.xyzx), float4(g_localFogForwardParams.x, g_localFogForwardParams.y, g_localFogForwardParams.z, g_localFogForwardParams.w).wwww, float4(g_localFogForwardParams.x, g_localFogForwardParams.y, g_localFogForwardParams.z, g_localFogForwardParams.w).xyzx);
                    r0.xyz = asuint((fxo_shader_fxo_precise_10670)).xyz;
                    precise float4 fxo_shader_fxo_precise_11022 = asfloat(r1.wwww) * float4(g_localFogForwardParams.x, g_localFogForwardParams.y, g_localFogForwardParams.z, g_localFogForwardParams.w).wwww;
                    r0.w = asuint((fxo_shader_fxo_precise_11022)).w;
                }
                else {
                    r0.y = asuint((max(asfloat(r0.zzzz), asfloat(r0.yyyy)))).y;
                    precise float4 fxo_shader_fxo_precise_6928 = asfloat(r0.xxxx) * asfloat(r0.yyyy);
                    r0.x = asuint((fxo_shader_fxo_precise_6928)).x;
                    r0.y = asuint((asfloat((float4(0.0f, 0.0f, 0.0f, 0.0f) != float4(g_fogParams.m_colorEdgeFog.x, g_fogParams.m_colorEdgeFog.y, g_fogParams.m_colorEdgeFog.z, g_fogParams.m_colorEdgeFog.w).wwww) ? 0xffffffffu : 0u))).y;
                    r0.x = (r0.xxxx & r0.yyyy).x;
                    precise float4 fxo_shader_fxo_precise_7300 = mad(asfloat(r0.xxxx), asfloat(r1.xxxx), asfloat(r0.wwww));
                    r0.x = asuint((fxo_shader_fxo_precise_7300)).x;
                    precise float4 fxo_shader_fxo_precise_7440 = asfloat(r0.xxxx) * float4(g_fogParams.m_colorEdgeFog.x, g_fogParams.m_colorEdgeFog.y, g_fogParams.m_colorEdgeFog.z, g_fogParams.m_colorEdgeFog.w).xxyz;
                    r0.yzw = asuint((fxo_shader_fxo_precise_7440)).yzw;
                    precise float4 fxo_shader_fxo_precise_7677 = mad((-asfloat(r0.xxxx)), float4(g_fogParams.m_scatterStartEnabled.x, g_fogParams.m_scatterStartEnabled.y, g_fogParams.m_scatterStartEnabled.z, g_fogParams.m_scatterStartEnabled.w).yyyy, (1.0f).xxxx);
                    r1.w = asuint((fxo_shader_fxo_precise_7677)).w;
                    precise float4 fxo_shader_fxo_precise_7958 = asfloat(r0.yzwy) * float4(g_fogParams.m_scatterStartEnabled.x, g_fogParams.m_scatterStartEnabled.y, g_fogParams.m_scatterStartEnabled.z, g_fogParams.m_scatterStartEnabled.w).yyyy;
                    r1.xyz = asuint((fxo_shader_fxo_precise_7958)).xyz;
                    precise float4 fxo_shader_fxo_precise_8223 = mad(asfloat(r1.xyzx), float4(g_localFogForwardParams.x, g_localFogForwardParams.y, g_localFogForwardParams.z, g_localFogForwardParams.w).wwww, float4(g_localFogForwardParams.x, g_localFogForwardParams.y, g_localFogForwardParams.z, g_localFogForwardParams.w).xyzx);
                    r0.xyz = asuint((fxo_shader_fxo_precise_8223)).xyz;
                    precise float4 fxo_shader_fxo_precise_8573 = asfloat(r1.wwww) * float4(g_localFogForwardParams.x, g_localFogForwardParams.y, g_localFogForwardParams.z, g_localFogForwardParams.w).wwww;
                    r0.w = asuint((fxo_shader_fxo_precise_8573)).w;
                }
            }
        }
    }
    r2.x = asuint((asfloat((float4(0.0f, 0.0f, 0.0f, 0.0f) != float4(g_localFogForwardEnable.x, g_localFogForwardEnable.y, g_localFogForwardEnable.z, g_localFogForwardEnable.w).xxxx) ? 0xffffffffu : 0u))).x;
    o4.xyzw = (asuint(asfloat(r2.xxxx)) != 0u ? asfloat(r0.xyzw) : asfloat(r1.xyzw)).xyzw;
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
    precise float4 fxo_shader_fxo_precise_1097 = saturate(asfloat(r1.xxxx) + float4(alphaFadeAmountFresnel.x, alphaFadeAmountFresnel.y, alphaFadeAmountFresnel.z, alphaFadeAmountFresnel.w).xxxx);
    r1.x = asuint((fxo_shader_fxo_precise_1097)).x;
    if (fxo_selection0 == true) {
        precise float4 fxo_shader_fxo_precise_1324 = mad(v3.wwww, asfloat(r1.xxxx), asfloat(r0.wwww));
        r0.w = asuint((fxo_shader_fxo_precise_1324)).w;
        precise float4 fxo_shader_fxo_precise_1455 = asfloat(r0.wwww) + (-1.0f).xxxx;
        r0.w = asuint((fxo_shader_fxo_precise_1455)).w;
        precise float4 fxo_shader_fxo_precise_1567 = saturate(asfloat(r0.wwww) * float4(alphaFadeAmountFresnel.x, alphaFadeAmountFresnel.y, alphaFadeAmountFresnel.z, alphaFadeAmountFresnel.w).yyyy);
        r0.w = asuint((fxo_shader_fxo_precise_1567)).w;
    }
    else {
        precise float4 fxo_shader_fxo_precise_1324 = asfloat(r1.xxxx) * v3.wwww;
        r1.x = asuint((fxo_shader_fxo_precise_1324)).x;
        precise float4 fxo_shader_fxo_precise_1433 = saturate(asfloat(r0.wwww) * asfloat(r1.xxxx));
        r0.w = asuint((fxo_shader_fxo_precise_1433)).w;
    }
    r1.x = asuint((asfloat((asint(float4(g_ditherCoeff, asfloat((g_enableVisTunnel) ? 0xffffffffu : 0u), asfloat(alphaReference), 0.0f).yyyy) != asint((0.0f).xxxx)) ? 0xffffffffu : 0u))).x;
    r1.y = asuint((asfloat((asint(float4(g_visTunnelObjectsParams.opacityPower, g_visTunnelObjectsParams.maxAspectRatio, g_visTunnelObjectsParams.minimumFade, asfloat(g_visTunnelObjectsParams.enabled)).wwww) != asint((0.0f).xxxx)) ? 0xffffffffu : 0u))).y;
    r1.x = (r1.yyyy & r1.xxxx).x;
    if (asuint((asfloat(r1.xxxx)).x) != 0u) {
        if (fxo_selection0 == true) {
            precise float4 fxo_shader_fxo_precise_2318 = v5.xyzx + (-float4(g_lodCameraPos.x, g_lodCameraPos.y, g_lodCameraPos.z, g_lodCameraPos.w).xyzx);
            r1.xyz = asuint((fxo_shader_fxo_precise_2318)).xyz;
        }
        else {
            precise float4 fxo_shader_fxo_precise_2085 = v5.xyzx + (-float4(g_lodCameraPos.x, g_lodCameraPos.y, g_lodCameraPos.z, g_lodCameraPos.w).xyzx);
            r1.xyz = asuint((fxo_shader_fxo_precise_2085)).xyz;
        }
        r1.x = asuint((dot(asfloat(r1.xyzx).xyz, asfloat(r1.xyzx).xyz).xxxx)).x;
        r1.x = asuint((sqrt(asfloat(r1.xxxx)))).x;
        if (fxo_selection0 == true) {
            precise float4 fxo_shader_fxo_precise_2641 = asfloat(r1.xxxx) * float4(g_lodCameraPos.x, g_lodCameraPos.y, g_lodCameraPos.z, g_lodCameraPos.w).wwww;
            r1.x = asuint((fxo_shader_fxo_precise_2641)).x;
            precise float4 fxo_shader_fxo_precise_2834 = saturate(asfloat(r1.xxxx) / float4(g_visTunnelObjectsParams.workingDistance, g_visTunnelObjectsParams.screenSpaceFactor, g_visTunnelObjectsParams.nearConeRadius, g_visTunnelObjectsParams.farConeRadius).xxxx);
            r1.x = asuint((fxo_shader_fxo_precise_2834)).x;
            precise float4 fxo_shader_fxo_precise_3132 = float4(g_screen.x, g_screen.y, g_screen.z, g_screen.w).wwww * float4(g_screen.x, g_screen.y, g_screen.z, g_screen.w).xxxx;
            r1.y = asuint((fxo_shader_fxo_precise_3132)).y;
            precise float4 fxo_shader_fxo_precise_3344 = v0.xxxy * float4(g_screen.x, g_screen.y, g_screen.z, g_screen.w).zzzw;
            r1.zw = asuint((fxo_shader_fxo_precise_3344)).zw;
            precise float4 fxo_shader_fxo_precise_3506 = asfloat(r1.zzzw) / float4(g_DRRParams.x, g_DRRParams.y, g_DRRParams.z, g_DRRParams.w).xxxy;
            r1.zw = asuint((fxo_shader_fxo_precise_3506)).zw;
            precise float4 fxo_shader_fxo_precise_3689 = asfloat(r1.zzzw) + float4(0.0f, 0.0f, -0.5f, -0.5f);
            r1.zw = asuint((fxo_shader_fxo_precise_3689)).zw;
            precise float4 fxo_shader_fxo_precise_3827 = (-asfloat(r1.xxxx)) + (1.0f).xxxx;
            r2.x = asuint((fxo_shader_fxo_precise_3827)).x;
        }
        else {
            precise float4 fxo_shader_fxo_precise_2408 = asfloat(r1.xxxx) * float4(g_lodCameraPos.x, g_lodCameraPos.y, g_lodCameraPos.z, g_lodCameraPos.w).wwww;
            r1.x = asuint((fxo_shader_fxo_precise_2408)).x;
            precise float4 fxo_shader_fxo_precise_2601 = saturate(asfloat(r1.xxxx) / float4(g_visTunnelObjectsParams.workingDistance, g_visTunnelObjectsParams.screenSpaceFactor, g_visTunnelObjectsParams.nearConeRadius, g_visTunnelObjectsParams.farConeRadius).xxxx);
            r1.x = asuint((fxo_shader_fxo_precise_2601)).x;
            precise float4 fxo_shader_fxo_precise_2899 = float4(g_screen.x, g_screen.y, g_screen.z, g_screen.w).wwww * float4(g_screen.x, g_screen.y, g_screen.z, g_screen.w).xxxx;
            r1.y = asuint((fxo_shader_fxo_precise_2899)).y;
            precise float4 fxo_shader_fxo_precise_3111 = v0.xxxy * float4(g_screen.x, g_screen.y, g_screen.z, g_screen.w).zzzw;
            r1.zw = asuint((fxo_shader_fxo_precise_3111)).zw;
            precise float4 fxo_shader_fxo_precise_3273 = asfloat(r1.zzzw) / float4(g_DRRParams.x, g_DRRParams.y, g_DRRParams.z, g_DRRParams.w).xxxy;
            r1.zw = asuint((fxo_shader_fxo_precise_3273)).zw;
            precise float4 fxo_shader_fxo_precise_3456 = asfloat(r1.zzzw) + float4(0.0f, 0.0f, -0.5f, -0.5f);
            r1.zw = asuint((fxo_shader_fxo_precise_3456)).zw;
            precise float4 fxo_shader_fxo_precise_3594 = (-asfloat(r1.xxxx)) + (1.0f).xxxx;
            r2.x = asuint((fxo_shader_fxo_precise_3594)).x;
        }
        r2.x = asuint((log2(asfloat(r2.xxxx)))).x;
        if (fxo_selection0 == true) {
            precise float4 fxo_shader_fxo_precise_4001 = asfloat(r2.xxxx) * float4(g_visTunnelObjectsParams.opacityPower, g_visTunnelObjectsParams.maxAspectRatio, g_visTunnelObjectsParams.minimumFade, asfloat(g_visTunnelObjectsParams.enabled)).xxxx;
            r2.x = asuint((fxo_shader_fxo_precise_4001)).x;
        }
        else {
            precise float4 fxo_shader_fxo_precise_3768 = asfloat(r2.xxxx) * float4(g_visTunnelObjectsParams.opacityPower, g_visTunnelObjectsParams.maxAspectRatio, g_visTunnelObjectsParams.minimumFade, asfloat(g_visTunnelObjectsParams.enabled)).xxxx;
            r2.x = asuint((fxo_shader_fxo_precise_3768)).x;
        }
        r2.x = asuint((exp2(asfloat(r2.xxxx)))).x;
        if (fxo_selection0 == true) {
            precise float4 fxo_shader_fxo_precise_4334 = mad(asfloat(r2.xxxx), float4(g_visTunnelObjectsParams.workingDistance, g_visTunnelObjectsParams.screenSpaceFactor, g_visTunnelObjectsParams.nearConeRadius, g_visTunnelObjectsParams.farConeRadius).zzzz, float4(g_visTunnelObjectsParams.workingDistance, g_visTunnelObjectsParams.screenSpaceFactor, g_visTunnelObjectsParams.nearConeRadius, g_visTunnelObjectsParams.farConeRadius).wwww);
            r2.x = asuint((fxo_shader_fxo_precise_4334)).x;
            precise float4 fxo_shader_fxo_precise_4806 = asfloat(r1.zzwz) / asfloat(r2.xxxx);
            r2.yz = asuint((fxo_shader_fxo_precise_4806)).yz;
        }
        else {
            precise float4 fxo_shader_fxo_precise_4101 = mad(asfloat(r2.xxxx), float4(g_visTunnelObjectsParams.workingDistance, g_visTunnelObjectsParams.screenSpaceFactor, g_visTunnelObjectsParams.nearConeRadius, g_visTunnelObjectsParams.farConeRadius).zzzz, float4(g_visTunnelObjectsParams.workingDistance, g_visTunnelObjectsParams.screenSpaceFactor, g_visTunnelObjectsParams.nearConeRadius, g_visTunnelObjectsParams.farConeRadius).wwww);
            r2.x = asuint((fxo_shader_fxo_precise_4101)).x;
            precise float4 fxo_shader_fxo_precise_4573 = asfloat(r1.zzwz) / asfloat(r2.xxxx);
            r2.yz = asuint((fxo_shader_fxo_precise_4573)).yz;
        }
        r1.y = asuint((min(asfloat(r1.yyyy), float4(g_visTunnelObjectsParams.opacityPower, g_visTunnelObjectsParams.maxAspectRatio, g_visTunnelObjectsParams.minimumFade, asfloat(g_visTunnelObjectsParams.enabled)).yyyy))).y;
        if (fxo_selection0 == true) {
            precise float4 fxo_shader_fxo_precise_5158 = asfloat(r1.yyyy) * asfloat(r2.yyyy);
            r2.x = asuint((fxo_shader_fxo_precise_5158)).x;
            precise float4 fxo_shader_fxo_precise_5284 = asfloat(r2.xxzx) + float4(0.0f, 0.5f, 0.5f, 0.0f);
            r1.yz = asuint((fxo_shader_fxo_precise_5284)).yz;
        }
        else {
            precise float4 fxo_shader_fxo_precise_4925 = asfloat(r1.yyyy) * asfloat(r2.yyyy);
            r2.x = asuint((fxo_shader_fxo_precise_4925)).x;
            precise float4 fxo_shader_fxo_precise_5051 = asfloat(r2.xxzx) + float4(0.0f, 0.5f, 0.5f, 0.0f);
            r1.yz = asuint((fxo_shader_fxo_precise_5051)).yz;
        }
        r2.xyzw = asuint((tex2D(g_visTunnelObjectsSampler, asfloat(r1.yzyy).xy).xyzw)).xyzw;
        r1.y = asuint((log2(asfloat(r2.wwww)))).y;
        if (fxo_selection0 == true) {
            precise float4 fxo_shader_fxo_precise_5568 = asfloat(r1.yyyy) * float4(g_visTunnelObjectsParams.workingDistance, g_visTunnelObjectsParams.screenSpaceFactor, g_visTunnelObjectsParams.nearConeRadius, g_visTunnelObjectsParams.farConeRadius).yyyy;
            r1.y = asuint((fxo_shader_fxo_precise_5568)).y;
        }
        else {
            precise float4 fxo_shader_fxo_precise_5334 = asfloat(r1.yyyy) * float4(g_visTunnelObjectsParams.workingDistance, g_visTunnelObjectsParams.screenSpaceFactor, g_visTunnelObjectsParams.nearConeRadius, g_visTunnelObjectsParams.farConeRadius).yyyy;
            r1.y = asuint((fxo_shader_fxo_precise_5334)).y;
        }
        r1.y = asuint((exp2(asfloat(r1.yyyy)))).y;
        r1.y = asuint((min(asfloat(r1.yyyy), (1.0f).xxxx))).y;
        r1.z = asuint((max(float4(g_visTunnelObjectsParams.opacityPower, g_visTunnelObjectsParams.maxAspectRatio, g_visTunnelObjectsParams.minimumFade, asfloat(g_visTunnelObjectsParams.enabled)).zzzz, (0.1f).xxxx))).z;
        r1.y = asuint((max(asfloat(r1.zzzz), asfloat(r1.yyyy)))).y;
        r1.x = asuint((max(asfloat(r1.xxxx), asfloat(r1.yyyy)))).x;
        if (fxo_selection0 == true) {
            precise float4 fxo_shader_fxo_precise_6325 = float4(g_time.x, g_time.y, g_time.z, g_time.w).zzzz * float4(g_TAAParams2.x, g_TAAParams2.y, g_TAAParams2.z, g_TAAParams2.w).yyyy;
            r1.y = asuint((fxo_shader_fxo_precise_6325)).y;
        }
        else {
            precise float4 fxo_shader_fxo_precise_6091 = float4(g_time.x, g_time.y, g_time.z, g_time.w).zzzz * float4(g_TAAParams2.x, g_TAAParams2.y, g_TAAParams2.z, g_TAAParams2.w).yyyy;
            r1.y = asuint((fxo_shader_fxo_precise_6091)).y;
        }
        r1.z = asuint((asfloat(uint4(asfloat(r1.yyyy))))).z;
        r1.z = (r1.zzzz & (3u).xxxx).z;
        if (fxo_selection0 == true) {
            r1.w = asuint((dot(fxo_icb_16[asuint((asfloat(r1.zzzz)).x)].xyxx.xy, v0.xyxx.xy).xxxx)).w;
            r1.z = asuint((dot(fxo_icb_16[asuint((asfloat(r1.zzzz)).x)].zxzz.xy, v0.xyxx.xy).xxxx)).z;
            precise float4 fxo_shader_fxo_precise_6844 = asfloat(r1.zzzz) * (0.5698403f).xxxx;
            r1.z = asuint((fxo_shader_fxo_precise_6844)).z;
            precise float4 fxo_shader_fxo_precise_6965 = mad(asfloat(r1.wwww), (0.7548777f).xxxx, asfloat(r1.zzzz));
            r1.z = asuint((fxo_shader_fxo_precise_6965)).z;
            precise float4 fxo_shader_fxo_precise_7108 = mad(asfloat(r1.yyyy), (0.41421357f).xxxx, asfloat(r1.zzzz));
            r1.y = asuint((fxo_shader_fxo_precise_7108)).y;
        }
        else {
            r1.w = asuint((dot(fxo_icb_17[asuint((asfloat(r1.zzzz)).x)].xyxx.xy, v0.xyxx.xy).xxxx)).w;
            r1.z = asuint((dot(fxo_icb_17[asuint((asfloat(r1.zzzz)).x)].zxzz.xy, v0.xyxx.xy).xxxx)).z;
            precise float4 fxo_shader_fxo_precise_6610 = asfloat(r1.zzzz) * (0.5698403f).xxxx;
            r1.z = asuint((fxo_shader_fxo_precise_6610)).z;
            precise float4 fxo_shader_fxo_precise_6731 = mad(asfloat(r1.wwww), (0.7548777f).xxxx, asfloat(r1.zzzz));
            r1.z = asuint((fxo_shader_fxo_precise_6731)).z;
            precise float4 fxo_shader_fxo_precise_6874 = mad(asfloat(r1.yyyy), (0.41421357f).xxxx, asfloat(r1.zzzz));
            r1.y = asuint((fxo_shader_fxo_precise_6874)).y;
        }
        r1.y = asuint((frac(asfloat(r1.yyyy)))).y;
        if (fxo_selection0 == true) {
            precise float4 fxo_shader_fxo_precise_7302 = (-asfloat(r1.yyyy)) + asfloat(r1.xxxx);
            r1.x = asuint((fxo_shader_fxo_precise_7302)).x;
        }
        else {
            precise float4 fxo_shader_fxo_precise_7068 = (-asfloat(r1.yyyy)) + asfloat(r1.xxxx);
            r1.x = asuint((fxo_shader_fxo_precise_7068)).x;
        }
        r1.x = asuint((log2(asfloat(r1.xxxx)))).x;
        if (fxo_selection0 == true) {
            precise float4 fxo_shader_fxo_precise_7482 = asfloat(r1.xxxx) * float4(selfIllumLight.x, selfIllumLight.y, selfIllumLight.z, g_visibilityTunnelCompensation).wwww;
            r1.x = asuint((fxo_shader_fxo_precise_7482)).x;
        }
        else {
            precise float4 fxo_shader_fxo_precise_7248 = asfloat(r1.xxxx) * float4(selfIllumLight.x, selfIllumLight.y, selfIllumLight.z, g_visibilityTunnelCompensation).wwww;
            r1.x = asuint((fxo_shader_fxo_precise_7248)).x;
        }
        r1.x = asuint((exp2(asfloat(r1.xxxx)))).x;
        r1.x = asuint((asfloat((asfloat(r1.xxxx) >= (1e-04f).xxxx) ? 0xffffffffu : 0u))).x;
        r1.x = (r1.xxxx & (1065353216u).xxxx).x;
        if (fxo_selection0 == true) {
            precise float4 fxo_shader_fxo_precise_7879 = asfloat(r0.wwww) * asfloat(r1.xxxx);
            o0.w = (fxo_shader_fxo_precise_7879).w;
        }
        else {
            precise float4 fxo_shader_fxo_precise_7645 = asfloat(r0.wwww) * asfloat(r1.xxxx);
            o0.w = (fxo_shader_fxo_precise_7645).w;
        }
    }
    else {
        o0.w = (asfloat(r0.wwww)).w;
    }
    if (fxo_selection0 == true) {
        precise float4 fxo_shader_fxo_precise_8057 = asfloat(r0.xyzx) * v3.xyzx;
        r0.xyz = asuint((fxo_shader_fxo_precise_8057)).xyz;
    }
    else {
        precise float4 fxo_shader_fxo_precise_7823 = asfloat(r0.xyzx) * v3.xyzx;
        r0.xyz = asuint((fxo_shader_fxo_precise_7823)).xyz;
    }
    r0.w = asuint((asuint(float4(asfloat((g_enableEnvMultiplier) ? 0xffffffffu : 0u), 0.0f, 0.0f, 0.0f).xxxx) != 0u ? float4(g_envLumMultipliers.x, g_envLumMultipliers.y, g_envLumMultipliers.z, g_envLumMultipliers.w).xxxx : (1.0f).xxxx)).w;
    if (fxo_selection0 == true) {
        precise float4 fxo_shader_fxo_precise_8411 = asfloat(r0.wwww) * asfloat(r0.xyzx);
        r1.xyz = asuint((fxo_shader_fxo_precise_8411)).xyz;
        precise float4 fxo_shader_fxo_precise_8533 = mad(asfloat(r1.xyzx), v4.wwww, v4.xyzx);
        r2.xyz = asuint((fxo_shader_fxo_precise_8533)).xyz;
    }
    else {
        precise float4 fxo_shader_fxo_precise_8177 = asfloat(r0.wwww) * asfloat(r0.xyzx);
        r1.xyz = asuint((fxo_shader_fxo_precise_8177)).xyz;
        precise float4 fxo_shader_fxo_precise_8299 = mad(asfloat(r1.xyzx), v4.wwww, v4.xyzx);
        r2.xyz = asuint((fxo_shader_fxo_precise_8299)).xyz;
        r1.w = asuint((saturate(float4(softFactor, fadeMinDistance, fadeMaxDistance, fogAdjustBlend).wwww))).w;
        precise float4 fxo_shader_fxo_precise_8533 = (-asfloat(r1.wwww)) + (1.0f).xxxx;
        r1.w = asuint((fxo_shader_fxo_precise_8533)).w;
    }
    if (fxo_selection0 == true) {
        r1.w = asuint((saturate(float4(softFactor, fadeMinDistance, fadeMaxDistance, fogAdjustBlend).wwww))).w;
        precise float4 fxo_shader_fxo_precise_8767 = (-asfloat(r1.wwww)) + (1.0f).xxxx;
        r1.w = asuint((fxo_shader_fxo_precise_8767)).w;
        precise float4 fxo_shader_fxo_precise_8883 = mad((-asfloat(r0.xyzx)), asfloat(r0.wwww), asfloat(r2.xyzx));
        r0.xyz = asuint((fxo_shader_fxo_precise_8883)).xyz;
        precise float4 fxo_shader_fxo_precise_9030 = mad(asfloat(r1.wwww), asfloat(r0.xyzx), asfloat(r1.xyzx));
        o0.xyz = (fxo_shader_fxo_precise_9030).xyz;
    }
    else {
        precise float4 fxo_shader_fxo_precise_8649 = mad((-asfloat(r0.xyzx)), asfloat(r0.wwww), asfloat(r2.xyzx));
        r0.xyz = asuint((fxo_shader_fxo_precise_8649)).xyz;
        precise float4 fxo_shader_fxo_precise_8796 = mad(asfloat(r1.wwww), asfloat(r0.xyzx), asfloat(r1.xyzx));
        o0.xyz = (fxo_shader_fxo_precise_8796).xyz;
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

