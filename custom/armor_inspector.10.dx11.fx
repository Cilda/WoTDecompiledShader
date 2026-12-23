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
selection bool g_showProbability = false : [true, false];
selection bool g_useHEShell = false : [true, false];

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
    float4 v0 = 0;
    float4 v1 = 0;
    float4 o0 = 0;
    float4 o1 = 0;

    v0.xyzw = input.position0;
    v1.xy = input.texcoord0;

    o0.xy = (v0.xyxx).xy;
    o0.zw = (float4(0.0f, 0.0f, 0.0f, 1.0f)).zw;
    o1.xy = (v1.xyxx).xy;
    output.sv_position0 = o0.xyzw;
    output.texcoord0 = o1.xy;
    return output;
}

PS_OUTPUT fxo_entry1(VS_OUTPUT input)
{
    PS_OUTPUT output;
    float4 v0 = 0;
    float4 v1 = 0;
    float4 o0 = 0;
    uint4 r0 = 0u;

    v0.xyzw = input.sv_position0;
    v1.xy = input.texcoord0;

    r0.xy = asuint((saturate(v1.xyxx))).xy;
    precise float4 fxo_shader_fxo_precise_44 = asfloat(r0.xyxx) * float4(g_DRRParams.x, g_DRRParams.y, g_DRRParams.z, g_DRRParams.w).xyxx;
    r0.xy = asuint((fxo_shader_fxo_precise_44)).xy;
    o0.xyzw = (tex2Dlod(g_finalMapSampler, float4(asfloat(r0.xyxx).xy, 0.0f, (0.0f).xxxx.x)).xyzw).xyzw;
    output.sv_target0 = o0.xyzw;
    return output;
}

[numthreads(1, 1, 1)]
void fxo_entry2()
{

    g_counter.Store(asuint((0.0f).xxxx).x + 0u, asuint((0.0f).xxxx).x);
    return;
}

VS_OUTPUT_1 fxo_entry3(VS_INPUT_1 input)
{
    VS_OUTPUT_1 output;
    float4 v0 = 0;
    float4 v1 = 0;
    float4 v2 = 0;
    float4 o0 = 0;
    float4 o1 = 0;
    float4 o2 = 0;
    float4 o3 = 0;
    float4 o4 = 0;
    uint4 r0 = 0u;
    uint4 r1 = 0u;

    v0.xyz = input.position0;
    v1.xyz = input.normal0;
    v2.xyzw = input.color0;

    precise float4 fxo_shader_fxo_precise_0 = v0.yyyy * float4(g_worldMatrix[1][0], g_worldMatrix[1][1], g_worldMatrix[1][2], g_worldMatrix[1][3]).xyzw;
    r0.xyzw = asuint((fxo_shader_fxo_precise_0)).xyzw;
    precise float4 fxo_shader_fxo_precise_188 = mad(v0.xxxx, float4(g_worldMatrix[0][0], g_worldMatrix[0][1], g_worldMatrix[0][2], g_worldMatrix[0][3]).xyzw, asfloat(r0.xyzw));
    r0.xyzw = asuint((fxo_shader_fxo_precise_188)).xyzw;
    precise float4 fxo_shader_fxo_precise_402 = mad(v0.zzzz, float4(g_worldMatrix[2][0], g_worldMatrix[2][1], g_worldMatrix[2][2], g_worldMatrix[2][3]).xyzw, asfloat(r0.xyzw));
    r0.xyzw = asuint((fxo_shader_fxo_precise_402)).xyzw;
    precise float4 fxo_shader_fxo_precise_616 = asfloat(r0.xyzw) + float4(g_worldMatrix[3][0], g_worldMatrix[3][1], g_worldMatrix[3][2], g_worldMatrix[3][3]).xyzw;
    r0.xyzw = asuint((fxo_shader_fxo_precise_616)).xyzw;
    precise float4 fxo_shader_fxo_precise_817 = asfloat(r0.yyyy) * float4(g_jitteredViewProjMat[1][0], g_jitteredViewProjMat[1][1], g_jitteredViewProjMat[1][2], g_jitteredViewProjMat[1][3]).xyzw;
    r1.xyzw = asuint((fxo_shader_fxo_precise_817)).xyzw;
    precise float4 fxo_shader_fxo_precise_1050 = mad(asfloat(r0.xxxx), float4(g_jitteredViewProjMat[0][0], g_jitteredViewProjMat[0][1], g_jitteredViewProjMat[0][2], g_jitteredViewProjMat[0][3]).xyzw, asfloat(r1.xyzw));
    r1.xyzw = asuint((fxo_shader_fxo_precise_1050)).xyzw;
    precise float4 fxo_shader_fxo_precise_1307 = mad(asfloat(r0.zzzz), float4(g_jitteredViewProjMat[2][0], g_jitteredViewProjMat[2][1], g_jitteredViewProjMat[2][2], g_jitteredViewProjMat[2][3]).xyzw, asfloat(r1.xyzw));
    r1.xyzw = asuint((fxo_shader_fxo_precise_1307)).xyzw;
    precise float4 fxo_shader_fxo_precise_1564 = mad(asfloat(r0.wwww), float4(g_jitteredViewProjMat[3][0], g_jitteredViewProjMat[3][1], g_jitteredViewProjMat[3][2], g_jitteredViewProjMat[3][3]).xyzw, asfloat(r1.xyzw));
    o0.xyzw = (fxo_shader_fxo_precise_1564).xyzw;
    o1.xyzw = (asfloat(r0.xyzw)).xyzw;
    precise float4 fxo_shader_fxo_precise_1852 = v1.yyyy * float4(g_worldMatrix[1][0], g_worldMatrix[1][1], g_worldMatrix[1][2], g_worldMatrix[1][3]).xyzw;
    r0.xyzw = asuint((fxo_shader_fxo_precise_1852)).xyzw;
    precise float4 fxo_shader_fxo_precise_2046 = mad(v1.xxxx, float4(g_worldMatrix[0][0], g_worldMatrix[0][1], g_worldMatrix[0][2], g_worldMatrix[0][3]).xyzw, asfloat(r0.xyzw));
    r0.xyzw = asuint((fxo_shader_fxo_precise_2046)).xyzw;
    precise float4 fxo_shader_fxo_precise_2262 = mad(v1.zzzz, float4(g_worldMatrix[2][0], g_worldMatrix[2][1], g_worldMatrix[2][2], g_worldMatrix[2][3]).xyzw, asfloat(r0.xyzw));
    r0.xyzw = asuint((fxo_shader_fxo_precise_2262)).xyzw;
    precise float4 fxo_shader_fxo_precise_2478 = asfloat(r0.yyyy) * float4(g_viewMat[1][0], g_viewMat[1][1], g_viewMat[1][2], g_viewMat[1][3]).xyzx;
    r1.xyz = asuint((fxo_shader_fxo_precise_2478)).xyz;
    precise float4 fxo_shader_fxo_precise_2663 = mad(asfloat(r0.xxxx), float4(g_viewMat[0][0], g_viewMat[0][1], g_viewMat[0][2], g_viewMat[0][3]).xyzx, asfloat(r1.xyzx));
    r1.xyz = asuint((fxo_shader_fxo_precise_2663)).xyz;
    precise float4 fxo_shader_fxo_precise_2870 = mad(asfloat(r0.zzzz), float4(g_viewMat[2][0], g_viewMat[2][1], g_viewMat[2][2], g_viewMat[2][3]).xyzx, asfloat(r1.xyzx));
    r1.xyz = asuint((fxo_shader_fxo_precise_2870)).xyz;
    precise float4 fxo_shader_fxo_precise_3077 = mad(asfloat(r0.wwww), float4(g_viewMat[3][0], g_viewMat[3][1], g_viewMat[3][2], g_viewMat[3][3]).xyzx, asfloat(r1.xyzx));
    o2.xyz = (fxo_shader_fxo_precise_3077).xyz;
    o3.xyz = (asfloat(r0.xyzx)).xyz;
    o4.xyzw = (v2.xyzw).xyzw;
    output.sv_position0 = o0.xyzw;
    output.position1 = o1.xyzw;
    output.normal0 = o2.xyz;
    output.normal1 = o3.xyz;
    output.color0 = o4.xyzw;
    return output;
}

PS_OUTPUT fxo_entry4(VS_OUTPUT_1 input)
{
    PS_OUTPUT output;
    float4 v0 = 0;
    float4 v1 = 0;
    float4 v2 = 0;
    float4 v3 = 0;
    float4 v4 = 0;
    float4 o0 = 0;

    v0.xyzw = input.sv_position0;
    v1.xyzw = input.position1;
    v2.xyz = input.normal0;
    v3.xyz = input.normal1;
    v4.xyzw = input.color0;

    precise float4 fxo_shader_fxo_precise_0 = mad(v2.xyzx, float4(0.5f, 0.5f, 0.5f, 0.0f), float4(0.5f, 0.5f, 0.5f, 0.0f));
    o0.xyz = (fxo_shader_fxo_precise_0).xyz;
    o0.w = (v4.zzzz).w;
    output.sv_target0 = o0.xyzw;
    return output;
}

PS_OUTPUT fxo_entry5(VS_OUTPUT_1 input)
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
    v1.xyzw = input.position1;
    v2.xyz = input.normal0;
    v3.xyz = input.normal1;
    v4.xyzw = input.color0;

    precise float4 fxo_shader_fxo_precise_0 = v4.zzzz * (256.0f).xxxx;
    r0.x = asuint((fxo_shader_fxo_precise_0)).x;
    r0.x = asuint((asfloat(uint4(asfloat(r0.xxxx))))).x;
    r0.x = asuint((asfloat(uint4(g_tankMatInfos[asuint(asfloat(r0.xxxx)).x].words[(asuint((asfloat(8u)).xxxx).x >> 2u) + 0u], g_tankMatInfos[asuint(asfloat(r0.xxxx)).x].words[(asuint((asfloat(8u)).xxxx).x >> 2u) + 0u], g_tankMatInfos[asuint(asfloat(r0.xxxx)).x].words[(asuint((asfloat(8u)).xxxx).x >> 2u) + 0u], g_tankMatInfos[asuint(asfloat(r0.xxxx)).x].words[(asuint((asfloat(8u)).xxxx).x >> 2u) + 0u])))).x;
    r0.x = asuint((asfloat(((1e-05f).xxxx >= asfloat(r0.xxxx)) ? 0xffffffffu : 0u))).x;
    if (asuint((asfloat(r0.xxxx)).x) != 0u) {
        discard;
    }
    precise float4 fxo_shader_fxo_precise_687 = mad(v2.xyzx, float4(0.5f, 0.5f, 0.5f, 0.0f), float4(0.5f, 0.5f, 0.5f, 0.0f));
    o0.xyz = (fxo_shader_fxo_precise_687).xyz;
    o0.w = (v4.zzzz).w;
    output.sv_target0 = o0.xyzw;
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

    uint fxo_shader_fxo_atomic_previous_0;
    g_counter.InterlockedAdd(asuint((0.0f).xxxx).x, asuint((asfloat(1u)).xxxx).x, fxo_shader_fxo_atomic_previous_0);
    r0.x = (fxo_shader_fxo_atomic_previous_0.xxxx).x;
    r0.yz = asuint((asfloat(uint4(v0.xxyx)))).yz;
    uint fxo_shader_fxo_atomic_previous_225;
    InterlockedExchange(g_hitsHead[asuint(asfloat(r0.yzyy)).xy], asuint(asfloat(r0.xxxx)).x, fxo_shader_fxo_atomic_previous_225);
    r1.x = (fxo_shader_fxo_atomic_previous_225.xxxx).x;
    precise float4 fxo_shader_fxo_precise_426 = (-v1.xxyz) + float4(g_cameraPos.x, g_cameraPos.y, g_cameraPos.z, g_cameraPos.w).xxyz;
    r0.yzw = asuint((fxo_shader_fxo_precise_426)).yzw;
    r2.x = asuint((dot(v3.xyzx.xyz, v3.xyzx.xyz).xxxx)).x;
    r2.x = asuint((rsqrt(asfloat(r2.xxxx)))).x;
    precise float4 fxo_shader_fxo_precise_702 = asfloat(r2.xxxx) * v3.xyzx;
    r2.xyz = asuint((fxo_shader_fxo_precise_702)).xyz;
    r2.w = asuint((dot(asfloat(r0.yzwy).xyz, asfloat(r0.yzwy).xyz).xxxx)).w;
    r3.x = asuint((rsqrt(asfloat(r2.wwww)))).x;
    precise float4 fxo_shader_fxo_precise_938 = asfloat(r0.yyzw) * asfloat(r3.xxxx);
    r0.yzw = asuint((fxo_shader_fxo_precise_938)).yzw;
    r0.y = asuint((dot(asfloat(r2.xyzx).xyz, asfloat(r0.yzwy).xyz).xxxx)).y;
    r1.y = asuint((sqrt(asfloat(r2.wwww)))).y;
    r1.z = asuint((abs(asfloat(r0.yyyy)))).z;
    r1.w = asuint((v4.zzzz)).w;
    g_hitsNodeList[asuint(asfloat(r0.xxxx)).x].words[(asuint((0.0f).xxxx).x >> 2u) + 0u] = asuint(asfloat(r1.xwyz)).x;
    g_hitsNodeList[asuint(asfloat(r0.xxxx)).x].words[(asuint((0.0f).xxxx).x >> 2u) + 1u] = asuint(asfloat(r1.xwyz)).y;
    g_hitsNodeList[asuint(asfloat(r0.xxxx)).x].words[(asuint((0.0f).xxxx).x >> 2u) + 2u] = asuint(asfloat(r1.xwyz)).z;
    g_hitsNodeList[asuint(asfloat(r0.xxxx)).x].words[(asuint((0.0f).xxxx).x >> 2u) + 3u] = asuint(asfloat(r1.xwyz)).w;
    if (asuint(((asfloat(4294967295u)).xxxx).x) != 0u) {
        discard;
    }
    o0.xyzw = (float4(0.0f, 0.0f, 0.0f, 0.0f)).xyzw;
    output.sv_target0 = o0.xyzw;
    return output;
}

VS_OUTPUT_2 fxo_entry7(VS_INPUT_1 input)
{
    VS_OUTPUT_2 output;
    float4 v0 = 0;
    float4 v1 = 0;
    float4 v2 = 0;
    float4 o0 = 0;
    float4 o1 = 0;
    float4 o2 = 0;
    uint4 r0 = 0u;
    uint4 r1 = 0u;

    v0.xyz = input.position0;
    v1.xyz = input.normal0;
    v2.xyzw = input.color0;

    precise float4 fxo_shader_fxo_precise_0 = v0.yyyy * float4(g_worldMatrix[1][0], g_worldMatrix[1][1], g_worldMatrix[1][2], g_worldMatrix[1][3]).xyzw;
    r0.xyzw = asuint((fxo_shader_fxo_precise_0)).xyzw;
    precise float4 fxo_shader_fxo_precise_188 = mad(v0.xxxx, float4(g_worldMatrix[0][0], g_worldMatrix[0][1], g_worldMatrix[0][2], g_worldMatrix[0][3]).xyzw, asfloat(r0.xyzw));
    r0.xyzw = asuint((fxo_shader_fxo_precise_188)).xyzw;
    precise float4 fxo_shader_fxo_precise_402 = mad(v0.zzzz, float4(g_worldMatrix[2][0], g_worldMatrix[2][1], g_worldMatrix[2][2], g_worldMatrix[2][3]).xyzw, asfloat(r0.xyzw));
    r0.xyzw = asuint((fxo_shader_fxo_precise_402)).xyzw;
    precise float4 fxo_shader_fxo_precise_616 = asfloat(r0.xyzw) + float4(g_worldMatrix[3][0], g_worldMatrix[3][1], g_worldMatrix[3][2], g_worldMatrix[3][3]).xyzw;
    r0.xyzw = asuint((fxo_shader_fxo_precise_616)).xyzw;
    precise float4 fxo_shader_fxo_precise_817 = asfloat(r0.yyyy) * float4(g_jitteredViewProjMat[1][0], g_jitteredViewProjMat[1][1], g_jitteredViewProjMat[1][2], g_jitteredViewProjMat[1][3]).xyzw;
    r1.xyzw = asuint((fxo_shader_fxo_precise_817)).xyzw;
    precise float4 fxo_shader_fxo_precise_1050 = mad(asfloat(r0.xxxx), float4(g_jitteredViewProjMat[0][0], g_jitteredViewProjMat[0][1], g_jitteredViewProjMat[0][2], g_jitteredViewProjMat[0][3]).xyzw, asfloat(r1.xyzw));
    r1.xyzw = asuint((fxo_shader_fxo_precise_1050)).xyzw;
    precise float4 fxo_shader_fxo_precise_1307 = mad(asfloat(r0.zzzz), float4(g_jitteredViewProjMat[2][0], g_jitteredViewProjMat[2][1], g_jitteredViewProjMat[2][2], g_jitteredViewProjMat[2][3]).xyzw, asfloat(r1.xyzw));
    r1.xyzw = asuint((fxo_shader_fxo_precise_1307)).xyzw;
    precise float4 fxo_shader_fxo_precise_1564 = mad(asfloat(r0.wwww), float4(g_jitteredViewProjMat[3][0], g_jitteredViewProjMat[3][1], g_jitteredViewProjMat[3][2], g_jitteredViewProjMat[3][3]).xyzw, asfloat(r1.xyzw));
    o0.xyzw = (fxo_shader_fxo_precise_1564).xyzw;
    o1.xyzw = (asfloat(r0.xyzw)).xyzw;
    precise float4 fxo_shader_fxo_precise_1852 = v1.yyyy * float4(g_worldMatrix[1][0], g_worldMatrix[1][1], g_worldMatrix[1][2], g_worldMatrix[1][3]).xyzx;
    r0.xyz = asuint((fxo_shader_fxo_precise_1852)).xyz;
    precise float4 fxo_shader_fxo_precise_2044 = mad(v1.xxxx, float4(g_worldMatrix[0][0], g_worldMatrix[0][1], g_worldMatrix[0][2], g_worldMatrix[0][3]).xyzx, asfloat(r0.xyzx));
    r0.xyz = asuint((fxo_shader_fxo_precise_2044)).xyz;
    precise float4 fxo_shader_fxo_precise_2258 = mad(v1.zzzz, float4(g_worldMatrix[2][0], g_worldMatrix[2][1], g_worldMatrix[2][2], g_worldMatrix[2][3]).xyzx, asfloat(r0.xyzx));
    o2.xyz = (fxo_shader_fxo_precise_2258).xyz;
    output.sv_position0 = o0.xyzw;
    output.position1 = o1.xyzw;
    output.normal0 = o2.xyz;
    return output;
}

