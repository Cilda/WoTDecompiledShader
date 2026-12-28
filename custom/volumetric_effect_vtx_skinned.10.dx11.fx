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

ubuffer Bones
{
    float4 g_world[768] : WorldPalette;
};

// --- loose global constants ($Globals) ---
int4 g_instancingParams : InstancingParams;
float2 g_FSQuadTCAdjust;
bool dynamicObject < bool exposed = true; string name = "Dynamic Object"; string desc = "Whether this material should be treated as part of a dynamic object or not"; string groupName = "Material Settings.Params"; >;
bool applyOverlay < string name = "Apply overlay material"; string groupName = "Material Settings.Params"; >;
float g_prevWorldOffset : PrevWorldOffset;
int alphaReference < bool exposed = true; string name = "Reference Value"; string desc = "The alpha value cut-off value"; string groupName = "Material Settings.Alpha Test"; float4 range = {0, 255, 1, 0}; >;
float g_ditherCoeff < bool exposed = true; string Name = "Dithering coefficient"; string GroupName = "Dithering"; float4 range = {0, 100, 1, 1}; > = 100.0;
float g_ditherMultiplier < bool exposed = true; > = 1.0;
float4 TintlColor < bool exposed = true; string name = "Tint Color"; string groupName = "Volumetric Settings.Diffuse Map"; string control = "ColorPicker"; string alphaMode = "Alpha"; > = float4(1.0, 1.0, 1.0, 1.0);
float4 diffuseUVTilling < bool exposed = true; string xyName = "Dffuse UV Tilling"; string desc = "Dffuse UV Tilling"; string xyGroupName = "Volumetric Settings.Diffuse Map"; > = float4(1.0, 1.0, 0.0, 0.0);
float4 diffuseUVSpeedAlphaOffset < bool exposed = true; string xyName = "Diffuse UV Speed"; string zName = "Distortion Vertex Alpha Modulate"; string wName = "Camera Offset"; string xyGroupName = "Volumetric Settings.Diffuse Map"; string zGroupName = "Volumetric Settings.Distortion Map"; string wGroupName = "Volumetric Settings.Other"; >;
float softBordersLeft < bool exposed = true; string name = "Soft Border Left"; string groupName = "Volumetric Settings.Soft Border"; float4 range = {0, 2, 0.01, 2}; >;
float softBordersRight < bool exposed = true; string name = "Soft Border Right"; string groupName = "Volumetric Settings.Soft Border"; float4 range = {0, 2, 0.01, 2}; >;
float softBordersTop < bool exposed = true; string name = "Soft Border Top"; string groupName = "Volumetric Settings.Soft Border"; float4 range = {0, 2, 0.01, 2}; >;
float softBordersBot < bool exposed = true; string name = "Soft Border Bot"; string groupName = "Volumetric Settings.Soft Border"; float4 range = {0, 2, 0.01, 2}; >;
float4 distortion_UV_Speed_Amount < bool exposed = true; string xyName = "Distortion UV Speed"; string zwName = "Distortion UV Amount"; string groupName = "Volumetric Settings.Distortion Map"; >;
bool enableLighting < bool exposed = true; string name = "Enable Lighting"; string desc = "Enable lighting for smoke, sand, etc."; string groupName = "Volumetric Settings.Lighting"; >;
float4 lightMultipliers < bool exposed = true; string xName = "HDR Multiplier"; string yName = "Scattered Light Multiplier"; string zName = "Indirect Light Multiplier"; string groupName = "Volumetric Settings.Lighting.Default"; string control = "Slider"; float4 range = {0, 10, 0.01, 2}; > = float4(1.0, 0.0, 0.0, 0.0);
float4 lightMultipliersEnvDependent < bool exposed = true; string xName = "HDR Multiplier"; string yName = "Scattered Light Multiplier"; string zName = "Indirect Light Multiplier"; string groupName = "Volumetric Settings.Lighting.Weather Dependent"; string control = "Slider"; float4 range = {0, 10, 0.01, 2}; > = float4(1.0, 0.0, 0.0, 0.0);
float forwardMultiplier < bool exposed = true; string Name = "Forward Multiplier"; string groupName = "Volumetric Settings.Lighting"; > = 1.0;
float3 selfIllumLight < bool exposed = true; string name = "Self Illum Light"; string desc = "Coloured Self Illumination Light"; string groupName = "Volumetric Settings.Lighting"; string control = "ColorPicker"; >;
bool alphaFreshnelEnable < bool exposed = true; string name = "Useb Alpha Freshnel"; string groupName = "Volumetric Settings.Alpha Freshnel"; >;
float4 FreshnelColor < bool exposed = true; string name = "Freshnel Color"; string groupName = "Volumetric Settings.Alpha Freshnel"; string control = "ColorPicker"; string alphaMode = "None"; > = float4(1.0, 1.0, 1.0, 1.0);
bool alphaAdditiveEnable < bool exposed = true; string name = "Use Alpha Trim"; string groupName = "Volumetric Settings.Alpha Trim"; >;
float4 alphaFadeAmountFresnel < bool exposed = true; string xName = "Fade Min Alpha"; string yName = "Alpha Trim Amount"; string zName = "Fresnel Falloff"; string wName = "Fresnel Offset"; string xGroupName = "Volumetric Settings.Other"; string yGroupName = "Volumetric Settings.Alpha Trim"; string zwGroupName = "Volumetric Settings.Alpha Freshnel"; > = float4(1.0, 0.0, 1.0, 0.0);
float softFactor < bool exposed = true; string name = "Soft Factor"; string groupName = "Volumetric Settings.Other"; > = 1.0;
float fadeMinDistance < bool exposed = true; string name = "Fade Min Distance"; string groupName = "Volumetric Settings.Other"; > = 0.01;
float fadeMaxDistance < bool exposed = true; string name = "Fade Max Distance"; string groupName = "Volumetric Settings.Other"; > = 1.0;
bool g_useTime < bool exposed = true; string name = "Use Time"; string groupName = "Volumetric Settings.Other"; > = true;
float fogAdjustBlend < bool exposed = true; string name = "Fog Adjust Blend"; string groupName = "Fog Settings"; string control = "Slider"; string desc = "Влияние тумана, настроенного в Environment:

0 - туман влияет на эффект в полной мере
(рекомендуется для non-emissive эффектов - дымы, туманы etc).

1 - настройки тумана игнорируются эффектом 
(рекомендуется для emissive эффектов, например пламени)"; float4 range = {0, 1, 0.01, 2}; >;
float fogAdjustBlendforward < bool exposed = true; string name = "Fog Adjust Blend Forward"; string groupName = "Fog Settings"; string control = "Slider"; string desc = "Fog Adjust Blend используется как для Deferred так и для Forward пресета, если Fog Adjust Blend Forward = 0
Если Fog Adjust Blend Forward выше 0 то для Forward пресета будет использовано значение из поля Fog Adjust Blend Forward"; float4 range = {0, 1, 0.01, 2}; >;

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
selection bool useSoftEdges < bool exposed = true; string name = "Use Soft Edges"; string groupName = "Volumetric Settings.Soft Border"; > = false : [true, false];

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
texture2D diffuseMap < bool exposed = true; string name = "Diffuse Map"; string desc = "The albedo map for the material"; string groupName = "Volumetric Settings.Diffuse Map"; >;
Texture2D distortionMap < bool exposed = true; string name = "Distortion Map"; string desc = "The distortion map for the material"; string groupName = "Volumetric Settings.Distortion Map"; >;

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
        MipLODBias = (g_mipMapLodBias == 0) ? 0.0 : (g_mipMapLodBias == 1) ? -0.1 : -1.0;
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
        MipLODBias = (g_mipMapLodBias == 0) ? 0.0 : (g_mipMapLodBias == 1) ? -0.1 : -1.0;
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
    float texcoord4 : TEXCOORD4;
    float4 texcoord2 : TEXCOORD2;
    float4 texcoord3 : TEXCOORD3;
    float2 texcoord5 : TEXCOORD5;
};

struct PS_OUTPUT
{
    float4 sv_target0 : SV_Target0;
};

struct VS_INPUT
{
    float4 position0 : POSITION0;
    float3 blendindices0 : BLENDINDICES0;
    float2 blendweight0 : BLENDWEIGHT0;
    uint normal0 : NORMAL0;
    float4 color0 : COLOR0;
    float2 texcoord0 : TEXCOORD0;
};

