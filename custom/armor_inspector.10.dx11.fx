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
    float4 g_HDRParams : HDRParams = float4(0.0, 1.0, 1.0, 1.0);
    float4 g_envLumMultipliers : EnvLumMultipliers = float4(1.0, 1.0, 1.0, 1.0);
    float4 g_gammaCorrection : GammaCorrection = float4(1.0, 1.0, 0.0, 0.0);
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
float4x4 g_worldMatrix;
float g_blendAlpha;
float4 g_selectionPos;
float g_desatAmount;
float g_shellCaliber;
float4 g_shellPiercingInfo;
float g_normalizationAngle;
float g_ricochetAngleCos;
float g_shellJetLossPPByDist;
bool g_shellMayRicochet;
bool g_shellCheckCaliberForRicochet;
float4 g_HEShellInfo;
float g_normalArmorMin;
float g_normalArmorMax;
float g_spacedArmorMin;
float g_spacedArmorMax;
float g_edgeAlpha;
float4 g_ricochetColor;
float4 g_noDamageColor;

// --- selection variables ($Selection) ---
shared selection bool g_reverseDepthEnable : ReverseDepthEnabled = false : [true, false];
shared selection bool g_writeGBufferVelocity : WriteGBufferVelocity = false : [true, false];
shared selection TexFilterType g_mipFilter : MipFilter = LINEAR : [LINEAR, POINT, NONE];
shared selection TexFilterType g_minMagFilter : MinMagFilter = LINEAR : [ANISOTROPIC, LINEAR, POINT];
shared selection int g_maxAnisotropy : MaxAnisotropy = 1 : [16, 8, 4, 2, 1];
shared selection int g_mipMapLodBias : MipMapLodBias = 0 : [0, 1, 2];
shared selection StateColorMask g_shadowColorWriteMask : ShadowColorWriteMask = ALL : [ALL, NONE];
shared selection bool g_useSlopeScaledDepthBias : UseSlopeScaledDepthBias = false : [true, false];
shared selection bool g_useWireFrame : UseWireFrame = false : [true, false];
selection bool doubleSided < bool exposed = true; string name = "Double Sided"; string desc = "Whether the material is draw on both sides"; string groupName = "Material Settings.Params"; > = false : [true, false];
selection int srcBlend < bool exposed = true; string name = "Source Blend"; string desc = "D3D Source blend factor for blending with backbuffer"; string groupName = "Material Settings.Blend"; string control = "ComboBox"; string values = "('ZERO', 1);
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
selection int destBlend < bool exposed = true; string name = "Destination Blend"; string desc = "D3D Destination blend factor for blending with backbuffer"; string groupName = "Material Settings.Blend"; string control = "ComboBox"; string values = "('ZERO', 1);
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
selection int texAddressMode < bool exposed = true; string name = "Texture Address Mode"; string desc = "D3D Texture Address Mode"; string groupName = "Material Settings.Shading"; string control = "ComboBox"; string values = "('Wrap', 1);
('Mirror', 2);
('Clamp', 3);"; > = 1 : [1, 2, 3];
selection bool g_showProbability = false : [true, false];
selection bool g_useHEShell = false : [true, false];

shared Texture2D g_GBufferChannel0 : GBufferChannel0;
shared Texture2D g_GBufferChannel1 : GBufferChannel1;
shared Texture2D g_GBufferChannel2 : GBufferChannel2;
shared Texture2D g_GBufferChannel3 : GBufferChannel3;
shared Texture2D g_GBufferChannel4 : GBufferChannel4;
shared Texture2D g_PMREM : PMREM;
shared Texture2D g_EnvBRDFLut : EnvBRDFLut;
shared Texture2D g_normalsGGXRough : NormalsGGXRough;
shared Texture2D g_hierarchicalZMap : HierarchicalZMap;
shared Texture2D g_staticDirtNormalMap : StaticDirtNormal;
shared Texture2D g_hammersleyLUT : HammersleyLUT;
shared Texture2D g_noiseMap : NoiseMap;
shared Texture2D g_bitwiseLUTMap : BitwiseLUTMap;
shared Texture2D g_speedTreeMaterialsMap : SpeedTreeMaterials;
shared Texture2D g_speedTreePropertyAtlas : SpeedTreeProperties;
shared Texture2D g_ssShadowMap : ShadowScreenSpaceMap;
shared Texture2D g_depthBasedEffectsTexture : DepthBasedEffectsTexture;
shared Texture2D g_SSRMap : SSRmap;
shared Texture2D g_SSRSourceMap : SSRSourcemap;
shared Texture2D g_decalsBuffer0 : DecalsBuffer0;
shared Texture2D g_decalsBuffer1 : DecalsBuffer1;
shared Texture2D g_decalsBuffer2 : DecalsBuffer2;
shared Texture2D g_decalsBuffer3 : DecalsBuffer3;
shared Texture2D g_decalsBufferDepth : DecalsBufferDepth;
shared Texture2DArray g_gpuDecalsGradientsAtlas : GpuDecalsGradients;
shared Texture2DArray g_defaultMicroDetailAtlas : DefaultMicroDetailAtlas;
shared Texture2D g_ditherTexture : DitherTexture;
shared Texture2D g_moments : OITMoments;
shared Texture2D g_opticalDepth : OITOpticalDepth;
shared Texture3D g_volumetricFogTexture : VolumetricFogTexture;
shared Texture2D g_asmIndexTexture : AsmIndexTexture;
shared Texture2D g_asmDistantIndexTexture : AsmDistantIndexTexture;
shared Texture2D g_asmDemTexture : AsmDemTexture;
shared Texture2D g_asmDepthAtlasTexture : AsmDepthAtlasTexture;
shared Texture2D g_vsmDepthAtlasTexture : VsmDepthAtlasTexture;
shared Texture3D g_shGrid3D : SHGrid;
shared Texture3D g_localLightsFrustum : LocalLightsFrustum;
StructuredBuffer g_lightIndexList : LightIndexList;
shared Texture2D g_forceFieldTexture : ForceFieldTexture;
shared Texture2D g_forceFieldPrevTexture : ForceFieldPrevTexture;
shared Texture2D g_atlasTilesHM : TerrainAtlasHM;
shared Texture2D g_atlasIndirectHM : TerrainAtlasIndirectHM;
shared Texture2D g_lastFrameAvgLumMap : LastFrameAvgLumMap;
shared Texture2D g_visTunnelParticlesTex : VisibilityTunnelParticlesTexture;
shared Texture2D g_visTunnelObjectsTex : VisibilityTunnelObjectsTexture;
shared Texture2DArray g_lightMaskTexture2DArray : LightMaskTexture2DArray;
struct fxo_structured_element_16 { uint words[4]; };
StructuredBuffer<fxo_structured_element_16> g_hitsNodeListStatic;
StructuredBuffer<fxo_structured_element_16> g_tankMatInfos;
Texture2D g_armorSRV;
Texture2D g_armorDepth;
Texture2D g_bbCopy;
Texture2D g_finalMap;
Texture2D g_mainArmor;
Texture2D g_spacedArmor;
Texture2D g_penetrationArmor;
Texture2D g_gridMap;
RWTexture2D<uint> g_hitsHead;
RWStructuredBuffer<fxo_structured_element_16> g_hitsNodeList;
RWByteAddressBuffer g_counter;

