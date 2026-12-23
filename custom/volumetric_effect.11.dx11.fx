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
float2 diffuse_UV_Speed < int exposed = 1; string name = "Diffuse UV Speed"; string groupName = "Volumetric Settings.Diffuse Map"; >;
bool distortionMapEnable < int exposed = 1; string name = "Use Distortion"; string groupName = "Volumetric Settings.Distortion Map"; >;
float2 distortion_UV_Speed < int exposed = 1; string name = "Distortion UV Speed"; string groupName = "Volumetric Settings.Distortion Map"; >;
float2 distortion_UV_Amount < int exposed = 1; string name = "Distortion UV Amount"; string groupName = "Volumetric Settings.Distortion Map"; >;
float distortion_Vtx_alpha_Mod < int exposed = 1; string name = "Distortion Vertex Alpha Modulate"; string groupName = "Volumetric Settings.Distortion Map"; >;
float fresnelExp < int exposed = 1; string name = "Fresnel falloff"; string desc = "Fresnel term edging"; string groupName = "Volumetric Settings.Alpha Freshnel"; float4 range = {0, 7, 0.1, 2}; >;
float fresnelOffset < int exposed = 1; string name = "Fresnel Offset"; string groupName = "Volumetric Settings.Alpha Freshnel"; >;
float4 FreshnelColor < int exposed = 1; string name = "FreshnelColor"; string groupName = "Volumetric Settings.Alpha Freshnel"; string control = "Color"; >;
float Alpha_Additive_amount < int exposed = 1; string name = "Alpha Trim Amount"; string groupName = "Volumetric Settings.Alpha Trim"; >;
bool uvAnimEnable < int exposed = 1; string name = "Use UV Sin Animation"; string groupName = "Volumetric Settings.UV Animation"; >;
float2 animAmplitudeUV < int exposed = 1; string name = "UV Animation UV Amplitude"; string groupName = "Volumetric Settings.UV Animation"; >;
float2 animFreqUV < int exposed = 1; string name = "UV Animation UV Frequency"; string groupName = "Volumetric Settings.UV Animation"; >;
float2 animSpeedUV < int exposed = 1; string name = "UV Animation UV Speed"; string groupName = "Volumetric Settings.UV Animation"; >;
float UVAnimationVertexModifier < int exposed = 1; string name = "UV Animation Vertex Alpha Modulate"; string groupName = "Volumetric Settings.UV Animation"; >;
float softFactor < int exposed = 1; string name = "Soft Factor"; string groupName = "Volumetric Settings.Other"; >;
float cameraOffset < int exposed = 1; string name = "Camera offset"; string groupName = "Volumetric Settings.Other"; >;
int alphaReference < int exposed = 1; string name = "Reference Value"; string desc = "The alpha value cut-off value"; string groupName = "Material Settings.Alpha Test"; float4 range = {0, 255, 1, 0}; >;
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
selection bool alphaFreshnelEnable < int exposed = 1; string name = "Use Alpha Freshnel"; string groupName = "Volumetric Settings.Alpha Freshnel"; > = false : [true, false];
selection bool alphaAdditiveEnable < int exposed = 1; string name = "Use Alpha Trim"; string groupName = "Volumetric Settings.Alpha Trim"; > = false : [true, false];
selection bool alphaTestEnable < int exposed = 1; string name = "Enable"; string desc = "Whether an alpha test should be performed"; string groupName = "Material Settings.Alpha Test"; > = false : [true, false];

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

struct VS_OUTPUT
{
    float4 sv_position0 : SV_Position0;
    float4 texcoord0 : TEXCOORD0;
    float4 color0 : COLOR0;
    float4 texcoord2 : TEXCOORD2;
    float texcoord3 : TEXCOORD3;
};

struct PS_OUTPUT
{
    float4 sv_target0 : SV_Target0;
};

struct VS_INPUT
{
    float4 position0 : POSITION0;
    uint normal0 : NORMAL0;
    float2 texcoord0 : TEXCOORD0;
    float4 color0 : COLOR0;
};

