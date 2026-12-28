// Decompiled by fxopack.

struct FogParams
{
    float4 m_densityHeightFalloffDistance;
    float4 m_colorEdgeFog;
    float4 m_scatterColorSunExp;
    float4 m_outerBB;
    float4 m_innerBB;
    float4 m_scatterStartEnabled;
    float4 m_centerPosition;
};

struct PBRParams
{
    float mossDirectMult;
    float mossIndirectMult;
    float mossSheenFactor;
    float mossGrassSheenFactor;
    float3 mossAddColor;
    float mossAddColorTint;
    float mossIndirectBRDFFactor;
    float mossMinMaskMult;
    float mossMaxMaskMult;
    float snowDirectMult;
    float3 snowScatterColor;
    float snowScatterColorTint;
    float snowIndirectMultShittySS;
    float snowIndirectMultBase;
    float snowIndirectBRDFFactor;
    float snowMinMaskMult;
    float snowMaxMaskMult;
    int shadingModel;
    float padding0;
    float padding1;
};

struct AlbedoParams
{
    float4 baseColor;
    float4 params;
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
    float3 m_dir;
    float padding;
};

struct PSLightMult
{
    float m_PsDirLightMultDeferred;
    float m_PsIndirLightMultDeferred;
    float m_PsDirLightMultForward;
    float m_PsIndirLightMultForward;
    float m_PsIllumMultDeferred;
    float m_PsIllumMultForward;
    float m_PsRibbonMultDeferred;
    float m_PsRibbonMultForward;
};

struct AtlasDesc
{
    float4 bound;
    float4 grid;
    float4 tex;
};

struct PointLight
{
    float4 position;
    float4 colour;
    float4 areaRadius;
};

struct SpotLight
{
    float4 position;
    float4 colour;
    float4 attenuation;
    float4 orientation;
};

shared ubuffer PerFrame
{
    float g_volumetricEffectsMul : VolumetricEffectsMul;
    float g_sunVisibility : SunVisibility;
    int g_lightingQuality : LightingQuality;
    bool g_writeGBufferVelocityBranch : WriteGBufferVelocityBranch;
    float4 g_textureQuality : TextureQuality;
    float4 g_time : Time;
    float4 g_TAAParams : TAAParams;
    float4x4 g_reprojectionMat : ReprojectionMat;
    float4 g_DRRParams : DRRParams;
    FogParams g_fogParams : FogParams;
    PBRParams g_pbrParams : PBRParams;
    AlbedoParams g_albedoParams : AlbedoParams;
    WindParamsPack g_windParams : WindParams;
    float4 g_HDRParams : HDRParams = float4(0.0, 1.0, 1.0, 1.0);
    float4 g_gammaCorrection : GammaCorrection = float4(1.0, 1.0, 0.0, 0.0);
    float4 g_shadowBlendParams : ShadowBlendParams;
    float4 g_asmParams : AsmParams;
    float4 g_specularParams : SpecularParams;
    float4 g_PMREMSettings : PMREMSettings;
    float4 g_flakesParams : FlakesParams;
    float4 g_SSRparams : SSRparams;
    float4x4 g_SSAOParams : SSAOParams;
    SunLight g_sunLight : SunLight;
    PSLightMult g_PSLightMult : PSLightMult;
    float4 g_shGridSize : SHGridSize;
    float g_shGridFade : SHGridFade;
    float4 g_sh9[7] : REM_SH9;
    float4 g_remSHParams : REM_SH_PARAMS;
    float4 g_envDirtColor : DirtColor;
    float4x4 g_forceFieldMatrix : ForceFieldMatrix;
    float4x4 g_forceFieldPrevMatrix : ForceFieldPrevMatrix;
    AtlasDesc g_atlasDescHM : TerrainAtlasDescHM;
    float4 g_worldXZBounds : WorldXZBounds;
    float4 g_clusterUVSize : ClusterUVSize;
    bool g_enableEnvironmentDependentEmission : EnableEnvironmentDependentEmission;
    float g_lodLinearBias : LodLinearBias;
    float4 g_pyrometerParams : PyrometerParams;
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
    float4 g_lodCameraPos : LodCameraPos;
    float3 g_cameraDir : CameraDir;
    float4 g_farNearPlane : FarNearPlanes;
    float4 g_farPlane : FarPlane;
    float4 g_shadowAlgoParams : ShadowAlgoParams;
    float4 g_clipPlane : ClipPlane;
    bool g_clipPlaneEnable : ClipPlaneEnable;
    float4 g_viewPort : ViewPort;
};

