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
float4 g_tintColor < int exposed = 1; string name = "Tint Color"; string control = "ColorPicker"; string alphaMode = "Alpha"; string groupName = "Material Settings.Diffuse"; >;
float4 g_glowColor < int exposed = 1; string name = "Glow Color"; string control = "ColorPicker"; string alphaMode = "Alpha"; string groupName = "Material Settings.Lighting"; >;
float g_emissionFactor < int exposed = 1; string name = "Emission Factor"; string groupName = "Material Settings.Lighting"; float4 range = {1, 1000, 0.1, 1}; >;
float g_innerConeAngle < int exposed = 1; string name = "Inner Cone Angle"; string groupName = "Material Settings.Cone"; float4 range = {0, 90, 1, 1}; >;
float g_outterConeAngle < int exposed = 1; string name = "Outter Cone Angle"; string groupName = "Material Settings.Cone"; float4 range = {0, 180, 1, 1}; >;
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
texture2D g_diffuseMap < int exposed = 1; string name = "Diffuse Map"; string groupName = "Material Settings.Diffuse"; >;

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
    Texture = g_diffuseMap;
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
    float4 texcoord1 : TEXCOORD1;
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
    uint4 r0 = 0u;
    uint4 r1 = 0u;
    uint4 r2 = 0u;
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
    o0.xyzw = (fxo_shader_fxo_precise_2641).xyzw;
    precise float4 fxo_shader_fxo_precise_2836 = (-float4(g_world[3][0], g_world[3][1], g_world[3][2], g_world[3][3]).xyzx) + float4(g_cameraPos.x, g_cameraPos.y, g_cameraPos.z, g_cameraPos.w).xyzx;
    r2.xyz = asuint((fxo_shader_fxo_precise_2836)).xyz;
    r0.w = asuint((dot(asfloat(r2.xyzx).xyz, asfloat(r2.xyzx).xyz).xxxx)).w;
    r0.w = asuint((rsqrt(asfloat(r0.wwww)))).w;
    precise float4 fxo_shader_fxo_precise_3196 = asfloat(r0.wwww) * asfloat(r2.xyzx);
    r2.xyz = asuint((fxo_shader_fxo_precise_3196)).xyz;
    r0.w = asuint((saturate(dot(asfloat(r1.xyzx).xyz, asfloat(r2.xyzx).xyz).xxxx))).w;
    precise float4 fxo_shader_fxo_precise_3405 = mad((-float4(g_emissionFactor, g_innerConeAngle, g_outterConeAngle, asfloat((g_enableEnvMultiplier) ? 0xffffffffu : 0u)).yzyy), float4(0.011111111f, 0.011111111f, 0.0f, 0.0f), float4(1.0f, 1.0f, 0.0f, 0.0f));
    r1.xy = asuint((fxo_shader_fxo_precise_3405)).xy;
    precise float4 fxo_shader_fxo_precise_3679 = asfloat(r0.wwww) + (-asfloat(r1.yyyy));
    r0.w = asuint((fxo_shader_fxo_precise_3679)).w;
    precise float4 fxo_shader_fxo_precise_3800 = (-asfloat(r1.yyyy)) + asfloat(r1.xxxx);
    r1.x = asuint((fxo_shader_fxo_precise_3800)).x;
    precise float4 fxo_shader_fxo_precise_3921 = saturate(asfloat(r0.wwww) / asfloat(r1.xxxx));
    o1.w = (fxo_shader_fxo_precise_3921).w;
    r0.w = asuint((asfloat((float4(0.0f, 0.0f, 0.0f, 0.0f) != float4(g_fogParams.m_colorEdgeFog.x, g_fogParams.m_colorEdgeFog.y, g_fogParams.m_colorEdgeFog.z, g_fogParams.m_colorEdgeFog.w).wwww) ? 0xffffffffu : 0u))).w;
    precise float4 fxo_shader_fxo_precise_4261 = asfloat(r0.xzxz) + (-float4(g_fogParams.m_innerBB.x, g_fogParams.m_innerBB.y, g_fogParams.m_innerBB.z, g_fogParams.m_innerBB.w).xyzw);
    r1.xyzw = asuint((fxo_shader_fxo_precise_4261)).xyzw;
    precise float4 fxo_shader_fxo_precise_4483 = saturate(asfloat(r1.xyzw) * float4(g_fogParams.m_outerBB.x, g_fogParams.m_outerBB.y, g_fogParams.m_outerBB.z, g_fogParams.m_outerBB.w).xyzw);
    r1.xyzw = asuint((fxo_shader_fxo_precise_4483)).xyzw;
    r1.xy = asuint((max(asfloat(r1.ywyy), asfloat(r1.xzxx)))).xy;
    r1.x = asuint((max(asfloat(r1.yyyy), asfloat(r1.xxxx)))).x;
    precise float4 fxo_shader_fxo_precise_4842 = mad((-asfloat(r0.yyyy)), (0.001f).xxxx, float4(g_fogParams.m_scatterStartEnabled.x, g_fogParams.m_scatterStartEnabled.y, g_fogParams.m_scatterStartEnabled.z, g_fogParams.m_scatterStartEnabled.w).zzzz);
    r1.y = asuint((fxo_shader_fxo_precise_4842)).y;
    precise float4 fxo_shader_fxo_precise_5123 = saturate(asfloat(r1.yyyy) * float4(g_fogParams.m_scatterStartEnabled.x, g_fogParams.m_scatterStartEnabled.y, g_fogParams.m_scatterStartEnabled.z, g_fogParams.m_scatterStartEnabled.w).wwww);
    r1.y = asuint((fxo_shader_fxo_precise_5123)).y;
    precise float4 fxo_shader_fxo_precise_5394 = asfloat(r1.yyyy) * asfloat(r1.xxxx);
    r1.x = asuint((fxo_shader_fxo_precise_5394)).x;
    r0.w = (r0.wwww & r1.xxxx).w;
    r1.x = asuint((max(float4(g_fogParams.m_scatterColorSunExp.x, g_fogParams.m_scatterColorSunExp.y, g_fogParams.m_scatterColorSunExp.z, g_fogParams.m_scatterColorSunExp.w).wwww, (1e-04f).xxxx))).x;
    precise float4 fxo_shader_fxo_precise_5744 = asfloat(r0.xxyz) + (-float4(g_cameraPos.x, g_cameraPos.y, g_cameraPos.z, g_cameraPos.w).xxyz);
    r1.yzw = asuint((fxo_shader_fxo_precise_5744)).yzw;
    r2.x = asuint((dot(asfloat(r1.yzwy).xyz, asfloat(r1.yzwy).xyz).xxxx)).x;
    r2.y = asuint((rsqrt(asfloat(r2.xxxx)))).y;
    precise float4 fxo_shader_fxo_precise_6049 = asfloat(r1.yzwy) * asfloat(r2.yyyy);
    r3.xyz = asuint((fxo_shader_fxo_precise_6049)).xyz;
    r1.y = asuint((asfloat(((0.001f).xxxx < abs(asfloat(r1.zzzz))) ? 0xffffffffu : 0u))).y;
    r1.y = asuint((asuint(asfloat(r1.yyyy)) != 0u ? asfloat(r1.zzzz) : (0.001f).xxxx)).y;
    precise float4 fxo_shader_fxo_precise_6349 = asfloat(r1.yyyy) * float4(g_fogParams.m_densityHeightFalloffDistance.x, g_fogParams.m_densityHeightFalloffDistance.y, g_fogParams.m_densityHeightFalloffDistance.z, g_fogParams.m_densityHeightFalloffDistance.w).yyyy;
    r1.y = asuint((fxo_shader_fxo_precise_6349)).y;
    r1.z = asuint((exp2((-asfloat(r1.yyyy))))).z;
    precise float4 fxo_shader_fxo_precise_6696 = (-asfloat(r1.zzzz)) + (1.0f).xxxx;
    r1.z = asuint((fxo_shader_fxo_precise_6696)).z;
    precise float4 fxo_shader_fxo_precise_6812 = asfloat(r1.zzzz) * float4(g_fogParamsView.x, g_fogParamsView.y, g_fogParamsView.z, g_fogParamsView.w).xxxx;
    r1.z = asuint((fxo_shader_fxo_precise_6812)).z;
    precise float4 fxo_shader_fxo_precise_7001 = asfloat(r1.zzzz) / asfloat(r1.yyyy);
    r1.y = asuint((fxo_shader_fxo_precise_7001)).y;
    precise float4 fxo_shader_fxo_precise_7119 = mad(asfloat(r2.xxxx), asfloat(r2.yyyy), (-float4(g_fogParams.m_densityHeightFalloffDistance.x, g_fogParams.m_densityHeightFalloffDistance.y, g_fogParams.m_densityHeightFalloffDistance.z, g_fogParams.m_densityHeightFalloffDistance.w).zzzz));
    r1.z = asuint((fxo_shader_fxo_precise_7119)).z;
    r1.z = asuint((max(asfloat(r1.zzzz), (0.0f).xxxx))).z;
    r1.w = asuint((saturate(dot(asfloat(r3.xyzx).xyz, (-float4(g_sunLight.m_dir.x, g_sunLight.m_dir.y, g_sunLight.m_dir.z, 0.0f).xyzx).xyz).xxxx))).w;
    r1.w = asuint((log2(asfloat(r1.wwww)))).w;
    precise float4 fxo_shader_fxo_precise_7698 = asfloat(r1.wwzw) * asfloat(r1.xxyx);
    r1.xz = asuint((fxo_shader_fxo_precise_7698)).xz;
    r1.x = asuint((exp2(asfloat(r1.xxxx)))).x;
    precise float4 fxo_shader_fxo_precise_7865 = asfloat(r1.xxxx) * float4(g_fogParams.m_scatterColorSunExp.x, g_fogParams.m_scatterColorSunExp.y, g_fogParams.m_scatterColorSunExp.z, g_fogParams.m_scatterColorSunExp.w).xyzx;
    r3.xyz = asuint((fxo_shader_fxo_precise_7865)).xyz;
    precise float4 fxo_shader_fxo_precise_8126 = mad(asfloat(r2.xxxx), asfloat(r2.yyyy), (-float4(g_fogParams.m_scatterStartEnabled.x, g_fogParams.m_scatterStartEnabled.y, g_fogParams.m_scatterStartEnabled.z, g_fogParams.m_scatterStartEnabled.w).xxxx));
    r1.x = asuint((fxo_shader_fxo_precise_8126)).x;
    r1.x = asuint((max(asfloat(r1.xxxx), (0.0f).xxxx))).x;
    precise float4 fxo_shader_fxo_precise_8471 = asfloat(r1.xxxx) * asfloat(r1.yyyy);
    r1.x = asuint((fxo_shader_fxo_precise_8471)).x;
    r1.x = asuint((exp2((-asfloat(r1.xxxx))))).x;
    r1.x = asuint((min(asfloat(r1.xxxx), (1.0f).xxxx))).x;
    precise float4 fxo_shader_fxo_precise_8698 = (-asfloat(r1.xxxx)) + (1.0f).xxxx;
    r1.x = asuint((fxo_shader_fxo_precise_8698)).x;
    precise float4 fxo_shader_fxo_precise_8814 = (-asfloat(r1.xxxx)) + (1.0f).xxxx;
    r1.y = asuint((fxo_shader_fxo_precise_8814)).y;
    precise float4 fxo_shader_fxo_precise_8930 = mad(asfloat(r0.wwww), asfloat(r1.yyyy), asfloat(r1.xxxx));
    r1.x = asuint((fxo_shader_fxo_precise_8930)).x;
    precise float4 fxo_shader_fxo_precise_9070 = asfloat(r1.xxxx) * asfloat(r3.xyxz);
    r1.xyw = asuint((fxo_shader_fxo_precise_9070)).xyw;
    r1.z = asuint((exp2((-asfloat(r1.zzzz))))).z;
    r1.z = asuint((min(asfloat(r1.zzzz), (1.0f).xxxx))).z;
    precise float4 fxo_shader_fxo_precise_9301 = (-asfloat(r1.zzzz)) + (1.0f).xxxx;
    r1.z = asuint((fxo_shader_fxo_precise_9301)).z;
    precise float4 fxo_shader_fxo_precise_9417 = (-asfloat(r1.zzzz)) + (1.0f).xxxx;
    r2.y = asuint((fxo_shader_fxo_precise_9417)).y;
    precise float4 fxo_shader_fxo_precise_9533 = mad(asfloat(r0.wwww), asfloat(r2.yyyy), asfloat(r1.zzzz));
    r0.w = asuint((fxo_shader_fxo_precise_9533)).w;
    precise float4 fxo_shader_fxo_precise_9673 = mad(float4(g_fogParams.m_colorEdgeFog.x, g_fogParams.m_colorEdgeFog.y, g_fogParams.m_colorEdgeFog.z, g_fogParams.m_colorEdgeFog.w).xyzx, asfloat(r0.wwww), asfloat(r1.xywx));
    r1.xyz = asuint((fxo_shader_fxo_precise_9673)).xyz;
    precise float4 fxo_shader_fxo_precise_9932 = asfloat(r1.xyzx) * float4(g_fogParams.m_scatterStartEnabled.x, g_fogParams.m_scatterStartEnabled.y, g_fogParams.m_scatterStartEnabled.z, g_fogParams.m_scatterStartEnabled.w).yyyy;
    r1.xyz = asuint((fxo_shader_fxo_precise_9932)).xyz;
    precise float4 fxo_shader_fxo_precise_10197 = mad((-asfloat(r0.wwww)), float4(g_fogParams.m_scatterStartEnabled.x, g_fogParams.m_scatterStartEnabled.y, g_fogParams.m_scatterStartEnabled.z, g_fogParams.m_scatterStartEnabled.w).yyyy, (1.0f).xxxx);
    r1.w = asuint((fxo_shader_fxo_precise_10197)).w;
    if (asuint((float4(g_volumetricFogParams.fogStart, g_volumetricFogParams.fogDistance, asfloat(g_volumetricFogParams.fogTextureDepth), asfloat(g_volumetricFogParams.fogEnabled)).wwww).x) != 0u) {
        r0.w = asuint((sqrt(asfloat(r2.xxxx)))).w;
        precise float4 fxo_shader_fxo_precise_10730 = asfloat(r0.wwww) / float4(g_volumetricFogParams.fogStart, g_volumetricFogParams.fogDistance, asfloat(g_volumetricFogParams.fogTextureDepth), asfloat(g_volumetricFogParams.fogEnabled)).yyyy;
        r0.w = asuint((fxo_shader_fxo_precise_10730)).w;
        precise float4 fxo_shader_fxo_precise_11011 = asfloat(r0.yyyy) * float4(g_jitteredViewProjMat[1][0], g_jitteredViewProjMat[1][1], g_jitteredViewProjMat[1][2], g_jitteredViewProjMat[1][3]).xywx;
        r2.xyz = asuint((fxo_shader_fxo_precise_11011)).xyz;
        precise float4 fxo_shader_fxo_precise_11254 = mad(asfloat(r0.xxxx), float4(g_jitteredViewProjMat[0][0], g_jitteredViewProjMat[0][1], g_jitteredViewProjMat[0][2], g_jitteredViewProjMat[0][3]).xywx, asfloat(r2.xyzx));
        r2.xyz = asuint((fxo_shader_fxo_precise_11254)).xyz;
        precise float4 fxo_shader_fxo_precise_11519 = mad(asfloat(r0.zzzz), float4(g_jitteredViewProjMat[2][0], g_jitteredViewProjMat[2][1], g_jitteredViewProjMat[2][2], g_jitteredViewProjMat[2][3]).xywx, asfloat(r2.xyzx));
        r0.xyz = asuint((fxo_shader_fxo_precise_11519)).xyz;
        precise float4 fxo_shader_fxo_precise_11784 = asfloat(r0.xyzx) + float4(g_jitteredViewProjMat[3][0], g_jitteredViewProjMat[3][1], g_jitteredViewProjMat[3][2], g_jitteredViewProjMat[3][3]).xywx;
        r0.xyz = asuint((fxo_shader_fxo_precise_11784)).xyz;
        precise float4 fxo_shader_fxo_precise_12027 = asfloat(r0.xyxx) / asfloat(r0.zzzz);
        r0.xy = asuint((fxo_shader_fxo_precise_12027)).xy;
        precise float4 fxo_shader_fxo_precise_12157 = saturate(mad(asfloat(r0.xyxx), float4(0.5f, -0.5f, 0.0f, 0.0f), float4(0.5f, 0.5f, 0.0f, 0.0f)));
        r0.xy = asuint((fxo_shader_fxo_precise_12157)).xy;
        r2.x = asuint((float4(asuint(float4(g_volumetricFogParams.fogStart, g_volumetricFogParams.fogDistance, asfloat(g_volumetricFogParams.fogTextureDepth), asfloat(g_volumetricFogParams.fogEnabled)).zzzz)))).x;
        precise float4 fxo_shader_fxo_precise_12561 = asfloat(r0.wwww) * asfloat(r2.xxxx);
        r0.w = asuint((fxo_shader_fxo_precise_12561)).w;
        precise float4 fxo_shader_fxo_precise_12689 = asfloat(r0.wwww) / float4(g_volumetricFogParams.curveCConst, g_volumetricFogParams.curvePConst, 0.0f, 0.0f).xxxx;
        r0.w = asuint((fxo_shader_fxo_precise_12689)).w;
        precise float4 fxo_shader_fxo_precise_12894 = asfloat(r0.wwww) + (1.0f).xxxx;
        r0.w = asuint((fxo_shader_fxo_precise_12894)).w;
        r0.w = asuint((log2(asfloat(r0.wwww)))).w;
        precise float4 fxo_shader_fxo_precise_13068 = asfloat(r0.wwww) * float4(g_volumetricFogParams.curveCConst, g_volumetricFogParams.curvePConst, 0.0f, 0.0f).yyyy;
        r0.w = asuint((fxo_shader_fxo_precise_13068)).w;
        precise float4 fxo_shader_fxo_precise_13273 = asfloat(r0.wwww) * (1.0000002f).xxxx;
        r0.w = asuint((fxo_shader_fxo_precise_13273)).w;
        precise float4 fxo_shader_fxo_precise_13396 = saturate(asfloat(r0.wwww) / asfloat(r2.xxxx));
        r0.z = asuint((fxo_shader_fxo_precise_13396)).z;
        r0.xyzw = asuint((g_volumetricFogTexture.SampleLevel(SS_FILTER_LINEAR_ADDRESS_CLAMP_shared, asfloat(r0.xyzx).xyz, (0.0f).xxxx.x).xyzw)).xyzw;
        precise float4 fxo_shader_fxo_precise_13684 = mad(asfloat(r1.xyzx), asfloat(r0.wwww), asfloat(r0.xyzx));
        r1.xyz = asuint((fxo_shader_fxo_precise_13684)).xyz;
        precise float4 fxo_shader_fxo_precise_13838 = asfloat(r0.wwww) * asfloat(r1.wwww);
        r1.w = asuint((fxo_shader_fxo_precise_13838)).w;
    }
    r0.x = asuint((asfloat((float4(0.0f, 0.0f, 0.0f, 0.0f) != float4(g_localFogForwardEnable.x, g_localFogForwardEnable.y, g_localFogForwardEnable.z, g_localFogForwardEnable.w).xxxx) ? 0xffffffffu : 0u))).x;
    precise float4 fxo_shader_fxo_precise_14180 = mad(asfloat(r1.xyzx), float4(g_localFogForwardParams.x, g_localFogForwardParams.y, g_localFogForwardParams.z, g_localFogForwardParams.w).wwww, float4(g_localFogForwardParams.x, g_localFogForwardParams.y, g_localFogForwardParams.z, g_localFogForwardParams.w).xyzx);
    r2.xyz = asuint((fxo_shader_fxo_precise_14180)).xyz;
    precise float4 fxo_shader_fxo_precise_14532 = asfloat(r1.wwww) * float4(g_localFogForwardParams.x, g_localFogForwardParams.y, g_localFogForwardParams.z, g_localFogForwardParams.w).wwww;
    r2.w = asuint((fxo_shader_fxo_precise_14532)).w;
    o2.xyzw = (asuint(asfloat(r0.xxxx)) != 0u ? asfloat(r2.xyzw) : asfloat(r1.xyzw)).xyzw;
    o1.xy = (v3.xyxx).xy;
    o1.z = ((0.0f).xxxx).z;
    output.sv_position0 = o0.xyzw;
    output.texcoord0 = o1.xyzw;
    output.texcoord1 = o2.xyzw;
    return output;
}

