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
float g_ditherCoeff < bool exposed = true; string Name = "Dithering coefficient"; string GroupName = "Dithering"; float4 range = {0, 100, 1, 1}; > = 100.0;
int alphaReference < bool exposed = true; string name = "Reference Value"; string desc = "The alpha value cut-off value"; string groupName = "Material Settings.Alpha Test"; float4 range = {0, 255, 1, 0}; >;
float4 TintlColor < bool exposed = true; string name = "Tint Color"; string groupName = "Volumetric Settings.Diffuse Map"; string control = "ColorPicker"; string alphaMode = "Alpha"; > = float4(1.0, 1.0, 1.0, 1.0);
float4 diffuseUVSpeedAlphaOffset < bool exposed = true; string xyName = "UV Speed"; string xyDesc = "The speed of the shaft Diffuse map. 
Using 2 values for animation in each axis. Vertical and horizontal. 
If use time enable then texture will animate in shader.
If use time disable then UV Speed seting shaft of texture."; string zName = "Forward Multiplier"; string zDesc = "Brightnes multiplyer for Forward render."; string wName = "Camera Offset"; string xyGroupName = "Volumetric Settings.Diffuse Map"; string zGroupName = "Volumetric Settings.Lighting"; string wGroupName = "Volumetric Settings.Other"; > = float4(0.0, 0.0, 1.0, 0.0);
float4 distortion_UV_Speed_Amount < bool exposed = true; string xyName = "UV Speed"; string xyDesc = "Displacement speed Distortion Map. 
Uses 2 values for animation on each axis. Vertical and horizontal. 
If enabled use time texture animated in a shader.
If not, then UV speed sets the texture offset."; string zwName = "Distortion Amount"; string zwDesc = "Impact force of Distortion Map. 
The Distortion Map texture distorts the UV coordinates. And as a result, 
it shifts the pixels in accordance with the direction from the 
Distortion Map texture, and the distance specified in
this parameter. Distance in UV coordinates.
2 values are used distortion on each axis. Vertical and horizontal."; string xyGroupName = "Volumetric Settings.Distortion Map"; string zwGroupName = "Volumetric Settings.Diffuse Map"; >;
float distortionFrequency < bool exposed = true; string name = "Frequency"; string desc = "Frame blending frequency,
frames per second."; string groupName = "Volumetric Settings.Distortion Map.Distortion Animation"; > = 1.0;
float4 distortionFrames < bool exposed = true; string xyName = "Offset Frames"; string xyDesc = "In fact, Distortion Map is sampled not once, but twice. Let's call these two samples Frames.
After sampling Frames are blended depending on the various factors. This property controls
how Frames are spread across the overall texture relative to each other. Set it up regarding
texture UV axes."; string zwName = "Distance Frames"; string zwDesc = "UV offset in time. Blending occurs in cycles; in each cycle, 2 frames are blended. 
For each subsequent cycle, we shift UV coordinates of pairs of frames at this value.
Uses 2 values for offset on each axis. Vertical and horizontal."; > = float4(0.1, 0.2, 0.5, 0.5);
float4 phase_UV_Speed_Scale < bool exposed = true; string xyName = "UV Speed"; string xyDesc = "The speed of the shaft Animation map. 
Using 2 values for animation in each axis. Vertical and horizontal. 
If use time enable then texture will animate in shader.
If use time disable then UV Speed seting shaft of texture."; string zwName = "UV Scale"; string zwDesc = "Scaling Animation Map. Changes the scale of the Animation Map
to produce a larger or smaller texture pattern.
2 values are used for scaling along each axis. 
Vertical and horizontal."; string groupName = "Volumetric Settings.Distortion Map.Animation Map"; > = float4(0.0, 0.0, 1.0, 1.0);
float4 opacity_UV_Speed_Scale < bool exposed = true; string xyName = "UV Speed"; string xyDesc = "The speed of the shaft Animation map. 
Using 2 values for animation in each axis. Vertical and horizontal. 
If use time enable then texture will animate in shader.
If use time disable then UV Speed seting shaft of texture."; string zwName = "UV Scale"; string zwDesc = "Scaling Opacity Map.
Scaling Opacity Map. 
Changes the scale of the Animation Map to produce a larger or smaller texture pattern.
2 values are used for scaling along each axis. Vertical and horizontal.
if = 1.0 then Scale like Diffuse map;