ubuffer PerObject
{
    PointLight g_globalOmniLights[128] : GlobalOmniLights;
    SpotLight g_globalSpotLights[128] : GlobalSpotLights;
};

// --- loose global constants ($Globals) ---
int4 g_instancingParams : InstancingParams;
float2 g_FSQuadTCAdjust;
bool dynamicObject < bool exposed = true; string name = "Dynamic Object"; string desc = "Whether this material should be treated as part of a dynamic object or not"; string groupName = "Material Settings.Params"; >;
bool applyOverlay < string name = "Apply overlay material"; string groupName = "Material Settings.Params"; >;
float4x4 g_world : World;
float4x4 g_prevWorld : PrevWorld;
uint g_objectID : ObjectID;
float4 g_cloudsShadowParams < bool exposed = true; > = float4(1.0, 0.0, 0.0, 0.0);
float4x4 g_cloudsShadowProjMat0 < bool exposed = true; >;
float4x4 g_cloudsShadowProjMat1 < bool exposed = true; >;
float4 g_colorRTDRRParams;
float g_color_multiplier : COLOR_MULTIPLIER = 1.0;
float g_aspect_ratio : USER_ASPECT_RATIO = 0.75;
int g_passMask = 16777215;
float mvEps = 1e-05;
int alphaReference < bool exposed = true; string name = "Reference Value"; string desc = "The alpha value cut-off value"; string groupName = "Material Settings.Alpha Test"; float4 range = {0, 255, 1, 0}; >;
float4 TintlColor < bool exposed = true; string name = "Tint Color"; string control = "ColorPicker"; string alphaMode = "Alpha"; string groupName = "Volumetric Settings.Diffuse Map"; > = float4(1.0, 1.0, 1.0, 1.0);
float4 diffuseUVSpeedAlphaOffset < bool exposed = true; string xyName = "Diffuse UV Speed"; string zName = "Distortion Vertex Alpha Modulate"; string wName = "Camera Offset"; string xyGroupName = "Volumetric Settings.Diffuse Map"; string zGroupName = "Volumetric Settings.Distortion Map"; string wGroupName = "Volumetric Settings.Other"; >;
float4 distortion_UV_Speed_Amount < bool exposed = true; string xyName = "Distortion UV Speed"; string zwName = "Distortion UV Amount"; string groupName = "Volumetric Settings.Distortion Map"; >;
float4 lightMultipliers < bool exposed = true; string xName = "HDR Multiplier"; string yName = "Scattered Light Multiplier"; string zName = "Indirect Light Multiplier"; string groupName = "Volumetric Settings.Lighting.Default"; string control = "Slider"; float4 range = {0, 10, 0.01, 2}; > = float4(1.0, 0.0, 0.0, 0.0);
float4 lightMultipliersEnvDependent < bool exposed = true; string xName = "HDR Multiplier"; string yName = "Scattered Light Multiplier"; string zName = "Indirect Light Multiplier"; string groupName = "Volumetric Settings.Lighting.Weather Dependent"; string control = "Slider"; float4 range = {0, 10, 0.01, 2}; > = float4(1.0, 0.0, 0.0, 0.0);
float3 selfIllumLight < bool exposed = true; string name = "Self Illum Light"; string desc = "Coloured Self Illumination Light"; string control = "ColorPicker"; string groupName = "Volumetric Settings.Lighting"; >;
float4 FreshnelColor < bool exposed = true; string name = "Freshnel Color"; string control = "ColorPicker"; string alphaMode = "None"; string groupName = "Volumetric Settings.Alpha Freshnel"; > = float4(1.0, 1.0, 1.0, 1.0);
float4 alphaFadeAmountFresnel < bool exposed = true; string xName = "Fade Min Alpha"; string yName = "Alpha Trim Amount"; string zName = "Fresnel Falloff"; string wName = "Fresnel Offset"; string xGroupName = "Volumetric Settings.Other"; string yGroupName = "Volumetric Settings.Alpha Trim"; string zwGroupName = "Volumetric Settings.Alpha Freshnel"; > = float4(1.0, 0.0, 1.0, 0.0);
float softFactor < bool exposed = true; string name = "Soft Factor"; string groupName = "Volumetric Settings.Other"; > = 1.0;
float fadeMinDistance < bool exposed = true; string name = "Fade Min Distance"; string groupName = "Volumetric Settings.Other"; > = 0.01;
float fadeMaxDistance < bool exposed = true; string name = "Fade Max Distance"; string groupName = "Volumetric Settings.Other"; > = 1.0;
float Fire_UV_speed_X < bool exposed = true; string name = "Fire UV Speed X"; string groupName = "Volumetric Settings.Fire Map"; >;
float Fire_UV_speed_Y < bool exposed = true; string name = "Fire UV Speed Y"; string groupName = "Volumetric Settings.Fire Map"; >;
float Fire_distortion_X < bool exposed = true; string name = "Fire Distortion X"; string groupName = "Volumetric Settings.Fire Map"; >;
float Fire_distortion_Y < bool exposed = true; string name = "Fire Distortion Y"; string groupName = "Volumetric Settings.Fire Map"; >;
float fireAlphaTrim < bool exposed = true; string name = "Fire Alpha Trim"; string groupName = "Volumetric Settings.Fire Map"; > = 1.0;
float fireMult < bool exposed = true; string name = "Fire Brightness Mult"; string groupName = "Volumetric Settings.Fire Map"; > = 1.0;
float Mask_UV_speed_X < bool exposed = true; string name = "Mask UV Speed X"; string groupName = "Volumetric Settings.Fire Map"; >;
float Mask_UV_speed_Y < bool exposed = true; string name = "Mask UV Speed Y"; string groupName = "Volumetric Settings.Fire Map"; >;

