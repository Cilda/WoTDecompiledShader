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
    if (fxo_selection2 == true) {
        if (fxo_selection1 == true) {
            if (fxo_selection0 == true) {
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
                precise float4 fxo_shader_fxo_precise_1565 = asfloat(r1.zzzz) + (-float4(diffuseUVSpeedAlphaOffset.x, diffuseUVSpeedAlphaOffset.y, diffuseUVSpeedAlphaOffset.z, diffuseUVSpeedAlphaOffset.w).wwww);
                o0.z = (fxo_shader_fxo_precise_1565).z;
                o0.xyw = (asfloat(r1.xyxw)).xyw;
                o5.w = (asfloat(r1.wwww)).w;
                precise float4 fxo_shader_fxo_precise_1859 = float4(phase_UV_Speed_Scale.x, phase_UV_Speed_Scale.y, phase_UV_Speed_Scale.z, phase_UV_Speed_Scale.w).xyxx * float4(g_time.x, g_time.y, g_time.z, g_time.w).xxxx;
                r1.xy = asuint((fxo_shader_fxo_precise_1859)).xy;
                precise float4 fxo_shader_fxo_precise_2105 = mad(v3.xxxy, float4(phase_UV_Speed_Scale.x, phase_UV_Speed_Scale.y, phase_UV_Speed_Scale.z, phase_UV_Speed_Scale.w).zzzw, asfloat(r1.xxxy));
                o1.zw = (fxo_shader_fxo_precise_2105).zw;
                precise float4 fxo_shader_fxo_precise_2321 = mad(float4(g_time.x, g_time.y, g_time.z, g_time.w).xxxx, float4(diffuseUVSpeedAlphaOffset.x, diffuseUVSpeedAlphaOffset.y, diffuseUVSpeedAlphaOffset.z, diffuseUVSpeedAlphaOffset.w).xyxx, v3.xyxx);
                o1.xy = (fxo_shader_fxo_precise_2321).xy;
                precise float4 fxo_shader_fxo_precise_2592 = float4(opacity_UV_Speed_Scale.x, opacity_UV_Speed_Scale.y, opacity_UV_Speed_Scale.z, opacity_UV_Speed_Scale.w).xyxx * float4(g_time.x, g_time.y, g_time.z, g_time.w).xxxx;
                r1.xy = asuint((fxo_shader_fxo_precise_2592)).xy;
                precise float4 fxo_shader_fxo_precise_2846 = mad(v3.xxxy, float4(opacity_UV_Speed_Scale.x, opacity_UV_Speed_Scale.y, opacity_UV_Speed_Scale.z, opacity_UV_Speed_Scale.w).zzzw, asfloat(r1.xxxy));
                o2.zw = (fxo_shader_fxo_precise_2846).zw;
                precise float4 fxo_shader_fxo_precise_3070 = mad(float4(g_time.x, g_time.y, g_time.z, g_time.w).xxxx, float4(distortion_UV_Speed_Amount.x, distortion_UV_Speed_Amount.y, distortion_UV_Speed_Amount.z, distortion_UV_Speed_Amount.w).xyxx, v3.xyxx);
                o2.xy = (fxo_shader_fxo_precise_3070).xy;
                r1.y = (asuint(v1.xxxx) >> ((8u).xxxx & 31u)).y;
                r1.z = (asuint(v1.xxxx) >> ((16u).xxxx & 31u)).z;
                r1.xy = (r1.yzyy & uint4(255u, 255u, 0u, 0u)).xy;
                r1.yz = asuint((float4(r1.xxyx))).yz;
                r0.w = (asuint(v1.xxxx) & (255u).xxxx).w;
                r1.x = asuint((float4(r0.wwww))).x;
                precise float4 fxo_shader_fxo_precise_3634 = mad(asfloat(r1.xyzx), float4(0.007874016f, 0.007874016f, 0.007874016f, 0.0f), float4(-1.0f, -1.0f, -1.0f, 0.0f));
                r1.xyz = asuint((fxo_shader_fxo_precise_3634)).xyz;
                precise float4 fxo_shader_fxo_precise_3798 = asfloat(r1.yyyy) * float4(g_world[1][0], g_world[1][1], g_world[1][2], g_world[1][3]).yzxy;
                r2.xyz = asuint((fxo_shader_fxo_precise_3798)).xyz;
                precise float4 fxo_shader_fxo_precise_3975 = mad(asfloat(r1.xxxx), float4(g_world[0][0], g_world[0][1], g_world[0][2], g_world[0][3]).yzyx, asfloat(r2.xyxz));
                r1.xyw = asuint((fxo_shader_fxo_precise_3975)).xyw;
                precise float4 fxo_shader_fxo_precise_4174 = mad(asfloat(r1.zzzz), float4(g_world[2][0], g_world[2][1], g_world[2][2], g_world[2][3]).yzxy, asfloat(r1.xywx));
                r1.xyz = asuint((fxo_shader_fxo_precise_4174)).xyz;
                r0.w = asuint((dot(asfloat(r1.xyzx).xyz, asfloat(r1.xyzx).xyz).xxxx)).w;
                r0.w = asuint((rsqrt(asfloat(r0.wwww)))).w;
                precise float4 fxo_shader_fxo_precise_4498 = asfloat(r0.wwww) * asfloat(r1.xxyz);
                r1.yzw = asuint((fxo_shader_fxo_precise_4498)).yzw;
                r1.x = asuint(((1.0f).xxxx)).x;
                r2.x = asuint((dot(float4(g_sh9[0].x, g_sh9[0].y, g_sh9[0].z, g_sh9[0].w).xyzw.xyzw, asfloat(r1.xyzw).xyzw).xxxx)).x;
                r2.y = asuint((dot(float4(g_sh9[1].x, g_sh9[1].y, g_sh9[1].z, g_sh9[1].w).xyzw.xyzw, asfloat(r1.xyzw).xyzw).xxxx)).y;
                r2.z = asuint((dot(float4(g_sh9[2].x, g_sh9[2].y, g_sh9[2].z, g_sh9[2].w).xyzw.xyzw, asfloat(r1.xyzw).xyzw).xxxx)).z;
                r2.xyz = asuint((max(asfloat(r2.xyzx), float4(1e-04f, 1e-04f, 1e-04f, 0.0f)))).xyz;
                precise float4 fxo_shader_fxo_precise_5102 = asfloat(r2.xyzx) * float4(lightMultipliers.x, lightMultipliers.y, lightMultipliers.z, lightMultipliers.w).zzzz;
                r2.xyz = asuint((fxo_shader_fxo_precise_5102)).xyz;
                precise float4 fxo_shader_fxo_precise_5299 = mad(float4(lightMultipliers.x, lightMultipliers.y, lightMultipliers.z, lightMultipliers.w).yyyy, float4(g_sunLight.m_color.x, g_sunLight.m_color.y, g_sunLight.m_color.z, g_sunLight.m_color.w).xyzx, asfloat(r2.xyzx));
                r2.xyz = asuint((fxo_shader_fxo_precise_5299)).xyz;
                precise float4 fxo_shader_fxo_precise_5601 = asfloat(r2.xyzx) + float4(g_visibilityTunnelCompensation, selfIllumLight.x, selfIllumLight.y, selfIllumLight.z).yzwy;
                r2.xyz = asuint((fxo_shader_fxo_precise_5601)).xyz;
                precise float4 fxo_shader_fxo_precise_5804 = (-asfloat(r0.xyzx)) + float4(g_cameraPos.x, g_cameraPos.y, g_cameraPos.z, g_cameraPos.w).xyzx;
                r3.xyz = asuint((fxo_shader_fxo_precise_5804)).xyz;
                r0.w = asuint((dot(asfloat(r3.xyzx).xyz, asfloat(r3.xyzx).xyz).xxxx)).w;
                r0.w = asuint((rsqrt(asfloat(r0.wwww)))).w;
                precise float4 fxo_shader_fxo_precise_6109 = asfloat(r0.wwww) * asfloat(r3.xyzx);
                r3.xyz = asuint((fxo_shader_fxo_precise_6109)).xyz;
                r0.w = asuint((dot(asfloat(r3.yzxy).xyz, asfloat(r1.yzwy).xyz).xxxx)).w;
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
                o0.xyw = (asfloat(r1.xyxw)).xyw;
                o5.w = (asfloat(r1.wwww)).w;
                precise float4 fxo_shader_fxo_precise_1859 = mad(v3.xxxy, float4(phase_UV_Speed_Scale.x, phase_UV_Speed_Scale.y, phase_UV_Speed_Scale.z, phase_UV_Speed_Scale.w).zzzw, float4(phase_UV_Speed_Scale.x, phase_UV_Speed_Scale.y, phase_UV_Speed_Scale.z, phase_UV_Speed_Scale.w).xxxy);
                o1.zw = (fxo_shader_fxo_precise_1859).zw;
                precise float4 fxo_shader_fxo_precise_2166 = v3.xyxx + float4(diffuseUVSpeedAlphaOffset.x, diffuseUVSpeedAlphaOffset.y, diffuseUVSpeedAlphaOffset.z, diffuseUVSpeedAlphaOffset.w).xyxx;
                o1.xy = (fxo_shader_fxo_precise_2166).xy;
                precise float4 fxo_shader_fxo_precise_2380 = v3.xyxx + float4(distortion_UV_Speed_Amount.x, distortion_UV_Speed_Amount.y, distortion_UV_Speed_Amount.z, distortion_UV_Speed_Amount.w).xyxx;
                o2.xy = (fxo_shader_fxo_precise_2380).xy;
                precise float4 fxo_shader_fxo_precise_2598 = mad(v3.xxxy, float4(opacity_UV_Speed_Scale.x, opacity_UV_Speed_Scale.y, opacity_UV_Speed_Scale.z, opacity_UV_Speed_Scale.w).zzzw, float4(opacity_UV_Speed_Scale.x, opacity_UV_Speed_Scale.y, opacity_UV_Speed_Scale.z, opacity_UV_Speed_Scale.w).xxxy);
                o2.zw = (fxo_shader_fxo_precise_2598).zw;
                r1.y = (asuint(v1.xxxx) >> ((8u).xxxx & 31u)).y;
                r1.z = (asuint(v1.xxxx) >> ((16u).xxxx & 31u)).z;
                r1.xy = (r1.yzyy & uint4(255u, 255u, 0u, 0u)).xy;
                r1.yz = asuint((float4(r1.xxyx))).yz;
                r0.w = (asuint(v1.xxxx) & (255u).xxxx).w;
                r1.x = asuint((float4(r0.wwww))).x;
                precise float4 fxo_shader_fxo_precise_3210 = mad(asfloat(r1.xyzx), float4(0.007874016f, 0.007874016f, 0.007874016f, 0.0f), float4(-1.0f, -1.0f, -1.0f, 0.0f));
                r1.xyz = asuint((fxo_shader_fxo_precise_3210)).xyz;
                precise float4 fxo_shader_fxo_precise_3374 = asfloat(r1.yyyy) * float4(g_world[1][0], g_world[1][1], g_world[1][2], g_world[1][3]).yzxy;
                r2.xyz = asuint((fxo_shader_fxo_precise_3374)).xyz;
                precise float4 fxo_shader_fxo_precise_3551 = mad(asfloat(r1.xxxx), float4(g_world[0][0], g_world[0][1], g_world[0][2], g_world[0][3]).yzyx, asfloat(r2.xyxz));
                r1.xyw = asuint((fxo_shader_fxo_precise_3551)).xyw;
                precise float4 fxo_shader_fxo_precise_3750 = mad(asfloat(r1.zzzz), float4(g_world[2][0], g_world[2][1], g_world[2][2], g_world[2][3]).yzxy, asfloat(r1.xywx));
                r1.xyz = asuint((fxo_shader_fxo_precise_3750)).xyz;
                r0.w = asuint((dot(asfloat(r1.xyzx).xyz, asfloat(r1.xyzx).xyz).xxxx)).w;
                r0.w = asuint((rsqrt(asfloat(r0.wwww)))).w;
                precise float4 fxo_shader_fxo_precise_4074 = asfloat(r0.wwww) * asfloat(r1.xxyz);
                r1.yzw = asuint((fxo_shader_fxo_precise_4074)).yzw;
                r1.x = asuint(((1.0f).xxxx)).x;
                r2.x = asuint((dot(float4(g_sh9[0].x, g_sh9[0].y, g_sh9[0].z, g_sh9[0].w).xyzw.xyzw, asfloat(r1.xyzw).xyzw).xxxx)).x;
                r2.y = asuint((dot(float4(g_sh9[1].x, g_sh9[1].y, g_sh9[1].z, g_sh9[1].w).xyzw.xyzw, asfloat(r1.xyzw).xyzw).xxxx)).y;
                r2.z = asuint((dot(float4(g_sh9[2].x, g_sh9[2].y, g_sh9[2].z, g_sh9[2].w).xyzw.xyzw, asfloat(r1.xyzw).xyzw).xxxx)).z;
                r2.xyz = asuint((max(asfloat(r2.xyzx), float4(1e-04f, 1e-04f, 1e-04f, 0.0f)))).xyz;
                precise float4 fxo_shader_fxo_precise_4678 = asfloat(r2.xyzx) * float4(lightMultipliers.x, lightMultipliers.y, lightMultipliers.z, lightMultipliers.w).zzzz;
                r2.xyz = asuint((fxo_shader_fxo_precise_4678)).xyz;
                precise float4 fxo_shader_fxo_precise_4875 = mad(float4(lightMultipliers.x, lightMultipliers.y, lightMultipliers.z, lightMultipliers.w).yyyy, float4(g_sunLight.m_color.x, g_sunLight.m_color.y, g_sunLight.m_color.z, g_sunLight.m_color.w).xyzx, asfloat(r2.xyzx));
                r2.xyz = asuint((fxo_shader_fxo_precise_4875)).xyz;
                precise float4 fxo_shader_fxo_precise_5177 = asfloat(r2.xyzx) + float4(g_visibilityTunnelCompensation, selfIllumLight.x, selfIllumLight.y, selfIllumLight.z).yzwy;
                r2.xyz = asuint((fxo_shader_fxo_precise_5177)).xyz;
                precise float4 fxo_shader_fxo_precise_5380 = (-asfloat(r0.xyzx)) + float4(g_cameraPos.x, g_cameraPos.y, g_cameraPos.z, g_cameraPos.w).xyzx;
                r3.xyz = asuint((fxo_shader_fxo_precise_5380)).xyz;
                r0.w = asuint((dot(asfloat(r3.xyzx).xyz, asfloat(r3.xyzx).xyz).xxxx)).w;
                r0.w = asuint((rsqrt(asfloat(r0.wwww)))).w;
                precise float4 fxo_shader_fxo_precise_5685 = asfloat(r0.wwww) * asfloat(r3.xyzx);
                r3.xyz = asuint((fxo_shader_fxo_precise_5685)).xyz;
                r0.w = asuint((dot(asfloat(r3.yzxy).xyz, asfloat(r1.yzwy).xyz).xxxx)).w;
            }
        }
    }
    if (fxo_selection2 == true) {
        if (fxo_selection1 == true) {
            if (fxo_selection0 == true) {
                precise float4 fxo_shader_fxo_precise_6308 = (-abs(asfloat(r0.wwww))) + (1.0f).xxxx;
                r0.w = asuint((fxo_shader_fxo_precise_6308)).w;
                r0.w = asuint((log2(asfloat(r0.wwww)))).w;
                precise float4 fxo_shader_fxo_precise_6476 = asfloat(r0.wwww) * float4(alphaFadeAmountFresnel.x, alphaFadeAmountFresnel.y, alphaFadeAmountFresnel.z, alphaFadeAmountFresnel.w).zzzz;
                r0.w = asuint((fxo_shader_fxo_precise_6476)).w;
                r0.w = asuint((exp2(asfloat(r0.wwww)))).w;
                precise float4 fxo_shader_fxo_precise_6740 = (-v2.xyzx) + float4(FreshnelColor.x, FreshnelColor.y, FreshnelColor.z, FreshnelColor.w).xyzx;
                r1.xyz = asuint((fxo_shader_fxo_precise_6740)).xyz;
                precise float4 fxo_shader_fxo_precise_6919 = mad((-v2.wwww), float4(alphaFadeAmountFresnel.x, alphaFadeAmountFresnel.y, alphaFadeAmountFresnel.z, alphaFadeAmountFresnel.w).wwww, (-v2.wwww));
                r1.w = asuint((fxo_shader_fxo_precise_6919)).w;
                precise float4 fxo_shader_fxo_precise_7146 = mad(asfloat(r0.wwww), asfloat(r1.xyzw), v2.xyzw);
                r1.xyzw = asuint((fxo_shader_fxo_precise_7146)).xyzw;
                precise float4 fxo_shader_fxo_precise_7283 = asfloat(r2.xyzx) * asfloat(r1.xyzx);
                r1.xyz = asuint((fxo_shader_fxo_precise_7283)).xyz;
                precise float4 fxo_shader_fxo_precise_7405 = asfloat(r1.xyzw) * float4(TintlColor.x, TintlColor.y, TintlColor.z, TintlColor.w).xyzw;
                r1.xyzw = asuint((fxo_shader_fxo_precise_7405)).xyzw;
                precise float4 fxo_shader_fxo_precise_7580 = asfloat(r1.xyzw) * float4(diffuseUVSpeedAlphaOffset.x, diffuseUVSpeedAlphaOffset.y, diffuseUVSpeedAlphaOffset.z, diffuseUVSpeedAlphaOffset.w).zzzz;
                o3.xyzw = (fxo_shader_fxo_precise_7580).xyzw;
                precise float4 fxo_shader_fxo_precise_7807 = asfloat(r0.xzxz) + (-float4(g_fogParams.m_innerBB.x, g_fogParams.m_innerBB.y, g_fogParams.m_innerBB.z, g_fogParams.m_innerBB.w).xyzw);
                r1.xyzw = asuint((fxo_shader_fxo_precise_7807)).xyzw;
                precise float4 fxo_shader_fxo_precise_8029 = saturate(asfloat(r1.xyzw) * float4(g_fogParams.m_outerBB.x, g_fogParams.m_outerBB.y, g_fogParams.m_outerBB.z, g_fogParams.m_outerBB.w).xyzw);
                r1.xyzw = asuint((fxo_shader_fxo_precise_8029)).xyzw;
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
                o0.xyw = (asfloat(r1.xyxw)).xyw;
                o5.w = (asfloat(r1.wwww)).w;
                precise float4 fxo_shader_fxo_precise_1859 = float4(phase_UV_Speed_Scale.x, phase_UV_Speed_Scale.y, phase_UV_Speed_Scale.z, phase_UV_Speed_Scale.w).xyxx * float4(g_time.x, g_time.y, g_time.z, g_time.w).xxxx;
                r1.xy = asuint((fxo_shader_fxo_precise_1859)).xy;
                precise float4 fxo_shader_fxo_precise_2105 = mad(v3.xxxy, float4(phase_UV_Speed_Scale.x, phase_UV_Speed_Scale.y, phase_UV_Speed_Scale.z, phase_UV_Speed_Scale.w).zzzw, asfloat(r1.xxxy));
                o1.zw = (fxo_shader_fxo_precise_2105).zw;
                precise float4 fxo_shader_fxo_precise_2321 = mad(float4(g_time.x, g_time.y, g_time.z, g_time.w).xxxx, float4(diffuseUVSpeedAlphaOffset.x, diffuseUVSpeedAlphaOffset.y, diffuseUVSpeedAlphaOffset.z, diffuseUVSpeedAlphaOffset.w).xyxx, v3.xyxx);
                o1.xy = (fxo_shader_fxo_precise_2321).xy;
                precise float4 fxo_shader_fxo_precise_2592 = float4(opacity_UV_Speed_Scale.x, opacity_UV_Speed_Scale.y, opacity_UV_Speed_Scale.z, opacity_UV_Speed_Scale.w).xyxx * float4(g_time.x, g_time.y, g_time.z, g_time.w).xxxx;
                r1.xy = asuint((fxo_shader_fxo_precise_2592)).xy;
                precise float4 fxo_shader_fxo_precise_2846 = mad(v3.xxxy, float4(opacity_UV_Speed_Scale.x, opacity_UV_Speed_Scale.y, opacity_UV_Speed_Scale.z, opacity_UV_Speed_Scale.w).zzzw, asfloat(r1.xxxy));
                o2.zw = (fxo_shader_fxo_precise_2846).zw;
                precise float4 fxo_shader_fxo_precise_3070 = mad(float4(g_time.x, g_time.y, g_time.z, g_time.w).xxxx, float4(distortion_UV_Speed_Amount.x, distortion_UV_Speed_Amount.y, distortion_UV_Speed_Amount.z, distortion_UV_Speed_Amount.w).xyxx, v3.xyxx);
                o2.xy = (fxo_shader_fxo_precise_3070).xy;
                r1.y = (asuint(v1.xxxx) >> ((8u).xxxx & 31u)).y;
                r1.z = (asuint(v1.xxxx) >> ((16u).xxxx & 31u)).z;
                r1.xy = (r1.yzyy & uint4(255u, 255u, 0u, 0u)).xy;
                r1.yz = asuint((float4(r1.xxyx))).yz;
                r0.w = (asuint(v1.xxxx) & (255u).xxxx).w;
                r1.x = asuint((float4(r0.wwww))).x;
                precise float4 fxo_shader_fxo_precise_3634 = mad(asfloat(r1.xyzx), float4(0.007874016f, 0.007874016f, 0.007874016f, 0.0f), float4(-1.0f, -1.0f, -1.0f, 0.0f));
                r1.xyz = asuint((fxo_shader_fxo_precise_3634)).xyz;
                precise float4 fxo_shader_fxo_precise_3798 = asfloat(r1.yyyy) * float4(g_world[1][0], g_world[1][1], g_world[1][2], g_world[1][3]).yzxy;
                r2.xyz = asuint((fxo_shader_fxo_precise_3798)).xyz;
                precise float4 fxo_shader_fxo_precise_3975 = mad(asfloat(r1.xxxx), float4(g_world[0][0], g_world[0][1], g_world[0][2], g_world[0][3]).yzyx, asfloat(r2.xyxz));
                r1.xyw = asuint((fxo_shader_fxo_precise_3975)).xyw;
                precise float4 fxo_shader_fxo_precise_4174 = mad(asfloat(r1.zzzz), float4(g_world[2][0], g_world[2][1], g_world[2][2], g_world[2][3]).yzxy, asfloat(r1.xywx));
                r1.xyz = asuint((fxo_shader_fxo_precise_4174)).xyz;
                r0.w = asuint((dot(asfloat(r1.xyzx).xyz, asfloat(r1.xyzx).xyz).xxxx)).w;
                r0.w = asuint((rsqrt(asfloat(r0.wwww)))).w;
                precise float4 fxo_shader_fxo_precise_4498 = asfloat(r0.wwww) * asfloat(r1.xxyz);
                r1.yzw = asuint((fxo_shader_fxo_precise_4498)).yzw;
                r1.x = asuint(((1.0f).xxxx)).x;
                r2.x = asuint((dot(float4(g_sh9[0].x, g_sh9[0].y, g_sh9[0].z, g_sh9[0].w).xyzw.xyzw, asfloat(r1.xyzw).xyzw).xxxx)).x;
                r2.y = asuint((dot(float4(g_sh9[1].x, g_sh9[1].y, g_sh9[1].z, g_sh9[1].w).xyzw.xyzw, asfloat(r1.xyzw).xyzw).xxxx)).y;
                r2.z = asuint((dot(float4(g_sh9[2].x, g_sh9[2].y, g_sh9[2].z, g_sh9[2].w).xyzw.xyzw, asfloat(r1.xyzw).xyzw).xxxx)).z;
                r1.xyz = asuint((max(asfloat(r2.xyzx), float4(1e-04f, 1e-04f, 1e-04f, 0.0f)))).xyz;
                precise float4 fxo_shader_fxo_precise_5102 = asfloat(r1.xyzx) * float4(lightMultipliers.x, lightMultipliers.y, lightMultipliers.z, lightMultipliers.w).zzzz;
                r1.xyz = asuint((fxo_shader_fxo_precise_5102)).xyz;
                precise float4 fxo_shader_fxo_precise_5299 = mad(float4(lightMultipliers.x, lightMultipliers.y, lightMultipliers.z, lightMultipliers.w).yyyy, float4(g_sunLight.m_color.x, g_sunLight.m_color.y, g_sunLight.m_color.z, g_sunLight.m_color.w).xyzx, asfloat(r1.xyzx));
                r1.xyz = asuint((fxo_shader_fxo_precise_5299)).xyz;
                precise float4 fxo_shader_fxo_precise_5601 = asfloat(r1.xyzx) + float4(g_visibilityTunnelCompensation, selfIllumLight.x, selfIllumLight.y, selfIllumLight.z).yzwy;
                r1.xyz = asuint((fxo_shader_fxo_precise_5601)).xyz;
                precise float4 fxo_shader_fxo_precise_5804 = asfloat(r1.xyzx) * v2.xyzx;
                r1.xyz = asuint((fxo_shader_fxo_precise_5804)).xyz;
                r1.w = asuint((v2.wwww)).w;
                precise float4 fxo_shader_fxo_precise_5949 = asfloat(r1.xyzw) * float4(TintlColor.x, TintlColor.y, TintlColor.z, TintlColor.w).xyzw;
                r1.xyzw = asuint((fxo_shader_fxo_precise_5949)).xyzw;
                precise float4 fxo_shader_fxo_precise_6124 = asfloat(r1.xyzw) * float4(diffuseUVSpeedAlphaOffset.x, diffuseUVSpeedAlphaOffset.y, diffuseUVSpeedAlphaOffset.z, diffuseUVSpeedAlphaOffset.w).zzzz;
                o3.xyzw = (fxo_shader_fxo_precise_6124).xyzw;
                precise float4 fxo_shader_fxo_precise_6351 = asfloat(r0.xzxz) + (-float4(g_fogParams.m_innerBB.x, g_fogParams.m_innerBB.y, g_fogParams.m_innerBB.z, g_fogParams.m_innerBB.w).xyzw);
                r1.xyzw = asuint((fxo_shader_fxo_precise_6351)).xyzw;
                precise float4 fxo_shader_fxo_precise_6573 = saturate(asfloat(r1.xyzw) * float4(g_fogParams.m_outerBB.x, g_fogParams.m_outerBB.y, g_fogParams.m_outerBB.z, g_fogParams.m_outerBB.w).xyzw);
                r1.xyzw = asuint((fxo_shader_fxo_precise_6573)).xyzw;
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
                o0.xyw = (asfloat(r1.xyxw)).xyw;
                o5.w = (asfloat(r1.wwww)).w;
                precise float4 fxo_shader_fxo_precise_1859 = float4(phase_UV_Speed_Scale.x, phase_UV_Speed_Scale.y, phase_UV_Speed_Scale.z, phase_UV_Speed_Scale.w).xyxx * float4(g_time.x, g_time.y, g_time.z, g_time.w).xxxx;
                r1.xy = asuint((fxo_shader_fxo_precise_1859)).xy;
                precise float4 fxo_shader_fxo_precise_2105 = mad(v3.xxxy, float4(phase_UV_Speed_Scale.x, phase_UV_Speed_Scale.y, phase_UV_Speed_Scale.z, phase_UV_Speed_Scale.w).zzzw, asfloat(r1.xxxy));
                o1.zw = (fxo_shader_fxo_precise_2105).zw;
                precise float4 fxo_shader_fxo_precise_2321 = mad(float4(g_time.x, g_time.y, g_time.z, g_time.w).xxxx, float4(diffuseUVSpeedAlphaOffset.x, diffuseUVSpeedAlphaOffset.y, diffuseUVSpeedAlphaOffset.z, diffuseUVSpeedAlphaOffset.w).xyxx, v3.xyxx);
                o1.xy = (fxo_shader_fxo_precise_2321).xy;
                precise float4 fxo_shader_fxo_precise_2592 = float4(opacity_UV_Speed_Scale.x, opacity_UV_Speed_Scale.y, opacity_UV_Speed_Scale.z, opacity_UV_Speed_Scale.w).xyxx * float4(g_time.x, g_time.y, g_time.z, g_time.w).xxxx;
                r1.xy = asuint((fxo_shader_fxo_precise_2592)).xy;
                precise float4 fxo_shader_fxo_precise_2846 = mad(v3.xxxy, float4(opacity_UV_Speed_Scale.x, opacity_UV_Speed_Scale.y, opacity_UV_Speed_Scale.z, opacity_UV_Speed_Scale.w).zzzw, asfloat(r1.xxxy));
                o2.zw = (fxo_shader_fxo_precise_2846).zw;
                precise float4 fxo_shader_fxo_precise_3070 = mad(float4(g_time.x, g_time.y, g_time.z, g_time.w).xxxx, float4(distortion_UV_Speed_Amount.x, distortion_UV_Speed_Amount.y, distortion_UV_Speed_Amount.z, distortion_UV_Speed_Amount.w).xyxx, v3.xyxx);
                o2.xy = (fxo_shader_fxo_precise_3070).xy;
                r1.y = (asuint(v1.xxxx) >> ((8u).xxxx & 31u)).y;
                r1.z = (asuint(v1.xxxx) >> ((16u).xxxx & 31u)).z;
                r1.xy = (r1.yzyy & uint4(255u, 255u, 0u, 0u)).xy;
                r1.yz = asuint((float4(r1.xxyx))).yz;
                r0.w = (asuint(v1.xxxx) & (255u).xxxx).w;
                r1.x = asuint((float4(r0.wwww))).x;
                precise float4 fxo_shader_fxo_precise_3634 = mad(asfloat(r1.xyzx), float4(0.007874016f, 0.007874016f, 0.007874016f, 0.0f), float4(-1.0f, -1.0f, -1.0f, 0.0f));
                r1.xyz = asuint((fxo_shader_fxo_precise_3634)).xyz;
                precise float4 fxo_shader_fxo_precise_3798 = asfloat(r1.yyyy) * float4(g_world[1][0], g_world[1][1], g_world[1][2], g_world[1][3]).xyzx;
                r2.xyz = asuint((fxo_shader_fxo_precise_3798)).xyz;
                precise float4 fxo_shader_fxo_precise_3975 = mad(asfloat(r1.xxxx), float4(g_world[0][0], g_world[0][1], g_world[0][2], g_world[0][3]).xyxz, asfloat(r2.xyxz));
                r1.xyw = asuint((fxo_shader_fxo_precise_3975)).xyw;
                precise float4 fxo_shader_fxo_precise_4174 = mad(asfloat(r1.zzzz), float4(g_world[2][0], g_world[2][1], g_world[2][2], g_world[2][3]).xyzx, asfloat(r1.xywx));
                r1.xyz = asuint((fxo_shader_fxo_precise_4174)).xyz;
                r0.w = asuint((dot(asfloat(r1.xyzx).xyz, asfloat(r1.xyzx).xyz).xxxx)).w;
                r0.w = asuint((rsqrt(asfloat(r0.wwww)))).w;
                precise float4 fxo_shader_fxo_precise_4498 = asfloat(r0.wwww) * asfloat(r1.xyzx);
                r1.xyz = asuint((fxo_shader_fxo_precise_4498)).xyz;
                precise float4 fxo_shader_fxo_precise_4620 = (-asfloat(r0.xyzx)) + float4(g_cameraPos.x, g_cameraPos.y, g_cameraPos.z, g_cameraPos.w).xyzx;
                r2.xyz = asuint((fxo_shader_fxo_precise_4620)).xyz;
                r0.w = asuint((dot(asfloat(r2.xyzx).xyz, asfloat(r2.xyzx).xyz).xxxx)).w;
                r0.w = asuint((rsqrt(asfloat(r0.wwww)))).w;
                precise float4 fxo_shader_fxo_precise_4925 = asfloat(r0.wwww) * asfloat(r2.xyzx);
                r2.xyz = asuint((fxo_shader_fxo_precise_4925)).xyz;
                r0.w = asuint((dot(asfloat(r2.xyzx).xyz, asfloat(r1.xyzx).xyz).xxxx)).w;
                precise float4 fxo_shader_fxo_precise_5124 = (-abs(asfloat(r0.wwww))) + (1.0f).xxxx;
                r0.w = asuint((fxo_shader_fxo_precise_5124)).w;
                r0.w = asuint((log2(asfloat(r0.wwww)))).w;
                precise float4 fxo_shader_fxo_precise_5291 = asfloat(r0.wwww) * float4(alphaFadeAmountFresnel.x, alphaFadeAmountFresnel.y, alphaFadeAmountFresnel.z, alphaFadeAmountFresnel.w).zzzz;
                r0.w = asuint((fxo_shader_fxo_precise_5291)).w;
                r0.w = asuint((exp2(asfloat(r0.wwww)))).w;
                precise float4 fxo_shader_fxo_precise_5555 = (-v2.xyzx) + float4(FreshnelColor.x, FreshnelColor.y, FreshnelColor.z, FreshnelColor.w).xyzx;
                r1.xyz = asuint((fxo_shader_fxo_precise_5555)).xyz;
                precise float4 fxo_shader_fxo_precise_5734 = mad((-v2.wwww), float4(alphaFadeAmountFresnel.x, alphaFadeAmountFresnel.y, alphaFadeAmountFresnel.z, alphaFadeAmountFresnel.w).wwww, (-v2.wwww));
                r1.w = asuint((fxo_shader_fxo_precise_5734)).w;
                precise float4 fxo_shader_fxo_precise_5961 = mad(asfloat(r0.wwww), asfloat(r1.xyzw), v2.xyzw);
                r1.xyzw = asuint((fxo_shader_fxo_precise_5961)).xyzw;
                precise float4 fxo_shader_fxo_precise_6098 = asfloat(r1.xyzw) * float4(TintlColor.x, TintlColor.y, TintlColor.z, TintlColor.w).xyzw;
                r1.xyzw = asuint((fxo_shader_fxo_precise_6098)).xyzw;
                precise float4 fxo_shader_fxo_precise_6273 = asfloat(r1.xyzw) * float4(diffuseUVSpeedAlphaOffset.x, diffuseUVSpeedAlphaOffset.y, diffuseUVSpeedAlphaOffset.z, diffuseUVSpeedAlphaOffset.w).zzzz;
                o3.xyzw = (fxo_shader_fxo_precise_6273).xyzw;
                precise float4 fxo_shader_fxo_precise_6500 = asfloat(r0.xzxz) + (-float4(g_fogParams.m_innerBB.x, g_fogParams.m_innerBB.y, g_fogParams.m_innerBB.z, g_fogParams.m_innerBB.w).xyzw);
                r1.xyzw = asuint((fxo_shader_fxo_precise_6500)).xyzw;
                precise float4 fxo_shader_fxo_precise_6722 = saturate(asfloat(r1.xyzw) * float4(g_fogParams.m_outerBB.x, g_fogParams.m_outerBB.y, g_fogParams.m_outerBB.z, g_fogParams.m_outerBB.w).xyzw);
                r1.xyzw = asuint((fxo_shader_fxo_precise_6722)).xyzw;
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
                o0.xyw = (asfloat(r1.xyxw)).xyw;
                o5.w = (asfloat(r1.wwww)).w;
                precise float4 fxo_shader_fxo_precise_1859 = float4(phase_UV_Speed_Scale.x, phase_UV_Speed_Scale.y, phase_UV_Speed_Scale.z, phase_UV_Speed_Scale.w).xyxx * float4(g_time.x, g_time.y, g_time.z, g_time.w).xxxx;
                r1.xy = asuint((fxo_shader_fxo_precise_1859)).xy;
                precise float4 fxo_shader_fxo_precise_2105 = mad(v3.xxxy, float4(phase_UV_Speed_Scale.x, phase_UV_Speed_Scale.y, phase_UV_Speed_Scale.z, phase_UV_Speed_Scale.w).zzzw, asfloat(r1.xxxy));
                o1.zw = (fxo_shader_fxo_precise_2105).zw;
                precise float4 fxo_shader_fxo_precise_2321 = mad(float4(g_time.x, g_time.y, g_time.z, g_time.w).xxxx, float4(diffuseUVSpeedAlphaOffset.x, diffuseUVSpeedAlphaOffset.y, diffuseUVSpeedAlphaOffset.z, diffuseUVSpeedAlphaOffset.w).xyxx, v3.xyxx);
                o1.xy = (fxo_shader_fxo_precise_2321).xy;
                precise float4 fxo_shader_fxo_precise_2592 = float4(opacity_UV_Speed_Scale.x, opacity_UV_Speed_Scale.y, opacity_UV_Speed_Scale.z, opacity_UV_Speed_Scale.w).xyxx * float4(g_time.x, g_time.y, g_time.z, g_time.w).xxxx;
                r1.xy = asuint((fxo_shader_fxo_precise_2592)).xy;
                precise float4 fxo_shader_fxo_precise_2846 = mad(v3.xxxy, float4(opacity_UV_Speed_Scale.x, opacity_UV_Speed_Scale.y, opacity_UV_Speed_Scale.z, opacity_UV_Speed_Scale.w).zzzw, asfloat(r1.xxxy));
                o2.zw = (fxo_shader_fxo_precise_2846).zw;
                precise float4 fxo_shader_fxo_precise_3070 = mad(float4(g_time.x, g_time.y, g_time.z, g_time.w).xxxx, float4(distortion_UV_Speed_Amount.x, distortion_UV_Speed_Amount.y, distortion_UV_Speed_Amount.z, distortion_UV_Speed_Amount.w).xyxx, v3.xyxx);
                o2.xy = (fxo_shader_fxo_precise_3070).xy;
                precise float4 fxo_shader_fxo_precise_3345 = v2.xyzw * float4(TintlColor.x, TintlColor.y, TintlColor.z, TintlColor.w).xyzw;
                r1.xyzw = asuint((fxo_shader_fxo_precise_3345)).xyzw;
                precise float4 fxo_shader_fxo_precise_3511 = asfloat(r1.xyzw) * float4(diffuseUVSpeedAlphaOffset.x, diffuseUVSpeedAlphaOffset.y, diffuseUVSpeedAlphaOffset.z, diffuseUVSpeedAlphaOffset.w).zzzz;
                o3.xyzw = (fxo_shader_fxo_precise_3511).xyzw;
                precise float4 fxo_shader_fxo_precise_3738 = asfloat(r0.xzxz) + (-float4(g_fogParams.m_innerBB.x, g_fogParams.m_innerBB.y, g_fogParams.m_innerBB.z, g_fogParams.m_innerBB.w).xyzw);
                r1.xyzw = asuint((fxo_shader_fxo_precise_3738)).xyzw;
                precise float4 fxo_shader_fxo_precise_3960 = saturate(asfloat(r1.xyzw) * float4(g_fogParams.m_outerBB.x, g_fogParams.m_outerBB.y, g_fogParams.m_outerBB.z, g_fogParams.m_outerBB.w).xyzw);
                r1.xyzw = asuint((fxo_shader_fxo_precise_3960)).xyzw;
            }
        }
    }
    else {
        if (fxo_selection1 == true) {
            if (fxo_selection0 == true) {
                precise float4 fxo_shader_fxo_precise_5884 = (-abs(asfloat(r0.wwww))) + (1.0f).xxxx;
                r0.w = asuint((fxo_shader_fxo_precise_5884)).w;
                r0.w = asuint((log2(asfloat(r0.wwww)))).w;
                precise float4 fxo_shader_fxo_precise_6052 = asfloat(r0.wwww) * float4(alphaFadeAmountFresnel.x, alphaFadeAmountFresnel.y, alphaFadeAmountFresnel.z, alphaFadeAmountFresnel.w).zzzz;
                r0.w = asuint((fxo_shader_fxo_precise_6052)).w;
                r0.w = asuint((exp2(asfloat(r0.wwww)))).w;
                precise float4 fxo_shader_fxo_precise_6316 = (-v2.xyzx) + float4(FreshnelColor.x, FreshnelColor.y, FreshnelColor.z, FreshnelColor.w).xyzx;
                r1.xyz = asuint((fxo_shader_fxo_precise_6316)).xyz;
                precise float4 fxo_shader_fxo_precise_6495 = mad((-v2.wwww), float4(alphaFadeAmountFresnel.x, alphaFadeAmountFresnel.y, alphaFadeAmountFresnel.z, alphaFadeAmountFresnel.w).wwww, (-v2.wwww));
                r1.w = asuint((fxo_shader_fxo_precise_6495)).w;
                precise float4 fxo_shader_fxo_precise_6722 = mad(asfloat(r0.wwww), asfloat(r1.xyzw), v2.xyzw);
                r1.xyzw = asuint((fxo_shader_fxo_precise_6722)).xyzw;
                precise float4 fxo_shader_fxo_precise_6859 = asfloat(r2.xyzx) * asfloat(r1.xyzx);
                r1.xyz = asuint((fxo_shader_fxo_precise_6859)).xyz;
                precise float4 fxo_shader_fxo_precise_6981 = asfloat(r1.xyzw) * float4(TintlColor.x, TintlColor.y, TintlColor.z, TintlColor.w).xyzw;
                r1.xyzw = asuint((fxo_shader_fxo_precise_6981)).xyzw;
                precise float4 fxo_shader_fxo_precise_7156 = asfloat(r1.xyzw) * float4(diffuseUVSpeedAlphaOffset.x, diffuseUVSpeedAlphaOffset.y, diffuseUVSpeedAlphaOffset.z, diffuseUVSpeedAlphaOffset.w).zzzz;
                o3.xyzw = (fxo_shader_fxo_precise_7156).xyzw;
                precise float4 fxo_shader_fxo_precise_7383 = asfloat(r0.xzxz) + (-float4(g_fogParams.m_innerBB.x, g_fogParams.m_innerBB.y, g_fogParams.m_innerBB.z, g_fogParams.m_innerBB.w).xyzw);
                r1.xyzw = asuint((fxo_shader_fxo_precise_7383)).xyzw;
                precise float4 fxo_shader_fxo_precise_7605 = saturate(asfloat(r1.xyzw) * float4(g_fogParams.m_outerBB.x, g_fogParams.m_outerBB.y, g_fogParams.m_outerBB.z, g_fogParams.m_outerBB.w).xyzw);
                r1.xyzw = asuint((fxo_shader_fxo_precise_7605)).xyzw;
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
                o0.xyw = (asfloat(r1.xyxw)).xyw;
                o5.w = (asfloat(r1.wwww)).w;
                precise float4 fxo_shader_fxo_precise_1859 = mad(v3.xxxy, float4(phase_UV_Speed_Scale.x, phase_UV_Speed_Scale.y, phase_UV_Speed_Scale.z, phase_UV_Speed_Scale.w).zzzw, float4(phase_UV_Speed_Scale.x, phase_UV_Speed_Scale.y, phase_UV_Speed_Scale.z, phase_UV_Speed_Scale.w).xxxy);
                o1.zw = (fxo_shader_fxo_precise_1859).zw;
                precise float4 fxo_shader_fxo_precise_2166 = v3.xyxx + float4(diffuseUVSpeedAlphaOffset.x, diffuseUVSpeedAlphaOffset.y, diffuseUVSpeedAlphaOffset.z, diffuseUVSpeedAlphaOffset.w).xyxx;
                o1.xy = (fxo_shader_fxo_precise_2166).xy;
                precise float4 fxo_shader_fxo_precise_2380 = v3.xyxx + float4(distortion_UV_Speed_Amount.x, distortion_UV_Speed_Amount.y, distortion_UV_Speed_Amount.z, distortion_UV_Speed_Amount.w).xyxx;
                o2.xy = (fxo_shader_fxo_precise_2380).xy;
                precise float4 fxo_shader_fxo_precise_2598 = mad(v3.xxxy, float4(opacity_UV_Speed_Scale.x, opacity_UV_Speed_Scale.y, opacity_UV_Speed_Scale.z, opacity_UV_Speed_Scale.w).zzzw, float4(opacity_UV_Speed_Scale.x, opacity_UV_Speed_Scale.y, opacity_UV_Speed_Scale.z, opacity_UV_Speed_Scale.w).xxxy);
                o2.zw = (fxo_shader_fxo_precise_2598).zw;
                r1.y = (asuint(v1.xxxx) >> ((8u).xxxx & 31u)).y;
                r1.z = (asuint(v1.xxxx) >> ((16u).xxxx & 31u)).z;
                r1.xy = (r1.yzyy & uint4(255u, 255u, 0u, 0u)).xy;
                r1.yz = asuint((float4(r1.xxyx))).yz;
                r0.w = (asuint(v1.xxxx) & (255u).xxxx).w;
                r1.x = asuint((float4(r0.wwww))).x;
                precise float4 fxo_shader_fxo_precise_3210 = mad(asfloat(r1.xyzx), float4(0.007874016f, 0.007874016f, 0.007874016f, 0.0f), float4(-1.0f, -1.0f, -1.0f, 0.0f));
                r1.xyz = asuint((fxo_shader_fxo_precise_3210)).xyz;
                precise float4 fxo_shader_fxo_precise_3374 = asfloat(r1.yyyy) * float4(g_world[1][0], g_world[1][1], g_world[1][2], g_world[1][3]).yzxy;
                r2.xyz = asuint((fxo_shader_fxo_precise_3374)).xyz;
                precise float4 fxo_shader_fxo_precise_3551 = mad(asfloat(r1.xxxx), float4(g_world[0][0], g_world[0][1], g_world[0][2], g_world[0][3]).yzyx, asfloat(r2.xyxz));
                r1.xyw = asuint((fxo_shader_fxo_precise_3551)).xyw;
                precise float4 fxo_shader_fxo_precise_3750 = mad(asfloat(r1.zzzz), float4(g_world[2][0], g_world[2][1], g_world[2][2], g_world[2][3]).yzxy, asfloat(r1.xywx));
                r1.xyz = asuint((fxo_shader_fxo_precise_3750)).xyz;
                r0.w = asuint((dot(asfloat(r1.xyzx).xyz, asfloat(r1.xyzx).xyz).xxxx)).w;
                r0.w = asuint((rsqrt(asfloat(r0.wwww)))).w;
                precise float4 fxo_shader_fxo_precise_4074 = asfloat(r0.wwww) * asfloat(r1.xxyz);
                r1.yzw = asuint((fxo_shader_fxo_precise_4074)).yzw;
                r1.x = asuint(((1.0f).xxxx)).x;
                r2.x = asuint((dot(float4(g_sh9[0].x, g_sh9[0].y, g_sh9[0].z, g_sh9[0].w).xyzw.xyzw, asfloat(r1.xyzw).xyzw).xxxx)).x;
                r2.y = asuint((dot(float4(g_sh9[1].x, g_sh9[1].y, g_sh9[1].z, g_sh9[1].w).xyzw.xyzw, asfloat(r1.xyzw).xyzw).xxxx)).y;
                r2.z = asuint((dot(float4(g_sh9[2].x, g_sh9[2].y, g_sh9[2].z, g_sh9[2].w).xyzw.xyzw, asfloat(r1.xyzw).xyzw).xxxx)).z;
                r1.xyz = asuint((max(asfloat(r2.xyzx), float4(1e-04f, 1e-04f, 1e-04f, 0.0f)))).xyz;
                precise float4 fxo_shader_fxo_precise_4678 = asfloat(r1.xyzx) * float4(lightMultipliers.x, lightMultipliers.y, lightMultipliers.z, lightMultipliers.w).zzzz;
                r1.xyz = asuint((fxo_shader_fxo_precise_4678)).xyz;
                precise float4 fxo_shader_fxo_precise_4875 = mad(float4(lightMultipliers.x, lightMultipliers.y, lightMultipliers.z, lightMultipliers.w).yyyy, float4(g_sunLight.m_color.x, g_sunLight.m_color.y, g_sunLight.m_color.z, g_sunLight.m_color.w).xyzx, asfloat(r1.xyzx));
                r1.xyz = asuint((fxo_shader_fxo_precise_4875)).xyz;
                precise float4 fxo_shader_fxo_precise_5177 = asfloat(r1.xyzx) + float4(g_visibilityTunnelCompensation, selfIllumLight.x, selfIllumLight.y, selfIllumLight.z).yzwy;
                r1.xyz = asuint((fxo_shader_fxo_precise_5177)).xyz;
                precise float4 fxo_shader_fxo_precise_5380 = asfloat(r1.xyzx) * v2.xyzx;
                r1.xyz = asuint((fxo_shader_fxo_precise_5380)).xyz;
                r1.w = asuint((v2.wwww)).w;
                precise float4 fxo_shader_fxo_precise_5525 = asfloat(r1.xyzw) * float4(TintlColor.x, TintlColor.y, TintlColor.z, TintlColor.w).xyzw;
                r1.xyzw = asuint((fxo_shader_fxo_precise_5525)).xyzw;
                precise float4 fxo_shader_fxo_precise_5700 = asfloat(r1.xyzw) * float4(diffuseUVSpeedAlphaOffset.x, diffuseUVSpeedAlphaOffset.y, diffuseUVSpeedAlphaOffset.z, diffuseUVSpeedAlphaOffset.w).zzzz;
                o3.xyzw = (fxo_shader_fxo_precise_5700).xyzw;
                precise float4 fxo_shader_fxo_precise_5927 = asfloat(r0.xzxz) + (-float4(g_fogParams.m_innerBB.x, g_fogParams.m_innerBB.y, g_fogParams.m_innerBB.z, g_fogParams.m_innerBB.w).xyzw);
                r1.xyzw = asuint((fxo_shader_fxo_precise_5927)).xyzw;
                precise float4 fxo_shader_fxo_precise_6149 = saturate(asfloat(r1.xyzw) * float4(g_fogParams.m_outerBB.x, g_fogParams.m_outerBB.y, g_fogParams.m_outerBB.z, g_fogParams.m_outerBB.w).xyzw);
                r1.xyzw = asuint((fxo_shader_fxo_precise_6149)).xyzw;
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
                o0.xyw = (asfloat(r1.xyxw)).xyw;
                o5.w = (asfloat(r1.wwww)).w;
                precise float4 fxo_shader_fxo_precise_1859 = mad(v3.xxxy, float4(phase_UV_Speed_Scale.x, phase_UV_Speed_Scale.y, phase_UV_Speed_Scale.z, phase_UV_Speed_Scale.w).zzzw, float4(phase_UV_Speed_Scale.x, phase_UV_Speed_Scale.y, phase_UV_Speed_Scale.z, phase_UV_Speed_Scale.w).xxxy);
                o1.zw = (fxo_shader_fxo_precise_1859).zw;
                precise float4 fxo_shader_fxo_precise_2166 = v3.xyxx + float4(diffuseUVSpeedAlphaOffset.x, diffuseUVSpeedAlphaOffset.y, diffuseUVSpeedAlphaOffset.z, diffuseUVSpeedAlphaOffset.w).xyxx;
                o1.xy = (fxo_shader_fxo_precise_2166).xy;
                precise float4 fxo_shader_fxo_precise_2380 = v3.xyxx + float4(distortion_UV_Speed_Amount.x, distortion_UV_Speed_Amount.y, distortion_UV_Speed_Amount.z, distortion_UV_Speed_Amount.w).xyxx;
                o2.xy = (fxo_shader_fxo_precise_2380).xy;
                precise float4 fxo_shader_fxo_precise_2598 = mad(v3.xxxy, float4(opacity_UV_Speed_Scale.x, opacity_UV_Speed_Scale.y, opacity_UV_Speed_Scale.z, opacity_UV_Speed_Scale.w).zzzw, float4(opacity_UV_Speed_Scale.x, opacity_UV_Speed_Scale.y, opacity_UV_Speed_Scale.z, opacity_UV_Speed_Scale.w).xxxy);
                o2.zw = (fxo_shader_fxo_precise_2598).zw;
                r1.y = (asuint(v1.xxxx) >> ((8u).xxxx & 31u)).y;
                r1.z = (asuint(v1.xxxx) >> ((16u).xxxx & 31u)).z;
                r1.xy = (r1.yzyy & uint4(255u, 255u, 0u, 0u)).xy;
                r1.yz = asuint((float4(r1.xxyx))).yz;
                r0.w = (asuint(v1.xxxx) & (255u).xxxx).w;
                r1.x = asuint((float4(r0.wwww))).x;
                precise float4 fxo_shader_fxo_precise_3210 = mad(asfloat(r1.xyzx), float4(0.007874016f, 0.007874016f, 0.007874016f, 0.0f), float4(-1.0f, -1.0f, -1.0f, 0.0f));
                r1.xyz = asuint((fxo_shader_fxo_precise_3210)).xyz;
                precise float4 fxo_shader_fxo_precise_3374 = asfloat(r1.yyyy) * float4(g_world[1][0], g_world[1][1], g_world[1][2], g_world[1][3]).xyzx;
                r2.xyz = asuint((fxo_shader_fxo_precise_3374)).xyz;
                precise float4 fxo_shader_fxo_precise_3551 = mad(asfloat(r1.xxxx), float4(g_world[0][0], g_world[0][1], g_world[0][2], g_world[0][3]).xyxz, asfloat(r2.xyxz));
                r1.xyw = asuint((fxo_shader_fxo_precise_3551)).xyw;
                precise float4 fxo_shader_fxo_precise_3750 = mad(asfloat(r1.zzzz), float4(g_world[2][0], g_world[2][1], g_world[2][2], g_world[2][3]).xyzx, asfloat(r1.xywx));
                r1.xyz = asuint((fxo_shader_fxo_precise_3750)).xyz;
                r0.w = asuint((dot(asfloat(r1.xyzx).xyz, asfloat(r1.xyzx).xyz).xxxx)).w;
                r0.w = asuint((rsqrt(asfloat(r0.wwww)))).w;
                precise float4 fxo_shader_fxo_precise_4074 = asfloat(r0.wwww) * asfloat(r1.xyzx);
                r1.xyz = asuint((fxo_shader_fxo_precise_4074)).xyz;
                precise float4 fxo_shader_fxo_precise_4196 = (-asfloat(r0.xyzx)) + float4(g_cameraPos.x, g_cameraPos.y, g_cameraPos.z, g_cameraPos.w).xyzx;
                r2.xyz = asuint((fxo_shader_fxo_precise_4196)).xyz;
                r0.w = asuint((dot(asfloat(r2.xyzx).xyz, asfloat(r2.xyzx).xyz).xxxx)).w;
                r0.w = asuint((rsqrt(asfloat(r0.wwww)))).w;
                precise float4 fxo_shader_fxo_precise_4501 = asfloat(r0.wwww) * asfloat(r2.xyzx);
                r2.xyz = asuint((fxo_shader_fxo_precise_4501)).xyz;
                r0.w = asuint((dot(asfloat(r2.xyzx).xyz, asfloat(r1.xyzx).xyz).xxxx)).w;
                precise float4 fxo_shader_fxo_precise_4700 = (-abs(asfloat(r0.wwww))) + (1.0f).xxxx;
                r0.w = asuint((fxo_shader_fxo_precise_4700)).w;
                r0.w = asuint((log2(asfloat(r0.wwww)))).w;
                precise float4 fxo_shader_fxo_precise_4867 = asfloat(r0.wwww) * float4(alphaFadeAmountFresnel.x, alphaFadeAmountFresnel.y, alphaFadeAmountFresnel.z, alphaFadeAmountFresnel.w).zzzz;
                r0.w = asuint((fxo_shader_fxo_precise_4867)).w;
                r0.w = asuint((exp2(asfloat(r0.wwww)))).w;
                precise float4 fxo_shader_fxo_precise_5131 = (-v2.xyzx) + float4(FreshnelColor.x, FreshnelColor.y, FreshnelColor.z, FreshnelColor.w).xyzx;
                r1.xyz = asuint((fxo_shader_fxo_precise_5131)).xyz;
                precise float4 fxo_shader_fxo_precise_5310 = mad((-v2.wwww), float4(alphaFadeAmountFresnel.x, alphaFadeAmountFresnel.y, alphaFadeAmountFresnel.z, alphaFadeAmountFresnel.w).wwww, (-v2.wwww));
                r1.w = asuint((fxo_shader_fxo_precise_5310)).w;
                precise float4 fxo_shader_fxo_precise_5537 = mad(asfloat(r0.wwww), asfloat(r1.xyzw), v2.xyzw);
                r1.xyzw = asuint((fxo_shader_fxo_precise_5537)).xyzw;
                precise float4 fxo_shader_fxo_precise_5674 = asfloat(r1.xyzw) * float4(TintlColor.x, TintlColor.y, TintlColor.z, TintlColor.w).xyzw;
                r1.xyzw = asuint((fxo_shader_fxo_precise_5674)).xyzw;
                precise float4 fxo_shader_fxo_precise_5849 = asfloat(r1.xyzw) * float4(diffuseUVSpeedAlphaOffset.x, diffuseUVSpeedAlphaOffset.y, diffuseUVSpeedAlphaOffset.z, diffuseUVSpeedAlphaOffset.w).zzzz;
                o3.xyzw = (fxo_shader_fxo_precise_5849).xyzw;
                precise float4 fxo_shader_fxo_precise_6076 = asfloat(r0.xzxz) + (-float4(g_fogParams.m_innerBB.x, g_fogParams.m_innerBB.y, g_fogParams.m_innerBB.z, g_fogParams.m_innerBB.w).xyzw);
                r1.xyzw = asuint((fxo_shader_fxo_precise_6076)).xyzw;
                precise float4 fxo_shader_fxo_precise_6298 = saturate(asfloat(r1.xyzw) * float4(g_fogParams.m_outerBB.x, g_fogParams.m_outerBB.y, g_fogParams.m_outerBB.z, g_fogParams.m_outerBB.w).xyzw);
                r1.xyzw = asuint((fxo_shader_fxo_precise_6298)).xyzw;
                r1.xy = asuint((max(asfloat(r1.ywyy), asfloat(r1.xzxx)))).xy;
                r0.w = asuint((max(asfloat(r1.yyyy), asfloat(r1.xxxx)))).w;
                precise float4 fxo_shader_fxo_precise_6657 = mad((-asfloat(r0.yyyy)), (0.001f).xxxx, float4(g_fogParams.m_scatterStartEnabled.x, g_fogParams.m_scatterStartEnabled.y, g_fogParams.m_scatterStartEnabled.z, g_fogParams.m_scatterStartEnabled.w).zzzz);
                r1.x = asuint((fxo_shader_fxo_precise_6657)).x;
                precise float4 fxo_shader_fxo_precise_6937 = saturate(asfloat(r1.xxxx) * float4(g_fogParams.m_scatterStartEnabled.x, g_fogParams.m_scatterStartEnabled.y, g_fogParams.m_scatterStartEnabled.z, g_fogParams.m_scatterStartEnabled.w).wwww);
                r1.x = asuint((fxo_shader_fxo_precise_6937)).x;
                precise float4 fxo_shader_fxo_precise_7208 = asfloat(r0.wwww) * asfloat(r1.xxxx);
                r0.w = asuint((fxo_shader_fxo_precise_7208)).w;
                r1.x = asuint((asfloat((float4(0.0f, 0.0f, 0.0f, 0.0f) != float4(g_fogParams.m_colorEdgeFog.x, g_fogParams.m_colorEdgeFog.y, g_fogParams.m_colorEdgeFog.z, g_fogParams.m_colorEdgeFog.w).wwww) ? 0xffffffffu : 0u))).x;
                r0.w = (r0.wwww & r1.xxxx).w;
                precise float4 fxo_shader_fxo_precise_7580 = asfloat(r0.xyzx) + (-float4(g_cameraPos.x, g_cameraPos.y, g_cameraPos.z, g_cameraPos.w).xyzx);
                r1.xyz = asuint((fxo_shader_fxo_precise_7580)).xyz;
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
                o0.xyw = (asfloat(r1.xyxw)).xyw;
                o5.w = (asfloat(r1.wwww)).w;
                precise float4 fxo_shader_fxo_precise_1859 = mad(v3.xxxy, float4(phase_UV_Speed_Scale.x, phase_UV_Speed_Scale.y, phase_UV_Speed_Scale.z, phase_UV_Speed_Scale.w).zzzw, float4(phase_UV_Speed_Scale.x, phase_UV_Speed_Scale.y, phase_UV_Speed_Scale.z, phase_UV_Speed_Scale.w).xxxy);
                o1.zw = (fxo_shader_fxo_precise_1859).zw;
                precise float4 fxo_shader_fxo_precise_2166 = v3.xyxx + float4(diffuseUVSpeedAlphaOffset.x, diffuseUVSpeedAlphaOffset.y, diffuseUVSpeedAlphaOffset.z, diffuseUVSpeedAlphaOffset.w).xyxx;
                o1.xy = (fxo_shader_fxo_precise_2166).xy;
                precise float4 fxo_shader_fxo_precise_2380 = v3.xyxx + float4(distortion_UV_Speed_Amount.x, distortion_UV_Speed_Amount.y, distortion_UV_Speed_Amount.z, distortion_UV_Speed_Amount.w).xyxx;
                o2.xy = (fxo_shader_fxo_precise_2380).xy;
                precise float4 fxo_shader_fxo_precise_2598 = mad(v3.xxxy, float4(opacity_UV_Speed_Scale.x, opacity_UV_Speed_Scale.y, opacity_UV_Speed_Scale.z, opacity_UV_Speed_Scale.w).zzzw, float4(opacity_UV_Speed_Scale.x, opacity_UV_Speed_Scale.y, opacity_UV_Speed_Scale.z, opacity_UV_Speed_Scale.w).xxxy);
                o2.zw = (fxo_shader_fxo_precise_2598).zw;
                precise float4 fxo_shader_fxo_precise_2921 = v2.xyzw * float4(TintlColor.x, TintlColor.y, TintlColor.z, TintlColor.w).xyzw;
                r1.xyzw = asuint((fxo_shader_fxo_precise_2921)).xyzw;
                precise float4 fxo_shader_fxo_precise_3087 = asfloat(r1.xyzw) * float4(diffuseUVSpeedAlphaOffset.x, diffuseUVSpeedAlphaOffset.y, diffuseUVSpeedAlphaOffset.z, diffuseUVSpeedAlphaOffset.w).zzzz;
                o3.xyzw = (fxo_shader_fxo_precise_3087).xyzw;
                precise float4 fxo_shader_fxo_precise_3314 = asfloat(r0.xzxz) + (-float4(g_fogParams.m_innerBB.x, g_fogParams.m_innerBB.y, g_fogParams.m_innerBB.z, g_fogParams.m_innerBB.w).xyzw);
                r1.xyzw = asuint((fxo_shader_fxo_precise_3314)).xyzw;
                precise float4 fxo_shader_fxo_precise_3536 = saturate(asfloat(r1.xyzw) * float4(g_fogParams.m_outerBB.x, g_fogParams.m_outerBB.y, g_fogParams.m_outerBB.z, g_fogParams.m_outerBB.w).xyzw);
                r1.xyzw = asuint((fxo_shader_fxo_precise_3536)).xyzw;
            }
        }
    }
    if (fxo_selection2 == true) {
        if (fxo_selection1 == true) {
            if (fxo_selection0 == true) {
                r1.xy = asuint((max(asfloat(r1.ywyy), asfloat(r1.xzxx)))).xy;
                r0.w = asuint((max(asfloat(r1.yyyy), asfloat(r1.xxxx)))).w;
                precise float4 fxo_shader_fxo_precise_8388 = mad((-asfloat(r0.yyyy)), (0.001f).xxxx, float4(g_fogParams.m_scatterStartEnabled.x, g_fogParams.m_scatterStartEnabled.y, g_fogParams.m_scatterStartEnabled.z, g_fogParams.m_scatterStartEnabled.w).zzzz);
                r1.x = asuint((fxo_shader_fxo_precise_8388)).x;
                precise float4 fxo_shader_fxo_precise_8669 = saturate(asfloat(r1.xxxx) * float4(g_fogParams.m_scatterStartEnabled.x, g_fogParams.m_scatterStartEnabled.y, g_fogParams.m_scatterStartEnabled.z, g_fogParams.m_scatterStartEnabled.w).wwww);
                r1.x = asuint((fxo_shader_fxo_precise_8669)).x;
                precise float4 fxo_shader_fxo_precise_8940 = asfloat(r0.wwww) * asfloat(r1.xxxx);
                r0.w = asuint((fxo_shader_fxo_precise_8940)).w;
                r1.x = asuint((asfloat((float4(0.0f, 0.0f, 0.0f, 0.0f) != float4(g_fogParams.m_colorEdgeFog.x, g_fogParams.m_colorEdgeFog.y, g_fogParams.m_colorEdgeFog.z, g_fogParams.m_colorEdgeFog.w).wwww) ? 0xffffffffu : 0u))).x;
                r0.w = (r0.wwww & r1.xxxx).w;
                precise float4 fxo_shader_fxo_precise_9312 = asfloat(r0.xyzx) + (-float4(g_cameraPos.x, g_cameraPos.y, g_cameraPos.z, g_cameraPos.w).xyzx);
                r1.xyz = asuint((fxo_shader_fxo_precise_9312)).xyz;
            }
            else {
                r1.xy = asuint((max(asfloat(r1.ywyy), asfloat(r1.xzxx)))).xy;
                r0.w = asuint((max(asfloat(r1.yyyy), asfloat(r1.xxxx)))).w;
                precise float4 fxo_shader_fxo_precise_6932 = mad((-asfloat(r0.yyyy)), (0.001f).xxxx, float4(g_fogParams.m_scatterStartEnabled.x, g_fogParams.m_scatterStartEnabled.y, g_fogParams.m_scatterStartEnabled.z, g_fogParams.m_scatterStartEnabled.w).zzzz);
                r1.x = asuint((fxo_shader_fxo_precise_6932)).x;
                precise float4 fxo_shader_fxo_precise_7213 = saturate(asfloat(r1.xxxx) * float4(g_fogParams.m_scatterStartEnabled.x, g_fogParams.m_scatterStartEnabled.y, g_fogParams.m_scatterStartEnabled.z, g_fogParams.m_scatterStartEnabled.w).wwww);
                r1.x = asuint((fxo_shader_fxo_precise_7213)).x;
                precise float4 fxo_shader_fxo_precise_7484 = asfloat(r0.wwww) * asfloat(r1.xxxx);
                r0.w = asuint((fxo_shader_fxo_precise_7484)).w;
                r1.x = asuint((asfloat((float4(0.0f, 0.0f, 0.0f, 0.0f) != float4(g_fogParams.m_colorEdgeFog.x, g_fogParams.m_colorEdgeFog.y, g_fogParams.m_colorEdgeFog.z, g_fogParams.m_colorEdgeFog.w).wwww) ? 0xffffffffu : 0u))).x;
                r0.w = (r0.wwww & r1.xxxx).w;
                precise float4 fxo_shader_fxo_precise_7856 = asfloat(r0.xyzx) + (-float4(g_cameraPos.x, g_cameraPos.y, g_cameraPos.z, g_cameraPos.w).xyzx);
                r1.xyz = asuint((fxo_shader_fxo_precise_7856)).xyz;
            }
        }
        else {
            if (fxo_selection0 == true) {
                r1.xy = asuint((max(asfloat(r1.ywyy), asfloat(r1.xzxx)))).xy;
                r0.w = asuint((max(asfloat(r1.yyyy), asfloat(r1.xxxx)))).w;
                precise float4 fxo_shader_fxo_precise_7081 = mad((-asfloat(r0.yyyy)), (0.001f).xxxx, float4(g_fogParams.m_scatterStartEnabled.x, g_fogParams.m_scatterStartEnabled.y, g_fogParams.m_scatterStartEnabled.z, g_fogParams.m_scatterStartEnabled.w).zzzz);
                r1.x = asuint((fxo_shader_fxo_precise_7081)).x;
                precise float4 fxo_shader_fxo_precise_7361 = saturate(asfloat(r1.xxxx) * float4(g_fogParams.m_scatterStartEnabled.x, g_fogParams.m_scatterStartEnabled.y, g_fogParams.m_scatterStartEnabled.z, g_fogParams.m_scatterStartEnabled.w).wwww);
                r1.x = asuint((fxo_shader_fxo_precise_7361)).x;
                precise float4 fxo_shader_fxo_precise_7632 = asfloat(r0.wwww) * asfloat(r1.xxxx);
                r0.w = asuint((fxo_shader_fxo_precise_7632)).w;
                r1.x = asuint((asfloat((float4(0.0f, 0.0f, 0.0f, 0.0f) != float4(g_fogParams.m_colorEdgeFog.x, g_fogParams.m_colorEdgeFog.y, g_fogParams.m_colorEdgeFog.z, g_fogParams.m_colorEdgeFog.w).wwww) ? 0xffffffffu : 0u))).x;
                r0.w = (r0.wwww & r1.xxxx).w;
                precise float4 fxo_shader_fxo_precise_8004 = asfloat(r0.xyzx) + (-float4(g_cameraPos.x, g_cameraPos.y, g_cameraPos.z, g_cameraPos.w).xyzx);
                r1.xyz = asuint((fxo_shader_fxo_precise_8004)).xyz;
            }
            else {
                r1.xy = asuint((max(asfloat(r1.ywyy), asfloat(r1.xzxx)))).xy;
                r0.w = asuint((max(asfloat(r1.yyyy), asfloat(r1.xxxx)))).w;
                precise float4 fxo_shader_fxo_precise_4319 = mad((-asfloat(r0.yyyy)), (0.001f).xxxx, float4(g_fogParams.m_scatterStartEnabled.x, g_fogParams.m_scatterStartEnabled.y, g_fogParams.m_scatterStartEnabled.z, g_fogParams.m_scatterStartEnabled.w).zzzz);
                r1.x = asuint((fxo_shader_fxo_precise_4319)).x;
                precise float4 fxo_shader_fxo_precise_4599 = saturate(asfloat(r1.xxxx) * float4(g_fogParams.m_scatterStartEnabled.x, g_fogParams.m_scatterStartEnabled.y, g_fogParams.m_scatterStartEnabled.z, g_fogParams.m_scatterStartEnabled.w).wwww);
                r1.x = asuint((fxo_shader_fxo_precise_4599)).x;
                precise float4 fxo_shader_fxo_precise_4870 = asfloat(r0.wwww) * asfloat(r1.xxxx);
                r0.w = asuint((fxo_shader_fxo_precise_4870)).w;
                r1.x = asuint((asfloat((float4(0.0f, 0.0f, 0.0f, 0.0f) != float4(g_fogParams.m_colorEdgeFog.x, g_fogParams.m_colorEdgeFog.y, g_fogParams.m_colorEdgeFog.z, g_fogParams.m_colorEdgeFog.w).wwww) ? 0xffffffffu : 0u))).x;
                r0.w = (r0.wwww & r1.xxxx).w;
                precise float4 fxo_shader_fxo_precise_5238 = asfloat(r0.xyzx) + (-float4(g_cameraPos.x, g_cameraPos.y, g_cameraPos.z, g_cameraPos.w).xyzx);
                r1.xyz = asuint((fxo_shader_fxo_precise_5238)).xyz;
            }
        }
    }
    else {
        if (fxo_selection1 == true) {
            if (fxo_selection0 == true) {
                r1.xy = asuint((max(asfloat(r1.ywyy), asfloat(r1.xzxx)))).xy;
                r0.w = asuint((max(asfloat(r1.yyyy), asfloat(r1.xxxx)))).w;
                precise float4 fxo_shader_fxo_precise_7964 = mad((-asfloat(r0.yyyy)), (0.001f).xxxx, float4(g_fogParams.m_scatterStartEnabled.x, g_fogParams.m_scatterStartEnabled.y, g_fogParams.m_scatterStartEnabled.z, g_fogParams.m_scatterStartEnabled.w).zzzz);
                r1.x = asuint((fxo_shader_fxo_precise_7964)).x;
                precise float4 fxo_shader_fxo_precise_8245 = saturate(asfloat(r1.xxxx) * float4(g_fogParams.m_scatterStartEnabled.x, g_fogParams.m_scatterStartEnabled.y, g_fogParams.m_scatterStartEnabled.z, g_fogParams.m_scatterStartEnabled.w).wwww);
                r1.x = asuint((fxo_shader_fxo_precise_8245)).x;
                precise float4 fxo_shader_fxo_precise_8516 = asfloat(r0.wwww) * asfloat(r1.xxxx);
                r0.w = asuint((fxo_shader_fxo_precise_8516)).w;
                r1.x = asuint((asfloat((float4(0.0f, 0.0f, 0.0f, 0.0f) != float4(g_fogParams.m_colorEdgeFog.x, g_fogParams.m_colorEdgeFog.y, g_fogParams.m_colorEdgeFog.z, g_fogParams.m_colorEdgeFog.w).wwww) ? 0xffffffffu : 0u))).x;
                r0.w = (r0.wwww & r1.xxxx).w;
                precise float4 fxo_shader_fxo_precise_8888 = asfloat(r0.xyzx) + (-float4(g_cameraPos.x, g_cameraPos.y, g_cameraPos.z, g_cameraPos.w).xyzx);
                r1.xyz = asuint((fxo_shader_fxo_precise_8888)).xyz;
            }
            else {
                r1.xy = asuint((max(asfloat(r1.ywyy), asfloat(r1.xzxx)))).xy;
                r0.w = asuint((max(asfloat(r1.yyyy), asfloat(r1.xxxx)))).w;
                precise float4 fxo_shader_fxo_precise_6508 = mad((-asfloat(r0.yyyy)), (0.001f).xxxx, float4(g_fogParams.m_scatterStartEnabled.x, g_fogParams.m_scatterStartEnabled.y, g_fogParams.m_scatterStartEnabled.z, g_fogParams.m_scatterStartEnabled.w).zzzz);
                r1.x = asuint((fxo_shader_fxo_precise_6508)).x;
                precise float4 fxo_shader_fxo_precise_6789 = saturate(asfloat(r1.xxxx) * float4(g_fogParams.m_scatterStartEnabled.x, g_fogParams.m_scatterStartEnabled.y, g_fogParams.m_scatterStartEnabled.z, g_fogParams.m_scatterStartEnabled.w).wwww);
                r1.x = asuint((fxo_shader_fxo_precise_6789)).x;
                precise float4 fxo_shader_fxo_precise_7060 = asfloat(r0.wwww) * asfloat(r1.xxxx);
                r0.w = asuint((fxo_shader_fxo_precise_7060)).w;
                r1.x = asuint((asfloat((float4(0.0f, 0.0f, 0.0f, 0.0f) != float4(g_fogParams.m_colorEdgeFog.x, g_fogParams.m_colorEdgeFog.y, g_fogParams.m_colorEdgeFog.z, g_fogParams.m_colorEdgeFog.w).wwww) ? 0xffffffffu : 0u))).x;
                r0.w = (r0.wwww & r1.xxxx).w;
                precise float4 fxo_shader_fxo_precise_7432 = asfloat(r0.xyzx) + (-float4(g_cameraPos.x, g_cameraPos.y, g_cameraPos.z, g_cameraPos.w).xyzx);
                r1.xyz = asuint((fxo_shader_fxo_precise_7432)).xyz;
            }
        }
        else {
            if (fxo_selection0 == false) {
                r1.xy = asuint((max(asfloat(r1.ywyy), asfloat(r1.xzxx)))).xy;
                r0.w = asuint((max(asfloat(r1.yyyy), asfloat(r1.xxxx)))).w;
                precise float4 fxo_shader_fxo_precise_3895 = mad((-asfloat(r0.yyyy)), (0.001f).xxxx, float4(g_fogParams.m_scatterStartEnabled.x, g_fogParams.m_scatterStartEnabled.y, g_fogParams.m_scatterStartEnabled.z, g_fogParams.m_scatterStartEnabled.w).zzzz);
                r1.x = asuint((fxo_shader_fxo_precise_3895)).x;
                precise float4 fxo_shader_fxo_precise_4175 = saturate(asfloat(r1.xxxx) * float4(g_fogParams.m_scatterStartEnabled.x, g_fogParams.m_scatterStartEnabled.y, g_fogParams.m_scatterStartEnabled.z, g_fogParams.m_scatterStartEnabled.w).wwww);
                r1.x = asuint((fxo_shader_fxo_precise_4175)).x;
                precise float4 fxo_shader_fxo_precise_4446 = asfloat(r0.wwww) * asfloat(r1.xxxx);
                r0.w = asuint((fxo_shader_fxo_precise_4446)).w;
                r1.x = asuint((asfloat((float4(0.0f, 0.0f, 0.0f, 0.0f) != float4(g_fogParams.m_colorEdgeFog.x, g_fogParams.m_colorEdgeFog.y, g_fogParams.m_colorEdgeFog.z, g_fogParams.m_colorEdgeFog.w).wwww) ? 0xffffffffu : 0u))).x;
                r0.w = (r0.wwww & r1.xxxx).w;
                precise float4 fxo_shader_fxo_precise_4814 = asfloat(r0.xyzx) + (-float4(g_cameraPos.x, g_cameraPos.y, g_cameraPos.z, g_cameraPos.w).xyzx);
                r1.xyz = asuint((fxo_shader_fxo_precise_4814)).xyz;
            }
        }
    }
    o5.xyz = (asfloat(r0.xyzx)).xyz;
    r0.x = asuint((asfloat(((0.001f).xxxx < abs(asfloat(r1.yyyy))) ? 0xffffffffu : 0u))).x;
    r0.x = asuint((asuint(asfloat(r0.xxxx)) != 0u ? asfloat(r1.yyyy) : (0.001f).xxxx)).x;
    r0.y = asuint((dot(asfloat(r1.xyzx).xyz, asfloat(r1.xyzx).xyz).xxxx)).y;
    if (fxo_selection2 == true) {
        if (fxo_selection1 == true) {
            if (fxo_selection0 == true) {
                precise float4 fxo_shader_fxo_precise_9784 = asfloat(r0.xxxx) * float4(g_fogParams.m_densityHeightFalloffDistance.x, g_fogParams.m_densityHeightFalloffDistance.y, g_fogParams.m_densityHeightFalloffDistance.z, g_fogParams.m_densityHeightFalloffDistance.w).yyyy;
                r0.x = asuint((fxo_shader_fxo_precise_9784)).x;
            }
            else {
                precise float4 fxo_shader_fxo_precise_8328 = asfloat(r0.xxxx) * float4(g_fogParams.m_densityHeightFalloffDistance.x, g_fogParams.m_densityHeightFalloffDistance.y, g_fogParams.m_densityHeightFalloffDistance.z, g_fogParams.m_densityHeightFalloffDistance.w).yyyy;
                r0.x = asuint((fxo_shader_fxo_precise_8328)).x;
            }
        }
        else {
            if (fxo_selection0 == true) {
                precise float4 fxo_shader_fxo_precise_8476 = asfloat(r0.xxxx) * float4(g_fogParams.m_densityHeightFalloffDistance.x, g_fogParams.m_densityHeightFalloffDistance.y, g_fogParams.m_densityHeightFalloffDistance.z, g_fogParams.m_densityHeightFalloffDistance.w).yyyy;
                r0.x = asuint((fxo_shader_fxo_precise_8476)).x;
            }
            else {
                precise float4 fxo_shader_fxo_precise_5708 = asfloat(r0.xxxx) * float4(g_fogParams.m_densityHeightFalloffDistance.x, g_fogParams.m_densityHeightFalloffDistance.y, g_fogParams.m_densityHeightFalloffDistance.z, g_fogParams.m_densityHeightFalloffDistance.w).yyyy;
                r0.x = asuint((fxo_shader_fxo_precise_5708)).x;
            }
        }
    }
    else {
        if (fxo_selection1 == true) {
            if (fxo_selection0 == true) {
                precise float4 fxo_shader_fxo_precise_9360 = asfloat(r0.xxxx) * float4(g_fogParams.m_densityHeightFalloffDistance.x, g_fogParams.m_densityHeightFalloffDistance.y, g_fogParams.m_densityHeightFalloffDistance.z, g_fogParams.m_densityHeightFalloffDistance.w).yyyy;
                r0.x = asuint((fxo_shader_fxo_precise_9360)).x;
            }
            else {
                precise float4 fxo_shader_fxo_precise_7904 = asfloat(r0.xxxx) * float4(g_fogParams.m_densityHeightFalloffDistance.x, g_fogParams.m_densityHeightFalloffDistance.y, g_fogParams.m_densityHeightFalloffDistance.z, g_fogParams.m_densityHeightFalloffDistance.w).yyyy;
                r0.x = asuint((fxo_shader_fxo_precise_7904)).x;
            }
        }
        else {
            if (fxo_selection0 == true) {
                precise float4 fxo_shader_fxo_precise_8052 = asfloat(r0.xxxx) * float4(g_fogParams.m_densityHeightFalloffDistance.x, g_fogParams.m_densityHeightFalloffDistance.y, g_fogParams.m_densityHeightFalloffDistance.z, g_fogParams.m_densityHeightFalloffDistance.w).yyyy;
                r0.x = asuint((fxo_shader_fxo_precise_8052)).x;
            }
            else {
                precise float4 fxo_shader_fxo_precise_5284 = asfloat(r0.xxxx) * float4(g_fogParams.m_densityHeightFalloffDistance.x, g_fogParams.m_densityHeightFalloffDistance.y, g_fogParams.m_densityHeightFalloffDistance.z, g_fogParams.m_densityHeightFalloffDistance.w).yyyy;
                r0.x = asuint((fxo_shader_fxo_precise_5284)).x;
            }
        }
    }
    r0.z = asuint((exp2((-asfloat(r0.xxxx))))).z;
    if (fxo_selection2 == true) {
        if (fxo_selection1 == true) {
            if (fxo_selection0 == true) {
                precise float4 fxo_shader_fxo_precise_10131 = (-asfloat(r0.zzzz)) + (1.0f).xxxx;
                r0.z = asuint((fxo_shader_fxo_precise_10131)).z;
                precise float4 fxo_shader_fxo_precise_10249 = asfloat(r0.zzzz) * float4(g_fogParamsView.x, g_fogParamsView.y, g_fogParamsView.z, g_fogParamsView.w).xxxx;
                r0.z = asuint((fxo_shader_fxo_precise_10249)).z;
                precise float4 fxo_shader_fxo_precise_10440 = asfloat(r0.zzzz) / asfloat(r0.xxxx);
                r0.x = asuint((fxo_shader_fxo_precise_10440)).x;
            }
            else {
                precise float4 fxo_shader_fxo_precise_8675 = (-asfloat(r0.zzzz)) + (1.0f).xxxx;
                r0.z = asuint((fxo_shader_fxo_precise_8675)).z;
                precise float4 fxo_shader_fxo_precise_8791 = asfloat(r0.zzzz) * float4(g_fogParamsView.x, g_fogParamsView.y, g_fogParamsView.z, g_fogParamsView.w).xxxx;
                r0.z = asuint((fxo_shader_fxo_precise_8791)).z;
                precise float4 fxo_shader_fxo_precise_8980 = asfloat(r0.zzzz) / asfloat(r0.xxxx);
                r0.x = asuint((fxo_shader_fxo_precise_8980)).x;
            }
        }
        else {
            if (fxo_selection0 == true) {
                precise float4 fxo_shader_fxo_precise_8823 = (-asfloat(r0.zzzz)) + (1.0f).xxxx;
                r0.z = asuint((fxo_shader_fxo_precise_8823)).z;
                precise float4 fxo_shader_fxo_precise_8939 = asfloat(r0.zzzz) * float4(g_fogParamsView.x, g_fogParamsView.y, g_fogParamsView.z, g_fogParamsView.w).xxxx;
                r0.z = asuint((fxo_shader_fxo_precise_8939)).z;
                precise float4 fxo_shader_fxo_precise_9128 = asfloat(r0.zzzz) / asfloat(r0.xxxx);
                r0.x = asuint((fxo_shader_fxo_precise_9128)).x;
            }
            else {
                precise float4 fxo_shader_fxo_precise_6055 = (-asfloat(r0.zzzz)) + (1.0f).xxxx;
                r0.z = asuint((fxo_shader_fxo_precise_6055)).z;
                precise float4 fxo_shader_fxo_precise_6170 = asfloat(r0.zzzz) * float4(g_fogParamsView.x, g_fogParamsView.y, g_fogParamsView.z, g_fogParamsView.w).xxxx;
                r0.z = asuint((fxo_shader_fxo_precise_6170)).z;
                precise float4 fxo_shader_fxo_precise_6359 = asfloat(r0.zzzz) / asfloat(r0.xxxx);
                r0.x = asuint((fxo_shader_fxo_precise_6359)).x;
            }
        }
    }
    else {
        if (fxo_selection1 == true) {
            if (fxo_selection0 == true) {
                precise float4 fxo_shader_fxo_precise_9707 = (-asfloat(r0.zzzz)) + (1.0f).xxxx;
                r0.z = asuint((fxo_shader_fxo_precise_9707)).z;
                precise float4 fxo_shader_fxo_precise_9823 = asfloat(r0.zzzz) * float4(g_fogParamsView.x, g_fogParamsView.y, g_fogParamsView.z, g_fogParamsView.w).xxxx;
                r0.z = asuint((fxo_shader_fxo_precise_9823)).z;
                precise float4 fxo_shader_fxo_precise_10012 = asfloat(r0.zzzz) / asfloat(r0.xxxx);
                r0.x = asuint((fxo_shader_fxo_precise_10012)).x;
            }
            else {
                precise float4 fxo_shader_fxo_precise_8251 = (-asfloat(r0.zzzz)) + (1.0f).xxxx;
                r0.z = asuint((fxo_shader_fxo_precise_8251)).z;
                precise float4 fxo_shader_fxo_precise_8367 = asfloat(r0.zzzz) * float4(g_fogParamsView.x, g_fogParamsView.y, g_fogParamsView.z, g_fogParamsView.w).xxxx;
                r0.z = asuint((fxo_shader_fxo_precise_8367)).z;
                precise float4 fxo_shader_fxo_precise_8556 = asfloat(r0.zzzz) / asfloat(r0.xxxx);
                r0.x = asuint((fxo_shader_fxo_precise_8556)).x;
            }
        }
        else {
            if (fxo_selection0 == true) {
                precise float4 fxo_shader_fxo_precise_8399 = (-asfloat(r0.zzzz)) + (1.0f).xxxx;
                r0.z = asuint((fxo_shader_fxo_precise_8399)).z;
                precise float4 fxo_shader_fxo_precise_8515 = asfloat(r0.zzzz) * float4(g_fogParamsView.x, g_fogParamsView.y, g_fogParamsView.z, g_fogParamsView.w).xxxx;
                r0.z = asuint((fxo_shader_fxo_precise_8515)).z;
                precise float4 fxo_shader_fxo_precise_8704 = asfloat(r0.zzzz) / asfloat(r0.xxxx);
                r0.x = asuint((fxo_shader_fxo_precise_8704)).x;
            }
            else {
                precise float4 fxo_shader_fxo_precise_5631 = (-asfloat(r0.zzzz)) + (1.0f).xxxx;
                r0.z = asuint((fxo_shader_fxo_precise_5631)).z;
                precise float4 fxo_shader_fxo_precise_5746 = asfloat(r0.zzzz) * float4(g_fogParamsView.x, g_fogParamsView.y, g_fogParamsView.z, g_fogParamsView.w).xxxx;
                r0.z = asuint((fxo_shader_fxo_precise_5746)).z;
                precise float4 fxo_shader_fxo_precise_5935 = asfloat(r0.zzzz) / asfloat(r0.xxxx);
                r0.x = asuint((fxo_shader_fxo_precise_5935)).x;
            }
        }
    }
    r0.z = asuint((rsqrt(asfloat(r0.yyyy)))).z;
    if (fxo_selection2 == true) {
        if (fxo_selection1 == true) {
            if (fxo_selection0 == true) {
                precise float4 fxo_shader_fxo_precise_10608 = mad(asfloat(r0.yyyy), asfloat(r0.zzzz), (-float4(g_fogParams.m_densityHeightFalloffDistance.x, g_fogParams.m_densityHeightFalloffDistance.y, g_fogParams.m_densityHeightFalloffDistance.z, g_fogParams.m_densityHeightFalloffDistance.w).zzzz));
                r0.y = asuint((fxo_shader_fxo_precise_10608)).y;
            }
            else {
                precise float4 fxo_shader_fxo_precise_9146 = mad(asfloat(r0.yyyy), asfloat(r0.zzzz), (-float4(g_fogParams.m_densityHeightFalloffDistance.x, g_fogParams.m_densityHeightFalloffDistance.y, g_fogParams.m_densityHeightFalloffDistance.z, g_fogParams.m_densityHeightFalloffDistance.w).zzzz));
                r0.y = asuint((fxo_shader_fxo_precise_9146)).y;
            }
        }
        else {
            if (fxo_selection0 == true) {
                precise float4 fxo_shader_fxo_precise_9294 = mad(asfloat(r0.yyyy), asfloat(r0.zzzz), (-float4(g_fogParams.m_densityHeightFalloffDistance.x, g_fogParams.m_densityHeightFalloffDistance.y, g_fogParams.m_densityHeightFalloffDistance.z, g_fogParams.m_densityHeightFalloffDistance.w).zzzz));
                r0.y = asuint((fxo_shader_fxo_precise_9294)).y;
            }
            else {
                precise float4 fxo_shader_fxo_precise_6525 = mad(asfloat(r0.yyyy), asfloat(r0.zzzz), (-float4(g_fogParams.m_densityHeightFalloffDistance.x, g_fogParams.m_densityHeightFalloffDistance.y, g_fogParams.m_densityHeightFalloffDistance.z, g_fogParams.m_densityHeightFalloffDistance.w).zzzz));
                r0.y = asuint((fxo_shader_fxo_precise_6525)).y;
            }
        }
    }
    else {
        if (fxo_selection1 == true) {
            if (fxo_selection0 == true) {
                precise float4 fxo_shader_fxo_precise_10180 = mad(asfloat(r0.yyyy), asfloat(r0.zzzz), (-float4(g_fogParams.m_densityHeightFalloffDistance.x, g_fogParams.m_densityHeightFalloffDistance.y, g_fogParams.m_densityHeightFalloffDistance.z, g_fogParams.m_densityHeightFalloffDistance.w).zzzz));
                r0.y = asuint((fxo_shader_fxo_precise_10180)).y;
            }
            else {
                precise float4 fxo_shader_fxo_precise_8722 = mad(asfloat(r0.yyyy), asfloat(r0.zzzz), (-float4(g_fogParams.m_densityHeightFalloffDistance.x, g_fogParams.m_densityHeightFalloffDistance.y, g_fogParams.m_densityHeightFalloffDistance.z, g_fogParams.m_densityHeightFalloffDistance.w).zzzz));
                r0.y = asuint((fxo_shader_fxo_precise_8722)).y;
            }
        }
        else {
            if (fxo_selection0 == true) {
                precise float4 fxo_shader_fxo_precise_8870 = mad(asfloat(r0.yyyy), asfloat(r0.zzzz), (-float4(g_fogParams.m_densityHeightFalloffDistance.x, g_fogParams.m_densityHeightFalloffDistance.y, g_fogParams.m_densityHeightFalloffDistance.z, g_fogParams.m_densityHeightFalloffDistance.w).zzzz));
                r0.y = asuint((fxo_shader_fxo_precise_8870)).y;
            }
            else {
                precise float4 fxo_shader_fxo_precise_6101 = mad(asfloat(r0.yyyy), asfloat(r0.zzzz), (-float4(g_fogParams.m_densityHeightFalloffDistance.x, g_fogParams.m_densityHeightFalloffDistance.y, g_fogParams.m_densityHeightFalloffDistance.z, g_fogParams.m_densityHeightFalloffDistance.w).zzzz));
                r0.y = asuint((fxo_shader_fxo_precise_6101)).y;
            }
        }
    }
    r0.y = asuint((max(asfloat(r0.yyyy), (0.0f).xxxx))).y;
    if (fxo_selection2 == true) {
        if (fxo_selection1 == true) {
            if (fxo_selection0 == true) {
                precise float4 fxo_shader_fxo_precise_10991 = asfloat(r0.yyyy) * asfloat(r0.xxxx);
                r0.x = asuint((fxo_shader_fxo_precise_10991)).x;
            }
            else {
                precise float4 fxo_shader_fxo_precise_9527 = asfloat(r0.yyyy) * asfloat(r0.xxxx);
                r0.x = asuint((fxo_shader_fxo_precise_9527)).x;
            }
        }
        else {
            if (fxo_selection0 == true) {
                precise float4 fxo_shader_fxo_precise_9675 = asfloat(r0.yyyy) * asfloat(r0.xxxx);
                r0.x = asuint((fxo_shader_fxo_precise_9675)).x;
            }
            else {
                precise float4 fxo_shader_fxo_precise_6905 = asfloat(r0.yyyy) * asfloat(r0.xxxx);
                r0.x = asuint((fxo_shader_fxo_precise_6905)).x;
            }
        }
    }
    else {
        if (fxo_selection1 == true) {
            if (fxo_selection0 == true) {
                precise float4 fxo_shader_fxo_precise_10563 = asfloat(r0.yyyy) * asfloat(r0.xxxx);
                r0.x = asuint((fxo_shader_fxo_precise_10563)).x;
            }
            else {
                precise float4 fxo_shader_fxo_precise_9103 = asfloat(r0.yyyy) * asfloat(r0.xxxx);
                r0.x = asuint((fxo_shader_fxo_precise_9103)).x;
            }
        }
        else {
            if (fxo_selection0 == true) {
                precise float4 fxo_shader_fxo_precise_9251 = asfloat(r0.yyyy) * asfloat(r0.xxxx);
                r0.x = asuint((fxo_shader_fxo_precise_9251)).x;
            }
            else {
                precise float4 fxo_shader_fxo_precise_6481 = asfloat(r0.yyyy) * asfloat(r0.xxxx);
                r0.x = asuint((fxo_shader_fxo_precise_6481)).x;
            }
        }
    }
    r0.x = asuint((exp2((-asfloat(r0.xxxx))))).x;
    r0.x = asuint((min(asfloat(r0.xxxx), (1.0f).xxxx))).x;
    if (fxo_selection2 == true) {
        if (fxo_selection1 == true) {
            if (fxo_selection0 == true) {
                precise float4 fxo_shader_fxo_precise_11220 = (-asfloat(r0.xxxx)) + (1.0f).xxxx;
                r0.x = asuint((fxo_shader_fxo_precise_11220)).x;
                precise float4 fxo_shader_fxo_precise_11338 = (-asfloat(r0.xxxx)) + (1.0f).xxxx;
                r0.y = asuint((fxo_shader_fxo_precise_11338)).y;
                precise float4 fxo_shader_fxo_precise_11456 = mad(asfloat(r0.wwww), asfloat(r0.yyyy), asfloat(r0.xxxx));
                r0.x = asuint((fxo_shader_fxo_precise_11456)).x;
                precise float4 fxo_shader_fxo_precise_11598 = asfloat(r0.xxxx) * float4(g_fogParams.m_colorEdgeFog.x, g_fogParams.m_colorEdgeFog.y, g_fogParams.m_colorEdgeFog.z, g_fogParams.m_colorEdgeFog.w).xxyz;
                r0.yzw = asuint((fxo_shader_fxo_precise_11598)).yzw;
                precise float4 fxo_shader_fxo_precise_11837 = mad((-asfloat(r0.xxxx)), float4(g_fogParams.m_scatterStartEnabled.x, g_fogParams.m_scatterStartEnabled.y, g_fogParams.m_scatterStartEnabled.z, g_fogParams.m_scatterStartEnabled.w).yyyy, (1.0f).xxxx);
                r1.w = asuint((fxo_shader_fxo_precise_11837)).w;
                precise float4 fxo_shader_fxo_precise_12120 = asfloat(r0.yzwy) * float4(g_fogParams.m_scatterStartEnabled.x, g_fogParams.m_scatterStartEnabled.y, g_fogParams.m_scatterStartEnabled.z, g_fogParams.m_scatterStartEnabled.w).yyyy;
                r1.xyz = asuint((fxo_shader_fxo_precise_12120)).xyz;
                precise float4 fxo_shader_fxo_precise_12387 = mad(asfloat(r1.xyzx), float4(g_localFogForwardParams.x, g_localFogForwardParams.y, g_localFogForwardParams.z, g_localFogForwardParams.w).wwww, float4(g_localFogForwardParams.x, g_localFogForwardParams.y, g_localFogForwardParams.z, g_localFogForwardParams.w).xyzx);
                r0.xyz = asuint((fxo_shader_fxo_precise_12387)).xyz;
                precise float4 fxo_shader_fxo_precise_12739 = asfloat(r1.wwww) * float4(g_localFogForwardParams.x, g_localFogForwardParams.y, g_localFogForwardParams.z, g_localFogForwardParams.w).wwww;
                r0.w = asuint((fxo_shader_fxo_precise_12739)).w;
            }
            else {
                precise float4 fxo_shader_fxo_precise_9754 = (-asfloat(r0.xxxx)) + (1.0f).xxxx;
                r0.x = asuint((fxo_shader_fxo_precise_9754)).x;
                precise float4 fxo_shader_fxo_precise_9870 = (-asfloat(r0.xxxx)) + (1.0f).xxxx;
                r0.y = asuint((fxo_shader_fxo_precise_9870)).y;
                precise float4 fxo_shader_fxo_precise_9986 = mad(asfloat(r0.wwww), asfloat(r0.yyyy), asfloat(r0.xxxx));
                r0.x = asuint((fxo_shader_fxo_precise_9986)).x;
                precise float4 fxo_shader_fxo_precise_10126 = asfloat(r0.xxxx) * float4(g_fogParams.m_colorEdgeFog.x, g_fogParams.m_colorEdgeFog.y, g_fogParams.m_colorEdgeFog.z, g_fogParams.m_colorEdgeFog.w).xxyz;
                r0.yzw = asuint((fxo_shader_fxo_precise_10126)).yzw;
                precise float4 fxo_shader_fxo_precise_10365 = mad((-asfloat(r0.xxxx)), float4(g_fogParams.m_scatterStartEnabled.x, g_fogParams.m_scatterStartEnabled.y, g_fogParams.m_scatterStartEnabled.z, g_fogParams.m_scatterStartEnabled.w).yyyy, (1.0f).xxxx);
                r1.w = asuint((fxo_shader_fxo_precise_10365)).w;
                precise float4 fxo_shader_fxo_precise_10648 = asfloat(r0.yzwy) * float4(g_fogParams.m_scatterStartEnabled.x, g_fogParams.m_scatterStartEnabled.y, g_fogParams.m_scatterStartEnabled.z, g_fogParams.m_scatterStartEnabled.w).yyyy;
                r1.xyz = asuint((fxo_shader_fxo_precise_10648)).xyz;
                precise float4 fxo_shader_fxo_precise_10915 = mad(asfloat(r1.xyzx), float4(g_localFogForwardParams.x, g_localFogForwardParams.y, g_localFogForwardParams.z, g_localFogForwardParams.w).wwww, float4(g_localFogForwardParams.x, g_localFogForwardParams.y, g_localFogForwardParams.z, g_localFogForwardParams.w).xyzx);
                r0.xyz = asuint((fxo_shader_fxo_precise_10915)).xyz;
                precise float4 fxo_shader_fxo_precise_11267 = asfloat(r1.wwww) * float4(g_localFogForwardParams.x, g_localFogForwardParams.y, g_localFogForwardParams.z, g_localFogForwardParams.w).wwww;
                r0.w = asuint((fxo_shader_fxo_precise_11267)).w;
            }
        }
        else {
            if (fxo_selection0 == true) {
                precise float4 fxo_shader_fxo_precise_9902 = (-asfloat(r0.xxxx)) + (1.0f).xxxx;
                r0.x = asuint((fxo_shader_fxo_precise_9902)).x;
                precise float4 fxo_shader_fxo_precise_10018 = (-asfloat(r0.xxxx)) + (1.0f).xxxx;
                r0.y = asuint((fxo_shader_fxo_precise_10018)).y;
                precise float4 fxo_shader_fxo_precise_10136 = mad(asfloat(r0.wwww), asfloat(r0.yyyy), asfloat(r0.xxxx));
                r0.x = asuint((fxo_shader_fxo_precise_10136)).x;
                precise float4 fxo_shader_fxo_precise_10278 = asfloat(r0.xxxx) * float4(g_fogParams.m_colorEdgeFog.x, g_fogParams.m_colorEdgeFog.y, g_fogParams.m_colorEdgeFog.z, g_fogParams.m_colorEdgeFog.w).xxyz;
                r0.yzw = asuint((fxo_shader_fxo_precise_10278)).yzw;
                precise float4 fxo_shader_fxo_precise_10517 = mad((-asfloat(r0.xxxx)), float4(g_fogParams.m_scatterStartEnabled.x, g_fogParams.m_scatterStartEnabled.y, g_fogParams.m_scatterStartEnabled.z, g_fogParams.m_scatterStartEnabled.w).yyyy, (1.0f).xxxx);
                r1.w = asuint((fxo_shader_fxo_precise_10517)).w;
                precise float4 fxo_shader_fxo_precise_10800 = asfloat(r0.yzwy) * float4(g_fogParams.m_scatterStartEnabled.x, g_fogParams.m_scatterStartEnabled.y, g_fogParams.m_scatterStartEnabled.z, g_fogParams.m_scatterStartEnabled.w).yyyy;
                r1.xyz = asuint((fxo_shader_fxo_precise_10800)).xyz;
                precise float4 fxo_shader_fxo_precise_11067 = mad(asfloat(r1.xyzx), float4(g_localFogForwardParams.x, g_localFogForwardParams.y, g_localFogForwardParams.z, g_localFogForwardParams.w).wwww, float4(g_localFogForwardParams.x, g_localFogForwardParams.y, g_localFogForwardParams.z, g_localFogForwardParams.w).xyzx);
                r0.xyz = asuint((fxo_shader_fxo_precise_11067)).xyz;
                precise float4 fxo_shader_fxo_precise_11419 = asfloat(r1.wwww) * float4(g_localFogForwardParams.x, g_localFogForwardParams.y, g_localFogForwardParams.z, g_localFogForwardParams.w).wwww;
                r0.w = asuint((fxo_shader_fxo_precise_11419)).w;
            }
            else {
                precise float4 fxo_shader_fxo_precise_7131 = (-asfloat(r0.xxxx)) + (1.0f).xxxx;
                r0.x = asuint((fxo_shader_fxo_precise_7131)).x;
                precise float4 fxo_shader_fxo_precise_7247 = (-asfloat(r0.xxxx)) + (1.0f).xxxx;
                r0.y = asuint((fxo_shader_fxo_precise_7247)).y;
                precise float4 fxo_shader_fxo_precise_7363 = mad(asfloat(r0.wwww), asfloat(r0.yyyy), asfloat(r0.xxxx));
                r0.x = asuint((fxo_shader_fxo_precise_7363)).x;
                precise float4 fxo_shader_fxo_precise_7503 = asfloat(r0.xxxx) * float4(g_fogParams.m_colorEdgeFog.x, g_fogParams.m_colorEdgeFog.y, g_fogParams.m_colorEdgeFog.z, g_fogParams.m_colorEdgeFog.w).xxyz;
                r0.yzw = asuint((fxo_shader_fxo_precise_7503)).yzw;
                precise float4 fxo_shader_fxo_precise_7740 = mad((-asfloat(r0.xxxx)), float4(g_fogParams.m_scatterStartEnabled.x, g_fogParams.m_scatterStartEnabled.y, g_fogParams.m_scatterStartEnabled.z, g_fogParams.m_scatterStartEnabled.w).yyyy, (1.0f).xxxx);
                r1.w = asuint((fxo_shader_fxo_precise_7740)).w;
                precise float4 fxo_shader_fxo_precise_8021 = asfloat(r0.yzwy) * float4(g_fogParams.m_scatterStartEnabled.x, g_fogParams.m_scatterStartEnabled.y, g_fogParams.m_scatterStartEnabled.z, g_fogParams.m_scatterStartEnabled.w).yyyy;
                r1.xyz = asuint((fxo_shader_fxo_precise_8021)).xyz;
                precise float4 fxo_shader_fxo_precise_8286 = mad(asfloat(r1.xyzx), float4(g_localFogForwardParams.x, g_localFogForwardParams.y, g_localFogForwardParams.z, g_localFogForwardParams.w).wwww, float4(g_localFogForwardParams.x, g_localFogForwardParams.y, g_localFogForwardParams.z, g_localFogForwardParams.w).xyzx);
                r0.xyz = asuint((fxo_shader_fxo_precise_8286)).xyz;
                precise float4 fxo_shader_fxo_precise_8636 = asfloat(r1.wwww) * float4(g_localFogForwardParams.x, g_localFogForwardParams.y, g_localFogForwardParams.z, g_localFogForwardParams.w).wwww;
                r0.w = asuint((fxo_shader_fxo_precise_8636)).w;
            }
        }
    }
    else {
        if (fxo_selection1 == true) {
            if (fxo_selection0 == true) {
                precise float4 fxo_shader_fxo_precise_10792 = (-asfloat(r0.xxxx)) + (1.0f).xxxx;
                r0.x = asuint((fxo_shader_fxo_precise_10792)).x;
                precise float4 fxo_shader_fxo_precise_10910 = (-asfloat(r0.xxxx)) + (1.0f).xxxx;
                r0.y = asuint((fxo_shader_fxo_precise_10910)).y;
                precise float4 fxo_shader_fxo_precise_11028 = mad(asfloat(r0.wwww), asfloat(r0.yyyy), asfloat(r0.xxxx));
                r0.x = asuint((fxo_shader_fxo_precise_11028)).x;
                precise float4 fxo_shader_fxo_precise_11170 = asfloat(r0.xxxx) * float4(g_fogParams.m_colorEdgeFog.x, g_fogParams.m_colorEdgeFog.y, g_fogParams.m_colorEdgeFog.z, g_fogParams.m_colorEdgeFog.w).xxyz;
                r0.yzw = asuint((fxo_shader_fxo_precise_11170)).yzw;
                precise float4 fxo_shader_fxo_precise_11409 = mad((-asfloat(r0.xxxx)), float4(g_fogParams.m_scatterStartEnabled.x, g_fogParams.m_scatterStartEnabled.y, g_fogParams.m_scatterStartEnabled.z, g_fogParams.m_scatterStartEnabled.w).yyyy, (1.0f).xxxx);
                r1.w = asuint((fxo_shader_fxo_precise_11409)).w;
                precise float4 fxo_shader_fxo_precise_11692 = asfloat(r0.yzwy) * float4(g_fogParams.m_scatterStartEnabled.x, g_fogParams.m_scatterStartEnabled.y, g_fogParams.m_scatterStartEnabled.z, g_fogParams.m_scatterStartEnabled.w).yyyy;
                r1.xyz = asuint((fxo_shader_fxo_precise_11692)).xyz;
                precise float4 fxo_shader_fxo_precise_11959 = mad(asfloat(r1.xyzx), float4(g_localFogForwardParams.x, g_localFogForwardParams.y, g_localFogForwardParams.z, g_localFogForwardParams.w).wwww, float4(g_localFogForwardParams.x, g_localFogForwardParams.y, g_localFogForwardParams.z, g_localFogForwardParams.w).xyzx);
                r0.xyz = asuint((fxo_shader_fxo_precise_11959)).xyz;
                precise float4 fxo_shader_fxo_precise_12311 = asfloat(r1.wwww) * float4(g_localFogForwardParams.x, g_localFogForwardParams.y, g_localFogForwardParams.z, g_localFogForwardParams.w).wwww;
                r0.w = asuint((fxo_shader_fxo_precise_12311)).w;
            }
            else {
                precise float4 fxo_shader_fxo_precise_9330 = (-asfloat(r0.xxxx)) + (1.0f).xxxx;
                r0.x = asuint((fxo_shader_fxo_precise_9330)).x;
                precise float4 fxo_shader_fxo_precise_9446 = (-asfloat(r0.xxxx)) + (1.0f).xxxx;
                r0.y = asuint((fxo_shader_fxo_precise_9446)).y;
                precise float4 fxo_shader_fxo_precise_9562 = mad(asfloat(r0.wwww), asfloat(r0.yyyy), asfloat(r0.xxxx));
                r0.x = asuint((fxo_shader_fxo_precise_9562)).x;
                precise float4 fxo_shader_fxo_precise_9702 = asfloat(r0.xxxx) * float4(g_fogParams.m_colorEdgeFog.x, g_fogParams.m_colorEdgeFog.y, g_fogParams.m_colorEdgeFog.z, g_fogParams.m_colorEdgeFog.w).xxyz;
                r0.yzw = asuint((fxo_shader_fxo_precise_9702)).yzw;
                precise float4 fxo_shader_fxo_precise_9939 = mad((-asfloat(r0.xxxx)), float4(g_fogParams.m_scatterStartEnabled.x, g_fogParams.m_scatterStartEnabled.y, g_fogParams.m_scatterStartEnabled.z, g_fogParams.m_scatterStartEnabled.w).yyyy, (1.0f).xxxx);
                r1.w = asuint((fxo_shader_fxo_precise_9939)).w;
                precise float4 fxo_shader_fxo_precise_10220 = asfloat(r0.yzwy) * float4(g_fogParams.m_scatterStartEnabled.x, g_fogParams.m_scatterStartEnabled.y, g_fogParams.m_scatterStartEnabled.z, g_fogParams.m_scatterStartEnabled.w).yyyy;
                r1.xyz = asuint((fxo_shader_fxo_precise_10220)).xyz;
                precise float4 fxo_shader_fxo_precise_10487 = mad(asfloat(r1.xyzx), float4(g_localFogForwardParams.x, g_localFogForwardParams.y, g_localFogForwardParams.z, g_localFogForwardParams.w).wwww, float4(g_localFogForwardParams.x, g_localFogForwardParams.y, g_localFogForwardParams.z, g_localFogForwardParams.w).xyzx);
                r0.xyz = asuint((fxo_shader_fxo_precise_10487)).xyz;
                precise float4 fxo_shader_fxo_precise_10839 = asfloat(r1.wwww) * float4(g_localFogForwardParams.x, g_localFogForwardParams.y, g_localFogForwardParams.z, g_localFogForwardParams.w).wwww;
                r0.w = asuint((fxo_shader_fxo_precise_10839)).w;
            }
        }
        else {
            if (fxo_selection0 == true) {
                precise float4 fxo_shader_fxo_precise_9478 = (-asfloat(r0.xxxx)) + (1.0f).xxxx;
                r0.x = asuint((fxo_shader_fxo_precise_9478)).x;
                precise float4 fxo_shader_fxo_precise_9594 = (-asfloat(r0.xxxx)) + (1.0f).xxxx;
                r0.y = asuint((fxo_shader_fxo_precise_9594)).y;
                precise float4 fxo_shader_fxo_precise_9710 = mad(asfloat(r0.wwww), asfloat(r0.yyyy), asfloat(r0.xxxx));
                r0.x = asuint((fxo_shader_fxo_precise_9710)).x;
                precise float4 fxo_shader_fxo_precise_9850 = asfloat(r0.xxxx) * float4(g_fogParams.m_colorEdgeFog.x, g_fogParams.m_colorEdgeFog.y, g_fogParams.m_colorEdgeFog.z, g_fogParams.m_colorEdgeFog.w).xxyz;
                r0.yzw = asuint((fxo_shader_fxo_precise_9850)).yzw;
                precise float4 fxo_shader_fxo_precise_10087 = mad((-asfloat(r0.xxxx)), float4(g_fogParams.m_scatterStartEnabled.x, g_fogParams.m_scatterStartEnabled.y, g_fogParams.m_scatterStartEnabled.z, g_fogParams.m_scatterStartEnabled.w).yyyy, (1.0f).xxxx);
                r1.w = asuint((fxo_shader_fxo_precise_10087)).w;
                precise float4 fxo_shader_fxo_precise_10370 = asfloat(r0.yzwy) * float4(g_fogParams.m_scatterStartEnabled.x, g_fogParams.m_scatterStartEnabled.y, g_fogParams.m_scatterStartEnabled.z, g_fogParams.m_scatterStartEnabled.w).yyyy;
                r1.xyz = asuint((fxo_shader_fxo_precise_10370)).xyz;
                precise float4 fxo_shader_fxo_precise_10637 = mad(asfloat(r1.xyzx), float4(g_localFogForwardParams.x, g_localFogForwardParams.y, g_localFogForwardParams.z, g_localFogForwardParams.w).wwww, float4(g_localFogForwardParams.x, g_localFogForwardParams.y, g_localFogForwardParams.z, g_localFogForwardParams.w).xyzx);
                r0.xyz = asuint((fxo_shader_fxo_precise_10637)).xyz;
                precise float4 fxo_shader_fxo_precise_10989 = asfloat(r1.wwww) * float4(g_localFogForwardParams.x, g_localFogForwardParams.y, g_localFogForwardParams.z, g_localFogForwardParams.w).wwww;
                r0.w = asuint((fxo_shader_fxo_precise_10989)).w;
            }
            else {
                precise float4 fxo_shader_fxo_precise_6707 = (-asfloat(r0.xxxx)) + (1.0f).xxxx;
                r0.x = asuint((fxo_shader_fxo_precise_6707)).x;
                precise float4 fxo_shader_fxo_precise_6823 = (-asfloat(r0.xxxx)) + (1.0f).xxxx;
                r0.y = asuint((fxo_shader_fxo_precise_6823)).y;
                precise float4 fxo_shader_fxo_precise_6939 = mad(asfloat(r0.wwww), asfloat(r0.yyyy), asfloat(r0.xxxx));
                r0.x = asuint((fxo_shader_fxo_precise_6939)).x;
                precise float4 fxo_shader_fxo_precise_7079 = asfloat(r0.xxxx) * float4(g_fogParams.m_colorEdgeFog.x, g_fogParams.m_colorEdgeFog.y, g_fogParams.m_colorEdgeFog.z, g_fogParams.m_colorEdgeFog.w).xxyz;
                r0.yzw = asuint((fxo_shader_fxo_precise_7079)).yzw;
                precise float4 fxo_shader_fxo_precise_7316 = mad((-asfloat(r0.xxxx)), float4(g_fogParams.m_scatterStartEnabled.x, g_fogParams.m_scatterStartEnabled.y, g_fogParams.m_scatterStartEnabled.z, g_fogParams.m_scatterStartEnabled.w).yyyy, (1.0f).xxxx);
                r1.w = asuint((fxo_shader_fxo_precise_7316)).w;
                precise float4 fxo_shader_fxo_precise_7597 = asfloat(r0.yzwy) * float4(g_fogParams.m_scatterStartEnabled.x, g_fogParams.m_scatterStartEnabled.y, g_fogParams.m_scatterStartEnabled.z, g_fogParams.m_scatterStartEnabled.w).yyyy;
                r1.xyz = asuint((fxo_shader_fxo_precise_7597)).xyz;
                precise float4 fxo_shader_fxo_precise_7862 = mad(asfloat(r1.xyzx), float4(g_localFogForwardParams.x, g_localFogForwardParams.y, g_localFogForwardParams.z, g_localFogForwardParams.w).wwww, float4(g_localFogForwardParams.x, g_localFogForwardParams.y, g_localFogForwardParams.z, g_localFogForwardParams.w).xyzx);
                r0.xyz = asuint((fxo_shader_fxo_precise_7862)).xyz;
                precise float4 fxo_shader_fxo_precise_8212 = asfloat(r1.wwww) * float4(g_localFogForwardParams.x, g_localFogForwardParams.y, g_localFogForwardParams.z, g_localFogForwardParams.w).wwww;
                r0.w = asuint((fxo_shader_fxo_precise_8212)).w;
            }
        }
    }
    r2.x = asuint((asfloat((float4(0.0f, 0.0f, 0.0f, 0.0f) != float4(g_localFogForwardEnable.x, g_localFogForwardEnable.y, g_localFogForwardEnable.z, g_localFogForwardEnable.w).xxxx) ? 0xffffffffu : 0u))).x;
    o4.xyzw = (asuint(asfloat(r2.xxxx)) != 0u ? asfloat(r0.xyzw) : asfloat(r1.xyzw)).xyzw;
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
    r1.xyzw = asuint((phaseMap.Sample(SS_FILTER_AUTO_ADDRESS_AUTO_shared, v1.zwzz.xy).xyzw)).xyzw;
    precise float4 fxo_shader_fxo_precise_591 = asfloat(r1.yyyy) + (-0.5f).xxxx;
    r0.y = asuint((fxo_shader_fxo_precise_591)).y;
    precise float4 fxo_shader_fxo_precise_701 = asfloat(r0.yyyy) + asfloat(r0.yyyy);
    r0.y = asuint((fxo_shader_fxo_precise_701)).y;
    precise float4 fxo_shader_fxo_precise_817 = mad(float4(g_time.x, g_time.y, g_time.z, g_time.w).xxxx, float4(distortionFrequency, 0.0f, 0.0f, 0.0f).xxxx, asfloat(r0.yyyy));
    r0.y = asuint((fxo_shader_fxo_precise_817)).y;
    r0.z = asuint((floor(asfloat(r0.yyyy)))).z;
    precise float4 fxo_shader_fxo_precise_1072 = mad((-float4(distortionFrames.x, distortionFrames.y, distortionFrames.z, distortionFrames.w).xxxy), asfloat(r0.zzzz), v2.xxxy);
    r0.zw = asuint((fxo_shader_fxo_precise_1072)).zw;
    precise float4 fxo_shader_fxo_precise_1283 = asfloat(r0.zzzw) + float4(distortionFrames.x, distortionFrames.y, distortionFrames.z, distortionFrames.w).zzzw;
    r0.zw = asuint((fxo_shader_fxo_precise_1283)).zw;
    precise float4 fxo_shader_fxo_precise_1478 = asfloat(r0.yyyy) + float4(-0.5f, 0.5f, 0.0f, 0.0f);
    r1.xy = asuint((fxo_shader_fxo_precise_1478)).xy;
    r1.x = asuint((floor(asfloat(r1.xxxx)))).x;
    precise float4 fxo_shader_fxo_precise_1656 = mad((-float4(distortionFrames.x, distortionFrames.y, distortionFrames.z, distortionFrames.w).xxyx), asfloat(r1.xxxx), v2.xxyx);
    r1.xz = asuint((fxo_shader_fxo_precise_1656)).xz;
    r2.xyzw = asuint((distortionMap.Sample(SS_FILTER_AUTO_ADDRESS_AUTO_shared, asfloat(r0.zwzz).xy).xyzw)).xyzw;
    precise float4 fxo_shader_fxo_precise_1980 = asfloat(r2.xxxy) + float4(0.0f, 0.0f, -0.5f, -0.5f);
    r0.zw = asuint((fxo_shader_fxo_precise_1980)).zw;
    precise float4 fxo_shader_fxo_precise_2110 = asfloat(r0.zzzw) + asfloat(r0.zzzw);
    r0.zw = asuint((fxo_shader_fxo_precise_2110)).zw;
    r2.xyzw = asuint((distortionMap.Sample(SS_FILTER_AUTO_ADDRESS_AUTO_shared, asfloat(r1.xzxx).xy).xyzw)).xyzw;
    precise float4 fxo_shader_fxo_precise_2343 = asfloat(r2.xxyx) + float4(-0.5f, 0.0f, -0.5f, 0.0f);
    r1.xz = asuint((fxo_shader_fxo_precise_2343)).xz;
    precise float4 fxo_shader_fxo_precise_2476 = asfloat(r1.xxzx) + asfloat(r1.xxzx);
    r1.xz = asuint((fxo_shader_fxo_precise_2476)).xz;
    r0.y = asuint((frac(asfloat(r0.yyyy)))).y;
    precise float4 fxo_shader_fxo_precise_2643 = asfloat(r0.yyyy) + (-0.5f).xxxx;
    r0.y = asuint((fxo_shader_fxo_precise_2643)).y;
    precise float4 fxo_shader_fxo_precise_2756 = mad((-abs(asfloat(r0.yyyy))), (2.0f).xxxx, (1.0f).xxxx);
    r0.y = asuint((fxo_shader_fxo_precise_2756)).y;
    r1.y = asuint((frac(asfloat(r1.yyyy)))).y;
    precise float4 fxo_shader_fxo_precise_2941 = asfloat(r1.yyyy) + (-0.5f).xxxx;
    r1.y = asuint((fxo_shader_fxo_precise_2941)).y;
    precise float4 fxo_shader_fxo_precise_3054 = mad((-abs(asfloat(r1.yyyy))), (2.0f).xxxx, (1.0f).xxxx);
    r1.y = asuint((fxo_shader_fxo_precise_3054)).y;
    precise float4 fxo_shader_fxo_precise_3192 = asfloat(r1.yyyy) * asfloat(r1.xzxx);
    r1.xy = asuint((fxo_shader_fxo_precise_3192)).xy;
    precise float4 fxo_shader_fxo_precise_3312 = mad(asfloat(r0.zzwz), asfloat(r0.yyyy), asfloat(r1.xxyx));
    r0.yz = asuint((fxo_shader_fxo_precise_3312)).yz;
    precise float4 fxo_shader_fxo_precise_3454 = mad(asfloat(r0.yzyy), float4(distortion_UV_Speed_Amount.x, distortion_UV_Speed_Amount.y, distortion_UV_Speed_Amount.z, distortion_UV_Speed_Amount.w).zwzz, v1.xyxx);
    r1.xy = asuint((fxo_shader_fxo_precise_3454)).xy;
    r1.xyzw = asuint((diffuseMap.Sample(SS_FILTER_AUTO_ADDRESS_AUTO_shared, asfloat(r1.xyxx).xy).xyzw)).xyzw;
    if (fxo_selection0 == true) {
        precise float4 fxo_shader_fxo_precise_3812 = mad(asfloat(r0.yyzy), float4(opacity_UV_Distortion_Amount.x, opacity_UV_Distortion_Amount.y, opacity_UV_Distortion_Amount.z, opacity_UV_Distortion_Amount.w).xxyx, v2.zzwz);
        r0.yz = asuint((fxo_shader_fxo_precise_3812)).yz;
    }
    else {
        r1.xyz = asuint((log2(asfloat(r1.xyzx)))).xyz;
        precise float4 fxo_shader_fxo_precise_3863 = asfloat(r1.xyzx) * float4(g_gammaCorrection.x, g_gammaCorrection.y, g_gammaCorrection.z, g_gammaCorrection.w).xxxx;
        r1.xyz = asuint((fxo_shader_fxo_precise_3863)).xyz;
        r1.xyz = asuint((exp2(asfloat(r1.xyzx)))).xyz;
        precise float4 fxo_shader_fxo_precise_4115 = mad(asfloat(r0.yyzy), float4(opacity_UV_Distortion_Amount.x, opacity_UV_Distortion_Amount.y, opacity_UV_Distortion_Amount.z, opacity_UV_Distortion_Amount.w).xxyx, v2.zzwz);
        r0.yz = asuint((fxo_shader_fxo_precise_4115)).yz;
    }
    r2.xyzw = asuint((opacityMap.Sample(SS_FILTER_AUTO_ADDRESS_AUTO_shared, asfloat(r0.yzyy).xy).xyzw)).xyzw;
    if (fxo_selection0 == true) {
        precise float4 fxo_shader_fxo_precise_4178 = saturate(asfloat(r0.xxxx) + float4(alphaFadeAmountFresnel.x, alphaFadeAmountFresnel.y, alphaFadeAmountFresnel.z, alphaFadeAmountFresnel.w).xxxx);
        r0.x = asuint((fxo_shader_fxo_precise_4178)).x;
        precise float4 fxo_shader_fxo_precise_4405 = asfloat(r0.xxxx) * v3.wwww;
        r0.x = asuint((fxo_shader_fxo_precise_4405)).x;
        precise float4 fxo_shader_fxo_precise_4514 = asfloat(r2.yyyy) * asfloat(r0.xxxx);
        r0.x = asuint((fxo_shader_fxo_precise_4514)).x;
    }
    else {
        precise float4 fxo_shader_fxo_precise_4481 = saturate(asfloat(r0.xxxx) + float4(alphaFadeAmountFresnel.x, alphaFadeAmountFresnel.y, alphaFadeAmountFresnel.z, alphaFadeAmountFresnel.w).xxxx);
        r0.x = asuint((fxo_shader_fxo_precise_4481)).x;
        precise float4 fxo_shader_fxo_precise_4708 = asfloat(r0.xxxx) * v3.wwww;
        r0.x = asuint((fxo_shader_fxo_precise_4708)).x;
        precise float4 fxo_shader_fxo_precise_4817 = asfloat(r2.yyyy) * asfloat(r0.xxxx);
        r0.x = asuint((fxo_shader_fxo_precise_4817)).x;
    }
    r0.y = asuint((asfloat((asint(float4(asfloat((g_enableVisTunnel) ? 0xffffffffu : 0u), 0.0f, 0.0f, 0.0f).xxxx) != asint((0.0f).xxxx)) ? 0xffffffffu : 0u))).y;
    r0.z = asuint((asfloat((asint(float4(g_visTunnelObjectsParams.opacityPower, g_visTunnelObjectsParams.maxAspectRatio, g_visTunnelObjectsParams.minimumFade, asfloat(g_visTunnelObjectsParams.enabled)).wwww) != asint((0.0f).xxxx)) ? 0xffffffffu : 0u))).z;
    r0.y = (r0.zzzz & r0.yyyy).y;
    if (asuint((asfloat(r0.yyyy)).x) != 0u) {
        if (fxo_selection0 == true) {
            precise float4 fxo_shader_fxo_precise_5130 = v5.xxyz + (-float4(g_lodCameraPos.x, g_lodCameraPos.y, g_lodCameraPos.z, g_lodCameraPos.w).xxyz);
            r0.yzw = asuint((fxo_shader_fxo_precise_5130)).yzw;
        }
        else {
            precise float4 fxo_shader_fxo_precise_5433 = v5.xxyz + (-float4(g_lodCameraPos.x, g_lodCameraPos.y, g_lodCameraPos.z, g_lodCameraPos.w).xxyz);
            r0.yzw = asuint((fxo_shader_fxo_precise_5433)).yzw;
        }
        r0.y = asuint((dot(asfloat(r0.yzwy).xyz, asfloat(r0.yzwy).xyz).xxxx)).y;
        r0.y = asuint((sqrt(asfloat(r0.yyyy)))).y;
        if (fxo_selection0 == true) {
            precise float4 fxo_shader_fxo_precise_5453 = asfloat(r0.yyyy) * float4(g_lodCameraPos.x, g_lodCameraPos.y, g_lodCameraPos.z, g_lodCameraPos.w).wwww;
            r0.y = asuint((fxo_shader_fxo_precise_5453)).y;
            precise float4 fxo_shader_fxo_precise_5646 = saturate(asfloat(r0.yyyy) / float4(g_visTunnelObjectsParams.workingDistance, g_visTunnelObjectsParams.screenSpaceFactor, g_visTunnelObjectsParams.nearConeRadius, g_visTunnelObjectsParams.farConeRadius).xxxx);
            r0.y = asuint((fxo_shader_fxo_precise_5646)).y;
            precise float4 fxo_shader_fxo_precise_5944 = float4(g_screen.x, g_screen.y, g_screen.z, g_screen.w).wwww * float4(g_screen.x, g_screen.y, g_screen.z, g_screen.w).xxxx;
            r0.z = asuint((fxo_shader_fxo_precise_5944)).z;
            precise float4 fxo_shader_fxo_precise_6156 = v0.xyxx * float4(g_screen.x, g_screen.y, g_screen.z, g_screen.w).zwzz;
            r1.xy = asuint((fxo_shader_fxo_precise_6156)).xy;
            precise float4 fxo_shader_fxo_precise_6318 = asfloat(r1.xyxx) / float4(g_DRRParams.x, g_DRRParams.y, g_DRRParams.z, g_DRRParams.w).xyxx;
            r1.xy = asuint((fxo_shader_fxo_precise_6318)).xy;
            precise float4 fxo_shader_fxo_precise_6501 = asfloat(r1.xyxx) + float4(-0.5f, -0.5f, 0.0f, 0.0f);
            r1.xy = asuint((fxo_shader_fxo_precise_6501)).xy;
            precise float4 fxo_shader_fxo_precise_6643 = (-asfloat(r0.yyyy)) + (1.0f).xxxx;
            r0.w = asuint((fxo_shader_fxo_precise_6643)).w;
        }
        else {
            precise float4 fxo_shader_fxo_precise_5756 = asfloat(r0.yyyy) * float4(g_lodCameraPos.x, g_lodCameraPos.y, g_lodCameraPos.z, g_lodCameraPos.w).wwww;
            r0.y = asuint((fxo_shader_fxo_precise_5756)).y;
            precise float4 fxo_shader_fxo_precise_5949 = saturate(asfloat(r0.yyyy) / float4(g_visTunnelObjectsParams.workingDistance, g_visTunnelObjectsParams.screenSpaceFactor, g_visTunnelObjectsParams.nearConeRadius, g_visTunnelObjectsParams.farConeRadius).xxxx);
            r0.y = asuint((fxo_shader_fxo_precise_5949)).y;
            precise float4 fxo_shader_fxo_precise_6247 = float4(g_screen.x, g_screen.y, g_screen.z, g_screen.w).wwww * float4(g_screen.x, g_screen.y, g_screen.z, g_screen.w).xxxx;
            r0.z = asuint((fxo_shader_fxo_precise_6247)).z;
            precise float4 fxo_shader_fxo_precise_6459 = v0.xyxx * float4(g_screen.x, g_screen.y, g_screen.z, g_screen.w).zwzz;
            r2.xy = asuint((fxo_shader_fxo_precise_6459)).xy;
            precise float4 fxo_shader_fxo_precise_6621 = asfloat(r2.xyxx) / float4(g_DRRParams.x, g_DRRParams.y, g_DRRParams.z, g_DRRParams.w).xyxx;
            r2.xy = asuint((fxo_shader_fxo_precise_6621)).xy;
            precise float4 fxo_shader_fxo_precise_6804 = asfloat(r2.xyxx) + float4(-0.5f, -0.5f, 0.0f, 0.0f);
            r2.xy = asuint((fxo_shader_fxo_precise_6804)).xy;
            precise float4 fxo_shader_fxo_precise_6946 = (-asfloat(r0.yyyy)) + (1.0f).xxxx;
            r0.w = asuint((fxo_shader_fxo_precise_6946)).w;
        }
        r0.w = asuint((log2(asfloat(r0.wwww)))).w;
        if (fxo_selection0 == true) {
            precise float4 fxo_shader_fxo_precise_6818 = asfloat(r0.wwww) * float4(g_visTunnelObjectsParams.opacityPower, g_visTunnelObjectsParams.maxAspectRatio, g_visTunnelObjectsParams.minimumFade, asfloat(g_visTunnelObjectsParams.enabled)).xxxx;
            r0.w = asuint((fxo_shader_fxo_precise_6818)).w;
        }
        else {
            precise float4 fxo_shader_fxo_precise_7121 = asfloat(r0.wwww) * float4(g_visTunnelObjectsParams.opacityPower, g_visTunnelObjectsParams.maxAspectRatio, g_visTunnelObjectsParams.minimumFade, asfloat(g_visTunnelObjectsParams.enabled)).xxxx;
            r0.w = asuint((fxo_shader_fxo_precise_7121)).w;
        }
        r0.w = asuint((exp2(asfloat(r0.wwww)))).w;
        if (fxo_selection0 == true) {
            precise float4 fxo_shader_fxo_precise_7151 = mad(asfloat(r0.wwww), float4(g_visTunnelObjectsParams.workingDistance, g_visTunnelObjectsParams.screenSpaceFactor, g_visTunnelObjectsParams.nearConeRadius, g_visTunnelObjectsParams.farConeRadius).zzzz, float4(g_visTunnelObjectsParams.workingDistance, g_visTunnelObjectsParams.screenSpaceFactor, g_visTunnelObjectsParams.nearConeRadius, g_visTunnelObjectsParams.farConeRadius).wwww);
            r0.w = asuint((fxo_shader_fxo_precise_7151)).w;
            precise float4 fxo_shader_fxo_precise_7623 = asfloat(r1.xxyx) / asfloat(r0.wwww);
            r1.yz = asuint((fxo_shader_fxo_precise_7623)).yz;
        }
        else {
            precise float4 fxo_shader_fxo_precise_7454 = mad(asfloat(r0.wwww), float4(g_visTunnelObjectsParams.workingDistance, g_visTunnelObjectsParams.screenSpaceFactor, g_visTunnelObjectsParams.nearConeRadius, g_visTunnelObjectsParams.farConeRadius).zzzz, float4(g_visTunnelObjectsParams.workingDistance, g_visTunnelObjectsParams.screenSpaceFactor, g_visTunnelObjectsParams.nearConeRadius, g_visTunnelObjectsParams.farConeRadius).wwww);
            r0.w = asuint((fxo_shader_fxo_precise_7454)).w;
            precise float4 fxo_shader_fxo_precise_7926 = asfloat(r2.xxyx) / asfloat(r0.wwww);
            r2.yz = asuint((fxo_shader_fxo_precise_7926)).yz;
        }
        r0.z = asuint((min(asfloat(r0.zzzz), float4(g_visTunnelObjectsParams.opacityPower, g_visTunnelObjectsParams.maxAspectRatio, g_visTunnelObjectsParams.minimumFade, asfloat(g_visTunnelObjectsParams.enabled)).yyyy))).z;
        if (fxo_selection0 == true) {
            precise float4 fxo_shader_fxo_precise_7975 = asfloat(r0.zzzz) * asfloat(r1.yyyy);
            r1.x = asuint((fxo_shader_fxo_precise_7975)).x;
            precise float4 fxo_shader_fxo_precise_8101 = asfloat(r1.xxxz) + float4(0.0f, 0.0f, 0.5f, 0.5f);
            r0.zw = asuint((fxo_shader_fxo_precise_8101)).zw;
        }
        else {
            precise float4 fxo_shader_fxo_precise_8278 = asfloat(r0.zzzz) * asfloat(r2.yyyy);
            r2.x = asuint((fxo_shader_fxo_precise_8278)).x;
            precise float4 fxo_shader_fxo_precise_8404 = asfloat(r2.xxxz) + float4(0.0f, 0.0f, 0.5f, 0.5f);
            r0.zw = asuint((fxo_shader_fxo_precise_8404)).zw;
        }
        r2.xyzw = asuint((tex2D(g_visTunnelObjectsSampler, asfloat(r0.zwzz).xy).xyzw)).xyzw;
        r0.z = asuint((log2(asfloat(r2.wwww)))).z;
        if (fxo_selection0 == true) {
            precise float4 fxo_shader_fxo_precise_8387 = asfloat(r0.zzzz) * float4(g_visTunnelObjectsParams.workingDistance, g_visTunnelObjectsParams.screenSpaceFactor, g_visTunnelObjectsParams.nearConeRadius, g_visTunnelObjectsParams.farConeRadius).yyyy;
            r0.z = asuint((fxo_shader_fxo_precise_8387)).z;
        }
        else {
            precise float4 fxo_shader_fxo_precise_8690 = asfloat(r0.zzzz) * float4(g_visTunnelObjectsParams.workingDistance, g_visTunnelObjectsParams.screenSpaceFactor, g_visTunnelObjectsParams.nearConeRadius, g_visTunnelObjectsParams.farConeRadius).yyyy;
            r0.z = asuint((fxo_shader_fxo_precise_8690)).z;
        }
        r0.z = asuint((exp2(asfloat(r0.zzzz)))).z;
        r0.z = asuint((min(asfloat(r0.zzzz), (1.0f).xxxx))).z;
        r0.w = asuint((max(float4(g_visTunnelObjectsParams.opacityPower, g_visTunnelObjectsParams.maxAspectRatio, g_visTunnelObjectsParams.minimumFade, asfloat(g_visTunnelObjectsParams.enabled)).zzzz, (0.1f).xxxx))).w;
        r0.z = asuint((max(asfloat(r0.wwww), asfloat(r0.zzzz)))).z;
        r0.y = asuint((max(asfloat(r0.yyyy), asfloat(r0.zzzz)))).y;
        if (fxo_selection0 == true) {
            precise float4 fxo_shader_fxo_precise_9144 = float4(g_time.x, g_time.y, g_time.z, g_time.w).zzzz * float4(g_TAAParams2.x, g_TAAParams2.y, g_TAAParams2.z, g_TAAParams2.w).yyyy;
            r0.z = asuint((fxo_shader_fxo_precise_9144)).z;
        }
        else {
            precise float4 fxo_shader_fxo_precise_9447 = float4(g_time.x, g_time.y, g_time.z, g_time.w).zzzz * float4(g_TAAParams2.x, g_TAAParams2.y, g_TAAParams2.z, g_TAAParams2.w).yyyy;
            r0.z = asuint((fxo_shader_fxo_precise_9447)).z;
        }
        r0.w = asuint((asfloat(uint4(asfloat(r0.zzzz))))).w;
        r0.w = (r0.wwww & (3u).xxxx).w;
        if (fxo_selection0 == true) {
            r1.x = asuint((dot(fxo_icb_8[asuint((asfloat(r0.wwww)).x)].xyxx.xy, v0.xyxx.xy).xxxx)).x;
            r0.w = asuint((dot(fxo_icb_8[asuint((asfloat(r0.wwww)).x)].zxzz.xy, v0.xyxx.xy).xxxx)).w;
            precise float4 fxo_shader_fxo_precise_9661 = asfloat(r0.wwww) * (0.5698403f).xxxx;
            r0.w = asuint((fxo_shader_fxo_precise_9661)).w;
            precise float4 fxo_shader_fxo_precise_9782 = mad(asfloat(r1.xxxx), (0.7548777f).xxxx, asfloat(r0.wwww));
            r0.w = asuint((fxo_shader_fxo_precise_9782)).w;
            precise float4 fxo_shader_fxo_precise_9925 = mad(asfloat(r0.zzzz), (0.41421357f).xxxx, asfloat(r0.wwww));
            r0.z = asuint((fxo_shader_fxo_precise_9925)).z;
        }
        else {
            r2.x = asuint((dot(fxo_icb_9[asuint((asfloat(r0.wwww)).x)].xyxx.xy, v0.xyxx.xy).xxxx)).x;
            r0.w = asuint((dot(fxo_icb_9[asuint((asfloat(r0.wwww)).x)].zxzz.xy, v0.xyxx.xy).xxxx)).w;
            precise float4 fxo_shader_fxo_precise_9964 = asfloat(r0.wwww) * (0.5698403f).xxxx;
            r0.w = asuint((fxo_shader_fxo_precise_9964)).w;
            precise float4 fxo_shader_fxo_precise_10085 = mad(asfloat(r2.xxxx), (0.7548777f).xxxx, asfloat(r0.wwww));
            r0.w = asuint((fxo_shader_fxo_precise_10085)).w;
            precise float4 fxo_shader_fxo_precise_10230 = mad(asfloat(r0.zzzz), (0.41421357f).xxxx, asfloat(r0.wwww));
            r0.z = asuint((fxo_shader_fxo_precise_10230)).z;
        }
        r0.z = asuint((frac(asfloat(r0.zzzz)))).z;
        if (fxo_selection0 == true) {
            precise float4 fxo_shader_fxo_precise_10119 = (-asfloat(r0.zzzz)) + asfloat(r0.yyyy);
            r0.y = asuint((fxo_shader_fxo_precise_10119)).y;
        }
        else {
            precise float4 fxo_shader_fxo_precise_10426 = (-asfloat(r0.zzzz)) + asfloat(r0.yyyy);
            r0.y = asuint((fxo_shader_fxo_precise_10426)).y;
        }
        r0.y = asuint((log2(asfloat(r0.yyyy)))).y;
        if (fxo_selection0 == true) {
            precise float4 fxo_shader_fxo_precise_10301 = asfloat(r0.yyyy) * float4(g_visibilityTunnelCompensation, selfIllumLight.x, selfIllumLight.y, selfIllumLight.z).xxxx;
            r0.y = asuint((fxo_shader_fxo_precise_10301)).y;
        }
        else {
            precise float4 fxo_shader_fxo_precise_10608 = asfloat(r0.yyyy) * float4(g_visibilityTunnelCompensation, selfIllumLight.x, selfIllumLight.y, selfIllumLight.z).xxxx;
            r0.y = asuint((fxo_shader_fxo_precise_10608)).y;
        }
        r0.y = asuint((exp2(asfloat(r0.yyyy)))).y;
        r0.y = asuint((asfloat((asfloat(r0.yyyy) >= (1e-04f).xxxx) ? 0xffffffffu : 0u))).y;
        r0.y = (r0.yyyy & (1065353216u).xxxx).y;
        if (fxo_selection0 == true) {
            precise float4 fxo_shader_fxo_precise_10700 = asfloat(r0.yyyy) * asfloat(r0.xxxx);
            r0.x = asuint((fxo_shader_fxo_precise_10700)).x;
        }
        else {
            precise float4 fxo_shader_fxo_precise_11007 = asfloat(r0.yyyy) * asfloat(r0.xxxx);
            r0.x = asuint((fxo_shader_fxo_precise_11007)).x;
        }
    }
    if (fxo_selection0 == true) {
        precise float4 fxo_shader_fxo_precise_10834 = saturate(asfloat(r1.wwww) * asfloat(r0.xxxx));
        r0.x = asuint((fxo_shader_fxo_precise_10834)).x;
        r0.y = asuint(((0.5f).xxxx)).y;
        r0.xyzw = asuint((tex2D(gradientMapSampler, asfloat(r0.xyxx).xy).xyzw)).xyzw;
        precise float4 fxo_shader_fxo_precise_11082 = asfloat(r0.xyzx) * v3.xyzx;
        r0.xyz = asuint((fxo_shader_fxo_precise_11082)).xyz;
        r1.x = asuint((asuint(float4(asfloat((g_enableEnvMultiplier) ? 0xffffffffu : 0u), 0.0f, 0.0f, 0.0f).xxxx) != 0u ? float4(g_envLumMultipliers.x, g_envLumMultipliers.y, g_envLumMultipliers.z, g_envLumMultipliers.w).xxxx : (1.0f).xxxx)).x;
        precise float4 fxo_shader_fxo_precise_11438 = asfloat(r0.xyzx) * asfloat(r1.xxxx);
        r0.xyz = asuint((fxo_shader_fxo_precise_11438)).xyz;
        precise float4 fxo_shader_fxo_precise_11562 = mad(asfloat(r0.xyzx), v4.wwww, v4.xyzx);
        o0.xyz = (fxo_shader_fxo_precise_11562).xyz;
        o0.w = (asfloat(r0.wwww)).w;
    }
    else {
        precise float4 fxo_shader_fxo_precise_11141 = saturate(asfloat(r1.wwww) * asfloat(r0.xxxx));
        o0.w = (fxo_shader_fxo_precise_11141).w;
        precise float4 fxo_shader_fxo_precise_11263 = asfloat(r1.xyzx) * v3.xyzx;
        r0.xyz = asuint((fxo_shader_fxo_precise_11263)).xyz;
        r0.w = asuint((asuint(float4(asfloat((g_enableEnvMultiplier) ? 0xffffffffu : 0u), 0.0f, 0.0f, 0.0f).xxxx) != 0u ? float4(g_envLumMultipliers.x, g_envLumMultipliers.y, g_envLumMultipliers.z, g_envLumMultipliers.w).xxxx : (1.0f).xxxx)).w;
        precise float4 fxo_shader_fxo_precise_11619 = asfloat(r0.wwww) * asfloat(r0.xyzx);
        r0.xyz = asuint((fxo_shader_fxo_precise_11619)).xyz;
        precise float4 fxo_shader_fxo_precise_11743 = mad(asfloat(r0.xyzx), v4.wwww, v4.xyzx);
        o0.xyz = (fxo_shader_fxo_precise_11743).xyz;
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

