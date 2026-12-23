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

// --- loose global constants ($Globals) ---
float2 g_FSQuadTCAdjust;
bool dynamicObject < int exposed = 1; string name = "Dynamic Object"; string desc = "Whether this material should be treated as part of a dynamic object or not"; string groupName = "Material Settings.Params"; >;
bool applyOverlay < string name = "Apply overlay material"; string groupName = "Material Settings.Params"; >;
float4x4 g_world : World;
float4x4 g_prevWorld : PrevWorld;
float4x4 g_instancingStream[16] : InstancingStream;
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
float4 FreshnelColor < int exposed = 1; string name = "Freshnel Color"; string desc = "Changes the color of the polygon depending on the angle between the polygon normal and the camera direction.
If the direction of the camera and the normals coincide, then there is no touch-up.
If the angle between the rosette and the normal is 90 degrees, then the tint is maximum."; string groupName = "Volumetric Settings.Alpha Freshnel"; string control = "ColorPicker"; string alphaMode = "None"; >;
float4 alphaFadeAmountFresnel < int exposed = 1; string xName = "Fade Min Alpha"; string zName = "Falloff"; string zDesc = "Switching linearity Alpha Freshnel.
The degree of change of a linear function.
if = 1.0 then linear transition.

if > 1.0 then long decline. The polygon is visible from a high angle.