// --- selection variables ($Selection) ---
shared selection bool g_writeGBufferVelocity : WriteGBufferVelocity = false : [true, false];
shared selection int g_maxAnisotropy : MaxAnisotropy = 1 : [16, 8, 4, 2, 1];
shared selection int g_mipMapLodBias : MipMapLodBias = 0 : [0, 1, 2];
shared selection StateColorMask g_shadowColorWriteMask : ShadowColorWriteMask = ALL : [ALL, NONE];
shared selection bool g_useSlopeScaledDepthBias : UseSlopeScaledDepthBias = false : [true, false];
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
selection int texAddressMode < bool exposed = true; string name = "Texture Address Mode"; string desc = "D3D Texture Adress Mode"; string groupName = "Material Settings.Shading"; string control = "ComboBox"; string values = "('Wrap', 1);
('Mirror', 2);
('Clamp', 3);"; > = 1 : [1, 2, 3];
selection int g_offscreenMode = 0 : [0, 1, 2];
selection int g_particleTransparencyMode = 0 : [0, 1];
selection bool g_tracer = false : [false, true];
selection bool g_isScreenSpace = false : [false, true];
selection bool enableLighting < bool exposed = true; string name = "Enable Lighting"; string desc = "Enable lighting for smoke, sand, etc."; string groupName = "Volumetric Settings.Lighting"; > = false : [true, false];
selection bool alphaFreshnelEnable < bool exposed = true; string name = "Use Alpha Freshnel"; string groupName = "Volumetric Settings"; string groupName = "Volumetric Settings.Alpha Freshnel"; > = false : [true, false];
selection bool alphaAdditiveEnable < bool exposed = true; string name = "Use Alpha Trim"; string groupName = "Volumetric Settings.Alpha Trim"; > = false : [true, false];

