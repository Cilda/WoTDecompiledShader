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
float g_ditherCoeff < int exposed = 1; string Name = "Dithering coefficient"; string GroupName = "Dithering"; float4 range = {0, 100, 1, 1}; >;
float4 g_startPos;
float4 g_endPos;
float4 g_startTangent;
float4 g_endTangent;
float g_step;
uint g_numSteps;
bool g_check;
float4 g_customParams[7];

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
Texture2D g_firstTexture;
Texture2D g_secondTexture;
Texture2D g_thirdTexture;
Texture2D g_fourthTexture;
Texture2D g_fifthTexture;
Texture2D g_sixthTexture;

SamplerState SS_FILTER_AUTO_ADDRESS_AUTO_shared {
        AddressU = ((texAddressMode == 1) ? WRAP : ((texAddressMode == 2) ? MIRROR : CLAMP));
        AddressV = ((texAddressMode == 1) ? WRAP : ((texAddressMode == 2) ? MIRROR : CLAMP));
        AddressW = ((texAddressMode == 1) ? WRAP : ((texAddressMode == 2) ? MIRROR : CLAMP));
        MinFilter = g_minMagFilter;
        MagFilter = LINEAR;
        MipFilter = g_mipFilter;
        MaxAnisotropy = g_maxAnisotropy;
        MipLODBias = 0.0;
};
SamplerState SS_FILTER_AUTO_ADDRESS_WRAP_shared {
        AddressU = WRAP;
        AddressV = WRAP;
        AddressW = WRAP;
        MinFilter = g_minMagFilter;
        MagFilter = LINEAR;
        MipFilter = g_mipFilter;
        MaxAnisotropy = g_maxAnisotropy;
        MipLODBias = 0.0;
};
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

sampler g_sixthTextureSampler = sampler_state
{
    Texture = g_sixthTexture;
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
    float texcoord2 : TEXCOORD2;
    float4 texcoord1 : TEXCOORD1;
    uint texcoord3 : TEXCOORD3;
};

struct PS_OUTPUT
{
    float4 sv_target0 : SV_Target0;
};

struct VS_INPUT
{
    float4 position0 : POSITION0;
    float2 texcoord0 : TEXCOORD0;
    float texcoord4 : TEXCOORD4;
    uint sv_vertexid0 : SV_VertexID0;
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
    uint4 r0 = 0u;
    uint4 r1 = 0u;
    uint4 r2 = 0u;
    uint4 r3 = 0u;
    uint4 r4 = 0u;
    uint4 r5 = 0u;
    uint4 r6 = 0u;
    uint4 r7 = 0u;
    uint4 r8 = 0u;
    uint4 r9 = 0u;

    v0.xyzw = input.position0;
    v1.xy = input.texcoord0;
    v2.x = input.texcoord4;
    v3.x = asfloat(input.sv_vertexid0);

