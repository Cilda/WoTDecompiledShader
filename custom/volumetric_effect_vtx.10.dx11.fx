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
bool g_enableVisTunnel < int exposed = 0; string name = "Enable Visibility Tunnel"; string groupName = "Visibility Tunnel"; >;
int alphaReference < int exposed = 1; string name = "Reference Value"; string desc = "The alpha value cut-off value"; string groupName = "Material Settings.Alpha Test"; float4 range = {0, 255, 1, 0}; >;
float4 TintlColor < int exposed = 1; string name = "Tint Color"; string groupName = "Volumetric Settings.Diffuse Map"; string control = "ColorPicker"; string alphaMode = "Alpha"; >;
float4 diffuseUVSpeedAlphaOffset < int exposed = 1; string xyName = "Diffuse UV Speed"; string zName = "Distortion Vertex Alpha Modulate"; string wName = "Camera Offset"; string xyGroupName = "Volumetric Settings.Diffuse Map"; string zGroupName = "Volumetric Settings.Distortion Map"; string wGroupName = "Volumetric Settings.Other"; >;
float4 distortion_UV_Speed_Amount < int exposed = 1; string xyName = "Distortion UV Speed"; string zwName = "Distortion UV Amount"; string groupName = "Volumetric Settings.Distortion Map"; >;
float4 lightMultipliers < int exposed = 1; string xName = "HDR Multiplier"; string yName = "Scattered Light Multiplier"; string zName = "Indirect Light Multiplier"; string groupName = "Volumetric Settings.Lighting"; >;
float3 selfIllumLight < int exposed = 1; string name = "Self Illum Light"; string desc = "Coloured Self Illumination Light"; string groupName = "Volumetric Settings.Lighting"; string control = "ColorPicker"; >;
float g_visibilityTunnelCompensation < int exposed = 1; string name = "Vis. Tunnel compensation"; string desc = "Amplifies the effect of the visibility tunnel. The higher the value, the more aggressively the tunnel reduces object transparency."; string groupName = "Volumetric Settings.Lighting"; >;
float4 FreshnelColor < int exposed = 1; string name = "Freshnel Color"; string groupName = "Volumetric Settings.Alpha Freshnel"; string control = "ColorPicker"; string alphaMode = "None"; >;
float4 alphaFadeAmountFresnel < int exposed = 1; string xName = "Fade Min Alpha"; string yName = "Alpha Trim Amount"; string zName = "Fresnel Falloff"; string wName = "Fresnel Offset"; string xGroupName = "Volumetric Settings.Other"; string yGroupName = "Volumetric Settings.Alpha Trim"; string zwGroupName = "Volumetric Settings.Alpha Freshnel"; >;
float softFactor < int exposed = 1; string name = "Soft Factor"; string groupName = "Volumetric Settings.Other"; >;
float fadeMinDistance < int exposed = 1; string name = "Fade Min Distance"; string groupName = "Volumetric Settings.Other"; >;
float fadeMaxDistance < int exposed = 1; string name = "Fade Max Distance"; string groupName = "Volumetric Settings.Other"; >;
float fogAdjustBlend < int exposed = 1; string name = "Fog Adjust Blend"; string groupName = "Fog Settings"; string control = "Slider"; string desc = "Влияние тумана, настроенного в Environment:

0 - туман влияет на эффект в полной мере
(рекомендуется для non-emissive эффектов - дымы, туманы etc).

