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
    if (fxo_selection2 == true) {
        if (fxo_selection1 == true) {
            if (fxo_selection0 == true) {
                uint4 r3 = 0u;

                v0.xyzw = input.position0;
                v1.x = asfloat(input.normal0);
                v2.xyzw = input.color0;
                v3.xy = input.texcoord0;

                precise float4 fxo_shader_fxo_precise_0 = float4(1.0f, 1.0f, 1.0f, 1.0f) / float4(g_atlasDescHM.grid.x, g_atlasDescHM.grid.y, g_atlasDescHM.grid.z, g_atlasDescHM.grid.w).zwzz;
                r0.xy = asuint((fxo_shader_fxo_precise_0)).xy;
                precise float4 fxo_shader_fxo_precise_207 = asfloat(r0.xyxx) + float4(-1.0f, -1.0f, 0.0f, 0.0f);
                r0.xy = asuint((fxo_shader_fxo_precise_207)).xy;
                precise float4 fxo_shader_fxo_precise_335 = v0.yyyy * float4(g_world[1][0], g_world[1][1], g_world[1][2], g_world[1][3]).xxxz;
                r0.zw = asuint((fxo_shader_fxo_precise_335)).zw;
                precise float4 fxo_shader_fxo_precise_499 = mad(v0.xxxx, float4(g_world[0][0], g_world[0][1], g_world[0][2], g_world[0][3]).xxxz, asfloat(r0.zzzw));
                r0.zw = asuint((fxo_shader_fxo_precise_499)).zw;
                precise float4 fxo_shader_fxo_precise_685 = mad(v0.zzzz, float4(g_world[2][0], g_world[2][1], g_world[2][2], g_world[2][3]).xxxz, asfloat(r0.zzzw));
                r0.zw = asuint((fxo_shader_fxo_precise_685)).zw;
                precise float4 fxo_shader_fxo_precise_871 = asfloat(r0.zzwz) + float4(g_world[3][0], g_world[3][1], g_world[3][2], g_world[3][3]).xxzx;
                r1.xz = asuint((fxo_shader_fxo_precise_871)).xz;
                r0.zw = asuint((max(asfloat(r1.xxxz), float4(g_atlasDescHM.bound.x, g_atlasDescHM.bound.y, g_atlasDescHM.bound.z, g_atlasDescHM.bound.w).xxxy))).zw;
                r0.zw = asuint((min(asfloat(r0.zzzw), float4(g_atlasDescHM.bound.x, g_atlasDescHM.bound.y, g_atlasDescHM.bound.z, g_atlasDescHM.bound.w).zzzw))).zw;
                precise float4 fxo_shader_fxo_precise_1350 = asfloat(r0.zzzw) + (-float4(g_atlasDescHM.bound.x, g_atlasDescHM.bound.y, g_atlasDescHM.bound.z, g_atlasDescHM.bound.w).xxxy);
                r0.zw = asuint((fxo_shader_fxo_precise_1350)).zw;
                precise float4 fxo_shader_fxo_precise_1560 = asfloat(r0.zwzz) * float4(g_atlasDescHM.grid.x, g_atlasDescHM.grid.y, g_atlasDescHM.grid.z, g_atlasDescHM.grid.w).xyxx;
                r2.xy = asuint((fxo_shader_fxo_precise_1560)).xy;
                r2.xy = asuint((floor(asfloat(r2.xyxx)))).xy;
                r2.xy = asuint((max(asfloat(r2.xyxx), float4(0.0f, 0.0f, 0.0f, 0.0f)))).xy;
                r0.xy = asuint((min(asfloat(r0.xyxx), asfloat(r2.xyxx)))).xy;
                precise float4 fxo_shader_fxo_precise_1957 = asfloat(r0.xyxx) + float4(0.5f, 0.5f, 0.0f, 0.0f);
                r2.xy = asuint((fxo_shader_fxo_precise_1957)).xy;
                precise float4 fxo_shader_fxo_precise_2091 = mad(asfloat(r0.zwzz), float4(g_atlasDescHM.grid.x, g_atlasDescHM.grid.y, g_atlasDescHM.grid.z, g_atlasDescHM.grid.w).xyxx, (-asfloat(r0.xyxx)));
                r0.xy = asuint((fxo_shader_fxo_precise_2091)).xy;
                precise float4 fxo_shader_fxo_precise_2319 = asfloat(r2.xxxy) * float4(g_atlasDescHM.grid.x, g_atlasDescHM.grid.y, g_atlasDescHM.grid.z, g_atlasDescHM.grid.w).zzzw;
                r0.zw = asuint((fxo_shader_fxo_precise_2319)).zw;
                r2.xyzw = asuint((tex2Dlod(atlasIndirectHMSampler, float4(asfloat(r0.zwzz).xy, 0.0f, (0.0f).xxxx.x)).xyzw)).xyzw;
                precise float4 fxo_shader_fxo_precise_2640 = asfloat(r2.xxxx) * float4(g_atlasDescHM.grid.x, g_atlasDescHM.grid.y, g_atlasDescHM.grid.z, g_atlasDescHM.grid.w).zzzz;
                r0.z = asuint((fxo_shader_fxo_precise_2640)).z;
                r3.y = asuint((floor(asfloat(r0.zzzz)))).y;
                precise float4 fxo_shader_fxo_precise_2889 = asfloat(r3.yyyy) / float4(g_atlasDescHM.grid.x, g_atlasDescHM.grid.y, g_atlasDescHM.grid.z, g_atlasDescHM.grid.w).zzzz;
                r0.z = asuint((fxo_shader_fxo_precise_2889)).z;
                precise float4 fxo_shader_fxo_precise_3090 = (-asfloat(r0.zzzz)) + asfloat(r2.xxxx);
                r0.z = asuint((fxo_shader_fxo_precise_3090)).z;
                r3.x = asuint((floor(asfloat(r0.zzzz)))).x;
                precise float4 fxo_shader_fxo_precise_3259 = asfloat(r3.xxxy) + float4(0.0f, 0.0f, 1.0f, 1.0f);
                r0.zw = asuint((fxo_shader_fxo_precise_3259)).zw;
                precise float4 fxo_shader_fxo_precise_3393 = mad(asfloat(r3.xyxx), float4(g_atlasDescHM.tex.x, g_atlasDescHM.tex.y, g_atlasDescHM.tex.z, g_atlasDescHM.tex.w).zzzz, float4(g_atlasDescHM.tex.x, g_atlasDescHM.tex.y, g_atlasDescHM.tex.z, g_atlasDescHM.tex.w).wwww);
                r2.xy = asuint((fxo_shader_fxo_precise_3393)).xy;
                precise float4 fxo_shader_fxo_precise_3693 = asfloat(r2.xyxx) + float4(0.5f, 0.5f, 0.0f, 0.0f);
                r2.xy = asuint((fxo_shader_fxo_precise_3693)).xy;
                precise float4 fxo_shader_fxo_precise_3827 = asfloat(r2.xyxx) * float4(g_atlasDescHM.tex.x, g_atlasDescHM.tex.y, g_atlasDescHM.tex.z, g_atlasDescHM.tex.w).xyxx;
                r2.xy = asuint((fxo_shader_fxo_precise_3827)).xy;
                precise float4 fxo_shader_fxo_precise_4026 = mad(asfloat(r0.zzzw), float4(g_atlasDescHM.tex.x, g_atlasDescHM.tex.y, g_atlasDescHM.tex.z, g_atlasDescHM.tex.w).zzzz, (-float4(g_atlasDescHM.tex.x, g_atlasDescHM.tex.y, g_atlasDescHM.tex.z, g_atlasDescHM.tex.w).wwww));
                r0.zw = asuint((fxo_shader_fxo_precise_4026)).zw;
                precise float4 fxo_shader_fxo_precise_4329 = asfloat(r0.zzzw) + float4(0.0f, 0.0f, -0.5f, -0.5f);
                r0.zw = asuint((fxo_shader_fxo_precise_4329)).zw;
                precise float4 fxo_shader_fxo_precise_4463 = mad(asfloat(r0.zzzw), float4(g_atlasDescHM.tex.x, g_atlasDescHM.tex.y, g_atlasDescHM.tex.z, g_atlasDescHM.tex.w).xxxy, (-asfloat(r2.xxxy)));
                r0.zw = asuint((fxo_shader_fxo_precise_4463)).zw;
                precise float4 fxo_shader_fxo_precise_4687 = mad(asfloat(r0.xyxx), asfloat(r0.zwzz), asfloat(r2.xyxx));
                r0.xy = asuint((fxo_shader_fxo_precise_4687)).xy;
                r0.xyzw = asuint((tex2Dlod(atlasTilesHMSampler, float4(asfloat(r0.xyxx).xy, 0.0f, (0.0f).xxxx.x)).xyzw)).xyzw;
                precise float4 fxo_shader_fxo_precise_4944 = asfloat(r0.xxxx) + float4(asfloat((g_enableVisTunnel) ? 0xffffffffu : 0u), overTerrainHeight, 0.0f, 0.0f).yyyy;
                r0.x = asuint((fxo_shader_fxo_precise_4944)).x;
                precise float4 fxo_shader_fxo_precise_5137 = asfloat(r0.xxxx) + v0.yyyy;
                r1.y = asuint((fxo_shader_fxo_precise_5137)).y;
                precise float4 fxo_shader_fxo_precise_5246 = asfloat(r1.yyyy) * float4(g_viewProjMat[1][0], g_viewProjMat[1][1], g_viewProjMat[1][2], g_viewProjMat[1][3]).xyzw;
                r0.xyzw = asuint((fxo_shader_fxo_precise_5246)).xyzw;
                precise float4 fxo_shader_fxo_precise_5449 = mad(asfloat(r1.xxxx), float4(g_viewProjMat[0][0], g_viewProjMat[0][1], g_viewProjMat[0][2], g_viewProjMat[0][3]).xyzw, asfloat(r0.xyzw));
                r0.xyzw = asuint((fxo_shader_fxo_precise_5449)).xyzw;
                precise float4 fxo_shader_fxo_precise_5674 = mad(asfloat(r1.zzzz), float4(g_viewProjMat[2][0], g_viewProjMat[2][1], g_viewProjMat[2][2], g_viewProjMat[2][3]).xyzw, asfloat(r0.xyzw));
                r0.xyzw = asuint((fxo_shader_fxo_precise_5674)).xyzw;
                precise float4 fxo_shader_fxo_precise_5899 = asfloat(r0.xyzw) + float4(g_viewProjMat[3][0], g_viewProjMat[3][1], g_viewProjMat[3][2], g_viewProjMat[3][3]).xyzw;
                r0.xyzw = asuint((fxo_shader_fxo_precise_5899)).xyzw;
                precise float4 fxo_shader_fxo_precise_6102 = asfloat(r0.wwww) * asfloat(r0.zzzz);
                r0.z = asuint((fxo_shader_fxo_precise_6102)).z;
                precise float4 fxo_shader_fxo_precise_6220 = asfloat(r0.wwww) + float4(diffuseUVSpeedAlphaOffset.x, diffuseUVSpeedAlphaOffset.y, diffuseUVSpeedAlphaOffset.z, diffuseUVSpeedAlphaOffset.w).wwww;
                r1.w = asuint((fxo_shader_fxo_precise_6220)).w;
                o0.xyw = (asfloat(r0.xyxw)).xyw;
                precise float4 fxo_shader_fxo_precise_6486 = asfloat(r0.zzzz) / asfloat(r1.wwww);
                o0.z = (fxo_shader_fxo_precise_6486).z;
                o5.xyzw = (asfloat(r1.xyzw)).xyzw;
                precise float4 fxo_shader_fxo_precise_6635 = mad(float4(g_time.x, g_time.y, g_time.z, g_time.w).xxxx, float4(phase_UV_Speed_Scale.x, phase_UV_Speed_Scale.y, phase_UV_Speed_Scale.z, phase_UV_Speed_Scale.w).xyxx, v3.xyxx);
                r0.xy = asuint((fxo_shader_fxo_precise_6635)).xy;
                precise float4 fxo_shader_fxo_precise_6894 = asfloat(r0.xxxy) * float4(phase_UV_Speed_Scale.x, phase_UV_Speed_Scale.y, phase_UV_Speed_Scale.z, phase_UV_Speed_Scale.w).zzzw;
                o1.zw = (fxo_shader_fxo_precise_6894).zw;
                precise float4 fxo_shader_fxo_precise_7097 = mad(float4(g_time.x, g_time.y, g_time.z, g_time.w).xxxx, float4(diffuseUVSpeedAlphaOffset.x, diffuseUVSpeedAlphaOffset.y, diffuseUVSpeedAlphaOffset.z, diffuseUVSpeedAlphaOffset.w).xyxx, v3.xyxx);
                o1.xy = (fxo_shader_fxo_precise_7097).xy;
                precise float4 fxo_shader_fxo_precise_7368 = mad(float4(g_time.x, g_time.y, g_time.z, g_time.w).xxxx, float4(distortion_UV_Speed_Amount.x, distortion_UV_Speed_Amount.y, distortion_UV_Speed_Amount.z, distortion_UV_Speed_Amount.w).xyxx, v3.xyxx);
                r0.xy = asuint((fxo_shader_fxo_precise_7368)).xy;
                precise float4 fxo_shader_fxo_precise_7651 = asfloat(r0.xyxx) * float4(opacity_UV_Distortion_Amount.x, opacity_UV_Distortion_Amount.y, opacity_UV_Distortion_Amount.z, opacity_UV_Distortion_Amount.w).zwzz;
                o2.xy = (fxo_shader_fxo_precise_7651).xy;
                precise float4 fxo_shader_fxo_precise_7886 = mad(float4(g_time.x, g_time.y, g_time.z, g_time.w).xxxx, float4(opacity_UV_Speed_Scale.x, opacity_UV_Speed_Scale.y, opacity_UV_Speed_Scale.z, opacity_UV_Speed_Scale.w).xyxx, v3.xyxx);
                r0.xy = asuint((fxo_shader_fxo_precise_7886)).xy;
                precise float4 fxo_shader_fxo_precise_8153 = asfloat(r0.xxxy) * float4(opacity_UV_Speed_Scale.x, opacity_UV_Speed_Scale.y, opacity_UV_Speed_Scale.z, opacity_UV_Speed_Scale.w).zzzw;
                o2.zw = (fxo_shader_fxo_precise_8153).zw;
                r0.y = (asuint(v1.xxxx) >> ((8u).xxxx & 31u)).y;
                r0.z = (asuint(v1.xxxx) >> ((16u).xxxx & 31u)).z;
                r0.xy = (r0.yzyy & uint4(255u, 255u, 0u, 0u)).xy;
                r0.yz = asuint((float4(r0.xxyx))).yz;
                r0.w = (asuint(v1.xxxx) & (255u).xxxx).w;
                r0.x = asuint((float4(r0.wwww))).x;
                precise float4 fxo_shader_fxo_precise_8653 = mad(asfloat(r0.xyzx), float4(0.007874016f, 0.007874016f, 0.007874016f, 0.0f), float4(-1.0f, -1.0f, -1.0f, 0.0f));
                r0.xyz = asuint((fxo_shader_fxo_precise_8653)).xyz;
                precise float4 fxo_shader_fxo_precise_8825 = asfloat(r0.yyyy) * float4(g_world[1][0], g_world[1][1], g_world[1][2], g_world[1][3]).yzxy;
                r2.xyz = asuint((fxo_shader_fxo_precise_8825)).xyz;
                precise float4 fxo_shader_fxo_precise_9002 = mad(asfloat(r0.xxxx), float4(g_world[0][0], g_world[0][1], g_world[0][2], g_world[0][3]).yzyx, asfloat(r2.xyxz));
                r0.xyw = asuint((fxo_shader_fxo_precise_9002)).xyw;
                precise float4 fxo_shader_fxo_precise_9201 = mad(asfloat(r0.zzzz), float4(g_world[2][0], g_world[2][1], g_world[2][2], g_world[2][3]).yzxy, asfloat(r0.xywx));
                r0.xyz = asuint((fxo_shader_fxo_precise_9201)).xyz;
                r0.w = asuint((dot(asfloat(r0.xyzx).xyz, asfloat(r0.xyzx).xyz).xxxx)).w;
                r0.w = asuint((rsqrt(asfloat(r0.wwww)))).w;
                precise float4 fxo_shader_fxo_precise_9525 = asfloat(r0.wwww) * asfloat(r0.xxyz);
                r0.yzw = asuint((fxo_shader_fxo_precise_9525)).yzw;
                r0.x = asuint(((1.0f).xxxx)).x;
                r2.x = asuint((dot(float4(g_sh9[0].x, g_sh9[0].y, g_sh9[0].z, g_sh9[0].w).xyzw.xyzw, asfloat(r0.xyzw).xyzw).xxxx)).x;
                r2.y = asuint((dot(float4(g_sh9[1].x, g_sh9[1].y, g_sh9[1].z, g_sh9[1].w).xyzw.xyzw, asfloat(r0.xyzw).xyzw).xxxx)).y;
                r2.z = asuint((dot(float4(g_sh9[2].x, g_sh9[2].y, g_sh9[2].z, g_sh9[2].w).xyzw.xyzw, asfloat(r0.xyzw).xyzw).xxxx)).z;
                r2.xyz = asuint((max(asfloat(r2.xyzx), float4(1e-04f, 1e-04f, 1e-04f, 0.0f)))).xyz;
                precise float4 fxo_shader_fxo_precise_10131 = asfloat(r2.xyzx) * float4(lightMultipliers.x, lightMultipliers.y, lightMultipliers.z, lightMultipliers.w).zzzz;
                r2.xyz = asuint((fxo_shader_fxo_precise_10131)).xyz;
                precise float4 fxo_shader_fxo_precise_10330 = mad(float4(lightMultipliers.x, lightMultipliers.y, lightMultipliers.z, lightMultipliers.w).yyyy, float4(g_sunLight.m_color.x, g_sunLight.m_color.y, g_sunLight.m_color.z, g_sunLight.m_color.w).xyzx, asfloat(r2.xyzx));
                r2.xyz = asuint((fxo_shader_fxo_precise_10330)).xyz;
                precise float4 fxo_shader_fxo_precise_10634 = asfloat(r2.xyzx) + float4(g_visibilityTunnelCompensation, selfIllumLight.x, selfIllumLight.y, selfIllumLight.z).yzwy;
                r2.xyz = asuint((fxo_shader_fxo_precise_10634)).xyz;
                precise float4 fxo_shader_fxo_precise_10839 = asfloat(r2.xyzx) * v2.xyzx;
                r2.xyz = asuint((fxo_shader_fxo_precise_10839)).xyz;
                r2.w = asuint((v2.wwww)).w;
                precise float4 fxo_shader_fxo_precise_10986 = asfloat(r2.xyzw) * float4(TintlColor.x, TintlColor.y, TintlColor.z, TintlColor.w).xyzw;
                r2.xyzw = asuint((fxo_shader_fxo_precise_10986)).xyzw;
                precise float4 fxo_shader_fxo_precise_11163 = asfloat(r2.xyzw) * float4(diffuseUVSpeedAlphaOffset.x, diffuseUVSpeedAlphaOffset.y, diffuseUVSpeedAlphaOffset.z, diffuseUVSpeedAlphaOffset.w).zzzz;
                o3.xyzw = (fxo_shader_fxo_precise_11163).xyzw;
                precise float4 fxo_shader_fxo_precise_11392 = mad((-asfloat(r1.yyyy)), (0.001f).xxxx, float4(g_fogParams.m_scatterStartEnabled.x, g_fogParams.m_scatterStartEnabled.y, g_fogParams.m_scatterStartEnabled.z, g_fogParams.m_scatterStartEnabled.w).zzzz);
                r0.x = asuint((fxo_shader_fxo_precise_11392)).x;
                precise float4 fxo_shader_fxo_precise_11675 = saturate(asfloat(r0.xxxx) * float4(g_fogParams.m_scatterStartEnabled.x, g_fogParams.m_scatterStartEnabled.y, g_fogParams.m_scatterStartEnabled.z, g_fogParams.m_scatterStartEnabled.w).wwww);
                r0.x = asuint((fxo_shader_fxo_precise_11675)).x;
                precise float4 fxo_shader_fxo_precise_11948 = asfloat(r1.xzxz) + (-float4(g_fogParams.m_innerBB.x, g_fogParams.m_innerBB.y, g_fogParams.m_innerBB.z, g_fogParams.m_innerBB.w).xyzw);
                r2.xyzw = asuint((fxo_shader_fxo_precise_11948)).xyzw;
                precise float4 fxo_shader_fxo_precise_12172 = saturate(asfloat(r2.xyzw) * float4(g_fogParams.m_outerBB.x, g_fogParams.m_outerBB.y, g_fogParams.m_outerBB.z, g_fogParams.m_outerBB.w).xyzw);
                r2.xyzw = asuint((fxo_shader_fxo_precise_12172)).xyzw;
                r2.xy = asuint((max(asfloat(r2.ywyy), asfloat(r2.xzxx)))).xy;
                r1.w = asuint((max(asfloat(r2.yyyy), asfloat(r2.xxxx)))).w;
                precise float4 fxo_shader_fxo_precise_12533 = asfloat(r0.xxxx) * asfloat(r1.wwww);
                r0.x = asuint((fxo_shader_fxo_precise_12533)).x;
                r1.w = asuint((asfloat((float4(0.0f, 0.0f, 0.0f, 0.0f) != float4(g_fogParams.m_colorEdgeFog.x, g_fogParams.m_colorEdgeFog.y, g_fogParams.m_colorEdgeFog.z, g_fogParams.m_colorEdgeFog.w).wwww) ? 0xffffffffu : 0u))).w;
                r0.x = (r0.xxxx & r1.wwww).x;
                precise float4 fxo_shader_fxo_precise_12907 = asfloat(r1.xyzx) + (-float4(g_cameraPos.x, g_cameraPos.y, g_cameraPos.z, g_cameraPos.w).xyzx);
                r2.xyz = asuint((fxo_shader_fxo_precise_12907)).xyz;
                precise float4 fxo_shader_fxo_precise_13089 = (-asfloat(r1.xyzx)) + float4(g_cameraPos.x, g_cameraPos.y, g_cameraPos.z, g_cameraPos.w).xyzx;
                r1.xyz = asuint((fxo_shader_fxo_precise_13089)).xyz;
                r1.w = asuint((asfloat(((0.001f).xxxx < abs(asfloat(r2.yyyy))) ? 0xffffffffu : 0u))).w;
                r1.w = asuint((asuint(asfloat(r1.wwww)) != 0u ? asfloat(r2.yyyy) : (0.001f).xxxx)).w;
                r2.x = asuint((dot(asfloat(r2.xyzx).xyz, asfloat(r2.xyzx).xyz).xxxx)).x;
                precise float4 fxo_shader_fxo_precise_13526 = asfloat(r1.wwww) * float4(g_fogParams.m_densityHeightFalloffDistance.x, g_fogParams.m_densityHeightFalloffDistance.y, g_fogParams.m_densityHeightFalloffDistance.z, g_fogParams.m_densityHeightFalloffDistance.w).yyyy;
                r1.w = asuint((fxo_shader_fxo_precise_13526)).w;
                r2.y = asuint((exp2((-asfloat(r1.wwww))))).y;
                precise float4 fxo_shader_fxo_precise_13875 = (-asfloat(r2.yyyy)) + (1.0f).xxxx;
                r2.y = asuint((fxo_shader_fxo_precise_13875)).y;
                precise float4 fxo_shader_fxo_precise_13993 = asfloat(r2.yyyy) * float4(g_fogParamsView.x, g_fogParamsView.y, g_fogParamsView.z, g_fogParamsView.w).xxxx;
                r2.y = asuint((fxo_shader_fxo_precise_13993)).y;
                precise float4 fxo_shader_fxo_precise_14184 = asfloat(r2.yyyy) / asfloat(r1.wwww);
                r1.w = asuint((fxo_shader_fxo_precise_14184)).w;
                r2.y = asuint((rsqrt(asfloat(r2.xxxx)))).y;
                precise float4 fxo_shader_fxo_precise_14352 = mad(asfloat(r2.xxxx), asfloat(r2.yyyy), (-float4(g_fogParams.m_densityHeightFalloffDistance.x, g_fogParams.m_densityHeightFalloffDistance.y, g_fogParams.m_densityHeightFalloffDistance.z, g_fogParams.m_densityHeightFalloffDistance.w).zzzz));
                r2.x = asuint((fxo_shader_fxo_precise_14352)).x;
                r2.x = asuint((max(asfloat(r2.xxxx), (0.0f).xxxx))).x;
                precise float4 fxo_shader_fxo_precise_14735 = asfloat(r1.wwww) * asfloat(r2.xxxx);
                r1.w = asuint((fxo_shader_fxo_precise_14735)).w;
                r1.w = asuint((exp2((-asfloat(r1.wwww))))).w;
                r1.w = asuint((min(asfloat(r1.wwww), (1.0f).xxxx))).w;
                precise float4 fxo_shader_fxo_precise_14964 = (-asfloat(r1.wwww)) + (1.0f).xxxx;
                r1.w = asuint((fxo_shader_fxo_precise_14964)).w;
                precise float4 fxo_shader_fxo_precise_15082 = (-asfloat(r1.wwww)) + (1.0f).xxxx;
                r2.x = asuint((fxo_shader_fxo_precise_15082)).x;
                precise float4 fxo_shader_fxo_precise_15200 = mad(asfloat(r0.xxxx), asfloat(r2.xxxx), asfloat(r1.wwww));
                r0.x = asuint((fxo_shader_fxo_precise_15200)).x;
                precise float4 fxo_shader_fxo_precise_15342 = asfloat(r0.xxxx) * float4(g_fogParams.m_colorEdgeFog.x, g_fogParams.m_colorEdgeFog.y, g_fogParams.m_colorEdgeFog.z, g_fogParams.m_colorEdgeFog.w).xyzx;
                r2.xyz = asuint((fxo_shader_fxo_precise_15342)).xyz;
                precise float4 fxo_shader_fxo_precise_15581 = mad((-asfloat(r0.xxxx)), float4(g_fogParams.m_scatterStartEnabled.x, g_fogParams.m_scatterStartEnabled.y, g_fogParams.m_scatterStartEnabled.z, g_fogParams.m_scatterStartEnabled.w).yyyy, (1.0f).xxxx);
                r3.w = asuint((fxo_shader_fxo_precise_15581)).w;
                precise float4 fxo_shader_fxo_precise_15864 = asfloat(r2.xyzx) * float4(g_fogParams.m_scatterStartEnabled.x, g_fogParams.m_scatterStartEnabled.y, g_fogParams.m_scatterStartEnabled.z, g_fogParams.m_scatterStartEnabled.w).yyyy;
                r3.xyz = asuint((fxo_shader_fxo_precise_15864)).xyz;
                precise float4 fxo_shader_fxo_precise_16131 = mad(asfloat(r3.xyzx), float4(g_localFogForwardParams.x, g_localFogForwardParams.y, g_localFogForwardParams.z, g_localFogForwardParams.w).wwww, float4(g_localFogForwardParams.x, g_localFogForwardParams.y, g_localFogForwardParams.z, g_localFogForwardParams.w).xyzx);
                r2.xyz = asuint((fxo_shader_fxo_precise_16131)).xyz;
                precise float4 fxo_shader_fxo_precise_16483 = asfloat(r3.wwww) * float4(g_localFogForwardParams.x, g_localFogForwardParams.y, g_localFogForwardParams.z, g_localFogForwardParams.w).wwww;
                r2.w = asuint((fxo_shader_fxo_precise_16483)).w;
                r0.x = asuint((asfloat((float4(0.0f, 0.0f, 0.0f, 0.0f) != float4(g_localFogForwardEnable.x, g_localFogForwardEnable.y, g_localFogForwardEnable.z, g_localFogForwardEnable.w).xxxx) ? 0xffffffffu : 0u))).x;
                o4.xyzw = (asuint(asfloat(r0.xxxx)) != 0u ? asfloat(r2.xyzw) : asfloat(r3.xyzw)).xyzw;
            }
            else {
                uint4 r3 = 0u;

                v0.xyzw = input.position0;
                v1.x = asfloat(input.normal0);
                v2.xyzw = input.color0;
                v3.xy = input.texcoord0;

                precise float4 fxo_shader_fxo_precise_0 = v0.yyyy * float4(g_world[1][0], g_world[1][1], g_world[1][2], g_world[1][3]).xyzx;
                r0.xyz = asuint((fxo_shader_fxo_precise_0)).xyz;
                precise float4 fxo_shader_fxo_precise_162 = mad(v0.xxxx, float4(g_world[0][0], g_world[0][1], g_world[0][2], g_world[0][3]).xyzx, asfloat(r0.xyzx));
                r0.xyz = asuint((fxo_shader_fxo_precise_162)).xyz;
                precise float4 fxo_shader_fxo_precise_350 = mad(v0.zzzz, float4(g_world[2][0], g_world[2][1], g_world[2][2], g_world[2][3]).xyzx, asfloat(r0.xyzx));
                r0.xyz = asuint((fxo_shader_fxo_precise_350)).xyz;
                precise float4 fxo_shader_fxo_precise_538 = asfloat(r0.xyzx) + float4(g_world[3][0], g_world[3][1], g_world[3][2], g_world[3][3]).xyzx;
                r0.xyz = asuint((fxo_shader_fxo_precise_538)).xyz;
                precise float4 fxo_shader_fxo_precise_713 = asfloat(r0.yyyy) * float4(g_viewProjMat[1][0], g_viewProjMat[1][1], g_viewProjMat[1][2], g_viewProjMat[1][3]).xyzw;
                r1.xyzw = asuint((fxo_shader_fxo_precise_713)).xyzw;
                precise float4 fxo_shader_fxo_precise_914 = mad(asfloat(r0.xxxx), float4(g_viewProjMat[0][0], g_viewProjMat[0][1], g_viewProjMat[0][2], g_viewProjMat[0][3]).xyzw, asfloat(r1.xyzw));
                r1.xyzw = asuint((fxo_shader_fxo_precise_914)).xyzw;
                precise float4 fxo_shader_fxo_precise_1137 = mad(asfloat(r0.zzzz), float4(g_viewProjMat[2][0], g_viewProjMat[2][1], g_viewProjMat[2][2], g_viewProjMat[2][3]).xyzw, asfloat(r1.xyzw));
                r1.xyzw = asuint((fxo_shader_fxo_precise_1137)).xyzw;
                precise float4 fxo_shader_fxo_precise_1362 = asfloat(r1.xyzw) + float4(g_viewProjMat[3][0], g_viewProjMat[3][1], g_viewProjMat[3][2], g_viewProjMat[3][3]).xyzw;
                r1.xyzw = asuint((fxo_shader_fxo_precise_1362)).xyzw;
                precise float4 fxo_shader_fxo_precise_1565 = asfloat(r1.wwww) * asfloat(r1.zzzz);
                r1.z = asuint((fxo_shader_fxo_precise_1565)).z;
                precise float4 fxo_shader_fxo_precise_1683 = asfloat(r1.wwww) + float4(diffuseUVSpeedAlphaOffset.x, diffuseUVSpeedAlphaOffset.y, diffuseUVSpeedAlphaOffset.z, diffuseUVSpeedAlphaOffset.w).wwww;
                r0.w = asuint((fxo_shader_fxo_precise_1683)).w;
                o0.xyw = (asfloat(r1.xyxw)).xyw;
                precise float4 fxo_shader_fxo_precise_1949 = asfloat(r1.zzzz) / asfloat(r0.wwww);
                o0.z = (fxo_shader_fxo_precise_1949).z;
                o5.xyzw = (asfloat(r0.xyzw)).xyzw;
                precise float4 fxo_shader_fxo_precise_2098 = mad(float4(g_time.x, g_time.y, g_time.z, g_time.w).xxxx, float4(phase_UV_Speed_Scale.x, phase_UV_Speed_Scale.y, phase_UV_Speed_Scale.z, phase_UV_Speed_Scale.w).xyxx, v3.xyxx);
                r1.xy = asuint((fxo_shader_fxo_precise_2098)).xy;
                precise float4 fxo_shader_fxo_precise_2357 = asfloat(r1.xxxy) * float4(phase_UV_Speed_Scale.x, phase_UV_Speed_Scale.y, phase_UV_Speed_Scale.z, phase_UV_Speed_Scale.w).zzzw;
                o1.zw = (fxo_shader_fxo_precise_2357).zw;
                precise float4 fxo_shader_fxo_precise_2560 = mad(float4(g_time.x, g_time.y, g_time.z, g_time.w).xxxx, float4(diffuseUVSpeedAlphaOffset.x, diffuseUVSpeedAlphaOffset.y, diffuseUVSpeedAlphaOffset.z, diffuseUVSpeedAlphaOffset.w).xyxx, v3.xyxx);
                o1.xy = (fxo_shader_fxo_precise_2560).xy;
                precise float4 fxo_shader_fxo_precise_2831 = mad(float4(g_time.x, g_time.y, g_time.z, g_time.w).xxxx, float4(distortion_UV_Speed_Amount.x, distortion_UV_Speed_Amount.y, distortion_UV_Speed_Amount.z, distortion_UV_Speed_Amount.w).xyxx, v3.xyxx);
                r1.xy = asuint((fxo_shader_fxo_precise_2831)).xy;
                precise float4 fxo_shader_fxo_precise_3114 = asfloat(r1.xyxx) * float4(opacity_UV_Distortion_Amount.x, opacity_UV_Distortion_Amount.y, opacity_UV_Distortion_Amount.z, opacity_UV_Distortion_Amount.w).zwzz;
                o2.xy = (fxo_shader_fxo_precise_3114).xy;
                precise float4 fxo_shader_fxo_precise_3349 = mad(float4(g_time.x, g_time.y, g_time.z, g_time.w).xxxx, float4(opacity_UV_Speed_Scale.x, opacity_UV_Speed_Scale.y, opacity_UV_Speed_Scale.z, opacity_UV_Speed_Scale.w).xyxx, v3.xyxx);
                r1.xy = asuint((fxo_shader_fxo_precise_3349)).xy;
                precise float4 fxo_shader_fxo_precise_3616 = asfloat(r1.xxxy) * float4(opacity_UV_Speed_Scale.x, opacity_UV_Speed_Scale.y, opacity_UV_Speed_Scale.z, opacity_UV_Speed_Scale.w).zzzw;
                o2.zw = (fxo_shader_fxo_precise_3616).zw;
                r1.y = (asuint(v1.xxxx) >> ((8u).xxxx & 31u)).y;
                r1.z = (asuint(v1.xxxx) >> ((16u).xxxx & 31u)).z;
                r1.xy = (r1.yzyy & uint4(255u, 255u, 0u, 0u)).xy;
                r1.yz = asuint((float4(r1.xxyx))).yz;
                r0.w = (asuint(v1.xxxx) & (255u).xxxx).w;
                r1.x = asuint((float4(r0.wwww))).x;
                precise float4 fxo_shader_fxo_precise_4116 = mad(asfloat(r1.xyzx), float4(0.007874016f, 0.007874016f, 0.007874016f, 0.0f), float4(-1.0f, -1.0f, -1.0f, 0.0f));
                r1.xyz = asuint((fxo_shader_fxo_precise_4116)).xyz;
                precise float4 fxo_shader_fxo_precise_4280 = asfloat(r1.yyyy) * float4(g_world[1][0], g_world[1][1], g_world[1][2], g_world[1][3]).yzxy;
                r2.xyz = asuint((fxo_shader_fxo_precise_4280)).xyz;
                precise float4 fxo_shader_fxo_precise_4457 = mad(asfloat(r1.xxxx), float4(g_world[0][0], g_world[0][1], g_world[0][2], g_world[0][3]).yzyx, asfloat(r2.xyxz));
                r1.xyw = asuint((fxo_shader_fxo_precise_4457)).xyw;
                precise float4 fxo_shader_fxo_precise_4656 = mad(asfloat(r1.zzzz), float4(g_world[2][0], g_world[2][1], g_world[2][2], g_world[2][3]).yzxy, asfloat(r1.xywx));
                r1.xyz = asuint((fxo_shader_fxo_precise_4656)).xyz;
                r0.w = asuint((dot(asfloat(r1.xyzx).xyz, asfloat(r1.xyzx).xyz).xxxx)).w;
                r0.w = asuint((rsqrt(asfloat(r0.wwww)))).w;
                precise float4 fxo_shader_fxo_precise_4980 = asfloat(r0.wwww) * asfloat(r1.xxyz);
                r1.yzw = asuint((fxo_shader_fxo_precise_4980)).yzw;
                r1.x = asuint(((1.0f).xxxx)).x;
                r2.x = asuint((dot(float4(g_sh9[0].x, g_sh9[0].y, g_sh9[0].z, g_sh9[0].w).xyzw.xyzw, asfloat(r1.xyzw).xyzw).xxxx)).x;
                r2.y = asuint((dot(float4(g_sh9[1].x, g_sh9[1].y, g_sh9[1].z, g_sh9[1].w).xyzw.xyzw, asfloat(r1.xyzw).xyzw).xxxx)).y;
                r2.z = asuint((dot(float4(g_sh9[2].x, g_sh9[2].y, g_sh9[2].z, g_sh9[2].w).xyzw.xyzw, asfloat(r1.xyzw).xyzw).xxxx)).z;
                r2.xyz = asuint((max(asfloat(r2.xyzx), float4(1e-04f, 1e-04f, 1e-04f, 0.0f)))).xyz;
                precise float4 fxo_shader_fxo_precise_5584 = asfloat(r2.xyzx) * float4(lightMultipliers.x, lightMultipliers.y, lightMultipliers.z, lightMultipliers.w).zzzz;
                r2.xyz = asuint((fxo_shader_fxo_precise_5584)).xyz;
                precise float4 fxo_shader_fxo_precise_5781 = mad(float4(lightMultipliers.x, lightMultipliers.y, lightMultipliers.z, lightMultipliers.w).yyyy, float4(g_sunLight.m_color.x, g_sunLight.m_color.y, g_sunLight.m_color.z, g_sunLight.m_color.w).xyzx, asfloat(r2.xyzx));
                r2.xyz = asuint((fxo_shader_fxo_precise_5781)).xyz;
                precise float4 fxo_shader_fxo_precise_6083 = asfloat(r2.xyzx) + float4(g_visibilityTunnelCompensation, selfIllumLight.x, selfIllumLight.y, selfIllumLight.z).yzwy;
                r2.xyz = asuint((fxo_shader_fxo_precise_6083)).xyz;
                precise float4 fxo_shader_fxo_precise_6286 = asfloat(r2.xyzx) * v2.xyzx;
                r2.xyz = asuint((fxo_shader_fxo_precise_6286)).xyz;
                r2.w = asuint((v2.wwww)).w;
                precise float4 fxo_shader_fxo_precise_6431 = asfloat(r2.xyzw) * float4(TintlColor.x, TintlColor.y, TintlColor.z, TintlColor.w).xyzw;
                r2.xyzw = asuint((fxo_shader_fxo_precise_6431)).xyzw;
                precise float4 fxo_shader_fxo_precise_6606 = asfloat(r2.xyzw) * float4(diffuseUVSpeedAlphaOffset.x, diffuseUVSpeedAlphaOffset.y, diffuseUVSpeedAlphaOffset.z, diffuseUVSpeedAlphaOffset.w).zzzz;
                o3.xyzw = (fxo_shader_fxo_precise_6606).xyzw;
                precise float4 fxo_shader_fxo_precise_6833 = asfloat(r0.xzxz) + (-float4(g_fogParams.m_innerBB.x, g_fogParams.m_innerBB.y, g_fogParams.m_innerBB.z, g_fogParams.m_innerBB.w).xyzw);
                r2.xyzw = asuint((fxo_shader_fxo_precise_6833)).xyzw;
                precise float4 fxo_shader_fxo_precise_7055 = saturate(asfloat(r2.xyzw) * float4(g_fogParams.m_outerBB.x, g_fogParams.m_outerBB.y, g_fogParams.m_outerBB.z, g_fogParams.m_outerBB.w).xyzw);
                r2.xyzw = asuint((fxo_shader_fxo_precise_7055)).xyzw;
                r2.xy = asuint((max(asfloat(r2.ywyy), asfloat(r2.xzxx)))).xy;
                r0.w = asuint((max(asfloat(r2.yyyy), asfloat(r2.xxxx)))).w;
                precise float4 fxo_shader_fxo_precise_7414 = mad((-asfloat(r0.yyyy)), (0.001f).xxxx, float4(g_fogParams.m_scatterStartEnabled.x, g_fogParams.m_scatterStartEnabled.y, g_fogParams.m_scatterStartEnabled.z, g_fogParams.m_scatterStartEnabled.w).zzzz);
                r1.x = asuint((fxo_shader_fxo_precise_7414)).x;
                precise float4 fxo_shader_fxo_precise_7695 = saturate(asfloat(r1.xxxx) * float4(g_fogParams.m_scatterStartEnabled.x, g_fogParams.m_scatterStartEnabled.y, g_fogParams.m_scatterStartEnabled.z, g_fogParams.m_scatterStartEnabled.w).wwww);
                r1.x = asuint((fxo_shader_fxo_precise_7695)).x;
                precise float4 fxo_shader_fxo_precise_7966 = asfloat(r0.wwww) * asfloat(r1.xxxx);
                r0.w = asuint((fxo_shader_fxo_precise_7966)).w;
                r1.x = asuint((asfloat((float4(0.0f, 0.0f, 0.0f, 0.0f) != float4(g_fogParams.m_colorEdgeFog.x, g_fogParams.m_colorEdgeFog.y, g_fogParams.m_colorEdgeFog.z, g_fogParams.m_colorEdgeFog.w).wwww) ? 0xffffffffu : 0u))).x;
                r0.w = (r0.wwww & r1.xxxx).w;
                precise float4 fxo_shader_fxo_precise_8338 = asfloat(r0.xyzx) + (-float4(g_cameraPos.x, g_cameraPos.y, g_cameraPos.z, g_cameraPos.w).xyzx);
                r2.xyz = asuint((fxo_shader_fxo_precise_8338)).xyz;
                precise float4 fxo_shader_fxo_precise_8518 = (-asfloat(r0.xyzx)) + float4(g_cameraPos.x, g_cameraPos.y, g_cameraPos.z, g_cameraPos.w).xyzx;
                r0.xyz = asuint((fxo_shader_fxo_precise_8518)).xyz;
                r1.x = asuint((asfloat(((0.001f).xxxx < abs(asfloat(r2.yyyy))) ? 0xffffffffu : 0u))).x;
                r1.x = asuint((asuint(asfloat(r1.xxxx)) != 0u ? asfloat(r2.yyyy) : (0.001f).xxxx)).x;
                r2.x = asuint((dot(asfloat(r2.xyzx).xyz, asfloat(r2.xyzx).xyz).xxxx)).x;
                precise float4 fxo_shader_fxo_precise_8953 = asfloat(r1.xxxx) * float4(g_fogParams.m_densityHeightFalloffDistance.x, g_fogParams.m_densityHeightFalloffDistance.y, g_fogParams.m_densityHeightFalloffDistance.z, g_fogParams.m_densityHeightFalloffDistance.w).yyyy;
                r1.x = asuint((fxo_shader_fxo_precise_8953)).x;
                r2.y = asuint((exp2((-asfloat(r1.xxxx))))).y;
                precise float4 fxo_shader_fxo_precise_9300 = (-asfloat(r2.yyyy)) + (1.0f).xxxx;
                r2.y = asuint((fxo_shader_fxo_precise_9300)).y;
                precise float4 fxo_shader_fxo_precise_9416 = asfloat(r2.yyyy) * float4(g_fogParamsView.x, g_fogParamsView.y, g_fogParamsView.z, g_fogParamsView.w).xxxx;
                r2.y = asuint((fxo_shader_fxo_precise_9416)).y;
                precise float4 fxo_shader_fxo_precise_9605 = asfloat(r2.yyyy) / asfloat(r1.xxxx);
                r1.x = asuint((fxo_shader_fxo_precise_9605)).x;
                r2.y = asuint((rsqrt(asfloat(r2.xxxx)))).y;
                precise float4 fxo_shader_fxo_precise_9771 = mad(asfloat(r2.xxxx), asfloat(r2.yyyy), (-float4(g_fogParams.m_densityHeightFalloffDistance.x, g_fogParams.m_densityHeightFalloffDistance.y, g_fogParams.m_densityHeightFalloffDistance.z, g_fogParams.m_densityHeightFalloffDistance.w).zzzz));
                r2.x = asuint((fxo_shader_fxo_precise_9771)).x;
                r2.x = asuint((max(asfloat(r2.xxxx), (0.0f).xxxx))).x;
                precise float4 fxo_shader_fxo_precise_10152 = asfloat(r1.xxxx) * asfloat(r2.xxxx);
                r1.x = asuint((fxo_shader_fxo_precise_10152)).x;
                r1.x = asuint((exp2((-asfloat(r1.xxxx))))).x;
                r1.x = asuint((min(asfloat(r1.xxxx), (1.0f).xxxx))).x;
                precise float4 fxo_shader_fxo_precise_10381 = (-asfloat(r1.xxxx)) + (1.0f).xxxx;
                r1.x = asuint((fxo_shader_fxo_precise_10381)).x;
                precise float4 fxo_shader_fxo_precise_10499 = (-asfloat(r1.xxxx)) + (1.0f).xxxx;
                r2.x = asuint((fxo_shader_fxo_precise_10499)).x;
                precise float4 fxo_shader_fxo_precise_10617 = mad(asfloat(r0.wwww), asfloat(r2.xxxx), asfloat(r1.xxxx));
                r0.w = asuint((fxo_shader_fxo_precise_10617)).w;
                precise float4 fxo_shader_fxo_precise_10759 = asfloat(r0.wwww) * float4(g_fogParams.m_colorEdgeFog.x, g_fogParams.m_colorEdgeFog.y, g_fogParams.m_colorEdgeFog.z, g_fogParams.m_colorEdgeFog.w).xyzx;
                r2.xyz = asuint((fxo_shader_fxo_precise_10759)).xyz;
                precise float4 fxo_shader_fxo_precise_10998 = mad((-asfloat(r0.wwww)), float4(g_fogParams.m_scatterStartEnabled.x, g_fogParams.m_scatterStartEnabled.y, g_fogParams.m_scatterStartEnabled.z, g_fogParams.m_scatterStartEnabled.w).yyyy, (1.0f).xxxx);
                r3.w = asuint((fxo_shader_fxo_precise_10998)).w;
                precise float4 fxo_shader_fxo_precise_11281 = asfloat(r2.xyzx) * float4(g_fogParams.m_scatterStartEnabled.x, g_fogParams.m_scatterStartEnabled.y, g_fogParams.m_scatterStartEnabled.z, g_fogParams.m_scatterStartEnabled.w).yyyy;
                r3.xyz = asuint((fxo_shader_fxo_precise_11281)).xyz;
                precise float4 fxo_shader_fxo_precise_11548 = mad(asfloat(r3.xyzx), float4(g_localFogForwardParams.x, g_localFogForwardParams.y, g_localFogForwardParams.z, g_localFogForwardParams.w).wwww, float4(g_localFogForwardParams.x, g_localFogForwardParams.y, g_localFogForwardParams.z, g_localFogForwardParams.w).xyzx);
                r2.xyz = asuint((fxo_shader_fxo_precise_11548)).xyz;
                precise float4 fxo_shader_fxo_precise_11900 = asfloat(r3.wwww) * float4(g_localFogForwardParams.x, g_localFogForwardParams.y, g_localFogForwardParams.z, g_localFogForwardParams.w).wwww;
                r2.w = asuint((fxo_shader_fxo_precise_11900)).w;
                r0.w = asuint((asfloat((float4(0.0f, 0.0f, 0.0f, 0.0f) != float4(g_localFogForwardEnable.x, g_localFogForwardEnable.y, g_localFogForwardEnable.z, g_localFogForwardEnable.w).xxxx) ? 0xffffffffu : 0u))).w;
                o4.xyzw = (asuint(asfloat(r0.wwww)) != 0u ? asfloat(r2.xyzw) : asfloat(r3.xyzw)).xyzw;
            }
        }
        else {
            if (fxo_selection0 == true) {
                uint4 r3 = 0u;

                v0.xyzw = input.position0;
                v1.x = asfloat(input.normal0);
                v2.xyzw = input.color0;
                v3.xy = input.texcoord0;

                precise float4 fxo_shader_fxo_precise_0 = float4(1.0f, 1.0f, 1.0f, 1.0f) / float4(g_atlasDescHM.grid.x, g_atlasDescHM.grid.y, g_atlasDescHM.grid.z, g_atlasDescHM.grid.w).zwzz;
                r0.xy = asuint((fxo_shader_fxo_precise_0)).xy;
                precise float4 fxo_shader_fxo_precise_207 = asfloat(r0.xyxx) + float4(-1.0f, -1.0f, 0.0f, 0.0f);
                r0.xy = asuint((fxo_shader_fxo_precise_207)).xy;
                precise float4 fxo_shader_fxo_precise_335 = v0.yyyy * float4(g_world[1][0], g_world[1][1], g_world[1][2], g_world[1][3]).xxxz;
                r0.zw = asuint((fxo_shader_fxo_precise_335)).zw;
                precise float4 fxo_shader_fxo_precise_499 = mad(v0.xxxx, float4(g_world[0][0], g_world[0][1], g_world[0][2], g_world[0][3]).xxxz, asfloat(r0.zzzw));
                r0.zw = asuint((fxo_shader_fxo_precise_499)).zw;
                precise float4 fxo_shader_fxo_precise_685 = mad(v0.zzzz, float4(g_world[2][0], g_world[2][1], g_world[2][2], g_world[2][3]).xxxz, asfloat(r0.zzzw));
                r0.zw = asuint((fxo_shader_fxo_precise_685)).zw;
                precise float4 fxo_shader_fxo_precise_871 = asfloat(r0.zzwz) + float4(g_world[3][0], g_world[3][1], g_world[3][2], g_world[3][3]).xxzx;
                r1.xz = asuint((fxo_shader_fxo_precise_871)).xz;
                r0.zw = asuint((max(asfloat(r1.xxxz), float4(g_atlasDescHM.bound.x, g_atlasDescHM.bound.y, g_atlasDescHM.bound.z, g_atlasDescHM.bound.w).xxxy))).zw;
                r0.zw = asuint((min(asfloat(r0.zzzw), float4(g_atlasDescHM.bound.x, g_atlasDescHM.bound.y, g_atlasDescHM.bound.z, g_atlasDescHM.bound.w).zzzw))).zw;
                precise float4 fxo_shader_fxo_precise_1350 = asfloat(r0.zzzw) + (-float4(g_atlasDescHM.bound.x, g_atlasDescHM.bound.y, g_atlasDescHM.bound.z, g_atlasDescHM.bound.w).xxxy);
                r0.zw = asuint((fxo_shader_fxo_precise_1350)).zw;
                precise float4 fxo_shader_fxo_precise_1560 = asfloat(r0.zwzz) * float4(g_atlasDescHM.grid.x, g_atlasDescHM.grid.y, g_atlasDescHM.grid.z, g_atlasDescHM.grid.w).xyxx;
                r2.xy = asuint((fxo_shader_fxo_precise_1560)).xy;
                r2.xy = asuint((floor(asfloat(r2.xyxx)))).xy;
                r2.xy = asuint((max(asfloat(r2.xyxx), float4(0.0f, 0.0f, 0.0f, 0.0f)))).xy;
                r0.xy = asuint((min(asfloat(r0.xyxx), asfloat(r2.xyxx)))).xy;
                precise float4 fxo_shader_fxo_precise_1957 = asfloat(r0.xyxx) + float4(0.5f, 0.5f, 0.0f, 0.0f);
                r2.xy = asuint((fxo_shader_fxo_precise_1957)).xy;
                precise float4 fxo_shader_fxo_precise_2091 = mad(asfloat(r0.zwzz), float4(g_atlasDescHM.grid.x, g_atlasDescHM.grid.y, g_atlasDescHM.grid.z, g_atlasDescHM.grid.w).xyxx, (-asfloat(r0.xyxx)));
                r0.xy = asuint((fxo_shader_fxo_precise_2091)).xy;
                precise float4 fxo_shader_fxo_precise_2319 = asfloat(r2.xxxy) * float4(g_atlasDescHM.grid.x, g_atlasDescHM.grid.y, g_atlasDescHM.grid.z, g_atlasDescHM.grid.w).zzzw;
                r0.zw = asuint((fxo_shader_fxo_precise_2319)).zw;
                r2.xyzw = asuint((tex2Dlod(atlasIndirectHMSampler, float4(asfloat(r0.zwzz).xy, 0.0f, (0.0f).xxxx.x)).xyzw)).xyzw;
                precise float4 fxo_shader_fxo_precise_2640 = asfloat(r2.xxxx) * float4(g_atlasDescHM.grid.x, g_atlasDescHM.grid.y, g_atlasDescHM.grid.z, g_atlasDescHM.grid.w).zzzz;
                r0.z = asuint((fxo_shader_fxo_precise_2640)).z;
                r3.y = asuint((floor(asfloat(r0.zzzz)))).y;
                precise float4 fxo_shader_fxo_precise_2889 = asfloat(r3.yyyy) / float4(g_atlasDescHM.grid.x, g_atlasDescHM.grid.y, g_atlasDescHM.grid.z, g_atlasDescHM.grid.w).zzzz;
                r0.z = asuint((fxo_shader_fxo_precise_2889)).z;
                precise float4 fxo_shader_fxo_precise_3090 = (-asfloat(r0.zzzz)) + asfloat(r2.xxxx);
                r0.z = asuint((fxo_shader_fxo_precise_3090)).z;
                r3.x = asuint((floor(asfloat(r0.zzzz)))).x;
                precise float4 fxo_shader_fxo_precise_3259 = asfloat(r3.xxxy) + float4(0.0f, 0.0f, 1.0f, 1.0f);
                r0.zw = asuint((fxo_shader_fxo_precise_3259)).zw;
                precise float4 fxo_shader_fxo_precise_3393 = mad(asfloat(r3.xyxx), float4(g_atlasDescHM.tex.x, g_atlasDescHM.tex.y, g_atlasDescHM.tex.z, g_atlasDescHM.tex.w).zzzz, float4(g_atlasDescHM.tex.x, g_atlasDescHM.tex.y, g_atlasDescHM.tex.z, g_atlasDescHM.tex.w).wwww);
                r2.xy = asuint((fxo_shader_fxo_precise_3393)).xy;
            }
        }
    }
    else {
        if (fxo_selection1 == true) {
            if (fxo_selection0 == true) {
                uint4 r3 = 0u;

                v0.xyzw = input.position0;
                v1.x = asfloat(input.normal0);
                v2.xyzw = input.color0;
                v3.xy = input.texcoord0;

                precise float4 fxo_shader_fxo_precise_0 = float4(1.0f, 1.0f, 1.0f, 1.0f) / float4(g_atlasDescHM.grid.x, g_atlasDescHM.grid.y, g_atlasDescHM.grid.z, g_atlasDescHM.grid.w).zwzz;
                r0.xy = asuint((fxo_shader_fxo_precise_0)).xy;
                precise float4 fxo_shader_fxo_precise_207 = asfloat(r0.xyxx) + float4(-1.0f, -1.0f, 0.0f, 0.0f);
                r0.xy = asuint((fxo_shader_fxo_precise_207)).xy;
                precise float4 fxo_shader_fxo_precise_335 = v0.yyyy * float4(g_world[1][0], g_world[1][1], g_world[1][2], g_world[1][3]).xxxz;
                r0.zw = asuint((fxo_shader_fxo_precise_335)).zw;
                precise float4 fxo_shader_fxo_precise_499 = mad(v0.xxxx, float4(g_world[0][0], g_world[0][1], g_world[0][2], g_world[0][3]).xxxz, asfloat(r0.zzzw));
                r0.zw = asuint((fxo_shader_fxo_precise_499)).zw;
                precise float4 fxo_shader_fxo_precise_685 = mad(v0.zzzz, float4(g_world[2][0], g_world[2][1], g_world[2][2], g_world[2][3]).xxxz, asfloat(r0.zzzw));
                r0.zw = asuint((fxo_shader_fxo_precise_685)).zw;
                precise float4 fxo_shader_fxo_precise_871 = asfloat(r0.zzwz) + float4(g_world[3][0], g_world[3][1], g_world[3][2], g_world[3][3]).xxzx;
                r1.xz = asuint((fxo_shader_fxo_precise_871)).xz;
                r0.zw = asuint((max(asfloat(r1.xxxz), float4(g_atlasDescHM.bound.x, g_atlasDescHM.bound.y, g_atlasDescHM.bound.z, g_atlasDescHM.bound.w).xxxy))).zw;
                r0.zw = asuint((min(asfloat(r0.zzzw), float4(g_atlasDescHM.bound.x, g_atlasDescHM.bound.y, g_atlasDescHM.bound.z, g_atlasDescHM.bound.w).zzzw))).zw;
                precise float4 fxo_shader_fxo_precise_1350 = asfloat(r0.zzzw) + (-float4(g_atlasDescHM.bound.x, g_atlasDescHM.bound.y, g_atlasDescHM.bound.z, g_atlasDescHM.bound.w).xxxy);
                r0.zw = asuint((fxo_shader_fxo_precise_1350)).zw;
                precise float4 fxo_shader_fxo_precise_1560 = asfloat(r0.zwzz) * float4(g_atlasDescHM.grid.x, g_atlasDescHM.grid.y, g_atlasDescHM.grid.z, g_atlasDescHM.grid.w).xyxx;
                r2.xy = asuint((fxo_shader_fxo_precise_1560)).xy;
                r2.xy = asuint((floor(asfloat(r2.xyxx)))).xy;
                r2.xy = asuint((max(asfloat(r2.xyxx), float4(0.0f, 0.0f, 0.0f, 0.0f)))).xy;
                r0.xy = asuint((min(asfloat(r0.xyxx), asfloat(r2.xyxx)))).xy;
                precise float4 fxo_shader_fxo_precise_1957 = asfloat(r0.xyxx) + float4(0.5f, 0.5f, 0.0f, 0.0f);
                r2.xy = asuint((fxo_shader_fxo_precise_1957)).xy;
                precise float4 fxo_shader_fxo_precise_2091 = mad(asfloat(r0.zwzz), float4(g_atlasDescHM.grid.x, g_atlasDescHM.grid.y, g_atlasDescHM.grid.z, g_atlasDescHM.grid.w).xyxx, (-asfloat(r0.xyxx)));
                r0.xy = asuint((fxo_shader_fxo_precise_2091)).xy;
                precise float4 fxo_shader_fxo_precise_2319 = asfloat(r2.xxxy) * float4(g_atlasDescHM.grid.x, g_atlasDescHM.grid.y, g_atlasDescHM.grid.z, g_atlasDescHM.grid.w).zzzw;
                r0.zw = asuint((fxo_shader_fxo_precise_2319)).zw;
                r2.xyzw = asuint((tex2Dlod(atlasIndirectHMSampler, float4(asfloat(r0.zwzz).xy, 0.0f, (0.0f).xxxx.x)).xyzw)).xyzw;
                precise float4 fxo_shader_fxo_precise_2640 = asfloat(r2.xxxx) * float4(g_atlasDescHM.grid.x, g_atlasDescHM.grid.y, g_atlasDescHM.grid.z, g_atlasDescHM.grid.w).zzzz;
                r0.z = asuint((fxo_shader_fxo_precise_2640)).z;
                r3.y = asuint((floor(asfloat(r0.zzzz)))).y;
                precise float4 fxo_shader_fxo_precise_2889 = asfloat(r3.yyyy) / float4(g_atlasDescHM.grid.x, g_atlasDescHM.grid.y, g_atlasDescHM.grid.z, g_atlasDescHM.grid.w).zzzz;
                r0.z = asuint((fxo_shader_fxo_precise_2889)).z;
                precise float4 fxo_shader_fxo_precise_3090 = (-asfloat(r0.zzzz)) + asfloat(r2.xxxx);
                r0.z = asuint((fxo_shader_fxo_precise_3090)).z;
                r3.x = asuint((floor(asfloat(r0.zzzz)))).x;
                precise float4 fxo_shader_fxo_precise_3259 = asfloat(r3.xxxy) + float4(0.0f, 0.0f, 1.0f, 1.0f);
                r0.zw = asuint((fxo_shader_fxo_precise_3259)).zw;
                precise float4 fxo_shader_fxo_precise_3393 = mad(asfloat(r3.xyxx), float4(g_atlasDescHM.tex.x, g_atlasDescHM.tex.y, g_atlasDescHM.tex.z, g_atlasDescHM.tex.w).zzzz, float4(g_atlasDescHM.tex.x, g_atlasDescHM.tex.y, g_atlasDescHM.tex.z, g_atlasDescHM.tex.w).wwww);
                r2.xy = asuint((fxo_shader_fxo_precise_3393)).xy;
                precise float4 fxo_shader_fxo_precise_3693 = asfloat(r2.xyxx) + float4(0.5f, 0.5f, 0.0f, 0.0f);
                r2.xy = asuint((fxo_shader_fxo_precise_3693)).xy;
                precise float4 fxo_shader_fxo_precise_3827 = asfloat(r2.xyxx) * float4(g_atlasDescHM.tex.x, g_atlasDescHM.tex.y, g_atlasDescHM.tex.z, g_atlasDescHM.tex.w).xyxx;
                r2.xy = asuint((fxo_shader_fxo_precise_3827)).xy;
                precise float4 fxo_shader_fxo_precise_4026 = mad(asfloat(r0.zzzw), float4(g_atlasDescHM.tex.x, g_atlasDescHM.tex.y, g_atlasDescHM.tex.z, g_atlasDescHM.tex.w).zzzz, (-float4(g_atlasDescHM.tex.x, g_atlasDescHM.tex.y, g_atlasDescHM.tex.z, g_atlasDescHM.tex.w).wwww));
                r0.zw = asuint((fxo_shader_fxo_precise_4026)).zw;
                precise float4 fxo_shader_fxo_precise_4329 = asfloat(r0.zzzw) + float4(0.0f, 0.0f, -0.5f, -0.5f);
                r0.zw = asuint((fxo_shader_fxo_precise_4329)).zw;
                precise float4 fxo_shader_fxo_precise_4463 = mad(asfloat(r0.zzzw), float4(g_atlasDescHM.tex.x, g_atlasDescHM.tex.y, g_atlasDescHM.tex.z, g_atlasDescHM.tex.w).xxxy, (-asfloat(r2.xxxy)));
                r0.zw = asuint((fxo_shader_fxo_precise_4463)).zw;
                precise float4 fxo_shader_fxo_precise_4687 = mad(asfloat(r0.xyxx), asfloat(r0.zwzz), asfloat(r2.xyxx));
                r0.xy = asuint((fxo_shader_fxo_precise_4687)).xy;
                r0.xyzw = asuint((tex2Dlod(atlasTilesHMSampler, float4(asfloat(r0.xyxx).xy, 0.0f, (0.0f).xxxx.x)).xyzw)).xyzw;
                precise float4 fxo_shader_fxo_precise_4944 = asfloat(r0.xxxx) + float4(asfloat((g_enableVisTunnel) ? 0xffffffffu : 0u), overTerrainHeight, 0.0f, 0.0f).yyyy;
                r0.x = asuint((fxo_shader_fxo_precise_4944)).x;
                precise float4 fxo_shader_fxo_precise_5137 = asfloat(r0.xxxx) + v0.yyyy;
                r1.y = asuint((fxo_shader_fxo_precise_5137)).y;
                precise float4 fxo_shader_fxo_precise_5246 = asfloat(r1.yyyy) * float4(g_viewProjMat[1][0], g_viewProjMat[1][1], g_viewProjMat[1][2], g_viewProjMat[1][3]).xyzw;
                r0.xyzw = asuint((fxo_shader_fxo_precise_5246)).xyzw;
                precise float4 fxo_shader_fxo_precise_5449 = mad(asfloat(r1.xxxx), float4(g_viewProjMat[0][0], g_viewProjMat[0][1], g_viewProjMat[0][2], g_viewProjMat[0][3]).xyzw, asfloat(r0.xyzw));
                r0.xyzw = asuint((fxo_shader_fxo_precise_5449)).xyzw;
                precise float4 fxo_shader_fxo_precise_5674 = mad(asfloat(r1.zzzz), float4(g_viewProjMat[2][0], g_viewProjMat[2][1], g_viewProjMat[2][2], g_viewProjMat[2][3]).xyzw, asfloat(r0.xyzw));
                r0.xyzw = asuint((fxo_shader_fxo_precise_5674)).xyzw;
                precise float4 fxo_shader_fxo_precise_5899 = asfloat(r0.xyzw) + float4(g_viewProjMat[3][0], g_viewProjMat[3][1], g_viewProjMat[3][2], g_viewProjMat[3][3]).xyzw;
                r0.xyzw = asuint((fxo_shader_fxo_precise_5899)).xyzw;
                precise float4 fxo_shader_fxo_precise_6102 = asfloat(r0.wwww) * asfloat(r0.zzzz);
                r0.z = asuint((fxo_shader_fxo_precise_6102)).z;
                precise float4 fxo_shader_fxo_precise_6220 = asfloat(r0.wwww) + float4(diffuseUVSpeedAlphaOffset.x, diffuseUVSpeedAlphaOffset.y, diffuseUVSpeedAlphaOffset.z, diffuseUVSpeedAlphaOffset.w).wwww;
                r1.w = asuint((fxo_shader_fxo_precise_6220)).w;
                o0.xyw = (asfloat(r0.xyxw)).xyw;
                precise float4 fxo_shader_fxo_precise_6486 = asfloat(r0.zzzz) / asfloat(r1.wwww);
                o0.z = (fxo_shader_fxo_precise_6486).z;
                o5.xyzw = (asfloat(r1.xyzw)).xyzw;
                precise float4 fxo_shader_fxo_precise_6635 = v3.xyxx + float4(phase_UV_Speed_Scale.x, phase_UV_Speed_Scale.y, phase_UV_Speed_Scale.z, phase_UV_Speed_Scale.w).xyxx;
                r0.xy = asuint((fxo_shader_fxo_precise_6635)).xy;
                precise float4 fxo_shader_fxo_precise_6837 = asfloat(r0.xxxy) * float4(phase_UV_Speed_Scale.x, phase_UV_Speed_Scale.y, phase_UV_Speed_Scale.z, phase_UV_Speed_Scale.w).zzzw;
                o1.zw = (fxo_shader_fxo_precise_6837).zw;
                precise float4 fxo_shader_fxo_precise_7040 = v3.xyxx + float4(diffuseUVSpeedAlphaOffset.x, diffuseUVSpeedAlphaOffset.y, diffuseUVSpeedAlphaOffset.z, diffuseUVSpeedAlphaOffset.w).xyxx;
                o1.xy = (fxo_shader_fxo_precise_7040).xy;
                precise float4 fxo_shader_fxo_precise_7254 = v3.xyxx + float4(distortion_UV_Speed_Amount.x, distortion_UV_Speed_Amount.y, distortion_UV_Speed_Amount.z, distortion_UV_Speed_Amount.w).xyxx;
                r0.xy = asuint((fxo_shader_fxo_precise_7254)).xy;
                precise float4 fxo_shader_fxo_precise_7480 = asfloat(r0.xyxx) * float4(opacity_UV_Distortion_Amount.x, opacity_UV_Distortion_Amount.y, opacity_UV_Distortion_Amount.z, opacity_UV_Distortion_Amount.w).zwzz;
                o2.xy = (fxo_shader_fxo_precise_7480).xy;
                precise float4 fxo_shader_fxo_precise_7715 = v3.xyxx + float4(opacity_UV_Speed_Scale.x, opacity_UV_Speed_Scale.y, opacity_UV_Speed_Scale.z, opacity_UV_Speed_Scale.w).xyxx;
                r0.xy = asuint((fxo_shader_fxo_precise_7715)).xy;
                precise float4 fxo_shader_fxo_precise_7925 = asfloat(r0.xxxy) * float4(opacity_UV_Speed_Scale.x, opacity_UV_Speed_Scale.y, opacity_UV_Speed_Scale.z, opacity_UV_Speed_Scale.w).zzzw;
                o2.zw = (fxo_shader_fxo_precise_7925).zw;
                r0.y = (asuint(v1.xxxx) >> ((8u).xxxx & 31u)).y;
                r0.z = (asuint(v1.xxxx) >> ((16u).xxxx & 31u)).z;
                r0.xy = (r0.yzyy & uint4(255u, 255u, 0u, 0u)).xy;
                r0.yz = asuint((float4(r0.xxyx))).yz;
                r0.w = (asuint(v1.xxxx) & (255u).xxxx).w;
                r0.x = asuint((float4(r0.wwww))).x;
                precise float4 fxo_shader_fxo_precise_8425 = mad(asfloat(r0.xyzx), float4(0.007874016f, 0.007874016f, 0.007874016f, 0.0f), float4(-1.0f, -1.0f, -1.0f, 0.0f));
                r0.xyz = asuint((fxo_shader_fxo_precise_8425)).xyz;
                precise float4 fxo_shader_fxo_precise_8597 = asfloat(r0.yyyy) * float4(g_world[1][0], g_world[1][1], g_world[1][2], g_world[1][3]).yzxy;
                r2.xyz = asuint((fxo_shader_fxo_precise_8597)).xyz;
                precise float4 fxo_shader_fxo_precise_8774 = mad(asfloat(r0.xxxx), float4(g_world[0][0], g_world[0][1], g_world[0][2], g_world[0][3]).yzyx, asfloat(r2.xyxz));
                r0.xyw = asuint((fxo_shader_fxo_precise_8774)).xyw;
                precise float4 fxo_shader_fxo_precise_8973 = mad(asfloat(r0.zzzz), float4(g_world[2][0], g_world[2][1], g_world[2][2], g_world[2][3]).yzxy, asfloat(r0.xywx));
                r0.xyz = asuint((fxo_shader_fxo_precise_8973)).xyz;
                r0.w = asuint((dot(asfloat(r0.xyzx).xyz, asfloat(r0.xyzx).xyz).xxxx)).w;
                r0.w = asuint((rsqrt(asfloat(r0.wwww)))).w;
                precise float4 fxo_shader_fxo_precise_9297 = asfloat(r0.wwww) * asfloat(r0.xxyz);
                r0.yzw = asuint((fxo_shader_fxo_precise_9297)).yzw;
                r0.x = asuint(((1.0f).xxxx)).x;
                r2.x = asuint((dot(float4(g_sh9[0].x, g_sh9[0].y, g_sh9[0].z, g_sh9[0].w).xyzw.xyzw, asfloat(r0.xyzw).xyzw).xxxx)).x;
                r2.y = asuint((dot(float4(g_sh9[1].x, g_sh9[1].y, g_sh9[1].z, g_sh9[1].w).xyzw.xyzw, asfloat(r0.xyzw).xyzw).xxxx)).y;
                r2.z = asuint((dot(float4(g_sh9[2].x, g_sh9[2].y, g_sh9[2].z, g_sh9[2].w).xyzw.xyzw, asfloat(r0.xyzw).xyzw).xxxx)).z;
                r2.xyz = asuint((max(asfloat(r2.xyzx), float4(1e-04f, 1e-04f, 1e-04f, 0.0f)))).xyz;
                precise float4 fxo_shader_fxo_precise_9903 = asfloat(r2.xyzx) * float4(lightMultipliers.x, lightMultipliers.y, lightMultipliers.z, lightMultipliers.w).zzzz;
                r2.xyz = asuint((fxo_shader_fxo_precise_9903)).xyz;
                precise float4 fxo_shader_fxo_precise_10100 = mad(float4(lightMultipliers.x, lightMultipliers.y, lightMultipliers.z, lightMultipliers.w).yyyy, float4(g_sunLight.m_color.x, g_sunLight.m_color.y, g_sunLight.m_color.z, g_sunLight.m_color.w).xyzx, asfloat(r2.xyzx));
                r2.xyz = asuint((fxo_shader_fxo_precise_10100)).xyz;
                precise float4 fxo_shader_fxo_precise_10404 = asfloat(r2.xyzx) + float4(g_visibilityTunnelCompensation, selfIllumLight.x, selfIllumLight.y, selfIllumLight.z).yzwy;
                r2.xyz = asuint((fxo_shader_fxo_precise_10404)).xyz;
                precise float4 fxo_shader_fxo_precise_10609 = asfloat(r2.xyzx) * v2.xyzx;
                r2.xyz = asuint((fxo_shader_fxo_precise_10609)).xyz;
                r2.w = asuint((v2.wwww)).w;
                precise float4 fxo_shader_fxo_precise_10756 = asfloat(r2.xyzw) * float4(TintlColor.x, TintlColor.y, TintlColor.z, TintlColor.w).xyzw;
                r2.xyzw = asuint((fxo_shader_fxo_precise_10756)).xyzw;
                precise float4 fxo_shader_fxo_precise_10933 = asfloat(r2.xyzw) * float4(diffuseUVSpeedAlphaOffset.x, diffuseUVSpeedAlphaOffset.y, diffuseUVSpeedAlphaOffset.z, diffuseUVSpeedAlphaOffset.w).zzzz;
                o3.xyzw = (fxo_shader_fxo_precise_10933).xyzw;
                precise float4 fxo_shader_fxo_precise_11162 = mad((-asfloat(r1.yyyy)), (0.001f).xxxx, float4(g_fogParams.m_scatterStartEnabled.x, g_fogParams.m_scatterStartEnabled.y, g_fogParams.m_scatterStartEnabled.z, g_fogParams.m_scatterStartEnabled.w).zzzz);
                r0.x = asuint((fxo_shader_fxo_precise_11162)).x;
                precise float4 fxo_shader_fxo_precise_11445 = saturate(asfloat(r0.xxxx) * float4(g_fogParams.m_scatterStartEnabled.x, g_fogParams.m_scatterStartEnabled.y, g_fogParams.m_scatterStartEnabled.z, g_fogParams.m_scatterStartEnabled.w).wwww);
                r0.x = asuint((fxo_shader_fxo_precise_11445)).x;
                precise float4 fxo_shader_fxo_precise_11718 = asfloat(r1.xzxz) + (-float4(g_fogParams.m_innerBB.x, g_fogParams.m_innerBB.y, g_fogParams.m_innerBB.z, g_fogParams.m_innerBB.w).xyzw);
                r2.xyzw = asuint((fxo_shader_fxo_precise_11718)).xyzw;
                precise float4 fxo_shader_fxo_precise_11942 = saturate(asfloat(r2.xyzw) * float4(g_fogParams.m_outerBB.x, g_fogParams.m_outerBB.y, g_fogParams.m_outerBB.z, g_fogParams.m_outerBB.w).xyzw);
                r2.xyzw = asuint((fxo_shader_fxo_precise_11942)).xyzw;
                r2.xy = asuint((max(asfloat(r2.ywyy), asfloat(r2.xzxx)))).xy;
                r1.w = asuint((max(asfloat(r2.yyyy), asfloat(r2.xxxx)))).w;
                precise float4 fxo_shader_fxo_precise_12303 = asfloat(r0.xxxx) * asfloat(r1.wwww);
                r0.x = asuint((fxo_shader_fxo_precise_12303)).x;
                r1.w = asuint((asfloat((float4(0.0f, 0.0f, 0.0f, 0.0f) != float4(g_fogParams.m_colorEdgeFog.x, g_fogParams.m_colorEdgeFog.y, g_fogParams.m_colorEdgeFog.z, g_fogParams.m_colorEdgeFog.w).wwww) ? 0xffffffffu : 0u))).w;
                r0.x = (r0.xxxx & r1.wwww).x;
                precise float4 fxo_shader_fxo_precise_12677 = asfloat(r1.xyzx) + (-float4(g_cameraPos.x, g_cameraPos.y, g_cameraPos.z, g_cameraPos.w).xyzx);
                r2.xyz = asuint((fxo_shader_fxo_precise_12677)).xyz;
                precise float4 fxo_shader_fxo_precise_12859 = (-asfloat(r1.xyzx)) + float4(g_cameraPos.x, g_cameraPos.y, g_cameraPos.z, g_cameraPos.w).xyzx;
                r1.xyz = asuint((fxo_shader_fxo_precise_12859)).xyz;
                r1.w = asuint((asfloat(((0.001f).xxxx < abs(asfloat(r2.yyyy))) ? 0xffffffffu : 0u))).w;
                r1.w = asuint((asuint(asfloat(r1.wwww)) != 0u ? asfloat(r2.yyyy) : (0.001f).xxxx)).w;
                r2.x = asuint((dot(asfloat(r2.xyzx).xyz, asfloat(r2.xyzx).xyz).xxxx)).x;
                precise float4 fxo_shader_fxo_precise_13296 = asfloat(r1.wwww) * float4(g_fogParams.m_densityHeightFalloffDistance.x, g_fogParams.m_densityHeightFalloffDistance.y, g_fogParams.m_densityHeightFalloffDistance.z, g_fogParams.m_densityHeightFalloffDistance.w).yyyy;
                r1.w = asuint((fxo_shader_fxo_precise_13296)).w;
                r2.y = asuint((exp2((-asfloat(r1.wwww))))).y;
                precise float4 fxo_shader_fxo_precise_13645 = (-asfloat(r2.yyyy)) + (1.0f).xxxx;
                r2.y = asuint((fxo_shader_fxo_precise_13645)).y;
                precise float4 fxo_shader_fxo_precise_13763 = asfloat(r2.yyyy) * float4(g_fogParamsView.x, g_fogParamsView.y, g_fogParamsView.z, g_fogParamsView.w).xxxx;
                r2.y = asuint((fxo_shader_fxo_precise_13763)).y;
                precise float4 fxo_shader_fxo_precise_13954 = asfloat(r2.yyyy) / asfloat(r1.wwww);
                r1.w = asuint((fxo_shader_fxo_precise_13954)).w;
                r2.y = asuint((rsqrt(asfloat(r2.xxxx)))).y;
                precise float4 fxo_shader_fxo_precise_14122 = mad(asfloat(r2.xxxx), asfloat(r2.yyyy), (-float4(g_fogParams.m_densityHeightFalloffDistance.x, g_fogParams.m_densityHeightFalloffDistance.y, g_fogParams.m_densityHeightFalloffDistance.z, g_fogParams.m_densityHeightFalloffDistance.w).zzzz));
                r2.x = asuint((fxo_shader_fxo_precise_14122)).x;
                r2.x = asuint((max(asfloat(r2.xxxx), (0.0f).xxxx))).x;
                precise float4 fxo_shader_fxo_precise_14505 = asfloat(r1.wwww) * asfloat(r2.xxxx);
                r1.w = asuint((fxo_shader_fxo_precise_14505)).w;
                r1.w = asuint((exp2((-asfloat(r1.wwww))))).w;
                r1.w = asuint((min(asfloat(r1.wwww), (1.0f).xxxx))).w;
                precise float4 fxo_shader_fxo_precise_14734 = (-asfloat(r1.wwww)) + (1.0f).xxxx;
                r1.w = asuint((fxo_shader_fxo_precise_14734)).w;
                precise float4 fxo_shader_fxo_precise_14852 = (-asfloat(r1.wwww)) + (1.0f).xxxx;
                r2.x = asuint((fxo_shader_fxo_precise_14852)).x;
                precise float4 fxo_shader_fxo_precise_14970 = mad(asfloat(r0.xxxx), asfloat(r2.xxxx), asfloat(r1.wwww));
                r0.x = asuint((fxo_shader_fxo_precise_14970)).x;
                precise float4 fxo_shader_fxo_precise_15112 = asfloat(r0.xxxx) * float4(g_fogParams.m_colorEdgeFog.x, g_fogParams.m_colorEdgeFog.y, g_fogParams.m_colorEdgeFog.z, g_fogParams.m_colorEdgeFog.w).xyzx;
                r2.xyz = asuint((fxo_shader_fxo_precise_15112)).xyz;
                precise float4 fxo_shader_fxo_precise_15351 = mad((-asfloat(r0.xxxx)), float4(g_fogParams.m_scatterStartEnabled.x, g_fogParams.m_scatterStartEnabled.y, g_fogParams.m_scatterStartEnabled.z, g_fogParams.m_scatterStartEnabled.w).yyyy, (1.0f).xxxx);
                r3.w = asuint((fxo_shader_fxo_precise_15351)).w;
                precise float4 fxo_shader_fxo_precise_15634 = asfloat(r2.xyzx) * float4(g_fogParams.m_scatterStartEnabled.x, g_fogParams.m_scatterStartEnabled.y, g_fogParams.m_scatterStartEnabled.z, g_fogParams.m_scatterStartEnabled.w).yyyy;
                r3.xyz = asuint((fxo_shader_fxo_precise_15634)).xyz;
                precise float4 fxo_shader_fxo_precise_15901 = mad(asfloat(r3.xyzx), float4(g_localFogForwardParams.x, g_localFogForwardParams.y, g_localFogForwardParams.z, g_localFogForwardParams.w).wwww, float4(g_localFogForwardParams.x, g_localFogForwardParams.y, g_localFogForwardParams.z, g_localFogForwardParams.w).xyzx);
                r2.xyz = asuint((fxo_shader_fxo_precise_15901)).xyz;
                precise float4 fxo_shader_fxo_precise_16253 = asfloat(r3.wwww) * float4(g_localFogForwardParams.x, g_localFogForwardParams.y, g_localFogForwardParams.z, g_localFogForwardParams.w).wwww;
                r2.w = asuint((fxo_shader_fxo_precise_16253)).w;
                r0.x = asuint((asfloat((float4(0.0f, 0.0f, 0.0f, 0.0f) != float4(g_localFogForwardEnable.x, g_localFogForwardEnable.y, g_localFogForwardEnable.z, g_localFogForwardEnable.w).xxxx) ? 0xffffffffu : 0u))).x;
                o4.xyzw = (asuint(asfloat(r0.xxxx)) != 0u ? asfloat(r2.xyzw) : asfloat(r3.xyzw)).xyzw;
            }
            else {
                uint4 r3 = 0u;

                v0.xyzw = input.position0;
                v1.x = asfloat(input.normal0);
                v2.xyzw = input.color0;
                v3.xy = input.texcoord0;

                precise float4 fxo_shader_fxo_precise_0 = v0.yyyy * float4(g_world[1][0], g_world[1][1], g_world[1][2], g_world[1][3]).xyzx;
                r0.xyz = asuint((fxo_shader_fxo_precise_0)).xyz;
                precise float4 fxo_shader_fxo_precise_162 = mad(v0.xxxx, float4(g_world[0][0], g_world[0][1], g_world[0][2], g_world[0][3]).xyzx, asfloat(r0.xyzx));
                r0.xyz = asuint((fxo_shader_fxo_precise_162)).xyz;
                precise float4 fxo_shader_fxo_precise_350 = mad(v0.zzzz, float4(g_world[2][0], g_world[2][1], g_world[2][2], g_world[2][3]).xyzx, asfloat(r0.xyzx));
                r0.xyz = asuint((fxo_shader_fxo_precise_350)).xyz;
                precise float4 fxo_shader_fxo_precise_538 = asfloat(r0.xyzx) + float4(g_world[3][0], g_world[3][1], g_world[3][2], g_world[3][3]).xyzx;
                r0.xyz = asuint((fxo_shader_fxo_precise_538)).xyz;
                precise float4 fxo_shader_fxo_precise_713 = asfloat(r0.yyyy) * float4(g_viewProjMat[1][0], g_viewProjMat[1][1], g_viewProjMat[1][2], g_viewProjMat[1][3]).xyzw;
                r1.xyzw = asuint((fxo_shader_fxo_precise_713)).xyzw;
                precise float4 fxo_shader_fxo_precise_914 = mad(asfloat(r0.xxxx), float4(g_viewProjMat[0][0], g_viewProjMat[0][1], g_viewProjMat[0][2], g_viewProjMat[0][3]).xyzw, asfloat(r1.xyzw));
                r1.xyzw = asuint((fxo_shader_fxo_precise_914)).xyzw;
                precise float4 fxo_shader_fxo_precise_1137 = mad(asfloat(r0.zzzz), float4(g_viewProjMat[2][0], g_viewProjMat[2][1], g_viewProjMat[2][2], g_viewProjMat[2][3]).xyzw, asfloat(r1.xyzw));
                r1.xyzw = asuint((fxo_shader_fxo_precise_1137)).xyzw;
                precise float4 fxo_shader_fxo_precise_1362 = asfloat(r1.xyzw) + float4(g_viewProjMat[3][0], g_viewProjMat[3][1], g_viewProjMat[3][2], g_viewProjMat[3][3]).xyzw;
                r1.xyzw = asuint((fxo_shader_fxo_precise_1362)).xyzw;
                precise float4 fxo_shader_fxo_precise_1565 = asfloat(r1.wwww) * asfloat(r1.zzzz);
                r1.z = asuint((fxo_shader_fxo_precise_1565)).z;
                precise float4 fxo_shader_fxo_precise_1683 = asfloat(r1.wwww) + float4(diffuseUVSpeedAlphaOffset.x, diffuseUVSpeedAlphaOffset.y, diffuseUVSpeedAlphaOffset.z, diffuseUVSpeedAlphaOffset.w).wwww;
                r0.w = asuint((fxo_shader_fxo_precise_1683)).w;
                o0.xyw = (asfloat(r1.xyxw)).xyw;
                precise float4 fxo_shader_fxo_precise_1949 = asfloat(r1.zzzz) / asfloat(r0.wwww);
                o0.z = (fxo_shader_fxo_precise_1949).z;
                o5.xyzw = (asfloat(r0.xyzw)).xyzw;
                precise float4 fxo_shader_fxo_precise_2098 = v3.xyxx + float4(phase_UV_Speed_Scale.x, phase_UV_Speed_Scale.y, phase_UV_Speed_Scale.z, phase_UV_Speed_Scale.w).xyxx;
                r1.xy = asuint((fxo_shader_fxo_precise_2098)).xy;
                precise float4 fxo_shader_fxo_precise_2300 = asfloat(r1.xxxy) * float4(phase_UV_Speed_Scale.x, phase_UV_Speed_Scale.y, phase_UV_Speed_Scale.z, phase_UV_Speed_Scale.w).zzzw;
                o1.zw = (fxo_shader_fxo_precise_2300).zw;
                precise float4 fxo_shader_fxo_precise_2503 = v3.xyxx + float4(diffuseUVSpeedAlphaOffset.x, diffuseUVSpeedAlphaOffset.y, diffuseUVSpeedAlphaOffset.z, diffuseUVSpeedAlphaOffset.w).xyxx;
                o1.xy = (fxo_shader_fxo_precise_2503).xy;
                precise float4 fxo_shader_fxo_precise_2717 = v3.xyxx + float4(distortion_UV_Speed_Amount.x, distortion_UV_Speed_Amount.y, distortion_UV_Speed_Amount.z, distortion_UV_Speed_Amount.w).xyxx;
                r1.xy = asuint((fxo_shader_fxo_precise_2717)).xy;
                precise float4 fxo_shader_fxo_precise_2943 = asfloat(r1.xyxx) * float4(opacity_UV_Distortion_Amount.x, opacity_UV_Distortion_Amount.y, opacity_UV_Distortion_Amount.z, opacity_UV_Distortion_Amount.w).zwzz;
                o2.xy = (fxo_shader_fxo_precise_2943).xy;
                precise float4 fxo_shader_fxo_precise_3178 = v3.xyxx + float4(opacity_UV_Speed_Scale.x, opacity_UV_Speed_Scale.y, opacity_UV_Speed_Scale.z, opacity_UV_Speed_Scale.w).xyxx;
                r1.xy = asuint((fxo_shader_fxo_precise_3178)).xy;
                precise float4 fxo_shader_fxo_precise_3388 = asfloat(r1.xxxy) * float4(opacity_UV_Speed_Scale.x, opacity_UV_Speed_Scale.y, opacity_UV_Speed_Scale.z, opacity_UV_Speed_Scale.w).zzzw;
                o2.zw = (fxo_shader_fxo_precise_3388).zw;
                r1.y = (asuint(v1.xxxx) >> ((8u).xxxx & 31u)).y;
                r1.z = (asuint(v1.xxxx) >> ((16u).xxxx & 31u)).z;
                r1.xy = (r1.yzyy & uint4(255u, 255u, 0u, 0u)).xy;
                r1.yz = asuint((float4(r1.xxyx))).yz;
                r0.w = (asuint(v1.xxxx) & (255u).xxxx).w;
                r1.x = asuint((float4(r0.wwww))).x;
                precise float4 fxo_shader_fxo_precise_3888 = mad(asfloat(r1.xyzx), float4(0.007874016f, 0.007874016f, 0.007874016f, 0.0f), float4(-1.0f, -1.0f, -1.0f, 0.0f));
                r1.xyz = asuint((fxo_shader_fxo_precise_3888)).xyz;
                precise float4 fxo_shader_fxo_precise_4052 = asfloat(r1.yyyy) * float4(g_world[1][0], g_world[1][1], g_world[1][2], g_world[1][3]).yzxy;
                r2.xyz = asuint((fxo_shader_fxo_precise_4052)).xyz;
                precise float4 fxo_shader_fxo_precise_4229 = mad(asfloat(r1.xxxx), float4(g_world[0][0], g_world[0][1], g_world[0][2], g_world[0][3]).yzyx, asfloat(r2.xyxz));
                r1.xyw = asuint((fxo_shader_fxo_precise_4229)).xyw;
                precise float4 fxo_shader_fxo_precise_4428 = mad(asfloat(r1.zzzz), float4(g_world[2][0], g_world[2][1], g_world[2][2], g_world[2][3]).yzxy, asfloat(r1.xywx));
                r1.xyz = asuint((fxo_shader_fxo_precise_4428)).xyz;
                r0.w = asuint((dot(asfloat(r1.xyzx).xyz, asfloat(r1.xyzx).xyz).xxxx)).w;
                r0.w = asuint((rsqrt(asfloat(r0.wwww)))).w;
                precise float4 fxo_shader_fxo_precise_4752 = asfloat(r0.wwww) * asfloat(r1.xxyz);
                r1.yzw = asuint((fxo_shader_fxo_precise_4752)).yzw;
                r1.x = asuint(((1.0f).xxxx)).x;
                r2.x = asuint((dot(float4(g_sh9[0].x, g_sh9[0].y, g_sh9[0].z, g_sh9[0].w).xyzw.xyzw, asfloat(r1.xyzw).xyzw).xxxx)).x;
                r2.y = asuint((dot(float4(g_sh9[1].x, g_sh9[1].y, g_sh9[1].z, g_sh9[1].w).xyzw.xyzw, asfloat(r1.xyzw).xyzw).xxxx)).y;
                r2.z = asuint((dot(float4(g_sh9[2].x, g_sh9[2].y, g_sh9[2].z, g_sh9[2].w).xyzw.xyzw, asfloat(r1.xyzw).xyzw).xxxx)).z;
                r2.xyz = asuint((max(asfloat(r2.xyzx), float4(1e-04f, 1e-04f, 1e-04f, 0.0f)))).xyz;
                precise float4 fxo_shader_fxo_precise_5356 = asfloat(r2.xyzx) * float4(lightMultipliers.x, lightMultipliers.y, lightMultipliers.z, lightMultipliers.w).zzzz;
                r2.xyz = asuint((fxo_shader_fxo_precise_5356)).xyz;
                precise float4 fxo_shader_fxo_precise_5553 = mad(float4(lightMultipliers.x, lightMultipliers.y, lightMultipliers.z, lightMultipliers.w).yyyy, float4(g_sunLight.m_color.x, g_sunLight.m_color.y, g_sunLight.m_color.z, g_sunLight.m_color.w).xyzx, asfloat(r2.xyzx));
                r2.xyz = asuint((fxo_shader_fxo_precise_5553)).xyz;
                precise float4 fxo_shader_fxo_precise_5855 = asfloat(r2.xyzx) + float4(g_visibilityTunnelCompensation, selfIllumLight.x, selfIllumLight.y, selfIllumLight.z).yzwy;
                r2.xyz = asuint((fxo_shader_fxo_precise_5855)).xyz;
                precise float4 fxo_shader_fxo_precise_6058 = asfloat(r2.xyzx) * v2.xyzx;
                r2.xyz = asuint((fxo_shader_fxo_precise_6058)).xyz;
                r2.w = asuint((v2.wwww)).w;
                precise float4 fxo_shader_fxo_precise_6203 = asfloat(r2.xyzw) * float4(TintlColor.x, TintlColor.y, TintlColor.z, TintlColor.w).xyzw;
                r2.xyzw = asuint((fxo_shader_fxo_precise_6203)).xyzw;
                precise float4 fxo_shader_fxo_precise_6378 = asfloat(r2.xyzw) * float4(diffuseUVSpeedAlphaOffset.x, diffuseUVSpeedAlphaOffset.y, diffuseUVSpeedAlphaOffset.z, diffuseUVSpeedAlphaOffset.w).zzzz;
                o3.xyzw = (fxo_shader_fxo_precise_6378).xyzw;
                precise float4 fxo_shader_fxo_precise_6605 = asfloat(r0.xzxz) + (-float4(g_fogParams.m_innerBB.x, g_fogParams.m_innerBB.y, g_fogParams.m_innerBB.z, g_fogParams.m_innerBB.w).xyzw);
                r2.xyzw = asuint((fxo_shader_fxo_precise_6605)).xyzw;
                precise float4 fxo_shader_fxo_precise_6827 = saturate(asfloat(r2.xyzw) * float4(g_fogParams.m_outerBB.x, g_fogParams.m_outerBB.y, g_fogParams.m_outerBB.z, g_fogParams.m_outerBB.w).xyzw);
                r2.xyzw = asuint((fxo_shader_fxo_precise_6827)).xyzw;
                r2.xy = asuint((max(asfloat(r2.ywyy), asfloat(r2.xzxx)))).xy;
                r0.w = asuint((max(asfloat(r2.yyyy), asfloat(r2.xxxx)))).w;
                precise float4 fxo_shader_fxo_precise_7186 = mad((-asfloat(r0.yyyy)), (0.001f).xxxx, float4(g_fogParams.m_scatterStartEnabled.x, g_fogParams.m_scatterStartEnabled.y, g_fogParams.m_scatterStartEnabled.z, g_fogParams.m_scatterStartEnabled.w).zzzz);
                r1.x = asuint((fxo_shader_fxo_precise_7186)).x;
                precise float4 fxo_shader_fxo_precise_7467 = saturate(asfloat(r1.xxxx) * float4(g_fogParams.m_scatterStartEnabled.x, g_fogParams.m_scatterStartEnabled.y, g_fogParams.m_scatterStartEnabled.z, g_fogParams.m_scatterStartEnabled.w).wwww);
                r1.x = asuint((fxo_shader_fxo_precise_7467)).x;
                precise float4 fxo_shader_fxo_precise_7738 = asfloat(r0.wwww) * asfloat(r1.xxxx);
                r0.w = asuint((fxo_shader_fxo_precise_7738)).w;
                r1.x = asuint((asfloat((float4(0.0f, 0.0f, 0.0f, 0.0f) != float4(g_fogParams.m_colorEdgeFog.x, g_fogParams.m_colorEdgeFog.y, g_fogParams.m_colorEdgeFog.z, g_fogParams.m_colorEdgeFog.w).wwww) ? 0xffffffffu : 0u))).x;
                r0.w = (r0.wwww & r1.xxxx).w;
                precise float4 fxo_shader_fxo_precise_8110 = asfloat(r0.xyzx) + (-float4(g_cameraPos.x, g_cameraPos.y, g_cameraPos.z, g_cameraPos.w).xyzx);
                r2.xyz = asuint((fxo_shader_fxo_precise_8110)).xyz;
                precise float4 fxo_shader_fxo_precise_8290 = (-asfloat(r0.xyzx)) + float4(g_cameraPos.x, g_cameraPos.y, g_cameraPos.z, g_cameraPos.w).xyzx;
                r0.xyz = asuint((fxo_shader_fxo_precise_8290)).xyz;
                r1.x = asuint((asfloat(((0.001f).xxxx < abs(asfloat(r2.yyyy))) ? 0xffffffffu : 0u))).x;
                r1.x = asuint((asuint(asfloat(r1.xxxx)) != 0u ? asfloat(r2.yyyy) : (0.001f).xxxx)).x;
                r2.x = asuint((dot(asfloat(r2.xyzx).xyz, asfloat(r2.xyzx).xyz).xxxx)).x;
                precise float4 fxo_shader_fxo_precise_8725 = asfloat(r1.xxxx) * float4(g_fogParams.m_densityHeightFalloffDistance.x, g_fogParams.m_densityHeightFalloffDistance.y, g_fogParams.m_densityHeightFalloffDistance.z, g_fogParams.m_densityHeightFalloffDistance.w).yyyy;
                r1.x = asuint((fxo_shader_fxo_precise_8725)).x;
                r2.y = asuint((exp2((-asfloat(r1.xxxx))))).y;
                precise float4 fxo_shader_fxo_precise_9072 = (-asfloat(r2.yyyy)) + (1.0f).xxxx;
                r2.y = asuint((fxo_shader_fxo_precise_9072)).y;
                precise float4 fxo_shader_fxo_precise_9188 = asfloat(r2.yyyy) * float4(g_fogParamsView.x, g_fogParamsView.y, g_fogParamsView.z, g_fogParamsView.w).xxxx;
                r2.y = asuint((fxo_shader_fxo_precise_9188)).y;
                precise float4 fxo_shader_fxo_precise_9377 = asfloat(r2.yyyy) / asfloat(r1.xxxx);
                r1.x = asuint((fxo_shader_fxo_precise_9377)).x;
                r2.y = asuint((rsqrt(asfloat(r2.xxxx)))).y;
                precise float4 fxo_shader_fxo_precise_9543 = mad(asfloat(r2.xxxx), asfloat(r2.yyyy), (-float4(g_fogParams.m_densityHeightFalloffDistance.x, g_fogParams.m_densityHeightFalloffDistance.y, g_fogParams.m_densityHeightFalloffDistance.z, g_fogParams.m_densityHeightFalloffDistance.w).zzzz));
                r2.x = asuint((fxo_shader_fxo_precise_9543)).x;
                r2.x = asuint((max(asfloat(r2.xxxx), (0.0f).xxxx))).x;
                precise float4 fxo_shader_fxo_precise_9924 = asfloat(r1.xxxx) * asfloat(r2.xxxx);
                r1.x = asuint((fxo_shader_fxo_precise_9924)).x;
                r1.x = asuint((exp2((-asfloat(r1.xxxx))))).x;
                r1.x = asuint((min(asfloat(r1.xxxx), (1.0f).xxxx))).x;
                precise float4 fxo_shader_fxo_precise_10151 = (-asfloat(r1.xxxx)) + (1.0f).xxxx;
                r1.x = asuint((fxo_shader_fxo_precise_10151)).x;
                precise float4 fxo_shader_fxo_precise_10269 = (-asfloat(r1.xxxx)) + (1.0f).xxxx;
                r2.x = asuint((fxo_shader_fxo_precise_10269)).x;
                precise float4 fxo_shader_fxo_precise_10387 = mad(asfloat(r0.wwww), asfloat(r2.xxxx), asfloat(r1.xxxx));
                r0.w = asuint((fxo_shader_fxo_precise_10387)).w;
                precise float4 fxo_shader_fxo_precise_10529 = asfloat(r0.wwww) * float4(g_fogParams.m_colorEdgeFog.x, g_fogParams.m_colorEdgeFog.y, g_fogParams.m_colorEdgeFog.z, g_fogParams.m_colorEdgeFog.w).xyzx;
                r2.xyz = asuint((fxo_shader_fxo_precise_10529)).xyz;
                precise float4 fxo_shader_fxo_precise_10768 = mad((-asfloat(r0.wwww)), float4(g_fogParams.m_scatterStartEnabled.x, g_fogParams.m_scatterStartEnabled.y, g_fogParams.m_scatterStartEnabled.z, g_fogParams.m_scatterStartEnabled.w).yyyy, (1.0f).xxxx);
                r3.w = asuint((fxo_shader_fxo_precise_10768)).w;
                precise float4 fxo_shader_fxo_precise_11051 = asfloat(r2.xyzx) * float4(g_fogParams.m_scatterStartEnabled.x, g_fogParams.m_scatterStartEnabled.y, g_fogParams.m_scatterStartEnabled.z, g_fogParams.m_scatterStartEnabled.w).yyyy;
                r3.xyz = asuint((fxo_shader_fxo_precise_11051)).xyz;
                precise float4 fxo_shader_fxo_precise_11318 = mad(asfloat(r3.xyzx), float4(g_localFogForwardParams.x, g_localFogForwardParams.y, g_localFogForwardParams.z, g_localFogForwardParams.w).wwww, float4(g_localFogForwardParams.x, g_localFogForwardParams.y, g_localFogForwardParams.z, g_localFogForwardParams.w).xyzx);
                r2.xyz = asuint((fxo_shader_fxo_precise_11318)).xyz;
                precise float4 fxo_shader_fxo_precise_11670 = asfloat(r3.wwww) * float4(g_localFogForwardParams.x, g_localFogForwardParams.y, g_localFogForwardParams.z, g_localFogForwardParams.w).wwww;
                r2.w = asuint((fxo_shader_fxo_precise_11670)).w;
                r0.w = asuint((asfloat((float4(0.0f, 0.0f, 0.0f, 0.0f) != float4(g_localFogForwardEnable.x, g_localFogForwardEnable.y, g_localFogForwardEnable.z, g_localFogForwardEnable.w).xxxx) ? 0xffffffffu : 0u))).w;
                o4.xyzw = (asuint(asfloat(r0.wwww)) != 0u ? asfloat(r2.xyzw) : asfloat(r3.xyzw)).xyzw;
            }
        }
        else {
            if (fxo_selection0 == true) {
                uint4 r3 = 0u;

                v0.xyzw = input.position0;
                v1.x = asfloat(input.normal0);
                v2.xyzw = input.color0;
                v3.xy = input.texcoord0;

                precise float4 fxo_shader_fxo_precise_0 = float4(1.0f, 1.0f, 1.0f, 1.0f) / float4(g_atlasDescHM.grid.x, g_atlasDescHM.grid.y, g_atlasDescHM.grid.z, g_atlasDescHM.grid.w).zwzz;
                r0.xy = asuint((fxo_shader_fxo_precise_0)).xy;
                precise float4 fxo_shader_fxo_precise_207 = asfloat(r0.xyxx) + float4(-1.0f, -1.0f, 0.0f, 0.0f);
                r0.xy = asuint((fxo_shader_fxo_precise_207)).xy;
                precise float4 fxo_shader_fxo_precise_335 = v0.yyyy * float4(g_world[1][0], g_world[1][1], g_world[1][2], g_world[1][3]).xxxz;
                r0.zw = asuint((fxo_shader_fxo_precise_335)).zw;
                precise float4 fxo_shader_fxo_precise_499 = mad(v0.xxxx, float4(g_world[0][0], g_world[0][1], g_world[0][2], g_world[0][3]).xxxz, asfloat(r0.zzzw));
                r0.zw = asuint((fxo_shader_fxo_precise_499)).zw;
                precise float4 fxo_shader_fxo_precise_685 = mad(v0.zzzz, float4(g_world[2][0], g_world[2][1], g_world[2][2], g_world[2][3]).xxxz, asfloat(r0.zzzw));
                r0.zw = asuint((fxo_shader_fxo_precise_685)).zw;
                precise float4 fxo_shader_fxo_precise_871 = asfloat(r0.zzwz) + float4(g_world[3][0], g_world[3][1], g_world[3][2], g_world[3][3]).xxzx;
                r1.xz = asuint((fxo_shader_fxo_precise_871)).xz;
                r0.zw = asuint((max(asfloat(r1.xxxz), float4(g_atlasDescHM.bound.x, g_atlasDescHM.bound.y, g_atlasDescHM.bound.z, g_atlasDescHM.bound.w).xxxy))).zw;
                r0.zw = asuint((min(asfloat(r0.zzzw), float4(g_atlasDescHM.bound.x, g_atlasDescHM.bound.y, g_atlasDescHM.bound.z, g_atlasDescHM.bound.w).zzzw))).zw;
                precise float4 fxo_shader_fxo_precise_1350 = asfloat(r0.zzzw) + (-float4(g_atlasDescHM.bound.x, g_atlasDescHM.bound.y, g_atlasDescHM.bound.z, g_atlasDescHM.bound.w).xxxy);
                r0.zw = asuint((fxo_shader_fxo_precise_1350)).zw;
                precise float4 fxo_shader_fxo_precise_1560 = asfloat(r0.zwzz) * float4(g_atlasDescHM.grid.x, g_atlasDescHM.grid.y, g_atlasDescHM.grid.z, g_atlasDescHM.grid.w).xyxx;
                r2.xy = asuint((fxo_shader_fxo_precise_1560)).xy;
                r2.xy = asuint((floor(asfloat(r2.xyxx)))).xy;
                r2.xy = asuint((max(asfloat(r2.xyxx), float4(0.0f, 0.0f, 0.0f, 0.0f)))).xy;
                r0.xy = asuint((min(asfloat(r0.xyxx), asfloat(r2.xyxx)))).xy;
                precise float4 fxo_shader_fxo_precise_1957 = asfloat(r0.xyxx) + float4(0.5f, 0.5f, 0.0f, 0.0f);
                r2.xy = asuint((fxo_shader_fxo_precise_1957)).xy;
                precise float4 fxo_shader_fxo_precise_2091 = mad(asfloat(r0.zwzz), float4(g_atlasDescHM.grid.x, g_atlasDescHM.grid.y, g_atlasDescHM.grid.z, g_atlasDescHM.grid.w).xyxx, (-asfloat(r0.xyxx)));
                r0.xy = asuint((fxo_shader_fxo_precise_2091)).xy;
                precise float4 fxo_shader_fxo_precise_2319 = asfloat(r2.xxxy) * float4(g_atlasDescHM.grid.x, g_atlasDescHM.grid.y, g_atlasDescHM.grid.z, g_atlasDescHM.grid.w).zzzw;
                r0.zw = asuint((fxo_shader_fxo_precise_2319)).zw;
                r2.xyzw = asuint((tex2Dlod(atlasIndirectHMSampler, float4(asfloat(r0.zwzz).xy, 0.0f, (0.0f).xxxx.x)).xyzw)).xyzw;
                precise float4 fxo_shader_fxo_precise_2640 = asfloat(r2.xxxx) * float4(g_atlasDescHM.grid.x, g_atlasDescHM.grid.y, g_atlasDescHM.grid.z, g_atlasDescHM.grid.w).zzzz;
                r0.z = asuint((fxo_shader_fxo_precise_2640)).z;
                r3.y = asuint((floor(asfloat(r0.zzzz)))).y;
                precise float4 fxo_shader_fxo_precise_2889 = asfloat(r3.yyyy) / float4(g_atlasDescHM.grid.x, g_atlasDescHM.grid.y, g_atlasDescHM.grid.z, g_atlasDescHM.grid.w).zzzz;
                r0.z = asuint((fxo_shader_fxo_precise_2889)).z;
                precise float4 fxo_shader_fxo_precise_3090 = (-asfloat(r0.zzzz)) + asfloat(r2.xxxx);
                r0.z = asuint((fxo_shader_fxo_precise_3090)).z;
                r3.x = asuint((floor(asfloat(r0.zzzz)))).x;
                precise float4 fxo_shader_fxo_precise_3259 = asfloat(r3.xxxy) + float4(0.0f, 0.0f, 1.0f, 1.0f);
                r0.zw = asuint((fxo_shader_fxo_precise_3259)).zw;
                precise float4 fxo_shader_fxo_precise_3393 = mad(asfloat(r3.xyxx), float4(g_atlasDescHM.tex.x, g_atlasDescHM.tex.y, g_atlasDescHM.tex.z, g_atlasDescHM.tex.w).zzzz, float4(g_atlasDescHM.tex.x, g_atlasDescHM.tex.y, g_atlasDescHM.tex.z, g_atlasDescHM.tex.w).wwww);
                r2.xy = asuint((fxo_shader_fxo_precise_3393)).xy;
            }
        }
    }
    if (fxo_selection2 == true) {
        if (fxo_selection1 == true) {
            if (fxo_selection0 == true) {
                r0.x = asuint((dot(asfloat(r1.xyzx).xyz, asfloat(r1.xyzx).xyz).xxxx)).x;
                r0.x = asuint((rsqrt(asfloat(r0.xxxx)))).x;
                precise float4 fxo_shader_fxo_precise_17130 = asfloat(r0.xxxx) * asfloat(r1.xyzx);
                r1.xyz = asuint((fxo_shader_fxo_precise_17130)).xyz;
                r0.x = asuint((dot(asfloat(r1.yzxy).xyz, asfloat(r0.yzwy).xyz).xxxx)).x;
                precise float4 fxo_shader_fxo_precise_17331 = (-abs(asfloat(r0.xxxx))) + (1.0f).xxxx;
                r0.x = asuint((fxo_shader_fxo_precise_17331)).x;
                precise float4 fxo_shader_fxo_precise_17454 = (-asfloat(r0.xxxx)) + (1.0f).xxxx;
                o6.x = (fxo_shader_fxo_precise_17454).x;
            }
            else {
                r0.w = asuint((dot(asfloat(r0.xyzx).xyz, asfloat(r0.xyzx).xyz).xxxx)).w;
                r0.w = asuint((rsqrt(asfloat(r0.wwww)))).w;
                precise float4 fxo_shader_fxo_precise_12547 = asfloat(r0.wwww) * asfloat(r0.xyzx);
                r0.xyz = asuint((fxo_shader_fxo_precise_12547)).xyz;
                r0.x = asuint((dot(asfloat(r0.yzxy).xyz, asfloat(r1.yzwy).xyz).xxxx)).x;
                precise float4 fxo_shader_fxo_precise_12748 = (-abs(asfloat(r0.xxxx))) + (1.0f).xxxx;
                r0.x = asuint((fxo_shader_fxo_precise_12748)).x;
                precise float4 fxo_shader_fxo_precise_12871 = (-asfloat(r0.xxxx)) + (1.0f).xxxx;
                o6.x = (fxo_shader_fxo_precise_12871).x;
            }
        }
        else {
            if (fxo_selection0 == true) {
                precise float4 fxo_shader_fxo_precise_3693 = asfloat(r2.xyxx) + float4(0.5f, 0.5f, 0.0f, 0.0f);
                r2.xy = asuint((fxo_shader_fxo_precise_3693)).xy;
                precise float4 fxo_shader_fxo_precise_3827 = asfloat(r2.xyxx) * float4(g_atlasDescHM.tex.x, g_atlasDescHM.tex.y, g_atlasDescHM.tex.z, g_atlasDescHM.tex.w).xyxx;
                r2.xy = asuint((fxo_shader_fxo_precise_3827)).xy;
                precise float4 fxo_shader_fxo_precise_4026 = mad(asfloat(r0.zzzw), float4(g_atlasDescHM.tex.x, g_atlasDescHM.tex.y, g_atlasDescHM.tex.z, g_atlasDescHM.tex.w).zzzz, (-float4(g_atlasDescHM.tex.x, g_atlasDescHM.tex.y, g_atlasDescHM.tex.z, g_atlasDescHM.tex.w).wwww));
                r0.zw = asuint((fxo_shader_fxo_precise_4026)).zw;
                precise float4 fxo_shader_fxo_precise_4329 = asfloat(r0.zzzw) + float4(0.0f, 0.0f, -0.5f, -0.5f);
                r0.zw = asuint((fxo_shader_fxo_precise_4329)).zw;
                precise float4 fxo_shader_fxo_precise_4463 = mad(asfloat(r0.zzzw), float4(g_atlasDescHM.tex.x, g_atlasDescHM.tex.y, g_atlasDescHM.tex.z, g_atlasDescHM.tex.w).xxxy, (-asfloat(r2.xxxy)));
                r0.zw = asuint((fxo_shader_fxo_precise_4463)).zw;
                precise float4 fxo_shader_fxo_precise_4687 = mad(asfloat(r0.xyxx), asfloat(r0.zwzz), asfloat(r2.xyxx));
                r0.xy = asuint((fxo_shader_fxo_precise_4687)).xy;
                r0.xyzw = asuint((tex2Dlod(atlasTilesHMSampler, float4(asfloat(r0.xyxx).xy, 0.0f, (0.0f).xxxx.x)).xyzw)).xyzw;
                precise float4 fxo_shader_fxo_precise_4944 = asfloat(r0.xxxx) + float4(asfloat((g_enableVisTunnel) ? 0xffffffffu : 0u), overTerrainHeight, 0.0f, 0.0f).yyyy;
                r0.x = asuint((fxo_shader_fxo_precise_4944)).x;
                precise float4 fxo_shader_fxo_precise_5137 = asfloat(r0.xxxx) + v0.yyyy;
                r1.y = asuint((fxo_shader_fxo_precise_5137)).y;
                precise float4 fxo_shader_fxo_precise_5246 = asfloat(r1.yyyy) * float4(g_viewProjMat[1][0], g_viewProjMat[1][1], g_viewProjMat[1][2], g_viewProjMat[1][3]).xyzw;
                r0.xyzw = asuint((fxo_shader_fxo_precise_5246)).xyzw;
                precise float4 fxo_shader_fxo_precise_5449 = mad(asfloat(r1.xxxx), float4(g_viewProjMat[0][0], g_viewProjMat[0][1], g_viewProjMat[0][2], g_viewProjMat[0][3]).xyzw, asfloat(r0.xyzw));
                r0.xyzw = asuint((fxo_shader_fxo_precise_5449)).xyzw;
                precise float4 fxo_shader_fxo_precise_5674 = mad(asfloat(r1.zzzz), float4(g_viewProjMat[2][0], g_viewProjMat[2][1], g_viewProjMat[2][2], g_viewProjMat[2][3]).xyzw, asfloat(r0.xyzw));
                r0.xyzw = asuint((fxo_shader_fxo_precise_5674)).xyzw;
                precise float4 fxo_shader_fxo_precise_5899 = asfloat(r0.xyzw) + float4(g_viewProjMat[3][0], g_viewProjMat[3][1], g_viewProjMat[3][2], g_viewProjMat[3][3]).xyzw;
                r0.xyzw = asuint((fxo_shader_fxo_precise_5899)).xyzw;
                precise float4 fxo_shader_fxo_precise_6102 = asfloat(r0.wwww) * asfloat(r0.zzzz);
                r0.z = asuint((fxo_shader_fxo_precise_6102)).z;
                precise float4 fxo_shader_fxo_precise_6220 = asfloat(r0.wwww) + float4(diffuseUVSpeedAlphaOffset.x, diffuseUVSpeedAlphaOffset.y, diffuseUVSpeedAlphaOffset.z, diffuseUVSpeedAlphaOffset.w).wwww;
                r1.w = asuint((fxo_shader_fxo_precise_6220)).w;
                o0.xyw = (asfloat(r0.xyxw)).xyw;
                precise float4 fxo_shader_fxo_precise_6486 = asfloat(r0.zzzz) / asfloat(r1.wwww);
                o0.z = (fxo_shader_fxo_precise_6486).z;
                o5.xyzw = (asfloat(r1.xyzw)).xyzw;
                precise float4 fxo_shader_fxo_precise_6635 = mad(float4(g_time.x, g_time.y, g_time.z, g_time.w).xxxx, float4(phase_UV_Speed_Scale.x, phase_UV_Speed_Scale.y, phase_UV_Speed_Scale.z, phase_UV_Speed_Scale.w).xyxx, v3.xyxx);
                r0.xy = asuint((fxo_shader_fxo_precise_6635)).xy;
                precise float4 fxo_shader_fxo_precise_6894 = asfloat(r0.xxxy) * float4(phase_UV_Speed_Scale.x, phase_UV_Speed_Scale.y, phase_UV_Speed_Scale.z, phase_UV_Speed_Scale.w).zzzw;
                o1.zw = (fxo_shader_fxo_precise_6894).zw;
                precise float4 fxo_shader_fxo_precise_7097 = mad(float4(g_time.x, g_time.y, g_time.z, g_time.w).xxxx, float4(diffuseUVSpeedAlphaOffset.x, diffuseUVSpeedAlphaOffset.y, diffuseUVSpeedAlphaOffset.z, diffuseUVSpeedAlphaOffset.w).xyxx, v3.xyxx);
                o1.xy = (fxo_shader_fxo_precise_7097).xy;
                precise float4 fxo_shader_fxo_precise_7368 = mad(float4(g_time.x, g_time.y, g_time.z, g_time.w).xxxx, float4(distortion_UV_Speed_Amount.x, distortion_UV_Speed_Amount.y, distortion_UV_Speed_Amount.z, distortion_UV_Speed_Amount.w).xyxx, v3.xyxx);
                r0.xy = asuint((fxo_shader_fxo_precise_7368)).xy;
                precise float4 fxo_shader_fxo_precise_7651 = asfloat(r0.xyxx) * float4(opacity_UV_Distortion_Amount.x, opacity_UV_Distortion_Amount.y, opacity_UV_Distortion_Amount.z, opacity_UV_Distortion_Amount.w).zwzz;
                o2.xy = (fxo_shader_fxo_precise_7651).xy;
                precise float4 fxo_shader_fxo_precise_7886 = mad(float4(g_time.x, g_time.y, g_time.z, g_time.w).xxxx, float4(opacity_UV_Speed_Scale.x, opacity_UV_Speed_Scale.y, opacity_UV_Speed_Scale.z, opacity_UV_Speed_Scale.w).xyxx, v3.xyxx);
                r0.xy = asuint((fxo_shader_fxo_precise_7886)).xy;
                precise float4 fxo_shader_fxo_precise_8153 = asfloat(r0.xxxy) * float4(opacity_UV_Speed_Scale.x, opacity_UV_Speed_Scale.y, opacity_UV_Speed_Scale.z, opacity_UV_Speed_Scale.w).zzzw;
                o2.zw = (fxo_shader_fxo_precise_8153).zw;
                precise float4 fxo_shader_fxo_precise_8364 = v2.xyzw * float4(TintlColor.x, TintlColor.y, TintlColor.z, TintlColor.w).xyzw;
                r0.xyzw = asuint((fxo_shader_fxo_precise_8364)).xyzw;
                precise float4 fxo_shader_fxo_precise_8530 = asfloat(r0.xyzw) * float4(diffuseUVSpeedAlphaOffset.x, diffuseUVSpeedAlphaOffset.y, diffuseUVSpeedAlphaOffset.z, diffuseUVSpeedAlphaOffset.w).zzzz;
                o3.xyzw = (fxo_shader_fxo_precise_8530).xyzw;
                precise float4 fxo_shader_fxo_precise_8757 = mad((-asfloat(r1.yyyy)), (0.001f).xxxx, float4(g_fogParams.m_scatterStartEnabled.x, g_fogParams.m_scatterStartEnabled.y, g_fogParams.m_scatterStartEnabled.z, g_fogParams.m_scatterStartEnabled.w).zzzz);
                r0.x = asuint((fxo_shader_fxo_precise_8757)).x;
                precise float4 fxo_shader_fxo_precise_9038 = saturate(asfloat(r0.xxxx) * float4(g_fogParams.m_scatterStartEnabled.x, g_fogParams.m_scatterStartEnabled.y, g_fogParams.m_scatterStartEnabled.z, g_fogParams.m_scatterStartEnabled.w).wwww);
                r0.x = asuint((fxo_shader_fxo_precise_9038)).x;
                precise float4 fxo_shader_fxo_precise_9309 = asfloat(r1.xzxz) + (-float4(g_fogParams.m_innerBB.x, g_fogParams.m_innerBB.y, g_fogParams.m_innerBB.z, g_fogParams.m_innerBB.w).xyzw);
                r2.xyzw = asuint((fxo_shader_fxo_precise_9309)).xyzw;
                precise float4 fxo_shader_fxo_precise_9531 = saturate(asfloat(r2.xyzw) * float4(g_fogParams.m_outerBB.x, g_fogParams.m_outerBB.y, g_fogParams.m_outerBB.z, g_fogParams.m_outerBB.w).xyzw);
                r2.xyzw = asuint((fxo_shader_fxo_precise_9531)).xyzw;
                r0.yz = asuint((max(asfloat(r2.yywy), asfloat(r2.xxzx)))).yz;
                r0.y = asuint((max(asfloat(r0.zzzz), asfloat(r0.yyyy)))).y;
                precise float4 fxo_shader_fxo_precise_9890 = asfloat(r0.xxxx) * asfloat(r0.yyyy);
                r0.x = asuint((fxo_shader_fxo_precise_9890)).x;
                r0.y = asuint((asfloat((float4(0.0f, 0.0f, 0.0f, 0.0f) != float4(g_fogParams.m_colorEdgeFog.x, g_fogParams.m_colorEdgeFog.y, g_fogParams.m_colorEdgeFog.z, g_fogParams.m_colorEdgeFog.w).wwww) ? 0xffffffffu : 0u))).y;
                r0.x = (r0.xxxx & r0.yyyy).x;
                precise float4 fxo_shader_fxo_precise_10262 = asfloat(r1.xxyz) + (-float4(g_cameraPos.x, g_cameraPos.y, g_cameraPos.z, g_cameraPos.w).xxyz);
                r0.yzw = asuint((fxo_shader_fxo_precise_10262)).yzw;
                precise float4 fxo_shader_fxo_precise_10444 = (-asfloat(r1.xyzx)) + float4(g_cameraPos.x, g_cameraPos.y, g_cameraPos.z, g_cameraPos.w).xyzx;
                r1.xyz = asuint((fxo_shader_fxo_precise_10444)).xyz;
                r1.w = asuint((asfloat(((0.001f).xxxx < abs(asfloat(r0.zzzz))) ? 0xffffffffu : 0u))).w;
                r1.w = asuint((asuint(asfloat(r1.wwww)) != 0u ? asfloat(r0.zzzz) : (0.001f).xxxx)).w;
                r0.y = asuint((dot(asfloat(r0.yzwy).xyz, asfloat(r0.yzwy).xyz).xxxx)).y;
                precise float4 fxo_shader_fxo_precise_10881 = asfloat(r1.wwww) * float4(g_fogParams.m_densityHeightFalloffDistance.x, g_fogParams.m_densityHeightFalloffDistance.y, g_fogParams.m_densityHeightFalloffDistance.z, g_fogParams.m_densityHeightFalloffDistance.w).yyyy;
                r0.z = asuint((fxo_shader_fxo_precise_10881)).z;
                r0.w = asuint((exp2((-asfloat(r0.zzzz))))).w;
                precise float4 fxo_shader_fxo_precise_11230 = (-asfloat(r0.wwww)) + (1.0f).xxxx;
                r0.w = asuint((fxo_shader_fxo_precise_11230)).w;
                precise float4 fxo_shader_fxo_precise_11348 = asfloat(r0.wwww) * float4(g_fogParamsView.x, g_fogParamsView.y, g_fogParamsView.z, g_fogParamsView.w).xxxx;
                r0.w = asuint((fxo_shader_fxo_precise_11348)).w;
                precise float4 fxo_shader_fxo_precise_11539 = asfloat(r0.wwww) / asfloat(r0.zzzz);
                r0.z = asuint((fxo_shader_fxo_precise_11539)).z;
                r0.w = asuint((rsqrt(asfloat(r0.yyyy)))).w;
                precise float4 fxo_shader_fxo_precise_11707 = mad(asfloat(r0.yyyy), asfloat(r0.wwww), (-float4(g_fogParams.m_densityHeightFalloffDistance.x, g_fogParams.m_densityHeightFalloffDistance.y, g_fogParams.m_densityHeightFalloffDistance.z, g_fogParams.m_densityHeightFalloffDistance.w).zzzz));
                r0.y = asuint((fxo_shader_fxo_precise_11707)).y;
                r0.y = asuint((max(asfloat(r0.yyyy), (0.0f).xxxx))).y;
                precise float4 fxo_shader_fxo_precise_12090 = asfloat(r0.yyyy) * asfloat(r0.zzzz);
                r0.y = asuint((fxo_shader_fxo_precise_12090)).y;
                r0.y = asuint((exp2((-asfloat(r0.yyyy))))).y;
                r0.y = asuint((min(asfloat(r0.yyyy), (1.0f).xxxx))).y;
                precise float4 fxo_shader_fxo_precise_12319 = (-asfloat(r0.yyyy)) + (1.0f).xxxx;
                r0.y = asuint((fxo_shader_fxo_precise_12319)).y;
                precise float4 fxo_shader_fxo_precise_12437 = (-asfloat(r0.yyyy)) + (1.0f).xxxx;
                r0.z = asuint((fxo_shader_fxo_precise_12437)).z;
                precise float4 fxo_shader_fxo_precise_12555 = mad(asfloat(r0.xxxx), asfloat(r0.zzzz), asfloat(r0.yyyy));
                r0.x = asuint((fxo_shader_fxo_precise_12555)).x;
                precise float4 fxo_shader_fxo_precise_12697 = asfloat(r0.xxxx) * float4(g_fogParams.m_colorEdgeFog.x, g_fogParams.m_colorEdgeFog.y, g_fogParams.m_colorEdgeFog.z, g_fogParams.m_colorEdgeFog.w).xxyz;
                r0.yzw = asuint((fxo_shader_fxo_precise_12697)).yzw;
                precise float4 fxo_shader_fxo_precise_12936 = mad((-asfloat(r0.xxxx)), float4(g_fogParams.m_scatterStartEnabled.x, g_fogParams.m_scatterStartEnabled.y, g_fogParams.m_scatterStartEnabled.z, g_fogParams.m_scatterStartEnabled.w).yyyy, (1.0f).xxxx);
                r2.w = asuint((fxo_shader_fxo_precise_12936)).w;
                precise float4 fxo_shader_fxo_precise_13219 = asfloat(r0.yzwy) * float4(g_fogParams.m_scatterStartEnabled.x, g_fogParams.m_scatterStartEnabled.y, g_fogParams.m_scatterStartEnabled.z, g_fogParams.m_scatterStartEnabled.w).yyyy;
                r2.xyz = asuint((fxo_shader_fxo_precise_13219)).xyz;
                precise float4 fxo_shader_fxo_precise_13486 = mad(asfloat(r2.xyzx), float4(g_localFogForwardParams.x, g_localFogForwardParams.y, g_localFogForwardParams.z, g_localFogForwardParams.w).wwww, float4(g_localFogForwardParams.x, g_localFogForwardParams.y, g_localFogForwardParams.z, g_localFogForwardParams.w).xyzx);
                r0.xyz = asuint((fxo_shader_fxo_precise_13486)).xyz;
                precise float4 fxo_shader_fxo_precise_13838 = asfloat(r2.wwww) * float4(g_localFogForwardParams.x, g_localFogForwardParams.y, g_localFogForwardParams.z, g_localFogForwardParams.w).wwww;
                r0.w = asuint((fxo_shader_fxo_precise_13838)).w;
                r1.w = asuint((asfloat((float4(0.0f, 0.0f, 0.0f, 0.0f) != float4(g_localFogForwardEnable.x, g_localFogForwardEnable.y, g_localFogForwardEnable.z, g_localFogForwardEnable.w).xxxx) ? 0xffffffffu : 0u))).w;
                o4.xyzw = (asuint(asfloat(r1.wwww)) != 0u ? asfloat(r0.xyzw) : asfloat(r2.xyzw)).xyzw;
                r0.x = asuint((dot(asfloat(r1.xyzx).xyz, asfloat(r1.xyzx).xyz).xxxx)).x;
                r0.x = asuint((rsqrt(asfloat(r0.xxxx)))).x;
                precise float4 fxo_shader_fxo_precise_14485 = asfloat(r0.xxxx) * asfloat(r1.xyzx);
                r0.xyz = asuint((fxo_shader_fxo_precise_14485)).xyz;
                r1.y = (asuint(v1.xxxx) >> ((8u).xxxx & 31u)).y;
                r1.z = (asuint(v1.xxxx) >> ((16u).xxxx & 31u)).z;
                r1.xy = (r1.yzyy & uint4(255u, 255u, 0u, 0u)).xy;
                r1.yz = asuint((float4(r1.xxyx))).yz;
                r0.w = (asuint(v1.xxxx) & (255u).xxxx).w;
                r1.x = asuint((float4(r0.wwww))).x;
                precise float4 fxo_shader_fxo_precise_14898 = mad(asfloat(r1.xyzx), float4(0.007874016f, 0.007874016f, 0.007874016f, 0.0f), float4(-1.0f, -1.0f, -1.0f, 0.0f));
                r1.xyz = asuint((fxo_shader_fxo_precise_14898)).xyz;
                precise float4 fxo_shader_fxo_precise_15072 = asfloat(r1.yyyy) * float4(g_world[1][0], g_world[1][1], g_world[1][2], g_world[1][3]).xyzx;
                r2.xyz = asuint((fxo_shader_fxo_precise_15072)).xyz;
                precise float4 fxo_shader_fxo_precise_15251 = mad(asfloat(r1.xxxx), float4(g_world[0][0], g_world[0][1], g_world[0][2], g_world[0][3]).xyxz, asfloat(r2.xyxz));
                r1.xyw = asuint((fxo_shader_fxo_precise_15251)).xyw;
                precise float4 fxo_shader_fxo_precise_15452 = mad(asfloat(r1.zzzz), float4(g_world[2][0], g_world[2][1], g_world[2][2], g_world[2][3]).xyzx, asfloat(r1.xywx));
                r1.xyz = asuint((fxo_shader_fxo_precise_15452)).xyz;
                r0.w = asuint((dot(asfloat(r1.xyzx).xyz, asfloat(r1.xyzx).xyz).xxxx)).w;
                r0.w = asuint((rsqrt(asfloat(r0.wwww)))).w;
                precise float4 fxo_shader_fxo_precise_15778 = asfloat(r0.wwww) * asfloat(r1.xyzx);
                r1.xyz = asuint((fxo_shader_fxo_precise_15778)).xyz;
                r0.x = asuint((dot(asfloat(r0.xyzx).xyz, asfloat(r1.xyzx).xyz).xxxx)).x;
                precise float4 fxo_shader_fxo_precise_15979 = (-abs(asfloat(r0.xxxx))) + (1.0f).xxxx;
                r0.x = asuint((fxo_shader_fxo_precise_15979)).x;
                precise float4 fxo_shader_fxo_precise_16102 = (-asfloat(r0.xxxx)) + (1.0f).xxxx;
                o6.x = (fxo_shader_fxo_precise_16102).x;
            }
            else {

                v0.xyzw = input.position0;
                v1.x = asfloat(input.normal0);
                v2.xyzw = input.color0;
                v3.xy = input.texcoord0;

                precise float4 fxo_shader_fxo_precise_0 = v0.yyyy * float4(g_world[1][0], g_world[1][1], g_world[1][2], g_world[1][3]).xyzx;
                r0.xyz = asuint((fxo_shader_fxo_precise_0)).xyz;
                precise float4 fxo_shader_fxo_precise_162 = mad(v0.xxxx, float4(g_world[0][0], g_world[0][1], g_world[0][2], g_world[0][3]).xyzx, asfloat(r0.xyzx));
                r0.xyz = asuint((fxo_shader_fxo_precise_162)).xyz;
                precise float4 fxo_shader_fxo_precise_350 = mad(v0.zzzz, float4(g_world[2][0], g_world[2][1], g_world[2][2], g_world[2][3]).xyzx, asfloat(r0.xyzx));
                r0.xyz = asuint((fxo_shader_fxo_precise_350)).xyz;
                precise float4 fxo_shader_fxo_precise_538 = asfloat(r0.xyzx) + float4(g_world[3][0], g_world[3][1], g_world[3][2], g_world[3][3]).xyzx;
                r0.xyz = asuint((fxo_shader_fxo_precise_538)).xyz;
                precise float4 fxo_shader_fxo_precise_713 = asfloat(r0.yyyy) * float4(g_viewProjMat[1][0], g_viewProjMat[1][1], g_viewProjMat[1][2], g_viewProjMat[1][3]).xyzw;
                r1.xyzw = asuint((fxo_shader_fxo_precise_713)).xyzw;
                precise float4 fxo_shader_fxo_precise_914 = mad(asfloat(r0.xxxx), float4(g_viewProjMat[0][0], g_viewProjMat[0][1], g_viewProjMat[0][2], g_viewProjMat[0][3]).xyzw, asfloat(r1.xyzw));
                r1.xyzw = asuint((fxo_shader_fxo_precise_914)).xyzw;
                precise float4 fxo_shader_fxo_precise_1137 = mad(asfloat(r0.zzzz), float4(g_viewProjMat[2][0], g_viewProjMat[2][1], g_viewProjMat[2][2], g_viewProjMat[2][3]).xyzw, asfloat(r1.xyzw));
                r1.xyzw = asuint((fxo_shader_fxo_precise_1137)).xyzw;
                precise float4 fxo_shader_fxo_precise_1362 = asfloat(r1.xyzw) + float4(g_viewProjMat[3][0], g_viewProjMat[3][1], g_viewProjMat[3][2], g_viewProjMat[3][3]).xyzw;
                r1.xyzw = asuint((fxo_shader_fxo_precise_1362)).xyzw;
                precise float4 fxo_shader_fxo_precise_1565 = asfloat(r1.wwww) * asfloat(r1.zzzz);
                r1.z = asuint((fxo_shader_fxo_precise_1565)).z;
                precise float4 fxo_shader_fxo_precise_1683 = asfloat(r1.wwww) + float4(diffuseUVSpeedAlphaOffset.x, diffuseUVSpeedAlphaOffset.y, diffuseUVSpeedAlphaOffset.z, diffuseUVSpeedAlphaOffset.w).wwww;
                r0.w = asuint((fxo_shader_fxo_precise_1683)).w;
                o0.xyw = (asfloat(r1.xyxw)).xyw;
                precise float4 fxo_shader_fxo_precise_1949 = asfloat(r1.zzzz) / asfloat(r0.wwww);
                o0.z = (fxo_shader_fxo_precise_1949).z;
                o5.xyzw = (asfloat(r0.xyzw)).xyzw;
                precise float4 fxo_shader_fxo_precise_2098 = mad(float4(g_time.x, g_time.y, g_time.z, g_time.w).xxxx, float4(phase_UV_Speed_Scale.x, phase_UV_Speed_Scale.y, phase_UV_Speed_Scale.z, phase_UV_Speed_Scale.w).xyxx, v3.xyxx);
                r1.xy = asuint((fxo_shader_fxo_precise_2098)).xy;
                precise float4 fxo_shader_fxo_precise_2357 = asfloat(r1.xxxy) * float4(phase_UV_Speed_Scale.x, phase_UV_Speed_Scale.y, phase_UV_Speed_Scale.z, phase_UV_Speed_Scale.w).zzzw;
                o1.zw = (fxo_shader_fxo_precise_2357).zw;
                precise float4 fxo_shader_fxo_precise_2560 = mad(float4(g_time.x, g_time.y, g_time.z, g_time.w).xxxx, float4(diffuseUVSpeedAlphaOffset.x, diffuseUVSpeedAlphaOffset.y, diffuseUVSpeedAlphaOffset.z, diffuseUVSpeedAlphaOffset.w).xyxx, v3.xyxx);
                o1.xy = (fxo_shader_fxo_precise_2560).xy;
                precise float4 fxo_shader_fxo_precise_2831 = mad(float4(g_time.x, g_time.y, g_time.z, g_time.w).xxxx, float4(distortion_UV_Speed_Amount.x, distortion_UV_Speed_Amount.y, distortion_UV_Speed_Amount.z, distortion_UV_Speed_Amount.w).xyxx, v3.xyxx);
                r1.xy = asuint((fxo_shader_fxo_precise_2831)).xy;
                precise float4 fxo_shader_fxo_precise_3114 = asfloat(r1.xyxx) * float4(opacity_UV_Distortion_Amount.x, opacity_UV_Distortion_Amount.y, opacity_UV_Distortion_Amount.z, opacity_UV_Distortion_Amount.w).zwzz;
                o2.xy = (fxo_shader_fxo_precise_3114).xy;
                precise float4 fxo_shader_fxo_precise_3349 = mad(float4(g_time.x, g_time.y, g_time.z, g_time.w).xxxx, float4(opacity_UV_Speed_Scale.x, opacity_UV_Speed_Scale.y, opacity_UV_Speed_Scale.z, opacity_UV_Speed_Scale.w).xyxx, v3.xyxx);
                r1.xy = asuint((fxo_shader_fxo_precise_3349)).xy;
                precise float4 fxo_shader_fxo_precise_3616 = asfloat(r1.xxxy) * float4(opacity_UV_Speed_Scale.x, opacity_UV_Speed_Scale.y, opacity_UV_Speed_Scale.z, opacity_UV_Speed_Scale.w).zzzw;
                o2.zw = (fxo_shader_fxo_precise_3616).zw;
                precise float4 fxo_shader_fxo_precise_3827 = v2.xyzw * float4(TintlColor.x, TintlColor.y, TintlColor.z, TintlColor.w).xyzw;
                r1.xyzw = asuint((fxo_shader_fxo_precise_3827)).xyzw;
                precise float4 fxo_shader_fxo_precise_3993 = asfloat(r1.xyzw) * float4(diffuseUVSpeedAlphaOffset.x, diffuseUVSpeedAlphaOffset.y, diffuseUVSpeedAlphaOffset.z, diffuseUVSpeedAlphaOffset.w).zzzz;
                o3.xyzw = (fxo_shader_fxo_precise_3993).xyzw;
                precise float4 fxo_shader_fxo_precise_4220 = asfloat(r0.xzxz) + (-float4(g_fogParams.m_innerBB.x, g_fogParams.m_innerBB.y, g_fogParams.m_innerBB.z, g_fogParams.m_innerBB.w).xyzw);
                r1.xyzw = asuint((fxo_shader_fxo_precise_4220)).xyzw;
                precise float4 fxo_shader_fxo_precise_4442 = saturate(asfloat(r1.xyzw) * float4(g_fogParams.m_outerBB.x, g_fogParams.m_outerBB.y, g_fogParams.m_outerBB.z, g_fogParams.m_outerBB.w).xyzw);
                r1.xyzw = asuint((fxo_shader_fxo_precise_4442)).xyzw;
                r1.xy = asuint((max(asfloat(r1.ywyy), asfloat(r1.xzxx)))).xy;
                r0.w = asuint((max(asfloat(r1.yyyy), asfloat(r1.xxxx)))).w;
                precise float4 fxo_shader_fxo_precise_4801 = mad((-asfloat(r0.yyyy)), (0.001f).xxxx, float4(g_fogParams.m_scatterStartEnabled.x, g_fogParams.m_scatterStartEnabled.y, g_fogParams.m_scatterStartEnabled.z, g_fogParams.m_scatterStartEnabled.w).zzzz);
                r1.x = asuint((fxo_shader_fxo_precise_4801)).x;
                precise float4 fxo_shader_fxo_precise_5081 = saturate(asfloat(r1.xxxx) * float4(g_fogParams.m_scatterStartEnabled.x, g_fogParams.m_scatterStartEnabled.y, g_fogParams.m_scatterStartEnabled.z, g_fogParams.m_scatterStartEnabled.w).wwww);
                r1.x = asuint((fxo_shader_fxo_precise_5081)).x;
                precise float4 fxo_shader_fxo_precise_5352 = asfloat(r0.wwww) * asfloat(r1.xxxx);
                r0.w = asuint((fxo_shader_fxo_precise_5352)).w;
                r1.x = asuint((asfloat((float4(0.0f, 0.0f, 0.0f, 0.0f) != float4(g_fogParams.m_colorEdgeFog.x, g_fogParams.m_colorEdgeFog.y, g_fogParams.m_colorEdgeFog.z, g_fogParams.m_colorEdgeFog.w).wwww) ? 0xffffffffu : 0u))).x;
                r0.w = (r0.wwww & r1.xxxx).w;
                precise float4 fxo_shader_fxo_precise_5720 = asfloat(r0.xyzx) + (-float4(g_cameraPos.x, g_cameraPos.y, g_cameraPos.z, g_cameraPos.w).xyzx);
                r1.xyz = asuint((fxo_shader_fxo_precise_5720)).xyz;
                precise float4 fxo_shader_fxo_precise_5900 = (-asfloat(r0.xyzx)) + float4(g_cameraPos.x, g_cameraPos.y, g_cameraPos.z, g_cameraPos.w).xyzx;
                r0.xyz = asuint((fxo_shader_fxo_precise_5900)).xyz;
                r1.w = asuint((asfloat(((0.001f).xxxx < abs(asfloat(r1.yyyy))) ? 0xffffffffu : 0u))).w;
                r1.w = asuint((asuint(asfloat(r1.wwww)) != 0u ? asfloat(r1.yyyy) : (0.001f).xxxx)).w;
                r1.x = asuint((dot(asfloat(r1.xyzx).xyz, asfloat(r1.xyzx).xyz).xxxx)).x;
                precise float4 fxo_shader_fxo_precise_6333 = asfloat(r1.wwww) * float4(g_fogParams.m_densityHeightFalloffDistance.x, g_fogParams.m_densityHeightFalloffDistance.y, g_fogParams.m_densityHeightFalloffDistance.z, g_fogParams.m_densityHeightFalloffDistance.w).yyyy;
                r1.y = asuint((fxo_shader_fxo_precise_6333)).y;
                r1.z = asuint((exp2((-asfloat(r1.yyyy))))).z;
                precise float4 fxo_shader_fxo_precise_6680 = (-asfloat(r1.zzzz)) + (1.0f).xxxx;
                r1.z = asuint((fxo_shader_fxo_precise_6680)).z;
                precise float4 fxo_shader_fxo_precise_6795 = asfloat(r1.zzzz) * float4(g_fogParamsView.x, g_fogParamsView.y, g_fogParamsView.z, g_fogParamsView.w).xxxx;
                r1.z = asuint((fxo_shader_fxo_precise_6795)).z;
                precise float4 fxo_shader_fxo_precise_6984 = asfloat(r1.zzzz) / asfloat(r1.yyyy);
                r1.y = asuint((fxo_shader_fxo_precise_6984)).y;
                r1.z = asuint((rsqrt(asfloat(r1.xxxx)))).z;
                precise float4 fxo_shader_fxo_precise_7150 = mad(asfloat(r1.xxxx), asfloat(r1.zzzz), (-float4(g_fogParams.m_densityHeightFalloffDistance.x, g_fogParams.m_densityHeightFalloffDistance.y, g_fogParams.m_densityHeightFalloffDistance.z, g_fogParams.m_densityHeightFalloffDistance.w).zzzz));
                r1.x = asuint((fxo_shader_fxo_precise_7150)).x;
                r1.x = asuint((max(asfloat(r1.xxxx), (0.0f).xxxx))).x;
                precise float4 fxo_shader_fxo_precise_7530 = asfloat(r1.xxxx) * asfloat(r1.yyyy);
                r1.x = asuint((fxo_shader_fxo_precise_7530)).x;
                r1.x = asuint((exp2((-asfloat(r1.xxxx))))).x;
                r1.x = asuint((min(asfloat(r1.xxxx), (1.0f).xxxx))).x;
                precise float4 fxo_shader_fxo_precise_7756 = (-asfloat(r1.xxxx)) + (1.0f).xxxx;
                r1.x = asuint((fxo_shader_fxo_precise_7756)).x;
                precise float4 fxo_shader_fxo_precise_7872 = (-asfloat(r1.xxxx)) + (1.0f).xxxx;
                r1.y = asuint((fxo_shader_fxo_precise_7872)).y;
                precise float4 fxo_shader_fxo_precise_7988 = mad(asfloat(r0.wwww), asfloat(r1.yyyy), asfloat(r1.xxxx));
                r0.w = asuint((fxo_shader_fxo_precise_7988)).w;
                precise float4 fxo_shader_fxo_precise_8128 = asfloat(r0.wwww) * float4(g_fogParams.m_colorEdgeFog.x, g_fogParams.m_colorEdgeFog.y, g_fogParams.m_colorEdgeFog.z, g_fogParams.m_colorEdgeFog.w).xyzx;
                r1.xyz = asuint((fxo_shader_fxo_precise_8128)).xyz;
                precise float4 fxo_shader_fxo_precise_8365 = mad((-asfloat(r0.wwww)), float4(g_fogParams.m_scatterStartEnabled.x, g_fogParams.m_scatterStartEnabled.y, g_fogParams.m_scatterStartEnabled.z, g_fogParams.m_scatterStartEnabled.w).yyyy, (1.0f).xxxx);
                r2.w = asuint((fxo_shader_fxo_precise_8365)).w;
                precise float4 fxo_shader_fxo_precise_8646 = asfloat(r1.xyzx) * float4(g_fogParams.m_scatterStartEnabled.x, g_fogParams.m_scatterStartEnabled.y, g_fogParams.m_scatterStartEnabled.z, g_fogParams.m_scatterStartEnabled.w).yyyy;
                r2.xyz = asuint((fxo_shader_fxo_precise_8646)).xyz;
                precise float4 fxo_shader_fxo_precise_8911 = mad(asfloat(r2.xyzx), float4(g_localFogForwardParams.x, g_localFogForwardParams.y, g_localFogForwardParams.z, g_localFogForwardParams.w).wwww, float4(g_localFogForwardParams.x, g_localFogForwardParams.y, g_localFogForwardParams.z, g_localFogForwardParams.w).xyzx);
                r1.xyz = asuint((fxo_shader_fxo_precise_8911)).xyz;
                precise float4 fxo_shader_fxo_precise_9261 = asfloat(r2.wwww) * float4(g_localFogForwardParams.x, g_localFogForwardParams.y, g_localFogForwardParams.z, g_localFogForwardParams.w).wwww;
                r1.w = asuint((fxo_shader_fxo_precise_9261)).w;
                r0.w = asuint((asfloat((float4(0.0f, 0.0f, 0.0f, 0.0f) != float4(g_localFogForwardEnable.x, g_localFogForwardEnable.y, g_localFogForwardEnable.z, g_localFogForwardEnable.w).xxxx) ? 0xffffffffu : 0u))).w;
                o4.xyzw = (asuint(asfloat(r0.wwww)) != 0u ? asfloat(r1.xyzw) : asfloat(r2.xyzw)).xyzw;
                r0.w = asuint((dot(asfloat(r0.xyzx).xyz, asfloat(r0.xyzx).xyz).xxxx)).w;
                r0.w = asuint((rsqrt(asfloat(r0.wwww)))).w;
                precise float4 fxo_shader_fxo_precise_9906 = asfloat(r0.wwww) * asfloat(r0.xyzx);
                r0.xyz = asuint((fxo_shader_fxo_precise_9906)).xyz;
                r1.y = (asuint(v1.xxxx) >> ((8u).xxxx & 31u)).y;
                r1.z = (asuint(v1.xxxx) >> ((16u).xxxx & 31u)).z;
                r1.xy = (r1.yzyy & uint4(255u, 255u, 0u, 0u)).xy;
                r1.yz = asuint((float4(r1.xxyx))).yz;
                r0.w = (asuint(v1.xxxx) & (255u).xxxx).w;
                r1.x = asuint((float4(r0.wwww))).x;
                precise float4 fxo_shader_fxo_precise_10317 = mad(asfloat(r1.xyzx), float4(0.007874016f, 0.007874016f, 0.007874016f, 0.0f), float4(-1.0f, -1.0f, -1.0f, 0.0f));
                r1.xyz = asuint((fxo_shader_fxo_precise_10317)).xyz;
                precise float4 fxo_shader_fxo_precise_10491 = asfloat(r1.yyyy) * float4(g_world[1][0], g_world[1][1], g_world[1][2], g_world[1][3]).xyzx;
                r2.xyz = asuint((fxo_shader_fxo_precise_10491)).xyz;
                precise float4 fxo_shader_fxo_precise_10670 = mad(asfloat(r1.xxxx), float4(g_world[0][0], g_world[0][1], g_world[0][2], g_world[0][3]).xyxz, asfloat(r2.xyxz));
                r1.xyw = asuint((fxo_shader_fxo_precise_10670)).xyw;
                precise float4 fxo_shader_fxo_precise_10871 = mad(asfloat(r1.zzzz), float4(g_world[2][0], g_world[2][1], g_world[2][2], g_world[2][3]).xyzx, asfloat(r1.xywx));
                r1.xyz = asuint((fxo_shader_fxo_precise_10871)).xyz;
                r0.w = asuint((dot(asfloat(r1.xyzx).xyz, asfloat(r1.xyzx).xyz).xxxx)).w;
                r0.w = asuint((rsqrt(asfloat(r0.wwww)))).w;
                precise float4 fxo_shader_fxo_precise_11197 = asfloat(r0.wwww) * asfloat(r1.xyzx);
                r1.xyz = asuint((fxo_shader_fxo_precise_11197)).xyz;
                r0.x = asuint((dot(asfloat(r0.xyzx).xyz, asfloat(r1.xyzx).xyz).xxxx)).x;
                precise float4 fxo_shader_fxo_precise_11398 = (-abs(asfloat(r0.xxxx))) + (1.0f).xxxx;
                r0.x = asuint((fxo_shader_fxo_precise_11398)).x;
                precise float4 fxo_shader_fxo_precise_11521 = (-asfloat(r0.xxxx)) + (1.0f).xxxx;
                o6.x = (fxo_shader_fxo_precise_11521).x;
            }
        }
    }
    else {
        if (fxo_selection1 == true) {
            if (fxo_selection0 == true) {
                r0.x = asuint((dot(asfloat(r1.xyzx).xyz, asfloat(r1.xyzx).xyz).xxxx)).x;
                r0.x = asuint((rsqrt(asfloat(r0.xxxx)))).x;
                precise float4 fxo_shader_fxo_precise_16900 = asfloat(r0.xxxx) * asfloat(r1.xyzx);
                r1.xyz = asuint((fxo_shader_fxo_precise_16900)).xyz;
                r0.x = asuint((dot(asfloat(r1.yzxy).xyz, asfloat(r0.yzwy).xyz).xxxx)).x;
                precise float4 fxo_shader_fxo_precise_17101 = (-abs(asfloat(r0.xxxx))) + (1.0f).xxxx;
                r0.x = asuint((fxo_shader_fxo_precise_17101)).x;
                precise float4 fxo_shader_fxo_precise_17224 = (-asfloat(r0.xxxx)) + (1.0f).xxxx;
                o6.x = (fxo_shader_fxo_precise_17224).x;
            }
            else {
                r0.w = asuint((dot(asfloat(r0.xyzx).xyz, asfloat(r0.xyzx).xyz).xxxx)).w;
                r0.w = asuint((rsqrt(asfloat(r0.wwww)))).w;
                precise float4 fxo_shader_fxo_precise_12317 = asfloat(r0.wwww) * asfloat(r0.xyzx);
                r0.xyz = asuint((fxo_shader_fxo_precise_12317)).xyz;
                r0.x = asuint((dot(asfloat(r0.yzxy).xyz, asfloat(r1.yzwy).xyz).xxxx)).x;
                precise float4 fxo_shader_fxo_precise_12518 = (-abs(asfloat(r0.xxxx))) + (1.0f).xxxx;
                r0.x = asuint((fxo_shader_fxo_precise_12518)).x;
                precise float4 fxo_shader_fxo_precise_12641 = (-asfloat(r0.xxxx)) + (1.0f).xxxx;
                o6.x = (fxo_shader_fxo_precise_12641).x;
            }
        }
        else {
            if (fxo_selection0 == true) {
                precise float4 fxo_shader_fxo_precise_3693 = asfloat(r2.xyxx) + float4(0.5f, 0.5f, 0.0f, 0.0f);
                r2.xy = asuint((fxo_shader_fxo_precise_3693)).xy;
                precise float4 fxo_shader_fxo_precise_3827 = asfloat(r2.xyxx) * float4(g_atlasDescHM.tex.x, g_atlasDescHM.tex.y, g_atlasDescHM.tex.z, g_atlasDescHM.tex.w).xyxx;
                r2.xy = asuint((fxo_shader_fxo_precise_3827)).xy;
                precise float4 fxo_shader_fxo_precise_4026 = mad(asfloat(r0.zzzw), float4(g_atlasDescHM.tex.x, g_atlasDescHM.tex.y, g_atlasDescHM.tex.z, g_atlasDescHM.tex.w).zzzz, (-float4(g_atlasDescHM.tex.x, g_atlasDescHM.tex.y, g_atlasDescHM.tex.z, g_atlasDescHM.tex.w).wwww));
                r0.zw = asuint((fxo_shader_fxo_precise_4026)).zw;
                precise float4 fxo_shader_fxo_precise_4329 = asfloat(r0.zzzw) + float4(0.0f, 0.0f, -0.5f, -0.5f);
                r0.zw = asuint((fxo_shader_fxo_precise_4329)).zw;
                precise float4 fxo_shader_fxo_precise_4463 = mad(asfloat(r0.zzzw), float4(g_atlasDescHM.tex.x, g_atlasDescHM.tex.y, g_atlasDescHM.tex.z, g_atlasDescHM.tex.w).xxxy, (-asfloat(r2.xxxy)));
                r0.zw = asuint((fxo_shader_fxo_precise_4463)).zw;
                precise float4 fxo_shader_fxo_precise_4687 = mad(asfloat(r0.xyxx), asfloat(r0.zwzz), asfloat(r2.xyxx));
                r0.xy = asuint((fxo_shader_fxo_precise_4687)).xy;
                r0.xyzw = asuint((tex2Dlod(atlasTilesHMSampler, float4(asfloat(r0.xyxx).xy, 0.0f, (0.0f).xxxx.x)).xyzw)).xyzw;
                precise float4 fxo_shader_fxo_precise_4944 = asfloat(r0.xxxx) + float4(asfloat((g_enableVisTunnel) ? 0xffffffffu : 0u), overTerrainHeight, 0.0f, 0.0f).yyyy;
                r0.x = asuint((fxo_shader_fxo_precise_4944)).x;
                precise float4 fxo_shader_fxo_precise_5137 = asfloat(r0.xxxx) + v0.yyyy;
                r1.y = asuint((fxo_shader_fxo_precise_5137)).y;
                precise float4 fxo_shader_fxo_precise_5246 = asfloat(r1.yyyy) * float4(g_viewProjMat[1][0], g_viewProjMat[1][1], g_viewProjMat[1][2], g_viewProjMat[1][3]).xyzw;
                r0.xyzw = asuint((fxo_shader_fxo_precise_5246)).xyzw;
                precise float4 fxo_shader_fxo_precise_5449 = mad(asfloat(r1.xxxx), float4(g_viewProjMat[0][0], g_viewProjMat[0][1], g_viewProjMat[0][2], g_viewProjMat[0][3]).xyzw, asfloat(r0.xyzw));
                r0.xyzw = asuint((fxo_shader_fxo_precise_5449)).xyzw;
                precise float4 fxo_shader_fxo_precise_5674 = mad(asfloat(r1.zzzz), float4(g_viewProjMat[2][0], g_viewProjMat[2][1], g_viewProjMat[2][2], g_viewProjMat[2][3]).xyzw, asfloat(r0.xyzw));
                r0.xyzw = asuint((fxo_shader_fxo_precise_5674)).xyzw;
                precise float4 fxo_shader_fxo_precise_5899 = asfloat(r0.xyzw) + float4(g_viewProjMat[3][0], g_viewProjMat[3][1], g_viewProjMat[3][2], g_viewProjMat[3][3]).xyzw;
                r0.xyzw = asuint((fxo_shader_fxo_precise_5899)).xyzw;
                precise float4 fxo_shader_fxo_precise_6102 = asfloat(r0.wwww) * asfloat(r0.zzzz);
                r0.z = asuint((fxo_shader_fxo_precise_6102)).z;
                precise float4 fxo_shader_fxo_precise_6220 = asfloat(r0.wwww) + float4(diffuseUVSpeedAlphaOffset.x, diffuseUVSpeedAlphaOffset.y, diffuseUVSpeedAlphaOffset.z, diffuseUVSpeedAlphaOffset.w).wwww;
                r1.w = asuint((fxo_shader_fxo_precise_6220)).w;
                o0.xyw = (asfloat(r0.xyxw)).xyw;
                precise float4 fxo_shader_fxo_precise_6486 = asfloat(r0.zzzz) / asfloat(r1.wwww);
                o0.z = (fxo_shader_fxo_precise_6486).z;
                o5.xyzw = (asfloat(r1.xyzw)).xyzw;
                precise float4 fxo_shader_fxo_precise_6635 = v3.xyxx + float4(phase_UV_Speed_Scale.x, phase_UV_Speed_Scale.y, phase_UV_Speed_Scale.z, phase_UV_Speed_Scale.w).xyxx;
                r0.xy = asuint((fxo_shader_fxo_precise_6635)).xy;
                precise float4 fxo_shader_fxo_precise_6837 = asfloat(r0.xxxy) * float4(phase_UV_Speed_Scale.x, phase_UV_Speed_Scale.y, phase_UV_Speed_Scale.z, phase_UV_Speed_Scale.w).zzzw;
                o1.zw = (fxo_shader_fxo_precise_6837).zw;
                precise float4 fxo_shader_fxo_precise_7040 = v3.xyxx + float4(diffuseUVSpeedAlphaOffset.x, diffuseUVSpeedAlphaOffset.y, diffuseUVSpeedAlphaOffset.z, diffuseUVSpeedAlphaOffset.w).xyxx;
                o1.xy = (fxo_shader_fxo_precise_7040).xy;
                precise float4 fxo_shader_fxo_precise_7254 = v3.xyxx + float4(distortion_UV_Speed_Amount.x, distortion_UV_Speed_Amount.y, distortion_UV_Speed_Amount.z, distortion_UV_Speed_Amount.w).xyxx;
                r0.xy = asuint((fxo_shader_fxo_precise_7254)).xy;
                precise float4 fxo_shader_fxo_precise_7480 = asfloat(r0.xyxx) * float4(opacity_UV_Distortion_Amount.x, opacity_UV_Distortion_Amount.y, opacity_UV_Distortion_Amount.z, opacity_UV_Distortion_Amount.w).zwzz;
                o2.xy = (fxo_shader_fxo_precise_7480).xy;
                precise float4 fxo_shader_fxo_precise_7715 = v3.xyxx + float4(opacity_UV_Speed_Scale.x, opacity_UV_Speed_Scale.y, opacity_UV_Speed_Scale.z, opacity_UV_Speed_Scale.w).xyxx;
                r0.xy = asuint((fxo_shader_fxo_precise_7715)).xy;
                precise float4 fxo_shader_fxo_precise_7925 = asfloat(r0.xxxy) * float4(opacity_UV_Speed_Scale.x, opacity_UV_Speed_Scale.y, opacity_UV_Speed_Scale.z, opacity_UV_Speed_Scale.w).zzzw;
                o2.zw = (fxo_shader_fxo_precise_7925).zw;
                precise float4 fxo_shader_fxo_precise_8136 = v2.xyzw * float4(TintlColor.x, TintlColor.y, TintlColor.z, TintlColor.w).xyzw;
                r0.xyzw = asuint((fxo_shader_fxo_precise_8136)).xyzw;
                precise float4 fxo_shader_fxo_precise_8302 = asfloat(r0.xyzw) * float4(diffuseUVSpeedAlphaOffset.x, diffuseUVSpeedAlphaOffset.y, diffuseUVSpeedAlphaOffset.z, diffuseUVSpeedAlphaOffset.w).zzzz;
                o3.xyzw = (fxo_shader_fxo_precise_8302).xyzw;
                precise float4 fxo_shader_fxo_precise_8529 = mad((-asfloat(r1.yyyy)), (0.001f).xxxx, float4(g_fogParams.m_scatterStartEnabled.x, g_fogParams.m_scatterStartEnabled.y, g_fogParams.m_scatterStartEnabled.z, g_fogParams.m_scatterStartEnabled.w).zzzz);
                r0.x = asuint((fxo_shader_fxo_precise_8529)).x;
                precise float4 fxo_shader_fxo_precise_8810 = saturate(asfloat(r0.xxxx) * float4(g_fogParams.m_scatterStartEnabled.x, g_fogParams.m_scatterStartEnabled.y, g_fogParams.m_scatterStartEnabled.z, g_fogParams.m_scatterStartEnabled.w).wwww);
                r0.x = asuint((fxo_shader_fxo_precise_8810)).x;
                precise float4 fxo_shader_fxo_precise_9081 = asfloat(r1.xzxz) + (-float4(g_fogParams.m_innerBB.x, g_fogParams.m_innerBB.y, g_fogParams.m_innerBB.z, g_fogParams.m_innerBB.w).xyzw);
                r2.xyzw = asuint((fxo_shader_fxo_precise_9081)).xyzw;
                precise float4 fxo_shader_fxo_precise_9303 = saturate(asfloat(r2.xyzw) * float4(g_fogParams.m_outerBB.x, g_fogParams.m_outerBB.y, g_fogParams.m_outerBB.z, g_fogParams.m_outerBB.w).xyzw);
                r2.xyzw = asuint((fxo_shader_fxo_precise_9303)).xyzw;
                r0.yz = asuint((max(asfloat(r2.yywy), asfloat(r2.xxzx)))).yz;
                r0.y = asuint((max(asfloat(r0.zzzz), asfloat(r0.yyyy)))).y;
                precise float4 fxo_shader_fxo_precise_9662 = asfloat(r0.xxxx) * asfloat(r0.yyyy);
                r0.x = asuint((fxo_shader_fxo_precise_9662)).x;
                r0.y = asuint((asfloat((float4(0.0f, 0.0f, 0.0f, 0.0f) != float4(g_fogParams.m_colorEdgeFog.x, g_fogParams.m_colorEdgeFog.y, g_fogParams.m_colorEdgeFog.z, g_fogParams.m_colorEdgeFog.w).wwww) ? 0xffffffffu : 0u))).y;
                r0.x = (r0.xxxx & r0.yyyy).x;
                precise float4 fxo_shader_fxo_precise_10034 = asfloat(r1.xxyz) + (-float4(g_cameraPos.x, g_cameraPos.y, g_cameraPos.z, g_cameraPos.w).xxyz);
                r0.yzw = asuint((fxo_shader_fxo_precise_10034)).yzw;
                precise float4 fxo_shader_fxo_precise_10216 = (-asfloat(r1.xyzx)) + float4(g_cameraPos.x, g_cameraPos.y, g_cameraPos.z, g_cameraPos.w).xyzx;
                r1.xyz = asuint((fxo_shader_fxo_precise_10216)).xyz;
                r1.w = asuint((asfloat(((0.001f).xxxx < abs(asfloat(r0.zzzz))) ? 0xffffffffu : 0u))).w;
                r1.w = asuint((asuint(asfloat(r1.wwww)) != 0u ? asfloat(r0.zzzz) : (0.001f).xxxx)).w;
                r0.y = asuint((dot(asfloat(r0.yzwy).xyz, asfloat(r0.yzwy).xyz).xxxx)).y;
                precise float4 fxo_shader_fxo_precise_10653 = asfloat(r1.wwww) * float4(g_fogParams.m_densityHeightFalloffDistance.x, g_fogParams.m_densityHeightFalloffDistance.y, g_fogParams.m_densityHeightFalloffDistance.z, g_fogParams.m_densityHeightFalloffDistance.w).yyyy;
                r0.z = asuint((fxo_shader_fxo_precise_10653)).z;
                r0.w = asuint((exp2((-asfloat(r0.zzzz))))).w;
                precise float4 fxo_shader_fxo_precise_11002 = (-asfloat(r0.wwww)) + (1.0f).xxxx;
                r0.w = asuint((fxo_shader_fxo_precise_11002)).w;
                precise float4 fxo_shader_fxo_precise_11120 = asfloat(r0.wwww) * float4(g_fogParamsView.x, g_fogParamsView.y, g_fogParamsView.z, g_fogParamsView.w).xxxx;
                r0.w = asuint((fxo_shader_fxo_precise_11120)).w;
                precise float4 fxo_shader_fxo_precise_11311 = asfloat(r0.wwww) / asfloat(r0.zzzz);
                r0.z = asuint((fxo_shader_fxo_precise_11311)).z;
                r0.w = asuint((rsqrt(asfloat(r0.yyyy)))).w;
                precise float4 fxo_shader_fxo_precise_11479 = mad(asfloat(r0.yyyy), asfloat(r0.wwww), (-float4(g_fogParams.m_densityHeightFalloffDistance.x, g_fogParams.m_densityHeightFalloffDistance.y, g_fogParams.m_densityHeightFalloffDistance.z, g_fogParams.m_densityHeightFalloffDistance.w).zzzz));
                r0.y = asuint((fxo_shader_fxo_precise_11479)).y;
                r0.y = asuint((max(asfloat(r0.yyyy), (0.0f).xxxx))).y;
                precise float4 fxo_shader_fxo_precise_11862 = asfloat(r0.yyyy) * asfloat(r0.zzzz);
                r0.y = asuint((fxo_shader_fxo_precise_11862)).y;
                r0.y = asuint((exp2((-asfloat(r0.yyyy))))).y;
                r0.y = asuint((min(asfloat(r0.yyyy), (1.0f).xxxx))).y;
                precise float4 fxo_shader_fxo_precise_12091 = (-asfloat(r0.yyyy)) + (1.0f).xxxx;
                r0.y = asuint((fxo_shader_fxo_precise_12091)).y;
                precise float4 fxo_shader_fxo_precise_12209 = (-asfloat(r0.yyyy)) + (1.0f).xxxx;
                r0.z = asuint((fxo_shader_fxo_precise_12209)).z;
                precise float4 fxo_shader_fxo_precise_12327 = mad(asfloat(r0.xxxx), asfloat(r0.zzzz), asfloat(r0.yyyy));
                r0.x = asuint((fxo_shader_fxo_precise_12327)).x;
                precise float4 fxo_shader_fxo_precise_12469 = asfloat(r0.xxxx) * float4(g_fogParams.m_colorEdgeFog.x, g_fogParams.m_colorEdgeFog.y, g_fogParams.m_colorEdgeFog.z, g_fogParams.m_colorEdgeFog.w).xxyz;
                r0.yzw = asuint((fxo_shader_fxo_precise_12469)).yzw;
                precise float4 fxo_shader_fxo_precise_12708 = mad((-asfloat(r0.xxxx)), float4(g_fogParams.m_scatterStartEnabled.x, g_fogParams.m_scatterStartEnabled.y, g_fogParams.m_scatterStartEnabled.z, g_fogParams.m_scatterStartEnabled.w).yyyy, (1.0f).xxxx);
                r2.w = asuint((fxo_shader_fxo_precise_12708)).w;
                precise float4 fxo_shader_fxo_precise_12991 = asfloat(r0.yzwy) * float4(g_fogParams.m_scatterStartEnabled.x, g_fogParams.m_scatterStartEnabled.y, g_fogParams.m_scatterStartEnabled.z, g_fogParams.m_scatterStartEnabled.w).yyyy;
                r2.xyz = asuint((fxo_shader_fxo_precise_12991)).xyz;
                precise float4 fxo_shader_fxo_precise_13258 = mad(asfloat(r2.xyzx), float4(g_localFogForwardParams.x, g_localFogForwardParams.y, g_localFogForwardParams.z, g_localFogForwardParams.w).wwww, float4(g_localFogForwardParams.x, g_localFogForwardParams.y, g_localFogForwardParams.z, g_localFogForwardParams.w).xyzx);
                r0.xyz = asuint((fxo_shader_fxo_precise_13258)).xyz;
                precise float4 fxo_shader_fxo_precise_13610 = asfloat(r2.wwww) * float4(g_localFogForwardParams.x, g_localFogForwardParams.y, g_localFogForwardParams.z, g_localFogForwardParams.w).wwww;
                r0.w = asuint((fxo_shader_fxo_precise_13610)).w;
                r1.w = asuint((asfloat((float4(0.0f, 0.0f, 0.0f, 0.0f) != float4(g_localFogForwardEnable.x, g_localFogForwardEnable.y, g_localFogForwardEnable.z, g_localFogForwardEnable.w).xxxx) ? 0xffffffffu : 0u))).w;
                o4.xyzw = (asuint(asfloat(r1.wwww)) != 0u ? asfloat(r0.xyzw) : asfloat(r2.xyzw)).xyzw;
                r0.x = asuint((dot(asfloat(r1.xyzx).xyz, asfloat(r1.xyzx).xyz).xxxx)).x;
                r0.x = asuint((rsqrt(asfloat(r0.xxxx)))).x;
                precise float4 fxo_shader_fxo_precise_14257 = asfloat(r0.xxxx) * asfloat(r1.xyzx);
                r0.xyz = asuint((fxo_shader_fxo_precise_14257)).xyz;
                r1.y = (asuint(v1.xxxx) >> ((8u).xxxx & 31u)).y;
                r1.z = (asuint(v1.xxxx) >> ((16u).xxxx & 31u)).z;
                r1.xy = (r1.yzyy & uint4(255u, 255u, 0u, 0u)).xy;
                r1.yz = asuint((float4(r1.xxyx))).yz;
                r0.w = (asuint(v1.xxxx) & (255u).xxxx).w;
                r1.x = asuint((float4(r0.wwww))).x;
                precise float4 fxo_shader_fxo_precise_14670 = mad(asfloat(r1.xyzx), float4(0.007874016f, 0.007874016f, 0.007874016f, 0.0f), float4(-1.0f, -1.0f, -1.0f, 0.0f));
                r1.xyz = asuint((fxo_shader_fxo_precise_14670)).xyz;
                precise float4 fxo_shader_fxo_precise_14844 = asfloat(r1.yyyy) * float4(g_world[1][0], g_world[1][1], g_world[1][2], g_world[1][3]).xyzx;
                r2.xyz = asuint((fxo_shader_fxo_precise_14844)).xyz;
                precise float4 fxo_shader_fxo_precise_15023 = mad(asfloat(r1.xxxx), float4(g_world[0][0], g_world[0][1], g_world[0][2], g_world[0][3]).xyxz, asfloat(r2.xyxz));
                r1.xyw = asuint((fxo_shader_fxo_precise_15023)).xyw;
                precise float4 fxo_shader_fxo_precise_15224 = mad(asfloat(r1.zzzz), float4(g_world[2][0], g_world[2][1], g_world[2][2], g_world[2][3]).xyzx, asfloat(r1.xywx));
                r1.xyz = asuint((fxo_shader_fxo_precise_15224)).xyz;
                r0.w = asuint((dot(asfloat(r1.xyzx).xyz, asfloat(r1.xyzx).xyz).xxxx)).w;
                r0.w = asuint((rsqrt(asfloat(r0.wwww)))).w;
                precise float4 fxo_shader_fxo_precise_15550 = asfloat(r0.wwww) * asfloat(r1.xyzx);
                r1.xyz = asuint((fxo_shader_fxo_precise_15550)).xyz;
                r0.x = asuint((dot(asfloat(r0.xyzx).xyz, asfloat(r1.xyzx).xyz).xxxx)).x;
                precise float4 fxo_shader_fxo_precise_15751 = (-abs(asfloat(r0.xxxx))) + (1.0f).xxxx;
                r0.x = asuint((fxo_shader_fxo_precise_15751)).x;
                precise float4 fxo_shader_fxo_precise_15874 = (-asfloat(r0.xxxx)) + (1.0f).xxxx;
                o6.x = (fxo_shader_fxo_precise_15874).x;
            }
            else {

                v0.xyzw = input.position0;
                v1.x = asfloat(input.normal0);
                v2.xyzw = input.color0;
                v3.xy = input.texcoord0;

                precise float4 fxo_shader_fxo_precise_0 = v0.yyyy * float4(g_world[1][0], g_world[1][1], g_world[1][2], g_world[1][3]).xyzx;
                r0.xyz = asuint((fxo_shader_fxo_precise_0)).xyz;
                precise float4 fxo_shader_fxo_precise_162 = mad(v0.xxxx, float4(g_world[0][0], g_world[0][1], g_world[0][2], g_world[0][3]).xyzx, asfloat(r0.xyzx));
                r0.xyz = asuint((fxo_shader_fxo_precise_162)).xyz;
                precise float4 fxo_shader_fxo_precise_350 = mad(v0.zzzz, float4(g_world[2][0], g_world[2][1], g_world[2][2], g_world[2][3]).xyzx, asfloat(r0.xyzx));
                r0.xyz = asuint((fxo_shader_fxo_precise_350)).xyz;
                precise float4 fxo_shader_fxo_precise_538 = asfloat(r0.xyzx) + float4(g_world[3][0], g_world[3][1], g_world[3][2], g_world[3][3]).xyzx;
                r0.xyz = asuint((fxo_shader_fxo_precise_538)).xyz;
                precise float4 fxo_shader_fxo_precise_713 = asfloat(r0.yyyy) * float4(g_viewProjMat[1][0], g_viewProjMat[1][1], g_viewProjMat[1][2], g_viewProjMat[1][3]).xyzw;
                r1.xyzw = asuint((fxo_shader_fxo_precise_713)).xyzw;
                precise float4 fxo_shader_fxo_precise_914 = mad(asfloat(r0.xxxx), float4(g_viewProjMat[0][0], g_viewProjMat[0][1], g_viewProjMat[0][2], g_viewProjMat[0][3]).xyzw, asfloat(r1.xyzw));
                r1.xyzw = asuint((fxo_shader_fxo_precise_914)).xyzw;
                precise float4 fxo_shader_fxo_precise_1137 = mad(asfloat(r0.zzzz), float4(g_viewProjMat[2][0], g_viewProjMat[2][1], g_viewProjMat[2][2], g_viewProjMat[2][3]).xyzw, asfloat(r1.xyzw));
                r1.xyzw = asuint((fxo_shader_fxo_precise_1137)).xyzw;
                precise float4 fxo_shader_fxo_precise_1362 = asfloat(r1.xyzw) + float4(g_viewProjMat[3][0], g_viewProjMat[3][1], g_viewProjMat[3][2], g_viewProjMat[3][3]).xyzw;
                r1.xyzw = asuint((fxo_shader_fxo_precise_1362)).xyzw;
                precise float4 fxo_shader_fxo_precise_1565 = asfloat(r1.wwww) * asfloat(r1.zzzz);
                r1.z = asuint((fxo_shader_fxo_precise_1565)).z;
                precise float4 fxo_shader_fxo_precise_1683 = asfloat(r1.wwww) + float4(diffuseUVSpeedAlphaOffset.x, diffuseUVSpeedAlphaOffset.y, diffuseUVSpeedAlphaOffset.z, diffuseUVSpeedAlphaOffset.w).wwww;
                r0.w = asuint((fxo_shader_fxo_precise_1683)).w;
                o0.xyw = (asfloat(r1.xyxw)).xyw;
                precise float4 fxo_shader_fxo_precise_1949 = asfloat(r1.zzzz) / asfloat(r0.wwww);
                o0.z = (fxo_shader_fxo_precise_1949).z;
                o5.xyzw = (asfloat(r0.xyzw)).xyzw;
                precise float4 fxo_shader_fxo_precise_2098 = v3.xyxx + float4(phase_UV_Speed_Scale.x, phase_UV_Speed_Scale.y, phase_UV_Speed_Scale.z, phase_UV_Speed_Scale.w).xyxx;
                r1.xy = asuint((fxo_shader_fxo_precise_2098)).xy;
                precise float4 fxo_shader_fxo_precise_2300 = asfloat(r1.xxxy) * float4(phase_UV_Speed_Scale.x, phase_UV_Speed_Scale.y, phase_UV_Speed_Scale.z, phase_UV_Speed_Scale.w).zzzw;
                o1.zw = (fxo_shader_fxo_precise_2300).zw;
                precise float4 fxo_shader_fxo_precise_2503 = v3.xyxx + float4(diffuseUVSpeedAlphaOffset.x, diffuseUVSpeedAlphaOffset.y, diffuseUVSpeedAlphaOffset.z, diffuseUVSpeedAlphaOffset.w).xyxx;
                o1.xy = (fxo_shader_fxo_precise_2503).xy;
                precise float4 fxo_shader_fxo_precise_2717 = v3.xyxx + float4(distortion_UV_Speed_Amount.x, distortion_UV_Speed_Amount.y, distortion_UV_Speed_Amount.z, distortion_UV_Speed_Amount.w).xyxx;
                r1.xy = asuint((fxo_shader_fxo_precise_2717)).xy;
                precise float4 fxo_shader_fxo_precise_2943 = asfloat(r1.xyxx) * float4(opacity_UV_Distortion_Amount.x, opacity_UV_Distortion_Amount.y, opacity_UV_Distortion_Amount.z, opacity_UV_Distortion_Amount.w).zwzz;
                o2.xy = (fxo_shader_fxo_precise_2943).xy;
                precise float4 fxo_shader_fxo_precise_3178 = v3.xyxx + float4(opacity_UV_Speed_Scale.x, opacity_UV_Speed_Scale.y, opacity_UV_Speed_Scale.z, opacity_UV_Speed_Scale.w).xyxx;
                r1.xy = asuint((fxo_shader_fxo_precise_3178)).xy;
                precise float4 fxo_shader_fxo_precise_3388 = asfloat(r1.xxxy) * float4(opacity_UV_Speed_Scale.x, opacity_UV_Speed_Scale.y, opacity_UV_Speed_Scale.z, opacity_UV_Speed_Scale.w).zzzw;
                o2.zw = (fxo_shader_fxo_precise_3388).zw;
                precise float4 fxo_shader_fxo_precise_3599 = v2.xyzw * float4(TintlColor.x, TintlColor.y, TintlColor.z, TintlColor.w).xyzw;
                r1.xyzw = asuint((fxo_shader_fxo_precise_3599)).xyzw;
                precise float4 fxo_shader_fxo_precise_3765 = asfloat(r1.xyzw) * float4(diffuseUVSpeedAlphaOffset.x, diffuseUVSpeedAlphaOffset.y, diffuseUVSpeedAlphaOffset.z, diffuseUVSpeedAlphaOffset.w).zzzz;
                o3.xyzw = (fxo_shader_fxo_precise_3765).xyzw;
                precise float4 fxo_shader_fxo_precise_3992 = asfloat(r0.xzxz) + (-float4(g_fogParams.m_innerBB.x, g_fogParams.m_innerBB.y, g_fogParams.m_innerBB.z, g_fogParams.m_innerBB.w).xyzw);
                r1.xyzw = asuint((fxo_shader_fxo_precise_3992)).xyzw;
                precise float4 fxo_shader_fxo_precise_4214 = saturate(asfloat(r1.xyzw) * float4(g_fogParams.m_outerBB.x, g_fogParams.m_outerBB.y, g_fogParams.m_outerBB.z, g_fogParams.m_outerBB.w).xyzw);
                r1.xyzw = asuint((fxo_shader_fxo_precise_4214)).xyzw;
                r1.xy = asuint((max(asfloat(r1.ywyy), asfloat(r1.xzxx)))).xy;
                r0.w = asuint((max(asfloat(r1.yyyy), asfloat(r1.xxxx)))).w;
                precise float4 fxo_shader_fxo_precise_4573 = mad((-asfloat(r0.yyyy)), (0.001f).xxxx, float4(g_fogParams.m_scatterStartEnabled.x, g_fogParams.m_scatterStartEnabled.y, g_fogParams.m_scatterStartEnabled.z, g_fogParams.m_scatterStartEnabled.w).zzzz);
                r1.x = asuint((fxo_shader_fxo_precise_4573)).x;
                precise float4 fxo_shader_fxo_precise_4853 = saturate(asfloat(r1.xxxx) * float4(g_fogParams.m_scatterStartEnabled.x, g_fogParams.m_scatterStartEnabled.y, g_fogParams.m_scatterStartEnabled.z, g_fogParams.m_scatterStartEnabled.w).wwww);
                r1.x = asuint((fxo_shader_fxo_precise_4853)).x;
                precise float4 fxo_shader_fxo_precise_5124 = asfloat(r0.wwww) * asfloat(r1.xxxx);
                r0.w = asuint((fxo_shader_fxo_precise_5124)).w;
                r1.x = asuint((asfloat((float4(0.0f, 0.0f, 0.0f, 0.0f) != float4(g_fogParams.m_colorEdgeFog.x, g_fogParams.m_colorEdgeFog.y, g_fogParams.m_colorEdgeFog.z, g_fogParams.m_colorEdgeFog.w).wwww) ? 0xffffffffu : 0u))).x;
                r0.w = (r0.wwww & r1.xxxx).w;
                precise float4 fxo_shader_fxo_precise_5492 = asfloat(r0.xyzx) + (-float4(g_cameraPos.x, g_cameraPos.y, g_cameraPos.z, g_cameraPos.w).xyzx);
                r1.xyz = asuint((fxo_shader_fxo_precise_5492)).xyz;
                precise float4 fxo_shader_fxo_precise_5672 = (-asfloat(r0.xyzx)) + float4(g_cameraPos.x, g_cameraPos.y, g_cameraPos.z, g_cameraPos.w).xyzx;
                r0.xyz = asuint((fxo_shader_fxo_precise_5672)).xyz;
                r1.w = asuint((asfloat(((0.001f).xxxx < abs(asfloat(r1.yyyy))) ? 0xffffffffu : 0u))).w;
                r1.w = asuint((asuint(asfloat(r1.wwww)) != 0u ? asfloat(r1.yyyy) : (0.001f).xxxx)).w;
                r1.x = asuint((dot(asfloat(r1.xyzx).xyz, asfloat(r1.xyzx).xyz).xxxx)).x;
                precise float4 fxo_shader_fxo_precise_6105 = asfloat(r1.wwww) * float4(g_fogParams.m_densityHeightFalloffDistance.x, g_fogParams.m_densityHeightFalloffDistance.y, g_fogParams.m_densityHeightFalloffDistance.z, g_fogParams.m_densityHeightFalloffDistance.w).yyyy;
                r1.y = asuint((fxo_shader_fxo_precise_6105)).y;
                r1.z = asuint((exp2((-asfloat(r1.yyyy))))).z;
                precise float4 fxo_shader_fxo_precise_6452 = (-asfloat(r1.zzzz)) + (1.0f).xxxx;
                r1.z = asuint((fxo_shader_fxo_precise_6452)).z;
                precise float4 fxo_shader_fxo_precise_6567 = asfloat(r1.zzzz) * float4(g_fogParamsView.x, g_fogParamsView.y, g_fogParamsView.z, g_fogParamsView.w).xxxx;
                r1.z = asuint((fxo_shader_fxo_precise_6567)).z;
                precise float4 fxo_shader_fxo_precise_6756 = asfloat(r1.zzzz) / asfloat(r1.yyyy);
                r1.y = asuint((fxo_shader_fxo_precise_6756)).y;
                r1.z = asuint((rsqrt(asfloat(r1.xxxx)))).z;
                precise float4 fxo_shader_fxo_precise_6922 = mad(asfloat(r1.xxxx), asfloat(r1.zzzz), (-float4(g_fogParams.m_densityHeightFalloffDistance.x, g_fogParams.m_densityHeightFalloffDistance.y, g_fogParams.m_densityHeightFalloffDistance.z, g_fogParams.m_densityHeightFalloffDistance.w).zzzz));
                r1.x = asuint((fxo_shader_fxo_precise_6922)).x;
                r1.x = asuint((max(asfloat(r1.xxxx), (0.0f).xxxx))).x;
                precise float4 fxo_shader_fxo_precise_7302 = asfloat(r1.xxxx) * asfloat(r1.yyyy);
                r1.x = asuint((fxo_shader_fxo_precise_7302)).x;
                r1.x = asuint((exp2((-asfloat(r1.xxxx))))).x;
                r1.x = asuint((min(asfloat(r1.xxxx), (1.0f).xxxx))).x;
                precise float4 fxo_shader_fxo_precise_7528 = (-asfloat(r1.xxxx)) + (1.0f).xxxx;
                r1.x = asuint((fxo_shader_fxo_precise_7528)).x;
                precise float4 fxo_shader_fxo_precise_7644 = (-asfloat(r1.xxxx)) + (1.0f).xxxx;
                r1.y = asuint((fxo_shader_fxo_precise_7644)).y;
                precise float4 fxo_shader_fxo_precise_7760 = mad(asfloat(r0.wwww), asfloat(r1.yyyy), asfloat(r1.xxxx));
                r0.w = asuint((fxo_shader_fxo_precise_7760)).w;
                precise float4 fxo_shader_fxo_precise_7900 = asfloat(r0.wwww) * float4(g_fogParams.m_colorEdgeFog.x, g_fogParams.m_colorEdgeFog.y, g_fogParams.m_colorEdgeFog.z, g_fogParams.m_colorEdgeFog.w).xyzx;
                r1.xyz = asuint((fxo_shader_fxo_precise_7900)).xyz;
                precise float4 fxo_shader_fxo_precise_8137 = mad((-asfloat(r0.wwww)), float4(g_fogParams.m_scatterStartEnabled.x, g_fogParams.m_scatterStartEnabled.y, g_fogParams.m_scatterStartEnabled.z, g_fogParams.m_scatterStartEnabled.w).yyyy, (1.0f).xxxx);
                r2.w = asuint((fxo_shader_fxo_precise_8137)).w;
                precise float4 fxo_shader_fxo_precise_8418 = asfloat(r1.xyzx) * float4(g_fogParams.m_scatterStartEnabled.x, g_fogParams.m_scatterStartEnabled.y, g_fogParams.m_scatterStartEnabled.z, g_fogParams.m_scatterStartEnabled.w).yyyy;
                r2.xyz = asuint((fxo_shader_fxo_precise_8418)).xyz;
                precise float4 fxo_shader_fxo_precise_8683 = mad(asfloat(r2.xyzx), float4(g_localFogForwardParams.x, g_localFogForwardParams.y, g_localFogForwardParams.z, g_localFogForwardParams.w).wwww, float4(g_localFogForwardParams.x, g_localFogForwardParams.y, g_localFogForwardParams.z, g_localFogForwardParams.w).xyzx);
                r1.xyz = asuint((fxo_shader_fxo_precise_8683)).xyz;
                precise float4 fxo_shader_fxo_precise_9033 = asfloat(r2.wwww) * float4(g_localFogForwardParams.x, g_localFogForwardParams.y, g_localFogForwardParams.z, g_localFogForwardParams.w).wwww;
                r1.w = asuint((fxo_shader_fxo_precise_9033)).w;
                r0.w = asuint((asfloat((float4(0.0f, 0.0f, 0.0f, 0.0f) != float4(g_localFogForwardEnable.x, g_localFogForwardEnable.y, g_localFogForwardEnable.z, g_localFogForwardEnable.w).xxxx) ? 0xffffffffu : 0u))).w;
                o4.xyzw = (asuint(asfloat(r0.wwww)) != 0u ? asfloat(r1.xyzw) : asfloat(r2.xyzw)).xyzw;
                r0.w = asuint((dot(asfloat(r0.xyzx).xyz, asfloat(r0.xyzx).xyz).xxxx)).w;
                r0.w = asuint((rsqrt(asfloat(r0.wwww)))).w;
                precise float4 fxo_shader_fxo_precise_9678 = asfloat(r0.wwww) * asfloat(r0.xyzx);
                r0.xyz = asuint((fxo_shader_fxo_precise_9678)).xyz;
                r1.y = (asuint(v1.xxxx) >> ((8u).xxxx & 31u)).y;
                r1.z = (asuint(v1.xxxx) >> ((16u).xxxx & 31u)).z;
                r1.xy = (r1.yzyy & uint4(255u, 255u, 0u, 0u)).xy;
                r1.yz = asuint((float4(r1.xxyx))).yz;
                r0.w = (asuint(v1.xxxx) & (255u).xxxx).w;
                r1.x = asuint((float4(r0.wwww))).x;
                precise float4 fxo_shader_fxo_precise_10089 = mad(asfloat(r1.xyzx), float4(0.007874016f, 0.007874016f, 0.007874016f, 0.0f), float4(-1.0f, -1.0f, -1.0f, 0.0f));
                r1.xyz = asuint((fxo_shader_fxo_precise_10089)).xyz;
                precise float4 fxo_shader_fxo_precise_10263 = asfloat(r1.yyyy) * float4(g_world[1][0], g_world[1][1], g_world[1][2], g_world[1][3]).xyzx;
                r2.xyz = asuint((fxo_shader_fxo_precise_10263)).xyz;
                precise float4 fxo_shader_fxo_precise_10442 = mad(asfloat(r1.xxxx), float4(g_world[0][0], g_world[0][1], g_world[0][2], g_world[0][3]).xyxz, asfloat(r2.xyxz));
                r1.xyw = asuint((fxo_shader_fxo_precise_10442)).xyw;
                precise float4 fxo_shader_fxo_precise_10643 = mad(asfloat(r1.zzzz), float4(g_world[2][0], g_world[2][1], g_world[2][2], g_world[2][3]).xyzx, asfloat(r1.xywx));
                r1.xyz = asuint((fxo_shader_fxo_precise_10643)).xyz;
                r0.w = asuint((dot(asfloat(r1.xyzx).xyz, asfloat(r1.xyzx).xyz).xxxx)).w;
                r0.w = asuint((rsqrt(asfloat(r0.wwww)))).w;
                precise float4 fxo_shader_fxo_precise_10969 = asfloat(r0.wwww) * asfloat(r1.xyzx);
                r1.xyz = asuint((fxo_shader_fxo_precise_10969)).xyz;
                r0.x = asuint((dot(asfloat(r0.xyzx).xyz, asfloat(r1.xyzx).xyz).xxxx)).x;
                precise float4 fxo_shader_fxo_precise_11170 = (-abs(asfloat(r0.xxxx))) + (1.0f).xxxx;
                r0.x = asuint((fxo_shader_fxo_precise_11170)).x;
                precise float4 fxo_shader_fxo_precise_11293 = (-asfloat(r0.xxxx)) + (1.0f).xxxx;
                o6.x = (fxo_shader_fxo_precise_11293).x;
            }
        }
    }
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
    if (fxo_selection2 == true) {
        if (fxo_selection1 == true) {
            if (fxo_selection0 == true) {
                uint4 r3 = 0u;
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
                r1.xyzw = asuint((phaseMap.Sample(SS_FILTER_AUTO_ADDRESS_AUTO_shared, v1.zwzz.xy).xyzw)).xyzw;
                precise float4 fxo_shader_fxo_precise_711 = asfloat(r1.yyyy) + (-0.5f).xxxx;
                r0.y = asuint((fxo_shader_fxo_precise_711)).y;
                precise float4 fxo_shader_fxo_precise_821 = asfloat(r0.yyyy) + asfloat(r0.yyyy);
                r0.y = asuint((fxo_shader_fxo_precise_821)).y;
                precise float4 fxo_shader_fxo_precise_937 = mad(float4(g_time.x, g_time.y, g_time.z, g_time.w).xxxx, float4(distortionFrequency, 0.0f, 0.0f, 0.0f).xxxx, asfloat(r0.yyyy));
                r0.y = asuint((fxo_shader_fxo_precise_937)).y;
                r0.z = asuint((floor(asfloat(r0.yyyy)))).z;
                precise float4 fxo_shader_fxo_precise_1192 = mad((-float4(distortionFrames.x, distortionFrames.y, distortionFrames.z, distortionFrames.w).xxxy), asfloat(r0.zzzz), v2.xxxy);
                r0.zw = asuint((fxo_shader_fxo_precise_1192)).zw;
                precise float4 fxo_shader_fxo_precise_1403 = asfloat(r0.zzzw) + float4(distortionFrames.x, distortionFrames.y, distortionFrames.z, distortionFrames.w).zzzw;
                r0.zw = asuint((fxo_shader_fxo_precise_1403)).zw;
                precise float4 fxo_shader_fxo_precise_1598 = asfloat(r0.yyyy) + (-0.5f).xxxx;
                r1.x = asuint((fxo_shader_fxo_precise_1598)).x;
                r1.x = asuint((floor(asfloat(r1.xxxx)))).x;
                precise float4 fxo_shader_fxo_precise_1758 = mad((-float4(distortionFrames.x, distortionFrames.y, distortionFrames.z, distortionFrames.w).xyxx), asfloat(r1.xxxx), v2.xyxx);
                r1.xy = asuint((fxo_shader_fxo_precise_1758)).xy;
                r2.xyzw = asuint((distortionMap.Sample(SS_FILTER_AUTO_ADDRESS_AUTO_shared, asfloat(r0.zwzz).xy).xyzw)).xyzw;
                precise float4 fxo_shader_fxo_precise_2082 = asfloat(r2.xxxy) + float4(0.0f, 0.0f, -0.5f, -0.5f);
                r0.zw = asuint((fxo_shader_fxo_precise_2082)).zw;
                precise float4 fxo_shader_fxo_precise_2212 = asfloat(r0.zzzw) + asfloat(r0.zzzw);
                r0.zw = asuint((fxo_shader_fxo_precise_2212)).zw;
                r1.xyzw = asuint((distortionMap.Sample(SS_FILTER_AUTO_ADDRESS_AUTO_shared, asfloat(r1.xyxx).xy).xyzw)).xyzw;
                precise float4 fxo_shader_fxo_precise_2445 = asfloat(r1.xyxx) + float4(-0.5f, -0.5f, 0.0f, 0.0f);
                r1.xy = asuint((fxo_shader_fxo_precise_2445)).xy;
                precise float4 fxo_shader_fxo_precise_2575 = asfloat(r1.xyxx) + asfloat(r1.xyxx);
                r1.xy = asuint((fxo_shader_fxo_precise_2575)).xy;
                precise float4 fxo_shader_fxo_precise_2695 = mad(asfloat(r0.yyyy), (6.283185f).xxxx, (-1.5707963f).xxxx);
                r0.y = asuint((fxo_shader_fxo_precise_2695)).y;
                r0.y = asuint((sin(asfloat(r0.yyyy)))).y;
                precise float4 fxo_shader_fxo_precise_2871 = asfloat(r0.yyyy) + (1.0f).xxxx;
                r0.y = asuint((fxo_shader_fxo_precise_2871)).y;
                precise float4 fxo_shader_fxo_precise_2984 = asfloat(r0.yyyy) * (0.5f).xxxx;
                r1.z = asuint((fxo_shader_fxo_precise_2984)).z;
                precise float4 fxo_shader_fxo_precise_3097 = mad((-asfloat(r0.yyyy)), (0.5f).xxxx, (1.0f).xxxx);
                r0.y = asuint((fxo_shader_fxo_precise_3097)).y;
                precise float4 fxo_shader_fxo_precise_3230 = asfloat(r0.yyyy) * asfloat(r1.xyxx);
                r1.xy = asuint((fxo_shader_fxo_precise_3230)).xy;
                precise float4 fxo_shader_fxo_precise_3350 = mad(asfloat(r0.zzwz), asfloat(r1.zzzz), asfloat(r1.xxyx));
                r0.yz = asuint((fxo_shader_fxo_precise_3350)).yz;
                precise float4 fxo_shader_fxo_precise_3492 = mad(asfloat(r0.yzyy), float4(distortion_UV_Speed_Amount.x, distortion_UV_Speed_Amount.y, distortion_UV_Speed_Amount.z, distortion_UV_Speed_Amount.w).zwzz, v1.xyxx);
                r1.xy = asuint((fxo_shader_fxo_precise_3492)).xy;
                r1.xyzw = asuint((diffuseMap.Sample(SS_FILTER_AUTO_ADDRESS_AUTO_shared, asfloat(r1.xyxx).xy).xyzw)).xyzw;
                precise float4 fxo_shader_fxo_precise_3850 = asfloat(r0.yyzy) * float4(opacity_UV_Distortion_Amount.x, opacity_UV_Distortion_Amount.y, opacity_UV_Distortion_Amount.z, opacity_UV_Distortion_Amount.w).xxyx;
                r0.yz = asuint((fxo_shader_fxo_precise_3850)).yz;
                precise float4 fxo_shader_fxo_precise_4093 = mad(asfloat(r0.yyzy), float4(opacity_UV_Speed_Scale.x, opacity_UV_Speed_Scale.y, opacity_UV_Speed_Scale.z, opacity_UV_Speed_Scale.w).zzwz, v2.zzwz);
                r0.yz = asuint((fxo_shader_fxo_precise_4093)).yz;
                r2.xyzw = asuint((opacityMap.Sample(SS_FILTER_AUTO_ADDRESS_AUTO_shared, asfloat(r0.yzyy).xy).xyzw)).xyzw;
                r3.x = asuint((v6.xxxx)).x;
                r3.yw = asuint((float4(0.0f, 0.5f, 0.0f, 0.5f))).yw;
                r4.xyzw = asuint((rampFreshnelMap.Sample(SS_FILTER_LINEAR_ADDRESS_CLAMP_shared, asfloat(r3.xyxx).xy).xyzw)).xyzw;
                precise float4 fxo_shader_fxo_precise_4642 = saturate(asfloat(r0.xxxx) + float4(alphaFadeAmountSoft.x, alphaFadeAmountSoft.y, alphaFadeAmountSoft.z, alphaFadeAmountSoft.w).xxxx);
                r0.x = asuint((fxo_shader_fxo_precise_4642)).x;
                precise float4 fxo_shader_fxo_precise_4857 = asfloat(r0.xxxx) * v3.wwww;
                r0.x = asuint((fxo_shader_fxo_precise_4857)).x;
                precise float4 fxo_shader_fxo_precise_4966 = asfloat(r2.yyyy) * asfloat(r0.xxxx);
                r0.x = asuint((fxo_shader_fxo_precise_4966)).x;
                precise float4 fxo_shader_fxo_precise_5084 = asfloat(r1.wwww) * asfloat(r0.xxxx);
                r0.x = asuint((fxo_shader_fxo_precise_5084)).x;
                precise float4 fxo_shader_fxo_precise_5202 = asfloat(r4.wwww) * asfloat(r0.xxxx);
                r3.z = asuint((fxo_shader_fxo_precise_5202)).z;
                r0.x = asuint((asfloat((asint(float4(asfloat((g_enableVisTunnel) ? 0xffffffffu : 0u), overTerrainHeight, 0.0f, 0.0f).xxxx) != asint((0.0f).xxxx)) ? 0xffffffffu : 0u))).x;
                r0.y = asuint((asfloat((asint(float4(g_visTunnelObjectsParams.opacityPower, g_visTunnelObjectsParams.maxAspectRatio, g_visTunnelObjectsParams.minimumFade, asfloat(g_visTunnelObjectsParams.enabled)).wwww) != asint((0.0f).xxxx)) ? 0xffffffffu : 0u))).y;
                r0.x = (r0.yyyy & r0.xxxx).x;
                if (asuint((asfloat(r0.xxxx)).x) != 0u) {
                    precise float4 fxo_shader_fxo_precise_5831 = v5.xyzx + (-float4(g_lodCameraPos.x, g_lodCameraPos.y, g_lodCameraPos.z, g_lodCameraPos.w).xyzx);
                    r0.xyz = asuint((fxo_shader_fxo_precise_5831)).xyz;
                    r0.x = asuint((dot(asfloat(r0.xyzx).xyz, asfloat(r0.xyzx).xyz).xxxx)).x;
                    r0.x = asuint((sqrt(asfloat(r0.xxxx)))).x;
                    precise float4 fxo_shader_fxo_precise_6154 = asfloat(r0.xxxx) * float4(g_lodCameraPos.x, g_lodCameraPos.y, g_lodCameraPos.z, g_lodCameraPos.w).wwww;
                    r0.x = asuint((fxo_shader_fxo_precise_6154)).x;
                    precise float4 fxo_shader_fxo_precise_6347 = saturate(asfloat(r0.xxxx) / float4(g_visTunnelObjectsParams.workingDistance, g_visTunnelObjectsParams.screenSpaceFactor, g_visTunnelObjectsParams.nearConeRadius, g_visTunnelObjectsParams.farConeRadius).xxxx);
                    r0.x = asuint((fxo_shader_fxo_precise_6347)).x;
                    precise float4 fxo_shader_fxo_precise_6645 = float4(g_screen.x, g_screen.y, g_screen.z, g_screen.w).wwww * float4(g_screen.x, g_screen.y, g_screen.z, g_screen.w).xxxx;
                    r0.y = asuint((fxo_shader_fxo_precise_6645)).y;
                    precise float4 fxo_shader_fxo_precise_6857 = v0.xxxy * float4(g_screen.x, g_screen.y, g_screen.z, g_screen.w).zzzw;
                    r0.zw = asuint((fxo_shader_fxo_precise_6857)).zw;
                    precise float4 fxo_shader_fxo_precise_7019 = asfloat(r0.zzzw) / float4(g_DRRParams.x, g_DRRParams.y, g_DRRParams.z, g_DRRParams.w).xxxy;
                    r0.zw = asuint((fxo_shader_fxo_precise_7019)).zw;
                    precise float4 fxo_shader_fxo_precise_7202 = asfloat(r0.zzzw) + float4(0.0f, 0.0f, -0.5f, -0.5f);
                    r0.zw = asuint((fxo_shader_fxo_precise_7202)).zw;
                    precise float4 fxo_shader_fxo_precise_7344 = (-asfloat(r0.xxxx)) + (1.0f).xxxx;
                    r1.x = asuint((fxo_shader_fxo_precise_7344)).x;
                    r1.x = asuint((log2(asfloat(r1.xxxx)))).x;
                    precise float4 fxo_shader_fxo_precise_7519 = asfloat(r1.xxxx) * float4(g_visTunnelObjectsParams.opacityPower, g_visTunnelObjectsParams.maxAspectRatio, g_visTunnelObjectsParams.minimumFade, asfloat(g_visTunnelObjectsParams.enabled)).xxxx;
                    r1.x = asuint((fxo_shader_fxo_precise_7519)).x;
                    r1.x = asuint((exp2(asfloat(r1.xxxx)))).x;
                    precise float4 fxo_shader_fxo_precise_7852 = mad(asfloat(r1.xxxx), float4(g_visTunnelObjectsParams.workingDistance, g_visTunnelObjectsParams.screenSpaceFactor, g_visTunnelObjectsParams.nearConeRadius, g_visTunnelObjectsParams.farConeRadius).zzzz, float4(g_visTunnelObjectsParams.workingDistance, g_visTunnelObjectsParams.screenSpaceFactor, g_visTunnelObjectsParams.nearConeRadius, g_visTunnelObjectsParams.farConeRadius).wwww);
                    r1.x = asuint((fxo_shader_fxo_precise_7852)).x;
                    precise float4 fxo_shader_fxo_precise_8324 = asfloat(r0.zzwz) / asfloat(r1.xxxx);
                    r1.yz = asuint((fxo_shader_fxo_precise_8324)).yz;
                    r0.y = asuint((min(asfloat(r0.yyyy), float4(g_visTunnelObjectsParams.opacityPower, g_visTunnelObjectsParams.maxAspectRatio, g_visTunnelObjectsParams.minimumFade, asfloat(g_visTunnelObjectsParams.enabled)).yyyy))).y;
                    precise float4 fxo_shader_fxo_precise_8676 = asfloat(r0.yyyy) * asfloat(r1.yyyy);
                    r1.x = asuint((fxo_shader_fxo_precise_8676)).x;
                    precise float4 fxo_shader_fxo_precise_8802 = asfloat(r1.xxzx) + float4(0.0f, 0.5f, 0.5f, 0.0f);
                    r0.yz = asuint((fxo_shader_fxo_precise_8802)).yz;
                    r1.xyzw = asuint((tex2D(g_visTunnelObjectsSampler, asfloat(r0.yzyy).xy).xyzw)).xyzw;
                    r0.y = asuint((log2(asfloat(r1.wwww)))).y;
                    precise float4 fxo_shader_fxo_precise_9088 = asfloat(r0.yyyy) * float4(g_visTunnelObjectsParams.workingDistance, g_visTunnelObjectsParams.screenSpaceFactor, g_visTunnelObjectsParams.nearConeRadius, g_visTunnelObjectsParams.farConeRadius).yyyy;
                    r0.y = asuint((fxo_shader_fxo_precise_9088)).y;
                    r0.y = asuint((exp2(asfloat(r0.yyyy)))).y;
                    r0.y = asuint((min(asfloat(r0.yyyy), (1.0f).xxxx))).y;
                    r0.z = asuint((max(float4(g_visTunnelObjectsParams.opacityPower, g_visTunnelObjectsParams.maxAspectRatio, g_visTunnelObjectsParams.minimumFade, asfloat(g_visTunnelObjectsParams.enabled)).zzzz, (0.1f).xxxx))).z;
                    r0.y = asuint((max(asfloat(r0.zzzz), asfloat(r0.yyyy)))).y;
                    r0.x = asuint((max(asfloat(r0.xxxx), asfloat(r0.yyyy)))).x;
                    precise float4 fxo_shader_fxo_precise_9845 = float4(g_time.x, g_time.y, g_time.z, g_time.w).zzzz * float4(g_TAAParams2.x, g_TAAParams2.y, g_TAAParams2.z, g_TAAParams2.w).yyyy;
                    r0.y = asuint((fxo_shader_fxo_precise_9845)).y;
                    r0.z = asuint((asfloat(uint4(asfloat(r0.yyyy))))).z;
                    r0.z = (r0.zzzz & (3u).xxxx).z;
                    r0.w = asuint((dot(fxo_icb_8[asuint((asfloat(r0.zzzz)).x)].xyxx.xy, v0.xyxx.xy).xxxx)).w;
                    r0.z = asuint((dot(fxo_icb_8[asuint((asfloat(r0.zzzz)).x)].zxzz.xy, v0.xyxx.xy).xxxx)).z;
                    precise float4 fxo_shader_fxo_precise_10362 = asfloat(r0.zzzz) * (0.5698403f).xxxx;
                    r0.z = asuint((fxo_shader_fxo_precise_10362)).z;
                    precise float4 fxo_shader_fxo_precise_10485 = mad(asfloat(r0.wwww), (0.7548777f).xxxx, asfloat(r0.zzzz));
                    r0.z = asuint((fxo_shader_fxo_precise_10485)).z;
                    precise float4 fxo_shader_fxo_precise_10630 = mad(asfloat(r0.yyyy), (0.41421357f).xxxx, asfloat(r0.zzzz));
                    r0.y = asuint((fxo_shader_fxo_precise_10630)).y;
                    r0.y = asuint((frac(asfloat(r0.yyyy)))).y;
                    precise float4 fxo_shader_fxo_precise_10826 = (-asfloat(r0.yyyy)) + asfloat(r0.xxxx);
                    r0.x = asuint((fxo_shader_fxo_precise_10826)).x;
                    r0.x = asuint((log2(asfloat(r0.xxxx)))).x;
                    precise float4 fxo_shader_fxo_precise_11008 = asfloat(r0.xxxx) * float4(g_visibilityTunnelCompensation, selfIllumLight.x, selfIllumLight.y, selfIllumLight.z).xxxx;
                    r0.x = asuint((fxo_shader_fxo_precise_11008)).x;
                    r0.x = asuint((exp2(asfloat(r0.xxxx)))).x;
                    r0.x = asuint((asfloat((asfloat(r0.xxxx) >= (1e-04f).xxxx) ? 0xffffffffu : 0u))).x;
                    r0.x = (r0.xxxx & (1065353216u).xxxx).x;
                    precise float4 fxo_shader_fxo_precise_11407 = asfloat(r0.xxxx) * asfloat(r3.zzzz);
                    r3.z = asuint((fxo_shader_fxo_precise_11407)).z;
                }
                r0.xyzw = asuint((gradientMap.Sample(SS_FILTER_LINEAR_ADDRESS_CLAMP_shared, asfloat(r3.zwzz).xy).xyzw)).xyzw;
                precise float4 fxo_shader_fxo_precise_11655 = asfloat(r0.xyzx) * v3.xyzx;
                r0.xyz = asuint((fxo_shader_fxo_precise_11655)).xyz;
                precise float4 fxo_shader_fxo_precise_11770 = asfloat(r4.xyzx) * asfloat(r0.xyzx);
                r0.xyz = asuint((fxo_shader_fxo_precise_11770)).xyz;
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
                uint4 r3 = 0u;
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
                r1.xyzw = asuint((phaseMap.Sample(SS_FILTER_AUTO_ADDRESS_AUTO_shared, v1.zwzz.xy).xyzw)).xyzw;
                precise float4 fxo_shader_fxo_precise_711 = asfloat(r1.yyyy) + (-0.5f).xxxx;
                r0.y = asuint((fxo_shader_fxo_precise_711)).y;
                precise float4 fxo_shader_fxo_precise_821 = asfloat(r0.yyyy) + asfloat(r0.yyyy);
                r0.y = asuint((fxo_shader_fxo_precise_821)).y;
                precise float4 fxo_shader_fxo_precise_937 = mad(float4(g_time.x, g_time.y, g_time.z, g_time.w).xxxx, float4(distortionFrequency, 0.0f, 0.0f, 0.0f).xxxx, asfloat(r0.yyyy));
                r0.y = asuint((fxo_shader_fxo_precise_937)).y;
                r0.z = asuint((floor(asfloat(r0.yyyy)))).z;
                precise float4 fxo_shader_fxo_precise_1192 = mad((-float4(distortionFrames.x, distortionFrames.y, distortionFrames.z, distortionFrames.w).xxxy), asfloat(r0.zzzz), v2.xxxy);
                r0.zw = asuint((fxo_shader_fxo_precise_1192)).zw;
                precise float4 fxo_shader_fxo_precise_1403 = asfloat(r0.zzzw) + float4(distortionFrames.x, distortionFrames.y, distortionFrames.z, distortionFrames.w).zzzw;
                r0.zw = asuint((fxo_shader_fxo_precise_1403)).zw;
                precise float4 fxo_shader_fxo_precise_1598 = asfloat(r0.yyyy) + (-0.5f).xxxx;
                r1.x = asuint((fxo_shader_fxo_precise_1598)).x;
                r1.x = asuint((floor(asfloat(r1.xxxx)))).x;
                precise float4 fxo_shader_fxo_precise_1758 = mad((-float4(distortionFrames.x, distortionFrames.y, distortionFrames.z, distortionFrames.w).xyxx), asfloat(r1.xxxx), v2.xyxx);
                r1.xy = asuint((fxo_shader_fxo_precise_1758)).xy;
                r2.xyzw = asuint((distortionMap.Sample(SS_FILTER_AUTO_ADDRESS_AUTO_shared, asfloat(r0.zwzz).xy).xyzw)).xyzw;
                precise float4 fxo_shader_fxo_precise_2082 = asfloat(r2.xxxy) + float4(0.0f, 0.0f, -0.5f, -0.5f);
                r0.zw = asuint((fxo_shader_fxo_precise_2082)).zw;
                precise float4 fxo_shader_fxo_precise_2212 = asfloat(r0.zzzw) + asfloat(r0.zzzw);
                r0.zw = asuint((fxo_shader_fxo_precise_2212)).zw;
                r1.xyzw = asuint((distortionMap.Sample(SS_FILTER_AUTO_ADDRESS_AUTO_shared, asfloat(r1.xyxx).xy).xyzw)).xyzw;
                precise float4 fxo_shader_fxo_precise_2445 = asfloat(r1.xyxx) + float4(-0.5f, -0.5f, 0.0f, 0.0f);
                r1.xy = asuint((fxo_shader_fxo_precise_2445)).xy;
                precise float4 fxo_shader_fxo_precise_2575 = asfloat(r1.xyxx) + asfloat(r1.xyxx);
                r1.xy = asuint((fxo_shader_fxo_precise_2575)).xy;
                precise float4 fxo_shader_fxo_precise_2695 = mad(asfloat(r0.yyyy), (6.283185f).xxxx, (-1.5707963f).xxxx);
                r0.y = asuint((fxo_shader_fxo_precise_2695)).y;
                r0.y = asuint((sin(asfloat(r0.yyyy)))).y;
                precise float4 fxo_shader_fxo_precise_2871 = asfloat(r0.yyyy) + (1.0f).xxxx;
                r0.y = asuint((fxo_shader_fxo_precise_2871)).y;
                precise float4 fxo_shader_fxo_precise_2984 = asfloat(r0.yyyy) * (0.5f).xxxx;
                r1.z = asuint((fxo_shader_fxo_precise_2984)).z;
                precise float4 fxo_shader_fxo_precise_3097 = mad((-asfloat(r0.yyyy)), (0.5f).xxxx, (1.0f).xxxx);
                r0.y = asuint((fxo_shader_fxo_precise_3097)).y;
                precise float4 fxo_shader_fxo_precise_3230 = asfloat(r0.yyyy) * asfloat(r1.xyxx);
                r1.xy = asuint((fxo_shader_fxo_precise_3230)).xy;
                precise float4 fxo_shader_fxo_precise_3350 = mad(asfloat(r0.zzwz), asfloat(r1.zzzz), asfloat(r1.xxyx));
                r0.yz = asuint((fxo_shader_fxo_precise_3350)).yz;
                precise float4 fxo_shader_fxo_precise_3492 = mad(asfloat(r0.yzyy), float4(distortion_UV_Speed_Amount.x, distortion_UV_Speed_Amount.y, distortion_UV_Speed_Amount.z, distortion_UV_Speed_Amount.w).zwzz, v1.xyxx);
                r1.xy = asuint((fxo_shader_fxo_precise_3492)).xy;
                r1.xyzw = asuint((diffuseMap.Sample(SS_FILTER_AUTO_ADDRESS_AUTO_shared, asfloat(r1.xyxx).xy).xyzw)).xyzw;
                r1.xyz = asuint((log2(asfloat(r1.xyzx)))).xyz;
                precise float4 fxo_shader_fxo_precise_3901 = asfloat(r1.xyzx) * float4(g_gammaCorrection.x, g_gammaCorrection.y, g_gammaCorrection.z, g_gammaCorrection.w).xxxx;
                r1.xyz = asuint((fxo_shader_fxo_precise_3901)).xyz;
                r1.xyz = asuint((exp2(asfloat(r1.xyzx)))).xyz;
                precise float4 fxo_shader_fxo_precise_4153 = asfloat(r0.yyzy) * float4(opacity_UV_Distortion_Amount.x, opacity_UV_Distortion_Amount.y, opacity_UV_Distortion_Amount.z, opacity_UV_Distortion_Amount.w).xxyx;
                r0.yz = asuint((fxo_shader_fxo_precise_4153)).yz;
                precise float4 fxo_shader_fxo_precise_4396 = mad(asfloat(r0.yyzy), float4(opacity_UV_Speed_Scale.x, opacity_UV_Speed_Scale.y, opacity_UV_Speed_Scale.z, opacity_UV_Speed_Scale.w).zzwz, v2.zzwz);
                r0.yz = asuint((fxo_shader_fxo_precise_4396)).yz;
                r2.xyzw = asuint((opacityMap.Sample(SS_FILTER_AUTO_ADDRESS_AUTO_shared, asfloat(r0.yzyy).xy).xyzw)).xyzw;
                r3.x = asuint((v6.xxxx)).x;
                r3.y = asuint(((0.5f).xxxx)).y;
                r3.xyzw = asuint((tex2D(rampFreshnelMapSampler, asfloat(r3.xyxx).xy).xyzw)).xyzw;
                precise float4 fxo_shader_fxo_precise_4892 = saturate(asfloat(r0.xxxx) + float4(alphaFadeAmountSoft.x, alphaFadeAmountSoft.y, alphaFadeAmountSoft.z, alphaFadeAmountSoft.w).xxxx);
                r0.x = asuint((fxo_shader_fxo_precise_4892)).x;
                precise float4 fxo_shader_fxo_precise_5107 = asfloat(r0.xxxx) * v3.wwww;
                r0.x = asuint((fxo_shader_fxo_precise_5107)).x;
                precise float4 fxo_shader_fxo_precise_5216 = asfloat(r2.yyyy) * asfloat(r0.xxxx);
                r0.x = asuint((fxo_shader_fxo_precise_5216)).x;
                precise float4 fxo_shader_fxo_precise_5334 = asfloat(r1.wwww) * asfloat(r0.xxxx);
                r0.x = asuint((fxo_shader_fxo_precise_5334)).x;
                precise float4 fxo_shader_fxo_precise_5452 = asfloat(r3.wwww) * asfloat(r0.xxxx);
                r0.x = asuint((fxo_shader_fxo_precise_5452)).x;
                r0.y = asuint((asfloat((asint(float4(asfloat((g_enableVisTunnel) ? 0xffffffffu : 0u), overTerrainHeight, 0.0f, 0.0f).xxxx) != asint((0.0f).xxxx)) ? 0xffffffffu : 0u))).y;
                r0.z = asuint((asfloat((asint(float4(g_visTunnelObjectsParams.opacityPower, g_visTunnelObjectsParams.maxAspectRatio, g_visTunnelObjectsParams.minimumFade, asfloat(g_visTunnelObjectsParams.enabled)).wwww) != asint((0.0f).xxxx)) ? 0xffffffffu : 0u))).z;
                r0.y = (r0.zzzz & r0.yyyy).y;
                if (asuint((asfloat(r0.yyyy)).x) != 0u) {
                    precise float4 fxo_shader_fxo_precise_6081 = v5.xxyz + (-float4(g_lodCameraPos.x, g_lodCameraPos.y, g_lodCameraPos.z, g_lodCameraPos.w).xxyz);
                    r0.yzw = asuint((fxo_shader_fxo_precise_6081)).yzw;
                    r0.y = asuint((dot(asfloat(r0.yzwy).xyz, asfloat(r0.yzwy).xyz).xxxx)).y;
                    r0.y = asuint((sqrt(asfloat(r0.yyyy)))).y;
                    precise float4 fxo_shader_fxo_precise_6404 = asfloat(r0.yyyy) * float4(g_lodCameraPos.x, g_lodCameraPos.y, g_lodCameraPos.z, g_lodCameraPos.w).wwww;
                    r0.y = asuint((fxo_shader_fxo_precise_6404)).y;
                    precise float4 fxo_shader_fxo_precise_6597 = saturate(asfloat(r0.yyyy) / float4(g_visTunnelObjectsParams.workingDistance, g_visTunnelObjectsParams.screenSpaceFactor, g_visTunnelObjectsParams.nearConeRadius, g_visTunnelObjectsParams.farConeRadius).xxxx);
                    r0.y = asuint((fxo_shader_fxo_precise_6597)).y;
                    precise float4 fxo_shader_fxo_precise_6895 = float4(g_screen.x, g_screen.y, g_screen.z, g_screen.w).wwww * float4(g_screen.x, g_screen.y, g_screen.z, g_screen.w).xxxx;
                    r0.z = asuint((fxo_shader_fxo_precise_6895)).z;
                    precise float4 fxo_shader_fxo_precise_7107 = v0.xyxx * float4(g_screen.x, g_screen.y, g_screen.z, g_screen.w).zwzz;
                    r2.xy = asuint((fxo_shader_fxo_precise_7107)).xy;
                    precise float4 fxo_shader_fxo_precise_7269 = asfloat(r2.xyxx) / float4(g_DRRParams.x, g_DRRParams.y, g_DRRParams.z, g_DRRParams.w).xyxx;
                    r2.xy = asuint((fxo_shader_fxo_precise_7269)).xy;
                    precise float4 fxo_shader_fxo_precise_7452 = asfloat(r2.xyxx) + float4(-0.5f, -0.5f, 0.0f, 0.0f);
                    r2.xy = asuint((fxo_shader_fxo_precise_7452)).xy;
                    precise float4 fxo_shader_fxo_precise_7594 = (-asfloat(r0.yyyy)) + (1.0f).xxxx;
                    r0.w = asuint((fxo_shader_fxo_precise_7594)).w;
                    r0.w = asuint((log2(asfloat(r0.wwww)))).w;
                    precise float4 fxo_shader_fxo_precise_7769 = asfloat(r0.wwww) * float4(g_visTunnelObjectsParams.opacityPower, g_visTunnelObjectsParams.maxAspectRatio, g_visTunnelObjectsParams.minimumFade, asfloat(g_visTunnelObjectsParams.enabled)).xxxx;
                    r0.w = asuint((fxo_shader_fxo_precise_7769)).w;
                    r0.w = asuint((exp2(asfloat(r0.wwww)))).w;
                    precise float4 fxo_shader_fxo_precise_8102 = mad(asfloat(r0.wwww), float4(g_visTunnelObjectsParams.workingDistance, g_visTunnelObjectsParams.screenSpaceFactor, g_visTunnelObjectsParams.nearConeRadius, g_visTunnelObjectsParams.farConeRadius).zzzz, float4(g_visTunnelObjectsParams.workingDistance, g_visTunnelObjectsParams.screenSpaceFactor, g_visTunnelObjectsParams.nearConeRadius, g_visTunnelObjectsParams.farConeRadius).wwww);
                    r0.w = asuint((fxo_shader_fxo_precise_8102)).w;
                    precise float4 fxo_shader_fxo_precise_8574 = asfloat(r2.xxyx) / asfloat(r0.wwww);
                    r2.yz = asuint((fxo_shader_fxo_precise_8574)).yz;
                    r0.z = asuint((min(asfloat(r0.zzzz), float4(g_visTunnelObjectsParams.opacityPower, g_visTunnelObjectsParams.maxAspectRatio, g_visTunnelObjectsParams.minimumFade, asfloat(g_visTunnelObjectsParams.enabled)).yyyy))).z;
                    precise float4 fxo_shader_fxo_precise_8926 = asfloat(r0.zzzz) * asfloat(r2.yyyy);
                    r2.x = asuint((fxo_shader_fxo_precise_8926)).x;
                    precise float4 fxo_shader_fxo_precise_9052 = asfloat(r2.xxxz) + float4(0.0f, 0.0f, 0.5f, 0.5f);
                    r0.zw = asuint((fxo_shader_fxo_precise_9052)).zw;
                    r2.xyzw = asuint((tex2D(g_visTunnelObjectsSampler, asfloat(r0.zwzz).xy).xyzw)).xyzw;
                    r0.z = asuint((log2(asfloat(r2.wwww)))).z;
                    precise float4 fxo_shader_fxo_precise_9338 = asfloat(r0.zzzz) * float4(g_visTunnelObjectsParams.workingDistance, g_visTunnelObjectsParams.screenSpaceFactor, g_visTunnelObjectsParams.nearConeRadius, g_visTunnelObjectsParams.farConeRadius).yyyy;
                    r0.z = asuint((fxo_shader_fxo_precise_9338)).z;
                    r0.z = asuint((exp2(asfloat(r0.zzzz)))).z;
                    r0.z = asuint((min(asfloat(r0.zzzz), (1.0f).xxxx))).z;
                    r0.w = asuint((max(float4(g_visTunnelObjectsParams.opacityPower, g_visTunnelObjectsParams.maxAspectRatio, g_visTunnelObjectsParams.minimumFade, asfloat(g_visTunnelObjectsParams.enabled)).zzzz, (0.1f).xxxx))).w;
                    r0.z = asuint((max(asfloat(r0.wwww), asfloat(r0.zzzz)))).z;
                    r0.y = asuint((max(asfloat(r0.yyyy), asfloat(r0.zzzz)))).y;
                    precise float4 fxo_shader_fxo_precise_10095 = float4(g_time.x, g_time.y, g_time.z, g_time.w).zzzz * float4(g_TAAParams2.x, g_TAAParams2.y, g_TAAParams2.z, g_TAAParams2.w).yyyy;
                    r0.z = asuint((fxo_shader_fxo_precise_10095)).z;
                    r0.w = asuint((asfloat(uint4(asfloat(r0.zzzz))))).w;
                    r0.w = (r0.wwww & (3u).xxxx).w;
                    r1.w = asuint((dot(fxo_icb_10[asuint((asfloat(r0.wwww)).x)].xyxx.xy, v0.xyxx.xy).xxxx)).w;
                    r0.w = asuint((dot(fxo_icb_10[asuint((asfloat(r0.wwww)).x)].zxzz.xy, v0.xyxx.xy).xxxx)).w;
                    precise float4 fxo_shader_fxo_precise_10616 = asfloat(r0.wwww) * (0.5698403f).xxxx;
                    r0.w = asuint((fxo_shader_fxo_precise_10616)).w;
                    precise float4 fxo_shader_fxo_precise_10739 = mad(asfloat(r1.wwww), (0.7548777f).xxxx, asfloat(r0.wwww));
                    r0.w = asuint((fxo_shader_fxo_precise_10739)).w;
                    precise float4 fxo_shader_fxo_precise_10884 = mad(asfloat(r0.zzzz), (0.41421357f).xxxx, asfloat(r0.wwww));
                    r0.z = asuint((fxo_shader_fxo_precise_10884)).z;
                    r0.z = asuint((frac(asfloat(r0.zzzz)))).z;
                    precise float4 fxo_shader_fxo_precise_11080 = (-asfloat(r0.zzzz)) + asfloat(r0.yyyy);
                    r0.y = asuint((fxo_shader_fxo_precise_11080)).y;
                    r0.y = asuint((log2(asfloat(r0.yyyy)))).y;
                    precise float4 fxo_shader_fxo_precise_11262 = asfloat(r0.yyyy) * float4(g_visibilityTunnelCompensation, selfIllumLight.x, selfIllumLight.y, selfIllumLight.z).xxxx;
                    r0.y = asuint((fxo_shader_fxo_precise_11262)).y;
                    r0.y = asuint((exp2(asfloat(r0.yyyy)))).y;
                    r0.y = asuint((asfloat((asfloat(r0.yyyy) >= (1e-04f).xxxx) ? 0xffffffffu : 0u))).y;
                    r0.y = (r0.yyyy & (1065353216u).xxxx).y;
                    precise float4 fxo_shader_fxo_precise_11661 = asfloat(r0.yyyy) * asfloat(r0.xxxx);
                    o0.w = (fxo_shader_fxo_precise_11661).w;
                }
                else {
                    o0.w = (asfloat(r0.xxxx)).w;
                }
                precise float4 fxo_shader_fxo_precise_11841 = asfloat(r1.xyzx) * v3.xyzx;
                r0.xyz = asuint((fxo_shader_fxo_precise_11841)).xyz;
                precise float4 fxo_shader_fxo_precise_11956 = asfloat(r3.xyzx) * asfloat(r0.xyzx);
                r0.xyz = asuint((fxo_shader_fxo_precise_11956)).xyz;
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
                uint4 r3 = 0u;
                static const float4 fxo_icb_12[4] =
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
                r1.xyzw = asuint((phaseMap.Sample(SS_FILTER_AUTO_ADDRESS_AUTO_shared, v1.zwzz.xy).xyzw)).xyzw;
                precise float4 fxo_shader_fxo_precise_711 = asfloat(r1.yyyy) + (-0.5f).xxxx;
                r0.y = asuint((fxo_shader_fxo_precise_711)).y;
                precise float4 fxo_shader_fxo_precise_821 = asfloat(r0.yyyy) + asfloat(r0.yyyy);
                r0.y = asuint((fxo_shader_fxo_precise_821)).y;
                precise float4 fxo_shader_fxo_precise_937 = mad(float4(g_time.x, g_time.y, g_time.z, g_time.w).xxxx, float4(distortionFrequency, 0.0f, 0.0f, 0.0f).xxxx, asfloat(r0.yyyy));
                r0.y = asuint((fxo_shader_fxo_precise_937)).y;
                r0.z = asuint((floor(asfloat(r0.yyyy)))).z;
                precise float4 fxo_shader_fxo_precise_1192 = mad((-float4(distortionFrames.x, distortionFrames.y, distortionFrames.z, distortionFrames.w).xxxy), asfloat(r0.zzzz), v2.xxxy);
                r0.zw = asuint((fxo_shader_fxo_precise_1192)).zw;
                precise float4 fxo_shader_fxo_precise_1403 = asfloat(r0.zzzw) + float4(distortionFrames.x, distortionFrames.y, distortionFrames.z, distortionFrames.w).zzzw;
                r0.zw = asuint((fxo_shader_fxo_precise_1403)).zw;
                precise float4 fxo_shader_fxo_precise_1598 = asfloat(r0.yyyy) + (-0.5f).xxxx;
                r1.x = asuint((fxo_shader_fxo_precise_1598)).x;
                r1.x = asuint((floor(asfloat(r1.xxxx)))).x;
                precise float4 fxo_shader_fxo_precise_1758 = mad((-float4(distortionFrames.x, distortionFrames.y, distortionFrames.z, distortionFrames.w).xyxx), asfloat(r1.xxxx), v2.xyxx);
                r1.xy = asuint((fxo_shader_fxo_precise_1758)).xy;
                r2.xyzw = asuint((distortionMap.Sample(SS_FILTER_AUTO_ADDRESS_AUTO_shared, asfloat(r0.zwzz).xy).xyzw)).xyzw;
                precise float4 fxo_shader_fxo_precise_2082 = asfloat(r2.xxxy) + float4(0.0f, 0.0f, -0.5f, -0.5f);
                r0.zw = asuint((fxo_shader_fxo_precise_2082)).zw;
                precise float4 fxo_shader_fxo_precise_2212 = asfloat(r0.zzzw) + asfloat(r0.zzzw);
                r0.zw = asuint((fxo_shader_fxo_precise_2212)).zw;
                r1.xyzw = asuint((distortionMap.Sample(SS_FILTER_AUTO_ADDRESS_AUTO_shared, asfloat(r1.xyxx).xy).xyzw)).xyzw;
                precise float4 fxo_shader_fxo_precise_2445 = asfloat(r1.xyxx) + float4(-0.5f, -0.5f, 0.0f, 0.0f);
                r1.xy = asuint((fxo_shader_fxo_precise_2445)).xy;
                precise float4 fxo_shader_fxo_precise_2575 = asfloat(r1.xyxx) + asfloat(r1.xyxx);
                r1.xy = asuint((fxo_shader_fxo_precise_2575)).xy;
                precise float4 fxo_shader_fxo_precise_2695 = mad(asfloat(r0.yyyy), (6.283185f).xxxx, (-1.5707963f).xxxx);
                r0.y = asuint((fxo_shader_fxo_precise_2695)).y;
                r0.y = asuint((sin(asfloat(r0.yyyy)))).y;
                precise float4 fxo_shader_fxo_precise_2871 = asfloat(r0.yyyy) + (1.0f).xxxx;
                r0.y = asuint((fxo_shader_fxo_precise_2871)).y;
                precise float4 fxo_shader_fxo_precise_2984 = asfloat(r0.yyyy) * (0.5f).xxxx;
                r1.z = asuint((fxo_shader_fxo_precise_2984)).z;
                precise float4 fxo_shader_fxo_precise_3097 = mad((-asfloat(r0.yyyy)), (0.5f).xxxx, (1.0f).xxxx);
                r0.y = asuint((fxo_shader_fxo_precise_3097)).y;
                precise float4 fxo_shader_fxo_precise_3230 = asfloat(r0.yyyy) * asfloat(r1.xyxx);
                r1.xy = asuint((fxo_shader_fxo_precise_3230)).xy;
                precise float4 fxo_shader_fxo_precise_3350 = mad(asfloat(r0.zzwz), asfloat(r1.zzzz), asfloat(r1.xxyx));
                r0.yz = asuint((fxo_shader_fxo_precise_3350)).yz;
                precise float4 fxo_shader_fxo_precise_3492 = mad(asfloat(r0.yyzy), float4(distortion_UV_Speed_Amount.x, distortion_UV_Speed_Amount.y, distortion_UV_Speed_Amount.z, distortion_UV_Speed_Amount.w).zzwz, v1.xxyx);
                r0.yz = asuint((fxo_shader_fxo_precise_3492)).yz;
                r1.xyzw = asuint((diffuseMap.Sample(SS_FILTER_AUTO_ADDRESS_AUTO_shared, asfloat(r0.yzyy).xy).xyzw)).xyzw;
                r2.x = asuint((v6.xxxx)).x;
                r2.yw = asuint((float4(0.0f, 0.5f, 0.0f, 0.5f))).yw;
                r3.xyzw = asuint((rampFreshnelMap.Sample(SS_FILTER_LINEAR_ADDRESS_CLAMP_shared, asfloat(r2.xyxx).xy).xyzw)).xyzw;
                precise float4 fxo_shader_fxo_precise_4057 = saturate(asfloat(r0.xxxx) + float4(alphaFadeAmountSoft.x, alphaFadeAmountSoft.y, alphaFadeAmountSoft.z, alphaFadeAmountSoft.w).xxxx);
                r0.x = asuint((fxo_shader_fxo_precise_4057)).x;
                precise float4 fxo_shader_fxo_precise_4272 = asfloat(r0.xxxx) * v3.wwww;
                r0.x = asuint((fxo_shader_fxo_precise_4272)).x;
                precise float4 fxo_shader_fxo_precise_4381 = asfloat(r1.wwww) * asfloat(r0.xxxx);
                r0.x = asuint((fxo_shader_fxo_precise_4381)).x;
                precise float4 fxo_shader_fxo_precise_4499 = asfloat(r3.wwww) * asfloat(r0.xxxx);
                r2.z = asuint((fxo_shader_fxo_precise_4499)).z;
                r0.x = asuint((asfloat((asint(float4(asfloat((g_enableVisTunnel) ? 0xffffffffu : 0u), overTerrainHeight, 0.0f, 0.0f).xxxx) != asint((0.0f).xxxx)) ? 0xffffffffu : 0u))).x;
                r0.y = asuint((asfloat((asint(float4(g_visTunnelObjectsParams.opacityPower, g_visTunnelObjectsParams.maxAspectRatio, g_visTunnelObjectsParams.minimumFade, asfloat(g_visTunnelObjectsParams.enabled)).wwww) != asint((0.0f).xxxx)) ? 0xffffffffu : 0u))).y;
                r0.x = (r0.yyyy & r0.xxxx).x;
                if (asuint((asfloat(r0.xxxx)).x) != 0u) {
                    precise float4 fxo_shader_fxo_precise_5128 = v5.xyzx + (-float4(g_lodCameraPos.x, g_lodCameraPos.y, g_lodCameraPos.z, g_lodCameraPos.w).xyzx);
                    r0.xyz = asuint((fxo_shader_fxo_precise_5128)).xyz;
                    r0.x = asuint((dot(asfloat(r0.xyzx).xyz, asfloat(r0.xyzx).xyz).xxxx)).x;
                    r0.x = asuint((sqrt(asfloat(r0.xxxx)))).x;
                    precise float4 fxo_shader_fxo_precise_5451 = asfloat(r0.xxxx) * float4(g_lodCameraPos.x, g_lodCameraPos.y, g_lodCameraPos.z, g_lodCameraPos.w).wwww;
                    r0.x = asuint((fxo_shader_fxo_precise_5451)).x;
                    precise float4 fxo_shader_fxo_precise_5644 = saturate(asfloat(r0.xxxx) / float4(g_visTunnelObjectsParams.workingDistance, g_visTunnelObjectsParams.screenSpaceFactor, g_visTunnelObjectsParams.nearConeRadius, g_visTunnelObjectsParams.farConeRadius).xxxx);
                    r0.x = asuint((fxo_shader_fxo_precise_5644)).x;
                    precise float4 fxo_shader_fxo_precise_5942 = float4(g_screen.x, g_screen.y, g_screen.z, g_screen.w).wwww * float4(g_screen.x, g_screen.y, g_screen.z, g_screen.w).xxxx;
                    r0.y = asuint((fxo_shader_fxo_precise_5942)).y;
                    precise float4 fxo_shader_fxo_precise_6154 = v0.xxxy * float4(g_screen.x, g_screen.y, g_screen.z, g_screen.w).zzzw;
                    r0.zw = asuint((fxo_shader_fxo_precise_6154)).zw;
                    precise float4 fxo_shader_fxo_precise_6316 = asfloat(r0.zzzw) / float4(g_DRRParams.x, g_DRRParams.y, g_DRRParams.z, g_DRRParams.w).xxxy;
                    r0.zw = asuint((fxo_shader_fxo_precise_6316)).zw;
                    precise float4 fxo_shader_fxo_precise_6499 = asfloat(r0.zzzw) + float4(0.0f, 0.0f, -0.5f, -0.5f);
                    r0.zw = asuint((fxo_shader_fxo_precise_6499)).zw;
                    precise float4 fxo_shader_fxo_precise_6641 = (-asfloat(r0.xxxx)) + (1.0f).xxxx;
                    r1.x = asuint((fxo_shader_fxo_precise_6641)).x;
                    r1.x = asuint((log2(asfloat(r1.xxxx)))).x;
                    precise float4 fxo_shader_fxo_precise_6816 = asfloat(r1.xxxx) * float4(g_visTunnelObjectsParams.opacityPower, g_visTunnelObjectsParams.maxAspectRatio, g_visTunnelObjectsParams.minimumFade, asfloat(g_visTunnelObjectsParams.enabled)).xxxx;
                    r1.x = asuint((fxo_shader_fxo_precise_6816)).x;
                    r1.x = asuint((exp2(asfloat(r1.xxxx)))).x;
                    precise float4 fxo_shader_fxo_precise_7149 = mad(asfloat(r1.xxxx), float4(g_visTunnelObjectsParams.workingDistance, g_visTunnelObjectsParams.screenSpaceFactor, g_visTunnelObjectsParams.nearConeRadius, g_visTunnelObjectsParams.farConeRadius).zzzz, float4(g_visTunnelObjectsParams.workingDistance, g_visTunnelObjectsParams.screenSpaceFactor, g_visTunnelObjectsParams.nearConeRadius, g_visTunnelObjectsParams.farConeRadius).wwww);
                    r1.x = asuint((fxo_shader_fxo_precise_7149)).x;
                    precise float4 fxo_shader_fxo_precise_7621 = asfloat(r0.zzwz) / asfloat(r1.xxxx);
                    r1.yz = asuint((fxo_shader_fxo_precise_7621)).yz;
                    r0.y = asuint((min(asfloat(r0.yyyy), float4(g_visTunnelObjectsParams.opacityPower, g_visTunnelObjectsParams.maxAspectRatio, g_visTunnelObjectsParams.minimumFade, asfloat(g_visTunnelObjectsParams.enabled)).yyyy))).y;
                    precise float4 fxo_shader_fxo_precise_7973 = asfloat(r0.yyyy) * asfloat(r1.yyyy);
                    r1.x = asuint((fxo_shader_fxo_precise_7973)).x;
                    precise float4 fxo_shader_fxo_precise_8099 = asfloat(r1.xxzx) + float4(0.0f, 0.5f, 0.5f, 0.0f);
                    r0.yz = asuint((fxo_shader_fxo_precise_8099)).yz;
                    r1.xyzw = asuint((tex2D(g_visTunnelObjectsSampler, asfloat(r0.yzyy).xy).xyzw)).xyzw;
                    r0.y = asuint((log2(asfloat(r1.wwww)))).y;
                    precise float4 fxo_shader_fxo_precise_8385 = asfloat(r0.yyyy) * float4(g_visTunnelObjectsParams.workingDistance, g_visTunnelObjectsParams.screenSpaceFactor, g_visTunnelObjectsParams.nearConeRadius, g_visTunnelObjectsParams.farConeRadius).yyyy;
                    r0.y = asuint((fxo_shader_fxo_precise_8385)).y;
                    r0.y = asuint((exp2(asfloat(r0.yyyy)))).y;
                    r0.y = asuint((min(asfloat(r0.yyyy), (1.0f).xxxx))).y;
                    r0.z = asuint((max(float4(g_visTunnelObjectsParams.opacityPower, g_visTunnelObjectsParams.maxAspectRatio, g_visTunnelObjectsParams.minimumFade, asfloat(g_visTunnelObjectsParams.enabled)).zzzz, (0.1f).xxxx))).z;
                    r0.y = asuint((max(asfloat(r0.zzzz), asfloat(r0.yyyy)))).y;
                    r0.x = asuint((max(asfloat(r0.xxxx), asfloat(r0.yyyy)))).x;
                    precise float4 fxo_shader_fxo_precise_9142 = float4(g_time.x, g_time.y, g_time.z, g_time.w).zzzz * float4(g_TAAParams2.x, g_TAAParams2.y, g_TAAParams2.z, g_TAAParams2.w).yyyy;
                    r0.y = asuint((fxo_shader_fxo_precise_9142)).y;
                    r0.z = asuint((asfloat(uint4(asfloat(r0.yyyy))))).z;
                    r0.z = (r0.zzzz & (3u).xxxx).z;
                    r0.w = asuint((dot(fxo_icb_12[asuint((asfloat(r0.zzzz)).x)].xyxx.xy, v0.xyxx.xy).xxxx)).w;
                    r0.z = asuint((dot(fxo_icb_12[asuint((asfloat(r0.zzzz)).x)].zxzz.xy, v0.xyxx.xy).xxxx)).z;
                    precise float4 fxo_shader_fxo_precise_9661 = asfloat(r0.zzzz) * (0.5698403f).xxxx;
                    r0.z = asuint((fxo_shader_fxo_precise_9661)).z;
                    precise float4 fxo_shader_fxo_precise_9782 = mad(asfloat(r0.wwww), (0.7548777f).xxxx, asfloat(r0.zzzz));
                    r0.z = asuint((fxo_shader_fxo_precise_9782)).z;
                    precise float4 fxo_shader_fxo_precise_9925 = mad(asfloat(r0.yyyy), (0.41421357f).xxxx, asfloat(r0.zzzz));
                    r0.y = asuint((fxo_shader_fxo_precise_9925)).y;
                    r0.y = asuint((frac(asfloat(r0.yyyy)))).y;
                    precise float4 fxo_shader_fxo_precise_10119 = (-asfloat(r0.yyyy)) + asfloat(r0.xxxx);
                    r0.x = asuint((fxo_shader_fxo_precise_10119)).x;
                    r0.x = asuint((log2(asfloat(r0.xxxx)))).x;
                    precise float4 fxo_shader_fxo_precise_10301 = asfloat(r0.xxxx) * float4(g_visibilityTunnelCompensation, selfIllumLight.x, selfIllumLight.y, selfIllumLight.z).xxxx;
                    r0.x = asuint((fxo_shader_fxo_precise_10301)).x;
                    r0.x = asuint((exp2(asfloat(r0.xxxx)))).x;
                    r0.x = asuint((asfloat((asfloat(r0.xxxx) >= (1e-04f).xxxx) ? 0xffffffffu : 0u))).x;
                    r0.x = (r0.xxxx & (1065353216u).xxxx).x;
                    precise float4 fxo_shader_fxo_precise_10700 = asfloat(r0.xxxx) * asfloat(r2.zzzz);
                    r2.z = asuint((fxo_shader_fxo_precise_10700)).z;
                }
                r0.xyzw = asuint((gradientMap.Sample(SS_FILTER_LINEAR_ADDRESS_CLAMP_shared, asfloat(r2.zwzz).xy).xyzw)).xyzw;
                precise float4 fxo_shader_fxo_precise_10948 = asfloat(r0.xyzx) * v3.xyzx;
                r0.xyz = asuint((fxo_shader_fxo_precise_10948)).xyz;
                precise float4 fxo_shader_fxo_precise_11063 = asfloat(r3.xyzx) * asfloat(r0.xyzx);
                r0.xyz = asuint((fxo_shader_fxo_precise_11063)).xyz;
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
                uint4 r3 = 0u;
                static const float4 fxo_icb_14[4] =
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
                r1.xyzw = asuint((phaseMap.Sample(SS_FILTER_AUTO_ADDRESS_AUTO_shared, v1.zwzz.xy).xyzw)).xyzw;
                precise float4 fxo_shader_fxo_precise_711 = asfloat(r1.yyyy) + (-0.5f).xxxx;
                r0.y = asuint((fxo_shader_fxo_precise_711)).y;
                precise float4 fxo_shader_fxo_precise_821 = asfloat(r0.yyyy) + asfloat(r0.yyyy);
                r0.y = asuint((fxo_shader_fxo_precise_821)).y;
                precise float4 fxo_shader_fxo_precise_937 = mad(float4(g_time.x, g_time.y, g_time.z, g_time.w).xxxx, float4(distortionFrequency, 0.0f, 0.0f, 0.0f).xxxx, asfloat(r0.yyyy));
                r0.y = asuint((fxo_shader_fxo_precise_937)).y;
                r0.z = asuint((floor(asfloat(r0.yyyy)))).z;
                precise float4 fxo_shader_fxo_precise_1192 = mad((-float4(distortionFrames.x, distortionFrames.y, distortionFrames.z, distortionFrames.w).xxxy), asfloat(r0.zzzz), v2.xxxy);
                r0.zw = asuint((fxo_shader_fxo_precise_1192)).zw;
                precise float4 fxo_shader_fxo_precise_1403 = asfloat(r0.zzzw) + float4(distortionFrames.x, distortionFrames.y, distortionFrames.z, distortionFrames.w).zzzw;
                r0.zw = asuint((fxo_shader_fxo_precise_1403)).zw;
                precise float4 fxo_shader_fxo_precise_1598 = asfloat(r0.yyyy) + (-0.5f).xxxx;
                r1.x = asuint((fxo_shader_fxo_precise_1598)).x;
                r1.x = asuint((floor(asfloat(r1.xxxx)))).x;
                precise float4 fxo_shader_fxo_precise_1758 = mad((-float4(distortionFrames.x, distortionFrames.y, distortionFrames.z, distortionFrames.w).xyxx), asfloat(r1.xxxx), v2.xyxx);
                r1.xy = asuint((fxo_shader_fxo_precise_1758)).xy;
                r2.xyzw = asuint((distortionMap.Sample(SS_FILTER_AUTO_ADDRESS_AUTO_shared, asfloat(r0.zwzz).xy).xyzw)).xyzw;
                precise float4 fxo_shader_fxo_precise_2082 = asfloat(r2.xxxy) + float4(0.0f, 0.0f, -0.5f, -0.5f);
                r0.zw = asuint((fxo_shader_fxo_precise_2082)).zw;
                precise float4 fxo_shader_fxo_precise_2212 = asfloat(r0.zzzw) + asfloat(r0.zzzw);
                r0.zw = asuint((fxo_shader_fxo_precise_2212)).zw;
                r1.xyzw = asuint((distortionMap.Sample(SS_FILTER_AUTO_ADDRESS_AUTO_shared, asfloat(r1.xyxx).xy).xyzw)).xyzw;
                precise float4 fxo_shader_fxo_precise_2445 = asfloat(r1.xyxx) + float4(-0.5f, -0.5f, 0.0f, 0.0f);
                r1.xy = asuint((fxo_shader_fxo_precise_2445)).xy;
                precise float4 fxo_shader_fxo_precise_2575 = asfloat(r1.xyxx) + asfloat(r1.xyxx);
                r1.xy = asuint((fxo_shader_fxo_precise_2575)).xy;
                precise float4 fxo_shader_fxo_precise_2695 = mad(asfloat(r0.yyyy), (6.283185f).xxxx, (-1.5707963f).xxxx);
                r0.y = asuint((fxo_shader_fxo_precise_2695)).y;
                r0.y = asuint((sin(asfloat(r0.yyyy)))).y;
                precise float4 fxo_shader_fxo_precise_2871 = asfloat(r0.yyyy) + (1.0f).xxxx;
                r0.y = asuint((fxo_shader_fxo_precise_2871)).y;
                precise float4 fxo_shader_fxo_precise_2984 = asfloat(r0.yyyy) * (0.5f).xxxx;
                r1.z = asuint((fxo_shader_fxo_precise_2984)).z;
                precise float4 fxo_shader_fxo_precise_3097 = mad((-asfloat(r0.yyyy)), (0.5f).xxxx, (1.0f).xxxx);
                r0.y = asuint((fxo_shader_fxo_precise_3097)).y;
                precise float4 fxo_shader_fxo_precise_3230 = asfloat(r0.yyyy) * asfloat(r1.xyxx);
                r1.xy = asuint((fxo_shader_fxo_precise_3230)).xy;
                precise float4 fxo_shader_fxo_precise_3350 = mad(asfloat(r0.zzwz), asfloat(r1.zzzz), asfloat(r1.xxyx));
                r0.yz = asuint((fxo_shader_fxo_precise_3350)).yz;
                precise float4 fxo_shader_fxo_precise_3492 = mad(asfloat(r0.yyzy), float4(distortion_UV_Speed_Amount.x, distortion_UV_Speed_Amount.y, distortion_UV_Speed_Amount.z, distortion_UV_Speed_Amount.w).zzwz, v1.xxyx);
                r0.yz = asuint((fxo_shader_fxo_precise_3492)).yz;
                r1.xyzw = asuint((diffuseMap.Sample(SS_FILTER_AUTO_ADDRESS_AUTO_shared, asfloat(r0.yzyy).xy).xyzw)).xyzw;
                r0.yzw = asuint((log2(asfloat(r1.xxyz)))).yzw;
                precise float4 fxo_shader_fxo_precise_3901 = asfloat(r0.yyzw) * float4(g_gammaCorrection.x, g_gammaCorrection.y, g_gammaCorrection.z, g_gammaCorrection.w).xxxx;
                r0.yzw = asuint((fxo_shader_fxo_precise_3901)).yzw;
                r0.yzw = asuint((exp2(asfloat(r0.yyzw)))).yzw;
                r1.x = asuint((v6.xxxx)).x;
                r1.y = asuint(((0.5f).xxxx)).y;
                r2.xyzw = asuint((tex2D(rampFreshnelMapSampler, asfloat(r1.xyxx).xy).xyzw)).xyzw;
                precise float4 fxo_shader_fxo_precise_4307 = saturate(asfloat(r0.xxxx) + float4(alphaFadeAmountSoft.x, alphaFadeAmountSoft.y, alphaFadeAmountSoft.z, alphaFadeAmountSoft.w).xxxx);
                r0.x = asuint((fxo_shader_fxo_precise_4307)).x;
                precise float4 fxo_shader_fxo_precise_4522 = asfloat(r0.xxxx) * v3.wwww;
                r0.x = asuint((fxo_shader_fxo_precise_4522)).x;
                precise float4 fxo_shader_fxo_precise_4631 = asfloat(r1.wwww) * asfloat(r0.xxxx);
                r0.x = asuint((fxo_shader_fxo_precise_4631)).x;
                precise float4 fxo_shader_fxo_precise_4749 = asfloat(r2.wwww) * asfloat(r0.xxxx);
                r0.x = asuint((fxo_shader_fxo_precise_4749)).x;
                r1.x = asuint((asfloat((asint(float4(asfloat((g_enableVisTunnel) ? 0xffffffffu : 0u), overTerrainHeight, 0.0f, 0.0f).xxxx) != asint((0.0f).xxxx)) ? 0xffffffffu : 0u))).x;
                r1.y = asuint((asfloat((asint(float4(g_visTunnelObjectsParams.opacityPower, g_visTunnelObjectsParams.maxAspectRatio, g_visTunnelObjectsParams.minimumFade, asfloat(g_visTunnelObjectsParams.enabled)).wwww) != asint((0.0f).xxxx)) ? 0xffffffffu : 0u))).y;
                r1.x = (r1.yyyy & r1.xxxx).x;
                if (asuint((asfloat(r1.xxxx)).x) != 0u) {
                    precise float4 fxo_shader_fxo_precise_5378 = v5.xyzx + (-float4(g_lodCameraPos.x, g_lodCameraPos.y, g_lodCameraPos.z, g_lodCameraPos.w).xyzx);
                    r1.xyz = asuint((fxo_shader_fxo_precise_5378)).xyz;
                    r1.x = asuint((dot(asfloat(r1.xyzx).xyz, asfloat(r1.xyzx).xyz).xxxx)).x;
                    r1.x = asuint((sqrt(asfloat(r1.xxxx)))).x;
                    precise float4 fxo_shader_fxo_precise_5701 = asfloat(r1.xxxx) * float4(g_lodCameraPos.x, g_lodCameraPos.y, g_lodCameraPos.z, g_lodCameraPos.w).wwww;
                    r1.x = asuint((fxo_shader_fxo_precise_5701)).x;
                    precise float4 fxo_shader_fxo_precise_5894 = saturate(asfloat(r1.xxxx) / float4(g_visTunnelObjectsParams.workingDistance, g_visTunnelObjectsParams.screenSpaceFactor, g_visTunnelObjectsParams.nearConeRadius, g_visTunnelObjectsParams.farConeRadius).xxxx);
                    r1.x = asuint((fxo_shader_fxo_precise_5894)).x;
                    precise float4 fxo_shader_fxo_precise_6192 = float4(g_screen.x, g_screen.y, g_screen.z, g_screen.w).wwww * float4(g_screen.x, g_screen.y, g_screen.z, g_screen.w).xxxx;
                    r1.y = asuint((fxo_shader_fxo_precise_6192)).y;
                    precise float4 fxo_shader_fxo_precise_6404 = v0.xxxy * float4(g_screen.x, g_screen.y, g_screen.z, g_screen.w).zzzw;
                    r1.zw = asuint((fxo_shader_fxo_precise_6404)).zw;
                    precise float4 fxo_shader_fxo_precise_6566 = asfloat(r1.zzzw) / float4(g_DRRParams.x, g_DRRParams.y, g_DRRParams.z, g_DRRParams.w).xxxy;
                    r1.zw = asuint((fxo_shader_fxo_precise_6566)).zw;
                    precise float4 fxo_shader_fxo_precise_6749 = asfloat(r1.zzzw) + float4(0.0f, 0.0f, -0.5f, -0.5f);
                    r1.zw = asuint((fxo_shader_fxo_precise_6749)).zw;
                    precise float4 fxo_shader_fxo_precise_6891 = (-asfloat(r1.xxxx)) + (1.0f).xxxx;
                    r2.w = asuint((fxo_shader_fxo_precise_6891)).w;
                    r2.w = asuint((log2(asfloat(r2.wwww)))).w;
                    precise float4 fxo_shader_fxo_precise_7066 = asfloat(r2.wwww) * float4(g_visTunnelObjectsParams.opacityPower, g_visTunnelObjectsParams.maxAspectRatio, g_visTunnelObjectsParams.minimumFade, asfloat(g_visTunnelObjectsParams.enabled)).xxxx;
                    r2.w = asuint((fxo_shader_fxo_precise_7066)).w;
                    r2.w = asuint((exp2(asfloat(r2.wwww)))).w;
                    precise float4 fxo_shader_fxo_precise_7399 = mad(asfloat(r2.wwww), float4(g_visTunnelObjectsParams.workingDistance, g_visTunnelObjectsParams.screenSpaceFactor, g_visTunnelObjectsParams.nearConeRadius, g_visTunnelObjectsParams.farConeRadius).zzzz, float4(g_visTunnelObjectsParams.workingDistance, g_visTunnelObjectsParams.screenSpaceFactor, g_visTunnelObjectsParams.nearConeRadius, g_visTunnelObjectsParams.farConeRadius).wwww);
                    r2.w = asuint((fxo_shader_fxo_precise_7399)).w;
                    precise float4 fxo_shader_fxo_precise_7871 = asfloat(r1.zzwz) / asfloat(r2.wwww);
                    r3.yz = asuint((fxo_shader_fxo_precise_7871)).yz;
                    r1.y = asuint((min(asfloat(r1.yyyy), float4(g_visTunnelObjectsParams.opacityPower, g_visTunnelObjectsParams.maxAspectRatio, g_visTunnelObjectsParams.minimumFade, asfloat(g_visTunnelObjectsParams.enabled)).yyyy))).y;
                    precise float4 fxo_shader_fxo_precise_8223 = asfloat(r1.yyyy) * asfloat(r3.yyyy);
                    r3.x = asuint((fxo_shader_fxo_precise_8223)).x;
                    precise float4 fxo_shader_fxo_precise_8349 = asfloat(r3.xxzx) + float4(0.0f, 0.5f, 0.5f, 0.0f);
                    r1.yz = asuint((fxo_shader_fxo_precise_8349)).yz;
                    r3.xyzw = asuint((tex2D(g_visTunnelObjectsSampler, asfloat(r1.yzyy).xy).xyzw)).xyzw;
                    r1.y = asuint((log2(asfloat(r3.wwww)))).y;
                    precise float4 fxo_shader_fxo_precise_8635 = asfloat(r1.yyyy) * float4(g_visTunnelObjectsParams.workingDistance, g_visTunnelObjectsParams.screenSpaceFactor, g_visTunnelObjectsParams.nearConeRadius, g_visTunnelObjectsParams.farConeRadius).yyyy;
                    r1.y = asuint((fxo_shader_fxo_precise_8635)).y;
                    r1.y = asuint((exp2(asfloat(r1.yyyy)))).y;
                    r1.y = asuint((min(asfloat(r1.yyyy), (1.0f).xxxx))).y;
                    r1.z = asuint((max(float4(g_visTunnelObjectsParams.opacityPower, g_visTunnelObjectsParams.maxAspectRatio, g_visTunnelObjectsParams.minimumFade, asfloat(g_visTunnelObjectsParams.enabled)).zzzz, (0.1f).xxxx))).z;
                    r1.y = asuint((max(asfloat(r1.zzzz), asfloat(r1.yyyy)))).y;
                    r1.x = asuint((max(asfloat(r1.xxxx), asfloat(r1.yyyy)))).x;
                    precise float4 fxo_shader_fxo_precise_9392 = float4(g_time.x, g_time.y, g_time.z, g_time.w).zzzz * float4(g_TAAParams2.x, g_TAAParams2.y, g_TAAParams2.z, g_TAAParams2.w).yyyy;
                    r1.y = asuint((fxo_shader_fxo_precise_9392)).y;
                    r1.z = asuint((asfloat(uint4(asfloat(r1.yyyy))))).z;
                    r1.z = (r1.zzzz & (3u).xxxx).z;
                    r1.w = asuint((dot(fxo_icb_14[asuint((asfloat(r1.zzzz)).x)].xyxx.xy, v0.xyxx.xy).xxxx)).w;
                    r1.z = asuint((dot(fxo_icb_14[asuint((asfloat(r1.zzzz)).x)].zxzz.xy, v0.xyxx.xy).xxxx)).z;
                    precise float4 fxo_shader_fxo_precise_9911 = asfloat(r1.zzzz) * (0.5698403f).xxxx;
                    r1.z = asuint((fxo_shader_fxo_precise_9911)).z;
                    precise float4 fxo_shader_fxo_precise_10032 = mad(asfloat(r1.wwww), (0.7548777f).xxxx, asfloat(r1.zzzz));
                    r1.z = asuint((fxo_shader_fxo_precise_10032)).z;
                    precise float4 fxo_shader_fxo_precise_10177 = mad(asfloat(r1.yyyy), (0.41421357f).xxxx, asfloat(r1.zzzz));
                    r1.y = asuint((fxo_shader_fxo_precise_10177)).y;
                    r1.y = asuint((frac(asfloat(r1.yyyy)))).y;
                    precise float4 fxo_shader_fxo_precise_10373 = (-asfloat(r1.yyyy)) + asfloat(r1.xxxx);
                    r1.x = asuint((fxo_shader_fxo_precise_10373)).x;
                    r1.x = asuint((log2(asfloat(r1.xxxx)))).x;
                    precise float4 fxo_shader_fxo_precise_10555 = asfloat(r1.xxxx) * float4(g_visibilityTunnelCompensation, selfIllumLight.x, selfIllumLight.y, selfIllumLight.z).xxxx;
                    r1.x = asuint((fxo_shader_fxo_precise_10555)).x;
                    r1.x = asuint((exp2(asfloat(r1.xxxx)))).x;
                    r1.x = asuint((asfloat((asfloat(r1.xxxx) >= (1e-04f).xxxx) ? 0xffffffffu : 0u))).x;
                    r1.x = (r1.xxxx & (1065353216u).xxxx).x;
                    precise float4 fxo_shader_fxo_precise_10954 = asfloat(r0.xxxx) * asfloat(r1.xxxx);
                    o0.w = (fxo_shader_fxo_precise_10954).w;
                }
                else {
                    o0.w = (asfloat(r0.xxxx)).w;
                }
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
            if (fxo_selection0 == true) {
                r1.x = asuint((asuint(float4(fogAdjustBlend, asfloat((g_enableEnvMultiplier) ? 0xffffffffu : 0u), 0.0f, 0.0f).yyyy) != 0u ? float4(g_envLumMultipliers.x, g_envLumMultipliers.y, g_envLumMultipliers.z, g_envLumMultipliers.w).xxxx : (1.0f).xxxx)).x;
                precise float4 fxo_shader_fxo_precise_12145 = asfloat(r0.xxyz) * asfloat(r1.xxxx);
                r1.yzw = asuint((fxo_shader_fxo_precise_12145)).yzw;
                precise float4 fxo_shader_fxo_precise_12269 = mad(asfloat(r1.yzwy), v4.wwww, v4.xyzx);
                r2.xyz = asuint((fxo_shader_fxo_precise_12269)).xyz;
                r2.w = asuint((saturate(float4(fogAdjustBlend, asfloat((g_enableEnvMultiplier) ? 0xffffffffu : 0u), 0.0f, 0.0f).xxxx))).w;
                precise float4 fxo_shader_fxo_precise_12524 = (-asfloat(r2.wwww)) + (1.0f).xxxx;
                r2.w = asuint((fxo_shader_fxo_precise_12524)).w;
                precise float4 fxo_shader_fxo_precise_12642 = mad((-asfloat(r0.xyzx)), asfloat(r1.xxxx), asfloat(r2.xyzx));
                r0.xyz = asuint((fxo_shader_fxo_precise_12642)).xyz;
                precise float4 fxo_shader_fxo_precise_12791 = mad(asfloat(r2.wwww), asfloat(r0.xyzx), asfloat(r1.yzwy));
                o0.xyz = (fxo_shader_fxo_precise_12791).xyz;
                o0.w = (asfloat(r0.wwww)).w;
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
                r1.xyzw = asuint((phaseMap.Sample(SS_FILTER_AUTO_ADDRESS_AUTO_shared, v1.zwzz.xy).xyzw)).xyzw;
                precise float4 fxo_shader_fxo_precise_711 = asfloat(r1.yyyy) + (-0.5f).xxxx;
                r0.y = asuint((fxo_shader_fxo_precise_711)).y;
                precise float4 fxo_shader_fxo_precise_821 = asfloat(r0.yyyy) + asfloat(r0.yyyy);
                r0.y = asuint((fxo_shader_fxo_precise_821)).y;
                precise float4 fxo_shader_fxo_precise_937 = mad(float4(g_time.x, g_time.y, g_time.z, g_time.w).xxxx, float4(distortionFrequency, 0.0f, 0.0f, 0.0f).xxxx, asfloat(r0.yyyy));
                r0.y = asuint((fxo_shader_fxo_precise_937)).y;
                r0.z = asuint((floor(asfloat(r0.yyyy)))).z;
                precise float4 fxo_shader_fxo_precise_1192 = mad((-float4(distortionFrames.x, distortionFrames.y, distortionFrames.z, distortionFrames.w).xxxy), asfloat(r0.zzzz), v2.xxxy);
                r0.zw = asuint((fxo_shader_fxo_precise_1192)).zw;
                precise float4 fxo_shader_fxo_precise_1403 = asfloat(r0.zzzw) + float4(distortionFrames.x, distortionFrames.y, distortionFrames.z, distortionFrames.w).zzzw;
                r0.zw = asuint((fxo_shader_fxo_precise_1403)).zw;
                precise float4 fxo_shader_fxo_precise_1598 = asfloat(r0.yyyy) + (-0.5f).xxxx;
                r1.x = asuint((fxo_shader_fxo_precise_1598)).x;
                r1.x = asuint((floor(asfloat(r1.xxxx)))).x;
                precise float4 fxo_shader_fxo_precise_1758 = mad((-float4(distortionFrames.x, distortionFrames.y, distortionFrames.z, distortionFrames.w).xyxx), asfloat(r1.xxxx), v2.xyxx);
                r1.xy = asuint((fxo_shader_fxo_precise_1758)).xy;
                r2.xyzw = asuint((distortionMap.Sample(SS_FILTER_AUTO_ADDRESS_AUTO_shared, asfloat(r0.zwzz).xy).xyzw)).xyzw;
                precise float4 fxo_shader_fxo_precise_2082 = asfloat(r2.xxxy) + float4(0.0f, 0.0f, -0.5f, -0.5f);
                r0.zw = asuint((fxo_shader_fxo_precise_2082)).zw;
                precise float4 fxo_shader_fxo_precise_2212 = asfloat(r0.zzzw) + asfloat(r0.zzzw);
                r0.zw = asuint((fxo_shader_fxo_precise_2212)).zw;
                r1.xyzw = asuint((distortionMap.Sample(SS_FILTER_AUTO_ADDRESS_AUTO_shared, asfloat(r1.xyxx).xy).xyzw)).xyzw;
                precise float4 fxo_shader_fxo_precise_2445 = asfloat(r1.xyxx) + float4(-0.5f, -0.5f, 0.0f, 0.0f);
                r1.xy = asuint((fxo_shader_fxo_precise_2445)).xy;
                precise float4 fxo_shader_fxo_precise_2575 = asfloat(r1.xyxx) + asfloat(r1.xyxx);
                r1.xy = asuint((fxo_shader_fxo_precise_2575)).xy;
                precise float4 fxo_shader_fxo_precise_2695 = mad(asfloat(r0.yyyy), (6.283185f).xxxx, (-1.5707963f).xxxx);
                r0.y = asuint((fxo_shader_fxo_precise_2695)).y;
                r0.y = asuint((sin(asfloat(r0.yyyy)))).y;
                precise float4 fxo_shader_fxo_precise_2871 = asfloat(r0.yyyy) + (1.0f).xxxx;
                r0.y = asuint((fxo_shader_fxo_precise_2871)).y;
                precise float4 fxo_shader_fxo_precise_2984 = asfloat(r0.yyyy) * (0.5f).xxxx;
                r1.z = asuint((fxo_shader_fxo_precise_2984)).z;
                precise float4 fxo_shader_fxo_precise_3097 = mad((-asfloat(r0.yyyy)), (0.5f).xxxx, (1.0f).xxxx);
                r0.y = asuint((fxo_shader_fxo_precise_3097)).y;
                precise float4 fxo_shader_fxo_precise_3230 = asfloat(r0.yyyy) * asfloat(r1.xyxx);
                r1.xy = asuint((fxo_shader_fxo_precise_3230)).xy;
                precise float4 fxo_shader_fxo_precise_3350 = mad(asfloat(r0.zzwz), asfloat(r1.zzzz), asfloat(r1.xxyx));
                r0.yz = asuint((fxo_shader_fxo_precise_3350)).yz;
                precise float4 fxo_shader_fxo_precise_3492 = mad(asfloat(r0.yzyy), float4(distortion_UV_Speed_Amount.x, distortion_UV_Speed_Amount.y, distortion_UV_Speed_Amount.z, distortion_UV_Speed_Amount.w).zwzz, v1.xyxx);
                r1.xy = asuint((fxo_shader_fxo_precise_3492)).xy;
                r1.xyzw = asuint((diffuseMap.Sample(SS_FILTER_AUTO_ADDRESS_AUTO_shared, asfloat(r1.xyxx).xy).xyzw)).xyzw;
                precise float4 fxo_shader_fxo_precise_3850 = asfloat(r0.yyzy) * float4(opacity_UV_Distortion_Amount.x, opacity_UV_Distortion_Amount.y, opacity_UV_Distortion_Amount.z, opacity_UV_Distortion_Amount.w).xxyx;
                r0.yz = asuint((fxo_shader_fxo_precise_3850)).yz;
                precise float4 fxo_shader_fxo_precise_4093 = mad(asfloat(r0.yyzy), float4(opacity_UV_Speed_Scale.x, opacity_UV_Speed_Scale.y, opacity_UV_Speed_Scale.z, opacity_UV_Speed_Scale.w).zzwz, v2.zzwz);
                r0.yz = asuint((fxo_shader_fxo_precise_4093)).yz;
                r2.xyzw = asuint((opacityMap.Sample(SS_FILTER_AUTO_ADDRESS_AUTO_shared, asfloat(r0.yzyy).xy).xyzw)).xyzw;
                precise float4 fxo_shader_fxo_precise_4435 = saturate(asfloat(r0.xxxx) + float4(alphaFadeAmountSoft.x, alphaFadeAmountSoft.y, alphaFadeAmountSoft.z, alphaFadeAmountSoft.w).xxxx);
                r0.x = asuint((fxo_shader_fxo_precise_4435)).x;
                precise float4 fxo_shader_fxo_precise_4650 = asfloat(r0.xxxx) * v3.wwww;
                r0.x = asuint((fxo_shader_fxo_precise_4650)).x;
                precise float4 fxo_shader_fxo_precise_4759 = asfloat(r2.yyyy) * asfloat(r0.xxxx);
                r0.x = asuint((fxo_shader_fxo_precise_4759)).x;
                precise float4 fxo_shader_fxo_precise_4877 = asfloat(r1.wwww) * asfloat(r0.xxxx);
                r0.x = asuint((fxo_shader_fxo_precise_4877)).x;
                r0.z = asuint((asfloat((asint(float4(asfloat((g_enableVisTunnel) ? 0xffffffffu : 0u), overTerrainHeight, 0.0f, 0.0f).xxxx) != asint((0.0f).xxxx)) ? 0xffffffffu : 0u))).z;
                r0.w = asuint((asfloat((asint(float4(g_visTunnelObjectsParams.opacityPower, g_visTunnelObjectsParams.maxAspectRatio, g_visTunnelObjectsParams.minimumFade, asfloat(g_visTunnelObjectsParams.enabled)).wwww) != asint((0.0f).xxxx)) ? 0xffffffffu : 0u))).w;
                r0.z = (r0.wwww & r0.zzzz).z;
                if (asuint((asfloat(r0.zzzz)).x) != 0u) {
                    precise float4 fxo_shader_fxo_precise_5506 = v5.xyzx + (-float4(g_lodCameraPos.x, g_lodCameraPos.y, g_lodCameraPos.z, g_lodCameraPos.w).xyzx);
                    r1.xyz = asuint((fxo_shader_fxo_precise_5506)).xyz;
                    r0.z = asuint((dot(asfloat(r1.xyzx).xyz, asfloat(r1.xyzx).xyz).xxxx)).z;
                    r0.z = asuint((sqrt(asfloat(r0.zzzz)))).z;
                    precise float4 fxo_shader_fxo_precise_5829 = asfloat(r0.zzzz) * float4(g_lodCameraPos.x, g_lodCameraPos.y, g_lodCameraPos.z, g_lodCameraPos.w).wwww;
                    r0.z = asuint((fxo_shader_fxo_precise_5829)).z;
                    precise float4 fxo_shader_fxo_precise_6022 = saturate(asfloat(r0.zzzz) / float4(g_visTunnelObjectsParams.workingDistance, g_visTunnelObjectsParams.screenSpaceFactor, g_visTunnelObjectsParams.nearConeRadius, g_visTunnelObjectsParams.farConeRadius).xxxx);
                    r0.z = asuint((fxo_shader_fxo_precise_6022)).z;
                    precise float4 fxo_shader_fxo_precise_6320 = float4(g_screen.x, g_screen.y, g_screen.z, g_screen.w).wwww * float4(g_screen.x, g_screen.y, g_screen.z, g_screen.w).xxxx;
                    r0.w = asuint((fxo_shader_fxo_precise_6320)).w;
                    precise float4 fxo_shader_fxo_precise_6532 = v0.xyxx * float4(g_screen.x, g_screen.y, g_screen.z, g_screen.w).zwzz;
                    r1.xy = asuint((fxo_shader_fxo_precise_6532)).xy;
                    precise float4 fxo_shader_fxo_precise_6694 = asfloat(r1.xyxx) / float4(g_DRRParams.x, g_DRRParams.y, g_DRRParams.z, g_DRRParams.w).xyxx;
                    r1.xy = asuint((fxo_shader_fxo_precise_6694)).xy;
                    precise float4 fxo_shader_fxo_precise_6877 = asfloat(r1.xyxx) + float4(-0.5f, -0.5f, 0.0f, 0.0f);
                    r1.xy = asuint((fxo_shader_fxo_precise_6877)).xy;
                    precise float4 fxo_shader_fxo_precise_7019 = (-asfloat(r0.zzzz)) + (1.0f).xxxx;
                    r1.z = asuint((fxo_shader_fxo_precise_7019)).z;
                    r1.z = asuint((log2(asfloat(r1.zzzz)))).z;
                    precise float4 fxo_shader_fxo_precise_7194 = asfloat(r1.zzzz) * float4(g_visTunnelObjectsParams.opacityPower, g_visTunnelObjectsParams.maxAspectRatio, g_visTunnelObjectsParams.minimumFade, asfloat(g_visTunnelObjectsParams.enabled)).xxxx;
                    r1.z = asuint((fxo_shader_fxo_precise_7194)).z;
                    r1.z = asuint((exp2(asfloat(r1.zzzz)))).z;
                    precise float4 fxo_shader_fxo_precise_7527 = mad(asfloat(r1.zzzz), float4(g_visTunnelObjectsParams.workingDistance, g_visTunnelObjectsParams.screenSpaceFactor, g_visTunnelObjectsParams.nearConeRadius, g_visTunnelObjectsParams.farConeRadius).zzzz, float4(g_visTunnelObjectsParams.workingDistance, g_visTunnelObjectsParams.screenSpaceFactor, g_visTunnelObjectsParams.nearConeRadius, g_visTunnelObjectsParams.farConeRadius).wwww);
                    r1.z = asuint((fxo_shader_fxo_precise_7527)).z;
                    precise float4 fxo_shader_fxo_precise_7999 = asfloat(r1.xxyx) / asfloat(r1.zzzz);
                    r1.yz = asuint((fxo_shader_fxo_precise_7999)).yz;
                    r0.w = asuint((min(asfloat(r0.wwww), float4(g_visTunnelObjectsParams.opacityPower, g_visTunnelObjectsParams.maxAspectRatio, g_visTunnelObjectsParams.minimumFade, asfloat(g_visTunnelObjectsParams.enabled)).yyyy))).w;
                    precise float4 fxo_shader_fxo_precise_8351 = asfloat(r0.wwww) * asfloat(r1.yyyy);
                    r1.x = asuint((fxo_shader_fxo_precise_8351)).x;
                    precise float4 fxo_shader_fxo_precise_8477 = asfloat(r1.xzxx) + float4(0.5f, 0.5f, 0.0f, 0.0f);
                    r1.xy = asuint((fxo_shader_fxo_precise_8477)).xy;
                    r1.xyzw = asuint((tex2D(g_visTunnelObjectsSampler, asfloat(r1.xyxx).xy).xyzw)).xyzw;
                    r0.w = asuint((log2(asfloat(r1.wwww)))).w;
                    precise float4 fxo_shader_fxo_precise_8763 = asfloat(r0.wwww) * float4(g_visTunnelObjectsParams.workingDistance, g_visTunnelObjectsParams.screenSpaceFactor, g_visTunnelObjectsParams.nearConeRadius, g_visTunnelObjectsParams.farConeRadius).yyyy;
                    r0.w = asuint((fxo_shader_fxo_precise_8763)).w;
                    r0.w = asuint((exp2(asfloat(r0.wwww)))).w;
                    r0.w = asuint((min(asfloat(r0.wwww), (1.0f).xxxx))).w;
                    r1.x = asuint((max(float4(g_visTunnelObjectsParams.opacityPower, g_visTunnelObjectsParams.maxAspectRatio, g_visTunnelObjectsParams.minimumFade, asfloat(g_visTunnelObjectsParams.enabled)).zzzz, (0.1f).xxxx))).x;
                    r0.w = asuint((max(asfloat(r0.wwww), asfloat(r1.xxxx)))).w;
                    r0.z = asuint((max(asfloat(r0.zzzz), asfloat(r0.wwww)))).z;
                    precise float4 fxo_shader_fxo_precise_9520 = float4(g_time.x, g_time.y, g_time.z, g_time.w).zzzz * float4(g_TAAParams2.x, g_TAAParams2.y, g_TAAParams2.z, g_TAAParams2.w).yyyy;
                    r0.w = asuint((fxo_shader_fxo_precise_9520)).w;
                    r1.x = asuint((asfloat(uint4(asfloat(r0.wwww))))).x;
                    r1.x = (r1.xxxx & (3u).xxxx).x;
                    r1.y = asuint((dot(fxo_icb_9[asuint((asfloat(r1.xxxx)).x)].xyxx.xy, v0.xyxx.xy).xxxx)).y;
                    r1.x = asuint((dot(fxo_icb_9[asuint((asfloat(r1.xxxx)).x)].zxzz.xy, v0.xyxx.xy).xxxx)).x;
                    precise float4 fxo_shader_fxo_precise_10037 = asfloat(r1.xxxx) * (0.5698403f).xxxx;
                    r1.x = asuint((fxo_shader_fxo_precise_10037)).x;
                    precise float4 fxo_shader_fxo_precise_10160 = mad(asfloat(r1.yyyy), (0.7548777f).xxxx, asfloat(r1.xxxx));
                    r1.x = asuint((fxo_shader_fxo_precise_10160)).x;
                    precise float4 fxo_shader_fxo_precise_10305 = mad(asfloat(r0.wwww), (0.41421357f).xxxx, asfloat(r1.xxxx));
                    r0.w = asuint((fxo_shader_fxo_precise_10305)).w;
                    r0.w = asuint((frac(asfloat(r0.wwww)))).w;
                    precise float4 fxo_shader_fxo_precise_10501 = (-asfloat(r0.wwww)) + asfloat(r0.zzzz);
                    r0.z = asuint((fxo_shader_fxo_precise_10501)).z;
                    r0.z = asuint((log2(asfloat(r0.zzzz)))).z;
                    precise float4 fxo_shader_fxo_precise_10683 = asfloat(r0.zzzz) * float4(g_visibilityTunnelCompensation, selfIllumLight.x, selfIllumLight.y, selfIllumLight.z).xxxx;
                    r0.z = asuint((fxo_shader_fxo_precise_10683)).z;
                    r0.z = asuint((exp2(asfloat(r0.zzzz)))).z;
                    r0.z = asuint((asfloat((asfloat(r0.zzzz) >= (1e-04f).xxxx) ? 0xffffffffu : 0u))).z;
                    r0.z = (r0.zzzz & (1065353216u).xxxx).z;
                    precise float4 fxo_shader_fxo_precise_11082 = asfloat(r0.zzzz) * asfloat(r0.xxxx);
                    r0.x = asuint((fxo_shader_fxo_precise_11082)).x;
                }
                r0.y = asuint(((0.5f).xxxx)).y;
                r0.xyzw = asuint((tex2D(gradientMapSampler, asfloat(r0.xyxx).xy).xyzw)).xyzw;
                precise float4 fxo_shader_fxo_precise_11334 = asfloat(r0.xyzx) * v3.xyzx;
                r0.xyz = asuint((fxo_shader_fxo_precise_11334)).xyz;
                r1.x = asuint((asuint(float4(fogAdjustBlend, asfloat((g_enableEnvMultiplier) ? 0xffffffffu : 0u), 0.0f, 0.0f).yyyy) != 0u ? float4(g_envLumMultipliers.x, g_envLumMultipliers.y, g_envLumMultipliers.z, g_envLumMultipliers.w).xxxx : (1.0f).xxxx)).x;
                precise float4 fxo_shader_fxo_precise_11700 = asfloat(r0.xxyz) * asfloat(r1.xxxx);
                r1.yzw = asuint((fxo_shader_fxo_precise_11700)).yzw;
                precise float4 fxo_shader_fxo_precise_11824 = mad(asfloat(r1.yzwy), v4.wwww, v4.xyzx);
                r2.xyz = asuint((fxo_shader_fxo_precise_11824)).xyz;
                r2.w = asuint((saturate(float4(fogAdjustBlend, asfloat((g_enableEnvMultiplier) ? 0xffffffffu : 0u), 0.0f, 0.0f).xxxx))).w;
                precise float4 fxo_shader_fxo_precise_12079 = (-asfloat(r2.wwww)) + (1.0f).xxxx;
                r2.w = asuint((fxo_shader_fxo_precise_12079)).w;
                precise float4 fxo_shader_fxo_precise_12197 = mad((-asfloat(r0.xyzx)), asfloat(r1.xxxx), asfloat(r2.xyzx));
                r0.xyz = asuint((fxo_shader_fxo_precise_12197)).xyz;
                precise float4 fxo_shader_fxo_precise_12346 = mad(asfloat(r2.wwww), asfloat(r0.xyzx), asfloat(r1.yzwy));
                o0.xyz = (fxo_shader_fxo_precise_12346).xyz;
                o0.w = (asfloat(r0.wwww)).w;
            }
        }
        else {
            if (fxo_selection0 == true) {
                r0.w = asuint((asuint(float4(fogAdjustBlend, asfloat((g_enableEnvMultiplier) ? 0xffffffffu : 0u), 0.0f, 0.0f).yyyy) != 0u ? float4(g_envLumMultipliers.x, g_envLumMultipliers.y, g_envLumMultipliers.z, g_envLumMultipliers.w).xxxx : (1.0f).xxxx)).w;
                precise float4 fxo_shader_fxo_precise_12331 = asfloat(r0.wwww) * asfloat(r0.xyzx);
                r1.xyz = asuint((fxo_shader_fxo_precise_12331)).xyz;
                precise float4 fxo_shader_fxo_precise_12455 = mad(asfloat(r1.xyzx), v4.wwww, v4.xyzx);
                r2.xyz = asuint((fxo_shader_fxo_precise_12455)).xyz;
                r1.w = asuint((saturate(float4(fogAdjustBlend, asfloat((g_enableEnvMultiplier) ? 0xffffffffu : 0u), 0.0f, 0.0f).xxxx))).w;
                precise float4 fxo_shader_fxo_precise_12710 = (-asfloat(r1.wwww)) + (1.0f).xxxx;
                r1.w = asuint((fxo_shader_fxo_precise_12710)).w;
                precise float4 fxo_shader_fxo_precise_12828 = mad((-asfloat(r0.xyzx)), asfloat(r0.wwww), asfloat(r2.xyzx));
                r0.xyz = asuint((fxo_shader_fxo_precise_12828)).xyz;
                precise float4 fxo_shader_fxo_precise_12977 = mad(asfloat(r1.wwww), asfloat(r0.xyzx), asfloat(r1.xyzx));
                o0.xyz = (fxo_shader_fxo_precise_12977).xyz;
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
                r1.xyzw = asuint((phaseMap.Sample(SS_FILTER_AUTO_ADDRESS_AUTO_shared, v1.zwzz.xy).xyzw)).xyzw;
                precise float4 fxo_shader_fxo_precise_711 = asfloat(r1.yyyy) + (-0.5f).xxxx;
                r0.y = asuint((fxo_shader_fxo_precise_711)).y;
                precise float4 fxo_shader_fxo_precise_821 = asfloat(r0.yyyy) + asfloat(r0.yyyy);
                r0.y = asuint((fxo_shader_fxo_precise_821)).y;
                precise float4 fxo_shader_fxo_precise_937 = mad(float4(g_time.x, g_time.y, g_time.z, g_time.w).xxxx, float4(distortionFrequency, 0.0f, 0.0f, 0.0f).xxxx, asfloat(r0.yyyy));
                r0.y = asuint((fxo_shader_fxo_precise_937)).y;
                r0.z = asuint((floor(asfloat(r0.yyyy)))).z;
                precise float4 fxo_shader_fxo_precise_1192 = mad((-float4(distortionFrames.x, distortionFrames.y, distortionFrames.z, distortionFrames.w).xxxy), asfloat(r0.zzzz), v2.xxxy);
                r0.zw = asuint((fxo_shader_fxo_precise_1192)).zw;
                precise float4 fxo_shader_fxo_precise_1403 = asfloat(r0.zzzw) + float4(distortionFrames.x, distortionFrames.y, distortionFrames.z, distortionFrames.w).zzzw;
                r0.zw = asuint((fxo_shader_fxo_precise_1403)).zw;
                precise float4 fxo_shader_fxo_precise_1598 = asfloat(r0.yyyy) + (-0.5f).xxxx;
                r1.x = asuint((fxo_shader_fxo_precise_1598)).x;
                r1.x = asuint((floor(asfloat(r1.xxxx)))).x;
                precise float4 fxo_shader_fxo_precise_1758 = mad((-float4(distortionFrames.x, distortionFrames.y, distortionFrames.z, distortionFrames.w).xyxx), asfloat(r1.xxxx), v2.xyxx);
                r1.xy = asuint((fxo_shader_fxo_precise_1758)).xy;
                r2.xyzw = asuint((distortionMap.Sample(SS_FILTER_AUTO_ADDRESS_AUTO_shared, asfloat(r0.zwzz).xy).xyzw)).xyzw;
                precise float4 fxo_shader_fxo_precise_2082 = asfloat(r2.xxxy) + float4(0.0f, 0.0f, -0.5f, -0.5f);
                r0.zw = asuint((fxo_shader_fxo_precise_2082)).zw;
                precise float4 fxo_shader_fxo_precise_2212 = asfloat(r0.zzzw) + asfloat(r0.zzzw);
                r0.zw = asuint((fxo_shader_fxo_precise_2212)).zw;
                r1.xyzw = asuint((distortionMap.Sample(SS_FILTER_AUTO_ADDRESS_AUTO_shared, asfloat(r1.xyxx).xy).xyzw)).xyzw;
                precise float4 fxo_shader_fxo_precise_2445 = asfloat(r1.xyxx) + float4(-0.5f, -0.5f, 0.0f, 0.0f);
                r1.xy = asuint((fxo_shader_fxo_precise_2445)).xy;
                precise float4 fxo_shader_fxo_precise_2575 = asfloat(r1.xyxx) + asfloat(r1.xyxx);
                r1.xy = asuint((fxo_shader_fxo_precise_2575)).xy;
                precise float4 fxo_shader_fxo_precise_2695 = mad(asfloat(r0.yyyy), (6.283185f).xxxx, (-1.5707963f).xxxx);
                r0.y = asuint((fxo_shader_fxo_precise_2695)).y;
                r0.y = asuint((sin(asfloat(r0.yyyy)))).y;
                precise float4 fxo_shader_fxo_precise_2871 = asfloat(r0.yyyy) + (1.0f).xxxx;
                r0.y = asuint((fxo_shader_fxo_precise_2871)).y;
                precise float4 fxo_shader_fxo_precise_2984 = asfloat(r0.yyyy) * (0.5f).xxxx;
                r1.z = asuint((fxo_shader_fxo_precise_2984)).z;
                precise float4 fxo_shader_fxo_precise_3097 = mad((-asfloat(r0.yyyy)), (0.5f).xxxx, (1.0f).xxxx);
                r0.y = asuint((fxo_shader_fxo_precise_3097)).y;
                precise float4 fxo_shader_fxo_precise_3230 = asfloat(r0.yyyy) * asfloat(r1.xyxx);
                r1.xy = asuint((fxo_shader_fxo_precise_3230)).xy;
                precise float4 fxo_shader_fxo_precise_3350 = mad(asfloat(r0.zzwz), asfloat(r1.zzzz), asfloat(r1.xxyx));
                r0.yz = asuint((fxo_shader_fxo_precise_3350)).yz;
                precise float4 fxo_shader_fxo_precise_3492 = mad(asfloat(r0.yzyy), float4(distortion_UV_Speed_Amount.x, distortion_UV_Speed_Amount.y, distortion_UV_Speed_Amount.z, distortion_UV_Speed_Amount.w).zwzz, v1.xyxx);
                r1.xy = asuint((fxo_shader_fxo_precise_3492)).xy;
                r1.xyzw = asuint((diffuseMap.Sample(SS_FILTER_AUTO_ADDRESS_AUTO_shared, asfloat(r1.xyxx).xy).xyzw)).xyzw;
                r1.xyz = asuint((log2(asfloat(r1.xyzx)))).xyz;
                precise float4 fxo_shader_fxo_precise_3901 = asfloat(r1.xyzx) * float4(g_gammaCorrection.x, g_gammaCorrection.y, g_gammaCorrection.z, g_gammaCorrection.w).xxxx;
                r1.xyz = asuint((fxo_shader_fxo_precise_3901)).xyz;
                r1.xyz = asuint((exp2(asfloat(r1.xyzx)))).xyz;
                precise float4 fxo_shader_fxo_precise_4153 = asfloat(r0.yyzy) * float4(opacity_UV_Distortion_Amount.x, opacity_UV_Distortion_Amount.y, opacity_UV_Distortion_Amount.z, opacity_UV_Distortion_Amount.w).xxyx;
                r0.yz = asuint((fxo_shader_fxo_precise_4153)).yz;
                precise float4 fxo_shader_fxo_precise_4396 = mad(asfloat(r0.yyzy), float4(opacity_UV_Speed_Scale.x, opacity_UV_Speed_Scale.y, opacity_UV_Speed_Scale.z, opacity_UV_Speed_Scale.w).zzwz, v2.zzwz);
                r0.yz = asuint((fxo_shader_fxo_precise_4396)).yz;
                r2.xyzw = asuint((opacityMap.Sample(SS_FILTER_AUTO_ADDRESS_AUTO_shared, asfloat(r0.yzyy).xy).xyzw)).xyzw;
                precise float4 fxo_shader_fxo_precise_4738 = saturate(asfloat(r0.xxxx) + float4(alphaFadeAmountSoft.x, alphaFadeAmountSoft.y, alphaFadeAmountSoft.z, alphaFadeAmountSoft.w).xxxx);
                r0.x = asuint((fxo_shader_fxo_precise_4738)).x;
                precise float4 fxo_shader_fxo_precise_4953 = asfloat(r0.xxxx) * v3.wwww;
                r0.x = asuint((fxo_shader_fxo_precise_4953)).x;
                precise float4 fxo_shader_fxo_precise_5062 = asfloat(r2.yyyy) * asfloat(r0.xxxx);
                r0.x = asuint((fxo_shader_fxo_precise_5062)).x;
                precise float4 fxo_shader_fxo_precise_5180 = asfloat(r1.wwww) * asfloat(r0.xxxx);
                r0.x = asuint((fxo_shader_fxo_precise_5180)).x;
                r0.y = asuint((asfloat((asint(float4(asfloat((g_enableVisTunnel) ? 0xffffffffu : 0u), overTerrainHeight, 0.0f, 0.0f).xxxx) != asint((0.0f).xxxx)) ? 0xffffffffu : 0u))).y;
                r0.z = asuint((asfloat((asint(float4(g_visTunnelObjectsParams.opacityPower, g_visTunnelObjectsParams.maxAspectRatio, g_visTunnelObjectsParams.minimumFade, asfloat(g_visTunnelObjectsParams.enabled)).wwww) != asint((0.0f).xxxx)) ? 0xffffffffu : 0u))).z;
                r0.y = (r0.zzzz & r0.yyyy).y;
                if (asuint((asfloat(r0.yyyy)).x) != 0u) {
                    precise float4 fxo_shader_fxo_precise_5809 = v5.xxyz + (-float4(g_lodCameraPos.x, g_lodCameraPos.y, g_lodCameraPos.z, g_lodCameraPos.w).xxyz);
                    r0.yzw = asuint((fxo_shader_fxo_precise_5809)).yzw;
                    r0.y = asuint((dot(asfloat(r0.yzwy).xyz, asfloat(r0.yzwy).xyz).xxxx)).y;
                    r0.y = asuint((sqrt(asfloat(r0.yyyy)))).y;
                    precise float4 fxo_shader_fxo_precise_6132 = asfloat(r0.yyyy) * float4(g_lodCameraPos.x, g_lodCameraPos.y, g_lodCameraPos.z, g_lodCameraPos.w).wwww;
                    r0.y = asuint((fxo_shader_fxo_precise_6132)).y;
                    precise float4 fxo_shader_fxo_precise_6325 = saturate(asfloat(r0.yyyy) / float4(g_visTunnelObjectsParams.workingDistance, g_visTunnelObjectsParams.screenSpaceFactor, g_visTunnelObjectsParams.nearConeRadius, g_visTunnelObjectsParams.farConeRadius).xxxx);
                    r0.y = asuint((fxo_shader_fxo_precise_6325)).y;
                    precise float4 fxo_shader_fxo_precise_6623 = float4(g_screen.x, g_screen.y, g_screen.z, g_screen.w).wwww * float4(g_screen.x, g_screen.y, g_screen.z, g_screen.w).xxxx;
                    r0.z = asuint((fxo_shader_fxo_precise_6623)).z;
                    precise float4 fxo_shader_fxo_precise_6835 = v0.xyxx * float4(g_screen.x, g_screen.y, g_screen.z, g_screen.w).zwzz;
                    r2.xy = asuint((fxo_shader_fxo_precise_6835)).xy;
                    precise float4 fxo_shader_fxo_precise_6997 = asfloat(r2.xyxx) / float4(g_DRRParams.x, g_DRRParams.y, g_DRRParams.z, g_DRRParams.w).xyxx;
                    r2.xy = asuint((fxo_shader_fxo_precise_6997)).xy;
                    precise float4 fxo_shader_fxo_precise_7180 = asfloat(r2.xyxx) + float4(-0.5f, -0.5f, 0.0f, 0.0f);
                    r2.xy = asuint((fxo_shader_fxo_precise_7180)).xy;
                    precise float4 fxo_shader_fxo_precise_7322 = (-asfloat(r0.yyyy)) + (1.0f).xxxx;
                    r0.w = asuint((fxo_shader_fxo_precise_7322)).w;
                    r0.w = asuint((log2(asfloat(r0.wwww)))).w;
                    precise float4 fxo_shader_fxo_precise_7497 = asfloat(r0.wwww) * float4(g_visTunnelObjectsParams.opacityPower, g_visTunnelObjectsParams.maxAspectRatio, g_visTunnelObjectsParams.minimumFade, asfloat(g_visTunnelObjectsParams.enabled)).xxxx;
                    r0.w = asuint((fxo_shader_fxo_precise_7497)).w;
                    r0.w = asuint((exp2(asfloat(r0.wwww)))).w;
                    precise float4 fxo_shader_fxo_precise_7830 = mad(asfloat(r0.wwww), float4(g_visTunnelObjectsParams.workingDistance, g_visTunnelObjectsParams.screenSpaceFactor, g_visTunnelObjectsParams.nearConeRadius, g_visTunnelObjectsParams.farConeRadius).zzzz, float4(g_visTunnelObjectsParams.workingDistance, g_visTunnelObjectsParams.screenSpaceFactor, g_visTunnelObjectsParams.nearConeRadius, g_visTunnelObjectsParams.farConeRadius).wwww);
                    r0.w = asuint((fxo_shader_fxo_precise_7830)).w;
                    precise float4 fxo_shader_fxo_precise_8302 = asfloat(r2.xxyx) / asfloat(r0.wwww);
                    r2.yz = asuint((fxo_shader_fxo_precise_8302)).yz;
                    r0.z = asuint((min(asfloat(r0.zzzz), float4(g_visTunnelObjectsParams.opacityPower, g_visTunnelObjectsParams.maxAspectRatio, g_visTunnelObjectsParams.minimumFade, asfloat(g_visTunnelObjectsParams.enabled)).yyyy))).z;
                    precise float4 fxo_shader_fxo_precise_8654 = asfloat(r0.zzzz) * asfloat(r2.yyyy);
                    r2.x = asuint((fxo_shader_fxo_precise_8654)).x;
                    precise float4 fxo_shader_fxo_precise_8780 = asfloat(r2.xxxz) + float4(0.0f, 0.0f, 0.5f, 0.5f);
                    r0.zw = asuint((fxo_shader_fxo_precise_8780)).zw;
                    r2.xyzw = asuint((tex2D(g_visTunnelObjectsSampler, asfloat(r0.zwzz).xy).xyzw)).xyzw;
                    r0.z = asuint((log2(asfloat(r2.wwww)))).z;
                    precise float4 fxo_shader_fxo_precise_9066 = asfloat(r0.zzzz) * float4(g_visTunnelObjectsParams.workingDistance, g_visTunnelObjectsParams.screenSpaceFactor, g_visTunnelObjectsParams.nearConeRadius, g_visTunnelObjectsParams.farConeRadius).yyyy;
                    r0.z = asuint((fxo_shader_fxo_precise_9066)).z;
                    r0.z = asuint((exp2(asfloat(r0.zzzz)))).z;
                    r0.z = asuint((min(asfloat(r0.zzzz), (1.0f).xxxx))).z;
                    r0.w = asuint((max(float4(g_visTunnelObjectsParams.opacityPower, g_visTunnelObjectsParams.maxAspectRatio, g_visTunnelObjectsParams.minimumFade, asfloat(g_visTunnelObjectsParams.enabled)).zzzz, (0.1f).xxxx))).w;
                    r0.z = asuint((max(asfloat(r0.wwww), asfloat(r0.zzzz)))).z;
                    r0.y = asuint((max(asfloat(r0.yyyy), asfloat(r0.zzzz)))).y;
                    precise float4 fxo_shader_fxo_precise_9823 = float4(g_time.x, g_time.y, g_time.z, g_time.w).zzzz * float4(g_TAAParams2.x, g_TAAParams2.y, g_TAAParams2.z, g_TAAParams2.w).yyyy;
                    r0.z = asuint((fxo_shader_fxo_precise_9823)).z;
                    r0.w = asuint((asfloat(uint4(asfloat(r0.zzzz))))).w;
                    r0.w = (r0.wwww & (3u).xxxx).w;
                    r1.w = asuint((dot(fxo_icb_11[asuint((asfloat(r0.wwww)).x)].xyxx.xy, v0.xyxx.xy).xxxx)).w;
                    r0.w = asuint((dot(fxo_icb_11[asuint((asfloat(r0.wwww)).x)].zxzz.xy, v0.xyxx.xy).xxxx)).w;
                    precise float4 fxo_shader_fxo_precise_10342 = asfloat(r0.wwww) * (0.5698403f).xxxx;
                    r0.w = asuint((fxo_shader_fxo_precise_10342)).w;
                    precise float4 fxo_shader_fxo_precise_10465 = mad(asfloat(r1.wwww), (0.7548777f).xxxx, asfloat(r0.wwww));
                    r0.w = asuint((fxo_shader_fxo_precise_10465)).w;
                    precise float4 fxo_shader_fxo_precise_10610 = mad(asfloat(r0.zzzz), (0.41421357f).xxxx, asfloat(r0.wwww));
                    r0.z = asuint((fxo_shader_fxo_precise_10610)).z;
                    r0.z = asuint((frac(asfloat(r0.zzzz)))).z;
                    precise float4 fxo_shader_fxo_precise_10806 = (-asfloat(r0.zzzz)) + asfloat(r0.yyyy);
                    r0.y = asuint((fxo_shader_fxo_precise_10806)).y;
                    r0.y = asuint((log2(asfloat(r0.yyyy)))).y;
                    precise float4 fxo_shader_fxo_precise_10988 = asfloat(r0.yyyy) * float4(g_visibilityTunnelCompensation, selfIllumLight.x, selfIllumLight.y, selfIllumLight.z).xxxx;
                    r0.y = asuint((fxo_shader_fxo_precise_10988)).y;
                    r0.y = asuint((exp2(asfloat(r0.yyyy)))).y;
                    r0.y = asuint((asfloat((asfloat(r0.yyyy) >= (1e-04f).xxxx) ? 0xffffffffu : 0u))).y;
                    r0.y = (r0.yyyy & (1065353216u).xxxx).y;
                    precise float4 fxo_shader_fxo_precise_11387 = asfloat(r0.yyyy) * asfloat(r0.xxxx);
                    o0.w = (fxo_shader_fxo_precise_11387).w;
                }
                else {
                    o0.w = (asfloat(r0.xxxx)).w;
                }
                precise float4 fxo_shader_fxo_precise_11567 = asfloat(r1.xyzx) * v3.xyzx;
                r0.xyz = asuint((fxo_shader_fxo_precise_11567)).xyz;
                r0.w = asuint((asuint(float4(fogAdjustBlend, asfloat((g_enableEnvMultiplier) ? 0xffffffffu : 0u), 0.0f, 0.0f).yyyy) != 0u ? float4(g_envLumMultipliers.x, g_envLumMultipliers.y, g_envLumMultipliers.z, g_envLumMultipliers.w).xxxx : (1.0f).xxxx)).w;
                precise float4 fxo_shader_fxo_precise_11933 = asfloat(r0.wwww) * asfloat(r0.xyzx);
                r1.xyz = asuint((fxo_shader_fxo_precise_11933)).xyz;
                precise float4 fxo_shader_fxo_precise_12057 = mad(asfloat(r1.xyzx), v4.wwww, v4.xyzx);
                r2.xyz = asuint((fxo_shader_fxo_precise_12057)).xyz;
                r1.w = asuint((saturate(float4(fogAdjustBlend, asfloat((g_enableEnvMultiplier) ? 0xffffffffu : 0u), 0.0f, 0.0f).xxxx))).w;
                precise float4 fxo_shader_fxo_precise_12312 = (-asfloat(r1.wwww)) + (1.0f).xxxx;
                r1.w = asuint((fxo_shader_fxo_precise_12312)).w;
                precise float4 fxo_shader_fxo_precise_12430 = mad((-asfloat(r0.xyzx)), asfloat(r0.wwww), asfloat(r2.xyzx));
                r0.xyz = asuint((fxo_shader_fxo_precise_12430)).xyz;
                precise float4 fxo_shader_fxo_precise_12579 = mad(asfloat(r1.wwww), asfloat(r0.xyzx), asfloat(r1.xyzx));
                o0.xyz = (fxo_shader_fxo_precise_12579).xyz;
            }
        }
    }
    else {
        if (fxo_selection1 == true) {
            if (fxo_selection0 == true) {
                r1.x = asuint((asuint(float4(fogAdjustBlend, asfloat((g_enableEnvMultiplier) ? 0xffffffffu : 0u), 0.0f, 0.0f).yyyy) != 0u ? float4(g_envLumMultipliers.x, g_envLumMultipliers.y, g_envLumMultipliers.z, g_envLumMultipliers.w).xxxx : (1.0f).xxxx)).x;
                precise float4 fxo_shader_fxo_precise_11438 = asfloat(r0.xxyz) * asfloat(r1.xxxx);
                r1.yzw = asuint((fxo_shader_fxo_precise_11438)).yzw;
                precise float4 fxo_shader_fxo_precise_11562 = mad(asfloat(r1.yzwy), v4.wwww, v4.xyzx);
                r2.xyz = asuint((fxo_shader_fxo_precise_11562)).xyz;
                r2.w = asuint((saturate(float4(fogAdjustBlend, asfloat((g_enableEnvMultiplier) ? 0xffffffffu : 0u), 0.0f, 0.0f).xxxx))).w;
                precise float4 fxo_shader_fxo_precise_11817 = (-asfloat(r2.wwww)) + (1.0f).xxxx;
                r2.w = asuint((fxo_shader_fxo_precise_11817)).w;
                precise float4 fxo_shader_fxo_precise_11935 = mad((-asfloat(r0.xyzx)), asfloat(r1.xxxx), asfloat(r2.xyzx));
                r0.xyz = asuint((fxo_shader_fxo_precise_11935)).xyz;
                precise float4 fxo_shader_fxo_precise_12084 = mad(asfloat(r2.wwww), asfloat(r0.xyzx), asfloat(r1.yzwy));
                o0.xyz = (fxo_shader_fxo_precise_12084).xyz;
                o0.w = (asfloat(r0.wwww)).w;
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
                r1.xyzw = asuint((phaseMap.Sample(SS_FILTER_AUTO_ADDRESS_AUTO_shared, v1.zwzz.xy).xyzw)).xyzw;
                precise float4 fxo_shader_fxo_precise_711 = asfloat(r1.yyyy) + (-0.5f).xxxx;
                r0.y = asuint((fxo_shader_fxo_precise_711)).y;
                precise float4 fxo_shader_fxo_precise_821 = asfloat(r0.yyyy) + asfloat(r0.yyyy);
                r0.y = asuint((fxo_shader_fxo_precise_821)).y;
                precise float4 fxo_shader_fxo_precise_937 = mad(float4(g_time.x, g_time.y, g_time.z, g_time.w).xxxx, float4(distortionFrequency, 0.0f, 0.0f, 0.0f).xxxx, asfloat(r0.yyyy));
                r0.y = asuint((fxo_shader_fxo_precise_937)).y;
                r0.z = asuint((floor(asfloat(r0.yyyy)))).z;
                precise float4 fxo_shader_fxo_precise_1192 = mad((-float4(distortionFrames.x, distortionFrames.y, distortionFrames.z, distortionFrames.w).xxxy), asfloat(r0.zzzz), v2.xxxy);
                r0.zw = asuint((fxo_shader_fxo_precise_1192)).zw;
                precise float4 fxo_shader_fxo_precise_1403 = asfloat(r0.zzzw) + float4(distortionFrames.x, distortionFrames.y, distortionFrames.z, distortionFrames.w).zzzw;
                r0.zw = asuint((fxo_shader_fxo_precise_1403)).zw;
                precise float4 fxo_shader_fxo_precise_1598 = asfloat(r0.yyyy) + (-0.5f).xxxx;
                r1.x = asuint((fxo_shader_fxo_precise_1598)).x;
                r1.x = asuint((floor(asfloat(r1.xxxx)))).x;
                precise float4 fxo_shader_fxo_precise_1758 = mad((-float4(distortionFrames.x, distortionFrames.y, distortionFrames.z, distortionFrames.w).xyxx), asfloat(r1.xxxx), v2.xyxx);
                r1.xy = asuint((fxo_shader_fxo_precise_1758)).xy;
                r2.xyzw = asuint((distortionMap.Sample(SS_FILTER_AUTO_ADDRESS_AUTO_shared, asfloat(r0.zwzz).xy).xyzw)).xyzw;
                precise float4 fxo_shader_fxo_precise_2082 = asfloat(r2.xxxy) + float4(0.0f, 0.0f, -0.5f, -0.5f);
                r0.zw = asuint((fxo_shader_fxo_precise_2082)).zw;
                precise float4 fxo_shader_fxo_precise_2212 = asfloat(r0.zzzw) + asfloat(r0.zzzw);
                r0.zw = asuint((fxo_shader_fxo_precise_2212)).zw;
                r1.xyzw = asuint((distortionMap.Sample(SS_FILTER_AUTO_ADDRESS_AUTO_shared, asfloat(r1.xyxx).xy).xyzw)).xyzw;
                precise float4 fxo_shader_fxo_precise_2445 = asfloat(r1.xyxx) + float4(-0.5f, -0.5f, 0.0f, 0.0f);
                r1.xy = asuint((fxo_shader_fxo_precise_2445)).xy;
                precise float4 fxo_shader_fxo_precise_2575 = asfloat(r1.xyxx) + asfloat(r1.xyxx);
                r1.xy = asuint((fxo_shader_fxo_precise_2575)).xy;
                precise float4 fxo_shader_fxo_precise_2695 = mad(asfloat(r0.yyyy), (6.283185f).xxxx, (-1.5707963f).xxxx);
                r0.y = asuint((fxo_shader_fxo_precise_2695)).y;
                r0.y = asuint((sin(asfloat(r0.yyyy)))).y;
                precise float4 fxo_shader_fxo_precise_2871 = asfloat(r0.yyyy) + (1.0f).xxxx;
                r0.y = asuint((fxo_shader_fxo_precise_2871)).y;
                precise float4 fxo_shader_fxo_precise_2984 = asfloat(r0.yyyy) * (0.5f).xxxx;
                r1.z = asuint((fxo_shader_fxo_precise_2984)).z;
                precise float4 fxo_shader_fxo_precise_3097 = mad((-asfloat(r0.yyyy)), (0.5f).xxxx, (1.0f).xxxx);
                r0.y = asuint((fxo_shader_fxo_precise_3097)).y;
                precise float4 fxo_shader_fxo_precise_3230 = asfloat(r0.yyyy) * asfloat(r1.xyxx);
                r1.xy = asuint((fxo_shader_fxo_precise_3230)).xy;
                precise float4 fxo_shader_fxo_precise_3350 = mad(asfloat(r0.zzwz), asfloat(r1.zzzz), asfloat(r1.xxyx));
                r0.yz = asuint((fxo_shader_fxo_precise_3350)).yz;
                precise float4 fxo_shader_fxo_precise_3492 = mad(asfloat(r0.yyzy), float4(distortion_UV_Speed_Amount.x, distortion_UV_Speed_Amount.y, distortion_UV_Speed_Amount.z, distortion_UV_Speed_Amount.w).zzwz, v1.xxyx);
                r0.yz = asuint((fxo_shader_fxo_precise_3492)).yz;
                r1.xyzw = asuint((diffuseMap.Sample(SS_FILTER_AUTO_ADDRESS_AUTO_shared, asfloat(r0.yzyy).xy).xyzw)).xyzw;
                precise float4 fxo_shader_fxo_precise_3850 = saturate(asfloat(r0.xxxx) + float4(alphaFadeAmountSoft.x, alphaFadeAmountSoft.y, alphaFadeAmountSoft.z, alphaFadeAmountSoft.w).xxxx);
                r0.x = asuint((fxo_shader_fxo_precise_3850)).x;
                precise float4 fxo_shader_fxo_precise_4065 = asfloat(r0.xxxx) * v3.wwww;
                r0.x = asuint((fxo_shader_fxo_precise_4065)).x;
                precise float4 fxo_shader_fxo_precise_4174 = asfloat(r1.wwww) * asfloat(r0.xxxx);
                r0.x = asuint((fxo_shader_fxo_precise_4174)).x;
                r0.z = asuint((asfloat((asint(float4(asfloat((g_enableVisTunnel) ? 0xffffffffu : 0u), overTerrainHeight, 0.0f, 0.0f).xxxx) != asint((0.0f).xxxx)) ? 0xffffffffu : 0u))).z;
                r0.w = asuint((asfloat((asint(float4(g_visTunnelObjectsParams.opacityPower, g_visTunnelObjectsParams.maxAspectRatio, g_visTunnelObjectsParams.minimumFade, asfloat(g_visTunnelObjectsParams.enabled)).wwww) != asint((0.0f).xxxx)) ? 0xffffffffu : 0u))).w;
                r0.z = (r0.wwww & r0.zzzz).z;
                if (asuint((asfloat(r0.zzzz)).x) != 0u) {
                    precise float4 fxo_shader_fxo_precise_4803 = v5.xyzx + (-float4(g_lodCameraPos.x, g_lodCameraPos.y, g_lodCameraPos.z, g_lodCameraPos.w).xyzx);
                    r1.xyz = asuint((fxo_shader_fxo_precise_4803)).xyz;
                    r0.z = asuint((dot(asfloat(r1.xyzx).xyz, asfloat(r1.xyzx).xyz).xxxx)).z;
                    r0.z = asuint((sqrt(asfloat(r0.zzzz)))).z;
                    precise float4 fxo_shader_fxo_precise_5126 = asfloat(r0.zzzz) * float4(g_lodCameraPos.x, g_lodCameraPos.y, g_lodCameraPos.z, g_lodCameraPos.w).wwww;
                    r0.z = asuint((fxo_shader_fxo_precise_5126)).z;
                    precise float4 fxo_shader_fxo_precise_5319 = saturate(asfloat(r0.zzzz) / float4(g_visTunnelObjectsParams.workingDistance, g_visTunnelObjectsParams.screenSpaceFactor, g_visTunnelObjectsParams.nearConeRadius, g_visTunnelObjectsParams.farConeRadius).xxxx);
                    r0.z = asuint((fxo_shader_fxo_precise_5319)).z;
                    precise float4 fxo_shader_fxo_precise_5617 = float4(g_screen.x, g_screen.y, g_screen.z, g_screen.w).wwww * float4(g_screen.x, g_screen.y, g_screen.z, g_screen.w).xxxx;
                    r0.w = asuint((fxo_shader_fxo_precise_5617)).w;
                    precise float4 fxo_shader_fxo_precise_5829 = v0.xyxx * float4(g_screen.x, g_screen.y, g_screen.z, g_screen.w).zwzz;
                    r1.xy = asuint((fxo_shader_fxo_precise_5829)).xy;
                    precise float4 fxo_shader_fxo_precise_5991 = asfloat(r1.xyxx) / float4(g_DRRParams.x, g_DRRParams.y, g_DRRParams.z, g_DRRParams.w).xyxx;
                    r1.xy = asuint((fxo_shader_fxo_precise_5991)).xy;
                    precise float4 fxo_shader_fxo_precise_6174 = asfloat(r1.xyxx) + float4(-0.5f, -0.5f, 0.0f, 0.0f);
                    r1.xy = asuint((fxo_shader_fxo_precise_6174)).xy;
                    precise float4 fxo_shader_fxo_precise_6316 = (-asfloat(r0.zzzz)) + (1.0f).xxxx;
                    r1.z = asuint((fxo_shader_fxo_precise_6316)).z;
                    r1.z = asuint((log2(asfloat(r1.zzzz)))).z;
                    precise float4 fxo_shader_fxo_precise_6491 = asfloat(r1.zzzz) * float4(g_visTunnelObjectsParams.opacityPower, g_visTunnelObjectsParams.maxAspectRatio, g_visTunnelObjectsParams.minimumFade, asfloat(g_visTunnelObjectsParams.enabled)).xxxx;
                    r1.z = asuint((fxo_shader_fxo_precise_6491)).z;
                    r1.z = asuint((exp2(asfloat(r1.zzzz)))).z;
                    precise float4 fxo_shader_fxo_precise_6824 = mad(asfloat(r1.zzzz), float4(g_visTunnelObjectsParams.workingDistance, g_visTunnelObjectsParams.screenSpaceFactor, g_visTunnelObjectsParams.nearConeRadius, g_visTunnelObjectsParams.farConeRadius).zzzz, float4(g_visTunnelObjectsParams.workingDistance, g_visTunnelObjectsParams.screenSpaceFactor, g_visTunnelObjectsParams.nearConeRadius, g_visTunnelObjectsParams.farConeRadius).wwww);
                    r1.z = asuint((fxo_shader_fxo_precise_6824)).z;
                    precise float4 fxo_shader_fxo_precise_7296 = asfloat(r1.xxyx) / asfloat(r1.zzzz);
                    r1.yz = asuint((fxo_shader_fxo_precise_7296)).yz;
                    r0.w = asuint((min(asfloat(r0.wwww), float4(g_visTunnelObjectsParams.opacityPower, g_visTunnelObjectsParams.maxAspectRatio, g_visTunnelObjectsParams.minimumFade, asfloat(g_visTunnelObjectsParams.enabled)).yyyy))).w;
                    precise float4 fxo_shader_fxo_precise_7648 = asfloat(r0.wwww) * asfloat(r1.yyyy);
                    r1.x = asuint((fxo_shader_fxo_precise_7648)).x;
                    precise float4 fxo_shader_fxo_precise_7774 = asfloat(r1.xzxx) + float4(0.5f, 0.5f, 0.0f, 0.0f);
                    r1.xy = asuint((fxo_shader_fxo_precise_7774)).xy;
                    r1.xyzw = asuint((tex2D(g_visTunnelObjectsSampler, asfloat(r1.xyxx).xy).xyzw)).xyzw;
                    r0.w = asuint((log2(asfloat(r1.wwww)))).w;
                    precise float4 fxo_shader_fxo_precise_8060 = asfloat(r0.wwww) * float4(g_visTunnelObjectsParams.workingDistance, g_visTunnelObjectsParams.screenSpaceFactor, g_visTunnelObjectsParams.nearConeRadius, g_visTunnelObjectsParams.farConeRadius).yyyy;
                    r0.w = asuint((fxo_shader_fxo_precise_8060)).w;
                    r0.w = asuint((exp2(asfloat(r0.wwww)))).w;
                    r0.w = asuint((min(asfloat(r0.wwww), (1.0f).xxxx))).w;
                    r1.x = asuint((max(float4(g_visTunnelObjectsParams.opacityPower, g_visTunnelObjectsParams.maxAspectRatio, g_visTunnelObjectsParams.minimumFade, asfloat(g_visTunnelObjectsParams.enabled)).zzzz, (0.1f).xxxx))).x;
                    r0.w = asuint((max(asfloat(r0.wwww), asfloat(r1.xxxx)))).w;
                    r0.z = asuint((max(asfloat(r0.zzzz), asfloat(r0.wwww)))).z;
                    precise float4 fxo_shader_fxo_precise_8817 = float4(g_time.x, g_time.y, g_time.z, g_time.w).zzzz * float4(g_TAAParams2.x, g_TAAParams2.y, g_TAAParams2.z, g_TAAParams2.w).yyyy;
                    r0.w = asuint((fxo_shader_fxo_precise_8817)).w;
                    r1.x = asuint((asfloat(uint4(asfloat(r0.wwww))))).x;
                    r1.x = (r1.xxxx & (3u).xxxx).x;
                    r1.y = asuint((dot(fxo_icb_13[asuint((asfloat(r1.xxxx)).x)].xyxx.xy, v0.xyxx.xy).xxxx)).y;
                    r1.x = asuint((dot(fxo_icb_13[asuint((asfloat(r1.xxxx)).x)].zxzz.xy, v0.xyxx.xy).xxxx)).x;
                    precise float4 fxo_shader_fxo_precise_9336 = asfloat(r1.xxxx) * (0.5698403f).xxxx;
                    r1.x = asuint((fxo_shader_fxo_precise_9336)).x;
                    precise float4 fxo_shader_fxo_precise_9457 = mad(asfloat(r1.yyyy), (0.7548777f).xxxx, asfloat(r1.xxxx));
                    r1.x = asuint((fxo_shader_fxo_precise_9457)).x;
                    precise float4 fxo_shader_fxo_precise_9600 = mad(asfloat(r0.wwww), (0.41421357f).xxxx, asfloat(r1.xxxx));
                    r0.w = asuint((fxo_shader_fxo_precise_9600)).w;
                    r0.w = asuint((frac(asfloat(r0.wwww)))).w;
                    precise float4 fxo_shader_fxo_precise_9794 = (-asfloat(r0.wwww)) + asfloat(r0.zzzz);
                    r0.z = asuint((fxo_shader_fxo_precise_9794)).z;
                    r0.z = asuint((log2(asfloat(r0.zzzz)))).z;
                    precise float4 fxo_shader_fxo_precise_9974 = asfloat(r0.zzzz) * float4(g_visibilityTunnelCompensation, selfIllumLight.x, selfIllumLight.y, selfIllumLight.z).xxxx;
                    r0.z = asuint((fxo_shader_fxo_precise_9974)).z;
                    r0.z = asuint((exp2(asfloat(r0.zzzz)))).z;
                    r0.z = asuint((asfloat((asfloat(r0.zzzz) >= (1e-04f).xxxx) ? 0xffffffffu : 0u))).z;
                    r0.z = (r0.zzzz & (1065353216u).xxxx).z;
                    precise float4 fxo_shader_fxo_precise_10371 = asfloat(r0.zzzz) * asfloat(r0.xxxx);
                    r0.x = asuint((fxo_shader_fxo_precise_10371)).x;
                }
                r0.y = asuint(((0.5f).xxxx)).y;
                r0.xyzw = asuint((tex2D(gradientMapSampler, asfloat(r0.xyxx).xy).xyzw)).xyzw;
                precise float4 fxo_shader_fxo_precise_10623 = asfloat(r0.xyzx) * v3.xyzx;
                r0.xyz = asuint((fxo_shader_fxo_precise_10623)).xyz;
                r1.x = asuint((asuint(float4(fogAdjustBlend, asfloat((g_enableEnvMultiplier) ? 0xffffffffu : 0u), 0.0f, 0.0f).yyyy) != 0u ? float4(g_envLumMultipliers.x, g_envLumMultipliers.y, g_envLumMultipliers.z, g_envLumMultipliers.w).xxxx : (1.0f).xxxx)).x;
                precise float4 fxo_shader_fxo_precise_10989 = asfloat(r0.xxyz) * asfloat(r1.xxxx);
                r1.yzw = asuint((fxo_shader_fxo_precise_10989)).yzw;
                precise float4 fxo_shader_fxo_precise_11113 = mad(asfloat(r1.yzwy), v4.wwww, v4.xyzx);
                r2.xyz = asuint((fxo_shader_fxo_precise_11113)).xyz;
                r2.w = asuint((saturate(float4(fogAdjustBlend, asfloat((g_enableEnvMultiplier) ? 0xffffffffu : 0u), 0.0f, 0.0f).xxxx))).w;
                precise float4 fxo_shader_fxo_precise_11368 = (-asfloat(r2.wwww)) + (1.0f).xxxx;
                r2.w = asuint((fxo_shader_fxo_precise_11368)).w;
                precise float4 fxo_shader_fxo_precise_11486 = mad((-asfloat(r0.xyzx)), asfloat(r1.xxxx), asfloat(r2.xyzx));
                r0.xyz = asuint((fxo_shader_fxo_precise_11486)).xyz;
                precise float4 fxo_shader_fxo_precise_11635 = mad(asfloat(r2.wwww), asfloat(r0.xyzx), asfloat(r1.yzwy));
                o0.xyz = (fxo_shader_fxo_precise_11635).xyz;
                o0.w = (asfloat(r0.wwww)).w;
            }
        }
        else {
            if (fxo_selection0 == true) {
                precise float4 fxo_shader_fxo_precise_11134 = asfloat(r0.yzwy) * v3.xyzx;
                r0.xyz = asuint((fxo_shader_fxo_precise_11134)).xyz;
                precise float4 fxo_shader_fxo_precise_11249 = asfloat(r2.xyzx) * asfloat(r0.xyzx);
                r0.xyz = asuint((fxo_shader_fxo_precise_11249)).xyz;
                r0.w = asuint((asuint(float4(fogAdjustBlend, asfloat((g_enableEnvMultiplier) ? 0xffffffffu : 0u), 0.0f, 0.0f).yyyy) != 0u ? float4(g_envLumMultipliers.x, g_envLumMultipliers.y, g_envLumMultipliers.z, g_envLumMultipliers.w).xxxx : (1.0f).xxxx)).w;
                precise float4 fxo_shader_fxo_precise_11624 = asfloat(r0.wwww) * asfloat(r0.xyzx);
                r1.xyz = asuint((fxo_shader_fxo_precise_11624)).xyz;
                precise float4 fxo_shader_fxo_precise_11748 = mad(asfloat(r1.xyzx), v4.wwww, v4.xyzx);
                r2.xyz = asuint((fxo_shader_fxo_precise_11748)).xyz;
                r1.w = asuint((saturate(float4(fogAdjustBlend, asfloat((g_enableEnvMultiplier) ? 0xffffffffu : 0u), 0.0f, 0.0f).xxxx))).w;
                precise float4 fxo_shader_fxo_precise_12003 = (-asfloat(r1.wwww)) + (1.0f).xxxx;
                r1.w = asuint((fxo_shader_fxo_precise_12003)).w;
                precise float4 fxo_shader_fxo_precise_12121 = mad((-asfloat(r0.xyzx)), asfloat(r0.wwww), asfloat(r2.xyzx));
                r0.xyz = asuint((fxo_shader_fxo_precise_12121)).xyz;
                precise float4 fxo_shader_fxo_precise_12270 = mad(asfloat(r1.wwww), asfloat(r0.xyzx), asfloat(r1.xyzx));
                o0.xyz = (fxo_shader_fxo_precise_12270).xyz;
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
                r1.xyzw = asuint((phaseMap.Sample(SS_FILTER_AUTO_ADDRESS_AUTO_shared, v1.zwzz.xy).xyzw)).xyzw;
                precise float4 fxo_shader_fxo_precise_711 = asfloat(r1.yyyy) + (-0.5f).xxxx;
                r0.y = asuint((fxo_shader_fxo_precise_711)).y;
                precise float4 fxo_shader_fxo_precise_821 = asfloat(r0.yyyy) + asfloat(r0.yyyy);
                r0.y = asuint((fxo_shader_fxo_precise_821)).y;
                precise float4 fxo_shader_fxo_precise_937 = mad(float4(g_time.x, g_time.y, g_time.z, g_time.w).xxxx, float4(distortionFrequency, 0.0f, 0.0f, 0.0f).xxxx, asfloat(r0.yyyy));
                r0.y = asuint((fxo_shader_fxo_precise_937)).y;
                r0.z = asuint((floor(asfloat(r0.yyyy)))).z;
                precise float4 fxo_shader_fxo_precise_1192 = mad((-float4(distortionFrames.x, distortionFrames.y, distortionFrames.z, distortionFrames.w).xxxy), asfloat(r0.zzzz), v2.xxxy);
                r0.zw = asuint((fxo_shader_fxo_precise_1192)).zw;
                precise float4 fxo_shader_fxo_precise_1403 = asfloat(r0.zzzw) + float4(distortionFrames.x, distortionFrames.y, distortionFrames.z, distortionFrames.w).zzzw;
                r0.zw = asuint((fxo_shader_fxo_precise_1403)).zw;
                precise float4 fxo_shader_fxo_precise_1598 = asfloat(r0.yyyy) + (-0.5f).xxxx;
                r1.x = asuint((fxo_shader_fxo_precise_1598)).x;
                r1.x = asuint((floor(asfloat(r1.xxxx)))).x;
                precise float4 fxo_shader_fxo_precise_1758 = mad((-float4(distortionFrames.x, distortionFrames.y, distortionFrames.z, distortionFrames.w).xyxx), asfloat(r1.xxxx), v2.xyxx);
                r1.xy = asuint((fxo_shader_fxo_precise_1758)).xy;
                r2.xyzw = asuint((distortionMap.Sample(SS_FILTER_AUTO_ADDRESS_AUTO_shared, asfloat(r0.zwzz).xy).xyzw)).xyzw;
                precise float4 fxo_shader_fxo_precise_2082 = asfloat(r2.xxxy) + float4(0.0f, 0.0f, -0.5f, -0.5f);
                r0.zw = asuint((fxo_shader_fxo_precise_2082)).zw;
                precise float4 fxo_shader_fxo_precise_2212 = asfloat(r0.zzzw) + asfloat(r0.zzzw);
                r0.zw = asuint((fxo_shader_fxo_precise_2212)).zw;
                r1.xyzw = asuint((distortionMap.Sample(SS_FILTER_AUTO_ADDRESS_AUTO_shared, asfloat(r1.xyxx).xy).xyzw)).xyzw;
                precise float4 fxo_shader_fxo_precise_2445 = asfloat(r1.xyxx) + float4(-0.5f, -0.5f, 0.0f, 0.0f);
                r1.xy = asuint((fxo_shader_fxo_precise_2445)).xy;
                precise float4 fxo_shader_fxo_precise_2575 = asfloat(r1.xyxx) + asfloat(r1.xyxx);
                r1.xy = asuint((fxo_shader_fxo_precise_2575)).xy;
                precise float4 fxo_shader_fxo_precise_2695 = mad(asfloat(r0.yyyy), (6.283185f).xxxx, (-1.5707963f).xxxx);
                r0.y = asuint((fxo_shader_fxo_precise_2695)).y;
                r0.y = asuint((sin(asfloat(r0.yyyy)))).y;
                precise float4 fxo_shader_fxo_precise_2871 = asfloat(r0.yyyy) + (1.0f).xxxx;
                r0.y = asuint((fxo_shader_fxo_precise_2871)).y;
                precise float4 fxo_shader_fxo_precise_2984 = asfloat(r0.yyyy) * (0.5f).xxxx;
                r1.z = asuint((fxo_shader_fxo_precise_2984)).z;
                precise float4 fxo_shader_fxo_precise_3097 = mad((-asfloat(r0.yyyy)), (0.5f).xxxx, (1.0f).xxxx);
                r0.y = asuint((fxo_shader_fxo_precise_3097)).y;
                precise float4 fxo_shader_fxo_precise_3230 = asfloat(r0.yyyy) * asfloat(r1.xyxx);
                r1.xy = asuint((fxo_shader_fxo_precise_3230)).xy;
                precise float4 fxo_shader_fxo_precise_3350 = mad(asfloat(r0.zzwz), asfloat(r1.zzzz), asfloat(r1.xxyx));
                r0.yz = asuint((fxo_shader_fxo_precise_3350)).yz;
                precise float4 fxo_shader_fxo_precise_3492 = mad(asfloat(r0.yyzy), float4(distortion_UV_Speed_Amount.x, distortion_UV_Speed_Amount.y, distortion_UV_Speed_Amount.z, distortion_UV_Speed_Amount.w).zzwz, v1.xxyx);
                r0.yz = asuint((fxo_shader_fxo_precise_3492)).yz;
                r1.xyzw = asuint((diffuseMap.Sample(SS_FILTER_AUTO_ADDRESS_AUTO_shared, asfloat(r0.yzyy).xy).xyzw)).xyzw;
                r0.yzw = asuint((log2(asfloat(r1.xxyz)))).yzw;
                precise float4 fxo_shader_fxo_precise_3901 = asfloat(r0.yyzw) * float4(g_gammaCorrection.x, g_gammaCorrection.y, g_gammaCorrection.z, g_gammaCorrection.w).xxxx;
                r0.yzw = asuint((fxo_shader_fxo_precise_3901)).yzw;
                r0.yzw = asuint((exp2(asfloat(r0.yyzw)))).yzw;
                precise float4 fxo_shader_fxo_precise_4153 = saturate(asfloat(r0.xxxx) + float4(alphaFadeAmountSoft.x, alphaFadeAmountSoft.y, alphaFadeAmountSoft.z, alphaFadeAmountSoft.w).xxxx);
                r0.x = asuint((fxo_shader_fxo_precise_4153)).x;
                precise float4 fxo_shader_fxo_precise_4368 = asfloat(r0.xxxx) * v3.wwww;
                r0.x = asuint((fxo_shader_fxo_precise_4368)).x;
                precise float4 fxo_shader_fxo_precise_4477 = asfloat(r1.wwww) * asfloat(r0.xxxx);
                r0.x = asuint((fxo_shader_fxo_precise_4477)).x;
                r1.x = asuint((asfloat((asint(float4(asfloat((g_enableVisTunnel) ? 0xffffffffu : 0u), overTerrainHeight, 0.0f, 0.0f).xxxx) != asint((0.0f).xxxx)) ? 0xffffffffu : 0u))).x;
                r1.y = asuint((asfloat((asint(float4(g_visTunnelObjectsParams.opacityPower, g_visTunnelObjectsParams.maxAspectRatio, g_visTunnelObjectsParams.minimumFade, asfloat(g_visTunnelObjectsParams.enabled)).wwww) != asint((0.0f).xxxx)) ? 0xffffffffu : 0u))).y;
                r1.x = (r1.yyyy & r1.xxxx).x;
                if (asuint((asfloat(r1.xxxx)).x) != 0u) {
                    precise float4 fxo_shader_fxo_precise_5106 = v5.xyzx + (-float4(g_lodCameraPos.x, g_lodCameraPos.y, g_lodCameraPos.z, g_lodCameraPos.w).xyzx);
                    r1.xyz = asuint((fxo_shader_fxo_precise_5106)).xyz;
                    r1.x = asuint((dot(asfloat(r1.xyzx).xyz, asfloat(r1.xyzx).xyz).xxxx)).x;
                    r1.x = asuint((sqrt(asfloat(r1.xxxx)))).x;
                    precise float4 fxo_shader_fxo_precise_5429 = asfloat(r1.xxxx) * float4(g_lodCameraPos.x, g_lodCameraPos.y, g_lodCameraPos.z, g_lodCameraPos.w).wwww;
                    r1.x = asuint((fxo_shader_fxo_precise_5429)).x;
                    precise float4 fxo_shader_fxo_precise_5622 = saturate(asfloat(r1.xxxx) / float4(g_visTunnelObjectsParams.workingDistance, g_visTunnelObjectsParams.screenSpaceFactor, g_visTunnelObjectsParams.nearConeRadius, g_visTunnelObjectsParams.farConeRadius).xxxx);
                    r1.x = asuint((fxo_shader_fxo_precise_5622)).x;
                    precise float4 fxo_shader_fxo_precise_5920 = float4(g_screen.x, g_screen.y, g_screen.z, g_screen.w).wwww * float4(g_screen.x, g_screen.y, g_screen.z, g_screen.w).xxxx;
                    r1.y = asuint((fxo_shader_fxo_precise_5920)).y;
                    precise float4 fxo_shader_fxo_precise_6132 = v0.xxxy * float4(g_screen.x, g_screen.y, g_screen.z, g_screen.w).zzzw;
                    r1.zw = asuint((fxo_shader_fxo_precise_6132)).zw;
                    precise float4 fxo_shader_fxo_precise_6294 = asfloat(r1.zzzw) / float4(g_DRRParams.x, g_DRRParams.y, g_DRRParams.z, g_DRRParams.w).xxxy;
                    r1.zw = asuint((fxo_shader_fxo_precise_6294)).zw;
                    precise float4 fxo_shader_fxo_precise_6477 = asfloat(r1.zzzw) + float4(0.0f, 0.0f, -0.5f, -0.5f);
                    r1.zw = asuint((fxo_shader_fxo_precise_6477)).zw;
                    precise float4 fxo_shader_fxo_precise_6619 = (-asfloat(r1.xxxx)) + (1.0f).xxxx;
                    r2.x = asuint((fxo_shader_fxo_precise_6619)).x;
                    r2.x = asuint((log2(asfloat(r2.xxxx)))).x;
                    precise float4 fxo_shader_fxo_precise_6794 = asfloat(r2.xxxx) * float4(g_visTunnelObjectsParams.opacityPower, g_visTunnelObjectsParams.maxAspectRatio, g_visTunnelObjectsParams.minimumFade, asfloat(g_visTunnelObjectsParams.enabled)).xxxx;
                    r2.x = asuint((fxo_shader_fxo_precise_6794)).x;
                    r2.x = asuint((exp2(asfloat(r2.xxxx)))).x;
                    precise float4 fxo_shader_fxo_precise_7127 = mad(asfloat(r2.xxxx), float4(g_visTunnelObjectsParams.workingDistance, g_visTunnelObjectsParams.screenSpaceFactor, g_visTunnelObjectsParams.nearConeRadius, g_visTunnelObjectsParams.farConeRadius).zzzz, float4(g_visTunnelObjectsParams.workingDistance, g_visTunnelObjectsParams.screenSpaceFactor, g_visTunnelObjectsParams.nearConeRadius, g_visTunnelObjectsParams.farConeRadius).wwww);
                    r2.x = asuint((fxo_shader_fxo_precise_7127)).x;
                    precise float4 fxo_shader_fxo_precise_7599 = asfloat(r1.zzwz) / asfloat(r2.xxxx);
                    r2.yz = asuint((fxo_shader_fxo_precise_7599)).yz;
                    r1.y = asuint((min(asfloat(r1.yyyy), float4(g_visTunnelObjectsParams.opacityPower, g_visTunnelObjectsParams.maxAspectRatio, g_visTunnelObjectsParams.minimumFade, asfloat(g_visTunnelObjectsParams.enabled)).yyyy))).y;
                    precise float4 fxo_shader_fxo_precise_7951 = asfloat(r1.yyyy) * asfloat(r2.yyyy);
                    r2.x = asuint((fxo_shader_fxo_precise_7951)).x;
                    precise float4 fxo_shader_fxo_precise_8077 = asfloat(r2.xxzx) + float4(0.0f, 0.5f, 0.5f, 0.0f);
                    r1.yz = asuint((fxo_shader_fxo_precise_8077)).yz;
                    r2.xyzw = asuint((tex2D(g_visTunnelObjectsSampler, asfloat(r1.yzyy).xy).xyzw)).xyzw;
                    r1.y = asuint((log2(asfloat(r2.wwww)))).y;
                    precise float4 fxo_shader_fxo_precise_8363 = asfloat(r1.yyyy) * float4(g_visTunnelObjectsParams.workingDistance, g_visTunnelObjectsParams.screenSpaceFactor, g_visTunnelObjectsParams.nearConeRadius, g_visTunnelObjectsParams.farConeRadius).yyyy;
                    r1.y = asuint((fxo_shader_fxo_precise_8363)).y;
                    r1.y = asuint((exp2(asfloat(r1.yyyy)))).y;
                    r1.y = asuint((min(asfloat(r1.yyyy), (1.0f).xxxx))).y;
                    r1.z = asuint((max(float4(g_visTunnelObjectsParams.opacityPower, g_visTunnelObjectsParams.maxAspectRatio, g_visTunnelObjectsParams.minimumFade, asfloat(g_visTunnelObjectsParams.enabled)).zzzz, (0.1f).xxxx))).z;
                    r1.y = asuint((max(asfloat(r1.zzzz), asfloat(r1.yyyy)))).y;
                    r1.x = asuint((max(asfloat(r1.xxxx), asfloat(r1.yyyy)))).x;
                    precise float4 fxo_shader_fxo_precise_9120 = float4(g_time.x, g_time.y, g_time.z, g_time.w).zzzz * float4(g_TAAParams2.x, g_TAAParams2.y, g_TAAParams2.z, g_TAAParams2.w).yyyy;
                    r1.y = asuint((fxo_shader_fxo_precise_9120)).y;
                    r1.z = asuint((asfloat(uint4(asfloat(r1.yyyy))))).z;
                    r1.z = (r1.zzzz & (3u).xxxx).z;
                    r1.w = asuint((dot(fxo_icb_15[asuint((asfloat(r1.zzzz)).x)].xyxx.xy, v0.xyxx.xy).xxxx)).w;
                    r1.z = asuint((dot(fxo_icb_15[asuint((asfloat(r1.zzzz)).x)].zxzz.xy, v0.xyxx.xy).xxxx)).z;
                    precise float4 fxo_shader_fxo_precise_9639 = asfloat(r1.zzzz) * (0.5698403f).xxxx;
                    r1.z = asuint((fxo_shader_fxo_precise_9639)).z;
                    precise float4 fxo_shader_fxo_precise_9760 = mad(asfloat(r1.wwww), (0.7548777f).xxxx, asfloat(r1.zzzz));
                    r1.z = asuint((fxo_shader_fxo_precise_9760)).z;
                    precise float4 fxo_shader_fxo_precise_9903 = mad(asfloat(r1.yyyy), (0.41421357f).xxxx, asfloat(r1.zzzz));
                    r1.y = asuint((fxo_shader_fxo_precise_9903)).y;
                    r1.y = asuint((frac(asfloat(r1.yyyy)))).y;
                    precise float4 fxo_shader_fxo_precise_10097 = (-asfloat(r1.yyyy)) + asfloat(r1.xxxx);
                    r1.x = asuint((fxo_shader_fxo_precise_10097)).x;
                    r1.x = asuint((log2(asfloat(r1.xxxx)))).x;
                    precise float4 fxo_shader_fxo_precise_10279 = asfloat(r1.xxxx) * float4(g_visibilityTunnelCompensation, selfIllumLight.x, selfIllumLight.y, selfIllumLight.z).xxxx;
                    r1.x = asuint((fxo_shader_fxo_precise_10279)).x;
                    r1.x = asuint((exp2(asfloat(r1.xxxx)))).x;
                    r1.x = asuint((asfloat((asfloat(r1.xxxx) >= (1e-04f).xxxx) ? 0xffffffffu : 0u))).x;
                    r1.x = (r1.xxxx & (1065353216u).xxxx).x;
                    precise float4 fxo_shader_fxo_precise_10678 = asfloat(r0.xxxx) * asfloat(r1.xxxx);
                    o0.w = (fxo_shader_fxo_precise_10678).w;
                }
                else {
                    o0.w = (asfloat(r0.xxxx)).w;
                }
                precise float4 fxo_shader_fxo_precise_10858 = asfloat(r0.yzwy) * v3.xyzx;
                r0.xyz = asuint((fxo_shader_fxo_precise_10858)).xyz;
                r0.w = asuint((asuint(float4(fogAdjustBlend, asfloat((g_enableEnvMultiplier) ? 0xffffffffu : 0u), 0.0f, 0.0f).yyyy) != 0u ? float4(g_envLumMultipliers.x, g_envLumMultipliers.y, g_envLumMultipliers.z, g_envLumMultipliers.w).xxxx : (1.0f).xxxx)).w;
                precise float4 fxo_shader_fxo_precise_11224 = asfloat(r0.wwww) * asfloat(r0.xyzx);
                r1.xyz = asuint((fxo_shader_fxo_precise_11224)).xyz;
                precise float4 fxo_shader_fxo_precise_11348 = mad(asfloat(r1.xyzx), v4.wwww, v4.xyzx);
                r2.xyz = asuint((fxo_shader_fxo_precise_11348)).xyz;
                r1.w = asuint((saturate(float4(fogAdjustBlend, asfloat((g_enableEnvMultiplier) ? 0xffffffffu : 0u), 0.0f, 0.0f).xxxx))).w;
                precise float4 fxo_shader_fxo_precise_11603 = (-asfloat(r1.wwww)) + (1.0f).xxxx;
                r1.w = asuint((fxo_shader_fxo_precise_11603)).w;
                precise float4 fxo_shader_fxo_precise_11721 = mad((-asfloat(r0.xyzx)), asfloat(r0.wwww), asfloat(r2.xyzx));
                r0.xyz = asuint((fxo_shader_fxo_precise_11721)).xyz;
                precise float4 fxo_shader_fxo_precise_11870 = mad(asfloat(r1.wwww), asfloat(r0.xyzx), asfloat(r1.xyzx));
                o0.xyz = (fxo_shader_fxo_precise_11870).xyz;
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

