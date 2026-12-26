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

// --- loose global constants ($Globals) ---
float2 g_FSQuadTCAdjust;
bool dynamicObject < bool exposed = true; string name = "Dynamic Object"; string desc = "Whether this material should be treated as part of a dynamic object or not"; string groupName = "Material Settings.Params"; >;
bool applyOverlay < string name = "Apply overlay material"; string groupName = "Material Settings.Params"; >;
float4x4 g_world : World;
float4x4 g_prevWorld : PrevWorld;
float4x4 g_instancingStream[16] : InstancingStream;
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
float4 FreshnelColor < bool exposed = true; string name = "Freshnel Color"; string desc = "Changes the color of the polygon depending on the angle between the polygon normal and the camera direction.
If the direction of the camera and the normals coincide, then there is no touch-up.
If the angle between the rosette and the normal is 90 degrees, then the tint is maximum."; string groupName = "Volumetric Settings.Alpha Freshnel"; string control = "ColorPicker"; string alphaMode = "None"; > = float4(1.0, 1.0, 1.0, 1.0);
float4 alphaFadeAmountFresnel < bool exposed = true; string xName = "Fade Min Alpha"; string zName = "Falloff"; string zDesc = "Switching linearity Alpha Freshnel.
The degree of change of a linear function.
if = 1.0 then linear transition.

if > 1.0 then long decline. The polygon is visible from a high angle.

if < 1.0 then short decline. The polygon is visible at an angle."; string wName = "Offset"; string xGroupName = "Volumetric Settings.Other"; string zwGroupName = "Volumetric Settings.Alpha Freshnel"; > = float4(1.0, 0.0, 1.0, 0.0);
float softFactor < bool exposed = true; string name = "Soft Factor"; string groupName = "Volumetric Settings.Other"; > = 1.0;
float fadeMinDistance < bool exposed = true; string name = "Fade Min Distance"; string groupName = "Volumetric Settings.Other"; > = 0.01;
float fadeMaxDistance < bool exposed = true; string name = "Fade Max Distance"; string groupName = "Volumetric Settings.Other"; > = 1.0;
float4 opacity_UV_Distortion_Amount < bool exposed = true; string xyName = "Distortion Amount"; string xyDesc = "Impact of Distortion Map on Opacity Map. 
The Distortion Map texture distorts the UV coordinates. And as a result, it shift
the pixels in accordance with the direction from the Distortion Map texture, and 
the distance specified in this parameter. Distance in UV coordinates. 2 values 
are used distortion on each axis. Vertical and horizontal."; string groupName = "Volumetric Settings.Opacity Map"; >;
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
selection bool gradientMapEnable < bool exposed = true; string name = "Use Gradient Map"; string desc = "Enable the use of gradient mapping. 
For gradient mapping, the alpha channel of the Diffuse Map is used. 
If Gradient map is used, RGB - Diffuse Map channels are not used."; string groupName = "Volumetric Settings.Gradient Map"; > = false : [true, false];
selection bool enableLighting < bool exposed = true; string name = "Enable Lighting"; string desc = "Enable lighting for smoke, sand, etc."; string groupName = "Volumetric Settings.Lighting"; > = false : [true, false];
selection bool g_useTime < bool exposed = true; string name = "Use Time"; string desc = "On/Off scrolling animation in the shader for: 
Opacity Map, Diffuse Map, Distortion Map, Animation Map.
If Use Time is enabled, the texture is animated in the shader. 
If not, then this parameter sets the texture offset, and it can be animated in the sequence."; string groupName = "Volumetric Settings.Other"; > = true : [true, false];
selection bool alphaFreshnelEnable < bool exposed = true; string name = "Use Alpha Freshnel"; string desc = "Enable Alpha Freshnel.
Changes the transparency and color of a polygon, depending on the angle between the 
polygon normal and the camera direction. Needed to hide the polygon, if we see it 
from the end. And also other effects. The polygon's transparency and color change
according to the gradient map and the angle between the normal and the camera."; string groupName = "Volumetric Settings.Alpha Freshnel"; > = false : [true, false];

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