if > 1.0 then Texture shrinks;

if < 1.0 then Texture stretched."; string groupName = "Volumetric Settings.Opacity Map"; > = float4(0.0, 0.0, 1.0, 1.0);
float4 lightMultipliers < bool exposed = true; string xName = "Deferred Multiplier"; string yName = "Scattered Light Multiplier"; string zName = "Indirect Light Multiplier"; string groupName = "Volumetric Settings.Lighting"; > = float4(1.0, 0.0, 0.0, 0.0);
float g_visibilityTunnelCompensation < bool exposed = true; string name = "Vis. Tunnel compensation"; string desc = "Amplifies the effect of the visibility tunnel. The higher the value, the more aggressively the tunnel reduces object transparency."; string groupName = "Volumetric Settings.Lighting"; > = 1.0;
float3 selfIllumLight < bool exposed = true; string name = "Self Illum Light"; string desc = "Coloured Self Illumination Light"; string groupName = "Volumetric Settings.Lighting"; string control = "ColorPicker"; >;
bool g_enableVisTunnel < bool exposed = false; string name = "Enable Visibility Tunnel"; string groupName = "Visibility Tunnel"; >;
float overTerrainHeight < bool exposed = true; string name = "Over Terrain Height"; string desc = "The distance of the model from the terrain when attaching it."; string groupName = "Model Settings"; string control = "Slider"; float4 range = {0, 50, 0.01, 2}; >;
float4 alphaFadeAmountSoft < bool exposed = true; string xName = "Fade Min Alpha"; string yName = "Fade Max Distance"; string zName = "Fade Min Distance"; string wName = "Soft Factor"; string groupName = "Volumetric Settings.Other"; > = float4(1.0, 1.0, 0.01, 0.1);
float4 compensationValue < bool exposed = true; string xName = "Tonemap Compensation"; string xDesc = "Recommended to use in the range 0-1 (off/on)"; string xGroupName = "Volumetric Settings.Lighting"; >;
float4 opacity_UV_Distortion_Amount < bool exposed = true; string xyName = "Distortion Amount"; string zwName = "UV Scale"; string xyDesc = "Impact of Distortion Map on Opacity Map. 
The Distortion Map texture distorts the UV coordinates. And as a result, it shift
the pixels in accordance with the direction from the Distortion Map texture, and 
the distance specified in this parameter. Distance in UV coordinates. 2 values 
are used distortion on each axis. Vertical and horizontal."; string zwDesc = "Scaling of Distortion Map.
Changes the scale of the distortion map for a larger or finer texture pattern.
Uses 2 values for scaling on each axis. Vertical and horizontal.

if =1.0 then Scale like Diffuse map.

> 1.0 then texture shrinks;

if < 1.0 then texture stretched."; string xyGroupName = "Volumetric Settings.Opacity Map"; string zwGroupName = "Volumetric Settings.Distortion Map"; > = float4(0.0, 0.0, 1.0, 1.0);
float fogAdjustBlend < bool exposed = true; string name = "Fog Adjust Blend"; string groupName = "Fog Settings"; string control = "Slider"; string desc = "Effect of fog configured in Environment:

0 - fog influences the effect fully 
(recommended for non-emissive effects - smokes, mists, etc);