PS_OUTPUT fxo_entry8(VS_OUTPUT_2 input)
{
    PS_OUTPUT output;
    float4 v0 = 0;
    float4 v1 = 0;
    float4 v2 = 0;
    float4 o0 = 0;
    uint4 r0 = 0u;
    uint4 r1 = 0u;

    v0.xyzw = input.sv_position0;
    v1.xyzw = input.position1;
    v2.xyz = input.normal0;

    precise float4 fxo_shader_fxo_precise_0 = v1.xyzx + (-float4(g_selectionPos.x, g_selectionPos.y, g_selectionPos.z, g_selectionPos.w).xyzx);
    r0.xyz = asuint((fxo_shader_fxo_precise_0)).xyz;
    r0.x = asuint((dot(asfloat(r0.xyzx).xyz, asfloat(r0.xyzx).xyz).xxxx)).x;
    precise float4 fxo_shader_fxo_precise_254 = (-asfloat(r0.xxxx)) + (0.36f).xxxx;
    r0.y = asuint((fxo_shader_fxo_precise_254)).y;
    precise float4 fxo_shader_fxo_precise_367 = mad((-asfloat(r0.xxxx)), (2.7777777f).xxxx, (1.0f).xxxx);
    r0.x = asuint((fxo_shader_fxo_precise_367)).x;
    r0.x = asuint((max(asfloat(r0.xxxx), (0.0f).xxxx))).x;
    r0.y = asuint((asfloat((asfloat(r0.yyyy) < (0.0f).xxxx) ? 0xffffffffu : 0u))).y;
    if (asuint((asfloat(r0.yyyy)).x) != 0u) {
        discard;
    }
    r0.y = asuint((dot(v2.xyzx.xyz, v2.xyzx.xyz).xxxx)).y;
    r0.y = asuint((rsqrt(asfloat(r0.yyyy)))).y;
    precise float4 fxo_shader_fxo_precise_814 = asfloat(r0.yyyy) * v2.xxyz;
    r0.yzw = asuint((fxo_shader_fxo_precise_814)).yzw;
    precise float4 fxo_shader_fxo_precise_925 = abs(asfloat(r0.yyzw)) * abs(asfloat(r0.yyzw));
    r0.yzw = asuint((fxo_shader_fxo_precise_925)).yzw;
    precise float4 fxo_shader_fxo_precise_1055 = asfloat(r0.yzwy) * asfloat(r0.yzwy);
    r1.xyz = asuint((fxo_shader_fxo_precise_1055)).xyz;
    precise float4 fxo_shader_fxo_precise_1177 = asfloat(r1.xyzx) * asfloat(r1.xyzx);
    r1.xyz = asuint((fxo_shader_fxo_precise_1177)).xyz;
    precise float4 fxo_shader_fxo_precise_1299 = asfloat(r1.xyzx) * asfloat(r1.xyzx);
    r1.xyz = asuint((fxo_shader_fxo_precise_1299)).xyz;
    precise float4 fxo_shader_fxo_precise_1421 = asfloat(r0.yyzw) * asfloat(r1.xxyz);
    r0.yzw = asuint((fxo_shader_fxo_precise_1421)).yzw;
    precise float4 fxo_shader_fxo_precise_1543 = asfloat(r1.xyzx) * asfloat(r1.xyzx);
    r1.xyz = asuint((fxo_shader_fxo_precise_1543)).xyz;
    precise float4 fxo_shader_fxo_precise_1665 = asfloat(r0.yzyw) * asfloat(r1.xyxz);
    r1.xyw = asuint((fxo_shader_fxo_precise_1665)).xyw;
    precise float4 fxo_shader_fxo_precise_1787 = asfloat(r1.yyyy) + asfloat(r1.xxxx);
    r0.y = asuint((fxo_shader_fxo_precise_1787)).y;
    precise float4 fxo_shader_fxo_precise_1905 = mad(asfloat(r0.wwww), asfloat(r1.zzzz), asfloat(r0.yyyy));
    r0.y = asuint((fxo_shader_fxo_precise_1905)).y;
    precise float4 fxo_shader_fxo_precise_2045 = asfloat(r1.xxyw) / asfloat(r0.yyyy);
    r0.yzw = asuint((fxo_shader_fxo_precise_2045)).yzw;
    precise float4 fxo_shader_fxo_precise_2167 = v1.xzxy * float4(15.0f, 15.0f, 15.0f, 15.0f);
    r1.xyzw = asuint((fxo_shader_fxo_precise_2167)).xyzw;
    r1.z = asuint((tex2D(g_gridMapSampler, asfloat(r1.zwzz).xy).yzxw)).z;
    r1.x = asuint((tex2D(g_gridMapSampler, asfloat(r1.xyxx).xy).xyzw)).x;
    precise float4 fxo_shader_fxo_precise_2440 = asfloat(r0.wwww) * asfloat(r1.zzzz);
    r0.w = asuint((fxo_shader_fxo_precise_2440)).w;
    precise float4 fxo_shader_fxo_precise_2558 = mad(asfloat(r1.xxxx), asfloat(r0.zzzz), asfloat(r0.wwww));
    r0.z = asuint((fxo_shader_fxo_precise_2558)).z;
    precise float4 fxo_shader_fxo_precise_2698 = v1.yzyy * float4(15.0f, 15.0f, 0.0f, 0.0f);
    r1.xy = asuint((fxo_shader_fxo_precise_2698)).xy;
    r0.w = asuint((tex2D(g_gridMapSampler, asfloat(r1.xyxx).xy).yzwx)).w;
    precise float4 fxo_shader_fxo_precise_2896 = mad(asfloat(r0.wwww), asfloat(r0.yyyy), asfloat(r0.zzzz));
    r0.y = asuint((fxo_shader_fxo_precise_2896)).y;
    precise float4 fxo_shader_fxo_precise_3036 = asfloat(r0.xxxx) * asfloat(r0.yyyy);
    r0.x = asuint((fxo_shader_fxo_precise_3036)).x;
    precise float4 fxo_shader_fxo_precise_3154 = asfloat(r0.xxxx) * float4(g_edgeAlpha, 0.0f, 0.0f, 0.0f).xxxx;
    o0.xyzw = (fxo_shader_fxo_precise_3154).xyzw;
    output.sv_target0 = o0.xyzw;
    return output;
}