    r0.xy = (asuint(float4(g_step, asfloat(g_numSteps), asfloat((g_check) ? 0xffffffffu : 0u), 0.0f).yyyy) + uint4(1u, 4294967295u, 0u, 0u)).xy;
    r0.x = asuint((float4(r0.xxxx))).x;
    precise float4 fxo_shader_fxo_precise_185 = float4(1.0f, 1.0f, 1.0f, 1.0f) / asfloat(r0.xxxx);
    r0.x = asuint((fxo_shader_fxo_precise_185)).x;
    precise float4 fxo_shader_fxo_precise_311 = mad(float4(g_startTangent.x, g_startTangent.y, g_startTangent.z, g_startTangent.w).yzxy, float4(g_startTangent.x, g_startTangent.y, g_startTangent.z, g_startTangent.w).wwww, float4(g_startPos.x, g_startPos.y, g_startPos.z, g_startPos.w).yzxy);
    r1.xyz = asuint((fxo_shader_fxo_precise_311)).xyz;
    precise float4 fxo_shader_fxo_precise_638 = mad(float4(g_endTangent.x, g_endTangent.y, g_endTangent.z, g_endTangent.w).yzxy, float4(g_endTangent.x, g_endTangent.y, g_endTangent.z, g_endTangent.w).wwww, float4(g_endPos.x, g_endPos.y, g_endPos.z, g_endPos.w).yzxy);
    r2.xyz = asuint((fxo_shader_fxo_precise_638)).xyz;
    precise float4 fxo_shader_fxo_precise_941 = float4(g_customParams[4].x, g_customParams[4].y, g_customParams[4].z, g_customParams[4].w).zzzz * (6.283185f).xxxx;
    r0.z = asuint((fxo_shader_fxo_precise_941)).z;
    r0.z = asuint((rsqrt(asfloat(r0.zzzz)))).z;
    r0.w = asuint((asfloat(uint4(v2.xxxx)))).w;
    r3.xyzw = (r0.wwww + uint4(4294967295u, 1u, 2u, 3u)).xyzw;
    r3.xyzw = asuint((float4(r3.xyzw))).xyzw;
    precise float4 fxo_shader_fxo_precise_1335 = asfloat(r0.xxxx) * asfloat(r3.xyzw);
    r4.xyzw = asuint((fxo_shader_fxo_precise_1335)).xyzw;
    precise float4 fxo_shader_fxo_precise_1459 = mad((-asfloat(r3.xyzw)), asfloat(r0.xxxx), float4(1.0f, 1.0f, 1.0f, 1.0f));
    r5.xyzw = asuint((fxo_shader_fxo_precise_1459)).xyzw;
    precise float4 fxo_shader_fxo_precise_1618 = asfloat(r5.xyzw) * asfloat(r5.xyzw);
    r6.xyzw = asuint((fxo_shader_fxo_precise_1618)).xyzw;
    precise float4 fxo_shader_fxo_precise_1742 = asfloat(r5.xyzw) * asfloat(r6.xyzw);
    r7.xyzw = asuint((fxo_shader_fxo_precise_1742)).xyzw;
    precise float4 fxo_shader_fxo_precise_1866 = asfloat(r4.xyzw) * float4(3.0f, 3.0f, 3.0f, 3.0f);
    r8.xyzw = asuint((fxo_shader_fxo_precise_1866)).xyzw;
    precise float4 fxo_shader_fxo_precise_2003 = asfloat(r6.xyzw) * asfloat(r8.xyzw);
    r6.xyzw = asuint((fxo_shader_fxo_precise_2003)).xyzw;
    precise float4 fxo_shader_fxo_precise_2127 = asfloat(r1.xxyz) * asfloat(r6.xxxx);
    r3.yzw = asuint((fxo_shader_fxo_precise_2127)).yzw;
    precise float4 fxo_shader_fxo_precise_2249 = mad(asfloat(r7.xxxx), float4(g_startPos.x, g_startPos.y, g_startPos.z, g_startPos.w).yyzx, asfloat(r3.yyzw));
    r3.yzw = asuint((fxo_shader_fxo_precise_2249)).yzw;
    precise float4 fxo_shader_fxo_precise_2444 = asfloat(r4.xyzw) * asfloat(r8.xyzw);
    r8.xyzw = asuint((fxo_shader_fxo_precise_2444)).xyzw;
    precise float4 fxo_shader_fxo_precise_2568 = asfloat(r5.xyzw) * asfloat(r8.xyzw);
    r5.xyzw = asuint((fxo_shader_fxo_precise_2568)).xyzw;
    precise float4 fxo_shader_fxo_precise_2692 = mad(asfloat(r5.xxxx), asfloat(r2.xxyz), asfloat(r3.yyzw));
    r3.yzw = asuint((fxo_shader_fxo_precise_2692)).yzw;
    precise float4 fxo_shader_fxo_precise_2836 = asfloat(r4.xyzw) * asfloat(r4.xyzw);
    r8.xyzw = asuint((fxo_shader_fxo_precise_2836)).xyzw;
    precise float4 fxo_shader_fxo_precise_2960 = asfloat(r4.xyzw) * asfloat(r8.xyzw);
    r4.xyzw = asuint((fxo_shader_fxo_precise_2960)).xyzw;
    precise float4 fxo_shader_fxo_precise_3084 = mad(asfloat(r4.xxxx), float4(g_endPos.x, g_endPos.y, g_endPos.z, g_endPos.w).yyzx, asfloat(r3.yyzw));
    r3.yzw = asuint((fxo_shader_fxo_precise_3084)).yzw;
    r1.w = asuint((float4(r0.wwww))).w;
    precise float4 fxo_shader_fxo_precise_3311 = asfloat(r0.xxxx) * asfloat(r1.wwww);
    r2.w = asuint((fxo_shader_fxo_precise_3311)).w;
    precise float4 fxo_shader_fxo_precise_3429 = mad((-asfloat(r1.wwww)), asfloat(r0.xxxx), (1.0f).xxxx);
    r0.x = asuint((fxo_shader_fxo_precise_3429)).x;
    precise float4 fxo_shader_fxo_precise_3567 = asfloat(r0.xxxx) * asfloat(r0.xxxx);
    r4.x = asuint((fxo_shader_fxo_precise_3567)).x;
    precise float4 fxo_shader_fxo_precise_3685 = asfloat(r0.xxxx) * asfloat(r4.xxxx);
    r5.x = asuint((fxo_shader_fxo_precise_3685)).x;
    precise float4 fxo_shader_fxo_precise_3803 = asfloat(r2.wwww) * (3.0f).xxxx;
    r6.x = asuint((fxo_shader_fxo_precise_3803)).x;
    precise float4 fxo_shader_fxo_precise_3916 = asfloat(r4.xxxx) * asfloat(r6.xxxx);
    r4.x = asuint((fxo_shader_fxo_precise_3916)).x;
    precise float4 fxo_shader_fxo_precise_4034 = asfloat(r1.xyzx) * asfloat(r4.xxxx);
    r8.xyz = asuint((fxo_shader_fxo_precise_4034)).xyz;
    precise float4 fxo_shader_fxo_precise_4156 = mad(asfloat(r5.xxxx), float4(g_startPos.x, g_startPos.y, g_startPos.z, g_startPos.w).yzxy, asfloat(r8.xyzx));
    r8.xyz = asuint((fxo_shader_fxo_precise_4156)).xyz;
    precise float4 fxo_shader_fxo_precise_4351 = asfloat(r2.wwww) * asfloat(r6.xxxx);
    r4.x = asuint((fxo_shader_fxo_precise_4351)).x;
    precise float4 fxo_shader_fxo_precise_4469 = asfloat(r0.xxxx) * asfloat(r4.xxxx);
    r0.x = asuint((fxo_shader_fxo_precise_4469)).x;
    precise float4 fxo_shader_fxo_precise_4587 = mad(asfloat(r0.xxxx), asfloat(r2.xyzx), asfloat(r8.xyzx));
    r8.xyz = asuint((fxo_shader_fxo_precise_4587)).xyz;
    precise float4 fxo_shader_fxo_precise_4731 = asfloat(r2.wwww) * asfloat(r2.wwww);
    r0.x = asuint((fxo_shader_fxo_precise_4731)).x;
    precise float4 fxo_shader_fxo_precise_4849 = asfloat(r0.xxxx) * asfloat(r2.wwww);
    r0.x = asuint((fxo_shader_fxo_precise_4849)).x;
    precise float4 fxo_shader_fxo_precise_4967 = mad(asfloat(r0.xxxx), float4(g_endPos.x, g_endPos.y, g_endPos.z, g_endPos.w).yzxy, asfloat(r8.xyzx));
    r8.xyz = asuint((fxo_shader_fxo_precise_4967)).xyz;
    precise float4 fxo_shader_fxo_precise_5154 = asfloat(r1.xyzx) * asfloat(r6.yyyy);
    r9.xyz = asuint((fxo_shader_fxo_precise_5154)).xyz;
    precise float4 fxo_shader_fxo_precise_5276 = mad(asfloat(r7.yyyy), float4(g_startPos.x, g_startPos.y, g_startPos.z, g_startPos.w).yzxy, asfloat(r9.xyzx));
    r9.xyz = asuint((fxo_shader_fxo_precise_5276)).xyz;
    precise float4 fxo_shader_fxo_precise_5471 = mad(asfloat(r5.yyyy), asfloat(r2.xyzx), asfloat(r9.xyzx));
    r9.xyz = asuint((fxo_shader_fxo_precise_5471)).xyz;
    precise float4 fxo_shader_fxo_precise_5615 = mad(asfloat(r4.yyyy), float4(g_endPos.x, g_endPos.y, g_endPos.z, g_endPos.w).yzxy, asfloat(r9.xyzx));
    r9.xyz = asuint((fxo_shader_fxo_precise_5615)).xyz;
    precise float4 fxo_shader_fxo_precise_5802 = asfloat(r1.xyzx) * asfloat(r6.zzzz);
    r6.xyz = asuint((fxo_shader_fxo_precise_5802)).xyz;
    precise float4 fxo_shader_fxo_precise_5924 = mad(asfloat(r7.zzzz), float4(g_startPos.x, g_startPos.y, g_startPos.z, g_startPos.w).yzxy, asfloat(r6.xyzx));
    r6.xyz = asuint((fxo_shader_fxo_precise_5924)).xyz;
    precise float4 fxo_shader_fxo_precise_6119 = mad(asfloat(r5.zzzz), asfloat(r2.xyzx), asfloat(r6.xyzx));
    r5.xyz = asuint((fxo_shader_fxo_precise_6119)).xyz;
    precise float4 fxo_shader_fxo_precise_6263 = mad(asfloat(r4.zzzz), float4(g_endPos.x, g_endPos.y, g_endPos.z, g_endPos.w).yzxy, asfloat(r5.xyzx));
    r4.xyz = asuint((fxo_shader_fxo_precise_6263)).xyz;
    precise float4 fxo_shader_fxo_precise_6450 = asfloat(r1.xyzx) * asfloat(r6.wwww);
    r1.xyz = asuint((fxo_shader_fxo_precise_6450)).xyz;
    precise float4 fxo_shader_fxo_precise_6572 = mad(asfloat(r7.wwww), float4(g_startPos.x, g_startPos.y, g_startPos.z, g_startPos.w).yzxy, asfloat(r1.xyzx));
    r1.xyz = asuint((fxo_shader_fxo_precise_6572)).xyz;
    precise float4 fxo_shader_fxo_precise_6767 = mad(asfloat(r5.wwww), asfloat(r2.xyzx), asfloat(r1.xyzx));
    r1.xyz = asuint((fxo_shader_fxo_precise_6767)).xyz;
    precise float4 fxo_shader_fxo_precise_6911 = mad(asfloat(r4.wwww), float4(g_endPos.x, g_endPos.y, g_endPos.z, g_endPos.w).yzxy, asfloat(r1.xyzx));
    r1.xyz = asuint((fxo_shader_fxo_precise_6911)).xyz;
    precise float4 fxo_shader_fxo_precise_7098 = asfloat(r8.zxyz) + asfloat(r9.zxyz);
    r2.xyz = asuint((fxo_shader_fxo_precise_7098)).xyz;
    precise float4 fxo_shader_fxo_precise_7220 = asfloat(r2.xyzx) * float4(0.5f, 0.5f, 0.5f, 0.0f);
    r2.xyz = asuint((fxo_shader_fxo_precise_7220)).xyz;
    precise float4 fxo_shader_fxo_precise_7356 = asfloat(r4.zxyz) + asfloat(r9.zxyz);
    r5.xyz = asuint((fxo_shader_fxo_precise_7356)).xyz;
    precise float4 fxo_shader_fxo_precise_7478 = asfloat(r5.xyzx) * float4(0.5f, 0.5f, 0.5f, 0.0f);
    r6.xyz = asuint((fxo_shader_fxo_precise_7478)).xyz;
    precise float4 fxo_shader_fxo_precise_7614 = (-asfloat(r8.xyzx)) + asfloat(r9.xyzx);
    r7.xyz = asuint((fxo_shader_fxo_precise_7614)).xyz;
    precise float4 fxo_shader_fxo_precise_7739 = (-asfloat(r9.xyzx)) + asfloat(r4.xyzx);
    r9.xyz = asuint((fxo_shader_fxo_precise_7739)).xyz;
    precise float4 fxo_shader_fxo_precise_7864 = (-asfloat(r4.xyzx)) + asfloat(r1.xyzx);
    r1.xyz = asuint((fxo_shader_fxo_precise_7864)).xyz;
    precise float4 fxo_shader_fxo_precise_7989 = (-asfloat(r3.yyzw)) + asfloat(r8.xxyz);
    r3.yzw = asuint((fxo_shader_fxo_precise_7989)).yzw;
    r0.x = asuint((asfloat((asint(asfloat(r0.yyyy)) == asint(asfloat(r0.wwww))) ? 0xffffffffu : 0u))).x;
    r4.xy = asuint((asfloat((asint(v3.xxxx) == asint(float4(asfloat(1u), asfloat(2u), 0.0f, 0.0f))) ? 0xffffffffu : 0u))).xy;
    r0.y = asuint((asfloat(asuint(asfloat(r4.yyyy)) | asuint(asfloat(r4.xxxx))))).y;
    precise float4 fxo_shader_fxo_precise_8416 = asfloat(r1.xyzx) + asfloat(r9.xyzx);
    r1.xyz = asuint((fxo_shader_fxo_precise_8416)).xyz;
    precise float4 fxo_shader_fxo_precise_8538 = mad(asfloat(r7.xxyz), float4(0.0f, 2.0f, 2.0f, 2.0f), (-asfloat(r3.yyzw)));
    r3.yzw = asuint((fxo_shader_fxo_precise_8538)).yzw;
    r0.x = (r0.xxxx & (1065353216u).xxxx).x;
    precise float4 fxo_shader_fxo_precise_8744 = (-asfloat(r1.xxyz)) + asfloat(r3.yyzw);
    r3.yzw = asuint((fxo_shader_fxo_precise_8744)).yzw;
    precise float4 fxo_shader_fxo_precise_8869 = mad(asfloat(r0.xxxx), asfloat(r3.yyzw), asfloat(r1.xxyz));
    r3.yzw = asuint((fxo_shader_fxo_precise_8869)).yzw;
    precise float4 fxo_shader_fxo_precise_9013 = asfloat(r0.zzzz) * float4(g_customParams[5].x, g_customParams[5].y, g_customParams[5].z, g_customParams[5].w).xxyx;
    r0.xz = asuint((fxo_shader_fxo_precise_9013)).xz;
    precise float4 fxo_shader_fxo_precise_9212 = asfloat(r1.wwww) + (-float4(g_customParams[4].x, g_customParams[4].y, g_customParams[4].z, g_customParams[4].w).xyxx);
    r4.xy = asuint((fxo_shader_fxo_precise_9212)).xy;
    precise float4 fxo_shader_fxo_precise_9414 = asfloat(r4.xyxx) * asfloat(r4.xyxx);
    r4.xy = asuint((fxo_shader_fxo_precise_9414)).xy;
    precise float4 fxo_shader_fxo_precise_9534 = asfloat(r4.xyxx) * float4(-0.5f, -0.5f, 0.0f, 0.0f);
    r4.xy = asuint((fxo_shader_fxo_precise_9534)).xy;
    precise float4 fxo_shader_fxo_precise_9668 = asfloat(r4.xyxx) / float4(g_customParams[4].x, g_customParams[4].y, g_customParams[4].z, g_customParams[4].w).zzzz;
    r4.xy = asuint((fxo_shader_fxo_precise_9668)).xy;
    precise float4 fxo_shader_fxo_precise_9867 = asfloat(r4.xyxx) * float4(1.442695f, 1.442695f, 0.0f, 0.0f);
    r4.xy = asuint((fxo_shader_fxo_precise_9867)).xy;
    r4.xy = asuint((exp2(asfloat(r4.xyxx)))).xy;
    precise float4 fxo_shader_fxo_precise_10050 = asfloat(r0.xzxx) * asfloat(r4.xyxx);
    r4.xy = asuint((fxo_shader_fxo_precise_10050)).xy;
    precise float4 fxo_shader_fxo_precise_10172 = asfloat(r4.yyyy) + asfloat(r4.xxxx);
    r4.y = asuint((fxo_shader_fxo_precise_10172)).y;
    precise float4 fxo_shader_fxo_precise_10292 = asfloat(r7.xyzx) + asfloat(r9.xyzx);
    r7.xyz = asuint((fxo_shader_fxo_precise_10292)).xyz;
    r4.zw = asuint((asuint(asfloat(r0.wwww)) != 0u ? float4(0.0f, 0.0f, 0.0f, -1.0f) : float4(0.0f, 0.0f, 1.0f, 1.0f))).zw;
    precise float4 fxo_shader_fxo_precise_10539 = asfloat(r1.xyzx) + (-asfloat(r7.xyzx));
    r1.xyz = asuint((fxo_shader_fxo_precise_10539)).xyz;
    precise float4 fxo_shader_fxo_precise_10666 = mad(asfloat(r4.zzzz), asfloat(r1.xyzx), asfloat(r7.xyzx));
    r1.xyz = asuint((fxo_shader_fxo_precise_10666)).xyz;
    precise float4 fxo_shader_fxo_precise_10812 = mad(asfloat(r5.xyzx), float4(0.5f, 0.5f, 0.5f, 0.0f), (-asfloat(r2.xyzx)));
    r5.xyz = asuint((fxo_shader_fxo_precise_10812)).xyz;
    precise float4 fxo_shader_fxo_precise_10975 = mad(asfloat(r4.zzzz), asfloat(r5.xyzx), asfloat(r2.xyzx));
    r2.xyz = asuint((fxo_shader_fxo_precise_10975)).xyz;
    precise float4 fxo_shader_fxo_precise_11121 = asfloat(r4.wwww) * v0.xxxx;
    r5.x = asuint((fxo_shader_fxo_precise_11121)).x;
    precise float4 fxo_shader_fxo_precise_11232 = asfloat(r3.xxxx) + (-float4(g_customParams[4].x, g_customParams[4].y, g_customParams[4].z, g_customParams[4].w).xxxy);
    r4.zw = asuint((fxo_shader_fxo_precise_11232)).zw;
    precise float4 fxo_shader_fxo_precise_11436 = asfloat(r4.zzzw) * asfloat(r4.zzzw);
    r4.zw = asuint((fxo_shader_fxo_precise_11436)).zw;
    precise float4 fxo_shader_fxo_precise_11558 = asfloat(r4.zzzw) * float4(0.0f, 0.0f, -0.5f, -0.5f);
    r4.zw = asuint((fxo_shader_fxo_precise_11558)).zw;
    precise float4 fxo_shader_fxo_precise_11694 = asfloat(r4.zzzw) / float4(g_customParams[4].x, g_customParams[4].y, g_customParams[4].z, g_customParams[4].w).zzzz;
    r4.zw = asuint((fxo_shader_fxo_precise_11694)).zw;
    precise float4 fxo_shader_fxo_precise_11895 = asfloat(r4.zzzw) * float4(0.0f, 0.0f, 1.442695f, 1.442695f);
    r4.zw = asuint((fxo_shader_fxo_precise_11895)).zw;
    r4.zw = asuint((exp2(asfloat(r4.zzzw)))).zw;
    precise float4 fxo_shader_fxo_precise_12080 = asfloat(r0.xxzx) * asfloat(r4.zzwz);
    r0.xz = asuint((fxo_shader_fxo_precise_12080)).xz;
    precise float4 fxo_shader_fxo_precise_12202 = asfloat(r0.zzzz) + asfloat(r0.xxxx);
    r5.y = asuint((fxo_shader_fxo_precise_12202)).y;
    r1.xyz = asuint((asuint(asfloat(r0.yyyy)) != 0u ? asfloat(r3.yzwy) : asfloat(r1.xyzx))).xyz;
    r2.xyz = asuint((asuint(asfloat(r0.yyyy)) != 0u ? asfloat(r6.xyzx) : asfloat(r2.xyzx))).xyz;
    r4.x = asuint((v0.xxxx)).x;
    r0.xy = asuint((asuint(asfloat(r0.yyyy)) != 0u ? asfloat(r4.xyxx) : asfloat(r5.xyxx))).xy;
    r0.z = asuint((dot(asfloat(r1.xyzx).xyz, asfloat(r1.xyzx).xyz).xxxx)).z;
    r0.z = asuint((rsqrt(asfloat(r0.zzzz)))).z;
    precise float4 fxo_shader_fxo_precise_12768 = asfloat(r0.zzzz) * asfloat(r1.xyzx);
    r1.xyz = asuint((fxo_shader_fxo_precise_12768)).xyz;
    precise float4 fxo_shader_fxo_precise_12892 = (-asfloat(r2.xyzx)) + float4(g_cameraPos.x, g_cameraPos.y, g_cameraPos.z, g_cameraPos.w).xyzx;
    r3.xyz = asuint((fxo_shader_fxo_precise_12892)).xyz;
    r0.z = asuint((dot(asfloat(r3.xyzx).xyz, asfloat(r3.xyzx).xyz).xxxx)).z;
    r0.z = asuint((rsqrt(asfloat(r0.zzzz)))).z;
    precise float4 fxo_shader_fxo_precise_13199 = asfloat(r0.zzzz) * asfloat(r3.xyzx);
    r3.xyz = asuint((fxo_shader_fxo_precise_13199)).xyz;
    precise float4 fxo_shader_fxo_precise_13323 = asfloat(r1.xyzx) * asfloat(r3.zxyz);
    r4.xyz = asuint((fxo_shader_fxo_precise_13323)).xyz;
    precise float4 fxo_shader_fxo_precise_13447 = mad(asfloat(r3.yzxy), asfloat(r1.yzxy), (-asfloat(r4.xyzx)));
    r1.xyz = asuint((fxo_shader_fxo_precise_13447)).xyz;
    r0.z = asuint((dot(asfloat(r1.xyzx).xyz, asfloat(r1.xyzx).xyz).xxxx)).z;
    r0.z = asuint((rsqrt(asfloat(r0.zzzz)))).z;
    precise float4 fxo_shader_fxo_precise_13721 = asfloat(r0.zzzz) * asfloat(r1.xyzx);
    r1.xyz = asuint((fxo_shader_fxo_precise_13721)).xyz;
    precise float4 fxo_shader_fxo_precise_13845 = asfloat(r3.yzxy) * asfloat(r1.zxyz);
    r4.xyz = asuint((fxo_shader_fxo_precise_13845)).xyz;
    precise float4 fxo_shader_fxo_precise_13969 = mad(asfloat(r1.yzxy), asfloat(r3.zxyz), (-asfloat(r4.xyzx)));
    r4.xyz = asuint((fxo_shader_fxo_precise_13969)).xyz;
    precise float4 fxo_shader_fxo_precise_14118 = asfloat(r4.xyzx) * float4(g_customParams[0].x, g_customParams[0].y, g_customParams[0].z, g_customParams[0].w).zzzz;
    r4.xyz = asuint((fxo_shader_fxo_precise_14118)).xyz;
    precise float4 fxo_shader_fxo_precise_14321 = asfloat(r1.xyzx) * float4(g_customParams[0].x, g_customParams[0].y, g_customParams[0].z, g_customParams[0].w).zzzz;
    r1.xyz = asuint((fxo_shader_fxo_precise_14321)).xyz;
    precise float4 fxo_shader_fxo_precise_14524 = asfloat(r3.xzyx) * float4(g_customParams[0].x, g_customParams[0].y, g_customParams[0].z, g_customParams[0].w).zzzz;
    r3.xyz = asuint((fxo_shader_fxo_precise_14524)).xyz;
    precise float4 fxo_shader_fxo_precise_14727 = asfloat(r1.xxyz) * v0.yyyy;
    r1.xzw = asuint((fxo_shader_fxo_precise_14727)).xzw;
    precise float4 fxo_shader_fxo_precise_14842 = mad(asfloat(r0.xxxx), asfloat(r4.xxyz), asfloat(r1.xxzw));
    r1.xzw = asuint((fxo_shader_fxo_precise_14842)).xzw;
    precise float4 fxo_shader_fxo_precise_14988 = mad(v0.zzzz, asfloat(r3.xxzy), asfloat(r1.xxzw));
    r1.xzw = asuint((fxo_shader_fxo_precise_14988)).xzw;
    precise float4 fxo_shader_fxo_precise_15125 = asfloat(r2.xxyz) + asfloat(r1.xxzw);
    r1.xzw = asuint((fxo_shader_fxo_precise_15125)).xzw;
    precise float4 fxo_shader_fxo_precise_15249 = asfloat(r1.zzzz) * float4(g_viewMat[1][0], g_viewMat[1][1], g_viewMat[1][2], g_viewMat[1][3]).xyzw;
    r2.xyzw = asuint((fxo_shader_fxo_precise_15249)).xyzw;
    precise float4 fxo_shader_fxo_precise_15438 = mad(asfloat(r1.xxxx), float4(g_viewMat[0][0], g_viewMat[0][1], g_viewMat[0][2], g_viewMat[0][3]).xyzw, asfloat(r2.xyzw));
    r2.xyzw = asuint((fxo_shader_fxo_precise_15438)).xyzw;
    precise float4 fxo_shader_fxo_precise_15649 = mad(asfloat(r1.wwww), float4(g_viewMat[2][0], g_viewMat[2][1], g_viewMat[2][2], g_viewMat[2][3]).xyzw, asfloat(r2.xyzw));
    r2.xyzw = asuint((fxo_shader_fxo_precise_15649)).xyzw;
    precise float4 fxo_shader_fxo_precise_15860 = asfloat(r2.xyzw) + float4(g_viewMat[3][0], g_viewMat[3][1], g_viewMat[3][2], g_viewMat[3][3]).xyzw;
    r2.xyzw = asuint((fxo_shader_fxo_precise_15860)).xyzw;
    r3.x = asuint((asfloat(r4.yyyy))).x;
    r3.y = asuint((asfloat(r1.yyyy))).y;
    r3.w = asuint(((0.0f).xxxx)).w;
    precise float4 fxo_shader_fxo_precise_16167 = mad(asfloat(r3.xyzw), asfloat(r0.yyyy), asfloat(r2.xyzw));
    r1.xyzw = asuint((fxo_shader_fxo_precise_16167)).xyzw;
    precise float4 fxo_shader_fxo_precise_16315 = asfloat(r1.yyyy) * float4(g_projMat[1][0], g_projMat[1][1], g_projMat[1][2], g_projMat[1][3]).xyzw;
    r2.xyzw = asuint((fxo_shader_fxo_precise_16315)).xyzw;
    precise float4 fxo_shader_fxo_precise_16504 = mad(asfloat(r1.xxxx), float4(g_projMat[0][0], g_projMat[0][1], g_projMat[0][2], g_projMat[0][3]).xyzw, asfloat(r2.xyzw));
    r2.xyzw = asuint((fxo_shader_fxo_precise_16504)).xyzw;
    precise float4 fxo_shader_fxo_precise_16715 = mad(asfloat(r1.zzzz), float4(g_projMat[2][0], g_projMat[2][1], g_projMat[2][2], g_projMat[2][3]).xyzw, asfloat(r2.xyzw));
    r2.xyzw = asuint((fxo_shader_fxo_precise_16715)).xyzw;
    precise float4 fxo_shader_fxo_precise_16926 = mad(asfloat(r1.wwww), float4(g_projMat[3][0], g_projMat[3][1], g_projMat[3][2], g_projMat[3][3]).xyzw, asfloat(r2.xyzw));
    r1.xyzw = asuint((fxo_shader_fxo_precise_16926)).xyzw;
    r0.x = asuint((asfloat((float4(0.0f, 0.0f, 0.0f, 0.0f) != float4(g_fogParams.m_colorEdgeFog.x, g_fogParams.m_colorEdgeFog.y, g_fogParams.m_colorEdgeFog.z, g_fogParams.m_colorEdgeFog.w).wwww) ? 0xffffffffu : 0u))).x;
    precise float4 fxo_shader_fxo_precise_17357 = asfloat(r1.xzxz) + (-float4(g_fogParams.m_innerBB.x, g_fogParams.m_innerBB.y, g_fogParams.m_innerBB.z, g_fogParams.m_innerBB.w).xyzw);
    r2.xyzw = asuint((fxo_shader_fxo_precise_17357)).xyzw;
    precise float4 fxo_shader_fxo_precise_17581 = saturate(asfloat(r2.xyzw) * float4(g_fogParams.m_outerBB.x, g_fogParams.m_outerBB.y, g_fogParams.m_outerBB.z, g_fogParams.m_outerBB.w).xyzw);
    r2.xyzw = asuint((fxo_shader_fxo_precise_17581)).xyzw;
    r0.yz = asuint((max(asfloat(r2.yywy), asfloat(r2.xxzx)))).yz;
    r0.y = asuint((max(asfloat(r0.zzzz), asfloat(r0.yyyy)))).y;
    precise float4 fxo_shader_fxo_precise_17942 = mad((-asfloat(r1.yyyy)), (0.001f).xxxx, float4(g_fogParams.m_scatterStartEnabled.x, g_fogParams.m_scatterStartEnabled.y, g_fogParams.m_scatterStartEnabled.z, g_fogParams.m_scatterStartEnabled.w).zzzz);
    r0.z = asuint((fxo_shader_fxo_precise_17942)).z;
    precise float4 fxo_shader_fxo_precise_18225 = saturate(asfloat(r0.zzzz) * float4(g_fogParams.m_scatterStartEnabled.x, g_fogParams.m_scatterStartEnabled.y, g_fogParams.m_scatterStartEnabled.z, g_fogParams.m_scatterStartEnabled.w).wwww);
    r0.z = asuint((fxo_shader_fxo_precise_18225)).z;
    precise float4 fxo_shader_fxo_precise_18498 = asfloat(r0.zzzz) * asfloat(r0.yyyy);
    r0.y = asuint((fxo_shader_fxo_precise_18498)).y;
    r0.x = (r0.yyyy & r0.xxxx).x;
    r0.y = asuint((max(float4(g_fogParams.m_scatterColorSunExp.x, g_fogParams.m_scatterColorSunExp.y, g_fogParams.m_scatterColorSunExp.z, g_fogParams.m_scatterColorSunExp.w).wwww, (1e-04f).xxxx))).y;
    precise float4 fxo_shader_fxo_precise_18850 = asfloat(r1.xyzx) + (-float4(g_cameraPos.x, g_cameraPos.y, g_cameraPos.z, g_cameraPos.w).xyzx);
    r2.xyz = asuint((fxo_shader_fxo_precise_18850)).xyz;
    r0.z = asuint((dot(asfloat(r2.xyzx).xyz, asfloat(r2.xyzx).xyz).xxxx)).z;
    r2.w = asuint((rsqrt(asfloat(r0.zzzz)))).w;
    precise float4 fxo_shader_fxo_precise_19157 = asfloat(r2.wwww) * asfloat(r2.xyzx);
    r3.xyz = asuint((fxo_shader_fxo_precise_19157)).xyz;
    r2.x = asuint((asfloat(((0.001f).xxxx < abs(asfloat(r2.yyyy))) ? 0xffffffffu : 0u))).x;
    r2.x = asuint((asuint(asfloat(r2.xxxx)) != 0u ? asfloat(r2.yyyy) : (0.001f).xxxx)).x;
    precise float4 fxo_shader_fxo_precise_19459 = asfloat(r2.xxxx) * float4(g_fogParams.m_densityHeightFalloffDistance.x, g_fogParams.m_densityHeightFalloffDistance.y, g_fogParams.m_densityHeightFalloffDistance.z, g_fogParams.m_densityHeightFalloffDistance.w).yyyy;
    r2.x = asuint((fxo_shader_fxo_precise_19459)).x;
    r2.y = asuint((exp2((-asfloat(r2.xxxx))))).y;
    precise float4 fxo_shader_fxo_precise_19808 = (-asfloat(r2.yyyy)) + (1.0f).xxxx;
    r2.y = asuint((fxo_shader_fxo_precise_19808)).y;
    precise float4 fxo_shader_fxo_precise_19926 = asfloat(r2.yyyy) * float4(g_fogParamsView.x, g_fogParamsView.y, g_fogParamsView.z, g_fogParamsView.w).xxxx;
    r2.y = asuint((fxo_shader_fxo_precise_19926)).y;
    precise float4 fxo_shader_fxo_precise_20117 = asfloat(r2.yyyy) / asfloat(r2.xxxx);
    r2.x = asuint((fxo_shader_fxo_precise_20117)).x;
    precise float4 fxo_shader_fxo_precise_20237 = mad(asfloat(r0.zzzz), asfloat(r2.wwww), (-float4(g_fogParams.m_densityHeightFalloffDistance.x, g_fogParams.m_densityHeightFalloffDistance.y, g_fogParams.m_densityHeightFalloffDistance.z, g_fogParams.m_densityHeightFalloffDistance.w).zzzz));
    r2.y = asuint((fxo_shader_fxo_precise_20237)).y;
    r2.y = asuint((max(asfloat(r2.yyyy), (0.0f).xxxx))).y;
    precise float4 fxo_shader_fxo_precise_20620 = asfloat(r2.yyyy) * asfloat(r2.xxxx);
    r2.y = asuint((fxo_shader_fxo_precise_20620)).y;
    r2.z = asuint((saturate(dot(asfloat(r3.xyzx).xyz, (-float4(g_sunLight.m_dir.x, g_sunLight.m_dir.y, g_sunLight.m_dir.z, 0.0f).xyzx).xyz).xxxx))).z;
    r2.z = asuint((log2(asfloat(r2.zzzz)))).z;
    precise float4 fxo_shader_fxo_precise_20938 = asfloat(r0.yyyy) * asfloat(r2.zzzz);
    r0.y = asuint((fxo_shader_fxo_precise_20938)).y;
    r0.y = asuint((exp2(asfloat(r0.yyyy)))).y;
    precise float4 fxo_shader_fxo_precise_21105 = asfloat(r0.yyyy) * float4(g_fogParams.m_scatterColorSunExp.x, g_fogParams.m_scatterColorSunExp.y, g_fogParams.m_scatterColorSunExp.z, g_fogParams.m_scatterColorSunExp.w).xyzx;
    r3.xyz = asuint((fxo_shader_fxo_precise_21105)).xyz;
    precise float4 fxo_shader_fxo_precise_21368 = mad(asfloat(r0.zzzz), asfloat(r2.wwww), (-float4(g_fogParams.m_scatterStartEnabled.x, g_fogParams.m_scatterStartEnabled.y, g_fogParams.m_scatterStartEnabled.z, g_fogParams.m_scatterStartEnabled.w).xxxx));
    r0.y = asuint((fxo_shader_fxo_precise_21368)).y;
    r0.y = asuint((max(asfloat(r0.yyyy), (0.0f).xxxx))).y;
    precise float4 fxo_shader_fxo_precise_21715 = asfloat(r0.yyyy) * asfloat(r2.xxxx);
    r0.y = asuint((fxo_shader_fxo_precise_21715)).y;
    r0.y = asuint((exp2((-asfloat(r0.yyyy))))).y;
    r0.y = asuint((min(asfloat(r0.yyyy), (1.0f).xxxx))).y;
    precise float4 fxo_shader_fxo_precise_21944 = (-asfloat(r0.yyyy)) + (1.0f).xxxx;
    r0.y = asuint((fxo_shader_fxo_precise_21944)).y;
    precise float4 fxo_shader_fxo_precise_22062 = (-asfloat(r0.yyyy)) + (1.0f).xxxx;
    r2.x = asuint((fxo_shader_fxo_precise_22062)).x;
    precise float4 fxo_shader_fxo_precise_22180 = mad(asfloat(r0.xxxx), asfloat(r2.xxxx), asfloat(r0.yyyy));
    r0.y = asuint((fxo_shader_fxo_precise_22180)).y;
    precise float4 fxo_shader_fxo_precise_22322 = asfloat(r0.yyyy) * asfloat(r3.xxyz);
    r2.xzw = asuint((fxo_shader_fxo_precise_22322)).xzw;
    r0.y = asuint((exp2((-asfloat(r2.yyyy))))).y;
    r0.y = asuint((min(asfloat(r0.yyyy), (1.0f).xxxx))).y;
    precise float4 fxo_shader_fxo_precise_22555 = (-asfloat(r0.yyyy)) + (1.0f).xxxx;
    r0.y = asuint((fxo_shader_fxo_precise_22555)).y;
    precise float4 fxo_shader_fxo_precise_22673 = (-asfloat(r0.yyyy)) + (1.0f).xxxx;
    r2.y = asuint((fxo_shader_fxo_precise_22673)).y;
    precise float4 fxo_shader_fxo_precise_22791 = mad(asfloat(r0.xxxx), asfloat(r2.yyyy), asfloat(r0.yyyy));
    r0.x = asuint((fxo_shader_fxo_precise_22791)).x;
    precise float4 fxo_shader_fxo_precise_22933 = mad(float4(g_fogParams.m_colorEdgeFog.x, g_fogParams.m_colorEdgeFog.y, g_fogParams.m_colorEdgeFog.z, g_fogParams.m_colorEdgeFog.w).xyzx, asfloat(r0.xxxx), asfloat(r2.xzwx));
    r2.xyz = asuint((fxo_shader_fxo_precise_22933)).xyz;
    precise float4 fxo_shader_fxo_precise_23194 = asfloat(r2.xyzx) * float4(g_fogParams.m_scatterStartEnabled.x, g_fogParams.m_scatterStartEnabled.y, g_fogParams.m_scatterStartEnabled.z, g_fogParams.m_scatterStartEnabled.w).yyyy;
    r2.xyz = asuint((fxo_shader_fxo_precise_23194)).xyz;
    precise float4 fxo_shader_fxo_precise_23461 = mad((-asfloat(r0.xxxx)), float4(g_fogParams.m_scatterStartEnabled.x, g_fogParams.m_scatterStartEnabled.y, g_fogParams.m_scatterStartEnabled.z, g_fogParams.m_scatterStartEnabled.w).yyyy, (1.0f).xxxx);
    r2.w = asuint((fxo_shader_fxo_precise_23461)).w;
    if (asuint((float4(g_volumetricFogParams.fogStart, g_volumetricFogParams.fogDistance, asfloat(g_volumetricFogParams.fogTextureDepth), asfloat(g_volumetricFogParams.fogEnabled)).wwww).x) != 0u) {
        r0.x = asuint((sqrt(asfloat(r0.zzzz)))).x;
        precise float4 fxo_shader_fxo_precise_23994 = asfloat(r0.xxxx) / float4(g_volumetricFogParams.fogStart, g_volumetricFogParams.fogDistance, asfloat(g_volumetricFogParams.fogTextureDepth), asfloat(g_volumetricFogParams.fogEnabled)).yyyy;
        r0.x = asuint((fxo_shader_fxo_precise_23994)).x;
        precise float4 fxo_shader_fxo_precise_24275 = asfloat(r1.yyyy) * float4(g_jitteredViewProjMat[1][0], g_jitteredViewProjMat[1][1], g_jitteredViewProjMat[1][2], g_jitteredViewProjMat[1][3]).xywx;
        r3.xyz = asuint((fxo_shader_fxo_precise_24275)).xyz;
        precise float4 fxo_shader_fxo_precise_24518 = mad(asfloat(r1.xxxx), float4(g_jitteredViewProjMat[0][0], g_jitteredViewProjMat[0][1], g_jitteredViewProjMat[0][2], g_jitteredViewProjMat[0][3]).xywx, asfloat(r3.xyzx));
        r3.xyz = asuint((fxo_shader_fxo_precise_24518)).xyz;
        precise float4 fxo_shader_fxo_precise_24783 = mad(asfloat(r1.zzzz), float4(g_jitteredViewProjMat[2][0], g_jitteredViewProjMat[2][1], g_jitteredViewProjMat[2][2], g_jitteredViewProjMat[2][3]).xywx, asfloat(r3.xyzx));
        r3.xyz = asuint((fxo_shader_fxo_precise_24783)).xyz;
        precise float4 fxo_shader_fxo_precise_25048 = asfloat(r3.xyzx) + float4(g_jitteredViewProjMat[3][0], g_jitteredViewProjMat[3][1], g_jitteredViewProjMat[3][2], g_jitteredViewProjMat[3][3]).xywx;
        r3.xyz = asuint((fxo_shader_fxo_precise_25048)).xyz;
        precise float4 fxo_shader_fxo_precise_25291 = asfloat(r3.xxyx) / asfloat(r3.zzzz);
        r0.yz = asuint((fxo_shader_fxo_precise_25291)).yz;
        precise float4 fxo_shader_fxo_precise_25421 = saturate(mad(asfloat(r0.yzyy), float4(0.5f, -0.5f, 0.0f, 0.0f), float4(0.5f, 0.5f, 0.0f, 0.0f)));
        r3.xy = asuint((fxo_shader_fxo_precise_25421)).xy;
        r0.y = asuint((float4(asuint(float4(g_volumetricFogParams.fogStart, g_volumetricFogParams.fogDistance, asfloat(g_volumetricFogParams.fogTextureDepth), asfloat(g_volumetricFogParams.fogEnabled)).zzzz)))).y;
        precise float4 fxo_shader_fxo_precise_25825 = asfloat(r0.yyyy) * asfloat(r0.xxxx);
        r0.x = asuint((fxo_shader_fxo_precise_25825)).x;
        precise float4 fxo_shader_fxo_precise_25953 = asfloat(r0.xxxx) / float4(g_volumetricFogParams.curveCConst, g_volumetricFogParams.curvePConst, 0.0f, 0.0f).xxxx;
        r0.x = asuint((fxo_shader_fxo_precise_25953)).x;
        precise float4 fxo_shader_fxo_precise_26158 = asfloat(r0.xxxx) + (1.0f).xxxx;
        r0.x = asuint((fxo_shader_fxo_precise_26158)).x;
        r0.x = asuint((log2(asfloat(r0.xxxx)))).x;
        precise float4 fxo_shader_fxo_precise_26332 = asfloat(r0.xxxx) * float4(g_volumetricFogParams.curveCConst, g_volumetricFogParams.curvePConst, 0.0f, 0.0f).yyyy;
        r0.x = asuint((fxo_shader_fxo_precise_26332)).x;
        precise float4 fxo_shader_fxo_precise_26537 = asfloat(r0.xxxx) * (1.0000002f).xxxx;
        r0.x = asuint((fxo_shader_fxo_precise_26537)).x;
        precise float4 fxo_shader_fxo_precise_26660 = saturate(asfloat(r0.xxxx) / asfloat(r0.yyyy));
        r3.z = asuint((fxo_shader_fxo_precise_26660)).z;
        r3.xyzw = asuint((g_volumetricFogTexture.SampleLevel(SS_FILTER_LINEAR_ADDRESS_CLAMP_shared, asfloat(r3.xyzx).xyz, (0.0f).xxxx.x).xyzw)).xyzw;
        precise float4 fxo_shader_fxo_precise_26948 = mad(asfloat(r2.xyzx), asfloat(r3.wwww), asfloat(r3.xyzx));
        r2.xyz = asuint((fxo_shader_fxo_precise_26948)).xyz;
        precise float4 fxo_shader_fxo_precise_27102 = asfloat(r2.wwww) * asfloat(r3.wwww);
        r2.w = asuint((fxo_shader_fxo_precise_27102)).w;
    }
    r0.x = asuint((asfloat((float4(0.0f, 0.0f, 0.0f, 0.0f) != float4(g_localFogForwardEnable.x, g_localFogForwardEnable.y, g_localFogForwardEnable.z, g_localFogForwardEnable.w).xxxx) ? 0xffffffffu : 0u))).x;
    precise float4 fxo_shader_fxo_precise_27444 = mad(asfloat(r2.xyzx), float4(g_localFogForwardParams.x, g_localFogForwardParams.y, g_localFogForwardParams.z, g_localFogForwardParams.w).wwww, float4(g_localFogForwardParams.x, g_localFogForwardParams.y, g_localFogForwardParams.z, g_localFogForwardParams.w).xyzx);
    r3.xyz = asuint((fxo_shader_fxo_precise_27444)).xyz;
    precise float4 fxo_shader_fxo_precise_27796 = asfloat(r2.wwww) * float4(g_localFogForwardParams.x, g_localFogForwardParams.y, g_localFogForwardParams.z, g_localFogForwardParams.w).wwww;
    r3.w = asuint((fxo_shader_fxo_precise_27796)).w;
    o2.xyzw = (asuint(asfloat(r0.xxxx)) != 0u ? asfloat(r3.xyzw) : asfloat(r2.xyzw)).xyzw;
    o0.xyzw = (asfloat(r1.xyzw)).xyzw;
    o1.xy = (v1.xyxx).xy;
    o1.z = (asfloat(r1.wwww)).z;
    o3.x = (asfloat(r0.wwww)).x;
    output.sv_position0 = o0.xyzw;
    output.texcoord0 = o1.xy;
    output.texcoord2 = o1.z;
    output.texcoord1 = o2.xyzw;
    output.texcoord3 = asuint(o3.x);
    return output;
}