1 - fog settings are ignored by the effect 
(recommended for emissive effects such as flames)."; float4 range = {0, 1, 0.01, 2}; >;
bool g_enableEnvMultiplier < bool exposed = true; string name = "Enable Environment Luminance Multipliers"; string groupName = "Environment override"; string desc = "Controls whether VFX models multiplier parameter from Environment settings is applied"; >;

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
selection bool gradientMapEnable < bool exposed = true; string name = "Use Gradient Map"; string desc = "Enable the use of gradient mapping. 
For gradient mapping, the alpha channel of the Diffuse Map is used. 
If Gradient map is used, RGB - Diffuse Map channels are not used."; string groupName = "Volumetric Settings.Gradient Map"; > = false : [true, false];
selection bool enableLighting < bool exposed = true; string name = "Enable Lighting"; string desc = "Enable lighting for smoke, sand, etc."; string groupName = "Volumetric Settings.Lighting"; > = false : [true, false];
selection bool g_useTime < bool exposed = true; string name = "Use Time"; string desc = "On/Off scrolling animation in the shader for: 
Opacity Map, Diffuse Map, Distortion Map, Animation Map.
If Use Time is enabled, the texture is animated in the shader. 
If not, then this parameter sets the texture offset, and it can be animated in the sequence."; string groupName = "Volumetric Settings.Other"; > = true : [true, false];
selection bool attachToTerrain < bool exposed = true; string name = "Attach Model to Terrain"; string desc = "Before using this functionality, please make sure that that your model's coordinates
lie in the positive half-space after export. In addition, it is expected that the
minimum height of the top of the model will be belong to the plane y = 0, 
and the maximum height vertex of the model belongs to the plane y = h, 
where h is the height of the model."; string groupName = "Model Settings"; > = false : [true, false];
selection bool alphaFreshnelEnable < bool exposed = true; string name = "Use Alpha Freshnel Map"; string desc = "Enable Alpha Freshnel.
Changes the transparency and color of a polygon, depending on the angle between
the polygon normal and the camera direction. Needed to hide the polygon if we 
see it from the end. And also other effects. The polygon's transparency and
color change according to the gradient map and the angle between the
normal and the camera."; string groupName = "Volumetric Settings.Alpha Freshnel"; > = false : [true, false];
selection bool opacityMapEnable < bool exposed = true; string name = "Use Opacity Map"; string desc = "Enables use of opacity map"; string groupName = "Volumetric Settings. Opacity Map"; > = false : [true, false];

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
Texture2D diffuseMap < bool exposed = true; string name = "Diffuse Map"; string desc = "This is the visible texture. 
If a Gradient map is not used, the RGB is taken from this texture.
If Gradient map is used, then it is applied to the alpha channel of the Diffuse Map.
RGB - Diffuse Map channels are not used.
The alpha channel is always used."; string groupName = "Volumetric Settings.Diffuse Map"; >;
Texture2D gradientMap < bool exposed = true; string name = "Gradient Map"; string desc = "Gradient texture. 
For gradient mapping, the alpha channel of Diffuse Map is used.
Rectangular texture ~ 128 x 4.
Save in HDR format from Photoshop in floats (32 32 32 32f ARGB 128 bbp floating point).
The leftmost position on the texture is black pixels.
The far right position is white pixels."; string groupName = "Volumetric Settings.Gradient Map"; >;
Texture2D distortionMap < bool exposed = true; string name = "Distortion Map"; string desc = "Distortion texture. 
Uses RG channels to direct distortion along each axis. Vertical and horizontal. 
The Distortion Map texture distorts the UV coordinates, and shifts the pixels 
according to the direction from the Distortion Map texture. 
Midpoint gray (128,128,128) - no distortion. 
Deviations from this parameter up or down distort the UV."; string groupName = "Volumetric Settings.Distortion Map"; >;
Texture2D phaseMap < bool exposed = true; string name = "Animation Map"; string desc = "When scrolling enabled by Use Time checkbox Distortion Map is scrolled in a very continuous, smooth way.
Animation Map is the approach that the one may use in order to bring discontinuity or even discreteness
in this process. Values from Animation Map will be used as modifiers added to the texture coordinates
calculated for Distortion Map sampling.