shared Texture2D g_GBufferChannel0 : GBufferChannel0;
shared Texture2D g_GBufferChannel1 : GBufferChannel1;
shared Texture2D g_GBufferChannel2 : GBufferChannel2;
shared Texture2D g_GBufferChannel3 : GBufferChannel3;
shared Texture2D g_PMREM : PMREM;
shared Texture2D g_EnvBRDFLut : EnvBRDFLut;
shared Texture2D g_normalsGGXRough : NormalsGGXRough;
shared Texture2D g_hierarchicalZMap : HierarchicalZMap;
shared Texture2D g_staticDirtNormalMap : StaticDirtNormal;
shared Texture2D g_hammersleyLUT : HammersleyLUT;
shared Texture2D g_noiseMap : NoiseMap;
shared Texture2D g_blueNoiseMap : BlueNoiseMap;
shared Texture2D g_ditherMap : DitherMap;
shared Texture2D g_bitwiseLUTMap : BitwiseLUTMap;
shared Texture2D g_speedTreeMaterialsMap : SpeedTreeMaterials;
shared Texture2D g_speedTreePropertyAtlas : SpeedTreeProperties;
shared Texture2D g_ssShadowMap : ShadowScreenSpaceMap;
shared Texture2D g_depthBasedEffectsTexture : DepthBasedEffectsTexture;
shared Texture2D g_SSRMap : SSRmap;
shared Texture2D g_SSRSourceMap : SSRSourcemap;
shared Texture2D g_asmIndexTexture : AsmIndexTexture;
shared Texture2D g_asmDistantIndexTexture : AsmDistantIndexTexture;
shared Texture2D g_asmDemTexture : AsmDemTexture;
shared Texture2D g_asmDepthAtlasTexture : AsmDepthAtlasTexture;
shared Texture2D g_vsmDepthAtlasTexture : VsmDepthAtlasTexture;
shared Texture3D g_shGrid3D : SHGrid;
shared Texture3D g_localLightsFrustum : LocalLightsFrustum;
StructuredBuffer g_lightIndexList : LightIndexList;
Buffer g_instancingStream : InstancingStream;
shared Texture2D g_forceFieldTexture : ForceFieldTexture;
shared Texture2D g_forceFieldPrevTexture : ForceFieldPrevTexture;
shared Texture2D g_atlasTilesHM : TerrainAtlasHM;
shared Texture2D g_atlasIndirectHM : TerrainAtlasIndirectHM;
shared Texture2D g_lastFrameAvgLumMap : LastFrameAvgLumMap;
shared Texture2D g_avgLumTex : AvgLumMap;
Texture2D g_cloudsShadowMap0 < bool exposed = true; >;
Texture2D g_cloudsShadowMap1 < bool exposed = true; >;
Texture2D g_particlesScalerRT;
Texture2D g_particlesOverdrawRT;
Texture2D g_colorRT;
Buffer g_particlesContours;
Texture2D g_primaryParticleAtlas;
Texture2D g_lightmapsParticleAtlas;
texture2D diffuseMap < bool exposed = true; string name = "Diffuse Map"; string desc = "The albedo map for the material"; string groupName = "Volumetric Settings.Diffuse Map"; >;
Texture2D distortionMap < bool exposed = true; string name = "Distortion Map"; string desc = "The distortion map for the material"; string groupName = "Volumetric Settings.Distortion Map"; >;
Texture2D fireMap < bool exposed = true; string name = "Fire Map"; string groupName = "Volumetric Settings.Fire Map"; >;
Texture2D fireMaskMap < bool exposed = true; string name = "Fire Mask Map"; string groupName = "Volumetric Settings.Fire Map"; >;

