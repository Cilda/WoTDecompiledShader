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
float4 g_cloudsShadowParams;
float4x4 g_cloudsShadowProjMat0;
float4x4 g_cloudsShadowProjMat1;
float g_ditherCoeff < int exposed = 1; string Name = "Dithering coefficient"; string GroupName = "Dithering"; float4 range = {0, 100, 1, 1}; >;
bool g_enableVisTunnel < int exposed = 0; string name = "Enable Visibility Tunnel"; string groupName = "Visibility Tunnel"; >;
float4 g_colorRTDRRParams;
float g_aspect_ratio : USER_ASPECT_RATIO;
MeshParticleInstance g_meshParticlesInstancingStream[16];
int alphaReference < int exposed = 1; string name = "Reference Value"; string desc = "The alpha value cut-off value"; string groupName = "Material Settings.Alpha Test"; float4 range = {0, 255, 1, 0}; >;
float4 TintlColor < int exposed = 1; string name = "Tint Color"; string control = "ColorPicker"; string alphaMode = "Alpha"; string groupName = "Volumetric Settings.Diffuse Map"; >;
float4 diffuseUVSpeedAlphaOffset < int exposed = 1; string xyName = "Diffuse UV Speed"; string zName = "Distortion Vertex Alpha Modulate"; string wName = "Camera Offset"; string xyGroupName = "Volumetric Settings.Diffuse Map"; string zGroupName = "Volumetric Settings.Distortion Map"; string wGroupName = "Volumetric Settings.Other"; >;
float4 distortion_UV_Speed_Amount < int exposed = 1; string xyName = "Distortion UV Speed"; string zwName = "Distortion UV Amount"; string groupName = "Volumetric Settings.Distortion Map"; >;
float4 lightMultipliers < int exposed = 1; string xName = "HDR Multiplier"; string yName = "Scattered Light Multiplier"; string zName = "Indirect Light Multiplier"; string groupName = "Volumetric Settings.Lighting"; >;
float3 selfIllumLight < int exposed = 1; string name = "Self Illum Light"; string desc = "Coloured Self Illumination Light"; string control = "ColorPicker"; string groupName = "Volumetric Settings.Lighting"; >;
float4 FreshnelColor < int exposed = 1; string name = "Freshnel Color"; string control = "ColorPicker"; string alphaMode = "None"; string groupName = "Volumetric Settings.Alpha Freshnel"; >;
float4 alphaFadeAmountFresnel < int exposed = 1; string xName = "Fade Min Alpha"; string yName = "Alpha Trim Amount"; string zName = "Fresnel Falloff"; string wName = "Fresnel Offset"; string xGroupName = "Volumetric Settings.Other"; string yGroupName = "Volumetric Settings.Alpha Trim"; string zwGroupName = "Volumetric Settings.Alpha Freshnel"; >;
float softFactor < int exposed = 1; string name = "Soft Factor"; string groupName = "Volumetric Settings.Other"; >;
float fadeMinDistance < int exposed = 1; string name = "Fade Min Distance"; string groupName = "Volumetric Settings.Other"; >;
float fadeMaxDistance < int exposed = 1; string name = "Fade Max Distance"; string groupName = "Volumetric Settings.Other"; >;
float Fire_UV_speed_X < int exposed = 1; string name = "Fire UV Speed X"; string groupName = "Volumetric Settings.Fire Map"; >;
float Fire_UV_speed_Y < int exposed = 1; string name = "Fire UV Speed Y"; string groupName = "Volumetric Settings.Fire Map"; >;
float Fire_distortion_X < int exposed = 1; string name = "Fire Distortion X"; string groupName = "Volumetric Settings.Fire Map"; >;
float Fire_distortion_Y < int exposed = 1; string name = "Fire Distortion Y"; string groupName = "Volumetric Settings.Fire Map"; >;
float fireAlphaTrim < int exposed = 1; string name = "Fire Alpha Trim"; string groupName = "Volumetric Settings.Fire Map"; >;
float fireMult < int exposed = 1; string name = "Fire Brightness Mult"; string groupName = "Volumetric Settings.Fire Map"; >;
float Mask_UV_speed_X < int exposed = 1; string name = "Mask UV Speed X"; string groupName = "Volumetric Settings.Fire Map"; >;
float Mask_UV_speed_Y < int exposed = 1; string name = "Mask UV Speed Y"; string groupName = "Volumetric Settings.Fire Map"; >;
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
selection int g_offscreenMode = 0 : [0, 1, 2];
selection int g_particleTransparencyMode = 0 : [0, 1];
selection bool enableLighting < int exposed = 1; string name = "Enable Lighting"; string desc = "Enable lighting for smoke, sand, etc."; string groupName = "Volumetric Settings.Lighting"; > = false : [true, false];
selection bool alphaFreshnelEnable < int exposed = 1; string name = "Use Alpha Freshnel"; string groupName = "Volumetric Settings"; string groupName = "Volumetric Settings.Alpha Freshnel"; > = false : [true, false];
selection bool alphaAdditiveEnable < int exposed = 1; string name = "Use Alpha Trim"; string groupName = "Volumetric Settings.Alpha Trim"; > = false : [true, false];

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
Texture2D g_cloudsShadowMap0;
Texture2D g_cloudsShadowMap1;
Texture2D g_particlesScalerRT;
Texture2D g_particlesOverdrawRT;
Texture2D g_colorRT;
texture2D diffuseMap < int exposed = 1; string name = "Diffuse Map"; string desc = "The albedo map for the material"; string groupName = "Volumetric Settings.Diffuse Map"; >;
Texture2D distortionMap < int exposed = 1; string name = "Distortion Map"; string desc = "The distortion map for the material"; string groupName = "Volumetric Settings.Distortion Map"; >;
Texture2D fireMap < int exposed = 1; string name = "Fire Map"; string groupName = "Volumetric Settings.Fire Map"; >;
Texture2D fireMaskMap < int exposed = 1; string name = "Fire Mask Map"; string groupName = "Volumetric Settings.Fire Map"; >;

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