PS_OUTPUT fxo_entry9(VS_OUTPUT input, uniform bool fxo_selection0, uniform bool fxo_selection1)
{
    PS_OUTPUT output;
    float4 v0 = 0;
    float4 v1 = 0;
    float4 o0 = 0;
    uint4 r0 = 0u;
    uint4 r1 = 0u;
    uint4 r2 = 0u;
    uint4 r3 = 0u;
    uint4 r4 = 0u;
    uint4 r5 = 0u;
    if (fxo_selection1 == true) {
        if (fxo_selection0 == true) {
            uint4 r6 = 0u;
            uint4 r7 = 0u;
            uint4 r8 = 0u;
            uint4 r9 = 0u;
            uint4 r10 = 0u;
            uint4 r11 = 0u;
            float4 x0[25];

            v0.xyzw = input.sv_position0;
            v1.xy = input.texcoord0;

            r0.xy = asuint((saturate(v1.xyxx))).xy;
            precise float4 fxo_shader_fxo_precise_44 = asfloat(r0.yyxy) * float4(g_DRRParams.x, g_DRRParams.y, g_DRRParams.z, g_DRRParams.w).yyxy;
            r1.yz = asuint((fxo_shader_fxo_precise_44)).yz;
            r2.xyz = asuint((g_armorSRV.SampleLevel(SS_FILTER_POINT_shared, asfloat(r1.zyzz).xy, (0.0f).xxxx.x).xyzw)).xyz;
            precise float4 fxo_shader_fxo_precise_330 = asfloat(r1.zyyy) * float4(g_screen.x, g_screen.y, g_screen.z, g_screen.w).xyyy;
            r3.xyzw = asuint((fxo_shader_fxo_precise_330)).xyzw;
            r3.xyzw = asuint((asfloat(uint4(asfloat(r3.xyzw))))).xyzw;
            r0.z = asuint((((float4)asfloat(asuint(g_hitsHead[asint(asfloat(r3.xyzw)).xy]))).yzxw)).z;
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
            r3.x = asuint((asfloat(r0.zzzz))).x;
            r0.w = asuint(((0.0f).xxxx)).w;
            while (true) {
                r2.w = asuint((asfloat((asint(asfloat(r3.xxxx)) != asint((asfloat(4294967295u)).xxxx)) ? 0xffffffffu : 0u))).w;
                r4.x = asuint((asfloat((asint(asfloat(r0.wwww)) < asint((asfloat(25u)).xxxx)) ? 0xffffffffu : 0u))).x;
                r2.w = (r2.wwww & r4.xxxx).w;
                if (asuint((asfloat(r2.wwww)).x) == 0u) {
                    break;
                }
                r3.xyzw = asuint((asfloat(uint4(g_hitsNodeListStatic[asuint(asfloat(r3.xxxx)).x].words[(asuint((0.0f).xxxx).x >> 2u) + 0u], g_hitsNodeListStatic[asuint(asfloat(r3.xxxx)).x].words[(asuint((0.0f).xxxx).x >> 2u) + 1u], g_hitsNodeListStatic[asuint(asfloat(r3.xxxx)).x].words[(asuint((0.0f).xxxx).x >> 2u) + 2u], g_hitsNodeListStatic[asuint(asfloat(r3.xxxx)).x].words[(asuint((0.0f).xxxx).x >> 2u) + 3u])))).xyzw;
                x0[asuint((asfloat(r0.wwww)).x)].xyz = (asfloat(r3.yzwy)).xyz;
                r0.w = (r0.wwww + (1u).xxxx).w;
            }
            r0.z = asuint((asfloat((asint(float4(asfloat((g_shellCheckCaliberForRicochet) ? 0xffffffffu : 0u), 0.0f, 0.0f, 0.0f).xxxx) == asint((0.0f).xxxx)) ? 0xffffffffu : 0u))).z;
            precise float4 fxo_shader_fxo_precise_3147 = float4(g_desatAmount, g_shellCaliber, 0.0f, 0.0f).yyyy * (1.4f).xxxx;
            r2.w = asuint((fxo_shader_fxo_precise_3147)).w;
            precise float4 fxo_shader_fxo_precise_3299 = float4(1.0f, 1.0f, 1.0f, 1.0f) / float4(g_shellPiercingInfo.x, g_shellPiercingInfo.y, g_shellPiercingInfo.z, g_shellPiercingInfo.w).xxxx;
            r3.x = asuint((fxo_shader_fxo_precise_3299)).x;
            r3.y = asuint((asfloat(((0.0f).xxxx < float4(g_HEShellInfo.x, g_HEShellInfo.y, g_HEShellInfo.z, g_HEShellInfo.w).xxxx) ? 0xffffffffu : 0u))).y;
            r3.zw = asuint((asfloat((float4(0.0f, 0.0f, 1e-05f, 0.0f) < float4(g_normalizationAngle, g_ricochetAngleCos, g_shellJetLossPPByDist, asfloat((g_shellMayRicochet) ? 0xffffffffu : 0u)).xxxz) ? 0xffffffffu : 0u))).zw;
            r4.y = asuint(((0.0f).xxxx)).y;
            r4.zw = asuint((float4(0.0f, 0.0f, 0.0f, 0.0f))).zw;
            r5.xyzw = asuint((float4(0.0f, 0.0f, 0.0f, 0.0f))).xyzw;
            r6.x = asuint((float4(g_shellPiercingInfo.x, g_shellPiercingInfo.y, g_shellPiercingInfo.z, g_shellPiercingInfo.w).xxxx)).x;
            r6.yzw = asuint((float4(0.0f, asfloat(4294967295u), 0.0f, 0.0f))).yzw;
            r7.x = asuint(((0.0f).xxxx)).x;
            while (true) {
                r7.y = asuint((asfloat((asint(asfloat(r6.wwww)) >= asint(asfloat(r0.wwww))) ? 0xffffffffu : 0u))).y;
                r7.x = asuint(((0.0f).xxxx)).x;
                if (asuint((asfloat(r7.yyyy)).x) != 0u) {
                    break;
                }
                r7.yzw = asuint((float4(0.0f, asfloat(4294967295u), 1e+30f, 0.0f))).yzw;
                while (true) {
                    r8.x = asuint((asfloat((asint(asfloat(r7.wwww)) >= asint(asfloat(r0.wwww))) ? 0xffffffffu : 0u))).x;
                    if (asuint((asfloat(r8.xxxx)).x) != 0u) {
                        break;
                    }
                    r8.x = ((1u).xxxx << (r7.wwww & 31u)).x;
                    r8.x = (r4.zzzz & r8.xxxx).x;
                    if (asuint((asfloat(r8.xxxx)).x) == 0u) {
                        r8.x = asuint((x0[asuint((asfloat(r7.wwww)).x)].yyyy)).x;
                        r8.z = asuint((asfloat((asfloat(r8.xxxx) < asfloat(r7.zzzz)) ? 0xffffffffu : 0u))).z;
                        r8.y = asuint((asfloat(r7.wwww))).y;
                        r7.yz = asuint((asuint(asfloat(r8.zzzz)) != 0u ? asfloat(r8.yyxy) : asfloat(r7.yyzy))).yz;
                    }
                    r7.w = (r7.wwww + (1u).xxxx).w;
                }
                r7.z = asuint((asfloat((asint(asfloat(r7.yyyy)) < asint((0.0f).xxxx)) ? 0xffffffffu : 0u))).z;
                if (asuint((asfloat(r7.zzzz)).x) != 0u) {
                    r7.x = asuint(((0.0f).xxxx)).x;
                    break;
                }
                if (asuint((asfloat(r6.wwww)).x) == 0u) {
                    r7.z = asuint((x0[asuint((asfloat(r7.yyyy)).x)].yyyy)).z;
                }
                else {
                    r7.z = asuint((asfloat(r6.zzzz))).z;
                }
                r7.w = asuint((asfloat((asuint(asfloat(r4.zzzz)) & ~(((0xffffffffu >> ((32u - min(asuint((asfloat(1u)).xxxx), 32u)) & 31u)) & ((0u).xxxx - uint4(min(asuint((asfloat(1u)).xxxx), 32u) != 0u))) << (asuint(asfloat(r7.yyyy)) & 31u))) | ((asuint((asfloat(1u)).xxxx) << (asuint(asfloat(r7.yyyy)) & 31u)) & (((0xffffffffu >> ((32u - min(asuint((asfloat(1u)).xxxx), 32u)) & 31u)) & ((0u).xxxx - uint4(min(asuint((asfloat(1u)).xxxx), 32u) != 0u))) << (asuint(asfloat(r7.yyyy)) & 31u)))))).w;
                r8.x = asuint((x0[asuint((asfloat(r7.yyyy)).x)].xxxx)).x;
                precise float4 fxo_shader_fxo_precise_6336 = asfloat(r8.xxxx) * (256.0f).xxxx;
                r8.x = asuint((fxo_shader_fxo_precise_6336)).x;
                r8.x = asuint((asfloat(uint4(asfloat(r8.xxxx))))).x;
                r8.xyzw = asuint((asfloat(uint4(g_tankMatInfos[asuint(asfloat(r8.xxxx)).x].words[(asuint((0.0f).xxxx).x >> 2u) + 0u], g_tankMatInfos[asuint(asfloat(r8.xxxx)).x].words[(asuint((0.0f).xxxx).x >> 2u) + 1u], g_tankMatInfos[asuint(asfloat(r8.xxxx)).x].words[(asuint((0.0f).xxxx).x >> 2u) + 2u], g_tankMatInfos[asuint(asfloat(r8.xxxx)).x].words[(asuint((0.0f).xxxx).x >> 2u) + 3u])))).xyzw;
                r9.x = asuint((asfloat((asint(asfloat(r6.yyyy)) == asint(asfloat(r8.xxxx))) ? 0xffffffffu : 0u))).x;
                if (asuint((asfloat(r9.xxxx)).x) != 0u) {
                    r9.x = (r6.wwww + (1u).xxxx).x;
                    r4.z = asuint((asfloat(r7.wwww))).z;
                    r6.z = asuint((asfloat(r7.zzzz))).z;
                    r7.x = asuint(((0.0f).xxxx)).x;
                    r6.w = asuint((asfloat(r9.xxxx))).w;
                    continue;
                }
                r9.xyz = (r8.wwww & uint4(1u, 2u, 8u, 0u)).xyz;
                r9.w = asuint((x0[asuint((asfloat(r7.yyyy)).x)].zzzz)).w;
                r9.w = asuint((asuint(asfloat(r9.xxxx)) != 0u ? asfloat(r9.wwww) : (1.0f).xxxx)).w;
                r9.y = asuint((asfloat((asint(asfloat(r9.yyyy)) != asint((0.0f).xxxx)) ? 0xffffffffu : 0u))).y;
                r10.x = asuint((asfloat(((1e-05f).xxxx < asfloat(r8.yyyy)) ? 0xffffffffu : 0u))).x;
                r9.y = (r9.yyyy & r10.xxxx).y;
                r10.y = asuint((asfloat((float4(g_normalizationAngle, g_ricochetAngleCos, g_shellJetLossPPByDist, asfloat((g_shellMayRicochet) ? 0xffffffffu : 0u)).yyyy >= asfloat(r9.wwww)) ? 0xffffffffu : 0u))).y;
                r9.z = asuint((asfloat((asint(asfloat(r9.zzzz)) == asint((0.0f).xxxx)) ? 0xffffffffu : 0u))).z;
                r9.z = asuint((asfloat(asuint(asfloat(r0.zzzz)) | asuint(asfloat(r9.zzzz))))).z;
                precise float4 fxo_shader_fxo_precise_8194 = asfloat(r8.yyyy) * (3.0f).xxxx;
                r10.z = asuint((fxo_shader_fxo_precise_8194)).z;
                r10.z = asuint((asfloat((asfloat(r10.zzzz) >= float4(g_desatAmount, g_shellCaliber, 0.0f, 0.0f).yyyy) ? 0xffffffffu : 0u))).z;
                r9.z = asuint((asfloat(asuint(asfloat(r9.zzzz)) | asuint(asfloat(r10.zzzz))))).z;
                r9.z = (r9.zzzz & r10.yyyy).z;
                r9.y = (r9.zzzz & r9.yyyy).y;
                r9.z = asuint((asfloat(~asuint(asfloat(r4.wwww))))).z;
                r9.y = (r9.zzzz & r9.yyyy).y;
                if (asuint((asfloat(r9.yyyy)).x) != 0u) {
                    r5.xyz = asuint((float4(g_ricochetColor.x, g_ricochetColor.y, g_ricochetColor.z, g_ricochetColor.w).xyzx)).xyz;
                    r7.x = asuint(((asfloat(4294967295u)).xxxx)).x;
                    break;
                }
                r9.z = asuint((x0[asuint((asfloat(r7.yyyy)).x)].yyyy)).z;
                precise float4 fxo_shader_fxo_precise_9034 = (-asfloat(r7.zzzz)) + asfloat(r9.zzzz);
                r9.z = asuint((fxo_shader_fxo_precise_9034)).z;
                precise float4 fxo_shader_fxo_precise_9163 = asfloat(r9.zzzz) + (0.1f).xxxx;
                r9.z = asuint((fxo_shader_fxo_precise_9163)).z;
                precise float4 fxo_shader_fxo_precise_9285 = (-asfloat(r5.wwww)) + asfloat(r9.zzzz);
                r10.y = asuint((fxo_shader_fxo_precise_9285)).y;
                r10.z = asuint((asfloat(((0.0f).xxxx < asfloat(r10.yyyy)) ? 0xffffffffu : 0u))).z;
                r10.z = (r4.wwww & r10.zzzz).z;
                precise float4 fxo_shader_fxo_precise_9547 = mad((-asfloat(r10.yyyy)), float4(g_normalizationAngle, g_ricochetAngleCos, g_shellJetLossPPByDist, asfloat((g_shellMayRicochet) ? 0xffffffffu : 0u)).zzzz, (1.0f).xxxx);
                r10.y = asuint((fxo_shader_fxo_precise_9547)).y;
                r10.y = asuint((asuint(asfloat(r10.zzzz)) != 0u ? asfloat(r10.yyyy) : (1.0f).xxxx)).y;
                precise float4 fxo_shader_fxo_precise_9903 = asfloat(r6.xxxx) * asfloat(r10.yyyy);
                r10.z = asuint((fxo_shader_fxo_precise_9903)).z;
                r10.w = asuint((asfloat((asfloat(r9.wwww) < (1.0f).xxxx) ? 0xffffffffu : 0u))).w;
                r10.w = (r3.zzzz & r10.wwww).w;
                r11.x = (r8.wwww & (16u).xxxx).x;
                r11.x = asuint((asfloat((asint(asfloat(r11.xxxx)) != asint((0.0f).xxxx)) ? 0xffffffffu : 0u))).x;
                r10.x = (r10.xxxx & r11.xxxx).x;
                precise float4 fxo_shader_fxo_precise_10352 = asfloat(r8.yyyy) + asfloat(r8.yyyy);
                r11.x = asuint((fxo_shader_fxo_precise_10352)).x;
                r11.y = asuint((asfloat((asfloat(r11.xxxx) < float4(g_desatAmount, g_shellCaliber, 0.0f, 0.0f).yyyy) ? 0xffffffffu : 0u))).y;
                r10.x = (r10.xxxx & r11.yyyy).x;
                precise float4 fxo_shader_fxo_precise_10656 = asfloat(r2.wwww) / asfloat(r11.xxxx);
                r11.x = asuint((fxo_shader_fxo_precise_10656)).x;
                r10.x = asuint((asuint(asfloat(r10.xxxx)) != 0u ? asfloat(r11.xxxx) : (1.0f).xxxx)).x;
                precise float4 fxo_shader_fxo_precise_10882 = (-abs(asfloat(r9.wwww))) + (1.0f).xxxx;
                r11.x = asuint((fxo_shader_fxo_precise_10882)).x;
                r11.x = asuint((sqrt(asfloat(r11.xxxx)))).x;
                precise float4 fxo_shader_fxo_precise_11068 = mad(abs(asfloat(r9.wwww)), (-0.0187293f).xxxx, (0.074261f).xxxx);
                r11.y = asuint((fxo_shader_fxo_precise_11068)).y;
                precise float4 fxo_shader_fxo_precise_11216 = mad(asfloat(r11.yyyy), abs(asfloat(r9.wwww)), (-0.2121144f).xxxx);
                r11.y = asuint((fxo_shader_fxo_precise_11216)).y;
                precise float4 fxo_shader_fxo_precise_11369 = mad(asfloat(r11.yyyy), abs(asfloat(r9.wwww)), (1.5707288f).xxxx);
                r11.y = asuint((fxo_shader_fxo_precise_11369)).y;
                precise float4 fxo_shader_fxo_precise_11522 = asfloat(r11.xxxx) * asfloat(r11.yyyy);
                r11.z = asuint((fxo_shader_fxo_precise_11522)).z;
                precise float4 fxo_shader_fxo_precise_11653 = mad(asfloat(r11.zzzz), (-2.0f).xxxx, (3.1415927f).xxxx);
                r11.z = asuint((fxo_shader_fxo_precise_11653)).z;
                r11.w = asuint((asfloat((asfloat(r9.wwww) < (-asfloat(r9.wwww))) ? 0xffffffffu : 0u))).w;
                r11.z = (r11.wwww & r11.zzzz).z;
                precise float4 fxo_shader_fxo_precise_11936 = mad(asfloat(r11.yyyy), asfloat(r11.xxxx), asfloat(r11.zzzz));
                r11.x = asuint((fxo_shader_fxo_precise_11936)).x;
                precise float4 fxo_shader_fxo_precise_12090 = mad((-float4(g_normalizationAngle, g_ricochetAngleCos, g_shellJetLossPPByDist, asfloat((g_shellMayRicochet) ? 0xffffffffu : 0u)).xxxx), asfloat(r10.xxxx), asfloat(r11.xxxx));
                r10.x = asuint((fxo_shader_fxo_precise_12090)).x;
                r10.x = asuint((min(asfloat(r10.xxxx), (1.5707963f).xxxx))).x;
                r11.x = asuint((asfloat((asfloat(r10.xxxx) < (1e-05f).xxxx) ? 0xffffffffu : 0u))).x;
                r10.x = asuint((cos(asfloat(r10.xxxx)))).x;
                r10.x = asuint((asuint(asfloat(r11.xxxx)) != 0u ? (1.0f).xxxx : asfloat(r10.xxxx))).x;
                r9.w = asuint((asuint(asfloat(r10.wwww)) != 0u ? asfloat(r10.xxxx) : asfloat(r9.wwww))).w;
                r9.w = asuint((max(asfloat(r9.wwww), (1e-05f).xxxx))).w;
                precise float4 fxo_shader_fxo_precise_12826 = asfloat(r8.yyyy) / asfloat(r9.wwww);
                r9.w = asuint((fxo_shader_fxo_precise_12826)).w;
                r9.x = asuint((asuint(asfloat(r9.xxxx)) != 0u ? asfloat(r9.wwww) : asfloat(r8.yyyy))).x;
                r8.z = asuint((asfloat(((1e-05f).xxxx < asfloat(r8.zzzz)) ? 0xffffffffu : 0u))).z;
                if (asuint((asfloat(r8.zzzz)).x) != 0u) {
                    precise float4 fxo_shader_fxo_precise_13191 = mad(asfloat(r6.xxxx), asfloat(r10.yyyy), (-asfloat(r9.xxxx)));
                    r9.w = asuint((fxo_shader_fxo_precise_13191)).w;
                    precise float4 fxo_shader_fxo_precise_13353 = mad(asfloat(r9.wwww), asfloat(r3.xxxx), (1.0f).xxxx);
                    r9.w = asuint((fxo_shader_fxo_precise_13353)).w;
                    precise float4 fxo_shader_fxo_precise_13507 = mad(asfloat(r9.wwww), (2.0f).xxxx, (-1.5f).xxxx);
                    r4.x = asuint((fxo_shader_fxo_precise_13507)).x;
                    r5.xyz = asuint((tex2Dlod(g_penetrationArmorSampler, float4(asfloat(r4.xyxx).xy, 0.0f, (0.0f).xxxx.x)).xyzw)).xyz;
                    r7.x = asuint(((asfloat(4294967295u)).xxxx)).x;
                    break;
                }
                precise float4 fxo_shader_fxo_precise_13859 = mad((-asfloat(r9.xxxx)), (3.0f).xxxx, asfloat(r10.zzzz));
                r4.x = asuint((fxo_shader_fxo_precise_13859)).x;
                r6.x = (r3.yyyy & r4.xxxx).x;
                r4.x = (r8.wwww & (4u).xxxx).x;
                r6.y = asuint((asuint(asfloat(r4.xxxx)) != 0u ? asfloat(r8.xxxx) : asfloat(r6.yyyy))).y;
                precise float4 fxo_shader_fxo_precise_14184 = mad(asfloat(r8.yyyy), (0.001f).xxxx, asfloat(r9.zzzz));
                r4.x = asuint((fxo_shader_fxo_precise_14184)).x;
                r5.w = (r3.wwww & r4.xxxx).w;
                r4.w = asuint((asfloat(r3.wwww))).w;
                r7.x = asuint((asfloat(asuint(asfloat(r9.yyyy)) | asuint(asfloat(r8.zzzz))))).x;
                r4.z = asuint((asfloat(r7.wwww))).z;
                r6.z = asuint((asfloat(r7.zzzz))).z;
                r6.w = (r6.wwww + (1u).xxxx).w;
                r5.xyz = asuint((float4(0.0f, 0.0f, 0.0f, 0.0f))).xyz;
            }
            precise float4 fxo_shader_fxo_precise_14705 = mad(asfloat(r0.xxxy), float4(g_DRRParams.x, g_DRRParams.y, g_DRRParams.z, g_DRRParams.w).xxxy, float4(g_screen.x, g_screen.y, g_screen.z, g_screen.w).zzzw);
            r1.xw = asuint((fxo_shader_fxo_precise_14705)).xw;
            precise float4 fxo_shader_fxo_precise_14947 = asfloat(r2.xyzx) + float4(-0.5f, -0.5f, -0.5f, 0.0f);
            r0.xyz = asuint((fxo_shader_fxo_precise_14947)).xyz;
            precise float4 fxo_shader_fxo_precise_15089 = asfloat(r0.xyzx) + asfloat(r0.xyzx);
            r0.xyz = asuint((fxo_shader_fxo_precise_15089)).xyz;
            r3.xyz = asuint((g_armorSRV.SampleLevel(SS_FILTER_POINT_shared, asfloat(r1.xyxx).xy, (0.0f).xxxx.x).xyzw)).xyz;
            precise float4 fxo_shader_fxo_precise_15330 = asfloat(r3.xyzx) + float4(-0.5f, -0.5f, -0.5f, 0.0f);
            r3.xyz = asuint((fxo_shader_fxo_precise_15330)).xyz;
            precise float4 fxo_shader_fxo_precise_15472 = asfloat(r3.xyzx) + asfloat(r3.xyzx);
            r3.xyz = asuint((fxo_shader_fxo_precise_15472)).xyz;
            r4.xyz = asuint((g_armorSRV.SampleLevel(SS_FILTER_POINT_shared, asfloat(r1.zwzz).xy, (0.0f).xxxx.x).xyzw)).xyz;
            precise float4 fxo_shader_fxo_precise_15713 = asfloat(r4.xyzx) + float4(-0.5f, -0.5f, -0.5f, 0.0f);
            r4.xyz = asuint((fxo_shader_fxo_precise_15713)).xyz;
            precise float4 fxo_shader_fxo_precise_15855 = asfloat(r4.xyzx) + asfloat(r4.xyzx);
            r4.xyz = asuint((fxo_shader_fxo_precise_15855)).xyz;
            r0.w = asuint((dot(asfloat(r0.xyzx).xyz, asfloat(r3.xyzx).xyz).xxxx)).w;
            r2.w = asuint((dot(asfloat(r0.xyzx).xyz, asfloat(r4.xyzx).xyz).xxxx)).w;
            precise float4 fxo_shader_fxo_precise_16133 = mad(asfloat(r0.wwww), asfloat(r2.wwww), (0.1f).xxxx);
            r0.w = asuint((fxo_shader_fxo_precise_16133)).w;
            precise float4 fxo_shader_fxo_precise_16271 = asfloat(r0.wwww) * asfloat(r0.wwww);
            r0.w = asuint((fxo_shader_fxo_precise_16271)).w;
            r0.w = asuint((min(asfloat(r0.wwww), (1.0f).xxxx))).w;
            precise float4 fxo_shader_fxo_precise_16451 = (-asfloat(r0.wwww)) + (1.0f).xxxx;
            r0.w = asuint((fxo_shader_fxo_precise_16451)).w;
            r2.w = asuint((g_armorDepth.SampleLevel(SS_FILTER_POINT_shared, asfloat(r1.zyzz).xy, (0.0f).xxxx.x).yzwx)).w;
            precise float4 fxo_shader_fxo_precise_16685 = (-asfloat(r2.wwww)) + (1.0f).xxxx;
            r2.w = asuint((fxo_shader_fxo_precise_16685)).w;
            precise float4 fxo_shader_fxo_precise_16804 = (-float4(g_farNearPlane.x, g_farNearPlane.y, g_farNearPlane.z, g_farNearPlane.w).xxxx) + float4(g_farNearPlane.x, g_farNearPlane.y, g_farNearPlane.z, g_farNearPlane.w).zzzz;
            r3.x = asuint((fxo_shader_fxo_precise_16804)).x;
            precise float4 fxo_shader_fxo_precise_17061 = mad(asfloat(r2.wwww), asfloat(r3.xxxx), float4(g_farNearPlane.x, g_farNearPlane.y, g_farNearPlane.z, g_farNearPlane.w).xxxx);
            r2.w = asuint((fxo_shader_fxo_precise_17061)).w;
            precise float4 fxo_shader_fxo_precise_17270 = float4(g_farNearPlane.x, g_farNearPlane.y, g_farNearPlane.z, g_farNearPlane.w).zzzz / asfloat(r2.wwww);
            r2.w = asuint((fxo_shader_fxo_precise_17270)).w;
            r1.x = asuint((g_armorDepth.SampleLevel(SS_FILTER_POINT_shared, asfloat(r1.xyxx).xy, (0.0f).xxxx.x).xyzw)).x;
            precise float4 fxo_shader_fxo_precise_17572 = (-asfloat(r1.xxxx)) + (1.0f).xxxx;
            r1.x = asuint((fxo_shader_fxo_precise_17572)).x;
            precise float4 fxo_shader_fxo_precise_17691 = mad(asfloat(r1.xxxx), asfloat(r3.xxxx), float4(g_farNearPlane.x, g_farNearPlane.y, g_farNearPlane.z, g_farNearPlane.w).xxxx);
            r1.x = asuint((fxo_shader_fxo_precise_17691)).x;
            precise float4 fxo_shader_fxo_precise_17900 = float4(g_farNearPlane.x, g_farNearPlane.y, g_farNearPlane.z, g_farNearPlane.w).zzzz / asfloat(r1.xxxx);
            r1.x = asuint((fxo_shader_fxo_precise_17900)).x;
            r1.w = asuint((g_armorDepth.SampleLevel(SS_FILTER_POINT_shared, asfloat(r1.zwzz).xy, (0.0f).xxxx.x).yzwx)).w;
            precise float4 fxo_shader_fxo_precise_18202 = (-asfloat(r1.wwww)) + (1.0f).xxxx;
            r1.w = asuint((fxo_shader_fxo_precise_18202)).w;
            precise float4 fxo_shader_fxo_precise_18321 = mad(asfloat(r1.wwww), asfloat(r3.xxxx), float4(g_farNearPlane.x, g_farNearPlane.y, g_farNearPlane.z, g_farNearPlane.w).xxxx);
            r1.w = asuint((fxo_shader_fxo_precise_18321)).w;
            precise float4 fxo_shader_fxo_precise_18530 = float4(g_farNearPlane.x, g_farNearPlane.y, g_farNearPlane.z, g_farNearPlane.w).zzzz / asfloat(r1.wwww);
            r1.w = asuint((fxo_shader_fxo_precise_18530)).w;
            precise float4 fxo_shader_fxo_precise_18717 = (-asfloat(r2.wwww)) + asfloat(r1.xxxw);
            r1.xw = asuint((fxo_shader_fxo_precise_18717)).xw;
            precise float4 fxo_shader_fxo_precise_18842 = abs(asfloat(r1.wwww)) + abs(asfloat(r1.xxxx));
            r1.x = asuint((fxo_shader_fxo_precise_18842)).x;
            precise float4 fxo_shader_fxo_precise_18972 = asfloat(r1.zyzz) / float4(g_DRRParams.x, g_DRRParams.y, g_DRRParams.z, g_DRRParams.w).xyxx;
            r3.xy = asuint((fxo_shader_fxo_precise_18972)).xy;
            precise float4 fxo_shader_fxo_precise_19149 = (-float4(g_cameraDirsVS[0][0], g_cameraDirsVS[0][1], g_cameraDirsVS[0][2], g_cameraDirsVS[0][3]).xyzw) + float4(g_cameraDirsVS[1][0], g_cameraDirsVS[1][1], g_cameraDirsVS[1][2], g_cameraDirsVS[1][3]).xyzw;
            r4.xyzw = asuint((fxo_shader_fxo_precise_19149)).xyzw;
            precise float4 fxo_shader_fxo_precise_19444 = mad(asfloat(r3.yyyy), asfloat(r4.xyzw), float4(g_cameraDirsVS[0][0], g_cameraDirsVS[0][1], g_cameraDirsVS[0][2], g_cameraDirsVS[0][3]).xyzw);
            r4.xyzw = asuint((fxo_shader_fxo_precise_19444)).xyzw;
            precise float4 fxo_shader_fxo_precise_19675 = (-asfloat(r4.xxyx)) + asfloat(r4.zzwz);
            r3.yz = asuint((fxo_shader_fxo_precise_19675)).yz;
            precise float4 fxo_shader_fxo_precise_19800 = mad(asfloat(r3.xxxx), asfloat(r3.yzyy), asfloat(r4.xyxx));
            r3.xy = asuint((fxo_shader_fxo_precise_19800)).xy;
            precise float4 fxo_shader_fxo_precise_19944 = asfloat(r3.xyxx) / float4(g_farPlane.x, g_farPlane.y, g_farPlane.z, g_farPlane.w).xxxx;
            r3.xy = asuint((fxo_shader_fxo_precise_19944)).xy;
            r3.z = asuint(((1.0f).xxxx)).z;
            r0.x = asuint((dot(asfloat(r0.xyzx).xyz, (-asfloat(r3.xyzx)).xyz).xxxx)).x;
            precise float4 fxo_shader_fxo_precise_20234 = asfloat(r0.xxxx) * asfloat(r1.xxxx);
            r0.x = asuint((fxo_shader_fxo_precise_20234)).x;
            precise float4 fxo_shader_fxo_precise_20354 = asfloat(r0.xxxx) * float4(g_farPlane.x, g_farPlane.y, g_farPlane.z, g_farPlane.w).xxxx;
            r0.x = asuint((fxo_shader_fxo_precise_20354)).x;
            r0.x = asuint((asfloat((asfloat(r0.xxxx) >= (0.03f).xxxx) ? 0xffffffffu : 0u))).x;
            r0.x = (r0.xxxx & (1065353216u).xxxx).x;
            precise float4 fxo_shader_fxo_precise_20657 = asfloat(r0.wwww) + asfloat(r0.xxxx);
            r0.x = asuint((fxo_shader_fxo_precise_20657)).x;
            r0.x = asuint((min(asfloat(r0.xxxx), (1.0f).xxxx))).x;
            precise float4 fxo_shader_fxo_precise_20837 = asfloat(r0.xxxx) * float4(g_edgeAlpha, 0.0f, 0.0f, 0.0f).xxxx;
            r0.x = asuint((fxo_shader_fxo_precise_20837)).x;
            r0.yzw = asuint((asfloat((asfloat(r2.xxyz) < float4(0.0f, 1e-04f, 1e-04f, 1e-04f)) ? 0xffffffffu : 0u))).yzw;
            r0.y = (r0.zzzz & r0.yyyy).y;
            r0.y = (r0.wwww & r0.yyyy).y;
            if (asuint((asfloat(r0.yyyy)).x) != 0u) {
                r0.y = asuint((asfloat(((1e-04f).xxxx < asfloat(r0.xxxx)) ? 0xffffffffu : 0u))).y;
                if (asuint((asfloat(r0.yyyy)).x) != 0u) {
                    o0.xyz = (float4(1.0f, 1.0f, 1.0f, 0.0f)).xyz;
                    o0.w = (asfloat(r0.xxxx)).w;
                    output.sv_target0 = o0.xyzw;
                    return output;
                }
                else {
                    if (asuint(((asfloat(4294967295u)).xxxx).x) != 0u) {
                        discard;
                    }
                }
            }
            r0.yzw = asuint((asuint(asfloat(r7.xxxx)) != 0u ? asfloat(r5.xxyz) : float4(g_noDamageColor.x, g_noDamageColor.y, g_noDamageColor.z, g_noDamageColor.w).xxyz)).yzw;
        }
    }
    else {
        if (fxo_selection0 == true) {
            uint4 r6 = 0u;
            uint4 r7 = 0u;
            uint4 r8 = 0u;
            uint4 r9 = 0u;
            uint4 r10 = 0u;
            uint4 r11 = 0u;
            float4 x0[25];

            v0.xyzw = input.sv_position0;
            v1.xy = input.texcoord0;

            r0.xy = asuint((saturate(v1.xyxx))).xy;
            precise float4 fxo_shader_fxo_precise_44 = asfloat(r0.yyxy) * float4(g_DRRParams.x, g_DRRParams.y, g_DRRParams.z, g_DRRParams.w).yyxy;
            r1.yz = asuint((fxo_shader_fxo_precise_44)).yz;
            r2.xyz = asuint((g_armorSRV.SampleLevel(SS_FILTER_POINT_shared, asfloat(r1.zyzz).xy, (0.0f).xxxx.x).xyzw)).xyz;
            precise float4 fxo_shader_fxo_precise_330 = asfloat(r1.zyyy) * float4(g_screen.x, g_screen.y, g_screen.z, g_screen.w).xyyy;
            r3.xyzw = asuint((fxo_shader_fxo_precise_330)).xyzw;
            r3.xyzw = asuint((asfloat(uint4(asfloat(r3.xyzw))))).xyzw;
            r0.z = asuint((((float4)asfloat(asuint(g_hitsHead[asint(asfloat(r3.xyzw)).xy]))).yzxw)).z;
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
            r3.x = asuint((asfloat(r0.zzzz))).x;
            r0.w = asuint(((0.0f).xxxx)).w;
            while (true) {
                r2.w = asuint((asfloat((asint(asfloat(r3.xxxx)) != asint((asfloat(4294967295u)).xxxx)) ? 0xffffffffu : 0u))).w;
                r4.x = asuint((asfloat((asint(asfloat(r0.wwww)) < asint((asfloat(25u)).xxxx)) ? 0xffffffffu : 0u))).x;
                r2.w = (r2.wwww & r4.xxxx).w;
                if (asuint((asfloat(r2.wwww)).x) == 0u) {
                    break;
                }
                r3.xyzw = asuint((asfloat(uint4(g_hitsNodeListStatic[asuint(asfloat(r3.xxxx)).x].words[(asuint((0.0f).xxxx).x >> 2u) + 0u], g_hitsNodeListStatic[asuint(asfloat(r3.xxxx)).x].words[(asuint((0.0f).xxxx).x >> 2u) + 1u], g_hitsNodeListStatic[asuint(asfloat(r3.xxxx)).x].words[(asuint((0.0f).xxxx).x >> 2u) + 2u], g_hitsNodeListStatic[asuint(asfloat(r3.xxxx)).x].words[(asuint((0.0f).xxxx).x >> 2u) + 3u])))).xyzw;
                x0[asuint((asfloat(r0.wwww)).x)].xyz = (asfloat(r3.yzwy)).xyz;
                r0.w = (r0.wwww + (1u).xxxx).w;
            }
            r0.z = asuint((asfloat((asint(float4(asfloat((g_shellCheckCaliberForRicochet) ? 0xffffffffu : 0u), 0.0f, 0.0f, 0.0f).xxxx) == asint((0.0f).xxxx)) ? 0xffffffffu : 0u))).z;
            precise float4 fxo_shader_fxo_precise_3147 = float4(g_desatAmount, g_shellCaliber, 0.0f, 0.0f).yyyy * (1.4f).xxxx;
            r2.w = asuint((fxo_shader_fxo_precise_3147)).w;
            precise float4 fxo_shader_fxo_precise_3299 = float4(1.0f, 1.0f, 1.0f, 1.0f) / float4(g_shellPiercingInfo.x, g_shellPiercingInfo.y, g_shellPiercingInfo.z, g_shellPiercingInfo.w).xxxx;
            r3.x = asuint((fxo_shader_fxo_precise_3299)).x;
            r3.yz = asuint((asfloat((float4(0.0f, 1e-05f, 0.0f, 0.0f) < float4(g_normalizationAngle, g_ricochetAngleCos, g_shellJetLossPPByDist, asfloat((g_shellMayRicochet) ? 0xffffffffu : 0u)).xxzx) ? 0xffffffffu : 0u))).yz;
            r4.y = asuint(((0.0f).xxxx)).y;
            r5.xyz = asuint((float4(0.0f, 0.0f, 0.0f, 0.0f))).xyz;
            r3.w = asuint(((0.0f).xxxx)).w;
            r4.zw = asuint((float4(0.0f, 0.0f, 0.0f, 0.0f))).zw;
            r5.w = asuint((float4(g_shellPiercingInfo.x, g_shellPiercingInfo.y, g_shellPiercingInfo.z, g_shellPiercingInfo.w).xxxx)).w;
            r6.xyzw = asuint((float4(asfloat(4294967295u), 0.0f, 0.0f, 0.0f))).xyzw;
            while (true) {
                r7.x = asuint((asfloat((asint(asfloat(r6.zzzz)) >= asint(asfloat(r0.wwww))) ? 0xffffffffu : 0u))).x;
                r6.w = asuint(((0.0f).xxxx)).w;
                if (asuint((asfloat(r7.xxxx)).x) != 0u) {
                    break;
                }
                r7.xyz = asuint((float4(asfloat(4294967295u), 1e+30f, 0.0f, 0.0f))).xyz;
                while (true) {
                    r7.w = asuint((asfloat((asint(asfloat(r7.zzzz)) >= asint(asfloat(r0.wwww))) ? 0xffffffffu : 0u))).w;
                    if (asuint((asfloat(r7.wwww)).x) != 0u) {
                        break;
                    }
                    r7.w = ((1u).xxxx << (r7.zzzz & 31u)).w;
                    r7.w = (r3.wwww & r7.wwww).w;
                    if (asuint((asfloat(r7.wwww)).x) == 0u) {
                        r8.x = asuint((x0[asuint((asfloat(r7.zzzz)).x)].yyyy)).x;
                        r7.w = asuint((asfloat((asfloat(r8.xxxx) < asfloat(r7.yyyy)) ? 0xffffffffu : 0u))).w;
                        r8.y = asuint((asfloat(r7.zzzz))).y;
                        r7.xy = asuint((asuint(asfloat(r7.wwww)) != 0u ? asfloat(r8.yxyy) : asfloat(r7.xyxx))).xy;
                    }
                    r7.z = (r7.zzzz + (1u).xxxx).z;
                }
                r7.y = asuint((asfloat((asint(asfloat(r7.xxxx)) < asint((0.0f).xxxx)) ? 0xffffffffu : 0u))).y;
                if (asuint((asfloat(r7.yyyy)).x) != 0u) {
                    r6.w = asuint(((0.0f).xxxx)).w;
                    break;
                }
                if (asuint((asfloat(r6.zzzz)).x) == 0u) {
                    r7.y = asuint((x0[asuint((asfloat(r7.xxxx)).x)].yyyy)).y;
                }
                else {
                    r7.y = asuint((asfloat(r6.yyyy))).y;
                }
                r7.z = asuint((asfloat((asuint(asfloat(r3.wwww)) & ~(((0xffffffffu >> ((32u - min(asuint((asfloat(1u)).xxxx), 32u)) & 31u)) & ((0u).xxxx - uint4(min(asuint((asfloat(1u)).xxxx), 32u) != 0u))) << (asuint(asfloat(r7.xxxx)) & 31u))) | ((asuint((asfloat(1u)).xxxx) << (asuint(asfloat(r7.xxxx)) & 31u)) & (((0xffffffffu >> ((32u - min(asuint((asfloat(1u)).xxxx), 32u)) & 31u)) & ((0u).xxxx - uint4(min(asuint((asfloat(1u)).xxxx), 32u) != 0u))) << (asuint(asfloat(r7.xxxx)) & 31u)))))).z;
                r7.w = asuint((x0[asuint((asfloat(r7.xxxx)).x)].xxxx)).w;
                precise float4 fxo_shader_fxo_precise_6187 = asfloat(r7.wwww) * (256.0f).xxxx;
                r7.w = asuint((fxo_shader_fxo_precise_6187)).w;
                r7.w = asuint((asfloat(uint4(asfloat(r7.wwww))))).w;
                r8.xyzw = asuint((asfloat(uint4(g_tankMatInfos[asuint(asfloat(r7.wwww)).x].words[(asuint((0.0f).xxxx).x >> 2u) + 0u], g_tankMatInfos[asuint(asfloat(r7.wwww)).x].words[(asuint((0.0f).xxxx).x >> 2u) + 1u], g_tankMatInfos[asuint(asfloat(r7.wwww)).x].words[(asuint((0.0f).xxxx).x >> 2u) + 2u], g_tankMatInfos[asuint(asfloat(r7.wwww)).x].words[(asuint((0.0f).xxxx).x >> 2u) + 3u])))).xyzw;
                r7.w = asuint((asfloat((asint(asfloat(r6.xxxx)) == asint(asfloat(r8.xxxx))) ? 0xffffffffu : 0u))).w;
                if (asuint((asfloat(r7.wwww)).x) != 0u) {
                    r7.w = (r6.zzzz + (1u).xxxx).w;
                    r3.w = asuint((asfloat(r7.zzzz))).w;
                    r6.y = asuint((asfloat(r7.yyyy))).y;
                    r6.w = asuint(((0.0f).xxxx)).w;
                    r6.z = asuint((asfloat(r7.wwww))).z;
                    continue;
                }
                r9.xyz = (r8.wwww & uint4(1u, 2u, 8u, 0u)).xyz;
                r7.w = asuint((x0[asuint((asfloat(r7.xxxx)).x)].zzzz)).w;
                r7.w = asuint((asuint(asfloat(r9.xxxx)) != 0u ? asfloat(r7.wwww) : (1.0f).xxxx)).w;
                r9.y = asuint((asfloat((asint(asfloat(r9.yyyy)) != asint((0.0f).xxxx)) ? 0xffffffffu : 0u))).y;
                r9.w = asuint((asfloat(((1e-05f).xxxx < asfloat(r8.yyyy)) ? 0xffffffffu : 0u))).w;
                r9.y = (r9.wwww & r9.yyyy).y;
                r10.x = asuint((asfloat((float4(g_normalizationAngle, g_ricochetAngleCos, g_shellJetLossPPByDist, asfloat((g_shellMayRicochet) ? 0xffffffffu : 0u)).yyyy >= asfloat(r7.wwww)) ? 0xffffffffu : 0u))).x;
                r9.z = asuint((asfloat((asint(asfloat(r9.zzzz)) == asint((0.0f).xxxx)) ? 0xffffffffu : 0u))).z;
                r9.z = asuint((asfloat(asuint(asfloat(r0.zzzz)) | asuint(asfloat(r9.zzzz))))).z;
                precise float4 fxo_shader_fxo_precise_8043 = asfloat(r8.yyyy) * (3.0f).xxxx;
                r10.y = asuint((fxo_shader_fxo_precise_8043)).y;
                r10.y = asuint((asfloat((asfloat(r10.yyyy) >= float4(g_desatAmount, g_shellCaliber, 0.0f, 0.0f).yyyy) ? 0xffffffffu : 0u))).y;
                r9.z = asuint((asfloat(asuint(asfloat(r9.zzzz)) | asuint(asfloat(r10.yyyy))))).z;
                r9.z = (r9.zzzz & r10.xxxx).z;
                r9.y = (r9.zzzz & r9.yyyy).y;
                r9.z = asuint((asfloat(~asuint(asfloat(r4.zzzz))))).z;
                r9.y = (r9.zzzz & r9.yyyy).y;
                if (asuint((asfloat(r9.yyyy)).x) != 0u) {
                    r5.xyz = asuint((float4(g_ricochetColor.x, g_ricochetColor.y, g_ricochetColor.z, g_ricochetColor.w).xyzx)).xyz;
                    r6.w = asuint(((asfloat(4294967295u)).xxxx)).w;
                    break;
                }
                r9.z = asuint((x0[asuint((asfloat(r7.xxxx)).x)].yyyy)).z;
                precise float4 fxo_shader_fxo_precise_8883 = (-asfloat(r7.yyyy)) + asfloat(r9.zzzz);
                r9.z = asuint((fxo_shader_fxo_precise_8883)).z;
                precise float4 fxo_shader_fxo_precise_9012 = asfloat(r9.zzzz) + (0.1f).xxxx;
                r9.z = asuint((fxo_shader_fxo_precise_9012)).z;
                precise float4 fxo_shader_fxo_precise_9134 = (-asfloat(r4.wwww)) + asfloat(r9.zzzz);
                r10.x = asuint((fxo_shader_fxo_precise_9134)).x;
                r10.y = asuint((asfloat(((0.0f).xxxx < asfloat(r10.xxxx)) ? 0xffffffffu : 0u))).y;
                r10.y = (r4.zzzz & r10.yyyy).y;
                precise float4 fxo_shader_fxo_precise_9396 = mad((-asfloat(r10.xxxx)), float4(g_normalizationAngle, g_ricochetAngleCos, g_shellJetLossPPByDist, asfloat((g_shellMayRicochet) ? 0xffffffffu : 0u)).zzzz, (1.0f).xxxx);
                r10.x = asuint((fxo_shader_fxo_precise_9396)).x;
                r10.x = asuint((asuint(asfloat(r10.yyyy)) != 0u ? asfloat(r10.xxxx) : (1.0f).xxxx)).x;
                r10.y = asuint((asfloat((asfloat(r7.wwww) < (1.0f).xxxx) ? 0xffffffffu : 0u))).y;
                r10.y = (r3.yyyy & r10.yyyy).y;
                r10.z = (r8.wwww & (16u).xxxx).z;
                r10.z = asuint((asfloat((asint(asfloat(r10.zzzz)) != asint((0.0f).xxxx)) ? 0xffffffffu : 0u))).z;
                r9.w = (r9.wwww & r10.zzzz).w;
                precise float4 fxo_shader_fxo_precise_10071 = asfloat(r8.yyyy) + asfloat(r8.yyyy);
                r10.z = asuint((fxo_shader_fxo_precise_10071)).z;
                r10.w = asuint((asfloat((asfloat(r10.zzzz) < float4(g_desatAmount, g_shellCaliber, 0.0f, 0.0f).yyyy) ? 0xffffffffu : 0u))).w;
                r9.w = (r9.wwww & r10.wwww).w;
                precise float4 fxo_shader_fxo_precise_10373 = asfloat(r2.wwww) / asfloat(r10.zzzz);
                r10.z = asuint((fxo_shader_fxo_precise_10373)).z;
                r9.w = asuint((asuint(asfloat(r9.wwww)) != 0u ? asfloat(r10.zzzz) : (1.0f).xxxx)).w;
                precise float4 fxo_shader_fxo_precise_10597 = (-abs(asfloat(r7.wwww))) + (1.0f).xxxx;
                r10.z = asuint((fxo_shader_fxo_precise_10597)).z;
                r10.z = asuint((sqrt(asfloat(r10.zzzz)))).z;
                precise float4 fxo_shader_fxo_precise_10783 = mad(abs(asfloat(r7.wwww)), (-0.0187293f).xxxx, (0.074261f).xxxx);
                r10.w = asuint((fxo_shader_fxo_precise_10783)).w;
                precise float4 fxo_shader_fxo_precise_10931 = mad(asfloat(r10.wwww), abs(asfloat(r7.wwww)), (-0.2121144f).xxxx);
                r10.w = asuint((fxo_shader_fxo_precise_10931)).w;
                precise float4 fxo_shader_fxo_precise_11084 = mad(asfloat(r10.wwww), abs(asfloat(r7.wwww)), (1.5707288f).xxxx);
                r10.w = asuint((fxo_shader_fxo_precise_11084)).w;
                precise float4 fxo_shader_fxo_precise_11237 = asfloat(r10.zzzz) * asfloat(r10.wwww);
                r11.x = asuint((fxo_shader_fxo_precise_11237)).x;
                precise float4 fxo_shader_fxo_precise_11368 = mad(asfloat(r11.xxxx), (-2.0f).xxxx, (3.1415927f).xxxx);
                r11.x = asuint((fxo_shader_fxo_precise_11368)).x;
                r11.y = asuint((asfloat((asfloat(r7.wwww) < (-asfloat(r7.wwww))) ? 0xffffffffu : 0u))).y;
                r11.x = (r11.yyyy & r11.xxxx).x;
                precise float4 fxo_shader_fxo_precise_11651 = mad(asfloat(r10.wwww), asfloat(r10.zzzz), asfloat(r11.xxxx));
                r10.z = asuint((fxo_shader_fxo_precise_11651)).z;
                precise float4 fxo_shader_fxo_precise_11805 = mad((-float4(g_normalizationAngle, g_ricochetAngleCos, g_shellJetLossPPByDist, asfloat((g_shellMayRicochet) ? 0xffffffffu : 0u)).xxxx), asfloat(r9.wwww), asfloat(r10.zzzz));
                r9.w = asuint((fxo_shader_fxo_precise_11805)).w;
                r9.w = asuint((min(asfloat(r9.wwww), (1.5707963f).xxxx))).w;
                r10.z = asuint((asfloat((asfloat(r9.wwww) < (1e-05f).xxxx) ? 0xffffffffu : 0u))).z;
                r9.w = asuint((cos(asfloat(r9.wwww)))).w;
                r9.w = asuint((asuint(asfloat(r10.zzzz)) != 0u ? (1.0f).xxxx : asfloat(r9.wwww))).w;
                r7.w = asuint((asuint(asfloat(r10.yyyy)) != 0u ? asfloat(r9.wwww) : asfloat(r7.wwww))).w;
                r7.w = asuint((max(asfloat(r7.wwww), (1e-05f).xxxx))).w;
                precise float4 fxo_shader_fxo_precise_12531 = asfloat(r8.yyyy) / asfloat(r7.wwww);
                r7.w = asuint((fxo_shader_fxo_precise_12531)).w;
                r7.w = asuint((asuint(asfloat(r9.xxxx)) != 0u ? asfloat(r7.wwww) : asfloat(r8.yyyy))).w;
                r8.z = asuint((asfloat(((1e-05f).xxxx < asfloat(r8.zzzz)) ? 0xffffffffu : 0u))).z;
                if (asuint((asfloat(r8.zzzz)).x) != 0u) {
                    precise float4 fxo_shader_fxo_precise_12896 = mad(asfloat(r5.wwww), asfloat(r10.xxxx), (-asfloat(r7.wwww)));
                    r9.x = asuint((fxo_shader_fxo_precise_12896)).x;
                    precise float4 fxo_shader_fxo_precise_13058 = mad(asfloat(r9.xxxx), asfloat(r3.xxxx), (1.0f).xxxx);
                    r9.x = asuint((fxo_shader_fxo_precise_13058)).x;
                    precise float4 fxo_shader_fxo_precise_13212 = mad(asfloat(r9.xxxx), (2.0f).xxxx, (-1.5f).xxxx);
                    r4.x = asuint((fxo_shader_fxo_precise_13212)).x;
                    r5.xyz = asuint((tex2Dlod(g_penetrationArmorSampler, float4(asfloat(r4.xyxx).xy, 0.0f, (0.0f).xxxx.x)).xyzw)).xyz;
                    r6.w = asuint(((asfloat(4294967295u)).xxxx)).w;
                    break;
                }
                precise float4 fxo_shader_fxo_precise_13564 = mad(asfloat(r5.wwww), asfloat(r10.xxxx), (-asfloat(r7.wwww)));
                r5.w = asuint((fxo_shader_fxo_precise_13564)).w;
                r4.x = (r8.wwww & (4u).xxxx).x;
                r6.x = asuint((asuint(asfloat(r4.xxxx)) != 0u ? asfloat(r8.xxxx) : asfloat(r6.xxxx))).x;
                precise float4 fxo_shader_fxo_precise_13855 = mad(asfloat(r8.yyyy), (0.001f).xxxx, asfloat(r9.zzzz));
                r4.x = asuint((fxo_shader_fxo_precise_13855)).x;
                r4.w = (r3.zzzz & r4.xxxx).w;
                r4.z = asuint((asfloat(r3.zzzz))).z;
                r6.w = asuint((asfloat(asuint(asfloat(r9.yyyy)) | asuint(asfloat(r8.zzzz))))).w;
                r3.w = asuint((asfloat(r7.zzzz))).w;
                r6.y = asuint((asfloat(r7.yyyy))).y;
                r6.z = (r6.zzzz + (1u).xxxx).z;
                r5.xyz = asuint((float4(0.0f, 0.0f, 0.0f, 0.0f))).xyz;
            }
            precise float4 fxo_shader_fxo_precise_14376 = mad(asfloat(r0.xxxy), float4(g_DRRParams.x, g_DRRParams.y, g_DRRParams.z, g_DRRParams.w).xxxy, float4(g_screen.x, g_screen.y, g_screen.z, g_screen.w).zzzw);
            r1.xw = asuint((fxo_shader_fxo_precise_14376)).xw;
            precise float4 fxo_shader_fxo_precise_14618 = asfloat(r2.xyzx) + float4(-0.5f, -0.5f, -0.5f, 0.0f);
            r0.xyz = asuint((fxo_shader_fxo_precise_14618)).xyz;
            precise float4 fxo_shader_fxo_precise_14760 = asfloat(r0.xyzx) + asfloat(r0.xyzx);
            r0.xyz = asuint((fxo_shader_fxo_precise_14760)).xyz;
            r3.xyz = asuint((g_armorSRV.SampleLevel(SS_FILTER_POINT_shared, asfloat(r1.xyxx).xy, (0.0f).xxxx.x).xyzw)).xyz;
            precise float4 fxo_shader_fxo_precise_15001 = asfloat(r3.xyzx) + float4(-0.5f, -0.5f, -0.5f, 0.0f);
            r3.xyz = asuint((fxo_shader_fxo_precise_15001)).xyz;
            precise float4 fxo_shader_fxo_precise_15143 = asfloat(r3.xyzx) + asfloat(r3.xyzx);
            r3.xyz = asuint((fxo_shader_fxo_precise_15143)).xyz;
            r4.xyz = asuint((g_armorSRV.SampleLevel(SS_FILTER_POINT_shared, asfloat(r1.zwzz).xy, (0.0f).xxxx.x).xyzw)).xyz;
            precise float4 fxo_shader_fxo_precise_15384 = asfloat(r4.xyzx) + float4(-0.5f, -0.5f, -0.5f, 0.0f);
            r4.xyz = asuint((fxo_shader_fxo_precise_15384)).xyz;
            precise float4 fxo_shader_fxo_precise_15526 = asfloat(r4.xyzx) + asfloat(r4.xyzx);
            r4.xyz = asuint((fxo_shader_fxo_precise_15526)).xyz;
            r0.w = asuint((dot(asfloat(r0.xyzx).xyz, asfloat(r3.xyzx).xyz).xxxx)).w;
            r2.w = asuint((dot(asfloat(r0.xyzx).xyz, asfloat(r4.xyzx).xyz).xxxx)).w;
            precise float4 fxo_shader_fxo_precise_15804 = mad(asfloat(r0.wwww), asfloat(r2.wwww), (0.1f).xxxx);
            r0.w = asuint((fxo_shader_fxo_precise_15804)).w;
            precise float4 fxo_shader_fxo_precise_15942 = asfloat(r0.wwww) * asfloat(r0.wwww);
            r0.w = asuint((fxo_shader_fxo_precise_15942)).w;
            r0.w = asuint((min(asfloat(r0.wwww), (1.0f).xxxx))).w;
            precise float4 fxo_shader_fxo_precise_16122 = (-asfloat(r0.wwww)) + (1.0f).xxxx;
            r0.w = asuint((fxo_shader_fxo_precise_16122)).w;
            r2.w = asuint((g_armorDepth.SampleLevel(SS_FILTER_POINT_shared, asfloat(r1.zyzz).xy, (0.0f).xxxx.x).yzwx)).w;
            precise float4 fxo_shader_fxo_precise_16356 = (-asfloat(r2.wwww)) + (1.0f).xxxx;
            r2.w = asuint((fxo_shader_fxo_precise_16356)).w;
            precise float4 fxo_shader_fxo_precise_16475 = (-float4(g_farNearPlane.x, g_farNearPlane.y, g_farNearPlane.z, g_farNearPlane.w).xxxx) + float4(g_farNearPlane.x, g_farNearPlane.y, g_farNearPlane.z, g_farNearPlane.w).zzzz;
            r3.x = asuint((fxo_shader_fxo_precise_16475)).x;
            precise float4 fxo_shader_fxo_precise_16732 = mad(asfloat(r2.wwww), asfloat(r3.xxxx), float4(g_farNearPlane.x, g_farNearPlane.y, g_farNearPlane.z, g_farNearPlane.w).xxxx);
            r2.w = asuint((fxo_shader_fxo_precise_16732)).w;
            precise float4 fxo_shader_fxo_precise_16941 = float4(g_farNearPlane.x, g_farNearPlane.y, g_farNearPlane.z, g_farNearPlane.w).zzzz / asfloat(r2.wwww);
            r2.w = asuint((fxo_shader_fxo_precise_16941)).w;
            r1.x = asuint((g_armorDepth.SampleLevel(SS_FILTER_POINT_shared, asfloat(r1.xyxx).xy, (0.0f).xxxx.x).xyzw)).x;
            precise float4 fxo_shader_fxo_precise_17243 = (-asfloat(r1.xxxx)) + (1.0f).xxxx;
            r1.x = asuint((fxo_shader_fxo_precise_17243)).x;
            precise float4 fxo_shader_fxo_precise_17362 = mad(asfloat(r1.xxxx), asfloat(r3.xxxx), float4(g_farNearPlane.x, g_farNearPlane.y, g_farNearPlane.z, g_farNearPlane.w).xxxx);
            r1.x = asuint((fxo_shader_fxo_precise_17362)).x;
            precise float4 fxo_shader_fxo_precise_17571 = float4(g_farNearPlane.x, g_farNearPlane.y, g_farNearPlane.z, g_farNearPlane.w).zzzz / asfloat(r1.xxxx);
            r1.x = asuint((fxo_shader_fxo_precise_17571)).x;
            r1.w = asuint((g_armorDepth.SampleLevel(SS_FILTER_POINT_shared, asfloat(r1.zwzz).xy, (0.0f).xxxx.x).yzwx)).w;
            precise float4 fxo_shader_fxo_precise_17873 = (-asfloat(r1.wwww)) + (1.0f).xxxx;
            r1.w = asuint((fxo_shader_fxo_precise_17873)).w;
            precise float4 fxo_shader_fxo_precise_17992 = mad(asfloat(r1.wwww), asfloat(r3.xxxx), float4(g_farNearPlane.x, g_farNearPlane.y, g_farNearPlane.z, g_farNearPlane.w).xxxx);
            r1.w = asuint((fxo_shader_fxo_precise_17992)).w;
            precise float4 fxo_shader_fxo_precise_18201 = float4(g_farNearPlane.x, g_farNearPlane.y, g_farNearPlane.z, g_farNearPlane.w).zzzz / asfloat(r1.wwww);
            r1.w = asuint((fxo_shader_fxo_precise_18201)).w;
            precise float4 fxo_shader_fxo_precise_18388 = (-asfloat(r2.wwww)) + asfloat(r1.xxxw);
            r1.xw = asuint((fxo_shader_fxo_precise_18388)).xw;
            precise float4 fxo_shader_fxo_precise_18513 = abs(asfloat(r1.wwww)) + abs(asfloat(r1.xxxx));
            r1.x = asuint((fxo_shader_fxo_precise_18513)).x;
            precise float4 fxo_shader_fxo_precise_18643 = asfloat(r1.zyzz) / float4(g_DRRParams.x, g_DRRParams.y, g_DRRParams.z, g_DRRParams.w).xyxx;
            r3.xy = asuint((fxo_shader_fxo_precise_18643)).xy;
            precise float4 fxo_shader_fxo_precise_18820 = (-float4(g_cameraDirsVS[0][0], g_cameraDirsVS[0][1], g_cameraDirsVS[0][2], g_cameraDirsVS[0][3]).xyzw) + float4(g_cameraDirsVS[1][0], g_cameraDirsVS[1][1], g_cameraDirsVS[1][2], g_cameraDirsVS[1][3]).xyzw;
            r4.xyzw = asuint((fxo_shader_fxo_precise_18820)).xyzw;
            precise float4 fxo_shader_fxo_precise_19115 = mad(asfloat(r3.yyyy), asfloat(r4.xyzw), float4(g_cameraDirsVS[0][0], g_cameraDirsVS[0][1], g_cameraDirsVS[0][2], g_cameraDirsVS[0][3]).xyzw);
            r4.xyzw = asuint((fxo_shader_fxo_precise_19115)).xyzw;
            precise float4 fxo_shader_fxo_precise_19346 = (-asfloat(r4.xxyx)) + asfloat(r4.zzwz);
            r3.yz = asuint((fxo_shader_fxo_precise_19346)).yz;
            precise float4 fxo_shader_fxo_precise_19471 = mad(asfloat(r3.xxxx), asfloat(r3.yzyy), asfloat(r4.xyxx));
            r3.xy = asuint((fxo_shader_fxo_precise_19471)).xy;
            precise float4 fxo_shader_fxo_precise_19615 = asfloat(r3.xyxx) / float4(g_farPlane.x, g_farPlane.y, g_farPlane.z, g_farPlane.w).xxxx;
            r3.xy = asuint((fxo_shader_fxo_precise_19615)).xy;
            r3.z = asuint(((1.0f).xxxx)).z;
            r0.x = asuint((dot(asfloat(r0.xyzx).xyz, (-asfloat(r3.xyzx)).xyz).xxxx)).x;
            precise float4 fxo_shader_fxo_precise_19905 = asfloat(r0.xxxx) * asfloat(r1.xxxx);
            r0.x = asuint((fxo_shader_fxo_precise_19905)).x;
            precise float4 fxo_shader_fxo_precise_20025 = asfloat(r0.xxxx) * float4(g_farPlane.x, g_farPlane.y, g_farPlane.z, g_farPlane.w).xxxx;
            r0.x = asuint((fxo_shader_fxo_precise_20025)).x;
            r0.x = asuint((asfloat((asfloat(r0.xxxx) >= (0.03f).xxxx) ? 0xffffffffu : 0u))).x;
            r0.x = (r0.xxxx & (1065353216u).xxxx).x;
            precise float4 fxo_shader_fxo_precise_20328 = asfloat(r0.wwww) + asfloat(r0.xxxx);
            r0.x = asuint((fxo_shader_fxo_precise_20328)).x;
            r0.x = asuint((min(asfloat(r0.xxxx), (1.0f).xxxx))).x;
            precise float4 fxo_shader_fxo_precise_20508 = asfloat(r0.xxxx) * float4(g_edgeAlpha, 0.0f, 0.0f, 0.0f).xxxx;
            r0.x = asuint((fxo_shader_fxo_precise_20508)).x;
            r0.yzw = asuint((asfloat((asfloat(r2.xxyz) < float4(0.0f, 1e-04f, 1e-04f, 1e-04f)) ? 0xffffffffu : 0u))).yzw;
            r0.y = (r0.zzzz & r0.yyyy).y;
            r0.y = (r0.wwww & r0.yyyy).y;
            if (asuint((asfloat(r0.yyyy)).x) != 0u) {
                r0.y = asuint((asfloat(((1e-04f).xxxx < asfloat(r0.xxxx)) ? 0xffffffffu : 0u))).y;
                if (asuint((asfloat(r0.yyyy)).x) != 0u) {
                    o0.xyz = (float4(1.0f, 1.0f, 1.0f, 0.0f)).xyz;
                    o0.w = (asfloat(r0.xxxx)).w;
                    output.sv_target0 = o0.xyzw;
                    return output;
                }
                else {
                    if (asuint(((asfloat(4294967295u)).xxxx).x) != 0u) {
                        discard;
                    }
                }
            }
            r0.yzw = asuint((asuint(asfloat(r6.wwww)) != 0u ? asfloat(r5.xxyz) : float4(g_noDamageColor.x, g_noDamageColor.y, g_noDamageColor.z, g_noDamageColor.w).xxyz)).yzw;
        }
    }
    if (fxo_selection1 == true) {
        if (fxo_selection0 == true) {
            r1.x = asuint((tex2Dlod(g_hierarchicalZMapSampler, float4(asfloat(r1.zyzz).xy, 0.0f, (0.0f).xxxx.x)).xyzw)).x;
            precise float4 fxo_shader_fxo_precise_21925 = (-abs(asfloat(r1.xxxx))) + asfloat(r2.wwww);
            r1.x = asuint((fxo_shader_fxo_precise_21925)).x;
            precise float4 fxo_shader_fxo_precise_22053 = mad(asfloat(r1.xxxx), float4(g_farPlane.x, g_farPlane.y, g_farPlane.z, g_farPlane.w).xxxx, (-0.02f).xxxx);
            r1.x = asuint((fxo_shader_fxo_precise_22053)).x;
            precise float4 fxo_shader_fxo_precise_22242 = saturate(asfloat(r1.xxxx) * (33.333332f).xxxx);
            r1.x = asuint((fxo_shader_fxo_precise_22242)).x;
            precise float4 fxo_shader_fxo_precise_22368 = mad(asfloat(r1.xxxx), (-2.0f).xxxx, (3.0f).xxxx);
            r1.w = asuint((fxo_shader_fxo_precise_22368)).w;
            precise float4 fxo_shader_fxo_precise_22502 = asfloat(r1.xxxx) * asfloat(r1.xxxx);
            r1.x = asuint((fxo_shader_fxo_precise_22502)).x;
            precise float4 fxo_shader_fxo_precise_22622 = asfloat(r1.xxxx) * asfloat(r1.wwww);
            r1.x = asuint((fxo_shader_fxo_precise_22622)).x;
            precise float4 fxo_shader_fxo_precise_22742 = mad((-asfloat(r1.xxxx)), (0.4f).xxxx, (1.0f).xxxx);
            r1.x = asuint((fxo_shader_fxo_precise_22742)).x;
            precise float4 fxo_shader_fxo_precise_22879 = asfloat(r1.xxxx) * float4(g_blendAlpha, 0.0f, 0.0f, 0.0f).xxxx;
            r1.w = asuint((fxo_shader_fxo_precise_22879)).w;
            precise float4 fxo_shader_fxo_precise_23026 = mad((-asfloat(r1.xxxx)), float4(g_blendAlpha, 0.0f, 0.0f, 0.0f).xxxx, (1.0f).xxxx);
            r1.x = asuint((fxo_shader_fxo_precise_23026)).x;
            precise float4 fxo_shader_fxo_precise_23194 = mad(asfloat(r0.xxxx), asfloat(r1.xxxx), asfloat(r1.wwww));
            r1.x = asuint((fxo_shader_fxo_precise_23194)).x;
            precise float4 fxo_shader_fxo_precise_23336 = (-asfloat(r0.yzwy)) + float4(1.0f, 1.0f, 1.0f, 0.0f);
            r2.xyz = asuint((fxo_shader_fxo_precise_23336)).xyz;
            precise float4 fxo_shader_fxo_precise_23481 = mad(asfloat(r0.xxxx), asfloat(r2.xyzx), asfloat(r0.yzwy));
            r0.xyz = asuint((fxo_shader_fxo_precise_23481)).xyz;
            r1.yzw = asuint((g_bbCopy.SampleLevel(SS_FILTER_POINT_shared, asfloat(r1.zyzz).xy, (0.0f).xxxx.x).wxyz)).yzw;
            r0.w = asuint((dot(asfloat(r1.yzwy).xyz, float4(0.3f, 0.6f, 0.1f, 0.0f).xyz).xxxx)).w;
            precise float4 fxo_shader_fxo_precise_23837 = (-asfloat(r1.yzwy)) + asfloat(r0.wwww);
            r2.xyz = asuint((fxo_shader_fxo_precise_23837)).xyz;
            precise float4 fxo_shader_fxo_precise_23964 = mad(float4(g_desatAmount, g_shellCaliber, 0.0f, 0.0f).xxxx, asfloat(r2.xxyz), asfloat(r1.yyzw));
            r1.yzw = asuint((fxo_shader_fxo_precise_23964)).yzw;
            precise float4 fxo_shader_fxo_precise_24148 = asfloat(r0.xyzx) + (-asfloat(r1.yzwy));
            r0.xyz = asuint((fxo_shader_fxo_precise_24148)).xyz;
            precise float4 fxo_shader_fxo_precise_24275 = mad(asfloat(r1.xxxx), asfloat(r0.xyzx), asfloat(r1.yzwy));
            o0.xyz = (fxo_shader_fxo_precise_24275).xyz;
        }
        else {

            v0.xyzw = input.sv_position0;
            v1.xy = input.texcoord0;

            r0.xy = asuint((saturate(v1.xyxx))).xy;
            precise float4 fxo_shader_fxo_precise_44 = asfloat(r0.yyxy) * float4(g_DRRParams.x, g_DRRParams.y, g_DRRParams.z, g_DRRParams.w).yyxy;
            r1.yz = asuint((fxo_shader_fxo_precise_44)).yz;
            r2.xyzw = asuint((g_armorSRV.SampleLevel(SS_FILTER_POINT_shared, asfloat(r1.zyzz).xy, (0.0f).xxxx.x).xyzw)).xyzw;
            precise float4 fxo_shader_fxo_precise_332 = asfloat(r2.wwww) * (256.0f).xxxx;
            r0.z = asuint((fxo_shader_fxo_precise_332)).z;
            r0.z = asuint((asfloat(uint4(asfloat(r0.zzzz))))).z;
            r0.zw = asuint((asfloat(uint4(g_tankMatInfos[asuint(asfloat(r0.zzzz)).x].words[(asuint((asfloat(4u)).xxxx).x >> 2u) + 0u], g_tankMatInfos[asuint(asfloat(r0.zzzz)).x].words[(asuint((asfloat(4u)).xxxx).x >> 2u) + 0u], g_tankMatInfos[asuint(asfloat(r0.zzzz)).x].words[(asuint((asfloat(4u)).xxxx).x >> 2u) + 0u], g_tankMatInfos[asuint(asfloat(r0.zzzz)).x].words[(asuint((asfloat(4u)).xxxx).x >> 2u) + 1u])))).zw;
            r0.w = asuint((asfloat(((1e-05f).xxxx < asfloat(r0.wwww)) ? 0xffffffffu : 0u))).w;
            if (asuint((asfloat(r0.wwww)).x) != 0u) {
                precise float4 fxo_shader_fxo_precise_1010 = asfloat(r0.zzzz) + (-float4(g_normalArmorMin, g_normalArmorMax, g_spacedArmorMin, g_spacedArmorMax).xxxx);
                r0.w = asuint((fxo_shader_fxo_precise_1010)).w;
                precise float4 fxo_shader_fxo_precise_1206 = (-float4(g_normalArmorMin, g_normalArmorMax, g_spacedArmorMin, g_spacedArmorMax).xxxx) + float4(g_normalArmorMin, g_normalArmorMax, g_spacedArmorMin, g_spacedArmorMax).yyyy;
                r2.w = asuint((fxo_shader_fxo_precise_1206)).w;
                precise float4 fxo_shader_fxo_precise_1469 = saturate(asfloat(r0.wwww) / asfloat(r2.wwww));
                r3.x = asuint((fxo_shader_fxo_precise_1469)).x;
                r3.y = asuint(((0.0f).xxxx)).y;
                r3.xyz = asuint((g_mainArmor.SampleLevel(SS_FILTER_LINEAR_shared, asfloat(r3.xyxx).xy, (0.0f).xxxx.x).xyzw)).xyz;
            }
            else {
                precise float4 fxo_shader_fxo_precise_1782 = asfloat(r0.zzzz) + (-float4(g_normalArmorMin, g_normalArmorMax, g_spacedArmorMin, g_spacedArmorMax).zzzz);
                r0.z = asuint((fxo_shader_fxo_precise_1782)).z;
                precise float4 fxo_shader_fxo_precise_1978 = (-float4(g_normalArmorMin, g_normalArmorMax, g_spacedArmorMin, g_spacedArmorMax).zzzz) + float4(g_normalArmorMin, g_normalArmorMax, g_spacedArmorMin, g_spacedArmorMax).wwww;
                r0.w = asuint((fxo_shader_fxo_precise_1978)).w;
                precise float4 fxo_shader_fxo_precise_2241 = saturate(asfloat(r0.zzzz) / asfloat(r0.wwww));
                r4.x = asuint((fxo_shader_fxo_precise_2241)).x;
                r4.y = asuint(((0.0f).xxxx)).y;
                r3.xyz = asuint((g_spacedArmor.SampleLevel(SS_FILTER_LINEAR_shared, asfloat(r4.xyxx).xy, (0.0f).xxxx.x).xyzw)).xyz;
            }
            precise float4 fxo_shader_fxo_precise_2545 = mad(asfloat(r0.xxxy), float4(g_DRRParams.x, g_DRRParams.y, g_DRRParams.z, g_DRRParams.w).xxxy, float4(g_screen.x, g_screen.y, g_screen.z, g_screen.w).zzzw);
            r1.xw = asuint((fxo_shader_fxo_precise_2545)).xw;
            precise float4 fxo_shader_fxo_precise_2785 = asfloat(r2.xyzx) + float4(-0.5f, -0.5f, -0.5f, 0.0f);
            r0.xyz = asuint((fxo_shader_fxo_precise_2785)).xyz;
            precise float4 fxo_shader_fxo_precise_2919 = asfloat(r0.xyzx) + asfloat(r0.xyzx);
            r0.xyz = asuint((fxo_shader_fxo_precise_2919)).xyz;
            r4.xyz = asuint((g_armorSRV.SampleLevel(SS_FILTER_POINT_shared, asfloat(r1.xyxx).xy, (0.0f).xxxx.x).xyzw)).xyz;
            precise float4 fxo_shader_fxo_precise_3157 = asfloat(r4.xyzx) + float4(-0.5f, -0.5f, -0.5f, 0.0f);
            r4.xyz = asuint((fxo_shader_fxo_precise_3157)).xyz;
            precise float4 fxo_shader_fxo_precise_3293 = asfloat(r4.xyzx) + asfloat(r4.xyzx);
            r4.xyz = asuint((fxo_shader_fxo_precise_3293)).xyz;
            r5.xyz = asuint((g_armorSRV.SampleLevel(SS_FILTER_POINT_shared, asfloat(r1.zwzz).xy, (0.0f).xxxx.x).xyzw)).xyz;
            precise float4 fxo_shader_fxo_precise_3531 = asfloat(r5.xyzx) + float4(-0.5f, -0.5f, -0.5f, 0.0f);
            r5.xyz = asuint((fxo_shader_fxo_precise_3531)).xyz;
            precise float4 fxo_shader_fxo_precise_3667 = asfloat(r5.xyzx) + asfloat(r5.xyzx);
            r5.xyz = asuint((fxo_shader_fxo_precise_3667)).xyz;
            r0.w = asuint((dot(asfloat(r0.xyzx).xyz, asfloat(r4.xyzx).xyz).xxxx)).w;
            r2.w = asuint((dot(asfloat(r0.xyzx).xyz, asfloat(r5.xyzx).xyz).xxxx)).w;
            precise float4 fxo_shader_fxo_precise_3943 = mad(asfloat(r0.wwww), asfloat(r2.wwww), (0.1f).xxxx);
            r0.w = asuint((fxo_shader_fxo_precise_3943)).w;
            precise float4 fxo_shader_fxo_precise_4078 = asfloat(r0.wwww) * asfloat(r0.wwww);
            r0.w = asuint((fxo_shader_fxo_precise_4078)).w;
            r0.w = asuint((min(asfloat(r0.wwww), (1.0f).xxxx))).w;
            precise float4 fxo_shader_fxo_precise_4255 = (-asfloat(r0.wwww)) + (1.0f).xxxx;
            r0.w = asuint((fxo_shader_fxo_precise_4255)).w;
            r2.w = asuint((g_armorDepth.SampleLevel(SS_FILTER_POINT_shared, asfloat(r1.zyzz).xy, (0.0f).xxxx.x).yzwx)).w;
            precise float4 fxo_shader_fxo_precise_4485 = (-asfloat(r2.wwww)) + (1.0f).xxxx;
            r2.w = asuint((fxo_shader_fxo_precise_4485)).w;
            precise float4 fxo_shader_fxo_precise_4601 = (-float4(g_farNearPlane.x, g_farNearPlane.y, g_farNearPlane.z, g_farNearPlane.w).xxxx) + float4(g_farNearPlane.x, g_farNearPlane.y, g_farNearPlane.z, g_farNearPlane.w).zzzz;
            r3.w = asuint((fxo_shader_fxo_precise_4601)).w;
            precise float4 fxo_shader_fxo_precise_4856 = mad(asfloat(r2.wwww), asfloat(r3.wwww), float4(g_farNearPlane.x, g_farNearPlane.y, g_farNearPlane.z, g_farNearPlane.w).xxxx);
            r2.w = asuint((fxo_shader_fxo_precise_4856)).w;
            precise float4 fxo_shader_fxo_precise_5063 = float4(g_farNearPlane.x, g_farNearPlane.y, g_farNearPlane.z, g_farNearPlane.w).zzzz / asfloat(r2.wwww);
            r2.w = asuint((fxo_shader_fxo_precise_5063)).w;
            r1.x = asuint((g_armorDepth.SampleLevel(SS_FILTER_POINT_shared, asfloat(r1.xyxx).xy, (0.0f).xxxx.x).xyzw)).x;
            precise float4 fxo_shader_fxo_precise_5362 = (-asfloat(r1.xxxx)) + (1.0f).xxxx;
            r1.x = asuint((fxo_shader_fxo_precise_5362)).x;
            precise float4 fxo_shader_fxo_precise_5478 = mad(asfloat(r1.xxxx), asfloat(r3.wwww), float4(g_farNearPlane.x, g_farNearPlane.y, g_farNearPlane.z, g_farNearPlane.w).xxxx);
            r1.x = asuint((fxo_shader_fxo_precise_5478)).x;
            precise float4 fxo_shader_fxo_precise_5685 = float4(g_farNearPlane.x, g_farNearPlane.y, g_farNearPlane.z, g_farNearPlane.w).zzzz / asfloat(r1.xxxx);
            r1.x = asuint((fxo_shader_fxo_precise_5685)).x;
            r1.w = asuint((g_armorDepth.SampleLevel(SS_FILTER_POINT_shared, asfloat(r1.zwzz).xy, (0.0f).xxxx.x).yzwx)).w;
            precise float4 fxo_shader_fxo_precise_5984 = (-asfloat(r1.wwww)) + (1.0f).xxxx;
            r1.w = asuint((fxo_shader_fxo_precise_5984)).w;
            precise float4 fxo_shader_fxo_precise_6100 = mad(asfloat(r1.wwww), asfloat(r3.wwww), float4(g_farNearPlane.x, g_farNearPlane.y, g_farNearPlane.z, g_farNearPlane.w).xxxx);
            r1.w = asuint((fxo_shader_fxo_precise_6100)).w;
            precise float4 fxo_shader_fxo_precise_6307 = float4(g_farNearPlane.x, g_farNearPlane.y, g_farNearPlane.z, g_farNearPlane.w).zzzz / asfloat(r1.wwww);
            r1.w = asuint((fxo_shader_fxo_precise_6307)).w;
            precise float4 fxo_shader_fxo_precise_6492 = (-asfloat(r2.wwww)) + asfloat(r1.xxxw);
            r1.xw = asuint((fxo_shader_fxo_precise_6492)).xw;
            precise float4 fxo_shader_fxo_precise_6615 = abs(asfloat(r1.wwww)) + abs(asfloat(r1.xxxx));
            r1.x = asuint((fxo_shader_fxo_precise_6615)).x;
            precise float4 fxo_shader_fxo_precise_6743 = asfloat(r1.zyzz) / float4(g_DRRParams.x, g_DRRParams.y, g_DRRParams.z, g_DRRParams.w).xyxx;
            r4.xy = asuint((fxo_shader_fxo_precise_6743)).xy;
            precise float4 fxo_shader_fxo_precise_6918 = (-float4(g_cameraDirsVS[0][0], g_cameraDirsVS[0][1], g_cameraDirsVS[0][2], g_cameraDirsVS[0][3]).xyzw) + float4(g_cameraDirsVS[1][0], g_cameraDirsVS[1][1], g_cameraDirsVS[1][2], g_cameraDirsVS[1][3]).xyzw;
            r5.xyzw = asuint((fxo_shader_fxo_precise_6918)).xyzw;
            precise float4 fxo_shader_fxo_precise_7211 = mad(asfloat(r4.yyyy), asfloat(r5.xyzw), float4(g_cameraDirsVS[0][0], g_cameraDirsVS[0][1], g_cameraDirsVS[0][2], g_cameraDirsVS[0][3]).xyzw);
            r5.xyzw = asuint((fxo_shader_fxo_precise_7211)).xyzw;
            precise float4 fxo_shader_fxo_precise_7440 = (-asfloat(r5.xxyx)) + asfloat(r5.zzwz);
            r4.yz = asuint((fxo_shader_fxo_precise_7440)).yz;
            precise float4 fxo_shader_fxo_precise_7563 = mad(asfloat(r4.xxxx), asfloat(r4.yzyy), asfloat(r5.xyxx));
            r4.xy = asuint((fxo_shader_fxo_precise_7563)).xy;
            precise float4 fxo_shader_fxo_precise_7705 = asfloat(r4.xyxx) / float4(g_farPlane.x, g_farPlane.y, g_farPlane.z, g_farPlane.w).xxxx;
            r4.xy = asuint((fxo_shader_fxo_precise_7705)).xy;
            r4.z = asuint(((1.0f).xxxx)).z;
            r0.x = asuint((dot(asfloat(r0.xyzx).xyz, (-asfloat(r4.xyzx)).xyz).xxxx)).x;
            precise float4 fxo_shader_fxo_precise_7992 = asfloat(r0.xxxx) * asfloat(r1.xxxx);
            r0.x = asuint((fxo_shader_fxo_precise_7992)).x;
            precise float4 fxo_shader_fxo_precise_8110 = asfloat(r0.xxxx) * float4(g_farPlane.x, g_farPlane.y, g_farPlane.z, g_farPlane.w).xxxx;
            r0.x = asuint((fxo_shader_fxo_precise_8110)).x;
            r0.x = asuint((asfloat((asfloat(r0.xxxx) >= (0.03f).xxxx) ? 0xffffffffu : 0u))).x;
            r0.x = (r0.xxxx & (1065353216u).xxxx).x;
            precise float4 fxo_shader_fxo_precise_8410 = asfloat(r0.wwww) + asfloat(r0.xxxx);
            r0.x = asuint((fxo_shader_fxo_precise_8410)).x;
            r0.x = asuint((min(asfloat(r0.xxxx), (1.0f).xxxx))).x;
            precise float4 fxo_shader_fxo_precise_8587 = asfloat(r0.xxxx) * float4(g_edgeAlpha, 0.0f, 0.0f, 0.0f).xxxx;
            r0.x = asuint((fxo_shader_fxo_precise_8587)).x;
            r0.yzw = asuint((asfloat((asfloat(r2.xxyz) < float4(0.0f, 1e-04f, 1e-04f, 1e-04f)) ? 0xffffffffu : 0u))).yzw;
            r0.y = (r0.zzzz & r0.yyyy).y;
            r0.y = (r0.wwww & r0.yyyy).y;
            if (asuint((asfloat(r0.yyyy)).x) != 0u) {
                r0.y = asuint((asfloat(((1e-04f).xxxx < asfloat(r0.xxxx)) ? 0xffffffffu : 0u))).y;
                if (asuint((asfloat(r0.yyyy)).x) != 0u) {
                    o0.xyz = (float4(1.0f, 1.0f, 1.0f, 0.0f)).xyz;
                    o0.w = (asfloat(r0.xxxx)).w;
                    output.sv_target0 = o0.xyzw;
                    return output;
                }
                else {
                    if (asuint(((asfloat(4294967295u)).xxxx).x) != 0u) {
                        discard;
                    }
                }
            }
            r0.y = asuint((tex2Dlod(g_hierarchicalZMapSampler, float4(asfloat(r1.zyzz).xy, 0.0f, (0.0f).xxxx.x)).yxzw)).y;
            precise float4 fxo_shader_fxo_precise_9494 = (-abs(asfloat(r0.yyyy))) + asfloat(r2.wwww);
            r0.y = asuint((fxo_shader_fxo_precise_9494)).y;
            precise float4 fxo_shader_fxo_precise_9620 = mad(asfloat(r0.yyyy), float4(g_farPlane.x, g_farPlane.y, g_farPlane.z, g_farPlane.w).xxxx, (-0.02f).xxxx);
            r0.y = asuint((fxo_shader_fxo_precise_9620)).y;
            precise float4 fxo_shader_fxo_precise_9806 = saturate(asfloat(r0.yyyy) * (33.333332f).xxxx);
            r0.y = asuint((fxo_shader_fxo_precise_9806)).y;
            precise float4 fxo_shader_fxo_precise_9929 = mad(asfloat(r0.yyyy), (-2.0f).xxxx, (3.0f).xxxx);
            r0.z = asuint((fxo_shader_fxo_precise_9929)).z;
            precise float4 fxo_shader_fxo_precise_10059 = asfloat(r0.yyyy) * asfloat(r0.yyyy);
            r0.y = asuint((fxo_shader_fxo_precise_10059)).y;
            precise float4 fxo_shader_fxo_precise_10179 = asfloat(r0.yyyy) * asfloat(r0.zzzz);
            r0.y = asuint((fxo_shader_fxo_precise_10179)).y;
            precise float4 fxo_shader_fxo_precise_10299 = mad((-asfloat(r0.yyyy)), (0.4f).xxxx, (1.0f).xxxx);
            r0.y = asuint((fxo_shader_fxo_precise_10299)).y;
            precise float4 fxo_shader_fxo_precise_10434 = asfloat(r0.yyyy) * float4(g_blendAlpha, 0.0f, 0.0f, 0.0f).xxxx;
            r0.z = asuint((fxo_shader_fxo_precise_10434)).z;
            precise float4 fxo_shader_fxo_precise_10581 = mad((-asfloat(r0.yyyy)), float4(g_blendAlpha, 0.0f, 0.0f, 0.0f).xxxx, (1.0f).xxxx);
            r0.y = asuint((fxo_shader_fxo_precise_10581)).y;
            precise float4 fxo_shader_fxo_precise_10748 = mad(asfloat(r0.xxxx), asfloat(r0.yyyy), asfloat(r0.zzzz));
            r0.y = asuint((fxo_shader_fxo_precise_10748)).y;
            precise float4 fxo_shader_fxo_precise_10890 = (-asfloat(r3.xyzx)) + float4(1.0f, 1.0f, 1.0f, 0.0f);
            r2.xyz = asuint((fxo_shader_fxo_precise_10890)).xyz;
            precise float4 fxo_shader_fxo_precise_11031 = mad(asfloat(r0.xxxx), asfloat(r2.xxyz), asfloat(r3.xxyz));
            r0.xzw = asuint((fxo_shader_fxo_precise_11031)).xzw;
            r1.xyz = asuint((g_bbCopy.SampleLevel(SS_FILTER_POINT_shared, asfloat(r1.zyzz).xy, (0.0f).xxxx.x).xyzw)).xyz;
            r1.w = asuint((dot(asfloat(r1.xyzx).xyz, float4(0.3f, 0.6f, 0.1f, 0.0f).xyz).xxxx)).w;
            precise float4 fxo_shader_fxo_precise_11382 = (-asfloat(r1.xyzx)) + asfloat(r1.wwww);
            r2.xyz = asuint((fxo_shader_fxo_precise_11382)).xyz;
            precise float4 fxo_shader_fxo_precise_11509 = mad(float4(g_desatAmount, g_shellCaliber, 0.0f, 0.0f).xxxx, asfloat(r2.xyzx), asfloat(r1.xyzx));
            r1.xyz = asuint((fxo_shader_fxo_precise_11509)).xyz;
            precise float4 fxo_shader_fxo_precise_11693 = asfloat(r0.xxzw) + (-asfloat(r1.xxyz));
            r0.xzw = asuint((fxo_shader_fxo_precise_11693)).xzw;
            precise float4 fxo_shader_fxo_precise_11820 = mad(asfloat(r0.yyyy), asfloat(r0.xzwx), asfloat(r1.xyzx));
            o0.xyz = (fxo_shader_fxo_precise_11820).xyz;
        }
    }
    else {
        if (fxo_selection0 == true) {
            r1.x = asuint((tex2Dlod(g_hierarchicalZMapSampler, float4(asfloat(r1.zyzz).xy, 0.0f, (0.0f).xxxx.x)).xyzw)).x;
            precise float4 fxo_shader_fxo_precise_21596 = (-abs(asfloat(r1.xxxx))) + asfloat(r2.wwww);
            r1.x = asuint((fxo_shader_fxo_precise_21596)).x;
            precise float4 fxo_shader_fxo_precise_21724 = mad(asfloat(r1.xxxx), float4(g_farPlane.x, g_farPlane.y, g_farPlane.z, g_farPlane.w).xxxx, (-0.02f).xxxx);
            r1.x = asuint((fxo_shader_fxo_precise_21724)).x;
            precise float4 fxo_shader_fxo_precise_21913 = saturate(asfloat(r1.xxxx) * (33.333332f).xxxx);
            r1.x = asuint((fxo_shader_fxo_precise_21913)).x;
            precise float4 fxo_shader_fxo_precise_22039 = mad(asfloat(r1.xxxx), (-2.0f).xxxx, (3.0f).xxxx);
            r1.w = asuint((fxo_shader_fxo_precise_22039)).w;
            precise float4 fxo_shader_fxo_precise_22173 = asfloat(r1.xxxx) * asfloat(r1.xxxx);
            r1.x = asuint((fxo_shader_fxo_precise_22173)).x;
            precise float4 fxo_shader_fxo_precise_22293 = asfloat(r1.xxxx) * asfloat(r1.wwww);
            r1.x = asuint((fxo_shader_fxo_precise_22293)).x;
            precise float4 fxo_shader_fxo_precise_22413 = mad((-asfloat(r1.xxxx)), (0.4f).xxxx, (1.0f).xxxx);
            r1.x = asuint((fxo_shader_fxo_precise_22413)).x;
            precise float4 fxo_shader_fxo_precise_22550 = asfloat(r1.xxxx) * float4(g_blendAlpha, 0.0f, 0.0f, 0.0f).xxxx;
            r1.w = asuint((fxo_shader_fxo_precise_22550)).w;
            precise float4 fxo_shader_fxo_precise_22697 = mad((-asfloat(r1.xxxx)), float4(g_blendAlpha, 0.0f, 0.0f, 0.0f).xxxx, (1.0f).xxxx);
            r1.x = asuint((fxo_shader_fxo_precise_22697)).x;
            precise float4 fxo_shader_fxo_precise_22865 = mad(asfloat(r0.xxxx), asfloat(r1.xxxx), asfloat(r1.wwww));
            r1.x = asuint((fxo_shader_fxo_precise_22865)).x;
            precise float4 fxo_shader_fxo_precise_23007 = (-asfloat(r0.yzwy)) + float4(1.0f, 1.0f, 1.0f, 0.0f);
            r2.xyz = asuint((fxo_shader_fxo_precise_23007)).xyz;
            precise float4 fxo_shader_fxo_precise_23152 = mad(asfloat(r0.xxxx), asfloat(r2.xyzx), asfloat(r0.yzwy));
            r0.xyz = asuint((fxo_shader_fxo_precise_23152)).xyz;
            r1.yzw = asuint((g_bbCopy.SampleLevel(SS_FILTER_POINT_shared, asfloat(r1.zyzz).xy, (0.0f).xxxx.x).wxyz)).yzw;
            r0.w = asuint((dot(asfloat(r1.yzwy).xyz, float4(0.3f, 0.6f, 0.1f, 0.0f).xyz).xxxx)).w;
            precise float4 fxo_shader_fxo_precise_23508 = (-asfloat(r1.yzwy)) + asfloat(r0.wwww);
            r2.xyz = asuint((fxo_shader_fxo_precise_23508)).xyz;
            precise float4 fxo_shader_fxo_precise_23635 = mad(float4(g_desatAmount, g_shellCaliber, 0.0f, 0.0f).xxxx, asfloat(r2.xxyz), asfloat(r1.yyzw));
            r1.yzw = asuint((fxo_shader_fxo_precise_23635)).yzw;
            precise float4 fxo_shader_fxo_precise_23819 = asfloat(r0.xyzx) + (-asfloat(r1.yzwy));
            r0.xyz = asuint((fxo_shader_fxo_precise_23819)).xyz;
            precise float4 fxo_shader_fxo_precise_23946 = mad(asfloat(r1.xxxx), asfloat(r0.xyzx), asfloat(r1.yzwy));
            o0.xyz = (fxo_shader_fxo_precise_23946).xyz;
        }
        else {

            v0.xyzw = input.sv_position0;
            v1.xy = input.texcoord0;

            r0.xy = asuint((saturate(v1.xyxx))).xy;
            precise float4 fxo_shader_fxo_precise_44 = asfloat(r0.yyxy) * float4(g_DRRParams.x, g_DRRParams.y, g_DRRParams.z, g_DRRParams.w).yyxy;
            r1.yz = asuint((fxo_shader_fxo_precise_44)).yz;
            r2.xyzw = asuint((g_armorSRV.SampleLevel(SS_FILTER_POINT_shared, asfloat(r1.zyzz).xy, (0.0f).xxxx.x).xyzw)).xyzw;
            precise float4 fxo_shader_fxo_precise_332 = asfloat(r2.wwww) * (256.0f).xxxx;
            r0.z = asuint((fxo_shader_fxo_precise_332)).z;
            r0.z = asuint((asfloat(uint4(asfloat(r0.zzzz))))).z;
            r0.zw = asuint((asfloat(uint4(g_tankMatInfos[asuint(asfloat(r0.zzzz)).x].words[(asuint((asfloat(4u)).xxxx).x >> 2u) + 0u], g_tankMatInfos[asuint(asfloat(r0.zzzz)).x].words[(asuint((asfloat(4u)).xxxx).x >> 2u) + 0u], g_tankMatInfos[asuint(asfloat(r0.zzzz)).x].words[(asuint((asfloat(4u)).xxxx).x >> 2u) + 0u], g_tankMatInfos[asuint(asfloat(r0.zzzz)).x].words[(asuint((asfloat(4u)).xxxx).x >> 2u) + 1u])))).zw;
            r0.w = asuint((asfloat(((1e-05f).xxxx < asfloat(r0.wwww)) ? 0xffffffffu : 0u))).w;
            if (asuint((asfloat(r0.wwww)).x) != 0u) {
                precise float4 fxo_shader_fxo_precise_1010 = asfloat(r0.zzzz) + (-float4(g_normalArmorMin, g_normalArmorMax, g_spacedArmorMin, g_spacedArmorMax).xxxx);
                r0.w = asuint((fxo_shader_fxo_precise_1010)).w;
                precise float4 fxo_shader_fxo_precise_1206 = (-float4(g_normalArmorMin, g_normalArmorMax, g_spacedArmorMin, g_spacedArmorMax).xxxx) + float4(g_normalArmorMin, g_normalArmorMax, g_spacedArmorMin, g_spacedArmorMax).yyyy;
                r2.w = asuint((fxo_shader_fxo_precise_1206)).w;
                precise float4 fxo_shader_fxo_precise_1469 = saturate(asfloat(r0.wwww) / asfloat(r2.wwww));
                r3.x = asuint((fxo_shader_fxo_precise_1469)).x;
                r3.y = asuint(((0.0f).xxxx)).y;
                r3.xyz = asuint((g_mainArmor.SampleLevel(SS_FILTER_LINEAR_shared, asfloat(r3.xyxx).xy, (0.0f).xxxx.x).xyzw)).xyz;
            }
            else {
                precise float4 fxo_shader_fxo_precise_1782 = asfloat(r0.zzzz) + (-float4(g_normalArmorMin, g_normalArmorMax, g_spacedArmorMin, g_spacedArmorMax).zzzz);
                r0.z = asuint((fxo_shader_fxo_precise_1782)).z;
                precise float4 fxo_shader_fxo_precise_1978 = (-float4(g_normalArmorMin, g_normalArmorMax, g_spacedArmorMin, g_spacedArmorMax).zzzz) + float4(g_normalArmorMin, g_normalArmorMax, g_spacedArmorMin, g_spacedArmorMax).wwww;
                r0.w = asuint((fxo_shader_fxo_precise_1978)).w;
                precise float4 fxo_shader_fxo_precise_2241 = saturate(asfloat(r0.zzzz) / asfloat(r0.wwww));
                r4.x = asuint((fxo_shader_fxo_precise_2241)).x;
                r4.y = asuint(((0.0f).xxxx)).y;
                r3.xyz = asuint((g_spacedArmor.SampleLevel(SS_FILTER_LINEAR_shared, asfloat(r4.xyxx).xy, (0.0f).xxxx.x).xyzw)).xyz;
            }
            precise float4 fxo_shader_fxo_precise_2545 = mad(asfloat(r0.xxxy), float4(g_DRRParams.x, g_DRRParams.y, g_DRRParams.z, g_DRRParams.w).xxxy, float4(g_screen.x, g_screen.y, g_screen.z, g_screen.w).zzzw);
            r1.xw = asuint((fxo_shader_fxo_precise_2545)).xw;
            precise float4 fxo_shader_fxo_precise_2785 = asfloat(r2.xyzx) + float4(-0.5f, -0.5f, -0.5f, 0.0f);
            r0.xyz = asuint((fxo_shader_fxo_precise_2785)).xyz;
            precise float4 fxo_shader_fxo_precise_2919 = asfloat(r0.xyzx) + asfloat(r0.xyzx);
            r0.xyz = asuint((fxo_shader_fxo_precise_2919)).xyz;
            r4.xyz = asuint((g_armorSRV.SampleLevel(SS_FILTER_POINT_shared, asfloat(r1.xyxx).xy, (0.0f).xxxx.x).xyzw)).xyz;
            precise float4 fxo_shader_fxo_precise_3157 = asfloat(r4.xyzx) + float4(-0.5f, -0.5f, -0.5f, 0.0f);
            r4.xyz = asuint((fxo_shader_fxo_precise_3157)).xyz;
            precise float4 fxo_shader_fxo_precise_3293 = asfloat(r4.xyzx) + asfloat(r4.xyzx);
            r4.xyz = asuint((fxo_shader_fxo_precise_3293)).xyz;
            r5.xyz = asuint((g_armorSRV.SampleLevel(SS_FILTER_POINT_shared, asfloat(r1.zwzz).xy, (0.0f).xxxx.x).xyzw)).xyz;
            precise float4 fxo_shader_fxo_precise_3531 = asfloat(r5.xyzx) + float4(-0.5f, -0.5f, -0.5f, 0.0f);
            r5.xyz = asuint((fxo_shader_fxo_precise_3531)).xyz;
            precise float4 fxo_shader_fxo_precise_3667 = asfloat(r5.xyzx) + asfloat(r5.xyzx);
            r5.xyz = asuint((fxo_shader_fxo_precise_3667)).xyz;
            r0.w = asuint((dot(asfloat(r0.xyzx).xyz, asfloat(r4.xyzx).xyz).xxxx)).w;
            r2.w = asuint((dot(asfloat(r0.xyzx).xyz, asfloat(r5.xyzx).xyz).xxxx)).w;
            precise float4 fxo_shader_fxo_precise_3943 = mad(asfloat(r0.wwww), asfloat(r2.wwww), (0.1f).xxxx);
            r0.w = asuint((fxo_shader_fxo_precise_3943)).w;
            precise float4 fxo_shader_fxo_precise_4078 = asfloat(r0.wwww) * asfloat(r0.wwww);
            r0.w = asuint((fxo_shader_fxo_precise_4078)).w;
            r0.w = asuint((min(asfloat(r0.wwww), (1.0f).xxxx))).w;
            precise float4 fxo_shader_fxo_precise_4255 = (-asfloat(r0.wwww)) + (1.0f).xxxx;
            r0.w = asuint((fxo_shader_fxo_precise_4255)).w;
            r2.w = asuint((g_armorDepth.SampleLevel(SS_FILTER_POINT_shared, asfloat(r1.zyzz).xy, (0.0f).xxxx.x).yzwx)).w;
            precise float4 fxo_shader_fxo_precise_4485 = (-asfloat(r2.wwww)) + (1.0f).xxxx;
            r2.w = asuint((fxo_shader_fxo_precise_4485)).w;
            precise float4 fxo_shader_fxo_precise_4601 = (-float4(g_farNearPlane.x, g_farNearPlane.y, g_farNearPlane.z, g_farNearPlane.w).xxxx) + float4(g_farNearPlane.x, g_farNearPlane.y, g_farNearPlane.z, g_farNearPlane.w).zzzz;
            r3.w = asuint((fxo_shader_fxo_precise_4601)).w;
            precise float4 fxo_shader_fxo_precise_4856 = mad(asfloat(r2.wwww), asfloat(r3.wwww), float4(g_farNearPlane.x, g_farNearPlane.y, g_farNearPlane.z, g_farNearPlane.w).xxxx);
            r2.w = asuint((fxo_shader_fxo_precise_4856)).w;
            precise float4 fxo_shader_fxo_precise_5063 = float4(g_farNearPlane.x, g_farNearPlane.y, g_farNearPlane.z, g_farNearPlane.w).zzzz / asfloat(r2.wwww);
            r2.w = asuint((fxo_shader_fxo_precise_5063)).w;
            r1.x = asuint((g_armorDepth.SampleLevel(SS_FILTER_POINT_shared, asfloat(r1.xyxx).xy, (0.0f).xxxx.x).xyzw)).x;
            precise float4 fxo_shader_fxo_precise_5362 = (-asfloat(r1.xxxx)) + (1.0f).xxxx;
            r1.x = asuint((fxo_shader_fxo_precise_5362)).x;
            precise float4 fxo_shader_fxo_precise_5478 = mad(asfloat(r1.xxxx), asfloat(r3.wwww), float4(g_farNearPlane.x, g_farNearPlane.y, g_farNearPlane.z, g_farNearPlane.w).xxxx);
            r1.x = asuint((fxo_shader_fxo_precise_5478)).x;
            precise float4 fxo_shader_fxo_precise_5685 = float4(g_farNearPlane.x, g_farNearPlane.y, g_farNearPlane.z, g_farNearPlane.w).zzzz / asfloat(r1.xxxx);
            r1.x = asuint((fxo_shader_fxo_precise_5685)).x;
            r1.w = asuint((g_armorDepth.SampleLevel(SS_FILTER_POINT_shared, asfloat(r1.zwzz).xy, (0.0f).xxxx.x).yzwx)).w;
            precise float4 fxo_shader_fxo_precise_5984 = (-asfloat(r1.wwww)) + (1.0f).xxxx;
            r1.w = asuint((fxo_shader_fxo_precise_5984)).w;
            precise float4 fxo_shader_fxo_precise_6100 = mad(asfloat(r1.wwww), asfloat(r3.wwww), float4(g_farNearPlane.x, g_farNearPlane.y, g_farNearPlane.z, g_farNearPlane.w).xxxx);
            r1.w = asuint((fxo_shader_fxo_precise_6100)).w;
            precise float4 fxo_shader_fxo_precise_6307 = float4(g_farNearPlane.x, g_farNearPlane.y, g_farNearPlane.z, g_farNearPlane.w).zzzz / asfloat(r1.wwww);
            r1.w = asuint((fxo_shader_fxo_precise_6307)).w;
            precise float4 fxo_shader_fxo_precise_6492 = (-asfloat(r2.wwww)) + asfloat(r1.xxxw);
            r1.xw = asuint((fxo_shader_fxo_precise_6492)).xw;
            precise float4 fxo_shader_fxo_precise_6615 = abs(asfloat(r1.wwww)) + abs(asfloat(r1.xxxx));
            r1.x = asuint((fxo_shader_fxo_precise_6615)).x;
            precise float4 fxo_shader_fxo_precise_6743 = asfloat(r1.zyzz) / float4(g_DRRParams.x, g_DRRParams.y, g_DRRParams.z, g_DRRParams.w).xyxx;
            r4.xy = asuint((fxo_shader_fxo_precise_6743)).xy;
            precise float4 fxo_shader_fxo_precise_6918 = (-float4(g_cameraDirsVS[0][0], g_cameraDirsVS[0][1], g_cameraDirsVS[0][2], g_cameraDirsVS[0][3]).xyzw) + float4(g_cameraDirsVS[1][0], g_cameraDirsVS[1][1], g_cameraDirsVS[1][2], g_cameraDirsVS[1][3]).xyzw;
            r5.xyzw = asuint((fxo_shader_fxo_precise_6918)).xyzw;
            precise float4 fxo_shader_fxo_precise_7211 = mad(asfloat(r4.yyyy), asfloat(r5.xyzw), float4(g_cameraDirsVS[0][0], g_cameraDirsVS[0][1], g_cameraDirsVS[0][2], g_cameraDirsVS[0][3]).xyzw);
            r5.xyzw = asuint((fxo_shader_fxo_precise_7211)).xyzw;
            precise float4 fxo_shader_fxo_precise_7440 = (-asfloat(r5.xxyx)) + asfloat(r5.zzwz);
            r4.yz = asuint((fxo_shader_fxo_precise_7440)).yz;
            precise float4 fxo_shader_fxo_precise_7563 = mad(asfloat(r4.xxxx), asfloat(r4.yzyy), asfloat(r5.xyxx));
            r4.xy = asuint((fxo_shader_fxo_precise_7563)).xy;
            precise float4 fxo_shader_fxo_precise_7705 = asfloat(r4.xyxx) / float4(g_farPlane.x, g_farPlane.y, g_farPlane.z, g_farPlane.w).xxxx;
            r4.xy = asuint((fxo_shader_fxo_precise_7705)).xy;
            r4.z = asuint(((1.0f).xxxx)).z;
            r0.x = asuint((dot(asfloat(r0.xyzx).xyz, (-asfloat(r4.xyzx)).xyz).xxxx)).x;
            precise float4 fxo_shader_fxo_precise_7992 = asfloat(r0.xxxx) * asfloat(r1.xxxx);
            r0.x = asuint((fxo_shader_fxo_precise_7992)).x;
            precise float4 fxo_shader_fxo_precise_8110 = asfloat(r0.xxxx) * float4(g_farPlane.x, g_farPlane.y, g_farPlane.z, g_farPlane.w).xxxx;
            r0.x = asuint((fxo_shader_fxo_precise_8110)).x;
            r0.x = asuint((asfloat((asfloat(r0.xxxx) >= (0.03f).xxxx) ? 0xffffffffu : 0u))).x;
            r0.x = (r0.xxxx & (1065353216u).xxxx).x;
            precise float4 fxo_shader_fxo_precise_8410 = asfloat(r0.wwww) + asfloat(r0.xxxx);
            r0.x = asuint((fxo_shader_fxo_precise_8410)).x;
            r0.x = asuint((min(asfloat(r0.xxxx), (1.0f).xxxx))).x;
            precise float4 fxo_shader_fxo_precise_8587 = asfloat(r0.xxxx) * float4(g_edgeAlpha, 0.0f, 0.0f, 0.0f).xxxx;
            r0.x = asuint((fxo_shader_fxo_precise_8587)).x;
            r0.yzw = asuint((asfloat((asfloat(r2.xxyz) < float4(0.0f, 1e-04f, 1e-04f, 1e-04f)) ? 0xffffffffu : 0u))).yzw;
            r0.y = (r0.zzzz & r0.yyyy).y;
            r0.y = (r0.wwww & r0.yyyy).y;
            if (asuint((asfloat(r0.yyyy)).x) != 0u) {
                r0.y = asuint((asfloat(((1e-04f).xxxx < asfloat(r0.xxxx)) ? 0xffffffffu : 0u))).y;
                if (asuint((asfloat(r0.yyyy)).x) != 0u) {
                    o0.xyz = (float4(1.0f, 1.0f, 1.0f, 0.0f)).xyz;
                    o0.w = (asfloat(r0.xxxx)).w;
                    output.sv_target0 = o0.xyzw;
                    return output;
                }
                else {
                    if (asuint(((asfloat(4294967295u)).xxxx).x) != 0u) {
                        discard;
                    }
                }
            }
            r0.y = asuint((tex2Dlod(g_hierarchicalZMapSampler, float4(asfloat(r1.zyzz).xy, 0.0f, (0.0f).xxxx.x)).yxzw)).y;
            precise float4 fxo_shader_fxo_precise_9494 = (-abs(asfloat(r0.yyyy))) + asfloat(r2.wwww);
            r0.y = asuint((fxo_shader_fxo_precise_9494)).y;
            precise float4 fxo_shader_fxo_precise_9620 = mad(asfloat(r0.yyyy), float4(g_farPlane.x, g_farPlane.y, g_farPlane.z, g_farPlane.w).xxxx, (-0.02f).xxxx);
            r0.y = asuint((fxo_shader_fxo_precise_9620)).y;
            precise float4 fxo_shader_fxo_precise_9806 = saturate(asfloat(r0.yyyy) * (33.333332f).xxxx);
            r0.y = asuint((fxo_shader_fxo_precise_9806)).y;
            precise float4 fxo_shader_fxo_precise_9929 = mad(asfloat(r0.yyyy), (-2.0f).xxxx, (3.0f).xxxx);
            r0.z = asuint((fxo_shader_fxo_precise_9929)).z;
            precise float4 fxo_shader_fxo_precise_10059 = asfloat(r0.yyyy) * asfloat(r0.yyyy);
            r0.y = asuint((fxo_shader_fxo_precise_10059)).y;
            precise float4 fxo_shader_fxo_precise_10179 = asfloat(r0.yyyy) * asfloat(r0.zzzz);
            r0.y = asuint((fxo_shader_fxo_precise_10179)).y;
            precise float4 fxo_shader_fxo_precise_10299 = mad((-asfloat(r0.yyyy)), (0.4f).xxxx, (1.0f).xxxx);
            r0.y = asuint((fxo_shader_fxo_precise_10299)).y;
            precise float4 fxo_shader_fxo_precise_10434 = asfloat(r0.yyyy) * float4(g_blendAlpha, 0.0f, 0.0f, 0.0f).xxxx;
            r0.z = asuint((fxo_shader_fxo_precise_10434)).z;
            precise float4 fxo_shader_fxo_precise_10581 = mad((-asfloat(r0.yyyy)), float4(g_blendAlpha, 0.0f, 0.0f, 0.0f).xxxx, (1.0f).xxxx);
            r0.y = asuint((fxo_shader_fxo_precise_10581)).y;
            precise float4 fxo_shader_fxo_precise_10748 = mad(asfloat(r0.xxxx), asfloat(r0.yyyy), asfloat(r0.zzzz));
            r0.y = asuint((fxo_shader_fxo_precise_10748)).y;
            precise float4 fxo_shader_fxo_precise_10890 = (-asfloat(r3.xyzx)) + float4(1.0f, 1.0f, 1.0f, 0.0f);
            r2.xyz = asuint((fxo_shader_fxo_precise_10890)).xyz;
            precise float4 fxo_shader_fxo_precise_11031 = mad(asfloat(r0.xxxx), asfloat(r2.xxyz), asfloat(r3.xxyz));
            r0.xzw = asuint((fxo_shader_fxo_precise_11031)).xzw;
            r1.xyz = asuint((g_bbCopy.SampleLevel(SS_FILTER_POINT_shared, asfloat(r1.zyzz).xy, (0.0f).xxxx.x).xyzw)).xyz;
            r1.w = asuint((dot(asfloat(r1.xyzx).xyz, float4(0.3f, 0.6f, 0.1f, 0.0f).xyz).xxxx)).w;
            precise float4 fxo_shader_fxo_precise_11382 = (-asfloat(r1.xyzx)) + asfloat(r1.wwww);
            r2.xyz = asuint((fxo_shader_fxo_precise_11382)).xyz;
            precise float4 fxo_shader_fxo_precise_11509 = mad(float4(g_desatAmount, g_shellCaliber, 0.0f, 0.0f).xxxx, asfloat(r2.xyzx), asfloat(r1.xyzx));
            r1.xyz = asuint((fxo_shader_fxo_precise_11509)).xyz;
            precise float4 fxo_shader_fxo_precise_11693 = asfloat(r0.xxzw) + (-asfloat(r1.xxyz));
            r0.xzw = asuint((fxo_shader_fxo_precise_11693)).xzw;
            precise float4 fxo_shader_fxo_precise_11820 = mad(asfloat(r0.yyyy), asfloat(r0.xzwx), asfloat(r1.xyzx));
            o0.xyz = (fxo_shader_fxo_precise_11820).xyz;
        }
    }
    o0.w = ((1.0f).xxxx).w;
    output.sv_target0 = o0.xyzw;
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