VS_OUTPUT fxo_entry0(VS_INPUT input, uniform bool fxo_selection0)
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
    uint4 r0 = 0u;
    uint4 r1 = 0u;
    uint4 r2 = 0u;

    v0.xyzw = input.position0;
    v1.x = asfloat(input.normal0);
    v2.xy = input.texcoord0;
    v3.xyzw = input.color0;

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
    precise float4 fxo_shader_fxo_precise_1565 = asfloat(r1.zzzz) + (-float4(UVAnimationVertexModifier, softFactor, cameraOffset, asfloat(alphaReference)).zzzz);
    o0.z = (fxo_shader_fxo_precise_1565).z;
    o0.xyw = (asfloat(r1.xyxw)).xyw;
    o4.x = (asfloat(r1.wwww)).x;
    precise float4 fxo_shader_fxo_precise_1821 = mad(float4(g_time.x, g_time.y, g_time.z, g_time.w).xxxx, float4(distortion_UV_Speed.x, distortion_UV_Speed.y, distortion_UV_Amount.x, distortion_UV_Amount.y).xxxy, v2.xxxy);
    o1.zw = (fxo_shader_fxo_precise_1821).zw;
    precise float4 fxo_shader_fxo_precise_2070 = mad(float4(g_time.x, g_time.y, g_time.z, g_time.w).xxxx, float4(g_ditherCoeff, diffuse_UV_Speed.x, diffuse_UV_Speed.y, asfloat((distortionMapEnable) ? 0xffffffffu : 0u)).yzyy, v2.xyxx);
    o1.xy = (fxo_shader_fxo_precise_2070).xy;
    if (fxo_selection0 == true) {
        r1.y = (asuint(v1.xxxx) >> ((8u).xxxx & 31u)).y;
        r1.z = (asuint(v1.xxxx) >> ((16u).xxxx & 31u)).z;
        r1.xy = (r1.yzyy & uint4(255u, 255u, 0u, 0u)).xy;
        r1.yz = asuint((float4(r1.xxyx))).yz;
        r0.w = (asuint(v1.xxxx) & (255u).xxxx).w;
        r1.x = asuint((float4(r0.wwww))).x;
        precise float4 fxo_shader_fxo_precise_2620 = mad(asfloat(r1.xyzx), float4(0.007874016f, 0.007874016f, 0.007874016f, 0.0f), float4(-1.0f, -1.0f, -1.0f, 0.0f));
        r1.xyz = asuint((fxo_shader_fxo_precise_2620)).xyz;
        precise float4 fxo_shader_fxo_precise_2784 = asfloat(r1.yyyy) * float4(g_world[1][0], g_world[1][1], g_world[1][2], g_world[1][3]).xyzx;
        r2.xyz = asuint((fxo_shader_fxo_precise_2784)).xyz;
        precise float4 fxo_shader_fxo_precise_2961 = mad(asfloat(r1.xxxx), float4(g_world[0][0], g_world[0][1], g_world[0][2], g_world[0][3]).xyxz, asfloat(r2.xyxz));
        r1.xyw = asuint((fxo_shader_fxo_precise_2961)).xyw;
        precise float4 fxo_shader_fxo_precise_3160 = mad(asfloat(r1.zzzz), float4(g_world[2][0], g_world[2][1], g_world[2][2], g_world[2][3]).xyzx, asfloat(r1.xywx));
        r1.xyz = asuint((fxo_shader_fxo_precise_3160)).xyz;
        r0.w = asuint((dot(asfloat(r1.xyzx).xyz, asfloat(r1.xyzx).xyz).xxxx)).w;
        r0.w = asuint((rsqrt(asfloat(r0.wwww)))).w;
        precise float4 fxo_shader_fxo_precise_3484 = asfloat(r0.wwww) * asfloat(r1.xyzx);
        r1.xyz = asuint((fxo_shader_fxo_precise_3484)).xyz;
        precise float4 fxo_shader_fxo_precise_3606 = (-asfloat(r0.xyzx)) + float4(g_cameraPos.x, g_cameraPos.y, g_cameraPos.z, g_cameraPos.w).xyzx;
        r2.xyz = asuint((fxo_shader_fxo_precise_3606)).xyz;
        r0.w = asuint((dot(asfloat(r2.xyzx).xyz, asfloat(r2.xyzx).xyz).xxxx)).w;
        r0.w = asuint((rsqrt(asfloat(r0.wwww)))).w;
        precise float4 fxo_shader_fxo_precise_3911 = asfloat(r0.wwww) * asfloat(r2.xyzx);
        r2.xyz = asuint((fxo_shader_fxo_precise_3911)).xyz;
        r0.w = asuint((dot(asfloat(r2.xyzx).xyz, asfloat(r1.xyzx).xyz).xxxx)).w;
        precise float4 fxo_shader_fxo_precise_4110 = (-abs(asfloat(r0.wwww))) + (1.0f).xxxx;
        r0.w = asuint((fxo_shader_fxo_precise_4110)).w;
        r0.w = asuint((log2(asfloat(r0.wwww)))).w;
        precise float4 fxo_shader_fxo_precise_4277 = asfloat(r0.wwww) * float4(distortion_Vtx_alpha_Mod, fresnelExp, fresnelOffset, 0.0f).yyyy;
        r0.w = asuint((fxo_shader_fxo_precise_4277)).w;
        r0.w = asuint((exp2(asfloat(r0.wwww)))).w;
        precise float4 fxo_shader_fxo_precise_4496 = float4(FreshnelColor.x, FreshnelColor.y, FreshnelColor.z, FreshnelColor.w).xyzx + float4(-1.0f, -1.0f, -1.0f, 0.0f);
        r1.xyz = asuint((fxo_shader_fxo_precise_4496)).xyz;
        precise float4 fxo_shader_fxo_precise_4694 = (-float4(distortion_Vtx_alpha_Mod, fresnelExp, fresnelOffset, 0.0f).zzzz) + (-1.0f).xxxx;
        r1.w = asuint((fxo_shader_fxo_precise_4694)).w;
        precise float4 fxo_shader_fxo_precise_4864 = mad(asfloat(r0.wwww), asfloat(r1.xyzw), float4(1.0f, 1.0f, 1.0f, 1.0f));
        o2.xyzw = (fxo_shader_fxo_precise_4864).xyzw;
        precise float4 fxo_shader_fxo_precise_5016 = asfloat(r0.xzxz) + (-float4(g_fogParams.m_innerBB.x, g_fogParams.m_innerBB.y, g_fogParams.m_innerBB.z, g_fogParams.m_innerBB.w).xyzw);
        r1.xyzw = asuint((fxo_shader_fxo_precise_5016)).xyzw;
        precise float4 fxo_shader_fxo_precise_5238 = saturate(asfloat(r1.xyzw) * float4(g_fogParams.m_outerBB.x, g_fogParams.m_outerBB.y, g_fogParams.m_outerBB.z, g_fogParams.m_outerBB.w).xyzw);
        r1.xyzw = asuint((fxo_shader_fxo_precise_5238)).xyzw;
    }
    else {
        o2.xyzw = (float4(1.0f, 1.0f, 1.0f, 1.0f)).xyzw;
        precise float4 fxo_shader_fxo_precise_2380 = asfloat(r0.xzxz) + (-float4(g_fogParams.m_innerBB.x, g_fogParams.m_innerBB.y, g_fogParams.m_innerBB.z, g_fogParams.m_innerBB.w).xyzw);
        r1.xyzw = asuint((fxo_shader_fxo_precise_2380)).xyzw;
        precise float4 fxo_shader_fxo_precise_2602 = saturate(asfloat(r1.xyzw) * float4(g_fogParams.m_outerBB.x, g_fogParams.m_outerBB.y, g_fogParams.m_outerBB.z, g_fogParams.m_outerBB.w).xyzw);
        r1.xyzw = asuint((fxo_shader_fxo_precise_2602)).xyzw;
        r1.xy = asuint((max(asfloat(r1.ywyy), asfloat(r1.xzxx)))).xy;
        r0.w = asuint((max(asfloat(r1.yyyy), asfloat(r1.xxxx)))).w;
        precise float4 fxo_shader_fxo_precise_2961 = mad((-asfloat(r0.yyyy)), (0.001f).xxxx, float4(g_fogParams.m_scatterStartEnabled.x, g_fogParams.m_scatterStartEnabled.y, g_fogParams.m_scatterStartEnabled.z, g_fogParams.m_scatterStartEnabled.w).zzzz);
        r1.x = asuint((fxo_shader_fxo_precise_2961)).x;
    }
    if (fxo_selection0 == true) {
        r1.xy = asuint((max(asfloat(r1.ywyy), asfloat(r1.xzxx)))).xy;
        r0.w = asuint((max(asfloat(r1.yyyy), asfloat(r1.xxxx)))).w;
        precise float4 fxo_shader_fxo_precise_5597 = mad((-asfloat(r0.yyyy)), (0.001f).xxxx, float4(g_fogParams.m_scatterStartEnabled.x, g_fogParams.m_scatterStartEnabled.y, g_fogParams.m_scatterStartEnabled.z, g_fogParams.m_scatterStartEnabled.w).zzzz);
        r1.x = asuint((fxo_shader_fxo_precise_5597)).x;
        precise float4 fxo_shader_fxo_precise_5878 = asfloat(r0.xyzx) + (-float4(g_cameraPos.x, g_cameraPos.y, g_cameraPos.z, g_cameraPos.w).xyzx);
        r0.xyz = asuint((fxo_shader_fxo_precise_5878)).xyz;
        precise float4 fxo_shader_fxo_precise_6058 = saturate(asfloat(r1.xxxx) * float4(g_fogParams.m_scatterStartEnabled.x, g_fogParams.m_scatterStartEnabled.y, g_fogParams.m_scatterStartEnabled.z, g_fogParams.m_scatterStartEnabled.w).wwww);
        r1.x = asuint((fxo_shader_fxo_precise_6058)).x;
        precise float4 fxo_shader_fxo_precise_6329 = asfloat(r0.wwww) * asfloat(r1.xxxx);
        r0.w = asuint((fxo_shader_fxo_precise_6329)).w;
    }
    else {
        precise float4 fxo_shader_fxo_precise_3241 = asfloat(r0.xyzx) + (-float4(g_cameraPos.x, g_cameraPos.y, g_cameraPos.z, g_cameraPos.w).xyzx);
        r0.xyz = asuint((fxo_shader_fxo_precise_3241)).xyz;
        precise float4 fxo_shader_fxo_precise_3421 = saturate(asfloat(r1.xxxx) * float4(g_fogParams.m_scatterStartEnabled.x, g_fogParams.m_scatterStartEnabled.y, g_fogParams.m_scatterStartEnabled.z, g_fogParams.m_scatterStartEnabled.w).wwww);
        r1.x = asuint((fxo_shader_fxo_precise_3421)).x;
        precise float4 fxo_shader_fxo_precise_3692 = asfloat(r0.wwww) * asfloat(r1.xxxx);
        r0.w = asuint((fxo_shader_fxo_precise_3692)).w;
    }
    r1.x = asuint((asfloat((float4(0.0f, 0.0f, 0.0f, 0.0f) != float4(g_fogParams.m_colorEdgeFog.x, g_fogParams.m_colorEdgeFog.y, g_fogParams.m_colorEdgeFog.z, g_fogParams.m_colorEdgeFog.w).wwww) ? 0xffffffffu : 0u))).x;
    r0.w = (r0.wwww & r1.xxxx).w;
    r1.x = asuint((asfloat(((0.001f).xxxx < abs(asfloat(r0.yyyy))) ? 0xffffffffu : 0u))).x;
    r1.x = asuint((asuint(asfloat(r1.xxxx)) != 0u ? asfloat(r0.yyyy) : (0.001f).xxxx)).x;
    r0.x = asuint((dot(asfloat(r0.xyzx).xyz, asfloat(r0.xyzx).xyz).xxxx)).x;
    if (fxo_selection0 == true) {
        precise float4 fxo_shader_fxo_precise_6956 = asfloat(r1.xxxx) * float4(g_fogParams.m_densityHeightFalloffDistance.x, g_fogParams.m_densityHeightFalloffDistance.y, g_fogParams.m_densityHeightFalloffDistance.z, g_fogParams.m_densityHeightFalloffDistance.w).yyyy;
        r0.y = asuint((fxo_shader_fxo_precise_6956)).y;
    }
    else {
        precise float4 fxo_shader_fxo_precise_4314 = asfloat(r1.xxxx) * float4(g_fogParams.m_densityHeightFalloffDistance.x, g_fogParams.m_densityHeightFalloffDistance.y, g_fogParams.m_densityHeightFalloffDistance.z, g_fogParams.m_densityHeightFalloffDistance.w).yyyy;
        r0.y = asuint((fxo_shader_fxo_precise_4314)).y;
    }
    r0.z = asuint((exp2((-asfloat(r0.yyyy))))).z;
    if (fxo_selection0 == true) {
        precise float4 fxo_shader_fxo_precise_7303 = (-asfloat(r0.zzzz)) + (1.0f).xxxx;
        r0.z = asuint((fxo_shader_fxo_precise_7303)).z;
        precise float4 fxo_shader_fxo_precise_7419 = asfloat(r0.zzzz) * float4(g_fogParamsView.x, g_fogParamsView.y, g_fogParamsView.z, g_fogParamsView.w).xxxx;
        r0.z = asuint((fxo_shader_fxo_precise_7419)).z;
        precise float4 fxo_shader_fxo_precise_7608 = asfloat(r0.zzzz) / asfloat(r0.yyyy);
        r0.y = asuint((fxo_shader_fxo_precise_7608)).y;
    }
    else {
        precise float4 fxo_shader_fxo_precise_4661 = (-asfloat(r0.zzzz)) + (1.0f).xxxx;
        r0.z = asuint((fxo_shader_fxo_precise_4661)).z;
        precise float4 fxo_shader_fxo_precise_4777 = asfloat(r0.zzzz) * float4(g_fogParamsView.x, g_fogParamsView.y, g_fogParamsView.z, g_fogParamsView.w).xxxx;
        r0.z = asuint((fxo_shader_fxo_precise_4777)).z;
        precise float4 fxo_shader_fxo_precise_4966 = asfloat(r0.zzzz) / asfloat(r0.yyyy);
        r0.y = asuint((fxo_shader_fxo_precise_4966)).y;
    }
    r0.z = asuint((rsqrt(asfloat(r0.xxxx)))).z;
    if (fxo_selection0 == true) {
        precise float4 fxo_shader_fxo_precise_7774 = mad(asfloat(r0.xxxx), asfloat(r0.zzzz), (-float4(g_fogParams.m_densityHeightFalloffDistance.x, g_fogParams.m_densityHeightFalloffDistance.y, g_fogParams.m_densityHeightFalloffDistance.z, g_fogParams.m_densityHeightFalloffDistance.w).zzzz));
        r0.x = asuint((fxo_shader_fxo_precise_7774)).x;
    }
    else {
        precise float4 fxo_shader_fxo_precise_5132 = mad(asfloat(r0.xxxx), asfloat(r0.zzzz), (-float4(g_fogParams.m_densityHeightFalloffDistance.x, g_fogParams.m_densityHeightFalloffDistance.y, g_fogParams.m_densityHeightFalloffDistance.z, g_fogParams.m_densityHeightFalloffDistance.w).zzzz));
        r0.x = asuint((fxo_shader_fxo_precise_5132)).x;
    }
    r0.x = asuint((max(asfloat(r0.xxxx), (0.0f).xxxx))).x;
    if (fxo_selection0 == true) {
        precise float4 fxo_shader_fxo_precise_8155 = asfloat(r0.xxxx) * asfloat(r0.yyyy);
        r0.x = asuint((fxo_shader_fxo_precise_8155)).x;
    }
    else {
        precise float4 fxo_shader_fxo_precise_5513 = asfloat(r0.xxxx) * asfloat(r0.yyyy);
        r0.x = asuint((fxo_shader_fxo_precise_5513)).x;
    }
    r0.x = asuint((exp2((-asfloat(r0.xxxx))))).x;
    r0.x = asuint((min(asfloat(r0.xxxx), (1.0f).xxxx))).x;
    if (fxo_selection0 == true) {
        precise float4 fxo_shader_fxo_precise_8382 = (-asfloat(r0.xxxx)) + (1.0f).xxxx;
        r0.x = asuint((fxo_shader_fxo_precise_8382)).x;
        precise float4 fxo_shader_fxo_precise_8498 = (-asfloat(r0.xxxx)) + (1.0f).xxxx;
        r0.y = asuint((fxo_shader_fxo_precise_8498)).y;
        precise float4 fxo_shader_fxo_precise_8614 = mad(asfloat(r0.wwww), asfloat(r0.yyyy), asfloat(r0.xxxx));
        r0.x = asuint((fxo_shader_fxo_precise_8614)).x;
        precise float4 fxo_shader_fxo_precise_8754 = asfloat(r0.xxxx) * float4(g_fogParams.m_colorEdgeFog.x, g_fogParams.m_colorEdgeFog.y, g_fogParams.m_colorEdgeFog.z, g_fogParams.m_colorEdgeFog.w).xxyz;
        r0.yzw = asuint((fxo_shader_fxo_precise_8754)).yzw;
        precise float4 fxo_shader_fxo_precise_8991 = mad((-asfloat(r0.xxxx)), float4(g_fogParams.m_scatterStartEnabled.x, g_fogParams.m_scatterStartEnabled.y, g_fogParams.m_scatterStartEnabled.z, g_fogParams.m_scatterStartEnabled.w).yyyy, (1.0f).xxxx);
        r1.w = asuint((fxo_shader_fxo_precise_8991)).w;
        precise float4 fxo_shader_fxo_precise_9272 = asfloat(r0.yzwy) * float4(g_fogParams.m_scatterStartEnabled.x, g_fogParams.m_scatterStartEnabled.y, g_fogParams.m_scatterStartEnabled.z, g_fogParams.m_scatterStartEnabled.w).yyyy;
        r1.xyz = asuint((fxo_shader_fxo_precise_9272)).xyz;
        precise float4 fxo_shader_fxo_precise_9537 = mad(asfloat(r1.xyzx), float4(g_localFogForwardParams.x, g_localFogForwardParams.y, g_localFogForwardParams.z, g_localFogForwardParams.w).wwww, float4(g_localFogForwardParams.x, g_localFogForwardParams.y, g_localFogForwardParams.z, g_localFogForwardParams.w).xyzx);
        r0.xyz = asuint((fxo_shader_fxo_precise_9537)).xyz;
        precise float4 fxo_shader_fxo_precise_9887 = asfloat(r1.wwww) * float4(g_localFogForwardParams.x, g_localFogForwardParams.y, g_localFogForwardParams.z, g_localFogForwardParams.w).wwww;
        r0.w = asuint((fxo_shader_fxo_precise_9887)).w;
    }
    else {
        precise float4 fxo_shader_fxo_precise_5740 = (-asfloat(r0.xxxx)) + (1.0f).xxxx;
        r0.x = asuint((fxo_shader_fxo_precise_5740)).x;
        precise float4 fxo_shader_fxo_precise_5856 = (-asfloat(r0.xxxx)) + (1.0f).xxxx;
        r0.y = asuint((fxo_shader_fxo_precise_5856)).y;
        precise float4 fxo_shader_fxo_precise_5972 = mad(asfloat(r0.wwww), asfloat(r0.yyyy), asfloat(r0.xxxx));
        r0.x = asuint((fxo_shader_fxo_precise_5972)).x;
        precise float4 fxo_shader_fxo_precise_6112 = asfloat(r0.xxxx) * float4(g_fogParams.m_colorEdgeFog.x, g_fogParams.m_colorEdgeFog.y, g_fogParams.m_colorEdgeFog.z, g_fogParams.m_colorEdgeFog.w).xxyz;
        r0.yzw = asuint((fxo_shader_fxo_precise_6112)).yzw;
        precise float4 fxo_shader_fxo_precise_6349 = mad((-asfloat(r0.xxxx)), float4(g_fogParams.m_scatterStartEnabled.x, g_fogParams.m_scatterStartEnabled.y, g_fogParams.m_scatterStartEnabled.z, g_fogParams.m_scatterStartEnabled.w).yyyy, (1.0f).xxxx);
        r1.w = asuint((fxo_shader_fxo_precise_6349)).w;
        precise float4 fxo_shader_fxo_precise_6630 = asfloat(r0.yzwy) * float4(g_fogParams.m_scatterStartEnabled.x, g_fogParams.m_scatterStartEnabled.y, g_fogParams.m_scatterStartEnabled.z, g_fogParams.m_scatterStartEnabled.w).yyyy;
        r1.xyz = asuint((fxo_shader_fxo_precise_6630)).xyz;
        precise float4 fxo_shader_fxo_precise_6895 = mad(asfloat(r1.xyzx), float4(g_localFogForwardParams.x, g_localFogForwardParams.y, g_localFogForwardParams.z, g_localFogForwardParams.w).wwww, float4(g_localFogForwardParams.x, g_localFogForwardParams.y, g_localFogForwardParams.z, g_localFogForwardParams.w).xyzx);
        r0.xyz = asuint((fxo_shader_fxo_precise_6895)).xyz;
        precise float4 fxo_shader_fxo_precise_7245 = asfloat(r1.wwww) * float4(g_localFogForwardParams.x, g_localFogForwardParams.y, g_localFogForwardParams.z, g_localFogForwardParams.w).wwww;
        r0.w = asuint((fxo_shader_fxo_precise_7245)).w;
    }
    r2.x = asuint((asfloat((float4(0.0f, 0.0f, 0.0f, 0.0f) != float4(g_localFogForwardEnable.x, g_localFogForwardEnable.y, g_localFogForwardEnable.z, g_localFogForwardEnable.w).xxxx) ? 0xffffffffu : 0u))).x;
    o3.xyzw = (asuint(asfloat(r2.xxxx)) != 0u ? asfloat(r0.xyzw) : asfloat(r1.xyzw)).xyzw;
    output.sv_position0 = o0.xyzw;
    output.texcoord0 = o1.xyzw;
    output.color0 = o2.xyzw;
    output.texcoord2 = o3.xyzw;
    output.texcoord3 = o4.x;
    return output;
}