sampler distortionSampler = sampler_state
{
    Texture = distortionMap;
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

sampler fireSampler = sampler_state
{
    Texture = fireMap;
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

sampler fireMaskSampler = sampler_state
{
    Texture = fireMaskMap;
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

VS_OUTPUT fxo_entry0(VS_INPUT input, uniform bool fxo_selection0, uniform bool fxo_selection1)
{
    VS_OUTPUT output;
    float4 v0 = 0;
    float4 v1 = 0;
    float4 v2 = 0;
    float4 v3 = 0;
    float4 v4 = 0;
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
    if (fxo_selection1 == true) {
        if (fxo_selection0 == true) {
            uint4 r5 = 0u;

            v0.xyzw = input.position0;
            v1.x = asfloat(input.normal0);
            v2.xyzw = input.color0;
            v3.xy = input.texcoord0;
            v4.xy = input.texcoord1;

            r0.y = (asuint(v1.xxxx) >> ((8u).xxxx & 31u)).y;
            r0.z = (asuint(v1.xxxx) >> ((16u).xxxx & 31u)).z;
            r0.xy = (r0.yzyy & uint4(255u, 255u, 0u, 0u)).xy;
            r0.yz = asuint((float4(r0.xxyx))).yz;
            r0.w = (asuint(v1.xxxx) & (255u).xxxx).w;
            r0.x = asuint((float4(r0.wwww))).x;
            precise float4 fxo_shader_fxo_precise_289 = mad(asfloat(r0.xyzx), float4(0.007874016f, 0.007874016f, 0.007874016f, 0.0f), float4(-1.0f, -1.0f, -1.0f, 0.0f));
            r0.xyz = asuint((fxo_shader_fxo_precise_289)).xyz;
            precise float4 fxo_shader_fxo_precise_451 = asfloat(r0.yyyy) * float4(g_world[1][0], g_world[1][1], g_world[1][2], g_world[1][3]).yzxy;
            r1.xyz = asuint((fxo_shader_fxo_precise_451)).xyz;
            precise float4 fxo_shader_fxo_precise_626 = mad(asfloat(r0.xxxx), float4(g_world[0][0], g_world[0][1], g_world[0][2], g_world[0][3]).yzyx, asfloat(r1.xyxz));
            r0.xyw = asuint((fxo_shader_fxo_precise_626)).xyw;
            precise float4 fxo_shader_fxo_precise_823 = mad(asfloat(r0.zzzz), float4(g_world[2][0], g_world[2][1], g_world[2][2], g_world[2][3]).yzxy, asfloat(r0.xywx));
            r0.xyz = asuint((fxo_shader_fxo_precise_823)).xyz;
            r0.w = asuint((dot(asfloat(r0.xyzx).xyz, asfloat(r0.xyzx).xyz).xxxx)).w;
            r0.w = asuint((rsqrt(asfloat(r0.wwww)))).w;
            precise float4 fxo_shader_fxo_precise_1145 = asfloat(r0.wwww) * asfloat(r0.xxyz);
            r0.yzw = asuint((fxo_shader_fxo_precise_1145)).yzw;
            precise float4 fxo_shader_fxo_precise_1267 = v0.yyyy * float4(g_world[1][0], g_world[1][1], g_world[1][2], g_world[1][3]).xyzx;
            r1.xyz = asuint((fxo_shader_fxo_precise_1267)).xyz;
            precise float4 fxo_shader_fxo_precise_1435 = mad(v0.xxxx, float4(g_world[0][0], g_world[0][1], g_world[0][2], g_world[0][3]).xyzx, asfloat(r1.xyzx));
            r1.xyz = asuint((fxo_shader_fxo_precise_1435)).xyz;
            precise float4 fxo_shader_fxo_precise_1625 = mad(v0.zzzz, float4(g_world[2][0], g_world[2][1], g_world[2][2], g_world[2][3]).xyzx, asfloat(r1.xyzx));
            r1.xyz = asuint((fxo_shader_fxo_precise_1625)).xyz;
            precise float4 fxo_shader_fxo_precise_1815 = mad(v0.wwww, float4(g_world[3][0], g_world[3][1], g_world[3][2], g_world[3][3]).xyzx, asfloat(r1.xyzx));
            r1.xyz = asuint((fxo_shader_fxo_precise_1815)).xyz;
            precise float4 fxo_shader_fxo_precise_2005 = asfloat(r1.yyyy) * float4(g_viewProjMat[1][0], g_viewProjMat[1][1], g_viewProjMat[1][2], g_viewProjMat[1][3]).xyzw;
            r2.xyzw = asuint((fxo_shader_fxo_precise_2005)).xyzw;
            precise float4 fxo_shader_fxo_precise_2208 = mad(asfloat(r1.xxxx), float4(g_viewProjMat[0][0], g_viewProjMat[0][1], g_viewProjMat[0][2], g_viewProjMat[0][3]).xyzw, asfloat(r2.xyzw));
            r2.xyzw = asuint((fxo_shader_fxo_precise_2208)).xyzw;
            precise float4 fxo_shader_fxo_precise_2433 = mad(asfloat(r1.zzzz), float4(g_viewProjMat[2][0], g_viewProjMat[2][1], g_viewProjMat[2][2], g_viewProjMat[2][3]).xyzw, asfloat(r2.xyzw));
            r2.xyzw = asuint((fxo_shader_fxo_precise_2433)).xyzw;
            precise float4 fxo_shader_fxo_precise_2658 = asfloat(r2.xyzw) + float4(g_viewProjMat[3][0], g_viewProjMat[3][1], g_viewProjMat[3][2], g_viewProjMat[3][3]).xyzw;
            r2.xyzw = asuint((fxo_shader_fxo_precise_2658)).xyzw;
            precise float4 fxo_shader_fxo_precise_2861 = asfloat(r2.zzzz) + (-float4(diffuseUVSpeedAlphaOffset.x, diffuseUVSpeedAlphaOffset.y, diffuseUVSpeedAlphaOffset.z, diffuseUVSpeedAlphaOffset.w).wwww);
            o0.z = (fxo_shader_fxo_precise_2861).z;
            precise float4 fxo_shader_fxo_precise_3085 = (-asfloat(r1.xyzx)) + float4(g_cameraPos.x, g_cameraPos.y, g_cameraPos.z, g_cameraPos.w).xyzx;
            r3.xyz = asuint((fxo_shader_fxo_precise_3085)).xyz;
            r1.w = asuint((dot(asfloat(r3.xyzx).xyz, asfloat(r3.xyzx).xyz).xxxx)).w;
            r1.w = asuint((rsqrt(asfloat(r1.wwww)))).w;
            precise float4 fxo_shader_fxo_precise_3390 = asfloat(r1.wwww) * asfloat(r3.xyzx);
            r3.xyz = asuint((fxo_shader_fxo_precise_3390)).xyz;
            r1.w = asuint((dot(asfloat(r3.yzxy).xyz, asfloat(r0.yzwy).xyz).xxxx)).w;
            precise float4 fxo_shader_fxo_precise_3589 = (-abs(asfloat(r1.wwww))) + (1.0f).xxxx;
            r1.w = asuint((fxo_shader_fxo_precise_3589)).w;
            r1.w = asuint((log2(asfloat(r1.wwww)))).w;
            precise float4 fxo_shader_fxo_precise_3756 = asfloat(r1.wwww) * float4(alphaFadeAmountFresnel.x, alphaFadeAmountFresnel.y, alphaFadeAmountFresnel.z, alphaFadeAmountFresnel.w).zzzz;
            r1.w = asuint((fxo_shader_fxo_precise_3756)).w;
            r1.w = asuint((exp2(asfloat(r1.wwww)))).w;
            precise float4 fxo_shader_fxo_precise_4020 = (-v2.xyzx) + float4(FreshnelColor.x, FreshnelColor.y, FreshnelColor.z, FreshnelColor.w).xyzx;
            r3.xyz = asuint((fxo_shader_fxo_precise_4020)).xyz;
            precise float4 fxo_shader_fxo_precise_4199 = mad((-v2.wwww), float4(alphaFadeAmountFresnel.x, alphaFadeAmountFresnel.y, alphaFadeAmountFresnel.z, alphaFadeAmountFresnel.w).wwww, (-v2.wwww));
            r3.w = asuint((fxo_shader_fxo_precise_4199)).w;
            precise float4 fxo_shader_fxo_precise_4426 = mad(asfloat(r1.wwww), asfloat(r3.xyzw), v2.xyzw);
            r3.xyzw = asuint((fxo_shader_fxo_precise_4426)).xyzw;
            precise float4 fxo_shader_fxo_precise_4563 = mad(float4(g_time.x, g_time.y, g_time.z, g_time.w).xxxx, float4(diffuseUVSpeedAlphaOffset.x, diffuseUVSpeedAlphaOffset.y, diffuseUVSpeedAlphaOffset.z, diffuseUVSpeedAlphaOffset.w).xyxx, v3.xyxx);
            r4.xy = asuint((fxo_shader_fxo_precise_4563)).xy;
            precise float4 fxo_shader_fxo_precise_4842 = mad(float4(g_time.x, g_time.y, g_time.z, g_time.w).xxxx, float4(distortion_UV_Speed_Amount.x, distortion_UV_Speed_Amount.y, distortion_UV_Speed_Amount.z, distortion_UV_Speed_Amount.w).xyxx, v3.xyxx);
            o2.xy = (fxo_shader_fxo_precise_4842).xy;
            precise float4 fxo_shader_fxo_precise_5117 = mad(float4(g_time.x, g_time.y, g_time.z, g_time.w).xxxx, float4(fireMult, Mask_UV_speed_X, Mask_UV_speed_Y, asfloat((g_enableEnvMultiplier) ? 0xffffffffu : 0u)).yyyz, v4.xxxy);
            o2.zw = (fxo_shader_fxo_precise_5117).zw;
            precise float4 fxo_shader_fxo_precise_5369 = mad(float4(g_time.x, g_time.y, g_time.z, g_time.w).xxxx, float4(softFactor, fadeMinDistance, fadeMaxDistance, Fire_UV_speed_X).wwww, v3.xxxx);
            r5.x = asuint((fxo_shader_fxo_precise_5369)).x;
            precise float4 fxo_shader_fxo_precise_5593 = mad(float4(g_time.x, g_time.y, g_time.z, g_time.w).xxxx, float4(Fire_UV_speed_Y, Fire_distortion_X, Fire_distortion_Y, fireAlphaTrim).xxxx, v3.yyyy);
            r5.y = asuint((fxo_shader_fxo_precise_5593)).y;
            precise float4 fxo_shader_fxo_precise_5824 = (-asfloat(r3.wwww)) + float4(diffuseUVSpeedAlphaOffset.x, diffuseUVSpeedAlphaOffset.y, diffuseUVSpeedAlphaOffset.z, diffuseUVSpeedAlphaOffset.w).zzzz;
            r1.w = asuint((fxo_shader_fxo_precise_5824)).w;
            precise float4 fxo_shader_fxo_precise_6056 = abs(asfloat(r1.wwww)) * float4(distortion_UV_Speed_Amount.x, distortion_UV_Speed_Amount.y, distortion_UV_Speed_Amount.z, distortion_UV_Speed_Amount.w).zzzw;
            r4.zw = asuint((fxo_shader_fxo_precise_6056)).zw;
            precise float4 fxo_shader_fxo_precise_6296 = mad(asfloat(r4.zwzz), float4(0.5f, 0.5f, 0.0f, 0.0f), asfloat(r4.xyxx));
            o1.xy = (fxo_shader_fxo_precise_6296).xy;
            o1.zw = ((-asfloat(r4.zzzw))).zw;
            precise float4 fxo_shader_fxo_precise_6481 = abs(asfloat(r1.wwww)) * float4(Fire_UV_speed_Y, Fire_distortion_X, Fire_distortion_Y, fireAlphaTrim).yzyy;
            r4.xy = asuint((fxo_shader_fxo_precise_6481)).xy;
            precise float4 fxo_shader_fxo_precise_6671 = mad(asfloat(r4.xyxx), float4(0.5f, 0.5f, 0.0f, 0.0f), asfloat(r5.xyxx));
            o3.xy = (fxo_shader_fxo_precise_6671).xy;
            o3.zw = ((-asfloat(r4.xxxy))).zw;
            precise float4 fxo_shader_fxo_precise_6857 = float4(g_HDRParams.x, g_HDRParams.y, g_HDRParams.z, g_HDRParams.w).yyyy * float4(g_sunLight.m_color.x, g_sunLight.m_color.y, g_sunLight.m_color.z, g_sunLight.m_color.w).xyzx;
            r4.xyz = asuint((fxo_shader_fxo_precise_6857)).xyz;
            r0.x = asuint(((1.0f).xxxx)).x;
            r5.x = asuint((dot(float4(g_sh9[0].x, g_sh9[0].y, g_sh9[0].z, g_sh9[0].w).xyzw.xyzw, asfloat(r0.xyzw).xyzw).xxxx)).x;
            r5.y = asuint((dot(float4(g_sh9[1].x, g_sh9[1].y, g_sh9[1].z, g_sh9[1].w).xyzw.xyzw, asfloat(r0.xyzw).xyzw).xxxx)).y;
            r5.z = asuint((dot(float4(g_sh9[2].x, g_sh9[2].y, g_sh9[2].z, g_sh9[2].w).xyzw.xyzw, asfloat(r0.xyzw).xyzw).xxxx)).z;
            r0.xyz = asuint((max(asfloat(r5.xyzx), float4(1e-04f, 1e-04f, 1e-04f, 0.0f)))).xyz;
        }
    }
    if (fxo_selection1 == true) {
        if (fxo_selection0 == true) {
            precise float4 fxo_shader_fxo_precise_7601 = asfloat(r0.xyzx) * float4(lightMultipliers.x, lightMultipliers.y, lightMultipliers.z, lightMultipliers.w).zzzz;
            r0.xyz = asuint((fxo_shader_fxo_precise_7601)).xyz;
            precise float4 fxo_shader_fxo_precise_7798 = mad(float4(lightMultipliers.x, lightMultipliers.y, lightMultipliers.z, lightMultipliers.w).yyyy, asfloat(r4.xyzx), asfloat(r0.xyzx));
            r0.xyz = asuint((fxo_shader_fxo_precise_7798)).xyz;
            precise float4 fxo_shader_fxo_precise_8017 = asfloat(r0.xyzx) + float4(selfIllumLight.x, selfIllumLight.y, selfIllumLight.z, 0.0f).xyzx;
            r0.xyz = asuint((fxo_shader_fxo_precise_8017)).xyz;
            precise float4 fxo_shader_fxo_precise_8194 = asfloat(r0.xyzx) * asfloat(r3.xyzx);
            r3.xyz = asuint((fxo_shader_fxo_precise_8194)).xyz;
            precise float4 fxo_shader_fxo_precise_8316 = asfloat(r3.xyzw) * float4(TintlColor.x, TintlColor.y, TintlColor.z, TintlColor.w).xyzw;
            r0.xyzw = asuint((fxo_shader_fxo_precise_8316)).xyzw;
            precise float4 fxo_shader_fxo_precise_8491 = asfloat(r0.xyzx) * float4(lightMultipliers.x, lightMultipliers.y, lightMultipliers.z, lightMultipliers.w).xxxx;
            o4.xyz = (fxo_shader_fxo_precise_8491).xyz;
            r0.x = asuint((asfloat((float4(0.0f, 0.0f, 0.0f, 0.0f) != float4(g_fogParams.m_colorEdgeFog.x, g_fogParams.m_colorEdgeFog.y, g_fogParams.m_colorEdgeFog.z, g_fogParams.m_colorEdgeFog.w).wwww) ? 0xffffffffu : 0u))).x;
            precise float4 fxo_shader_fxo_precise_8900 = asfloat(r1.xzxz) + (-float4(g_fogParams.m_innerBB.x, g_fogParams.m_innerBB.y, g_fogParams.m_innerBB.z, g_fogParams.m_innerBB.w).xyzw);
            r3.xyzw = asuint((fxo_shader_fxo_precise_8900)).xyzw;
            precise float4 fxo_shader_fxo_precise_9122 = saturate(asfloat(r3.xyzw) * float4(g_fogParams.m_outerBB.x, g_fogParams.m_outerBB.y, g_fogParams.m_outerBB.z, g_fogParams.m_outerBB.w).xyzw);
            r3.xyzw = asuint((fxo_shader_fxo_precise_9122)).xyzw;
            r0.yz = asuint((max(asfloat(r3.yywy), asfloat(r3.xxzx)))).yz;
            r0.y = asuint((max(asfloat(r0.zzzz), asfloat(r0.yyyy)))).y;
            precise float4 fxo_shader_fxo_precise_9481 = mad((-asfloat(r1.yyyy)), (0.001f).xxxx, float4(g_fogParams.m_scatterStartEnabled.x, g_fogParams.m_scatterStartEnabled.y, g_fogParams.m_scatterStartEnabled.z, g_fogParams.m_scatterStartEnabled.w).zzzz);
            r0.z = asuint((fxo_shader_fxo_precise_9481)).z;
            precise float4 fxo_shader_fxo_precise_9762 = saturate(asfloat(r0.zzzz) * float4(g_fogParams.m_scatterStartEnabled.x, g_fogParams.m_scatterStartEnabled.y, g_fogParams.m_scatterStartEnabled.z, g_fogParams.m_scatterStartEnabled.w).wwww);
            r0.z = asuint((fxo_shader_fxo_precise_9762)).z;
            precise float4 fxo_shader_fxo_precise_10033 = asfloat(r0.zzzz) * asfloat(r0.yyyy);
            r0.y = asuint((fxo_shader_fxo_precise_10033)).y;
            r0.x = (r0.yyyy & r0.xxxx).x;
            r0.y = asuint((max(float4(g_fogParams.m_scatterColorSunExp.x, g_fogParams.m_scatterColorSunExp.y, g_fogParams.m_scatterColorSunExp.z, g_fogParams.m_scatterColorSunExp.w).wwww, (1e-04f).xxxx))).y;
            precise float4 fxo_shader_fxo_precise_10385 = asfloat(r1.xyzx) + (-float4(g_cameraPos.x, g_cameraPos.y, g_cameraPos.z, g_cameraPos.w).xyzx);
            r3.xyz = asuint((fxo_shader_fxo_precise_10385)).xyz;
            r0.z = asuint((dot(asfloat(r3.xyzx).xyz, asfloat(r3.xyzx).xyz).xxxx)).z;
            r1.w = asuint((rsqrt(asfloat(r0.zzzz)))).w;
            precise float4 fxo_shader_fxo_precise_10692 = asfloat(r1.wwww) * asfloat(r3.xxyz);
            r3.xzw = asuint((fxo_shader_fxo_precise_10692)).xzw;
            r2.z = asuint((asfloat(((0.001f).xxxx < abs(asfloat(r3.yyyy))) ? 0xffffffffu : 0u))).z;
            r2.z = asuint((asuint(asfloat(r2.zzzz)) != 0u ? asfloat(r3.yyyy) : (0.001f).xxxx)).z;
            precise float4 fxo_shader_fxo_precise_10994 = asfloat(r2.zzzz) * float4(g_fogParams.m_densityHeightFalloffDistance.x, g_fogParams.m_densityHeightFalloffDistance.y, g_fogParams.m_densityHeightFalloffDistance.z, g_fogParams.m_densityHeightFalloffDistance.w).yyyy;
            r2.z = asuint((fxo_shader_fxo_precise_10994)).z;
            r3.y = asuint((exp2((-asfloat(r2.zzzz))))).y;
            precise float4 fxo_shader_fxo_precise_11343 = (-asfloat(r3.yyyy)) + (1.0f).xxxx;
            r3.y = asuint((fxo_shader_fxo_precise_11343)).y;
            precise float4 fxo_shader_fxo_precise_11461 = asfloat(r3.yyyy) * float4(g_fogParamsView.x, g_fogParamsView.y, g_fogParamsView.z, g_fogParamsView.w).xxxx;
            r3.y = asuint((fxo_shader_fxo_precise_11461)).y;
            precise float4 fxo_shader_fxo_precise_11652 = asfloat(r3.yyyy) / asfloat(r2.zzzz);
            r2.z = asuint((fxo_shader_fxo_precise_11652)).z;
            precise float4 fxo_shader_fxo_precise_11772 = mad(asfloat(r0.zzzz), asfloat(r1.wwww), (-float4(g_fogParams.m_densityHeightFalloffDistance.x, g_fogParams.m_densityHeightFalloffDistance.y, g_fogParams.m_densityHeightFalloffDistance.z, g_fogParams.m_densityHeightFalloffDistance.w).zzzz));
            r3.y = asuint((fxo_shader_fxo_precise_11772)).y;
            r3.y = asuint((max(asfloat(r3.yyyy), (0.0f).xxxx))).y;
            precise float4 fxo_shader_fxo_precise_12155 = asfloat(r2.zzzz) * asfloat(r3.yyyy);
            r3.y = asuint((fxo_shader_fxo_precise_12155)).y;
            r3.x = asuint((saturate(dot(asfloat(r3.xzwx).xyz, (-float4(g_sunLight.m_dir.x, g_sunLight.m_dir.y, g_sunLight.m_dir.z, 0.0f).xyzx).xyz).xxxx))).x;
            r3.x = asuint((log2(asfloat(r3.xxxx)))).x;
            precise float4 fxo_shader_fxo_precise_12473 = asfloat(r0.yyyy) * asfloat(r3.xxxx);
            r0.y = asuint((fxo_shader_fxo_precise_12473)).y;
            r0.y = asuint((exp2(asfloat(r0.yyyy)))).y;
            precise float4 fxo_shader_fxo_precise_12640 = asfloat(r0.yyyy) * float4(g_fogParams.m_scatterColorSunExp.x, g_fogParams.m_scatterColorSunExp.y, g_fogParams.m_scatterColorSunExp.z, g_fogParams.m_scatterColorSunExp.w).xxyz;
            r3.xzw = asuint((fxo_shader_fxo_precise_12640)).xzw;
            precise float4 fxo_shader_fxo_precise_12903 = mad(asfloat(r0.zzzz), asfloat(r1.wwww), (-float4(g_fogParams.m_scatterStartEnabled.x, g_fogParams.m_scatterStartEnabled.y, g_fogParams.m_scatterStartEnabled.z, g_fogParams.m_scatterStartEnabled.w).xxxx));
            r0.y = asuint((fxo_shader_fxo_precise_12903)).y;
            r0.y = asuint((max(asfloat(r0.yyyy), (0.0f).xxxx))).y;
            precise float4 fxo_shader_fxo_precise_13250 = asfloat(r0.yyyy) * asfloat(r2.zzzz);
            r0.y = asuint((fxo_shader_fxo_precise_13250)).y;
            r0.y = asuint((exp2((-asfloat(r0.yyyy))))).y;
            r0.y = asuint((min(asfloat(r0.yyyy), (1.0f).xxxx))).y;
            precise float4 fxo_shader_fxo_precise_13479 = (-asfloat(r0.yyyy)) + (1.0f).xxxx;
            r0.y = asuint((fxo_shader_fxo_precise_13479)).y;
            precise float4 fxo_shader_fxo_precise_13597 = (-asfloat(r0.yyyy)) + (1.0f).xxxx;
            r1.w = asuint((fxo_shader_fxo_precise_13597)).w;
            precise float4 fxo_shader_fxo_precise_13715 = mad(asfloat(r0.xxxx), asfloat(r1.wwww), asfloat(r0.yyyy));
            r0.y = asuint((fxo_shader_fxo_precise_13715)).y;
            precise float4 fxo_shader_fxo_precise_13857 = asfloat(r0.yyyy) * asfloat(r3.xxzw);
            r3.xzw = asuint((fxo_shader_fxo_precise_13857)).xzw;
            r0.y = asuint((exp2((-asfloat(r3.yyyy))))).y;
            r0.y = asuint((min(asfloat(r0.yyyy), (1.0f).xxxx))).y;
            precise float4 fxo_shader_fxo_precise_14090 = (-asfloat(r0.yyyy)) + (1.0f).xxxx;
            r0.y = asuint((fxo_shader_fxo_precise_14090)).y;
            precise float4 fxo_shader_fxo_precise_14208 = (-asfloat(r0.yyyy)) + (1.0f).xxxx;
            r1.w = asuint((fxo_shader_fxo_precise_14208)).w;
            precise float4 fxo_shader_fxo_precise_14326 = mad(asfloat(r0.xxxx), asfloat(r1.wwww), asfloat(r0.yyyy));
            r0.x = asuint((fxo_shader_fxo_precise_14326)).x;
            precise float4 fxo_shader_fxo_precise_14468 = mad(float4(g_fogParams.m_colorEdgeFog.x, g_fogParams.m_colorEdgeFog.y, g_fogParams.m_colorEdgeFog.z, g_fogParams.m_colorEdgeFog.w).xyzx, asfloat(r0.xxxx), asfloat(r3.xzwx));
            r3.xyz = asuint((fxo_shader_fxo_precise_14468)).xyz;
            precise float4 fxo_shader_fxo_precise_14729 = asfloat(r3.xyzx) * float4(g_fogParams.m_scatterStartEnabled.x, g_fogParams.m_scatterStartEnabled.y, g_fogParams.m_scatterStartEnabled.z, g_fogParams.m_scatterStartEnabled.w).yyyy;
            r3.xyz = asuint((fxo_shader_fxo_precise_14729)).xyz;
            precise float4 fxo_shader_fxo_precise_14996 = mad((-asfloat(r0.xxxx)), float4(g_fogParams.m_scatterStartEnabled.x, g_fogParams.m_scatterStartEnabled.y, g_fogParams.m_scatterStartEnabled.z, g_fogParams.m_scatterStartEnabled.w).yyyy, (1.0f).xxxx);
            r3.w = asuint((fxo_shader_fxo_precise_14996)).w;
        }
        else {

            v0.xyzw = input.position0;
            v1.x = asfloat(input.normal0);
            v2.xyzw = input.color0;
            v3.xy = input.texcoord0;
            v4.xy = input.texcoord1;

            r0.y = (asuint(v1.xxxx) >> ((8u).xxxx & 31u)).y;
            r0.z = (asuint(v1.xxxx) >> ((16u).xxxx & 31u)).z;
            r0.xy = (r0.yzyy & uint4(255u, 255u, 0u, 0u)).xy;
            r0.yz = asuint((float4(r0.xxyx))).yz;
            r0.w = (asuint(v1.xxxx) & (255u).xxxx).w;
            r0.x = asuint((float4(r0.wwww))).x;
            precise float4 fxo_shader_fxo_precise_289 = mad(asfloat(r0.xyzx), float4(0.007874016f, 0.007874016f, 0.007874016f, 0.0f), float4(-1.0f, -1.0f, -1.0f, 0.0f));
            r0.xyz = asuint((fxo_shader_fxo_precise_289)).xyz;
            precise float4 fxo_shader_fxo_precise_451 = asfloat(r0.yyyy) * float4(g_world[1][0], g_world[1][1], g_world[1][2], g_world[1][3]).yzxy;
            r1.xyz = asuint((fxo_shader_fxo_precise_451)).xyz;
            precise float4 fxo_shader_fxo_precise_626 = mad(asfloat(r0.xxxx), float4(g_world[0][0], g_world[0][1], g_world[0][2], g_world[0][3]).yzyx, asfloat(r1.xyxz));
            r0.xyw = asuint((fxo_shader_fxo_precise_626)).xyw;
            precise float4 fxo_shader_fxo_precise_823 = mad(asfloat(r0.zzzz), float4(g_world[2][0], g_world[2][1], g_world[2][2], g_world[2][3]).yzxy, asfloat(r0.xywx));
            r0.xyz = asuint((fxo_shader_fxo_precise_823)).xyz;
            r0.w = asuint((dot(asfloat(r0.xyzx).xyz, asfloat(r0.xyzx).xyz).xxxx)).w;
            r0.w = asuint((rsqrt(asfloat(r0.wwww)))).w;
            precise float4 fxo_shader_fxo_precise_1145 = asfloat(r0.wwww) * asfloat(r0.xxyz);
            r0.yzw = asuint((fxo_shader_fxo_precise_1145)).yzw;
            precise float4 fxo_shader_fxo_precise_1267 = v0.yyyy * float4(g_world[1][0], g_world[1][1], g_world[1][2], g_world[1][3]).xyzx;
            r1.xyz = asuint((fxo_shader_fxo_precise_1267)).xyz;
            precise float4 fxo_shader_fxo_precise_1435 = mad(v0.xxxx, float4(g_world[0][0], g_world[0][1], g_world[0][2], g_world[0][3]).xyzx, asfloat(r1.xyzx));
            r1.xyz = asuint((fxo_shader_fxo_precise_1435)).xyz;
            precise float4 fxo_shader_fxo_precise_1625 = mad(v0.zzzz, float4(g_world[2][0], g_world[2][1], g_world[2][2], g_world[2][3]).xyzx, asfloat(r1.xyzx));
            r1.xyz = asuint((fxo_shader_fxo_precise_1625)).xyz;
            precise float4 fxo_shader_fxo_precise_1815 = mad(v0.wwww, float4(g_world[3][0], g_world[3][1], g_world[3][2], g_world[3][3]).xyzx, asfloat(r1.xyzx));
            r1.xyz = asuint((fxo_shader_fxo_precise_1815)).xyz;
            precise float4 fxo_shader_fxo_precise_2005 = asfloat(r1.yyyy) * float4(g_viewProjMat[1][0], g_viewProjMat[1][1], g_viewProjMat[1][2], g_viewProjMat[1][3]).xyzw;
            r2.xyzw = asuint((fxo_shader_fxo_precise_2005)).xyzw;
            precise float4 fxo_shader_fxo_precise_2208 = mad(asfloat(r1.xxxx), float4(g_viewProjMat[0][0], g_viewProjMat[0][1], g_viewProjMat[0][2], g_viewProjMat[0][3]).xyzw, asfloat(r2.xyzw));
            r2.xyzw = asuint((fxo_shader_fxo_precise_2208)).xyzw;
            precise float4 fxo_shader_fxo_precise_2433 = mad(asfloat(r1.zzzz), float4(g_viewProjMat[2][0], g_viewProjMat[2][1], g_viewProjMat[2][2], g_viewProjMat[2][3]).xyzw, asfloat(r2.xyzw));
            r2.xyzw = asuint((fxo_shader_fxo_precise_2433)).xyzw;
            precise float4 fxo_shader_fxo_precise_2658 = asfloat(r2.xyzw) + float4(g_viewProjMat[3][0], g_viewProjMat[3][1], g_viewProjMat[3][2], g_viewProjMat[3][3]).xyzw;
            r2.xyzw = asuint((fxo_shader_fxo_precise_2658)).xyzw;
            precise float4 fxo_shader_fxo_precise_2861 = asfloat(r2.zzzz) + (-float4(diffuseUVSpeedAlphaOffset.x, diffuseUVSpeedAlphaOffset.y, diffuseUVSpeedAlphaOffset.z, diffuseUVSpeedAlphaOffset.w).wwww);
            o0.z = (fxo_shader_fxo_precise_2861).z;
            precise float4 fxo_shader_fxo_precise_3085 = mad(float4(g_time.x, g_time.y, g_time.z, g_time.w).xxxx, float4(diffuseUVSpeedAlphaOffset.x, diffuseUVSpeedAlphaOffset.y, diffuseUVSpeedAlphaOffset.z, diffuseUVSpeedAlphaOffset.w).xyxx, v3.xyxx);
            r3.xy = asuint((fxo_shader_fxo_precise_3085)).xy;
            precise float4 fxo_shader_fxo_precise_3364 = mad(float4(g_time.x, g_time.y, g_time.z, g_time.w).xxxx, float4(distortion_UV_Speed_Amount.x, distortion_UV_Speed_Amount.y, distortion_UV_Speed_Amount.z, distortion_UV_Speed_Amount.w).xyxx, v3.xyxx);
            o2.xy = (fxo_shader_fxo_precise_3364).xy;
            precise float4 fxo_shader_fxo_precise_3639 = mad(float4(g_time.x, g_time.y, g_time.z, g_time.w).xxxx, float4(fireMult, Mask_UV_speed_X, Mask_UV_speed_Y, asfloat((g_enableEnvMultiplier) ? 0xffffffffu : 0u)).yyyz, v4.xxxy);
            o2.zw = (fxo_shader_fxo_precise_3639).zw;
            precise float4 fxo_shader_fxo_precise_3891 = mad(float4(g_time.x, g_time.y, g_time.z, g_time.w).xxxx, float4(softFactor, fadeMinDistance, fadeMaxDistance, Fire_UV_speed_X).wwww, v3.xxxx);
            r4.x = asuint((fxo_shader_fxo_precise_3891)).x;
            precise float4 fxo_shader_fxo_precise_4115 = mad(float4(g_time.x, g_time.y, g_time.z, g_time.w).xxxx, float4(Fire_UV_speed_Y, Fire_distortion_X, Fire_distortion_Y, fireAlphaTrim).xxxx, v3.yyyy);
            r4.y = asuint((fxo_shader_fxo_precise_4115)).y;
            precise float4 fxo_shader_fxo_precise_4346 = (-v2.wwww) + float4(diffuseUVSpeedAlphaOffset.x, diffuseUVSpeedAlphaOffset.y, diffuseUVSpeedAlphaOffset.z, diffuseUVSpeedAlphaOffset.w).zzzz;
            r1.w = asuint((fxo_shader_fxo_precise_4346)).w;
            precise float4 fxo_shader_fxo_precise_4569 = abs(asfloat(r1.wwww)) * float4(distortion_UV_Speed_Amount.x, distortion_UV_Speed_Amount.y, distortion_UV_Speed_Amount.z, distortion_UV_Speed_Amount.w).zzzw;
            r3.zw = asuint((fxo_shader_fxo_precise_4569)).zw;
            precise float4 fxo_shader_fxo_precise_4809 = mad(asfloat(r3.zwzz), float4(0.5f, 0.5f, 0.0f, 0.0f), asfloat(r3.xyxx));
            o1.xy = (fxo_shader_fxo_precise_4809).xy;
            o1.zw = ((-asfloat(r3.zzzw))).zw;
            precise float4 fxo_shader_fxo_precise_4993 = abs(asfloat(r1.wwww)) * float4(Fire_UV_speed_Y, Fire_distortion_X, Fire_distortion_Y, fireAlphaTrim).yzyy;
            r3.xy = asuint((fxo_shader_fxo_precise_4993)).xy;
            precise float4 fxo_shader_fxo_precise_5183 = mad(asfloat(r3.xyxx), float4(0.5f, 0.5f, 0.0f, 0.0f), asfloat(r4.xyxx));
            o3.xy = (fxo_shader_fxo_precise_5183).xy;
            o3.zw = ((-asfloat(r3.xxxy))).zw;
            precise float4 fxo_shader_fxo_precise_5369 = float4(g_HDRParams.x, g_HDRParams.y, g_HDRParams.z, g_HDRParams.w).yyyy * float4(g_sunLight.m_color.x, g_sunLight.m_color.y, g_sunLight.m_color.z, g_sunLight.m_color.w).xyzx;
            r3.xyz = asuint((fxo_shader_fxo_precise_5369)).xyz;
            r0.x = asuint(((1.0f).xxxx)).x;
            r4.x = asuint((dot(float4(g_sh9[0].x, g_sh9[0].y, g_sh9[0].z, g_sh9[0].w).xyzw.xyzw, asfloat(r0.xyzw).xyzw).xxxx)).x;
            r4.y = asuint((dot(float4(g_sh9[1].x, g_sh9[1].y, g_sh9[1].z, g_sh9[1].w).xyzw.xyzw, asfloat(r0.xyzw).xyzw).xxxx)).y;
            r4.z = asuint((dot(float4(g_sh9[2].x, g_sh9[2].y, g_sh9[2].z, g_sh9[2].w).xyzw.xyzw, asfloat(r0.xyzw).xyzw).xxxx)).z;
            r0.xyz = asuint((max(asfloat(r4.xyzx), float4(1e-04f, 1e-04f, 1e-04f, 0.0f)))).xyz;
            precise float4 fxo_shader_fxo_precise_6113 = asfloat(r0.xyzx) * float4(lightMultipliers.x, lightMultipliers.y, lightMultipliers.z, lightMultipliers.w).zzzz;
            r0.xyz = asuint((fxo_shader_fxo_precise_6113)).xyz;
            precise float4 fxo_shader_fxo_precise_6310 = mad(float4(lightMultipliers.x, lightMultipliers.y, lightMultipliers.z, lightMultipliers.w).yyyy, asfloat(r3.xyzx), asfloat(r0.xyzx));
            r0.xyz = asuint((fxo_shader_fxo_precise_6310)).xyz;
            precise float4 fxo_shader_fxo_precise_6529 = asfloat(r0.xyzx) + float4(selfIllumLight.x, selfIllumLight.y, selfIllumLight.z, 0.0f).xyzx;
            r0.xyz = asuint((fxo_shader_fxo_precise_6529)).xyz;
            precise float4 fxo_shader_fxo_precise_6706 = asfloat(r0.xyzx) * v2.xyzx;
            r0.xyz = asuint((fxo_shader_fxo_precise_6706)).xyz;
            r0.w = asuint((v2.wwww)).w;
            precise float4 fxo_shader_fxo_precise_6851 = asfloat(r0.xyzw) * float4(TintlColor.x, TintlColor.y, TintlColor.z, TintlColor.w).xyzw;
            r0.xyzw = asuint((fxo_shader_fxo_precise_6851)).xyzw;
            precise float4 fxo_shader_fxo_precise_7026 = asfloat(r0.xyzx) * float4(lightMultipliers.x, lightMultipliers.y, lightMultipliers.z, lightMultipliers.w).xxxx;
            o4.xyz = (fxo_shader_fxo_precise_7026).xyz;
            r0.x = asuint((asfloat((float4(0.0f, 0.0f, 0.0f, 0.0f) != float4(g_fogParams.m_colorEdgeFog.x, g_fogParams.m_colorEdgeFog.y, g_fogParams.m_colorEdgeFog.z, g_fogParams.m_colorEdgeFog.w).wwww) ? 0xffffffffu : 0u))).x;
            precise float4 fxo_shader_fxo_precise_7435 = asfloat(r1.xzxz) + (-float4(g_fogParams.m_innerBB.x, g_fogParams.m_innerBB.y, g_fogParams.m_innerBB.z, g_fogParams.m_innerBB.w).xyzw);
            r3.xyzw = asuint((fxo_shader_fxo_precise_7435)).xyzw;
            precise float4 fxo_shader_fxo_precise_7657 = saturate(asfloat(r3.xyzw) * float4(g_fogParams.m_outerBB.x, g_fogParams.m_outerBB.y, g_fogParams.m_outerBB.z, g_fogParams.m_outerBB.w).xyzw);
            r3.xyzw = asuint((fxo_shader_fxo_precise_7657)).xyzw;
            r0.yz = asuint((max(asfloat(r3.yywy), asfloat(r3.xxzx)))).yz;
            r0.y = asuint((max(asfloat(r0.zzzz), asfloat(r0.yyyy)))).y;
            precise float4 fxo_shader_fxo_precise_8016 = mad((-asfloat(r1.yyyy)), (0.001f).xxxx, float4(g_fogParams.m_scatterStartEnabled.x, g_fogParams.m_scatterStartEnabled.y, g_fogParams.m_scatterStartEnabled.z, g_fogParams.m_scatterStartEnabled.w).zzzz);
            r0.z = asuint((fxo_shader_fxo_precise_8016)).z;
            precise float4 fxo_shader_fxo_precise_8297 = saturate(asfloat(r0.zzzz) * float4(g_fogParams.m_scatterStartEnabled.x, g_fogParams.m_scatterStartEnabled.y, g_fogParams.m_scatterStartEnabled.z, g_fogParams.m_scatterStartEnabled.w).wwww);
            r0.z = asuint((fxo_shader_fxo_precise_8297)).z;
            precise float4 fxo_shader_fxo_precise_8568 = asfloat(r0.zzzz) * asfloat(r0.yyyy);
            r0.y = asuint((fxo_shader_fxo_precise_8568)).y;
            r0.x = (r0.yyyy & r0.xxxx).x;
            r0.y = asuint((max(float4(g_fogParams.m_scatterColorSunExp.x, g_fogParams.m_scatterColorSunExp.y, g_fogParams.m_scatterColorSunExp.z, g_fogParams.m_scatterColorSunExp.w).wwww, (1e-04f).xxxx))).y;
            precise float4 fxo_shader_fxo_precise_8918 = asfloat(r1.xyzx) + (-float4(g_cameraPos.x, g_cameraPos.y, g_cameraPos.z, g_cameraPos.w).xyzx);
            r3.xyz = asuint((fxo_shader_fxo_precise_8918)).xyz;
            r0.z = asuint((dot(asfloat(r3.xyzx).xyz, asfloat(r3.xyzx).xyz).xxxx)).z;
            r1.w = asuint((rsqrt(asfloat(r0.zzzz)))).w;
            precise float4 fxo_shader_fxo_precise_9223 = asfloat(r1.wwww) * asfloat(r3.xxyz);
            r3.xzw = asuint((fxo_shader_fxo_precise_9223)).xzw;
            r2.z = asuint((asfloat(((0.001f).xxxx < abs(asfloat(r3.yyyy))) ? 0xffffffffu : 0u))).z;
            r2.z = asuint((asuint(asfloat(r2.zzzz)) != 0u ? asfloat(r3.yyyy) : (0.001f).xxxx)).z;
            precise float4 fxo_shader_fxo_precise_9523 = asfloat(r2.zzzz) * float4(g_fogParams.m_densityHeightFalloffDistance.x, g_fogParams.m_densityHeightFalloffDistance.y, g_fogParams.m_densityHeightFalloffDistance.z, g_fogParams.m_densityHeightFalloffDistance.w).yyyy;
            r2.z = asuint((fxo_shader_fxo_precise_9523)).z;
            r3.y = asuint((exp2((-asfloat(r2.zzzz))))).y;
            precise float4 fxo_shader_fxo_precise_9870 = (-asfloat(r3.yyyy)) + (1.0f).xxxx;
            r3.y = asuint((fxo_shader_fxo_precise_9870)).y;
            precise float4 fxo_shader_fxo_precise_9986 = asfloat(r3.yyyy) * float4(g_fogParamsView.x, g_fogParamsView.y, g_fogParamsView.z, g_fogParamsView.w).xxxx;
            r3.y = asuint((fxo_shader_fxo_precise_9986)).y;
            precise float4 fxo_shader_fxo_precise_10175 = asfloat(r3.yyyy) / asfloat(r2.zzzz);
            r2.z = asuint((fxo_shader_fxo_precise_10175)).z;
            precise float4 fxo_shader_fxo_precise_10295 = mad(asfloat(r0.zzzz), asfloat(r1.wwww), (-float4(g_fogParams.m_densityHeightFalloffDistance.x, g_fogParams.m_densityHeightFalloffDistance.y, g_fogParams.m_densityHeightFalloffDistance.z, g_fogParams.m_densityHeightFalloffDistance.w).zzzz));
            r3.y = asuint((fxo_shader_fxo_precise_10295)).y;
            r3.y = asuint((max(asfloat(r3.yyyy), (0.0f).xxxx))).y;
            precise float4 fxo_shader_fxo_precise_10678 = asfloat(r2.zzzz) * asfloat(r3.yyyy);
            r3.y = asuint((fxo_shader_fxo_precise_10678)).y;
            r3.x = asuint((saturate(dot(asfloat(r3.xzwx).xyz, (-float4(g_sunLight.m_dir.x, g_sunLight.m_dir.y, g_sunLight.m_dir.z, 0.0f).xyzx).xyz).xxxx))).x;
            r3.x = asuint((log2(asfloat(r3.xxxx)))).x;
            precise float4 fxo_shader_fxo_precise_10996 = asfloat(r0.yyyy) * asfloat(r3.xxxx);
            r0.y = asuint((fxo_shader_fxo_precise_10996)).y;
            r0.y = asuint((exp2(asfloat(r0.yyyy)))).y;
            precise float4 fxo_shader_fxo_precise_11163 = asfloat(r0.yyyy) * float4(g_fogParams.m_scatterColorSunExp.x, g_fogParams.m_scatterColorSunExp.y, g_fogParams.m_scatterColorSunExp.z, g_fogParams.m_scatterColorSunExp.w).xxyz;
            r3.xzw = asuint((fxo_shader_fxo_precise_11163)).xzw;
            precise float4 fxo_shader_fxo_precise_11426 = mad(asfloat(r0.zzzz), asfloat(r1.wwww), (-float4(g_fogParams.m_scatterStartEnabled.x, g_fogParams.m_scatterStartEnabled.y, g_fogParams.m_scatterStartEnabled.z, g_fogParams.m_scatterStartEnabled.w).xxxx));
            r0.y = asuint((fxo_shader_fxo_precise_11426)).y;
            r0.y = asuint((max(asfloat(r0.yyyy), (0.0f).xxxx))).y;
            precise float4 fxo_shader_fxo_precise_11773 = asfloat(r0.yyyy) * asfloat(r2.zzzz);
            r0.y = asuint((fxo_shader_fxo_precise_11773)).y;
            r0.y = asuint((exp2((-asfloat(r0.yyyy))))).y;
            r0.y = asuint((min(asfloat(r0.yyyy), (1.0f).xxxx))).y;
            precise float4 fxo_shader_fxo_precise_12002 = (-asfloat(r0.yyyy)) + (1.0f).xxxx;
            r0.y = asuint((fxo_shader_fxo_precise_12002)).y;
            precise float4 fxo_shader_fxo_precise_12120 = (-asfloat(r0.yyyy)) + (1.0f).xxxx;
            r1.w = asuint((fxo_shader_fxo_precise_12120)).w;
            precise float4 fxo_shader_fxo_precise_12238 = mad(asfloat(r0.xxxx), asfloat(r1.wwww), asfloat(r0.yyyy));
            r0.y = asuint((fxo_shader_fxo_precise_12238)).y;
            precise float4 fxo_shader_fxo_precise_12380 = asfloat(r0.yyyy) * asfloat(r3.xxzw);
            r3.xzw = asuint((fxo_shader_fxo_precise_12380)).xzw;
            r0.y = asuint((exp2((-asfloat(r3.yyyy))))).y;
            r0.y = asuint((min(asfloat(r0.yyyy), (1.0f).xxxx))).y;
            precise float4 fxo_shader_fxo_precise_12613 = (-asfloat(r0.yyyy)) + (1.0f).xxxx;
            r0.y = asuint((fxo_shader_fxo_precise_12613)).y;
            precise float4 fxo_shader_fxo_precise_12731 = (-asfloat(r0.yyyy)) + (1.0f).xxxx;
            r1.w = asuint((fxo_shader_fxo_precise_12731)).w;
            precise float4 fxo_shader_fxo_precise_12849 = mad(asfloat(r0.xxxx), asfloat(r1.wwww), asfloat(r0.yyyy));
            r0.x = asuint((fxo_shader_fxo_precise_12849)).x;
            precise float4 fxo_shader_fxo_precise_12991 = mad(float4(g_fogParams.m_colorEdgeFog.x, g_fogParams.m_colorEdgeFog.y, g_fogParams.m_colorEdgeFog.z, g_fogParams.m_colorEdgeFog.w).xyzx, asfloat(r0.xxxx), asfloat(r3.xzwx));
            r3.xyz = asuint((fxo_shader_fxo_precise_12991)).xyz;
            precise float4 fxo_shader_fxo_precise_13252 = asfloat(r3.xyzx) * float4(g_fogParams.m_scatterStartEnabled.x, g_fogParams.m_scatterStartEnabled.y, g_fogParams.m_scatterStartEnabled.z, g_fogParams.m_scatterStartEnabled.w).yyyy;
            r3.xyz = asuint((fxo_shader_fxo_precise_13252)).xyz;
            precise float4 fxo_shader_fxo_precise_13519 = mad((-asfloat(r0.xxxx)), float4(g_fogParams.m_scatterStartEnabled.x, g_fogParams.m_scatterStartEnabled.y, g_fogParams.m_scatterStartEnabled.z, g_fogParams.m_scatterStartEnabled.w).yyyy, (1.0f).xxxx);
            r3.w = asuint((fxo_shader_fxo_precise_13519)).w;
        }
    }
    else {
        if (fxo_selection0 == true) {

            v0.xyzw = input.position0;
            v1.x = asfloat(input.normal0);
            v2.xyzw = input.color0;
            v3.xy = input.texcoord0;
            v4.xy = input.texcoord1;

            r0.y = (asuint(v1.xxxx) >> ((8u).xxxx & 31u)).y;
            r0.z = (asuint(v1.xxxx) >> ((16u).xxxx & 31u)).z;
            r0.xy = (r0.yzyy & uint4(255u, 255u, 0u, 0u)).xy;
            r0.yz = asuint((float4(r0.xxyx))).yz;
            r0.w = (asuint(v1.xxxx) & (255u).xxxx).w;
            r0.x = asuint((float4(r0.wwww))).x;
            precise float4 fxo_shader_fxo_precise_289 = mad(asfloat(r0.xyzx), float4(0.007874016f, 0.007874016f, 0.007874016f, 0.0f), float4(-1.0f, -1.0f, -1.0f, 0.0f));
            r0.xyz = asuint((fxo_shader_fxo_precise_289)).xyz;
            precise float4 fxo_shader_fxo_precise_451 = asfloat(r0.yyyy) * float4(g_world[1][0], g_world[1][1], g_world[1][2], g_world[1][3]).xyzx;
            r1.xyz = asuint((fxo_shader_fxo_precise_451)).xyz;
            precise float4 fxo_shader_fxo_precise_626 = mad(asfloat(r0.xxxx), float4(g_world[0][0], g_world[0][1], g_world[0][2], g_world[0][3]).xyxz, asfloat(r1.xyxz));
            r0.xyw = asuint((fxo_shader_fxo_precise_626)).xyw;
            precise float4 fxo_shader_fxo_precise_823 = mad(asfloat(r0.zzzz), float4(g_world[2][0], g_world[2][1], g_world[2][2], g_world[2][3]).xyzx, asfloat(r0.xywx));
            r0.xyz = asuint((fxo_shader_fxo_precise_823)).xyz;
            r0.w = asuint((dot(asfloat(r0.xyzx).xyz, asfloat(r0.xyzx).xyz).xxxx)).w;
            r0.w = asuint((rsqrt(asfloat(r0.wwww)))).w;
            precise float4 fxo_shader_fxo_precise_1145 = asfloat(r0.wwww) * asfloat(r0.xyzx);
            r0.xyz = asuint((fxo_shader_fxo_precise_1145)).xyz;
            precise float4 fxo_shader_fxo_precise_1267 = v0.yyyy * float4(g_world[1][0], g_world[1][1], g_world[1][2], g_world[1][3]).xyzx;
            r1.xyz = asuint((fxo_shader_fxo_precise_1267)).xyz;
            precise float4 fxo_shader_fxo_precise_1435 = mad(v0.xxxx, float4(g_world[0][0], g_world[0][1], g_world[0][2], g_world[0][3]).xyzx, asfloat(r1.xyzx));
            r1.xyz = asuint((fxo_shader_fxo_precise_1435)).xyz;
            precise float4 fxo_shader_fxo_precise_1625 = mad(v0.zzzz, float4(g_world[2][0], g_world[2][1], g_world[2][2], g_world[2][3]).xyzx, asfloat(r1.xyzx));
            r1.xyz = asuint((fxo_shader_fxo_precise_1625)).xyz;
            precise float4 fxo_shader_fxo_precise_1815 = mad(v0.wwww, float4(g_world[3][0], g_world[3][1], g_world[3][2], g_world[3][3]).xyzx, asfloat(r1.xyzx));
            r1.xyz = asuint((fxo_shader_fxo_precise_1815)).xyz;
            precise float4 fxo_shader_fxo_precise_2005 = asfloat(r1.yyyy) * float4(g_viewProjMat[1][0], g_viewProjMat[1][1], g_viewProjMat[1][2], g_viewProjMat[1][3]).xyzw;
            r2.xyzw = asuint((fxo_shader_fxo_precise_2005)).xyzw;
            precise float4 fxo_shader_fxo_precise_2208 = mad(asfloat(r1.xxxx), float4(g_viewProjMat[0][0], g_viewProjMat[0][1], g_viewProjMat[0][2], g_viewProjMat[0][3]).xyzw, asfloat(r2.xyzw));
            r2.xyzw = asuint((fxo_shader_fxo_precise_2208)).xyzw;
            precise float4 fxo_shader_fxo_precise_2433 = mad(asfloat(r1.zzzz), float4(g_viewProjMat[2][0], g_viewProjMat[2][1], g_viewProjMat[2][2], g_viewProjMat[2][3]).xyzw, asfloat(r2.xyzw));
            r2.xyzw = asuint((fxo_shader_fxo_precise_2433)).xyzw;
            precise float4 fxo_shader_fxo_precise_2658 = asfloat(r2.xyzw) + float4(g_viewProjMat[3][0], g_viewProjMat[3][1], g_viewProjMat[3][2], g_viewProjMat[3][3]).xyzw;
            r2.xyzw = asuint((fxo_shader_fxo_precise_2658)).xyzw;
            precise float4 fxo_shader_fxo_precise_2861 = asfloat(r2.zzzz) + (-float4(diffuseUVSpeedAlphaOffset.x, diffuseUVSpeedAlphaOffset.y, diffuseUVSpeedAlphaOffset.z, diffuseUVSpeedAlphaOffset.w).wwww);
            o0.z = (fxo_shader_fxo_precise_2861).z;
            precise float4 fxo_shader_fxo_precise_3085 = (-asfloat(r1.xyzx)) + float4(g_cameraPos.x, g_cameraPos.y, g_cameraPos.z, g_cameraPos.w).xyzx;
            r3.xyz = asuint((fxo_shader_fxo_precise_3085)).xyz;
            r0.w = asuint((dot(asfloat(r3.xyzx).xyz, asfloat(r3.xyzx).xyz).xxxx)).w;
            r0.w = asuint((rsqrt(asfloat(r0.wwww)))).w;
            precise float4 fxo_shader_fxo_precise_3390 = asfloat(r0.wwww) * asfloat(r3.xyzx);
            r3.xyz = asuint((fxo_shader_fxo_precise_3390)).xyz;
            r0.x = asuint((dot(asfloat(r3.xyzx).xyz, asfloat(r0.xyzx).xyz).xxxx)).x;
            precise float4 fxo_shader_fxo_precise_3589 = (-abs(asfloat(r0.xxxx))) + (1.0f).xxxx;
            r0.x = asuint((fxo_shader_fxo_precise_3589)).x;
            r0.x = asuint((log2(asfloat(r0.xxxx)))).x;
            precise float4 fxo_shader_fxo_precise_3756 = asfloat(r0.xxxx) * float4(alphaFadeAmountFresnel.x, alphaFadeAmountFresnel.y, alphaFadeAmountFresnel.z, alphaFadeAmountFresnel.w).zzzz;
            r0.x = asuint((fxo_shader_fxo_precise_3756)).x;
            r0.x = asuint((exp2(asfloat(r0.xxxx)))).x;
            precise float4 fxo_shader_fxo_precise_4020 = (-v2.xyzx) + float4(FreshnelColor.x, FreshnelColor.y, FreshnelColor.z, FreshnelColor.w).xyzx;
            r3.xyz = asuint((fxo_shader_fxo_precise_4020)).xyz;
            precise float4 fxo_shader_fxo_precise_4199 = mad((-v2.wwww), float4(alphaFadeAmountFresnel.x, alphaFadeAmountFresnel.y, alphaFadeAmountFresnel.z, alphaFadeAmountFresnel.w).wwww, (-v2.wwww));
            r3.w = asuint((fxo_shader_fxo_precise_4199)).w;
            precise float4 fxo_shader_fxo_precise_4426 = mad(asfloat(r0.xxxx), asfloat(r3.xyzw), v2.xyzw);
            r0.xyzw = asuint((fxo_shader_fxo_precise_4426)).xyzw;
            precise float4 fxo_shader_fxo_precise_4563 = mad(float4(g_time.x, g_time.y, g_time.z, g_time.w).xxxx, float4(diffuseUVSpeedAlphaOffset.x, diffuseUVSpeedAlphaOffset.y, diffuseUVSpeedAlphaOffset.z, diffuseUVSpeedAlphaOffset.w).xyxx, v3.xyxx);
            r3.xy = asuint((fxo_shader_fxo_precise_4563)).xy;
            precise float4 fxo_shader_fxo_precise_4842 = mad(float4(g_time.x, g_time.y, g_time.z, g_time.w).xxxx, float4(distortion_UV_Speed_Amount.x, distortion_UV_Speed_Amount.y, distortion_UV_Speed_Amount.z, distortion_UV_Speed_Amount.w).xyxx, v3.xyxx);
            o2.xy = (fxo_shader_fxo_precise_4842).xy;
            precise float4 fxo_shader_fxo_precise_5117 = mad(float4(g_time.x, g_time.y, g_time.z, g_time.w).xxxx, float4(fireMult, Mask_UV_speed_X, Mask_UV_speed_Y, asfloat((g_enableEnvMultiplier) ? 0xffffffffu : 0u)).yyyz, v4.xxxy);
            o2.zw = (fxo_shader_fxo_precise_5117).zw;
            precise float4 fxo_shader_fxo_precise_5369 = mad(float4(g_time.x, g_time.y, g_time.z, g_time.w).xxxx, float4(softFactor, fadeMinDistance, fadeMaxDistance, Fire_UV_speed_X).wwww, v3.xxxx);
            r4.x = asuint((fxo_shader_fxo_precise_5369)).x;
            precise float4 fxo_shader_fxo_precise_5593 = mad(float4(g_time.x, g_time.y, g_time.z, g_time.w).xxxx, float4(Fire_UV_speed_Y, Fire_distortion_X, Fire_distortion_Y, fireAlphaTrim).xxxx, v3.yyyy);
            r4.y = asuint((fxo_shader_fxo_precise_5593)).y;
            precise float4 fxo_shader_fxo_precise_5824 = (-asfloat(r0.wwww)) + float4(diffuseUVSpeedAlphaOffset.x, diffuseUVSpeedAlphaOffset.y, diffuseUVSpeedAlphaOffset.z, diffuseUVSpeedAlphaOffset.w).zzzz;
            r1.w = asuint((fxo_shader_fxo_precise_5824)).w;
            precise float4 fxo_shader_fxo_precise_6056 = abs(asfloat(r1.wwww)) * float4(distortion_UV_Speed_Amount.x, distortion_UV_Speed_Amount.y, distortion_UV_Speed_Amount.z, distortion_UV_Speed_Amount.w).zzzw;
            r3.zw = asuint((fxo_shader_fxo_precise_6056)).zw;
            precise float4 fxo_shader_fxo_precise_6296 = mad(asfloat(r3.zwzz), float4(0.5f, 0.5f, 0.0f, 0.0f), asfloat(r3.xyxx));
            o1.xy = (fxo_shader_fxo_precise_6296).xy;
            o1.zw = ((-asfloat(r3.zzzw))).zw;
            precise float4 fxo_shader_fxo_precise_6481 = abs(asfloat(r1.wwww)) * float4(Fire_UV_speed_Y, Fire_distortion_X, Fire_distortion_Y, fireAlphaTrim).yzyy;
            r3.xy = asuint((fxo_shader_fxo_precise_6481)).xy;
            precise float4 fxo_shader_fxo_precise_6671 = mad(asfloat(r3.xyxx), float4(0.5f, 0.5f, 0.0f, 0.0f), asfloat(r4.xyxx));
            o3.xy = (fxo_shader_fxo_precise_6671).xy;
            o3.zw = ((-asfloat(r3.xxxy))).zw;
            precise float4 fxo_shader_fxo_precise_6857 = asfloat(r0.xyzw) * float4(TintlColor.x, TintlColor.y, TintlColor.z, TintlColor.w).xyzw;
            r0.xyzw = asuint((fxo_shader_fxo_precise_6857)).xyzw;
            precise float4 fxo_shader_fxo_precise_7032 = asfloat(r0.xyzx) * float4(lightMultipliers.x, lightMultipliers.y, lightMultipliers.z, lightMultipliers.w).xxxx;
            o4.xyz = (fxo_shader_fxo_precise_7032).xyz;
            r0.x = asuint((asfloat((float4(0.0f, 0.0f, 0.0f, 0.0f) != float4(g_fogParams.m_colorEdgeFog.x, g_fogParams.m_colorEdgeFog.y, g_fogParams.m_colorEdgeFog.z, g_fogParams.m_colorEdgeFog.w).wwww) ? 0xffffffffu : 0u))).x;
            precise float4 fxo_shader_fxo_precise_7441 = asfloat(r1.xzxz) + (-float4(g_fogParams.m_innerBB.x, g_fogParams.m_innerBB.y, g_fogParams.m_innerBB.z, g_fogParams.m_innerBB.w).xyzw);
            r3.xyzw = asuint((fxo_shader_fxo_precise_7441)).xyzw;
            precise float4 fxo_shader_fxo_precise_7663 = saturate(asfloat(r3.xyzw) * float4(g_fogParams.m_outerBB.x, g_fogParams.m_outerBB.y, g_fogParams.m_outerBB.z, g_fogParams.m_outerBB.w).xyzw);
            r3.xyzw = asuint((fxo_shader_fxo_precise_7663)).xyzw;
            r0.yz = asuint((max(asfloat(r3.yywy), asfloat(r3.xxzx)))).yz;
            r0.y = asuint((max(asfloat(r0.zzzz), asfloat(r0.yyyy)))).y;
            precise float4 fxo_shader_fxo_precise_8022 = mad((-asfloat(r1.yyyy)), (0.001f).xxxx, float4(g_fogParams.m_scatterStartEnabled.x, g_fogParams.m_scatterStartEnabled.y, g_fogParams.m_scatterStartEnabled.z, g_fogParams.m_scatterStartEnabled.w).zzzz);
            r0.z = asuint((fxo_shader_fxo_precise_8022)).z;
            precise float4 fxo_shader_fxo_precise_8303 = saturate(asfloat(r0.zzzz) * float4(g_fogParams.m_scatterStartEnabled.x, g_fogParams.m_scatterStartEnabled.y, g_fogParams.m_scatterStartEnabled.z, g_fogParams.m_scatterStartEnabled.w).wwww);
            r0.z = asuint((fxo_shader_fxo_precise_8303)).z;
            precise float4 fxo_shader_fxo_precise_8574 = asfloat(r0.zzzz) * asfloat(r0.yyyy);
            r0.y = asuint((fxo_shader_fxo_precise_8574)).y;
            r0.x = (r0.yyyy & r0.xxxx).x;
            r0.y = asuint((max(float4(g_fogParams.m_scatterColorSunExp.x, g_fogParams.m_scatterColorSunExp.y, g_fogParams.m_scatterColorSunExp.z, g_fogParams.m_scatterColorSunExp.w).wwww, (1e-04f).xxxx))).y;
            precise float4 fxo_shader_fxo_precise_8924 = asfloat(r1.xyzx) + (-float4(g_cameraPos.x, g_cameraPos.y, g_cameraPos.z, g_cameraPos.w).xyzx);
            r3.xyz = asuint((fxo_shader_fxo_precise_8924)).xyz;
            r0.z = asuint((dot(asfloat(r3.xyzx).xyz, asfloat(r3.xyzx).xyz).xxxx)).z;
            r1.w = asuint((rsqrt(asfloat(r0.zzzz)))).w;
            precise float4 fxo_shader_fxo_precise_9229 = asfloat(r1.wwww) * asfloat(r3.xxyz);
            r3.xzw = asuint((fxo_shader_fxo_precise_9229)).xzw;
            r2.z = asuint((asfloat(((0.001f).xxxx < abs(asfloat(r3.yyyy))) ? 0xffffffffu : 0u))).z;
            r2.z = asuint((asuint(asfloat(r2.zzzz)) != 0u ? asfloat(r3.yyyy) : (0.001f).xxxx)).z;
            precise float4 fxo_shader_fxo_precise_9529 = asfloat(r2.zzzz) * float4(g_fogParams.m_densityHeightFalloffDistance.x, g_fogParams.m_densityHeightFalloffDistance.y, g_fogParams.m_densityHeightFalloffDistance.z, g_fogParams.m_densityHeightFalloffDistance.w).yyyy;
            r2.z = asuint((fxo_shader_fxo_precise_9529)).z;
            r3.y = asuint((exp2((-asfloat(r2.zzzz))))).y;
            precise float4 fxo_shader_fxo_precise_9876 = (-asfloat(r3.yyyy)) + (1.0f).xxxx;
            r3.y = asuint((fxo_shader_fxo_precise_9876)).y;
            precise float4 fxo_shader_fxo_precise_9992 = asfloat(r3.yyyy) * float4(g_fogParamsView.x, g_fogParamsView.y, g_fogParamsView.z, g_fogParamsView.w).xxxx;
            r3.y = asuint((fxo_shader_fxo_precise_9992)).y;
            precise float4 fxo_shader_fxo_precise_10181 = asfloat(r3.yyyy) / asfloat(r2.zzzz);
            r2.z = asuint((fxo_shader_fxo_precise_10181)).z;
            precise float4 fxo_shader_fxo_precise_10301 = mad(asfloat(r0.zzzz), asfloat(r1.wwww), (-float4(g_fogParams.m_densityHeightFalloffDistance.x, g_fogParams.m_densityHeightFalloffDistance.y, g_fogParams.m_densityHeightFalloffDistance.z, g_fogParams.m_densityHeightFalloffDistance.w).zzzz));
            r3.y = asuint((fxo_shader_fxo_precise_10301)).y;
            r3.y = asuint((max(asfloat(r3.yyyy), (0.0f).xxxx))).y;
            precise float4 fxo_shader_fxo_precise_10684 = asfloat(r2.zzzz) * asfloat(r3.yyyy);
            r3.y = asuint((fxo_shader_fxo_precise_10684)).y;
            r3.x = asuint((saturate(dot(asfloat(r3.xzwx).xyz, (-float4(g_sunLight.m_dir.x, g_sunLight.m_dir.y, g_sunLight.m_dir.z, 0.0f).xyzx).xyz).xxxx))).x;
            r3.x = asuint((log2(asfloat(r3.xxxx)))).x;
            precise float4 fxo_shader_fxo_precise_11002 = asfloat(r0.yyyy) * asfloat(r3.xxxx);
            r0.y = asuint((fxo_shader_fxo_precise_11002)).y;
            r0.y = asuint((exp2(asfloat(r0.yyyy)))).y;
            precise float4 fxo_shader_fxo_precise_11169 = asfloat(r0.yyyy) * float4(g_fogParams.m_scatterColorSunExp.x, g_fogParams.m_scatterColorSunExp.y, g_fogParams.m_scatterColorSunExp.z, g_fogParams.m_scatterColorSunExp.w).xxyz;
            r3.xzw = asuint((fxo_shader_fxo_precise_11169)).xzw;
            precise float4 fxo_shader_fxo_precise_11432 = mad(asfloat(r0.zzzz), asfloat(r1.wwww), (-float4(g_fogParams.m_scatterStartEnabled.x, g_fogParams.m_scatterStartEnabled.y, g_fogParams.m_scatterStartEnabled.z, g_fogParams.m_scatterStartEnabled.w).xxxx));
            r0.y = asuint((fxo_shader_fxo_precise_11432)).y;
            r0.y = asuint((max(asfloat(r0.yyyy), (0.0f).xxxx))).y;
            precise float4 fxo_shader_fxo_precise_11779 = asfloat(r0.yyyy) * asfloat(r2.zzzz);
            r0.y = asuint((fxo_shader_fxo_precise_11779)).y;
            r0.y = asuint((exp2((-asfloat(r0.yyyy))))).y;
            r0.y = asuint((min(asfloat(r0.yyyy), (1.0f).xxxx))).y;
            precise float4 fxo_shader_fxo_precise_12008 = (-asfloat(r0.yyyy)) + (1.0f).xxxx;
            r0.y = asuint((fxo_shader_fxo_precise_12008)).y;
            precise float4 fxo_shader_fxo_precise_12126 = (-asfloat(r0.yyyy)) + (1.0f).xxxx;
            r1.w = asuint((fxo_shader_fxo_precise_12126)).w;
            precise float4 fxo_shader_fxo_precise_12244 = mad(asfloat(r0.xxxx), asfloat(r1.wwww), asfloat(r0.yyyy));
            r0.y = asuint((fxo_shader_fxo_precise_12244)).y;
            precise float4 fxo_shader_fxo_precise_12386 = asfloat(r0.yyyy) * asfloat(r3.xxzw);
            r3.xzw = asuint((fxo_shader_fxo_precise_12386)).xzw;
            r0.y = asuint((exp2((-asfloat(r3.yyyy))))).y;
            r0.y = asuint((min(asfloat(r0.yyyy), (1.0f).xxxx))).y;
            precise float4 fxo_shader_fxo_precise_12619 = (-asfloat(r0.yyyy)) + (1.0f).xxxx;
            r0.y = asuint((fxo_shader_fxo_precise_12619)).y;
            precise float4 fxo_shader_fxo_precise_12737 = (-asfloat(r0.yyyy)) + (1.0f).xxxx;
            r1.w = asuint((fxo_shader_fxo_precise_12737)).w;
            precise float4 fxo_shader_fxo_precise_12855 = mad(asfloat(r0.xxxx), asfloat(r1.wwww), asfloat(r0.yyyy));
            r0.x = asuint((fxo_shader_fxo_precise_12855)).x;
            precise float4 fxo_shader_fxo_precise_12997 = mad(float4(g_fogParams.m_colorEdgeFog.x, g_fogParams.m_colorEdgeFog.y, g_fogParams.m_colorEdgeFog.z, g_fogParams.m_colorEdgeFog.w).xyzx, asfloat(r0.xxxx), asfloat(r3.xzwx));
            r3.xyz = asuint((fxo_shader_fxo_precise_12997)).xyz;
            precise float4 fxo_shader_fxo_precise_13258 = asfloat(r3.xyzx) * float4(g_fogParams.m_scatterStartEnabled.x, g_fogParams.m_scatterStartEnabled.y, g_fogParams.m_scatterStartEnabled.z, g_fogParams.m_scatterStartEnabled.w).yyyy;
            r3.xyz = asuint((fxo_shader_fxo_precise_13258)).xyz;
            precise float4 fxo_shader_fxo_precise_13525 = mad((-asfloat(r0.xxxx)), float4(g_fogParams.m_scatterStartEnabled.x, g_fogParams.m_scatterStartEnabled.y, g_fogParams.m_scatterStartEnabled.z, g_fogParams.m_scatterStartEnabled.w).yyyy, (1.0f).xxxx);
            r3.w = asuint((fxo_shader_fxo_precise_13525)).w;
        }
        else {

            v0.xyzw = input.position0;
            v1.x = asfloat(input.normal0);
            v2.xyzw = input.color0;
            v3.xy = input.texcoord0;
            v4.xy = input.texcoord1;

            precise float4 fxo_shader_fxo_precise_0 = v0.yyyy * float4(g_world[1][0], g_world[1][1], g_world[1][2], g_world[1][3]).xyzx;
            r0.xyz = asuint((fxo_shader_fxo_precise_0)).xyz;
            precise float4 fxo_shader_fxo_precise_162 = mad(v0.xxxx, float4(g_world[0][0], g_world[0][1], g_world[0][2], g_world[0][3]).xyzx, asfloat(r0.xyzx));
            r0.xyz = asuint((fxo_shader_fxo_precise_162)).xyz;
            precise float4 fxo_shader_fxo_precise_350 = mad(v0.zzzz, float4(g_world[2][0], g_world[2][1], g_world[2][2], g_world[2][3]).xyzx, asfloat(r0.xyzx));
            r0.xyz = asuint((fxo_shader_fxo_precise_350)).xyz;
            precise float4 fxo_shader_fxo_precise_538 = mad(v0.wwww, float4(g_world[3][0], g_world[3][1], g_world[3][2], g_world[3][3]).xyzx, asfloat(r0.xyzx));
            r0.xyz = asuint((fxo_shader_fxo_precise_538)).xyz;
            precise float4 fxo_shader_fxo_precise_726 = asfloat(r0.yyyy) * float4(g_viewProjMat[1][0], g_viewProjMat[1][1], g_viewProjMat[1][2], g_viewProjMat[1][3]).xyzw;
            r1.xyzw = asuint((fxo_shader_fxo_precise_726)).xyzw;
            precise float4 fxo_shader_fxo_precise_927 = mad(asfloat(r0.xxxx), float4(g_viewProjMat[0][0], g_viewProjMat[0][1], g_viewProjMat[0][2], g_viewProjMat[0][3]).xyzw, asfloat(r1.xyzw));
            r1.xyzw = asuint((fxo_shader_fxo_precise_927)).xyzw;
            precise float4 fxo_shader_fxo_precise_1150 = mad(asfloat(r0.zzzz), float4(g_viewProjMat[2][0], g_viewProjMat[2][1], g_viewProjMat[2][2], g_viewProjMat[2][3]).xyzw, asfloat(r1.xyzw));
            r1.xyzw = asuint((fxo_shader_fxo_precise_1150)).xyzw;
            precise float4 fxo_shader_fxo_precise_1375 = asfloat(r1.xyzw) + float4(g_viewProjMat[3][0], g_viewProjMat[3][1], g_viewProjMat[3][2], g_viewProjMat[3][3]).xyzw;
            r1.xyzw = asuint((fxo_shader_fxo_precise_1375)).xyzw;
            precise float4 fxo_shader_fxo_precise_1578 = asfloat(r1.zzzz) + (-float4(diffuseUVSpeedAlphaOffset.x, diffuseUVSpeedAlphaOffset.y, diffuseUVSpeedAlphaOffset.z, diffuseUVSpeedAlphaOffset.w).wwww);
            o0.z = (fxo_shader_fxo_precise_1578).z;
            precise float4 fxo_shader_fxo_precise_1802 = mad(float4(g_time.x, g_time.y, g_time.z, g_time.w).xxxx, float4(diffuseUVSpeedAlphaOffset.x, diffuseUVSpeedAlphaOffset.y, diffuseUVSpeedAlphaOffset.z, diffuseUVSpeedAlphaOffset.w).xyxx, v3.xyxx);
            r2.xy = asuint((fxo_shader_fxo_precise_1802)).xy;
            precise float4 fxo_shader_fxo_precise_2081 = mad(float4(g_time.x, g_time.y, g_time.z, g_time.w).xxxx, float4(distortion_UV_Speed_Amount.x, distortion_UV_Speed_Amount.y, distortion_UV_Speed_Amount.z, distortion_UV_Speed_Amount.w).xyxx, v3.xyxx);
            o2.xy = (fxo_shader_fxo_precise_2081).xy;
            precise float4 fxo_shader_fxo_precise_2356 = mad(float4(g_time.x, g_time.y, g_time.z, g_time.w).xxxx, float4(fireMult, Mask_UV_speed_X, Mask_UV_speed_Y, asfloat((g_enableEnvMultiplier) ? 0xffffffffu : 0u)).yyyz, v4.xxxy);
            o2.zw = (fxo_shader_fxo_precise_2356).zw;
            precise float4 fxo_shader_fxo_precise_2608 = mad(float4(g_time.x, g_time.y, g_time.z, g_time.w).xxxx, float4(softFactor, fadeMinDistance, fadeMaxDistance, Fire_UV_speed_X).wwww, v3.xxxx);
            r3.x = asuint((fxo_shader_fxo_precise_2608)).x;
            precise float4 fxo_shader_fxo_precise_2832 = mad(float4(g_time.x, g_time.y, g_time.z, g_time.w).xxxx, float4(Fire_UV_speed_Y, Fire_distortion_X, Fire_distortion_Y, fireAlphaTrim).xxxx, v3.yyyy);
            r3.y = asuint((fxo_shader_fxo_precise_2832)).y;
            precise float4 fxo_shader_fxo_precise_3063 = (-v2.wwww) + float4(diffuseUVSpeedAlphaOffset.x, diffuseUVSpeedAlphaOffset.y, diffuseUVSpeedAlphaOffset.z, diffuseUVSpeedAlphaOffset.w).zzzz;
            r0.w = asuint((fxo_shader_fxo_precise_3063)).w;
            precise float4 fxo_shader_fxo_precise_3286 = abs(asfloat(r0.wwww)) * float4(distortion_UV_Speed_Amount.x, distortion_UV_Speed_Amount.y, distortion_UV_Speed_Amount.z, distortion_UV_Speed_Amount.w).zzzw;
            r2.zw = asuint((fxo_shader_fxo_precise_3286)).zw;
            precise float4 fxo_shader_fxo_precise_3526 = mad(asfloat(r2.zwzz), float4(0.5f, 0.5f, 0.0f, 0.0f), asfloat(r2.xyxx));
            o1.xy = (fxo_shader_fxo_precise_3526).xy;
            o1.zw = ((-asfloat(r2.zzzw))).zw;
            precise float4 fxo_shader_fxo_precise_3708 = abs(asfloat(r0.wwww)) * float4(Fire_UV_speed_Y, Fire_distortion_X, Fire_distortion_Y, fireAlphaTrim).yzyy;
            r2.xy = asuint((fxo_shader_fxo_precise_3708)).xy;
            precise float4 fxo_shader_fxo_precise_3898 = mad(asfloat(r2.xyxx), float4(0.5f, 0.5f, 0.0f, 0.0f), asfloat(r3.xyxx));
            o3.xy = (fxo_shader_fxo_precise_3898).xy;
            o3.zw = ((-asfloat(r2.xxxy))).zw;
            precise float4 fxo_shader_fxo_precise_4080 = v2.xyzw * float4(TintlColor.x, TintlColor.y, TintlColor.z, TintlColor.w).xyzw;
            r2.xyzw = asuint((fxo_shader_fxo_precise_4080)).xyzw;
            precise float4 fxo_shader_fxo_precise_4246 = asfloat(r2.xyzx) * float4(lightMultipliers.x, lightMultipliers.y, lightMultipliers.z, lightMultipliers.w).xxxx;
            o4.xyz = (fxo_shader_fxo_precise_4246).xyz;
            r0.w = asuint((asfloat((float4(0.0f, 0.0f, 0.0f, 0.0f) != float4(g_fogParams.m_colorEdgeFog.x, g_fogParams.m_colorEdgeFog.y, g_fogParams.m_colorEdgeFog.z, g_fogParams.m_colorEdgeFog.w).wwww) ? 0xffffffffu : 0u))).w;
            precise float4 fxo_shader_fxo_precise_4653 = asfloat(r0.xzxz) + (-float4(g_fogParams.m_innerBB.x, g_fogParams.m_innerBB.y, g_fogParams.m_innerBB.z, g_fogParams.m_innerBB.w).xyzw);
            r3.xyzw = asuint((fxo_shader_fxo_precise_4653)).xyzw;
            precise float4 fxo_shader_fxo_precise_4875 = saturate(asfloat(r3.xyzw) * float4(g_fogParams.m_outerBB.x, g_fogParams.m_outerBB.y, g_fogParams.m_outerBB.z, g_fogParams.m_outerBB.w).xyzw);
            r3.xyzw = asuint((fxo_shader_fxo_precise_4875)).xyzw;
            r2.xy = asuint((max(asfloat(r3.ywyy), asfloat(r3.xzxx)))).xy;
            r1.z = asuint((max(asfloat(r2.yyyy), asfloat(r2.xxxx)))).z;
            precise float4 fxo_shader_fxo_precise_5234 = mad((-asfloat(r0.yyyy)), (0.001f).xxxx, float4(g_fogParams.m_scatterStartEnabled.x, g_fogParams.m_scatterStartEnabled.y, g_fogParams.m_scatterStartEnabled.z, g_fogParams.m_scatterStartEnabled.w).zzzz);
            r2.x = asuint((fxo_shader_fxo_precise_5234)).x;
            precise float4 fxo_shader_fxo_precise_5515 = saturate(asfloat(r2.xxxx) * float4(g_fogParams.m_scatterStartEnabled.x, g_fogParams.m_scatterStartEnabled.y, g_fogParams.m_scatterStartEnabled.z, g_fogParams.m_scatterStartEnabled.w).wwww);
            r2.x = asuint((fxo_shader_fxo_precise_5515)).x;
            precise float4 fxo_shader_fxo_precise_5786 = asfloat(r1.zzzz) * asfloat(r2.xxxx);
            r1.z = asuint((fxo_shader_fxo_precise_5786)).z;
            r0.w = (r0.wwww & r1.zzzz).w;
            r1.z = asuint((max(float4(g_fogParams.m_scatterColorSunExp.x, g_fogParams.m_scatterColorSunExp.y, g_fogParams.m_scatterColorSunExp.z, g_fogParams.m_scatterColorSunExp.w).wwww, (1e-04f).xxxx))).z;
            precise float4 fxo_shader_fxo_precise_6136 = asfloat(r0.xyzx) + (-float4(g_cameraPos.x, g_cameraPos.y, g_cameraPos.z, g_cameraPos.w).xyzx);
            r2.xyz = asuint((fxo_shader_fxo_precise_6136)).xyz;
            r3.x = asuint((dot(asfloat(r2.xyzx).xyz, asfloat(r2.xyzx).xyz).xxxx)).x;
            r3.y = asuint((rsqrt(asfloat(r3.xxxx)))).y;
            precise float4 fxo_shader_fxo_precise_6441 = asfloat(r2.xyzx) * asfloat(r3.yyyy);
            r4.xyz = asuint((fxo_shader_fxo_precise_6441)).xyz;
            r2.x = asuint((asfloat(((0.001f).xxxx < abs(asfloat(r2.yyyy))) ? 0xffffffffu : 0u))).x;
            r2.x = asuint((asuint(asfloat(r2.xxxx)) != 0u ? asfloat(r2.yyyy) : (0.001f).xxxx)).x;
            precise float4 fxo_shader_fxo_precise_6741 = asfloat(r2.xxxx) * float4(g_fogParams.m_densityHeightFalloffDistance.x, g_fogParams.m_densityHeightFalloffDistance.y, g_fogParams.m_densityHeightFalloffDistance.z, g_fogParams.m_densityHeightFalloffDistance.w).yyyy;
            r2.x = asuint((fxo_shader_fxo_precise_6741)).x;
            r2.y = asuint((exp2((-asfloat(r2.xxxx))))).y;
            precise float4 fxo_shader_fxo_precise_7088 = (-asfloat(r2.yyyy)) + (1.0f).xxxx;
            r2.y = asuint((fxo_shader_fxo_precise_7088)).y;
            precise float4 fxo_shader_fxo_precise_7204 = asfloat(r2.yyyy) * float4(g_fogParamsView.x, g_fogParamsView.y, g_fogParamsView.z, g_fogParamsView.w).xxxx;
            r2.y = asuint((fxo_shader_fxo_precise_7204)).y;
            precise float4 fxo_shader_fxo_precise_7393 = asfloat(r2.yyyy) / asfloat(r2.xxxx);
            r2.x = asuint((fxo_shader_fxo_precise_7393)).x;
            precise float4 fxo_shader_fxo_precise_7511 = mad(asfloat(r3.xxxx), asfloat(r3.yyyy), (-float4(g_fogParams.m_densityHeightFalloffDistance.x, g_fogParams.m_densityHeightFalloffDistance.y, g_fogParams.m_densityHeightFalloffDistance.z, g_fogParams.m_densityHeightFalloffDistance.w).zzzz));
            r2.y = asuint((fxo_shader_fxo_precise_7511)).y;
            r2.y = asuint((max(asfloat(r2.yyyy), (0.0f).xxxx))).y;
            precise float4 fxo_shader_fxo_precise_7892 = asfloat(r2.yyyy) * asfloat(r2.xxxx);
            r2.y = asuint((fxo_shader_fxo_precise_7892)).y;
            r2.z = asuint((saturate(dot(asfloat(r4.xyzx).xyz, (-float4(g_sunLight.m_dir.x, g_sunLight.m_dir.y, g_sunLight.m_dir.z, 0.0f).xyzx).xyz).xxxx))).z;
            r2.z = asuint((log2(asfloat(r2.zzzz)))).z;
            precise float4 fxo_shader_fxo_precise_8208 = asfloat(r1.zzzz) * asfloat(r2.zzzz);
            r1.z = asuint((fxo_shader_fxo_precise_8208)).z;
            r1.z = asuint((exp2(asfloat(r1.zzzz)))).z;
            precise float4 fxo_shader_fxo_precise_8373 = asfloat(r1.zzzz) * float4(g_fogParams.m_scatterColorSunExp.x, g_fogParams.m_scatterColorSunExp.y, g_fogParams.m_scatterColorSunExp.z, g_fogParams.m_scatterColorSunExp.w).xyzx;
            r4.xyz = asuint((fxo_shader_fxo_precise_8373)).xyz;
            precise float4 fxo_shader_fxo_precise_8634 = mad(asfloat(r3.xxxx), asfloat(r3.yyyy), (-float4(g_fogParams.m_scatterStartEnabled.x, g_fogParams.m_scatterStartEnabled.y, g_fogParams.m_scatterStartEnabled.z, g_fogParams.m_scatterStartEnabled.w).xxxx));
            r1.z = asuint((fxo_shader_fxo_precise_8634)).z;
            r1.z = asuint((max(asfloat(r1.zzzz), (0.0f).xxxx))).z;
            precise float4 fxo_shader_fxo_precise_8979 = asfloat(r1.zzzz) * asfloat(r2.xxxx);
            r1.z = asuint((fxo_shader_fxo_precise_8979)).z;
            r1.z = asuint((exp2((-asfloat(r1.zzzz))))).z;
            r1.z = asuint((min(asfloat(r1.zzzz), (1.0f).xxxx))).z;
            precise float4 fxo_shader_fxo_precise_9206 = (-asfloat(r1.zzzz)) + (1.0f).xxxx;
            r1.z = asuint((fxo_shader_fxo_precise_9206)).z;
            precise float4 fxo_shader_fxo_precise_9322 = (-asfloat(r1.zzzz)) + (1.0f).xxxx;
            r2.x = asuint((fxo_shader_fxo_precise_9322)).x;
            precise float4 fxo_shader_fxo_precise_9438 = mad(asfloat(r0.wwww), asfloat(r2.xxxx), asfloat(r1.zzzz));
            r1.z = asuint((fxo_shader_fxo_precise_9438)).z;
            precise float4 fxo_shader_fxo_precise_9578 = asfloat(r1.zzzz) * asfloat(r4.xxyz);
            r3.yzw = asuint((fxo_shader_fxo_precise_9578)).yzw;
            r1.z = asuint((exp2((-asfloat(r2.yyyy))))).z;
            r1.z = asuint((min(asfloat(r1.zzzz), (1.0f).xxxx))).z;
            precise float4 fxo_shader_fxo_precise_9809 = (-asfloat(r1.zzzz)) + (1.0f).xxxx;
            r1.z = asuint((fxo_shader_fxo_precise_9809)).z;
            precise float4 fxo_shader_fxo_precise_9925 = (-asfloat(r1.zzzz)) + (1.0f).xxxx;
            r2.x = asuint((fxo_shader_fxo_precise_9925)).x;
            precise float4 fxo_shader_fxo_precise_10041 = mad(asfloat(r0.wwww), asfloat(r2.xxxx), asfloat(r1.zzzz));
            r0.w = asuint((fxo_shader_fxo_precise_10041)).w;
            precise float4 fxo_shader_fxo_precise_10183 = mad(float4(g_fogParams.m_colorEdgeFog.x, g_fogParams.m_colorEdgeFog.y, g_fogParams.m_colorEdgeFog.z, g_fogParams.m_colorEdgeFog.w).xyzx, asfloat(r0.wwww), asfloat(r3.yzwy));
            r2.xyz = asuint((fxo_shader_fxo_precise_10183)).xyz;
            precise float4 fxo_shader_fxo_precise_10444 = asfloat(r2.xyzx) * float4(g_fogParams.m_scatterStartEnabled.x, g_fogParams.m_scatterStartEnabled.y, g_fogParams.m_scatterStartEnabled.z, g_fogParams.m_scatterStartEnabled.w).yyyy;
            r4.xyz = asuint((fxo_shader_fxo_precise_10444)).xyz;
            precise float4 fxo_shader_fxo_precise_10711 = mad((-asfloat(r0.wwww)), float4(g_fogParams.m_scatterStartEnabled.x, g_fogParams.m_scatterStartEnabled.y, g_fogParams.m_scatterStartEnabled.z, g_fogParams.m_scatterStartEnabled.w).yyyy, (1.0f).xxxx);
            r4.w = asuint((fxo_shader_fxo_precise_10711)).w;
        }
    }
    if (asuint((float4(g_volumetricFogParams.fogStart, g_volumetricFogParams.fogDistance, asfloat(g_volumetricFogParams.fogTextureDepth), asfloat(g_volumetricFogParams.fogEnabled)).wwww).x) != 0u) {
        if (fxo_selection1 == true) {
            r0.x = asuint((sqrt(asfloat(r0.zzzz)))).x;
            if (fxo_selection0 == true) {
                precise float4 fxo_shader_fxo_precise_15529 = asfloat(r0.xxxx) / float4(g_volumetricFogParams.fogStart, g_volumetricFogParams.fogDistance, asfloat(g_volumetricFogParams.fogTextureDepth), asfloat(g_volumetricFogParams.fogEnabled)).yyyy;
                r0.x = asuint((fxo_shader_fxo_precise_15529)).x;
                precise float4 fxo_shader_fxo_precise_15810 = asfloat(r1.yyyy) * float4(g_jitteredViewProjMat[1][0], g_jitteredViewProjMat[1][1], g_jitteredViewProjMat[1][2], g_jitteredViewProjMat[1][3]).xywx;
                r4.xyz = asuint((fxo_shader_fxo_precise_15810)).xyz;
                precise float4 fxo_shader_fxo_precise_16053 = mad(asfloat(r1.xxxx), float4(g_jitteredViewProjMat[0][0], g_jitteredViewProjMat[0][1], g_jitteredViewProjMat[0][2], g_jitteredViewProjMat[0][3]).xyxw, asfloat(r4.xyxz));
                r1.xyw = asuint((fxo_shader_fxo_precise_16053)).xyw;
                precise float4 fxo_shader_fxo_precise_16318 = mad(asfloat(r1.zzzz), float4(g_jitteredViewProjMat[2][0], g_jitteredViewProjMat[2][1], g_jitteredViewProjMat[2][2], g_jitteredViewProjMat[2][3]).xywx, asfloat(r1.xywx));
                r1.xyz = asuint((fxo_shader_fxo_precise_16318)).xyz;
                precise float4 fxo_shader_fxo_precise_16583 = asfloat(r1.xyzx) + float4(g_jitteredViewProjMat[3][0], g_jitteredViewProjMat[3][1], g_jitteredViewProjMat[3][2], g_jitteredViewProjMat[3][3]).xywx;
                r1.xyz = asuint((fxo_shader_fxo_precise_16583)).xyz;
                precise float4 fxo_shader_fxo_precise_16826 = asfloat(r1.xxyx) / asfloat(r1.zzzz);
                r0.yz = asuint((fxo_shader_fxo_precise_16826)).yz;
                precise float4 fxo_shader_fxo_precise_16956 = saturate(mad(asfloat(r0.yzyy), float4(0.5f, -0.5f, 0.0f, 0.0f), float4(0.5f, 0.5f, 0.0f, 0.0f)));
                r1.xy = asuint((fxo_shader_fxo_precise_16956)).xy;
            }
            else {
                precise float4 fxo_shader_fxo_precise_14052 = asfloat(r0.xxxx) / float4(g_volumetricFogParams.fogStart, g_volumetricFogParams.fogDistance, asfloat(g_volumetricFogParams.fogTextureDepth), asfloat(g_volumetricFogParams.fogEnabled)).yyyy;
                r0.x = asuint((fxo_shader_fxo_precise_14052)).x;
                precise float4 fxo_shader_fxo_precise_14333 = asfloat(r1.yyyy) * float4(g_jitteredViewProjMat[1][0], g_jitteredViewProjMat[1][1], g_jitteredViewProjMat[1][2], g_jitteredViewProjMat[1][3]).xywx;
                r4.xyz = asuint((fxo_shader_fxo_precise_14333)).xyz;
                precise float4 fxo_shader_fxo_precise_14576 = mad(asfloat(r1.xxxx), float4(g_jitteredViewProjMat[0][0], g_jitteredViewProjMat[0][1], g_jitteredViewProjMat[0][2], g_jitteredViewProjMat[0][3]).xyxw, asfloat(r4.xyxz));
                r1.xyw = asuint((fxo_shader_fxo_precise_14576)).xyw;
                precise float4 fxo_shader_fxo_precise_14841 = mad(asfloat(r1.zzzz), float4(g_jitteredViewProjMat[2][0], g_jitteredViewProjMat[2][1], g_jitteredViewProjMat[2][2], g_jitteredViewProjMat[2][3]).xywx, asfloat(r1.xywx));
                r1.xyz = asuint((fxo_shader_fxo_precise_14841)).xyz;
                precise float4 fxo_shader_fxo_precise_15106 = asfloat(r1.xyzx) + float4(g_jitteredViewProjMat[3][0], g_jitteredViewProjMat[3][1], g_jitteredViewProjMat[3][2], g_jitteredViewProjMat[3][3]).xywx;
                r1.xyz = asuint((fxo_shader_fxo_precise_15106)).xyz;
                precise float4 fxo_shader_fxo_precise_15349 = asfloat(r1.xxyx) / asfloat(r1.zzzz);
                r0.yz = asuint((fxo_shader_fxo_precise_15349)).yz;
                precise float4 fxo_shader_fxo_precise_15479 = saturate(mad(asfloat(r0.yzyy), float4(0.5f, -0.5f, 0.0f, 0.0f), float4(0.5f, 0.5f, 0.0f, 0.0f)));
                r1.xy = asuint((fxo_shader_fxo_precise_15479)).xy;
            }
            r0.y = asuint((float4(asuint(float4(g_volumetricFogParams.fogStart, g_volumetricFogParams.fogDistance, asfloat(g_volumetricFogParams.fogTextureDepth), asfloat(g_volumetricFogParams.fogEnabled)).zzzz)))).y;
            if (fxo_selection0 == true) {
                precise float4 fxo_shader_fxo_precise_17360 = asfloat(r0.yyyy) * asfloat(r0.xxxx);
                r0.x = asuint((fxo_shader_fxo_precise_17360)).x;
                precise float4 fxo_shader_fxo_precise_17488 = asfloat(r0.xxxx) / float4(g_volumetricFogParams.curveCConst, g_volumetricFogParams.curvePConst, 0.0f, 0.0f).xxxx;
                r0.x = asuint((fxo_shader_fxo_precise_17488)).x;
                precise float4 fxo_shader_fxo_precise_17693 = asfloat(r0.xxxx) + (1.0f).xxxx;
                r0.x = asuint((fxo_shader_fxo_precise_17693)).x;
            }
            else {
                precise float4 fxo_shader_fxo_precise_15883 = asfloat(r0.yyyy) * asfloat(r0.xxxx);
                r0.x = asuint((fxo_shader_fxo_precise_15883)).x;
                precise float4 fxo_shader_fxo_precise_16011 = asfloat(r0.xxxx) / float4(g_volumetricFogParams.curveCConst, g_volumetricFogParams.curvePConst, 0.0f, 0.0f).xxxx;
                r0.x = asuint((fxo_shader_fxo_precise_16011)).x;
                precise float4 fxo_shader_fxo_precise_16216 = asfloat(r0.xxxx) + (1.0f).xxxx;
                r0.x = asuint((fxo_shader_fxo_precise_16216)).x;
            }
            r0.x = asuint((log2(asfloat(r0.xxxx)))).x;
            if (fxo_selection0 == true) {
                precise float4 fxo_shader_fxo_precise_17867 = asfloat(r0.xxxx) * float4(g_volumetricFogParams.curveCConst, g_volumetricFogParams.curvePConst, 0.0f, 0.0f).yyyy;
                r0.x = asuint((fxo_shader_fxo_precise_17867)).x;
                precise float4 fxo_shader_fxo_precise_18072 = asfloat(r0.xxxx) * (1.0000002f).xxxx;
                r0.x = asuint((fxo_shader_fxo_precise_18072)).x;
                precise float4 fxo_shader_fxo_precise_18195 = saturate(asfloat(r0.xxxx) / asfloat(r0.yyyy));
                r1.z = asuint((fxo_shader_fxo_precise_18195)).z;
            }
            else {
                precise float4 fxo_shader_fxo_precise_16390 = asfloat(r0.xxxx) * float4(g_volumetricFogParams.curveCConst, g_volumetricFogParams.curvePConst, 0.0f, 0.0f).yyyy;
                r0.x = asuint((fxo_shader_fxo_precise_16390)).x;
                precise float4 fxo_shader_fxo_precise_16595 = asfloat(r0.xxxx) * (1.0000002f).xxxx;
                r0.x = asuint((fxo_shader_fxo_precise_16595)).x;
                precise float4 fxo_shader_fxo_precise_16718 = saturate(asfloat(r0.xxxx) / asfloat(r0.yyyy));
                r1.z = asuint((fxo_shader_fxo_precise_16718)).z;
            }
            r1.xyzw = asuint((g_volumetricFogTexture.SampleLevel(SS_FILTER_LINEAR_ADDRESS_CLAMP_shared, asfloat(r1.xyzx).xyz, (0.0f).xxxx.x).xyzw)).xyzw;
            if (fxo_selection0 == true) {
                precise float4 fxo_shader_fxo_precise_18483 = mad(asfloat(r3.xyzx), asfloat(r1.wwww), asfloat(r1.xyzx));
                r3.xyz = asuint((fxo_shader_fxo_precise_18483)).xyz;
                precise float4 fxo_shader_fxo_precise_18637 = asfloat(r1.wwww) * asfloat(r3.wwww);
                r3.w = asuint((fxo_shader_fxo_precise_18637)).w;
            }
            else {
                precise float4 fxo_shader_fxo_precise_17006 = mad(asfloat(r3.xyzx), asfloat(r1.wwww), asfloat(r1.xyzx));
                r3.xyz = asuint((fxo_shader_fxo_precise_17006)).xyz;
                precise float4 fxo_shader_fxo_precise_17160 = asfloat(r1.wwww) * asfloat(r3.wwww);
                r3.w = asuint((fxo_shader_fxo_precise_17160)).w;
            }
        }
        else {
            if (fxo_selection0 == true) {
                r0.x = asuint((sqrt(asfloat(r0.zzzz)))).x;
                precise float4 fxo_shader_fxo_precise_14058 = asfloat(r0.xxxx) / float4(g_volumetricFogParams.fogStart, g_volumetricFogParams.fogDistance, asfloat(g_volumetricFogParams.fogTextureDepth), asfloat(g_volumetricFogParams.fogEnabled)).yyyy;
                r0.x = asuint((fxo_shader_fxo_precise_14058)).x;
                precise float4 fxo_shader_fxo_precise_14339 = asfloat(r1.yyyy) * float4(g_jitteredViewProjMat[1][0], g_jitteredViewProjMat[1][1], g_jitteredViewProjMat[1][2], g_jitteredViewProjMat[1][3]).xywx;
                r4.xyz = asuint((fxo_shader_fxo_precise_14339)).xyz;
                precise float4 fxo_shader_fxo_precise_14582 = mad(asfloat(r1.xxxx), float4(g_jitteredViewProjMat[0][0], g_jitteredViewProjMat[0][1], g_jitteredViewProjMat[0][2], g_jitteredViewProjMat[0][3]).xyxw, asfloat(r4.xyxz));
                r1.xyw = asuint((fxo_shader_fxo_precise_14582)).xyw;
                precise float4 fxo_shader_fxo_precise_14847 = mad(asfloat(r1.zzzz), float4(g_jitteredViewProjMat[2][0], g_jitteredViewProjMat[2][1], g_jitteredViewProjMat[2][2], g_jitteredViewProjMat[2][3]).xywx, asfloat(r1.xywx));
                r1.xyz = asuint((fxo_shader_fxo_precise_14847)).xyz;
                precise float4 fxo_shader_fxo_precise_15112 = asfloat(r1.xyzx) + float4(g_jitteredViewProjMat[3][0], g_jitteredViewProjMat[3][1], g_jitteredViewProjMat[3][2], g_jitteredViewProjMat[3][3]).xywx;
                r1.xyz = asuint((fxo_shader_fxo_precise_15112)).xyz;
                precise float4 fxo_shader_fxo_precise_15355 = asfloat(r1.xxyx) / asfloat(r1.zzzz);
                r0.yz = asuint((fxo_shader_fxo_precise_15355)).yz;
                precise float4 fxo_shader_fxo_precise_15485 = saturate(mad(asfloat(r0.yzyy), float4(0.5f, -0.5f, 0.0f, 0.0f), float4(0.5f, 0.5f, 0.0f, 0.0f)));
                r1.xy = asuint((fxo_shader_fxo_precise_15485)).xy;
                r0.y = asuint((float4(asuint(float4(g_volumetricFogParams.fogStart, g_volumetricFogParams.fogDistance, asfloat(g_volumetricFogParams.fogTextureDepth), asfloat(g_volumetricFogParams.fogEnabled)).zzzz)))).y;
                precise float4 fxo_shader_fxo_precise_15889 = asfloat(r0.yyyy) * asfloat(r0.xxxx);
                r0.x = asuint((fxo_shader_fxo_precise_15889)).x;
                precise float4 fxo_shader_fxo_precise_16017 = asfloat(r0.xxxx) / float4(g_volumetricFogParams.curveCConst, g_volumetricFogParams.curvePConst, 0.0f, 0.0f).xxxx;
                r0.x = asuint((fxo_shader_fxo_precise_16017)).x;
                precise float4 fxo_shader_fxo_precise_16222 = asfloat(r0.xxxx) + (1.0f).xxxx;
                r0.x = asuint((fxo_shader_fxo_precise_16222)).x;
                r0.x = asuint((log2(asfloat(r0.xxxx)))).x;
                precise float4 fxo_shader_fxo_precise_16396 = asfloat(r0.xxxx) * float4(g_volumetricFogParams.curveCConst, g_volumetricFogParams.curvePConst, 0.0f, 0.0f).yyyy;
                r0.x = asuint((fxo_shader_fxo_precise_16396)).x;
                precise float4 fxo_shader_fxo_precise_16601 = asfloat(r0.xxxx) * (1.0000002f).xxxx;
                r0.x = asuint((fxo_shader_fxo_precise_16601)).x;
                precise float4 fxo_shader_fxo_precise_16724 = saturate(asfloat(r0.xxxx) / asfloat(r0.yyyy));
                r1.z = asuint((fxo_shader_fxo_precise_16724)).z;
                r1.xyzw = asuint((g_volumetricFogTexture.SampleLevel(SS_FILTER_LINEAR_ADDRESS_CLAMP_shared, asfloat(r1.xyzx).xyz, (0.0f).xxxx.x).xyzw)).xyzw;
                precise float4 fxo_shader_fxo_precise_17012 = mad(asfloat(r3.xyzx), asfloat(r1.wwww), asfloat(r1.xyzx));
                r3.xyz = asuint((fxo_shader_fxo_precise_17012)).xyz;
                precise float4 fxo_shader_fxo_precise_17166 = asfloat(r1.wwww) * asfloat(r3.wwww);
                r3.w = asuint((fxo_shader_fxo_precise_17166)).w;
            }
            else {
                r0.w = asuint((sqrt(asfloat(r3.xxxx)))).w;
                precise float4 fxo_shader_fxo_precise_11244 = asfloat(r0.wwww) / float4(g_volumetricFogParams.fogStart, g_volumetricFogParams.fogDistance, asfloat(g_volumetricFogParams.fogTextureDepth), asfloat(g_volumetricFogParams.fogEnabled)).yyyy;
                r0.w = asuint((fxo_shader_fxo_precise_11244)).w;
                precise float4 fxo_shader_fxo_precise_11525 = asfloat(r0.yyyy) * float4(g_jitteredViewProjMat[1][0], g_jitteredViewProjMat[1][1], g_jitteredViewProjMat[1][2], g_jitteredViewProjMat[1][3]).xywx;
                r2.xyz = asuint((fxo_shader_fxo_precise_11525)).xyz;
                precise float4 fxo_shader_fxo_precise_11768 = mad(asfloat(r0.xxxx), float4(g_jitteredViewProjMat[0][0], g_jitteredViewProjMat[0][1], g_jitteredViewProjMat[0][2], g_jitteredViewProjMat[0][3]).xywx, asfloat(r2.xyzx));
                r2.xyz = asuint((fxo_shader_fxo_precise_11768)).xyz;
                precise float4 fxo_shader_fxo_precise_12033 = mad(asfloat(r0.zzzz), float4(g_jitteredViewProjMat[2][0], g_jitteredViewProjMat[2][1], g_jitteredViewProjMat[2][2], g_jitteredViewProjMat[2][3]).xywx, asfloat(r2.xyzx));
                r0.xyz = asuint((fxo_shader_fxo_precise_12033)).xyz;
                precise float4 fxo_shader_fxo_precise_12298 = asfloat(r0.xyzx) + float4(g_jitteredViewProjMat[3][0], g_jitteredViewProjMat[3][1], g_jitteredViewProjMat[3][2], g_jitteredViewProjMat[3][3]).xywx;
                r0.xyz = asuint((fxo_shader_fxo_precise_12298)).xyz;
                precise float4 fxo_shader_fxo_precise_12541 = asfloat(r0.xyxx) / asfloat(r0.zzzz);
                r0.xy = asuint((fxo_shader_fxo_precise_12541)).xy;
                precise float4 fxo_shader_fxo_precise_12671 = saturate(mad(asfloat(r0.xyxx), float4(0.5f, -0.5f, 0.0f, 0.0f), float4(0.5f, 0.5f, 0.0f, 0.0f)));
                r0.xy = asuint((fxo_shader_fxo_precise_12671)).xy;
                r1.z = asuint((float4(asuint(float4(g_volumetricFogParams.fogStart, g_volumetricFogParams.fogDistance, asfloat(g_volumetricFogParams.fogTextureDepth), asfloat(g_volumetricFogParams.fogEnabled)).zzzz)))).z;
                precise float4 fxo_shader_fxo_precise_13075 = asfloat(r0.wwww) * asfloat(r1.zzzz);
                r0.w = asuint((fxo_shader_fxo_precise_13075)).w;
                precise float4 fxo_shader_fxo_precise_13203 = asfloat(r0.wwww) / float4(g_volumetricFogParams.curveCConst, g_volumetricFogParams.curvePConst, 0.0f, 0.0f).xxxx;
                r0.w = asuint((fxo_shader_fxo_precise_13203)).w;
                precise float4 fxo_shader_fxo_precise_13408 = asfloat(r0.wwww) + (1.0f).xxxx;
                r0.w = asuint((fxo_shader_fxo_precise_13408)).w;
                r0.w = asuint((log2(asfloat(r0.wwww)))).w;
                precise float4 fxo_shader_fxo_precise_13582 = asfloat(r0.wwww) * float4(g_volumetricFogParams.curveCConst, g_volumetricFogParams.curvePConst, 0.0f, 0.0f).yyyy;
                r0.w = asuint((fxo_shader_fxo_precise_13582)).w;
                precise float4 fxo_shader_fxo_precise_13787 = asfloat(r0.wwww) * (1.0000002f).xxxx;
                r0.w = asuint((fxo_shader_fxo_precise_13787)).w;
                precise float4 fxo_shader_fxo_precise_13910 = saturate(asfloat(r0.wwww) / asfloat(r1.zzzz));
                r0.z = asuint((fxo_shader_fxo_precise_13910)).z;
                r0.xyzw = asuint((g_volumetricFogTexture.SampleLevel(SS_FILTER_LINEAR_ADDRESS_CLAMP_shared, asfloat(r0.xyzx).xyz, (0.0f).xxxx.x).xyzw)).xyzw;
                precise float4 fxo_shader_fxo_precise_14198 = mad(asfloat(r4.xyzx), asfloat(r0.wwww), asfloat(r0.xyzx));
                r4.xyz = asuint((fxo_shader_fxo_precise_14198)).xyz;
                precise float4 fxo_shader_fxo_precise_14352 = asfloat(r0.wwww) * asfloat(r4.wwww);
                r4.w = asuint((fxo_shader_fxo_precise_14352)).w;
            }
        }
    }
    r0.x = asuint((asfloat((float4(0.0f, 0.0f, 0.0f, 0.0f) != float4(g_localFogForwardEnable.x, g_localFogForwardEnable.y, g_localFogForwardEnable.z, g_localFogForwardEnable.w).xxxx) ? 0xffffffffu : 0u))).x;
    if (fxo_selection1 == true) {
        if (fxo_selection0 == true) {
            precise float4 fxo_shader_fxo_precise_18979 = mad(asfloat(r3.xyzx), float4(g_localFogForwardParams.x, g_localFogForwardParams.y, g_localFogForwardParams.z, g_localFogForwardParams.w).wwww, float4(g_localFogForwardParams.x, g_localFogForwardParams.y, g_localFogForwardParams.z, g_localFogForwardParams.w).xyzx);
            r1.xyz = asuint((fxo_shader_fxo_precise_18979)).xyz;
            precise float4 fxo_shader_fxo_precise_19331 = asfloat(r3.wwww) * float4(g_localFogForwardParams.x, g_localFogForwardParams.y, g_localFogForwardParams.z, g_localFogForwardParams.w).wwww;
            r1.w = asuint((fxo_shader_fxo_precise_19331)).w;
            o5.xyzw = (asuint(asfloat(r0.xxxx)) != 0u ? asfloat(r1.xyzw) : asfloat(r3.xyzw)).xyzw;
            o0.xyw = (asfloat(r2.xyxw)).xyw;
            o4.w = (asfloat(r0.wwww)).w;
            o6.x = (asfloat(r2.wwww)).x;
        }
        else {
            precise float4 fxo_shader_fxo_precise_17502 = mad(asfloat(r3.xyzx), float4(g_localFogForwardParams.x, g_localFogForwardParams.y, g_localFogForwardParams.z, g_localFogForwardParams.w).wwww, float4(g_localFogForwardParams.x, g_localFogForwardParams.y, g_localFogForwardParams.z, g_localFogForwardParams.w).xyzx);
            r1.xyz = asuint((fxo_shader_fxo_precise_17502)).xyz;
            precise float4 fxo_shader_fxo_precise_17854 = asfloat(r3.wwww) * float4(g_localFogForwardParams.x, g_localFogForwardParams.y, g_localFogForwardParams.z, g_localFogForwardParams.w).wwww;
            r1.w = asuint((fxo_shader_fxo_precise_17854)).w;
            o5.xyzw = (asuint(asfloat(r0.xxxx)) != 0u ? asfloat(r1.xyzw) : asfloat(r3.xyzw)).xyzw;
            o0.xyw = (asfloat(r2.xyxw)).xyw;
            o4.w = (asfloat(r0.wwww)).w;
            o6.x = (asfloat(r2.wwww)).x;
        }
    }
    else {
        if (fxo_selection0 == true) {
            precise float4 fxo_shader_fxo_precise_17508 = mad(asfloat(r3.xyzx), float4(g_localFogForwardParams.x, g_localFogForwardParams.y, g_localFogForwardParams.z, g_localFogForwardParams.w).wwww, float4(g_localFogForwardParams.x, g_localFogForwardParams.y, g_localFogForwardParams.z, g_localFogForwardParams.w).xyzx);
            r1.xyz = asuint((fxo_shader_fxo_precise_17508)).xyz;
            precise float4 fxo_shader_fxo_precise_17860 = asfloat(r3.wwww) * float4(g_localFogForwardParams.x, g_localFogForwardParams.y, g_localFogForwardParams.z, g_localFogForwardParams.w).wwww;
            r1.w = asuint((fxo_shader_fxo_precise_17860)).w;
            o5.xyzw = (asuint(asfloat(r0.xxxx)) != 0u ? asfloat(r1.xyzw) : asfloat(r3.xyzw)).xyzw;
            o0.xyw = (asfloat(r2.xyxw)).xyw;
            o4.w = (asfloat(r0.wwww)).w;
            o6.x = (asfloat(r2.wwww)).x;
        }
        else {
            precise float4 fxo_shader_fxo_precise_14694 = mad(asfloat(r4.xyzx), float4(g_localFogForwardParams.x, g_localFogForwardParams.y, g_localFogForwardParams.z, g_localFogForwardParams.w).wwww, float4(g_localFogForwardParams.x, g_localFogForwardParams.y, g_localFogForwardParams.z, g_localFogForwardParams.w).xyzx);
            r3.xyz = asuint((fxo_shader_fxo_precise_14694)).xyz;
            precise float4 fxo_shader_fxo_precise_15046 = asfloat(r4.wwww) * float4(g_localFogForwardParams.x, g_localFogForwardParams.y, g_localFogForwardParams.z, g_localFogForwardParams.w).wwww;
            r3.w = asuint((fxo_shader_fxo_precise_15046)).w;
            o5.xyzw = (asuint(asfloat(r0.xxxx)) != 0u ? asfloat(r3.xyzw) : asfloat(r4.xyzw)).xyzw;
            o0.xyw = (asfloat(r1.xyxw)).xyw;
            o4.w = (asfloat(r2.wwww)).w;
            o6.x = (asfloat(r1.wwww)).x;
        }
    }
    output.sv_position0 = o0.xyzw;
    output.texcoord0 = o1.xyzw;
    output.texcoord1 = o2.xy;
    output.texcoord5 = o2.zw;
    output.texcoord6 = o3.xyzw;
    output.texcoord2 = o4.xyzw;
    output.texcoord3 = o5.xyzw;
    output.texcoord4 = o6.x;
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

    v0.xyzw = input.sv_position0;
    v1.xyzw = input.texcoord0;
    v2.xy = input.texcoord1;
    v2.zw = input.texcoord5;
    v3.xyzw = input.texcoord6;
    v4.xyzw = input.texcoord2;
    v5.xyzw = input.texcoord3;
    v6.x = input.texcoord4;

    r0.xyzw = asuint((tex2D(distortionSampler, v2.xyxx.xy).xyzw)).xyzw;
    precise float4 fxo_shader_fxo_precise_72 = mad(asfloat(r0.xxxy), v3.zzzw, v3.xxxy);
    r0.zw = asuint((fxo_shader_fxo_precise_72)).zw;
    precise float4 fxo_shader_fxo_precise_192 = mad(asfloat(r0.xyxx), v1.zwzz, v1.xyxx);
    r0.xy = asuint((fxo_shader_fxo_precise_192)).xy;
    r1.xyzw = asuint((tex2D(diffuseSampler, asfloat(r0.xyxx).xy).xyzw)).xyzw;
    r0.xyzw = asuint((tex2D(fireSampler, asfloat(r0.zwzz).xy).xyzw)).xyzw;
    r0.xyz = asuint((log2(asfloat(r0.xyzx)))).xyz;
    precise float4 fxo_shader_fxo_precise_518 = asfloat(r0.xyzx) * float4(g_gammaCorrection.x, g_gammaCorrection.y, g_gammaCorrection.z, g_gammaCorrection.w).xxxx;
    r0.xyz = asuint((fxo_shader_fxo_precise_518)).xyz;
    r0.xyz = asuint((exp2(asfloat(r0.xyzx)))).xyz;
    r2.xyzw = asuint((tex2D(fireMaskSampler, v2.zwzz.xy).xyzw)).xyzw;
    precise float4 fxo_shader_fxo_precise_838 = asfloat(r0.wwww) + asfloat(r2.wwww);
    r0.w = asuint((fxo_shader_fxo_precise_838)).w;
    precise float4 fxo_shader_fxo_precise_954 = asfloat(r0.wwww) + (-1.0f).xxxx;
    r0.w = asuint((fxo_shader_fxo_precise_954)).w;
    precise float4 fxo_shader_fxo_precise_1064 = saturate(asfloat(r0.wwww) * float4(Fire_UV_speed_Y, Fire_distortion_X, Fire_distortion_Y, fireAlphaTrim).wwww);
    r0.w = asuint((fxo_shader_fxo_precise_1064)).w;
    precise float4 fxo_shader_fxo_precise_1257 = asfloat(r0.wwww) * asfloat(r0.xyzx);
    r0.xyz = asuint((fxo_shader_fxo_precise_1257)).xyz;
    precise float4 fxo_shader_fxo_precise_1379 = asfloat(r2.xyzx) * asfloat(r0.xyzx);
    r0.xyz = asuint((fxo_shader_fxo_precise_1379)).xyz;
    precise float4 fxo_shader_fxo_precise_1501 = asfloat(r0.xyzx) * float4(fireMult, Mask_UV_speed_X, Mask_UV_speed_Y, asfloat((g_enableEnvMultiplier) ? 0xffffffffu : 0u)).xxxx;
    r0.xyz = asuint((fxo_shader_fxo_precise_1501)).xyz;
    r1.xyz = asuint((log2(asfloat(r1.xyzx)))).xyz;
    precise float4 fxo_shader_fxo_precise_1766 = asfloat(r1.xyzx) * float4(g_gammaCorrection.x, g_gammaCorrection.y, g_gammaCorrection.z, g_gammaCorrection.w).xxxx;
    r1.xyz = asuint((fxo_shader_fxo_precise_1766)).xyz;
    r1.xyz = asuint((exp2(asfloat(r1.xyzx)))).xyz;
    precise float4 fxo_shader_fxo_precise_2018 = mad(v4.xyzx, asfloat(r1.xyzx), asfloat(r0.xyzx));
    r0.xyz = asuint((fxo_shader_fxo_precise_2018)).xyz;
    r0.w = asuint((asuint(float4(fireMult, Mask_UV_speed_X, Mask_UV_speed_Y, asfloat((g_enableEnvMultiplier) ? 0xffffffffu : 0u)).wwww) != 0u ? float4(g_envLumMultipliers.x, g_envLumMultipliers.y, g_envLumMultipliers.z, g_envLumMultipliers.w).xxxx : (1.0f).xxxx)).w;
    precise float4 fxo_shader_fxo_precise_2419 = asfloat(r0.wwww) * asfloat(r0.xyzx);
    r0.xyz = asuint((fxo_shader_fxo_precise_2419)).xyz;
    precise float4 fxo_shader_fxo_precise_2541 = mad(asfloat(r0.xyzx), v5.wwww, v5.xyzx);
    o0.xyz = (fxo_shader_fxo_precise_2541).xyz;
    precise float4 fxo_shader_fxo_precise_2659 = v0.xyxx * float4(g_screen.x, g_screen.y, g_screen.z, g_screen.w).zwzz;
    r0.xy = asuint((fxo_shader_fxo_precise_2659)).xy;
    r0.xyzw = asuint((tex2Dlod(g_hierarchicalZMapSampler, float4(asfloat(r0.xyxx).xy, 0.0f, (0.0f).xxxx.x)).xyzw)).xyzw;
    precise float4 fxo_shader_fxo_precise_2933 = mad(abs(asfloat(r0.xxxx)), float4(g_farNearPlane.x, g_farNearPlane.y, g_farNearPlane.z, g_farNearPlane.w).xxxx, (-v6.xxxx));
    r0.x = asuint((fxo_shader_fxo_precise_2933)).x;
    r0.y = asuint((max(float4(softFactor, fadeMinDistance, fadeMaxDistance, Fire_UV_speed_X).xxxx, (1e-04f).xxxx))).y;
    precise float4 fxo_shader_fxo_precise_3255 = float4(1.0f, 1.0f, 1.0f, 1.0f) / asfloat(r0.yyyy);
    r0.y = asuint((fxo_shader_fxo_precise_3255)).y;
    precise float4 fxo_shader_fxo_precise_3383 = saturate(asfloat(r0.yyyy) * asfloat(r0.xxxx));
    r0.x = asuint((fxo_shader_fxo_precise_3383)).x;
    precise float4 fxo_shader_fxo_precise_3511 = v6.xxxx + (-float4(softFactor, fadeMinDistance, fadeMaxDistance, Fire_UV_speed_X).yyyy);
    r0.y = asuint((fxo_shader_fxo_precise_3511)).y;
    precise float4 fxo_shader_fxo_precise_3681 = (-float4(softFactor, fadeMinDistance, fadeMaxDistance, Fire_UV_speed_X).yyyy) + float4(softFactor, fadeMinDistance, fadeMaxDistance, Fire_UV_speed_X).zzzz;
    r0.z = asuint((fxo_shader_fxo_precise_3681)).z;
    precise float4 fxo_shader_fxo_precise_3918 = saturate(asfloat(r0.yyyy) / asfloat(r0.zzzz));
    r0.y = asuint((fxo_shader_fxo_precise_3918)).y;
    precise float4 fxo_shader_fxo_precise_4046 = saturate(asfloat(r0.yyyy) + float4(alphaFadeAmountFresnel.x, alphaFadeAmountFresnel.y, alphaFadeAmountFresnel.z, alphaFadeAmountFresnel.w).xxxx);
    r0.y = asuint((fxo_shader_fxo_precise_4046)).y;
    precise float4 fxo_shader_fxo_precise_4273 = asfloat(r0.yyyy) * v4.wwww;
    r0.y = asuint((fxo_shader_fxo_precise_4273)).y;
    if (fxo_selection0 == true) {
        precise float4 fxo_shader_fxo_precise_4382 = mad(asfloat(r0.yyyy), asfloat(r0.xxxx), asfloat(r1.wwww));
        r0.x = asuint((fxo_shader_fxo_precise_4382)).x;
    }
    else {
        precise float4 fxo_shader_fxo_precise_4382 = asfloat(r0.xxxx) * asfloat(r0.yyyy);
        r0.x = asuint((fxo_shader_fxo_precise_4382)).x;
    }
    if (fxo_selection0 == true) {
        precise float4 fxo_shader_fxo_precise_4522 = asfloat(r0.xxxx) + (-1.0f).xxxx;
        r0.x = asuint((fxo_shader_fxo_precise_4522)).x;
        precise float4 fxo_shader_fxo_precise_4634 = saturate(asfloat(r0.xxxx) * float4(alphaFadeAmountFresnel.x, alphaFadeAmountFresnel.y, alphaFadeAmountFresnel.z, alphaFadeAmountFresnel.w).yyyy);
        o0.w = (fxo_shader_fxo_precise_4634).w;
    }
    else {
        precise float4 fxo_shader_fxo_precise_4500 = saturate(asfloat(r1.wwww) * asfloat(r0.xxxx));
        o0.w = (fxo_shader_fxo_precise_4500).w;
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