VS_OUTPUT fxo_entry0(VS_INPUT input)
{
    VS_OUTPUT output;
    float sum = 1.0 - input.blendweight0.y - input.blendweight0.x;
    int3 value = int3(input.blendindices0 * 255.0);
    float4 world = g_world[value.y];
    int4 value1 = value.xxyy + int4(1, 2, 1, 2);
    float4 world1 = g_world[value1.z];
    float4 world2 = g_world[value1.w];
    float4 world3 = g_world[value.x];
    float4 world4 = g_world[value1.x];
    float4 world5 = g_world[value1.y];
    float4 world6 = g_world[value.z];
    int2 value2 = value.z + int2(1, 2);
    float4 world7 = g_world[value2.x];
    float4 world8 = g_world[value2.y];
    float sum1 = dot(world6, input.position0) * sum
        + (dot(world3, input.position0) * input.blendweight0.x + dot(world, input.position0) * input.blendweight0.y);
    float sum2 = dot(world7, input.position0) * sum
        + (dot(world4, input.position0) * input.blendweight0.x + dot(world1, input.position0) * input.blendweight0.y);
    float sum3 = dot(world8, input.position0) * sum
        + (dot(world5, input.position0) * input.blendweight0.x + dot(world2, input.position0) * input.blendweight0.y);
    float4 transformed = mul(float4(float3(sum1, sum2, sum3), 1.0), g_viewProjMat);
    float sum4 = float(input.normal0 & 255u) * 0.007874016 - 1.0;
    float sum5 = float(input.normal0 >> 8u & 255u) * 0.007874016 - 1.0;
    float sum6 = float(input.normal0 >> 16u & 255u) * 0.007874016 - 1.0;
    float product = dot(world.xyz, float3(sum4, sum5, sum6)) * input.blendweight0.y;
    float dotProduct = dot(world3.xyz, float3(sum4, sum5, sum6));
    float dotProduct1 = dot(world6.xyz, float3(sum4, sum5, sum6));
    float sum7 = dot(world4.xyz, float3(sum4, sum5, sum6)) * input.blendweight0.x
        + dot(world1.xyz, float3(sum4, sum5, sum6)) * input.blendweight0.y;
    float sum8 = dot(world5.xyz, float3(sum4, sum5, sum6)) * input.blendweight0.x
        + dot(world2.xyz, float3(sum4, sum5, sum6)) * input.blendweight0.y;
    float3 direction = normalize(float3(dot(world7.xyz, float3(sum4, sum5, sum6)) * sum + sum7,
        dot(world8.xyz, float3(sum4, sum5, sum6)) * sum + sum8, dotProduct1 * sum
        + (dotProduct * input.blendweight0.x + product)));
    float power = pow(1.0 - abs(dot(normalize(float3(g_cameraPos.x - sum1, g_cameraPos.y - sum2, g_cameraPos.z
        - sum3)).yzx, direction)), alphaFadeAmountFresnel.z);
    float3 value3 = alphaFreshnelEnable ? lerp(input.color0.xyz, FreshnelColor.xyz, power) : input.color0.xyz;
    float value4 = alphaFreshnelEnable ? lerp(input.color0.w, -input.color0.w * alphaFadeAmountFresnel.w, power)
        : input.color0.w;
    float2 product1 = abs(diffuseUVSpeedAlphaOffset.z - value4) * distortion_UV_Speed_Amount.zw;
    float2 product2 = input.texcoord0 * diffuseUVTilling.xy;
    float2 product3 = input.texcoord0 * diffuseUVTilling.xy;
    float3 value5 = g_enableEnvironmentDependentEmission ? lightMultipliersEnvDependent.xyz : lightMultipliers.xyz;
    float3 product4 = value5.y * (g_HDRParams.y * g_sunLight.m_color.xyz);
    float sum9 = product4.x + max(dot(g_sh9[0], float4(1.0, direction)), 0.0001) * value5.z + selfIllumLight.x;
    float sum10 = product4.y + max(dot(g_sh9[1], float4(1.0, direction)), 0.0001) * value5.z + selfIllumLight.y;
    float sum11 = product4.z + max(dot(g_sh9[2], float4(1.0, direction)), 0.0001) * value5.z + selfIllumLight.z;
    float2 value6 = max(saturate((sum3 - g_fogParams.m_innerBB.yw) * g_fogParams.m_outerBB.yw),
        saturate((sum1 - g_fogParams.m_innerBB.xz) * g_fogParams.m_outerBB.xz));
    float sum12 = sum1 - g_fogParams.m_centerPosition.x;
    float sum13 = sum2 - g_fogParams.m_centerPosition.y;
    float sum14 = sum3 - g_fogParams.m_centerPosition.z;
    float value7 = 0.0 != g_fogParams.m_colorEdgeFog.w
        ? saturate((g_fogParams.m_scatterStartEnabled.z - sum2 * 0.001) * g_fogParams.m_scatterStartEnabled.w)
        * max(value6.y, value6.x) : 0.0;
    float product5 = (0.001 < abs(sum13) ? sum13 : 0.001) * g_fogParams.m_densityHeightFalloffDistance.y;
    float ratio = (1.0 - exp2(-product5)) * g_fogParamsView.x / product5;
    float dotProduct2 = dot(float3(sum12, sum13, sum14), float3(sum12, sum13, sum14));
    float product6 = dotProduct2 * rsqrt(dotProduct2);
    float factor = saturate(dot(normalize(float3(sum12, sum13, sum14)), -g_sunLight.m_dir));
    float blended = lerp(1.0 - min(exp2(-(ratio * max(product6 - g_fogParams.m_scatterStartEnabled.x, 0.0))), 1.0),
        1.0, value7);
    float blended1 = lerp(1.0
        - min(exp2(-(max(product6 - g_fogParams.m_densityHeightFalloffDistance.z, 0.0) * ratio)), 1.0), 1.0, value7);

    output.sv_position0 = float4(transformed.xy, transformed.z - diffuseUVSpeedAlphaOffset.w, transformed.w);
    output.texcoord0 = float4(product1 * 0.5
        + (g_useTime ? g_time.x * diffuseUVSpeedAlphaOffset.xy + product3 : product2 + diffuseUVSpeedAlphaOffset.xy),
        -product1);
    output.texcoord1 = g_useTime ? g_time.x * distortion_UV_Speed_Amount.xy + product3 : product2
        + distortion_UV_Speed_Amount.xy;
    output.texcoord4 = transformed.w;
    output.texcoord2 = float4(value5.x
        * ((enableLighting ? float3(sum9 * value3.x, sum10 * value3.y, sum11 * value3.z) : value3) * TintlColor.xyz),
        value4 * TintlColor.w);
    output.texcoord3 = float4((g_fogParams.m_colorEdgeFog.xyz * blended1 + blended
        * (pow(factor, max(g_fogParams.m_scatterColorSunExp.w, 0.0001)) * g_fogParams.m_scatterColorSunExp.xyz))
        * g_fogParams.m_scatterStartEnabled.y, 1.0 - blended1 * g_fogParams.m_scatterStartEnabled.y);
    output.texcoord5 = saturate(input.texcoord0);

    return output;
}

