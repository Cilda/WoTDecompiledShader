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
float g_edgeDrawerData < int exposedRuntime = 1; >;
int alphaReference < int exposed = 1; string name = "Reference Value"; string desc = "The alpha value cut-off value"; string groupName = "Material Settings.Alpha Test"; float4 range = {0, 255, 1, 0}; >;
float4 g_albedoConversions < int exposed = 1; string name = "Albedo conversion params"; string desc = "To convert albedo"; string groupName = "Material Settings.Conversion Params"; float4 range = {0, 10, 0.001, 3}; >;
float4 g_glossConversions < int exposed = 1; string name = "Gloss conversion params"; string desc = "To convert gloss"; string groupName = "Material Settings.Conversion Params"; float4 range = {0, 10, 0.001, 3}; >;
float4 g_metallicConversions < int exposed = 1; string name = "Metallic conversion params"; string desc = "To convert metallic"; string groupName = "Material Settings.Conversion Params"; float4 range = {0, 10, 0.001, 3}; >;
float4 g_lightOnlyAlphaEdgeColorMask < int exposedRuntime = 1; >;
float4 g_color < int exposed = 1; string name = "Color"; string control = "ColorPicker"; >;
float4 g_animationParams < int exposed = 1; string name = "UV offset"; >;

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
selection int g_edgeDrawerMode < int exposedRuntime = 1; > = 0 : [0, 1, 2, 4];
selection bool g_stencilUsageTerrain = true : [true, false];
selection bool g_useBias < int exposed = 1; > = false : [true, false];

