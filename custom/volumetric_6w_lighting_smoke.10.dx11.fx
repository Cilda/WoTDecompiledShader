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
float4 g_tintColor < bool exposed = true; string name = "Tint"; string groupName = "Volumetric Settings.Main Maps"; string control = "ColorPicker"; string alphaMode = "Alpha"; > = float4(1.0, 1.0, 1.0, 1.0);
float4 g_tintRemap < bool exposed = true; string name = "Tint Bright"; string groupName = "Volumetric Settings.Main Maps"; string control = "ColorPicker"; string alphaMode = "Alpha"; > = float4(1.0, 1.0, 1.0, 1.0);
float4 g_heatColor < bool exposed = true; string name = "Heat Color"; string groupName = "Volumetric Settings.Main Maps"; string control = "ColorPicker"; string alphaMode = "Alpha"; > = float4(1.0, 1.0, 1.0, 1.0);
float g_heatIntensity < bool exposed = true; string name = "Heat Intensity"; string groupName = "Volumetric Settings.Main Maps"; > = 16.0;
float g_motionVectorScale < bool exposed = true; string name = "Motion Vector Multiplier"; string groupName = "Volumetric Settings.Main Maps"; > = 0.115;
int g_framesU < bool exposed = true; string name = "U Frame Div"; string groupName = "Volumetric Settings.Main Maps"; > = 1;
int g_framesV < bool exposed = true; string name = "V Frame Div"; string groupName = "Volumetric Settings.Main Maps"; > = 1;
float4 g_lightMultipliers < bool exposed = true; string xName = "HDR Multiplier"; string yName = "Scattered Light Multiplier"; string zName = "Indirect Light Multiplier"; string groupName = "Volumetric Settings.Lighting"; > = float4(1.0, 0.0, 0.0, 0.0);
float4 g_freshnelColor < bool exposed = true; string name = "Freshnel Color"; string groupName = "Volumetric Settings.Alpha Freshnel"; string control = "ColorPicker"; string alphaMode = "None"; > = float4(1.0, 1.0, 1.0, 1.0);
float4 g_absorption < bool exposed = true; string groupName = "Volumetric Settings.Lighting"; string xName = "Absorption range"; string xControl = "Slider"; float4 xRange = {0, 1, 0.01, 2}; string yName = "Absorption strength"; string yControl = "Slider"; float4 yRange = {0.1, 0.8, 0.01, 2}; string zName = "Density range"; > = float4(0.5, 0.2, 2.5, 1.0);
float4 g_alphaFadeAmountFresnel < bool exposed = true; string xName = "Fade Min Alpha"; string yName = "Alpha Trim Amount"; string zName = "Fresnel Falloff"; string wName = "Fresnel Offset"; string xGroupName = "Volumetric Settings.Other"; string yGroupName = "Volumetric Settings.Alpha Trim"; string zwGroupName = "Volumetric Settings.Alpha Freshnel"; > = float4(1.0, 0.0, 1.0, 0.0);
float g_softFactor < bool exposed = true; string name = "Soft Factor"; string groupName = "Volumetric Settings.Other"; > = 1.0;
float g_fadeMinDistance < bool exposed = true; string name = "Fade Min Distance"; string groupName = "Volumetric Settings.Other"; > = 0.01;
float g_fadeMaxDistance < bool exposed = true; string name = "Fade Max Distance"; string groupName = "Volumetric Settings.Other"; > = 1.0;
float g_fogAdjustBlend < bool exposed = true; string name = "Fog Adjust Blend"; string groupName = "Fog Settings"; string control = "Slider"; string desc = "Effect of fog configured in Environment:

0 - fog affects the effect fully
(recommended for non-emissive effects - smokes, mists, etc).

