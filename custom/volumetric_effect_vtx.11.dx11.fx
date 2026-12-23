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
                r1.y = (asuint(v1.xxxx) >> ((8u).xxxx & 31u)).y;
                r1.z = (asuint(v1.xxxx) >> ((16u).xxxx & 31u)).z;
                r1.xy = (r1.yzyy & uint4(255u, 255u, 0u, 0u)).xy;
                r1.yz = asuint((float4(r1.xxyx))).yz;
                r0.w = (asuint(v1.xxxx) & (255u).xxxx).w;
                r1.x = asuint((float4(r0.wwww))).x;
                precise float4 fxo_shader_fxo_precise_2148 = mad(asfloat(r1.xyzx), float4(0.007874016f, 0.007874016f, 0.007874016f, 0.0f), float4(-1.0f, -1.0f, -1.0f, 0.0f));
                r1.xyz = asuint((fxo_shader_fxo_precise_2148)).xyz;
                precise float4 fxo_shader_fxo_precise_2312 = asfloat(r1.yyyy) * float4(g_world[1][0], g_world[1][1], g_world[1][2], g_world[1][3]).yzxy;
                r2.xyz = asuint((fxo_shader_fxo_precise_2312)).xyz;
                precise float4 fxo_shader_fxo_precise_2489 = mad(asfloat(r1.xxxx), float4(g_world[0][0], g_world[0][1], g_world[0][2], g_world[0][3]).yzyx, asfloat(r2.xyxz));
                r1.xyw = asuint((fxo_shader_fxo_precise_2489)).xyw;
                precise float4 fxo_shader_fxo_precise_2688 = mad(asfloat(r1.zzzz), float4(g_world[2][0], g_world[2][1], g_world[2][2], g_world[2][3]).yzxy, asfloat(r1.xywx));
                r1.xyz = asuint((fxo_shader_fxo_precise_2688)).xyz;
                r0.w = asuint((dot(asfloat(r1.xyzx).xyz, asfloat(r1.xyzx).xyz).xxxx)).w;
                r0.w = asuint((rsqrt(asfloat(r0.wwww)))).w;
                precise float4 fxo_shader_fxo_precise_3012 = asfloat(r0.wwww) * asfloat(r1.xxyz);
                r1.yzw = asuint((fxo_shader_fxo_precise_3012)).yzw;
                precise float4 fxo_shader_fxo_precise_3134 = (-asfloat(r0.xyzx)) + float4(g_cameraPos.x, g_cameraPos.y, g_cameraPos.z, g_cameraPos.w).xyzx;
                r2.xyz = asuint((fxo_shader_fxo_precise_3134)).xyz;
                r0.w = asuint((dot(asfloat(r2.xyzx).xyz, asfloat(r2.xyzx).xyz).xxxx)).w;
                r0.w = asuint((rsqrt(asfloat(r0.wwww)))).w;
                precise float4 fxo_shader_fxo_precise_3439 = asfloat(r0.wwww) * asfloat(r2.xyzx);
                r2.xyz = asuint((fxo_shader_fxo_precise_3439)).xyz;
                r0.w = asuint((dot(asfloat(r2.yzxy).xyz, asfloat(r1.yzwy).xyz).xxxx)).w;
                precise float4 fxo_shader_fxo_precise_3638 = (-abs(asfloat(r0.wwww))) + (1.0f).xxxx;
                r0.w = asuint((fxo_shader_fxo_precise_3638)).w;
                r0.w = asuint((log2(asfloat(r0.wwww)))).w;
                precise float4 fxo_shader_fxo_precise_3805 = asfloat(r0.wwww) * float4(alphaFadeAmountFresnel.x, alphaFadeAmountFresnel.y, alphaFadeAmountFresnel.z, alphaFadeAmountFresnel.w).zzzz;
                r0.w = asuint((fxo_shader_fxo_precise_3805)).w;
                r0.w = asuint((exp2(asfloat(r0.wwww)))).w;
                precise float4 fxo_shader_fxo_precise_4069 = (-v2.xyzx) + float4(FreshnelColor.x, FreshnelColor.y, FreshnelColor.z, FreshnelColor.w).xyzx;
                r2.xyz = asuint((fxo_shader_fxo_precise_4069)).xyz;
                precise float4 fxo_shader_fxo_precise_4248 = mad((-v2.wwww), float4(alphaFadeAmountFresnel.x, alphaFadeAmountFresnel.y, alphaFadeAmountFresnel.z, alphaFadeAmountFresnel.w).wwww, (-v2.wwww));
                r2.w = asuint((fxo_shader_fxo_precise_4248)).w;
                precise float4 fxo_shader_fxo_precise_4475 = mad(asfloat(r0.wwww), asfloat(r2.xyzw), v2.xyzw);
                r2.xyzw = asuint((fxo_shader_fxo_precise_4475)).xyzw;
                precise float4 fxo_shader_fxo_precise_4612 = (-asfloat(r2.wwww)) + float4(diffuseUVSpeedAlphaOffset.x, diffuseUVSpeedAlphaOffset.y, diffuseUVSpeedAlphaOffset.z, diffuseUVSpeedAlphaOffset.w).zzzz;
                r0.w = asuint((fxo_shader_fxo_precise_4612)).w;
                precise float4 fxo_shader_fxo_precise_4844 = abs(asfloat(r0.wwww)) * float4(distortion_UV_Speed_Amount.x, distortion_UV_Speed_Amount.y, distortion_UV_Speed_Amount.z, distortion_UV_Speed_Amount.w).zwzz;
                r3.xy = asuint((fxo_shader_fxo_precise_4844)).xy;
                precise float4 fxo_shader_fxo_precise_5084 = mad(float4(g_time.x, g_time.y, g_time.z, g_time.w).xxxx, float4(diffuseUVSpeedAlphaOffset.x, diffuseUVSpeedAlphaOffset.y, diffuseUVSpeedAlphaOffset.z, diffuseUVSpeedAlphaOffset.w).xxxy, v3.xxxy);
                r3.zw = asuint((fxo_shader_fxo_precise_5084)).zw;
                precise float4 fxo_shader_fxo_precise_5363 = mad(asfloat(r3.xyxx), float4(0.5f, 0.5f, 0.0f, 0.0f), asfloat(r3.zwzz));
                o1.xy = (fxo_shader_fxo_precise_5363).xy;
                o1.zw = ((-asfloat(r3.xxxy))).zw;
                precise float4 fxo_shader_fxo_precise_5548 = mad(float4(g_time.x, g_time.y, g_time.z, g_time.w).xxxx, float4(distortion_UV_Speed_Amount.x, distortion_UV_Speed_Amount.y, distortion_UV_Speed_Amount.z, distortion_UV_Speed_Amount.w).xyxx, v3.xyxx);
                o2.xy = (fxo_shader_fxo_precise_5548).xy;
                r1.x = asuint(((1.0f).xxxx)).x;
                r3.x = asuint((dot(float4(g_sh9[0].x, g_sh9[0].y, g_sh9[0].z, g_sh9[0].w).xyzw.xyzw, asfloat(r1.xyzw).xyzw).xxxx)).x;
                r3.y = asuint((dot(float4(g_sh9[1].x, g_sh9[1].y, g_sh9[1].z, g_sh9[1].w).xyzw.xyzw, asfloat(r1.xyzw).xyzw).xxxx)).y;
                r3.z = asuint((dot(float4(g_sh9[2].x, g_sh9[2].y, g_sh9[2].z, g_sh9[2].w).xyzw.xyzw, asfloat(r1.xyzw).xyzw).xxxx)).z;
                r1.xyz = asuint((max(asfloat(r3.xyzx), float4(1e-04f, 1e-04f, 1e-04f, 0.0f)))).xyz;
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
                r1.y = (asuint(v1.xxxx) >> ((8u).xxxx & 31u)).y;
                r1.z = (asuint(v1.xxxx) >> ((16u).xxxx & 31u)).z;
                r1.xy = (r1.yzyy & uint4(255u, 255u, 0u, 0u)).xy;
                r1.yz = asuint((float4(r1.xxyx))).yz;
                r0.w = (asuint(v1.xxxx) & (255u).xxxx).w;
                r1.x = asuint((float4(r0.wwww))).x;
                precise float4 fxo_shader_fxo_precise_2148 = mad(asfloat(r1.xyzx), float4(0.007874016f, 0.007874016f, 0.007874016f, 0.0f), float4(-1.0f, -1.0f, -1.0f, 0.0f));
                r1.xyz = asuint((fxo_shader_fxo_precise_2148)).xyz;
                precise float4 fxo_shader_fxo_precise_2312 = asfloat(r1.yyyy) * float4(g_world[1][0], g_world[1][1], g_world[1][2], g_world[1][3]).yzxy;
                r2.xyz = asuint((fxo_shader_fxo_precise_2312)).xyz;
                precise float4 fxo_shader_fxo_precise_2489 = mad(asfloat(r1.xxxx), float4(g_world[0][0], g_world[0][1], g_world[0][2], g_world[0][3]).yzyx, asfloat(r2.xyxz));
                r1.xyw = asuint((fxo_shader_fxo_precise_2489)).xyw;
                precise float4 fxo_shader_fxo_precise_2688 = mad(asfloat(r1.zzzz), float4(g_world[2][0], g_world[2][1], g_world[2][2], g_world[2][3]).yzxy, asfloat(r1.xywx));
                r1.xyz = asuint((fxo_shader_fxo_precise_2688)).xyz;
                r0.w = asuint((dot(asfloat(r1.xyzx).xyz, asfloat(r1.xyzx).xyz).xxxx)).w;
                r0.w = asuint((rsqrt(asfloat(r0.wwww)))).w;
                precise float4 fxo_shader_fxo_precise_3012 = asfloat(r0.wwww) * asfloat(r1.xxyz);
                r1.yzw = asuint((fxo_shader_fxo_precise_3012)).yzw;
                precise float4 fxo_shader_fxo_precise_3134 = (-asfloat(r0.xyzx)) + float4(g_cameraPos.x, g_cameraPos.y, g_cameraPos.z, g_cameraPos.w).xyzx;
                r2.xyz = asuint((fxo_shader_fxo_precise_3134)).xyz;
                r0.w = asuint((dot(asfloat(r2.xyzx).xyz, asfloat(r2.xyzx).xyz).xxxx)).w;
                r0.w = asuint((rsqrt(asfloat(r0.wwww)))).w;
                precise float4 fxo_shader_fxo_precise_3439 = asfloat(r0.wwww) * asfloat(r2.xyzx);
                r2.xyz = asuint((fxo_shader_fxo_precise_3439)).xyz;
                r0.w = asuint((dot(asfloat(r2.yzxy).xyz, asfloat(r1.yzwy).xyz).xxxx)).w;
                precise float4 fxo_shader_fxo_precise_3638 = (-abs(asfloat(r0.wwww))) + (1.0f).xxxx;
                r0.w = asuint((fxo_shader_fxo_precise_3638)).w;
                r0.w = asuint((log2(asfloat(r0.wwww)))).w;
                precise float4 fxo_shader_fxo_precise_3805 = asfloat(r0.wwww) * float4(alphaFadeAmountFresnel.x, alphaFadeAmountFresnel.y, alphaFadeAmountFresnel.z, alphaFadeAmountFresnel.w).zzzz;
                r0.w = asuint((fxo_shader_fxo_precise_3805)).w;
                r0.w = asuint((exp2(asfloat(r0.wwww)))).w;
                precise float4 fxo_shader_fxo_precise_4069 = (-v2.xyzx) + float4(FreshnelColor.x, FreshnelColor.y, FreshnelColor.z, FreshnelColor.w).xyzx;
                r2.xyz = asuint((fxo_shader_fxo_precise_4069)).xyz;
                precise float4 fxo_shader_fxo_precise_4248 = mad((-v2.wwww), float4(alphaFadeAmountFresnel.x, alphaFadeAmountFresnel.y, alphaFadeAmountFresnel.z, alphaFadeAmountFresnel.w).wwww, (-v2.wwww));
                r2.w = asuint((fxo_shader_fxo_precise_4248)).w;
                precise float4 fxo_shader_fxo_precise_4475 = mad(asfloat(r0.wwww), asfloat(r2.xyzw), v2.xyzw);
                r2.xyzw = asuint((fxo_shader_fxo_precise_4475)).xyzw;
                precise float4 fxo_shader_fxo_precise_4612 = (-asfloat(r2.wwww)) + float4(diffuseUVSpeedAlphaOffset.x, diffuseUVSpeedAlphaOffset.y, diffuseUVSpeedAlphaOffset.z, diffuseUVSpeedAlphaOffset.w).zzzz;
                r0.w = asuint((fxo_shader_fxo_precise_4612)).w;
                precise float4 fxo_shader_fxo_precise_4844 = abs(asfloat(r0.wwww)) * float4(distortion_UV_Speed_Amount.x, distortion_UV_Speed_Amount.y, distortion_UV_Speed_Amount.z, distortion_UV_Speed_Amount.w).zwzz;
                r3.xy = asuint((fxo_shader_fxo_precise_4844)).xy;
                precise float4 fxo_shader_fxo_precise_5084 = v3.xxxy + float4(diffuseUVSpeedAlphaOffset.x, diffuseUVSpeedAlphaOffset.y, diffuseUVSpeedAlphaOffset.z, diffuseUVSpeedAlphaOffset.w).xxxy;
                r3.zw = asuint((fxo_shader_fxo_precise_5084)).zw;
                precise float4 fxo_shader_fxo_precise_5306 = mad(asfloat(r3.xyxx), float4(0.5f, 0.5f, 0.0f, 0.0f), asfloat(r3.zwzz));
                o1.xy = (fxo_shader_fxo_precise_5306).xy;
                o1.zw = ((-asfloat(r3.xxxy))).zw;
                precise float4 fxo_shader_fxo_precise_5491 = v3.xyxx + float4(distortion_UV_Speed_Amount.x, distortion_UV_Speed_Amount.y, distortion_UV_Speed_Amount.z, distortion_UV_Speed_Amount.w).xyxx;
                o2.xy = (fxo_shader_fxo_precise_5491).xy;
                r1.x = asuint(((1.0f).xxxx)).x;
                r3.x = asuint((dot(float4(g_sh9[0].x, g_sh9[0].y, g_sh9[0].z, g_sh9[0].w).xyzw.xyzw, asfloat(r1.xyzw).xyzw).xxxx)).x;
                r3.y = asuint((dot(float4(g_sh9[1].x, g_sh9[1].y, g_sh9[1].z, g_sh9[1].w).xyzw.xyzw, asfloat(r1.xyzw).xyzw).xxxx)).y;
                r3.z = asuint((dot(float4(g_sh9[2].x, g_sh9[2].y, g_sh9[2].z, g_sh9[2].w).xyzw.xyzw, asfloat(r1.xyzw).xyzw).xxxx)).z;
                r1.xyz = asuint((max(asfloat(r3.xyzx), float4(1e-04f, 1e-04f, 1e-04f, 0.0f)))).xyz;
            }
        }
    }
    if (fxo_selection2 == true) {
        if (fxo_selection1 == true) {
            if (fxo_selection0 == true) {
                precise float4 fxo_shader_fxo_precise_6307 = asfloat(r1.xyzx) * float4(lightMultipliers.x, lightMultipliers.y, lightMultipliers.z, lightMultipliers.w).zzzz;
                r1.xyz = asuint((fxo_shader_fxo_precise_6307)).xyz;
                precise float4 fxo_shader_fxo_precise_6504 = mad(float4(lightMultipliers.x, lightMultipliers.y, lightMultipliers.z, lightMultipliers.w).yyyy, float4(g_sunLight.m_color.x, g_sunLight.m_color.y, g_sunLight.m_color.z, g_sunLight.m_color.w).xyzx, asfloat(r1.xyzx));
                r1.xyz = asuint((fxo_shader_fxo_precise_6504)).xyz;
                precise float4 fxo_shader_fxo_precise_6806 = asfloat(r1.xyzx) + float4(selfIllumLight.x, selfIllumLight.y, selfIllumLight.z, g_visibilityTunnelCompensation).xyzx;
                r1.xyz = asuint((fxo_shader_fxo_precise_6806)).xyz;
                precise float4 fxo_shader_fxo_precise_7009 = asfloat(r1.xyzx) * asfloat(r2.xyzx);
                r2.xyz = asuint((fxo_shader_fxo_precise_7009)).xyz;
                precise float4 fxo_shader_fxo_precise_7131 = asfloat(r2.xyzw) * float4(TintlColor.x, TintlColor.y, TintlColor.z, TintlColor.w).xyzw;
                o3.xyzw = (fxo_shader_fxo_precise_7131).xyzw;
                precise float4 fxo_shader_fxo_precise_7298 = asfloat(r0.xzxz) + (-float4(g_fogParams.m_innerBB.x, g_fogParams.m_innerBB.y, g_fogParams.m_innerBB.z, g_fogParams.m_innerBB.w).xyzw);
                r1.xyzw = asuint((fxo_shader_fxo_precise_7298)).xyzw;
                precise float4 fxo_shader_fxo_precise_7520 = saturate(asfloat(r1.xyzw) * float4(g_fogParams.m_outerBB.x, g_fogParams.m_outerBB.y, g_fogParams.m_outerBB.z, g_fogParams.m_outerBB.w).xyzw);
                r1.xyzw = asuint((fxo_shader_fxo_precise_7520)).xyzw;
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
                precise float4 fxo_shader_fxo_precise_1859 = mad(float4(g_time.x, g_time.y, g_time.z, g_time.w).xxxx, float4(diffuseUVSpeedAlphaOffset.x, diffuseUVSpeedAlphaOffset.y, diffuseUVSpeedAlphaOffset.z, diffuseUVSpeedAlphaOffset.w).xyxx, v3.xyxx);
                r1.xy = asuint((fxo_shader_fxo_precise_1859)).xy;
                precise float4 fxo_shader_fxo_precise_2138 = (-v2.wwww) + float4(diffuseUVSpeedAlphaOffset.x, diffuseUVSpeedAlphaOffset.y, diffuseUVSpeedAlphaOffset.z, diffuseUVSpeedAlphaOffset.w).zzzz;
                r0.w = asuint((fxo_shader_fxo_precise_2138)).w;
                precise float4 fxo_shader_fxo_precise_2361 = abs(asfloat(r0.wwww)) * float4(distortion_UV_Speed_Amount.x, distortion_UV_Speed_Amount.y, distortion_UV_Speed_Amount.z, distortion_UV_Speed_Amount.w).zzzw;
                r1.zw = asuint((fxo_shader_fxo_precise_2361)).zw;
                precise float4 fxo_shader_fxo_precise_2601 = mad(asfloat(r1.zwzz), float4(0.5f, 0.5f, 0.0f, 0.0f), asfloat(r1.xyxx));
                o1.xy = (fxo_shader_fxo_precise_2601).xy;
                o1.zw = ((-asfloat(r1.zzzw))).zw;
                precise float4 fxo_shader_fxo_precise_2783 = mad(float4(g_time.x, g_time.y, g_time.z, g_time.w).xxxx, float4(distortion_UV_Speed_Amount.x, distortion_UV_Speed_Amount.y, distortion_UV_Speed_Amount.z, distortion_UV_Speed_Amount.w).xyxx, v3.xyxx);
                o2.xy = (fxo_shader_fxo_precise_2783).xy;
                r1.y = (asuint(v1.xxxx) >> ((8u).xxxx & 31u)).y;
                r1.z = (asuint(v1.xxxx) >> ((16u).xxxx & 31u)).z;
                r1.xy = (r1.yzyy & uint4(255u, 255u, 0u, 0u)).xy;
                r1.yz = asuint((float4(r1.xxyx))).yz;
                r0.w = (asuint(v1.xxxx) & (255u).xxxx).w;
                r1.x = asuint((float4(r0.wwww))).x;
                precise float4 fxo_shader_fxo_precise_3347 = mad(asfloat(r1.xyzx), float4(0.007874016f, 0.007874016f, 0.007874016f, 0.0f), float4(-1.0f, -1.0f, -1.0f, 0.0f));
                r1.xyz = asuint((fxo_shader_fxo_precise_3347)).xyz;
                precise float4 fxo_shader_fxo_precise_3513 = asfloat(r1.yyyy) * float4(g_world[1][0], g_world[1][1], g_world[1][2], g_world[1][3]).yzxy;
                r2.xyz = asuint((fxo_shader_fxo_precise_3513)).xyz;
                precise float4 fxo_shader_fxo_precise_3690 = mad(asfloat(r1.xxxx), float4(g_world[0][0], g_world[0][1], g_world[0][2], g_world[0][3]).yzyx, asfloat(r2.xyxz));
                r1.xyw = asuint((fxo_shader_fxo_precise_3690)).xyw;
                precise float4 fxo_shader_fxo_precise_3889 = mad(asfloat(r1.zzzz), float4(g_world[2][0], g_world[2][1], g_world[2][2], g_world[2][3]).yzxy, asfloat(r1.xywx));
                r1.xyz = asuint((fxo_shader_fxo_precise_3889)).xyz;
                r0.w = asuint((dot(asfloat(r1.xyzx).xyz, asfloat(r1.xyzx).xyz).xxxx)).w;
                r0.w = asuint((rsqrt(asfloat(r0.wwww)))).w;
                precise float4 fxo_shader_fxo_precise_4213 = asfloat(r0.wwww) * asfloat(r1.xxyz);
                r1.yzw = asuint((fxo_shader_fxo_precise_4213)).yzw;
                r1.x = asuint(((1.0f).xxxx)).x;
                r2.x = asuint((dot(float4(g_sh9[0].x, g_sh9[0].y, g_sh9[0].z, g_sh9[0].w).xyzw.xyzw, asfloat(r1.xyzw).xyzw).xxxx)).x;
                r2.y = asuint((dot(float4(g_sh9[1].x, g_sh9[1].y, g_sh9[1].z, g_sh9[1].w).xyzw.xyzw, asfloat(r1.xyzw).xyzw).xxxx)).y;
                r2.z = asuint((dot(float4(g_sh9[2].x, g_sh9[2].y, g_sh9[2].z, g_sh9[2].w).xyzw.xyzw, asfloat(r1.xyzw).xyzw).xxxx)).z;
                r1.xyz = asuint((max(asfloat(r2.xyzx), float4(1e-04f, 1e-04f, 1e-04f, 0.0f)))).xyz;
                precise float4 fxo_shader_fxo_precise_4819 = asfloat(r1.xyzx) * float4(lightMultipliers.x, lightMultipliers.y, lightMultipliers.z, lightMultipliers.w).zzzz;
                r1.xyz = asuint((fxo_shader_fxo_precise_4819)).xyz;
                precise float4 fxo_shader_fxo_precise_5016 = mad(float4(lightMultipliers.x, lightMultipliers.y, lightMultipliers.z, lightMultipliers.w).yyyy, float4(g_sunLight.m_color.x, g_sunLight.m_color.y, g_sunLight.m_color.z, g_sunLight.m_color.w).xyzx, asfloat(r1.xyzx));
                r1.xyz = asuint((fxo_shader_fxo_precise_5016)).xyz;
                precise float4 fxo_shader_fxo_precise_5318 = asfloat(r1.xyzx) + float4(selfIllumLight.x, selfIllumLight.y, selfIllumLight.z, g_visibilityTunnelCompensation).xyzx;
                r1.xyz = asuint((fxo_shader_fxo_precise_5318)).xyz;
                precise float4 fxo_shader_fxo_precise_5521 = asfloat(r1.xyzx) * v2.xyzx;
                r1.xyz = asuint((fxo_shader_fxo_precise_5521)).xyz;
                r1.w = asuint((v2.wwww)).w;
                precise float4 fxo_shader_fxo_precise_5666 = asfloat(r1.xyzw) * float4(TintlColor.x, TintlColor.y, TintlColor.z, TintlColor.w).xyzw;
                o3.xyzw = (fxo_shader_fxo_precise_5666).xyzw;
                precise float4 fxo_shader_fxo_precise_5833 = asfloat(r0.xzxz) + (-float4(g_fogParams.m_innerBB.x, g_fogParams.m_innerBB.y, g_fogParams.m_innerBB.z, g_fogParams.m_innerBB.w).xyzw);
                r1.xyzw = asuint((fxo_shader_fxo_precise_5833)).xyzw;
                precise float4 fxo_shader_fxo_precise_6055 = saturate(asfloat(r1.xyzw) * float4(g_fogParams.m_outerBB.x, g_fogParams.m_outerBB.y, g_fogParams.m_outerBB.z, g_fogParams.m_outerBB.w).xyzw);
                r1.xyzw = asuint((fxo_shader_fxo_precise_6055)).xyzw;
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
                r1.y = (asuint(v1.xxxx) >> ((8u).xxxx & 31u)).y;
                r1.z = (asuint(v1.xxxx) >> ((16u).xxxx & 31u)).z;
                r1.xy = (r1.yzyy & uint4(255u, 255u, 0u, 0u)).xy;
                r1.yz = asuint((float4(r1.xxyx))).yz;
                r0.w = (asuint(v1.xxxx) & (255u).xxxx).w;
                r1.x = asuint((float4(r0.wwww))).x;
                precise float4 fxo_shader_fxo_precise_2148 = mad(asfloat(r1.xyzx), float4(0.007874016f, 0.007874016f, 0.007874016f, 0.0f), float4(-1.0f, -1.0f, -1.0f, 0.0f));
                r1.xyz = asuint((fxo_shader_fxo_precise_2148)).xyz;
                precise float4 fxo_shader_fxo_precise_2312 = asfloat(r1.yyyy) * float4(g_world[1][0], g_world[1][1], g_world[1][2], g_world[1][3]).xyzx;
                r2.xyz = asuint((fxo_shader_fxo_precise_2312)).xyz;
                precise float4 fxo_shader_fxo_precise_2489 = mad(asfloat(r1.xxxx), float4(g_world[0][0], g_world[0][1], g_world[0][2], g_world[0][3]).xyxz, asfloat(r2.xyxz));
                r1.xyw = asuint((fxo_shader_fxo_precise_2489)).xyw;
                precise float4 fxo_shader_fxo_precise_2688 = mad(asfloat(r1.zzzz), float4(g_world[2][0], g_world[2][1], g_world[2][2], g_world[2][3]).xyzx, asfloat(r1.xywx));
                r1.xyz = asuint((fxo_shader_fxo_precise_2688)).xyz;
                r0.w = asuint((dot(asfloat(r1.xyzx).xyz, asfloat(r1.xyzx).xyz).xxxx)).w;
                r0.w = asuint((rsqrt(asfloat(r0.wwww)))).w;
                precise float4 fxo_shader_fxo_precise_3012 = asfloat(r0.wwww) * asfloat(r1.xyzx);
                r1.xyz = asuint((fxo_shader_fxo_precise_3012)).xyz;
                precise float4 fxo_shader_fxo_precise_3134 = (-asfloat(r0.xyzx)) + float4(g_cameraPos.x, g_cameraPos.y, g_cameraPos.z, g_cameraPos.w).xyzx;
                r2.xyz = asuint((fxo_shader_fxo_precise_3134)).xyz;
                r0.w = asuint((dot(asfloat(r2.xyzx).xyz, asfloat(r2.xyzx).xyz).xxxx)).w;
                r0.w = asuint((rsqrt(asfloat(r0.wwww)))).w;
                precise float4 fxo_shader_fxo_precise_3439 = asfloat(r0.wwww) * asfloat(r2.xyzx);
                r2.xyz = asuint((fxo_shader_fxo_precise_3439)).xyz;
                r0.w = asuint((dot(asfloat(r2.xyzx).xyz, asfloat(r1.xyzx).xyz).xxxx)).w;
                precise float4 fxo_shader_fxo_precise_3638 = (-abs(asfloat(r0.wwww))) + (1.0f).xxxx;
                r0.w = asuint((fxo_shader_fxo_precise_3638)).w;
                r0.w = asuint((log2(asfloat(r0.wwww)))).w;
                precise float4 fxo_shader_fxo_precise_3805 = asfloat(r0.wwww) * float4(alphaFadeAmountFresnel.x, alphaFadeAmountFresnel.y, alphaFadeAmountFresnel.z, alphaFadeAmountFresnel.w).zzzz;
                r0.w = asuint((fxo_shader_fxo_precise_3805)).w;
                r0.w = asuint((exp2(asfloat(r0.wwww)))).w;
                precise float4 fxo_shader_fxo_precise_4069 = (-v2.xyzx) + float4(FreshnelColor.x, FreshnelColor.y, FreshnelColor.z, FreshnelColor.w).xyzx;
                r1.xyz = asuint((fxo_shader_fxo_precise_4069)).xyz;
                precise float4 fxo_shader_fxo_precise_4248 = mad((-v2.wwww), float4(alphaFadeAmountFresnel.x, alphaFadeAmountFresnel.y, alphaFadeAmountFresnel.z, alphaFadeAmountFresnel.w).wwww, (-v2.wwww));
                r1.w = asuint((fxo_shader_fxo_precise_4248)).w;
                precise float4 fxo_shader_fxo_precise_4475 = mad(asfloat(r0.wwww), asfloat(r1.xyzw), v2.xyzw);
                r1.xyzw = asuint((fxo_shader_fxo_precise_4475)).xyzw;
                precise float4 fxo_shader_fxo_precise_4612 = (-asfloat(r1.wwww)) + float4(diffuseUVSpeedAlphaOffset.x, diffuseUVSpeedAlphaOffset.y, diffuseUVSpeedAlphaOffset.z, diffuseUVSpeedAlphaOffset.w).zzzz;
                r0.w = asuint((fxo_shader_fxo_precise_4612)).w;
                precise float4 fxo_shader_fxo_precise_4844 = asfloat(r1.xyzw) * float4(TintlColor.x, TintlColor.y, TintlColor.z, TintlColor.w).xyzw;
                o3.xyzw = (fxo_shader_fxo_precise_4844).xyzw;
                precise float4 fxo_shader_fxo_precise_5011 = abs(asfloat(r0.wwww)) * float4(distortion_UV_Speed_Amount.x, distortion_UV_Speed_Amount.y, distortion_UV_Speed_Amount.z, distortion_UV_Speed_Amount.w).zwzz;
                r1.xy = asuint((fxo_shader_fxo_precise_5011)).xy;
                precise float4 fxo_shader_fxo_precise_5251 = mad(float4(g_time.x, g_time.y, g_time.z, g_time.w).xxxx, float4(diffuseUVSpeedAlphaOffset.x, diffuseUVSpeedAlphaOffset.y, diffuseUVSpeedAlphaOffset.z, diffuseUVSpeedAlphaOffset.w).xxxy, v3.xxxy);
                r1.zw = asuint((fxo_shader_fxo_precise_5251)).zw;
                precise float4 fxo_shader_fxo_precise_5530 = mad(asfloat(r1.xyxx), float4(0.5f, 0.5f, 0.0f, 0.0f), asfloat(r1.zwzz));
                o1.xy = (fxo_shader_fxo_precise_5530).xy;
                o1.zw = ((-asfloat(r1.xxxy))).zw;
                precise float4 fxo_shader_fxo_precise_5715 = mad(float4(g_time.x, g_time.y, g_time.z, g_time.w).xxxx, float4(distortion_UV_Speed_Amount.x, distortion_UV_Speed_Amount.y, distortion_UV_Speed_Amount.z, distortion_UV_Speed_Amount.w).xyxx, v3.xyxx);
                o2.xy = (fxo_shader_fxo_precise_5715).xy;
                precise float4 fxo_shader_fxo_precise_5990 = asfloat(r0.xzxz) + (-float4(g_fogParams.m_innerBB.x, g_fogParams.m_innerBB.y, g_fogParams.m_innerBB.z, g_fogParams.m_innerBB.w).xyzw);
                r1.xyzw = asuint((fxo_shader_fxo_precise_5990)).xyzw;
                precise float4 fxo_shader_fxo_precise_6212 = saturate(asfloat(r1.xyzw) * float4(g_fogParams.m_outerBB.x, g_fogParams.m_outerBB.y, g_fogParams.m_outerBB.z, g_fogParams.m_outerBB.w).xyzw);
                r1.xyzw = asuint((fxo_shader_fxo_precise_6212)).xyzw;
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
                precise float4 fxo_shader_fxo_precise_1859 = mad(float4(g_time.x, g_time.y, g_time.z, g_time.w).xxxx, float4(diffuseUVSpeedAlphaOffset.x, diffuseUVSpeedAlphaOffset.y, diffuseUVSpeedAlphaOffset.z, diffuseUVSpeedAlphaOffset.w).xyxx, v3.xyxx);
                r1.xy = asuint((fxo_shader_fxo_precise_1859)).xy;
                precise float4 fxo_shader_fxo_precise_2138 = (-v2.wwww) + float4(diffuseUVSpeedAlphaOffset.x, diffuseUVSpeedAlphaOffset.y, diffuseUVSpeedAlphaOffset.z, diffuseUVSpeedAlphaOffset.w).zzzz;
                r0.w = asuint((fxo_shader_fxo_precise_2138)).w;
                precise float4 fxo_shader_fxo_precise_2361 = abs(asfloat(r0.wwww)) * float4(distortion_UV_Speed_Amount.x, distortion_UV_Speed_Amount.y, distortion_UV_Speed_Amount.z, distortion_UV_Speed_Amount.w).zzzw;
                r1.zw = asuint((fxo_shader_fxo_precise_2361)).zw;
                precise float4 fxo_shader_fxo_precise_2601 = mad(asfloat(r1.zwzz), float4(0.5f, 0.5f, 0.0f, 0.0f), asfloat(r1.xyxx));
                o1.xy = (fxo_shader_fxo_precise_2601).xy;
                o1.zw = ((-asfloat(r1.zzzw))).zw;
                precise float4 fxo_shader_fxo_precise_2783 = mad(float4(g_time.x, g_time.y, g_time.z, g_time.w).xxxx, float4(distortion_UV_Speed_Amount.x, distortion_UV_Speed_Amount.y, distortion_UV_Speed_Amount.z, distortion_UV_Speed_Amount.w).xyxx, v3.xyxx);
                o2.xy = (fxo_shader_fxo_precise_2783).xy;
                precise float4 fxo_shader_fxo_precise_3058 = v2.xyzw * float4(TintlColor.x, TintlColor.y, TintlColor.z, TintlColor.w).xyzw;
                o3.xyzw = (fxo_shader_fxo_precise_3058).xyzw;
                precise float4 fxo_shader_fxo_precise_3216 = asfloat(r0.xzxz) + (-float4(g_fogParams.m_innerBB.x, g_fogParams.m_innerBB.y, g_fogParams.m_innerBB.z, g_fogParams.m_innerBB.w).xyzw);
                r1.xyzw = asuint((fxo_shader_fxo_precise_3216)).xyzw;
                precise float4 fxo_shader_fxo_precise_3438 = saturate(asfloat(r1.xyzw) * float4(g_fogParams.m_outerBB.x, g_fogParams.m_outerBB.y, g_fogParams.m_outerBB.z, g_fogParams.m_outerBB.w).xyzw);
                r1.xyzw = asuint((fxo_shader_fxo_precise_3438)).xyzw;
            }
        }
    }
    else {
        if (fxo_selection1 == true) {
            if (fxo_selection0 == true) {
                precise float4 fxo_shader_fxo_precise_6193 = asfloat(r1.xyzx) * float4(lightMultipliers.x, lightMultipliers.y, lightMultipliers.z, lightMultipliers.w).zzzz;
                r1.xyz = asuint((fxo_shader_fxo_precise_6193)).xyz;
                precise float4 fxo_shader_fxo_precise_6390 = mad(float4(lightMultipliers.x, lightMultipliers.y, lightMultipliers.z, lightMultipliers.w).yyyy, float4(g_sunLight.m_color.x, g_sunLight.m_color.y, g_sunLight.m_color.z, g_sunLight.m_color.w).xyzx, asfloat(r1.xyzx));
                r1.xyz = asuint((fxo_shader_fxo_precise_6390)).xyz;
                precise float4 fxo_shader_fxo_precise_6692 = asfloat(r1.xyzx) + float4(selfIllumLight.x, selfIllumLight.y, selfIllumLight.z, g_visibilityTunnelCompensation).xyzx;
                r1.xyz = asuint((fxo_shader_fxo_precise_6692)).xyz;
                precise float4 fxo_shader_fxo_precise_6895 = asfloat(r1.xyzx) * asfloat(r2.xyzx);
                r2.xyz = asuint((fxo_shader_fxo_precise_6895)).xyz;
                precise float4 fxo_shader_fxo_precise_7017 = asfloat(r2.xyzw) * float4(TintlColor.x, TintlColor.y, TintlColor.z, TintlColor.w).xyzw;
                o3.xyzw = (fxo_shader_fxo_precise_7017).xyzw;
                precise float4 fxo_shader_fxo_precise_7184 = asfloat(r0.xzxz) + (-float4(g_fogParams.m_innerBB.x, g_fogParams.m_innerBB.y, g_fogParams.m_innerBB.z, g_fogParams.m_innerBB.w).xyzw);
                r1.xyzw = asuint((fxo_shader_fxo_precise_7184)).xyzw;
                precise float4 fxo_shader_fxo_precise_7406 = saturate(asfloat(r1.xyzw) * float4(g_fogParams.m_outerBB.x, g_fogParams.m_outerBB.y, g_fogParams.m_outerBB.z, g_fogParams.m_outerBB.w).xyzw);
                r1.xyzw = asuint((fxo_shader_fxo_precise_7406)).xyzw;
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
                precise float4 fxo_shader_fxo_precise_1859 = v3.xyxx + float4(diffuseUVSpeedAlphaOffset.x, diffuseUVSpeedAlphaOffset.y, diffuseUVSpeedAlphaOffset.z, diffuseUVSpeedAlphaOffset.w).xyxx;
                r1.xy = asuint((fxo_shader_fxo_precise_1859)).xy;
                precise float4 fxo_shader_fxo_precise_2081 = (-v2.wwww) + float4(diffuseUVSpeedAlphaOffset.x, diffuseUVSpeedAlphaOffset.y, diffuseUVSpeedAlphaOffset.z, diffuseUVSpeedAlphaOffset.w).zzzz;
                r0.w = asuint((fxo_shader_fxo_precise_2081)).w;
                precise float4 fxo_shader_fxo_precise_2304 = abs(asfloat(r0.wwww)) * float4(distortion_UV_Speed_Amount.x, distortion_UV_Speed_Amount.y, distortion_UV_Speed_Amount.z, distortion_UV_Speed_Amount.w).zzzw;
                r1.zw = asuint((fxo_shader_fxo_precise_2304)).zw;
                precise float4 fxo_shader_fxo_precise_2544 = mad(asfloat(r1.zwzz), float4(0.5f, 0.5f, 0.0f, 0.0f), asfloat(r1.xyxx));
                o1.xy = (fxo_shader_fxo_precise_2544).xy;
                o1.zw = ((-asfloat(r1.zzzw))).zw;
                precise float4 fxo_shader_fxo_precise_2726 = v3.xyxx + float4(distortion_UV_Speed_Amount.x, distortion_UV_Speed_Amount.y, distortion_UV_Speed_Amount.z, distortion_UV_Speed_Amount.w).xyxx;
                o2.xy = (fxo_shader_fxo_precise_2726).xy;
                r1.y = (asuint(v1.xxxx) >> ((8u).xxxx & 31u)).y;
                r1.z = (asuint(v1.xxxx) >> ((16u).xxxx & 31u)).z;
                r1.xy = (r1.yzyy & uint4(255u, 255u, 0u, 0u)).xy;
                r1.yz = asuint((float4(r1.xxyx))).yz;
                r0.w = (asuint(v1.xxxx) & (255u).xxxx).w;
                r1.x = asuint((float4(r0.wwww))).x;
                precise float4 fxo_shader_fxo_precise_3233 = mad(asfloat(r1.xyzx), float4(0.007874016f, 0.007874016f, 0.007874016f, 0.0f), float4(-1.0f, -1.0f, -1.0f, 0.0f));
                r1.xyz = asuint((fxo_shader_fxo_precise_3233)).xyz;
                precise float4 fxo_shader_fxo_precise_3399 = asfloat(r1.yyyy) * float4(g_world[1][0], g_world[1][1], g_world[1][2], g_world[1][3]).yzxy;
                r2.xyz = asuint((fxo_shader_fxo_precise_3399)).xyz;
                precise float4 fxo_shader_fxo_precise_3576 = mad(asfloat(r1.xxxx), float4(g_world[0][0], g_world[0][1], g_world[0][2], g_world[0][3]).yzyx, asfloat(r2.xyxz));
                r1.xyw = asuint((fxo_shader_fxo_precise_3576)).xyw;
                precise float4 fxo_shader_fxo_precise_3775 = mad(asfloat(r1.zzzz), float4(g_world[2][0], g_world[2][1], g_world[2][2], g_world[2][3]).yzxy, asfloat(r1.xywx));
                r1.xyz = asuint((fxo_shader_fxo_precise_3775)).xyz;
                r0.w = asuint((dot(asfloat(r1.xyzx).xyz, asfloat(r1.xyzx).xyz).xxxx)).w;
                r0.w = asuint((rsqrt(asfloat(r0.wwww)))).w;
                precise float4 fxo_shader_fxo_precise_4099 = asfloat(r0.wwww) * asfloat(r1.xxyz);
                r1.yzw = asuint((fxo_shader_fxo_precise_4099)).yzw;
                r1.x = asuint(((1.0f).xxxx)).x;
                r2.x = asuint((dot(float4(g_sh9[0].x, g_sh9[0].y, g_sh9[0].z, g_sh9[0].w).xyzw.xyzw, asfloat(r1.xyzw).xyzw).xxxx)).x;
                r2.y = asuint((dot(float4(g_sh9[1].x, g_sh9[1].y, g_sh9[1].z, g_sh9[1].w).xyzw.xyzw, asfloat(r1.xyzw).xyzw).xxxx)).y;
                r2.z = asuint((dot(float4(g_sh9[2].x, g_sh9[2].y, g_sh9[2].z, g_sh9[2].w).xyzw.xyzw, asfloat(r1.xyzw).xyzw).xxxx)).z;
                r1.xyz = asuint((max(asfloat(r2.xyzx), float4(1e-04f, 1e-04f, 1e-04f, 0.0f)))).xyz;
                precise float4 fxo_shader_fxo_precise_4705 = asfloat(r1.xyzx) * float4(lightMultipliers.x, lightMultipliers.y, lightMultipliers.z, lightMultipliers.w).zzzz;
                r1.xyz = asuint((fxo_shader_fxo_precise_4705)).xyz;
                precise float4 fxo_shader_fxo_precise_4902 = mad(float4(lightMultipliers.x, lightMultipliers.y, lightMultipliers.z, lightMultipliers.w).yyyy, float4(g_sunLight.m_color.x, g_sunLight.m_color.y, g_sunLight.m_color.z, g_sunLight.m_color.w).xyzx, asfloat(r1.xyzx));
                r1.xyz = asuint((fxo_shader_fxo_precise_4902)).xyz;
                precise float4 fxo_shader_fxo_precise_5204 = asfloat(r1.xyzx) + float4(selfIllumLight.x, selfIllumLight.y, selfIllumLight.z, g_visibilityTunnelCompensation).xyzx;
                r1.xyz = asuint((fxo_shader_fxo_precise_5204)).xyz;
                precise float4 fxo_shader_fxo_precise_5407 = asfloat(r1.xyzx) * v2.xyzx;
                r1.xyz = asuint((fxo_shader_fxo_precise_5407)).xyz;
                r1.w = asuint((v2.wwww)).w;
                precise float4 fxo_shader_fxo_precise_5552 = asfloat(r1.xyzw) * float4(TintlColor.x, TintlColor.y, TintlColor.z, TintlColor.w).xyzw;
                o3.xyzw = (fxo_shader_fxo_precise_5552).xyzw;
                precise float4 fxo_shader_fxo_precise_5719 = asfloat(r0.xzxz) + (-float4(g_fogParams.m_innerBB.x, g_fogParams.m_innerBB.y, g_fogParams.m_innerBB.z, g_fogParams.m_innerBB.w).xyzw);
                r1.xyzw = asuint((fxo_shader_fxo_precise_5719)).xyzw;
                precise float4 fxo_shader_fxo_precise_5941 = saturate(asfloat(r1.xyzw) * float4(g_fogParams.m_outerBB.x, g_fogParams.m_outerBB.y, g_fogParams.m_outerBB.z, g_fogParams.m_outerBB.w).xyzw);
                r1.xyzw = asuint((fxo_shader_fxo_precise_5941)).xyzw;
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
                r1.y = (asuint(v1.xxxx) >> ((8u).xxxx & 31u)).y;
                r1.z = (asuint(v1.xxxx) >> ((16u).xxxx & 31u)).z;
                r1.xy = (r1.yzyy & uint4(255u, 255u, 0u, 0u)).xy;
                r1.yz = asuint((float4(r1.xxyx))).yz;
                r0.w = (asuint(v1.xxxx) & (255u).xxxx).w;
                r1.x = asuint((float4(r0.wwww))).x;
                precise float4 fxo_shader_fxo_precise_2148 = mad(asfloat(r1.xyzx), float4(0.007874016f, 0.007874016f, 0.007874016f, 0.0f), float4(-1.0f, -1.0f, -1.0f, 0.0f));
                r1.xyz = asuint((fxo_shader_fxo_precise_2148)).xyz;
                precise float4 fxo_shader_fxo_precise_2312 = asfloat(r1.yyyy) * float4(g_world[1][0], g_world[1][1], g_world[1][2], g_world[1][3]).xyzx;
                r2.xyz = asuint((fxo_shader_fxo_precise_2312)).xyz;
                precise float4 fxo_shader_fxo_precise_2489 = mad(asfloat(r1.xxxx), float4(g_world[0][0], g_world[0][1], g_world[0][2], g_world[0][3]).xyxz, asfloat(r2.xyxz));
                r1.xyw = asuint((fxo_shader_fxo_precise_2489)).xyw;
                precise float4 fxo_shader_fxo_precise_2688 = mad(asfloat(r1.zzzz), float4(g_world[2][0], g_world[2][1], g_world[2][2], g_world[2][3]).xyzx, asfloat(r1.xywx));
                r1.xyz = asuint((fxo_shader_fxo_precise_2688)).xyz;
                r0.w = asuint((dot(asfloat(r1.xyzx).xyz, asfloat(r1.xyzx).xyz).xxxx)).w;
                r0.w = asuint((rsqrt(asfloat(r0.wwww)))).w;
                precise float4 fxo_shader_fxo_precise_3012 = asfloat(r0.wwww) * asfloat(r1.xyzx);
                r1.xyz = asuint((fxo_shader_fxo_precise_3012)).xyz;
                precise float4 fxo_shader_fxo_precise_3134 = (-asfloat(r0.xyzx)) + float4(g_cameraPos.x, g_cameraPos.y, g_cameraPos.z, g_cameraPos.w).xyzx;
                r2.xyz = asuint((fxo_shader_fxo_precise_3134)).xyz;
                r0.w = asuint((dot(asfloat(r2.xyzx).xyz, asfloat(r2.xyzx).xyz).xxxx)).w;
                r0.w = asuint((rsqrt(asfloat(r0.wwww)))).w;
                precise float4 fxo_shader_fxo_precise_3439 = asfloat(r0.wwww) * asfloat(r2.xyzx);
                r2.xyz = asuint((fxo_shader_fxo_precise_3439)).xyz;
                r0.w = asuint((dot(asfloat(r2.xyzx).xyz, asfloat(r1.xyzx).xyz).xxxx)).w;
                precise float4 fxo_shader_fxo_precise_3638 = (-abs(asfloat(r0.wwww))) + (1.0f).xxxx;
                r0.w = asuint((fxo_shader_fxo_precise_3638)).w;
                r0.w = asuint((log2(asfloat(r0.wwww)))).w;
                precise float4 fxo_shader_fxo_precise_3805 = asfloat(r0.wwww) * float4(alphaFadeAmountFresnel.x, alphaFadeAmountFresnel.y, alphaFadeAmountFresnel.z, alphaFadeAmountFresnel.w).zzzz;
                r0.w = asuint((fxo_shader_fxo_precise_3805)).w;
                r0.w = asuint((exp2(asfloat(r0.wwww)))).w;
                precise float4 fxo_shader_fxo_precise_4069 = (-v2.xyzx) + float4(FreshnelColor.x, FreshnelColor.y, FreshnelColor.z, FreshnelColor.w).xyzx;
                r1.xyz = asuint((fxo_shader_fxo_precise_4069)).xyz;
                precise float4 fxo_shader_fxo_precise_4248 = mad((-v2.wwww), float4(alphaFadeAmountFresnel.x, alphaFadeAmountFresnel.y, alphaFadeAmountFresnel.z, alphaFadeAmountFresnel.w).wwww, (-v2.wwww));
                r1.w = asuint((fxo_shader_fxo_precise_4248)).w;
                precise float4 fxo_shader_fxo_precise_4475 = mad(asfloat(r0.wwww), asfloat(r1.xyzw), v2.xyzw);
                r1.xyzw = asuint((fxo_shader_fxo_precise_4475)).xyzw;
                precise float4 fxo_shader_fxo_precise_4612 = (-asfloat(r1.wwww)) + float4(diffuseUVSpeedAlphaOffset.x, diffuseUVSpeedAlphaOffset.y, diffuseUVSpeedAlphaOffset.z, diffuseUVSpeedAlphaOffset.w).zzzz;
                r0.w = asuint((fxo_shader_fxo_precise_4612)).w;
                precise float4 fxo_shader_fxo_precise_4844 = asfloat(r1.xyzw) * float4(TintlColor.x, TintlColor.y, TintlColor.z, TintlColor.w).xyzw;
                o3.xyzw = (fxo_shader_fxo_precise_4844).xyzw;
                precise float4 fxo_shader_fxo_precise_5011 = abs(asfloat(r0.wwww)) * float4(distortion_UV_Speed_Amount.x, distortion_UV_Speed_Amount.y, distortion_UV_Speed_Amount.z, distortion_UV_Speed_Amount.w).zwzz;
                r1.xy = asuint((fxo_shader_fxo_precise_5011)).xy;
                precise float4 fxo_shader_fxo_precise_5251 = v3.xxxy + float4(diffuseUVSpeedAlphaOffset.x, diffuseUVSpeedAlphaOffset.y, diffuseUVSpeedAlphaOffset.z, diffuseUVSpeedAlphaOffset.w).xxxy;
                r1.zw = asuint((fxo_shader_fxo_precise_5251)).zw;
                precise float4 fxo_shader_fxo_precise_5473 = mad(asfloat(r1.xyxx), float4(0.5f, 0.5f, 0.0f, 0.0f), asfloat(r1.zwzz));
                o1.xy = (fxo_shader_fxo_precise_5473).xy;
                o1.zw = ((-asfloat(r1.xxxy))).zw;
                precise float4 fxo_shader_fxo_precise_5658 = v3.xyxx + float4(distortion_UV_Speed_Amount.x, distortion_UV_Speed_Amount.y, distortion_UV_Speed_Amount.z, distortion_UV_Speed_Amount.w).xyxx;
                o2.xy = (fxo_shader_fxo_precise_5658).xy;
                precise float4 fxo_shader_fxo_precise_5876 = asfloat(r0.xzxz) + (-float4(g_fogParams.m_innerBB.x, g_fogParams.m_innerBB.y, g_fogParams.m_innerBB.z, g_fogParams.m_innerBB.w).xyzw);
                r1.xyzw = asuint((fxo_shader_fxo_precise_5876)).xyzw;
                precise float4 fxo_shader_fxo_precise_6098 = saturate(asfloat(r1.xyzw) * float4(g_fogParams.m_outerBB.x, g_fogParams.m_outerBB.y, g_fogParams.m_outerBB.z, g_fogParams.m_outerBB.w).xyzw);
                r1.xyzw = asuint((fxo_shader_fxo_precise_6098)).xyzw;
                r1.xy = asuint((max(asfloat(r1.ywyy), asfloat(r1.xzxx)))).xy;
                r0.w = asuint((max(asfloat(r1.yyyy), asfloat(r1.xxxx)))).w;
                precise float4 fxo_shader_fxo_precise_6457 = mad((-asfloat(r0.yyyy)), (0.001f).xxxx, float4(g_fogParams.m_scatterStartEnabled.x, g_fogParams.m_scatterStartEnabled.y, g_fogParams.m_scatterStartEnabled.z, g_fogParams.m_scatterStartEnabled.w).zzzz);
                r1.x = asuint((fxo_shader_fxo_precise_6457)).x;
                precise float4 fxo_shader_fxo_precise_6738 = saturate(asfloat(r1.xxxx) * float4(g_fogParams.m_scatterStartEnabled.x, g_fogParams.m_scatterStartEnabled.y, g_fogParams.m_scatterStartEnabled.z, g_fogParams.m_scatterStartEnabled.w).wwww);
                r1.x = asuint((fxo_shader_fxo_precise_6738)).x;
                precise float4 fxo_shader_fxo_precise_7009 = asfloat(r0.wwww) * asfloat(r1.xxxx);
                r0.w = asuint((fxo_shader_fxo_precise_7009)).w;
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
                precise float4 fxo_shader_fxo_precise_1859 = v3.xyxx + float4(diffuseUVSpeedAlphaOffset.x, diffuseUVSpeedAlphaOffset.y, diffuseUVSpeedAlphaOffset.z, diffuseUVSpeedAlphaOffset.w).xyxx;
                r1.xy = asuint((fxo_shader_fxo_precise_1859)).xy;
                precise float4 fxo_shader_fxo_precise_2081 = (-v2.wwww) + float4(diffuseUVSpeedAlphaOffset.x, diffuseUVSpeedAlphaOffset.y, diffuseUVSpeedAlphaOffset.z, diffuseUVSpeedAlphaOffset.w).zzzz;
                r0.w = asuint((fxo_shader_fxo_precise_2081)).w;
                precise float4 fxo_shader_fxo_precise_2304 = abs(asfloat(r0.wwww)) * float4(distortion_UV_Speed_Amount.x, distortion_UV_Speed_Amount.y, distortion_UV_Speed_Amount.z, distortion_UV_Speed_Amount.w).zzzw;
                r1.zw = asuint((fxo_shader_fxo_precise_2304)).zw;
                precise float4 fxo_shader_fxo_precise_2544 = mad(asfloat(r1.zwzz), float4(0.5f, 0.5f, 0.0f, 0.0f), asfloat(r1.xyxx));
                o1.xy = (fxo_shader_fxo_precise_2544).xy;
                o1.zw = ((-asfloat(r1.zzzw))).zw;
                precise float4 fxo_shader_fxo_precise_2726 = v3.xyxx + float4(distortion_UV_Speed_Amount.x, distortion_UV_Speed_Amount.y, distortion_UV_Speed_Amount.z, distortion_UV_Speed_Amount.w).xyxx;
                o2.xy = (fxo_shader_fxo_precise_2726).xy;
                precise float4 fxo_shader_fxo_precise_2944 = v2.xyzw * float4(TintlColor.x, TintlColor.y, TintlColor.z, TintlColor.w).xyzw;
                o3.xyzw = (fxo_shader_fxo_precise_2944).xyzw;
                precise float4 fxo_shader_fxo_precise_3102 = asfloat(r0.xzxz) + (-float4(g_fogParams.m_innerBB.x, g_fogParams.m_innerBB.y, g_fogParams.m_innerBB.z, g_fogParams.m_innerBB.w).xyzw);
                r1.xyzw = asuint((fxo_shader_fxo_precise_3102)).xyzw;
                precise float4 fxo_shader_fxo_precise_3324 = saturate(asfloat(r1.xyzw) * float4(g_fogParams.m_outerBB.x, g_fogParams.m_outerBB.y, g_fogParams.m_outerBB.z, g_fogParams.m_outerBB.w).xyzw);
                r1.xyzw = asuint((fxo_shader_fxo_precise_3324)).xyzw;
            }
        }
    }
    if (fxo_selection2 == true) {
        if (fxo_selection1 == true) {
            if (fxo_selection0 == true) {
                r1.xy = asuint((max(asfloat(r1.ywyy), asfloat(r1.xzxx)))).xy;
                r0.w = asuint((max(asfloat(r1.yyyy), asfloat(r1.xxxx)))).w;
                precise float4 fxo_shader_fxo_precise_7879 = mad((-asfloat(r0.yyyy)), (0.001f).xxxx, float4(g_fogParams.m_scatterStartEnabled.x, g_fogParams.m_scatterStartEnabled.y, g_fogParams.m_scatterStartEnabled.z, g_fogParams.m_scatterStartEnabled.w).zzzz);
                r1.x = asuint((fxo_shader_fxo_precise_7879)).x;
                precise float4 fxo_shader_fxo_precise_8160 = saturate(asfloat(r1.xxxx) * float4(g_fogParams.m_scatterStartEnabled.x, g_fogParams.m_scatterStartEnabled.y, g_fogParams.m_scatterStartEnabled.z, g_fogParams.m_scatterStartEnabled.w).wwww);
                r1.x = asuint((fxo_shader_fxo_precise_8160)).x;
                precise float4 fxo_shader_fxo_precise_8431 = asfloat(r0.wwww) * asfloat(r1.xxxx);
                r0.w = asuint((fxo_shader_fxo_precise_8431)).w;
            }
            else {
                r1.xy = asuint((max(asfloat(r1.ywyy), asfloat(r1.xzxx)))).xy;
                r0.w = asuint((max(asfloat(r1.yyyy), asfloat(r1.xxxx)))).w;
                precise float4 fxo_shader_fxo_precise_6414 = mad((-asfloat(r0.yyyy)), (0.001f).xxxx, float4(g_fogParams.m_scatterStartEnabled.x, g_fogParams.m_scatterStartEnabled.y, g_fogParams.m_scatterStartEnabled.z, g_fogParams.m_scatterStartEnabled.w).zzzz);
                r1.x = asuint((fxo_shader_fxo_precise_6414)).x;
                precise float4 fxo_shader_fxo_precise_6695 = saturate(asfloat(r1.xxxx) * float4(g_fogParams.m_scatterStartEnabled.x, g_fogParams.m_scatterStartEnabled.y, g_fogParams.m_scatterStartEnabled.z, g_fogParams.m_scatterStartEnabled.w).wwww);
                r1.x = asuint((fxo_shader_fxo_precise_6695)).x;
                precise float4 fxo_shader_fxo_precise_6966 = asfloat(r0.wwww) * asfloat(r1.xxxx);
                r0.w = asuint((fxo_shader_fxo_precise_6966)).w;
            }
        }
        else {
            if (fxo_selection0 == true) {
                r1.xy = asuint((max(asfloat(r1.ywyy), asfloat(r1.xzxx)))).xy;
                r0.w = asuint((max(asfloat(r1.yyyy), asfloat(r1.xxxx)))).w;
                precise float4 fxo_shader_fxo_precise_6571 = mad((-asfloat(r0.yyyy)), (0.001f).xxxx, float4(g_fogParams.m_scatterStartEnabled.x, g_fogParams.m_scatterStartEnabled.y, g_fogParams.m_scatterStartEnabled.z, g_fogParams.m_scatterStartEnabled.w).zzzz);
                r1.x = asuint((fxo_shader_fxo_precise_6571)).x;
                precise float4 fxo_shader_fxo_precise_6852 = saturate(asfloat(r1.xxxx) * float4(g_fogParams.m_scatterStartEnabled.x, g_fogParams.m_scatterStartEnabled.y, g_fogParams.m_scatterStartEnabled.z, g_fogParams.m_scatterStartEnabled.w).wwww);
                r1.x = asuint((fxo_shader_fxo_precise_6852)).x;
                precise float4 fxo_shader_fxo_precise_7123 = asfloat(r0.wwww) * asfloat(r1.xxxx);
                r0.w = asuint((fxo_shader_fxo_precise_7123)).w;
            }
            else {
                r1.xy = asuint((max(asfloat(r1.ywyy), asfloat(r1.xzxx)))).xy;
                r0.w = asuint((max(asfloat(r1.yyyy), asfloat(r1.xxxx)))).w;
                precise float4 fxo_shader_fxo_precise_3797 = mad((-asfloat(r0.yyyy)), (0.001f).xxxx, float4(g_fogParams.m_scatterStartEnabled.x, g_fogParams.m_scatterStartEnabled.y, g_fogParams.m_scatterStartEnabled.z, g_fogParams.m_scatterStartEnabled.w).zzzz);
                r1.x = asuint((fxo_shader_fxo_precise_3797)).x;
                precise float4 fxo_shader_fxo_precise_4077 = saturate(asfloat(r1.xxxx) * float4(g_fogParams.m_scatterStartEnabled.x, g_fogParams.m_scatterStartEnabled.y, g_fogParams.m_scatterStartEnabled.z, g_fogParams.m_scatterStartEnabled.w).wwww);
                r1.x = asuint((fxo_shader_fxo_precise_4077)).x;
                precise float4 fxo_shader_fxo_precise_4348 = asfloat(r0.wwww) * asfloat(r1.xxxx);
                r0.w = asuint((fxo_shader_fxo_precise_4348)).w;
            }
        }
    }
    else {
        if (fxo_selection1 == true) {
            if (fxo_selection0 == true) {
                r1.xy = asuint((max(asfloat(r1.ywyy), asfloat(r1.xzxx)))).xy;
                r0.w = asuint((max(asfloat(r1.yyyy), asfloat(r1.xxxx)))).w;
                precise float4 fxo_shader_fxo_precise_7765 = mad((-asfloat(r0.yyyy)), (0.001f).xxxx, float4(g_fogParams.m_scatterStartEnabled.x, g_fogParams.m_scatterStartEnabled.y, g_fogParams.m_scatterStartEnabled.z, g_fogParams.m_scatterStartEnabled.w).zzzz);
                r1.x = asuint((fxo_shader_fxo_precise_7765)).x;
                precise float4 fxo_shader_fxo_precise_8046 = saturate(asfloat(r1.xxxx) * float4(g_fogParams.m_scatterStartEnabled.x, g_fogParams.m_scatterStartEnabled.y, g_fogParams.m_scatterStartEnabled.z, g_fogParams.m_scatterStartEnabled.w).wwww);
                r1.x = asuint((fxo_shader_fxo_precise_8046)).x;
                precise float4 fxo_shader_fxo_precise_8317 = asfloat(r0.wwww) * asfloat(r1.xxxx);
                r0.w = asuint((fxo_shader_fxo_precise_8317)).w;
            }
            else {
                r1.xy = asuint((max(asfloat(r1.ywyy), asfloat(r1.xzxx)))).xy;
                r0.w = asuint((max(asfloat(r1.yyyy), asfloat(r1.xxxx)))).w;
                precise float4 fxo_shader_fxo_precise_6300 = mad((-asfloat(r0.yyyy)), (0.001f).xxxx, float4(g_fogParams.m_scatterStartEnabled.x, g_fogParams.m_scatterStartEnabled.y, g_fogParams.m_scatterStartEnabled.z, g_fogParams.m_scatterStartEnabled.w).zzzz);
                r1.x = asuint((fxo_shader_fxo_precise_6300)).x;
                precise float4 fxo_shader_fxo_precise_6581 = saturate(asfloat(r1.xxxx) * float4(g_fogParams.m_scatterStartEnabled.x, g_fogParams.m_scatterStartEnabled.y, g_fogParams.m_scatterStartEnabled.z, g_fogParams.m_scatterStartEnabled.w).wwww);
                r1.x = asuint((fxo_shader_fxo_precise_6581)).x;
                precise float4 fxo_shader_fxo_precise_6852 = asfloat(r0.wwww) * asfloat(r1.xxxx);
                r0.w = asuint((fxo_shader_fxo_precise_6852)).w;
            }
        }
        else {
            if (fxo_selection0 == false) {
                r1.xy = asuint((max(asfloat(r1.ywyy), asfloat(r1.xzxx)))).xy;
                r0.w = asuint((max(asfloat(r1.yyyy), asfloat(r1.xxxx)))).w;
                precise float4 fxo_shader_fxo_precise_3683 = mad((-asfloat(r0.yyyy)), (0.001f).xxxx, float4(g_fogParams.m_scatterStartEnabled.x, g_fogParams.m_scatterStartEnabled.y, g_fogParams.m_scatterStartEnabled.z, g_fogParams.m_scatterStartEnabled.w).zzzz);
                r1.x = asuint((fxo_shader_fxo_precise_3683)).x;
                precise float4 fxo_shader_fxo_precise_3963 = saturate(asfloat(r1.xxxx) * float4(g_fogParams.m_scatterStartEnabled.x, g_fogParams.m_scatterStartEnabled.y, g_fogParams.m_scatterStartEnabled.z, g_fogParams.m_scatterStartEnabled.w).wwww);
                r1.x = asuint((fxo_shader_fxo_precise_3963)).x;
                precise float4 fxo_shader_fxo_precise_4234 = asfloat(r0.wwww) * asfloat(r1.xxxx);
                r0.w = asuint((fxo_shader_fxo_precise_4234)).w;
            }
        }
    }
    r1.x = asuint((asfloat((float4(0.0f, 0.0f, 0.0f, 0.0f) != float4(g_fogParams.m_colorEdgeFog.x, g_fogParams.m_colorEdgeFog.y, g_fogParams.m_colorEdgeFog.z, g_fogParams.m_colorEdgeFog.w).wwww) ? 0xffffffffu : 0u))).x;
    r0.w = (r0.wwww & r1.xxxx).w;
    if (fxo_selection2 == true) {
        if (fxo_selection1 == true) {
            if (fxo_selection0 == true) {
                precise float4 fxo_shader_fxo_precise_8803 = asfloat(r0.xyzx) + (-float4(g_cameraPos.x, g_cameraPos.y, g_cameraPos.z, g_cameraPos.w).xyzx);
                r1.xyz = asuint((fxo_shader_fxo_precise_8803)).xyz;
            }
            else {
                precise float4 fxo_shader_fxo_precise_7338 = asfloat(r0.xyzx) + (-float4(g_cameraPos.x, g_cameraPos.y, g_cameraPos.z, g_cameraPos.w).xyzx);
                r1.xyz = asuint((fxo_shader_fxo_precise_7338)).xyz;
            }
        }
        else {
            if (fxo_selection0 == true) {
                precise float4 fxo_shader_fxo_precise_7495 = asfloat(r0.xyzx) + (-float4(g_cameraPos.x, g_cameraPos.y, g_cameraPos.z, g_cameraPos.w).xyzx);
                r1.xyz = asuint((fxo_shader_fxo_precise_7495)).xyz;
            }
            else {
                precise float4 fxo_shader_fxo_precise_4716 = asfloat(r0.xyzx) + (-float4(g_cameraPos.x, g_cameraPos.y, g_cameraPos.z, g_cameraPos.w).xyzx);
                r1.xyz = asuint((fxo_shader_fxo_precise_4716)).xyz;
            }
        }
    }
    else {
        if (fxo_selection1 == true) {
            if (fxo_selection0 == true) {
                precise float4 fxo_shader_fxo_precise_8689 = asfloat(r0.xyzx) + (-float4(g_cameraPos.x, g_cameraPos.y, g_cameraPos.z, g_cameraPos.w).xyzx);
                r1.xyz = asuint((fxo_shader_fxo_precise_8689)).xyz;
            }
            else {
                precise float4 fxo_shader_fxo_precise_7224 = asfloat(r0.xyzx) + (-float4(g_cameraPos.x, g_cameraPos.y, g_cameraPos.z, g_cameraPos.w).xyzx);
                r1.xyz = asuint((fxo_shader_fxo_precise_7224)).xyz;
            }
        }
        else {
            if (fxo_selection0 == true) {
                precise float4 fxo_shader_fxo_precise_7381 = asfloat(r0.xyzx) + (-float4(g_cameraPos.x, g_cameraPos.y, g_cameraPos.z, g_cameraPos.w).xyzx);
                r1.xyz = asuint((fxo_shader_fxo_precise_7381)).xyz;
            }
            else {
                precise float4 fxo_shader_fxo_precise_4602 = asfloat(r0.xyzx) + (-float4(g_cameraPos.x, g_cameraPos.y, g_cameraPos.z, g_cameraPos.w).xyzx);
                r1.xyz = asuint((fxo_shader_fxo_precise_4602)).xyz;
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
                precise float4 fxo_shader_fxo_precise_9275 = asfloat(r0.xxxx) * float4(g_fogParams.m_densityHeightFalloffDistance.x, g_fogParams.m_densityHeightFalloffDistance.y, g_fogParams.m_densityHeightFalloffDistance.z, g_fogParams.m_densityHeightFalloffDistance.w).yyyy;
                r0.x = asuint((fxo_shader_fxo_precise_9275)).x;
            }
            else {
                precise float4 fxo_shader_fxo_precise_7810 = asfloat(r0.xxxx) * float4(g_fogParams.m_densityHeightFalloffDistance.x, g_fogParams.m_densityHeightFalloffDistance.y, g_fogParams.m_densityHeightFalloffDistance.z, g_fogParams.m_densityHeightFalloffDistance.w).yyyy;
                r0.x = asuint((fxo_shader_fxo_precise_7810)).x;
            }
        }
        else {
            if (fxo_selection0 == true) {
                precise float4 fxo_shader_fxo_precise_7967 = asfloat(r0.xxxx) * float4(g_fogParams.m_densityHeightFalloffDistance.x, g_fogParams.m_densityHeightFalloffDistance.y, g_fogParams.m_densityHeightFalloffDistance.z, g_fogParams.m_densityHeightFalloffDistance.w).yyyy;
                r0.x = asuint((fxo_shader_fxo_precise_7967)).x;
            }
            else {
                precise float4 fxo_shader_fxo_precise_5187 = asfloat(r0.xxxx) * float4(g_fogParams.m_densityHeightFalloffDistance.x, g_fogParams.m_densityHeightFalloffDistance.y, g_fogParams.m_densityHeightFalloffDistance.z, g_fogParams.m_densityHeightFalloffDistance.w).yyyy;
                r0.x = asuint((fxo_shader_fxo_precise_5187)).x;
            }
        }
    }
    else {
        if (fxo_selection1 == true) {
            if (fxo_selection0 == true) {
                precise float4 fxo_shader_fxo_precise_9161 = asfloat(r0.xxxx) * float4(g_fogParams.m_densityHeightFalloffDistance.x, g_fogParams.m_densityHeightFalloffDistance.y, g_fogParams.m_densityHeightFalloffDistance.z, g_fogParams.m_densityHeightFalloffDistance.w).yyyy;
                r0.x = asuint((fxo_shader_fxo_precise_9161)).x;
            }
            else {
                precise float4 fxo_shader_fxo_precise_7696 = asfloat(r0.xxxx) * float4(g_fogParams.m_densityHeightFalloffDistance.x, g_fogParams.m_densityHeightFalloffDistance.y, g_fogParams.m_densityHeightFalloffDistance.z, g_fogParams.m_densityHeightFalloffDistance.w).yyyy;
                r0.x = asuint((fxo_shader_fxo_precise_7696)).x;
            }
        }
        else {
            if (fxo_selection0 == true) {
                precise float4 fxo_shader_fxo_precise_7853 = asfloat(r0.xxxx) * float4(g_fogParams.m_densityHeightFalloffDistance.x, g_fogParams.m_densityHeightFalloffDistance.y, g_fogParams.m_densityHeightFalloffDistance.z, g_fogParams.m_densityHeightFalloffDistance.w).yyyy;
                r0.x = asuint((fxo_shader_fxo_precise_7853)).x;
            }
            else {
                precise float4 fxo_shader_fxo_precise_5073 = asfloat(r0.xxxx) * float4(g_fogParams.m_densityHeightFalloffDistance.x, g_fogParams.m_densityHeightFalloffDistance.y, g_fogParams.m_densityHeightFalloffDistance.z, g_fogParams.m_densityHeightFalloffDistance.w).yyyy;
                r0.x = asuint((fxo_shader_fxo_precise_5073)).x;
            }
        }
    }
    r0.z = asuint((exp2((-asfloat(r0.xxxx))))).z;
    if (fxo_selection2 == true) {
        if (fxo_selection1 == true) {
            if (fxo_selection0 == true) {
                precise float4 fxo_shader_fxo_precise_9622 = (-asfloat(r0.zzzz)) + (1.0f).xxxx;
                r0.z = asuint((fxo_shader_fxo_precise_9622)).z;
                precise float4 fxo_shader_fxo_precise_9738 = asfloat(r0.zzzz) * float4(g_fogParamsView.x, g_fogParamsView.y, g_fogParamsView.z, g_fogParamsView.w).xxxx;
                r0.z = asuint((fxo_shader_fxo_precise_9738)).z;
                precise float4 fxo_shader_fxo_precise_9927 = asfloat(r0.zzzz) / asfloat(r0.xxxx);
                r0.x = asuint((fxo_shader_fxo_precise_9927)).x;
            }
            else {
                precise float4 fxo_shader_fxo_precise_8157 = (-asfloat(r0.zzzz)) + (1.0f).xxxx;
                r0.z = asuint((fxo_shader_fxo_precise_8157)).z;
                precise float4 fxo_shader_fxo_precise_8273 = asfloat(r0.zzzz) * float4(g_fogParamsView.x, g_fogParamsView.y, g_fogParamsView.z, g_fogParamsView.w).xxxx;
                r0.z = asuint((fxo_shader_fxo_precise_8273)).z;
                precise float4 fxo_shader_fxo_precise_8462 = asfloat(r0.zzzz) / asfloat(r0.xxxx);
                r0.x = asuint((fxo_shader_fxo_precise_8462)).x;
            }
        }
        else {
            if (fxo_selection0 == true) {
                precise float4 fxo_shader_fxo_precise_8314 = (-asfloat(r0.zzzz)) + (1.0f).xxxx;
                r0.z = asuint((fxo_shader_fxo_precise_8314)).z;
                precise float4 fxo_shader_fxo_precise_8430 = asfloat(r0.zzzz) * float4(g_fogParamsView.x, g_fogParamsView.y, g_fogParamsView.z, g_fogParamsView.w).xxxx;
                r0.z = asuint((fxo_shader_fxo_precise_8430)).z;
                precise float4 fxo_shader_fxo_precise_8619 = asfloat(r0.zzzz) / asfloat(r0.xxxx);
                r0.x = asuint((fxo_shader_fxo_precise_8619)).x;
            }
            else {
                precise float4 fxo_shader_fxo_precise_5534 = (-asfloat(r0.zzzz)) + (1.0f).xxxx;
                r0.z = asuint((fxo_shader_fxo_precise_5534)).z;
                precise float4 fxo_shader_fxo_precise_5650 = asfloat(r0.zzzz) * float4(g_fogParamsView.x, g_fogParamsView.y, g_fogParamsView.z, g_fogParamsView.w).xxxx;
                r0.z = asuint((fxo_shader_fxo_precise_5650)).z;
                precise float4 fxo_shader_fxo_precise_5839 = asfloat(r0.zzzz) / asfloat(r0.xxxx);
                r0.x = asuint((fxo_shader_fxo_precise_5839)).x;
            }
        }
    }
    else {
        if (fxo_selection1 == true) {
            if (fxo_selection0 == true) {
                precise float4 fxo_shader_fxo_precise_9508 = (-asfloat(r0.zzzz)) + (1.0f).xxxx;
                r0.z = asuint((fxo_shader_fxo_precise_9508)).z;
                precise float4 fxo_shader_fxo_precise_9624 = asfloat(r0.zzzz) * float4(g_fogParamsView.x, g_fogParamsView.y, g_fogParamsView.z, g_fogParamsView.w).xxxx;
                r0.z = asuint((fxo_shader_fxo_precise_9624)).z;
                precise float4 fxo_shader_fxo_precise_9813 = asfloat(r0.zzzz) / asfloat(r0.xxxx);
                r0.x = asuint((fxo_shader_fxo_precise_9813)).x;
            }
            else {
                precise float4 fxo_shader_fxo_precise_8043 = (-asfloat(r0.zzzz)) + (1.0f).xxxx;
                r0.z = asuint((fxo_shader_fxo_precise_8043)).z;
                precise float4 fxo_shader_fxo_precise_8159 = asfloat(r0.zzzz) * float4(g_fogParamsView.x, g_fogParamsView.y, g_fogParamsView.z, g_fogParamsView.w).xxxx;
                r0.z = asuint((fxo_shader_fxo_precise_8159)).z;
                precise float4 fxo_shader_fxo_precise_8348 = asfloat(r0.zzzz) / asfloat(r0.xxxx);
                r0.x = asuint((fxo_shader_fxo_precise_8348)).x;
            }
        }
        else {
            if (fxo_selection0 == true) {
                precise float4 fxo_shader_fxo_precise_8200 = (-asfloat(r0.zzzz)) + (1.0f).xxxx;
                r0.z = asuint((fxo_shader_fxo_precise_8200)).z;
                precise float4 fxo_shader_fxo_precise_8316 = asfloat(r0.zzzz) * float4(g_fogParamsView.x, g_fogParamsView.y, g_fogParamsView.z, g_fogParamsView.w).xxxx;
                r0.z = asuint((fxo_shader_fxo_precise_8316)).z;
                precise float4 fxo_shader_fxo_precise_8505 = asfloat(r0.zzzz) / asfloat(r0.xxxx);
                r0.x = asuint((fxo_shader_fxo_precise_8505)).x;
            }
            else {
                precise float4 fxo_shader_fxo_precise_5420 = (-asfloat(r0.zzzz)) + (1.0f).xxxx;
                r0.z = asuint((fxo_shader_fxo_precise_5420)).z;
                precise float4 fxo_shader_fxo_precise_5536 = asfloat(r0.zzzz) * float4(g_fogParamsView.x, g_fogParamsView.y, g_fogParamsView.z, g_fogParamsView.w).xxxx;
                r0.z = asuint((fxo_shader_fxo_precise_5536)).z;
                precise float4 fxo_shader_fxo_precise_5725 = asfloat(r0.zzzz) / asfloat(r0.xxxx);
                r0.x = asuint((fxo_shader_fxo_precise_5725)).x;
            }
        }
    }
    r0.z = asuint((rsqrt(asfloat(r0.yyyy)))).z;
    if (fxo_selection2 == true) {
        if (fxo_selection1 == true) {
            if (fxo_selection0 == true) {
                precise float4 fxo_shader_fxo_precise_10093 = mad(asfloat(r0.yyyy), asfloat(r0.zzzz), (-float4(g_fogParams.m_densityHeightFalloffDistance.x, g_fogParams.m_densityHeightFalloffDistance.y, g_fogParams.m_densityHeightFalloffDistance.z, g_fogParams.m_densityHeightFalloffDistance.w).zzzz));
                r0.y = asuint((fxo_shader_fxo_precise_10093)).y;
            }
            else {
                precise float4 fxo_shader_fxo_precise_8628 = mad(asfloat(r0.yyyy), asfloat(r0.zzzz), (-float4(g_fogParams.m_densityHeightFalloffDistance.x, g_fogParams.m_densityHeightFalloffDistance.y, g_fogParams.m_densityHeightFalloffDistance.z, g_fogParams.m_densityHeightFalloffDistance.w).zzzz));
                r0.y = asuint((fxo_shader_fxo_precise_8628)).y;
            }
        }
        else {
            if (fxo_selection0 == true) {
                precise float4 fxo_shader_fxo_precise_8785 = mad(asfloat(r0.yyyy), asfloat(r0.zzzz), (-float4(g_fogParams.m_densityHeightFalloffDistance.x, g_fogParams.m_densityHeightFalloffDistance.y, g_fogParams.m_densityHeightFalloffDistance.z, g_fogParams.m_densityHeightFalloffDistance.w).zzzz));
                r0.y = asuint((fxo_shader_fxo_precise_8785)).y;
            }
            else {
                precise float4 fxo_shader_fxo_precise_6005 = mad(asfloat(r0.yyyy), asfloat(r0.zzzz), (-float4(g_fogParams.m_densityHeightFalloffDistance.x, g_fogParams.m_densityHeightFalloffDistance.y, g_fogParams.m_densityHeightFalloffDistance.z, g_fogParams.m_densityHeightFalloffDistance.w).zzzz));
                r0.y = asuint((fxo_shader_fxo_precise_6005)).y;
            }
        }
    }
    else {
        if (fxo_selection1 == true) {
            if (fxo_selection0 == true) {
                precise float4 fxo_shader_fxo_precise_9979 = mad(asfloat(r0.yyyy), asfloat(r0.zzzz), (-float4(g_fogParams.m_densityHeightFalloffDistance.x, g_fogParams.m_densityHeightFalloffDistance.y, g_fogParams.m_densityHeightFalloffDistance.z, g_fogParams.m_densityHeightFalloffDistance.w).zzzz));
                r0.y = asuint((fxo_shader_fxo_precise_9979)).y;
            }
            else {
                precise float4 fxo_shader_fxo_precise_8514 = mad(asfloat(r0.yyyy), asfloat(r0.zzzz), (-float4(g_fogParams.m_densityHeightFalloffDistance.x, g_fogParams.m_densityHeightFalloffDistance.y, g_fogParams.m_densityHeightFalloffDistance.z, g_fogParams.m_densityHeightFalloffDistance.w).zzzz));
                r0.y = asuint((fxo_shader_fxo_precise_8514)).y;
            }
        }
        else {
            if (fxo_selection0 == true) {
                precise float4 fxo_shader_fxo_precise_8671 = mad(asfloat(r0.yyyy), asfloat(r0.zzzz), (-float4(g_fogParams.m_densityHeightFalloffDistance.x, g_fogParams.m_densityHeightFalloffDistance.y, g_fogParams.m_densityHeightFalloffDistance.z, g_fogParams.m_densityHeightFalloffDistance.w).zzzz));
                r0.y = asuint((fxo_shader_fxo_precise_8671)).y;
            }
            else {
                precise float4 fxo_shader_fxo_precise_5891 = mad(asfloat(r0.yyyy), asfloat(r0.zzzz), (-float4(g_fogParams.m_densityHeightFalloffDistance.x, g_fogParams.m_densityHeightFalloffDistance.y, g_fogParams.m_densityHeightFalloffDistance.z, g_fogParams.m_densityHeightFalloffDistance.w).zzzz));
                r0.y = asuint((fxo_shader_fxo_precise_5891)).y;
            }
        }
    }
    r0.y = asuint((max(asfloat(r0.yyyy), (0.0f).xxxx))).y;
    if (fxo_selection2 == true) {
        if (fxo_selection1 == true) {
            if (fxo_selection0 == true) {
                precise float4 fxo_shader_fxo_precise_10476 = asfloat(r0.yyyy) * asfloat(r0.xxxx);
                r0.x = asuint((fxo_shader_fxo_precise_10476)).x;
            }
            else {
                precise float4 fxo_shader_fxo_precise_9009 = asfloat(r0.yyyy) * asfloat(r0.xxxx);
                r0.x = asuint((fxo_shader_fxo_precise_9009)).x;
            }
        }
        else {
            if (fxo_selection0 == true) {
                precise float4 fxo_shader_fxo_precise_9166 = asfloat(r0.yyyy) * asfloat(r0.xxxx);
                r0.x = asuint((fxo_shader_fxo_precise_9166)).x;
            }
            else {
                precise float4 fxo_shader_fxo_precise_6386 = asfloat(r0.yyyy) * asfloat(r0.xxxx);
                r0.x = asuint((fxo_shader_fxo_precise_6386)).x;
            }
        }
    }
    else {
        if (fxo_selection1 == true) {
            if (fxo_selection0 == true) {
                precise float4 fxo_shader_fxo_precise_10360 = asfloat(r0.yyyy) * asfloat(r0.xxxx);
                r0.x = asuint((fxo_shader_fxo_precise_10360)).x;
            }
            else {
                precise float4 fxo_shader_fxo_precise_8895 = asfloat(r0.yyyy) * asfloat(r0.xxxx);
                r0.x = asuint((fxo_shader_fxo_precise_8895)).x;
            }
        }
        else {
            if (fxo_selection0 == true) {
                precise float4 fxo_shader_fxo_precise_9052 = asfloat(r0.yyyy) * asfloat(r0.xxxx);
                r0.x = asuint((fxo_shader_fxo_precise_9052)).x;
            }
            else {
                precise float4 fxo_shader_fxo_precise_6272 = asfloat(r0.yyyy) * asfloat(r0.xxxx);
                r0.x = asuint((fxo_shader_fxo_precise_6272)).x;
            }
        }
    }
    r0.x = asuint((exp2((-asfloat(r0.xxxx))))).x;
    r0.x = asuint((min(asfloat(r0.xxxx), (1.0f).xxxx))).x;
    if (fxo_selection2 == true) {
        if (fxo_selection1 == true) {
            if (fxo_selection0 == true) {
                precise float4 fxo_shader_fxo_precise_10705 = (-asfloat(r0.xxxx)) + (1.0f).xxxx;
                r0.x = asuint((fxo_shader_fxo_precise_10705)).x;
                precise float4 fxo_shader_fxo_precise_10823 = (-asfloat(r0.xxxx)) + (1.0f).xxxx;
                r0.y = asuint((fxo_shader_fxo_precise_10823)).y;
                precise float4 fxo_shader_fxo_precise_10941 = mad(asfloat(r0.wwww), asfloat(r0.yyyy), asfloat(r0.xxxx));
                r0.x = asuint((fxo_shader_fxo_precise_10941)).x;
                precise float4 fxo_shader_fxo_precise_11083 = asfloat(r0.xxxx) * float4(g_fogParams.m_colorEdgeFog.x, g_fogParams.m_colorEdgeFog.y, g_fogParams.m_colorEdgeFog.z, g_fogParams.m_colorEdgeFog.w).xxyz;
                r0.yzw = asuint((fxo_shader_fxo_precise_11083)).yzw;
                precise float4 fxo_shader_fxo_precise_11322 = mad((-asfloat(r0.xxxx)), float4(g_fogParams.m_scatterStartEnabled.x, g_fogParams.m_scatterStartEnabled.y, g_fogParams.m_scatterStartEnabled.z, g_fogParams.m_scatterStartEnabled.w).yyyy, (1.0f).xxxx);
                r1.w = asuint((fxo_shader_fxo_precise_11322)).w;
                precise float4 fxo_shader_fxo_precise_11605 = asfloat(r0.yzwy) * float4(g_fogParams.m_scatterStartEnabled.x, g_fogParams.m_scatterStartEnabled.y, g_fogParams.m_scatterStartEnabled.z, g_fogParams.m_scatterStartEnabled.w).yyyy;
                r1.xyz = asuint((fxo_shader_fxo_precise_11605)).xyz;
                precise float4 fxo_shader_fxo_precise_11872 = mad(asfloat(r1.xyzx), float4(g_localFogForwardParams.x, g_localFogForwardParams.y, g_localFogForwardParams.z, g_localFogForwardParams.w).wwww, float4(g_localFogForwardParams.x, g_localFogForwardParams.y, g_localFogForwardParams.z, g_localFogForwardParams.w).xyzx);
                r0.xyz = asuint((fxo_shader_fxo_precise_11872)).xyz;
                precise float4 fxo_shader_fxo_precise_12224 = asfloat(r1.wwww) * float4(g_localFogForwardParams.x, g_localFogForwardParams.y, g_localFogForwardParams.z, g_localFogForwardParams.w).wwww;
                r0.w = asuint((fxo_shader_fxo_precise_12224)).w;
            }
            else {
                precise float4 fxo_shader_fxo_precise_9236 = (-asfloat(r0.xxxx)) + (1.0f).xxxx;
                r0.x = asuint((fxo_shader_fxo_precise_9236)).x;
                precise float4 fxo_shader_fxo_precise_9352 = (-asfloat(r0.xxxx)) + (1.0f).xxxx;
                r0.y = asuint((fxo_shader_fxo_precise_9352)).y;
                precise float4 fxo_shader_fxo_precise_9468 = mad(asfloat(r0.wwww), asfloat(r0.yyyy), asfloat(r0.xxxx));
                r0.x = asuint((fxo_shader_fxo_precise_9468)).x;
                precise float4 fxo_shader_fxo_precise_9608 = asfloat(r0.xxxx) * float4(g_fogParams.m_colorEdgeFog.x, g_fogParams.m_colorEdgeFog.y, g_fogParams.m_colorEdgeFog.z, g_fogParams.m_colorEdgeFog.w).xxyz;
                r0.yzw = asuint((fxo_shader_fxo_precise_9608)).yzw;
                precise float4 fxo_shader_fxo_precise_9845 = mad((-asfloat(r0.xxxx)), float4(g_fogParams.m_scatterStartEnabled.x, g_fogParams.m_scatterStartEnabled.y, g_fogParams.m_scatterStartEnabled.z, g_fogParams.m_scatterStartEnabled.w).yyyy, (1.0f).xxxx);
                r1.w = asuint((fxo_shader_fxo_precise_9845)).w;
                precise float4 fxo_shader_fxo_precise_10126 = asfloat(r0.yzwy) * float4(g_fogParams.m_scatterStartEnabled.x, g_fogParams.m_scatterStartEnabled.y, g_fogParams.m_scatterStartEnabled.z, g_fogParams.m_scatterStartEnabled.w).yyyy;
                r1.xyz = asuint((fxo_shader_fxo_precise_10126)).xyz;
                precise float4 fxo_shader_fxo_precise_10393 = mad(asfloat(r1.xyzx), float4(g_localFogForwardParams.x, g_localFogForwardParams.y, g_localFogForwardParams.z, g_localFogForwardParams.w).wwww, float4(g_localFogForwardParams.x, g_localFogForwardParams.y, g_localFogForwardParams.z, g_localFogForwardParams.w).xyzx);
                r0.xyz = asuint((fxo_shader_fxo_precise_10393)).xyz;
                precise float4 fxo_shader_fxo_precise_10745 = asfloat(r1.wwww) * float4(g_localFogForwardParams.x, g_localFogForwardParams.y, g_localFogForwardParams.z, g_localFogForwardParams.w).wwww;
                r0.w = asuint((fxo_shader_fxo_precise_10745)).w;
            }
        }
        else {
            if (fxo_selection0 == true) {
                precise float4 fxo_shader_fxo_precise_9393 = (-asfloat(r0.xxxx)) + (1.0f).xxxx;
                r0.x = asuint((fxo_shader_fxo_precise_9393)).x;
                precise float4 fxo_shader_fxo_precise_9509 = (-asfloat(r0.xxxx)) + (1.0f).xxxx;
                r0.y = asuint((fxo_shader_fxo_precise_9509)).y;
                precise float4 fxo_shader_fxo_precise_9625 = mad(asfloat(r0.wwww), asfloat(r0.yyyy), asfloat(r0.xxxx));
                r0.x = asuint((fxo_shader_fxo_precise_9625)).x;
                precise float4 fxo_shader_fxo_precise_9765 = asfloat(r0.xxxx) * float4(g_fogParams.m_colorEdgeFog.x, g_fogParams.m_colorEdgeFog.y, g_fogParams.m_colorEdgeFog.z, g_fogParams.m_colorEdgeFog.w).xxyz;
                r0.yzw = asuint((fxo_shader_fxo_precise_9765)).yzw;
                precise float4 fxo_shader_fxo_precise_10002 = mad((-asfloat(r0.xxxx)), float4(g_fogParams.m_scatterStartEnabled.x, g_fogParams.m_scatterStartEnabled.y, g_fogParams.m_scatterStartEnabled.z, g_fogParams.m_scatterStartEnabled.w).yyyy, (1.0f).xxxx);
                r1.w = asuint((fxo_shader_fxo_precise_10002)).w;
                precise float4 fxo_shader_fxo_precise_10285 = asfloat(r0.yzwy) * float4(g_fogParams.m_scatterStartEnabled.x, g_fogParams.m_scatterStartEnabled.y, g_fogParams.m_scatterStartEnabled.z, g_fogParams.m_scatterStartEnabled.w).yyyy;
                r1.xyz = asuint((fxo_shader_fxo_precise_10285)).xyz;
                precise float4 fxo_shader_fxo_precise_10552 = mad(asfloat(r1.xyzx), float4(g_localFogForwardParams.x, g_localFogForwardParams.y, g_localFogForwardParams.z, g_localFogForwardParams.w).wwww, float4(g_localFogForwardParams.x, g_localFogForwardParams.y, g_localFogForwardParams.z, g_localFogForwardParams.w).xyzx);
                r0.xyz = asuint((fxo_shader_fxo_precise_10552)).xyz;
                precise float4 fxo_shader_fxo_precise_10904 = asfloat(r1.wwww) * float4(g_localFogForwardParams.x, g_localFogForwardParams.y, g_localFogForwardParams.z, g_localFogForwardParams.w).wwww;
                r0.w = asuint((fxo_shader_fxo_precise_10904)).w;
            }
            else {
                precise float4 fxo_shader_fxo_precise_6613 = (-asfloat(r0.xxxx)) + (1.0f).xxxx;
                r0.x = asuint((fxo_shader_fxo_precise_6613)).x;
                precise float4 fxo_shader_fxo_precise_6729 = (-asfloat(r0.xxxx)) + (1.0f).xxxx;
                r0.y = asuint((fxo_shader_fxo_precise_6729)).y;
                precise float4 fxo_shader_fxo_precise_6845 = mad(asfloat(r0.wwww), asfloat(r0.yyyy), asfloat(r0.xxxx));
                r0.x = asuint((fxo_shader_fxo_precise_6845)).x;
                precise float4 fxo_shader_fxo_precise_6985 = asfloat(r0.xxxx) * float4(g_fogParams.m_colorEdgeFog.x, g_fogParams.m_colorEdgeFog.y, g_fogParams.m_colorEdgeFog.z, g_fogParams.m_colorEdgeFog.w).xxyz;
                r0.yzw = asuint((fxo_shader_fxo_precise_6985)).yzw;
                precise float4 fxo_shader_fxo_precise_7222 = mad((-asfloat(r0.xxxx)), float4(g_fogParams.m_scatterStartEnabled.x, g_fogParams.m_scatterStartEnabled.y, g_fogParams.m_scatterStartEnabled.z, g_fogParams.m_scatterStartEnabled.w).yyyy, (1.0f).xxxx);
                r1.w = asuint((fxo_shader_fxo_precise_7222)).w;
                precise float4 fxo_shader_fxo_precise_7503 = asfloat(r0.yzwy) * float4(g_fogParams.m_scatterStartEnabled.x, g_fogParams.m_scatterStartEnabled.y, g_fogParams.m_scatterStartEnabled.z, g_fogParams.m_scatterStartEnabled.w).yyyy;
                r1.xyz = asuint((fxo_shader_fxo_precise_7503)).xyz;
                precise float4 fxo_shader_fxo_precise_7768 = mad(asfloat(r1.xyzx), float4(g_localFogForwardParams.x, g_localFogForwardParams.y, g_localFogForwardParams.z, g_localFogForwardParams.w).wwww, float4(g_localFogForwardParams.x, g_localFogForwardParams.y, g_localFogForwardParams.z, g_localFogForwardParams.w).xyzx);
                r0.xyz = asuint((fxo_shader_fxo_precise_7768)).xyz;
                precise float4 fxo_shader_fxo_precise_8118 = asfloat(r1.wwww) * float4(g_localFogForwardParams.x, g_localFogForwardParams.y, g_localFogForwardParams.z, g_localFogForwardParams.w).wwww;
                r0.w = asuint((fxo_shader_fxo_precise_8118)).w;
            }
        }
    }
    else {
        if (fxo_selection1 == true) {
            if (fxo_selection0 == true) {
                precise float4 fxo_shader_fxo_precise_10589 = (-asfloat(r0.xxxx)) + (1.0f).xxxx;
                r0.x = asuint((fxo_shader_fxo_precise_10589)).x;
                precise float4 fxo_shader_fxo_precise_10707 = (-asfloat(r0.xxxx)) + (1.0f).xxxx;
                r0.y = asuint((fxo_shader_fxo_precise_10707)).y;
                precise float4 fxo_shader_fxo_precise_10825 = mad(asfloat(r0.wwww), asfloat(r0.yyyy), asfloat(r0.xxxx));
                r0.x = asuint((fxo_shader_fxo_precise_10825)).x;
                precise float4 fxo_shader_fxo_precise_10967 = asfloat(r0.xxxx) * float4(g_fogParams.m_colorEdgeFog.x, g_fogParams.m_colorEdgeFog.y, g_fogParams.m_colorEdgeFog.z, g_fogParams.m_colorEdgeFog.w).xxyz;
                r0.yzw = asuint((fxo_shader_fxo_precise_10967)).yzw;
                precise float4 fxo_shader_fxo_precise_11206 = mad((-asfloat(r0.xxxx)), float4(g_fogParams.m_scatterStartEnabled.x, g_fogParams.m_scatterStartEnabled.y, g_fogParams.m_scatterStartEnabled.z, g_fogParams.m_scatterStartEnabled.w).yyyy, (1.0f).xxxx);
                r1.w = asuint((fxo_shader_fxo_precise_11206)).w;
                precise float4 fxo_shader_fxo_precise_11489 = asfloat(r0.yzwy) * float4(g_fogParams.m_scatterStartEnabled.x, g_fogParams.m_scatterStartEnabled.y, g_fogParams.m_scatterStartEnabled.z, g_fogParams.m_scatterStartEnabled.w).yyyy;
                r1.xyz = asuint((fxo_shader_fxo_precise_11489)).xyz;
                precise float4 fxo_shader_fxo_precise_11756 = mad(asfloat(r1.xyzx), float4(g_localFogForwardParams.x, g_localFogForwardParams.y, g_localFogForwardParams.z, g_localFogForwardParams.w).wwww, float4(g_localFogForwardParams.x, g_localFogForwardParams.y, g_localFogForwardParams.z, g_localFogForwardParams.w).xyzx);
                r0.xyz = asuint((fxo_shader_fxo_precise_11756)).xyz;
                precise float4 fxo_shader_fxo_precise_12108 = asfloat(r1.wwww) * float4(g_localFogForwardParams.x, g_localFogForwardParams.y, g_localFogForwardParams.z, g_localFogForwardParams.w).wwww;
                r0.w = asuint((fxo_shader_fxo_precise_12108)).w;
            }
            else {
                precise float4 fxo_shader_fxo_precise_9122 = (-asfloat(r0.xxxx)) + (1.0f).xxxx;
                r0.x = asuint((fxo_shader_fxo_precise_9122)).x;
                precise float4 fxo_shader_fxo_precise_9238 = (-asfloat(r0.xxxx)) + (1.0f).xxxx;
                r0.y = asuint((fxo_shader_fxo_precise_9238)).y;
                precise float4 fxo_shader_fxo_precise_9354 = mad(asfloat(r0.wwww), asfloat(r0.yyyy), asfloat(r0.xxxx));
                r0.x = asuint((fxo_shader_fxo_precise_9354)).x;
                precise float4 fxo_shader_fxo_precise_9494 = asfloat(r0.xxxx) * float4(g_fogParams.m_colorEdgeFog.x, g_fogParams.m_colorEdgeFog.y, g_fogParams.m_colorEdgeFog.z, g_fogParams.m_colorEdgeFog.w).xxyz;
                r0.yzw = asuint((fxo_shader_fxo_precise_9494)).yzw;
                precise float4 fxo_shader_fxo_precise_9731 = mad((-asfloat(r0.xxxx)), float4(g_fogParams.m_scatterStartEnabled.x, g_fogParams.m_scatterStartEnabled.y, g_fogParams.m_scatterStartEnabled.z, g_fogParams.m_scatterStartEnabled.w).yyyy, (1.0f).xxxx);
                r1.w = asuint((fxo_shader_fxo_precise_9731)).w;
                precise float4 fxo_shader_fxo_precise_10012 = asfloat(r0.yzwy) * float4(g_fogParams.m_scatterStartEnabled.x, g_fogParams.m_scatterStartEnabled.y, g_fogParams.m_scatterStartEnabled.z, g_fogParams.m_scatterStartEnabled.w).yyyy;
                r1.xyz = asuint((fxo_shader_fxo_precise_10012)).xyz;
                precise float4 fxo_shader_fxo_precise_10279 = mad(asfloat(r1.xyzx), float4(g_localFogForwardParams.x, g_localFogForwardParams.y, g_localFogForwardParams.z, g_localFogForwardParams.w).wwww, float4(g_localFogForwardParams.x, g_localFogForwardParams.y, g_localFogForwardParams.z, g_localFogForwardParams.w).xyzx);
                r0.xyz = asuint((fxo_shader_fxo_precise_10279)).xyz;
                precise float4 fxo_shader_fxo_precise_10631 = asfloat(r1.wwww) * float4(g_localFogForwardParams.x, g_localFogForwardParams.y, g_localFogForwardParams.z, g_localFogForwardParams.w).wwww;
                r0.w = asuint((fxo_shader_fxo_precise_10631)).w;
            }
        }
        else {
            if (fxo_selection0 == true) {
                precise float4 fxo_shader_fxo_precise_9279 = (-asfloat(r0.xxxx)) + (1.0f).xxxx;
                r0.x = asuint((fxo_shader_fxo_precise_9279)).x;
                precise float4 fxo_shader_fxo_precise_9395 = (-asfloat(r0.xxxx)) + (1.0f).xxxx;
                r0.y = asuint((fxo_shader_fxo_precise_9395)).y;
                precise float4 fxo_shader_fxo_precise_9511 = mad(asfloat(r0.wwww), asfloat(r0.yyyy), asfloat(r0.xxxx));
                r0.x = asuint((fxo_shader_fxo_precise_9511)).x;
                precise float4 fxo_shader_fxo_precise_9651 = asfloat(r0.xxxx) * float4(g_fogParams.m_colorEdgeFog.x, g_fogParams.m_colorEdgeFog.y, g_fogParams.m_colorEdgeFog.z, g_fogParams.m_colorEdgeFog.w).xxyz;
                r0.yzw = asuint((fxo_shader_fxo_precise_9651)).yzw;
                precise float4 fxo_shader_fxo_precise_9888 = mad((-asfloat(r0.xxxx)), float4(g_fogParams.m_scatterStartEnabled.x, g_fogParams.m_scatterStartEnabled.y, g_fogParams.m_scatterStartEnabled.z, g_fogParams.m_scatterStartEnabled.w).yyyy, (1.0f).xxxx);
                r1.w = asuint((fxo_shader_fxo_precise_9888)).w;
                precise float4 fxo_shader_fxo_precise_10169 = asfloat(r0.yzwy) * float4(g_fogParams.m_scatterStartEnabled.x, g_fogParams.m_scatterStartEnabled.y, g_fogParams.m_scatterStartEnabled.z, g_fogParams.m_scatterStartEnabled.w).yyyy;
                r1.xyz = asuint((fxo_shader_fxo_precise_10169)).xyz;
                precise float4 fxo_shader_fxo_precise_10436 = mad(asfloat(r1.xyzx), float4(g_localFogForwardParams.x, g_localFogForwardParams.y, g_localFogForwardParams.z, g_localFogForwardParams.w).wwww, float4(g_localFogForwardParams.x, g_localFogForwardParams.y, g_localFogForwardParams.z, g_localFogForwardParams.w).xyzx);
                r0.xyz = asuint((fxo_shader_fxo_precise_10436)).xyz;
                precise float4 fxo_shader_fxo_precise_10788 = asfloat(r1.wwww) * float4(g_localFogForwardParams.x, g_localFogForwardParams.y, g_localFogForwardParams.z, g_localFogForwardParams.w).wwww;
                r0.w = asuint((fxo_shader_fxo_precise_10788)).w;
            }
            else {
                precise float4 fxo_shader_fxo_precise_6499 = (-asfloat(r0.xxxx)) + (1.0f).xxxx;
                r0.x = asuint((fxo_shader_fxo_precise_6499)).x;
                precise float4 fxo_shader_fxo_precise_6615 = (-asfloat(r0.xxxx)) + (1.0f).xxxx;
                r0.y = asuint((fxo_shader_fxo_precise_6615)).y;
                precise float4 fxo_shader_fxo_precise_6731 = mad(asfloat(r0.wwww), asfloat(r0.yyyy), asfloat(r0.xxxx));
                r0.x = asuint((fxo_shader_fxo_precise_6731)).x;
                precise float4 fxo_shader_fxo_precise_6871 = asfloat(r0.xxxx) * float4(g_fogParams.m_colorEdgeFog.x, g_fogParams.m_colorEdgeFog.y, g_fogParams.m_colorEdgeFog.z, g_fogParams.m_colorEdgeFog.w).xxyz;
                r0.yzw = asuint((fxo_shader_fxo_precise_6871)).yzw;
                precise float4 fxo_shader_fxo_precise_7108 = mad((-asfloat(r0.xxxx)), float4(g_fogParams.m_scatterStartEnabled.x, g_fogParams.m_scatterStartEnabled.y, g_fogParams.m_scatterStartEnabled.z, g_fogParams.m_scatterStartEnabled.w).yyyy, (1.0f).xxxx);
                r1.w = asuint((fxo_shader_fxo_precise_7108)).w;
                precise float4 fxo_shader_fxo_precise_7389 = asfloat(r0.yzwy) * float4(g_fogParams.m_scatterStartEnabled.x, g_fogParams.m_scatterStartEnabled.y, g_fogParams.m_scatterStartEnabled.z, g_fogParams.m_scatterStartEnabled.w).yyyy;
                r1.xyz = asuint((fxo_shader_fxo_precise_7389)).xyz;
                precise float4 fxo_shader_fxo_precise_7654 = mad(asfloat(r1.xyzx), float4(g_localFogForwardParams.x, g_localFogForwardParams.y, g_localFogForwardParams.z, g_localFogForwardParams.w).wwww, float4(g_localFogForwardParams.x, g_localFogForwardParams.y, g_localFogForwardParams.z, g_localFogForwardParams.w).xyzx);
                r0.xyz = asuint((fxo_shader_fxo_precise_7654)).xyz;
                precise float4 fxo_shader_fxo_precise_8004 = asfloat(r1.wwww) * float4(g_localFogForwardParams.x, g_localFogForwardParams.y, g_localFogForwardParams.z, g_localFogForwardParams.w).wwww;
                r0.w = asuint((fxo_shader_fxo_precise_8004)).w;
            }
        }
    }
    r2.x = asuint((asfloat((float4(0.0f, 0.0f, 0.0f, 0.0f) != float4(g_localFogForwardEnable.x, g_localFogForwardEnable.y, g_localFogForwardEnable.z, g_localFogForwardEnable.w).xxxx) ? 0xffffffffu : 0u))).x;
    o4.xyzw = (asuint(asfloat(r2.xxxx)) != 0u ? asfloat(r0.xyzw) : asfloat(r1.xyzw)).xyzw;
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
    precise float4 fxo_shader_fxo_precise_1097 = saturate(asfloat(r1.xxxx) + float4(alphaFadeAmountFresnel.x, alphaFadeAmountFresnel.y, alphaFadeAmountFresnel.z, alphaFadeAmountFresnel.w).xxxx);
    r1.x = asuint((fxo_shader_fxo_precise_1097)).x;
    if (fxo_selection0 == true) {
        precise float4 fxo_shader_fxo_precise_1324 = mad(v3.wwww, asfloat(r1.xxxx), asfloat(r0.wwww));
        r0.w = asuint((fxo_shader_fxo_precise_1324)).w;
        precise float4 fxo_shader_fxo_precise_1455 = asfloat(r0.wwww) + (-1.0f).xxxx;
        r0.w = asuint((fxo_shader_fxo_precise_1455)).w;
        precise float4 fxo_shader_fxo_precise_1567 = saturate(asfloat(r0.wwww) * float4(alphaFadeAmountFresnel.x, alphaFadeAmountFresnel.y, alphaFadeAmountFresnel.z, alphaFadeAmountFresnel.w).yyyy);
        r0.w = asuint((fxo_shader_fxo_precise_1567)).w;
    }
    else {
        precise float4 fxo_shader_fxo_precise_1324 = asfloat(r1.xxxx) * v3.wwww;
        r1.x = asuint((fxo_shader_fxo_precise_1324)).x;
        precise float4 fxo_shader_fxo_precise_1433 = saturate(asfloat(r0.wwww) * asfloat(r1.xxxx));
        r0.w = asuint((fxo_shader_fxo_precise_1433)).w;
    }
    r1.x = asuint((asfloat((asint(float4(g_ditherCoeff, asfloat((g_enableVisTunnel) ? 0xffffffffu : 0u), asfloat(alphaReference), 0.0f).yyyy) != asint((0.0f).xxxx)) ? 0xffffffffu : 0u))).x;
    r1.y = asuint((asfloat((asint(float4(g_visTunnelObjectsParams.opacityPower, g_visTunnelObjectsParams.maxAspectRatio, g_visTunnelObjectsParams.minimumFade, asfloat(g_visTunnelObjectsParams.enabled)).wwww) != asint((0.0f).xxxx)) ? 0xffffffffu : 0u))).y;
    r1.x = (r1.yyyy & r1.xxxx).x;
    if (asuint((asfloat(r1.xxxx)).x) != 0u) {
        if (fxo_selection0 == true) {
            precise float4 fxo_shader_fxo_precise_2318 = v5.xyzx + (-float4(g_lodCameraPos.x, g_lodCameraPos.y, g_lodCameraPos.z, g_lodCameraPos.w).xyzx);
            r1.xyz = asuint((fxo_shader_fxo_precise_2318)).xyz;
        }
        else {
            precise float4 fxo_shader_fxo_precise_2085 = v5.xyzx + (-float4(g_lodCameraPos.x, g_lodCameraPos.y, g_lodCameraPos.z, g_lodCameraPos.w).xyzx);
            r1.xyz = asuint((fxo_shader_fxo_precise_2085)).xyz;
        }
        r1.x = asuint((dot(asfloat(r1.xyzx).xyz, asfloat(r1.xyzx).xyz).xxxx)).x;
        r1.x = asuint((sqrt(asfloat(r1.xxxx)))).x;
        if (fxo_selection0 == true) {
            precise float4 fxo_shader_fxo_precise_2641 = asfloat(r1.xxxx) * float4(g_lodCameraPos.x, g_lodCameraPos.y, g_lodCameraPos.z, g_lodCameraPos.w).wwww;
            r1.x = asuint((fxo_shader_fxo_precise_2641)).x;
            precise float4 fxo_shader_fxo_precise_2834 = saturate(asfloat(r1.xxxx) / float4(g_visTunnelObjectsParams.workingDistance, g_visTunnelObjectsParams.screenSpaceFactor, g_visTunnelObjectsParams.nearConeRadius, g_visTunnelObjectsParams.farConeRadius).xxxx);
            r1.x = asuint((fxo_shader_fxo_precise_2834)).x;
            precise float4 fxo_shader_fxo_precise_3132 = float4(g_screen.x, g_screen.y, g_screen.z, g_screen.w).wwww * float4(g_screen.x, g_screen.y, g_screen.z, g_screen.w).xxxx;
            r1.y = asuint((fxo_shader_fxo_precise_3132)).y;
            precise float4 fxo_shader_fxo_precise_3344 = v0.xxxy * float4(g_screen.x, g_screen.y, g_screen.z, g_screen.w).zzzw;
            r1.zw = asuint((fxo_shader_fxo_precise_3344)).zw;
            precise float4 fxo_shader_fxo_precise_3506 = asfloat(r1.zzzw) / float4(g_DRRParams.x, g_DRRParams.y, g_DRRParams.z, g_DRRParams.w).xxxy;
            r1.zw = asuint((fxo_shader_fxo_precise_3506)).zw;
            precise float4 fxo_shader_fxo_precise_3689 = asfloat(r1.zzzw) + float4(0.0f, 0.0f, -0.5f, -0.5f);
            r1.zw = asuint((fxo_shader_fxo_precise_3689)).zw;
            precise float4 fxo_shader_fxo_precise_3827 = (-asfloat(r1.xxxx)) + (1.0f).xxxx;
            r2.x = asuint((fxo_shader_fxo_precise_3827)).x;
        }
        else {
            precise float4 fxo_shader_fxo_precise_2408 = asfloat(r1.xxxx) * float4(g_lodCameraPos.x, g_lodCameraPos.y, g_lodCameraPos.z, g_lodCameraPos.w).wwww;
            r1.x = asuint((fxo_shader_fxo_precise_2408)).x;
            precise float4 fxo_shader_fxo_precise_2601 = saturate(asfloat(r1.xxxx) / float4(g_visTunnelObjectsParams.workingDistance, g_visTunnelObjectsParams.screenSpaceFactor, g_visTunnelObjectsParams.nearConeRadius, g_visTunnelObjectsParams.farConeRadius).xxxx);
            r1.x = asuint((fxo_shader_fxo_precise_2601)).x;
            precise float4 fxo_shader_fxo_precise_2899 = float4(g_screen.x, g_screen.y, g_screen.z, g_screen.w).wwww * float4(g_screen.x, g_screen.y, g_screen.z, g_screen.w).xxxx;
            r1.y = asuint((fxo_shader_fxo_precise_2899)).y;
            precise float4 fxo_shader_fxo_precise_3111 = v0.xxxy * float4(g_screen.x, g_screen.y, g_screen.z, g_screen.w).zzzw;
            r1.zw = asuint((fxo_shader_fxo_precise_3111)).zw;
            precise float4 fxo_shader_fxo_precise_3273 = asfloat(r1.zzzw) / float4(g_DRRParams.x, g_DRRParams.y, g_DRRParams.z, g_DRRParams.w).xxxy;
            r1.zw = asuint((fxo_shader_fxo_precise_3273)).zw;
            precise float4 fxo_shader_fxo_precise_3456 = asfloat(r1.zzzw) + float4(0.0f, 0.0f, -0.5f, -0.5f);
            r1.zw = asuint((fxo_shader_fxo_precise_3456)).zw;
            precise float4 fxo_shader_fxo_precise_3594 = (-asfloat(r1.xxxx)) + (1.0f).xxxx;
            r2.x = asuint((fxo_shader_fxo_precise_3594)).x;
        }
        r2.x = asuint((log2(asfloat(r2.xxxx)))).x;
        if (fxo_selection0 == true) {
            precise float4 fxo_shader_fxo_precise_4001 = asfloat(r2.xxxx) * float4(g_visTunnelObjectsParams.opacityPower, g_visTunnelObjectsParams.maxAspectRatio, g_visTunnelObjectsParams.minimumFade, asfloat(g_visTunnelObjectsParams.enabled)).xxxx;
            r2.x = asuint((fxo_shader_fxo_precise_4001)).x;
        }
        else {
            precise float4 fxo_shader_fxo_precise_3768 = asfloat(r2.xxxx) * float4(g_visTunnelObjectsParams.opacityPower, g_visTunnelObjectsParams.maxAspectRatio, g_visTunnelObjectsParams.minimumFade, asfloat(g_visTunnelObjectsParams.enabled)).xxxx;
            r2.x = asuint((fxo_shader_fxo_precise_3768)).x;
        }
        r2.x = asuint((exp2(asfloat(r2.xxxx)))).x;
        if (fxo_selection0 == true) {
            precise float4 fxo_shader_fxo_precise_4334 = mad(asfloat(r2.xxxx), float4(g_visTunnelObjectsParams.workingDistance, g_visTunnelObjectsParams.screenSpaceFactor, g_visTunnelObjectsParams.nearConeRadius, g_visTunnelObjectsParams.farConeRadius).zzzz, float4(g_visTunnelObjectsParams.workingDistance, g_visTunnelObjectsParams.screenSpaceFactor, g_visTunnelObjectsParams.nearConeRadius, g_visTunnelObjectsParams.farConeRadius).wwww);
            r2.x = asuint((fxo_shader_fxo_precise_4334)).x;
            precise float4 fxo_shader_fxo_precise_4806 = asfloat(r1.zzwz) / asfloat(r2.xxxx);
            r2.yz = asuint((fxo_shader_fxo_precise_4806)).yz;
        }
        else {
            precise float4 fxo_shader_fxo_precise_4101 = mad(asfloat(r2.xxxx), float4(g_visTunnelObjectsParams.workingDistance, g_visTunnelObjectsParams.screenSpaceFactor, g_visTunnelObjectsParams.nearConeRadius, g_visTunnelObjectsParams.farConeRadius).zzzz, float4(g_visTunnelObjectsParams.workingDistance, g_visTunnelObjectsParams.screenSpaceFactor, g_visTunnelObjectsParams.nearConeRadius, g_visTunnelObjectsParams.farConeRadius).wwww);
            r2.x = asuint((fxo_shader_fxo_precise_4101)).x;
            precise float4 fxo_shader_fxo_precise_4573 = asfloat(r1.zzwz) / asfloat(r2.xxxx);
            r2.yz = asuint((fxo_shader_fxo_precise_4573)).yz;
        }
        r1.y = asuint((min(asfloat(r1.yyyy), float4(g_visTunnelObjectsParams.opacityPower, g_visTunnelObjectsParams.maxAspectRatio, g_visTunnelObjectsParams.minimumFade, asfloat(g_visTunnelObjectsParams.enabled)).yyyy))).y;
        if (fxo_selection0 == true) {
            precise float4 fxo_shader_fxo_precise_5158 = asfloat(r1.yyyy) * asfloat(r2.yyyy);
            r2.x = asuint((fxo_shader_fxo_precise_5158)).x;
            precise float4 fxo_shader_fxo_precise_5284 = asfloat(r2.xxzx) + float4(0.0f, 0.5f, 0.5f, 0.0f);
            r1.yz = asuint((fxo_shader_fxo_precise_5284)).yz;
        }
        else {
            precise float4 fxo_shader_fxo_precise_4925 = asfloat(r1.yyyy) * asfloat(r2.yyyy);
            r2.x = asuint((fxo_shader_fxo_precise_4925)).x;
            precise float4 fxo_shader_fxo_precise_5051 = asfloat(r2.xxzx) + float4(0.0f, 0.5f, 0.5f, 0.0f);
            r1.yz = asuint((fxo_shader_fxo_precise_5051)).yz;
        }
        r2.xyzw = asuint((tex2D(g_visTunnelObjectsSampler, asfloat(r1.yzyy).xy).xyzw)).xyzw;
        r1.y = asuint((log2(asfloat(r2.wwww)))).y;
        if (fxo_selection0 == true) {
            precise float4 fxo_shader_fxo_precise_5568 = asfloat(r1.yyyy) * float4(g_visTunnelObjectsParams.workingDistance, g_visTunnelObjectsParams.screenSpaceFactor, g_visTunnelObjectsParams.nearConeRadius, g_visTunnelObjectsParams.farConeRadius).yyyy;
            r1.y = asuint((fxo_shader_fxo_precise_5568)).y;
        }
        else {
            precise float4 fxo_shader_fxo_precise_5334 = asfloat(r1.yyyy) * float4(g_visTunnelObjectsParams.workingDistance, g_visTunnelObjectsParams.screenSpaceFactor, g_visTunnelObjectsParams.nearConeRadius, g_visTunnelObjectsParams.farConeRadius).yyyy;
            r1.y = asuint((fxo_shader_fxo_precise_5334)).y;
        }
        r1.y = asuint((exp2(asfloat(r1.yyyy)))).y;
        r1.y = asuint((min(asfloat(r1.yyyy), (1.0f).xxxx))).y;
        r1.z = asuint((max(float4(g_visTunnelObjectsParams.opacityPower, g_visTunnelObjectsParams.maxAspectRatio, g_visTunnelObjectsParams.minimumFade, asfloat(g_visTunnelObjectsParams.enabled)).zzzz, (0.1f).xxxx))).z;
        r1.y = asuint((max(asfloat(r1.zzzz), asfloat(r1.yyyy)))).y;
        r1.x = asuint((max(asfloat(r1.xxxx), asfloat(r1.yyyy)))).x;
        if (fxo_selection0 == true) {
            precise float4 fxo_shader_fxo_precise_6325 = float4(g_time.x, g_time.y, g_time.z, g_time.w).zzzz * float4(g_TAAParams2.x, g_TAAParams2.y, g_TAAParams2.z, g_TAAParams2.w).yyyy;
            r1.y = asuint((fxo_shader_fxo_precise_6325)).y;
        }
        else {
            precise float4 fxo_shader_fxo_precise_6091 = float4(g_time.x, g_time.y, g_time.z, g_time.w).zzzz * float4(g_TAAParams2.x, g_TAAParams2.y, g_TAAParams2.z, g_TAAParams2.w).yyyy;
            r1.y = asuint((fxo_shader_fxo_precise_6091)).y;
        }
        r1.z = asuint((asfloat(uint4(asfloat(r1.yyyy))))).z;
        r1.z = (r1.zzzz & (3u).xxxx).z;
        if (fxo_selection0 == true) {
            r1.w = asuint((dot(fxo_icb_8[asuint((asfloat(r1.zzzz)).x)].xyxx.xy, v0.xyxx.xy).xxxx)).w;
            r1.z = asuint((dot(fxo_icb_8[asuint((asfloat(r1.zzzz)).x)].zxzz.xy, v0.xyxx.xy).xxxx)).z;
            precise float4 fxo_shader_fxo_precise_6842 = asfloat(r1.zzzz) * (0.5698403f).xxxx;
            r1.z = asuint((fxo_shader_fxo_precise_6842)).z;
            precise float4 fxo_shader_fxo_precise_6963 = mad(asfloat(r1.wwww), (0.7548777f).xxxx, asfloat(r1.zzzz));
            r1.z = asuint((fxo_shader_fxo_precise_6963)).z;
            precise float4 fxo_shader_fxo_precise_7106 = mad(asfloat(r1.yyyy), (0.41421357f).xxxx, asfloat(r1.zzzz));
            r1.y = asuint((fxo_shader_fxo_precise_7106)).y;
        }
        else {
            r1.w = asuint((dot(fxo_icb_9[asuint((asfloat(r1.zzzz)).x)].xyxx.xy, v0.xyxx.xy).xxxx)).w;
            r1.z = asuint((dot(fxo_icb_9[asuint((asfloat(r1.zzzz)).x)].zxzz.xy, v0.xyxx.xy).xxxx)).z;
            precise float4 fxo_shader_fxo_precise_6608 = asfloat(r1.zzzz) * (0.5698403f).xxxx;
            r1.z = asuint((fxo_shader_fxo_precise_6608)).z;
            precise float4 fxo_shader_fxo_precise_6729 = mad(asfloat(r1.wwww), (0.7548777f).xxxx, asfloat(r1.zzzz));
            r1.z = asuint((fxo_shader_fxo_precise_6729)).z;
            precise float4 fxo_shader_fxo_precise_6872 = mad(asfloat(r1.yyyy), (0.41421357f).xxxx, asfloat(r1.zzzz));
            r1.y = asuint((fxo_shader_fxo_precise_6872)).y;
        }
        r1.y = asuint((frac(asfloat(r1.yyyy)))).y;
        if (fxo_selection0 == true) {
            precise float4 fxo_shader_fxo_precise_7300 = (-asfloat(r1.yyyy)) + asfloat(r1.xxxx);
            r1.x = asuint((fxo_shader_fxo_precise_7300)).x;
        }
        else {
            precise float4 fxo_shader_fxo_precise_7066 = (-asfloat(r1.yyyy)) + asfloat(r1.xxxx);
            r1.x = asuint((fxo_shader_fxo_precise_7066)).x;
        }
        r1.x = asuint((log2(asfloat(r1.xxxx)))).x;
        if (fxo_selection0 == true) {
            precise float4 fxo_shader_fxo_precise_7480 = asfloat(r1.xxxx) * float4(selfIllumLight.x, selfIllumLight.y, selfIllumLight.z, g_visibilityTunnelCompensation).wwww;
            r1.x = asuint((fxo_shader_fxo_precise_7480)).x;
        }
        else {
            precise float4 fxo_shader_fxo_precise_7246 = asfloat(r1.xxxx) * float4(selfIllumLight.x, selfIllumLight.y, selfIllumLight.z, g_visibilityTunnelCompensation).wwww;
            r1.x = asuint((fxo_shader_fxo_precise_7246)).x;
        }
        r1.x = asuint((exp2(asfloat(r1.xxxx)))).x;
        r1.x = asuint((asfloat((asfloat(r1.xxxx) >= (1e-04f).xxxx) ? 0xffffffffu : 0u))).x;
        r1.x = (r1.xxxx & (1065353216u).xxxx).x;
        if (fxo_selection0 == true) {
            precise float4 fxo_shader_fxo_precise_7877 = asfloat(r0.wwww) * asfloat(r1.xxxx);
            o0.w = (fxo_shader_fxo_precise_7877).w;
        }
        else {
            precise float4 fxo_shader_fxo_precise_7643 = asfloat(r0.wwww) * asfloat(r1.xxxx);
            o0.w = (fxo_shader_fxo_precise_7643).w;
        }
    }
    else {
        o0.w = (asfloat(r0.wwww)).w;
    }
    if (fxo_selection0 == true) {
        precise float4 fxo_shader_fxo_precise_8055 = asfloat(r0.xyzx) * v3.xyzx;
        r0.xyz = asuint((fxo_shader_fxo_precise_8055)).xyz;
    }
    else {
        precise float4 fxo_shader_fxo_precise_7821 = asfloat(r0.xyzx) * v3.xyzx;
        r0.xyz = asuint((fxo_shader_fxo_precise_7821)).xyz;
    }
    r0.w = asuint((asuint(float4(asfloat((g_enableEnvMultiplier) ? 0xffffffffu : 0u), 0.0f, 0.0f, 0.0f).xxxx) != 0u ? float4(g_envLumMultipliers.x, g_envLumMultipliers.y, g_envLumMultipliers.z, g_envLumMultipliers.w).xxxx : (1.0f).xxxx)).w;
    if (fxo_selection0 == true) {
        precise float4 fxo_shader_fxo_precise_8409 = asfloat(r0.wwww) * asfloat(r0.xyzx);
        r1.xyz = asuint((fxo_shader_fxo_precise_8409)).xyz;
        precise float4 fxo_shader_fxo_precise_8531 = mad(asfloat(r1.xyzx), v4.wwww, v4.xyzx);
        r2.xyz = asuint((fxo_shader_fxo_precise_8531)).xyz;
    }
    else {
        precise float4 fxo_shader_fxo_precise_8175 = asfloat(r0.wwww) * asfloat(r0.xyzx);
        r1.xyz = asuint((fxo_shader_fxo_precise_8175)).xyz;
        precise float4 fxo_shader_fxo_precise_8297 = mad(asfloat(r1.xyzx), v4.wwww, v4.xyzx);
        r2.xyz = asuint((fxo_shader_fxo_precise_8297)).xyz;
        r1.w = asuint((saturate(float4(softFactor, fadeMinDistance, fadeMaxDistance, fogAdjustBlend).wwww))).w;
        precise float4 fxo_shader_fxo_precise_8531 = (-asfloat(r1.wwww)) + (1.0f).xxxx;
        r1.w = asuint((fxo_shader_fxo_precise_8531)).w;
    }
    if (fxo_selection0 == true) {
        r1.w = asuint((saturate(float4(softFactor, fadeMinDistance, fadeMaxDistance, fogAdjustBlend).wwww))).w;
        precise float4 fxo_shader_fxo_precise_8765 = (-asfloat(r1.wwww)) + (1.0f).xxxx;
        r1.w = asuint((fxo_shader_fxo_precise_8765)).w;
        precise float4 fxo_shader_fxo_precise_8881 = mad((-asfloat(r0.xyzx)), asfloat(r0.wwww), asfloat(r2.xyzx));
        r0.xyz = asuint((fxo_shader_fxo_precise_8881)).xyz;
        precise float4 fxo_shader_fxo_precise_9028 = mad(asfloat(r1.wwww), asfloat(r0.xyzx), asfloat(r1.xyzx));
        o0.xyz = (fxo_shader_fxo_precise_9028).xyz;
    }
    else {
        precise float4 fxo_shader_fxo_precise_8647 = mad((-asfloat(r0.xyzx)), asfloat(r0.wwww), asfloat(r2.xyzx));
        r0.xyz = asuint((fxo_shader_fxo_precise_8647)).xyz;
        precise float4 fxo_shader_fxo_precise_8794 = mad(asfloat(r1.wwww), asfloat(r0.xyzx), asfloat(r1.xyzx));
        o0.xyz = (fxo_shader_fxo_precise_8794).xyz;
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

