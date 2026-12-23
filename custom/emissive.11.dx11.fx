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
float4 g_emissiveParams < int exposed = 1; string groupName = "Emissive.params"; string xName = "phaseMapTiling"; string yName = "phaseMapWeight"; string zName = "frequency"; string wName = "emissiveLuminance"; string xyzwControl = "Slider"; float4 xzRange = {0, 10, 0.01, 2}; float4 ywRange = {0, 100, 0.01, 2}; >;
float4 g_coldColor < int exposed = 1; string groupName = "Emissive.params"; string name = "ColdColor"; string control = "ColorPicker"; >;
float4 g_hotColor < int exposed = 1; string groupName = "Emissive.params"; string name = "HotColor"; string control = "ColorPicker"; >;
float g_visibilityTunnelCompensation < int exposed = 1; string name = "Vis. Tunnel compensation"; string desc = "Amplifies the effect of the visibility tunnel. The higher the value, the more aggressively the tunnel reduces object transparency."; string groupName = "Emissive.params"; >;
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
selection bool g_maskFromTex < int exposed = 1; string name = "Use mask from Y tex channel"; string groupName = "Emissive.params"; > = false : [true, false];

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
Texture2D emissiveTexture < int exposed = 1; string name = "emissive Map"; string groupName = "Emissive.textures"; >;
Texture2D phaseTexture < int exposed = 1; string name = "emissive Phase Map"; string groupName = "Emissive.textures"; >;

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
    float4 o5 = 0;
    uint4 r0 = 0u;
    uint4 r1 = 0u;
    uint4 r2 = 0u;
    uint4 r3 = 0u;
    uint4 r4 = 0u;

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
    r0.w = asuint((dot(asfloat(r0.xyzx).xyz, asfloat(r0.xyzx).xyz).xxxx)).w;
    r1.x = asuint((sqrt(asfloat(r0.wwww)))).x;
    r0.w = asuint((rsqrt(asfloat(r0.wwww)))).w;
    precise float4 fxo_shader_fxo_precise_710 = asfloat(r0.wwww) * asfloat(r0.xyzx);
    r0.xyz = asuint((fxo_shader_fxo_precise_710)).xyz;
    precise float4 fxo_shader_fxo_precise_830 = mad(asfloat(r0.xyzx), asfloat(r1.xxxx), float4(g_world[3][0], g_world[3][1], g_world[3][2], g_world[3][3]).xyzx);
    r0.xyz = asuint((fxo_shader_fxo_precise_830)).xyz;
    precise float4 fxo_shader_fxo_precise_1027 = asfloat(r0.yyyy) * float4(g_viewProjMat[1][0], g_viewProjMat[1][1], g_viewProjMat[1][2], g_viewProjMat[1][3]).xyzw;
    r1.xyzw = asuint((fxo_shader_fxo_precise_1027)).xyzw;
    precise float4 fxo_shader_fxo_precise_1230 = mad(asfloat(r0.xxxx), float4(g_viewProjMat[0][0], g_viewProjMat[0][1], g_viewProjMat[0][2], g_viewProjMat[0][3]).xyzw, asfloat(r1.xyzw));
    r1.xyzw = asuint((fxo_shader_fxo_precise_1230)).xyzw;
    precise float4 fxo_shader_fxo_precise_1455 = mad(asfloat(r0.zzzz), float4(g_viewProjMat[2][0], g_viewProjMat[2][1], g_viewProjMat[2][2], g_viewProjMat[2][3]).xyzw, asfloat(r1.xyzw));
    r1.xyzw = asuint((fxo_shader_fxo_precise_1455)).xyzw;
    precise float4 fxo_shader_fxo_precise_1680 = asfloat(r1.xyzw) + float4(g_viewProjMat[3][0], g_viewProjMat[3][1], g_viewProjMat[3][2], g_viewProjMat[3][3]).xyzw;
    r1.xyzw = asuint((fxo_shader_fxo_precise_1680)).xyzw;
    r0.w = asuint((asfloat((float4(0.0f, 0.0f, 0.0f, 0.0f) != float4(g_fogParams.m_colorEdgeFog.x, g_fogParams.m_colorEdgeFog.y, g_fogParams.m_colorEdgeFog.z, g_fogParams.m_colorEdgeFog.w).wwww) ? 0xffffffffu : 0u))).w;
    precise float4 fxo_shader_fxo_precise_2099 = asfloat(r0.xzxz) + (-float4(g_fogParams.m_innerBB.x, g_fogParams.m_innerBB.y, g_fogParams.m_innerBB.z, g_fogParams.m_innerBB.w).xyzw);
    r2.xyzw = asuint((fxo_shader_fxo_precise_2099)).xyzw;
    precise float4 fxo_shader_fxo_precise_2321 = saturate(asfloat(r2.xyzw) * float4(g_fogParams.m_outerBB.x, g_fogParams.m_outerBB.y, g_fogParams.m_outerBB.z, g_fogParams.m_outerBB.w).xyzw);
    r2.xyzw = asuint((fxo_shader_fxo_precise_2321)).xyzw;
    r2.xy = asuint((max(asfloat(r2.ywyy), asfloat(r2.xzxx)))).xy;
    r2.x = asuint((max(asfloat(r2.yyyy), asfloat(r2.xxxx)))).x;
    precise float4 fxo_shader_fxo_precise_2680 = mad((-asfloat(r0.yyyy)), (0.001f).xxxx, float4(g_fogParams.m_scatterStartEnabled.x, g_fogParams.m_scatterStartEnabled.y, g_fogParams.m_scatterStartEnabled.z, g_fogParams.m_scatterStartEnabled.w).zzzz);
    r2.y = asuint((fxo_shader_fxo_precise_2680)).y;
    precise float4 fxo_shader_fxo_precise_2960 = saturate(asfloat(r2.yyyy) * float4(g_fogParams.m_scatterStartEnabled.x, g_fogParams.m_scatterStartEnabled.y, g_fogParams.m_scatterStartEnabled.z, g_fogParams.m_scatterStartEnabled.w).wwww);
    r2.y = asuint((fxo_shader_fxo_precise_2960)).y;
    precise float4 fxo_shader_fxo_precise_3231 = asfloat(r2.yyyy) * asfloat(r2.xxxx);
    r2.x = asuint((fxo_shader_fxo_precise_3231)).x;
    r0.w = (r0.wwww & r2.xxxx).w;
    r2.x = asuint((max(float4(g_fogParams.m_scatterColorSunExp.x, g_fogParams.m_scatterColorSunExp.y, g_fogParams.m_scatterColorSunExp.z, g_fogParams.m_scatterColorSunExp.w).wwww, (1e-04f).xxxx))).x;
    precise float4 fxo_shader_fxo_precise_3580 = asfloat(r0.xxyz) + (-float4(g_cameraPos.x, g_cameraPos.y, g_cameraPos.z, g_cameraPos.w).xxyz);
    r2.yzw = asuint((fxo_shader_fxo_precise_3580)).yzw;
    r3.x = asuint((dot(asfloat(r2.yzwy).xyz, asfloat(r2.yzwy).xyz).xxxx)).x;
    r3.y = asuint((rsqrt(asfloat(r3.xxxx)))).y;
    precise float4 fxo_shader_fxo_precise_3885 = asfloat(r2.yzwy) * asfloat(r3.yyyy);
    r4.xyz = asuint((fxo_shader_fxo_precise_3885)).xyz;
    r2.y = asuint((asfloat(((0.001f).xxxx < abs(asfloat(r2.zzzz))) ? 0xffffffffu : 0u))).y;
    r2.y = asuint((asuint(asfloat(r2.yyyy)) != 0u ? asfloat(r2.zzzz) : (0.001f).xxxx)).y;
    precise float4 fxo_shader_fxo_precise_4183 = asfloat(r2.yyyy) * float4(g_fogParams.m_densityHeightFalloffDistance.x, g_fogParams.m_densityHeightFalloffDistance.y, g_fogParams.m_densityHeightFalloffDistance.z, g_fogParams.m_densityHeightFalloffDistance.w).yyyy;
    r2.y = asuint((fxo_shader_fxo_precise_4183)).y;
    r2.z = asuint((exp2((-asfloat(r2.yyyy))))).z;
    precise float4 fxo_shader_fxo_precise_4530 = (-asfloat(r2.zzzz)) + (1.0f).xxxx;
    r2.z = asuint((fxo_shader_fxo_precise_4530)).z;
    precise float4 fxo_shader_fxo_precise_4645 = asfloat(r2.zzzz) * float4(g_fogParamsView.x, g_fogParamsView.y, g_fogParamsView.z, g_fogParamsView.w).xxxx;
    r2.z = asuint((fxo_shader_fxo_precise_4645)).z;
    precise float4 fxo_shader_fxo_precise_4834 = asfloat(r2.zzzz) / asfloat(r2.yyyy);
    r2.y = asuint((fxo_shader_fxo_precise_4834)).y;
    precise float4 fxo_shader_fxo_precise_4952 = mad(asfloat(r3.xxxx), asfloat(r3.yyyy), (-float4(g_fogParams.m_densityHeightFalloffDistance.x, g_fogParams.m_densityHeightFalloffDistance.y, g_fogParams.m_densityHeightFalloffDistance.z, g_fogParams.m_densityHeightFalloffDistance.w).zzzz));
    r2.z = asuint((fxo_shader_fxo_precise_4952)).z;
    r2.z = asuint((max(asfloat(r2.zzzz), (0.0f).xxxx))).z;
    r2.w = asuint((saturate(dot(asfloat(r4.xyzx).xyz, (-float4(g_sunLight.m_dir.x, g_sunLight.m_dir.y, g_sunLight.m_dir.z, 0.0f).xyzx).xyz).xxxx))).w;
    r2.w = asuint((log2(asfloat(r2.wwww)))).w;
    precise float4 fxo_shader_fxo_precise_5530 = asfloat(r2.wwzw) * asfloat(r2.xxyx);
    r2.xz = asuint((fxo_shader_fxo_precise_5530)).xz;
    r2.x = asuint((exp2(asfloat(r2.xxxx)))).x;
    precise float4 fxo_shader_fxo_precise_5697 = asfloat(r2.xxxx) * float4(g_fogParams.m_scatterColorSunExp.x, g_fogParams.m_scatterColorSunExp.y, g_fogParams.m_scatterColorSunExp.z, g_fogParams.m_scatterColorSunExp.w).xyzx;
    r4.xyz = asuint((fxo_shader_fxo_precise_5697)).xyz;
    precise float4 fxo_shader_fxo_precise_5958 = mad(asfloat(r3.xxxx), asfloat(r3.yyyy), (-float4(g_fogParams.m_scatterStartEnabled.x, g_fogParams.m_scatterStartEnabled.y, g_fogParams.m_scatterStartEnabled.z, g_fogParams.m_scatterStartEnabled.w).xxxx));
    r2.x = asuint((fxo_shader_fxo_precise_5958)).x;
    r2.x = asuint((max(asfloat(r2.xxxx), (0.0f).xxxx))).x;
    precise float4 fxo_shader_fxo_precise_6303 = asfloat(r2.xxxx) * asfloat(r2.yyyy);
    r2.x = asuint((fxo_shader_fxo_precise_6303)).x;
    r2.x = asuint((exp2((-asfloat(r2.xxxx))))).x;
    r2.x = asuint((min(asfloat(r2.xxxx), (1.0f).xxxx))).x;
    precise float4 fxo_shader_fxo_precise_6530 = (-asfloat(r2.xxxx)) + (1.0f).xxxx;
    r2.x = asuint((fxo_shader_fxo_precise_6530)).x;
    precise float4 fxo_shader_fxo_precise_6646 = (-asfloat(r2.xxxx)) + (1.0f).xxxx;
    r2.y = asuint((fxo_shader_fxo_precise_6646)).y;
    precise float4 fxo_shader_fxo_precise_6762 = mad(asfloat(r0.wwww), asfloat(r2.yyyy), asfloat(r2.xxxx));
    r2.x = asuint((fxo_shader_fxo_precise_6762)).x;
    precise float4 fxo_shader_fxo_precise_6902 = asfloat(r2.xxxx) * asfloat(r4.xyxz);
    r2.xyw = asuint((fxo_shader_fxo_precise_6902)).xyw;
    r2.z = asuint((exp2((-asfloat(r2.zzzz))))).z;
    r2.z = asuint((min(asfloat(r2.zzzz), (1.0f).xxxx))).z;
    precise float4 fxo_shader_fxo_precise_7133 = (-asfloat(r2.zzzz)) + (1.0f).xxxx;
    r2.z = asuint((fxo_shader_fxo_precise_7133)).z;
    precise float4 fxo_shader_fxo_precise_7249 = (-asfloat(r2.zzzz)) + (1.0f).xxxx;
    r3.y = asuint((fxo_shader_fxo_precise_7249)).y;
    precise float4 fxo_shader_fxo_precise_7365 = mad(asfloat(r0.wwww), asfloat(r3.yyyy), asfloat(r2.zzzz));
    r0.w = asuint((fxo_shader_fxo_precise_7365)).w;
    precise float4 fxo_shader_fxo_precise_7505 = mad(float4(g_fogParams.m_colorEdgeFog.x, g_fogParams.m_colorEdgeFog.y, g_fogParams.m_colorEdgeFog.z, g_fogParams.m_colorEdgeFog.w).xyzx, asfloat(r0.wwww), asfloat(r2.xywx));
    r2.xyz = asuint((fxo_shader_fxo_precise_7505)).xyz;
    precise float4 fxo_shader_fxo_precise_7764 = asfloat(r2.xyzx) * float4(g_fogParams.m_scatterStartEnabled.x, g_fogParams.m_scatterStartEnabled.y, g_fogParams.m_scatterStartEnabled.z, g_fogParams.m_scatterStartEnabled.w).yyyy;
    r2.xyz = asuint((fxo_shader_fxo_precise_7764)).xyz;
    precise float4 fxo_shader_fxo_precise_8029 = mad((-asfloat(r0.wwww)), float4(g_fogParams.m_scatterStartEnabled.x, g_fogParams.m_scatterStartEnabled.y, g_fogParams.m_scatterStartEnabled.z, g_fogParams.m_scatterStartEnabled.w).yyyy, (1.0f).xxxx);
    r2.w = asuint((fxo_shader_fxo_precise_8029)).w;
    if (asuint((float4(g_volumetricFogParams.fogStart, g_volumetricFogParams.fogDistance, asfloat(g_volumetricFogParams.fogTextureDepth), asfloat(g_volumetricFogParams.fogEnabled)).wwww).x) != 0u) {
        r0.w = asuint((sqrt(asfloat(r3.xxxx)))).w;
        precise float4 fxo_shader_fxo_precise_8560 = asfloat(r0.wwww) / float4(g_volumetricFogParams.fogStart, g_volumetricFogParams.fogDistance, asfloat(g_volumetricFogParams.fogTextureDepth), asfloat(g_volumetricFogParams.fogEnabled)).yyyy;
        r0.w = asuint((fxo_shader_fxo_precise_8560)).w;
        precise float4 fxo_shader_fxo_precise_8839 = asfloat(r0.yyyy) * float4(g_jitteredViewProjMat[1][0], g_jitteredViewProjMat[1][1], g_jitteredViewProjMat[1][2], g_jitteredViewProjMat[1][3]).xywx;
        r3.xyz = asuint((fxo_shader_fxo_precise_8839)).xyz;
        precise float4 fxo_shader_fxo_precise_9080 = mad(asfloat(r0.xxxx), float4(g_jitteredViewProjMat[0][0], g_jitteredViewProjMat[0][1], g_jitteredViewProjMat[0][2], g_jitteredViewProjMat[0][3]).xywx, asfloat(r3.xyzx));
        r3.xyz = asuint((fxo_shader_fxo_precise_9080)).xyz;
        precise float4 fxo_shader_fxo_precise_9343 = mad(asfloat(r0.zzzz), float4(g_jitteredViewProjMat[2][0], g_jitteredViewProjMat[2][1], g_jitteredViewProjMat[2][2], g_jitteredViewProjMat[2][3]).xywx, asfloat(r3.xyzx));
        r3.xyz = asuint((fxo_shader_fxo_precise_9343)).xyz;
        precise float4 fxo_shader_fxo_precise_9606 = asfloat(r3.xyzx) + float4(g_jitteredViewProjMat[3][0], g_jitteredViewProjMat[3][1], g_jitteredViewProjMat[3][2], g_jitteredViewProjMat[3][3]).xywx;
        r3.xyz = asuint((fxo_shader_fxo_precise_9606)).xyz;
        precise float4 fxo_shader_fxo_precise_9847 = asfloat(r3.xyxx) / asfloat(r3.zzzz);
        r3.xy = asuint((fxo_shader_fxo_precise_9847)).xy;
        precise float4 fxo_shader_fxo_precise_9975 = saturate(mad(asfloat(r3.xyxx), float4(0.5f, -0.5f, 0.0f, 0.0f), float4(0.5f, 0.5f, 0.0f, 0.0f)));
        r3.xy = asuint((fxo_shader_fxo_precise_9975)).xy;
        r3.w = asuint((float4(asuint(float4(g_volumetricFogParams.fogStart, g_volumetricFogParams.fogDistance, asfloat(g_volumetricFogParams.fogTextureDepth), asfloat(g_volumetricFogParams.fogEnabled)).zzzz)))).w;
        precise float4 fxo_shader_fxo_precise_10377 = asfloat(r0.wwww) * asfloat(r3.wwww);
        r0.w = asuint((fxo_shader_fxo_precise_10377)).w;
        precise float4 fxo_shader_fxo_precise_10505 = asfloat(r0.wwww) / float4(g_volumetricFogParams.curveCConst, g_volumetricFogParams.curvePConst, 0.0f, 0.0f).xxxx;
        r0.w = asuint((fxo_shader_fxo_precise_10505)).w;
        precise float4 fxo_shader_fxo_precise_10710 = asfloat(r0.wwww) + (1.0f).xxxx;
        r0.w = asuint((fxo_shader_fxo_precise_10710)).w;
        r0.w = asuint((log2(asfloat(r0.wwww)))).w;
        precise float4 fxo_shader_fxo_precise_10884 = asfloat(r0.wwww) * float4(g_volumetricFogParams.curveCConst, g_volumetricFogParams.curvePConst, 0.0f, 0.0f).yyyy;
        r0.w = asuint((fxo_shader_fxo_precise_10884)).w;
        precise float4 fxo_shader_fxo_precise_11089 = asfloat(r0.wwww) * (1.0000002f).xxxx;
        r0.w = asuint((fxo_shader_fxo_precise_11089)).w;
        precise float4 fxo_shader_fxo_precise_11212 = saturate(asfloat(r0.wwww) / asfloat(r3.wwww));
        r3.z = asuint((fxo_shader_fxo_precise_11212)).z;
        r3.xyzw = asuint((g_volumetricFogTexture.SampleLevel(SS_FILTER_LINEAR_ADDRESS_CLAMP_shared, asfloat(r3.xyzx).xyz, (0.0f).xxxx.x).xyzw)).xyzw;
        precise float4 fxo_shader_fxo_precise_11500 = mad(asfloat(r2.xyzx), asfloat(r3.wwww), asfloat(r3.xyzx));
        r2.xyz = asuint((fxo_shader_fxo_precise_11500)).xyz;
        precise float4 fxo_shader_fxo_precise_11654 = asfloat(r2.wwww) * asfloat(r3.wwww);
        r2.w = asuint((fxo_shader_fxo_precise_11654)).w;
    }
    r0.w = asuint((asfloat((float4(0.0f, 0.0f, 0.0f, 0.0f) != float4(g_localFogForwardEnable.x, g_localFogForwardEnable.y, g_localFogForwardEnable.z, g_localFogForwardEnable.w).xxxx) ? 0xffffffffu : 0u))).w;
    precise float4 fxo_shader_fxo_precise_11996 = mad(asfloat(r2.xyzx), float4(g_localFogForwardParams.x, g_localFogForwardParams.y, g_localFogForwardParams.z, g_localFogForwardParams.w).wwww, float4(g_localFogForwardParams.x, g_localFogForwardParams.y, g_localFogForwardParams.z, g_localFogForwardParams.w).xyzx);
    r3.xyz = asuint((fxo_shader_fxo_precise_11996)).xyz;
    precise float4 fxo_shader_fxo_precise_12348 = asfloat(r2.wwww) * float4(g_localFogForwardParams.x, g_localFogForwardParams.y, g_localFogForwardParams.z, g_localFogForwardParams.w).wwww;
    r3.w = asuint((fxo_shader_fxo_precise_12348)).w;
    o4.xyzw = (asuint(asfloat(r0.wwww)) != 0u ? asfloat(r3.xyzw) : asfloat(r2.xyzw)).xyzw;
    o0.xyzw = (asfloat(r1.xyzw)).xyzw;
    o1.xy = (v3.xyxx).xy;
    o1.zw = (float4(0.0f, 0.0f, 0.0f, 0.0f)).zw;
    o3.xyzw = (v2.xyzw).xyzw;
    o5.w = (asfloat(r1.wwww)).w;
    o5.xyz = (asfloat(r0.xyzx)).xyz;
    o2.xy = (float4(0.0f, 0.0f, 0.0f, 0.0f)).xy;
    output.sv_position0 = o0.xyzw;
    output.texcoord0 = o1.xyzw;
    output.texcoord1 = o2.xy;
    output.texcoord2 = o3.xyzw;
    output.texcoord3 = o4.xyzw;
    output.texcoord4 = o5.xyzw;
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
    float4 v5 = 0;
    float4 o0 = 0;

    v0.xyzw = input.sv_position0;
    v1.xyzw = input.texcoord0;
    v2.xy = input.texcoord1;
    v3.xyzw = input.texcoord2;
    v4.xyzw = input.texcoord3;
    v5.xyzw = input.texcoord4;

    o0.xyzw = (float4(0.0f, 0.0f, 0.0f, 0.0f)).xyzw;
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
            DestBlend = ONE;
            BlendOp = ADD;
            SrcBlendAlpha = ((srcBlend == 1) ? ZERO : ((srcBlend == 2) ? ONE : ((srcBlend == 3) ? SRC_ALPHA : ((srcBlend == 4) ? INV_SRC_ALPHA : ((srcBlend == 5) ? SRC_ALPHA : ((srcBlend == 6) ? INV_SRC_ALPHA : ((srcBlend == 7) ? DEST_ALPHA : ((srcBlend == 8) ? INV_DEST_ALPHA : ((srcBlend == 9) ? DEST_ALPHA : ((srcBlend == 10) ? INV_DEST_ALPHA : SRC_ALPHA_SAT))))))))));
            DestBlendAlpha = ONE;
            BlendOpAlpha = ADD;
            DepthAccess = READ;
            DepthBias = 0.0;
            SlopeScaledDepthBias = 0.0;
            DepthFunc = ((g_maskFromTex) ? GEQUAL : EQUAL);
            CullMode = CCW;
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

