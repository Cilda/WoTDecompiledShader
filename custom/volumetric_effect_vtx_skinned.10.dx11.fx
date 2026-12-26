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

ubuffer Bones
{
    float4 g_world[768] : WorldPalette;
};

// --- loose global constants ($Globals) ---
float2 g_FSQuadTCAdjust;
bool dynamicObject < bool exposed = true; string name = "Dynamic Object"; string desc = "Whether this material should be treated as part of a dynamic object or not"; string groupName = "Material Settings.Params"; >;
bool applyOverlay < string name = "Apply overlay material"; string groupName = "Material Settings.Params"; >;
float g_prevWorldOffset : PrevWorldOffset;
float g_ditherCoeff < bool exposed = true; string Name = "Dithering coefficient"; string GroupName = "Dithering"; float4 range = {0, 100, 1, 1}; > = 100.0;
bool g_enableVisTunnel < bool exposed = false; string name = "Enable Visibility Tunnel"; string groupName = "Visibility Tunnel"; >;
int alphaReference < bool exposed = true; string name = "Reference Value"; string desc = "The alpha value cut-off value"; string groupName = "Material Settings.Alpha Test"; float4 range = {0, 255, 1, 0}; >;
float4 TintlColor < bool exposed = true; string name = "Tint Color"; string groupName = "Volumetric Settings.Diffuse Map"; string control = "ColorPicker"; string alphaMode = "Alpha"; > = float4(1.0, 1.0, 1.0, 1.0);
float4 diffuseUVSpeedAlphaOffset < bool exposed = true; string xyName = "Diffuse UV Speed"; string zName = "Distortion Vertex Alpha Modulate"; string wName = "Camera Offset"; string xyGroupName = "Volumetric Settings.Diffuse Map"; string zGroupName = "Volumetric Settings.Distortion Map"; string wGroupName = "Volumetric Settings.Other"; >;
float4 distortion_UV_Speed_Amount < bool exposed = true; string xyName = "Distortion UV Speed"; string zwName = "Distortion UV Amount"; string groupName = "Volumetric Settings.Distortion Map"; >;
float4 lightMultipliers < bool exposed = true; string xName = "HDR Multiplier"; string yName = "Scattered Light Multiplier"; string zName = "Indirect Light Multiplier"; string groupName = "Volumetric Settings.Lighting"; > = float4(1.0, 0.0, 0.0, 0.0);
float3 selfIllumLight < bool exposed = true; string name = "Self Illum Light"; string desc = "Coloured Self Illumination Light"; string groupName = "Volumetric Settings.Lighting"; string control = "ColorPicker"; >;
float g_visibilityTunnelCompensation < bool exposed = true; string name = "Vis. Tunnel compensation"; string desc = "Amplifies the effect of the visibility tunnel. The higher the value, the more aggressively the tunnel reduces object transparency."; string groupName = "Volumetric Settings.Lighting"; > = 1.0;
float4 FreshnelColor < bool exposed = true; string name = "Freshnel Color"; string groupName = "Volumetric Settings.Alpha Freshnel"; string control = "ColorPicker"; string alphaMode = "None"; > = float4(1.0, 1.0, 1.0, 1.0);
float4 alphaFadeAmountFresnel < bool exposed = true; string xName = "Fade Min Alpha"; string yName = "Alpha Trim Amount"; string zName = "Fresnel Falloff"; string wName = "Fresnel Offset"; string xGroupName = "Volumetric Settings.Other"; string yGroupName = "Volumetric Settings.Alpha Trim"; string zwGroupName = "Volumetric Settings.Alpha Freshnel"; > = float4(1.0, 0.0, 1.0, 0.0);
float softFactor < bool exposed = true; string name = "Soft Factor"; string groupName = "Volumetric Settings.Other"; > = 1.0;
float fadeMinDistance < bool exposed = true; string name = "Fade Min Distance"; string groupName = "Volumetric Settings.Other"; > = 0.01;
float fadeMaxDistance < bool exposed = true; string name = "Fade Max Distance"; string groupName = "Volumetric Settings.Other"; > = 1.0;
float fogAdjustBlend < bool exposed = true; string name = "Fog Adjust Blend"; string groupName = "Fog Settings"; string control = "Slider"; string desc = "Влияние тумана, настроенного в Environment:

0 - туман влияет на эффект в полной мере
(рекомендуется для non-emissive эффектов - дымы, туманы etc).

1 - настройки тумана игнорируются эффектом 
(рекомендуется для emissive эффектов, например пламени)"; float4 range = {0, 1, 0.01, 2}; >;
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
selection bool enableLighting < bool exposed = true; string name = "Enable Lighting"; string desc = "Enable lighting for smoke, sand, etc."; string groupName = "Volumetric Settings.Lighting"; > = false : [true, false];
selection bool alphaFreshnelEnable < bool exposed = true; string name = "Useb Alpha Freshnel"; string groupName = "Volumetric Settings.Alpha Freshnel"; > = false : [true, false];
selection bool alphaAdditiveEnable < bool exposed = true; string name = "Use Alpha Trim"; string groupName = "Volumetric Settings.Alpha Trim"; > = false : [true, false];
selection bool g_useTime < bool exposed = true; string name = "Use Time"; string groupName = "Volumetric Settings.Other"; > = true : [true, false];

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
texture2D diffuseMap < bool exposed = true; string name = "Diffuse Map"; string desc = "The albedo map for the material"; string groupName = "Volumetric Settings.Diffuse Map"; >;
Texture2D distortionMap < bool exposed = true; string name = "Distortion Map"; string desc = "The distortion map for the material"; string groupName = "Volumetric Settings.Distortion Map"; >;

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
sampler diffuseSampler = sampler_state
{
    Texture = diffuseMap;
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

sampler distortionSampler = sampler_state
{
    Texture = distortionMap;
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

struct VS_OUTPUT
{
    float4 sv_position0 : SV_Position0;
    float4 texcoord0 : TEXCOORD0;
    float2 texcoord1 : TEXCOORD1;
    float4 texcoord2 : TEXCOORD2;
    float4 texcoord3 : TEXCOORD3;
    float4 texcoord4 : TEXCOORD4;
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

VS_OUTPUT fxo_entry0(VS_INPUT input, uniform bool AlphaFreshnelEnable, uniform bool EnableLighting,
    uniform bool UseTime)
{
    VS_OUTPUT output;
    float sum = 1.0 - input.blendweight0.y - input.blendweight0.x;
    int3 value = int3(input.blendindices0 * 255.0);
    int4 value1 = value.xxyy + int4(1, 2, 1, 2);
    int2 value2 = value.z + int2(1, 2);
    float4 world = g_world[value.x];
    float4 world1 = g_world[value1.x];
    float4 world2 = g_world[value1.y];
    float4 world3 = g_world[value.y];
    float4 world4 = g_world[value1.z];
    float4 world5 = g_world[value1.w];
    float4 world6 = g_world[value.z];
    float4 world7 = g_world[value2.x];
    float4 world8 = g_world[value2.y];
    float sum1 = dot(world6, input.position0) * sum
        + (dot(world, input.position0) * input.blendweight0.x + dot(world3, input.position0) * input.blendweight0.y);
    float sum2 = dot(world7, input.position0) * sum
        + (dot(world1, input.position0) * input.blendweight0.x + dot(world4, input.position0) * input.blendweight0.y);
    float sum3 = dot(world8, input.position0) * sum
        + (dot(world2, input.position0) * input.blendweight0.x + dot(world5, input.position0) * input.blendweight0.y);
    float4 transformed = mul(float4(float3(sum1, sum2, sum3), 1.0), g_viewProjMat);
    float2 value4;
    if (UseTime)
    {
        value4 = g_time.x * distortion_UV_Speed_Amount.xy;
    }
    else
    {
        value4 = distortion_UV_Speed_Amount.xy;
    }
    float2 value5;
    if (UseTime)
    {
        value5 = g_time.x * diffuseUVSpeedAlphaOffset.xy;
    }
    else
    {
        value5 = diffuseUVSpeedAlphaOffset.xy;
    }
    float2 value9 = max(saturate((sum3 - g_fogParams.m_innerBB.yw) * g_fogParams.m_outerBB.yw),
        saturate((sum1 - g_fogParams.m_innerBB.xz) * g_fogParams.m_outerBB.xz));
    float value10 = 0.0 != g_fogParams.m_colorEdgeFog.w
        ? saturate((g_fogParams.m_scatterStartEnabled.z - sum2 * 0.001) * g_fogParams.m_scatterStartEnabled.w)
        * max(value9.y, value9.x) : 0.0;
    float sum10 = sum1 - g_cameraPos.x;
    float sum11 = sum2 - g_cameraPos.y;
    float sum12 = sum3 - g_cameraPos.z;
    float dotProduct = dot(float3(sum10, sum11, sum12), float3(sum10, sum11, sum12));
    float product1 = (0.001 < abs(sum11) ? sum11 : 0.001) * g_fogParams.m_densityHeightFalloffDistance.y;
    float ratio = (1.0 - exp2(-product1)) * g_fogParamsView.x / product1;
    float product2 = dotProduct * rsqrt(dotProduct);
    float3 product3 = pow(saturate(dot(normalize(float3(sum10, sum11, sum12)), -g_sunLight.m_dir)),
        max(g_fogParams.m_scatterColorSunExp.w, 0.0001)) * g_fogParams.m_scatterColorSunExp.xyz;
    float product4 = max(product2 - g_fogParams.m_scatterStartEnabled.x, 0.0) * ratio;
    float blended = lerp(1.0
        - min(exp2(-(max(product2 - g_fogParams.m_densityHeightFalloffDistance.z, 0.0) * ratio)), 1.0), 1.0, value10);
    float3 product5 = (g_fogParams.m_colorEdgeFog.xyz * blended + lerp(1.0 - min(exp2(-product4), 1.0), 1.0, value10)
        * product3) * g_fogParams.m_scatterStartEnabled.y;
    float sum13 = 1.0 - blended * g_fogParams.m_scatterStartEnabled.y;
    if (g_volumetricFogParams.fogEnabled != 0u)
    {
        float3 transformed1 = mul(float4(float3(sum1, sum2, sum3), 1.0), g_jitteredViewProjMat).xyw;
        float2 factor = saturate(transformed1.xy / transformed1.z * float2(0.5, -0.5) + 0.5);
        float value11 = float(g_volumetricFogParams.fogTextureDepth);
        float sum14 = value11 * (length(float3(sum10, sum11, sum12)) / g_volumetricFogParams.fogDistance)
            / g_volumetricFogParams.curveCConst + 1.0;
        float4 volumetricFogTextureSample = g_volumetricFogTexture.SampleLevel(SS_FILTER_LINEAR_ADDRESS_CLAMP_shared,
            float3(factor, saturate(log2(sum14) * g_volumetricFogParams.curvePConst * 1.0000002 / value11)), 0.0);
        product5 = product5 * volumetricFogTextureSample.w + volumetricFogTextureSample.xyz;
        sum13 *= volumetricFogTextureSample.w;
    }
    bool condition = 0.0 != g_localFogForwardEnable.x;
    output.sv_position0 = float4(transformed.xy, transformed.z - diffuseUVSpeedAlphaOffset.w, transformed.w);
    output.texcoord1 = value4 + input.texcoord0;
    output.texcoord3 = float4(condition ? product5 * g_localFogForwardParams.w + g_localFogForwardParams.xyz
        : product5, condition ? sum13 * g_localFogForwardParams.w : sum13);
    output.texcoord4 = float4(sum1, sum2, sum3, transformed.w);
    float power;
    float3 direction, product;
    if (AlphaFreshnelEnable || EnableLighting)
    {
        float sum4 = float(input.normal0 & 255u) * 0.007874016 - 1.0;
        float sum5 = float(input.normal0 >> 8u & 255u) * 0.007874016 - 1.0;
        float sum6 = float(input.normal0 >> 16u & 255u) * 0.007874016 - 1.0;
        float sum7 = dot(world7.xyz, float3(sum4, sum5, sum6)) * sum
            + (dot(world1.xyz, float3(sum4, sum5, sum6)) * input.blendweight0.x
            + dot(world4.xyz, float3(sum4, sum5, sum6)) * input.blendweight0.y);
        float sum8 = dot(world8.xyz, float3(sum4, sum5, sum6)) * sum
            + (dot(world2.xyz, float3(sum4, sum5, sum6)) * input.blendweight0.x
            + dot(world5.xyz, float3(sum4, sum5, sum6)) * input.blendweight0.y);
        float sum9 = dot(world6.xyz, float3(sum4, sum5, sum6)) * sum
            + (dot(world.xyz, float3(sum4, sum5, sum6)) * input.blendweight0.x
            + dot(world3.xyz, float3(sum4, sum5, sum6)) * input.blendweight0.y);
        if (EnableLighting)
        {
            direction = normalize(float3(sum7, sum8, sum9));
            product = lightMultipliers.y * (g_HDRParams.y * g_sunLight.m_color.xyz);
        }
        if (AlphaFreshnelEnable)
        {
            float3 direction1 = normalize(float3(g_cameraPos.x - sum1, g_cameraPos.y - sum2, g_cameraPos.z - sum3));
            float value3;
            if (EnableLighting)
            {
                value3 = dot(direction1.yzx, direction);
            }
            else
            {
                value3 = dot(direction1, normalize(float3(sum9, sum7, sum8)));
            }
            power = pow(1.0 - abs(value3), alphaFadeAmountFresnel.z);
        }
    }
    float value6;
    if (!EnableLighting)
    {
        value6 = TintlColor.x;
    }
    else
    {
        value6 = product.x + max(dot(g_sh9[0], float4(1.0, direction)), 0.0001) * lightMultipliers.z + selfIllumLight.x;
    }
    float value7;
    if (!EnableLighting)
    {
        value7 = TintlColor.y;
    }
    else
    {
        value7 = product.y + max(dot(g_sh9[1], float4(1.0, direction)), 0.0001) * lightMultipliers.z + selfIllumLight.y;
    }
    float value8;
    if (!EnableLighting)
    {
        value8 = TintlColor.z;
    }
    else
    {
        value8 = product.z + max(dot(g_sh9[2], float4(1.0, direction)), 0.0001) * lightMultipliers.z + selfIllumLight.z;
    }
    float3 value12;
    if (AlphaFreshnelEnable)
    {
        value12 = lerp(input.color0.xyz, FreshnelColor.xyz, power);
    }
    else
    {
        value12 = input.color0.xyz;
    }
    float value13;
    if (AlphaFreshnelEnable)
    {
        value13 = lerp(input.color0.w, -input.color0.w * alphaFadeAmountFresnel.w, power);
    }
    else
    {
        value13 = input.color0.w;
    }
    float product6 = value12.x * value6;
    if (EnableLighting)
    {
        product6 *= TintlColor.x;
    }
    float product7 = value12.y * value7;
    if (EnableLighting)
    {
        product7 *= TintlColor.y;
    }
    float product8 = value12.z * value8;
    if (EnableLighting)
    {
        product8 *= TintlColor.z;
    }
    output.texcoord2 = float4(product6 * lightMultipliers.x, product7 * lightMultipliers.x, product8
        * lightMultipliers.x, value13 * TintlColor.w);
    float2 product9 = abs(diffuseUVSpeedAlphaOffset.z - value13) * distortion_UV_Speed_Amount.zw;
    output.texcoord0 = float4(product9 * 0.5 + (value5 + input.texcoord0), -product9);
    return output;
}

static const float2 fxo_table1_0[4] = {
    float2(1.0, 0.0), float2(0.0, -1.0), float2(-1.0, 0.0), float2(0.0, 1.0)
};
static const float fxo_table1_1[4] = {
    0.0, 1.0, 0.0, -1.0
};

PS_OUTPUT fxo_entry1(VS_OUTPUT input, uniform bool AlphaAdditiveEnable)
{
    PS_OUTPUT output;
    float4 diffuseMapSample = tex2D(diffuseSampler, tex2D(distortionSampler, input.texcoord1).xy * input.texcoord0.zw
        + input.texcoord0.xy);
    float factor = saturate((input.texcoord4.w - fadeMinDistance) / (fadeMaxDistance - fadeMinDistance));
    float value = max(softFactor, 0.0001);
    float2 product = input.sv_position0.xy * g_screen.zw;
    float4 hierarchicalZMapSample = tex2Dlod(g_hierarchicalZMapSampler, float4(product, 0.0, 0.0));
    float product1 = saturate(factor + alphaFadeAmountFresnel.x) * input.texcoord2.w
        * saturate(1.0 / value * (abs(hierarchicalZMapSample.x) * g_farNearPlane.x - input.texcoord4.w));
    float value1;
    if (AlphaAdditiveEnable)
    {
        value1 = saturate((product1 + diffuseMapSample.w - 1.0) * alphaFadeAmountFresnel.y);
    }
    else
    {
        value1 = saturate(diffuseMapSample.w * product1);
    }
    if (g_visTunnelObjectsParams.enabled != 0 && g_enableVisTunnel)
    {
        float factor1 = saturate(length(input.texcoord4.xyz - g_lodCameraPos.xyz) * g_lodCameraPos.w
            / g_visTunnelObjectsParams.workingDistance);
        float2 ratio = (product / g_DRRParams.xy - 0.5)
            / (pow(1.0 - factor1, g_visTunnelObjectsParams.opacityPower) * g_visTunnelObjectsParams.nearConeRadius
            + g_visTunnelObjectsParams.farConeRadius);
        float sum = min(g_screen.w * g_screen.x, g_visTunnelObjectsParams.maxAspectRatio) * ratio.x + 0.5;
        float sum1 = ratio.y + 0.5;
        float value2 = max(factor1,
            max(max(g_visTunnelObjectsParams.minimumFade, 0.1),
            min(pow(tex2D(g_visTunnelObjectsSampler, float2(sum, sum1)).w, g_visTunnelObjectsParams.screenSpaceFactor),
            1.0)));
        float product2 = g_time.z * g_TAAParams2.y;
        uint value3 = uint(product2) & 3u;
        float2 tableValue = fxo_table1_0[value3];
        float sum2 = dot(tableValue, input.sv_position0.xy) * 0.7548777
            + dot(float2(fxo_table1_1[value3], tableValue.x), input.sv_position0.xy) * 0.5698403;
        value1 *= pow(value2 - frac(product2 * 0.41421357 + sum2), g_visibilityTunnelCompensation) >= 0.0001 ? 1.0
            : 0.0;
    }
    float3 product3 = pow(diffuseMapSample.xyz, g_gammaCorrection.x) * input.texcoord2.xyz;
    float value4 = g_enableEnvMultiplier ? g_envLumMultipliers.x : 1.0;
    float3 product4 = value4 * product3;
    output.sv_target0 = float4((1.0 - saturate(fogAdjustBlend))
        * (product4 * input.texcoord3.w + input.texcoord3.xyz - product3 * value4) + product4, value1);
    return output;
}

technique ColorTransparent < int renderType = 0; int channelType = 1; bool skinned = true; bool instanced = false; bool dualUV = false; >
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
        PixelShader = compile ps_4_0 fxo_entry1(alphaAdditiveEnable);
    }
}