#define FXO_BLEND(x0) (x0 < 6) ? (x0 < 3) ? (x0 < 2) ? ZERO : ONE : (x0 < 4) ? SRC_COLOR : (x0 < 5) ? INV_SRC_COLOR : SRC_ALPHA : (x0 < 9) ? (x0 < 7) ? INV_SRC_ALPHA : (x0 < 8) ? DEST_ALPHA : INV_DEST_ALPHA : (x0 < 10) ? DEST_COLOR : (x0 < 11) ? INV_DEST_COLOR : SRC_ALPHA_SAT
#define FXO_BLENDALPHA(x0) (x0 < 6) ? (x0 < 3) ? (x0 < 2) ? ZERO : ONE : (x0 < 4) ? SRC_ALPHA : (x0 < 5) ? INV_SRC_ALPHA : SRC_ALPHA : (x0 < 9) ? (x0 < 7) ? INV_SRC_ALPHA : (x0 < 8) ? DEST_ALPHA : INV_DEST_ALPHA : (x0 < 10) ? DEST_ALPHA : (x0 < 11) ? INV_DEST_ALPHA : SRC_ALPHA_SAT

sampler diffuseSampler = sampler_state
{
    Texture = diffuseMap;
    SamplerState = SamplerState {
        AddressU = (texAddressMode == 1) ? WRAP : (texAddressMode == 2) ? MIRROR : CLAMP;
        AddressV = (texAddressMode == 1) ? WRAP : (texAddressMode == 2) ? MIRROR : CLAMP;
        AddressW = (texAddressMode == 1) ? WRAP : (texAddressMode == 2) ? MIRROR : CLAMP;
        MinFilter = ANISOTROPIC;
        MagFilter = LINEAR;
        MipFilter = LINEAR;
        MaxAnisotropy = g_maxAnisotropy;
        MipLODBias = 0.0;
    };
};

sampler distortionSampler = sampler_state
{
    Texture = distortionMap;
    SamplerState = SamplerState {
        AddressU = (texAddressMode == 1) ? WRAP : (texAddressMode == 2) ? MIRROR : CLAMP;
        AddressV = (texAddressMode == 1) ? WRAP : (texAddressMode == 2) ? MIRROR : CLAMP;
        AddressW = (texAddressMode == 1) ? WRAP : (texAddressMode == 2) ? MIRROR : CLAMP;
        MinFilter = ANISOTROPIC;
        MagFilter = LINEAR;
        MipFilter = LINEAR;
        MaxAnisotropy = g_maxAnisotropy;
        MipLODBias = 0.0;
    };
};

sampler fireSampler = sampler_state
{
    Texture = fireMap;
    SamplerState = SamplerState {
        AddressU = (texAddressMode == 1) ? WRAP : (texAddressMode == 2) ? MIRROR : CLAMP;
        AddressV = (texAddressMode == 1) ? WRAP : (texAddressMode == 2) ? MIRROR : CLAMP;
        AddressW = (texAddressMode == 1) ? WRAP : (texAddressMode == 2) ? MIRROR : CLAMP;
        MinFilter = ANISOTROPIC;
        MagFilter = LINEAR;
        MipFilter = LINEAR;
        MaxAnisotropy = g_maxAnisotropy;
        MipLODBias = 0.0;
    };
};