SamplerState SS_FILTER_LINEAR_shared {
        AddressU = CLAMP;
        AddressV = CLAMP;
        AddressW = CLAMP;
        MinFilter = LINEAR;
        MagFilter = LINEAR;
        MipFilter = LINEAR;
        MaxAnisotropy = 1;
        MipLODBias = 0.0;
};
SamplerState SS_FILTER_POINT_shared {
        AddressU = CLAMP;
        AddressV = CLAMP;
        AddressW = CLAMP;
        MinFilter = POINT;
        MagFilter = POINT;
        MipFilter = POINT;
        MaxAnisotropy = 1;
        MipLODBias = 0.0;
};
sampler g_finalMapSampler = sampler_state
{
    Texture = g_finalMap;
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

sampler g_gridMapSampler = sampler_state
{
    Texture = g_gridMap;
    SamplerState = SamplerState {
        AddressU = WRAP;
        AddressV = WRAP;
        AddressW = WRAP;
        MinFilter = ANISOTROPIC;
        MagFilter = LINEAR;
        MipFilter = LINEAR;
        MaxAnisotropy = 1;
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

sampler g_penetrationArmorSampler = sampler_state
{
    Texture = g_penetrationArmor;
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
};

struct PS_OUTPUT
{
    float4 sv_target0 : SV_Target0;
};

struct VS_OUTPUT_1
{
    float4 sv_position0 : SV_Position0;
    float4 position1 : POSITION1;
    float3 normal0 : NORMAL0;
    float3 normal1 : NORMAL1;
    float4 color0 : COLOR0;
};

struct VS_OUTPUT_2
{
    float4 sv_position0 : SV_Position0;
    float4 position1 : POSITION1;
    float3 normal0 : NORMAL0;
};

struct VS_INPUT
{
    float4 position0 : POSITION0;
    float2 texcoord0 : TEXCOORD0;
};

struct VS_INPUT_1
{
    float3 position0 : POSITION0;
    float3 normal0 : NORMAL0;
    float4 color0 : COLOR0;
};

VS_OUTPUT fxo_entry0(VS_INPUT input)
{
    VS_OUTPUT output;
    output.sv_position0 = float4(input.position0.xy, 0.0, 1.0);
    output.texcoord0 = input.texcoord0;
    return output;
}

PS_OUTPUT fxo_entry1(VS_OUTPUT input)
{
    PS_OUTPUT output;
    output.sv_target0 = tex2Dlod(g_finalMapSampler, float4(saturate(input.texcoord0) * g_DRRParams.xy, 0.0, 0.0));
    return output;
}

[numthreads(1, 1, 1)]
void fxo_entry2()
{

    g_counter.Store(asuint((0u).xxxx).x + 0u, asuint((0u).xxxx).x);
    return;
}

VS_OUTPUT_1 fxo_entry3(VS_INPUT_1 input)
{
    VS_OUTPUT_1 output;
    float4 transformed = mul(float4(input.position0, 1.0), g_worldMatrix);
    float4 transformed1 = mul(input.normal0, (float3x4)g_worldMatrix);
    output.sv_position0 = transformed.w * g_jitteredViewProjMat[3]
        + mul(transformed.xyz, (float3x4)g_jitteredViewProjMat);
    output.position1 = transformed;
    output.normal0 = transformed1.w * g_viewMat[3].xyz + mul(transformed1.xyz, (float3x3)g_viewMat);
    output.normal1 = transformed1.xyz;
    output.color0 = input.color0;
    return output;
}

PS_OUTPUT fxo_entry4(VS_OUTPUT_1 input)
{
    PS_OUTPUT output;
    output.sv_target0 = float4(input.normal0 * 0.5 + 0.5, input.color0.z);
    return output;
}

PS_OUTPUT fxo_entry5(VS_OUTPUT_1 input)
{
    PS_OUTPUT output;
    if (0.00001 >= asfloat(g_tankMatInfos[uint(input.color0.z * 256.0)].words[2]))
    {
        discard;
    }
    output.sv_target0 = float4(input.normal0 * 0.5 + 0.5, input.color0.z);
    return output;
}

PS_OUTPUT fxo_entry6(VS_OUTPUT_1 input)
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

    v0.xyzw = input.sv_position0;
    v1.xyzw = input.position1;
    v2.xyz = input.normal0;
    v3.xyz = input.normal1;
    v4.xyzw = input.color0;

    uint fxo_atomic_previous_36;
    g_counter.InterlockedAdd(asuint((0u).xxxx).x, asuint((1u).xxxx).x, fxo_atomic_previous_36);
    uint4 fxo_tmp_ssa_s1 = asuint((asfloat(uint4(v0.xxyx))));
    uint fxo_atomic_previous_50;
    InterlockedExchange(g_hitsHead[asuint(uint4(fxo_tmp_ssa_s1.y, fxo_tmp_ssa_s1.z, fxo_tmp_ssa_s1.y, fxo_tmp_ssa_s1.y)).xy], asuint(uint4((fxo_atomic_previous_36.xxxx).x, (fxo_atomic_previous_36.xxxx).x, (fxo_atomic_previous_36.xxxx).x, (fxo_atomic_previous_36.xxxx).x)).x, fxo_atomic_previous_50);
    precise float4 fxo_tmp_precise_s2 = ((-v1.xxyz) + float4(g_cameraPos.x, g_cameraPos.y, g_cameraPos.z, g_cameraPos.w).xxyz);
    uint4 fxo_tmp_ssa_s3 = asuint((fxo_tmp_precise_s2));
    float4 fxo_tmp_expr_s4 = dot(v3.xyzx.xyz, v3.xyzx.xyz).xxxx;
    uint4 fxo_tmp_ssa_s5 = asuint((rsqrt(asfloat(uint4(asuint(fxo_tmp_expr_s4).x, asuint(fxo_tmp_expr_s4).x, asuint(fxo_tmp_expr_s4).x, asuint(fxo_tmp_expr_s4).x)))));
    precise float4 fxo_tmp_precise_s6 = (asfloat(uint4(fxo_tmp_ssa_s5.x, fxo_tmp_ssa_s5.x, fxo_tmp_ssa_s5.x, fxo_tmp_ssa_s5.x)) * v3.xyzx);
    uint4 fxo_tmp_ssa_s7 = asuint((fxo_tmp_precise_s6));
    uint4 fxo_tmp_expr_s8 = asuint(fxo_tmp_ssa_s3);
    uint4 fxo_tmp_expr_s9 = uint4(fxo_tmp_expr_s8.y, fxo_tmp_expr_s8.z, fxo_tmp_expr_s8.w, fxo_tmp_expr_s8.y);
    float4 fxo_expr_3 = asfloat(fxo_tmp_expr_s9);
    float4 fxo_expr_4 = dot(fxo_expr_3.xyz, fxo_expr_3.xyz).xxxx;
    uint4 fxo_ssa_94_0 = asuint((rsqrt(asfloat(uint4(asuint(fxo_expr_4).w, asuint(fxo_expr_4).w, asuint(fxo_expr_4).w, asuint(fxo_expr_4).w)))));
    precise float4 fxo_precise_99 = (asfloat(uint4(asuint(fxo_tmp_ssa_s3).y, asuint(fxo_tmp_ssa_s3).y, asuint(fxo_tmp_ssa_s3).z, asuint(fxo_tmp_ssa_s3).w)) * asfloat(uint4(fxo_ssa_94_0.x, fxo_ssa_94_0.x, fxo_ssa_94_0.x, fxo_ssa_94_0.x)));
    uint4 fxo_ssa_99_0 = asuint((fxo_precise_99));
    uint4 fxo_ssa_106_0 = asuint((dot(asfloat(uint4(asuint(fxo_tmp_ssa_s7).x, asuint(fxo_tmp_ssa_s7).y, asuint(fxo_tmp_ssa_s7).z, asuint(fxo_tmp_ssa_s7).x)).xyz, asfloat(uint4(asuint(fxo_ssa_99_0).y, asuint(fxo_ssa_99_0).z, asuint(fxo_ssa_99_0).w, asuint(fxo_ssa_99_0).y)).xyz).xxxx));
    float4 fxo_expr_5 = asfloat(fxo_tmp_expr_s9);
    float4 fxo_expr_6 = dot(fxo_expr_5.xyz, fxo_expr_5.xyz).xxxx;
    uint4 fxo_ssa_113_0 = asuint((sqrt(asfloat(uint4(asuint(fxo_expr_6).w, asuint(fxo_expr_6).w, asuint(fxo_expr_6).w, asuint(fxo_expr_6).w)))));
    r0.x = (fxo_atomic_previous_36.xxxx).x;
    r0.y = fxo_ssa_106_0.y;
    r0.zw = asuint(fxo_ssa_99_0).zw;
    r1.x = (fxo_atomic_previous_50.xxxx).x;
    r1.y = fxo_ssa_113_0.y;
    r2.xyz = asuint(fxo_tmp_ssa_s7).xyz;
    r2.w = asuint(dot(asfloat(fxo_tmp_expr_s9).xyz, asfloat(fxo_tmp_expr_s9).xyz).xxxx).w;
    r3.x = fxo_ssa_94_0.x;
    r1.z = asuint((abs(asfloat(r0.yyyy)))).z;
    uint4 fxo_tmp_ssa_s17 = asuint((v4.zzzz));
    g_hitsNodeList[asuint(r0.xxxx).x].words[(asuint((0u).xxxx).x >> 2u) + 0u] = asuint(uint4(r1.x, fxo_tmp_ssa_s17.w, r1.y, r1.z)).x;
    g_hitsNodeList[asuint(r0.xxxx).x].words[(asuint((0u).xxxx).x >> 2u) + 1u] = asuint(uint4(r1.x, fxo_tmp_ssa_s17.w, r1.y, r1.z)).y;
    g_hitsNodeList[asuint(r0.xxxx).x].words[(asuint((0u).xxxx).x >> 2u) + 2u] = asuint(uint4(r1.x, fxo_tmp_ssa_s17.w, r1.y, r1.z)).z;
    g_hitsNodeList[asuint(r0.xxxx).x].words[(asuint((0u).xxxx).x >> 2u) + 3u] = asuint(uint4(r1.x, fxo_tmp_ssa_s17.w, r1.y, r1.z)).w;
    r1.w = fxo_tmp_ssa_s17.w;
    if (asuint(((4294967295u).xxxx).x) != 0u) {
        discard;
    }
    o0.xyzw = (float4(0.0f, 0.0f, 0.0f, 0.0f)).xyzw;
    output.sv_target0 = o0.xyzw;
    return output;
}

VS_OUTPUT_2 fxo_entry7(VS_INPUT_1 input)
{
    VS_OUTPUT_2 output;
    float4 transformed = mul(float4(input.position0, 1.0), g_worldMatrix);
    output.sv_position0 = transformed.w * g_jitteredViewProjMat[3]
        + mul(transformed.xyz, (float3x4)g_jitteredViewProjMat);
    output.position1 = transformed;
    output.normal0 = mul(input.normal0, (float3x3)g_worldMatrix);
    return output;
}

PS_OUTPUT fxo_entry8(VS_OUTPUT_2 input)
{
    PS_OUTPUT output;
    float3 sum = input.position1.xyz - g_selectionPos.xyz;
    float dotProduct = dot(sum, sum);
    float value = max(1.0 - dotProduct * 2.7777777, 0.0);
    if (0.36 - dotProduct < 0.0)
    {
        discard;
    }
    float3 direction = normalize(input.normal0);
    float3 product = abs(direction) * abs(direction);
    float3 product1 = product * product;
    float3 product2 = product1 * product1;
    float3 product3 = product2 * product2;
    float3 product4 = product * product3;
    float3 product5 = product3 * product3;
    float3 product6 = product4 * product5;
    float3 ratio = product6 / (product4.z * product5.z + (product6.y + product6.x));
    float3 product7 = input.position1.xyz * 15.0;
    float4 gridMapSample = tex2D(g_gridMapSampler, product7.xy);
    float4 gridMapSample1 = tex2D(g_gridMapSampler, product7.xz);
    output.sv_target0 = value
        * (tex2D(g_gridMapSampler, product7.yz).x * ratio.x + (gridMapSample1.x * ratio.y + ratio.z * gridMapSample.x))
        * g_edgeAlpha;
    return output;
}

PS_OUTPUT fxo_entry9(VS_OUTPUT input, uniform bool ShowProbability, uniform bool UseHEShell)
{
    PS_OUTPUT output;
    if (ShowProbability == true) {
        float4 v0 = 0;
        float4 v1 = 0;
        float4 o0 = 0;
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
        float4 x0[25];

        v0.xyzw = input.sv_position0;
        v1.xy = input.texcoord0;

        uint4 fxo_tmp_ssa_s1 = asuint((saturate(v1.xyxx)));
        precise float4 fxo_tmp_precise_s2 = (asfloat(uint4(fxo_tmp_ssa_s1.y, fxo_tmp_ssa_s1.y, fxo_tmp_ssa_s1.x, fxo_tmp_ssa_s1.y)) * float4(g_DRRParams.x, g_DRRParams.y, g_DRRParams.z, g_DRRParams.w).yyxy);
        uint4 fxo_tmp_ssa_s3 = asuint((fxo_tmp_precise_s2));
        uint4 fxo_tmp_ssa_s4 = asuint((g_armorSRV.SampleLevel(SS_FILTER_POINT_shared, asfloat(uint4(asuint(fxo_tmp_ssa_s3).z, asuint(fxo_tmp_ssa_s3).y, asuint(fxo_tmp_ssa_s3).z, asuint(fxo_tmp_ssa_s3).z)).xy, (0.0f).xxxx.x).xyzw));
        precise float4 fxo_tmp_precise_s5 = (asfloat(uint4(asuint(fxo_tmp_ssa_s3).z, asuint(fxo_tmp_ssa_s3).y, asuint(fxo_tmp_ssa_s3).y, asuint(fxo_tmp_ssa_s3).y)) * float4(g_screen.x, g_screen.y, g_screen.z, g_screen.w).xyyy);
        uint4 fxo_tmp_ssa_s6 = asuint((asfloat(uint4(fxo_tmp_precise_s5))));
        uint4 fxo_tmp_ssa_s7 = asuint((((float4)asfloat(asuint(g_hitsHead[asint(fxo_tmp_ssa_s6.xyzw.xyzw).xy]))).yzxw));
        r0.xy = fxo_tmp_ssa_s1.xy;
        r0.z = fxo_tmp_ssa_s7.z;
        r1.yz = asuint(fxo_tmp_ssa_s3).yz;
        r2.xyz = fxo_tmp_ssa_s4.xyz;
        r3.xyzw = fxo_tmp_ssa_s6.xyzw;
        x0[0].xyz = (float4(3.40282e+38f, 3.40282e+38f, 3.40282e+38f, 0.0f)).xyz;
        x0[1].xyz = (float4(3.40282e+38f, 3.40282e+38f, 3.40282e+38f, 0.0f)).xyz;
        x0[2].xyz = (float4(3.40282e+38f, 3.40282e+38f, 3.40282e+38f, 0.0f)).xyz;
        x0[3].xyz = (float4(3.40282e+38f, 3.40282e+38f, 3.40282e+38f, 0.0f)).xyz;
        x0[4].xyz = (float4(3.40282e+38f, 3.40282e+38f, 3.40282e+38f, 0.0f)).xyz;
        x0[5].xyz = (float4(3.40282e+38f, 3.40282e+38f, 3.40282e+38f, 0.0f)).xyz;
        x0[6].xyz = (float4(3.40282e+38f, 3.40282e+38f, 3.40282e+38f, 0.0f)).xyz;
        x0[7].xyz = (float4(3.40282e+38f, 3.40282e+38f, 3.40282e+38f, 0.0f)).xyz;
        x0[8].xyz = (float4(3.40282e+38f, 3.40282e+38f, 3.40282e+38f, 0.0f)).xyz;
        x0[9].xyz = (float4(3.40282e+38f, 3.40282e+38f, 3.40282e+38f, 0.0f)).xyz;
        x0[10].xyz = (float4(3.40282e+38f, 3.40282e+38f, 3.40282e+38f, 0.0f)).xyz;
        x0[11].xyz = (float4(3.40282e+38f, 3.40282e+38f, 3.40282e+38f, 0.0f)).xyz;
        x0[12].xyz = (float4(3.40282e+38f, 3.40282e+38f, 3.40282e+38f, 0.0f)).xyz;
        x0[13].xyz = (float4(3.40282e+38f, 3.40282e+38f, 3.40282e+38f, 0.0f)).xyz;
        x0[14].xyz = (float4(3.40282e+38f, 3.40282e+38f, 3.40282e+38f, 0.0f)).xyz;
        x0[15].xyz = (float4(3.40282e+38f, 3.40282e+38f, 3.40282e+38f, 0.0f)).xyz;
        x0[16].xyz = (float4(3.40282e+38f, 3.40282e+38f, 3.40282e+38f, 0.0f)).xyz;
        x0[17].xyz = (float4(3.40282e+38f, 3.40282e+38f, 3.40282e+38f, 0.0f)).xyz;
        x0[18].xyz = (float4(3.40282e+38f, 3.40282e+38f, 3.40282e+38f, 0.0f)).xyz;
        x0[19].xyz = (float4(3.40282e+38f, 3.40282e+38f, 3.40282e+38f, 0.0f)).xyz;
        x0[20].xyz = (float4(3.40282e+38f, 3.40282e+38f, 3.40282e+38f, 0.0f)).xyz;
        x0[21].xyz = (float4(3.40282e+38f, 3.40282e+38f, 3.40282e+38f, 0.0f)).xyz;
        x0[22].xyz = (float4(3.40282e+38f, 3.40282e+38f, 3.40282e+38f, 0.0f)).xyz;
        x0[23].xyz = (float4(3.40282e+38f, 3.40282e+38f, 3.40282e+38f, 0.0f)).xyz;
        x0[24].xyz = (float4(3.40282e+38f, 3.40282e+38f, 3.40282e+38f, 0.0f)).xyz;
        r3.x = r0.zzzz.x;
        uint4 fxo_ssa_350_0 = asuint(((0.0f).xxxx));
        r0.w = fxo_ssa_350_0.w;
        while (true) {
            r2.w = asuint((asfloat(((asint(r3.xxxx) != asint((4294967295u).xxxx))) ? 0xffffffffu : 0u))).w;
            r4.x = asuint((asfloat(((asint(r0.wwww) < asint((25u).xxxx))) ? 0xffffffffu : 0u))).x;
            r2.w = ((r2.wwww & r4.xxxx)).w;
            if (asuint((r2.wwww).x) == 0u) {
                break;
            }
            r3.xyzw = asuint((asfloat(uint4(g_hitsNodeListStatic[asuint(r3.xxxx).x].words[(asuint((0u).xxxx).x >> 2u) + 0u], g_hitsNodeListStatic[asuint(r3.xxxx).x].words[(asuint((0u).xxxx).x >> 2u) + 1u], g_hitsNodeListStatic[asuint(r3.xxxx).x].words[(asuint((0u).xxxx).x >> 2u) + 2u], g_hitsNodeListStatic[asuint(r3.xxxx).x].words[(asuint((0u).xxxx).x >> 2u) + 3u])))).xyzw;
            x0[asuint((asfloat(r0.wwww)).x)].xyz = (asfloat(r3.yzwy)).xyz;
            r0.w = (asint((r0.wwww + (1u).xxxx))).w;
        }
        uint4 fxo_tmp_ssa_s9 = asuint((asfloat(((asint(asuint(float4(asfloat((g_shellCheckCaliberForRicochet) ? 0xffffffffu : 0u), 0.0f, 0.0f, 0.0f).xxxx)) == asint((0u).xxxx))) ? 0xffffffffu : 0u)));
        precise float4 fxo_tmp_precise_s10 = (float4(g_desatAmount, g_shellCaliber, 0.0f, 0.0f).yyyy * (1.4f).xxxx);
        uint4 fxo_tmp_ssa_s11 = asuint((fxo_tmp_precise_s10));
        precise float4 fxo_tmp_precise_s12 = (float4(1.0f, 1.0f, 1.0f, 1.0f) / float4(g_shellPiercingInfo.x, g_shellPiercingInfo.y, g_shellPiercingInfo.z, g_shellPiercingInfo.w).xxxx);
        uint4 fxo_tmp_ssa_s13 = asuint((fxo_tmp_precise_s12));
        if (UseHEShell == true) {
            uint4 fxo_tmp_ssa_s14 = asuint((asfloat(((float4(0.0f, 0.0f, 1e-05f, 0.0f) < float4(g_normalizationAngle, g_ricochetAngleCos, g_shellJetLossPPByDist, asfloat((g_shellMayRicochet) ? 0xffffffffu : 0u)).xxxz)) ? 0xffffffffu : 0u)));
            uint4 fxo_ssa_452_0 = asuint(((0.0f).xxxx));
            uint4 fxo_ssa_457_0 = asuint((float4(0.0f, 0.0f, 0.0f, 0.0f)));
            uint4 fxo_ssa_465_0 = asuint((float4(0.0f, 0.0f, 0.0f, 0.0f)));
            uint4 fxo_tmp_ssa_s16 = asuint((float4(g_shellPiercingInfo.x, g_shellPiercingInfo.y, g_shellPiercingInfo.z, g_shellPiercingInfo.w).xxxx));
            uint4 fxo_tmp_ssa_s17 = asuint((float4(0.0f, asfloat(4294967295u), 0.0f, 0.0f)));
            uint4 fxo_ssa_487_0 = asuint(((0.0f).xxxx));
            r0.z = fxo_tmp_ssa_s9.z;
            r2.w = asuint(fxo_tmp_ssa_s11).w;
            r3.x = asuint(fxo_tmp_ssa_s13).x;
            r3.y = asuint(asfloat((((0.0f).xxxx < float4(g_HEShellInfo.x, g_HEShellInfo.y, g_HEShellInfo.z, g_HEShellInfo.w).xxxx)) ? 0xffffffffu : 0u)).y;
            r3.zw = fxo_tmp_ssa_s14.zw;
            r4.y = fxo_ssa_452_0.y;
            r4.zw = fxo_ssa_457_0.zw;
            r5.xyzw = fxo_ssa_465_0.xyzw;
            r6.x = fxo_tmp_ssa_s16.x;
            r6.yzw = fxo_tmp_ssa_s17.yzw;
            r7.x = fxo_ssa_487_0.x;
        }
        else {
            uint4 fxo_tmp_ssa_s236 = asuint((asfloat(((float4(0.0f, 1e-05f, 0.0f, 0.0f) < float4(g_normalizationAngle, g_ricochetAngleCos, g_shellJetLossPPByDist, asfloat((g_shellMayRicochet) ? 0xffffffffu : 0u)).xxzx)) ? 0xffffffffu : 0u)));
            uint4 fxo_ssa_444_0 = asuint(((0.0f).xxxx));
            uint4 fxo_ssa_449_0 = asuint((float4(0.0f, 0.0f, 0.0f, 0.0f)));
            uint4 fxo_ssa_457_0 = asuint(((0.0f).xxxx));
            uint4 fxo_ssa_462_0 = asuint((float4(0.0f, 0.0f, 0.0f, 0.0f)));
            uint4 fxo_tmp_ssa_s16 = asuint((float4(g_shellPiercingInfo.x, g_shellPiercingInfo.y, g_shellPiercingInfo.z, g_shellPiercingInfo.w).xxxx));
            uint4 fxo_tmp_ssa_s237 = asuint((float4(asfloat(4294967295u), 0.0f, 0.0f, 0.0f)));
            r0.z = fxo_tmp_ssa_s9.z;
            r2.w = asuint(fxo_tmp_ssa_s11).w;
            r3.x = asuint(fxo_tmp_ssa_s13).x;
            r3.yz = fxo_tmp_ssa_s236.yz;
            r3.w = fxo_ssa_457_0.w;
            r4.y = fxo_ssa_444_0.y;
            r4.zw = fxo_ssa_462_0.zw;
            r5.xyz = fxo_ssa_449_0.xyz;
            r5.w = fxo_tmp_ssa_s16.w;
            r6.xyzw = fxo_tmp_ssa_s237.xyzw;
        }
        while (true) {
            if (UseHEShell == true) {
                r7.y = asuint((asfloat(((asint(r6.wwww) >= asint(r0.wwww))) ? 0xffffffffu : 0u))).y;
                r7.x = asuint(((0.0f).xxxx)).x;
            }
            else {
                r7.x = asuint((asfloat(((asint(r6.zzzz) >= asint(r0.wwww))) ? 0xffffffffu : 0u))).x;
                r6.w = asuint(((0.0f).xxxx)).w;
                if (asuint((r7.xxxx).x) != 0u) {
                    break;
                }
                r7.xyz = asuint((float4(asfloat(4294967295u), 1e+30f, 0.0f, 0.0f))).xyz;
                while (true) {
                    r7.w = asuint((asfloat(((asint(r7.zzzz) >= asint(r0.wwww))) ? 0xffffffffu : 0u))).w;
                    if (asuint((r7.wwww).x) != 0u) {
                        break;
                    }
                    r7.w = ((1u).xxxx << (r7.zzzz & 31u)).w;
                    r7.w = ((r3.wwww & r7.wwww)).w;
                    if (asuint((r7.wwww).x) == 0u) {
                        r8.x = asuint((x0[asuint((asfloat(r7.zzzz)).x)].yyyy)).x;
                        r7.w = asuint((asfloat(((asfloat(r8.xxxx) < asfloat(r7.yyyy))) ? 0xffffffffu : 0u))).w;
                        r8.y = r7.zzzz.y;
                        r7.xy = asuint((asuint(asfloat(r7.wwww)) != 0u ? asfloat(r8.yxyy) : asfloat(r7.xyxx))).xy;
                    }
                    r7.z = (asint((r7.zzzz + (1u).xxxx))).z;
                }
                r7.y = asuint((asfloat(((asint(r7.xxxx) < asint((0u).xxxx))) ? 0xffffffffu : 0u))).y;
            }
            if (asuint((r7.yyyy).x) != 0u) {
                if (UseHEShell == true) {
                }
                else {
                    r6.w = asuint(((0.0f).xxxx)).w;
                }
                break;
            }
            if (UseHEShell == true) {
                r7.yzw = asuint((float4(0.0f, asfloat(4294967295u), 1e+30f, 0.0f))).yzw;
                while (true) {
                    r8.x = asuint((asfloat(((asint(r7.wwww) >= asint(r0.wwww))) ? 0xffffffffu : 0u))).x;
                    if (asuint((r8.xxxx).x) != 0u) {
                        break;
                    }
                    r8.x = ((1u).xxxx << (r7.wwww & 31u)).x;
                    r8.x = ((r4.zzzz & r8.xxxx)).x;
                    if (asuint((r8.xxxx).x) == 0u) {
                        r8.x = asuint((x0[asuint((asfloat(r7.wwww)).x)].yyyy)).x;
                        r8.z = asuint((asfloat(((asfloat(r8.xxxx) < asfloat(r7.zzzz))) ? 0xffffffffu : 0u))).z;
                        r8.y = r7.wwww.y;
                        r7.yz = asuint((asuint(asfloat(r8.zzzz)) != 0u ? asfloat(r8.yyxy) : asfloat(r7.yyzy))).yz;
                    }
                    r7.w = (asint((r7.wwww + (1u).xxxx))).w;
                }
                r7.z = asuint((asfloat(((asint(r7.yyyy) < asint((0u).xxxx))) ? 0xffffffffu : 0u))).z;
                if (asuint((r7.zzzz).x) != 0u) {
                    r7.x = asuint(((0.0f).xxxx)).x;
                    break;
                }
                if (asuint((r6.wwww).x) == 0u) {
                    r7.z = asuint((x0[asuint((asfloat(r7.yyyy)).x)].yyyy)).z;
                }
                else {
                    r7.z = r6.zzzz.z;
                }
                r7.w = ((uint4)((asuint(r4.zzzz) & ~(((0xffffffffu >> ((32u - min(asuint((1u).xxxx), 32u)) & 31u)) & ((0u).xxxx - uint4(min(asuint((1u).xxxx), 32u) != 0u))) << (asuint(r7.yyyy) & 31u))) | ((asuint((1u).xxxx) << (asuint(r7.yyyy) & 31u)) & (((0xffffffffu >> ((32u - min(asuint((1u).xxxx), 32u)) & 31u)) & ((0u).xxxx - uint4(min(asuint((1u).xxxx), 32u) != 0u))) << (asuint(r7.yyyy) & 31u))))).w;
                r8.x = asuint((x0[asuint((asfloat(r7.yyyy)).x)].xxxx)).x;
                precise float4 fxo_tmp_precise_s190 = (asfloat(r8.xxxx) * (256.0f).xxxx);
                uint4 fxo_tmp_ssa_s191 = asuint((fxo_tmp_precise_s190));
                r8.x = fxo_tmp_ssa_s191.x;
                r8.x = asuint((asfloat(uint4(asfloat(r8.xxxx))))).x;
                r8.xyzw = asuint((asfloat(uint4(g_tankMatInfos[asuint(r8.xxxx).x].words[(asuint((0u).xxxx).x >> 2u) + 0u], g_tankMatInfos[asuint(r8.xxxx).x].words[(asuint((0u).xxxx).x >> 2u) + 1u], g_tankMatInfos[asuint(r8.xxxx).x].words[(asuint((0u).xxxx).x >> 2u) + 2u], g_tankMatInfos[asuint(r8.xxxx).x].words[(asuint((0u).xxxx).x >> 2u) + 3u])))).xyzw;
                r9.x = asuint((asfloat(((asint(r6.yyyy) == asint(r8.xxxx))) ? 0xffffffffu : 0u))).x;
                if (asuint((r9.xxxx).x) != 0u) {
                    r9.x = (asint((r6.wwww + (1u).xxxx))).x;
                    r4.z = r7.wwww.z;
                    r6.z = r7.zzzz.z;
                    r7.x = asuint(((0.0f).xxxx)).x;
                    r6.w = r9.xxxx.w;
                    continue;
                }
            }
            else {
                if (asuint((r6.zzzz).x) == 0u) {
                    r7.y = asuint((x0[asuint((asfloat(r7.xxxx)).x)].yyyy)).y;
                }
                else {
                    r7.y = r6.yyyy.y;
                }
                r7.z = ((uint4)((asuint(r3.wwww) & ~(((0xffffffffu >> ((32u - min(asuint((1u).xxxx), 32u)) & 31u)) & ((0u).xxxx - uint4(min(asuint((1u).xxxx), 32u) != 0u))) << (asuint(r7.xxxx) & 31u))) | ((asuint((1u).xxxx) << (asuint(r7.xxxx) & 31u)) & (((0xffffffffu >> ((32u - min(asuint((1u).xxxx), 32u)) & 31u)) & ((0u).xxxx - uint4(min(asuint((1u).xxxx), 32u) != 0u))) << (asuint(r7.xxxx) & 31u))))).z;
                r7.w = asuint((x0[asuint((asfloat(r7.xxxx)).x)].xxxx)).w;
                precise float4 fxo_tmp_precise_s246 = (asfloat(r7.wwww) * (256.0f).xxxx);
                uint4 fxo_tmp_ssa_s247 = asuint((fxo_tmp_precise_s246));
                r7.w = fxo_tmp_ssa_s247.w;
                r7.w = asuint((asfloat(uint4(asfloat(r7.wwww))))).w;
                r8.xyzw = asuint((asfloat(uint4(g_tankMatInfos[asuint(r7.wwww).x].words[(asuint((0u).xxxx).x >> 2u) + 0u], g_tankMatInfos[asuint(r7.wwww).x].words[(asuint((0u).xxxx).x >> 2u) + 1u], g_tankMatInfos[asuint(r7.wwww).x].words[(asuint((0u).xxxx).x >> 2u) + 2u], g_tankMatInfos[asuint(r7.wwww).x].words[(asuint((0u).xxxx).x >> 2u) + 3u])))).xyzw;
                r7.w = asuint((asfloat(((asint(r6.xxxx) == asint(r8.xxxx))) ? 0xffffffffu : 0u))).w;
                if (asuint((r7.wwww).x) != 0u) {
                    r7.w = (asint((r6.zzzz + (1u).xxxx))).w;
                    r3.w = r7.zzzz.w;
                    r6.y = r7.yyyy.y;
                    r6.w = asuint(((0.0f).xxxx)).w;
                    r6.z = r7.wwww.z;
                    continue;
                }
            }
            r9.xyz = ((r8.wwww & uint4(1u, 2u, 8u, 0u))).xyz;
            if (UseHEShell == true) {
                r9.w = asuint((x0[asuint((asfloat(r7.yyyy)).x)].zzzz)).w;
                r9.w = asuint((asuint(asfloat(r9.xxxx)) != 0u ? asfloat(r9.wwww) : (1.0f).xxxx)).w;
            }
            else {
                r7.w = asuint((x0[asuint((asfloat(r7.xxxx)).x)].zzzz)).w;
                r7.w = asuint((asuint(asfloat(r9.xxxx)) != 0u ? asfloat(r7.wwww) : (1.0f).xxxx)).w;
            }
            r9.y = asuint((asfloat(((asint(r9.yyyy) != asint((0u).xxxx))) ? 0xffffffffu : 0u))).y;
            if (UseHEShell == true) {
                r10.x = asuint((asfloat((((1e-05f).xxxx < asfloat(r8.yyyy))) ? 0xffffffffu : 0u))).x;
                r9.y = ((r9.yyyy & r10.xxxx)).y;
                r10.y = asuint((asfloat(((float4(g_normalizationAngle, g_ricochetAngleCos, g_shellJetLossPPByDist, asfloat((g_shellMayRicochet) ? 0xffffffffu : 0u)).yyyy >= asfloat(r9.wwww))) ? 0xffffffffu : 0u))).y;
            }
            else {
                r9.w = asuint((asfloat((((1e-05f).xxxx < asfloat(r8.yyyy))) ? 0xffffffffu : 0u))).w;
                r9.y = ((r9.wwww & r9.yyyy)).y;
                r10.x = asuint((asfloat(((float4(g_normalizationAngle, g_ricochetAngleCos, g_shellJetLossPPByDist, asfloat((g_shellMayRicochet) ? 0xffffffffu : 0u)).yyyy >= asfloat(r7.wwww))) ? 0xffffffffu : 0u))).x;
            }
            r9.z = asuint((asfloat(((asint(r9.zzzz) == asint((0u).xxxx))) ? 0xffffffffu : 0u))).z;
            r9.z = ((uint4)((asuint(r0.zzzz) | asuint(r9.zzzz)))).z;
            if (UseHEShell == true) {
                precise float4 fxo_tmp_precise_s192 = (asfloat(r8.yyyy) * (3.0f).xxxx);
                uint4 fxo_tmp_ssa_s193 = asuint((fxo_tmp_precise_s192));
                r10.z = fxo_tmp_ssa_s193.z;
                r10.z = asuint((asfloat(((asfloat(r10.zzzz) >= float4(g_desatAmount, g_shellCaliber, 0.0f, 0.0f).yyyy)) ? 0xffffffffu : 0u))).z;
                r9.z = ((uint4)((asuint(r9.zzzz) | asuint(r10.zzzz)))).z;
                r9.z = ((r9.zzzz & r10.yyyy)).z;
            }
            else {
                precise float4 fxo_tmp_precise_s248 = (asfloat(r8.yyyy) * (3.0f).xxxx);
                uint4 fxo_tmp_ssa_s249 = asuint((fxo_tmp_precise_s248));
                r10.y = fxo_tmp_ssa_s249.y;
                r10.y = asuint((asfloat(((asfloat(r10.yyyy) >= float4(g_desatAmount, g_shellCaliber, 0.0f, 0.0f).yyyy)) ? 0xffffffffu : 0u))).y;
                r9.z = ((uint4)((asuint(r9.zzzz) | asuint(r10.yyyy)))).z;
                r9.z = ((r9.zzzz & r10.xxxx)).z;
            }
            r9.y = ((r9.zzzz & r9.yyyy)).y;
            if (UseHEShell == true) {
                r9.z = ((uint4)(~asuint(r4.wwww))).z;
            }
            else {
                r9.z = ((uint4)(~asuint(r4.zzzz))).z;
            }
            r9.y = ((r9.zzzz & r9.yyyy)).y;
            if (asuint((r9.yyyy).x) != 0u) {
                r5.xyz = asuint((float4(g_ricochetColor.x, g_ricochetColor.y, g_ricochetColor.z, g_ricochetColor.w).xyzx)).xyz;
                if (UseHEShell == true) {
                    r7.x = asuint(((asfloat(4294967295u)).xxxx)).x;
                }
                else {
                    r6.w = asuint(((asfloat(4294967295u)).xxxx)).w;
                }
                break;
            }
            if (UseHEShell == true) {
                r9.z = asuint((x0[asuint((asfloat(r7.yyyy)).x)].yyyy)).z;
                precise float4 fxo_tmp_precise_s194 = ((-asfloat(r7.zzzz)) + asfloat(r9.zzzz));
                uint4 fxo_tmp_ssa_s195 = asuint((fxo_tmp_precise_s194));
                r9.z = fxo_tmp_ssa_s195.z;
                precise float4 fxo_tmp_precise_s196 = (asfloat(r9.zzzz) + (0.1f).xxxx);
                uint4 fxo_tmp_ssa_s197 = asuint((fxo_tmp_precise_s196));
                r9.z = fxo_tmp_ssa_s197.z;
                precise float4 fxo_tmp_precise_s198 = ((-asfloat(r5.wwww)) + asfloat(r9.zzzz));
                uint4 fxo_tmp_ssa_s199 = asuint((fxo_tmp_precise_s198));
                r10.y = fxo_tmp_ssa_s199.y;
                r10.z = asuint((asfloat((((0.0f).xxxx < asfloat(r10.yyyy))) ? 0xffffffffu : 0u))).z;
                r10.z = ((r4.wwww & r10.zzzz)).z;
                precise float4 fxo_tmp_precise_s200 = mad((-asfloat(r10.yyyy)), float4(g_normalizationAngle, g_ricochetAngleCos, g_shellJetLossPPByDist, asfloat((g_shellMayRicochet) ? 0xffffffffu : 0u)).zzzz, (1.0f).xxxx);
                uint4 fxo_tmp_ssa_s201 = asuint((fxo_tmp_precise_s200));
                r10.y = fxo_tmp_ssa_s201.y;
                r10.y = asuint((asuint(asfloat(r10.zzzz)) != 0u ? asfloat(r10.yyyy) : (1.0f).xxxx)).y;
                precise float4 fxo_tmp_precise_s202 = (asfloat(r6.xxxx) * asfloat(r10.yyyy));
                uint4 fxo_tmp_ssa_s203 = asuint((fxo_tmp_precise_s202));
                r10.z = fxo_tmp_ssa_s203.z;
                r10.w = asuint((asfloat(((asfloat(r9.wwww) < (1.0f).xxxx)) ? 0xffffffffu : 0u))).w;
                r10.w = ((r3.zzzz & r10.wwww)).w;
                r11.x = ((r8.wwww & (16u).xxxx)).x;
                r11.x = asuint((asfloat(((asint(r11.xxxx) != asint((0u).xxxx))) ? 0xffffffffu : 0u))).x;
                r10.x = ((r10.xxxx & r11.xxxx)).x;
                precise float4 fxo_tmp_precise_s204 = (asfloat(r8.yyyy) + asfloat(r8.yyyy));
                uint4 fxo_tmp_ssa_s205 = asuint((fxo_tmp_precise_s204));
                r11.x = fxo_tmp_ssa_s205.x;
                r11.y = asuint((asfloat(((asfloat(r11.xxxx) < float4(g_desatAmount, g_shellCaliber, 0.0f, 0.0f).yyyy)) ? 0xffffffffu : 0u))).y;
                r10.x = ((r10.xxxx & r11.yyyy)).x;
                precise float4 fxo_tmp_precise_s206 = (asfloat(r2.wwww) / asfloat(r11.xxxx));
                uint4 fxo_tmp_ssa_s207 = asuint((fxo_tmp_precise_s206));
                r11.x = fxo_tmp_ssa_s207.x;
                r10.x = asuint((asuint(asfloat(r10.xxxx)) != 0u ? asfloat(r11.xxxx) : (1.0f).xxxx)).x;
                precise float4 fxo_tmp_precise_s208 = ((-abs(asfloat(r9.wwww))) + (1.0f).xxxx);
                uint4 fxo_tmp_ssa_s209 = asuint((fxo_tmp_precise_s208));
                r11.x = fxo_tmp_ssa_s209.x;
                r11.x = asuint((sqrt(asfloat(r11.xxxx)))).x;
                precise float4 fxo_tmp_precise_s210 = mad(abs(asfloat(r9.wwww)), (-0.0187293f).xxxx, (0.074261f).xxxx);
                uint4 fxo_tmp_ssa_s211 = asuint((fxo_tmp_precise_s210));
                r11.y = fxo_tmp_ssa_s211.y;
                precise float4 fxo_tmp_precise_s212 = mad(asfloat(r11.yyyy), abs(asfloat(r9.wwww)), (-0.2121144f).xxxx);
                uint4 fxo_tmp_ssa_s213 = asuint((fxo_tmp_precise_s212));
                r11.y = fxo_tmp_ssa_s213.y;
                precise float4 fxo_tmp_precise_s214 = mad(asfloat(r11.yyyy), abs(asfloat(r9.wwww)), (1.5707288f).xxxx);
                uint4 fxo_tmp_ssa_s215 = asuint((fxo_tmp_precise_s214));
                r11.y = fxo_tmp_ssa_s215.y;
                precise float4 fxo_tmp_precise_s216 = (asfloat(r11.xxxx) * asfloat(r11.yyyy));
                uint4 fxo_tmp_ssa_s217 = asuint((fxo_tmp_precise_s216));
                r11.z = fxo_tmp_ssa_s217.z;
                precise float4 fxo_tmp_precise_s218 = mad(asfloat(r11.zzzz), (-2.0f).xxxx, (3.1415927f).xxxx);
                uint4 fxo_tmp_ssa_s219 = asuint((fxo_tmp_precise_s218));
                r11.z = fxo_tmp_ssa_s219.z;
                r11.w = asuint((asfloat(((asfloat(r9.wwww) < (-asfloat(r9.wwww)))) ? 0xffffffffu : 0u))).w;
                r11.z = ((r11.wwww & r11.zzzz)).z;
                precise float4 fxo_tmp_precise_s220 = mad(asfloat(r11.yyyy), asfloat(r11.xxxx), asfloat(r11.zzzz));
                uint4 fxo_tmp_ssa_s221 = asuint((fxo_tmp_precise_s220));
                r11.x = fxo_tmp_ssa_s221.x;
                precise float4 fxo_tmp_precise_s222 = mad((-float4(g_normalizationAngle, g_ricochetAngleCos, g_shellJetLossPPByDist, asfloat((g_shellMayRicochet) ? 0xffffffffu : 0u)).xxxx), asfloat(r10.xxxx), asfloat(r11.xxxx));
                uint4 fxo_tmp_ssa_s223 = asuint((fxo_tmp_precise_s222));
                r10.x = fxo_tmp_ssa_s223.x;
                r10.x = asuint((min(asfloat(r10.xxxx), (1.5707963f).xxxx))).x;
                r11.x = asuint((asfloat(((asfloat(r10.xxxx) < (1e-05f).xxxx)) ? 0xffffffffu : 0u))).x;
                r10.x = asuint((cos(asfloat(r10.xxxx)))).x;
                r10.x = asuint((asuint(asfloat(r11.xxxx)) != 0u ? (1.0f).xxxx : asfloat(r10.xxxx))).x;
                r9.w = asuint((asuint(asfloat(r10.wwww)) != 0u ? asfloat(r10.xxxx) : asfloat(r9.wwww))).w;
                r9.w = asuint((max(asfloat(r9.wwww), (1e-05f).xxxx))).w;
                precise float4 fxo_tmp_precise_s224 = (asfloat(r8.yyyy) / asfloat(r9.wwww));
                uint4 fxo_tmp_ssa_s225 = asuint((fxo_tmp_precise_s224));
                r9.w = fxo_tmp_ssa_s225.w;
                r9.x = asuint((asuint(asfloat(r9.xxxx)) != 0u ? asfloat(r9.wwww) : asfloat(r8.yyyy))).x;
            }
            else {
                r9.z = asuint((x0[asuint((asfloat(r7.xxxx)).x)].yyyy)).z;
                precise float4 fxo_tmp_precise_s250 = ((-asfloat(r7.yyyy)) + asfloat(r9.zzzz));
                uint4 fxo_tmp_ssa_s251 = asuint((fxo_tmp_precise_s250));
                r9.z = fxo_tmp_ssa_s251.z;
                precise float4 fxo_tmp_precise_s252 = (asfloat(r9.zzzz) + (0.1f).xxxx);
                uint4 fxo_tmp_ssa_s253 = asuint((fxo_tmp_precise_s252));
                r9.z = fxo_tmp_ssa_s253.z;
                precise float4 fxo_tmp_precise_s254 = ((-asfloat(r4.wwww)) + asfloat(r9.zzzz));
                uint4 fxo_tmp_ssa_s255 = asuint((fxo_tmp_precise_s254));
                r10.x = fxo_tmp_ssa_s255.x;
                r10.y = asuint((asfloat((((0.0f).xxxx < asfloat(r10.xxxx))) ? 0xffffffffu : 0u))).y;
                r10.y = ((r4.zzzz & r10.yyyy)).y;
                precise float4 fxo_tmp_precise_s256 = mad((-asfloat(r10.xxxx)), float4(g_normalizationAngle, g_ricochetAngleCos, g_shellJetLossPPByDist, asfloat((g_shellMayRicochet) ? 0xffffffffu : 0u)).zzzz, (1.0f).xxxx);
                uint4 fxo_tmp_ssa_s257 = asuint((fxo_tmp_precise_s256));
                r10.x = fxo_tmp_ssa_s257.x;
                r10.x = asuint((asuint(asfloat(r10.yyyy)) != 0u ? asfloat(r10.xxxx) : (1.0f).xxxx)).x;
                r10.y = asuint((asfloat(((asfloat(r7.wwww) < (1.0f).xxxx)) ? 0xffffffffu : 0u))).y;
                r10.y = ((r3.yyyy & r10.yyyy)).y;
                r10.z = ((r8.wwww & (16u).xxxx)).z;
                r10.z = asuint((asfloat(((asint(r10.zzzz) != asint((0u).xxxx))) ? 0xffffffffu : 0u))).z;
                r9.w = ((r9.wwww & r10.zzzz)).w;
                precise float4 fxo_tmp_precise_s258 = (asfloat(r8.yyyy) + asfloat(r8.yyyy));
                uint4 fxo_tmp_ssa_s259 = asuint((fxo_tmp_precise_s258));
                r10.z = fxo_tmp_ssa_s259.z;
                r10.w = asuint((asfloat(((asfloat(r10.zzzz) < float4(g_desatAmount, g_shellCaliber, 0.0f, 0.0f).yyyy)) ? 0xffffffffu : 0u))).w;
                r9.w = ((r9.wwww & r10.wwww)).w;
                precise float4 fxo_tmp_precise_s260 = (asfloat(r2.wwww) / asfloat(r10.zzzz));
                uint4 fxo_tmp_ssa_s261 = asuint((fxo_tmp_precise_s260));
                r10.z = fxo_tmp_ssa_s261.z;
                r9.w = asuint((asuint(asfloat(r9.wwww)) != 0u ? asfloat(r10.zzzz) : (1.0f).xxxx)).w;
                precise float4 fxo_tmp_precise_s262 = ((-abs(asfloat(r7.wwww))) + (1.0f).xxxx);
                uint4 fxo_tmp_ssa_s263 = asuint((fxo_tmp_precise_s262));
                r10.z = fxo_tmp_ssa_s263.z;
                r10.z = asuint((sqrt(asfloat(r10.zzzz)))).z;
                precise float4 fxo_tmp_precise_s264 = mad(abs(asfloat(r7.wwww)), (-0.0187293f).xxxx, (0.074261f).xxxx);
                uint4 fxo_tmp_ssa_s265 = asuint((fxo_tmp_precise_s264));
                r10.w = fxo_tmp_ssa_s265.w;
                precise float4 fxo_tmp_precise_s266 = mad(asfloat(r10.wwww), abs(asfloat(r7.wwww)), (-0.2121144f).xxxx);
                uint4 fxo_tmp_ssa_s267 = asuint((fxo_tmp_precise_s266));
                r10.w = fxo_tmp_ssa_s267.w;
                precise float4 fxo_tmp_precise_s268 = mad(asfloat(r10.wwww), abs(asfloat(r7.wwww)), (1.5707288f).xxxx);
                uint4 fxo_tmp_ssa_s269 = asuint((fxo_tmp_precise_s268));
                r10.w = fxo_tmp_ssa_s269.w;
                precise float4 fxo_tmp_precise_s270 = (asfloat(r10.zzzz) * asfloat(r10.wwww));
                uint4 fxo_tmp_ssa_s271 = asuint((fxo_tmp_precise_s270));
                r11.x = fxo_tmp_ssa_s271.x;
                precise float4 fxo_tmp_precise_s272 = mad(asfloat(r11.xxxx), (-2.0f).xxxx, (3.1415927f).xxxx);
                uint4 fxo_tmp_ssa_s273 = asuint((fxo_tmp_precise_s272));
                r11.x = fxo_tmp_ssa_s273.x;
                r11.y = asuint((asfloat(((asfloat(r7.wwww) < (-asfloat(r7.wwww)))) ? 0xffffffffu : 0u))).y;
                r11.x = ((r11.yyyy & r11.xxxx)).x;
                precise float4 fxo_tmp_precise_s274 = mad(asfloat(r10.wwww), asfloat(r10.zzzz), asfloat(r11.xxxx));
                uint4 fxo_tmp_ssa_s275 = asuint((fxo_tmp_precise_s274));
                r10.z = fxo_tmp_ssa_s275.z;
                precise float4 fxo_tmp_precise_s276 = mad((-float4(g_normalizationAngle, g_ricochetAngleCos, g_shellJetLossPPByDist, asfloat((g_shellMayRicochet) ? 0xffffffffu : 0u)).xxxx), asfloat(r9.wwww), asfloat(r10.zzzz));
                uint4 fxo_tmp_ssa_s277 = asuint((fxo_tmp_precise_s276));
                r9.w = fxo_tmp_ssa_s277.w;
                r9.w = asuint((min(asfloat(r9.wwww), (1.5707963f).xxxx))).w;
                r10.z = asuint((asfloat(((asfloat(r9.wwww) < (1e-05f).xxxx)) ? 0xffffffffu : 0u))).z;
                r9.w = asuint((cos(asfloat(r9.wwww)))).w;
                r9.w = asuint((asuint(asfloat(r10.zzzz)) != 0u ? (1.0f).xxxx : asfloat(r9.wwww))).w;
                r7.w = asuint((asuint(asfloat(r10.yyyy)) != 0u ? asfloat(r9.wwww) : asfloat(r7.wwww))).w;
                r7.w = asuint((max(asfloat(r7.wwww), (1e-05f).xxxx))).w;
                precise float4 fxo_tmp_precise_s278 = (asfloat(r8.yyyy) / asfloat(r7.wwww));
                uint4 fxo_tmp_ssa_s279 = asuint((fxo_tmp_precise_s278));
                r7.w = fxo_tmp_ssa_s279.w;
                r7.w = asuint((asuint(asfloat(r9.xxxx)) != 0u ? asfloat(r7.wwww) : asfloat(r8.yyyy))).w;
            }
            r8.z = asuint((asfloat((((1e-05f).xxxx < asfloat(r8.zzzz))) ? 0xffffffffu : 0u))).z;
            if (asuint((r8.zzzz).x) != 0u) {
                if (UseHEShell == true) {
                    precise float4 fxo_tmp_precise_s230 = mad(asfloat(r6.xxxx), asfloat(r10.yyyy), (-asfloat(r9.xxxx)));
                    uint4 fxo_tmp_ssa_s231 = asuint((fxo_tmp_precise_s230));
                    r9.w = fxo_tmp_ssa_s231.w;
                    precise float4 fxo_tmp_precise_s232 = mad(asfloat(r9.wwww), asfloat(r3.xxxx), (1.0f).xxxx);
                    uint4 fxo_tmp_ssa_s233 = asuint((fxo_tmp_precise_s232));
                    r9.w = fxo_tmp_ssa_s233.w;
                    precise float4 fxo_tmp_precise_s234 = mad(asfloat(r9.wwww), (2.0f).xxxx, (-1.5f).xxxx);
                    uint4 fxo_tmp_ssa_s235 = asuint((fxo_tmp_precise_s234));
                    r4.x = fxo_tmp_ssa_s235.x;
                }
                else {
                    precise float4 fxo_tmp_precise_s284 = mad(asfloat(r5.wwww), asfloat(r10.xxxx), (-asfloat(r7.wwww)));
                    uint4 fxo_tmp_ssa_s285 = asuint((fxo_tmp_precise_s284));
                    r9.x = fxo_tmp_ssa_s285.x;
                    precise float4 fxo_tmp_precise_s286 = mad(asfloat(r9.xxxx), asfloat(r3.xxxx), (1.0f).xxxx);
                    uint4 fxo_tmp_ssa_s287 = asuint((fxo_tmp_precise_s286));
                    r9.x = fxo_tmp_ssa_s287.x;
                    precise float4 fxo_tmp_precise_s288 = mad(asfloat(r9.xxxx), (2.0f).xxxx, (-1.5f).xxxx);
                    uint4 fxo_tmp_ssa_s289 = asuint((fxo_tmp_precise_s288));
                    r4.x = fxo_tmp_ssa_s289.x;
                }
                r5.xyz = asuint((tex2Dlod(g_penetrationArmorSampler, float4(asfloat(r4.xyxx).xy, 0.0f, (0.0f).xxxx.x)).xyzw)).xyz;
                if (UseHEShell == true) {
                    r7.x = asuint(((asfloat(4294967295u)).xxxx)).x;
                }
                else {
                    r6.w = asuint(((asfloat(4294967295u)).xxxx)).w;
                }
                break;
            }
            if (UseHEShell == true) {
                precise float4 fxo_tmp_precise_s226 = mad((-asfloat(r9.xxxx)), (3.0f).xxxx, asfloat(r10.zzzz));
                uint4 fxo_tmp_ssa_s227 = asuint((fxo_tmp_precise_s226));
                r4.x = fxo_tmp_ssa_s227.x;
                r6.x = ((r3.yyyy & r4.xxxx)).x;
            }
            else {
                precise float4 fxo_tmp_precise_s280 = mad(asfloat(r5.wwww), asfloat(r10.xxxx), (-asfloat(r7.wwww)));
                uint4 fxo_tmp_ssa_s281 = asuint((fxo_tmp_precise_s280));
                r5.w = fxo_tmp_ssa_s281.w;
            }
            r4.x = ((r8.wwww & (4u).xxxx)).x;
            if (UseHEShell == true) {
                r6.y = asuint((asuint(asfloat(r4.xxxx)) != 0u ? asfloat(r8.xxxx) : asfloat(r6.yyyy))).y;
                precise float4 fxo_tmp_precise_s228 = mad(asfloat(r8.yyyy), (0.001f).xxxx, asfloat(r9.zzzz));
                uint4 fxo_tmp_ssa_s229 = asuint((fxo_tmp_precise_s228));
                r4.x = fxo_tmp_ssa_s229.x;
                r5.w = ((r3.wwww & r4.xxxx)).w;
                r4.w = r3.wwww.w;
                r7.x = ((uint4)((asuint(r9.yyyy) | asuint(r8.zzzz)))).x;
                r4.z = r7.wwww.z;
                r6.z = r7.zzzz.z;
                r6.w = (asint((r6.wwww + (1u).xxxx))).w;
            }
            else {
                r6.x = asuint((asuint(asfloat(r4.xxxx)) != 0u ? asfloat(r8.xxxx) : asfloat(r6.xxxx))).x;
                precise float4 fxo_tmp_precise_s282 = mad(asfloat(r8.yyyy), (0.001f).xxxx, asfloat(r9.zzzz));
                uint4 fxo_tmp_ssa_s283 = asuint((fxo_tmp_precise_s282));
                r4.x = fxo_tmp_ssa_s283.x;
                r4.w = ((r3.zzzz & r4.xxxx)).w;
                r4.z = r3.zzzz.z;
                r6.w = ((uint4)((asuint(r9.yyyy) | asuint(r8.zzzz)))).w;
                r3.w = r7.zzzz.w;
                r6.y = r7.yyyy.y;
                r6.z = (asint((r6.zzzz + (1u).xxxx))).z;
            }
            r5.xyz = asuint((float4(0.0f, 0.0f, 0.0f, 0.0f))).xyz;
        }
        precise float4 fxo_tmp_precise_s18 = mad(asfloat(r0.xxxy), float4(g_DRRParams.x, g_DRRParams.y, g_DRRParams.z, g_DRRParams.w).xxxy, float4(g_screen.x, g_screen.y, g_screen.z, g_screen.w).zzzw);
        uint4 fxo_tmp_ssa_s19 = asuint((fxo_tmp_precise_s18));
        precise float4 fxo_tmp_precise_s20 = (asfloat(r2.xyzx) + float4(-0.5f, -0.5f, -0.5f, 0.0f));
        uint4 fxo_tmp_ssa_s21 = asuint((fxo_tmp_precise_s20));
        uint4 fxo_tmp_expr_s22 = asuint(fxo_tmp_ssa_s21);
        uint4 fxo_tmp_expr_s23 = uint4(fxo_tmp_expr_s22.x, fxo_tmp_expr_s22.y, fxo_tmp_expr_s22.z, fxo_tmp_expr_s22.x);
        precise float4 fxo_tmp_precise_s24 = (asfloat(fxo_tmp_expr_s23) + asfloat(fxo_tmp_expr_s23));
        uint4 fxo_tmp_ssa_s25 = asuint((fxo_tmp_precise_s24));
        uint4 fxo_tmp_ssa_s26 = asuint((g_armorSRV.SampleLevel(SS_FILTER_POINT_shared, asfloat(uint4(asuint(fxo_tmp_ssa_s19).x, r1.y, asuint(fxo_tmp_ssa_s19).x, asuint(fxo_tmp_ssa_s19).x)).xy, (0.0f).xxxx.x).xyzw));
        precise float4 fxo_tmp_precise_s27 = (asfloat(uint4(fxo_tmp_ssa_s26.x, fxo_tmp_ssa_s26.y, fxo_tmp_ssa_s26.z, fxo_tmp_ssa_s26.x)) + float4(-0.5f, -0.5f, -0.5f, 0.0f));
        uint4 fxo_tmp_ssa_s28 = asuint((fxo_tmp_precise_s27));
        uint4 fxo_tmp_expr_s29 = asuint(fxo_tmp_ssa_s28);
        uint4 fxo_tmp_expr_s30 = uint4(fxo_tmp_expr_s29.x, fxo_tmp_expr_s29.y, fxo_tmp_expr_s29.z, fxo_tmp_expr_s29.x);
        precise float4 fxo_tmp_precise_s31 = (asfloat(fxo_tmp_expr_s30) + asfloat(fxo_tmp_expr_s30));
        uint4 fxo_tmp_ssa_s32 = asuint((fxo_tmp_precise_s31));
        uint4 fxo_tmp_ssa_s33 = asuint((g_armorSRV.SampleLevel(SS_FILTER_POINT_shared, asfloat(uint4(r1.z, asuint(fxo_tmp_ssa_s19).w, r1.z, r1.z)).xy, (0.0f).xxxx.x).xyzw));
        precise float4 fxo_tmp_precise_s34 = (asfloat(uint4(fxo_tmp_ssa_s33.x, fxo_tmp_ssa_s33.y, fxo_tmp_ssa_s33.z, fxo_tmp_ssa_s33.x)) + float4(-0.5f, -0.5f, -0.5f, 0.0f));
        uint4 fxo_tmp_ssa_s35 = asuint((fxo_tmp_precise_s34));
        uint4 fxo_tmp_expr_s36 = asuint(fxo_tmp_ssa_s35);
        uint4 fxo_tmp_expr_s37 = uint4(fxo_tmp_expr_s36.x, fxo_tmp_expr_s36.y, fxo_tmp_expr_s36.z, fxo_tmp_expr_s36.x);
        precise float4 fxo_tmp_precise_s38 = (asfloat(fxo_tmp_expr_s37) + asfloat(fxo_tmp_expr_s37));
        uint4 fxo_tmp_ssa_s39 = asuint((fxo_tmp_precise_s38));
        uint4 fxo_expr_6 = asuint(fxo_tmp_ssa_s25);
        uint4 fxo_tmp_expr_s41 = asuint(fxo_tmp_ssa_s32);
        uint4 fxo_expr_8 = asuint(fxo_tmp_ssa_s25);
        uint4 fxo_tmp_expr_s42 = asuint(fxo_tmp_ssa_s39);
        uint4 fxo_expr_10 = uint4(fxo_expr_6.x, fxo_expr_6.y, fxo_expr_6.z, fxo_expr_6.x);
        uint4 fxo_tmp_expr_s44 = uint4(fxo_tmp_expr_s41.x, fxo_tmp_expr_s41.y, fxo_tmp_expr_s41.z, fxo_tmp_expr_s41.x);
        precise float4 fxo_expr_12 = dot(asfloat(fxo_expr_10).xyz, asfloat(fxo_tmp_expr_s44).xyz).xxxx;
        uint4 fxo_expr_13 = uint4(fxo_expr_8.x, fxo_expr_8.y, fxo_expr_8.z, fxo_expr_8.x);
        uint4 fxo_tmp_expr_s46 = uint4(fxo_tmp_expr_s42.x, fxo_tmp_expr_s42.y, fxo_tmp_expr_s42.z, fxo_tmp_expr_s42.x);
        precise float4 fxo_expr_15 = dot(asfloat(fxo_expr_13).xyz, asfloat(fxo_tmp_expr_s46).xyz).xxxx;
        if (UseHEShell == true) {
            precise float4 fxo_precise_1374 = mad(asfloat(uint4(asuint(fxo_expr_12).w, asuint(fxo_expr_12).w, asuint(fxo_expr_12).w, asuint(fxo_expr_12).w)), asfloat(uint4(asuint(fxo_expr_15).w, asuint(fxo_expr_15).w, asuint(fxo_expr_15).w, asuint(fxo_expr_15).w)), (0.1f).xxxx);
            uint4 fxo_ssa_1374_0 = asuint((fxo_precise_1374));
            uint4 fxo_expr_16 = asuint(fxo_ssa_1374_0);
            uint4 fxo_expr_17 = uint4(fxo_expr_16.w, fxo_expr_16.w, fxo_expr_16.w, fxo_expr_16.w);
            precise float4 fxo_precise_1383 = (asfloat(fxo_expr_17) * asfloat(fxo_expr_17));
            uint4 fxo_ssa_1383_0 = asuint((fxo_precise_1383));
            uint fxo_expr_18 = asuint(fxo_ssa_1383_0).w;
            uint4 fxo_ssa_1390_0 = asuint((min(asfloat(uint4(fxo_expr_18, fxo_expr_18, fxo_expr_18, fxo_expr_18)), (1.0f).xxxx)));
            precise float4 fxo_precise_1397 = ((-asfloat(uint4(fxo_ssa_1390_0.w, fxo_ssa_1390_0.w, fxo_ssa_1390_0.w, fxo_ssa_1390_0.w))) + (1.0f).xxxx);
            uint4 fxo_ssa_1397_0 = asuint((fxo_precise_1397));
            uint4 fxo_tmp_ssa_s58 = asuint((g_armorDepth.SampleLevel(SS_FILTER_POINT_shared, asfloat(uint4(r1.z, r1.y, r1.z, r1.z)).xy, (0.0f).xxxx.x).yzwx));
            precise float4 fxo_tmp_precise_s59 = ((-asfloat(uint4(fxo_tmp_ssa_s58.w, fxo_tmp_ssa_s58.w, fxo_tmp_ssa_s58.w, fxo_tmp_ssa_s58.w))) + (1.0f).xxxx);
            uint4 fxo_tmp_ssa_s60 = asuint((fxo_tmp_precise_s59));
            precise float4 fxo_tmp_expr_s61 = float4(g_farNearPlane.x, g_farNearPlane.y, g_farNearPlane.z, g_farNearPlane.w);
            precise float4 fxo_tmp_precise_s62 = ((-fxo_tmp_expr_s61.xxxx) + fxo_tmp_expr_s61.zzzz);
            uint4 fxo_tmp_ssa_s63 = asuint((fxo_tmp_precise_s62));
            uint fxo_tmp_expr_s64 = asuint(fxo_tmp_ssa_s60).w;
            uint fxo_expr_21 = asuint(fxo_tmp_ssa_s63).x;
            precise float4 fxo_precise_1436 = mad(asfloat(uint4(fxo_tmp_expr_s64, fxo_tmp_expr_s64, fxo_tmp_expr_s64, fxo_tmp_expr_s64)), asfloat(uint4(fxo_expr_21, fxo_expr_21, fxo_expr_21, fxo_expr_21)), float4(g_farNearPlane.x, g_farNearPlane.y, g_farNearPlane.z, g_farNearPlane.w).xxxx);
            uint4 fxo_ssa_1436_0 = asuint((fxo_precise_1436));
            uint fxo_expr_22 = asuint(fxo_ssa_1436_0).w;
            precise float4 fxo_precise_1446 = (float4(g_farNearPlane.x, g_farNearPlane.y, g_farNearPlane.z, g_farNearPlane.w).zzzz / asfloat(uint4(fxo_expr_22, fxo_expr_22, fxo_expr_22, fxo_expr_22)));
            uint4 fxo_ssa_1446_0 = asuint((fxo_precise_1446));
            uint4 fxo_tmp_ssa_s71 = asuint((g_armorDepth.SampleLevel(SS_FILTER_POINT_shared, asfloat(uint4(asuint(fxo_tmp_ssa_s19).x, r1.y, asuint(fxo_tmp_ssa_s19).x, asuint(fxo_tmp_ssa_s19).x)).xy, (0.0f).xxxx.x).xyzw));
            precise float4 fxo_tmp_precise_s72 = ((-asfloat(uint4(fxo_tmp_ssa_s71.x, fxo_tmp_ssa_s71.x, fxo_tmp_ssa_s71.x, fxo_tmp_ssa_s71.x))) + (1.0f).xxxx);
            uint4 fxo_tmp_ssa_s73 = asuint((fxo_tmp_precise_s72));
            uint fxo_tmp_expr_s74 = asuint(fxo_tmp_ssa_s73).x;
            uint fxo_expr_24 = asuint(fxo_tmp_ssa_s63).x;
            precise float4 fxo_precise_1475 = mad(asfloat(uint4(fxo_tmp_expr_s74, fxo_tmp_expr_s74, fxo_tmp_expr_s74, fxo_tmp_expr_s74)), asfloat(uint4(fxo_expr_24, fxo_expr_24, fxo_expr_24, fxo_expr_24)), float4(g_farNearPlane.x, g_farNearPlane.y, g_farNearPlane.z, g_farNearPlane.w).xxxx);
            uint4 fxo_ssa_1475_0 = asuint((fxo_precise_1475));
            uint fxo_expr_25 = asuint(fxo_ssa_1475_0).x;
            precise float4 fxo_precise_1485 = (float4(g_farNearPlane.x, g_farNearPlane.y, g_farNearPlane.z, g_farNearPlane.w).zzzz / asfloat(uint4(fxo_expr_25, fxo_expr_25, fxo_expr_25, fxo_expr_25)));
            uint4 fxo_ssa_1485_0 = asuint((fxo_precise_1485));
            uint4 fxo_tmp_ssa_s80 = asuint((g_armorDepth.SampleLevel(SS_FILTER_POINT_shared, asfloat(uint4(r1.z, asuint(fxo_tmp_ssa_s19).w, r1.z, r1.z)).xy, (0.0f).xxxx.x).yzwx));
            precise float4 fxo_tmp_precise_s81 = ((-asfloat(uint4(fxo_tmp_ssa_s80.w, fxo_tmp_ssa_s80.w, fxo_tmp_ssa_s80.w, fxo_tmp_ssa_s80.w))) + (1.0f).xxxx);
            uint4 fxo_tmp_ssa_s82 = asuint((fxo_tmp_precise_s81));
            uint fxo_tmp_expr_s83 = asuint(fxo_tmp_ssa_s82).w;
            uint fxo_expr_27 = asuint(fxo_tmp_ssa_s63).x;
            precise float4 fxo_precise_1514 = mad(asfloat(uint4(fxo_tmp_expr_s83, fxo_tmp_expr_s83, fxo_tmp_expr_s83, fxo_tmp_expr_s83)), asfloat(uint4(fxo_expr_27, fxo_expr_27, fxo_expr_27, fxo_expr_27)), float4(g_farNearPlane.x, g_farNearPlane.y, g_farNearPlane.z, g_farNearPlane.w).xxxx);
            uint4 fxo_ssa_1514_0 = asuint((fxo_precise_1514));
            uint fxo_expr_28 = asuint(fxo_ssa_1514_0).w;
            precise float4 fxo_precise_1524 = (float4(g_farNearPlane.x, g_farNearPlane.y, g_farNearPlane.z, g_farNearPlane.w).zzzz / asfloat(uint4(fxo_expr_28, fxo_expr_28, fxo_expr_28, fxo_expr_28)));
            uint4 fxo_ssa_1524_0 = asuint((fxo_precise_1524));
            uint fxo_expr_29 = asuint(fxo_ssa_1446_0).w;
            precise float4 fxo_precise_1532 = ((-asfloat(uint4(fxo_expr_29, fxo_expr_29, fxo_expr_29, fxo_expr_29))) + asfloat(uint4(asuint(fxo_ssa_1485_0).x, asuint(fxo_ssa_1485_0).x, asuint(fxo_ssa_1485_0).x, asuint(fxo_ssa_1524_0).w)));
            uint4 fxo_ssa_1532_0 = asuint((fxo_precise_1532));
            uint4 fxo_expr_30 = asuint(fxo_ssa_1532_0);
            precise float4 fxo_precise_1540 = (abs(asfloat(uint4(fxo_expr_30.w, fxo_expr_30.w, fxo_expr_30.w, fxo_expr_30.w))) + abs(asfloat(uint4(fxo_expr_30.x, fxo_expr_30.x, fxo_expr_30.x, fxo_expr_30.x))));
            uint4 fxo_ssa_1540_0 = asuint((fxo_precise_1540));
            precise float4 fxo_tmp_precise_s95 = (asfloat(uint4(r1.z, r1.y, r1.z, r1.z)) / float4(g_DRRParams.x, g_DRRParams.y, g_DRRParams.z, g_DRRParams.w).xyxx);
            uint4 fxo_tmp_ssa_s96 = asuint((fxo_tmp_precise_s95));
            precise float4 fxo_tmp_precise_s97 = ((-float4(g_cameraDirsVS[0][0], g_cameraDirsVS[0][1], g_cameraDirsVS[0][2], g_cameraDirsVS[0][3])) + float4(g_cameraDirsVS[1][0], g_cameraDirsVS[1][1], g_cameraDirsVS[1][2], g_cameraDirsVS[1][3]));
            uint fxo_tmp_expr_s98 = asuint(fxo_tmp_ssa_s96).y;
            precise float4 fxo_tmp_precise_s99 = mad(asfloat(uint4(fxo_tmp_expr_s98, fxo_tmp_expr_s98, fxo_tmp_expr_s98, fxo_tmp_expr_s98)), fxo_tmp_precise_s97, float4(g_cameraDirsVS[0][0], g_cameraDirsVS[0][1], g_cameraDirsVS[0][2], g_cameraDirsVS[0][3]));
            precise float4 fxo_tmp_precise_s100 = ((-fxo_tmp_precise_s99.xxyx) + fxo_tmp_precise_s99.zzwz);
            uint4 fxo_tmp_ssa_s101 = asuint((fxo_tmp_precise_s100));
            uint fxo_tmp_expr_s102 = asuint(fxo_tmp_ssa_s96).x;
            precise float4 fxo_tmp_precise_s103 = mad(asfloat(uint4(fxo_tmp_expr_s102, fxo_tmp_expr_s102, fxo_tmp_expr_s102, fxo_tmp_expr_s102)), asfloat(uint4(asuint(fxo_tmp_ssa_s101).y, asuint(fxo_tmp_ssa_s101).z, asuint(fxo_tmp_ssa_s101).y, asuint(fxo_tmp_ssa_s101).y)), fxo_tmp_precise_s99.xyxx);
            uint4 fxo_tmp_ssa_s104 = asuint((fxo_tmp_precise_s103));
            precise float4 fxo_tmp_precise_s105 = (asfloat(uint4(asuint(fxo_tmp_ssa_s104).x, asuint(fxo_tmp_ssa_s104).y, asuint(fxo_tmp_ssa_s104).x, asuint(fxo_tmp_ssa_s104).x)) / float4(g_farPlane.x, g_farPlane.y, g_farPlane.z, g_farPlane.w).xxxx);
            uint4 fxo_tmp_ssa_s106 = asuint((fxo_tmp_precise_s105));
            uint4 fxo_tmp_ssa_s107 = asuint(((1.0f).xxxx));
            uint4 fxo_tmp_ssa_s108 = asuint((dot(asfloat(uint4(asuint(fxo_tmp_ssa_s25).x, asuint(fxo_tmp_ssa_s25).y, asuint(fxo_tmp_ssa_s25).z, asuint(fxo_tmp_ssa_s25).x)).xyz, (-asfloat(uint4(asuint(fxo_tmp_ssa_s106).x, asuint(fxo_tmp_ssa_s106).y, fxo_tmp_ssa_s107.z, asuint(fxo_tmp_ssa_s106).x))).xyz).xxxx));
            uint fxo_expr_33 = asuint(fxo_ssa_1540_0).x;
            precise float4 fxo_precise_1615 = (asfloat(uint4(fxo_tmp_ssa_s108.x, fxo_tmp_ssa_s108.x, fxo_tmp_ssa_s108.x, fxo_tmp_ssa_s108.x)) * asfloat(uint4(fxo_expr_33, fxo_expr_33, fxo_expr_33, fxo_expr_33)));
            uint4 fxo_ssa_1615_0 = asuint((fxo_precise_1615));
            uint fxo_expr_34 = asuint(fxo_ssa_1615_0).x;
            precise float4 fxo_precise_1622 = (asfloat(uint4(fxo_expr_34, fxo_expr_34, fxo_expr_34, fxo_expr_34)) * float4(g_farPlane.x, g_farPlane.y, g_farPlane.z, g_farPlane.w).xxxx);
            uint4 fxo_ssa_1622_0 = asuint((fxo_precise_1622));
            uint fxo_expr_35 = asuint(fxo_ssa_1622_0).x;
            uint4 fxo_expr_36 = uint4(fxo_expr_35, fxo_expr_35, fxo_expr_35, fxo_expr_35);
            bool4 fxo_expr_37 = (asfloat(fxo_expr_36) >= (0.03f).xxxx);
            float4 fxo_expr_38 = asfloat((fxo_expr_37) ? 0xffffffffu : 0u);
            uint fxo_expr_39 = asuint(fxo_ssa_1397_0).w;
            uint4 fxo_expr_40 = asuint(fxo_expr_38);
            uint4 fxo_expr_41 = uint4(fxo_expr_40.x, fxo_expr_40.x, fxo_expr_40.x, fxo_expr_40.x);
            uint4 fxo_expr_42 = (fxo_expr_41 & (1065353216u).xxxx);
            precise float4 fxo_precise_1644 = (asfloat(uint4(fxo_expr_39, fxo_expr_39, fxo_expr_39, fxo_expr_39)) + asfloat(uint4(fxo_expr_42.x, fxo_expr_42.x, fxo_expr_42.x, fxo_expr_42.x)));
            uint4 fxo_ssa_1644_0 = asuint((fxo_precise_1644));
            uint fxo_expr_43 = asuint(fxo_ssa_1644_0).x;
            uint4 fxo_ssa_1651_0 = asuint((min(asfloat(uint4(fxo_expr_43, fxo_expr_43, fxo_expr_43, fxo_expr_43)), (1.0f).xxxx)));
            precise float4 fxo_precise_1658 = (asfloat(uint4(fxo_ssa_1651_0.x, fxo_ssa_1651_0.x, fxo_ssa_1651_0.x, fxo_ssa_1651_0.x)) * float4(g_edgeAlpha, 0.0f, 0.0f, 0.0f).xxxx);
            uint4 fxo_ssa_1658_0 = asuint((fxo_precise_1658));
            uint4 fxo_expr_44 = uint4(r2.x, r2.x, r2.y, r2.z);
            float4 fxo_expr_45 = asfloat(fxo_expr_44);
            bool4 fxo_expr_46 = (fxo_expr_45 < float4(0.0f, 1e-04f, 1e-04f, 1e-04f));
            float4 fxo_expr_47 = asfloat((fxo_expr_46) ? 0xffffffffu : 0u);
            uint4 fxo_expr_48 = asuint(fxo_expr_47);
            uint4 fxo_expr_49 = uint4(r2.x, r2.x, r2.y, r2.z);
            bool4 fxo_expr_50 = (asfloat(fxo_expr_49) < float4(0.0f, 1e-04f, 1e-04f, 1e-04f));
            float4 fxo_expr_51 = asfloat((fxo_expr_50) ? 0xffffffffu : 0u);
            uint4 fxo_expr_52 = uint4(fxo_expr_48.z, fxo_expr_48.z, fxo_expr_48.z, fxo_expr_48.z);
            uint4 fxo_expr_53 = uint4(fxo_expr_48.y, fxo_expr_48.y, fxo_expr_48.y, fxo_expr_48.y);
            uint4 fxo_expr_54 = (fxo_expr_52 & fxo_expr_53);
            uint4 fxo_tmp_ssa_s139 = asuint(asfloat(((asfloat(uint4(r2.x, r2.x, r2.y, r2.z)) < float4(0.0f, 1e-04f, 1e-04f, 1e-04f))) ? 0xffffffffu : 0u));
            r0.x = asuint(fxo_ssa_1658_0).x;
            r0.y = (uint4(asuint(fxo_expr_51).w, asuint(fxo_expr_51).w, asuint(fxo_expr_51).w, asuint(fxo_expr_51).w) & uint4(fxo_expr_54.y, fxo_expr_54.y, fxo_expr_54.y, fxo_expr_54.y)).y;
            r0.zw = fxo_tmp_ssa_s139.zw;
            r1.x = asuint(fxo_ssa_1540_0).x;
            r1.w = asuint(fxo_ssa_1532_0).w;
            r2.w = asuint(fxo_ssa_1446_0).w;
            r3.xy = asuint(fxo_tmp_ssa_s106).xy;
            r3.z = fxo_tmp_ssa_s107.z;
            r4.xyzw = asuint(fxo_tmp_precise_s99).xyzw;
        }
        else {
            precise float4 fxo_precise_1352 = mad(asfloat(uint4(asuint(fxo_expr_12).w, asuint(fxo_expr_12).w, asuint(fxo_expr_12).w, asuint(fxo_expr_12).w)), asfloat(uint4(asuint(fxo_expr_15).w, asuint(fxo_expr_15).w, asuint(fxo_expr_15).w, asuint(fxo_expr_15).w)), (0.1f).xxxx);
            uint4 fxo_ssa_1352_0 = asuint((fxo_precise_1352));
            uint4 fxo_expr_16 = asuint(fxo_ssa_1352_0);
            uint4 fxo_expr_17 = uint4(fxo_expr_16.w, fxo_expr_16.w, fxo_expr_16.w, fxo_expr_16.w);
            precise float4 fxo_precise_1361 = (asfloat(fxo_expr_17) * asfloat(fxo_expr_17));
            uint4 fxo_ssa_1361_0 = asuint((fxo_precise_1361));
            uint fxo_expr_18 = asuint(fxo_ssa_1361_0).w;
            uint4 fxo_ssa_1368_0 = asuint((min(asfloat(uint4(fxo_expr_18, fxo_expr_18, fxo_expr_18, fxo_expr_18)), (1.0f).xxxx)));
            precise float4 fxo_precise_1375 = ((-asfloat(uint4(fxo_ssa_1368_0.w, fxo_ssa_1368_0.w, fxo_ssa_1368_0.w, fxo_ssa_1368_0.w))) + (1.0f).xxxx);
            uint4 fxo_ssa_1375_0 = asuint((fxo_precise_1375));
            uint4 fxo_tmp_ssa_s58 = asuint((g_armorDepth.SampleLevel(SS_FILTER_POINT_shared, asfloat(uint4(r1.z, r1.y, r1.z, r1.z)).xy, (0.0f).xxxx.x).yzwx));
            precise float4 fxo_tmp_precise_s59 = ((-asfloat(uint4(fxo_tmp_ssa_s58.w, fxo_tmp_ssa_s58.w, fxo_tmp_ssa_s58.w, fxo_tmp_ssa_s58.w))) + (1.0f).xxxx);
            uint4 fxo_tmp_ssa_s60 = asuint((fxo_tmp_precise_s59));
            precise float4 fxo_tmp_expr_s61 = float4(g_farNearPlane.x, g_farNearPlane.y, g_farNearPlane.z, g_farNearPlane.w);
            precise float4 fxo_tmp_precise_s62 = ((-fxo_tmp_expr_s61.xxxx) + fxo_tmp_expr_s61.zzzz);
            uint4 fxo_tmp_ssa_s63 = asuint((fxo_tmp_precise_s62));
            uint fxo_tmp_expr_s64 = asuint(fxo_tmp_ssa_s60).w;
            uint fxo_expr_21 = asuint(fxo_tmp_ssa_s63).x;
            precise float4 fxo_precise_1414 = mad(asfloat(uint4(fxo_tmp_expr_s64, fxo_tmp_expr_s64, fxo_tmp_expr_s64, fxo_tmp_expr_s64)), asfloat(uint4(fxo_expr_21, fxo_expr_21, fxo_expr_21, fxo_expr_21)), float4(g_farNearPlane.x, g_farNearPlane.y, g_farNearPlane.z, g_farNearPlane.w).xxxx);
            uint4 fxo_ssa_1414_0 = asuint((fxo_precise_1414));
            uint fxo_expr_22 = asuint(fxo_ssa_1414_0).w;
            precise float4 fxo_precise_1424 = (float4(g_farNearPlane.x, g_farNearPlane.y, g_farNearPlane.z, g_farNearPlane.w).zzzz / asfloat(uint4(fxo_expr_22, fxo_expr_22, fxo_expr_22, fxo_expr_22)));
            uint4 fxo_ssa_1424_0 = asuint((fxo_precise_1424));
            uint4 fxo_tmp_ssa_s71 = asuint((g_armorDepth.SampleLevel(SS_FILTER_POINT_shared, asfloat(uint4(asuint(fxo_tmp_ssa_s19).x, r1.y, asuint(fxo_tmp_ssa_s19).x, asuint(fxo_tmp_ssa_s19).x)).xy, (0.0f).xxxx.x).xyzw));
            precise float4 fxo_tmp_precise_s72 = ((-asfloat(uint4(fxo_tmp_ssa_s71.x, fxo_tmp_ssa_s71.x, fxo_tmp_ssa_s71.x, fxo_tmp_ssa_s71.x))) + (1.0f).xxxx);
            uint4 fxo_tmp_ssa_s73 = asuint((fxo_tmp_precise_s72));
            uint fxo_tmp_expr_s74 = asuint(fxo_tmp_ssa_s73).x;
            uint fxo_expr_24 = asuint(fxo_tmp_ssa_s63).x;
            precise float4 fxo_precise_1453 = mad(asfloat(uint4(fxo_tmp_expr_s74, fxo_tmp_expr_s74, fxo_tmp_expr_s74, fxo_tmp_expr_s74)), asfloat(uint4(fxo_expr_24, fxo_expr_24, fxo_expr_24, fxo_expr_24)), float4(g_farNearPlane.x, g_farNearPlane.y, g_farNearPlane.z, g_farNearPlane.w).xxxx);
            uint4 fxo_ssa_1453_0 = asuint((fxo_precise_1453));
            uint fxo_expr_25 = asuint(fxo_ssa_1453_0).x;
            precise float4 fxo_precise_1463 = (float4(g_farNearPlane.x, g_farNearPlane.y, g_farNearPlane.z, g_farNearPlane.w).zzzz / asfloat(uint4(fxo_expr_25, fxo_expr_25, fxo_expr_25, fxo_expr_25)));
            uint4 fxo_ssa_1463_0 = asuint((fxo_precise_1463));
            uint4 fxo_tmp_ssa_s80 = asuint((g_armorDepth.SampleLevel(SS_FILTER_POINT_shared, asfloat(uint4(r1.z, asuint(fxo_tmp_ssa_s19).w, r1.z, r1.z)).xy, (0.0f).xxxx.x).yzwx));
            precise float4 fxo_tmp_precise_s81 = ((-asfloat(uint4(fxo_tmp_ssa_s80.w, fxo_tmp_ssa_s80.w, fxo_tmp_ssa_s80.w, fxo_tmp_ssa_s80.w))) + (1.0f).xxxx);
            uint4 fxo_tmp_ssa_s82 = asuint((fxo_tmp_precise_s81));
            uint fxo_tmp_expr_s83 = asuint(fxo_tmp_ssa_s82).w;
            uint fxo_expr_27 = asuint(fxo_tmp_ssa_s63).x;
            precise float4 fxo_precise_1492 = mad(asfloat(uint4(fxo_tmp_expr_s83, fxo_tmp_expr_s83, fxo_tmp_expr_s83, fxo_tmp_expr_s83)), asfloat(uint4(fxo_expr_27, fxo_expr_27, fxo_expr_27, fxo_expr_27)), float4(g_farNearPlane.x, g_farNearPlane.y, g_farNearPlane.z, g_farNearPlane.w).xxxx);
            uint4 fxo_ssa_1492_0 = asuint((fxo_precise_1492));
            uint fxo_expr_28 = asuint(fxo_ssa_1492_0).w;
            precise float4 fxo_precise_1502 = (float4(g_farNearPlane.x, g_farNearPlane.y, g_farNearPlane.z, g_farNearPlane.w).zzzz / asfloat(uint4(fxo_expr_28, fxo_expr_28, fxo_expr_28, fxo_expr_28)));
            uint4 fxo_ssa_1502_0 = asuint((fxo_precise_1502));
            uint fxo_expr_29 = asuint(fxo_ssa_1424_0).w;
            precise float4 fxo_precise_1510 = ((-asfloat(uint4(fxo_expr_29, fxo_expr_29, fxo_expr_29, fxo_expr_29))) + asfloat(uint4(asuint(fxo_ssa_1463_0).x, asuint(fxo_ssa_1463_0).x, asuint(fxo_ssa_1463_0).x, asuint(fxo_ssa_1502_0).w)));
            uint4 fxo_ssa_1510_0 = asuint((fxo_precise_1510));
            uint4 fxo_expr_30 = asuint(fxo_ssa_1510_0);
            precise float4 fxo_precise_1518 = (abs(asfloat(uint4(fxo_expr_30.w, fxo_expr_30.w, fxo_expr_30.w, fxo_expr_30.w))) + abs(asfloat(uint4(fxo_expr_30.x, fxo_expr_30.x, fxo_expr_30.x, fxo_expr_30.x))));
            uint4 fxo_ssa_1518_0 = asuint((fxo_precise_1518));
            precise float4 fxo_tmp_precise_s95 = (asfloat(uint4(r1.z, r1.y, r1.z, r1.z)) / float4(g_DRRParams.x, g_DRRParams.y, g_DRRParams.z, g_DRRParams.w).xyxx);
            uint4 fxo_tmp_ssa_s96 = asuint((fxo_tmp_precise_s95));
            precise float4 fxo_tmp_precise_s97 = ((-float4(g_cameraDirsVS[0][0], g_cameraDirsVS[0][1], g_cameraDirsVS[0][2], g_cameraDirsVS[0][3])) + float4(g_cameraDirsVS[1][0], g_cameraDirsVS[1][1], g_cameraDirsVS[1][2], g_cameraDirsVS[1][3]));
            uint fxo_tmp_expr_s98 = asuint(fxo_tmp_ssa_s96).y;
            precise float4 fxo_tmp_precise_s99 = mad(asfloat(uint4(fxo_tmp_expr_s98, fxo_tmp_expr_s98, fxo_tmp_expr_s98, fxo_tmp_expr_s98)), fxo_tmp_precise_s97, float4(g_cameraDirsVS[0][0], g_cameraDirsVS[0][1], g_cameraDirsVS[0][2], g_cameraDirsVS[0][3]));
            precise float4 fxo_tmp_precise_s100 = ((-fxo_tmp_precise_s99.xxyx) + fxo_tmp_precise_s99.zzwz);
            uint4 fxo_tmp_ssa_s101 = asuint((fxo_tmp_precise_s100));
            uint fxo_tmp_expr_s102 = asuint(fxo_tmp_ssa_s96).x;
            precise float4 fxo_tmp_precise_s103 = mad(asfloat(uint4(fxo_tmp_expr_s102, fxo_tmp_expr_s102, fxo_tmp_expr_s102, fxo_tmp_expr_s102)), asfloat(uint4(asuint(fxo_tmp_ssa_s101).y, asuint(fxo_tmp_ssa_s101).z, asuint(fxo_tmp_ssa_s101).y, asuint(fxo_tmp_ssa_s101).y)), fxo_tmp_precise_s99.xyxx);
            uint4 fxo_tmp_ssa_s104 = asuint((fxo_tmp_precise_s103));
            precise float4 fxo_tmp_precise_s105 = (asfloat(uint4(asuint(fxo_tmp_ssa_s104).x, asuint(fxo_tmp_ssa_s104).y, asuint(fxo_tmp_ssa_s104).x, asuint(fxo_tmp_ssa_s104).x)) / float4(g_farPlane.x, g_farPlane.y, g_farPlane.z, g_farPlane.w).xxxx);
            uint4 fxo_tmp_ssa_s106 = asuint((fxo_tmp_precise_s105));
            uint4 fxo_tmp_ssa_s107 = asuint(((1.0f).xxxx));
            uint4 fxo_tmp_ssa_s108 = asuint((dot(asfloat(uint4(asuint(fxo_tmp_ssa_s25).x, asuint(fxo_tmp_ssa_s25).y, asuint(fxo_tmp_ssa_s25).z, asuint(fxo_tmp_ssa_s25).x)).xyz, (-asfloat(uint4(asuint(fxo_tmp_ssa_s106).x, asuint(fxo_tmp_ssa_s106).y, fxo_tmp_ssa_s107.z, asuint(fxo_tmp_ssa_s106).x))).xyz).xxxx));
            uint fxo_expr_33 = asuint(fxo_ssa_1518_0).x;
            precise float4 fxo_precise_1593 = (asfloat(uint4(fxo_tmp_ssa_s108.x, fxo_tmp_ssa_s108.x, fxo_tmp_ssa_s108.x, fxo_tmp_ssa_s108.x)) * asfloat(uint4(fxo_expr_33, fxo_expr_33, fxo_expr_33, fxo_expr_33)));
            uint4 fxo_ssa_1593_0 = asuint((fxo_precise_1593));
            uint fxo_expr_34 = asuint(fxo_ssa_1593_0).x;
            precise float4 fxo_precise_1600 = (asfloat(uint4(fxo_expr_34, fxo_expr_34, fxo_expr_34, fxo_expr_34)) * float4(g_farPlane.x, g_farPlane.y, g_farPlane.z, g_farPlane.w).xxxx);
            uint4 fxo_ssa_1600_0 = asuint((fxo_precise_1600));
            uint fxo_expr_35 = asuint(fxo_ssa_1600_0).x;
            uint4 fxo_expr_36 = uint4(fxo_expr_35, fxo_expr_35, fxo_expr_35, fxo_expr_35);
            bool4 fxo_expr_37 = (asfloat(fxo_expr_36) >= (0.03f).xxxx);
            float4 fxo_expr_38 = asfloat((fxo_expr_37) ? 0xffffffffu : 0u);
            uint fxo_expr_39 = asuint(fxo_ssa_1375_0).w;
            uint4 fxo_expr_40 = asuint(fxo_expr_38);
            uint4 fxo_expr_41 = uint4(fxo_expr_40.x, fxo_expr_40.x, fxo_expr_40.x, fxo_expr_40.x);
            uint4 fxo_expr_42 = (fxo_expr_41 & (1065353216u).xxxx);
            precise float4 fxo_precise_1622 = (asfloat(uint4(fxo_expr_39, fxo_expr_39, fxo_expr_39, fxo_expr_39)) + asfloat(uint4(fxo_expr_42.x, fxo_expr_42.x, fxo_expr_42.x, fxo_expr_42.x)));
            uint4 fxo_ssa_1622_0 = asuint((fxo_precise_1622));
            uint fxo_expr_43 = asuint(fxo_ssa_1622_0).x;
            uint4 fxo_ssa_1629_0 = asuint((min(asfloat(uint4(fxo_expr_43, fxo_expr_43, fxo_expr_43, fxo_expr_43)), (1.0f).xxxx)));
            precise float4 fxo_precise_1636 = (asfloat(uint4(fxo_ssa_1629_0.x, fxo_ssa_1629_0.x, fxo_ssa_1629_0.x, fxo_ssa_1629_0.x)) * float4(g_edgeAlpha, 0.0f, 0.0f, 0.0f).xxxx);
            uint4 fxo_ssa_1636_0 = asuint((fxo_precise_1636));
            uint4 fxo_expr_44 = uint4(r2.x, r2.x, r2.y, r2.z);
            float4 fxo_expr_45 = asfloat(fxo_expr_44);
            bool4 fxo_expr_46 = (fxo_expr_45 < float4(0.0f, 1e-04f, 1e-04f, 1e-04f));
            float4 fxo_expr_47 = asfloat((fxo_expr_46) ? 0xffffffffu : 0u);
            uint4 fxo_expr_48 = asuint(fxo_expr_47);
            uint4 fxo_expr_49 = uint4(r2.x, r2.x, r2.y, r2.z);
            bool4 fxo_expr_50 = (asfloat(fxo_expr_49) < float4(0.0f, 1e-04f, 1e-04f, 1e-04f));
            float4 fxo_expr_51 = asfloat((fxo_expr_50) ? 0xffffffffu : 0u);
            uint4 fxo_expr_52 = uint4(fxo_expr_48.z, fxo_expr_48.z, fxo_expr_48.z, fxo_expr_48.z);
            uint4 fxo_expr_53 = uint4(fxo_expr_48.y, fxo_expr_48.y, fxo_expr_48.y, fxo_expr_48.y);
            uint4 fxo_expr_54 = (fxo_expr_52 & fxo_expr_53);
            uint4 fxo_tmp_ssa_s139 = asuint(asfloat(((asfloat(uint4(r2.x, r2.x, r2.y, r2.z)) < float4(0.0f, 1e-04f, 1e-04f, 1e-04f))) ? 0xffffffffu : 0u));
            r0.x = asuint(fxo_ssa_1636_0).x;
            r0.y = (uint4(asuint(fxo_expr_51).w, asuint(fxo_expr_51).w, asuint(fxo_expr_51).w, asuint(fxo_expr_51).w) & uint4(fxo_expr_54.y, fxo_expr_54.y, fxo_expr_54.y, fxo_expr_54.y)).y;
            r0.zw = fxo_tmp_ssa_s139.zw;
            r1.x = asuint(fxo_ssa_1518_0).x;
            r1.w = asuint(fxo_ssa_1510_0).w;
            r2.w = asuint(fxo_ssa_1424_0).w;
            r3.xy = asuint(fxo_tmp_ssa_s106).xy;
            r3.z = fxo_tmp_ssa_s107.z;
            r4.xyzw = asuint(fxo_tmp_precise_s99).xyzw;
        }
        if (asuint((r0.yyyy).x) != 0u) {
            r0.y = asuint((asfloat((((1e-04f).xxxx < asfloat(r0.xxxx))) ? 0xffffffffu : 0u))).y;
            if (asuint((r0.yyyy).x) != 0u) {
                o0.xyz = (float4(1.0f, 1.0f, 1.0f, 0.0f)).xyz;
                o0.w = (asfloat(r0.xxxx)).w;
                output.sv_target0 = o0.xyzw;
                return output;
            }
            else {
                if (asuint(((4294967295u).xxxx).x) != 0u) {
                    discard;
                }
            }
        }
        uint4 fxo_tmp_ssa_s140 = asuint((tex2Dlod(g_hierarchicalZMapSampler, float4(asfloat(r1.zyzz).xy, 0.0f, (0.0f).xxxx.x)).xyzw));
        precise float4 fxo_tmp_precise_s141 = ((-abs(asfloat(uint4(fxo_tmp_ssa_s140.x, fxo_tmp_ssa_s140.x, fxo_tmp_ssa_s140.x, fxo_tmp_ssa_s140.x)))) + asfloat(r2.wwww));
        uint4 fxo_tmp_ssa_s142 = asuint((fxo_tmp_precise_s141));
        uint fxo_tmp_expr_s143 = asuint(fxo_tmp_ssa_s142).x;
        precise float4 fxo_tmp_precise_s144 = mad(asfloat(uint4(fxo_tmp_expr_s143, fxo_tmp_expr_s143, fxo_tmp_expr_s143, fxo_tmp_expr_s143)), float4(g_farPlane.x, g_farPlane.y, g_farPlane.z, g_farPlane.w).xxxx, (-0.02f).xxxx);
        uint4 fxo_tmp_ssa_s145 = asuint((fxo_tmp_precise_s144));
        uint fxo_tmp_expr_s146 = asuint(fxo_tmp_ssa_s145).x;
        precise float4 fxo_tmp_precise_s147 = saturate((asfloat(uint4(fxo_tmp_expr_s146, fxo_tmp_expr_s146, fxo_tmp_expr_s146, fxo_tmp_expr_s146)) * (33.333332f).xxxx));
        uint4 fxo_tmp_ssa_s148 = asuint((fxo_tmp_precise_s147));
        uint fxo_tmp_expr_s149 = asuint(fxo_tmp_ssa_s148).x;
        precise float4 fxo_tmp_precise_s150 = mad(asfloat(uint4(fxo_tmp_expr_s149, fxo_tmp_expr_s149, fxo_tmp_expr_s149, fxo_tmp_expr_s149)), (-2.0f).xxxx, (3.0f).xxxx);
        uint4 fxo_tmp_ssa_s151 = asuint((fxo_tmp_precise_s150));
        uint4 fxo_tmp_expr_s152 = asuint(fxo_tmp_ssa_s148);
        uint4 fxo_tmp_expr_s153 = uint4(fxo_tmp_expr_s152.x, fxo_tmp_expr_s152.x, fxo_tmp_expr_s152.x, fxo_tmp_expr_s152.x);
        precise float4 fxo_tmp_precise_s154 = (asfloat(fxo_tmp_expr_s153) * asfloat(fxo_tmp_expr_s153));
        uint4 fxo_tmp_ssa_s155 = asuint((fxo_tmp_precise_s154));
        uint fxo_tmp_expr_s156 = asuint(fxo_tmp_ssa_s155).x;
        uint fxo_tmp_expr_s157 = asuint(fxo_tmp_ssa_s151).w;
        precise float4 fxo_tmp_precise_s158 = (asfloat(uint4(fxo_tmp_expr_s156, fxo_tmp_expr_s156, fxo_tmp_expr_s156, fxo_tmp_expr_s156)) * asfloat(uint4(fxo_tmp_expr_s157, fxo_tmp_expr_s157, fxo_tmp_expr_s157, fxo_tmp_expr_s157)));
        uint4 fxo_tmp_ssa_s159 = asuint((fxo_tmp_precise_s158));
        uint fxo_tmp_expr_s160 = asuint(fxo_tmp_ssa_s159).x;
        precise float4 fxo_tmp_precise_s161 = mad((-asfloat(uint4(fxo_tmp_expr_s160, fxo_tmp_expr_s160, fxo_tmp_expr_s160, fxo_tmp_expr_s160))), (0.4f).xxxx, (1.0f).xxxx);
        uint4 fxo_tmp_ssa_s162 = asuint((fxo_tmp_precise_s161));
        uint fxo_expr_63 = asuint(fxo_tmp_ssa_s162).x;
        if (UseHEShell == true) {
            precise float4 fxo_precise_1804 = (asfloat(uint4(fxo_expr_63, fxo_expr_63, fxo_expr_63, fxo_expr_63)) * float4(g_blendAlpha, 0.0f, 0.0f, 0.0f).xxxx);
            uint4 fxo_ssa_1804_0 = asuint((fxo_precise_1804));
            uint fxo_expr_64 = asuint(fxo_tmp_ssa_s162).x;
            precise float4 fxo_precise_1812 = mad((-asfloat(uint4(fxo_expr_64, fxo_expr_64, fxo_expr_64, fxo_expr_64))), float4(g_blendAlpha, 0.0f, 0.0f, 0.0f).xxxx, (1.0f).xxxx);
            uint4 fxo_ssa_1812_0 = asuint((fxo_precise_1812));
            uint fxo_expr_65 = asuint(fxo_ssa_1812_0).x;
            uint fxo_expr_66 = asuint(fxo_ssa_1804_0).w;
            precise float4 fxo_precise_1823 = mad(asfloat(uint4(r0.x, r0.x, r0.x, r0.x)), asfloat(uint4(fxo_expr_65, fxo_expr_65, fxo_expr_65, fxo_expr_65)), asfloat(uint4(fxo_expr_66, fxo_expr_66, fxo_expr_66, fxo_expr_66)));
            uint4 fxo_ssa_1823_0 = asuint((fxo_precise_1823));
            precise float4 fxo_expr_67 = float4(g_noDamageColor.x, g_noDamageColor.y, g_noDamageColor.z, g_noDamageColor.w);
            precise float4 fxo_expr_68 = (asuint(asfloat(r7.xxxx)) != 0u ? asfloat(r5.xxyz) : fxo_expr_67.xxyz);
            precise float4 fxo_precise_1832 = ((-asfloat(uint4(asuint(fxo_expr_68).y, asuint(fxo_expr_68).z, asuint(fxo_expr_68).w, asuint(fxo_expr_68).y))) + float4(1.0f, 1.0f, 1.0f, 0.0f));
            uint4 fxo_ssa_1832_0 = asuint((fxo_precise_1832));
            precise float4 fxo_expr_69 = float4(g_noDamageColor.x, g_noDamageColor.y, g_noDamageColor.z, g_noDamageColor.w);
            precise float4 fxo_expr_70 = (asuint(asfloat(r7.xxxx)) != 0u ? asfloat(r5.xxyz) : fxo_expr_69.xxyz);
            precise float4 fxo_precise_1843 = mad(asfloat(uint4(r0.x, r0.x, r0.x, r0.x)), asfloat(uint4(asuint(fxo_ssa_1832_0).x, asuint(fxo_ssa_1832_0).y, asuint(fxo_ssa_1832_0).z, asuint(fxo_ssa_1832_0).x)), asfloat(uint4(asuint(fxo_expr_70).y, asuint(fxo_expr_70).z, asuint(fxo_expr_70).w, asuint(fxo_expr_70).y)));
            uint4 fxo_ssa_1843_0 = asuint((fxo_precise_1843));
            uint4 fxo_tmp_ssa_s178 = asuint((g_bbCopy.SampleLevel(SS_FILTER_POINT_shared, asfloat(uint4(r1.z, r1.y, r1.z, r1.z)).xy, (0.0f).xxxx.x).wxyz));
            uint fxo_tmp_expr_s179 = fxo_tmp_ssa_s178.y;
            uint4 fxo_tmp_expr_s180 = uint4(fxo_tmp_expr_s179, fxo_tmp_ssa_s178.z, fxo_tmp_ssa_s178.w, fxo_tmp_expr_s179);
            precise float4 fxo_tmp_expr_s181 = dot(asfloat(fxo_tmp_expr_s180).xyz, float4(0.3f, 0.6f, 0.1f, 0.0f).xyz).xxxx;
            precise float4 fxo_tmp_precise_s182 = ((-asfloat(fxo_tmp_expr_s180)) + asfloat(uint4(asuint(fxo_tmp_expr_s181).w, asuint(fxo_tmp_expr_s181).w, asuint(fxo_tmp_expr_s181).w, asuint(fxo_tmp_expr_s181).w)));
            uint4 fxo_tmp_ssa_s183 = asuint((fxo_tmp_precise_s182));
            precise float4 fxo_tmp_precise_s184 = mad(float4(g_desatAmount, g_shellCaliber, 0.0f, 0.0f).xxxx, asfloat(uint4(asuint(fxo_tmp_ssa_s183).x, asuint(fxo_tmp_ssa_s183).x, asuint(fxo_tmp_ssa_s183).y, asuint(fxo_tmp_ssa_s183).z)), asfloat(uint4(fxo_tmp_ssa_s178.y, fxo_tmp_ssa_s178.y, fxo_tmp_ssa_s178.z, fxo_tmp_ssa_s178.w)));
            uint4 fxo_tmp_ssa_s185 = asuint((fxo_tmp_precise_s184));
            precise float4 fxo_precise_1893 = (asfloat(uint4(asuint(fxo_ssa_1843_0).x, asuint(fxo_ssa_1843_0).y, asuint(fxo_ssa_1843_0).z, asuint(fxo_ssa_1843_0).x)) + (-asfloat(uint4(asuint(fxo_tmp_ssa_s185).y, asuint(fxo_tmp_ssa_s185).z, asuint(fxo_tmp_ssa_s185).w, asuint(fxo_tmp_ssa_s185).y))));
            uint4 fxo_ssa_1893_0 = asuint((fxo_precise_1893));
            uint fxo_expr_74 = asuint(fxo_ssa_1823_0).x;
            precise float4 fxo_precise_1901 = mad(asfloat(uint4(fxo_expr_74, fxo_expr_74, fxo_expr_74, fxo_expr_74)), asfloat(uint4(asuint(fxo_ssa_1893_0).x, asuint(fxo_ssa_1893_0).y, asuint(fxo_ssa_1893_0).z, asuint(fxo_ssa_1893_0).x)), asfloat(uint4(asuint(fxo_tmp_ssa_s185).y, asuint(fxo_tmp_ssa_s185).z, asuint(fxo_tmp_ssa_s185).w, asuint(fxo_tmp_ssa_s185).y)));
            o0.xyz = (fxo_precise_1901).xyz;
            o0.w = ((1.0f).xxxx).w;
            r0.xyz = asuint(fxo_ssa_1893_0).xyz;
            r0.w = asuint(dot(asfloat(uint4(fxo_tmp_ssa_s178.y, fxo_tmp_ssa_s178.z, fxo_tmp_ssa_s178.w, fxo_tmp_ssa_s178.y)).xyz, float4(0.3f, 0.6f, 0.1f, 0.0f).xyz).xxxx).w;
            r1.x = asuint(fxo_ssa_1823_0).x;
            r1.yzw = asuint(fxo_tmp_ssa_s185).yzw;
            r2.xyz = asuint(fxo_tmp_ssa_s183).xyz;
        }
        else {
            precise float4 fxo_precise_1782 = (asfloat(uint4(fxo_expr_63, fxo_expr_63, fxo_expr_63, fxo_expr_63)) * float4(g_blendAlpha, 0.0f, 0.0f, 0.0f).xxxx);
            uint4 fxo_ssa_1782_0 = asuint((fxo_precise_1782));
            uint fxo_expr_64 = asuint(fxo_tmp_ssa_s162).x;
            precise float4 fxo_precise_1790 = mad((-asfloat(uint4(fxo_expr_64, fxo_expr_64, fxo_expr_64, fxo_expr_64))), float4(g_blendAlpha, 0.0f, 0.0f, 0.0f).xxxx, (1.0f).xxxx);
            uint4 fxo_ssa_1790_0 = asuint((fxo_precise_1790));
            uint fxo_expr_65 = asuint(fxo_ssa_1790_0).x;
            uint fxo_expr_66 = asuint(fxo_ssa_1782_0).w;
            precise float4 fxo_precise_1801 = mad(asfloat(uint4(r0.x, r0.x, r0.x, r0.x)), asfloat(uint4(fxo_expr_65, fxo_expr_65, fxo_expr_65, fxo_expr_65)), asfloat(uint4(fxo_expr_66, fxo_expr_66, fxo_expr_66, fxo_expr_66)));
            uint4 fxo_ssa_1801_0 = asuint((fxo_precise_1801));
            precise float4 fxo_expr_67 = float4(g_noDamageColor.x, g_noDamageColor.y, g_noDamageColor.z, g_noDamageColor.w);
            precise float4 fxo_expr_68 = (asuint(asfloat(r6.wwww)) != 0u ? asfloat(r5.xxyz) : fxo_expr_67.xxyz);
            precise float4 fxo_precise_1810 = ((-asfloat(uint4(asuint(fxo_expr_68).y, asuint(fxo_expr_68).z, asuint(fxo_expr_68).w, asuint(fxo_expr_68).y))) + float4(1.0f, 1.0f, 1.0f, 0.0f));
            uint4 fxo_ssa_1810_0 = asuint((fxo_precise_1810));
            precise float4 fxo_expr_69 = float4(g_noDamageColor.x, g_noDamageColor.y, g_noDamageColor.z, g_noDamageColor.w);
            precise float4 fxo_expr_70 = (asuint(asfloat(r6.wwww)) != 0u ? asfloat(r5.xxyz) : fxo_expr_69.xxyz);
            precise float4 fxo_precise_1821 = mad(asfloat(uint4(r0.x, r0.x, r0.x, r0.x)), asfloat(uint4(asuint(fxo_ssa_1810_0).x, asuint(fxo_ssa_1810_0).y, asuint(fxo_ssa_1810_0).z, asuint(fxo_ssa_1810_0).x)), asfloat(uint4(asuint(fxo_expr_70).y, asuint(fxo_expr_70).z, asuint(fxo_expr_70).w, asuint(fxo_expr_70).y)));
            uint4 fxo_ssa_1821_0 = asuint((fxo_precise_1821));
            uint4 fxo_tmp_ssa_s178 = asuint((g_bbCopy.SampleLevel(SS_FILTER_POINT_shared, asfloat(uint4(r1.z, r1.y, r1.z, r1.z)).xy, (0.0f).xxxx.x).wxyz));
            uint fxo_tmp_expr_s179 = fxo_tmp_ssa_s178.y;
            uint4 fxo_tmp_expr_s180 = uint4(fxo_tmp_expr_s179, fxo_tmp_ssa_s178.z, fxo_tmp_ssa_s178.w, fxo_tmp_expr_s179);
            precise float4 fxo_tmp_expr_s181 = dot(asfloat(fxo_tmp_expr_s180).xyz, float4(0.3f, 0.6f, 0.1f, 0.0f).xyz).xxxx;
            precise float4 fxo_tmp_precise_s182 = ((-asfloat(fxo_tmp_expr_s180)) + asfloat(uint4(asuint(fxo_tmp_expr_s181).w, asuint(fxo_tmp_expr_s181).w, asuint(fxo_tmp_expr_s181).w, asuint(fxo_tmp_expr_s181).w)));
            uint4 fxo_tmp_ssa_s183 = asuint((fxo_tmp_precise_s182));
            precise float4 fxo_tmp_precise_s184 = mad(float4(g_desatAmount, g_shellCaliber, 0.0f, 0.0f).xxxx, asfloat(uint4(asuint(fxo_tmp_ssa_s183).x, asuint(fxo_tmp_ssa_s183).x, asuint(fxo_tmp_ssa_s183).y, asuint(fxo_tmp_ssa_s183).z)), asfloat(uint4(fxo_tmp_ssa_s178.y, fxo_tmp_ssa_s178.y, fxo_tmp_ssa_s178.z, fxo_tmp_ssa_s178.w)));
            uint4 fxo_tmp_ssa_s185 = asuint((fxo_tmp_precise_s184));
            precise float4 fxo_precise_1871 = (asfloat(uint4(asuint(fxo_ssa_1821_0).x, asuint(fxo_ssa_1821_0).y, asuint(fxo_ssa_1821_0).z, asuint(fxo_ssa_1821_0).x)) + (-asfloat(uint4(asuint(fxo_tmp_ssa_s185).y, asuint(fxo_tmp_ssa_s185).z, asuint(fxo_tmp_ssa_s185).w, asuint(fxo_tmp_ssa_s185).y))));
            uint4 fxo_ssa_1871_0 = asuint((fxo_precise_1871));
            uint fxo_expr_74 = asuint(fxo_ssa_1801_0).x;
            precise float4 fxo_precise_1879 = mad(asfloat(uint4(fxo_expr_74, fxo_expr_74, fxo_expr_74, fxo_expr_74)), asfloat(uint4(asuint(fxo_ssa_1871_0).x, asuint(fxo_ssa_1871_0).y, asuint(fxo_ssa_1871_0).z, asuint(fxo_ssa_1871_0).x)), asfloat(uint4(asuint(fxo_tmp_ssa_s185).y, asuint(fxo_tmp_ssa_s185).z, asuint(fxo_tmp_ssa_s185).w, asuint(fxo_tmp_ssa_s185).y)));
            o0.xyz = (fxo_precise_1879).xyz;
            o0.w = ((1.0f).xxxx).w;
            r0.xyz = asuint(fxo_ssa_1871_0).xyz;
            r0.w = asuint(dot(asfloat(uint4(fxo_tmp_ssa_s178.y, fxo_tmp_ssa_s178.z, fxo_tmp_ssa_s178.w, fxo_tmp_ssa_s178.y)).xyz, float4(0.3f, 0.6f, 0.1f, 0.0f).xyz).xxxx).w;
            r1.x = asuint(fxo_ssa_1801_0).x;
            r1.yzw = asuint(fxo_tmp_ssa_s185).yzw;
            r2.xyz = asuint(fxo_tmp_ssa_s183).xyz;
        }
        output.sv_target0 = o0.xyzw;
        return output;
    }
    else {
        float2 value0;
        precise float2 preciseValue1;
        float4 sample0;
        precise float preciseValue2;
        uint value3;
        float4 sample1;
        uint value4;
        uint dxbcRegister0_0_0;
        uint value5;
        uint dxbcRegister0_0_1;
        uint value6;
        uint dxbcRegister0_0_2;
        uint value7;
        uint dxbcRegister0_0_3;
        float dxbcRegister0_1_1;
        float dxbcRegister0_1_2;
        float dxbcRegister0_2_0;
        float dxbcRegister0_2_1;
        float dxbcRegister0_2_2;
        float dxbcRegister0_2_3;
        float value8;
        float value9;
        float value10;
        float value11;
        float value12;
        precise float preciseValue13;
        uint value14;
        float value15;
        precise float preciseValue16;
        float value17;
        float value18;
        float value19;
        float value20;
        precise float preciseValue21;
        float dxbcRegister0_3_0;
        float dxbcMoveSnapshot0;
        float dxbcRegister0_3_1;
        float4 sample2;
        float dxbcRegister0_3_2;
        float value22;
        float value23;
        float value24;
        float value25;
        float value26;
        precise float preciseValue27;
        uint value28;
        float value29;
        precise float preciseValue30;
        uint value31;
        float value32;
        float value33;
        float value34;
        float value35;
        float value36;
        float value37;
        float value38;
        float value39;
        precise float preciseValue40;
        float dxbcRegister0_4_0;
        float dxbcMoveSnapshot1;
        float dxbcRegister0_4_1;
        float4 sample3;
        float value41;
        float value42;
        float value43;
        float value44;
        precise float2 preciseValue45;
        float dxbcRegister0_1_0;
        float dxbcRegister0_1_3;
        precise float3 preciseValue46;
        uint value47;
        uint value48;
        uint value49;
        float value50;
        float value51;
        float value52;
        float value53;
        float value54;
        float value55;
        float value56;
        float value57;
        precise float3 preciseValue58;
        uint value59;
        uint value60;
        uint value61;
        float4 sample4;
        float dxbcRegister0_4_2;
        precise float3 preciseValue62;
        precise float3 preciseValue63;
        float4 sample5;
        float dxbcRegister0_5_0;
        float dxbcRegister0_5_1;
        float dxbcRegister0_5_2;
        precise float3 preciseValue64;
        precise float3 preciseValue65;
        float value66;
        float value67;
        float value68;
        float value69;
        float value70;
        uint value71;
        float value72;
        float value73;
        float value74;
        float value75;
        float value76;
        float value77;
        float value78;
        float value79;
        float value80;
        precise float preciseValue81;
        uint value82;
        float value83;
        float value84;
        float value85;
        float value86;
        float value87;
        float value88;
        float value89;
        float value90;
        precise float preciseValue91;
        uint value92;
        float value93;
        float value94;
        float value95;
        float value96;
        float value97;
        uint value98;
        float value99;
        float value100;
        float value101;
        float value102;
        float value103;
        precise float preciseValue104;
        uint value105;
        float4 sample6;
        float value106;
        precise float preciseValue107;
        float value108;
        precise float preciseValue109;
        float dxbcRegister0_3_3;
        precise float preciseValue110;
        precise float preciseValue111;
        float4 sample7;
        float value112;
        precise float preciseValue113;
        precise float preciseValue114;
        precise float preciseValue115;
        float4 sample8;
        float value116;
        precise float preciseValue117;
        precise float preciseValue118;
        precise float preciseValue119;
        float value120;
        precise float2 preciseValue121;
        float value122;
        float value123;
        precise float preciseValue124;
        precise float2 preciseValue125;
        float4 value126;
        precise float4 preciseValue127;
        float dxbcRegister0_5_3;
        precise float4 preciseValue128;
        float2 value129;
        precise float2 preciseValue130;
        precise float2 preciseValue131;
        precise float2 preciseValue132;
        float dxbcMoveSnapshot2;
        float value133;
        float value134;
        float value135;
        float value136;
        float3 value137;
        float value138;
        uint value139;
        float value140;
        float value141;
        float value142;
        float value143;
        precise float preciseValue144;
        uint value145;
        float value146;
        float value147;
        float value148;
        float value149;
        precise float preciseValue150;
        uint value151;
        float value152;
        float value153;
        float value154;
        float value155;
        uint value156;
        uint value157;
        float value158;
        float value159;
        float value160;
        float value161;
        float value162;
        float value163;
        float value164;
        float value165;
        precise float preciseValue166;
        uint value167;
        float value168;
        float value169;
        float value170;
        float value171;
        float value172;
        uint value173;
        float value174;
        float value175;
        float value176;
        float value177;
        precise float preciseValue178;
        uint value179;
        uint3 value180;
        uint value181;
        uint value182;
        float value183;
        float value184;
        float value185;
        float value186;
        uint value187;
        float dxbcMoveSnapshot3;
        float dxbcMoveSnapshot4;
        float dxbcMoveSnapshot5;
        float dxbcRegister2_0_0;
        float dxbcRegister2_0_1;
        float dxbcRegister2_0_2;
        float value188;
        float value189;
        float value190;
        float value191;
        float dxbcMoveSnapshot6;
        float dxbcRegister2_0_3;
        float4 sample9;
        uint value192;
        float value193;
        float value194;
        float value195;
        float value196;
        float value197;
        precise float preciseValue198;
        uint value199;
        float value200;
        float value201;
        float value202;
        float value203;
        precise float preciseValue204;
        uint value205;
        float value206;
        float value207;
        float value208;
        float value209;
        precise float preciseValue210;
        uint value211;
        float value212;
        float value213;
        float value214;
        float value215;
        precise float preciseValue216;
        uint value217;
        float value218;
        float value219;
        float value220;
        float value221;
        float value222;
        float value223;
        float value224;
        float value225;
        precise float preciseValue226;
        uint value227;
        float value228;
        float value229;
        float value230;
        float value231;
        float value232;
        float value233;
        float value234;
        float value235;
        precise float preciseValue236;
        uint value237;
        float value238;
        float value239;
        float value240;
        float value241;
        float value242;
        precise float preciseValue243;
        uint value244;
        float value245;
        float value246;
        float value247;
        float value248;
        precise float preciseValue249;
        uint value250;
        float value251;
        float value252;
        float value253;
        float value254;
        float value255;
        precise float preciseValue256;
        uint value257;
        float value258;
        float value259;
        float value260;
        float value261;
        float value262;
        float value263;
        float value264;
        float value265;
        float value266;
        float value267;
        float value268;
        float value269;
        precise float preciseValue270;
        uint value271;
        float3 value272;
        precise float3 preciseValue273;
        float value274;
        float value275;
        float value276;
        float value277;
        precise float3 preciseValue278;
        uint value279;
        uint value280;
        uint value281;
        float4 sample10;
        float value282;
        float3 value283;
        precise float3 preciseValue284;
        precise float3 preciseValue285;
        float value286;
        float value287;
        float value288;
        float value289;
        float3 value290;
        precise float3 preciseValue291;
        uint value292;
        uint value293;
        uint value294;
        float value295;
        float value296;
        float value297;
        float value298;
        float value299;
        float value300;
        float value301;
        float value302;
        precise float3 preciseValue303;
        float dxbcMoveSnapshot7;
        value0 = saturate(input.texcoord0);
        preciseValue1 = (value0.yx * float2(g_DRRParams.y, g_DRRParams.x));
        sample0 = g_armorSRV.SampleLevel(SS_FILTER_POINT_shared, preciseValue1.yx, float(0.0f));
        preciseValue2 = (sample0.w * float(256.0f));
        value3 = uint(preciseValue2);
        sample1 = asfloat(uint4(g_tankMatInfos[asuint(value3).x].words[(asuint(uint(4u)).x >> 2u) + 0u],
            g_tankMatInfos[asuint(value3).x].words[(asuint(uint(4u)).x >> 2u) + 0u],
            g_tankMatInfos[asuint(value3).x].words[(asuint(uint(4u)).x >> 2u) + 0u],
            g_tankMatInfos[asuint(value3).x].words[(asuint(uint(4u)).x >> 2u) + 1u]));
        value4 = uint((1e-05f < sample1.w ? 0xffffffffu : 0u));
        value5 = asuint(value0.x);
        dxbcRegister0_0_0 = value5.x;
        value6 = asuint(value0.y);
        dxbcRegister0_0_1 = value6.x;
        value7 = asuint(sample1.z);
        dxbcRegister0_0_2 = value7.x;
        dxbcRegister0_0_3 = value4.x;
        dxbcRegister0_1_1 = preciseValue1.x;
        dxbcRegister0_1_2 = preciseValue1.y;
        dxbcRegister0_2_0 = sample0.x;
        dxbcRegister0_2_1 = sample0.y;
        dxbcRegister0_2_2 = sample0.z;
        dxbcRegister0_2_3 = sample0.w;
        if ((dxbcRegister0_0_3 != 0)) {
            value8 = asfloat(dxbcRegister0_0_2);
            value9 = asfloat(dxbcRegister0_0_2);
            value10 = asfloat(dxbcRegister0_0_2);
            value11 = asfloat(dxbcRegister0_0_2);
            value12 = (-g_normalArmorMin);
            preciseValue13 = (value11 + value12);
            value14 = asuint(preciseValue13.x);
            dxbcRegister0_0_3 = value14.x;
            value15 = (-g_normalArmorMin);
            preciseValue16 = (value15 + g_normalArmorMax);
            dxbcRegister0_2_3 = preciseValue16.x;
            value17 = asfloat(dxbcRegister0_0_3);
            value18 = asfloat(dxbcRegister0_0_3);
            value19 = asfloat(dxbcRegister0_0_3);
            value20 = asfloat(dxbcRegister0_0_3);
            preciseValue21 = saturate((value17 / dxbcRegister0_2_3));
            dxbcRegister0_3_0 = preciseValue21.x;
            dxbcMoveSnapshot0 = 0.0f;
            dxbcRegister0_3_1 = dxbcMoveSnapshot0;
            sample2 = g_mainArmor.SampleLevel(SS_FILTER_LINEAR_shared, float2(dxbcRegister0_3_0, dxbcRegister0_3_1),
                float(0.0f));
            dxbcRegister0_3_0 = sample2.x;
            dxbcRegister0_3_1 = sample2.y;
            dxbcRegister0_3_2 = sample2.z;
        }
        else {
            value22 = asfloat(dxbcRegister0_0_2);
            value23 = asfloat(dxbcRegister0_0_2);
            value24 = asfloat(dxbcRegister0_0_2);
            value25 = asfloat(dxbcRegister0_0_2);
            value26 = (-g_spacedArmorMin);
            preciseValue27 = (value24 + value26);
            value28 = asuint(preciseValue27.x);
            dxbcRegister0_0_2 = value28.x;
            value29 = (-g_spacedArmorMin);
            preciseValue30 = (value29 + g_spacedArmorMax);
            value31 = asuint(preciseValue30.x);
            dxbcRegister0_0_3 = value31.x;
            value32 = asfloat(dxbcRegister0_0_2);
            value33 = asfloat(dxbcRegister0_0_2);
            value34 = asfloat(dxbcRegister0_0_2);
            value35 = asfloat(dxbcRegister0_0_2);
            value36 = asfloat(dxbcRegister0_0_3);
            value37 = asfloat(dxbcRegister0_0_3);
            value38 = asfloat(dxbcRegister0_0_3);
            value39 = asfloat(dxbcRegister0_0_3);
            preciseValue40 = saturate((value32 / value36));
            dxbcRegister0_4_0 = preciseValue40.x;
            dxbcMoveSnapshot1 = 0.0f;
            dxbcRegister0_4_1 = dxbcMoveSnapshot1;
            sample3 = g_spacedArmor.SampleLevel(SS_FILTER_LINEAR_shared, float2(dxbcRegister0_4_0,
                dxbcRegister0_4_1), float(0.0f));
            dxbcRegister0_3_0 = sample3.x;
            dxbcRegister0_3_1 = sample3.y;
            dxbcRegister0_3_2 = sample3.z;
        }
        value41 = asfloat(dxbcRegister0_0_0);
        value42 = asfloat(dxbcRegister0_0_0);
        value43 = asfloat(dxbcRegister0_0_0);
        value44 = asfloat(dxbcRegister0_0_1);
        preciseValue45 = mad(float2(value41, value44), float2(g_DRRParams.x, g_DRRParams.y), float2(g_screen.z,
            g_screen.w));
        dxbcRegister0_1_0 = preciseValue45.x;
        dxbcRegister0_1_3 = preciseValue45.y;
        preciseValue46 = (float3(dxbcRegister0_2_0, dxbcRegister0_2_1, dxbcRegister0_2_2) + float3(-0.5f, -0.5f,
            -0.5f));
        value47 = asuint(preciseValue46.x);
        dxbcRegister0_0_0 = value47.x;
        value48 = asuint(preciseValue46.y);
        dxbcRegister0_0_1 = value48.x;
        value49 = asuint(preciseValue46.z);
        dxbcRegister0_0_2 = value49.x;
        value50 = asfloat(dxbcRegister0_0_0);
        value51 = asfloat(dxbcRegister0_0_1);
        value52 = asfloat(dxbcRegister0_0_2);
        value53 = asfloat(dxbcRegister0_0_0);
        value54 = asfloat(dxbcRegister0_0_0);
        value55 = asfloat(dxbcRegister0_0_1);
        value56 = asfloat(dxbcRegister0_0_2);
        value57 = asfloat(dxbcRegister0_0_0);
        preciseValue58 = (float3(value50, value51, value52) + float3(value54, value55, value56));
        value59 = asuint(preciseValue58.x);
        dxbcRegister0_0_0 = value59.x;
        value60 = asuint(preciseValue58.y);
        dxbcRegister0_0_1 = value60.x;
        value61 = asuint(preciseValue58.z);
        dxbcRegister0_0_2 = value61.x;
        sample4 = g_armorSRV.SampleLevel(SS_FILTER_POINT_shared, float2(dxbcRegister0_1_0, dxbcRegister0_1_1),
            float(0.0f));
        dxbcRegister0_4_0 = sample4.x;
        dxbcRegister0_4_1 = sample4.y;
        dxbcRegister0_4_2 = sample4.z;
        preciseValue62 = (float3(dxbcRegister0_4_0, dxbcRegister0_4_1, dxbcRegister0_4_2) + float3(-0.5f, -0.5f,
            -0.5f));
        dxbcRegister0_4_0 = preciseValue62.x;
        dxbcRegister0_4_1 = preciseValue62.y;
        dxbcRegister0_4_2 = preciseValue62.z;
        preciseValue63 = (float3(dxbcRegister0_4_0, dxbcRegister0_4_1, dxbcRegister0_4_2) + 
            float3(dxbcRegister0_4_0, dxbcRegister0_4_1, dxbcRegister0_4_2));
        dxbcRegister0_4_0 = preciseValue63.x;
        dxbcRegister0_4_1 = preciseValue63.y;
        dxbcRegister0_4_2 = preciseValue63.z;
        sample5 = g_armorSRV.SampleLevel(SS_FILTER_POINT_shared, float2(dxbcRegister0_1_2, dxbcRegister0_1_3),
            float(0.0f));
        dxbcRegister0_5_0 = sample5.x;
        dxbcRegister0_5_1 = sample5.y;
        dxbcRegister0_5_2 = sample5.z;
        preciseValue64 = (float3(dxbcRegister0_5_0, dxbcRegister0_5_1, dxbcRegister0_5_2) + float3(-0.5f, -0.5f,
            -0.5f));
        dxbcRegister0_5_0 = preciseValue64.x;
        dxbcRegister0_5_1 = preciseValue64.y;
        dxbcRegister0_5_2 = preciseValue64.z;
        preciseValue65 = (float3(dxbcRegister0_5_0, dxbcRegister0_5_1, dxbcRegister0_5_2) + 
            float3(dxbcRegister0_5_0, dxbcRegister0_5_1, dxbcRegister0_5_2));
        dxbcRegister0_5_0 = preciseValue65.x;
        dxbcRegister0_5_1 = preciseValue65.y;
        dxbcRegister0_5_2 = preciseValue65.z;
        value66 = asfloat(dxbcRegister0_0_0);
        value67 = asfloat(dxbcRegister0_0_1);
        value68 = asfloat(dxbcRegister0_0_2);
        value69 = asfloat(dxbcRegister0_0_0);
        value70 = dot(float3(value66, value67, value68), float3(dxbcRegister0_4_0, dxbcRegister0_4_1,
            dxbcRegister0_4_2));
        value71 = asuint(value70.x);
        dxbcRegister0_0_3 = value71.x;
        value72 = asfloat(dxbcRegister0_0_0);
        value73 = asfloat(dxbcRegister0_0_1);
        value74 = asfloat(dxbcRegister0_0_2);
        value75 = asfloat(dxbcRegister0_0_0);
        value76 = dot(float3(value72, value73, value74), float3(dxbcRegister0_5_0, dxbcRegister0_5_1,
            dxbcRegister0_5_2));
        dxbcRegister0_2_3 = value76.x;
        value77 = asfloat(dxbcRegister0_0_3);
        value78 = asfloat(dxbcRegister0_0_3);
        value79 = asfloat(dxbcRegister0_0_3);
        value80 = asfloat(dxbcRegister0_0_3);
        preciseValue81 = mad(value80, dxbcRegister0_2_3, float(0.1f));
        value82 = asuint(preciseValue81.x);
        dxbcRegister0_0_3 = value82.x;
        value83 = asfloat(dxbcRegister0_0_3);
        value84 = asfloat(dxbcRegister0_0_3);
        value85 = asfloat(dxbcRegister0_0_3);
        value86 = asfloat(dxbcRegister0_0_3);
        value87 = asfloat(dxbcRegister0_0_3);
        value88 = asfloat(dxbcRegister0_0_3);
        value89 = asfloat(dxbcRegister0_0_3);
        value90 = asfloat(dxbcRegister0_0_3);
        preciseValue91 = (value86 * value90);
        value92 = asuint(preciseValue91.x);
        dxbcRegister0_0_3 = value92.x;
        value93 = asfloat(dxbcRegister0_0_3);
        value94 = asfloat(dxbcRegister0_0_3);
        value95 = asfloat(dxbcRegister0_0_3);
        value96 = asfloat(dxbcRegister0_0_3);
        value97 = min(value96, float(1.0f));
        value98 = asuint(value97.x);
        dxbcRegister0_0_3 = value98.x;
        value99 = asfloat(dxbcRegister0_0_3);
        value100 = asfloat(dxbcRegister0_0_3);
        value101 = asfloat(dxbcRegister0_0_3);
        value102 = asfloat(dxbcRegister0_0_3);
        value103 = (-value99);
        preciseValue104 = (value103 + float(1.0f));
        value105 = asuint(preciseValue104.x);
        dxbcRegister0_0_3 = value105.x;
        sample6 = (g_armorDepth.SampleLevel(SS_FILTER_POINT_shared, float2(dxbcRegister0_1_2, dxbcRegister0_1_1),
            float(0.0f))).yzwx;
        dxbcRegister0_2_3 = sample6.w;
        value106 = (-dxbcRegister0_2_3);
        preciseValue107 = (value106 + float(1.0f));
        dxbcRegister0_2_3 = preciseValue107.x;
        value108 = (-g_farNearPlane.x);
        preciseValue109 = (value108 + g_farNearPlane.z);
        dxbcRegister0_3_3 = preciseValue109.x;
        preciseValue110 = mad(dxbcRegister0_2_3, dxbcRegister0_3_3, g_farNearPlane.x);
        dxbcRegister0_2_3 = preciseValue110.x;
        preciseValue111 = (g_farNearPlane.z / dxbcRegister0_2_3);
        dxbcRegister0_2_3 = preciseValue111.x;
        sample7 = g_armorDepth.SampleLevel(SS_FILTER_POINT_shared, float2(dxbcRegister0_1_0, dxbcRegister0_1_1),
            float(0.0f));
        dxbcRegister0_1_0 = sample7.x;
        value112 = (-dxbcRegister0_1_0);
        preciseValue113 = (value112 + float(1.0f));
        dxbcRegister0_1_0 = preciseValue113.x;
        preciseValue114 = mad(dxbcRegister0_1_0, dxbcRegister0_3_3, g_farNearPlane.x);
        dxbcRegister0_1_0 = preciseValue114.x;
        preciseValue115 = (g_farNearPlane.z / dxbcRegister0_1_0);
        dxbcRegister0_1_0 = preciseValue115.x;
        sample8 = (g_armorDepth.SampleLevel(SS_FILTER_POINT_shared, float2(dxbcRegister0_1_2, dxbcRegister0_1_3),
            float(0.0f))).yzwx;
        dxbcRegister0_1_3 = sample8.w;
        value116 = (-dxbcRegister0_1_3);
        preciseValue117 = (value116 + float(1.0f));
        dxbcRegister0_1_3 = preciseValue117.x;
        preciseValue118 = mad(dxbcRegister0_1_3, dxbcRegister0_3_3, g_farNearPlane.x);
        dxbcRegister0_1_3 = preciseValue118.x;
        preciseValue119 = (g_farNearPlane.z / dxbcRegister0_1_3);
        dxbcRegister0_1_3 = preciseValue119.x;
        value120 = (-dxbcRegister0_2_3);
        preciseValue121 = (value120.xx + float2(dxbcRegister0_1_0, dxbcRegister0_1_3));
        dxbcRegister0_1_0 = preciseValue121.x;
        dxbcRegister0_1_3 = preciseValue121.y;
        value122 = abs(dxbcRegister0_1_3);
        value123 = abs(dxbcRegister0_1_0);
        preciseValue124 = (value122 + value123);
        dxbcRegister0_1_0 = preciseValue124.x;
        preciseValue125 = (float2(dxbcRegister0_1_2, dxbcRegister0_1_1) / float2(g_DRRParams.x, g_DRRParams.y));
        dxbcRegister0_4_0 = preciseValue125.x;
        dxbcRegister0_4_1 = preciseValue125.y;
        value126 = (-float4(g_cameraDirsVS[0][0], g_cameraDirsVS[0][1], g_cameraDirsVS[0][2],
            g_cameraDirsVS[0][3]));
        preciseValue127 = (value126 + float4(g_cameraDirsVS[1][0], g_cameraDirsVS[1][1], g_cameraDirsVS[1][2],
            g_cameraDirsVS[1][3]));
        dxbcRegister0_5_0 = preciseValue127.x;
        dxbcRegister0_5_1 = preciseValue127.y;
        dxbcRegister0_5_2 = preciseValue127.z;
        dxbcRegister0_5_3 = preciseValue127.w;
        preciseValue128 = mad(float4(dxbcRegister0_4_1, dxbcRegister0_4_1, dxbcRegister0_4_1, dxbcRegister0_4_1),
            float4(dxbcRegister0_5_0, dxbcRegister0_5_1, dxbcRegister0_5_2, dxbcRegister0_5_3),
            float4(g_cameraDirsVS[0][0], g_cameraDirsVS[0][1], g_cameraDirsVS[0][2], g_cameraDirsVS[0][3]));
        dxbcRegister0_5_0 = preciseValue128.x;
        dxbcRegister0_5_1 = preciseValue128.y;
        dxbcRegister0_5_2 = preciseValue128.z;
        dxbcRegister0_5_3 = preciseValue128.w;
        value129 = (-float2(dxbcRegister0_5_0, dxbcRegister0_5_1));
        preciseValue130 = (value129 + float2(dxbcRegister0_5_2, dxbcRegister0_5_3));
        dxbcRegister0_4_1 = preciseValue130.x;
        dxbcRegister0_4_2 = preciseValue130.y;
        preciseValue131 = mad(float2(dxbcRegister0_4_0, dxbcRegister0_4_0), float2(dxbcRegister0_4_1,
            dxbcRegister0_4_2), float2(dxbcRegister0_5_0, dxbcRegister0_5_1));
        dxbcRegister0_4_0 = preciseValue131.x;
        dxbcRegister0_4_1 = preciseValue131.y;
        preciseValue132 = (float2(dxbcRegister0_4_0, dxbcRegister0_4_1) / float2(g_farPlane.x, g_farPlane.x));
        dxbcRegister0_4_0 = preciseValue132.x;
        dxbcRegister0_4_1 = preciseValue132.y;
        dxbcMoveSnapshot2 = 1.0f;
        dxbcRegister0_4_2 = dxbcMoveSnapshot2;
        value133 = asfloat(dxbcRegister0_0_0);
        value134 = asfloat(dxbcRegister0_0_1);
        value135 = asfloat(dxbcRegister0_0_2);
        value136 = asfloat(dxbcRegister0_0_0);
        value137 = (-float3(dxbcRegister0_4_0, dxbcRegister0_4_1, dxbcRegister0_4_2));
        value138 = dot(float3(value133, value134, value135), value137);
        value139 = asuint(value138.x);
        dxbcRegister0_0_0 = value139.x;
        value140 = asfloat(dxbcRegister0_0_0);
        value141 = asfloat(dxbcRegister0_0_0);
        value142 = asfloat(dxbcRegister0_0_0);
        value143 = asfloat(dxbcRegister0_0_0);
        preciseValue144 = (value140 * dxbcRegister0_1_0);
        value145 = asuint(preciseValue144.x);
        dxbcRegister0_0_0 = value145.x;
        value146 = asfloat(dxbcRegister0_0_0);
        value147 = asfloat(dxbcRegister0_0_0);
        value148 = asfloat(dxbcRegister0_0_0);
        value149 = asfloat(dxbcRegister0_0_0);
        preciseValue150 = (value146 * g_farPlane.x);
        value151 = asuint(preciseValue150.x);
        dxbcRegister0_0_0 = value151.x;
        value152 = asfloat(dxbcRegister0_0_0);
        value153 = asfloat(dxbcRegister0_0_0);
        value154 = asfloat(dxbcRegister0_0_0);
        value155 = asfloat(dxbcRegister0_0_0);
        value156 = uint((value152.x >= 0.03f ? 0xffffffffu : 0u));
        dxbcRegister0_0_0 = value156.x;
        value157 = (dxbcRegister0_0_0 & uint(1065353216u));
        dxbcRegister0_0_0 = value157.x;
        value158 = asfloat(dxbcRegister0_0_3);
        value159 = asfloat(dxbcRegister0_0_3);
        value160 = asfloat(dxbcRegister0_0_3);
        value161 = asfloat(dxbcRegister0_0_3);
        value162 = asfloat(dxbcRegister0_0_0);
        value163 = asfloat(dxbcRegister0_0_0);
        value164 = asfloat(dxbcRegister0_0_0);
        value165 = asfloat(dxbcRegister0_0_0);
        preciseValue166 = (value158 + value162);
        value167 = asuint(preciseValue166.x);
        dxbcRegister0_0_0 = value167.x;
        value168 = asfloat(dxbcRegister0_0_0);
        value169 = asfloat(dxbcRegister0_0_0);
        value170 = asfloat(dxbcRegister0_0_0);
        value171 = asfloat(dxbcRegister0_0_0);
        value172 = min(value168, float(1.0f));
        value173 = asuint(value172.x);
        dxbcRegister0_0_0 = value173.x;
        value174 = asfloat(dxbcRegister0_0_0);
        value175 = asfloat(dxbcRegister0_0_0);
        value176 = asfloat(dxbcRegister0_0_0);
        value177 = asfloat(dxbcRegister0_0_0);
        preciseValue178 = (value174 * g_edgeAlpha);
        value179 = asuint(preciseValue178.x);
        dxbcRegister0_0_0 = value179.x;
        value180 = uint3((dxbcRegister0_2_0 < 1e-04f ? 0xffffffffu : 0u),
            (dxbcRegister0_2_1 < 1e-04f ? 0xffffffffu : 0u), (dxbcRegister0_2_2 < 1e-04f ? 0xffffffffu : 0u));
        dxbcRegister0_0_1 = value180.x;
        dxbcRegister0_0_2 = value180.y;
        dxbcRegister0_0_3 = value180.z;
        value181 = (dxbcRegister0_0_2 & dxbcRegister0_0_1);
        dxbcRegister0_0_1 = value181.x;
        value182 = (dxbcRegister0_0_3 & dxbcRegister0_0_1);
        dxbcRegister0_0_1 = value182.x;
        if ((dxbcRegister0_0_1 != 0)) {
            value183 = asfloat(dxbcRegister0_0_0);
            value184 = asfloat(dxbcRegister0_0_0);
            value185 = asfloat(dxbcRegister0_0_0);
            value186 = asfloat(dxbcRegister0_0_0);
            value187 = uint((1e-04f < value184.x ? 0xffffffffu : 0u));
            dxbcRegister0_0_1 = value187.x;
            if ((dxbcRegister0_0_1 != 0)) {
                dxbcMoveSnapshot3 = 1.0f;
                dxbcMoveSnapshot4 = 1.0f;
                dxbcMoveSnapshot5 = 1.0f;
                dxbcRegister2_0_0 = dxbcMoveSnapshot3;
                dxbcRegister2_0_1 = dxbcMoveSnapshot4;
                dxbcRegister2_0_2 = dxbcMoveSnapshot5;
                value188 = asfloat(dxbcRegister0_0_0);
                value189 = asfloat(dxbcRegister0_0_0);
                value190 = asfloat(dxbcRegister0_0_0);
                value191 = asfloat(dxbcRegister0_0_0);
                dxbcMoveSnapshot6 = value191.x;
                dxbcRegister2_0_3 = dxbcMoveSnapshot6;
                output.sv_target0 = float4(dxbcRegister2_0_0, dxbcRegister2_0_1, dxbcRegister2_0_2, dxbcRegister2_0_3);
                return output;
            }
            else {
                if ((4294967295u != 0)) {
                    discard;
                }
            }
        }
        sample9 = (tex2Dlod(g_hierarchicalZMapSampler, float4(float2(dxbcRegister0_1_2, dxbcRegister0_1_1), 0.0f,
            float(0.0f)))).yxzw;
        value192 = asuint(sample9.y);
        dxbcRegister0_0_1 = value192.x;
        value193 = asfloat(dxbcRegister0_0_1);
        value194 = asfloat(dxbcRegister0_0_1);
        value195 = asfloat(dxbcRegister0_0_1);
        value196 = asfloat(dxbcRegister0_0_1);
        value197 = (-value193);
        preciseValue198 = (value197 + dxbcRegister0_2_3);
        value199 = asuint(preciseValue198.x);
        dxbcRegister0_0_1 = value199.x;
        value200 = asfloat(dxbcRegister0_0_1);
        value201 = asfloat(dxbcRegister0_0_1);
        value202 = asfloat(dxbcRegister0_0_1);
        value203 = asfloat(dxbcRegister0_0_1);
        preciseValue204 = mad(value201, g_farPlane.x, float(-0.02f));
        value205 = asuint(preciseValue204.x);
        dxbcRegister0_0_1 = value205.x;
        value206 = asfloat(dxbcRegister0_0_1);
        value207 = asfloat(dxbcRegister0_0_1);
        value208 = asfloat(dxbcRegister0_0_1);
        value209 = asfloat(dxbcRegister0_0_1);
        preciseValue210 = saturate((value207 * float(33.333332f)));
        value211 = asuint(preciseValue210.x);
        dxbcRegister0_0_1 = value211.x;
        value212 = asfloat(dxbcRegister0_0_1);
        value213 = asfloat(dxbcRegister0_0_1);
        value214 = asfloat(dxbcRegister0_0_1);
        value215 = asfloat(dxbcRegister0_0_1);
        preciseValue216 = mad(value214, float(-2.0f), float(3.0f));
        value217 = asuint(preciseValue216.x);
        dxbcRegister0_0_2 = value217.x;
        value218 = asfloat(dxbcRegister0_0_1);
        value219 = asfloat(dxbcRegister0_0_1);
        value220 = asfloat(dxbcRegister0_0_1);
        value221 = asfloat(dxbcRegister0_0_1);
        value222 = asfloat(dxbcRegister0_0_1);
        value223 = asfloat(dxbcRegister0_0_1);
        value224 = asfloat(dxbcRegister0_0_1);
        value225 = asfloat(dxbcRegister0_0_1);
        preciseValue226 = (value219 * value223);
        value227 = asuint(preciseValue226.x);
        dxbcRegister0_0_1 = value227.x;
        value228 = asfloat(dxbcRegister0_0_1);
        value229 = asfloat(dxbcRegister0_0_1);
        value230 = asfloat(dxbcRegister0_0_1);
        value231 = asfloat(dxbcRegister0_0_1);
        value232 = asfloat(dxbcRegister0_0_2);
        value233 = asfloat(dxbcRegister0_0_2);
        value234 = asfloat(dxbcRegister0_0_2);
        value235 = asfloat(dxbcRegister0_0_2);
        preciseValue236 = (value229 * value233);
        value237 = asuint(preciseValue236.x);
        dxbcRegister0_0_1 = value237.x;
        value238 = asfloat(dxbcRegister0_0_1);
        value239 = asfloat(dxbcRegister0_0_1);
        value240 = asfloat(dxbcRegister0_0_1);
        value241 = asfloat(dxbcRegister0_0_1);
        value242 = (-value238);
        preciseValue243 = mad(value242, float(0.4f), float(1.0f));
        value244 = asuint(preciseValue243.x);
        dxbcRegister0_0_1 = value244.x;
        value245 = asfloat(dxbcRegister0_0_1);
        value246 = asfloat(dxbcRegister0_0_1);
        value247 = asfloat(dxbcRegister0_0_1);
        value248 = asfloat(dxbcRegister0_0_1);
        preciseValue249 = (value247 * g_blendAlpha);
        value250 = asuint(preciseValue249.x);
        dxbcRegister0_0_2 = value250.x;
        value251 = asfloat(dxbcRegister0_0_1);
        value252 = asfloat(dxbcRegister0_0_1);
        value253 = asfloat(dxbcRegister0_0_1);
        value254 = asfloat(dxbcRegister0_0_1);
        value255 = (-value251);
        preciseValue256 = mad(value255, g_blendAlpha, float(1.0f));
        value257 = asuint(preciseValue256.x);
        dxbcRegister0_0_1 = value257.x;
        value258 = asfloat(dxbcRegister0_0_0);
        value259 = asfloat(dxbcRegister0_0_0);
        value260 = asfloat(dxbcRegister0_0_0);
        value261 = asfloat(dxbcRegister0_0_0);
        value262 = asfloat(dxbcRegister0_0_1);
        value263 = asfloat(dxbcRegister0_0_1);
        value264 = asfloat(dxbcRegister0_0_1);
        value265 = asfloat(dxbcRegister0_0_1);
        value266 = asfloat(dxbcRegister0_0_2);
        value267 = asfloat(dxbcRegister0_0_2);
        value268 = asfloat(dxbcRegister0_0_2);
        value269 = asfloat(dxbcRegister0_0_2);
        preciseValue270 = mad(value259, value263, value267);
        value271 = asuint(preciseValue270.x);
        dxbcRegister0_0_1 = value271.x;
        value272 = (-float3(dxbcRegister0_3_0, dxbcRegister0_3_1, dxbcRegister0_3_2));
        preciseValue273 = (value272 + float3(1.0f, 1.0f, 1.0f));
        dxbcRegister0_2_0 = preciseValue273.x;
        dxbcRegister0_2_1 = preciseValue273.y;
        dxbcRegister0_2_2 = preciseValue273.z;
        value274 = asfloat(dxbcRegister0_0_0);
        value275 = asfloat(dxbcRegister0_0_0);
        value276 = asfloat(dxbcRegister0_0_0);
        value277 = asfloat(dxbcRegister0_0_0);
        preciseValue278 = mad(float3(value274, value276, value277), float3(dxbcRegister0_2_0, dxbcRegister0_2_1,
            dxbcRegister0_2_2), float3(dxbcRegister0_3_0, dxbcRegister0_3_1, dxbcRegister0_3_2));
        value279 = asuint(preciseValue278.x);
        dxbcRegister0_0_0 = value279.x;
        value280 = asuint(preciseValue278.y);
        dxbcRegister0_0_2 = value280.x;
        value281 = asuint(preciseValue278.z);
        dxbcRegister0_0_3 = value281.x;
        sample10 = g_bbCopy.SampleLevel(SS_FILTER_POINT_shared, float2(dxbcRegister0_1_2, dxbcRegister0_1_1),
            float(0.0f));
        dxbcRegister0_1_0 = sample10.x;
        dxbcRegister0_1_1 = sample10.y;
        dxbcRegister0_1_2 = sample10.z;
        value282 = dot(float3(dxbcRegister0_1_0, dxbcRegister0_1_1, dxbcRegister0_1_2), float3(0.3f, 0.6f, 0.1f));
        dxbcRegister0_1_3 = value282.x;
        value283 = (-float3(dxbcRegister0_1_0, dxbcRegister0_1_1, dxbcRegister0_1_2));
        preciseValue284 = (value283 + float3(dxbcRegister0_1_3, dxbcRegister0_1_3, dxbcRegister0_1_3));
        dxbcRegister0_2_0 = preciseValue284.x;
        dxbcRegister0_2_1 = preciseValue284.y;
        dxbcRegister0_2_2 = preciseValue284.z;
        preciseValue285 = mad(float3(g_desatAmount, g_desatAmount, g_desatAmount), float3(dxbcRegister0_2_0,
            dxbcRegister0_2_1, dxbcRegister0_2_2), float3(dxbcRegister0_1_0, dxbcRegister0_1_1, dxbcRegister0_1_2));
        dxbcRegister0_1_0 = preciseValue285.x;
        dxbcRegister0_1_1 = preciseValue285.y;
        dxbcRegister0_1_2 = preciseValue285.z;
        value286 = asfloat(dxbcRegister0_0_0);
        value287 = asfloat(dxbcRegister0_0_0);
        value288 = asfloat(dxbcRegister0_0_2);
        value289 = asfloat(dxbcRegister0_0_3);
        value290 = (-float3(dxbcRegister0_1_0, dxbcRegister0_1_1, dxbcRegister0_1_2));
        preciseValue291 = (float3(value286, value288, value289) + value290);
        value292 = asuint(preciseValue291.x);
        dxbcRegister0_0_0 = value292.x;
        value293 = asuint(preciseValue291.y);
        dxbcRegister0_0_2 = value293.x;
        value294 = asuint(preciseValue291.z);
        dxbcRegister0_0_3 = value294.x;
        value295 = asfloat(dxbcRegister0_0_1);
        value296 = asfloat(dxbcRegister0_0_1);
        value297 = asfloat(dxbcRegister0_0_1);
        value298 = asfloat(dxbcRegister0_0_1);
        value299 = asfloat(dxbcRegister0_0_0);
        value300 = asfloat(dxbcRegister0_0_2);
        value301 = asfloat(dxbcRegister0_0_3);
        value302 = asfloat(dxbcRegister0_0_0);
        preciseValue303 = mad(float3(value295, value296, value297), float3(value299, value300, value301),
            float3(dxbcRegister0_1_0, dxbcRegister0_1_1, dxbcRegister0_1_2));
        dxbcRegister2_0_0 = preciseValue303.x;
        dxbcRegister2_0_1 = preciseValue303.y;
        dxbcRegister2_0_2 = preciseValue303.z;
        dxbcMoveSnapshot7 = 1.0f;
        dxbcRegister2_0_3 = dxbcMoveSnapshot7;
        output.sv_target0 = float4(dxbcRegister2_0_0, dxbcRegister2_0_1, dxbcRegister2_0_2, dxbcRegister2_0_3);
    }
    return output;
}

technique Apply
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
            DepthFunc = (g_reverseDepthEnable) ? GEQUAL : LEQUAL;
            CullMode = NONE;
            FillMode = SOLID;
            StencilFunc = DISABLE;
            StencilFail = KEEP;
            StencilDepthFail = KEEP;
            StencilPass = KEEP;
            StencilRef = 0;
            StencilMask = 0;
            StencilWriteMask = 0;
            ColorWriteMask0 = ALL;
            ColorWriteMask1 = NONE;
            ColorWriteMask2 = NONE;
            ColorWriteMask3 = NONE;
            ColorWriteMask4 = NONE;
            MultisampleEnable = false;
            AlphaToCoverage = false;
        };
        VertexShader = compile vs_5 fxo_entry0();
        PixelShader = compile ps_5 fxo_entry1();
    }
}