VS_OUTPUT fxo_entry0(VS_INPUT input, uniform bool AlphaFreshnelEnable, uniform bool EnableLighting,
    uniform bool UseTime)
{
    VS_OUTPUT output;
    float3 transformed = mul(float4(input.position0.xyz, 1.0), g_world).xyz;
    float4 transformed2 = mul(float4(transformed, 1.0), g_viewProjMat);
    float2 value3;
    if (UseTime)
    {
        value3 = g_time.x * distortion_UV_Speed_Amount.xy;
    }
    else
    {
        value3 = distortion_UV_Speed_Amount.xy;
    }
    float2 value4;
    if (UseTime)
    {
        value4 = phase_UV_Speed_Scale.xy * g_time.x;
    }
    else
    {
        value4 = phase_UV_Speed_Scale.xy;
    }
    float2 value5;
    if (UseTime)
    {
        value5 = opacity_UV_Speed_Scale.xy * g_time.x;
    }
    else
    {
        value5 = opacity_UV_Speed_Scale.xy;
    }
    float2 value6;
    if (UseTime)
    {
        value6 = g_time.x * diffuseUVSpeedAlphaOffset.xy;
    }
    else
    {
        value6 = diffuseUVSpeedAlphaOffset.xy;
    }
    float4 factor = saturate((transformed.xzxz - g_fogParams.m_innerBB) * g_fogParams.m_outerBB);
    float2 value10 = max(factor.yw, factor.xz);
    float value11 = 0.0 != g_fogParams.m_colorEdgeFog.w
        ? saturate((g_fogParams.m_scatterStartEnabled.z - transformed.y * 0.001) * g_fogParams.m_scatterStartEnabled.w)
        * max(value10.y, value10.x) : 0.0;
    float3 sum = transformed - g_cameraPos.xyz;
    float dotProduct = dot(sum, sum);
    float product1 = (0.001 < abs(sum.y) ? sum.y : 0.001) * g_fogParams.m_densityHeightFalloffDistance.y;
    float ratio = (1.0 - exp2(-product1)) * g_fogParamsView.x / product1;
    float product2 = dotProduct * rsqrt(dotProduct);
    float3 product3 = pow(saturate(dot(normalize(sum), -g_sunLight.m_dir)),
        max(g_fogParams.m_scatterColorSunExp.w, 0.0001)) * g_fogParams.m_scatterColorSunExp.xyz;
    float product4 = max(product2 - g_fogParams.m_scatterStartEnabled.x, 0.0) * ratio;
    float blended = lerp(1.0
        - min(exp2(-(ratio * max(product2 - g_fogParams.m_densityHeightFalloffDistance.z, 0.0))), 1.0), 1.0, value11);
    float3 product5 = (g_fogParams.m_colorEdgeFog.xyz * blended + lerp(1.0 - min(exp2(-product4), 1.0), 1.0, value11)
        * product3) * g_fogParams.m_scatterStartEnabled.y;
    float sum1 = 1.0 - blended * g_fogParams.m_scatterStartEnabled.y;
    if (g_volumetricFogParams.fogEnabled != 0u)
    {
        float3 transformed3 = mul(float4(transformed, 1.0), g_jitteredViewProjMat).xyw;
        float2 factor1 = saturate(transformed3.xy / transformed3.z * float2(0.5, -0.5) + 0.5);
        float value12 = float(g_volumetricFogParams.fogTextureDepth);
        float sum2 = length(sum) / g_volumetricFogParams.fogDistance * value12 / g_volumetricFogParams.curveCConst
            + 1.0;
        float4 volumetricFogTextureSample = g_volumetricFogTexture.SampleLevel(SS_FILTER_LINEAR_ADDRESS_CLAMP_shared,
            float3(factor1, saturate(log2(sum2) * g_volumetricFogParams.curvePConst * 1.0000002 / value12)), 0.0);
        product5 = product5 * volumetricFogTextureSample.w + volumetricFogTextureSample.xyz;
        sum1 *= volumetricFogTextureSample.w;
    }
    bool condition = 0.0 != g_localFogForwardEnable.x;
    output.sv_position0 = float4(transformed2.xy, transformed2.z - diffuseUVSpeedAlphaOffset.w, transformed2.w);
    output.texcoord0 = float4(value6 + input.texcoord0, input.texcoord0 * phase_UV_Speed_Scale.zw + value4);
    output.texcoord1 = float4(value3 + input.texcoord0, input.texcoord0 * opacity_UV_Speed_Scale.zw + value5);
    output.texcoord3 = float4(condition ? product5 * g_localFogForwardParams.w + g_localFogForwardParams.xyz
        : product5, condition ? sum1 * g_localFogForwardParams.w : sum1);
    output.texcoord4 = float4(transformed, transformed2.w);
    output.texcoord5 = 0.0;
    float power;
    float3 direction, product;
    if (AlphaFreshnelEnable || EnableLighting)
    {
        uint value = input.normal0 >> 16u & 255u;
        float value1 = float(input.normal0 >> 8u & 255u);
        float3 transformed1 = mul(float3(float(input.normal0 & 255u) * 0.007874016 - 1.0, value1 * 0.007874016 - 1.0,
            float(value) * 0.007874016 - 1.0), (float3x3)g_world);
        if (EnableLighting)
        {
            direction = normalize(transformed1.yzx);
            product = lightMultipliers.y * (g_HDRParams.y * g_sunLight.m_color.xyz);
        }
        if (AlphaFreshnelEnable)
        {
            float3 direction1 = normalize(g_cameraPos.xyz - transformed);
            float value2;
            if (EnableLighting)
            {
                value2 = dot(direction1.yzx, direction);
            }
            else
            {
                value2 = dot(direction1, normalize(transformed1));
            }
            power = pow(1.0 - abs(value2), alphaFadeAmountFresnel.z);
        }
    }
    float value7;
    if (!EnableLighting)
    {
        value7 = TintlColor.x;
    }
    else
    {
        value7 = product.x + max(dot(g_sh9[0], float4(1.0, direction)), 0.0001) * lightMultipliers.z + selfIllumLight.x;
    }
    float value8;
    if (!EnableLighting)
    {
        value8 = TintlColor.y;
    }
    else
    {
        value8 = product.y + max(dot(g_sh9[1], float4(1.0, direction)), 0.0001) * lightMultipliers.z + selfIllumLight.y;
    }
    float value9;
    if (!EnableLighting)
    {
        value9 = TintlColor.z;
    }
    else
    {
        value9 = product.z + max(dot(g_sh9[2], float4(1.0, direction)), 0.0001) * lightMultipliers.z + selfIllumLight.z;
    }
    float3 value13;
    if (AlphaFreshnelEnable)
    {
        value13 = lerp(input.color0.xyz, FreshnelColor.xyz, power);
    }
    else
    {
        value13 = input.color0.xyz;
    }
    float value14;
    if (AlphaFreshnelEnable)
    {
        value14 = lerp(input.color0.w, -input.color0.w * alphaFadeAmountFresnel.w, power);
    }
    else
    {
        value14 = input.color0.w;
    }
    float product6 = value13.x * value7;
    if (EnableLighting)
    {
        product6 *= TintlColor.x;
    }
    float product7 = value13.y * value8;
    if (EnableLighting)
    {
        product7 *= TintlColor.y;
    }
    float product8 = value13.z * value9;
    if (EnableLighting)
    {
        product8 *= TintlColor.z;
    }
    output.texcoord2 = float4(product6 * lightMultipliers.x, product7 * lightMultipliers.x, product8
        * lightMultipliers.x, value14 * TintlColor.w);
    return output;
}