sampler fireMaskSampler = sampler_state
{
    Texture = fireMaskMap;
    SamplerState = SamplerState {
        AddressU = (texAddressMode == 1) ? WRAP : (texAddressMode == 2) ? MIRROR : CLAMP;
        AddressV = (texAddressMode == 1) ? WRAP : (texAddressMode == 2) ? MIRROR : CLAMP;
        AddressW = (texAddressMode == 1) ? WRAP : (texAddressMode == 2) ? MIRROR : CLAMP;
        MinFilter = ANISOTROPIC;
        MagFilter = LINEAR;
        MipFilter = LINEAR;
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

struct VS_OUTPUT
{
    float4 sv_position0 : SV_Position0;
    float4 texcoord0 : TEXCOORD0;
    float2 texcoord1 : TEXCOORD1;
    float2 texcoord5 : TEXCOORD5;
    float4 texcoord6 : TEXCOORD6;
    float4 texcoord2 : TEXCOORD2;
    float4 texcoord3 : TEXCOORD3;
    float texcoord4 : TEXCOORD4;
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
    float2 texcoord1 : TEXCOORD1;
};

VS_OUTPUT fxo_entry0(VS_INPUT input, uniform bool AlphaFreshnelEnable, uniform bool EnableLighting)
{
    VS_OUTPUT output;
    float3 sum = input.position0.w * g_world[3].xyz + mul(input.position0.xyz, (float3x3)g_world);
    float4 transformed = mul(float4(sum, 1.0), g_viewProjMat);
    float value3 = g_enableEnvironmentDependentEmission ? lightMultipliersEnvDependent.x : lightMultipliers.x;
    float4 factor = saturate((sum.xzxz - g_fogParams.m_innerBB) * g_fogParams.m_outerBB);
    float2 value8 = max(factor.yw, factor.xz);
    float3 sum1 = sum - g_fogParams.m_centerPosition.xyz;
    float value9 = 0.0 != g_fogParams.m_colorEdgeFog.w ? max(value8.y, value8.x)
        * saturate((g_fogParams.m_scatterStartEnabled.z - sum.y * 0.001) * g_fogParams.m_scatterStartEnabled.w) : 0.0;
    float product1 = (0.001 < abs(sum1.y) ? sum1.y : 0.001) * g_fogParams.m_densityHeightFalloffDistance.y;
    float ratio = (1.0 - exp2(-product1)) * g_fogParamsView.x / product1;
    float dotProduct = dot(sum1, sum1);
    float product2 = dotProduct * rsqrt(dotProduct);
    float factor1 = saturate(dot(normalize(sum1), -g_sunLight.m_dir));
    float blended = lerp(1.0 - min(exp2(-(max(product2 - g_fogParams.m_scatterStartEnabled.x, 0.0) * ratio)), 1.0),
        1.0, value9);
    float blended1 = lerp(1.0
        - min(exp2(-(max(product2 - g_fogParams.m_densityHeightFalloffDistance.z, 0.0) * ratio)), 1.0), 1.0, value9);

    output.sv_position0 = float4(transformed.xy, transformed.z - diffuseUVSpeedAlphaOffset.w, transformed.w);
    output.texcoord1 = g_time.x * distortion_UV_Speed_Amount.xy + input.texcoord0;
    output.texcoord5 = float2(g_time.x * Mask_UV_speed_X + input.texcoord1.x, g_time.x * Mask_UV_speed_Y
        + input.texcoord1.y);
    output.texcoord3 = float4((g_fogParams.m_colorEdgeFog.xyz * blended1 + blended
        * (pow(factor1, max(g_fogParams.m_scatterColorSunExp.w, 0.0001)) * g_fogParams.m_scatterColorSunExp.xyz))
        * g_fogParams.m_scatterStartEnabled.y, 1.0 - blended1 * g_fogParams.m_scatterStartEnabled.y);
    output.texcoord4 = transformed.w;

    float power;
    float2 value4;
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
            value4 = g_enableEnvironmentDependentEmission ? lightMultipliersEnvDependent.yz : lightMultipliers.yz;
            product = value4.x * (g_HDRParams.y * g_sunLight.m_color.xyz);
        }

        if (AlphaFreshnelEnable)
        {
            float3 direction1 = normalize(g_cameraPos.xyz - sum);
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

    float value5;

    if (!EnableLighting)
    {
        value5 = TintlColor.x;
    }
    else
    {
        value5 = product.x + max(dot(g_sh9[0], float4(1.0, direction)), 0.0001) * value4.y + selfIllumLight.x;
    }

    float value6;

    if (!EnableLighting)
    {
        value6 = TintlColor.y;
    }
    else
    {
        value6 = product.y + max(dot(g_sh9[1], float4(1.0, direction)), 0.0001) * value4.y + selfIllumLight.y;
    }

    float value7;

    if (!EnableLighting)
    {
        value7 = TintlColor.z;
    }
    else
    {
        value7 = product.z + max(dot(g_sh9[2], float4(1.0, direction)), 0.0001) * value4.y + selfIllumLight.z;
    }

    float3 value10;

    if (AlphaFreshnelEnable)
    {
        value10 = lerp(input.color0.xyz, FreshnelColor.xyz, power);
    }
    else
    {
        value10 = input.color0.xyz;
    }

    float value11;

    if (AlphaFreshnelEnable)
    {
        value11 = lerp(input.color0.w, -input.color0.w * alphaFadeAmountFresnel.w, power);
    }
    else
    {
        value11 = input.color0.w;
    }

    float product3 = value10.x * value5;

    if (EnableLighting)
    {
        product3 *= TintlColor.x;
    }

    float product4 = value10.y * value6;

    if (EnableLighting)
    {
        product4 *= TintlColor.y;
    }

    float product5 = value10.z * value7;

    if (EnableLighting)
    {
        product5 *= TintlColor.z;
    }

    output.texcoord2 = float4(value3 * product3, value3 * product4, value3 * product5, value11 * TintlColor.w);

    float sum2 = diffuseUVSpeedAlphaOffset.z - value11;
    float2 product6 = abs(sum2) * distortion_UV_Speed_Amount.zw;
    float product7 = abs(sum2) * Fire_distortion_X;
    float product8 = abs(sum2) * Fire_distortion_Y;

    output.texcoord0 = float4(product6 * 0.5 + (g_time.x * diffuseUVSpeedAlphaOffset.xy + input.texcoord0), -product6);
    output.texcoord6 = float4(product7 * 0.5 + (g_time.x * Fire_UV_speed_X + input.texcoord0.x), product8 * 0.5
        + (g_time.x * Fire_UV_speed_Y + input.texcoord0.y), -product7, -product8);

    return output;
}

PS_OUTPUT fxo_entry1(VS_OUTPUT input, uniform bool AlphaAdditiveEnable)
{
    PS_OUTPUT output;
    float4 distortionMapSample = tex2D(distortionSampler, input.texcoord1);
    float4 diffuseMapSample = tex2D(diffuseSampler, distortionMapSample.xy * input.texcoord0.zw + input.texcoord0.xy);
    float4 fireMapSample = tex2D(fireSampler, distortionMapSample.xy * input.texcoord6.zw + input.texcoord6.xy);
    float3 power = pow(fireMapSample.xyz, g_gammaCorrection.x);
    float4 fireMaskMapSample = tex2D(fireMaskSampler, input.texcoord5);
    float product = (fireMapSample.w + fireMaskMapSample.w - 1.0) * fireAlphaTrim;
    float2 product1 = input.sv_position0.xy * g_screen.zw;
    float factor = saturate(1.0 / max(softFactor, 0.0001)
        * (tex2Dlod(g_hierarchicalZMapSampler, float4(product1, 0.0, 0.0)).x * g_farNearPlane.x - input.texcoord4));
    float product2 = saturate(saturate((input.texcoord4 - fadeMinDistance) / (fadeMaxDistance - fadeMinDistance))
        + alphaFadeAmountFresnel.x) * input.texcoord2.w * factor;

    output.sv_target0.xyz = (input.texcoord2.xyz * pow(diffuseMapSample.xyz, g_gammaCorrection.x)
        + fireMaskMapSample.xyz * (saturate(product) * power) * fireMult) * input.texcoord3.w + input.texcoord3.xyz;

    if (AlphaAdditiveEnable)
    {
        output.sv_target0.w = saturate((product2 + diffuseMapSample.w - 1.0) * alphaFadeAmountFresnel.y);
    }
    else
    {
        output.sv_target0.w = saturate(diffuseMapSample.w * product2);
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
            SrcBlend = FXO_BLEND(srcBlend);
            DestBlend = FXO_BLEND(destBlend);
            BlendOp = ADD;
            SrcBlendAlpha = FXO_BLENDALPHA(srcBlend);
            DestBlendAlpha = FXO_BLENDALPHA(destBlend);
            BlendOpAlpha = ADD;
            DepthAccess = READ;
            DepthBias = 0.0;
            SlopeScaledDepthBias = 0.0;
            DepthFunc = GEQUAL;
            CullMode = (doubleSided) ? NONE : CCW;
            FillMode = SOLID;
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
        VertexShader = compile vs_4_0 fxo_entry0(alphaFreshnelEnable, enableLighting);
        PixelShader = compile ps_4_0 fxo_entry1(alphaAdditiveEnable);
    }
}