Texture2D g_GBufferChannel0 : GBufferChannel0;
Texture2D g_GBufferChannel1 : GBufferChannel1;
Texture2D g_GBufferChannel2 : GBufferChannel2;
Texture2D g_GBufferChannel3 : GBufferChannel3;
Texture2D g_GBufferChannel4 : GBufferChannel4;
TextureCube g_PMREM : PMREM;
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
Texture2D diffuseMap < int exposed = 1; string name = "Albedo Map"; string desc = "The albedo map for the material"; string groupName = "Texture Maps"; string fileFilter = "*_AM.png;*_AM.tga;*_AM.dds;*_BAM.dds"; >;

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
SamplerState g_PMREMSml_shared {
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

sampler g_EnvBRDFLutSampler = sampler_state
{
    Texture = g_EnvBRDFLut;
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
    float2 texcoord0 : TEXCOORD0;
    float3 texcoord1 : TEXCOORD1;
    float3 texcoord2 : TEXCOORD2;
    float4 texcoord3 : TEXCOORD3;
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

VS_OUTPUT fxo_entry0(VS_INPUT input)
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
    uint4 r3 = 0u;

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
    o2.xyz = (fxo_shader_fxo_precise_1866).xyz;
    precise float4 fxo_shader_fxo_precise_1980 = asfloat(r0.yyyy) * float4(g_jitteredViewProjMat[1][0], g_jitteredViewProjMat[1][1], g_jitteredViewProjMat[1][2], g_jitteredViewProjMat[1][3]).xyzw;
    r1.xyzw = asuint((fxo_shader_fxo_precise_1980)).xyzw;
    precise float4 fxo_shader_fxo_precise_2215 = mad(asfloat(r0.xxxx), float4(g_jitteredViewProjMat[0][0], g_jitteredViewProjMat[0][1], g_jitteredViewProjMat[0][2], g_jitteredViewProjMat[0][3]).xyzw, asfloat(r1.xyzw));
    r1.xyzw = asuint((fxo_shader_fxo_precise_2215)).xyzw;
    precise float4 fxo_shader_fxo_precise_2472 = mad(asfloat(r0.zzzz), float4(g_jitteredViewProjMat[2][0], g_jitteredViewProjMat[2][1], g_jitteredViewProjMat[2][2], g_jitteredViewProjMat[2][3]).xyzw, asfloat(r1.xyzw));
    r1.xyzw = asuint((fxo_shader_fxo_precise_2472)).xyzw;
    precise float4 fxo_shader_fxo_precise_2729 = asfloat(r1.xyzw) + float4(g_jitteredViewProjMat[3][0], g_jitteredViewProjMat[3][1], g_jitteredViewProjMat[3][2], g_jitteredViewProjMat[3][3]).xyzw;
    o0.xyzw = (fxo_shader_fxo_precise_2729).xyzw;
    r0.w = asuint((asfloat((float4(0.0f, 0.0f, 0.0f, 0.0f) != float4(g_fogParams.m_colorEdgeFog.x, g_fogParams.m_colorEdgeFog.y, g_fogParams.m_colorEdgeFog.z, g_fogParams.m_colorEdgeFog.w).wwww) ? 0xffffffffu : 0u))).w;
    precise float4 fxo_shader_fxo_precise_3174 = asfloat(r0.xzxz) + (-float4(g_fogParams.m_innerBB.x, g_fogParams.m_innerBB.y, g_fogParams.m_innerBB.z, g_fogParams.m_innerBB.w).xyzw);
    r1.xyzw = asuint((fxo_shader_fxo_precise_3174)).xyzw;
    precise float4 fxo_shader_fxo_precise_3396 = saturate(asfloat(r1.xyzw) * float4(g_fogParams.m_outerBB.x, g_fogParams.m_outerBB.y, g_fogParams.m_outerBB.z, g_fogParams.m_outerBB.w).xyzw);
    r1.xyzw = asuint((fxo_shader_fxo_precise_3396)).xyzw;
    r1.xy = asuint((max(asfloat(r1.ywyy), asfloat(r1.xzxx)))).xy;
    r1.x = asuint((max(asfloat(r1.yyyy), asfloat(r1.xxxx)))).x;
    precise float4 fxo_shader_fxo_precise_3755 = mad((-asfloat(r0.yyyy)), (0.001f).xxxx, float4(g_fogParams.m_scatterStartEnabled.x, g_fogParams.m_scatterStartEnabled.y, g_fogParams.m_scatterStartEnabled.z, g_fogParams.m_scatterStartEnabled.w).zzzz);
    r1.y = asuint((fxo_shader_fxo_precise_3755)).y;
    precise float4 fxo_shader_fxo_precise_4036 = saturate(asfloat(r1.yyyy) * float4(g_fogParams.m_scatterStartEnabled.x, g_fogParams.m_scatterStartEnabled.y, g_fogParams.m_scatterStartEnabled.z, g_fogParams.m_scatterStartEnabled.w).wwww);
    r1.y = asuint((fxo_shader_fxo_precise_4036)).y;
    precise float4 fxo_shader_fxo_precise_4307 = asfloat(r1.yyyy) * asfloat(r1.xxxx);
    r1.x = asuint((fxo_shader_fxo_precise_4307)).x;
    r0.w = (r0.wwww & r1.xxxx).w;
    r1.x = asuint((max(float4(g_fogParams.m_scatterColorSunExp.x, g_fogParams.m_scatterColorSunExp.y, g_fogParams.m_scatterColorSunExp.z, g_fogParams.m_scatterColorSunExp.w).wwww, (1e-04f).xxxx))).x;
    precise float4 fxo_shader_fxo_precise_4657 = asfloat(r0.xxyz) + (-float4(g_cameraPos.x, g_cameraPos.y, g_cameraPos.z, g_cameraPos.w).xxyz);
    r1.yzw = asuint((fxo_shader_fxo_precise_4657)).yzw;
    r2.x = asuint((dot(asfloat(r1.yzwy).xyz, asfloat(r1.yzwy).xyz).xxxx)).x;
    r2.y = asuint((rsqrt(asfloat(r2.xxxx)))).y;
    precise float4 fxo_shader_fxo_precise_4962 = asfloat(r1.yzwy) * asfloat(r2.yyyy);
    r3.xyz = asuint((fxo_shader_fxo_precise_4962)).xyz;
    r1.y = asuint((asfloat(((0.001f).xxxx < abs(asfloat(r1.zzzz))) ? 0xffffffffu : 0u))).y;
    r1.y = asuint((asuint(asfloat(r1.yyyy)) != 0u ? asfloat(r1.zzzz) : (0.001f).xxxx)).y;
    precise float4 fxo_shader_fxo_precise_5262 = asfloat(r1.yyyy) * float4(g_fogParams.m_densityHeightFalloffDistance.x, g_fogParams.m_densityHeightFalloffDistance.y, g_fogParams.m_densityHeightFalloffDistance.z, g_fogParams.m_densityHeightFalloffDistance.w).yyyy;
    r1.y = asuint((fxo_shader_fxo_precise_5262)).y;
    r1.z = asuint((exp2((-asfloat(r1.yyyy))))).z;
    precise float4 fxo_shader_fxo_precise_5609 = (-asfloat(r1.zzzz)) + (1.0f).xxxx;
    r1.z = asuint((fxo_shader_fxo_precise_5609)).z;
    precise float4 fxo_shader_fxo_precise_5725 = asfloat(r1.zzzz) * float4(g_fogParamsView.x, g_fogParamsView.y, g_fogParamsView.z, g_fogParamsView.w).xxxx;
    r1.z = asuint((fxo_shader_fxo_precise_5725)).z;
    precise float4 fxo_shader_fxo_precise_5914 = asfloat(r1.zzzz) / asfloat(r1.yyyy);
    r1.y = asuint((fxo_shader_fxo_precise_5914)).y;
    precise float4 fxo_shader_fxo_precise_6032 = mad(asfloat(r2.xxxx), asfloat(r2.yyyy), (-float4(g_fogParams.m_densityHeightFalloffDistance.x, g_fogParams.m_densityHeightFalloffDistance.y, g_fogParams.m_densityHeightFalloffDistance.z, g_fogParams.m_densityHeightFalloffDistance.w).zzzz));
    r1.z = asuint((fxo_shader_fxo_precise_6032)).z;
    r1.z = asuint((max(asfloat(r1.zzzz), (0.0f).xxxx))).z;
    r1.w = asuint((saturate(dot(asfloat(r3.xyzx).xyz, (-float4(g_sunLight.m_dir.x, g_sunLight.m_dir.y, g_sunLight.m_dir.z, 0.0f).xyzx).xyz).xxxx))).w;
    r1.w = asuint((log2(asfloat(r1.wwww)))).w;
    precise float4 fxo_shader_fxo_precise_6611 = asfloat(r1.wwzw) * asfloat(r1.xxyx);
    r1.xz = asuint((fxo_shader_fxo_precise_6611)).xz;
    r1.x = asuint((exp2(asfloat(r1.xxxx)))).x;
    precise float4 fxo_shader_fxo_precise_6778 = asfloat(r1.xxxx) * float4(g_fogParams.m_scatterColorSunExp.x, g_fogParams.m_scatterColorSunExp.y, g_fogParams.m_scatterColorSunExp.z, g_fogParams.m_scatterColorSunExp.w).xyzx;
    r3.xyz = asuint((fxo_shader_fxo_precise_6778)).xyz;
    precise float4 fxo_shader_fxo_precise_7039 = mad(asfloat(r2.xxxx), asfloat(r2.yyyy), (-float4(g_fogParams.m_scatterStartEnabled.x, g_fogParams.m_scatterStartEnabled.y, g_fogParams.m_scatterStartEnabled.z, g_fogParams.m_scatterStartEnabled.w).xxxx));
    r1.x = asuint((fxo_shader_fxo_precise_7039)).x;
    r1.x = asuint((max(asfloat(r1.xxxx), (0.0f).xxxx))).x;
    precise float4 fxo_shader_fxo_precise_7384 = asfloat(r1.xxxx) * asfloat(r1.yyyy);
    r1.x = asuint((fxo_shader_fxo_precise_7384)).x;
    r1.x = asuint((exp2((-asfloat(r1.xxxx))))).x;
    r1.x = asuint((min(asfloat(r1.xxxx), (1.0f).xxxx))).x;
    precise float4 fxo_shader_fxo_precise_7611 = (-asfloat(r1.xxxx)) + (1.0f).xxxx;
    r1.x = asuint((fxo_shader_fxo_precise_7611)).x;
    precise float4 fxo_shader_fxo_precise_7727 = (-asfloat(r1.xxxx)) + (1.0f).xxxx;
    r1.y = asuint((fxo_shader_fxo_precise_7727)).y;
    precise float4 fxo_shader_fxo_precise_7843 = mad(asfloat(r0.wwww), asfloat(r1.yyyy), asfloat(r1.xxxx));
    r1.x = asuint((fxo_shader_fxo_precise_7843)).x;
    precise float4 fxo_shader_fxo_precise_7983 = asfloat(r1.xxxx) * asfloat(r3.xyxz);
    r1.xyw = asuint((fxo_shader_fxo_precise_7983)).xyw;
    r1.z = asuint((exp2((-asfloat(r1.zzzz))))).z;
    r1.z = asuint((min(asfloat(r1.zzzz), (1.0f).xxxx))).z;
    precise float4 fxo_shader_fxo_precise_8214 = (-asfloat(r1.zzzz)) + (1.0f).xxxx;
    r1.z = asuint((fxo_shader_fxo_precise_8214)).z;
    precise float4 fxo_shader_fxo_precise_8330 = (-asfloat(r1.zzzz)) + (1.0f).xxxx;
    r2.y = asuint((fxo_shader_fxo_precise_8330)).y;
    precise float4 fxo_shader_fxo_precise_8446 = mad(asfloat(r0.wwww), asfloat(r2.yyyy), asfloat(r1.zzzz));
    r0.w = asuint((fxo_shader_fxo_precise_8446)).w;
    precise float4 fxo_shader_fxo_precise_8586 = mad(float4(g_fogParams.m_colorEdgeFog.x, g_fogParams.m_colorEdgeFog.y, g_fogParams.m_colorEdgeFog.z, g_fogParams.m_colorEdgeFog.w).xyzx, asfloat(r0.wwww), asfloat(r1.xywx));
    r1.xyz = asuint((fxo_shader_fxo_precise_8586)).xyz;
    precise float4 fxo_shader_fxo_precise_8845 = asfloat(r1.xyzx) * float4(g_fogParams.m_scatterStartEnabled.x, g_fogParams.m_scatterStartEnabled.y, g_fogParams.m_scatterStartEnabled.z, g_fogParams.m_scatterStartEnabled.w).yyyy;
    r1.xyz = asuint((fxo_shader_fxo_precise_8845)).xyz;
    precise float4 fxo_shader_fxo_precise_9110 = mad((-asfloat(r0.wwww)), float4(g_fogParams.m_scatterStartEnabled.x, g_fogParams.m_scatterStartEnabled.y, g_fogParams.m_scatterStartEnabled.z, g_fogParams.m_scatterStartEnabled.w).yyyy, (1.0f).xxxx);
    r1.w = asuint((fxo_shader_fxo_precise_9110)).w;
    if (asuint((float4(g_volumetricFogParams.fogStart, g_volumetricFogParams.fogDistance, asfloat(g_volumetricFogParams.fogTextureDepth), asfloat(g_volumetricFogParams.fogEnabled)).wwww).x) != 0u) {
        r0.w = asuint((sqrt(asfloat(r2.xxxx)))).w;
        precise float4 fxo_shader_fxo_precise_9641 = asfloat(r0.wwww) / float4(g_volumetricFogParams.fogStart, g_volumetricFogParams.fogDistance, asfloat(g_volumetricFogParams.fogTextureDepth), asfloat(g_volumetricFogParams.fogEnabled)).yyyy;
        r0.w = asuint((fxo_shader_fxo_precise_9641)).w;
        precise float4 fxo_shader_fxo_precise_9920 = asfloat(r0.yyyy) * float4(g_jitteredViewProjMat[1][0], g_jitteredViewProjMat[1][1], g_jitteredViewProjMat[1][2], g_jitteredViewProjMat[1][3]).xywx;
        r2.xyz = asuint((fxo_shader_fxo_precise_9920)).xyz;
        precise float4 fxo_shader_fxo_precise_10161 = mad(asfloat(r0.xxxx), float4(g_jitteredViewProjMat[0][0], g_jitteredViewProjMat[0][1], g_jitteredViewProjMat[0][2], g_jitteredViewProjMat[0][3]).xywx, asfloat(r2.xyzx));
        r2.xyz = asuint((fxo_shader_fxo_precise_10161)).xyz;
        precise float4 fxo_shader_fxo_precise_10426 = mad(asfloat(r0.zzzz), float4(g_jitteredViewProjMat[2][0], g_jitteredViewProjMat[2][1], g_jitteredViewProjMat[2][2], g_jitteredViewProjMat[2][3]).xywx, asfloat(r2.xyzx));
        r2.xyz = asuint((fxo_shader_fxo_precise_10426)).xyz;
        precise float4 fxo_shader_fxo_precise_10691 = asfloat(r2.xyzx) + float4(g_jitteredViewProjMat[3][0], g_jitteredViewProjMat[3][1], g_jitteredViewProjMat[3][2], g_jitteredViewProjMat[3][3]).xywx;
        r2.xyz = asuint((fxo_shader_fxo_precise_10691)).xyz;
        precise float4 fxo_shader_fxo_precise_10934 = asfloat(r2.xyxx) / asfloat(r2.zzzz);
        r2.xy = asuint((fxo_shader_fxo_precise_10934)).xy;
        precise float4 fxo_shader_fxo_precise_11064 = saturate(mad(asfloat(r2.xyxx), float4(0.5f, -0.5f, 0.0f, 0.0f), float4(0.5f, 0.5f, 0.0f, 0.0f)));
        r2.xy = asuint((fxo_shader_fxo_precise_11064)).xy;
        r2.w = asuint((float4(asuint(float4(g_volumetricFogParams.fogStart, g_volumetricFogParams.fogDistance, asfloat(g_volumetricFogParams.fogTextureDepth), asfloat(g_volumetricFogParams.fogEnabled)).zzzz)))).w;
        precise float4 fxo_shader_fxo_precise_11468 = asfloat(r0.wwww) * asfloat(r2.wwww);
        r0.w = asuint((fxo_shader_fxo_precise_11468)).w;
        precise float4 fxo_shader_fxo_precise_11596 = asfloat(r0.wwww) / float4(g_volumetricFogParams.curveCConst, g_volumetricFogParams.curvePConst, 0.0f, 0.0f).xxxx;
        r0.w = asuint((fxo_shader_fxo_precise_11596)).w;
        precise float4 fxo_shader_fxo_precise_11801 = asfloat(r0.wwww) + (1.0f).xxxx;
        r0.w = asuint((fxo_shader_fxo_precise_11801)).w;
        r0.w = asuint((log2(asfloat(r0.wwww)))).w;
        precise float4 fxo_shader_fxo_precise_11975 = asfloat(r0.wwww) * float4(g_volumetricFogParams.curveCConst, g_volumetricFogParams.curvePConst, 0.0f, 0.0f).yyyy;
        r0.w = asuint((fxo_shader_fxo_precise_11975)).w;
        precise float4 fxo_shader_fxo_precise_12180 = asfloat(r0.wwww) * (1.0000002f).xxxx;
        r0.w = asuint((fxo_shader_fxo_precise_12180)).w;
        precise float4 fxo_shader_fxo_precise_12303 = saturate(asfloat(r0.wwww) / asfloat(r2.wwww));
        r2.z = asuint((fxo_shader_fxo_precise_12303)).z;
        r2.xyzw = asuint((g_volumetricFogTexture.SampleLevel(SS_FILTER_LINEAR_ADDRESS_CLAMP_shared, asfloat(r2.xyzx).xyz, (0.0f).xxxx.x).xyzw)).xyzw;
        precise float4 fxo_shader_fxo_precise_12591 = mad(asfloat(r1.xyzx), asfloat(r2.wwww), asfloat(r2.xyzx));
        r1.xyz = asuint((fxo_shader_fxo_precise_12591)).xyz;
        precise float4 fxo_shader_fxo_precise_12745 = asfloat(r1.wwww) * asfloat(r2.wwww);
        r1.w = asuint((fxo_shader_fxo_precise_12745)).w;
    }
    r0.w = asuint((asfloat((float4(0.0f, 0.0f, 0.0f, 0.0f) != float4(g_localFogForwardEnable.x, g_localFogForwardEnable.y, g_localFogForwardEnable.z, g_localFogForwardEnable.w).xxxx) ? 0xffffffffu : 0u))).w;
    precise float4 fxo_shader_fxo_precise_13087 = mad(asfloat(r1.xyzx), float4(g_localFogForwardParams.x, g_localFogForwardParams.y, g_localFogForwardParams.z, g_localFogForwardParams.w).wwww, float4(g_localFogForwardParams.x, g_localFogForwardParams.y, g_localFogForwardParams.z, g_localFogForwardParams.w).xyzx);
    r2.xyz = asuint((fxo_shader_fxo_precise_13087)).xyz;
    precise float4 fxo_shader_fxo_precise_13439 = asfloat(r1.wwww) * float4(g_localFogForwardParams.x, g_localFogForwardParams.y, g_localFogForwardParams.z, g_localFogForwardParams.w).wwww;
    r2.w = asuint((fxo_shader_fxo_precise_13439)).w;
    o4.xyzw = (asuint(asfloat(r0.wwww)) != 0u ? asfloat(r2.xyzw) : asfloat(r1.xyzw)).xyzw;
    o3.xyz = (asfloat(r0.xyzx)).xyz;
    o1.xy = (v2.xyxx).xy;
    output.sv_position0 = o0.xyzw;
    output.texcoord0 = o1.xy;
    output.texcoord1 = o2.xyz;
    output.texcoord2 = o3.xyz;
    output.texcoord3 = o4.xyzw;
    return output;
}

PS_OUTPUT fxo_entry1(VS_OUTPUT input)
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
    uint4 r2 = 0u;
    uint4 r3 = 0u;
    uint4 r4 = 0u;
    uint4 r5 = 0u;
    uint4 r6 = 0u;

    v0.xyzw = input.sv_position0;
    v1.xy = input.texcoord0;
    v2.xyz = input.texcoord1;
    v3.xyz = input.texcoord2;
    v4.xyzw = input.texcoord3;

    r0.x = asuint((float4(asint(asuint(float4(g_edgeDrawerData, asfloat(alphaReference), 0.0f, 0.0f).yyyy))))).x;
    precise float4 fxo_shader_fxo_precise_114 = v1.xxyx + float4(g_animationParams.x, g_animationParams.y, g_animationParams.z, g_animationParams.w).xxyx;
    r0.yz = asuint((fxo_shader_fxo_precise_114)).yz;
    r1.xyzw = asuint((tex2D(diffuseSampler, asfloat(r0.yzyy).xy).xyzw)).xyzw;
    precise float4 fxo_shader_fxo_precise_380 = mad((-asfloat(r0.xxxx)), (0.003921569f).xxxx, asfloat(r1.wwww));
    r0.x = asuint((fxo_shader_fxo_precise_380)).x;
    r0.x = asuint((asfloat((asfloat(r0.xxxx) < (0.0f).xxxx) ? 0xffffffffu : 0u))).x;
    if (asuint((asfloat(r0.xxxx)).x) != 0u) {
        discard;
    }
    precise float4 fxo_shader_fxo_precise_668 = asfloat(r1.xyzx) * float4(g_color.x, g_color.y, g_color.z, g_color.w).xyzx;
    r0.xyz = asuint((fxo_shader_fxo_precise_668)).xyz;
    r2.xyz = asuint((log2(asfloat(r0.xyzx)))).xyz;
    precise float4 fxo_shader_fxo_precise_878 = asfloat(r0.yyyy) + asfloat(r0.xxxx);
    r0.x = asuint((fxo_shader_fxo_precise_878)).x;
    precise float4 fxo_shader_fxo_precise_994 = mad(asfloat(r1.zzzz), float4(g_color.x, g_color.y, g_color.z, g_color.w).zzzz, asfloat(r0.xxxx));
    r0.x = asuint((fxo_shader_fxo_precise_994)).x;
    precise float4 fxo_shader_fxo_precise_1171 = asfloat(r1.wwww) * float4(g_color.x, g_color.y, g_color.z, g_color.w).wwww;
    o0.w = (fxo_shader_fxo_precise_1171).w;
    precise float4 fxo_shader_fxo_precise_1320 = saturate(asfloat(r0.xxxx) * float4(g_metallicConversions.x, g_metallicConversions.y, g_metallicConversions.z, g_metallicConversions.w).wwww);
    r0.x = asuint((fxo_shader_fxo_precise_1320)).x;
    r0.x = asuint((log2(asfloat(r0.xxxx)))).x;
    precise float4 fxo_shader_fxo_precise_1590 = asfloat(r0.xxxx) * float4(g_glossConversions.x, g_glossConversions.y, g_glossConversions.z, g_glossConversions.w).wwww;
    r0.x = asuint((fxo_shader_fxo_precise_1590)).x;
    r0.x = asuint((exp2(asfloat(r0.xxxx)))).x;
    precise float4 fxo_shader_fxo_precise_1838 = asfloat(r2.xxyz) * float4(g_albedoConversions.x, g_albedoConversions.y, g_albedoConversions.z, g_albedoConversions.w).zzzz;
    r0.yzw = asuint((fxo_shader_fxo_precise_1838)).yzw;
    r0.yzw = asuint((exp2(asfloat(r0.yyzw)))).yzw;
    precise float4 fxo_shader_fxo_precise_2098 = mad(float4(g_albedoConversions.x, g_albedoConversions.y, g_albedoConversions.z, g_albedoConversions.w).yyyy, asfloat(r0.yyzw), float4(g_albedoConversions.x, g_albedoConversions.y, g_albedoConversions.z, g_albedoConversions.w).xxxx);
    r0.yzw = asuint((fxo_shader_fxo_precise_2098)).yzw;
    r1.x = asuint((dot(asfloat(r0.yzwy).xyz, float4(0.2125f, 0.7154f, 0.0721f, 0.0f).xyz).xxxx)).x;
    precise float4 fxo_shader_fxo_precise_2503 = (-asfloat(r0.yzwy)) + asfloat(r1.xxxx);
    r1.xyz = asuint((fxo_shader_fxo_precise_2503)).xyz;
    precise float4 fxo_shader_fxo_precise_2628 = mad((-float4(g_albedoConversions.x, g_albedoConversions.y, g_albedoConversions.z, g_albedoConversions.w).wwww), asfloat(r1.xxyz), asfloat(r0.yyzw));
    r0.yzw = asuint((fxo_shader_fxo_precise_2628)).yzw;
    r0.yzw = asuint((max(asfloat(r0.yyzw), float4(0.0f, 0.0f, 0.0f, 0.0f)))).yzw;
    r0.yzw = asuint((log2(asfloat(r0.yyzw)))).yzw;
    precise float4 fxo_shader_fxo_precise_2991 = asfloat(r0.yyzw) * float4(g_gammaCorrection.x, g_gammaCorrection.y, g_gammaCorrection.z, g_gammaCorrection.w).xxxx;
    r0.yzw = asuint((fxo_shader_fxo_precise_2991)).yzw;
    r0.yzw = asuint((exp2(asfloat(r0.yyzw)))).yzw;
    precise float4 fxo_shader_fxo_precise_3243 = asfloat(r0.yyyy) + (0.004f).xxxx;
    r1.x = asuint((fxo_shader_fxo_precise_3243)).x;
    precise float4 fxo_shader_fxo_precise_3356 = asfloat(r0.yzwy) / asfloat(r1.xxxx);
    r1.xyz = asuint((fxo_shader_fxo_precise_3356)).xyz;
    precise float4 fxo_shader_fxo_precise_3478 = asfloat(r1.xyzx) + float4(-1.0f, -1.0f, -1.0f, 0.0f);
    r1.xyz = asuint((fxo_shader_fxo_precise_3478)).xyz;
    r1.w = asuint((saturate(float4(g_metallicConversions.x, g_metallicConversions.y, g_metallicConversions.z, g_metallicConversions.w).xxxx))).w;
    r1.w = asuint((log2(asfloat(r1.wwww)))).w;
    precise float4 fxo_shader_fxo_precise_3807 = asfloat(r1.wwww) * (0.45f).xxxx;
    r1.w = asuint((fxo_shader_fxo_precise_3807)).w;
    r1.w = asuint((exp2(asfloat(r1.wwww)))).w;
    precise float4 fxo_shader_fxo_precise_3967 = asfloat(r0.xxxx) * asfloat(r1.wwww);
    r0.x = asuint((fxo_shader_fxo_precise_3967)).x;
    precise float4 fxo_shader_fxo_precise_4085 = asfloat(r0.xxxx) * asfloat(r0.xxxx);
    r1.w = asuint((fxo_shader_fxo_precise_4085)).w;
    precise float4 fxo_shader_fxo_precise_4203 = asfloat(r1.wwww) * (3.2f).xxxx;
    r1.w = asuint((fxo_shader_fxo_precise_4203)).w;
    r1.w = asuint((min(asfloat(r1.wwww), (1.0f).xxxx))).w;
    precise float4 fxo_shader_fxo_precise_4375 = mad(asfloat(r1.wwww), asfloat(r1.xyzx), float4(1.0f, 1.0f, 1.0f, 0.0f));
    r1.xyz = asuint((fxo_shader_fxo_precise_4375)).xyz;
    precise float4 fxo_shader_fxo_precise_4533 = asfloat(r0.xxxx) * asfloat(r1.xyzx);
    r2.xyz = asuint((fxo_shader_fxo_precise_4533)).xyz;
    precise float4 fxo_shader_fxo_precise_4655 = mad((-asfloat(r0.xxxx)), asfloat(r1.xyzx), float4(1.0f, 1.0f, 1.0f, 0.0f));
    r3.xyz = asuint((fxo_shader_fxo_precise_4655)).xyz;
    precise float4 fxo_shader_fxo_precise_4816 = (-v3.xyzx) + float4(g_cameraPos.x, g_cameraPos.y, g_cameraPos.z, g_cameraPos.w).xyzx;
    r4.xyz = asuint((fxo_shader_fxo_precise_4816)).xyz;
    r2.w = asuint((dot(asfloat(r4.xyzx).xyz, asfloat(r4.xyzx).xyz).xxxx)).w;
    r2.w = asuint((rsqrt(asfloat(r2.wwww)))).w;
    precise float4 fxo_shader_fxo_precise_5112 = mad(asfloat(r4.xyzx), asfloat(r2.wwww), (-float4(g_sunLight.m_dir.x, g_sunLight.m_dir.y, g_sunLight.m_dir.z, 0.0f).xyzx));
    r5.xyz = asuint((fxo_shader_fxo_precise_5112)).xyz;
    precise float4 fxo_shader_fxo_precise_5320 = asfloat(r2.wwww) * asfloat(r4.xyzx);
    r4.xyz = asuint((fxo_shader_fxo_precise_5320)).xyz;
    r2.w = asuint((dot(asfloat(r5.xyzx).xyz, asfloat(r5.xyzx).xyz).xxxx)).w;
    r2.w = asuint((rsqrt(asfloat(r2.wwww)))).w;
    precise float4 fxo_shader_fxo_precise_5567 = asfloat(r2.wwww) * asfloat(r5.xyzx);
    r5.xyz = asuint((fxo_shader_fxo_precise_5567)).xyz;
    r2.w = asuint((dot((-float4(g_sunLight.m_dir.x, g_sunLight.m_dir.y, g_sunLight.m_dir.z, 0.0f).xyzx).xyz, asfloat(r5.xyzx).xyz).xxxx)).w;
    r3.w = asuint((saturate(dot(v2.xyzx.xyz, asfloat(r5.xyzx).xyz).xxxx))).w;
    precise float4 fxo_shader_fxo_precise_5908 = mad(asfloat(r2.wwww), (-5.55473f).xxxx, (-6.98316f).xxxx);
    r4.w = asuint((fxo_shader_fxo_precise_5908)).w;
    precise float4 fxo_shader_fxo_precise_6038 = asfloat(r2.wwww) * asfloat(r4.wwww);
    r4.w = asuint((fxo_shader_fxo_precise_6038)).w;
    precise float4 fxo_shader_fxo_precise_6156 = asfloat(r2.wwww) * asfloat(r2.wwww);
    r2.w = asuint((fxo_shader_fxo_precise_6156)).w;
    r4.w = asuint((exp2(asfloat(r4.wwww)))).w;
    precise float4 fxo_shader_fxo_precise_6321 = mad(asfloat(r3.xyzx), asfloat(r4.wwww), asfloat(r2.xyzx));
    r2.xyz = asuint((fxo_shader_fxo_precise_6321)).xyz;
    precise float4 fxo_shader_fxo_precise_6465 = asfloat(r0.xxxx) * (50.0f).xxxx;
    r3.x = asuint((fxo_shader_fxo_precise_6465)).x;
    r3.y = asuint((log2(float4(g_glossConversions.x, g_glossConversions.y, g_glossConversions.z, g_glossConversions.w).xxxx))).y;
    precise float4 fxo_shader_fxo_precise_6708 = asfloat(r3.yyyy) * (0.625f).xxxx;
    r3.y = asuint((fxo_shader_fxo_precise_6708)).y;
    r3.y = asuint((exp2(asfloat(r3.yyyy)))).y;
    precise float4 fxo_shader_fxo_precise_6868 = mad((-asfloat(r3.yyyy)), (1.3f).xxxx, (0.3f).xxxx);
    r3.z = asuint((fxo_shader_fxo_precise_6868)).z;
    r3.z = asuint((max(asfloat(r3.zzzz), (0.0f).xxxx))).z;
    precise float4 fxo_shader_fxo_precise_7060 = mad((-asfloat(r3.yyyy)), asfloat(r3.yyyy), (1.0f).xxxx);
    r5.x = asuint((fxo_shader_fxo_precise_7060)).x;
    precise float4 fxo_shader_fxo_precise_7198 = asfloat(r3.yyyy) * (1.35f).xxxx;
    r3.y = asuint((fxo_shader_fxo_precise_7198)).y;
    r3.xy = asuint((min(asfloat(r3.xyxx), float4(1.0f, 1.0f, 0.0f, 0.0f)))).xy;
    precise float4 fxo_shader_fxo_precise_7391 = mad(asfloat(r5.xxxx), asfloat(r5.xxxx), asfloat(r3.zzzz));
    r3.z = asuint((fxo_shader_fxo_precise_7391)).z;
    r4.w = asuint((max(asfloat(r3.zzzz), (0.01597927f).xxxx))).w;
    precise float4 fxo_shader_fxo_precise_7590 = asfloat(r4.wwww) * asfloat(r4.wwww);
    r4.w = asuint((fxo_shader_fxo_precise_7590)).w;
    precise float4 fxo_shader_fxo_precise_7708 = asfloat(r4.wwww) * asfloat(r4.wwww);
    r4.w = asuint((fxo_shader_fxo_precise_7708)).w;
    precise float4 fxo_shader_fxo_precise_7826 = mad(asfloat(r3.wwww), asfloat(r4.wwww), (-asfloat(r3.wwww)));
    r5.w = asuint((fxo_shader_fxo_precise_7826)).w;
    precise float4 fxo_shader_fxo_precise_7969 = mad(asfloat(r5.wwww), asfloat(r3.wwww), (1.0f).xxxx);
    r3.w = asuint((fxo_shader_fxo_precise_7969)).w;
    precise float4 fxo_shader_fxo_precise_8104 = asfloat(r3.wwww) * asfloat(r3.wwww);
    r3.w = asuint((fxo_shader_fxo_precise_8104)).w;
    precise float4 fxo_shader_fxo_precise_8222 = asfloat(r3.wwww) * (3.1415925f).xxxx;
    r3.w = asuint((fxo_shader_fxo_precise_8222)).w;
    precise float4 fxo_shader_fxo_precise_8335 = asfloat(r4.wwww) / asfloat(r3.wwww);
    r3.w = asuint((fxo_shader_fxo_precise_8335)).w;
    precise float4 fxo_shader_fxo_precise_8453 = asfloat(r3.zzzz) * asfloat(r3.zzzz);
    r4.w = asuint((fxo_shader_fxo_precise_8453)).w;
    precise float4 fxo_shader_fxo_precise_8571 = asfloat(r2.wwww) * asfloat(r3.zzzz);
    r2.w = asuint((fxo_shader_fxo_precise_8571)).w;
    precise float4 fxo_shader_fxo_precise_8689 = mad(asfloat(r2.wwww), (2.5f).xxxx, (-1.0f).xxxx);
    r2.w = asuint((fxo_shader_fxo_precise_8689)).w;
    precise float4 fxo_shader_fxo_precise_8819 = asfloat(r4.wwww) * (0.5f).xxxx;
    r3.z = asuint((fxo_shader_fxo_precise_8819)).z;
    precise float4 fxo_shader_fxo_precise_8932 = mad((-asfloat(r4.wwww)), (0.5f).xxxx, (1.0f).xxxx);
    r4.w = asuint((fxo_shader_fxo_precise_8932)).w;
    r5.w = asuint((dot(asfloat(r4.xyzx).xyz, v2.xyzx.xyz).xxxx)).w;
    r5.y = asuint((abs(asfloat(r5.wwww)))).y;
    r5.z = asuint((saturate(dot(v2.xyzx.xyz, (-float4(g_sunLight.m_dir.x, g_sunLight.m_dir.y, g_sunLight.m_dir.z, 0.0f).xyzx).xyz).xxxx))).z;
    precise float4 fxo_shader_fxo_precise_9321 = mad(asfloat(r5.yzyy), asfloat(r4.wwww), asfloat(r3.zzzz));
    r6.xy = asuint((fxo_shader_fxo_precise_9321)).xy;
    precise float4 fxo_shader_fxo_precise_9463 = mad(asfloat(r6.xxxx), asfloat(r6.yyyy), (1.1755e-38f).xxxx);
    r3.z = asuint((fxo_shader_fxo_precise_9463)).z;
    precise float4 fxo_shader_fxo_precise_9598 = (0.25f).xxxx / asfloat(r3.zzzz);
    r3.z = asuint((fxo_shader_fxo_precise_9598)).z;
    precise float4 fxo_shader_fxo_precise_9711 = asfloat(r3.zzzz) * asfloat(r3.wwww);
    r3.z = asuint((fxo_shader_fxo_precise_9711)).z;
    precise float4 fxo_shader_fxo_precise_9829 = asfloat(r3.xxxx) * asfloat(r3.zzzz);
    r3.z = asuint((fxo_shader_fxo_precise_9829)).z;
    precise float4 fxo_shader_fxo_precise_9947 = asfloat(r2.xyzx) * asfloat(r3.zzzz);
    r2.xyz = asuint((fxo_shader_fxo_precise_9947)).xyz;
    precise float4 fxo_shader_fxo_precise_10069 = mad(asfloat(r5.yyyz), float4(0.0f, 0.0f, -5.55473f, -5.55473f), float4(0.0f, 0.0f, -6.98316f, -6.98316f));
    r3.zw = asuint((fxo_shader_fxo_precise_10069)).zw;
    precise float4 fxo_shader_fxo_precise_10241 = asfloat(r5.yyyz) * asfloat(r3.zzzw);
    r3.zw = asuint((fxo_shader_fxo_precise_10241)).zw;
    r3.zw = asuint((exp2(asfloat(r3.zzzw)))).zw;
    precise float4 fxo_shader_fxo_precise_10412 = mad(asfloat(r2.wwww), asfloat(r3.zzzw), float4(0.0f, 0.0f, 1.0f, 1.0f));
    r3.zw = asuint((fxo_shader_fxo_precise_10412)).zw;
    precise float4 fxo_shader_fxo_precise_10570 = asfloat(r3.wwww) * asfloat(r3.zzzz);
    r2.w = asuint((fxo_shader_fxo_precise_10570)).w;
    precise float4 fxo_shader_fxo_precise_10690 = asfloat(r2.wwww) * (0.3183099f).xxxx;
    r2.w = asuint((fxo_shader_fxo_precise_10690)).w;
    precise float4 fxo_shader_fxo_precise_10805 = (-asfloat(r1.wwww)) + (1.0f).xxxx;
    r3.z = asuint((fxo_shader_fxo_precise_10805)).z;
    precise float4 fxo_shader_fxo_precise_10923 = asfloat(r2.wwww) * asfloat(r3.zzzz);
    r2.w = asuint((fxo_shader_fxo_precise_10923)).w;
    precise float4 fxo_shader_fxo_precise_11043 = asfloat(r5.zzzz) * asfloat(r2.xyzw);
    r2.xyzw = asuint((fxo_shader_fxo_precise_11043)).xyzw;
    precise float4 fxo_shader_fxo_precise_11169 = mad(asfloat(r0.yzwy), asfloat(r2.wwww), asfloat(r2.xyzx));
    r2.xyz = asuint((fxo_shader_fxo_precise_11169)).xyz;
    r2.w = asuint((dot((-asfloat(r4.xyzx)).xyz, v2.xyzx.xyz).xxxx)).w;
    precise float4 fxo_shader_fxo_precise_11386 = asfloat(r2.wwww) + asfloat(r2.wwww);
    r2.w = asuint((fxo_shader_fxo_precise_11386)).w;
    precise float4 fxo_shader_fxo_precise_11506 = mad(v2.xyzx, (-asfloat(r2.wwww)), (-asfloat(r4.xyzx)));
    r4.xyz = asuint((fxo_shader_fxo_precise_11506)).xyz;
    precise float4 fxo_shader_fxo_precise_11649 = asfloat(r4.xyzx) + (-v2.xyzx);
    r4.xyz = asuint((fxo_shader_fxo_precise_11649)).xyz;
    precise float4 fxo_shader_fxo_precise_11767 = mad(asfloat(r3.yyyy), asfloat(r4.xxyz), v2.xxyz);
    r3.yzw = asuint((fxo_shader_fxo_precise_11767)).yzw;
    precise float4 fxo_shader_fxo_precise_11904 = asfloat(r5.yyyy) + asfloat(r5.yyyy);
    r2.w = asuint((fxo_shader_fxo_precise_11904)).w;
    r4.xyzw = asuint((tex2Dlod(g_EnvBRDFLutSampler, float4(asfloat(r5.xyxx).xy, 0.0f, (0.0f).xxxx.x)).xyzw)).xyzw;
    precise float4 fxo_shader_fxo_precise_12139 = asfloat(r5.xxxx) * asfloat(r5.xxxx);
    r4.w = asuint((fxo_shader_fxo_precise_12139)).w;
    precise float4 fxo_shader_fxo_precise_12259 = mad(asfloat(r4.wwww), float4(g_PMREMMipsNumber.x, g_PMREMMipsNumber.y, g_PMREMMipsNumber.z, g_PMREMMipsNumber.w).xxxx, float4(g_PMREMMipsNumber.x, g_PMREMMipsNumber.y, g_PMREMMipsNumber.z, g_PMREMMipsNumber.w).yyyy);
    r4.w = asuint((fxo_shader_fxo_precise_12259)).w;
    r4.w = asuint((max(asfloat(r4.wwww), (0.0f).xxxx))).w;
    r2.w = asuint((min(asfloat(r2.wwww), (1.0f).xxxx))).w;
    precise float4 fxo_shader_fxo_precise_12677 = mad(asfloat(r2.wwww), (0.5f).xxxx, (0.5f).xxxx);
    r2.w = asuint((fxo_shader_fxo_precise_12677)).w;
    precise float4 fxo_shader_fxo_precise_12809 = asfloat(r2.wwww) * asfloat(r4.wwww);
    r2.w = asuint((fxo_shader_fxo_precise_12809)).w;
    r5.xyzw = asuint((g_PMREM.SampleLevel(g_PMREMSml_shared, asfloat(r3.yzwy).xyz, asfloat(r2.wwww).x).xyzw)).xyzw;
    precise float4 fxo_shader_fxo_precise_13045 = asfloat(r5.xxyz) * asfloat(r5.xxyz);
    r3.yzw = asuint((fxo_shader_fxo_precise_13045)).yzw;
    precise float4 fxo_shader_fxo_precise_13169 = asfloat(r5.wwww) * (9.0f).xxxx;
    r2.w = asuint((fxo_shader_fxo_precise_13169)).w;
    r2.w = asuint((exp2(asfloat(r2.wwww)))).w;
    precise float4 fxo_shader_fxo_precise_13331 = asfloat(r2.wwww) * asfloat(r3.yyzw);
    r3.yzw = asuint((fxo_shader_fxo_precise_13331)).yzw;
    precise float4 fxo_shader_fxo_precise_13455 = asfloat(r3.yyzw) * float4(0.0f, 0.125f, 0.125f, 0.125f);
    r3.yzw = asuint((fxo_shader_fxo_precise_13455)).yzw;
    precise float4 fxo_shader_fxo_precise_13593 = asfloat(r1.xyzx) * asfloat(r3.yzwy);
    r1.xyz = asuint((fxo_shader_fxo_precise_13593)).xyz;
    precise float4 fxo_shader_fxo_precise_13717 = (-asfloat(r4.yyyy)) + asfloat(r4.xxxx);
    r2.w = asuint((fxo_shader_fxo_precise_13717)).w;
    precise float4 fxo_shader_fxo_precise_13840 = mad(asfloat(r0.xxxx), asfloat(r2.wwww), asfloat(r4.yyyy));
    r0.x = asuint((fxo_shader_fxo_precise_13840)).x;
    precise float4 fxo_shader_fxo_precise_13982 = saturate((-asfloat(r1.wwww)) + asfloat(r4.zzzz));
    r1.w = asuint((fxo_shader_fxo_precise_13982)).w;
    precise float4 fxo_shader_fxo_precise_14115 = asfloat(r0.xxxx) * asfloat(r1.xyzx);
    r1.xyz = asuint((fxo_shader_fxo_precise_14115)).xyz;
    precise float4 fxo_shader_fxo_precise_14239 = asfloat(r3.xxxx) * asfloat(r1.xyzx);
    r1.xyz = asuint((fxo_shader_fxo_precise_14239)).xyz;
    precise float4 fxo_shader_fxo_precise_14363 = v2.yyyy * v2.yyyy;
    r0.x = asuint((fxo_shader_fxo_precise_14363)).x;
    precise float4 fxo_shader_fxo_precise_14465 = mad(v2.xxxx, v2.xxxx, (-asfloat(r0.xxxx)));
    r0.x = asuint((fxo_shader_fxo_precise_14465)).x;
    precise float4 fxo_shader_fxo_precise_14592 = v2.yzzx * v2.xyzz;
    r3.xyzw = asuint((fxo_shader_fxo_precise_14592)).xyzw;
    r4.x = asuint((dot(float4(g_sh9[3].x, g_sh9[3].y, g_sh9[3].z, g_sh9[3].w).xyzw.xyzw, asfloat(r3.xyzw).xyzw).xxxx)).x;
    r4.y = asuint((dot(float4(g_sh9[4].x, g_sh9[4].y, g_sh9[4].z, g_sh9[4].w).xyzw.xyzw, asfloat(r3.xyzw).xyzw).xxxx)).y;
    r4.z = asuint((dot(float4(g_sh9[5].x, g_sh9[5].y, g_sh9[5].z, g_sh9[5].w).xyzw.xyzw, asfloat(r3.xyzw).xyzw).xxxx)).z;
    precise float4 fxo_shader_fxo_precise_15066 = mad(float4(g_sh9[6].x, g_sh9[6].y, g_sh9[6].z, g_sh9[6].w).xyzx, asfloat(r0.xxxx), asfloat(r4.xyzx));
    r3.xyz = asuint((fxo_shader_fxo_precise_15066)).xyz;
    r0.x = asuint((dot(float4(g_sh9[0].x, g_sh9[0].y, g_sh9[0].z, g_sh9[0].w).wyzw.xyz, v2.xyzx.xyz).xxxx)).x;
    precise float4 fxo_shader_fxo_precise_15366 = asfloat(r0.xxxx) + float4(g_sh9[0].x, g_sh9[0].y, g_sh9[0].z, g_sh9[0].w).xxxx;
    r4.x = asuint((fxo_shader_fxo_precise_15366)).x;
    r0.x = asuint((dot(float4(g_sh9[1].x, g_sh9[1].y, g_sh9[1].z, g_sh9[1].w).wyzw.xyz, v2.xyzx.xyz).xxxx)).x;
    precise float4 fxo_shader_fxo_precise_15640 = asfloat(r0.xxxx) + float4(g_sh9[1].x, g_sh9[1].y, g_sh9[1].z, g_sh9[1].w).xxxx;
    r4.y = asuint((fxo_shader_fxo_precise_15640)).y;
    r0.x = asuint((dot(float4(g_sh9[2].x, g_sh9[2].y, g_sh9[2].z, g_sh9[2].w).wyzw.xyz, v2.xyzx.xyz).xxxx)).x;
    precise float4 fxo_shader_fxo_precise_15914 = asfloat(r0.xxxx) + float4(g_sh9[2].x, g_sh9[2].y, g_sh9[2].z, g_sh9[2].w).xxxx;
    r4.z = asuint((fxo_shader_fxo_precise_15914)).z;
    precise float4 fxo_shader_fxo_precise_16077 = asfloat(r3.xyzx) + asfloat(r4.xyzx);
    r3.xyz = asuint((fxo_shader_fxo_precise_16077)).xyz;
    r3.xyz = asuint((max(asfloat(r3.xyzx), float4(1e-04f, 1e-04f, 1e-04f, 0.0f)))).xyz;
    precise float4 fxo_shader_fxo_precise_16283 = asfloat(r3.xyzx) * float4(g_sunLight.m_ambientTint.x, g_sunLight.m_ambientTint.y, g_sunLight.m_ambientTint.z, g_sunLight.m_ambientTint.w).xyzx;
    r3.xyz = asuint((fxo_shader_fxo_precise_16283)).xyz;
    precise float4 fxo_shader_fxo_precise_16514 = asfloat(r0.yzwy) * asfloat(r3.xyzx);
    r0.xyz = asuint((fxo_shader_fxo_precise_16514)).xyz;
    precise float4 fxo_shader_fxo_precise_16638 = mad(asfloat(r0.xyzx), asfloat(r1.wwww), asfloat(r1.xyzx));
    r0.xyz = asuint((fxo_shader_fxo_precise_16638)).xyz;
    precise float4 fxo_shader_fxo_precise_16784 = float4(g_HDRParams.x, g_HDRParams.y, g_HDRParams.z, g_HDRParams.w).yyyy * float4(g_sunLight.m_color.x, g_sunLight.m_color.y, g_sunLight.m_color.z, g_sunLight.m_color.w).xyzx;
    r1.xyz = asuint((fxo_shader_fxo_precise_16784)).xyz;
    precise float4 fxo_shader_fxo_precise_17046 = mad(asfloat(r2.xyzx), asfloat(r1.xyzx), asfloat(r0.xyzx));
    r0.xyz = asuint((fxo_shader_fxo_precise_17046)).xyz;
    precise float4 fxo_shader_fxo_precise_17192 = mad(asfloat(r0.xyzx), v4.wwww, v4.xyzx);
    o0.xyz = (fxo_shader_fxo_precise_17192).xyz;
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
            SrcBlend = SRC_ALPHA;
            DestBlend = INV_SRC_ALPHA;
            BlendOp = ADD;
            SrcBlendAlpha = SRC_ALPHA;
            DestBlendAlpha = INV_SRC_ALPHA;
            BlendOpAlpha = ADD;
            DepthAccess = READ;
            DepthBias = 0.0;
            SlopeScaledDepthBias = 0.0;
            DepthFunc = ((g_reverseDepthEnable) ? GEQUAL : LEQUAL);
            CullMode = NONE;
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
        PixelShader = compile ps_4_0 fxo_entry1();
    }
}