Only G-channel is used.
Better to use DXT1 (BC1) compression."; >;
Texture2D opacityMap < bool exposed = true; string name = "Opacity Map"; string desc = "It's like a second alpha channel. 
Only the G channel is used. 
It's best to use DXT1."; string groupName = "Volumetric Settings.Opacity Map"; >;
Texture2D rampFreshnelMap < bool exposed = true; string name = "Freshnel Map"; string desc = "Gradient used as a Freshnel ramp texture. Controls how model edges fall off into the background color.
Resulting effect depends on the viewing angle. Leftmost side of the texture controls the effect for
viewing angle equal to 90 degrees. Rightmost side of the texture controls the effect for viewing angle
equal to 0 degrees.

Texture is rectangular: ~128 x 4 px.
Should be saved in HDR format [saving parameteres for Photoshop: 
(32f 32f 32f 32f RGBA 128 bbp floating point)]."; string groupName = "Volumetric Settings.Alpha Freshnel"; >;

SamplerState SS_FILTER_AUTO_ADDRESS_AUTO_shared {
        AddressU = (texAddressMode == 1) ? WRAP : (texAddressMode == 2) ? MIRROR : CLAMP;
        AddressV = (texAddressMode == 1) ? WRAP : (texAddressMode == 2) ? MIRROR : CLAMP;
        AddressW = (texAddressMode == 1) ? WRAP : (texAddressMode == 2) ? MIRROR : CLAMP;
        MinFilter = g_minMagFilter;
        MagFilter = LINEAR;
        MipFilter = g_mipFilter;
        MaxAnisotropy = g_maxAnisotropy;
        MipLODBias = 0.0;
};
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
SamplerState SS_FILTER_POINT_ADDRESS_CLAMP_shared {
        AddressU = CLAMP;
        AddressV = CLAMP;
        AddressW = CLAMP;
        MinFilter = POINT;
        MagFilter = POINT;
        MipFilter = POINT;
        MaxAnisotropy = 1;
        MipLODBias = 0.0;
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

sampler gradientMapSampler = sampler_state
{
    Texture = gradientMap;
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

sampler rampFreshnelMapSampler = sampler_state
{
    Texture = rampFreshnelMap;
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
    float4 texcoord1 : TEXCOORD1;
    float4 texcoord2 : TEXCOORD2;
    float4 texcoord3 : TEXCOORD3;
    float4 texcoord4 : TEXCOORD4;
    float texcoord5 : TEXCOORD5;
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

VS_OUTPUT fxo_entry0(VS_INPUT input, uniform bool AttachToTerrain, uniform bool EnableLighting, uniform bool UseTime)
{
    VS_OUTPUT output;
    float2 transformed = mul(float4(input.position0.xyz, 1.0), g_world).xz;
    uint value = input.normal0 >> 16u & 255u;
    float value1 = float(input.normal0 >> 8u & 255u);
    float3 transformed2 = mul(float3(float(input.normal0 & 255u) * 0.007874016 - 1.0, value1 * 0.007874016 - 1.0,
        float(value) * 0.007874016 - 1.0), (float3x3)g_world);
    float2 sum5 = g_cameraPos.xz - transformed;
    float2 value5;
    if (UseTime)
    {
        value5 = g_time.x * distortion_UV_Speed_Amount.xy;
    }
    else
    {
        value5 = distortion_UV_Speed_Amount.xy;
    }
    float2 value6;
    if (UseTime)
    {
        value6 = g_time.x * phase_UV_Speed_Scale.xy;
    }
    else
    {
        value6 = phase_UV_Speed_Scale.xy;
    }
    float2 value7;
    if (UseTime)
    {
        value7 = g_time.x * opacity_UV_Speed_Scale.xy;
    }
    else
    {
        value7 = opacity_UV_Speed_Scale.xy;
    }
    float2 value8;
    if (UseTime)
    {
        value8 = g_time.x * diffuseUVSpeedAlphaOffset.xy;
    }
    else
    {
        value8 = diffuseUVSpeedAlphaOffset.xy;
    }
    float4 factor = saturate((transformed.xyxy - g_fogParams.m_innerBB) * g_fogParams.m_outerBB);
    float2 value12 = max(factor.yw, factor.xz);
    float2 sum6 = transformed - g_cameraPos.xz;
    bool condition = 0.0 != g_localFogForwardEnable.x;
    output.texcoord0 = float4(value8 + input.texcoord0, (value6 + input.texcoord0) * phase_UV_Speed_Scale.zw);
    output.texcoord1 = float4((value5 + input.texcoord0) * opacity_UV_Distortion_Amount.zw, (value7 + input.texcoord0)
        * opacity_UV_Speed_Scale.zw);
    float transformed1;
    if (!AttachToTerrain)
    {
        transformed1 = mul(float4(input.position0.xyz, 1.0), g_world).y;
    }
    float3 direction, product2;
    if (EnableLighting)
    {
        direction = normalize(transformed2.yzx);
        product2 = lightMultipliers.y * (g_HDRParams.y * g_sunLight.m_color.xyz);
    }
    if (AttachToTerrain)
    {
        float2 sum = min(max(transformed, g_atlasDescHM.bound.xy), g_atlasDescHM.bound.zw) - g_atlasDescHM.bound.xy;
        float2 value2 = min(1.0 / g_atlasDescHM.grid.zw - 1.0, max(floor(sum * g_atlasDescHM.grid.xy), 0.0));
        float2 sum1 = sum * g_atlasDescHM.grid.xy - value2;
        float4 atlasIndirectHMSample = tex2Dlod(atlasIndirectHMSampler,
            float4((value2 + 0.5) * g_atlasDescHM.grid.zw, 0.0, 0.0));
        float value3 = floor(atlasIndirectHMSample.x * g_atlasDescHM.grid.z);
        float value4 = floor(atlasIndirectHMSample.x - value3 / g_atlasDescHM.grid.z);
        float product = (value4 * g_atlasDescHM.tex.z + g_atlasDescHM.tex.w + 0.5) * g_atlasDescHM.tex.x;
        float product1 = (value3 * g_atlasDescHM.tex.z + g_atlasDescHM.tex.w + 0.5) * g_atlasDescHM.tex.y;
        float sum2 = (value3 + 1.0) * g_atlasDescHM.tex.z - g_atlasDescHM.tex.w;
        float sum3 = (value4 + 1.0) * g_atlasDescHM.tex.z - g_atlasDescHM.tex.w - 0.5;
        transformed1 = tex2Dlod(atlasTilesHMSampler,
            float4(float2(lerp(product, sum3 * g_atlasDescHM.tex.x, sum1.x),
            lerp(product1, (sum2 - 0.5) * g_atlasDescHM.tex.y, sum1.y)), 0.0, 0.0)).x + overTerrainHeight
            + input.position0.y;
    }
    float4 transformed3 = mul(float4(float3(transformed.x, transformed1, transformed.y), 1.0), g_viewProjMat);
    float sum4 = transformed3.w + diffuseUVSpeedAlphaOffset.w;
    float value9;
    if (EnableLighting)
    {
        value9 = (product2.x + max(dot(g_sh9[0], float4(1.0, direction)), 0.0001) * lightMultipliers.z
            + selfIllumLight.x) * input.color0.x;
    }
    else
    {
        value9 = input.color0.x;
    }
    float value10;
    if (EnableLighting)
    {
        value10 = (product2.y + max(dot(g_sh9[1], float4(1.0, direction)), 0.0001) * lightMultipliers.z
            + selfIllumLight.y) * input.color0.y;
    }
    else
    {
        value10 = input.color0.y;
    }
    float value11;
    if (EnableLighting)
    {
        value11 = (product2.z + max(dot(g_sh9[2], float4(1.0, direction)), 0.0001) * lightMultipliers.z
            + selfIllumLight.z) * input.color0.z;
    }
    else
    {
        value11 = input.color0.z;
    }
    float sum7 = transformed1 - g_cameraPos.y;
    float dotProduct = dot(float3(sum6.x, sum7, sum6.y), float3(sum6.x, sum7, sum6.y));
    float product3 = (0.001 < abs(sum7) ? sum7 : 0.001) * g_fogParams.m_densityHeightFalloffDistance.y;
    float ratio = (1.0 - exp2(-product3)) * g_fogParamsView.x / product3;
    float product4 = dotProduct * rsqrt(dotProduct);
    float3 product5 = pow(saturate(dot(normalize(float3(sum6.x, sum7, sum6.y)), -g_sunLight.m_dir)),
        max(g_fogParams.m_scatterColorSunExp.w, 0.0001)) * g_fogParams.m_scatterColorSunExp.xyz;
    float product6 = max(product4 - g_fogParams.m_scatterStartEnabled.x, 0.0) * ratio;
    output.sv_position0 = float4(transformed3.xy, transformed3.w * transformed3.z / sum4, transformed3.w);
    output.texcoord2 = float4(value9 * TintlColor.x * lightMultipliers.x, value10 * TintlColor.y * lightMultipliers.x,
        value11 * TintlColor.z * lightMultipliers.x, input.color0.w * TintlColor.w);
    output.texcoord4.y = transformed1;
    output.texcoord4.xzw = float3(transformed, sum4);
    float3 direction1 = normalize(float3(sum5.x, g_cameraPos.y - transformed1, sum5.y));
    float value13;
    if (EnableLighting)
    {
        value13 = dot(direction1.yzx, direction);
    }
    else
    {
        value13 = dot(direction1, normalize(transformed2));
    }
    float value14 = 0.0 != g_fogParams.m_colorEdgeFog.w
        ? saturate((g_fogParams.m_scatterStartEnabled.z - transformed1 * 0.001) * g_fogParams.m_scatterStartEnabled.w)
        * max(value12.y, value12.x) : 0.0;
    float blended = lerp(1.0
        - min(exp2(-(ratio * max(product4 - g_fogParams.m_densityHeightFalloffDistance.z, 0.0))), 1.0), 1.0, value14);
    float3 product7 = (g_fogParams.m_colorEdgeFog.xyz * blended + lerp(1.0 - min(exp2(-product6), 1.0), 1.0, value14)
        * product5) * g_fogParams.m_scatterStartEnabled.y;
    float sum8 = 1.0 - blended * g_fogParams.m_scatterStartEnabled.y;
    if (g_volumetricFogParams.fogEnabled != 0u)
    {
        float3 transformed4 = mul(float4(float3(transformed.x, transformed1, transformed.y), 1.0),
            g_jitteredViewProjMat).xyw;
        float2 factor1 = saturate(transformed4.xy / transformed4.z * float2(0.5, -0.5) + 0.5);
        float value15 = float(g_volumetricFogParams.fogTextureDepth);
        float sum9 = value15 * (length(float3(sum6.x, sum7, sum6.y)) / g_volumetricFogParams.fogDistance)
            / g_volumetricFogParams.curveCConst + 1.0;
        float4 volumetricFogTextureSample = g_volumetricFogTexture.SampleLevel(SS_FILTER_LINEAR_ADDRESS_CLAMP_shared,
            float3(factor1, saturate(log2(sum9) * g_volumetricFogParams.curvePConst * 1.0000002 / value15)), 0.0);
        product7 = product7 * volumetricFogTextureSample.w + volumetricFogTextureSample.xyz;
        sum8 *= volumetricFogTextureSample.w;
    }
    output.texcoord3 = float4(condition ? product7 * g_localFogForwardParams.w + g_localFogForwardParams.xyz
        : product7, condition ? sum8 * g_localFogForwardParams.w : sum8);
    output.texcoord5 = 1.0 - (1.0 - abs(value13));
    return output;
}

static const float2 fxo_table1_0[4] = {
    float2(1.0, 0.0), float2(0.0, -1.0), float2(-1.0, 0.0), float2(0.0, 1.0)
};
static const float fxo_table1_1[4] = {
    0.0, 1.0, 0.0, -1.0
};

PS_OUTPUT fxo_entry1(VS_OUTPUT input, uniform bool AlphaFreshnelEnable, uniform bool GradientMapEnable,
    uniform bool OpacityMapEnable)
{
    PS_OUTPUT output;
    float factor = saturate((input.texcoord4.w - alphaFadeAmountSoft.z)
        / (alphaFadeAmountSoft.y - alphaFadeAmountSoft.z));
    float value = max(alphaFadeAmountSoft.w, 0.0001);
    float2 product = input.sv_position0.xy * g_screen.zw;
    float sum = abs(g_hierarchicalZMap.SampleLevel(SS_FILTER_POINT_ADDRESS_CLAMP_shared, product, 0.0).x)
        * g_farNearPlane.x - input.texcoord4.w;
    float sum1 = phaseMap.Sample(SS_FILTER_AUTO_ADDRESS_AUTO_shared, input.texcoord0.zw).y - 0.5;
    float sum2 = g_time.x * distortionFrequency + sum1 * 2.0;
    float2 sum3 = distortionMap.Sample(SS_FILTER_AUTO_ADDRESS_AUTO_shared, input.texcoord1.xy - distortionFrames.xy
        * floor(sum2) + distortionFrames.zw).xy - 0.5;
    float2 sum4 = distortionMap.Sample(SS_FILTER_AUTO_ADDRESS_AUTO_shared, input.texcoord1.xy - distortionFrames.xy
        * floor(sum2 - 0.5)).xy - 0.5;
    float sum5 = sin(sum2 * 6.283185 - 1.5707963) + 1.0;
    float2 sum6 = sum3 * 2.0 * (sum5 * 0.5) + (1.0 - sum5 * 0.5) * (sum4 * 2.0);
    float4 diffuseMapSample = diffuseMap.Sample(SS_FILTER_AUTO_ADDRESS_AUTO_shared, sum6
        * distortion_UV_Speed_Amount.zw + input.texcoord0.xy);
    float product1 = saturate(1.0 / value * sum) * (saturate(factor + alphaFadeAmountSoft.x) * input.texcoord2.w);
    if (OpacityMapEnable)
    {
        product1 *= opacityMap.Sample(SS_FILTER_AUTO_ADDRESS_AUTO_shared, sum6 * opacity_UV_Distortion_Amount.xy
            * opacity_UV_Speed_Scale.zw + input.texcoord1.zw).y;
    }
    float product2 = diffuseMapSample.w * product1;
    float value4 = g_enableEnvMultiplier ? g_envLumMultipliers.x : 1.0;
    float product3;
    float3 rampFreshnelMapXyz;
    if (AlphaFreshnelEnable)
    {
        float4 rampFreshnelMapSample;
        if (!GradientMapEnable)
        {
            rampFreshnelMapSample = tex2D(rampFreshnelMapSampler, float2(input.texcoord5, 0.5));
            product2 *= rampFreshnelMapSample.w;
        }
        else
        {
            float4 rampFreshnelMapSample1 = rampFreshnelMap.Sample(SS_FILTER_LINEAR_ADDRESS_CLAMP_shared,
                float2(input.texcoord5, 0.5));
            product3 = rampFreshnelMapSample1.w * product2;
            rampFreshnelMapXyz = rampFreshnelMapSample1.xyz;
        }
        if (!GradientMapEnable)
        {
            rampFreshnelMapXyz = rampFreshnelMapSample.xyz;
        }
    }
    if (g_visTunnelObjectsParams.enabled != 0 && g_enableVisTunnel)
    {
        float factor1 = saturate(length(input.texcoord4.xyz - g_lodCameraPos.xyz) * g_lodCameraPos.w
            / g_visTunnelObjectsParams.workingDistance);
        float2 ratio = (product / g_DRRParams.xy - 0.5)
            / (pow(1.0 - factor1, g_visTunnelObjectsParams.opacityPower) * g_visTunnelObjectsParams.nearConeRadius
            + g_visTunnelObjectsParams.farConeRadius);
        float sum7 = min(g_screen.w * g_screen.x, g_visTunnelObjectsParams.maxAspectRatio) * ratio.x + 0.5;
        float sum8 = ratio.y + 0.5;
        float value1 = max(factor1,
            max(max(g_visTunnelObjectsParams.minimumFade, 0.1),
            min(pow(tex2D(g_visTunnelObjectsSampler, float2(sum7, sum8)).w,
            g_visTunnelObjectsParams.screenSpaceFactor), 1.0)));
        float product4 = g_time.z * g_TAAParams2.y;
        uint value2 = uint(product4) & 3u;
        float2 tableValue = fxo_table1_0[value2];
        float dotProduct = dot(tableValue, input.sv_position0.xy);
        float product5 = dot(float2(fxo_table1_1[value2], tableValue.x), input.sv_position0.xy) * 0.5698403;
        float value3 = pow(value1 - frac(product4 * 0.41421357 + (dotProduct * 0.7548777 + product5)),
            g_visibilityTunnelCompensation) >= 0.0001 ? 1.0 : 0.0;
        if (!AlphaFreshnelEnable || !GradientMapEnable)
        {
            product2 *= value3;
        }
        else
        {
            product3 *= value3;
        }
    }
    float3 gradientMapXyz;
    float4 gradientMapSample;
    if (!AlphaFreshnelEnable && GradientMapEnable)
    {
        gradientMapSample = tex2D(gradientMapSampler, float2(product2, 0.5));
        gradientMapXyz = gradientMapSample.xyz;
    }
    else if (!GradientMapEnable)
    {
        gradientMapXyz = pow(diffuseMapSample.xyz, g_gammaCorrection.x);
    }
    float3 product6;
    float4 gradientMapSample1;
    if (!AlphaFreshnelEnable || !GradientMapEnable)
    {
        product6 = gradientMapXyz * input.texcoord2.xyz;
    }
    else
    {
        gradientMapSample1 = gradientMap.Sample(SS_FILTER_LINEAR_ADDRESS_CLAMP_shared, float2(product3, 0.5));
        product6 = gradientMapSample1.xyz * input.texcoord2.xyz;
    }
    if (AlphaFreshnelEnable)
    {
        product6 *= rampFreshnelMapXyz;
    }
    float3 blended = lerp(product6, product6
        * min(max(g_lastFrameAvgLumMap.Sample(SS_FILTER_POINT_ADDRESS_CLAMP_shared, float2(0.0, 0.0)).x, 0.1), 10.0),
        compensationValue.x);
    float3 product7 = blended * value4;
    output.sv_target0.xyz = (1.0 - saturate(fogAdjustBlend))
        * (product7 * input.texcoord3.w + input.texcoord3.xyz - blended * value4) + product7;
    if (GradientMapEnable)
    {
        if (AlphaFreshnelEnable)
        {
            output.sv_target0.w = gradientMapSample1.w;
        }
        else
        {
            output.sv_target0.w = gradientMapSample.w;
        }
    }
    else
    {
        output.sv_target0.w = product2;
    }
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
        VertexShader = compile vs_4_0 fxo_entry0(attachToTerrain, enableLighting, g_useTime);
        PixelShader = compile ps_4_0 fxo_entry1(alphaFreshnelEnable, gradientMapEnable, opacityMapEnable);
    }
}

