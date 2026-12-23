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
float4 g_tintColor < int exposed = 1; string name = "Tint"; string groupName = "Volumetric Settings.Main Maps"; string control = "ColorPicker"; string alphaMode = "Alpha"; >;
float4 g_tintRemap < int exposed = 1; string name = "Tint Bright"; string groupName = "Volumetric Settings.Main Maps"; string control = "ColorPicker"; string alphaMode = "Alpha"; >;
float4 g_heatColor < int exposed = 1; string name = "Heat Color"; string groupName = "Volumetric Settings.Main Maps"; string control = "ColorPicker"; string alphaMode = "Alpha"; >;
float g_heatIntensity < int exposed = 1; string name = "Heat Intensity"; string groupName = "Volumetric Settings.Main Maps"; >;
float g_motionVectorScale < int exposed = 1; string name = "Motion Vector Multiplier"; string groupName = "Volumetric Settings.Main Maps"; >;
int g_framesU < int exposed = 1; string name = "U Frame Div"; string groupName = "Volumetric Settings.Main Maps"; >;
int g_framesV < int exposed = 1; string name = "V Frame Div"; string groupName = "Volumetric Settings.Main Maps"; >;
float4 g_lightMultipliers < int exposed = 1; string xName = "HDR Multiplier"; string yName = "Scattered Light Multiplier"; string zName = "Indirect Light Multiplier"; string groupName = "Volumetric Settings.Lighting"; >;
float4 g_freshnelColor < int exposed = 1; string name = "Freshnel Color"; string groupName = "Volumetric Settings.Alpha Freshnel"; string control = "ColorPicker"; string alphaMode = "None"; >;
float4 g_absorption < int exposed = 1; string groupName = "Volumetric Settings.Lighting"; string xName = "Absorption range"; string xControl = "Slider"; float4 xRange = {0, 1, 0.01, 2}; string yName = "Absorption strength"; string yControl = "Slider"; float4 yRange = {0.1, 0.8, 0.01, 2}; string zName = "Density range"; >;
float4 g_alphaFadeAmountFresnel < int exposed = 1; string xName = "Fade Min Alpha"; string yName = "Alpha Trim Amount"; string zName = "Fresnel Falloff"; string wName = "Fresnel Offset"; string xGroupName = "Volumetric Settings.Other"; string yGroupName = "Volumetric Settings.Alpha Trim"; string zwGroupName = "Volumetric Settings.Alpha Freshnel"; >;
float g_softFactor < int exposed = 1; string name = "Soft Factor"; string groupName = "Volumetric Settings.Other"; >;
float g_fadeMinDistance < int exposed = 1; string name = "Fade Min Distance"; string groupName = "Volumetric Settings.Other"; >;
float g_fadeMaxDistance < int exposed = 1; string name = "Fade Max Distance"; string groupName = "Volumetric Settings.Other"; >;
float g_fogAdjustBlend < int exposed = 1; string name = "Fog Adjust Blend"; string groupName = "Fog Settings"; string control = "Slider"; string desc = "Effect of fog configured in Environment:

0 - fog affects the effect fully
(recommended for non-emissive effects - smokes, mists, etc).

1 - fog settings are ignored by the effect
(recommended for emissive effects such as flames)"; float4 range = {0, 1, 0.01, 2}; >;
float g_animationTime < int exposed = 1; string name = "Animtaion Time"; string groupName = "Volumetric Settings.Flipbook Animation Settings"; string control = "Slider"; float4 range = {0, 1, 0.01, 2}; >;
float g_animationSpeed < int exposed = 1; string name = "Animation Speed"; string groupName = "Volumetric Settings.Flipbook Animation Settings"; >;
bool g_blendLoop < int exposed = 1; string name = "Smooth blending of last and first frames"; string groupName = "Volumetric Settings.Flipbook Animation Settings"; >;
float4x4 g_worldMatrix : World;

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
selection bool g_enableApproximateLighting < int exposed = 1; string name = "Enable Approximated Z-side lighting"; string desc = "Enable Approximate Map of baked 4-way lighting when approximated Z-side"; string groupName = "Volumetric Settings.Main Maps"; > = false : [true, false];
selection bool g_enableConvertTolinear < int exposed = 1; string name = "Convert to linear space motion vector texture"; string desc = "Convert to linear space motion vector texture. Use this if motion vector texture in sRGB space"; string groupName = "Volumetric Settings.Main Maps"; > = false : [true, false];
selection bool g_remapLighting < int exposed = 1; string name = "Blend tint colors"; string groupName = "Volumetric Settings.Main Maps"; > = false : [true, false];
selection bool g_enableLighting < int exposed = 1; string name = "Enable Lighting"; string desc = "Enable lighting for smoke, sand, etc."; string groupName = "Volumetric Settings.Lighting"; > = false : [true, false];
selection bool g_alphaFreshnelEnable < int exposed = 1; string name = "Use Alpha Freshnel"; string groupName = "Volumetric Settings.Alpha Freshnel"; > = false : [true, false];
selection bool g_alphaAdditiveEnable < int exposed = 1; string name = "Use Alpha Trim"; string groupName = "Volumetric Settings.Alpha Trim"; > = false : [true, false];
selection bool g_heatMapEnable < int exposed = 1; string name = "Use Heat Map"; string groupName = "Volumetric Settings.Main Maps"; > = false : [true, false];
selection bool g_useTime < int exposed = 1; string name = "Use Time"; string groupName = "Volumetric Settings.Flipbook Animation Settings"; > = true : [true, false];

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
texture2D g_positiveMap < int exposed = 1; string name = "Positive Map"; string desc = "Positive Map of baked 6-way lighting"; string groupName = "Volumetric Settings.Main Maps"; >;
texture2D g_negativeMap < int exposed = 1; string name = "Negative Map"; string desc = "Negative Map of baked 6-way lighting"; string groupName = "Volumetric Settings.Main Maps"; >;
texture2D g_approxMap < int exposed = 1; string name = "4-way baked light Map"; string desc = "Approximate Map of baked 4-way lighting when approximated Z-side"; string groupName = "Volumetric Settings.Main Maps"; >;
texture2D g_motionVectorMap < int exposed = 1; string name = "Motion Vector Map"; string desc = "Motion Vector Map"; string groupName = "Volumetric Settings.Main Maps"; >;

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
sampler approxSampler = sampler_state
{
    Texture = g_approxMap;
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

sampler motionVectorSampler = sampler_state
{
    Texture = g_motionVectorMap;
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

sampler negativeSampler = sampler_state
{
    Texture = g_negativeMap;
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

sampler positiveSampler = sampler_state
{
    Texture = g_positiveMap;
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

struct VS_OUTPUT
{
    float4 sv_position0 : SV_Position0;
    float4 texcoord0 : TEXCOORD0;
    float4 texcoord1 : TEXCOORD1;
    float4 texcoord2 : TEXCOORD2;
    float texcoord3 : TEXCOORD3;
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
    uint4 r0 = 0u;
    uint4 r1 = 0u;
    uint4 r2 = 0u;
    uint4 r3 = 0u;
    uint4 r4 = 0u;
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
            precise float4 fxo_shader_fxo_precise_2844 = (-asfloat(r0.xyzx)) + float4(g_cameraPos.x, g_cameraPos.y, g_cameraPos.z, g_cameraPos.w).xyzx;
            r3.xyz = asuint((fxo_shader_fxo_precise_2844)).xyz;
            r0.w = asuint((dot(asfloat(r3.xyzx).xyz, asfloat(r3.xyzx).xyz).xxxx)).w;
            r0.w = asuint((rsqrt(asfloat(r0.wwww)))).w;
            precise float4 fxo_shader_fxo_precise_3149 = asfloat(r0.wwww) * asfloat(r3.xyzx);
            r3.xyz = asuint((fxo_shader_fxo_precise_3149)).xyz;
            r0.w = asuint((dot(asfloat(r3.yzxy).xyz, asfloat(r1.yzwy).xyz).xxxx)).w;
            precise float4 fxo_shader_fxo_precise_3348 = (-abs(asfloat(r0.wwww))) + (1.0f).xxxx;
            r0.w = asuint((fxo_shader_fxo_precise_3348)).w;
            r0.w = asuint((log2(asfloat(r0.wwww)))).w;
            precise float4 fxo_shader_fxo_precise_3515 = asfloat(r0.wwww) * float4(g_alphaFadeAmountFresnel.x, g_alphaFadeAmountFresnel.y, g_alphaFadeAmountFresnel.z, g_alphaFadeAmountFresnel.w).zzzz;
            r0.w = asuint((fxo_shader_fxo_precise_3515)).w;
            r0.w = asuint((exp2(asfloat(r0.wwww)))).w;
            precise float4 fxo_shader_fxo_precise_3787 = (-v2.xyzx) + float4(g_freshnelColor.x, g_freshnelColor.y, g_freshnelColor.z, g_freshnelColor.w).xyzx;
            r3.xyz = asuint((fxo_shader_fxo_precise_3787)).xyz;
            precise float4 fxo_shader_fxo_precise_3974 = mad((-v2.wwww), float4(g_alphaFadeAmountFresnel.x, g_alphaFadeAmountFresnel.y, g_alphaFadeAmountFresnel.z, g_alphaFadeAmountFresnel.w).wwww, (-v2.wwww));
            r3.w = asuint((fxo_shader_fxo_precise_3974)).w;
            precise float4 fxo_shader_fxo_precise_4209 = mad(asfloat(r0.wwww), asfloat(r3.xyzw), v2.xyzw);
            r3.xyzw = asuint((fxo_shader_fxo_precise_4209)).xyzw;
            precise float4 fxo_shader_fxo_precise_4346 = float4(g_HDRParams.x, g_HDRParams.y, g_HDRParams.z, g_HDRParams.w).yyyy * float4(g_sunLight.m_color.x, g_sunLight.m_color.y, g_sunLight.m_color.z, g_sunLight.m_color.w).xyzx;
            r4.xyz = asuint((fxo_shader_fxo_precise_4346)).xyz;
            r1.x = asuint(((1.0f).xxxx)).x;
            r5.x = asuint((dot(float4(g_sh9[0].x, g_sh9[0].y, g_sh9[0].z, g_sh9[0].w).xyzw.xyzw, asfloat(r1.xyzw).xyzw).xxxx)).x;
            r5.y = asuint((dot(float4(g_sh9[1].x, g_sh9[1].y, g_sh9[1].z, g_sh9[1].w).xyzw.xyzw, asfloat(r1.xyzw).xyzw).xxxx)).y;
            r5.z = asuint((dot(float4(g_sh9[2].x, g_sh9[2].y, g_sh9[2].z, g_sh9[2].w).xyzw.xyzw, asfloat(r1.xyzw).xyzw).xxxx)).z;
            r1.xyz = asuint((max(asfloat(r5.xyzx), float4(1e-04f, 1e-04f, 1e-04f, 0.0f)))).xyz;
        }
    }
    if (fxo_selection1 == true) {
        if (fxo_selection0 == true) {
            precise float4 fxo_shader_fxo_precise_5089 = asfloat(r1.xyzx) * float4(g_lightMultipliers.x, g_lightMultipliers.y, g_lightMultipliers.z, g_lightMultipliers.w).zzzz;
            r1.xyz = asuint((fxo_shader_fxo_precise_5089)).xyz;
            precise float4 fxo_shader_fxo_precise_5294 = mad(float4(g_lightMultipliers.x, g_lightMultipliers.y, g_lightMultipliers.z, g_lightMultipliers.w).yyyy, asfloat(r4.xyzx), asfloat(r1.xyzx));
            r1.xyz = asuint((fxo_shader_fxo_precise_5294)).xyz;
            precise float4 fxo_shader_fxo_precise_5521 = asfloat(r1.xyzx) * asfloat(r3.xyzx);
            r1.xyz = asuint((fxo_shader_fxo_precise_5521)).xyz;
            precise float4 fxo_shader_fxo_precise_5643 = asfloat(r1.xyzx) * float4(g_lightMultipliers.x, g_lightMultipliers.y, g_lightMultipliers.z, g_lightMultipliers.w).xxxx;
            o2.xyz = (fxo_shader_fxo_precise_5643).xyz;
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
            precise float4 fxo_shader_fxo_precise_2844 = float4(g_HDRParams.x, g_HDRParams.y, g_HDRParams.z, g_HDRParams.w).yyyy * float4(g_sunLight.m_color.x, g_sunLight.m_color.y, g_sunLight.m_color.z, g_sunLight.m_color.w).xyzx;
            r3.xyz = asuint((fxo_shader_fxo_precise_2844)).xyz;
            r1.x = asuint(((1.0f).xxxx)).x;
            r4.x = asuint((dot(float4(g_sh9[0].x, g_sh9[0].y, g_sh9[0].z, g_sh9[0].w).xyzw.xyzw, asfloat(r1.xyzw).xyzw).xxxx)).x;
            r4.y = asuint((dot(float4(g_sh9[1].x, g_sh9[1].y, g_sh9[1].z, g_sh9[1].w).xyzw.xyzw, asfloat(r1.xyzw).xyzw).xxxx)).y;
            r4.z = asuint((dot(float4(g_sh9[2].x, g_sh9[2].y, g_sh9[2].z, g_sh9[2].w).xyzw.xyzw, asfloat(r1.xyzw).xyzw).xxxx)).z;
            r1.xyz = asuint((max(asfloat(r4.xyzx), float4(1e-04f, 1e-04f, 1e-04f, 0.0f)))).xyz;
            precise float4 fxo_shader_fxo_precise_3586 = asfloat(r1.xyzx) * float4(g_lightMultipliers.x, g_lightMultipliers.y, g_lightMultipliers.z, g_lightMultipliers.w).zzzz;
            r1.xyz = asuint((fxo_shader_fxo_precise_3586)).xyz;
            precise float4 fxo_shader_fxo_precise_3791 = mad(float4(g_lightMultipliers.x, g_lightMultipliers.y, g_lightMultipliers.z, g_lightMultipliers.w).yyyy, asfloat(r3.xyzx), asfloat(r1.xyzx));
            r1.xyz = asuint((fxo_shader_fxo_precise_3791)).xyz;
            precise float4 fxo_shader_fxo_precise_4018 = asfloat(r1.xyzx) * v2.xyzx;
            r1.xyz = asuint((fxo_shader_fxo_precise_4018)).xyz;
            precise float4 fxo_shader_fxo_precise_4131 = asfloat(r1.xyzx) * float4(g_lightMultipliers.x, g_lightMultipliers.y, g_lightMultipliers.z, g_lightMultipliers.w).xxxx;
            o2.xyz = (fxo_shader_fxo_precise_4131).xyz;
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
            precise float4 fxo_shader_fxo_precise_2844 = (-asfloat(r0.xyzx)) + float4(g_cameraPos.x, g_cameraPos.y, g_cameraPos.z, g_cameraPos.w).xyzx;
            r3.xyz = asuint((fxo_shader_fxo_precise_2844)).xyz;
            r0.w = asuint((dot(asfloat(r3.xyzx).xyz, asfloat(r3.xyzx).xyz).xxxx)).w;
            r0.w = asuint((rsqrt(asfloat(r0.wwww)))).w;
            precise float4 fxo_shader_fxo_precise_3149 = asfloat(r0.wwww) * asfloat(r3.xyzx);
            r3.xyz = asuint((fxo_shader_fxo_precise_3149)).xyz;
            r0.w = asuint((dot(asfloat(r3.xyzx).xyz, asfloat(r1.xyzx).xyz).xxxx)).w;
            precise float4 fxo_shader_fxo_precise_3348 = (-abs(asfloat(r0.wwww))) + (1.0f).xxxx;
            r0.w = asuint((fxo_shader_fxo_precise_3348)).w;
            r0.w = asuint((log2(asfloat(r0.wwww)))).w;
            precise float4 fxo_shader_fxo_precise_3515 = asfloat(r0.wwww) * float4(g_alphaFadeAmountFresnel.x, g_alphaFadeAmountFresnel.y, g_alphaFadeAmountFresnel.z, g_alphaFadeAmountFresnel.w).zzzz;
            r0.w = asuint((fxo_shader_fxo_precise_3515)).w;
            r0.w = asuint((exp2(asfloat(r0.wwww)))).w;
            precise float4 fxo_shader_fxo_precise_3787 = (-v2.xyzx) + float4(g_freshnelColor.x, g_freshnelColor.y, g_freshnelColor.z, g_freshnelColor.w).xyzx;
            r1.xyz = asuint((fxo_shader_fxo_precise_3787)).xyz;
            precise float4 fxo_shader_fxo_precise_3974 = mad((-v2.wwww), float4(g_alphaFadeAmountFresnel.x, g_alphaFadeAmountFresnel.y, g_alphaFadeAmountFresnel.z, g_alphaFadeAmountFresnel.w).wwww, (-v2.wwww));
            r1.w = asuint((fxo_shader_fxo_precise_3974)).w;
            precise float4 fxo_shader_fxo_precise_4209 = mad(asfloat(r0.wwww), asfloat(r1.xyzw), v2.xyzw);
            r1.xyzw = asuint((fxo_shader_fxo_precise_4209)).xyzw;
            precise float4 fxo_shader_fxo_precise_4346 = asfloat(r1.xyzx) * float4(g_lightMultipliers.x, g_lightMultipliers.y, g_lightMultipliers.z, g_lightMultipliers.w).xxxx;
            o2.xyz = (fxo_shader_fxo_precise_4346).xyz;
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
            precise float4 fxo_shader_fxo_precise_1565 = v2.xyzx * float4(g_lightMultipliers.x, g_lightMultipliers.y, g_lightMultipliers.z, g_lightMultipliers.w).xxxx;
            o2.xyz = (fxo_shader_fxo_precise_1565).xyz;
            r0.w = asuint((asfloat((float4(0.0f, 0.0f, 0.0f, 0.0f) != float4(g_fogParams.m_colorEdgeFog.x, g_fogParams.m_colorEdgeFog.y, g_fogParams.m_colorEdgeFog.z, g_fogParams.m_colorEdgeFog.w).wwww) ? 0xffffffffu : 0u))).w;
            precise float4 fxo_shader_fxo_precise_1969 = asfloat(r0.xzxz) + (-float4(g_fogParams.m_innerBB.x, g_fogParams.m_innerBB.y, g_fogParams.m_innerBB.z, g_fogParams.m_innerBB.w).xyzw);
            r2.xyzw = asuint((fxo_shader_fxo_precise_1969)).xyzw;
            precise float4 fxo_shader_fxo_precise_2191 = saturate(asfloat(r2.xyzw) * float4(g_fogParams.m_outerBB.x, g_fogParams.m_outerBB.y, g_fogParams.m_outerBB.z, g_fogParams.m_outerBB.w).xyzw);
            r2.xyzw = asuint((fxo_shader_fxo_precise_2191)).xyzw;
        }
    }
    if (fxo_selection1 == true) {
        if (fxo_selection0 == true) {
            r0.w = asuint((asfloat((float4(0.0f, 0.0f, 0.0f, 0.0f) != float4(g_fogParams.m_colorEdgeFog.x, g_fogParams.m_colorEdgeFog.y, g_fogParams.m_colorEdgeFog.z, g_fogParams.m_colorEdgeFog.w).wwww) ? 0xffffffffu : 0u))).w;
            precise float4 fxo_shader_fxo_precise_6060 = asfloat(r0.xzxz) + (-float4(g_fogParams.m_innerBB.x, g_fogParams.m_innerBB.y, g_fogParams.m_innerBB.z, g_fogParams.m_innerBB.w).xyzw);
            r1.xyzw = asuint((fxo_shader_fxo_precise_6060)).xyzw;
            precise float4 fxo_shader_fxo_precise_6282 = saturate(asfloat(r1.xyzw) * float4(g_fogParams.m_outerBB.x, g_fogParams.m_outerBB.y, g_fogParams.m_outerBB.z, g_fogParams.m_outerBB.w).xyzw);
            r1.xyzw = asuint((fxo_shader_fxo_precise_6282)).xyzw;
            r1.xy = asuint((max(asfloat(r1.ywyy), asfloat(r1.xzxx)))).xy;
            r1.x = asuint((max(asfloat(r1.yyyy), asfloat(r1.xxxx)))).x;
            precise float4 fxo_shader_fxo_precise_6641 = mad((-asfloat(r0.yyyy)), (0.001f).xxxx, float4(g_fogParams.m_scatterStartEnabled.x, g_fogParams.m_scatterStartEnabled.y, g_fogParams.m_scatterStartEnabled.z, g_fogParams.m_scatterStartEnabled.w).zzzz);
            r1.y = asuint((fxo_shader_fxo_precise_6641)).y;
            precise float4 fxo_shader_fxo_precise_6922 = saturate(asfloat(r1.yyyy) * float4(g_fogParams.m_scatterStartEnabled.x, g_fogParams.m_scatterStartEnabled.y, g_fogParams.m_scatterStartEnabled.z, g_fogParams.m_scatterStartEnabled.w).wwww);
            r1.y = asuint((fxo_shader_fxo_precise_6922)).y;
            precise float4 fxo_shader_fxo_precise_7193 = asfloat(r1.yyyy) * asfloat(r1.xxxx);
            r1.x = asuint((fxo_shader_fxo_precise_7193)).x;
            r0.w = (r0.wwww & r1.xxxx).w;
            r1.x = asuint((max(float4(g_fogParams.m_scatterColorSunExp.x, g_fogParams.m_scatterColorSunExp.y, g_fogParams.m_scatterColorSunExp.z, g_fogParams.m_scatterColorSunExp.w).wwww, (1e-04f).xxxx))).x;
            precise float4 fxo_shader_fxo_precise_7543 = asfloat(r0.xxyz) + (-float4(g_cameraPos.x, g_cameraPos.y, g_cameraPos.z, g_cameraPos.w).xxyz);
            r1.yzw = asuint((fxo_shader_fxo_precise_7543)).yzw;
            r3.x = asuint((dot(asfloat(r1.yzwy).xyz, asfloat(r1.yzwy).xyz).xxxx)).x;
            r3.y = asuint((rsqrt(asfloat(r3.xxxx)))).y;
            precise float4 fxo_shader_fxo_precise_7848 = asfloat(r1.yzwy) * asfloat(r3.yyyy);
            r4.xyz = asuint((fxo_shader_fxo_precise_7848)).xyz;
            r1.y = asuint((asfloat(((0.001f).xxxx < abs(asfloat(r1.zzzz))) ? 0xffffffffu : 0u))).y;
            r1.y = asuint((asuint(asfloat(r1.yyyy)) != 0u ? asfloat(r1.zzzz) : (0.001f).xxxx)).y;
            precise float4 fxo_shader_fxo_precise_8148 = asfloat(r1.yyyy) * float4(g_fogParams.m_densityHeightFalloffDistance.x, g_fogParams.m_densityHeightFalloffDistance.y, g_fogParams.m_densityHeightFalloffDistance.z, g_fogParams.m_densityHeightFalloffDistance.w).yyyy;
            r1.y = asuint((fxo_shader_fxo_precise_8148)).y;
            r1.z = asuint((exp2((-asfloat(r1.yyyy))))).z;
            precise float4 fxo_shader_fxo_precise_8495 = (-asfloat(r1.zzzz)) + (1.0f).xxxx;
            r1.z = asuint((fxo_shader_fxo_precise_8495)).z;
            precise float4 fxo_shader_fxo_precise_8611 = asfloat(r1.zzzz) * float4(g_fogParamsView.x, g_fogParamsView.y, g_fogParamsView.z, g_fogParamsView.w).xxxx;
            r1.z = asuint((fxo_shader_fxo_precise_8611)).z;
            precise float4 fxo_shader_fxo_precise_8800 = asfloat(r1.zzzz) / asfloat(r1.yyyy);
            r1.y = asuint((fxo_shader_fxo_precise_8800)).y;
            precise float4 fxo_shader_fxo_precise_8918 = mad(asfloat(r3.xxxx), asfloat(r3.yyyy), (-float4(g_fogParams.m_densityHeightFalloffDistance.x, g_fogParams.m_densityHeightFalloffDistance.y, g_fogParams.m_densityHeightFalloffDistance.z, g_fogParams.m_densityHeightFalloffDistance.w).zzzz));
            r1.z = asuint((fxo_shader_fxo_precise_8918)).z;
            r1.z = asuint((max(asfloat(r1.zzzz), (0.0f).xxxx))).z;
            r1.w = asuint((saturate(dot(asfloat(r4.xyzx).xyz, (-float4(g_sunLight.m_dir.x, g_sunLight.m_dir.y, g_sunLight.m_dir.z, 0.0f).xyzx).xyz).xxxx))).w;
            r1.w = asuint((log2(asfloat(r1.wwww)))).w;
            precise float4 fxo_shader_fxo_precise_9497 = asfloat(r1.wwzw) * asfloat(r1.xxyx);
            r1.xz = asuint((fxo_shader_fxo_precise_9497)).xz;
            r1.x = asuint((exp2(asfloat(r1.xxxx)))).x;
            precise float4 fxo_shader_fxo_precise_9664 = asfloat(r1.xxxx) * float4(g_fogParams.m_scatterColorSunExp.x, g_fogParams.m_scatterColorSunExp.y, g_fogParams.m_scatterColorSunExp.z, g_fogParams.m_scatterColorSunExp.w).xyzx;
            r4.xyz = asuint((fxo_shader_fxo_precise_9664)).xyz;
            precise float4 fxo_shader_fxo_precise_9925 = mad(asfloat(r3.xxxx), asfloat(r3.yyyy), (-float4(g_fogParams.m_scatterStartEnabled.x, g_fogParams.m_scatterStartEnabled.y, g_fogParams.m_scatterStartEnabled.z, g_fogParams.m_scatterStartEnabled.w).xxxx));
            r1.x = asuint((fxo_shader_fxo_precise_9925)).x;
            r1.x = asuint((max(asfloat(r1.xxxx), (0.0f).xxxx))).x;
            precise float4 fxo_shader_fxo_precise_10270 = asfloat(r1.xxxx) * asfloat(r1.yyyy);
            r1.x = asuint((fxo_shader_fxo_precise_10270)).x;
            r1.x = asuint((exp2((-asfloat(r1.xxxx))))).x;
            r1.x = asuint((min(asfloat(r1.xxxx), (1.0f).xxxx))).x;
            precise float4 fxo_shader_fxo_precise_10499 = (-asfloat(r1.xxxx)) + (1.0f).xxxx;
            r1.x = asuint((fxo_shader_fxo_precise_10499)).x;
            precise float4 fxo_shader_fxo_precise_10617 = (-asfloat(r1.xxxx)) + (1.0f).xxxx;
            r1.y = asuint((fxo_shader_fxo_precise_10617)).y;
            precise float4 fxo_shader_fxo_precise_10735 = mad(asfloat(r0.wwww), asfloat(r1.yyyy), asfloat(r1.xxxx));
            r1.x = asuint((fxo_shader_fxo_precise_10735)).x;
            precise float4 fxo_shader_fxo_precise_10877 = asfloat(r1.xxxx) * asfloat(r4.xyxz);
            r1.xyw = asuint((fxo_shader_fxo_precise_10877)).xyw;
            r1.z = asuint((exp2((-asfloat(r1.zzzz))))).z;
            r1.z = asuint((min(asfloat(r1.zzzz), (1.0f).xxxx))).z;
            precise float4 fxo_shader_fxo_precise_11110 = (-asfloat(r1.zzzz)) + (1.0f).xxxx;
            r1.z = asuint((fxo_shader_fxo_precise_11110)).z;
            precise float4 fxo_shader_fxo_precise_11228 = (-asfloat(r1.zzzz)) + (1.0f).xxxx;
            r3.y = asuint((fxo_shader_fxo_precise_11228)).y;
            precise float4 fxo_shader_fxo_precise_11346 = mad(asfloat(r0.wwww), asfloat(r3.yyyy), asfloat(r1.zzzz));
            r0.w = asuint((fxo_shader_fxo_precise_11346)).w;
            precise float4 fxo_shader_fxo_precise_11488 = mad(float4(g_fogParams.m_colorEdgeFog.x, g_fogParams.m_colorEdgeFog.y, g_fogParams.m_colorEdgeFog.z, g_fogParams.m_colorEdgeFog.w).xyzx, asfloat(r0.wwww), asfloat(r1.xywx));
            r1.xyz = asuint((fxo_shader_fxo_precise_11488)).xyz;
            precise float4 fxo_shader_fxo_precise_11749 = asfloat(r1.xyzx) * float4(g_fogParams.m_scatterStartEnabled.x, g_fogParams.m_scatterStartEnabled.y, g_fogParams.m_scatterStartEnabled.z, g_fogParams.m_scatterStartEnabled.w).yyyy;
            r1.xyz = asuint((fxo_shader_fxo_precise_11749)).xyz;
            precise float4 fxo_shader_fxo_precise_12016 = mad((-asfloat(r0.wwww)), float4(g_fogParams.m_scatterStartEnabled.x, g_fogParams.m_scatterStartEnabled.y, g_fogParams.m_scatterStartEnabled.z, g_fogParams.m_scatterStartEnabled.w).yyyy, (1.0f).xxxx);
            r1.w = asuint((fxo_shader_fxo_precise_12016)).w;
        }
        else {
            r0.w = asuint((asfloat((float4(0.0f, 0.0f, 0.0f, 0.0f) != float4(g_fogParams.m_colorEdgeFog.x, g_fogParams.m_colorEdgeFog.y, g_fogParams.m_colorEdgeFog.z, g_fogParams.m_colorEdgeFog.w).wwww) ? 0xffffffffu : 0u))).w;
            precise float4 fxo_shader_fxo_precise_4548 = asfloat(r0.xzxz) + (-float4(g_fogParams.m_innerBB.x, g_fogParams.m_innerBB.y, g_fogParams.m_innerBB.z, g_fogParams.m_innerBB.w).xyzw);
            r1.xyzw = asuint((fxo_shader_fxo_precise_4548)).xyzw;
            precise float4 fxo_shader_fxo_precise_4770 = saturate(asfloat(r1.xyzw) * float4(g_fogParams.m_outerBB.x, g_fogParams.m_outerBB.y, g_fogParams.m_outerBB.z, g_fogParams.m_outerBB.w).xyzw);
            r1.xyzw = asuint((fxo_shader_fxo_precise_4770)).xyzw;
            r1.xy = asuint((max(asfloat(r1.ywyy), asfloat(r1.xzxx)))).xy;
            r1.x = asuint((max(asfloat(r1.yyyy), asfloat(r1.xxxx)))).x;
            precise float4 fxo_shader_fxo_precise_5129 = mad((-asfloat(r0.yyyy)), (0.001f).xxxx, float4(g_fogParams.m_scatterStartEnabled.x, g_fogParams.m_scatterStartEnabled.y, g_fogParams.m_scatterStartEnabled.z, g_fogParams.m_scatterStartEnabled.w).zzzz);
            r1.y = asuint((fxo_shader_fxo_precise_5129)).y;
            precise float4 fxo_shader_fxo_precise_5410 = saturate(asfloat(r1.yyyy) * float4(g_fogParams.m_scatterStartEnabled.x, g_fogParams.m_scatterStartEnabled.y, g_fogParams.m_scatterStartEnabled.z, g_fogParams.m_scatterStartEnabled.w).wwww);
            r1.y = asuint((fxo_shader_fxo_precise_5410)).y;
            precise float4 fxo_shader_fxo_precise_5681 = asfloat(r1.yyyy) * asfloat(r1.xxxx);
            r1.x = asuint((fxo_shader_fxo_precise_5681)).x;
            r0.w = (r0.wwww & r1.xxxx).w;
            r1.x = asuint((max(float4(g_fogParams.m_scatterColorSunExp.x, g_fogParams.m_scatterColorSunExp.y, g_fogParams.m_scatterColorSunExp.z, g_fogParams.m_scatterColorSunExp.w).wwww, (1e-04f).xxxx))).x;
            precise float4 fxo_shader_fxo_precise_6031 = asfloat(r0.xxyz) + (-float4(g_cameraPos.x, g_cameraPos.y, g_cameraPos.z, g_cameraPos.w).xxyz);
            r1.yzw = asuint((fxo_shader_fxo_precise_6031)).yzw;
            r3.x = asuint((dot(asfloat(r1.yzwy).xyz, asfloat(r1.yzwy).xyz).xxxx)).x;
            r3.y = asuint((rsqrt(asfloat(r3.xxxx)))).y;
            precise float4 fxo_shader_fxo_precise_6336 = asfloat(r1.yzwy) * asfloat(r3.yyyy);
            r4.xyz = asuint((fxo_shader_fxo_precise_6336)).xyz;
            r1.y = asuint((asfloat(((0.001f).xxxx < abs(asfloat(r1.zzzz))) ? 0xffffffffu : 0u))).y;
            r1.y = asuint((asuint(asfloat(r1.yyyy)) != 0u ? asfloat(r1.zzzz) : (0.001f).xxxx)).y;
            precise float4 fxo_shader_fxo_precise_6636 = asfloat(r1.yyyy) * float4(g_fogParams.m_densityHeightFalloffDistance.x, g_fogParams.m_densityHeightFalloffDistance.y, g_fogParams.m_densityHeightFalloffDistance.z, g_fogParams.m_densityHeightFalloffDistance.w).yyyy;
            r1.y = asuint((fxo_shader_fxo_precise_6636)).y;
            r1.z = asuint((exp2((-asfloat(r1.yyyy))))).z;
            precise float4 fxo_shader_fxo_precise_6983 = (-asfloat(r1.zzzz)) + (1.0f).xxxx;
            r1.z = asuint((fxo_shader_fxo_precise_6983)).z;
            precise float4 fxo_shader_fxo_precise_7099 = asfloat(r1.zzzz) * float4(g_fogParamsView.x, g_fogParamsView.y, g_fogParamsView.z, g_fogParamsView.w).xxxx;
            r1.z = asuint((fxo_shader_fxo_precise_7099)).z;
            precise float4 fxo_shader_fxo_precise_7288 = asfloat(r1.zzzz) / asfloat(r1.yyyy);
            r1.y = asuint((fxo_shader_fxo_precise_7288)).y;
            precise float4 fxo_shader_fxo_precise_7406 = mad(asfloat(r3.xxxx), asfloat(r3.yyyy), (-float4(g_fogParams.m_densityHeightFalloffDistance.x, g_fogParams.m_densityHeightFalloffDistance.y, g_fogParams.m_densityHeightFalloffDistance.z, g_fogParams.m_densityHeightFalloffDistance.w).zzzz));
            r1.z = asuint((fxo_shader_fxo_precise_7406)).z;
            r1.z = asuint((max(asfloat(r1.zzzz), (0.0f).xxxx))).z;
            r1.w = asuint((saturate(dot(asfloat(r4.xyzx).xyz, (-float4(g_sunLight.m_dir.x, g_sunLight.m_dir.y, g_sunLight.m_dir.z, 0.0f).xyzx).xyz).xxxx))).w;
            r1.w = asuint((log2(asfloat(r1.wwww)))).w;
            precise float4 fxo_shader_fxo_precise_7985 = asfloat(r1.wwzw) * asfloat(r1.xxyx);
            r1.xz = asuint((fxo_shader_fxo_precise_7985)).xz;
            r1.x = asuint((exp2(asfloat(r1.xxxx)))).x;
            precise float4 fxo_shader_fxo_precise_8152 = asfloat(r1.xxxx) * float4(g_fogParams.m_scatterColorSunExp.x, g_fogParams.m_scatterColorSunExp.y, g_fogParams.m_scatterColorSunExp.z, g_fogParams.m_scatterColorSunExp.w).xyzx;
            r4.xyz = asuint((fxo_shader_fxo_precise_8152)).xyz;
            precise float4 fxo_shader_fxo_precise_8413 = mad(asfloat(r3.xxxx), asfloat(r3.yyyy), (-float4(g_fogParams.m_scatterStartEnabled.x, g_fogParams.m_scatterStartEnabled.y, g_fogParams.m_scatterStartEnabled.z, g_fogParams.m_scatterStartEnabled.w).xxxx));
            r1.x = asuint((fxo_shader_fxo_precise_8413)).x;
            r1.x = asuint((max(asfloat(r1.xxxx), (0.0f).xxxx))).x;
            precise float4 fxo_shader_fxo_precise_8758 = asfloat(r1.xxxx) * asfloat(r1.yyyy);
            r1.x = asuint((fxo_shader_fxo_precise_8758)).x;
            r1.x = asuint((exp2((-asfloat(r1.xxxx))))).x;
            r1.x = asuint((min(asfloat(r1.xxxx), (1.0f).xxxx))).x;
            precise float4 fxo_shader_fxo_precise_8985 = (-asfloat(r1.xxxx)) + (1.0f).xxxx;
            r1.x = asuint((fxo_shader_fxo_precise_8985)).x;
            precise float4 fxo_shader_fxo_precise_9101 = (-asfloat(r1.xxxx)) + (1.0f).xxxx;
            r1.y = asuint((fxo_shader_fxo_precise_9101)).y;
            precise float4 fxo_shader_fxo_precise_9217 = mad(asfloat(r0.wwww), asfloat(r1.yyyy), asfloat(r1.xxxx));
            r1.x = asuint((fxo_shader_fxo_precise_9217)).x;
            precise float4 fxo_shader_fxo_precise_9357 = asfloat(r1.xxxx) * asfloat(r4.xyxz);
            r1.xyw = asuint((fxo_shader_fxo_precise_9357)).xyw;
            r1.z = asuint((exp2((-asfloat(r1.zzzz))))).z;
            r1.z = asuint((min(asfloat(r1.zzzz), (1.0f).xxxx))).z;
            precise float4 fxo_shader_fxo_precise_9588 = (-asfloat(r1.zzzz)) + (1.0f).xxxx;
            r1.z = asuint((fxo_shader_fxo_precise_9588)).z;
            precise float4 fxo_shader_fxo_precise_9704 = (-asfloat(r1.zzzz)) + (1.0f).xxxx;
            r3.y = asuint((fxo_shader_fxo_precise_9704)).y;
            precise float4 fxo_shader_fxo_precise_9820 = mad(asfloat(r0.wwww), asfloat(r3.yyyy), asfloat(r1.zzzz));
            r0.w = asuint((fxo_shader_fxo_precise_9820)).w;
            precise float4 fxo_shader_fxo_precise_9960 = mad(float4(g_fogParams.m_colorEdgeFog.x, g_fogParams.m_colorEdgeFog.y, g_fogParams.m_colorEdgeFog.z, g_fogParams.m_colorEdgeFog.w).xyzx, asfloat(r0.wwww), asfloat(r1.xywx));
            r1.xyz = asuint((fxo_shader_fxo_precise_9960)).xyz;
            precise float4 fxo_shader_fxo_precise_10219 = asfloat(r1.xyzx) * float4(g_fogParams.m_scatterStartEnabled.x, g_fogParams.m_scatterStartEnabled.y, g_fogParams.m_scatterStartEnabled.z, g_fogParams.m_scatterStartEnabled.w).yyyy;
            r1.xyz = asuint((fxo_shader_fxo_precise_10219)).xyz;
            precise float4 fxo_shader_fxo_precise_10486 = mad((-asfloat(r0.wwww)), float4(g_fogParams.m_scatterStartEnabled.x, g_fogParams.m_scatterStartEnabled.y, g_fogParams.m_scatterStartEnabled.z, g_fogParams.m_scatterStartEnabled.w).yyyy, (1.0f).xxxx);
            r1.w = asuint((fxo_shader_fxo_precise_10486)).w;
        }
    }
    else {
        if (fxo_selection0 == true) {
            r0.w = asuint((asfloat((float4(0.0f, 0.0f, 0.0f, 0.0f) != float4(g_fogParams.m_colorEdgeFog.x, g_fogParams.m_colorEdgeFog.y, g_fogParams.m_colorEdgeFog.z, g_fogParams.m_colorEdgeFog.w).wwww) ? 0xffffffffu : 0u))).w;
            precise float4 fxo_shader_fxo_precise_4762 = asfloat(r0.xzxz) + (-float4(g_fogParams.m_innerBB.x, g_fogParams.m_innerBB.y, g_fogParams.m_innerBB.z, g_fogParams.m_innerBB.w).xyzw);
            r3.xyzw = asuint((fxo_shader_fxo_precise_4762)).xyzw;
            precise float4 fxo_shader_fxo_precise_4984 = saturate(asfloat(r3.xyzw) * float4(g_fogParams.m_outerBB.x, g_fogParams.m_outerBB.y, g_fogParams.m_outerBB.z, g_fogParams.m_outerBB.w).xyzw);
            r3.xyzw = asuint((fxo_shader_fxo_precise_4984)).xyzw;
            r1.xy = asuint((max(asfloat(r3.ywyy), asfloat(r3.xzxx)))).xy;
            r1.x = asuint((max(asfloat(r1.yyyy), asfloat(r1.xxxx)))).x;
            precise float4 fxo_shader_fxo_precise_5343 = mad((-asfloat(r0.yyyy)), (0.001f).xxxx, float4(g_fogParams.m_scatterStartEnabled.x, g_fogParams.m_scatterStartEnabled.y, g_fogParams.m_scatterStartEnabled.z, g_fogParams.m_scatterStartEnabled.w).zzzz);
            r1.y = asuint((fxo_shader_fxo_precise_5343)).y;
            precise float4 fxo_shader_fxo_precise_5624 = saturate(asfloat(r1.yyyy) * float4(g_fogParams.m_scatterStartEnabled.x, g_fogParams.m_scatterStartEnabled.y, g_fogParams.m_scatterStartEnabled.z, g_fogParams.m_scatterStartEnabled.w).wwww);
            r1.y = asuint((fxo_shader_fxo_precise_5624)).y;
            precise float4 fxo_shader_fxo_precise_5895 = asfloat(r1.yyyy) * asfloat(r1.xxxx);
            r1.x = asuint((fxo_shader_fxo_precise_5895)).x;
            r0.w = (r0.wwww & r1.xxxx).w;
            r1.x = asuint((max(float4(g_fogParams.m_scatterColorSunExp.x, g_fogParams.m_scatterColorSunExp.y, g_fogParams.m_scatterColorSunExp.z, g_fogParams.m_scatterColorSunExp.w).wwww, (1e-04f).xxxx))).x;
            precise float4 fxo_shader_fxo_precise_6245 = asfloat(r0.xyzx) + (-float4(g_cameraPos.x, g_cameraPos.y, g_cameraPos.z, g_cameraPos.w).xyzx);
            r3.xyz = asuint((fxo_shader_fxo_precise_6245)).xyz;
            r1.y = asuint((dot(asfloat(r3.xyzx).xyz, asfloat(r3.xyzx).xyz).xxxx)).y;
            r1.z = asuint((rsqrt(asfloat(r1.yyyy)))).z;
            precise float4 fxo_shader_fxo_precise_6550 = asfloat(r1.zzzz) * asfloat(r3.xxyz);
            r3.xzw = asuint((fxo_shader_fxo_precise_6550)).xzw;
            r4.x = asuint((asfloat(((0.001f).xxxx < abs(asfloat(r3.yyyy))) ? 0xffffffffu : 0u))).x;
            r3.y = asuint((asuint(asfloat(r4.xxxx)) != 0u ? asfloat(r3.yyyy) : (0.001f).xxxx)).y;
            precise float4 fxo_shader_fxo_precise_6850 = asfloat(r3.yyyy) * float4(g_fogParams.m_densityHeightFalloffDistance.x, g_fogParams.m_densityHeightFalloffDistance.y, g_fogParams.m_densityHeightFalloffDistance.z, g_fogParams.m_densityHeightFalloffDistance.w).yyyy;
            r3.y = asuint((fxo_shader_fxo_precise_6850)).y;
            r4.x = asuint((exp2((-asfloat(r3.yyyy))))).x;
            precise float4 fxo_shader_fxo_precise_7197 = (-asfloat(r4.xxxx)) + (1.0f).xxxx;
            r4.x = asuint((fxo_shader_fxo_precise_7197)).x;
            precise float4 fxo_shader_fxo_precise_7313 = asfloat(r4.xxxx) * float4(g_fogParamsView.x, g_fogParamsView.y, g_fogParamsView.z, g_fogParamsView.w).xxxx;
            r4.x = asuint((fxo_shader_fxo_precise_7313)).x;
            precise float4 fxo_shader_fxo_precise_7502 = asfloat(r4.xxxx) / asfloat(r3.yyyy);
            r3.y = asuint((fxo_shader_fxo_precise_7502)).y;
            precise float4 fxo_shader_fxo_precise_7620 = mad(asfloat(r1.yyyy), asfloat(r1.zzzz), (-float4(g_fogParams.m_densityHeightFalloffDistance.x, g_fogParams.m_densityHeightFalloffDistance.y, g_fogParams.m_densityHeightFalloffDistance.z, g_fogParams.m_densityHeightFalloffDistance.w).zzzz));
            r4.x = asuint((fxo_shader_fxo_precise_7620)).x;
            r4.x = asuint((max(asfloat(r4.xxxx), (0.0f).xxxx))).x;
            precise float4 fxo_shader_fxo_precise_8001 = asfloat(r3.yyyy) * asfloat(r4.xxxx);
            r4.x = asuint((fxo_shader_fxo_precise_8001)).x;
            r3.x = asuint((saturate(dot(asfloat(r3.xzwx).xyz, (-float4(g_sunLight.m_dir.x, g_sunLight.m_dir.y, g_sunLight.m_dir.z, 0.0f).xyzx).xyz).xxxx))).x;
            r3.x = asuint((log2(asfloat(r3.xxxx)))).x;
            precise float4 fxo_shader_fxo_precise_8317 = asfloat(r1.xxxx) * asfloat(r3.xxxx);
            r1.x = asuint((fxo_shader_fxo_precise_8317)).x;
            r1.x = asuint((exp2(asfloat(r1.xxxx)))).x;
            precise float4 fxo_shader_fxo_precise_8482 = asfloat(r1.xxxx) * float4(g_fogParams.m_scatterColorSunExp.x, g_fogParams.m_scatterColorSunExp.y, g_fogParams.m_scatterColorSunExp.z, g_fogParams.m_scatterColorSunExp.w).xxyz;
            r3.xzw = asuint((fxo_shader_fxo_precise_8482)).xzw;
            precise float4 fxo_shader_fxo_precise_8743 = mad(asfloat(r1.yyyy), asfloat(r1.zzzz), (-float4(g_fogParams.m_scatterStartEnabled.x, g_fogParams.m_scatterStartEnabled.y, g_fogParams.m_scatterStartEnabled.z, g_fogParams.m_scatterStartEnabled.w).xxxx));
            r1.x = asuint((fxo_shader_fxo_precise_8743)).x;
            r1.x = asuint((max(asfloat(r1.xxxx), (0.0f).xxxx))).x;
            precise float4 fxo_shader_fxo_precise_9088 = asfloat(r1.xxxx) * asfloat(r3.yyyy);
            r1.x = asuint((fxo_shader_fxo_precise_9088)).x;
            r1.x = asuint((exp2((-asfloat(r1.xxxx))))).x;
            r1.x = asuint((min(asfloat(r1.xxxx), (1.0f).xxxx))).x;
            precise float4 fxo_shader_fxo_precise_9315 = (-asfloat(r1.xxxx)) + (1.0f).xxxx;
            r1.x = asuint((fxo_shader_fxo_precise_9315)).x;
            precise float4 fxo_shader_fxo_precise_9431 = (-asfloat(r1.xxxx)) + (1.0f).xxxx;
            r1.z = asuint((fxo_shader_fxo_precise_9431)).z;
            precise float4 fxo_shader_fxo_precise_9547 = mad(asfloat(r0.wwww), asfloat(r1.zzzz), asfloat(r1.xxxx));
            r1.x = asuint((fxo_shader_fxo_precise_9547)).x;
            precise float4 fxo_shader_fxo_precise_9687 = asfloat(r1.xxxx) * asfloat(r3.xzwx);
            r3.xyz = asuint((fxo_shader_fxo_precise_9687)).xyz;
            r1.x = asuint((exp2((-asfloat(r4.xxxx))))).x;
            r1.x = asuint((min(asfloat(r1.xxxx), (1.0f).xxxx))).x;
            precise float4 fxo_shader_fxo_precise_9918 = (-asfloat(r1.xxxx)) + (1.0f).xxxx;
            r1.x = asuint((fxo_shader_fxo_precise_9918)).x;
            precise float4 fxo_shader_fxo_precise_10034 = (-asfloat(r1.xxxx)) + (1.0f).xxxx;
            r1.z = asuint((fxo_shader_fxo_precise_10034)).z;
            precise float4 fxo_shader_fxo_precise_10152 = mad(asfloat(r0.wwww), asfloat(r1.zzzz), asfloat(r1.xxxx));
            r0.w = asuint((fxo_shader_fxo_precise_10152)).w;
            precise float4 fxo_shader_fxo_precise_10294 = mad(float4(g_fogParams.m_colorEdgeFog.x, g_fogParams.m_colorEdgeFog.y, g_fogParams.m_colorEdgeFog.z, g_fogParams.m_colorEdgeFog.w).xyzx, asfloat(r0.wwww), asfloat(r3.xyzx));
            r3.xyz = asuint((fxo_shader_fxo_precise_10294)).xyz;
            precise float4 fxo_shader_fxo_precise_10555 = asfloat(r3.xyzx) * float4(g_fogParams.m_scatterStartEnabled.x, g_fogParams.m_scatterStartEnabled.y, g_fogParams.m_scatterStartEnabled.z, g_fogParams.m_scatterStartEnabled.w).yyyy;
            r3.xyz = asuint((fxo_shader_fxo_precise_10555)).xyz;
            precise float4 fxo_shader_fxo_precise_10822 = mad((-asfloat(r0.wwww)), float4(g_fogParams.m_scatterStartEnabled.x, g_fogParams.m_scatterStartEnabled.y, g_fogParams.m_scatterStartEnabled.z, g_fogParams.m_scatterStartEnabled.w).yyyy, (1.0f).xxxx);
            r3.w = asuint((fxo_shader_fxo_precise_10822)).w;
        }
        else {
            r2.xy = asuint((max(asfloat(r2.ywyy), asfloat(r2.xzxx)))).xy;
            r2.x = asuint((max(asfloat(r2.yyyy), asfloat(r2.xxxx)))).x;
            precise float4 fxo_shader_fxo_precise_2550 = mad((-asfloat(r0.yyyy)), (0.001f).xxxx, float4(g_fogParams.m_scatterStartEnabled.x, g_fogParams.m_scatterStartEnabled.y, g_fogParams.m_scatterStartEnabled.z, g_fogParams.m_scatterStartEnabled.w).zzzz);
            r2.y = asuint((fxo_shader_fxo_precise_2550)).y;
            precise float4 fxo_shader_fxo_precise_2830 = saturate(asfloat(r2.yyyy) * float4(g_fogParams.m_scatterStartEnabled.x, g_fogParams.m_scatterStartEnabled.y, g_fogParams.m_scatterStartEnabled.z, g_fogParams.m_scatterStartEnabled.w).wwww);
            r2.y = asuint((fxo_shader_fxo_precise_2830)).y;
            precise float4 fxo_shader_fxo_precise_3101 = asfloat(r2.yyyy) * asfloat(r2.xxxx);
            r2.x = asuint((fxo_shader_fxo_precise_3101)).x;
            r0.w = (r0.wwww & r2.xxxx).w;
            r2.x = asuint((max(float4(g_fogParams.m_scatterColorSunExp.x, g_fogParams.m_scatterColorSunExp.y, g_fogParams.m_scatterColorSunExp.z, g_fogParams.m_scatterColorSunExp.w).wwww, (1e-04f).xxxx))).x;
            precise float4 fxo_shader_fxo_precise_3450 = asfloat(r0.xxyz) + (-float4(g_cameraPos.x, g_cameraPos.y, g_cameraPos.z, g_cameraPos.w).xxyz);
            r2.yzw = asuint((fxo_shader_fxo_precise_3450)).yzw;
            r3.x = asuint((dot(asfloat(r2.yzwy).xyz, asfloat(r2.yzwy).xyz).xxxx)).x;
            r3.y = asuint((rsqrt(asfloat(r3.xxxx)))).y;
            precise float4 fxo_shader_fxo_precise_3755 = asfloat(r2.yzwy) * asfloat(r3.yyyy);
            r4.xyz = asuint((fxo_shader_fxo_precise_3755)).xyz;
            r2.y = asuint((asfloat(((0.001f).xxxx < abs(asfloat(r2.zzzz))) ? 0xffffffffu : 0u))).y;
            r2.y = asuint((asuint(asfloat(r2.yyyy)) != 0u ? asfloat(r2.zzzz) : (0.001f).xxxx)).y;
            precise float4 fxo_shader_fxo_precise_4053 = asfloat(r2.yyyy) * float4(g_fogParams.m_densityHeightFalloffDistance.x, g_fogParams.m_densityHeightFalloffDistance.y, g_fogParams.m_densityHeightFalloffDistance.z, g_fogParams.m_densityHeightFalloffDistance.w).yyyy;
            r2.y = asuint((fxo_shader_fxo_precise_4053)).y;
            r2.z = asuint((exp2((-asfloat(r2.yyyy))))).z;
            precise float4 fxo_shader_fxo_precise_4400 = (-asfloat(r2.zzzz)) + (1.0f).xxxx;
            r2.z = asuint((fxo_shader_fxo_precise_4400)).z;
            precise float4 fxo_shader_fxo_precise_4515 = asfloat(r2.zzzz) * float4(g_fogParamsView.x, g_fogParamsView.y, g_fogParamsView.z, g_fogParamsView.w).xxxx;
            r2.z = asuint((fxo_shader_fxo_precise_4515)).z;
            precise float4 fxo_shader_fxo_precise_4704 = asfloat(r2.zzzz) / asfloat(r2.yyyy);
            r2.y = asuint((fxo_shader_fxo_precise_4704)).y;
            precise float4 fxo_shader_fxo_precise_4822 = mad(asfloat(r3.xxxx), asfloat(r3.yyyy), (-float4(g_fogParams.m_densityHeightFalloffDistance.x, g_fogParams.m_densityHeightFalloffDistance.y, g_fogParams.m_densityHeightFalloffDistance.z, g_fogParams.m_densityHeightFalloffDistance.w).zzzz));
            r2.z = asuint((fxo_shader_fxo_precise_4822)).z;
            r2.z = asuint((max(asfloat(r2.zzzz), (0.0f).xxxx))).z;
            r2.w = asuint((saturate(dot(asfloat(r4.xyzx).xyz, (-float4(g_sunLight.m_dir.x, g_sunLight.m_dir.y, g_sunLight.m_dir.z, 0.0f).xyzx).xyz).xxxx))).w;
            r2.w = asuint((log2(asfloat(r2.wwww)))).w;
            precise float4 fxo_shader_fxo_precise_5400 = asfloat(r2.wwzw) * asfloat(r2.xxyx);
            r2.xz = asuint((fxo_shader_fxo_precise_5400)).xz;
            r2.x = asuint((exp2(asfloat(r2.xxxx)))).x;
            precise float4 fxo_shader_fxo_precise_5567 = asfloat(r2.xxxx) * float4(g_fogParams.m_scatterColorSunExp.x, g_fogParams.m_scatterColorSunExp.y, g_fogParams.m_scatterColorSunExp.z, g_fogParams.m_scatterColorSunExp.w).xyzx;
            r4.xyz = asuint((fxo_shader_fxo_precise_5567)).xyz;
            precise float4 fxo_shader_fxo_precise_5828 = mad(asfloat(r3.xxxx), asfloat(r3.yyyy), (-float4(g_fogParams.m_scatterStartEnabled.x, g_fogParams.m_scatterStartEnabled.y, g_fogParams.m_scatterStartEnabled.z, g_fogParams.m_scatterStartEnabled.w).xxxx));
            r2.x = asuint((fxo_shader_fxo_precise_5828)).x;
            r2.x = asuint((max(asfloat(r2.xxxx), (0.0f).xxxx))).x;
            precise float4 fxo_shader_fxo_precise_6173 = asfloat(r2.xxxx) * asfloat(r2.yyyy);
            r2.x = asuint((fxo_shader_fxo_precise_6173)).x;
            r2.x = asuint((exp2((-asfloat(r2.xxxx))))).x;
            r2.x = asuint((min(asfloat(r2.xxxx), (1.0f).xxxx))).x;
            precise float4 fxo_shader_fxo_precise_6400 = (-asfloat(r2.xxxx)) + (1.0f).xxxx;
            r2.x = asuint((fxo_shader_fxo_precise_6400)).x;
            precise float4 fxo_shader_fxo_precise_6516 = (-asfloat(r2.xxxx)) + (1.0f).xxxx;
            r2.y = asuint((fxo_shader_fxo_precise_6516)).y;
            precise float4 fxo_shader_fxo_precise_6632 = mad(asfloat(r0.wwww), asfloat(r2.yyyy), asfloat(r2.xxxx));
            r2.x = asuint((fxo_shader_fxo_precise_6632)).x;
            precise float4 fxo_shader_fxo_precise_6772 = asfloat(r2.xxxx) * asfloat(r4.xyxz);
            r2.xyw = asuint((fxo_shader_fxo_precise_6772)).xyw;
            r2.z = asuint((exp2((-asfloat(r2.zzzz))))).z;
            r2.z = asuint((min(asfloat(r2.zzzz), (1.0f).xxxx))).z;
            precise float4 fxo_shader_fxo_precise_7003 = (-asfloat(r2.zzzz)) + (1.0f).xxxx;
            r2.z = asuint((fxo_shader_fxo_precise_7003)).z;
            precise float4 fxo_shader_fxo_precise_7119 = (-asfloat(r2.zzzz)) + (1.0f).xxxx;
            r3.y = asuint((fxo_shader_fxo_precise_7119)).y;
            precise float4 fxo_shader_fxo_precise_7235 = mad(asfloat(r0.wwww), asfloat(r3.yyyy), asfloat(r2.zzzz));
            r0.w = asuint((fxo_shader_fxo_precise_7235)).w;
            precise float4 fxo_shader_fxo_precise_7375 = mad(float4(g_fogParams.m_colorEdgeFog.x, g_fogParams.m_colorEdgeFog.y, g_fogParams.m_colorEdgeFog.z, g_fogParams.m_colorEdgeFog.w).xyzx, asfloat(r0.wwww), asfloat(r2.xywx));
            r2.xyz = asuint((fxo_shader_fxo_precise_7375)).xyz;
            precise float4 fxo_shader_fxo_precise_7634 = asfloat(r2.xyzx) * float4(g_fogParams.m_scatterStartEnabled.x, g_fogParams.m_scatterStartEnabled.y, g_fogParams.m_scatterStartEnabled.z, g_fogParams.m_scatterStartEnabled.w).yyyy;
            r2.xyz = asuint((fxo_shader_fxo_precise_7634)).xyz;
            precise float4 fxo_shader_fxo_precise_7899 = mad((-asfloat(r0.wwww)), float4(g_fogParams.m_scatterStartEnabled.x, g_fogParams.m_scatterStartEnabled.y, g_fogParams.m_scatterStartEnabled.z, g_fogParams.m_scatterStartEnabled.w).yyyy, (1.0f).xxxx);
            r2.w = asuint((fxo_shader_fxo_precise_7899)).w;
        }
    }
    if (asuint((float4(g_volumetricFogParams.fogStart, g_volumetricFogParams.fogDistance, asfloat(g_volumetricFogParams.fogTextureDepth), asfloat(g_volumetricFogParams.fogEnabled)).wwww).x) != 0u) {
        if (fxo_selection1 == true) {
            if (fxo_selection0 == true) {
                r0.w = asuint((sqrt(asfloat(r3.xxxx)))).w;
                precise float4 fxo_shader_fxo_precise_12549 = asfloat(r0.wwww) / float4(g_volumetricFogParams.fogStart, g_volumetricFogParams.fogDistance, asfloat(g_volumetricFogParams.fogTextureDepth), asfloat(g_volumetricFogParams.fogEnabled)).yyyy;
                r0.w = asuint((fxo_shader_fxo_precise_12549)).w;
                precise float4 fxo_shader_fxo_precise_12830 = asfloat(r0.yyyy) * float4(g_jitteredViewProjMat[1][0], g_jitteredViewProjMat[1][1], g_jitteredViewProjMat[1][2], g_jitteredViewProjMat[1][3]).xywx;
                r3.xyz = asuint((fxo_shader_fxo_precise_12830)).xyz;
                precise float4 fxo_shader_fxo_precise_13073 = mad(asfloat(r0.xxxx), float4(g_jitteredViewProjMat[0][0], g_jitteredViewProjMat[0][1], g_jitteredViewProjMat[0][2], g_jitteredViewProjMat[0][3]).xywx, asfloat(r3.xyzx));
                r3.xyz = asuint((fxo_shader_fxo_precise_13073)).xyz;
                precise float4 fxo_shader_fxo_precise_13338 = mad(asfloat(r0.zzzz), float4(g_jitteredViewProjMat[2][0], g_jitteredViewProjMat[2][1], g_jitteredViewProjMat[2][2], g_jitteredViewProjMat[2][3]).xywx, asfloat(r3.xyzx));
                r0.xyz = asuint((fxo_shader_fxo_precise_13338)).xyz;
                precise float4 fxo_shader_fxo_precise_13603 = asfloat(r0.xyzx) + float4(g_jitteredViewProjMat[3][0], g_jitteredViewProjMat[3][1], g_jitteredViewProjMat[3][2], g_jitteredViewProjMat[3][3]).xywx;
                r0.xyz = asuint((fxo_shader_fxo_precise_13603)).xyz;
                precise float4 fxo_shader_fxo_precise_13846 = asfloat(r0.xyxx) / asfloat(r0.zzzz);
                r0.xy = asuint((fxo_shader_fxo_precise_13846)).xy;
                precise float4 fxo_shader_fxo_precise_13976 = saturate(mad(asfloat(r0.xyxx), float4(0.5f, -0.5f, 0.0f, 0.0f), float4(0.5f, 0.5f, 0.0f, 0.0f)));
                r0.xy = asuint((fxo_shader_fxo_precise_13976)).xy;
                r3.x = asuint((float4(asuint(float4(g_volumetricFogParams.fogStart, g_volumetricFogParams.fogDistance, asfloat(g_volumetricFogParams.fogTextureDepth), asfloat(g_volumetricFogParams.fogEnabled)).zzzz)))).x;
                precise float4 fxo_shader_fxo_precise_14380 = asfloat(r0.wwww) * asfloat(r3.xxxx);
                r0.w = asuint((fxo_shader_fxo_precise_14380)).w;
                precise float4 fxo_shader_fxo_precise_14508 = asfloat(r0.wwww) / float4(g_volumetricFogParams.curveCConst, g_volumetricFogParams.curvePConst, 0.0f, 0.0f).xxxx;
                r0.w = asuint((fxo_shader_fxo_precise_14508)).w;
                precise float4 fxo_shader_fxo_precise_14713 = asfloat(r0.wwww) + (1.0f).xxxx;
                r0.w = asuint((fxo_shader_fxo_precise_14713)).w;
            }
            else {
                r0.w = asuint((sqrt(asfloat(r3.xxxx)))).w;
                precise float4 fxo_shader_fxo_precise_11019 = asfloat(r0.wwww) / float4(g_volumetricFogParams.fogStart, g_volumetricFogParams.fogDistance, asfloat(g_volumetricFogParams.fogTextureDepth), asfloat(g_volumetricFogParams.fogEnabled)).yyyy;
                r0.w = asuint((fxo_shader_fxo_precise_11019)).w;
                precise float4 fxo_shader_fxo_precise_11300 = asfloat(r0.yyyy) * float4(g_jitteredViewProjMat[1][0], g_jitteredViewProjMat[1][1], g_jitteredViewProjMat[1][2], g_jitteredViewProjMat[1][3]).xywx;
                r3.xyz = asuint((fxo_shader_fxo_precise_11300)).xyz;
                precise float4 fxo_shader_fxo_precise_11543 = mad(asfloat(r0.xxxx), float4(g_jitteredViewProjMat[0][0], g_jitteredViewProjMat[0][1], g_jitteredViewProjMat[0][2], g_jitteredViewProjMat[0][3]).xywx, asfloat(r3.xyzx));
                r3.xyz = asuint((fxo_shader_fxo_precise_11543)).xyz;
                precise float4 fxo_shader_fxo_precise_11808 = mad(asfloat(r0.zzzz), float4(g_jitteredViewProjMat[2][0], g_jitteredViewProjMat[2][1], g_jitteredViewProjMat[2][2], g_jitteredViewProjMat[2][3]).xywx, asfloat(r3.xyzx));
                r0.xyz = asuint((fxo_shader_fxo_precise_11808)).xyz;
                precise float4 fxo_shader_fxo_precise_12073 = asfloat(r0.xyzx) + float4(g_jitteredViewProjMat[3][0], g_jitteredViewProjMat[3][1], g_jitteredViewProjMat[3][2], g_jitteredViewProjMat[3][3]).xywx;
                r0.xyz = asuint((fxo_shader_fxo_precise_12073)).xyz;
                precise float4 fxo_shader_fxo_precise_12316 = asfloat(r0.xyxx) / asfloat(r0.zzzz);
                r0.xy = asuint((fxo_shader_fxo_precise_12316)).xy;
                precise float4 fxo_shader_fxo_precise_12446 = saturate(mad(asfloat(r0.xyxx), float4(0.5f, -0.5f, 0.0f, 0.0f), float4(0.5f, 0.5f, 0.0f, 0.0f)));
                r0.xy = asuint((fxo_shader_fxo_precise_12446)).xy;
                r3.x = asuint((float4(asuint(float4(g_volumetricFogParams.fogStart, g_volumetricFogParams.fogDistance, asfloat(g_volumetricFogParams.fogTextureDepth), asfloat(g_volumetricFogParams.fogEnabled)).zzzz)))).x;
                precise float4 fxo_shader_fxo_precise_12850 = asfloat(r0.wwww) * asfloat(r3.xxxx);
                r0.w = asuint((fxo_shader_fxo_precise_12850)).w;
                precise float4 fxo_shader_fxo_precise_12978 = asfloat(r0.wwww) / float4(g_volumetricFogParams.curveCConst, g_volumetricFogParams.curvePConst, 0.0f, 0.0f).xxxx;
                r0.w = asuint((fxo_shader_fxo_precise_12978)).w;
                precise float4 fxo_shader_fxo_precise_13183 = asfloat(r0.wwww) + (1.0f).xxxx;
                r0.w = asuint((fxo_shader_fxo_precise_13183)).w;
            }
        }
        else {
            if (fxo_selection0 == true) {
                r0.w = asuint((sqrt(asfloat(r1.yyyy)))).w;
                precise float4 fxo_shader_fxo_precise_11355 = asfloat(r0.wwww) / float4(g_volumetricFogParams.fogStart, g_volumetricFogParams.fogDistance, asfloat(g_volumetricFogParams.fogTextureDepth), asfloat(g_volumetricFogParams.fogEnabled)).yyyy;
                r0.w = asuint((fxo_shader_fxo_precise_11355)).w;
                precise float4 fxo_shader_fxo_precise_11636 = asfloat(r0.yyyy) * float4(g_jitteredViewProjMat[1][0], g_jitteredViewProjMat[1][1], g_jitteredViewProjMat[1][2], g_jitteredViewProjMat[1][3]).xywx;
                r1.xyz = asuint((fxo_shader_fxo_precise_11636)).xyz;
                precise float4 fxo_shader_fxo_precise_11879 = mad(asfloat(r0.xxxx), float4(g_jitteredViewProjMat[0][0], g_jitteredViewProjMat[0][1], g_jitteredViewProjMat[0][2], g_jitteredViewProjMat[0][3]).xywx, asfloat(r1.xyzx));
                r1.xyz = asuint((fxo_shader_fxo_precise_11879)).xyz;
                precise float4 fxo_shader_fxo_precise_12144 = mad(asfloat(r0.zzzz), float4(g_jitteredViewProjMat[2][0], g_jitteredViewProjMat[2][1], g_jitteredViewProjMat[2][2], g_jitteredViewProjMat[2][3]).xywx, asfloat(r1.xyzx));
                r0.xyz = asuint((fxo_shader_fxo_precise_12144)).xyz;
                precise float4 fxo_shader_fxo_precise_12409 = asfloat(r0.xyzx) + float4(g_jitteredViewProjMat[3][0], g_jitteredViewProjMat[3][1], g_jitteredViewProjMat[3][2], g_jitteredViewProjMat[3][3]).xywx;
                r0.xyz = asuint((fxo_shader_fxo_precise_12409)).xyz;
                precise float4 fxo_shader_fxo_precise_12652 = asfloat(r0.xyxx) / asfloat(r0.zzzz);
                r0.xy = asuint((fxo_shader_fxo_precise_12652)).xy;
                precise float4 fxo_shader_fxo_precise_12782 = saturate(mad(asfloat(r0.xyxx), float4(0.5f, -0.5f, 0.0f, 0.0f), float4(0.5f, 0.5f, 0.0f, 0.0f)));
                r0.xy = asuint((fxo_shader_fxo_precise_12782)).xy;
                r1.x = asuint((float4(asuint(float4(g_volumetricFogParams.fogStart, g_volumetricFogParams.fogDistance, asfloat(g_volumetricFogParams.fogTextureDepth), asfloat(g_volumetricFogParams.fogEnabled)).zzzz)))).x;
                precise float4 fxo_shader_fxo_precise_13186 = asfloat(r0.wwww) * asfloat(r1.xxxx);
                r0.w = asuint((fxo_shader_fxo_precise_13186)).w;
                precise float4 fxo_shader_fxo_precise_13314 = asfloat(r0.wwww) / float4(g_volumetricFogParams.curveCConst, g_volumetricFogParams.curvePConst, 0.0f, 0.0f).xxxx;
                r0.w = asuint((fxo_shader_fxo_precise_13314)).w;
                precise float4 fxo_shader_fxo_precise_13519 = asfloat(r0.wwww) + (1.0f).xxxx;
                r0.w = asuint((fxo_shader_fxo_precise_13519)).w;
            }
            else {
                r0.w = asuint((sqrt(asfloat(r3.xxxx)))).w;
                precise float4 fxo_shader_fxo_precise_8430 = asfloat(r0.wwww) / float4(g_volumetricFogParams.fogStart, g_volumetricFogParams.fogDistance, asfloat(g_volumetricFogParams.fogTextureDepth), asfloat(g_volumetricFogParams.fogEnabled)).yyyy;
                r0.w = asuint((fxo_shader_fxo_precise_8430)).w;
                precise float4 fxo_shader_fxo_precise_8709 = asfloat(r0.yyyy) * float4(g_jitteredViewProjMat[1][0], g_jitteredViewProjMat[1][1], g_jitteredViewProjMat[1][2], g_jitteredViewProjMat[1][3]).xywx;
                r3.xyz = asuint((fxo_shader_fxo_precise_8709)).xyz;
                precise float4 fxo_shader_fxo_precise_8950 = mad(asfloat(r0.xxxx), float4(g_jitteredViewProjMat[0][0], g_jitteredViewProjMat[0][1], g_jitteredViewProjMat[0][2], g_jitteredViewProjMat[0][3]).xywx, asfloat(r3.xyzx));
                r3.xyz = asuint((fxo_shader_fxo_precise_8950)).xyz;
                precise float4 fxo_shader_fxo_precise_9213 = mad(asfloat(r0.zzzz), float4(g_jitteredViewProjMat[2][0], g_jitteredViewProjMat[2][1], g_jitteredViewProjMat[2][2], g_jitteredViewProjMat[2][3]).xywx, asfloat(r3.xyzx));
                r0.xyz = asuint((fxo_shader_fxo_precise_9213)).xyz;
                precise float4 fxo_shader_fxo_precise_9476 = asfloat(r0.xyzx) + float4(g_jitteredViewProjMat[3][0], g_jitteredViewProjMat[3][1], g_jitteredViewProjMat[3][2], g_jitteredViewProjMat[3][3]).xywx;
                r0.xyz = asuint((fxo_shader_fxo_precise_9476)).xyz;
                precise float4 fxo_shader_fxo_precise_9717 = asfloat(r0.xyxx) / asfloat(r0.zzzz);
                r0.xy = asuint((fxo_shader_fxo_precise_9717)).xy;
                precise float4 fxo_shader_fxo_precise_9845 = saturate(mad(asfloat(r0.xyxx), float4(0.5f, -0.5f, 0.0f, 0.0f), float4(0.5f, 0.5f, 0.0f, 0.0f)));
                r0.xy = asuint((fxo_shader_fxo_precise_9845)).xy;
                r3.x = asuint((float4(asuint(float4(g_volumetricFogParams.fogStart, g_volumetricFogParams.fogDistance, asfloat(g_volumetricFogParams.fogTextureDepth), asfloat(g_volumetricFogParams.fogEnabled)).zzzz)))).x;
                precise float4 fxo_shader_fxo_precise_10247 = asfloat(r0.wwww) * asfloat(r3.xxxx);
                r0.w = asuint((fxo_shader_fxo_precise_10247)).w;
                precise float4 fxo_shader_fxo_precise_10375 = asfloat(r0.wwww) / float4(g_volumetricFogParams.curveCConst, g_volumetricFogParams.curvePConst, 0.0f, 0.0f).xxxx;
                r0.w = asuint((fxo_shader_fxo_precise_10375)).w;
                precise float4 fxo_shader_fxo_precise_10580 = asfloat(r0.wwww) + (1.0f).xxxx;
                r0.w = asuint((fxo_shader_fxo_precise_10580)).w;
            }
        }
        r0.w = asuint((log2(asfloat(r0.wwww)))).w;
        if (fxo_selection1 == true) {
            if (fxo_selection0 == true) {
                precise float4 fxo_shader_fxo_precise_14887 = asfloat(r0.wwww) * float4(g_volumetricFogParams.curveCConst, g_volumetricFogParams.curvePConst, 0.0f, 0.0f).yyyy;
                r0.w = asuint((fxo_shader_fxo_precise_14887)).w;
                precise float4 fxo_shader_fxo_precise_15092 = asfloat(r0.wwww) * (1.0000002f).xxxx;
                r0.w = asuint((fxo_shader_fxo_precise_15092)).w;
                precise float4 fxo_shader_fxo_precise_15215 = saturate(asfloat(r0.wwww) / asfloat(r3.xxxx));
                r0.z = asuint((fxo_shader_fxo_precise_15215)).z;
            }
            else {
                precise float4 fxo_shader_fxo_precise_13357 = asfloat(r0.wwww) * float4(g_volumetricFogParams.curveCConst, g_volumetricFogParams.curvePConst, 0.0f, 0.0f).yyyy;
                r0.w = asuint((fxo_shader_fxo_precise_13357)).w;
                precise float4 fxo_shader_fxo_precise_13562 = asfloat(r0.wwww) * (1.0000002f).xxxx;
                r0.w = asuint((fxo_shader_fxo_precise_13562)).w;
                precise float4 fxo_shader_fxo_precise_13685 = saturate(asfloat(r0.wwww) / asfloat(r3.xxxx));
                r0.z = asuint((fxo_shader_fxo_precise_13685)).z;
            }
        }
        else {
            if (fxo_selection0 == true) {
                precise float4 fxo_shader_fxo_precise_13693 = asfloat(r0.wwww) * float4(g_volumetricFogParams.curveCConst, g_volumetricFogParams.curvePConst, 0.0f, 0.0f).yyyy;
                r0.w = asuint((fxo_shader_fxo_precise_13693)).w;
                precise float4 fxo_shader_fxo_precise_13898 = asfloat(r0.wwww) * (1.0000002f).xxxx;
                r0.w = asuint((fxo_shader_fxo_precise_13898)).w;
                precise float4 fxo_shader_fxo_precise_14021 = saturate(asfloat(r0.wwww) / asfloat(r1.xxxx));
                r0.z = asuint((fxo_shader_fxo_precise_14021)).z;
            }
            else {
                precise float4 fxo_shader_fxo_precise_10754 = asfloat(r0.wwww) * float4(g_volumetricFogParams.curveCConst, g_volumetricFogParams.curvePConst, 0.0f, 0.0f).yyyy;
                r0.w = asuint((fxo_shader_fxo_precise_10754)).w;
                precise float4 fxo_shader_fxo_precise_10959 = asfloat(r0.wwww) * (1.0000002f).xxxx;
                r0.w = asuint((fxo_shader_fxo_precise_10959)).w;
                precise float4 fxo_shader_fxo_precise_11082 = saturate(asfloat(r0.wwww) / asfloat(r3.xxxx));
                r0.z = asuint((fxo_shader_fxo_precise_11082)).z;
            }
        }
        r0.xyzw = asuint((g_volumetricFogTexture.SampleLevel(SS_FILTER_LINEAR_ADDRESS_CLAMP_shared, asfloat(r0.xyzx).xyz, (0.0f).xxxx.x).xyzw)).xyzw;
        if (fxo_selection1 == true) {
            if (fxo_selection0 == true) {
                precise float4 fxo_shader_fxo_precise_15503 = mad(asfloat(r1.xyzx), asfloat(r0.wwww), asfloat(r0.xyzx));
                r1.xyz = asuint((fxo_shader_fxo_precise_15503)).xyz;
                precise float4 fxo_shader_fxo_precise_15657 = asfloat(r0.wwww) * asfloat(r1.wwww);
                r1.w = asuint((fxo_shader_fxo_precise_15657)).w;
            }
            else {
                precise float4 fxo_shader_fxo_precise_13973 = mad(asfloat(r1.xyzx), asfloat(r0.wwww), asfloat(r0.xyzx));
                r1.xyz = asuint((fxo_shader_fxo_precise_13973)).xyz;
                precise float4 fxo_shader_fxo_precise_14127 = asfloat(r0.wwww) * asfloat(r1.wwww);
                r1.w = asuint((fxo_shader_fxo_precise_14127)).w;
            }
        }
        else {
            if (fxo_selection0 == true) {
                precise float4 fxo_shader_fxo_precise_14309 = mad(asfloat(r3.xyzx), asfloat(r0.wwww), asfloat(r0.xyzx));
                r3.xyz = asuint((fxo_shader_fxo_precise_14309)).xyz;
                precise float4 fxo_shader_fxo_precise_14463 = asfloat(r0.wwww) * asfloat(r3.wwww);
                r3.w = asuint((fxo_shader_fxo_precise_14463)).w;
            }
            else {
                precise float4 fxo_shader_fxo_precise_11370 = mad(asfloat(r2.xyzx), asfloat(r0.wwww), asfloat(r0.xyzx));
                r2.xyz = asuint((fxo_shader_fxo_precise_11370)).xyz;
                precise float4 fxo_shader_fxo_precise_11524 = asfloat(r0.wwww) * asfloat(r2.wwww);
                r2.w = asuint((fxo_shader_fxo_precise_11524)).w;
            }
        }
    }
    r0.x = asuint((asfloat((float4(0.0f, 0.0f, 0.0f, 0.0f) != float4(g_localFogForwardEnable.x, g_localFogForwardEnable.y, g_localFogForwardEnable.z, g_localFogForwardEnable.w).xxxx) ? 0xffffffffu : 0u))).x;
    if (fxo_selection1 == true) {
        if (fxo_selection0 == true) {
            precise float4 fxo_shader_fxo_precise_15999 = mad(asfloat(r1.xyzx), float4(g_localFogForwardParams.x, g_localFogForwardParams.y, g_localFogForwardParams.z, g_localFogForwardParams.w).wwww, float4(g_localFogForwardParams.x, g_localFogForwardParams.y, g_localFogForwardParams.z, g_localFogForwardParams.w).xyzx);
            r4.xyz = asuint((fxo_shader_fxo_precise_15999)).xyz;
            precise float4 fxo_shader_fxo_precise_16351 = asfloat(r1.wwww) * float4(g_localFogForwardParams.x, g_localFogForwardParams.y, g_localFogForwardParams.z, g_localFogForwardParams.w).wwww;
            r4.w = asuint((fxo_shader_fxo_precise_16351)).w;
            o3.xyzw = (asuint(asfloat(r0.xxxx)) != 0u ? asfloat(r4.xyzw) : asfloat(r1.xyzw)).xyzw;
        }
        else {
            precise float4 fxo_shader_fxo_precise_14469 = mad(asfloat(r1.xyzx), float4(g_localFogForwardParams.x, g_localFogForwardParams.y, g_localFogForwardParams.z, g_localFogForwardParams.w).wwww, float4(g_localFogForwardParams.x, g_localFogForwardParams.y, g_localFogForwardParams.z, g_localFogForwardParams.w).xyzx);
            r3.xyz = asuint((fxo_shader_fxo_precise_14469)).xyz;
            precise float4 fxo_shader_fxo_precise_14821 = asfloat(r1.wwww) * float4(g_localFogForwardParams.x, g_localFogForwardParams.y, g_localFogForwardParams.z, g_localFogForwardParams.w).wwww;
            r3.w = asuint((fxo_shader_fxo_precise_14821)).w;
            o3.xyzw = (asuint(asfloat(r0.xxxx)) != 0u ? asfloat(r3.xyzw) : asfloat(r1.xyzw)).xyzw;
        }
    }
    else {
        if (fxo_selection0 == true) {
            precise float4 fxo_shader_fxo_precise_14805 = mad(asfloat(r3.xyzx), float4(g_localFogForwardParams.x, g_localFogForwardParams.y, g_localFogForwardParams.z, g_localFogForwardParams.w).wwww, float4(g_localFogForwardParams.x, g_localFogForwardParams.y, g_localFogForwardParams.z, g_localFogForwardParams.w).xyzx);
            r4.xyz = asuint((fxo_shader_fxo_precise_14805)).xyz;
            precise float4 fxo_shader_fxo_precise_15157 = asfloat(r3.wwww) * float4(g_localFogForwardParams.x, g_localFogForwardParams.y, g_localFogForwardParams.z, g_localFogForwardParams.w).wwww;
            r4.w = asuint((fxo_shader_fxo_precise_15157)).w;
            o3.xyzw = (asuint(asfloat(r0.xxxx)) != 0u ? asfloat(r4.xyzw) : asfloat(r3.xyzw)).xyzw;
        }
        else {
            precise float4 fxo_shader_fxo_precise_11866 = mad(asfloat(r2.xyzx), float4(g_localFogForwardParams.x, g_localFogForwardParams.y, g_localFogForwardParams.z, g_localFogForwardParams.w).wwww, float4(g_localFogForwardParams.x, g_localFogForwardParams.y, g_localFogForwardParams.z, g_localFogForwardParams.w).xyzx);
            r3.xyz = asuint((fxo_shader_fxo_precise_11866)).xyz;
            precise float4 fxo_shader_fxo_precise_12218 = asfloat(r2.wwww) * float4(g_localFogForwardParams.x, g_localFogForwardParams.y, g_localFogForwardParams.z, g_localFogForwardParams.w).wwww;
            r3.w = asuint((fxo_shader_fxo_precise_12218)).w;
            o3.xyzw = (asuint(asfloat(r0.xxxx)) != 0u ? asfloat(r3.xyzw) : asfloat(r2.xyzw)).xyzw;
        }
    }
    r0.xy = asuint((float4(asint(asuint(float4(g_heatIntensity, g_motionVectorScale, asfloat(g_framesU), asfloat(g_framesV)).zwzz))))).xy;
    if (fxo_selection2 == true) {
        if (fxo_selection1 == true) {
            if (fxo_selection0 == true) {
                precise float4 fxo_shader_fxo_precise_16804 = float4(1.0f, 1.0f, 1.0f, 1.0f) / asfloat(r0.xxxx);
                r0.z = asuint((fxo_shader_fxo_precise_16804)).z;
                precise float4 fxo_shader_fxo_precise_16938 = asfloat(r0.yyyy) * asfloat(r0.xxxx);
                r0.y = asuint((fxo_shader_fxo_precise_16938)).y;
                precise float4 fxo_shader_fxo_precise_17058 = float4(g_animationTime, g_animationSpeed, asfloat((g_blendLoop) ? 0xffffffffu : 0u), 0.0f).yyyy * float4(g_time.x, g_time.y, g_time.z, g_time.w).xxxx;
                r0.w = asuint((fxo_shader_fxo_precise_17058)).w;
                r0.w = asuint((frac(asfloat(r0.wwww)))).w;
                precise float4 fxo_shader_fxo_precise_17339 = asfloat(r0.wwww) * asfloat(r0.yyyy);
                r1.x = asuint((fxo_shader_fxo_precise_17339)).x;
                r1.x = asuint((frac(asfloat(r1.xxxx)))).x;
                precise float4 fxo_shader_fxo_precise_17506 = mad(asfloat(r0.yyyy), asfloat(r0.wwww), (-asfloat(r1.xxxx)));
                r0.w = asuint((fxo_shader_fxo_precise_17506)).w;
                r1.y = asuint((asuint(float4(g_animationTime, g_animationSpeed, asfloat((g_blendLoop) ? 0xffffffffu : 0u), 0.0f).zzzz) != 0u ? (0.0f).xxxx : asfloat(r0.wwww))).y;
                precise float4 fxo_shader_fxo_precise_17818 = asfloat(r0.wwww) + (1.0f).xxxx;
                r1.z = asuint((fxo_shader_fxo_precise_17818)).z;
                r0.y = asuint((asfloat((asfloat(r1.zzzz) < asfloat(r0.yyyy)) ? 0xffffffffu : 0u))).y;
                r0.y = asuint((asuint(asfloat(r0.yyyy)) != 0u ? asfloat(r1.zzzz) : asfloat(r1.yyyy))).y;
                precise float4 fxo_shader_fxo_precise_18116 = asfloat(r0.wwww) / asfloat(r0.xxxx);
                r1.y = asuint((fxo_shader_fxo_precise_18116)).y;
                r1.z = asuint((asfloat((asfloat(r1.yyyy) >= (-asfloat(r1.yyyy))) ? 0xffffffffu : 0u))).z;
                r1.y = asuint((frac(abs(asfloat(r1.yyyy))))).y;
                r1.y = asuint((asuint(asfloat(r1.zzzz)) != 0u ? asfloat(r1.yyyy) : (-asfloat(r1.yyyy)))).y;
                precise float4 fxo_shader_fxo_precise_18478 = asfloat(r0.xxxx) * asfloat(r1.yyyy);
                o5.x = (fxo_shader_fxo_precise_18478).x;
                precise float4 fxo_shader_fxo_precise_18590 = asfloat(r0.zzzz) * asfloat(r0.wwww);
                r0.w = asuint((fxo_shader_fxo_precise_18590)).w;
            }
            else {
                precise float4 fxo_shader_fxo_precise_15274 = float4(1.0f, 1.0f, 1.0f, 1.0f) / asfloat(r0.xxxx);
                r0.z = asuint((fxo_shader_fxo_precise_15274)).z;
                precise float4 fxo_shader_fxo_precise_15408 = asfloat(r0.yyyy) * asfloat(r0.xxxx);
                r0.y = asuint((fxo_shader_fxo_precise_15408)).y;
                precise float4 fxo_shader_fxo_precise_15528 = float4(g_animationTime, g_animationSpeed, asfloat((g_blendLoop) ? 0xffffffffu : 0u), 0.0f).yyyy * float4(g_time.x, g_time.y, g_time.z, g_time.w).xxxx;
                r0.w = asuint((fxo_shader_fxo_precise_15528)).w;
                r0.w = asuint((frac(asfloat(r0.wwww)))).w;
                precise float4 fxo_shader_fxo_precise_15809 = asfloat(r0.wwww) * asfloat(r0.yyyy);
                r1.x = asuint((fxo_shader_fxo_precise_15809)).x;
                r1.x = asuint((frac(asfloat(r1.xxxx)))).x;
                precise float4 fxo_shader_fxo_precise_15976 = mad(asfloat(r0.yyyy), asfloat(r0.wwww), (-asfloat(r1.xxxx)));
                r0.w = asuint((fxo_shader_fxo_precise_15976)).w;
                r1.y = asuint((asuint(float4(g_animationTime, g_animationSpeed, asfloat((g_blendLoop) ? 0xffffffffu : 0u), 0.0f).zzzz) != 0u ? (0.0f).xxxx : asfloat(r0.wwww))).y;
                precise float4 fxo_shader_fxo_precise_16288 = asfloat(r0.wwww) + (1.0f).xxxx;
                r1.z = asuint((fxo_shader_fxo_precise_16288)).z;
                r0.y = asuint((asfloat((asfloat(r1.zzzz) < asfloat(r0.yyyy)) ? 0xffffffffu : 0u))).y;
                r0.y = asuint((asuint(asfloat(r0.yyyy)) != 0u ? asfloat(r1.zzzz) : asfloat(r1.yyyy))).y;
                precise float4 fxo_shader_fxo_precise_16586 = asfloat(r0.wwww) / asfloat(r0.xxxx);
                r1.y = asuint((fxo_shader_fxo_precise_16586)).y;
                r1.z = asuint((asfloat((asfloat(r1.yyyy) >= (-asfloat(r1.yyyy))) ? 0xffffffffu : 0u))).z;
                r1.y = asuint((frac(abs(asfloat(r1.yyyy))))).y;
                r1.y = asuint((asuint(asfloat(r1.zzzz)) != 0u ? asfloat(r1.yyyy) : (-asfloat(r1.yyyy)))).y;
                precise float4 fxo_shader_fxo_precise_16948 = asfloat(r0.xxxx) * asfloat(r1.yyyy);
                o5.x = (fxo_shader_fxo_precise_16948).x;
                precise float4 fxo_shader_fxo_precise_17060 = asfloat(r0.zzzz) * asfloat(r0.wwww);
                r0.w = asuint((fxo_shader_fxo_precise_17060)).w;
            }
        }
        else {
            if (fxo_selection0 == true) {
                precise float4 fxo_shader_fxo_precise_15610 = float4(1.0f, 1.0f, 1.0f, 1.0f) / asfloat(r0.xxxx);
                r0.z = asuint((fxo_shader_fxo_precise_15610)).z;
                precise float4 fxo_shader_fxo_precise_15744 = asfloat(r0.yyyy) * asfloat(r0.xxxx);
                r0.y = asuint((fxo_shader_fxo_precise_15744)).y;
                precise float4 fxo_shader_fxo_precise_15864 = float4(g_animationTime, g_animationSpeed, asfloat((g_blendLoop) ? 0xffffffffu : 0u), 0.0f).yyyy * float4(g_time.x, g_time.y, g_time.z, g_time.w).xxxx;
                r0.w = asuint((fxo_shader_fxo_precise_15864)).w;
                r0.w = asuint((frac(asfloat(r0.wwww)))).w;
                precise float4 fxo_shader_fxo_precise_16145 = asfloat(r0.wwww) * asfloat(r0.yyyy);
                r1.x = asuint((fxo_shader_fxo_precise_16145)).x;
                r1.x = asuint((frac(asfloat(r1.xxxx)))).x;
                precise float4 fxo_shader_fxo_precise_16312 = mad(asfloat(r0.yyyy), asfloat(r0.wwww), (-asfloat(r1.xxxx)));
                r0.w = asuint((fxo_shader_fxo_precise_16312)).w;
                r1.y = asuint((asuint(float4(g_animationTime, g_animationSpeed, asfloat((g_blendLoop) ? 0xffffffffu : 0u), 0.0f).zzzz) != 0u ? (0.0f).xxxx : asfloat(r0.wwww))).y;
                precise float4 fxo_shader_fxo_precise_16624 = asfloat(r0.wwww) + (1.0f).xxxx;
                r1.z = asuint((fxo_shader_fxo_precise_16624)).z;
                r0.y = asuint((asfloat((asfloat(r1.zzzz) < asfloat(r0.yyyy)) ? 0xffffffffu : 0u))).y;
                r0.y = asuint((asuint(asfloat(r0.yyyy)) != 0u ? asfloat(r1.zzzz) : asfloat(r1.yyyy))).y;
                precise float4 fxo_shader_fxo_precise_16922 = asfloat(r0.wwww) / asfloat(r0.xxxx);
                r1.y = asuint((fxo_shader_fxo_precise_16922)).y;
                r1.z = asuint((asfloat((asfloat(r1.yyyy) >= (-asfloat(r1.yyyy))) ? 0xffffffffu : 0u))).z;
                r1.y = asuint((frac(abs(asfloat(r1.yyyy))))).y;
                r1.y = asuint((asuint(asfloat(r1.zzzz)) != 0u ? asfloat(r1.yyyy) : (-asfloat(r1.yyyy)))).y;
                precise float4 fxo_shader_fxo_precise_17284 = asfloat(r0.xxxx) * asfloat(r1.yyyy);
                o5.x = (fxo_shader_fxo_precise_17284).x;
                precise float4 fxo_shader_fxo_precise_17396 = asfloat(r0.zzzz) * asfloat(r0.wwww);
                r0.w = asuint((fxo_shader_fxo_precise_17396)).w;
            }
            else {
                precise float4 fxo_shader_fxo_precise_12671 = float4(1.0f, 1.0f, 1.0f, 1.0f) / asfloat(r0.xxxx);
                r0.z = asuint((fxo_shader_fxo_precise_12671)).z;
                precise float4 fxo_shader_fxo_precise_12805 = asfloat(r0.yyyy) * asfloat(r0.xxxx);
                r0.y = asuint((fxo_shader_fxo_precise_12805)).y;
                precise float4 fxo_shader_fxo_precise_12925 = float4(g_animationTime, g_animationSpeed, asfloat((g_blendLoop) ? 0xffffffffu : 0u), 0.0f).yyyy * float4(g_time.x, g_time.y, g_time.z, g_time.w).xxxx;
                r0.w = asuint((fxo_shader_fxo_precise_12925)).w;
                r0.w = asuint((frac(asfloat(r0.wwww)))).w;
                precise float4 fxo_shader_fxo_precise_13206 = asfloat(r0.wwww) * asfloat(r0.yyyy);
                r2.x = asuint((fxo_shader_fxo_precise_13206)).x;
                r2.x = asuint((frac(asfloat(r2.xxxx)))).x;
                precise float4 fxo_shader_fxo_precise_13373 = mad(asfloat(r0.yyyy), asfloat(r0.wwww), (-asfloat(r2.xxxx)));
                r0.w = asuint((fxo_shader_fxo_precise_13373)).w;
                r2.y = asuint((asuint(float4(g_animationTime, g_animationSpeed, asfloat((g_blendLoop) ? 0xffffffffu : 0u), 0.0f).zzzz) != 0u ? (0.0f).xxxx : asfloat(r0.wwww))).y;
                precise float4 fxo_shader_fxo_precise_13685 = asfloat(r0.wwww) + (1.0f).xxxx;
                r2.z = asuint((fxo_shader_fxo_precise_13685)).z;
                r0.y = asuint((asfloat((asfloat(r2.zzzz) < asfloat(r0.yyyy)) ? 0xffffffffu : 0u))).y;
                r0.y = asuint((asuint(asfloat(r0.yyyy)) != 0u ? asfloat(r2.zzzz) : asfloat(r2.yyyy))).y;
                precise float4 fxo_shader_fxo_precise_13983 = asfloat(r0.wwww) / asfloat(r0.xxxx);
                r2.y = asuint((fxo_shader_fxo_precise_13983)).y;
                r2.z = asuint((asfloat((asfloat(r2.yyyy) >= (-asfloat(r2.yyyy))) ? 0xffffffffu : 0u))).z;
                r2.y = asuint((frac(abs(asfloat(r2.yyyy))))).y;
                r2.y = asuint((asuint(asfloat(r2.zzzz)) != 0u ? asfloat(r2.yyyy) : (-asfloat(r2.yyyy)))).y;
                precise float4 fxo_shader_fxo_precise_14345 = asfloat(r0.xxxx) * asfloat(r2.yyyy);
                o5.x = (fxo_shader_fxo_precise_14345).x;
                precise float4 fxo_shader_fxo_precise_14457 = asfloat(r0.zzzz) * asfloat(r0.wwww);
                r0.w = asuint((fxo_shader_fxo_precise_14457)).w;
            }
        }
    }
    else {
        if (fxo_selection1 == true) {
            if (fxo_selection0 == true) {
                precise float4 fxo_shader_fxo_precise_16804 = float4(1.0f, 1.0f, 1.0f, 1.0f) / asfloat(r0.xxxx);
                r0.z = asuint((fxo_shader_fxo_precise_16804)).z;
                precise float4 fxo_shader_fxo_precise_16938 = asfloat(r0.yyyy) * asfloat(r0.xxxx);
                r0.y = asuint((fxo_shader_fxo_precise_16938)).y;
                precise float4 fxo_shader_fxo_precise_17058 = float4(1.0f, 1.0f, 1.0f, 1.0f) / asfloat(r0.yyyy);
                r0.w = asuint((fxo_shader_fxo_precise_17058)).w;
                precise float4 fxo_shader_fxo_precise_17192 = saturate((-asfloat(r0.wwww)) + float4(g_animationTime, g_animationSpeed, asfloat((g_blendLoop) ? 0xffffffffu : 0u), 0.0f).xxxx);
                r0.w = asuint((fxo_shader_fxo_precise_17192)).w;
                precise float4 fxo_shader_fxo_precise_17404 = asfloat(r0.wwww) * asfloat(r0.yyyy);
                r1.x = asuint((fxo_shader_fxo_precise_17404)).x;
                r1.x = asuint((frac(asfloat(r1.xxxx)))).x;
                precise float4 fxo_shader_fxo_precise_17571 = mad(asfloat(r0.yyyy), asfloat(r0.wwww), (-asfloat(r1.xxxx)));
                r0.w = asuint((fxo_shader_fxo_precise_17571)).w;
                r1.y = asuint((asuint(float4(g_animationTime, g_animationSpeed, asfloat((g_blendLoop) ? 0xffffffffu : 0u), 0.0f).zzzz) != 0u ? (0.0f).xxxx : asfloat(r0.wwww))).y;
                precise float4 fxo_shader_fxo_precise_17883 = asfloat(r0.wwww) + (1.0f).xxxx;
                r1.z = asuint((fxo_shader_fxo_precise_17883)).z;
                r0.y = asuint((asfloat((asfloat(r1.zzzz) < asfloat(r0.yyyy)) ? 0xffffffffu : 0u))).y;
                r0.y = asuint((asuint(asfloat(r0.yyyy)) != 0u ? asfloat(r1.zzzz) : asfloat(r1.yyyy))).y;
                precise float4 fxo_shader_fxo_precise_18181 = asfloat(r0.wwww) / asfloat(r0.xxxx);
                r1.y = asuint((fxo_shader_fxo_precise_18181)).y;
                r1.z = asuint((asfloat((asfloat(r1.yyyy) >= (-asfloat(r1.yyyy))) ? 0xffffffffu : 0u))).z;
                r1.y = asuint((frac(abs(asfloat(r1.yyyy))))).y;
                r1.y = asuint((asuint(asfloat(r1.zzzz)) != 0u ? asfloat(r1.yyyy) : (-asfloat(r1.yyyy)))).y;
                precise float4 fxo_shader_fxo_precise_18543 = asfloat(r0.xxxx) * asfloat(r1.yyyy);
                o5.x = (fxo_shader_fxo_precise_18543).x;
                precise float4 fxo_shader_fxo_precise_18655 = asfloat(r0.zzzz) * asfloat(r0.wwww);
                r0.w = asuint((fxo_shader_fxo_precise_18655)).w;
            }
            else {
                precise float4 fxo_shader_fxo_precise_15274 = float4(1.0f, 1.0f, 1.0f, 1.0f) / asfloat(r0.xxxx);
                r0.z = asuint((fxo_shader_fxo_precise_15274)).z;
                precise float4 fxo_shader_fxo_precise_15408 = asfloat(r0.yyyy) * asfloat(r0.xxxx);
                r0.y = asuint((fxo_shader_fxo_precise_15408)).y;
                precise float4 fxo_shader_fxo_precise_15528 = float4(1.0f, 1.0f, 1.0f, 1.0f) / asfloat(r0.yyyy);
                r0.w = asuint((fxo_shader_fxo_precise_15528)).w;
                precise float4 fxo_shader_fxo_precise_15662 = saturate((-asfloat(r0.wwww)) + float4(g_animationTime, g_animationSpeed, asfloat((g_blendLoop) ? 0xffffffffu : 0u), 0.0f).xxxx);
                r0.w = asuint((fxo_shader_fxo_precise_15662)).w;
                precise float4 fxo_shader_fxo_precise_15874 = asfloat(r0.wwww) * asfloat(r0.yyyy);
                r1.x = asuint((fxo_shader_fxo_precise_15874)).x;
                r1.x = asuint((frac(asfloat(r1.xxxx)))).x;
                precise float4 fxo_shader_fxo_precise_16041 = mad(asfloat(r0.yyyy), asfloat(r0.wwww), (-asfloat(r1.xxxx)));
                r0.w = asuint((fxo_shader_fxo_precise_16041)).w;
                r1.y = asuint((asuint(float4(g_animationTime, g_animationSpeed, asfloat((g_blendLoop) ? 0xffffffffu : 0u), 0.0f).zzzz) != 0u ? (0.0f).xxxx : asfloat(r0.wwww))).y;
                precise float4 fxo_shader_fxo_precise_16353 = asfloat(r0.wwww) + (1.0f).xxxx;
                r1.z = asuint((fxo_shader_fxo_precise_16353)).z;
                r0.y = asuint((asfloat((asfloat(r1.zzzz) < asfloat(r0.yyyy)) ? 0xffffffffu : 0u))).y;
                r0.y = asuint((asuint(asfloat(r0.yyyy)) != 0u ? asfloat(r1.zzzz) : asfloat(r1.yyyy))).y;
                precise float4 fxo_shader_fxo_precise_16651 = asfloat(r0.wwww) / asfloat(r0.xxxx);
                r1.y = asuint((fxo_shader_fxo_precise_16651)).y;
                r1.z = asuint((asfloat((asfloat(r1.yyyy) >= (-asfloat(r1.yyyy))) ? 0xffffffffu : 0u))).z;
                r1.y = asuint((frac(abs(asfloat(r1.yyyy))))).y;
                r1.y = asuint((asuint(asfloat(r1.zzzz)) != 0u ? asfloat(r1.yyyy) : (-asfloat(r1.yyyy)))).y;
                precise float4 fxo_shader_fxo_precise_17013 = asfloat(r0.xxxx) * asfloat(r1.yyyy);
                o5.x = (fxo_shader_fxo_precise_17013).x;
                precise float4 fxo_shader_fxo_precise_17125 = asfloat(r0.zzzz) * asfloat(r0.wwww);
                r0.w = asuint((fxo_shader_fxo_precise_17125)).w;
            }
        }
        else {
            if (fxo_selection0 == true) {
                precise float4 fxo_shader_fxo_precise_15610 = float4(1.0f, 1.0f, 1.0f, 1.0f) / asfloat(r0.xxxx);
                r0.z = asuint((fxo_shader_fxo_precise_15610)).z;
                precise float4 fxo_shader_fxo_precise_15744 = asfloat(r0.yyyy) * asfloat(r0.xxxx);
                r0.y = asuint((fxo_shader_fxo_precise_15744)).y;
                precise float4 fxo_shader_fxo_precise_15864 = float4(1.0f, 1.0f, 1.0f, 1.0f) / asfloat(r0.yyyy);
                r0.w = asuint((fxo_shader_fxo_precise_15864)).w;
                precise float4 fxo_shader_fxo_precise_15998 = saturate((-asfloat(r0.wwww)) + float4(g_animationTime, g_animationSpeed, asfloat((g_blendLoop) ? 0xffffffffu : 0u), 0.0f).xxxx);
                r0.w = asuint((fxo_shader_fxo_precise_15998)).w;
                precise float4 fxo_shader_fxo_precise_16210 = asfloat(r0.wwww) * asfloat(r0.yyyy);
                r1.x = asuint((fxo_shader_fxo_precise_16210)).x;
                r1.x = asuint((frac(asfloat(r1.xxxx)))).x;
                precise float4 fxo_shader_fxo_precise_16377 = mad(asfloat(r0.yyyy), asfloat(r0.wwww), (-asfloat(r1.xxxx)));
                r0.w = asuint((fxo_shader_fxo_precise_16377)).w;
                r1.y = asuint((asuint(float4(g_animationTime, g_animationSpeed, asfloat((g_blendLoop) ? 0xffffffffu : 0u), 0.0f).zzzz) != 0u ? (0.0f).xxxx : asfloat(r0.wwww))).y;
                precise float4 fxo_shader_fxo_precise_16689 = asfloat(r0.wwww) + (1.0f).xxxx;
                r1.z = asuint((fxo_shader_fxo_precise_16689)).z;
                r0.y = asuint((asfloat((asfloat(r1.zzzz) < asfloat(r0.yyyy)) ? 0xffffffffu : 0u))).y;
                r0.y = asuint((asuint(asfloat(r0.yyyy)) != 0u ? asfloat(r1.zzzz) : asfloat(r1.yyyy))).y;
                precise float4 fxo_shader_fxo_precise_16987 = asfloat(r0.wwww) / asfloat(r0.xxxx);
                r1.y = asuint((fxo_shader_fxo_precise_16987)).y;
                r1.z = asuint((asfloat((asfloat(r1.yyyy) >= (-asfloat(r1.yyyy))) ? 0xffffffffu : 0u))).z;
                r1.y = asuint((frac(abs(asfloat(r1.yyyy))))).y;
                r1.y = asuint((asuint(asfloat(r1.zzzz)) != 0u ? asfloat(r1.yyyy) : (-asfloat(r1.yyyy)))).y;
                precise float4 fxo_shader_fxo_precise_17349 = asfloat(r0.xxxx) * asfloat(r1.yyyy);
                o5.x = (fxo_shader_fxo_precise_17349).x;
                precise float4 fxo_shader_fxo_precise_17461 = asfloat(r0.zzzz) * asfloat(r0.wwww);
                r0.w = asuint((fxo_shader_fxo_precise_17461)).w;
            }
            else {
                precise float4 fxo_shader_fxo_precise_12671 = float4(1.0f, 1.0f, 1.0f, 1.0f) / asfloat(r0.xxxx);
                r0.z = asuint((fxo_shader_fxo_precise_12671)).z;
                precise float4 fxo_shader_fxo_precise_12805 = asfloat(r0.yyyy) * asfloat(r0.xxxx);
                r0.y = asuint((fxo_shader_fxo_precise_12805)).y;
                precise float4 fxo_shader_fxo_precise_12925 = float4(1.0f, 1.0f, 1.0f, 1.0f) / asfloat(r0.yyyy);
                r0.w = asuint((fxo_shader_fxo_precise_12925)).w;
                precise float4 fxo_shader_fxo_precise_13059 = saturate((-asfloat(r0.wwww)) + float4(g_animationTime, g_animationSpeed, asfloat((g_blendLoop) ? 0xffffffffu : 0u), 0.0f).xxxx);
                r0.w = asuint((fxo_shader_fxo_precise_13059)).w;
                precise float4 fxo_shader_fxo_precise_13271 = asfloat(r0.wwww) * asfloat(r0.yyyy);
                r2.x = asuint((fxo_shader_fxo_precise_13271)).x;
                r2.x = asuint((frac(asfloat(r2.xxxx)))).x;
                precise float4 fxo_shader_fxo_precise_13438 = mad(asfloat(r0.yyyy), asfloat(r0.wwww), (-asfloat(r2.xxxx)));
                r0.w = asuint((fxo_shader_fxo_precise_13438)).w;
                r2.y = asuint((asuint(float4(g_animationTime, g_animationSpeed, asfloat((g_blendLoop) ? 0xffffffffu : 0u), 0.0f).zzzz) != 0u ? (0.0f).xxxx : asfloat(r0.wwww))).y;
                precise float4 fxo_shader_fxo_precise_13750 = asfloat(r0.wwww) + (1.0f).xxxx;
                r2.z = asuint((fxo_shader_fxo_precise_13750)).z;
                r0.y = asuint((asfloat((asfloat(r2.zzzz) < asfloat(r0.yyyy)) ? 0xffffffffu : 0u))).y;
                r0.y = asuint((asuint(asfloat(r0.yyyy)) != 0u ? asfloat(r2.zzzz) : asfloat(r2.yyyy))).y;
                precise float4 fxo_shader_fxo_precise_14048 = asfloat(r0.wwww) / asfloat(r0.xxxx);
                r2.y = asuint((fxo_shader_fxo_precise_14048)).y;
                r2.z = asuint((asfloat((asfloat(r2.yyyy) >= (-asfloat(r2.yyyy))) ? 0xffffffffu : 0u))).z;
                r2.y = asuint((frac(abs(asfloat(r2.yyyy))))).y;
                r2.y = asuint((asuint(asfloat(r2.zzzz)) != 0u ? asfloat(r2.yyyy) : (-asfloat(r2.yyyy)))).y;
                precise float4 fxo_shader_fxo_precise_14410 = asfloat(r0.xxxx) * asfloat(r2.yyyy);
                o5.x = (fxo_shader_fxo_precise_14410).x;
                precise float4 fxo_shader_fxo_precise_14522 = asfloat(r0.zzzz) * asfloat(r0.wwww);
                r0.w = asuint((fxo_shader_fxo_precise_14522)).w;
            }
        }
    }
    o5.y = (floor(asfloat(r0.wwww))).y;
    if (fxo_selection2 == true) {
        if (fxo_selection1 == true) {
            if (fxo_selection0 == true) {
                precise float4 fxo_shader_fxo_precise_18750 = asfloat(r0.yyyy) / asfloat(r0.xxxx);
                r0.w = asuint((fxo_shader_fxo_precise_18750)).w;
                r1.y = asuint((asfloat((asfloat(r0.wwww) >= (-asfloat(r0.wwww))) ? 0xffffffffu : 0u))).y;
            }
            else {
                precise float4 fxo_shader_fxo_precise_17220 = asfloat(r0.yyyy) / asfloat(r0.xxxx);
                r0.w = asuint((fxo_shader_fxo_precise_17220)).w;
                r1.y = asuint((asfloat((asfloat(r0.wwww) >= (-asfloat(r0.wwww))) ? 0xffffffffu : 0u))).y;
            }
        }
        else {
            if (fxo_selection0 == true) {
                precise float4 fxo_shader_fxo_precise_17556 = asfloat(r0.yyyy) / asfloat(r0.xxxx);
                r0.w = asuint((fxo_shader_fxo_precise_17556)).w;
                r1.y = asuint((asfloat((asfloat(r0.wwww) >= (-asfloat(r0.wwww))) ? 0xffffffffu : 0u))).y;
            }
            else {
                precise float4 fxo_shader_fxo_precise_14617 = asfloat(r0.yyyy) / asfloat(r0.xxxx);
                r0.w = asuint((fxo_shader_fxo_precise_14617)).w;
                r2.y = asuint((asfloat((asfloat(r0.wwww) >= (-asfloat(r0.wwww))) ? 0xffffffffu : 0u))).y;
            }
        }
    }
    else {
        if (fxo_selection1 == true) {
            if (fxo_selection0 == true) {
                precise float4 fxo_shader_fxo_precise_18815 = asfloat(r0.yyyy) / asfloat(r0.xxxx);
                r0.w = asuint((fxo_shader_fxo_precise_18815)).w;
                r1.y = asuint((asfloat((asfloat(r0.wwww) >= (-asfloat(r0.wwww))) ? 0xffffffffu : 0u))).y;
            }
            else {
                precise float4 fxo_shader_fxo_precise_17285 = asfloat(r0.yyyy) / asfloat(r0.xxxx);
                r0.w = asuint((fxo_shader_fxo_precise_17285)).w;
                r1.y = asuint((asfloat((asfloat(r0.wwww) >= (-asfloat(r0.wwww))) ? 0xffffffffu : 0u))).y;
            }
        }
        else {
            if (fxo_selection0 == true) {
                precise float4 fxo_shader_fxo_precise_17621 = asfloat(r0.yyyy) / asfloat(r0.xxxx);
                r0.w = asuint((fxo_shader_fxo_precise_17621)).w;
                r1.y = asuint((asfloat((asfloat(r0.wwww) >= (-asfloat(r0.wwww))) ? 0xffffffffu : 0u))).y;
            }
            else {
                precise float4 fxo_shader_fxo_precise_14682 = asfloat(r0.yyyy) / asfloat(r0.xxxx);
                r0.w = asuint((fxo_shader_fxo_precise_14682)).w;
                r2.y = asuint((asfloat((asfloat(r0.wwww) >= (-asfloat(r0.wwww))) ? 0xffffffffu : 0u))).y;
            }
        }
    }
    r0.w = asuint((frac(abs(asfloat(r0.wwww))))).w;
    if (fxo_selection2 == true) {
        if (fxo_selection1 == true) {
            if (fxo_selection0 == true) {
                r0.w = asuint((asuint(asfloat(r1.yyyy)) != 0u ? asfloat(r0.wwww) : (-asfloat(r0.wwww)))).w;
                precise float4 fxo_shader_fxo_precise_19112 = asfloat(r0.xxxx) * asfloat(r0.wwww);
                o5.z = (fxo_shader_fxo_precise_19112).z;
                precise float4 fxo_shader_fxo_precise_19224 = asfloat(r0.zzzz) * asfloat(r0.yyyy);
                r0.x = asuint((fxo_shader_fxo_precise_19224)).x;
            }
            else {
                r0.w = asuint((asuint(asfloat(r1.yyyy)) != 0u ? asfloat(r0.wwww) : (-asfloat(r0.wwww)))).w;
                precise float4 fxo_shader_fxo_precise_17582 = asfloat(r0.xxxx) * asfloat(r0.wwww);
                o5.z = (fxo_shader_fxo_precise_17582).z;
                precise float4 fxo_shader_fxo_precise_17694 = asfloat(r0.zzzz) * asfloat(r0.yyyy);
                r0.x = asuint((fxo_shader_fxo_precise_17694)).x;
            }
        }
        else {
            if (fxo_selection0 == true) {
                r0.w = asuint((asuint(asfloat(r1.yyyy)) != 0u ? asfloat(r0.wwww) : (-asfloat(r0.wwww)))).w;
                precise float4 fxo_shader_fxo_precise_17918 = asfloat(r0.xxxx) * asfloat(r0.wwww);
                o5.z = (fxo_shader_fxo_precise_17918).z;
                precise float4 fxo_shader_fxo_precise_18030 = asfloat(r0.zzzz) * asfloat(r0.yyyy);
                r0.x = asuint((fxo_shader_fxo_precise_18030)).x;
            }
            else {
                r0.w = asuint((asuint(asfloat(r2.yyyy)) != 0u ? asfloat(r0.wwww) : (-asfloat(r0.wwww)))).w;
                precise float4 fxo_shader_fxo_precise_14979 = asfloat(r0.xxxx) * asfloat(r0.wwww);
                o5.z = (fxo_shader_fxo_precise_14979).z;
                precise float4 fxo_shader_fxo_precise_15091 = asfloat(r0.zzzz) * asfloat(r0.yyyy);
                r0.x = asuint((fxo_shader_fxo_precise_15091)).x;
            }
        }
    }
    else {
        if (fxo_selection1 == true) {
            if (fxo_selection0 == true) {
                r0.w = asuint((asuint(asfloat(r1.yyyy)) != 0u ? asfloat(r0.wwww) : (-asfloat(r0.wwww)))).w;
                precise float4 fxo_shader_fxo_precise_19177 = asfloat(r0.xxxx) * asfloat(r0.wwww);
                o5.z = (fxo_shader_fxo_precise_19177).z;
                precise float4 fxo_shader_fxo_precise_19289 = asfloat(r0.zzzz) * asfloat(r0.yyyy);
                r0.x = asuint((fxo_shader_fxo_precise_19289)).x;
            }
            else {
                r0.w = asuint((asuint(asfloat(r1.yyyy)) != 0u ? asfloat(r0.wwww) : (-asfloat(r0.wwww)))).w;
                precise float4 fxo_shader_fxo_precise_17647 = asfloat(r0.xxxx) * asfloat(r0.wwww);
                o5.z = (fxo_shader_fxo_precise_17647).z;
                precise float4 fxo_shader_fxo_precise_17759 = asfloat(r0.zzzz) * asfloat(r0.yyyy);
                r0.x = asuint((fxo_shader_fxo_precise_17759)).x;
            }
        }
        else {
            if (fxo_selection0 == true) {
                r0.w = asuint((asuint(asfloat(r1.yyyy)) != 0u ? asfloat(r0.wwww) : (-asfloat(r0.wwww)))).w;
                precise float4 fxo_shader_fxo_precise_17983 = asfloat(r0.xxxx) * asfloat(r0.wwww);
                o5.z = (fxo_shader_fxo_precise_17983).z;
                precise float4 fxo_shader_fxo_precise_18095 = asfloat(r0.zzzz) * asfloat(r0.yyyy);
                r0.x = asuint((fxo_shader_fxo_precise_18095)).x;
            }
            else {
                r0.w = asuint((asuint(asfloat(r2.yyyy)) != 0u ? asfloat(r0.wwww) : (-asfloat(r0.wwww)))).w;
                precise float4 fxo_shader_fxo_precise_15044 = asfloat(r0.xxxx) * asfloat(r0.wwww);
                o5.z = (fxo_shader_fxo_precise_15044).z;
                precise float4 fxo_shader_fxo_precise_15156 = asfloat(r0.zzzz) * asfloat(r0.yyyy);
                r0.x = asuint((fxo_shader_fxo_precise_15156)).x;
            }
        }
    }
    o5.w = (floor(asfloat(r0.xxxx))).w;
    if (fxo_selection1 == true) {
        o0.xyzw = (asfloat(r2.xyzw)).xyzw;
    }
    else {
        if (fxo_selection0 == true) {
            o0.xyzw = (asfloat(r2.xyzw)).xyzw;
        }
        else {
            o0.xyzw = (asfloat(r1.xyzw)).xyzw;
        }
    }
    o1.xy = (v3.xyxx).xy;
    o1.w = ((0.0f).xxxx).w;
    if (fxo_selection1 == true) {
        o1.z = (asfloat(r1.xxxx)).z;
        if (fxo_selection0 == true) {
            o2.w = (asfloat(r3.wwww)).w;
        }
        else {
            o2.w = (v2.wwww).w;
        }
        o4.x = (asfloat(r2.wwww)).x;
    }
    else {
        if (fxo_selection0 == true) {
            o1.z = (asfloat(r1.xxxx)).z;
            o2.w = (asfloat(r1.wwww)).w;
            o4.x = (asfloat(r2.wwww)).x;
        }
        else {
            o1.z = (asfloat(r2.xxxx)).z;
            o2.w = (v2.wwww).w;
            o4.x = (asfloat(r1.wwww)).x;
        }
    }
    output.sv_position0 = o0.xyzw;
    output.texcoord0 = o1.xyzw;
    output.texcoord1 = o2.xyzw;
    output.texcoord2 = o3.xyzw;
    output.texcoord3 = o4.x;
    output.texcoord4 = o5.xyzw;
    return output;
}

PS_OUTPUT fxo_entry1(VS_OUTPUT input, uniform bool fxo_selection0, uniform bool fxo_selection1, uniform bool fxo_selection2, uniform bool fxo_selection3, uniform bool fxo_selection4, uniform bool fxo_selection5)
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
    uint4 r3 = 0u;
    uint4 r4 = 0u;
    if (fxo_selection3 == true) {
        if (fxo_selection2 == true) {
            if (fxo_selection1 == true) {
                uint4 r5 = 0u;
                uint4 r6 = 0u;

                v0.xyzw = input.sv_position0;
                v1.xyzw = input.texcoord0;
                v2.xyzw = input.texcoord1;
                v3.xyzw = input.texcoord2;
                v4.x = input.texcoord3;
                v5.xyzw = input.texcoord4;

                r0.xy = asuint((float4(asint(asuint(float4(g_heatIntensity, g_motionVectorScale, asfloat(g_framesU), asfloat(g_framesV)).zwzz))))).xy;
                precise float4 fxo_shader_fxo_precise_139 = float4(1.0f, 1.0f, 1.0f, 1.0f) / asfloat(r0.xyxx);
                r0.xy = asuint((fxo_shader_fxo_precise_139)).xy;
                precise float4 fxo_shader_fxo_precise_267 = asfloat(r0.xyxy) * v5.xyzw;
                r1.xyzw = asuint((fxo_shader_fxo_precise_267)).xyzw;
                precise float4 fxo_shader_fxo_precise_380 = mad(v1.xyxy, asfloat(r0.xyxy), asfloat(r1.xyzw));
                r1.xyzw = asuint((fxo_shader_fxo_precise_380)).xyzw;
                r2.xyzw = asuint((tex2D(motionVectorSampler, asfloat(r1.zwzz).xy).xyzw)).xyzw;
                r0.zw = asuint((log2(asfloat(r2.xxxy)))).zw;
                precise float4 fxo_shader_fxo_precise_647 = asfloat(r0.zzzw) * float4(g_gammaCorrection.x, g_gammaCorrection.y, g_gammaCorrection.z, g_gammaCorrection.w).xxxx;
                r0.zw = asuint((fxo_shader_fxo_precise_647)).zw;
                r0.zw = asuint((exp2(asfloat(r0.zzzw)))).zw;
                precise float4 fxo_shader_fxo_precise_893 = mad(asfloat(r0.zzzw), float4(0.0f, 0.0f, 2.0f, 2.0f), float4(0.0f, 0.0f, -1.0f, -1.0f));
                r0.zw = asuint((fxo_shader_fxo_precise_893)).zw;
                precise float4 fxo_shader_fxo_precise_1055 = asfloat(r0.xxxy) * asfloat(r0.zzzw);
                r0.zw = asuint((fxo_shader_fxo_precise_1055)).zw;
                precise float4 fxo_shader_fxo_precise_1175 = (-v1.zzzz) + (1.0f).xxxx;
                r2.x = asuint((fxo_shader_fxo_precise_1175)).x;
                precise float4 fxo_shader_fxo_precise_1282 = asfloat(r0.zzzw) * asfloat(r2.xxxx);
                r0.zw = asuint((fxo_shader_fxo_precise_1282)).zw;
                precise float4 fxo_shader_fxo_precise_1402 = mad((-asfloat(r0.zzzw)), float4(g_heatIntensity, g_motionVectorScale, asfloat(g_framesU), asfloat(g_framesV)).yyyy, asfloat(r1.zzzw));
                r0.zw = asuint((fxo_shader_fxo_precise_1402)).zw;
                r2.xyzw = asuint((tex2D(approxSampler, asfloat(r0.zwzz).xy).xyzw)).xyzw;
                r3.xyzw = asuint((tex2D(motionVectorSampler, asfloat(r0.zwzz).xy).xyzw)).xyzw;
                r4.xyzw = asuint((tex2D(motionVectorSampler, asfloat(r1.xyxx).xy).xyzw)).xyzw;
                r0.zw = asuint((log2(asfloat(r4.xxxy)))).zw;
                precise float4 fxo_shader_fxo_precise_1912 = asfloat(r0.zzzw) * float4(g_gammaCorrection.x, g_gammaCorrection.y, g_gammaCorrection.z, g_gammaCorrection.w).xxxx;
                r0.zw = asuint((fxo_shader_fxo_precise_1912)).zw;
                r0.zw = asuint((exp2(asfloat(r0.zzzw)))).zw;
                precise float4 fxo_shader_fxo_precise_2160 = mad(asfloat(r0.zzzw), float4(0.0f, 0.0f, 2.0f, 2.0f), float4(0.0f, 0.0f, -1.0f, -1.0f));
                r0.zw = asuint((fxo_shader_fxo_precise_2160)).zw;
                precise float4 fxo_shader_fxo_precise_2330 = asfloat(r0.xyxx) * asfloat(r0.zwzz);
                r0.xy = asuint((fxo_shader_fxo_precise_2330)).xy;
                precise float4 fxo_shader_fxo_precise_2450 = asfloat(r0.xyxx) * v1.zzzz;
                r0.xy = asuint((fxo_shader_fxo_precise_2450)).xy;
                precise float4 fxo_shader_fxo_precise_2561 = mad(asfloat(r0.xyxx), float4(g_heatIntensity, g_motionVectorScale, asfloat(g_framesU), asfloat(g_framesV)).yyyy, asfloat(r1.xyxx));
                r0.xy = asuint((fxo_shader_fxo_precise_2561)).xy;
                r1.xyzw = asuint((tex2D(approxSampler, asfloat(r0.xyxx).xy).xyzw)).xyzw;
                r0.xyzw = asuint((tex2D(motionVectorSampler, asfloat(r0.xyxx).xy).xyzw)).xyzw;
                precise float4 fxo_shader_fxo_precise_2936 = (-asfloat(r1.xyzw)) + asfloat(r2.xyzw);
                r2.xyzw = asuint((fxo_shader_fxo_precise_2936)).xyzw;
                precise float4 fxo_shader_fxo_precise_3063 = mad(v1.zzzz, asfloat(r2.xyzw), asfloat(r1.xyzw));
                r1.xyzw = asuint((fxo_shader_fxo_precise_3063)).xyzw;
                precise float4 fxo_shader_fxo_precise_3200 = asfloat(r1.yyyy) + asfloat(r1.xxxx);
                r0.x = asuint((fxo_shader_fxo_precise_3200)).x;
                precise float4 fxo_shader_fxo_precise_3318 = asfloat(r1.zzzz) + asfloat(r0.xxxx);
                r0.x = asuint((fxo_shader_fxo_precise_3318)).x;
                precise float4 fxo_shader_fxo_precise_3436 = asfloat(r1.wwww) + asfloat(r0.xxxx);
                r0.x = asuint((fxo_shader_fxo_precise_3436)).x;
                precise float4 fxo_shader_fxo_precise_3554 = asfloat(r0.xxxx) * (0.25f).xxxx;
                r0.x = asuint((fxo_shader_fxo_precise_3554)).x;
                r0.y = asuint((log2(asfloat(r0.xxxx)))).y;
                r0.x = asuint((rsqrt(asfloat(r0.xxxx)))).x;
                precise float4 fxo_shader_fxo_precise_3762 = float4(1.0f, 1.0f, 1.0f, 1.0f) / asfloat(r0.xxxx);
                r2.z = asuint((fxo_shader_fxo_precise_3762)).z;
                precise float4 fxo_shader_fxo_precise_3894 = asfloat(r0.yyyy) * (1.325f).xxxx;
                r0.x = asuint((fxo_shader_fxo_precise_3894)).x;
                r4.z = asuint((exp2(asfloat(r0.xxxx)))).z;
                r5.x = asuint((dot(float4(g_worldMatrix[0][0], g_worldMatrix[0][1], g_worldMatrix[0][2], g_worldMatrix[0][3]).xyzx.xyz, (-float4(g_sunLight.m_dir.x, g_sunLight.m_dir.y, g_sunLight.m_dir.z, 0.0f).xyzx).xyz).xxxx)).x;
                r5.y = asuint((dot(float4(g_worldMatrix[1][0], g_worldMatrix[1][1], g_worldMatrix[1][2], g_worldMatrix[1][3]).xyzx.xyz, (-float4(g_sunLight.m_dir.x, g_sunLight.m_dir.y, g_sunLight.m_dir.z, 0.0f).xyzx).xyz).xxxx)).y;
                r5.z = asuint((dot(float4(g_worldMatrix[2][0], g_worldMatrix[2][1], g_worldMatrix[2][2], g_worldMatrix[2][3]).xyzx.xyz, (-float4(g_sunLight.m_dir.x, g_sunLight.m_dir.y, g_sunLight.m_dir.z, 0.0f).xyzx).xyz).xxxx)).z;
                r0.x = asuint((dot(asfloat(r5.xyzx).xyz, asfloat(r5.xyzx).xyz).xxxx)).x;
                r0.x = asuint((rsqrt(asfloat(r0.xxxx)))).x;
                precise float4 fxo_shader_fxo_precise_4839 = asfloat(r0.xxxx) * asfloat(r5.xyzx);
                r5.xyz = asuint((fxo_shader_fxo_precise_4839)).xyz;
                r6.xyz = asuint((asfloat((float4(0.0f, 0.0f, 0.0f, 0.0f) < asfloat(r5.xyzx)) ? 0xffffffffu : 0u))).xyz;
                precise float4 fxo_shader_fxo_precise_5069 = asfloat(r5.xyzx) * asfloat(r5.xyzx);
                r5.xyz = asuint((fxo_shader_fxo_precise_5069)).xyz;
                r4.xy = asuint((asfloat(r1.xzxx))).xy;
                r2.xy = asuint((asfloat(r1.ywyy))).xy;
                r1.xyz = asuint((asuint(asfloat(r6.xyzx)) != 0u ? asfloat(r4.xyzx) : asfloat(r2.xyzx))).xyz;
                precise float4 fxo_shader_fxo_precise_5374 = asfloat(r1.xyzx) * float4(0.3183099f, 0.3183099f, 0.3183099f, 0.0f);
                r1.xyz = asuint((fxo_shader_fxo_precise_5374)).xyz;
                r0.x = asuint((dot(asfloat(r5.xyzx).xyz, asfloat(r1.xyzx).xyz).xxxx)).x;
            }
        }
        else {
            if (fxo_selection1 == true) {
                uint4 r5 = 0u;
                uint4 r6 = 0u;

                v0.xyzw = input.sv_position0;
                v1.xyzw = input.texcoord0;
                v2.xyzw = input.texcoord1;
                v3.xyzw = input.texcoord2;
                v4.x = input.texcoord3;
                v5.xyzw = input.texcoord4;

                precise float4 fxo_shader_fxo_precise_0 = (-v1.zzzz) + (1.0f).xxxx;
                r0.x = asuint((fxo_shader_fxo_precise_0)).x;
                r0.yz = asuint((float4(asint(asuint(float4(g_heatIntensity, g_motionVectorScale, asfloat(g_framesU), asfloat(g_framesV)).zzwz))))).yz;
                precise float4 fxo_shader_fxo_precise_239 = float4(1.0f, 1.0f, 1.0f, 1.0f) / asfloat(r0.yyzy);
                r0.yz = asuint((fxo_shader_fxo_precise_239)).yz;
                precise float4 fxo_shader_fxo_precise_367 = asfloat(r0.yzyz) * v5.xyzw;
                r1.xyzw = asuint((fxo_shader_fxo_precise_367)).xyzw;
                precise float4 fxo_shader_fxo_precise_480 = mad(v1.xyxy, asfloat(r0.yzyz), asfloat(r1.xyzw));
                r1.xyzw = asuint((fxo_shader_fxo_precise_480)).xyzw;
                r2.xyzw = asuint((tex2D(motionVectorSampler, asfloat(r1.zwzz).xy).xyzw)).xyzw;
                precise float4 fxo_shader_fxo_precise_698 = mad(asfloat(r2.xyxx), float4(2.0f, 2.0f, 0.0f, 0.0f), float4(-1.0f, -1.0f, 0.0f, 0.0f));
                r2.xy = asuint((fxo_shader_fxo_precise_698)).xy;
                precise float4 fxo_shader_fxo_precise_861 = asfloat(r0.yzyy) * asfloat(r2.xyxx);
                r2.xy = asuint((fxo_shader_fxo_precise_861)).xy;
                precise float4 fxo_shader_fxo_precise_979 = asfloat(r0.xxxx) * asfloat(r2.xxxy);
                r0.xw = asuint((fxo_shader_fxo_precise_979)).xw;
                precise float4 fxo_shader_fxo_precise_1097 = mad((-asfloat(r0.xxxw)), float4(g_heatIntensity, g_motionVectorScale, asfloat(g_framesU), asfloat(g_framesV)).yyyy, asfloat(r1.zzzw));
                r0.xw = asuint((fxo_shader_fxo_precise_1097)).xw;
                r2.xyzw = asuint((tex2D(approxSampler, asfloat(r0.xwxx).xy).xyzw)).xyzw;
                r3.xyzw = asuint((tex2D(motionVectorSampler, asfloat(r0.xwxx).xy).xyzw)).xyzw;
                r4.xyzw = asuint((tex2D(motionVectorSampler, asfloat(r1.xyxx).xy).xyzw)).xyzw;
                precise float4 fxo_shader_fxo_precise_1558 = mad(asfloat(r4.xxxy), float4(2.0f, 0.0f, 0.0f, 2.0f), float4(-1.0f, 0.0f, 0.0f, -1.0f));
                r0.xw = asuint((fxo_shader_fxo_precise_1558)).xw;
                precise float4 fxo_shader_fxo_precise_1728 = asfloat(r0.yzyy) * asfloat(r0.xwxx);
                r0.xy = asuint((fxo_shader_fxo_precise_1728)).xy;
                precise float4 fxo_shader_fxo_precise_1848 = asfloat(r0.xyxx) * v1.zzzz;
                r0.xy = asuint((fxo_shader_fxo_precise_1848)).xy;
                precise float4 fxo_shader_fxo_precise_1959 = mad(asfloat(r0.xyxx), float4(g_heatIntensity, g_motionVectorScale, asfloat(g_framesU), asfloat(g_framesV)).yyyy, asfloat(r1.xyxx));
                r0.xy = asuint((fxo_shader_fxo_precise_1959)).xy;
                r1.xyzw = asuint((tex2D(approxSampler, asfloat(r0.xyxx).xy).xyzw)).xyzw;
                r0.xyzw = asuint((tex2D(motionVectorSampler, asfloat(r0.xyxx).xy).xyzw)).xyzw;
                precise float4 fxo_shader_fxo_precise_2334 = (-asfloat(r1.xyzw)) + asfloat(r2.xyzw);
                r2.xyzw = asuint((fxo_shader_fxo_precise_2334)).xyzw;
                precise float4 fxo_shader_fxo_precise_2461 = mad(v1.zzzz, asfloat(r2.xyzw), asfloat(r1.xyzw));
                r1.xyzw = asuint((fxo_shader_fxo_precise_2461)).xyzw;
                precise float4 fxo_shader_fxo_precise_2598 = asfloat(r1.yyyy) + asfloat(r1.xxxx);
                r0.x = asuint((fxo_shader_fxo_precise_2598)).x;
                precise float4 fxo_shader_fxo_precise_2716 = asfloat(r1.zzzz) + asfloat(r0.xxxx);
                r0.x = asuint((fxo_shader_fxo_precise_2716)).x;
                precise float4 fxo_shader_fxo_precise_2834 = asfloat(r1.wwww) + asfloat(r0.xxxx);
                r0.x = asuint((fxo_shader_fxo_precise_2834)).x;
                precise float4 fxo_shader_fxo_precise_2952 = asfloat(r0.xxxx) * (0.25f).xxxx;
                r0.x = asuint((fxo_shader_fxo_precise_2952)).x;
                r0.y = asuint((log2(asfloat(r0.xxxx)))).y;
                r0.x = asuint((rsqrt(asfloat(r0.xxxx)))).x;
                precise float4 fxo_shader_fxo_precise_3160 = float4(1.0f, 1.0f, 1.0f, 1.0f) / asfloat(r0.xxxx);
                r2.z = asuint((fxo_shader_fxo_precise_3160)).z;
                precise float4 fxo_shader_fxo_precise_3292 = asfloat(r0.yyyy) * (1.325f).xxxx;
                r0.x = asuint((fxo_shader_fxo_precise_3292)).x;
                r4.z = asuint((exp2(asfloat(r0.xxxx)))).z;
                r5.x = asuint((dot(float4(g_worldMatrix[0][0], g_worldMatrix[0][1], g_worldMatrix[0][2], g_worldMatrix[0][3]).xyzx.xyz, (-float4(g_sunLight.m_dir.x, g_sunLight.m_dir.y, g_sunLight.m_dir.z, 0.0f).xyzx).xyz).xxxx)).x;
                r5.y = asuint((dot(float4(g_worldMatrix[1][0], g_worldMatrix[1][1], g_worldMatrix[1][2], g_worldMatrix[1][3]).xyzx.xyz, (-float4(g_sunLight.m_dir.x, g_sunLight.m_dir.y, g_sunLight.m_dir.z, 0.0f).xyzx).xyz).xxxx)).y;
                r5.z = asuint((dot(float4(g_worldMatrix[2][0], g_worldMatrix[2][1], g_worldMatrix[2][2], g_worldMatrix[2][3]).xyzx.xyz, (-float4(g_sunLight.m_dir.x, g_sunLight.m_dir.y, g_sunLight.m_dir.z, 0.0f).xyzx).xyz).xxxx)).z;
                r0.x = asuint((dot(asfloat(r5.xyzx).xyz, asfloat(r5.xyzx).xyz).xxxx)).x;
                r0.x = asuint((rsqrt(asfloat(r0.xxxx)))).x;
                precise float4 fxo_shader_fxo_precise_4237 = asfloat(r0.xxxx) * asfloat(r5.xyzx);
                r5.xyz = asuint((fxo_shader_fxo_precise_4237)).xyz;
                r6.xyz = asuint((asfloat((float4(0.0f, 0.0f, 0.0f, 0.0f) < asfloat(r5.xyzx)) ? 0xffffffffu : 0u))).xyz;
                precise float4 fxo_shader_fxo_precise_4467 = asfloat(r5.xyzx) * asfloat(r5.xyzx);
                r5.xyz = asuint((fxo_shader_fxo_precise_4467)).xyz;
                r4.xy = asuint((asfloat(r1.xzxx))).xy;
                r2.xy = asuint((asfloat(r1.ywyy))).xy;
                r1.xyz = asuint((asuint(asfloat(r6.xyzx)) != 0u ? asfloat(r4.xyzx) : asfloat(r2.xyzx))).xyz;
                precise float4 fxo_shader_fxo_precise_4772 = asfloat(r1.xyzx) * float4(0.3183099f, 0.3183099f, 0.3183099f, 0.0f);
                r1.xyz = asuint((fxo_shader_fxo_precise_4772)).xyz;
                r0.x = asuint((dot(asfloat(r5.xyzx).xyz, asfloat(r1.xyzx).xyz).xxxx)).x;
            }
        }
    }
    if (fxo_selection4 == true) {
        if (fxo_selection3 == true) {
            if (fxo_selection2 == true) {
                if (fxo_selection1 == true) {
                    precise float4 fxo_shader_fxo_precise_5587 = saturate(asfloat(r0.xxxx) * float4(g_absorption.x, g_absorption.y, g_absorption.z, g_absorption.w).zzzz);
                    r0.y = asuint((fxo_shader_fxo_precise_5587)).y;
                    precise float4 fxo_shader_fxo_precise_5774 = (-float4(g_tintColor.x, g_tintColor.y, g_tintColor.z, g_tintColor.w).xyzx) + float4(g_tintRemap.x, g_tintRemap.y, g_tintRemap.z, g_tintRemap.w).xyzx;
                    r1.xyz = asuint((fxo_shader_fxo_precise_5774)).xyz;
                    precise float4 fxo_shader_fxo_precise_6009 = mad(asfloat(r0.yyyy), asfloat(r1.xyzx), float4(g_tintColor.x, g_tintColor.y, g_tintColor.z, g_tintColor.w).xyzx);
                    r1.xyz = asuint((fxo_shader_fxo_precise_6009)).xyz;
                    r1.xyz = asuint((log2(asfloat(r1.xyzx)))).xyz;
                    r0.y = asuint((log2(float4(g_absorption.x, g_absorption.y, g_absorption.z, g_absorption.w).yyyy))).y;
                    precise float4 fxo_shader_fxo_precise_6365 = asfloat(r1.xyzx) / asfloat(r0.yyyy);
                    r1.xyz = asuint((fxo_shader_fxo_precise_6365)).xyz;
                    precise float4 fxo_shader_fxo_precise_6487 = asfloat(r1.xyzx) + float4(1.0f, 1.0f, 1.0f, 0.0f);
                    r1.xyz = asuint((fxo_shader_fxo_precise_6487)).xyz;
                }
                else {
                    if (fxo_selection0 == true) {

                        v0.xyzw = input.sv_position0;
                        v1.xyzw = input.texcoord0;
                        v2.xyzw = input.texcoord1;
                        v3.xyzw = input.texcoord2;
                        v4.x = input.texcoord3;
                        v5.xyzw = input.texcoord4;

                        r0.xy = asuint((float4(asint(asuint(float4(g_heatIntensity, g_motionVectorScale, asfloat(g_framesU), asfloat(g_framesV)).zwzz))))).xy;
                        precise float4 fxo_shader_fxo_precise_139 = float4(1.0f, 1.0f, 1.0f, 1.0f) / asfloat(r0.xyxx);
                        r0.xy = asuint((fxo_shader_fxo_precise_139)).xy;
                        precise float4 fxo_shader_fxo_precise_267 = asfloat(r0.xyxy) * v5.xyzw;
                        r1.xyzw = asuint((fxo_shader_fxo_precise_267)).xyzw;
                        precise float4 fxo_shader_fxo_precise_380 = mad(v1.xyxy, asfloat(r0.xyxy), asfloat(r1.xyzw));
                        r1.xyzw = asuint((fxo_shader_fxo_precise_380)).xyzw;
                        r2.xyzw = asuint((tex2D(motionVectorSampler, asfloat(r1.zwzz).xy).xyzw)).xyzw;
                        r0.zw = asuint((log2(asfloat(r2.xxxy)))).zw;
                        precise float4 fxo_shader_fxo_precise_647 = asfloat(r0.zzzw) * float4(g_gammaCorrection.x, g_gammaCorrection.y, g_gammaCorrection.z, g_gammaCorrection.w).xxxx;
                        r0.zw = asuint((fxo_shader_fxo_precise_647)).zw;
                        r0.zw = asuint((exp2(asfloat(r0.zzzw)))).zw;
                        precise float4 fxo_shader_fxo_precise_893 = mad(asfloat(r0.zzzw), float4(0.0f, 0.0f, 2.0f, 2.0f), float4(0.0f, 0.0f, -1.0f, -1.0f));
                        r0.zw = asuint((fxo_shader_fxo_precise_893)).zw;
                        precise float4 fxo_shader_fxo_precise_1055 = asfloat(r0.xxxy) * asfloat(r0.zzzw);
                        r0.zw = asuint((fxo_shader_fxo_precise_1055)).zw;
                        precise float4 fxo_shader_fxo_precise_1175 = (-v1.zzzz) + (1.0f).xxxx;
                        r2.x = asuint((fxo_shader_fxo_precise_1175)).x;
                        precise float4 fxo_shader_fxo_precise_1282 = asfloat(r0.zzzw) * asfloat(r2.xxxx);
                        r0.zw = asuint((fxo_shader_fxo_precise_1282)).zw;
                        precise float4 fxo_shader_fxo_precise_1402 = mad((-asfloat(r0.zzzw)), float4(g_heatIntensity, g_motionVectorScale, asfloat(g_framesU), asfloat(g_framesV)).yyyy, asfloat(r1.zzzw));
                        r0.zw = asuint((fxo_shader_fxo_precise_1402)).zw;
                        r2.xyzw = asuint((tex2D(positiveSampler, asfloat(r0.zwzz).xy).xyzw)).xyzw;
                        r3.xyzw = asuint((tex2D(negativeSampler, asfloat(r0.zwzz).xy).xyzw)).xyzw;
                        r4.xyzw = asuint((tex2D(motionVectorSampler, asfloat(r1.xyxx).xy).xyzw)).xyzw;
                        r0.zw = asuint((log2(asfloat(r4.xxxy)))).zw;
                        precise float4 fxo_shader_fxo_precise_1910 = asfloat(r0.zzzw) * float4(g_gammaCorrection.x, g_gammaCorrection.y, g_gammaCorrection.z, g_gammaCorrection.w).xxxx;
                        r0.zw = asuint((fxo_shader_fxo_precise_1910)).zw;
                        r0.zw = asuint((exp2(asfloat(r0.zzzw)))).zw;
                        precise float4 fxo_shader_fxo_precise_2158 = mad(asfloat(r0.zzzw), float4(0.0f, 0.0f, 2.0f, 2.0f), float4(0.0f, 0.0f, -1.0f, -1.0f));
                        r0.zw = asuint((fxo_shader_fxo_precise_2158)).zw;
                        precise float4 fxo_shader_fxo_precise_2328 = asfloat(r0.xyxx) * asfloat(r0.zwzz);
                        r0.xy = asuint((fxo_shader_fxo_precise_2328)).xy;
                        precise float4 fxo_shader_fxo_precise_2448 = asfloat(r0.xyxx) * v1.zzzz;
                        r0.xy = asuint((fxo_shader_fxo_precise_2448)).xy;
                        precise float4 fxo_shader_fxo_precise_2559 = mad(asfloat(r0.xyxx), float4(g_heatIntensity, g_motionVectorScale, asfloat(g_framesU), asfloat(g_framesV)).yyyy, asfloat(r1.xyxx));
                        r0.xy = asuint((fxo_shader_fxo_precise_2559)).xy;
                        r1.xyzw = asuint((tex2D(positiveSampler, asfloat(r0.xyxx).xy).xyzw)).xyzw;
                        r0.xyzw = asuint((tex2D(negativeSampler, asfloat(r0.xyxx).xy).xyzw)).xyzw;
                        precise float4 fxo_shader_fxo_precise_2932 = (-asfloat(r1.xyzw)) + asfloat(r2.xyzw);
                        r2.xyzw = asuint((fxo_shader_fxo_precise_2932)).xyzw;
                        precise float4 fxo_shader_fxo_precise_3059 = mad(v1.zzzz, asfloat(r2.xyzw), asfloat(r1.xyzw));
                        r1.xyzw = asuint((fxo_shader_fxo_precise_3059)).xyzw;
                        precise float4 fxo_shader_fxo_precise_3196 = (-asfloat(r0.xyzw)) + asfloat(r3.xyzw);
                        r2.xyzw = asuint((fxo_shader_fxo_precise_3196)).xyzw;
                        precise float4 fxo_shader_fxo_precise_3323 = mad(v1.zzzz, asfloat(r2.xyzw), asfloat(r0.xyzw));
                        r0.xyzw = asuint((fxo_shader_fxo_precise_3323)).xyzw;
                        r2.x = asuint((dot(float4(g_worldMatrix[0][0], g_worldMatrix[0][1], g_worldMatrix[0][2], g_worldMatrix[0][3]).xyzx.xyz, (-float4(g_sunLight.m_dir.x, g_sunLight.m_dir.y, g_sunLight.m_dir.z, 0.0f).xyzx).xyz).xxxx)).x;
                        r2.y = asuint((dot(float4(g_worldMatrix[1][0], g_worldMatrix[1][1], g_worldMatrix[1][2], g_worldMatrix[1][3]).xyzx.xyz, (-float4(g_sunLight.m_dir.x, g_sunLight.m_dir.y, g_sunLight.m_dir.z, 0.0f).xyzx).xyz).xxxx)).y;
                        r2.z = asuint((dot(float4(g_worldMatrix[2][0], g_worldMatrix[2][1], g_worldMatrix[2][2], g_worldMatrix[2][3]).xyzx.xyz, (-float4(g_sunLight.m_dir.x, g_sunLight.m_dir.y, g_sunLight.m_dir.z, 0.0f).xyzx).xyz).xxxx)).z;
                        r2.w = asuint((dot(asfloat(r2.xyzx).xyz, asfloat(r2.xyzx).xyz).xxxx)).w;
                        r2.w = asuint((rsqrt(asfloat(r2.wwww)))).w;
                        precise float4 fxo_shader_fxo_precise_4245 = asfloat(r2.wwww) * asfloat(r2.xyzx);
                        r2.xyz = asuint((fxo_shader_fxo_precise_4245)).xyz;
                        r3.xyz = asuint((asfloat((float4(0.0f, 0.0f, 0.0f, 0.0f) < asfloat(r2.xyzx)) ? 0xffffffffu : 0u))).xyz;
                        precise float4 fxo_shader_fxo_precise_4475 = asfloat(r2.xyzx) * asfloat(r2.xyzx);
                        r2.xyz = asuint((fxo_shader_fxo_precise_4475)).xyz;
                        r0.xyz = asuint((asuint(asfloat(r3.xyzx)) != 0u ? asfloat(r1.xyzx) : asfloat(r0.xyzx))).xyz;
                        precise float4 fxo_shader_fxo_precise_4694 = asfloat(r0.xyzx) * float4(0.3183099f, 0.3183099f, 0.3183099f, 0.0f);
                        r0.xyz = asuint((fxo_shader_fxo_precise_4694)).xyz;
                        r0.x = asuint((dot(asfloat(r2.xyzx).xyz, asfloat(r0.xyzx).xyz).xxxx)).x;
                        precise float4 fxo_shader_fxo_precise_4907 = saturate(asfloat(r0.xxxx) * float4(g_absorption.x, g_absorption.y, g_absorption.z, g_absorption.w).zzzz);
                        r0.y = asuint((fxo_shader_fxo_precise_4907)).y;
                        precise float4 fxo_shader_fxo_precise_5094 = (-float4(g_tintColor.x, g_tintColor.y, g_tintColor.z, g_tintColor.w).xyzx) + float4(g_tintRemap.x, g_tintRemap.y, g_tintRemap.z, g_tintRemap.w).xyzx;
                        r1.xyz = asuint((fxo_shader_fxo_precise_5094)).xyz;
                        precise float4 fxo_shader_fxo_precise_5329 = mad(asfloat(r0.yyyy), asfloat(r1.xyzx), float4(g_tintColor.x, g_tintColor.y, g_tintColor.z, g_tintColor.w).xyzx);
                        r1.xyz = asuint((fxo_shader_fxo_precise_5329)).xyz;
                        r1.xyz = asuint((log2(asfloat(r1.xyzx)))).xyz;
                        r0.y = asuint((log2(float4(g_absorption.x, g_absorption.y, g_absorption.z, g_absorption.w).yyyy))).y;
                        precise float4 fxo_shader_fxo_precise_5685 = asfloat(r1.xyzx) / asfloat(r0.yyyy);
                        r1.xyz = asuint((fxo_shader_fxo_precise_5685)).xyz;
                        precise float4 fxo_shader_fxo_precise_5807 = asfloat(r1.xyzx) + float4(1.0f, 1.0f, 1.0f, 0.0f);
                        r1.xyz = asuint((fxo_shader_fxo_precise_5807)).xyz;
                    }
                    else {

                        v0.xyzw = input.sv_position0;
                        v1.xyzw = input.texcoord0;
                        v2.xyzw = input.texcoord1;
                        v3.xyzw = input.texcoord2;
                        v4.x = input.texcoord3;
                        v5.xyzw = input.texcoord4;

                        r0.xy = asuint((float4(asint(asuint(float4(g_heatIntensity, g_motionVectorScale, asfloat(g_framesU), asfloat(g_framesV)).zwzz))))).xy;
                        precise float4 fxo_shader_fxo_precise_139 = float4(1.0f, 1.0f, 1.0f, 1.0f) / asfloat(r0.xyxx);
                        r0.xy = asuint((fxo_shader_fxo_precise_139)).xy;
                        precise float4 fxo_shader_fxo_precise_267 = asfloat(r0.xyxy) * v5.xyzw;
                        r1.xyzw = asuint((fxo_shader_fxo_precise_267)).xyzw;
                        precise float4 fxo_shader_fxo_precise_380 = mad(v1.xyxy, asfloat(r0.xyxy), asfloat(r1.xyzw));
                        r1.xyzw = asuint((fxo_shader_fxo_precise_380)).xyzw;
                        r2.xyzw = asuint((tex2D(motionVectorSampler, asfloat(r1.zwzz).xy).xyzw)).xyzw;
                        r0.zw = asuint((log2(asfloat(r2.xxxy)))).zw;
                        precise float4 fxo_shader_fxo_precise_647 = asfloat(r0.zzzw) * float4(g_gammaCorrection.x, g_gammaCorrection.y, g_gammaCorrection.z, g_gammaCorrection.w).xxxx;
                        r0.zw = asuint((fxo_shader_fxo_precise_647)).zw;
                        r0.zw = asuint((exp2(asfloat(r0.zzzw)))).zw;
                        precise float4 fxo_shader_fxo_precise_893 = mad(asfloat(r0.zzzw), float4(0.0f, 0.0f, 2.0f, 2.0f), float4(0.0f, 0.0f, -1.0f, -1.0f));
                        r0.zw = asuint((fxo_shader_fxo_precise_893)).zw;
                        precise float4 fxo_shader_fxo_precise_1055 = asfloat(r0.xxxy) * asfloat(r0.zzzw);
                        r0.zw = asuint((fxo_shader_fxo_precise_1055)).zw;
                        precise float4 fxo_shader_fxo_precise_1175 = (-v1.zzzz) + (1.0f).xxxx;
                        r2.x = asuint((fxo_shader_fxo_precise_1175)).x;
                        precise float4 fxo_shader_fxo_precise_1282 = asfloat(r0.zzzw) * asfloat(r2.xxxx);
                        r0.zw = asuint((fxo_shader_fxo_precise_1282)).zw;
                        precise float4 fxo_shader_fxo_precise_1402 = mad((-asfloat(r0.zzzw)), float4(g_heatIntensity, g_motionVectorScale, asfloat(g_framesU), asfloat(g_framesV)).yyyy, asfloat(r1.zzzw));
                        r0.zw = asuint((fxo_shader_fxo_precise_1402)).zw;
                        r2.xyzw = asuint((tex2D(negativeSampler, asfloat(r0.zwzz).xy).xyzw)).xyzw;
                        r3.xyzw = asuint((tex2D(positiveSampler, asfloat(r0.zwzz).xy).xyzw)).xyzw;
                        r4.xyzw = asuint((tex2D(motionVectorSampler, asfloat(r1.xyxx).xy).xyzw)).xyzw;
                        r0.zw = asuint((log2(asfloat(r4.xxxy)))).zw;
                        precise float4 fxo_shader_fxo_precise_1910 = asfloat(r0.zzzw) * float4(g_gammaCorrection.x, g_gammaCorrection.y, g_gammaCorrection.z, g_gammaCorrection.w).xxxx;
                        r0.zw = asuint((fxo_shader_fxo_precise_1910)).zw;
                        r0.zw = asuint((exp2(asfloat(r0.zzzw)))).zw;
                        precise float4 fxo_shader_fxo_precise_2158 = mad(asfloat(r0.zzzw), float4(0.0f, 0.0f, 2.0f, 2.0f), float4(0.0f, 0.0f, -1.0f, -1.0f));
                        r0.zw = asuint((fxo_shader_fxo_precise_2158)).zw;
                        precise float4 fxo_shader_fxo_precise_2328 = asfloat(r0.xyxx) * asfloat(r0.zwzz);
                        r0.xy = asuint((fxo_shader_fxo_precise_2328)).xy;
                        precise float4 fxo_shader_fxo_precise_2448 = asfloat(r0.xyxx) * v1.zzzz;
                        r0.xy = asuint((fxo_shader_fxo_precise_2448)).xy;
                        precise float4 fxo_shader_fxo_precise_2559 = mad(asfloat(r0.xyxx), float4(g_heatIntensity, g_motionVectorScale, asfloat(g_framesU), asfloat(g_framesV)).yyyy, asfloat(r1.xyxx));
                        r0.xy = asuint((fxo_shader_fxo_precise_2559)).xy;
                        r1.xyzw = asuint((tex2D(negativeSampler, asfloat(r0.xyxx).xy).xyzw)).xyzw;
                        r0.xyzw = asuint((tex2D(positiveSampler, asfloat(r0.xyxx).xy).xyzw)).xyzw;
                        precise float4 fxo_shader_fxo_precise_2932 = (-asfloat(r1.xyzw)) + asfloat(r2.xyzw);
                        r2.xyzw = asuint((fxo_shader_fxo_precise_2932)).xyzw;
                        precise float4 fxo_shader_fxo_precise_3059 = mad(v1.zzzz, asfloat(r2.xyzw), asfloat(r1.xyzw));
                        r1.xyzw = asuint((fxo_shader_fxo_precise_3059)).xyzw;
                        precise float4 fxo_shader_fxo_precise_3196 = (-asfloat(r0.xyzw)) + asfloat(r3.xyzw);
                        r2.xyzw = asuint((fxo_shader_fxo_precise_3196)).xyzw;
                        precise float4 fxo_shader_fxo_precise_3323 = mad(v1.zzzz, asfloat(r2.xyzw), asfloat(r0.xyzw));
                        r0.xyzw = asuint((fxo_shader_fxo_precise_3323)).xyzw;
                        r2.x = asuint((dot(float4(g_worldMatrix[0][0], g_worldMatrix[0][1], g_worldMatrix[0][2], g_worldMatrix[0][3]).xyzx.xyz, (-float4(g_sunLight.m_dir.x, g_sunLight.m_dir.y, g_sunLight.m_dir.z, 0.0f).xyzx).xyz).xxxx)).x;
                        r2.y = asuint((dot(float4(g_worldMatrix[1][0], g_worldMatrix[1][1], g_worldMatrix[1][2], g_worldMatrix[1][3]).xyzx.xyz, (-float4(g_sunLight.m_dir.x, g_sunLight.m_dir.y, g_sunLight.m_dir.z, 0.0f).xyzx).xyz).xxxx)).y;
                        r2.z = asuint((dot(float4(g_worldMatrix[2][0], g_worldMatrix[2][1], g_worldMatrix[2][2], g_worldMatrix[2][3]).xyzx.xyz, (-float4(g_sunLight.m_dir.x, g_sunLight.m_dir.y, g_sunLight.m_dir.z, 0.0f).xyzx).xyz).xxxx)).z;
                        r2.w = asuint((dot(asfloat(r2.xyzx).xyz, asfloat(r2.xyzx).xyz).xxxx)).w;
                        r2.w = asuint((rsqrt(asfloat(r2.wwww)))).w;
                        precise float4 fxo_shader_fxo_precise_4245 = asfloat(r2.wwww) * asfloat(r2.xyzx);
                        r2.xyz = asuint((fxo_shader_fxo_precise_4245)).xyz;
                        r3.xyz = asuint((asfloat((float4(0.0f, 0.0f, 0.0f, 0.0f) < asfloat(r2.xyzx)) ? 0xffffffffu : 0u))).xyz;
                        precise float4 fxo_shader_fxo_precise_4475 = asfloat(r2.xyzx) * asfloat(r2.xyzx);
                        r2.xyz = asuint((fxo_shader_fxo_precise_4475)).xyz;
                        r0.xyz = asuint((asuint(asfloat(r3.xyzx)) != 0u ? asfloat(r0.xyzx) : asfloat(r1.xyzx))).xyz;
                        precise float4 fxo_shader_fxo_precise_4694 = asfloat(r0.xyzx) * float4(0.3183099f, 0.3183099f, 0.3183099f, 0.0f);
                        r0.xyz = asuint((fxo_shader_fxo_precise_4694)).xyz;
                        r0.x = asuint((dot(asfloat(r2.xyzx).xyz, asfloat(r0.xyzx).xyz).xxxx)).x;
                        precise float4 fxo_shader_fxo_precise_4907 = saturate(asfloat(r0.xxxx) * float4(g_absorption.x, g_absorption.y, g_absorption.z, g_absorption.w).zzzz);
                        r0.y = asuint((fxo_shader_fxo_precise_4907)).y;
                        precise float4 fxo_shader_fxo_precise_5094 = (-float4(g_tintColor.x, g_tintColor.y, g_tintColor.z, g_tintColor.w).xyzx) + float4(g_tintRemap.x, g_tintRemap.y, g_tintRemap.z, g_tintRemap.w).xyzx;
                        r1.xyz = asuint((fxo_shader_fxo_precise_5094)).xyz;
                        precise float4 fxo_shader_fxo_precise_5329 = mad(asfloat(r0.yyyy), asfloat(r1.xyzx), float4(g_tintColor.x, g_tintColor.y, g_tintColor.z, g_tintColor.w).xyzx);
                        r1.xyz = asuint((fxo_shader_fxo_precise_5329)).xyz;
                        r1.xyz = asuint((log2(asfloat(r1.xyzx)))).xyz;
                        r0.y = asuint((log2(float4(g_absorption.x, g_absorption.y, g_absorption.z, g_absorption.w).yyyy))).y;
                        precise float4 fxo_shader_fxo_precise_5685 = asfloat(r1.xyzx) / asfloat(r0.yyyy);
                        r1.xyz = asuint((fxo_shader_fxo_precise_5685)).xyz;
                        precise float4 fxo_shader_fxo_precise_5807 = asfloat(r1.xyzx) + float4(1.0f, 1.0f, 1.0f, 0.0f);
                        r1.xyz = asuint((fxo_shader_fxo_precise_5807)).xyz;
                    }
                }
            }
            else {
                if (fxo_selection1 == true) {
                    precise float4 fxo_shader_fxo_precise_4985 = saturate(asfloat(r0.xxxx) * float4(g_absorption.x, g_absorption.y, g_absorption.z, g_absorption.w).zzzz);
                    r0.y = asuint((fxo_shader_fxo_precise_4985)).y;
                    precise float4 fxo_shader_fxo_precise_5172 = (-float4(g_tintColor.x, g_tintColor.y, g_tintColor.z, g_tintColor.w).xyzx) + float4(g_tintRemap.x, g_tintRemap.y, g_tintRemap.z, g_tintRemap.w).xyzx;
                    r1.xyz = asuint((fxo_shader_fxo_precise_5172)).xyz;
                    precise float4 fxo_shader_fxo_precise_5407 = mad(asfloat(r0.yyyy), asfloat(r1.xyzx), float4(g_tintColor.x, g_tintColor.y, g_tintColor.z, g_tintColor.w).xyzx);
                    r1.xyz = asuint((fxo_shader_fxo_precise_5407)).xyz;
                    r1.xyz = asuint((log2(asfloat(r1.xyzx)))).xyz;
                    r0.y = asuint((log2(float4(g_absorption.x, g_absorption.y, g_absorption.z, g_absorption.w).yyyy))).y;
                    precise float4 fxo_shader_fxo_precise_5763 = asfloat(r1.xyzx) / asfloat(r0.yyyy);
                    r1.xyz = asuint((fxo_shader_fxo_precise_5763)).xyz;
                    precise float4 fxo_shader_fxo_precise_5885 = asfloat(r1.xyzx) + float4(1.0f, 1.0f, 1.0f, 0.0f);
                    r1.xyz = asuint((fxo_shader_fxo_precise_5885)).xyz;
                }
                else {
                    if (fxo_selection0 == true) {

                        v0.xyzw = input.sv_position0;
                        v1.xyzw = input.texcoord0;
                        v2.xyzw = input.texcoord1;
                        v3.xyzw = input.texcoord2;
                        v4.x = input.texcoord3;
                        v5.xyzw = input.texcoord4;

                        precise float4 fxo_shader_fxo_precise_0 = (-v1.zzzz) + (1.0f).xxxx;
                        r0.x = asuint((fxo_shader_fxo_precise_0)).x;
                        r0.yz = asuint((float4(asint(asuint(float4(g_heatIntensity, g_motionVectorScale, asfloat(g_framesU), asfloat(g_framesV)).zzwz))))).yz;
                        precise float4 fxo_shader_fxo_precise_239 = float4(1.0f, 1.0f, 1.0f, 1.0f) / asfloat(r0.yyzy);
                        r0.yz = asuint((fxo_shader_fxo_precise_239)).yz;
                        precise float4 fxo_shader_fxo_precise_367 = asfloat(r0.yzyz) * v5.xyzw;
                        r1.xyzw = asuint((fxo_shader_fxo_precise_367)).xyzw;
                        precise float4 fxo_shader_fxo_precise_480 = mad(v1.xyxy, asfloat(r0.yzyz), asfloat(r1.xyzw));
                        r1.xyzw = asuint((fxo_shader_fxo_precise_480)).xyzw;
                        r2.xyzw = asuint((tex2D(motionVectorSampler, asfloat(r1.zwzz).xy).xyzw)).xyzw;
                        precise float4 fxo_shader_fxo_precise_698 = mad(asfloat(r2.xyxx), float4(2.0f, 2.0f, 0.0f, 0.0f), float4(-1.0f, -1.0f, 0.0f, 0.0f));
                        r2.xy = asuint((fxo_shader_fxo_precise_698)).xy;
                        precise float4 fxo_shader_fxo_precise_861 = asfloat(r0.yzyy) * asfloat(r2.xyxx);
                        r2.xy = asuint((fxo_shader_fxo_precise_861)).xy;
                        precise float4 fxo_shader_fxo_precise_979 = asfloat(r0.xxxx) * asfloat(r2.xxxy);
                        r0.xw = asuint((fxo_shader_fxo_precise_979)).xw;
                        precise float4 fxo_shader_fxo_precise_1097 = mad((-asfloat(r0.xxxw)), float4(g_heatIntensity, g_motionVectorScale, asfloat(g_framesU), asfloat(g_framesV)).yyyy, asfloat(r1.zzzw));
                        r0.xw = asuint((fxo_shader_fxo_precise_1097)).xw;
                        r2.xyzw = asuint((tex2D(positiveSampler, asfloat(r0.xwxx).xy).xyzw)).xyzw;
                        r3.xyzw = asuint((tex2D(negativeSampler, asfloat(r0.xwxx).xy).xyzw)).xyzw;
                        r4.xyzw = asuint((tex2D(motionVectorSampler, asfloat(r1.xyxx).xy).xyzw)).xyzw;
                        precise float4 fxo_shader_fxo_precise_1556 = mad(asfloat(r4.xxxy), float4(2.0f, 0.0f, 0.0f, 2.0f), float4(-1.0f, 0.0f, 0.0f, -1.0f));
                        r0.xw = asuint((fxo_shader_fxo_precise_1556)).xw;
                        precise float4 fxo_shader_fxo_precise_1726 = asfloat(r0.yzyy) * asfloat(r0.xwxx);
                        r0.xy = asuint((fxo_shader_fxo_precise_1726)).xy;
                        precise float4 fxo_shader_fxo_precise_1846 = asfloat(r0.xyxx) * v1.zzzz;
                        r0.xy = asuint((fxo_shader_fxo_precise_1846)).xy;
                        precise float4 fxo_shader_fxo_precise_1957 = mad(asfloat(r0.xyxx), float4(g_heatIntensity, g_motionVectorScale, asfloat(g_framesU), asfloat(g_framesV)).yyyy, asfloat(r1.xyxx));
                        r0.xy = asuint((fxo_shader_fxo_precise_1957)).xy;
                        r1.xyzw = asuint((tex2D(positiveSampler, asfloat(r0.xyxx).xy).xyzw)).xyzw;
                        r0.xyzw = asuint((tex2D(negativeSampler, asfloat(r0.xyxx).xy).xyzw)).xyzw;
                        precise float4 fxo_shader_fxo_precise_2330 = (-asfloat(r1.xyzw)) + asfloat(r2.xyzw);
                        r2.xyzw = asuint((fxo_shader_fxo_precise_2330)).xyzw;
                        precise float4 fxo_shader_fxo_precise_2457 = mad(v1.zzzz, asfloat(r2.xyzw), asfloat(r1.xyzw));
                        r1.xyzw = asuint((fxo_shader_fxo_precise_2457)).xyzw;
                        precise float4 fxo_shader_fxo_precise_2594 = (-asfloat(r0.xyzw)) + asfloat(r3.xyzw);
                        r2.xyzw = asuint((fxo_shader_fxo_precise_2594)).xyzw;
                        precise float4 fxo_shader_fxo_precise_2721 = mad(v1.zzzz, asfloat(r2.xyzw), asfloat(r0.xyzw));
                        r0.xyzw = asuint((fxo_shader_fxo_precise_2721)).xyzw;
                        r2.x = asuint((dot(float4(g_worldMatrix[0][0], g_worldMatrix[0][1], g_worldMatrix[0][2], g_worldMatrix[0][3]).xyzx.xyz, (-float4(g_sunLight.m_dir.x, g_sunLight.m_dir.y, g_sunLight.m_dir.z, 0.0f).xyzx).xyz).xxxx)).x;
                        r2.y = asuint((dot(float4(g_worldMatrix[1][0], g_worldMatrix[1][1], g_worldMatrix[1][2], g_worldMatrix[1][3]).xyzx.xyz, (-float4(g_sunLight.m_dir.x, g_sunLight.m_dir.y, g_sunLight.m_dir.z, 0.0f).xyzx).xyz).xxxx)).y;
                        r2.z = asuint((dot(float4(g_worldMatrix[2][0], g_worldMatrix[2][1], g_worldMatrix[2][2], g_worldMatrix[2][3]).xyzx.xyz, (-float4(g_sunLight.m_dir.x, g_sunLight.m_dir.y, g_sunLight.m_dir.z, 0.0f).xyzx).xyz).xxxx)).z;
                        r2.w = asuint((dot(asfloat(r2.xyzx).xyz, asfloat(r2.xyzx).xyz).xxxx)).w;
                        r2.w = asuint((rsqrt(asfloat(r2.wwww)))).w;
                        precise float4 fxo_shader_fxo_precise_3643 = asfloat(r2.wwww) * asfloat(r2.xyzx);
                        r2.xyz = asuint((fxo_shader_fxo_precise_3643)).xyz;
                        r3.xyz = asuint((asfloat((float4(0.0f, 0.0f, 0.0f, 0.0f) < asfloat(r2.xyzx)) ? 0xffffffffu : 0u))).xyz;
                        precise float4 fxo_shader_fxo_precise_3873 = asfloat(r2.xyzx) * asfloat(r2.xyzx);
                        r2.xyz = asuint((fxo_shader_fxo_precise_3873)).xyz;
                        r0.xyz = asuint((asuint(asfloat(r3.xyzx)) != 0u ? asfloat(r1.xyzx) : asfloat(r0.xyzx))).xyz;
                        precise float4 fxo_shader_fxo_precise_4092 = asfloat(r0.xyzx) * float4(0.3183099f, 0.3183099f, 0.3183099f, 0.0f);
                        r0.xyz = asuint((fxo_shader_fxo_precise_4092)).xyz;
                        r0.x = asuint((dot(asfloat(r2.xyzx).xyz, asfloat(r0.xyzx).xyz).xxxx)).x;
                        precise float4 fxo_shader_fxo_precise_4305 = saturate(asfloat(r0.xxxx) * float4(g_absorption.x, g_absorption.y, g_absorption.z, g_absorption.w).zzzz);
                        r0.y = asuint((fxo_shader_fxo_precise_4305)).y;
                        precise float4 fxo_shader_fxo_precise_4492 = (-float4(g_tintColor.x, g_tintColor.y, g_tintColor.z, g_tintColor.w).xyzx) + float4(g_tintRemap.x, g_tintRemap.y, g_tintRemap.z, g_tintRemap.w).xyzx;
                        r1.xyz = asuint((fxo_shader_fxo_precise_4492)).xyz;
                        precise float4 fxo_shader_fxo_precise_4727 = mad(asfloat(r0.yyyy), asfloat(r1.xyzx), float4(g_tintColor.x, g_tintColor.y, g_tintColor.z, g_tintColor.w).xyzx);
                        r1.xyz = asuint((fxo_shader_fxo_precise_4727)).xyz;
                        r1.xyz = asuint((log2(asfloat(r1.xyzx)))).xyz;
                        r0.y = asuint((log2(float4(g_absorption.x, g_absorption.y, g_absorption.z, g_absorption.w).yyyy))).y;
                        precise float4 fxo_shader_fxo_precise_5083 = asfloat(r1.xyzx) / asfloat(r0.yyyy);
                        r1.xyz = asuint((fxo_shader_fxo_precise_5083)).xyz;
                        precise float4 fxo_shader_fxo_precise_5205 = asfloat(r1.xyzx) + float4(1.0f, 1.0f, 1.0f, 0.0f);
                        r1.xyz = asuint((fxo_shader_fxo_precise_5205)).xyz;
                    }
                    else {

                        v0.xyzw = input.sv_position0;
                        v1.xyzw = input.texcoord0;
                        v2.xyzw = input.texcoord1;
                        v3.xyzw = input.texcoord2;
                        v4.x = input.texcoord3;
                        v5.xyzw = input.texcoord4;

                        precise float4 fxo_shader_fxo_precise_0 = (-v1.zzzz) + (1.0f).xxxx;
                        r0.x = asuint((fxo_shader_fxo_precise_0)).x;
                        r0.yz = asuint((float4(asint(asuint(float4(g_heatIntensity, g_motionVectorScale, asfloat(g_framesU), asfloat(g_framesV)).zzwz))))).yz;
                        precise float4 fxo_shader_fxo_precise_239 = float4(1.0f, 1.0f, 1.0f, 1.0f) / asfloat(r0.yyzy);
                        r0.yz = asuint((fxo_shader_fxo_precise_239)).yz;
                        precise float4 fxo_shader_fxo_precise_367 = asfloat(r0.yzyz) * v5.xyzw;
                        r1.xyzw = asuint((fxo_shader_fxo_precise_367)).xyzw;
                        precise float4 fxo_shader_fxo_precise_480 = mad(v1.xyxy, asfloat(r0.yzyz), asfloat(r1.xyzw));
                        r1.xyzw = asuint((fxo_shader_fxo_precise_480)).xyzw;
                        r2.xyzw = asuint((tex2D(motionVectorSampler, asfloat(r1.zwzz).xy).xyzw)).xyzw;
                        precise float4 fxo_shader_fxo_precise_698 = mad(asfloat(r2.xyxx), float4(2.0f, 2.0f, 0.0f, 0.0f), float4(-1.0f, -1.0f, 0.0f, 0.0f));
                        r2.xy = asuint((fxo_shader_fxo_precise_698)).xy;
                        precise float4 fxo_shader_fxo_precise_861 = asfloat(r0.yzyy) * asfloat(r2.xyxx);
                        r2.xy = asuint((fxo_shader_fxo_precise_861)).xy;
                        precise float4 fxo_shader_fxo_precise_979 = asfloat(r0.xxxx) * asfloat(r2.xxxy);
                        r0.xw = asuint((fxo_shader_fxo_precise_979)).xw;
                        precise float4 fxo_shader_fxo_precise_1097 = mad((-asfloat(r0.xxxw)), float4(g_heatIntensity, g_motionVectorScale, asfloat(g_framesU), asfloat(g_framesV)).yyyy, asfloat(r1.zzzw));
                        r0.xw = asuint((fxo_shader_fxo_precise_1097)).xw;
                        r2.xyzw = asuint((tex2D(negativeSampler, asfloat(r0.xwxx).xy).xyzw)).xyzw;
                        r3.xyzw = asuint((tex2D(positiveSampler, asfloat(r0.xwxx).xy).xyzw)).xyzw;
                        r4.xyzw = asuint((tex2D(motionVectorSampler, asfloat(r1.xyxx).xy).xyzw)).xyzw;
                        precise float4 fxo_shader_fxo_precise_1556 = mad(asfloat(r4.xxxy), float4(2.0f, 0.0f, 0.0f, 2.0f), float4(-1.0f, 0.0f, 0.0f, -1.0f));
                        r0.xw = asuint((fxo_shader_fxo_precise_1556)).xw;
                        precise float4 fxo_shader_fxo_precise_1726 = asfloat(r0.yzyy) * asfloat(r0.xwxx);
                        r0.xy = asuint((fxo_shader_fxo_precise_1726)).xy;
                        precise float4 fxo_shader_fxo_precise_1846 = asfloat(r0.xyxx) * v1.zzzz;
                        r0.xy = asuint((fxo_shader_fxo_precise_1846)).xy;
                        precise float4 fxo_shader_fxo_precise_1957 = mad(asfloat(r0.xyxx), float4(g_heatIntensity, g_motionVectorScale, asfloat(g_framesU), asfloat(g_framesV)).yyyy, asfloat(r1.xyxx));
                        r0.xy = asuint((fxo_shader_fxo_precise_1957)).xy;
                        r1.xyzw = asuint((tex2D(negativeSampler, asfloat(r0.xyxx).xy).xyzw)).xyzw;
                        r0.xyzw = asuint((tex2D(positiveSampler, asfloat(r0.xyxx).xy).xyzw)).xyzw;
                        precise float4 fxo_shader_fxo_precise_2330 = (-asfloat(r1.xyzw)) + asfloat(r2.xyzw);
                        r2.xyzw = asuint((fxo_shader_fxo_precise_2330)).xyzw;
                        precise float4 fxo_shader_fxo_precise_2457 = mad(v1.zzzz, asfloat(r2.xyzw), asfloat(r1.xyzw));
                        r1.xyzw = asuint((fxo_shader_fxo_precise_2457)).xyzw;
                        precise float4 fxo_shader_fxo_precise_2594 = (-asfloat(r0.xyzw)) + asfloat(r3.xyzw);
                        r2.xyzw = asuint((fxo_shader_fxo_precise_2594)).xyzw;
                        precise float4 fxo_shader_fxo_precise_2721 = mad(v1.zzzz, asfloat(r2.xyzw), asfloat(r0.xyzw));
                        r0.xyzw = asuint((fxo_shader_fxo_precise_2721)).xyzw;
                        r2.x = asuint((dot(float4(g_worldMatrix[0][0], g_worldMatrix[0][1], g_worldMatrix[0][2], g_worldMatrix[0][3]).xyzx.xyz, (-float4(g_sunLight.m_dir.x, g_sunLight.m_dir.y, g_sunLight.m_dir.z, 0.0f).xyzx).xyz).xxxx)).x;
                        r2.y = asuint((dot(float4(g_worldMatrix[1][0], g_worldMatrix[1][1], g_worldMatrix[1][2], g_worldMatrix[1][3]).xyzx.xyz, (-float4(g_sunLight.m_dir.x, g_sunLight.m_dir.y, g_sunLight.m_dir.z, 0.0f).xyzx).xyz).xxxx)).y;
                        r2.z = asuint((dot(float4(g_worldMatrix[2][0], g_worldMatrix[2][1], g_worldMatrix[2][2], g_worldMatrix[2][3]).xyzx.xyz, (-float4(g_sunLight.m_dir.x, g_sunLight.m_dir.y, g_sunLight.m_dir.z, 0.0f).xyzx).xyz).xxxx)).z;
                        r2.w = asuint((dot(asfloat(r2.xyzx).xyz, asfloat(r2.xyzx).xyz).xxxx)).w;
                        r2.w = asuint((rsqrt(asfloat(r2.wwww)))).w;
                        precise float4 fxo_shader_fxo_precise_3643 = asfloat(r2.wwww) * asfloat(r2.xyzx);
                        r2.xyz = asuint((fxo_shader_fxo_precise_3643)).xyz;
                        r3.xyz = asuint((asfloat((float4(0.0f, 0.0f, 0.0f, 0.0f) < asfloat(r2.xyzx)) ? 0xffffffffu : 0u))).xyz;
                        precise float4 fxo_shader_fxo_precise_3873 = asfloat(r2.xyzx) * asfloat(r2.xyzx);
                        r2.xyz = asuint((fxo_shader_fxo_precise_3873)).xyz;
                        r0.xyz = asuint((asuint(asfloat(r3.xyzx)) != 0u ? asfloat(r0.xyzx) : asfloat(r1.xyzx))).xyz;
                        precise float4 fxo_shader_fxo_precise_4092 = asfloat(r0.xyzx) * float4(0.3183099f, 0.3183099f, 0.3183099f, 0.0f);
                        r0.xyz = asuint((fxo_shader_fxo_precise_4092)).xyz;
                        r0.x = asuint((dot(asfloat(r2.xyzx).xyz, asfloat(r0.xyzx).xyz).xxxx)).x;
                        precise float4 fxo_shader_fxo_precise_4305 = saturate(asfloat(r0.xxxx) * float4(g_absorption.x, g_absorption.y, g_absorption.z, g_absorption.w).zzzz);
                        r0.y = asuint((fxo_shader_fxo_precise_4305)).y;
                        precise float4 fxo_shader_fxo_precise_4492 = (-float4(g_tintColor.x, g_tintColor.y, g_tintColor.z, g_tintColor.w).xyzx) + float4(g_tintRemap.x, g_tintRemap.y, g_tintRemap.z, g_tintRemap.w).xyzx;
                        r1.xyz = asuint((fxo_shader_fxo_precise_4492)).xyz;
                        precise float4 fxo_shader_fxo_precise_4727 = mad(asfloat(r0.yyyy), asfloat(r1.xyzx), float4(g_tintColor.x, g_tintColor.y, g_tintColor.z, g_tintColor.w).xyzx);
                        r1.xyz = asuint((fxo_shader_fxo_precise_4727)).xyz;
                        r1.xyz = asuint((log2(asfloat(r1.xyzx)))).xyz;
                        r0.y = asuint((log2(float4(g_absorption.x, g_absorption.y, g_absorption.z, g_absorption.w).yyyy))).y;
                        precise float4 fxo_shader_fxo_precise_5083 = asfloat(r1.xyzx) / asfloat(r0.yyyy);
                        r1.xyz = asuint((fxo_shader_fxo_precise_5083)).xyz;
                        precise float4 fxo_shader_fxo_precise_5205 = asfloat(r1.xyzx) + float4(1.0f, 1.0f, 1.0f, 0.0f);
                        r1.xyz = asuint((fxo_shader_fxo_precise_5205)).xyz;
                    }
                }
            }
        }
        else {
            if (fxo_selection2 == true) {
                if (fxo_selection1 == true) {

                    v0.xyzw = input.sv_position0;
                    v1.xyzw = input.texcoord0;
                    v2.xyzw = input.texcoord1;
                    v3.xyzw = input.texcoord2;
                    v4.x = input.texcoord3;
                    v5.xyzw = input.texcoord4;

                    r0.xy = asuint((float4(asint(asuint(float4(g_heatIntensity, g_motionVectorScale, asfloat(g_framesU), asfloat(g_framesV)).zwzz))))).xy;
                    precise float4 fxo_shader_fxo_precise_139 = float4(1.0f, 1.0f, 1.0f, 1.0f) / asfloat(r0.xyxx);
                    r0.xy = asuint((fxo_shader_fxo_precise_139)).xy;
                    precise float4 fxo_shader_fxo_precise_267 = asfloat(r0.xyxy) * v5.xyzw;
                    r1.xyzw = asuint((fxo_shader_fxo_precise_267)).xyzw;
                    precise float4 fxo_shader_fxo_precise_380 = mad(v1.xyxy, asfloat(r0.xyxy), asfloat(r1.xyzw));
                    r1.xyzw = asuint((fxo_shader_fxo_precise_380)).xyzw;
                    r2.xyzw = asuint((tex2D(motionVectorSampler, asfloat(r1.zwzz).xy).xyzw)).xyzw;
                    r0.zw = asuint((log2(asfloat(r2.xxxy)))).zw;
                    precise float4 fxo_shader_fxo_precise_647 = asfloat(r0.zzzw) * float4(g_gammaCorrection.x, g_gammaCorrection.y, g_gammaCorrection.z, g_gammaCorrection.w).xxxx;
                    r0.zw = asuint((fxo_shader_fxo_precise_647)).zw;
                    r0.zw = asuint((exp2(asfloat(r0.zzzw)))).zw;
                    precise float4 fxo_shader_fxo_precise_893 = mad(asfloat(r0.zzzw), float4(0.0f, 0.0f, 2.0f, 2.0f), float4(0.0f, 0.0f, -1.0f, -1.0f));
                    r0.zw = asuint((fxo_shader_fxo_precise_893)).zw;
                    precise float4 fxo_shader_fxo_precise_1055 = asfloat(r0.xxxy) * asfloat(r0.zzzw);
                    r0.zw = asuint((fxo_shader_fxo_precise_1055)).zw;
                    precise float4 fxo_shader_fxo_precise_1175 = (-v1.zzzz) + (1.0f).xxxx;
                    r2.x = asuint((fxo_shader_fxo_precise_1175)).x;
                    precise float4 fxo_shader_fxo_precise_1282 = asfloat(r0.zzzw) * asfloat(r2.xxxx);
                    r0.zw = asuint((fxo_shader_fxo_precise_1282)).zw;
                    precise float4 fxo_shader_fxo_precise_1402 = mad((-asfloat(r0.zzzw)), float4(g_heatIntensity, g_motionVectorScale, asfloat(g_framesU), asfloat(g_framesV)).yyyy, asfloat(r1.zzzw));
                    r0.zw = asuint((fxo_shader_fxo_precise_1402)).zw;
                    r2.xyzw = asuint((tex2D(approxSampler, asfloat(r0.zwzz).xy).xyzw)).xyzw;
                    r3.xyzw = asuint((tex2D(motionVectorSampler, asfloat(r0.zwzz).xy).xyzw)).xyzw;
                    r4.xyzw = asuint((tex2D(motionVectorSampler, asfloat(r1.xyxx).xy).xyzw)).xyzw;
                    r0.zw = asuint((log2(asfloat(r4.xxxy)))).zw;
                    precise float4 fxo_shader_fxo_precise_1912 = asfloat(r0.zzzw) * float4(g_gammaCorrection.x, g_gammaCorrection.y, g_gammaCorrection.z, g_gammaCorrection.w).xxxx;
                    r0.zw = asuint((fxo_shader_fxo_precise_1912)).zw;
                    r0.zw = asuint((exp2(asfloat(r0.zzzw)))).zw;
                    precise float4 fxo_shader_fxo_precise_2160 = mad(asfloat(r0.zzzw), float4(0.0f, 0.0f, 2.0f, 2.0f), float4(0.0f, 0.0f, -1.0f, -1.0f));
                    r0.zw = asuint((fxo_shader_fxo_precise_2160)).zw;
                    precise float4 fxo_shader_fxo_precise_2330 = asfloat(r0.xyxx) * asfloat(r0.zwzz);
                    r0.xy = asuint((fxo_shader_fxo_precise_2330)).xy;
                    precise float4 fxo_shader_fxo_precise_2450 = asfloat(r0.xyxx) * v1.zzzz;
                    r0.xy = asuint((fxo_shader_fxo_precise_2450)).xy;
                    precise float4 fxo_shader_fxo_precise_2561 = mad(asfloat(r0.xyxx), float4(g_heatIntensity, g_motionVectorScale, asfloat(g_framesU), asfloat(g_framesV)).yyyy, asfloat(r1.xyxx));
                    r0.xy = asuint((fxo_shader_fxo_precise_2561)).xy;
                    r1.xyzw = asuint((tex2D(approxSampler, asfloat(r0.xyxx).xy).xyzw)).xyzw;
                    r0.xyzw = asuint((tex2D(motionVectorSampler, asfloat(r0.xyxx).xy).xyzw)).xyzw;
                    precise float4 fxo_shader_fxo_precise_2936 = (-asfloat(r1.xyzw)) + asfloat(r2.xyzw);
                    r2.xyzw = asuint((fxo_shader_fxo_precise_2936)).xyzw;
                    precise float4 fxo_shader_fxo_precise_3063 = mad(v1.zzzz, asfloat(r2.xyzw), asfloat(r1.xyzw));
                    r1.xyzw = asuint((fxo_shader_fxo_precise_3063)).xyzw;
                    precise float4 fxo_shader_fxo_precise_3200 = asfloat(r1.yyyy) + asfloat(r1.xxxx);
                    r0.x = asuint((fxo_shader_fxo_precise_3200)).x;
                    precise float4 fxo_shader_fxo_precise_3318 = asfloat(r1.zzzz) + asfloat(r0.xxxx);
                    r0.x = asuint((fxo_shader_fxo_precise_3318)).x;
                    precise float4 fxo_shader_fxo_precise_3436 = asfloat(r1.wwww) + asfloat(r0.xxxx);
                    r0.x = asuint((fxo_shader_fxo_precise_3436)).x;
                    precise float4 fxo_shader_fxo_precise_3554 = asfloat(r0.xxxx) * (0.25f).xxxx;
                    r0.x = asuint((fxo_shader_fxo_precise_3554)).x;
                    r0.y = asuint((log2(asfloat(r0.xxxx)))).y;
                    r0.x = asuint((rsqrt(asfloat(r0.xxxx)))).x;
                    precise float4 fxo_shader_fxo_precise_3762 = float4(1.0f, 1.0f, 1.0f, 1.0f) / asfloat(r0.xxxx);
                    r2.z = asuint((fxo_shader_fxo_precise_3762)).z;
                    precise float4 fxo_shader_fxo_precise_3894 = asfloat(r0.yyyy) * (1.325f).xxxx;
                    r0.x = asuint((fxo_shader_fxo_precise_3894)).x;
                    r0.z = asuint((exp2(asfloat(r0.xxxx)))).z;
                    r3.x = asuint((dot(float4(g_worldMatrix[0][0], g_worldMatrix[0][1], g_worldMatrix[0][2], g_worldMatrix[0][3]).xyzx.xyz, (-float4(g_sunLight.m_dir.x, g_sunLight.m_dir.y, g_sunLight.m_dir.z, 0.0f).xyzx).xyz).xxxx)).x;
                    r3.y = asuint((dot(float4(g_worldMatrix[1][0], g_worldMatrix[1][1], g_worldMatrix[1][2], g_worldMatrix[1][3]).xyzx.xyz, (-float4(g_sunLight.m_dir.x, g_sunLight.m_dir.y, g_sunLight.m_dir.z, 0.0f).xyzx).xyz).xxxx)).y;
                    r3.z = asuint((dot(float4(g_worldMatrix[2][0], g_worldMatrix[2][1], g_worldMatrix[2][2], g_worldMatrix[2][3]).xyzx.xyz, (-float4(g_sunLight.m_dir.x, g_sunLight.m_dir.y, g_sunLight.m_dir.z, 0.0f).xyzx).xyz).xxxx)).z;
                    r2.w = asuint((dot(asfloat(r3.xyzx).xyz, asfloat(r3.xyzx).xyz).xxxx)).w;
                    r2.w = asuint((rsqrt(asfloat(r2.wwww)))).w;
                    precise float4 fxo_shader_fxo_precise_4839 = asfloat(r2.wwww) * asfloat(r3.xyzx);
                    r3.xyz = asuint((fxo_shader_fxo_precise_4839)).xyz;
                    r4.xyz = asuint((asfloat((float4(0.0f, 0.0f, 0.0f, 0.0f) < asfloat(r3.xyzx)) ? 0xffffffffu : 0u))).xyz;
                    precise float4 fxo_shader_fxo_precise_5069 = asfloat(r3.xyzx) * asfloat(r3.xyzx);
                    r3.xyz = asuint((fxo_shader_fxo_precise_5069)).xyz;
                    r0.xy = asuint((asfloat(r1.xzxx))).xy;
                    r2.xy = asuint((asfloat(r1.ywyy))).xy;
                    r0.xyz = asuint((asuint(asfloat(r4.xyzx)) != 0u ? asfloat(r0.xyzx) : asfloat(r2.xyzx))).xyz;
                    precise float4 fxo_shader_fxo_precise_5374 = asfloat(r0.xyzx) * float4(0.3183099f, 0.3183099f, 0.3183099f, 0.0f);
                    r0.xyz = asuint((fxo_shader_fxo_precise_5374)).xyz;
                    r0.x = asuint((dot(asfloat(r3.xyzx).xyz, asfloat(r0.xyzx).xyz).xxxx)).x;
                    precise float4 fxo_shader_fxo_precise_5587 = saturate(asfloat(r0.xxxx) * float4(g_absorption.x, g_absorption.y, g_absorption.z, g_absorption.w).zzzz);
                    r0.y = asuint((fxo_shader_fxo_precise_5587)).y;
                    precise float4 fxo_shader_fxo_precise_5774 = (-float4(g_tintColor.x, g_tintColor.y, g_tintColor.z, g_tintColor.w).xyzx) + float4(g_tintRemap.x, g_tintRemap.y, g_tintRemap.z, g_tintRemap.w).xyzx;
                    r1.xyz = asuint((fxo_shader_fxo_precise_5774)).xyz;
                    precise float4 fxo_shader_fxo_precise_6009 = mad(asfloat(r0.yyyy), asfloat(r1.xyzx), float4(g_tintColor.x, g_tintColor.y, g_tintColor.z, g_tintColor.w).xyzx);
                    r1.xyz = asuint((fxo_shader_fxo_precise_6009)).xyz;
                    r1.xyz = asuint((log2(asfloat(r1.xyzx)))).xyz;
                    r0.y = asuint((log2(float4(g_absorption.x, g_absorption.y, g_absorption.z, g_absorption.w).yyyy))).y;
                    precise float4 fxo_shader_fxo_precise_6365 = asfloat(r1.xyzx) / asfloat(r0.yyyy);
                    r1.xyz = asuint((fxo_shader_fxo_precise_6365)).xyz;
                    precise float4 fxo_shader_fxo_precise_6487 = asfloat(r1.xyzx) + float4(1.0f, 1.0f, 1.0f, 0.0f);
                    r1.xyz = asuint((fxo_shader_fxo_precise_6487)).xyz;
                }
                else {

                    v0.xyzw = input.sv_position0;
                    v1.xyzw = input.texcoord0;
                    v2.xyzw = input.texcoord1;
                    v3.xyzw = input.texcoord2;
                    v4.x = input.texcoord3;
                    v5.xyzw = input.texcoord4;

                    r0.xy = asuint((float4(asint(asuint(float4(g_heatIntensity, g_motionVectorScale, asfloat(g_framesU), asfloat(g_framesV)).zwzz))))).xy;
                    precise float4 fxo_shader_fxo_precise_139 = float4(1.0f, 1.0f, 1.0f, 1.0f) / asfloat(r0.xyxx);
                    r0.xy = asuint((fxo_shader_fxo_precise_139)).xy;
                    precise float4 fxo_shader_fxo_precise_267 = asfloat(r0.xyxy) * v5.xyzw;
                    r1.xyzw = asuint((fxo_shader_fxo_precise_267)).xyzw;
                    precise float4 fxo_shader_fxo_precise_380 = mad(v1.xyxy, asfloat(r0.xyxy), asfloat(r1.xyzw));
                    r1.xyzw = asuint((fxo_shader_fxo_precise_380)).xyzw;
                    r2.xyzw = asuint((tex2D(motionVectorSampler, asfloat(r1.zwzz).xy).xyzw)).xyzw;
                    r0.zw = asuint((log2(asfloat(r2.xxxy)))).zw;
                    precise float4 fxo_shader_fxo_precise_647 = asfloat(r0.zzzw) * float4(g_gammaCorrection.x, g_gammaCorrection.y, g_gammaCorrection.z, g_gammaCorrection.w).xxxx;
                    r0.zw = asuint((fxo_shader_fxo_precise_647)).zw;
                    r0.zw = asuint((exp2(asfloat(r0.zzzw)))).zw;
                    precise float4 fxo_shader_fxo_precise_893 = mad(asfloat(r0.zzzw), float4(0.0f, 0.0f, 2.0f, 2.0f), float4(0.0f, 0.0f, -1.0f, -1.0f));
                    r0.zw = asuint((fxo_shader_fxo_precise_893)).zw;
                    precise float4 fxo_shader_fxo_precise_1055 = asfloat(r0.xxxy) * asfloat(r0.zzzw);
                    r0.zw = asuint((fxo_shader_fxo_precise_1055)).zw;
                    precise float4 fxo_shader_fxo_precise_1175 = (-v1.zzzz) + (1.0f).xxxx;
                    r2.x = asuint((fxo_shader_fxo_precise_1175)).x;
                    precise float4 fxo_shader_fxo_precise_1282 = asfloat(r0.zzzw) * asfloat(r2.xxxx);
                    r0.zw = asuint((fxo_shader_fxo_precise_1282)).zw;
                    precise float4 fxo_shader_fxo_precise_1402 = mad((-asfloat(r0.zzzw)), float4(g_heatIntensity, g_motionVectorScale, asfloat(g_framesU), asfloat(g_framesV)).yyyy, asfloat(r1.zzzw));
                    r0.zw = asuint((fxo_shader_fxo_precise_1402)).zw;
                    r2.xyzw = asuint((tex2D(negativeSampler, asfloat(r0.zwzz).xy).xyzw)).xyzw;
                    r3.xyzw = asuint((tex2D(positiveSampler, asfloat(r0.zwzz).xy).xyzw)).xyzw;
                    r4.xyzw = asuint((tex2D(motionVectorSampler, asfloat(r1.xyxx).xy).xyzw)).xyzw;
                    r0.zw = asuint((log2(asfloat(r4.xxxy)))).zw;
                    precise float4 fxo_shader_fxo_precise_1910 = asfloat(r0.zzzw) * float4(g_gammaCorrection.x, g_gammaCorrection.y, g_gammaCorrection.z, g_gammaCorrection.w).xxxx;
                    r0.zw = asuint((fxo_shader_fxo_precise_1910)).zw;
                    r0.zw = asuint((exp2(asfloat(r0.zzzw)))).zw;
                    precise float4 fxo_shader_fxo_precise_2158 = mad(asfloat(r0.zzzw), float4(0.0f, 0.0f, 2.0f, 2.0f), float4(0.0f, 0.0f, -1.0f, -1.0f));
                    r0.zw = asuint((fxo_shader_fxo_precise_2158)).zw;
                    precise float4 fxo_shader_fxo_precise_2328 = asfloat(r0.xyxx) * asfloat(r0.zwzz);
                    r0.xy = asuint((fxo_shader_fxo_precise_2328)).xy;
                    precise float4 fxo_shader_fxo_precise_2448 = asfloat(r0.xyxx) * v1.zzzz;
                    r0.xy = asuint((fxo_shader_fxo_precise_2448)).xy;
                    precise float4 fxo_shader_fxo_precise_2559 = mad(asfloat(r0.xyxx), float4(g_heatIntensity, g_motionVectorScale, asfloat(g_framesU), asfloat(g_framesV)).yyyy, asfloat(r1.xyxx));
                    r0.xy = asuint((fxo_shader_fxo_precise_2559)).xy;
                    r1.xyzw = asuint((tex2D(negativeSampler, asfloat(r0.xyxx).xy).xyzw)).xyzw;
                    r0.xyzw = asuint((tex2D(positiveSampler, asfloat(r0.xyxx).xy).xyzw)).xyzw;
                    precise float4 fxo_shader_fxo_precise_2932 = (-asfloat(r1.xyzx)) + asfloat(r2.xyzx);
                    r2.xyz = asuint((fxo_shader_fxo_precise_2932)).xyz;
                    precise float4 fxo_shader_fxo_precise_3057 = mad(v1.zzzz, asfloat(r2.xyzx), asfloat(r1.xyzx));
                    r1.xyz = asuint((fxo_shader_fxo_precise_3057)).xyz;
                    precise float4 fxo_shader_fxo_precise_3192 = (-asfloat(r0.xyzw)) + asfloat(r3.xyzw);
                    r2.xyzw = asuint((fxo_shader_fxo_precise_3192)).xyzw;
                    precise float4 fxo_shader_fxo_precise_3319 = mad(v1.zzzz, asfloat(r2.xyzw), asfloat(r0.xyzw));
                    r0.xyzw = asuint((fxo_shader_fxo_precise_3319)).xyzw;
                    r2.x = asuint((dot(float4(g_worldMatrix[0][0], g_worldMatrix[0][1], g_worldMatrix[0][2], g_worldMatrix[0][3]).xyzx.xyz, (-float4(g_sunLight.m_dir.x, g_sunLight.m_dir.y, g_sunLight.m_dir.z, 0.0f).xyzx).xyz).xxxx)).x;
                    r2.y = asuint((dot(float4(g_worldMatrix[1][0], g_worldMatrix[1][1], g_worldMatrix[1][2], g_worldMatrix[1][3]).xyzx.xyz, (-float4(g_sunLight.m_dir.x, g_sunLight.m_dir.y, g_sunLight.m_dir.z, 0.0f).xyzx).xyz).xxxx)).y;
                    r2.z = asuint((dot(float4(g_worldMatrix[2][0], g_worldMatrix[2][1], g_worldMatrix[2][2], g_worldMatrix[2][3]).xyzx.xyz, (-float4(g_sunLight.m_dir.x, g_sunLight.m_dir.y, g_sunLight.m_dir.z, 0.0f).xyzx).xyz).xxxx)).z;
                    r1.w = asuint((dot(asfloat(r2.xyzx).xyz, asfloat(r2.xyzx).xyz).xxxx)).w;
                    r1.w = asuint((rsqrt(asfloat(r1.wwww)))).w;
                    precise float4 fxo_shader_fxo_precise_4241 = asfloat(r1.wwww) * asfloat(r2.xyzx);
                    r2.xyz = asuint((fxo_shader_fxo_precise_4241)).xyz;
                    r3.xyz = asuint((asfloat((float4(0.0f, 0.0f, 0.0f, 0.0f) < asfloat(r2.xyzx)) ? 0xffffffffu : 0u))).xyz;
                    precise float4 fxo_shader_fxo_precise_4471 = asfloat(r2.xyzx) * asfloat(r2.xyzx);
                    r2.xyz = asuint((fxo_shader_fxo_precise_4471)).xyz;
                    r0.xyz = asuint((asuint(asfloat(r3.xyzx)) != 0u ? asfloat(r0.xyzx) : asfloat(r1.xyzx))).xyz;
                    precise float4 fxo_shader_fxo_precise_4690 = asfloat(r0.xyzx) * float4(0.3183099f, 0.3183099f, 0.3183099f, 0.0f);
                    r0.xyz = asuint((fxo_shader_fxo_precise_4690)).xyz;
                    r0.x = asuint((dot(asfloat(r2.xyzx).xyz, asfloat(r0.xyzx).xyz).xxxx)).x;
                    precise float4 fxo_shader_fxo_precise_4903 = saturate(asfloat(r0.xxxx) * float4(g_absorption.x, g_absorption.y, g_absorption.z, g_absorption.w).zzzz);
                    r0.y = asuint((fxo_shader_fxo_precise_4903)).y;
                    precise float4 fxo_shader_fxo_precise_5090 = (-float4(g_tintColor.x, g_tintColor.y, g_tintColor.z, g_tintColor.w).xyzx) + float4(g_tintRemap.x, g_tintRemap.y, g_tintRemap.z, g_tintRemap.w).xyzx;
                    r1.xyz = asuint((fxo_shader_fxo_precise_5090)).xyz;
                    precise float4 fxo_shader_fxo_precise_5325 = mad(asfloat(r0.yyyy), asfloat(r1.xyzx), float4(g_tintColor.x, g_tintColor.y, g_tintColor.z, g_tintColor.w).xyzx);
                    r1.xyz = asuint((fxo_shader_fxo_precise_5325)).xyz;
                    r1.xyz = asuint((log2(asfloat(r1.xyzx)))).xyz;
                    r0.y = asuint((log2(float4(g_absorption.x, g_absorption.y, g_absorption.z, g_absorption.w).yyyy))).y;
                    precise float4 fxo_shader_fxo_precise_5681 = asfloat(r1.xyzx) / asfloat(r0.yyyy);
                    r1.xyz = asuint((fxo_shader_fxo_precise_5681)).xyz;
                    precise float4 fxo_shader_fxo_precise_5803 = asfloat(r1.xyzx) + float4(1.0f, 1.0f, 1.0f, 0.0f);
                    r1.xyz = asuint((fxo_shader_fxo_precise_5803)).xyz;
                }
            }
            else {
                if (fxo_selection1 == true) {

                    v0.xyzw = input.sv_position0;
                    v1.xyzw = input.texcoord0;
                    v2.xyzw = input.texcoord1;
                    v3.xyzw = input.texcoord2;
                    v4.x = input.texcoord3;
                    v5.xyzw = input.texcoord4;

                    precise float4 fxo_shader_fxo_precise_0 = (-v1.zzzz) + (1.0f).xxxx;
                    r0.x = asuint((fxo_shader_fxo_precise_0)).x;
                    r0.yz = asuint((float4(asint(asuint(float4(g_heatIntensity, g_motionVectorScale, asfloat(g_framesU), asfloat(g_framesV)).zzwz))))).yz;
                    precise float4 fxo_shader_fxo_precise_239 = float4(1.0f, 1.0f, 1.0f, 1.0f) / asfloat(r0.yyzy);
                    r0.yz = asuint((fxo_shader_fxo_precise_239)).yz;
                    precise float4 fxo_shader_fxo_precise_367 = asfloat(r0.yzyz) * v5.xyzw;
                    r1.xyzw = asuint((fxo_shader_fxo_precise_367)).xyzw;
                    precise float4 fxo_shader_fxo_precise_480 = mad(v1.xyxy, asfloat(r0.yzyz), asfloat(r1.xyzw));
                    r1.xyzw = asuint((fxo_shader_fxo_precise_480)).xyzw;
                    r2.xyzw = asuint((tex2D(motionVectorSampler, asfloat(r1.zwzz).xy).xyzw)).xyzw;
                    precise float4 fxo_shader_fxo_precise_698 = mad(asfloat(r2.xyxx), float4(2.0f, 2.0f, 0.0f, 0.0f), float4(-1.0f, -1.0f, 0.0f, 0.0f));
                    r2.xy = asuint((fxo_shader_fxo_precise_698)).xy;
                    precise float4 fxo_shader_fxo_precise_861 = asfloat(r0.yzyy) * asfloat(r2.xyxx);
                    r2.xy = asuint((fxo_shader_fxo_precise_861)).xy;
                    precise float4 fxo_shader_fxo_precise_979 = asfloat(r0.xxxx) * asfloat(r2.xxxy);
                    r0.xw = asuint((fxo_shader_fxo_precise_979)).xw;
                    precise float4 fxo_shader_fxo_precise_1097 = mad((-asfloat(r0.xxxw)), float4(g_heatIntensity, g_motionVectorScale, asfloat(g_framesU), asfloat(g_framesV)).yyyy, asfloat(r1.zzzw));
                    r0.xw = asuint((fxo_shader_fxo_precise_1097)).xw;
                    r2.xyzw = asuint((tex2D(approxSampler, asfloat(r0.xwxx).xy).xyzw)).xyzw;
                    r3.xyzw = asuint((tex2D(motionVectorSampler, asfloat(r0.xwxx).xy).xyzw)).xyzw;
                    r4.xyzw = asuint((tex2D(motionVectorSampler, asfloat(r1.xyxx).xy).xyzw)).xyzw;
                    precise float4 fxo_shader_fxo_precise_1558 = mad(asfloat(r4.xxxy), float4(2.0f, 0.0f, 0.0f, 2.0f), float4(-1.0f, 0.0f, 0.0f, -1.0f));
                    r0.xw = asuint((fxo_shader_fxo_precise_1558)).xw;
                    precise float4 fxo_shader_fxo_precise_1728 = asfloat(r0.yzyy) * asfloat(r0.xwxx);
                    r0.xy = asuint((fxo_shader_fxo_precise_1728)).xy;
                    precise float4 fxo_shader_fxo_precise_1848 = asfloat(r0.xyxx) * v1.zzzz;
                    r0.xy = asuint((fxo_shader_fxo_precise_1848)).xy;
                    precise float4 fxo_shader_fxo_precise_1959 = mad(asfloat(r0.xyxx), float4(g_heatIntensity, g_motionVectorScale, asfloat(g_framesU), asfloat(g_framesV)).yyyy, asfloat(r1.xyxx));
                    r0.xy = asuint((fxo_shader_fxo_precise_1959)).xy;
                    r1.xyzw = asuint((tex2D(approxSampler, asfloat(r0.xyxx).xy).xyzw)).xyzw;
                    r0.xyzw = asuint((tex2D(motionVectorSampler, asfloat(r0.xyxx).xy).xyzw)).xyzw;
                    precise float4 fxo_shader_fxo_precise_2334 = (-asfloat(r1.xyzw)) + asfloat(r2.xyzw);
                    r2.xyzw = asuint((fxo_shader_fxo_precise_2334)).xyzw;
                    precise float4 fxo_shader_fxo_precise_2461 = mad(v1.zzzz, asfloat(r2.xyzw), asfloat(r1.xyzw));
                    r1.xyzw = asuint((fxo_shader_fxo_precise_2461)).xyzw;
                    precise float4 fxo_shader_fxo_precise_2598 = asfloat(r1.yyyy) + asfloat(r1.xxxx);
                    r0.x = asuint((fxo_shader_fxo_precise_2598)).x;
                    precise float4 fxo_shader_fxo_precise_2716 = asfloat(r1.zzzz) + asfloat(r0.xxxx);
                    r0.x = asuint((fxo_shader_fxo_precise_2716)).x;
                    precise float4 fxo_shader_fxo_precise_2834 = asfloat(r1.wwww) + asfloat(r0.xxxx);
                    r0.x = asuint((fxo_shader_fxo_precise_2834)).x;
                    precise float4 fxo_shader_fxo_precise_2952 = asfloat(r0.xxxx) * (0.25f).xxxx;
                    r0.x = asuint((fxo_shader_fxo_precise_2952)).x;
                    r0.y = asuint((log2(asfloat(r0.xxxx)))).y;
                    r0.x = asuint((rsqrt(asfloat(r0.xxxx)))).x;
                    precise float4 fxo_shader_fxo_precise_3160 = float4(1.0f, 1.0f, 1.0f, 1.0f) / asfloat(r0.xxxx);
                    r2.z = asuint((fxo_shader_fxo_precise_3160)).z;
                    precise float4 fxo_shader_fxo_precise_3292 = asfloat(r0.yyyy) * (1.325f).xxxx;
                    r0.x = asuint((fxo_shader_fxo_precise_3292)).x;
                    r0.z = asuint((exp2(asfloat(r0.xxxx)))).z;
                    r3.x = asuint((dot(float4(g_worldMatrix[0][0], g_worldMatrix[0][1], g_worldMatrix[0][2], g_worldMatrix[0][3]).xyzx.xyz, (-float4(g_sunLight.m_dir.x, g_sunLight.m_dir.y, g_sunLight.m_dir.z, 0.0f).xyzx).xyz).xxxx)).x;
                    r3.y = asuint((dot(float4(g_worldMatrix[1][0], g_worldMatrix[1][1], g_worldMatrix[1][2], g_worldMatrix[1][3]).xyzx.xyz, (-float4(g_sunLight.m_dir.x, g_sunLight.m_dir.y, g_sunLight.m_dir.z, 0.0f).xyzx).xyz).xxxx)).y;
                    r3.z = asuint((dot(float4(g_worldMatrix[2][0], g_worldMatrix[2][1], g_worldMatrix[2][2], g_worldMatrix[2][3]).xyzx.xyz, (-float4(g_sunLight.m_dir.x, g_sunLight.m_dir.y, g_sunLight.m_dir.z, 0.0f).xyzx).xyz).xxxx)).z;
                    r2.w = asuint((dot(asfloat(r3.xyzx).xyz, asfloat(r3.xyzx).xyz).xxxx)).w;
                    r2.w = asuint((rsqrt(asfloat(r2.wwww)))).w;
                    precise float4 fxo_shader_fxo_precise_4237 = asfloat(r2.wwww) * asfloat(r3.xyzx);
                    r3.xyz = asuint((fxo_shader_fxo_precise_4237)).xyz;
                    r4.xyz = asuint((asfloat((float4(0.0f, 0.0f, 0.0f, 0.0f) < asfloat(r3.xyzx)) ? 0xffffffffu : 0u))).xyz;
                    precise float4 fxo_shader_fxo_precise_4467 = asfloat(r3.xyzx) * asfloat(r3.xyzx);
                    r3.xyz = asuint((fxo_shader_fxo_precise_4467)).xyz;
                    r0.xy = asuint((asfloat(r1.xzxx))).xy;
                    r2.xy = asuint((asfloat(r1.ywyy))).xy;
                    r0.xyz = asuint((asuint(asfloat(r4.xyzx)) != 0u ? asfloat(r0.xyzx) : asfloat(r2.xyzx))).xyz;
                    precise float4 fxo_shader_fxo_precise_4772 = asfloat(r0.xyzx) * float4(0.3183099f, 0.3183099f, 0.3183099f, 0.0f);
                    r0.xyz = asuint((fxo_shader_fxo_precise_4772)).xyz;
                    r0.x = asuint((dot(asfloat(r3.xyzx).xyz, asfloat(r0.xyzx).xyz).xxxx)).x;
                    precise float4 fxo_shader_fxo_precise_4985 = saturate(asfloat(r0.xxxx) * float4(g_absorption.x, g_absorption.y, g_absorption.z, g_absorption.w).zzzz);
                    r0.y = asuint((fxo_shader_fxo_precise_4985)).y;
                    precise float4 fxo_shader_fxo_precise_5172 = (-float4(g_tintColor.x, g_tintColor.y, g_tintColor.z, g_tintColor.w).xyzx) + float4(g_tintRemap.x, g_tintRemap.y, g_tintRemap.z, g_tintRemap.w).xyzx;
                    r1.xyz = asuint((fxo_shader_fxo_precise_5172)).xyz;
                    precise float4 fxo_shader_fxo_precise_5407 = mad(asfloat(r0.yyyy), asfloat(r1.xyzx), float4(g_tintColor.x, g_tintColor.y, g_tintColor.z, g_tintColor.w).xyzx);
                    r1.xyz = asuint((fxo_shader_fxo_precise_5407)).xyz;
                    r1.xyz = asuint((log2(asfloat(r1.xyzx)))).xyz;
                    r0.y = asuint((log2(float4(g_absorption.x, g_absorption.y, g_absorption.z, g_absorption.w).yyyy))).y;
                    precise float4 fxo_shader_fxo_precise_5763 = asfloat(r1.xyzx) / asfloat(r0.yyyy);
                    r1.xyz = asuint((fxo_shader_fxo_precise_5763)).xyz;
                    precise float4 fxo_shader_fxo_precise_5885 = asfloat(r1.xyzx) + float4(1.0f, 1.0f, 1.0f, 0.0f);
                    r1.xyz = asuint((fxo_shader_fxo_precise_5885)).xyz;
                }
                else {

                    v0.xyzw = input.sv_position0;
                    v1.xyzw = input.texcoord0;
                    v2.xyzw = input.texcoord1;
                    v3.xyzw = input.texcoord2;
                    v4.x = input.texcoord3;
                    v5.xyzw = input.texcoord4;

                    precise float4 fxo_shader_fxo_precise_0 = (-v1.zzzz) + (1.0f).xxxx;
                    r0.x = asuint((fxo_shader_fxo_precise_0)).x;
                    r0.yz = asuint((float4(asint(asuint(float4(g_heatIntensity, g_motionVectorScale, asfloat(g_framesU), asfloat(g_framesV)).zzwz))))).yz;
                    precise float4 fxo_shader_fxo_precise_239 = float4(1.0f, 1.0f, 1.0f, 1.0f) / asfloat(r0.yyzy);
                    r0.yz = asuint((fxo_shader_fxo_precise_239)).yz;
                    precise float4 fxo_shader_fxo_precise_367 = asfloat(r0.yzyz) * v5.xyzw;
                    r1.xyzw = asuint((fxo_shader_fxo_precise_367)).xyzw;
                    precise float4 fxo_shader_fxo_precise_480 = mad(v1.xyxy, asfloat(r0.yzyz), asfloat(r1.xyzw));
                    r1.xyzw = asuint((fxo_shader_fxo_precise_480)).xyzw;
                    r2.xyzw = asuint((tex2D(motionVectorSampler, asfloat(r1.zwzz).xy).xyzw)).xyzw;
                    precise float4 fxo_shader_fxo_precise_698 = mad(asfloat(r2.xyxx), float4(2.0f, 2.0f, 0.0f, 0.0f), float4(-1.0f, -1.0f, 0.0f, 0.0f));
                    r2.xy = asuint((fxo_shader_fxo_precise_698)).xy;
                    precise float4 fxo_shader_fxo_precise_861 = asfloat(r0.yzyy) * asfloat(r2.xyxx);
                    r2.xy = asuint((fxo_shader_fxo_precise_861)).xy;
                    precise float4 fxo_shader_fxo_precise_979 = asfloat(r0.xxxx) * asfloat(r2.xxxy);
                    r0.xw = asuint((fxo_shader_fxo_precise_979)).xw;
                    precise float4 fxo_shader_fxo_precise_1097 = mad((-asfloat(r0.xxxw)), float4(g_heatIntensity, g_motionVectorScale, asfloat(g_framesU), asfloat(g_framesV)).yyyy, asfloat(r1.zzzw));
                    r0.xw = asuint((fxo_shader_fxo_precise_1097)).xw;
                    r2.xyzw = asuint((tex2D(negativeSampler, asfloat(r0.xwxx).xy).xyzw)).xyzw;
                    r3.xyzw = asuint((tex2D(positiveSampler, asfloat(r0.xwxx).xy).xyzw)).xyzw;
                    r4.xyzw = asuint((tex2D(motionVectorSampler, asfloat(r1.xyxx).xy).xyzw)).xyzw;
                    precise float4 fxo_shader_fxo_precise_1556 = mad(asfloat(r4.xxxy), float4(2.0f, 0.0f, 0.0f, 2.0f), float4(-1.0f, 0.0f, 0.0f, -1.0f));
                    r0.xw = asuint((fxo_shader_fxo_precise_1556)).xw;
                    precise float4 fxo_shader_fxo_precise_1726 = asfloat(r0.yzyy) * asfloat(r0.xwxx);
                    r0.xy = asuint((fxo_shader_fxo_precise_1726)).xy;
                    precise float4 fxo_shader_fxo_precise_1846 = asfloat(r0.xyxx) * v1.zzzz;
                    r0.xy = asuint((fxo_shader_fxo_precise_1846)).xy;
                    precise float4 fxo_shader_fxo_precise_1957 = mad(asfloat(r0.xyxx), float4(g_heatIntensity, g_motionVectorScale, asfloat(g_framesU), asfloat(g_framesV)).yyyy, asfloat(r1.xyxx));
                    r0.xy = asuint((fxo_shader_fxo_precise_1957)).xy;
                    r1.xyzw = asuint((tex2D(negativeSampler, asfloat(r0.xyxx).xy).xyzw)).xyzw;
                    r0.xyzw = asuint((tex2D(positiveSampler, asfloat(r0.xyxx).xy).xyzw)).xyzw;
                    precise float4 fxo_shader_fxo_precise_2330 = (-asfloat(r1.xyzx)) + asfloat(r2.xyzx);
                    r2.xyz = asuint((fxo_shader_fxo_precise_2330)).xyz;
                    precise float4 fxo_shader_fxo_precise_2455 = mad(v1.zzzz, asfloat(r2.xyzx), asfloat(r1.xyzx));
                    r1.xyz = asuint((fxo_shader_fxo_precise_2455)).xyz;
                    precise float4 fxo_shader_fxo_precise_2590 = (-asfloat(r0.xyzw)) + asfloat(r3.xyzw);
                    r2.xyzw = asuint((fxo_shader_fxo_precise_2590)).xyzw;
                    precise float4 fxo_shader_fxo_precise_2717 = mad(v1.zzzz, asfloat(r2.xyzw), asfloat(r0.xyzw));
                    r0.xyzw = asuint((fxo_shader_fxo_precise_2717)).xyzw;
                    r2.x = asuint((dot(float4(g_worldMatrix[0][0], g_worldMatrix[0][1], g_worldMatrix[0][2], g_worldMatrix[0][3]).xyzx.xyz, (-float4(g_sunLight.m_dir.x, g_sunLight.m_dir.y, g_sunLight.m_dir.z, 0.0f).xyzx).xyz).xxxx)).x;
                    r2.y = asuint((dot(float4(g_worldMatrix[1][0], g_worldMatrix[1][1], g_worldMatrix[1][2], g_worldMatrix[1][3]).xyzx.xyz, (-float4(g_sunLight.m_dir.x, g_sunLight.m_dir.y, g_sunLight.m_dir.z, 0.0f).xyzx).xyz).xxxx)).y;
                    r2.z = asuint((dot(float4(g_worldMatrix[2][0], g_worldMatrix[2][1], g_worldMatrix[2][2], g_worldMatrix[2][3]).xyzx.xyz, (-float4(g_sunLight.m_dir.x, g_sunLight.m_dir.y, g_sunLight.m_dir.z, 0.0f).xyzx).xyz).xxxx)).z;
                    r1.w = asuint((dot(asfloat(r2.xyzx).xyz, asfloat(r2.xyzx).xyz).xxxx)).w;
                    r1.w = asuint((rsqrt(asfloat(r1.wwww)))).w;
                    precise float4 fxo_shader_fxo_precise_3639 = asfloat(r1.wwww) * asfloat(r2.xyzx);
                    r2.xyz = asuint((fxo_shader_fxo_precise_3639)).xyz;
                    r3.xyz = asuint((asfloat((float4(0.0f, 0.0f, 0.0f, 0.0f) < asfloat(r2.xyzx)) ? 0xffffffffu : 0u))).xyz;
                    precise float4 fxo_shader_fxo_precise_3869 = asfloat(r2.xyzx) * asfloat(r2.xyzx);
                    r2.xyz = asuint((fxo_shader_fxo_precise_3869)).xyz;
                    r0.xyz = asuint((asuint(asfloat(r3.xyzx)) != 0u ? asfloat(r0.xyzx) : asfloat(r1.xyzx))).xyz;
                    precise float4 fxo_shader_fxo_precise_4088 = asfloat(r0.xyzx) * float4(0.3183099f, 0.3183099f, 0.3183099f, 0.0f);
                    r0.xyz = asuint((fxo_shader_fxo_precise_4088)).xyz;
                    r0.x = asuint((dot(asfloat(r2.xyzx).xyz, asfloat(r0.xyzx).xyz).xxxx)).x;
                    precise float4 fxo_shader_fxo_precise_4301 = saturate(asfloat(r0.xxxx) * float4(g_absorption.x, g_absorption.y, g_absorption.z, g_absorption.w).zzzz);
                    r0.y = asuint((fxo_shader_fxo_precise_4301)).y;
                    precise float4 fxo_shader_fxo_precise_4488 = (-float4(g_tintColor.x, g_tintColor.y, g_tintColor.z, g_tintColor.w).xyzx) + float4(g_tintRemap.x, g_tintRemap.y, g_tintRemap.z, g_tintRemap.w).xyzx;
                    r1.xyz = asuint((fxo_shader_fxo_precise_4488)).xyz;
                    precise float4 fxo_shader_fxo_precise_4723 = mad(asfloat(r0.yyyy), asfloat(r1.xyzx), float4(g_tintColor.x, g_tintColor.y, g_tintColor.z, g_tintColor.w).xyzx);
                    r1.xyz = asuint((fxo_shader_fxo_precise_4723)).xyz;
                    r1.xyz = asuint((log2(asfloat(r1.xyzx)))).xyz;
                    r0.y = asuint((log2(float4(g_absorption.x, g_absorption.y, g_absorption.z, g_absorption.w).yyyy))).y;
                    precise float4 fxo_shader_fxo_precise_5079 = asfloat(r1.xyzx) / asfloat(r0.yyyy);
                    r1.xyz = asuint((fxo_shader_fxo_precise_5079)).xyz;
                    precise float4 fxo_shader_fxo_precise_5201 = asfloat(r1.xyzx) + float4(1.0f, 1.0f, 1.0f, 0.0f);
                    r1.xyz = asuint((fxo_shader_fxo_precise_5201)).xyz;
                }
            }
        }
    }
    else {
        if (fxo_selection3 == true) {
            if (fxo_selection2 == true) {
                if (fxo_selection1 == false) {
                    if (fxo_selection0 == true) {

                        v0.xyzw = input.sv_position0;
                        v1.xyzw = input.texcoord0;
                        v2.xyzw = input.texcoord1;
                        v3.xyzw = input.texcoord2;
                        v4.x = input.texcoord3;
                        v5.xyzw = input.texcoord4;

                        r0.xy = asuint((float4(asint(asuint(float4(g_heatIntensity, g_motionVectorScale, asfloat(g_framesU), asfloat(g_framesV)).zwzz))))).xy;
                        precise float4 fxo_shader_fxo_precise_139 = float4(1.0f, 1.0f, 1.0f, 1.0f) / asfloat(r0.xyxx);
                        r0.xy = asuint((fxo_shader_fxo_precise_139)).xy;
                        precise float4 fxo_shader_fxo_precise_267 = asfloat(r0.xyxy) * v5.xyzw;
                        r1.xyzw = asuint((fxo_shader_fxo_precise_267)).xyzw;
                        precise float4 fxo_shader_fxo_precise_380 = mad(v1.xyxy, asfloat(r0.xyxy), asfloat(r1.xyzw));
                        r1.xyzw = asuint((fxo_shader_fxo_precise_380)).xyzw;
                        r2.xyzw = asuint((tex2D(motionVectorSampler, asfloat(r1.zwzz).xy).xyzw)).xyzw;
                        r0.zw = asuint((log2(asfloat(r2.xxxy)))).zw;
                        precise float4 fxo_shader_fxo_precise_647 = asfloat(r0.zzzw) * float4(g_gammaCorrection.x, g_gammaCorrection.y, g_gammaCorrection.z, g_gammaCorrection.w).xxxx;
                        r0.zw = asuint((fxo_shader_fxo_precise_647)).zw;
                        r0.zw = asuint((exp2(asfloat(r0.zzzw)))).zw;
                        precise float4 fxo_shader_fxo_precise_893 = mad(asfloat(r0.zzzw), float4(0.0f, 0.0f, 2.0f, 2.0f), float4(0.0f, 0.0f, -1.0f, -1.0f));
                        r0.zw = asuint((fxo_shader_fxo_precise_893)).zw;
                        precise float4 fxo_shader_fxo_precise_1055 = asfloat(r0.xxxy) * asfloat(r0.zzzw);
                        r0.zw = asuint((fxo_shader_fxo_precise_1055)).zw;
                        precise float4 fxo_shader_fxo_precise_1175 = (-v1.zzzz) + (1.0f).xxxx;
                        r2.x = asuint((fxo_shader_fxo_precise_1175)).x;
                        precise float4 fxo_shader_fxo_precise_1282 = asfloat(r0.zzzw) * asfloat(r2.xxxx);
                        r0.zw = asuint((fxo_shader_fxo_precise_1282)).zw;
                        precise float4 fxo_shader_fxo_precise_1402 = mad((-asfloat(r0.zzzw)), float4(g_heatIntensity, g_motionVectorScale, asfloat(g_framesU), asfloat(g_framesV)).yyyy, asfloat(r1.zzzw));
                        r0.zw = asuint((fxo_shader_fxo_precise_1402)).zw;
                        r2.xyzw = asuint((tex2D(positiveSampler, asfloat(r0.zwzz).xy).xyzw)).xyzw;
                        r3.xyzw = asuint((tex2D(negativeSampler, asfloat(r0.zwzz).xy).xyzw)).xyzw;
                        r4.xyzw = asuint((tex2D(motionVectorSampler, asfloat(r1.xyxx).xy).xyzw)).xyzw;
                        r0.zw = asuint((log2(asfloat(r4.xxxy)))).zw;
                        precise float4 fxo_shader_fxo_precise_1910 = asfloat(r0.zzzw) * float4(g_gammaCorrection.x, g_gammaCorrection.y, g_gammaCorrection.z, g_gammaCorrection.w).xxxx;
                        r0.zw = asuint((fxo_shader_fxo_precise_1910)).zw;
                        r0.zw = asuint((exp2(asfloat(r0.zzzw)))).zw;
                        precise float4 fxo_shader_fxo_precise_2158 = mad(asfloat(r0.zzzw), float4(0.0f, 0.0f, 2.0f, 2.0f), float4(0.0f, 0.0f, -1.0f, -1.0f));
                        r0.zw = asuint((fxo_shader_fxo_precise_2158)).zw;
                        precise float4 fxo_shader_fxo_precise_2328 = asfloat(r0.xyxx) * asfloat(r0.zwzz);
                        r0.xy = asuint((fxo_shader_fxo_precise_2328)).xy;
                        precise float4 fxo_shader_fxo_precise_2448 = asfloat(r0.xyxx) * v1.zzzz;
                        r0.xy = asuint((fxo_shader_fxo_precise_2448)).xy;
                        precise float4 fxo_shader_fxo_precise_2559 = mad(asfloat(r0.xyxx), float4(g_heatIntensity, g_motionVectorScale, asfloat(g_framesU), asfloat(g_framesV)).yyyy, asfloat(r1.xyxx));
                        r0.xy = asuint((fxo_shader_fxo_precise_2559)).xy;
                        r1.xyzw = asuint((tex2D(positiveSampler, asfloat(r0.xyxx).xy).xyzw)).xyzw;
                        r0.xyzw = asuint((tex2D(negativeSampler, asfloat(r0.xyxx).xy).xyzw)).xyzw;
                        precise float4 fxo_shader_fxo_precise_2932 = (-asfloat(r1.xyzw)) + asfloat(r2.xyzw);
                        r2.xyzw = asuint((fxo_shader_fxo_precise_2932)).xyzw;
                        precise float4 fxo_shader_fxo_precise_3059 = mad(v1.zzzz, asfloat(r2.xyzw), asfloat(r1.xyzw));
                        r1.xyzw = asuint((fxo_shader_fxo_precise_3059)).xyzw;
                        precise float4 fxo_shader_fxo_precise_3196 = (-asfloat(r0.xyzw)) + asfloat(r3.xyzw);
                        r2.xyzw = asuint((fxo_shader_fxo_precise_3196)).xyzw;
                        precise float4 fxo_shader_fxo_precise_3323 = mad(v1.zzzz, asfloat(r2.xyzw), asfloat(r0.xyzw));
                        r0.xyzw = asuint((fxo_shader_fxo_precise_3323)).xyzw;
                        r2.x = asuint((dot(float4(g_worldMatrix[0][0], g_worldMatrix[0][1], g_worldMatrix[0][2], g_worldMatrix[0][3]).xyzx.xyz, (-float4(g_sunLight.m_dir.x, g_sunLight.m_dir.y, g_sunLight.m_dir.z, 0.0f).xyzx).xyz).xxxx)).x;
                        r2.y = asuint((dot(float4(g_worldMatrix[1][0], g_worldMatrix[1][1], g_worldMatrix[1][2], g_worldMatrix[1][3]).xyzx.xyz, (-float4(g_sunLight.m_dir.x, g_sunLight.m_dir.y, g_sunLight.m_dir.z, 0.0f).xyzx).xyz).xxxx)).y;
                        r2.z = asuint((dot(float4(g_worldMatrix[2][0], g_worldMatrix[2][1], g_worldMatrix[2][2], g_worldMatrix[2][3]).xyzx.xyz, (-float4(g_sunLight.m_dir.x, g_sunLight.m_dir.y, g_sunLight.m_dir.z, 0.0f).xyzx).xyz).xxxx)).z;
                        r2.w = asuint((dot(asfloat(r2.xyzx).xyz, asfloat(r2.xyzx).xyz).xxxx)).w;
                        r2.w = asuint((rsqrt(asfloat(r2.wwww)))).w;
                        precise float4 fxo_shader_fxo_precise_4245 = asfloat(r2.wwww) * asfloat(r2.xyzx);
                        r2.xyz = asuint((fxo_shader_fxo_precise_4245)).xyz;
                        r3.xyz = asuint((asfloat((float4(0.0f, 0.0f, 0.0f, 0.0f) < asfloat(r2.xyzx)) ? 0xffffffffu : 0u))).xyz;
                        precise float4 fxo_shader_fxo_precise_4475 = asfloat(r2.xyzx) * asfloat(r2.xyzx);
                        r2.xyz = asuint((fxo_shader_fxo_precise_4475)).xyz;
                        r0.xyz = asuint((asuint(asfloat(r3.xyzx)) != 0u ? asfloat(r1.xyzx) : asfloat(r0.xyzx))).xyz;
                        precise float4 fxo_shader_fxo_precise_4694 = asfloat(r0.xyzx) * float4(0.3183099f, 0.3183099f, 0.3183099f, 0.0f);
                        r0.xyz = asuint((fxo_shader_fxo_precise_4694)).xyz;
                        r0.x = asuint((dot(asfloat(r2.xyzx).xyz, asfloat(r0.xyzx).xyz).xxxx)).x;
                    }
                    else {

                        v0.xyzw = input.sv_position0;
                        v1.xyzw = input.texcoord0;
                        v2.xyzw = input.texcoord1;
                        v3.xyzw = input.texcoord2;
                        v4.x = input.texcoord3;
                        v5.xyzw = input.texcoord4;

                        r0.xy = asuint((float4(asint(asuint(float4(g_heatIntensity, g_motionVectorScale, asfloat(g_framesU), asfloat(g_framesV)).zwzz))))).xy;
                        precise float4 fxo_shader_fxo_precise_139 = float4(1.0f, 1.0f, 1.0f, 1.0f) / asfloat(r0.xyxx);
                        r0.xy = asuint((fxo_shader_fxo_precise_139)).xy;
                        precise float4 fxo_shader_fxo_precise_267 = asfloat(r0.xyxy) * v5.xyzw;
                        r1.xyzw = asuint((fxo_shader_fxo_precise_267)).xyzw;
                        precise float4 fxo_shader_fxo_precise_380 = mad(v1.xyxy, asfloat(r0.xyxy), asfloat(r1.xyzw));
                        r1.xyzw = asuint((fxo_shader_fxo_precise_380)).xyzw;
                        r2.xyzw = asuint((tex2D(motionVectorSampler, asfloat(r1.zwzz).xy).xyzw)).xyzw;
                        r0.zw = asuint((log2(asfloat(r2.xxxy)))).zw;
                        precise float4 fxo_shader_fxo_precise_647 = asfloat(r0.zzzw) * float4(g_gammaCorrection.x, g_gammaCorrection.y, g_gammaCorrection.z, g_gammaCorrection.w).xxxx;
                        r0.zw = asuint((fxo_shader_fxo_precise_647)).zw;
                        r0.zw = asuint((exp2(asfloat(r0.zzzw)))).zw;
                        precise float4 fxo_shader_fxo_precise_893 = mad(asfloat(r0.zzzw), float4(0.0f, 0.0f, 2.0f, 2.0f), float4(0.0f, 0.0f, -1.0f, -1.0f));
                        r0.zw = asuint((fxo_shader_fxo_precise_893)).zw;
                        precise float4 fxo_shader_fxo_precise_1055 = asfloat(r0.xxxy) * asfloat(r0.zzzw);
                        r0.zw = asuint((fxo_shader_fxo_precise_1055)).zw;
                        precise float4 fxo_shader_fxo_precise_1175 = (-v1.zzzz) + (1.0f).xxxx;
                        r2.x = asuint((fxo_shader_fxo_precise_1175)).x;
                        precise float4 fxo_shader_fxo_precise_1282 = asfloat(r0.zzzw) * asfloat(r2.xxxx);
                        r0.zw = asuint((fxo_shader_fxo_precise_1282)).zw;
                        precise float4 fxo_shader_fxo_precise_1402 = mad((-asfloat(r0.zzzw)), float4(g_heatIntensity, g_motionVectorScale, asfloat(g_framesU), asfloat(g_framesV)).yyyy, asfloat(r1.zzzw));
                        r0.zw = asuint((fxo_shader_fxo_precise_1402)).zw;
                        r2.xyzw = asuint((tex2D(negativeSampler, asfloat(r0.zwzz).xy).xyzw)).xyzw;
                        r3.xyzw = asuint((tex2D(positiveSampler, asfloat(r0.zwzz).xy).xyzw)).xyzw;
                        r4.xyzw = asuint((tex2D(motionVectorSampler, asfloat(r1.xyxx).xy).xyzw)).xyzw;
                        r0.zw = asuint((log2(asfloat(r4.xxxy)))).zw;
                        precise float4 fxo_shader_fxo_precise_1910 = asfloat(r0.zzzw) * float4(g_gammaCorrection.x, g_gammaCorrection.y, g_gammaCorrection.z, g_gammaCorrection.w).xxxx;
                        r0.zw = asuint((fxo_shader_fxo_precise_1910)).zw;
                        r0.zw = asuint((exp2(asfloat(r0.zzzw)))).zw;
                        precise float4 fxo_shader_fxo_precise_2158 = mad(asfloat(r0.zzzw), float4(0.0f, 0.0f, 2.0f, 2.0f), float4(0.0f, 0.0f, -1.0f, -1.0f));
                        r0.zw = asuint((fxo_shader_fxo_precise_2158)).zw;
                        precise float4 fxo_shader_fxo_precise_2328 = asfloat(r0.xyxx) * asfloat(r0.zwzz);
                        r0.xy = asuint((fxo_shader_fxo_precise_2328)).xy;
                        precise float4 fxo_shader_fxo_precise_2448 = asfloat(r0.xyxx) * v1.zzzz;
                        r0.xy = asuint((fxo_shader_fxo_precise_2448)).xy;
                        precise float4 fxo_shader_fxo_precise_2559 = mad(asfloat(r0.xyxx), float4(g_heatIntensity, g_motionVectorScale, asfloat(g_framesU), asfloat(g_framesV)).yyyy, asfloat(r1.xyxx));
                        r0.xy = asuint((fxo_shader_fxo_precise_2559)).xy;
                        r1.xyzw = asuint((tex2D(negativeSampler, asfloat(r0.xyxx).xy).xyzw)).xyzw;
                        r0.xyzw = asuint((tex2D(positiveSampler, asfloat(r0.xyxx).xy).xyzw)).xyzw;
                        precise float4 fxo_shader_fxo_precise_2932 = (-asfloat(r1.xyzw)) + asfloat(r2.xyzw);
                        r2.xyzw = asuint((fxo_shader_fxo_precise_2932)).xyzw;
                        precise float4 fxo_shader_fxo_precise_3059 = mad(v1.zzzz, asfloat(r2.xyzw), asfloat(r1.xyzw));
                        r1.xyzw = asuint((fxo_shader_fxo_precise_3059)).xyzw;
                        precise float4 fxo_shader_fxo_precise_3196 = (-asfloat(r0.xyzw)) + asfloat(r3.xyzw);
                        r2.xyzw = asuint((fxo_shader_fxo_precise_3196)).xyzw;
                        precise float4 fxo_shader_fxo_precise_3323 = mad(v1.zzzz, asfloat(r2.xyzw), asfloat(r0.xyzw));
                        r0.xyzw = asuint((fxo_shader_fxo_precise_3323)).xyzw;
                        r2.x = asuint((dot(float4(g_worldMatrix[0][0], g_worldMatrix[0][1], g_worldMatrix[0][2], g_worldMatrix[0][3]).xyzx.xyz, (-float4(g_sunLight.m_dir.x, g_sunLight.m_dir.y, g_sunLight.m_dir.z, 0.0f).xyzx).xyz).xxxx)).x;
                        r2.y = asuint((dot(float4(g_worldMatrix[1][0], g_worldMatrix[1][1], g_worldMatrix[1][2], g_worldMatrix[1][3]).xyzx.xyz, (-float4(g_sunLight.m_dir.x, g_sunLight.m_dir.y, g_sunLight.m_dir.z, 0.0f).xyzx).xyz).xxxx)).y;
                        r2.z = asuint((dot(float4(g_worldMatrix[2][0], g_worldMatrix[2][1], g_worldMatrix[2][2], g_worldMatrix[2][3]).xyzx.xyz, (-float4(g_sunLight.m_dir.x, g_sunLight.m_dir.y, g_sunLight.m_dir.z, 0.0f).xyzx).xyz).xxxx)).z;
                        r2.w = asuint((dot(asfloat(r2.xyzx).xyz, asfloat(r2.xyzx).xyz).xxxx)).w;
                        r2.w = asuint((rsqrt(asfloat(r2.wwww)))).w;
                        precise float4 fxo_shader_fxo_precise_4245 = asfloat(r2.wwww) * asfloat(r2.xyzx);
                        r2.xyz = asuint((fxo_shader_fxo_precise_4245)).xyz;
                        r3.xyz = asuint((asfloat((float4(0.0f, 0.0f, 0.0f, 0.0f) < asfloat(r2.xyzx)) ? 0xffffffffu : 0u))).xyz;
                        precise float4 fxo_shader_fxo_precise_4475 = asfloat(r2.xyzx) * asfloat(r2.xyzx);
                        r2.xyz = asuint((fxo_shader_fxo_precise_4475)).xyz;
                        r0.xyz = asuint((asuint(asfloat(r3.xyzx)) != 0u ? asfloat(r0.xyzx) : asfloat(r1.xyzx))).xyz;
                        precise float4 fxo_shader_fxo_precise_4694 = asfloat(r0.xyzx) * float4(0.3183099f, 0.3183099f, 0.3183099f, 0.0f);
                        r0.xyz = asuint((fxo_shader_fxo_precise_4694)).xyz;
                        r0.x = asuint((dot(asfloat(r2.xyzx).xyz, asfloat(r0.xyzx).xyz).xxxx)).x;
                    }
                }
            }
            else {
                if (fxo_selection1 == false) {
                    if (fxo_selection0 == true) {

                        v0.xyzw = input.sv_position0;
                        v1.xyzw = input.texcoord0;
                        v2.xyzw = input.texcoord1;
                        v3.xyzw = input.texcoord2;
                        v4.x = input.texcoord3;
                        v5.xyzw = input.texcoord4;

                        precise float4 fxo_shader_fxo_precise_0 = (-v1.zzzz) + (1.0f).xxxx;
                        r0.x = asuint((fxo_shader_fxo_precise_0)).x;
                        r0.yz = asuint((float4(asint(asuint(float4(g_heatIntensity, g_motionVectorScale, asfloat(g_framesU), asfloat(g_framesV)).zzwz))))).yz;
                        precise float4 fxo_shader_fxo_precise_239 = float4(1.0f, 1.0f, 1.0f, 1.0f) / asfloat(r0.yyzy);
                        r0.yz = asuint((fxo_shader_fxo_precise_239)).yz;
                        precise float4 fxo_shader_fxo_precise_367 = asfloat(r0.yzyz) * v5.xyzw;
                        r1.xyzw = asuint((fxo_shader_fxo_precise_367)).xyzw;
                        precise float4 fxo_shader_fxo_precise_480 = mad(v1.xyxy, asfloat(r0.yzyz), asfloat(r1.xyzw));
                        r1.xyzw = asuint((fxo_shader_fxo_precise_480)).xyzw;
                        r2.xyzw = asuint((tex2D(motionVectorSampler, asfloat(r1.zwzz).xy).xyzw)).xyzw;
                        precise float4 fxo_shader_fxo_precise_698 = mad(asfloat(r2.xyxx), float4(2.0f, 2.0f, 0.0f, 0.0f), float4(-1.0f, -1.0f, 0.0f, 0.0f));
                        r2.xy = asuint((fxo_shader_fxo_precise_698)).xy;
                        precise float4 fxo_shader_fxo_precise_861 = asfloat(r0.yzyy) * asfloat(r2.xyxx);
                        r2.xy = asuint((fxo_shader_fxo_precise_861)).xy;
                        precise float4 fxo_shader_fxo_precise_979 = asfloat(r0.xxxx) * asfloat(r2.xxxy);
                        r0.xw = asuint((fxo_shader_fxo_precise_979)).xw;
                        precise float4 fxo_shader_fxo_precise_1097 = mad((-asfloat(r0.xxxw)), float4(g_heatIntensity, g_motionVectorScale, asfloat(g_framesU), asfloat(g_framesV)).yyyy, asfloat(r1.zzzw));
                        r0.xw = asuint((fxo_shader_fxo_precise_1097)).xw;
                        r2.xyzw = asuint((tex2D(positiveSampler, asfloat(r0.xwxx).xy).xyzw)).xyzw;
                        r3.xyzw = asuint((tex2D(negativeSampler, asfloat(r0.xwxx).xy).xyzw)).xyzw;
                        r4.xyzw = asuint((tex2D(motionVectorSampler, asfloat(r1.xyxx).xy).xyzw)).xyzw;
                        precise float4 fxo_shader_fxo_precise_1556 = mad(asfloat(r4.xxxy), float4(2.0f, 0.0f, 0.0f, 2.0f), float4(-1.0f, 0.0f, 0.0f, -1.0f));
                        r0.xw = asuint((fxo_shader_fxo_precise_1556)).xw;
                        precise float4 fxo_shader_fxo_precise_1726 = asfloat(r0.yzyy) * asfloat(r0.xwxx);
                        r0.xy = asuint((fxo_shader_fxo_precise_1726)).xy;
                        precise float4 fxo_shader_fxo_precise_1846 = asfloat(r0.xyxx) * v1.zzzz;
                        r0.xy = asuint((fxo_shader_fxo_precise_1846)).xy;
                        precise float4 fxo_shader_fxo_precise_1957 = mad(asfloat(r0.xyxx), float4(g_heatIntensity, g_motionVectorScale, asfloat(g_framesU), asfloat(g_framesV)).yyyy, asfloat(r1.xyxx));
                        r0.xy = asuint((fxo_shader_fxo_precise_1957)).xy;
                        r1.xyzw = asuint((tex2D(positiveSampler, asfloat(r0.xyxx).xy).xyzw)).xyzw;
                        r0.xyzw = asuint((tex2D(negativeSampler, asfloat(r0.xyxx).xy).xyzw)).xyzw;
                        precise float4 fxo_shader_fxo_precise_2330 = (-asfloat(r1.xyzw)) + asfloat(r2.xyzw);
                        r2.xyzw = asuint((fxo_shader_fxo_precise_2330)).xyzw;
                        precise float4 fxo_shader_fxo_precise_2457 = mad(v1.zzzz, asfloat(r2.xyzw), asfloat(r1.xyzw));
                        r1.xyzw = asuint((fxo_shader_fxo_precise_2457)).xyzw;
                        precise float4 fxo_shader_fxo_precise_2594 = (-asfloat(r0.xyzw)) + asfloat(r3.xyzw);
                        r2.xyzw = asuint((fxo_shader_fxo_precise_2594)).xyzw;
                        precise float4 fxo_shader_fxo_precise_2721 = mad(v1.zzzz, asfloat(r2.xyzw), asfloat(r0.xyzw));
                        r0.xyzw = asuint((fxo_shader_fxo_precise_2721)).xyzw;
                        r2.x = asuint((dot(float4(g_worldMatrix[0][0], g_worldMatrix[0][1], g_worldMatrix[0][2], g_worldMatrix[0][3]).xyzx.xyz, (-float4(g_sunLight.m_dir.x, g_sunLight.m_dir.y, g_sunLight.m_dir.z, 0.0f).xyzx).xyz).xxxx)).x;
                        r2.y = asuint((dot(float4(g_worldMatrix[1][0], g_worldMatrix[1][1], g_worldMatrix[1][2], g_worldMatrix[1][3]).xyzx.xyz, (-float4(g_sunLight.m_dir.x, g_sunLight.m_dir.y, g_sunLight.m_dir.z, 0.0f).xyzx).xyz).xxxx)).y;
                        r2.z = asuint((dot(float4(g_worldMatrix[2][0], g_worldMatrix[2][1], g_worldMatrix[2][2], g_worldMatrix[2][3]).xyzx.xyz, (-float4(g_sunLight.m_dir.x, g_sunLight.m_dir.y, g_sunLight.m_dir.z, 0.0f).xyzx).xyz).xxxx)).z;
                        r2.w = asuint((dot(asfloat(r2.xyzx).xyz, asfloat(r2.xyzx).xyz).xxxx)).w;
                        r2.w = asuint((rsqrt(asfloat(r2.wwww)))).w;
                        precise float4 fxo_shader_fxo_precise_3643 = asfloat(r2.wwww) * asfloat(r2.xyzx);
                        r2.xyz = asuint((fxo_shader_fxo_precise_3643)).xyz;
                        r3.xyz = asuint((asfloat((float4(0.0f, 0.0f, 0.0f, 0.0f) < asfloat(r2.xyzx)) ? 0xffffffffu : 0u))).xyz;
                        precise float4 fxo_shader_fxo_precise_3873 = asfloat(r2.xyzx) * asfloat(r2.xyzx);
                        r2.xyz = asuint((fxo_shader_fxo_precise_3873)).xyz;
                        r0.xyz = asuint((asuint(asfloat(r3.xyzx)) != 0u ? asfloat(r1.xyzx) : asfloat(r0.xyzx))).xyz;
                        precise float4 fxo_shader_fxo_precise_4092 = asfloat(r0.xyzx) * float4(0.3183099f, 0.3183099f, 0.3183099f, 0.0f);
                        r0.xyz = asuint((fxo_shader_fxo_precise_4092)).xyz;
                        r0.x = asuint((dot(asfloat(r2.xyzx).xyz, asfloat(r0.xyzx).xyz).xxxx)).x;
                    }
                    else {

                        v0.xyzw = input.sv_position0;
                        v1.xyzw = input.texcoord0;
                        v2.xyzw = input.texcoord1;
                        v3.xyzw = input.texcoord2;
                        v4.x = input.texcoord3;
                        v5.xyzw = input.texcoord4;

                        precise float4 fxo_shader_fxo_precise_0 = (-v1.zzzz) + (1.0f).xxxx;
                        r0.x = asuint((fxo_shader_fxo_precise_0)).x;
                        r0.yz = asuint((float4(asint(asuint(float4(g_heatIntensity, g_motionVectorScale, asfloat(g_framesU), asfloat(g_framesV)).zzwz))))).yz;
                        precise float4 fxo_shader_fxo_precise_239 = float4(1.0f, 1.0f, 1.0f, 1.0f) / asfloat(r0.yyzy);
                        r0.yz = asuint((fxo_shader_fxo_precise_239)).yz;
                        precise float4 fxo_shader_fxo_precise_367 = asfloat(r0.yzyz) * v5.xyzw;
                        r1.xyzw = asuint((fxo_shader_fxo_precise_367)).xyzw;
                        precise float4 fxo_shader_fxo_precise_480 = mad(v1.xyxy, asfloat(r0.yzyz), asfloat(r1.xyzw));
                        r1.xyzw = asuint((fxo_shader_fxo_precise_480)).xyzw;
                        r2.xyzw = asuint((tex2D(motionVectorSampler, asfloat(r1.zwzz).xy).xyzw)).xyzw;
                        precise float4 fxo_shader_fxo_precise_698 = mad(asfloat(r2.xyxx), float4(2.0f, 2.0f, 0.0f, 0.0f), float4(-1.0f, -1.0f, 0.0f, 0.0f));
                        r2.xy = asuint((fxo_shader_fxo_precise_698)).xy;
                        precise float4 fxo_shader_fxo_precise_861 = asfloat(r0.yzyy) * asfloat(r2.xyxx);
                        r2.xy = asuint((fxo_shader_fxo_precise_861)).xy;
                        precise float4 fxo_shader_fxo_precise_979 = asfloat(r0.xxxx) * asfloat(r2.xxxy);
                        r0.xw = asuint((fxo_shader_fxo_precise_979)).xw;
                        precise float4 fxo_shader_fxo_precise_1097 = mad((-asfloat(r0.xxxw)), float4(g_heatIntensity, g_motionVectorScale, asfloat(g_framesU), asfloat(g_framesV)).yyyy, asfloat(r1.zzzw));
                        r0.xw = asuint((fxo_shader_fxo_precise_1097)).xw;
                        r2.xyzw = asuint((tex2D(negativeSampler, asfloat(r0.xwxx).xy).xyzw)).xyzw;
                        r3.xyzw = asuint((tex2D(positiveSampler, asfloat(r0.xwxx).xy).xyzw)).xyzw;
                        r4.xyzw = asuint((tex2D(motionVectorSampler, asfloat(r1.xyxx).xy).xyzw)).xyzw;
                        precise float4 fxo_shader_fxo_precise_1556 = mad(asfloat(r4.xxxy), float4(2.0f, 0.0f, 0.0f, 2.0f), float4(-1.0f, 0.0f, 0.0f, -1.0f));
                        r0.xw = asuint((fxo_shader_fxo_precise_1556)).xw;
                        precise float4 fxo_shader_fxo_precise_1726 = asfloat(r0.yzyy) * asfloat(r0.xwxx);
                        r0.xy = asuint((fxo_shader_fxo_precise_1726)).xy;
                        precise float4 fxo_shader_fxo_precise_1846 = asfloat(r0.xyxx) * v1.zzzz;
                        r0.xy = asuint((fxo_shader_fxo_precise_1846)).xy;
                        precise float4 fxo_shader_fxo_precise_1957 = mad(asfloat(r0.xyxx), float4(g_heatIntensity, g_motionVectorScale, asfloat(g_framesU), asfloat(g_framesV)).yyyy, asfloat(r1.xyxx));
                        r0.xy = asuint((fxo_shader_fxo_precise_1957)).xy;
                        r1.xyzw = asuint((tex2D(negativeSampler, asfloat(r0.xyxx).xy).xyzw)).xyzw;
                        r0.xyzw = asuint((tex2D(positiveSampler, asfloat(r0.xyxx).xy).xyzw)).xyzw;
                        precise float4 fxo_shader_fxo_precise_2330 = (-asfloat(r1.xyzw)) + asfloat(r2.xyzw);
                        r2.xyzw = asuint((fxo_shader_fxo_precise_2330)).xyzw;
                        precise float4 fxo_shader_fxo_precise_2457 = mad(v1.zzzz, asfloat(r2.xyzw), asfloat(r1.xyzw));
                        r1.xyzw = asuint((fxo_shader_fxo_precise_2457)).xyzw;
                        precise float4 fxo_shader_fxo_precise_2594 = (-asfloat(r0.xyzw)) + asfloat(r3.xyzw);
                        r2.xyzw = asuint((fxo_shader_fxo_precise_2594)).xyzw;
                        precise float4 fxo_shader_fxo_precise_2721 = mad(v1.zzzz, asfloat(r2.xyzw), asfloat(r0.xyzw));
                        r0.xyzw = asuint((fxo_shader_fxo_precise_2721)).xyzw;
                        r2.x = asuint((dot(float4(g_worldMatrix[0][0], g_worldMatrix[0][1], g_worldMatrix[0][2], g_worldMatrix[0][3]).xyzx.xyz, (-float4(g_sunLight.m_dir.x, g_sunLight.m_dir.y, g_sunLight.m_dir.z, 0.0f).xyzx).xyz).xxxx)).x;
                        r2.y = asuint((dot(float4(g_worldMatrix[1][0], g_worldMatrix[1][1], g_worldMatrix[1][2], g_worldMatrix[1][3]).xyzx.xyz, (-float4(g_sunLight.m_dir.x, g_sunLight.m_dir.y, g_sunLight.m_dir.z, 0.0f).xyzx).xyz).xxxx)).y;
                        r2.z = asuint((dot(float4(g_worldMatrix[2][0], g_worldMatrix[2][1], g_worldMatrix[2][2], g_worldMatrix[2][3]).xyzx.xyz, (-float4(g_sunLight.m_dir.x, g_sunLight.m_dir.y, g_sunLight.m_dir.z, 0.0f).xyzx).xyz).xxxx)).z;
                        r2.w = asuint((dot(asfloat(r2.xyzx).xyz, asfloat(r2.xyzx).xyz).xxxx)).w;
                        r2.w = asuint((rsqrt(asfloat(r2.wwww)))).w;
                        precise float4 fxo_shader_fxo_precise_3643 = asfloat(r2.wwww) * asfloat(r2.xyzx);
                        r2.xyz = asuint((fxo_shader_fxo_precise_3643)).xyz;
                        r3.xyz = asuint((asfloat((float4(0.0f, 0.0f, 0.0f, 0.0f) < asfloat(r2.xyzx)) ? 0xffffffffu : 0u))).xyz;
                        precise float4 fxo_shader_fxo_precise_3873 = asfloat(r2.xyzx) * asfloat(r2.xyzx);
                        r2.xyz = asuint((fxo_shader_fxo_precise_3873)).xyz;
                        r0.xyz = asuint((asuint(asfloat(r3.xyzx)) != 0u ? asfloat(r0.xyzx) : asfloat(r1.xyzx))).xyz;
                        precise float4 fxo_shader_fxo_precise_4092 = asfloat(r0.xyzx) * float4(0.3183099f, 0.3183099f, 0.3183099f, 0.0f);
                        r0.xyz = asuint((fxo_shader_fxo_precise_4092)).xyz;
                        r0.x = asuint((dot(asfloat(r2.xyzx).xyz, asfloat(r0.xyzx).xyz).xxxx)).x;
                    }
                }
            }
        }
        else {
            if (fxo_selection2 == true) {
                if (fxo_selection1 == true) {

                    v0.xyzw = input.sv_position0;
                    v1.xyzw = input.texcoord0;
                    v2.xyzw = input.texcoord1;
                    v3.xyzw = input.texcoord2;
                    v4.x = input.texcoord3;
                    v5.xyzw = input.texcoord4;

                    r0.xy = asuint((float4(asint(asuint(float4(g_heatIntensity, g_motionVectorScale, asfloat(g_framesU), asfloat(g_framesV)).zwzz))))).xy;
                    precise float4 fxo_shader_fxo_precise_139 = float4(1.0f, 1.0f, 1.0f, 1.0f) / asfloat(r0.xyxx);
                    r0.xy = asuint((fxo_shader_fxo_precise_139)).xy;
                    precise float4 fxo_shader_fxo_precise_267 = asfloat(r0.xyxy) * v5.xyzw;
                    r1.xyzw = asuint((fxo_shader_fxo_precise_267)).xyzw;
                    precise float4 fxo_shader_fxo_precise_380 = mad(v1.xyxy, asfloat(r0.xyxy), asfloat(r1.xyzw));
                    r1.xyzw = asuint((fxo_shader_fxo_precise_380)).xyzw;
                    r2.xyzw = asuint((tex2D(motionVectorSampler, asfloat(r1.zwzz).xy).xyzw)).xyzw;
                    r0.zw = asuint((log2(asfloat(r2.xxxy)))).zw;
                    precise float4 fxo_shader_fxo_precise_647 = asfloat(r0.zzzw) * float4(g_gammaCorrection.x, g_gammaCorrection.y, g_gammaCorrection.z, g_gammaCorrection.w).xxxx;
                    r0.zw = asuint((fxo_shader_fxo_precise_647)).zw;
                    r0.zw = asuint((exp2(asfloat(r0.zzzw)))).zw;
                    precise float4 fxo_shader_fxo_precise_893 = mad(asfloat(r0.zzzw), float4(0.0f, 0.0f, 2.0f, 2.0f), float4(0.0f, 0.0f, -1.0f, -1.0f));
                    r0.zw = asuint((fxo_shader_fxo_precise_893)).zw;
                    precise float4 fxo_shader_fxo_precise_1055 = asfloat(r0.xxxy) * asfloat(r0.zzzw);
                    r0.zw = asuint((fxo_shader_fxo_precise_1055)).zw;
                    precise float4 fxo_shader_fxo_precise_1175 = (-v1.zzzz) + (1.0f).xxxx;
                    r2.x = asuint((fxo_shader_fxo_precise_1175)).x;
                    precise float4 fxo_shader_fxo_precise_1282 = asfloat(r0.zzzw) * asfloat(r2.xxxx);
                    r0.zw = asuint((fxo_shader_fxo_precise_1282)).zw;
                    precise float4 fxo_shader_fxo_precise_1402 = mad((-asfloat(r0.zzzw)), float4(g_heatIntensity, g_motionVectorScale, asfloat(g_framesU), asfloat(g_framesV)).yyyy, asfloat(r1.zzzw));
                    r0.zw = asuint((fxo_shader_fxo_precise_1402)).zw;
                    r2.xyzw = asuint((tex2D(approxSampler, asfloat(r0.zwzz).xy).xyzw)).xyzw;
                    r3.xyzw = asuint((tex2D(motionVectorSampler, asfloat(r0.zwzz).xy).xyzw)).xyzw;
                    r4.xyzw = asuint((tex2D(motionVectorSampler, asfloat(r1.xyxx).xy).xyzw)).xyzw;
                    r0.zw = asuint((log2(asfloat(r4.xxxy)))).zw;
                    precise float4 fxo_shader_fxo_precise_1912 = asfloat(r0.zzzw) * float4(g_gammaCorrection.x, g_gammaCorrection.y, g_gammaCorrection.z, g_gammaCorrection.w).xxxx;
                    r0.zw = asuint((fxo_shader_fxo_precise_1912)).zw;
                    r0.zw = asuint((exp2(asfloat(r0.zzzw)))).zw;
                    precise float4 fxo_shader_fxo_precise_2160 = mad(asfloat(r0.zzzw), float4(0.0f, 0.0f, 2.0f, 2.0f), float4(0.0f, 0.0f, -1.0f, -1.0f));
                    r0.zw = asuint((fxo_shader_fxo_precise_2160)).zw;
                    precise float4 fxo_shader_fxo_precise_2330 = asfloat(r0.xyxx) * asfloat(r0.zwzz);
                    r0.xy = asuint((fxo_shader_fxo_precise_2330)).xy;
                    precise float4 fxo_shader_fxo_precise_2450 = asfloat(r0.xyxx) * v1.zzzz;
                    r0.xy = asuint((fxo_shader_fxo_precise_2450)).xy;
                    precise float4 fxo_shader_fxo_precise_2561 = mad(asfloat(r0.xyxx), float4(g_heatIntensity, g_motionVectorScale, asfloat(g_framesU), asfloat(g_framesV)).yyyy, asfloat(r1.xyxx));
                    r0.xy = asuint((fxo_shader_fxo_precise_2561)).xy;
                    r1.xyzw = asuint((tex2D(approxSampler, asfloat(r0.xyxx).xy).xyzw)).xyzw;
                    r0.xyzw = asuint((tex2D(motionVectorSampler, asfloat(r0.xyxx).xy).xyzw)).xyzw;
                    precise float4 fxo_shader_fxo_precise_2936 = (-asfloat(r1.xyzw)) + asfloat(r2.xyzw);
                    r2.xyzw = asuint((fxo_shader_fxo_precise_2936)).xyzw;
                    precise float4 fxo_shader_fxo_precise_3063 = mad(v1.zzzz, asfloat(r2.xyzw), asfloat(r1.xyzw));
                    r1.xyzw = asuint((fxo_shader_fxo_precise_3063)).xyzw;
                    precise float4 fxo_shader_fxo_precise_3200 = asfloat(r1.yyyy) + asfloat(r1.xxxx);
                    r0.x = asuint((fxo_shader_fxo_precise_3200)).x;
                    precise float4 fxo_shader_fxo_precise_3318 = asfloat(r1.zzzz) + asfloat(r0.xxxx);
                    r0.x = asuint((fxo_shader_fxo_precise_3318)).x;
                    precise float4 fxo_shader_fxo_precise_3436 = asfloat(r1.wwww) + asfloat(r0.xxxx);
                    r0.x = asuint((fxo_shader_fxo_precise_3436)).x;
                    precise float4 fxo_shader_fxo_precise_3554 = asfloat(r0.xxxx) * (0.25f).xxxx;
                    r0.x = asuint((fxo_shader_fxo_precise_3554)).x;
                    r0.y = asuint((log2(asfloat(r0.xxxx)))).y;
                    r0.x = asuint((rsqrt(asfloat(r0.xxxx)))).x;
                    precise float4 fxo_shader_fxo_precise_3762 = float4(1.0f, 1.0f, 1.0f, 1.0f) / asfloat(r0.xxxx);
                    r2.z = asuint((fxo_shader_fxo_precise_3762)).z;
                    precise float4 fxo_shader_fxo_precise_3894 = asfloat(r0.yyyy) * (1.325f).xxxx;
                    r0.x = asuint((fxo_shader_fxo_precise_3894)).x;
                    r0.z = asuint((exp2(asfloat(r0.xxxx)))).z;
                    r3.x = asuint((dot(float4(g_worldMatrix[0][0], g_worldMatrix[0][1], g_worldMatrix[0][2], g_worldMatrix[0][3]).xyzx.xyz, (-float4(g_sunLight.m_dir.x, g_sunLight.m_dir.y, g_sunLight.m_dir.z, 0.0f).xyzx).xyz).xxxx)).x;
                    r3.y = asuint((dot(float4(g_worldMatrix[1][0], g_worldMatrix[1][1], g_worldMatrix[1][2], g_worldMatrix[1][3]).xyzx.xyz, (-float4(g_sunLight.m_dir.x, g_sunLight.m_dir.y, g_sunLight.m_dir.z, 0.0f).xyzx).xyz).xxxx)).y;
                    r3.z = asuint((dot(float4(g_worldMatrix[2][0], g_worldMatrix[2][1], g_worldMatrix[2][2], g_worldMatrix[2][3]).xyzx.xyz, (-float4(g_sunLight.m_dir.x, g_sunLight.m_dir.y, g_sunLight.m_dir.z, 0.0f).xyzx).xyz).xxxx)).z;
                    r2.w = asuint((dot(asfloat(r3.xyzx).xyz, asfloat(r3.xyzx).xyz).xxxx)).w;
                    r2.w = asuint((rsqrt(asfloat(r2.wwww)))).w;
                    precise float4 fxo_shader_fxo_precise_4839 = asfloat(r2.wwww) * asfloat(r3.xyzx);
                    r3.xyz = asuint((fxo_shader_fxo_precise_4839)).xyz;
                    r4.xyz = asuint((asfloat((float4(0.0f, 0.0f, 0.0f, 0.0f) < asfloat(r3.xyzx)) ? 0xffffffffu : 0u))).xyz;
                    precise float4 fxo_shader_fxo_precise_5069 = asfloat(r3.xyzx) * asfloat(r3.xyzx);
                    r3.xyz = asuint((fxo_shader_fxo_precise_5069)).xyz;
                    r0.xy = asuint((asfloat(r1.xzxx))).xy;
                    r2.xy = asuint((asfloat(r1.ywyy))).xy;
                    r0.xyz = asuint((asuint(asfloat(r4.xyzx)) != 0u ? asfloat(r0.xyzx) : asfloat(r2.xyzx))).xyz;
                    precise float4 fxo_shader_fxo_precise_5374 = asfloat(r0.xyzx) * float4(0.3183099f, 0.3183099f, 0.3183099f, 0.0f);
                    r0.xyz = asuint((fxo_shader_fxo_precise_5374)).xyz;
                    r0.x = asuint((dot(asfloat(r3.xyzx).xyz, asfloat(r0.xyzx).xyz).xxxx)).x;
                }
                else {

                    v0.xyzw = input.sv_position0;
                    v1.xyzw = input.texcoord0;
                    v2.xyzw = input.texcoord1;
                    v3.xyzw = input.texcoord2;
                    v4.x = input.texcoord3;
                    v5.xyzw = input.texcoord4;

                    r0.xy = asuint((float4(asint(asuint(float4(g_heatIntensity, g_motionVectorScale, asfloat(g_framesU), asfloat(g_framesV)).zwzz))))).xy;
                    precise float4 fxo_shader_fxo_precise_139 = float4(1.0f, 1.0f, 1.0f, 1.0f) / asfloat(r0.xyxx);
                    r0.xy = asuint((fxo_shader_fxo_precise_139)).xy;
                    precise float4 fxo_shader_fxo_precise_267 = asfloat(r0.xyxy) * v5.xyzw;
                    r1.xyzw = asuint((fxo_shader_fxo_precise_267)).xyzw;
                    precise float4 fxo_shader_fxo_precise_380 = mad(v1.xyxy, asfloat(r0.xyxy), asfloat(r1.xyzw));
                    r1.xyzw = asuint((fxo_shader_fxo_precise_380)).xyzw;
                    r2.xyzw = asuint((tex2D(motionVectorSampler, asfloat(r1.zwzz).xy).xyzw)).xyzw;
                    r0.zw = asuint((log2(asfloat(r2.xxxy)))).zw;
                    precise float4 fxo_shader_fxo_precise_647 = asfloat(r0.zzzw) * float4(g_gammaCorrection.x, g_gammaCorrection.y, g_gammaCorrection.z, g_gammaCorrection.w).xxxx;
                    r0.zw = asuint((fxo_shader_fxo_precise_647)).zw;
                    r0.zw = asuint((exp2(asfloat(r0.zzzw)))).zw;
                    precise float4 fxo_shader_fxo_precise_893 = mad(asfloat(r0.zzzw), float4(0.0f, 0.0f, 2.0f, 2.0f), float4(0.0f, 0.0f, -1.0f, -1.0f));
                    r0.zw = asuint((fxo_shader_fxo_precise_893)).zw;
                    precise float4 fxo_shader_fxo_precise_1055 = asfloat(r0.xxxy) * asfloat(r0.zzzw);
                    r0.zw = asuint((fxo_shader_fxo_precise_1055)).zw;
                    precise float4 fxo_shader_fxo_precise_1175 = (-v1.zzzz) + (1.0f).xxxx;
                    r2.x = asuint((fxo_shader_fxo_precise_1175)).x;
                    precise float4 fxo_shader_fxo_precise_1282 = asfloat(r0.zzzw) * asfloat(r2.xxxx);
                    r0.zw = asuint((fxo_shader_fxo_precise_1282)).zw;
                    precise float4 fxo_shader_fxo_precise_1402 = mad((-asfloat(r0.zzzw)), float4(g_heatIntensity, g_motionVectorScale, asfloat(g_framesU), asfloat(g_framesV)).yyyy, asfloat(r1.zzzw));
                    r0.zw = asuint((fxo_shader_fxo_precise_1402)).zw;
                    r2.xyzw = asuint((tex2D(negativeSampler, asfloat(r0.zwzz).xy).xyzw)).xyzw;
                    r3.xyzw = asuint((tex2D(positiveSampler, asfloat(r0.zwzz).xy).xyzw)).xyzw;
                    r4.xyzw = asuint((tex2D(motionVectorSampler, asfloat(r1.xyxx).xy).xyzw)).xyzw;
                    r0.zw = asuint((log2(asfloat(r4.xxxy)))).zw;
                    precise float4 fxo_shader_fxo_precise_1910 = asfloat(r0.zzzw) * float4(g_gammaCorrection.x, g_gammaCorrection.y, g_gammaCorrection.z, g_gammaCorrection.w).xxxx;
                    r0.zw = asuint((fxo_shader_fxo_precise_1910)).zw;
                    r0.zw = asuint((exp2(asfloat(r0.zzzw)))).zw;
                    precise float4 fxo_shader_fxo_precise_2158 = mad(asfloat(r0.zzzw), float4(0.0f, 0.0f, 2.0f, 2.0f), float4(0.0f, 0.0f, -1.0f, -1.0f));
                    r0.zw = asuint((fxo_shader_fxo_precise_2158)).zw;
                    precise float4 fxo_shader_fxo_precise_2328 = asfloat(r0.xyxx) * asfloat(r0.zwzz);
                    r0.xy = asuint((fxo_shader_fxo_precise_2328)).xy;
                    precise float4 fxo_shader_fxo_precise_2448 = asfloat(r0.xyxx) * v1.zzzz;
                    r0.xy = asuint((fxo_shader_fxo_precise_2448)).xy;
                    precise float4 fxo_shader_fxo_precise_2559 = mad(asfloat(r0.xyxx), float4(g_heatIntensity, g_motionVectorScale, asfloat(g_framesU), asfloat(g_framesV)).yyyy, asfloat(r1.xyxx));
                    r0.xy = asuint((fxo_shader_fxo_precise_2559)).xy;
                    r1.xyzw = asuint((tex2D(negativeSampler, asfloat(r0.xyxx).xy).xyzw)).xyzw;
                    r0.xyzw = asuint((tex2D(positiveSampler, asfloat(r0.xyxx).xy).xyzw)).xyzw;
                    precise float4 fxo_shader_fxo_precise_2932 = (-asfloat(r1.xyzx)) + asfloat(r2.xyzx);
                    r2.xyz = asuint((fxo_shader_fxo_precise_2932)).xyz;
                    precise float4 fxo_shader_fxo_precise_3057 = mad(v1.zzzz, asfloat(r2.xyzx), asfloat(r1.xyzx));
                    r1.xyz = asuint((fxo_shader_fxo_precise_3057)).xyz;
                    precise float4 fxo_shader_fxo_precise_3192 = (-asfloat(r0.xyzw)) + asfloat(r3.xyzw);
                    r2.xyzw = asuint((fxo_shader_fxo_precise_3192)).xyzw;
                    precise float4 fxo_shader_fxo_precise_3319 = mad(v1.zzzz, asfloat(r2.xyzw), asfloat(r0.xyzw));
                    r0.xyzw = asuint((fxo_shader_fxo_precise_3319)).xyzw;
                    r2.x = asuint((dot(float4(g_worldMatrix[0][0], g_worldMatrix[0][1], g_worldMatrix[0][2], g_worldMatrix[0][3]).xyzx.xyz, (-float4(g_sunLight.m_dir.x, g_sunLight.m_dir.y, g_sunLight.m_dir.z, 0.0f).xyzx).xyz).xxxx)).x;
                    r2.y = asuint((dot(float4(g_worldMatrix[1][0], g_worldMatrix[1][1], g_worldMatrix[1][2], g_worldMatrix[1][3]).xyzx.xyz, (-float4(g_sunLight.m_dir.x, g_sunLight.m_dir.y, g_sunLight.m_dir.z, 0.0f).xyzx).xyz).xxxx)).y;
                    r2.z = asuint((dot(float4(g_worldMatrix[2][0], g_worldMatrix[2][1], g_worldMatrix[2][2], g_worldMatrix[2][3]).xyzx.xyz, (-float4(g_sunLight.m_dir.x, g_sunLight.m_dir.y, g_sunLight.m_dir.z, 0.0f).xyzx).xyz).xxxx)).z;
                    r1.w = asuint((dot(asfloat(r2.xyzx).xyz, asfloat(r2.xyzx).xyz).xxxx)).w;
                    r1.w = asuint((rsqrt(asfloat(r1.wwww)))).w;
                    precise float4 fxo_shader_fxo_precise_4241 = asfloat(r1.wwww) * asfloat(r2.xyzx);
                    r2.xyz = asuint((fxo_shader_fxo_precise_4241)).xyz;
                    r3.xyz = asuint((asfloat((float4(0.0f, 0.0f, 0.0f, 0.0f) < asfloat(r2.xyzx)) ? 0xffffffffu : 0u))).xyz;
                    precise float4 fxo_shader_fxo_precise_4471 = asfloat(r2.xyzx) * asfloat(r2.xyzx);
                    r2.xyz = asuint((fxo_shader_fxo_precise_4471)).xyz;
                    r0.xyz = asuint((asuint(asfloat(r3.xyzx)) != 0u ? asfloat(r0.xyzx) : asfloat(r1.xyzx))).xyz;
                    precise float4 fxo_shader_fxo_precise_4690 = asfloat(r0.xyzx) * float4(0.3183099f, 0.3183099f, 0.3183099f, 0.0f);
                    r0.xyz = asuint((fxo_shader_fxo_precise_4690)).xyz;
                    r0.x = asuint((dot(asfloat(r2.xyzx).xyz, asfloat(r0.xyzx).xyz).xxxx)).x;
                }
            }
            else {
                if (fxo_selection1 == true) {

                    v0.xyzw = input.sv_position0;
                    v1.xyzw = input.texcoord0;
                    v2.xyzw = input.texcoord1;
                    v3.xyzw = input.texcoord2;
                    v4.x = input.texcoord3;
                    v5.xyzw = input.texcoord4;

                    precise float4 fxo_shader_fxo_precise_0 = (-v1.zzzz) + (1.0f).xxxx;
                    r0.x = asuint((fxo_shader_fxo_precise_0)).x;
                    r0.yz = asuint((float4(asint(asuint(float4(g_heatIntensity, g_motionVectorScale, asfloat(g_framesU), asfloat(g_framesV)).zzwz))))).yz;
                    precise float4 fxo_shader_fxo_precise_239 = float4(1.0f, 1.0f, 1.0f, 1.0f) / asfloat(r0.yyzy);
                    r0.yz = asuint((fxo_shader_fxo_precise_239)).yz;
                    precise float4 fxo_shader_fxo_precise_367 = asfloat(r0.yzyz) * v5.xyzw;
                    r1.xyzw = asuint((fxo_shader_fxo_precise_367)).xyzw;
                    precise float4 fxo_shader_fxo_precise_480 = mad(v1.xyxy, asfloat(r0.yzyz), asfloat(r1.xyzw));
                    r1.xyzw = asuint((fxo_shader_fxo_precise_480)).xyzw;
                    r2.xyzw = asuint((tex2D(motionVectorSampler, asfloat(r1.zwzz).xy).xyzw)).xyzw;
                    precise float4 fxo_shader_fxo_precise_698 = mad(asfloat(r2.xyxx), float4(2.0f, 2.0f, 0.0f, 0.0f), float4(-1.0f, -1.0f, 0.0f, 0.0f));
                    r2.xy = asuint((fxo_shader_fxo_precise_698)).xy;
                    precise float4 fxo_shader_fxo_precise_861 = asfloat(r0.yzyy) * asfloat(r2.xyxx);
                    r2.xy = asuint((fxo_shader_fxo_precise_861)).xy;
                    precise float4 fxo_shader_fxo_precise_979 = asfloat(r0.xxxx) * asfloat(r2.xxxy);
                    r0.xw = asuint((fxo_shader_fxo_precise_979)).xw;
                    precise float4 fxo_shader_fxo_precise_1097 = mad((-asfloat(r0.xxxw)), float4(g_heatIntensity, g_motionVectorScale, asfloat(g_framesU), asfloat(g_framesV)).yyyy, asfloat(r1.zzzw));
                    r0.xw = asuint((fxo_shader_fxo_precise_1097)).xw;
                    r2.xyzw = asuint((tex2D(approxSampler, asfloat(r0.xwxx).xy).xyzw)).xyzw;
                    r3.xyzw = asuint((tex2D(motionVectorSampler, asfloat(r0.xwxx).xy).xyzw)).xyzw;
                    r4.xyzw = asuint((tex2D(motionVectorSampler, asfloat(r1.xyxx).xy).xyzw)).xyzw;
                    precise float4 fxo_shader_fxo_precise_1558 = mad(asfloat(r4.xxxy), float4(2.0f, 0.0f, 0.0f, 2.0f), float4(-1.0f, 0.0f, 0.0f, -1.0f));
                    r0.xw = asuint((fxo_shader_fxo_precise_1558)).xw;
                    precise float4 fxo_shader_fxo_precise_1728 = asfloat(r0.yzyy) * asfloat(r0.xwxx);
                    r0.xy = asuint((fxo_shader_fxo_precise_1728)).xy;
                    precise float4 fxo_shader_fxo_precise_1848 = asfloat(r0.xyxx) * v1.zzzz;
                    r0.xy = asuint((fxo_shader_fxo_precise_1848)).xy;
                    precise float4 fxo_shader_fxo_precise_1959 = mad(asfloat(r0.xyxx), float4(g_heatIntensity, g_motionVectorScale, asfloat(g_framesU), asfloat(g_framesV)).yyyy, asfloat(r1.xyxx));
                    r0.xy = asuint((fxo_shader_fxo_precise_1959)).xy;
                    r1.xyzw = asuint((tex2D(approxSampler, asfloat(r0.xyxx).xy).xyzw)).xyzw;
                    r0.xyzw = asuint((tex2D(motionVectorSampler, asfloat(r0.xyxx).xy).xyzw)).xyzw;
                    precise float4 fxo_shader_fxo_precise_2334 = (-asfloat(r1.xyzw)) + asfloat(r2.xyzw);
                    r2.xyzw = asuint((fxo_shader_fxo_precise_2334)).xyzw;
                    precise float4 fxo_shader_fxo_precise_2461 = mad(v1.zzzz, asfloat(r2.xyzw), asfloat(r1.xyzw));
                    r1.xyzw = asuint((fxo_shader_fxo_precise_2461)).xyzw;
                    precise float4 fxo_shader_fxo_precise_2598 = asfloat(r1.yyyy) + asfloat(r1.xxxx);
                    r0.x = asuint((fxo_shader_fxo_precise_2598)).x;
                    precise float4 fxo_shader_fxo_precise_2716 = asfloat(r1.zzzz) + asfloat(r0.xxxx);
                    r0.x = asuint((fxo_shader_fxo_precise_2716)).x;
                    precise float4 fxo_shader_fxo_precise_2834 = asfloat(r1.wwww) + asfloat(r0.xxxx);
                    r0.x = asuint((fxo_shader_fxo_precise_2834)).x;
                    precise float4 fxo_shader_fxo_precise_2952 = asfloat(r0.xxxx) * (0.25f).xxxx;
                    r0.x = asuint((fxo_shader_fxo_precise_2952)).x;
                    r0.y = asuint((log2(asfloat(r0.xxxx)))).y;
                    r0.x = asuint((rsqrt(asfloat(r0.xxxx)))).x;
                    precise float4 fxo_shader_fxo_precise_3160 = float4(1.0f, 1.0f, 1.0f, 1.0f) / asfloat(r0.xxxx);
                    r2.z = asuint((fxo_shader_fxo_precise_3160)).z;
                    precise float4 fxo_shader_fxo_precise_3292 = asfloat(r0.yyyy) * (1.325f).xxxx;
                    r0.x = asuint((fxo_shader_fxo_precise_3292)).x;
                    r0.z = asuint((exp2(asfloat(r0.xxxx)))).z;
                    r3.x = asuint((dot(float4(g_worldMatrix[0][0], g_worldMatrix[0][1], g_worldMatrix[0][2], g_worldMatrix[0][3]).xyzx.xyz, (-float4(g_sunLight.m_dir.x, g_sunLight.m_dir.y, g_sunLight.m_dir.z, 0.0f).xyzx).xyz).xxxx)).x;
                    r3.y = asuint((dot(float4(g_worldMatrix[1][0], g_worldMatrix[1][1], g_worldMatrix[1][2], g_worldMatrix[1][3]).xyzx.xyz, (-float4(g_sunLight.m_dir.x, g_sunLight.m_dir.y, g_sunLight.m_dir.z, 0.0f).xyzx).xyz).xxxx)).y;
                    r3.z = asuint((dot(float4(g_worldMatrix[2][0], g_worldMatrix[2][1], g_worldMatrix[2][2], g_worldMatrix[2][3]).xyzx.xyz, (-float4(g_sunLight.m_dir.x, g_sunLight.m_dir.y, g_sunLight.m_dir.z, 0.0f).xyzx).xyz).xxxx)).z;
                    r2.w = asuint((dot(asfloat(r3.xyzx).xyz, asfloat(r3.xyzx).xyz).xxxx)).w;
                    r2.w = asuint((rsqrt(asfloat(r2.wwww)))).w;
                    precise float4 fxo_shader_fxo_precise_4237 = asfloat(r2.wwww) * asfloat(r3.xyzx);
                    r3.xyz = asuint((fxo_shader_fxo_precise_4237)).xyz;
                    r4.xyz = asuint((asfloat((float4(0.0f, 0.0f, 0.0f, 0.0f) < asfloat(r3.xyzx)) ? 0xffffffffu : 0u))).xyz;
                    precise float4 fxo_shader_fxo_precise_4467 = asfloat(r3.xyzx) * asfloat(r3.xyzx);
                    r3.xyz = asuint((fxo_shader_fxo_precise_4467)).xyz;
                    r0.xy = asuint((asfloat(r1.xzxx))).xy;
                    r2.xy = asuint((asfloat(r1.ywyy))).xy;
                    r0.xyz = asuint((asuint(asfloat(r4.xyzx)) != 0u ? asfloat(r0.xyzx) : asfloat(r2.xyzx))).xyz;
                    precise float4 fxo_shader_fxo_precise_4772 = asfloat(r0.xyzx) * float4(0.3183099f, 0.3183099f, 0.3183099f, 0.0f);
                    r0.xyz = asuint((fxo_shader_fxo_precise_4772)).xyz;
                    r0.x = asuint((dot(asfloat(r3.xyzx).xyz, asfloat(r0.xyzx).xyz).xxxx)).x;
                    r0.y = asuint((saturate(float4(g_absorption.x, g_absorption.y, g_absorption.z, g_absorption.w).xxxx))).y;
                    precise float4 fxo_shader_fxo_precise_5095 = mad(asfloat(r0.yyyy), (0.6816901f).xxxx, (0.3183099f).xxxx);
                    r0.y = asuint((fxo_shader_fxo_precise_5095)).y;
                    precise float4 fxo_shader_fxo_precise_5225 = saturate(asfloat(r0.xxxx) / asfloat(r0.yyyy));
                    r0.x = asuint((fxo_shader_fxo_precise_5225)).x;
                    r0.x = asuint((log2(asfloat(r0.xxxx)))).x;
                    r1.xyz = asuint((log2(float4(g_tintColor.x, g_tintColor.y, g_tintColor.z, g_tintColor.w).xyzx))).xyz;
                    r0.z = asuint((log2(float4(g_absorption.x, g_absorption.y, g_absorption.z, g_absorption.w).yyyy))).z;
                    precise float4 fxo_shader_fxo_precise_5612 = asfloat(r1.xyzx) / asfloat(r0.zzzz);
                    r1.xyz = asuint((fxo_shader_fxo_precise_5612)).xyz;
                    precise float4 fxo_shader_fxo_precise_5734 = asfloat(r1.xyzx) + float4(1.0f, 1.0f, 1.0f, 0.0f);
                    r1.xyz = asuint((fxo_shader_fxo_precise_5734)).xyz;
                    precise float4 fxo_shader_fxo_precise_5870 = asfloat(r0.xxxx) * asfloat(r1.xyzx);
                    r1.xyz = asuint((fxo_shader_fxo_precise_5870)).xyz;
                    r1.xyz = asuint((exp2(asfloat(r1.xyzx)))).xyz;
                    precise float4 fxo_shader_fxo_precise_6043 = asfloat(r0.yyyy) * asfloat(r1.xyzx);
                    r0.xyz = asuint((fxo_shader_fxo_precise_6043)).xyz;
                    precise float4 fxo_shader_fxo_precise_6165 = asfloat(r0.xyzx) * v2.xyzx;
                    r0.xyz = asuint((fxo_shader_fxo_precise_6165)).xyz;
                    precise float4 fxo_shader_fxo_precise_6278 = asfloat(r0.xyzx) * float4(g_envLumMultipliers.x, g_envLumMultipliers.y, g_envLumMultipliers.z, g_envLumMultipliers.w).xxxx;
                    r1.xyz = asuint((fxo_shader_fxo_precise_6278)).xyz;
                    precise float4 fxo_shader_fxo_precise_6487 = mad(asfloat(r1.xyzx), v3.wwww, v3.xyzx);
                    r2.xyz = asuint((fxo_shader_fxo_precise_6487)).xyz;
                }
                else {

                    v0.xyzw = input.sv_position0;
                    v1.xyzw = input.texcoord0;
                    v2.xyzw = input.texcoord1;
                    v3.xyzw = input.texcoord2;
                    v4.x = input.texcoord3;
                    v5.xyzw = input.texcoord4;

                    precise float4 fxo_shader_fxo_precise_0 = (-v1.zzzz) + (1.0f).xxxx;
                    r0.x = asuint((fxo_shader_fxo_precise_0)).x;
                    r0.yz = asuint((float4(asint(asuint(float4(g_heatIntensity, g_motionVectorScale, asfloat(g_framesU), asfloat(g_framesV)).zzwz))))).yz;
                    precise float4 fxo_shader_fxo_precise_239 = float4(1.0f, 1.0f, 1.0f, 1.0f) / asfloat(r0.yyzy);
                    r0.yz = asuint((fxo_shader_fxo_precise_239)).yz;
                    precise float4 fxo_shader_fxo_precise_367 = asfloat(r0.yzyz) * v5.xyzw;
                    r1.xyzw = asuint((fxo_shader_fxo_precise_367)).xyzw;
                    precise float4 fxo_shader_fxo_precise_480 = mad(v1.xyxy, asfloat(r0.yzyz), asfloat(r1.xyzw));
                    r1.xyzw = asuint((fxo_shader_fxo_precise_480)).xyzw;
                    r2.xyzw = asuint((tex2D(motionVectorSampler, asfloat(r1.zwzz).xy).xyzw)).xyzw;
                    precise float4 fxo_shader_fxo_precise_698 = mad(asfloat(r2.xyxx), float4(2.0f, 2.0f, 0.0f, 0.0f), float4(-1.0f, -1.0f, 0.0f, 0.0f));
                    r2.xy = asuint((fxo_shader_fxo_precise_698)).xy;
                    precise float4 fxo_shader_fxo_precise_861 = asfloat(r0.yzyy) * asfloat(r2.xyxx);
                    r2.xy = asuint((fxo_shader_fxo_precise_861)).xy;
                    precise float4 fxo_shader_fxo_precise_979 = asfloat(r0.xxxx) * asfloat(r2.xxxy);
                    r0.xw = asuint((fxo_shader_fxo_precise_979)).xw;
                    precise float4 fxo_shader_fxo_precise_1097 = mad((-asfloat(r0.xxxw)), float4(g_heatIntensity, g_motionVectorScale, asfloat(g_framesU), asfloat(g_framesV)).yyyy, asfloat(r1.zzzw));
                    r0.xw = asuint((fxo_shader_fxo_precise_1097)).xw;
                    r2.xyzw = asuint((tex2D(negativeSampler, asfloat(r0.xwxx).xy).xyzw)).xyzw;
                    r3.xyzw = asuint((tex2D(positiveSampler, asfloat(r0.xwxx).xy).xyzw)).xyzw;
                    r4.xyzw = asuint((tex2D(motionVectorSampler, asfloat(r1.xyxx).xy).xyzw)).xyzw;
                    precise float4 fxo_shader_fxo_precise_1556 = mad(asfloat(r4.xxxy), float4(2.0f, 0.0f, 0.0f, 2.0f), float4(-1.0f, 0.0f, 0.0f, -1.0f));
                    r0.xw = asuint((fxo_shader_fxo_precise_1556)).xw;
                    precise float4 fxo_shader_fxo_precise_1726 = asfloat(r0.yzyy) * asfloat(r0.xwxx);
                    r0.xy = asuint((fxo_shader_fxo_precise_1726)).xy;
                    precise float4 fxo_shader_fxo_precise_1846 = asfloat(r0.xyxx) * v1.zzzz;
                    r0.xy = asuint((fxo_shader_fxo_precise_1846)).xy;
                    precise float4 fxo_shader_fxo_precise_1957 = mad(asfloat(r0.xyxx), float4(g_heatIntensity, g_motionVectorScale, asfloat(g_framesU), asfloat(g_framesV)).yyyy, asfloat(r1.xyxx));
                    r0.xy = asuint((fxo_shader_fxo_precise_1957)).xy;
                    r1.xyzw = asuint((tex2D(negativeSampler, asfloat(r0.xyxx).xy).xyzw)).xyzw;
                    r0.xyzw = asuint((tex2D(positiveSampler, asfloat(r0.xyxx).xy).xyzw)).xyzw;
                    precise float4 fxo_shader_fxo_precise_2330 = (-asfloat(r1.xyzx)) + asfloat(r2.xyzx);
                    r2.xyz = asuint((fxo_shader_fxo_precise_2330)).xyz;
                    precise float4 fxo_shader_fxo_precise_2455 = mad(v1.zzzz, asfloat(r2.xyzx), asfloat(r1.xyzx));
                    r1.xyz = asuint((fxo_shader_fxo_precise_2455)).xyz;
                    precise float4 fxo_shader_fxo_precise_2590 = (-asfloat(r0.xyzw)) + asfloat(r3.xyzw);
                    r2.xyzw = asuint((fxo_shader_fxo_precise_2590)).xyzw;
                    precise float4 fxo_shader_fxo_precise_2717 = mad(v1.zzzz, asfloat(r2.xyzw), asfloat(r0.xyzw));
                    r0.xyzw = asuint((fxo_shader_fxo_precise_2717)).xyzw;
                    r2.x = asuint((dot(float4(g_worldMatrix[0][0], g_worldMatrix[0][1], g_worldMatrix[0][2], g_worldMatrix[0][3]).xyzx.xyz, (-float4(g_sunLight.m_dir.x, g_sunLight.m_dir.y, g_sunLight.m_dir.z, 0.0f).xyzx).xyz).xxxx)).x;
                    r2.y = asuint((dot(float4(g_worldMatrix[1][0], g_worldMatrix[1][1], g_worldMatrix[1][2], g_worldMatrix[1][3]).xyzx.xyz, (-float4(g_sunLight.m_dir.x, g_sunLight.m_dir.y, g_sunLight.m_dir.z, 0.0f).xyzx).xyz).xxxx)).y;
                    r2.z = asuint((dot(float4(g_worldMatrix[2][0], g_worldMatrix[2][1], g_worldMatrix[2][2], g_worldMatrix[2][3]).xyzx.xyz, (-float4(g_sunLight.m_dir.x, g_sunLight.m_dir.y, g_sunLight.m_dir.z, 0.0f).xyzx).xyz).xxxx)).z;
                    r1.w = asuint((dot(asfloat(r2.xyzx).xyz, asfloat(r2.xyzx).xyz).xxxx)).w;
                    r1.w = asuint((rsqrt(asfloat(r1.wwww)))).w;
                    precise float4 fxo_shader_fxo_precise_3639 = asfloat(r1.wwww) * asfloat(r2.xyzx);
                    r2.xyz = asuint((fxo_shader_fxo_precise_3639)).xyz;
                    r3.xyz = asuint((asfloat((float4(0.0f, 0.0f, 0.0f, 0.0f) < asfloat(r2.xyzx)) ? 0xffffffffu : 0u))).xyz;
                    precise float4 fxo_shader_fxo_precise_3869 = asfloat(r2.xyzx) * asfloat(r2.xyzx);
                    r2.xyz = asuint((fxo_shader_fxo_precise_3869)).xyz;
                    r0.xyz = asuint((asuint(asfloat(r3.xyzx)) != 0u ? asfloat(r0.xyzx) : asfloat(r1.xyzx))).xyz;
                    precise float4 fxo_shader_fxo_precise_4088 = asfloat(r0.xyzx) * float4(0.3183099f, 0.3183099f, 0.3183099f, 0.0f);
                    r0.xyz = asuint((fxo_shader_fxo_precise_4088)).xyz;
                    r0.x = asuint((dot(asfloat(r2.xyzx).xyz, asfloat(r0.xyzx).xyz).xxxx)).x;
                    r0.y = asuint((saturate(float4(g_absorption.x, g_absorption.y, g_absorption.z, g_absorption.w).xxxx))).y;
                    precise float4 fxo_shader_fxo_precise_4411 = mad(asfloat(r0.yyyy), (0.6816901f).xxxx, (0.3183099f).xxxx);
                    r0.y = asuint((fxo_shader_fxo_precise_4411)).y;
                    precise float4 fxo_shader_fxo_precise_4541 = saturate(asfloat(r0.xxxx) / asfloat(r0.yyyy));
                    r0.x = asuint((fxo_shader_fxo_precise_4541)).x;
                    r0.x = asuint((log2(asfloat(r0.xxxx)))).x;
                    r1.xyz = asuint((log2(float4(g_tintColor.x, g_tintColor.y, g_tintColor.z, g_tintColor.w).xyzx))).xyz;
                    r0.z = asuint((log2(float4(g_absorption.x, g_absorption.y, g_absorption.z, g_absorption.w).yyyy))).z;
                    precise float4 fxo_shader_fxo_precise_4928 = asfloat(r1.xyzx) / asfloat(r0.zzzz);
                    r1.xyz = asuint((fxo_shader_fxo_precise_4928)).xyz;
                    precise float4 fxo_shader_fxo_precise_5050 = asfloat(r1.xyzx) + float4(1.0f, 1.0f, 1.0f, 0.0f);
                    r1.xyz = asuint((fxo_shader_fxo_precise_5050)).xyz;
                    precise float4 fxo_shader_fxo_precise_5186 = asfloat(r0.xxxx) * asfloat(r1.xyzx);
                    r1.xyz = asuint((fxo_shader_fxo_precise_5186)).xyz;
                    r1.xyz = asuint((exp2(asfloat(r1.xyzx)))).xyz;
                    precise float4 fxo_shader_fxo_precise_5359 = asfloat(r0.yyyy) * asfloat(r1.xyzx);
                    r0.xyz = asuint((fxo_shader_fxo_precise_5359)).xyz;
                    precise float4 fxo_shader_fxo_precise_5481 = asfloat(r0.xyzx) * v2.xyzx;
                    r0.xyz = asuint((fxo_shader_fxo_precise_5481)).xyz;
                    precise float4 fxo_shader_fxo_precise_5594 = asfloat(r0.xyzx) * float4(g_envLumMultipliers.x, g_envLumMultipliers.y, g_envLumMultipliers.z, g_envLumMultipliers.w).xxxx;
                    r1.xyz = asuint((fxo_shader_fxo_precise_5594)).xyz;
                    precise float4 fxo_shader_fxo_precise_5803 = mad(asfloat(r1.xyzx), v3.wwww, v3.xyzx);
                    r2.xyz = asuint((fxo_shader_fxo_precise_5803)).xyz;
                }
            }
        }
    }
    if (fxo_selection4 == true) {
        if (fxo_selection3 == true) {
            if (fxo_selection2 == true) {
                if (fxo_selection1 == true) {
                    if (fxo_selection0 == true) {
                        r0.y = asuint((saturate(float4(g_absorption.x, g_absorption.y, g_absorption.z, g_absorption.w).xxxx))).y;
                        precise float4 fxo_shader_fxo_precise_6733 = mad(asfloat(r0.yyyy), (0.6816901f).xxxx, (0.3183099f).xxxx);
                        r0.y = asuint((fxo_shader_fxo_precise_6733)).y;
                        precise float4 fxo_shader_fxo_precise_6863 = saturate(asfloat(r0.xxxx) / asfloat(r0.yyyy));
                        r0.x = asuint((fxo_shader_fxo_precise_6863)).x;
                        r0.x = asuint((log2(asfloat(r0.xxxx)))).x;
                        precise float4 fxo_shader_fxo_precise_7038 = asfloat(r0.xxxx) * asfloat(r1.xyzx);
                        r1.xyz = asuint((fxo_shader_fxo_precise_7038)).xyz;
                        r1.xyz = asuint((exp2(asfloat(r1.xyzx)))).xyz;
                        precise float4 fxo_shader_fxo_precise_7211 = asfloat(r0.yyyy) * asfloat(r1.xyzx);
                        r1.xyz = asuint((fxo_shader_fxo_precise_7211)).xyz;
                        precise float4 fxo_shader_fxo_precise_7333 = asfloat(r1.xyzx) * v2.xyzx;
                        r1.xyz = asuint((fxo_shader_fxo_precise_7333)).xyz;
                        precise float4 fxo_shader_fxo_precise_7446 = mad(float4(g_heatColor.x, g_heatColor.y, g_heatColor.z, g_heatColor.w).xyzx, float4(g_heatIntensity, g_motionVectorScale, asfloat(g_framesU), asfloat(g_framesV)).xxxx, (-asfloat(r1.xyzx)));
                        r2.xyz = asuint((fxo_shader_fxo_precise_7446)).xyz;
                        precise float4 fxo_shader_fxo_precise_7721 = (-asfloat(r0.zwzz)) + asfloat(r3.zwzz);
                        r0.xy = asuint((fxo_shader_fxo_precise_7721)).xy;
                        precise float4 fxo_shader_fxo_precise_7844 = mad(v1.zzzz, asfloat(r0.xyxx), asfloat(r0.zwzz));
                        r0.xy = asuint((fxo_shader_fxo_precise_7844)).xy;
                        precise float4 fxo_shader_fxo_precise_7977 = mad(abs(asfloat(r0.xxxx)), asfloat(r2.xxyz), asfloat(r1.xxyz));
                        r0.xzw = asuint((fxo_shader_fxo_precise_7977)).xzw;
                        precise float4 fxo_shader_fxo_precise_8126 = asfloat(r0.xzwx) * float4(g_envLumMultipliers.x, g_envLumMultipliers.y, g_envLumMultipliers.z, g_envLumMultipliers.w).xxxx;
                        r1.xyz = asuint((fxo_shader_fxo_precise_8126)).xyz;
                        precise float4 fxo_shader_fxo_precise_8335 = mad(asfloat(r1.xyzx), v3.wwww, v3.xyzx);
                        r2.xyz = asuint((fxo_shader_fxo_precise_8335)).xyz;
                        precise float4 fxo_shader_fxo_precise_8461 = mad((-asfloat(r0.xxzw)), float4(g_envLumMultipliers.x, g_envLumMultipliers.y, g_envLumMultipliers.z, g_envLumMultipliers.w).xxxx, asfloat(r2.xxyz));
                        r0.xzw = asuint((fxo_shader_fxo_precise_8461)).xzw;
                        r1.w = asuint((saturate(float4(g_softFactor, g_fadeMinDistance, g_fadeMaxDistance, g_fogAdjustBlend).wwww))).w;
                        precise float4 fxo_shader_fxo_precise_8811 = (-asfloat(r1.wwww)) + (1.0f).xxxx;
                        r1.w = asuint((fxo_shader_fxo_precise_8811)).w;
                        precise float4 fxo_shader_fxo_precise_8927 = mad(asfloat(r1.wwww), asfloat(r0.xxzw), asfloat(r1.xxyz));
                        r0.xzw = asuint((fxo_shader_fxo_precise_8927)).xzw;
                        precise float4 fxo_shader_fxo_precise_9071 = asfloat(r0.xzwx) * float4(0.47746485f, 0.47746485f, 0.47746485f, 0.0f);
                        o0.xyz = (fxo_shader_fxo_precise_9071).xyz;
                        precise float4 fxo_shader_fxo_precise_9199 = v0.xxyx * float4(g_screen.x, g_screen.y, g_screen.z, g_screen.w).zzwz;
                        r0.xz = asuint((fxo_shader_fxo_precise_9199)).xz;
                        r1.xyzw = asuint((tex2Dlod(g_hierarchicalZMapSampler, float4(asfloat(r0.xzxx).xy, 0.0f, (0.0f).xxxx.x)).xyzw)).xyzw;
                        precise float4 fxo_shader_fxo_precise_9474 = mad(abs(asfloat(r1.xxxx)), float4(g_farNearPlane.x, g_farNearPlane.y, g_farNearPlane.z, g_farNearPlane.w).xxxx, (-v4.xxxx));
                        r0.x = asuint((fxo_shader_fxo_precise_9474)).x;
                        r0.z = asuint((max(float4(g_softFactor, g_fadeMinDistance, g_fadeMaxDistance, g_fogAdjustBlend).xxxx, (1e-04f).xxxx))).z;
                        precise float4 fxo_shader_fxo_precise_9804 = float4(1.0f, 1.0f, 1.0f, 1.0f) / asfloat(r0.zzzz);
                        r0.z = asuint((fxo_shader_fxo_precise_9804)).z;
                        precise float4 fxo_shader_fxo_precise_9936 = saturate(asfloat(r0.zzzz) * asfloat(r0.xxxx));
                        r0.x = asuint((fxo_shader_fxo_precise_9936)).x;
                        precise float4 fxo_shader_fxo_precise_10064 = v4.xxxx + (-float4(g_softFactor, g_fadeMinDistance, g_fadeMaxDistance, g_fogAdjustBlend).yyyy);
                        r0.z = asuint((fxo_shader_fxo_precise_10064)).z;
                        precise float4 fxo_shader_fxo_precise_10243 = (-float4(g_softFactor, g_fadeMinDistance, g_fadeMaxDistance, g_fogAdjustBlend).yyyy) + float4(g_softFactor, g_fadeMinDistance, g_fadeMaxDistance, g_fogAdjustBlend).zzzz;
                        r0.w = asuint((fxo_shader_fxo_precise_10243)).w;
                        precise float4 fxo_shader_fxo_precise_10496 = saturate(asfloat(r0.zzzz) / asfloat(r0.wwww));
                        r0.z = asuint((fxo_shader_fxo_precise_10496)).z;
                        precise float4 fxo_shader_fxo_precise_10626 = saturate(asfloat(r0.zzzz) + float4(g_alphaFadeAmountFresnel.x, g_alphaFadeAmountFresnel.y, g_alphaFadeAmountFresnel.z, g_alphaFadeAmountFresnel.w).xxxx);
                        r0.z = asuint((fxo_shader_fxo_precise_10626)).z;
                        precise float4 fxo_shader_fxo_precise_10863 = asfloat(r0.zzzz) * v2.wwww;
                        r0.z = asuint((fxo_shader_fxo_precise_10863)).z;
                        precise float4 fxo_shader_fxo_precise_10974 = asfloat(r0.xxxx) * asfloat(r0.zzzz);
                        r0.x = asuint((fxo_shader_fxo_precise_10974)).x;
                        precise float4 fxo_shader_fxo_precise_11094 = mad(asfloat(r0.xxxx), asfloat(r0.yyyy), asfloat(r0.yyyy));
                        r0.x = asuint((fxo_shader_fxo_precise_11094)).x;
                        precise float4 fxo_shader_fxo_precise_11236 = asfloat(r0.xxxx) + (-1.0f).xxxx;
                        r0.x = asuint((fxo_shader_fxo_precise_11236)).x;
                        precise float4 fxo_shader_fxo_precise_11351 = saturate(asfloat(r0.xxxx) * float4(g_alphaFadeAmountFresnel.x, g_alphaFadeAmountFresnel.y, g_alphaFadeAmountFresnel.z, g_alphaFadeAmountFresnel.w).yyyy);
                        o0.w = (fxo_shader_fxo_precise_11351).w;
                    }
                    else {
                        r0.y = asuint((saturate(float4(g_absorption.x, g_absorption.y, g_absorption.z, g_absorption.w).xxxx))).y;
                        precise float4 fxo_shader_fxo_precise_6733 = mad(asfloat(r0.yyyy), (0.6816901f).xxxx, (0.3183099f).xxxx);
                        r0.y = asuint((fxo_shader_fxo_precise_6733)).y;
                        precise float4 fxo_shader_fxo_precise_6863 = saturate(asfloat(r0.xxxx) / asfloat(r0.yyyy));
                        r0.x = asuint((fxo_shader_fxo_precise_6863)).x;
                        r0.x = asuint((log2(asfloat(r0.xxxx)))).x;
                        precise float4 fxo_shader_fxo_precise_7038 = asfloat(r0.xxxx) * asfloat(r1.xyzx);
                        r1.xyz = asuint((fxo_shader_fxo_precise_7038)).xyz;
                        r1.xyz = asuint((exp2(asfloat(r1.xyzx)))).xyz;
                        precise float4 fxo_shader_fxo_precise_7211 = asfloat(r0.yyyy) * asfloat(r1.xyzx);
                        r1.xyz = asuint((fxo_shader_fxo_precise_7211)).xyz;
                        precise float4 fxo_shader_fxo_precise_7333 = asfloat(r1.xyzx) * v2.xyzx;
                        r1.xyz = asuint((fxo_shader_fxo_precise_7333)).xyz;
                        precise float4 fxo_shader_fxo_precise_7446 = mad(float4(g_heatColor.x, g_heatColor.y, g_heatColor.z, g_heatColor.w).xyzx, float4(g_heatIntensity, g_motionVectorScale, asfloat(g_framesU), asfloat(g_framesV)).xxxx, (-asfloat(r1.xyzx)));
                        r2.xyz = asuint((fxo_shader_fxo_precise_7446)).xyz;
                        precise float4 fxo_shader_fxo_precise_7721 = (-asfloat(r0.zwzz)) + asfloat(r3.zwzz);
                        r0.xy = asuint((fxo_shader_fxo_precise_7721)).xy;
                        precise float4 fxo_shader_fxo_precise_7844 = mad(v1.zzzz, asfloat(r0.xyxx), asfloat(r0.zwzz));
                        r0.xy = asuint((fxo_shader_fxo_precise_7844)).xy;
                        precise float4 fxo_shader_fxo_precise_7977 = mad(abs(asfloat(r0.xxxx)), asfloat(r2.xxyz), asfloat(r1.xxyz));
                        r0.xzw = asuint((fxo_shader_fxo_precise_7977)).xzw;
                        precise float4 fxo_shader_fxo_precise_8126 = asfloat(r0.xzwx) * float4(g_envLumMultipliers.x, g_envLumMultipliers.y, g_envLumMultipliers.z, g_envLumMultipliers.w).xxxx;
                        r1.xyz = asuint((fxo_shader_fxo_precise_8126)).xyz;
                        precise float4 fxo_shader_fxo_precise_8335 = mad(asfloat(r1.xyzx), v3.wwww, v3.xyzx);
                        r2.xyz = asuint((fxo_shader_fxo_precise_8335)).xyz;
                        precise float4 fxo_shader_fxo_precise_8461 = mad((-asfloat(r0.xxzw)), float4(g_envLumMultipliers.x, g_envLumMultipliers.y, g_envLumMultipliers.z, g_envLumMultipliers.w).xxxx, asfloat(r2.xxyz));
                        r0.xzw = asuint((fxo_shader_fxo_precise_8461)).xzw;
                        r1.w = asuint((saturate(float4(g_softFactor, g_fadeMinDistance, g_fadeMaxDistance, g_fogAdjustBlend).wwww))).w;
                        precise float4 fxo_shader_fxo_precise_8811 = (-asfloat(r1.wwww)) + (1.0f).xxxx;
                        r1.w = asuint((fxo_shader_fxo_precise_8811)).w;
                        precise float4 fxo_shader_fxo_precise_8927 = mad(asfloat(r1.wwww), asfloat(r0.xxzw), asfloat(r1.xxyz));
                        r0.xzw = asuint((fxo_shader_fxo_precise_8927)).xzw;
                        precise float4 fxo_shader_fxo_precise_9071 = asfloat(r0.xzwx) * float4(0.47746485f, 0.47746485f, 0.47746485f, 0.0f);
                        o0.xyz = (fxo_shader_fxo_precise_9071).xyz;
                        precise float4 fxo_shader_fxo_precise_9199 = v0.xxyx * float4(g_screen.x, g_screen.y, g_screen.z, g_screen.w).zzwz;
                        r0.xz = asuint((fxo_shader_fxo_precise_9199)).xz;
                        r1.xyzw = asuint((tex2Dlod(g_hierarchicalZMapSampler, float4(asfloat(r0.xzxx).xy, 0.0f, (0.0f).xxxx.x)).xyzw)).xyzw;
                        precise float4 fxo_shader_fxo_precise_9474 = mad(abs(asfloat(r1.xxxx)), float4(g_farNearPlane.x, g_farNearPlane.y, g_farNearPlane.z, g_farNearPlane.w).xxxx, (-v4.xxxx));
                        r0.x = asuint((fxo_shader_fxo_precise_9474)).x;
                        r0.z = asuint((max(float4(g_softFactor, g_fadeMinDistance, g_fadeMaxDistance, g_fogAdjustBlend).xxxx, (1e-04f).xxxx))).z;
                        precise float4 fxo_shader_fxo_precise_9804 = float4(1.0f, 1.0f, 1.0f, 1.0f) / asfloat(r0.zzzz);
                        r0.z = asuint((fxo_shader_fxo_precise_9804)).z;
                        precise float4 fxo_shader_fxo_precise_9936 = saturate(asfloat(r0.zzzz) * asfloat(r0.xxxx));
                        r0.x = asuint((fxo_shader_fxo_precise_9936)).x;
                        precise float4 fxo_shader_fxo_precise_10064 = v4.xxxx + (-float4(g_softFactor, g_fadeMinDistance, g_fadeMaxDistance, g_fogAdjustBlend).yyyy);
                        r0.z = asuint((fxo_shader_fxo_precise_10064)).z;
                        precise float4 fxo_shader_fxo_precise_10243 = (-float4(g_softFactor, g_fadeMinDistance, g_fadeMaxDistance, g_fogAdjustBlend).yyyy) + float4(g_softFactor, g_fadeMinDistance, g_fadeMaxDistance, g_fogAdjustBlend).zzzz;
                        r0.w = asuint((fxo_shader_fxo_precise_10243)).w;
                        precise float4 fxo_shader_fxo_precise_10496 = saturate(asfloat(r0.zzzz) / asfloat(r0.wwww));
                        r0.z = asuint((fxo_shader_fxo_precise_10496)).z;
                        precise float4 fxo_shader_fxo_precise_10626 = saturate(asfloat(r0.zzzz) + float4(g_alphaFadeAmountFresnel.x, g_alphaFadeAmountFresnel.y, g_alphaFadeAmountFresnel.z, g_alphaFadeAmountFresnel.w).xxxx);
                        r0.z = asuint((fxo_shader_fxo_precise_10626)).z;
                        precise float4 fxo_shader_fxo_precise_10863 = asfloat(r0.zzzz) * v2.wwww;
                        r0.z = asuint((fxo_shader_fxo_precise_10863)).z;
                        precise float4 fxo_shader_fxo_precise_10974 = asfloat(r0.xxxx) * asfloat(r0.zzzz);
                        r0.x = asuint((fxo_shader_fxo_precise_10974)).x;
                        precise float4 fxo_shader_fxo_precise_11094 = asfloat(r0.yyyy) * asfloat(r0.xxxx);
                        r0.x = asuint((fxo_shader_fxo_precise_11094)).x;
                        precise float4 fxo_shader_fxo_precise_11214 = saturate(asfloat(r0.yyyy) * asfloat(r0.xxxx));
                        o0.w = (fxo_shader_fxo_precise_11214).w;
                    }
                }
                else {
                    if (fxo_selection0 == true) {
                        r0.y = asuint((saturate(float4(g_absorption.x, g_absorption.y, g_absorption.z, g_absorption.w).xxxx))).y;
                        precise float4 fxo_shader_fxo_precise_6053 = mad(asfloat(r0.yyyy), (0.6816901f).xxxx, (0.3183099f).xxxx);
                        r0.y = asuint((fxo_shader_fxo_precise_6053)).y;
                        precise float4 fxo_shader_fxo_precise_6183 = saturate(asfloat(r0.xxxx) / asfloat(r0.yyyy));
                        r0.x = asuint((fxo_shader_fxo_precise_6183)).x;
                        r0.x = asuint((log2(asfloat(r0.xxxx)))).x;
                        precise float4 fxo_shader_fxo_precise_6358 = asfloat(r0.xxxx) * asfloat(r1.xyzx);
                        r1.xyz = asuint((fxo_shader_fxo_precise_6358)).xyz;
                        r1.xyz = asuint((exp2(asfloat(r1.xyzx)))).xyz;
                        precise float4 fxo_shader_fxo_precise_6531 = asfloat(r0.yyyy) * asfloat(r1.xyzx);
                        r0.xyz = asuint((fxo_shader_fxo_precise_6531)).xyz;
                        precise float4 fxo_shader_fxo_precise_6653 = asfloat(r0.xyzx) * v2.xyzx;
                        r0.xyz = asuint((fxo_shader_fxo_precise_6653)).xyz;
                        precise float4 fxo_shader_fxo_precise_6766 = mad(float4(g_heatColor.x, g_heatColor.y, g_heatColor.z, g_heatColor.w).xyzx, float4(g_heatIntensity, g_motionVectorScale, asfloat(g_framesU), asfloat(g_framesV)).xxxx, (-asfloat(r0.xyzx)));
                        r1.xyz = asuint((fxo_shader_fxo_precise_6766)).xyz;
                        precise float4 fxo_shader_fxo_precise_7041 = mad(abs(asfloat(r0.wwww)), asfloat(r1.xyzx), asfloat(r0.xyzx));
                        r0.xyz = asuint((fxo_shader_fxo_precise_7041)).xyz;
                        precise float4 fxo_shader_fxo_precise_7190 = asfloat(r0.xyzx) * float4(g_envLumMultipliers.x, g_envLumMultipliers.y, g_envLumMultipliers.z, g_envLumMultipliers.w).xxxx;
                        r1.xyz = asuint((fxo_shader_fxo_precise_7190)).xyz;
                        precise float4 fxo_shader_fxo_precise_7399 = mad(asfloat(r1.xyzx), v3.wwww, v3.xyzx);
                        r2.xyz = asuint((fxo_shader_fxo_precise_7399)).xyz;
                        precise float4 fxo_shader_fxo_precise_7525 = mad((-asfloat(r0.xyzx)), float4(g_envLumMultipliers.x, g_envLumMultipliers.y, g_envLumMultipliers.z, g_envLumMultipliers.w).xxxx, asfloat(r2.xyzx));
                        r0.xyz = asuint((fxo_shader_fxo_precise_7525)).xyz;
                        r0.w = asuint((saturate(float4(g_softFactor, g_fadeMinDistance, g_fadeMaxDistance, g_fogAdjustBlend).wwww))).w;
                        precise float4 fxo_shader_fxo_precise_7875 = (-asfloat(r0.wwww)) + (1.0f).xxxx;
                        r0.w = asuint((fxo_shader_fxo_precise_7875)).w;
                        precise float4 fxo_shader_fxo_precise_7991 = mad(asfloat(r0.wwww), asfloat(r0.xyzx), asfloat(r1.xyzx));
                        r0.xyz = asuint((fxo_shader_fxo_precise_7991)).xyz;
                        precise float4 fxo_shader_fxo_precise_8135 = asfloat(r0.xyzx) * float4(0.47746485f, 0.47746485f, 0.47746485f, 0.0f);
                        o0.xyz = (fxo_shader_fxo_precise_8135).xyz;
                        precise float4 fxo_shader_fxo_precise_8263 = v0.xyxx * float4(g_screen.x, g_screen.y, g_screen.z, g_screen.w).zwzz;
                        r0.xy = asuint((fxo_shader_fxo_precise_8263)).xy;
                        r0.xyzw = asuint((tex2Dlod(g_hierarchicalZMapSampler, float4(asfloat(r0.xyxx).xy, 0.0f, (0.0f).xxxx.x)).xyzw)).xyzw;
                        precise float4 fxo_shader_fxo_precise_8538 = mad(abs(asfloat(r0.xxxx)), float4(g_farNearPlane.x, g_farNearPlane.y, g_farNearPlane.z, g_farNearPlane.w).xxxx, (-v4.xxxx));
                        r0.x = asuint((fxo_shader_fxo_precise_8538)).x;
                        r0.y = asuint((max(float4(g_softFactor, g_fadeMinDistance, g_fadeMaxDistance, g_fogAdjustBlend).xxxx, (1e-04f).xxxx))).y;
                        precise float4 fxo_shader_fxo_precise_8868 = float4(1.0f, 1.0f, 1.0f, 1.0f) / asfloat(r0.yyyy);
                        r0.y = asuint((fxo_shader_fxo_precise_8868)).y;
                        precise float4 fxo_shader_fxo_precise_9000 = saturate(asfloat(r0.yyyy) * asfloat(r0.xxxx));
                        r0.x = asuint((fxo_shader_fxo_precise_9000)).x;
                        precise float4 fxo_shader_fxo_precise_9128 = v4.xxxx + (-float4(g_softFactor, g_fadeMinDistance, g_fadeMaxDistance, g_fogAdjustBlend).yyyy);
                        r0.y = asuint((fxo_shader_fxo_precise_9128)).y;
                        precise float4 fxo_shader_fxo_precise_9305 = (-float4(g_softFactor, g_fadeMinDistance, g_fadeMaxDistance, g_fogAdjustBlend).yyyy) + float4(g_softFactor, g_fadeMinDistance, g_fadeMaxDistance, g_fogAdjustBlend).zzzz;
                        r0.z = asuint((fxo_shader_fxo_precise_9305)).z;
                        precise float4 fxo_shader_fxo_precise_9556 = saturate(asfloat(r0.yyyy) / asfloat(r0.zzzz));
                        r0.y = asuint((fxo_shader_fxo_precise_9556)).y;
                        precise float4 fxo_shader_fxo_precise_9684 = saturate(asfloat(r0.yyyy) + float4(g_alphaFadeAmountFresnel.x, g_alphaFadeAmountFresnel.y, g_alphaFadeAmountFresnel.z, g_alphaFadeAmountFresnel.w).xxxx);
                        r0.y = asuint((fxo_shader_fxo_precise_9684)).y;
                        precise float4 fxo_shader_fxo_precise_9919 = asfloat(r0.yyyy) * v2.wwww;
                        r0.y = asuint((fxo_shader_fxo_precise_9919)).y;
                        precise float4 fxo_shader_fxo_precise_10028 = asfloat(r0.xxxx) * asfloat(r0.yyyy);
                        r0.x = asuint((fxo_shader_fxo_precise_10028)).x;
                        precise float4 fxo_shader_fxo_precise_10148 = mad(asfloat(r0.xxxx), asfloat(r1.wwww), asfloat(r1.wwww));
                        r0.x = asuint((fxo_shader_fxo_precise_10148)).x;
                        precise float4 fxo_shader_fxo_precise_10290 = asfloat(r0.xxxx) + (-1.0f).xxxx;
                        r0.x = asuint((fxo_shader_fxo_precise_10290)).x;
                        precise float4 fxo_shader_fxo_precise_10405 = saturate(asfloat(r0.xxxx) * float4(g_alphaFadeAmountFresnel.x, g_alphaFadeAmountFresnel.y, g_alphaFadeAmountFresnel.z, g_alphaFadeAmountFresnel.w).yyyy);
                        o0.w = (fxo_shader_fxo_precise_10405).w;
                    }
                    else {
                        r0.y = asuint((saturate(float4(g_absorption.x, g_absorption.y, g_absorption.z, g_absorption.w).xxxx))).y;
                        precise float4 fxo_shader_fxo_precise_6053 = mad(asfloat(r0.yyyy), (0.6816901f).xxxx, (0.3183099f).xxxx);
                        r0.y = asuint((fxo_shader_fxo_precise_6053)).y;
                        precise float4 fxo_shader_fxo_precise_6183 = saturate(asfloat(r0.xxxx) / asfloat(r0.yyyy));
                        r0.x = asuint((fxo_shader_fxo_precise_6183)).x;
                        r0.x = asuint((log2(asfloat(r0.xxxx)))).x;
                        precise float4 fxo_shader_fxo_precise_6358 = asfloat(r0.xxxx) * asfloat(r1.xyzx);
                        r1.xyz = asuint((fxo_shader_fxo_precise_6358)).xyz;
                        r1.xyz = asuint((exp2(asfloat(r1.xyzx)))).xyz;
                        precise float4 fxo_shader_fxo_precise_6531 = asfloat(r0.yyyy) * asfloat(r1.xyzx);
                        r0.xyz = asuint((fxo_shader_fxo_precise_6531)).xyz;
                        precise float4 fxo_shader_fxo_precise_6653 = asfloat(r0.xyzx) * v2.xyzx;
                        r0.xyz = asuint((fxo_shader_fxo_precise_6653)).xyz;
                        precise float4 fxo_shader_fxo_precise_6766 = mad(float4(g_heatColor.x, g_heatColor.y, g_heatColor.z, g_heatColor.w).xyzx, float4(g_heatIntensity, g_motionVectorScale, asfloat(g_framesU), asfloat(g_framesV)).xxxx, (-asfloat(r0.xyzx)));
                        r1.xyz = asuint((fxo_shader_fxo_precise_6766)).xyz;
                        precise float4 fxo_shader_fxo_precise_7041 = mad(abs(asfloat(r1.wwww)), asfloat(r1.xyzx), asfloat(r0.xyzx));
                        r0.xyz = asuint((fxo_shader_fxo_precise_7041)).xyz;
                        precise float4 fxo_shader_fxo_precise_7190 = asfloat(r0.xyzx) * float4(g_envLumMultipliers.x, g_envLumMultipliers.y, g_envLumMultipliers.z, g_envLumMultipliers.w).xxxx;
                        r1.xyz = asuint((fxo_shader_fxo_precise_7190)).xyz;
                        precise float4 fxo_shader_fxo_precise_7399 = mad(asfloat(r1.xyzx), v3.wwww, v3.xyzx);
                        r2.xyz = asuint((fxo_shader_fxo_precise_7399)).xyz;
                        precise float4 fxo_shader_fxo_precise_7525 = mad((-asfloat(r0.xyzx)), float4(g_envLumMultipliers.x, g_envLumMultipliers.y, g_envLumMultipliers.z, g_envLumMultipliers.w).xxxx, asfloat(r2.xyzx));
                        r0.xyz = asuint((fxo_shader_fxo_precise_7525)).xyz;
                        r1.w = asuint((saturate(float4(g_softFactor, g_fadeMinDistance, g_fadeMaxDistance, g_fogAdjustBlend).wwww))).w;
                        precise float4 fxo_shader_fxo_precise_7875 = (-asfloat(r1.wwww)) + (1.0f).xxxx;
                        r1.w = asuint((fxo_shader_fxo_precise_7875)).w;
                        precise float4 fxo_shader_fxo_precise_7991 = mad(asfloat(r1.wwww), asfloat(r0.xyzx), asfloat(r1.xyzx));
                        r0.xyz = asuint((fxo_shader_fxo_precise_7991)).xyz;
                        precise float4 fxo_shader_fxo_precise_8135 = asfloat(r0.xyzx) * float4(0.47746485f, 0.47746485f, 0.47746485f, 0.0f);
                        o0.xyz = (fxo_shader_fxo_precise_8135).xyz;
                        precise float4 fxo_shader_fxo_precise_8263 = v0.xyxx * float4(g_screen.x, g_screen.y, g_screen.z, g_screen.w).zwzz;
                        r0.xy = asuint((fxo_shader_fxo_precise_8263)).xy;
                        r1.xyzw = asuint((tex2Dlod(g_hierarchicalZMapSampler, float4(asfloat(r0.xyxx).xy, 0.0f, (0.0f).xxxx.x)).xyzw)).xyzw;
                        precise float4 fxo_shader_fxo_precise_8538 = mad(abs(asfloat(r1.xxxx)), float4(g_farNearPlane.x, g_farNearPlane.y, g_farNearPlane.z, g_farNearPlane.w).xxxx, (-v4.xxxx));
                        r0.x = asuint((fxo_shader_fxo_precise_8538)).x;
                        r0.y = asuint((max(float4(g_softFactor, g_fadeMinDistance, g_fadeMaxDistance, g_fogAdjustBlend).xxxx, (1e-04f).xxxx))).y;
                        precise float4 fxo_shader_fxo_precise_8868 = float4(1.0f, 1.0f, 1.0f, 1.0f) / asfloat(r0.yyyy);
                        r0.y = asuint((fxo_shader_fxo_precise_8868)).y;
                        precise float4 fxo_shader_fxo_precise_9000 = saturate(asfloat(r0.yyyy) * asfloat(r0.xxxx));
                        r0.x = asuint((fxo_shader_fxo_precise_9000)).x;
                        precise float4 fxo_shader_fxo_precise_9128 = v4.xxxx + (-float4(g_softFactor, g_fadeMinDistance, g_fadeMaxDistance, g_fogAdjustBlend).yyyy);
                        r0.y = asuint((fxo_shader_fxo_precise_9128)).y;
                        precise float4 fxo_shader_fxo_precise_9305 = (-float4(g_softFactor, g_fadeMinDistance, g_fadeMaxDistance, g_fogAdjustBlend).yyyy) + float4(g_softFactor, g_fadeMinDistance, g_fadeMaxDistance, g_fogAdjustBlend).zzzz;
                        r0.z = asuint((fxo_shader_fxo_precise_9305)).z;
                        precise float4 fxo_shader_fxo_precise_9556 = saturate(asfloat(r0.yyyy) / asfloat(r0.zzzz));
                        r0.y = asuint((fxo_shader_fxo_precise_9556)).y;
                        precise float4 fxo_shader_fxo_precise_9684 = saturate(asfloat(r0.yyyy) + float4(g_alphaFadeAmountFresnel.x, g_alphaFadeAmountFresnel.y, g_alphaFadeAmountFresnel.z, g_alphaFadeAmountFresnel.w).xxxx);
                        r0.y = asuint((fxo_shader_fxo_precise_9684)).y;
                        precise float4 fxo_shader_fxo_precise_9919 = asfloat(r0.yyyy) * v2.wwww;
                        r0.y = asuint((fxo_shader_fxo_precise_9919)).y;
                        precise float4 fxo_shader_fxo_precise_10028 = asfloat(r0.xxxx) * asfloat(r0.yyyy);
                        r0.x = asuint((fxo_shader_fxo_precise_10028)).x;
                        precise float4 fxo_shader_fxo_precise_10148 = asfloat(r0.wwww) * asfloat(r0.xxxx);
                        r0.x = asuint((fxo_shader_fxo_precise_10148)).x;
                        precise float4 fxo_shader_fxo_precise_10268 = saturate(asfloat(r0.wwww) * asfloat(r0.xxxx));
                        o0.w = (fxo_shader_fxo_precise_10268).w;
                    }
                }
            }
            else {
                if (fxo_selection1 == true) {
                    if (fxo_selection0 == true) {
                        r0.y = asuint((saturate(float4(g_absorption.x, g_absorption.y, g_absorption.z, g_absorption.w).xxxx))).y;
                        precise float4 fxo_shader_fxo_precise_6131 = mad(asfloat(r0.yyyy), (0.6816901f).xxxx, (0.3183099f).xxxx);
                        r0.y = asuint((fxo_shader_fxo_precise_6131)).y;
                        precise float4 fxo_shader_fxo_precise_6261 = saturate(asfloat(r0.xxxx) / asfloat(r0.yyyy));
                        r0.x = asuint((fxo_shader_fxo_precise_6261)).x;
                        r0.x = asuint((log2(asfloat(r0.xxxx)))).x;
                        precise float4 fxo_shader_fxo_precise_6436 = asfloat(r0.xxxx) * asfloat(r1.xyzx);
                        r1.xyz = asuint((fxo_shader_fxo_precise_6436)).xyz;
                        r1.xyz = asuint((exp2(asfloat(r1.xyzx)))).xyz;
                        precise float4 fxo_shader_fxo_precise_6609 = asfloat(r0.yyyy) * asfloat(r1.xyzx);
                        r1.xyz = asuint((fxo_shader_fxo_precise_6609)).xyz;
                        precise float4 fxo_shader_fxo_precise_6731 = asfloat(r1.xyzx) * v2.xyzx;
                        r1.xyz = asuint((fxo_shader_fxo_precise_6731)).xyz;
                        precise float4 fxo_shader_fxo_precise_6844 = mad(float4(g_heatColor.x, g_heatColor.y, g_heatColor.z, g_heatColor.w).xyzx, float4(g_heatIntensity, g_motionVectorScale, asfloat(g_framesU), asfloat(g_framesV)).xxxx, (-asfloat(r1.xyzx)));
                        r2.xyz = asuint((fxo_shader_fxo_precise_6844)).xyz;
                        precise float4 fxo_shader_fxo_precise_7119 = (-asfloat(r0.zwzz)) + asfloat(r3.zwzz);
                        r0.xy = asuint((fxo_shader_fxo_precise_7119)).xy;
                        precise float4 fxo_shader_fxo_precise_7242 = mad(v1.zzzz, asfloat(r0.xyxx), asfloat(r0.zwzz));
                        r0.xy = asuint((fxo_shader_fxo_precise_7242)).xy;
                        precise float4 fxo_shader_fxo_precise_7375 = mad(abs(asfloat(r0.xxxx)), asfloat(r2.xxyz), asfloat(r1.xxyz));
                        r0.xzw = asuint((fxo_shader_fxo_precise_7375)).xzw;
                        precise float4 fxo_shader_fxo_precise_7524 = asfloat(r0.xzwx) * float4(g_envLumMultipliers.x, g_envLumMultipliers.y, g_envLumMultipliers.z, g_envLumMultipliers.w).xxxx;
                        r1.xyz = asuint((fxo_shader_fxo_precise_7524)).xyz;
                        precise float4 fxo_shader_fxo_precise_7733 = mad(asfloat(r1.xyzx), v3.wwww, v3.xyzx);
                        r2.xyz = asuint((fxo_shader_fxo_precise_7733)).xyz;
                        precise float4 fxo_shader_fxo_precise_7859 = mad((-asfloat(r0.xxzw)), float4(g_envLumMultipliers.x, g_envLumMultipliers.y, g_envLumMultipliers.z, g_envLumMultipliers.w).xxxx, asfloat(r2.xxyz));
                        r0.xzw = asuint((fxo_shader_fxo_precise_7859)).xzw;
                        r1.w = asuint((saturate(float4(g_softFactor, g_fadeMinDistance, g_fadeMaxDistance, g_fogAdjustBlend).wwww))).w;
                        precise float4 fxo_shader_fxo_precise_8209 = (-asfloat(r1.wwww)) + (1.0f).xxxx;
                        r1.w = asuint((fxo_shader_fxo_precise_8209)).w;
                        precise float4 fxo_shader_fxo_precise_8325 = mad(asfloat(r1.wwww), asfloat(r0.xxzw), asfloat(r1.xxyz));
                        r0.xzw = asuint((fxo_shader_fxo_precise_8325)).xzw;
                        precise float4 fxo_shader_fxo_precise_8469 = asfloat(r0.xzwx) * float4(0.47746485f, 0.47746485f, 0.47746485f, 0.0f);
                        o0.xyz = (fxo_shader_fxo_precise_8469).xyz;
                        precise float4 fxo_shader_fxo_precise_8597 = v0.xxyx * float4(g_screen.x, g_screen.y, g_screen.z, g_screen.w).zzwz;
                        r0.xz = asuint((fxo_shader_fxo_precise_8597)).xz;
                        r1.xyzw = asuint((tex2Dlod(g_hierarchicalZMapSampler, float4(asfloat(r0.xzxx).xy, 0.0f, (0.0f).xxxx.x)).xyzw)).xyzw;
                        precise float4 fxo_shader_fxo_precise_8872 = mad(abs(asfloat(r1.xxxx)), float4(g_farNearPlane.x, g_farNearPlane.y, g_farNearPlane.z, g_farNearPlane.w).xxxx, (-v4.xxxx));
                        r0.x = asuint((fxo_shader_fxo_precise_8872)).x;
                        r0.z = asuint((max(float4(g_softFactor, g_fadeMinDistance, g_fadeMaxDistance, g_fogAdjustBlend).xxxx, (1e-04f).xxxx))).z;
                        precise float4 fxo_shader_fxo_precise_9202 = float4(1.0f, 1.0f, 1.0f, 1.0f) / asfloat(r0.zzzz);
                        r0.z = asuint((fxo_shader_fxo_precise_9202)).z;
                        precise float4 fxo_shader_fxo_precise_9334 = saturate(asfloat(r0.zzzz) * asfloat(r0.xxxx));
                        r0.x = asuint((fxo_shader_fxo_precise_9334)).x;
                        precise float4 fxo_shader_fxo_precise_9462 = v4.xxxx + (-float4(g_softFactor, g_fadeMinDistance, g_fadeMaxDistance, g_fogAdjustBlend).yyyy);
                        r0.z = asuint((fxo_shader_fxo_precise_9462)).z;
                        precise float4 fxo_shader_fxo_precise_9639 = (-float4(g_softFactor, g_fadeMinDistance, g_fadeMaxDistance, g_fogAdjustBlend).yyyy) + float4(g_softFactor, g_fadeMinDistance, g_fadeMaxDistance, g_fogAdjustBlend).zzzz;
                        r0.w = asuint((fxo_shader_fxo_precise_9639)).w;
                        precise float4 fxo_shader_fxo_precise_9890 = saturate(asfloat(r0.zzzz) / asfloat(r0.wwww));
                        r0.z = asuint((fxo_shader_fxo_precise_9890)).z;
                        precise float4 fxo_shader_fxo_precise_10018 = saturate(asfloat(r0.zzzz) + float4(g_alphaFadeAmountFresnel.x, g_alphaFadeAmountFresnel.y, g_alphaFadeAmountFresnel.z, g_alphaFadeAmountFresnel.w).xxxx);
                        r0.z = asuint((fxo_shader_fxo_precise_10018)).z;
                        precise float4 fxo_shader_fxo_precise_10255 = asfloat(r0.zzzz) * v2.wwww;
                        r0.z = asuint((fxo_shader_fxo_precise_10255)).z;
                        precise float4 fxo_shader_fxo_precise_10366 = asfloat(r0.xxxx) * asfloat(r0.zzzz);
                        r0.x = asuint((fxo_shader_fxo_precise_10366)).x;
                        precise float4 fxo_shader_fxo_precise_10486 = mad(asfloat(r0.xxxx), asfloat(r0.yyyy), asfloat(r0.yyyy));
                        r0.x = asuint((fxo_shader_fxo_precise_10486)).x;
                        precise float4 fxo_shader_fxo_precise_10628 = asfloat(r0.xxxx) + (-1.0f).xxxx;
                        r0.x = asuint((fxo_shader_fxo_precise_10628)).x;
                        precise float4 fxo_shader_fxo_precise_10743 = saturate(asfloat(r0.xxxx) * float4(g_alphaFadeAmountFresnel.x, g_alphaFadeAmountFresnel.y, g_alphaFadeAmountFresnel.z, g_alphaFadeAmountFresnel.w).yyyy);
                        o0.w = (fxo_shader_fxo_precise_10743).w;
                    }
                    else {
                        r0.y = asuint((saturate(float4(g_absorption.x, g_absorption.y, g_absorption.z, g_absorption.w).xxxx))).y;
                        precise float4 fxo_shader_fxo_precise_6131 = mad(asfloat(r0.yyyy), (0.6816901f).xxxx, (0.3183099f).xxxx);
                        r0.y = asuint((fxo_shader_fxo_precise_6131)).y;
                        precise float4 fxo_shader_fxo_precise_6261 = saturate(asfloat(r0.xxxx) / asfloat(r0.yyyy));
                        r0.x = asuint((fxo_shader_fxo_precise_6261)).x;
                        r0.x = asuint((log2(asfloat(r0.xxxx)))).x;
                        precise float4 fxo_shader_fxo_precise_6436 = asfloat(r0.xxxx) * asfloat(r1.xyzx);
                        r1.xyz = asuint((fxo_shader_fxo_precise_6436)).xyz;
                        r1.xyz = asuint((exp2(asfloat(r1.xyzx)))).xyz;
                        precise float4 fxo_shader_fxo_precise_6609 = asfloat(r0.yyyy) * asfloat(r1.xyzx);
                        r1.xyz = asuint((fxo_shader_fxo_precise_6609)).xyz;
                        precise float4 fxo_shader_fxo_precise_6731 = asfloat(r1.xyzx) * v2.xyzx;
                        r1.xyz = asuint((fxo_shader_fxo_precise_6731)).xyz;
                        precise float4 fxo_shader_fxo_precise_6844 = mad(float4(g_heatColor.x, g_heatColor.y, g_heatColor.z, g_heatColor.w).xyzx, float4(g_heatIntensity, g_motionVectorScale, asfloat(g_framesU), asfloat(g_framesV)).xxxx, (-asfloat(r1.xyzx)));
                        r2.xyz = asuint((fxo_shader_fxo_precise_6844)).xyz;
                        precise float4 fxo_shader_fxo_precise_7119 = (-asfloat(r0.zwzz)) + asfloat(r3.zwzz);
                        r0.xy = asuint((fxo_shader_fxo_precise_7119)).xy;
                        precise float4 fxo_shader_fxo_precise_7242 = mad(v1.zzzz, asfloat(r0.xyxx), asfloat(r0.zwzz));
                        r0.xy = asuint((fxo_shader_fxo_precise_7242)).xy;
                        precise float4 fxo_shader_fxo_precise_7375 = mad(abs(asfloat(r0.xxxx)), asfloat(r2.xxyz), asfloat(r1.xxyz));
                        r0.xzw = asuint((fxo_shader_fxo_precise_7375)).xzw;
                        precise float4 fxo_shader_fxo_precise_7524 = asfloat(r0.xzwx) * float4(g_envLumMultipliers.x, g_envLumMultipliers.y, g_envLumMultipliers.z, g_envLumMultipliers.w).xxxx;
                        r1.xyz = asuint((fxo_shader_fxo_precise_7524)).xyz;
                        precise float4 fxo_shader_fxo_precise_7733 = mad(asfloat(r1.xyzx), v3.wwww, v3.xyzx);
                        r2.xyz = asuint((fxo_shader_fxo_precise_7733)).xyz;
                        precise float4 fxo_shader_fxo_precise_7859 = mad((-asfloat(r0.xxzw)), float4(g_envLumMultipliers.x, g_envLumMultipliers.y, g_envLumMultipliers.z, g_envLumMultipliers.w).xxxx, asfloat(r2.xxyz));
                        r0.xzw = asuint((fxo_shader_fxo_precise_7859)).xzw;
                        r1.w = asuint((saturate(float4(g_softFactor, g_fadeMinDistance, g_fadeMaxDistance, g_fogAdjustBlend).wwww))).w;
                        precise float4 fxo_shader_fxo_precise_8209 = (-asfloat(r1.wwww)) + (1.0f).xxxx;
                        r1.w = asuint((fxo_shader_fxo_precise_8209)).w;
                        precise float4 fxo_shader_fxo_precise_8325 = mad(asfloat(r1.wwww), asfloat(r0.xxzw), asfloat(r1.xxyz));
                        r0.xzw = asuint((fxo_shader_fxo_precise_8325)).xzw;
                        precise float4 fxo_shader_fxo_precise_8469 = asfloat(r0.xzwx) * float4(0.47746485f, 0.47746485f, 0.47746485f, 0.0f);
                        o0.xyz = (fxo_shader_fxo_precise_8469).xyz;
                        precise float4 fxo_shader_fxo_precise_8597 = v0.xxyx * float4(g_screen.x, g_screen.y, g_screen.z, g_screen.w).zzwz;
                        r0.xz = asuint((fxo_shader_fxo_precise_8597)).xz;
                        r1.xyzw = asuint((tex2Dlod(g_hierarchicalZMapSampler, float4(asfloat(r0.xzxx).xy, 0.0f, (0.0f).xxxx.x)).xyzw)).xyzw;
                        precise float4 fxo_shader_fxo_precise_8872 = mad(abs(asfloat(r1.xxxx)), float4(g_farNearPlane.x, g_farNearPlane.y, g_farNearPlane.z, g_farNearPlane.w).xxxx, (-v4.xxxx));
                        r0.x = asuint((fxo_shader_fxo_precise_8872)).x;
                        r0.z = asuint((max(float4(g_softFactor, g_fadeMinDistance, g_fadeMaxDistance, g_fogAdjustBlend).xxxx, (1e-04f).xxxx))).z;
                        precise float4 fxo_shader_fxo_precise_9202 = float4(1.0f, 1.0f, 1.0f, 1.0f) / asfloat(r0.zzzz);
                        r0.z = asuint((fxo_shader_fxo_precise_9202)).z;
                        precise float4 fxo_shader_fxo_precise_9334 = saturate(asfloat(r0.zzzz) * asfloat(r0.xxxx));
                        r0.x = asuint((fxo_shader_fxo_precise_9334)).x;
                        precise float4 fxo_shader_fxo_precise_9462 = v4.xxxx + (-float4(g_softFactor, g_fadeMinDistance, g_fadeMaxDistance, g_fogAdjustBlend).yyyy);
                        r0.z = asuint((fxo_shader_fxo_precise_9462)).z;
                        precise float4 fxo_shader_fxo_precise_9639 = (-float4(g_softFactor, g_fadeMinDistance, g_fadeMaxDistance, g_fogAdjustBlend).yyyy) + float4(g_softFactor, g_fadeMinDistance, g_fadeMaxDistance, g_fogAdjustBlend).zzzz;
                        r0.w = asuint((fxo_shader_fxo_precise_9639)).w;
                        precise float4 fxo_shader_fxo_precise_9890 = saturate(asfloat(r0.zzzz) / asfloat(r0.wwww));
                        r0.z = asuint((fxo_shader_fxo_precise_9890)).z;
                        precise float4 fxo_shader_fxo_precise_10018 = saturate(asfloat(r0.zzzz) + float4(g_alphaFadeAmountFresnel.x, g_alphaFadeAmountFresnel.y, g_alphaFadeAmountFresnel.z, g_alphaFadeAmountFresnel.w).xxxx);
                        r0.z = asuint((fxo_shader_fxo_precise_10018)).z;
                        precise float4 fxo_shader_fxo_precise_10255 = asfloat(r0.zzzz) * v2.wwww;
                        r0.z = asuint((fxo_shader_fxo_precise_10255)).z;
                        precise float4 fxo_shader_fxo_precise_10366 = asfloat(r0.xxxx) * asfloat(r0.zzzz);
                        r0.x = asuint((fxo_shader_fxo_precise_10366)).x;
                        precise float4 fxo_shader_fxo_precise_10486 = asfloat(r0.yyyy) * asfloat(r0.xxxx);
                        r0.x = asuint((fxo_shader_fxo_precise_10486)).x;
                        precise float4 fxo_shader_fxo_precise_10606 = saturate(asfloat(r0.yyyy) * asfloat(r0.xxxx));
                        o0.w = (fxo_shader_fxo_precise_10606).w;
                    }
                }
                else {
                    if (fxo_selection0 == true) {
                        r0.y = asuint((saturate(float4(g_absorption.x, g_absorption.y, g_absorption.z, g_absorption.w).xxxx))).y;
                        precise float4 fxo_shader_fxo_precise_5451 = mad(asfloat(r0.yyyy), (0.6816901f).xxxx, (0.3183099f).xxxx);
                        r0.y = asuint((fxo_shader_fxo_precise_5451)).y;
                        precise float4 fxo_shader_fxo_precise_5581 = saturate(asfloat(r0.xxxx) / asfloat(r0.yyyy));
                        r0.x = asuint((fxo_shader_fxo_precise_5581)).x;
                        r0.x = asuint((log2(asfloat(r0.xxxx)))).x;
                        precise float4 fxo_shader_fxo_precise_5756 = asfloat(r0.xxxx) * asfloat(r1.xyzx);
                        r1.xyz = asuint((fxo_shader_fxo_precise_5756)).xyz;
                        r1.xyz = asuint((exp2(asfloat(r1.xyzx)))).xyz;
                        precise float4 fxo_shader_fxo_precise_5929 = asfloat(r0.yyyy) * asfloat(r1.xyzx);
                        r0.xyz = asuint((fxo_shader_fxo_precise_5929)).xyz;
                        precise float4 fxo_shader_fxo_precise_6051 = asfloat(r0.xyzx) * v2.xyzx;
                        r0.xyz = asuint((fxo_shader_fxo_precise_6051)).xyz;
                        precise float4 fxo_shader_fxo_precise_6164 = mad(float4(g_heatColor.x, g_heatColor.y, g_heatColor.z, g_heatColor.w).xyzx, float4(g_heatIntensity, g_motionVectorScale, asfloat(g_framesU), asfloat(g_framesV)).xxxx, (-asfloat(r0.xyzx)));
                        r1.xyz = asuint((fxo_shader_fxo_precise_6164)).xyz;
                        precise float4 fxo_shader_fxo_precise_6439 = mad(abs(asfloat(r0.wwww)), asfloat(r1.xyzx), asfloat(r0.xyzx));
                        r0.xyz = asuint((fxo_shader_fxo_precise_6439)).xyz;
                        precise float4 fxo_shader_fxo_precise_6588 = asfloat(r0.xyzx) * float4(g_envLumMultipliers.x, g_envLumMultipliers.y, g_envLumMultipliers.z, g_envLumMultipliers.w).xxxx;
                        r1.xyz = asuint((fxo_shader_fxo_precise_6588)).xyz;
                        precise float4 fxo_shader_fxo_precise_6797 = mad(asfloat(r1.xyzx), v3.wwww, v3.xyzx);
                        r2.xyz = asuint((fxo_shader_fxo_precise_6797)).xyz;
                        precise float4 fxo_shader_fxo_precise_6923 = mad((-asfloat(r0.xyzx)), float4(g_envLumMultipliers.x, g_envLumMultipliers.y, g_envLumMultipliers.z, g_envLumMultipliers.w).xxxx, asfloat(r2.xyzx));
                        r0.xyz = asuint((fxo_shader_fxo_precise_6923)).xyz;
                        r0.w = asuint((saturate(float4(g_softFactor, g_fadeMinDistance, g_fadeMaxDistance, g_fogAdjustBlend).wwww))).w;
                        precise float4 fxo_shader_fxo_precise_7273 = (-asfloat(r0.wwww)) + (1.0f).xxxx;
                        r0.w = asuint((fxo_shader_fxo_precise_7273)).w;
                        precise float4 fxo_shader_fxo_precise_7389 = mad(asfloat(r0.wwww), asfloat(r0.xyzx), asfloat(r1.xyzx));
                        r0.xyz = asuint((fxo_shader_fxo_precise_7389)).xyz;
                        precise float4 fxo_shader_fxo_precise_7533 = asfloat(r0.xyzx) * float4(0.47746485f, 0.47746485f, 0.47746485f, 0.0f);
                        o0.xyz = (fxo_shader_fxo_precise_7533).xyz;
                        precise float4 fxo_shader_fxo_precise_7661 = v0.xyxx * float4(g_screen.x, g_screen.y, g_screen.z, g_screen.w).zwzz;
                        r0.xy = asuint((fxo_shader_fxo_precise_7661)).xy;
                        r0.xyzw = asuint((tex2Dlod(g_hierarchicalZMapSampler, float4(asfloat(r0.xyxx).xy, 0.0f, (0.0f).xxxx.x)).xyzw)).xyzw;
                        precise float4 fxo_shader_fxo_precise_7936 = mad(abs(asfloat(r0.xxxx)), float4(g_farNearPlane.x, g_farNearPlane.y, g_farNearPlane.z, g_farNearPlane.w).xxxx, (-v4.xxxx));
                        r0.x = asuint((fxo_shader_fxo_precise_7936)).x;
                        r0.y = asuint((max(float4(g_softFactor, g_fadeMinDistance, g_fadeMaxDistance, g_fogAdjustBlend).xxxx, (1e-04f).xxxx))).y;
                        precise float4 fxo_shader_fxo_precise_8266 = float4(1.0f, 1.0f, 1.0f, 1.0f) / asfloat(r0.yyyy);
                        r0.y = asuint((fxo_shader_fxo_precise_8266)).y;
                        precise float4 fxo_shader_fxo_precise_8398 = saturate(asfloat(r0.yyyy) * asfloat(r0.xxxx));
                        r0.x = asuint((fxo_shader_fxo_precise_8398)).x;
                        precise float4 fxo_shader_fxo_precise_8526 = v4.xxxx + (-float4(g_softFactor, g_fadeMinDistance, g_fadeMaxDistance, g_fogAdjustBlend).yyyy);
                        r0.y = asuint((fxo_shader_fxo_precise_8526)).y;
                        precise float4 fxo_shader_fxo_precise_8703 = (-float4(g_softFactor, g_fadeMinDistance, g_fadeMaxDistance, g_fogAdjustBlend).yyyy) + float4(g_softFactor, g_fadeMinDistance, g_fadeMaxDistance, g_fogAdjustBlend).zzzz;
                        r0.z = asuint((fxo_shader_fxo_precise_8703)).z;
                        precise float4 fxo_shader_fxo_precise_8954 = saturate(asfloat(r0.yyyy) / asfloat(r0.zzzz));
                        r0.y = asuint((fxo_shader_fxo_precise_8954)).y;
                        precise float4 fxo_shader_fxo_precise_9082 = saturate(asfloat(r0.yyyy) + float4(g_alphaFadeAmountFresnel.x, g_alphaFadeAmountFresnel.y, g_alphaFadeAmountFresnel.z, g_alphaFadeAmountFresnel.w).xxxx);
                        r0.y = asuint((fxo_shader_fxo_precise_9082)).y;
                        precise float4 fxo_shader_fxo_precise_9317 = asfloat(r0.yyyy) * v2.wwww;
                        r0.y = asuint((fxo_shader_fxo_precise_9317)).y;
                        precise float4 fxo_shader_fxo_precise_9426 = asfloat(r0.xxxx) * asfloat(r0.yyyy);
                        r0.x = asuint((fxo_shader_fxo_precise_9426)).x;
                        precise float4 fxo_shader_fxo_precise_9544 = mad(asfloat(r0.xxxx), asfloat(r1.wwww), asfloat(r1.wwww));
                        r0.x = asuint((fxo_shader_fxo_precise_9544)).x;
                        precise float4 fxo_shader_fxo_precise_9684 = asfloat(r0.xxxx) + (-1.0f).xxxx;
                        r0.x = asuint((fxo_shader_fxo_precise_9684)).x;
                        precise float4 fxo_shader_fxo_precise_9797 = saturate(asfloat(r0.xxxx) * float4(g_alphaFadeAmountFresnel.x, g_alphaFadeAmountFresnel.y, g_alphaFadeAmountFresnel.z, g_alphaFadeAmountFresnel.w).yyyy);
                        o0.w = (fxo_shader_fxo_precise_9797).w;
                    }
                    else {
                        r0.y = asuint((saturate(float4(g_absorption.x, g_absorption.y, g_absorption.z, g_absorption.w).xxxx))).y;
                        precise float4 fxo_shader_fxo_precise_5451 = mad(asfloat(r0.yyyy), (0.6816901f).xxxx, (0.3183099f).xxxx);
                        r0.y = asuint((fxo_shader_fxo_precise_5451)).y;
                        precise float4 fxo_shader_fxo_precise_5581 = saturate(asfloat(r0.xxxx) / asfloat(r0.yyyy));
                        r0.x = asuint((fxo_shader_fxo_precise_5581)).x;
                        r0.x = asuint((log2(asfloat(r0.xxxx)))).x;
                        precise float4 fxo_shader_fxo_precise_5756 = asfloat(r0.xxxx) * asfloat(r1.xyzx);
                        r1.xyz = asuint((fxo_shader_fxo_precise_5756)).xyz;
                        r1.xyz = asuint((exp2(asfloat(r1.xyzx)))).xyz;
                        precise float4 fxo_shader_fxo_precise_5929 = asfloat(r0.yyyy) * asfloat(r1.xyzx);
                        r0.xyz = asuint((fxo_shader_fxo_precise_5929)).xyz;
                        precise float4 fxo_shader_fxo_precise_6051 = asfloat(r0.xyzx) * v2.xyzx;
                        r0.xyz = asuint((fxo_shader_fxo_precise_6051)).xyz;
                        precise float4 fxo_shader_fxo_precise_6164 = mad(float4(g_heatColor.x, g_heatColor.y, g_heatColor.z, g_heatColor.w).xyzx, float4(g_heatIntensity, g_motionVectorScale, asfloat(g_framesU), asfloat(g_framesV)).xxxx, (-asfloat(r0.xyzx)));
                        r1.xyz = asuint((fxo_shader_fxo_precise_6164)).xyz;
                        precise float4 fxo_shader_fxo_precise_6439 = mad(abs(asfloat(r1.wwww)), asfloat(r1.xyzx), asfloat(r0.xyzx));
                        r0.xyz = asuint((fxo_shader_fxo_precise_6439)).xyz;
                        precise float4 fxo_shader_fxo_precise_6588 = asfloat(r0.xyzx) * float4(g_envLumMultipliers.x, g_envLumMultipliers.y, g_envLumMultipliers.z, g_envLumMultipliers.w).xxxx;
                        r1.xyz = asuint((fxo_shader_fxo_precise_6588)).xyz;
                        precise float4 fxo_shader_fxo_precise_6797 = mad(asfloat(r1.xyzx), v3.wwww, v3.xyzx);
                        r2.xyz = asuint((fxo_shader_fxo_precise_6797)).xyz;
                        precise float4 fxo_shader_fxo_precise_6923 = mad((-asfloat(r0.xyzx)), float4(g_envLumMultipliers.x, g_envLumMultipliers.y, g_envLumMultipliers.z, g_envLumMultipliers.w).xxxx, asfloat(r2.xyzx));
                        r0.xyz = asuint((fxo_shader_fxo_precise_6923)).xyz;
                        r1.w = asuint((saturate(float4(g_softFactor, g_fadeMinDistance, g_fadeMaxDistance, g_fogAdjustBlend).wwww))).w;
                        precise float4 fxo_shader_fxo_precise_7273 = (-asfloat(r1.wwww)) + (1.0f).xxxx;
                        r1.w = asuint((fxo_shader_fxo_precise_7273)).w;
                        precise float4 fxo_shader_fxo_precise_7389 = mad(asfloat(r1.wwww), asfloat(r0.xyzx), asfloat(r1.xyzx));
                        r0.xyz = asuint((fxo_shader_fxo_precise_7389)).xyz;
                        precise float4 fxo_shader_fxo_precise_7533 = asfloat(r0.xyzx) * float4(0.47746485f, 0.47746485f, 0.47746485f, 0.0f);
                        o0.xyz = (fxo_shader_fxo_precise_7533).xyz;
                        precise float4 fxo_shader_fxo_precise_7661 = v0.xyxx * float4(g_screen.x, g_screen.y, g_screen.z, g_screen.w).zwzz;
                        r0.xy = asuint((fxo_shader_fxo_precise_7661)).xy;
                        r1.xyzw = asuint((tex2Dlod(g_hierarchicalZMapSampler, float4(asfloat(r0.xyxx).xy, 0.0f, (0.0f).xxxx.x)).xyzw)).xyzw;
                        precise float4 fxo_shader_fxo_precise_7936 = mad(abs(asfloat(r1.xxxx)), float4(g_farNearPlane.x, g_farNearPlane.y, g_farNearPlane.z, g_farNearPlane.w).xxxx, (-v4.xxxx));
                        r0.x = asuint((fxo_shader_fxo_precise_7936)).x;
                        r0.y = asuint((max(float4(g_softFactor, g_fadeMinDistance, g_fadeMaxDistance, g_fogAdjustBlend).xxxx, (1e-04f).xxxx))).y;
                        precise float4 fxo_shader_fxo_precise_8266 = float4(1.0f, 1.0f, 1.0f, 1.0f) / asfloat(r0.yyyy);
                        r0.y = asuint((fxo_shader_fxo_precise_8266)).y;
                        precise float4 fxo_shader_fxo_precise_8398 = saturate(asfloat(r0.yyyy) * asfloat(r0.xxxx));
                        r0.x = asuint((fxo_shader_fxo_precise_8398)).x;
                        precise float4 fxo_shader_fxo_precise_8526 = v4.xxxx + (-float4(g_softFactor, g_fadeMinDistance, g_fadeMaxDistance, g_fogAdjustBlend).yyyy);
                        r0.y = asuint((fxo_shader_fxo_precise_8526)).y;
                        precise float4 fxo_shader_fxo_precise_8703 = (-float4(g_softFactor, g_fadeMinDistance, g_fadeMaxDistance, g_fogAdjustBlend).yyyy) + float4(g_softFactor, g_fadeMinDistance, g_fadeMaxDistance, g_fogAdjustBlend).zzzz;
                        r0.z = asuint((fxo_shader_fxo_precise_8703)).z;
                        precise float4 fxo_shader_fxo_precise_8954 = saturate(asfloat(r0.yyyy) / asfloat(r0.zzzz));
                        r0.y = asuint((fxo_shader_fxo_precise_8954)).y;
                        precise float4 fxo_shader_fxo_precise_9082 = saturate(asfloat(r0.yyyy) + float4(g_alphaFadeAmountFresnel.x, g_alphaFadeAmountFresnel.y, g_alphaFadeAmountFresnel.z, g_alphaFadeAmountFresnel.w).xxxx);
                        r0.y = asuint((fxo_shader_fxo_precise_9082)).y;
                        precise float4 fxo_shader_fxo_precise_9317 = asfloat(r0.yyyy) * v2.wwww;
                        r0.y = asuint((fxo_shader_fxo_precise_9317)).y;
                        precise float4 fxo_shader_fxo_precise_9426 = asfloat(r0.xxxx) * asfloat(r0.yyyy);
                        r0.x = asuint((fxo_shader_fxo_precise_9426)).x;
                        precise float4 fxo_shader_fxo_precise_9544 = asfloat(r0.wwww) * asfloat(r0.xxxx);
                        r0.x = asuint((fxo_shader_fxo_precise_9544)).x;
                        precise float4 fxo_shader_fxo_precise_9662 = saturate(asfloat(r0.wwww) * asfloat(r0.xxxx));
                        o0.w = (fxo_shader_fxo_precise_9662).w;
                    }
                }
            }
        }
        else {
            if (fxo_selection2 == true) {
                if (fxo_selection1 == true) {
                    if (fxo_selection0 == true) {
                        r0.y = asuint((saturate(float4(g_absorption.x, g_absorption.y, g_absorption.z, g_absorption.w).xxxx))).y;
                        precise float4 fxo_shader_fxo_precise_6733 = mad(asfloat(r0.yyyy), (0.6816901f).xxxx, (0.3183099f).xxxx);
                        r0.y = asuint((fxo_shader_fxo_precise_6733)).y;
                        precise float4 fxo_shader_fxo_precise_6863 = saturate(asfloat(r0.xxxx) / asfloat(r0.yyyy));
                        r0.x = asuint((fxo_shader_fxo_precise_6863)).x;
                        r0.x = asuint((log2(asfloat(r0.xxxx)))).x;
                        precise float4 fxo_shader_fxo_precise_7038 = asfloat(r0.xxxx) * asfloat(r1.xyzx);
                        r1.xyz = asuint((fxo_shader_fxo_precise_7038)).xyz;
                        r1.xyz = asuint((exp2(asfloat(r1.xyzx)))).xyz;
                        precise float4 fxo_shader_fxo_precise_7211 = asfloat(r0.yyyy) * asfloat(r1.xyzx);
                        r0.xyz = asuint((fxo_shader_fxo_precise_7211)).xyz;
                        precise float4 fxo_shader_fxo_precise_7333 = asfloat(r0.xyzx) * v2.xyzx;
                        r0.xyz = asuint((fxo_shader_fxo_precise_7333)).xyz;
                        precise float4 fxo_shader_fxo_precise_7446 = asfloat(r0.xyzx) * float4(g_envLumMultipliers.x, g_envLumMultipliers.y, g_envLumMultipliers.z, g_envLumMultipliers.w).xxxx;
                        r1.xyz = asuint((fxo_shader_fxo_precise_7446)).xyz;
                        precise float4 fxo_shader_fxo_precise_7655 = mad(asfloat(r1.xyzx), v3.wwww, v3.xyzx);
                        r2.xyz = asuint((fxo_shader_fxo_precise_7655)).xyz;
                        precise float4 fxo_shader_fxo_precise_7781 = mad((-asfloat(r0.xyzx)), float4(g_envLumMultipliers.x, g_envLumMultipliers.y, g_envLumMultipliers.z, g_envLumMultipliers.w).xxxx, asfloat(r2.xyzx));
                        r0.xyz = asuint((fxo_shader_fxo_precise_7781)).xyz;
                        r1.w = asuint((saturate(float4(g_softFactor, g_fadeMinDistance, g_fadeMaxDistance, g_fogAdjustBlend).wwww))).w;
                        precise float4 fxo_shader_fxo_precise_8131 = (-asfloat(r1.wwww)) + (1.0f).xxxx;
                        r1.w = asuint((fxo_shader_fxo_precise_8131)).w;
                        precise float4 fxo_shader_fxo_precise_8247 = mad(asfloat(r1.wwww), asfloat(r0.xyzx), asfloat(r1.xyzx));
                        r0.xyz = asuint((fxo_shader_fxo_precise_8247)).xyz;
                        precise float4 fxo_shader_fxo_precise_8391 = asfloat(r0.xyzx) * float4(0.47746485f, 0.47746485f, 0.47746485f, 0.0f);
                        o0.xyz = (fxo_shader_fxo_precise_8391).xyz;
                        precise float4 fxo_shader_fxo_precise_8519 = (-asfloat(r0.wwww)) + asfloat(r3.wwww);
                        r0.x = asuint((fxo_shader_fxo_precise_8519)).x;
                        precise float4 fxo_shader_fxo_precise_8640 = mad(v1.zzzz, asfloat(r0.xxxx), asfloat(r0.wwww));
                        r0.x = asuint((fxo_shader_fxo_precise_8640)).x;
                        precise float4 fxo_shader_fxo_precise_8771 = v0.xxyx * float4(g_screen.x, g_screen.y, g_screen.z, g_screen.w).zzwz;
                        r0.yz = asuint((fxo_shader_fxo_precise_8771)).yz;
                        r1.xyzw = asuint((tex2Dlod(g_hierarchicalZMapSampler, float4(asfloat(r0.yzyy).xy, 0.0f, (0.0f).xxxx.x)).xyzw)).xyzw;
                        precise float4 fxo_shader_fxo_precise_9046 = mad(abs(asfloat(r1.xxxx)), float4(g_farNearPlane.x, g_farNearPlane.y, g_farNearPlane.z, g_farNearPlane.w).xxxx, (-v4.xxxx));
                        r0.y = asuint((fxo_shader_fxo_precise_9046)).y;
                        r0.z = asuint((max(float4(g_softFactor, g_fadeMinDistance, g_fadeMaxDistance, g_fogAdjustBlend).xxxx, (1e-04f).xxxx))).z;
                        precise float4 fxo_shader_fxo_precise_9376 = float4(1.0f, 1.0f, 1.0f, 1.0f) / asfloat(r0.zzzz);
                        r0.z = asuint((fxo_shader_fxo_precise_9376)).z;
                        precise float4 fxo_shader_fxo_precise_9508 = saturate(asfloat(r0.zzzz) * asfloat(r0.yyyy));
                        r0.y = asuint((fxo_shader_fxo_precise_9508)).y;
                        precise float4 fxo_shader_fxo_precise_9636 = v4.xxxx + (-float4(g_softFactor, g_fadeMinDistance, g_fadeMaxDistance, g_fogAdjustBlend).yyyy);
                        r0.z = asuint((fxo_shader_fxo_precise_9636)).z;
                        precise float4 fxo_shader_fxo_precise_9813 = (-float4(g_softFactor, g_fadeMinDistance, g_fadeMaxDistance, g_fogAdjustBlend).yyyy) + float4(g_softFactor, g_fadeMinDistance, g_fadeMaxDistance, g_fogAdjustBlend).zzzz;
                        r0.w = asuint((fxo_shader_fxo_precise_9813)).w;
                        precise float4 fxo_shader_fxo_precise_10064 = saturate(asfloat(r0.zzzz) / asfloat(r0.wwww));
                        r0.z = asuint((fxo_shader_fxo_precise_10064)).z;
                        precise float4 fxo_shader_fxo_precise_10194 = saturate(asfloat(r0.zzzz) + float4(g_alphaFadeAmountFresnel.x, g_alphaFadeAmountFresnel.y, g_alphaFadeAmountFresnel.z, g_alphaFadeAmountFresnel.w).xxxx);
                        r0.z = asuint((fxo_shader_fxo_precise_10194)).z;
                        precise float4 fxo_shader_fxo_precise_10431 = asfloat(r0.zzzz) * v2.wwww;
                        r0.z = asuint((fxo_shader_fxo_precise_10431)).z;
                        precise float4 fxo_shader_fxo_precise_10542 = asfloat(r0.yyyy) * asfloat(r0.zzzz);
                        r0.y = asuint((fxo_shader_fxo_precise_10542)).y;
                        precise float4 fxo_shader_fxo_precise_10662 = mad(asfloat(r0.yyyy), asfloat(r0.xxxx), asfloat(r0.xxxx));
                        r0.x = asuint((fxo_shader_fxo_precise_10662)).x;
                        precise float4 fxo_shader_fxo_precise_10804 = asfloat(r0.xxxx) + (-1.0f).xxxx;
                        r0.x = asuint((fxo_shader_fxo_precise_10804)).x;
                        precise float4 fxo_shader_fxo_precise_10919 = saturate(asfloat(r0.xxxx) * float4(g_alphaFadeAmountFresnel.x, g_alphaFadeAmountFresnel.y, g_alphaFadeAmountFresnel.z, g_alphaFadeAmountFresnel.w).yyyy);
                        o0.w = (fxo_shader_fxo_precise_10919).w;
                    }
                    else {
                        r0.y = asuint((saturate(float4(g_absorption.x, g_absorption.y, g_absorption.z, g_absorption.w).xxxx))).y;
                        precise float4 fxo_shader_fxo_precise_6733 = mad(asfloat(r0.yyyy), (0.6816901f).xxxx, (0.3183099f).xxxx);
                        r0.y = asuint((fxo_shader_fxo_precise_6733)).y;
                        precise float4 fxo_shader_fxo_precise_6863 = saturate(asfloat(r0.xxxx) / asfloat(r0.yyyy));
                        r0.x = asuint((fxo_shader_fxo_precise_6863)).x;
                        r0.x = asuint((log2(asfloat(r0.xxxx)))).x;
                        precise float4 fxo_shader_fxo_precise_7038 = asfloat(r0.xxxx) * asfloat(r1.xyzx);
                        r1.xyz = asuint((fxo_shader_fxo_precise_7038)).xyz;
                        r1.xyz = asuint((exp2(asfloat(r1.xyzx)))).xyz;
                        precise float4 fxo_shader_fxo_precise_7211 = asfloat(r0.yyyy) * asfloat(r1.xyzx);
                        r0.xyz = asuint((fxo_shader_fxo_precise_7211)).xyz;
                        precise float4 fxo_shader_fxo_precise_7333 = asfloat(r0.xyzx) * v2.xyzx;
                        r0.xyz = asuint((fxo_shader_fxo_precise_7333)).xyz;
                        precise float4 fxo_shader_fxo_precise_7446 = asfloat(r0.xyzx) * float4(g_envLumMultipliers.x, g_envLumMultipliers.y, g_envLumMultipliers.z, g_envLumMultipliers.w).xxxx;
                        r1.xyz = asuint((fxo_shader_fxo_precise_7446)).xyz;
                        precise float4 fxo_shader_fxo_precise_7655 = mad(asfloat(r1.xyzx), v3.wwww, v3.xyzx);
                        r2.xyz = asuint((fxo_shader_fxo_precise_7655)).xyz;
                        precise float4 fxo_shader_fxo_precise_7781 = mad((-asfloat(r0.xyzx)), float4(g_envLumMultipliers.x, g_envLumMultipliers.y, g_envLumMultipliers.z, g_envLumMultipliers.w).xxxx, asfloat(r2.xyzx));
                        r0.xyz = asuint((fxo_shader_fxo_precise_7781)).xyz;
                        r1.w = asuint((saturate(float4(g_softFactor, g_fadeMinDistance, g_fadeMaxDistance, g_fogAdjustBlend).wwww))).w;
                        precise float4 fxo_shader_fxo_precise_8131 = (-asfloat(r1.wwww)) + (1.0f).xxxx;
                        r1.w = asuint((fxo_shader_fxo_precise_8131)).w;
                        precise float4 fxo_shader_fxo_precise_8247 = mad(asfloat(r1.wwww), asfloat(r0.xyzx), asfloat(r1.xyzx));
                        r0.xyz = asuint((fxo_shader_fxo_precise_8247)).xyz;
                        precise float4 fxo_shader_fxo_precise_8391 = asfloat(r0.xyzx) * float4(0.47746485f, 0.47746485f, 0.47746485f, 0.0f);
                        o0.xyz = (fxo_shader_fxo_precise_8391).xyz;
                        precise float4 fxo_shader_fxo_precise_8519 = (-asfloat(r0.wwww)) + asfloat(r3.wwww);
                        r0.x = asuint((fxo_shader_fxo_precise_8519)).x;
                        precise float4 fxo_shader_fxo_precise_8640 = mad(v1.zzzz, asfloat(r0.xxxx), asfloat(r0.wwww));
                        r0.x = asuint((fxo_shader_fxo_precise_8640)).x;
                        precise float4 fxo_shader_fxo_precise_8771 = v0.xxyx * float4(g_screen.x, g_screen.y, g_screen.z, g_screen.w).zzwz;
                        r0.yz = asuint((fxo_shader_fxo_precise_8771)).yz;
                        r1.xyzw = asuint((tex2Dlod(g_hierarchicalZMapSampler, float4(asfloat(r0.yzyy).xy, 0.0f, (0.0f).xxxx.x)).xyzw)).xyzw;
                        precise float4 fxo_shader_fxo_precise_9046 = mad(abs(asfloat(r1.xxxx)), float4(g_farNearPlane.x, g_farNearPlane.y, g_farNearPlane.z, g_farNearPlane.w).xxxx, (-v4.xxxx));
                        r0.y = asuint((fxo_shader_fxo_precise_9046)).y;
                        r0.z = asuint((max(float4(g_softFactor, g_fadeMinDistance, g_fadeMaxDistance, g_fogAdjustBlend).xxxx, (1e-04f).xxxx))).z;
                        precise float4 fxo_shader_fxo_precise_9376 = float4(1.0f, 1.0f, 1.0f, 1.0f) / asfloat(r0.zzzz);
                        r0.z = asuint((fxo_shader_fxo_precise_9376)).z;
                        precise float4 fxo_shader_fxo_precise_9508 = saturate(asfloat(r0.zzzz) * asfloat(r0.yyyy));
                        r0.y = asuint((fxo_shader_fxo_precise_9508)).y;
                        precise float4 fxo_shader_fxo_precise_9636 = v4.xxxx + (-float4(g_softFactor, g_fadeMinDistance, g_fadeMaxDistance, g_fogAdjustBlend).yyyy);
                        r0.z = asuint((fxo_shader_fxo_precise_9636)).z;
                        precise float4 fxo_shader_fxo_precise_9813 = (-float4(g_softFactor, g_fadeMinDistance, g_fadeMaxDistance, g_fogAdjustBlend).yyyy) + float4(g_softFactor, g_fadeMinDistance, g_fadeMaxDistance, g_fogAdjustBlend).zzzz;
                        r0.w = asuint((fxo_shader_fxo_precise_9813)).w;
                        precise float4 fxo_shader_fxo_precise_10064 = saturate(asfloat(r0.zzzz) / asfloat(r0.wwww));
                        r0.z = asuint((fxo_shader_fxo_precise_10064)).z;
                        precise float4 fxo_shader_fxo_precise_10194 = saturate(asfloat(r0.zzzz) + float4(g_alphaFadeAmountFresnel.x, g_alphaFadeAmountFresnel.y, g_alphaFadeAmountFresnel.z, g_alphaFadeAmountFresnel.w).xxxx);
                        r0.z = asuint((fxo_shader_fxo_precise_10194)).z;
                        precise float4 fxo_shader_fxo_precise_10431 = asfloat(r0.zzzz) * v2.wwww;
                        r0.z = asuint((fxo_shader_fxo_precise_10431)).z;
                        precise float4 fxo_shader_fxo_precise_10542 = asfloat(r0.yyyy) * asfloat(r0.zzzz);
                        r0.y = asuint((fxo_shader_fxo_precise_10542)).y;
                        precise float4 fxo_shader_fxo_precise_10662 = asfloat(r0.xxxx) * asfloat(r0.yyyy);
                        r0.y = asuint((fxo_shader_fxo_precise_10662)).y;
                        precise float4 fxo_shader_fxo_precise_10782 = saturate(asfloat(r0.xxxx) * asfloat(r0.yyyy));
                        o0.w = (fxo_shader_fxo_precise_10782).w;
                    }
                }
                else {
                    if (fxo_selection0 == true) {
                        r0.y = asuint((saturate(float4(g_absorption.x, g_absorption.y, g_absorption.z, g_absorption.w).xxxx))).y;
                        precise float4 fxo_shader_fxo_precise_6049 = mad(asfloat(r0.yyyy), (0.6816901f).xxxx, (0.3183099f).xxxx);
                        r0.y = asuint((fxo_shader_fxo_precise_6049)).y;
                        precise float4 fxo_shader_fxo_precise_6179 = saturate(asfloat(r0.xxxx) / asfloat(r0.yyyy));
                        r0.x = asuint((fxo_shader_fxo_precise_6179)).x;
                        r0.x = asuint((log2(asfloat(r0.xxxx)))).x;
                        precise float4 fxo_shader_fxo_precise_6354 = asfloat(r0.xxxx) * asfloat(r1.xyzx);
                        r1.xyz = asuint((fxo_shader_fxo_precise_6354)).xyz;
                        r1.xyz = asuint((exp2(asfloat(r1.xyzx)))).xyz;
                        precise float4 fxo_shader_fxo_precise_6527 = asfloat(r0.yyyy) * asfloat(r1.xyzx);
                        r0.xyz = asuint((fxo_shader_fxo_precise_6527)).xyz;
                        precise float4 fxo_shader_fxo_precise_6649 = asfloat(r0.xyzx) * v2.xyzx;
                        r0.xyz = asuint((fxo_shader_fxo_precise_6649)).xyz;
                        precise float4 fxo_shader_fxo_precise_6762 = asfloat(r0.xyzx) * float4(g_envLumMultipliers.x, g_envLumMultipliers.y, g_envLumMultipliers.z, g_envLumMultipliers.w).xxxx;
                        r1.xyz = asuint((fxo_shader_fxo_precise_6762)).xyz;
                        precise float4 fxo_shader_fxo_precise_6971 = mad(asfloat(r1.xyzx), v3.wwww, v3.xyzx);
                        r2.xyz = asuint((fxo_shader_fxo_precise_6971)).xyz;
                        precise float4 fxo_shader_fxo_precise_7097 = mad((-asfloat(r0.xyzx)), float4(g_envLumMultipliers.x, g_envLumMultipliers.y, g_envLumMultipliers.z, g_envLumMultipliers.w).xxxx, asfloat(r2.xyzx));
                        r0.xyz = asuint((fxo_shader_fxo_precise_7097)).xyz;
                        r1.w = asuint((saturate(float4(g_softFactor, g_fadeMinDistance, g_fadeMaxDistance, g_fogAdjustBlend).wwww))).w;
                        precise float4 fxo_shader_fxo_precise_7447 = (-asfloat(r1.wwww)) + (1.0f).xxxx;
                        r1.w = asuint((fxo_shader_fxo_precise_7447)).w;
                        precise float4 fxo_shader_fxo_precise_7563 = mad(asfloat(r1.wwww), asfloat(r0.xyzx), asfloat(r1.xyzx));
                        r0.xyz = asuint((fxo_shader_fxo_precise_7563)).xyz;
                        precise float4 fxo_shader_fxo_precise_7707 = asfloat(r0.xyzx) * float4(0.47746485f, 0.47746485f, 0.47746485f, 0.0f);
                        o0.xyz = (fxo_shader_fxo_precise_7707).xyz;
                        precise float4 fxo_shader_fxo_precise_7835 = v0.xyxx * float4(g_screen.x, g_screen.y, g_screen.z, g_screen.w).zwzz;
                        r0.xy = asuint((fxo_shader_fxo_precise_7835)).xy;
                        r1.xyzw = asuint((tex2Dlod(g_hierarchicalZMapSampler, float4(asfloat(r0.xyxx).xy, 0.0f, (0.0f).xxxx.x)).xyzw)).xyzw;
                        precise float4 fxo_shader_fxo_precise_8110 = mad(abs(asfloat(r1.xxxx)), float4(g_farNearPlane.x, g_farNearPlane.y, g_farNearPlane.z, g_farNearPlane.w).xxxx, (-v4.xxxx));
                        r0.x = asuint((fxo_shader_fxo_precise_8110)).x;
                        r0.y = asuint((max(float4(g_softFactor, g_fadeMinDistance, g_fadeMaxDistance, g_fogAdjustBlend).xxxx, (1e-04f).xxxx))).y;
                        precise float4 fxo_shader_fxo_precise_8440 = float4(1.0f, 1.0f, 1.0f, 1.0f) / asfloat(r0.yyyy);
                        r0.y = asuint((fxo_shader_fxo_precise_8440)).y;
                        precise float4 fxo_shader_fxo_precise_8572 = saturate(asfloat(r0.yyyy) * asfloat(r0.xxxx));
                        r0.x = asuint((fxo_shader_fxo_precise_8572)).x;
                        precise float4 fxo_shader_fxo_precise_8700 = v4.xxxx + (-float4(g_softFactor, g_fadeMinDistance, g_fadeMaxDistance, g_fogAdjustBlend).yyyy);
                        r0.y = asuint((fxo_shader_fxo_precise_8700)).y;
                        precise float4 fxo_shader_fxo_precise_8877 = (-float4(g_softFactor, g_fadeMinDistance, g_fadeMaxDistance, g_fogAdjustBlend).yyyy) + float4(g_softFactor, g_fadeMinDistance, g_fadeMaxDistance, g_fogAdjustBlend).zzzz;
                        r0.z = asuint((fxo_shader_fxo_precise_8877)).z;
                        precise float4 fxo_shader_fxo_precise_9128 = saturate(asfloat(r0.yyyy) / asfloat(r0.zzzz));
                        r0.y = asuint((fxo_shader_fxo_precise_9128)).y;
                        precise float4 fxo_shader_fxo_precise_9256 = saturate(asfloat(r0.yyyy) + float4(g_alphaFadeAmountFresnel.x, g_alphaFadeAmountFresnel.y, g_alphaFadeAmountFresnel.z, g_alphaFadeAmountFresnel.w).xxxx);
                        r0.y = asuint((fxo_shader_fxo_precise_9256)).y;
                        precise float4 fxo_shader_fxo_precise_9491 = asfloat(r0.yyyy) * v2.wwww;
                        r0.y = asuint((fxo_shader_fxo_precise_9491)).y;
                        precise float4 fxo_shader_fxo_precise_9600 = asfloat(r0.xxxx) * asfloat(r0.yyyy);
                        r0.x = asuint((fxo_shader_fxo_precise_9600)).x;
                        precise float4 fxo_shader_fxo_precise_9718 = mad(asfloat(r0.xxxx), asfloat(r0.wwww), asfloat(r0.wwww));
                        r0.x = asuint((fxo_shader_fxo_precise_9718)).x;
                        precise float4 fxo_shader_fxo_precise_9858 = asfloat(r0.xxxx) + (-1.0f).xxxx;
                        r0.x = asuint((fxo_shader_fxo_precise_9858)).x;
                        precise float4 fxo_shader_fxo_precise_9971 = saturate(asfloat(r0.xxxx) * float4(g_alphaFadeAmountFresnel.x, g_alphaFadeAmountFresnel.y, g_alphaFadeAmountFresnel.z, g_alphaFadeAmountFresnel.w).yyyy);
                        o0.w = (fxo_shader_fxo_precise_9971).w;
                    }
                    else {
                        r0.y = asuint((saturate(float4(g_absorption.x, g_absorption.y, g_absorption.z, g_absorption.w).xxxx))).y;
                        precise float4 fxo_shader_fxo_precise_6049 = mad(asfloat(r0.yyyy), (0.6816901f).xxxx, (0.3183099f).xxxx);
                        r0.y = asuint((fxo_shader_fxo_precise_6049)).y;
                        precise float4 fxo_shader_fxo_precise_6179 = saturate(asfloat(r0.xxxx) / asfloat(r0.yyyy));
                        r0.x = asuint((fxo_shader_fxo_precise_6179)).x;
                        r0.x = asuint((log2(asfloat(r0.xxxx)))).x;
                        precise float4 fxo_shader_fxo_precise_6354 = asfloat(r0.xxxx) * asfloat(r1.xyzx);
                        r1.xyz = asuint((fxo_shader_fxo_precise_6354)).xyz;
                        r1.xyz = asuint((exp2(asfloat(r1.xyzx)))).xyz;
                        precise float4 fxo_shader_fxo_precise_6527 = asfloat(r0.yyyy) * asfloat(r1.xyzx);
                        r0.xyz = asuint((fxo_shader_fxo_precise_6527)).xyz;
                        precise float4 fxo_shader_fxo_precise_6649 = asfloat(r0.xyzx) * v2.xyzx;
                        r0.xyz = asuint((fxo_shader_fxo_precise_6649)).xyz;
                        precise float4 fxo_shader_fxo_precise_6762 = asfloat(r0.xyzx) * float4(g_envLumMultipliers.x, g_envLumMultipliers.y, g_envLumMultipliers.z, g_envLumMultipliers.w).xxxx;
                        r1.xyz = asuint((fxo_shader_fxo_precise_6762)).xyz;
                        precise float4 fxo_shader_fxo_precise_6971 = mad(asfloat(r1.xyzx), v3.wwww, v3.xyzx);
                        r2.xyz = asuint((fxo_shader_fxo_precise_6971)).xyz;
                        precise float4 fxo_shader_fxo_precise_7097 = mad((-asfloat(r0.xyzx)), float4(g_envLumMultipliers.x, g_envLumMultipliers.y, g_envLumMultipliers.z, g_envLumMultipliers.w).xxxx, asfloat(r2.xyzx));
                        r0.xyz = asuint((fxo_shader_fxo_precise_7097)).xyz;
                        r1.w = asuint((saturate(float4(g_softFactor, g_fadeMinDistance, g_fadeMaxDistance, g_fogAdjustBlend).wwww))).w;
                        precise float4 fxo_shader_fxo_precise_7447 = (-asfloat(r1.wwww)) + (1.0f).xxxx;
                        r1.w = asuint((fxo_shader_fxo_precise_7447)).w;
                        precise float4 fxo_shader_fxo_precise_7563 = mad(asfloat(r1.wwww), asfloat(r0.xyzx), asfloat(r1.xyzx));
                        r0.xyz = asuint((fxo_shader_fxo_precise_7563)).xyz;
                        precise float4 fxo_shader_fxo_precise_7707 = asfloat(r0.xyzx) * float4(0.47746485f, 0.47746485f, 0.47746485f, 0.0f);
                        o0.xyz = (fxo_shader_fxo_precise_7707).xyz;
                        precise float4 fxo_shader_fxo_precise_7835 = v0.xyxx * float4(g_screen.x, g_screen.y, g_screen.z, g_screen.w).zwzz;
                        r0.xy = asuint((fxo_shader_fxo_precise_7835)).xy;
                        r1.xyzw = asuint((tex2Dlod(g_hierarchicalZMapSampler, float4(asfloat(r0.xyxx).xy, 0.0f, (0.0f).xxxx.x)).xyzw)).xyzw;
                        precise float4 fxo_shader_fxo_precise_8110 = mad(abs(asfloat(r1.xxxx)), float4(g_farNearPlane.x, g_farNearPlane.y, g_farNearPlane.z, g_farNearPlane.w).xxxx, (-v4.xxxx));
                        r0.x = asuint((fxo_shader_fxo_precise_8110)).x;
                        r0.y = asuint((max(float4(g_softFactor, g_fadeMinDistance, g_fadeMaxDistance, g_fogAdjustBlend).xxxx, (1e-04f).xxxx))).y;
                        precise float4 fxo_shader_fxo_precise_8440 = float4(1.0f, 1.0f, 1.0f, 1.0f) / asfloat(r0.yyyy);
                        r0.y = asuint((fxo_shader_fxo_precise_8440)).y;
                        precise float4 fxo_shader_fxo_precise_8572 = saturate(asfloat(r0.yyyy) * asfloat(r0.xxxx));
                        r0.x = asuint((fxo_shader_fxo_precise_8572)).x;
                        precise float4 fxo_shader_fxo_precise_8700 = v4.xxxx + (-float4(g_softFactor, g_fadeMinDistance, g_fadeMaxDistance, g_fogAdjustBlend).yyyy);
                        r0.y = asuint((fxo_shader_fxo_precise_8700)).y;
                        precise float4 fxo_shader_fxo_precise_8877 = (-float4(g_softFactor, g_fadeMinDistance, g_fadeMaxDistance, g_fogAdjustBlend).yyyy) + float4(g_softFactor, g_fadeMinDistance, g_fadeMaxDistance, g_fogAdjustBlend).zzzz;
                        r0.z = asuint((fxo_shader_fxo_precise_8877)).z;
                        precise float4 fxo_shader_fxo_precise_9128 = saturate(asfloat(r0.yyyy) / asfloat(r0.zzzz));
                        r0.y = asuint((fxo_shader_fxo_precise_9128)).y;
                        precise float4 fxo_shader_fxo_precise_9256 = saturate(asfloat(r0.yyyy) + float4(g_alphaFadeAmountFresnel.x, g_alphaFadeAmountFresnel.y, g_alphaFadeAmountFresnel.z, g_alphaFadeAmountFresnel.w).xxxx);
                        r0.y = asuint((fxo_shader_fxo_precise_9256)).y;
                        precise float4 fxo_shader_fxo_precise_9491 = asfloat(r0.yyyy) * v2.wwww;
                        r0.y = asuint((fxo_shader_fxo_precise_9491)).y;
                        precise float4 fxo_shader_fxo_precise_9600 = asfloat(r0.xxxx) * asfloat(r0.yyyy);
                        r0.x = asuint((fxo_shader_fxo_precise_9600)).x;
                        precise float4 fxo_shader_fxo_precise_9718 = asfloat(r0.wwww) * asfloat(r0.xxxx);
                        r0.x = asuint((fxo_shader_fxo_precise_9718)).x;
                        precise float4 fxo_shader_fxo_precise_9836 = saturate(asfloat(r0.wwww) * asfloat(r0.xxxx));
                        o0.w = (fxo_shader_fxo_precise_9836).w;
                    }
                }
            }
            else {
                if (fxo_selection1 == true) {
                    if (fxo_selection0 == true) {
                        r0.y = asuint((saturate(float4(g_absorption.x, g_absorption.y, g_absorption.z, g_absorption.w).xxxx))).y;
                        precise float4 fxo_shader_fxo_precise_6131 = mad(asfloat(r0.yyyy), (0.6816901f).xxxx, (0.3183099f).xxxx);
                        r0.y = asuint((fxo_shader_fxo_precise_6131)).y;
                        precise float4 fxo_shader_fxo_precise_6261 = saturate(asfloat(r0.xxxx) / asfloat(r0.yyyy));
                        r0.x = asuint((fxo_shader_fxo_precise_6261)).x;
                        r0.x = asuint((log2(asfloat(r0.xxxx)))).x;
                        precise float4 fxo_shader_fxo_precise_6436 = asfloat(r0.xxxx) * asfloat(r1.xyzx);
                        r1.xyz = asuint((fxo_shader_fxo_precise_6436)).xyz;
                        r1.xyz = asuint((exp2(asfloat(r1.xyzx)))).xyz;
                        precise float4 fxo_shader_fxo_precise_6609 = asfloat(r0.yyyy) * asfloat(r1.xyzx);
                        r0.xyz = asuint((fxo_shader_fxo_precise_6609)).xyz;
                        precise float4 fxo_shader_fxo_precise_6731 = asfloat(r0.xyzx) * v2.xyzx;
                        r0.xyz = asuint((fxo_shader_fxo_precise_6731)).xyz;
                        precise float4 fxo_shader_fxo_precise_6844 = asfloat(r0.xyzx) * float4(g_envLumMultipliers.x, g_envLumMultipliers.y, g_envLumMultipliers.z, g_envLumMultipliers.w).xxxx;
                        r1.xyz = asuint((fxo_shader_fxo_precise_6844)).xyz;
                        precise float4 fxo_shader_fxo_precise_7053 = mad(asfloat(r1.xyzx), v3.wwww, v3.xyzx);
                        r2.xyz = asuint((fxo_shader_fxo_precise_7053)).xyz;
                        precise float4 fxo_shader_fxo_precise_7179 = mad((-asfloat(r0.xyzx)), float4(g_envLumMultipliers.x, g_envLumMultipliers.y, g_envLumMultipliers.z, g_envLumMultipliers.w).xxxx, asfloat(r2.xyzx));
                        r0.xyz = asuint((fxo_shader_fxo_precise_7179)).xyz;
                        r1.w = asuint((saturate(float4(g_softFactor, g_fadeMinDistance, g_fadeMaxDistance, g_fogAdjustBlend).wwww))).w;
                        precise float4 fxo_shader_fxo_precise_7529 = (-asfloat(r1.wwww)) + (1.0f).xxxx;
                        r1.w = asuint((fxo_shader_fxo_precise_7529)).w;
                        precise float4 fxo_shader_fxo_precise_7645 = mad(asfloat(r1.wwww), asfloat(r0.xyzx), asfloat(r1.xyzx));
                        r0.xyz = asuint((fxo_shader_fxo_precise_7645)).xyz;
                        precise float4 fxo_shader_fxo_precise_7789 = asfloat(r0.xyzx) * float4(0.47746485f, 0.47746485f, 0.47746485f, 0.0f);
                        o0.xyz = (fxo_shader_fxo_precise_7789).xyz;
                        precise float4 fxo_shader_fxo_precise_7917 = (-asfloat(r0.wwww)) + asfloat(r3.wwww);
                        r0.x = asuint((fxo_shader_fxo_precise_7917)).x;
                        precise float4 fxo_shader_fxo_precise_8038 = mad(v1.zzzz, asfloat(r0.xxxx), asfloat(r0.wwww));
                        r0.x = asuint((fxo_shader_fxo_precise_8038)).x;
                        precise float4 fxo_shader_fxo_precise_8169 = v0.xxyx * float4(g_screen.x, g_screen.y, g_screen.z, g_screen.w).zzwz;
                        r0.yz = asuint((fxo_shader_fxo_precise_8169)).yz;
                        r1.xyzw = asuint((tex2Dlod(g_hierarchicalZMapSampler, float4(asfloat(r0.yzyy).xy, 0.0f, (0.0f).xxxx.x)).xyzw)).xyzw;
                        precise float4 fxo_shader_fxo_precise_8444 = mad(abs(asfloat(r1.xxxx)), float4(g_farNearPlane.x, g_farNearPlane.y, g_farNearPlane.z, g_farNearPlane.w).xxxx, (-v4.xxxx));
                        r0.y = asuint((fxo_shader_fxo_precise_8444)).y;
                        r0.z = asuint((max(float4(g_softFactor, g_fadeMinDistance, g_fadeMaxDistance, g_fogAdjustBlend).xxxx, (1e-04f).xxxx))).z;
                        precise float4 fxo_shader_fxo_precise_8774 = float4(1.0f, 1.0f, 1.0f, 1.0f) / asfloat(r0.zzzz);
                        r0.z = asuint((fxo_shader_fxo_precise_8774)).z;
                        precise float4 fxo_shader_fxo_precise_8906 = saturate(asfloat(r0.zzzz) * asfloat(r0.yyyy));
                        r0.y = asuint((fxo_shader_fxo_precise_8906)).y;
                        precise float4 fxo_shader_fxo_precise_9034 = v4.xxxx + (-float4(g_softFactor, g_fadeMinDistance, g_fadeMaxDistance, g_fogAdjustBlend).yyyy);
                        r0.z = asuint((fxo_shader_fxo_precise_9034)).z;
                        precise float4 fxo_shader_fxo_precise_9211 = (-float4(g_softFactor, g_fadeMinDistance, g_fadeMaxDistance, g_fogAdjustBlend).yyyy) + float4(g_softFactor, g_fadeMinDistance, g_fadeMaxDistance, g_fogAdjustBlend).zzzz;
                        r0.w = asuint((fxo_shader_fxo_precise_9211)).w;
                        precise float4 fxo_shader_fxo_precise_9462 = saturate(asfloat(r0.zzzz) / asfloat(r0.wwww));
                        r0.z = asuint((fxo_shader_fxo_precise_9462)).z;
                        precise float4 fxo_shader_fxo_precise_9590 = saturate(asfloat(r0.zzzz) + float4(g_alphaFadeAmountFresnel.x, g_alphaFadeAmountFresnel.y, g_alphaFadeAmountFresnel.z, g_alphaFadeAmountFresnel.w).xxxx);
                        r0.z = asuint((fxo_shader_fxo_precise_9590)).z;
                        precise float4 fxo_shader_fxo_precise_9825 = asfloat(r0.zzzz) * v2.wwww;
                        r0.z = asuint((fxo_shader_fxo_precise_9825)).z;
                        precise float4 fxo_shader_fxo_precise_9934 = asfloat(r0.yyyy) * asfloat(r0.zzzz);
                        r0.y = asuint((fxo_shader_fxo_precise_9934)).y;
                        precise float4 fxo_shader_fxo_precise_10052 = mad(asfloat(r0.yyyy), asfloat(r0.xxxx), asfloat(r0.xxxx));
                        r0.x = asuint((fxo_shader_fxo_precise_10052)).x;
                        precise float4 fxo_shader_fxo_precise_10194 = asfloat(r0.xxxx) + (-1.0f).xxxx;
                        r0.x = asuint((fxo_shader_fxo_precise_10194)).x;
                        precise float4 fxo_shader_fxo_precise_10309 = saturate(asfloat(r0.xxxx) * float4(g_alphaFadeAmountFresnel.x, g_alphaFadeAmountFresnel.y, g_alphaFadeAmountFresnel.z, g_alphaFadeAmountFresnel.w).yyyy);
                        o0.w = (fxo_shader_fxo_precise_10309).w;
                    }
                    else {
                        r0.y = asuint((saturate(float4(g_absorption.x, g_absorption.y, g_absorption.z, g_absorption.w).xxxx))).y;
                        precise float4 fxo_shader_fxo_precise_6131 = mad(asfloat(r0.yyyy), (0.6816901f).xxxx, (0.3183099f).xxxx);
                        r0.y = asuint((fxo_shader_fxo_precise_6131)).y;
                        precise float4 fxo_shader_fxo_precise_6261 = saturate(asfloat(r0.xxxx) / asfloat(r0.yyyy));
                        r0.x = asuint((fxo_shader_fxo_precise_6261)).x;
                        r0.x = asuint((log2(asfloat(r0.xxxx)))).x;
                        precise float4 fxo_shader_fxo_precise_6436 = asfloat(r0.xxxx) * asfloat(r1.xyzx);
                        r1.xyz = asuint((fxo_shader_fxo_precise_6436)).xyz;
                        r1.xyz = asuint((exp2(asfloat(r1.xyzx)))).xyz;
                        precise float4 fxo_shader_fxo_precise_6609 = asfloat(r0.yyyy) * asfloat(r1.xyzx);
                        r0.xyz = asuint((fxo_shader_fxo_precise_6609)).xyz;
                        precise float4 fxo_shader_fxo_precise_6731 = asfloat(r0.xyzx) * v2.xyzx;
                        r0.xyz = asuint((fxo_shader_fxo_precise_6731)).xyz;
                        precise float4 fxo_shader_fxo_precise_6844 = asfloat(r0.xyzx) * float4(g_envLumMultipliers.x, g_envLumMultipliers.y, g_envLumMultipliers.z, g_envLumMultipliers.w).xxxx;
                        r1.xyz = asuint((fxo_shader_fxo_precise_6844)).xyz;
                        precise float4 fxo_shader_fxo_precise_7053 = mad(asfloat(r1.xyzx), v3.wwww, v3.xyzx);
                        r2.xyz = asuint((fxo_shader_fxo_precise_7053)).xyz;
                        precise float4 fxo_shader_fxo_precise_7179 = mad((-asfloat(r0.xyzx)), float4(g_envLumMultipliers.x, g_envLumMultipliers.y, g_envLumMultipliers.z, g_envLumMultipliers.w).xxxx, asfloat(r2.xyzx));
                        r0.xyz = asuint((fxo_shader_fxo_precise_7179)).xyz;
                        r1.w = asuint((saturate(float4(g_softFactor, g_fadeMinDistance, g_fadeMaxDistance, g_fogAdjustBlend).wwww))).w;
                        precise float4 fxo_shader_fxo_precise_7529 = (-asfloat(r1.wwww)) + (1.0f).xxxx;
                        r1.w = asuint((fxo_shader_fxo_precise_7529)).w;
                        precise float4 fxo_shader_fxo_precise_7645 = mad(asfloat(r1.wwww), asfloat(r0.xyzx), asfloat(r1.xyzx));
                        r0.xyz = asuint((fxo_shader_fxo_precise_7645)).xyz;
                        precise float4 fxo_shader_fxo_precise_7789 = asfloat(r0.xyzx) * float4(0.47746485f, 0.47746485f, 0.47746485f, 0.0f);
                        o0.xyz = (fxo_shader_fxo_precise_7789).xyz;
                        precise float4 fxo_shader_fxo_precise_7917 = (-asfloat(r0.wwww)) + asfloat(r3.wwww);
                        r0.x = asuint((fxo_shader_fxo_precise_7917)).x;
                        precise float4 fxo_shader_fxo_precise_8038 = mad(v1.zzzz, asfloat(r0.xxxx), asfloat(r0.wwww));
                        r0.x = asuint((fxo_shader_fxo_precise_8038)).x;
                        precise float4 fxo_shader_fxo_precise_8169 = v0.xxyx * float4(g_screen.x, g_screen.y, g_screen.z, g_screen.w).zzwz;
                        r0.yz = asuint((fxo_shader_fxo_precise_8169)).yz;
                        r1.xyzw = asuint((tex2Dlod(g_hierarchicalZMapSampler, float4(asfloat(r0.yzyy).xy, 0.0f, (0.0f).xxxx.x)).xyzw)).xyzw;
                        precise float4 fxo_shader_fxo_precise_8444 = mad(abs(asfloat(r1.xxxx)), float4(g_farNearPlane.x, g_farNearPlane.y, g_farNearPlane.z, g_farNearPlane.w).xxxx, (-v4.xxxx));
                        r0.y = asuint((fxo_shader_fxo_precise_8444)).y;
                        r0.z = asuint((max(float4(g_softFactor, g_fadeMinDistance, g_fadeMaxDistance, g_fogAdjustBlend).xxxx, (1e-04f).xxxx))).z;
                        precise float4 fxo_shader_fxo_precise_8774 = float4(1.0f, 1.0f, 1.0f, 1.0f) / asfloat(r0.zzzz);
                        r0.z = asuint((fxo_shader_fxo_precise_8774)).z;
                        precise float4 fxo_shader_fxo_precise_8906 = saturate(asfloat(r0.zzzz) * asfloat(r0.yyyy));
                        r0.y = asuint((fxo_shader_fxo_precise_8906)).y;
                        precise float4 fxo_shader_fxo_precise_9034 = v4.xxxx + (-float4(g_softFactor, g_fadeMinDistance, g_fadeMaxDistance, g_fogAdjustBlend).yyyy);
                        r0.z = asuint((fxo_shader_fxo_precise_9034)).z;
                        precise float4 fxo_shader_fxo_precise_9211 = (-float4(g_softFactor, g_fadeMinDistance, g_fadeMaxDistance, g_fogAdjustBlend).yyyy) + float4(g_softFactor, g_fadeMinDistance, g_fadeMaxDistance, g_fogAdjustBlend).zzzz;
                        r0.w = asuint((fxo_shader_fxo_precise_9211)).w;
                        precise float4 fxo_shader_fxo_precise_9462 = saturate(asfloat(r0.zzzz) / asfloat(r0.wwww));
                        r0.z = asuint((fxo_shader_fxo_precise_9462)).z;
                        precise float4 fxo_shader_fxo_precise_9590 = saturate(asfloat(r0.zzzz) + float4(g_alphaFadeAmountFresnel.x, g_alphaFadeAmountFresnel.y, g_alphaFadeAmountFresnel.z, g_alphaFadeAmountFresnel.w).xxxx);
                        r0.z = asuint((fxo_shader_fxo_precise_9590)).z;
                        precise float4 fxo_shader_fxo_precise_9825 = asfloat(r0.zzzz) * v2.wwww;
                        r0.z = asuint((fxo_shader_fxo_precise_9825)).z;
                        precise float4 fxo_shader_fxo_precise_9934 = asfloat(r0.yyyy) * asfloat(r0.zzzz);
                        r0.y = asuint((fxo_shader_fxo_precise_9934)).y;
                        precise float4 fxo_shader_fxo_precise_10052 = asfloat(r0.xxxx) * asfloat(r0.yyyy);
                        r0.y = asuint((fxo_shader_fxo_precise_10052)).y;
                        precise float4 fxo_shader_fxo_precise_10172 = saturate(asfloat(r0.xxxx) * asfloat(r0.yyyy));
                        o0.w = (fxo_shader_fxo_precise_10172).w;
                    }
                }
                else {
                    if (fxo_selection0 == true) {
                        r0.y = asuint((saturate(float4(g_absorption.x, g_absorption.y, g_absorption.z, g_absorption.w).xxxx))).y;
                        precise float4 fxo_shader_fxo_precise_5447 = mad(asfloat(r0.yyyy), (0.6816901f).xxxx, (0.3183099f).xxxx);
                        r0.y = asuint((fxo_shader_fxo_precise_5447)).y;
                        precise float4 fxo_shader_fxo_precise_5577 = saturate(asfloat(r0.xxxx) / asfloat(r0.yyyy));
                        r0.x = asuint((fxo_shader_fxo_precise_5577)).x;
                        r0.x = asuint((log2(asfloat(r0.xxxx)))).x;
                        precise float4 fxo_shader_fxo_precise_5752 = asfloat(r0.xxxx) * asfloat(r1.xyzx);
                        r1.xyz = asuint((fxo_shader_fxo_precise_5752)).xyz;
                        r1.xyz = asuint((exp2(asfloat(r1.xyzx)))).xyz;
                        precise float4 fxo_shader_fxo_precise_5925 = asfloat(r0.yyyy) * asfloat(r1.xyzx);
                        r0.xyz = asuint((fxo_shader_fxo_precise_5925)).xyz;
                        precise float4 fxo_shader_fxo_precise_6047 = asfloat(r0.xyzx) * v2.xyzx;
                        r0.xyz = asuint((fxo_shader_fxo_precise_6047)).xyz;
                        precise float4 fxo_shader_fxo_precise_6160 = asfloat(r0.xyzx) * float4(g_envLumMultipliers.x, g_envLumMultipliers.y, g_envLumMultipliers.z, g_envLumMultipliers.w).xxxx;
                        r1.xyz = asuint((fxo_shader_fxo_precise_6160)).xyz;
                        precise float4 fxo_shader_fxo_precise_6369 = mad(asfloat(r1.xyzx), v3.wwww, v3.xyzx);
                        r2.xyz = asuint((fxo_shader_fxo_precise_6369)).xyz;
                        precise float4 fxo_shader_fxo_precise_6495 = mad((-asfloat(r0.xyzx)), float4(g_envLumMultipliers.x, g_envLumMultipliers.y, g_envLumMultipliers.z, g_envLumMultipliers.w).xxxx, asfloat(r2.xyzx));
                        r0.xyz = asuint((fxo_shader_fxo_precise_6495)).xyz;
                        r1.w = asuint((saturate(float4(g_softFactor, g_fadeMinDistance, g_fadeMaxDistance, g_fogAdjustBlend).wwww))).w;
                        precise float4 fxo_shader_fxo_precise_6845 = (-asfloat(r1.wwww)) + (1.0f).xxxx;
                        r1.w = asuint((fxo_shader_fxo_precise_6845)).w;
                        precise float4 fxo_shader_fxo_precise_6961 = mad(asfloat(r1.wwww), asfloat(r0.xyzx), asfloat(r1.xyzx));
                        r0.xyz = asuint((fxo_shader_fxo_precise_6961)).xyz;
                        precise float4 fxo_shader_fxo_precise_7105 = asfloat(r0.xyzx) * float4(0.47746485f, 0.47746485f, 0.47746485f, 0.0f);
                        o0.xyz = (fxo_shader_fxo_precise_7105).xyz;
                        precise float4 fxo_shader_fxo_precise_7233 = v0.xyxx * float4(g_screen.x, g_screen.y, g_screen.z, g_screen.w).zwzz;
                        r0.xy = asuint((fxo_shader_fxo_precise_7233)).xy;
                        r1.xyzw = asuint((tex2Dlod(g_hierarchicalZMapSampler, float4(asfloat(r0.xyxx).xy, 0.0f, (0.0f).xxxx.x)).xyzw)).xyzw;
                        precise float4 fxo_shader_fxo_precise_7508 = mad(abs(asfloat(r1.xxxx)), float4(g_farNearPlane.x, g_farNearPlane.y, g_farNearPlane.z, g_farNearPlane.w).xxxx, (-v4.xxxx));
                        r0.x = asuint((fxo_shader_fxo_precise_7508)).x;
                        r0.y = asuint((max(float4(g_softFactor, g_fadeMinDistance, g_fadeMaxDistance, g_fogAdjustBlend).xxxx, (1e-04f).xxxx))).y;
                        precise float4 fxo_shader_fxo_precise_7838 = float4(1.0f, 1.0f, 1.0f, 1.0f) / asfloat(r0.yyyy);
                        r0.y = asuint((fxo_shader_fxo_precise_7838)).y;
                        precise float4 fxo_shader_fxo_precise_7970 = saturate(asfloat(r0.yyyy) * asfloat(r0.xxxx));
                        r0.x = asuint((fxo_shader_fxo_precise_7970)).x;
                        precise float4 fxo_shader_fxo_precise_8098 = v4.xxxx + (-float4(g_softFactor, g_fadeMinDistance, g_fadeMaxDistance, g_fogAdjustBlend).yyyy);
                        r0.y = asuint((fxo_shader_fxo_precise_8098)).y;
                        precise float4 fxo_shader_fxo_precise_8275 = (-float4(g_softFactor, g_fadeMinDistance, g_fadeMaxDistance, g_fogAdjustBlend).yyyy) + float4(g_softFactor, g_fadeMinDistance, g_fadeMaxDistance, g_fogAdjustBlend).zzzz;
                        r0.z = asuint((fxo_shader_fxo_precise_8275)).z;
                        precise float4 fxo_shader_fxo_precise_8526 = saturate(asfloat(r0.yyyy) / asfloat(r0.zzzz));
                        r0.y = asuint((fxo_shader_fxo_precise_8526)).y;
                        precise float4 fxo_shader_fxo_precise_8654 = saturate(asfloat(r0.yyyy) + float4(g_alphaFadeAmountFresnel.x, g_alphaFadeAmountFresnel.y, g_alphaFadeAmountFresnel.z, g_alphaFadeAmountFresnel.w).xxxx);
                        r0.y = asuint((fxo_shader_fxo_precise_8654)).y;
                        precise float4 fxo_shader_fxo_precise_8889 = asfloat(r0.yyyy) * v2.wwww;
                        r0.y = asuint((fxo_shader_fxo_precise_8889)).y;
                        precise float4 fxo_shader_fxo_precise_8998 = asfloat(r0.xxxx) * asfloat(r0.yyyy);
                        r0.x = asuint((fxo_shader_fxo_precise_8998)).x;
                        precise float4 fxo_shader_fxo_precise_9116 = mad(asfloat(r0.xxxx), asfloat(r0.wwww), asfloat(r0.wwww));
                        r0.x = asuint((fxo_shader_fxo_precise_9116)).x;
                        precise float4 fxo_shader_fxo_precise_9256 = asfloat(r0.xxxx) + (-1.0f).xxxx;
                        r0.x = asuint((fxo_shader_fxo_precise_9256)).x;
                        precise float4 fxo_shader_fxo_precise_9369 = saturate(asfloat(r0.xxxx) * float4(g_alphaFadeAmountFresnel.x, g_alphaFadeAmountFresnel.y, g_alphaFadeAmountFresnel.z, g_alphaFadeAmountFresnel.w).yyyy);
                        o0.w = (fxo_shader_fxo_precise_9369).w;
                    }
                    else {
                        r0.y = asuint((saturate(float4(g_absorption.x, g_absorption.y, g_absorption.z, g_absorption.w).xxxx))).y;
                        precise float4 fxo_shader_fxo_precise_5447 = mad(asfloat(r0.yyyy), (0.6816901f).xxxx, (0.3183099f).xxxx);
                        r0.y = asuint((fxo_shader_fxo_precise_5447)).y;
                        precise float4 fxo_shader_fxo_precise_5577 = saturate(asfloat(r0.xxxx) / asfloat(r0.yyyy));
                        r0.x = asuint((fxo_shader_fxo_precise_5577)).x;
                        r0.x = asuint((log2(asfloat(r0.xxxx)))).x;
                        precise float4 fxo_shader_fxo_precise_5752 = asfloat(r0.xxxx) * asfloat(r1.xyzx);
                        r1.xyz = asuint((fxo_shader_fxo_precise_5752)).xyz;
                        r1.xyz = asuint((exp2(asfloat(r1.xyzx)))).xyz;
                        precise float4 fxo_shader_fxo_precise_5925 = asfloat(r0.yyyy) * asfloat(r1.xyzx);
                        r0.xyz = asuint((fxo_shader_fxo_precise_5925)).xyz;
                        precise float4 fxo_shader_fxo_precise_6047 = asfloat(r0.xyzx) * v2.xyzx;
                        r0.xyz = asuint((fxo_shader_fxo_precise_6047)).xyz;
                        precise float4 fxo_shader_fxo_precise_6160 = asfloat(r0.xyzx) * float4(g_envLumMultipliers.x, g_envLumMultipliers.y, g_envLumMultipliers.z, g_envLumMultipliers.w).xxxx;
                        r1.xyz = asuint((fxo_shader_fxo_precise_6160)).xyz;
                        precise float4 fxo_shader_fxo_precise_6369 = mad(asfloat(r1.xyzx), v3.wwww, v3.xyzx);
                        r2.xyz = asuint((fxo_shader_fxo_precise_6369)).xyz;
                        precise float4 fxo_shader_fxo_precise_6495 = mad((-asfloat(r0.xyzx)), float4(g_envLumMultipliers.x, g_envLumMultipliers.y, g_envLumMultipliers.z, g_envLumMultipliers.w).xxxx, asfloat(r2.xyzx));
                        r0.xyz = asuint((fxo_shader_fxo_precise_6495)).xyz;
                        r1.w = asuint((saturate(float4(g_softFactor, g_fadeMinDistance, g_fadeMaxDistance, g_fogAdjustBlend).wwww))).w;
                        precise float4 fxo_shader_fxo_precise_6845 = (-asfloat(r1.wwww)) + (1.0f).xxxx;
                        r1.w = asuint((fxo_shader_fxo_precise_6845)).w;
                        precise float4 fxo_shader_fxo_precise_6961 = mad(asfloat(r1.wwww), asfloat(r0.xyzx), asfloat(r1.xyzx));
                        r0.xyz = asuint((fxo_shader_fxo_precise_6961)).xyz;
                        precise float4 fxo_shader_fxo_precise_7105 = asfloat(r0.xyzx) * float4(0.47746485f, 0.47746485f, 0.47746485f, 0.0f);
                        o0.xyz = (fxo_shader_fxo_precise_7105).xyz;
                        precise float4 fxo_shader_fxo_precise_7233 = v0.xyxx * float4(g_screen.x, g_screen.y, g_screen.z, g_screen.w).zwzz;
                        r0.xy = asuint((fxo_shader_fxo_precise_7233)).xy;
                        r1.xyzw = asuint((tex2Dlod(g_hierarchicalZMapSampler, float4(asfloat(r0.xyxx).xy, 0.0f, (0.0f).xxxx.x)).xyzw)).xyzw;
                        precise float4 fxo_shader_fxo_precise_7508 = mad(abs(asfloat(r1.xxxx)), float4(g_farNearPlane.x, g_farNearPlane.y, g_farNearPlane.z, g_farNearPlane.w).xxxx, (-v4.xxxx));
                        r0.x = asuint((fxo_shader_fxo_precise_7508)).x;
                        r0.y = asuint((max(float4(g_softFactor, g_fadeMinDistance, g_fadeMaxDistance, g_fogAdjustBlend).xxxx, (1e-04f).xxxx))).y;
                        precise float4 fxo_shader_fxo_precise_7838 = float4(1.0f, 1.0f, 1.0f, 1.0f) / asfloat(r0.yyyy);
                        r0.y = asuint((fxo_shader_fxo_precise_7838)).y;
                        precise float4 fxo_shader_fxo_precise_7970 = saturate(asfloat(r0.yyyy) * asfloat(r0.xxxx));
                        r0.x = asuint((fxo_shader_fxo_precise_7970)).x;
                        precise float4 fxo_shader_fxo_precise_8098 = v4.xxxx + (-float4(g_softFactor, g_fadeMinDistance, g_fadeMaxDistance, g_fogAdjustBlend).yyyy);
                        r0.y = asuint((fxo_shader_fxo_precise_8098)).y;
                        precise float4 fxo_shader_fxo_precise_8275 = (-float4(g_softFactor, g_fadeMinDistance, g_fadeMaxDistance, g_fogAdjustBlend).yyyy) + float4(g_softFactor, g_fadeMinDistance, g_fadeMaxDistance, g_fogAdjustBlend).zzzz;
                        r0.z = asuint((fxo_shader_fxo_precise_8275)).z;
                        precise float4 fxo_shader_fxo_precise_8526 = saturate(asfloat(r0.yyyy) / asfloat(r0.zzzz));
                        r0.y = asuint((fxo_shader_fxo_precise_8526)).y;
                        precise float4 fxo_shader_fxo_precise_8654 = saturate(asfloat(r0.yyyy) + float4(g_alphaFadeAmountFresnel.x, g_alphaFadeAmountFresnel.y, g_alphaFadeAmountFresnel.z, g_alphaFadeAmountFresnel.w).xxxx);
                        r0.y = asuint((fxo_shader_fxo_precise_8654)).y;
                        precise float4 fxo_shader_fxo_precise_8889 = asfloat(r0.yyyy) * v2.wwww;
                        r0.y = asuint((fxo_shader_fxo_precise_8889)).y;
                        precise float4 fxo_shader_fxo_precise_8998 = asfloat(r0.xxxx) * asfloat(r0.yyyy);
                        r0.x = asuint((fxo_shader_fxo_precise_8998)).x;
                        precise float4 fxo_shader_fxo_precise_9116 = asfloat(r0.wwww) * asfloat(r0.xxxx);
                        r0.x = asuint((fxo_shader_fxo_precise_9116)).x;
                        precise float4 fxo_shader_fxo_precise_9234 = saturate(asfloat(r0.wwww) * asfloat(r0.xxxx));
                        o0.w = (fxo_shader_fxo_precise_9234).w;
                    }
                }
            }
        }
    }
    else {
        if (fxo_selection3 == true) {
            if (fxo_selection2 == true) {
                if (fxo_selection1 == true) {
                    if (fxo_selection0 == true) {
                        r0.y = asuint((saturate(float4(g_absorption.x, g_absorption.y, g_absorption.z, g_absorption.w).xxxx))).y;
                        precise float4 fxo_shader_fxo_precise_5697 = mad(asfloat(r0.yyyy), (0.6816901f).xxxx, (0.3183099f).xxxx);
                        r0.y = asuint((fxo_shader_fxo_precise_5697)).y;
                        precise float4 fxo_shader_fxo_precise_5827 = saturate(asfloat(r0.xxxx) / asfloat(r0.yyyy));
                        r0.x = asuint((fxo_shader_fxo_precise_5827)).x;
                        r0.x = asuint((log2(asfloat(r0.xxxx)))).x;
                        r1.xyz = asuint((log2(float4(g_tintColor.x, g_tintColor.y, g_tintColor.z, g_tintColor.w).xyzx))).xyz;
                        r1.w = asuint((log2(float4(g_absorption.x, g_absorption.y, g_absorption.z, g_absorption.w).yyyy))).w;
                        precise float4 fxo_shader_fxo_precise_6214 = asfloat(r1.xyzx) / asfloat(r1.wwww);
                        r1.xyz = asuint((fxo_shader_fxo_precise_6214)).xyz;
                        precise float4 fxo_shader_fxo_precise_6336 = asfloat(r1.xyzx) + float4(1.0f, 1.0f, 1.0f, 0.0f);
                        r1.xyz = asuint((fxo_shader_fxo_precise_6336)).xyz;
                        precise float4 fxo_shader_fxo_precise_6472 = asfloat(r0.xxxx) * asfloat(r1.xyzx);
                        r1.xyz = asuint((fxo_shader_fxo_precise_6472)).xyz;
                        r1.xyz = asuint((exp2(asfloat(r1.xyzx)))).xyz;
                        precise float4 fxo_shader_fxo_precise_6645 = asfloat(r0.yyyy) * asfloat(r1.xyzx);
                        r1.xyz = asuint((fxo_shader_fxo_precise_6645)).xyz;
                        precise float4 fxo_shader_fxo_precise_6767 = asfloat(r1.xyzx) * v2.xyzx;
                        r1.xyz = asuint((fxo_shader_fxo_precise_6767)).xyz;
                        precise float4 fxo_shader_fxo_precise_6880 = mad(float4(g_heatColor.x, g_heatColor.y, g_heatColor.z, g_heatColor.w).xyzx, float4(g_heatIntensity, g_motionVectorScale, asfloat(g_framesU), asfloat(g_framesV)).xxxx, (-asfloat(r1.xyzx)));
                        r2.xyz = asuint((fxo_shader_fxo_precise_6880)).xyz;
                        precise float4 fxo_shader_fxo_precise_7155 = (-asfloat(r0.zwzz)) + asfloat(r3.zwzz);
                        r0.xy = asuint((fxo_shader_fxo_precise_7155)).xy;
                        precise float4 fxo_shader_fxo_precise_7278 = mad(v1.zzzz, asfloat(r0.xyxx), asfloat(r0.zwzz));
                        r0.xy = asuint((fxo_shader_fxo_precise_7278)).xy;
                        precise float4 fxo_shader_fxo_precise_7411 = mad(abs(asfloat(r0.xxxx)), asfloat(r2.xxyz), asfloat(r1.xxyz));
                        r0.xzw = asuint((fxo_shader_fxo_precise_7411)).xzw;
                        precise float4 fxo_shader_fxo_precise_7560 = asfloat(r0.xzwx) * float4(g_envLumMultipliers.x, g_envLumMultipliers.y, g_envLumMultipliers.z, g_envLumMultipliers.w).xxxx;
                        r1.xyz = asuint((fxo_shader_fxo_precise_7560)).xyz;
                        precise float4 fxo_shader_fxo_precise_7769 = mad(asfloat(r1.xyzx), v3.wwww, v3.xyzx);
                        r2.xyz = asuint((fxo_shader_fxo_precise_7769)).xyz;
                        precise float4 fxo_shader_fxo_precise_7895 = mad((-asfloat(r0.xxzw)), float4(g_envLumMultipliers.x, g_envLumMultipliers.y, g_envLumMultipliers.z, g_envLumMultipliers.w).xxxx, asfloat(r2.xxyz));
                        r0.xzw = asuint((fxo_shader_fxo_precise_7895)).xzw;
                        r1.w = asuint((saturate(float4(g_softFactor, g_fadeMinDistance, g_fadeMaxDistance, g_fogAdjustBlend).wwww))).w;
                        precise float4 fxo_shader_fxo_precise_8245 = (-asfloat(r1.wwww)) + (1.0f).xxxx;
                        r1.w = asuint((fxo_shader_fxo_precise_8245)).w;
                        precise float4 fxo_shader_fxo_precise_8361 = mad(asfloat(r1.wwww), asfloat(r0.xxzw), asfloat(r1.xxyz));
                        r0.xzw = asuint((fxo_shader_fxo_precise_8361)).xzw;
                        precise float4 fxo_shader_fxo_precise_8505 = asfloat(r0.xzwx) * float4(0.47746485f, 0.47746485f, 0.47746485f, 0.0f);
                        o0.xyz = (fxo_shader_fxo_precise_8505).xyz;
                        precise float4 fxo_shader_fxo_precise_8633 = v0.xxyx * float4(g_screen.x, g_screen.y, g_screen.z, g_screen.w).zzwz;
                        r0.xz = asuint((fxo_shader_fxo_precise_8633)).xz;
                        r1.xyzw = asuint((tex2Dlod(g_hierarchicalZMapSampler, float4(asfloat(r0.xzxx).xy, 0.0f, (0.0f).xxxx.x)).xyzw)).xyzw;
                        precise float4 fxo_shader_fxo_precise_8908 = mad(abs(asfloat(r1.xxxx)), float4(g_farNearPlane.x, g_farNearPlane.y, g_farNearPlane.z, g_farNearPlane.w).xxxx, (-v4.xxxx));
                        r0.x = asuint((fxo_shader_fxo_precise_8908)).x;
                        r0.z = asuint((max(float4(g_softFactor, g_fadeMinDistance, g_fadeMaxDistance, g_fogAdjustBlend).xxxx, (1e-04f).xxxx))).z;
                        precise float4 fxo_shader_fxo_precise_9238 = float4(1.0f, 1.0f, 1.0f, 1.0f) / asfloat(r0.zzzz);
                        r0.z = asuint((fxo_shader_fxo_precise_9238)).z;
                        precise float4 fxo_shader_fxo_precise_9370 = saturate(asfloat(r0.zzzz) * asfloat(r0.xxxx));
                        r0.x = asuint((fxo_shader_fxo_precise_9370)).x;
                        precise float4 fxo_shader_fxo_precise_9498 = v4.xxxx + (-float4(g_softFactor, g_fadeMinDistance, g_fadeMaxDistance, g_fogAdjustBlend).yyyy);
                        r0.z = asuint((fxo_shader_fxo_precise_9498)).z;
                        precise float4 fxo_shader_fxo_precise_9675 = (-float4(g_softFactor, g_fadeMinDistance, g_fadeMaxDistance, g_fogAdjustBlend).yyyy) + float4(g_softFactor, g_fadeMinDistance, g_fadeMaxDistance, g_fogAdjustBlend).zzzz;
                        r0.w = asuint((fxo_shader_fxo_precise_9675)).w;
                        precise float4 fxo_shader_fxo_precise_9926 = saturate(asfloat(r0.zzzz) / asfloat(r0.wwww));
                        r0.z = asuint((fxo_shader_fxo_precise_9926)).z;
                        precise float4 fxo_shader_fxo_precise_10054 = saturate(asfloat(r0.zzzz) + float4(g_alphaFadeAmountFresnel.x, g_alphaFadeAmountFresnel.y, g_alphaFadeAmountFresnel.z, g_alphaFadeAmountFresnel.w).xxxx);
                        r0.z = asuint((fxo_shader_fxo_precise_10054)).z;
                        precise float4 fxo_shader_fxo_precise_10291 = asfloat(r0.zzzz) * v2.wwww;
                        r0.z = asuint((fxo_shader_fxo_precise_10291)).z;
                        precise float4 fxo_shader_fxo_precise_10402 = asfloat(r0.xxxx) * asfloat(r0.zzzz);
                        r0.x = asuint((fxo_shader_fxo_precise_10402)).x;
                        precise float4 fxo_shader_fxo_precise_10522 = mad(asfloat(r0.xxxx), asfloat(r0.yyyy), asfloat(r0.yyyy));
                        r0.x = asuint((fxo_shader_fxo_precise_10522)).x;
                        precise float4 fxo_shader_fxo_precise_10664 = asfloat(r0.xxxx) + (-1.0f).xxxx;
                        r0.x = asuint((fxo_shader_fxo_precise_10664)).x;
                        precise float4 fxo_shader_fxo_precise_10779 = saturate(asfloat(r0.xxxx) * float4(g_alphaFadeAmountFresnel.x, g_alphaFadeAmountFresnel.y, g_alphaFadeAmountFresnel.z, g_alphaFadeAmountFresnel.w).yyyy);
                        o0.w = (fxo_shader_fxo_precise_10779).w;
                    }
                    else {
                        r0.y = asuint((saturate(float4(g_absorption.x, g_absorption.y, g_absorption.z, g_absorption.w).xxxx))).y;
                        precise float4 fxo_shader_fxo_precise_5697 = mad(asfloat(r0.yyyy), (0.6816901f).xxxx, (0.3183099f).xxxx);
                        r0.y = asuint((fxo_shader_fxo_precise_5697)).y;
                        precise float4 fxo_shader_fxo_precise_5827 = saturate(asfloat(r0.xxxx) / asfloat(r0.yyyy));
                        r0.x = asuint((fxo_shader_fxo_precise_5827)).x;
                        r0.x = asuint((log2(asfloat(r0.xxxx)))).x;
                        r1.xyz = asuint((log2(float4(g_tintColor.x, g_tintColor.y, g_tintColor.z, g_tintColor.w).xyzx))).xyz;
                        r1.w = asuint((log2(float4(g_absorption.x, g_absorption.y, g_absorption.z, g_absorption.w).yyyy))).w;
                        precise float4 fxo_shader_fxo_precise_6214 = asfloat(r1.xyzx) / asfloat(r1.wwww);
                        r1.xyz = asuint((fxo_shader_fxo_precise_6214)).xyz;
                        precise float4 fxo_shader_fxo_precise_6336 = asfloat(r1.xyzx) + float4(1.0f, 1.0f, 1.0f, 0.0f);
                        r1.xyz = asuint((fxo_shader_fxo_precise_6336)).xyz;
                        precise float4 fxo_shader_fxo_precise_6472 = asfloat(r0.xxxx) * asfloat(r1.xyzx);
                        r1.xyz = asuint((fxo_shader_fxo_precise_6472)).xyz;
                        r1.xyz = asuint((exp2(asfloat(r1.xyzx)))).xyz;
                        precise float4 fxo_shader_fxo_precise_6645 = asfloat(r0.yyyy) * asfloat(r1.xyzx);
                        r1.xyz = asuint((fxo_shader_fxo_precise_6645)).xyz;
                        precise float4 fxo_shader_fxo_precise_6767 = asfloat(r1.xyzx) * v2.xyzx;
                        r1.xyz = asuint((fxo_shader_fxo_precise_6767)).xyz;
                        precise float4 fxo_shader_fxo_precise_6880 = mad(float4(g_heatColor.x, g_heatColor.y, g_heatColor.z, g_heatColor.w).xyzx, float4(g_heatIntensity, g_motionVectorScale, asfloat(g_framesU), asfloat(g_framesV)).xxxx, (-asfloat(r1.xyzx)));
                        r2.xyz = asuint((fxo_shader_fxo_precise_6880)).xyz;
                        precise float4 fxo_shader_fxo_precise_7155 = (-asfloat(r0.zwzz)) + asfloat(r3.zwzz);
                        r0.xy = asuint((fxo_shader_fxo_precise_7155)).xy;
                        precise float4 fxo_shader_fxo_precise_7278 = mad(v1.zzzz, asfloat(r0.xyxx), asfloat(r0.zwzz));
                        r0.xy = asuint((fxo_shader_fxo_precise_7278)).xy;
                        precise float4 fxo_shader_fxo_precise_7411 = mad(abs(asfloat(r0.xxxx)), asfloat(r2.xxyz), asfloat(r1.xxyz));
                        r0.xzw = asuint((fxo_shader_fxo_precise_7411)).xzw;
                        precise float4 fxo_shader_fxo_precise_7560 = asfloat(r0.xzwx) * float4(g_envLumMultipliers.x, g_envLumMultipliers.y, g_envLumMultipliers.z, g_envLumMultipliers.w).xxxx;
                        r1.xyz = asuint((fxo_shader_fxo_precise_7560)).xyz;
                        precise float4 fxo_shader_fxo_precise_7769 = mad(asfloat(r1.xyzx), v3.wwww, v3.xyzx);
                        r2.xyz = asuint((fxo_shader_fxo_precise_7769)).xyz;
                        precise float4 fxo_shader_fxo_precise_7895 = mad((-asfloat(r0.xxzw)), float4(g_envLumMultipliers.x, g_envLumMultipliers.y, g_envLumMultipliers.z, g_envLumMultipliers.w).xxxx, asfloat(r2.xxyz));
                        r0.xzw = asuint((fxo_shader_fxo_precise_7895)).xzw;
                        r1.w = asuint((saturate(float4(g_softFactor, g_fadeMinDistance, g_fadeMaxDistance, g_fogAdjustBlend).wwww))).w;
                        precise float4 fxo_shader_fxo_precise_8245 = (-asfloat(r1.wwww)) + (1.0f).xxxx;
                        r1.w = asuint((fxo_shader_fxo_precise_8245)).w;
                        precise float4 fxo_shader_fxo_precise_8361 = mad(asfloat(r1.wwww), asfloat(r0.xxzw), asfloat(r1.xxyz));
                        r0.xzw = asuint((fxo_shader_fxo_precise_8361)).xzw;
                        precise float4 fxo_shader_fxo_precise_8505 = asfloat(r0.xzwx) * float4(0.47746485f, 0.47746485f, 0.47746485f, 0.0f);
                        o0.xyz = (fxo_shader_fxo_precise_8505).xyz;
                        precise float4 fxo_shader_fxo_precise_8633 = v0.xxyx * float4(g_screen.x, g_screen.y, g_screen.z, g_screen.w).zzwz;
                        r0.xz = asuint((fxo_shader_fxo_precise_8633)).xz;
                        r1.xyzw = asuint((tex2Dlod(g_hierarchicalZMapSampler, float4(asfloat(r0.xzxx).xy, 0.0f, (0.0f).xxxx.x)).xyzw)).xyzw;
                        precise float4 fxo_shader_fxo_precise_8908 = mad(abs(asfloat(r1.xxxx)), float4(g_farNearPlane.x, g_farNearPlane.y, g_farNearPlane.z, g_farNearPlane.w).xxxx, (-v4.xxxx));
                        r0.x = asuint((fxo_shader_fxo_precise_8908)).x;
                        r0.z = asuint((max(float4(g_softFactor, g_fadeMinDistance, g_fadeMaxDistance, g_fogAdjustBlend).xxxx, (1e-04f).xxxx))).z;
                        precise float4 fxo_shader_fxo_precise_9238 = float4(1.0f, 1.0f, 1.0f, 1.0f) / asfloat(r0.zzzz);
                        r0.z = asuint((fxo_shader_fxo_precise_9238)).z;
                        precise float4 fxo_shader_fxo_precise_9370 = saturate(asfloat(r0.zzzz) * asfloat(r0.xxxx));
                        r0.x = asuint((fxo_shader_fxo_precise_9370)).x;
                        precise float4 fxo_shader_fxo_precise_9498 = v4.xxxx + (-float4(g_softFactor, g_fadeMinDistance, g_fadeMaxDistance, g_fogAdjustBlend).yyyy);
                        r0.z = asuint((fxo_shader_fxo_precise_9498)).z;
                        precise float4 fxo_shader_fxo_precise_9675 = (-float4(g_softFactor, g_fadeMinDistance, g_fadeMaxDistance, g_fogAdjustBlend).yyyy) + float4(g_softFactor, g_fadeMinDistance, g_fadeMaxDistance, g_fogAdjustBlend).zzzz;
                        r0.w = asuint((fxo_shader_fxo_precise_9675)).w;
                        precise float4 fxo_shader_fxo_precise_9926 = saturate(asfloat(r0.zzzz) / asfloat(r0.wwww));
                        r0.z = asuint((fxo_shader_fxo_precise_9926)).z;
                        precise float4 fxo_shader_fxo_precise_10054 = saturate(asfloat(r0.zzzz) + float4(g_alphaFadeAmountFresnel.x, g_alphaFadeAmountFresnel.y, g_alphaFadeAmountFresnel.z, g_alphaFadeAmountFresnel.w).xxxx);
                        r0.z = asuint((fxo_shader_fxo_precise_10054)).z;
                        precise float4 fxo_shader_fxo_precise_10291 = asfloat(r0.zzzz) * v2.wwww;
                        r0.z = asuint((fxo_shader_fxo_precise_10291)).z;
                        precise float4 fxo_shader_fxo_precise_10402 = asfloat(r0.xxxx) * asfloat(r0.zzzz);
                        r0.x = asuint((fxo_shader_fxo_precise_10402)).x;
                        precise float4 fxo_shader_fxo_precise_10522 = asfloat(r0.yyyy) * asfloat(r0.xxxx);
                        r0.x = asuint((fxo_shader_fxo_precise_10522)).x;
                        precise float4 fxo_shader_fxo_precise_10642 = saturate(asfloat(r0.yyyy) * asfloat(r0.xxxx));
                        o0.w = (fxo_shader_fxo_precise_10642).w;
                    }
                }
                else {
                    if (fxo_selection0 == true) {
                        r0.y = asuint((saturate(float4(g_absorption.x, g_absorption.y, g_absorption.z, g_absorption.w).xxxx))).y;
                        precise float4 fxo_shader_fxo_precise_5017 = mad(asfloat(r0.yyyy), (0.6816901f).xxxx, (0.3183099f).xxxx);
                        r0.y = asuint((fxo_shader_fxo_precise_5017)).y;
                        precise float4 fxo_shader_fxo_precise_5147 = saturate(asfloat(r0.xxxx) / asfloat(r0.yyyy));
                        r0.x = asuint((fxo_shader_fxo_precise_5147)).x;
                        r0.x = asuint((log2(asfloat(r0.xxxx)))).x;
                        r1.xyz = asuint((log2(float4(g_tintColor.x, g_tintColor.y, g_tintColor.z, g_tintColor.w).xyzx))).xyz;
                        r0.z = asuint((log2(float4(g_absorption.x, g_absorption.y, g_absorption.z, g_absorption.w).yyyy))).z;
                        precise float4 fxo_shader_fxo_precise_5534 = asfloat(r1.xyzx) / asfloat(r0.zzzz);
                        r1.xyz = asuint((fxo_shader_fxo_precise_5534)).xyz;
                        precise float4 fxo_shader_fxo_precise_5656 = asfloat(r1.xyzx) + float4(1.0f, 1.0f, 1.0f, 0.0f);
                        r1.xyz = asuint((fxo_shader_fxo_precise_5656)).xyz;
                        precise float4 fxo_shader_fxo_precise_5792 = asfloat(r0.xxxx) * asfloat(r1.xyzx);
                        r1.xyz = asuint((fxo_shader_fxo_precise_5792)).xyz;
                        r1.xyz = asuint((exp2(asfloat(r1.xyzx)))).xyz;
                        precise float4 fxo_shader_fxo_precise_5965 = asfloat(r0.yyyy) * asfloat(r1.xyzx);
                        r0.xyz = asuint((fxo_shader_fxo_precise_5965)).xyz;
                        precise float4 fxo_shader_fxo_precise_6087 = asfloat(r0.xyzx) * v2.xyzx;
                        r0.xyz = asuint((fxo_shader_fxo_precise_6087)).xyz;
                        precise float4 fxo_shader_fxo_precise_6200 = mad(float4(g_heatColor.x, g_heatColor.y, g_heatColor.z, g_heatColor.w).xyzx, float4(g_heatIntensity, g_motionVectorScale, asfloat(g_framesU), asfloat(g_framesV)).xxxx, (-asfloat(r0.xyzx)));
                        r1.xyz = asuint((fxo_shader_fxo_precise_6200)).xyz;
                        precise float4 fxo_shader_fxo_precise_6475 = mad(abs(asfloat(r0.wwww)), asfloat(r1.xyzx), asfloat(r0.xyzx));
                        r0.xyz = asuint((fxo_shader_fxo_precise_6475)).xyz;
                        precise float4 fxo_shader_fxo_precise_6624 = asfloat(r0.xyzx) * float4(g_envLumMultipliers.x, g_envLumMultipliers.y, g_envLumMultipliers.z, g_envLumMultipliers.w).xxxx;
                        r1.xyz = asuint((fxo_shader_fxo_precise_6624)).xyz;
                        precise float4 fxo_shader_fxo_precise_6833 = mad(asfloat(r1.xyzx), v3.wwww, v3.xyzx);
                        r2.xyz = asuint((fxo_shader_fxo_precise_6833)).xyz;
                        precise float4 fxo_shader_fxo_precise_6959 = mad((-asfloat(r0.xyzx)), float4(g_envLumMultipliers.x, g_envLumMultipliers.y, g_envLumMultipliers.z, g_envLumMultipliers.w).xxxx, asfloat(r2.xyzx));
                        r0.xyz = asuint((fxo_shader_fxo_precise_6959)).xyz;
                        r0.w = asuint((saturate(float4(g_softFactor, g_fadeMinDistance, g_fadeMaxDistance, g_fogAdjustBlend).wwww))).w;
                        precise float4 fxo_shader_fxo_precise_7309 = (-asfloat(r0.wwww)) + (1.0f).xxxx;
                        r0.w = asuint((fxo_shader_fxo_precise_7309)).w;
                        precise float4 fxo_shader_fxo_precise_7425 = mad(asfloat(r0.wwww), asfloat(r0.xyzx), asfloat(r1.xyzx));
                        r0.xyz = asuint((fxo_shader_fxo_precise_7425)).xyz;
                        precise float4 fxo_shader_fxo_precise_7569 = asfloat(r0.xyzx) * float4(0.47746485f, 0.47746485f, 0.47746485f, 0.0f);
                        o0.xyz = (fxo_shader_fxo_precise_7569).xyz;
                        precise float4 fxo_shader_fxo_precise_7697 = v0.xyxx * float4(g_screen.x, g_screen.y, g_screen.z, g_screen.w).zwzz;
                        r0.xy = asuint((fxo_shader_fxo_precise_7697)).xy;
                        r0.xyzw = asuint((tex2Dlod(g_hierarchicalZMapSampler, float4(asfloat(r0.xyxx).xy, 0.0f, (0.0f).xxxx.x)).xyzw)).xyzw;
                        precise float4 fxo_shader_fxo_precise_7972 = mad(abs(asfloat(r0.xxxx)), float4(g_farNearPlane.x, g_farNearPlane.y, g_farNearPlane.z, g_farNearPlane.w).xxxx, (-v4.xxxx));
                        r0.x = asuint((fxo_shader_fxo_precise_7972)).x;
                        r0.y = asuint((max(float4(g_softFactor, g_fadeMinDistance, g_fadeMaxDistance, g_fogAdjustBlend).xxxx, (1e-04f).xxxx))).y;
                        precise float4 fxo_shader_fxo_precise_8302 = float4(1.0f, 1.0f, 1.0f, 1.0f) / asfloat(r0.yyyy);
                        r0.y = asuint((fxo_shader_fxo_precise_8302)).y;
                        precise float4 fxo_shader_fxo_precise_8434 = saturate(asfloat(r0.yyyy) * asfloat(r0.xxxx));
                        r0.x = asuint((fxo_shader_fxo_precise_8434)).x;
                        precise float4 fxo_shader_fxo_precise_8562 = v4.xxxx + (-float4(g_softFactor, g_fadeMinDistance, g_fadeMaxDistance, g_fogAdjustBlend).yyyy);
                        r0.y = asuint((fxo_shader_fxo_precise_8562)).y;
                        precise float4 fxo_shader_fxo_precise_8739 = (-float4(g_softFactor, g_fadeMinDistance, g_fadeMaxDistance, g_fogAdjustBlend).yyyy) + float4(g_softFactor, g_fadeMinDistance, g_fadeMaxDistance, g_fogAdjustBlend).zzzz;
                        r0.z = asuint((fxo_shader_fxo_precise_8739)).z;
                        precise float4 fxo_shader_fxo_precise_8990 = saturate(asfloat(r0.yyyy) / asfloat(r0.zzzz));
                        r0.y = asuint((fxo_shader_fxo_precise_8990)).y;
                        precise float4 fxo_shader_fxo_precise_9118 = saturate(asfloat(r0.yyyy) + float4(g_alphaFadeAmountFresnel.x, g_alphaFadeAmountFresnel.y, g_alphaFadeAmountFresnel.z, g_alphaFadeAmountFresnel.w).xxxx);
                        r0.y = asuint((fxo_shader_fxo_precise_9118)).y;
                        precise float4 fxo_shader_fxo_precise_9353 = asfloat(r0.yyyy) * v2.wwww;
                        r0.y = asuint((fxo_shader_fxo_precise_9353)).y;
                        precise float4 fxo_shader_fxo_precise_9462 = asfloat(r0.xxxx) * asfloat(r0.yyyy);
                        r0.x = asuint((fxo_shader_fxo_precise_9462)).x;
                        precise float4 fxo_shader_fxo_precise_9580 = mad(asfloat(r0.xxxx), asfloat(r1.wwww), asfloat(r1.wwww));
                        r0.x = asuint((fxo_shader_fxo_precise_9580)).x;
                        precise float4 fxo_shader_fxo_precise_9720 = asfloat(r0.xxxx) + (-1.0f).xxxx;
                        r0.x = asuint((fxo_shader_fxo_precise_9720)).x;
                        precise float4 fxo_shader_fxo_precise_9833 = saturate(asfloat(r0.xxxx) * float4(g_alphaFadeAmountFresnel.x, g_alphaFadeAmountFresnel.y, g_alphaFadeAmountFresnel.z, g_alphaFadeAmountFresnel.w).yyyy);
                        o0.w = (fxo_shader_fxo_precise_9833).w;
                    }
                    else {
                        r0.y = asuint((saturate(float4(g_absorption.x, g_absorption.y, g_absorption.z, g_absorption.w).xxxx))).y;
                        precise float4 fxo_shader_fxo_precise_5017 = mad(asfloat(r0.yyyy), (0.6816901f).xxxx, (0.3183099f).xxxx);
                        r0.y = asuint((fxo_shader_fxo_precise_5017)).y;
                        precise float4 fxo_shader_fxo_precise_5147 = saturate(asfloat(r0.xxxx) / asfloat(r0.yyyy));
                        r0.x = asuint((fxo_shader_fxo_precise_5147)).x;
                        r0.x = asuint((log2(asfloat(r0.xxxx)))).x;
                        r1.xyz = asuint((log2(float4(g_tintColor.x, g_tintColor.y, g_tintColor.z, g_tintColor.w).xyzx))).xyz;
                        r0.z = asuint((log2(float4(g_absorption.x, g_absorption.y, g_absorption.z, g_absorption.w).yyyy))).z;
                        precise float4 fxo_shader_fxo_precise_5534 = asfloat(r1.xyzx) / asfloat(r0.zzzz);
                        r1.xyz = asuint((fxo_shader_fxo_precise_5534)).xyz;
                        precise float4 fxo_shader_fxo_precise_5656 = asfloat(r1.xyzx) + float4(1.0f, 1.0f, 1.0f, 0.0f);
                        r1.xyz = asuint((fxo_shader_fxo_precise_5656)).xyz;
                        precise float4 fxo_shader_fxo_precise_5792 = asfloat(r0.xxxx) * asfloat(r1.xyzx);
                        r1.xyz = asuint((fxo_shader_fxo_precise_5792)).xyz;
                        r1.xyz = asuint((exp2(asfloat(r1.xyzx)))).xyz;
                        precise float4 fxo_shader_fxo_precise_5965 = asfloat(r0.yyyy) * asfloat(r1.xyzx);
                        r0.xyz = asuint((fxo_shader_fxo_precise_5965)).xyz;
                        precise float4 fxo_shader_fxo_precise_6087 = asfloat(r0.xyzx) * v2.xyzx;
                        r0.xyz = asuint((fxo_shader_fxo_precise_6087)).xyz;
                        precise float4 fxo_shader_fxo_precise_6200 = mad(float4(g_heatColor.x, g_heatColor.y, g_heatColor.z, g_heatColor.w).xyzx, float4(g_heatIntensity, g_motionVectorScale, asfloat(g_framesU), asfloat(g_framesV)).xxxx, (-asfloat(r0.xyzx)));
                        r1.xyz = asuint((fxo_shader_fxo_precise_6200)).xyz;
                        precise float4 fxo_shader_fxo_precise_6475 = mad(abs(asfloat(r1.wwww)), asfloat(r1.xyzx), asfloat(r0.xyzx));
                        r0.xyz = asuint((fxo_shader_fxo_precise_6475)).xyz;
                        precise float4 fxo_shader_fxo_precise_6624 = asfloat(r0.xyzx) * float4(g_envLumMultipliers.x, g_envLumMultipliers.y, g_envLumMultipliers.z, g_envLumMultipliers.w).xxxx;
                        r1.xyz = asuint((fxo_shader_fxo_precise_6624)).xyz;
                        precise float4 fxo_shader_fxo_precise_6833 = mad(asfloat(r1.xyzx), v3.wwww, v3.xyzx);
                        r2.xyz = asuint((fxo_shader_fxo_precise_6833)).xyz;
                        precise float4 fxo_shader_fxo_precise_6959 = mad((-asfloat(r0.xyzx)), float4(g_envLumMultipliers.x, g_envLumMultipliers.y, g_envLumMultipliers.z, g_envLumMultipliers.w).xxxx, asfloat(r2.xyzx));
                        r0.xyz = asuint((fxo_shader_fxo_precise_6959)).xyz;
                        r1.w = asuint((saturate(float4(g_softFactor, g_fadeMinDistance, g_fadeMaxDistance, g_fogAdjustBlend).wwww))).w;
                        precise float4 fxo_shader_fxo_precise_7309 = (-asfloat(r1.wwww)) + (1.0f).xxxx;
                        r1.w = asuint((fxo_shader_fxo_precise_7309)).w;
                        precise float4 fxo_shader_fxo_precise_7425 = mad(asfloat(r1.wwww), asfloat(r0.xyzx), asfloat(r1.xyzx));
                        r0.xyz = asuint((fxo_shader_fxo_precise_7425)).xyz;
                        precise float4 fxo_shader_fxo_precise_7569 = asfloat(r0.xyzx) * float4(0.47746485f, 0.47746485f, 0.47746485f, 0.0f);
                        o0.xyz = (fxo_shader_fxo_precise_7569).xyz;
                        precise float4 fxo_shader_fxo_precise_7697 = v0.xyxx * float4(g_screen.x, g_screen.y, g_screen.z, g_screen.w).zwzz;
                        r0.xy = asuint((fxo_shader_fxo_precise_7697)).xy;
                        r1.xyzw = asuint((tex2Dlod(g_hierarchicalZMapSampler, float4(asfloat(r0.xyxx).xy, 0.0f, (0.0f).xxxx.x)).xyzw)).xyzw;
                        precise float4 fxo_shader_fxo_precise_7972 = mad(abs(asfloat(r1.xxxx)), float4(g_farNearPlane.x, g_farNearPlane.y, g_farNearPlane.z, g_farNearPlane.w).xxxx, (-v4.xxxx));
                        r0.x = asuint((fxo_shader_fxo_precise_7972)).x;
                        r0.y = asuint((max(float4(g_softFactor, g_fadeMinDistance, g_fadeMaxDistance, g_fogAdjustBlend).xxxx, (1e-04f).xxxx))).y;
                        precise float4 fxo_shader_fxo_precise_8302 = float4(1.0f, 1.0f, 1.0f, 1.0f) / asfloat(r0.yyyy);
                        r0.y = asuint((fxo_shader_fxo_precise_8302)).y;
                        precise float4 fxo_shader_fxo_precise_8434 = saturate(asfloat(r0.yyyy) * asfloat(r0.xxxx));
                        r0.x = asuint((fxo_shader_fxo_precise_8434)).x;
                        precise float4 fxo_shader_fxo_precise_8562 = v4.xxxx + (-float4(g_softFactor, g_fadeMinDistance, g_fadeMaxDistance, g_fogAdjustBlend).yyyy);
                        r0.y = asuint((fxo_shader_fxo_precise_8562)).y;
                        precise float4 fxo_shader_fxo_precise_8739 = (-float4(g_softFactor, g_fadeMinDistance, g_fadeMaxDistance, g_fogAdjustBlend).yyyy) + float4(g_softFactor, g_fadeMinDistance, g_fadeMaxDistance, g_fogAdjustBlend).zzzz;
                        r0.z = asuint((fxo_shader_fxo_precise_8739)).z;
                        precise float4 fxo_shader_fxo_precise_8990 = saturate(asfloat(r0.yyyy) / asfloat(r0.zzzz));
                        r0.y = asuint((fxo_shader_fxo_precise_8990)).y;
                        precise float4 fxo_shader_fxo_precise_9118 = saturate(asfloat(r0.yyyy) + float4(g_alphaFadeAmountFresnel.x, g_alphaFadeAmountFresnel.y, g_alphaFadeAmountFresnel.z, g_alphaFadeAmountFresnel.w).xxxx);
                        r0.y = asuint((fxo_shader_fxo_precise_9118)).y;
                        precise float4 fxo_shader_fxo_precise_9353 = asfloat(r0.yyyy) * v2.wwww;
                        r0.y = asuint((fxo_shader_fxo_precise_9353)).y;
                        precise float4 fxo_shader_fxo_precise_9462 = asfloat(r0.xxxx) * asfloat(r0.yyyy);
                        r0.x = asuint((fxo_shader_fxo_precise_9462)).x;
                        precise float4 fxo_shader_fxo_precise_9580 = asfloat(r0.wwww) * asfloat(r0.xxxx);
                        r0.x = asuint((fxo_shader_fxo_precise_9580)).x;
                        precise float4 fxo_shader_fxo_precise_9698 = saturate(asfloat(r0.wwww) * asfloat(r0.xxxx));
                        o0.w = (fxo_shader_fxo_precise_9698).w;
                    }
                }
            }
            else {
                if (fxo_selection1 == true) {
                    if (fxo_selection0 == true) {
                        r0.y = asuint((saturate(float4(g_absorption.x, g_absorption.y, g_absorption.z, g_absorption.w).xxxx))).y;
                        precise float4 fxo_shader_fxo_precise_5095 = mad(asfloat(r0.yyyy), (0.6816901f).xxxx, (0.3183099f).xxxx);
                        r0.y = asuint((fxo_shader_fxo_precise_5095)).y;
                        precise float4 fxo_shader_fxo_precise_5225 = saturate(asfloat(r0.xxxx) / asfloat(r0.yyyy));
                        r0.x = asuint((fxo_shader_fxo_precise_5225)).x;
                        r0.x = asuint((log2(asfloat(r0.xxxx)))).x;
                        r1.xyz = asuint((log2(float4(g_tintColor.x, g_tintColor.y, g_tintColor.z, g_tintColor.w).xyzx))).xyz;
                        r1.w = asuint((log2(float4(g_absorption.x, g_absorption.y, g_absorption.z, g_absorption.w).yyyy))).w;
                        precise float4 fxo_shader_fxo_precise_5612 = asfloat(r1.xyzx) / asfloat(r1.wwww);
                        r1.xyz = asuint((fxo_shader_fxo_precise_5612)).xyz;
                        precise float4 fxo_shader_fxo_precise_5734 = asfloat(r1.xyzx) + float4(1.0f, 1.0f, 1.0f, 0.0f);
                        r1.xyz = asuint((fxo_shader_fxo_precise_5734)).xyz;
                        precise float4 fxo_shader_fxo_precise_5870 = asfloat(r0.xxxx) * asfloat(r1.xyzx);
                        r1.xyz = asuint((fxo_shader_fxo_precise_5870)).xyz;
                        r1.xyz = asuint((exp2(asfloat(r1.xyzx)))).xyz;
                        precise float4 fxo_shader_fxo_precise_6043 = asfloat(r0.yyyy) * asfloat(r1.xyzx);
                        r1.xyz = asuint((fxo_shader_fxo_precise_6043)).xyz;
                        precise float4 fxo_shader_fxo_precise_6165 = asfloat(r1.xyzx) * v2.xyzx;
                        r1.xyz = asuint((fxo_shader_fxo_precise_6165)).xyz;
                        precise float4 fxo_shader_fxo_precise_6278 = mad(float4(g_heatColor.x, g_heatColor.y, g_heatColor.z, g_heatColor.w).xyzx, float4(g_heatIntensity, g_motionVectorScale, asfloat(g_framesU), asfloat(g_framesV)).xxxx, (-asfloat(r1.xyzx)));
                        r2.xyz = asuint((fxo_shader_fxo_precise_6278)).xyz;
                        precise float4 fxo_shader_fxo_precise_6553 = (-asfloat(r0.zwzz)) + asfloat(r3.zwzz);
                        r0.xy = asuint((fxo_shader_fxo_precise_6553)).xy;
                        precise float4 fxo_shader_fxo_precise_6676 = mad(v1.zzzz, asfloat(r0.xyxx), asfloat(r0.zwzz));
                        r0.xy = asuint((fxo_shader_fxo_precise_6676)).xy;
                        precise float4 fxo_shader_fxo_precise_6809 = mad(abs(asfloat(r0.xxxx)), asfloat(r2.xxyz), asfloat(r1.xxyz));
                        r0.xzw = asuint((fxo_shader_fxo_precise_6809)).xzw;
                        precise float4 fxo_shader_fxo_precise_6958 = asfloat(r0.xzwx) * float4(g_envLumMultipliers.x, g_envLumMultipliers.y, g_envLumMultipliers.z, g_envLumMultipliers.w).xxxx;
                        r1.xyz = asuint((fxo_shader_fxo_precise_6958)).xyz;
                        precise float4 fxo_shader_fxo_precise_7167 = mad(asfloat(r1.xyzx), v3.wwww, v3.xyzx);
                        r2.xyz = asuint((fxo_shader_fxo_precise_7167)).xyz;
                        precise float4 fxo_shader_fxo_precise_7293 = mad((-asfloat(r0.xxzw)), float4(g_envLumMultipliers.x, g_envLumMultipliers.y, g_envLumMultipliers.z, g_envLumMultipliers.w).xxxx, asfloat(r2.xxyz));
                        r0.xzw = asuint((fxo_shader_fxo_precise_7293)).xzw;
                        r1.w = asuint((saturate(float4(g_softFactor, g_fadeMinDistance, g_fadeMaxDistance, g_fogAdjustBlend).wwww))).w;
                        precise float4 fxo_shader_fxo_precise_7643 = (-asfloat(r1.wwww)) + (1.0f).xxxx;
                        r1.w = asuint((fxo_shader_fxo_precise_7643)).w;
                        precise float4 fxo_shader_fxo_precise_7759 = mad(asfloat(r1.wwww), asfloat(r0.xxzw), asfloat(r1.xxyz));
                        r0.xzw = asuint((fxo_shader_fxo_precise_7759)).xzw;
                        precise float4 fxo_shader_fxo_precise_7903 = asfloat(r0.xzwx) * float4(0.47746485f, 0.47746485f, 0.47746485f, 0.0f);
                        o0.xyz = (fxo_shader_fxo_precise_7903).xyz;
                        precise float4 fxo_shader_fxo_precise_8031 = v0.xxyx * float4(g_screen.x, g_screen.y, g_screen.z, g_screen.w).zzwz;
                        r0.xz = asuint((fxo_shader_fxo_precise_8031)).xz;
                        r1.xyzw = asuint((tex2Dlod(g_hierarchicalZMapSampler, float4(asfloat(r0.xzxx).xy, 0.0f, (0.0f).xxxx.x)).xyzw)).xyzw;
                        precise float4 fxo_shader_fxo_precise_8306 = mad(abs(asfloat(r1.xxxx)), float4(g_farNearPlane.x, g_farNearPlane.y, g_farNearPlane.z, g_farNearPlane.w).xxxx, (-v4.xxxx));
                        r0.x = asuint((fxo_shader_fxo_precise_8306)).x;
                        r0.z = asuint((max(float4(g_softFactor, g_fadeMinDistance, g_fadeMaxDistance, g_fogAdjustBlend).xxxx, (1e-04f).xxxx))).z;
                        precise float4 fxo_shader_fxo_precise_8636 = float4(1.0f, 1.0f, 1.0f, 1.0f) / asfloat(r0.zzzz);
                        r0.z = asuint((fxo_shader_fxo_precise_8636)).z;
                        precise float4 fxo_shader_fxo_precise_8768 = saturate(asfloat(r0.zzzz) * asfloat(r0.xxxx));
                        r0.x = asuint((fxo_shader_fxo_precise_8768)).x;
                        precise float4 fxo_shader_fxo_precise_8896 = v4.xxxx + (-float4(g_softFactor, g_fadeMinDistance, g_fadeMaxDistance, g_fogAdjustBlend).yyyy);
                        r0.z = asuint((fxo_shader_fxo_precise_8896)).z;
                        precise float4 fxo_shader_fxo_precise_9073 = (-float4(g_softFactor, g_fadeMinDistance, g_fadeMaxDistance, g_fogAdjustBlend).yyyy) + float4(g_softFactor, g_fadeMinDistance, g_fadeMaxDistance, g_fogAdjustBlend).zzzz;
                        r0.w = asuint((fxo_shader_fxo_precise_9073)).w;
                        precise float4 fxo_shader_fxo_precise_9324 = saturate(asfloat(r0.zzzz) / asfloat(r0.wwww));
                        r0.z = asuint((fxo_shader_fxo_precise_9324)).z;
                        precise float4 fxo_shader_fxo_precise_9452 = saturate(asfloat(r0.zzzz) + float4(g_alphaFadeAmountFresnel.x, g_alphaFadeAmountFresnel.y, g_alphaFadeAmountFresnel.z, g_alphaFadeAmountFresnel.w).xxxx);
                        r0.z = asuint((fxo_shader_fxo_precise_9452)).z;
                        precise float4 fxo_shader_fxo_precise_9687 = asfloat(r0.zzzz) * v2.wwww;
                        r0.z = asuint((fxo_shader_fxo_precise_9687)).z;
                        precise float4 fxo_shader_fxo_precise_9796 = asfloat(r0.xxxx) * asfloat(r0.zzzz);
                        r0.x = asuint((fxo_shader_fxo_precise_9796)).x;
                        precise float4 fxo_shader_fxo_precise_9914 = mad(asfloat(r0.xxxx), asfloat(r0.yyyy), asfloat(r0.yyyy));
                        r0.x = asuint((fxo_shader_fxo_precise_9914)).x;
                        precise float4 fxo_shader_fxo_precise_10054 = asfloat(r0.xxxx) + (-1.0f).xxxx;
                        r0.x = asuint((fxo_shader_fxo_precise_10054)).x;
                        precise float4 fxo_shader_fxo_precise_10169 = saturate(asfloat(r0.xxxx) * float4(g_alphaFadeAmountFresnel.x, g_alphaFadeAmountFresnel.y, g_alphaFadeAmountFresnel.z, g_alphaFadeAmountFresnel.w).yyyy);
                        o0.w = (fxo_shader_fxo_precise_10169).w;
                    }
                    else {
                        r0.y = asuint((saturate(float4(g_absorption.x, g_absorption.y, g_absorption.z, g_absorption.w).xxxx))).y;
                        precise float4 fxo_shader_fxo_precise_5095 = mad(asfloat(r0.yyyy), (0.6816901f).xxxx, (0.3183099f).xxxx);
                        r0.y = asuint((fxo_shader_fxo_precise_5095)).y;
                        precise float4 fxo_shader_fxo_precise_5225 = saturate(asfloat(r0.xxxx) / asfloat(r0.yyyy));
                        r0.x = asuint((fxo_shader_fxo_precise_5225)).x;
                        r0.x = asuint((log2(asfloat(r0.xxxx)))).x;
                        r1.xyz = asuint((log2(float4(g_tintColor.x, g_tintColor.y, g_tintColor.z, g_tintColor.w).xyzx))).xyz;
                        r1.w = asuint((log2(float4(g_absorption.x, g_absorption.y, g_absorption.z, g_absorption.w).yyyy))).w;
                        precise float4 fxo_shader_fxo_precise_5612 = asfloat(r1.xyzx) / asfloat(r1.wwww);
                        r1.xyz = asuint((fxo_shader_fxo_precise_5612)).xyz;
                        precise float4 fxo_shader_fxo_precise_5734 = asfloat(r1.xyzx) + float4(1.0f, 1.0f, 1.0f, 0.0f);
                        r1.xyz = asuint((fxo_shader_fxo_precise_5734)).xyz;
                        precise float4 fxo_shader_fxo_precise_5870 = asfloat(r0.xxxx) * asfloat(r1.xyzx);
                        r1.xyz = asuint((fxo_shader_fxo_precise_5870)).xyz;
                        r1.xyz = asuint((exp2(asfloat(r1.xyzx)))).xyz;
                        precise float4 fxo_shader_fxo_precise_6043 = asfloat(r0.yyyy) * asfloat(r1.xyzx);
                        r1.xyz = asuint((fxo_shader_fxo_precise_6043)).xyz;
                        precise float4 fxo_shader_fxo_precise_6165 = asfloat(r1.xyzx) * v2.xyzx;
                        r1.xyz = asuint((fxo_shader_fxo_precise_6165)).xyz;
                        precise float4 fxo_shader_fxo_precise_6278 = mad(float4(g_heatColor.x, g_heatColor.y, g_heatColor.z, g_heatColor.w).xyzx, float4(g_heatIntensity, g_motionVectorScale, asfloat(g_framesU), asfloat(g_framesV)).xxxx, (-asfloat(r1.xyzx)));
                        r2.xyz = asuint((fxo_shader_fxo_precise_6278)).xyz;
                        precise float4 fxo_shader_fxo_precise_6553 = (-asfloat(r0.zwzz)) + asfloat(r3.zwzz);
                        r0.xy = asuint((fxo_shader_fxo_precise_6553)).xy;
                        precise float4 fxo_shader_fxo_precise_6676 = mad(v1.zzzz, asfloat(r0.xyxx), asfloat(r0.zwzz));
                        r0.xy = asuint((fxo_shader_fxo_precise_6676)).xy;
                        precise float4 fxo_shader_fxo_precise_6809 = mad(abs(asfloat(r0.xxxx)), asfloat(r2.xxyz), asfloat(r1.xxyz));
                        r0.xzw = asuint((fxo_shader_fxo_precise_6809)).xzw;
                        precise float4 fxo_shader_fxo_precise_6958 = asfloat(r0.xzwx) * float4(g_envLumMultipliers.x, g_envLumMultipliers.y, g_envLumMultipliers.z, g_envLumMultipliers.w).xxxx;
                        r1.xyz = asuint((fxo_shader_fxo_precise_6958)).xyz;
                        precise float4 fxo_shader_fxo_precise_7167 = mad(asfloat(r1.xyzx), v3.wwww, v3.xyzx);
                        r2.xyz = asuint((fxo_shader_fxo_precise_7167)).xyz;
                        precise float4 fxo_shader_fxo_precise_7293 = mad((-asfloat(r0.xxzw)), float4(g_envLumMultipliers.x, g_envLumMultipliers.y, g_envLumMultipliers.z, g_envLumMultipliers.w).xxxx, asfloat(r2.xxyz));
                        r0.xzw = asuint((fxo_shader_fxo_precise_7293)).xzw;
                        r1.w = asuint((saturate(float4(g_softFactor, g_fadeMinDistance, g_fadeMaxDistance, g_fogAdjustBlend).wwww))).w;
                        precise float4 fxo_shader_fxo_precise_7643 = (-asfloat(r1.wwww)) + (1.0f).xxxx;
                        r1.w = asuint((fxo_shader_fxo_precise_7643)).w;
                        precise float4 fxo_shader_fxo_precise_7759 = mad(asfloat(r1.wwww), asfloat(r0.xxzw), asfloat(r1.xxyz));
                        r0.xzw = asuint((fxo_shader_fxo_precise_7759)).xzw;
                        precise float4 fxo_shader_fxo_precise_7903 = asfloat(r0.xzwx) * float4(0.47746485f, 0.47746485f, 0.47746485f, 0.0f);
                        o0.xyz = (fxo_shader_fxo_precise_7903).xyz;
                        precise float4 fxo_shader_fxo_precise_8031 = v0.xxyx * float4(g_screen.x, g_screen.y, g_screen.z, g_screen.w).zzwz;
                        r0.xz = asuint((fxo_shader_fxo_precise_8031)).xz;
                        r1.xyzw = asuint((tex2Dlod(g_hierarchicalZMapSampler, float4(asfloat(r0.xzxx).xy, 0.0f, (0.0f).xxxx.x)).xyzw)).xyzw;
                        precise float4 fxo_shader_fxo_precise_8306 = mad(abs(asfloat(r1.xxxx)), float4(g_farNearPlane.x, g_farNearPlane.y, g_farNearPlane.z, g_farNearPlane.w).xxxx, (-v4.xxxx));
                        r0.x = asuint((fxo_shader_fxo_precise_8306)).x;
                        r0.z = asuint((max(float4(g_softFactor, g_fadeMinDistance, g_fadeMaxDistance, g_fogAdjustBlend).xxxx, (1e-04f).xxxx))).z;
                        precise float4 fxo_shader_fxo_precise_8636 = float4(1.0f, 1.0f, 1.0f, 1.0f) / asfloat(r0.zzzz);
                        r0.z = asuint((fxo_shader_fxo_precise_8636)).z;
                        precise float4 fxo_shader_fxo_precise_8768 = saturate(asfloat(r0.zzzz) * asfloat(r0.xxxx));
                        r0.x = asuint((fxo_shader_fxo_precise_8768)).x;
                        precise float4 fxo_shader_fxo_precise_8896 = v4.xxxx + (-float4(g_softFactor, g_fadeMinDistance, g_fadeMaxDistance, g_fogAdjustBlend).yyyy);
                        r0.z = asuint((fxo_shader_fxo_precise_8896)).z;
                        precise float4 fxo_shader_fxo_precise_9073 = (-float4(g_softFactor, g_fadeMinDistance, g_fadeMaxDistance, g_fogAdjustBlend).yyyy) + float4(g_softFactor, g_fadeMinDistance, g_fadeMaxDistance, g_fogAdjustBlend).zzzz;
                        r0.w = asuint((fxo_shader_fxo_precise_9073)).w;
                        precise float4 fxo_shader_fxo_precise_9324 = saturate(asfloat(r0.zzzz) / asfloat(r0.wwww));
                        r0.z = asuint((fxo_shader_fxo_precise_9324)).z;
                        precise float4 fxo_shader_fxo_precise_9452 = saturate(asfloat(r0.zzzz) + float4(g_alphaFadeAmountFresnel.x, g_alphaFadeAmountFresnel.y, g_alphaFadeAmountFresnel.z, g_alphaFadeAmountFresnel.w).xxxx);
                        r0.z = asuint((fxo_shader_fxo_precise_9452)).z;
                        precise float4 fxo_shader_fxo_precise_9687 = asfloat(r0.zzzz) * v2.wwww;
                        r0.z = asuint((fxo_shader_fxo_precise_9687)).z;
                        precise float4 fxo_shader_fxo_precise_9796 = asfloat(r0.xxxx) * asfloat(r0.zzzz);
                        r0.x = asuint((fxo_shader_fxo_precise_9796)).x;
                        precise float4 fxo_shader_fxo_precise_9914 = asfloat(r0.yyyy) * asfloat(r0.xxxx);
                        r0.x = asuint((fxo_shader_fxo_precise_9914)).x;
                        precise float4 fxo_shader_fxo_precise_10032 = saturate(asfloat(r0.yyyy) * asfloat(r0.xxxx));
                        o0.w = (fxo_shader_fxo_precise_10032).w;
                    }
                }
                else {
                    if (fxo_selection0 == true) {
                        r0.y = asuint((saturate(float4(g_absorption.x, g_absorption.y, g_absorption.z, g_absorption.w).xxxx))).y;
                        precise float4 fxo_shader_fxo_precise_4415 = mad(asfloat(r0.yyyy), (0.6816901f).xxxx, (0.3183099f).xxxx);
                        r0.y = asuint((fxo_shader_fxo_precise_4415)).y;
                        precise float4 fxo_shader_fxo_precise_4545 = saturate(asfloat(r0.xxxx) / asfloat(r0.yyyy));
                        r0.x = asuint((fxo_shader_fxo_precise_4545)).x;
                        r0.x = asuint((log2(asfloat(r0.xxxx)))).x;
                        r1.xyz = asuint((log2(float4(g_tintColor.x, g_tintColor.y, g_tintColor.z, g_tintColor.w).xyzx))).xyz;
                        r0.z = asuint((log2(float4(g_absorption.x, g_absorption.y, g_absorption.z, g_absorption.w).yyyy))).z;
                        precise float4 fxo_shader_fxo_precise_4932 = asfloat(r1.xyzx) / asfloat(r0.zzzz);
                        r1.xyz = asuint((fxo_shader_fxo_precise_4932)).xyz;
                        precise float4 fxo_shader_fxo_precise_5054 = asfloat(r1.xyzx) + float4(1.0f, 1.0f, 1.0f, 0.0f);
                        r1.xyz = asuint((fxo_shader_fxo_precise_5054)).xyz;
                        precise float4 fxo_shader_fxo_precise_5190 = asfloat(r0.xxxx) * asfloat(r1.xyzx);
                        r1.xyz = asuint((fxo_shader_fxo_precise_5190)).xyz;
                        r1.xyz = asuint((exp2(asfloat(r1.xyzx)))).xyz;
                        precise float4 fxo_shader_fxo_precise_5363 = asfloat(r0.yyyy) * asfloat(r1.xyzx);
                        r0.xyz = asuint((fxo_shader_fxo_precise_5363)).xyz;
                        precise float4 fxo_shader_fxo_precise_5485 = asfloat(r0.xyzx) * v2.xyzx;
                        r0.xyz = asuint((fxo_shader_fxo_precise_5485)).xyz;
                        precise float4 fxo_shader_fxo_precise_5598 = mad(float4(g_heatColor.x, g_heatColor.y, g_heatColor.z, g_heatColor.w).xyzx, float4(g_heatIntensity, g_motionVectorScale, asfloat(g_framesU), asfloat(g_framesV)).xxxx, (-asfloat(r0.xyzx)));
                        r1.xyz = asuint((fxo_shader_fxo_precise_5598)).xyz;
                        precise float4 fxo_shader_fxo_precise_5873 = mad(abs(asfloat(r0.wwww)), asfloat(r1.xyzx), asfloat(r0.xyzx));
                        r0.xyz = asuint((fxo_shader_fxo_precise_5873)).xyz;
                        precise float4 fxo_shader_fxo_precise_6022 = asfloat(r0.xyzx) * float4(g_envLumMultipliers.x, g_envLumMultipliers.y, g_envLumMultipliers.z, g_envLumMultipliers.w).xxxx;
                        r1.xyz = asuint((fxo_shader_fxo_precise_6022)).xyz;
                        precise float4 fxo_shader_fxo_precise_6231 = mad(asfloat(r1.xyzx), v3.wwww, v3.xyzx);
                        r2.xyz = asuint((fxo_shader_fxo_precise_6231)).xyz;
                        precise float4 fxo_shader_fxo_precise_6357 = mad((-asfloat(r0.xyzx)), float4(g_envLumMultipliers.x, g_envLumMultipliers.y, g_envLumMultipliers.z, g_envLumMultipliers.w).xxxx, asfloat(r2.xyzx));
                        r0.xyz = asuint((fxo_shader_fxo_precise_6357)).xyz;
                        r0.w = asuint((saturate(float4(g_softFactor, g_fadeMinDistance, g_fadeMaxDistance, g_fogAdjustBlend).wwww))).w;
                        precise float4 fxo_shader_fxo_precise_6707 = (-asfloat(r0.wwww)) + (1.0f).xxxx;
                        r0.w = asuint((fxo_shader_fxo_precise_6707)).w;
                        precise float4 fxo_shader_fxo_precise_6823 = mad(asfloat(r0.wwww), asfloat(r0.xyzx), asfloat(r1.xyzx));
                        r0.xyz = asuint((fxo_shader_fxo_precise_6823)).xyz;
                        precise float4 fxo_shader_fxo_precise_6967 = asfloat(r0.xyzx) * float4(0.47746485f, 0.47746485f, 0.47746485f, 0.0f);
                        o0.xyz = (fxo_shader_fxo_precise_6967).xyz;
                        precise float4 fxo_shader_fxo_precise_7095 = v0.xyxx * float4(g_screen.x, g_screen.y, g_screen.z, g_screen.w).zwzz;
                        r0.xy = asuint((fxo_shader_fxo_precise_7095)).xy;
                        r0.xyzw = asuint((tex2Dlod(g_hierarchicalZMapSampler, float4(asfloat(r0.xyxx).xy, 0.0f, (0.0f).xxxx.x)).xyzw)).xyzw;
                        precise float4 fxo_shader_fxo_precise_7370 = mad(abs(asfloat(r0.xxxx)), float4(g_farNearPlane.x, g_farNearPlane.y, g_farNearPlane.z, g_farNearPlane.w).xxxx, (-v4.xxxx));
                        r0.x = asuint((fxo_shader_fxo_precise_7370)).x;
                        r0.y = asuint((max(float4(g_softFactor, g_fadeMinDistance, g_fadeMaxDistance, g_fogAdjustBlend).xxxx, (1e-04f).xxxx))).y;
                        precise float4 fxo_shader_fxo_precise_7700 = float4(1.0f, 1.0f, 1.0f, 1.0f) / asfloat(r0.yyyy);
                        r0.y = asuint((fxo_shader_fxo_precise_7700)).y;
                        precise float4 fxo_shader_fxo_precise_7832 = saturate(asfloat(r0.yyyy) * asfloat(r0.xxxx));
                        r0.x = asuint((fxo_shader_fxo_precise_7832)).x;
                        precise float4 fxo_shader_fxo_precise_7960 = v4.xxxx + (-float4(g_softFactor, g_fadeMinDistance, g_fadeMaxDistance, g_fogAdjustBlend).yyyy);
                        r0.y = asuint((fxo_shader_fxo_precise_7960)).y;
                        precise float4 fxo_shader_fxo_precise_8137 = (-float4(g_softFactor, g_fadeMinDistance, g_fadeMaxDistance, g_fogAdjustBlend).yyyy) + float4(g_softFactor, g_fadeMinDistance, g_fadeMaxDistance, g_fogAdjustBlend).zzzz;
                        r0.z = asuint((fxo_shader_fxo_precise_8137)).z;
                        precise float4 fxo_shader_fxo_precise_8388 = saturate(asfloat(r0.yyyy) / asfloat(r0.zzzz));
                        r0.y = asuint((fxo_shader_fxo_precise_8388)).y;
                        precise float4 fxo_shader_fxo_precise_8516 = saturate(asfloat(r0.yyyy) + float4(g_alphaFadeAmountFresnel.x, g_alphaFadeAmountFresnel.y, g_alphaFadeAmountFresnel.z, g_alphaFadeAmountFresnel.w).xxxx);
                        r0.y = asuint((fxo_shader_fxo_precise_8516)).y;
                        precise float4 fxo_shader_fxo_precise_8751 = asfloat(r0.yyyy) * v2.wwww;
                        r0.y = asuint((fxo_shader_fxo_precise_8751)).y;
                        precise float4 fxo_shader_fxo_precise_8860 = asfloat(r0.xxxx) * asfloat(r0.yyyy);
                        r0.x = asuint((fxo_shader_fxo_precise_8860)).x;
                        precise float4 fxo_shader_fxo_precise_8978 = mad(asfloat(r0.xxxx), asfloat(r1.wwww), asfloat(r1.wwww));
                        r0.x = asuint((fxo_shader_fxo_precise_8978)).x;
                        precise float4 fxo_shader_fxo_precise_9118 = asfloat(r0.xxxx) + (-1.0f).xxxx;
                        r0.x = asuint((fxo_shader_fxo_precise_9118)).x;
                        precise float4 fxo_shader_fxo_precise_9231 = saturate(asfloat(r0.xxxx) * float4(g_alphaFadeAmountFresnel.x, g_alphaFadeAmountFresnel.y, g_alphaFadeAmountFresnel.z, g_alphaFadeAmountFresnel.w).yyyy);
                        o0.w = (fxo_shader_fxo_precise_9231).w;
                    }
                    else {
                        r0.y = asuint((saturate(float4(g_absorption.x, g_absorption.y, g_absorption.z, g_absorption.w).xxxx))).y;
                        precise float4 fxo_shader_fxo_precise_4415 = mad(asfloat(r0.yyyy), (0.6816901f).xxxx, (0.3183099f).xxxx);
                        r0.y = asuint((fxo_shader_fxo_precise_4415)).y;
                        precise float4 fxo_shader_fxo_precise_4545 = saturate(asfloat(r0.xxxx) / asfloat(r0.yyyy));
                        r0.x = asuint((fxo_shader_fxo_precise_4545)).x;
                        r0.x = asuint((log2(asfloat(r0.xxxx)))).x;
                        r1.xyz = asuint((log2(float4(g_tintColor.x, g_tintColor.y, g_tintColor.z, g_tintColor.w).xyzx))).xyz;
                        r0.z = asuint((log2(float4(g_absorption.x, g_absorption.y, g_absorption.z, g_absorption.w).yyyy))).z;
                        precise float4 fxo_shader_fxo_precise_4932 = asfloat(r1.xyzx) / asfloat(r0.zzzz);
                        r1.xyz = asuint((fxo_shader_fxo_precise_4932)).xyz;
                        precise float4 fxo_shader_fxo_precise_5054 = asfloat(r1.xyzx) + float4(1.0f, 1.0f, 1.0f, 0.0f);
                        r1.xyz = asuint((fxo_shader_fxo_precise_5054)).xyz;
                        precise float4 fxo_shader_fxo_precise_5190 = asfloat(r0.xxxx) * asfloat(r1.xyzx);
                        r1.xyz = asuint((fxo_shader_fxo_precise_5190)).xyz;
                        r1.xyz = asuint((exp2(asfloat(r1.xyzx)))).xyz;
                        precise float4 fxo_shader_fxo_precise_5363 = asfloat(r0.yyyy) * asfloat(r1.xyzx);
                        r0.xyz = asuint((fxo_shader_fxo_precise_5363)).xyz;
                        precise float4 fxo_shader_fxo_precise_5485 = asfloat(r0.xyzx) * v2.xyzx;
                        r0.xyz = asuint((fxo_shader_fxo_precise_5485)).xyz;
                        precise float4 fxo_shader_fxo_precise_5598 = mad(float4(g_heatColor.x, g_heatColor.y, g_heatColor.z, g_heatColor.w).xyzx, float4(g_heatIntensity, g_motionVectorScale, asfloat(g_framesU), asfloat(g_framesV)).xxxx, (-asfloat(r0.xyzx)));
                        r1.xyz = asuint((fxo_shader_fxo_precise_5598)).xyz;
                        precise float4 fxo_shader_fxo_precise_5873 = mad(abs(asfloat(r1.wwww)), asfloat(r1.xyzx), asfloat(r0.xyzx));
                        r0.xyz = asuint((fxo_shader_fxo_precise_5873)).xyz;
                        precise float4 fxo_shader_fxo_precise_6022 = asfloat(r0.xyzx) * float4(g_envLumMultipliers.x, g_envLumMultipliers.y, g_envLumMultipliers.z, g_envLumMultipliers.w).xxxx;
                        r1.xyz = asuint((fxo_shader_fxo_precise_6022)).xyz;
                        precise float4 fxo_shader_fxo_precise_6231 = mad(asfloat(r1.xyzx), v3.wwww, v3.xyzx);
                        r2.xyz = asuint((fxo_shader_fxo_precise_6231)).xyz;
                        precise float4 fxo_shader_fxo_precise_6357 = mad((-asfloat(r0.xyzx)), float4(g_envLumMultipliers.x, g_envLumMultipliers.y, g_envLumMultipliers.z, g_envLumMultipliers.w).xxxx, asfloat(r2.xyzx));
                        r0.xyz = asuint((fxo_shader_fxo_precise_6357)).xyz;
                        r1.w = asuint((saturate(float4(g_softFactor, g_fadeMinDistance, g_fadeMaxDistance, g_fogAdjustBlend).wwww))).w;
                        precise float4 fxo_shader_fxo_precise_6707 = (-asfloat(r1.wwww)) + (1.0f).xxxx;
                        r1.w = asuint((fxo_shader_fxo_precise_6707)).w;
                        precise float4 fxo_shader_fxo_precise_6823 = mad(asfloat(r1.wwww), asfloat(r0.xyzx), asfloat(r1.xyzx));
                        r0.xyz = asuint((fxo_shader_fxo_precise_6823)).xyz;
                        precise float4 fxo_shader_fxo_precise_6967 = asfloat(r0.xyzx) * float4(0.47746485f, 0.47746485f, 0.47746485f, 0.0f);
                        o0.xyz = (fxo_shader_fxo_precise_6967).xyz;
                        precise float4 fxo_shader_fxo_precise_7095 = v0.xyxx * float4(g_screen.x, g_screen.y, g_screen.z, g_screen.w).zwzz;
                        r0.xy = asuint((fxo_shader_fxo_precise_7095)).xy;
                        r1.xyzw = asuint((tex2Dlod(g_hierarchicalZMapSampler, float4(asfloat(r0.xyxx).xy, 0.0f, (0.0f).xxxx.x)).xyzw)).xyzw;
                        precise float4 fxo_shader_fxo_precise_7370 = mad(abs(asfloat(r1.xxxx)), float4(g_farNearPlane.x, g_farNearPlane.y, g_farNearPlane.z, g_farNearPlane.w).xxxx, (-v4.xxxx));
                        r0.x = asuint((fxo_shader_fxo_precise_7370)).x;
                        r0.y = asuint((max(float4(g_softFactor, g_fadeMinDistance, g_fadeMaxDistance, g_fogAdjustBlend).xxxx, (1e-04f).xxxx))).y;
                        precise float4 fxo_shader_fxo_precise_7700 = float4(1.0f, 1.0f, 1.0f, 1.0f) / asfloat(r0.yyyy);
                        r0.y = asuint((fxo_shader_fxo_precise_7700)).y;
                        precise float4 fxo_shader_fxo_precise_7832 = saturate(asfloat(r0.yyyy) * asfloat(r0.xxxx));
                        r0.x = asuint((fxo_shader_fxo_precise_7832)).x;
                        precise float4 fxo_shader_fxo_precise_7960 = v4.xxxx + (-float4(g_softFactor, g_fadeMinDistance, g_fadeMaxDistance, g_fogAdjustBlend).yyyy);
                        r0.y = asuint((fxo_shader_fxo_precise_7960)).y;
                        precise float4 fxo_shader_fxo_precise_8137 = (-float4(g_softFactor, g_fadeMinDistance, g_fadeMaxDistance, g_fogAdjustBlend).yyyy) + float4(g_softFactor, g_fadeMinDistance, g_fadeMaxDistance, g_fogAdjustBlend).zzzz;
                        r0.z = asuint((fxo_shader_fxo_precise_8137)).z;
                        precise float4 fxo_shader_fxo_precise_8388 = saturate(asfloat(r0.yyyy) / asfloat(r0.zzzz));
                        r0.y = asuint((fxo_shader_fxo_precise_8388)).y;
                        precise float4 fxo_shader_fxo_precise_8516 = saturate(asfloat(r0.yyyy) + float4(g_alphaFadeAmountFresnel.x, g_alphaFadeAmountFresnel.y, g_alphaFadeAmountFresnel.z, g_alphaFadeAmountFresnel.w).xxxx);
                        r0.y = asuint((fxo_shader_fxo_precise_8516)).y;
                        precise float4 fxo_shader_fxo_precise_8751 = asfloat(r0.yyyy) * v2.wwww;
                        r0.y = asuint((fxo_shader_fxo_precise_8751)).y;
                        precise float4 fxo_shader_fxo_precise_8860 = asfloat(r0.xxxx) * asfloat(r0.yyyy);
                        r0.x = asuint((fxo_shader_fxo_precise_8860)).x;
                        precise float4 fxo_shader_fxo_precise_8978 = asfloat(r0.wwww) * asfloat(r0.xxxx);
                        r0.x = asuint((fxo_shader_fxo_precise_8978)).x;
                        precise float4 fxo_shader_fxo_precise_9096 = saturate(asfloat(r0.wwww) * asfloat(r0.xxxx));
                        o0.w = (fxo_shader_fxo_precise_9096).w;
                    }
                }
            }
        }
        else {
            if (fxo_selection2 == true) {
                if (fxo_selection1 == true) {
                    if (fxo_selection0 == true) {
                        r0.y = asuint((saturate(float4(g_absorption.x, g_absorption.y, g_absorption.z, g_absorption.w).xxxx))).y;
                        precise float4 fxo_shader_fxo_precise_5697 = mad(asfloat(r0.yyyy), (0.6816901f).xxxx, (0.3183099f).xxxx);
                        r0.y = asuint((fxo_shader_fxo_precise_5697)).y;
                        precise float4 fxo_shader_fxo_precise_5827 = saturate(asfloat(r0.xxxx) / asfloat(r0.yyyy));
                        r0.x = asuint((fxo_shader_fxo_precise_5827)).x;
                        r0.x = asuint((log2(asfloat(r0.xxxx)))).x;
                        r1.xyz = asuint((log2(float4(g_tintColor.x, g_tintColor.y, g_tintColor.z, g_tintColor.w).xyzx))).xyz;
                        r0.z = asuint((log2(float4(g_absorption.x, g_absorption.y, g_absorption.z, g_absorption.w).yyyy))).z;
                        precise float4 fxo_shader_fxo_precise_6214 = asfloat(r1.xyzx) / asfloat(r0.zzzz);
                        r1.xyz = asuint((fxo_shader_fxo_precise_6214)).xyz;
                        precise float4 fxo_shader_fxo_precise_6336 = asfloat(r1.xyzx) + float4(1.0f, 1.0f, 1.0f, 0.0f);
                        r1.xyz = asuint((fxo_shader_fxo_precise_6336)).xyz;
                        precise float4 fxo_shader_fxo_precise_6472 = asfloat(r0.xxxx) * asfloat(r1.xyzx);
                        r1.xyz = asuint((fxo_shader_fxo_precise_6472)).xyz;
                        r1.xyz = asuint((exp2(asfloat(r1.xyzx)))).xyz;
                        precise float4 fxo_shader_fxo_precise_6645 = asfloat(r0.yyyy) * asfloat(r1.xyzx);
                        r0.xyz = asuint((fxo_shader_fxo_precise_6645)).xyz;
                        precise float4 fxo_shader_fxo_precise_6767 = asfloat(r0.xyzx) * v2.xyzx;
                        r0.xyz = asuint((fxo_shader_fxo_precise_6767)).xyz;
                        precise float4 fxo_shader_fxo_precise_6880 = asfloat(r0.xyzx) * float4(g_envLumMultipliers.x, g_envLumMultipliers.y, g_envLumMultipliers.z, g_envLumMultipliers.w).xxxx;
                        r1.xyz = asuint((fxo_shader_fxo_precise_6880)).xyz;
                        precise float4 fxo_shader_fxo_precise_7089 = mad(asfloat(r1.xyzx), v3.wwww, v3.xyzx);
                        r2.xyz = asuint((fxo_shader_fxo_precise_7089)).xyz;
                        precise float4 fxo_shader_fxo_precise_7215 = mad((-asfloat(r0.xyzx)), float4(g_envLumMultipliers.x, g_envLumMultipliers.y, g_envLumMultipliers.z, g_envLumMultipliers.w).xxxx, asfloat(r2.xyzx));
                        r0.xyz = asuint((fxo_shader_fxo_precise_7215)).xyz;
                        r1.w = asuint((saturate(float4(g_softFactor, g_fadeMinDistance, g_fadeMaxDistance, g_fogAdjustBlend).wwww))).w;
                        precise float4 fxo_shader_fxo_precise_7565 = (-asfloat(r1.wwww)) + (1.0f).xxxx;
                        r1.w = asuint((fxo_shader_fxo_precise_7565)).w;
                        precise float4 fxo_shader_fxo_precise_7681 = mad(asfloat(r1.wwww), asfloat(r0.xyzx), asfloat(r1.xyzx));
                        r0.xyz = asuint((fxo_shader_fxo_precise_7681)).xyz;
                        precise float4 fxo_shader_fxo_precise_7825 = asfloat(r0.xyzx) * float4(0.47746485f, 0.47746485f, 0.47746485f, 0.0f);
                        o0.xyz = (fxo_shader_fxo_precise_7825).xyz;
                        precise float4 fxo_shader_fxo_precise_7953 = (-asfloat(r0.wwww)) + asfloat(r3.wwww);
                        r0.x = asuint((fxo_shader_fxo_precise_7953)).x;
                        precise float4 fxo_shader_fxo_precise_8074 = mad(v1.zzzz, asfloat(r0.xxxx), asfloat(r0.wwww));
                        r0.x = asuint((fxo_shader_fxo_precise_8074)).x;
                        precise float4 fxo_shader_fxo_precise_8205 = v0.xxyx * float4(g_screen.x, g_screen.y, g_screen.z, g_screen.w).zzwz;
                        r0.yz = asuint((fxo_shader_fxo_precise_8205)).yz;
                        r1.xyzw = asuint((tex2Dlod(g_hierarchicalZMapSampler, float4(asfloat(r0.yzyy).xy, 0.0f, (0.0f).xxxx.x)).xyzw)).xyzw;
                        precise float4 fxo_shader_fxo_precise_8480 = mad(abs(asfloat(r1.xxxx)), float4(g_farNearPlane.x, g_farNearPlane.y, g_farNearPlane.z, g_farNearPlane.w).xxxx, (-v4.xxxx));
                        r0.y = asuint((fxo_shader_fxo_precise_8480)).y;
                        r0.z = asuint((max(float4(g_softFactor, g_fadeMinDistance, g_fadeMaxDistance, g_fogAdjustBlend).xxxx, (1e-04f).xxxx))).z;
                        precise float4 fxo_shader_fxo_precise_8810 = float4(1.0f, 1.0f, 1.0f, 1.0f) / asfloat(r0.zzzz);
                        r0.z = asuint((fxo_shader_fxo_precise_8810)).z;
                        precise float4 fxo_shader_fxo_precise_8942 = saturate(asfloat(r0.zzzz) * asfloat(r0.yyyy));
                        r0.y = asuint((fxo_shader_fxo_precise_8942)).y;
                        precise float4 fxo_shader_fxo_precise_9070 = v4.xxxx + (-float4(g_softFactor, g_fadeMinDistance, g_fadeMaxDistance, g_fogAdjustBlend).yyyy);
                        r0.z = asuint((fxo_shader_fxo_precise_9070)).z;
                        precise float4 fxo_shader_fxo_precise_9247 = (-float4(g_softFactor, g_fadeMinDistance, g_fadeMaxDistance, g_fogAdjustBlend).yyyy) + float4(g_softFactor, g_fadeMinDistance, g_fadeMaxDistance, g_fogAdjustBlend).zzzz;
                        r0.w = asuint((fxo_shader_fxo_precise_9247)).w;
                        precise float4 fxo_shader_fxo_precise_9498 = saturate(asfloat(r0.zzzz) / asfloat(r0.wwww));
                        r0.z = asuint((fxo_shader_fxo_precise_9498)).z;
                        precise float4 fxo_shader_fxo_precise_9626 = saturate(asfloat(r0.zzzz) + float4(g_alphaFadeAmountFresnel.x, g_alphaFadeAmountFresnel.y, g_alphaFadeAmountFresnel.z, g_alphaFadeAmountFresnel.w).xxxx);
                        r0.z = asuint((fxo_shader_fxo_precise_9626)).z;
                        precise float4 fxo_shader_fxo_precise_9861 = asfloat(r0.zzzz) * v2.wwww;
                        r0.z = asuint((fxo_shader_fxo_precise_9861)).z;
                        precise float4 fxo_shader_fxo_precise_9970 = asfloat(r0.yyyy) * asfloat(r0.zzzz);
                        r0.y = asuint((fxo_shader_fxo_precise_9970)).y;
                        precise float4 fxo_shader_fxo_precise_10088 = mad(asfloat(r0.yyyy), asfloat(r0.xxxx), asfloat(r0.xxxx));
                        r0.x = asuint((fxo_shader_fxo_precise_10088)).x;
                        precise float4 fxo_shader_fxo_precise_10230 = asfloat(r0.xxxx) + (-1.0f).xxxx;
                        r0.x = asuint((fxo_shader_fxo_precise_10230)).x;
                        precise float4 fxo_shader_fxo_precise_10345 = saturate(asfloat(r0.xxxx) * float4(g_alphaFadeAmountFresnel.x, g_alphaFadeAmountFresnel.y, g_alphaFadeAmountFresnel.z, g_alphaFadeAmountFresnel.w).yyyy);
                        o0.w = (fxo_shader_fxo_precise_10345).w;
                    }
                    else {
                        r0.y = asuint((saturate(float4(g_absorption.x, g_absorption.y, g_absorption.z, g_absorption.w).xxxx))).y;
                        precise float4 fxo_shader_fxo_precise_5697 = mad(asfloat(r0.yyyy), (0.6816901f).xxxx, (0.3183099f).xxxx);
                        r0.y = asuint((fxo_shader_fxo_precise_5697)).y;
                        precise float4 fxo_shader_fxo_precise_5827 = saturate(asfloat(r0.xxxx) / asfloat(r0.yyyy));
                        r0.x = asuint((fxo_shader_fxo_precise_5827)).x;
                        r0.x = asuint((log2(asfloat(r0.xxxx)))).x;
                        r1.xyz = asuint((log2(float4(g_tintColor.x, g_tintColor.y, g_tintColor.z, g_tintColor.w).xyzx))).xyz;
                        r0.z = asuint((log2(float4(g_absorption.x, g_absorption.y, g_absorption.z, g_absorption.w).yyyy))).z;
                        precise float4 fxo_shader_fxo_precise_6214 = asfloat(r1.xyzx) / asfloat(r0.zzzz);
                        r1.xyz = asuint((fxo_shader_fxo_precise_6214)).xyz;
                        precise float4 fxo_shader_fxo_precise_6336 = asfloat(r1.xyzx) + float4(1.0f, 1.0f, 1.0f, 0.0f);
                        r1.xyz = asuint((fxo_shader_fxo_precise_6336)).xyz;
                        precise float4 fxo_shader_fxo_precise_6472 = asfloat(r0.xxxx) * asfloat(r1.xyzx);
                        r1.xyz = asuint((fxo_shader_fxo_precise_6472)).xyz;
                        r1.xyz = asuint((exp2(asfloat(r1.xyzx)))).xyz;
                        precise float4 fxo_shader_fxo_precise_6645 = asfloat(r0.yyyy) * asfloat(r1.xyzx);
                        r0.xyz = asuint((fxo_shader_fxo_precise_6645)).xyz;
                        precise float4 fxo_shader_fxo_precise_6767 = asfloat(r0.xyzx) * v2.xyzx;
                        r0.xyz = asuint((fxo_shader_fxo_precise_6767)).xyz;
                        precise float4 fxo_shader_fxo_precise_6880 = asfloat(r0.xyzx) * float4(g_envLumMultipliers.x, g_envLumMultipliers.y, g_envLumMultipliers.z, g_envLumMultipliers.w).xxxx;
                        r1.xyz = asuint((fxo_shader_fxo_precise_6880)).xyz;
                        precise float4 fxo_shader_fxo_precise_7089 = mad(asfloat(r1.xyzx), v3.wwww, v3.xyzx);
                        r2.xyz = asuint((fxo_shader_fxo_precise_7089)).xyz;
                        precise float4 fxo_shader_fxo_precise_7215 = mad((-asfloat(r0.xyzx)), float4(g_envLumMultipliers.x, g_envLumMultipliers.y, g_envLumMultipliers.z, g_envLumMultipliers.w).xxxx, asfloat(r2.xyzx));
                        r0.xyz = asuint((fxo_shader_fxo_precise_7215)).xyz;
                        r1.w = asuint((saturate(float4(g_softFactor, g_fadeMinDistance, g_fadeMaxDistance, g_fogAdjustBlend).wwww))).w;
                        precise float4 fxo_shader_fxo_precise_7565 = (-asfloat(r1.wwww)) + (1.0f).xxxx;
                        r1.w = asuint((fxo_shader_fxo_precise_7565)).w;
                        precise float4 fxo_shader_fxo_precise_7681 = mad(asfloat(r1.wwww), asfloat(r0.xyzx), asfloat(r1.xyzx));
                        r0.xyz = asuint((fxo_shader_fxo_precise_7681)).xyz;
                        precise float4 fxo_shader_fxo_precise_7825 = asfloat(r0.xyzx) * float4(0.47746485f, 0.47746485f, 0.47746485f, 0.0f);
                        o0.xyz = (fxo_shader_fxo_precise_7825).xyz;
                        precise float4 fxo_shader_fxo_precise_7953 = (-asfloat(r0.wwww)) + asfloat(r3.wwww);
                        r0.x = asuint((fxo_shader_fxo_precise_7953)).x;
                        precise float4 fxo_shader_fxo_precise_8074 = mad(v1.zzzz, asfloat(r0.xxxx), asfloat(r0.wwww));
                        r0.x = asuint((fxo_shader_fxo_precise_8074)).x;
                        precise float4 fxo_shader_fxo_precise_8205 = v0.xxyx * float4(g_screen.x, g_screen.y, g_screen.z, g_screen.w).zzwz;
                        r0.yz = asuint((fxo_shader_fxo_precise_8205)).yz;
                        r1.xyzw = asuint((tex2Dlod(g_hierarchicalZMapSampler, float4(asfloat(r0.yzyy).xy, 0.0f, (0.0f).xxxx.x)).xyzw)).xyzw;
                        precise float4 fxo_shader_fxo_precise_8480 = mad(abs(asfloat(r1.xxxx)), float4(g_farNearPlane.x, g_farNearPlane.y, g_farNearPlane.z, g_farNearPlane.w).xxxx, (-v4.xxxx));
                        r0.y = asuint((fxo_shader_fxo_precise_8480)).y;
                        r0.z = asuint((max(float4(g_softFactor, g_fadeMinDistance, g_fadeMaxDistance, g_fogAdjustBlend).xxxx, (1e-04f).xxxx))).z;
                        precise float4 fxo_shader_fxo_precise_8810 = float4(1.0f, 1.0f, 1.0f, 1.0f) / asfloat(r0.zzzz);
                        r0.z = asuint((fxo_shader_fxo_precise_8810)).z;
                        precise float4 fxo_shader_fxo_precise_8942 = saturate(asfloat(r0.zzzz) * asfloat(r0.yyyy));
                        r0.y = asuint((fxo_shader_fxo_precise_8942)).y;
                        precise float4 fxo_shader_fxo_precise_9070 = v4.xxxx + (-float4(g_softFactor, g_fadeMinDistance, g_fadeMaxDistance, g_fogAdjustBlend).yyyy);
                        r0.z = asuint((fxo_shader_fxo_precise_9070)).z;
                        precise float4 fxo_shader_fxo_precise_9247 = (-float4(g_softFactor, g_fadeMinDistance, g_fadeMaxDistance, g_fogAdjustBlend).yyyy) + float4(g_softFactor, g_fadeMinDistance, g_fadeMaxDistance, g_fogAdjustBlend).zzzz;
                        r0.w = asuint((fxo_shader_fxo_precise_9247)).w;
                        precise float4 fxo_shader_fxo_precise_9498 = saturate(asfloat(r0.zzzz) / asfloat(r0.wwww));
                        r0.z = asuint((fxo_shader_fxo_precise_9498)).z;
                        precise float4 fxo_shader_fxo_precise_9626 = saturate(asfloat(r0.zzzz) + float4(g_alphaFadeAmountFresnel.x, g_alphaFadeAmountFresnel.y, g_alphaFadeAmountFresnel.z, g_alphaFadeAmountFresnel.w).xxxx);
                        r0.z = asuint((fxo_shader_fxo_precise_9626)).z;
                        precise float4 fxo_shader_fxo_precise_9861 = asfloat(r0.zzzz) * v2.wwww;
                        r0.z = asuint((fxo_shader_fxo_precise_9861)).z;
                        precise float4 fxo_shader_fxo_precise_9970 = asfloat(r0.yyyy) * asfloat(r0.zzzz);
                        r0.y = asuint((fxo_shader_fxo_precise_9970)).y;
                        precise float4 fxo_shader_fxo_precise_10088 = asfloat(r0.xxxx) * asfloat(r0.yyyy);
                        r0.y = asuint((fxo_shader_fxo_precise_10088)).y;
                        precise float4 fxo_shader_fxo_precise_10208 = saturate(asfloat(r0.xxxx) * asfloat(r0.yyyy));
                        o0.w = (fxo_shader_fxo_precise_10208).w;
                    }
                }
                else {
                    if (fxo_selection0 == true) {
                        r0.y = asuint((saturate(float4(g_absorption.x, g_absorption.y, g_absorption.z, g_absorption.w).xxxx))).y;
                        precise float4 fxo_shader_fxo_precise_5013 = mad(asfloat(r0.yyyy), (0.6816901f).xxxx, (0.3183099f).xxxx);
                        r0.y = asuint((fxo_shader_fxo_precise_5013)).y;
                        precise float4 fxo_shader_fxo_precise_5143 = saturate(asfloat(r0.xxxx) / asfloat(r0.yyyy));
                        r0.x = asuint((fxo_shader_fxo_precise_5143)).x;
                        r0.x = asuint((log2(asfloat(r0.xxxx)))).x;
                        r1.xyz = asuint((log2(float4(g_tintColor.x, g_tintColor.y, g_tintColor.z, g_tintColor.w).xyzx))).xyz;
                        r0.z = asuint((log2(float4(g_absorption.x, g_absorption.y, g_absorption.z, g_absorption.w).yyyy))).z;
                        precise float4 fxo_shader_fxo_precise_5530 = asfloat(r1.xyzx) / asfloat(r0.zzzz);
                        r1.xyz = asuint((fxo_shader_fxo_precise_5530)).xyz;
                        precise float4 fxo_shader_fxo_precise_5652 = asfloat(r1.xyzx) + float4(1.0f, 1.0f, 1.0f, 0.0f);
                        r1.xyz = asuint((fxo_shader_fxo_precise_5652)).xyz;
                        precise float4 fxo_shader_fxo_precise_5788 = asfloat(r0.xxxx) * asfloat(r1.xyzx);
                        r1.xyz = asuint((fxo_shader_fxo_precise_5788)).xyz;
                        r1.xyz = asuint((exp2(asfloat(r1.xyzx)))).xyz;
                        precise float4 fxo_shader_fxo_precise_5961 = asfloat(r0.yyyy) * asfloat(r1.xyzx);
                        r0.xyz = asuint((fxo_shader_fxo_precise_5961)).xyz;
                        precise float4 fxo_shader_fxo_precise_6083 = asfloat(r0.xyzx) * v2.xyzx;
                        r0.xyz = asuint((fxo_shader_fxo_precise_6083)).xyz;
                        precise float4 fxo_shader_fxo_precise_6196 = asfloat(r0.xyzx) * float4(g_envLumMultipliers.x, g_envLumMultipliers.y, g_envLumMultipliers.z, g_envLumMultipliers.w).xxxx;
                        r1.xyz = asuint((fxo_shader_fxo_precise_6196)).xyz;
                        precise float4 fxo_shader_fxo_precise_6405 = mad(asfloat(r1.xyzx), v3.wwww, v3.xyzx);
                        r2.xyz = asuint((fxo_shader_fxo_precise_6405)).xyz;
                        precise float4 fxo_shader_fxo_precise_6531 = mad((-asfloat(r0.xyzx)), float4(g_envLumMultipliers.x, g_envLumMultipliers.y, g_envLumMultipliers.z, g_envLumMultipliers.w).xxxx, asfloat(r2.xyzx));
                        r0.xyz = asuint((fxo_shader_fxo_precise_6531)).xyz;
                        r1.w = asuint((saturate(float4(g_softFactor, g_fadeMinDistance, g_fadeMaxDistance, g_fogAdjustBlend).wwww))).w;
                        precise float4 fxo_shader_fxo_precise_6881 = (-asfloat(r1.wwww)) + (1.0f).xxxx;
                        r1.w = asuint((fxo_shader_fxo_precise_6881)).w;
                        precise float4 fxo_shader_fxo_precise_6997 = mad(asfloat(r1.wwww), asfloat(r0.xyzx), asfloat(r1.xyzx));
                        r0.xyz = asuint((fxo_shader_fxo_precise_6997)).xyz;
                        precise float4 fxo_shader_fxo_precise_7141 = asfloat(r0.xyzx) * float4(0.47746485f, 0.47746485f, 0.47746485f, 0.0f);
                        o0.xyz = (fxo_shader_fxo_precise_7141).xyz;
                        precise float4 fxo_shader_fxo_precise_7269 = v0.xyxx * float4(g_screen.x, g_screen.y, g_screen.z, g_screen.w).zwzz;
                        r0.xy = asuint((fxo_shader_fxo_precise_7269)).xy;
                        r1.xyzw = asuint((tex2Dlod(g_hierarchicalZMapSampler, float4(asfloat(r0.xyxx).xy, 0.0f, (0.0f).xxxx.x)).xyzw)).xyzw;
                        precise float4 fxo_shader_fxo_precise_7544 = mad(abs(asfloat(r1.xxxx)), float4(g_farNearPlane.x, g_farNearPlane.y, g_farNearPlane.z, g_farNearPlane.w).xxxx, (-v4.xxxx));
                        r0.x = asuint((fxo_shader_fxo_precise_7544)).x;
                        r0.y = asuint((max(float4(g_softFactor, g_fadeMinDistance, g_fadeMaxDistance, g_fogAdjustBlend).xxxx, (1e-04f).xxxx))).y;
                        precise float4 fxo_shader_fxo_precise_7874 = float4(1.0f, 1.0f, 1.0f, 1.0f) / asfloat(r0.yyyy);
                        r0.y = asuint((fxo_shader_fxo_precise_7874)).y;
                        precise float4 fxo_shader_fxo_precise_8006 = saturate(asfloat(r0.yyyy) * asfloat(r0.xxxx));
                        r0.x = asuint((fxo_shader_fxo_precise_8006)).x;
                        precise float4 fxo_shader_fxo_precise_8134 = v4.xxxx + (-float4(g_softFactor, g_fadeMinDistance, g_fadeMaxDistance, g_fogAdjustBlend).yyyy);
                        r0.y = asuint((fxo_shader_fxo_precise_8134)).y;
                        precise float4 fxo_shader_fxo_precise_8311 = (-float4(g_softFactor, g_fadeMinDistance, g_fadeMaxDistance, g_fogAdjustBlend).yyyy) + float4(g_softFactor, g_fadeMinDistance, g_fadeMaxDistance, g_fogAdjustBlend).zzzz;
                        r0.z = asuint((fxo_shader_fxo_precise_8311)).z;
                        precise float4 fxo_shader_fxo_precise_8562 = saturate(asfloat(r0.yyyy) / asfloat(r0.zzzz));
                        r0.y = asuint((fxo_shader_fxo_precise_8562)).y;
                        precise float4 fxo_shader_fxo_precise_8690 = saturate(asfloat(r0.yyyy) + float4(g_alphaFadeAmountFresnel.x, g_alphaFadeAmountFresnel.y, g_alphaFadeAmountFresnel.z, g_alphaFadeAmountFresnel.w).xxxx);
                        r0.y = asuint((fxo_shader_fxo_precise_8690)).y;
                        precise float4 fxo_shader_fxo_precise_8925 = asfloat(r0.yyyy) * v2.wwww;
                        r0.y = asuint((fxo_shader_fxo_precise_8925)).y;
                        precise float4 fxo_shader_fxo_precise_9034 = asfloat(r0.xxxx) * asfloat(r0.yyyy);
                        r0.x = asuint((fxo_shader_fxo_precise_9034)).x;
                        precise float4 fxo_shader_fxo_precise_9152 = mad(asfloat(r0.xxxx), asfloat(r0.wwww), asfloat(r0.wwww));
                        r0.x = asuint((fxo_shader_fxo_precise_9152)).x;
                        precise float4 fxo_shader_fxo_precise_9292 = asfloat(r0.xxxx) + (-1.0f).xxxx;
                        r0.x = asuint((fxo_shader_fxo_precise_9292)).x;
                        precise float4 fxo_shader_fxo_precise_9405 = saturate(asfloat(r0.xxxx) * float4(g_alphaFadeAmountFresnel.x, g_alphaFadeAmountFresnel.y, g_alphaFadeAmountFresnel.z, g_alphaFadeAmountFresnel.w).yyyy);
                        o0.w = (fxo_shader_fxo_precise_9405).w;
                    }
                    else {
                        r0.y = asuint((saturate(float4(g_absorption.x, g_absorption.y, g_absorption.z, g_absorption.w).xxxx))).y;
                        precise float4 fxo_shader_fxo_precise_5013 = mad(asfloat(r0.yyyy), (0.6816901f).xxxx, (0.3183099f).xxxx);
                        r0.y = asuint((fxo_shader_fxo_precise_5013)).y;
                        precise float4 fxo_shader_fxo_precise_5143 = saturate(asfloat(r0.xxxx) / asfloat(r0.yyyy));
                        r0.x = asuint((fxo_shader_fxo_precise_5143)).x;
                        r0.x = asuint((log2(asfloat(r0.xxxx)))).x;
                        r1.xyz = asuint((log2(float4(g_tintColor.x, g_tintColor.y, g_tintColor.z, g_tintColor.w).xyzx))).xyz;
                        r0.z = asuint((log2(float4(g_absorption.x, g_absorption.y, g_absorption.z, g_absorption.w).yyyy))).z;
                        precise float4 fxo_shader_fxo_precise_5530 = asfloat(r1.xyzx) / asfloat(r0.zzzz);
                        r1.xyz = asuint((fxo_shader_fxo_precise_5530)).xyz;
                        precise float4 fxo_shader_fxo_precise_5652 = asfloat(r1.xyzx) + float4(1.0f, 1.0f, 1.0f, 0.0f);
                        r1.xyz = asuint((fxo_shader_fxo_precise_5652)).xyz;
                        precise float4 fxo_shader_fxo_precise_5788 = asfloat(r0.xxxx) * asfloat(r1.xyzx);
                        r1.xyz = asuint((fxo_shader_fxo_precise_5788)).xyz;
                        r1.xyz = asuint((exp2(asfloat(r1.xyzx)))).xyz;
                        precise float4 fxo_shader_fxo_precise_5961 = asfloat(r0.yyyy) * asfloat(r1.xyzx);
                        r0.xyz = asuint((fxo_shader_fxo_precise_5961)).xyz;
                        precise float4 fxo_shader_fxo_precise_6083 = asfloat(r0.xyzx) * v2.xyzx;
                        r0.xyz = asuint((fxo_shader_fxo_precise_6083)).xyz;
                        precise float4 fxo_shader_fxo_precise_6196 = asfloat(r0.xyzx) * float4(g_envLumMultipliers.x, g_envLumMultipliers.y, g_envLumMultipliers.z, g_envLumMultipliers.w).xxxx;
                        r1.xyz = asuint((fxo_shader_fxo_precise_6196)).xyz;
                        precise float4 fxo_shader_fxo_precise_6405 = mad(asfloat(r1.xyzx), v3.wwww, v3.xyzx);
                        r2.xyz = asuint((fxo_shader_fxo_precise_6405)).xyz;
                        precise float4 fxo_shader_fxo_precise_6531 = mad((-asfloat(r0.xyzx)), float4(g_envLumMultipliers.x, g_envLumMultipliers.y, g_envLumMultipliers.z, g_envLumMultipliers.w).xxxx, asfloat(r2.xyzx));
                        r0.xyz = asuint((fxo_shader_fxo_precise_6531)).xyz;
                        r1.w = asuint((saturate(float4(g_softFactor, g_fadeMinDistance, g_fadeMaxDistance, g_fogAdjustBlend).wwww))).w;
                        precise float4 fxo_shader_fxo_precise_6881 = (-asfloat(r1.wwww)) + (1.0f).xxxx;
                        r1.w = asuint((fxo_shader_fxo_precise_6881)).w;
                        precise float4 fxo_shader_fxo_precise_6997 = mad(asfloat(r1.wwww), asfloat(r0.xyzx), asfloat(r1.xyzx));
                        r0.xyz = asuint((fxo_shader_fxo_precise_6997)).xyz;
                        precise float4 fxo_shader_fxo_precise_7141 = asfloat(r0.xyzx) * float4(0.47746485f, 0.47746485f, 0.47746485f, 0.0f);
                        o0.xyz = (fxo_shader_fxo_precise_7141).xyz;
                        precise float4 fxo_shader_fxo_precise_7269 = v0.xyxx * float4(g_screen.x, g_screen.y, g_screen.z, g_screen.w).zwzz;
                        r0.xy = asuint((fxo_shader_fxo_precise_7269)).xy;
                        r1.xyzw = asuint((tex2Dlod(g_hierarchicalZMapSampler, float4(asfloat(r0.xyxx).xy, 0.0f, (0.0f).xxxx.x)).xyzw)).xyzw;
                        precise float4 fxo_shader_fxo_precise_7544 = mad(abs(asfloat(r1.xxxx)), float4(g_farNearPlane.x, g_farNearPlane.y, g_farNearPlane.z, g_farNearPlane.w).xxxx, (-v4.xxxx));
                        r0.x = asuint((fxo_shader_fxo_precise_7544)).x;
                        r0.y = asuint((max(float4(g_softFactor, g_fadeMinDistance, g_fadeMaxDistance, g_fogAdjustBlend).xxxx, (1e-04f).xxxx))).y;
                        precise float4 fxo_shader_fxo_precise_7874 = float4(1.0f, 1.0f, 1.0f, 1.0f) / asfloat(r0.yyyy);
                        r0.y = asuint((fxo_shader_fxo_precise_7874)).y;
                        precise float4 fxo_shader_fxo_precise_8006 = saturate(asfloat(r0.yyyy) * asfloat(r0.xxxx));
                        r0.x = asuint((fxo_shader_fxo_precise_8006)).x;
                        precise float4 fxo_shader_fxo_precise_8134 = v4.xxxx + (-float4(g_softFactor, g_fadeMinDistance, g_fadeMaxDistance, g_fogAdjustBlend).yyyy);
                        r0.y = asuint((fxo_shader_fxo_precise_8134)).y;
                        precise float4 fxo_shader_fxo_precise_8311 = (-float4(g_softFactor, g_fadeMinDistance, g_fadeMaxDistance, g_fogAdjustBlend).yyyy) + float4(g_softFactor, g_fadeMinDistance, g_fadeMaxDistance, g_fogAdjustBlend).zzzz;
                        r0.z = asuint((fxo_shader_fxo_precise_8311)).z;
                        precise float4 fxo_shader_fxo_precise_8562 = saturate(asfloat(r0.yyyy) / asfloat(r0.zzzz));
                        r0.y = asuint((fxo_shader_fxo_precise_8562)).y;
                        precise float4 fxo_shader_fxo_precise_8690 = saturate(asfloat(r0.yyyy) + float4(g_alphaFadeAmountFresnel.x, g_alphaFadeAmountFresnel.y, g_alphaFadeAmountFresnel.z, g_alphaFadeAmountFresnel.w).xxxx);
                        r0.y = asuint((fxo_shader_fxo_precise_8690)).y;
                        precise float4 fxo_shader_fxo_precise_8925 = asfloat(r0.yyyy) * v2.wwww;
                        r0.y = asuint((fxo_shader_fxo_precise_8925)).y;
                        precise float4 fxo_shader_fxo_precise_9034 = asfloat(r0.xxxx) * asfloat(r0.yyyy);
                        r0.x = asuint((fxo_shader_fxo_precise_9034)).x;
                        precise float4 fxo_shader_fxo_precise_9152 = asfloat(r0.wwww) * asfloat(r0.xxxx);
                        r0.x = asuint((fxo_shader_fxo_precise_9152)).x;
                        precise float4 fxo_shader_fxo_precise_9270 = saturate(asfloat(r0.wwww) * asfloat(r0.xxxx));
                        o0.w = (fxo_shader_fxo_precise_9270).w;
                    }
                }
            }
            else {
                if (fxo_selection1 == true) {
                    if (fxo_selection0 == true) {
                        precise float4 fxo_shader_fxo_precise_6613 = mad((-asfloat(r0.xyzx)), float4(g_envLumMultipliers.x, g_envLumMultipliers.y, g_envLumMultipliers.z, g_envLumMultipliers.w).xxxx, asfloat(r2.xyzx));
                        r0.xyz = asuint((fxo_shader_fxo_precise_6613)).xyz;
                        r1.w = asuint((saturate(float4(g_softFactor, g_fadeMinDistance, g_fadeMaxDistance, g_fogAdjustBlend).wwww))).w;
                        precise float4 fxo_shader_fxo_precise_6963 = (-asfloat(r1.wwww)) + (1.0f).xxxx;
                        r1.w = asuint((fxo_shader_fxo_precise_6963)).w;
                        precise float4 fxo_shader_fxo_precise_7079 = mad(asfloat(r1.wwww), asfloat(r0.xyzx), asfloat(r1.xyzx));
                        r0.xyz = asuint((fxo_shader_fxo_precise_7079)).xyz;
                        precise float4 fxo_shader_fxo_precise_7223 = asfloat(r0.xyzx) * float4(0.47746485f, 0.47746485f, 0.47746485f, 0.0f);
                        o0.xyz = (fxo_shader_fxo_precise_7223).xyz;
                        precise float4 fxo_shader_fxo_precise_7351 = (-asfloat(r0.wwww)) + asfloat(r3.wwww);
                        r0.x = asuint((fxo_shader_fxo_precise_7351)).x;
                        precise float4 fxo_shader_fxo_precise_7472 = mad(v1.zzzz, asfloat(r0.xxxx), asfloat(r0.wwww));
                        r0.x = asuint((fxo_shader_fxo_precise_7472)).x;
                        precise float4 fxo_shader_fxo_precise_7603 = v0.xxyx * float4(g_screen.x, g_screen.y, g_screen.z, g_screen.w).zzwz;
                        r0.yz = asuint((fxo_shader_fxo_precise_7603)).yz;
                        r1.xyzw = asuint((tex2Dlod(g_hierarchicalZMapSampler, float4(asfloat(r0.yzyy).xy, 0.0f, (0.0f).xxxx.x)).xyzw)).xyzw;
                        precise float4 fxo_shader_fxo_precise_7878 = mad(abs(asfloat(r1.xxxx)), float4(g_farNearPlane.x, g_farNearPlane.y, g_farNearPlane.z, g_farNearPlane.w).xxxx, (-v4.xxxx));
                        r0.y = asuint((fxo_shader_fxo_precise_7878)).y;
                        r0.z = asuint((max(float4(g_softFactor, g_fadeMinDistance, g_fadeMaxDistance, g_fogAdjustBlend).xxxx, (1e-04f).xxxx))).z;
                        precise float4 fxo_shader_fxo_precise_8208 = float4(1.0f, 1.0f, 1.0f, 1.0f) / asfloat(r0.zzzz);
                        r0.z = asuint((fxo_shader_fxo_precise_8208)).z;
                        precise float4 fxo_shader_fxo_precise_8340 = saturate(asfloat(r0.zzzz) * asfloat(r0.yyyy));
                        r0.y = asuint((fxo_shader_fxo_precise_8340)).y;
                        precise float4 fxo_shader_fxo_precise_8468 = v4.xxxx + (-float4(g_softFactor, g_fadeMinDistance, g_fadeMaxDistance, g_fogAdjustBlend).yyyy);
                        r0.z = asuint((fxo_shader_fxo_precise_8468)).z;
                        precise float4 fxo_shader_fxo_precise_8645 = (-float4(g_softFactor, g_fadeMinDistance, g_fadeMaxDistance, g_fogAdjustBlend).yyyy) + float4(g_softFactor, g_fadeMinDistance, g_fadeMaxDistance, g_fogAdjustBlend).zzzz;
                        r0.w = asuint((fxo_shader_fxo_precise_8645)).w;
                        precise float4 fxo_shader_fxo_precise_8896 = saturate(asfloat(r0.zzzz) / asfloat(r0.wwww));
                        r0.z = asuint((fxo_shader_fxo_precise_8896)).z;
                        precise float4 fxo_shader_fxo_precise_9024 = saturate(asfloat(r0.zzzz) + float4(g_alphaFadeAmountFresnel.x, g_alphaFadeAmountFresnel.y, g_alphaFadeAmountFresnel.z, g_alphaFadeAmountFresnel.w).xxxx);
                        r0.z = asuint((fxo_shader_fxo_precise_9024)).z;
                        precise float4 fxo_shader_fxo_precise_9259 = asfloat(r0.zzzz) * v2.wwww;
                        r0.z = asuint((fxo_shader_fxo_precise_9259)).z;
                        precise float4 fxo_shader_fxo_precise_9368 = asfloat(r0.yyyy) * asfloat(r0.zzzz);
                        r0.y = asuint((fxo_shader_fxo_precise_9368)).y;
                        precise float4 fxo_shader_fxo_precise_9486 = mad(asfloat(r0.yyyy), asfloat(r0.xxxx), asfloat(r0.xxxx));
                        r0.x = asuint((fxo_shader_fxo_precise_9486)).x;
                        precise float4 fxo_shader_fxo_precise_9626 = asfloat(r0.xxxx) + (-1.0f).xxxx;
                        r0.x = asuint((fxo_shader_fxo_precise_9626)).x;
                        precise float4 fxo_shader_fxo_precise_9739 = saturate(asfloat(r0.xxxx) * float4(g_alphaFadeAmountFresnel.x, g_alphaFadeAmountFresnel.y, g_alphaFadeAmountFresnel.z, g_alphaFadeAmountFresnel.w).yyyy);
                        o0.w = (fxo_shader_fxo_precise_9739).w;
                    }
                    else {
                        precise float4 fxo_shader_fxo_precise_6613 = mad((-asfloat(r0.xyzx)), float4(g_envLumMultipliers.x, g_envLumMultipliers.y, g_envLumMultipliers.z, g_envLumMultipliers.w).xxxx, asfloat(r2.xyzx));
                        r0.xyz = asuint((fxo_shader_fxo_precise_6613)).xyz;
                        r1.w = asuint((saturate(float4(g_softFactor, g_fadeMinDistance, g_fadeMaxDistance, g_fogAdjustBlend).wwww))).w;
                        precise float4 fxo_shader_fxo_precise_6963 = (-asfloat(r1.wwww)) + (1.0f).xxxx;
                        r1.w = asuint((fxo_shader_fxo_precise_6963)).w;
                        precise float4 fxo_shader_fxo_precise_7079 = mad(asfloat(r1.wwww), asfloat(r0.xyzx), asfloat(r1.xyzx));
                        r0.xyz = asuint((fxo_shader_fxo_precise_7079)).xyz;
                        precise float4 fxo_shader_fxo_precise_7223 = asfloat(r0.xyzx) * float4(0.47746485f, 0.47746485f, 0.47746485f, 0.0f);
                        o0.xyz = (fxo_shader_fxo_precise_7223).xyz;
                        precise float4 fxo_shader_fxo_precise_7351 = (-asfloat(r0.wwww)) + asfloat(r3.wwww);
                        r0.x = asuint((fxo_shader_fxo_precise_7351)).x;
                        precise float4 fxo_shader_fxo_precise_7472 = mad(v1.zzzz, asfloat(r0.xxxx), asfloat(r0.wwww));
                        r0.x = asuint((fxo_shader_fxo_precise_7472)).x;
                        precise float4 fxo_shader_fxo_precise_7603 = v0.xxyx * float4(g_screen.x, g_screen.y, g_screen.z, g_screen.w).zzwz;
                        r0.yz = asuint((fxo_shader_fxo_precise_7603)).yz;
                        r1.xyzw = asuint((tex2Dlod(g_hierarchicalZMapSampler, float4(asfloat(r0.yzyy).xy, 0.0f, (0.0f).xxxx.x)).xyzw)).xyzw;
                        precise float4 fxo_shader_fxo_precise_7878 = mad(abs(asfloat(r1.xxxx)), float4(g_farNearPlane.x, g_farNearPlane.y, g_farNearPlane.z, g_farNearPlane.w).xxxx, (-v4.xxxx));
                        r0.y = asuint((fxo_shader_fxo_precise_7878)).y;
                        r0.z = asuint((max(float4(g_softFactor, g_fadeMinDistance, g_fadeMaxDistance, g_fogAdjustBlend).xxxx, (1e-04f).xxxx))).z;
                        precise float4 fxo_shader_fxo_precise_8208 = float4(1.0f, 1.0f, 1.0f, 1.0f) / asfloat(r0.zzzz);
                        r0.z = asuint((fxo_shader_fxo_precise_8208)).z;
                        precise float4 fxo_shader_fxo_precise_8340 = saturate(asfloat(r0.zzzz) * asfloat(r0.yyyy));
                        r0.y = asuint((fxo_shader_fxo_precise_8340)).y;
                        precise float4 fxo_shader_fxo_precise_8468 = v4.xxxx + (-float4(g_softFactor, g_fadeMinDistance, g_fadeMaxDistance, g_fogAdjustBlend).yyyy);
                        r0.z = asuint((fxo_shader_fxo_precise_8468)).z;
                        precise float4 fxo_shader_fxo_precise_8645 = (-float4(g_softFactor, g_fadeMinDistance, g_fadeMaxDistance, g_fogAdjustBlend).yyyy) + float4(g_softFactor, g_fadeMinDistance, g_fadeMaxDistance, g_fogAdjustBlend).zzzz;
                        r0.w = asuint((fxo_shader_fxo_precise_8645)).w;
                        precise float4 fxo_shader_fxo_precise_8896 = saturate(asfloat(r0.zzzz) / asfloat(r0.wwww));
                        r0.z = asuint((fxo_shader_fxo_precise_8896)).z;
                        precise float4 fxo_shader_fxo_precise_9024 = saturate(asfloat(r0.zzzz) + float4(g_alphaFadeAmountFresnel.x, g_alphaFadeAmountFresnel.y, g_alphaFadeAmountFresnel.z, g_alphaFadeAmountFresnel.w).xxxx);
                        r0.z = asuint((fxo_shader_fxo_precise_9024)).z;
                        precise float4 fxo_shader_fxo_precise_9259 = asfloat(r0.zzzz) * v2.wwww;
                        r0.z = asuint((fxo_shader_fxo_precise_9259)).z;
                        precise float4 fxo_shader_fxo_precise_9368 = asfloat(r0.yyyy) * asfloat(r0.zzzz);
                        r0.y = asuint((fxo_shader_fxo_precise_9368)).y;
                        precise float4 fxo_shader_fxo_precise_9486 = asfloat(r0.xxxx) * asfloat(r0.yyyy);
                        r0.y = asuint((fxo_shader_fxo_precise_9486)).y;
                        precise float4 fxo_shader_fxo_precise_9604 = saturate(asfloat(r0.xxxx) * asfloat(r0.yyyy));
                        o0.w = (fxo_shader_fxo_precise_9604).w;
                    }
                }
                else {
                    if (fxo_selection0 == true) {
                        precise float4 fxo_shader_fxo_precise_5929 = mad((-asfloat(r0.xyzx)), float4(g_envLumMultipliers.x, g_envLumMultipliers.y, g_envLumMultipliers.z, g_envLumMultipliers.w).xxxx, asfloat(r2.xyzx));
                        r0.xyz = asuint((fxo_shader_fxo_precise_5929)).xyz;
                        r1.w = asuint((saturate(float4(g_softFactor, g_fadeMinDistance, g_fadeMaxDistance, g_fogAdjustBlend).wwww))).w;
                        precise float4 fxo_shader_fxo_precise_6279 = (-asfloat(r1.wwww)) + (1.0f).xxxx;
                        r1.w = asuint((fxo_shader_fxo_precise_6279)).w;
                        precise float4 fxo_shader_fxo_precise_6395 = mad(asfloat(r1.wwww), asfloat(r0.xyzx), asfloat(r1.xyzx));
                        r0.xyz = asuint((fxo_shader_fxo_precise_6395)).xyz;
                        precise float4 fxo_shader_fxo_precise_6539 = asfloat(r0.xyzx) * float4(0.47746485f, 0.47746485f, 0.47746485f, 0.0f);
                        o0.xyz = (fxo_shader_fxo_precise_6539).xyz;
                        precise float4 fxo_shader_fxo_precise_6667 = v0.xyxx * float4(g_screen.x, g_screen.y, g_screen.z, g_screen.w).zwzz;
                        r0.xy = asuint((fxo_shader_fxo_precise_6667)).xy;
                        r1.xyzw = asuint((tex2Dlod(g_hierarchicalZMapSampler, float4(asfloat(r0.xyxx).xy, 0.0f, (0.0f).xxxx.x)).xyzw)).xyzw;
                        precise float4 fxo_shader_fxo_precise_6942 = mad(abs(asfloat(r1.xxxx)), float4(g_farNearPlane.x, g_farNearPlane.y, g_farNearPlane.z, g_farNearPlane.w).xxxx, (-v4.xxxx));
                        r0.x = asuint((fxo_shader_fxo_precise_6942)).x;
                        r0.y = asuint((max(float4(g_softFactor, g_fadeMinDistance, g_fadeMaxDistance, g_fogAdjustBlend).xxxx, (1e-04f).xxxx))).y;
                        precise float4 fxo_shader_fxo_precise_7272 = float4(1.0f, 1.0f, 1.0f, 1.0f) / asfloat(r0.yyyy);
                        r0.y = asuint((fxo_shader_fxo_precise_7272)).y;
                        precise float4 fxo_shader_fxo_precise_7404 = saturate(asfloat(r0.yyyy) * asfloat(r0.xxxx));
                        r0.x = asuint((fxo_shader_fxo_precise_7404)).x;
                        precise float4 fxo_shader_fxo_precise_7532 = v4.xxxx + (-float4(g_softFactor, g_fadeMinDistance, g_fadeMaxDistance, g_fogAdjustBlend).yyyy);
                        r0.y = asuint((fxo_shader_fxo_precise_7532)).y;
                        precise float4 fxo_shader_fxo_precise_7709 = (-float4(g_softFactor, g_fadeMinDistance, g_fadeMaxDistance, g_fogAdjustBlend).yyyy) + float4(g_softFactor, g_fadeMinDistance, g_fadeMaxDistance, g_fogAdjustBlend).zzzz;
                        r0.z = asuint((fxo_shader_fxo_precise_7709)).z;
                        precise float4 fxo_shader_fxo_precise_7960 = saturate(asfloat(r0.yyyy) / asfloat(r0.zzzz));
                        r0.y = asuint((fxo_shader_fxo_precise_7960)).y;
                        precise float4 fxo_shader_fxo_precise_8088 = saturate(asfloat(r0.yyyy) + float4(g_alphaFadeAmountFresnel.x, g_alphaFadeAmountFresnel.y, g_alphaFadeAmountFresnel.z, g_alphaFadeAmountFresnel.w).xxxx);
                        r0.y = asuint((fxo_shader_fxo_precise_8088)).y;
                        precise float4 fxo_shader_fxo_precise_8323 = asfloat(r0.yyyy) * v2.wwww;
                        r0.y = asuint((fxo_shader_fxo_precise_8323)).y;
                        precise float4 fxo_shader_fxo_precise_8432 = asfloat(r0.xxxx) * asfloat(r0.yyyy);
                        r0.x = asuint((fxo_shader_fxo_precise_8432)).x;
                        precise float4 fxo_shader_fxo_precise_8550 = mad(asfloat(r0.xxxx), asfloat(r0.wwww), asfloat(r0.wwww));
                        r0.x = asuint((fxo_shader_fxo_precise_8550)).x;
                        precise float4 fxo_shader_fxo_precise_8690 = asfloat(r0.xxxx) + (-1.0f).xxxx;
                        r0.x = asuint((fxo_shader_fxo_precise_8690)).x;
                        precise float4 fxo_shader_fxo_precise_8803 = saturate(asfloat(r0.xxxx) * float4(g_alphaFadeAmountFresnel.x, g_alphaFadeAmountFresnel.y, g_alphaFadeAmountFresnel.z, g_alphaFadeAmountFresnel.w).yyyy);
                        o0.w = (fxo_shader_fxo_precise_8803).w;
                    }
                    else {
                        precise float4 fxo_shader_fxo_precise_5929 = mad((-asfloat(r0.xyzx)), float4(g_envLumMultipliers.x, g_envLumMultipliers.y, g_envLumMultipliers.z, g_envLumMultipliers.w).xxxx, asfloat(r2.xyzx));
                        r0.xyz = asuint((fxo_shader_fxo_precise_5929)).xyz;
                        r1.w = asuint((saturate(float4(g_softFactor, g_fadeMinDistance, g_fadeMaxDistance, g_fogAdjustBlend).wwww))).w;
                        precise float4 fxo_shader_fxo_precise_6279 = (-asfloat(r1.wwww)) + (1.0f).xxxx;
                        r1.w = asuint((fxo_shader_fxo_precise_6279)).w;
                        precise float4 fxo_shader_fxo_precise_6395 = mad(asfloat(r1.wwww), asfloat(r0.xyzx), asfloat(r1.xyzx));
                        r0.xyz = asuint((fxo_shader_fxo_precise_6395)).xyz;
                        precise float4 fxo_shader_fxo_precise_6539 = asfloat(r0.xyzx) * float4(0.47746485f, 0.47746485f, 0.47746485f, 0.0f);
                        o0.xyz = (fxo_shader_fxo_precise_6539).xyz;
                        precise float4 fxo_shader_fxo_precise_6667 = v0.xyxx * float4(g_screen.x, g_screen.y, g_screen.z, g_screen.w).zwzz;
                        r0.xy = asuint((fxo_shader_fxo_precise_6667)).xy;
                        r1.xyzw = asuint((tex2Dlod(g_hierarchicalZMapSampler, float4(asfloat(r0.xyxx).xy, 0.0f, (0.0f).xxxx.x)).xyzw)).xyzw;
                        precise float4 fxo_shader_fxo_precise_6942 = mad(abs(asfloat(r1.xxxx)), float4(g_farNearPlane.x, g_farNearPlane.y, g_farNearPlane.z, g_farNearPlane.w).xxxx, (-v4.xxxx));
                        r0.x = asuint((fxo_shader_fxo_precise_6942)).x;
                        r0.y = asuint((max(float4(g_softFactor, g_fadeMinDistance, g_fadeMaxDistance, g_fogAdjustBlend).xxxx, (1e-04f).xxxx))).y;
                        precise float4 fxo_shader_fxo_precise_7272 = float4(1.0f, 1.0f, 1.0f, 1.0f) / asfloat(r0.yyyy);
                        r0.y = asuint((fxo_shader_fxo_precise_7272)).y;
                        precise float4 fxo_shader_fxo_precise_7404 = saturate(asfloat(r0.yyyy) * asfloat(r0.xxxx));
                        r0.x = asuint((fxo_shader_fxo_precise_7404)).x;
                        precise float4 fxo_shader_fxo_precise_7532 = v4.xxxx + (-float4(g_softFactor, g_fadeMinDistance, g_fadeMaxDistance, g_fogAdjustBlend).yyyy);
                        r0.y = asuint((fxo_shader_fxo_precise_7532)).y;
                        precise float4 fxo_shader_fxo_precise_7709 = (-float4(g_softFactor, g_fadeMinDistance, g_fadeMaxDistance, g_fogAdjustBlend).yyyy) + float4(g_softFactor, g_fadeMinDistance, g_fadeMaxDistance, g_fogAdjustBlend).zzzz;
                        r0.z = asuint((fxo_shader_fxo_precise_7709)).z;
                        precise float4 fxo_shader_fxo_precise_7960 = saturate(asfloat(r0.yyyy) / asfloat(r0.zzzz));
                        r0.y = asuint((fxo_shader_fxo_precise_7960)).y;
                        precise float4 fxo_shader_fxo_precise_8088 = saturate(asfloat(r0.yyyy) + float4(g_alphaFadeAmountFresnel.x, g_alphaFadeAmountFresnel.y, g_alphaFadeAmountFresnel.z, g_alphaFadeAmountFresnel.w).xxxx);
                        r0.y = asuint((fxo_shader_fxo_precise_8088)).y;
                        precise float4 fxo_shader_fxo_precise_8323 = asfloat(r0.yyyy) * v2.wwww;
                        r0.y = asuint((fxo_shader_fxo_precise_8323)).y;
                        precise float4 fxo_shader_fxo_precise_8432 = asfloat(r0.xxxx) * asfloat(r0.yyyy);
                        r0.x = asuint((fxo_shader_fxo_precise_8432)).x;
                        precise float4 fxo_shader_fxo_precise_8550 = asfloat(r0.wwww) * asfloat(r0.xxxx);
                        r0.x = asuint((fxo_shader_fxo_precise_8550)).x;
                        precise float4 fxo_shader_fxo_precise_8668 = saturate(asfloat(r0.wwww) * asfloat(r0.xxxx));
                        o0.w = (fxo_shader_fxo_precise_8668).w;
                    }
                }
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
        VertexShader = compile vs_4_0 fxo_entry0(g_alphaFreshnelEnable, g_enableLighting, g_useTime);
        PixelShader = compile ps_4_0 fxo_entry1(g_alphaAdditiveEnable, g_enableApproximateLighting, g_enableConvertTolinear, g_heatMapEnable, g_remapLighting, g_useTime);
    }
}