technique ClearCollision
{
    pass Main
    {
        RenderState = RenderState
        {
            BlendEnable = false;
            SrcBlend = ONE;
            DestBlend = ONE;
            BlendOp = ADD;
            SrcBlendAlpha = ONE;
            DestBlendAlpha = ONE;
            BlendOpAlpha = ADD;
            DepthAccess = READ_WRITE;
            DepthBias = 0.0;
            SlopeScaledDepthBias = 0.0;
            DepthFunc = (g_reverseDepthEnable) ? GEQUAL : LEQUAL;
            CullMode = CCW;
            FillMode = SOLID;
            StencilFunc = DISABLE;
            StencilFail = KEEP;
            StencilDepthFail = KEEP;
            StencilPass = KEEP;
            StencilRef = 0;
            StencilMask = 0;
            StencilWriteMask = 0;
            ColorWriteMask0 = ALL;
            ColorWriteMask1 = ALL;
            ColorWriteMask2 = ALL;
            ColorWriteMask3 = ALL;
            ColorWriteMask4 = NONE;
            MultisampleEnable = false;
            AlphaToCoverage = false;
        };
        ComputeShader = compile cs_5_0 fxo_entry2();
    }
}

technique DrawCollision
{
    pass Main
    {
        RenderState = RenderState
        {
            BlendEnable = false;
            SrcBlend = ONE;
            DestBlend = ONE;
            BlendOp = ADD;
            SrcBlendAlpha = ONE;
            DestBlendAlpha = ONE;
            BlendOpAlpha = ADD;
            DepthAccess = READ_WRITE;
            DepthBias = 0.0;
            SlopeScaledDepthBias = 0.0;
            DepthFunc = (g_reverseDepthEnable) ? GEQUAL : LEQUAL;
            CullMode = NONE;
            FillMode = SOLID;
            StencilFunc = DISABLE;
            StencilFail = KEEP;
            StencilDepthFail = KEEP;
            StencilPass = KEEP;
            StencilRef = 0;
            StencilMask = 0;
            StencilWriteMask = 0;
            ColorWriteMask0 = ALL;
            ColorWriteMask1 = ALL;
            ColorWriteMask2 = ALL;
            ColorWriteMask3 = ALL;
            ColorWriteMask4 = NONE;
            MultisampleEnable = false;
            AlphaToCoverage = false;
        };
        VertexShader = compile vs_5 fxo_entry3();
        PixelShader = compile ps_5 fxo_entry4();
    }
}