1 - fog settings are ignored by the effect
(recommended for emissive effects such as flames)"; float4 range = {0, 1, 0.01, 2}; >;
float g_animationTime < bool exposed = true; string name = "Animtaion Time"; string groupName = "Volumetric Settings.Flipbook Animation Settings"; string control = "Slider"; float4 range = {0, 1, 0.01, 2}; >;
float g_animationSpeed < bool exposed = true; string name = "Animation Speed"; string groupName = "Volumetric Settings.Flipbook Animation Settings"; > = 1.0;
bool g_blendLoop < bool exposed = true; string name = "Smooth blending of last and first frames"; string groupName = "Volumetric Settings.Flipbook Animation Settings"; > = true;
float4x4 g_worldMatrix : World;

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
selection bool g_enableApproximateLighting < bool exposed = true; string name = "Enable Approximated Z-side lighting"; string desc = "Enable Approximate Map of baked 4-way lighting when approximated Z-side"; string groupName = "Volumetric Settings.Main Maps"; > = false : [true, false];
selection bool g_enableConvertTolinear < bool exposed = true; string name = "Convert to linear space motion vector texture"; string desc = "Convert to linear space motion vector texture. Use this if motion vector texture in sRGB space"; string groupName = "Volumetric Settings.Main Maps"; > = false : [true, false];
selection bool g_remapLighting < bool exposed = true; string name = "Blend tint colors"; string groupName = "Volumetric Settings.Main Maps"; > = false : [true, false];
selection bool g_enableLighting < bool exposed = true; string name = "Enable Lighting"; string desc = "Enable lighting for smoke, sand, etc."; string groupName = "Volumetric Settings.Lighting"; > = false : [true, false];
selection bool g_alphaFreshnelEnable < bool exposed = true; string name = "Use Alpha Freshnel"; string groupName = "Volumetric Settings.Alpha Freshnel"; > = false : [true, false];
selection bool g_alphaAdditiveEnable < bool exposed = true; string name = "Use Alpha Trim"; string groupName = "Volumetric Settings.Alpha Trim"; > = false : [true, false];
selection bool g_heatMapEnable < bool exposed = true; string name = "Use Heat Map"; string groupName = "Volumetric Settings.Main Maps"; > = false : [true, false];
selection bool g_useTime < bool exposed = true; string name = "Use Time"; string groupName = "Volumetric Settings.Flipbook Animation Settings"; > = true : [true, false];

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
texture2D g_positiveMap < bool exposed = true; string name = "Positive Map"; string desc = "Positive Map of baked 6-way lighting"; string groupName = "Volumetric Settings.Main Maps"; >;
texture2D g_negativeMap < bool exposed = true; string name = "Negative Map"; string desc = "Negative Map of baked 6-way lighting"; string groupName = "Volumetric Settings.Main Maps"; >;
texture2D g_approxMap < bool exposed = true; string name = "4-way baked light Map"; string desc = "Approximate Map of baked 4-way lighting when approximated Z-side"; string groupName = "Volumetric Settings.Main Maps"; >;
texture2D g_motionVectorMap < bool exposed = true; string name = "Motion Vector Map"; string desc = "Motion Vector Map"; string groupName = "Volumetric Settings.Main Maps"; >;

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