if < 1.0 then short decline. The polygon is visible at an angle."; string wName = "Offset"; string xGroupName = "Volumetric Settings.Other"; string zwGroupName = "Volumetric Settings.Alpha Freshnel"; >;
float softFactor < int exposed = 1; string name = "Soft Factor"; string groupName = "Volumetric Settings.Other"; >;
float fadeMinDistance < int exposed = 1; string name = "Fade Min Distance"; string groupName = "Volumetric Settings.Other"; >;
float fadeMaxDistance < int exposed = 1; string name = "Fade Max Distance"; string groupName = "Volumetric Settings.Other"; >;
float4 opacity_UV_Distortion_Amount < int exposed = 1; string xyName = "Distortion Amount"; string xyDesc = "Impact of Distortion Map on Opacity Map. 
The Distortion Map texture distorts the UV coordinates. And as a result, it shift
the pixels in accordance with the direction from the Distortion Map texture, and 
the distance specified in this parameter. Distance in UV coordinates. 2 values 
are used distortion on each axis. Vertical and horizontal."; string groupName = "Volumetric Settings.Opacity Map"; >;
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
selection bool gradientMapEnable < int exposed = 1; string name = "Use Gradient Map"; string desc = "Enable the use of gradient mapping. 
For gradient mapping, the alpha channel of the Diffuse Map is used. 
If Gradient map is used, RGB - Diffuse Map channels are not used."; string groupName = "Volumetric Settings.Gradient Map"; > = false : [true, false];
selection bool enableLighting < int exposed = 1; string name = "Enable Lighting"; string desc = "Enable lighting for smoke, sand, etc."; string groupName = "Volumetric Settings.Lighting"; > = false : [true, false];
selection bool g_useTime < int exposed = 1; string name = "Use Time"; string desc = "On/Off scrolling animation in the shader for: 
Opacity Map, Diffuse Map, Distortion Map, Animation Map.
If Use Time is enabled, the texture is animated in the shader. 
If not, then this parameter sets the texture offset, and it can be animated in the sequence."; string groupName = "Volumetric Settings.Other"; > = true : [true, false];
selection bool alphaFreshnelEnable < int exposed = 1; string name = "Use Alpha Freshnel"; string desc = "Enable Alpha Freshnel.
Changes the transparency and color of a polygon, depending on the angle between the 
polygon normal and the camera direction. Needed to hide the polygon, if we see it 
from the end. And also other effects. The polygon's transparency and color change
according to the gradient map and the angle between the normal and the camera."; string groupName = "Volumetric Settings.Alpha Freshnel"; > = false : [true, false];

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
    if (fxo_selection2 == true) {
        if (fxo_selection1 == true) {
            if (fxo_selection0 == true) {
                uint4 r5 = 0u;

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
                r1.y = (asuint(v1.xxxx) >> ((8u).xxxx & 31u)).y;
                r1.z = (asuint(v1.xxxx) >> ((16u).xxxx & 31u)).z;
                r1.xy = (r1.yzyy & uint4(255u, 255u, 0u, 0u)).xy;
                r1.yz = asuint((float4(r1.xxyx))).yz;
                r0.w = (asuint(v1.xxxx) & (255u).xxxx).w;
                r1.x = asuint((float4(r0.wwww))).x;
                precise float4 fxo_shader_fxo_precise_1002 = mad(asfloat(r1.xyzx), float4(0.007874016f, 0.007874016f, 0.007874016f, 0.0f), float4(-1.0f, -1.0f, -1.0f, 0.0f));
                r1.xyz = asuint((fxo_shader_fxo_precise_1002)).xyz;
                precise float4 fxo_shader_fxo_precise_1166 = asfloat(r1.yyyy) * float4(g_world[1][0], g_world[1][1], g_world[1][2], g_world[1][3]).yzxy;
                r2.xyz = asuint((fxo_shader_fxo_precise_1166)).xyz;
                precise float4 fxo_shader_fxo_precise_1343 = mad(asfloat(r1.xxxx), float4(g_world[0][0], g_world[0][1], g_world[0][2], g_world[0][3]).yzyx, asfloat(r2.xyxz));
                r1.xyw = asuint((fxo_shader_fxo_precise_1343)).xyw;
                precise float4 fxo_shader_fxo_precise_1542 = mad(asfloat(r1.zzzz), float4(g_world[2][0], g_world[2][1], g_world[2][2], g_world[2][3]).yzxy, asfloat(r1.xywx));
                r1.xyz = asuint((fxo_shader_fxo_precise_1542)).xyz;
                r0.w = asuint((dot(asfloat(r1.xyzx).xyz, asfloat(r1.xyzx).xyz).xxxx)).w;
                r0.w = asuint((rsqrt(asfloat(r0.wwww)))).w;
                precise float4 fxo_shader_fxo_precise_1866 = asfloat(r0.wwww) * asfloat(r1.xxyz);
                r1.yzw = asuint((fxo_shader_fxo_precise_1866)).yzw;
                precise float4 fxo_shader_fxo_precise_1988 = asfloat(r0.yyyy) * float4(g_viewProjMat[1][0], g_viewProjMat[1][1], g_viewProjMat[1][2], g_viewProjMat[1][3]).xyzw;
                r2.xyzw = asuint((fxo_shader_fxo_precise_1988)).xyzw;
                precise float4 fxo_shader_fxo_precise_2191 = mad(asfloat(r0.xxxx), float4(g_viewProjMat[0][0], g_viewProjMat[0][1], g_viewProjMat[0][2], g_viewProjMat[0][3]).xyzw, asfloat(r2.xyzw));
                r2.xyzw = asuint((fxo_shader_fxo_precise_2191)).xyzw;
                precise float4 fxo_shader_fxo_precise_2416 = mad(asfloat(r0.zzzz), float4(g_viewProjMat[2][0], g_viewProjMat[2][1], g_viewProjMat[2][2], g_viewProjMat[2][3]).xyzw, asfloat(r2.xyzw));
                r2.xyzw = asuint((fxo_shader_fxo_precise_2416)).xyzw;
                precise float4 fxo_shader_fxo_precise_2641 = asfloat(r2.xyzw) + float4(g_viewProjMat[3][0], g_viewProjMat[3][1], g_viewProjMat[3][2], g_viewProjMat[3][3]).xyzw;
                r2.xyzw = asuint((fxo_shader_fxo_precise_2641)).xyzw;
                precise float4 fxo_shader_fxo_precise_2844 = asfloat(r2.zzzz) + (-float4(diffuseUVSpeedAlphaOffset.x, diffuseUVSpeedAlphaOffset.y, diffuseUVSpeedAlphaOffset.z, diffuseUVSpeedAlphaOffset.w).wwww);
                o0.z = (fxo_shader_fxo_precise_2844).z;
                precise float4 fxo_shader_fxo_precise_3068 = (-asfloat(r0.xyzx)) + float4(g_cameraPos.x, g_cameraPos.y, g_cameraPos.z, g_cameraPos.w).xyzx;
                r3.xyz = asuint((fxo_shader_fxo_precise_3068)).xyz;
                r0.w = asuint((dot(asfloat(r3.xyzx).xyz, asfloat(r3.xyzx).xyz).xxxx)).w;
                r0.w = asuint((rsqrt(asfloat(r0.wwww)))).w;
                precise float4 fxo_shader_fxo_precise_3373 = asfloat(r0.wwww) * asfloat(r3.xyzx);
                r3.xyz = asuint((fxo_shader_fxo_precise_3373)).xyz;
                r0.w = asuint((dot(asfloat(r3.yzxy).xyz, asfloat(r1.yzwy).xyz).xxxx)).w;
                precise float4 fxo_shader_fxo_precise_3572 = (-abs(asfloat(r0.wwww))) + (1.0f).xxxx;
                r0.w = asuint((fxo_shader_fxo_precise_3572)).w;
                r0.w = asuint((log2(asfloat(r0.wwww)))).w;
                precise float4 fxo_shader_fxo_precise_3739 = asfloat(r0.wwww) * float4(alphaFadeAmountFresnel.x, alphaFadeAmountFresnel.y, alphaFadeAmountFresnel.z, alphaFadeAmountFresnel.w).zzzz;
                r0.w = asuint((fxo_shader_fxo_precise_3739)).w;
                r0.w = asuint((exp2(asfloat(r0.wwww)))).w;
                precise float4 fxo_shader_fxo_precise_4003 = (-v2.xyzx) + float4(FreshnelColor.x, FreshnelColor.y, FreshnelColor.z, FreshnelColor.w).xyzx;
                r3.xyz = asuint((fxo_shader_fxo_precise_4003)).xyz;
                precise float4 fxo_shader_fxo_precise_4182 = mad((-v2.wwww), float4(alphaFadeAmountFresnel.x, alphaFadeAmountFresnel.y, alphaFadeAmountFresnel.z, alphaFadeAmountFresnel.w).wwww, (-v2.wwww));
                r3.w = asuint((fxo_shader_fxo_precise_4182)).w;
                precise float4 fxo_shader_fxo_precise_4409 = mad(asfloat(r0.wwww), asfloat(r3.xyzw), v2.xyzw);
                r3.xyzw = asuint((fxo_shader_fxo_precise_4409)).xyzw;
                precise float4 fxo_shader_fxo_precise_4546 = mad(float4(g_time.x, g_time.y, g_time.z, g_time.w).xxxx, float4(distortion_UV_Speed_Amount.x, distortion_UV_Speed_Amount.y, distortion_UV_Speed_Amount.z, distortion_UV_Speed_Amount.w).xyxx, v3.xyxx);
                o2.xy = (fxo_shader_fxo_precise_4546).xy;
                precise float4 fxo_shader_fxo_precise_4821 = float4(phase_UV_Speed_Scale.x, phase_UV_Speed_Scale.y, phase_UV_Speed_Scale.z, phase_UV_Speed_Scale.w).xyxx * float4(g_time.x, g_time.y, g_time.z, g_time.w).xxxx;
                r4.xy = asuint((fxo_shader_fxo_precise_4821)).xy;
                precise float4 fxo_shader_fxo_precise_5067 = mad(v3.xxxy, float4(phase_UV_Speed_Scale.x, phase_UV_Speed_Scale.y, phase_UV_Speed_Scale.z, phase_UV_Speed_Scale.w).zzzw, asfloat(r4.xxxy));
                o1.zw = (fxo_shader_fxo_precise_5067).zw;
                precise float4 fxo_shader_fxo_precise_5283 = float4(opacity_UV_Speed_Scale.x, opacity_UV_Speed_Scale.y, opacity_UV_Speed_Scale.z, opacity_UV_Speed_Scale.w).xyxx * float4(g_time.x, g_time.y, g_time.z, g_time.w).xxxx;
                r4.xy = asuint((fxo_shader_fxo_precise_5283)).xy;
                precise float4 fxo_shader_fxo_precise_5537 = mad(v3.xxxy, float4(opacity_UV_Speed_Scale.x, opacity_UV_Speed_Scale.y, opacity_UV_Speed_Scale.z, opacity_UV_Speed_Scale.w).zzzw, asfloat(r4.xxxy));
                o2.zw = (fxo_shader_fxo_precise_5537).zw;
                precise float4 fxo_shader_fxo_precise_5761 = mad(float4(g_time.x, g_time.y, g_time.z, g_time.w).xxxx, float4(diffuseUVSpeedAlphaOffset.x, diffuseUVSpeedAlphaOffset.y, diffuseUVSpeedAlphaOffset.z, diffuseUVSpeedAlphaOffset.w).xyxx, v3.xyxx);
                o1.xy = (fxo_shader_fxo_precise_5761).xy;
                precise float4 fxo_shader_fxo_precise_6032 = float4(g_HDRParams.x, g_HDRParams.y, g_HDRParams.z, g_HDRParams.w).yyyy * float4(g_sunLight.m_color.x, g_sunLight.m_color.y, g_sunLight.m_color.z, g_sunLight.m_color.w).xyzx;
                r4.xyz = asuint((fxo_shader_fxo_precise_6032)).xyz;
                r1.x = asuint(((1.0f).xxxx)).x;
                r5.x = asuint((dot(float4(g_sh9[0].x, g_sh9[0].y, g_sh9[0].z, g_sh9[0].w).xyzw.xyzw, asfloat(r1.xyzw).xyzw).xxxx)).x;
                r5.y = asuint((dot(float4(g_sh9[1].x, g_sh9[1].y, g_sh9[1].z, g_sh9[1].w).xyzw.xyzw, asfloat(r1.xyzw).xyzw).xxxx)).y;
                r5.z = asuint((dot(float4(g_sh9[2].x, g_sh9[2].y, g_sh9[2].z, g_sh9[2].w).xyzw.xyzw, asfloat(r1.xyzw).xyzw).xxxx)).z;
                r1.xyz = asuint((max(asfloat(r5.xyzx), float4(1e-04f, 1e-04f, 1e-04f, 0.0f)))).xyz;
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

                precise float4 fxo_shader_fxo_precise_0 = v0.yyyy * float4(g_world[1][0], g_world[1][1], g_world[1][2], g_world[1][3]).xyzx;
                r0.xyz = asuint((fxo_shader_fxo_precise_0)).xyz;
                precise float4 fxo_shader_fxo_precise_162 = mad(v0.xxxx, float4(g_world[0][0], g_world[0][1], g_world[0][2], g_world[0][3]).xyzx, asfloat(r0.xyzx));
                r0.xyz = asuint((fxo_shader_fxo_precise_162)).xyz;
                precise float4 fxo_shader_fxo_precise_350 = mad(v0.zzzz, float4(g_world[2][0], g_world[2][1], g_world[2][2], g_world[2][3]).xyzx, asfloat(r0.xyzx));
                r0.xyz = asuint((fxo_shader_fxo_precise_350)).xyz;
                precise float4 fxo_shader_fxo_precise_538 = asfloat(r0.xyzx) + float4(g_world[3][0], g_world[3][1], g_world[3][2], g_world[3][3]).xyzx;
                r0.xyz = asuint((fxo_shader_fxo_precise_538)).xyz;
                r1.y = (asuint(v1.xxxx) >> ((8u).xxxx & 31u)).y;
                r1.z = (asuint(v1.xxxx) >> ((16u).xxxx & 31u)).z;
                r1.xy = (r1.yzyy & uint4(255u, 255u, 0u, 0u)).xy;
                r1.yz = asuint((float4(r1.xxyx))).yz;
                r0.w = (asuint(v1.xxxx) & (255u).xxxx).w;
                r1.x = asuint((float4(r0.wwww))).x;
                precise float4 fxo_shader_fxo_precise_1002 = mad(asfloat(r1.xyzx), float4(0.007874016f, 0.007874016f, 0.007874016f, 0.0f), float4(-1.0f, -1.0f, -1.0f, 0.0f));
                r1.xyz = asuint((fxo_shader_fxo_precise_1002)).xyz;
                precise float4 fxo_shader_fxo_precise_1166 = asfloat(r1.yyyy) * float4(g_world[1][0], g_world[1][1], g_world[1][2], g_world[1][3]).yzxy;
                r2.xyz = asuint((fxo_shader_fxo_precise_1166)).xyz;
                precise float4 fxo_shader_fxo_precise_1343 = mad(asfloat(r1.xxxx), float4(g_world[0][0], g_world[0][1], g_world[0][2], g_world[0][3]).yzyx, asfloat(r2.xyxz));
                r1.xyw = asuint((fxo_shader_fxo_precise_1343)).xyw;
                precise float4 fxo_shader_fxo_precise_1542 = mad(asfloat(r1.zzzz), float4(g_world[2][0], g_world[2][1], g_world[2][2], g_world[2][3]).yzxy, asfloat(r1.xywx));
                r1.xyz = asuint((fxo_shader_fxo_precise_1542)).xyz;
                r0.w = asuint((dot(asfloat(r1.xyzx).xyz, asfloat(r1.xyzx).xyz).xxxx)).w;
                r0.w = asuint((rsqrt(asfloat(r0.wwww)))).w;
                precise float4 fxo_shader_fxo_precise_1866 = asfloat(r0.wwww) * asfloat(r1.xxyz);
                r1.yzw = asuint((fxo_shader_fxo_precise_1866)).yzw;
                precise float4 fxo_shader_fxo_precise_1988 = asfloat(r0.yyyy) * float4(g_viewProjMat[1][0], g_viewProjMat[1][1], g_viewProjMat[1][2], g_viewProjMat[1][3]).xyzw;
                r2.xyzw = asuint((fxo_shader_fxo_precise_1988)).xyzw;
                precise float4 fxo_shader_fxo_precise_2191 = mad(asfloat(r0.xxxx), float4(g_viewProjMat[0][0], g_viewProjMat[0][1], g_viewProjMat[0][2], g_viewProjMat[0][3]).xyzw, asfloat(r2.xyzw));
                r2.xyzw = asuint((fxo_shader_fxo_precise_2191)).xyzw;
                precise float4 fxo_shader_fxo_precise_2416 = mad(asfloat(r0.zzzz), float4(g_viewProjMat[2][0], g_viewProjMat[2][1], g_viewProjMat[2][2], g_viewProjMat[2][3]).xyzw, asfloat(r2.xyzw));
                r2.xyzw = asuint((fxo_shader_fxo_precise_2416)).xyzw;
                precise float4 fxo_shader_fxo_precise_2641 = asfloat(r2.xyzw) + float4(g_viewProjMat[3][0], g_viewProjMat[3][1], g_viewProjMat[3][2], g_viewProjMat[3][3]).xyzw;
                r2.xyzw = asuint((fxo_shader_fxo_precise_2641)).xyzw;
                precise float4 fxo_shader_fxo_precise_2844 = asfloat(r2.zzzz) + (-float4(diffuseUVSpeedAlphaOffset.x, diffuseUVSpeedAlphaOffset.y, diffuseUVSpeedAlphaOffset.z, diffuseUVSpeedAlphaOffset.w).wwww);
                o0.z = (fxo_shader_fxo_precise_2844).z;
                precise float4 fxo_shader_fxo_precise_3068 = (-asfloat(r0.xyzx)) + float4(g_cameraPos.x, g_cameraPos.y, g_cameraPos.z, g_cameraPos.w).xyzx;
                r3.xyz = asuint((fxo_shader_fxo_precise_3068)).xyz;
                r0.w = asuint((dot(asfloat(r3.xyzx).xyz, asfloat(r3.xyzx).xyz).xxxx)).w;
                r0.w = asuint((rsqrt(asfloat(r0.wwww)))).w;
                precise float4 fxo_shader_fxo_precise_3373 = asfloat(r0.wwww) * asfloat(r3.xyzx);
                r3.xyz = asuint((fxo_shader_fxo_precise_3373)).xyz;
                r0.w = asuint((dot(asfloat(r3.yzxy).xyz, asfloat(r1.yzwy).xyz).xxxx)).w;
                precise float4 fxo_shader_fxo_precise_3572 = (-abs(asfloat(r0.wwww))) + (1.0f).xxxx;
                r0.w = asuint((fxo_shader_fxo_precise_3572)).w;
                r0.w = asuint((log2(asfloat(r0.wwww)))).w;
                precise float4 fxo_shader_fxo_precise_3739 = asfloat(r0.wwww) * float4(alphaFadeAmountFresnel.x, alphaFadeAmountFresnel.y, alphaFadeAmountFresnel.z, alphaFadeAmountFresnel.w).zzzz;
                r0.w = asuint((fxo_shader_fxo_precise_3739)).w;
                r0.w = asuint((exp2(asfloat(r0.wwww)))).w;
                precise float4 fxo_shader_fxo_precise_4003 = (-v2.xyzx) + float4(FreshnelColor.x, FreshnelColor.y, FreshnelColor.z, FreshnelColor.w).xyzx;
                r3.xyz = asuint((fxo_shader_fxo_precise_4003)).xyz;
                precise float4 fxo_shader_fxo_precise_4182 = mad((-v2.wwww), float4(alphaFadeAmountFresnel.x, alphaFadeAmountFresnel.y, alphaFadeAmountFresnel.z, alphaFadeAmountFresnel.w).wwww, (-v2.wwww));
                r3.w = asuint((fxo_shader_fxo_precise_4182)).w;
                precise float4 fxo_shader_fxo_precise_4409 = mad(asfloat(r0.wwww), asfloat(r3.xyzw), v2.xyzw);
                r3.xyzw = asuint((fxo_shader_fxo_precise_4409)).xyzw;
                precise float4 fxo_shader_fxo_precise_4546 = v3.xyxx + float4(distortion_UV_Speed_Amount.x, distortion_UV_Speed_Amount.y, distortion_UV_Speed_Amount.z, distortion_UV_Speed_Amount.w).xyxx;
                o2.xy = (fxo_shader_fxo_precise_4546).xy;
                precise float4 fxo_shader_fxo_precise_4764 = mad(v3.xxxy, float4(phase_UV_Speed_Scale.x, phase_UV_Speed_Scale.y, phase_UV_Speed_Scale.z, phase_UV_Speed_Scale.w).zzzw, float4(phase_UV_Speed_Scale.x, phase_UV_Speed_Scale.y, phase_UV_Speed_Scale.z, phase_UV_Speed_Scale.w).xxxy);
                o1.zw = (fxo_shader_fxo_precise_4764).zw;
                precise float4 fxo_shader_fxo_precise_5071 = mad(v3.xxxy, float4(opacity_UV_Speed_Scale.x, opacity_UV_Speed_Scale.y, opacity_UV_Speed_Scale.z, opacity_UV_Speed_Scale.w).zzzw, float4(opacity_UV_Speed_Scale.x, opacity_UV_Speed_Scale.y, opacity_UV_Speed_Scale.z, opacity_UV_Speed_Scale.w).xxxy);
                o2.zw = (fxo_shader_fxo_precise_5071).zw;
                precise float4 fxo_shader_fxo_precise_5394 = v3.xyxx + float4(diffuseUVSpeedAlphaOffset.x, diffuseUVSpeedAlphaOffset.y, diffuseUVSpeedAlphaOffset.z, diffuseUVSpeedAlphaOffset.w).xyxx;
                o1.xy = (fxo_shader_fxo_precise_5394).xy;
                precise float4 fxo_shader_fxo_precise_5608 = float4(g_HDRParams.x, g_HDRParams.y, g_HDRParams.z, g_HDRParams.w).yyyy * float4(g_sunLight.m_color.x, g_sunLight.m_color.y, g_sunLight.m_color.z, g_sunLight.m_color.w).xyzx;
                r4.xyz = asuint((fxo_shader_fxo_precise_5608)).xyz;
                r1.x = asuint(((1.0f).xxxx)).x;
                r5.x = asuint((dot(float4(g_sh9[0].x, g_sh9[0].y, g_sh9[0].z, g_sh9[0].w).xyzw.xyzw, asfloat(r1.xyzw).xyzw).xxxx)).x;
                r5.y = asuint((dot(float4(g_sh9[1].x, g_sh9[1].y, g_sh9[1].z, g_sh9[1].w).xyzw.xyzw, asfloat(r1.xyzw).xyzw).xxxx)).y;
                r5.z = asuint((dot(float4(g_sh9[2].x, g_sh9[2].y, g_sh9[2].z, g_sh9[2].w).xyzw.xyzw, asfloat(r1.xyzw).xyzw).xxxx)).z;
                r1.xyz = asuint((max(asfloat(r5.xyzx), float4(1e-04f, 1e-04f, 1e-04f, 0.0f)))).xyz;
            }
        }
    }
    if (fxo_selection2 == true) {
        if (fxo_selection1 == true) {
            if (fxo_selection0 == true) {
                precise float4 fxo_shader_fxo_precise_6775 = asfloat(r1.xyzx) * float4(lightMultipliers.x, lightMultipliers.y, lightMultipliers.z, lightMultipliers.w).zzzz;
                r1.xyz = asuint((fxo_shader_fxo_precise_6775)).xyz;
                precise float4 fxo_shader_fxo_precise_6972 = mad(float4(lightMultipliers.x, lightMultipliers.y, lightMultipliers.z, lightMultipliers.w).yyyy, asfloat(r4.xyzx), asfloat(r1.xyzx));
                r1.xyz = asuint((fxo_shader_fxo_precise_6972)).xyz;
                precise float4 fxo_shader_fxo_precise_7191 = asfloat(r1.xyzx) + float4(g_visibilityTunnelCompensation, selfIllumLight.x, selfIllumLight.y, selfIllumLight.z).yzwy;
                r1.xyz = asuint((fxo_shader_fxo_precise_7191)).xyz;
                precise float4 fxo_shader_fxo_precise_7394 = asfloat(r1.xyzx) * asfloat(r3.xyzx);
                r3.xyz = asuint((fxo_shader_fxo_precise_7394)).xyz;
                precise float4 fxo_shader_fxo_precise_7516 = asfloat(r3.xyzw) * float4(TintlColor.x, TintlColor.y, TintlColor.z, TintlColor.w).xyzw;
                r1.xyzw = asuint((fxo_shader_fxo_precise_7516)).xyzw;
                precise float4 fxo_shader_fxo_precise_7691 = asfloat(r1.xyzx) * float4(lightMultipliers.x, lightMultipliers.y, lightMultipliers.z, lightMultipliers.w).xxxx;
                o3.xyz = (fxo_shader_fxo_precise_7691).xyz;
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
                r1.y = (asuint(v1.xxxx) >> ((8u).xxxx & 31u)).y;
                r1.z = (asuint(v1.xxxx) >> ((16u).xxxx & 31u)).z;
                r1.xy = (r1.yzyy & uint4(255u, 255u, 0u, 0u)).xy;
                r1.yz = asuint((float4(r1.xxyx))).yz;
                r0.w = (asuint(v1.xxxx) & (255u).xxxx).w;
                r1.x = asuint((float4(r0.wwww))).x;
                precise float4 fxo_shader_fxo_precise_1002 = mad(asfloat(r1.xyzx), float4(0.007874016f, 0.007874016f, 0.007874016f, 0.0f), float4(-1.0f, -1.0f, -1.0f, 0.0f));
                r1.xyz = asuint((fxo_shader_fxo_precise_1002)).xyz;
                precise float4 fxo_shader_fxo_precise_1166 = asfloat(r1.yyyy) * float4(g_world[1][0], g_world[1][1], g_world[1][2], g_world[1][3]).yzxy;
                r2.xyz = asuint((fxo_shader_fxo_precise_1166)).xyz;
                precise float4 fxo_shader_fxo_precise_1343 = mad(asfloat(r1.xxxx), float4(g_world[0][0], g_world[0][1], g_world[0][2], g_world[0][3]).yzyx, asfloat(r2.xyxz));
                r1.xyw = asuint((fxo_shader_fxo_precise_1343)).xyw;
                precise float4 fxo_shader_fxo_precise_1542 = mad(asfloat(r1.zzzz), float4(g_world[2][0], g_world[2][1], g_world[2][2], g_world[2][3]).yzxy, asfloat(r1.xywx));
                r1.xyz = asuint((fxo_shader_fxo_precise_1542)).xyz;
                r0.w = asuint((dot(asfloat(r1.xyzx).xyz, asfloat(r1.xyzx).xyz).xxxx)).w;
                r0.w = asuint((rsqrt(asfloat(r0.wwww)))).w;
                precise float4 fxo_shader_fxo_precise_1866 = asfloat(r0.wwww) * asfloat(r1.xxyz);
                r1.yzw = asuint((fxo_shader_fxo_precise_1866)).yzw;
                precise float4 fxo_shader_fxo_precise_1988 = asfloat(r0.yyyy) * float4(g_viewProjMat[1][0], g_viewProjMat[1][1], g_viewProjMat[1][2], g_viewProjMat[1][3]).xyzw;
                r2.xyzw = asuint((fxo_shader_fxo_precise_1988)).xyzw;
                precise float4 fxo_shader_fxo_precise_2191 = mad(asfloat(r0.xxxx), float4(g_viewProjMat[0][0], g_viewProjMat[0][1], g_viewProjMat[0][2], g_viewProjMat[0][3]).xyzw, asfloat(r2.xyzw));
                r2.xyzw = asuint((fxo_shader_fxo_precise_2191)).xyzw;
                precise float4 fxo_shader_fxo_precise_2416 = mad(asfloat(r0.zzzz), float4(g_viewProjMat[2][0], g_viewProjMat[2][1], g_viewProjMat[2][2], g_viewProjMat[2][3]).xyzw, asfloat(r2.xyzw));
                r2.xyzw = asuint((fxo_shader_fxo_precise_2416)).xyzw;
                precise float4 fxo_shader_fxo_precise_2641 = asfloat(r2.xyzw) + float4(g_viewProjMat[3][0], g_viewProjMat[3][1], g_viewProjMat[3][2], g_viewProjMat[3][3]).xyzw;
                r2.xyzw = asuint((fxo_shader_fxo_precise_2641)).xyzw;
                precise float4 fxo_shader_fxo_precise_2844 = asfloat(r2.zzzz) + (-float4(diffuseUVSpeedAlphaOffset.x, diffuseUVSpeedAlphaOffset.y, diffuseUVSpeedAlphaOffset.z, diffuseUVSpeedAlphaOffset.w).wwww);
                o0.z = (fxo_shader_fxo_precise_2844).z;
                precise float4 fxo_shader_fxo_precise_3068 = mad(float4(g_time.x, g_time.y, g_time.z, g_time.w).xxxx, float4(distortion_UV_Speed_Amount.x, distortion_UV_Speed_Amount.y, distortion_UV_Speed_Amount.z, distortion_UV_Speed_Amount.w).xyxx, v3.xyxx);
                o2.xy = (fxo_shader_fxo_precise_3068).xy;
                precise float4 fxo_shader_fxo_precise_3343 = float4(phase_UV_Speed_Scale.x, phase_UV_Speed_Scale.y, phase_UV_Speed_Scale.z, phase_UV_Speed_Scale.w).xyxx * float4(g_time.x, g_time.y, g_time.z, g_time.w).xxxx;
                r3.xy = asuint((fxo_shader_fxo_precise_3343)).xy;
                precise float4 fxo_shader_fxo_precise_3589 = mad(v3.xxxy, float4(phase_UV_Speed_Scale.x, phase_UV_Speed_Scale.y, phase_UV_Speed_Scale.z, phase_UV_Speed_Scale.w).zzzw, asfloat(r3.xxxy));
                o1.zw = (fxo_shader_fxo_precise_3589).zw;
                precise float4 fxo_shader_fxo_precise_3805 = float4(opacity_UV_Speed_Scale.x, opacity_UV_Speed_Scale.y, opacity_UV_Speed_Scale.z, opacity_UV_Speed_Scale.w).xyxx * float4(g_time.x, g_time.y, g_time.z, g_time.w).xxxx;
                r3.xy = asuint((fxo_shader_fxo_precise_3805)).xy;
                precise float4 fxo_shader_fxo_precise_4059 = mad(v3.xxxy, float4(opacity_UV_Speed_Scale.x, opacity_UV_Speed_Scale.y, opacity_UV_Speed_Scale.z, opacity_UV_Speed_Scale.w).zzzw, asfloat(r3.xxxy));
                o2.zw = (fxo_shader_fxo_precise_4059).zw;
                precise float4 fxo_shader_fxo_precise_4283 = mad(float4(g_time.x, g_time.y, g_time.z, g_time.w).xxxx, float4(diffuseUVSpeedAlphaOffset.x, diffuseUVSpeedAlphaOffset.y, diffuseUVSpeedAlphaOffset.z, diffuseUVSpeedAlphaOffset.w).xyxx, v3.xyxx);
                o1.xy = (fxo_shader_fxo_precise_4283).xy;
                precise float4 fxo_shader_fxo_precise_4554 = float4(g_HDRParams.x, g_HDRParams.y, g_HDRParams.z, g_HDRParams.w).yyyy * float4(g_sunLight.m_color.x, g_sunLight.m_color.y, g_sunLight.m_color.z, g_sunLight.m_color.w).xyzx;
                r3.xyz = asuint((fxo_shader_fxo_precise_4554)).xyz;
                r1.x = asuint(((1.0f).xxxx)).x;
                r4.x = asuint((dot(float4(g_sh9[0].x, g_sh9[0].y, g_sh9[0].z, g_sh9[0].w).xyzw.xyzw, asfloat(r1.xyzw).xyzw).xxxx)).x;
                r4.y = asuint((dot(float4(g_sh9[1].x, g_sh9[1].y, g_sh9[1].z, g_sh9[1].w).xyzw.xyzw, asfloat(r1.xyzw).xyzw).xxxx)).y;
                r4.z = asuint((dot(float4(g_sh9[2].x, g_sh9[2].y, g_sh9[2].z, g_sh9[2].w).xyzw.xyzw, asfloat(r1.xyzw).xyzw).xxxx)).z;
                r1.xyz = asuint((max(asfloat(r4.xyzx), float4(1e-04f, 1e-04f, 1e-04f, 0.0f)))).xyz;
                precise float4 fxo_shader_fxo_precise_5296 = asfloat(r1.xyzx) * float4(lightMultipliers.x, lightMultipliers.y, lightMultipliers.z, lightMultipliers.w).zzzz;
                r1.xyz = asuint((fxo_shader_fxo_precise_5296)).xyz;
                precise float4 fxo_shader_fxo_precise_5493 = mad(float4(lightMultipliers.x, lightMultipliers.y, lightMultipliers.z, lightMultipliers.w).yyyy, asfloat(r3.xyzx), asfloat(r1.xyzx));
                r1.xyz = asuint((fxo_shader_fxo_precise_5493)).xyz;
                precise float4 fxo_shader_fxo_precise_5712 = asfloat(r1.xyzx) + float4(g_visibilityTunnelCompensation, selfIllumLight.x, selfIllumLight.y, selfIllumLight.z).yzwy;
                r1.xyz = asuint((fxo_shader_fxo_precise_5712)).xyz;
                precise float4 fxo_shader_fxo_precise_5915 = asfloat(r1.xyzx) * v2.xyzx;
                r1.xyz = asuint((fxo_shader_fxo_precise_5915)).xyz;
                r1.w = asuint((v2.wwww)).w;
                precise float4 fxo_shader_fxo_precise_6060 = asfloat(r1.xyzw) * float4(TintlColor.x, TintlColor.y, TintlColor.z, TintlColor.w).xyzw;
                r1.xyzw = asuint((fxo_shader_fxo_precise_6060)).xyzw;
                precise float4 fxo_shader_fxo_precise_6235 = asfloat(r1.xyzx) * float4(lightMultipliers.x, lightMultipliers.y, lightMultipliers.z, lightMultipliers.w).xxxx;
                o3.xyz = (fxo_shader_fxo_precise_6235).xyz;
            }
        }
        else {
            if (fxo_selection0 == true) {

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
                r1.y = (asuint(v1.xxxx) >> ((8u).xxxx & 31u)).y;
                r1.z = (asuint(v1.xxxx) >> ((16u).xxxx & 31u)).z;
                r1.xy = (r1.yzyy & uint4(255u, 255u, 0u, 0u)).xy;
                r1.yz = asuint((float4(r1.xxyx))).yz;
                r0.w = (asuint(v1.xxxx) & (255u).xxxx).w;
                r1.x = asuint((float4(r0.wwww))).x;
                precise float4 fxo_shader_fxo_precise_1002 = mad(asfloat(r1.xyzx), float4(0.007874016f, 0.007874016f, 0.007874016f, 0.0f), float4(-1.0f, -1.0f, -1.0f, 0.0f));
                r1.xyz = asuint((fxo_shader_fxo_precise_1002)).xyz;
                precise float4 fxo_shader_fxo_precise_1166 = asfloat(r1.yyyy) * float4(g_world[1][0], g_world[1][1], g_world[1][2], g_world[1][3]).xyzx;
                r2.xyz = asuint((fxo_shader_fxo_precise_1166)).xyz;
                precise float4 fxo_shader_fxo_precise_1343 = mad(asfloat(r1.xxxx), float4(g_world[0][0], g_world[0][1], g_world[0][2], g_world[0][3]).xyxz, asfloat(r2.xyxz));
                r1.xyw = asuint((fxo_shader_fxo_precise_1343)).xyw;
                precise float4 fxo_shader_fxo_precise_1542 = mad(asfloat(r1.zzzz), float4(g_world[2][0], g_world[2][1], g_world[2][2], g_world[2][3]).xyzx, asfloat(r1.xywx));
                r1.xyz = asuint((fxo_shader_fxo_precise_1542)).xyz;
                r0.w = asuint((dot(asfloat(r1.xyzx).xyz, asfloat(r1.xyzx).xyz).xxxx)).w;
                r0.w = asuint((rsqrt(asfloat(r0.wwww)))).w;
                precise float4 fxo_shader_fxo_precise_1866 = asfloat(r0.wwww) * asfloat(r1.xyzx);
                r1.xyz = asuint((fxo_shader_fxo_precise_1866)).xyz;
                precise float4 fxo_shader_fxo_precise_1988 = asfloat(r0.yyyy) * float4(g_viewProjMat[1][0], g_viewProjMat[1][1], g_viewProjMat[1][2], g_viewProjMat[1][3]).xyzw;
                r2.xyzw = asuint((fxo_shader_fxo_precise_1988)).xyzw;
                precise float4 fxo_shader_fxo_precise_2191 = mad(asfloat(r0.xxxx), float4(g_viewProjMat[0][0], g_viewProjMat[0][1], g_viewProjMat[0][2], g_viewProjMat[0][3]).xyzw, asfloat(r2.xyzw));
                r2.xyzw = asuint((fxo_shader_fxo_precise_2191)).xyzw;
                precise float4 fxo_shader_fxo_precise_2416 = mad(asfloat(r0.zzzz), float4(g_viewProjMat[2][0], g_viewProjMat[2][1], g_viewProjMat[2][2], g_viewProjMat[2][3]).xyzw, asfloat(r2.xyzw));
                r2.xyzw = asuint((fxo_shader_fxo_precise_2416)).xyzw;
                precise float4 fxo_shader_fxo_precise_2641 = asfloat(r2.xyzw) + float4(g_viewProjMat[3][0], g_viewProjMat[3][1], g_viewProjMat[3][2], g_viewProjMat[3][3]).xyzw;
                r2.xyzw = asuint((fxo_shader_fxo_precise_2641)).xyzw;
                precise float4 fxo_shader_fxo_precise_2844 = asfloat(r2.zzzz) + (-float4(diffuseUVSpeedAlphaOffset.x, diffuseUVSpeedAlphaOffset.y, diffuseUVSpeedAlphaOffset.z, diffuseUVSpeedAlphaOffset.w).wwww);
                o0.z = (fxo_shader_fxo_precise_2844).z;
                precise float4 fxo_shader_fxo_precise_3068 = (-asfloat(r0.xyzx)) + float4(g_cameraPos.x, g_cameraPos.y, g_cameraPos.z, g_cameraPos.w).xyzx;
                r3.xyz = asuint((fxo_shader_fxo_precise_3068)).xyz;
                r0.w = asuint((dot(asfloat(r3.xyzx).xyz, asfloat(r3.xyzx).xyz).xxxx)).w;
                r0.w = asuint((rsqrt(asfloat(r0.wwww)))).w;
                precise float4 fxo_shader_fxo_precise_3373 = asfloat(r0.wwww) * asfloat(r3.xyzx);
                r3.xyz = asuint((fxo_shader_fxo_precise_3373)).xyz;
                r0.w = asuint((dot(asfloat(r3.xyzx).xyz, asfloat(r1.xyzx).xyz).xxxx)).w;
                precise float4 fxo_shader_fxo_precise_3572 = (-abs(asfloat(r0.wwww))) + (1.0f).xxxx;
                r0.w = asuint((fxo_shader_fxo_precise_3572)).w;
                r0.w = asuint((log2(asfloat(r0.wwww)))).w;
                precise float4 fxo_shader_fxo_precise_3739 = asfloat(r0.wwww) * float4(alphaFadeAmountFresnel.x, alphaFadeAmountFresnel.y, alphaFadeAmountFresnel.z, alphaFadeAmountFresnel.w).zzzz;
                r0.w = asuint((fxo_shader_fxo_precise_3739)).w;
                r0.w = asuint((exp2(asfloat(r0.wwww)))).w;
                precise float4 fxo_shader_fxo_precise_4003 = (-v2.xyzx) + float4(FreshnelColor.x, FreshnelColor.y, FreshnelColor.z, FreshnelColor.w).xyzx;
                r1.xyz = asuint((fxo_shader_fxo_precise_4003)).xyz;
                precise float4 fxo_shader_fxo_precise_4182 = mad((-v2.wwww), float4(alphaFadeAmountFresnel.x, alphaFadeAmountFresnel.y, alphaFadeAmountFresnel.z, alphaFadeAmountFresnel.w).wwww, (-v2.wwww));
                r1.w = asuint((fxo_shader_fxo_precise_4182)).w;
                precise float4 fxo_shader_fxo_precise_4409 = mad(asfloat(r0.wwww), asfloat(r1.xyzw), v2.xyzw);
                r1.xyzw = asuint((fxo_shader_fxo_precise_4409)).xyzw;
                precise float4 fxo_shader_fxo_precise_4546 = mad(float4(g_time.x, g_time.y, g_time.z, g_time.w).xxxx, float4(distortion_UV_Speed_Amount.x, distortion_UV_Speed_Amount.y, distortion_UV_Speed_Amount.z, distortion_UV_Speed_Amount.w).xyxx, v3.xyxx);
                o2.xy = (fxo_shader_fxo_precise_4546).xy;
                precise float4 fxo_shader_fxo_precise_4821 = float4(phase_UV_Speed_Scale.x, phase_UV_Speed_Scale.y, phase_UV_Speed_Scale.z, phase_UV_Speed_Scale.w).xyxx * float4(g_time.x, g_time.y, g_time.z, g_time.w).xxxx;
                r3.xy = asuint((fxo_shader_fxo_precise_4821)).xy;
                precise float4 fxo_shader_fxo_precise_5067 = mad(v3.xxxy, float4(phase_UV_Speed_Scale.x, phase_UV_Speed_Scale.y, phase_UV_Speed_Scale.z, phase_UV_Speed_Scale.w).zzzw, asfloat(r3.xxxy));
                o1.zw = (fxo_shader_fxo_precise_5067).zw;
                precise float4 fxo_shader_fxo_precise_5283 = float4(opacity_UV_Speed_Scale.x, opacity_UV_Speed_Scale.y, opacity_UV_Speed_Scale.z, opacity_UV_Speed_Scale.w).xyxx * float4(g_time.x, g_time.y, g_time.z, g_time.w).xxxx;
                r3.xy = asuint((fxo_shader_fxo_precise_5283)).xy;
                precise float4 fxo_shader_fxo_precise_5537 = mad(v3.xxxy, float4(opacity_UV_Speed_Scale.x, opacity_UV_Speed_Scale.y, opacity_UV_Speed_Scale.z, opacity_UV_Speed_Scale.w).zzzw, asfloat(r3.xxxy));
                o2.zw = (fxo_shader_fxo_precise_5537).zw;
                precise float4 fxo_shader_fxo_precise_5761 = mad(float4(g_time.x, g_time.y, g_time.z, g_time.w).xxxx, float4(diffuseUVSpeedAlphaOffset.x, diffuseUVSpeedAlphaOffset.y, diffuseUVSpeedAlphaOffset.z, diffuseUVSpeedAlphaOffset.w).xyxx, v3.xyxx);
                o1.xy = (fxo_shader_fxo_precise_5761).xy;
                precise float4 fxo_shader_fxo_precise_6032 = asfloat(r1.xyzw) * float4(TintlColor.x, TintlColor.y, TintlColor.z, TintlColor.w).xyzw;
                r1.xyzw = asuint((fxo_shader_fxo_precise_6032)).xyzw;
                precise float4 fxo_shader_fxo_precise_6207 = asfloat(r1.xyzx) * float4(lightMultipliers.x, lightMultipliers.y, lightMultipliers.z, lightMultipliers.w).xxxx;
                o3.xyz = (fxo_shader_fxo_precise_6207).xyz;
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
                precise float4 fxo_shader_fxo_precise_1565 = asfloat(r1.zzzz) + (-float4(diffuseUVSpeedAlphaOffset.x, diffuseUVSpeedAlphaOffset.y, diffuseUVSpeedAlphaOffset.z, diffuseUVSpeedAlphaOffset.w).wwww);
                o0.z = (fxo_shader_fxo_precise_1565).z;
                precise float4 fxo_shader_fxo_precise_1789 = mad(float4(g_time.x, g_time.y, g_time.z, g_time.w).xxxx, float4(distortion_UV_Speed_Amount.x, distortion_UV_Speed_Amount.y, distortion_UV_Speed_Amount.z, distortion_UV_Speed_Amount.w).xyxx, v3.xyxx);
                o2.xy = (fxo_shader_fxo_precise_1789).xy;
                precise float4 fxo_shader_fxo_precise_2064 = float4(phase_UV_Speed_Scale.x, phase_UV_Speed_Scale.y, phase_UV_Speed_Scale.z, phase_UV_Speed_Scale.w).xyxx * float4(g_time.x, g_time.y, g_time.z, g_time.w).xxxx;
                r2.xy = asuint((fxo_shader_fxo_precise_2064)).xy;
                precise float4 fxo_shader_fxo_precise_2310 = mad(v3.xxxy, float4(phase_UV_Speed_Scale.x, phase_UV_Speed_Scale.y, phase_UV_Speed_Scale.z, phase_UV_Speed_Scale.w).zzzw, asfloat(r2.xxxy));
                o1.zw = (fxo_shader_fxo_precise_2310).zw;
                precise float4 fxo_shader_fxo_precise_2526 = float4(opacity_UV_Speed_Scale.x, opacity_UV_Speed_Scale.y, opacity_UV_Speed_Scale.z, opacity_UV_Speed_Scale.w).xyxx * float4(g_time.x, g_time.y, g_time.z, g_time.w).xxxx;
                r2.xy = asuint((fxo_shader_fxo_precise_2526)).xy;
                precise float4 fxo_shader_fxo_precise_2780 = mad(v3.xxxy, float4(opacity_UV_Speed_Scale.x, opacity_UV_Speed_Scale.y, opacity_UV_Speed_Scale.z, opacity_UV_Speed_Scale.w).zzzw, asfloat(r2.xxxy));
                o2.zw = (fxo_shader_fxo_precise_2780).zw;
                precise float4 fxo_shader_fxo_precise_3004 = mad(float4(g_time.x, g_time.y, g_time.z, g_time.w).xxxx, float4(diffuseUVSpeedAlphaOffset.x, diffuseUVSpeedAlphaOffset.y, diffuseUVSpeedAlphaOffset.z, diffuseUVSpeedAlphaOffset.w).xyxx, v3.xyxx);
                o1.xy = (fxo_shader_fxo_precise_3004).xy;
                precise float4 fxo_shader_fxo_precise_3275 = v2.xyzw * float4(TintlColor.x, TintlColor.y, TintlColor.z, TintlColor.w).xyzw;
                r2.xyzw = asuint((fxo_shader_fxo_precise_3275)).xyzw;
                precise float4 fxo_shader_fxo_precise_3441 = asfloat(r2.xyzx) * float4(lightMultipliers.x, lightMultipliers.y, lightMultipliers.z, lightMultipliers.w).xxxx;
                o3.xyz = (fxo_shader_fxo_precise_3441).xyz;
            }
        }
    }
    else {
        if (fxo_selection1 == true) {
            if (fxo_selection0 == true) {
                precise float4 fxo_shader_fxo_precise_6351 = asfloat(r1.xyzx) * float4(lightMultipliers.x, lightMultipliers.y, lightMultipliers.z, lightMultipliers.w).zzzz;
                r1.xyz = asuint((fxo_shader_fxo_precise_6351)).xyz;
                precise float4 fxo_shader_fxo_precise_6548 = mad(float4(lightMultipliers.x, lightMultipliers.y, lightMultipliers.z, lightMultipliers.w).yyyy, asfloat(r4.xyzx), asfloat(r1.xyzx));
                r1.xyz = asuint((fxo_shader_fxo_precise_6548)).xyz;
                precise float4 fxo_shader_fxo_precise_6767 = asfloat(r1.xyzx) + float4(g_visibilityTunnelCompensation, selfIllumLight.x, selfIllumLight.y, selfIllumLight.z).yzwy;
                r1.xyz = asuint((fxo_shader_fxo_precise_6767)).xyz;
                precise float4 fxo_shader_fxo_precise_6970 = asfloat(r1.xyzx) * asfloat(r3.xyzx);
                r3.xyz = asuint((fxo_shader_fxo_precise_6970)).xyz;
                precise float4 fxo_shader_fxo_precise_7092 = asfloat(r3.xyzw) * float4(TintlColor.x, TintlColor.y, TintlColor.z, TintlColor.w).xyzw;
                r1.xyzw = asuint((fxo_shader_fxo_precise_7092)).xyzw;
                precise float4 fxo_shader_fxo_precise_7267 = asfloat(r1.xyzx) * float4(lightMultipliers.x, lightMultipliers.y, lightMultipliers.z, lightMultipliers.w).xxxx;
                o3.xyz = (fxo_shader_fxo_precise_7267).xyz;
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
                r1.y = (asuint(v1.xxxx) >> ((8u).xxxx & 31u)).y;
                r1.z = (asuint(v1.xxxx) >> ((16u).xxxx & 31u)).z;
                r1.xy = (r1.yzyy & uint4(255u, 255u, 0u, 0u)).xy;
                r1.yz = asuint((float4(r1.xxyx))).yz;
                r0.w = (asuint(v1.xxxx) & (255u).xxxx).w;
                r1.x = asuint((float4(r0.wwww))).x;
                precise float4 fxo_shader_fxo_precise_1002 = mad(asfloat(r1.xyzx), float4(0.007874016f, 0.007874016f, 0.007874016f, 0.0f), float4(-1.0f, -1.0f, -1.0f, 0.0f));
                r1.xyz = asuint((fxo_shader_fxo_precise_1002)).xyz;
                precise float4 fxo_shader_fxo_precise_1166 = asfloat(r1.yyyy) * float4(g_world[1][0], g_world[1][1], g_world[1][2], g_world[1][3]).yzxy;
                r2.xyz = asuint((fxo_shader_fxo_precise_1166)).xyz;
                precise float4 fxo_shader_fxo_precise_1343 = mad(asfloat(r1.xxxx), float4(g_world[0][0], g_world[0][1], g_world[0][2], g_world[0][3]).yzyx, asfloat(r2.xyxz));
                r1.xyw = asuint((fxo_shader_fxo_precise_1343)).xyw;
                precise float4 fxo_shader_fxo_precise_1542 = mad(asfloat(r1.zzzz), float4(g_world[2][0], g_world[2][1], g_world[2][2], g_world[2][3]).yzxy, asfloat(r1.xywx));
                r1.xyz = asuint((fxo_shader_fxo_precise_1542)).xyz;
                r0.w = asuint((dot(asfloat(r1.xyzx).xyz, asfloat(r1.xyzx).xyz).xxxx)).w;
                r0.w = asuint((rsqrt(asfloat(r0.wwww)))).w;
                precise float4 fxo_shader_fxo_precise_1866 = asfloat(r0.wwww) * asfloat(r1.xxyz);
                r1.yzw = asuint((fxo_shader_fxo_precise_1866)).yzw;
                precise float4 fxo_shader_fxo_precise_1988 = asfloat(r0.yyyy) * float4(g_viewProjMat[1][0], g_viewProjMat[1][1], g_viewProjMat[1][2], g_viewProjMat[1][3]).xyzw;
                r2.xyzw = asuint((fxo_shader_fxo_precise_1988)).xyzw;
                precise float4 fxo_shader_fxo_precise_2191 = mad(asfloat(r0.xxxx), float4(g_viewProjMat[0][0], g_viewProjMat[0][1], g_viewProjMat[0][2], g_viewProjMat[0][3]).xyzw, asfloat(r2.xyzw));
                r2.xyzw = asuint((fxo_shader_fxo_precise_2191)).xyzw;
                precise float4 fxo_shader_fxo_precise_2416 = mad(asfloat(r0.zzzz), float4(g_viewProjMat[2][0], g_viewProjMat[2][1], g_viewProjMat[2][2], g_viewProjMat[2][3]).xyzw, asfloat(r2.xyzw));
                r2.xyzw = asuint((fxo_shader_fxo_precise_2416)).xyzw;
                precise float4 fxo_shader_fxo_precise_2641 = asfloat(r2.xyzw) + float4(g_viewProjMat[3][0], g_viewProjMat[3][1], g_viewProjMat[3][2], g_viewProjMat[3][3]).xyzw;
                r2.xyzw = asuint((fxo_shader_fxo_precise_2641)).xyzw;
                precise float4 fxo_shader_fxo_precise_2844 = asfloat(r2.zzzz) + (-float4(diffuseUVSpeedAlphaOffset.x, diffuseUVSpeedAlphaOffset.y, diffuseUVSpeedAlphaOffset.z, diffuseUVSpeedAlphaOffset.w).wwww);
                o0.z = (fxo_shader_fxo_precise_2844).z;
                precise float4 fxo_shader_fxo_precise_3068 = v3.xyxx + float4(distortion_UV_Speed_Amount.x, distortion_UV_Speed_Amount.y, distortion_UV_Speed_Amount.z, distortion_UV_Speed_Amount.w).xyxx;
                o2.xy = (fxo_shader_fxo_precise_3068).xy;
                precise float4 fxo_shader_fxo_precise_3286 = mad(v3.xxxy, float4(phase_UV_Speed_Scale.x, phase_UV_Speed_Scale.y, phase_UV_Speed_Scale.z, phase_UV_Speed_Scale.w).zzzw, float4(phase_UV_Speed_Scale.x, phase_UV_Speed_Scale.y, phase_UV_Speed_Scale.z, phase_UV_Speed_Scale.w).xxxy);
                o1.zw = (fxo_shader_fxo_precise_3286).zw;
                precise float4 fxo_shader_fxo_precise_3593 = mad(v3.xxxy, float4(opacity_UV_Speed_Scale.x, opacity_UV_Speed_Scale.y, opacity_UV_Speed_Scale.z, opacity_UV_Speed_Scale.w).zzzw, float4(opacity_UV_Speed_Scale.x, opacity_UV_Speed_Scale.y, opacity_UV_Speed_Scale.z, opacity_UV_Speed_Scale.w).xxxy);
                o2.zw = (fxo_shader_fxo_precise_3593).zw;
                precise float4 fxo_shader_fxo_precise_3916 = v3.xyxx + float4(diffuseUVSpeedAlphaOffset.x, diffuseUVSpeedAlphaOffset.y, diffuseUVSpeedAlphaOffset.z, diffuseUVSpeedAlphaOffset.w).xyxx;
                o1.xy = (fxo_shader_fxo_precise_3916).xy;
                precise float4 fxo_shader_fxo_precise_4130 = float4(g_HDRParams.x, g_HDRParams.y, g_HDRParams.z, g_HDRParams.w).yyyy * float4(g_sunLight.m_color.x, g_sunLight.m_color.y, g_sunLight.m_color.z, g_sunLight.m_color.w).xyzx;
                r3.xyz = asuint((fxo_shader_fxo_precise_4130)).xyz;
                r1.x = asuint(((1.0f).xxxx)).x;
                r4.x = asuint((dot(float4(g_sh9[0].x, g_sh9[0].y, g_sh9[0].z, g_sh9[0].w).xyzw.xyzw, asfloat(r1.xyzw).xyzw).xxxx)).x;
                r4.y = asuint((dot(float4(g_sh9[1].x, g_sh9[1].y, g_sh9[1].z, g_sh9[1].w).xyzw.xyzw, asfloat(r1.xyzw).xyzw).xxxx)).y;
                r4.z = asuint((dot(float4(g_sh9[2].x, g_sh9[2].y, g_sh9[2].z, g_sh9[2].w).xyzw.xyzw, asfloat(r1.xyzw).xyzw).xxxx)).z;
                r1.xyz = asuint((max(asfloat(r4.xyzx), float4(1e-04f, 1e-04f, 1e-04f, 0.0f)))).xyz;
                precise float4 fxo_shader_fxo_precise_4872 = asfloat(r1.xyzx) * float4(lightMultipliers.x, lightMultipliers.y, lightMultipliers.z, lightMultipliers.w).zzzz;
                r1.xyz = asuint((fxo_shader_fxo_precise_4872)).xyz;
                precise float4 fxo_shader_fxo_precise_5069 = mad(float4(lightMultipliers.x, lightMultipliers.y, lightMultipliers.z, lightMultipliers.w).yyyy, asfloat(r3.xyzx), asfloat(r1.xyzx));
                r1.xyz = asuint((fxo_shader_fxo_precise_5069)).xyz;
                precise float4 fxo_shader_fxo_precise_5288 = asfloat(r1.xyzx) + float4(g_visibilityTunnelCompensation, selfIllumLight.x, selfIllumLight.y, selfIllumLight.z).yzwy;
                r1.xyz = asuint((fxo_shader_fxo_precise_5288)).xyz;
                precise float4 fxo_shader_fxo_precise_5491 = asfloat(r1.xyzx) * v2.xyzx;
                r1.xyz = asuint((fxo_shader_fxo_precise_5491)).xyz;
                r1.w = asuint((v2.wwww)).w;
                precise float4 fxo_shader_fxo_precise_5636 = asfloat(r1.xyzw) * float4(TintlColor.x, TintlColor.y, TintlColor.z, TintlColor.w).xyzw;
                r1.xyzw = asuint((fxo_shader_fxo_precise_5636)).xyzw;
                precise float4 fxo_shader_fxo_precise_5811 = asfloat(r1.xyzx) * float4(lightMultipliers.x, lightMultipliers.y, lightMultipliers.z, lightMultipliers.w).xxxx;
                o3.xyz = (fxo_shader_fxo_precise_5811).xyz;
            }
        }
        else {
            if (fxo_selection0 == true) {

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
                r1.y = (asuint(v1.xxxx) >> ((8u).xxxx & 31u)).y;
                r1.z = (asuint(v1.xxxx) >> ((16u).xxxx & 31u)).z;
                r1.xy = (r1.yzyy & uint4(255u, 255u, 0u, 0u)).xy;
                r1.yz = asuint((float4(r1.xxyx))).yz;
                r0.w = (asuint(v1.xxxx) & (255u).xxxx).w;
                r1.x = asuint((float4(r0.wwww))).x;
                precise float4 fxo_shader_fxo_precise_1002 = mad(asfloat(r1.xyzx), float4(0.007874016f, 0.007874016f, 0.007874016f, 0.0f), float4(-1.0f, -1.0f, -1.0f, 0.0f));
                r1.xyz = asuint((fxo_shader_fxo_precise_1002)).xyz;
                precise float4 fxo_shader_fxo_precise_1166 = asfloat(r1.yyyy) * float4(g_world[1][0], g_world[1][1], g_world[1][2], g_world[1][3]).xyzx;
                r2.xyz = asuint((fxo_shader_fxo_precise_1166)).xyz;
                precise float4 fxo_shader_fxo_precise_1343 = mad(asfloat(r1.xxxx), float4(g_world[0][0], g_world[0][1], g_world[0][2], g_world[0][3]).xyxz, asfloat(r2.xyxz));
                r1.xyw = asuint((fxo_shader_fxo_precise_1343)).xyw;
                precise float4 fxo_shader_fxo_precise_1542 = mad(asfloat(r1.zzzz), float4(g_world[2][0], g_world[2][1], g_world[2][2], g_world[2][3]).xyzx, asfloat(r1.xywx));
                r1.xyz = asuint((fxo_shader_fxo_precise_1542)).xyz;
                r0.w = asuint((dot(asfloat(r1.xyzx).xyz, asfloat(r1.xyzx).xyz).xxxx)).w;
                r0.w = asuint((rsqrt(asfloat(r0.wwww)))).w;
                precise float4 fxo_shader_fxo_precise_1866 = asfloat(r0.wwww) * asfloat(r1.xyzx);
                r1.xyz = asuint((fxo_shader_fxo_precise_1866)).xyz;
                precise float4 fxo_shader_fxo_precise_1988 = asfloat(r0.yyyy) * float4(g_viewProjMat[1][0], g_viewProjMat[1][1], g_viewProjMat[1][2], g_viewProjMat[1][3]).xyzw;
                r2.xyzw = asuint((fxo_shader_fxo_precise_1988)).xyzw;
                precise float4 fxo_shader_fxo_precise_2191 = mad(asfloat(r0.xxxx), float4(g_viewProjMat[0][0], g_viewProjMat[0][1], g_viewProjMat[0][2], g_viewProjMat[0][3]).xyzw, asfloat(r2.xyzw));
                r2.xyzw = asuint((fxo_shader_fxo_precise_2191)).xyzw;
                precise float4 fxo_shader_fxo_precise_2416 = mad(asfloat(r0.zzzz), float4(g_viewProjMat[2][0], g_viewProjMat[2][1], g_viewProjMat[2][2], g_viewProjMat[2][3]).xyzw, asfloat(r2.xyzw));
                r2.xyzw = asuint((fxo_shader_fxo_precise_2416)).xyzw;
                precise float4 fxo_shader_fxo_precise_2641 = asfloat(r2.xyzw) + float4(g_viewProjMat[3][0], g_viewProjMat[3][1], g_viewProjMat[3][2], g_viewProjMat[3][3]).xyzw;
                r2.xyzw = asuint((fxo_shader_fxo_precise_2641)).xyzw;
                precise float4 fxo_shader_fxo_precise_2844 = asfloat(r2.zzzz) + (-float4(diffuseUVSpeedAlphaOffset.x, diffuseUVSpeedAlphaOffset.y, diffuseUVSpeedAlphaOffset.z, diffuseUVSpeedAlphaOffset.w).wwww);
                o0.z = (fxo_shader_fxo_precise_2844).z;
                precise float4 fxo_shader_fxo_precise_3068 = (-asfloat(r0.xyzx)) + float4(g_cameraPos.x, g_cameraPos.y, g_cameraPos.z, g_cameraPos.w).xyzx;
                r3.xyz = asuint((fxo_shader_fxo_precise_3068)).xyz;
                r0.w = asuint((dot(asfloat(r3.xyzx).xyz, asfloat(r3.xyzx).xyz).xxxx)).w;
                r0.w = asuint((rsqrt(asfloat(r0.wwww)))).w;
                precise float4 fxo_shader_fxo_precise_3373 = asfloat(r0.wwww) * asfloat(r3.xyzx);
                r3.xyz = asuint((fxo_shader_fxo_precise_3373)).xyz;
                r0.w = asuint((dot(asfloat(r3.xyzx).xyz, asfloat(r1.xyzx).xyz).xxxx)).w;
                precise float4 fxo_shader_fxo_precise_3572 = (-abs(asfloat(r0.wwww))) + (1.0f).xxxx;
                r0.w = asuint((fxo_shader_fxo_precise_3572)).w;
                r0.w = asuint((log2(asfloat(r0.wwww)))).w;
                precise float4 fxo_shader_fxo_precise_3739 = asfloat(r0.wwww) * float4(alphaFadeAmountFresnel.x, alphaFadeAmountFresnel.y, alphaFadeAmountFresnel.z, alphaFadeAmountFresnel.w).zzzz;
                r0.w = asuint((fxo_shader_fxo_precise_3739)).w;
                r0.w = asuint((exp2(asfloat(r0.wwww)))).w;
                precise float4 fxo_shader_fxo_precise_4003 = (-v2.xyzx) + float4(FreshnelColor.x, FreshnelColor.y, FreshnelColor.z, FreshnelColor.w).xyzx;
                r1.xyz = asuint((fxo_shader_fxo_precise_4003)).xyz;
                precise float4 fxo_shader_fxo_precise_4182 = mad((-v2.wwww), float4(alphaFadeAmountFresnel.x, alphaFadeAmountFresnel.y, alphaFadeAmountFresnel.z, alphaFadeAmountFresnel.w).wwww, (-v2.wwww));
                r1.w = asuint((fxo_shader_fxo_precise_4182)).w;
                precise float4 fxo_shader_fxo_precise_4409 = mad(asfloat(r0.wwww), asfloat(r1.xyzw), v2.xyzw);
                r1.xyzw = asuint((fxo_shader_fxo_precise_4409)).xyzw;
                precise float4 fxo_shader_fxo_precise_4546 = v3.xyxx + float4(distortion_UV_Speed_Amount.x, distortion_UV_Speed_Amount.y, distortion_UV_Speed_Amount.z, distortion_UV_Speed_Amount.w).xyxx;
                o2.xy = (fxo_shader_fxo_precise_4546).xy;
                precise float4 fxo_shader_fxo_precise_4764 = mad(v3.xxxy, float4(phase_UV_Speed_Scale.x, phase_UV_Speed_Scale.y, phase_UV_Speed_Scale.z, phase_UV_Speed_Scale.w).zzzw, float4(phase_UV_Speed_Scale.x, phase_UV_Speed_Scale.y, phase_UV_Speed_Scale.z, phase_UV_Speed_Scale.w).xxxy);
                o1.zw = (fxo_shader_fxo_precise_4764).zw;
                precise float4 fxo_shader_fxo_precise_5071 = mad(v3.xxxy, float4(opacity_UV_Speed_Scale.x, opacity_UV_Speed_Scale.y, opacity_UV_Speed_Scale.z, opacity_UV_Speed_Scale.w).zzzw, float4(opacity_UV_Speed_Scale.x, opacity_UV_Speed_Scale.y, opacity_UV_Speed_Scale.z, opacity_UV_Speed_Scale.w).xxxy);
                o2.zw = (fxo_shader_fxo_precise_5071).zw;
                precise float4 fxo_shader_fxo_precise_5394 = v3.xyxx + float4(diffuseUVSpeedAlphaOffset.x, diffuseUVSpeedAlphaOffset.y, diffuseUVSpeedAlphaOffset.z, diffuseUVSpeedAlphaOffset.w).xyxx;
                o1.xy = (fxo_shader_fxo_precise_5394).xy;
                precise float4 fxo_shader_fxo_precise_5608 = asfloat(r1.xyzw) * float4(TintlColor.x, TintlColor.y, TintlColor.z, TintlColor.w).xyzw;
                r1.xyzw = asuint((fxo_shader_fxo_precise_5608)).xyzw;
                precise float4 fxo_shader_fxo_precise_5783 = asfloat(r1.xyzx) * float4(lightMultipliers.x, lightMultipliers.y, lightMultipliers.z, lightMultipliers.w).xxxx;
                o3.xyz = (fxo_shader_fxo_precise_5783).xyz;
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
                precise float4 fxo_shader_fxo_precise_1565 = asfloat(r1.zzzz) + (-float4(diffuseUVSpeedAlphaOffset.x, diffuseUVSpeedAlphaOffset.y, diffuseUVSpeedAlphaOffset.z, diffuseUVSpeedAlphaOffset.w).wwww);
                o0.z = (fxo_shader_fxo_precise_1565).z;
                precise float4 fxo_shader_fxo_precise_1789 = v3.xyxx + float4(distortion_UV_Speed_Amount.x, distortion_UV_Speed_Amount.y, distortion_UV_Speed_Amount.z, distortion_UV_Speed_Amount.w).xyxx;
                o2.xy = (fxo_shader_fxo_precise_1789).xy;
                precise float4 fxo_shader_fxo_precise_2007 = mad(v3.xxxy, float4(phase_UV_Speed_Scale.x, phase_UV_Speed_Scale.y, phase_UV_Speed_Scale.z, phase_UV_Speed_Scale.w).zzzw, float4(phase_UV_Speed_Scale.x, phase_UV_Speed_Scale.y, phase_UV_Speed_Scale.z, phase_UV_Speed_Scale.w).xxxy);
                o1.zw = (fxo_shader_fxo_precise_2007).zw;
                precise float4 fxo_shader_fxo_precise_2314 = mad(v3.xxxy, float4(opacity_UV_Speed_Scale.x, opacity_UV_Speed_Scale.y, opacity_UV_Speed_Scale.z, opacity_UV_Speed_Scale.w).zzzw, float4(opacity_UV_Speed_Scale.x, opacity_UV_Speed_Scale.y, opacity_UV_Speed_Scale.z, opacity_UV_Speed_Scale.w).xxxy);
                o2.zw = (fxo_shader_fxo_precise_2314).zw;
                precise float4 fxo_shader_fxo_precise_2637 = v3.xyxx + float4(diffuseUVSpeedAlphaOffset.x, diffuseUVSpeedAlphaOffset.y, diffuseUVSpeedAlphaOffset.z, diffuseUVSpeedAlphaOffset.w).xyxx;
                o1.xy = (fxo_shader_fxo_precise_2637).xy;
                precise float4 fxo_shader_fxo_precise_2851 = v2.xyzw * float4(TintlColor.x, TintlColor.y, TintlColor.z, TintlColor.w).xyzw;
                r2.xyzw = asuint((fxo_shader_fxo_precise_2851)).xyzw;
                precise float4 fxo_shader_fxo_precise_3017 = asfloat(r2.xyzx) * float4(lightMultipliers.x, lightMultipliers.y, lightMultipliers.z, lightMultipliers.w).xxxx;
                o3.xyz = (fxo_shader_fxo_precise_3017).xyz;
                r0.w = asuint((asfloat((float4(0.0f, 0.0f, 0.0f, 0.0f) != float4(g_fogParams.m_colorEdgeFog.x, g_fogParams.m_colorEdgeFog.y, g_fogParams.m_colorEdgeFog.z, g_fogParams.m_colorEdgeFog.w).wwww) ? 0xffffffffu : 0u))).w;
                precise float4 fxo_shader_fxo_precise_3422 = asfloat(r0.xzxz) + (-float4(g_fogParams.m_innerBB.x, g_fogParams.m_innerBB.y, g_fogParams.m_innerBB.z, g_fogParams.m_innerBB.w).xyzw);
                r3.xyzw = asuint((fxo_shader_fxo_precise_3422)).xyzw;
                precise float4 fxo_shader_fxo_precise_3644 = saturate(asfloat(r3.xyzw) * float4(g_fogParams.m_outerBB.x, g_fogParams.m_outerBB.y, g_fogParams.m_outerBB.z, g_fogParams.m_outerBB.w).xyzw);
                r3.xyzw = asuint((fxo_shader_fxo_precise_3644)).xyzw;
                r2.xy = asuint((max(asfloat(r3.ywyy), asfloat(r3.xzxx)))).xy;
                r1.z = asuint((max(asfloat(r2.yyyy), asfloat(r2.xxxx)))).z;
                precise float4 fxo_shader_fxo_precise_4003 = mad((-asfloat(r0.yyyy)), (0.001f).xxxx, float4(g_fogParams.m_scatterStartEnabled.x, g_fogParams.m_scatterStartEnabled.y, g_fogParams.m_scatterStartEnabled.z, g_fogParams.m_scatterStartEnabled.w).zzzz);
                r2.x = asuint((fxo_shader_fxo_precise_4003)).x;
                precise float4 fxo_shader_fxo_precise_4283 = saturate(asfloat(r2.xxxx) * float4(g_fogParams.m_scatterStartEnabled.x, g_fogParams.m_scatterStartEnabled.y, g_fogParams.m_scatterStartEnabled.z, g_fogParams.m_scatterStartEnabled.w).wwww);
                r2.x = asuint((fxo_shader_fxo_precise_4283)).x;
                precise float4 fxo_shader_fxo_precise_4554 = asfloat(r1.zzzz) * asfloat(r2.xxxx);
                r1.z = asuint((fxo_shader_fxo_precise_4554)).z;
            }
        }
    }
    if (fxo_selection2 == true) {
        if (fxo_selection1 == true) {
            if (fxo_selection0 == true) {
                r0.w = asuint((asfloat((float4(0.0f, 0.0f, 0.0f, 0.0f) != float4(g_fogParams.m_colorEdgeFog.x, g_fogParams.m_colorEdgeFog.y, g_fogParams.m_colorEdgeFog.z, g_fogParams.m_colorEdgeFog.w).wwww) ? 0xffffffffu : 0u))).w;
                precise float4 fxo_shader_fxo_precise_8100 = asfloat(r0.xzxz) + (-float4(g_fogParams.m_innerBB.x, g_fogParams.m_innerBB.y, g_fogParams.m_innerBB.z, g_fogParams.m_innerBB.w).xyzw);
                r3.xyzw = asuint((fxo_shader_fxo_precise_8100)).xyzw;
                precise float4 fxo_shader_fxo_precise_8322 = saturate(asfloat(r3.xyzw) * float4(g_fogParams.m_outerBB.x, g_fogParams.m_outerBB.y, g_fogParams.m_outerBB.z, g_fogParams.m_outerBB.w).xyzw);
                r3.xyzw = asuint((fxo_shader_fxo_precise_8322)).xyzw;
                r1.xy = asuint((max(asfloat(r3.ywyy), asfloat(r3.xzxx)))).xy;
                r1.x = asuint((max(asfloat(r1.yyyy), asfloat(r1.xxxx)))).x;
                precise float4 fxo_shader_fxo_precise_8681 = mad((-asfloat(r0.yyyy)), (0.001f).xxxx, float4(g_fogParams.m_scatterStartEnabled.x, g_fogParams.m_scatterStartEnabled.y, g_fogParams.m_scatterStartEnabled.z, g_fogParams.m_scatterStartEnabled.w).zzzz);
                r1.y = asuint((fxo_shader_fxo_precise_8681)).y;
                precise float4 fxo_shader_fxo_precise_8962 = saturate(asfloat(r1.yyyy) * float4(g_fogParams.m_scatterStartEnabled.x, g_fogParams.m_scatterStartEnabled.y, g_fogParams.m_scatterStartEnabled.z, g_fogParams.m_scatterStartEnabled.w).wwww);
                r1.y = asuint((fxo_shader_fxo_precise_8962)).y;
                precise float4 fxo_shader_fxo_precise_9233 = asfloat(r1.yyyy) * asfloat(r1.xxxx);
                r1.x = asuint((fxo_shader_fxo_precise_9233)).x;
                r0.w = (r0.wwww & r1.xxxx).w;
                r1.x = asuint((max(float4(g_fogParams.m_scatterColorSunExp.x, g_fogParams.m_scatterColorSunExp.y, g_fogParams.m_scatterColorSunExp.z, g_fogParams.m_scatterColorSunExp.w).wwww, (1e-04f).xxxx))).x;
                precise float4 fxo_shader_fxo_precise_9583 = asfloat(r0.xyzx) + (-float4(g_cameraPos.x, g_cameraPos.y, g_cameraPos.z, g_cameraPos.w).xyzx);
                r3.xyz = asuint((fxo_shader_fxo_precise_9583)).xyz;
                r1.y = asuint((dot(asfloat(r3.xyzx).xyz, asfloat(r3.xyzx).xyz).xxxx)).y;
                r1.z = asuint((rsqrt(asfloat(r1.yyyy)))).z;
                precise float4 fxo_shader_fxo_precise_9888 = asfloat(r1.zzzz) * asfloat(r3.xxyz);
                r3.xzw = asuint((fxo_shader_fxo_precise_9888)).xzw;
                r2.z = asuint((asfloat(((0.001f).xxxx < abs(asfloat(r3.yyyy))) ? 0xffffffffu : 0u))).z;
                r2.z = asuint((asuint(asfloat(r2.zzzz)) != 0u ? asfloat(r3.yyyy) : (0.001f).xxxx)).z;
                precise float4 fxo_shader_fxo_precise_10188 = asfloat(r2.zzzz) * float4(g_fogParams.m_densityHeightFalloffDistance.x, g_fogParams.m_densityHeightFalloffDistance.y, g_fogParams.m_densityHeightFalloffDistance.z, g_fogParams.m_densityHeightFalloffDistance.w).yyyy;
                r2.z = asuint((fxo_shader_fxo_precise_10188)).z;
                r3.y = asuint((exp2((-asfloat(r2.zzzz))))).y;
                precise float4 fxo_shader_fxo_precise_10537 = (-asfloat(r3.yyyy)) + (1.0f).xxxx;
                r3.y = asuint((fxo_shader_fxo_precise_10537)).y;
                precise float4 fxo_shader_fxo_precise_10655 = asfloat(r3.yyyy) * float4(g_fogParamsView.x, g_fogParamsView.y, g_fogParamsView.z, g_fogParamsView.w).xxxx;
                r3.y = asuint((fxo_shader_fxo_precise_10655)).y;
                precise float4 fxo_shader_fxo_precise_10846 = asfloat(r3.yyyy) / asfloat(r2.zzzz);
                r2.z = asuint((fxo_shader_fxo_precise_10846)).z;
                precise float4 fxo_shader_fxo_precise_10966 = mad(asfloat(r1.yyyy), asfloat(r1.zzzz), (-float4(g_fogParams.m_densityHeightFalloffDistance.x, g_fogParams.m_densityHeightFalloffDistance.y, g_fogParams.m_densityHeightFalloffDistance.z, g_fogParams.m_densityHeightFalloffDistance.w).zzzz));
                r3.y = asuint((fxo_shader_fxo_precise_10966)).y;
                r3.y = asuint((max(asfloat(r3.yyyy), (0.0f).xxxx))).y;
                precise float4 fxo_shader_fxo_precise_11349 = asfloat(r2.zzzz) * asfloat(r3.yyyy);
                r3.y = asuint((fxo_shader_fxo_precise_11349)).y;
                r3.x = asuint((saturate(dot(asfloat(r3.xzwx).xyz, (-float4(g_sunLight.m_dir.x, g_sunLight.m_dir.y, g_sunLight.m_dir.z, 0.0f).xyzx).xyz).xxxx))).x;
                r3.x = asuint((log2(asfloat(r3.xxxx)))).x;
                precise float4 fxo_shader_fxo_precise_11667 = asfloat(r1.xxxx) * asfloat(r3.xxxx);
                r1.x = asuint((fxo_shader_fxo_precise_11667)).x;
                r1.x = asuint((exp2(asfloat(r1.xxxx)))).x;
                precise float4 fxo_shader_fxo_precise_11834 = asfloat(r1.xxxx) * float4(g_fogParams.m_scatterColorSunExp.x, g_fogParams.m_scatterColorSunExp.y, g_fogParams.m_scatterColorSunExp.z, g_fogParams.m_scatterColorSunExp.w).xxyz;
                r3.xzw = asuint((fxo_shader_fxo_precise_11834)).xzw;
                precise float4 fxo_shader_fxo_precise_12097 = mad(asfloat(r1.yyyy), asfloat(r1.zzzz), (-float4(g_fogParams.m_scatterStartEnabled.x, g_fogParams.m_scatterStartEnabled.y, g_fogParams.m_scatterStartEnabled.z, g_fogParams.m_scatterStartEnabled.w).xxxx));
                r1.x = asuint((fxo_shader_fxo_precise_12097)).x;
                r1.x = asuint((max(asfloat(r1.xxxx), (0.0f).xxxx))).x;
                precise float4 fxo_shader_fxo_precise_12444 = asfloat(r1.xxxx) * asfloat(r2.zzzz);
                r1.x = asuint((fxo_shader_fxo_precise_12444)).x;
                r1.x = asuint((exp2((-asfloat(r1.xxxx))))).x;
                r1.x = asuint((min(asfloat(r1.xxxx), (1.0f).xxxx))).x;
                precise float4 fxo_shader_fxo_precise_12673 = (-asfloat(r1.xxxx)) + (1.0f).xxxx;
                r1.x = asuint((fxo_shader_fxo_precise_12673)).x;
                precise float4 fxo_shader_fxo_precise_12791 = (-asfloat(r1.xxxx)) + (1.0f).xxxx;
                r1.z = asuint((fxo_shader_fxo_precise_12791)).z;
                precise float4 fxo_shader_fxo_precise_12909 = mad(asfloat(r0.wwww), asfloat(r1.zzzz), asfloat(r1.xxxx));
                r1.x = asuint((fxo_shader_fxo_precise_12909)).x;
                precise float4 fxo_shader_fxo_precise_13051 = asfloat(r1.xxxx) * asfloat(r3.xxzw);
                r3.xzw = asuint((fxo_shader_fxo_precise_13051)).xzw;
                r1.x = asuint((exp2((-asfloat(r3.yyyy))))).x;
                r1.x = asuint((min(asfloat(r1.xxxx), (1.0f).xxxx))).x;
                precise float4 fxo_shader_fxo_precise_13284 = (-asfloat(r1.xxxx)) + (1.0f).xxxx;
                r1.x = asuint((fxo_shader_fxo_precise_13284)).x;
                precise float4 fxo_shader_fxo_precise_13402 = (-asfloat(r1.xxxx)) + (1.0f).xxxx;
                r1.z = asuint((fxo_shader_fxo_precise_13402)).z;
                precise float4 fxo_shader_fxo_precise_13520 = mad(asfloat(r0.wwww), asfloat(r1.zzzz), asfloat(r1.xxxx));
                r0.w = asuint((fxo_shader_fxo_precise_13520)).w;
                precise float4 fxo_shader_fxo_precise_13662 = mad(float4(g_fogParams.m_colorEdgeFog.x, g_fogParams.m_colorEdgeFog.y, g_fogParams.m_colorEdgeFog.z, g_fogParams.m_colorEdgeFog.w).xyzx, asfloat(r0.wwww), asfloat(r3.xzwx));
                r3.xyz = asuint((fxo_shader_fxo_precise_13662)).xyz;
                precise float4 fxo_shader_fxo_precise_13923 = asfloat(r3.xyzx) * float4(g_fogParams.m_scatterStartEnabled.x, g_fogParams.m_scatterStartEnabled.y, g_fogParams.m_scatterStartEnabled.z, g_fogParams.m_scatterStartEnabled.w).yyyy;
                r3.xyz = asuint((fxo_shader_fxo_precise_13923)).xyz;
                precise float4 fxo_shader_fxo_precise_14190 = mad((-asfloat(r0.wwww)), float4(g_fogParams.m_scatterStartEnabled.x, g_fogParams.m_scatterStartEnabled.y, g_fogParams.m_scatterStartEnabled.z, g_fogParams.m_scatterStartEnabled.w).yyyy, (1.0f).xxxx);
                r3.w = asuint((fxo_shader_fxo_precise_14190)).w;
            }
            else {
                r0.w = asuint((asfloat((float4(0.0f, 0.0f, 0.0f, 0.0f) != float4(g_fogParams.m_colorEdgeFog.x, g_fogParams.m_colorEdgeFog.y, g_fogParams.m_colorEdgeFog.z, g_fogParams.m_colorEdgeFog.w).wwww) ? 0xffffffffu : 0u))).w;
                precise float4 fxo_shader_fxo_precise_6644 = asfloat(r0.xzxz) + (-float4(g_fogParams.m_innerBB.x, g_fogParams.m_innerBB.y, g_fogParams.m_innerBB.z, g_fogParams.m_innerBB.w).xyzw);
                r3.xyzw = asuint((fxo_shader_fxo_precise_6644)).xyzw;
                precise float4 fxo_shader_fxo_precise_6866 = saturate(asfloat(r3.xyzw) * float4(g_fogParams.m_outerBB.x, g_fogParams.m_outerBB.y, g_fogParams.m_outerBB.z, g_fogParams.m_outerBB.w).xyzw);
                r3.xyzw = asuint((fxo_shader_fxo_precise_6866)).xyzw;
                r1.xy = asuint((max(asfloat(r3.ywyy), asfloat(r3.xzxx)))).xy;
                r1.x = asuint((max(asfloat(r1.yyyy), asfloat(r1.xxxx)))).x;
                precise float4 fxo_shader_fxo_precise_7225 = mad((-asfloat(r0.yyyy)), (0.001f).xxxx, float4(g_fogParams.m_scatterStartEnabled.x, g_fogParams.m_scatterStartEnabled.y, g_fogParams.m_scatterStartEnabled.z, g_fogParams.m_scatterStartEnabled.w).zzzz);
                r1.y = asuint((fxo_shader_fxo_precise_7225)).y;
                precise float4 fxo_shader_fxo_precise_7506 = saturate(asfloat(r1.yyyy) * float4(g_fogParams.m_scatterStartEnabled.x, g_fogParams.m_scatterStartEnabled.y, g_fogParams.m_scatterStartEnabled.z, g_fogParams.m_scatterStartEnabled.w).wwww);
                r1.y = asuint((fxo_shader_fxo_precise_7506)).y;
                precise float4 fxo_shader_fxo_precise_7777 = asfloat(r1.yyyy) * asfloat(r1.xxxx);
                r1.x = asuint((fxo_shader_fxo_precise_7777)).x;
                r0.w = (r0.wwww & r1.xxxx).w;
                r1.x = asuint((max(float4(g_fogParams.m_scatterColorSunExp.x, g_fogParams.m_scatterColorSunExp.y, g_fogParams.m_scatterColorSunExp.z, g_fogParams.m_scatterColorSunExp.w).wwww, (1e-04f).xxxx))).x;
                precise float4 fxo_shader_fxo_precise_8127 = asfloat(r0.xyzx) + (-float4(g_cameraPos.x, g_cameraPos.y, g_cameraPos.z, g_cameraPos.w).xyzx);
                r3.xyz = asuint((fxo_shader_fxo_precise_8127)).xyz;
                r1.y = asuint((dot(asfloat(r3.xyzx).xyz, asfloat(r3.xyzx).xyz).xxxx)).y;
                r1.z = asuint((rsqrt(asfloat(r1.yyyy)))).z;
                precise float4 fxo_shader_fxo_precise_8432 = asfloat(r1.zzzz) * asfloat(r3.xxyz);
                r3.xzw = asuint((fxo_shader_fxo_precise_8432)).xzw;
                r2.z = asuint((asfloat(((0.001f).xxxx < abs(asfloat(r3.yyyy))) ? 0xffffffffu : 0u))).z;
                r2.z = asuint((asuint(asfloat(r2.zzzz)) != 0u ? asfloat(r3.yyyy) : (0.001f).xxxx)).z;
                precise float4 fxo_shader_fxo_precise_8732 = asfloat(r2.zzzz) * float4(g_fogParams.m_densityHeightFalloffDistance.x, g_fogParams.m_densityHeightFalloffDistance.y, g_fogParams.m_densityHeightFalloffDistance.z, g_fogParams.m_densityHeightFalloffDistance.w).yyyy;
                r2.z = asuint((fxo_shader_fxo_precise_8732)).z;
                r3.y = asuint((exp2((-asfloat(r2.zzzz))))).y;
                precise float4 fxo_shader_fxo_precise_9079 = (-asfloat(r3.yyyy)) + (1.0f).xxxx;
                r3.y = asuint((fxo_shader_fxo_precise_9079)).y;
                precise float4 fxo_shader_fxo_precise_9195 = asfloat(r3.yyyy) * float4(g_fogParamsView.x, g_fogParamsView.y, g_fogParamsView.z, g_fogParamsView.w).xxxx;
                r3.y = asuint((fxo_shader_fxo_precise_9195)).y;
                precise float4 fxo_shader_fxo_precise_9384 = asfloat(r3.yyyy) / asfloat(r2.zzzz);
                r2.z = asuint((fxo_shader_fxo_precise_9384)).z;
                precise float4 fxo_shader_fxo_precise_9502 = mad(asfloat(r1.yyyy), asfloat(r1.zzzz), (-float4(g_fogParams.m_densityHeightFalloffDistance.x, g_fogParams.m_densityHeightFalloffDistance.y, g_fogParams.m_densityHeightFalloffDistance.z, g_fogParams.m_densityHeightFalloffDistance.w).zzzz));
                r3.y = asuint((fxo_shader_fxo_precise_9502)).y;
                r3.y = asuint((max(asfloat(r3.yyyy), (0.0f).xxxx))).y;
                precise float4 fxo_shader_fxo_precise_9883 = asfloat(r2.zzzz) * asfloat(r3.yyyy);
                r3.y = asuint((fxo_shader_fxo_precise_9883)).y;
                r3.x = asuint((saturate(dot(asfloat(r3.xzwx).xyz, (-float4(g_sunLight.m_dir.x, g_sunLight.m_dir.y, g_sunLight.m_dir.z, 0.0f).xyzx).xyz).xxxx))).x;
                r3.x = asuint((log2(asfloat(r3.xxxx)))).x;
                precise float4 fxo_shader_fxo_precise_10199 = asfloat(r1.xxxx) * asfloat(r3.xxxx);
                r1.x = asuint((fxo_shader_fxo_precise_10199)).x;
                r1.x = asuint((exp2(asfloat(r1.xxxx)))).x;
                precise float4 fxo_shader_fxo_precise_10366 = asfloat(r1.xxxx) * float4(g_fogParams.m_scatterColorSunExp.x, g_fogParams.m_scatterColorSunExp.y, g_fogParams.m_scatterColorSunExp.z, g_fogParams.m_scatterColorSunExp.w).xxyz;
                r3.xzw = asuint((fxo_shader_fxo_precise_10366)).xzw;
                precise float4 fxo_shader_fxo_precise_10629 = mad(asfloat(r1.yyyy), asfloat(r1.zzzz), (-float4(g_fogParams.m_scatterStartEnabled.x, g_fogParams.m_scatterStartEnabled.y, g_fogParams.m_scatterStartEnabled.z, g_fogParams.m_scatterStartEnabled.w).xxxx));
                r1.x = asuint((fxo_shader_fxo_precise_10629)).x;
                r1.x = asuint((max(asfloat(r1.xxxx), (0.0f).xxxx))).x;
                precise float4 fxo_shader_fxo_precise_10976 = asfloat(r1.xxxx) * asfloat(r2.zzzz);
                r1.x = asuint((fxo_shader_fxo_precise_10976)).x;
                r1.x = asuint((exp2((-asfloat(r1.xxxx))))).x;
                r1.x = asuint((min(asfloat(r1.xxxx), (1.0f).xxxx))).x;
                precise float4 fxo_shader_fxo_precise_11205 = (-asfloat(r1.xxxx)) + (1.0f).xxxx;
                r1.x = asuint((fxo_shader_fxo_precise_11205)).x;
                precise float4 fxo_shader_fxo_precise_11323 = (-asfloat(r1.xxxx)) + (1.0f).xxxx;
                r1.z = asuint((fxo_shader_fxo_precise_11323)).z;
                precise float4 fxo_shader_fxo_precise_11441 = mad(asfloat(r0.wwww), asfloat(r1.zzzz), asfloat(r1.xxxx));
                r1.x = asuint((fxo_shader_fxo_precise_11441)).x;
                precise float4 fxo_shader_fxo_precise_11583 = asfloat(r1.xxxx) * asfloat(r3.xxzw);
                r3.xzw = asuint((fxo_shader_fxo_precise_11583)).xzw;
                r1.x = asuint((exp2((-asfloat(r3.yyyy))))).x;
                r1.x = asuint((min(asfloat(r1.xxxx), (1.0f).xxxx))).x;
                precise float4 fxo_shader_fxo_precise_11816 = (-asfloat(r1.xxxx)) + (1.0f).xxxx;
                r1.x = asuint((fxo_shader_fxo_precise_11816)).x;
                precise float4 fxo_shader_fxo_precise_11934 = (-asfloat(r1.xxxx)) + (1.0f).xxxx;
                r1.z = asuint((fxo_shader_fxo_precise_11934)).z;
                precise float4 fxo_shader_fxo_precise_12052 = mad(asfloat(r0.wwww), asfloat(r1.zzzz), asfloat(r1.xxxx));
                r0.w = asuint((fxo_shader_fxo_precise_12052)).w;
                precise float4 fxo_shader_fxo_precise_12194 = mad(float4(g_fogParams.m_colorEdgeFog.x, g_fogParams.m_colorEdgeFog.y, g_fogParams.m_colorEdgeFog.z, g_fogParams.m_colorEdgeFog.w).xyzx, asfloat(r0.wwww), asfloat(r3.xzwx));
                r3.xyz = asuint((fxo_shader_fxo_precise_12194)).xyz;
                precise float4 fxo_shader_fxo_precise_12455 = asfloat(r3.xyzx) * float4(g_fogParams.m_scatterStartEnabled.x, g_fogParams.m_scatterStartEnabled.y, g_fogParams.m_scatterStartEnabled.z, g_fogParams.m_scatterStartEnabled.w).yyyy;
                r3.xyz = asuint((fxo_shader_fxo_precise_12455)).xyz;
                precise float4 fxo_shader_fxo_precise_12722 = mad((-asfloat(r0.wwww)), float4(g_fogParams.m_scatterStartEnabled.x, g_fogParams.m_scatterStartEnabled.y, g_fogParams.m_scatterStartEnabled.z, g_fogParams.m_scatterStartEnabled.w).yyyy, (1.0f).xxxx);
                r3.w = asuint((fxo_shader_fxo_precise_12722)).w;
            }
        }
        else {
            if (fxo_selection0 == true) {
                r0.w = asuint((asfloat((float4(0.0f, 0.0f, 0.0f, 0.0f) != float4(g_fogParams.m_colorEdgeFog.x, g_fogParams.m_colorEdgeFog.y, g_fogParams.m_colorEdgeFog.z, g_fogParams.m_colorEdgeFog.w).wwww) ? 0xffffffffu : 0u))).w;
                precise float4 fxo_shader_fxo_precise_6615 = asfloat(r0.xzxz) + (-float4(g_fogParams.m_innerBB.x, g_fogParams.m_innerBB.y, g_fogParams.m_innerBB.z, g_fogParams.m_innerBB.w).xyzw);
                r3.xyzw = asuint((fxo_shader_fxo_precise_6615)).xyzw;
                precise float4 fxo_shader_fxo_precise_6837 = saturate(asfloat(r3.xyzw) * float4(g_fogParams.m_outerBB.x, g_fogParams.m_outerBB.y, g_fogParams.m_outerBB.z, g_fogParams.m_outerBB.w).xyzw);
                r3.xyzw = asuint((fxo_shader_fxo_precise_6837)).xyzw;
                r1.xy = asuint((max(asfloat(r3.ywyy), asfloat(r3.xzxx)))).xy;
                r1.x = asuint((max(asfloat(r1.yyyy), asfloat(r1.xxxx)))).x;
                precise float4 fxo_shader_fxo_precise_7196 = mad((-asfloat(r0.yyyy)), (0.001f).xxxx, float4(g_fogParams.m_scatterStartEnabled.x, g_fogParams.m_scatterStartEnabled.y, g_fogParams.m_scatterStartEnabled.z, g_fogParams.m_scatterStartEnabled.w).zzzz);
                r1.y = asuint((fxo_shader_fxo_precise_7196)).y;
                precise float4 fxo_shader_fxo_precise_7477 = saturate(asfloat(r1.yyyy) * float4(g_fogParams.m_scatterStartEnabled.x, g_fogParams.m_scatterStartEnabled.y, g_fogParams.m_scatterStartEnabled.z, g_fogParams.m_scatterStartEnabled.w).wwww);
                r1.y = asuint((fxo_shader_fxo_precise_7477)).y;
                precise float4 fxo_shader_fxo_precise_7748 = asfloat(r1.yyyy) * asfloat(r1.xxxx);
                r1.x = asuint((fxo_shader_fxo_precise_7748)).x;
                r0.w = (r0.wwww & r1.xxxx).w;
                r1.x = asuint((max(float4(g_fogParams.m_scatterColorSunExp.x, g_fogParams.m_scatterColorSunExp.y, g_fogParams.m_scatterColorSunExp.z, g_fogParams.m_scatterColorSunExp.w).wwww, (1e-04f).xxxx))).x;
                precise float4 fxo_shader_fxo_precise_8098 = asfloat(r0.xyzx) + (-float4(g_cameraPos.x, g_cameraPos.y, g_cameraPos.z, g_cameraPos.w).xyzx);
                r3.xyz = asuint((fxo_shader_fxo_precise_8098)).xyz;
                r1.y = asuint((dot(asfloat(r3.xyzx).xyz, asfloat(r3.xyzx).xyz).xxxx)).y;
                r1.z = asuint((rsqrt(asfloat(r1.yyyy)))).z;
                precise float4 fxo_shader_fxo_precise_8403 = asfloat(r1.zzzz) * asfloat(r3.xxyz);
                r3.xzw = asuint((fxo_shader_fxo_precise_8403)).xzw;
                r2.z = asuint((asfloat(((0.001f).xxxx < abs(asfloat(r3.yyyy))) ? 0xffffffffu : 0u))).z;
                r2.z = asuint((asuint(asfloat(r2.zzzz)) != 0u ? asfloat(r3.yyyy) : (0.001f).xxxx)).z;
                precise float4 fxo_shader_fxo_precise_8703 = asfloat(r2.zzzz) * float4(g_fogParams.m_densityHeightFalloffDistance.x, g_fogParams.m_densityHeightFalloffDistance.y, g_fogParams.m_densityHeightFalloffDistance.z, g_fogParams.m_densityHeightFalloffDistance.w).yyyy;
                r2.z = asuint((fxo_shader_fxo_precise_8703)).z;
                r3.y = asuint((exp2((-asfloat(r2.zzzz))))).y;
                precise float4 fxo_shader_fxo_precise_9050 = (-asfloat(r3.yyyy)) + (1.0f).xxxx;
                r3.y = asuint((fxo_shader_fxo_precise_9050)).y;
                precise float4 fxo_shader_fxo_precise_9166 = asfloat(r3.yyyy) * float4(g_fogParamsView.x, g_fogParamsView.y, g_fogParamsView.z, g_fogParamsView.w).xxxx;
                r3.y = asuint((fxo_shader_fxo_precise_9166)).y;
                precise float4 fxo_shader_fxo_precise_9355 = asfloat(r3.yyyy) / asfloat(r2.zzzz);
                r2.z = asuint((fxo_shader_fxo_precise_9355)).z;
                precise float4 fxo_shader_fxo_precise_9473 = mad(asfloat(r1.yyyy), asfloat(r1.zzzz), (-float4(g_fogParams.m_densityHeightFalloffDistance.x, g_fogParams.m_densityHeightFalloffDistance.y, g_fogParams.m_densityHeightFalloffDistance.z, g_fogParams.m_densityHeightFalloffDistance.w).zzzz));
                r3.y = asuint((fxo_shader_fxo_precise_9473)).y;
                r3.y = asuint((max(asfloat(r3.yyyy), (0.0f).xxxx))).y;
                precise float4 fxo_shader_fxo_precise_9854 = asfloat(r2.zzzz) * asfloat(r3.yyyy);
                r3.y = asuint((fxo_shader_fxo_precise_9854)).y;
                r3.x = asuint((saturate(dot(asfloat(r3.xzwx).xyz, (-float4(g_sunLight.m_dir.x, g_sunLight.m_dir.y, g_sunLight.m_dir.z, 0.0f).xyzx).xyz).xxxx))).x;
                r3.x = asuint((log2(asfloat(r3.xxxx)))).x;
                precise float4 fxo_shader_fxo_precise_10170 = asfloat(r1.xxxx) * asfloat(r3.xxxx);
                r1.x = asuint((fxo_shader_fxo_precise_10170)).x;
                r1.x = asuint((exp2(asfloat(r1.xxxx)))).x;
                precise float4 fxo_shader_fxo_precise_10337 = asfloat(r1.xxxx) * float4(g_fogParams.m_scatterColorSunExp.x, g_fogParams.m_scatterColorSunExp.y, g_fogParams.m_scatterColorSunExp.z, g_fogParams.m_scatterColorSunExp.w).xxyz;
                r3.xzw = asuint((fxo_shader_fxo_precise_10337)).xzw;
                precise float4 fxo_shader_fxo_precise_10600 = mad(asfloat(r1.yyyy), asfloat(r1.zzzz), (-float4(g_fogParams.m_scatterStartEnabled.x, g_fogParams.m_scatterStartEnabled.y, g_fogParams.m_scatterStartEnabled.z, g_fogParams.m_scatterStartEnabled.w).xxxx));
                r1.x = asuint((fxo_shader_fxo_precise_10600)).x;
                r1.x = asuint((max(asfloat(r1.xxxx), (0.0f).xxxx))).x;
                precise float4 fxo_shader_fxo_precise_10947 = asfloat(r1.xxxx) * asfloat(r2.zzzz);
                r1.x = asuint((fxo_shader_fxo_precise_10947)).x;
                r1.x = asuint((exp2((-asfloat(r1.xxxx))))).x;
                r1.x = asuint((min(asfloat(r1.xxxx), (1.0f).xxxx))).x;
                precise float4 fxo_shader_fxo_precise_11176 = (-asfloat(r1.xxxx)) + (1.0f).xxxx;
                r1.x = asuint((fxo_shader_fxo_precise_11176)).x;
                precise float4 fxo_shader_fxo_precise_11294 = (-asfloat(r1.xxxx)) + (1.0f).xxxx;
                r1.z = asuint((fxo_shader_fxo_precise_11294)).z;
                precise float4 fxo_shader_fxo_precise_11412 = mad(asfloat(r0.wwww), asfloat(r1.zzzz), asfloat(r1.xxxx));
                r1.x = asuint((fxo_shader_fxo_precise_11412)).x;
                precise float4 fxo_shader_fxo_precise_11554 = asfloat(r1.xxxx) * asfloat(r3.xxzw);
                r3.xzw = asuint((fxo_shader_fxo_precise_11554)).xzw;
                r1.x = asuint((exp2((-asfloat(r3.yyyy))))).x;
                r1.x = asuint((min(asfloat(r1.xxxx), (1.0f).xxxx))).x;
                precise float4 fxo_shader_fxo_precise_11787 = (-asfloat(r1.xxxx)) + (1.0f).xxxx;
                r1.x = asuint((fxo_shader_fxo_precise_11787)).x;
                precise float4 fxo_shader_fxo_precise_11905 = (-asfloat(r1.xxxx)) + (1.0f).xxxx;
                r1.z = asuint((fxo_shader_fxo_precise_11905)).z;
                precise float4 fxo_shader_fxo_precise_12023 = mad(asfloat(r0.wwww), asfloat(r1.zzzz), asfloat(r1.xxxx));
                r0.w = asuint((fxo_shader_fxo_precise_12023)).w;
                precise float4 fxo_shader_fxo_precise_12165 = mad(float4(g_fogParams.m_colorEdgeFog.x, g_fogParams.m_colorEdgeFog.y, g_fogParams.m_colorEdgeFog.z, g_fogParams.m_colorEdgeFog.w).xyzx, asfloat(r0.wwww), asfloat(r3.xzwx));
                r3.xyz = asuint((fxo_shader_fxo_precise_12165)).xyz;
                precise float4 fxo_shader_fxo_precise_12426 = asfloat(r3.xyzx) * float4(g_fogParams.m_scatterStartEnabled.x, g_fogParams.m_scatterStartEnabled.y, g_fogParams.m_scatterStartEnabled.z, g_fogParams.m_scatterStartEnabled.w).yyyy;
                r3.xyz = asuint((fxo_shader_fxo_precise_12426)).xyz;
                precise float4 fxo_shader_fxo_precise_12693 = mad((-asfloat(r0.wwww)), float4(g_fogParams.m_scatterStartEnabled.x, g_fogParams.m_scatterStartEnabled.y, g_fogParams.m_scatterStartEnabled.z, g_fogParams.m_scatterStartEnabled.w).yyyy, (1.0f).xxxx);
                r3.w = asuint((fxo_shader_fxo_precise_12693)).w;
            }
            else {
                r0.w = asuint((asfloat((float4(0.0f, 0.0f, 0.0f, 0.0f) != float4(g_fogParams.m_colorEdgeFog.x, g_fogParams.m_colorEdgeFog.y, g_fogParams.m_colorEdgeFog.z, g_fogParams.m_colorEdgeFog.w).wwww) ? 0xffffffffu : 0u))).w;
                precise float4 fxo_shader_fxo_precise_3846 = asfloat(r0.xzxz) + (-float4(g_fogParams.m_innerBB.x, g_fogParams.m_innerBB.y, g_fogParams.m_innerBB.z, g_fogParams.m_innerBB.w).xyzw);
                r3.xyzw = asuint((fxo_shader_fxo_precise_3846)).xyzw;
                precise float4 fxo_shader_fxo_precise_4068 = saturate(asfloat(r3.xyzw) * float4(g_fogParams.m_outerBB.x, g_fogParams.m_outerBB.y, g_fogParams.m_outerBB.z, g_fogParams.m_outerBB.w).xyzw);
                r3.xyzw = asuint((fxo_shader_fxo_precise_4068)).xyzw;
                r2.xy = asuint((max(asfloat(r3.ywyy), asfloat(r3.xzxx)))).xy;
                r1.z = asuint((max(asfloat(r2.yyyy), asfloat(r2.xxxx)))).z;
                precise float4 fxo_shader_fxo_precise_4427 = mad((-asfloat(r0.yyyy)), (0.001f).xxxx, float4(g_fogParams.m_scatterStartEnabled.x, g_fogParams.m_scatterStartEnabled.y, g_fogParams.m_scatterStartEnabled.z, g_fogParams.m_scatterStartEnabled.w).zzzz);
                r2.x = asuint((fxo_shader_fxo_precise_4427)).x;
                precise float4 fxo_shader_fxo_precise_4707 = saturate(asfloat(r2.xxxx) * float4(g_fogParams.m_scatterStartEnabled.x, g_fogParams.m_scatterStartEnabled.y, g_fogParams.m_scatterStartEnabled.z, g_fogParams.m_scatterStartEnabled.w).wwww);
                r2.x = asuint((fxo_shader_fxo_precise_4707)).x;
                precise float4 fxo_shader_fxo_precise_4978 = asfloat(r1.zzzz) * asfloat(r2.xxxx);
                r1.z = asuint((fxo_shader_fxo_precise_4978)).z;
                r0.w = (r0.wwww & r1.zzzz).w;
                r1.z = asuint((max(float4(g_fogParams.m_scatterColorSunExp.x, g_fogParams.m_scatterColorSunExp.y, g_fogParams.m_scatterColorSunExp.z, g_fogParams.m_scatterColorSunExp.w).wwww, (1e-04f).xxxx))).z;
                precise float4 fxo_shader_fxo_precise_5327 = asfloat(r0.xyzx) + (-float4(g_cameraPos.x, g_cameraPos.y, g_cameraPos.z, g_cameraPos.w).xyzx);
                r2.xyz = asuint((fxo_shader_fxo_precise_5327)).xyz;
                r3.x = asuint((dot(asfloat(r2.xyzx).xyz, asfloat(r2.xyzx).xyz).xxxx)).x;
                r3.y = asuint((rsqrt(asfloat(r3.xxxx)))).y;
                precise float4 fxo_shader_fxo_precise_5632 = asfloat(r2.xyzx) * asfloat(r3.yyyy);
                r4.xyz = asuint((fxo_shader_fxo_precise_5632)).xyz;
                r2.x = asuint((asfloat(((0.001f).xxxx < abs(asfloat(r2.yyyy))) ? 0xffffffffu : 0u))).x;
                r2.x = asuint((asuint(asfloat(r2.xxxx)) != 0u ? asfloat(r2.yyyy) : (0.001f).xxxx)).x;
                precise float4 fxo_shader_fxo_precise_5930 = asfloat(r2.xxxx) * float4(g_fogParams.m_densityHeightFalloffDistance.x, g_fogParams.m_densityHeightFalloffDistance.y, g_fogParams.m_densityHeightFalloffDistance.z, g_fogParams.m_densityHeightFalloffDistance.w).yyyy;
                r2.x = asuint((fxo_shader_fxo_precise_5930)).x;
                r2.y = asuint((exp2((-asfloat(r2.xxxx))))).y;
                precise float4 fxo_shader_fxo_precise_6277 = (-asfloat(r2.yyyy)) + (1.0f).xxxx;
                r2.y = asuint((fxo_shader_fxo_precise_6277)).y;
                precise float4 fxo_shader_fxo_precise_6392 = asfloat(r2.yyyy) * float4(g_fogParamsView.x, g_fogParamsView.y, g_fogParamsView.z, g_fogParamsView.w).xxxx;
                r2.y = asuint((fxo_shader_fxo_precise_6392)).y;
                precise float4 fxo_shader_fxo_precise_6581 = asfloat(r2.yyyy) / asfloat(r2.xxxx);
                r2.x = asuint((fxo_shader_fxo_precise_6581)).x;
                precise float4 fxo_shader_fxo_precise_6699 = mad(asfloat(r3.xxxx), asfloat(r3.yyyy), (-float4(g_fogParams.m_densityHeightFalloffDistance.x, g_fogParams.m_densityHeightFalloffDistance.y, g_fogParams.m_densityHeightFalloffDistance.z, g_fogParams.m_densityHeightFalloffDistance.w).zzzz));
                r2.y = asuint((fxo_shader_fxo_precise_6699)).y;
                r2.y = asuint((max(asfloat(r2.yyyy), (0.0f).xxxx))).y;
                precise float4 fxo_shader_fxo_precise_7079 = asfloat(r2.yyyy) * asfloat(r2.xxxx);
                r2.y = asuint((fxo_shader_fxo_precise_7079)).y;
                r2.z = asuint((saturate(dot(asfloat(r4.xyzx).xyz, (-float4(g_sunLight.m_dir.x, g_sunLight.m_dir.y, g_sunLight.m_dir.z, 0.0f).xyzx).xyz).xxxx))).z;
                r2.z = asuint((log2(asfloat(r2.zzzz)))).z;
                precise float4 fxo_shader_fxo_precise_7395 = asfloat(r1.zzzz) * asfloat(r2.zzzz);
                r1.z = asuint((fxo_shader_fxo_precise_7395)).z;
                r1.z = asuint((exp2(asfloat(r1.zzzz)))).z;
                precise float4 fxo_shader_fxo_precise_7560 = asfloat(r1.zzzz) * float4(g_fogParams.m_scatterColorSunExp.x, g_fogParams.m_scatterColorSunExp.y, g_fogParams.m_scatterColorSunExp.z, g_fogParams.m_scatterColorSunExp.w).xyzx;
                r4.xyz = asuint((fxo_shader_fxo_precise_7560)).xyz;
                precise float4 fxo_shader_fxo_precise_7821 = mad(asfloat(r3.xxxx), asfloat(r3.yyyy), (-float4(g_fogParams.m_scatterStartEnabled.x, g_fogParams.m_scatterStartEnabled.y, g_fogParams.m_scatterStartEnabled.z, g_fogParams.m_scatterStartEnabled.w).xxxx));
                r1.z = asuint((fxo_shader_fxo_precise_7821)).z;
                r1.z = asuint((max(asfloat(r1.zzzz), (0.0f).xxxx))).z;
                precise float4 fxo_shader_fxo_precise_8166 = asfloat(r1.zzzz) * asfloat(r2.xxxx);
                r1.z = asuint((fxo_shader_fxo_precise_8166)).z;
                r1.z = asuint((exp2((-asfloat(r1.zzzz))))).z;
                r1.z = asuint((min(asfloat(r1.zzzz), (1.0f).xxxx))).z;
                precise float4 fxo_shader_fxo_precise_8393 = (-asfloat(r1.zzzz)) + (1.0f).xxxx;
                r1.z = asuint((fxo_shader_fxo_precise_8393)).z;
                precise float4 fxo_shader_fxo_precise_8509 = (-asfloat(r1.zzzz)) + (1.0f).xxxx;
                r2.x = asuint((fxo_shader_fxo_precise_8509)).x;
                precise float4 fxo_shader_fxo_precise_8625 = mad(asfloat(r0.wwww), asfloat(r2.xxxx), asfloat(r1.zzzz));
                r1.z = asuint((fxo_shader_fxo_precise_8625)).z;
                precise float4 fxo_shader_fxo_precise_8765 = asfloat(r1.zzzz) * asfloat(r4.xxyz);
                r3.yzw = asuint((fxo_shader_fxo_precise_8765)).yzw;
                r1.z = asuint((exp2((-asfloat(r2.yyyy))))).z;
                r1.z = asuint((min(asfloat(r1.zzzz), (1.0f).xxxx))).z;
                precise float4 fxo_shader_fxo_precise_8996 = (-asfloat(r1.zzzz)) + (1.0f).xxxx;
                r1.z = asuint((fxo_shader_fxo_precise_8996)).z;
                precise float4 fxo_shader_fxo_precise_9112 = (-asfloat(r1.zzzz)) + (1.0f).xxxx;
                r2.x = asuint((fxo_shader_fxo_precise_9112)).x;
                precise float4 fxo_shader_fxo_precise_9228 = mad(asfloat(r0.wwww), asfloat(r2.xxxx), asfloat(r1.zzzz));
                r0.w = asuint((fxo_shader_fxo_precise_9228)).w;
                precise float4 fxo_shader_fxo_precise_9368 = mad(float4(g_fogParams.m_colorEdgeFog.x, g_fogParams.m_colorEdgeFog.y, g_fogParams.m_colorEdgeFog.z, g_fogParams.m_colorEdgeFog.w).xyzx, asfloat(r0.wwww), asfloat(r3.yzwy));
                r2.xyz = asuint((fxo_shader_fxo_precise_9368)).xyz;
                precise float4 fxo_shader_fxo_precise_9627 = asfloat(r2.xyzx) * float4(g_fogParams.m_scatterStartEnabled.x, g_fogParams.m_scatterStartEnabled.y, g_fogParams.m_scatterStartEnabled.z, g_fogParams.m_scatterStartEnabled.w).yyyy;
                r4.xyz = asuint((fxo_shader_fxo_precise_9627)).xyz;
                precise float4 fxo_shader_fxo_precise_9892 = mad((-asfloat(r0.wwww)), float4(g_fogParams.m_scatterStartEnabled.x, g_fogParams.m_scatterStartEnabled.y, g_fogParams.m_scatterStartEnabled.z, g_fogParams.m_scatterStartEnabled.w).yyyy, (1.0f).xxxx);
                r4.w = asuint((fxo_shader_fxo_precise_9892)).w;
                if (asuint((float4(g_volumetricFogParams.fogStart, g_volumetricFogParams.fogDistance, asfloat(g_volumetricFogParams.fogTextureDepth), asfloat(g_volumetricFogParams.fogEnabled)).wwww).x) != 0u) {
                    r0.w = asuint((sqrt(asfloat(r3.xxxx)))).w;
                    precise float4 fxo_shader_fxo_precise_10423 = asfloat(r0.wwww) / float4(g_volumetricFogParams.fogStart, g_volumetricFogParams.fogDistance, asfloat(g_volumetricFogParams.fogTextureDepth), asfloat(g_volumetricFogParams.fogEnabled)).yyyy;
                    r0.w = asuint((fxo_shader_fxo_precise_10423)).w;
                    precise float4 fxo_shader_fxo_precise_10704 = asfloat(r0.yyyy) * float4(g_jitteredViewProjMat[1][0], g_jitteredViewProjMat[1][1], g_jitteredViewProjMat[1][2], g_jitteredViewProjMat[1][3]).xywx;
                    r2.xyz = asuint((fxo_shader_fxo_precise_10704)).xyz;
                    precise float4 fxo_shader_fxo_precise_10947 = mad(asfloat(r0.xxxx), float4(g_jitteredViewProjMat[0][0], g_jitteredViewProjMat[0][1], g_jitteredViewProjMat[0][2], g_jitteredViewProjMat[0][3]).xywx, asfloat(r2.xyzx));
                    r2.xyz = asuint((fxo_shader_fxo_precise_10947)).xyz;
                    precise float4 fxo_shader_fxo_precise_11212 = mad(asfloat(r0.zzzz), float4(g_jitteredViewProjMat[2][0], g_jitteredViewProjMat[2][1], g_jitteredViewProjMat[2][2], g_jitteredViewProjMat[2][3]).xywx, asfloat(r2.xyzx));
                    r2.xyz = asuint((fxo_shader_fxo_precise_11212)).xyz;
                    precise float4 fxo_shader_fxo_precise_11477 = asfloat(r2.xyzx) + float4(g_jitteredViewProjMat[3][0], g_jitteredViewProjMat[3][1], g_jitteredViewProjMat[3][2], g_jitteredViewProjMat[3][3]).xywx;
                    r2.xyz = asuint((fxo_shader_fxo_precise_11477)).xyz;
                    precise float4 fxo_shader_fxo_precise_11720 = asfloat(r2.xyxx) / asfloat(r2.zzzz);
                    r2.xy = asuint((fxo_shader_fxo_precise_11720)).xy;
                    precise float4 fxo_shader_fxo_precise_11850 = saturate(mad(asfloat(r2.xyxx), float4(0.5f, -0.5f, 0.0f, 0.0f), float4(0.5f, 0.5f, 0.0f, 0.0f)));
                    r2.xy = asuint((fxo_shader_fxo_precise_11850)).xy;
                    r1.z = asuint((float4(asuint(float4(g_volumetricFogParams.fogStart, g_volumetricFogParams.fogDistance, asfloat(g_volumetricFogParams.fogTextureDepth), asfloat(g_volumetricFogParams.fogEnabled)).zzzz)))).z;
                    precise float4 fxo_shader_fxo_precise_12254 = asfloat(r0.wwww) * asfloat(r1.zzzz);
                    r0.w = asuint((fxo_shader_fxo_precise_12254)).w;
                    precise float4 fxo_shader_fxo_precise_12382 = asfloat(r0.wwww) / float4(g_volumetricFogParams.curveCConst, g_volumetricFogParams.curvePConst, 0.0f, 0.0f).xxxx;
                    r0.w = asuint((fxo_shader_fxo_precise_12382)).w;
                    precise float4 fxo_shader_fxo_precise_12587 = asfloat(r0.wwww) + (1.0f).xxxx;
                    r0.w = asuint((fxo_shader_fxo_precise_12587)).w;
                    r0.w = asuint((log2(asfloat(r0.wwww)))).w;
                    precise float4 fxo_shader_fxo_precise_12761 = asfloat(r0.wwww) * float4(g_volumetricFogParams.curveCConst, g_volumetricFogParams.curvePConst, 0.0f, 0.0f).yyyy;
                    r0.w = asuint((fxo_shader_fxo_precise_12761)).w;
                    precise float4 fxo_shader_fxo_precise_12966 = asfloat(r0.wwww) * (1.0000002f).xxxx;
                    r0.w = asuint((fxo_shader_fxo_precise_12966)).w;
                    precise float4 fxo_shader_fxo_precise_13089 = saturate(asfloat(r0.wwww) / asfloat(r1.zzzz));
                    r2.z = asuint((fxo_shader_fxo_precise_13089)).z;
                    r3.xyzw = asuint((g_volumetricFogTexture.SampleLevel(SS_FILTER_LINEAR_ADDRESS_CLAMP_shared, asfloat(r2.xyzx).xyz, (0.0f).xxxx.x).xyzw)).xyzw;
                    precise float4 fxo_shader_fxo_precise_13377 = mad(asfloat(r4.xyzx), asfloat(r3.wwww), asfloat(r3.xyzx));
                    r4.xyz = asuint((fxo_shader_fxo_precise_13377)).xyz;
                    precise float4 fxo_shader_fxo_precise_13531 = asfloat(r3.wwww) * asfloat(r4.wwww);
                    r4.w = asuint((fxo_shader_fxo_precise_13531)).w;
                }
            }
        }
    }
    else {
        if (fxo_selection1 == true) {
            if (fxo_selection0 == true) {
                r0.w = asuint((asfloat((float4(0.0f, 0.0f, 0.0f, 0.0f) != float4(g_fogParams.m_colorEdgeFog.x, g_fogParams.m_colorEdgeFog.y, g_fogParams.m_colorEdgeFog.z, g_fogParams.m_colorEdgeFog.w).wwww) ? 0xffffffffu : 0u))).w;
                precise float4 fxo_shader_fxo_precise_7676 = asfloat(r0.xzxz) + (-float4(g_fogParams.m_innerBB.x, g_fogParams.m_innerBB.y, g_fogParams.m_innerBB.z, g_fogParams.m_innerBB.w).xyzw);
                r3.xyzw = asuint((fxo_shader_fxo_precise_7676)).xyzw;
                precise float4 fxo_shader_fxo_precise_7898 = saturate(asfloat(r3.xyzw) * float4(g_fogParams.m_outerBB.x, g_fogParams.m_outerBB.y, g_fogParams.m_outerBB.z, g_fogParams.m_outerBB.w).xyzw);
                r3.xyzw = asuint((fxo_shader_fxo_precise_7898)).xyzw;
                r1.xy = asuint((max(asfloat(r3.ywyy), asfloat(r3.xzxx)))).xy;
                r1.x = asuint((max(asfloat(r1.yyyy), asfloat(r1.xxxx)))).x;
                precise float4 fxo_shader_fxo_precise_8257 = mad((-asfloat(r0.yyyy)), (0.001f).xxxx, float4(g_fogParams.m_scatterStartEnabled.x, g_fogParams.m_scatterStartEnabled.y, g_fogParams.m_scatterStartEnabled.z, g_fogParams.m_scatterStartEnabled.w).zzzz);
                r1.y = asuint((fxo_shader_fxo_precise_8257)).y;
                precise float4 fxo_shader_fxo_precise_8538 = saturate(asfloat(r1.yyyy) * float4(g_fogParams.m_scatterStartEnabled.x, g_fogParams.m_scatterStartEnabled.y, g_fogParams.m_scatterStartEnabled.z, g_fogParams.m_scatterStartEnabled.w).wwww);
                r1.y = asuint((fxo_shader_fxo_precise_8538)).y;
                precise float4 fxo_shader_fxo_precise_8809 = asfloat(r1.yyyy) * asfloat(r1.xxxx);
                r1.x = asuint((fxo_shader_fxo_precise_8809)).x;
                r0.w = (r0.wwww & r1.xxxx).w;
                r1.x = asuint((max(float4(g_fogParams.m_scatterColorSunExp.x, g_fogParams.m_scatterColorSunExp.y, g_fogParams.m_scatterColorSunExp.z, g_fogParams.m_scatterColorSunExp.w).wwww, (1e-04f).xxxx))).x;
                precise float4 fxo_shader_fxo_precise_9159 = asfloat(r0.xyzx) + (-float4(g_cameraPos.x, g_cameraPos.y, g_cameraPos.z, g_cameraPos.w).xyzx);
                r3.xyz = asuint((fxo_shader_fxo_precise_9159)).xyz;
                r1.y = asuint((dot(asfloat(r3.xyzx).xyz, asfloat(r3.xyzx).xyz).xxxx)).y;
                r1.z = asuint((rsqrt(asfloat(r1.yyyy)))).z;
                precise float4 fxo_shader_fxo_precise_9464 = asfloat(r1.zzzz) * asfloat(r3.xxyz);
                r3.xzw = asuint((fxo_shader_fxo_precise_9464)).xzw;
                r2.z = asuint((asfloat(((0.001f).xxxx < abs(asfloat(r3.yyyy))) ? 0xffffffffu : 0u))).z;
                r2.z = asuint((asuint(asfloat(r2.zzzz)) != 0u ? asfloat(r3.yyyy) : (0.001f).xxxx)).z;
                precise float4 fxo_shader_fxo_precise_9764 = asfloat(r2.zzzz) * float4(g_fogParams.m_densityHeightFalloffDistance.x, g_fogParams.m_densityHeightFalloffDistance.y, g_fogParams.m_densityHeightFalloffDistance.z, g_fogParams.m_densityHeightFalloffDistance.w).yyyy;
                r2.z = asuint((fxo_shader_fxo_precise_9764)).z;
                r3.y = asuint((exp2((-asfloat(r2.zzzz))))).y;
                precise float4 fxo_shader_fxo_precise_10111 = (-asfloat(r3.yyyy)) + (1.0f).xxxx;
                r3.y = asuint((fxo_shader_fxo_precise_10111)).y;
                precise float4 fxo_shader_fxo_precise_10229 = asfloat(r3.yyyy) * float4(g_fogParamsView.x, g_fogParamsView.y, g_fogParamsView.z, g_fogParamsView.w).xxxx;
                r3.y = asuint((fxo_shader_fxo_precise_10229)).y;
                precise float4 fxo_shader_fxo_precise_10420 = asfloat(r3.yyyy) / asfloat(r2.zzzz);
                r2.z = asuint((fxo_shader_fxo_precise_10420)).z;
                precise float4 fxo_shader_fxo_precise_10540 = mad(asfloat(r1.yyyy), asfloat(r1.zzzz), (-float4(g_fogParams.m_densityHeightFalloffDistance.x, g_fogParams.m_densityHeightFalloffDistance.y, g_fogParams.m_densityHeightFalloffDistance.z, g_fogParams.m_densityHeightFalloffDistance.w).zzzz));
                r3.y = asuint((fxo_shader_fxo_precise_10540)).y;
                r3.y = asuint((max(asfloat(r3.yyyy), (0.0f).xxxx))).y;
                precise float4 fxo_shader_fxo_precise_10923 = asfloat(r2.zzzz) * asfloat(r3.yyyy);
                r3.y = asuint((fxo_shader_fxo_precise_10923)).y;
                r3.x = asuint((saturate(dot(asfloat(r3.xzwx).xyz, (-float4(g_sunLight.m_dir.x, g_sunLight.m_dir.y, g_sunLight.m_dir.z, 0.0f).xyzx).xyz).xxxx))).x;
                r3.x = asuint((log2(asfloat(r3.xxxx)))).x;
                precise float4 fxo_shader_fxo_precise_11241 = asfloat(r1.xxxx) * asfloat(r3.xxxx);
                r1.x = asuint((fxo_shader_fxo_precise_11241)).x;
                r1.x = asuint((exp2(asfloat(r1.xxxx)))).x;
                precise float4 fxo_shader_fxo_precise_11408 = asfloat(r1.xxxx) * float4(g_fogParams.m_scatterColorSunExp.x, g_fogParams.m_scatterColorSunExp.y, g_fogParams.m_scatterColorSunExp.z, g_fogParams.m_scatterColorSunExp.w).xxyz;
                r3.xzw = asuint((fxo_shader_fxo_precise_11408)).xzw;
                precise float4 fxo_shader_fxo_precise_11671 = mad(asfloat(r1.yyyy), asfloat(r1.zzzz), (-float4(g_fogParams.m_scatterStartEnabled.x, g_fogParams.m_scatterStartEnabled.y, g_fogParams.m_scatterStartEnabled.z, g_fogParams.m_scatterStartEnabled.w).xxxx));
                r1.x = asuint((fxo_shader_fxo_precise_11671)).x;
                r1.x = asuint((max(asfloat(r1.xxxx), (0.0f).xxxx))).x;
                precise float4 fxo_shader_fxo_precise_12018 = asfloat(r1.xxxx) * asfloat(r2.zzzz);
                r1.x = asuint((fxo_shader_fxo_precise_12018)).x;
                r1.x = asuint((exp2((-asfloat(r1.xxxx))))).x;
                r1.x = asuint((min(asfloat(r1.xxxx), (1.0f).xxxx))).x;
                precise float4 fxo_shader_fxo_precise_12247 = (-asfloat(r1.xxxx)) + (1.0f).xxxx;
                r1.x = asuint((fxo_shader_fxo_precise_12247)).x;
                precise float4 fxo_shader_fxo_precise_12365 = (-asfloat(r1.xxxx)) + (1.0f).xxxx;
                r1.z = asuint((fxo_shader_fxo_precise_12365)).z;
                precise float4 fxo_shader_fxo_precise_12483 = mad(asfloat(r0.wwww), asfloat(r1.zzzz), asfloat(r1.xxxx));
                r1.x = asuint((fxo_shader_fxo_precise_12483)).x;
                precise float4 fxo_shader_fxo_precise_12625 = asfloat(r1.xxxx) * asfloat(r3.xxzw);
                r3.xzw = asuint((fxo_shader_fxo_precise_12625)).xzw;
                r1.x = asuint((exp2((-asfloat(r3.yyyy))))).x;
                r1.x = asuint((min(asfloat(r1.xxxx), (1.0f).xxxx))).x;
                precise float4 fxo_shader_fxo_precise_12858 = (-asfloat(r1.xxxx)) + (1.0f).xxxx;
                r1.x = asuint((fxo_shader_fxo_precise_12858)).x;
                precise float4 fxo_shader_fxo_precise_12976 = (-asfloat(r1.xxxx)) + (1.0f).xxxx;
                r1.z = asuint((fxo_shader_fxo_precise_12976)).z;
                precise float4 fxo_shader_fxo_precise_13094 = mad(asfloat(r0.wwww), asfloat(r1.zzzz), asfloat(r1.xxxx));
                r0.w = asuint((fxo_shader_fxo_precise_13094)).w;
                precise float4 fxo_shader_fxo_precise_13236 = mad(float4(g_fogParams.m_colorEdgeFog.x, g_fogParams.m_colorEdgeFog.y, g_fogParams.m_colorEdgeFog.z, g_fogParams.m_colorEdgeFog.w).xyzx, asfloat(r0.wwww), asfloat(r3.xzwx));
                r3.xyz = asuint((fxo_shader_fxo_precise_13236)).xyz;
                precise float4 fxo_shader_fxo_precise_13497 = asfloat(r3.xyzx) * float4(g_fogParams.m_scatterStartEnabled.x, g_fogParams.m_scatterStartEnabled.y, g_fogParams.m_scatterStartEnabled.z, g_fogParams.m_scatterStartEnabled.w).yyyy;
                r3.xyz = asuint((fxo_shader_fxo_precise_13497)).xyz;
                precise float4 fxo_shader_fxo_precise_13764 = mad((-asfloat(r0.wwww)), float4(g_fogParams.m_scatterStartEnabled.x, g_fogParams.m_scatterStartEnabled.y, g_fogParams.m_scatterStartEnabled.z, g_fogParams.m_scatterStartEnabled.w).yyyy, (1.0f).xxxx);
                r3.w = asuint((fxo_shader_fxo_precise_13764)).w;
            }
            else {
                r0.w = asuint((asfloat((float4(0.0f, 0.0f, 0.0f, 0.0f) != float4(g_fogParams.m_colorEdgeFog.x, g_fogParams.m_colorEdgeFog.y, g_fogParams.m_colorEdgeFog.z, g_fogParams.m_colorEdgeFog.w).wwww) ? 0xffffffffu : 0u))).w;
                precise float4 fxo_shader_fxo_precise_6220 = asfloat(r0.xzxz) + (-float4(g_fogParams.m_innerBB.x, g_fogParams.m_innerBB.y, g_fogParams.m_innerBB.z, g_fogParams.m_innerBB.w).xyzw);
                r3.xyzw = asuint((fxo_shader_fxo_precise_6220)).xyzw;
                precise float4 fxo_shader_fxo_precise_6442 = saturate(asfloat(r3.xyzw) * float4(g_fogParams.m_outerBB.x, g_fogParams.m_outerBB.y, g_fogParams.m_outerBB.z, g_fogParams.m_outerBB.w).xyzw);
                r3.xyzw = asuint((fxo_shader_fxo_precise_6442)).xyzw;
                r1.xy = asuint((max(asfloat(r3.ywyy), asfloat(r3.xzxx)))).xy;
                r1.x = asuint((max(asfloat(r1.yyyy), asfloat(r1.xxxx)))).x;
                precise float4 fxo_shader_fxo_precise_6801 = mad((-asfloat(r0.yyyy)), (0.001f).xxxx, float4(g_fogParams.m_scatterStartEnabled.x, g_fogParams.m_scatterStartEnabled.y, g_fogParams.m_scatterStartEnabled.z, g_fogParams.m_scatterStartEnabled.w).zzzz);
                r1.y = asuint((fxo_shader_fxo_precise_6801)).y;
                precise float4 fxo_shader_fxo_precise_7082 = saturate(asfloat(r1.yyyy) * float4(g_fogParams.m_scatterStartEnabled.x, g_fogParams.m_scatterStartEnabled.y, g_fogParams.m_scatterStartEnabled.z, g_fogParams.m_scatterStartEnabled.w).wwww);
                r1.y = asuint((fxo_shader_fxo_precise_7082)).y;
                precise float4 fxo_shader_fxo_precise_7353 = asfloat(r1.yyyy) * asfloat(r1.xxxx);
                r1.x = asuint((fxo_shader_fxo_precise_7353)).x;
                r0.w = (r0.wwww & r1.xxxx).w;
                r1.x = asuint((max(float4(g_fogParams.m_scatterColorSunExp.x, g_fogParams.m_scatterColorSunExp.y, g_fogParams.m_scatterColorSunExp.z, g_fogParams.m_scatterColorSunExp.w).wwww, (1e-04f).xxxx))).x;
                precise float4 fxo_shader_fxo_precise_7703 = asfloat(r0.xyzx) + (-float4(g_cameraPos.x, g_cameraPos.y, g_cameraPos.z, g_cameraPos.w).xyzx);
                r3.xyz = asuint((fxo_shader_fxo_precise_7703)).xyz;
                r1.y = asuint((dot(asfloat(r3.xyzx).xyz, asfloat(r3.xyzx).xyz).xxxx)).y;
                r1.z = asuint((rsqrt(asfloat(r1.yyyy)))).z;
                precise float4 fxo_shader_fxo_precise_8008 = asfloat(r1.zzzz) * asfloat(r3.xxyz);
                r3.xzw = asuint((fxo_shader_fxo_precise_8008)).xzw;
                r2.z = asuint((asfloat(((0.001f).xxxx < abs(asfloat(r3.yyyy))) ? 0xffffffffu : 0u))).z;
                r2.z = asuint((asuint(asfloat(r2.zzzz)) != 0u ? asfloat(r3.yyyy) : (0.001f).xxxx)).z;
                precise float4 fxo_shader_fxo_precise_8308 = asfloat(r2.zzzz) * float4(g_fogParams.m_densityHeightFalloffDistance.x, g_fogParams.m_densityHeightFalloffDistance.y, g_fogParams.m_densityHeightFalloffDistance.z, g_fogParams.m_densityHeightFalloffDistance.w).yyyy;
                r2.z = asuint((fxo_shader_fxo_precise_8308)).z;
                r3.y = asuint((exp2((-asfloat(r2.zzzz))))).y;
                precise float4 fxo_shader_fxo_precise_8655 = (-asfloat(r3.yyyy)) + (1.0f).xxxx;
                r3.y = asuint((fxo_shader_fxo_precise_8655)).y;
                precise float4 fxo_shader_fxo_precise_8771 = asfloat(r3.yyyy) * float4(g_fogParamsView.x, g_fogParamsView.y, g_fogParamsView.z, g_fogParamsView.w).xxxx;
                r3.y = asuint((fxo_shader_fxo_precise_8771)).y;
                precise float4 fxo_shader_fxo_precise_8960 = asfloat(r3.yyyy) / asfloat(r2.zzzz);
                r2.z = asuint((fxo_shader_fxo_precise_8960)).z;
                precise float4 fxo_shader_fxo_precise_9078 = mad(asfloat(r1.yyyy), asfloat(r1.zzzz), (-float4(g_fogParams.m_densityHeightFalloffDistance.x, g_fogParams.m_densityHeightFalloffDistance.y, g_fogParams.m_densityHeightFalloffDistance.z, g_fogParams.m_densityHeightFalloffDistance.w).zzzz));
                r3.y = asuint((fxo_shader_fxo_precise_9078)).y;
                r3.y = asuint((max(asfloat(r3.yyyy), (0.0f).xxxx))).y;
                precise float4 fxo_shader_fxo_precise_9459 = asfloat(r2.zzzz) * asfloat(r3.yyyy);
                r3.y = asuint((fxo_shader_fxo_precise_9459)).y;
                r3.x = asuint((saturate(dot(asfloat(r3.xzwx).xyz, (-float4(g_sunLight.m_dir.x, g_sunLight.m_dir.y, g_sunLight.m_dir.z, 0.0f).xyzx).xyz).xxxx))).x;
                r3.x = asuint((log2(asfloat(r3.xxxx)))).x;
                precise float4 fxo_shader_fxo_precise_9775 = asfloat(r1.xxxx) * asfloat(r3.xxxx);
                r1.x = asuint((fxo_shader_fxo_precise_9775)).x;
                r1.x = asuint((exp2(asfloat(r1.xxxx)))).x;
                precise float4 fxo_shader_fxo_precise_9940 = asfloat(r1.xxxx) * float4(g_fogParams.m_scatterColorSunExp.x, g_fogParams.m_scatterColorSunExp.y, g_fogParams.m_scatterColorSunExp.z, g_fogParams.m_scatterColorSunExp.w).xxyz;
                r3.xzw = asuint((fxo_shader_fxo_precise_9940)).xzw;
                precise float4 fxo_shader_fxo_precise_10201 = mad(asfloat(r1.yyyy), asfloat(r1.zzzz), (-float4(g_fogParams.m_scatterStartEnabled.x, g_fogParams.m_scatterStartEnabled.y, g_fogParams.m_scatterStartEnabled.z, g_fogParams.m_scatterStartEnabled.w).xxxx));
                r1.x = asuint((fxo_shader_fxo_precise_10201)).x;
                r1.x = asuint((max(asfloat(r1.xxxx), (0.0f).xxxx))).x;
                precise float4 fxo_shader_fxo_precise_10548 = asfloat(r1.xxxx) * asfloat(r2.zzzz);
                r1.x = asuint((fxo_shader_fxo_precise_10548)).x;
                r1.x = asuint((exp2((-asfloat(r1.xxxx))))).x;
                r1.x = asuint((min(asfloat(r1.xxxx), (1.0f).xxxx))).x;
                precise float4 fxo_shader_fxo_precise_10777 = (-asfloat(r1.xxxx)) + (1.0f).xxxx;
                r1.x = asuint((fxo_shader_fxo_precise_10777)).x;
                precise float4 fxo_shader_fxo_precise_10895 = (-asfloat(r1.xxxx)) + (1.0f).xxxx;
                r1.z = asuint((fxo_shader_fxo_precise_10895)).z;
                precise float4 fxo_shader_fxo_precise_11013 = mad(asfloat(r0.wwww), asfloat(r1.zzzz), asfloat(r1.xxxx));
                r1.x = asuint((fxo_shader_fxo_precise_11013)).x;
                precise float4 fxo_shader_fxo_precise_11155 = asfloat(r1.xxxx) * asfloat(r3.xxzw);
                r3.xzw = asuint((fxo_shader_fxo_precise_11155)).xzw;
                r1.x = asuint((exp2((-asfloat(r3.yyyy))))).x;
                r1.x = asuint((min(asfloat(r1.xxxx), (1.0f).xxxx))).x;
                precise float4 fxo_shader_fxo_precise_11388 = (-asfloat(r1.xxxx)) + (1.0f).xxxx;
                r1.x = asuint((fxo_shader_fxo_precise_11388)).x;
                precise float4 fxo_shader_fxo_precise_11506 = (-asfloat(r1.xxxx)) + (1.0f).xxxx;
                r1.z = asuint((fxo_shader_fxo_precise_11506)).z;
                precise float4 fxo_shader_fxo_precise_11624 = mad(asfloat(r0.wwww), asfloat(r1.zzzz), asfloat(r1.xxxx));
                r0.w = asuint((fxo_shader_fxo_precise_11624)).w;
                precise float4 fxo_shader_fxo_precise_11766 = mad(float4(g_fogParams.m_colorEdgeFog.x, g_fogParams.m_colorEdgeFog.y, g_fogParams.m_colorEdgeFog.z, g_fogParams.m_colorEdgeFog.w).xyzx, asfloat(r0.wwww), asfloat(r3.xzwx));
                r3.xyz = asuint((fxo_shader_fxo_precise_11766)).xyz;
                precise float4 fxo_shader_fxo_precise_12027 = asfloat(r3.xyzx) * float4(g_fogParams.m_scatterStartEnabled.x, g_fogParams.m_scatterStartEnabled.y, g_fogParams.m_scatterStartEnabled.z, g_fogParams.m_scatterStartEnabled.w).yyyy;
                r3.xyz = asuint((fxo_shader_fxo_precise_12027)).xyz;
                precise float4 fxo_shader_fxo_precise_12294 = mad((-asfloat(r0.wwww)), float4(g_fogParams.m_scatterStartEnabled.x, g_fogParams.m_scatterStartEnabled.y, g_fogParams.m_scatterStartEnabled.z, g_fogParams.m_scatterStartEnabled.w).yyyy, (1.0f).xxxx);
                r3.w = asuint((fxo_shader_fxo_precise_12294)).w;
            }
        }
        else {
            if (fxo_selection0 == true) {
                r0.w = asuint((asfloat((float4(0.0f, 0.0f, 0.0f, 0.0f) != float4(g_fogParams.m_colorEdgeFog.x, g_fogParams.m_colorEdgeFog.y, g_fogParams.m_colorEdgeFog.z, g_fogParams.m_colorEdgeFog.w).wwww) ? 0xffffffffu : 0u))).w;
                precise float4 fxo_shader_fxo_precise_6191 = asfloat(r0.xzxz) + (-float4(g_fogParams.m_innerBB.x, g_fogParams.m_innerBB.y, g_fogParams.m_innerBB.z, g_fogParams.m_innerBB.w).xyzw);
                r3.xyzw = asuint((fxo_shader_fxo_precise_6191)).xyzw;
                precise float4 fxo_shader_fxo_precise_6413 = saturate(asfloat(r3.xyzw) * float4(g_fogParams.m_outerBB.x, g_fogParams.m_outerBB.y, g_fogParams.m_outerBB.z, g_fogParams.m_outerBB.w).xyzw);
                r3.xyzw = asuint((fxo_shader_fxo_precise_6413)).xyzw;
                r1.xy = asuint((max(asfloat(r3.ywyy), asfloat(r3.xzxx)))).xy;
                r1.x = asuint((max(asfloat(r1.yyyy), asfloat(r1.xxxx)))).x;
                precise float4 fxo_shader_fxo_precise_6772 = mad((-asfloat(r0.yyyy)), (0.001f).xxxx, float4(g_fogParams.m_scatterStartEnabled.x, g_fogParams.m_scatterStartEnabled.y, g_fogParams.m_scatterStartEnabled.z, g_fogParams.m_scatterStartEnabled.w).zzzz);
                r1.y = asuint((fxo_shader_fxo_precise_6772)).y;
                precise float4 fxo_shader_fxo_precise_7053 = saturate(asfloat(r1.yyyy) * float4(g_fogParams.m_scatterStartEnabled.x, g_fogParams.m_scatterStartEnabled.y, g_fogParams.m_scatterStartEnabled.z, g_fogParams.m_scatterStartEnabled.w).wwww);
                r1.y = asuint((fxo_shader_fxo_precise_7053)).y;
                precise float4 fxo_shader_fxo_precise_7324 = asfloat(r1.yyyy) * asfloat(r1.xxxx);
                r1.x = asuint((fxo_shader_fxo_precise_7324)).x;
                r0.w = (r0.wwww & r1.xxxx).w;
                r1.x = asuint((max(float4(g_fogParams.m_scatterColorSunExp.x, g_fogParams.m_scatterColorSunExp.y, g_fogParams.m_scatterColorSunExp.z, g_fogParams.m_scatterColorSunExp.w).wwww, (1e-04f).xxxx))).x;
                precise float4 fxo_shader_fxo_precise_7674 = asfloat(r0.xyzx) + (-float4(g_cameraPos.x, g_cameraPos.y, g_cameraPos.z, g_cameraPos.w).xyzx);
                r3.xyz = asuint((fxo_shader_fxo_precise_7674)).xyz;
                r1.y = asuint((dot(asfloat(r3.xyzx).xyz, asfloat(r3.xyzx).xyz).xxxx)).y;
                r1.z = asuint((rsqrt(asfloat(r1.yyyy)))).z;
                precise float4 fxo_shader_fxo_precise_7979 = asfloat(r1.zzzz) * asfloat(r3.xxyz);
                r3.xzw = asuint((fxo_shader_fxo_precise_7979)).xzw;
                r2.z = asuint((asfloat(((0.001f).xxxx < abs(asfloat(r3.yyyy))) ? 0xffffffffu : 0u))).z;
                r2.z = asuint((asuint(asfloat(r2.zzzz)) != 0u ? asfloat(r3.yyyy) : (0.001f).xxxx)).z;
                precise float4 fxo_shader_fxo_precise_8279 = asfloat(r2.zzzz) * float4(g_fogParams.m_densityHeightFalloffDistance.x, g_fogParams.m_densityHeightFalloffDistance.y, g_fogParams.m_densityHeightFalloffDistance.z, g_fogParams.m_densityHeightFalloffDistance.w).yyyy;
                r2.z = asuint((fxo_shader_fxo_precise_8279)).z;
                r3.y = asuint((exp2((-asfloat(r2.zzzz))))).y;
                precise float4 fxo_shader_fxo_precise_8626 = (-asfloat(r3.yyyy)) + (1.0f).xxxx;
                r3.y = asuint((fxo_shader_fxo_precise_8626)).y;
                precise float4 fxo_shader_fxo_precise_8742 = asfloat(r3.yyyy) * float4(g_fogParamsView.x, g_fogParamsView.y, g_fogParamsView.z, g_fogParamsView.w).xxxx;
                r3.y = asuint((fxo_shader_fxo_precise_8742)).y;
                precise float4 fxo_shader_fxo_precise_8931 = asfloat(r3.yyyy) / asfloat(r2.zzzz);
                r2.z = asuint((fxo_shader_fxo_precise_8931)).z;
                precise float4 fxo_shader_fxo_precise_9049 = mad(asfloat(r1.yyyy), asfloat(r1.zzzz), (-float4(g_fogParams.m_densityHeightFalloffDistance.x, g_fogParams.m_densityHeightFalloffDistance.y, g_fogParams.m_densityHeightFalloffDistance.z, g_fogParams.m_densityHeightFalloffDistance.w).zzzz));
                r3.y = asuint((fxo_shader_fxo_precise_9049)).y;
                r3.y = asuint((max(asfloat(r3.yyyy), (0.0f).xxxx))).y;
                precise float4 fxo_shader_fxo_precise_9430 = asfloat(r2.zzzz) * asfloat(r3.yyyy);
                r3.y = asuint((fxo_shader_fxo_precise_9430)).y;
                r3.x = asuint((saturate(dot(asfloat(r3.xzwx).xyz, (-float4(g_sunLight.m_dir.x, g_sunLight.m_dir.y, g_sunLight.m_dir.z, 0.0f).xyzx).xyz).xxxx))).x;
                r3.x = asuint((log2(asfloat(r3.xxxx)))).x;
                precise float4 fxo_shader_fxo_precise_9746 = asfloat(r1.xxxx) * asfloat(r3.xxxx);
                r1.x = asuint((fxo_shader_fxo_precise_9746)).x;
                r1.x = asuint((exp2(asfloat(r1.xxxx)))).x;
                precise float4 fxo_shader_fxo_precise_9911 = asfloat(r1.xxxx) * float4(g_fogParams.m_scatterColorSunExp.x, g_fogParams.m_scatterColorSunExp.y, g_fogParams.m_scatterColorSunExp.z, g_fogParams.m_scatterColorSunExp.w).xxyz;
                r3.xzw = asuint((fxo_shader_fxo_precise_9911)).xzw;
                precise float4 fxo_shader_fxo_precise_10172 = mad(asfloat(r1.yyyy), asfloat(r1.zzzz), (-float4(g_fogParams.m_scatterStartEnabled.x, g_fogParams.m_scatterStartEnabled.y, g_fogParams.m_scatterStartEnabled.z, g_fogParams.m_scatterStartEnabled.w).xxxx));
                r1.x = asuint((fxo_shader_fxo_precise_10172)).x;
                r1.x = asuint((max(asfloat(r1.xxxx), (0.0f).xxxx))).x;
                precise float4 fxo_shader_fxo_precise_10519 = asfloat(r1.xxxx) * asfloat(r2.zzzz);
                r1.x = asuint((fxo_shader_fxo_precise_10519)).x;
                r1.x = asuint((exp2((-asfloat(r1.xxxx))))).x;
                r1.x = asuint((min(asfloat(r1.xxxx), (1.0f).xxxx))).x;
                precise float4 fxo_shader_fxo_precise_10748 = (-asfloat(r1.xxxx)) + (1.0f).xxxx;
                r1.x = asuint((fxo_shader_fxo_precise_10748)).x;
                precise float4 fxo_shader_fxo_precise_10866 = (-asfloat(r1.xxxx)) + (1.0f).xxxx;
                r1.z = asuint((fxo_shader_fxo_precise_10866)).z;
                precise float4 fxo_shader_fxo_precise_10984 = mad(asfloat(r0.wwww), asfloat(r1.zzzz), asfloat(r1.xxxx));
                r1.x = asuint((fxo_shader_fxo_precise_10984)).x;
                precise float4 fxo_shader_fxo_precise_11126 = asfloat(r1.xxxx) * asfloat(r3.xxzw);
                r3.xzw = asuint((fxo_shader_fxo_precise_11126)).xzw;
                r1.x = asuint((exp2((-asfloat(r3.yyyy))))).x;
                r1.x = asuint((min(asfloat(r1.xxxx), (1.0f).xxxx))).x;
                precise float4 fxo_shader_fxo_precise_11359 = (-asfloat(r1.xxxx)) + (1.0f).xxxx;
                r1.x = asuint((fxo_shader_fxo_precise_11359)).x;
                precise float4 fxo_shader_fxo_precise_11477 = (-asfloat(r1.xxxx)) + (1.0f).xxxx;
                r1.z = asuint((fxo_shader_fxo_precise_11477)).z;
                precise float4 fxo_shader_fxo_precise_11595 = mad(asfloat(r0.wwww), asfloat(r1.zzzz), asfloat(r1.xxxx));
                r0.w = asuint((fxo_shader_fxo_precise_11595)).w;
                precise float4 fxo_shader_fxo_precise_11737 = mad(float4(g_fogParams.m_colorEdgeFog.x, g_fogParams.m_colorEdgeFog.y, g_fogParams.m_colorEdgeFog.z, g_fogParams.m_colorEdgeFog.w).xyzx, asfloat(r0.wwww), asfloat(r3.xzwx));
                r3.xyz = asuint((fxo_shader_fxo_precise_11737)).xyz;
                precise float4 fxo_shader_fxo_precise_11998 = asfloat(r3.xyzx) * float4(g_fogParams.m_scatterStartEnabled.x, g_fogParams.m_scatterStartEnabled.y, g_fogParams.m_scatterStartEnabled.z, g_fogParams.m_scatterStartEnabled.w).yyyy;
                r3.xyz = asuint((fxo_shader_fxo_precise_11998)).xyz;
                precise float4 fxo_shader_fxo_precise_12265 = mad((-asfloat(r0.wwww)), float4(g_fogParams.m_scatterStartEnabled.x, g_fogParams.m_scatterStartEnabled.y, g_fogParams.m_scatterStartEnabled.z, g_fogParams.m_scatterStartEnabled.w).yyyy, (1.0f).xxxx);
                r3.w = asuint((fxo_shader_fxo_precise_12265)).w;
            }
            else {
                r0.w = (r0.wwww & r1.zzzz).w;
                r1.z = asuint((max(float4(g_fogParams.m_scatterColorSunExp.x, g_fogParams.m_scatterColorSunExp.y, g_fogParams.m_scatterColorSunExp.z, g_fogParams.m_scatterColorSunExp.w).wwww, (1e-04f).xxxx))).z;
                precise float4 fxo_shader_fxo_precise_4903 = asfloat(r0.xyzx) + (-float4(g_cameraPos.x, g_cameraPos.y, g_cameraPos.z, g_cameraPos.w).xyzx);
                r2.xyz = asuint((fxo_shader_fxo_precise_4903)).xyz;
                r3.x = asuint((dot(asfloat(r2.xyzx).xyz, asfloat(r2.xyzx).xyz).xxxx)).x;
                r3.y = asuint((rsqrt(asfloat(r3.xxxx)))).y;
                precise float4 fxo_shader_fxo_precise_5208 = asfloat(r2.xyzx) * asfloat(r3.yyyy);
                r4.xyz = asuint((fxo_shader_fxo_precise_5208)).xyz;
                r2.x = asuint((asfloat(((0.001f).xxxx < abs(asfloat(r2.yyyy))) ? 0xffffffffu : 0u))).x;
                r2.x = asuint((asuint(asfloat(r2.xxxx)) != 0u ? asfloat(r2.yyyy) : (0.001f).xxxx)).x;
                precise float4 fxo_shader_fxo_precise_5506 = asfloat(r2.xxxx) * float4(g_fogParams.m_densityHeightFalloffDistance.x, g_fogParams.m_densityHeightFalloffDistance.y, g_fogParams.m_densityHeightFalloffDistance.z, g_fogParams.m_densityHeightFalloffDistance.w).yyyy;
                r2.x = asuint((fxo_shader_fxo_precise_5506)).x;
                r2.y = asuint((exp2((-asfloat(r2.xxxx))))).y;
                precise float4 fxo_shader_fxo_precise_5853 = (-asfloat(r2.yyyy)) + (1.0f).xxxx;
                r2.y = asuint((fxo_shader_fxo_precise_5853)).y;
                precise float4 fxo_shader_fxo_precise_5968 = asfloat(r2.yyyy) * float4(g_fogParamsView.x, g_fogParamsView.y, g_fogParamsView.z, g_fogParamsView.w).xxxx;
                r2.y = asuint((fxo_shader_fxo_precise_5968)).y;
                precise float4 fxo_shader_fxo_precise_6157 = asfloat(r2.yyyy) / asfloat(r2.xxxx);
                r2.x = asuint((fxo_shader_fxo_precise_6157)).x;
                precise float4 fxo_shader_fxo_precise_6275 = mad(asfloat(r3.xxxx), asfloat(r3.yyyy), (-float4(g_fogParams.m_densityHeightFalloffDistance.x, g_fogParams.m_densityHeightFalloffDistance.y, g_fogParams.m_densityHeightFalloffDistance.z, g_fogParams.m_densityHeightFalloffDistance.w).zzzz));
                r2.y = asuint((fxo_shader_fxo_precise_6275)).y;
                r2.y = asuint((max(asfloat(r2.yyyy), (0.0f).xxxx))).y;
                precise float4 fxo_shader_fxo_precise_6655 = asfloat(r2.yyyy) * asfloat(r2.xxxx);
                r2.y = asuint((fxo_shader_fxo_precise_6655)).y;
                r2.z = asuint((saturate(dot(asfloat(r4.xyzx).xyz, (-float4(g_sunLight.m_dir.x, g_sunLight.m_dir.y, g_sunLight.m_dir.z, 0.0f).xyzx).xyz).xxxx))).z;
                r2.z = asuint((log2(asfloat(r2.zzzz)))).z;
                precise float4 fxo_shader_fxo_precise_6971 = asfloat(r1.zzzz) * asfloat(r2.zzzz);
                r1.z = asuint((fxo_shader_fxo_precise_6971)).z;
                r1.z = asuint((exp2(asfloat(r1.zzzz)))).z;
                precise float4 fxo_shader_fxo_precise_7136 = asfloat(r1.zzzz) * float4(g_fogParams.m_scatterColorSunExp.x, g_fogParams.m_scatterColorSunExp.y, g_fogParams.m_scatterColorSunExp.z, g_fogParams.m_scatterColorSunExp.w).xyzx;
                r4.xyz = asuint((fxo_shader_fxo_precise_7136)).xyz;
                precise float4 fxo_shader_fxo_precise_7397 = mad(asfloat(r3.xxxx), asfloat(r3.yyyy), (-float4(g_fogParams.m_scatterStartEnabled.x, g_fogParams.m_scatterStartEnabled.y, g_fogParams.m_scatterStartEnabled.z, g_fogParams.m_scatterStartEnabled.w).xxxx));
                r1.z = asuint((fxo_shader_fxo_precise_7397)).z;
                r1.z = asuint((max(asfloat(r1.zzzz), (0.0f).xxxx))).z;
                precise float4 fxo_shader_fxo_precise_7742 = asfloat(r1.zzzz) * asfloat(r2.xxxx);
                r1.z = asuint((fxo_shader_fxo_precise_7742)).z;
                r1.z = asuint((exp2((-asfloat(r1.zzzz))))).z;
                r1.z = asuint((min(asfloat(r1.zzzz), (1.0f).xxxx))).z;
                precise float4 fxo_shader_fxo_precise_7969 = (-asfloat(r1.zzzz)) + (1.0f).xxxx;
                r1.z = asuint((fxo_shader_fxo_precise_7969)).z;
                precise float4 fxo_shader_fxo_precise_8085 = (-asfloat(r1.zzzz)) + (1.0f).xxxx;
                r2.x = asuint((fxo_shader_fxo_precise_8085)).x;
                precise float4 fxo_shader_fxo_precise_8201 = mad(asfloat(r0.wwww), asfloat(r2.xxxx), asfloat(r1.zzzz));
                r1.z = asuint((fxo_shader_fxo_precise_8201)).z;
                precise float4 fxo_shader_fxo_precise_8341 = asfloat(r1.zzzz) * asfloat(r4.xxyz);
                r3.yzw = asuint((fxo_shader_fxo_precise_8341)).yzw;
                r1.z = asuint((exp2((-asfloat(r2.yyyy))))).z;
                r1.z = asuint((min(asfloat(r1.zzzz), (1.0f).xxxx))).z;
                precise float4 fxo_shader_fxo_precise_8572 = (-asfloat(r1.zzzz)) + (1.0f).xxxx;
                r1.z = asuint((fxo_shader_fxo_precise_8572)).z;
                precise float4 fxo_shader_fxo_precise_8688 = (-asfloat(r1.zzzz)) + (1.0f).xxxx;
                r2.x = asuint((fxo_shader_fxo_precise_8688)).x;
                precise float4 fxo_shader_fxo_precise_8804 = mad(asfloat(r0.wwww), asfloat(r2.xxxx), asfloat(r1.zzzz));
                r0.w = asuint((fxo_shader_fxo_precise_8804)).w;
                precise float4 fxo_shader_fxo_precise_8944 = mad(float4(g_fogParams.m_colorEdgeFog.x, g_fogParams.m_colorEdgeFog.y, g_fogParams.m_colorEdgeFog.z, g_fogParams.m_colorEdgeFog.w).xyzx, asfloat(r0.wwww), asfloat(r3.yzwy));
                r2.xyz = asuint((fxo_shader_fxo_precise_8944)).xyz;
                precise float4 fxo_shader_fxo_precise_9203 = asfloat(r2.xyzx) * float4(g_fogParams.m_scatterStartEnabled.x, g_fogParams.m_scatterStartEnabled.y, g_fogParams.m_scatterStartEnabled.z, g_fogParams.m_scatterStartEnabled.w).yyyy;
                r4.xyz = asuint((fxo_shader_fxo_precise_9203)).xyz;
                precise float4 fxo_shader_fxo_precise_9468 = mad((-asfloat(r0.wwww)), float4(g_fogParams.m_scatterStartEnabled.x, g_fogParams.m_scatterStartEnabled.y, g_fogParams.m_scatterStartEnabled.z, g_fogParams.m_scatterStartEnabled.w).yyyy, (1.0f).xxxx);
                r4.w = asuint((fxo_shader_fxo_precise_9468)).w;
                if (asuint((float4(g_volumetricFogParams.fogStart, g_volumetricFogParams.fogDistance, asfloat(g_volumetricFogParams.fogTextureDepth), asfloat(g_volumetricFogParams.fogEnabled)).wwww).x) != 0u) {
                    r0.w = asuint((sqrt(asfloat(r3.xxxx)))).w;
                    precise float4 fxo_shader_fxo_precise_9999 = asfloat(r0.wwww) / float4(g_volumetricFogParams.fogStart, g_volumetricFogParams.fogDistance, asfloat(g_volumetricFogParams.fogTextureDepth), asfloat(g_volumetricFogParams.fogEnabled)).yyyy;
                    r0.w = asuint((fxo_shader_fxo_precise_9999)).w;
                    precise float4 fxo_shader_fxo_precise_10278 = asfloat(r0.yyyy) * float4(g_jitteredViewProjMat[1][0], g_jitteredViewProjMat[1][1], g_jitteredViewProjMat[1][2], g_jitteredViewProjMat[1][3]).xywx;
                    r2.xyz = asuint((fxo_shader_fxo_precise_10278)).xyz;
                    precise float4 fxo_shader_fxo_precise_10521 = mad(asfloat(r0.xxxx), float4(g_jitteredViewProjMat[0][0], g_jitteredViewProjMat[0][1], g_jitteredViewProjMat[0][2], g_jitteredViewProjMat[0][3]).xywx, asfloat(r2.xyzx));
                    r2.xyz = asuint((fxo_shader_fxo_precise_10521)).xyz;
                    precise float4 fxo_shader_fxo_precise_10786 = mad(asfloat(r0.zzzz), float4(g_jitteredViewProjMat[2][0], g_jitteredViewProjMat[2][1], g_jitteredViewProjMat[2][2], g_jitteredViewProjMat[2][3]).xywx, asfloat(r2.xyzx));
                    r2.xyz = asuint((fxo_shader_fxo_precise_10786)).xyz;
                    precise float4 fxo_shader_fxo_precise_11051 = asfloat(r2.xyzx) + float4(g_jitteredViewProjMat[3][0], g_jitteredViewProjMat[3][1], g_jitteredViewProjMat[3][2], g_jitteredViewProjMat[3][3]).xywx;
                    r2.xyz = asuint((fxo_shader_fxo_precise_11051)).xyz;
                    precise float4 fxo_shader_fxo_precise_11294 = asfloat(r2.xyxx) / asfloat(r2.zzzz);
                    r2.xy = asuint((fxo_shader_fxo_precise_11294)).xy;
                    precise float4 fxo_shader_fxo_precise_11424 = saturate(mad(asfloat(r2.xyxx), float4(0.5f, -0.5f, 0.0f, 0.0f), float4(0.5f, 0.5f, 0.0f, 0.0f)));
                    r2.xy = asuint((fxo_shader_fxo_precise_11424)).xy;
                    r1.z = asuint((float4(asuint(float4(g_volumetricFogParams.fogStart, g_volumetricFogParams.fogDistance, asfloat(g_volumetricFogParams.fogTextureDepth), asfloat(g_volumetricFogParams.fogEnabled)).zzzz)))).z;
                    precise float4 fxo_shader_fxo_precise_11828 = asfloat(r0.wwww) * asfloat(r1.zzzz);
                    r0.w = asuint((fxo_shader_fxo_precise_11828)).w;
                    precise float4 fxo_shader_fxo_precise_11956 = asfloat(r0.wwww) / float4(g_volumetricFogParams.curveCConst, g_volumetricFogParams.curvePConst, 0.0f, 0.0f).xxxx;
                    r0.w = asuint((fxo_shader_fxo_precise_11956)).w;
                    precise float4 fxo_shader_fxo_precise_12161 = asfloat(r0.wwww) + (1.0f).xxxx;
                    r0.w = asuint((fxo_shader_fxo_precise_12161)).w;
                    r0.w = asuint((log2(asfloat(r0.wwww)))).w;
                    precise float4 fxo_shader_fxo_precise_12335 = asfloat(r0.wwww) * float4(g_volumetricFogParams.curveCConst, g_volumetricFogParams.curvePConst, 0.0f, 0.0f).yyyy;
                    r0.w = asuint((fxo_shader_fxo_precise_12335)).w;
                    precise float4 fxo_shader_fxo_precise_12540 = asfloat(r0.wwww) * (1.0000002f).xxxx;
                    r0.w = asuint((fxo_shader_fxo_precise_12540)).w;
                    precise float4 fxo_shader_fxo_precise_12663 = saturate(asfloat(r0.wwww) / asfloat(r1.zzzz));
                    r2.z = asuint((fxo_shader_fxo_precise_12663)).z;
                    r3.xyzw = asuint((g_volumetricFogTexture.SampleLevel(SS_FILTER_LINEAR_ADDRESS_CLAMP_shared, asfloat(r2.xyzx).xyz, (0.0f).xxxx.x).xyzw)).xyzw;
                    precise float4 fxo_shader_fxo_precise_12951 = mad(asfloat(r4.xyzx), asfloat(r3.wwww), asfloat(r3.xyzx));
                    r4.xyz = asuint((fxo_shader_fxo_precise_12951)).xyz;
                    precise float4 fxo_shader_fxo_precise_13105 = asfloat(r3.wwww) * asfloat(r4.wwww);
                    r4.w = asuint((fxo_shader_fxo_precise_13105)).w;
                }
            }
        }
    }
    if (fxo_selection2 == true) {
        if (fxo_selection1 == true) {
            if (asuint((float4(g_volumetricFogParams.fogStart, g_volumetricFogParams.fogDistance, asfloat(g_volumetricFogParams.fogTextureDepth), asfloat(g_volumetricFogParams.fogEnabled)).wwww).x) != 0u) {
                r0.w = asuint((sqrt(asfloat(r1.yyyy)))).w;
                if (fxo_selection0 == true) {
                    precise float4 fxo_shader_fxo_precise_14723 = asfloat(r0.wwww) / float4(g_volumetricFogParams.fogStart, g_volumetricFogParams.fogDistance, asfloat(g_volumetricFogParams.fogTextureDepth), asfloat(g_volumetricFogParams.fogEnabled)).yyyy;
                    r0.w = asuint((fxo_shader_fxo_precise_14723)).w;
                    precise float4 fxo_shader_fxo_precise_15004 = asfloat(r0.yyyy) * float4(g_jitteredViewProjMat[1][0], g_jitteredViewProjMat[1][1], g_jitteredViewProjMat[1][2], g_jitteredViewProjMat[1][3]).xywx;
                    r1.xyz = asuint((fxo_shader_fxo_precise_15004)).xyz;
                    precise float4 fxo_shader_fxo_precise_15247 = mad(asfloat(r0.xxxx), float4(g_jitteredViewProjMat[0][0], g_jitteredViewProjMat[0][1], g_jitteredViewProjMat[0][2], g_jitteredViewProjMat[0][3]).xywx, asfloat(r1.xyzx));
                    r1.xyz = asuint((fxo_shader_fxo_precise_15247)).xyz;
                    precise float4 fxo_shader_fxo_precise_15512 = mad(asfloat(r0.zzzz), float4(g_jitteredViewProjMat[2][0], g_jitteredViewProjMat[2][1], g_jitteredViewProjMat[2][2], g_jitteredViewProjMat[2][3]).xywx, asfloat(r1.xyzx));
                    r1.xyz = asuint((fxo_shader_fxo_precise_15512)).xyz;
                    precise float4 fxo_shader_fxo_precise_15777 = asfloat(r1.xyzx) + float4(g_jitteredViewProjMat[3][0], g_jitteredViewProjMat[3][1], g_jitteredViewProjMat[3][2], g_jitteredViewProjMat[3][3]).xywx;
                    r1.xyz = asuint((fxo_shader_fxo_precise_15777)).xyz;
                    precise float4 fxo_shader_fxo_precise_16020 = asfloat(r1.xyxx) / asfloat(r1.zzzz);
                    r1.xy = asuint((fxo_shader_fxo_precise_16020)).xy;
                    precise float4 fxo_shader_fxo_precise_16150 = saturate(mad(asfloat(r1.xyxx), float4(0.5f, -0.5f, 0.0f, 0.0f), float4(0.5f, 0.5f, 0.0f, 0.0f)));
                    r1.xy = asuint((fxo_shader_fxo_precise_16150)).xy;
                }
                else {
                    precise float4 fxo_shader_fxo_precise_13255 = asfloat(r0.wwww) / float4(g_volumetricFogParams.fogStart, g_volumetricFogParams.fogDistance, asfloat(g_volumetricFogParams.fogTextureDepth), asfloat(g_volumetricFogParams.fogEnabled)).yyyy;
                    r0.w = asuint((fxo_shader_fxo_precise_13255)).w;
                    precise float4 fxo_shader_fxo_precise_13536 = asfloat(r0.yyyy) * float4(g_jitteredViewProjMat[1][0], g_jitteredViewProjMat[1][1], g_jitteredViewProjMat[1][2], g_jitteredViewProjMat[1][3]).xywx;
                    r1.xyz = asuint((fxo_shader_fxo_precise_13536)).xyz;
                    precise float4 fxo_shader_fxo_precise_13779 = mad(asfloat(r0.xxxx), float4(g_jitteredViewProjMat[0][0], g_jitteredViewProjMat[0][1], g_jitteredViewProjMat[0][2], g_jitteredViewProjMat[0][3]).xywx, asfloat(r1.xyzx));
                    r1.xyz = asuint((fxo_shader_fxo_precise_13779)).xyz;
                    precise float4 fxo_shader_fxo_precise_14044 = mad(asfloat(r0.zzzz), float4(g_jitteredViewProjMat[2][0], g_jitteredViewProjMat[2][1], g_jitteredViewProjMat[2][2], g_jitteredViewProjMat[2][3]).xywx, asfloat(r1.xyzx));
                    r1.xyz = asuint((fxo_shader_fxo_precise_14044)).xyz;
                    precise float4 fxo_shader_fxo_precise_14309 = asfloat(r1.xyzx) + float4(g_jitteredViewProjMat[3][0], g_jitteredViewProjMat[3][1], g_jitteredViewProjMat[3][2], g_jitteredViewProjMat[3][3]).xywx;
                    r1.xyz = asuint((fxo_shader_fxo_precise_14309)).xyz;
                    precise float4 fxo_shader_fxo_precise_14552 = asfloat(r1.xyxx) / asfloat(r1.zzzz);
                    r1.xy = asuint((fxo_shader_fxo_precise_14552)).xy;
                    precise float4 fxo_shader_fxo_precise_14682 = saturate(mad(asfloat(r1.xyxx), float4(0.5f, -0.5f, 0.0f, 0.0f), float4(0.5f, 0.5f, 0.0f, 0.0f)));
                    r1.xy = asuint((fxo_shader_fxo_precise_14682)).xy;
                }
                r2.z = asuint((float4(asuint(float4(g_volumetricFogParams.fogStart, g_volumetricFogParams.fogDistance, asfloat(g_volumetricFogParams.fogTextureDepth), asfloat(g_volumetricFogParams.fogEnabled)).zzzz)))).z;
                if (fxo_selection0 == true) {
                    precise float4 fxo_shader_fxo_precise_16554 = asfloat(r0.wwww) * asfloat(r2.zzzz);
                    r0.w = asuint((fxo_shader_fxo_precise_16554)).w;
                    precise float4 fxo_shader_fxo_precise_16682 = asfloat(r0.wwww) / float4(g_volumetricFogParams.curveCConst, g_volumetricFogParams.curvePConst, 0.0f, 0.0f).xxxx;
                    r0.w = asuint((fxo_shader_fxo_precise_16682)).w;
                    precise float4 fxo_shader_fxo_precise_16887 = asfloat(r0.wwww) + (1.0f).xxxx;
                    r0.w = asuint((fxo_shader_fxo_precise_16887)).w;
                }
                else {
                    precise float4 fxo_shader_fxo_precise_15086 = asfloat(r0.wwww) * asfloat(r2.zzzz);
                    r0.w = asuint((fxo_shader_fxo_precise_15086)).w;
                    precise float4 fxo_shader_fxo_precise_15214 = asfloat(r0.wwww) / float4(g_volumetricFogParams.curveCConst, g_volumetricFogParams.curvePConst, 0.0f, 0.0f).xxxx;
                    r0.w = asuint((fxo_shader_fxo_precise_15214)).w;
                    precise float4 fxo_shader_fxo_precise_15419 = asfloat(r0.wwww) + (1.0f).xxxx;
                    r0.w = asuint((fxo_shader_fxo_precise_15419)).w;
                }
                r0.w = asuint((log2(asfloat(r0.wwww)))).w;
                if (fxo_selection0 == true) {
                    precise float4 fxo_shader_fxo_precise_17061 = asfloat(r0.wwww) * float4(g_volumetricFogParams.curveCConst, g_volumetricFogParams.curvePConst, 0.0f, 0.0f).yyyy;
                    r0.w = asuint((fxo_shader_fxo_precise_17061)).w;
                    precise float4 fxo_shader_fxo_precise_17266 = asfloat(r0.wwww) * (1.0000002f).xxxx;
                    r0.w = asuint((fxo_shader_fxo_precise_17266)).w;
                    precise float4 fxo_shader_fxo_precise_17389 = saturate(asfloat(r0.wwww) / asfloat(r2.zzzz));
                    r1.z = asuint((fxo_shader_fxo_precise_17389)).z;
                }
                else {
                    precise float4 fxo_shader_fxo_precise_15593 = asfloat(r0.wwww) * float4(g_volumetricFogParams.curveCConst, g_volumetricFogParams.curvePConst, 0.0f, 0.0f).yyyy;
                    r0.w = asuint((fxo_shader_fxo_precise_15593)).w;
                    precise float4 fxo_shader_fxo_precise_15798 = asfloat(r0.wwww) * (1.0000002f).xxxx;
                    r0.w = asuint((fxo_shader_fxo_precise_15798)).w;
                    precise float4 fxo_shader_fxo_precise_15921 = saturate(asfloat(r0.wwww) / asfloat(r2.zzzz));
                    r1.z = asuint((fxo_shader_fxo_precise_15921)).z;
                }
                r4.xyzw = asuint((g_volumetricFogTexture.SampleLevel(SS_FILTER_LINEAR_ADDRESS_CLAMP_shared, asfloat(r1.xyzx).xyz, (0.0f).xxxx.x).xyzw)).xyzw;
                if (fxo_selection0 == true) {
                    precise float4 fxo_shader_fxo_precise_17677 = mad(asfloat(r3.xyzx), asfloat(r4.wwww), asfloat(r4.xyzx));
                    r3.xyz = asuint((fxo_shader_fxo_precise_17677)).xyz;
                    precise float4 fxo_shader_fxo_precise_17831 = asfloat(r3.wwww) * asfloat(r4.wwww);
                    r3.w = asuint((fxo_shader_fxo_precise_17831)).w;
                }
                else {
                    precise float4 fxo_shader_fxo_precise_16209 = mad(asfloat(r3.xyzx), asfloat(r4.wwww), asfloat(r4.xyzx));
                    r3.xyz = asuint((fxo_shader_fxo_precise_16209)).xyz;
                    precise float4 fxo_shader_fxo_precise_16363 = asfloat(r3.wwww) * asfloat(r4.wwww);
                    r3.w = asuint((fxo_shader_fxo_precise_16363)).w;
                }
            }
        }
        else {
            if (fxo_selection0 == true) {
                if (asuint((float4(g_volumetricFogParams.fogStart, g_volumetricFogParams.fogDistance, asfloat(g_volumetricFogParams.fogTextureDepth), asfloat(g_volumetricFogParams.fogEnabled)).wwww).x) != 0u) {
                    r0.w = asuint((sqrt(asfloat(r1.yyyy)))).w;
                    precise float4 fxo_shader_fxo_precise_13226 = asfloat(r0.wwww) / float4(g_volumetricFogParams.fogStart, g_volumetricFogParams.fogDistance, asfloat(g_volumetricFogParams.fogTextureDepth), asfloat(g_volumetricFogParams.fogEnabled)).yyyy;
                    r0.w = asuint((fxo_shader_fxo_precise_13226)).w;
                    precise float4 fxo_shader_fxo_precise_13507 = asfloat(r0.yyyy) * float4(g_jitteredViewProjMat[1][0], g_jitteredViewProjMat[1][1], g_jitteredViewProjMat[1][2], g_jitteredViewProjMat[1][3]).xywx;
                    r1.xyz = asuint((fxo_shader_fxo_precise_13507)).xyz;
                    precise float4 fxo_shader_fxo_precise_13750 = mad(asfloat(r0.xxxx), float4(g_jitteredViewProjMat[0][0], g_jitteredViewProjMat[0][1], g_jitteredViewProjMat[0][2], g_jitteredViewProjMat[0][3]).xywx, asfloat(r1.xyzx));
                    r1.xyz = asuint((fxo_shader_fxo_precise_13750)).xyz;
                    precise float4 fxo_shader_fxo_precise_14015 = mad(asfloat(r0.zzzz), float4(g_jitteredViewProjMat[2][0], g_jitteredViewProjMat[2][1], g_jitteredViewProjMat[2][2], g_jitteredViewProjMat[2][3]).xywx, asfloat(r1.xyzx));
                    r1.xyz = asuint((fxo_shader_fxo_precise_14015)).xyz;
                    precise float4 fxo_shader_fxo_precise_14280 = asfloat(r1.xyzx) + float4(g_jitteredViewProjMat[3][0], g_jitteredViewProjMat[3][1], g_jitteredViewProjMat[3][2], g_jitteredViewProjMat[3][3]).xywx;
                    r1.xyz = asuint((fxo_shader_fxo_precise_14280)).xyz;
                    precise float4 fxo_shader_fxo_precise_14523 = asfloat(r1.xyxx) / asfloat(r1.zzzz);
                    r1.xy = asuint((fxo_shader_fxo_precise_14523)).xy;
                    precise float4 fxo_shader_fxo_precise_14653 = saturate(mad(asfloat(r1.xyxx), float4(0.5f, -0.5f, 0.0f, 0.0f), float4(0.5f, 0.5f, 0.0f, 0.0f)));
                    r1.xy = asuint((fxo_shader_fxo_precise_14653)).xy;
                    r2.z = asuint((float4(asuint(float4(g_volumetricFogParams.fogStart, g_volumetricFogParams.fogDistance, asfloat(g_volumetricFogParams.fogTextureDepth), asfloat(g_volumetricFogParams.fogEnabled)).zzzz)))).z;
                    precise float4 fxo_shader_fxo_precise_15057 = asfloat(r0.wwww) * asfloat(r2.zzzz);
                    r0.w = asuint((fxo_shader_fxo_precise_15057)).w;
                    precise float4 fxo_shader_fxo_precise_15185 = asfloat(r0.wwww) / float4(g_volumetricFogParams.curveCConst, g_volumetricFogParams.curvePConst, 0.0f, 0.0f).xxxx;
                    r0.w = asuint((fxo_shader_fxo_precise_15185)).w;
                    precise float4 fxo_shader_fxo_precise_15390 = asfloat(r0.wwww) + (1.0f).xxxx;
                    r0.w = asuint((fxo_shader_fxo_precise_15390)).w;
                    r0.w = asuint((log2(asfloat(r0.wwww)))).w;
                    precise float4 fxo_shader_fxo_precise_15564 = asfloat(r0.wwww) * float4(g_volumetricFogParams.curveCConst, g_volumetricFogParams.curvePConst, 0.0f, 0.0f).yyyy;
                    r0.w = asuint((fxo_shader_fxo_precise_15564)).w;
                    precise float4 fxo_shader_fxo_precise_15769 = asfloat(r0.wwww) * (1.0000002f).xxxx;
                    r0.w = asuint((fxo_shader_fxo_precise_15769)).w;
                    precise float4 fxo_shader_fxo_precise_15892 = saturate(asfloat(r0.wwww) / asfloat(r2.zzzz));
                    r1.z = asuint((fxo_shader_fxo_precise_15892)).z;
                    r4.xyzw = asuint((g_volumetricFogTexture.SampleLevel(SS_FILTER_LINEAR_ADDRESS_CLAMP_shared, asfloat(r1.xyzx).xyz, (0.0f).xxxx.x).xyzw)).xyzw;
                    precise float4 fxo_shader_fxo_precise_16180 = mad(asfloat(r3.xyzx), asfloat(r4.wwww), asfloat(r4.xyzx));
                    r3.xyz = asuint((fxo_shader_fxo_precise_16180)).xyz;
                    precise float4 fxo_shader_fxo_precise_16334 = asfloat(r3.wwww) * asfloat(r4.wwww);
                    r3.w = asuint((fxo_shader_fxo_precise_16334)).w;
                }
            }
        }
    }
    else {
        if (fxo_selection1 == true) {
            if (asuint((float4(g_volumetricFogParams.fogStart, g_volumetricFogParams.fogDistance, asfloat(g_volumetricFogParams.fogTextureDepth), asfloat(g_volumetricFogParams.fogEnabled)).wwww).x) != 0u) {
                r0.w = asuint((sqrt(asfloat(r1.yyyy)))).w;
                if (fxo_selection0 == true) {
                    precise float4 fxo_shader_fxo_precise_14297 = asfloat(r0.wwww) / float4(g_volumetricFogParams.fogStart, g_volumetricFogParams.fogDistance, asfloat(g_volumetricFogParams.fogTextureDepth), asfloat(g_volumetricFogParams.fogEnabled)).yyyy;
                    r0.w = asuint((fxo_shader_fxo_precise_14297)).w;
                    precise float4 fxo_shader_fxo_precise_14578 = asfloat(r0.yyyy) * float4(g_jitteredViewProjMat[1][0], g_jitteredViewProjMat[1][1], g_jitteredViewProjMat[1][2], g_jitteredViewProjMat[1][3]).xywx;
                    r1.xyz = asuint((fxo_shader_fxo_precise_14578)).xyz;
                    precise float4 fxo_shader_fxo_precise_14821 = mad(asfloat(r0.xxxx), float4(g_jitteredViewProjMat[0][0], g_jitteredViewProjMat[0][1], g_jitteredViewProjMat[0][2], g_jitteredViewProjMat[0][3]).xywx, asfloat(r1.xyzx));
                    r1.xyz = asuint((fxo_shader_fxo_precise_14821)).xyz;
                    precise float4 fxo_shader_fxo_precise_15086 = mad(asfloat(r0.zzzz), float4(g_jitteredViewProjMat[2][0], g_jitteredViewProjMat[2][1], g_jitteredViewProjMat[2][2], g_jitteredViewProjMat[2][3]).xywx, asfloat(r1.xyzx));
                    r1.xyz = asuint((fxo_shader_fxo_precise_15086)).xyz;
                    precise float4 fxo_shader_fxo_precise_15351 = asfloat(r1.xyzx) + float4(g_jitteredViewProjMat[3][0], g_jitteredViewProjMat[3][1], g_jitteredViewProjMat[3][2], g_jitteredViewProjMat[3][3]).xywx;
                    r1.xyz = asuint((fxo_shader_fxo_precise_15351)).xyz;
                    precise float4 fxo_shader_fxo_precise_15594 = asfloat(r1.xyxx) / asfloat(r1.zzzz);
                    r1.xy = asuint((fxo_shader_fxo_precise_15594)).xy;
                    precise float4 fxo_shader_fxo_precise_15724 = saturate(mad(asfloat(r1.xyxx), float4(0.5f, -0.5f, 0.0f, 0.0f), float4(0.5f, 0.5f, 0.0f, 0.0f)));
                    r1.xy = asuint((fxo_shader_fxo_precise_15724)).xy;
                }
                else {
                    precise float4 fxo_shader_fxo_precise_12827 = asfloat(r0.wwww) / float4(g_volumetricFogParams.fogStart, g_volumetricFogParams.fogDistance, asfloat(g_volumetricFogParams.fogTextureDepth), asfloat(g_volumetricFogParams.fogEnabled)).yyyy;
                    r0.w = asuint((fxo_shader_fxo_precise_12827)).w;
                    precise float4 fxo_shader_fxo_precise_13108 = asfloat(r0.yyyy) * float4(g_jitteredViewProjMat[1][0], g_jitteredViewProjMat[1][1], g_jitteredViewProjMat[1][2], g_jitteredViewProjMat[1][3]).xywx;
                    r1.xyz = asuint((fxo_shader_fxo_precise_13108)).xyz;
                    precise float4 fxo_shader_fxo_precise_13351 = mad(asfloat(r0.xxxx), float4(g_jitteredViewProjMat[0][0], g_jitteredViewProjMat[0][1], g_jitteredViewProjMat[0][2], g_jitteredViewProjMat[0][3]).xywx, asfloat(r1.xyzx));
                    r1.xyz = asuint((fxo_shader_fxo_precise_13351)).xyz;
                    precise float4 fxo_shader_fxo_precise_13616 = mad(asfloat(r0.zzzz), float4(g_jitteredViewProjMat[2][0], g_jitteredViewProjMat[2][1], g_jitteredViewProjMat[2][2], g_jitteredViewProjMat[2][3]).xywx, asfloat(r1.xyzx));
                    r1.xyz = asuint((fxo_shader_fxo_precise_13616)).xyz;
                    precise float4 fxo_shader_fxo_precise_13881 = asfloat(r1.xyzx) + float4(g_jitteredViewProjMat[3][0], g_jitteredViewProjMat[3][1], g_jitteredViewProjMat[3][2], g_jitteredViewProjMat[3][3]).xywx;
                    r1.xyz = asuint((fxo_shader_fxo_precise_13881)).xyz;
                    precise float4 fxo_shader_fxo_precise_14124 = asfloat(r1.xyxx) / asfloat(r1.zzzz);
                    r1.xy = asuint((fxo_shader_fxo_precise_14124)).xy;
                    precise float4 fxo_shader_fxo_precise_14254 = saturate(mad(asfloat(r1.xyxx), float4(0.5f, -0.5f, 0.0f, 0.0f), float4(0.5f, 0.5f, 0.0f, 0.0f)));
                    r1.xy = asuint((fxo_shader_fxo_precise_14254)).xy;
                }
                r2.z = asuint((float4(asuint(float4(g_volumetricFogParams.fogStart, g_volumetricFogParams.fogDistance, asfloat(g_volumetricFogParams.fogTextureDepth), asfloat(g_volumetricFogParams.fogEnabled)).zzzz)))).z;
                if (fxo_selection0 == true) {
                    precise float4 fxo_shader_fxo_precise_16128 = asfloat(r0.wwww) * asfloat(r2.zzzz);
                    r0.w = asuint((fxo_shader_fxo_precise_16128)).w;
                    precise float4 fxo_shader_fxo_precise_16256 = asfloat(r0.wwww) / float4(g_volumetricFogParams.curveCConst, g_volumetricFogParams.curvePConst, 0.0f, 0.0f).xxxx;
                    r0.w = asuint((fxo_shader_fxo_precise_16256)).w;
                    precise float4 fxo_shader_fxo_precise_16461 = asfloat(r0.wwww) + (1.0f).xxxx;
                    r0.w = asuint((fxo_shader_fxo_precise_16461)).w;
                }
                else {
                    precise float4 fxo_shader_fxo_precise_14658 = asfloat(r0.wwww) * asfloat(r2.zzzz);
                    r0.w = asuint((fxo_shader_fxo_precise_14658)).w;
                    precise float4 fxo_shader_fxo_precise_14786 = asfloat(r0.wwww) / float4(g_volumetricFogParams.curveCConst, g_volumetricFogParams.curvePConst, 0.0f, 0.0f).xxxx;
                    r0.w = asuint((fxo_shader_fxo_precise_14786)).w;
                    precise float4 fxo_shader_fxo_precise_14991 = asfloat(r0.wwww) + (1.0f).xxxx;
                    r0.w = asuint((fxo_shader_fxo_precise_14991)).w;
                }
                r0.w = asuint((log2(asfloat(r0.wwww)))).w;
                if (fxo_selection0 == true) {
                    precise float4 fxo_shader_fxo_precise_16635 = asfloat(r0.wwww) * float4(g_volumetricFogParams.curveCConst, g_volumetricFogParams.curvePConst, 0.0f, 0.0f).yyyy;
                    r0.w = asuint((fxo_shader_fxo_precise_16635)).w;
                    precise float4 fxo_shader_fxo_precise_16840 = asfloat(r0.wwww) * (1.0000002f).xxxx;
                    r0.w = asuint((fxo_shader_fxo_precise_16840)).w;
                    precise float4 fxo_shader_fxo_precise_16963 = saturate(asfloat(r0.wwww) / asfloat(r2.zzzz));
                    r1.z = asuint((fxo_shader_fxo_precise_16963)).z;
                }
                else {
                    precise float4 fxo_shader_fxo_precise_15165 = asfloat(r0.wwww) * float4(g_volumetricFogParams.curveCConst, g_volumetricFogParams.curvePConst, 0.0f, 0.0f).yyyy;
                    r0.w = asuint((fxo_shader_fxo_precise_15165)).w;
                    precise float4 fxo_shader_fxo_precise_15370 = asfloat(r0.wwww) * (1.0000002f).xxxx;
                    r0.w = asuint((fxo_shader_fxo_precise_15370)).w;
                    precise float4 fxo_shader_fxo_precise_15493 = saturate(asfloat(r0.wwww) / asfloat(r2.zzzz));
                    r1.z = asuint((fxo_shader_fxo_precise_15493)).z;
                }
                r4.xyzw = asuint((g_volumetricFogTexture.SampleLevel(SS_FILTER_LINEAR_ADDRESS_CLAMP_shared, asfloat(r1.xyzx).xyz, (0.0f).xxxx.x).xyzw)).xyzw;
                if (fxo_selection0 == true) {
                    precise float4 fxo_shader_fxo_precise_17251 = mad(asfloat(r3.xyzx), asfloat(r4.wwww), asfloat(r4.xyzx));
                    r3.xyz = asuint((fxo_shader_fxo_precise_17251)).xyz;
                    precise float4 fxo_shader_fxo_precise_17405 = asfloat(r3.wwww) * asfloat(r4.wwww);
                    r3.w = asuint((fxo_shader_fxo_precise_17405)).w;
                }
                else {
                    precise float4 fxo_shader_fxo_precise_15781 = mad(asfloat(r3.xyzx), asfloat(r4.wwww), asfloat(r4.xyzx));
                    r3.xyz = asuint((fxo_shader_fxo_precise_15781)).xyz;
                    precise float4 fxo_shader_fxo_precise_15935 = asfloat(r3.wwww) * asfloat(r4.wwww);
                    r3.w = asuint((fxo_shader_fxo_precise_15935)).w;
                }
            }
        }
        else {
            if (fxo_selection0 == true) {
                if (asuint((float4(g_volumetricFogParams.fogStart, g_volumetricFogParams.fogDistance, asfloat(g_volumetricFogParams.fogTextureDepth), asfloat(g_volumetricFogParams.fogEnabled)).wwww).x) != 0u) {
                    r0.w = asuint((sqrt(asfloat(r1.yyyy)))).w;
                    precise float4 fxo_shader_fxo_precise_12798 = asfloat(r0.wwww) / float4(g_volumetricFogParams.fogStart, g_volumetricFogParams.fogDistance, asfloat(g_volumetricFogParams.fogTextureDepth), asfloat(g_volumetricFogParams.fogEnabled)).yyyy;
                    r0.w = asuint((fxo_shader_fxo_precise_12798)).w;
                    precise float4 fxo_shader_fxo_precise_13079 = asfloat(r0.yyyy) * float4(g_jitteredViewProjMat[1][0], g_jitteredViewProjMat[1][1], g_jitteredViewProjMat[1][2], g_jitteredViewProjMat[1][3]).xywx;
                    r1.xyz = asuint((fxo_shader_fxo_precise_13079)).xyz;
                    precise float4 fxo_shader_fxo_precise_13322 = mad(asfloat(r0.xxxx), float4(g_jitteredViewProjMat[0][0], g_jitteredViewProjMat[0][1], g_jitteredViewProjMat[0][2], g_jitteredViewProjMat[0][3]).xywx, asfloat(r1.xyzx));
                    r1.xyz = asuint((fxo_shader_fxo_precise_13322)).xyz;
                    precise float4 fxo_shader_fxo_precise_13587 = mad(asfloat(r0.zzzz), float4(g_jitteredViewProjMat[2][0], g_jitteredViewProjMat[2][1], g_jitteredViewProjMat[2][2], g_jitteredViewProjMat[2][3]).xywx, asfloat(r1.xyzx));
                    r1.xyz = asuint((fxo_shader_fxo_precise_13587)).xyz;
                    precise float4 fxo_shader_fxo_precise_13852 = asfloat(r1.xyzx) + float4(g_jitteredViewProjMat[3][0], g_jitteredViewProjMat[3][1], g_jitteredViewProjMat[3][2], g_jitteredViewProjMat[3][3]).xywx;
                    r1.xyz = asuint((fxo_shader_fxo_precise_13852)).xyz;
                    precise float4 fxo_shader_fxo_precise_14095 = asfloat(r1.xyxx) / asfloat(r1.zzzz);
                    r1.xy = asuint((fxo_shader_fxo_precise_14095)).xy;
                    precise float4 fxo_shader_fxo_precise_14225 = saturate(mad(asfloat(r1.xyxx), float4(0.5f, -0.5f, 0.0f, 0.0f), float4(0.5f, 0.5f, 0.0f, 0.0f)));
                    r1.xy = asuint((fxo_shader_fxo_precise_14225)).xy;
                    r2.z = asuint((float4(asuint(float4(g_volumetricFogParams.fogStart, g_volumetricFogParams.fogDistance, asfloat(g_volumetricFogParams.fogTextureDepth), asfloat(g_volumetricFogParams.fogEnabled)).zzzz)))).z;
                    precise float4 fxo_shader_fxo_precise_14629 = asfloat(r0.wwww) * asfloat(r2.zzzz);
                    r0.w = asuint((fxo_shader_fxo_precise_14629)).w;
                    precise float4 fxo_shader_fxo_precise_14757 = asfloat(r0.wwww) / float4(g_volumetricFogParams.curveCConst, g_volumetricFogParams.curvePConst, 0.0f, 0.0f).xxxx;
                    r0.w = asuint((fxo_shader_fxo_precise_14757)).w;
                    precise float4 fxo_shader_fxo_precise_14962 = asfloat(r0.wwww) + (1.0f).xxxx;
                    r0.w = asuint((fxo_shader_fxo_precise_14962)).w;
                    r0.w = asuint((log2(asfloat(r0.wwww)))).w;
                    precise float4 fxo_shader_fxo_precise_15136 = asfloat(r0.wwww) * float4(g_volumetricFogParams.curveCConst, g_volumetricFogParams.curvePConst, 0.0f, 0.0f).yyyy;
                    r0.w = asuint((fxo_shader_fxo_precise_15136)).w;
                    precise float4 fxo_shader_fxo_precise_15341 = asfloat(r0.wwww) * (1.0000002f).xxxx;
                    r0.w = asuint((fxo_shader_fxo_precise_15341)).w;
                    precise float4 fxo_shader_fxo_precise_15464 = saturate(asfloat(r0.wwww) / asfloat(r2.zzzz));
                    r1.z = asuint((fxo_shader_fxo_precise_15464)).z;
                    r4.xyzw = asuint((g_volumetricFogTexture.SampleLevel(SS_FILTER_LINEAR_ADDRESS_CLAMP_shared, asfloat(r1.xyzx).xyz, (0.0f).xxxx.x).xyzw)).xyzw;
                    precise float4 fxo_shader_fxo_precise_15752 = mad(asfloat(r3.xyzx), asfloat(r4.wwww), asfloat(r4.xyzx));
                    r3.xyz = asuint((fxo_shader_fxo_precise_15752)).xyz;
                    precise float4 fxo_shader_fxo_precise_15906 = asfloat(r3.wwww) * asfloat(r4.wwww);
                    r3.w = asuint((fxo_shader_fxo_precise_15906)).w;
                }
            }
        }
    }
    r0.w = asuint((asfloat((float4(0.0f, 0.0f, 0.0f, 0.0f) != float4(g_localFogForwardEnable.x, g_localFogForwardEnable.y, g_localFogForwardEnable.z, g_localFogForwardEnable.w).xxxx) ? 0xffffffffu : 0u))).w;
    if (fxo_selection2 == true) {
        if (fxo_selection1 == true) {
            if (fxo_selection0 == true) {
                precise float4 fxo_shader_fxo_precise_18173 = mad(asfloat(r3.xyzx), float4(g_localFogForwardParams.x, g_localFogForwardParams.y, g_localFogForwardParams.z, g_localFogForwardParams.w).wwww, float4(g_localFogForwardParams.x, g_localFogForwardParams.y, g_localFogForwardParams.z, g_localFogForwardParams.w).xyzx);
                r4.xyz = asuint((fxo_shader_fxo_precise_18173)).xyz;
                precise float4 fxo_shader_fxo_precise_18525 = asfloat(r3.wwww) * float4(g_localFogForwardParams.x, g_localFogForwardParams.y, g_localFogForwardParams.z, g_localFogForwardParams.w).wwww;
                r4.w = asuint((fxo_shader_fxo_precise_18525)).w;
                o4.xyzw = (asuint(asfloat(r0.wwww)) != 0u ? asfloat(r4.xyzw) : asfloat(r3.xyzw)).xyzw;
                o0.xyw = (asfloat(r2.xyxw)).xyw;
                o3.w = (asfloat(r1.wwww)).w;
                o5.w = (asfloat(r2.wwww)).w;
            }
            else {
                precise float4 fxo_shader_fxo_precise_16705 = mad(asfloat(r3.xyzx), float4(g_localFogForwardParams.x, g_localFogForwardParams.y, g_localFogForwardParams.z, g_localFogForwardParams.w).wwww, float4(g_localFogForwardParams.x, g_localFogForwardParams.y, g_localFogForwardParams.z, g_localFogForwardParams.w).xyzx);
                r4.xyz = asuint((fxo_shader_fxo_precise_16705)).xyz;
                precise float4 fxo_shader_fxo_precise_17057 = asfloat(r3.wwww) * float4(g_localFogForwardParams.x, g_localFogForwardParams.y, g_localFogForwardParams.z, g_localFogForwardParams.w).wwww;
                r4.w = asuint((fxo_shader_fxo_precise_17057)).w;
                o4.xyzw = (asuint(asfloat(r0.wwww)) != 0u ? asfloat(r4.xyzw) : asfloat(r3.xyzw)).xyzw;
                o0.xyw = (asfloat(r2.xyxw)).xyw;
                o3.w = (asfloat(r1.wwww)).w;
                o5.w = (asfloat(r2.wwww)).w;
            }
        }
        else {
            if (fxo_selection0 == true) {
                precise float4 fxo_shader_fxo_precise_16676 = mad(asfloat(r3.xyzx), float4(g_localFogForwardParams.x, g_localFogForwardParams.y, g_localFogForwardParams.z, g_localFogForwardParams.w).wwww, float4(g_localFogForwardParams.x, g_localFogForwardParams.y, g_localFogForwardParams.z, g_localFogForwardParams.w).xyzx);
                r4.xyz = asuint((fxo_shader_fxo_precise_16676)).xyz;
                precise float4 fxo_shader_fxo_precise_17028 = asfloat(r3.wwww) * float4(g_localFogForwardParams.x, g_localFogForwardParams.y, g_localFogForwardParams.z, g_localFogForwardParams.w).wwww;
                r4.w = asuint((fxo_shader_fxo_precise_17028)).w;
                o4.xyzw = (asuint(asfloat(r0.wwww)) != 0u ? asfloat(r4.xyzw) : asfloat(r3.xyzw)).xyzw;
                o0.xyw = (asfloat(r2.xyxw)).xyw;
                o3.w = (asfloat(r1.wwww)).w;
                o5.w = (asfloat(r2.wwww)).w;
            }
            else {
                precise float4 fxo_shader_fxo_precise_13873 = mad(asfloat(r4.xyzx), float4(g_localFogForwardParams.x, g_localFogForwardParams.y, g_localFogForwardParams.z, g_localFogForwardParams.w).wwww, float4(g_localFogForwardParams.x, g_localFogForwardParams.y, g_localFogForwardParams.z, g_localFogForwardParams.w).xyzx);
                r3.xyz = asuint((fxo_shader_fxo_precise_13873)).xyz;
                precise float4 fxo_shader_fxo_precise_14225 = asfloat(r4.wwww) * float4(g_localFogForwardParams.x, g_localFogForwardParams.y, g_localFogForwardParams.z, g_localFogForwardParams.w).wwww;
                r3.w = asuint((fxo_shader_fxo_precise_14225)).w;
                o4.xyzw = (asuint(asfloat(r0.wwww)) != 0u ? asfloat(r3.xyzw) : asfloat(r4.xyzw)).xyzw;
                o0.xyw = (asfloat(r1.xyxw)).xyw;
                o3.w = (asfloat(r2.wwww)).w;
                o5.w = (asfloat(r1.wwww)).w;
            }
        }
    }
    else {
        if (fxo_selection1 == true) {
            if (fxo_selection0 == true) {
                precise float4 fxo_shader_fxo_precise_17747 = mad(asfloat(r3.xyzx), float4(g_localFogForwardParams.x, g_localFogForwardParams.y, g_localFogForwardParams.z, g_localFogForwardParams.w).wwww, float4(g_localFogForwardParams.x, g_localFogForwardParams.y, g_localFogForwardParams.z, g_localFogForwardParams.w).xyzx);
                r4.xyz = asuint((fxo_shader_fxo_precise_17747)).xyz;
                precise float4 fxo_shader_fxo_precise_18099 = asfloat(r3.wwww) * float4(g_localFogForwardParams.x, g_localFogForwardParams.y, g_localFogForwardParams.z, g_localFogForwardParams.w).wwww;
                r4.w = asuint((fxo_shader_fxo_precise_18099)).w;
                o4.xyzw = (asuint(asfloat(r0.wwww)) != 0u ? asfloat(r4.xyzw) : asfloat(r3.xyzw)).xyzw;
                o0.xyw = (asfloat(r2.xyxw)).xyw;
                o3.w = (asfloat(r1.wwww)).w;
                o5.w = (asfloat(r2.wwww)).w;
            }
            else {
                precise float4 fxo_shader_fxo_precise_16277 = mad(asfloat(r3.xyzx), float4(g_localFogForwardParams.x, g_localFogForwardParams.y, g_localFogForwardParams.z, g_localFogForwardParams.w).wwww, float4(g_localFogForwardParams.x, g_localFogForwardParams.y, g_localFogForwardParams.z, g_localFogForwardParams.w).xyzx);
                r4.xyz = asuint((fxo_shader_fxo_precise_16277)).xyz;
                precise float4 fxo_shader_fxo_precise_16629 = asfloat(r3.wwww) * float4(g_localFogForwardParams.x, g_localFogForwardParams.y, g_localFogForwardParams.z, g_localFogForwardParams.w).wwww;
                r4.w = asuint((fxo_shader_fxo_precise_16629)).w;
                o4.xyzw = (asuint(asfloat(r0.wwww)) != 0u ? asfloat(r4.xyzw) : asfloat(r3.xyzw)).xyzw;
                o0.xyw = (asfloat(r2.xyxw)).xyw;
                o3.w = (asfloat(r1.wwww)).w;
                o5.w = (asfloat(r2.wwww)).w;
            }
        }
        else {
            if (fxo_selection0 == true) {
                precise float4 fxo_shader_fxo_precise_16248 = mad(asfloat(r3.xyzx), float4(g_localFogForwardParams.x, g_localFogForwardParams.y, g_localFogForwardParams.z, g_localFogForwardParams.w).wwww, float4(g_localFogForwardParams.x, g_localFogForwardParams.y, g_localFogForwardParams.z, g_localFogForwardParams.w).xyzx);
                r4.xyz = asuint((fxo_shader_fxo_precise_16248)).xyz;
                precise float4 fxo_shader_fxo_precise_16600 = asfloat(r3.wwww) * float4(g_localFogForwardParams.x, g_localFogForwardParams.y, g_localFogForwardParams.z, g_localFogForwardParams.w).wwww;
                r4.w = asuint((fxo_shader_fxo_precise_16600)).w;
                o4.xyzw = (asuint(asfloat(r0.wwww)) != 0u ? asfloat(r4.xyzw) : asfloat(r3.xyzw)).xyzw;
                o0.xyw = (asfloat(r2.xyxw)).xyw;
                o3.w = (asfloat(r1.wwww)).w;
                o5.w = (asfloat(r2.wwww)).w;
            }
            else {
                precise float4 fxo_shader_fxo_precise_13447 = mad(asfloat(r4.xyzx), float4(g_localFogForwardParams.x, g_localFogForwardParams.y, g_localFogForwardParams.z, g_localFogForwardParams.w).wwww, float4(g_localFogForwardParams.x, g_localFogForwardParams.y, g_localFogForwardParams.z, g_localFogForwardParams.w).xyzx);
                r3.xyz = asuint((fxo_shader_fxo_precise_13447)).xyz;
                precise float4 fxo_shader_fxo_precise_13799 = asfloat(r4.wwww) * float4(g_localFogForwardParams.x, g_localFogForwardParams.y, g_localFogForwardParams.z, g_localFogForwardParams.w).wwww;
                r3.w = asuint((fxo_shader_fxo_precise_13799)).w;
                o4.xyzw = (asuint(asfloat(r0.wwww)) != 0u ? asfloat(r3.xyzw) : asfloat(r4.xyzw)).xyzw;
                o0.xyw = (asfloat(r1.xyxw)).xyw;
                o3.w = (asfloat(r2.wwww)).w;
                o5.w = (asfloat(r1.wwww)).w;
            }
        }
    }
    o5.xyz = (asfloat(r0.xyzx)).xyz;
    o6.x = ((0.0f).xxxx).x;
    output.sv_position0 = o0.xyzw;
    output.texcoord0 = o1.xyzw;
    output.texcoord1 = o2.xyzw;
    output.texcoord2 = o3.xyzw;
    output.texcoord3 = o4.xyzw;
    output.texcoord4 = o5.xyzw;
    output.texcoord5 = o6.x;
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
    float4 v6 = 0;
    float4 o0 = 0;
    uint4 r0 = 0u;
    uint4 r1 = 0u;
    uint4 r2 = 0u;
    uint4 r3 = 0u;
    if (fxo_selection0 == true) {
        static const float4 fxo_icb_8[4] =
        {
            asfloat(uint4(1065353216u, 0u, 0u, 0u)),
            asfloat(uint4(0u, 3212836864u, 1065353216u, 0u)),
            asfloat(uint4(3212836864u, 0u, 0u, 0u)),
            asfloat(uint4(0u, 1065353216u, 3212836864u, 0u))
        };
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

    v0.xyzw = input.sv_position0;
    v1.xyzw = input.texcoord0;
    v2.xyzw = input.texcoord1;
    v3.xyzw = input.texcoord2;
    v4.xyzw = input.texcoord3;
    v5.xyzw = input.texcoord4;
    v6.x = input.texcoord5;

    precise float4 fxo_shader_fxo_precise_0 = v5.wwww + (-float4(softFactor, fadeMinDistance, fadeMaxDistance, 0.0f).yyyy);
    r0.x = asuint((fxo_shader_fxo_precise_0)).x;
    precise float4 fxo_shader_fxo_precise_153 = (-float4(softFactor, fadeMinDistance, fadeMaxDistance, 0.0f).yyyy) + float4(softFactor, fadeMinDistance, fadeMaxDistance, 0.0f).zzzz;
    r0.y = asuint((fxo_shader_fxo_precise_153)).y;
    precise float4 fxo_shader_fxo_precise_366 = saturate(asfloat(r0.xxxx) / asfloat(r0.yyyy));
    r0.x = asuint((fxo_shader_fxo_precise_366)).x;
    r0.y = asuint((max(float4(softFactor, fadeMinDistance, fadeMaxDistance, 0.0f).xxxx, (1e-04f).xxxx))).y;
    precise float4 fxo_shader_fxo_precise_597 = v0.xxxy * float4(g_screen.x, g_screen.y, g_screen.z, g_screen.w).zzzw;
    r0.zw = asuint((fxo_shader_fxo_precise_597)).zw;
    r1.xyzw = asuint((tex2Dlod(g_hierarchicalZMapSampler, float4(asfloat(r0.zwzz).xy, 0.0f, (0.0f).xxxx.x)).xyzw)).xyzw;
    precise float4 fxo_shader_fxo_precise_869 = mad(abs(asfloat(r1.xxxx)), float4(g_farNearPlane.x, g_farNearPlane.y, g_farNearPlane.z, g_farNearPlane.w).xxxx, (-v5.wwww));
    r1.x = asuint((fxo_shader_fxo_precise_869)).x;
    precise float4 fxo_shader_fxo_precise_1073 = float4(1.0f, 1.0f, 1.0f, 1.0f) / asfloat(r0.yyyy);
    r0.y = asuint((fxo_shader_fxo_precise_1073)).y;
    precise float4 fxo_shader_fxo_precise_1201 = saturate(asfloat(r0.yyyy) * asfloat(r1.xxxx));
    r0.y = asuint((fxo_shader_fxo_precise_1201)).y;
    r1.xyzw = asuint((phaseMap.Sample(SS_FILTER_AUTO_ADDRESS_AUTO_shared, v1.zwzz.xy).xyzw)).xyzw;
    precise float4 fxo_shader_fxo_precise_1428 = asfloat(r1.yyyy) + (-0.5f).xxxx;
    r1.x = asuint((fxo_shader_fxo_precise_1428)).x;
    precise float4 fxo_shader_fxo_precise_1540 = asfloat(r1.xxxx) + asfloat(r1.xxxx);
    r1.x = asuint((fxo_shader_fxo_precise_1540)).x;
    precise float4 fxo_shader_fxo_precise_1658 = mad(float4(g_time.x, g_time.y, g_time.z, g_time.w).xxxx, float4(distortionFrequency, 0.0f, 0.0f, 0.0f).xxxx, asfloat(r1.xxxx));
    r1.x = asuint((fxo_shader_fxo_precise_1658)).x;
    r1.y = asuint((floor(asfloat(r1.xxxx)))).y;
    precise float4 fxo_shader_fxo_precise_1915 = mad((-float4(distortionFrames.x, distortionFrames.y, distortionFrames.z, distortionFrames.w).xxyx), asfloat(r1.yyyy), v2.xxyx);
    r1.yz = asuint((fxo_shader_fxo_precise_1915)).yz;
    precise float4 fxo_shader_fxo_precise_2126 = asfloat(r1.yyzy) + float4(distortionFrames.x, distortionFrames.y, distortionFrames.z, distortionFrames.w).zzwz;
    r1.yz = asuint((fxo_shader_fxo_precise_2126)).yz;
    precise float4 fxo_shader_fxo_precise_2321 = asfloat(r1.xxxx) + float4(-0.5f, 0.5f, 0.0f, 0.0f);
    r2.xy = asuint((fxo_shader_fxo_precise_2321)).xy;
    r1.w = asuint((floor(asfloat(r2.xxxx)))).w;
    precise float4 fxo_shader_fxo_precise_2500 = mad((-float4(distortionFrames.x, distortionFrames.y, distortionFrames.z, distortionFrames.w).xxyx), asfloat(r1.wwww), v2.xxyx);
    r2.xz = asuint((fxo_shader_fxo_precise_2500)).xz;
    r3.xyzw = asuint((distortionMap.Sample(SS_FILTER_AUTO_ADDRESS_AUTO_shared, asfloat(r1.yzyy).xy).xyzw)).xyzw;
    precise float4 fxo_shader_fxo_precise_2824 = asfloat(r3.xxyx) + float4(0.0f, -0.5f, -0.5f, 0.0f);
    r1.yz = asuint((fxo_shader_fxo_precise_2824)).yz;
    precise float4 fxo_shader_fxo_precise_2958 = asfloat(r1.yyzy) + asfloat(r1.yyzy);
    r1.yz = asuint((fxo_shader_fxo_precise_2958)).yz;
    r3.xyzw = asuint((distortionMap.Sample(SS_FILTER_AUTO_ADDRESS_AUTO_shared, asfloat(r2.xzxx).xy).xyzw)).xyzw;
    precise float4 fxo_shader_fxo_precise_3191 = asfloat(r3.xxyx) + float4(-0.5f, 0.0f, -0.5f, 0.0f);
    r2.xz = asuint((fxo_shader_fxo_precise_3191)).xz;
    precise float4 fxo_shader_fxo_precise_3325 = asfloat(r2.xxzx) + asfloat(r2.xxzx);
    r2.xz = asuint((fxo_shader_fxo_precise_3325)).xz;
    r1.x = asuint((frac(asfloat(r1.xxxx)))).x;
    precise float4 fxo_shader_fxo_precise_3492 = asfloat(r1.xxxx) + (-0.5f).xxxx;
    r1.x = asuint((fxo_shader_fxo_precise_3492)).x;
    precise float4 fxo_shader_fxo_precise_3605 = mad((-abs(asfloat(r1.xxxx))), (2.0f).xxxx, (1.0f).xxxx);
    r1.x = asuint((fxo_shader_fxo_precise_3605)).x;
    r1.w = asuint((frac(asfloat(r2.yyyy)))).w;
    precise float4 fxo_shader_fxo_precise_3790 = asfloat(r1.wwww) + (-0.5f).xxxx;
    r1.w = asuint((fxo_shader_fxo_precise_3790)).w;
    precise float4 fxo_shader_fxo_precise_3903 = mad((-abs(asfloat(r1.wwww))), (2.0f).xxxx, (1.0f).xxxx);
    r1.w = asuint((fxo_shader_fxo_precise_3903)).w;
    precise float4 fxo_shader_fxo_precise_4041 = asfloat(r1.wwww) * asfloat(r2.xzxx);
    r2.xy = asuint((fxo_shader_fxo_precise_4041)).xy;
    precise float4 fxo_shader_fxo_precise_4161 = mad(asfloat(r1.yzyy), asfloat(r1.xxxx), asfloat(r2.xyxx));
    r1.xy = asuint((fxo_shader_fxo_precise_4161)).xy;
    precise float4 fxo_shader_fxo_precise_4303 = mad(asfloat(r1.xxxy), float4(distortion_UV_Speed_Amount.x, distortion_UV_Speed_Amount.y, distortion_UV_Speed_Amount.z, distortion_UV_Speed_Amount.w).zzzw, v1.xxxy);
    r1.zw = asuint((fxo_shader_fxo_precise_4303)).zw;
    r2.xyzw = asuint((diffuseMap.Sample(SS_FILTER_AUTO_ADDRESS_AUTO_shared, asfloat(r1.zwzz).xy).xyzw)).xyzw;
    if (fxo_selection0 == true) {
        precise float4 fxo_shader_fxo_precise_4661 = mad(asfloat(r1.xyxx), float4(opacity_UV_Distortion_Amount.x, opacity_UV_Distortion_Amount.y, opacity_UV_Distortion_Amount.z, opacity_UV_Distortion_Amount.w).xyxx, v2.zwzz);
        r1.xy = asuint((fxo_shader_fxo_precise_4661)).xy;
    }
    else {
        r2.xyz = asuint((log2(asfloat(r2.xyzx)))).xyz;
        precise float4 fxo_shader_fxo_precise_4712 = asfloat(r2.xyzx) * float4(g_gammaCorrection.x, g_gammaCorrection.y, g_gammaCorrection.z, g_gammaCorrection.w).xxxx;
        r2.xyz = asuint((fxo_shader_fxo_precise_4712)).xyz;
        r2.xyz = asuint((exp2(asfloat(r2.xyzx)))).xyz;
        precise float4 fxo_shader_fxo_precise_4964 = mad(asfloat(r1.xyxx), float4(opacity_UV_Distortion_Amount.x, opacity_UV_Distortion_Amount.y, opacity_UV_Distortion_Amount.z, opacity_UV_Distortion_Amount.w).xyxx, v2.zwzz);
        r1.xy = asuint((fxo_shader_fxo_precise_4964)).xy;
    }
    r1.xyzw = asuint((opacityMap.Sample(SS_FILTER_AUTO_ADDRESS_AUTO_shared, asfloat(r1.xyxx).xy).xyzw)).xyzw;
    if (fxo_selection0 == true) {
        precise float4 fxo_shader_fxo_precise_5027 = saturate(asfloat(r0.xxxx) + float4(alphaFadeAmountFresnel.x, alphaFadeAmountFresnel.y, alphaFadeAmountFresnel.z, alphaFadeAmountFresnel.w).xxxx);
        r0.x = asuint((fxo_shader_fxo_precise_5027)).x;
        precise float4 fxo_shader_fxo_precise_5254 = asfloat(r0.xxxx) * v3.wwww;
        r0.x = asuint((fxo_shader_fxo_precise_5254)).x;
        precise float4 fxo_shader_fxo_precise_5363 = asfloat(r0.yyyy) * asfloat(r0.xxxx);
        r0.x = asuint((fxo_shader_fxo_precise_5363)).x;
        precise float4 fxo_shader_fxo_precise_5481 = asfloat(r1.yyyy) * asfloat(r0.xxxx);
        r0.x = asuint((fxo_shader_fxo_precise_5481)).x;
    }
    else {
        precise float4 fxo_shader_fxo_precise_5330 = saturate(asfloat(r0.xxxx) + float4(alphaFadeAmountFresnel.x, alphaFadeAmountFresnel.y, alphaFadeAmountFresnel.z, alphaFadeAmountFresnel.w).xxxx);
        r0.x = asuint((fxo_shader_fxo_precise_5330)).x;
        precise float4 fxo_shader_fxo_precise_5557 = asfloat(r0.xxxx) * v3.wwww;
        r0.x = asuint((fxo_shader_fxo_precise_5557)).x;
        precise float4 fxo_shader_fxo_precise_5666 = asfloat(r0.yyyy) * asfloat(r0.xxxx);
        r0.x = asuint((fxo_shader_fxo_precise_5666)).x;
        precise float4 fxo_shader_fxo_precise_5784 = asfloat(r1.yyyy) * asfloat(r0.xxxx);
        r0.x = asuint((fxo_shader_fxo_precise_5784)).x;
    }
    r0.y = asuint((asfloat((asint(float4(asfloat((g_enableVisTunnel) ? 0xffffffffu : 0u), 0.0f, 0.0f, 0.0f).xxxx) != asint((0.0f).xxxx)) ? 0xffffffffu : 0u))).y;
    r1.x = asuint((asfloat((asint(float4(g_visTunnelObjectsParams.opacityPower, g_visTunnelObjectsParams.maxAspectRatio, g_visTunnelObjectsParams.minimumFade, asfloat(g_visTunnelObjectsParams.enabled)).wwww) != asint((0.0f).xxxx)) ? 0xffffffffu : 0u))).x;
    r0.y = (r0.yyyy & r1.xxxx).y;
    if (asuint((asfloat(r0.yyyy)).x) != 0u) {
        if (fxo_selection0 == true) {
            precise float4 fxo_shader_fxo_precise_6097 = v5.xyzx + (-float4(g_lodCameraPos.x, g_lodCameraPos.y, g_lodCameraPos.z, g_lodCameraPos.w).xyzx);
            r1.xyz = asuint((fxo_shader_fxo_precise_6097)).xyz;
        }
        else {
            precise float4 fxo_shader_fxo_precise_6400 = v5.xyzx + (-float4(g_lodCameraPos.x, g_lodCameraPos.y, g_lodCameraPos.z, g_lodCameraPos.w).xyzx);
            r1.xyz = asuint((fxo_shader_fxo_precise_6400)).xyz;
        }
        r0.y = asuint((dot(asfloat(r1.xyzx).xyz, asfloat(r1.xyzx).xyz).xxxx)).y;
        r0.y = asuint((sqrt(asfloat(r0.yyyy)))).y;
        if (fxo_selection0 == true) {
            precise float4 fxo_shader_fxo_precise_6420 = asfloat(r0.yyyy) * float4(g_lodCameraPos.x, g_lodCameraPos.y, g_lodCameraPos.z, g_lodCameraPos.w).wwww;
            r0.y = asuint((fxo_shader_fxo_precise_6420)).y;
            precise float4 fxo_shader_fxo_precise_6613 = saturate(asfloat(r0.yyyy) / float4(g_visTunnelObjectsParams.workingDistance, g_visTunnelObjectsParams.screenSpaceFactor, g_visTunnelObjectsParams.nearConeRadius, g_visTunnelObjectsParams.farConeRadius).xxxx);
            r0.y = asuint((fxo_shader_fxo_precise_6613)).y;
            precise float4 fxo_shader_fxo_precise_6911 = float4(g_screen.x, g_screen.y, g_screen.z, g_screen.w).wwww * float4(g_screen.x, g_screen.y, g_screen.z, g_screen.w).xxxx;
            r1.x = asuint((fxo_shader_fxo_precise_6911)).x;
            precise float4 fxo_shader_fxo_precise_7123 = asfloat(r0.zzzw) / float4(g_DRRParams.x, g_DRRParams.y, g_DRRParams.z, g_DRRParams.w).xxxy;
            r0.zw = asuint((fxo_shader_fxo_precise_7123)).zw;
            precise float4 fxo_shader_fxo_precise_7306 = asfloat(r0.zzzw) + float4(0.0f, 0.0f, -0.5f, -0.5f);
            r0.zw = asuint((fxo_shader_fxo_precise_7306)).zw;
            precise float4 fxo_shader_fxo_precise_7448 = (-asfloat(r0.yyyy)) + (1.0f).xxxx;
            r1.y = asuint((fxo_shader_fxo_precise_7448)).y;
        }
        else {
            precise float4 fxo_shader_fxo_precise_6723 = asfloat(r0.yyyy) * float4(g_lodCameraPos.x, g_lodCameraPos.y, g_lodCameraPos.z, g_lodCameraPos.w).wwww;
            r0.y = asuint((fxo_shader_fxo_precise_6723)).y;
            precise float4 fxo_shader_fxo_precise_6916 = saturate(asfloat(r0.yyyy) / float4(g_visTunnelObjectsParams.workingDistance, g_visTunnelObjectsParams.screenSpaceFactor, g_visTunnelObjectsParams.nearConeRadius, g_visTunnelObjectsParams.farConeRadius).xxxx);
            r0.y = asuint((fxo_shader_fxo_precise_6916)).y;
            precise float4 fxo_shader_fxo_precise_7214 = float4(g_screen.x, g_screen.y, g_screen.z, g_screen.w).wwww * float4(g_screen.x, g_screen.y, g_screen.z, g_screen.w).xxxx;
            r1.x = asuint((fxo_shader_fxo_precise_7214)).x;
            precise float4 fxo_shader_fxo_precise_7426 = asfloat(r0.zzzw) / float4(g_DRRParams.x, g_DRRParams.y, g_DRRParams.z, g_DRRParams.w).xxxy;
            r0.zw = asuint((fxo_shader_fxo_precise_7426)).zw;
            precise float4 fxo_shader_fxo_precise_7609 = asfloat(r0.zzzw) + float4(0.0f, 0.0f, -0.5f, -0.5f);
            r0.zw = asuint((fxo_shader_fxo_precise_7609)).zw;
            precise float4 fxo_shader_fxo_precise_7751 = (-asfloat(r0.yyyy)) + (1.0f).xxxx;
            r1.y = asuint((fxo_shader_fxo_precise_7751)).y;
        }
        r1.y = asuint((log2(asfloat(r1.yyyy)))).y;
        if (fxo_selection0 == true) {
            precise float4 fxo_shader_fxo_precise_7623 = asfloat(r1.yyyy) * float4(g_visTunnelObjectsParams.opacityPower, g_visTunnelObjectsParams.maxAspectRatio, g_visTunnelObjectsParams.minimumFade, asfloat(g_visTunnelObjectsParams.enabled)).xxxx;
            r1.y = asuint((fxo_shader_fxo_precise_7623)).y;
        }
        else {
            precise float4 fxo_shader_fxo_precise_7926 = asfloat(r1.yyyy) * float4(g_visTunnelObjectsParams.opacityPower, g_visTunnelObjectsParams.maxAspectRatio, g_visTunnelObjectsParams.minimumFade, asfloat(g_visTunnelObjectsParams.enabled)).xxxx;
            r1.y = asuint((fxo_shader_fxo_precise_7926)).y;
        }
        r1.y = asuint((exp2(asfloat(r1.yyyy)))).y;
        if (fxo_selection0 == true) {
            precise float4 fxo_shader_fxo_precise_7956 = mad(asfloat(r1.yyyy), float4(g_visTunnelObjectsParams.workingDistance, g_visTunnelObjectsParams.screenSpaceFactor, g_visTunnelObjectsParams.nearConeRadius, g_visTunnelObjectsParams.farConeRadius).zzzz, float4(g_visTunnelObjectsParams.workingDistance, g_visTunnelObjectsParams.screenSpaceFactor, g_visTunnelObjectsParams.nearConeRadius, g_visTunnelObjectsParams.farConeRadius).wwww);
            r1.y = asuint((fxo_shader_fxo_precise_7956)).y;
            precise float4 fxo_shader_fxo_precise_8428 = asfloat(r0.zzwz) / asfloat(r1.yyyy);
            r2.yz = asuint((fxo_shader_fxo_precise_8428)).yz;
        }
        else {
            precise float4 fxo_shader_fxo_precise_8259 = mad(asfloat(r1.yyyy), float4(g_visTunnelObjectsParams.workingDistance, g_visTunnelObjectsParams.screenSpaceFactor, g_visTunnelObjectsParams.nearConeRadius, g_visTunnelObjectsParams.farConeRadius).zzzz, float4(g_visTunnelObjectsParams.workingDistance, g_visTunnelObjectsParams.screenSpaceFactor, g_visTunnelObjectsParams.nearConeRadius, g_visTunnelObjectsParams.farConeRadius).wwww);
            r1.y = asuint((fxo_shader_fxo_precise_8259)).y;
            precise float4 fxo_shader_fxo_precise_8731 = asfloat(r0.zzwz) / asfloat(r1.yyyy);
            r3.yz = asuint((fxo_shader_fxo_precise_8731)).yz;
        }
        r0.z = asuint((min(asfloat(r1.xxxx), float4(g_visTunnelObjectsParams.opacityPower, g_visTunnelObjectsParams.maxAspectRatio, g_visTunnelObjectsParams.minimumFade, asfloat(g_visTunnelObjectsParams.enabled)).yyyy))).z;
        if (fxo_selection0 == true) {
            precise float4 fxo_shader_fxo_precise_8780 = asfloat(r0.zzzz) * asfloat(r2.yyyy);
            r2.x = asuint((fxo_shader_fxo_precise_8780)).x;
            precise float4 fxo_shader_fxo_precise_8906 = asfloat(r2.xxxz) + float4(0.0f, 0.0f, 0.5f, 0.5f);
            r0.zw = asuint((fxo_shader_fxo_precise_8906)).zw;
        }
        else {
            precise float4 fxo_shader_fxo_precise_9083 = asfloat(r0.zzzz) * asfloat(r3.yyyy);
            r3.x = asuint((fxo_shader_fxo_precise_9083)).x;
            precise float4 fxo_shader_fxo_precise_9209 = asfloat(r3.xxxz) + float4(0.0f, 0.0f, 0.5f, 0.5f);
            r0.zw = asuint((fxo_shader_fxo_precise_9209)).zw;
        }
        r1.xyzw = asuint((tex2D(g_visTunnelObjectsSampler, asfloat(r0.zwzz).xy).xyzw)).xyzw;
        r0.z = asuint((log2(asfloat(r1.wwww)))).z;
        if (fxo_selection0 == true) {
            precise float4 fxo_shader_fxo_precise_9192 = asfloat(r0.zzzz) * float4(g_visTunnelObjectsParams.workingDistance, g_visTunnelObjectsParams.screenSpaceFactor, g_visTunnelObjectsParams.nearConeRadius, g_visTunnelObjectsParams.farConeRadius).yyyy;
            r0.z = asuint((fxo_shader_fxo_precise_9192)).z;
        }
        else {
            precise float4 fxo_shader_fxo_precise_9495 = asfloat(r0.zzzz) * float4(g_visTunnelObjectsParams.workingDistance, g_visTunnelObjectsParams.screenSpaceFactor, g_visTunnelObjectsParams.nearConeRadius, g_visTunnelObjectsParams.farConeRadius).yyyy;
            r0.z = asuint((fxo_shader_fxo_precise_9495)).z;
        }
        r0.z = asuint((exp2(asfloat(r0.zzzz)))).z;
        r0.z = asuint((min(asfloat(r0.zzzz), (1.0f).xxxx))).z;
        r0.w = asuint((max(float4(g_visTunnelObjectsParams.opacityPower, g_visTunnelObjectsParams.maxAspectRatio, g_visTunnelObjectsParams.minimumFade, asfloat(g_visTunnelObjectsParams.enabled)).zzzz, (0.1f).xxxx))).w;
        r0.z = asuint((max(asfloat(r0.wwww), asfloat(r0.zzzz)))).z;
        r0.y = asuint((max(asfloat(r0.yyyy), asfloat(r0.zzzz)))).y;
        if (fxo_selection0 == true) {
            precise float4 fxo_shader_fxo_precise_9949 = float4(g_time.x, g_time.y, g_time.z, g_time.w).zzzz * float4(g_TAAParams2.x, g_TAAParams2.y, g_TAAParams2.z, g_TAAParams2.w).yyyy;
            r0.z = asuint((fxo_shader_fxo_precise_9949)).z;
        }
        else {
            precise float4 fxo_shader_fxo_precise_10252 = float4(g_time.x, g_time.y, g_time.z, g_time.w).zzzz * float4(g_TAAParams2.x, g_TAAParams2.y, g_TAAParams2.z, g_TAAParams2.w).yyyy;
            r0.z = asuint((fxo_shader_fxo_precise_10252)).z;
        }
        r0.w = asuint((asfloat(uint4(asfloat(r0.zzzz))))).w;
        r0.w = (r0.wwww & (3u).xxxx).w;
        if (fxo_selection0 == true) {
            r1.x = asuint((dot(fxo_icb_8[asuint((asfloat(r0.wwww)).x)].xyxx.xy, v0.xyxx.xy).xxxx)).x;
            r0.w = asuint((dot(fxo_icb_8[asuint((asfloat(r0.wwww)).x)].zxzz.xy, v0.xyxx.xy).xxxx)).w;
            precise float4 fxo_shader_fxo_precise_10466 = asfloat(r0.wwww) * (0.5698403f).xxxx;
            r0.w = asuint((fxo_shader_fxo_precise_10466)).w;
            precise float4 fxo_shader_fxo_precise_10589 = mad(asfloat(r1.xxxx), (0.7548777f).xxxx, asfloat(r0.wwww));
            r0.w = asuint((fxo_shader_fxo_precise_10589)).w;
            precise float4 fxo_shader_fxo_precise_10734 = mad(asfloat(r0.zzzz), (0.41421357f).xxxx, asfloat(r0.wwww));
            r0.z = asuint((fxo_shader_fxo_precise_10734)).z;
        }
        else {
            r1.x = asuint((dot(fxo_icb_9[asuint((asfloat(r0.wwww)).x)].xyxx.xy, v0.xyxx.xy).xxxx)).x;
            r0.w = asuint((dot(fxo_icb_9[asuint((asfloat(r0.wwww)).x)].zxzz.xy, v0.xyxx.xy).xxxx)).w;
            precise float4 fxo_shader_fxo_precise_10771 = asfloat(r0.wwww) * (0.5698403f).xxxx;
            r0.w = asuint((fxo_shader_fxo_precise_10771)).w;
            precise float4 fxo_shader_fxo_precise_10894 = mad(asfloat(r1.xxxx), (0.7548777f).xxxx, asfloat(r0.wwww));
            r0.w = asuint((fxo_shader_fxo_precise_10894)).w;
            precise float4 fxo_shader_fxo_precise_11039 = mad(asfloat(r0.zzzz), (0.41421357f).xxxx, asfloat(r0.wwww));
            r0.z = asuint((fxo_shader_fxo_precise_11039)).z;
        }
        r0.z = asuint((frac(asfloat(r0.zzzz)))).z;
        if (fxo_selection0 == true) {
            precise float4 fxo_shader_fxo_precise_10930 = (-asfloat(r0.zzzz)) + asfloat(r0.yyyy);
            r0.y = asuint((fxo_shader_fxo_precise_10930)).y;
        }
        else {
            precise float4 fxo_shader_fxo_precise_11235 = (-asfloat(r0.zzzz)) + asfloat(r0.yyyy);
            r0.y = asuint((fxo_shader_fxo_precise_11235)).y;
        }
        r0.y = asuint((log2(asfloat(r0.yyyy)))).y;
        if (fxo_selection0 == true) {
            precise float4 fxo_shader_fxo_precise_11112 = asfloat(r0.yyyy) * float4(g_visibilityTunnelCompensation, selfIllumLight.x, selfIllumLight.y, selfIllumLight.z).xxxx;
            r0.y = asuint((fxo_shader_fxo_precise_11112)).y;
        }
        else {
            precise float4 fxo_shader_fxo_precise_11417 = asfloat(r0.yyyy) * float4(g_visibilityTunnelCompensation, selfIllumLight.x, selfIllumLight.y, selfIllumLight.z).xxxx;
            r0.y = asuint((fxo_shader_fxo_precise_11417)).y;
        }
        r0.y = asuint((exp2(asfloat(r0.yyyy)))).y;
        r0.y = asuint((asfloat((asfloat(r0.yyyy) >= (1e-04f).xxxx) ? 0xffffffffu : 0u))).y;
        r0.y = (r0.yyyy & (1065353216u).xxxx).y;
        if (fxo_selection0 == true) {
            precise float4 fxo_shader_fxo_precise_11511 = asfloat(r0.yyyy) * asfloat(r0.xxxx);
            r0.x = asuint((fxo_shader_fxo_precise_11511)).x;
        }
        else {
            precise float4 fxo_shader_fxo_precise_11816 = asfloat(r0.yyyy) * asfloat(r0.xxxx);
            r0.x = asuint((fxo_shader_fxo_precise_11816)).x;
        }
    }
    if (fxo_selection0 == true) {
        precise float4 fxo_shader_fxo_precise_11645 = saturate(asfloat(r2.wwww) * asfloat(r0.xxxx));
        r0.x = asuint((fxo_shader_fxo_precise_11645)).x;
        r0.y = asuint(((0.5f).xxxx)).y;
        r0.xyzw = asuint((tex2D(gradientMapSampler, asfloat(r0.xyxx).xy).xyzw)).xyzw;
        precise float4 fxo_shader_fxo_precise_11893 = asfloat(r0.xyzx) * v3.xyzx;
        r0.xyz = asuint((fxo_shader_fxo_precise_11893)).xyz;
        r1.x = asuint((asuint(float4(asfloat((g_enableEnvMultiplier) ? 0xffffffffu : 0u), 0.0f, 0.0f, 0.0f).xxxx) != 0u ? float4(g_envLumMultipliers.x, g_envLumMultipliers.y, g_envLumMultipliers.z, g_envLumMultipliers.w).xxxx : (1.0f).xxxx)).x;
        precise float4 fxo_shader_fxo_precise_12249 = asfloat(r0.xyzx) * asfloat(r1.xxxx);
        r0.xyz = asuint((fxo_shader_fxo_precise_12249)).xyz;
        precise float4 fxo_shader_fxo_precise_12373 = mad(asfloat(r0.xyzx), v4.wwww, v4.xyzx);
        o0.xyz = (fxo_shader_fxo_precise_12373).xyz;
        o0.w = (asfloat(r0.wwww)).w;
    }
    else {
        precise float4 fxo_shader_fxo_precise_11950 = saturate(asfloat(r2.wwww) * asfloat(r0.xxxx));
        o0.w = (fxo_shader_fxo_precise_11950).w;
        precise float4 fxo_shader_fxo_precise_12072 = asfloat(r2.xyzx) * v3.xyzx;
        r0.xyz = asuint((fxo_shader_fxo_precise_12072)).xyz;
        r0.w = asuint((asuint(float4(asfloat((g_enableEnvMultiplier) ? 0xffffffffu : 0u), 0.0f, 0.0f, 0.0f).xxxx) != 0u ? float4(g_envLumMultipliers.x, g_envLumMultipliers.y, g_envLumMultipliers.z, g_envLumMultipliers.w).xxxx : (1.0f).xxxx)).w;
        precise float4 fxo_shader_fxo_precise_12428 = asfloat(r0.wwww) * asfloat(r0.xyzx);
        r0.xyz = asuint((fxo_shader_fxo_precise_12428)).xyz;
        precise float4 fxo_shader_fxo_precise_12552 = mad(asfloat(r0.xyzx), v4.wwww, v4.xyzx);
        o0.xyz = (fxo_shader_fxo_precise_12552).xyz;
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
        VertexShader = compile vs_4_0 fxo_entry0(alphaFreshnelEnable, enableLighting, g_useTime);
        PixelShader = compile ps_4_0 fxo_entry1(gradientMapEnable);
    }
}