technique DrawCollisionDepth
{
    pass Main
    {
        RenderState = RenderState
        {
            BlendEnable = false;
            SrcBlend = ONE;
            DestBlend = ONE;
            BlendOp = ADD;
            SrcBlendAlpha = ONE;
            DestBlendAlpha = ONE;
            BlendOpAlpha = ADD;
            DepthAccess = READ_WRITE;
            DepthBias = 0.0;
            SlopeScaledDepthBias = 0.0;
            DepthFunc = (g_reverseDepthEnable) ? GEQUAL : LEQUAL;
            CullMode = NONE;
            FillMode = SOLID;
            StencilFunc = DISABLE;
            StencilFail = KEEP;
            StencilDepthFail = KEEP;
            StencilPass = KEEP;
            StencilRef = 0;
            StencilMask = 0;
            StencilWriteMask = 0;
            ColorWriteMask0 = ALL;
            ColorWriteMask1 = ALL;
            ColorWriteMask2 = ALL;
            ColorWriteMask3 = ALL;
            ColorWriteMask4 = NONE;
            MultisampleEnable = false;
            AlphaToCoverage = false;
        };
        VertexShader = compile vs_5 fxo_entry3();
        PixelShader = compile ps_5 fxo_entry5();
    }
}

technique DrawHitsCache
{
    pass Main
    {
        RenderState = RenderState
        {
            BlendEnable = false;
            SrcBlend = ONE;
            DestBlend = ONE;
            BlendOp = ADD;
            SrcBlendAlpha = ONE;
            DestBlendAlpha = ONE;
            BlendOpAlpha = ADD;
            DepthAccess = READ;
            DepthBias = 0.0;
            SlopeScaledDepthBias = 0.0;
            DepthFunc = (g_reverseDepthEnable) ? GEQUAL : LEQUAL;
            CullMode = NONE;
            FillMode = SOLID;
            StencilFunc = DISABLE;
            StencilFail = KEEP;
            StencilDepthFail = KEEP;
            StencilPass = KEEP;
            StencilRef = 0;
            StencilMask = 0;
            StencilWriteMask = 0;
            ColorWriteMask0 = ALL;
            ColorWriteMask1 = ALL;
            ColorWriteMask2 = ALL;
            ColorWriteMask3 = ALL;
            ColorWriteMask4 = NONE;
            MultisampleEnable = false;
            AlphaToCoverage = false;
        };
        VertexShader = compile vs_5 fxo_entry3();
        PixelShader = compile ps_5 fxo_entry6();
    }
}