PS_OUTPUT fxo_entry1(VS_OUTPUT input, uniform int DestBlend, uniform bool UseSoftEdges)
{
    PS_OUTPUT output;
    float2 product = input.sv_position0.xy * g_screen.zw;
    float factor = saturate(1.0 / max(softFactor, 0.0001)
        * (tex2Dlod(g_hierarchicalZMapSampler, float4(product, 0.0, 0.0)).x * g_farNearPlane.x - input.texcoord4));
    float product1 = saturate(saturate((input.texcoord4 - fadeMinDistance) / (fadeMaxDistance - fadeMinDistance))
        + alphaFadeAmountFresnel.x) * input.texcoord2.w;
    float4 diffuseMapSample = tex2D(diffuseSampler, tex2D(distortionSampler, input.texcoord1).xy * input.texcoord0.zw
        + input.texcoord0.xy);
    float sum = product1 * factor + diffuseMapSample.w;
    float product2 = diffuseMapSample.w * (factor * product1);
    float3 product3 = pow(diffuseMapSample.xyz, g_gammaCorrection.x) * input.texcoord2.xyz;
    float3 product4 = product3 * g_volumetricEffectsMul;
    float product5 = g_ditherCoeff * 0.01
        * (alphaAdditiveEnable ? saturate((sum - 1.0) * alphaFadeAmountFresnel.y) : saturate(product2));
    float sum8 = 1.0 - saturate(fogAdjustBlend);
    float product7;
    float3 value;

    if (UseSoftEdges)
    {
        float sum1 = 1.0 - softBordersRight;
        float sum2 = 1.0 - softBordersBot;
        float sum3 = 1.0 - saturate((input.texcoord5.x - sum1) / (1.01 - sum1));
        float sum4 = 1.0 - saturate((input.texcoord5.y - sum2) / (1.01 - sum2));
        float2 sum5 = input.texcoord5 + 0.01;
        float sum6 = softBordersLeft + 0.01;
        float sum7 = softBordersTop + 0.01;
        float product6 = sum4 * saturate(sum5.y / sum7) * (sum3 * saturate(sum5.x / sum6));

        product7 = product6 * product6 * (3.0 - product6 * 2.0);
        value = product7 * product4;
    }
    else
    {
        value = product4;
    }

    float3 product8 = value * input.texcoord3.w;

    if (UseSoftEdges)
    {
        output.sv_target0.w = product7 * product5;
    }
    else
    {
        output.sv_target0.w = product5;
    }

    float3 value1;

    if (DestBlend != 2 && UseSoftEdges)
    {
        value1 = -product4 * product7;
    }
    else if (DestBlend != 2)
    {
        value1 = -product3 * g_volumetricEffectsMul;
    }

    if (DestBlend != 2)
    {
        output.sv_target0.xyz = sum8 * (value1 + (product8 + input.texcoord3.xyz)) + value;
    }
    else
    {
        output.sv_target0.xyz = lerp(value, product8, sum8);
    }

    return output;
}

technique ColorTransparent < int renderType = 0; int channelType = 1; bool skinned = true; bool instanced = false; bool dualUV = false; >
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
        VertexShader = compile vs_4_0 fxo_entry0();
        PixelShader = compile ps_4_0 fxo_entry1(destBlend, useSoftEdges);
    }
}