PS_OUTPUT fxo_entry1(VS_OUTPUT input, uniform bool fxo_selection0, uniform bool fxo_selection1)
{
    PS_OUTPUT output;
    float4 v0 = 0;
    float4 v1 = 0;
    float4 v2 = 0;
    float4 v3 = 0;
    float4 v4 = 0;
    float4 o0 = 0;
    uint4 r0 = 0u;
    uint4 r1 = 0u;

    v0.xyzw = input.sv_position0;
    v1.xyzw = input.texcoord0;
    v2.xyzw = input.color0;
    v3.xyzw = input.texcoord2;
    v4.x = input.texcoord3;

    r0.xyzw = asuint((tex2D(distortionSampler, v1.zwzz.xy).xyzw)).xyzw;
    precise float4 fxo_shader_fxo_precise_72 = (-asfloat(r0.xyxx)) + float4(0.5f, 0.5f, 0.0f, 0.0f);
    r0.xy = asuint((fxo_shader_fxo_precise_72)).xy;
    precise float4 fxo_shader_fxo_precise_201 = asfloat(r0.xyxx) * float4(distortion_UV_Speed.x, distortion_UV_Speed.y, distortion_UV_Amount.x, distortion_UV_Amount.y).zwzz;
    r0.xy = asuint((fxo_shader_fxo_precise_201)).xy;
    precise float4 fxo_shader_fxo_precise_408 = (-v2.wwww) + float4(distortion_Vtx_alpha_Mod, fresnelExp, fresnelOffset, 0.0f).xxxx;
    r0.z = asuint((fxo_shader_fxo_precise_408)).z;
    precise float4 fxo_shader_fxo_precise_572 = mad(asfloat(r0.xyxx), abs(asfloat(r0.zzzz)), v1.xyxx);
    r0.xy = asuint((fxo_shader_fxo_precise_572)).xy;
    r0.xyzw = asuint((tex2D(diffuseSampler, asfloat(r0.xyxx).xy).xyzw)).xyzw;
    if (fxo_selection1 == true) {
        precise float4 fxo_shader_fxo_precise_786 = v4.xxxx * float4(g_farNearPlane.x, g_farNearPlane.y, g_farNearPlane.z, g_farNearPlane.w).zzzz;
        r1.x = asuint((fxo_shader_fxo_precise_786)).x;
        precise float4 fxo_shader_fxo_precise_960 = saturate(asfloat(r1.xxxx) * (3.0f).xxxx);
        r1.x = asuint((fxo_shader_fxo_precise_960)).x;
        r0.w = asuint((min(asfloat(r0.wwww), asfloat(r1.xxxx)))).w;
    }
    r0.xyz = asuint((log2(asfloat(r0.xyzx)))).xyz;
    if (fxo_selection1 == true) {
        precise float4 fxo_shader_fxo_precise_1195 = asfloat(r0.xyzx) * float4(g_gammaCorrection.x, g_gammaCorrection.y, g_gammaCorrection.z, g_gammaCorrection.w).xxxx;
        r0.xyz = asuint((fxo_shader_fxo_precise_1195)).xyz;
    }
    else {
        precise float4 fxo_shader_fxo_precise_837 = asfloat(r0.xyzx) * float4(g_gammaCorrection.x, g_gammaCorrection.y, g_gammaCorrection.z, g_gammaCorrection.w).xxxx;
        r0.xyz = asuint((fxo_shader_fxo_precise_837)).xyz;
    }
    r0.xyz = asuint((exp2(asfloat(r0.xyzx)))).xyz;
    if (fxo_selection1 == true) {
        if (fxo_selection0 == true) {
            precise float4 fxo_shader_fxo_precise_1447 = asfloat(r0.xyzx) * v2.xyzx;
            r0.xyz = asuint((fxo_shader_fxo_precise_1447)).xyz;
            precise float4 fxo_shader_fxo_precise_1560 = asfloat(r0.wwww) + v2.wwww;
            r0.w = asuint((fxo_shader_fxo_precise_1560)).w;
            precise float4 fxo_shader_fxo_precise_1669 = asfloat(r0.wwww) + (-1.0f).xxxx;
            r0.w = asuint((fxo_shader_fxo_precise_1669)).w;
            precise float4 fxo_shader_fxo_precise_1781 = saturate(asfloat(r0.wwww) * float4(Alpha_Additive_amount, asfloat((uvAnimEnable) ? 0xffffffffu : 0u), animAmplitudeUV.x, animAmplitudeUV.y).xxxx);
            r0.w = asuint((fxo_shader_fxo_precise_1781)).w;
            r1.x = asuint((float4(asint(asuint(float4(UVAnimationVertexModifier, softFactor, cameraOffset, asfloat(alphaReference)).wwww))))).x;
            precise float4 fxo_shader_fxo_precise_2146 = mad((-asfloat(r1.xxxx)), (0.003921569f).xxxx, asfloat(r0.wwww));
            r1.x = asuint((fxo_shader_fxo_precise_2146)).x;
            o0.w = (asfloat(r0.wwww)).w;
            r0.w = asuint((asfloat((asfloat(r1.xxxx) < (0.0f).xxxx) ? 0xffffffffu : 0u))).w;
            if (asuint((asfloat(r0.wwww)).x) != 0u) {
                discard;
            }
            r0.w = asuint((asuint(float4(asfloat((g_enableEnvMultiplier) ? 0xffffffffu : 0u), 0.0f, 0.0f, 0.0f).xxxx) != 0u ? float4(g_envLumMultipliers.x, g_envLumMultipliers.y, g_envLumMultipliers.z, g_envLumMultipliers.w).xxxx : (1.0f).xxxx)).w;
            precise float4 fxo_shader_fxo_precise_2709 = asfloat(r0.wwww) * asfloat(r0.xyzx);
            r0.xyz = asuint((fxo_shader_fxo_precise_2709)).xyz;
            precise float4 fxo_shader_fxo_precise_2831 = mad(asfloat(r0.xyzx), v3.wwww, v3.xyzx);
            o0.xyz = (fxo_shader_fxo_precise_2831).xyz;
        }
        else {
            precise float4 fxo_shader_fxo_precise_1447 = asfloat(r0.xyzx) * v2.xyzx;
            r0.xyz = asuint((fxo_shader_fxo_precise_1447)).xyz;
            precise float4 fxo_shader_fxo_precise_1560 = saturate(asfloat(r0.wwww) * v2.wwww);
            r0.w = asuint((fxo_shader_fxo_precise_1560)).w;
            r1.x = asuint((float4(asint(asuint(float4(UVAnimationVertexModifier, softFactor, cameraOffset, asfloat(alphaReference)).wwww))))).x;
            precise float4 fxo_shader_fxo_precise_1816 = mad((-asfloat(r1.xxxx)), (0.003921569f).xxxx, asfloat(r0.wwww));
            r1.x = asuint((fxo_shader_fxo_precise_1816)).x;
            o0.w = (asfloat(r0.wwww)).w;
            r0.w = asuint((asfloat((asfloat(r1.xxxx) < (0.0f).xxxx) ? 0xffffffffu : 0u))).w;
            if (asuint((asfloat(r0.wwww)).x) != 0u) {
                discard;
            }
            r0.w = asuint((asuint(float4(asfloat((g_enableEnvMultiplier) ? 0xffffffffu : 0u), 0.0f, 0.0f, 0.0f).xxxx) != 0u ? float4(g_envLumMultipliers.x, g_envLumMultipliers.y, g_envLumMultipliers.z, g_envLumMultipliers.w).xxxx : (1.0f).xxxx)).w;
            precise float4 fxo_shader_fxo_precise_2379 = asfloat(r0.wwww) * asfloat(r0.xyzx);
            r0.xyz = asuint((fxo_shader_fxo_precise_2379)).xyz;
            precise float4 fxo_shader_fxo_precise_2501 = mad(asfloat(r0.xyzx), v3.wwww, v3.xyzx);
            o0.xyz = (fxo_shader_fxo_precise_2501).xyz;
        }
    }
    else {
        if (fxo_selection0 == true) {
            precise float4 fxo_shader_fxo_precise_1087 = asfloat(r0.xyzx) * v2.xyzx;
            r0.xyz = asuint((fxo_shader_fxo_precise_1087)).xyz;
            r1.x = asuint((asuint(float4(asfloat((g_enableEnvMultiplier) ? 0xffffffffu : 0u), 0.0f, 0.0f, 0.0f).xxxx) != 0u ? float4(g_envLumMultipliers.x, g_envLumMultipliers.y, g_envLumMultipliers.z, g_envLumMultipliers.w).xxxx : (1.0f).xxxx)).x;
            precise float4 fxo_shader_fxo_precise_1440 = asfloat(r0.xyzx) * asfloat(r1.xxxx);
            r0.xyz = asuint((fxo_shader_fxo_precise_1440)).xyz;
            precise float4 fxo_shader_fxo_precise_1562 = mad(asfloat(r0.xyzx), v3.wwww, v3.xyzx);
            o0.xyz = (fxo_shader_fxo_precise_1562).xyz;
            precise float4 fxo_shader_fxo_precise_1680 = v4.xxxx * float4(g_farNearPlane.x, g_farNearPlane.y, g_farNearPlane.z, g_farNearPlane.w).zzzz;
            r0.x = asuint((fxo_shader_fxo_precise_1680)).x;
            precise float4 fxo_shader_fxo_precise_1856 = saturate(asfloat(r0.xxxx) * (3.0f).xxxx);
            r0.x = asuint((fxo_shader_fxo_precise_1856)).x;
            r0.x = asuint((min(asfloat(r0.xxxx), asfloat(r0.wwww)))).x;
            precise float4 fxo_shader_fxo_precise_2042 = asfloat(r0.xxxx) + v2.wwww;
            r0.x = asuint((fxo_shader_fxo_precise_2042)).x;
            precise float4 fxo_shader_fxo_precise_2151 = asfloat(r0.xxxx) + (-1.0f).xxxx;
            r0.x = asuint((fxo_shader_fxo_precise_2151)).x;
            precise float4 fxo_shader_fxo_precise_2263 = saturate(asfloat(r0.xxxx) * float4(Alpha_Additive_amount, asfloat((uvAnimEnable) ? 0xffffffffu : 0u), animAmplitudeUV.x, animAmplitudeUV.y).xxxx);
            o0.w = (fxo_shader_fxo_precise_2263).w;
        }
        else {
            precise float4 fxo_shader_fxo_precise_1087 = asfloat(r0.xyzx) * v2.xyzx;
            r0.xyz = asuint((fxo_shader_fxo_precise_1087)).xyz;
            r1.x = asuint((asuint(float4(asfloat((g_enableEnvMultiplier) ? 0xffffffffu : 0u), 0.0f, 0.0f, 0.0f).xxxx) != 0u ? float4(g_envLumMultipliers.x, g_envLumMultipliers.y, g_envLumMultipliers.z, g_envLumMultipliers.w).xxxx : (1.0f).xxxx)).x;
            precise float4 fxo_shader_fxo_precise_1440 = asfloat(r0.xyzx) * asfloat(r1.xxxx);
            r0.xyz = asuint((fxo_shader_fxo_precise_1440)).xyz;
            precise float4 fxo_shader_fxo_precise_1562 = mad(asfloat(r0.xyzx), v3.wwww, v3.xyzx);
            o0.xyz = (fxo_shader_fxo_precise_1562).xyz;
            precise float4 fxo_shader_fxo_precise_1680 = v4.xxxx * float4(g_farNearPlane.x, g_farNearPlane.y, g_farNearPlane.z, g_farNearPlane.w).zzzz;
            r0.x = asuint((fxo_shader_fxo_precise_1680)).x;
            precise float4 fxo_shader_fxo_precise_1856 = saturate(asfloat(r0.xxxx) * (3.0f).xxxx);
            r0.x = asuint((fxo_shader_fxo_precise_1856)).x;
            r0.x = asuint((min(asfloat(r0.xxxx), asfloat(r0.wwww)))).x;
            precise float4 fxo_shader_fxo_precise_2042 = saturate(asfloat(r0.xxxx) * v2.wwww);
            o0.w = (fxo_shader_fxo_precise_2042).w;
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
        VertexShader = compile vs_4_0 fxo_entry0(alphaFreshnelEnable);
        PixelShader = compile ps_4_0 fxo_entry1(alphaAdditiveEnable, alphaTestEnable);
    }
}

