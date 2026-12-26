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

struct MeshParticleInstance
{
    float4 mulColor;
    float4 lightingParams;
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
float4 g_cloudsShadowParams = float4(1.0, 0.0, 0.0, 0.0);
float4x4 g_cloudsShadowProjMat0;
float4x4 g_cloudsShadowProjMat1;
float g_ditherCoeff < bool exposed = true; string Name = "Dithering coefficient"; string GroupName = "Dithering"; float4 range = {0, 100, 1, 1}; > = 100.0;
bool g_enableVisTunnel < bool exposed = false; string name = "Enable Visibility Tunnel"; string groupName = "Visibility Tunnel"; >;
float4 g_colorRTDRRParams;
float g_aspect_ratio : USER_ASPECT_RATIO = 0.75;
MeshParticleInstance g_meshParticlesInstancingStream[16];
int alphaReference < bool exposed = true; string name = "Reference Value"; string desc = "The alpha value cut-off value"; string groupName = "Material Settings.Alpha Test"; float4 range = {0, 255, 1, 0}; >;
float4 TintlColor < bool exposed = true; string name = "Tint Color"; string control = "ColorPicker"; string alphaMode = "Alpha"; string groupName = "Volumetric Settings.Diffuse Map"; > = float4(1.0, 1.0, 1.0, 1.0);
float4 diffuseUVSpeedAlphaOffset < bool exposed = true; string xyName = "Diffuse UV Speed"; string zName = "Distortion Vertex Alpha Modulate"; string wName = "Camera Offset"; string xyGroupName = "Volumetric Settings.Diffuse Map"; string zGroupName = "Volumetric Settings.Distortion Map"; string wGroupName = "Volumetric Settings.Other"; >;
float4 distortion_UV_Speed_Amount < bool exposed = true; string xyName = "Distortion UV Speed"; string zwName = "Distortion UV Amount"; string groupName = "Volumetric Settings.Distortion Map"; >;
float4 lightMultipliers < bool exposed = true; string xName = "HDR Multiplier"; string yName = "Scattered Light Multiplier"; string zName = "Indirect Light Multiplier"; string groupName = "Volumetric Settings.Lighting"; > = float4(1.0, 0.0, 0.0, 0.0);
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
selection int g_offscreenMode = 0 : [0, 1, 2];
selection int g_particleTransparencyMode = 0 : [0, 1];
selection bool enableLighting < bool exposed = true; string name = "Enable Lighting"; string desc = "Enable lighting for smoke, sand, etc."; string groupName = "Volumetric Settings.Lighting"; > = false : [true, false];
selection bool alphaFreshnelEnable < bool exposed = true; string name = "Use Alpha Freshnel"; string groupName = "Volumetric Settings"; string groupName = "Volumetric Settings.Alpha Freshnel"; > = false : [true, false];
selection bool alphaAdditiveEnable < bool exposed = true; string name = "Use Alpha Trim"; string groupName = "Volumetric Settings.Alpha Trim"; > = false : [true, false];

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
Texture2D g_cloudsShadowMap0;
Texture2D g_cloudsShadowMap1;
Texture2D g_particlesScalerRT;
Texture2D g_particlesOverdrawRT;
Texture2D g_colorRT;
texture2D diffuseMap < bool exposed = true; string name = "Diffuse Map"; string desc = "The albedo map for the material"; string groupName = "Volumetric Settings.Diffuse Map"; >;
Texture2D distortionMap < bool exposed = true; string name = "Distortion Map"; string desc = "The distortion map for the material"; string groupName = "Volumetric Settings.Distortion Map"; >;
Texture2D fireMap < bool exposed = true; string name = "Fire Map"; string groupName = "Volumetric Settings.Fire Map"; >;
Texture2D fireMaskMap < bool exposed = true; string name = "Fire Mask Map"; string groupName = "Volumetric Settings.Fire Map"; >;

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

sampler fireSampler = sampler_state
{
    Texture = fireMap;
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

sampler fireMaskSampler = sampler_state
{
    Texture = fireMaskMap;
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
    float4 transformed1 = mul(float4(sum, 1.0), g_viewProjMat);
    float4 factor = saturate((sum.xzxz - g_fogParams.m_innerBB) * g_fogParams.m_outerBB);
    float2 value6 = max(factor.yw, factor.xz);
    float value7 = 0.0 != g_fogParams.m_colorEdgeFog.w
        ? saturate((g_fogParams.m_scatterStartEnabled.z - sum.y * 0.001) * g_fogParams.m_scatterStartEnabled.w)
        * max(value6.y, value6.x) : 0.0;
    float3 sum1 = sum - g_cameraPos.xyz;
    float dotProduct = dot(sum1, sum1);
    float product1 = (0.001 < abs(sum1.y) ? sum1.y : 0.001) * g_fogParams.m_densityHeightFalloffDistance.y;
    float ratio = (1.0 - exp2(-product1)) * g_fogParamsView.x / product1;
    float product2 = dotProduct * rsqrt(dotProduct);
    float3 product3 = pow(saturate(dot(normalize(sum1), -g_sunLight.m_dir)),
        max(g_fogParams.m_scatterColorSunExp.w, 0.0001)) * g_fogParams.m_scatterColorSunExp.xyz;
    float product4 = max(product2 - g_fogParams.m_scatterStartEnabled.x, 0.0) * ratio;
    float blended = lerp(1.0
        - min(exp2(-(ratio * max(product2 - g_fogParams.m_densityHeightFalloffDistance.z, 0.0))), 1.0), 1.0, value7);
    float3 product5 = (g_fogParams.m_colorEdgeFog.xyz * blended + lerp(1.0 - min(exp2(-product4), 1.0), 1.0, value7)
        * product3) * g_fogParams.m_scatterStartEnabled.y;
    float sum2 = 1.0 - blended * g_fogParams.m_scatterStartEnabled.y;
    if (g_volumetricFogParams.fogEnabled != 0u)
    {
        float3 transformed2 = mul(float4(sum, 1.0), g_jitteredViewProjMat).xyw;
        float2 factor1 = saturate(transformed2.xy / transformed2.z * float2(0.5, -0.5) + 0.5);
        float value8 = float(g_volumetricFogParams.fogTextureDepth);
        float sum3 = value8 * (length(sum1) / g_volumetricFogParams.fogDistance) / g_volumetricFogParams.curveCConst
            + 1.0;
        float4 volumetricFogTextureSample = g_volumetricFogTexture.SampleLevel(SS_FILTER_LINEAR_ADDRESS_CLAMP_shared,
            float3(factor1, saturate(log2(sum3) * g_volumetricFogParams.curvePConst * 1.0000002 / value8)), 0.0);
        product5 = product5 * volumetricFogTextureSample.w + volumetricFogTextureSample.xyz;
        sum2 *= volumetricFogTextureSample.w;
    }
    bool condition = 0.0 != g_localFogForwardEnable.x;
    output.sv_position0 = float4(transformed1.xy, transformed1.z - diffuseUVSpeedAlphaOffset.w, transformed1.w);
    output.texcoord1 = g_time.x * distortion_UV_Speed_Amount.xy + input.texcoord0;
    output.texcoord5 = float2(g_time.x * Mask_UV_speed_X + input.texcoord1.x, g_time.x * Mask_UV_speed_Y
        + input.texcoord1.y);
    output.texcoord3 = float4(condition ? product5 * g_localFogForwardParams.w + g_localFogForwardParams.xyz
        : product5, condition ? sum2 * g_localFogForwardParams.w : sum2);
    output.texcoord4 = transformed1.w;
    float power;
    float3 direction, product;
    if (AlphaFreshnelEnable || EnableLighting)
    {
        uint value = input.normal0 >> 16u & 255u;
        float value1 = float(input.normal0 >> 8u & 255u);
        float3 transformed = mul(float3(float(input.normal0 & 255u) * 0.007874016 - 1.0, value1 * 0.007874016 - 1.0,
            float(value) * 0.007874016 - 1.0), (float3x3)g_world);
        if (EnableLighting)
        {
            direction = normalize(transformed.yzx);
            product = lightMultipliers.y * (g_HDRParams.y * g_sunLight.m_color.xyz);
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
                value2 = dot(direction1, normalize(transformed));
            }
            power = pow(1.0 - abs(value2), alphaFadeAmountFresnel.z);
        }
    }
    float value3;
    if (!EnableLighting)
    {
        value3 = TintlColor.x;
    }
    else
    {
        value3 = product.x + max(dot(g_sh9[0], float4(1.0, direction)), 0.0001) * lightMultipliers.z + selfIllumLight.x;
    }
    float value4;
    if (!EnableLighting)
    {
        value4 = TintlColor.y;
    }
    else
    {
        value4 = product.y + max(dot(g_sh9[1], float4(1.0, direction)), 0.0001) * lightMultipliers.z + selfIllumLight.y;
    }
    float value5;
    if (!EnableLighting)
    {
        value5 = TintlColor.z;
    }
    else
    {
        value5 = product.z + max(dot(g_sh9[2], float4(1.0, direction)), 0.0001) * lightMultipliers.z + selfIllumLight.z;
    }
    float3 value9;
    if (AlphaFreshnelEnable)
    {
        value9 = lerp(input.color0.xyz, FreshnelColor.xyz, power);
    }
    else
    {
        value9 = input.color0.xyz;
    }
    float value10;
    if (AlphaFreshnelEnable)
    {
        value10 = lerp(input.color0.w, -input.color0.w * alphaFadeAmountFresnel.w, power);
    }
    else
    {
        value10 = input.color0.w;
    }
    float product6 = value9.x * value3;
    if (EnableLighting)
    {
        product6 *= TintlColor.x;
    }
    float product7 = value9.y * value4;
    if (EnableLighting)
    {
        product7 *= TintlColor.y;
    }
    float product8 = value9.z * value5;
    if (EnableLighting)
    {
        product8 *= TintlColor.z;
    }
    output.texcoord2 = float4(product6 * lightMultipliers.x, product7 * lightMultipliers.x, product8
        * lightMultipliers.x, value10 * TintlColor.w);
    float sum4 = diffuseUVSpeedAlphaOffset.z - value10;
    float2 product9 = abs(sum4) * distortion_UV_Speed_Amount.zw;
    float product10 = abs(sum4) * Fire_distortion_X;
    float product11 = abs(sum4) * Fire_distortion_Y;
    output.texcoord0 = float4(product9 * 0.5 + (g_time.x * diffuseUVSpeedAlphaOffset.xy + input.texcoord0), -product9);
    output.texcoord6 = float4(product10 * 0.5 + (g_time.x * Fire_UV_speed_X + input.texcoord0.x), product11 * 0.5
        + (g_time.x * Fire_UV_speed_Y + input.texcoord0.y), -product10, -product11);
    return output;
}

PS_OUTPUT fxo_entry1(VS_OUTPUT input, uniform bool AlphaAdditiveEnable)
{
    PS_OUTPUT output;
    float4 distortionMapSample = tex2D(distortionSampler, input.texcoord1);
    float4 diffuseMapSample = tex2D(diffuseSampler, distortionMapSample.xy * input.texcoord0.zw + input.texcoord0.xy);
    float4 fireMapSample = tex2D(fireSampler, distortionMapSample.xy * input.texcoord6.zw + input.texcoord6.xy);
    float4 fireMaskMapSample = tex2D(fireMaskSampler, input.texcoord5);
    float3 product = saturate((fireMapSample.w + fireMaskMapSample.w - 1.0) * fireAlphaTrim)
        * pow(fireMapSample.xyz, g_gammaCorrection.x);
    float2 product1 = input.sv_position0.xy * g_screen.zw;
    float factor = saturate(1.0 / max(softFactor, 0.0001)
        * (abs(tex2Dlod(g_hierarchicalZMapSampler, float4(product1, 0.0, 0.0)).x) * g_farNearPlane.x
        - input.texcoord4));
    float product2 = saturate(saturate((input.texcoord4 - fadeMinDistance) / (fadeMaxDistance - fadeMinDistance))
        + alphaFadeAmountFresnel.x) * input.texcoord2.w * factor;
    output.sv_target0.xyz = (g_enableEnvMultiplier ? g_envLumMultipliers.x : 1.0)
        * (input.texcoord2.xyz * pow(diffuseMapSample.xyz, g_gammaCorrection.x) + fireMaskMapSample.xyz * product
        * fireMult) * input.texcoord3.w + input.texcoord3.xyz;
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

