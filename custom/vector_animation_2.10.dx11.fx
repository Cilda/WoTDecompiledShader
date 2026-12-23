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
float g_ditherCoeff < int exposed = 1; string Name = "Dithering coefficient"; string GroupName = "Dithering"; float4 range = {0, 100, 1, 1}; >;
int alphaReference < int exposed = 1; string name = "Reference Value"; string desc = "The alpha value cut-off value"; string groupName = "Material Settings.Alpha Test"; float4 range = {0, 255, 1, 0}; >;
float4 TintlColor < int exposed = 1; string name = "Tint Color"; string groupName = "Volumetric Settings.Diffuse Map"; string control = "ColorPicker"; string alphaMode = "Alpha"; >;
float4 diffuseUVSpeedAlphaOffset < int exposed = 1; string xyName = "UV Speed"; string xyDesc = "The speed of the shaft Diffuse map. 
Using 2 values for animation in each axis. Vertical and horizontal. 
If use time enable then texture will animate in shader.
If use time disable then UV Speed seting shaft of texture."; string zName = "Forward Multiplier"; string zDesc = "Brightnes multiplyer for Forward render."; string wName = "Camera Offset"; string xyGroupName = "Volumetric Settings.Diffuse Map"; string zGroupName = "Volumetric Settings.Lighting"; string wGroupName = "Volumetric Settings.Other"; >;
float4 distortion_UV_Speed_Amount < int exposed = 1; string xyName = "UV Speed"; string xyDesc = "Displacement speed Distortion Map. 
Uses 2 values for animation on each axis. Vertical and horizontal. 
If enabled use time texture animated in a shader.
If not, then UV speed sets the texture offset."; string zwName = "Distortion Amount"; string zwDesc = "Impact force of Distortion Map. 
The Distortion Map texture distorts the UV coordinates. And as a result, 
it shifts the pixels in accordance with the direction from the 
Distortion Map texture, and the distance specified in
this parameter. Distance in UV coordinates.
2 values are used distortion on each axis. Vertical and horizontal."; string xyGroupName = "Volumetric Settings.Distortion Map"; string zwGroupName = "Volumetric Settings.Diffuse Map"; >;
float distortionFrequency < int exposed = 1; string name = "Frequency"; string desc = "Frame blending frequency,
frames per second."; string groupName = "Volumetric Settings.Distortion Map.Distortion Animation"; >;
float4 distortionFrames < int exposed = 1; string xyName = "Offset Frames"; string xyDesc = "In fact, Distortion Map is sampled not once, but twice. Let's call these two samples Frames.
After sampling Frames are blended depending on the various factors. This property controls
how Frames are spread across the overall texture relative to each other. Set it up regarding
texture UV axes."; string zwName = "Distance Frames"; string zwDesc = "UV offset in time. Blending occurs in cycles; in each cycle, 2 frames are blended. 
For each subsequent cycle, we shift UV coordinates of pairs of frames at this value.
Uses 2 values for offset on each axis. Vertical and horizontal."; >;
float4 phase_UV_Speed_Scale < int exposed = 1; string xyName = "UV Speed"; string xyDesc = "The speed of the shaft Animation map. 
Using 2 values for animation in each axis. Vertical and horizontal. 
If use time enable then texture will animate in shader.
If use time disable then UV Speed seting shaft of texture."; string zwName = "UV Scale"; string zwDesc = "Scaling Animation Map. Changes the scale of the Animation Map
to produce a larger or smaller texture pattern.
2 values are used for scaling along each axis. 
Vertical and horizontal."; string groupName = "Volumetric Settings.Distortion Map.Animation Map"; >;
float4 opacity_UV_Speed_Scale < int exposed = 1; string xyName = "UV Speed"; string xyDesc = "The speed of the shaft Animation map. 
Using 2 values for animation in each axis. Vertical and horizontal. 
If use time enable then texture will animate in shader.
If use time disable then UV Speed seting shaft of texture."; string zwName = "UV Scale"; string zwDesc = "Scaling Opacity Map.
Scaling Opacity Map. 
Changes the scale of the Animation Map to produce a larger or smaller texture pattern.
2 values are used for scaling along each axis. Vertical and horizontal.
if = 1.0 then Scale like Diffuse map;

if > 1.0 then Texture shrinks;

if < 1.0 then Texture stretched."; string groupName = "Volumetric Settings.Opacity Map"; >;
float4 lightMultipliers < int exposed = 1; string xName = "Deferred Multiplier"; string yName = "Scattered Light Multiplier"; string zName = "Indirect Light Multiplier"; string groupName = "Volumetric Settings.Lighting"; >;
float g_visibilityTunnelCompensation < int exposed = 1; string name = "Vis. Tunnel compensation"; string desc = "Amplifies the effect of the visibility tunnel. The higher the value, the more aggressively the tunnel reduces object transparency."; string groupName = "Volumetric Settings.Lighting"; >;
float3 selfIllumLight < int exposed = 1; string name = "Self Illum Light"; string desc = "Coloured Self Illumination Light"; string groupName = "Volumetric Settings.Lighting"; string control = "ColorPicker"; >;
bool g_enableVisTunnel < int exposed = 0; string name = "Enable Visibility Tunnel"; string groupName = "Visibility Tunnel"; >;
float overTerrainHeight < int exposed = 1; string name = "Over Terrain Height"; string desc = "The distance of the model from the terrain when attaching it."; string groupName = "Model Settings"; string control = "Slider"; float4 range = {0, 50, 0.01, 2}; >;
float4 alphaFadeAmountSoft < int exposed = 1; string xName = "Fade Min Alpha"; string yName = "Fade Max Distance"; string zName = "Fade Min Distance"; string wName = "Soft Factor"; string groupName = "Volumetric Settings.Other"; >;
float4 compensationValue < int exposed = 1; string xName = "Tonemap Compensation"; string xDesc = "Recommended to use in the range 0-1 (off/on)"; string xGroupName = "Volumetric Settings.Lighting"; >;
float4 opacity_UV_Distortion_Amount < int exposed = 1; string xyName = "Distortion Amount"; string zwName = "UV Scale"; string xyDesc = "Impact of Distortion Map on Opacity Map. 
The Distortion Map texture distorts the UV coordinates. And as a result, it shift
the pixels in accordance with the direction from the Distortion Map texture, and 
the distance specified in this parameter. Distance in UV coordinates. 2 values 
are used distortion on each axis. Vertical and horizontal."; string zwDesc = "Scaling of Distortion Map.
Changes the scale of the distortion map for a larger or finer texture pattern.
Uses 2 values for scaling on each axis. Vertical and horizontal.

if =1.0 then Scale like Diffuse map.

> 1.0 then texture shrinks;

if < 1.0 then texture stretched."; string xyGroupName = "Volumetric Settings.Opacity Map"; string zwGroupName = "Volumetric Settings.Distortion Map"; >;
float fogAdjustBlend < int exposed = 1; string name = "Fog Adjust Blend"; string groupName = "Fog Settings"; string control = "Slider"; string desc = "Effect of fog configured in Environment:

0 - fog influences the effect fully 
(recommended for non-emissive effects - smokes, mists, etc);

1 - fog settings are ignored by the effect 
(recommended for emissive effects such as flames)."; float4 range = {0, 1, 0.01, 2}; >;
bool g_enableEnvMultiplier < int exposed = 1; string name = "Enable Environment Luminance Multipliers"; string groupName = "Environment override"; string desc = "Controls whether VFX models multiplier parameter from Environment settings is applied"; >;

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
selection int g_vtColorPassFilter = 9 : [1, 6, 7, 8, 9];
selection bool gradientMapEnable < int exposed = 1; string name = "Use Gradient Map"; string desc = "Enable the use of gradient mapping. 
For gradient mapping, the alpha channel of the Diffuse Map is used. 
If Gradient map is used, RGB - Diffuse Map channels are not used."; string groupName = "Volumetric Settings.Gradient Map"; > = false : [true, false];
selection bool enableLighting < int exposed = 1; string name = "Enable Lighting"; string desc = "Enable lighting for smoke, sand, etc."; string groupName = "Volumetric Settings.Lighting"; > = false : [true, false];
selection bool g_useTime < int exposed = 1; string name = "Use Time"; string desc = "On/Off scrolling animation in the shader for: 
Opacity Map, Diffuse Map, Distortion Map, Animation Map.
If Use Time is enabled, the texture is animated in the shader. 
If not, then this parameter sets the texture offset, and it can be animated in the sequence."; string groupName = "Volumetric Settings.Other"; > = true : [true, false];
selection bool attachToTerrain < int exposed = 1; string name = "Attach Model to Terrain"; string desc = "Before using this functionality, please make sure that that your model's coordinates
lie in the positive half-space after export. In addition, it is expected that the
minimum height of the top of the model will be belong to the plane y = 0, 
and the maximum height vertex of the model belongs to the plane y = h, 
where h is the height of the model."; string groupName = "Model Settings"; > = false : [true, false];
selection bool alphaFreshnelEnable < int exposed = 1; string name = "Use Alpha Freshnel Map"; string desc = "Enable Alpha Freshnel.
Changes the transparency and color of a polygon, depending on the angle between
the polygon normal and the camera direction. Needed to hide the polygon if we 
see it from the end. And also other effects. The polygon's transparency and
color change according to the gradient map and the angle between the
normal and the camera."; string groupName = "Volumetric Settings.Alpha Freshnel"; > = false : [true, false];
selection bool opacityMapEnable < int exposed = 1; string name = "Use Opacity Map"; string desc = "Enables use of opacity map"; string groupName = "Volumetric Settings. Opacity Map"; > = false : [true, false];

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
Texture2D diffuseMap < int exposed = 1; string name = "Diffuse Map"; string desc = "This is the visible texture. 
If a Gradient map is not used, the RGB is taken from this texture.
If Gradient map is used, then it is applied to the alpha channel of the Diffuse Map.
RGB - Diffuse Map channels are not used.
The alpha channel is always used."; string groupName = "Volumetric Settings.Diffuse Map"; >;
Texture2D gradientMap < int exposed = 1; string name = "Gradient Map"; string desc = "Gradient texture. 
For gradient mapping, the alpha channel of Diffuse Map is used.
Rectangular texture ~ 128 x 4.
Save in HDR format from Photoshop in floats (32 32 32 32f ARGB 128 bbp floating point).
The leftmost position on the texture is black pixels.
The far right position is white pixels."; string groupName = "Volumetric Settings.Gradient Map"; >;
Texture2D distortionMap < int exposed = 1; string name = "Distortion Map"; string desc = "Distortion texture. 
Uses RG channels to direct distortion along each axis. Vertical and horizontal. 
The Distortion Map texture distorts the UV coordinates, and shifts the pixels 
according to the direction from the Distortion Map texture. 
Midpoint gray (128,128,128) - no distortion. 
Deviations from this parameter up or down distort the UV."; string groupName = "Volumetric Settings.Distortion Map"; >;
Texture2D phaseMap < int exposed = 1; string name = "Animation Map"; string desc = "When scrolling enabled by Use Time checkbox Distortion Map is scrolled in a very continuous, smooth way.
Animation Map is the approach that the one may use in order to bring discontinuity or even discreteness
in this process. Values from Animation Map will be used as modifiers added to the texture coordinates
calculated for Distortion Map sampling.

Only G-channel is used.
Better to use DXT1 (BC1) compression."; >;
Texture2D opacityMap < int exposed = 1; string name = "Opacity Map"; string desc = "It's like a second alpha channel. 
Only the G channel is used. 
It's best to use DXT1."; string groupName = "Volumetric Settings.Opacity Map"; >;
Texture2D rampFreshnelMap < int exposed = 1; string name = "Freshnel Map"; string desc = "Gradient used as a Freshnel ramp texture. Controls how model edges fall off into the background color.
Resulting effect depends on the viewing angle. Leftmost side of the texture controls the effect for
viewing angle equal to 90 degrees. Rightmost side of the texture controls the effect for viewing angle
equal to 0 degrees.

Texture is rectangular: ~128 x 4 px.
Should be saved in HDR format [saving parameteres for Photoshop: 
(32f 32f 32f 32f RGBA 128 bbp floating point)]."; string groupName = "Volumetric Settings.Alpha Freshnel"; >;

SamplerState SS_FILTER_AUTO_ADDRESS_AUTO_shared {
        AddressU = ((texAddressMode == 1) ? WRAP : ((texAddressMode == 2) ? MIRROR : CLAMP));
        AddressV = ((texAddressMode == 1) ? WRAP : ((texAddressMode == 2) ? MIRROR : CLAMP));
        AddressW = ((texAddressMode == 1) ? WRAP : ((texAddressMode == 2) ? MIRROR : CLAMP));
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

VS_OUTPUT fxo_entry0(VS_INPUT input, uniform bool fxo_selection0, uniform bool fxo_selection1, uniform bool fxo_selection2)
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
    float4 o6 = 0;
    uint4 r0 = 0u;
    uint4 r1 = 0u;
    uint4 r2 = 0u;
    uint4 r3 = 0u;
    uint4 r4 = 0u;

    v0.xyzw = input.position0;
    v1.x = asfloat(input.normal0);
    v2.xyzw = input.color0;
    v3.xy = input.texcoord0;
    if (fxo_selection0 == true) {

        precise float4 fxo_shader_fxo_precise_0 = v0.yyyy * float4(g_world[1][0], g_world[1][1], g_world[1][2], g_world[1][3]).xzxx;
        r0.xy = asuint((fxo_shader_fxo_precise_0)).xy;
        precise float4 fxo_shader_fxo_precise_160 = mad(v0.xxxx, float4(g_world[0][0], g_world[0][1], g_world[0][2], g_world[0][3]).xzxx, asfloat(r0.xyxx));
        r0.xy = asuint((fxo_shader_fxo_precise_160)).xy;
        precise float4 fxo_shader_fxo_precise_346 = mad(v0.zzzz, float4(g_world[2][0], g_world[2][1], g_world[2][2], g_world[2][3]).xzxx, asfloat(r0.xyxx));
        r0.xy = asuint((fxo_shader_fxo_precise_346)).xy;
        precise float4 fxo_shader_fxo_precise_532 = asfloat(r0.xxyx) + float4(g_world[3][0], g_world[3][1], g_world[3][2], g_world[3][3]).xxzx;
        r0.xz = asuint((fxo_shader_fxo_precise_532)).xz;
    }
    else {

        precise float4 fxo_shader_fxo_precise_0 = v0.yyyy * float4(g_world[1][0], g_world[1][1], g_world[1][2], g_world[1][3]).xyzx;
        r0.xyz = asuint((fxo_shader_fxo_precise_0)).xyz;
        precise float4 fxo_shader_fxo_precise_162 = mad(v0.xxxx, float4(g_world[0][0], g_world[0][1], g_world[0][2], g_world[0][3]).xyzx, asfloat(r0.xyzx));
        r0.xyz = asuint((fxo_shader_fxo_precise_162)).xyz;
        precise float4 fxo_shader_fxo_precise_350 = mad(v0.zzzz, float4(g_world[2][0], g_world[2][1], g_world[2][2], g_world[2][3]).xyzx, asfloat(r0.xyzx));
        r0.xyz = asuint((fxo_shader_fxo_precise_350)).xyz;
        precise float4 fxo_shader_fxo_precise_538 = asfloat(r0.xyzx) + float4(g_world[3][0], g_world[3][1], g_world[3][2], g_world[3][3]).xyzx;
        r0.xyz = asuint((fxo_shader_fxo_precise_538)).xyz;
    }
    r1.y = (asuint(v1.xxxx) >> ((8u).xxxx & 31u)).y;
    r1.z = (asuint(v1.xxxx) >> ((16u).xxxx & 31u)).z;
    r1.xy = (r1.yzyy & uint4(255u, 255u, 0u, 0u)).xy;
    r1.yz = asuint((float4(r1.xxyx))).yz;
    r1.w = (asuint(v1.xxxx) & (255u).xxxx).w;
    r1.x = asuint((float4(r1.wwww))).x;
    if (fxo_selection1 == true) {
        if (fxo_selection0 == true) {
            precise float4 fxo_shader_fxo_precise_994 = mad(asfloat(r1.xyzx), float4(0.007874016f, 0.007874016f, 0.007874016f, 0.0f), float4(-1.0f, -1.0f, -1.0f, 0.0f));
            r1.xyz = asuint((fxo_shader_fxo_precise_994)).xyz;
            precise float4 fxo_shader_fxo_precise_1156 = asfloat(r1.yyyy) * float4(g_world[1][0], g_world[1][1], g_world[1][2], g_world[1][3]).yzxy;
            r2.xyz = asuint((fxo_shader_fxo_precise_1156)).xyz;
            precise float4 fxo_shader_fxo_precise_1333 = mad(asfloat(r1.xxxx), float4(g_world[0][0], g_world[0][1], g_world[0][2], g_world[0][3]).yzyx, asfloat(r2.xyxz));
            r1.xyw = asuint((fxo_shader_fxo_precise_1333)).xyw;
            precise float4 fxo_shader_fxo_precise_1532 = mad(asfloat(r1.zzzz), float4(g_world[2][0], g_world[2][1], g_world[2][2], g_world[2][3]).yzxy, asfloat(r1.xywx));
            r1.xyz = asuint((fxo_shader_fxo_precise_1532)).xyz;
        }
        else {
            precise float4 fxo_shader_fxo_precise_1002 = mad(asfloat(r1.xyzx), float4(0.007874016f, 0.007874016f, 0.007874016f, 0.0f), float4(-1.0f, -1.0f, -1.0f, 0.0f));
            r1.xyz = asuint((fxo_shader_fxo_precise_1002)).xyz;
            precise float4 fxo_shader_fxo_precise_1166 = asfloat(r1.yyyy) * float4(g_world[1][0], g_world[1][1], g_world[1][2], g_world[1][3]).yzxy;
            r2.xyz = asuint((fxo_shader_fxo_precise_1166)).xyz;
            precise float4 fxo_shader_fxo_precise_1343 = mad(asfloat(r1.xxxx), float4(g_world[0][0], g_world[0][1], g_world[0][2], g_world[0][3]).yzyx, asfloat(r2.xyxz));
            r1.xyw = asuint((fxo_shader_fxo_precise_1343)).xyw;
            precise float4 fxo_shader_fxo_precise_1542 = mad(asfloat(r1.zzzz), float4(g_world[2][0], g_world[2][1], g_world[2][2], g_world[2][3]).yzxy, asfloat(r1.xywx));
            r1.xyz = asuint((fxo_shader_fxo_precise_1542)).xyz;
        }
    }
    else {
        if (fxo_selection0 == true) {
            precise float4 fxo_shader_fxo_precise_994 = mad(asfloat(r1.xyzx), float4(0.007874016f, 0.007874016f, 0.007874016f, 0.0f), float4(-1.0f, -1.0f, -1.0f, 0.0f));
            r1.xyz = asuint((fxo_shader_fxo_precise_994)).xyz;
            precise float4 fxo_shader_fxo_precise_1156 = asfloat(r1.yyyy) * float4(g_world[1][0], g_world[1][1], g_world[1][2], g_world[1][3]).xyzx;
            r2.xyz = asuint((fxo_shader_fxo_precise_1156)).xyz;
            precise float4 fxo_shader_fxo_precise_1333 = mad(asfloat(r1.xxxx), float4(g_world[0][0], g_world[0][1], g_world[0][2], g_world[0][3]).xyxz, asfloat(r2.xyxz));
            r1.xyw = asuint((fxo_shader_fxo_precise_1333)).xyw;
            precise float4 fxo_shader_fxo_precise_1532 = mad(asfloat(r1.zzzz), float4(g_world[2][0], g_world[2][1], g_world[2][2], g_world[2][3]).xyzx, asfloat(r1.xywx));
            r1.xyz = asuint((fxo_shader_fxo_precise_1532)).xyz;
        }
        else {
            precise float4 fxo_shader_fxo_precise_1002 = mad(asfloat(r1.xyzx), float4(0.007874016f, 0.007874016f, 0.007874016f, 0.0f), float4(-1.0f, -1.0f, -1.0f, 0.0f));
            r1.xyz = asuint((fxo_shader_fxo_precise_1002)).xyz;
            precise float4 fxo_shader_fxo_precise_1166 = asfloat(r1.yyyy) * float4(g_world[1][0], g_world[1][1], g_world[1][2], g_world[1][3]).xyzx;
            r2.xyz = asuint((fxo_shader_fxo_precise_1166)).xyz;
            precise float4 fxo_shader_fxo_precise_1343 = mad(asfloat(r1.xxxx), float4(g_world[0][0], g_world[0][1], g_world[0][2], g_world[0][3]).xyxz, asfloat(r2.xyxz));
            r1.xyw = asuint((fxo_shader_fxo_precise_1343)).xyw;
            precise float4 fxo_shader_fxo_precise_1542 = mad(asfloat(r1.zzzz), float4(g_world[2][0], g_world[2][1], g_world[2][2], g_world[2][3]).xyzx, asfloat(r1.xywx));
            r1.xyz = asuint((fxo_shader_fxo_precise_1542)).xyz;
        }
    }
    r1.w = asuint((dot(asfloat(r1.xyzx).xyz, asfloat(r1.xyzx).xyz).xxxx)).w;
    if (fxo_selection2 == true) {
        if (fxo_selection1 == true) {
            if (fxo_selection0 == true) {
                r1.w = asuint((rsqrt(asfloat(r1.wwww)))).w;
                precise float4 fxo_shader_fxo_precise_1856 = asfloat(r1.wwww) * asfloat(r1.xxyz);
                r1.yzw = asuint((fxo_shader_fxo_precise_1856)).yzw;
                r2.xy = asuint((max(asfloat(r0.xzxx), float4(g_atlasDescHM.bound.x, g_atlasDescHM.bound.y, g_atlasDescHM.bound.z, g_atlasDescHM.bound.w).xyxx))).xy;
                r2.xy = asuint((min(asfloat(r2.xyxx), float4(g_atlasDescHM.bound.x, g_atlasDescHM.bound.y, g_atlasDescHM.bound.z, g_atlasDescHM.bound.w).zwzz))).xy;
                precise float4 fxo_shader_fxo_precise_2284 = asfloat(r2.xyxx) + (-float4(g_atlasDescHM.bound.x, g_atlasDescHM.bound.y, g_atlasDescHM.bound.z, g_atlasDescHM.bound.w).xyxx);
                r2.xy = asuint((fxo_shader_fxo_precise_2284)).xy;
                precise float4 fxo_shader_fxo_precise_2494 = asfloat(r2.xxxy) * float4(g_atlasDescHM.grid.x, g_atlasDescHM.grid.y, g_atlasDescHM.grid.z, g_atlasDescHM.grid.w).xxxy;
                r2.zw = asuint((fxo_shader_fxo_precise_2494)).zw;
                r2.zw = asuint((floor(asfloat(r2.zzzw)))).zw;
                precise float4 fxo_shader_fxo_precise_2747 = float4(1.0f, 1.0f, 1.0f, 1.0f) / float4(g_atlasDescHM.grid.x, g_atlasDescHM.grid.y, g_atlasDescHM.grid.z, g_atlasDescHM.grid.w).zwzz;
                r3.xy = asuint((fxo_shader_fxo_precise_2747)).xy;
                precise float4 fxo_shader_fxo_precise_2962 = asfloat(r3.xyxx) + float4(-1.0f, -1.0f, 0.0f, 0.0f);
                r3.xy = asuint((fxo_shader_fxo_precise_2962)).xy;
            }
            else {
                r1.w = asuint((rsqrt(asfloat(r1.wwww)))).w;
                precise float4 fxo_shader_fxo_precise_1866 = asfloat(r1.wwww) * asfloat(r1.xxyz);
                r1.yzw = asuint((fxo_shader_fxo_precise_1866)).yzw;
                precise float4 fxo_shader_fxo_precise_1988 = asfloat(r0.yyyy) * float4(g_viewProjMat[1][0], g_viewProjMat[1][1], g_viewProjMat[1][2], g_viewProjMat[1][3]).xyzw;
                r2.xyzw = asuint((fxo_shader_fxo_precise_1988)).xyzw;
                precise float4 fxo_shader_fxo_precise_2191 = mad(asfloat(r0.xxxx), float4(g_viewProjMat[0][0], g_viewProjMat[0][1], g_viewProjMat[0][2], g_viewProjMat[0][3]).xyzw, asfloat(r2.xyzw));
                r2.xyzw = asuint((fxo_shader_fxo_precise_2191)).xyzw;
                precise float4 fxo_shader_fxo_precise_2416 = mad(asfloat(r0.zzzz), float4(g_viewProjMat[2][0], g_viewProjMat[2][1], g_viewProjMat[2][2], g_viewProjMat[2][3]).xyzw, asfloat(r2.xyzw));
                r2.xyzw = asuint((fxo_shader_fxo_precise_2416)).xyzw;
                precise float4 fxo_shader_fxo_precise_2641 = asfloat(r2.xyzw) + float4(g_viewProjMat[3][0], g_viewProjMat[3][1], g_viewProjMat[3][2], g_viewProjMat[3][3]).xyzw;
                r2.xyzw = asuint((fxo_shader_fxo_precise_2641)).xyzw;
                precise float4 fxo_shader_fxo_precise_2844 = asfloat(r2.wwww) * asfloat(r2.zzzz);
                r2.z = asuint((fxo_shader_fxo_precise_2844)).z;
                precise float4 fxo_shader_fxo_precise_2962 = asfloat(r2.wwww) + float4(diffuseUVSpeedAlphaOffset.x, diffuseUVSpeedAlphaOffset.y, diffuseUVSpeedAlphaOffset.z, diffuseUVSpeedAlphaOffset.w).wwww;
                r0.w = asuint((fxo_shader_fxo_precise_2962)).w;
                precise float4 fxo_shader_fxo_precise_3191 = asfloat(r2.zzzz) / asfloat(r0.wwww);
                o0.z = (fxo_shader_fxo_precise_3191).z;
                precise float4 fxo_shader_fxo_precise_3301 = (-asfloat(r0.xyzx)) + float4(g_cameraPos.x, g_cameraPos.y, g_cameraPos.z, g_cameraPos.w).xyzx;
                r3.xyz = asuint((fxo_shader_fxo_precise_3301)).xyz;
            }
        }
        else {
            if (fxo_selection0 == true) {
                r1.w = asuint((rsqrt(asfloat(r1.wwww)))).w;
                precise float4 fxo_shader_fxo_precise_1856 = asfloat(r1.wwww) * asfloat(r1.xyzx);
                r1.xyz = asuint((fxo_shader_fxo_precise_1856)).xyz;
                r2.xy = asuint((max(asfloat(r0.xzxx), float4(g_atlasDescHM.bound.x, g_atlasDescHM.bound.y, g_atlasDescHM.bound.z, g_atlasDescHM.bound.w).xyxx))).xy;
                r2.xy = asuint((min(asfloat(r2.xyxx), float4(g_atlasDescHM.bound.x, g_atlasDescHM.bound.y, g_atlasDescHM.bound.z, g_atlasDescHM.bound.w).zwzz))).xy;
                precise float4 fxo_shader_fxo_precise_2284 = asfloat(r2.xyxx) + (-float4(g_atlasDescHM.bound.x, g_atlasDescHM.bound.y, g_atlasDescHM.bound.z, g_atlasDescHM.bound.w).xyxx);
                r2.xy = asuint((fxo_shader_fxo_precise_2284)).xy;
                precise float4 fxo_shader_fxo_precise_2494 = asfloat(r2.xxxy) * float4(g_atlasDescHM.grid.x, g_atlasDescHM.grid.y, g_atlasDescHM.grid.z, g_atlasDescHM.grid.w).xxxy;
                r2.zw = asuint((fxo_shader_fxo_precise_2494)).zw;
                r2.zw = asuint((floor(asfloat(r2.zzzw)))).zw;
                precise float4 fxo_shader_fxo_precise_2747 = float4(1.0f, 1.0f, 1.0f, 1.0f) / float4(g_atlasDescHM.grid.x, g_atlasDescHM.grid.y, g_atlasDescHM.grid.z, g_atlasDescHM.grid.w).zwzz;
                r3.xy = asuint((fxo_shader_fxo_precise_2747)).xy;
                precise float4 fxo_shader_fxo_precise_2962 = asfloat(r3.xyxx) + float4(-1.0f, -1.0f, 0.0f, 0.0f);
                r3.xy = asuint((fxo_shader_fxo_precise_2962)).xy;
            }
            else {
                r1.w = asuint((rsqrt(asfloat(r1.wwww)))).w;
                precise float4 fxo_shader_fxo_precise_1866 = asfloat(r1.wwww) * asfloat(r1.xyzx);
                r1.xyz = asuint((fxo_shader_fxo_precise_1866)).xyz;
                precise float4 fxo_shader_fxo_precise_1988 = asfloat(r0.yyyy) * float4(g_viewProjMat[1][0], g_viewProjMat[1][1], g_viewProjMat[1][2], g_viewProjMat[1][3]).xyzw;
                r2.xyzw = asuint((fxo_shader_fxo_precise_1988)).xyzw;
                precise float4 fxo_shader_fxo_precise_2191 = mad(asfloat(r0.xxxx), float4(g_viewProjMat[0][0], g_viewProjMat[0][1], g_viewProjMat[0][2], g_viewProjMat[0][3]).xyzw, asfloat(r2.xyzw));
                r2.xyzw = asuint((fxo_shader_fxo_precise_2191)).xyzw;
                precise float4 fxo_shader_fxo_precise_2416 = mad(asfloat(r0.zzzz), float4(g_viewProjMat[2][0], g_viewProjMat[2][1], g_viewProjMat[2][2], g_viewProjMat[2][3]).xyzw, asfloat(r2.xyzw));
                r2.xyzw = asuint((fxo_shader_fxo_precise_2416)).xyzw;
                precise float4 fxo_shader_fxo_precise_2641 = asfloat(r2.xyzw) + float4(g_viewProjMat[3][0], g_viewProjMat[3][1], g_viewProjMat[3][2], g_viewProjMat[3][3]).xyzw;
                r2.xyzw = asuint((fxo_shader_fxo_precise_2641)).xyzw;
                precise float4 fxo_shader_fxo_precise_2844 = asfloat(r2.wwww) * asfloat(r2.zzzz);
                r1.w = asuint((fxo_shader_fxo_precise_2844)).w;
                precise float4 fxo_shader_fxo_precise_2962 = asfloat(r2.wwww) + float4(diffuseUVSpeedAlphaOffset.x, diffuseUVSpeedAlphaOffset.y, diffuseUVSpeedAlphaOffset.z, diffuseUVSpeedAlphaOffset.w).wwww;
                r0.w = asuint((fxo_shader_fxo_precise_2962)).w;
                precise float4 fxo_shader_fxo_precise_3191 = asfloat(r1.wwww) / asfloat(r0.wwww);
                o0.z = (fxo_shader_fxo_precise_3191).z;
                precise float4 fxo_shader_fxo_precise_3301 = (-asfloat(r0.xyzx)) + float4(g_cameraPos.x, g_cameraPos.y, g_cameraPos.z, g_cameraPos.w).xyzx;
                r3.xyz = asuint((fxo_shader_fxo_precise_3301)).xyz;
                r1.w = asuint((dot(asfloat(r3.xyzx).xyz, asfloat(r3.xyzx).xyz).xxxx)).w;
            }
        }
    }
    else {
        if (fxo_selection1 == true) {
            if (fxo_selection0 == true) {
                r1.w = asuint((rsqrt(asfloat(r1.wwww)))).w;
                precise float4 fxo_shader_fxo_precise_1856 = asfloat(r1.wwww) * asfloat(r1.xxyz);
                r1.yzw = asuint((fxo_shader_fxo_precise_1856)).yzw;
                r2.xy = asuint((max(asfloat(r0.xzxx), float4(g_atlasDescHM.bound.x, g_atlasDescHM.bound.y, g_atlasDescHM.bound.z, g_atlasDescHM.bound.w).xyxx))).xy;
                r2.xy = asuint((min(asfloat(r2.xyxx), float4(g_atlasDescHM.bound.x, g_atlasDescHM.bound.y, g_atlasDescHM.bound.z, g_atlasDescHM.bound.w).zwzz))).xy;
                precise float4 fxo_shader_fxo_precise_2284 = asfloat(r2.xyxx) + (-float4(g_atlasDescHM.bound.x, g_atlasDescHM.bound.y, g_atlasDescHM.bound.z, g_atlasDescHM.bound.w).xyxx);
                r2.xy = asuint((fxo_shader_fxo_precise_2284)).xy;
                precise float4 fxo_shader_fxo_precise_2494 = asfloat(r2.xxxy) * float4(g_atlasDescHM.grid.x, g_atlasDescHM.grid.y, g_atlasDescHM.grid.z, g_atlasDescHM.grid.w).xxxy;
                r2.zw = asuint((fxo_shader_fxo_precise_2494)).zw;
                r2.zw = asuint((floor(asfloat(r2.zzzw)))).zw;
                precise float4 fxo_shader_fxo_precise_2747 = float4(1.0f, 1.0f, 1.0f, 1.0f) / float4(g_atlasDescHM.grid.x, g_atlasDescHM.grid.y, g_atlasDescHM.grid.z, g_atlasDescHM.grid.w).zwzz;
                r3.xy = asuint((fxo_shader_fxo_precise_2747)).xy;
                precise float4 fxo_shader_fxo_precise_2962 = asfloat(r3.xyxx) + float4(-1.0f, -1.0f, 0.0f, 0.0f);
                r3.xy = asuint((fxo_shader_fxo_precise_2962)).xy;
            }
            else {
                r1.w = asuint((rsqrt(asfloat(r1.wwww)))).w;
                precise float4 fxo_shader_fxo_precise_1866 = asfloat(r1.wwww) * asfloat(r1.xxyz);
                r1.yzw = asuint((fxo_shader_fxo_precise_1866)).yzw;
                precise float4 fxo_shader_fxo_precise_1988 = asfloat(r0.yyyy) * float4(g_viewProjMat[1][0], g_viewProjMat[1][1], g_viewProjMat[1][2], g_viewProjMat[1][3]).xyzw;
                r2.xyzw = asuint((fxo_shader_fxo_precise_1988)).xyzw;
                precise float4 fxo_shader_fxo_precise_2191 = mad(asfloat(r0.xxxx), float4(g_viewProjMat[0][0], g_viewProjMat[0][1], g_viewProjMat[0][2], g_viewProjMat[0][3]).xyzw, asfloat(r2.xyzw));
                r2.xyzw = asuint((fxo_shader_fxo_precise_2191)).xyzw;
                precise float4 fxo_shader_fxo_precise_2416 = mad(asfloat(r0.zzzz), float4(g_viewProjMat[2][0], g_viewProjMat[2][1], g_viewProjMat[2][2], g_viewProjMat[2][3]).xyzw, asfloat(r2.xyzw));
                r2.xyzw = asuint((fxo_shader_fxo_precise_2416)).xyzw;
                precise float4 fxo_shader_fxo_precise_2641 = asfloat(r2.xyzw) + float4(g_viewProjMat[3][0], g_viewProjMat[3][1], g_viewProjMat[3][2], g_viewProjMat[3][3]).xyzw;
                r2.xyzw = asuint((fxo_shader_fxo_precise_2641)).xyzw;
                precise float4 fxo_shader_fxo_precise_2844 = asfloat(r2.wwww) * asfloat(r2.zzzz);
                r2.z = asuint((fxo_shader_fxo_precise_2844)).z;
                precise float4 fxo_shader_fxo_precise_2962 = asfloat(r2.wwww) + float4(diffuseUVSpeedAlphaOffset.x, diffuseUVSpeedAlphaOffset.y, diffuseUVSpeedAlphaOffset.z, diffuseUVSpeedAlphaOffset.w).wwww;
                r0.w = asuint((fxo_shader_fxo_precise_2962)).w;
                precise float4 fxo_shader_fxo_precise_3191 = asfloat(r2.zzzz) / asfloat(r0.wwww);
                o0.z = (fxo_shader_fxo_precise_3191).z;
                precise float4 fxo_shader_fxo_precise_3301 = (-asfloat(r0.xyzx)) + float4(g_cameraPos.x, g_cameraPos.y, g_cameraPos.z, g_cameraPos.w).xyzx;
                r3.xyz = asuint((fxo_shader_fxo_precise_3301)).xyz;
            }
        }
        else {
            if (fxo_selection0 == true) {
                r1.w = asuint((rsqrt(asfloat(r1.wwww)))).w;
                precise float4 fxo_shader_fxo_precise_1856 = asfloat(r1.wwww) * asfloat(r1.xyzx);
                r1.xyz = asuint((fxo_shader_fxo_precise_1856)).xyz;
                r2.xy = asuint((max(asfloat(r0.xzxx), float4(g_atlasDescHM.bound.x, g_atlasDescHM.bound.y, g_atlasDescHM.bound.z, g_atlasDescHM.bound.w).xyxx))).xy;
                r2.xy = asuint((min(asfloat(r2.xyxx), float4(g_atlasDescHM.bound.x, g_atlasDescHM.bound.y, g_atlasDescHM.bound.z, g_atlasDescHM.bound.w).zwzz))).xy;
                precise float4 fxo_shader_fxo_precise_2284 = asfloat(r2.xyxx) + (-float4(g_atlasDescHM.bound.x, g_atlasDescHM.bound.y, g_atlasDescHM.bound.z, g_atlasDescHM.bound.w).xyxx);
                r2.xy = asuint((fxo_shader_fxo_precise_2284)).xy;
                precise float4 fxo_shader_fxo_precise_2494 = asfloat(r2.xxxy) * float4(g_atlasDescHM.grid.x, g_atlasDescHM.grid.y, g_atlasDescHM.grid.z, g_atlasDescHM.grid.w).xxxy;
                r2.zw = asuint((fxo_shader_fxo_precise_2494)).zw;
                r2.zw = asuint((floor(asfloat(r2.zzzw)))).zw;
                precise float4 fxo_shader_fxo_precise_2747 = float4(1.0f, 1.0f, 1.0f, 1.0f) / float4(g_atlasDescHM.grid.x, g_atlasDescHM.grid.y, g_atlasDescHM.grid.z, g_atlasDescHM.grid.w).zwzz;
                r3.xy = asuint((fxo_shader_fxo_precise_2747)).xy;
                precise float4 fxo_shader_fxo_precise_2962 = asfloat(r3.xyxx) + float4(-1.0f, -1.0f, 0.0f, 0.0f);
                r3.xy = asuint((fxo_shader_fxo_precise_2962)).xy;
            }
            else {
                r1.w = asuint((rsqrt(asfloat(r1.wwww)))).w;
                precise float4 fxo_shader_fxo_precise_1866 = asfloat(r1.wwww) * asfloat(r1.xyzx);
                r1.xyz = asuint((fxo_shader_fxo_precise_1866)).xyz;
                precise float4 fxo_shader_fxo_precise_1988 = asfloat(r0.yyyy) * float4(g_viewProjMat[1][0], g_viewProjMat[1][1], g_viewProjMat[1][2], g_viewProjMat[1][3]).xyzw;
                r2.xyzw = asuint((fxo_shader_fxo_precise_1988)).xyzw;
                precise float4 fxo_shader_fxo_precise_2191 = mad(asfloat(r0.xxxx), float4(g_viewProjMat[0][0], g_viewProjMat[0][1], g_viewProjMat[0][2], g_viewProjMat[0][3]).xyzw, asfloat(r2.xyzw));
                r2.xyzw = asuint((fxo_shader_fxo_precise_2191)).xyzw;
                precise float4 fxo_shader_fxo_precise_2416 = mad(asfloat(r0.zzzz), float4(g_viewProjMat[2][0], g_viewProjMat[2][1], g_viewProjMat[2][2], g_viewProjMat[2][3]).xyzw, asfloat(r2.xyzw));
                r2.xyzw = asuint((fxo_shader_fxo_precise_2416)).xyzw;
                precise float4 fxo_shader_fxo_precise_2641 = asfloat(r2.xyzw) + float4(g_viewProjMat[3][0], g_viewProjMat[3][1], g_viewProjMat[3][2], g_viewProjMat[3][3]).xyzw;
                r2.xyzw = asuint((fxo_shader_fxo_precise_2641)).xyzw;
                precise float4 fxo_shader_fxo_precise_2844 = asfloat(r2.wwww) * asfloat(r2.zzzz);
                r1.w = asuint((fxo_shader_fxo_precise_2844)).w;
                precise float4 fxo_shader_fxo_precise_2962 = asfloat(r2.wwww) + float4(diffuseUVSpeedAlphaOffset.x, diffuseUVSpeedAlphaOffset.y, diffuseUVSpeedAlphaOffset.z, diffuseUVSpeedAlphaOffset.w).wwww;
                r0.w = asuint((fxo_shader_fxo_precise_2962)).w;
                precise float4 fxo_shader_fxo_precise_3191 = asfloat(r1.wwww) / asfloat(r0.wwww);
                o0.z = (fxo_shader_fxo_precise_3191).z;
                precise float4 fxo_shader_fxo_precise_3301 = (-asfloat(r0.xyzx)) + float4(g_cameraPos.x, g_cameraPos.y, g_cameraPos.z, g_cameraPos.w).xyzx;
                r3.xyz = asuint((fxo_shader_fxo_precise_3301)).xyz;
            }
        }
    }
    if (fxo_selection2 == true) {
        if (fxo_selection1 == true) {
            if (fxo_selection0 == true) {
                r2.zw = asuint((max(asfloat(r2.zzzw), float4(0.0f, 0.0f, 0.0f, 0.0f)))).zw;
                r2.zw = asuint((min(asfloat(r3.xxxy), asfloat(r2.zzzw)))).zw;
                precise float4 fxo_shader_fxo_precise_3242 = mad(asfloat(r2.xyxx), float4(g_atlasDescHM.grid.x, g_atlasDescHM.grid.y, g_atlasDescHM.grid.z, g_atlasDescHM.grid.w).xyxx, (-asfloat(r2.zwzz)));
                r2.xy = asuint((fxo_shader_fxo_precise_3242)).xy;
                precise float4 fxo_shader_fxo_precise_3470 = asfloat(r2.zzzw) + float4(0.0f, 0.0f, 0.5f, 0.5f);
                r2.zw = asuint((fxo_shader_fxo_precise_3470)).zw;
                precise float4 fxo_shader_fxo_precise_3604 = asfloat(r2.zzzw) * float4(g_atlasDescHM.grid.x, g_atlasDescHM.grid.y, g_atlasDescHM.grid.z, g_atlasDescHM.grid.w).zzzw;
                r2.zw = asuint((fxo_shader_fxo_precise_3604)).zw;
                r3.xyzw = asuint((tex2Dlod(atlasIndirectHMSampler, float4(asfloat(r2.zwzz).xy, 0.0f, (0.0f).xxxx.x)).xyzw)).xyzw;
                precise float4 fxo_shader_fxo_precise_3925 = asfloat(r3.xxxx) * float4(g_atlasDescHM.grid.x, g_atlasDescHM.grid.y, g_atlasDescHM.grid.z, g_atlasDescHM.grid.w).zzzz;
                r2.z = asuint((fxo_shader_fxo_precise_3925)).z;
                r4.y = asuint((floor(asfloat(r2.zzzz)))).y;
                precise float4 fxo_shader_fxo_precise_4174 = asfloat(r4.yyyy) / float4(g_atlasDescHM.grid.x, g_atlasDescHM.grid.y, g_atlasDescHM.grid.z, g_atlasDescHM.grid.w).zzzz;
                r2.z = asuint((fxo_shader_fxo_precise_4174)).z;
                precise float4 fxo_shader_fxo_precise_4375 = (-asfloat(r2.zzzz)) + asfloat(r3.xxxx);
                r2.z = asuint((fxo_shader_fxo_precise_4375)).z;
                r4.x = asuint((floor(asfloat(r2.zzzz)))).x;
                precise float4 fxo_shader_fxo_precise_4544 = mad(asfloat(r4.xxxy), float4(g_atlasDescHM.tex.x, g_atlasDescHM.tex.y, g_atlasDescHM.tex.z, g_atlasDescHM.tex.w).zzzz, float4(g_atlasDescHM.tex.x, g_atlasDescHM.tex.y, g_atlasDescHM.tex.z, g_atlasDescHM.tex.w).wwww);
                r2.zw = asuint((fxo_shader_fxo_precise_4544)).zw;
                precise float4 fxo_shader_fxo_precise_4844 = asfloat(r2.zzzw) + float4(0.0f, 0.0f, 0.5f, 0.5f);
                r2.zw = asuint((fxo_shader_fxo_precise_4844)).zw;
                precise float4 fxo_shader_fxo_precise_4978 = asfloat(r2.zzzw) * float4(g_atlasDescHM.tex.x, g_atlasDescHM.tex.y, g_atlasDescHM.tex.z, g_atlasDescHM.tex.w).xxxy;
                r2.zw = asuint((fxo_shader_fxo_precise_4978)).zw;
                precise float4 fxo_shader_fxo_precise_5177 = asfloat(r4.xyxx) + float4(1.0f, 1.0f, 0.0f, 0.0f);
                r3.xy = asuint((fxo_shader_fxo_precise_5177)).xy;
                precise float4 fxo_shader_fxo_precise_5311 = mad(asfloat(r3.xyxx), float4(g_atlasDescHM.tex.x, g_atlasDescHM.tex.y, g_atlasDescHM.tex.z, g_atlasDescHM.tex.w).zzzz, (-float4(g_atlasDescHM.tex.x, g_atlasDescHM.tex.y, g_atlasDescHM.tex.z, g_atlasDescHM.tex.w).wwww));
                r3.xy = asuint((fxo_shader_fxo_precise_5311)).xy;
                precise float4 fxo_shader_fxo_precise_5614 = asfloat(r3.xyxx) + float4(-0.5f, -0.5f, 0.0f, 0.0f);
                r3.xy = asuint((fxo_shader_fxo_precise_5614)).xy;
                precise float4 fxo_shader_fxo_precise_5748 = mad(asfloat(r3.xyxx), float4(g_atlasDescHM.tex.x, g_atlasDescHM.tex.y, g_atlasDescHM.tex.z, g_atlasDescHM.tex.w).xyxx, (-asfloat(r2.zwzz)));
                r3.xy = asuint((fxo_shader_fxo_precise_5748)).xy;
                precise float4 fxo_shader_fxo_precise_5972 = mad(asfloat(r2.xyxx), asfloat(r3.xyxx), asfloat(r2.zwzz));
                r2.xy = asuint((fxo_shader_fxo_precise_5972)).xy;
                r2.xyzw = asuint((tex2Dlod(atlasTilesHMSampler, float4(asfloat(r2.xyxx).xy, 0.0f, (0.0f).xxxx.x)).xyzw)).xyzw;
                precise float4 fxo_shader_fxo_precise_6229 = asfloat(r2.xxxx) + float4(asfloat((g_enableVisTunnel) ? 0xffffffffu : 0u), overTerrainHeight, 0.0f, 0.0f).yyyy;
                r2.x = asuint((fxo_shader_fxo_precise_6229)).x;
                precise float4 fxo_shader_fxo_precise_6422 = asfloat(r2.xxxx) + v0.yyyy;
                r0.y = asuint((fxo_shader_fxo_precise_6422)).y;
                precise float4 fxo_shader_fxo_precise_6531 = asfloat(r0.yyyy) * float4(g_viewProjMat[1][0], g_viewProjMat[1][1], g_viewProjMat[1][2], g_viewProjMat[1][3]).xyzw;
                r2.xyzw = asuint((fxo_shader_fxo_precise_6531)).xyzw;
                precise float4 fxo_shader_fxo_precise_6734 = mad(asfloat(r0.xxxx), float4(g_viewProjMat[0][0], g_viewProjMat[0][1], g_viewProjMat[0][2], g_viewProjMat[0][3]).xyzw, asfloat(r2.xyzw));
                r2.xyzw = asuint((fxo_shader_fxo_precise_6734)).xyzw;
                precise float4 fxo_shader_fxo_precise_6959 = mad(asfloat(r0.zzzz), float4(g_viewProjMat[2][0], g_viewProjMat[2][1], g_viewProjMat[2][2], g_viewProjMat[2][3]).xyzw, asfloat(r2.xyzw));
                r2.xyzw = asuint((fxo_shader_fxo_precise_6959)).xyzw;
                precise float4 fxo_shader_fxo_precise_7184 = asfloat(r2.xyzw) + float4(g_viewProjMat[3][0], g_viewProjMat[3][1], g_viewProjMat[3][2], g_viewProjMat[3][3]).xyzw;
                r2.xyzw = asuint((fxo_shader_fxo_precise_7184)).xyzw;
                precise float4 fxo_shader_fxo_precise_7387 = asfloat(r2.wwww) * asfloat(r2.zzzz);
                r2.z = asuint((fxo_shader_fxo_precise_7387)).z;
                precise float4 fxo_shader_fxo_precise_7505 = asfloat(r2.wwww) + float4(diffuseUVSpeedAlphaOffset.x, diffuseUVSpeedAlphaOffset.y, diffuseUVSpeedAlphaOffset.z, diffuseUVSpeedAlphaOffset.w).wwww;
                r0.w = asuint((fxo_shader_fxo_precise_7505)).w;
                precise float4 fxo_shader_fxo_precise_7734 = asfloat(r2.zzzz) / asfloat(r0.wwww);
                o0.z = (fxo_shader_fxo_precise_7734).z;
                precise float4 fxo_shader_fxo_precise_7844 = (-asfloat(r0.xyzx)) + float4(g_cameraPos.x, g_cameraPos.y, g_cameraPos.z, g_cameraPos.w).xyzx;
                r3.xyz = asuint((fxo_shader_fxo_precise_7844)).xyz;
                r2.z = asuint((dot(asfloat(r3.xyzx).xyz, asfloat(r3.xyzx).xyz).xxxx)).z;
                r2.z = asuint((rsqrt(asfloat(r2.zzzz)))).z;
                precise float4 fxo_shader_fxo_precise_8149 = asfloat(r2.zzzz) * asfloat(r3.xyzx);
                r3.xyz = asuint((fxo_shader_fxo_precise_8149)).xyz;
                r2.z = asuint((dot(asfloat(r3.yzxy).xyz, asfloat(r1.yzwy).xyz).xxxx)).z;
                precise float4 fxo_shader_fxo_precise_8348 = (-abs(asfloat(r2.zzzz))) + (1.0f).xxxx;
                r2.z = asuint((fxo_shader_fxo_precise_8348)).z;
                precise float4 fxo_shader_fxo_precise_8469 = (-asfloat(r2.zzzz)) + (1.0f).xxxx;
                o6.x = (fxo_shader_fxo_precise_8469).x;
                precise float4 fxo_shader_fxo_precise_8577 = mad(float4(g_time.x, g_time.y, g_time.z, g_time.w).xxxx, float4(distortion_UV_Speed_Amount.x, distortion_UV_Speed_Amount.y, distortion_UV_Speed_Amount.z, distortion_UV_Speed_Amount.w).xyxx, v3.xyxx);
                r3.xy = asuint((fxo_shader_fxo_precise_8577)).xy;
                precise float4 fxo_shader_fxo_precise_8860 = asfloat(r3.xyxx) * float4(opacity_UV_Distortion_Amount.x, opacity_UV_Distortion_Amount.y, opacity_UV_Distortion_Amount.z, opacity_UV_Distortion_Amount.w).zwzz;
                o2.xy = (fxo_shader_fxo_precise_8860).xy;
                precise float4 fxo_shader_fxo_precise_9095 = mad(float4(g_time.x, g_time.y, g_time.z, g_time.w).xxxx, float4(phase_UV_Speed_Scale.x, phase_UV_Speed_Scale.y, phase_UV_Speed_Scale.z, phase_UV_Speed_Scale.w).xyxx, v3.xyxx);
                r3.xy = asuint((fxo_shader_fxo_precise_9095)).xy;
                precise float4 fxo_shader_fxo_precise_9354 = asfloat(r3.xxxy) * float4(phase_UV_Speed_Scale.x, phase_UV_Speed_Scale.y, phase_UV_Speed_Scale.z, phase_UV_Speed_Scale.w).zzzw;
                o1.zw = (fxo_shader_fxo_precise_9354).zw;
                precise float4 fxo_shader_fxo_precise_9557 = mad(float4(g_time.x, g_time.y, g_time.z, g_time.w).xxxx, float4(opacity_UV_Speed_Scale.x, opacity_UV_Speed_Scale.y, opacity_UV_Speed_Scale.z, opacity_UV_Speed_Scale.w).xyxx, v3.xyxx);
                r3.xy = asuint((fxo_shader_fxo_precise_9557)).xy;
                precise float4 fxo_shader_fxo_precise_9824 = asfloat(r3.xxxy) * float4(opacity_UV_Speed_Scale.x, opacity_UV_Speed_Scale.y, opacity_UV_Speed_Scale.z, opacity_UV_Speed_Scale.w).zzzw;
                o2.zw = (fxo_shader_fxo_precise_9824).zw;
                precise float4 fxo_shader_fxo_precise_10035 = mad(float4(g_time.x, g_time.y, g_time.z, g_time.w).xxxx, float4(diffuseUVSpeedAlphaOffset.x, diffuseUVSpeedAlphaOffset.y, diffuseUVSpeedAlphaOffset.z, diffuseUVSpeedAlphaOffset.w).xyxx, v3.xyxx);
                o1.xy = (fxo_shader_fxo_precise_10035).xy;
                precise float4 fxo_shader_fxo_precise_10308 = float4(g_HDRParams.x, g_HDRParams.y, g_HDRParams.z, g_HDRParams.w).yyyy * float4(g_sunLight.m_color.x, g_sunLight.m_color.y, g_sunLight.m_color.z, g_sunLight.m_color.w).xyzx;
                r3.xyz = asuint((fxo_shader_fxo_precise_10308)).xyz;
                r1.x = asuint(((1.0f).xxxx)).x;
                r4.x = asuint((dot(float4(g_sh9[0].x, g_sh9[0].y, g_sh9[0].z, g_sh9[0].w).xyzw.xyzw, asfloat(r1.xyzw).xyzw).xxxx)).x;
                r4.y = asuint((dot(float4(g_sh9[1].x, g_sh9[1].y, g_sh9[1].z, g_sh9[1].w).xyzw.xyzw, asfloat(r1.xyzw).xyzw).xxxx)).y;
                r4.z = asuint((dot(float4(g_sh9[2].x, g_sh9[2].y, g_sh9[2].z, g_sh9[2].w).xyzw.xyzw, asfloat(r1.xyzw).xyzw).xxxx)).z;
                r1.xyz = asuint((max(asfloat(r4.xyzx), float4(1e-04f, 1e-04f, 1e-04f, 0.0f)))).xyz;
                precise float4 fxo_shader_fxo_precise_11054 = asfloat(r1.xyzx) * float4(lightMultipliers.x, lightMultipliers.y, lightMultipliers.z, lightMultipliers.w).zzzz;
                r1.xyz = asuint((fxo_shader_fxo_precise_11054)).xyz;
                precise float4 fxo_shader_fxo_precise_11253 = mad(float4(lightMultipliers.x, lightMultipliers.y, lightMultipliers.z, lightMultipliers.w).yyyy, asfloat(r3.xyzx), asfloat(r1.xyzx));
                r1.xyz = asuint((fxo_shader_fxo_precise_11253)).xyz;
                precise float4 fxo_shader_fxo_precise_11474 = asfloat(r1.xyzx) + float4(g_visibilityTunnelCompensation, selfIllumLight.x, selfIllumLight.y, selfIllumLight.z).yzwy;
                r1.xyz = asuint((fxo_shader_fxo_precise_11474)).xyz;
                precise float4 fxo_shader_fxo_precise_11679 = asfloat(r1.xyzx) * v2.xyzx;
                r1.xyz = asuint((fxo_shader_fxo_precise_11679)).xyz;
                r1.w = asuint((v2.wwww)).w;
                precise float4 fxo_shader_fxo_precise_11826 = asfloat(r1.xyzw) * float4(TintlColor.x, TintlColor.y, TintlColor.z, TintlColor.w).xyzw;
                r1.xyzw = asuint((fxo_shader_fxo_precise_11826)).xyzw;
                precise float4 fxo_shader_fxo_precise_12003 = asfloat(r1.xyzx) * float4(lightMultipliers.x, lightMultipliers.y, lightMultipliers.z, lightMultipliers.w).xxxx;
                o3.xyz = (fxo_shader_fxo_precise_12003).xyz;
            }
            else {
                r2.z = asuint((dot(asfloat(r3.xyzx).xyz, asfloat(r3.xyzx).xyz).xxxx)).z;
                r2.z = asuint((rsqrt(asfloat(r2.zzzz)))).z;
                precise float4 fxo_shader_fxo_precise_3606 = asfloat(r2.zzzz) * asfloat(r3.xyzx);
                r3.xyz = asuint((fxo_shader_fxo_precise_3606)).xyz;
                r2.z = asuint((dot(asfloat(r3.yzxy).xyz, asfloat(r1.yzwy).xyz).xxxx)).z;
                precise float4 fxo_shader_fxo_precise_3805 = (-abs(asfloat(r2.zzzz))) + (1.0f).xxxx;
                r2.z = asuint((fxo_shader_fxo_precise_3805)).z;
                precise float4 fxo_shader_fxo_precise_3925 = (-asfloat(r2.zzzz)) + (1.0f).xxxx;
                o6.x = (fxo_shader_fxo_precise_3925).x;
                precise float4 fxo_shader_fxo_precise_4032 = mad(float4(g_time.x, g_time.y, g_time.z, g_time.w).xxxx, float4(distortion_UV_Speed_Amount.x, distortion_UV_Speed_Amount.y, distortion_UV_Speed_Amount.z, distortion_UV_Speed_Amount.w).xyxx, v3.xyxx);
                r3.xy = asuint((fxo_shader_fxo_precise_4032)).xy;
                precise float4 fxo_shader_fxo_precise_4315 = asfloat(r3.xyxx) * float4(opacity_UV_Distortion_Amount.x, opacity_UV_Distortion_Amount.y, opacity_UV_Distortion_Amount.z, opacity_UV_Distortion_Amount.w).zwzz;
                o2.xy = (fxo_shader_fxo_precise_4315).xy;
                precise float4 fxo_shader_fxo_precise_4550 = mad(float4(g_time.x, g_time.y, g_time.z, g_time.w).xxxx, float4(phase_UV_Speed_Scale.x, phase_UV_Speed_Scale.y, phase_UV_Speed_Scale.z, phase_UV_Speed_Scale.w).xyxx, v3.xyxx);
                r3.xy = asuint((fxo_shader_fxo_precise_4550)).xy;
                precise float4 fxo_shader_fxo_precise_4809 = asfloat(r3.xxxy) * float4(phase_UV_Speed_Scale.x, phase_UV_Speed_Scale.y, phase_UV_Speed_Scale.z, phase_UV_Speed_Scale.w).zzzw;
                o1.zw = (fxo_shader_fxo_precise_4809).zw;
                precise float4 fxo_shader_fxo_precise_5012 = mad(float4(g_time.x, g_time.y, g_time.z, g_time.w).xxxx, float4(opacity_UV_Speed_Scale.x, opacity_UV_Speed_Scale.y, opacity_UV_Speed_Scale.z, opacity_UV_Speed_Scale.w).xyxx, v3.xyxx);
                r3.xy = asuint((fxo_shader_fxo_precise_5012)).xy;
                precise float4 fxo_shader_fxo_precise_5279 = asfloat(r3.xxxy) * float4(opacity_UV_Speed_Scale.x, opacity_UV_Speed_Scale.y, opacity_UV_Speed_Scale.z, opacity_UV_Speed_Scale.w).zzzw;
                o2.zw = (fxo_shader_fxo_precise_5279).zw;
                precise float4 fxo_shader_fxo_precise_5490 = mad(float4(g_time.x, g_time.y, g_time.z, g_time.w).xxxx, float4(diffuseUVSpeedAlphaOffset.x, diffuseUVSpeedAlphaOffset.y, diffuseUVSpeedAlphaOffset.z, diffuseUVSpeedAlphaOffset.w).xyxx, v3.xyxx);
                o1.xy = (fxo_shader_fxo_precise_5490).xy;
                precise float4 fxo_shader_fxo_precise_5761 = float4(g_HDRParams.x, g_HDRParams.y, g_HDRParams.z, g_HDRParams.w).yyyy * float4(g_sunLight.m_color.x, g_sunLight.m_color.y, g_sunLight.m_color.z, g_sunLight.m_color.w).xyzx;
                r3.xyz = asuint((fxo_shader_fxo_precise_5761)).xyz;
                r1.x = asuint(((1.0f).xxxx)).x;
                r4.x = asuint((dot(float4(g_sh9[0].x, g_sh9[0].y, g_sh9[0].z, g_sh9[0].w).xyzw.xyzw, asfloat(r1.xyzw).xyzw).xxxx)).x;
                r4.y = asuint((dot(float4(g_sh9[1].x, g_sh9[1].y, g_sh9[1].z, g_sh9[1].w).xyzw.xyzw, asfloat(r1.xyzw).xyzw).xxxx)).y;
                r4.z = asuint((dot(float4(g_sh9[2].x, g_sh9[2].y, g_sh9[2].z, g_sh9[2].w).xyzw.xyzw, asfloat(r1.xyzw).xyzw).xxxx)).z;
                r1.xyz = asuint((max(asfloat(r4.xyzx), float4(1e-04f, 1e-04f, 1e-04f, 0.0f)))).xyz;
                precise float4 fxo_shader_fxo_precise_6505 = asfloat(r1.xyzx) * float4(lightMultipliers.x, lightMultipliers.y, lightMultipliers.z, lightMultipliers.w).zzzz;
                r1.xyz = asuint((fxo_shader_fxo_precise_6505)).xyz;
                precise float4 fxo_shader_fxo_precise_6702 = mad(float4(lightMultipliers.x, lightMultipliers.y, lightMultipliers.z, lightMultipliers.w).yyyy, asfloat(r3.xyzx), asfloat(r1.xyzx));
                r1.xyz = asuint((fxo_shader_fxo_precise_6702)).xyz;
                precise float4 fxo_shader_fxo_precise_6921 = asfloat(r1.xyzx) + float4(g_visibilityTunnelCompensation, selfIllumLight.x, selfIllumLight.y, selfIllumLight.z).yzwy;
                r1.xyz = asuint((fxo_shader_fxo_precise_6921)).xyz;
                precise float4 fxo_shader_fxo_precise_7124 = asfloat(r1.xyzx) * v2.xyzx;
                r1.xyz = asuint((fxo_shader_fxo_precise_7124)).xyz;
                r1.w = asuint((v2.wwww)).w;
                precise float4 fxo_shader_fxo_precise_7269 = asfloat(r1.xyzw) * float4(TintlColor.x, TintlColor.y, TintlColor.z, TintlColor.w).xyzw;
                r1.xyzw = asuint((fxo_shader_fxo_precise_7269)).xyzw;
                precise float4 fxo_shader_fxo_precise_7444 = asfloat(r1.xyzx) * float4(lightMultipliers.x, lightMultipliers.y, lightMultipliers.z, lightMultipliers.w).xxxx;
                o3.xyz = (fxo_shader_fxo_precise_7444).xyz;
            }
        }
        else {
            if (fxo_selection0 == true) {
                r2.zw = asuint((max(asfloat(r2.zzzw), float4(0.0f, 0.0f, 0.0f, 0.0f)))).zw;
                r2.zw = asuint((min(asfloat(r3.xxxy), asfloat(r2.zzzw)))).zw;
                precise float4 fxo_shader_fxo_precise_3242 = mad(asfloat(r2.xyxx), float4(g_atlasDescHM.grid.x, g_atlasDescHM.grid.y, g_atlasDescHM.grid.z, g_atlasDescHM.grid.w).xyxx, (-asfloat(r2.zwzz)));
                r2.xy = asuint((fxo_shader_fxo_precise_3242)).xy;
                precise float4 fxo_shader_fxo_precise_3470 = asfloat(r2.zzzw) + float4(0.0f, 0.0f, 0.5f, 0.5f);
                r2.zw = asuint((fxo_shader_fxo_precise_3470)).zw;
                precise float4 fxo_shader_fxo_precise_3604 = asfloat(r2.zzzw) * float4(g_atlasDescHM.grid.x, g_atlasDescHM.grid.y, g_atlasDescHM.grid.z, g_atlasDescHM.grid.w).zzzw;
                r2.zw = asuint((fxo_shader_fxo_precise_3604)).zw;
                r3.xyzw = asuint((tex2Dlod(atlasIndirectHMSampler, float4(asfloat(r2.zwzz).xy, 0.0f, (0.0f).xxxx.x)).xyzw)).xyzw;
                precise float4 fxo_shader_fxo_precise_3925 = asfloat(r3.xxxx) * float4(g_atlasDescHM.grid.x, g_atlasDescHM.grid.y, g_atlasDescHM.grid.z, g_atlasDescHM.grid.w).zzzz;
                r1.w = asuint((fxo_shader_fxo_precise_3925)).w;
                r4.y = asuint((floor(asfloat(r1.wwww)))).y;
                precise float4 fxo_shader_fxo_precise_4174 = asfloat(r4.yyyy) / float4(g_atlasDescHM.grid.x, g_atlasDescHM.grid.y, g_atlasDescHM.grid.z, g_atlasDescHM.grid.w).zzzz;
                r1.w = asuint((fxo_shader_fxo_precise_4174)).w;
                precise float4 fxo_shader_fxo_precise_4375 = (-asfloat(r1.wwww)) + asfloat(r3.xxxx);
                r1.w = asuint((fxo_shader_fxo_precise_4375)).w;
                r4.x = asuint((floor(asfloat(r1.wwww)))).x;
                precise float4 fxo_shader_fxo_precise_4544 = mad(asfloat(r4.xxxy), float4(g_atlasDescHM.tex.x, g_atlasDescHM.tex.y, g_atlasDescHM.tex.z, g_atlasDescHM.tex.w).zzzz, float4(g_atlasDescHM.tex.x, g_atlasDescHM.tex.y, g_atlasDescHM.tex.z, g_atlasDescHM.tex.w).wwww);
                r2.zw = asuint((fxo_shader_fxo_precise_4544)).zw;
                precise float4 fxo_shader_fxo_precise_4844 = asfloat(r2.zzzw) + float4(0.0f, 0.0f, 0.5f, 0.5f);
                r2.zw = asuint((fxo_shader_fxo_precise_4844)).zw;
                precise float4 fxo_shader_fxo_precise_4978 = asfloat(r2.zzzw) * float4(g_atlasDescHM.tex.x, g_atlasDescHM.tex.y, g_atlasDescHM.tex.z, g_atlasDescHM.tex.w).xxxy;
                r2.zw = asuint((fxo_shader_fxo_precise_4978)).zw;
                precise float4 fxo_shader_fxo_precise_5177 = asfloat(r4.xyxx) + float4(1.0f, 1.0f, 0.0f, 0.0f);
                r3.xy = asuint((fxo_shader_fxo_precise_5177)).xy;
                precise float4 fxo_shader_fxo_precise_5311 = mad(asfloat(r3.xyxx), float4(g_atlasDescHM.tex.x, g_atlasDescHM.tex.y, g_atlasDescHM.tex.z, g_atlasDescHM.tex.w).zzzz, (-float4(g_atlasDescHM.tex.x, g_atlasDescHM.tex.y, g_atlasDescHM.tex.z, g_atlasDescHM.tex.w).wwww));
                r3.xy = asuint((fxo_shader_fxo_precise_5311)).xy;
                precise float4 fxo_shader_fxo_precise_5614 = asfloat(r3.xyxx) + float4(-0.5f, -0.5f, 0.0f, 0.0f);
                r3.xy = asuint((fxo_shader_fxo_precise_5614)).xy;
                precise float4 fxo_shader_fxo_precise_5748 = mad(asfloat(r3.xyxx), float4(g_atlasDescHM.tex.x, g_atlasDescHM.tex.y, g_atlasDescHM.tex.z, g_atlasDescHM.tex.w).xyxx, (-asfloat(r2.zwzz)));
                r3.xy = asuint((fxo_shader_fxo_precise_5748)).xy;
                precise float4 fxo_shader_fxo_precise_5972 = mad(asfloat(r2.xyxx), asfloat(r3.xyxx), asfloat(r2.zwzz));
                r2.xy = asuint((fxo_shader_fxo_precise_5972)).xy;
                r2.xyzw = asuint((tex2Dlod(atlasTilesHMSampler, float4(asfloat(r2.xyxx).xy, 0.0f, (0.0f).xxxx.x)).xyzw)).xyzw;
                precise float4 fxo_shader_fxo_precise_6229 = asfloat(r2.xxxx) + float4(asfloat((g_enableVisTunnel) ? 0xffffffffu : 0u), overTerrainHeight, 0.0f, 0.0f).yyyy;
                r1.w = asuint((fxo_shader_fxo_precise_6229)).w;
                precise float4 fxo_shader_fxo_precise_6422 = asfloat(r1.wwww) + v0.yyyy;
                r0.y = asuint((fxo_shader_fxo_precise_6422)).y;
                precise float4 fxo_shader_fxo_precise_6531 = asfloat(r0.yyyy) * float4(g_viewProjMat[1][0], g_viewProjMat[1][1], g_viewProjMat[1][2], g_viewProjMat[1][3]).xyzw;
                r2.xyzw = asuint((fxo_shader_fxo_precise_6531)).xyzw;
                precise float4 fxo_shader_fxo_precise_6734 = mad(asfloat(r0.xxxx), float4(g_viewProjMat[0][0], g_viewProjMat[0][1], g_viewProjMat[0][2], g_viewProjMat[0][3]).xyzw, asfloat(r2.xyzw));
                r2.xyzw = asuint((fxo_shader_fxo_precise_6734)).xyzw;
                precise float4 fxo_shader_fxo_precise_6959 = mad(asfloat(r0.zzzz), float4(g_viewProjMat[2][0], g_viewProjMat[2][1], g_viewProjMat[2][2], g_viewProjMat[2][3]).xyzw, asfloat(r2.xyzw));
                r2.xyzw = asuint((fxo_shader_fxo_precise_6959)).xyzw;
                precise float4 fxo_shader_fxo_precise_7184 = asfloat(r2.xyzw) + float4(g_viewProjMat[3][0], g_viewProjMat[3][1], g_viewProjMat[3][2], g_viewProjMat[3][3]).xyzw;
                r2.xyzw = asuint((fxo_shader_fxo_precise_7184)).xyzw;
                precise float4 fxo_shader_fxo_precise_7387 = asfloat(r2.wwww) * asfloat(r2.zzzz);
                r1.w = asuint((fxo_shader_fxo_precise_7387)).w;
                precise float4 fxo_shader_fxo_precise_7505 = asfloat(r2.wwww) + float4(diffuseUVSpeedAlphaOffset.x, diffuseUVSpeedAlphaOffset.y, diffuseUVSpeedAlphaOffset.z, diffuseUVSpeedAlphaOffset.w).wwww;
                r0.w = asuint((fxo_shader_fxo_precise_7505)).w;
                precise float4 fxo_shader_fxo_precise_7734 = asfloat(r1.wwww) / asfloat(r0.wwww);
                o0.z = (fxo_shader_fxo_precise_7734).z;
                precise float4 fxo_shader_fxo_precise_7844 = (-asfloat(r0.xyzx)) + float4(g_cameraPos.x, g_cameraPos.y, g_cameraPos.z, g_cameraPos.w).xyzx;
                r3.xyz = asuint((fxo_shader_fxo_precise_7844)).xyz;
                r1.w = asuint((dot(asfloat(r3.xyzx).xyz, asfloat(r3.xyzx).xyz).xxxx)).w;
                r1.w = asuint((rsqrt(asfloat(r1.wwww)))).w;
                precise float4 fxo_shader_fxo_precise_8149 = asfloat(r1.wwww) * asfloat(r3.xyzx);
                r3.xyz = asuint((fxo_shader_fxo_precise_8149)).xyz;
                r1.x = asuint((dot(asfloat(r3.xyzx).xyz, asfloat(r1.xyzx).xyz).xxxx)).x;
                precise float4 fxo_shader_fxo_precise_8348 = (-abs(asfloat(r1.xxxx))) + (1.0f).xxxx;
                r1.x = asuint((fxo_shader_fxo_precise_8348)).x;
                precise float4 fxo_shader_fxo_precise_8469 = (-asfloat(r1.xxxx)) + (1.0f).xxxx;
                o6.x = (fxo_shader_fxo_precise_8469).x;
                precise float4 fxo_shader_fxo_precise_8577 = mad(float4(g_time.x, g_time.y, g_time.z, g_time.w).xxxx, float4(distortion_UV_Speed_Amount.x, distortion_UV_Speed_Amount.y, distortion_UV_Speed_Amount.z, distortion_UV_Speed_Amount.w).xyxx, v3.xyxx);
                r1.xy = asuint((fxo_shader_fxo_precise_8577)).xy;
                precise float4 fxo_shader_fxo_precise_8860 = asfloat(r1.xyxx) * float4(opacity_UV_Distortion_Amount.x, opacity_UV_Distortion_Amount.y, opacity_UV_Distortion_Amount.z, opacity_UV_Distortion_Amount.w).zwzz;
                o2.xy = (fxo_shader_fxo_precise_8860).xy;
                precise float4 fxo_shader_fxo_precise_9095 = mad(float4(g_time.x, g_time.y, g_time.z, g_time.w).xxxx, float4(phase_UV_Speed_Scale.x, phase_UV_Speed_Scale.y, phase_UV_Speed_Scale.z, phase_UV_Speed_Scale.w).xyxx, v3.xyxx);
                r1.xy = asuint((fxo_shader_fxo_precise_9095)).xy;
                precise float4 fxo_shader_fxo_precise_9354 = asfloat(r1.xxxy) * float4(phase_UV_Speed_Scale.x, phase_UV_Speed_Scale.y, phase_UV_Speed_Scale.z, phase_UV_Speed_Scale.w).zzzw;
                o1.zw = (fxo_shader_fxo_precise_9354).zw;
                precise float4 fxo_shader_fxo_precise_9557 = mad(float4(g_time.x, g_time.y, g_time.z, g_time.w).xxxx, float4(opacity_UV_Speed_Scale.x, opacity_UV_Speed_Scale.y, opacity_UV_Speed_Scale.z, opacity_UV_Speed_Scale.w).xyxx, v3.xyxx);
                r1.xy = asuint((fxo_shader_fxo_precise_9557)).xy;
                precise float4 fxo_shader_fxo_precise_9824 = asfloat(r1.xxxy) * float4(opacity_UV_Speed_Scale.x, opacity_UV_Speed_Scale.y, opacity_UV_Speed_Scale.z, opacity_UV_Speed_Scale.w).zzzw;
                o2.zw = (fxo_shader_fxo_precise_9824).zw;
                precise float4 fxo_shader_fxo_precise_10035 = mad(float4(g_time.x, g_time.y, g_time.z, g_time.w).xxxx, float4(diffuseUVSpeedAlphaOffset.x, diffuseUVSpeedAlphaOffset.y, diffuseUVSpeedAlphaOffset.z, diffuseUVSpeedAlphaOffset.w).xyxx, v3.xyxx);
                o1.xy = (fxo_shader_fxo_precise_10035).xy;
                precise float4 fxo_shader_fxo_precise_10308 = v2.xyzw * float4(TintlColor.x, TintlColor.y, TintlColor.z, TintlColor.w).xyzw;
                r1.xyzw = asuint((fxo_shader_fxo_precise_10308)).xyzw;
                precise float4 fxo_shader_fxo_precise_10476 = asfloat(r1.xyzx) * float4(lightMultipliers.x, lightMultipliers.y, lightMultipliers.z, lightMultipliers.w).xxxx;
                o3.xyz = (fxo_shader_fxo_precise_10476).xyz;
            }
            else {
                r1.w = asuint((rsqrt(asfloat(r1.wwww)))).w;
                precise float4 fxo_shader_fxo_precise_3606 = asfloat(r1.wwww) * asfloat(r3.xyzx);
                r3.xyz = asuint((fxo_shader_fxo_precise_3606)).xyz;
                r1.x = asuint((dot(asfloat(r3.xyzx).xyz, asfloat(r1.xyzx).xyz).xxxx)).x;
                precise float4 fxo_shader_fxo_precise_3805 = (-abs(asfloat(r1.xxxx))) + (1.0f).xxxx;
                r1.x = asuint((fxo_shader_fxo_precise_3805)).x;
                precise float4 fxo_shader_fxo_precise_3925 = (-asfloat(r1.xxxx)) + (1.0f).xxxx;
                o6.x = (fxo_shader_fxo_precise_3925).x;
                precise float4 fxo_shader_fxo_precise_4032 = mad(float4(g_time.x, g_time.y, g_time.z, g_time.w).xxxx, float4(distortion_UV_Speed_Amount.x, distortion_UV_Speed_Amount.y, distortion_UV_Speed_Amount.z, distortion_UV_Speed_Amount.w).xyxx, v3.xyxx);
                r1.xy = asuint((fxo_shader_fxo_precise_4032)).xy;
                precise float4 fxo_shader_fxo_precise_4315 = asfloat(r1.xyxx) * float4(opacity_UV_Distortion_Amount.x, opacity_UV_Distortion_Amount.y, opacity_UV_Distortion_Amount.z, opacity_UV_Distortion_Amount.w).zwzz;
                o2.xy = (fxo_shader_fxo_precise_4315).xy;
                precise float4 fxo_shader_fxo_precise_4550 = mad(float4(g_time.x, g_time.y, g_time.z, g_time.w).xxxx, float4(phase_UV_Speed_Scale.x, phase_UV_Speed_Scale.y, phase_UV_Speed_Scale.z, phase_UV_Speed_Scale.w).xyxx, v3.xyxx);
                r1.xy = asuint((fxo_shader_fxo_precise_4550)).xy;
                precise float4 fxo_shader_fxo_precise_4809 = asfloat(r1.xxxy) * float4(phase_UV_Speed_Scale.x, phase_UV_Speed_Scale.y, phase_UV_Speed_Scale.z, phase_UV_Speed_Scale.w).zzzw;
                o1.zw = (fxo_shader_fxo_precise_4809).zw;
                precise float4 fxo_shader_fxo_precise_5012 = mad(float4(g_time.x, g_time.y, g_time.z, g_time.w).xxxx, float4(opacity_UV_Speed_Scale.x, opacity_UV_Speed_Scale.y, opacity_UV_Speed_Scale.z, opacity_UV_Speed_Scale.w).xyxx, v3.xyxx);
                r1.xy = asuint((fxo_shader_fxo_precise_5012)).xy;
                precise float4 fxo_shader_fxo_precise_5279 = asfloat(r1.xxxy) * float4(opacity_UV_Speed_Scale.x, opacity_UV_Speed_Scale.y, opacity_UV_Speed_Scale.z, opacity_UV_Speed_Scale.w).zzzw;
                o2.zw = (fxo_shader_fxo_precise_5279).zw;
                precise float4 fxo_shader_fxo_precise_5490 = mad(float4(g_time.x, g_time.y, g_time.z, g_time.w).xxxx, float4(diffuseUVSpeedAlphaOffset.x, diffuseUVSpeedAlphaOffset.y, diffuseUVSpeedAlphaOffset.z, diffuseUVSpeedAlphaOffset.w).xyxx, v3.xyxx);
                o1.xy = (fxo_shader_fxo_precise_5490).xy;
                precise float4 fxo_shader_fxo_precise_5761 = v2.xyzw * float4(TintlColor.x, TintlColor.y, TintlColor.z, TintlColor.w).xyzw;
                r1.xyzw = asuint((fxo_shader_fxo_precise_5761)).xyzw;
                precise float4 fxo_shader_fxo_precise_5927 = asfloat(r1.xyzx) * float4(lightMultipliers.x, lightMultipliers.y, lightMultipliers.z, lightMultipliers.w).xxxx;
                o3.xyz = (fxo_shader_fxo_precise_5927).xyz;
            }
        }
    }
    else {
        if (fxo_selection1 == true) {
            if (fxo_selection0 == true) {
                r2.zw = asuint((max(asfloat(r2.zzzw), float4(0.0f, 0.0f, 0.0f, 0.0f)))).zw;
                r2.zw = asuint((min(asfloat(r3.xxxy), asfloat(r2.zzzw)))).zw;
                precise float4 fxo_shader_fxo_precise_3242 = mad(asfloat(r2.xyxx), float4(g_atlasDescHM.grid.x, g_atlasDescHM.grid.y, g_atlasDescHM.grid.z, g_atlasDescHM.grid.w).xyxx, (-asfloat(r2.zwzz)));
                r2.xy = asuint((fxo_shader_fxo_precise_3242)).xy;
                precise float4 fxo_shader_fxo_precise_3470 = asfloat(r2.zzzw) + float4(0.0f, 0.0f, 0.5f, 0.5f);
                r2.zw = asuint((fxo_shader_fxo_precise_3470)).zw;
                precise float4 fxo_shader_fxo_precise_3604 = asfloat(r2.zzzw) * float4(g_atlasDescHM.grid.x, g_atlasDescHM.grid.y, g_atlasDescHM.grid.z, g_atlasDescHM.grid.w).zzzw;
                r2.zw = asuint((fxo_shader_fxo_precise_3604)).zw;
                r3.xyzw = asuint((tex2Dlod(atlasIndirectHMSampler, float4(asfloat(r2.zwzz).xy, 0.0f, (0.0f).xxxx.x)).xyzw)).xyzw;
                precise float4 fxo_shader_fxo_precise_3925 = asfloat(r3.xxxx) * float4(g_atlasDescHM.grid.x, g_atlasDescHM.grid.y, g_atlasDescHM.grid.z, g_atlasDescHM.grid.w).zzzz;
                r2.z = asuint((fxo_shader_fxo_precise_3925)).z;
                r4.y = asuint((floor(asfloat(r2.zzzz)))).y;
                precise float4 fxo_shader_fxo_precise_4174 = asfloat(r4.yyyy) / float4(g_atlasDescHM.grid.x, g_atlasDescHM.grid.y, g_atlasDescHM.grid.z, g_atlasDescHM.grid.w).zzzz;
                r2.z = asuint((fxo_shader_fxo_precise_4174)).z;
                precise float4 fxo_shader_fxo_precise_4375 = (-asfloat(r2.zzzz)) + asfloat(r3.xxxx);
                r2.z = asuint((fxo_shader_fxo_precise_4375)).z;
                r4.x = asuint((floor(asfloat(r2.zzzz)))).x;
                precise float4 fxo_shader_fxo_precise_4544 = mad(asfloat(r4.xxxy), float4(g_atlasDescHM.tex.x, g_atlasDescHM.tex.y, g_atlasDescHM.tex.z, g_atlasDescHM.tex.w).zzzz, float4(g_atlasDescHM.tex.x, g_atlasDescHM.tex.y, g_atlasDescHM.tex.z, g_atlasDescHM.tex.w).wwww);
                r2.zw = asuint((fxo_shader_fxo_precise_4544)).zw;
                precise float4 fxo_shader_fxo_precise_4844 = asfloat(r2.zzzw) + float4(0.0f, 0.0f, 0.5f, 0.5f);
                r2.zw = asuint((fxo_shader_fxo_precise_4844)).zw;
                precise float4 fxo_shader_fxo_precise_4978 = asfloat(r2.zzzw) * float4(g_atlasDescHM.tex.x, g_atlasDescHM.tex.y, g_atlasDescHM.tex.z, g_atlasDescHM.tex.w).xxxy;
                r2.zw = asuint((fxo_shader_fxo_precise_4978)).zw;
                precise float4 fxo_shader_fxo_precise_5177 = asfloat(r4.xyxx) + float4(1.0f, 1.0f, 0.0f, 0.0f);
                r3.xy = asuint((fxo_shader_fxo_precise_5177)).xy;
                precise float4 fxo_shader_fxo_precise_5311 = mad(asfloat(r3.xyxx), float4(g_atlasDescHM.tex.x, g_atlasDescHM.tex.y, g_atlasDescHM.tex.z, g_atlasDescHM.tex.w).zzzz, (-float4(g_atlasDescHM.tex.x, g_atlasDescHM.tex.y, g_atlasDescHM.tex.z, g_atlasDescHM.tex.w).wwww));
                r3.xy = asuint((fxo_shader_fxo_precise_5311)).xy;
                precise float4 fxo_shader_fxo_precise_5614 = asfloat(r3.xyxx) + float4(-0.5f, -0.5f, 0.0f, 0.0f);
                r3.xy = asuint((fxo_shader_fxo_precise_5614)).xy;
                precise float4 fxo_shader_fxo_precise_5748 = mad(asfloat(r3.xyxx), float4(g_atlasDescHM.tex.x, g_atlasDescHM.tex.y, g_atlasDescHM.tex.z, g_atlasDescHM.tex.w).xyxx, (-asfloat(r2.zwzz)));
                r3.xy = asuint((fxo_shader_fxo_precise_5748)).xy;
                precise float4 fxo_shader_fxo_precise_5972 = mad(asfloat(r2.xyxx), asfloat(r3.xyxx), asfloat(r2.zwzz));
                r2.xy = asuint((fxo_shader_fxo_precise_5972)).xy;
                r2.xyzw = asuint((tex2Dlod(atlasTilesHMSampler, float4(asfloat(r2.xyxx).xy, 0.0f, (0.0f).xxxx.x)).xyzw)).xyzw;
                precise float4 fxo_shader_fxo_precise_6229 = asfloat(r2.xxxx) + float4(asfloat((g_enableVisTunnel) ? 0xffffffffu : 0u), overTerrainHeight, 0.0f, 0.0f).yyyy;
                r2.x = asuint((fxo_shader_fxo_precise_6229)).x;
                precise float4 fxo_shader_fxo_precise_6422 = asfloat(r2.xxxx) + v0.yyyy;
                r0.y = asuint((fxo_shader_fxo_precise_6422)).y;
                precise float4 fxo_shader_fxo_precise_6531 = asfloat(r0.yyyy) * float4(g_viewProjMat[1][0], g_viewProjMat[1][1], g_viewProjMat[1][2], g_viewProjMat[1][3]).xyzw;
                r2.xyzw = asuint((fxo_shader_fxo_precise_6531)).xyzw;
                precise float4 fxo_shader_fxo_precise_6734 = mad(asfloat(r0.xxxx), float4(g_viewProjMat[0][0], g_viewProjMat[0][1], g_viewProjMat[0][2], g_viewProjMat[0][3]).xyzw, asfloat(r2.xyzw));
                r2.xyzw = asuint((fxo_shader_fxo_precise_6734)).xyzw;
                precise float4 fxo_shader_fxo_precise_6959 = mad(asfloat(r0.zzzz), float4(g_viewProjMat[2][0], g_viewProjMat[2][1], g_viewProjMat[2][2], g_viewProjMat[2][3]).xyzw, asfloat(r2.xyzw));
                r2.xyzw = asuint((fxo_shader_fxo_precise_6959)).xyzw;
                precise float4 fxo_shader_fxo_precise_7184 = asfloat(r2.xyzw) + float4(g_viewProjMat[3][0], g_viewProjMat[3][1], g_viewProjMat[3][2], g_viewProjMat[3][3]).xyzw;
                r2.xyzw = asuint((fxo_shader_fxo_precise_7184)).xyzw;
                precise float4 fxo_shader_fxo_precise_7387 = asfloat(r2.wwww) * asfloat(r2.zzzz);
                r2.z = asuint((fxo_shader_fxo_precise_7387)).z;
                precise float4 fxo_shader_fxo_precise_7505 = asfloat(r2.wwww) + float4(diffuseUVSpeedAlphaOffset.x, diffuseUVSpeedAlphaOffset.y, diffuseUVSpeedAlphaOffset.z, diffuseUVSpeedAlphaOffset.w).wwww;
                r0.w = asuint((fxo_shader_fxo_precise_7505)).w;
                precise float4 fxo_shader_fxo_precise_7734 = asfloat(r2.zzzz) / asfloat(r0.wwww);
                o0.z = (fxo_shader_fxo_precise_7734).z;
                precise float4 fxo_shader_fxo_precise_7844 = (-asfloat(r0.xyzx)) + float4(g_cameraPos.x, g_cameraPos.y, g_cameraPos.z, g_cameraPos.w).xyzx;
                r3.xyz = asuint((fxo_shader_fxo_precise_7844)).xyz;
                r2.z = asuint((dot(asfloat(r3.xyzx).xyz, asfloat(r3.xyzx).xyz).xxxx)).z;
                r2.z = asuint((rsqrt(asfloat(r2.zzzz)))).z;
                precise float4 fxo_shader_fxo_precise_8149 = asfloat(r2.zzzz) * asfloat(r3.xyzx);
                r3.xyz = asuint((fxo_shader_fxo_precise_8149)).xyz;
                r2.z = asuint((dot(asfloat(r3.yzxy).xyz, asfloat(r1.yzwy).xyz).xxxx)).z;
                precise float4 fxo_shader_fxo_precise_8348 = (-abs(asfloat(r2.zzzz))) + (1.0f).xxxx;
                r2.z = asuint((fxo_shader_fxo_precise_8348)).z;
                precise float4 fxo_shader_fxo_precise_8469 = (-asfloat(r2.zzzz)) + (1.0f).xxxx;
                o6.x = (fxo_shader_fxo_precise_8469).x;
                precise float4 fxo_shader_fxo_precise_8577 = v3.xyxx + float4(distortion_UV_Speed_Amount.x, distortion_UV_Speed_Amount.y, distortion_UV_Speed_Amount.z, distortion_UV_Speed_Amount.w).xyxx;
                r3.xy = asuint((fxo_shader_fxo_precise_8577)).xy;
                precise float4 fxo_shader_fxo_precise_8803 = asfloat(r3.xyxx) * float4(opacity_UV_Distortion_Amount.x, opacity_UV_Distortion_Amount.y, opacity_UV_Distortion_Amount.z, opacity_UV_Distortion_Amount.w).zwzz;
                o2.xy = (fxo_shader_fxo_precise_8803).xy;
                precise float4 fxo_shader_fxo_precise_9038 = v3.xyxx + float4(phase_UV_Speed_Scale.x, phase_UV_Speed_Scale.y, phase_UV_Speed_Scale.z, phase_UV_Speed_Scale.w).xyxx;
                r3.xy = asuint((fxo_shader_fxo_precise_9038)).xy;
                precise float4 fxo_shader_fxo_precise_9240 = asfloat(r3.xxxy) * float4(phase_UV_Speed_Scale.x, phase_UV_Speed_Scale.y, phase_UV_Speed_Scale.z, phase_UV_Speed_Scale.w).zzzw;
                o1.zw = (fxo_shader_fxo_precise_9240).zw;
                precise float4 fxo_shader_fxo_precise_9443 = v3.xyxx + float4(opacity_UV_Speed_Scale.x, opacity_UV_Speed_Scale.y, opacity_UV_Speed_Scale.z, opacity_UV_Speed_Scale.w).xyxx;
                r3.xy = asuint((fxo_shader_fxo_precise_9443)).xy;
                precise float4 fxo_shader_fxo_precise_9653 = asfloat(r3.xxxy) * float4(opacity_UV_Speed_Scale.x, opacity_UV_Speed_Scale.y, opacity_UV_Speed_Scale.z, opacity_UV_Speed_Scale.w).zzzw;
                o2.zw = (fxo_shader_fxo_precise_9653).zw;
                precise float4 fxo_shader_fxo_precise_9864 = v3.xyxx + float4(diffuseUVSpeedAlphaOffset.x, diffuseUVSpeedAlphaOffset.y, diffuseUVSpeedAlphaOffset.z, diffuseUVSpeedAlphaOffset.w).xyxx;
                o1.xy = (fxo_shader_fxo_precise_9864).xy;
                precise float4 fxo_shader_fxo_precise_10078 = float4(g_HDRParams.x, g_HDRParams.y, g_HDRParams.z, g_HDRParams.w).yyyy * float4(g_sunLight.m_color.x, g_sunLight.m_color.y, g_sunLight.m_color.z, g_sunLight.m_color.w).xyzx;
                r3.xyz = asuint((fxo_shader_fxo_precise_10078)).xyz;
                r1.x = asuint(((1.0f).xxxx)).x;
                r4.x = asuint((dot(float4(g_sh9[0].x, g_sh9[0].y, g_sh9[0].z, g_sh9[0].w).xyzw.xyzw, asfloat(r1.xyzw).xyzw).xxxx)).x;
                r4.y = asuint((dot(float4(g_sh9[1].x, g_sh9[1].y, g_sh9[1].z, g_sh9[1].w).xyzw.xyzw, asfloat(r1.xyzw).xyzw).xxxx)).y;
                r4.z = asuint((dot(float4(g_sh9[2].x, g_sh9[2].y, g_sh9[2].z, g_sh9[2].w).xyzw.xyzw, asfloat(r1.xyzw).xyzw).xxxx)).z;
                r1.xyz = asuint((max(asfloat(r4.xyzx), float4(1e-04f, 1e-04f, 1e-04f, 0.0f)))).xyz;
                precise float4 fxo_shader_fxo_precise_10824 = asfloat(r1.xyzx) * float4(lightMultipliers.x, lightMultipliers.y, lightMultipliers.z, lightMultipliers.w).zzzz;
                r1.xyz = asuint((fxo_shader_fxo_precise_10824)).xyz;
                precise float4 fxo_shader_fxo_precise_11023 = mad(float4(lightMultipliers.x, lightMultipliers.y, lightMultipliers.z, lightMultipliers.w).yyyy, asfloat(r3.xyzx), asfloat(r1.xyzx));
                r1.xyz = asuint((fxo_shader_fxo_precise_11023)).xyz;
                precise float4 fxo_shader_fxo_precise_11244 = asfloat(r1.xyzx) + float4(g_visibilityTunnelCompensation, selfIllumLight.x, selfIllumLight.y, selfIllumLight.z).yzwy;
                r1.xyz = asuint((fxo_shader_fxo_precise_11244)).xyz;
                precise float4 fxo_shader_fxo_precise_11449 = asfloat(r1.xyzx) * v2.xyzx;
                r1.xyz = asuint((fxo_shader_fxo_precise_11449)).xyz;
                r1.w = asuint((v2.wwww)).w;
                precise float4 fxo_shader_fxo_precise_11596 = asfloat(r1.xyzw) * float4(TintlColor.x, TintlColor.y, TintlColor.z, TintlColor.w).xyzw;
                r1.xyzw = asuint((fxo_shader_fxo_precise_11596)).xyzw;
                precise float4 fxo_shader_fxo_precise_11773 = asfloat(r1.xyzx) * float4(lightMultipliers.x, lightMultipliers.y, lightMultipliers.z, lightMultipliers.w).xxxx;
                o3.xyz = (fxo_shader_fxo_precise_11773).xyz;
            }
            else {
                r2.z = asuint((dot(asfloat(r3.xyzx).xyz, asfloat(r3.xyzx).xyz).xxxx)).z;
                r2.z = asuint((rsqrt(asfloat(r2.zzzz)))).z;
                precise float4 fxo_shader_fxo_precise_3606 = asfloat(r2.zzzz) * asfloat(r3.xyzx);
                r3.xyz = asuint((fxo_shader_fxo_precise_3606)).xyz;
                r2.z = asuint((dot(asfloat(r3.yzxy).xyz, asfloat(r1.yzwy).xyz).xxxx)).z;
                precise float4 fxo_shader_fxo_precise_3805 = (-abs(asfloat(r2.zzzz))) + (1.0f).xxxx;
                r2.z = asuint((fxo_shader_fxo_precise_3805)).z;
                precise float4 fxo_shader_fxo_precise_3925 = (-asfloat(r2.zzzz)) + (1.0f).xxxx;
                o6.x = (fxo_shader_fxo_precise_3925).x;
                precise float4 fxo_shader_fxo_precise_4032 = v3.xyxx + float4(distortion_UV_Speed_Amount.x, distortion_UV_Speed_Amount.y, distortion_UV_Speed_Amount.z, distortion_UV_Speed_Amount.w).xyxx;
                r3.xy = asuint((fxo_shader_fxo_precise_4032)).xy;
                precise float4 fxo_shader_fxo_precise_4258 = asfloat(r3.xyxx) * float4(opacity_UV_Distortion_Amount.x, opacity_UV_Distortion_Amount.y, opacity_UV_Distortion_Amount.z, opacity_UV_Distortion_Amount.w).zwzz;
                o2.xy = (fxo_shader_fxo_precise_4258).xy;
                precise float4 fxo_shader_fxo_precise_4493 = v3.xyxx + float4(phase_UV_Speed_Scale.x, phase_UV_Speed_Scale.y, phase_UV_Speed_Scale.z, phase_UV_Speed_Scale.w).xyxx;
                r3.xy = asuint((fxo_shader_fxo_precise_4493)).xy;
                precise float4 fxo_shader_fxo_precise_4695 = asfloat(r3.xxxy) * float4(phase_UV_Speed_Scale.x, phase_UV_Speed_Scale.y, phase_UV_Speed_Scale.z, phase_UV_Speed_Scale.w).zzzw;
                o1.zw = (fxo_shader_fxo_precise_4695).zw;
                precise float4 fxo_shader_fxo_precise_4898 = v3.xyxx + float4(opacity_UV_Speed_Scale.x, opacity_UV_Speed_Scale.y, opacity_UV_Speed_Scale.z, opacity_UV_Speed_Scale.w).xyxx;
                r3.xy = asuint((fxo_shader_fxo_precise_4898)).xy;
                precise float4 fxo_shader_fxo_precise_5108 = asfloat(r3.xxxy) * float4(opacity_UV_Speed_Scale.x, opacity_UV_Speed_Scale.y, opacity_UV_Speed_Scale.z, opacity_UV_Speed_Scale.w).zzzw;
                o2.zw = (fxo_shader_fxo_precise_5108).zw;
                precise float4 fxo_shader_fxo_precise_5319 = v3.xyxx + float4(diffuseUVSpeedAlphaOffset.x, diffuseUVSpeedAlphaOffset.y, diffuseUVSpeedAlphaOffset.z, diffuseUVSpeedAlphaOffset.w).xyxx;
                o1.xy = (fxo_shader_fxo_precise_5319).xy;
                precise float4 fxo_shader_fxo_precise_5533 = float4(g_HDRParams.x, g_HDRParams.y, g_HDRParams.z, g_HDRParams.w).yyyy * float4(g_sunLight.m_color.x, g_sunLight.m_color.y, g_sunLight.m_color.z, g_sunLight.m_color.w).xyzx;
                r3.xyz = asuint((fxo_shader_fxo_precise_5533)).xyz;
                r1.x = asuint(((1.0f).xxxx)).x;
                r4.x = asuint((dot(float4(g_sh9[0].x, g_sh9[0].y, g_sh9[0].z, g_sh9[0].w).xyzw.xyzw, asfloat(r1.xyzw).xyzw).xxxx)).x;
                r4.y = asuint((dot(float4(g_sh9[1].x, g_sh9[1].y, g_sh9[1].z, g_sh9[1].w).xyzw.xyzw, asfloat(r1.xyzw).xyzw).xxxx)).y;
                r4.z = asuint((dot(float4(g_sh9[2].x, g_sh9[2].y, g_sh9[2].z, g_sh9[2].w).xyzw.xyzw, asfloat(r1.xyzw).xyzw).xxxx)).z;
                r1.xyz = asuint((max(asfloat(r4.xyzx), float4(1e-04f, 1e-04f, 1e-04f, 0.0f)))).xyz;
                precise float4 fxo_shader_fxo_precise_6277 = asfloat(r1.xyzx) * float4(lightMultipliers.x, lightMultipliers.y, lightMultipliers.z, lightMultipliers.w).zzzz;
                r1.xyz = asuint((fxo_shader_fxo_precise_6277)).xyz;
                precise float4 fxo_shader_fxo_precise_6474 = mad(float4(lightMultipliers.x, lightMultipliers.y, lightMultipliers.z, lightMultipliers.w).yyyy, asfloat(r3.xyzx), asfloat(r1.xyzx));
                r1.xyz = asuint((fxo_shader_fxo_precise_6474)).xyz;
                precise float4 fxo_shader_fxo_precise_6693 = asfloat(r1.xyzx) + float4(g_visibilityTunnelCompensation, selfIllumLight.x, selfIllumLight.y, selfIllumLight.z).yzwy;
                r1.xyz = asuint((fxo_shader_fxo_precise_6693)).xyz;
                precise float4 fxo_shader_fxo_precise_6896 = asfloat(r1.xyzx) * v2.xyzx;
                r1.xyz = asuint((fxo_shader_fxo_precise_6896)).xyz;
                r1.w = asuint((v2.wwww)).w;
                precise float4 fxo_shader_fxo_precise_7041 = asfloat(r1.xyzw) * float4(TintlColor.x, TintlColor.y, TintlColor.z, TintlColor.w).xyzw;
                r1.xyzw = asuint((fxo_shader_fxo_precise_7041)).xyzw;
                precise float4 fxo_shader_fxo_precise_7216 = asfloat(r1.xyzx) * float4(lightMultipliers.x, lightMultipliers.y, lightMultipliers.z, lightMultipliers.w).xxxx;
                o3.xyz = (fxo_shader_fxo_precise_7216).xyz;
            }
        }
        else {
            if (fxo_selection0 == true) {
                r2.zw = asuint((max(asfloat(r2.zzzw), float4(0.0f, 0.0f, 0.0f, 0.0f)))).zw;
                r2.zw = asuint((min(asfloat(r3.xxxy), asfloat(r2.zzzw)))).zw;
                precise float4 fxo_shader_fxo_precise_3242 = mad(asfloat(r2.xyxx), float4(g_atlasDescHM.grid.x, g_atlasDescHM.grid.y, g_atlasDescHM.grid.z, g_atlasDescHM.grid.w).xyxx, (-asfloat(r2.zwzz)));
                r2.xy = asuint((fxo_shader_fxo_precise_3242)).xy;
                precise float4 fxo_shader_fxo_precise_3470 = asfloat(r2.zzzw) + float4(0.0f, 0.0f, 0.5f, 0.5f);
                r2.zw = asuint((fxo_shader_fxo_precise_3470)).zw;
                precise float4 fxo_shader_fxo_precise_3604 = asfloat(r2.zzzw) * float4(g_atlasDescHM.grid.x, g_atlasDescHM.grid.y, g_atlasDescHM.grid.z, g_atlasDescHM.grid.w).zzzw;
                r2.zw = asuint((fxo_shader_fxo_precise_3604)).zw;
                r3.xyzw = asuint((tex2Dlod(atlasIndirectHMSampler, float4(asfloat(r2.zwzz).xy, 0.0f, (0.0f).xxxx.x)).xyzw)).xyzw;
                precise float4 fxo_shader_fxo_precise_3925 = asfloat(r3.xxxx) * float4(g_atlasDescHM.grid.x, g_atlasDescHM.grid.y, g_atlasDescHM.grid.z, g_atlasDescHM.grid.w).zzzz;
                r1.w = asuint((fxo_shader_fxo_precise_3925)).w;
                r4.y = asuint((floor(asfloat(r1.wwww)))).y;
                precise float4 fxo_shader_fxo_precise_4174 = asfloat(r4.yyyy) / float4(g_atlasDescHM.grid.x, g_atlasDescHM.grid.y, g_atlasDescHM.grid.z, g_atlasDescHM.grid.w).zzzz;
                r1.w = asuint((fxo_shader_fxo_precise_4174)).w;
                precise float4 fxo_shader_fxo_precise_4375 = (-asfloat(r1.wwww)) + asfloat(r3.xxxx);
                r1.w = asuint((fxo_shader_fxo_precise_4375)).w;
                r4.x = asuint((floor(asfloat(r1.wwww)))).x;
                precise float4 fxo_shader_fxo_precise_4544 = mad(asfloat(r4.xxxy), float4(g_atlasDescHM.tex.x, g_atlasDescHM.tex.y, g_atlasDescHM.tex.z, g_atlasDescHM.tex.w).zzzz, float4(g_atlasDescHM.tex.x, g_atlasDescHM.tex.y, g_atlasDescHM.tex.z, g_atlasDescHM.tex.w).wwww);
                r2.zw = asuint((fxo_shader_fxo_precise_4544)).zw;
                precise float4 fxo_shader_fxo_precise_4844 = asfloat(r2.zzzw) + float4(0.0f, 0.0f, 0.5f, 0.5f);
                r2.zw = asuint((fxo_shader_fxo_precise_4844)).zw;
                precise float4 fxo_shader_fxo_precise_4978 = asfloat(r2.zzzw) * float4(g_atlasDescHM.tex.x, g_atlasDescHM.tex.y, g_atlasDescHM.tex.z, g_atlasDescHM.tex.w).xxxy;
                r2.zw = asuint((fxo_shader_fxo_precise_4978)).zw;
                precise float4 fxo_shader_fxo_precise_5177 = asfloat(r4.xyxx) + float4(1.0f, 1.0f, 0.0f, 0.0f);
                r3.xy = asuint((fxo_shader_fxo_precise_5177)).xy;
                precise float4 fxo_shader_fxo_precise_5311 = mad(asfloat(r3.xyxx), float4(g_atlasDescHM.tex.x, g_atlasDescHM.tex.y, g_atlasDescHM.tex.z, g_atlasDescHM.tex.w).zzzz, (-float4(g_atlasDescHM.tex.x, g_atlasDescHM.tex.y, g_atlasDescHM.tex.z, g_atlasDescHM.tex.w).wwww));
                r3.xy = asuint((fxo_shader_fxo_precise_5311)).xy;
                precise float4 fxo_shader_fxo_precise_5614 = asfloat(r3.xyxx) + float4(-0.5f, -0.5f, 0.0f, 0.0f);
                r3.xy = asuint((fxo_shader_fxo_precise_5614)).xy;
                precise float4 fxo_shader_fxo_precise_5748 = mad(asfloat(r3.xyxx), float4(g_atlasDescHM.tex.x, g_atlasDescHM.tex.y, g_atlasDescHM.tex.z, g_atlasDescHM.tex.w).xyxx, (-asfloat(r2.zwzz)));
                r3.xy = asuint((fxo_shader_fxo_precise_5748)).xy;
                precise float4 fxo_shader_fxo_precise_5972 = mad(asfloat(r2.xyxx), asfloat(r3.xyxx), asfloat(r2.zwzz));
                r2.xy = asuint((fxo_shader_fxo_precise_5972)).xy;
                r2.xyzw = asuint((tex2Dlod(atlasTilesHMSampler, float4(asfloat(r2.xyxx).xy, 0.0f, (0.0f).xxxx.x)).xyzw)).xyzw;
                precise float4 fxo_shader_fxo_precise_6229 = asfloat(r2.xxxx) + float4(asfloat((g_enableVisTunnel) ? 0xffffffffu : 0u), overTerrainHeight, 0.0f, 0.0f).yyyy;
                r1.w = asuint((fxo_shader_fxo_precise_6229)).w;
                precise float4 fxo_shader_fxo_precise_6422 = asfloat(r1.wwww) + v0.yyyy;
                r0.y = asuint((fxo_shader_fxo_precise_6422)).y;
                precise float4 fxo_shader_fxo_precise_6531 = asfloat(r0.yyyy) * float4(g_viewProjMat[1][0], g_viewProjMat[1][1], g_viewProjMat[1][2], g_viewProjMat[1][3]).xyzw;
                r2.xyzw = asuint((fxo_shader_fxo_precise_6531)).xyzw;
                precise float4 fxo_shader_fxo_precise_6734 = mad(asfloat(r0.xxxx), float4(g_viewProjMat[0][0], g_viewProjMat[0][1], g_viewProjMat[0][2], g_viewProjMat[0][3]).xyzw, asfloat(r2.xyzw));
                r2.xyzw = asuint((fxo_shader_fxo_precise_6734)).xyzw;
                precise float4 fxo_shader_fxo_precise_6959 = mad(asfloat(r0.zzzz), float4(g_viewProjMat[2][0], g_viewProjMat[2][1], g_viewProjMat[2][2], g_viewProjMat[2][3]).xyzw, asfloat(r2.xyzw));
                r2.xyzw = asuint((fxo_shader_fxo_precise_6959)).xyzw;
                precise float4 fxo_shader_fxo_precise_7184 = asfloat(r2.xyzw) + float4(g_viewProjMat[3][0], g_viewProjMat[3][1], g_viewProjMat[3][2], g_viewProjMat[3][3]).xyzw;
                r2.xyzw = asuint((fxo_shader_fxo_precise_7184)).xyzw;
                precise float4 fxo_shader_fxo_precise_7387 = asfloat(r2.wwww) * asfloat(r2.zzzz);
                r1.w = asuint((fxo_shader_fxo_precise_7387)).w;
                precise float4 fxo_shader_fxo_precise_7505 = asfloat(r2.wwww) + float4(diffuseUVSpeedAlphaOffset.x, diffuseUVSpeedAlphaOffset.y, diffuseUVSpeedAlphaOffset.z, diffuseUVSpeedAlphaOffset.w).wwww;
                r0.w = asuint((fxo_shader_fxo_precise_7505)).w;
                precise float4 fxo_shader_fxo_precise_7734 = asfloat(r1.wwww) / asfloat(r0.wwww);
                o0.z = (fxo_shader_fxo_precise_7734).z;
                precise float4 fxo_shader_fxo_precise_7844 = (-asfloat(r0.xyzx)) + float4(g_cameraPos.x, g_cameraPos.y, g_cameraPos.z, g_cameraPos.w).xyzx;
                r3.xyz = asuint((fxo_shader_fxo_precise_7844)).xyz;
                r1.w = asuint((dot(asfloat(r3.xyzx).xyz, asfloat(r3.xyzx).xyz).xxxx)).w;
                r1.w = asuint((rsqrt(asfloat(r1.wwww)))).w;
                precise float4 fxo_shader_fxo_precise_8149 = asfloat(r1.wwww) * asfloat(r3.xyzx);
                r3.xyz = asuint((fxo_shader_fxo_precise_8149)).xyz;
                r1.x = asuint((dot(asfloat(r3.xyzx).xyz, asfloat(r1.xyzx).xyz).xxxx)).x;
                precise float4 fxo_shader_fxo_precise_8348 = (-abs(asfloat(r1.xxxx))) + (1.0f).xxxx;
                r1.x = asuint((fxo_shader_fxo_precise_8348)).x;
                precise float4 fxo_shader_fxo_precise_8469 = (-asfloat(r1.xxxx)) + (1.0f).xxxx;
                o6.x = (fxo_shader_fxo_precise_8469).x;
                precise float4 fxo_shader_fxo_precise_8577 = v3.xyxx + float4(distortion_UV_Speed_Amount.x, distortion_UV_Speed_Amount.y, distortion_UV_Speed_Amount.z, distortion_UV_Speed_Amount.w).xyxx;
                r1.xy = asuint((fxo_shader_fxo_precise_8577)).xy;
                precise float4 fxo_shader_fxo_precise_8803 = asfloat(r1.xyxx) * float4(opacity_UV_Distortion_Amount.x, opacity_UV_Distortion_Amount.y, opacity_UV_Distortion_Amount.z, opacity_UV_Distortion_Amount.w).zwzz;
                o2.xy = (fxo_shader_fxo_precise_8803).xy;
                precise float4 fxo_shader_fxo_precise_9038 = v3.xyxx + float4(phase_UV_Speed_Scale.x, phase_UV_Speed_Scale.y, phase_UV_Speed_Scale.z, phase_UV_Speed_Scale.w).xyxx;
                r1.xy = asuint((fxo_shader_fxo_precise_9038)).xy;
                precise float4 fxo_shader_fxo_precise_9240 = asfloat(r1.xxxy) * float4(phase_UV_Speed_Scale.x, phase_UV_Speed_Scale.y, phase_UV_Speed_Scale.z, phase_UV_Speed_Scale.w).zzzw;
                o1.zw = (fxo_shader_fxo_precise_9240).zw;
                precise float4 fxo_shader_fxo_precise_9443 = v3.xyxx + float4(opacity_UV_Speed_Scale.x, opacity_UV_Speed_Scale.y, opacity_UV_Speed_Scale.z, opacity_UV_Speed_Scale.w).xyxx;
                r1.xy = asuint((fxo_shader_fxo_precise_9443)).xy;
                precise float4 fxo_shader_fxo_precise_9653 = asfloat(r1.xxxy) * float4(opacity_UV_Speed_Scale.x, opacity_UV_Speed_Scale.y, opacity_UV_Speed_Scale.z, opacity_UV_Speed_Scale.w).zzzw;
                o2.zw = (fxo_shader_fxo_precise_9653).zw;
                precise float4 fxo_shader_fxo_precise_9864 = v3.xyxx + float4(diffuseUVSpeedAlphaOffset.x, diffuseUVSpeedAlphaOffset.y, diffuseUVSpeedAlphaOffset.z, diffuseUVSpeedAlphaOffset.w).xyxx;
                o1.xy = (fxo_shader_fxo_precise_9864).xy;
                precise float4 fxo_shader_fxo_precise_10078 = v2.xyzw * float4(TintlColor.x, TintlColor.y, TintlColor.z, TintlColor.w).xyzw;
                r1.xyzw = asuint((fxo_shader_fxo_precise_10078)).xyzw;
                precise float4 fxo_shader_fxo_precise_10246 = asfloat(r1.xyzx) * float4(lightMultipliers.x, lightMultipliers.y, lightMultipliers.z, lightMultipliers.w).xxxx;
                o3.xyz = (fxo_shader_fxo_precise_10246).xyz;
            }
            else {
                r1.w = asuint((dot(asfloat(r3.xyzx).xyz, asfloat(r3.xyzx).xyz).xxxx)).w;
                r1.w = asuint((rsqrt(asfloat(r1.wwww)))).w;
                precise float4 fxo_shader_fxo_precise_3606 = asfloat(r1.wwww) * asfloat(r3.xyzx);
                r3.xyz = asuint((fxo_shader_fxo_precise_3606)).xyz;
                r1.x = asuint((dot(asfloat(r3.xyzx).xyz, asfloat(r1.xyzx).xyz).xxxx)).x;
                precise float4 fxo_shader_fxo_precise_3805 = (-abs(asfloat(r1.xxxx))) + (1.0f).xxxx;
                r1.x = asuint((fxo_shader_fxo_precise_3805)).x;
                precise float4 fxo_shader_fxo_precise_3925 = (-asfloat(r1.xxxx)) + (1.0f).xxxx;
                o6.x = (fxo_shader_fxo_precise_3925).x;
                precise float4 fxo_shader_fxo_precise_4032 = v3.xyxx + float4(distortion_UV_Speed_Amount.x, distortion_UV_Speed_Amount.y, distortion_UV_Speed_Amount.z, distortion_UV_Speed_Amount.w).xyxx;
                r1.xy = asuint((fxo_shader_fxo_precise_4032)).xy;
                precise float4 fxo_shader_fxo_precise_4258 = asfloat(r1.xyxx) * float4(opacity_UV_Distortion_Amount.x, opacity_UV_Distortion_Amount.y, opacity_UV_Distortion_Amount.z, opacity_UV_Distortion_Amount.w).zwzz;
                o2.xy = (fxo_shader_fxo_precise_4258).xy;
                precise float4 fxo_shader_fxo_precise_4493 = v3.xyxx + float4(phase_UV_Speed_Scale.x, phase_UV_Speed_Scale.y, phase_UV_Speed_Scale.z, phase_UV_Speed_Scale.w).xyxx;
                r1.xy = asuint((fxo_shader_fxo_precise_4493)).xy;
                precise float4 fxo_shader_fxo_precise_4695 = asfloat(r1.xxxy) * float4(phase_UV_Speed_Scale.x, phase_UV_Speed_Scale.y, phase_UV_Speed_Scale.z, phase_UV_Speed_Scale.w).zzzw;
                o1.zw = (fxo_shader_fxo_precise_4695).zw;
                precise float4 fxo_shader_fxo_precise_4898 = v3.xyxx + float4(opacity_UV_Speed_Scale.x, opacity_UV_Speed_Scale.y, opacity_UV_Speed_Scale.z, opacity_UV_Speed_Scale.w).xyxx;
                r1.xy = asuint((fxo_shader_fxo_precise_4898)).xy;
                precise float4 fxo_shader_fxo_precise_5108 = asfloat(r1.xxxy) * float4(opacity_UV_Speed_Scale.x, opacity_UV_Speed_Scale.y, opacity_UV_Speed_Scale.z, opacity_UV_Speed_Scale.w).zzzw;
                o2.zw = (fxo_shader_fxo_precise_5108).zw;
                precise float4 fxo_shader_fxo_precise_5319 = v3.xyxx + float4(diffuseUVSpeedAlphaOffset.x, diffuseUVSpeedAlphaOffset.y, diffuseUVSpeedAlphaOffset.z, diffuseUVSpeedAlphaOffset.w).xyxx;
                o1.xy = (fxo_shader_fxo_precise_5319).xy;
                precise float4 fxo_shader_fxo_precise_5533 = v2.xyzw * float4(TintlColor.x, TintlColor.y, TintlColor.z, TintlColor.w).xyzw;
                r1.xyzw = asuint((fxo_shader_fxo_precise_5533)).xyzw;
                precise float4 fxo_shader_fxo_precise_5699 = asfloat(r1.xyzx) * float4(lightMultipliers.x, lightMultipliers.y, lightMultipliers.z, lightMultipliers.w).xxxx;
                o3.xyz = (fxo_shader_fxo_precise_5699).xyz;
            }
        }
    }
    r1.x = asuint((asfloat((float4(0.0f, 0.0f, 0.0f, 0.0f) != float4(g_fogParams.m_colorEdgeFog.x, g_fogParams.m_colorEdgeFog.y, g_fogParams.m_colorEdgeFog.z, g_fogParams.m_colorEdgeFog.w).wwww) ? 0xffffffffu : 0u))).x;
    if (fxo_selection2 == true) {
        if (fxo_selection1 == true) {
            if (fxo_selection0 == true) {
                precise float4 fxo_shader_fxo_precise_12414 = asfloat(r0.xzxz) + (-float4(g_fogParams.m_innerBB.x, g_fogParams.m_innerBB.y, g_fogParams.m_innerBB.z, g_fogParams.m_innerBB.w).xyzw);
                r3.xyzw = asuint((fxo_shader_fxo_precise_12414)).xyzw;
                precise float4 fxo_shader_fxo_precise_12638 = saturate(asfloat(r3.xyzw) * float4(g_fogParams.m_outerBB.x, g_fogParams.m_outerBB.y, g_fogParams.m_outerBB.z, g_fogParams.m_outerBB.w).xyzw);
                r3.xyzw = asuint((fxo_shader_fxo_precise_12638)).xyzw;
            }
            else {
                precise float4 fxo_shader_fxo_precise_7853 = asfloat(r0.xzxz) + (-float4(g_fogParams.m_innerBB.x, g_fogParams.m_innerBB.y, g_fogParams.m_innerBB.z, g_fogParams.m_innerBB.w).xyzw);
                r3.xyzw = asuint((fxo_shader_fxo_precise_7853)).xyzw;
                precise float4 fxo_shader_fxo_precise_8075 = saturate(asfloat(r3.xyzw) * float4(g_fogParams.m_outerBB.x, g_fogParams.m_outerBB.y, g_fogParams.m_outerBB.z, g_fogParams.m_outerBB.w).xyzw);
                r3.xyzw = asuint((fxo_shader_fxo_precise_8075)).xyzw;
            }
        }
        else {
            if (fxo_selection0 == true) {
                precise float4 fxo_shader_fxo_precise_10887 = asfloat(r0.xzxz) + (-float4(g_fogParams.m_innerBB.x, g_fogParams.m_innerBB.y, g_fogParams.m_innerBB.z, g_fogParams.m_innerBB.w).xyzw);
                r3.xyzw = asuint((fxo_shader_fxo_precise_10887)).xyzw;
                precise float4 fxo_shader_fxo_precise_11111 = saturate(asfloat(r3.xyzw) * float4(g_fogParams.m_outerBB.x, g_fogParams.m_outerBB.y, g_fogParams.m_outerBB.z, g_fogParams.m_outerBB.w).xyzw);
                r3.xyzw = asuint((fxo_shader_fxo_precise_11111)).xyzw;
            }
            else {
                precise float4 fxo_shader_fxo_precise_6336 = asfloat(r0.xzxz) + (-float4(g_fogParams.m_innerBB.x, g_fogParams.m_innerBB.y, g_fogParams.m_innerBB.z, g_fogParams.m_innerBB.w).xyzw);
                r3.xyzw = asuint((fxo_shader_fxo_precise_6336)).xyzw;
                precise float4 fxo_shader_fxo_precise_6558 = saturate(asfloat(r3.xyzw) * float4(g_fogParams.m_outerBB.x, g_fogParams.m_outerBB.y, g_fogParams.m_outerBB.z, g_fogParams.m_outerBB.w).xyzw);
                r3.xyzw = asuint((fxo_shader_fxo_precise_6558)).xyzw;
            }
        }
    }
    else {
        if (fxo_selection1 == true) {
            if (fxo_selection0 == true) {
                precise float4 fxo_shader_fxo_precise_12184 = asfloat(r0.xzxz) + (-float4(g_fogParams.m_innerBB.x, g_fogParams.m_innerBB.y, g_fogParams.m_innerBB.z, g_fogParams.m_innerBB.w).xyzw);
                r3.xyzw = asuint((fxo_shader_fxo_precise_12184)).xyzw;
                precise float4 fxo_shader_fxo_precise_12408 = saturate(asfloat(r3.xyzw) * float4(g_fogParams.m_outerBB.x, g_fogParams.m_outerBB.y, g_fogParams.m_outerBB.z, g_fogParams.m_outerBB.w).xyzw);
                r3.xyzw = asuint((fxo_shader_fxo_precise_12408)).xyzw;
            }
            else {
                precise float4 fxo_shader_fxo_precise_7625 = asfloat(r0.xzxz) + (-float4(g_fogParams.m_innerBB.x, g_fogParams.m_innerBB.y, g_fogParams.m_innerBB.z, g_fogParams.m_innerBB.w).xyzw);
                r3.xyzw = asuint((fxo_shader_fxo_precise_7625)).xyzw;
                precise float4 fxo_shader_fxo_precise_7847 = saturate(asfloat(r3.xyzw) * float4(g_fogParams.m_outerBB.x, g_fogParams.m_outerBB.y, g_fogParams.m_outerBB.z, g_fogParams.m_outerBB.w).xyzw);
                r3.xyzw = asuint((fxo_shader_fxo_precise_7847)).xyzw;
            }
        }
        else {
            if (fxo_selection0 == true) {
                precise float4 fxo_shader_fxo_precise_10657 = asfloat(r0.xzxz) + (-float4(g_fogParams.m_innerBB.x, g_fogParams.m_innerBB.y, g_fogParams.m_innerBB.z, g_fogParams.m_innerBB.w).xyzw);
                r3.xyzw = asuint((fxo_shader_fxo_precise_10657)).xyzw;
                precise float4 fxo_shader_fxo_precise_10881 = saturate(asfloat(r3.xyzw) * float4(g_fogParams.m_outerBB.x, g_fogParams.m_outerBB.y, g_fogParams.m_outerBB.z, g_fogParams.m_outerBB.w).xyzw);
                r3.xyzw = asuint((fxo_shader_fxo_precise_10881)).xyzw;
            }
            else {
                precise float4 fxo_shader_fxo_precise_6108 = asfloat(r0.xzxz) + (-float4(g_fogParams.m_innerBB.x, g_fogParams.m_innerBB.y, g_fogParams.m_innerBB.z, g_fogParams.m_innerBB.w).xyzw);
                r3.xyzw = asuint((fxo_shader_fxo_precise_6108)).xyzw;
                precise float4 fxo_shader_fxo_precise_6330 = saturate(asfloat(r3.xyzw) * float4(g_fogParams.m_outerBB.x, g_fogParams.m_outerBB.y, g_fogParams.m_outerBB.z, g_fogParams.m_outerBB.w).xyzw);
                r3.xyzw = asuint((fxo_shader_fxo_precise_6330)).xyzw;
            }
        }
    }
    r1.yz = asuint((max(asfloat(r3.yywy), asfloat(r3.xxzx)))).yz;
    r1.y = asuint((max(asfloat(r1.zzzz), asfloat(r1.yyyy)))).y;
    if (fxo_selection2 == true) {
        if (fxo_selection1 == true) {
            if (fxo_selection0 == true) {
                precise float4 fxo_shader_fxo_precise_12999 = mad((-asfloat(r0.yyyy)), (0.001f).xxxx, float4(g_fogParams.m_scatterStartEnabled.x, g_fogParams.m_scatterStartEnabled.y, g_fogParams.m_scatterStartEnabled.z, g_fogParams.m_scatterStartEnabled.w).zzzz);
                r1.z = asuint((fxo_shader_fxo_precise_12999)).z;
                precise float4 fxo_shader_fxo_precise_13282 = saturate(asfloat(r1.zzzz) * float4(g_fogParams.m_scatterStartEnabled.x, g_fogParams.m_scatterStartEnabled.y, g_fogParams.m_scatterStartEnabled.z, g_fogParams.m_scatterStartEnabled.w).wwww);
                r1.z = asuint((fxo_shader_fxo_precise_13282)).z;
                precise float4 fxo_shader_fxo_precise_13555 = asfloat(r1.zzzz) * asfloat(r1.yyyy);
                r1.y = asuint((fxo_shader_fxo_precise_13555)).y;
            }
            else {
                precise float4 fxo_shader_fxo_precise_8434 = mad((-asfloat(r0.yyyy)), (0.001f).xxxx, float4(g_fogParams.m_scatterStartEnabled.x, g_fogParams.m_scatterStartEnabled.y, g_fogParams.m_scatterStartEnabled.z, g_fogParams.m_scatterStartEnabled.w).zzzz);
                r1.z = asuint((fxo_shader_fxo_precise_8434)).z;
                precise float4 fxo_shader_fxo_precise_8715 = saturate(asfloat(r1.zzzz) * float4(g_fogParams.m_scatterStartEnabled.x, g_fogParams.m_scatterStartEnabled.y, g_fogParams.m_scatterStartEnabled.z, g_fogParams.m_scatterStartEnabled.w).wwww);
                r1.z = asuint((fxo_shader_fxo_precise_8715)).z;
                precise float4 fxo_shader_fxo_precise_8986 = asfloat(r1.zzzz) * asfloat(r1.yyyy);
                r1.y = asuint((fxo_shader_fxo_precise_8986)).y;
            }
        }
        else {
            if (fxo_selection0 == true) {
                precise float4 fxo_shader_fxo_precise_11472 = mad((-asfloat(r0.yyyy)), (0.001f).xxxx, float4(g_fogParams.m_scatterStartEnabled.x, g_fogParams.m_scatterStartEnabled.y, g_fogParams.m_scatterStartEnabled.z, g_fogParams.m_scatterStartEnabled.w).zzzz);
                r1.z = asuint((fxo_shader_fxo_precise_11472)).z;
                precise float4 fxo_shader_fxo_precise_11755 = saturate(asfloat(r1.zzzz) * float4(g_fogParams.m_scatterStartEnabled.x, g_fogParams.m_scatterStartEnabled.y, g_fogParams.m_scatterStartEnabled.z, g_fogParams.m_scatterStartEnabled.w).wwww);
                r1.z = asuint((fxo_shader_fxo_precise_11755)).z;
                precise float4 fxo_shader_fxo_precise_12028 = asfloat(r1.zzzz) * asfloat(r1.yyyy);
                r1.y = asuint((fxo_shader_fxo_precise_12028)).y;
            }
            else {
                precise float4 fxo_shader_fxo_precise_6917 = mad((-asfloat(r0.yyyy)), (0.001f).xxxx, float4(g_fogParams.m_scatterStartEnabled.x, g_fogParams.m_scatterStartEnabled.y, g_fogParams.m_scatterStartEnabled.z, g_fogParams.m_scatterStartEnabled.w).zzzz);
                r1.z = asuint((fxo_shader_fxo_precise_6917)).z;
                precise float4 fxo_shader_fxo_precise_7198 = saturate(asfloat(r1.zzzz) * float4(g_fogParams.m_scatterStartEnabled.x, g_fogParams.m_scatterStartEnabled.y, g_fogParams.m_scatterStartEnabled.z, g_fogParams.m_scatterStartEnabled.w).wwww);
                r1.z = asuint((fxo_shader_fxo_precise_7198)).z;
                precise float4 fxo_shader_fxo_precise_7469 = asfloat(r1.zzzz) * asfloat(r1.yyyy);
                r1.y = asuint((fxo_shader_fxo_precise_7469)).y;
            }
        }
    }
    else {
        if (fxo_selection1 == true) {
            if (fxo_selection0 == true) {
                precise float4 fxo_shader_fxo_precise_12769 = mad((-asfloat(r0.yyyy)), (0.001f).xxxx, float4(g_fogParams.m_scatterStartEnabled.x, g_fogParams.m_scatterStartEnabled.y, g_fogParams.m_scatterStartEnabled.z, g_fogParams.m_scatterStartEnabled.w).zzzz);
                r1.z = asuint((fxo_shader_fxo_precise_12769)).z;
                precise float4 fxo_shader_fxo_precise_13052 = saturate(asfloat(r1.zzzz) * float4(g_fogParams.m_scatterStartEnabled.x, g_fogParams.m_scatterStartEnabled.y, g_fogParams.m_scatterStartEnabled.z, g_fogParams.m_scatterStartEnabled.w).wwww);
                r1.z = asuint((fxo_shader_fxo_precise_13052)).z;
                precise float4 fxo_shader_fxo_precise_13325 = asfloat(r1.zzzz) * asfloat(r1.yyyy);
                r1.y = asuint((fxo_shader_fxo_precise_13325)).y;
            }
            else {
                precise float4 fxo_shader_fxo_precise_8206 = mad((-asfloat(r0.yyyy)), (0.001f).xxxx, float4(g_fogParams.m_scatterStartEnabled.x, g_fogParams.m_scatterStartEnabled.y, g_fogParams.m_scatterStartEnabled.z, g_fogParams.m_scatterStartEnabled.w).zzzz);
                r1.z = asuint((fxo_shader_fxo_precise_8206)).z;
                precise float4 fxo_shader_fxo_precise_8487 = saturate(asfloat(r1.zzzz) * float4(g_fogParams.m_scatterStartEnabled.x, g_fogParams.m_scatterStartEnabled.y, g_fogParams.m_scatterStartEnabled.z, g_fogParams.m_scatterStartEnabled.w).wwww);
                r1.z = asuint((fxo_shader_fxo_precise_8487)).z;
                precise float4 fxo_shader_fxo_precise_8758 = asfloat(r1.zzzz) * asfloat(r1.yyyy);
                r1.y = asuint((fxo_shader_fxo_precise_8758)).y;
            }
        }
        else {
            if (fxo_selection0 == true) {
                precise float4 fxo_shader_fxo_precise_11242 = mad((-asfloat(r0.yyyy)), (0.001f).xxxx, float4(g_fogParams.m_scatterStartEnabled.x, g_fogParams.m_scatterStartEnabled.y, g_fogParams.m_scatterStartEnabled.z, g_fogParams.m_scatterStartEnabled.w).zzzz);
                r1.z = asuint((fxo_shader_fxo_precise_11242)).z;
                precise float4 fxo_shader_fxo_precise_11525 = saturate(asfloat(r1.zzzz) * float4(g_fogParams.m_scatterStartEnabled.x, g_fogParams.m_scatterStartEnabled.y, g_fogParams.m_scatterStartEnabled.z, g_fogParams.m_scatterStartEnabled.w).wwww);
                r1.z = asuint((fxo_shader_fxo_precise_11525)).z;
                precise float4 fxo_shader_fxo_precise_11798 = asfloat(r1.zzzz) * asfloat(r1.yyyy);
                r1.y = asuint((fxo_shader_fxo_precise_11798)).y;
            }
            else {
                precise float4 fxo_shader_fxo_precise_6689 = mad((-asfloat(r0.yyyy)), (0.001f).xxxx, float4(g_fogParams.m_scatterStartEnabled.x, g_fogParams.m_scatterStartEnabled.y, g_fogParams.m_scatterStartEnabled.z, g_fogParams.m_scatterStartEnabled.w).zzzz);
                r1.z = asuint((fxo_shader_fxo_precise_6689)).z;
                precise float4 fxo_shader_fxo_precise_6970 = saturate(asfloat(r1.zzzz) * float4(g_fogParams.m_scatterStartEnabled.x, g_fogParams.m_scatterStartEnabled.y, g_fogParams.m_scatterStartEnabled.z, g_fogParams.m_scatterStartEnabled.w).wwww);
                r1.z = asuint((fxo_shader_fxo_precise_6970)).z;
                precise float4 fxo_shader_fxo_precise_7241 = asfloat(r1.zzzz) * asfloat(r1.yyyy);
                r1.y = asuint((fxo_shader_fxo_precise_7241)).y;
            }
        }
    }
    r1.x = (r1.yyyy & r1.xxxx).x;
    r1.y = asuint((max(float4(g_fogParams.m_scatterColorSunExp.x, g_fogParams.m_scatterColorSunExp.y, g_fogParams.m_scatterColorSunExp.z, g_fogParams.m_scatterColorSunExp.w).wwww, (1e-04f).xxxx))).y;
    if (fxo_selection2 == true) {
        if (fxo_selection1 == true) {
            if (fxo_selection0 == true) {
                precise float4 fxo_shader_fxo_precise_13907 = asfloat(r0.xyzx) + (-float4(g_cameraPos.x, g_cameraPos.y, g_cameraPos.z, g_cameraPos.w).xyzx);
                r3.xyz = asuint((fxo_shader_fxo_precise_13907)).xyz;
            }
            else {
                precise float4 fxo_shader_fxo_precise_9336 = asfloat(r0.xyzx) + (-float4(g_cameraPos.x, g_cameraPos.y, g_cameraPos.z, g_cameraPos.w).xyzx);
                r3.xyz = asuint((fxo_shader_fxo_precise_9336)).xyz;
            }
        }
        else {
            if (fxo_selection0 == true) {
                precise float4 fxo_shader_fxo_precise_12380 = asfloat(r0.xyzx) + (-float4(g_cameraPos.x, g_cameraPos.y, g_cameraPos.z, g_cameraPos.w).xyzx);
                r3.xyz = asuint((fxo_shader_fxo_precise_12380)).xyz;
            }
            else {
                precise float4 fxo_shader_fxo_precise_7819 = asfloat(r0.xyzx) + (-float4(g_cameraPos.x, g_cameraPos.y, g_cameraPos.z, g_cameraPos.w).xyzx);
                r3.xyz = asuint((fxo_shader_fxo_precise_7819)).xyz;
            }
        }
    }
    else {
        if (fxo_selection1 == true) {
            if (fxo_selection0 == true) {
                precise float4 fxo_shader_fxo_precise_13677 = asfloat(r0.xyzx) + (-float4(g_cameraPos.x, g_cameraPos.y, g_cameraPos.z, g_cameraPos.w).xyzx);
                r3.xyz = asuint((fxo_shader_fxo_precise_13677)).xyz;
            }
            else {
                precise float4 fxo_shader_fxo_precise_9108 = asfloat(r0.xyzx) + (-float4(g_cameraPos.x, g_cameraPos.y, g_cameraPos.z, g_cameraPos.w).xyzx);
                r3.xyz = asuint((fxo_shader_fxo_precise_9108)).xyz;
            }
        }
        else {
            if (fxo_selection0 == true) {
                precise float4 fxo_shader_fxo_precise_12150 = asfloat(r0.xyzx) + (-float4(g_cameraPos.x, g_cameraPos.y, g_cameraPos.z, g_cameraPos.w).xyzx);
                r3.xyz = asuint((fxo_shader_fxo_precise_12150)).xyz;
            }
            else {
                precise float4 fxo_shader_fxo_precise_7591 = asfloat(r0.xyzx) + (-float4(g_cameraPos.x, g_cameraPos.y, g_cameraPos.z, g_cameraPos.w).xyzx);
                r3.xyz = asuint((fxo_shader_fxo_precise_7591)).xyz;
            }
        }
    }
    r1.z = asuint((dot(asfloat(r3.xyzx).xyz, asfloat(r3.xyzx).xyz).xxxx)).z;
    r2.z = asuint((rsqrt(asfloat(r1.zzzz)))).z;
    if (fxo_selection2 == true) {
        if (fxo_selection1 == true) {
            if (fxo_selection0 == true) {
                precise float4 fxo_shader_fxo_precise_14214 = asfloat(r2.zzzz) * asfloat(r3.xxyz);
                r3.xzw = asuint((fxo_shader_fxo_precise_14214)).xzw;
            }
            else {
                precise float4 fxo_shader_fxo_precise_9641 = asfloat(r2.zzzz) * asfloat(r3.xxyz);
                r3.xzw = asuint((fxo_shader_fxo_precise_9641)).xzw;
            }
        }
        else {
            if (fxo_selection0 == true) {
                precise float4 fxo_shader_fxo_precise_12687 = asfloat(r2.zzzz) * asfloat(r3.xxyz);
                r3.xzw = asuint((fxo_shader_fxo_precise_12687)).xzw;
            }
            else {
                precise float4 fxo_shader_fxo_precise_8124 = asfloat(r2.zzzz) * asfloat(r3.xxyz);
                r3.xzw = asuint((fxo_shader_fxo_precise_8124)).xzw;
            }
        }
    }
    else {
        if (fxo_selection1 == true) {
            if (fxo_selection0 == true) {
                precise float4 fxo_shader_fxo_precise_13984 = asfloat(r2.zzzz) * asfloat(r3.xxyz);
                r3.xzw = asuint((fxo_shader_fxo_precise_13984)).xzw;
            }
            else {
                precise float4 fxo_shader_fxo_precise_9413 = asfloat(r2.zzzz) * asfloat(r3.xxyz);
                r3.xzw = asuint((fxo_shader_fxo_precise_9413)).xzw;
            }
        }
        else {
            if (fxo_selection0 == true) {
                precise float4 fxo_shader_fxo_precise_12457 = asfloat(r2.zzzz) * asfloat(r3.xxyz);
                r3.xzw = asuint((fxo_shader_fxo_precise_12457)).xzw;
            }
            else {
                precise float4 fxo_shader_fxo_precise_7896 = asfloat(r2.zzzz) * asfloat(r3.xxyz);
                r3.xzw = asuint((fxo_shader_fxo_precise_7896)).xzw;
            }
        }
    }
    r4.x = asuint((asfloat(((0.001f).xxxx < abs(asfloat(r3.yyyy))) ? 0xffffffffu : 0u))).x;
    r3.y = asuint((asuint(asfloat(r4.xxxx)) != 0u ? asfloat(r3.yyyy) : (0.001f).xxxx)).y;
    if (fxo_selection2 == true) {
        if (fxo_selection1 == true) {
            if (fxo_selection0 == true) {
                precise float4 fxo_shader_fxo_precise_14516 = asfloat(r3.yyyy) * float4(g_fogParams.m_densityHeightFalloffDistance.x, g_fogParams.m_densityHeightFalloffDistance.y, g_fogParams.m_densityHeightFalloffDistance.z, g_fogParams.m_densityHeightFalloffDistance.w).yyyy;
                r3.y = asuint((fxo_shader_fxo_precise_14516)).y;
            }
            else {
                precise float4 fxo_shader_fxo_precise_9941 = asfloat(r3.yyyy) * float4(g_fogParams.m_densityHeightFalloffDistance.x, g_fogParams.m_densityHeightFalloffDistance.y, g_fogParams.m_densityHeightFalloffDistance.z, g_fogParams.m_densityHeightFalloffDistance.w).yyyy;
                r3.y = asuint((fxo_shader_fxo_precise_9941)).y;
            }
        }
        else {
            if (fxo_selection0 == true) {
                precise float4 fxo_shader_fxo_precise_12989 = asfloat(r3.yyyy) * float4(g_fogParams.m_densityHeightFalloffDistance.x, g_fogParams.m_densityHeightFalloffDistance.y, g_fogParams.m_densityHeightFalloffDistance.z, g_fogParams.m_densityHeightFalloffDistance.w).yyyy;
                r3.y = asuint((fxo_shader_fxo_precise_12989)).y;
            }
            else {
                precise float4 fxo_shader_fxo_precise_8424 = asfloat(r3.yyyy) * float4(g_fogParams.m_densityHeightFalloffDistance.x, g_fogParams.m_densityHeightFalloffDistance.y, g_fogParams.m_densityHeightFalloffDistance.z, g_fogParams.m_densityHeightFalloffDistance.w).yyyy;
                r3.y = asuint((fxo_shader_fxo_precise_8424)).y;
            }
        }
    }
    else {
        if (fxo_selection1 == true) {
            if (fxo_selection0 == true) {
                precise float4 fxo_shader_fxo_precise_14286 = asfloat(r3.yyyy) * float4(g_fogParams.m_densityHeightFalloffDistance.x, g_fogParams.m_densityHeightFalloffDistance.y, g_fogParams.m_densityHeightFalloffDistance.z, g_fogParams.m_densityHeightFalloffDistance.w).yyyy;
                r3.y = asuint((fxo_shader_fxo_precise_14286)).y;
            }
            else {
                precise float4 fxo_shader_fxo_precise_9713 = asfloat(r3.yyyy) * float4(g_fogParams.m_densityHeightFalloffDistance.x, g_fogParams.m_densityHeightFalloffDistance.y, g_fogParams.m_densityHeightFalloffDistance.z, g_fogParams.m_densityHeightFalloffDistance.w).yyyy;
                r3.y = asuint((fxo_shader_fxo_precise_9713)).y;
            }
        }
        else {
            if (fxo_selection0 == true) {
                precise float4 fxo_shader_fxo_precise_12759 = asfloat(r3.yyyy) * float4(g_fogParams.m_densityHeightFalloffDistance.x, g_fogParams.m_densityHeightFalloffDistance.y, g_fogParams.m_densityHeightFalloffDistance.z, g_fogParams.m_densityHeightFalloffDistance.w).yyyy;
                r3.y = asuint((fxo_shader_fxo_precise_12759)).y;
            }
            else {
                precise float4 fxo_shader_fxo_precise_8196 = asfloat(r3.yyyy) * float4(g_fogParams.m_densityHeightFalloffDistance.x, g_fogParams.m_densityHeightFalloffDistance.y, g_fogParams.m_densityHeightFalloffDistance.z, g_fogParams.m_densityHeightFalloffDistance.w).yyyy;
                r3.y = asuint((fxo_shader_fxo_precise_8196)).y;
            }
        }
    }
    r4.x = asuint((exp2((-asfloat(r3.yyyy))))).x;
    if (fxo_selection2 == true) {
        if (fxo_selection1 == true) {
            if (fxo_selection0 == true) {
                precise float4 fxo_shader_fxo_precise_14865 = (-asfloat(r4.xxxx)) + (1.0f).xxxx;
                r4.x = asuint((fxo_shader_fxo_precise_14865)).x;
                precise float4 fxo_shader_fxo_precise_14983 = asfloat(r4.xxxx) * float4(g_fogParamsView.x, g_fogParamsView.y, g_fogParamsView.z, g_fogParamsView.w).xxxx;
                r4.x = asuint((fxo_shader_fxo_precise_14983)).x;
                precise float4 fxo_shader_fxo_precise_15174 = asfloat(r4.xxxx) / asfloat(r3.yyyy);
                r3.y = asuint((fxo_shader_fxo_precise_15174)).y;
                precise float4 fxo_shader_fxo_precise_15294 = mad(asfloat(r1.zzzz), asfloat(r2.zzzz), (-float4(g_fogParams.m_densityHeightFalloffDistance.x, g_fogParams.m_densityHeightFalloffDistance.y, g_fogParams.m_densityHeightFalloffDistance.z, g_fogParams.m_densityHeightFalloffDistance.w).zzzz));
                r4.x = asuint((fxo_shader_fxo_precise_15294)).x;
            }
            else {
                precise float4 fxo_shader_fxo_precise_10288 = (-asfloat(r4.xxxx)) + (1.0f).xxxx;
                r4.x = asuint((fxo_shader_fxo_precise_10288)).x;
                precise float4 fxo_shader_fxo_precise_10406 = asfloat(r4.xxxx) * float4(g_fogParamsView.x, g_fogParamsView.y, g_fogParamsView.z, g_fogParamsView.w).xxxx;
                r4.x = asuint((fxo_shader_fxo_precise_10406)).x;
                precise float4 fxo_shader_fxo_precise_10597 = asfloat(r4.xxxx) / asfloat(r3.yyyy);
                r3.y = asuint((fxo_shader_fxo_precise_10597)).y;
                precise float4 fxo_shader_fxo_precise_10717 = mad(asfloat(r1.zzzz), asfloat(r2.zzzz), (-float4(g_fogParams.m_densityHeightFalloffDistance.x, g_fogParams.m_densityHeightFalloffDistance.y, g_fogParams.m_densityHeightFalloffDistance.z, g_fogParams.m_densityHeightFalloffDistance.w).zzzz));
                r4.x = asuint((fxo_shader_fxo_precise_10717)).x;
            }
        }
        else {
            if (fxo_selection0 == true) {
                precise float4 fxo_shader_fxo_precise_13338 = (-asfloat(r4.xxxx)) + (1.0f).xxxx;
                r4.x = asuint((fxo_shader_fxo_precise_13338)).x;
                precise float4 fxo_shader_fxo_precise_13456 = asfloat(r4.xxxx) * float4(g_fogParamsView.x, g_fogParamsView.y, g_fogParamsView.z, g_fogParamsView.w).xxxx;
                r4.x = asuint((fxo_shader_fxo_precise_13456)).x;
                precise float4 fxo_shader_fxo_precise_13647 = asfloat(r4.xxxx) / asfloat(r3.yyyy);
                r3.y = asuint((fxo_shader_fxo_precise_13647)).y;
                precise float4 fxo_shader_fxo_precise_13767 = mad(asfloat(r1.zzzz), asfloat(r2.zzzz), (-float4(g_fogParams.m_densityHeightFalloffDistance.x, g_fogParams.m_densityHeightFalloffDistance.y, g_fogParams.m_densityHeightFalloffDistance.z, g_fogParams.m_densityHeightFalloffDistance.w).zzzz));
                r4.x = asuint((fxo_shader_fxo_precise_13767)).x;
                r4.x = asuint((max(asfloat(r4.xxxx), (0.0f).xxxx))).x;
                precise float4 fxo_shader_fxo_precise_14150 = asfloat(r3.yyyy) * asfloat(r4.xxxx);
                r4.x = asuint((fxo_shader_fxo_precise_14150)).x;
                r3.x = asuint((saturate(dot(asfloat(r3.xzwx).xyz, (-float4(g_sunLight.m_dir.x, g_sunLight.m_dir.y, g_sunLight.m_dir.z, 0.0f).xyzx).xyz).xxxx))).x;
                r3.x = asuint((log2(asfloat(r3.xxxx)))).x;
                precise float4 fxo_shader_fxo_precise_14468 = asfloat(r1.yyyy) * asfloat(r3.xxxx);
                r1.y = asuint((fxo_shader_fxo_precise_14468)).y;
                r1.y = asuint((exp2(asfloat(r1.yyyy)))).y;
                precise float4 fxo_shader_fxo_precise_14635 = asfloat(r1.yyyy) * float4(g_fogParams.m_scatterColorSunExp.x, g_fogParams.m_scatterColorSunExp.y, g_fogParams.m_scatterColorSunExp.z, g_fogParams.m_scatterColorSunExp.w).xxyz;
                r3.xzw = asuint((fxo_shader_fxo_precise_14635)).xzw;
            }
            else {
                precise float4 fxo_shader_fxo_precise_8771 = (-asfloat(r4.xxxx)) + (1.0f).xxxx;
                r4.x = asuint((fxo_shader_fxo_precise_8771)).x;
                precise float4 fxo_shader_fxo_precise_8887 = asfloat(r4.xxxx) * float4(g_fogParamsView.x, g_fogParamsView.y, g_fogParamsView.z, g_fogParamsView.w).xxxx;
                r4.x = asuint((fxo_shader_fxo_precise_8887)).x;
                precise float4 fxo_shader_fxo_precise_9076 = asfloat(r4.xxxx) / asfloat(r3.yyyy);
                r3.y = asuint((fxo_shader_fxo_precise_9076)).y;
                precise float4 fxo_shader_fxo_precise_9194 = mad(asfloat(r1.zzzz), asfloat(r2.zzzz), (-float4(g_fogParams.m_densityHeightFalloffDistance.x, g_fogParams.m_densityHeightFalloffDistance.y, g_fogParams.m_densityHeightFalloffDistance.z, g_fogParams.m_densityHeightFalloffDistance.w).zzzz));
                r4.x = asuint((fxo_shader_fxo_precise_9194)).x;
                r4.x = asuint((max(asfloat(r4.xxxx), (0.0f).xxxx))).x;
                precise float4 fxo_shader_fxo_precise_9575 = asfloat(r3.yyyy) * asfloat(r4.xxxx);
                r4.x = asuint((fxo_shader_fxo_precise_9575)).x;
                r3.x = asuint((saturate(dot(asfloat(r3.xzwx).xyz, (-float4(g_sunLight.m_dir.x, g_sunLight.m_dir.y, g_sunLight.m_dir.z, 0.0f).xyzx).xyz).xxxx))).x;
                r3.x = asuint((log2(asfloat(r3.xxxx)))).x;
                precise float4 fxo_shader_fxo_precise_9891 = asfloat(r1.yyyy) * asfloat(r3.xxxx);
                r1.y = asuint((fxo_shader_fxo_precise_9891)).y;
                r1.y = asuint((exp2(asfloat(r1.yyyy)))).y;
                precise float4 fxo_shader_fxo_precise_10056 = asfloat(r1.yyyy) * float4(g_fogParams.m_scatterColorSunExp.x, g_fogParams.m_scatterColorSunExp.y, g_fogParams.m_scatterColorSunExp.z, g_fogParams.m_scatterColorSunExp.w).xxyz;
                r3.xzw = asuint((fxo_shader_fxo_precise_10056)).xzw;
                precise float4 fxo_shader_fxo_precise_10319 = mad(asfloat(r1.zzzz), asfloat(r2.zzzz), (-float4(g_fogParams.m_scatterStartEnabled.x, g_fogParams.m_scatterStartEnabled.y, g_fogParams.m_scatterStartEnabled.z, g_fogParams.m_scatterStartEnabled.w).xxxx));
                r1.y = asuint((fxo_shader_fxo_precise_10319)).y;
                r1.y = asuint((max(asfloat(r1.yyyy), (0.0f).xxxx))).y;
                precise float4 fxo_shader_fxo_precise_10666 = asfloat(r1.yyyy) * asfloat(r3.yyyy);
                r1.y = asuint((fxo_shader_fxo_precise_10666)).y;
                r1.y = asuint((exp2((-asfloat(r1.yyyy))))).y;
                r1.y = asuint((min(asfloat(r1.yyyy), (1.0f).xxxx))).y;
                precise float4 fxo_shader_fxo_precise_10895 = (-asfloat(r1.yyyy)) + (1.0f).xxxx;
                r1.y = asuint((fxo_shader_fxo_precise_10895)).y;
                precise float4 fxo_shader_fxo_precise_11013 = (-asfloat(r1.yyyy)) + (1.0f).xxxx;
                r2.z = asuint((fxo_shader_fxo_precise_11013)).z;
                precise float4 fxo_shader_fxo_precise_11131 = mad(asfloat(r1.xxxx), asfloat(r2.zzzz), asfloat(r1.yyyy));
                r1.y = asuint((fxo_shader_fxo_precise_11131)).y;
                precise float4 fxo_shader_fxo_precise_11273 = asfloat(r1.yyyy) * asfloat(r3.xzwx);
                r3.xyz = asuint((fxo_shader_fxo_precise_11273)).xyz;
                r1.y = asuint((exp2((-asfloat(r4.xxxx))))).y;
                r1.y = asuint((min(asfloat(r1.yyyy), (1.0f).xxxx))).y;
                precise float4 fxo_shader_fxo_precise_11506 = (-asfloat(r1.yyyy)) + (1.0f).xxxx;
                r1.y = asuint((fxo_shader_fxo_precise_11506)).y;
                precise float4 fxo_shader_fxo_precise_11624 = (-asfloat(r1.yyyy)) + (1.0f).xxxx;
                r2.z = asuint((fxo_shader_fxo_precise_11624)).z;
                precise float4 fxo_shader_fxo_precise_11742 = mad(asfloat(r1.xxxx), asfloat(r2.zzzz), asfloat(r1.yyyy));
                r1.x = asuint((fxo_shader_fxo_precise_11742)).x;
                precise float4 fxo_shader_fxo_precise_11884 = mad(float4(g_fogParams.m_colorEdgeFog.x, g_fogParams.m_colorEdgeFog.y, g_fogParams.m_colorEdgeFog.z, g_fogParams.m_colorEdgeFog.w).xyzx, asfloat(r1.xxxx), asfloat(r3.xyzx));
                r3.xyz = asuint((fxo_shader_fxo_precise_11884)).xyz;
                precise float4 fxo_shader_fxo_precise_12145 = asfloat(r3.xyzx) * float4(g_fogParams.m_scatterStartEnabled.x, g_fogParams.m_scatterStartEnabled.y, g_fogParams.m_scatterStartEnabled.z, g_fogParams.m_scatterStartEnabled.w).yyyy;
                r3.xyz = asuint((fxo_shader_fxo_precise_12145)).xyz;
                precise float4 fxo_shader_fxo_precise_12412 = mad((-asfloat(r1.xxxx)), float4(g_fogParams.m_scatterStartEnabled.x, g_fogParams.m_scatterStartEnabled.y, g_fogParams.m_scatterStartEnabled.z, g_fogParams.m_scatterStartEnabled.w).yyyy, (1.0f).xxxx);
                r3.w = asuint((fxo_shader_fxo_precise_12412)).w;
                if (asuint((float4(g_volumetricFogParams.fogStart, g_volumetricFogParams.fogDistance, asfloat(g_volumetricFogParams.fogTextureDepth), asfloat(g_volumetricFogParams.fogEnabled)).wwww).x) != 0u) {
                    r1.x = asuint((sqrt(asfloat(r1.zzzz)))).x;
                    precise float4 fxo_shader_fxo_precise_12945 = asfloat(r1.xxxx) / float4(g_volumetricFogParams.fogStart, g_volumetricFogParams.fogDistance, asfloat(g_volumetricFogParams.fogTextureDepth), asfloat(g_volumetricFogParams.fogEnabled)).yyyy;
                    r1.x = asuint((fxo_shader_fxo_precise_12945)).x;
                    precise float4 fxo_shader_fxo_precise_13226 = asfloat(r0.yyyy) * float4(g_jitteredViewProjMat[1][0], g_jitteredViewProjMat[1][1], g_jitteredViewProjMat[1][2], g_jitteredViewProjMat[1][3]).xywx;
                    r4.xyz = asuint((fxo_shader_fxo_precise_13226)).xyz;
                    precise float4 fxo_shader_fxo_precise_13469 = mad(asfloat(r0.xxxx), float4(g_jitteredViewProjMat[0][0], g_jitteredViewProjMat[0][1], g_jitteredViewProjMat[0][2], g_jitteredViewProjMat[0][3]).xywx, asfloat(r4.xyzx));
                    r4.xyz = asuint((fxo_shader_fxo_precise_13469)).xyz;
                    precise float4 fxo_shader_fxo_precise_13734 = mad(asfloat(r0.zzzz), float4(g_jitteredViewProjMat[2][0], g_jitteredViewProjMat[2][1], g_jitteredViewProjMat[2][2], g_jitteredViewProjMat[2][3]).xywx, asfloat(r4.xyzx));
                    r4.xyz = asuint((fxo_shader_fxo_precise_13734)).xyz;
                    precise float4 fxo_shader_fxo_precise_13999 = asfloat(r4.xyzx) + float4(g_jitteredViewProjMat[3][0], g_jitteredViewProjMat[3][1], g_jitteredViewProjMat[3][2], g_jitteredViewProjMat[3][3]).xywx;
                    r4.xyz = asuint((fxo_shader_fxo_precise_13999)).xyz;
                    precise float4 fxo_shader_fxo_precise_14242 = asfloat(r4.xxyx) / asfloat(r4.zzzz);
                    r1.yz = asuint((fxo_shader_fxo_precise_14242)).yz;
                    precise float4 fxo_shader_fxo_precise_14372 = saturate(mad(asfloat(r1.yzyy), float4(0.5f, -0.5f, 0.0f, 0.0f), float4(0.5f, 0.5f, 0.0f, 0.0f)));
                    r4.xy = asuint((fxo_shader_fxo_precise_14372)).xy;
                    r1.y = asuint((float4(asuint(float4(g_volumetricFogParams.fogStart, g_volumetricFogParams.fogDistance, asfloat(g_volumetricFogParams.fogTextureDepth), asfloat(g_volumetricFogParams.fogEnabled)).zzzz)))).y;
                    precise float4 fxo_shader_fxo_precise_14776 = asfloat(r1.yyyy) * asfloat(r1.xxxx);
                    r1.x = asuint((fxo_shader_fxo_precise_14776)).x;
                    precise float4 fxo_shader_fxo_precise_14904 = asfloat(r1.xxxx) / float4(g_volumetricFogParams.curveCConst, g_volumetricFogParams.curvePConst, 0.0f, 0.0f).xxxx;
                    r1.x = asuint((fxo_shader_fxo_precise_14904)).x;
                    precise float4 fxo_shader_fxo_precise_15109 = asfloat(r1.xxxx) + (1.0f).xxxx;
                    r1.x = asuint((fxo_shader_fxo_precise_15109)).x;
                    r1.x = asuint((log2(asfloat(r1.xxxx)))).x;
                    precise float4 fxo_shader_fxo_precise_15283 = asfloat(r1.xxxx) * float4(g_volumetricFogParams.curveCConst, g_volumetricFogParams.curvePConst, 0.0f, 0.0f).yyyy;
                    r1.x = asuint((fxo_shader_fxo_precise_15283)).x;
                    precise float4 fxo_shader_fxo_precise_15488 = asfloat(r1.xxxx) * (1.0000002f).xxxx;
                    r1.x = asuint((fxo_shader_fxo_precise_15488)).x;
                    precise float4 fxo_shader_fxo_precise_15611 = saturate(asfloat(r1.xxxx) / asfloat(r1.yyyy));
                    r4.z = asuint((fxo_shader_fxo_precise_15611)).z;
                    r4.xyzw = asuint((g_volumetricFogTexture.SampleLevel(SS_FILTER_LINEAR_ADDRESS_CLAMP_shared, asfloat(r4.xyzx).xyz, (0.0f).xxxx.x).xyzw)).xyzw;
                    precise float4 fxo_shader_fxo_precise_15899 = mad(asfloat(r3.xyzx), asfloat(r4.wwww), asfloat(r4.xyzx));
                    r3.xyz = asuint((fxo_shader_fxo_precise_15899)).xyz;
                    precise float4 fxo_shader_fxo_precise_16053 = asfloat(r3.wwww) * asfloat(r4.wwww);
                    r3.w = asuint((fxo_shader_fxo_precise_16053)).w;
                }
            }
        }
    }
    else {
        if (fxo_selection1 == true) {
            if (fxo_selection0 == true) {
                precise float4 fxo_shader_fxo_precise_14635 = (-asfloat(r4.xxxx)) + (1.0f).xxxx;
                r4.x = asuint((fxo_shader_fxo_precise_14635)).x;
                precise float4 fxo_shader_fxo_precise_14753 = asfloat(r4.xxxx) * float4(g_fogParamsView.x, g_fogParamsView.y, g_fogParamsView.z, g_fogParamsView.w).xxxx;
                r4.x = asuint((fxo_shader_fxo_precise_14753)).x;
                precise float4 fxo_shader_fxo_precise_14944 = asfloat(r4.xxxx) / asfloat(r3.yyyy);
                r3.y = asuint((fxo_shader_fxo_precise_14944)).y;
                precise float4 fxo_shader_fxo_precise_15064 = mad(asfloat(r1.zzzz), asfloat(r2.zzzz), (-float4(g_fogParams.m_densityHeightFalloffDistance.x, g_fogParams.m_densityHeightFalloffDistance.y, g_fogParams.m_densityHeightFalloffDistance.z, g_fogParams.m_densityHeightFalloffDistance.w).zzzz));
                r4.x = asuint((fxo_shader_fxo_precise_15064)).x;
            }
            else {
                precise float4 fxo_shader_fxo_precise_10060 = (-asfloat(r4.xxxx)) + (1.0f).xxxx;
                r4.x = asuint((fxo_shader_fxo_precise_10060)).x;
                precise float4 fxo_shader_fxo_precise_10178 = asfloat(r4.xxxx) * float4(g_fogParamsView.x, g_fogParamsView.y, g_fogParamsView.z, g_fogParamsView.w).xxxx;
                r4.x = asuint((fxo_shader_fxo_precise_10178)).x;
                precise float4 fxo_shader_fxo_precise_10369 = asfloat(r4.xxxx) / asfloat(r3.yyyy);
                r3.y = asuint((fxo_shader_fxo_precise_10369)).y;
                precise float4 fxo_shader_fxo_precise_10489 = mad(asfloat(r1.zzzz), asfloat(r2.zzzz), (-float4(g_fogParams.m_densityHeightFalloffDistance.x, g_fogParams.m_densityHeightFalloffDistance.y, g_fogParams.m_densityHeightFalloffDistance.z, g_fogParams.m_densityHeightFalloffDistance.w).zzzz));
                r4.x = asuint((fxo_shader_fxo_precise_10489)).x;
            }
        }
        else {
            if (fxo_selection0 == true) {
                precise float4 fxo_shader_fxo_precise_13108 = (-asfloat(r4.xxxx)) + (1.0f).xxxx;
                r4.x = asuint((fxo_shader_fxo_precise_13108)).x;
                precise float4 fxo_shader_fxo_precise_13226 = asfloat(r4.xxxx) * float4(g_fogParamsView.x, g_fogParamsView.y, g_fogParamsView.z, g_fogParamsView.w).xxxx;
                r4.x = asuint((fxo_shader_fxo_precise_13226)).x;
                precise float4 fxo_shader_fxo_precise_13417 = asfloat(r4.xxxx) / asfloat(r3.yyyy);
                r3.y = asuint((fxo_shader_fxo_precise_13417)).y;
                precise float4 fxo_shader_fxo_precise_13537 = mad(asfloat(r1.zzzz), asfloat(r2.zzzz), (-float4(g_fogParams.m_densityHeightFalloffDistance.x, g_fogParams.m_densityHeightFalloffDistance.y, g_fogParams.m_densityHeightFalloffDistance.z, g_fogParams.m_densityHeightFalloffDistance.w).zzzz));
                r4.x = asuint((fxo_shader_fxo_precise_13537)).x;
            }
            else {
                precise float4 fxo_shader_fxo_precise_8543 = (-asfloat(r4.xxxx)) + (1.0f).xxxx;
                r4.x = asuint((fxo_shader_fxo_precise_8543)).x;
                precise float4 fxo_shader_fxo_precise_8659 = asfloat(r4.xxxx) * float4(g_fogParamsView.x, g_fogParamsView.y, g_fogParamsView.z, g_fogParamsView.w).xxxx;
                r4.x = asuint((fxo_shader_fxo_precise_8659)).x;
                precise float4 fxo_shader_fxo_precise_8848 = asfloat(r4.xxxx) / asfloat(r3.yyyy);
                r3.y = asuint((fxo_shader_fxo_precise_8848)).y;
                precise float4 fxo_shader_fxo_precise_8966 = mad(asfloat(r1.zzzz), asfloat(r2.zzzz), (-float4(g_fogParams.m_densityHeightFalloffDistance.x, g_fogParams.m_densityHeightFalloffDistance.y, g_fogParams.m_densityHeightFalloffDistance.z, g_fogParams.m_densityHeightFalloffDistance.w).zzzz));
                r4.x = asuint((fxo_shader_fxo_precise_8966)).x;
            }
        }
    }
    if (fxo_selection2 == true) {
        if (fxo_selection1 == true) {
            if (fxo_selection0 == true) {
                r4.x = asuint((max(asfloat(r4.xxxx), (0.0f).xxxx))).x;
                precise float4 fxo_shader_fxo_precise_15677 = asfloat(r3.yyyy) * asfloat(r4.xxxx);
                r4.x = asuint((fxo_shader_fxo_precise_15677)).x;
                r3.x = asuint((saturate(dot(asfloat(r3.xzwx).xyz, (-float4(g_sunLight.m_dir.x, g_sunLight.m_dir.y, g_sunLight.m_dir.z, 0.0f).xyzx).xyz).xxxx))).x;
                r3.x = asuint((log2(asfloat(r3.xxxx)))).x;
                precise float4 fxo_shader_fxo_precise_15995 = asfloat(r1.yyyy) * asfloat(r3.xxxx);
                r1.y = asuint((fxo_shader_fxo_precise_15995)).y;
                r1.y = asuint((exp2(asfloat(r1.yyyy)))).y;
                precise float4 fxo_shader_fxo_precise_16162 = asfloat(r1.yyyy) * float4(g_fogParams.m_scatterColorSunExp.x, g_fogParams.m_scatterColorSunExp.y, g_fogParams.m_scatterColorSunExp.z, g_fogParams.m_scatterColorSunExp.w).xxyz;
                r3.xzw = asuint((fxo_shader_fxo_precise_16162)).xzw;
                precise float4 fxo_shader_fxo_precise_16425 = mad(asfloat(r1.zzzz), asfloat(r2.zzzz), (-float4(g_fogParams.m_scatterStartEnabled.x, g_fogParams.m_scatterStartEnabled.y, g_fogParams.m_scatterStartEnabled.z, g_fogParams.m_scatterStartEnabled.w).xxxx));
                r1.y = asuint((fxo_shader_fxo_precise_16425)).y;
                r1.y = asuint((max(asfloat(r1.yyyy), (0.0f).xxxx))).y;
                precise float4 fxo_shader_fxo_precise_16772 = asfloat(r1.yyyy) * asfloat(r3.yyyy);
                r1.y = asuint((fxo_shader_fxo_precise_16772)).y;
                r1.y = asuint((exp2((-asfloat(r1.yyyy))))).y;
                r1.y = asuint((min(asfloat(r1.yyyy), (1.0f).xxxx))).y;
                precise float4 fxo_shader_fxo_precise_17001 = (-asfloat(r1.yyyy)) + (1.0f).xxxx;
                r1.y = asuint((fxo_shader_fxo_precise_17001)).y;
                precise float4 fxo_shader_fxo_precise_17119 = (-asfloat(r1.yyyy)) + (1.0f).xxxx;
                r2.z = asuint((fxo_shader_fxo_precise_17119)).z;
                precise float4 fxo_shader_fxo_precise_17237 = mad(asfloat(r1.xxxx), asfloat(r2.zzzz), asfloat(r1.yyyy));
                r1.y = asuint((fxo_shader_fxo_precise_17237)).y;
                precise float4 fxo_shader_fxo_precise_17379 = asfloat(r1.yyyy) * asfloat(r3.xzwx);
                r3.xyz = asuint((fxo_shader_fxo_precise_17379)).xyz;
                r1.y = asuint((exp2((-asfloat(r4.xxxx))))).y;
                r1.y = asuint((min(asfloat(r1.yyyy), (1.0f).xxxx))).y;
                precise float4 fxo_shader_fxo_precise_17612 = (-asfloat(r1.yyyy)) + (1.0f).xxxx;
                r1.y = asuint((fxo_shader_fxo_precise_17612)).y;
                precise float4 fxo_shader_fxo_precise_17730 = (-asfloat(r1.yyyy)) + (1.0f).xxxx;
                r2.z = asuint((fxo_shader_fxo_precise_17730)).z;
                precise float4 fxo_shader_fxo_precise_17848 = mad(asfloat(r1.xxxx), asfloat(r2.zzzz), asfloat(r1.yyyy));
                r1.x = asuint((fxo_shader_fxo_precise_17848)).x;
                precise float4 fxo_shader_fxo_precise_17990 = mad(float4(g_fogParams.m_colorEdgeFog.x, g_fogParams.m_colorEdgeFog.y, g_fogParams.m_colorEdgeFog.z, g_fogParams.m_colorEdgeFog.w).xyzx, asfloat(r1.xxxx), asfloat(r3.xyzx));
                r3.xyz = asuint((fxo_shader_fxo_precise_17990)).xyz;
                precise float4 fxo_shader_fxo_precise_18251 = asfloat(r3.xyzx) * float4(g_fogParams.m_scatterStartEnabled.x, g_fogParams.m_scatterStartEnabled.y, g_fogParams.m_scatterStartEnabled.z, g_fogParams.m_scatterStartEnabled.w).yyyy;
                r3.xyz = asuint((fxo_shader_fxo_precise_18251)).xyz;
                precise float4 fxo_shader_fxo_precise_18518 = mad((-asfloat(r1.xxxx)), float4(g_fogParams.m_scatterStartEnabled.x, g_fogParams.m_scatterStartEnabled.y, g_fogParams.m_scatterStartEnabled.z, g_fogParams.m_scatterStartEnabled.w).yyyy, (1.0f).xxxx);
                r3.w = asuint((fxo_shader_fxo_precise_18518)).w;
                if (asuint((float4(g_volumetricFogParams.fogStart, g_volumetricFogParams.fogDistance, asfloat(g_volumetricFogParams.fogTextureDepth), asfloat(g_volumetricFogParams.fogEnabled)).wwww).x) != 0u) {
                    r1.x = asuint((sqrt(asfloat(r1.zzzz)))).x;
                    precise float4 fxo_shader_fxo_precise_19051 = asfloat(r1.xxxx) / float4(g_volumetricFogParams.fogStart, g_volumetricFogParams.fogDistance, asfloat(g_volumetricFogParams.fogTextureDepth), asfloat(g_volumetricFogParams.fogEnabled)).yyyy;
                    r1.x = asuint((fxo_shader_fxo_precise_19051)).x;
                    precise float4 fxo_shader_fxo_precise_19332 = asfloat(r0.yyyy) * float4(g_jitteredViewProjMat[1][0], g_jitteredViewProjMat[1][1], g_jitteredViewProjMat[1][2], g_jitteredViewProjMat[1][3]).xywx;
                    r4.xyz = asuint((fxo_shader_fxo_precise_19332)).xyz;
                    precise float4 fxo_shader_fxo_precise_19575 = mad(asfloat(r0.xxxx), float4(g_jitteredViewProjMat[0][0], g_jitteredViewProjMat[0][1], g_jitteredViewProjMat[0][2], g_jitteredViewProjMat[0][3]).xywx, asfloat(r4.xyzx));
                    r4.xyz = asuint((fxo_shader_fxo_precise_19575)).xyz;
                    precise float4 fxo_shader_fxo_precise_19840 = mad(asfloat(r0.zzzz), float4(g_jitteredViewProjMat[2][0], g_jitteredViewProjMat[2][1], g_jitteredViewProjMat[2][2], g_jitteredViewProjMat[2][3]).xywx, asfloat(r4.xyzx));
                    r4.xyz = asuint((fxo_shader_fxo_precise_19840)).xyz;
                    precise float4 fxo_shader_fxo_precise_20105 = asfloat(r4.xyzx) + float4(g_jitteredViewProjMat[3][0], g_jitteredViewProjMat[3][1], g_jitteredViewProjMat[3][2], g_jitteredViewProjMat[3][3]).xywx;
                    r4.xyz = asuint((fxo_shader_fxo_precise_20105)).xyz;
                    precise float4 fxo_shader_fxo_precise_20348 = asfloat(r4.xxyx) / asfloat(r4.zzzz);
                    r1.yz = asuint((fxo_shader_fxo_precise_20348)).yz;
                    precise float4 fxo_shader_fxo_precise_20478 = saturate(mad(asfloat(r1.yzyy), float4(0.5f, -0.5f, 0.0f, 0.0f), float4(0.5f, 0.5f, 0.0f, 0.0f)));
                    r4.xy = asuint((fxo_shader_fxo_precise_20478)).xy;
                    r1.y = asuint((float4(asuint(float4(g_volumetricFogParams.fogStart, g_volumetricFogParams.fogDistance, asfloat(g_volumetricFogParams.fogTextureDepth), asfloat(g_volumetricFogParams.fogEnabled)).zzzz)))).y;
                    precise float4 fxo_shader_fxo_precise_20882 = asfloat(r1.yyyy) * asfloat(r1.xxxx);
                    r1.x = asuint((fxo_shader_fxo_precise_20882)).x;
                    precise float4 fxo_shader_fxo_precise_21010 = asfloat(r1.xxxx) / float4(g_volumetricFogParams.curveCConst, g_volumetricFogParams.curvePConst, 0.0f, 0.0f).xxxx;
                    r1.x = asuint((fxo_shader_fxo_precise_21010)).x;
                    precise float4 fxo_shader_fxo_precise_21215 = asfloat(r1.xxxx) + (1.0f).xxxx;
                    r1.x = asuint((fxo_shader_fxo_precise_21215)).x;
                    r1.x = asuint((log2(asfloat(r1.xxxx)))).x;
                    precise float4 fxo_shader_fxo_precise_21389 = asfloat(r1.xxxx) * float4(g_volumetricFogParams.curveCConst, g_volumetricFogParams.curvePConst, 0.0f, 0.0f).yyyy;
                    r1.x = asuint((fxo_shader_fxo_precise_21389)).x;
                    precise float4 fxo_shader_fxo_precise_21594 = asfloat(r1.xxxx) * (1.0000002f).xxxx;
                    r1.x = asuint((fxo_shader_fxo_precise_21594)).x;
                    precise float4 fxo_shader_fxo_precise_21717 = saturate(asfloat(r1.xxxx) / asfloat(r1.yyyy));
                    r4.z = asuint((fxo_shader_fxo_precise_21717)).z;
                    r4.xyzw = asuint((g_volumetricFogTexture.SampleLevel(SS_FILTER_LINEAR_ADDRESS_CLAMP_shared, asfloat(r4.xyzx).xyz, (0.0f).xxxx.x).xyzw)).xyzw;
                    precise float4 fxo_shader_fxo_precise_22005 = mad(asfloat(r3.xyzx), asfloat(r4.wwww), asfloat(r4.xyzx));
                    r3.xyz = asuint((fxo_shader_fxo_precise_22005)).xyz;
                    precise float4 fxo_shader_fxo_precise_22159 = asfloat(r3.wwww) * asfloat(r4.wwww);
                    r3.w = asuint((fxo_shader_fxo_precise_22159)).w;
                }
            }
            else {
                r4.x = asuint((max(asfloat(r4.xxxx), (0.0f).xxxx))).x;
                precise float4 fxo_shader_fxo_precise_11100 = asfloat(r3.yyyy) * asfloat(r4.xxxx);
                r4.x = asuint((fxo_shader_fxo_precise_11100)).x;
                r3.x = asuint((saturate(dot(asfloat(r3.xzwx).xyz, (-float4(g_sunLight.m_dir.x, g_sunLight.m_dir.y, g_sunLight.m_dir.z, 0.0f).xyzx).xyz).xxxx))).x;
                r3.x = asuint((log2(asfloat(r3.xxxx)))).x;
                precise float4 fxo_shader_fxo_precise_11418 = asfloat(r1.yyyy) * asfloat(r3.xxxx);
                r1.y = asuint((fxo_shader_fxo_precise_11418)).y;
                r1.y = asuint((exp2(asfloat(r1.yyyy)))).y;
                precise float4 fxo_shader_fxo_precise_11585 = asfloat(r1.yyyy) * float4(g_fogParams.m_scatterColorSunExp.x, g_fogParams.m_scatterColorSunExp.y, g_fogParams.m_scatterColorSunExp.z, g_fogParams.m_scatterColorSunExp.w).xxyz;
                r3.xzw = asuint((fxo_shader_fxo_precise_11585)).xzw;
                precise float4 fxo_shader_fxo_precise_11848 = mad(asfloat(r1.zzzz), asfloat(r2.zzzz), (-float4(g_fogParams.m_scatterStartEnabled.x, g_fogParams.m_scatterStartEnabled.y, g_fogParams.m_scatterStartEnabled.z, g_fogParams.m_scatterStartEnabled.w).xxxx));
                r1.y = asuint((fxo_shader_fxo_precise_11848)).y;
                r1.y = asuint((max(asfloat(r1.yyyy), (0.0f).xxxx))).y;
                precise float4 fxo_shader_fxo_precise_12195 = asfloat(r1.yyyy) * asfloat(r3.yyyy);
                r1.y = asuint((fxo_shader_fxo_precise_12195)).y;
                r1.y = asuint((exp2((-asfloat(r1.yyyy))))).y;
                r1.y = asuint((min(asfloat(r1.yyyy), (1.0f).xxxx))).y;
                precise float4 fxo_shader_fxo_precise_12424 = (-asfloat(r1.yyyy)) + (1.0f).xxxx;
                r1.y = asuint((fxo_shader_fxo_precise_12424)).y;
                precise float4 fxo_shader_fxo_precise_12542 = (-asfloat(r1.yyyy)) + (1.0f).xxxx;
                r2.z = asuint((fxo_shader_fxo_precise_12542)).z;
                precise float4 fxo_shader_fxo_precise_12660 = mad(asfloat(r1.xxxx), asfloat(r2.zzzz), asfloat(r1.yyyy));
                r1.y = asuint((fxo_shader_fxo_precise_12660)).y;
                precise float4 fxo_shader_fxo_precise_12802 = asfloat(r1.yyyy) * asfloat(r3.xzwx);
                r3.xyz = asuint((fxo_shader_fxo_precise_12802)).xyz;
                r1.y = asuint((exp2((-asfloat(r4.xxxx))))).y;
                r1.y = asuint((min(asfloat(r1.yyyy), (1.0f).xxxx))).y;
                precise float4 fxo_shader_fxo_precise_13035 = (-asfloat(r1.yyyy)) + (1.0f).xxxx;
                r1.y = asuint((fxo_shader_fxo_precise_13035)).y;
                precise float4 fxo_shader_fxo_precise_13153 = (-asfloat(r1.yyyy)) + (1.0f).xxxx;
                r2.z = asuint((fxo_shader_fxo_precise_13153)).z;
                precise float4 fxo_shader_fxo_precise_13271 = mad(asfloat(r1.xxxx), asfloat(r2.zzzz), asfloat(r1.yyyy));
                r1.x = asuint((fxo_shader_fxo_precise_13271)).x;
                precise float4 fxo_shader_fxo_precise_13413 = mad(float4(g_fogParams.m_colorEdgeFog.x, g_fogParams.m_colorEdgeFog.y, g_fogParams.m_colorEdgeFog.z, g_fogParams.m_colorEdgeFog.w).xyzx, asfloat(r1.xxxx), asfloat(r3.xyzx));
                r3.xyz = asuint((fxo_shader_fxo_precise_13413)).xyz;
                precise float4 fxo_shader_fxo_precise_13674 = asfloat(r3.xyzx) * float4(g_fogParams.m_scatterStartEnabled.x, g_fogParams.m_scatterStartEnabled.y, g_fogParams.m_scatterStartEnabled.z, g_fogParams.m_scatterStartEnabled.w).yyyy;
                r3.xyz = asuint((fxo_shader_fxo_precise_13674)).xyz;
                precise float4 fxo_shader_fxo_precise_13941 = mad((-asfloat(r1.xxxx)), float4(g_fogParams.m_scatterStartEnabled.x, g_fogParams.m_scatterStartEnabled.y, g_fogParams.m_scatterStartEnabled.z, g_fogParams.m_scatterStartEnabled.w).yyyy, (1.0f).xxxx);
                r3.w = asuint((fxo_shader_fxo_precise_13941)).w;
                if (asuint((float4(g_volumetricFogParams.fogStart, g_volumetricFogParams.fogDistance, asfloat(g_volumetricFogParams.fogTextureDepth), asfloat(g_volumetricFogParams.fogEnabled)).wwww).x) != 0u) {
                    r1.x = asuint((sqrt(asfloat(r1.zzzz)))).x;
                    precise float4 fxo_shader_fxo_precise_14474 = asfloat(r1.xxxx) / float4(g_volumetricFogParams.fogStart, g_volumetricFogParams.fogDistance, asfloat(g_volumetricFogParams.fogTextureDepth), asfloat(g_volumetricFogParams.fogEnabled)).yyyy;
                    r1.x = asuint((fxo_shader_fxo_precise_14474)).x;
                    precise float4 fxo_shader_fxo_precise_14755 = asfloat(r0.yyyy) * float4(g_jitteredViewProjMat[1][0], g_jitteredViewProjMat[1][1], g_jitteredViewProjMat[1][2], g_jitteredViewProjMat[1][3]).xywx;
                    r4.xyz = asuint((fxo_shader_fxo_precise_14755)).xyz;
                    precise float4 fxo_shader_fxo_precise_14998 = mad(asfloat(r0.xxxx), float4(g_jitteredViewProjMat[0][0], g_jitteredViewProjMat[0][1], g_jitteredViewProjMat[0][2], g_jitteredViewProjMat[0][3]).xywx, asfloat(r4.xyzx));
                    r4.xyz = asuint((fxo_shader_fxo_precise_14998)).xyz;
                    precise float4 fxo_shader_fxo_precise_15263 = mad(asfloat(r0.zzzz), float4(g_jitteredViewProjMat[2][0], g_jitteredViewProjMat[2][1], g_jitteredViewProjMat[2][2], g_jitteredViewProjMat[2][3]).xywx, asfloat(r4.xyzx));
                    r4.xyz = asuint((fxo_shader_fxo_precise_15263)).xyz;
                    precise float4 fxo_shader_fxo_precise_15528 = asfloat(r4.xyzx) + float4(g_jitteredViewProjMat[3][0], g_jitteredViewProjMat[3][1], g_jitteredViewProjMat[3][2], g_jitteredViewProjMat[3][3]).xywx;
                    r4.xyz = asuint((fxo_shader_fxo_precise_15528)).xyz;
                    precise float4 fxo_shader_fxo_precise_15771 = asfloat(r4.xxyx) / asfloat(r4.zzzz);
                    r1.yz = asuint((fxo_shader_fxo_precise_15771)).yz;
                    precise float4 fxo_shader_fxo_precise_15901 = saturate(mad(asfloat(r1.yzyy), float4(0.5f, -0.5f, 0.0f, 0.0f), float4(0.5f, 0.5f, 0.0f, 0.0f)));
                    r4.xy = asuint((fxo_shader_fxo_precise_15901)).xy;
                    r1.y = asuint((float4(asuint(float4(g_volumetricFogParams.fogStart, g_volumetricFogParams.fogDistance, asfloat(g_volumetricFogParams.fogTextureDepth), asfloat(g_volumetricFogParams.fogEnabled)).zzzz)))).y;
                    precise float4 fxo_shader_fxo_precise_16305 = asfloat(r1.yyyy) * asfloat(r1.xxxx);
                    r1.x = asuint((fxo_shader_fxo_precise_16305)).x;
                    precise float4 fxo_shader_fxo_precise_16433 = asfloat(r1.xxxx) / float4(g_volumetricFogParams.curveCConst, g_volumetricFogParams.curvePConst, 0.0f, 0.0f).xxxx;
                    r1.x = asuint((fxo_shader_fxo_precise_16433)).x;
                    precise float4 fxo_shader_fxo_precise_16638 = asfloat(r1.xxxx) + (1.0f).xxxx;
                    r1.x = asuint((fxo_shader_fxo_precise_16638)).x;
                    r1.x = asuint((log2(asfloat(r1.xxxx)))).x;
                    precise float4 fxo_shader_fxo_precise_16812 = asfloat(r1.xxxx) * float4(g_volumetricFogParams.curveCConst, g_volumetricFogParams.curvePConst, 0.0f, 0.0f).yyyy;
                    r1.x = asuint((fxo_shader_fxo_precise_16812)).x;
                    precise float4 fxo_shader_fxo_precise_17017 = asfloat(r1.xxxx) * (1.0000002f).xxxx;
                    r1.x = asuint((fxo_shader_fxo_precise_17017)).x;
                    precise float4 fxo_shader_fxo_precise_17140 = saturate(asfloat(r1.xxxx) / asfloat(r1.yyyy));
                    r4.z = asuint((fxo_shader_fxo_precise_17140)).z;
                    r4.xyzw = asuint((g_volumetricFogTexture.SampleLevel(SS_FILTER_LINEAR_ADDRESS_CLAMP_shared, asfloat(r4.xyzx).xyz, (0.0f).xxxx.x).xyzw)).xyzw;
                    precise float4 fxo_shader_fxo_precise_17428 = mad(asfloat(r3.xyzx), asfloat(r4.wwww), asfloat(r4.xyzx));
                    r3.xyz = asuint((fxo_shader_fxo_precise_17428)).xyz;
                    precise float4 fxo_shader_fxo_precise_17582 = asfloat(r3.wwww) * asfloat(r4.wwww);
                    r3.w = asuint((fxo_shader_fxo_precise_17582)).w;
                }
            }
        }
        else {
            if (fxo_selection0 == true) {
                precise float4 fxo_shader_fxo_precise_14898 = mad(asfloat(r1.zzzz), asfloat(r2.zzzz), (-float4(g_fogParams.m_scatterStartEnabled.x, g_fogParams.m_scatterStartEnabled.y, g_fogParams.m_scatterStartEnabled.z, g_fogParams.m_scatterStartEnabled.w).xxxx));
                r1.y = asuint((fxo_shader_fxo_precise_14898)).y;
                r1.y = asuint((max(asfloat(r1.yyyy), (0.0f).xxxx))).y;
                precise float4 fxo_shader_fxo_precise_15245 = asfloat(r1.yyyy) * asfloat(r3.yyyy);
                r1.y = asuint((fxo_shader_fxo_precise_15245)).y;
                r1.y = asuint((exp2((-asfloat(r1.yyyy))))).y;
                r1.y = asuint((min(asfloat(r1.yyyy), (1.0f).xxxx))).y;
                precise float4 fxo_shader_fxo_precise_15474 = (-asfloat(r1.yyyy)) + (1.0f).xxxx;
                r1.y = asuint((fxo_shader_fxo_precise_15474)).y;
                precise float4 fxo_shader_fxo_precise_15592 = (-asfloat(r1.yyyy)) + (1.0f).xxxx;
                r2.z = asuint((fxo_shader_fxo_precise_15592)).z;
                precise float4 fxo_shader_fxo_precise_15710 = mad(asfloat(r1.xxxx), asfloat(r2.zzzz), asfloat(r1.yyyy));
                r1.y = asuint((fxo_shader_fxo_precise_15710)).y;
                precise float4 fxo_shader_fxo_precise_15852 = asfloat(r1.yyyy) * asfloat(r3.xzwx);
                r3.xyz = asuint((fxo_shader_fxo_precise_15852)).xyz;
                r1.y = asuint((exp2((-asfloat(r4.xxxx))))).y;
                r1.y = asuint((min(asfloat(r1.yyyy), (1.0f).xxxx))).y;
                precise float4 fxo_shader_fxo_precise_16085 = (-asfloat(r1.yyyy)) + (1.0f).xxxx;
                r1.y = asuint((fxo_shader_fxo_precise_16085)).y;
                precise float4 fxo_shader_fxo_precise_16203 = (-asfloat(r1.yyyy)) + (1.0f).xxxx;
                r2.z = asuint((fxo_shader_fxo_precise_16203)).z;
                precise float4 fxo_shader_fxo_precise_16321 = mad(asfloat(r1.xxxx), asfloat(r2.zzzz), asfloat(r1.yyyy));
                r1.x = asuint((fxo_shader_fxo_precise_16321)).x;
                precise float4 fxo_shader_fxo_precise_16463 = mad(float4(g_fogParams.m_colorEdgeFog.x, g_fogParams.m_colorEdgeFog.y, g_fogParams.m_colorEdgeFog.z, g_fogParams.m_colorEdgeFog.w).xyzx, asfloat(r1.xxxx), asfloat(r3.xyzx));
                r3.xyz = asuint((fxo_shader_fxo_precise_16463)).xyz;
                precise float4 fxo_shader_fxo_precise_16724 = asfloat(r3.xyzx) * float4(g_fogParams.m_scatterStartEnabled.x, g_fogParams.m_scatterStartEnabled.y, g_fogParams.m_scatterStartEnabled.z, g_fogParams.m_scatterStartEnabled.w).yyyy;
                r3.xyz = asuint((fxo_shader_fxo_precise_16724)).xyz;
                precise float4 fxo_shader_fxo_precise_16991 = mad((-asfloat(r1.xxxx)), float4(g_fogParams.m_scatterStartEnabled.x, g_fogParams.m_scatterStartEnabled.y, g_fogParams.m_scatterStartEnabled.z, g_fogParams.m_scatterStartEnabled.w).yyyy, (1.0f).xxxx);
                r3.w = asuint((fxo_shader_fxo_precise_16991)).w;
                if (asuint((float4(g_volumetricFogParams.fogStart, g_volumetricFogParams.fogDistance, asfloat(g_volumetricFogParams.fogTextureDepth), asfloat(g_volumetricFogParams.fogEnabled)).wwww).x) != 0u) {
                    r1.x = asuint((sqrt(asfloat(r1.zzzz)))).x;
                    precise float4 fxo_shader_fxo_precise_17524 = asfloat(r1.xxxx) / float4(g_volumetricFogParams.fogStart, g_volumetricFogParams.fogDistance, asfloat(g_volumetricFogParams.fogTextureDepth), asfloat(g_volumetricFogParams.fogEnabled)).yyyy;
                    r1.x = asuint((fxo_shader_fxo_precise_17524)).x;
                    precise float4 fxo_shader_fxo_precise_17805 = asfloat(r0.yyyy) * float4(g_jitteredViewProjMat[1][0], g_jitteredViewProjMat[1][1], g_jitteredViewProjMat[1][2], g_jitteredViewProjMat[1][3]).xywx;
                    r4.xyz = asuint((fxo_shader_fxo_precise_17805)).xyz;
                    precise float4 fxo_shader_fxo_precise_18048 = mad(asfloat(r0.xxxx), float4(g_jitteredViewProjMat[0][0], g_jitteredViewProjMat[0][1], g_jitteredViewProjMat[0][2], g_jitteredViewProjMat[0][3]).xywx, asfloat(r4.xyzx));
                    r4.xyz = asuint((fxo_shader_fxo_precise_18048)).xyz;
                    precise float4 fxo_shader_fxo_precise_18313 = mad(asfloat(r0.zzzz), float4(g_jitteredViewProjMat[2][0], g_jitteredViewProjMat[2][1], g_jitteredViewProjMat[2][2], g_jitteredViewProjMat[2][3]).xywx, asfloat(r4.xyzx));
                    r4.xyz = asuint((fxo_shader_fxo_precise_18313)).xyz;
                    precise float4 fxo_shader_fxo_precise_18578 = asfloat(r4.xyzx) + float4(g_jitteredViewProjMat[3][0], g_jitteredViewProjMat[3][1], g_jitteredViewProjMat[3][2], g_jitteredViewProjMat[3][3]).xywx;
                    r4.xyz = asuint((fxo_shader_fxo_precise_18578)).xyz;
                    precise float4 fxo_shader_fxo_precise_18821 = asfloat(r4.xxyx) / asfloat(r4.zzzz);
                    r1.yz = asuint((fxo_shader_fxo_precise_18821)).yz;
                    precise float4 fxo_shader_fxo_precise_18951 = saturate(mad(asfloat(r1.yzyy), float4(0.5f, -0.5f, 0.0f, 0.0f), float4(0.5f, 0.5f, 0.0f, 0.0f)));
                    r4.xy = asuint((fxo_shader_fxo_precise_18951)).xy;
                    r1.y = asuint((float4(asuint(float4(g_volumetricFogParams.fogStart, g_volumetricFogParams.fogDistance, asfloat(g_volumetricFogParams.fogTextureDepth), asfloat(g_volumetricFogParams.fogEnabled)).zzzz)))).y;
                    precise float4 fxo_shader_fxo_precise_19355 = asfloat(r1.yyyy) * asfloat(r1.xxxx);
                    r1.x = asuint((fxo_shader_fxo_precise_19355)).x;
                    precise float4 fxo_shader_fxo_precise_19483 = asfloat(r1.xxxx) / float4(g_volumetricFogParams.curveCConst, g_volumetricFogParams.curvePConst, 0.0f, 0.0f).xxxx;
                    r1.x = asuint((fxo_shader_fxo_precise_19483)).x;
                    precise float4 fxo_shader_fxo_precise_19688 = asfloat(r1.xxxx) + (1.0f).xxxx;
                    r1.x = asuint((fxo_shader_fxo_precise_19688)).x;
                    r1.x = asuint((log2(asfloat(r1.xxxx)))).x;
                    precise float4 fxo_shader_fxo_precise_19862 = asfloat(r1.xxxx) * float4(g_volumetricFogParams.curveCConst, g_volumetricFogParams.curvePConst, 0.0f, 0.0f).yyyy;
                    r1.x = asuint((fxo_shader_fxo_precise_19862)).x;
                    precise float4 fxo_shader_fxo_precise_20067 = asfloat(r1.xxxx) * (1.0000002f).xxxx;
                    r1.x = asuint((fxo_shader_fxo_precise_20067)).x;
                    precise float4 fxo_shader_fxo_precise_20190 = saturate(asfloat(r1.xxxx) / asfloat(r1.yyyy));
                    r4.z = asuint((fxo_shader_fxo_precise_20190)).z;
                    r4.xyzw = asuint((g_volumetricFogTexture.SampleLevel(SS_FILTER_LINEAR_ADDRESS_CLAMP_shared, asfloat(r4.xyzx).xyz, (0.0f).xxxx.x).xyzw)).xyzw;
                    precise float4 fxo_shader_fxo_precise_20478 = mad(asfloat(r3.xyzx), asfloat(r4.wwww), asfloat(r4.xyzx));
                    r3.xyz = asuint((fxo_shader_fxo_precise_20478)).xyz;
                    precise float4 fxo_shader_fxo_precise_20632 = asfloat(r3.wwww) * asfloat(r4.wwww);
                    r3.w = asuint((fxo_shader_fxo_precise_20632)).w;
                }
            }
        }
    }
    else {
        if (fxo_selection1 == true) {
            if (fxo_selection0 == true) {
                r4.x = asuint((max(asfloat(r4.xxxx), (0.0f).xxxx))).x;
                precise float4 fxo_shader_fxo_precise_15447 = asfloat(r3.yyyy) * asfloat(r4.xxxx);
                r4.x = asuint((fxo_shader_fxo_precise_15447)).x;
                r3.x = asuint((saturate(dot(asfloat(r3.xzwx).xyz, (-float4(g_sunLight.m_dir.x, g_sunLight.m_dir.y, g_sunLight.m_dir.z, 0.0f).xyzx).xyz).xxxx))).x;
                r3.x = asuint((log2(asfloat(r3.xxxx)))).x;
                precise float4 fxo_shader_fxo_precise_15765 = asfloat(r1.yyyy) * asfloat(r3.xxxx);
                r1.y = asuint((fxo_shader_fxo_precise_15765)).y;
                r1.y = asuint((exp2(asfloat(r1.yyyy)))).y;
                precise float4 fxo_shader_fxo_precise_15932 = asfloat(r1.yyyy) * float4(g_fogParams.m_scatterColorSunExp.x, g_fogParams.m_scatterColorSunExp.y, g_fogParams.m_scatterColorSunExp.z, g_fogParams.m_scatterColorSunExp.w).xxyz;
                r3.xzw = asuint((fxo_shader_fxo_precise_15932)).xzw;
                precise float4 fxo_shader_fxo_precise_16195 = mad(asfloat(r1.zzzz), asfloat(r2.zzzz), (-float4(g_fogParams.m_scatterStartEnabled.x, g_fogParams.m_scatterStartEnabled.y, g_fogParams.m_scatterStartEnabled.z, g_fogParams.m_scatterStartEnabled.w).xxxx));
                r1.y = asuint((fxo_shader_fxo_precise_16195)).y;
                r1.y = asuint((max(asfloat(r1.yyyy), (0.0f).xxxx))).y;
                precise float4 fxo_shader_fxo_precise_16542 = asfloat(r1.yyyy) * asfloat(r3.yyyy);
                r1.y = asuint((fxo_shader_fxo_precise_16542)).y;
                r1.y = asuint((exp2((-asfloat(r1.yyyy))))).y;
                r1.y = asuint((min(asfloat(r1.yyyy), (1.0f).xxxx))).y;
                precise float4 fxo_shader_fxo_precise_16771 = (-asfloat(r1.yyyy)) + (1.0f).xxxx;
                r1.y = asuint((fxo_shader_fxo_precise_16771)).y;
                precise float4 fxo_shader_fxo_precise_16889 = (-asfloat(r1.yyyy)) + (1.0f).xxxx;
                r2.z = asuint((fxo_shader_fxo_precise_16889)).z;
                precise float4 fxo_shader_fxo_precise_17007 = mad(asfloat(r1.xxxx), asfloat(r2.zzzz), asfloat(r1.yyyy));
                r1.y = asuint((fxo_shader_fxo_precise_17007)).y;
                precise float4 fxo_shader_fxo_precise_17149 = asfloat(r1.yyyy) * asfloat(r3.xzwx);
                r3.xyz = asuint((fxo_shader_fxo_precise_17149)).xyz;
                r1.y = asuint((exp2((-asfloat(r4.xxxx))))).y;
                r1.y = asuint((min(asfloat(r1.yyyy), (1.0f).xxxx))).y;
                precise float4 fxo_shader_fxo_precise_17382 = (-asfloat(r1.yyyy)) + (1.0f).xxxx;
                r1.y = asuint((fxo_shader_fxo_precise_17382)).y;
                precise float4 fxo_shader_fxo_precise_17500 = (-asfloat(r1.yyyy)) + (1.0f).xxxx;
                r2.z = asuint((fxo_shader_fxo_precise_17500)).z;
                precise float4 fxo_shader_fxo_precise_17618 = mad(asfloat(r1.xxxx), asfloat(r2.zzzz), asfloat(r1.yyyy));
                r1.x = asuint((fxo_shader_fxo_precise_17618)).x;
                precise float4 fxo_shader_fxo_precise_17760 = mad(float4(g_fogParams.m_colorEdgeFog.x, g_fogParams.m_colorEdgeFog.y, g_fogParams.m_colorEdgeFog.z, g_fogParams.m_colorEdgeFog.w).xyzx, asfloat(r1.xxxx), asfloat(r3.xyzx));
                r3.xyz = asuint((fxo_shader_fxo_precise_17760)).xyz;
                precise float4 fxo_shader_fxo_precise_18021 = asfloat(r3.xyzx) * float4(g_fogParams.m_scatterStartEnabled.x, g_fogParams.m_scatterStartEnabled.y, g_fogParams.m_scatterStartEnabled.z, g_fogParams.m_scatterStartEnabled.w).yyyy;
                r3.xyz = asuint((fxo_shader_fxo_precise_18021)).xyz;
                precise float4 fxo_shader_fxo_precise_18288 = mad((-asfloat(r1.xxxx)), float4(g_fogParams.m_scatterStartEnabled.x, g_fogParams.m_scatterStartEnabled.y, g_fogParams.m_scatterStartEnabled.z, g_fogParams.m_scatterStartEnabled.w).yyyy, (1.0f).xxxx);
                r3.w = asuint((fxo_shader_fxo_precise_18288)).w;
                if (asuint((float4(g_volumetricFogParams.fogStart, g_volumetricFogParams.fogDistance, asfloat(g_volumetricFogParams.fogTextureDepth), asfloat(g_volumetricFogParams.fogEnabled)).wwww).x) != 0u) {
                    r1.x = asuint((sqrt(asfloat(r1.zzzz)))).x;
                    precise float4 fxo_shader_fxo_precise_18821 = asfloat(r1.xxxx) / float4(g_volumetricFogParams.fogStart, g_volumetricFogParams.fogDistance, asfloat(g_volumetricFogParams.fogTextureDepth), asfloat(g_volumetricFogParams.fogEnabled)).yyyy;
                    r1.x = asuint((fxo_shader_fxo_precise_18821)).x;
                    precise float4 fxo_shader_fxo_precise_19102 = asfloat(r0.yyyy) * float4(g_jitteredViewProjMat[1][0], g_jitteredViewProjMat[1][1], g_jitteredViewProjMat[1][2], g_jitteredViewProjMat[1][3]).xywx;
                    r4.xyz = asuint((fxo_shader_fxo_precise_19102)).xyz;
                    precise float4 fxo_shader_fxo_precise_19345 = mad(asfloat(r0.xxxx), float4(g_jitteredViewProjMat[0][0], g_jitteredViewProjMat[0][1], g_jitteredViewProjMat[0][2], g_jitteredViewProjMat[0][3]).xywx, asfloat(r4.xyzx));
                    r4.xyz = asuint((fxo_shader_fxo_precise_19345)).xyz;
                    precise float4 fxo_shader_fxo_precise_19610 = mad(asfloat(r0.zzzz), float4(g_jitteredViewProjMat[2][0], g_jitteredViewProjMat[2][1], g_jitteredViewProjMat[2][2], g_jitteredViewProjMat[2][3]).xywx, asfloat(r4.xyzx));
                    r4.xyz = asuint((fxo_shader_fxo_precise_19610)).xyz;
                    precise float4 fxo_shader_fxo_precise_19875 = asfloat(r4.xyzx) + float4(g_jitteredViewProjMat[3][0], g_jitteredViewProjMat[3][1], g_jitteredViewProjMat[3][2], g_jitteredViewProjMat[3][3]).xywx;
                    r4.xyz = asuint((fxo_shader_fxo_precise_19875)).xyz;
                    precise float4 fxo_shader_fxo_precise_20118 = asfloat(r4.xxyx) / asfloat(r4.zzzz);
                    r1.yz = asuint((fxo_shader_fxo_precise_20118)).yz;
                    precise float4 fxo_shader_fxo_precise_20248 = saturate(mad(asfloat(r1.yzyy), float4(0.5f, -0.5f, 0.0f, 0.0f), float4(0.5f, 0.5f, 0.0f, 0.0f)));
                    r4.xy = asuint((fxo_shader_fxo_precise_20248)).xy;
                    r1.y = asuint((float4(asuint(float4(g_volumetricFogParams.fogStart, g_volumetricFogParams.fogDistance, asfloat(g_volumetricFogParams.fogTextureDepth), asfloat(g_volumetricFogParams.fogEnabled)).zzzz)))).y;
                    precise float4 fxo_shader_fxo_precise_20652 = asfloat(r1.yyyy) * asfloat(r1.xxxx);
                    r1.x = asuint((fxo_shader_fxo_precise_20652)).x;
                    precise float4 fxo_shader_fxo_precise_20780 = asfloat(r1.xxxx) / float4(g_volumetricFogParams.curveCConst, g_volumetricFogParams.curvePConst, 0.0f, 0.0f).xxxx;
                    r1.x = asuint((fxo_shader_fxo_precise_20780)).x;
                    precise float4 fxo_shader_fxo_precise_20985 = asfloat(r1.xxxx) + (1.0f).xxxx;
                    r1.x = asuint((fxo_shader_fxo_precise_20985)).x;
                    r1.x = asuint((log2(asfloat(r1.xxxx)))).x;
                    precise float4 fxo_shader_fxo_precise_21159 = asfloat(r1.xxxx) * float4(g_volumetricFogParams.curveCConst, g_volumetricFogParams.curvePConst, 0.0f, 0.0f).yyyy;
                    r1.x = asuint((fxo_shader_fxo_precise_21159)).x;
                    precise float4 fxo_shader_fxo_precise_21364 = asfloat(r1.xxxx) * (1.0000002f).xxxx;
                    r1.x = asuint((fxo_shader_fxo_precise_21364)).x;
                    precise float4 fxo_shader_fxo_precise_21487 = saturate(asfloat(r1.xxxx) / asfloat(r1.yyyy));
                    r4.z = asuint((fxo_shader_fxo_precise_21487)).z;
                    r4.xyzw = asuint((g_volumetricFogTexture.SampleLevel(SS_FILTER_LINEAR_ADDRESS_CLAMP_shared, asfloat(r4.xyzx).xyz, (0.0f).xxxx.x).xyzw)).xyzw;
                    precise float4 fxo_shader_fxo_precise_21775 = mad(asfloat(r3.xyzx), asfloat(r4.wwww), asfloat(r4.xyzx));
                    r3.xyz = asuint((fxo_shader_fxo_precise_21775)).xyz;
                    precise float4 fxo_shader_fxo_precise_21929 = asfloat(r3.wwww) * asfloat(r4.wwww);
                    r3.w = asuint((fxo_shader_fxo_precise_21929)).w;
                }
            }
            else {
                r4.x = asuint((max(asfloat(r4.xxxx), (0.0f).xxxx))).x;
                precise float4 fxo_shader_fxo_precise_10872 = asfloat(r3.yyyy) * asfloat(r4.xxxx);
                r4.x = asuint((fxo_shader_fxo_precise_10872)).x;
                r3.x = asuint((saturate(dot(asfloat(r3.xzwx).xyz, (-float4(g_sunLight.m_dir.x, g_sunLight.m_dir.y, g_sunLight.m_dir.z, 0.0f).xyzx).xyz).xxxx))).x;
                r3.x = asuint((log2(asfloat(r3.xxxx)))).x;
                precise float4 fxo_shader_fxo_precise_11190 = asfloat(r1.yyyy) * asfloat(r3.xxxx);
                r1.y = asuint((fxo_shader_fxo_precise_11190)).y;
                r1.y = asuint((exp2(asfloat(r1.yyyy)))).y;
                precise float4 fxo_shader_fxo_precise_11357 = asfloat(r1.yyyy) * float4(g_fogParams.m_scatterColorSunExp.x, g_fogParams.m_scatterColorSunExp.y, g_fogParams.m_scatterColorSunExp.z, g_fogParams.m_scatterColorSunExp.w).xxyz;
                r3.xzw = asuint((fxo_shader_fxo_precise_11357)).xzw;
                precise float4 fxo_shader_fxo_precise_11620 = mad(asfloat(r1.zzzz), asfloat(r2.zzzz), (-float4(g_fogParams.m_scatterStartEnabled.x, g_fogParams.m_scatterStartEnabled.y, g_fogParams.m_scatterStartEnabled.z, g_fogParams.m_scatterStartEnabled.w).xxxx));
                r1.y = asuint((fxo_shader_fxo_precise_11620)).y;
                r1.y = asuint((max(asfloat(r1.yyyy), (0.0f).xxxx))).y;
                precise float4 fxo_shader_fxo_precise_11967 = asfloat(r1.yyyy) * asfloat(r3.yyyy);
                r1.y = asuint((fxo_shader_fxo_precise_11967)).y;
                r1.y = asuint((exp2((-asfloat(r1.yyyy))))).y;
                r1.y = asuint((min(asfloat(r1.yyyy), (1.0f).xxxx))).y;
                precise float4 fxo_shader_fxo_precise_12196 = (-asfloat(r1.yyyy)) + (1.0f).xxxx;
                r1.y = asuint((fxo_shader_fxo_precise_12196)).y;
                precise float4 fxo_shader_fxo_precise_12314 = (-asfloat(r1.yyyy)) + (1.0f).xxxx;
                r2.z = asuint((fxo_shader_fxo_precise_12314)).z;
                precise float4 fxo_shader_fxo_precise_12432 = mad(asfloat(r1.xxxx), asfloat(r2.zzzz), asfloat(r1.yyyy));
                r1.y = asuint((fxo_shader_fxo_precise_12432)).y;
                precise float4 fxo_shader_fxo_precise_12574 = asfloat(r1.yyyy) * asfloat(r3.xzwx);
                r3.xyz = asuint((fxo_shader_fxo_precise_12574)).xyz;
                r1.y = asuint((exp2((-asfloat(r4.xxxx))))).y;
                r1.y = asuint((min(asfloat(r1.yyyy), (1.0f).xxxx))).y;
                precise float4 fxo_shader_fxo_precise_12807 = (-asfloat(r1.yyyy)) + (1.0f).xxxx;
                r1.y = asuint((fxo_shader_fxo_precise_12807)).y;
                precise float4 fxo_shader_fxo_precise_12925 = (-asfloat(r1.yyyy)) + (1.0f).xxxx;
                r2.z = asuint((fxo_shader_fxo_precise_12925)).z;
                precise float4 fxo_shader_fxo_precise_13043 = mad(asfloat(r1.xxxx), asfloat(r2.zzzz), asfloat(r1.yyyy));
                r1.x = asuint((fxo_shader_fxo_precise_13043)).x;
                precise float4 fxo_shader_fxo_precise_13185 = mad(float4(g_fogParams.m_colorEdgeFog.x, g_fogParams.m_colorEdgeFog.y, g_fogParams.m_colorEdgeFog.z, g_fogParams.m_colorEdgeFog.w).xyzx, asfloat(r1.xxxx), asfloat(r3.xyzx));
                r3.xyz = asuint((fxo_shader_fxo_precise_13185)).xyz;
                precise float4 fxo_shader_fxo_precise_13446 = asfloat(r3.xyzx) * float4(g_fogParams.m_scatterStartEnabled.x, g_fogParams.m_scatterStartEnabled.y, g_fogParams.m_scatterStartEnabled.z, g_fogParams.m_scatterStartEnabled.w).yyyy;
                r3.xyz = asuint((fxo_shader_fxo_precise_13446)).xyz;
                precise float4 fxo_shader_fxo_precise_13713 = mad((-asfloat(r1.xxxx)), float4(g_fogParams.m_scatterStartEnabled.x, g_fogParams.m_scatterStartEnabled.y, g_fogParams.m_scatterStartEnabled.z, g_fogParams.m_scatterStartEnabled.w).yyyy, (1.0f).xxxx);
                r3.w = asuint((fxo_shader_fxo_precise_13713)).w;
                if (asuint((float4(g_volumetricFogParams.fogStart, g_volumetricFogParams.fogDistance, asfloat(g_volumetricFogParams.fogTextureDepth), asfloat(g_volumetricFogParams.fogEnabled)).wwww).x) != 0u) {
                    r1.x = asuint((sqrt(asfloat(r1.zzzz)))).x;
                    precise float4 fxo_shader_fxo_precise_14246 = asfloat(r1.xxxx) / float4(g_volumetricFogParams.fogStart, g_volumetricFogParams.fogDistance, asfloat(g_volumetricFogParams.fogTextureDepth), asfloat(g_volumetricFogParams.fogEnabled)).yyyy;
                    r1.x = asuint((fxo_shader_fxo_precise_14246)).x;
                    precise float4 fxo_shader_fxo_precise_14527 = asfloat(r0.yyyy) * float4(g_jitteredViewProjMat[1][0], g_jitteredViewProjMat[1][1], g_jitteredViewProjMat[1][2], g_jitteredViewProjMat[1][3]).xywx;
                    r4.xyz = asuint((fxo_shader_fxo_precise_14527)).xyz;
                    precise float4 fxo_shader_fxo_precise_14770 = mad(asfloat(r0.xxxx), float4(g_jitteredViewProjMat[0][0], g_jitteredViewProjMat[0][1], g_jitteredViewProjMat[0][2], g_jitteredViewProjMat[0][3]).xywx, asfloat(r4.xyzx));
                    r4.xyz = asuint((fxo_shader_fxo_precise_14770)).xyz;
                    precise float4 fxo_shader_fxo_precise_15035 = mad(asfloat(r0.zzzz), float4(g_jitteredViewProjMat[2][0], g_jitteredViewProjMat[2][1], g_jitteredViewProjMat[2][2], g_jitteredViewProjMat[2][3]).xywx, asfloat(r4.xyzx));
                    r4.xyz = asuint((fxo_shader_fxo_precise_15035)).xyz;
                    precise float4 fxo_shader_fxo_precise_15300 = asfloat(r4.xyzx) + float4(g_jitteredViewProjMat[3][0], g_jitteredViewProjMat[3][1], g_jitteredViewProjMat[3][2], g_jitteredViewProjMat[3][3]).xywx;
                    r4.xyz = asuint((fxo_shader_fxo_precise_15300)).xyz;
                    precise float4 fxo_shader_fxo_precise_15543 = asfloat(r4.xxyx) / asfloat(r4.zzzz);
                    r1.yz = asuint((fxo_shader_fxo_precise_15543)).yz;
                    precise float4 fxo_shader_fxo_precise_15673 = saturate(mad(asfloat(r1.yzyy), float4(0.5f, -0.5f, 0.0f, 0.0f), float4(0.5f, 0.5f, 0.0f, 0.0f)));
                    r4.xy = asuint((fxo_shader_fxo_precise_15673)).xy;
                    r1.y = asuint((float4(asuint(float4(g_volumetricFogParams.fogStart, g_volumetricFogParams.fogDistance, asfloat(g_volumetricFogParams.fogTextureDepth), asfloat(g_volumetricFogParams.fogEnabled)).zzzz)))).y;
                    precise float4 fxo_shader_fxo_precise_16077 = asfloat(r1.yyyy) * asfloat(r1.xxxx);
                    r1.x = asuint((fxo_shader_fxo_precise_16077)).x;
                    precise float4 fxo_shader_fxo_precise_16205 = asfloat(r1.xxxx) / float4(g_volumetricFogParams.curveCConst, g_volumetricFogParams.curvePConst, 0.0f, 0.0f).xxxx;
                    r1.x = asuint((fxo_shader_fxo_precise_16205)).x;
                    precise float4 fxo_shader_fxo_precise_16410 = asfloat(r1.xxxx) + (1.0f).xxxx;
                    r1.x = asuint((fxo_shader_fxo_precise_16410)).x;
                    r1.x = asuint((log2(asfloat(r1.xxxx)))).x;
                    precise float4 fxo_shader_fxo_precise_16584 = asfloat(r1.xxxx) * float4(g_volumetricFogParams.curveCConst, g_volumetricFogParams.curvePConst, 0.0f, 0.0f).yyyy;
                    r1.x = asuint((fxo_shader_fxo_precise_16584)).x;
                    precise float4 fxo_shader_fxo_precise_16789 = asfloat(r1.xxxx) * (1.0000002f).xxxx;
                    r1.x = asuint((fxo_shader_fxo_precise_16789)).x;
                    precise float4 fxo_shader_fxo_precise_16912 = saturate(asfloat(r1.xxxx) / asfloat(r1.yyyy));
                    r4.z = asuint((fxo_shader_fxo_precise_16912)).z;
                    r4.xyzw = asuint((g_volumetricFogTexture.SampleLevel(SS_FILTER_LINEAR_ADDRESS_CLAMP_shared, asfloat(r4.xyzx).xyz, (0.0f).xxxx.x).xyzw)).xyzw;
                    precise float4 fxo_shader_fxo_precise_17200 = mad(asfloat(r3.xyzx), asfloat(r4.wwww), asfloat(r4.xyzx));
                    r3.xyz = asuint((fxo_shader_fxo_precise_17200)).xyz;
                    precise float4 fxo_shader_fxo_precise_17354 = asfloat(r3.wwww) * asfloat(r4.wwww);
                    r3.w = asuint((fxo_shader_fxo_precise_17354)).w;
                }
            }
        }
        else {
            if (fxo_selection0 == true) {
                r4.x = asuint((max(asfloat(r4.xxxx), (0.0f).xxxx))).x;
                precise float4 fxo_shader_fxo_precise_13920 = asfloat(r3.yyyy) * asfloat(r4.xxxx);
                r4.x = asuint((fxo_shader_fxo_precise_13920)).x;
                r3.x = asuint((saturate(dot(asfloat(r3.xzwx).xyz, (-float4(g_sunLight.m_dir.x, g_sunLight.m_dir.y, g_sunLight.m_dir.z, 0.0f).xyzx).xyz).xxxx))).x;
                r3.x = asuint((log2(asfloat(r3.xxxx)))).x;
                precise float4 fxo_shader_fxo_precise_14238 = asfloat(r1.yyyy) * asfloat(r3.xxxx);
                r1.y = asuint((fxo_shader_fxo_precise_14238)).y;
                r1.y = asuint((exp2(asfloat(r1.yyyy)))).y;
                precise float4 fxo_shader_fxo_precise_14405 = asfloat(r1.yyyy) * float4(g_fogParams.m_scatterColorSunExp.x, g_fogParams.m_scatterColorSunExp.y, g_fogParams.m_scatterColorSunExp.z, g_fogParams.m_scatterColorSunExp.w).xxyz;
                r3.xzw = asuint((fxo_shader_fxo_precise_14405)).xzw;
                precise float4 fxo_shader_fxo_precise_14668 = mad(asfloat(r1.zzzz), asfloat(r2.zzzz), (-float4(g_fogParams.m_scatterStartEnabled.x, g_fogParams.m_scatterStartEnabled.y, g_fogParams.m_scatterStartEnabled.z, g_fogParams.m_scatterStartEnabled.w).xxxx));
                r1.y = asuint((fxo_shader_fxo_precise_14668)).y;
                r1.y = asuint((max(asfloat(r1.yyyy), (0.0f).xxxx))).y;
                precise float4 fxo_shader_fxo_precise_15015 = asfloat(r1.yyyy) * asfloat(r3.yyyy);
                r1.y = asuint((fxo_shader_fxo_precise_15015)).y;
                r1.y = asuint((exp2((-asfloat(r1.yyyy))))).y;
                r1.y = asuint((min(asfloat(r1.yyyy), (1.0f).xxxx))).y;
                precise float4 fxo_shader_fxo_precise_15244 = (-asfloat(r1.yyyy)) + (1.0f).xxxx;
                r1.y = asuint((fxo_shader_fxo_precise_15244)).y;
                precise float4 fxo_shader_fxo_precise_15362 = (-asfloat(r1.yyyy)) + (1.0f).xxxx;
                r2.z = asuint((fxo_shader_fxo_precise_15362)).z;
                precise float4 fxo_shader_fxo_precise_15480 = mad(asfloat(r1.xxxx), asfloat(r2.zzzz), asfloat(r1.yyyy));
                r1.y = asuint((fxo_shader_fxo_precise_15480)).y;
                precise float4 fxo_shader_fxo_precise_15622 = asfloat(r1.yyyy) * asfloat(r3.xzwx);
                r3.xyz = asuint((fxo_shader_fxo_precise_15622)).xyz;
                r1.y = asuint((exp2((-asfloat(r4.xxxx))))).y;
                r1.y = asuint((min(asfloat(r1.yyyy), (1.0f).xxxx))).y;
                precise float4 fxo_shader_fxo_precise_15855 = (-asfloat(r1.yyyy)) + (1.0f).xxxx;
                r1.y = asuint((fxo_shader_fxo_precise_15855)).y;
                precise float4 fxo_shader_fxo_precise_15973 = (-asfloat(r1.yyyy)) + (1.0f).xxxx;
                r2.z = asuint((fxo_shader_fxo_precise_15973)).z;
                precise float4 fxo_shader_fxo_precise_16091 = mad(asfloat(r1.xxxx), asfloat(r2.zzzz), asfloat(r1.yyyy));
                r1.x = asuint((fxo_shader_fxo_precise_16091)).x;
                precise float4 fxo_shader_fxo_precise_16233 = mad(float4(g_fogParams.m_colorEdgeFog.x, g_fogParams.m_colorEdgeFog.y, g_fogParams.m_colorEdgeFog.z, g_fogParams.m_colorEdgeFog.w).xyzx, asfloat(r1.xxxx), asfloat(r3.xyzx));
                r3.xyz = asuint((fxo_shader_fxo_precise_16233)).xyz;
                precise float4 fxo_shader_fxo_precise_16494 = asfloat(r3.xyzx) * float4(g_fogParams.m_scatterStartEnabled.x, g_fogParams.m_scatterStartEnabled.y, g_fogParams.m_scatterStartEnabled.z, g_fogParams.m_scatterStartEnabled.w).yyyy;
                r3.xyz = asuint((fxo_shader_fxo_precise_16494)).xyz;
                precise float4 fxo_shader_fxo_precise_16761 = mad((-asfloat(r1.xxxx)), float4(g_fogParams.m_scatterStartEnabled.x, g_fogParams.m_scatterStartEnabled.y, g_fogParams.m_scatterStartEnabled.z, g_fogParams.m_scatterStartEnabled.w).yyyy, (1.0f).xxxx);
                r3.w = asuint((fxo_shader_fxo_precise_16761)).w;
                if (asuint((float4(g_volumetricFogParams.fogStart, g_volumetricFogParams.fogDistance, asfloat(g_volumetricFogParams.fogTextureDepth), asfloat(g_volumetricFogParams.fogEnabled)).wwww).x) != 0u) {
                    r1.x = asuint((sqrt(asfloat(r1.zzzz)))).x;
                    precise float4 fxo_shader_fxo_precise_17294 = asfloat(r1.xxxx) / float4(g_volumetricFogParams.fogStart, g_volumetricFogParams.fogDistance, asfloat(g_volumetricFogParams.fogTextureDepth), asfloat(g_volumetricFogParams.fogEnabled)).yyyy;
                    r1.x = asuint((fxo_shader_fxo_precise_17294)).x;
                    precise float4 fxo_shader_fxo_precise_17575 = asfloat(r0.yyyy) * float4(g_jitteredViewProjMat[1][0], g_jitteredViewProjMat[1][1], g_jitteredViewProjMat[1][2], g_jitteredViewProjMat[1][3]).xywx;
                    r4.xyz = asuint((fxo_shader_fxo_precise_17575)).xyz;
                    precise float4 fxo_shader_fxo_precise_17818 = mad(asfloat(r0.xxxx), float4(g_jitteredViewProjMat[0][0], g_jitteredViewProjMat[0][1], g_jitteredViewProjMat[0][2], g_jitteredViewProjMat[0][3]).xywx, asfloat(r4.xyzx));
                    r4.xyz = asuint((fxo_shader_fxo_precise_17818)).xyz;
                    precise float4 fxo_shader_fxo_precise_18083 = mad(asfloat(r0.zzzz), float4(g_jitteredViewProjMat[2][0], g_jitteredViewProjMat[2][1], g_jitteredViewProjMat[2][2], g_jitteredViewProjMat[2][3]).xywx, asfloat(r4.xyzx));
                    r4.xyz = asuint((fxo_shader_fxo_precise_18083)).xyz;
                    precise float4 fxo_shader_fxo_precise_18348 = asfloat(r4.xyzx) + float4(g_jitteredViewProjMat[3][0], g_jitteredViewProjMat[3][1], g_jitteredViewProjMat[3][2], g_jitteredViewProjMat[3][3]).xywx;
                    r4.xyz = asuint((fxo_shader_fxo_precise_18348)).xyz;
                    precise float4 fxo_shader_fxo_precise_18591 = asfloat(r4.xxyx) / asfloat(r4.zzzz);
                    r1.yz = asuint((fxo_shader_fxo_precise_18591)).yz;
                    precise float4 fxo_shader_fxo_precise_18721 = saturate(mad(asfloat(r1.yzyy), float4(0.5f, -0.5f, 0.0f, 0.0f), float4(0.5f, 0.5f, 0.0f, 0.0f)));
                    r4.xy = asuint((fxo_shader_fxo_precise_18721)).xy;
                    r1.y = asuint((float4(asuint(float4(g_volumetricFogParams.fogStart, g_volumetricFogParams.fogDistance, asfloat(g_volumetricFogParams.fogTextureDepth), asfloat(g_volumetricFogParams.fogEnabled)).zzzz)))).y;
                    precise float4 fxo_shader_fxo_precise_19125 = asfloat(r1.yyyy) * asfloat(r1.xxxx);
                    r1.x = asuint((fxo_shader_fxo_precise_19125)).x;
                    precise float4 fxo_shader_fxo_precise_19253 = asfloat(r1.xxxx) / float4(g_volumetricFogParams.curveCConst, g_volumetricFogParams.curvePConst, 0.0f, 0.0f).xxxx;
                    r1.x = asuint((fxo_shader_fxo_precise_19253)).x;
                    precise float4 fxo_shader_fxo_precise_19458 = asfloat(r1.xxxx) + (1.0f).xxxx;
                    r1.x = asuint((fxo_shader_fxo_precise_19458)).x;
                    r1.x = asuint((log2(asfloat(r1.xxxx)))).x;
                    precise float4 fxo_shader_fxo_precise_19632 = asfloat(r1.xxxx) * float4(g_volumetricFogParams.curveCConst, g_volumetricFogParams.curvePConst, 0.0f, 0.0f).yyyy;
                    r1.x = asuint((fxo_shader_fxo_precise_19632)).x;
                    precise float4 fxo_shader_fxo_precise_19837 = asfloat(r1.xxxx) * (1.0000002f).xxxx;
                    r1.x = asuint((fxo_shader_fxo_precise_19837)).x;
                    precise float4 fxo_shader_fxo_precise_19960 = saturate(asfloat(r1.xxxx) / asfloat(r1.yyyy));
                    r4.z = asuint((fxo_shader_fxo_precise_19960)).z;
                    r4.xyzw = asuint((g_volumetricFogTexture.SampleLevel(SS_FILTER_LINEAR_ADDRESS_CLAMP_shared, asfloat(r4.xyzx).xyz, (0.0f).xxxx.x).xyzw)).xyzw;
                    precise float4 fxo_shader_fxo_precise_20248 = mad(asfloat(r3.xyzx), asfloat(r4.wwww), asfloat(r4.xyzx));
                    r3.xyz = asuint((fxo_shader_fxo_precise_20248)).xyz;
                    precise float4 fxo_shader_fxo_precise_20402 = asfloat(r3.wwww) * asfloat(r4.wwww);
                    r3.w = asuint((fxo_shader_fxo_precise_20402)).w;
                }
            }
            else {
                r4.x = asuint((max(asfloat(r4.xxxx), (0.0f).xxxx))).x;
                precise float4 fxo_shader_fxo_precise_9347 = asfloat(r3.yyyy) * asfloat(r4.xxxx);
                r4.x = asuint((fxo_shader_fxo_precise_9347)).x;
                r3.x = asuint((saturate(dot(asfloat(r3.xzwx).xyz, (-float4(g_sunLight.m_dir.x, g_sunLight.m_dir.y, g_sunLight.m_dir.z, 0.0f).xyzx).xyz).xxxx))).x;
                r3.x = asuint((log2(asfloat(r3.xxxx)))).x;
                precise float4 fxo_shader_fxo_precise_9663 = asfloat(r1.yyyy) * asfloat(r3.xxxx);
                r1.y = asuint((fxo_shader_fxo_precise_9663)).y;
                r1.y = asuint((exp2(asfloat(r1.yyyy)))).y;
                precise float4 fxo_shader_fxo_precise_9828 = asfloat(r1.yyyy) * float4(g_fogParams.m_scatterColorSunExp.x, g_fogParams.m_scatterColorSunExp.y, g_fogParams.m_scatterColorSunExp.z, g_fogParams.m_scatterColorSunExp.w).xxyz;
                r3.xzw = asuint((fxo_shader_fxo_precise_9828)).xzw;
                precise float4 fxo_shader_fxo_precise_10089 = mad(asfloat(r1.zzzz), asfloat(r2.zzzz), (-float4(g_fogParams.m_scatterStartEnabled.x, g_fogParams.m_scatterStartEnabled.y, g_fogParams.m_scatterStartEnabled.z, g_fogParams.m_scatterStartEnabled.w).xxxx));
                r1.y = asuint((fxo_shader_fxo_precise_10089)).y;
                r1.y = asuint((max(asfloat(r1.yyyy), (0.0f).xxxx))).y;
                precise float4 fxo_shader_fxo_precise_10436 = asfloat(r1.yyyy) * asfloat(r3.yyyy);
                r1.y = asuint((fxo_shader_fxo_precise_10436)).y;
                r1.y = asuint((exp2((-asfloat(r1.yyyy))))).y;
                r1.y = asuint((min(asfloat(r1.yyyy), (1.0f).xxxx))).y;
                precise float4 fxo_shader_fxo_precise_10665 = (-asfloat(r1.yyyy)) + (1.0f).xxxx;
                r1.y = asuint((fxo_shader_fxo_precise_10665)).y;
                precise float4 fxo_shader_fxo_precise_10783 = (-asfloat(r1.yyyy)) + (1.0f).xxxx;
                r2.z = asuint((fxo_shader_fxo_precise_10783)).z;
                precise float4 fxo_shader_fxo_precise_10901 = mad(asfloat(r1.xxxx), asfloat(r2.zzzz), asfloat(r1.yyyy));
                r1.y = asuint((fxo_shader_fxo_precise_10901)).y;
                precise float4 fxo_shader_fxo_precise_11043 = asfloat(r1.yyyy) * asfloat(r3.xzwx);
                r3.xyz = asuint((fxo_shader_fxo_precise_11043)).xyz;
                r1.y = asuint((exp2((-asfloat(r4.xxxx))))).y;
                r1.y = asuint((min(asfloat(r1.yyyy), (1.0f).xxxx))).y;
                precise float4 fxo_shader_fxo_precise_11276 = (-asfloat(r1.yyyy)) + (1.0f).xxxx;
                r1.y = asuint((fxo_shader_fxo_precise_11276)).y;
                precise float4 fxo_shader_fxo_precise_11394 = (-asfloat(r1.yyyy)) + (1.0f).xxxx;
                r2.z = asuint((fxo_shader_fxo_precise_11394)).z;
                precise float4 fxo_shader_fxo_precise_11512 = mad(asfloat(r1.xxxx), asfloat(r2.zzzz), asfloat(r1.yyyy));
                r1.x = asuint((fxo_shader_fxo_precise_11512)).x;
                precise float4 fxo_shader_fxo_precise_11654 = mad(float4(g_fogParams.m_colorEdgeFog.x, g_fogParams.m_colorEdgeFog.y, g_fogParams.m_colorEdgeFog.z, g_fogParams.m_colorEdgeFog.w).xyzx, asfloat(r1.xxxx), asfloat(r3.xyzx));
                r3.xyz = asuint((fxo_shader_fxo_precise_11654)).xyz;
                precise float4 fxo_shader_fxo_precise_11915 = asfloat(r3.xyzx) * float4(g_fogParams.m_scatterStartEnabled.x, g_fogParams.m_scatterStartEnabled.y, g_fogParams.m_scatterStartEnabled.z, g_fogParams.m_scatterStartEnabled.w).yyyy;
                r3.xyz = asuint((fxo_shader_fxo_precise_11915)).xyz;
                precise float4 fxo_shader_fxo_precise_12182 = mad((-asfloat(r1.xxxx)), float4(g_fogParams.m_scatterStartEnabled.x, g_fogParams.m_scatterStartEnabled.y, g_fogParams.m_scatterStartEnabled.z, g_fogParams.m_scatterStartEnabled.w).yyyy, (1.0f).xxxx);
                r3.w = asuint((fxo_shader_fxo_precise_12182)).w;
                if (asuint((float4(g_volumetricFogParams.fogStart, g_volumetricFogParams.fogDistance, asfloat(g_volumetricFogParams.fogTextureDepth), asfloat(g_volumetricFogParams.fogEnabled)).wwww).x) != 0u) {
                    r1.x = asuint((sqrt(asfloat(r1.zzzz)))).x;
                    precise float4 fxo_shader_fxo_precise_12715 = asfloat(r1.xxxx) / float4(g_volumetricFogParams.fogStart, g_volumetricFogParams.fogDistance, asfloat(g_volumetricFogParams.fogTextureDepth), asfloat(g_volumetricFogParams.fogEnabled)).yyyy;
                    r1.x = asuint((fxo_shader_fxo_precise_12715)).x;
                    precise float4 fxo_shader_fxo_precise_12996 = asfloat(r0.yyyy) * float4(g_jitteredViewProjMat[1][0], g_jitteredViewProjMat[1][1], g_jitteredViewProjMat[1][2], g_jitteredViewProjMat[1][3]).xywx;
                    r4.xyz = asuint((fxo_shader_fxo_precise_12996)).xyz;
                    precise float4 fxo_shader_fxo_precise_13239 = mad(asfloat(r0.xxxx), float4(g_jitteredViewProjMat[0][0], g_jitteredViewProjMat[0][1], g_jitteredViewProjMat[0][2], g_jitteredViewProjMat[0][3]).xywx, asfloat(r4.xyzx));
                    r4.xyz = asuint((fxo_shader_fxo_precise_13239)).xyz;
                    precise float4 fxo_shader_fxo_precise_13504 = mad(asfloat(r0.zzzz), float4(g_jitteredViewProjMat[2][0], g_jitteredViewProjMat[2][1], g_jitteredViewProjMat[2][2], g_jitteredViewProjMat[2][3]).xywx, asfloat(r4.xyzx));
                    r4.xyz = asuint((fxo_shader_fxo_precise_13504)).xyz;
                    precise float4 fxo_shader_fxo_precise_13769 = asfloat(r4.xyzx) + float4(g_jitteredViewProjMat[3][0], g_jitteredViewProjMat[3][1], g_jitteredViewProjMat[3][2], g_jitteredViewProjMat[3][3]).xywx;
                    r4.xyz = asuint((fxo_shader_fxo_precise_13769)).xyz;
                    precise float4 fxo_shader_fxo_precise_14012 = asfloat(r4.xxyx) / asfloat(r4.zzzz);
                    r1.yz = asuint((fxo_shader_fxo_precise_14012)).yz;
                    precise float4 fxo_shader_fxo_precise_14142 = saturate(mad(asfloat(r1.yzyy), float4(0.5f, -0.5f, 0.0f, 0.0f), float4(0.5f, 0.5f, 0.0f, 0.0f)));
                    r4.xy = asuint((fxo_shader_fxo_precise_14142)).xy;
                    r1.y = asuint((float4(asuint(float4(g_volumetricFogParams.fogStart, g_volumetricFogParams.fogDistance, asfloat(g_volumetricFogParams.fogTextureDepth), asfloat(g_volumetricFogParams.fogEnabled)).zzzz)))).y;
                    precise float4 fxo_shader_fxo_precise_14546 = asfloat(r1.yyyy) * asfloat(r1.xxxx);
                    r1.x = asuint((fxo_shader_fxo_precise_14546)).x;
                    precise float4 fxo_shader_fxo_precise_14674 = asfloat(r1.xxxx) / float4(g_volumetricFogParams.curveCConst, g_volumetricFogParams.curvePConst, 0.0f, 0.0f).xxxx;
                    r1.x = asuint((fxo_shader_fxo_precise_14674)).x;
                    precise float4 fxo_shader_fxo_precise_14879 = asfloat(r1.xxxx) + (1.0f).xxxx;
                    r1.x = asuint((fxo_shader_fxo_precise_14879)).x;
                    r1.x = asuint((log2(asfloat(r1.xxxx)))).x;
                    precise float4 fxo_shader_fxo_precise_15053 = asfloat(r1.xxxx) * float4(g_volumetricFogParams.curveCConst, g_volumetricFogParams.curvePConst, 0.0f, 0.0f).yyyy;
                    r1.x = asuint((fxo_shader_fxo_precise_15053)).x;
                    precise float4 fxo_shader_fxo_precise_15258 = asfloat(r1.xxxx) * (1.0000002f).xxxx;
                    r1.x = asuint((fxo_shader_fxo_precise_15258)).x;
                    precise float4 fxo_shader_fxo_precise_15381 = saturate(asfloat(r1.xxxx) / asfloat(r1.yyyy));
                    r4.z = asuint((fxo_shader_fxo_precise_15381)).z;
                    r4.xyzw = asuint((g_volumetricFogTexture.SampleLevel(SS_FILTER_LINEAR_ADDRESS_CLAMP_shared, asfloat(r4.xyzx).xyz, (0.0f).xxxx.x).xyzw)).xyzw;
                    precise float4 fxo_shader_fxo_precise_15669 = mad(asfloat(r3.xyzx), asfloat(r4.wwww), asfloat(r4.xyzx));
                    r3.xyz = asuint((fxo_shader_fxo_precise_15669)).xyz;
                    precise float4 fxo_shader_fxo_precise_15823 = asfloat(r3.wwww) * asfloat(r4.wwww);
                    r3.w = asuint((fxo_shader_fxo_precise_15823)).w;
                }
            }
        }
    }
    r1.x = asuint((asfloat((float4(0.0f, 0.0f, 0.0f, 0.0f) != float4(g_localFogForwardEnable.x, g_localFogForwardEnable.y, g_localFogForwardEnable.z, g_localFogForwardEnable.w).xxxx) ? 0xffffffffu : 0u))).x;
    if (fxo_selection2 == true) {
        if (fxo_selection1 == true) {
            if (fxo_selection0 == true) {
                precise float4 fxo_shader_fxo_precise_22501 = mad(asfloat(r3.xyzx), float4(g_localFogForwardParams.x, g_localFogForwardParams.y, g_localFogForwardParams.z, g_localFogForwardParams.w).wwww, float4(g_localFogForwardParams.x, g_localFogForwardParams.y, g_localFogForwardParams.z, g_localFogForwardParams.w).xyzx);
                r4.xyz = asuint((fxo_shader_fxo_precise_22501)).xyz;
                precise float4 fxo_shader_fxo_precise_22853 = asfloat(r3.wwww) * float4(g_localFogForwardParams.x, g_localFogForwardParams.y, g_localFogForwardParams.z, g_localFogForwardParams.w).wwww;
                r4.w = asuint((fxo_shader_fxo_precise_22853)).w;
            }
            else {
                precise float4 fxo_shader_fxo_precise_17924 = mad(asfloat(r3.xyzx), float4(g_localFogForwardParams.x, g_localFogForwardParams.y, g_localFogForwardParams.z, g_localFogForwardParams.w).wwww, float4(g_localFogForwardParams.x, g_localFogForwardParams.y, g_localFogForwardParams.z, g_localFogForwardParams.w).xyzx);
                r4.xyz = asuint((fxo_shader_fxo_precise_17924)).xyz;
                precise float4 fxo_shader_fxo_precise_18276 = asfloat(r3.wwww) * float4(g_localFogForwardParams.x, g_localFogForwardParams.y, g_localFogForwardParams.z, g_localFogForwardParams.w).wwww;
                r4.w = asuint((fxo_shader_fxo_precise_18276)).w;
            }
        }
        else {
            if (fxo_selection0 == true) {
                precise float4 fxo_shader_fxo_precise_20974 = mad(asfloat(r3.xyzx), float4(g_localFogForwardParams.x, g_localFogForwardParams.y, g_localFogForwardParams.z, g_localFogForwardParams.w).wwww, float4(g_localFogForwardParams.x, g_localFogForwardParams.y, g_localFogForwardParams.z, g_localFogForwardParams.w).xyzx);
                r4.xyz = asuint((fxo_shader_fxo_precise_20974)).xyz;
                precise float4 fxo_shader_fxo_precise_21326 = asfloat(r3.wwww) * float4(g_localFogForwardParams.x, g_localFogForwardParams.y, g_localFogForwardParams.z, g_localFogForwardParams.w).wwww;
                r4.w = asuint((fxo_shader_fxo_precise_21326)).w;
            }
            else {
                precise float4 fxo_shader_fxo_precise_16395 = mad(asfloat(r3.xyzx), float4(g_localFogForwardParams.x, g_localFogForwardParams.y, g_localFogForwardParams.z, g_localFogForwardParams.w).wwww, float4(g_localFogForwardParams.x, g_localFogForwardParams.y, g_localFogForwardParams.z, g_localFogForwardParams.w).xyzx);
                r4.xyz = asuint((fxo_shader_fxo_precise_16395)).xyz;
                precise float4 fxo_shader_fxo_precise_16747 = asfloat(r3.wwww) * float4(g_localFogForwardParams.x, g_localFogForwardParams.y, g_localFogForwardParams.z, g_localFogForwardParams.w).wwww;
                r4.w = asuint((fxo_shader_fxo_precise_16747)).w;
            }
        }
    }
    else {
        if (fxo_selection1 == true) {
            if (fxo_selection0 == true) {
                precise float4 fxo_shader_fxo_precise_22271 = mad(asfloat(r3.xyzx), float4(g_localFogForwardParams.x, g_localFogForwardParams.y, g_localFogForwardParams.z, g_localFogForwardParams.w).wwww, float4(g_localFogForwardParams.x, g_localFogForwardParams.y, g_localFogForwardParams.z, g_localFogForwardParams.w).xyzx);
                r4.xyz = asuint((fxo_shader_fxo_precise_22271)).xyz;
                precise float4 fxo_shader_fxo_precise_22623 = asfloat(r3.wwww) * float4(g_localFogForwardParams.x, g_localFogForwardParams.y, g_localFogForwardParams.z, g_localFogForwardParams.w).wwww;
                r4.w = asuint((fxo_shader_fxo_precise_22623)).w;
            }
            else {
                precise float4 fxo_shader_fxo_precise_17696 = mad(asfloat(r3.xyzx), float4(g_localFogForwardParams.x, g_localFogForwardParams.y, g_localFogForwardParams.z, g_localFogForwardParams.w).wwww, float4(g_localFogForwardParams.x, g_localFogForwardParams.y, g_localFogForwardParams.z, g_localFogForwardParams.w).xyzx);
                r4.xyz = asuint((fxo_shader_fxo_precise_17696)).xyz;
                precise float4 fxo_shader_fxo_precise_18048 = asfloat(r3.wwww) * float4(g_localFogForwardParams.x, g_localFogForwardParams.y, g_localFogForwardParams.z, g_localFogForwardParams.w).wwww;
                r4.w = asuint((fxo_shader_fxo_precise_18048)).w;
            }
        }
        else {
            if (fxo_selection0 == true) {
                precise float4 fxo_shader_fxo_precise_20744 = mad(asfloat(r3.xyzx), float4(g_localFogForwardParams.x, g_localFogForwardParams.y, g_localFogForwardParams.z, g_localFogForwardParams.w).wwww, float4(g_localFogForwardParams.x, g_localFogForwardParams.y, g_localFogForwardParams.z, g_localFogForwardParams.w).xyzx);
                r4.xyz = asuint((fxo_shader_fxo_precise_20744)).xyz;
                precise float4 fxo_shader_fxo_precise_21096 = asfloat(r3.wwww) * float4(g_localFogForwardParams.x, g_localFogForwardParams.y, g_localFogForwardParams.z, g_localFogForwardParams.w).wwww;
                r4.w = asuint((fxo_shader_fxo_precise_21096)).w;
            }
            else {
                precise float4 fxo_shader_fxo_precise_16165 = mad(asfloat(r3.xyzx), float4(g_localFogForwardParams.x, g_localFogForwardParams.y, g_localFogForwardParams.z, g_localFogForwardParams.w).wwww, float4(g_localFogForwardParams.x, g_localFogForwardParams.y, g_localFogForwardParams.z, g_localFogForwardParams.w).xyzx);
                r4.xyz = asuint((fxo_shader_fxo_precise_16165)).xyz;
                precise float4 fxo_shader_fxo_precise_16517 = asfloat(r3.wwww) * float4(g_localFogForwardParams.x, g_localFogForwardParams.y, g_localFogForwardParams.z, g_localFogForwardParams.w).wwww;
                r4.w = asuint((fxo_shader_fxo_precise_16517)).w;
            }
        }
    }
    o4.xyzw = (asuint(asfloat(r1.xxxx)) != 0u ? asfloat(r4.xyzw) : asfloat(r3.xyzw)).xyzw;
    o0.xyw = (asfloat(r2.xyxw)).xyw;
    o3.w = (asfloat(r1.wwww)).w;
    o5.xyzw = (asfloat(r0.xyzw)).xyzw;
    output.sv_position0 = o0.xyzw;
    output.texcoord0 = o1.xyzw;
    output.texcoord1 = o2.xyzw;
    output.texcoord2 = o3.xyzw;
    output.texcoord3 = o4.xyzw;
    output.texcoord4 = o5.xyzw;
    output.texcoord5 = o6.x;
    return output;
}

PS_OUTPUT fxo_entry1(VS_OUTPUT input, uniform bool fxo_selection0, uniform bool fxo_selection1, uniform bool fxo_selection2)
{
    PS_OUTPUT output;
    float4 v0 = 0;
    float4 v1 = 0;
    float4 v2 = 0;
    float4 v3 = 0;
    float4 v4 = 0;
    float4 v5 = 0;
    float4 v6 = 0;
    float4 o0 = 0;
    uint4 r0 = 0u;
    uint4 r1 = 0u;
    uint4 r2 = 0u;
    uint4 r3 = 0u;
    if (fxo_selection2 == true) {
        if (fxo_selection1 == true) {
            if (fxo_selection0 == true) {
                uint4 r4 = 0u;
                static const float4 fxo_icb_8[4] =
                {
                    asfloat(uint4(1065353216u, 0u, 0u, 0u)),
                    asfloat(uint4(0u, 3212836864u, 1065353216u, 0u)),
                    asfloat(uint4(3212836864u, 0u, 0u, 0u)),
                    asfloat(uint4(0u, 1065353216u, 3212836864u, 0u))
                };

                v0.xyzw = input.sv_position0;
                v1.xyzw = input.texcoord0;
                v2.xyzw = input.texcoord1;
                v3.xyzw = input.texcoord2;
                v4.xyzw = input.texcoord3;
                v5.xyzw = input.texcoord4;
                v6.x = input.texcoord5;

                precise float4 fxo_shader_fxo_precise_0 = v5.wwww + (-float4(alphaFadeAmountSoft.x, alphaFadeAmountSoft.y, alphaFadeAmountSoft.z, alphaFadeAmountSoft.w).zzzz);
                r0.x = asuint((fxo_shader_fxo_precise_0)).x;
                precise float4 fxo_shader_fxo_precise_193 = (-float4(alphaFadeAmountSoft.x, alphaFadeAmountSoft.y, alphaFadeAmountSoft.z, alphaFadeAmountSoft.w).zzzz) + float4(alphaFadeAmountSoft.x, alphaFadeAmountSoft.y, alphaFadeAmountSoft.z, alphaFadeAmountSoft.w).yyyy;
                r0.y = asuint((fxo_shader_fxo_precise_193)).y;
                precise float4 fxo_shader_fxo_precise_486 = saturate(asfloat(r0.xxxx) / asfloat(r0.yyyy));
                r0.x = asuint((fxo_shader_fxo_precise_486)).x;
                r0.y = asuint((max(float4(alphaFadeAmountSoft.x, alphaFadeAmountSoft.y, alphaFadeAmountSoft.z, alphaFadeAmountSoft.w).wwww, (1e-04f).xxxx))).y;
                precise float4 fxo_shader_fxo_precise_757 = v0.xxxy * float4(g_screen.x, g_screen.y, g_screen.z, g_screen.w).zzzw;
                r0.zw = asuint((fxo_shader_fxo_precise_757)).zw;
                r1.xyzw = asuint((g_hierarchicalZMap.SampleLevel(SS_FILTER_POINT_ADDRESS_CLAMP_shared, asfloat(r0.zwzz).xy, (0.0f).xxxx.x).xyzw)).xyzw;
                precise float4 fxo_shader_fxo_precise_1048 = mad(abs(asfloat(r1.xxxx)), float4(g_farNearPlane.x, g_farNearPlane.y, g_farNearPlane.z, g_farNearPlane.w).xxxx, (-v5.wwww));
                r1.x = asuint((fxo_shader_fxo_precise_1048)).x;
                precise float4 fxo_shader_fxo_precise_1254 = float4(1.0f, 1.0f, 1.0f, 1.0f) / asfloat(r0.yyyy);
                r0.y = asuint((fxo_shader_fxo_precise_1254)).y;
                precise float4 fxo_shader_fxo_precise_1382 = saturate(asfloat(r0.yyyy) * asfloat(r1.xxxx));
                r0.y = asuint((fxo_shader_fxo_precise_1382)).y;
                r1.xyzw = asuint((phaseMap.Sample(SS_FILTER_AUTO_ADDRESS_AUTO_shared, v1.zwzz.xy).xyzw)).xyzw;
                precise float4 fxo_shader_fxo_precise_1609 = asfloat(r1.yyyy) + (-0.5f).xxxx;
                r1.x = asuint((fxo_shader_fxo_precise_1609)).x;
                precise float4 fxo_shader_fxo_precise_1721 = asfloat(r1.xxxx) + asfloat(r1.xxxx);
                r1.x = asuint((fxo_shader_fxo_precise_1721)).x;
                precise float4 fxo_shader_fxo_precise_1839 = mad(float4(g_time.x, g_time.y, g_time.z, g_time.w).xxxx, float4(distortionFrequency, 0.0f, 0.0f, 0.0f).xxxx, asfloat(r1.xxxx));
                r1.x = asuint((fxo_shader_fxo_precise_1839)).x;
                r1.y = asuint((floor(asfloat(r1.xxxx)))).y;
                precise float4 fxo_shader_fxo_precise_2096 = mad((-float4(distortionFrames.x, distortionFrames.y, distortionFrames.z, distortionFrames.w).xxyx), asfloat(r1.yyyy), v2.xxyx);
                r1.yz = asuint((fxo_shader_fxo_precise_2096)).yz;
                precise float4 fxo_shader_fxo_precise_2307 = asfloat(r1.yyzy) + float4(distortionFrames.x, distortionFrames.y, distortionFrames.z, distortionFrames.w).zzwz;
                r1.yz = asuint((fxo_shader_fxo_precise_2307)).yz;
                precise float4 fxo_shader_fxo_precise_2502 = asfloat(r1.xxxx) + (-0.5f).xxxx;
                r1.w = asuint((fxo_shader_fxo_precise_2502)).w;
                r1.w = asuint((floor(asfloat(r1.wwww)))).w;
                precise float4 fxo_shader_fxo_precise_2662 = mad((-float4(distortionFrames.x, distortionFrames.y, distortionFrames.z, distortionFrames.w).xyxx), asfloat(r1.wwww), v2.xyxx);
                r2.xy = asuint((fxo_shader_fxo_precise_2662)).xy;
                r3.xyzw = asuint((distortionMap.Sample(SS_FILTER_AUTO_ADDRESS_AUTO_shared, asfloat(r1.yzyy).xy).xyzw)).xyzw;
                precise float4 fxo_shader_fxo_precise_2986 = asfloat(r3.xxyx) + float4(0.0f, -0.5f, -0.5f, 0.0f);
                r1.yz = asuint((fxo_shader_fxo_precise_2986)).yz;
                precise float4 fxo_shader_fxo_precise_3118 = asfloat(r1.yyzy) + asfloat(r1.yyzy);
                r1.yz = asuint((fxo_shader_fxo_precise_3118)).yz;
                r2.xyzw = asuint((distortionMap.Sample(SS_FILTER_AUTO_ADDRESS_AUTO_shared, asfloat(r2.xyxx).xy).xyzw)).xyzw;
                precise float4 fxo_shader_fxo_precise_3351 = asfloat(r2.xyxx) + float4(-0.5f, -0.5f, 0.0f, 0.0f);
                r2.xy = asuint((fxo_shader_fxo_precise_3351)).xy;
                precise float4 fxo_shader_fxo_precise_3485 = asfloat(r2.xyxx) + asfloat(r2.xyxx);
                r2.xy = asuint((fxo_shader_fxo_precise_3485)).xy;
                precise float4 fxo_shader_fxo_precise_3605 = mad(asfloat(r1.xxxx), (6.283185f).xxxx, (-1.5707963f).xxxx);
                r1.x = asuint((fxo_shader_fxo_precise_3605)).x;
                r1.x = asuint((sin(asfloat(r1.xxxx)))).x;
                precise float4 fxo_shader_fxo_precise_3781 = asfloat(r1.xxxx) + (1.0f).xxxx;
                r1.x = asuint((fxo_shader_fxo_precise_3781)).x;
                precise float4 fxo_shader_fxo_precise_3894 = asfloat(r1.xxxx) * (0.5f).xxxx;
                r1.w = asuint((fxo_shader_fxo_precise_3894)).w;
                precise float4 fxo_shader_fxo_precise_4007 = mad((-asfloat(r1.xxxx)), (0.5f).xxxx, (1.0f).xxxx);
                r1.x = asuint((fxo_shader_fxo_precise_4007)).x;
                precise float4 fxo_shader_fxo_precise_4140 = asfloat(r1.xxxx) * asfloat(r2.xyxx);
                r2.xy = asuint((fxo_shader_fxo_precise_4140)).xy;
                precise float4 fxo_shader_fxo_precise_4260 = mad(asfloat(r1.yzyy), asfloat(r1.wwww), asfloat(r2.xyxx));
                r1.xy = asuint((fxo_shader_fxo_precise_4260)).xy;
                precise float4 fxo_shader_fxo_precise_4402 = mad(asfloat(r1.xxxy), float4(distortion_UV_Speed_Amount.x, distortion_UV_Speed_Amount.y, distortion_UV_Speed_Amount.z, distortion_UV_Speed_Amount.w).zzzw, v1.xxxy);
                r1.zw = asuint((fxo_shader_fxo_precise_4402)).zw;
                r2.xyzw = asuint((diffuseMap.Sample(SS_FILTER_AUTO_ADDRESS_AUTO_shared, asfloat(r1.zwzz).xy).xyzw)).xyzw;
                precise float4 fxo_shader_fxo_precise_4760 = asfloat(r1.xyxx) * float4(opacity_UV_Distortion_Amount.x, opacity_UV_Distortion_Amount.y, opacity_UV_Distortion_Amount.z, opacity_UV_Distortion_Amount.w).xyxx;
                r1.xy = asuint((fxo_shader_fxo_precise_4760)).xy;
                precise float4 fxo_shader_fxo_precise_5003 = mad(asfloat(r1.xyxx), float4(opacity_UV_Speed_Scale.x, opacity_UV_Speed_Scale.y, opacity_UV_Speed_Scale.z, opacity_UV_Speed_Scale.w).zwzz, v2.zwzz);
                r1.xy = asuint((fxo_shader_fxo_precise_5003)).xy;
                r1.xyzw = asuint((opacityMap.Sample(SS_FILTER_AUTO_ADDRESS_AUTO_shared, asfloat(r1.xyxx).xy).xyzw)).xyzw;
                r3.x = asuint((v6.xxxx)).x;
                r3.yw = asuint((float4(0.0f, 0.5f, 0.0f, 0.5f))).yw;
                r4.xyzw = asuint((rampFreshnelMap.Sample(SS_FILTER_LINEAR_ADDRESS_CLAMP_shared, asfloat(r3.xyxx).xy).xyzw)).xyzw;
                precise float4 fxo_shader_fxo_precise_5552 = saturate(asfloat(r0.xxxx) + float4(alphaFadeAmountSoft.x, alphaFadeAmountSoft.y, alphaFadeAmountSoft.z, alphaFadeAmountSoft.w).xxxx);
                r0.x = asuint((fxo_shader_fxo_precise_5552)).x;
                precise float4 fxo_shader_fxo_precise_5767 = asfloat(r0.xxxx) * v3.wwww;
                r0.x = asuint((fxo_shader_fxo_precise_5767)).x;
                precise float4 fxo_shader_fxo_precise_5876 = asfloat(r0.yyyy) * asfloat(r0.xxxx);
                r0.x = asuint((fxo_shader_fxo_precise_5876)).x;
                precise float4 fxo_shader_fxo_precise_5994 = asfloat(r1.yyyy) * asfloat(r0.xxxx);
                r0.x = asuint((fxo_shader_fxo_precise_5994)).x;
                precise float4 fxo_shader_fxo_precise_6112 = asfloat(r2.wwww) * asfloat(r0.xxxx);
                r0.x = asuint((fxo_shader_fxo_precise_6112)).x;
                precise float4 fxo_shader_fxo_precise_6230 = asfloat(r4.wwww) * asfloat(r0.xxxx);
                r3.z = asuint((fxo_shader_fxo_precise_6230)).z;
                r0.x = asuint((asfloat((asint(float4(asfloat((g_enableVisTunnel) ? 0xffffffffu : 0u), overTerrainHeight, 0.0f, 0.0f).xxxx) != asint((0.0f).xxxx)) ? 0xffffffffu : 0u))).x;
                r0.y = asuint((asfloat((asint(float4(g_visTunnelObjectsParams.opacityPower, g_visTunnelObjectsParams.maxAspectRatio, g_visTunnelObjectsParams.minimumFade, asfloat(g_visTunnelObjectsParams.enabled)).wwww) != asint((0.0f).xxxx)) ? 0xffffffffu : 0u))).y;
                r0.x = (r0.yyyy & r0.xxxx).x;
                if (asuint((asfloat(r0.xxxx)).x) != 0u) {
                    precise float4 fxo_shader_fxo_precise_6859 = v5.xyzx + (-float4(g_lodCameraPos.x, g_lodCameraPos.y, g_lodCameraPos.z, g_lodCameraPos.w).xyzx);
                    r1.xyz = asuint((fxo_shader_fxo_precise_6859)).xyz;
                    r0.x = asuint((dot(asfloat(r1.xyzx).xyz, asfloat(r1.xyzx).xyz).xxxx)).x;
                    r0.x = asuint((sqrt(asfloat(r0.xxxx)))).x;
                    precise float4 fxo_shader_fxo_precise_7182 = asfloat(r0.xxxx) * float4(g_lodCameraPos.x, g_lodCameraPos.y, g_lodCameraPos.z, g_lodCameraPos.w).wwww;
                    r0.x = asuint((fxo_shader_fxo_precise_7182)).x;
                    precise float4 fxo_shader_fxo_precise_7375 = saturate(asfloat(r0.xxxx) / float4(g_visTunnelObjectsParams.workingDistance, g_visTunnelObjectsParams.screenSpaceFactor, g_visTunnelObjectsParams.nearConeRadius, g_visTunnelObjectsParams.farConeRadius).xxxx);
                    r0.x = asuint((fxo_shader_fxo_precise_7375)).x;
                    precise float4 fxo_shader_fxo_precise_7673 = float4(g_screen.x, g_screen.y, g_screen.z, g_screen.w).wwww * float4(g_screen.x, g_screen.y, g_screen.z, g_screen.w).xxxx;
                    r0.y = asuint((fxo_shader_fxo_precise_7673)).y;
                    precise float4 fxo_shader_fxo_precise_7885 = asfloat(r0.zzzw) / float4(g_DRRParams.x, g_DRRParams.y, g_DRRParams.z, g_DRRParams.w).xxxy;
                    r0.zw = asuint((fxo_shader_fxo_precise_7885)).zw;
                    precise float4 fxo_shader_fxo_precise_8068 = asfloat(r0.zzzw) + float4(0.0f, 0.0f, -0.5f, -0.5f);
                    r0.zw = asuint((fxo_shader_fxo_precise_8068)).zw;
                    precise float4 fxo_shader_fxo_precise_8210 = (-asfloat(r0.xxxx)) + (1.0f).xxxx;
                    r1.x = asuint((fxo_shader_fxo_precise_8210)).x;
                    r1.x = asuint((log2(asfloat(r1.xxxx)))).x;
                    precise float4 fxo_shader_fxo_precise_8385 = asfloat(r1.xxxx) * float4(g_visTunnelObjectsParams.opacityPower, g_visTunnelObjectsParams.maxAspectRatio, g_visTunnelObjectsParams.minimumFade, asfloat(g_visTunnelObjectsParams.enabled)).xxxx;
                    r1.x = asuint((fxo_shader_fxo_precise_8385)).x;
                    r1.x = asuint((exp2(asfloat(r1.xxxx)))).x;
                    precise float4 fxo_shader_fxo_precise_8718 = mad(asfloat(r1.xxxx), float4(g_visTunnelObjectsParams.workingDistance, g_visTunnelObjectsParams.screenSpaceFactor, g_visTunnelObjectsParams.nearConeRadius, g_visTunnelObjectsParams.farConeRadius).zzzz, float4(g_visTunnelObjectsParams.workingDistance, g_visTunnelObjectsParams.screenSpaceFactor, g_visTunnelObjectsParams.nearConeRadius, g_visTunnelObjectsParams.farConeRadius).wwww);
                    r1.x = asuint((fxo_shader_fxo_precise_8718)).x;
                    precise float4 fxo_shader_fxo_precise_9190 = asfloat(r0.zzwz) / asfloat(r1.xxxx);
                    r1.yz = asuint((fxo_shader_fxo_precise_9190)).yz;
                    r0.y = asuint((min(asfloat(r0.yyyy), float4(g_visTunnelObjectsParams.opacityPower, g_visTunnelObjectsParams.maxAspectRatio, g_visTunnelObjectsParams.minimumFade, asfloat(g_visTunnelObjectsParams.enabled)).yyyy))).y;
                    precise float4 fxo_shader_fxo_precise_9542 = asfloat(r0.yyyy) * asfloat(r1.yyyy);
                    r1.x = asuint((fxo_shader_fxo_precise_9542)).x;
                    precise float4 fxo_shader_fxo_precise_9668 = asfloat(r1.xxzx) + float4(0.0f, 0.5f, 0.5f, 0.0f);
                    r0.yz = asuint((fxo_shader_fxo_precise_9668)).yz;
                    r1.xyzw = asuint((tex2D(g_visTunnelObjectsSampler, asfloat(r0.yzyy).xy).xyzw)).xyzw;
                    r0.y = asuint((log2(asfloat(r1.wwww)))).y;
                    precise float4 fxo_shader_fxo_precise_9954 = asfloat(r0.yyyy) * float4(g_visTunnelObjectsParams.workingDistance, g_visTunnelObjectsParams.screenSpaceFactor, g_visTunnelObjectsParams.nearConeRadius, g_visTunnelObjectsParams.farConeRadius).yyyy;
                    r0.y = asuint((fxo_shader_fxo_precise_9954)).y;
                    r0.y = asuint((exp2(asfloat(r0.yyyy)))).y;
                    r0.y = asuint((min(asfloat(r0.yyyy), (1.0f).xxxx))).y;
                    r0.z = asuint((max(float4(g_visTunnelObjectsParams.opacityPower, g_visTunnelObjectsParams.maxAspectRatio, g_visTunnelObjectsParams.minimumFade, asfloat(g_visTunnelObjectsParams.enabled)).zzzz, (0.1f).xxxx))).z;
                    r0.y = asuint((max(asfloat(r0.zzzz), asfloat(r0.yyyy)))).y;
                    r0.x = asuint((max(asfloat(r0.xxxx), asfloat(r0.yyyy)))).x;
                    precise float4 fxo_shader_fxo_precise_10711 = float4(g_time.x, g_time.y, g_time.z, g_time.w).zzzz * float4(g_TAAParams2.x, g_TAAParams2.y, g_TAAParams2.z, g_TAAParams2.w).yyyy;
                    r0.y = asuint((fxo_shader_fxo_precise_10711)).y;
                    r0.z = asuint((asfloat(uint4(asfloat(r0.yyyy))))).z;
                    r0.z = (r0.zzzz & (3u).xxxx).z;
                    r0.w = asuint((dot(fxo_icb_8[asuint((asfloat(r0.zzzz)).x)].xyxx.xy, v0.xyxx.xy).xxxx)).w;
                    r0.z = asuint((dot(fxo_icb_8[asuint((asfloat(r0.zzzz)).x)].zxzz.xy, v0.xyxx.xy).xxxx)).z;
                    precise float4 fxo_shader_fxo_precise_11230 = asfloat(r0.zzzz) * (0.5698403f).xxxx;
                    r0.z = asuint((fxo_shader_fxo_precise_11230)).z;
                    precise float4 fxo_shader_fxo_precise_11353 = mad(asfloat(r0.wwww), (0.7548777f).xxxx, asfloat(r0.zzzz));
                    r0.z = asuint((fxo_shader_fxo_precise_11353)).z;
                    precise float4 fxo_shader_fxo_precise_11498 = mad(asfloat(r0.yyyy), (0.41421357f).xxxx, asfloat(r0.zzzz));
                    r0.y = asuint((fxo_shader_fxo_precise_11498)).y;
                    r0.y = asuint((frac(asfloat(r0.yyyy)))).y;
                    precise float4 fxo_shader_fxo_precise_11694 = (-asfloat(r0.yyyy)) + asfloat(r0.xxxx);
                    r0.x = asuint((fxo_shader_fxo_precise_11694)).x;
                    r0.x = asuint((log2(asfloat(r0.xxxx)))).x;
                    precise float4 fxo_shader_fxo_precise_11876 = asfloat(r0.xxxx) * float4(g_visibilityTunnelCompensation, selfIllumLight.x, selfIllumLight.y, selfIllumLight.z).xxxx;
                    r0.x = asuint((fxo_shader_fxo_precise_11876)).x;
                    r0.x = asuint((exp2(asfloat(r0.xxxx)))).x;
                    r0.x = asuint((asfloat((asfloat(r0.xxxx) >= (1e-04f).xxxx) ? 0xffffffffu : 0u))).x;
                    r0.x = (r0.xxxx & (1065353216u).xxxx).x;
                    precise float4 fxo_shader_fxo_precise_12275 = asfloat(r0.xxxx) * asfloat(r3.zzzz);
                    r3.z = asuint((fxo_shader_fxo_precise_12275)).z;
                }
                r0.xyzw = asuint((gradientMap.Sample(SS_FILTER_LINEAR_ADDRESS_CLAMP_shared, asfloat(r3.zwzz).xy).xyzw)).xyzw;
                precise float4 fxo_shader_fxo_precise_12523 = asfloat(r0.xyzx) * v3.xyzx;
                r0.xyz = asuint((fxo_shader_fxo_precise_12523)).xyz;
                precise float4 fxo_shader_fxo_precise_12638 = asfloat(r4.xyzx) * asfloat(r0.xyzx);
                r0.xyz = asuint((fxo_shader_fxo_precise_12638)).xyz;
            }
            else {
                static const float4 fxo_icb_9[4] =
                {
                    asfloat(uint4(1065353216u, 0u, 0u, 0u)),
                    asfloat(uint4(0u, 3212836864u, 1065353216u, 0u)),
                    asfloat(uint4(3212836864u, 0u, 0u, 0u)),
                    asfloat(uint4(0u, 1065353216u, 3212836864u, 0u))
                };
            }
        }
        else {
            if (fxo_selection0 == true) {
                uint4 r4 = 0u;
                static const float4 fxo_icb_10[4] =
                {
                    asfloat(uint4(1065353216u, 0u, 0u, 0u)),
                    asfloat(uint4(0u, 3212836864u, 1065353216u, 0u)),
                    asfloat(uint4(3212836864u, 0u, 0u, 0u)),
                    asfloat(uint4(0u, 1065353216u, 3212836864u, 0u))
                };

                v0.xyzw = input.sv_position0;
                v1.xyzw = input.texcoord0;
                v2.xyzw = input.texcoord1;
                v3.xyzw = input.texcoord2;
                v4.xyzw = input.texcoord3;
                v5.xyzw = input.texcoord4;
                v6.x = input.texcoord5;

                precise float4 fxo_shader_fxo_precise_0 = v5.wwww + (-float4(alphaFadeAmountSoft.x, alphaFadeAmountSoft.y, alphaFadeAmountSoft.z, alphaFadeAmountSoft.w).zzzz);
                r0.x = asuint((fxo_shader_fxo_precise_0)).x;
                precise float4 fxo_shader_fxo_precise_193 = (-float4(alphaFadeAmountSoft.x, alphaFadeAmountSoft.y, alphaFadeAmountSoft.z, alphaFadeAmountSoft.w).zzzz) + float4(alphaFadeAmountSoft.x, alphaFadeAmountSoft.y, alphaFadeAmountSoft.z, alphaFadeAmountSoft.w).yyyy;
                r0.y = asuint((fxo_shader_fxo_precise_193)).y;
                precise float4 fxo_shader_fxo_precise_486 = saturate(asfloat(r0.xxxx) / asfloat(r0.yyyy));
                r0.x = asuint((fxo_shader_fxo_precise_486)).x;
                r0.y = asuint((max(float4(alphaFadeAmountSoft.x, alphaFadeAmountSoft.y, alphaFadeAmountSoft.z, alphaFadeAmountSoft.w).wwww, (1e-04f).xxxx))).y;
                precise float4 fxo_shader_fxo_precise_757 = v0.xxxy * float4(g_screen.x, g_screen.y, g_screen.z, g_screen.w).zzzw;
                r0.zw = asuint((fxo_shader_fxo_precise_757)).zw;
                r1.xyzw = asuint((g_hierarchicalZMap.SampleLevel(SS_FILTER_POINT_ADDRESS_CLAMP_shared, asfloat(r0.zwzz).xy, (0.0f).xxxx.x).xyzw)).xyzw;
                precise float4 fxo_shader_fxo_precise_1048 = mad(abs(asfloat(r1.xxxx)), float4(g_farNearPlane.x, g_farNearPlane.y, g_farNearPlane.z, g_farNearPlane.w).xxxx, (-v5.wwww));
                r1.x = asuint((fxo_shader_fxo_precise_1048)).x;
                precise float4 fxo_shader_fxo_precise_1254 = float4(1.0f, 1.0f, 1.0f, 1.0f) / asfloat(r0.yyyy);
                r0.y = asuint((fxo_shader_fxo_precise_1254)).y;
                precise float4 fxo_shader_fxo_precise_1382 = saturate(asfloat(r0.yyyy) * asfloat(r1.xxxx));
                r0.y = asuint((fxo_shader_fxo_precise_1382)).y;
                r1.xyzw = asuint((phaseMap.Sample(SS_FILTER_AUTO_ADDRESS_AUTO_shared, v1.zwzz.xy).xyzw)).xyzw;
                precise float4 fxo_shader_fxo_precise_1609 = asfloat(r1.yyyy) + (-0.5f).xxxx;
                r1.x = asuint((fxo_shader_fxo_precise_1609)).x;
                precise float4 fxo_shader_fxo_precise_1721 = asfloat(r1.xxxx) + asfloat(r1.xxxx);
                r1.x = asuint((fxo_shader_fxo_precise_1721)).x;
                precise float4 fxo_shader_fxo_precise_1839 = mad(float4(g_time.x, g_time.y, g_time.z, g_time.w).xxxx, float4(distortionFrequency, 0.0f, 0.0f, 0.0f).xxxx, asfloat(r1.xxxx));
                r1.x = asuint((fxo_shader_fxo_precise_1839)).x;
                r1.y = asuint((floor(asfloat(r1.xxxx)))).y;
                precise float4 fxo_shader_fxo_precise_2096 = mad((-float4(distortionFrames.x, distortionFrames.y, distortionFrames.z, distortionFrames.w).xxyx), asfloat(r1.yyyy), v2.xxyx);
                r1.yz = asuint((fxo_shader_fxo_precise_2096)).yz;
                precise float4 fxo_shader_fxo_precise_2307 = asfloat(r1.yyzy) + float4(distortionFrames.x, distortionFrames.y, distortionFrames.z, distortionFrames.w).zzwz;
                r1.yz = asuint((fxo_shader_fxo_precise_2307)).yz;
                precise float4 fxo_shader_fxo_precise_2502 = asfloat(r1.xxxx) + (-0.5f).xxxx;
                r1.w = asuint((fxo_shader_fxo_precise_2502)).w;
                r1.w = asuint((floor(asfloat(r1.wwww)))).w;
                precise float4 fxo_shader_fxo_precise_2662 = mad((-float4(distortionFrames.x, distortionFrames.y, distortionFrames.z, distortionFrames.w).xyxx), asfloat(r1.wwww), v2.xyxx);
                r2.xy = asuint((fxo_shader_fxo_precise_2662)).xy;
                r3.xyzw = asuint((distortionMap.Sample(SS_FILTER_AUTO_ADDRESS_AUTO_shared, asfloat(r1.yzyy).xy).xyzw)).xyzw;
                precise float4 fxo_shader_fxo_precise_2986 = asfloat(r3.xxyx) + float4(0.0f, -0.5f, -0.5f, 0.0f);
                r1.yz = asuint((fxo_shader_fxo_precise_2986)).yz;
                precise float4 fxo_shader_fxo_precise_3118 = asfloat(r1.yyzy) + asfloat(r1.yyzy);
                r1.yz = asuint((fxo_shader_fxo_precise_3118)).yz;
                r2.xyzw = asuint((distortionMap.Sample(SS_FILTER_AUTO_ADDRESS_AUTO_shared, asfloat(r2.xyxx).xy).xyzw)).xyzw;
                precise float4 fxo_shader_fxo_precise_3351 = asfloat(r2.xyxx) + float4(-0.5f, -0.5f, 0.0f, 0.0f);
                r2.xy = asuint((fxo_shader_fxo_precise_3351)).xy;
                precise float4 fxo_shader_fxo_precise_3485 = asfloat(r2.xyxx) + asfloat(r2.xyxx);
                r2.xy = asuint((fxo_shader_fxo_precise_3485)).xy;
                precise float4 fxo_shader_fxo_precise_3605 = mad(asfloat(r1.xxxx), (6.283185f).xxxx, (-1.5707963f).xxxx);
                r1.x = asuint((fxo_shader_fxo_precise_3605)).x;
                r1.x = asuint((sin(asfloat(r1.xxxx)))).x;
                precise float4 fxo_shader_fxo_precise_3781 = asfloat(r1.xxxx) + (1.0f).xxxx;
                r1.x = asuint((fxo_shader_fxo_precise_3781)).x;
                precise float4 fxo_shader_fxo_precise_3894 = asfloat(r1.xxxx) * (0.5f).xxxx;
                r1.w = asuint((fxo_shader_fxo_precise_3894)).w;
                precise float4 fxo_shader_fxo_precise_4007 = mad((-asfloat(r1.xxxx)), (0.5f).xxxx, (1.0f).xxxx);
                r1.x = asuint((fxo_shader_fxo_precise_4007)).x;
                precise float4 fxo_shader_fxo_precise_4140 = asfloat(r1.xxxx) * asfloat(r2.xyxx);
                r2.xy = asuint((fxo_shader_fxo_precise_4140)).xy;
                precise float4 fxo_shader_fxo_precise_4260 = mad(asfloat(r1.yzyy), asfloat(r1.wwww), asfloat(r2.xyxx));
                r1.xy = asuint((fxo_shader_fxo_precise_4260)).xy;
                precise float4 fxo_shader_fxo_precise_4402 = mad(asfloat(r1.xxxy), float4(distortion_UV_Speed_Amount.x, distortion_UV_Speed_Amount.y, distortion_UV_Speed_Amount.z, distortion_UV_Speed_Amount.w).zzzw, v1.xxxy);
                r1.zw = asuint((fxo_shader_fxo_precise_4402)).zw;
                r2.xyzw = asuint((diffuseMap.Sample(SS_FILTER_AUTO_ADDRESS_AUTO_shared, asfloat(r1.zwzz).xy).xyzw)).xyzw;
                r2.xyz = asuint((log2(asfloat(r2.xyzx)))).xyz;
                precise float4 fxo_shader_fxo_precise_4811 = asfloat(r2.xyzx) * float4(g_gammaCorrection.x, g_gammaCorrection.y, g_gammaCorrection.z, g_gammaCorrection.w).xxxx;
                r2.xyz = asuint((fxo_shader_fxo_precise_4811)).xyz;
                r2.xyz = asuint((exp2(asfloat(r2.xyzx)))).xyz;
                precise float4 fxo_shader_fxo_precise_5063 = asfloat(r1.xyxx) * float4(opacity_UV_Distortion_Amount.x, opacity_UV_Distortion_Amount.y, opacity_UV_Distortion_Amount.z, opacity_UV_Distortion_Amount.w).xyxx;
                r1.xy = asuint((fxo_shader_fxo_precise_5063)).xy;
                precise float4 fxo_shader_fxo_precise_5306 = mad(asfloat(r1.xyxx), float4(opacity_UV_Speed_Scale.x, opacity_UV_Speed_Scale.y, opacity_UV_Speed_Scale.z, opacity_UV_Speed_Scale.w).zwzz, v2.zwzz);
                r1.xy = asuint((fxo_shader_fxo_precise_5306)).xy;
                r1.xyzw = asuint((opacityMap.Sample(SS_FILTER_AUTO_ADDRESS_AUTO_shared, asfloat(r1.xyxx).xy).xyzw)).xyzw;
                r3.x = asuint((v6.xxxx)).x;
                r3.y = asuint(((0.5f).xxxx)).y;
                r3.xyzw = asuint((tex2D(rampFreshnelMapSampler, asfloat(r3.xyxx).xy).xyzw)).xyzw;
                precise float4 fxo_shader_fxo_precise_5802 = saturate(asfloat(r0.xxxx) + float4(alphaFadeAmountSoft.x, alphaFadeAmountSoft.y, alphaFadeAmountSoft.z, alphaFadeAmountSoft.w).xxxx);
                r0.x = asuint((fxo_shader_fxo_precise_5802)).x;
                precise float4 fxo_shader_fxo_precise_6017 = asfloat(r0.xxxx) * v3.wwww;
                r0.x = asuint((fxo_shader_fxo_precise_6017)).x;
                precise float4 fxo_shader_fxo_precise_6126 = asfloat(r0.yyyy) * asfloat(r0.xxxx);
                r0.x = asuint((fxo_shader_fxo_precise_6126)).x;
                precise float4 fxo_shader_fxo_precise_6244 = asfloat(r1.yyyy) * asfloat(r0.xxxx);
                r0.x = asuint((fxo_shader_fxo_precise_6244)).x;
                precise float4 fxo_shader_fxo_precise_6362 = asfloat(r2.wwww) * asfloat(r0.xxxx);
                r0.x = asuint((fxo_shader_fxo_precise_6362)).x;
                precise float4 fxo_shader_fxo_precise_6480 = asfloat(r3.wwww) * asfloat(r0.xxxx);
                r0.x = asuint((fxo_shader_fxo_precise_6480)).x;
                r0.y = asuint((asfloat((asint(float4(asfloat((g_enableVisTunnel) ? 0xffffffffu : 0u), overTerrainHeight, 0.0f, 0.0f).xxxx) != asint((0.0f).xxxx)) ? 0xffffffffu : 0u))).y;
                r1.x = asuint((asfloat((asint(float4(g_visTunnelObjectsParams.opacityPower, g_visTunnelObjectsParams.maxAspectRatio, g_visTunnelObjectsParams.minimumFade, asfloat(g_visTunnelObjectsParams.enabled)).wwww) != asint((0.0f).xxxx)) ? 0xffffffffu : 0u))).x;
                r0.y = (r0.yyyy & r1.xxxx).y;
                if (asuint((asfloat(r0.yyyy)).x) != 0u) {
                    precise float4 fxo_shader_fxo_precise_7109 = v5.xyzx + (-float4(g_lodCameraPos.x, g_lodCameraPos.y, g_lodCameraPos.z, g_lodCameraPos.w).xyzx);
                    r1.xyz = asuint((fxo_shader_fxo_precise_7109)).xyz;
                    r0.y = asuint((dot(asfloat(r1.xyzx).xyz, asfloat(r1.xyzx).xyz).xxxx)).y;
                    r0.y = asuint((sqrt(asfloat(r0.yyyy)))).y;
                    precise float4 fxo_shader_fxo_precise_7432 = asfloat(r0.yyyy) * float4(g_lodCameraPos.x, g_lodCameraPos.y, g_lodCameraPos.z, g_lodCameraPos.w).wwww;
                    r0.y = asuint((fxo_shader_fxo_precise_7432)).y;
                    precise float4 fxo_shader_fxo_precise_7625 = saturate(asfloat(r0.yyyy) / float4(g_visTunnelObjectsParams.workingDistance, g_visTunnelObjectsParams.screenSpaceFactor, g_visTunnelObjectsParams.nearConeRadius, g_visTunnelObjectsParams.farConeRadius).xxxx);
                    r0.y = asuint((fxo_shader_fxo_precise_7625)).y;
                    precise float4 fxo_shader_fxo_precise_7923 = float4(g_screen.x, g_screen.y, g_screen.z, g_screen.w).wwww * float4(g_screen.x, g_screen.y, g_screen.z, g_screen.w).xxxx;
                    r1.x = asuint((fxo_shader_fxo_precise_7923)).x;
                    precise float4 fxo_shader_fxo_precise_8135 = asfloat(r0.zzzw) / float4(g_DRRParams.x, g_DRRParams.y, g_DRRParams.z, g_DRRParams.w).xxxy;
                    r0.zw = asuint((fxo_shader_fxo_precise_8135)).zw;
                    precise float4 fxo_shader_fxo_precise_8318 = asfloat(r0.zzzw) + float4(0.0f, 0.0f, -0.5f, -0.5f);
                    r0.zw = asuint((fxo_shader_fxo_precise_8318)).zw;
                    precise float4 fxo_shader_fxo_precise_8460 = (-asfloat(r0.yyyy)) + (1.0f).xxxx;
                    r1.y = asuint((fxo_shader_fxo_precise_8460)).y;
                    r1.y = asuint((log2(asfloat(r1.yyyy)))).y;
                    precise float4 fxo_shader_fxo_precise_8635 = asfloat(r1.yyyy) * float4(g_visTunnelObjectsParams.opacityPower, g_visTunnelObjectsParams.maxAspectRatio, g_visTunnelObjectsParams.minimumFade, asfloat(g_visTunnelObjectsParams.enabled)).xxxx;
                    r1.y = asuint((fxo_shader_fxo_precise_8635)).y;
                    r1.y = asuint((exp2(asfloat(r1.yyyy)))).y;
                    precise float4 fxo_shader_fxo_precise_8968 = mad(asfloat(r1.yyyy), float4(g_visTunnelObjectsParams.workingDistance, g_visTunnelObjectsParams.screenSpaceFactor, g_visTunnelObjectsParams.nearConeRadius, g_visTunnelObjectsParams.farConeRadius).zzzz, float4(g_visTunnelObjectsParams.workingDistance, g_visTunnelObjectsParams.screenSpaceFactor, g_visTunnelObjectsParams.nearConeRadius, g_visTunnelObjectsParams.farConeRadius).wwww);
                    r1.y = asuint((fxo_shader_fxo_precise_8968)).y;
                    precise float4 fxo_shader_fxo_precise_9440 = asfloat(r0.zzwz) / asfloat(r1.yyyy);
                    r4.yz = asuint((fxo_shader_fxo_precise_9440)).yz;
                    r0.z = asuint((min(asfloat(r1.xxxx), float4(g_visTunnelObjectsParams.opacityPower, g_visTunnelObjectsParams.maxAspectRatio, g_visTunnelObjectsParams.minimumFade, asfloat(g_visTunnelObjectsParams.enabled)).yyyy))).z;
                    precise float4 fxo_shader_fxo_precise_9792 = asfloat(r0.zzzz) * asfloat(r4.yyyy);
                    r4.x = asuint((fxo_shader_fxo_precise_9792)).x;
                    precise float4 fxo_shader_fxo_precise_9918 = asfloat(r4.xxxz) + float4(0.0f, 0.0f, 0.5f, 0.5f);
                    r0.zw = asuint((fxo_shader_fxo_precise_9918)).zw;
                    r1.xyzw = asuint((tex2D(g_visTunnelObjectsSampler, asfloat(r0.zwzz).xy).xyzw)).xyzw;
                    r0.z = asuint((log2(asfloat(r1.wwww)))).z;
                    precise float4 fxo_shader_fxo_precise_10204 = asfloat(r0.zzzz) * float4(g_visTunnelObjectsParams.workingDistance, g_visTunnelObjectsParams.screenSpaceFactor, g_visTunnelObjectsParams.nearConeRadius, g_visTunnelObjectsParams.farConeRadius).yyyy;
                    r0.z = asuint((fxo_shader_fxo_precise_10204)).z;
                    r0.z = asuint((exp2(asfloat(r0.zzzz)))).z;
                    r0.z = asuint((min(asfloat(r0.zzzz), (1.0f).xxxx))).z;
                    r0.w = asuint((max(float4(g_visTunnelObjectsParams.opacityPower, g_visTunnelObjectsParams.maxAspectRatio, g_visTunnelObjectsParams.minimumFade, asfloat(g_visTunnelObjectsParams.enabled)).zzzz, (0.1f).xxxx))).w;
                    r0.z = asuint((max(asfloat(r0.wwww), asfloat(r0.zzzz)))).z;
                    r0.y = asuint((max(asfloat(r0.yyyy), asfloat(r0.zzzz)))).y;
                    precise float4 fxo_shader_fxo_precise_10963 = float4(g_time.x, g_time.y, g_time.z, g_time.w).zzzz * float4(g_TAAParams2.x, g_TAAParams2.y, g_TAAParams2.z, g_TAAParams2.w).yyyy;
                    r0.z = asuint((fxo_shader_fxo_precise_10963)).z;
                    r0.w = asuint((asfloat(uint4(asfloat(r0.zzzz))))).w;
                    r0.w = (r0.wwww & (3u).xxxx).w;
                    r1.x = asuint((dot(fxo_icb_10[asuint((asfloat(r0.wwww)).x)].xyxx.xy, v0.xyxx.xy).xxxx)).x;
                    r0.w = asuint((dot(fxo_icb_10[asuint((asfloat(r0.wwww)).x)].zxzz.xy, v0.xyxx.xy).xxxx)).w;
                    precise float4 fxo_shader_fxo_precise_11484 = asfloat(r0.wwww) * (0.5698403f).xxxx;
                    r0.w = asuint((fxo_shader_fxo_precise_11484)).w;
                    precise float4 fxo_shader_fxo_precise_11607 = mad(asfloat(r1.xxxx), (0.7548777f).xxxx, asfloat(r0.wwww));
                    r0.w = asuint((fxo_shader_fxo_precise_11607)).w;
                    precise float4 fxo_shader_fxo_precise_11752 = mad(asfloat(r0.zzzz), (0.41421357f).xxxx, asfloat(r0.wwww));
                    r0.z = asuint((fxo_shader_fxo_precise_11752)).z;
                    r0.z = asuint((frac(asfloat(r0.zzzz)))).z;
                    precise float4 fxo_shader_fxo_precise_11948 = (-asfloat(r0.zzzz)) + asfloat(r0.yyyy);
                    r0.y = asuint((fxo_shader_fxo_precise_11948)).y;
                    r0.y = asuint((log2(asfloat(r0.yyyy)))).y;
                    precise float4 fxo_shader_fxo_precise_12130 = asfloat(r0.yyyy) * float4(g_visibilityTunnelCompensation, selfIllumLight.x, selfIllumLight.y, selfIllumLight.z).xxxx;
                    r0.y = asuint((fxo_shader_fxo_precise_12130)).y;
                    r0.y = asuint((exp2(asfloat(r0.yyyy)))).y;
                    r0.y = asuint((asfloat((asfloat(r0.yyyy) >= (1e-04f).xxxx) ? 0xffffffffu : 0u))).y;
                    r0.y = (r0.yyyy & (1065353216u).xxxx).y;
                    precise float4 fxo_shader_fxo_precise_12529 = asfloat(r0.yyyy) * asfloat(r0.xxxx);
                    o0.w = (fxo_shader_fxo_precise_12529).w;
                }
                else {
                    o0.w = (asfloat(r0.xxxx)).w;
                }
            }
            else {
                static const float4 fxo_icb_11[4] =
                {
                    asfloat(uint4(1065353216u, 0u, 0u, 0u)),
                    asfloat(uint4(0u, 3212836864u, 1065353216u, 0u)),
                    asfloat(uint4(3212836864u, 0u, 0u, 0u)),
                    asfloat(uint4(0u, 1065353216u, 3212836864u, 0u))
                };
            }
        }
    }
    else {
        if (fxo_selection1 == true) {
            if (fxo_selection0 == true) {
                static const float4 fxo_icb_12[4] =
                {
                    asfloat(uint4(1065353216u, 0u, 0u, 0u)),
                    asfloat(uint4(0u, 3212836864u, 1065353216u, 0u)),
                    asfloat(uint4(3212836864u, 0u, 0u, 0u)),
                    asfloat(uint4(0u, 1065353216u, 3212836864u, 0u))
                };
            }
            else {
                static const float4 fxo_icb_13[4] =
                {
                    asfloat(uint4(1065353216u, 0u, 0u, 0u)),
                    asfloat(uint4(0u, 3212836864u, 1065353216u, 0u)),
                    asfloat(uint4(3212836864u, 0u, 0u, 0u)),
                    asfloat(uint4(0u, 1065353216u, 3212836864u, 0u))
                };
            }
        }
        else {
            if (fxo_selection0 == true) {
                static const float4 fxo_icb_14[4] =
                {
                    asfloat(uint4(1065353216u, 0u, 0u, 0u)),
                    asfloat(uint4(0u, 3212836864u, 1065353216u, 0u)),
                    asfloat(uint4(3212836864u, 0u, 0u, 0u)),
                    asfloat(uint4(0u, 1065353216u, 3212836864u, 0u))
                };
            }
            else {
                static const float4 fxo_icb_15[4] =
                {
                    asfloat(uint4(1065353216u, 0u, 0u, 0u)),
                    asfloat(uint4(0u, 3212836864u, 1065353216u, 0u)),
                    asfloat(uint4(3212836864u, 0u, 0u, 0u)),
                    asfloat(uint4(0u, 1065353216u, 3212836864u, 0u))
                };
            }
        }
    }
    if (fxo_selection2 == true) {
        if (fxo_selection1 == true) {
            if (fxo_selection0 == false) {

                v0.xyzw = input.sv_position0;
                v1.xyzw = input.texcoord0;
                v2.xyzw = input.texcoord1;
                v3.xyzw = input.texcoord2;
                v4.xyzw = input.texcoord3;
                v5.xyzw = input.texcoord4;
                v6.x = input.texcoord5;

                precise float4 fxo_shader_fxo_precise_0 = v5.wwww + (-float4(alphaFadeAmountSoft.x, alphaFadeAmountSoft.y, alphaFadeAmountSoft.z, alphaFadeAmountSoft.w).zzzz);
                r0.x = asuint((fxo_shader_fxo_precise_0)).x;
                precise float4 fxo_shader_fxo_precise_193 = (-float4(alphaFadeAmountSoft.x, alphaFadeAmountSoft.y, alphaFadeAmountSoft.z, alphaFadeAmountSoft.w).zzzz) + float4(alphaFadeAmountSoft.x, alphaFadeAmountSoft.y, alphaFadeAmountSoft.z, alphaFadeAmountSoft.w).yyyy;
                r0.y = asuint((fxo_shader_fxo_precise_193)).y;
                precise float4 fxo_shader_fxo_precise_486 = saturate(asfloat(r0.xxxx) / asfloat(r0.yyyy));
                r0.x = asuint((fxo_shader_fxo_precise_486)).x;
                r0.y = asuint((max(float4(alphaFadeAmountSoft.x, alphaFadeAmountSoft.y, alphaFadeAmountSoft.z, alphaFadeAmountSoft.w).wwww, (1e-04f).xxxx))).y;
                precise float4 fxo_shader_fxo_precise_757 = v0.xxxy * float4(g_screen.x, g_screen.y, g_screen.z, g_screen.w).zzzw;
                r0.zw = asuint((fxo_shader_fxo_precise_757)).zw;
                r1.xyzw = asuint((g_hierarchicalZMap.SampleLevel(SS_FILTER_POINT_ADDRESS_CLAMP_shared, asfloat(r0.zwzz).xy, (0.0f).xxxx.x).xyzw)).xyzw;
                precise float4 fxo_shader_fxo_precise_1048 = mad(abs(asfloat(r1.xxxx)), float4(g_farNearPlane.x, g_farNearPlane.y, g_farNearPlane.z, g_farNearPlane.w).xxxx, (-v5.wwww));
                r1.x = asuint((fxo_shader_fxo_precise_1048)).x;
                precise float4 fxo_shader_fxo_precise_1254 = float4(1.0f, 1.0f, 1.0f, 1.0f) / asfloat(r0.yyyy);
                r0.y = asuint((fxo_shader_fxo_precise_1254)).y;
                precise float4 fxo_shader_fxo_precise_1382 = saturate(asfloat(r0.yyyy) * asfloat(r1.xxxx));
                r0.y = asuint((fxo_shader_fxo_precise_1382)).y;
                r1.xyzw = asuint((phaseMap.Sample(SS_FILTER_AUTO_ADDRESS_AUTO_shared, v1.zwzz.xy).xyzw)).xyzw;
                precise float4 fxo_shader_fxo_precise_1609 = asfloat(r1.yyyy) + (-0.5f).xxxx;
                r1.x = asuint((fxo_shader_fxo_precise_1609)).x;
                precise float4 fxo_shader_fxo_precise_1721 = asfloat(r1.xxxx) + asfloat(r1.xxxx);
                r1.x = asuint((fxo_shader_fxo_precise_1721)).x;
                precise float4 fxo_shader_fxo_precise_1839 = mad(float4(g_time.x, g_time.y, g_time.z, g_time.w).xxxx, float4(distortionFrequency, 0.0f, 0.0f, 0.0f).xxxx, asfloat(r1.xxxx));
                r1.x = asuint((fxo_shader_fxo_precise_1839)).x;
                r1.y = asuint((floor(asfloat(r1.xxxx)))).y;
                precise float4 fxo_shader_fxo_precise_2096 = mad((-float4(distortionFrames.x, distortionFrames.y, distortionFrames.z, distortionFrames.w).xxyx), asfloat(r1.yyyy), v2.xxyx);
                r1.yz = asuint((fxo_shader_fxo_precise_2096)).yz;
                precise float4 fxo_shader_fxo_precise_2307 = asfloat(r1.yyzy) + float4(distortionFrames.x, distortionFrames.y, distortionFrames.z, distortionFrames.w).zzwz;
                r1.yz = asuint((fxo_shader_fxo_precise_2307)).yz;
                precise float4 fxo_shader_fxo_precise_2502 = asfloat(r1.xxxx) + (-0.5f).xxxx;
                r1.w = asuint((fxo_shader_fxo_precise_2502)).w;
                r1.w = asuint((floor(asfloat(r1.wwww)))).w;
                precise float4 fxo_shader_fxo_precise_2662 = mad((-float4(distortionFrames.x, distortionFrames.y, distortionFrames.z, distortionFrames.w).xyxx), asfloat(r1.wwww), v2.xyxx);
                r2.xy = asuint((fxo_shader_fxo_precise_2662)).xy;
                r3.xyzw = asuint((distortionMap.Sample(SS_FILTER_AUTO_ADDRESS_AUTO_shared, asfloat(r1.yzyy).xy).xyzw)).xyzw;
                precise float4 fxo_shader_fxo_precise_2986 = asfloat(r3.xxyx) + float4(0.0f, -0.5f, -0.5f, 0.0f);
                r1.yz = asuint((fxo_shader_fxo_precise_2986)).yz;
                precise float4 fxo_shader_fxo_precise_3118 = asfloat(r1.yyzy) + asfloat(r1.yyzy);
                r1.yz = asuint((fxo_shader_fxo_precise_3118)).yz;
                r2.xyzw = asuint((distortionMap.Sample(SS_FILTER_AUTO_ADDRESS_AUTO_shared, asfloat(r2.xyxx).xy).xyzw)).xyzw;
                precise float4 fxo_shader_fxo_precise_3351 = asfloat(r2.xyxx) + float4(-0.5f, -0.5f, 0.0f, 0.0f);
                r2.xy = asuint((fxo_shader_fxo_precise_3351)).xy;
                precise float4 fxo_shader_fxo_precise_3485 = asfloat(r2.xyxx) + asfloat(r2.xyxx);
                r2.xy = asuint((fxo_shader_fxo_precise_3485)).xy;
                precise float4 fxo_shader_fxo_precise_3605 = mad(asfloat(r1.xxxx), (6.283185f).xxxx, (-1.5707963f).xxxx);
                r1.x = asuint((fxo_shader_fxo_precise_3605)).x;
                r1.x = asuint((sin(asfloat(r1.xxxx)))).x;
                precise float4 fxo_shader_fxo_precise_3781 = asfloat(r1.xxxx) + (1.0f).xxxx;
                r1.x = asuint((fxo_shader_fxo_precise_3781)).x;
                precise float4 fxo_shader_fxo_precise_3894 = asfloat(r1.xxxx) * (0.5f).xxxx;
                r1.w = asuint((fxo_shader_fxo_precise_3894)).w;
                precise float4 fxo_shader_fxo_precise_4007 = mad((-asfloat(r1.xxxx)), (0.5f).xxxx, (1.0f).xxxx);
                r1.x = asuint((fxo_shader_fxo_precise_4007)).x;
                precise float4 fxo_shader_fxo_precise_4140 = asfloat(r1.xxxx) * asfloat(r2.xyxx);
                r2.xy = asuint((fxo_shader_fxo_precise_4140)).xy;
                precise float4 fxo_shader_fxo_precise_4260 = mad(asfloat(r1.yzyy), asfloat(r1.wwww), asfloat(r2.xyxx));
                r1.xy = asuint((fxo_shader_fxo_precise_4260)).xy;
                precise float4 fxo_shader_fxo_precise_4402 = mad(asfloat(r1.xxxy), float4(distortion_UV_Speed_Amount.x, distortion_UV_Speed_Amount.y, distortion_UV_Speed_Amount.z, distortion_UV_Speed_Amount.w).zzzw, v1.xxxy);
                r1.zw = asuint((fxo_shader_fxo_precise_4402)).zw;
                r2.xyzw = asuint((diffuseMap.Sample(SS_FILTER_AUTO_ADDRESS_AUTO_shared, asfloat(r1.zwzz).xy).xyzw)).xyzw;
                precise float4 fxo_shader_fxo_precise_4760 = asfloat(r1.xyxx) * float4(opacity_UV_Distortion_Amount.x, opacity_UV_Distortion_Amount.y, opacity_UV_Distortion_Amount.z, opacity_UV_Distortion_Amount.w).xyxx;
                r1.xy = asuint((fxo_shader_fxo_precise_4760)).xy;
                precise float4 fxo_shader_fxo_precise_5003 = mad(asfloat(r1.xyxx), float4(opacity_UV_Speed_Scale.x, opacity_UV_Speed_Scale.y, opacity_UV_Speed_Scale.z, opacity_UV_Speed_Scale.w).zwzz, v2.zwzz);
                r1.xy = asuint((fxo_shader_fxo_precise_5003)).xy;
                r1.xyzw = asuint((opacityMap.Sample(SS_FILTER_AUTO_ADDRESS_AUTO_shared, asfloat(r1.xyxx).xy).xyzw)).xyzw;
                precise float4 fxo_shader_fxo_precise_5345 = saturate(asfloat(r0.xxxx) + float4(alphaFadeAmountSoft.x, alphaFadeAmountSoft.y, alphaFadeAmountSoft.z, alphaFadeAmountSoft.w).xxxx);
                r0.x = asuint((fxo_shader_fxo_precise_5345)).x;
                precise float4 fxo_shader_fxo_precise_5560 = asfloat(r0.xxxx) * v3.wwww;
                r0.x = asuint((fxo_shader_fxo_precise_5560)).x;
                precise float4 fxo_shader_fxo_precise_5669 = asfloat(r0.yyyy) * asfloat(r0.xxxx);
                r0.x = asuint((fxo_shader_fxo_precise_5669)).x;
                precise float4 fxo_shader_fxo_precise_5787 = asfloat(r1.yyyy) * asfloat(r0.xxxx);
                r0.x = asuint((fxo_shader_fxo_precise_5787)).x;
                precise float4 fxo_shader_fxo_precise_5905 = asfloat(r2.wwww) * asfloat(r0.xxxx);
                r0.x = asuint((fxo_shader_fxo_precise_5905)).x;
                r1.x = asuint((asfloat((asint(float4(asfloat((g_enableVisTunnel) ? 0xffffffffu : 0u), overTerrainHeight, 0.0f, 0.0f).xxxx) != asint((0.0f).xxxx)) ? 0xffffffffu : 0u))).x;
                r1.y = asuint((asfloat((asint(float4(g_visTunnelObjectsParams.opacityPower, g_visTunnelObjectsParams.maxAspectRatio, g_visTunnelObjectsParams.minimumFade, asfloat(g_visTunnelObjectsParams.enabled)).wwww) != asint((0.0f).xxxx)) ? 0xffffffffu : 0u))).y;
                r1.x = (r1.yyyy & r1.xxxx).x;
                if (asuint((asfloat(r1.xxxx)).x) != 0u) {
                    precise float4 fxo_shader_fxo_precise_6534 = v5.xyzx + (-float4(g_lodCameraPos.x, g_lodCameraPos.y, g_lodCameraPos.z, g_lodCameraPos.w).xyzx);
                    r1.xyz = asuint((fxo_shader_fxo_precise_6534)).xyz;
                    r1.x = asuint((dot(asfloat(r1.xyzx).xyz, asfloat(r1.xyzx).xyz).xxxx)).x;
                    r1.x = asuint((sqrt(asfloat(r1.xxxx)))).x;
                    precise float4 fxo_shader_fxo_precise_6857 = asfloat(r1.xxxx) * float4(g_lodCameraPos.x, g_lodCameraPos.y, g_lodCameraPos.z, g_lodCameraPos.w).wwww;
                    r1.x = asuint((fxo_shader_fxo_precise_6857)).x;
                    precise float4 fxo_shader_fxo_precise_7050 = saturate(asfloat(r1.xxxx) / float4(g_visTunnelObjectsParams.workingDistance, g_visTunnelObjectsParams.screenSpaceFactor, g_visTunnelObjectsParams.nearConeRadius, g_visTunnelObjectsParams.farConeRadius).xxxx);
                    r1.x = asuint((fxo_shader_fxo_precise_7050)).x;
                    precise float4 fxo_shader_fxo_precise_7348 = float4(g_screen.x, g_screen.y, g_screen.z, g_screen.w).wwww * float4(g_screen.x, g_screen.y, g_screen.z, g_screen.w).xxxx;
                    r1.y = asuint((fxo_shader_fxo_precise_7348)).y;
                    precise float4 fxo_shader_fxo_precise_7560 = asfloat(r0.zzzw) / float4(g_DRRParams.x, g_DRRParams.y, g_DRRParams.z, g_DRRParams.w).xxxy;
                    r0.zw = asuint((fxo_shader_fxo_precise_7560)).zw;
                    precise float4 fxo_shader_fxo_precise_7743 = asfloat(r0.zzzw) + float4(0.0f, 0.0f, -0.5f, -0.5f);
                    r0.zw = asuint((fxo_shader_fxo_precise_7743)).zw;
                    precise float4 fxo_shader_fxo_precise_7885 = (-asfloat(r1.xxxx)) + (1.0f).xxxx;
                    r1.z = asuint((fxo_shader_fxo_precise_7885)).z;
                    r1.z = asuint((log2(asfloat(r1.zzzz)))).z;
                    precise float4 fxo_shader_fxo_precise_8060 = asfloat(r1.zzzz) * float4(g_visTunnelObjectsParams.opacityPower, g_visTunnelObjectsParams.maxAspectRatio, g_visTunnelObjectsParams.minimumFade, asfloat(g_visTunnelObjectsParams.enabled)).xxxx;
                    r1.z = asuint((fxo_shader_fxo_precise_8060)).z;
                    r1.z = asuint((exp2(asfloat(r1.zzzz)))).z;
                    precise float4 fxo_shader_fxo_precise_8393 = mad(asfloat(r1.zzzz), float4(g_visTunnelObjectsParams.workingDistance, g_visTunnelObjectsParams.screenSpaceFactor, g_visTunnelObjectsParams.nearConeRadius, g_visTunnelObjectsParams.farConeRadius).zzzz, float4(g_visTunnelObjectsParams.workingDistance, g_visTunnelObjectsParams.screenSpaceFactor, g_visTunnelObjectsParams.nearConeRadius, g_visTunnelObjectsParams.farConeRadius).wwww);
                    r1.z = asuint((fxo_shader_fxo_precise_8393)).z;
                    precise float4 fxo_shader_fxo_precise_8865 = asfloat(r0.zzwz) / asfloat(r1.zzzz);
                    r2.yz = asuint((fxo_shader_fxo_precise_8865)).yz;
                    r0.z = asuint((min(asfloat(r1.yyyy), float4(g_visTunnelObjectsParams.opacityPower, g_visTunnelObjectsParams.maxAspectRatio, g_visTunnelObjectsParams.minimumFade, asfloat(g_visTunnelObjectsParams.enabled)).yyyy))).z;
                    precise float4 fxo_shader_fxo_precise_9217 = asfloat(r0.zzzz) * asfloat(r2.yyyy);
                    r2.x = asuint((fxo_shader_fxo_precise_9217)).x;
                    precise float4 fxo_shader_fxo_precise_9343 = asfloat(r2.xxxz) + float4(0.0f, 0.0f, 0.5f, 0.5f);
                    r0.zw = asuint((fxo_shader_fxo_precise_9343)).zw;
                    r2.xyzw = asuint((tex2D(g_visTunnelObjectsSampler, asfloat(r0.zwzz).xy).xyzw)).xyzw;
                    r0.z = asuint((log2(asfloat(r2.wwww)))).z;
                    precise float4 fxo_shader_fxo_precise_9629 = asfloat(r0.zzzz) * float4(g_visTunnelObjectsParams.workingDistance, g_visTunnelObjectsParams.screenSpaceFactor, g_visTunnelObjectsParams.nearConeRadius, g_visTunnelObjectsParams.farConeRadius).yyyy;
                    r0.z = asuint((fxo_shader_fxo_precise_9629)).z;
                    r0.z = asuint((exp2(asfloat(r0.zzzz)))).z;
                    r0.z = asuint((min(asfloat(r0.zzzz), (1.0f).xxxx))).z;
                    r0.w = asuint((max(float4(g_visTunnelObjectsParams.opacityPower, g_visTunnelObjectsParams.maxAspectRatio, g_visTunnelObjectsParams.minimumFade, asfloat(g_visTunnelObjectsParams.enabled)).zzzz, (0.1f).xxxx))).w;
                    r0.z = asuint((max(asfloat(r0.wwww), asfloat(r0.zzzz)))).z;
                    r0.z = asuint((max(asfloat(r1.xxxx), asfloat(r0.zzzz)))).z;
                    precise float4 fxo_shader_fxo_precise_10386 = float4(g_time.x, g_time.y, g_time.z, g_time.w).zzzz * float4(g_TAAParams2.x, g_TAAParams2.y, g_TAAParams2.z, g_TAAParams2.w).yyyy;
                    r0.w = asuint((fxo_shader_fxo_precise_10386)).w;
                    r1.x = asuint((asfloat(uint4(asfloat(r0.wwww))))).x;
                    r1.x = (r1.xxxx & (3u).xxxx).x;
                    r1.y = asuint((dot(fxo_icb_9[asuint((asfloat(r1.xxxx)).x)].xyxx.xy, v0.xyxx.xy).xxxx)).y;
                    r1.x = asuint((dot(fxo_icb_9[asuint((asfloat(r1.xxxx)).x)].zxzz.xy, v0.xyxx.xy).xxxx)).x;
                    precise float4 fxo_shader_fxo_precise_10905 = asfloat(r1.xxxx) * (0.5698403f).xxxx;
                    r1.x = asuint((fxo_shader_fxo_precise_10905)).x;
                    precise float4 fxo_shader_fxo_precise_11028 = mad(asfloat(r1.yyyy), (0.7548777f).xxxx, asfloat(r1.xxxx));
                    r1.x = asuint((fxo_shader_fxo_precise_11028)).x;
                    precise float4 fxo_shader_fxo_precise_11173 = mad(asfloat(r0.wwww), (0.41421357f).xxxx, asfloat(r1.xxxx));
                    r0.w = asuint((fxo_shader_fxo_precise_11173)).w;
                    r0.w = asuint((frac(asfloat(r0.wwww)))).w;
                    precise float4 fxo_shader_fxo_precise_11369 = (-asfloat(r0.wwww)) + asfloat(r0.zzzz);
                    r0.z = asuint((fxo_shader_fxo_precise_11369)).z;
                    r0.z = asuint((log2(asfloat(r0.zzzz)))).z;
                    precise float4 fxo_shader_fxo_precise_11551 = asfloat(r0.zzzz) * float4(g_visibilityTunnelCompensation, selfIllumLight.x, selfIllumLight.y, selfIllumLight.z).xxxx;
                    r0.z = asuint((fxo_shader_fxo_precise_11551)).z;
                    r0.z = asuint((exp2(asfloat(r0.zzzz)))).z;
                    r0.z = asuint((asfloat((asfloat(r0.zzzz) >= (1e-04f).xxxx) ? 0xffffffffu : 0u))).z;
                    r0.z = (r0.zzzz & (1065353216u).xxxx).z;
                    precise float4 fxo_shader_fxo_precise_11950 = asfloat(r0.zzzz) * asfloat(r0.xxxx);
                    r0.x = asuint((fxo_shader_fxo_precise_11950)).x;
                }
                r0.y = asuint(((0.5f).xxxx)).y;
                r0.xyzw = asuint((tex2D(gradientMapSampler, asfloat(r0.xyxx).xy).xyzw)).xyzw;
                precise float4 fxo_shader_fxo_precise_12202 = asfloat(r0.xyzx) * v3.xyzx;
                r0.xyz = asuint((fxo_shader_fxo_precise_12202)).xyz;
            }
        }
        else {
            if (fxo_selection0 == true) {
                precise float4 fxo_shader_fxo_precise_12709 = asfloat(r2.xyzx) * v3.xyzx;
                r0.xyz = asuint((fxo_shader_fxo_precise_12709)).xyz;
                precise float4 fxo_shader_fxo_precise_12824 = asfloat(r3.xyzx) * asfloat(r0.xyzx);
                r0.xyz = asuint((fxo_shader_fxo_precise_12824)).xyz;
            }
            else {

                v0.xyzw = input.sv_position0;
                v1.xyzw = input.texcoord0;
                v2.xyzw = input.texcoord1;
                v3.xyzw = input.texcoord2;
                v4.xyzw = input.texcoord3;
                v5.xyzw = input.texcoord4;
                v6.x = input.texcoord5;

                precise float4 fxo_shader_fxo_precise_0 = v5.wwww + (-float4(alphaFadeAmountSoft.x, alphaFadeAmountSoft.y, alphaFadeAmountSoft.z, alphaFadeAmountSoft.w).zzzz);
                r0.x = asuint((fxo_shader_fxo_precise_0)).x;
                precise float4 fxo_shader_fxo_precise_193 = (-float4(alphaFadeAmountSoft.x, alphaFadeAmountSoft.y, alphaFadeAmountSoft.z, alphaFadeAmountSoft.w).zzzz) + float4(alphaFadeAmountSoft.x, alphaFadeAmountSoft.y, alphaFadeAmountSoft.z, alphaFadeAmountSoft.w).yyyy;
                r0.y = asuint((fxo_shader_fxo_precise_193)).y;
                precise float4 fxo_shader_fxo_precise_486 = saturate(asfloat(r0.xxxx) / asfloat(r0.yyyy));
                r0.x = asuint((fxo_shader_fxo_precise_486)).x;
                r0.y = asuint((max(float4(alphaFadeAmountSoft.x, alphaFadeAmountSoft.y, alphaFadeAmountSoft.z, alphaFadeAmountSoft.w).wwww, (1e-04f).xxxx))).y;
                precise float4 fxo_shader_fxo_precise_757 = v0.xxxy * float4(g_screen.x, g_screen.y, g_screen.z, g_screen.w).zzzw;
                r0.zw = asuint((fxo_shader_fxo_precise_757)).zw;
                r1.xyzw = asuint((g_hierarchicalZMap.SampleLevel(SS_FILTER_POINT_ADDRESS_CLAMP_shared, asfloat(r0.zwzz).xy, (0.0f).xxxx.x).xyzw)).xyzw;
                precise float4 fxo_shader_fxo_precise_1048 = mad(abs(asfloat(r1.xxxx)), float4(g_farNearPlane.x, g_farNearPlane.y, g_farNearPlane.z, g_farNearPlane.w).xxxx, (-v5.wwww));
                r1.x = asuint((fxo_shader_fxo_precise_1048)).x;
                precise float4 fxo_shader_fxo_precise_1254 = float4(1.0f, 1.0f, 1.0f, 1.0f) / asfloat(r0.yyyy);
                r0.y = asuint((fxo_shader_fxo_precise_1254)).y;
                precise float4 fxo_shader_fxo_precise_1382 = saturate(asfloat(r0.yyyy) * asfloat(r1.xxxx));
                r0.y = asuint((fxo_shader_fxo_precise_1382)).y;
                r1.xyzw = asuint((phaseMap.Sample(SS_FILTER_AUTO_ADDRESS_AUTO_shared, v1.zwzz.xy).xyzw)).xyzw;
                precise float4 fxo_shader_fxo_precise_1609 = asfloat(r1.yyyy) + (-0.5f).xxxx;
                r1.x = asuint((fxo_shader_fxo_precise_1609)).x;
                precise float4 fxo_shader_fxo_precise_1721 = asfloat(r1.xxxx) + asfloat(r1.xxxx);
                r1.x = asuint((fxo_shader_fxo_precise_1721)).x;
                precise float4 fxo_shader_fxo_precise_1839 = mad(float4(g_time.x, g_time.y, g_time.z, g_time.w).xxxx, float4(distortionFrequency, 0.0f, 0.0f, 0.0f).xxxx, asfloat(r1.xxxx));
                r1.x = asuint((fxo_shader_fxo_precise_1839)).x;
                r1.y = asuint((floor(asfloat(r1.xxxx)))).y;
                precise float4 fxo_shader_fxo_precise_2096 = mad((-float4(distortionFrames.x, distortionFrames.y, distortionFrames.z, distortionFrames.w).xxyx), asfloat(r1.yyyy), v2.xxyx);
                r1.yz = asuint((fxo_shader_fxo_precise_2096)).yz;
                precise float4 fxo_shader_fxo_precise_2307 = asfloat(r1.yyzy) + float4(distortionFrames.x, distortionFrames.y, distortionFrames.z, distortionFrames.w).zzwz;
                r1.yz = asuint((fxo_shader_fxo_precise_2307)).yz;
                precise float4 fxo_shader_fxo_precise_2502 = asfloat(r1.xxxx) + (-0.5f).xxxx;
                r1.w = asuint((fxo_shader_fxo_precise_2502)).w;
                r1.w = asuint((floor(asfloat(r1.wwww)))).w;
                precise float4 fxo_shader_fxo_precise_2662 = mad((-float4(distortionFrames.x, distortionFrames.y, distortionFrames.z, distortionFrames.w).xyxx), asfloat(r1.wwww), v2.xyxx);
                r2.xy = asuint((fxo_shader_fxo_precise_2662)).xy;
                r3.xyzw = asuint((distortionMap.Sample(SS_FILTER_AUTO_ADDRESS_AUTO_shared, asfloat(r1.yzyy).xy).xyzw)).xyzw;
                precise float4 fxo_shader_fxo_precise_2986 = asfloat(r3.xxyx) + float4(0.0f, -0.5f, -0.5f, 0.0f);
                r1.yz = asuint((fxo_shader_fxo_precise_2986)).yz;
                precise float4 fxo_shader_fxo_precise_3118 = asfloat(r1.yyzy) + asfloat(r1.yyzy);
                r1.yz = asuint((fxo_shader_fxo_precise_3118)).yz;
                r2.xyzw = asuint((distortionMap.Sample(SS_FILTER_AUTO_ADDRESS_AUTO_shared, asfloat(r2.xyxx).xy).xyzw)).xyzw;
                precise float4 fxo_shader_fxo_precise_3351 = asfloat(r2.xyxx) + float4(-0.5f, -0.5f, 0.0f, 0.0f);
                r2.xy = asuint((fxo_shader_fxo_precise_3351)).xy;
                precise float4 fxo_shader_fxo_precise_3485 = asfloat(r2.xyxx) + asfloat(r2.xyxx);
                r2.xy = asuint((fxo_shader_fxo_precise_3485)).xy;
                precise float4 fxo_shader_fxo_precise_3605 = mad(asfloat(r1.xxxx), (6.283185f).xxxx, (-1.5707963f).xxxx);
                r1.x = asuint((fxo_shader_fxo_precise_3605)).x;
                r1.x = asuint((sin(asfloat(r1.xxxx)))).x;
                precise float4 fxo_shader_fxo_precise_3781 = asfloat(r1.xxxx) + (1.0f).xxxx;
                r1.x = asuint((fxo_shader_fxo_precise_3781)).x;
                precise float4 fxo_shader_fxo_precise_3894 = asfloat(r1.xxxx) * (0.5f).xxxx;
                r1.w = asuint((fxo_shader_fxo_precise_3894)).w;
                precise float4 fxo_shader_fxo_precise_4007 = mad((-asfloat(r1.xxxx)), (0.5f).xxxx, (1.0f).xxxx);
                r1.x = asuint((fxo_shader_fxo_precise_4007)).x;
                precise float4 fxo_shader_fxo_precise_4140 = asfloat(r1.xxxx) * asfloat(r2.xyxx);
                r2.xy = asuint((fxo_shader_fxo_precise_4140)).xy;
                precise float4 fxo_shader_fxo_precise_4260 = mad(asfloat(r1.yzyy), asfloat(r1.wwww), asfloat(r2.xyxx));
                r1.xy = asuint((fxo_shader_fxo_precise_4260)).xy;
                precise float4 fxo_shader_fxo_precise_4402 = mad(asfloat(r1.xxxy), float4(distortion_UV_Speed_Amount.x, distortion_UV_Speed_Amount.y, distortion_UV_Speed_Amount.z, distortion_UV_Speed_Amount.w).zzzw, v1.xxxy);
                r1.zw = asuint((fxo_shader_fxo_precise_4402)).zw;
                r2.xyzw = asuint((diffuseMap.Sample(SS_FILTER_AUTO_ADDRESS_AUTO_shared, asfloat(r1.zwzz).xy).xyzw)).xyzw;
                r2.xyz = asuint((log2(asfloat(r2.xyzx)))).xyz;
                precise float4 fxo_shader_fxo_precise_4811 = asfloat(r2.xyzx) * float4(g_gammaCorrection.x, g_gammaCorrection.y, g_gammaCorrection.z, g_gammaCorrection.w).xxxx;
                r2.xyz = asuint((fxo_shader_fxo_precise_4811)).xyz;
                r2.xyz = asuint((exp2(asfloat(r2.xyzx)))).xyz;
                precise float4 fxo_shader_fxo_precise_5063 = asfloat(r1.xyxx) * float4(opacity_UV_Distortion_Amount.x, opacity_UV_Distortion_Amount.y, opacity_UV_Distortion_Amount.z, opacity_UV_Distortion_Amount.w).xyxx;
                r1.xy = asuint((fxo_shader_fxo_precise_5063)).xy;
                precise float4 fxo_shader_fxo_precise_5306 = mad(asfloat(r1.xyxx), float4(opacity_UV_Speed_Scale.x, opacity_UV_Speed_Scale.y, opacity_UV_Speed_Scale.z, opacity_UV_Speed_Scale.w).zwzz, v2.zwzz);
                r1.xy = asuint((fxo_shader_fxo_precise_5306)).xy;
                r1.xyzw = asuint((opacityMap.Sample(SS_FILTER_AUTO_ADDRESS_AUTO_shared, asfloat(r1.xyxx).xy).xyzw)).xyzw;
                precise float4 fxo_shader_fxo_precise_5648 = saturate(asfloat(r0.xxxx) + float4(alphaFadeAmountSoft.x, alphaFadeAmountSoft.y, alphaFadeAmountSoft.z, alphaFadeAmountSoft.w).xxxx);
                r0.x = asuint((fxo_shader_fxo_precise_5648)).x;
                precise float4 fxo_shader_fxo_precise_5863 = asfloat(r0.xxxx) * v3.wwww;
                r0.x = asuint((fxo_shader_fxo_precise_5863)).x;
                precise float4 fxo_shader_fxo_precise_5972 = asfloat(r0.yyyy) * asfloat(r0.xxxx);
                r0.x = asuint((fxo_shader_fxo_precise_5972)).x;
                precise float4 fxo_shader_fxo_precise_6090 = asfloat(r1.yyyy) * asfloat(r0.xxxx);
                r0.x = asuint((fxo_shader_fxo_precise_6090)).x;
                precise float4 fxo_shader_fxo_precise_6208 = asfloat(r2.wwww) * asfloat(r0.xxxx);
                r0.x = asuint((fxo_shader_fxo_precise_6208)).x;
                r0.y = asuint((asfloat((asint(float4(asfloat((g_enableVisTunnel) ? 0xffffffffu : 0u), overTerrainHeight, 0.0f, 0.0f).xxxx) != asint((0.0f).xxxx)) ? 0xffffffffu : 0u))).y;
                r1.x = asuint((asfloat((asint(float4(g_visTunnelObjectsParams.opacityPower, g_visTunnelObjectsParams.maxAspectRatio, g_visTunnelObjectsParams.minimumFade, asfloat(g_visTunnelObjectsParams.enabled)).wwww) != asint((0.0f).xxxx)) ? 0xffffffffu : 0u))).x;
                r0.y = (r0.yyyy & r1.xxxx).y;
                if (asuint((asfloat(r0.yyyy)).x) != 0u) {
                    precise float4 fxo_shader_fxo_precise_6837 = v5.xyzx + (-float4(g_lodCameraPos.x, g_lodCameraPos.y, g_lodCameraPos.z, g_lodCameraPos.w).xyzx);
                    r1.xyz = asuint((fxo_shader_fxo_precise_6837)).xyz;
                    r0.y = asuint((dot(asfloat(r1.xyzx).xyz, asfloat(r1.xyzx).xyz).xxxx)).y;
                    r0.y = asuint((sqrt(asfloat(r0.yyyy)))).y;
                    precise float4 fxo_shader_fxo_precise_7160 = asfloat(r0.yyyy) * float4(g_lodCameraPos.x, g_lodCameraPos.y, g_lodCameraPos.z, g_lodCameraPos.w).wwww;
                    r0.y = asuint((fxo_shader_fxo_precise_7160)).y;
                    precise float4 fxo_shader_fxo_precise_7353 = saturate(asfloat(r0.yyyy) / float4(g_visTunnelObjectsParams.workingDistance, g_visTunnelObjectsParams.screenSpaceFactor, g_visTunnelObjectsParams.nearConeRadius, g_visTunnelObjectsParams.farConeRadius).xxxx);
                    r0.y = asuint((fxo_shader_fxo_precise_7353)).y;
                    precise float4 fxo_shader_fxo_precise_7651 = float4(g_screen.x, g_screen.y, g_screen.z, g_screen.w).wwww * float4(g_screen.x, g_screen.y, g_screen.z, g_screen.w).xxxx;
                    r1.x = asuint((fxo_shader_fxo_precise_7651)).x;
                    precise float4 fxo_shader_fxo_precise_7863 = asfloat(r0.zzzw) / float4(g_DRRParams.x, g_DRRParams.y, g_DRRParams.z, g_DRRParams.w).xxxy;
                    r0.zw = asuint((fxo_shader_fxo_precise_7863)).zw;
                    precise float4 fxo_shader_fxo_precise_8046 = asfloat(r0.zzzw) + float4(0.0f, 0.0f, -0.5f, -0.5f);
                    r0.zw = asuint((fxo_shader_fxo_precise_8046)).zw;
                    precise float4 fxo_shader_fxo_precise_8188 = (-asfloat(r0.yyyy)) + (1.0f).xxxx;
                    r1.y = asuint((fxo_shader_fxo_precise_8188)).y;
                    r1.y = asuint((log2(asfloat(r1.yyyy)))).y;
                    precise float4 fxo_shader_fxo_precise_8363 = asfloat(r1.yyyy) * float4(g_visTunnelObjectsParams.opacityPower, g_visTunnelObjectsParams.maxAspectRatio, g_visTunnelObjectsParams.minimumFade, asfloat(g_visTunnelObjectsParams.enabled)).xxxx;
                    r1.y = asuint((fxo_shader_fxo_precise_8363)).y;
                    r1.y = asuint((exp2(asfloat(r1.yyyy)))).y;
                    precise float4 fxo_shader_fxo_precise_8696 = mad(asfloat(r1.yyyy), float4(g_visTunnelObjectsParams.workingDistance, g_visTunnelObjectsParams.screenSpaceFactor, g_visTunnelObjectsParams.nearConeRadius, g_visTunnelObjectsParams.farConeRadius).zzzz, float4(g_visTunnelObjectsParams.workingDistance, g_visTunnelObjectsParams.screenSpaceFactor, g_visTunnelObjectsParams.nearConeRadius, g_visTunnelObjectsParams.farConeRadius).wwww);
                    r1.y = asuint((fxo_shader_fxo_precise_8696)).y;
                    precise float4 fxo_shader_fxo_precise_9168 = asfloat(r0.zzwz) / asfloat(r1.yyyy);
                    r3.yz = asuint((fxo_shader_fxo_precise_9168)).yz;
                    r0.z = asuint((min(asfloat(r1.xxxx), float4(g_visTunnelObjectsParams.opacityPower, g_visTunnelObjectsParams.maxAspectRatio, g_visTunnelObjectsParams.minimumFade, asfloat(g_visTunnelObjectsParams.enabled)).yyyy))).z;
                    precise float4 fxo_shader_fxo_precise_9520 = asfloat(r0.zzzz) * asfloat(r3.yyyy);
                    r3.x = asuint((fxo_shader_fxo_precise_9520)).x;
                    precise float4 fxo_shader_fxo_precise_9646 = asfloat(r3.xxxz) + float4(0.0f, 0.0f, 0.5f, 0.5f);
                    r0.zw = asuint((fxo_shader_fxo_precise_9646)).zw;
                    r1.xyzw = asuint((tex2D(g_visTunnelObjectsSampler, asfloat(r0.zwzz).xy).xyzw)).xyzw;
                    r0.z = asuint((log2(asfloat(r1.wwww)))).z;
                    precise float4 fxo_shader_fxo_precise_9932 = asfloat(r0.zzzz) * float4(g_visTunnelObjectsParams.workingDistance, g_visTunnelObjectsParams.screenSpaceFactor, g_visTunnelObjectsParams.nearConeRadius, g_visTunnelObjectsParams.farConeRadius).yyyy;
                    r0.z = asuint((fxo_shader_fxo_precise_9932)).z;
                    r0.z = asuint((exp2(asfloat(r0.zzzz)))).z;
                    r0.z = asuint((min(asfloat(r0.zzzz), (1.0f).xxxx))).z;
                    r0.w = asuint((max(float4(g_visTunnelObjectsParams.opacityPower, g_visTunnelObjectsParams.maxAspectRatio, g_visTunnelObjectsParams.minimumFade, asfloat(g_visTunnelObjectsParams.enabled)).zzzz, (0.1f).xxxx))).w;
                    r0.z = asuint((max(asfloat(r0.wwww), asfloat(r0.zzzz)))).z;
                    r0.y = asuint((max(asfloat(r0.yyyy), asfloat(r0.zzzz)))).y;
                    precise float4 fxo_shader_fxo_precise_10689 = float4(g_time.x, g_time.y, g_time.z, g_time.w).zzzz * float4(g_TAAParams2.x, g_TAAParams2.y, g_TAAParams2.z, g_TAAParams2.w).yyyy;
                    r0.z = asuint((fxo_shader_fxo_precise_10689)).z;
                    r0.w = asuint((asfloat(uint4(asfloat(r0.zzzz))))).w;
                    r0.w = (r0.wwww & (3u).xxxx).w;
                    r1.x = asuint((dot(fxo_icb_11[asuint((asfloat(r0.wwww)).x)].xyxx.xy, v0.xyxx.xy).xxxx)).x;
                    r0.w = asuint((dot(fxo_icb_11[asuint((asfloat(r0.wwww)).x)].zxzz.xy, v0.xyxx.xy).xxxx)).w;
                    precise float4 fxo_shader_fxo_precise_11210 = asfloat(r0.wwww) * (0.5698403f).xxxx;
                    r0.w = asuint((fxo_shader_fxo_precise_11210)).w;
                    precise float4 fxo_shader_fxo_precise_11333 = mad(asfloat(r1.xxxx), (0.7548777f).xxxx, asfloat(r0.wwww));
                    r0.w = asuint((fxo_shader_fxo_precise_11333)).w;
                    precise float4 fxo_shader_fxo_precise_11478 = mad(asfloat(r0.zzzz), (0.41421357f).xxxx, asfloat(r0.wwww));
                    r0.z = asuint((fxo_shader_fxo_precise_11478)).z;
                    r0.z = asuint((frac(asfloat(r0.zzzz)))).z;
                    precise float4 fxo_shader_fxo_precise_11674 = (-asfloat(r0.zzzz)) + asfloat(r0.yyyy);
                    r0.y = asuint((fxo_shader_fxo_precise_11674)).y;
                    r0.y = asuint((log2(asfloat(r0.yyyy)))).y;
                    precise float4 fxo_shader_fxo_precise_11856 = asfloat(r0.yyyy) * float4(g_visibilityTunnelCompensation, selfIllumLight.x, selfIllumLight.y, selfIllumLight.z).xxxx;
                    r0.y = asuint((fxo_shader_fxo_precise_11856)).y;
                    r0.y = asuint((exp2(asfloat(r0.yyyy)))).y;
                    r0.y = asuint((asfloat((asfloat(r0.yyyy) >= (1e-04f).xxxx) ? 0xffffffffu : 0u))).y;
                    r0.y = (r0.yyyy & (1065353216u).xxxx).y;
                    precise float4 fxo_shader_fxo_precise_12255 = asfloat(r0.yyyy) * asfloat(r0.xxxx);
                    o0.w = (fxo_shader_fxo_precise_12255).w;
                }
                else {
                    o0.w = (asfloat(r0.xxxx)).w;
                }
                precise float4 fxo_shader_fxo_precise_12435 = asfloat(r2.xyzx) * v3.xyzx;
                r0.xyz = asuint((fxo_shader_fxo_precise_12435)).xyz;
            }
        }
    }
    else {
        if (fxo_selection1 == true) {
            if (fxo_selection0 == true) {

                v0.xyzw = input.sv_position0;
                v1.xyzw = input.texcoord0;
                v2.xyzw = input.texcoord1;
                v3.xyzw = input.texcoord2;
                v4.xyzw = input.texcoord3;
                v5.xyzw = input.texcoord4;
                v6.x = input.texcoord5;

                precise float4 fxo_shader_fxo_precise_0 = v5.wwww + (-float4(alphaFadeAmountSoft.x, alphaFadeAmountSoft.y, alphaFadeAmountSoft.z, alphaFadeAmountSoft.w).zzzz);
                r0.x = asuint((fxo_shader_fxo_precise_0)).x;
                precise float4 fxo_shader_fxo_precise_193 = (-float4(alphaFadeAmountSoft.x, alphaFadeAmountSoft.y, alphaFadeAmountSoft.z, alphaFadeAmountSoft.w).zzzz) + float4(alphaFadeAmountSoft.x, alphaFadeAmountSoft.y, alphaFadeAmountSoft.z, alphaFadeAmountSoft.w).yyyy;
                r0.y = asuint((fxo_shader_fxo_precise_193)).y;
                precise float4 fxo_shader_fxo_precise_486 = saturate(asfloat(r0.xxxx) / asfloat(r0.yyyy));
                r0.x = asuint((fxo_shader_fxo_precise_486)).x;
                r0.y = asuint((max(float4(alphaFadeAmountSoft.x, alphaFadeAmountSoft.y, alphaFadeAmountSoft.z, alphaFadeAmountSoft.w).wwww, (1e-04f).xxxx))).y;
                precise float4 fxo_shader_fxo_precise_757 = v0.xxxy * float4(g_screen.x, g_screen.y, g_screen.z, g_screen.w).zzzw;
                r0.zw = asuint((fxo_shader_fxo_precise_757)).zw;
                r1.xyzw = asuint((g_hierarchicalZMap.SampleLevel(SS_FILTER_POINT_ADDRESS_CLAMP_shared, asfloat(r0.zwzz).xy, (0.0f).xxxx.x).xyzw)).xyzw;
                precise float4 fxo_shader_fxo_precise_1048 = mad(abs(asfloat(r1.xxxx)), float4(g_farNearPlane.x, g_farNearPlane.y, g_farNearPlane.z, g_farNearPlane.w).xxxx, (-v5.wwww));
                r1.x = asuint((fxo_shader_fxo_precise_1048)).x;
                precise float4 fxo_shader_fxo_precise_1254 = float4(1.0f, 1.0f, 1.0f, 1.0f) / asfloat(r0.yyyy);
                r0.y = asuint((fxo_shader_fxo_precise_1254)).y;
                precise float4 fxo_shader_fxo_precise_1382 = saturate(asfloat(r0.yyyy) * asfloat(r1.xxxx));
                r0.y = asuint((fxo_shader_fxo_precise_1382)).y;
                r1.xyzw = asuint((phaseMap.Sample(SS_FILTER_AUTO_ADDRESS_AUTO_shared, v1.zwzz.xy).xyzw)).xyzw;
                precise float4 fxo_shader_fxo_precise_1609 = asfloat(r1.yyyy) + (-0.5f).xxxx;
                r1.x = asuint((fxo_shader_fxo_precise_1609)).x;
                precise float4 fxo_shader_fxo_precise_1721 = asfloat(r1.xxxx) + asfloat(r1.xxxx);
                r1.x = asuint((fxo_shader_fxo_precise_1721)).x;
                precise float4 fxo_shader_fxo_precise_1839 = mad(float4(g_time.x, g_time.y, g_time.z, g_time.w).xxxx, float4(distortionFrequency, 0.0f, 0.0f, 0.0f).xxxx, asfloat(r1.xxxx));
                r1.x = asuint((fxo_shader_fxo_precise_1839)).x;
                r1.y = asuint((floor(asfloat(r1.xxxx)))).y;
                precise float4 fxo_shader_fxo_precise_2096 = mad((-float4(distortionFrames.x, distortionFrames.y, distortionFrames.z, distortionFrames.w).xxyx), asfloat(r1.yyyy), v2.xxyx);
                r1.yz = asuint((fxo_shader_fxo_precise_2096)).yz;
                precise float4 fxo_shader_fxo_precise_2307 = asfloat(r1.yyzy) + float4(distortionFrames.x, distortionFrames.y, distortionFrames.z, distortionFrames.w).zzwz;
                r1.yz = asuint((fxo_shader_fxo_precise_2307)).yz;
                precise float4 fxo_shader_fxo_precise_2502 = asfloat(r1.xxxx) + (-0.5f).xxxx;
                r1.w = asuint((fxo_shader_fxo_precise_2502)).w;
                r1.w = asuint((floor(asfloat(r1.wwww)))).w;
                precise float4 fxo_shader_fxo_precise_2662 = mad((-float4(distortionFrames.x, distortionFrames.y, distortionFrames.z, distortionFrames.w).xyxx), asfloat(r1.wwww), v2.xyxx);
                r2.xy = asuint((fxo_shader_fxo_precise_2662)).xy;
                r3.xyzw = asuint((distortionMap.Sample(SS_FILTER_AUTO_ADDRESS_AUTO_shared, asfloat(r1.yzyy).xy).xyzw)).xyzw;
                precise float4 fxo_shader_fxo_precise_2986 = asfloat(r3.xxyx) + float4(0.0f, -0.5f, -0.5f, 0.0f);
                r1.yz = asuint((fxo_shader_fxo_precise_2986)).yz;
                precise float4 fxo_shader_fxo_precise_3118 = asfloat(r1.yyzy) + asfloat(r1.yyzy);
                r1.yz = asuint((fxo_shader_fxo_precise_3118)).yz;
                r2.xyzw = asuint((distortionMap.Sample(SS_FILTER_AUTO_ADDRESS_AUTO_shared, asfloat(r2.xyxx).xy).xyzw)).xyzw;
                precise float4 fxo_shader_fxo_precise_3351 = asfloat(r2.xyxx) + float4(-0.5f, -0.5f, 0.0f, 0.0f);
                r2.xy = asuint((fxo_shader_fxo_precise_3351)).xy;
                precise float4 fxo_shader_fxo_precise_3485 = asfloat(r2.xyxx) + asfloat(r2.xyxx);
                r2.xy = asuint((fxo_shader_fxo_precise_3485)).xy;
                precise float4 fxo_shader_fxo_precise_3605 = mad(asfloat(r1.xxxx), (6.283185f).xxxx, (-1.5707963f).xxxx);
                r1.x = asuint((fxo_shader_fxo_precise_3605)).x;
                r1.x = asuint((sin(asfloat(r1.xxxx)))).x;
                precise float4 fxo_shader_fxo_precise_3781 = asfloat(r1.xxxx) + (1.0f).xxxx;
                r1.x = asuint((fxo_shader_fxo_precise_3781)).x;
                precise float4 fxo_shader_fxo_precise_3894 = asfloat(r1.xxxx) * (0.5f).xxxx;
                r1.w = asuint((fxo_shader_fxo_precise_3894)).w;
                precise float4 fxo_shader_fxo_precise_4007 = mad((-asfloat(r1.xxxx)), (0.5f).xxxx, (1.0f).xxxx);
                r1.x = asuint((fxo_shader_fxo_precise_4007)).x;
                precise float4 fxo_shader_fxo_precise_4140 = asfloat(r1.xxxx) * asfloat(r2.xyxx);
                r2.xy = asuint((fxo_shader_fxo_precise_4140)).xy;
                precise float4 fxo_shader_fxo_precise_4260 = mad(asfloat(r1.yzyy), asfloat(r1.wwww), asfloat(r2.xyxx));
                r1.xy = asuint((fxo_shader_fxo_precise_4260)).xy;
                precise float4 fxo_shader_fxo_precise_4402 = mad(asfloat(r1.xyxx), float4(distortion_UV_Speed_Amount.x, distortion_UV_Speed_Amount.y, distortion_UV_Speed_Amount.z, distortion_UV_Speed_Amount.w).zwzz, v1.xyxx);
                r1.xy = asuint((fxo_shader_fxo_precise_4402)).xy;
                r1.xyzw = asuint((diffuseMap.Sample(SS_FILTER_AUTO_ADDRESS_AUTO_shared, asfloat(r1.xyxx).xy).xyzw)).xyzw;
                r2.x = asuint((v6.xxxx)).x;
                r2.yw = asuint((float4(0.0f, 0.5f, 0.0f, 0.5f))).yw;
                r3.xyzw = asuint((rampFreshnelMap.Sample(SS_FILTER_LINEAR_ADDRESS_CLAMP_shared, asfloat(r2.xyxx).xy).xyzw)).xyzw;
                precise float4 fxo_shader_fxo_precise_4967 = saturate(asfloat(r0.xxxx) + float4(alphaFadeAmountSoft.x, alphaFadeAmountSoft.y, alphaFadeAmountSoft.z, alphaFadeAmountSoft.w).xxxx);
                r0.x = asuint((fxo_shader_fxo_precise_4967)).x;
                precise float4 fxo_shader_fxo_precise_5182 = asfloat(r0.xxxx) * v3.wwww;
                r0.x = asuint((fxo_shader_fxo_precise_5182)).x;
                precise float4 fxo_shader_fxo_precise_5291 = asfloat(r0.yyyy) * asfloat(r0.xxxx);
                r0.x = asuint((fxo_shader_fxo_precise_5291)).x;
                precise float4 fxo_shader_fxo_precise_5409 = asfloat(r1.wwww) * asfloat(r0.xxxx);
                r0.x = asuint((fxo_shader_fxo_precise_5409)).x;
                precise float4 fxo_shader_fxo_precise_5527 = asfloat(r3.wwww) * asfloat(r0.xxxx);
                r2.z = asuint((fxo_shader_fxo_precise_5527)).z;
                r0.x = asuint((asfloat((asint(float4(asfloat((g_enableVisTunnel) ? 0xffffffffu : 0u), overTerrainHeight, 0.0f, 0.0f).xxxx) != asint((0.0f).xxxx)) ? 0xffffffffu : 0u))).x;
                r0.y = asuint((asfloat((asint(float4(g_visTunnelObjectsParams.opacityPower, g_visTunnelObjectsParams.maxAspectRatio, g_visTunnelObjectsParams.minimumFade, asfloat(g_visTunnelObjectsParams.enabled)).wwww) != asint((0.0f).xxxx)) ? 0xffffffffu : 0u))).y;
                r0.x = (r0.yyyy & r0.xxxx).x;
                if (asuint((asfloat(r0.xxxx)).x) != 0u) {
                    precise float4 fxo_shader_fxo_precise_6156 = v5.xyzx + (-float4(g_lodCameraPos.x, g_lodCameraPos.y, g_lodCameraPos.z, g_lodCameraPos.w).xyzx);
                    r1.xyz = asuint((fxo_shader_fxo_precise_6156)).xyz;
                    r0.x = asuint((dot(asfloat(r1.xyzx).xyz, asfloat(r1.xyzx).xyz).xxxx)).x;
                    r0.x = asuint((sqrt(asfloat(r0.xxxx)))).x;
                    precise float4 fxo_shader_fxo_precise_6479 = asfloat(r0.xxxx) * float4(g_lodCameraPos.x, g_lodCameraPos.y, g_lodCameraPos.z, g_lodCameraPos.w).wwww;
                    r0.x = asuint((fxo_shader_fxo_precise_6479)).x;
                    precise float4 fxo_shader_fxo_precise_6672 = saturate(asfloat(r0.xxxx) / float4(g_visTunnelObjectsParams.workingDistance, g_visTunnelObjectsParams.screenSpaceFactor, g_visTunnelObjectsParams.nearConeRadius, g_visTunnelObjectsParams.farConeRadius).xxxx);
                    r0.x = asuint((fxo_shader_fxo_precise_6672)).x;
                    precise float4 fxo_shader_fxo_precise_6970 = float4(g_screen.x, g_screen.y, g_screen.z, g_screen.w).wwww * float4(g_screen.x, g_screen.y, g_screen.z, g_screen.w).xxxx;
                    r0.y = asuint((fxo_shader_fxo_precise_6970)).y;
                    precise float4 fxo_shader_fxo_precise_7182 = asfloat(r0.zzzw) / float4(g_DRRParams.x, g_DRRParams.y, g_DRRParams.z, g_DRRParams.w).xxxy;
                    r0.zw = asuint((fxo_shader_fxo_precise_7182)).zw;
                    precise float4 fxo_shader_fxo_precise_7365 = asfloat(r0.zzzw) + float4(0.0f, 0.0f, -0.5f, -0.5f);
                    r0.zw = asuint((fxo_shader_fxo_precise_7365)).zw;
                    precise float4 fxo_shader_fxo_precise_7507 = (-asfloat(r0.xxxx)) + (1.0f).xxxx;
                    r1.x = asuint((fxo_shader_fxo_precise_7507)).x;
                    r1.x = asuint((log2(asfloat(r1.xxxx)))).x;
                    precise float4 fxo_shader_fxo_precise_7682 = asfloat(r1.xxxx) * float4(g_visTunnelObjectsParams.opacityPower, g_visTunnelObjectsParams.maxAspectRatio, g_visTunnelObjectsParams.minimumFade, asfloat(g_visTunnelObjectsParams.enabled)).xxxx;
                    r1.x = asuint((fxo_shader_fxo_precise_7682)).x;
                    r1.x = asuint((exp2(asfloat(r1.xxxx)))).x;
                    precise float4 fxo_shader_fxo_precise_8015 = mad(asfloat(r1.xxxx), float4(g_visTunnelObjectsParams.workingDistance, g_visTunnelObjectsParams.screenSpaceFactor, g_visTunnelObjectsParams.nearConeRadius, g_visTunnelObjectsParams.farConeRadius).zzzz, float4(g_visTunnelObjectsParams.workingDistance, g_visTunnelObjectsParams.screenSpaceFactor, g_visTunnelObjectsParams.nearConeRadius, g_visTunnelObjectsParams.farConeRadius).wwww);
                    r1.x = asuint((fxo_shader_fxo_precise_8015)).x;
                    precise float4 fxo_shader_fxo_precise_8487 = asfloat(r0.zzwz) / asfloat(r1.xxxx);
                    r1.yz = asuint((fxo_shader_fxo_precise_8487)).yz;
                    r0.y = asuint((min(asfloat(r0.yyyy), float4(g_visTunnelObjectsParams.opacityPower, g_visTunnelObjectsParams.maxAspectRatio, g_visTunnelObjectsParams.minimumFade, asfloat(g_visTunnelObjectsParams.enabled)).yyyy))).y;
                    precise float4 fxo_shader_fxo_precise_8839 = asfloat(r0.yyyy) * asfloat(r1.yyyy);
                    r1.x = asuint((fxo_shader_fxo_precise_8839)).x;
                    precise float4 fxo_shader_fxo_precise_8965 = asfloat(r1.xxzx) + float4(0.0f, 0.5f, 0.5f, 0.0f);
                    r0.yz = asuint((fxo_shader_fxo_precise_8965)).yz;
                    r1.xyzw = asuint((tex2D(g_visTunnelObjectsSampler, asfloat(r0.yzyy).xy).xyzw)).xyzw;
                    r0.y = asuint((log2(asfloat(r1.wwww)))).y;
                    precise float4 fxo_shader_fxo_precise_9251 = asfloat(r0.yyyy) * float4(g_visTunnelObjectsParams.workingDistance, g_visTunnelObjectsParams.screenSpaceFactor, g_visTunnelObjectsParams.nearConeRadius, g_visTunnelObjectsParams.farConeRadius).yyyy;
                    r0.y = asuint((fxo_shader_fxo_precise_9251)).y;
                    r0.y = asuint((exp2(asfloat(r0.yyyy)))).y;
                    r0.y = asuint((min(asfloat(r0.yyyy), (1.0f).xxxx))).y;
                    r0.z = asuint((max(float4(g_visTunnelObjectsParams.opacityPower, g_visTunnelObjectsParams.maxAspectRatio, g_visTunnelObjectsParams.minimumFade, asfloat(g_visTunnelObjectsParams.enabled)).zzzz, (0.1f).xxxx))).z;
                    r0.y = asuint((max(asfloat(r0.zzzz), asfloat(r0.yyyy)))).y;
                    r0.x = asuint((max(asfloat(r0.xxxx), asfloat(r0.yyyy)))).x;
                    precise float4 fxo_shader_fxo_precise_10008 = float4(g_time.x, g_time.y, g_time.z, g_time.w).zzzz * float4(g_TAAParams2.x, g_TAAParams2.y, g_TAAParams2.z, g_TAAParams2.w).yyyy;
                    r0.y = asuint((fxo_shader_fxo_precise_10008)).y;
                    r0.z = asuint((asfloat(uint4(asfloat(r0.yyyy))))).z;
                    r0.z = (r0.zzzz & (3u).xxxx).z;
                    r0.w = asuint((dot(fxo_icb_12[asuint((asfloat(r0.zzzz)).x)].xyxx.xy, v0.xyxx.xy).xxxx)).w;
                    r0.z = asuint((dot(fxo_icb_12[asuint((asfloat(r0.zzzz)).x)].zxzz.xy, v0.xyxx.xy).xxxx)).z;
                    precise float4 fxo_shader_fxo_precise_10529 = asfloat(r0.zzzz) * (0.5698403f).xxxx;
                    r0.z = asuint((fxo_shader_fxo_precise_10529)).z;
                    precise float4 fxo_shader_fxo_precise_10652 = mad(asfloat(r0.wwww), (0.7548777f).xxxx, asfloat(r0.zzzz));
                    r0.z = asuint((fxo_shader_fxo_precise_10652)).z;
                    precise float4 fxo_shader_fxo_precise_10797 = mad(asfloat(r0.yyyy), (0.41421357f).xxxx, asfloat(r0.zzzz));
                    r0.y = asuint((fxo_shader_fxo_precise_10797)).y;
                    r0.y = asuint((frac(asfloat(r0.yyyy)))).y;
                    precise float4 fxo_shader_fxo_precise_10993 = (-asfloat(r0.yyyy)) + asfloat(r0.xxxx);
                    r0.x = asuint((fxo_shader_fxo_precise_10993)).x;
                    r0.x = asuint((log2(asfloat(r0.xxxx)))).x;
                    precise float4 fxo_shader_fxo_precise_11175 = asfloat(r0.xxxx) * float4(g_visibilityTunnelCompensation, selfIllumLight.x, selfIllumLight.y, selfIllumLight.z).xxxx;
                    r0.x = asuint((fxo_shader_fxo_precise_11175)).x;
                    r0.x = asuint((exp2(asfloat(r0.xxxx)))).x;
                    r0.x = asuint((asfloat((asfloat(r0.xxxx) >= (1e-04f).xxxx) ? 0xffffffffu : 0u))).x;
                    r0.x = (r0.xxxx & (1065353216u).xxxx).x;
                    precise float4 fxo_shader_fxo_precise_11574 = asfloat(r0.xxxx) * asfloat(r2.zzzz);
                    r2.z = asuint((fxo_shader_fxo_precise_11574)).z;
                }
                r0.xyzw = asuint((gradientMap.Sample(SS_FILTER_LINEAR_ADDRESS_CLAMP_shared, asfloat(r2.zwzz).xy).xyzw)).xyzw;
                precise float4 fxo_shader_fxo_precise_11822 = asfloat(r0.xyzx) * v3.xyzx;
                r0.xyz = asuint((fxo_shader_fxo_precise_11822)).xyz;
                precise float4 fxo_shader_fxo_precise_11937 = asfloat(r3.xyzx) * asfloat(r0.xyzx);
                r0.xyz = asuint((fxo_shader_fxo_precise_11937)).xyz;
            }
            else {

                v0.xyzw = input.sv_position0;
                v1.xyzw = input.texcoord0;
                v2.xyzw = input.texcoord1;
                v3.xyzw = input.texcoord2;
                v4.xyzw = input.texcoord3;
                v5.xyzw = input.texcoord4;
                v6.x = input.texcoord5;

                precise float4 fxo_shader_fxo_precise_0 = v5.wwww + (-float4(alphaFadeAmountSoft.x, alphaFadeAmountSoft.y, alphaFadeAmountSoft.z, alphaFadeAmountSoft.w).zzzz);
                r0.x = asuint((fxo_shader_fxo_precise_0)).x;
                precise float4 fxo_shader_fxo_precise_193 = (-float4(alphaFadeAmountSoft.x, alphaFadeAmountSoft.y, alphaFadeAmountSoft.z, alphaFadeAmountSoft.w).zzzz) + float4(alphaFadeAmountSoft.x, alphaFadeAmountSoft.y, alphaFadeAmountSoft.z, alphaFadeAmountSoft.w).yyyy;
                r0.y = asuint((fxo_shader_fxo_precise_193)).y;
                precise float4 fxo_shader_fxo_precise_486 = saturate(asfloat(r0.xxxx) / asfloat(r0.yyyy));
                r0.x = asuint((fxo_shader_fxo_precise_486)).x;
                r0.y = asuint((max(float4(alphaFadeAmountSoft.x, alphaFadeAmountSoft.y, alphaFadeAmountSoft.z, alphaFadeAmountSoft.w).wwww, (1e-04f).xxxx))).y;
                precise float4 fxo_shader_fxo_precise_757 = v0.xxxy * float4(g_screen.x, g_screen.y, g_screen.z, g_screen.w).zzzw;
                r0.zw = asuint((fxo_shader_fxo_precise_757)).zw;
                r1.xyzw = asuint((g_hierarchicalZMap.SampleLevel(SS_FILTER_POINT_ADDRESS_CLAMP_shared, asfloat(r0.zwzz).xy, (0.0f).xxxx.x).xyzw)).xyzw;
                precise float4 fxo_shader_fxo_precise_1048 = mad(abs(asfloat(r1.xxxx)), float4(g_farNearPlane.x, g_farNearPlane.y, g_farNearPlane.z, g_farNearPlane.w).xxxx, (-v5.wwww));
                r1.x = asuint((fxo_shader_fxo_precise_1048)).x;
                precise float4 fxo_shader_fxo_precise_1254 = float4(1.0f, 1.0f, 1.0f, 1.0f) / asfloat(r0.yyyy);
                r0.y = asuint((fxo_shader_fxo_precise_1254)).y;
                precise float4 fxo_shader_fxo_precise_1382 = saturate(asfloat(r0.yyyy) * asfloat(r1.xxxx));
                r0.y = asuint((fxo_shader_fxo_precise_1382)).y;
                r1.xyzw = asuint((phaseMap.Sample(SS_FILTER_AUTO_ADDRESS_AUTO_shared, v1.zwzz.xy).xyzw)).xyzw;
                precise float4 fxo_shader_fxo_precise_1609 = asfloat(r1.yyyy) + (-0.5f).xxxx;
                r1.x = asuint((fxo_shader_fxo_precise_1609)).x;
                precise float4 fxo_shader_fxo_precise_1721 = asfloat(r1.xxxx) + asfloat(r1.xxxx);
                r1.x = asuint((fxo_shader_fxo_precise_1721)).x;
                precise float4 fxo_shader_fxo_precise_1839 = mad(float4(g_time.x, g_time.y, g_time.z, g_time.w).xxxx, float4(distortionFrequency, 0.0f, 0.0f, 0.0f).xxxx, asfloat(r1.xxxx));
                r1.x = asuint((fxo_shader_fxo_precise_1839)).x;
                r1.y = asuint((floor(asfloat(r1.xxxx)))).y;
                precise float4 fxo_shader_fxo_precise_2096 = mad((-float4(distortionFrames.x, distortionFrames.y, distortionFrames.z, distortionFrames.w).xxyx), asfloat(r1.yyyy), v2.xxyx);
                r1.yz = asuint((fxo_shader_fxo_precise_2096)).yz;
                precise float4 fxo_shader_fxo_precise_2307 = asfloat(r1.yyzy) + float4(distortionFrames.x, distortionFrames.y, distortionFrames.z, distortionFrames.w).zzwz;
                r1.yz = asuint((fxo_shader_fxo_precise_2307)).yz;
                precise float4 fxo_shader_fxo_precise_2502 = asfloat(r1.xxxx) + (-0.5f).xxxx;
                r1.w = asuint((fxo_shader_fxo_precise_2502)).w;
                r1.w = asuint((floor(asfloat(r1.wwww)))).w;
                precise float4 fxo_shader_fxo_precise_2662 = mad((-float4(distortionFrames.x, distortionFrames.y, distortionFrames.z, distortionFrames.w).xyxx), asfloat(r1.wwww), v2.xyxx);
                r2.xy = asuint((fxo_shader_fxo_precise_2662)).xy;
                r3.xyzw = asuint((distortionMap.Sample(SS_FILTER_AUTO_ADDRESS_AUTO_shared, asfloat(r1.yzyy).xy).xyzw)).xyzw;
                precise float4 fxo_shader_fxo_precise_2986 = asfloat(r3.xxyx) + float4(0.0f, -0.5f, -0.5f, 0.0f);
                r1.yz = asuint((fxo_shader_fxo_precise_2986)).yz;
                precise float4 fxo_shader_fxo_precise_3118 = asfloat(r1.yyzy) + asfloat(r1.yyzy);
                r1.yz = asuint((fxo_shader_fxo_precise_3118)).yz;
                r2.xyzw = asuint((distortionMap.Sample(SS_FILTER_AUTO_ADDRESS_AUTO_shared, asfloat(r2.xyxx).xy).xyzw)).xyzw;
                precise float4 fxo_shader_fxo_precise_3351 = asfloat(r2.xyxx) + float4(-0.5f, -0.5f, 0.0f, 0.0f);
                r2.xy = asuint((fxo_shader_fxo_precise_3351)).xy;
                precise float4 fxo_shader_fxo_precise_3485 = asfloat(r2.xyxx) + asfloat(r2.xyxx);
                r2.xy = asuint((fxo_shader_fxo_precise_3485)).xy;
                precise float4 fxo_shader_fxo_precise_3605 = mad(asfloat(r1.xxxx), (6.283185f).xxxx, (-1.5707963f).xxxx);
                r1.x = asuint((fxo_shader_fxo_precise_3605)).x;
                r1.x = asuint((sin(asfloat(r1.xxxx)))).x;
                precise float4 fxo_shader_fxo_precise_3781 = asfloat(r1.xxxx) + (1.0f).xxxx;
                r1.x = asuint((fxo_shader_fxo_precise_3781)).x;
                precise float4 fxo_shader_fxo_precise_3894 = asfloat(r1.xxxx) * (0.5f).xxxx;
                r1.w = asuint((fxo_shader_fxo_precise_3894)).w;
                precise float4 fxo_shader_fxo_precise_4007 = mad((-asfloat(r1.xxxx)), (0.5f).xxxx, (1.0f).xxxx);
                r1.x = asuint((fxo_shader_fxo_precise_4007)).x;
                precise float4 fxo_shader_fxo_precise_4140 = asfloat(r1.xxxx) * asfloat(r2.xyxx);
                r2.xy = asuint((fxo_shader_fxo_precise_4140)).xy;
                precise float4 fxo_shader_fxo_precise_4260 = mad(asfloat(r1.yzyy), asfloat(r1.wwww), asfloat(r2.xyxx));
                r1.xy = asuint((fxo_shader_fxo_precise_4260)).xy;
                precise float4 fxo_shader_fxo_precise_4402 = mad(asfloat(r1.xyxx), float4(distortion_UV_Speed_Amount.x, distortion_UV_Speed_Amount.y, distortion_UV_Speed_Amount.z, distortion_UV_Speed_Amount.w).zwzz, v1.xyxx);
                r1.xy = asuint((fxo_shader_fxo_precise_4402)).xy;
                r1.xyzw = asuint((diffuseMap.Sample(SS_FILTER_AUTO_ADDRESS_AUTO_shared, asfloat(r1.xyxx).xy).xyzw)).xyzw;
                precise float4 fxo_shader_fxo_precise_4760 = saturate(asfloat(r0.xxxx) + float4(alphaFadeAmountSoft.x, alphaFadeAmountSoft.y, alphaFadeAmountSoft.z, alphaFadeAmountSoft.w).xxxx);
                r0.x = asuint((fxo_shader_fxo_precise_4760)).x;
                precise float4 fxo_shader_fxo_precise_4975 = asfloat(r0.xxxx) * v3.wwww;
                r0.x = asuint((fxo_shader_fxo_precise_4975)).x;
                precise float4 fxo_shader_fxo_precise_5084 = asfloat(r0.yyyy) * asfloat(r0.xxxx);
                r0.x = asuint((fxo_shader_fxo_precise_5084)).x;
                precise float4 fxo_shader_fxo_precise_5202 = asfloat(r1.wwww) * asfloat(r0.xxxx);
                r0.x = asuint((fxo_shader_fxo_precise_5202)).x;
                r1.x = asuint((asfloat((asint(float4(asfloat((g_enableVisTunnel) ? 0xffffffffu : 0u), overTerrainHeight, 0.0f, 0.0f).xxxx) != asint((0.0f).xxxx)) ? 0xffffffffu : 0u))).x;
                r1.y = asuint((asfloat((asint(float4(g_visTunnelObjectsParams.opacityPower, g_visTunnelObjectsParams.maxAspectRatio, g_visTunnelObjectsParams.minimumFade, asfloat(g_visTunnelObjectsParams.enabled)).wwww) != asint((0.0f).xxxx)) ? 0xffffffffu : 0u))).y;
                r1.x = (r1.yyyy & r1.xxxx).x;
                if (asuint((asfloat(r1.xxxx)).x) != 0u) {
                    precise float4 fxo_shader_fxo_precise_5831 = v5.xyzx + (-float4(g_lodCameraPos.x, g_lodCameraPos.y, g_lodCameraPos.z, g_lodCameraPos.w).xyzx);
                    r1.xyz = asuint((fxo_shader_fxo_precise_5831)).xyz;
                    r1.x = asuint((dot(asfloat(r1.xyzx).xyz, asfloat(r1.xyzx).xyz).xxxx)).x;
                    r1.x = asuint((sqrt(asfloat(r1.xxxx)))).x;
                    precise float4 fxo_shader_fxo_precise_6154 = asfloat(r1.xxxx) * float4(g_lodCameraPos.x, g_lodCameraPos.y, g_lodCameraPos.z, g_lodCameraPos.w).wwww;
                    r1.x = asuint((fxo_shader_fxo_precise_6154)).x;
                    precise float4 fxo_shader_fxo_precise_6347 = saturate(asfloat(r1.xxxx) / float4(g_visTunnelObjectsParams.workingDistance, g_visTunnelObjectsParams.screenSpaceFactor, g_visTunnelObjectsParams.nearConeRadius, g_visTunnelObjectsParams.farConeRadius).xxxx);
                    r1.x = asuint((fxo_shader_fxo_precise_6347)).x;
                    precise float4 fxo_shader_fxo_precise_6645 = float4(g_screen.x, g_screen.y, g_screen.z, g_screen.w).wwww * float4(g_screen.x, g_screen.y, g_screen.z, g_screen.w).xxxx;
                    r1.y = asuint((fxo_shader_fxo_precise_6645)).y;
                    precise float4 fxo_shader_fxo_precise_6857 = asfloat(r0.zzzw) / float4(g_DRRParams.x, g_DRRParams.y, g_DRRParams.z, g_DRRParams.w).xxxy;
                    r0.zw = asuint((fxo_shader_fxo_precise_6857)).zw;
                    precise float4 fxo_shader_fxo_precise_7040 = asfloat(r0.zzzw) + float4(0.0f, 0.0f, -0.5f, -0.5f);
                    r0.zw = asuint((fxo_shader_fxo_precise_7040)).zw;
                    precise float4 fxo_shader_fxo_precise_7182 = (-asfloat(r1.xxxx)) + (1.0f).xxxx;
                    r1.z = asuint((fxo_shader_fxo_precise_7182)).z;
                    r1.z = asuint((log2(asfloat(r1.zzzz)))).z;
                    precise float4 fxo_shader_fxo_precise_7357 = asfloat(r1.zzzz) * float4(g_visTunnelObjectsParams.opacityPower, g_visTunnelObjectsParams.maxAspectRatio, g_visTunnelObjectsParams.minimumFade, asfloat(g_visTunnelObjectsParams.enabled)).xxxx;
                    r1.z = asuint((fxo_shader_fxo_precise_7357)).z;
                    r1.z = asuint((exp2(asfloat(r1.zzzz)))).z;
                    precise float4 fxo_shader_fxo_precise_7690 = mad(asfloat(r1.zzzz), float4(g_visTunnelObjectsParams.workingDistance, g_visTunnelObjectsParams.screenSpaceFactor, g_visTunnelObjectsParams.nearConeRadius, g_visTunnelObjectsParams.farConeRadius).zzzz, float4(g_visTunnelObjectsParams.workingDistance, g_visTunnelObjectsParams.screenSpaceFactor, g_visTunnelObjectsParams.nearConeRadius, g_visTunnelObjectsParams.farConeRadius).wwww);
                    r1.z = asuint((fxo_shader_fxo_precise_7690)).z;
                    precise float4 fxo_shader_fxo_precise_8162 = asfloat(r0.zzwz) / asfloat(r1.zzzz);
                    r2.yz = asuint((fxo_shader_fxo_precise_8162)).yz;
                    r0.z = asuint((min(asfloat(r1.yyyy), float4(g_visTunnelObjectsParams.opacityPower, g_visTunnelObjectsParams.maxAspectRatio, g_visTunnelObjectsParams.minimumFade, asfloat(g_visTunnelObjectsParams.enabled)).yyyy))).z;
                    precise float4 fxo_shader_fxo_precise_8514 = asfloat(r0.zzzz) * asfloat(r2.yyyy);
                    r2.x = asuint((fxo_shader_fxo_precise_8514)).x;
                    precise float4 fxo_shader_fxo_precise_8640 = asfloat(r2.xxxz) + float4(0.0f, 0.0f, 0.5f, 0.5f);
                    r0.zw = asuint((fxo_shader_fxo_precise_8640)).zw;
                    r2.xyzw = asuint((tex2D(g_visTunnelObjectsSampler, asfloat(r0.zwzz).xy).xyzw)).xyzw;
                    r0.z = asuint((log2(asfloat(r2.wwww)))).z;
                    precise float4 fxo_shader_fxo_precise_8926 = asfloat(r0.zzzz) * float4(g_visTunnelObjectsParams.workingDistance, g_visTunnelObjectsParams.screenSpaceFactor, g_visTunnelObjectsParams.nearConeRadius, g_visTunnelObjectsParams.farConeRadius).yyyy;
                    r0.z = asuint((fxo_shader_fxo_precise_8926)).z;
                    r0.z = asuint((exp2(asfloat(r0.zzzz)))).z;
                    r0.z = asuint((min(asfloat(r0.zzzz), (1.0f).xxxx))).z;
                    r0.w = asuint((max(float4(g_visTunnelObjectsParams.opacityPower, g_visTunnelObjectsParams.maxAspectRatio, g_visTunnelObjectsParams.minimumFade, asfloat(g_visTunnelObjectsParams.enabled)).zzzz, (0.1f).xxxx))).w;
                    r0.z = asuint((max(asfloat(r0.wwww), asfloat(r0.zzzz)))).z;
                    r0.z = asuint((max(asfloat(r1.xxxx), asfloat(r0.zzzz)))).z;
                    precise float4 fxo_shader_fxo_precise_9683 = float4(g_time.x, g_time.y, g_time.z, g_time.w).zzzz * float4(g_TAAParams2.x, g_TAAParams2.y, g_TAAParams2.z, g_TAAParams2.w).yyyy;
                    r0.w = asuint((fxo_shader_fxo_precise_9683)).w;
                    r1.x = asuint((asfloat(uint4(asfloat(r0.wwww))))).x;
                    r1.x = (r1.xxxx & (3u).xxxx).x;
                    r1.y = asuint((dot(fxo_icb_13[asuint((asfloat(r1.xxxx)).x)].xyxx.xy, v0.xyxx.xy).xxxx)).y;
                    r1.x = asuint((dot(fxo_icb_13[asuint((asfloat(r1.xxxx)).x)].zxzz.xy, v0.xyxx.xy).xxxx)).x;
                    precise float4 fxo_shader_fxo_precise_10202 = asfloat(r1.xxxx) * (0.5698403f).xxxx;
                    r1.x = asuint((fxo_shader_fxo_precise_10202)).x;
                    precise float4 fxo_shader_fxo_precise_10325 = mad(asfloat(r1.yyyy), (0.7548777f).xxxx, asfloat(r1.xxxx));
                    r1.x = asuint((fxo_shader_fxo_precise_10325)).x;
                    precise float4 fxo_shader_fxo_precise_10470 = mad(asfloat(r0.wwww), (0.41421357f).xxxx, asfloat(r1.xxxx));
                    r0.w = asuint((fxo_shader_fxo_precise_10470)).w;
                    r0.w = asuint((frac(asfloat(r0.wwww)))).w;
                    precise float4 fxo_shader_fxo_precise_10666 = (-asfloat(r0.wwww)) + asfloat(r0.zzzz);
                    r0.z = asuint((fxo_shader_fxo_precise_10666)).z;
                    r0.z = asuint((log2(asfloat(r0.zzzz)))).z;
                    precise float4 fxo_shader_fxo_precise_10848 = asfloat(r0.zzzz) * float4(g_visibilityTunnelCompensation, selfIllumLight.x, selfIllumLight.y, selfIllumLight.z).xxxx;
                    r0.z = asuint((fxo_shader_fxo_precise_10848)).z;
                    r0.z = asuint((exp2(asfloat(r0.zzzz)))).z;
                    r0.z = asuint((asfloat((asfloat(r0.zzzz) >= (1e-04f).xxxx) ? 0xffffffffu : 0u))).z;
                    r0.z = (r0.zzzz & (1065353216u).xxxx).z;
                    precise float4 fxo_shader_fxo_precise_11247 = asfloat(r0.zzzz) * asfloat(r0.xxxx);
                    r0.x = asuint((fxo_shader_fxo_precise_11247)).x;
                }
                r0.y = asuint(((0.5f).xxxx)).y;
                r0.xyzw = asuint((tex2D(gradientMapSampler, asfloat(r0.xyxx).xy).xyzw)).xyzw;
                precise float4 fxo_shader_fxo_precise_11499 = asfloat(r0.xyzx) * v3.xyzx;
                r0.xyz = asuint((fxo_shader_fxo_precise_11499)).xyz;
            }
        }
        else {
            if (fxo_selection0 == true) {

                v0.xyzw = input.sv_position0;
                v1.xyzw = input.texcoord0;
                v2.xyzw = input.texcoord1;
                v3.xyzw = input.texcoord2;
                v4.xyzw = input.texcoord3;
                v5.xyzw = input.texcoord4;
                v6.x = input.texcoord5;

                precise float4 fxo_shader_fxo_precise_0 = v5.wwww + (-float4(alphaFadeAmountSoft.x, alphaFadeAmountSoft.y, alphaFadeAmountSoft.z, alphaFadeAmountSoft.w).zzzz);
                r0.x = asuint((fxo_shader_fxo_precise_0)).x;
                precise float4 fxo_shader_fxo_precise_193 = (-float4(alphaFadeAmountSoft.x, alphaFadeAmountSoft.y, alphaFadeAmountSoft.z, alphaFadeAmountSoft.w).zzzz) + float4(alphaFadeAmountSoft.x, alphaFadeAmountSoft.y, alphaFadeAmountSoft.z, alphaFadeAmountSoft.w).yyyy;
                r0.y = asuint((fxo_shader_fxo_precise_193)).y;
                precise float4 fxo_shader_fxo_precise_486 = saturate(asfloat(r0.xxxx) / asfloat(r0.yyyy));
                r0.x = asuint((fxo_shader_fxo_precise_486)).x;
                r0.y = asuint((max(float4(alphaFadeAmountSoft.x, alphaFadeAmountSoft.y, alphaFadeAmountSoft.z, alphaFadeAmountSoft.w).wwww, (1e-04f).xxxx))).y;
                precise float4 fxo_shader_fxo_precise_757 = v0.xxxy * float4(g_screen.x, g_screen.y, g_screen.z, g_screen.w).zzzw;
                r0.zw = asuint((fxo_shader_fxo_precise_757)).zw;
                r1.xyzw = asuint((g_hierarchicalZMap.SampleLevel(SS_FILTER_POINT_ADDRESS_CLAMP_shared, asfloat(r0.zwzz).xy, (0.0f).xxxx.x).xyzw)).xyzw;
                precise float4 fxo_shader_fxo_precise_1048 = mad(abs(asfloat(r1.xxxx)), float4(g_farNearPlane.x, g_farNearPlane.y, g_farNearPlane.z, g_farNearPlane.w).xxxx, (-v5.wwww));
                r1.x = asuint((fxo_shader_fxo_precise_1048)).x;
                precise float4 fxo_shader_fxo_precise_1254 = float4(1.0f, 1.0f, 1.0f, 1.0f) / asfloat(r0.yyyy);
                r0.y = asuint((fxo_shader_fxo_precise_1254)).y;
                precise float4 fxo_shader_fxo_precise_1382 = saturate(asfloat(r0.yyyy) * asfloat(r1.xxxx));
                r0.y = asuint((fxo_shader_fxo_precise_1382)).y;
                r1.xyzw = asuint((phaseMap.Sample(SS_FILTER_AUTO_ADDRESS_AUTO_shared, v1.zwzz.xy).xyzw)).xyzw;
                precise float4 fxo_shader_fxo_precise_1609 = asfloat(r1.yyyy) + (-0.5f).xxxx;
                r1.x = asuint((fxo_shader_fxo_precise_1609)).x;
                precise float4 fxo_shader_fxo_precise_1721 = asfloat(r1.xxxx) + asfloat(r1.xxxx);
                r1.x = asuint((fxo_shader_fxo_precise_1721)).x;
                precise float4 fxo_shader_fxo_precise_1839 = mad(float4(g_time.x, g_time.y, g_time.z, g_time.w).xxxx, float4(distortionFrequency, 0.0f, 0.0f, 0.0f).xxxx, asfloat(r1.xxxx));
                r1.x = asuint((fxo_shader_fxo_precise_1839)).x;
                r1.y = asuint((floor(asfloat(r1.xxxx)))).y;
                precise float4 fxo_shader_fxo_precise_2096 = mad((-float4(distortionFrames.x, distortionFrames.y, distortionFrames.z, distortionFrames.w).xxyx), asfloat(r1.yyyy), v2.xxyx);
                r1.yz = asuint((fxo_shader_fxo_precise_2096)).yz;
                precise float4 fxo_shader_fxo_precise_2307 = asfloat(r1.yyzy) + float4(distortionFrames.x, distortionFrames.y, distortionFrames.z, distortionFrames.w).zzwz;
                r1.yz = asuint((fxo_shader_fxo_precise_2307)).yz;
                precise float4 fxo_shader_fxo_precise_2502 = asfloat(r1.xxxx) + (-0.5f).xxxx;
                r1.w = asuint((fxo_shader_fxo_precise_2502)).w;
                r1.w = asuint((floor(asfloat(r1.wwww)))).w;
                precise float4 fxo_shader_fxo_precise_2662 = mad((-float4(distortionFrames.x, distortionFrames.y, distortionFrames.z, distortionFrames.w).xyxx), asfloat(r1.wwww), v2.xyxx);
                r2.xy = asuint((fxo_shader_fxo_precise_2662)).xy;
                r3.xyzw = asuint((distortionMap.Sample(SS_FILTER_AUTO_ADDRESS_AUTO_shared, asfloat(r1.yzyy).xy).xyzw)).xyzw;
                precise float4 fxo_shader_fxo_precise_2986 = asfloat(r3.xxyx) + float4(0.0f, -0.5f, -0.5f, 0.0f);
                r1.yz = asuint((fxo_shader_fxo_precise_2986)).yz;
                precise float4 fxo_shader_fxo_precise_3118 = asfloat(r1.yyzy) + asfloat(r1.yyzy);
                r1.yz = asuint((fxo_shader_fxo_precise_3118)).yz;
                r2.xyzw = asuint((distortionMap.Sample(SS_FILTER_AUTO_ADDRESS_AUTO_shared, asfloat(r2.xyxx).xy).xyzw)).xyzw;
                precise float4 fxo_shader_fxo_precise_3351 = asfloat(r2.xyxx) + float4(-0.5f, -0.5f, 0.0f, 0.0f);
                r2.xy = asuint((fxo_shader_fxo_precise_3351)).xy;
                precise float4 fxo_shader_fxo_precise_3485 = asfloat(r2.xyxx) + asfloat(r2.xyxx);
                r2.xy = asuint((fxo_shader_fxo_precise_3485)).xy;
                precise float4 fxo_shader_fxo_precise_3605 = mad(asfloat(r1.xxxx), (6.283185f).xxxx, (-1.5707963f).xxxx);
                r1.x = asuint((fxo_shader_fxo_precise_3605)).x;
                r1.x = asuint((sin(asfloat(r1.xxxx)))).x;
                precise float4 fxo_shader_fxo_precise_3781 = asfloat(r1.xxxx) + (1.0f).xxxx;
                r1.x = asuint((fxo_shader_fxo_precise_3781)).x;
                precise float4 fxo_shader_fxo_precise_3894 = asfloat(r1.xxxx) * (0.5f).xxxx;
                r1.w = asuint((fxo_shader_fxo_precise_3894)).w;
                precise float4 fxo_shader_fxo_precise_4007 = mad((-asfloat(r1.xxxx)), (0.5f).xxxx, (1.0f).xxxx);
                r1.x = asuint((fxo_shader_fxo_precise_4007)).x;
                precise float4 fxo_shader_fxo_precise_4140 = asfloat(r1.xxxx) * asfloat(r2.xyxx);
                r2.xy = asuint((fxo_shader_fxo_precise_4140)).xy;
                precise float4 fxo_shader_fxo_precise_4260 = mad(asfloat(r1.yzyy), asfloat(r1.wwww), asfloat(r2.xyxx));
                r1.xy = asuint((fxo_shader_fxo_precise_4260)).xy;
                precise float4 fxo_shader_fxo_precise_4402 = mad(asfloat(r1.xyxx), float4(distortion_UV_Speed_Amount.x, distortion_UV_Speed_Amount.y, distortion_UV_Speed_Amount.z, distortion_UV_Speed_Amount.w).zwzz, v1.xyxx);
                r1.xy = asuint((fxo_shader_fxo_precise_4402)).xy;
                r1.xyzw = asuint((diffuseMap.Sample(SS_FILTER_AUTO_ADDRESS_AUTO_shared, asfloat(r1.xyxx).xy).xyzw)).xyzw;
                r1.xyz = asuint((log2(asfloat(r1.xyzx)))).xyz;
                precise float4 fxo_shader_fxo_precise_4811 = asfloat(r1.xyzx) * float4(g_gammaCorrection.x, g_gammaCorrection.y, g_gammaCorrection.z, g_gammaCorrection.w).xxxx;
                r1.xyz = asuint((fxo_shader_fxo_precise_4811)).xyz;
                r1.xyz = asuint((exp2(asfloat(r1.xyzx)))).xyz;
                r2.x = asuint((v6.xxxx)).x;
                r2.y = asuint(((0.5f).xxxx)).y;
                r2.xyzw = asuint((tex2D(rampFreshnelMapSampler, asfloat(r2.xyxx).xy).xyzw)).xyzw;
                precise float4 fxo_shader_fxo_precise_5217 = saturate(asfloat(r0.xxxx) + float4(alphaFadeAmountSoft.x, alphaFadeAmountSoft.y, alphaFadeAmountSoft.z, alphaFadeAmountSoft.w).xxxx);
                r0.x = asuint((fxo_shader_fxo_precise_5217)).x;
                precise float4 fxo_shader_fxo_precise_5432 = asfloat(r0.xxxx) * v3.wwww;
                r0.x = asuint((fxo_shader_fxo_precise_5432)).x;
                precise float4 fxo_shader_fxo_precise_5541 = asfloat(r0.yyyy) * asfloat(r0.xxxx);
                r0.x = asuint((fxo_shader_fxo_precise_5541)).x;
                precise float4 fxo_shader_fxo_precise_5659 = asfloat(r1.wwww) * asfloat(r0.xxxx);
                r0.x = asuint((fxo_shader_fxo_precise_5659)).x;
                precise float4 fxo_shader_fxo_precise_5777 = asfloat(r2.wwww) * asfloat(r0.xxxx);
                r0.x = asuint((fxo_shader_fxo_precise_5777)).x;
                r0.y = asuint((asfloat((asint(float4(asfloat((g_enableVisTunnel) ? 0xffffffffu : 0u), overTerrainHeight, 0.0f, 0.0f).xxxx) != asint((0.0f).xxxx)) ? 0xffffffffu : 0u))).y;
                r1.w = asuint((asfloat((asint(float4(g_visTunnelObjectsParams.opacityPower, g_visTunnelObjectsParams.maxAspectRatio, g_visTunnelObjectsParams.minimumFade, asfloat(g_visTunnelObjectsParams.enabled)).wwww) != asint((0.0f).xxxx)) ? 0xffffffffu : 0u))).w;
                r0.y = (r0.yyyy & r1.wwww).y;
                if (asuint((asfloat(r0.yyyy)).x) != 0u) {
                    precise float4 fxo_shader_fxo_precise_6406 = v5.xyzx + (-float4(g_lodCameraPos.x, g_lodCameraPos.y, g_lodCameraPos.z, g_lodCameraPos.w).xyzx);
                    r3.xyz = asuint((fxo_shader_fxo_precise_6406)).xyz;
                    r0.y = asuint((dot(asfloat(r3.xyzx).xyz, asfloat(r3.xyzx).xyz).xxxx)).y;
                    r0.y = asuint((sqrt(asfloat(r0.yyyy)))).y;
                    precise float4 fxo_shader_fxo_precise_6729 = asfloat(r0.yyyy) * float4(g_lodCameraPos.x, g_lodCameraPos.y, g_lodCameraPos.z, g_lodCameraPos.w).wwww;
                    r0.y = asuint((fxo_shader_fxo_precise_6729)).y;
                    precise float4 fxo_shader_fxo_precise_6922 = saturate(asfloat(r0.yyyy) / float4(g_visTunnelObjectsParams.workingDistance, g_visTunnelObjectsParams.screenSpaceFactor, g_visTunnelObjectsParams.nearConeRadius, g_visTunnelObjectsParams.farConeRadius).xxxx);
                    r0.y = asuint((fxo_shader_fxo_precise_6922)).y;
                    precise float4 fxo_shader_fxo_precise_7220 = float4(g_screen.x, g_screen.y, g_screen.z, g_screen.w).wwww * float4(g_screen.x, g_screen.y, g_screen.z, g_screen.w).xxxx;
                    r1.w = asuint((fxo_shader_fxo_precise_7220)).w;
                    precise float4 fxo_shader_fxo_precise_7432 = asfloat(r0.zzzw) / float4(g_DRRParams.x, g_DRRParams.y, g_DRRParams.z, g_DRRParams.w).xxxy;
                    r0.zw = asuint((fxo_shader_fxo_precise_7432)).zw;
                    precise float4 fxo_shader_fxo_precise_7615 = asfloat(r0.zzzw) + float4(0.0f, 0.0f, -0.5f, -0.5f);
                    r0.zw = asuint((fxo_shader_fxo_precise_7615)).zw;
                    precise float4 fxo_shader_fxo_precise_7757 = (-asfloat(r0.yyyy)) + (1.0f).xxxx;
                    r2.w = asuint((fxo_shader_fxo_precise_7757)).w;
                    r2.w = asuint((log2(asfloat(r2.wwww)))).w;
                    precise float4 fxo_shader_fxo_precise_7932 = asfloat(r2.wwww) * float4(g_visTunnelObjectsParams.opacityPower, g_visTunnelObjectsParams.maxAspectRatio, g_visTunnelObjectsParams.minimumFade, asfloat(g_visTunnelObjectsParams.enabled)).xxxx;
                    r2.w = asuint((fxo_shader_fxo_precise_7932)).w;
                    r2.w = asuint((exp2(asfloat(r2.wwww)))).w;
                    precise float4 fxo_shader_fxo_precise_8265 = mad(asfloat(r2.wwww), float4(g_visTunnelObjectsParams.workingDistance, g_visTunnelObjectsParams.screenSpaceFactor, g_visTunnelObjectsParams.nearConeRadius, g_visTunnelObjectsParams.farConeRadius).zzzz, float4(g_visTunnelObjectsParams.workingDistance, g_visTunnelObjectsParams.screenSpaceFactor, g_visTunnelObjectsParams.nearConeRadius, g_visTunnelObjectsParams.farConeRadius).wwww);
                    r2.w = asuint((fxo_shader_fxo_precise_8265)).w;
                    precise float4 fxo_shader_fxo_precise_8737 = asfloat(r0.zzwz) / asfloat(r2.wwww);
                    r3.yz = asuint((fxo_shader_fxo_precise_8737)).yz;
                    r0.z = asuint((min(asfloat(r1.wwww), float4(g_visTunnelObjectsParams.opacityPower, g_visTunnelObjectsParams.maxAspectRatio, g_visTunnelObjectsParams.minimumFade, asfloat(g_visTunnelObjectsParams.enabled)).yyyy))).z;
                    precise float4 fxo_shader_fxo_precise_9089 = asfloat(r0.zzzz) * asfloat(r3.yyyy);
                    r3.x = asuint((fxo_shader_fxo_precise_9089)).x;
                    precise float4 fxo_shader_fxo_precise_9215 = asfloat(r3.xxxz) + float4(0.0f, 0.0f, 0.5f, 0.5f);
                    r0.zw = asuint((fxo_shader_fxo_precise_9215)).zw;
                    r3.xyzw = asuint((tex2D(g_visTunnelObjectsSampler, asfloat(r0.zwzz).xy).xyzw)).xyzw;
                    r0.z = asuint((log2(asfloat(r3.wwww)))).z;
                    precise float4 fxo_shader_fxo_precise_9501 = asfloat(r0.zzzz) * float4(g_visTunnelObjectsParams.workingDistance, g_visTunnelObjectsParams.screenSpaceFactor, g_visTunnelObjectsParams.nearConeRadius, g_visTunnelObjectsParams.farConeRadius).yyyy;
                    r0.z = asuint((fxo_shader_fxo_precise_9501)).z;
                    r0.z = asuint((exp2(asfloat(r0.zzzz)))).z;
                    r0.z = asuint((min(asfloat(r0.zzzz), (1.0f).xxxx))).z;
                    r0.w = asuint((max(float4(g_visTunnelObjectsParams.opacityPower, g_visTunnelObjectsParams.maxAspectRatio, g_visTunnelObjectsParams.minimumFade, asfloat(g_visTunnelObjectsParams.enabled)).zzzz, (0.1f).xxxx))).w;
                    r0.z = asuint((max(asfloat(r0.wwww), asfloat(r0.zzzz)))).z;
                    r0.y = asuint((max(asfloat(r0.yyyy), asfloat(r0.zzzz)))).y;
                    precise float4 fxo_shader_fxo_precise_10258 = float4(g_time.x, g_time.y, g_time.z, g_time.w).zzzz * float4(g_TAAParams2.x, g_TAAParams2.y, g_TAAParams2.z, g_TAAParams2.w).yyyy;
                    r0.z = asuint((fxo_shader_fxo_precise_10258)).z;
                    r0.w = asuint((asfloat(uint4(asfloat(r0.zzzz))))).w;
                    r0.w = (r0.wwww & (3u).xxxx).w;
                    r1.w = asuint((dot(fxo_icb_14[asuint((asfloat(r0.wwww)).x)].xyxx.xy, v0.xyxx.xy).xxxx)).w;
                    r0.w = asuint((dot(fxo_icb_14[asuint((asfloat(r0.wwww)).x)].zxzz.xy, v0.xyxx.xy).xxxx)).w;
                    precise float4 fxo_shader_fxo_precise_10779 = asfloat(r0.wwww) * (0.5698403f).xxxx;
                    r0.w = asuint((fxo_shader_fxo_precise_10779)).w;
                    precise float4 fxo_shader_fxo_precise_10902 = mad(asfloat(r1.wwww), (0.7548777f).xxxx, asfloat(r0.wwww));
                    r0.w = asuint((fxo_shader_fxo_precise_10902)).w;
                    precise float4 fxo_shader_fxo_precise_11047 = mad(asfloat(r0.zzzz), (0.41421357f).xxxx, asfloat(r0.wwww));
                    r0.z = asuint((fxo_shader_fxo_precise_11047)).z;
                    r0.z = asuint((frac(asfloat(r0.zzzz)))).z;
                    precise float4 fxo_shader_fxo_precise_11243 = (-asfloat(r0.zzzz)) + asfloat(r0.yyyy);
                    r0.y = asuint((fxo_shader_fxo_precise_11243)).y;
                    r0.y = asuint((log2(asfloat(r0.yyyy)))).y;
                    precise float4 fxo_shader_fxo_precise_11425 = asfloat(r0.yyyy) * float4(g_visibilityTunnelCompensation, selfIllumLight.x, selfIllumLight.y, selfIllumLight.z).xxxx;
                    r0.y = asuint((fxo_shader_fxo_precise_11425)).y;
                    r0.y = asuint((exp2(asfloat(r0.yyyy)))).y;
                    r0.y = asuint((asfloat((asfloat(r0.yyyy) >= (1e-04f).xxxx) ? 0xffffffffu : 0u))).y;
                    r0.y = (r0.yyyy & (1065353216u).xxxx).y;
                    precise float4 fxo_shader_fxo_precise_11824 = asfloat(r0.yyyy) * asfloat(r0.xxxx);
                    o0.w = (fxo_shader_fxo_precise_11824).w;
                }
                else {
                    o0.w = (asfloat(r0.xxxx)).w;
                }
                precise float4 fxo_shader_fxo_precise_12004 = asfloat(r1.xyzx) * v3.xyzx;
                r0.xyz = asuint((fxo_shader_fxo_precise_12004)).xyz;
                precise float4 fxo_shader_fxo_precise_12119 = asfloat(r2.xyzx) * asfloat(r0.xyzx);
                r0.xyz = asuint((fxo_shader_fxo_precise_12119)).xyz;
            }
            else {

                v0.xyzw = input.sv_position0;
                v1.xyzw = input.texcoord0;
                v2.xyzw = input.texcoord1;
                v3.xyzw = input.texcoord2;
                v4.xyzw = input.texcoord3;
                v5.xyzw = input.texcoord4;
                v6.x = input.texcoord5;

                precise float4 fxo_shader_fxo_precise_0 = v5.wwww + (-float4(alphaFadeAmountSoft.x, alphaFadeAmountSoft.y, alphaFadeAmountSoft.z, alphaFadeAmountSoft.w).zzzz);
                r0.x = asuint((fxo_shader_fxo_precise_0)).x;
                precise float4 fxo_shader_fxo_precise_193 = (-float4(alphaFadeAmountSoft.x, alphaFadeAmountSoft.y, alphaFadeAmountSoft.z, alphaFadeAmountSoft.w).zzzz) + float4(alphaFadeAmountSoft.x, alphaFadeAmountSoft.y, alphaFadeAmountSoft.z, alphaFadeAmountSoft.w).yyyy;
                r0.y = asuint((fxo_shader_fxo_precise_193)).y;
                precise float4 fxo_shader_fxo_precise_486 = saturate(asfloat(r0.xxxx) / asfloat(r0.yyyy));
                r0.x = asuint((fxo_shader_fxo_precise_486)).x;
                r0.y = asuint((max(float4(alphaFadeAmountSoft.x, alphaFadeAmountSoft.y, alphaFadeAmountSoft.z, alphaFadeAmountSoft.w).wwww, (1e-04f).xxxx))).y;
                precise float4 fxo_shader_fxo_precise_757 = v0.xxxy * float4(g_screen.x, g_screen.y, g_screen.z, g_screen.w).zzzw;
                r0.zw = asuint((fxo_shader_fxo_precise_757)).zw;
                r1.xyzw = asuint((g_hierarchicalZMap.SampleLevel(SS_FILTER_POINT_ADDRESS_CLAMP_shared, asfloat(r0.zwzz).xy, (0.0f).xxxx.x).xyzw)).xyzw;
                precise float4 fxo_shader_fxo_precise_1048 = mad(abs(asfloat(r1.xxxx)), float4(g_farNearPlane.x, g_farNearPlane.y, g_farNearPlane.z, g_farNearPlane.w).xxxx, (-v5.wwww));
                r1.x = asuint((fxo_shader_fxo_precise_1048)).x;
                precise float4 fxo_shader_fxo_precise_1254 = float4(1.0f, 1.0f, 1.0f, 1.0f) / asfloat(r0.yyyy);
                r0.y = asuint((fxo_shader_fxo_precise_1254)).y;
                precise float4 fxo_shader_fxo_precise_1382 = saturate(asfloat(r0.yyyy) * asfloat(r1.xxxx));
                r0.y = asuint((fxo_shader_fxo_precise_1382)).y;
                r1.xyzw = asuint((phaseMap.Sample(SS_FILTER_AUTO_ADDRESS_AUTO_shared, v1.zwzz.xy).xyzw)).xyzw;
                precise float4 fxo_shader_fxo_precise_1609 = asfloat(r1.yyyy) + (-0.5f).xxxx;
                r1.x = asuint((fxo_shader_fxo_precise_1609)).x;
                precise float4 fxo_shader_fxo_precise_1721 = asfloat(r1.xxxx) + asfloat(r1.xxxx);
                r1.x = asuint((fxo_shader_fxo_precise_1721)).x;
                precise float4 fxo_shader_fxo_precise_1839 = mad(float4(g_time.x, g_time.y, g_time.z, g_time.w).xxxx, float4(distortionFrequency, 0.0f, 0.0f, 0.0f).xxxx, asfloat(r1.xxxx));
                r1.x = asuint((fxo_shader_fxo_precise_1839)).x;
                r1.y = asuint((floor(asfloat(r1.xxxx)))).y;
                precise float4 fxo_shader_fxo_precise_2096 = mad((-float4(distortionFrames.x, distortionFrames.y, distortionFrames.z, distortionFrames.w).xxyx), asfloat(r1.yyyy), v2.xxyx);
                r1.yz = asuint((fxo_shader_fxo_precise_2096)).yz;
                precise float4 fxo_shader_fxo_precise_2307 = asfloat(r1.yyzy) + float4(distortionFrames.x, distortionFrames.y, distortionFrames.z, distortionFrames.w).zzwz;
                r1.yz = asuint((fxo_shader_fxo_precise_2307)).yz;
                precise float4 fxo_shader_fxo_precise_2502 = asfloat(r1.xxxx) + (-0.5f).xxxx;
                r1.w = asuint((fxo_shader_fxo_precise_2502)).w;
                r1.w = asuint((floor(asfloat(r1.wwww)))).w;
                precise float4 fxo_shader_fxo_precise_2662 = mad((-float4(distortionFrames.x, distortionFrames.y, distortionFrames.z, distortionFrames.w).xyxx), asfloat(r1.wwww), v2.xyxx);
                r2.xy = asuint((fxo_shader_fxo_precise_2662)).xy;
                r3.xyzw = asuint((distortionMap.Sample(SS_FILTER_AUTO_ADDRESS_AUTO_shared, asfloat(r1.yzyy).xy).xyzw)).xyzw;
                precise float4 fxo_shader_fxo_precise_2986 = asfloat(r3.xxyx) + float4(0.0f, -0.5f, -0.5f, 0.0f);
                r1.yz = asuint((fxo_shader_fxo_precise_2986)).yz;
                precise float4 fxo_shader_fxo_precise_3118 = asfloat(r1.yyzy) + asfloat(r1.yyzy);
                r1.yz = asuint((fxo_shader_fxo_precise_3118)).yz;
                r2.xyzw = asuint((distortionMap.Sample(SS_FILTER_AUTO_ADDRESS_AUTO_shared, asfloat(r2.xyxx).xy).xyzw)).xyzw;
                precise float4 fxo_shader_fxo_precise_3351 = asfloat(r2.xyxx) + float4(-0.5f, -0.5f, 0.0f, 0.0f);
                r2.xy = asuint((fxo_shader_fxo_precise_3351)).xy;
                precise float4 fxo_shader_fxo_precise_3485 = asfloat(r2.xyxx) + asfloat(r2.xyxx);
                r2.xy = asuint((fxo_shader_fxo_precise_3485)).xy;
                precise float4 fxo_shader_fxo_precise_3605 = mad(asfloat(r1.xxxx), (6.283185f).xxxx, (-1.5707963f).xxxx);
                r1.x = asuint((fxo_shader_fxo_precise_3605)).x;
                r1.x = asuint((sin(asfloat(r1.xxxx)))).x;
                precise float4 fxo_shader_fxo_precise_3781 = asfloat(r1.xxxx) + (1.0f).xxxx;
                r1.x = asuint((fxo_shader_fxo_precise_3781)).x;
                precise float4 fxo_shader_fxo_precise_3894 = asfloat(r1.xxxx) * (0.5f).xxxx;
                r1.w = asuint((fxo_shader_fxo_precise_3894)).w;
                precise float4 fxo_shader_fxo_precise_4007 = mad((-asfloat(r1.xxxx)), (0.5f).xxxx, (1.0f).xxxx);
                r1.x = asuint((fxo_shader_fxo_precise_4007)).x;
                precise float4 fxo_shader_fxo_precise_4140 = asfloat(r1.xxxx) * asfloat(r2.xyxx);
                r2.xy = asuint((fxo_shader_fxo_precise_4140)).xy;
                precise float4 fxo_shader_fxo_precise_4260 = mad(asfloat(r1.yzyy), asfloat(r1.wwww), asfloat(r2.xyxx));
                r1.xy = asuint((fxo_shader_fxo_precise_4260)).xy;
                precise float4 fxo_shader_fxo_precise_4402 = mad(asfloat(r1.xyxx), float4(distortion_UV_Speed_Amount.x, distortion_UV_Speed_Amount.y, distortion_UV_Speed_Amount.z, distortion_UV_Speed_Amount.w).zwzz, v1.xyxx);
                r1.xy = asuint((fxo_shader_fxo_precise_4402)).xy;
                r1.xyzw = asuint((diffuseMap.Sample(SS_FILTER_AUTO_ADDRESS_AUTO_shared, asfloat(r1.xyxx).xy).xyzw)).xyzw;
                r1.xyz = asuint((log2(asfloat(r1.xyzx)))).xyz;
                precise float4 fxo_shader_fxo_precise_4811 = asfloat(r1.xyzx) * float4(g_gammaCorrection.x, g_gammaCorrection.y, g_gammaCorrection.z, g_gammaCorrection.w).xxxx;
                r1.xyz = asuint((fxo_shader_fxo_precise_4811)).xyz;
                r1.xyz = asuint((exp2(asfloat(r1.xyzx)))).xyz;
                precise float4 fxo_shader_fxo_precise_5063 = saturate(asfloat(r0.xxxx) + float4(alphaFadeAmountSoft.x, alphaFadeAmountSoft.y, alphaFadeAmountSoft.z, alphaFadeAmountSoft.w).xxxx);
                r0.x = asuint((fxo_shader_fxo_precise_5063)).x;
                precise float4 fxo_shader_fxo_precise_5278 = asfloat(r0.xxxx) * v3.wwww;
                r0.x = asuint((fxo_shader_fxo_precise_5278)).x;
                precise float4 fxo_shader_fxo_precise_5387 = asfloat(r0.yyyy) * asfloat(r0.xxxx);
                r0.x = asuint((fxo_shader_fxo_precise_5387)).x;
                precise float4 fxo_shader_fxo_precise_5505 = asfloat(r1.wwww) * asfloat(r0.xxxx);
                r0.x = asuint((fxo_shader_fxo_precise_5505)).x;
                r0.y = asuint((asfloat((asint(float4(asfloat((g_enableVisTunnel) ? 0xffffffffu : 0u), overTerrainHeight, 0.0f, 0.0f).xxxx) != asint((0.0f).xxxx)) ? 0xffffffffu : 0u))).y;
                r1.w = asuint((asfloat((asint(float4(g_visTunnelObjectsParams.opacityPower, g_visTunnelObjectsParams.maxAspectRatio, g_visTunnelObjectsParams.minimumFade, asfloat(g_visTunnelObjectsParams.enabled)).wwww) != asint((0.0f).xxxx)) ? 0xffffffffu : 0u))).w;
                r0.y = (r0.yyyy & r1.wwww).y;
                if (asuint((asfloat(r0.yyyy)).x) != 0u) {
                    precise float4 fxo_shader_fxo_precise_6134 = v5.xyzx + (-float4(g_lodCameraPos.x, g_lodCameraPos.y, g_lodCameraPos.z, g_lodCameraPos.w).xyzx);
                    r2.xyz = asuint((fxo_shader_fxo_precise_6134)).xyz;
                    r0.y = asuint((dot(asfloat(r2.xyzx).xyz, asfloat(r2.xyzx).xyz).xxxx)).y;
                    r0.y = asuint((sqrt(asfloat(r0.yyyy)))).y;
                    precise float4 fxo_shader_fxo_precise_6457 = asfloat(r0.yyyy) * float4(g_lodCameraPos.x, g_lodCameraPos.y, g_lodCameraPos.z, g_lodCameraPos.w).wwww;
                    r0.y = asuint((fxo_shader_fxo_precise_6457)).y;
                    precise float4 fxo_shader_fxo_precise_6650 = saturate(asfloat(r0.yyyy) / float4(g_visTunnelObjectsParams.workingDistance, g_visTunnelObjectsParams.screenSpaceFactor, g_visTunnelObjectsParams.nearConeRadius, g_visTunnelObjectsParams.farConeRadius).xxxx);
                    r0.y = asuint((fxo_shader_fxo_precise_6650)).y;
                    precise float4 fxo_shader_fxo_precise_6948 = float4(g_screen.x, g_screen.y, g_screen.z, g_screen.w).wwww * float4(g_screen.x, g_screen.y, g_screen.z, g_screen.w).xxxx;
                    r1.w = asuint((fxo_shader_fxo_precise_6948)).w;
                    precise float4 fxo_shader_fxo_precise_7160 = asfloat(r0.zzzw) / float4(g_DRRParams.x, g_DRRParams.y, g_DRRParams.z, g_DRRParams.w).xxxy;
                    r0.zw = asuint((fxo_shader_fxo_precise_7160)).zw;
                    precise float4 fxo_shader_fxo_precise_7343 = asfloat(r0.zzzw) + float4(0.0f, 0.0f, -0.5f, -0.5f);
                    r0.zw = asuint((fxo_shader_fxo_precise_7343)).zw;
                    precise float4 fxo_shader_fxo_precise_7485 = (-asfloat(r0.yyyy)) + (1.0f).xxxx;
                    r2.x = asuint((fxo_shader_fxo_precise_7485)).x;
                    r2.x = asuint((log2(asfloat(r2.xxxx)))).x;
                    precise float4 fxo_shader_fxo_precise_7660 = asfloat(r2.xxxx) * float4(g_visTunnelObjectsParams.opacityPower, g_visTunnelObjectsParams.maxAspectRatio, g_visTunnelObjectsParams.minimumFade, asfloat(g_visTunnelObjectsParams.enabled)).xxxx;
                    r2.x = asuint((fxo_shader_fxo_precise_7660)).x;
                    r2.x = asuint((exp2(asfloat(r2.xxxx)))).x;
                    precise float4 fxo_shader_fxo_precise_7993 = mad(asfloat(r2.xxxx), float4(g_visTunnelObjectsParams.workingDistance, g_visTunnelObjectsParams.screenSpaceFactor, g_visTunnelObjectsParams.nearConeRadius, g_visTunnelObjectsParams.farConeRadius).zzzz, float4(g_visTunnelObjectsParams.workingDistance, g_visTunnelObjectsParams.screenSpaceFactor, g_visTunnelObjectsParams.nearConeRadius, g_visTunnelObjectsParams.farConeRadius).wwww);
                    r2.x = asuint((fxo_shader_fxo_precise_7993)).x;
                    precise float4 fxo_shader_fxo_precise_8465 = asfloat(r0.zzwz) / asfloat(r2.xxxx);
                    r2.yz = asuint((fxo_shader_fxo_precise_8465)).yz;
                    r0.z = asuint((min(asfloat(r1.wwww), float4(g_visTunnelObjectsParams.opacityPower, g_visTunnelObjectsParams.maxAspectRatio, g_visTunnelObjectsParams.minimumFade, asfloat(g_visTunnelObjectsParams.enabled)).yyyy))).z;
                    precise float4 fxo_shader_fxo_precise_8817 = asfloat(r0.zzzz) * asfloat(r2.yyyy);
                    r2.x = asuint((fxo_shader_fxo_precise_8817)).x;
                    precise float4 fxo_shader_fxo_precise_8943 = asfloat(r2.xxxz) + float4(0.0f, 0.0f, 0.5f, 0.5f);
                    r0.zw = asuint((fxo_shader_fxo_precise_8943)).zw;
                    r2.xyzw = asuint((tex2D(g_visTunnelObjectsSampler, asfloat(r0.zwzz).xy).xyzw)).xyzw;
                    r0.z = asuint((log2(asfloat(r2.wwww)))).z;
                    precise float4 fxo_shader_fxo_precise_9229 = asfloat(r0.zzzz) * float4(g_visTunnelObjectsParams.workingDistance, g_visTunnelObjectsParams.screenSpaceFactor, g_visTunnelObjectsParams.nearConeRadius, g_visTunnelObjectsParams.farConeRadius).yyyy;
                    r0.z = asuint((fxo_shader_fxo_precise_9229)).z;
                    r0.z = asuint((exp2(asfloat(r0.zzzz)))).z;
                    r0.z = asuint((min(asfloat(r0.zzzz), (1.0f).xxxx))).z;
                    r0.w = asuint((max(float4(g_visTunnelObjectsParams.opacityPower, g_visTunnelObjectsParams.maxAspectRatio, g_visTunnelObjectsParams.minimumFade, asfloat(g_visTunnelObjectsParams.enabled)).zzzz, (0.1f).xxxx))).w;
                    r0.z = asuint((max(asfloat(r0.wwww), asfloat(r0.zzzz)))).z;
                    r0.y = asuint((max(asfloat(r0.yyyy), asfloat(r0.zzzz)))).y;
                    precise float4 fxo_shader_fxo_precise_9986 = float4(g_time.x, g_time.y, g_time.z, g_time.w).zzzz * float4(g_TAAParams2.x, g_TAAParams2.y, g_TAAParams2.z, g_TAAParams2.w).yyyy;
                    r0.z = asuint((fxo_shader_fxo_precise_9986)).z;
                    r0.w = asuint((asfloat(uint4(asfloat(r0.zzzz))))).w;
                    r0.w = (r0.wwww & (3u).xxxx).w;
                    r1.w = asuint((dot(fxo_icb_15[asuint((asfloat(r0.wwww)).x)].xyxx.xy, v0.xyxx.xy).xxxx)).w;
                    r0.w = asuint((dot(fxo_icb_15[asuint((asfloat(r0.wwww)).x)].zxzz.xy, v0.xyxx.xy).xxxx)).w;
                    precise float4 fxo_shader_fxo_precise_10505 = asfloat(r0.wwww) * (0.5698403f).xxxx;
                    r0.w = asuint((fxo_shader_fxo_precise_10505)).w;
                    precise float4 fxo_shader_fxo_precise_10628 = mad(asfloat(r1.wwww), (0.7548777f).xxxx, asfloat(r0.wwww));
                    r0.w = asuint((fxo_shader_fxo_precise_10628)).w;
                    precise float4 fxo_shader_fxo_precise_10773 = mad(asfloat(r0.zzzz), (0.41421357f).xxxx, asfloat(r0.wwww));
                    r0.z = asuint((fxo_shader_fxo_precise_10773)).z;
                    r0.z = asuint((frac(asfloat(r0.zzzz)))).z;
                    precise float4 fxo_shader_fxo_precise_10969 = (-asfloat(r0.zzzz)) + asfloat(r0.yyyy);
                    r0.y = asuint((fxo_shader_fxo_precise_10969)).y;
                    r0.y = asuint((log2(asfloat(r0.yyyy)))).y;
                    precise float4 fxo_shader_fxo_precise_11151 = asfloat(r0.yyyy) * float4(g_visibilityTunnelCompensation, selfIllumLight.x, selfIllumLight.y, selfIllumLight.z).xxxx;
                    r0.y = asuint((fxo_shader_fxo_precise_11151)).y;
                    r0.y = asuint((exp2(asfloat(r0.yyyy)))).y;
                    r0.y = asuint((asfloat((asfloat(r0.yyyy) >= (1e-04f).xxxx) ? 0xffffffffu : 0u))).y;
                    r0.y = (r0.yyyy & (1065353216u).xxxx).y;
                    precise float4 fxo_shader_fxo_precise_11550 = asfloat(r0.yyyy) * asfloat(r0.xxxx);
                    o0.w = (fxo_shader_fxo_precise_11550).w;
                }
                else {
                    o0.w = (asfloat(r0.xxxx)).w;
                }
                precise float4 fxo_shader_fxo_precise_11730 = asfloat(r1.xyzx) * v3.xyzx;
                r0.xyz = asuint((fxo_shader_fxo_precise_11730)).xyz;
            }
        }
    }
    r1.xyzw = asuint((g_lastFrameAvgLumMap.Sample(SS_FILTER_POINT_ADDRESS_CLAMP_shared, float4(0.0f, 0.0f, 0.0f, 0.0f).xy).xyzw)).xyzw;
    if (fxo_selection2 == true) {
        if (fxo_selection1 == true) {
            if (fxo_selection0 == true) {
                r1.x = asuint((max(asfloat(r1.xxxx), (0.1f).xxxx))).x;
                r1.x = asuint((min(asfloat(r1.xxxx), (10.0f).xxxx))).x;
                precise float4 fxo_shader_fxo_precise_13016 = mad(asfloat(r0.xyzx), asfloat(r1.xxxx), (-asfloat(r0.xyzx)));
                r1.xyz = asuint((fxo_shader_fxo_precise_13016)).xyz;
                precise float4 fxo_shader_fxo_precise_13165 = mad(float4(compensationValue.x, compensationValue.y, compensationValue.z, compensationValue.w).xxxx, asfloat(r1.xyzx), asfloat(r0.xyzx));
                r0.xyz = asuint((fxo_shader_fxo_precise_13165)).xyz;
                r1.x = asuint((asuint(float4(fogAdjustBlend, asfloat((g_enableEnvMultiplier) ? 0xffffffffu : 0u), 0.0f, 0.0f).yyyy) != 0u ? float4(g_envLumMultipliers.x, g_envLumMultipliers.y, g_envLumMultipliers.z, g_envLumMultipliers.w).xxxx : (1.0f).xxxx)).x;
                precise float4 fxo_shader_fxo_precise_13641 = asfloat(r0.xxyz) * asfloat(r1.xxxx);
                r1.yzw = asuint((fxo_shader_fxo_precise_13641)).yzw;
                precise float4 fxo_shader_fxo_precise_13765 = mad(asfloat(r1.yzwy), v4.wwww, v4.xyzx);
                r2.xyz = asuint((fxo_shader_fxo_precise_13765)).xyz;
                r2.w = asuint((saturate(float4(fogAdjustBlend, asfloat((g_enableEnvMultiplier) ? 0xffffffffu : 0u), 0.0f, 0.0f).xxxx))).w;
                precise float4 fxo_shader_fxo_precise_14020 = (-asfloat(r2.wwww)) + (1.0f).xxxx;
                r2.w = asuint((fxo_shader_fxo_precise_14020)).w;
                precise float4 fxo_shader_fxo_precise_14138 = mad((-asfloat(r0.xyzx)), asfloat(r1.xxxx), asfloat(r2.xyzx));
                r0.xyz = asuint((fxo_shader_fxo_precise_14138)).xyz;
                precise float4 fxo_shader_fxo_precise_14287 = mad(asfloat(r2.wwww), asfloat(r0.xyzx), asfloat(r1.yzwy));
                o0.xyz = (fxo_shader_fxo_precise_14287).xyz;
                o0.w = (asfloat(r0.wwww)).w;
            }
            else {
                r1.x = asuint((max(asfloat(r1.xxxx), (0.1f).xxxx))).x;
                r1.x = asuint((min(asfloat(r1.xxxx), (10.0f).xxxx))).x;
                precise float4 fxo_shader_fxo_precise_12571 = mad(asfloat(r0.xyzx), asfloat(r1.xxxx), (-asfloat(r0.xyzx)));
                r1.xyz = asuint((fxo_shader_fxo_precise_12571)).xyz;
                precise float4 fxo_shader_fxo_precise_12720 = mad(float4(compensationValue.x, compensationValue.y, compensationValue.z, compensationValue.w).xxxx, asfloat(r1.xyzx), asfloat(r0.xyzx));
                r0.xyz = asuint((fxo_shader_fxo_precise_12720)).xyz;
                r1.x = asuint((asuint(float4(fogAdjustBlend, asfloat((g_enableEnvMultiplier) ? 0xffffffffu : 0u), 0.0f, 0.0f).yyyy) != 0u ? float4(g_envLumMultipliers.x, g_envLumMultipliers.y, g_envLumMultipliers.z, g_envLumMultipliers.w).xxxx : (1.0f).xxxx)).x;
                precise float4 fxo_shader_fxo_precise_13196 = asfloat(r0.xxyz) * asfloat(r1.xxxx);
                r1.yzw = asuint((fxo_shader_fxo_precise_13196)).yzw;
                precise float4 fxo_shader_fxo_precise_13320 = mad(asfloat(r1.yzwy), v4.wwww, v4.xyzx);
                r2.xyz = asuint((fxo_shader_fxo_precise_13320)).xyz;
                r2.w = asuint((saturate(float4(fogAdjustBlend, asfloat((g_enableEnvMultiplier) ? 0xffffffffu : 0u), 0.0f, 0.0f).xxxx))).w;
                precise float4 fxo_shader_fxo_precise_13575 = (-asfloat(r2.wwww)) + (1.0f).xxxx;
                r2.w = asuint((fxo_shader_fxo_precise_13575)).w;
                precise float4 fxo_shader_fxo_precise_13693 = mad((-asfloat(r0.xyzx)), asfloat(r1.xxxx), asfloat(r2.xyzx));
                r0.xyz = asuint((fxo_shader_fxo_precise_13693)).xyz;
                precise float4 fxo_shader_fxo_precise_13842 = mad(asfloat(r2.wwww), asfloat(r0.xyzx), asfloat(r1.yzwy));
                o0.xyz = (fxo_shader_fxo_precise_13842).xyz;
                o0.w = (asfloat(r0.wwww)).w;
            }
        }
        else {
            if (fxo_selection0 == true) {
                r0.w = asuint((max(asfloat(r1.xxxx), (0.1f).xxxx))).w;
                r0.w = asuint((min(asfloat(r0.wwww), (10.0f).xxxx))).w;
                precise float4 fxo_shader_fxo_precise_13202 = mad(asfloat(r0.xyzx), asfloat(r0.wwww), (-asfloat(r0.xyzx)));
                r1.xyz = asuint((fxo_shader_fxo_precise_13202)).xyz;
                precise float4 fxo_shader_fxo_precise_13351 = mad(float4(compensationValue.x, compensationValue.y, compensationValue.z, compensationValue.w).xxxx, asfloat(r1.xyzx), asfloat(r0.xyzx));
                r0.xyz = asuint((fxo_shader_fxo_precise_13351)).xyz;
                r0.w = asuint((asuint(float4(fogAdjustBlend, asfloat((g_enableEnvMultiplier) ? 0xffffffffu : 0u), 0.0f, 0.0f).yyyy) != 0u ? float4(g_envLumMultipliers.x, g_envLumMultipliers.y, g_envLumMultipliers.z, g_envLumMultipliers.w).xxxx : (1.0f).xxxx)).w;
                precise float4 fxo_shader_fxo_precise_13827 = asfloat(r0.wwww) * asfloat(r0.xyzx);
                r1.xyz = asuint((fxo_shader_fxo_precise_13827)).xyz;
                precise float4 fxo_shader_fxo_precise_13951 = mad(asfloat(r1.xyzx), v4.wwww, v4.xyzx);
                r2.xyz = asuint((fxo_shader_fxo_precise_13951)).xyz;
                r1.w = asuint((saturate(float4(fogAdjustBlend, asfloat((g_enableEnvMultiplier) ? 0xffffffffu : 0u), 0.0f, 0.0f).xxxx))).w;
                precise float4 fxo_shader_fxo_precise_14206 = (-asfloat(r1.wwww)) + (1.0f).xxxx;
                r1.w = asuint((fxo_shader_fxo_precise_14206)).w;
                precise float4 fxo_shader_fxo_precise_14324 = mad((-asfloat(r0.xyzx)), asfloat(r0.wwww), asfloat(r2.xyzx));
                r0.xyz = asuint((fxo_shader_fxo_precise_14324)).xyz;
                precise float4 fxo_shader_fxo_precise_14473 = mad(asfloat(r1.wwww), asfloat(r0.xyzx), asfloat(r1.xyzx));
                o0.xyz = (fxo_shader_fxo_precise_14473).xyz;
            }
            else {
                r0.w = asuint((max(asfloat(r1.xxxx), (0.1f).xxxx))).w;
                r0.w = asuint((min(asfloat(r0.wwww), (10.0f).xxxx))).w;
                precise float4 fxo_shader_fxo_precise_12804 = mad(asfloat(r0.xyzx), asfloat(r0.wwww), (-asfloat(r0.xyzx)));
                r1.xyz = asuint((fxo_shader_fxo_precise_12804)).xyz;
                precise float4 fxo_shader_fxo_precise_12953 = mad(float4(compensationValue.x, compensationValue.y, compensationValue.z, compensationValue.w).xxxx, asfloat(r1.xyzx), asfloat(r0.xyzx));
                r0.xyz = asuint((fxo_shader_fxo_precise_12953)).xyz;
                r0.w = asuint((asuint(float4(fogAdjustBlend, asfloat((g_enableEnvMultiplier) ? 0xffffffffu : 0u), 0.0f, 0.0f).yyyy) != 0u ? float4(g_envLumMultipliers.x, g_envLumMultipliers.y, g_envLumMultipliers.z, g_envLumMultipliers.w).xxxx : (1.0f).xxxx)).w;
                precise float4 fxo_shader_fxo_precise_13429 = asfloat(r0.wwww) * asfloat(r0.xyzx);
                r1.xyz = asuint((fxo_shader_fxo_precise_13429)).xyz;
                precise float4 fxo_shader_fxo_precise_13553 = mad(asfloat(r1.xyzx), v4.wwww, v4.xyzx);
                r2.xyz = asuint((fxo_shader_fxo_precise_13553)).xyz;
                r1.w = asuint((saturate(float4(fogAdjustBlend, asfloat((g_enableEnvMultiplier) ? 0xffffffffu : 0u), 0.0f, 0.0f).xxxx))).w;
                precise float4 fxo_shader_fxo_precise_13808 = (-asfloat(r1.wwww)) + (1.0f).xxxx;
                r1.w = asuint((fxo_shader_fxo_precise_13808)).w;
                precise float4 fxo_shader_fxo_precise_13926 = mad((-asfloat(r0.xyzx)), asfloat(r0.wwww), asfloat(r2.xyzx));
                r0.xyz = asuint((fxo_shader_fxo_precise_13926)).xyz;
                precise float4 fxo_shader_fxo_precise_14075 = mad(asfloat(r1.wwww), asfloat(r0.xyzx), asfloat(r1.xyzx));
                o0.xyz = (fxo_shader_fxo_precise_14075).xyz;
            }
        }
    }
    else {
        if (fxo_selection1 == true) {
            if (fxo_selection0 == true) {
                r1.x = asuint((max(asfloat(r1.xxxx), (0.1f).xxxx))).x;
                r1.x = asuint((min(asfloat(r1.xxxx), (10.0f).xxxx))).x;
                precise float4 fxo_shader_fxo_precise_12315 = mad(asfloat(r0.xyzx), asfloat(r1.xxxx), (-asfloat(r0.xyzx)));
                r1.xyz = asuint((fxo_shader_fxo_precise_12315)).xyz;
                precise float4 fxo_shader_fxo_precise_12464 = mad(float4(compensationValue.x, compensationValue.y, compensationValue.z, compensationValue.w).xxxx, asfloat(r1.xyzx), asfloat(r0.xyzx));
                r0.xyz = asuint((fxo_shader_fxo_precise_12464)).xyz;
                r1.x = asuint((asuint(float4(fogAdjustBlend, asfloat((g_enableEnvMultiplier) ? 0xffffffffu : 0u), 0.0f, 0.0f).yyyy) != 0u ? float4(g_envLumMultipliers.x, g_envLumMultipliers.y, g_envLumMultipliers.z, g_envLumMultipliers.w).xxxx : (1.0f).xxxx)).x;
                precise float4 fxo_shader_fxo_precise_12940 = asfloat(r0.xxyz) * asfloat(r1.xxxx);
                r1.yzw = asuint((fxo_shader_fxo_precise_12940)).yzw;
                precise float4 fxo_shader_fxo_precise_13064 = mad(asfloat(r1.yzwy), v4.wwww, v4.xyzx);
                r2.xyz = asuint((fxo_shader_fxo_precise_13064)).xyz;
                r2.w = asuint((saturate(float4(fogAdjustBlend, asfloat((g_enableEnvMultiplier) ? 0xffffffffu : 0u), 0.0f, 0.0f).xxxx))).w;
                precise float4 fxo_shader_fxo_precise_13319 = (-asfloat(r2.wwww)) + (1.0f).xxxx;
                r2.w = asuint((fxo_shader_fxo_precise_13319)).w;
                precise float4 fxo_shader_fxo_precise_13437 = mad((-asfloat(r0.xyzx)), asfloat(r1.xxxx), asfloat(r2.xyzx));
                r0.xyz = asuint((fxo_shader_fxo_precise_13437)).xyz;
                precise float4 fxo_shader_fxo_precise_13586 = mad(asfloat(r2.wwww), asfloat(r0.xyzx), asfloat(r1.yzwy));
                o0.xyz = (fxo_shader_fxo_precise_13586).xyz;
                o0.w = (asfloat(r0.wwww)).w;
            }
            else {
                r1.x = asuint((max(asfloat(r1.xxxx), (0.1f).xxxx))).x;
                r1.x = asuint((min(asfloat(r1.xxxx), (10.0f).xxxx))).x;
                precise float4 fxo_shader_fxo_precise_11868 = mad(asfloat(r0.xyzx), asfloat(r1.xxxx), (-asfloat(r0.xyzx)));
                r1.xyz = asuint((fxo_shader_fxo_precise_11868)).xyz;
                precise float4 fxo_shader_fxo_precise_12017 = mad(float4(compensationValue.x, compensationValue.y, compensationValue.z, compensationValue.w).xxxx, asfloat(r1.xyzx), asfloat(r0.xyzx));
                r0.xyz = asuint((fxo_shader_fxo_precise_12017)).xyz;
                r1.x = asuint((asuint(float4(fogAdjustBlend, asfloat((g_enableEnvMultiplier) ? 0xffffffffu : 0u), 0.0f, 0.0f).yyyy) != 0u ? float4(g_envLumMultipliers.x, g_envLumMultipliers.y, g_envLumMultipliers.z, g_envLumMultipliers.w).xxxx : (1.0f).xxxx)).x;
                precise float4 fxo_shader_fxo_precise_12493 = asfloat(r0.xxyz) * asfloat(r1.xxxx);
                r1.yzw = asuint((fxo_shader_fxo_precise_12493)).yzw;
                precise float4 fxo_shader_fxo_precise_12617 = mad(asfloat(r1.yzwy), v4.wwww, v4.xyzx);
                r2.xyz = asuint((fxo_shader_fxo_precise_12617)).xyz;
                r2.w = asuint((saturate(float4(fogAdjustBlend, asfloat((g_enableEnvMultiplier) ? 0xffffffffu : 0u), 0.0f, 0.0f).xxxx))).w;
                precise float4 fxo_shader_fxo_precise_12872 = (-asfloat(r2.wwww)) + (1.0f).xxxx;
                r2.w = asuint((fxo_shader_fxo_precise_12872)).w;
                precise float4 fxo_shader_fxo_precise_12990 = mad((-asfloat(r0.xyzx)), asfloat(r1.xxxx), asfloat(r2.xyzx));
                r0.xyz = asuint((fxo_shader_fxo_precise_12990)).xyz;
                precise float4 fxo_shader_fxo_precise_13139 = mad(asfloat(r2.wwww), asfloat(r0.xyzx), asfloat(r1.yzwy));
                o0.xyz = (fxo_shader_fxo_precise_13139).xyz;
                o0.w = (asfloat(r0.wwww)).w;
            }
        }
        else {
            if (fxo_selection0 == true) {
                r0.w = asuint((max(asfloat(r1.xxxx), (0.1f).xxxx))).w;
                r0.w = asuint((min(asfloat(r0.wwww), (10.0f).xxxx))).w;
                precise float4 fxo_shader_fxo_precise_12497 = mad(asfloat(r0.xyzx), asfloat(r0.wwww), (-asfloat(r0.xyzx)));
                r1.xyz = asuint((fxo_shader_fxo_precise_12497)).xyz;
                precise float4 fxo_shader_fxo_precise_12646 = mad(float4(compensationValue.x, compensationValue.y, compensationValue.z, compensationValue.w).xxxx, asfloat(r1.xyzx), asfloat(r0.xyzx));
                r0.xyz = asuint((fxo_shader_fxo_precise_12646)).xyz;
                r0.w = asuint((asuint(float4(fogAdjustBlend, asfloat((g_enableEnvMultiplier) ? 0xffffffffu : 0u), 0.0f, 0.0f).yyyy) != 0u ? float4(g_envLumMultipliers.x, g_envLumMultipliers.y, g_envLumMultipliers.z, g_envLumMultipliers.w).xxxx : (1.0f).xxxx)).w;
                precise float4 fxo_shader_fxo_precise_13122 = asfloat(r0.wwww) * asfloat(r0.xyzx);
                r1.xyz = asuint((fxo_shader_fxo_precise_13122)).xyz;
                precise float4 fxo_shader_fxo_precise_13246 = mad(asfloat(r1.xyzx), v4.wwww, v4.xyzx);
                r2.xyz = asuint((fxo_shader_fxo_precise_13246)).xyz;
                r1.w = asuint((saturate(float4(fogAdjustBlend, asfloat((g_enableEnvMultiplier) ? 0xffffffffu : 0u), 0.0f, 0.0f).xxxx))).w;
                precise float4 fxo_shader_fxo_precise_13501 = (-asfloat(r1.wwww)) + (1.0f).xxxx;
                r1.w = asuint((fxo_shader_fxo_precise_13501)).w;
                precise float4 fxo_shader_fxo_precise_13619 = mad((-asfloat(r0.xyzx)), asfloat(r0.wwww), asfloat(r2.xyzx));
                r0.xyz = asuint((fxo_shader_fxo_precise_13619)).xyz;
                precise float4 fxo_shader_fxo_precise_13768 = mad(asfloat(r1.wwww), asfloat(r0.xyzx), asfloat(r1.xyzx));
                o0.xyz = (fxo_shader_fxo_precise_13768).xyz;
            }
            else {
                r0.w = asuint((max(asfloat(r1.xxxx), (0.1f).xxxx))).w;
                r0.w = asuint((min(asfloat(r0.wwww), (10.0f).xxxx))).w;
                precise float4 fxo_shader_fxo_precise_12099 = mad(asfloat(r0.xyzx), asfloat(r0.wwww), (-asfloat(r0.xyzx)));
                r1.xyz = asuint((fxo_shader_fxo_precise_12099)).xyz;
                precise float4 fxo_shader_fxo_precise_12248 = mad(float4(compensationValue.x, compensationValue.y, compensationValue.z, compensationValue.w).xxxx, asfloat(r1.xyzx), asfloat(r0.xyzx));
                r0.xyz = asuint((fxo_shader_fxo_precise_12248)).xyz;
                r0.w = asuint((asuint(float4(fogAdjustBlend, asfloat((g_enableEnvMultiplier) ? 0xffffffffu : 0u), 0.0f, 0.0f).yyyy) != 0u ? float4(g_envLumMultipliers.x, g_envLumMultipliers.y, g_envLumMultipliers.z, g_envLumMultipliers.w).xxxx : (1.0f).xxxx)).w;
                precise float4 fxo_shader_fxo_precise_12724 = asfloat(r0.wwww) * asfloat(r0.xyzx);
                r1.xyz = asuint((fxo_shader_fxo_precise_12724)).xyz;
                precise float4 fxo_shader_fxo_precise_12848 = mad(asfloat(r1.xyzx), v4.wwww, v4.xyzx);
                r2.xyz = asuint((fxo_shader_fxo_precise_12848)).xyz;
                r1.w = asuint((saturate(float4(fogAdjustBlend, asfloat((g_enableEnvMultiplier) ? 0xffffffffu : 0u), 0.0f, 0.0f).xxxx))).w;
                precise float4 fxo_shader_fxo_precise_13103 = (-asfloat(r1.wwww)) + (1.0f).xxxx;
                r1.w = asuint((fxo_shader_fxo_precise_13103)).w;
                precise float4 fxo_shader_fxo_precise_13221 = mad((-asfloat(r0.xyzx)), asfloat(r0.wwww), asfloat(r2.xyzx));
                r0.xyz = asuint((fxo_shader_fxo_precise_13221)).xyz;
                precise float4 fxo_shader_fxo_precise_13370 = mad(asfloat(r1.wwww), asfloat(r0.xyzx), asfloat(r1.xyzx));
                o0.xyz = (fxo_shader_fxo_precise_13370).xyz;
            }
        }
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
        VertexShader = compile vs_4_0 fxo_entry0(attachToTerrain, enableLighting, g_useTime);
        PixelShader = compile ps_4_0 fxo_entry1(alphaFreshnelEnable, gradientMapEnable, opacityMapEnable);
    }
}

