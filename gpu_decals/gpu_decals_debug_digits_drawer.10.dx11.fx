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
float4 g_gpuDebugMousePosition;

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
struct fxo_structured_element_32 { uint words[8]; };
StructuredBuffer<fxo_structured_element_32> g_gpuDebugNumbersReadonly;
RWStructuredBuffer g_gpuDebugNumbers;
RWBuffer g_gpuDebugNumbersIndirectArgs;

struct VS_OUTPUT
{
    float4 sv_position0 : SV_Position0;
    float2 texcoord0 : TEXCOORD0;
    uint4 texcoord1 : TEXCOORD1;
};

struct PS_OUTPUT
{
    float4 sv_target0 : SV_Target0;
};

struct VS_INPUT
{
    uint sv_vertexid0 : SV_VertexID0;
};

VS_OUTPUT fxo_entry0(VS_INPUT input)
{
    VS_OUTPUT output;
    float4 v0 = 0;
    float4 o0 = 0;
    float4 o1 = 0;
    float4 o2 = 0;
    uint4 r0 = 0u;
    uint4 r1 = 0u;
    uint4 r2 = 0u;
    uint4 r3 = 0u;
    static const float4 fxo_icb_0[6] =
    {
        asfloat(uint4(3212836864u, 1065353216u, 0u, 0u)),
        asfloat(uint4(1065353216u, 1065353216u, 0u, 0u)),
        asfloat(uint4(3212836864u, 3212836864u, 0u, 0u)),
        asfloat(uint4(3212836864u, 3212836864u, 0u, 0u)),
        asfloat(uint4(1065353216u, 1065353216u, 0u, 0u)),
        asfloat(uint4(1065353216u, 3212836864u, 0u, 0u))
    };

    v0.x = asfloat(input.sv_vertexid0);

    const uint4 fxo_shader_fxo_dividend_53 = asuint(v0.xxxx);
    const uint4 fxo_shader_fxo_divisor_53 = asuint((asfloat(6u)).xxxx);
    const uint4 fxo_shader_fxo_safe_divisor_53 = max(fxo_shader_fxo_divisor_53, 1u);
    r0.x = (fxo_shader_fxo_divisor_53 == 0u ? 0xffffffffu : fxo_shader_fxo_dividend_53 / fxo_shader_fxo_safe_divisor_53).x;
    r1.x = (fxo_shader_fxo_divisor_53 == 0u ? 0xffffffffu : fxo_shader_fxo_dividend_53 % fxo_shader_fxo_safe_divisor_53).x;
    r2.xyzw = asuint((asfloat(uint4(g_gpuDebugNumbersReadonly[asuint(asfloat(r0.xxxx)).x].words[(asuint((asfloat(16u)).xxxx).x >> 2u) + 0u], g_gpuDebugNumbersReadonly[asuint(asfloat(r0.xxxx)).x].words[(asuint((asfloat(16u)).xxxx).x >> 2u) + 1u], g_gpuDebugNumbersReadonly[asuint(asfloat(r0.xxxx)).x].words[(asuint((asfloat(16u)).xxxx).x >> 2u) + 2u], g_gpuDebugNumbersReadonly[asuint(asfloat(r0.xxxx)).x].words[(asuint((asfloat(16u)).xxxx).x >> 2u) + 3u])))).xyzw;
    r0.y = asuint((float4(r2.xxxx))).y;
    r0.y = asuint((log2(asfloat(r0.yyyy)))).y;
    precise float4 fxo_shader_fxo_precise_875 = mad(asfloat(r0.yyyy), (0.30103f).xxxx, (1.0f).xxxx);
    r0.y = asuint((fxo_shader_fxo_precise_875)).y;
    r0.y = asuint((floor(asfloat(r0.yyyy)))).y;
    r3.xyzw = asuint((asfloat(uint4(g_gpuDebugNumbersReadonly[asuint(asfloat(r0.xxxx)).x].words[(asuint((0.0f).xxxx).x >> 2u) + 0u], g_gpuDebugNumbersReadonly[asuint(asfloat(r0.xxxx)).x].words[(asuint((0.0f).xxxx).x >> 2u) + 1u], g_gpuDebugNumbersReadonly[asuint(asfloat(r0.xxxx)).x].words[(asuint((0.0f).xxxx).x >> 2u) + 2u], g_gpuDebugNumbersReadonly[asuint(asfloat(r0.xxxx)).x].words[(asuint((0.0f).xxxx).x >> 2u) + 3u])))).xyzw;
    precise float4 fxo_shader_fxo_precise_1478 = mad(fxo_icb_0[asuint((asfloat(r1.xxxx)).x)].xxyx, float4(0.5f, 0.0f, 0.5f, 0.0f), float4(0.5f, 0.0f, 0.5f, 0.0f));
    r0.xz = asuint((fxo_shader_fxo_precise_1478)).xz;
    precise float4 fxo_shader_fxo_precise_1671 = asfloat(r3.wwww) * float4(0.65f, 0.45f, 0.25f, 0.0f);
    r1.xyz = asuint((fxo_shader_fxo_precise_1671)).xyz;
    precise float4 fxo_shader_fxo_precise_1807 = asfloat(r0.yyyy) * asfloat(r1.xxxx);
    r0.y = asuint((fxo_shader_fxo_precise_1807)).y;
    r0.y = asuint((max(asfloat(r1.xxxx), asfloat(r0.yyyy)))).y;
    r1.xw = asuint((asfloat((asint(asfloat(r2.yyyy)) == asint(float4(asfloat(1u), 0.0f, 0.0f, asfloat(3u)))) ? 0xffffffffu : 0u))).xw;
    o2.xyzw = (asfloat(r2.xywz)).xyzw;
    r0.y = asuint((asuint(asfloat(r1.xxxx)) != 0u ? asfloat(r1.yyyy) : asfloat(r0.yyyy))).y;
    r1.x = asuint((asuint(asfloat(r1.wwww)) != 0u ? asfloat(r1.zzzz) : asfloat(r0.yyyy))).x;
    r1.y = asuint((asfloat(r3.wwww))).y;
    precise float4 fxo_shader_fxo_precise_2376 = asfloat(r0.xzxx) * asfloat(r1.xyxx);
    r1.xy = asuint((fxo_shader_fxo_precise_2376)).xy;
    o1.xy = (asfloat(r0.xzxx)).xy;
    r1.z = asuint(((0.0f).xxxx)).z;
    precise float4 fxo_shader_fxo_precise_2567 = asfloat(r3.yyyy) * float4(g_viewMat[1][0], g_viewMat[1][1], g_viewMat[1][2], g_viewMat[1][3]).xyzx;
    r0.xyz = asuint((fxo_shader_fxo_precise_2567)).xyz;
    precise float4 fxo_shader_fxo_precise_2752 = mad(asfloat(r3.xxxx), float4(g_viewMat[0][0], g_viewMat[0][1], g_viewMat[0][2], g_viewMat[0][3]).xyzx, asfloat(r0.xyzx));
    r0.xyz = asuint((fxo_shader_fxo_precise_2752)).xyz;
    precise float4 fxo_shader_fxo_precise_2959 = mad(asfloat(r3.zzzz), float4(g_viewMat[2][0], g_viewMat[2][1], g_viewMat[2][2], g_viewMat[2][3]).xyzx, asfloat(r0.xyzx));
    r0.xyz = asuint((fxo_shader_fxo_precise_2959)).xyz;
    precise float4 fxo_shader_fxo_precise_3166 = asfloat(r0.xyzx) + float4(g_viewMat[3][0], g_viewMat[3][1], g_viewMat[3][2], g_viewMat[3][3]).xyzx;
    r0.xyz = asuint((fxo_shader_fxo_precise_3166)).xyz;
    precise float4 fxo_shader_fxo_precise_3351 = asfloat(r1.xyzx) + asfloat(r0.xyzx);
    r0.xyz = asuint((fxo_shader_fxo_precise_3351)).xyz;
    precise float4 fxo_shader_fxo_precise_3473 = asfloat(r0.yyyy) * float4(g_jitteredProjMat[1][0], g_jitteredProjMat[1][1], g_jitteredProjMat[1][2], g_jitteredProjMat[1][3]).xyzw;
    r1.xyzw = asuint((fxo_shader_fxo_precise_3473)).xyzw;
    precise float4 fxo_shader_fxo_precise_3692 = mad(asfloat(r0.xxxx), float4(g_jitteredProjMat[0][0], g_jitteredProjMat[0][1], g_jitteredProjMat[0][2], g_jitteredProjMat[0][3]).xyzw, asfloat(r1.xyzw));
    r1.xyzw = asuint((fxo_shader_fxo_precise_3692)).xyzw;
    precise float4 fxo_shader_fxo_precise_3933 = mad(asfloat(r0.zzzz), float4(g_jitteredProjMat[2][0], g_jitteredProjMat[2][1], g_jitteredProjMat[2][2], g_jitteredProjMat[2][3]).xyzw, asfloat(r1.xyzw));
    r0.xyzw = asuint((fxo_shader_fxo_precise_3933)).xyzw;
    precise float4 fxo_shader_fxo_precise_4174 = asfloat(r0.xyzw) + float4(g_jitteredProjMat[3][0], g_jitteredProjMat[3][1], g_jitteredProjMat[3][2], g_jitteredProjMat[3][3]).xyzw;
    o0.xyzw = (fxo_shader_fxo_precise_4174).xyzw;
    output.sv_position0 = o0.xyzw;
    output.texcoord0 = o1.xy;
    output.texcoord1 = asuint(o2.xyzw);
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
    uint4 r2 = 0u;
    uint4 r3 = 0u;
    uint4 r4 = 0u;
    static const float4 fxo_icb_1[10] =
    {
        asfloat(uint4(31599u, 0u, 0u, 0u)),
        asfloat(uint4(9362u, 0u, 0u, 0u)),
        asfloat(uint4(31183u, 0u, 0u, 0u)),
        asfloat(uint4(29647u, 0u, 0u, 0u)),
        asfloat(uint4(5101u, 0u, 0u, 0u)),
        asfloat(uint4(29671u, 0u, 0u, 0u)),
        asfloat(uint4(31719u, 0u, 0u, 0u)),
        asfloat(uint4(4687u, 0u, 0u, 0u)),
        asfloat(uint4(31727u, 0u, 0u, 0u)),
        asfloat(uint4(29679u, 0u, 0u, 0u))
    };

    v0.xyzw = input.sv_position0;
    v1.xy = input.texcoord0;
    v2.xyzw = asfloat(input.texcoord1);

    r0.xy = (asuint(v2.zwzz) >> (uint4(24u, 24u, 0u, 0u) & 31u)).xy;
    r1.xyzw = asuint((asfloat((asuint(v2.zzww) >> (asuint(float4(asfloat(16u), asfloat(8u), asfloat(16u), asfloat(8u))) & 31u)) & ((0xffffffffu >> ((32u - min(asuint(float4(asfloat(8u), asfloat(8u), asfloat(8u), asfloat(8u))), 32u)) & 31u)) & ((0u).xxxx - uint4(min(asuint(float4(asfloat(8u), asfloat(8u), asfloat(8u), asfloat(8u))), 32u) != 0u)))))).xyzw;
    r1.xyzw = asuint((float4(r1.xyzw))).xyzw;
    r0.zw = (asuint(v2.zzzw) & uint4(0u, 0u, 255u, 255u)).zw;
    r0.xyzw = asuint((float4(r0.xyzw))).xyzw;
    precise float4 fxo_shader_fxo_precise_482 = asfloat(r0.xyxx) * float4(0.003921569f, 0.003921569f, 0.0f, 0.0f);
    r0.xy = asuint((fxo_shader_fxo_precise_482)).xy;
    precise float4 fxo_shader_fxo_precise_612 = asfloat(r1.xyzw) * float4(0.003921569f, 0.003921569f, 0.003921569f, 0.003921569f);
    r1.xyzw = asuint((fxo_shader_fxo_precise_612)).xyzw;
    precise float4 fxo_shader_fxo_precise_748 = asfloat(r0.zzzw) * float4(0.003921569f, 0.0f, 0.0f, 0.003921569f);
    r2.xw = asuint((fxo_shader_fxo_precise_748)).xw;
    precise float4 fxo_shader_fxo_precise_880 = v1.yyyx + float4(0.0f, 0.0f, -0.5f, -0.5f);
    r0.zw = asuint((fxo_shader_fxo_precise_880)).zw;
    r0.zw = asuint((asfloat((abs(asfloat(r0.zzzw)) < float4(0.0f, 0.0f, 0.085f, 0.225f)) ? 0xffffffffu : 0u))).zw;
    r3.xyz = asuint((asfloat((v1.yxyy < float4(0.225f, 1.0f, 1.0f, 0.0f)) ? 0xffffffffu : 0u))).xyz;
    r0.w = (r0.wwww & r3.xxxx).w;
    r0.zw = (r0.zzzw & uint4(0u, 0u, 1065353216u, 1065353216u)).zw;
    r3.xw = asuint((asfloat((float4(0.0f, 0.0f, 0.0f, 0.0f) < v1.xxxy) ? 0xffffffffu : 0u))).xw;
    r3.x = (r3.wwww & r3.xxxx).x;
    r3.x = (r3.yyyy & r3.xxxx).x;
    r3.x = (r3.zzzz & r3.xxxx).x;
    if (asuint((asfloat(r3.xxxx)).x) != 0u) {
        r3.x = asuint((float4(asuint(v2.xxxx)))).x;
        r3.x = asuint((log2(asfloat(r3.xxxx)))).x;
        precise float4 fxo_shader_fxo_precise_1663 = mad(asfloat(r3.xxxx), (0.30103f).xxxx, (1.0f).xxxx);
        r3.x = asuint((fxo_shader_fxo_precise_1663)).x;
        r3.x = asuint((floor(asfloat(r3.xxxx)))).x;
        r3.x = asuint((asfloat(uint4(asfloat(r3.xxxx))))).x;
        r3.x = asuint((asfloat(max(asuint(asfloat(r3.xxxx)), asuint((asfloat(1u)).xxxx))))).x;
        r3.y = asuint((float4(r3.xxxx))).y;
        precise float4 fxo_shader_fxo_precise_2046 = asfloat(r3.yyyy) * v1.xxxx;
        r3.y = asuint((fxo_shader_fxo_precise_2046)).y;
        r4.x = asuint((frac(asfloat(r3.yyyy)))).x;
        r4.y = asuint((frac(v1.yyyy))).y;
        precise float4 fxo_shader_fxo_precise_2256 = asfloat(r4.yyyx) * float4(0.0f, 0.0f, 5.0f, 4.0f);
        r3.zw = asuint((fxo_shader_fxo_precise_2256)).zw;
        r3.zw = asuint((asfloat(uint4(asfloat(r3.zzzw))))).zw;
        r3.zw = asuint((float4(r3.zzzw))).zw;
        precise float4 fxo_shader_fxo_precise_2507 = mad(asfloat(r3.zzzz), (3.0f).xxxx, asfloat(r3.wwww));
        r3.z = asuint((fxo_shader_fxo_precise_2507)).z;
        r3.z = asuint((asfloat(uint4(asfloat(r3.zzzz))))).z;
        r3.w = asuint((asfloat((asuint(asfloat(r3.zzzz)) < asuint((asfloat(15u)).xxxx)) ? 0xffffffffu : 0u))).w;
        r4.zw = asuint((asfloat((float4(0.0f, 0.0f, 0.0f, 0.0f) < asfloat(r4.xxxy)) ? 0xffffffffu : 0u))).zw;
        r4.z = (r4.wwww & r4.zzzz).z;
        r3.w = (r3.wwww & r4.zzzz).w;
        r4.xy = asuint((asfloat((asfloat(r4.xyxx) < float4(0.75f, 1.0f, 0.0f, 0.0f)) ? 0xffffffffu : 0u))).xy;
        r4.x = (r4.yyyy & r4.xxxx).x;
        r3.w = (r3.wwww & r4.xxxx).w;
        if (asuint((asfloat(r3.wwww)).x) != 0u) {
            r3.x = (r3.xxxx + (4294967295u).xxxx).x;
            r3.y = asuint((asfloat(uint4(asfloat(r3.yyyy))))).y;
            r3.x = (asuint((-asfloat(r3.yyyy))) + r3.xxxx).x;
            r3.x = asuint((float4(r3.xxxx))).x;
            precise float4 fxo_shader_fxo_precise_3466 = asfloat(r3.xxxx) * (3.321928f).xxxx;
            r3.x = asuint((fxo_shader_fxo_precise_3466)).x;
            r3.x = asuint((exp2(asfloat(r3.xxxx)))).x;
            precise float4 fxo_shader_fxo_precise_3650 = asfloat(r3.xxxx) + (0.5f).xxxx;
            r3.x = asuint((fxo_shader_fxo_precise_3650)).x;
            r3.x = asuint((asfloat(uint4(asfloat(r3.xxxx))))).x;
            r3.x = asuint((asfloat(max(asuint(asfloat(r3.xxxx)), asuint((asfloat(1u)).xxxx))))).x;
            const uint4 fxo_shader_fxo_dividend_419 = asuint(v2.xxxx);
            const uint4 fxo_shader_fxo_divisor_419 = asuint(asfloat(r3.xxxx));
            const uint4 fxo_shader_fxo_safe_divisor_419 = max(fxo_shader_fxo_divisor_419, 1u);
            r3.x = (fxo_shader_fxo_divisor_419 == 0u ? 0xffffffffu : fxo_shader_fxo_dividend_419 / fxo_shader_fxo_safe_divisor_419).x;
            const uint4 fxo_shader_fxo_dividend_427 = asuint(asfloat(r3.xxxx));
            const uint4 fxo_shader_fxo_divisor_427 = asuint((asfloat(10u)).xxxx);
            const uint4 fxo_shader_fxo_safe_divisor_427 = max(fxo_shader_fxo_divisor_427, 1u);
            r3.x = (fxo_shader_fxo_divisor_427 == 0u ? 0xffffffffu : fxo_shader_fxo_dividend_427 % fxo_shader_fxo_safe_divisor_427).x;
            r3.y = (asuint((-asfloat(r3.zzzz))) + (14u).xxxx).y;
            r3.y = ((1u).xxxx << (r3.yyyy & 31u)).y;
            r3.x = (r3.yyyy & asuint(fxo_icb_1[asuint((asfloat(r3.xxxx)).x)].xxxx)).x;
            r3.x = asuint((asuint(asfloat(r3.xxxx)) != 0u ? (1.0f).xxxx : (0.0f).xxxx)).x;
        }
        r3.x = (r3.xxxx & r3.wwww).x;
    }
    else {
        r3.x = asuint(((0.0f).xxxx)).x;
    }
    r3.yzw = asuint((asfloat((asint(v2.yyyy) == asint(float4(0.0f, asfloat(1u), asfloat(2u), asfloat(3u)))) ? 0xffffffffu : 0u))).yzw;
    r0.w = asuint((asuint(asfloat(r3.yyyy)) != 0u ? asfloat(r0.wwww) : asfloat(r3.xxxx))).w;
    r0.z = asuint((asuint(asfloat(r3.zzzz)) != 0u ? asfloat(r0.zzzz) : asfloat(r0.wwww))).z;
    r0.z = asuint((asfloat((float4(0.0f, 0.0f, 0.0f, 0.0f) != asfloat(r0.zzzz)) ? 0xffffffffu : 0u))).z;
    r0.z = asuint((asuint(asfloat(r3.wwww)) != 0u ? (0.0f).xxxx : asfloat(r0.zzzz))).z;
    r3.x = asuint((asfloat(r0.xxxx))).x;
    r3.yz = asuint((asfloat(r1.xxyx))).yz;
    r3.w = asuint((asfloat(r2.xxxx))).w;
    r2.x = asuint((asfloat(r0.yyyy))).x;
    r2.yz = asuint((asfloat(r1.zzwz))).yz;
    o0.xyzw = (asuint(asfloat(r0.zzzz)) != 0u ? asfloat(r3.xyzw) : asfloat(r2.xyzw)).xyzw;
    output.sv_target0 = o0.xyzw;
    return output;
}

technique DEBUG_NUMBERS_DRAWER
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
            DepthAccess = NONE;
            DepthBias = 0.0;
            SlopeScaledDepthBias = 0.0;
            DepthFunc = ALWAYS;
            CullMode = NONE;
            FillMode = ((g_useWireFrame) ? WIREFRAME : SOLID);
            StencilFunc = ALWAYS;
            StencilFail = KEEP;
            StencilDepthFail = KEEP;
            StencilPass = REPLACE;
            StencilRef = 128;
            StencilMask = 240;
            StencilWriteMask = 240;
            ColorWriteMask0 = ALL;
            ColorWriteMask1 = ALL;
            ColorWriteMask2 = ALL;
            ColorWriteMask3 = ((g_writeGBufferVelocity) ? ALL : NONE);
            ColorWriteMask4 = NONE;
            MultisampleEnable = false;
            AlphaToCoverage = false;
        };
        VertexShader = compile vs_5 fxo_entry0();
        PixelShader = compile ps_5 fxo_entry1();
    }
}