PS_OUTPUT fxo_entry1(VS_OUTPUT input)
{
    PS_OUTPUT output;
    float4 v0 = 0;
    float4 v1 = 0;
    float4 v2 = 0;
    float4 o0 = 0;
    uint4 r0 = 0u;
    uint4 r1 = 0u;

    v0.xyzw = input.sv_position0;
    v1.xyzw = input.texcoord0;
    v2.xyzw = input.texcoord1;

    r0.xyzw = asuint((tex2D(diffuseSampler, v1.xyxx.xy).xyzw)).xyzw;
    r0.xyz = asuint((log2(asfloat(r0.xyzx)))).xyz;
    precise float4 fxo_shader_fxo_precise_120 = asfloat(r0.xyzx) * float4(g_gammaCorrection.x, g_gammaCorrection.y, g_gammaCorrection.z, g_gammaCorrection.w).xxxx;
    r0.xyz = asuint((fxo_shader_fxo_precise_120)).xyz;
    r0.xyz = asuint((exp2(asfloat(r0.xyzx)))).xyz;
    precise float4 fxo_shader_fxo_precise_370 = mad(asfloat(r0.xyzx), float4(g_tintColor.x, g_tintColor.y, g_tintColor.z, g_tintColor.w).xyzx, (-float4(g_glowColor.x, g_glowColor.y, g_glowColor.z, g_glowColor.w).xyzx));
    r0.xyz = asuint((fxo_shader_fxo_precise_370)).xyz;
    precise float4 fxo_shader_fxo_precise_625 = mad(float4(g_glowColor.x, g_glowColor.y, g_glowColor.z, g_glowColor.w).wwww, (2.0f).xxxx, (-1.0f).xxxx);
    r1.x = asuint((fxo_shader_fxo_precise_625)).x;
    precise float4 fxo_shader_fxo_precise_806 = saturate(mad(asfloat(r0.wwww), float4(g_tintColor.x, g_tintColor.y, g_tintColor.z, g_tintColor.w).wwww, (-asfloat(r1.xxxx))));
    r1.x = asuint((fxo_shader_fxo_precise_806)).x;
    precise float4 fxo_shader_fxo_precise_1012 = asfloat(r0.wwww) * float4(g_tintColor.x, g_tintColor.y, g_tintColor.z, g_tintColor.w).wwww;
    r0.w = asuint((fxo_shader_fxo_precise_1012)).w;
    o0.w = (asfloat(r0.wwww)).w;
    precise float4 fxo_shader_fxo_precise_1218 = mad(asfloat(r1.xxxx), asfloat(r0.xyzx), float4(g_glowColor.x, g_glowColor.y, g_glowColor.z, g_glowColor.w).xyzx);
    r0.xyz = asuint((fxo_shader_fxo_precise_1218)).xyz;
    precise float4 fxo_shader_fxo_precise_1417 = v1.wwww * float4(g_emissionFactor, g_innerConeAngle, g_outterConeAngle, asfloat((g_enableEnvMultiplier) ? 0xffffffffu : 0u)).xxxx;
    r0.w = asuint((fxo_shader_fxo_precise_1417)).w;
    precise float4 fxo_shader_fxo_precise_1629 = asfloat(r0.wwww) * asfloat(r0.xyzx);
    r0.xyz = asuint((fxo_shader_fxo_precise_1629)).xyz;
    r0.w = asuint((asuint(float4(g_emissionFactor, g_innerConeAngle, g_outterConeAngle, asfloat((g_enableEnvMultiplier) ? 0xffffffffu : 0u)).wwww) != 0u ? float4(g_envLumMultipliers.x, g_envLumMultipliers.y, g_envLumMultipliers.z, g_envLumMultipliers.w).xxxx : (1.0f).xxxx)).w;
    precise float4 fxo_shader_fxo_precise_2028 = asfloat(r0.wwww) * asfloat(r0.xyzx);
    r0.xyz = asuint((fxo_shader_fxo_precise_2028)).xyz;
    precise float4 fxo_shader_fxo_precise_2150 = mad(asfloat(r0.xyzx), v2.wwww, v2.xyzx);
    o0.xyz = (fxo_shader_fxo_precise_2150).xyz;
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
            DestBlend = ONE;
            BlendOp = ADD;
            SrcBlendAlpha = ONE;
            DestBlendAlpha = ONE;
            BlendOpAlpha = ADD;
            DepthAccess = READ;
            DepthBias = 0.0;
            SlopeScaledDepthBias = 0.0;
            DepthFunc = ((g_reverseDepthEnable) ? GEQUAL : LEQUAL);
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