sampler negativeSampler = sampler_state
{
    Texture = g_negativeMap;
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

sampler positiveSampler = sampler_state
{
    Texture = g_positiveMap;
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

struct VS_OUTPUT
{
    float4 sv_position0 : SV_Position0;
    float4 texcoord0 : TEXCOORD0;
    float4 texcoord1 : TEXCOORD1;
    float4 texcoord2 : TEXCOORD2;
    float texcoord3 : TEXCOORD3;
    nointerpolation float4 texcoord4 : TEXCOORD4;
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
    float4 factor = saturate((transformed.xzxz - g_fogParams.m_innerBB) * g_fogParams.m_outerBB);
    float2 value6 = max(factor.yw, factor.xz);
    float value7 = 0.0 != g_fogParams.m_colorEdgeFog.w
        ? saturate((g_fogParams.m_scatterStartEnabled.z - transformed.y * 0.001) * g_fogParams.m_scatterStartEnabled.w)
        * max(value6.y, value6.x) : 0.0;
    float3 sum = transformed - g_cameraPos.xyz;
    float dotProduct = dot(sum, sum);
    float product1 = (0.001 < abs(sum.y) ? sum.y : 0.001) * g_fogParams.m_densityHeightFalloffDistance.y;
    float ratio = (1.0 - exp2(-product1)) * g_fogParamsView.x / product1;
    float product2 = dotProduct * rsqrt(dotProduct);
    float3 product3 = pow(saturate(dot(normalize(sum), -g_sunLight.m_dir)),
        max(g_fogParams.m_scatterColorSunExp.w, 0.0001)) * g_fogParams.m_scatterColorSunExp.xyz;
    float product4 = max(product2 - g_fogParams.m_scatterStartEnabled.x, 0.0) * ratio;
    float blended = lerp(1.0
        - min(exp2(-(max(product2 - g_fogParams.m_densityHeightFalloffDistance.z, 0.0) * ratio)), 1.0), 1.0, value7);
    float3 product5 = (g_fogParams.m_colorEdgeFog.xyz * blended + lerp(1.0 - min(exp2(-product4), 1.0), 1.0, value7)
        * product3) * g_fogParams.m_scatterStartEnabled.y;
    float sum1 = 1.0 - blended * g_fogParams.m_scatterStartEnabled.y;
    if (g_volumetricFogParams.fogEnabled != 0u)
    {
        float3 transformed3 = mul(float4(transformed, 1.0), g_jitteredViewProjMat).xyw;
        float2 factor1 = saturate(transformed3.xy / transformed3.z * float2(0.5, -0.5) + 0.5);
        float value8 = float(g_volumetricFogParams.fogTextureDepth);
        float sum2 = length(sum) / g_volumetricFogParams.fogDistance * value8 / g_volumetricFogParams.curveCConst + 1.0;
        float4 volumetricFogTextureSample = g_volumetricFogTexture.SampleLevel(SS_FILTER_LINEAR_ADDRESS_CLAMP_shared,
            float3(factor1, saturate(log2(sum2) * g_volumetricFogParams.curvePConst * 1.0000002 / value8)), 0.0);
        product5 = product5 * volumetricFogTextureSample.w + volumetricFogTextureSample.xyz;
        sum1 *= volumetricFogTextureSample.w;
    }
    bool condition = 0.0 != g_localFogForwardEnable.x;
    float value9 = float(g_framesU);
    float ratio1 = 1.0 / value9;
    float product6 = float(g_framesV) * value9;
    float value10;
    if (UseTime)
    {
        value10 = frac(g_animationSpeed * g_time.x);
    }
    else
    {
        value10 = saturate(g_animationTime - 1.0 / product6);
    }
    float value11 = frac(value10 * product6);
    float sum3 = product6 * value10 - value11;
    float sum4 = sum3 + 1.0;
    float value12 = sum4 < product6 ? sum4 : g_blendLoop ? 0.0 : sum3;
    float ratio2 = sum3 / value9;
    float value13 = frac(abs(ratio2));
    float product7 = value9 * (ratio2 >= -ratio2 ? value13 : -value13);
    float ratio3 = value12 / value9;
    float value14 = frac(abs(ratio3));
    output.sv_position0 = transformed2;
    output.texcoord0 = float4(input.texcoord0, value11, 0.0);
    output.texcoord2 = float4(condition ? product5 * g_localFogForwardParams.w + g_localFogForwardParams.xyz
        : product5, condition ? sum1 * g_localFogForwardParams.w : sum1);
    output.texcoord3 = transformed2.w;
    output.texcoord4 = float4(product7, floor(ratio1 * sum3), value9 * (ratio3 >= -ratio3 ? value14 : -value14),
        floor(ratio1 * value12));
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
            product = g_lightMultipliers.y * (g_HDRParams.y * g_sunLight.m_color.xyz);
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
            power = pow(1.0 - abs(value2), g_alphaFadeAmountFresnel.z);
        }
    }
    float value3;
    if (!EnableLighting)
    {
        value3 = g_lightMultipliers.x;
    }
    else
    {
        value3 = product.x + max(dot(g_sh9[0], float4(1.0, direction)), 0.0001) * g_lightMultipliers.z;
    }
    float value4;
    if (!EnableLighting)
    {
        value4 = g_lightMultipliers.x;
    }
    else
    {
        value4 = product.y + max(dot(g_sh9[1], float4(1.0, direction)), 0.0001) * g_lightMultipliers.z;
    }
    float value5;
    if (!EnableLighting)
    {
        value5 = g_lightMultipliers.x;
    }
    else
    {
        value5 = product.z + max(dot(g_sh9[2], float4(1.0, direction)), 0.0001) * g_lightMultipliers.z;
    }
    float3 value15;
    if (AlphaFreshnelEnable)
    {
        value15 = lerp(input.color0.xyz, g_freshnelColor.xyz, power);
    }
    else
    {
        value15 = input.color0.xyz;
    }
    float product8 = value15.x * value3;
    float product9 = value15.y * value4;
    float product10 = value15.z * value5;
    if (!EnableLighting)
    {
        output.texcoord1.xyz = float3(product8, product9, product10);
    }
    else
    {
        output.texcoord1.xyz = float3(product8 * g_lightMultipliers.x, product9 * g_lightMultipliers.x, product10
            * g_lightMultipliers.x);
    }
    if (AlphaFreshnelEnable)
    {
        output.texcoord1.w = lerp(input.color0.w, -input.color0.w * g_alphaFadeAmountFresnel.w, power);
    }
    else
    {
        output.texcoord1.w = input.color0.w;
    }
    return output;
}