PS_OUTPUT fxo_entry1(VS_OUTPUT input)
{
    PS_OUTPUT output;
    float4 v0 = 0;
    float4 v1 = 0;
    float4 v2 = 0;
    float4 v3 = 0;
    float4 o0 = 0;
    uint4 r0 = 0u;
    uint4 r1 = 0u;
    uint4 r2 = 0u;
    uint4 r3 = 0u;
    uint4 r4 = 0u;

    v0.xyzw = input.sv_position0;
    v1.xy = input.texcoord0;
    v1.z = input.texcoord2;
    v2.xyzw = input.texcoord1;
    v3.x = asfloat(input.texcoord3);

    r0.x = asuint((float4(asuint(v3.xxxx)))).x;
    precise float4 fxo_shader_fxo_precise_48 = asfloat(r0.xxxx) + v1.xxxx;
    r0.x = asuint((fxo_shader_fxo_precise_48)).x;
    precise float4 fxo_shader_fxo_precise_153 = (-float4(g_customParams[2].x, g_customParams[2].y, g_customParams[2].z, g_customParams[2].w).zzzz) + float4(g_customParams[2].x, g_customParams[2].y, g_customParams[2].z, g_customParams[2].w).wwww;
    r1.x = asuint((fxo_shader_fxo_precise_153)).x;
    precise float4 fxo_shader_fxo_precise_430 = float4(g_customParams[1].x, g_customParams[1].y, g_customParams[1].z, g_customParams[1].w).yyxy + float4(0.0f, 1e-06f, 1e-06f, 0.0f);
    r1.yz = asuint((fxo_shader_fxo_precise_430)).yz;
    r0.yw = asuint((v1.yyyy)).yw;
    precise float4 fxo_shader_fxo_precise_671 = asfloat(r0.xyxx) / asfloat(r1.yyzy);
    r2.xyz = asuint((fxo_shader_fxo_precise_671)).xyz;
    r3.xyzw = asuint((g_thirdTexture.Sample(SS_FILTER_AUTO_ADDRESS_AUTO_shared, asfloat(r2.xyxx).xy).xyzw)).xyzw;
    precise float4 fxo_shader_fxo_precise_905 = asfloat(r3.xxxx) + (-0.5f).xxxx;
    r0.y = asuint((fxo_shader_fxo_precise_905)).y;
    r2.w = asuint((v1.yyyy)).w;
    precise float4 fxo_shader_fxo_precise_1047 = mad(asfloat(r1.xxxx), float4(g_customParams[3].x, g_customParams[3].y, g_customParams[3].z, g_customParams[3].w).xxyx, asfloat(r2.zzwz));
    r1.yz = asuint((fxo_shader_fxo_precise_1047)).yz;
    precise float4 fxo_shader_fxo_precise_1268 = mad(asfloat(r0.yyyy), float4(0.0f, 2.0f, 2.0f, 0.0f), asfloat(r1.yyzy));
    r1.yz = asuint((fxo_shader_fxo_precise_1268)).yz;
    precise float4 fxo_shader_fxo_precise_1420 = float4(g_customParams[3].x, g_customParams[3].y, g_customParams[3].z, g_customParams[3].w).zzzz + (1e-06f).xxxx;
    r0.y = asuint((fxo_shader_fxo_precise_1420)).y;
    precise float4 fxo_shader_fxo_precise_1611 = asfloat(r1.yyzy) / asfloat(r0.yyyy);
    r1.yz = asuint((fxo_shader_fxo_precise_1611)).yz;
    r3.xyzw = asuint((g_fourthTexture.Sample(SS_FILTER_AUTO_ADDRESS_AUTO_shared, asfloat(r1.yzyy).xy).xyzw)).xyzw;
    precise float4 fxo_shader_fxo_precise_1846 = asfloat(r3.xxyx) + float4(0.0f, -0.5f, -0.5f, 0.0f);
    r1.yz = asuint((fxo_shader_fxo_precise_1846)).yz;
    precise float4 fxo_shader_fxo_precise_1980 = mad(asfloat(r1.xxxx), float4(g_customParams[0].x, g_customParams[0].y, g_customParams[0].z, g_customParams[0].w).wwww, asfloat(r2.zzzz));
    r0.y = asuint((fxo_shader_fxo_precise_1980)).y;
    precise float4 fxo_shader_fxo_precise_2199 = mad(asfloat(r1.yyyy), float4(g_customParams[3].x, g_customParams[3].y, g_customParams[3].z, g_customParams[3].w).wwww, asfloat(r0.yyyy));
    r2.x = asuint((fxo_shader_fxo_precise_2199)).x;
    precise float4 fxo_shader_fxo_precise_2418 = saturate(mad(asfloat(r1.zzzz), float4(g_customParams[3].x, g_customParams[3].y, g_customParams[3].z, g_customParams[3].w).wwww, v1.yyyy));
    r2.y = asuint((fxo_shader_fxo_precise_2418)).y;
    r0.y = asuint((float4(asuint(float4(g_step, asfloat(g_numSteps), asfloat((g_check) ? 0xffffffffu : 0u), 0.0f).yyyy)))).y;
    precise float4 fxo_shader_fxo_precise_2764 = asfloat(r0.xxxx) / asfloat(r0.yyyy);
    r0.z = asuint((fxo_shader_fxo_precise_2764)).z;
    precise float4 fxo_shader_fxo_precise_2882 = float4(g_customParams[2].x, g_customParams[2].y, g_customParams[2].z, g_customParams[2].w).xxxx + (1e-06f).xxxx;
    r0.x = asuint((fxo_shader_fxo_precise_2882)).x;
    precise float4 fxo_shader_fxo_precise_3074 = asfloat(r1.xxxx) / asfloat(r0.xxxx);
    r0.x = asuint((fxo_shader_fxo_precise_3074)).x;
    r1.xyzw = asuint((g_firstTexture.Sample(SS_FILTER_AUTO_ADDRESS_WRAP_shared, asfloat(r2.xyxx).xy).xyzw)).xyzw;
    r2.xyzw = asuint((g_secondTexture.Sample(SS_FILTER_AUTO_ADDRESS_WRAP_shared, asfloat(r0.zwzz).xy).xyzw)).xyzw;
    r0.y = asuint((v1.yyyy)).y;
    r0.xyzw = asuint((g_fifthTexture.Sample(SS_FILTER_AUTO_ADDRESS_WRAP_shared, asfloat(r0.xyxx).xy).xyzw)).xyzw;
    r3.x = asuint((max(float4(g_customParams[0].x, g_customParams[0].y, g_customParams[0].z, g_customParams[0].w).yyyy, (1e-04f).xxxx))).x;
    precise float4 fxo_shader_fxo_precise_3705 = v0.xxyx * float4(g_screen.x, g_screen.y, g_screen.z, g_screen.w).zzwz;
    r3.yz = asuint((fxo_shader_fxo_precise_3705)).yz;
    r4.xyzw = asuint((tex2Dlod(g_hierarchicalZMapSampler, float4(asfloat(r3.yzyy).xy, 0.0f, (0.0f).xxxx.x)).xyzw)).xyzw;
    precise float4 fxo_shader_fxo_precise_3980 = mad(abs(asfloat(r4.xxxx)), float4(g_farNearPlane.x, g_farNearPlane.y, g_farNearPlane.z, g_farNearPlane.w).xxxx, (-v1.zzzz));
    r3.y = asuint((fxo_shader_fxo_precise_3980)).y;
    precise float4 fxo_shader_fxo_precise_4186 = float4(1.0f, 1.0f, 1.0f, 1.0f) / asfloat(r3.xxxx);
    r3.x = asuint((fxo_shader_fxo_precise_4186)).x;
    precise float4 fxo_shader_fxo_precise_4318 = saturate(asfloat(r3.xxxx) * asfloat(r3.yyyy));
    r3.x = asuint((fxo_shader_fxo_precise_4318)).x;
    precise float4 fxo_shader_fxo_precise_4446 = asfloat(r1.wwww) * asfloat(r3.xxxx);
    r1.w = asuint((fxo_shader_fxo_precise_4446)).w;
    precise float4 fxo_shader_fxo_precise_4564 = asfloat(r2.xyzw) * asfloat(r1.xyzw);
    r1.xyzw = asuint((fxo_shader_fxo_precise_4564)).xyzw;
    precise float4 fxo_shader_fxo_precise_4688 = asfloat(r0.xyzw) * asfloat(r1.xyzw);
    r0.xyzw = asuint((fxo_shader_fxo_precise_4688)).xyzw;
    if (asuint((float4(g_step, asfloat(g_numSteps), asfloat((g_check) ? 0xffffffffu : 0u), 0.0f).zzzz).x) != 0u) {
        r1.x = asuint((asfloat(r0.wwww))).x;
        r1.y = asuint(((0.5f).xxxx)).y;
        r1.xyzw = asuint((tex2D(g_sixthTextureSampler, asfloat(r1.xyxx).xy).xyzw)).xyzw;
        precise float4 fxo_shader_fxo_precise_5101 = asfloat(r0.xyzx) * asfloat(r1.xyzx);
        r0.xyz = asuint((fxo_shader_fxo_precise_5101)).xyz;
        r0.w = asuint((asfloat(r1.wwww))).w;
    }
    precise float4 fxo_shader_fxo_precise_5282 = asfloat(r0.xyzx) * float4(g_customParams[0].x, g_customParams[0].y, g_customParams[0].z, g_customParams[0].w).xxxx;
    r1.xyz = asuint((fxo_shader_fxo_precise_5282)).xyz;
    precise float4 fxo_shader_fxo_precise_5483 = mad(asfloat(r1.xyzx), v2.wwww, v2.xyzx);
    r1.xyz = asuint((fxo_shader_fxo_precise_5483)).xyz;
    precise float4 fxo_shader_fxo_precise_5609 = asfloat(r0.wwww) * asfloat(r1.xyzx);
    r0.xyz = asuint((fxo_shader_fxo_precise_5609)).xyz;
    o0.xyzw = (asfloat(r0.xyzw)).xyzw;
    output.sv_target0 = o0.xyzw;
    return output;
}

technique Main
{
    pass Main
    {
        RenderState = RenderState
        {
            BlendEnable = true;
            SrcBlend = ONE;
            DestBlend = INV_SRC_ALPHA;
            BlendOp = ADD;
            SrcBlendAlpha = ONE;
            DestBlendAlpha = ONE;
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
            ColorWriteMask1 = NONE;
            ColorWriteMask2 = NONE;
            ColorWriteMask3 = NONE;
            ColorWriteMask4 = NONE;
            MultisampleEnable = false;
            AlphaToCoverage = false;
        };
        VertexShader = compile vs_4_0 fxo_entry0();
        PixelShader = compile ps_4_0 fxo_entry1();
    }
}