static const float2 fxo_table1_0[4] = {
    float2(1.0, 0.0), float2(0.0, -1.0), float2(-1.0, 0.0), float2(0.0, 1.0)
};
static const float fxo_table1_1[4] = {
    0.0, 1.0, 0.0, -1.0
};

PS_OUTPUT fxo_entry1(VS_OUTPUT input, uniform bool GradientMapEnable)
{
    PS_OUTPUT output;
    float factor = saturate((input.texcoord4.w - fadeMinDistance) / (fadeMaxDistance - fadeMinDistance));
    float2 product = input.sv_position0.xy * g_screen.zw;
    float factor1 = saturate(1.0 / max(softFactor, 0.0001)
        * (abs(tex2Dlod(g_hierarchicalZMapSampler, float4(product, 0.0, 0.0)).x) * g_farNearPlane.x
        - input.texcoord4.w));
    float sum = phaseMap.Sample(SS_FILTER_AUTO_ADDRESS_AUTO_shared, input.texcoord0.zw).y - 0.5;
    float sum1 = g_time.x * distortionFrequency + sum * 2.0;
    float2 sum2 = sum1 + float2(-0.5, 0.5);
    float2 sum3 = distortionMap.Sample(SS_FILTER_AUTO_ADDRESS_AUTO_shared, input.texcoord1.xy - distortionFrames.xy
        * floor(sum1) + distortionFrames.zw).xy - 0.5;
    float2 sum4 = sum3 * 2.0;
    float2 sum5 = distortionMap.Sample(SS_FILTER_AUTO_ADDRESS_AUTO_shared, input.texcoord1.xy - distortionFrames.xy
        * floor(sum2.x)).xy - 0.5;
    float2 sum6 = sum5 * 2.0;
    float value = frac(sum1);
    float2 sum7 = sum4 * (1.0 - abs(value - 0.5) * 2.0) + (1.0 - abs(frac(sum2.y) - 0.5) * 2.0) * sum6;
    float4 diffuseMapSample = diffuseMap.Sample(SS_FILTER_AUTO_ADDRESS_AUTO_shared, sum7
        * distortion_UV_Speed_Amount.zw + input.texcoord0.xy);
    float2 sum8 = sum7 * opacity_UV_Distortion_Amount.xy + input.texcoord1.zw;
    float product1 = opacityMap.Sample(SS_FILTER_AUTO_ADDRESS_AUTO_shared, sum8).y
        * (factor1 * (saturate(factor + alphaFadeAmountFresnel.x) * input.texcoord2.w));
    if (g_enableVisTunnel && g_visTunnelObjectsParams.enabled != 0)
    {
        float factor2 = saturate(length(input.texcoord4.xyz - g_lodCameraPos.xyz) * g_lodCameraPos.w
            / g_visTunnelObjectsParams.workingDistance);
        float2 ratio = (product / g_DRRParams.xy - 0.5)
            / (pow(1.0 - factor2, g_visTunnelObjectsParams.opacityPower) * g_visTunnelObjectsParams.nearConeRadius
            + g_visTunnelObjectsParams.farConeRadius);
        float sum9 = min(g_screen.w * g_screen.x, g_visTunnelObjectsParams.maxAspectRatio) * ratio.x + 0.5;
        float sum10 = ratio.y + 0.5;
        float value1 = max(factor2,
            max(max(g_visTunnelObjectsParams.minimumFade, 0.1),
            min(pow(tex2D(g_visTunnelObjectsSampler, float2(sum9, sum10)).w,
            g_visTunnelObjectsParams.screenSpaceFactor), 1.0)));
        float product2 = g_time.z * g_TAAParams2.y;
        uint value2 = uint(product2) & 3u;
        float2 tableValue = fxo_table1_0[value2];
        float sum11 = dot(tableValue, input.sv_position0.xy) * 0.7548777
            + dot(float2(fxo_table1_1[value2], tableValue.x), input.sv_position0.xy) * 0.5698403;
        product1 *= pow(value1 - frac(product2 * 0.41421357 + sum11), g_visibilityTunnelCompensation) >= 0.0001 ? 1.0
            : 0.0;
    }
    float factor3 = saturate(diffuseMapSample.w * product1);
    float3 gradientMapXyz;
    float4 gradientMapSample;
    if (GradientMapEnable)
    {
        gradientMapSample = tex2D(gradientMapSampler, float2(factor3, 0.5));
        gradientMapXyz = gradientMapSample.xyz;
    }
    else
    {
        gradientMapXyz = pow(diffuseMapSample.xyz, g_gammaCorrection.x);
    }
    output.sv_target0.xyz = gradientMapXyz * input.texcoord2.xyz
        * (g_enableEnvMultiplier ? g_envLumMultipliers.x : 1.0) * input.texcoord3.w + input.texcoord3.xyz;
    if (GradientMapEnable)
    {
        output.sv_target0.w = gradientMapSample.w;
    }
    else
    {
        output.sv_target0.w = factor3;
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
        VertexShader = compile vs_4_0 fxo_entry0(alphaFreshnelEnable, enableLighting, g_useTime);
        PixelShader = compile ps_4_0 fxo_entry1(gradientMapEnable);
    }
}