PS_OUTPUT fxo_entry1(VS_OUTPUT input, uniform bool AlphaAdditiveEnable, uniform bool EnableApproximateLighting,
    uniform bool EnableConvertTolinear, uniform bool HeatMapEnable, uniform bool RemapLighting, uniform bool UseTime)
{
    PS_OUTPUT output;
    float ratio = 1.0 / float(g_framesU);
    float ratio1 = 1.0 / float(g_framesV);
    float2 sum = input.texcoord0.x * ratio + ratio * input.texcoord4.xz;
    float2 sum1 = input.texcoord0.y * ratio1 + ratio1 * input.texcoord4.yw;
    float4 motionVectorMapSample = tex2D(motionVectorSampler, float2(sum.y, sum1.y));
    float2 motionVectorMapXy;
    if (EnableConvertTolinear)
    {
        motionVectorMapXy = pow(motionVectorMapSample.xy, g_gammaCorrection.x);
    }
    else
    {
        motionVectorMapXy = motionVectorMapSample.xy;
    }
    float2 sum2 = motionVectorMapXy * 2.0 - 1.0;
    float sum3 = 1.0 - input.texcoord0.z;
    float sum4 = sum.y - ratio * sum2.x * sum3 * g_motionVectorScale;
    float sum5 = sum1.y - ratio1 * sum2.y * sum3 * g_motionVectorScale;
    float4 motionVectorMapSample2 = tex2D(motionVectorSampler, float2(sum.x, sum1.x));
    float2 motionVectorMapXy1;
    if (EnableConvertTolinear)
    {
        motionVectorMapXy1 = pow(motionVectorMapSample2.xy, g_gammaCorrection.x);
    }
    else
    {
        motionVectorMapXy1 = motionVectorMapSample2.xy;
    }
    float2 sum6 = motionVectorMapXy1 * 2.0 - 1.0;
    float sum7 = ratio * sum6.x * input.texcoord0.z * g_motionVectorScale + sum.x;
    float sum8 = ratio1 * sum6.y * input.texcoord0.z * g_motionVectorScale + sum1.x;
    float3 direction = normalize(float3(dot(g_worldMatrix[0].xyz, -g_sunLight.m_dir),
        dot(g_worldMatrix[1].xyz, -g_sunLight.m_dir), dot(g_worldMatrix[2].xyz, -g_sunLight.m_dir)));
    bool3 condition = 0.0 < direction;
    float value3 = log2(g_absorption.y);
    float sum9 = saturate(g_absorption.x) * 0.6816901 + 0.3183099;
    float2 product3 = input.sv_position0.xy * g_screen.zw;
    float factor = saturate(1.0 / max(g_softFactor, 0.0001)
        * (abs(tex2Dlod(g_hierarchicalZMapSampler, float4(product3, 0.0, 0.0)).x) * g_farNearPlane.x
        - input.texcoord3));
    float sum10 = input.texcoord3 - g_fadeMinDistance;
    float product;
    float2 value;
    float3 blended1;
    float4 negativeMapSample, motionVectorMapSample1, negativeMapSample1, blended, motionVectorMapSample3, blended2;
    if (!EnableApproximateLighting)
    {
        negativeMapSample = tex2D(negativeSampler, float2(sum4, sum5));
        negativeMapSample1 = tex2D(negativeSampler, float2(sum7, sum8));
        blended = lerp(tex2D(positiveSampler, float2(sum7, sum8)), tex2D(positiveSampler, float2(sum4, sum5)),
            input.texcoord0.z);
        blended1 = lerp(negativeMapSample1.xyz, negativeMapSample.xyz, input.texcoord0.z);
    }
    else
    {
        motionVectorMapSample1 = tex2D(motionVectorSampler, float2(sum4, sum5));
        motionVectorMapSample3 = tex2D(motionVectorSampler, float2(sum7, sum8));
        blended2 = lerp(tex2D(approxSampler, float2(sum7, sum8)), tex2D(approxSampler, float2(sum4, sum5)),
            input.texcoord0.z);
        product = (blended2.w + (blended2.z + (blended2.y + blended2.x))) * 0.25;
        value = blended2.xz;
    }
    float2 value1;
    if (!EnableApproximateLighting)
    {
        value = blended.xy;
    }
    else
    {
        value1 = blended2.yw;
    }
    float value2;
    if (!EnableApproximateLighting)
    {
        value1 = blended1.xy;
    }
    else
    {
        value2 = condition.z ? pow(product, 1.325) : 1.0 / rsqrt(product);
    }
    if (!EnableApproximateLighting)
    {
        value2 = condition.z ? blended.z : blended1.z;
    }
    float dotProduct = dot(direction * direction,
        float3((condition.xy ? value : value1) * 0.3183099, value2 * 0.3183099));
    float3 value4;
    if (RemapLighting)
    {
        value4 = log2(lerp(g_tintColor.xyz, g_tintRemap.xyz, saturate(dotProduct * g_absorption.z)));
    }
    else
    {
        value4 = log2(g_tintColor.xyz);
    }
    float3 product1 = sum9 * pow(saturate(dotProduct / sum9), value4 / value3 + 1.0) * input.texcoord1.xyz;
    float value6;
    if (EnableApproximateLighting)
    {
        value6 = lerp(motionVectorMapSample3.w, motionVectorMapSample1.w, input.texcoord0.z);
    }
    else
    {
        value6 = blended.w;
    }
    float product4 = factor * (saturate(saturate(sum10 / (g_fadeMaxDistance - g_fadeMinDistance))
        + g_alphaFadeAmountFresnel.x) * input.texcoord1.w) * value6;
    if (AlphaAdditiveEnable)
    {
        output.sv_target0.w = saturate((product4 + value6 - 1.0) * g_alphaFadeAmountFresnel.y);
    }
    else
    {
        output.sv_target0.w = saturate(value6 * product4);
    }
    if (HeatMapEnable)
    {
        float value5;
        if (EnableApproximateLighting)
        {
            value5 = lerp(motionVectorMapSample3.z, motionVectorMapSample1.z, input.texcoord0.z);
        }
        else
        {
            value5 = lerp(negativeMapSample1.w, negativeMapSample.w, input.texcoord0.z);
        }
        product1 = lerp(product1, g_heatColor.xyz * g_heatIntensity, abs(value5));
    }
    float3 product2 = product1 * g_envLumMultipliers.x;
    output.sv_target0.xyz = ((1.0 - saturate(g_fogAdjustBlend))
        * (product2 * input.texcoord2.w + input.texcoord2.xyz - product1 * g_envLumMultipliers.x) + product2)
        * 0.47746485;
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
        VertexShader = compile vs_4_0 fxo_entry0(g_alphaFreshnelEnable, g_enableLighting, g_useTime);
        PixelShader = compile ps_4_0 fxo_entry1(g_alphaAdditiveEnable, g_enableApproximateLighting, g_enableConvertTolinear, g_heatMapEnable, g_remapLighting, g_useTime);
    }
}