technique DrawSelection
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
            DepthBias = 1e-04;
            SlopeScaledDepthBias = 0.0;
            DepthFunc = (g_reverseDepthEnable) ? GEQUAL : LEQUAL;
            CullMode = NONE;
            FillMode = SOLID;
            StencilFunc = DISABLE;
            StencilFail = KEEP;
            StencilDepthFail = KEEP;
            StencilPass = KEEP;
            StencilRef = 0;
            StencilMask = 0;
            StencilWriteMask = 0;
            ColorWriteMask0 = ALL;
            ColorWriteMask1 = ALL;
            ColorWriteMask2 = ALL;
            ColorWriteMask3 = ALL;
            ColorWriteMask4 = NONE;
            MultisampleEnable = false;
            AlphaToCoverage = false;
        };
        VertexShader = compile vs_5 fxo_entry7();
        PixelShader = compile ps_5 fxo_entry8();
    }
}

technique EdgeDetect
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
            DepthFunc = (g_reverseDepthEnable) ? GEQUAL : LEQUAL;
            CullMode = NONE;
            FillMode = SOLID;
            StencilFunc = DISABLE;
            StencilFail = KEEP;
            StencilDepthFail = KEEP;
            StencilPass = KEEP;
            StencilRef = 0;
            StencilMask = 0;
            StencilWriteMask = 0;
            ColorWriteMask0 = ALL;
            ColorWriteMask1 = NONE;
            ColorWriteMask2 = NONE;
            ColorWriteMask3 = NONE;
            ColorWriteMask4 = NONE;
            MultisampleEnable = false;
            AlphaToCoverage = false;
        };
        VertexShader = compile vs_5 fxo_entry0();
        PixelShader = compile ps_5 fxo_entry9(g_showProbability, g_useHEShell);
    }
}

