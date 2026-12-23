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
    uint4 r10 = 0u;
    uint4 r11 = 0u;

    v0.xyzw = input.position0;
    v1.xy = input.texcoord0;
    v2.x = input.texcoord4;
    v3.x = asfloat(input.sv_vertexid0);

    r0.xy = (asuint(float4(g_step, asfloat(g_numSteps), asfloat((g_check) ? 0xffffffffu : 0u), 0.0f).yyyy) + uint4(1u, 4294967295u, 0u, 0u)).xy;
    r0.x = asuint((float4(r0.xxxx))).x;
    precise float4 fxo_shader_fxo_precise_185 = float4(1.0f, 1.0f, 1.0f, 1.0f) / asfloat(r0.xxxx);
    r0.x = asuint((fxo_shader_fxo_precise_185)).x;
    r0.z = asuint((asfloat(uint4(v2.xxxx)))).z;
    r0.w = asuint((float4(r0.zzzz))).w;
    precise float4 fxo_shader_fxo_precise_399 = mad((-asfloat(r0.wwww)), asfloat(r0.xxxx), (1.0f).xxxx);
    r1.x = asuint((fxo_shader_fxo_precise_399)).x;
    precise float4 fxo_shader_fxo_precise_534 = asfloat(r1.xxxx) * asfloat(r1.xxxx);
    r1.y = asuint((fxo_shader_fxo_precise_534)).y;
    precise float4 fxo_shader_fxo_precise_650 = asfloat(r1.yyyy) * asfloat(r1.xxxx);
    r1.z = asuint((fxo_shader_fxo_precise_650)).z;
    precise float4 fxo_shader_fxo_precise_766 = asfloat(r0.xxxx) * asfloat(r0.wwww);
    r1.w = asuint((fxo_shader_fxo_precise_766)).w;
    precise float4 fxo_shader_fxo_precise_882 = asfloat(r0.wwww) + (-float4(g_customParams[4].x, g_customParams[4].y, g_customParams[4].z, g_customParams[4].w).xyxx);
    r2.xy = asuint((fxo_shader_fxo_precise_882)).xy;
    precise float4 fxo_shader_fxo_precise_1082 = asfloat(r2.xyxx) * asfloat(r2.xyxx);
    r2.xy = asuint((fxo_shader_fxo_precise_1082)).xy;
    precise float4 fxo_shader_fxo_precise_1202 = asfloat(r2.xyxx) * float4(-0.5f, -0.5f, 0.0f, 0.0f);
    r2.xy = asuint((fxo_shader_fxo_precise_1202)).xy;
    precise float4 fxo_shader_fxo_precise_1332 = asfloat(r2.xyxx) / float4(g_customParams[4].x, g_customParams[4].y, g_customParams[4].z, g_customParams[4].w).zzzz;
    r2.xy = asuint((fxo_shader_fxo_precise_1332)).xy;
    precise float4 fxo_shader_fxo_precise_1531 = asfloat(r2.xyxx) * float4(1.442695f, 1.442695f, 0.0f, 0.0f);
    r2.xy = asuint((fxo_shader_fxo_precise_1531)).xy;
    r2.xy = asuint((exp2(asfloat(r2.xyxx)))).xy;
    precise float4 fxo_shader_fxo_precise_1713 = asfloat(r1.wwww) * (3.0f).xxxx;
    r0.w = asuint((fxo_shader_fxo_precise_1713)).w;
    precise float4 fxo_shader_fxo_precise_1826 = asfloat(r1.yyyy) * asfloat(r0.wwww);
    r1.y = asuint((fxo_shader_fxo_precise_1826)).y;
    precise float4 fxo_shader_fxo_precise_1944 = asfloat(r1.wwww) * asfloat(r0.wwww);
    r0.w = asuint((fxo_shader_fxo_precise_1944)).w;
    precise float4 fxo_shader_fxo_precise_2062 = asfloat(r1.xxxx) * asfloat(r0.wwww);
    r0.w = asuint((fxo_shader_fxo_precise_2062)).w;
    precise float4 fxo_shader_fxo_precise_2180 = mad(float4(g_startTangent.x, g_startTangent.y, g_startTangent.z, g_startTangent.w).yzxy, float4(g_startTangent.x, g_startTangent.y, g_startTangent.z, g_startTangent.w).wwww, float4(g_startPos.x, g_startPos.y, g_startPos.z, g_startPos.w).yzxy);
    r3.xyz = asuint((fxo_shader_fxo_precise_2180)).xyz;
    precise float4 fxo_shader_fxo_precise_2509 = asfloat(r1.yyyy) * asfloat(r3.xyzx);
    r4.xyz = asuint((fxo_shader_fxo_precise_2509)).xyz;
    precise float4 fxo_shader_fxo_precise_2631 = mad(asfloat(r1.zzzz), float4(g_startPos.x, g_startPos.y, g_startPos.z, g_startPos.w).yzxy, asfloat(r4.xyzx));
    r1.xyz = asuint((fxo_shader_fxo_precise_2631)).xyz;
    precise float4 fxo_shader_fxo_precise_2826 = mad(float4(g_endTangent.x, g_endTangent.y, g_endTangent.z, g_endTangent.w).yzxy, float4(g_endTangent.x, g_endTangent.y, g_endTangent.z, g_endTangent.w).wwww, float4(g_endPos.x, g_endPos.y, g_endPos.z, g_endPos.w).yzxy);
    r4.xyz = asuint((fxo_shader_fxo_precise_2826)).xyz;
    precise float4 fxo_shader_fxo_precise_3131 = mad(asfloat(r0.wwww), asfloat(r4.xyzx), asfloat(r1.xyzx));
    r1.xyz = asuint((fxo_shader_fxo_precise_3131)).xyz;
    precise float4 fxo_shader_fxo_precise_3275 = asfloat(r1.wwww) * asfloat(r1.wwww);
    r0.w = asuint((fxo_shader_fxo_precise_3275)).w;
    precise float4 fxo_shader_fxo_precise_3393 = asfloat(r0.wwww) * asfloat(r1.wwww);
    r0.w = asuint((fxo_shader_fxo_precise_3393)).w;
    precise float4 fxo_shader_fxo_precise_3511 = mad(asfloat(r0.wwww), float4(g_endPos.x, g_endPos.y, g_endPos.z, g_endPos.w).yzxy, asfloat(r1.xyzx));
    r1.xyz = asuint((fxo_shader_fxo_precise_3511)).xyz;
    r5.xyzw = (r0.zzzz + uint4(4294967295u, 1u, 2u, 3u)).xyzw;
    r5.xyzw = asuint((float4(r5.xyzw))).xyzw;
    precise float4 fxo_shader_fxo_precise_3807 = asfloat(r0.xxxx) * asfloat(r5.xyzw);
    r6.xyzw = asuint((fxo_shader_fxo_precise_3807)).xyzw;
    precise float4 fxo_shader_fxo_precise_3931 = mad((-asfloat(r5.xyzw)), asfloat(r0.xxxx), float4(1.0f, 1.0f, 1.0f, 1.0f));
    r7.xyzw = asuint((fxo_shader_fxo_precise_3931)).xyzw;
    precise float4 fxo_shader_fxo_precise_4094 = asfloat(r5.xxxx) + (-float4(g_customParams[4].x, g_customParams[4].y, g_customParams[4].z, g_customParams[4].w).xxxy);
    r0.xw = asuint((fxo_shader_fxo_precise_4094)).xw;
    precise float4 fxo_shader_fxo_precise_4296 = asfloat(r0.xxxw) * asfloat(r0.xxxw);
    r0.xw = asuint((fxo_shader_fxo_precise_4296)).xw;
    precise float4 fxo_shader_fxo_precise_4416 = asfloat(r0.xxxw) * float4(-0.5f, 0.0f, 0.0f, -0.5f);
    r0.xw = asuint((fxo_shader_fxo_precise_4416)).xw;
    precise float4 fxo_shader_fxo_precise_4550 = asfloat(r0.xxxw) / float4(g_customParams[4].x, g_customParams[4].y, g_customParams[4].z, g_customParams[4].w).zzzz;
    r0.xw = asuint((fxo_shader_fxo_precise_4550)).xw;
    precise float4 fxo_shader_fxo_precise_4749 = asfloat(r0.xxxw) * float4(1.442695f, 0.0f, 0.0f, 1.442695f);
    r0.xw = asuint((fxo_shader_fxo_precise_4749)).xw;
    r0.xw = asuint((exp2(asfloat(r0.xxxw)))).xw;
    precise float4 fxo_shader_fxo_precise_4932 = asfloat(r6.xyzw) * float4(3.0f, 3.0f, 3.0f, 3.0f);
    r5.xyzw = asuint((fxo_shader_fxo_precise_4932)).xyzw;
    precise float4 fxo_shader_fxo_precise_5070 = asfloat(r6.xyzw) * asfloat(r5.xyzw);
    r8.xyzw = asuint((fxo_shader_fxo_precise_5070)).xyzw;
    precise float4 fxo_shader_fxo_precise_5194 = asfloat(r7.xyzw) * asfloat(r8.xyzw);
    r8.xyzw = asuint((fxo_shader_fxo_precise_5194)).xyzw;
    precise float4 fxo_shader_fxo_precise_5318 = asfloat(r7.xyzw) * asfloat(r7.xyzw);
    r9.xyzw = asuint((fxo_shader_fxo_precise_5318)).xyzw;
    precise float4 fxo_shader_fxo_precise_5442 = asfloat(r7.xyzw) * asfloat(r9.xyzw);
    r7.xyzw = asuint((fxo_shader_fxo_precise_5442)).xyzw;
    precise float4 fxo_shader_fxo_precise_5566 = asfloat(r5.xyzw) * asfloat(r9.xyzw);
    r5.xyzw = asuint((fxo_shader_fxo_precise_5566)).xyzw;
    precise float4 fxo_shader_fxo_precise_5690 = asfloat(r3.xyzx) * asfloat(r5.xxxx);
    r9.xyz = asuint((fxo_shader_fxo_precise_5690)).xyz;
    precise float4 fxo_shader_fxo_precise_5812 = mad(asfloat(r7.xxxx), float4(g_startPos.x, g_startPos.y, g_startPos.z, g_startPos.w).yzxy, asfloat(r9.xyzx));
    r9.xyz = asuint((fxo_shader_fxo_precise_5812)).xyz;
    precise float4 fxo_shader_fxo_precise_6007 = mad(asfloat(r8.xxxx), asfloat(r4.xyzx), asfloat(r9.xyzx));
    r9.xyz = asuint((fxo_shader_fxo_precise_6007)).xyz;
    precise float4 fxo_shader_fxo_precise_6151 = asfloat(r6.xyzw) * asfloat(r6.xyzw);
    r10.xyzw = asuint((fxo_shader_fxo_precise_6151)).xyzw;
    precise float4 fxo_shader_fxo_precise_6276 = asfloat(r6.xyzw) * asfloat(r10.xyzw);
    r6.xyzw = asuint((fxo_shader_fxo_precise_6276)).xyzw;
    precise float4 fxo_shader_fxo_precise_6401 = mad(asfloat(r6.xxxx), float4(g_endPos.x, g_endPos.y, g_endPos.z, g_endPos.w).yzxy, asfloat(r9.xyzx));
    r9.xyz = asuint((fxo_shader_fxo_precise_6401)).xyz;
    precise float4 fxo_shader_fxo_precise_6588 = asfloat(r1.xyzx) + (-asfloat(r9.xyzx));
    r9.xyz = asuint((fxo_shader_fxo_precise_6588)).xyz;
    precise float4 fxo_shader_fxo_precise_6713 = asfloat(r3.xyzx) * asfloat(r5.yyyy);
    r10.xyz = asuint((fxo_shader_fxo_precise_6713)).xyz;
    precise float4 fxo_shader_fxo_precise_6836 = mad(asfloat(r7.yyyy), float4(g_startPos.x, g_startPos.y, g_startPos.z, g_startPos.w).yzxy, asfloat(r10.xyzx));
    r10.xyz = asuint((fxo_shader_fxo_precise_6836)).xyz;
    precise float4 fxo_shader_fxo_precise_7033 = mad(asfloat(r8.yyyy), asfloat(r4.xyzx), asfloat(r10.xyzx));
    r10.xyz = asuint((fxo_shader_fxo_precise_7033)).xyz;
    precise float4 fxo_shader_fxo_precise_7179 = mad(asfloat(r6.yyyy), float4(g_endPos.x, g_endPos.y, g_endPos.z, g_endPos.w).yzxy, asfloat(r10.xyzx));
    r10.xyz = asuint((fxo_shader_fxo_precise_7179)).xyz;
    precise float4 fxo_shader_fxo_precise_7368 = (-asfloat(r1.xyzx)) + asfloat(r10.xyzx);
    r11.xyz = asuint((fxo_shader_fxo_precise_7368)).xyz;
    precise float4 fxo_shader_fxo_precise_7495 = asfloat(r1.zxyz) + asfloat(r10.zxyz);
    r1.xyz = asuint((fxo_shader_fxo_precise_7495)).xyz;
    precise float4 fxo_shader_fxo_precise_7618 = asfloat(r1.xyzx) * float4(0.5f, 0.5f, 0.5f, 0.0f);
    r1.xyz = asuint((fxo_shader_fxo_precise_7618)).xyz;
    precise float4 fxo_shader_fxo_precise_7754 = mad(asfloat(r11.xyzx), float4(2.0f, 2.0f, 2.0f, 0.0f), (-asfloat(r9.xyzx)));
    r9.xyz = asuint((fxo_shader_fxo_precise_7754)).xyz;
    precise float4 fxo_shader_fxo_precise_7916 = asfloat(r3.xyxz) * asfloat(r5.wwww);
    r5.xyw = asuint((fxo_shader_fxo_precise_7916)).xyw;
    precise float4 fxo_shader_fxo_precise_8038 = asfloat(r3.xyzx) * asfloat(r5.zzzz);
    r3.xyz = asuint((fxo_shader_fxo_precise_8038)).xyz;
    precise float4 fxo_shader_fxo_precise_8160 = mad(asfloat(r7.zzzz), float4(g_startPos.x, g_startPos.y, g_startPos.z, g_startPos.w).yzxy, asfloat(r3.xyzx));
    r3.xyz = asuint((fxo_shader_fxo_precise_8160)).xyz;
    precise float4 fxo_shader_fxo_precise_8355 = mad(asfloat(r7.wwww), float4(g_startPos.x, g_startPos.y, g_startPos.z, g_startPos.w).yzxy, asfloat(r5.xywx));
    r5.xyz = asuint((fxo_shader_fxo_precise_8355)).xyz;
    precise float4 fxo_shader_fxo_precise_8550 = mad(asfloat(r8.wwww), asfloat(r4.xyzx), asfloat(r5.xyzx));
    r5.xyz = asuint((fxo_shader_fxo_precise_8550)).xyz;
    precise float4 fxo_shader_fxo_precise_8694 = mad(asfloat(r8.zzzz), asfloat(r4.xyzx), asfloat(r3.xyzx));
    r3.xyz = asuint((fxo_shader_fxo_precise_8694)).xyz;
    precise float4 fxo_shader_fxo_precise_8838 = mad(asfloat(r6.zzzz), float4(g_endPos.x, g_endPos.y, g_endPos.z, g_endPos.w).yzxy, asfloat(r3.xyzx));
    r3.xyz = asuint((fxo_shader_fxo_precise_8838)).xyz;
    precise float4 fxo_shader_fxo_precise_9025 = mad(asfloat(r6.wwww), float4(g_endPos.x, g_endPos.y, g_endPos.z, g_endPos.w).yzxy, asfloat(r5.xyzx));
    r4.xyz = asuint((fxo_shader_fxo_precise_9025)).xyz;
    precise float4 fxo_shader_fxo_precise_9212 = (-asfloat(r3.xyzx)) + asfloat(r4.xyzx);
    r4.xyz = asuint((fxo_shader_fxo_precise_9212)).xyz;
    precise float4 fxo_shader_fxo_precise_9337 = (-asfloat(r10.xyzx)) + asfloat(r3.xyzx);
    r5.xyz = asuint((fxo_shader_fxo_precise_9337)).xyz;
    precise float4 fxo_shader_fxo_precise_9463 = asfloat(r3.zxyz) + asfloat(r10.zxyz);
    r3.xyz = asuint((fxo_shader_fxo_precise_9463)).xyz;
    precise float4 fxo_shader_fxo_precise_9586 = asfloat(r4.xyzx) + asfloat(r5.xyzx);
    r4.xyz = asuint((fxo_shader_fxo_precise_9586)).xyz;
    precise float4 fxo_shader_fxo_precise_9708 = asfloat(r5.xyzx) + asfloat(r11.xyzx);
    r5.xyz = asuint((fxo_shader_fxo_precise_9708)).xyz;
    precise float4 fxo_shader_fxo_precise_9831 = (-asfloat(r4.xyzx)) + asfloat(r9.xyzx);
    r6.xyz = asuint((fxo_shader_fxo_precise_9831)).xyz;
    r0.y = asuint((asfloat((asint(asfloat(r0.yyyy)) == asint(asfloat(r0.zzzz))) ? 0xffffffffu : 0u))).y;
    r0.y = (r0.yyyy & (1065353216u).xxxx).y;
    precise float4 fxo_shader_fxo_precise_10106 = mad(asfloat(r0.yyyy), asfloat(r6.xyzx), asfloat(r4.xyzx));
    r6.xyz = asuint((fxo_shader_fxo_precise_10106)).xyz;
    precise float4 fxo_shader_fxo_precise_10252 = asfloat(r4.xyzx) + (-asfloat(r5.xyzx));
    r4.xyz = asuint((fxo_shader_fxo_precise_10252)).xyz;
    r2.zw = asuint((asuint(asfloat(r0.zzzz)) != 0u ? float4(0.0f, 0.0f, 0.0f, -1.0f) : float4(0.0f, 0.0f, 1.0f, 1.0f))).zw;
    o3.x = (asfloat(r0.zzzz)).x;
    precise float4 fxo_shader_fxo_precise_10535 = mad(asfloat(r2.zzzz), asfloat(r4.xyzx), asfloat(r5.xyzx));
    r4.xyz = asuint((fxo_shader_fxo_precise_10535)).xyz;
    r0.yz = asuint((asfloat((asint(v3.xxxx) == asint(float4(0.0f, asfloat(1u), asfloat(2u), 0.0f))) ? 0xffffffffu : 0u))).yz;
    r0.y = asuint((asfloat(asuint(asfloat(r0.zzzz)) | asuint(asfloat(r0.yyyy))))).y;
    r4.xyz = asuint((asuint(asfloat(r0.yyyy)) != 0u ? asfloat(r6.xyzx) : asfloat(r4.xyzx))).xyz;
    r0.z = asuint((dot(asfloat(r4.xyzx).xyz, asfloat(r4.xyzx).xyz).xxxx)).z;
    r0.z = asuint((rsqrt(asfloat(r0.zzzz)))).z;
    precise float4 fxo_shader_fxo_precise_11100 = asfloat(r0.zzzz) * asfloat(r4.xyzx);
    r4.xyz = asuint((fxo_shader_fxo_precise_11100)).xyz;
    precise float4 fxo_shader_fxo_precise_11224 = mad(asfloat(r3.xyzx), float4(0.5f, 0.5f, 0.5f, 0.0f), (-asfloat(r1.xyzx)));
    r5.xyz = asuint((fxo_shader_fxo_precise_11224)).xyz;
    precise float4 fxo_shader_fxo_precise_11387 = mad(asfloat(r2.zzzz), asfloat(r5.xyzx), asfloat(r1.xyzx));
    r1.xyz = asuint((fxo_shader_fxo_precise_11387)).xyz;
    precise float4 fxo_shader_fxo_precise_11533 = asfloat(r2.wwww) * v0.xxxx;
    r5.x = asuint((fxo_shader_fxo_precise_11533)).x;
    precise float4 fxo_shader_fxo_precise_11644 = asfloat(r3.xyzx) * float4(0.5f, 0.5f, 0.5f, 0.0f);
    r3.xyz = asuint((fxo_shader_fxo_precise_11644)).xyz;
    r1.xyz = asuint((asuint(asfloat(r0.yyyy)) != 0u ? asfloat(r3.xyzx) : asfloat(r1.xyzx))).xyz;
    precise float4 fxo_shader_fxo_precise_11879 = (-asfloat(r1.xyzx)) + float4(g_cameraPos.x, g_cameraPos.y, g_cameraPos.z, g_cameraPos.w).xyzx;
    r3.xyz = asuint((fxo_shader_fxo_precise_11879)).xyz;
    r0.z = asuint((dot(asfloat(r3.xyzx).xyz, asfloat(r3.xyzx).xyz).xxxx)).z;
    r0.z = asuint((rsqrt(asfloat(r0.zzzz)))).z;
    precise float4 fxo_shader_fxo_precise_12186 = asfloat(r0.zzzz) * asfloat(r3.xyzx);
    r3.xyz = asuint((fxo_shader_fxo_precise_12186)).xyz;
    precise float4 fxo_shader_fxo_precise_12310 = asfloat(r4.xyzx) * asfloat(r3.zxyz);
    r6.xyz = asuint((fxo_shader_fxo_precise_12310)).xyz;
    precise float4 fxo_shader_fxo_precise_12434 = mad(asfloat(r3.yzxy), asfloat(r4.yzxy), (-asfloat(r6.xyzx)));
    r4.xyz = asuint((fxo_shader_fxo_precise_12434)).xyz;
    r0.z = asuint((dot(asfloat(r4.xyzx).xyz, asfloat(r4.xyzx).xyz).xxxx)).z;
    r0.z = asuint((rsqrt(asfloat(r0.zzzz)))).z;
    precise float4 fxo_shader_fxo_precise_12708 = asfloat(r0.zzzz) * asfloat(r4.xyzx);
    r4.xyz = asuint((fxo_shader_fxo_precise_12708)).xyz;
    precise float4 fxo_shader_fxo_precise_12832 = asfloat(r3.yzxy) * asfloat(r4.zxyz);
    r6.xyz = asuint((fxo_shader_fxo_precise_12832)).xyz;
    precise float4 fxo_shader_fxo_precise_12956 = mad(asfloat(r4.yzxy), asfloat(r3.zxyz), (-asfloat(r6.xyzx)));
    r6.xyz = asuint((fxo_shader_fxo_precise_12956)).xyz;
    precise float4 fxo_shader_fxo_precise_13105 = asfloat(r4.xyzx) * float4(g_customParams[0].x, g_customParams[0].y, g_customParams[0].z, g_customParams[0].w).zzzz;
    r4.xyz = asuint((fxo_shader_fxo_precise_13105)).xyz;
    precise float4 fxo_shader_fxo_precise_13308 = asfloat(r3.xyzx) * float4(g_customParams[0].x, g_customParams[0].y, g_customParams[0].z, g_customParams[0].w).zzzz;
    r3.xyz = asuint((fxo_shader_fxo_precise_13308)).xyz;
    precise float4 fxo_shader_fxo_precise_13511 = asfloat(r6.xyzx) * float4(g_customParams[0].x, g_customParams[0].y, g_customParams[0].z, g_customParams[0].w).zzzz;
    r6.xyz = asuint((fxo_shader_fxo_precise_13511)).xyz;
    precise float4 fxo_shader_fxo_precise_13714 = asfloat(r4.xyzx) * v0.yyyy;
    r7.xyz = asuint((fxo_shader_fxo_precise_13714)).xyz;
    precise float4 fxo_shader_fxo_precise_13829 = float4(g_customParams[4].x, g_customParams[4].y, g_customParams[4].z, g_customParams[4].w).zzzz * (6.283185f).xxxx;
    r0.z = asuint((fxo_shader_fxo_precise_13829)).z;
    r0.z = asuint((rsqrt(asfloat(r0.zzzz)))).z;
    precise float4 fxo_shader_fxo_precise_14071 = asfloat(r0.zzzz) * float4(g_customParams[5].x, g_customParams[5].y, g_customParams[5].z, g_customParams[5].w).xxxy;
    r2.zw = asuint((fxo_shader_fxo_precise_14071)).zw;
    precise float4 fxo_shader_fxo_precise_14272 = asfloat(r0.xxwx) * asfloat(r2.zzwz);
    r0.xz = asuint((fxo_shader_fxo_precise_14272)).xz;
    precise float4 fxo_shader_fxo_precise_14394 = asfloat(r2.xyxx) * asfloat(r2.zwzz);
    r2.xy = asuint((fxo_shader_fxo_precise_14394)).xy;
    precise float4 fxo_shader_fxo_precise_14516 = asfloat(r2.yyyy) + asfloat(r2.xxxx);
    r2.y = asuint((fxo_shader_fxo_precise_14516)).y;
    precise float4 fxo_shader_fxo_precise_14636 = asfloat(r0.zzzz) + asfloat(r0.xxxx);
    r5.y = asuint((fxo_shader_fxo_precise_14636)).y;
    r2.x = asuint((v0.xxxx)).x;
    r0.xy = asuint((asuint(asfloat(r0.yyyy)) != 0u ? asfloat(r2.xyxx) : asfloat(r5.xyxx))).xy;
    precise float4 fxo_shader_fxo_precise_14883 = mad(asfloat(r0.xxxx), asfloat(r6.xxyz), asfloat(r7.xxyz));
    r0.xzw = asuint((fxo_shader_fxo_precise_14883)).xzw;
    r4.x = asuint((asfloat(r6.yyyy))).x;
    precise float4 fxo_shader_fxo_precise_15070 = mad(v0.zzzz, asfloat(r3.xxyz), asfloat(r0.xxzw));
    r0.xzw = asuint((fxo_shader_fxo_precise_15070)).xzw;
    r4.z = asuint((asfloat(r3.yyyy))).z;
    precise float4 fxo_shader_fxo_precise_15248 = asfloat(r1.xxyz) + asfloat(r0.xxzw);
    r0.xzw = asuint((fxo_shader_fxo_precise_15248)).xzw;
    precise float4 fxo_shader_fxo_precise_15372 = asfloat(r0.zzzz) * float4(g_viewMat[1][0], g_viewMat[1][1], g_viewMat[1][2], g_viewMat[1][3]).xyzw;
    r1.xyzw = asuint((fxo_shader_fxo_precise_15372)).xyzw;
    precise float4 fxo_shader_fxo_precise_15561 = mad(asfloat(r0.xxxx), float4(g_viewMat[0][0], g_viewMat[0][1], g_viewMat[0][2], g_viewMat[0][3]).xyzw, asfloat(r1.xyzw));
    r1.xyzw = asuint((fxo_shader_fxo_precise_15561)).xyzw;
    precise float4 fxo_shader_fxo_precise_15772 = mad(asfloat(r0.wwww), float4(g_viewMat[2][0], g_viewMat[2][1], g_viewMat[2][2], g_viewMat[2][3]).xyzw, asfloat(r1.xyzw));
    r1.xyzw = asuint((fxo_shader_fxo_precise_15772)).xyzw;
    precise float4 fxo_shader_fxo_precise_15983 = asfloat(r1.xyzw) + float4(g_viewMat[3][0], g_viewMat[3][1], g_viewMat[3][2], g_viewMat[3][3]).xyzw;
    r1.xyzw = asuint((fxo_shader_fxo_precise_15983)).xyzw;
    r4.w = asuint(((0.0f).xxxx)).w;
    precise float4 fxo_shader_fxo_precise_16208 = mad(asfloat(r4.xyzw), asfloat(r0.yyyy), asfloat(r1.xyzw));
    r0.xyzw = asuint((fxo_shader_fxo_precise_16208)).xyzw;
    precise float4 fxo_shader_fxo_precise_16356 = asfloat(r0.yyyy) * float4(g_projMat[1][0], g_projMat[1][1], g_projMat[1][2], g_projMat[1][3]).xyzw;
    r1.xyzw = asuint((fxo_shader_fxo_precise_16356)).xyzw;
    precise float4 fxo_shader_fxo_precise_16545 = mad(asfloat(r0.xxxx), float4(g_projMat[0][0], g_projMat[0][1], g_projMat[0][2], g_projMat[0][3]).xyzw, asfloat(r1.xyzw));
    r1.xyzw = asuint((fxo_shader_fxo_precise_16545)).xyzw;
    precise float4 fxo_shader_fxo_precise_16756 = mad(asfloat(r0.zzzz), float4(g_projMat[2][0], g_projMat[2][1], g_projMat[2][2], g_projMat[2][3]).xyzw, asfloat(r1.xyzw));
    r1.xyzw = asuint((fxo_shader_fxo_precise_16756)).xyzw;
    precise float4 fxo_shader_fxo_precise_16967 = mad(asfloat(r0.wwww), float4(g_projMat[3][0], g_projMat[3][1], g_projMat[3][2], g_projMat[3][3]).xyzw, asfloat(r1.xyzw));
    r0.xyzw = asuint((fxo_shader_fxo_precise_16967)).xyzw;
    o0.xyzw = (asfloat(r0.xyzw)).xyzw;
    o1.z = (asfloat(r0.wwww)).z;
    o1.xy = (v1.xyxx).xy;
    precise float4 fxo_shader_fxo_precise_17276 = asfloat(r0.xzxz) + (-float4(g_fogParams.m_innerBB.x, g_fogParams.m_innerBB.y, g_fogParams.m_innerBB.z, g_fogParams.m_innerBB.w).xyzw);
    r1.xyzw = asuint((fxo_shader_fxo_precise_17276)).xyzw;
    precise float4 fxo_shader_fxo_precise_17500 = saturate(asfloat(r1.xyzw) * float4(g_fogParams.m_outerBB.x, g_fogParams.m_outerBB.y, g_fogParams.m_outerBB.z, g_fogParams.m_outerBB.w).xyzw);
    r1.xyzw = asuint((fxo_shader_fxo_precise_17500)).xyzw;
    r1.xy = asuint((max(asfloat(r1.ywyy), asfloat(r1.xzxx)))).xy;
    r0.w = asuint((max(asfloat(r1.yyyy), asfloat(r1.xxxx)))).w;
    precise float4 fxo_shader_fxo_precise_17861 = mad((-asfloat(r0.yyyy)), (0.001f).xxxx, float4(g_fogParams.m_scatterStartEnabled.x, g_fogParams.m_scatterStartEnabled.y, g_fogParams.m_scatterStartEnabled.z, g_fogParams.m_scatterStartEnabled.w).zzzz);
    r1.x = asuint((fxo_shader_fxo_precise_17861)).x;
    precise float4 fxo_shader_fxo_precise_18144 = asfloat(r0.xyzx) + (-float4(g_cameraPos.x, g_cameraPos.y, g_cameraPos.z, g_cameraPos.w).xyzx);
    r0.xyz = asuint((fxo_shader_fxo_precise_18144)).xyz;
    precise float4 fxo_shader_fxo_precise_18326 = saturate(asfloat(r1.xxxx) * float4(g_fogParams.m_scatterStartEnabled.x, g_fogParams.m_scatterStartEnabled.y, g_fogParams.m_scatterStartEnabled.z, g_fogParams.m_scatterStartEnabled.w).wwww);
    r1.x = asuint((fxo_shader_fxo_precise_18326)).x;
    precise float4 fxo_shader_fxo_precise_18599 = asfloat(r0.wwww) * asfloat(r1.xxxx);
    r0.w = asuint((fxo_shader_fxo_precise_18599)).w;
    r1.x = asuint((asfloat((float4(0.0f, 0.0f, 0.0f, 0.0f) != float4(g_fogParams.m_colorEdgeFog.x, g_fogParams.m_colorEdgeFog.y, g_fogParams.m_colorEdgeFog.z, g_fogParams.m_colorEdgeFog.w).wwww) ? 0xffffffffu : 0u))).x;
    r0.w = (r0.wwww & r1.xxxx).w;
    r1.x = asuint((asfloat(((0.001f).xxxx < abs(asfloat(r0.yyyy))) ? 0xffffffffu : 0u))).x;
    r1.x = asuint((asuint(asfloat(r1.xxxx)) != 0u ? asfloat(r0.yyyy) : (0.001f).xxxx)).x;
    r0.x = asuint((dot(asfloat(r0.xyzx).xyz, asfloat(r0.xyzx).xyz).xxxx)).x;
    precise float4 fxo_shader_fxo_precise_19228 = asfloat(r1.xxxx) * float4(g_fogParams.m_densityHeightFalloffDistance.x, g_fogParams.m_densityHeightFalloffDistance.y, g_fogParams.m_densityHeightFalloffDistance.z, g_fogParams.m_densityHeightFalloffDistance.w).yyyy;
    r0.y = asuint((fxo_shader_fxo_precise_19228)).y;
    r0.z = asuint((exp2((-asfloat(r0.yyyy))))).z;
    precise float4 fxo_shader_fxo_precise_19577 = (-asfloat(r0.zzzz)) + (1.0f).xxxx;
    r0.z = asuint((fxo_shader_fxo_precise_19577)).z;
    precise float4 fxo_shader_fxo_precise_19695 = asfloat(r0.zzzz) * float4(g_fogParamsView.x, g_fogParamsView.y, g_fogParamsView.z, g_fogParamsView.w).xxxx;
    r0.z = asuint((fxo_shader_fxo_precise_19695)).z;
    precise float4 fxo_shader_fxo_precise_19886 = asfloat(r0.zzzz) / asfloat(r0.yyyy);
    r0.y = asuint((fxo_shader_fxo_precise_19886)).y;
    r0.z = asuint((rsqrt(asfloat(r0.xxxx)))).z;
    precise float4 fxo_shader_fxo_precise_20054 = mad(asfloat(r0.xxxx), asfloat(r0.zzzz), (-float4(g_fogParams.m_densityHeightFalloffDistance.x, g_fogParams.m_densityHeightFalloffDistance.y, g_fogParams.m_densityHeightFalloffDistance.z, g_fogParams.m_densityHeightFalloffDistance.w).zzzz));
    r0.x = asuint((fxo_shader_fxo_precise_20054)).x;
    r0.x = asuint((max(asfloat(r0.xxxx), (0.0f).xxxx))).x;
    precise float4 fxo_shader_fxo_precise_20437 = asfloat(r0.xxxx) * asfloat(r0.yyyy);
    r0.x = asuint((fxo_shader_fxo_precise_20437)).x;
    r0.x = asuint((exp2((-asfloat(r0.xxxx))))).x;
    r0.x = asuint((min(asfloat(r0.xxxx), (1.0f).xxxx))).x;
    precise float4 fxo_shader_fxo_precise_20666 = (-asfloat(r0.xxxx)) + (1.0f).xxxx;
    r0.x = asuint((fxo_shader_fxo_precise_20666)).x;
    precise float4 fxo_shader_fxo_precise_20784 = (-asfloat(r0.xxxx)) + (1.0f).xxxx;
    r0.y = asuint((fxo_shader_fxo_precise_20784)).y;
    precise float4 fxo_shader_fxo_precise_20902 = mad(asfloat(r0.wwww), asfloat(r0.yyyy), asfloat(r0.xxxx));
    r0.x = asuint((fxo_shader_fxo_precise_20902)).x;
    precise float4 fxo_shader_fxo_precise_21044 = asfloat(r0.xxxx) * float4(g_fogParams.m_colorEdgeFog.x, g_fogParams.m_colorEdgeFog.y, g_fogParams.m_colorEdgeFog.z, g_fogParams.m_colorEdgeFog.w).xxyz;
    r0.yzw = asuint((fxo_shader_fxo_precise_21044)).yzw;
    precise float4 fxo_shader_fxo_precise_21283 = mad((-asfloat(r0.xxxx)), float4(g_fogParams.m_scatterStartEnabled.x, g_fogParams.m_scatterStartEnabled.y, g_fogParams.m_scatterStartEnabled.z, g_fogParams.m_scatterStartEnabled.w).yyyy, (1.0f).xxxx);
    r1.w = asuint((fxo_shader_fxo_precise_21283)).w;
    precise float4 fxo_shader_fxo_precise_21566 = asfloat(r0.yzwy) * float4(g_fogParams.m_scatterStartEnabled.x, g_fogParams.m_scatterStartEnabled.y, g_fogParams.m_scatterStartEnabled.z, g_fogParams.m_scatterStartEnabled.w).yyyy;
    r1.xyz = asuint((fxo_shader_fxo_precise_21566)).xyz;
    precise float4 fxo_shader_fxo_precise_21833 = mad(asfloat(r1.xyzx), float4(g_localFogForwardParams.x, g_localFogForwardParams.y, g_localFogForwardParams.z, g_localFogForwardParams.w).wwww, float4(g_localFogForwardParams.x, g_localFogForwardParams.y, g_localFogForwardParams.z, g_localFogForwardParams.w).xyzx);
    r0.xyz = asuint((fxo_shader_fxo_precise_21833)).xyz;
    precise float4 fxo_shader_fxo_precise_22185 = asfloat(r1.wwww) * float4(g_localFogForwardParams.x, g_localFogForwardParams.y, g_localFogForwardParams.z, g_localFogForwardParams.w).wwww;
    r0.w = asuint((fxo_shader_fxo_precise_22185)).w;
    r2.x = asuint((asfloat((float4(0.0f, 0.0f, 0.0f, 0.0f) != float4(g_localFogForwardEnable.x, g_localFogForwardEnable.y, g_localFogForwardEnable.z, g_localFogForwardEnable.w).xxxx) ? 0xffffffffu : 0u))).x;
    o2.xyzw = (asuint(asfloat(r2.xxxx)) != 0u ? asfloat(r0.xyzw) : asfloat(r1.xyzw)).xyzw;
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
    precise float4 fxo_shader_fxo_precise_3567 = asfloat(r1.xyzw) * asfloat(r2.xyzw);
    r1.xyzw = asuint((fxo_shader_fxo_precise_3567)).xyzw;
    precise float4 fxo_shader_fxo_precise_3691 = asfloat(r0.xyzw) * asfloat(r1.xyzw);
    r0.xyzw = asuint((fxo_shader_fxo_precise_3691)).xyzw;
    if (asuint((float4(g_step, asfloat(g_numSteps), asfloat((g_check) ? 0xffffffffu : 0u), 0.0f).zzzz).x) != 0u) {
        r1.x = asuint((asfloat(r0.wwww))).x;
        r1.y = asuint(((0.5f).xxxx)).y;
        r1.xyzw = asuint((tex2D(g_sixthTextureSampler, asfloat(r1.xyxx).xy).xyzw)).xyzw;
        precise float4 fxo_shader_fxo_precise_4104 = asfloat(r0.xyzx) * asfloat(r1.xyzx);
        r0.xyz = asuint((fxo_shader_fxo_precise_4104)).xyz;
        r0.w = asuint((asfloat(r1.wwww))).w;
    }
    precise float4 fxo_shader_fxo_precise_4285 = asfloat(r0.xyzx) * float4(g_customParams[6].x, g_customParams[6].y, g_customParams[6].z, g_customParams[6].w).xxxx;
    r1.xyz = asuint((fxo_shader_fxo_precise_4285)).xyz;
    precise float4 fxo_shader_fxo_precise_4486 = mad(asfloat(r1.xyzx), v2.wwww, v2.xyzx);
    r1.xyz = asuint((fxo_shader_fxo_precise_4486)).xyz;
    precise float4 fxo_shader_fxo_precise_4612 = asfloat(r0.wwww) * asfloat(r1.xyzx);
    r0.xyz = asuint((fxo_shader_fxo_precise_4612)).xyz;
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

