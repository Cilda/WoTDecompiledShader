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
float4 g_tintColor < int exposed = 1; string name = "Tint Color"; string groupName = "Shading Settings.Color Settings"; string control = "ColorPicker"; string alphaMode = "Alpha"; >;
float4 g_lightMultipliers < int exposed = 1; string xName = "Deferred Multiplier"; string yName = "Forward Multiplier"; string xyControl = "Slider"; float4 xRange = {0, 50, 0.01, 2}; float4 yRange = {0, 10, 0.01, 2}; string groupName = "Shading Settings.Color Settings"; >;
float4 g_angleFalloffParams < int exposed = 1; string xName = "Range Min"; string yName = "Range Max"; string zName = "Falloff"; string xyzControl = "Slider"; float4 xyRange = {0, 1, 0.01, 2}; float4 zRange = {0, 5, 1, 2}; string xyzGroupName = "Shading Settings.Alpha Settings"; >;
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
texture2D g_emissiveMap < int exposed = 1; string name = "Emission Color Map"; string desc = "Emission color map for the material"; string groupName = "Shading Settings.Color Settings"; >;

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
    Texture = g_emissiveMap;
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
    precise float4 fxo_shader_fxo_precise_2844 = (-asfloat(r0.xyzx)) + float4(g_cameraPos.x, g_cameraPos.y, g_cameraPos.z, g_cameraPos.w).xyzx;
    r3.xyz = asuint((fxo_shader_fxo_precise_2844)).xyz;
    r0.w = asuint((dot(asfloat(r3.xyzx).xyz, asfloat(r3.xyzx).xyz).xxxx)).w;
    r0.w = asuint((rsqrt(asfloat(r0.wwww)))).w;
    precise float4 fxo_shader_fxo_precise_3149 = asfloat(r0.wwww) * asfloat(r3.xyzx);
    r3.xyz = asuint((fxo_shader_fxo_precise_3149)).xyz;
    r0.w = asuint((dot(asfloat(r3.xyzx).xyz, asfloat(r1.xyzx).xyz).xxxx)).w;
    precise float4 fxo_shader_fxo_precise_3348 = (-abs(asfloat(r0.wwww))) + (1.0f).xxxx;
    r0.w = asuint((fxo_shader_fxo_precise_3348)).w;
    r1.x = asuint((trunc(float4(g_angleFalloffParams.x, g_angleFalloffParams.y, g_angleFalloffParams.z, g_angleFalloffParams.w).zzzz))).x;
    r0.w = asuint((log2(asfloat(r0.wwww)))).w;
    precise float4 fxo_shader_fxo_precise_3654 = asfloat(r0.wwww) * asfloat(r1.xxxx);
    r0.w = asuint((fxo_shader_fxo_precise_3654)).w;
    r0.w = asuint((exp2(asfloat(r0.wwww)))).w;
    precise float4 fxo_shader_fxo_precise_3819 = (-float4(g_angleFalloffParams.x, g_angleFalloffParams.y, g_angleFalloffParams.z, g_angleFalloffParams.w).xxxx) + float4(g_angleFalloffParams.x, g_angleFalloffParams.y, g_angleFalloffParams.z, g_angleFalloffParams.w).yyyy;
    r1.x = asuint((fxo_shader_fxo_precise_3819)).x;
    precise float4 fxo_shader_fxo_precise_4122 = mad(asfloat(r0.wwww), asfloat(r1.xxxx), float4(g_angleFalloffParams.x, g_angleFalloffParams.y, g_angleFalloffParams.z, g_angleFalloffParams.w).xxxx);
    r0.w = asuint((fxo_shader_fxo_precise_4122)).w;
    precise float4 fxo_shader_fxo_precise_4353 = asfloat(r0.wwww) * float4(g_tintColor.x, g_tintColor.y, g_tintColor.z, g_tintColor.w).xyzw;
    r1.xyzw = asuint((fxo_shader_fxo_precise_4353)).xyzw;
    precise float4 fxo_shader_fxo_precise_4532 = asfloat(r1.xyzx) * float4(g_lightMultipliers.x, g_lightMultipliers.y, g_lightMultipliers.z, g_lightMultipliers.w).xxxx;
    o2.xyz = (fxo_shader_fxo_precise_4532).xyz;
    r0.w = asuint((asfloat((float4(0.0f, 0.0f, 0.0f, 0.0f) != float4(g_fogParams.m_colorEdgeFog.x, g_fogParams.m_colorEdgeFog.y, g_fogParams.m_colorEdgeFog.z, g_fogParams.m_colorEdgeFog.w).wwww) ? 0xffffffffu : 0u))).w;
    precise float4 fxo_shader_fxo_precise_4948 = asfloat(r0.xzxz) + (-float4(g_fogParams.m_innerBB.x, g_fogParams.m_innerBB.y, g_fogParams.m_innerBB.z, g_fogParams.m_innerBB.w).xyzw);
    r3.xyzw = asuint((fxo_shader_fxo_precise_4948)).xyzw;
    precise float4 fxo_shader_fxo_precise_5170 = saturate(asfloat(r3.xyzw) * float4(g_fogParams.m_outerBB.x, g_fogParams.m_outerBB.y, g_fogParams.m_outerBB.z, g_fogParams.m_outerBB.w).xyzw);
    r3.xyzw = asuint((fxo_shader_fxo_precise_5170)).xyzw;
    r1.xy = asuint((max(asfloat(r3.ywyy), asfloat(r3.xzxx)))).xy;
    r1.x = asuint((max(asfloat(r1.yyyy), asfloat(r1.xxxx)))).x;
    precise float4 fxo_shader_fxo_precise_5529 = mad((-asfloat(r0.yyyy)), (0.001f).xxxx, float4(g_fogParams.m_scatterStartEnabled.x, g_fogParams.m_scatterStartEnabled.y, g_fogParams.m_scatterStartEnabled.z, g_fogParams.m_scatterStartEnabled.w).zzzz);
    r1.y = asuint((fxo_shader_fxo_precise_5529)).y;
    precise float4 fxo_shader_fxo_precise_5810 = saturate(asfloat(r1.yyyy) * float4(g_fogParams.m_scatterStartEnabled.x, g_fogParams.m_scatterStartEnabled.y, g_fogParams.m_scatterStartEnabled.z, g_fogParams.m_scatterStartEnabled.w).wwww);
    r1.y = asuint((fxo_shader_fxo_precise_5810)).y;
    precise float4 fxo_shader_fxo_precise_6081 = asfloat(r1.yyyy) * asfloat(r1.xxxx);
    r1.x = asuint((fxo_shader_fxo_precise_6081)).x;
    r0.w = (r0.wwww & r1.xxxx).w;
    r1.x = asuint((max(float4(g_fogParams.m_scatterColorSunExp.x, g_fogParams.m_scatterColorSunExp.y, g_fogParams.m_scatterColorSunExp.z, g_fogParams.m_scatterColorSunExp.w).wwww, (1e-04f).xxxx))).x;
    precise float4 fxo_shader_fxo_precise_6431 = asfloat(r0.xyzx) + (-float4(g_cameraPos.x, g_cameraPos.y, g_cameraPos.z, g_cameraPos.w).xyzx);
    r3.xyz = asuint((fxo_shader_fxo_precise_6431)).xyz;
    r1.y = asuint((dot(asfloat(r3.xyzx).xyz, asfloat(r3.xyzx).xyz).xxxx)).y;
    r1.z = asuint((rsqrt(asfloat(r1.yyyy)))).z;
    precise float4 fxo_shader_fxo_precise_6736 = asfloat(r1.zzzz) * asfloat(r3.xxyz);
    r3.xzw = asuint((fxo_shader_fxo_precise_6736)).xzw;
    r4.x = asuint((asfloat(((0.001f).xxxx < abs(asfloat(r3.yyyy))) ? 0xffffffffu : 0u))).x;
    r3.y = asuint((asuint(asfloat(r4.xxxx)) != 0u ? asfloat(r3.yyyy) : (0.001f).xxxx)).y;
    precise float4 fxo_shader_fxo_precise_7036 = asfloat(r3.yyyy) * float4(g_fogParams.m_densityHeightFalloffDistance.x, g_fogParams.m_densityHeightFalloffDistance.y, g_fogParams.m_densityHeightFalloffDistance.z, g_fogParams.m_densityHeightFalloffDistance.w).yyyy;
    r3.y = asuint((fxo_shader_fxo_precise_7036)).y;
    r4.x = asuint((exp2((-asfloat(r3.yyyy))))).x;
    precise float4 fxo_shader_fxo_precise_7383 = (-asfloat(r4.xxxx)) + (1.0f).xxxx;
    r4.x = asuint((fxo_shader_fxo_precise_7383)).x;
    precise float4 fxo_shader_fxo_precise_7499 = asfloat(r4.xxxx) * float4(g_fogParamsView.x, g_fogParamsView.y, g_fogParamsView.z, g_fogParamsView.w).xxxx;
    r4.x = asuint((fxo_shader_fxo_precise_7499)).x;
    precise float4 fxo_shader_fxo_precise_7688 = asfloat(r4.xxxx) / asfloat(r3.yyyy);
    r3.y = asuint((fxo_shader_fxo_precise_7688)).y;
    precise float4 fxo_shader_fxo_precise_7806 = mad(asfloat(r1.yyyy), asfloat(r1.zzzz), (-float4(g_fogParams.m_densityHeightFalloffDistance.x, g_fogParams.m_densityHeightFalloffDistance.y, g_fogParams.m_densityHeightFalloffDistance.z, g_fogParams.m_densityHeightFalloffDistance.w).zzzz));
    r4.x = asuint((fxo_shader_fxo_precise_7806)).x;
    r4.x = asuint((max(asfloat(r4.xxxx), (0.0f).xxxx))).x;
    precise float4 fxo_shader_fxo_precise_8187 = asfloat(r3.yyyy) * asfloat(r4.xxxx);
    r4.x = asuint((fxo_shader_fxo_precise_8187)).x;
    r3.x = asuint((saturate(dot(asfloat(r3.xzwx).xyz, (-float4(g_sunLight.m_dir.x, g_sunLight.m_dir.y, g_sunLight.m_dir.z, 0.0f).xyzx).xyz).xxxx))).x;
    r3.x = asuint((log2(asfloat(r3.xxxx)))).x;
    precise float4 fxo_shader_fxo_precise_8503 = asfloat(r1.xxxx) * asfloat(r3.xxxx);
    r1.x = asuint((fxo_shader_fxo_precise_8503)).x;
    r1.x = asuint((exp2(asfloat(r1.xxxx)))).x;
    precise float4 fxo_shader_fxo_precise_8668 = asfloat(r1.xxxx) * float4(g_fogParams.m_scatterColorSunExp.x, g_fogParams.m_scatterColorSunExp.y, g_fogParams.m_scatterColorSunExp.z, g_fogParams.m_scatterColorSunExp.w).xxyz;
    r3.xzw = asuint((fxo_shader_fxo_precise_8668)).xzw;
    precise float4 fxo_shader_fxo_precise_8929 = mad(asfloat(r1.yyyy), asfloat(r1.zzzz), (-float4(g_fogParams.m_scatterStartEnabled.x, g_fogParams.m_scatterStartEnabled.y, g_fogParams.m_scatterStartEnabled.z, g_fogParams.m_scatterStartEnabled.w).xxxx));
    r1.x = asuint((fxo_shader_fxo_precise_8929)).x;
    r1.x = asuint((max(asfloat(r1.xxxx), (0.0f).xxxx))).x;
    precise float4 fxo_shader_fxo_precise_9274 = asfloat(r1.xxxx) * asfloat(r3.yyyy);
    r1.x = asuint((fxo_shader_fxo_precise_9274)).x;
    r1.x = asuint((exp2((-asfloat(r1.xxxx))))).x;
    r1.x = asuint((min(asfloat(r1.xxxx), (1.0f).xxxx))).x;
    precise float4 fxo_shader_fxo_precise_9501 = (-asfloat(r1.xxxx)) + (1.0f).xxxx;
    r1.x = asuint((fxo_shader_fxo_precise_9501)).x;
    precise float4 fxo_shader_fxo_precise_9617 = (-asfloat(r1.xxxx)) + (1.0f).xxxx;
    r1.z = asuint((fxo_shader_fxo_precise_9617)).z;
    precise float4 fxo_shader_fxo_precise_9733 = mad(asfloat(r0.wwww), asfloat(r1.zzzz), asfloat(r1.xxxx));
    r1.x = asuint((fxo_shader_fxo_precise_9733)).x;
    precise float4 fxo_shader_fxo_precise_9873 = asfloat(r1.xxxx) * asfloat(r3.xzwx);
    r3.xyz = asuint((fxo_shader_fxo_precise_9873)).xyz;
    r1.x = asuint((exp2((-asfloat(r4.xxxx))))).x;
    r1.x = asuint((min(asfloat(r1.xxxx), (1.0f).xxxx))).x;
    precise float4 fxo_shader_fxo_precise_10104 = (-asfloat(r1.xxxx)) + (1.0f).xxxx;
    r1.x = asuint((fxo_shader_fxo_precise_10104)).x;
    precise float4 fxo_shader_fxo_precise_10222 = (-asfloat(r1.xxxx)) + (1.0f).xxxx;
    r1.z = asuint((fxo_shader_fxo_precise_10222)).z;
    precise float4 fxo_shader_fxo_precise_10340 = mad(asfloat(r0.wwww), asfloat(r1.zzzz), asfloat(r1.xxxx));
    r0.w = asuint((fxo_shader_fxo_precise_10340)).w;
    precise float4 fxo_shader_fxo_precise_10482 = mad(float4(g_fogParams.m_colorEdgeFog.x, g_fogParams.m_colorEdgeFog.y, g_fogParams.m_colorEdgeFog.z, g_fogParams.m_colorEdgeFog.w).xyzx, asfloat(r0.wwww), asfloat(r3.xyzx));
    r3.xyz = asuint((fxo_shader_fxo_precise_10482)).xyz;
    precise float4 fxo_shader_fxo_precise_10743 = asfloat(r3.xyzx) * float4(g_fogParams.m_scatterStartEnabled.x, g_fogParams.m_scatterStartEnabled.y, g_fogParams.m_scatterStartEnabled.z, g_fogParams.m_scatterStartEnabled.w).yyyy;
    r3.xyz = asuint((fxo_shader_fxo_precise_10743)).xyz;
    precise float4 fxo_shader_fxo_precise_11010 = mad((-asfloat(r0.wwww)), float4(g_fogParams.m_scatterStartEnabled.x, g_fogParams.m_scatterStartEnabled.y, g_fogParams.m_scatterStartEnabled.z, g_fogParams.m_scatterStartEnabled.w).yyyy, (1.0f).xxxx);
    r3.w = asuint((fxo_shader_fxo_precise_11010)).w;
    if (asuint((float4(g_volumetricFogParams.fogStart, g_volumetricFogParams.fogDistance, asfloat(g_volumetricFogParams.fogTextureDepth), asfloat(g_volumetricFogParams.fogEnabled)).wwww).x) != 0u) {
        r0.w = asuint((sqrt(asfloat(r1.yyyy)))).w;
        precise float4 fxo_shader_fxo_precise_11543 = asfloat(r0.wwww) / float4(g_volumetricFogParams.fogStart, g_volumetricFogParams.fogDistance, asfloat(g_volumetricFogParams.fogTextureDepth), asfloat(g_volumetricFogParams.fogEnabled)).yyyy;
        r0.w = asuint((fxo_shader_fxo_precise_11543)).w;
        precise float4 fxo_shader_fxo_precise_11824 = asfloat(r0.yyyy) * float4(g_jitteredViewProjMat[1][0], g_jitteredViewProjMat[1][1], g_jitteredViewProjMat[1][2], g_jitteredViewProjMat[1][3]).xywx;
        r1.xyz = asuint((fxo_shader_fxo_precise_11824)).xyz;
        precise float4 fxo_shader_fxo_precise_12067 = mad(asfloat(r0.xxxx), float4(g_jitteredViewProjMat[0][0], g_jitteredViewProjMat[0][1], g_jitteredViewProjMat[0][2], g_jitteredViewProjMat[0][3]).xywx, asfloat(r1.xyzx));
        r1.xyz = asuint((fxo_shader_fxo_precise_12067)).xyz;
        precise float4 fxo_shader_fxo_precise_12332 = mad(asfloat(r0.zzzz), float4(g_jitteredViewProjMat[2][0], g_jitteredViewProjMat[2][1], g_jitteredViewProjMat[2][2], g_jitteredViewProjMat[2][3]).xywx, asfloat(r1.xyzx));
        r0.xyz = asuint((fxo_shader_fxo_precise_12332)).xyz;
        precise float4 fxo_shader_fxo_precise_12597 = asfloat(r0.xyzx) + float4(g_jitteredViewProjMat[3][0], g_jitteredViewProjMat[3][1], g_jitteredViewProjMat[3][2], g_jitteredViewProjMat[3][3]).xywx;
        r0.xyz = asuint((fxo_shader_fxo_precise_12597)).xyz;
        precise float4 fxo_shader_fxo_precise_12840 = asfloat(r0.xyxx) / asfloat(r0.zzzz);
        r0.xy = asuint((fxo_shader_fxo_precise_12840)).xy;
        precise float4 fxo_shader_fxo_precise_12970 = saturate(mad(asfloat(r0.xyxx), float4(0.5f, -0.5f, 0.0f, 0.0f), float4(0.5f, 0.5f, 0.0f, 0.0f)));
        r0.xy = asuint((fxo_shader_fxo_precise_12970)).xy;
        r1.x = asuint((float4(asuint(float4(g_volumetricFogParams.fogStart, g_volumetricFogParams.fogDistance, asfloat(g_volumetricFogParams.fogTextureDepth), asfloat(g_volumetricFogParams.fogEnabled)).zzzz)))).x;
        precise float4 fxo_shader_fxo_precise_13374 = asfloat(r0.wwww) * asfloat(r1.xxxx);
        r0.w = asuint((fxo_shader_fxo_precise_13374)).w;
        precise float4 fxo_shader_fxo_precise_13502 = asfloat(r0.wwww) / float4(g_volumetricFogParams.curveCConst, g_volumetricFogParams.curvePConst, 0.0f, 0.0f).xxxx;
        r0.w = asuint((fxo_shader_fxo_precise_13502)).w;
        precise float4 fxo_shader_fxo_precise_13707 = asfloat(r0.wwww) + (1.0f).xxxx;
        r0.w = asuint((fxo_shader_fxo_precise_13707)).w;
        r0.w = asuint((log2(asfloat(r0.wwww)))).w;
        precise float4 fxo_shader_fxo_precise_13881 = asfloat(r0.wwww) * float4(g_volumetricFogParams.curveCConst, g_volumetricFogParams.curvePConst, 0.0f, 0.0f).yyyy;
        r0.w = asuint((fxo_shader_fxo_precise_13881)).w;
        precise float4 fxo_shader_fxo_precise_14086 = asfloat(r0.wwww) * (1.0000002f).xxxx;
        r0.w = asuint((fxo_shader_fxo_precise_14086)).w;
        precise float4 fxo_shader_fxo_precise_14209 = saturate(asfloat(r0.wwww) / asfloat(r1.xxxx));
        r0.z = asuint((fxo_shader_fxo_precise_14209)).z;
        r0.xyzw = asuint((g_volumetricFogTexture.SampleLevel(SS_FILTER_LINEAR_ADDRESS_CLAMP_shared, asfloat(r0.xyzx).xyz, (0.0f).xxxx.x).xyzw)).xyzw;
        precise float4 fxo_shader_fxo_precise_14497 = mad(asfloat(r3.xyzx), asfloat(r0.wwww), asfloat(r0.xyzx));
        r3.xyz = asuint((fxo_shader_fxo_precise_14497)).xyz;
        precise float4 fxo_shader_fxo_precise_14651 = asfloat(r0.wwww) * asfloat(r3.wwww);
        r3.w = asuint((fxo_shader_fxo_precise_14651)).w;
    }
    r0.x = asuint((asfloat((float4(0.0f, 0.0f, 0.0f, 0.0f) != float4(g_localFogForwardEnable.x, g_localFogForwardEnable.y, g_localFogForwardEnable.z, g_localFogForwardEnable.w).xxxx) ? 0xffffffffu : 0u))).x;
    precise float4 fxo_shader_fxo_precise_14993 = mad(asfloat(r3.xyzx), float4(g_localFogForwardParams.x, g_localFogForwardParams.y, g_localFogForwardParams.z, g_localFogForwardParams.w).wwww, float4(g_localFogForwardParams.x, g_localFogForwardParams.y, g_localFogForwardParams.z, g_localFogForwardParams.w).xyzx);
    r4.xyz = asuint((fxo_shader_fxo_precise_14993)).xyz;
    precise float4 fxo_shader_fxo_precise_15345 = asfloat(r3.wwww) * float4(g_localFogForwardParams.x, g_localFogForwardParams.y, g_localFogForwardParams.z, g_localFogForwardParams.w).wwww;
    r4.w = asuint((fxo_shader_fxo_precise_15345)).w;
    o3.xyzw = (asuint(asfloat(r0.xxxx)) != 0u ? asfloat(r4.xyzw) : asfloat(r3.xyzw)).xyzw;
    o0.xyzw = (asfloat(r2.xyzw)).xyzw;
    o1.xy = (v3.xyxx).xy;
    o1.zw = (float4(0.0f, 0.0f, 0.0f, 0.0f)).zw;
    o2.w = (asfloat(r1.wwww)).w;
    o4.x = (asfloat(r2.wwww)).x;
    output.sv_position0 = o0.xyzw;
    output.texcoord0 = o1.xyzw;
    output.texcoord2 = o2.xyzw;
    output.texcoord3 = o3.xyzw;
    output.texcoord4 = o4.x;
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

    v0.xyzw = input.sv_position0;
    v1.xyzw = input.texcoord0;
    v2.xyzw = input.texcoord2;
    v3.xyzw = input.texcoord3;
    v4.x = input.texcoord4;

    r0.xyzw = asuint((tex2D(diffuseSampler, v1.xyxx.xy).xyzw)).xyzw;
    r0.xyz = asuint((log2(asfloat(r0.xyzx)))).xyz;
    precise float4 fxo_shader_fxo_precise_120 = saturate(asfloat(r0.wwww) * v2.wwww);
    o0.w = (fxo_shader_fxo_precise_120).w;
    precise float4 fxo_shader_fxo_precise_229 = asfloat(r0.xyzx) * float4(g_gammaCorrection.x, g_gammaCorrection.y, g_gammaCorrection.z, g_gammaCorrection.w).xxxx;
    r0.xyz = asuint((fxo_shader_fxo_precise_229)).xyz;
    r0.xyz = asuint((exp2(asfloat(r0.xyzx)))).xyz;
    precise float4 fxo_shader_fxo_precise_479 = asfloat(r0.xyzx) * v2.xyzx;
    r0.xyz = asuint((fxo_shader_fxo_precise_479)).xyz;
    r0.w = asuint((asuint(float4(asfloat((g_enableEnvMultiplier) ? 0xffffffffu : 0u), 0.0f, 0.0f, 0.0f).xxxx) != 0u ? float4(g_envLumMultipliers.x, g_envLumMultipliers.y, g_envLumMultipliers.z, g_envLumMultipliers.w).xxxx : (1.0f).xxxx)).w;
    precise float4 fxo_shader_fxo_precise_830 = asfloat(r0.wwww) * asfloat(r0.xyzx);
    r0.xyz = asuint((fxo_shader_fxo_precise_830)).xyz;
    precise float4 fxo_shader_fxo_precise_950 = mad(asfloat(r0.xyzx), v3.wwww, v3.xyzx);
    o0.xyz = (fxo_shader_fxo_precise_950).xyz;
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
        VertexShader = compile vs_4_0 fxo_entry0();
        PixelShader = compile ps_4_0 fxo_entry1();
    }
}