technique EdgeDetectSimple
{
    pass Main
    {
        RenderState = RenderState
        {
            BlendEnable = false;
            SrcBlend = ONE;
            DestBlend = ONE;
            BlendOp = ADD;
            SrcBlendAlpha = ONE;
            DestBlendAlpha = ONE;
            BlendOpAlpha = ADD;
            DepthAccess = NONE;
            DepthBias = 0.0;
            SlopeScaledDepthBias = 0.0;
            DepthFunc = (g_reverseDepthEnable) ? GEQUAL : LEQUAL;
            CullMode = NONE;
            FillMode = SOLID;
            StencilFunc = DISABLE;
            StencilFail = KEEP;
            StencilDepthFail = KEEP;
            StencilPass = KEEP;
            StencilRef = 0;
            StencilMask = 0;
            StencilWriteMask = 0;
            ColorWriteMask0 = ALL;
            ColorWriteMask1 = NONE;
            ColorWriteMask2 = NONE;
            ColorWriteMask3 = NONE;
            ColorWriteMask4 = NONE;
            MultisampleEnable = false;
            AlphaToCoverage = false;
        };
        VertexShader = compile vs_5 fxo_entry0();
        PixelShader = compile ps_5 fxo_entry9(g_showProbability, g_useHEShell);
    }
}