1 - настройки тумана игнорируются эффектом 
(рекомендуется для emissive эффектов, например пламени)"; float4 range = {0, 1, 0.01, 2}; >;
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
selection bool enableLighting < int exposed = 1; string name = "Enable Lighting"; string desc = "Enable lighting for smoke, sand, etc."; string groupName = "Volumetric Settings.Lighting"; > = false : [true, false];
selection bool alphaFreshnelEnable < int exposed = 1; string name = "Useb Alpha Freshnel"; string groupName = "Volumetric Settings.Alpha Freshnel"; > = false : [true, false];
selection bool alphaAdditiveEnable < int exposed = 1; string name = "Use Alpha Trim"; string groupName = "Volumetric Settings.Alpha Trim"; > = false : [true, false];
selection bool g_useTime < int exposed = 1; string name = "Use Time"; string groupName = "Volumetric Settings.Other"; > = true : [true, false];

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
texture2D diffuseMap < int exposed = 1; string name = "Diffuse Map"; string desc = "The albedo map for the material"; string groupName = "Volumetric Settings.Diffuse Map"; >;
Texture2D distortionMap < int exposed = 1; string name = "Distortion Map"; string desc = "The distortion map for the material"; string groupName = "Volumetric Settings.Distortion Map"; >;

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
                precise float4 fxo_shader_fxo_precise_4821 = mad(float4(g_time.x, g_time.y, g_time.z, g_time.w).xxxx, float4(diffuseUVSpeedAlphaOffset.x, diffuseUVSpeedAlphaOffset.y, diffuseUVSpeedAlphaOffset.z, diffuseUVSpeedAlphaOffset.w).xyxx, v3.xyxx);
                r4.xy = asuint((fxo_shader_fxo_precise_4821)).xy;
                precise float4 fxo_shader_fxo_precise_5100 = (-asfloat(r3.wwww)) + float4(diffuseUVSpeedAlphaOffset.x, diffuseUVSpeedAlphaOffset.y, diffuseUVSpeedAlphaOffset.z, diffuseUVSpeedAlphaOffset.w).zzzz;
                r0.w = asuint((fxo_shader_fxo_precise_5100)).w;
                precise float4 fxo_shader_fxo_precise_5332 = abs(asfloat(r0.wwww)) * float4(distortion_UV_Speed_Amount.x, distortion_UV_Speed_Amount.y, distortion_UV_Speed_Amount.z, distortion_UV_Speed_Amount.w).zzzw;
                r4.zw = asuint((fxo_shader_fxo_precise_5332)).zw;
                precise float4 fxo_shader_fxo_precise_5572 = mad(asfloat(r4.zwzz), float4(0.5f, 0.5f, 0.0f, 0.0f), asfloat(r4.xyxx));
                o1.xy = (fxo_shader_fxo_precise_5572).xy;
                o1.zw = ((-asfloat(r4.zzzw))).zw;
                precise float4 fxo_shader_fxo_precise_5757 = float4(g_HDRParams.x, g_HDRParams.y, g_HDRParams.z, g_HDRParams.w).yyyy * float4(g_sunLight.m_color.x, g_sunLight.m_color.y, g_sunLight.m_color.z, g_sunLight.m_color.w).xyzx;
                r4.xyz = asuint((fxo_shader_fxo_precise_5757)).xyz;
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
                precise float4 fxo_shader_fxo_precise_4764 = v3.xyxx + float4(diffuseUVSpeedAlphaOffset.x, diffuseUVSpeedAlphaOffset.y, diffuseUVSpeedAlphaOffset.z, diffuseUVSpeedAlphaOffset.w).xyxx;
                r4.xy = asuint((fxo_shader_fxo_precise_4764)).xy;
                precise float4 fxo_shader_fxo_precise_4986 = (-asfloat(r3.wwww)) + float4(diffuseUVSpeedAlphaOffset.x, diffuseUVSpeedAlphaOffset.y, diffuseUVSpeedAlphaOffset.z, diffuseUVSpeedAlphaOffset.w).zzzz;
                r0.w = asuint((fxo_shader_fxo_precise_4986)).w;
                precise float4 fxo_shader_fxo_precise_5218 = abs(asfloat(r0.wwww)) * float4(distortion_UV_Speed_Amount.x, distortion_UV_Speed_Amount.y, distortion_UV_Speed_Amount.z, distortion_UV_Speed_Amount.w).zzzw;
                r4.zw = asuint((fxo_shader_fxo_precise_5218)).zw;
                precise float4 fxo_shader_fxo_precise_5458 = mad(asfloat(r4.zwzz), float4(0.5f, 0.5f, 0.0f, 0.0f), asfloat(r4.xyxx));
                o1.xy = (fxo_shader_fxo_precise_5458).xy;
                o1.zw = ((-asfloat(r4.zzzw))).zw;
                precise float4 fxo_shader_fxo_precise_5643 = float4(g_HDRParams.x, g_HDRParams.y, g_HDRParams.z, g_HDRParams.w).yyyy * float4(g_sunLight.m_color.x, g_sunLight.m_color.y, g_sunLight.m_color.z, g_sunLight.m_color.w).xyzx;
                r4.xyz = asuint((fxo_shader_fxo_precise_5643)).xyz;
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
                precise float4 fxo_shader_fxo_precise_6501 = asfloat(r1.xyzx) * float4(lightMultipliers.x, lightMultipliers.y, lightMultipliers.z, lightMultipliers.w).zzzz;
                r1.xyz = asuint((fxo_shader_fxo_precise_6501)).xyz;
                precise float4 fxo_shader_fxo_precise_6698 = mad(float4(lightMultipliers.x, lightMultipliers.y, lightMultipliers.z, lightMultipliers.w).yyyy, asfloat(r4.xyzx), asfloat(r1.xyzx));
                r1.xyz = asuint((fxo_shader_fxo_precise_6698)).xyz;
                precise float4 fxo_shader_fxo_precise_6917 = asfloat(r1.xyzx) + float4(selfIllumLight.x, selfIllumLight.y, selfIllumLight.z, g_visibilityTunnelCompensation).xyzx;
                r1.xyz = asuint((fxo_shader_fxo_precise_6917)).xyz;
                precise float4 fxo_shader_fxo_precise_7120 = asfloat(r1.xyzx) * asfloat(r3.xyzx);
                r3.xyz = asuint((fxo_shader_fxo_precise_7120)).xyz;
                precise float4 fxo_shader_fxo_precise_7242 = asfloat(r3.xyzw) * float4(TintlColor.x, TintlColor.y, TintlColor.z, TintlColor.w).xyzw;
                r1.xyzw = asuint((fxo_shader_fxo_precise_7242)).xyzw;
                precise float4 fxo_shader_fxo_precise_7417 = asfloat(r1.xyzx) * float4(lightMultipliers.x, lightMultipliers.y, lightMultipliers.z, lightMultipliers.w).xxxx;
                o3.xyz = (fxo_shader_fxo_precise_7417).xyz;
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
                precise float4 fxo_shader_fxo_precise_3343 = mad(float4(g_time.x, g_time.y, g_time.z, g_time.w).xxxx, float4(diffuseUVSpeedAlphaOffset.x, diffuseUVSpeedAlphaOffset.y, diffuseUVSpeedAlphaOffset.z, diffuseUVSpeedAlphaOffset.w).xyxx, v3.xyxx);
                r3.xy = asuint((fxo_shader_fxo_precise_3343)).xy;
                precise float4 fxo_shader_fxo_precise_3622 = (-v2.wwww) + float4(diffuseUVSpeedAlphaOffset.x, diffuseUVSpeedAlphaOffset.y, diffuseUVSpeedAlphaOffset.z, diffuseUVSpeedAlphaOffset.w).zzzz;
                r0.w = asuint((fxo_shader_fxo_precise_3622)).w;
                precise float4 fxo_shader_fxo_precise_3845 = abs(asfloat(r0.wwww)) * float4(distortion_UV_Speed_Amount.x, distortion_UV_Speed_Amount.y, distortion_UV_Speed_Amount.z, distortion_UV_Speed_Amount.w).zzzw;
                r3.zw = asuint((fxo_shader_fxo_precise_3845)).zw;
                precise float4 fxo_shader_fxo_precise_4085 = mad(asfloat(r3.zwzz), float4(0.5f, 0.5f, 0.0f, 0.0f), asfloat(r3.xyxx));
                o1.xy = (fxo_shader_fxo_precise_4085).xy;
                o1.zw = ((-asfloat(r3.zzzw))).zw;
                precise float4 fxo_shader_fxo_precise_4269 = float4(g_HDRParams.x, g_HDRParams.y, g_HDRParams.z, g_HDRParams.w).yyyy * float4(g_sunLight.m_color.x, g_sunLight.m_color.y, g_sunLight.m_color.z, g_sunLight.m_color.w).xyzx;
                r3.xyz = asuint((fxo_shader_fxo_precise_4269)).xyz;
                r1.x = asuint(((1.0f).xxxx)).x;
                r4.x = asuint((dot(float4(g_sh9[0].x, g_sh9[0].y, g_sh9[0].z, g_sh9[0].w).xyzw.xyzw, asfloat(r1.xyzw).xyzw).xxxx)).x;
                r4.y = asuint((dot(float4(g_sh9[1].x, g_sh9[1].y, g_sh9[1].z, g_sh9[1].w).xyzw.xyzw, asfloat(r1.xyzw).xyzw).xxxx)).y;
                r4.z = asuint((dot(float4(g_sh9[2].x, g_sh9[2].y, g_sh9[2].z, g_sh9[2].w).xyzw.xyzw, asfloat(r1.xyzw).xyzw).xxxx)).z;
                r1.xyz = asuint((max(asfloat(r4.xyzx), float4(1e-04f, 1e-04f, 1e-04f, 0.0f)))).xyz;
                precise float4 fxo_shader_fxo_precise_5013 = asfloat(r1.xyzx) * float4(lightMultipliers.x, lightMultipliers.y, lightMultipliers.z, lightMultipliers.w).zzzz;
                r1.xyz = asuint((fxo_shader_fxo_precise_5013)).xyz;
                precise float4 fxo_shader_fxo_precise_5210 = mad(float4(lightMultipliers.x, lightMultipliers.y, lightMultipliers.z, lightMultipliers.w).yyyy, asfloat(r3.xyzx), asfloat(r1.xyzx));
                r1.xyz = asuint((fxo_shader_fxo_precise_5210)).xyz;
                precise float4 fxo_shader_fxo_precise_5429 = asfloat(r1.xyzx) + float4(selfIllumLight.x, selfIllumLight.y, selfIllumLight.z, g_visibilityTunnelCompensation).xyzx;
                r1.xyz = asuint((fxo_shader_fxo_precise_5429)).xyz;
                precise float4 fxo_shader_fxo_precise_5632 = asfloat(r1.xyzx) * v2.xyzx;
                r1.xyz = asuint((fxo_shader_fxo_precise_5632)).xyz;
                r1.w = asuint((v2.wwww)).w;
                precise float4 fxo_shader_fxo_precise_5777 = asfloat(r1.xyzw) * float4(TintlColor.x, TintlColor.y, TintlColor.z, TintlColor.w).xyzw;
                r1.xyzw = asuint((fxo_shader_fxo_precise_5777)).xyzw;
                precise float4 fxo_shader_fxo_precise_5952 = asfloat(r1.xyzx) * float4(lightMultipliers.x, lightMultipliers.y, lightMultipliers.z, lightMultipliers.w).xxxx;
                o3.xyz = (fxo_shader_fxo_precise_5952).xyz;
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
                precise float4 fxo_shader_fxo_precise_4821 = mad(float4(g_time.x, g_time.y, g_time.z, g_time.w).xxxx, float4(diffuseUVSpeedAlphaOffset.x, diffuseUVSpeedAlphaOffset.y, diffuseUVSpeedAlphaOffset.z, diffuseUVSpeedAlphaOffset.w).xyxx, v3.xyxx);
                r3.xy = asuint((fxo_shader_fxo_precise_4821)).xy;
                precise float4 fxo_shader_fxo_precise_5100 = (-asfloat(r1.wwww)) + float4(diffuseUVSpeedAlphaOffset.x, diffuseUVSpeedAlphaOffset.y, diffuseUVSpeedAlphaOffset.z, diffuseUVSpeedAlphaOffset.w).zzzz;
                r0.w = asuint((fxo_shader_fxo_precise_5100)).w;
                precise float4 fxo_shader_fxo_precise_5332 = abs(asfloat(r0.wwww)) * float4(distortion_UV_Speed_Amount.x, distortion_UV_Speed_Amount.y, distortion_UV_Speed_Amount.z, distortion_UV_Speed_Amount.w).zzzw;
                r3.zw = asuint((fxo_shader_fxo_precise_5332)).zw;
                precise float4 fxo_shader_fxo_precise_5572 = mad(asfloat(r3.zwzz), float4(0.5f, 0.5f, 0.0f, 0.0f), asfloat(r3.xyxx));
                o1.xy = (fxo_shader_fxo_precise_5572).xy;
                o1.zw = ((-asfloat(r3.zzzw))).zw;
                precise float4 fxo_shader_fxo_precise_5757 = asfloat(r1.xyzw) * float4(TintlColor.x, TintlColor.y, TintlColor.z, TintlColor.w).xyzw;
                r1.xyzw = asuint((fxo_shader_fxo_precise_5757)).xyzw;
                precise float4 fxo_shader_fxo_precise_5932 = asfloat(r1.xyzx) * float4(lightMultipliers.x, lightMultipliers.y, lightMultipliers.z, lightMultipliers.w).xxxx;
                o3.xyz = (fxo_shader_fxo_precise_5932).xyz;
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
                precise float4 fxo_shader_fxo_precise_2064 = mad(float4(g_time.x, g_time.y, g_time.z, g_time.w).xxxx, float4(diffuseUVSpeedAlphaOffset.x, diffuseUVSpeedAlphaOffset.y, diffuseUVSpeedAlphaOffset.z, diffuseUVSpeedAlphaOffset.w).xyxx, v3.xyxx);
                r2.xy = asuint((fxo_shader_fxo_precise_2064)).xy;
                precise float4 fxo_shader_fxo_precise_2343 = (-v2.wwww) + float4(diffuseUVSpeedAlphaOffset.x, diffuseUVSpeedAlphaOffset.y, diffuseUVSpeedAlphaOffset.z, diffuseUVSpeedAlphaOffset.w).zzzz;
                r0.w = asuint((fxo_shader_fxo_precise_2343)).w;
                precise float4 fxo_shader_fxo_precise_2566 = abs(asfloat(r0.wwww)) * float4(distortion_UV_Speed_Amount.x, distortion_UV_Speed_Amount.y, distortion_UV_Speed_Amount.z, distortion_UV_Speed_Amount.w).zzzw;
                r2.zw = asuint((fxo_shader_fxo_precise_2566)).zw;
                precise float4 fxo_shader_fxo_precise_2806 = mad(asfloat(r2.zwzz), float4(0.5f, 0.5f, 0.0f, 0.0f), asfloat(r2.xyxx));
                o1.xy = (fxo_shader_fxo_precise_2806).xy;
                o1.zw = ((-asfloat(r2.zzzw))).zw;
                precise float4 fxo_shader_fxo_precise_2988 = v2.xyzw * float4(TintlColor.x, TintlColor.y, TintlColor.z, TintlColor.w).xyzw;
                r2.xyzw = asuint((fxo_shader_fxo_precise_2988)).xyzw;
                precise float4 fxo_shader_fxo_precise_3154 = asfloat(r2.xyzx) * float4(lightMultipliers.x, lightMultipliers.y, lightMultipliers.z, lightMultipliers.w).xxxx;
                o3.xyz = (fxo_shader_fxo_precise_3154).xyz;
            }
        }
    }
    else {
        if (fxo_selection1 == true) {
            if (fxo_selection0 == true) {
                precise float4 fxo_shader_fxo_precise_6387 = asfloat(r1.xyzx) * float4(lightMultipliers.x, lightMultipliers.y, lightMultipliers.z, lightMultipliers.w).zzzz;
                r1.xyz = asuint((fxo_shader_fxo_precise_6387)).xyz;
                precise float4 fxo_shader_fxo_precise_6584 = mad(float4(lightMultipliers.x, lightMultipliers.y, lightMultipliers.z, lightMultipliers.w).yyyy, asfloat(r4.xyzx), asfloat(r1.xyzx));
                r1.xyz = asuint((fxo_shader_fxo_precise_6584)).xyz;
                precise float4 fxo_shader_fxo_precise_6803 = asfloat(r1.xyzx) + float4(selfIllumLight.x, selfIllumLight.y, selfIllumLight.z, g_visibilityTunnelCompensation).xyzx;
                r1.xyz = asuint((fxo_shader_fxo_precise_6803)).xyz;
                precise float4 fxo_shader_fxo_precise_7006 = asfloat(r1.xyzx) * asfloat(r3.xyzx);
                r3.xyz = asuint((fxo_shader_fxo_precise_7006)).xyz;
                precise float4 fxo_shader_fxo_precise_7128 = asfloat(r3.xyzw) * float4(TintlColor.x, TintlColor.y, TintlColor.z, TintlColor.w).xyzw;
                r1.xyzw = asuint((fxo_shader_fxo_precise_7128)).xyzw;
                precise float4 fxo_shader_fxo_precise_7303 = asfloat(r1.xyzx) * float4(lightMultipliers.x, lightMultipliers.y, lightMultipliers.z, lightMultipliers.w).xxxx;
                o3.xyz = (fxo_shader_fxo_precise_7303).xyz;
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
                precise float4 fxo_shader_fxo_precise_3286 = v3.xyxx + float4(diffuseUVSpeedAlphaOffset.x, diffuseUVSpeedAlphaOffset.y, diffuseUVSpeedAlphaOffset.z, diffuseUVSpeedAlphaOffset.w).xyxx;
                r3.xy = asuint((fxo_shader_fxo_precise_3286)).xy;
                precise float4 fxo_shader_fxo_precise_3508 = (-v2.wwww) + float4(diffuseUVSpeedAlphaOffset.x, diffuseUVSpeedAlphaOffset.y, diffuseUVSpeedAlphaOffset.z, diffuseUVSpeedAlphaOffset.w).zzzz;
                r0.w = asuint((fxo_shader_fxo_precise_3508)).w;
                precise float4 fxo_shader_fxo_precise_3731 = abs(asfloat(r0.wwww)) * float4(distortion_UV_Speed_Amount.x, distortion_UV_Speed_Amount.y, distortion_UV_Speed_Amount.z, distortion_UV_Speed_Amount.w).zzzw;
                r3.zw = asuint((fxo_shader_fxo_precise_3731)).zw;
                precise float4 fxo_shader_fxo_precise_3971 = mad(asfloat(r3.zwzz), float4(0.5f, 0.5f, 0.0f, 0.0f), asfloat(r3.xyxx));
                o1.xy = (fxo_shader_fxo_precise_3971).xy;
                o1.zw = ((-asfloat(r3.zzzw))).zw;
                precise float4 fxo_shader_fxo_precise_4155 = float4(g_HDRParams.x, g_HDRParams.y, g_HDRParams.z, g_HDRParams.w).yyyy * float4(g_sunLight.m_color.x, g_sunLight.m_color.y, g_sunLight.m_color.z, g_sunLight.m_color.w).xyzx;
                r3.xyz = asuint((fxo_shader_fxo_precise_4155)).xyz;
                r1.x = asuint(((1.0f).xxxx)).x;
                r4.x = asuint((dot(float4(g_sh9[0].x, g_sh9[0].y, g_sh9[0].z, g_sh9[0].w).xyzw.xyzw, asfloat(r1.xyzw).xyzw).xxxx)).x;
                r4.y = asuint((dot(float4(g_sh9[1].x, g_sh9[1].y, g_sh9[1].z, g_sh9[1].w).xyzw.xyzw, asfloat(r1.xyzw).xyzw).xxxx)).y;
                r4.z = asuint((dot(float4(g_sh9[2].x, g_sh9[2].y, g_sh9[2].z, g_sh9[2].w).xyzw.xyzw, asfloat(r1.xyzw).xyzw).xxxx)).z;
                r1.xyz = asuint((max(asfloat(r4.xyzx), float4(1e-04f, 1e-04f, 1e-04f, 0.0f)))).xyz;
                precise float4 fxo_shader_fxo_precise_4899 = asfloat(r1.xyzx) * float4(lightMultipliers.x, lightMultipliers.y, lightMultipliers.z, lightMultipliers.w).zzzz;
                r1.xyz = asuint((fxo_shader_fxo_precise_4899)).xyz;
                precise float4 fxo_shader_fxo_precise_5096 = mad(float4(lightMultipliers.x, lightMultipliers.y, lightMultipliers.z, lightMultipliers.w).yyyy, asfloat(r3.xyzx), asfloat(r1.xyzx));
                r1.xyz = asuint((fxo_shader_fxo_precise_5096)).xyz;
                precise float4 fxo_shader_fxo_precise_5315 = asfloat(r1.xyzx) + float4(selfIllumLight.x, selfIllumLight.y, selfIllumLight.z, g_visibilityTunnelCompensation).xyzx;
                r1.xyz = asuint((fxo_shader_fxo_precise_5315)).xyz;
                precise float4 fxo_shader_fxo_precise_5518 = asfloat(r1.xyzx) * v2.xyzx;
                r1.xyz = asuint((fxo_shader_fxo_precise_5518)).xyz;
                r1.w = asuint((v2.wwww)).w;
                precise float4 fxo_shader_fxo_precise_5663 = asfloat(r1.xyzw) * float4(TintlColor.x, TintlColor.y, TintlColor.z, TintlColor.w).xyzw;
                r1.xyzw = asuint((fxo_shader_fxo_precise_5663)).xyzw;
                precise float4 fxo_shader_fxo_precise_5838 = asfloat(r1.xyzx) * float4(lightMultipliers.x, lightMultipliers.y, lightMultipliers.z, lightMultipliers.w).xxxx;
                o3.xyz = (fxo_shader_fxo_precise_5838).xyz;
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
                precise float4 fxo_shader_fxo_precise_4764 = v3.xyxx + float4(diffuseUVSpeedAlphaOffset.x, diffuseUVSpeedAlphaOffset.y, diffuseUVSpeedAlphaOffset.z, diffuseUVSpeedAlphaOffset.w).xyxx;
                r3.xy = asuint((fxo_shader_fxo_precise_4764)).xy;
                precise float4 fxo_shader_fxo_precise_4986 = (-asfloat(r1.wwww)) + float4(diffuseUVSpeedAlphaOffset.x, diffuseUVSpeedAlphaOffset.y, diffuseUVSpeedAlphaOffset.z, diffuseUVSpeedAlphaOffset.w).zzzz;
                r0.w = asuint((fxo_shader_fxo_precise_4986)).w;
                precise float4 fxo_shader_fxo_precise_5218 = abs(asfloat(r0.wwww)) * float4(distortion_UV_Speed_Amount.x, distortion_UV_Speed_Amount.y, distortion_UV_Speed_Amount.z, distortion_UV_Speed_Amount.w).zzzw;
                r3.zw = asuint((fxo_shader_fxo_precise_5218)).zw;
                precise float4 fxo_shader_fxo_precise_5458 = mad(asfloat(r3.zwzz), float4(0.5f, 0.5f, 0.0f, 0.0f), asfloat(r3.xyxx));
                o1.xy = (fxo_shader_fxo_precise_5458).xy;
                o1.zw = ((-asfloat(r3.zzzw))).zw;
                precise float4 fxo_shader_fxo_precise_5643 = asfloat(r1.xyzw) * float4(TintlColor.x, TintlColor.y, TintlColor.z, TintlColor.w).xyzw;
                r1.xyzw = asuint((fxo_shader_fxo_precise_5643)).xyzw;
                precise float4 fxo_shader_fxo_precise_5818 = asfloat(r1.xyzx) * float4(lightMultipliers.x, lightMultipliers.y, lightMultipliers.z, lightMultipliers.w).xxxx;
                o3.xyz = (fxo_shader_fxo_precise_5818).xyz;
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
                precise float4 fxo_shader_fxo_precise_2007 = v3.xyxx + float4(diffuseUVSpeedAlphaOffset.x, diffuseUVSpeedAlphaOffset.y, diffuseUVSpeedAlphaOffset.z, diffuseUVSpeedAlphaOffset.w).xyxx;
                r2.xy = asuint((fxo_shader_fxo_precise_2007)).xy;
                precise float4 fxo_shader_fxo_precise_2229 = (-v2.wwww) + float4(diffuseUVSpeedAlphaOffset.x, diffuseUVSpeedAlphaOffset.y, diffuseUVSpeedAlphaOffset.z, diffuseUVSpeedAlphaOffset.w).zzzz;
                r0.w = asuint((fxo_shader_fxo_precise_2229)).w;
                precise float4 fxo_shader_fxo_precise_2452 = abs(asfloat(r0.wwww)) * float4(distortion_UV_Speed_Amount.x, distortion_UV_Speed_Amount.y, distortion_UV_Speed_Amount.z, distortion_UV_Speed_Amount.w).zzzw;
                r2.zw = asuint((fxo_shader_fxo_precise_2452)).zw;
                precise float4 fxo_shader_fxo_precise_2692 = mad(asfloat(r2.zwzz), float4(0.5f, 0.5f, 0.0f, 0.0f), asfloat(r2.xyxx));
                o1.xy = (fxo_shader_fxo_precise_2692).xy;
                o1.zw = ((-asfloat(r2.zzzw))).zw;
                precise float4 fxo_shader_fxo_precise_2874 = v2.xyzw * float4(TintlColor.x, TintlColor.y, TintlColor.z, TintlColor.w).xyzw;
                r2.xyzw = asuint((fxo_shader_fxo_precise_2874)).xyzw;
                precise float4 fxo_shader_fxo_precise_3040 = asfloat(r2.xyzx) * float4(lightMultipliers.x, lightMultipliers.y, lightMultipliers.z, lightMultipliers.w).xxxx;
                o3.xyz = (fxo_shader_fxo_precise_3040).xyz;
            }
        }
    }
    r0.w = asuint((asfloat((float4(0.0f, 0.0f, 0.0f, 0.0f) != float4(g_fogParams.m_colorEdgeFog.x, g_fogParams.m_colorEdgeFog.y, g_fogParams.m_colorEdgeFog.z, g_fogParams.m_colorEdgeFog.w).wwww) ? 0xffffffffu : 0u))).w;
    if (fxo_selection2 == true) {
        if (fxo_selection1 == true) {
            if (fxo_selection0 == true) {
                precise float4 fxo_shader_fxo_precise_7826 = asfloat(r0.xzxz) + (-float4(g_fogParams.m_innerBB.x, g_fogParams.m_innerBB.y, g_fogParams.m_innerBB.z, g_fogParams.m_innerBB.w).xyzw);
                r3.xyzw = asuint((fxo_shader_fxo_precise_7826)).xyzw;
                precise float4 fxo_shader_fxo_precise_8048 = saturate(asfloat(r3.xyzw) * float4(g_fogParams.m_outerBB.x, g_fogParams.m_outerBB.y, g_fogParams.m_outerBB.z, g_fogParams.m_outerBB.w).xyzw);
                r3.xyzw = asuint((fxo_shader_fxo_precise_8048)).xyzw;
                r1.xy = asuint((max(asfloat(r3.ywyy), asfloat(r3.xzxx)))).xy;
                r1.x = asuint((max(asfloat(r1.yyyy), asfloat(r1.xxxx)))).x;
                precise float4 fxo_shader_fxo_precise_8407 = mad((-asfloat(r0.yyyy)), (0.001f).xxxx, float4(g_fogParams.m_scatterStartEnabled.x, g_fogParams.m_scatterStartEnabled.y, g_fogParams.m_scatterStartEnabled.z, g_fogParams.m_scatterStartEnabled.w).zzzz);
                r1.y = asuint((fxo_shader_fxo_precise_8407)).y;
                precise float4 fxo_shader_fxo_precise_8688 = saturate(asfloat(r1.yyyy) * float4(g_fogParams.m_scatterStartEnabled.x, g_fogParams.m_scatterStartEnabled.y, g_fogParams.m_scatterStartEnabled.z, g_fogParams.m_scatterStartEnabled.w).wwww);
                r1.y = asuint((fxo_shader_fxo_precise_8688)).y;
                precise float4 fxo_shader_fxo_precise_8959 = asfloat(r1.yyyy) * asfloat(r1.xxxx);
                r1.x = asuint((fxo_shader_fxo_precise_8959)).x;
                r0.w = (r0.wwww & r1.xxxx).w;
                r1.x = asuint((max(float4(g_fogParams.m_scatterColorSunExp.x, g_fogParams.m_scatterColorSunExp.y, g_fogParams.m_scatterColorSunExp.z, g_fogParams.m_scatterColorSunExp.w).wwww, (1e-04f).xxxx))).x;
                precise float4 fxo_shader_fxo_precise_9309 = asfloat(r0.xyzx) + (-float4(g_cameraPos.x, g_cameraPos.y, g_cameraPos.z, g_cameraPos.w).xyzx);
                r3.xyz = asuint((fxo_shader_fxo_precise_9309)).xyz;
                r1.y = asuint((dot(asfloat(r3.xyzx).xyz, asfloat(r3.xyzx).xyz).xxxx)).y;
                r1.z = asuint((rsqrt(asfloat(r1.yyyy)))).z;
                precise float4 fxo_shader_fxo_precise_9614 = asfloat(r1.zzzz) * asfloat(r3.xxyz);
                r3.xzw = asuint((fxo_shader_fxo_precise_9614)).xzw;
                r2.z = asuint((asfloat(((0.001f).xxxx < abs(asfloat(r3.yyyy))) ? 0xffffffffu : 0u))).z;
                r2.z = asuint((asuint(asfloat(r2.zzzz)) != 0u ? asfloat(r3.yyyy) : (0.001f).xxxx)).z;
                precise float4 fxo_shader_fxo_precise_9914 = asfloat(r2.zzzz) * float4(g_fogParams.m_densityHeightFalloffDistance.x, g_fogParams.m_densityHeightFalloffDistance.y, g_fogParams.m_densityHeightFalloffDistance.z, g_fogParams.m_densityHeightFalloffDistance.w).yyyy;
                r2.z = asuint((fxo_shader_fxo_precise_9914)).z;
                r3.y = asuint((exp2((-asfloat(r2.zzzz))))).y;
                precise float4 fxo_shader_fxo_precise_10261 = (-asfloat(r3.yyyy)) + (1.0f).xxxx;
                r3.y = asuint((fxo_shader_fxo_precise_10261)).y;
                precise float4 fxo_shader_fxo_precise_10379 = asfloat(r3.yyyy) * float4(g_fogParamsView.x, g_fogParamsView.y, g_fogParamsView.z, g_fogParamsView.w).xxxx;
                r3.y = asuint((fxo_shader_fxo_precise_10379)).y;
                precise float4 fxo_shader_fxo_precise_10570 = asfloat(r3.yyyy) / asfloat(r2.zzzz);
                r2.z = asuint((fxo_shader_fxo_precise_10570)).z;
                precise float4 fxo_shader_fxo_precise_10690 = mad(asfloat(r1.yyyy), asfloat(r1.zzzz), (-float4(g_fogParams.m_densityHeightFalloffDistance.x, g_fogParams.m_densityHeightFalloffDistance.y, g_fogParams.m_densityHeightFalloffDistance.z, g_fogParams.m_densityHeightFalloffDistance.w).zzzz));
                r3.y = asuint((fxo_shader_fxo_precise_10690)).y;
                r3.y = asuint((max(asfloat(r3.yyyy), (0.0f).xxxx))).y;
                precise float4 fxo_shader_fxo_precise_11073 = asfloat(r2.zzzz) * asfloat(r3.yyyy);
                r3.y = asuint((fxo_shader_fxo_precise_11073)).y;
                r3.x = asuint((saturate(dot(asfloat(r3.xzwx).xyz, (-float4(g_sunLight.m_dir.x, g_sunLight.m_dir.y, g_sunLight.m_dir.z, 0.0f).xyzx).xyz).xxxx))).x;
                r3.x = asuint((log2(asfloat(r3.xxxx)))).x;
                precise float4 fxo_shader_fxo_precise_11391 = asfloat(r1.xxxx) * asfloat(r3.xxxx);
                r1.x = asuint((fxo_shader_fxo_precise_11391)).x;
                r1.x = asuint((exp2(asfloat(r1.xxxx)))).x;
                precise float4 fxo_shader_fxo_precise_11558 = asfloat(r1.xxxx) * float4(g_fogParams.m_scatterColorSunExp.x, g_fogParams.m_scatterColorSunExp.y, g_fogParams.m_scatterColorSunExp.z, g_fogParams.m_scatterColorSunExp.w).xxyz;
                r3.xzw = asuint((fxo_shader_fxo_precise_11558)).xzw;
                precise float4 fxo_shader_fxo_precise_11821 = mad(asfloat(r1.yyyy), asfloat(r1.zzzz), (-float4(g_fogParams.m_scatterStartEnabled.x, g_fogParams.m_scatterStartEnabled.y, g_fogParams.m_scatterStartEnabled.z, g_fogParams.m_scatterStartEnabled.w).xxxx));
                r1.x = asuint((fxo_shader_fxo_precise_11821)).x;
                r1.x = asuint((max(asfloat(r1.xxxx), (0.0f).xxxx))).x;
                precise float4 fxo_shader_fxo_precise_12168 = asfloat(r1.xxxx) * asfloat(r2.zzzz);
                r1.x = asuint((fxo_shader_fxo_precise_12168)).x;
                r1.x = asuint((exp2((-asfloat(r1.xxxx))))).x;
                r1.x = asuint((min(asfloat(r1.xxxx), (1.0f).xxxx))).x;
                precise float4 fxo_shader_fxo_precise_12397 = (-asfloat(r1.xxxx)) + (1.0f).xxxx;
                r1.x = asuint((fxo_shader_fxo_precise_12397)).x;
                precise float4 fxo_shader_fxo_precise_12515 = (-asfloat(r1.xxxx)) + (1.0f).xxxx;
                r1.z = asuint((fxo_shader_fxo_precise_12515)).z;
                precise float4 fxo_shader_fxo_precise_12633 = mad(asfloat(r0.wwww), asfloat(r1.zzzz), asfloat(r1.xxxx));
                r1.x = asuint((fxo_shader_fxo_precise_12633)).x;
                precise float4 fxo_shader_fxo_precise_12775 = asfloat(r1.xxxx) * asfloat(r3.xxzw);
                r3.xzw = asuint((fxo_shader_fxo_precise_12775)).xzw;
                r1.x = asuint((exp2((-asfloat(r3.yyyy))))).x;
                r1.x = asuint((min(asfloat(r1.xxxx), (1.0f).xxxx))).x;
                precise float4 fxo_shader_fxo_precise_13008 = (-asfloat(r1.xxxx)) + (1.0f).xxxx;
                r1.x = asuint((fxo_shader_fxo_precise_13008)).x;
                precise float4 fxo_shader_fxo_precise_13126 = (-asfloat(r1.xxxx)) + (1.0f).xxxx;
                r1.z = asuint((fxo_shader_fxo_precise_13126)).z;
                precise float4 fxo_shader_fxo_precise_13244 = mad(asfloat(r0.wwww), asfloat(r1.zzzz), asfloat(r1.xxxx));
                r0.w = asuint((fxo_shader_fxo_precise_13244)).w;
                precise float4 fxo_shader_fxo_precise_13386 = mad(float4(g_fogParams.m_colorEdgeFog.x, g_fogParams.m_colorEdgeFog.y, g_fogParams.m_colorEdgeFog.z, g_fogParams.m_colorEdgeFog.w).xyzx, asfloat(r0.wwww), asfloat(r3.xzwx));
                r3.xyz = asuint((fxo_shader_fxo_precise_13386)).xyz;
                precise float4 fxo_shader_fxo_precise_13647 = asfloat(r3.xyzx) * float4(g_fogParams.m_scatterStartEnabled.x, g_fogParams.m_scatterStartEnabled.y, g_fogParams.m_scatterStartEnabled.z, g_fogParams.m_scatterStartEnabled.w).yyyy;
                r3.xyz = asuint((fxo_shader_fxo_precise_13647)).xyz;
                precise float4 fxo_shader_fxo_precise_13914 = mad((-asfloat(r0.wwww)), float4(g_fogParams.m_scatterStartEnabled.x, g_fogParams.m_scatterStartEnabled.y, g_fogParams.m_scatterStartEnabled.z, g_fogParams.m_scatterStartEnabled.w).yyyy, (1.0f).xxxx);
                r3.w = asuint((fxo_shader_fxo_precise_13914)).w;
            }
            else {
                precise float4 fxo_shader_fxo_precise_6361 = asfloat(r0.xzxz) + (-float4(g_fogParams.m_innerBB.x, g_fogParams.m_innerBB.y, g_fogParams.m_innerBB.z, g_fogParams.m_innerBB.w).xyzw);
                r3.xyzw = asuint((fxo_shader_fxo_precise_6361)).xyzw;
                precise float4 fxo_shader_fxo_precise_6583 = saturate(asfloat(r3.xyzw) * float4(g_fogParams.m_outerBB.x, g_fogParams.m_outerBB.y, g_fogParams.m_outerBB.z, g_fogParams.m_outerBB.w).xyzw);
                r3.xyzw = asuint((fxo_shader_fxo_precise_6583)).xyzw;
                r1.xy = asuint((max(asfloat(r3.ywyy), asfloat(r3.xzxx)))).xy;
                r1.x = asuint((max(asfloat(r1.yyyy), asfloat(r1.xxxx)))).x;
                precise float4 fxo_shader_fxo_precise_6942 = mad((-asfloat(r0.yyyy)), (0.001f).xxxx, float4(g_fogParams.m_scatterStartEnabled.x, g_fogParams.m_scatterStartEnabled.y, g_fogParams.m_scatterStartEnabled.z, g_fogParams.m_scatterStartEnabled.w).zzzz);
                r1.y = asuint((fxo_shader_fxo_precise_6942)).y;
                precise float4 fxo_shader_fxo_precise_7223 = saturate(asfloat(r1.yyyy) * float4(g_fogParams.m_scatterStartEnabled.x, g_fogParams.m_scatterStartEnabled.y, g_fogParams.m_scatterStartEnabled.z, g_fogParams.m_scatterStartEnabled.w).wwww);
                r1.y = asuint((fxo_shader_fxo_precise_7223)).y;
                precise float4 fxo_shader_fxo_precise_7494 = asfloat(r1.yyyy) * asfloat(r1.xxxx);
                r1.x = asuint((fxo_shader_fxo_precise_7494)).x;
                r0.w = (r0.wwww & r1.xxxx).w;
                r1.x = asuint((max(float4(g_fogParams.m_scatterColorSunExp.x, g_fogParams.m_scatterColorSunExp.y, g_fogParams.m_scatterColorSunExp.z, g_fogParams.m_scatterColorSunExp.w).wwww, (1e-04f).xxxx))).x;
                precise float4 fxo_shader_fxo_precise_7844 = asfloat(r0.xyzx) + (-float4(g_cameraPos.x, g_cameraPos.y, g_cameraPos.z, g_cameraPos.w).xyzx);
                r3.xyz = asuint((fxo_shader_fxo_precise_7844)).xyz;
                r1.y = asuint((dot(asfloat(r3.xyzx).xyz, asfloat(r3.xyzx).xyz).xxxx)).y;
                r1.z = asuint((rsqrt(asfloat(r1.yyyy)))).z;
                precise float4 fxo_shader_fxo_precise_8149 = asfloat(r1.zzzz) * asfloat(r3.xxyz);
                r3.xzw = asuint((fxo_shader_fxo_precise_8149)).xzw;
                r2.z = asuint((asfloat(((0.001f).xxxx < abs(asfloat(r3.yyyy))) ? 0xffffffffu : 0u))).z;
                r2.z = asuint((asuint(asfloat(r2.zzzz)) != 0u ? asfloat(r3.yyyy) : (0.001f).xxxx)).z;
                precise float4 fxo_shader_fxo_precise_8449 = asfloat(r2.zzzz) * float4(g_fogParams.m_densityHeightFalloffDistance.x, g_fogParams.m_densityHeightFalloffDistance.y, g_fogParams.m_densityHeightFalloffDistance.z, g_fogParams.m_densityHeightFalloffDistance.w).yyyy;
                r2.z = asuint((fxo_shader_fxo_precise_8449)).z;
                r3.y = asuint((exp2((-asfloat(r2.zzzz))))).y;
                precise float4 fxo_shader_fxo_precise_8796 = (-asfloat(r3.yyyy)) + (1.0f).xxxx;
                r3.y = asuint((fxo_shader_fxo_precise_8796)).y;
                precise float4 fxo_shader_fxo_precise_8912 = asfloat(r3.yyyy) * float4(g_fogParamsView.x, g_fogParamsView.y, g_fogParamsView.z, g_fogParamsView.w).xxxx;
                r3.y = asuint((fxo_shader_fxo_precise_8912)).y;
                precise float4 fxo_shader_fxo_precise_9101 = asfloat(r3.yyyy) / asfloat(r2.zzzz);
                r2.z = asuint((fxo_shader_fxo_precise_9101)).z;
                precise float4 fxo_shader_fxo_precise_9219 = mad(asfloat(r1.yyyy), asfloat(r1.zzzz), (-float4(g_fogParams.m_densityHeightFalloffDistance.x, g_fogParams.m_densityHeightFalloffDistance.y, g_fogParams.m_densityHeightFalloffDistance.z, g_fogParams.m_densityHeightFalloffDistance.w).zzzz));
                r3.y = asuint((fxo_shader_fxo_precise_9219)).y;
                r3.y = asuint((max(asfloat(r3.yyyy), (0.0f).xxxx))).y;
                precise float4 fxo_shader_fxo_precise_9600 = asfloat(r2.zzzz) * asfloat(r3.yyyy);
                r3.y = asuint((fxo_shader_fxo_precise_9600)).y;
                r3.x = asuint((saturate(dot(asfloat(r3.xzwx).xyz, (-float4(g_sunLight.m_dir.x, g_sunLight.m_dir.y, g_sunLight.m_dir.z, 0.0f).xyzx).xyz).xxxx))).x;
                r3.x = asuint((log2(asfloat(r3.xxxx)))).x;
                precise float4 fxo_shader_fxo_precise_9916 = asfloat(r1.xxxx) * asfloat(r3.xxxx);
                r1.x = asuint((fxo_shader_fxo_precise_9916)).x;
                r1.x = asuint((exp2(asfloat(r1.xxxx)))).x;
                precise float4 fxo_shader_fxo_precise_10081 = asfloat(r1.xxxx) * float4(g_fogParams.m_scatterColorSunExp.x, g_fogParams.m_scatterColorSunExp.y, g_fogParams.m_scatterColorSunExp.z, g_fogParams.m_scatterColorSunExp.w).xxyz;
                r3.xzw = asuint((fxo_shader_fxo_precise_10081)).xzw;
                precise float4 fxo_shader_fxo_precise_10344 = mad(asfloat(r1.yyyy), asfloat(r1.zzzz), (-float4(g_fogParams.m_scatterStartEnabled.x, g_fogParams.m_scatterStartEnabled.y, g_fogParams.m_scatterStartEnabled.z, g_fogParams.m_scatterStartEnabled.w).xxxx));
                r1.x = asuint((fxo_shader_fxo_precise_10344)).x;
                r1.x = asuint((max(asfloat(r1.xxxx), (0.0f).xxxx))).x;
                precise float4 fxo_shader_fxo_precise_10691 = asfloat(r1.xxxx) * asfloat(r2.zzzz);
                r1.x = asuint((fxo_shader_fxo_precise_10691)).x;
                r1.x = asuint((exp2((-asfloat(r1.xxxx))))).x;
                r1.x = asuint((min(asfloat(r1.xxxx), (1.0f).xxxx))).x;
                precise float4 fxo_shader_fxo_precise_10920 = (-asfloat(r1.xxxx)) + (1.0f).xxxx;
                r1.x = asuint((fxo_shader_fxo_precise_10920)).x;
                precise float4 fxo_shader_fxo_precise_11038 = (-asfloat(r1.xxxx)) + (1.0f).xxxx;
                r1.z = asuint((fxo_shader_fxo_precise_11038)).z;
                precise float4 fxo_shader_fxo_precise_11156 = mad(asfloat(r0.wwww), asfloat(r1.zzzz), asfloat(r1.xxxx));
                r1.x = asuint((fxo_shader_fxo_precise_11156)).x;
                precise float4 fxo_shader_fxo_precise_11298 = asfloat(r1.xxxx) * asfloat(r3.xxzw);
                r3.xzw = asuint((fxo_shader_fxo_precise_11298)).xzw;
                r1.x = asuint((exp2((-asfloat(r3.yyyy))))).x;
                r1.x = asuint((min(asfloat(r1.xxxx), (1.0f).xxxx))).x;
                precise float4 fxo_shader_fxo_precise_11531 = (-asfloat(r1.xxxx)) + (1.0f).xxxx;
                r1.x = asuint((fxo_shader_fxo_precise_11531)).x;
                precise float4 fxo_shader_fxo_precise_11649 = (-asfloat(r1.xxxx)) + (1.0f).xxxx;
                r1.z = asuint((fxo_shader_fxo_precise_11649)).z;
                precise float4 fxo_shader_fxo_precise_11767 = mad(asfloat(r0.wwww), asfloat(r1.zzzz), asfloat(r1.xxxx));
                r0.w = asuint((fxo_shader_fxo_precise_11767)).w;
                precise float4 fxo_shader_fxo_precise_11909 = mad(float4(g_fogParams.m_colorEdgeFog.x, g_fogParams.m_colorEdgeFog.y, g_fogParams.m_colorEdgeFog.z, g_fogParams.m_colorEdgeFog.w).xyzx, asfloat(r0.wwww), asfloat(r3.xzwx));
                r3.xyz = asuint((fxo_shader_fxo_precise_11909)).xyz;
                precise float4 fxo_shader_fxo_precise_12170 = asfloat(r3.xyzx) * float4(g_fogParams.m_scatterStartEnabled.x, g_fogParams.m_scatterStartEnabled.y, g_fogParams.m_scatterStartEnabled.z, g_fogParams.m_scatterStartEnabled.w).yyyy;
                r3.xyz = asuint((fxo_shader_fxo_precise_12170)).xyz;
                precise float4 fxo_shader_fxo_precise_12437 = mad((-asfloat(r0.wwww)), float4(g_fogParams.m_scatterStartEnabled.x, g_fogParams.m_scatterStartEnabled.y, g_fogParams.m_scatterStartEnabled.z, g_fogParams.m_scatterStartEnabled.w).yyyy, (1.0f).xxxx);
                r3.w = asuint((fxo_shader_fxo_precise_12437)).w;
            }
        }
        else {
            if (fxo_selection0 == true) {
                precise float4 fxo_shader_fxo_precise_6341 = asfloat(r0.xzxz) + (-float4(g_fogParams.m_innerBB.x, g_fogParams.m_innerBB.y, g_fogParams.m_innerBB.z, g_fogParams.m_innerBB.w).xyzw);
                r3.xyzw = asuint((fxo_shader_fxo_precise_6341)).xyzw;
                precise float4 fxo_shader_fxo_precise_6563 = saturate(asfloat(r3.xyzw) * float4(g_fogParams.m_outerBB.x, g_fogParams.m_outerBB.y, g_fogParams.m_outerBB.z, g_fogParams.m_outerBB.w).xyzw);
                r3.xyzw = asuint((fxo_shader_fxo_precise_6563)).xyzw;
                r1.xy = asuint((max(asfloat(r3.ywyy), asfloat(r3.xzxx)))).xy;
                r1.x = asuint((max(asfloat(r1.yyyy), asfloat(r1.xxxx)))).x;
                precise float4 fxo_shader_fxo_precise_6922 = mad((-asfloat(r0.yyyy)), (0.001f).xxxx, float4(g_fogParams.m_scatterStartEnabled.x, g_fogParams.m_scatterStartEnabled.y, g_fogParams.m_scatterStartEnabled.z, g_fogParams.m_scatterStartEnabled.w).zzzz);
                r1.y = asuint((fxo_shader_fxo_precise_6922)).y;
                precise float4 fxo_shader_fxo_precise_7203 = saturate(asfloat(r1.yyyy) * float4(g_fogParams.m_scatterStartEnabled.x, g_fogParams.m_scatterStartEnabled.y, g_fogParams.m_scatterStartEnabled.z, g_fogParams.m_scatterStartEnabled.w).wwww);
                r1.y = asuint((fxo_shader_fxo_precise_7203)).y;
                precise float4 fxo_shader_fxo_precise_7474 = asfloat(r1.yyyy) * asfloat(r1.xxxx);
                r1.x = asuint((fxo_shader_fxo_precise_7474)).x;
                r0.w = (r0.wwww & r1.xxxx).w;
                r1.x = asuint((max(float4(g_fogParams.m_scatterColorSunExp.x, g_fogParams.m_scatterColorSunExp.y, g_fogParams.m_scatterColorSunExp.z, g_fogParams.m_scatterColorSunExp.w).wwww, (1e-04f).xxxx))).x;
                precise float4 fxo_shader_fxo_precise_7824 = asfloat(r0.xyzx) + (-float4(g_cameraPos.x, g_cameraPos.y, g_cameraPos.z, g_cameraPos.w).xyzx);
                r3.xyz = asuint((fxo_shader_fxo_precise_7824)).xyz;
                r1.y = asuint((dot(asfloat(r3.xyzx).xyz, asfloat(r3.xyzx).xyz).xxxx)).y;
                r1.z = asuint((rsqrt(asfloat(r1.yyyy)))).z;
                precise float4 fxo_shader_fxo_precise_8129 = asfloat(r1.zzzz) * asfloat(r3.xxyz);
                r3.xzw = asuint((fxo_shader_fxo_precise_8129)).xzw;
                r2.z = asuint((asfloat(((0.001f).xxxx < abs(asfloat(r3.yyyy))) ? 0xffffffffu : 0u))).z;
                r2.z = asuint((asuint(asfloat(r2.zzzz)) != 0u ? asfloat(r3.yyyy) : (0.001f).xxxx)).z;
                precise float4 fxo_shader_fxo_precise_8429 = asfloat(r2.zzzz) * float4(g_fogParams.m_densityHeightFalloffDistance.x, g_fogParams.m_densityHeightFalloffDistance.y, g_fogParams.m_densityHeightFalloffDistance.z, g_fogParams.m_densityHeightFalloffDistance.w).yyyy;
                r2.z = asuint((fxo_shader_fxo_precise_8429)).z;
                r3.y = asuint((exp2((-asfloat(r2.zzzz))))).y;
                precise float4 fxo_shader_fxo_precise_8776 = (-asfloat(r3.yyyy)) + (1.0f).xxxx;
                r3.y = asuint((fxo_shader_fxo_precise_8776)).y;
                precise float4 fxo_shader_fxo_precise_8892 = asfloat(r3.yyyy) * float4(g_fogParamsView.x, g_fogParamsView.y, g_fogParamsView.z, g_fogParamsView.w).xxxx;
                r3.y = asuint((fxo_shader_fxo_precise_8892)).y;
                precise float4 fxo_shader_fxo_precise_9081 = asfloat(r3.yyyy) / asfloat(r2.zzzz);
                r2.z = asuint((fxo_shader_fxo_precise_9081)).z;
                precise float4 fxo_shader_fxo_precise_9199 = mad(asfloat(r1.yyyy), asfloat(r1.zzzz), (-float4(g_fogParams.m_densityHeightFalloffDistance.x, g_fogParams.m_densityHeightFalloffDistance.y, g_fogParams.m_densityHeightFalloffDistance.z, g_fogParams.m_densityHeightFalloffDistance.w).zzzz));
                r3.y = asuint((fxo_shader_fxo_precise_9199)).y;
                r3.y = asuint((max(asfloat(r3.yyyy), (0.0f).xxxx))).y;
                precise float4 fxo_shader_fxo_precise_9580 = asfloat(r2.zzzz) * asfloat(r3.yyyy);
                r3.y = asuint((fxo_shader_fxo_precise_9580)).y;
                r3.x = asuint((saturate(dot(asfloat(r3.xzwx).xyz, (-float4(g_sunLight.m_dir.x, g_sunLight.m_dir.y, g_sunLight.m_dir.z, 0.0f).xyzx).xyz).xxxx))).x;
                r3.x = asuint((log2(asfloat(r3.xxxx)))).x;
                precise float4 fxo_shader_fxo_precise_9896 = asfloat(r1.xxxx) * asfloat(r3.xxxx);
                r1.x = asuint((fxo_shader_fxo_precise_9896)).x;
                r1.x = asuint((exp2(asfloat(r1.xxxx)))).x;
                precise float4 fxo_shader_fxo_precise_10061 = asfloat(r1.xxxx) * float4(g_fogParams.m_scatterColorSunExp.x, g_fogParams.m_scatterColorSunExp.y, g_fogParams.m_scatterColorSunExp.z, g_fogParams.m_scatterColorSunExp.w).xxyz;
                r3.xzw = asuint((fxo_shader_fxo_precise_10061)).xzw;
                precise float4 fxo_shader_fxo_precise_10324 = mad(asfloat(r1.yyyy), asfloat(r1.zzzz), (-float4(g_fogParams.m_scatterStartEnabled.x, g_fogParams.m_scatterStartEnabled.y, g_fogParams.m_scatterStartEnabled.z, g_fogParams.m_scatterStartEnabled.w).xxxx));
                r1.x = asuint((fxo_shader_fxo_precise_10324)).x;
                r1.x = asuint((max(asfloat(r1.xxxx), (0.0f).xxxx))).x;
                precise float4 fxo_shader_fxo_precise_10671 = asfloat(r1.xxxx) * asfloat(r2.zzzz);
                r1.x = asuint((fxo_shader_fxo_precise_10671)).x;
                r1.x = asuint((exp2((-asfloat(r1.xxxx))))).x;
                r1.x = asuint((min(asfloat(r1.xxxx), (1.0f).xxxx))).x;
                precise float4 fxo_shader_fxo_precise_10900 = (-asfloat(r1.xxxx)) + (1.0f).xxxx;
                r1.x = asuint((fxo_shader_fxo_precise_10900)).x;
                precise float4 fxo_shader_fxo_precise_11018 = (-asfloat(r1.xxxx)) + (1.0f).xxxx;
                r1.z = asuint((fxo_shader_fxo_precise_11018)).z;
                precise float4 fxo_shader_fxo_precise_11136 = mad(asfloat(r0.wwww), asfloat(r1.zzzz), asfloat(r1.xxxx));
                r1.x = asuint((fxo_shader_fxo_precise_11136)).x;
                precise float4 fxo_shader_fxo_precise_11278 = asfloat(r1.xxxx) * asfloat(r3.xxzw);
                r3.xzw = asuint((fxo_shader_fxo_precise_11278)).xzw;
                r1.x = asuint((exp2((-asfloat(r3.yyyy))))).x;
                r1.x = asuint((min(asfloat(r1.xxxx), (1.0f).xxxx))).x;
                precise float4 fxo_shader_fxo_precise_11511 = (-asfloat(r1.xxxx)) + (1.0f).xxxx;
                r1.x = asuint((fxo_shader_fxo_precise_11511)).x;
                precise float4 fxo_shader_fxo_precise_11629 = (-asfloat(r1.xxxx)) + (1.0f).xxxx;
                r1.z = asuint((fxo_shader_fxo_precise_11629)).z;
                precise float4 fxo_shader_fxo_precise_11747 = mad(asfloat(r0.wwww), asfloat(r1.zzzz), asfloat(r1.xxxx));
                r0.w = asuint((fxo_shader_fxo_precise_11747)).w;
                precise float4 fxo_shader_fxo_precise_11889 = mad(float4(g_fogParams.m_colorEdgeFog.x, g_fogParams.m_colorEdgeFog.y, g_fogParams.m_colorEdgeFog.z, g_fogParams.m_colorEdgeFog.w).xyzx, asfloat(r0.wwww), asfloat(r3.xzwx));
                r3.xyz = asuint((fxo_shader_fxo_precise_11889)).xyz;
                precise float4 fxo_shader_fxo_precise_12150 = asfloat(r3.xyzx) * float4(g_fogParams.m_scatterStartEnabled.x, g_fogParams.m_scatterStartEnabled.y, g_fogParams.m_scatterStartEnabled.z, g_fogParams.m_scatterStartEnabled.w).yyyy;
                r3.xyz = asuint((fxo_shader_fxo_precise_12150)).xyz;
                precise float4 fxo_shader_fxo_precise_12417 = mad((-asfloat(r0.wwww)), float4(g_fogParams.m_scatterStartEnabled.x, g_fogParams.m_scatterStartEnabled.y, g_fogParams.m_scatterStartEnabled.z, g_fogParams.m_scatterStartEnabled.w).yyyy, (1.0f).xxxx);
                r3.w = asuint((fxo_shader_fxo_precise_12417)).w;
            }
            else {
                precise float4 fxo_shader_fxo_precise_3559 = asfloat(r0.xzxz) + (-float4(g_fogParams.m_innerBB.x, g_fogParams.m_innerBB.y, g_fogParams.m_innerBB.z, g_fogParams.m_innerBB.w).xyzw);
                r3.xyzw = asuint((fxo_shader_fxo_precise_3559)).xyzw;
                precise float4 fxo_shader_fxo_precise_3781 = saturate(asfloat(r3.xyzw) * float4(g_fogParams.m_outerBB.x, g_fogParams.m_outerBB.y, g_fogParams.m_outerBB.z, g_fogParams.m_outerBB.w).xyzw);
                r3.xyzw = asuint((fxo_shader_fxo_precise_3781)).xyzw;
                r2.xy = asuint((max(asfloat(r3.ywyy), asfloat(r3.xzxx)))).xy;
                r1.z = asuint((max(asfloat(r2.yyyy), asfloat(r2.xxxx)))).z;
                precise float4 fxo_shader_fxo_precise_4140 = mad((-asfloat(r0.yyyy)), (0.001f).xxxx, float4(g_fogParams.m_scatterStartEnabled.x, g_fogParams.m_scatterStartEnabled.y, g_fogParams.m_scatterStartEnabled.z, g_fogParams.m_scatterStartEnabled.w).zzzz);
                r2.x = asuint((fxo_shader_fxo_precise_4140)).x;
                precise float4 fxo_shader_fxo_precise_4420 = saturate(asfloat(r2.xxxx) * float4(g_fogParams.m_scatterStartEnabled.x, g_fogParams.m_scatterStartEnabled.y, g_fogParams.m_scatterStartEnabled.z, g_fogParams.m_scatterStartEnabled.w).wwww);
                r2.x = asuint((fxo_shader_fxo_precise_4420)).x;
                precise float4 fxo_shader_fxo_precise_4691 = asfloat(r1.zzzz) * asfloat(r2.xxxx);
                r1.z = asuint((fxo_shader_fxo_precise_4691)).z;
                r0.w = (r0.wwww & r1.zzzz).w;
                r1.z = asuint((max(float4(g_fogParams.m_scatterColorSunExp.x, g_fogParams.m_scatterColorSunExp.y, g_fogParams.m_scatterColorSunExp.z, g_fogParams.m_scatterColorSunExp.w).wwww, (1e-04f).xxxx))).z;
                precise float4 fxo_shader_fxo_precise_5040 = asfloat(r0.xyzx) + (-float4(g_cameraPos.x, g_cameraPos.y, g_cameraPos.z, g_cameraPos.w).xyzx);
                r2.xyz = asuint((fxo_shader_fxo_precise_5040)).xyz;
                r3.x = asuint((dot(asfloat(r2.xyzx).xyz, asfloat(r2.xyzx).xyz).xxxx)).x;
                r3.y = asuint((rsqrt(asfloat(r3.xxxx)))).y;
                precise float4 fxo_shader_fxo_precise_5345 = asfloat(r2.xyzx) * asfloat(r3.yyyy);
                r4.xyz = asuint((fxo_shader_fxo_precise_5345)).xyz;
                r2.x = asuint((asfloat(((0.001f).xxxx < abs(asfloat(r2.yyyy))) ? 0xffffffffu : 0u))).x;
                r2.x = asuint((asuint(asfloat(r2.xxxx)) != 0u ? asfloat(r2.yyyy) : (0.001f).xxxx)).x;
                precise float4 fxo_shader_fxo_precise_5645 = asfloat(r2.xxxx) * float4(g_fogParams.m_densityHeightFalloffDistance.x, g_fogParams.m_densityHeightFalloffDistance.y, g_fogParams.m_densityHeightFalloffDistance.z, g_fogParams.m_densityHeightFalloffDistance.w).yyyy;
                r2.x = asuint((fxo_shader_fxo_precise_5645)).x;
                r2.y = asuint((exp2((-asfloat(r2.xxxx))))).y;
                precise float4 fxo_shader_fxo_precise_5992 = (-asfloat(r2.yyyy)) + (1.0f).xxxx;
                r2.y = asuint((fxo_shader_fxo_precise_5992)).y;
                precise float4 fxo_shader_fxo_precise_6108 = asfloat(r2.yyyy) * float4(g_fogParamsView.x, g_fogParamsView.y, g_fogParamsView.z, g_fogParamsView.w).xxxx;
                r2.y = asuint((fxo_shader_fxo_precise_6108)).y;
                precise float4 fxo_shader_fxo_precise_6297 = asfloat(r2.yyyy) / asfloat(r2.xxxx);
                r2.x = asuint((fxo_shader_fxo_precise_6297)).x;
                precise float4 fxo_shader_fxo_precise_6415 = mad(asfloat(r3.xxxx), asfloat(r3.yyyy), (-float4(g_fogParams.m_densityHeightFalloffDistance.x, g_fogParams.m_densityHeightFalloffDistance.y, g_fogParams.m_densityHeightFalloffDistance.z, g_fogParams.m_densityHeightFalloffDistance.w).zzzz));
                r2.y = asuint((fxo_shader_fxo_precise_6415)).y;
                r2.y = asuint((max(asfloat(r2.yyyy), (0.0f).xxxx))).y;
                precise float4 fxo_shader_fxo_precise_6796 = asfloat(r2.yyyy) * asfloat(r2.xxxx);
                r2.y = asuint((fxo_shader_fxo_precise_6796)).y;
                r2.z = asuint((saturate(dot(asfloat(r4.xyzx).xyz, (-float4(g_sunLight.m_dir.x, g_sunLight.m_dir.y, g_sunLight.m_dir.z, 0.0f).xyzx).xyz).xxxx))).z;
                r2.z = asuint((log2(asfloat(r2.zzzz)))).z;
                precise float4 fxo_shader_fxo_precise_7112 = asfloat(r1.zzzz) * asfloat(r2.zzzz);
                r1.z = asuint((fxo_shader_fxo_precise_7112)).z;
                r1.z = asuint((exp2(asfloat(r1.zzzz)))).z;
                precise float4 fxo_shader_fxo_precise_7277 = asfloat(r1.zzzz) * float4(g_fogParams.m_scatterColorSunExp.x, g_fogParams.m_scatterColorSunExp.y, g_fogParams.m_scatterColorSunExp.z, g_fogParams.m_scatterColorSunExp.w).xyzx;
                r4.xyz = asuint((fxo_shader_fxo_precise_7277)).xyz;
                precise float4 fxo_shader_fxo_precise_7538 = mad(asfloat(r3.xxxx), asfloat(r3.yyyy), (-float4(g_fogParams.m_scatterStartEnabled.x, g_fogParams.m_scatterStartEnabled.y, g_fogParams.m_scatterStartEnabled.z, g_fogParams.m_scatterStartEnabled.w).xxxx));
                r1.z = asuint((fxo_shader_fxo_precise_7538)).z;
                r1.z = asuint((max(asfloat(r1.zzzz), (0.0f).xxxx))).z;
                precise float4 fxo_shader_fxo_precise_7883 = asfloat(r1.zzzz) * asfloat(r2.xxxx);
                r1.z = asuint((fxo_shader_fxo_precise_7883)).z;
                r1.z = asuint((exp2((-asfloat(r1.zzzz))))).z;
                r1.z = asuint((min(asfloat(r1.zzzz), (1.0f).xxxx))).z;
                precise float4 fxo_shader_fxo_precise_8110 = (-asfloat(r1.zzzz)) + (1.0f).xxxx;
                r1.z = asuint((fxo_shader_fxo_precise_8110)).z;
                precise float4 fxo_shader_fxo_precise_8226 = (-asfloat(r1.zzzz)) + (1.0f).xxxx;
                r2.x = asuint((fxo_shader_fxo_precise_8226)).x;
                precise float4 fxo_shader_fxo_precise_8342 = mad(asfloat(r0.wwww), asfloat(r2.xxxx), asfloat(r1.zzzz));
                r1.z = asuint((fxo_shader_fxo_precise_8342)).z;
                precise float4 fxo_shader_fxo_precise_8482 = asfloat(r1.zzzz) * asfloat(r4.xxyz);
                r3.yzw = asuint((fxo_shader_fxo_precise_8482)).yzw;
                r1.z = asuint((exp2((-asfloat(r2.yyyy))))).z;
                r1.z = asuint((min(asfloat(r1.zzzz), (1.0f).xxxx))).z;
                precise float4 fxo_shader_fxo_precise_8713 = (-asfloat(r1.zzzz)) + (1.0f).xxxx;
                r1.z = asuint((fxo_shader_fxo_precise_8713)).z;
                precise float4 fxo_shader_fxo_precise_8829 = (-asfloat(r1.zzzz)) + (1.0f).xxxx;
                r2.x = asuint((fxo_shader_fxo_precise_8829)).x;
                precise float4 fxo_shader_fxo_precise_8945 = mad(asfloat(r0.wwww), asfloat(r2.xxxx), asfloat(r1.zzzz));
                r0.w = asuint((fxo_shader_fxo_precise_8945)).w;
                precise float4 fxo_shader_fxo_precise_9085 = mad(float4(g_fogParams.m_colorEdgeFog.x, g_fogParams.m_colorEdgeFog.y, g_fogParams.m_colorEdgeFog.z, g_fogParams.m_colorEdgeFog.w).xyzx, asfloat(r0.wwww), asfloat(r3.yzwy));
                r2.xyz = asuint((fxo_shader_fxo_precise_9085)).xyz;
                precise float4 fxo_shader_fxo_precise_9344 = asfloat(r2.xyzx) * float4(g_fogParams.m_scatterStartEnabled.x, g_fogParams.m_scatterStartEnabled.y, g_fogParams.m_scatterStartEnabled.z, g_fogParams.m_scatterStartEnabled.w).yyyy;
                r4.xyz = asuint((fxo_shader_fxo_precise_9344)).xyz;
                precise float4 fxo_shader_fxo_precise_9609 = mad((-asfloat(r0.wwww)), float4(g_fogParams.m_scatterStartEnabled.x, g_fogParams.m_scatterStartEnabled.y, g_fogParams.m_scatterStartEnabled.z, g_fogParams.m_scatterStartEnabled.w).yyyy, (1.0f).xxxx);
                r4.w = asuint((fxo_shader_fxo_precise_9609)).w;
            }
        }
    }
    else {
        if (fxo_selection1 == true) {
            if (fxo_selection0 == true) {
                precise float4 fxo_shader_fxo_precise_7712 = asfloat(r0.xzxz) + (-float4(g_fogParams.m_innerBB.x, g_fogParams.m_innerBB.y, g_fogParams.m_innerBB.z, g_fogParams.m_innerBB.w).xyzw);
                r3.xyzw = asuint((fxo_shader_fxo_precise_7712)).xyzw;
                precise float4 fxo_shader_fxo_precise_7934 = saturate(asfloat(r3.xyzw) * float4(g_fogParams.m_outerBB.x, g_fogParams.m_outerBB.y, g_fogParams.m_outerBB.z, g_fogParams.m_outerBB.w).xyzw);
                r3.xyzw = asuint((fxo_shader_fxo_precise_7934)).xyzw;
                r1.xy = asuint((max(asfloat(r3.ywyy), asfloat(r3.xzxx)))).xy;
                r1.x = asuint((max(asfloat(r1.yyyy), asfloat(r1.xxxx)))).x;
                precise float4 fxo_shader_fxo_precise_8293 = mad((-asfloat(r0.yyyy)), (0.001f).xxxx, float4(g_fogParams.m_scatterStartEnabled.x, g_fogParams.m_scatterStartEnabled.y, g_fogParams.m_scatterStartEnabled.z, g_fogParams.m_scatterStartEnabled.w).zzzz);
                r1.y = asuint((fxo_shader_fxo_precise_8293)).y;
                precise float4 fxo_shader_fxo_precise_8574 = saturate(asfloat(r1.yyyy) * float4(g_fogParams.m_scatterStartEnabled.x, g_fogParams.m_scatterStartEnabled.y, g_fogParams.m_scatterStartEnabled.z, g_fogParams.m_scatterStartEnabled.w).wwww);
                r1.y = asuint((fxo_shader_fxo_precise_8574)).y;
                precise float4 fxo_shader_fxo_precise_8845 = asfloat(r1.yyyy) * asfloat(r1.xxxx);
                r1.x = asuint((fxo_shader_fxo_precise_8845)).x;
                r0.w = (r0.wwww & r1.xxxx).w;
                r1.x = asuint((max(float4(g_fogParams.m_scatterColorSunExp.x, g_fogParams.m_scatterColorSunExp.y, g_fogParams.m_scatterColorSunExp.z, g_fogParams.m_scatterColorSunExp.w).wwww, (1e-04f).xxxx))).x;
                precise float4 fxo_shader_fxo_precise_9195 = asfloat(r0.xyzx) + (-float4(g_cameraPos.x, g_cameraPos.y, g_cameraPos.z, g_cameraPos.w).xyzx);
                r3.xyz = asuint((fxo_shader_fxo_precise_9195)).xyz;
                r1.y = asuint((dot(asfloat(r3.xyzx).xyz, asfloat(r3.xyzx).xyz).xxxx)).y;
                r1.z = asuint((rsqrt(asfloat(r1.yyyy)))).z;
                precise float4 fxo_shader_fxo_precise_9500 = asfloat(r1.zzzz) * asfloat(r3.xxyz);
                r3.xzw = asuint((fxo_shader_fxo_precise_9500)).xzw;
                r2.z = asuint((asfloat(((0.001f).xxxx < abs(asfloat(r3.yyyy))) ? 0xffffffffu : 0u))).z;
                r2.z = asuint((asuint(asfloat(r2.zzzz)) != 0u ? asfloat(r3.yyyy) : (0.001f).xxxx)).z;
                precise float4 fxo_shader_fxo_precise_9800 = asfloat(r2.zzzz) * float4(g_fogParams.m_densityHeightFalloffDistance.x, g_fogParams.m_densityHeightFalloffDistance.y, g_fogParams.m_densityHeightFalloffDistance.z, g_fogParams.m_densityHeightFalloffDistance.w).yyyy;
                r2.z = asuint((fxo_shader_fxo_precise_9800)).z;
                r3.y = asuint((exp2((-asfloat(r2.zzzz))))).y;
                precise float4 fxo_shader_fxo_precise_10147 = (-asfloat(r3.yyyy)) + (1.0f).xxxx;
                r3.y = asuint((fxo_shader_fxo_precise_10147)).y;
                precise float4 fxo_shader_fxo_precise_10265 = asfloat(r3.yyyy) * float4(g_fogParamsView.x, g_fogParamsView.y, g_fogParamsView.z, g_fogParamsView.w).xxxx;
                r3.y = asuint((fxo_shader_fxo_precise_10265)).y;
                precise float4 fxo_shader_fxo_precise_10456 = asfloat(r3.yyyy) / asfloat(r2.zzzz);
                r2.z = asuint((fxo_shader_fxo_precise_10456)).z;
                precise float4 fxo_shader_fxo_precise_10576 = mad(asfloat(r1.yyyy), asfloat(r1.zzzz), (-float4(g_fogParams.m_densityHeightFalloffDistance.x, g_fogParams.m_densityHeightFalloffDistance.y, g_fogParams.m_densityHeightFalloffDistance.z, g_fogParams.m_densityHeightFalloffDistance.w).zzzz));
                r3.y = asuint((fxo_shader_fxo_precise_10576)).y;
                r3.y = asuint((max(asfloat(r3.yyyy), (0.0f).xxxx))).y;
                precise float4 fxo_shader_fxo_precise_10959 = asfloat(r2.zzzz) * asfloat(r3.yyyy);
                r3.y = asuint((fxo_shader_fxo_precise_10959)).y;
                r3.x = asuint((saturate(dot(asfloat(r3.xzwx).xyz, (-float4(g_sunLight.m_dir.x, g_sunLight.m_dir.y, g_sunLight.m_dir.z, 0.0f).xyzx).xyz).xxxx))).x;
                r3.x = asuint((log2(asfloat(r3.xxxx)))).x;
                precise float4 fxo_shader_fxo_precise_11277 = asfloat(r1.xxxx) * asfloat(r3.xxxx);
                r1.x = asuint((fxo_shader_fxo_precise_11277)).x;
                r1.x = asuint((exp2(asfloat(r1.xxxx)))).x;
                precise float4 fxo_shader_fxo_precise_11444 = asfloat(r1.xxxx) * float4(g_fogParams.m_scatterColorSunExp.x, g_fogParams.m_scatterColorSunExp.y, g_fogParams.m_scatterColorSunExp.z, g_fogParams.m_scatterColorSunExp.w).xxyz;
                r3.xzw = asuint((fxo_shader_fxo_precise_11444)).xzw;
                precise float4 fxo_shader_fxo_precise_11707 = mad(asfloat(r1.yyyy), asfloat(r1.zzzz), (-float4(g_fogParams.m_scatterStartEnabled.x, g_fogParams.m_scatterStartEnabled.y, g_fogParams.m_scatterStartEnabled.z, g_fogParams.m_scatterStartEnabled.w).xxxx));
                r1.x = asuint((fxo_shader_fxo_precise_11707)).x;
                r1.x = asuint((max(asfloat(r1.xxxx), (0.0f).xxxx))).x;
                precise float4 fxo_shader_fxo_precise_12054 = asfloat(r1.xxxx) * asfloat(r2.zzzz);
                r1.x = asuint((fxo_shader_fxo_precise_12054)).x;
                r1.x = asuint((exp2((-asfloat(r1.xxxx))))).x;
                r1.x = asuint((min(asfloat(r1.xxxx), (1.0f).xxxx))).x;
                precise float4 fxo_shader_fxo_precise_12283 = (-asfloat(r1.xxxx)) + (1.0f).xxxx;
                r1.x = asuint((fxo_shader_fxo_precise_12283)).x;
                precise float4 fxo_shader_fxo_precise_12401 = (-asfloat(r1.xxxx)) + (1.0f).xxxx;
                r1.z = asuint((fxo_shader_fxo_precise_12401)).z;
                precise float4 fxo_shader_fxo_precise_12519 = mad(asfloat(r0.wwww), asfloat(r1.zzzz), asfloat(r1.xxxx));
                r1.x = asuint((fxo_shader_fxo_precise_12519)).x;
                precise float4 fxo_shader_fxo_precise_12661 = asfloat(r1.xxxx) * asfloat(r3.xxzw);
                r3.xzw = asuint((fxo_shader_fxo_precise_12661)).xzw;
                r1.x = asuint((exp2((-asfloat(r3.yyyy))))).x;
                r1.x = asuint((min(asfloat(r1.xxxx), (1.0f).xxxx))).x;
                precise float4 fxo_shader_fxo_precise_12894 = (-asfloat(r1.xxxx)) + (1.0f).xxxx;
                r1.x = asuint((fxo_shader_fxo_precise_12894)).x;
                precise float4 fxo_shader_fxo_precise_13012 = (-asfloat(r1.xxxx)) + (1.0f).xxxx;
                r1.z = asuint((fxo_shader_fxo_precise_13012)).z;
                precise float4 fxo_shader_fxo_precise_13130 = mad(asfloat(r0.wwww), asfloat(r1.zzzz), asfloat(r1.xxxx));
                r0.w = asuint((fxo_shader_fxo_precise_13130)).w;
                precise float4 fxo_shader_fxo_precise_13272 = mad(float4(g_fogParams.m_colorEdgeFog.x, g_fogParams.m_colorEdgeFog.y, g_fogParams.m_colorEdgeFog.z, g_fogParams.m_colorEdgeFog.w).xyzx, asfloat(r0.wwww), asfloat(r3.xzwx));
                r3.xyz = asuint((fxo_shader_fxo_precise_13272)).xyz;
                precise float4 fxo_shader_fxo_precise_13533 = asfloat(r3.xyzx) * float4(g_fogParams.m_scatterStartEnabled.x, g_fogParams.m_scatterStartEnabled.y, g_fogParams.m_scatterStartEnabled.z, g_fogParams.m_scatterStartEnabled.w).yyyy;
                r3.xyz = asuint((fxo_shader_fxo_precise_13533)).xyz;
                precise float4 fxo_shader_fxo_precise_13800 = mad((-asfloat(r0.wwww)), float4(g_fogParams.m_scatterStartEnabled.x, g_fogParams.m_scatterStartEnabled.y, g_fogParams.m_scatterStartEnabled.z, g_fogParams.m_scatterStartEnabled.w).yyyy, (1.0f).xxxx);
                r3.w = asuint((fxo_shader_fxo_precise_13800)).w;
            }
            else {
                precise float4 fxo_shader_fxo_precise_6247 = asfloat(r0.xzxz) + (-float4(g_fogParams.m_innerBB.x, g_fogParams.m_innerBB.y, g_fogParams.m_innerBB.z, g_fogParams.m_innerBB.w).xyzw);
                r3.xyzw = asuint((fxo_shader_fxo_precise_6247)).xyzw;
                precise float4 fxo_shader_fxo_precise_6469 = saturate(asfloat(r3.xyzw) * float4(g_fogParams.m_outerBB.x, g_fogParams.m_outerBB.y, g_fogParams.m_outerBB.z, g_fogParams.m_outerBB.w).xyzw);
                r3.xyzw = asuint((fxo_shader_fxo_precise_6469)).xyzw;
                r1.xy = asuint((max(asfloat(r3.ywyy), asfloat(r3.xzxx)))).xy;
                r1.x = asuint((max(asfloat(r1.yyyy), asfloat(r1.xxxx)))).x;
                precise float4 fxo_shader_fxo_precise_6828 = mad((-asfloat(r0.yyyy)), (0.001f).xxxx, float4(g_fogParams.m_scatterStartEnabled.x, g_fogParams.m_scatterStartEnabled.y, g_fogParams.m_scatterStartEnabled.z, g_fogParams.m_scatterStartEnabled.w).zzzz);
                r1.y = asuint((fxo_shader_fxo_precise_6828)).y;
                precise float4 fxo_shader_fxo_precise_7109 = saturate(asfloat(r1.yyyy) * float4(g_fogParams.m_scatterStartEnabled.x, g_fogParams.m_scatterStartEnabled.y, g_fogParams.m_scatterStartEnabled.z, g_fogParams.m_scatterStartEnabled.w).wwww);
                r1.y = asuint((fxo_shader_fxo_precise_7109)).y;
                precise float4 fxo_shader_fxo_precise_7380 = asfloat(r1.yyyy) * asfloat(r1.xxxx);
                r1.x = asuint((fxo_shader_fxo_precise_7380)).x;
                r0.w = (r0.wwww & r1.xxxx).w;
                r1.x = asuint((max(float4(g_fogParams.m_scatterColorSunExp.x, g_fogParams.m_scatterColorSunExp.y, g_fogParams.m_scatterColorSunExp.z, g_fogParams.m_scatterColorSunExp.w).wwww, (1e-04f).xxxx))).x;
                precise float4 fxo_shader_fxo_precise_7730 = asfloat(r0.xyzx) + (-float4(g_cameraPos.x, g_cameraPos.y, g_cameraPos.z, g_cameraPos.w).xyzx);
                r3.xyz = asuint((fxo_shader_fxo_precise_7730)).xyz;
                r1.y = asuint((dot(asfloat(r3.xyzx).xyz, asfloat(r3.xyzx).xyz).xxxx)).y;
                r1.z = asuint((rsqrt(asfloat(r1.yyyy)))).z;
                precise float4 fxo_shader_fxo_precise_8035 = asfloat(r1.zzzz) * asfloat(r3.xxyz);
                r3.xzw = asuint((fxo_shader_fxo_precise_8035)).xzw;
                r2.z = asuint((asfloat(((0.001f).xxxx < abs(asfloat(r3.yyyy))) ? 0xffffffffu : 0u))).z;
                r2.z = asuint((asuint(asfloat(r2.zzzz)) != 0u ? asfloat(r3.yyyy) : (0.001f).xxxx)).z;
                precise float4 fxo_shader_fxo_precise_8335 = asfloat(r2.zzzz) * float4(g_fogParams.m_densityHeightFalloffDistance.x, g_fogParams.m_densityHeightFalloffDistance.y, g_fogParams.m_densityHeightFalloffDistance.z, g_fogParams.m_densityHeightFalloffDistance.w).yyyy;
                r2.z = asuint((fxo_shader_fxo_precise_8335)).z;
                r3.y = asuint((exp2((-asfloat(r2.zzzz))))).y;
                precise float4 fxo_shader_fxo_precise_8682 = (-asfloat(r3.yyyy)) + (1.0f).xxxx;
                r3.y = asuint((fxo_shader_fxo_precise_8682)).y;
                precise float4 fxo_shader_fxo_precise_8798 = asfloat(r3.yyyy) * float4(g_fogParamsView.x, g_fogParamsView.y, g_fogParamsView.z, g_fogParamsView.w).xxxx;
                r3.y = asuint((fxo_shader_fxo_precise_8798)).y;
                precise float4 fxo_shader_fxo_precise_8987 = asfloat(r3.yyyy) / asfloat(r2.zzzz);
                r2.z = asuint((fxo_shader_fxo_precise_8987)).z;
                precise float4 fxo_shader_fxo_precise_9105 = mad(asfloat(r1.yyyy), asfloat(r1.zzzz), (-float4(g_fogParams.m_densityHeightFalloffDistance.x, g_fogParams.m_densityHeightFalloffDistance.y, g_fogParams.m_densityHeightFalloffDistance.z, g_fogParams.m_densityHeightFalloffDistance.w).zzzz));
                r3.y = asuint((fxo_shader_fxo_precise_9105)).y;
                r3.y = asuint((max(asfloat(r3.yyyy), (0.0f).xxxx))).y;
                precise float4 fxo_shader_fxo_precise_9486 = asfloat(r2.zzzz) * asfloat(r3.yyyy);
                r3.y = asuint((fxo_shader_fxo_precise_9486)).y;
                r3.x = asuint((saturate(dot(asfloat(r3.xzwx).xyz, (-float4(g_sunLight.m_dir.x, g_sunLight.m_dir.y, g_sunLight.m_dir.z, 0.0f).xyzx).xyz).xxxx))).x;
                r3.x = asuint((log2(asfloat(r3.xxxx)))).x;
                precise float4 fxo_shader_fxo_precise_9802 = asfloat(r1.xxxx) * asfloat(r3.xxxx);
                r1.x = asuint((fxo_shader_fxo_precise_9802)).x;
                r1.x = asuint((exp2(asfloat(r1.xxxx)))).x;
                precise float4 fxo_shader_fxo_precise_9967 = asfloat(r1.xxxx) * float4(g_fogParams.m_scatterColorSunExp.x, g_fogParams.m_scatterColorSunExp.y, g_fogParams.m_scatterColorSunExp.z, g_fogParams.m_scatterColorSunExp.w).xxyz;
                r3.xzw = asuint((fxo_shader_fxo_precise_9967)).xzw;
                precise float4 fxo_shader_fxo_precise_10228 = mad(asfloat(r1.yyyy), asfloat(r1.zzzz), (-float4(g_fogParams.m_scatterStartEnabled.x, g_fogParams.m_scatterStartEnabled.y, g_fogParams.m_scatterStartEnabled.z, g_fogParams.m_scatterStartEnabled.w).xxxx));
                r1.x = asuint((fxo_shader_fxo_precise_10228)).x;
                r1.x = asuint((max(asfloat(r1.xxxx), (0.0f).xxxx))).x;
                precise float4 fxo_shader_fxo_precise_10575 = asfloat(r1.xxxx) * asfloat(r2.zzzz);
                r1.x = asuint((fxo_shader_fxo_precise_10575)).x;
                r1.x = asuint((exp2((-asfloat(r1.xxxx))))).x;
                r1.x = asuint((min(asfloat(r1.xxxx), (1.0f).xxxx))).x;
                precise float4 fxo_shader_fxo_precise_10804 = (-asfloat(r1.xxxx)) + (1.0f).xxxx;
                r1.x = asuint((fxo_shader_fxo_precise_10804)).x;
                precise float4 fxo_shader_fxo_precise_10922 = (-asfloat(r1.xxxx)) + (1.0f).xxxx;
                r1.z = asuint((fxo_shader_fxo_precise_10922)).z;
                precise float4 fxo_shader_fxo_precise_11040 = mad(asfloat(r0.wwww), asfloat(r1.zzzz), asfloat(r1.xxxx));
                r1.x = asuint((fxo_shader_fxo_precise_11040)).x;
                precise float4 fxo_shader_fxo_precise_11182 = asfloat(r1.xxxx) * asfloat(r3.xxzw);
                r3.xzw = asuint((fxo_shader_fxo_precise_11182)).xzw;
                r1.x = asuint((exp2((-asfloat(r3.yyyy))))).x;
                r1.x = asuint((min(asfloat(r1.xxxx), (1.0f).xxxx))).x;
                precise float4 fxo_shader_fxo_precise_11415 = (-asfloat(r1.xxxx)) + (1.0f).xxxx;
                r1.x = asuint((fxo_shader_fxo_precise_11415)).x;
                precise float4 fxo_shader_fxo_precise_11533 = (-asfloat(r1.xxxx)) + (1.0f).xxxx;
                r1.z = asuint((fxo_shader_fxo_precise_11533)).z;
                precise float4 fxo_shader_fxo_precise_11651 = mad(asfloat(r0.wwww), asfloat(r1.zzzz), asfloat(r1.xxxx));
                r0.w = asuint((fxo_shader_fxo_precise_11651)).w;
                precise float4 fxo_shader_fxo_precise_11793 = mad(float4(g_fogParams.m_colorEdgeFog.x, g_fogParams.m_colorEdgeFog.y, g_fogParams.m_colorEdgeFog.z, g_fogParams.m_colorEdgeFog.w).xyzx, asfloat(r0.wwww), asfloat(r3.xzwx));
                r3.xyz = asuint((fxo_shader_fxo_precise_11793)).xyz;
                precise float4 fxo_shader_fxo_precise_12054 = asfloat(r3.xyzx) * float4(g_fogParams.m_scatterStartEnabled.x, g_fogParams.m_scatterStartEnabled.y, g_fogParams.m_scatterStartEnabled.z, g_fogParams.m_scatterStartEnabled.w).yyyy;
                r3.xyz = asuint((fxo_shader_fxo_precise_12054)).xyz;
                precise float4 fxo_shader_fxo_precise_12321 = mad((-asfloat(r0.wwww)), float4(g_fogParams.m_scatterStartEnabled.x, g_fogParams.m_scatterStartEnabled.y, g_fogParams.m_scatterStartEnabled.z, g_fogParams.m_scatterStartEnabled.w).yyyy, (1.0f).xxxx);
                r3.w = asuint((fxo_shader_fxo_precise_12321)).w;
            }
        }
        else {
            if (fxo_selection0 == true) {
                precise float4 fxo_shader_fxo_precise_6227 = asfloat(r0.xzxz) + (-float4(g_fogParams.m_innerBB.x, g_fogParams.m_innerBB.y, g_fogParams.m_innerBB.z, g_fogParams.m_innerBB.w).xyzw);
                r3.xyzw = asuint((fxo_shader_fxo_precise_6227)).xyzw;
                precise float4 fxo_shader_fxo_precise_6449 = saturate(asfloat(r3.xyzw) * float4(g_fogParams.m_outerBB.x, g_fogParams.m_outerBB.y, g_fogParams.m_outerBB.z, g_fogParams.m_outerBB.w).xyzw);
                r3.xyzw = asuint((fxo_shader_fxo_precise_6449)).xyzw;
                r1.xy = asuint((max(asfloat(r3.ywyy), asfloat(r3.xzxx)))).xy;
                r1.x = asuint((max(asfloat(r1.yyyy), asfloat(r1.xxxx)))).x;
                precise float4 fxo_shader_fxo_precise_6808 = mad((-asfloat(r0.yyyy)), (0.001f).xxxx, float4(g_fogParams.m_scatterStartEnabled.x, g_fogParams.m_scatterStartEnabled.y, g_fogParams.m_scatterStartEnabled.z, g_fogParams.m_scatterStartEnabled.w).zzzz);
                r1.y = asuint((fxo_shader_fxo_precise_6808)).y;
                precise float4 fxo_shader_fxo_precise_7089 = saturate(asfloat(r1.yyyy) * float4(g_fogParams.m_scatterStartEnabled.x, g_fogParams.m_scatterStartEnabled.y, g_fogParams.m_scatterStartEnabled.z, g_fogParams.m_scatterStartEnabled.w).wwww);
                r1.y = asuint((fxo_shader_fxo_precise_7089)).y;
                precise float4 fxo_shader_fxo_precise_7360 = asfloat(r1.yyyy) * asfloat(r1.xxxx);
                r1.x = asuint((fxo_shader_fxo_precise_7360)).x;
                r0.w = (r0.wwww & r1.xxxx).w;
                r1.x = asuint((max(float4(g_fogParams.m_scatterColorSunExp.x, g_fogParams.m_scatterColorSunExp.y, g_fogParams.m_scatterColorSunExp.z, g_fogParams.m_scatterColorSunExp.w).wwww, (1e-04f).xxxx))).x;
                precise float4 fxo_shader_fxo_precise_7710 = asfloat(r0.xyzx) + (-float4(g_cameraPos.x, g_cameraPos.y, g_cameraPos.z, g_cameraPos.w).xyzx);
                r3.xyz = asuint((fxo_shader_fxo_precise_7710)).xyz;
                r1.y = asuint((dot(asfloat(r3.xyzx).xyz, asfloat(r3.xyzx).xyz).xxxx)).y;
                r1.z = asuint((rsqrt(asfloat(r1.yyyy)))).z;
                precise float4 fxo_shader_fxo_precise_8015 = asfloat(r1.zzzz) * asfloat(r3.xxyz);
                r3.xzw = asuint((fxo_shader_fxo_precise_8015)).xzw;
                r2.z = asuint((asfloat(((0.001f).xxxx < abs(asfloat(r3.yyyy))) ? 0xffffffffu : 0u))).z;
                r2.z = asuint((asuint(asfloat(r2.zzzz)) != 0u ? asfloat(r3.yyyy) : (0.001f).xxxx)).z;
                precise float4 fxo_shader_fxo_precise_8315 = asfloat(r2.zzzz) * float4(g_fogParams.m_densityHeightFalloffDistance.x, g_fogParams.m_densityHeightFalloffDistance.y, g_fogParams.m_densityHeightFalloffDistance.z, g_fogParams.m_densityHeightFalloffDistance.w).yyyy;
                r2.z = asuint((fxo_shader_fxo_precise_8315)).z;
                r3.y = asuint((exp2((-asfloat(r2.zzzz))))).y;
                precise float4 fxo_shader_fxo_precise_8662 = (-asfloat(r3.yyyy)) + (1.0f).xxxx;
                r3.y = asuint((fxo_shader_fxo_precise_8662)).y;
                precise float4 fxo_shader_fxo_precise_8778 = asfloat(r3.yyyy) * float4(g_fogParamsView.x, g_fogParamsView.y, g_fogParamsView.z, g_fogParamsView.w).xxxx;
                r3.y = asuint((fxo_shader_fxo_precise_8778)).y;
                precise float4 fxo_shader_fxo_precise_8967 = asfloat(r3.yyyy) / asfloat(r2.zzzz);
                r2.z = asuint((fxo_shader_fxo_precise_8967)).z;
                precise float4 fxo_shader_fxo_precise_9085 = mad(asfloat(r1.yyyy), asfloat(r1.zzzz), (-float4(g_fogParams.m_densityHeightFalloffDistance.x, g_fogParams.m_densityHeightFalloffDistance.y, g_fogParams.m_densityHeightFalloffDistance.z, g_fogParams.m_densityHeightFalloffDistance.w).zzzz));
                r3.y = asuint((fxo_shader_fxo_precise_9085)).y;
                r3.y = asuint((max(asfloat(r3.yyyy), (0.0f).xxxx))).y;
                precise float4 fxo_shader_fxo_precise_9466 = asfloat(r2.zzzz) * asfloat(r3.yyyy);
                r3.y = asuint((fxo_shader_fxo_precise_9466)).y;
                r3.x = asuint((saturate(dot(asfloat(r3.xzwx).xyz, (-float4(g_sunLight.m_dir.x, g_sunLight.m_dir.y, g_sunLight.m_dir.z, 0.0f).xyzx).xyz).xxxx))).x;
                r3.x = asuint((log2(asfloat(r3.xxxx)))).x;
                precise float4 fxo_shader_fxo_precise_9782 = asfloat(r1.xxxx) * asfloat(r3.xxxx);
                r1.x = asuint((fxo_shader_fxo_precise_9782)).x;
                r1.x = asuint((exp2(asfloat(r1.xxxx)))).x;
                precise float4 fxo_shader_fxo_precise_9947 = asfloat(r1.xxxx) * float4(g_fogParams.m_scatterColorSunExp.x, g_fogParams.m_scatterColorSunExp.y, g_fogParams.m_scatterColorSunExp.z, g_fogParams.m_scatterColorSunExp.w).xxyz;
                r3.xzw = asuint((fxo_shader_fxo_precise_9947)).xzw;
                precise float4 fxo_shader_fxo_precise_10208 = mad(asfloat(r1.yyyy), asfloat(r1.zzzz), (-float4(g_fogParams.m_scatterStartEnabled.x, g_fogParams.m_scatterStartEnabled.y, g_fogParams.m_scatterStartEnabled.z, g_fogParams.m_scatterStartEnabled.w).xxxx));
                r1.x = asuint((fxo_shader_fxo_precise_10208)).x;
                r1.x = asuint((max(asfloat(r1.xxxx), (0.0f).xxxx))).x;
                precise float4 fxo_shader_fxo_precise_10555 = asfloat(r1.xxxx) * asfloat(r2.zzzz);
                r1.x = asuint((fxo_shader_fxo_precise_10555)).x;
                r1.x = asuint((exp2((-asfloat(r1.xxxx))))).x;
                r1.x = asuint((min(asfloat(r1.xxxx), (1.0f).xxxx))).x;
                precise float4 fxo_shader_fxo_precise_10784 = (-asfloat(r1.xxxx)) + (1.0f).xxxx;
                r1.x = asuint((fxo_shader_fxo_precise_10784)).x;
                precise float4 fxo_shader_fxo_precise_10902 = (-asfloat(r1.xxxx)) + (1.0f).xxxx;
                r1.z = asuint((fxo_shader_fxo_precise_10902)).z;
                precise float4 fxo_shader_fxo_precise_11020 = mad(asfloat(r0.wwww), asfloat(r1.zzzz), asfloat(r1.xxxx));
                r1.x = asuint((fxo_shader_fxo_precise_11020)).x;
                precise float4 fxo_shader_fxo_precise_11162 = asfloat(r1.xxxx) * asfloat(r3.xxzw);
                r3.xzw = asuint((fxo_shader_fxo_precise_11162)).xzw;
                r1.x = asuint((exp2((-asfloat(r3.yyyy))))).x;
                r1.x = asuint((min(asfloat(r1.xxxx), (1.0f).xxxx))).x;
                precise float4 fxo_shader_fxo_precise_11395 = (-asfloat(r1.xxxx)) + (1.0f).xxxx;
                r1.x = asuint((fxo_shader_fxo_precise_11395)).x;
                precise float4 fxo_shader_fxo_precise_11513 = (-asfloat(r1.xxxx)) + (1.0f).xxxx;
                r1.z = asuint((fxo_shader_fxo_precise_11513)).z;
                precise float4 fxo_shader_fxo_precise_11631 = mad(asfloat(r0.wwww), asfloat(r1.zzzz), asfloat(r1.xxxx));
                r0.w = asuint((fxo_shader_fxo_precise_11631)).w;
                precise float4 fxo_shader_fxo_precise_11773 = mad(float4(g_fogParams.m_colorEdgeFog.x, g_fogParams.m_colorEdgeFog.y, g_fogParams.m_colorEdgeFog.z, g_fogParams.m_colorEdgeFog.w).xyzx, asfloat(r0.wwww), asfloat(r3.xzwx));
                r3.xyz = asuint((fxo_shader_fxo_precise_11773)).xyz;
                precise float4 fxo_shader_fxo_precise_12034 = asfloat(r3.xyzx) * float4(g_fogParams.m_scatterStartEnabled.x, g_fogParams.m_scatterStartEnabled.y, g_fogParams.m_scatterStartEnabled.z, g_fogParams.m_scatterStartEnabled.w).yyyy;
                r3.xyz = asuint((fxo_shader_fxo_precise_12034)).xyz;
                precise float4 fxo_shader_fxo_precise_12301 = mad((-asfloat(r0.wwww)), float4(g_fogParams.m_scatterStartEnabled.x, g_fogParams.m_scatterStartEnabled.y, g_fogParams.m_scatterStartEnabled.z, g_fogParams.m_scatterStartEnabled.w).yyyy, (1.0f).xxxx);
                r3.w = asuint((fxo_shader_fxo_precise_12301)).w;
            }
            else {
                precise float4 fxo_shader_fxo_precise_3445 = asfloat(r0.xzxz) + (-float4(g_fogParams.m_innerBB.x, g_fogParams.m_innerBB.y, g_fogParams.m_innerBB.z, g_fogParams.m_innerBB.w).xyzw);
                r3.xyzw = asuint((fxo_shader_fxo_precise_3445)).xyzw;
                precise float4 fxo_shader_fxo_precise_3667 = saturate(asfloat(r3.xyzw) * float4(g_fogParams.m_outerBB.x, g_fogParams.m_outerBB.y, g_fogParams.m_outerBB.z, g_fogParams.m_outerBB.w).xyzw);
                r3.xyzw = asuint((fxo_shader_fxo_precise_3667)).xyzw;
                r2.xy = asuint((max(asfloat(r3.ywyy), asfloat(r3.xzxx)))).xy;
                r1.z = asuint((max(asfloat(r2.yyyy), asfloat(r2.xxxx)))).z;
                precise float4 fxo_shader_fxo_precise_4026 = mad((-asfloat(r0.yyyy)), (0.001f).xxxx, float4(g_fogParams.m_scatterStartEnabled.x, g_fogParams.m_scatterStartEnabled.y, g_fogParams.m_scatterStartEnabled.z, g_fogParams.m_scatterStartEnabled.w).zzzz);
                r2.x = asuint((fxo_shader_fxo_precise_4026)).x;
                precise float4 fxo_shader_fxo_precise_4306 = saturate(asfloat(r2.xxxx) * float4(g_fogParams.m_scatterStartEnabled.x, g_fogParams.m_scatterStartEnabled.y, g_fogParams.m_scatterStartEnabled.z, g_fogParams.m_scatterStartEnabled.w).wwww);
                r2.x = asuint((fxo_shader_fxo_precise_4306)).x;
                precise float4 fxo_shader_fxo_precise_4577 = asfloat(r1.zzzz) * asfloat(r2.xxxx);
                r1.z = asuint((fxo_shader_fxo_precise_4577)).z;
                r0.w = (r0.wwww & r1.zzzz).w;
                r1.z = asuint((max(float4(g_fogParams.m_scatterColorSunExp.x, g_fogParams.m_scatterColorSunExp.y, g_fogParams.m_scatterColorSunExp.z, g_fogParams.m_scatterColorSunExp.w).wwww, (1e-04f).xxxx))).z;
                precise float4 fxo_shader_fxo_precise_4926 = asfloat(r0.xyzx) + (-float4(g_cameraPos.x, g_cameraPos.y, g_cameraPos.z, g_cameraPos.w).xyzx);
                r2.xyz = asuint((fxo_shader_fxo_precise_4926)).xyz;
                r3.x = asuint((dot(asfloat(r2.xyzx).xyz, asfloat(r2.xyzx).xyz).xxxx)).x;
                r3.y = asuint((rsqrt(asfloat(r3.xxxx)))).y;
                precise float4 fxo_shader_fxo_precise_5231 = asfloat(r2.xyzx) * asfloat(r3.yyyy);
                r4.xyz = asuint((fxo_shader_fxo_precise_5231)).xyz;
                r2.x = asuint((asfloat(((0.001f).xxxx < abs(asfloat(r2.yyyy))) ? 0xffffffffu : 0u))).x;
                r2.x = asuint((asuint(asfloat(r2.xxxx)) != 0u ? asfloat(r2.yyyy) : (0.001f).xxxx)).x;
                precise float4 fxo_shader_fxo_precise_5531 = asfloat(r2.xxxx) * float4(g_fogParams.m_densityHeightFalloffDistance.x, g_fogParams.m_densityHeightFalloffDistance.y, g_fogParams.m_densityHeightFalloffDistance.z, g_fogParams.m_densityHeightFalloffDistance.w).yyyy;
                r2.x = asuint((fxo_shader_fxo_precise_5531)).x;
                r2.y = asuint((exp2((-asfloat(r2.xxxx))))).y;
                precise float4 fxo_shader_fxo_precise_5878 = (-asfloat(r2.yyyy)) + (1.0f).xxxx;
                r2.y = asuint((fxo_shader_fxo_precise_5878)).y;
                precise float4 fxo_shader_fxo_precise_5994 = asfloat(r2.yyyy) * float4(g_fogParamsView.x, g_fogParamsView.y, g_fogParamsView.z, g_fogParamsView.w).xxxx;
                r2.y = asuint((fxo_shader_fxo_precise_5994)).y;
                precise float4 fxo_shader_fxo_precise_6183 = asfloat(r2.yyyy) / asfloat(r2.xxxx);
                r2.x = asuint((fxo_shader_fxo_precise_6183)).x;
                precise float4 fxo_shader_fxo_precise_6301 = mad(asfloat(r3.xxxx), asfloat(r3.yyyy), (-float4(g_fogParams.m_densityHeightFalloffDistance.x, g_fogParams.m_densityHeightFalloffDistance.y, g_fogParams.m_densityHeightFalloffDistance.z, g_fogParams.m_densityHeightFalloffDistance.w).zzzz));
                r2.y = asuint((fxo_shader_fxo_precise_6301)).y;
                r2.y = asuint((max(asfloat(r2.yyyy), (0.0f).xxxx))).y;
                precise float4 fxo_shader_fxo_precise_6682 = asfloat(r2.yyyy) * asfloat(r2.xxxx);
                r2.y = asuint((fxo_shader_fxo_precise_6682)).y;
                r2.z = asuint((saturate(dot(asfloat(r4.xyzx).xyz, (-float4(g_sunLight.m_dir.x, g_sunLight.m_dir.y, g_sunLight.m_dir.z, 0.0f).xyzx).xyz).xxxx))).z;
                r2.z = asuint((log2(asfloat(r2.zzzz)))).z;
                precise float4 fxo_shader_fxo_precise_6998 = asfloat(r1.zzzz) * asfloat(r2.zzzz);
                r1.z = asuint((fxo_shader_fxo_precise_6998)).z;
                r1.z = asuint((exp2(asfloat(r1.zzzz)))).z;
                precise float4 fxo_shader_fxo_precise_7163 = asfloat(r1.zzzz) * float4(g_fogParams.m_scatterColorSunExp.x, g_fogParams.m_scatterColorSunExp.y, g_fogParams.m_scatterColorSunExp.z, g_fogParams.m_scatterColorSunExp.w).xyzx;
                r4.xyz = asuint((fxo_shader_fxo_precise_7163)).xyz;
                precise float4 fxo_shader_fxo_precise_7424 = mad(asfloat(r3.xxxx), asfloat(r3.yyyy), (-float4(g_fogParams.m_scatterStartEnabled.x, g_fogParams.m_scatterStartEnabled.y, g_fogParams.m_scatterStartEnabled.z, g_fogParams.m_scatterStartEnabled.w).xxxx));
                r1.z = asuint((fxo_shader_fxo_precise_7424)).z;
                r1.z = asuint((max(asfloat(r1.zzzz), (0.0f).xxxx))).z;
                precise float4 fxo_shader_fxo_precise_7769 = asfloat(r1.zzzz) * asfloat(r2.xxxx);
                r1.z = asuint((fxo_shader_fxo_precise_7769)).z;
                r1.z = asuint((exp2((-asfloat(r1.zzzz))))).z;
                r1.z = asuint((min(asfloat(r1.zzzz), (1.0f).xxxx))).z;
                precise float4 fxo_shader_fxo_precise_7996 = (-asfloat(r1.zzzz)) + (1.0f).xxxx;
                r1.z = asuint((fxo_shader_fxo_precise_7996)).z;
                precise float4 fxo_shader_fxo_precise_8112 = (-asfloat(r1.zzzz)) + (1.0f).xxxx;
                r2.x = asuint((fxo_shader_fxo_precise_8112)).x;
                precise float4 fxo_shader_fxo_precise_8228 = mad(asfloat(r0.wwww), asfloat(r2.xxxx), asfloat(r1.zzzz));
                r1.z = asuint((fxo_shader_fxo_precise_8228)).z;
                precise float4 fxo_shader_fxo_precise_8368 = asfloat(r1.zzzz) * asfloat(r4.xxyz);
                r3.yzw = asuint((fxo_shader_fxo_precise_8368)).yzw;
                r1.z = asuint((exp2((-asfloat(r2.yyyy))))).z;
                r1.z = asuint((min(asfloat(r1.zzzz), (1.0f).xxxx))).z;
                precise float4 fxo_shader_fxo_precise_8599 = (-asfloat(r1.zzzz)) + (1.0f).xxxx;
                r1.z = asuint((fxo_shader_fxo_precise_8599)).z;
                precise float4 fxo_shader_fxo_precise_8715 = (-asfloat(r1.zzzz)) + (1.0f).xxxx;
                r2.x = asuint((fxo_shader_fxo_precise_8715)).x;
                precise float4 fxo_shader_fxo_precise_8831 = mad(asfloat(r0.wwww), asfloat(r2.xxxx), asfloat(r1.zzzz));
                r0.w = asuint((fxo_shader_fxo_precise_8831)).w;
                precise float4 fxo_shader_fxo_precise_8971 = mad(float4(g_fogParams.m_colorEdgeFog.x, g_fogParams.m_colorEdgeFog.y, g_fogParams.m_colorEdgeFog.z, g_fogParams.m_colorEdgeFog.w).xyzx, asfloat(r0.wwww), asfloat(r3.yzwy));
                r2.xyz = asuint((fxo_shader_fxo_precise_8971)).xyz;
                precise float4 fxo_shader_fxo_precise_9230 = asfloat(r2.xyzx) * float4(g_fogParams.m_scatterStartEnabled.x, g_fogParams.m_scatterStartEnabled.y, g_fogParams.m_scatterStartEnabled.z, g_fogParams.m_scatterStartEnabled.w).yyyy;
                r4.xyz = asuint((fxo_shader_fxo_precise_9230)).xyz;
                precise float4 fxo_shader_fxo_precise_9495 = mad((-asfloat(r0.wwww)), float4(g_fogParams.m_scatterStartEnabled.x, g_fogParams.m_scatterStartEnabled.y, g_fogParams.m_scatterStartEnabled.z, g_fogParams.m_scatterStartEnabled.w).yyyy, (1.0f).xxxx);
                r4.w = asuint((fxo_shader_fxo_precise_9495)).w;
            }
        }
    }
    if (asuint((float4(g_volumetricFogParams.fogStart, g_volumetricFogParams.fogDistance, asfloat(g_volumetricFogParams.fogTextureDepth), asfloat(g_volumetricFogParams.fogEnabled)).wwww).x) != 0u) {
        if (fxo_selection2 == true) {
            if (fxo_selection1 == true) {
                if (fxo_selection0 == true) {
                    r0.w = asuint((sqrt(asfloat(r1.yyyy)))).w;
                    precise float4 fxo_shader_fxo_precise_14447 = asfloat(r0.wwww) / float4(g_volumetricFogParams.fogStart, g_volumetricFogParams.fogDistance, asfloat(g_volumetricFogParams.fogTextureDepth), asfloat(g_volumetricFogParams.fogEnabled)).yyyy;
                    r0.w = asuint((fxo_shader_fxo_precise_14447)).w;
                    precise float4 fxo_shader_fxo_precise_14728 = asfloat(r0.yyyy) * float4(g_jitteredViewProjMat[1][0], g_jitteredViewProjMat[1][1], g_jitteredViewProjMat[1][2], g_jitteredViewProjMat[1][3]).xywx;
                    r1.xyz = asuint((fxo_shader_fxo_precise_14728)).xyz;
                    precise float4 fxo_shader_fxo_precise_14971 = mad(asfloat(r0.xxxx), float4(g_jitteredViewProjMat[0][0], g_jitteredViewProjMat[0][1], g_jitteredViewProjMat[0][2], g_jitteredViewProjMat[0][3]).xywx, asfloat(r1.xyzx));
                    r1.xyz = asuint((fxo_shader_fxo_precise_14971)).xyz;
                    precise float4 fxo_shader_fxo_precise_15236 = mad(asfloat(r0.zzzz), float4(g_jitteredViewProjMat[2][0], g_jitteredViewProjMat[2][1], g_jitteredViewProjMat[2][2], g_jitteredViewProjMat[2][3]).xywx, asfloat(r1.xyzx));
                    r1.xyz = asuint((fxo_shader_fxo_precise_15236)).xyz;
                    precise float4 fxo_shader_fxo_precise_15501 = asfloat(r1.xyzx) + float4(g_jitteredViewProjMat[3][0], g_jitteredViewProjMat[3][1], g_jitteredViewProjMat[3][2], g_jitteredViewProjMat[3][3]).xywx;
                    r1.xyz = asuint((fxo_shader_fxo_precise_15501)).xyz;
                    precise float4 fxo_shader_fxo_precise_15744 = asfloat(r1.xyxx) / asfloat(r1.zzzz);
                    r1.xy = asuint((fxo_shader_fxo_precise_15744)).xy;
                    precise float4 fxo_shader_fxo_precise_15874 = saturate(mad(asfloat(r1.xyxx), float4(0.5f, -0.5f, 0.0f, 0.0f), float4(0.5f, 0.5f, 0.0f, 0.0f)));
                    r1.xy = asuint((fxo_shader_fxo_precise_15874)).xy;
                    r2.z = asuint((float4(asuint(float4(g_volumetricFogParams.fogStart, g_volumetricFogParams.fogDistance, asfloat(g_volumetricFogParams.fogTextureDepth), asfloat(g_volumetricFogParams.fogEnabled)).zzzz)))).z;
                    precise float4 fxo_shader_fxo_precise_16278 = asfloat(r0.wwww) * asfloat(r2.zzzz);
                    r0.w = asuint((fxo_shader_fxo_precise_16278)).w;
                    precise float4 fxo_shader_fxo_precise_16406 = asfloat(r0.wwww) / float4(g_volumetricFogParams.curveCConst, g_volumetricFogParams.curvePConst, 0.0f, 0.0f).xxxx;
                    r0.w = asuint((fxo_shader_fxo_precise_16406)).w;
                    precise float4 fxo_shader_fxo_precise_16611 = asfloat(r0.wwww) + (1.0f).xxxx;
                    r0.w = asuint((fxo_shader_fxo_precise_16611)).w;
                }
                else {
                    r0.w = asuint((sqrt(asfloat(r1.yyyy)))).w;
                    precise float4 fxo_shader_fxo_precise_12970 = asfloat(r0.wwww) / float4(g_volumetricFogParams.fogStart, g_volumetricFogParams.fogDistance, asfloat(g_volumetricFogParams.fogTextureDepth), asfloat(g_volumetricFogParams.fogEnabled)).yyyy;
                    r0.w = asuint((fxo_shader_fxo_precise_12970)).w;
                    precise float4 fxo_shader_fxo_precise_13251 = asfloat(r0.yyyy) * float4(g_jitteredViewProjMat[1][0], g_jitteredViewProjMat[1][1], g_jitteredViewProjMat[1][2], g_jitteredViewProjMat[1][3]).xywx;
                    r1.xyz = asuint((fxo_shader_fxo_precise_13251)).xyz;
                    precise float4 fxo_shader_fxo_precise_13494 = mad(asfloat(r0.xxxx), float4(g_jitteredViewProjMat[0][0], g_jitteredViewProjMat[0][1], g_jitteredViewProjMat[0][2], g_jitteredViewProjMat[0][3]).xywx, asfloat(r1.xyzx));
                    r1.xyz = asuint((fxo_shader_fxo_precise_13494)).xyz;
                    precise float4 fxo_shader_fxo_precise_13759 = mad(asfloat(r0.zzzz), float4(g_jitteredViewProjMat[2][0], g_jitteredViewProjMat[2][1], g_jitteredViewProjMat[2][2], g_jitteredViewProjMat[2][3]).xywx, asfloat(r1.xyzx));
                    r1.xyz = asuint((fxo_shader_fxo_precise_13759)).xyz;
                    precise float4 fxo_shader_fxo_precise_14024 = asfloat(r1.xyzx) + float4(g_jitteredViewProjMat[3][0], g_jitteredViewProjMat[3][1], g_jitteredViewProjMat[3][2], g_jitteredViewProjMat[3][3]).xywx;
                    r1.xyz = asuint((fxo_shader_fxo_precise_14024)).xyz;
                    precise float4 fxo_shader_fxo_precise_14267 = asfloat(r1.xyxx) / asfloat(r1.zzzz);
                    r1.xy = asuint((fxo_shader_fxo_precise_14267)).xy;
                    precise float4 fxo_shader_fxo_precise_14397 = saturate(mad(asfloat(r1.xyxx), float4(0.5f, -0.5f, 0.0f, 0.0f), float4(0.5f, 0.5f, 0.0f, 0.0f)));
                    r1.xy = asuint((fxo_shader_fxo_precise_14397)).xy;
                    r2.z = asuint((float4(asuint(float4(g_volumetricFogParams.fogStart, g_volumetricFogParams.fogDistance, asfloat(g_volumetricFogParams.fogTextureDepth), asfloat(g_volumetricFogParams.fogEnabled)).zzzz)))).z;
                    precise float4 fxo_shader_fxo_precise_14801 = asfloat(r0.wwww) * asfloat(r2.zzzz);
                    r0.w = asuint((fxo_shader_fxo_precise_14801)).w;
                    precise float4 fxo_shader_fxo_precise_14929 = asfloat(r0.wwww) / float4(g_volumetricFogParams.curveCConst, g_volumetricFogParams.curvePConst, 0.0f, 0.0f).xxxx;
                    r0.w = asuint((fxo_shader_fxo_precise_14929)).w;
                    precise float4 fxo_shader_fxo_precise_15134 = asfloat(r0.wwww) + (1.0f).xxxx;
                    r0.w = asuint((fxo_shader_fxo_precise_15134)).w;
                }
            }
            else {
                if (fxo_selection0 == true) {
                    r0.w = asuint((sqrt(asfloat(r1.yyyy)))).w;
                    precise float4 fxo_shader_fxo_precise_12950 = asfloat(r0.wwww) / float4(g_volumetricFogParams.fogStart, g_volumetricFogParams.fogDistance, asfloat(g_volumetricFogParams.fogTextureDepth), asfloat(g_volumetricFogParams.fogEnabled)).yyyy;
                    r0.w = asuint((fxo_shader_fxo_precise_12950)).w;
                    precise float4 fxo_shader_fxo_precise_13231 = asfloat(r0.yyyy) * float4(g_jitteredViewProjMat[1][0], g_jitteredViewProjMat[1][1], g_jitteredViewProjMat[1][2], g_jitteredViewProjMat[1][3]).xywx;
                    r1.xyz = asuint((fxo_shader_fxo_precise_13231)).xyz;
                    precise float4 fxo_shader_fxo_precise_13474 = mad(asfloat(r0.xxxx), float4(g_jitteredViewProjMat[0][0], g_jitteredViewProjMat[0][1], g_jitteredViewProjMat[0][2], g_jitteredViewProjMat[0][3]).xywx, asfloat(r1.xyzx));
                    r1.xyz = asuint((fxo_shader_fxo_precise_13474)).xyz;
                    precise float4 fxo_shader_fxo_precise_13739 = mad(asfloat(r0.zzzz), float4(g_jitteredViewProjMat[2][0], g_jitteredViewProjMat[2][1], g_jitteredViewProjMat[2][2], g_jitteredViewProjMat[2][3]).xywx, asfloat(r1.xyzx));
                    r1.xyz = asuint((fxo_shader_fxo_precise_13739)).xyz;
                    precise float4 fxo_shader_fxo_precise_14004 = asfloat(r1.xyzx) + float4(g_jitteredViewProjMat[3][0], g_jitteredViewProjMat[3][1], g_jitteredViewProjMat[3][2], g_jitteredViewProjMat[3][3]).xywx;
                    r1.xyz = asuint((fxo_shader_fxo_precise_14004)).xyz;
                    precise float4 fxo_shader_fxo_precise_14247 = asfloat(r1.xyxx) / asfloat(r1.zzzz);
                    r1.xy = asuint((fxo_shader_fxo_precise_14247)).xy;
                    precise float4 fxo_shader_fxo_precise_14377 = saturate(mad(asfloat(r1.xyxx), float4(0.5f, -0.5f, 0.0f, 0.0f), float4(0.5f, 0.5f, 0.0f, 0.0f)));
                    r1.xy = asuint((fxo_shader_fxo_precise_14377)).xy;
                    r2.z = asuint((float4(asuint(float4(g_volumetricFogParams.fogStart, g_volumetricFogParams.fogDistance, asfloat(g_volumetricFogParams.fogTextureDepth), asfloat(g_volumetricFogParams.fogEnabled)).zzzz)))).z;
                    precise float4 fxo_shader_fxo_precise_14781 = asfloat(r0.wwww) * asfloat(r2.zzzz);
                    r0.w = asuint((fxo_shader_fxo_precise_14781)).w;
                    precise float4 fxo_shader_fxo_precise_14909 = asfloat(r0.wwww) / float4(g_volumetricFogParams.curveCConst, g_volumetricFogParams.curvePConst, 0.0f, 0.0f).xxxx;
                    r0.w = asuint((fxo_shader_fxo_precise_14909)).w;
                    precise float4 fxo_shader_fxo_precise_15114 = asfloat(r0.wwww) + (1.0f).xxxx;
                    r0.w = asuint((fxo_shader_fxo_precise_15114)).w;
                }
                else {
                    r0.w = asuint((sqrt(asfloat(r3.xxxx)))).w;
                    precise float4 fxo_shader_fxo_precise_10140 = asfloat(r0.wwww) / float4(g_volumetricFogParams.fogStart, g_volumetricFogParams.fogDistance, asfloat(g_volumetricFogParams.fogTextureDepth), asfloat(g_volumetricFogParams.fogEnabled)).yyyy;
                    r0.w = asuint((fxo_shader_fxo_precise_10140)).w;
                    precise float4 fxo_shader_fxo_precise_10421 = asfloat(r0.yyyy) * float4(g_jitteredViewProjMat[1][0], g_jitteredViewProjMat[1][1], g_jitteredViewProjMat[1][2], g_jitteredViewProjMat[1][3]).xywx;
                    r2.xyz = asuint((fxo_shader_fxo_precise_10421)).xyz;
                    precise float4 fxo_shader_fxo_precise_10664 = mad(asfloat(r0.xxxx), float4(g_jitteredViewProjMat[0][0], g_jitteredViewProjMat[0][1], g_jitteredViewProjMat[0][2], g_jitteredViewProjMat[0][3]).xywx, asfloat(r2.xyzx));
                    r2.xyz = asuint((fxo_shader_fxo_precise_10664)).xyz;
                    precise float4 fxo_shader_fxo_precise_10929 = mad(asfloat(r0.zzzz), float4(g_jitteredViewProjMat[2][0], g_jitteredViewProjMat[2][1], g_jitteredViewProjMat[2][2], g_jitteredViewProjMat[2][3]).xywx, asfloat(r2.xyzx));
                    r2.xyz = asuint((fxo_shader_fxo_precise_10929)).xyz;
                    precise float4 fxo_shader_fxo_precise_11194 = asfloat(r2.xyzx) + float4(g_jitteredViewProjMat[3][0], g_jitteredViewProjMat[3][1], g_jitteredViewProjMat[3][2], g_jitteredViewProjMat[3][3]).xywx;
                    r2.xyz = asuint((fxo_shader_fxo_precise_11194)).xyz;
                    precise float4 fxo_shader_fxo_precise_11437 = asfloat(r2.xyxx) / asfloat(r2.zzzz);
                    r2.xy = asuint((fxo_shader_fxo_precise_11437)).xy;
                    precise float4 fxo_shader_fxo_precise_11567 = saturate(mad(asfloat(r2.xyxx), float4(0.5f, -0.5f, 0.0f, 0.0f), float4(0.5f, 0.5f, 0.0f, 0.0f)));
                    r2.xy = asuint((fxo_shader_fxo_precise_11567)).xy;
                    r1.z = asuint((float4(asuint(float4(g_volumetricFogParams.fogStart, g_volumetricFogParams.fogDistance, asfloat(g_volumetricFogParams.fogTextureDepth), asfloat(g_volumetricFogParams.fogEnabled)).zzzz)))).z;
                    precise float4 fxo_shader_fxo_precise_11971 = asfloat(r0.wwww) * asfloat(r1.zzzz);
                    r0.w = asuint((fxo_shader_fxo_precise_11971)).w;
                    precise float4 fxo_shader_fxo_precise_12099 = asfloat(r0.wwww) / float4(g_volumetricFogParams.curveCConst, g_volumetricFogParams.curvePConst, 0.0f, 0.0f).xxxx;
                    r0.w = asuint((fxo_shader_fxo_precise_12099)).w;
                    precise float4 fxo_shader_fxo_precise_12304 = asfloat(r0.wwww) + (1.0f).xxxx;
                    r0.w = asuint((fxo_shader_fxo_precise_12304)).w;
                }
            }
        }
        else {
            if (fxo_selection1 == true) {
                if (fxo_selection0 == true) {
                    r0.w = asuint((sqrt(asfloat(r1.yyyy)))).w;
                    precise float4 fxo_shader_fxo_precise_14333 = asfloat(r0.wwww) / float4(g_volumetricFogParams.fogStart, g_volumetricFogParams.fogDistance, asfloat(g_volumetricFogParams.fogTextureDepth), asfloat(g_volumetricFogParams.fogEnabled)).yyyy;
                    r0.w = asuint((fxo_shader_fxo_precise_14333)).w;
                    precise float4 fxo_shader_fxo_precise_14614 = asfloat(r0.yyyy) * float4(g_jitteredViewProjMat[1][0], g_jitteredViewProjMat[1][1], g_jitteredViewProjMat[1][2], g_jitteredViewProjMat[1][3]).xywx;
                    r1.xyz = asuint((fxo_shader_fxo_precise_14614)).xyz;
                    precise float4 fxo_shader_fxo_precise_14857 = mad(asfloat(r0.xxxx), float4(g_jitteredViewProjMat[0][0], g_jitteredViewProjMat[0][1], g_jitteredViewProjMat[0][2], g_jitteredViewProjMat[0][3]).xywx, asfloat(r1.xyzx));
                    r1.xyz = asuint((fxo_shader_fxo_precise_14857)).xyz;
                    precise float4 fxo_shader_fxo_precise_15122 = mad(asfloat(r0.zzzz), float4(g_jitteredViewProjMat[2][0], g_jitteredViewProjMat[2][1], g_jitteredViewProjMat[2][2], g_jitteredViewProjMat[2][3]).xywx, asfloat(r1.xyzx));
                    r1.xyz = asuint((fxo_shader_fxo_precise_15122)).xyz;
                    precise float4 fxo_shader_fxo_precise_15387 = asfloat(r1.xyzx) + float4(g_jitteredViewProjMat[3][0], g_jitteredViewProjMat[3][1], g_jitteredViewProjMat[3][2], g_jitteredViewProjMat[3][3]).xywx;
                    r1.xyz = asuint((fxo_shader_fxo_precise_15387)).xyz;
                    precise float4 fxo_shader_fxo_precise_15630 = asfloat(r1.xyxx) / asfloat(r1.zzzz);
                    r1.xy = asuint((fxo_shader_fxo_precise_15630)).xy;
                    precise float4 fxo_shader_fxo_precise_15760 = saturate(mad(asfloat(r1.xyxx), float4(0.5f, -0.5f, 0.0f, 0.0f), float4(0.5f, 0.5f, 0.0f, 0.0f)));
                    r1.xy = asuint((fxo_shader_fxo_precise_15760)).xy;
                    r2.z = asuint((float4(asuint(float4(g_volumetricFogParams.fogStart, g_volumetricFogParams.fogDistance, asfloat(g_volumetricFogParams.fogTextureDepth), asfloat(g_volumetricFogParams.fogEnabled)).zzzz)))).z;
                    precise float4 fxo_shader_fxo_precise_16164 = asfloat(r0.wwww) * asfloat(r2.zzzz);
                    r0.w = asuint((fxo_shader_fxo_precise_16164)).w;
                    precise float4 fxo_shader_fxo_precise_16292 = asfloat(r0.wwww) / float4(g_volumetricFogParams.curveCConst, g_volumetricFogParams.curvePConst, 0.0f, 0.0f).xxxx;
                    r0.w = asuint((fxo_shader_fxo_precise_16292)).w;
                    precise float4 fxo_shader_fxo_precise_16497 = asfloat(r0.wwww) + (1.0f).xxxx;
                    r0.w = asuint((fxo_shader_fxo_precise_16497)).w;
                }
                else {
                    r0.w = asuint((sqrt(asfloat(r1.yyyy)))).w;
                    precise float4 fxo_shader_fxo_precise_12854 = asfloat(r0.wwww) / float4(g_volumetricFogParams.fogStart, g_volumetricFogParams.fogDistance, asfloat(g_volumetricFogParams.fogTextureDepth), asfloat(g_volumetricFogParams.fogEnabled)).yyyy;
                    r0.w = asuint((fxo_shader_fxo_precise_12854)).w;
                    precise float4 fxo_shader_fxo_precise_13135 = asfloat(r0.yyyy) * float4(g_jitteredViewProjMat[1][0], g_jitteredViewProjMat[1][1], g_jitteredViewProjMat[1][2], g_jitteredViewProjMat[1][3]).xywx;
                    r1.xyz = asuint((fxo_shader_fxo_precise_13135)).xyz;
                    precise float4 fxo_shader_fxo_precise_13378 = mad(asfloat(r0.xxxx), float4(g_jitteredViewProjMat[0][0], g_jitteredViewProjMat[0][1], g_jitteredViewProjMat[0][2], g_jitteredViewProjMat[0][3]).xywx, asfloat(r1.xyzx));
                    r1.xyz = asuint((fxo_shader_fxo_precise_13378)).xyz;
                    precise float4 fxo_shader_fxo_precise_13643 = mad(asfloat(r0.zzzz), float4(g_jitteredViewProjMat[2][0], g_jitteredViewProjMat[2][1], g_jitteredViewProjMat[2][2], g_jitteredViewProjMat[2][3]).xywx, asfloat(r1.xyzx));
                    r1.xyz = asuint((fxo_shader_fxo_precise_13643)).xyz;
                    precise float4 fxo_shader_fxo_precise_13908 = asfloat(r1.xyzx) + float4(g_jitteredViewProjMat[3][0], g_jitteredViewProjMat[3][1], g_jitteredViewProjMat[3][2], g_jitteredViewProjMat[3][3]).xywx;
                    r1.xyz = asuint((fxo_shader_fxo_precise_13908)).xyz;
                    precise float4 fxo_shader_fxo_precise_14151 = asfloat(r1.xyxx) / asfloat(r1.zzzz);
                    r1.xy = asuint((fxo_shader_fxo_precise_14151)).xy;
                    precise float4 fxo_shader_fxo_precise_14281 = saturate(mad(asfloat(r1.xyxx), float4(0.5f, -0.5f, 0.0f, 0.0f), float4(0.5f, 0.5f, 0.0f, 0.0f)));
                    r1.xy = asuint((fxo_shader_fxo_precise_14281)).xy;
                    r2.z = asuint((float4(asuint(float4(g_volumetricFogParams.fogStart, g_volumetricFogParams.fogDistance, asfloat(g_volumetricFogParams.fogTextureDepth), asfloat(g_volumetricFogParams.fogEnabled)).zzzz)))).z;
                    precise float4 fxo_shader_fxo_precise_14685 = asfloat(r0.wwww) * asfloat(r2.zzzz);
                    r0.w = asuint((fxo_shader_fxo_precise_14685)).w;
                    precise float4 fxo_shader_fxo_precise_14813 = asfloat(r0.wwww) / float4(g_volumetricFogParams.curveCConst, g_volumetricFogParams.curvePConst, 0.0f, 0.0f).xxxx;
                    r0.w = asuint((fxo_shader_fxo_precise_14813)).w;
                    precise float4 fxo_shader_fxo_precise_15018 = asfloat(r0.wwww) + (1.0f).xxxx;
                    r0.w = asuint((fxo_shader_fxo_precise_15018)).w;
                }
            }
            else {
                if (fxo_selection0 == true) {
                    r0.w = asuint((sqrt(asfloat(r1.yyyy)))).w;
                    precise float4 fxo_shader_fxo_precise_12834 = asfloat(r0.wwww) / float4(g_volumetricFogParams.fogStart, g_volumetricFogParams.fogDistance, asfloat(g_volumetricFogParams.fogTextureDepth), asfloat(g_volumetricFogParams.fogEnabled)).yyyy;
                    r0.w = asuint((fxo_shader_fxo_precise_12834)).w;
                    precise float4 fxo_shader_fxo_precise_13115 = asfloat(r0.yyyy) * float4(g_jitteredViewProjMat[1][0], g_jitteredViewProjMat[1][1], g_jitteredViewProjMat[1][2], g_jitteredViewProjMat[1][3]).xywx;
                    r1.xyz = asuint((fxo_shader_fxo_precise_13115)).xyz;
                    precise float4 fxo_shader_fxo_precise_13358 = mad(asfloat(r0.xxxx), float4(g_jitteredViewProjMat[0][0], g_jitteredViewProjMat[0][1], g_jitteredViewProjMat[0][2], g_jitteredViewProjMat[0][3]).xywx, asfloat(r1.xyzx));
                    r1.xyz = asuint((fxo_shader_fxo_precise_13358)).xyz;
                    precise float4 fxo_shader_fxo_precise_13623 = mad(asfloat(r0.zzzz), float4(g_jitteredViewProjMat[2][0], g_jitteredViewProjMat[2][1], g_jitteredViewProjMat[2][2], g_jitteredViewProjMat[2][3]).xywx, asfloat(r1.xyzx));
                    r1.xyz = asuint((fxo_shader_fxo_precise_13623)).xyz;
                    precise float4 fxo_shader_fxo_precise_13888 = asfloat(r1.xyzx) + float4(g_jitteredViewProjMat[3][0], g_jitteredViewProjMat[3][1], g_jitteredViewProjMat[3][2], g_jitteredViewProjMat[3][3]).xywx;
                    r1.xyz = asuint((fxo_shader_fxo_precise_13888)).xyz;
                    precise float4 fxo_shader_fxo_precise_14131 = asfloat(r1.xyxx) / asfloat(r1.zzzz);
                    r1.xy = asuint((fxo_shader_fxo_precise_14131)).xy;
                    precise float4 fxo_shader_fxo_precise_14261 = saturate(mad(asfloat(r1.xyxx), float4(0.5f, -0.5f, 0.0f, 0.0f), float4(0.5f, 0.5f, 0.0f, 0.0f)));
                    r1.xy = asuint((fxo_shader_fxo_precise_14261)).xy;
                    r2.z = asuint((float4(asuint(float4(g_volumetricFogParams.fogStart, g_volumetricFogParams.fogDistance, asfloat(g_volumetricFogParams.fogTextureDepth), asfloat(g_volumetricFogParams.fogEnabled)).zzzz)))).z;
                    precise float4 fxo_shader_fxo_precise_14665 = asfloat(r0.wwww) * asfloat(r2.zzzz);
                    r0.w = asuint((fxo_shader_fxo_precise_14665)).w;
                    precise float4 fxo_shader_fxo_precise_14793 = asfloat(r0.wwww) / float4(g_volumetricFogParams.curveCConst, g_volumetricFogParams.curvePConst, 0.0f, 0.0f).xxxx;
                    r0.w = asuint((fxo_shader_fxo_precise_14793)).w;
                    precise float4 fxo_shader_fxo_precise_14998 = asfloat(r0.wwww) + (1.0f).xxxx;
                    r0.w = asuint((fxo_shader_fxo_precise_14998)).w;
                }
                else {
                    r0.w = asuint((sqrt(asfloat(r3.xxxx)))).w;
                    precise float4 fxo_shader_fxo_precise_10026 = asfloat(r0.wwww) / float4(g_volumetricFogParams.fogStart, g_volumetricFogParams.fogDistance, asfloat(g_volumetricFogParams.fogTextureDepth), asfloat(g_volumetricFogParams.fogEnabled)).yyyy;
                    r0.w = asuint((fxo_shader_fxo_precise_10026)).w;
                    precise float4 fxo_shader_fxo_precise_10307 = asfloat(r0.yyyy) * float4(g_jitteredViewProjMat[1][0], g_jitteredViewProjMat[1][1], g_jitteredViewProjMat[1][2], g_jitteredViewProjMat[1][3]).xywx;
                    r2.xyz = asuint((fxo_shader_fxo_precise_10307)).xyz;
                    precise float4 fxo_shader_fxo_precise_10550 = mad(asfloat(r0.xxxx), float4(g_jitteredViewProjMat[0][0], g_jitteredViewProjMat[0][1], g_jitteredViewProjMat[0][2], g_jitteredViewProjMat[0][3]).xywx, asfloat(r2.xyzx));
                    r2.xyz = asuint((fxo_shader_fxo_precise_10550)).xyz;
                    precise float4 fxo_shader_fxo_precise_10815 = mad(asfloat(r0.zzzz), float4(g_jitteredViewProjMat[2][0], g_jitteredViewProjMat[2][1], g_jitteredViewProjMat[2][2], g_jitteredViewProjMat[2][3]).xywx, asfloat(r2.xyzx));
                    r2.xyz = asuint((fxo_shader_fxo_precise_10815)).xyz;
                    precise float4 fxo_shader_fxo_precise_11080 = asfloat(r2.xyzx) + float4(g_jitteredViewProjMat[3][0], g_jitteredViewProjMat[3][1], g_jitteredViewProjMat[3][2], g_jitteredViewProjMat[3][3]).xywx;
                    r2.xyz = asuint((fxo_shader_fxo_precise_11080)).xyz;
                    precise float4 fxo_shader_fxo_precise_11323 = asfloat(r2.xyxx) / asfloat(r2.zzzz);
                    r2.xy = asuint((fxo_shader_fxo_precise_11323)).xy;
                    precise float4 fxo_shader_fxo_precise_11453 = saturate(mad(asfloat(r2.xyxx), float4(0.5f, -0.5f, 0.0f, 0.0f), float4(0.5f, 0.5f, 0.0f, 0.0f)));
                    r2.xy = asuint((fxo_shader_fxo_precise_11453)).xy;
                    r1.z = asuint((float4(asuint(float4(g_volumetricFogParams.fogStart, g_volumetricFogParams.fogDistance, asfloat(g_volumetricFogParams.fogTextureDepth), asfloat(g_volumetricFogParams.fogEnabled)).zzzz)))).z;
                    precise float4 fxo_shader_fxo_precise_11857 = asfloat(r0.wwww) * asfloat(r1.zzzz);
                    r0.w = asuint((fxo_shader_fxo_precise_11857)).w;
                    precise float4 fxo_shader_fxo_precise_11985 = asfloat(r0.wwww) / float4(g_volumetricFogParams.curveCConst, g_volumetricFogParams.curvePConst, 0.0f, 0.0f).xxxx;
                    r0.w = asuint((fxo_shader_fxo_precise_11985)).w;
                    precise float4 fxo_shader_fxo_precise_12190 = asfloat(r0.wwww) + (1.0f).xxxx;
                    r0.w = asuint((fxo_shader_fxo_precise_12190)).w;
                }
            }
        }
        r0.w = asuint((log2(asfloat(r0.wwww)))).w;
        if (fxo_selection2 == true) {
            if (fxo_selection1 == true) {
                if (fxo_selection0 == true) {
                    precise float4 fxo_shader_fxo_precise_16785 = asfloat(r0.wwww) * float4(g_volumetricFogParams.curveCConst, g_volumetricFogParams.curvePConst, 0.0f, 0.0f).yyyy;
                    r0.w = asuint((fxo_shader_fxo_precise_16785)).w;
                    precise float4 fxo_shader_fxo_precise_16990 = asfloat(r0.wwww) * (1.0000002f).xxxx;
                    r0.w = asuint((fxo_shader_fxo_precise_16990)).w;
                    precise float4 fxo_shader_fxo_precise_17113 = saturate(asfloat(r0.wwww) / asfloat(r2.zzzz));
                    r1.z = asuint((fxo_shader_fxo_precise_17113)).z;
                    r4.xyzw = asuint((g_volumetricFogTexture.SampleLevel(SS_FILTER_LINEAR_ADDRESS_CLAMP_shared, asfloat(r1.xyzx).xyz, (0.0f).xxxx.x).xyzw)).xyzw;
                    precise float4 fxo_shader_fxo_precise_17401 = mad(asfloat(r3.xyzx), asfloat(r4.wwww), asfloat(r4.xyzx));
                    r3.xyz = asuint((fxo_shader_fxo_precise_17401)).xyz;
                    precise float4 fxo_shader_fxo_precise_17555 = asfloat(r3.wwww) * asfloat(r4.wwww);
                    r3.w = asuint((fxo_shader_fxo_precise_17555)).w;
                }
                else {
                    precise float4 fxo_shader_fxo_precise_15308 = asfloat(r0.wwww) * float4(g_volumetricFogParams.curveCConst, g_volumetricFogParams.curvePConst, 0.0f, 0.0f).yyyy;
                    r0.w = asuint((fxo_shader_fxo_precise_15308)).w;
                    precise float4 fxo_shader_fxo_precise_15513 = asfloat(r0.wwww) * (1.0000002f).xxxx;
                    r0.w = asuint((fxo_shader_fxo_precise_15513)).w;
                    precise float4 fxo_shader_fxo_precise_15636 = saturate(asfloat(r0.wwww) / asfloat(r2.zzzz));
                    r1.z = asuint((fxo_shader_fxo_precise_15636)).z;
                    r4.xyzw = asuint((g_volumetricFogTexture.SampleLevel(SS_FILTER_LINEAR_ADDRESS_CLAMP_shared, asfloat(r1.xyzx).xyz, (0.0f).xxxx.x).xyzw)).xyzw;
                    precise float4 fxo_shader_fxo_precise_15924 = mad(asfloat(r3.xyzx), asfloat(r4.wwww), asfloat(r4.xyzx));
                    r3.xyz = asuint((fxo_shader_fxo_precise_15924)).xyz;
                    precise float4 fxo_shader_fxo_precise_16078 = asfloat(r3.wwww) * asfloat(r4.wwww);
                    r3.w = asuint((fxo_shader_fxo_precise_16078)).w;
                }
            }
            else {
                if (fxo_selection0 == true) {
                    precise float4 fxo_shader_fxo_precise_15288 = asfloat(r0.wwww) * float4(g_volumetricFogParams.curveCConst, g_volumetricFogParams.curvePConst, 0.0f, 0.0f).yyyy;
                    r0.w = asuint((fxo_shader_fxo_precise_15288)).w;
                    precise float4 fxo_shader_fxo_precise_15493 = asfloat(r0.wwww) * (1.0000002f).xxxx;
                    r0.w = asuint((fxo_shader_fxo_precise_15493)).w;
                    precise float4 fxo_shader_fxo_precise_15616 = saturate(asfloat(r0.wwww) / asfloat(r2.zzzz));
                    r1.z = asuint((fxo_shader_fxo_precise_15616)).z;
                    r4.xyzw = asuint((g_volumetricFogTexture.SampleLevel(SS_FILTER_LINEAR_ADDRESS_CLAMP_shared, asfloat(r1.xyzx).xyz, (0.0f).xxxx.x).xyzw)).xyzw;
                    precise float4 fxo_shader_fxo_precise_15904 = mad(asfloat(r3.xyzx), asfloat(r4.wwww), asfloat(r4.xyzx));
                    r3.xyz = asuint((fxo_shader_fxo_precise_15904)).xyz;
                    precise float4 fxo_shader_fxo_precise_16058 = asfloat(r3.wwww) * asfloat(r4.wwww);
                    r3.w = asuint((fxo_shader_fxo_precise_16058)).w;
                }
                else {
                    precise float4 fxo_shader_fxo_precise_12478 = asfloat(r0.wwww) * float4(g_volumetricFogParams.curveCConst, g_volumetricFogParams.curvePConst, 0.0f, 0.0f).yyyy;
                    r0.w = asuint((fxo_shader_fxo_precise_12478)).w;
                    precise float4 fxo_shader_fxo_precise_12683 = asfloat(r0.wwww) * (1.0000002f).xxxx;
                    r0.w = asuint((fxo_shader_fxo_precise_12683)).w;
                    precise float4 fxo_shader_fxo_precise_12806 = saturate(asfloat(r0.wwww) / asfloat(r1.zzzz));
                    r2.z = asuint((fxo_shader_fxo_precise_12806)).z;
                    r3.xyzw = asuint((g_volumetricFogTexture.SampleLevel(SS_FILTER_LINEAR_ADDRESS_CLAMP_shared, asfloat(r2.xyzx).xyz, (0.0f).xxxx.x).xyzw)).xyzw;
                    precise float4 fxo_shader_fxo_precise_13094 = mad(asfloat(r4.xyzx), asfloat(r3.wwww), asfloat(r3.xyzx));
                    r4.xyz = asuint((fxo_shader_fxo_precise_13094)).xyz;
                    precise float4 fxo_shader_fxo_precise_13248 = asfloat(r3.wwww) * asfloat(r4.wwww);
                    r4.w = asuint((fxo_shader_fxo_precise_13248)).w;
                }
            }
        }
        else {
            if (fxo_selection1 == true) {
                if (fxo_selection0 == true) {
                    precise float4 fxo_shader_fxo_precise_16671 = asfloat(r0.wwww) * float4(g_volumetricFogParams.curveCConst, g_volumetricFogParams.curvePConst, 0.0f, 0.0f).yyyy;
                    r0.w = asuint((fxo_shader_fxo_precise_16671)).w;
                    precise float4 fxo_shader_fxo_precise_16876 = asfloat(r0.wwww) * (1.0000002f).xxxx;
                    r0.w = asuint((fxo_shader_fxo_precise_16876)).w;
                    precise float4 fxo_shader_fxo_precise_16999 = saturate(asfloat(r0.wwww) / asfloat(r2.zzzz));
                    r1.z = asuint((fxo_shader_fxo_precise_16999)).z;
                    r4.xyzw = asuint((g_volumetricFogTexture.SampleLevel(SS_FILTER_LINEAR_ADDRESS_CLAMP_shared, asfloat(r1.xyzx).xyz, (0.0f).xxxx.x).xyzw)).xyzw;
                    precise float4 fxo_shader_fxo_precise_17287 = mad(asfloat(r3.xyzx), asfloat(r4.wwww), asfloat(r4.xyzx));
                    r3.xyz = asuint((fxo_shader_fxo_precise_17287)).xyz;
                    precise float4 fxo_shader_fxo_precise_17441 = asfloat(r3.wwww) * asfloat(r4.wwww);
                    r3.w = asuint((fxo_shader_fxo_precise_17441)).w;
                }
                else {
                    precise float4 fxo_shader_fxo_precise_15192 = asfloat(r0.wwww) * float4(g_volumetricFogParams.curveCConst, g_volumetricFogParams.curvePConst, 0.0f, 0.0f).yyyy;
                    r0.w = asuint((fxo_shader_fxo_precise_15192)).w;
                    precise float4 fxo_shader_fxo_precise_15397 = asfloat(r0.wwww) * (1.0000002f).xxxx;
                    r0.w = asuint((fxo_shader_fxo_precise_15397)).w;
                    precise float4 fxo_shader_fxo_precise_15520 = saturate(asfloat(r0.wwww) / asfloat(r2.zzzz));
                    r1.z = asuint((fxo_shader_fxo_precise_15520)).z;
                    r4.xyzw = asuint((g_volumetricFogTexture.SampleLevel(SS_FILTER_LINEAR_ADDRESS_CLAMP_shared, asfloat(r1.xyzx).xyz, (0.0f).xxxx.x).xyzw)).xyzw;
                    precise float4 fxo_shader_fxo_precise_15808 = mad(asfloat(r3.xyzx), asfloat(r4.wwww), asfloat(r4.xyzx));
                    r3.xyz = asuint((fxo_shader_fxo_precise_15808)).xyz;
                    precise float4 fxo_shader_fxo_precise_15962 = asfloat(r3.wwww) * asfloat(r4.wwww);
                    r3.w = asuint((fxo_shader_fxo_precise_15962)).w;
                }
            }
            else {
                if (fxo_selection0 == true) {
                    precise float4 fxo_shader_fxo_precise_15172 = asfloat(r0.wwww) * float4(g_volumetricFogParams.curveCConst, g_volumetricFogParams.curvePConst, 0.0f, 0.0f).yyyy;
                    r0.w = asuint((fxo_shader_fxo_precise_15172)).w;
                    precise float4 fxo_shader_fxo_precise_15377 = asfloat(r0.wwww) * (1.0000002f).xxxx;
                    r0.w = asuint((fxo_shader_fxo_precise_15377)).w;
                    precise float4 fxo_shader_fxo_precise_15500 = saturate(asfloat(r0.wwww) / asfloat(r2.zzzz));
                    r1.z = asuint((fxo_shader_fxo_precise_15500)).z;
                    r4.xyzw = asuint((g_volumetricFogTexture.SampleLevel(SS_FILTER_LINEAR_ADDRESS_CLAMP_shared, asfloat(r1.xyzx).xyz, (0.0f).xxxx.x).xyzw)).xyzw;
                    precise float4 fxo_shader_fxo_precise_15788 = mad(asfloat(r3.xyzx), asfloat(r4.wwww), asfloat(r4.xyzx));
                    r3.xyz = asuint((fxo_shader_fxo_precise_15788)).xyz;
                    precise float4 fxo_shader_fxo_precise_15942 = asfloat(r3.wwww) * asfloat(r4.wwww);
                    r3.w = asuint((fxo_shader_fxo_precise_15942)).w;
                }
                else {
                    precise float4 fxo_shader_fxo_precise_12364 = asfloat(r0.wwww) * float4(g_volumetricFogParams.curveCConst, g_volumetricFogParams.curvePConst, 0.0f, 0.0f).yyyy;
                    r0.w = asuint((fxo_shader_fxo_precise_12364)).w;
                    precise float4 fxo_shader_fxo_precise_12569 = asfloat(r0.wwww) * (1.0000002f).xxxx;
                    r0.w = asuint((fxo_shader_fxo_precise_12569)).w;
                    precise float4 fxo_shader_fxo_precise_12692 = saturate(asfloat(r0.wwww) / asfloat(r1.zzzz));
                    r2.z = asuint((fxo_shader_fxo_precise_12692)).z;
                    r3.xyzw = asuint((g_volumetricFogTexture.SampleLevel(SS_FILTER_LINEAR_ADDRESS_CLAMP_shared, asfloat(r2.xyzx).xyz, (0.0f).xxxx.x).xyzw)).xyzw;
                    precise float4 fxo_shader_fxo_precise_12980 = mad(asfloat(r4.xyzx), asfloat(r3.wwww), asfloat(r3.xyzx));
                    r4.xyz = asuint((fxo_shader_fxo_precise_12980)).xyz;
                    precise float4 fxo_shader_fxo_precise_13134 = asfloat(r3.wwww) * asfloat(r4.wwww);
                    r4.w = asuint((fxo_shader_fxo_precise_13134)).w;
                }
            }
        }
    }
    r0.w = asuint((asfloat((float4(0.0f, 0.0f, 0.0f, 0.0f) != float4(g_localFogForwardEnable.x, g_localFogForwardEnable.y, g_localFogForwardEnable.z, g_localFogForwardEnable.w).xxxx) ? 0xffffffffu : 0u))).w;
    if (fxo_selection2 == true) {
        if (fxo_selection1 == true) {
            if (fxo_selection0 == true) {
                precise float4 fxo_shader_fxo_precise_17897 = mad(asfloat(r3.xyzx), float4(g_localFogForwardParams.x, g_localFogForwardParams.y, g_localFogForwardParams.z, g_localFogForwardParams.w).wwww, float4(g_localFogForwardParams.x, g_localFogForwardParams.y, g_localFogForwardParams.z, g_localFogForwardParams.w).xyzx);
                r4.xyz = asuint((fxo_shader_fxo_precise_17897)).xyz;
                precise float4 fxo_shader_fxo_precise_18249 = asfloat(r3.wwww) * float4(g_localFogForwardParams.x, g_localFogForwardParams.y, g_localFogForwardParams.z, g_localFogForwardParams.w).wwww;
                r4.w = asuint((fxo_shader_fxo_precise_18249)).w;
                o4.xyzw = (asuint(asfloat(r0.wwww)) != 0u ? asfloat(r4.xyzw) : asfloat(r3.xyzw)).xyzw;
                o0.xyw = (asfloat(r2.xyxw)).xyw;
                o3.w = (asfloat(r1.wwww)).w;
                o5.w = (asfloat(r2.wwww)).w;
            }
            else {
                precise float4 fxo_shader_fxo_precise_16420 = mad(asfloat(r3.xyzx), float4(g_localFogForwardParams.x, g_localFogForwardParams.y, g_localFogForwardParams.z, g_localFogForwardParams.w).wwww, float4(g_localFogForwardParams.x, g_localFogForwardParams.y, g_localFogForwardParams.z, g_localFogForwardParams.w).xyzx);
                r4.xyz = asuint((fxo_shader_fxo_precise_16420)).xyz;
                precise float4 fxo_shader_fxo_precise_16772 = asfloat(r3.wwww) * float4(g_localFogForwardParams.x, g_localFogForwardParams.y, g_localFogForwardParams.z, g_localFogForwardParams.w).wwww;
                r4.w = asuint((fxo_shader_fxo_precise_16772)).w;
                o4.xyzw = (asuint(asfloat(r0.wwww)) != 0u ? asfloat(r4.xyzw) : asfloat(r3.xyzw)).xyzw;
                o0.xyw = (asfloat(r2.xyxw)).xyw;
                o3.w = (asfloat(r1.wwww)).w;
                o5.w = (asfloat(r2.wwww)).w;
            }
        }
        else {
            if (fxo_selection0 == true) {
                precise float4 fxo_shader_fxo_precise_16400 = mad(asfloat(r3.xyzx), float4(g_localFogForwardParams.x, g_localFogForwardParams.y, g_localFogForwardParams.z, g_localFogForwardParams.w).wwww, float4(g_localFogForwardParams.x, g_localFogForwardParams.y, g_localFogForwardParams.z, g_localFogForwardParams.w).xyzx);
                r4.xyz = asuint((fxo_shader_fxo_precise_16400)).xyz;
                precise float4 fxo_shader_fxo_precise_16752 = asfloat(r3.wwww) * float4(g_localFogForwardParams.x, g_localFogForwardParams.y, g_localFogForwardParams.z, g_localFogForwardParams.w).wwww;
                r4.w = asuint((fxo_shader_fxo_precise_16752)).w;
                o4.xyzw = (asuint(asfloat(r0.wwww)) != 0u ? asfloat(r4.xyzw) : asfloat(r3.xyzw)).xyzw;
                o0.xyw = (asfloat(r2.xyxw)).xyw;
                o3.w = (asfloat(r1.wwww)).w;
                o5.w = (asfloat(r2.wwww)).w;
            }
            else {
                precise float4 fxo_shader_fxo_precise_13590 = mad(asfloat(r4.xyzx), float4(g_localFogForwardParams.x, g_localFogForwardParams.y, g_localFogForwardParams.z, g_localFogForwardParams.w).wwww, float4(g_localFogForwardParams.x, g_localFogForwardParams.y, g_localFogForwardParams.z, g_localFogForwardParams.w).xyzx);
                r3.xyz = asuint((fxo_shader_fxo_precise_13590)).xyz;
                precise float4 fxo_shader_fxo_precise_13942 = asfloat(r4.wwww) * float4(g_localFogForwardParams.x, g_localFogForwardParams.y, g_localFogForwardParams.z, g_localFogForwardParams.w).wwww;
                r3.w = asuint((fxo_shader_fxo_precise_13942)).w;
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
                precise float4 fxo_shader_fxo_precise_17783 = mad(asfloat(r3.xyzx), float4(g_localFogForwardParams.x, g_localFogForwardParams.y, g_localFogForwardParams.z, g_localFogForwardParams.w).wwww, float4(g_localFogForwardParams.x, g_localFogForwardParams.y, g_localFogForwardParams.z, g_localFogForwardParams.w).xyzx);
                r4.xyz = asuint((fxo_shader_fxo_precise_17783)).xyz;
                precise float4 fxo_shader_fxo_precise_18135 = asfloat(r3.wwww) * float4(g_localFogForwardParams.x, g_localFogForwardParams.y, g_localFogForwardParams.z, g_localFogForwardParams.w).wwww;
                r4.w = asuint((fxo_shader_fxo_precise_18135)).w;
                o4.xyzw = (asuint(asfloat(r0.wwww)) != 0u ? asfloat(r4.xyzw) : asfloat(r3.xyzw)).xyzw;
                o0.xyw = (asfloat(r2.xyxw)).xyw;
                o3.w = (asfloat(r1.wwww)).w;
                o5.w = (asfloat(r2.wwww)).w;
            }
            else {
                precise float4 fxo_shader_fxo_precise_16304 = mad(asfloat(r3.xyzx), float4(g_localFogForwardParams.x, g_localFogForwardParams.y, g_localFogForwardParams.z, g_localFogForwardParams.w).wwww, float4(g_localFogForwardParams.x, g_localFogForwardParams.y, g_localFogForwardParams.z, g_localFogForwardParams.w).xyzx);
                r4.xyz = asuint((fxo_shader_fxo_precise_16304)).xyz;
                precise float4 fxo_shader_fxo_precise_16656 = asfloat(r3.wwww) * float4(g_localFogForwardParams.x, g_localFogForwardParams.y, g_localFogForwardParams.z, g_localFogForwardParams.w).wwww;
                r4.w = asuint((fxo_shader_fxo_precise_16656)).w;
                o4.xyzw = (asuint(asfloat(r0.wwww)) != 0u ? asfloat(r4.xyzw) : asfloat(r3.xyzw)).xyzw;
                o0.xyw = (asfloat(r2.xyxw)).xyw;
                o3.w = (asfloat(r1.wwww)).w;
                o5.w = (asfloat(r2.wwww)).w;
            }
        }
        else {
            if (fxo_selection0 == true) {
                precise float4 fxo_shader_fxo_precise_16284 = mad(asfloat(r3.xyzx), float4(g_localFogForwardParams.x, g_localFogForwardParams.y, g_localFogForwardParams.z, g_localFogForwardParams.w).wwww, float4(g_localFogForwardParams.x, g_localFogForwardParams.y, g_localFogForwardParams.z, g_localFogForwardParams.w).xyzx);
                r4.xyz = asuint((fxo_shader_fxo_precise_16284)).xyz;
                precise float4 fxo_shader_fxo_precise_16636 = asfloat(r3.wwww) * float4(g_localFogForwardParams.x, g_localFogForwardParams.y, g_localFogForwardParams.z, g_localFogForwardParams.w).wwww;
                r4.w = asuint((fxo_shader_fxo_precise_16636)).w;
                o4.xyzw = (asuint(asfloat(r0.wwww)) != 0u ? asfloat(r4.xyzw) : asfloat(r3.xyzw)).xyzw;
                o0.xyw = (asfloat(r2.xyxw)).xyw;
                o3.w = (asfloat(r1.wwww)).w;
                o5.w = (asfloat(r2.wwww)).w;
            }
            else {
                precise float4 fxo_shader_fxo_precise_13476 = mad(asfloat(r4.xyzx), float4(g_localFogForwardParams.x, g_localFogForwardParams.y, g_localFogForwardParams.z, g_localFogForwardParams.w).wwww, float4(g_localFogForwardParams.x, g_localFogForwardParams.y, g_localFogForwardParams.z, g_localFogForwardParams.w).xyzx);
                r3.xyz = asuint((fxo_shader_fxo_precise_13476)).xyz;
                precise float4 fxo_shader_fxo_precise_13828 = asfloat(r4.wwww) * float4(g_localFogForwardParams.x, g_localFogForwardParams.y, g_localFogForwardParams.z, g_localFogForwardParams.w).wwww;
                r3.w = asuint((fxo_shader_fxo_precise_13828)).w;
                o4.xyzw = (asuint(asfloat(r0.wwww)) != 0u ? asfloat(r3.xyzw) : asfloat(r4.xyzw)).xyzw;
                o0.xyw = (asfloat(r1.xyxw)).xyw;
                o3.w = (asfloat(r2.wwww)).w;
                o5.w = (asfloat(r1.wwww)).w;
            }
        }
    }
    o5.xyz = (asfloat(r0.xyzx)).xyz;
    output.sv_position0 = o0.xyzw;
    output.texcoord0 = o1.xyzw;
    output.texcoord1 = o2.xy;
    output.texcoord2 = o3.xyzw;
    output.texcoord3 = o4.xyzw;
    output.texcoord4 = o5.xyzw;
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
    v2.xy = input.texcoord1;
    v3.xyzw = input.texcoord2;
    v4.xyzw = input.texcoord3;
    v5.xyzw = input.texcoord4;

    r0.xyzw = asuint((tex2D(distortionSampler, v2.xyxx.xy).xyzw)).xyzw;
    precise float4 fxo_shader_fxo_precise_72 = mad(asfloat(r0.xyxx), v1.zwzz, v1.xyxx);
    r0.xy = asuint((fxo_shader_fxo_precise_72)).xy;
    r0.xyzw = asuint((tex2D(diffuseSampler, asfloat(r0.xyxx).xy).xyzw)).xyzw;
    r0.xyz = asuint((log2(asfloat(r0.xyzx)))).xyz;
    precise float4 fxo_shader_fxo_precise_321 = asfloat(r0.xyzx) * float4(g_gammaCorrection.x, g_gammaCorrection.y, g_gammaCorrection.z, g_gammaCorrection.w).xxxx;
    r0.xyz = asuint((fxo_shader_fxo_precise_321)).xyz;
    r0.xyz = asuint((exp2(asfloat(r0.xyzx)))).xyz;
    precise float4 fxo_shader_fxo_precise_571 = v5.wwww + (-float4(softFactor, fadeMinDistance, fadeMaxDistance, fogAdjustBlend).yyyy);
    r1.x = asuint((fxo_shader_fxo_precise_571)).x;
    precise float4 fxo_shader_fxo_precise_738 = (-float4(softFactor, fadeMinDistance, fadeMaxDistance, fogAdjustBlend).yyyy) + float4(softFactor, fadeMinDistance, fadeMaxDistance, fogAdjustBlend).zzzz;
    r1.y = asuint((fxo_shader_fxo_precise_738)).y;
    precise float4 fxo_shader_fxo_precise_971 = saturate(asfloat(r1.xxxx) / asfloat(r1.yyyy));
    r1.x = asuint((fxo_shader_fxo_precise_971)).x;
    r1.y = asuint((max(float4(softFactor, fadeMinDistance, fadeMaxDistance, fogAdjustBlend).xxxx, (1e-04f).xxxx))).y;
    precise float4 fxo_shader_fxo_precise_1212 = v0.xxxy * float4(g_screen.x, g_screen.y, g_screen.z, g_screen.w).zzzw;
    r1.zw = asuint((fxo_shader_fxo_precise_1212)).zw;
    r2.xyzw = asuint((tex2Dlod(g_hierarchicalZMapSampler, float4(asfloat(r1.zwzz).xy, 0.0f, (0.0f).xxxx.x)).xyzw)).xyzw;
    precise float4 fxo_shader_fxo_precise_1486 = mad(abs(asfloat(r2.xxxx)), float4(g_farNearPlane.x, g_farNearPlane.y, g_farNearPlane.z, g_farNearPlane.w).xxxx, (-v5.wwww));
    r2.x = asuint((fxo_shader_fxo_precise_1486)).x;
    precise float4 fxo_shader_fxo_precise_1692 = float4(1.0f, 1.0f, 1.0f, 1.0f) / asfloat(r1.yyyy);
    r1.y = asuint((fxo_shader_fxo_precise_1692)).y;
    precise float4 fxo_shader_fxo_precise_1820 = saturate(asfloat(r1.yyyy) * asfloat(r2.xxxx));
    r1.y = asuint((fxo_shader_fxo_precise_1820)).y;
    precise float4 fxo_shader_fxo_precise_1948 = saturate(asfloat(r1.xxxx) + float4(alphaFadeAmountFresnel.x, alphaFadeAmountFresnel.y, alphaFadeAmountFresnel.z, alphaFadeAmountFresnel.w).xxxx);
    r1.x = asuint((fxo_shader_fxo_precise_1948)).x;
    precise float4 fxo_shader_fxo_precise_2175 = asfloat(r1.xxxx) * v3.wwww;
    r1.x = asuint((fxo_shader_fxo_precise_2175)).x;
    if (fxo_selection0 == true) {
        precise float4 fxo_shader_fxo_precise_2284 = mad(asfloat(r1.xxxx), asfloat(r1.yyyy), asfloat(r0.wwww));
        r0.w = asuint((fxo_shader_fxo_precise_2284)).w;
        precise float4 fxo_shader_fxo_precise_2424 = asfloat(r0.wwww) + (-1.0f).xxxx;
        r0.w = asuint((fxo_shader_fxo_precise_2424)).w;
        precise float4 fxo_shader_fxo_precise_2536 = saturate(asfloat(r0.wwww) * float4(alphaFadeAmountFresnel.x, alphaFadeAmountFresnel.y, alphaFadeAmountFresnel.z, alphaFadeAmountFresnel.w).yyyy);
        r0.w = asuint((fxo_shader_fxo_precise_2536)).w;
    }
    else {
        precise float4 fxo_shader_fxo_precise_2284 = asfloat(r1.yyyy) * asfloat(r1.xxxx);
        r1.x = asuint((fxo_shader_fxo_precise_2284)).x;
        precise float4 fxo_shader_fxo_precise_2402 = saturate(asfloat(r0.wwww) * asfloat(r1.xxxx));
        r0.w = asuint((fxo_shader_fxo_precise_2402)).w;
    }
    r1.x = asuint((asfloat((asint(float4(g_ditherCoeff, asfloat((g_enableVisTunnel) ? 0xffffffffu : 0u), asfloat(alphaReference), 0.0f).yyyy) != asint((0.0f).xxxx)) ? 0xffffffffu : 0u))).x;
    r1.y = asuint((asfloat((asint(float4(g_visTunnelObjectsParams.opacityPower, g_visTunnelObjectsParams.maxAspectRatio, g_visTunnelObjectsParams.minimumFade, asfloat(g_visTunnelObjectsParams.enabled)).wwww) != asint((0.0f).xxxx)) ? 0xffffffffu : 0u))).y;
    r1.x = (r1.yyyy & r1.xxxx).x;
    if (asuint((asfloat(r1.xxxx)).x) != 0u) {
        if (fxo_selection0 == true) {
            precise float4 fxo_shader_fxo_precise_3287 = v5.xyzx + (-float4(g_lodCameraPos.x, g_lodCameraPos.y, g_lodCameraPos.z, g_lodCameraPos.w).xyzx);
            r2.xyz = asuint((fxo_shader_fxo_precise_3287)).xyz;
        }
        else {
            precise float4 fxo_shader_fxo_precise_3054 = v5.xyzx + (-float4(g_lodCameraPos.x, g_lodCameraPos.y, g_lodCameraPos.z, g_lodCameraPos.w).xyzx);
            r2.xyz = asuint((fxo_shader_fxo_precise_3054)).xyz;
        }
        r1.x = asuint((dot(asfloat(r2.xyzx).xyz, asfloat(r2.xyzx).xyz).xxxx)).x;
        r1.x = asuint((sqrt(asfloat(r1.xxxx)))).x;
        if (fxo_selection0 == true) {
            precise float4 fxo_shader_fxo_precise_3610 = asfloat(r1.xxxx) * float4(g_lodCameraPos.x, g_lodCameraPos.y, g_lodCameraPos.z, g_lodCameraPos.w).wwww;
            r1.x = asuint((fxo_shader_fxo_precise_3610)).x;
            precise float4 fxo_shader_fxo_precise_3803 = saturate(asfloat(r1.xxxx) / float4(g_visTunnelObjectsParams.workingDistance, g_visTunnelObjectsParams.screenSpaceFactor, g_visTunnelObjectsParams.nearConeRadius, g_visTunnelObjectsParams.farConeRadius).xxxx);
            r1.x = asuint((fxo_shader_fxo_precise_3803)).x;
            precise float4 fxo_shader_fxo_precise_4101 = float4(g_screen.x, g_screen.y, g_screen.z, g_screen.w).wwww * float4(g_screen.x, g_screen.y, g_screen.z, g_screen.w).xxxx;
            r1.y = asuint((fxo_shader_fxo_precise_4101)).y;
            precise float4 fxo_shader_fxo_precise_4313 = asfloat(r1.zzzw) / float4(g_DRRParams.x, g_DRRParams.y, g_DRRParams.z, g_DRRParams.w).xxxy;
            r1.zw = asuint((fxo_shader_fxo_precise_4313)).zw;
            precise float4 fxo_shader_fxo_precise_4496 = asfloat(r1.zzzw) + float4(0.0f, 0.0f, -0.5f, -0.5f);
            r1.zw = asuint((fxo_shader_fxo_precise_4496)).zw;
            precise float4 fxo_shader_fxo_precise_4637 = (-asfloat(r1.xxxx)) + (1.0f).xxxx;
            r2.x = asuint((fxo_shader_fxo_precise_4637)).x;
        }
        else {
            precise float4 fxo_shader_fxo_precise_3377 = asfloat(r1.xxxx) * float4(g_lodCameraPos.x, g_lodCameraPos.y, g_lodCameraPos.z, g_lodCameraPos.w).wwww;
            r1.x = asuint((fxo_shader_fxo_precise_3377)).x;
            precise float4 fxo_shader_fxo_precise_3570 = saturate(asfloat(r1.xxxx) / float4(g_visTunnelObjectsParams.workingDistance, g_visTunnelObjectsParams.screenSpaceFactor, g_visTunnelObjectsParams.nearConeRadius, g_visTunnelObjectsParams.farConeRadius).xxxx);
            r1.x = asuint((fxo_shader_fxo_precise_3570)).x;
            precise float4 fxo_shader_fxo_precise_3868 = float4(g_screen.x, g_screen.y, g_screen.z, g_screen.w).wwww * float4(g_screen.x, g_screen.y, g_screen.z, g_screen.w).xxxx;
            r1.y = asuint((fxo_shader_fxo_precise_3868)).y;
            precise float4 fxo_shader_fxo_precise_4080 = asfloat(r1.zzzw) / float4(g_DRRParams.x, g_DRRParams.y, g_DRRParams.z, g_DRRParams.w).xxxy;
            r1.zw = asuint((fxo_shader_fxo_precise_4080)).zw;
            precise float4 fxo_shader_fxo_precise_4263 = asfloat(r1.zzzw) + float4(0.0f, 0.0f, -0.5f, -0.5f);
            r1.zw = asuint((fxo_shader_fxo_precise_4263)).zw;
            precise float4 fxo_shader_fxo_precise_4403 = (-asfloat(r1.xxxx)) + (1.0f).xxxx;
            r2.x = asuint((fxo_shader_fxo_precise_4403)).x;
        }
        r2.x = asuint((log2(asfloat(r2.xxxx)))).x;
        if (fxo_selection0 == true) {
            precise float4 fxo_shader_fxo_precise_4812 = asfloat(r2.xxxx) * float4(g_visTunnelObjectsParams.opacityPower, g_visTunnelObjectsParams.maxAspectRatio, g_visTunnelObjectsParams.minimumFade, asfloat(g_visTunnelObjectsParams.enabled)).xxxx;
            r2.x = asuint((fxo_shader_fxo_precise_4812)).x;
        }
        else {
            precise float4 fxo_shader_fxo_precise_4578 = asfloat(r2.xxxx) * float4(g_visTunnelObjectsParams.opacityPower, g_visTunnelObjectsParams.maxAspectRatio, g_visTunnelObjectsParams.minimumFade, asfloat(g_visTunnelObjectsParams.enabled)).xxxx;
            r2.x = asuint((fxo_shader_fxo_precise_4578)).x;
        }
        r2.x = asuint((exp2(asfloat(r2.xxxx)))).x;
        if (fxo_selection0 == true) {
            precise float4 fxo_shader_fxo_precise_5145 = mad(asfloat(r2.xxxx), float4(g_visTunnelObjectsParams.workingDistance, g_visTunnelObjectsParams.screenSpaceFactor, g_visTunnelObjectsParams.nearConeRadius, g_visTunnelObjectsParams.farConeRadius).zzzz, float4(g_visTunnelObjectsParams.workingDistance, g_visTunnelObjectsParams.screenSpaceFactor, g_visTunnelObjectsParams.nearConeRadius, g_visTunnelObjectsParams.farConeRadius).wwww);
            r2.x = asuint((fxo_shader_fxo_precise_5145)).x;
            precise float4 fxo_shader_fxo_precise_5617 = asfloat(r1.zzwz) / asfloat(r2.xxxx);
            r2.yz = asuint((fxo_shader_fxo_precise_5617)).yz;
        }
        else {
            precise float4 fxo_shader_fxo_precise_4911 = mad(asfloat(r2.xxxx), float4(g_visTunnelObjectsParams.workingDistance, g_visTunnelObjectsParams.screenSpaceFactor, g_visTunnelObjectsParams.nearConeRadius, g_visTunnelObjectsParams.farConeRadius).zzzz, float4(g_visTunnelObjectsParams.workingDistance, g_visTunnelObjectsParams.screenSpaceFactor, g_visTunnelObjectsParams.nearConeRadius, g_visTunnelObjectsParams.farConeRadius).wwww);
            r2.x = asuint((fxo_shader_fxo_precise_4911)).x;
            precise float4 fxo_shader_fxo_precise_5383 = asfloat(r1.zzwz) / asfloat(r2.xxxx);
            r2.yz = asuint((fxo_shader_fxo_precise_5383)).yz;
        }
        r1.y = asuint((min(asfloat(r1.yyyy), float4(g_visTunnelObjectsParams.opacityPower, g_visTunnelObjectsParams.maxAspectRatio, g_visTunnelObjectsParams.minimumFade, asfloat(g_visTunnelObjectsParams.enabled)).yyyy))).y;
        if (fxo_selection0 == true) {
            precise float4 fxo_shader_fxo_precise_5969 = asfloat(r1.yyyy) * asfloat(r2.yyyy);
            r2.x = asuint((fxo_shader_fxo_precise_5969)).x;
            precise float4 fxo_shader_fxo_precise_6095 = asfloat(r2.xxzx) + float4(0.0f, 0.5f, 0.5f, 0.0f);
            r1.yz = asuint((fxo_shader_fxo_precise_6095)).yz;
        }
        else {
            precise float4 fxo_shader_fxo_precise_5735 = asfloat(r1.yyyy) * asfloat(r2.yyyy);
            r2.x = asuint((fxo_shader_fxo_precise_5735)).x;
            precise float4 fxo_shader_fxo_precise_5861 = asfloat(r2.xxzx) + float4(0.0f, 0.5f, 0.5f, 0.0f);
            r1.yz = asuint((fxo_shader_fxo_precise_5861)).yz;
        }
        r2.xyzw = asuint((tex2D(g_visTunnelObjectsSampler, asfloat(r1.yzyy).xy).xyzw)).xyzw;
        r1.y = asuint((log2(asfloat(r2.wwww)))).y;
        if (fxo_selection0 == true) {
            precise float4 fxo_shader_fxo_precise_6381 = asfloat(r1.yyyy) * float4(g_visTunnelObjectsParams.workingDistance, g_visTunnelObjectsParams.screenSpaceFactor, g_visTunnelObjectsParams.nearConeRadius, g_visTunnelObjectsParams.farConeRadius).yyyy;
            r1.y = asuint((fxo_shader_fxo_precise_6381)).y;
        }
        else {
            precise float4 fxo_shader_fxo_precise_6147 = asfloat(r1.yyyy) * float4(g_visTunnelObjectsParams.workingDistance, g_visTunnelObjectsParams.screenSpaceFactor, g_visTunnelObjectsParams.nearConeRadius, g_visTunnelObjectsParams.farConeRadius).yyyy;
            r1.y = asuint((fxo_shader_fxo_precise_6147)).y;
        }
        r1.y = asuint((exp2(asfloat(r1.yyyy)))).y;
        r1.y = asuint((min(asfloat(r1.yyyy), (1.0f).xxxx))).y;
        r1.z = asuint((max(float4(g_visTunnelObjectsParams.opacityPower, g_visTunnelObjectsParams.maxAspectRatio, g_visTunnelObjectsParams.minimumFade, asfloat(g_visTunnelObjectsParams.enabled)).zzzz, (0.1f).xxxx))).z;
        r1.y = asuint((max(asfloat(r1.zzzz), asfloat(r1.yyyy)))).y;
        r1.x = asuint((max(asfloat(r1.xxxx), asfloat(r1.yyyy)))).x;
        if (fxo_selection0 == true) {
            precise float4 fxo_shader_fxo_precise_7138 = float4(g_time.x, g_time.y, g_time.z, g_time.w).zzzz * float4(g_TAAParams2.x, g_TAAParams2.y, g_TAAParams2.z, g_TAAParams2.w).yyyy;
            r1.y = asuint((fxo_shader_fxo_precise_7138)).y;
        }
        else {
            precise float4 fxo_shader_fxo_precise_6904 = float4(g_time.x, g_time.y, g_time.z, g_time.w).zzzz * float4(g_TAAParams2.x, g_TAAParams2.y, g_TAAParams2.z, g_TAAParams2.w).yyyy;
            r1.y = asuint((fxo_shader_fxo_precise_6904)).y;
        }
        r1.z = asuint((asfloat(uint4(asfloat(r1.yyyy))))).z;
        r1.z = (r1.zzzz & (3u).xxxx).z;
        if (fxo_selection0 == true) {
            r1.w = asuint((dot(fxo_icb_8[asuint((asfloat(r1.zzzz)).x)].xyxx.xy, v0.xyxx.xy).xxxx)).w;
            r1.z = asuint((dot(fxo_icb_8[asuint((asfloat(r1.zzzz)).x)].zxzz.xy, v0.xyxx.xy).xxxx)).z;
            precise float4 fxo_shader_fxo_precise_7655 = asfloat(r1.zzzz) * (0.5698403f).xxxx;
            r1.z = asuint((fxo_shader_fxo_precise_7655)).z;
            precise float4 fxo_shader_fxo_precise_7776 = mad(asfloat(r1.wwww), (0.7548777f).xxxx, asfloat(r1.zzzz));
            r1.z = asuint((fxo_shader_fxo_precise_7776)).z;
            precise float4 fxo_shader_fxo_precise_7919 = mad(asfloat(r1.yyyy), (0.41421357f).xxxx, asfloat(r1.zzzz));
            r1.y = asuint((fxo_shader_fxo_precise_7919)).y;
        }
        else {
            r1.w = asuint((dot(fxo_icb_9[asuint((asfloat(r1.zzzz)).x)].xyxx.xy, v0.xyxx.xy).xxxx)).w;
            r1.z = asuint((dot(fxo_icb_9[asuint((asfloat(r1.zzzz)).x)].zxzz.xy, v0.xyxx.xy).xxxx)).z;
            precise float4 fxo_shader_fxo_precise_7421 = asfloat(r1.zzzz) * (0.5698403f).xxxx;
            r1.z = asuint((fxo_shader_fxo_precise_7421)).z;
            precise float4 fxo_shader_fxo_precise_7542 = mad(asfloat(r1.wwww), (0.7548777f).xxxx, asfloat(r1.zzzz));
            r1.z = asuint((fxo_shader_fxo_precise_7542)).z;
            precise float4 fxo_shader_fxo_precise_7685 = mad(asfloat(r1.yyyy), (0.41421357f).xxxx, asfloat(r1.zzzz));
            r1.y = asuint((fxo_shader_fxo_precise_7685)).y;
        }
        r1.y = asuint((frac(asfloat(r1.yyyy)))).y;
        if (fxo_selection0 == true) {
            precise float4 fxo_shader_fxo_precise_8113 = (-asfloat(r1.yyyy)) + asfloat(r1.xxxx);
            r1.x = asuint((fxo_shader_fxo_precise_8113)).x;
        }
        else {
            precise float4 fxo_shader_fxo_precise_7879 = (-asfloat(r1.yyyy)) + asfloat(r1.xxxx);
            r1.x = asuint((fxo_shader_fxo_precise_7879)).x;
        }
        r1.x = asuint((log2(asfloat(r1.xxxx)))).x;
        if (fxo_selection0 == true) {
            precise float4 fxo_shader_fxo_precise_8293 = asfloat(r1.xxxx) * float4(selfIllumLight.x, selfIllumLight.y, selfIllumLight.z, g_visibilityTunnelCompensation).wwww;
            r1.x = asuint((fxo_shader_fxo_precise_8293)).x;
        }
        else {
            precise float4 fxo_shader_fxo_precise_8059 = asfloat(r1.xxxx) * float4(selfIllumLight.x, selfIllumLight.y, selfIllumLight.z, g_visibilityTunnelCompensation).wwww;
            r1.x = asuint((fxo_shader_fxo_precise_8059)).x;
        }
        r1.x = asuint((exp2(asfloat(r1.xxxx)))).x;
        r1.x = asuint((asfloat((asfloat(r1.xxxx) >= (1e-04f).xxxx) ? 0xffffffffu : 0u))).x;
        r1.x = (r1.xxxx & (1065353216u).xxxx).x;
        if (fxo_selection0 == true) {
            precise float4 fxo_shader_fxo_precise_8690 = asfloat(r0.wwww) * asfloat(r1.xxxx);
            o0.w = (fxo_shader_fxo_precise_8690).w;
        }
        else {
            precise float4 fxo_shader_fxo_precise_8456 = asfloat(r0.wwww) * asfloat(r1.xxxx);
            o0.w = (fxo_shader_fxo_precise_8456).w;
        }
    }
    else {
        o0.w = (asfloat(r0.wwww)).w;
    }
    if (fxo_selection0 == true) {
        precise float4 fxo_shader_fxo_precise_8868 = asfloat(r0.xyzx) * v3.xyzx;
        r0.xyz = asuint((fxo_shader_fxo_precise_8868)).xyz;
    }
    else {
        precise float4 fxo_shader_fxo_precise_8634 = asfloat(r0.xyzx) * v3.xyzx;
        r0.xyz = asuint((fxo_shader_fxo_precise_8634)).xyz;
    }
    r0.w = asuint((asuint(float4(asfloat((g_enableEnvMultiplier) ? 0xffffffffu : 0u), 0.0f, 0.0f, 0.0f).xxxx) != 0u ? float4(g_envLumMultipliers.x, g_envLumMultipliers.y, g_envLumMultipliers.z, g_envLumMultipliers.w).xxxx : (1.0f).xxxx)).w;
    if (fxo_selection0 == true) {
        precise float4 fxo_shader_fxo_precise_9222 = asfloat(r0.wwww) * asfloat(r0.xyzx);
        r1.xyz = asuint((fxo_shader_fxo_precise_9222)).xyz;
        precise float4 fxo_shader_fxo_precise_9344 = mad(asfloat(r1.xyzx), v4.wwww, v4.xyzx);
        r2.xyz = asuint((fxo_shader_fxo_precise_9344)).xyz;
    }
    else {
        precise float4 fxo_shader_fxo_precise_8988 = asfloat(r0.wwww) * asfloat(r0.xyzx);
        r1.xyz = asuint((fxo_shader_fxo_precise_8988)).xyz;
        precise float4 fxo_shader_fxo_precise_9110 = mad(asfloat(r1.xyzx), v4.wwww, v4.xyzx);
        r2.xyz = asuint((fxo_shader_fxo_precise_9110)).xyz;
        r1.w = asuint((saturate(float4(softFactor, fadeMinDistance, fadeMaxDistance, fogAdjustBlend).wwww))).w;
        precise float4 fxo_shader_fxo_precise_9344 = (-asfloat(r1.wwww)) + (1.0f).xxxx;
        r1.w = asuint((fxo_shader_fxo_precise_9344)).w;
    }
    if (fxo_selection0 == true) {
        r1.w = asuint((saturate(float4(softFactor, fadeMinDistance, fadeMaxDistance, fogAdjustBlend).wwww))).w;
        precise float4 fxo_shader_fxo_precise_9578 = (-asfloat(r1.wwww)) + (1.0f).xxxx;
        r1.w = asuint((fxo_shader_fxo_precise_9578)).w;
        precise float4 fxo_shader_fxo_precise_9694 = mad((-asfloat(r0.xyzx)), asfloat(r0.wwww), asfloat(r2.xyzx));
        r0.xyz = asuint((fxo_shader_fxo_precise_9694)).xyz;
        precise float4 fxo_shader_fxo_precise_9841 = mad(asfloat(r1.wwww), asfloat(r0.xyzx), asfloat(r1.xyzx));
        o0.xyz = (fxo_shader_fxo_precise_9841).xyz;
    }
    else {
        precise float4 fxo_shader_fxo_precise_9460 = mad((-asfloat(r0.xyzx)), asfloat(r0.wwww), asfloat(r2.xyzx));
        r0.xyz = asuint((fxo_shader_fxo_precise_9460)).xyz;
        precise float4 fxo_shader_fxo_precise_9607 = mad(asfloat(r1.wwww), asfloat(r0.xyzx), asfloat(r1.xyzx));
        o0.xyz = (fxo_shader_fxo_precise_9607).xyz;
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
        PixelShader = compile ps_4_0 fxo_entry1(alphaAdditiveEnable);
    }
}

