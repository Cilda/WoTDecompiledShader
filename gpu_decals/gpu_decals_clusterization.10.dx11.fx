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
float4 g_gpuDebugMousePosition;
uint g_gpuDecalsBlockCapacity;
float g_gpuDecalsClusterizationFarPlane;
uint g_heatmapMode;
uint2 g_clustersSlice;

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
StructuredBuffer g_gpuDebugNumbersReadonly;
struct fxo_structured_element_56 { uint words[14]; };
StructuredBuffer<fxo_structured_element_56> g_gpuDecalsReceivers;
struct fxo_structured_element_20 { uint words[5]; };
StructuredBuffer<fxo_structured_element_20> g_gpuDecalsGeneralBuffer;
struct fxo_structured_element_48 { uint words[12]; };
StructuredBuffer<fxo_structured_element_48> g_gpuDecalsTransformBuffer;
struct fxo_structured_element_32 { uint words[8]; };
RWStructuredBuffer<fxo_structured_element_32> g_gpuDebugNumbers;
RWBuffer<uint> g_gpuDebugNumbersIndirectArgs;
RWStructuredBuffer<uint> g_gpuDecalsClusters;
RWStructuredBuffer<uint> g_gpuDecalsClustersCounters;
RWStructuredBuffer<uint> g_gpuDecalsClustersSortingBuffer;
RWStructuredBuffer<uint> g_gpuDecalsClustersSortingIndirectArgs;

struct VS_OUTPUT
{
    float4 sv_position0 : SV_Position0;
    float3 texcoord0 : TEXCOORD0;
    float2 texcoord1 : TEXCOORD1;
};

struct PS_OUTPUT
{
    float4 sv_target0 : SV_Target0;
};

struct VS_INPUT
{
    float4 position0 : POSITION0;
    float2 texcoord0 : TEXCOORD0;
};

[numthreads(1, 1, 1)]
void fxo_entry0()
{

    g_gpuDecalsClustersSortingIndirectArgs[asuint((0u).xxxx).x] = asuint((0u).xxxx).x;
    return;
}

[numthreads(32, 1, 1)]
void fxo_entry1(uint3 groupID : SV_GroupID, uint groupIndex : SV_GroupIndex)
{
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
    uint4 r12 = 0u;
    uint4 r13 = 0u;
    uint4 r14 = 0u;
    uint4 r15 = 0u;
    uint4 r16 = 0u;
    uint4 r17 = 0u;
    uint4 r18 = 0u;
    uint4 r19 = 0u;
    uint4 r20 = 0u;
    uint4 r21 = 0u;

    uint4 fxo_tmp_ssa_s1 = asuint((asfloat(uint4(g_gpuDecalsReceivers[asuint(asuint(uint4(groupID, 0u).xxxx)).x].words[(asuint((0u).xxxx).x >> 2u) + 0u], g_gpuDecalsReceivers[asuint(asuint(uint4(groupID, 0u).xxxx)).x].words[(asuint((0u).xxxx).x >> 2u) + 1u], g_gpuDecalsReceivers[asuint(asuint(uint4(groupID, 0u).xxxx)).x].words[(asuint((0u).xxxx).x >> 2u) + 0u], g_gpuDecalsReceivers[asuint(asuint(uint4(groupID, 0u).xxxx)).x].words[(asuint((0u).xxxx).x >> 2u) + 0u]))));
    r0.xy = fxo_tmp_ssa_s1.xy;
    r0.xy = asuint((asfloat(((asint(r0.yxyy) == asint(uint4(0u, 0u, 0u, 0u)))) ? 0xffffffffu : 0u))).xy;
    uint4 fxo_tmp_ssa_s2 = (asuint(r0.yyyy) | asuint(r0.xxxx));
    r0.x = fxo_tmp_ssa_s2.x;
    if (asuint((r0.xxxx).x) != 0u) {
        return;
    }
    precise float4 fxo_tmp_precise_s3 = (float4(g_farNearPlane.x, g_farNearPlane.y, g_farNearPlane.z, g_farNearPlane.w).yyyy + float4(0.01f, 0.1f, 0.0f, 0.0f));
    uint4 fxo_tmp_ssa_s4 = asuint((fxo_tmp_precise_s3));
    uint fxo_tmp_expr_s5 = asuint(fxo_tmp_ssa_s4).x;
    precise float4 fxo_tmp_precise_s6 = mad(float4(g_cameraDir.x, g_cameraDir.y, g_cameraDir.z, 0.0f).xxyz, asfloat(uint4(fxo_tmp_expr_s5, fxo_tmp_expr_s5, fxo_tmp_expr_s5, fxo_tmp_expr_s5)), float4(g_cameraPos.x, g_cameraPos.y, g_cameraPos.z, g_cameraPos.w).xxyz);
    uint4 fxo_tmp_ssa_s7 = asuint((fxo_tmp_precise_s6));
    uint4 fxo_tmp_ssa_s8 = asuint(((1.0f / float4(asfloat(g_gpuDecalsBlockCapacity), g_gpuDecalsClusterizationFarPlane, asfloat(g_heatmapMode), 0.0f).yyyy)));
    precise float4 fxo_tmp_precise_s9 = (float4(g_screen.x, g_screen.y, g_screen.z, g_screen.w).xxyx * float4(0.0f, 0.03125f, 0.03125f, 0.0f));
    uint4 fxo_tmp_ssa_s10 = asuint((fxo_tmp_precise_s9));
    uint fxo_tmp_expr_s11 = asuint(fxo_tmp_ssa_s4).y;
    precise float4 fxo_tmp_precise_s12 = mad(float4(g_cameraDir.x, g_cameraDir.y, g_cameraDir.z, 0.0f).xyzx, asfloat(uint4(fxo_tmp_expr_s11, fxo_tmp_expr_s11, fxo_tmp_expr_s11, fxo_tmp_expr_s11)), float4(g_cameraPos.x, g_cameraPos.y, g_cameraPos.z, g_cameraPos.w).xyzx);
    uint4 fxo_tmp_ssa_s13 = asuint((fxo_tmp_precise_s12));
    uint4 fxo_tmp_ssa_s14 = asuint((ceil(asfloat(uint4(asuint(fxo_tmp_ssa_s10).y, asuint(fxo_tmp_ssa_s10).z, asuint(fxo_tmp_ssa_s10).y, asuint(fxo_tmp_ssa_s10).y)))));
    uint4 fxo_tmp_ssa_s15 = asuint((asfloat(uint4(asfloat(uint4(fxo_tmp_ssa_s14.x, fxo_tmp_ssa_s14.y, fxo_tmp_ssa_s14.x, fxo_tmp_ssa_s14.x))))));
    uint4 fxo_tmp_ssa_s16 = asuint((float4(uint4(fxo_tmp_ssa_s15.x, fxo_tmp_ssa_s15.y, fxo_tmp_ssa_s15.x, fxo_tmp_ssa_s15.x))));
    uint4 fxo_tmp_ssa_s17 = asuint(((16.0f).xxxx));
    uint4 fxo_tmp_ssa_s18 = asuint((float4(0.0f, 1e+05f, 1e+05f, -1e+05f)));
    uint4 fxo_tmp_ssa_s19 = asuint(((asfloat(1u)).xxxx));
    uint4 fxo_tmp_ssa_s20 = asuint((float4(0.0f, 0.0f, 0.0f, 0.0f)));
    uint4 fxo_tmp_ssa_s21 = groupIndex.xxxx;
    r0.x = asuint(fxo_tmp_ssa_s7).x;
    r0.y = (uint4(fxo_tmp_ssa_s15.y, fxo_tmp_ssa_s15.y, fxo_tmp_ssa_s15.y, fxo_tmp_ssa_s15.y) * uint4(fxo_tmp_ssa_s15.x, fxo_tmp_ssa_s15.x, fxo_tmp_ssa_s15.x, fxo_tmp_ssa_s15.x)).y;
    r0.zw = asuint(fxo_tmp_ssa_s7).zw;
    r1.x = fxo_tmp_ssa_s8.x;
    r1.yz = asuint(fxo_tmp_ssa_s10).yz;
    r1.w = fxo_tmp_ssa_s21.w;
    r2.xyz = asuint(fxo_tmp_ssa_s13).xyz;
    r3.xy = fxo_tmp_ssa_s15.xy;
    r4.xy = fxo_tmp_ssa_s16.xy;
    r4.z = fxo_tmp_ssa_s17.z;
    r5.yzw = fxo_tmp_ssa_s18.yzw;
    r6.w = fxo_tmp_ssa_s19.w;
    r7.y = fxo_tmp_ssa_s20.y;
    r7.w = fxo_tmp_ssa_s20.w;
    while (true) {
        r2.w = asuint((asfloat(((asuint(r1.wwww) >= asuint(asuint(float4(asfloat(g_gpuDecalsBlockCapacity), g_gpuDecalsClusterizationFarPlane, asfloat(g_heatmapMode), 0.0f).xxxx)))) ? 0xffffffffu : 0u))).w;
        if (asuint((r2.wwww).x) != 0u) {
            break;
        }
        r2.w = (((uint4(groupID, 0u).xxxx * asuint(float4(asfloat(g_gpuDecalsBlockCapacity), g_gpuDecalsClusterizationFarPlane, asfloat(g_heatmapMode), 0.0f).xxxx)) + r1.wwww)).w;
        r3.z = asuint((asfloat(uint4(g_gpuDecalsGeneralBuffer[asuint(r2.wwww).x].words[(asuint((0u).xxxx).x >> 2u) + 0u], g_gpuDecalsGeneralBuffer[asuint(r2.wwww).x].words[(asuint((0u).xxxx).x >> 2u) + 0u], g_gpuDecalsGeneralBuffer[asuint(r2.wwww).x].words[(asuint((0u).xxxx).x >> 2u) + 0u], g_gpuDecalsGeneralBuffer[asuint(r2.wwww).x].words[(asuint((0u).xxxx).x >> 2u) + 0u])))).z;
        if (asuint((r3.zzzz).x) == 0u) {
            r3.z = (asint((r1.wwww + (32u).xxxx))).z;
            r1.w = r3.zzzz.w;
            continue;
        }
        r8.xyz = asuint((asfloat(uint4(g_gpuDecalsTransformBuffer[asuint(r2.wwww).x].words[(asuint((0u).xxxx).x >> 2u) + 0u], g_gpuDecalsTransformBuffer[asuint(r2.wwww).x].words[(asuint((0u).xxxx).x >> 2u) + 1u], g_gpuDecalsTransformBuffer[asuint(r2.wwww).x].words[(asuint((0u).xxxx).x >> 2u) + 2u], g_gpuDecalsTransformBuffer[asuint(r2.wwww).x].words[(asuint((0u).xxxx).x >> 2u) + 0u])))).xyz;
        r9.xyzw = asuint((asfloat(uint4(g_gpuDecalsTransformBuffer[asuint(r2.wwww).x].words[(asuint((16u).xxxx).x >> 2u) + 0u], g_gpuDecalsTransformBuffer[asuint(r2.wwww).x].words[(asuint((16u).xxxx).x >> 2u) + 1u], g_gpuDecalsTransformBuffer[asuint(r2.wwww).x].words[(asuint((16u).xxxx).x >> 2u) + 2u], g_gpuDecalsTransformBuffer[asuint(r2.wwww).x].words[(asuint((16u).xxxx).x >> 2u) + 3u])))).xyzw;
        r10.xyz = asuint((asfloat(uint4(g_gpuDecalsTransformBuffer[asuint(r2.wwww).x].words[(asuint((32u).xxxx).x >> 2u) + 0u], g_gpuDecalsTransformBuffer[asuint(r2.wwww).x].words[(asuint((32u).xxxx).x >> 2u) + 1u], g_gpuDecalsTransformBuffer[asuint(r2.wwww).x].words[(asuint((32u).xxxx).x >> 2u) + 2u], g_gpuDecalsTransformBuffer[asuint(r2.wwww).x].words[(asuint((32u).xxxx).x >> 2u) + 0u])))).xyz;
        precise float4 fxo_tmp_precise_s22 = (asfloat(r9.xwyx) * asfloat(r9.xxyx));
        uint4 fxo_tmp_ssa_s23 = asuint((fxo_tmp_precise_s22));
        r11.xyz = fxo_tmp_ssa_s23.xyz;
        precise float4 fxo_tmp_precise_s24 = (asfloat(r9.wwwz) * asfloat(r9.yyyx));
        uint4 fxo_tmp_ssa_s25 = asuint((fxo_tmp_precise_s24));
        r3.zw = fxo_tmp_ssa_s25.zw;
        precise float4 fxo_tmp_precise_s26 = (asfloat(r9.wwww) * asfloat(r9.zzzz));
        uint4 fxo_tmp_ssa_s27 = asuint((fxo_tmp_precise_s26));
        r4.w = fxo_tmp_ssa_s27.w;
        precise float4 fxo_tmp_precise_s28 = mad(asfloat(r9.xxxx), asfloat(r9.zzzz), (-asfloat(r3.zzzz)));
        uint4 fxo_tmp_ssa_s29 = asuint((fxo_tmp_precise_s28));
        r8.w = fxo_tmp_ssa_s29.w;
        precise float4 fxo_precise_293 = (asfloat(r8.wwww) + asfloat(r8.wwww));
        uint4 fxo_ssa_293_0 = asuint((fxo_precise_293));
        r12.x = fxo_ssa_293_0.x;
        precise float4 fxo_tmp_precise_s32 = mad(asfloat(r9.yzzy), asfloat(r9.zzzz), asfloat(r11.yxzy));
        uint4 fxo_tmp_ssa_s33 = asuint((fxo_tmp_precise_s32));
        r13.xyz = fxo_tmp_ssa_s33.xyz;
        precise float4 fxo_tmp_precise_s34 = (asfloat(r11.zzzz) + asfloat(r11.xxxx));
        uint4 fxo_tmp_ssa_s35 = asuint((fxo_tmp_precise_s34));
        r8.w = fxo_tmp_ssa_s35.w;
        precise float4 fxo_tmp_precise_s36 = mad((-asfloat(r8.wwww)), (2.0f).xxxx, (1.0f).xxxx);
        uint4 fxo_tmp_ssa_s37 = asuint((fxo_tmp_precise_s36));
        r12.z = fxo_tmp_ssa_s37.z;
        precise float4 fxo_tmp_precise_s38 = mad(asfloat(r9.xxxx), asfloat(r9.yyyy), asfloat(r4.wwww));
        uint4 fxo_tmp_ssa_s39 = asuint((fxo_tmp_precise_s38));
        r8.w = fxo_tmp_ssa_s39.w;
        precise float4 fxo_precise_335 = (asfloat(r8.wwww) + asfloat(r8.wwww));
        uint4 fxo_ssa_335_0 = asuint((fxo_precise_335));
        r14.x = fxo_ssa_335_0.x;
        precise float4 fxo_tmp_precise_s40 = (asfloat(r13.xxxx) + asfloat(r13.xxxx));
        uint4 fxo_tmp_ssa_s41 = asuint((fxo_tmp_precise_s40));
        r12.y = fxo_tmp_ssa_s41.y;
        precise float4 fxo_tmp_precise_s42 = mad(asfloat(r9.yyyy), asfloat(r9.zzzz), (-asfloat(r11.yyyy)));
        uint4 fxo_tmp_ssa_s43 = asuint((fxo_tmp_precise_s42));
        r8.w = fxo_tmp_ssa_s43.w;
        precise float4 fxo_precise_359 = (asfloat(r8.wwww) + asfloat(r8.wwww));
        uint4 fxo_ssa_359_0 = asuint((fxo_precise_359));
        r14.z = fxo_ssa_359_0.z;
        precise float4 fxo_tmp_precise_s44 = mad((-asfloat(r13.yzyy)), float4(2.0f, 2.0f, 0.0f, 0.0f), float4(1.0f, 1.0f, 0.0f, 0.0f));
        uint4 fxo_tmp_ssa_s45 = asuint((fxo_tmp_precise_s44));
        r11.xy = fxo_tmp_ssa_s45.xy;
        precise float4 fxo_tmp_precise_s46 = mad(asfloat(r9.xxxx), asfloat(r9.yyyy), (-asfloat(r4.wwww)));
        uint4 fxo_tmp_ssa_s47 = asuint((fxo_tmp_precise_s46));
        r4.w = fxo_tmp_ssa_s47.w;
        precise float4 fxo_tmp_precise_s48 = (asfloat(r4.wwww) + asfloat(r4.wwww));
        uint4 fxo_tmp_ssa_s49 = asuint((fxo_tmp_precise_s48));
        r11.z = fxo_tmp_ssa_s49.z;
        precise float4 fxo_tmp_precise_s50 = (asfloat(r3.zzzz) + asfloat(r3.wwww));
        uint4 fxo_tmp_ssa_s51 = asuint((fxo_tmp_precise_s50));
        r3.z = fxo_tmp_ssa_s51.z;
        precise float4 fxo_tmp_precise_s52 = (asfloat(r3.zzzz) + asfloat(r3.zzzz));
        uint4 fxo_tmp_ssa_s53 = asuint((fxo_tmp_precise_s52));
        r11.w = fxo_tmp_ssa_s53.w;
        precise float4 fxo_tmp_precise_s54 = (asfloat(r10.xyzx) * float4(0.5f, 0.5f, 0.5f, 0.0f));
        uint4 fxo_tmp_ssa_s55 = asuint((fxo_tmp_precise_s54));
        r9.xyz = fxo_tmp_ssa_s55.xyz;
        precise float4 fxo_tmp_precise_s56 = (asfloat(r9.xxxx) * asfloat(r11.yzwy));
        uint4 fxo_tmp_ssa_s57 = asuint((fxo_tmp_precise_s56));
        r10.xyz = fxo_tmp_ssa_s57.xyz;
        r14.y = r11.xxxx.y;
        precise float4 fxo_tmp_precise_s58 = (asfloat(r9.yyyy) * asfloat(r14.xyzx));
        uint4 fxo_tmp_ssa_s59 = asuint((fxo_tmp_precise_s58));
        r13.xyz = fxo_tmp_ssa_s59.xyz;
        precise float4 fxo_tmp_precise_s60 = (asfloat(r9.zzzz) * asfloat(r12.xyzx));
        uint4 fxo_tmp_ssa_s61 = asuint((fxo_tmp_precise_s60));
        r15.xyz = fxo_tmp_ssa_s61.xyz;
        precise float4 fxo_tmp_precise_s62 = (asfloat(r0.xzwx) + (-asfloat(r8.xyzx)));
        uint4 fxo_tmp_ssa_s63 = asuint((fxo_tmp_precise_s62));
        r16.xyz = fxo_tmp_ssa_s63.xyz;
        r3.z = asuint((dot(asfloat(r16.xyzx).xyz, asfloat(r11.yzwy).xyz).xxxx)).z;
        r3.z = asuint((max((-asfloat(r9.xxxx)), asfloat(r3.zzzz)))).z;
        r3.w = asuint((dot(asfloat(r16.xyzx).xyz, asfloat(r14.xyzx).xyz).xxxx)).w;
        r3.w = asuint((max((-asfloat(r9.yyyy)), asfloat(r3.wwww)))).w;
        r3.zw = asuint((min(asfloat(r9.xxxy), asfloat(r3.zzzw)))).zw;
        r4.w = asuint((dot(asfloat(r16.xyzx).xyz, asfloat(r12.xyzx).xyz).xxxx)).w;
        r4.w = asuint((max((-asfloat(r9.zzzz)), asfloat(r4.wwww)))).w;
        r4.w = asuint((min(asfloat(r9.zzzz), asfloat(r4.wwww)))).w;
        precise float4 fxo_tmp_precise_s64 = mad(asfloat(r3.zzzz), asfloat(r11.yzwy), asfloat(r8.xyzx));
        uint4 fxo_tmp_ssa_s65 = asuint((fxo_tmp_precise_s64));
        r16.xyz = fxo_tmp_ssa_s65.xyz;
        precise float4 fxo_tmp_precise_s66 = mad(asfloat(r3.wwww), asfloat(r14.xyzx), asfloat(r16.xyzx));
        uint4 fxo_tmp_ssa_s67 = asuint((fxo_tmp_precise_s66));
        r16.xyz = fxo_tmp_ssa_s67.xyz;
        precise float4 fxo_tmp_precise_s68 = mad(asfloat(r4.wwww), asfloat(r12.xyzx), asfloat(r16.xyzx));
        uint4 fxo_tmp_ssa_s69 = asuint((fxo_tmp_precise_s68));
        r16.xyz = fxo_tmp_ssa_s69.xyz;
        precise float4 fxo_tmp_precise_s70 = (asfloat(r16.xyzx) + (-float4(g_cameraPos.x, g_cameraPos.y, g_cameraPos.z, g_cameraPos.w).xyzx));
        uint4 fxo_tmp_ssa_s71 = asuint((fxo_tmp_precise_s70));
        r16.xyz = fxo_tmp_ssa_s71.xyz;
        r3.z = asuint((dot(asfloat(r16.xyzx).xyz, asfloat(r16.xyzx).xyz).xxxx)).z;
        r3.z = asuint((sqrt(asfloat(r3.zzzz)))).z;
        precise float4 fxo_tmp_precise_s72 = (asfloat(r1.xxxx) * asfloat(r3.zzzz));
        uint4 fxo_tmp_ssa_s73 = asuint((fxo_tmp_precise_s72));
        r3.z = fxo_tmp_ssa_s73.z;
        r5.x = asuint((min(asfloat(r3.zzzz), (1e+05f).xxxx))).x;
        precise float4 fxo_tmp_precise_s74 = mad((-asfloat(r11.yzwy)), asfloat(r9.xxxx), asfloat(r8.xyzx));
        uint4 fxo_tmp_ssa_s75 = asuint((fxo_tmp_precise_s74));
        r16.xyz = fxo_tmp_ssa_s75.xyz;
        precise float4 fxo_tmp_precise_s76 = mad((-asfloat(r14.xyzx)), asfloat(r9.yyyy), asfloat(r16.xyzx));
        uint4 fxo_tmp_ssa_s77 = asuint((fxo_tmp_precise_s76));
        r17.xyz = fxo_tmp_ssa_s77.xyz;
        precise float4 fxo_tmp_precise_s78 = mad((-asfloat(r12.xyzx)), asfloat(r9.zzzz), asfloat(r17.xyzx));
        uint4 fxo_tmp_ssa_s79 = asuint((fxo_tmp_precise_s78));
        r18.xyz = fxo_tmp_ssa_s79.xyz;
        precise float4 fxo_tmp_precise_s80 = ((-asfloat(r0.xzwx)) + asfloat(r18.xyzx));
        uint4 fxo_tmp_ssa_s81 = asuint((fxo_tmp_precise_s80));
        r19.xyz = fxo_tmp_ssa_s81.xyz;
        r3.z = asuint((dot(float4(g_cameraDir.x, g_cameraDir.y, g_cameraDir.z, 0.0f).xyzx.xyz, asfloat(r19.xyzx).xyz).xxxx)).z;
        r3.z = asuint((asfloat((((0.0f).xxxx < asfloat(r3.zzzz))) ? 0xffffffffu : 0u))).z;
        precise float4 fxo_tmp_precise_s82 = (asfloat(r18.yyyy) * float4(g_jitteredViewProjMat[1][0], g_jitteredViewProjMat[1][1], g_jitteredViewProjMat[1][2], g_jitteredViewProjMat[1][3]).xywx);
        uint4 fxo_tmp_ssa_s83 = asuint((fxo_tmp_precise_s82));
        r19.xyz = fxo_tmp_ssa_s83.xyz;
        precise float4 fxo_tmp_precise_s84 = mad(asfloat(r18.xxxx), float4(g_jitteredViewProjMat[0][0], g_jitteredViewProjMat[0][1], g_jitteredViewProjMat[0][2], g_jitteredViewProjMat[0][3]).xywx, asfloat(r19.xyzx));
        uint4 fxo_tmp_ssa_s85 = asuint((fxo_tmp_precise_s84));
        r19.xyz = fxo_tmp_ssa_s85.xyz;
        precise float4 fxo_tmp_precise_s86 = mad(asfloat(r18.zzzz), float4(g_jitteredViewProjMat[2][0], g_jitteredViewProjMat[2][1], g_jitteredViewProjMat[2][2], g_jitteredViewProjMat[2][3]).xywx, asfloat(r19.xyzx));
        uint4 fxo_tmp_ssa_s87 = asuint((fxo_tmp_precise_s86));
        r19.xyz = fxo_tmp_ssa_s87.xyz;
        precise float4 fxo_tmp_precise_s88 = (asfloat(r19.xyzx) + float4(g_jitteredViewProjMat[3][0], g_jitteredViewProjMat[3][1], g_jitteredViewProjMat[3][2], g_jitteredViewProjMat[3][3]).xywx);
        uint4 fxo_tmp_ssa_s89 = asuint((fxo_tmp_precise_s88));
        r19.xyz = fxo_tmp_ssa_s89.xyz;
        precise float4 fxo_tmp_precise_s90 = (asfloat(r19.xyxx) / asfloat(r19.zzzz));
        uint4 fxo_tmp_ssa_s91 = asuint((fxo_tmp_precise_s90));
        r19.xy = fxo_tmp_ssa_s91.xy;
        precise float4 fxo_tmp_precise_s92 = mad(asfloat(r19.xyxx), float4(0.5f, -0.5f, 0.0f, 0.0f), float4(0.5f, 0.5f, 0.0f, 0.0f));
        uint4 fxo_tmp_ssa_s93 = asuint((fxo_tmp_precise_s92));
        r19.xy = fxo_tmp_ssa_s93.xy;
        precise float4 fxo_tmp_precise_s94 = (asfloat(r18.xyzx) + (-float4(g_cameraPos.x, g_cameraPos.y, g_cameraPos.z, g_cameraPos.w).xyzx));
        uint4 fxo_tmp_ssa_s95 = asuint((fxo_tmp_precise_s94));
        r18.xyz = fxo_tmp_ssa_s95.xyz;
        r3.w = asuint((dot(asfloat(r18.xyzx).xyz, asfloat(r18.xyzx).xyz).xxxx)).w;
        r3.w = asuint((sqrt(asfloat(r3.wwww)))).w;
        precise float4 fxo_precise_710 = (asfloat(r1.xxxx) * asfloat(r3.wwww));
        uint4 fxo_ssa_710_0 = asuint((fxo_precise_710));
        r19.z = fxo_ssa_710_0.z;
        r18.xyz = asuint((min(asfloat(r5.yyxy), asfloat(r19.xyzx)))).xyz;
        r6.xyz = asuint((max(asfloat(r19.xyzx), float4(-1e+05f, -1e+05f, -1e+05f, 0.0f)))).xyz;
        r18.w = r6.xxxx.w;
        r18.xyzw = asuint((asuint(asfloat(r3.zzzz)) != 0u ? asfloat(r18) : asfloat(r5.zzxw))).xyzw;
        r19.xyz = asuint((asuint(asfloat(r3.zzzz)) != 0u ? asfloat(r6.yzwy) : float4(-1e+05f, -1e+05f, 0.0f, 0.0f))).xyz;
        precise float4 fxo_tmp_precise_s98 = mad(asfloat(r11.yzwy), asfloat(r9.xxxx), asfloat(r8.xyzx));
        uint4 fxo_tmp_ssa_s99 = asuint((fxo_tmp_precise_s98));
        r6.xyz = fxo_tmp_ssa_s99.xyz;
        precise float4 fxo_tmp_precise_s100 = mad((-asfloat(r14.xyzx)), asfloat(r9.yyyy), asfloat(r6.xyzx));
        uint4 fxo_tmp_ssa_s101 = asuint((fxo_tmp_precise_s100));
        r11.xyz = fxo_tmp_ssa_s101.xyz;
        precise float4 fxo_tmp_precise_s102 = mad((-asfloat(r12.xyzx)), asfloat(r9.zzzz), asfloat(r11.xyzx));
        uint4 fxo_tmp_ssa_s103 = asuint((fxo_tmp_precise_s102));
        r20.xyz = fxo_tmp_ssa_s103.xyz;
        precise float4 fxo_precise_789 = ((-asfloat(r0.xzwx)) + asfloat(r20.xyzx));
        uint4 fxo_ssa_789_0 = asuint((fxo_precise_789));
        r21.xyz = fxo_ssa_789_0.xyz;
        r3.w = asuint((dot(float4(g_cameraDir.x, g_cameraDir.y, g_cameraDir.z, 0.0f).xyzx.xyz, asfloat(r21.xyzx).xyz).xxxx)).w;
        r3.w = asuint((asfloat((((0.0f).xxxx < asfloat(r3.wwww))) ? 0xffffffffu : 0u))).w;
        precise float4 fxo_precise_812 = (asfloat(r20.yyyy) * float4(g_jitteredViewProjMat[1][0], g_jitteredViewProjMat[1][1], g_jitteredViewProjMat[1][2], g_jitteredViewProjMat[1][3]).xywx);
        uint4 fxo_ssa_812_0 = asuint((fxo_precise_812));
        r21.xyz = fxo_ssa_812_0.xyz;
        precise float4 fxo_precise_820 = mad(asfloat(r20.xxxx), float4(g_jitteredViewProjMat[0][0], g_jitteredViewProjMat[0][1], g_jitteredViewProjMat[0][2], g_jitteredViewProjMat[0][3]).xywx, asfloat(r21.xyzx));
        uint4 fxo_ssa_820_0 = asuint((fxo_precise_820));
        r21.xyz = fxo_ssa_820_0.xyz;
        precise float4 fxo_precise_830 = mad(asfloat(r20.zzzz), float4(g_jitteredViewProjMat[2][0], g_jitteredViewProjMat[2][1], g_jitteredViewProjMat[2][2], g_jitteredViewProjMat[2][3]).xywx, asfloat(r21.xyzx));
        uint4 fxo_ssa_830_0 = asuint((fxo_precise_830));
        r21.xyz = fxo_ssa_830_0.xyz;
        precise float4 fxo_precise_840 = (asfloat(r21.xyzx) + float4(g_jitteredViewProjMat[3][0], g_jitteredViewProjMat[3][1], g_jitteredViewProjMat[3][2], g_jitteredViewProjMat[3][3]).xywx);
        uint4 fxo_ssa_840_0 = asuint((fxo_precise_840));
        r21.xyz = fxo_ssa_840_0.xyz;
        precise float4 fxo_precise_848 = (asfloat(r21.xxxy) / asfloat(r21.zzzz));
        uint4 fxo_ssa_848_0 = asuint((fxo_precise_848));
        r9.xw = fxo_ssa_848_0.xw;
        precise float4 fxo_precise_855 = mad(asfloat(r9.xwxx), float4(0.5f, -0.5f, 0.0f, 0.0f), float4(0.5f, 0.5f, 0.0f, 0.0f));
        uint4 fxo_ssa_855_0 = asuint((fxo_precise_855));
        r21.xy = fxo_ssa_855_0.xy;
        precise float4 fxo_precise_870 = (asfloat(r20.xyzx) + (-float4(g_cameraPos.x, g_cameraPos.y, g_cameraPos.z, g_cameraPos.w).xyzx));
        uint4 fxo_ssa_870_0 = asuint((fxo_precise_870));
        r20.xyz = fxo_ssa_870_0.xyz;
        r4.w = asuint((dot(asfloat(r20.xyzx).xyz, asfloat(r20.xyzx).xyz).xxxx)).w;
        r4.w = asuint((sqrt(asfloat(r4.wwww)))).w;
        precise float4 fxo_tmp_precise_s120 = (asfloat(r1.xxxx) * asfloat(r4.wwww));
        uint4 fxo_tmp_ssa_s121 = asuint((fxo_tmp_precise_s120));
        r21.z = fxo_tmp_ssa_s121.z;
        r20.xyz = asuint((min(asfloat(r18.xyzx), asfloat(r21.xyzx)))).xyz;
        r19.w = r18.wwww.w;
        r21.xyz = asuint((max(asfloat(r19.wxyw), asfloat(r21.xyzx)))).xyz;
        r21.w = asuint((asuint(asfloat(r3.zzzz)) != 0u ? (asfloat(3u)).xxxx : (asfloat(2u)).xxxx)).w;
        r20.w = r21.xxxx.w;
        r18.xyzw = asuint((asuint(asfloat(r3.wwww)) != 0u ? asfloat(r20) : asfloat(r18))).xyzw;
        r19.xyz = asuint((asuint(asfloat(r3.wwww)) != 0u ? asfloat(r21.yzwy) : asfloat(r19.xyzx))).xyz;
        precise float4 fxo_tmp_precise_s122 = mad(asfloat(r14.xyzx), asfloat(r9.yyyy), asfloat(r16.xyzx));
        uint4 fxo_tmp_ssa_s123 = asuint((fxo_tmp_precise_s122));
        r16.xyz = fxo_tmp_ssa_s123.xyz;
        precise float4 fxo_tmp_precise_s124 = mad((-asfloat(r12.xyzx)), asfloat(r9.zzzz), asfloat(r16.xyzx));
        uint4 fxo_tmp_ssa_s125 = asuint((fxo_tmp_precise_s124));
        r20.xyz = fxo_tmp_ssa_s125.xyz;
        precise float4 fxo_precise_968 = ((-asfloat(r0.xzwx)) + asfloat(r20.xyzx));
        uint4 fxo_ssa_968_0 = asuint((fxo_precise_968));
        r21.xyz = fxo_ssa_968_0.xyz;
        r3.z = asuint((dot(float4(g_cameraDir.x, g_cameraDir.y, g_cameraDir.z, 0.0f).xyzx.xyz, asfloat(r21.xyzx).xyz).xxxx)).z;
        r3.z = asuint((asfloat((((0.0f).xxxx < asfloat(r3.zzzz))) ? 0xffffffffu : 0u))).z;
        precise float4 fxo_precise_991 = (asfloat(r20.yyyy) * float4(g_jitteredViewProjMat[1][0], g_jitteredViewProjMat[1][1], g_jitteredViewProjMat[1][2], g_jitteredViewProjMat[1][3]).xywx);
        uint4 fxo_ssa_991_0 = asuint((fxo_precise_991));
        r21.xyz = fxo_ssa_991_0.xyz;
        precise float4 fxo_precise_999 = mad(asfloat(r20.xxxx), float4(g_jitteredViewProjMat[0][0], g_jitteredViewProjMat[0][1], g_jitteredViewProjMat[0][2], g_jitteredViewProjMat[0][3]).xywx, asfloat(r21.xyzx));
        uint4 fxo_ssa_999_0 = asuint((fxo_precise_999));
        r21.xyz = fxo_ssa_999_0.xyz;
        precise float4 fxo_precise_1009 = mad(asfloat(r20.zzzz), float4(g_jitteredViewProjMat[2][0], g_jitteredViewProjMat[2][1], g_jitteredViewProjMat[2][2], g_jitteredViewProjMat[2][3]).xywx, asfloat(r21.xyzx));
        uint4 fxo_ssa_1009_0 = asuint((fxo_precise_1009));
        r21.xyz = fxo_ssa_1009_0.xyz;
        precise float4 fxo_precise_1019 = (asfloat(r21.xyzx) + float4(g_jitteredViewProjMat[3][0], g_jitteredViewProjMat[3][1], g_jitteredViewProjMat[3][2], g_jitteredViewProjMat[3][3]).xywx);
        uint4 fxo_ssa_1019_0 = asuint((fxo_precise_1019));
        r21.xyz = fxo_ssa_1019_0.xyz;
        precise float4 fxo_precise_1027 = (asfloat(r21.xxxy) / asfloat(r21.zzzz));
        uint4 fxo_ssa_1027_0 = asuint((fxo_precise_1027));
        r9.xw = fxo_ssa_1027_0.xw;
        precise float4 fxo_precise_1034 = mad(asfloat(r9.xwxx), float4(0.5f, -0.5f, 0.0f, 0.0f), float4(0.5f, 0.5f, 0.0f, 0.0f));
        uint4 fxo_ssa_1034_0 = asuint((fxo_precise_1034));
        r21.xy = fxo_ssa_1034_0.xy;
        precise float4 fxo_precise_1049 = (asfloat(r20.xyzx) + (-float4(g_cameraPos.x, g_cameraPos.y, g_cameraPos.z, g_cameraPos.w).xyzx));
        uint4 fxo_ssa_1049_0 = asuint((fxo_precise_1049));
        r20.xyz = fxo_ssa_1049_0.xyz;
        r3.w = asuint((dot(asfloat(r20.xyzx).xyz, asfloat(r20.xyzx).xyz).xxxx)).w;
        r3.w = asuint((sqrt(asfloat(r3.wwww)))).w;
        precise float4 fxo_precise_1070 = (asfloat(r1.xxxx) * asfloat(r3.wwww));
        uint4 fxo_ssa_1070_0 = asuint((fxo_precise_1070));
        r21.z = fxo_ssa_1070_0.z;
        r20.xyz = asuint((min(asfloat(r18.xyzx), asfloat(r21.xyzx)))).xyz;
        r19.w = r18.wwww.w;
        r21.xyz = asuint((max(asfloat(r19.wxyw), asfloat(r21.xyzx)))).xyz;
        r21.w = (asint((r19.zzzz + (4u).xxxx))).w;
        r20.w = r21.xxxx.w;
        r18.xyzw = asuint((asuint(asfloat(r3.zzzz)) != 0u ? asfloat(r20) : asfloat(r18))).xyzw;
        r19.xyz = asuint((asuint(asfloat(r3.zzzz)) != 0u ? asfloat(r21.yzwy) : asfloat(r19.xyzx))).xyz;
        precise float4 fxo_tmp_precise_s126 = mad(asfloat(r14.xyzx), asfloat(r9.yyyy), asfloat(r6.xyzx));
        uint4 fxo_tmp_ssa_s127 = asuint((fxo_tmp_precise_s126));
        r6.xyz = fxo_tmp_ssa_s127.xyz;
        precise float4 fxo_tmp_precise_s128 = mad((-asfloat(r12.xyxz)), asfloat(r9.zzzz), asfloat(r6.xyxz));
        uint4 fxo_tmp_ssa_s129 = asuint((fxo_tmp_precise_s128));
        r9.xyw = fxo_tmp_ssa_s129.xyw;
        precise float4 fxo_precise_1145 = ((-asfloat(r0.xzwx)) + asfloat(r9.xywx));
        uint4 fxo_ssa_1145_0 = asuint((fxo_precise_1145));
        r14.xyz = fxo_ssa_1145_0.xyz;
        r3.z = asuint((dot(float4(g_cameraDir.x, g_cameraDir.y, g_cameraDir.z, 0.0f).xyzx.xyz, asfloat(r14.xyzx).xyz).xxxx)).z;
        r3.z = asuint((asfloat((((0.0f).xxxx < asfloat(r3.zzzz))) ? 0xffffffffu : 0u))).z;
        precise float4 fxo_precise_1168 = (asfloat(r9.yyyy) * float4(g_jitteredViewProjMat[1][0], g_jitteredViewProjMat[1][1], g_jitteredViewProjMat[1][2], g_jitteredViewProjMat[1][3]).xywx);
        uint4 fxo_ssa_1168_0 = asuint((fxo_precise_1168));
        r14.xyz = fxo_ssa_1168_0.xyz;
        precise float4 fxo_precise_1176 = mad(asfloat(r9.xxxx), float4(g_jitteredViewProjMat[0][0], g_jitteredViewProjMat[0][1], g_jitteredViewProjMat[0][2], g_jitteredViewProjMat[0][3]).xywx, asfloat(r14.xyzx));
        uint4 fxo_ssa_1176_0 = asuint((fxo_precise_1176));
        r14.xyz = fxo_ssa_1176_0.xyz;
        precise float4 fxo_precise_1186 = mad(asfloat(r9.wwww), float4(g_jitteredViewProjMat[2][0], g_jitteredViewProjMat[2][1], g_jitteredViewProjMat[2][2], g_jitteredViewProjMat[2][3]).xywx, asfloat(r14.xyzx));
        uint4 fxo_ssa_1186_0 = asuint((fxo_precise_1186));
        r14.xyz = fxo_ssa_1186_0.xyz;
        precise float4 fxo_precise_1196 = (asfloat(r14.xyzx) + float4(g_jitteredViewProjMat[3][0], g_jitteredViewProjMat[3][1], g_jitteredViewProjMat[3][2], g_jitteredViewProjMat[3][3]).xywx);
        uint4 fxo_ssa_1196_0 = asuint((fxo_precise_1196));
        r14.xyz = fxo_ssa_1196_0.xyz;
        precise float4 fxo_precise_1204 = (asfloat(r14.xyxx) / asfloat(r14.zzzz));
        uint4 fxo_ssa_1204_0 = asuint((fxo_precise_1204));
        r14.xy = fxo_ssa_1204_0.xy;
        precise float4 fxo_precise_1211 = mad(asfloat(r14.xyxx), float4(0.5f, -0.5f, 0.0f, 0.0f), float4(0.5f, 0.5f, 0.0f, 0.0f));
        uint4 fxo_ssa_1211_0 = asuint((fxo_precise_1211));
        r14.xy = fxo_ssa_1211_0.xy;
        precise float4 fxo_precise_1226 = (asfloat(r9.xyxw) + (-float4(g_cameraPos.x, g_cameraPos.y, g_cameraPos.z, g_cameraPos.w).xyxz));
        uint4 fxo_ssa_1226_0 = asuint((fxo_precise_1226));
        r9.xyw = fxo_ssa_1226_0.xyw;
        r3.w = asuint((dot(asfloat(r9.xywx).xyz, asfloat(r9.xywx).xyz).xxxx)).w;
        r3.w = asuint((sqrt(asfloat(r3.wwww)))).w;
        precise float4 fxo_precise_1247 = (asfloat(r1.xxxx) * asfloat(r3.wwww));
        uint4 fxo_ssa_1247_0 = asuint((fxo_precise_1247));
        r14.z = fxo_ssa_1247_0.z;
        r20.xyz = asuint((min(asfloat(r14.xyzx), asfloat(r18.xyzx)))).xyz;
        r19.w = r18.wwww.w;
        r14.xyz = asuint((max(asfloat(r14.xyzx), asfloat(r19.wxyw)))).xyz;
        r14.w = (asint((r19.zzzz + (8u).xxxx))).w;
        r20.w = r14.xxxx.w;
        r18.xyzw = asuint((asuint(asfloat(r3.zzzz)) != 0u ? asfloat(r20) : asfloat(r18))).xyzw;
        r14.xyz = asuint((asuint(asfloat(r3.zzzz)) != 0u ? asfloat(r14.yzwy) : asfloat(r19.xyzx))).xyz;
        precise float4 fxo_tmp_precise_s146 = mad(asfloat(r12.xyxz), asfloat(r9.zzzz), asfloat(r17.xyxz));
        uint4 fxo_tmp_ssa_s147 = asuint((fxo_tmp_precise_s146));
        r9.xyw = fxo_tmp_ssa_s147.xyw;
        precise float4 fxo_precise_1312 = ((-asfloat(r0.xzwx)) + asfloat(r9.xywx));
        uint4 fxo_ssa_1312_0 = asuint((fxo_precise_1312));
        r17.xyz = fxo_ssa_1312_0.xyz;
        r3.z = asuint((dot(float4(g_cameraDir.x, g_cameraDir.y, g_cameraDir.z, 0.0f).xyzx.xyz, asfloat(r17.xyzx).xyz).xxxx)).z;
        r3.z = asuint((asfloat((((0.0f).xxxx < asfloat(r3.zzzz))) ? 0xffffffffu : 0u))).z;
        precise float4 fxo_precise_1335 = (asfloat(r9.yyyy) * float4(g_jitteredViewProjMat[1][0], g_jitteredViewProjMat[1][1], g_jitteredViewProjMat[1][2], g_jitteredViewProjMat[1][3]).xywx);
        uint4 fxo_ssa_1335_0 = asuint((fxo_precise_1335));
        r17.xyz = fxo_ssa_1335_0.xyz;
        precise float4 fxo_tmp_precise_s148 = mad(asfloat(r9.xxxx), float4(g_jitteredViewProjMat[0][0], g_jitteredViewProjMat[0][1], g_jitteredViewProjMat[0][2], g_jitteredViewProjMat[0][3]).xywx, asfloat(r17.xyzx));
        uint4 fxo_tmp_ssa_s149 = asuint((fxo_tmp_precise_s148));
        r17.xyz = fxo_tmp_ssa_s149.xyz;
        precise float4 fxo_tmp_precise_s150 = mad(asfloat(r9.wwww), float4(g_jitteredViewProjMat[2][0], g_jitteredViewProjMat[2][1], g_jitteredViewProjMat[2][2], g_jitteredViewProjMat[2][3]).xywx, asfloat(r17.xyzx));
        uint4 fxo_tmp_ssa_s151 = asuint((fxo_tmp_precise_s150));
        r17.xyz = fxo_tmp_ssa_s151.xyz;
        precise float4 fxo_tmp_precise_s152 = (asfloat(r17.xyzx) + float4(g_jitteredViewProjMat[3][0], g_jitteredViewProjMat[3][1], g_jitteredViewProjMat[3][2], g_jitteredViewProjMat[3][3]).xywx);
        uint4 fxo_tmp_ssa_s153 = asuint((fxo_tmp_precise_s152));
        r17.xyz = fxo_tmp_ssa_s153.xyz;
        precise float4 fxo_tmp_precise_s154 = (asfloat(r17.xyxx) / asfloat(r17.zzzz));
        uint4 fxo_tmp_ssa_s155 = asuint((fxo_tmp_precise_s154));
        r17.xy = fxo_tmp_ssa_s155.xy;
        precise float4 fxo_tmp_precise_s156 = mad(asfloat(r17.xyxx), float4(0.5f, -0.5f, 0.0f, 0.0f), float4(0.5f, 0.5f, 0.0f, 0.0f));
        uint4 fxo_tmp_ssa_s157 = asuint((fxo_tmp_precise_s156));
        r17.xy = fxo_tmp_ssa_s157.xy;
        precise float4 fxo_precise_1393 = (asfloat(r9.xyxw) + (-float4(g_cameraPos.x, g_cameraPos.y, g_cameraPos.z, g_cameraPos.w).xyxz));
        uint4 fxo_ssa_1393_0 = asuint((fxo_precise_1393));
        r9.xyw = fxo_ssa_1393_0.xyw;
        r3.w = asuint((dot(asfloat(r9.xywx).xyz, asfloat(r9.xywx).xyz).xxxx)).w;
        r3.w = asuint((sqrt(asfloat(r3.wwww)))).w;
        precise float4 fxo_precise_1414 = (asfloat(r1.xxxx) * asfloat(r3.wwww));
        uint4 fxo_ssa_1414_0 = asuint((fxo_precise_1414));
        r17.z = fxo_ssa_1414_0.z;
        r19.xyz = asuint((min(asfloat(r17.xyzx), asfloat(r18.xyzx)))).xyz;
        r14.w = r18.wwww.w;
        r17.xyz = asuint((max(asfloat(r14.wxyw), asfloat(r17.xyzx)))).xyz;
        r17.w = (asint((r14.zzzz + (16u).xxxx))).w;
        r19.w = r17.xxxx.w;
        r18.xyzw = asuint((asuint(asfloat(r3.zzzz)) != 0u ? asfloat(r19) : asfloat(r18))).xyzw;
        r14.xyz = asuint((asuint(asfloat(r3.zzzz)) != 0u ? asfloat(r17.yzwy) : asfloat(r14.xyzx))).xyz;
        precise float4 fxo_tmp_precise_s158 = mad(asfloat(r12.xyxz), asfloat(r9.zzzz), asfloat(r11.xyxz));
        uint4 fxo_tmp_ssa_s159 = asuint((fxo_tmp_precise_s158));
        r9.xyw = fxo_tmp_ssa_s159.xyw;
        precise float4 fxo_precise_1479 = ((-asfloat(r0.xzwx)) + asfloat(r9.xywx));
        uint4 fxo_ssa_1479_0 = asuint((fxo_precise_1479));
        r11.xyz = fxo_ssa_1479_0.xyz;
        r3.z = asuint((dot(float4(g_cameraDir.x, g_cameraDir.y, g_cameraDir.z, 0.0f).xyzx.xyz, asfloat(r11.xyzx).xyz).xxxx)).z;
        r3.z = asuint((asfloat((((0.0f).xxxx < asfloat(r3.zzzz))) ? 0xffffffffu : 0u))).z;
        precise float4 fxo_precise_1502 = (asfloat(r9.yyyy) * float4(g_jitteredViewProjMat[1][0], g_jitteredViewProjMat[1][1], g_jitteredViewProjMat[1][2], g_jitteredViewProjMat[1][3]).xywx);
        uint4 fxo_ssa_1502_0 = asuint((fxo_precise_1502));
        r11.xyz = fxo_ssa_1502_0.xyz;
        precise float4 fxo_tmp_precise_s160 = mad(asfloat(r9.xxxx), float4(g_jitteredViewProjMat[0][0], g_jitteredViewProjMat[0][1], g_jitteredViewProjMat[0][2], g_jitteredViewProjMat[0][3]).xywx, asfloat(r11.xyzx));
        uint4 fxo_tmp_ssa_s161 = asuint((fxo_tmp_precise_s160));
        r11.xyz = fxo_tmp_ssa_s161.xyz;
        precise float4 fxo_tmp_precise_s162 = mad(asfloat(r9.wwww), float4(g_jitteredViewProjMat[2][0], g_jitteredViewProjMat[2][1], g_jitteredViewProjMat[2][2], g_jitteredViewProjMat[2][3]).xywx, asfloat(r11.xyzx));
        uint4 fxo_tmp_ssa_s163 = asuint((fxo_tmp_precise_s162));
        r11.xyz = fxo_tmp_ssa_s163.xyz;
        precise float4 fxo_tmp_precise_s164 = (asfloat(r11.xyzx) + float4(g_jitteredViewProjMat[3][0], g_jitteredViewProjMat[3][1], g_jitteredViewProjMat[3][2], g_jitteredViewProjMat[3][3]).xywx);
        uint4 fxo_tmp_ssa_s165 = asuint((fxo_tmp_precise_s164));
        r11.xyz = fxo_tmp_ssa_s165.xyz;
        precise float4 fxo_tmp_precise_s166 = (asfloat(r11.xyxx) / asfloat(r11.zzzz));
        uint4 fxo_tmp_ssa_s167 = asuint((fxo_tmp_precise_s166));
        r11.xy = fxo_tmp_ssa_s167.xy;
        precise float4 fxo_tmp_precise_s168 = mad(asfloat(r11.xyxx), float4(0.5f, -0.5f, 0.0f, 0.0f), float4(0.5f, 0.5f, 0.0f, 0.0f));
        uint4 fxo_tmp_ssa_s169 = asuint((fxo_tmp_precise_s168));
        r11.xy = fxo_tmp_ssa_s169.xy;
        precise float4 fxo_precise_1560 = (asfloat(r9.xyxw) + (-float4(g_cameraPos.x, g_cameraPos.y, g_cameraPos.z, g_cameraPos.w).xyxz));
        uint4 fxo_ssa_1560_0 = asuint((fxo_precise_1560));
        r9.xyw = fxo_ssa_1560_0.xyw;
        r3.w = asuint((dot(asfloat(r9.xywx).xyz, asfloat(r9.xywx).xyz).xxxx)).w;
        r3.w = asuint((sqrt(asfloat(r3.wwww)))).w;
        precise float4 fxo_precise_1581 = (asfloat(r1.xxxx) * asfloat(r3.wwww));
        uint4 fxo_ssa_1581_0 = asuint((fxo_precise_1581));
        r11.z = fxo_ssa_1581_0.z;
        r17.xyz = asuint((min(asfloat(r11.xyzx), asfloat(r18.xyzx)))).xyz;
        r14.w = r18.wwww.w;
        r11.xyz = asuint((max(asfloat(r11.xyzx), asfloat(r14.wxyw)))).xyz;
        r11.w = (asint((r14.zzzz + (32u).xxxx))).w;
        r17.w = r11.xxxx.w;
        r17.xyzw = asuint((asuint(asfloat(r3.zzzz)) != 0u ? asfloat(r17) : asfloat(r18))).xyzw;
        r11.xyz = asuint((asuint(asfloat(r3.zzzz)) != 0u ? asfloat(r11.yzwy) : asfloat(r14.xyzx))).xyz;
        precise float4 fxo_tmp_precise_s170 = mad(asfloat(r12.xyxz), asfloat(r9.zzzz), asfloat(r16.xyxz));
        uint4 fxo_tmp_ssa_s171 = asuint((fxo_tmp_precise_s170));
        r9.xyw = fxo_tmp_ssa_s171.xyw;
        precise float4 fxo_precise_1646 = ((-asfloat(r0.xzwx)) + asfloat(r9.xywx));
        uint4 fxo_ssa_1646_0 = asuint((fxo_precise_1646));
        r14.xyz = fxo_ssa_1646_0.xyz;
        r3.z = asuint((dot(float4(g_cameraDir.x, g_cameraDir.y, g_cameraDir.z, 0.0f).xyzx.xyz, asfloat(r14.xyzx).xyz).xxxx)).z;
        r3.z = asuint((asfloat((((0.0f).xxxx < asfloat(r3.zzzz))) ? 0xffffffffu : 0u))).z;
        precise float4 fxo_precise_1669 = (asfloat(r9.yyyy) * float4(g_jitteredViewProjMat[1][0], g_jitteredViewProjMat[1][1], g_jitteredViewProjMat[1][2], g_jitteredViewProjMat[1][3]).xywx);
        uint4 fxo_ssa_1669_0 = asuint((fxo_precise_1669));
        r14.xyz = fxo_ssa_1669_0.xyz;
        precise float4 fxo_precise_1677 = mad(asfloat(r9.xxxx), float4(g_jitteredViewProjMat[0][0], g_jitteredViewProjMat[0][1], g_jitteredViewProjMat[0][2], g_jitteredViewProjMat[0][3]).xywx, asfloat(r14.xyzx));
        uint4 fxo_ssa_1677_0 = asuint((fxo_precise_1677));
        r14.xyz = fxo_ssa_1677_0.xyz;
        precise float4 fxo_precise_1687 = mad(asfloat(r9.wwww), float4(g_jitteredViewProjMat[2][0], g_jitteredViewProjMat[2][1], g_jitteredViewProjMat[2][2], g_jitteredViewProjMat[2][3]).xywx, asfloat(r14.xyzx));
        uint4 fxo_ssa_1687_0 = asuint((fxo_precise_1687));
        r14.xyz = fxo_ssa_1687_0.xyz;
        precise float4 fxo_precise_1697 = (asfloat(r14.xyzx) + float4(g_jitteredViewProjMat[3][0], g_jitteredViewProjMat[3][1], g_jitteredViewProjMat[3][2], g_jitteredViewProjMat[3][3]).xywx);
        uint4 fxo_ssa_1697_0 = asuint((fxo_precise_1697));
        r14.xyz = fxo_ssa_1697_0.xyz;
        precise float4 fxo_precise_1705 = (asfloat(r14.xyxx) / asfloat(r14.zzzz));
        uint4 fxo_ssa_1705_0 = asuint((fxo_precise_1705));
        r14.xy = fxo_ssa_1705_0.xy;
        precise float4 fxo_precise_1712 = mad(asfloat(r14.xyxx), float4(0.5f, -0.5f, 0.0f, 0.0f), float4(0.5f, 0.5f, 0.0f, 0.0f));
        uint4 fxo_ssa_1712_0 = asuint((fxo_precise_1712));
        r14.xy = fxo_ssa_1712_0.xy;
        precise float4 fxo_precise_1727 = (asfloat(r9.xyxw) + (-float4(g_cameraPos.x, g_cameraPos.y, g_cameraPos.z, g_cameraPos.w).xyxz));
        uint4 fxo_ssa_1727_0 = asuint((fxo_precise_1727));
        r9.xyw = fxo_ssa_1727_0.xyw;
        r3.w = asuint((dot(asfloat(r9.xywx).xyz, asfloat(r9.xywx).xyz).xxxx)).w;
        r3.w = asuint((sqrt(asfloat(r3.wwww)))).w;
        precise float4 fxo_precise_1748 = (asfloat(r1.xxxx) * asfloat(r3.wwww));
        uint4 fxo_ssa_1748_0 = asuint((fxo_precise_1748));
        r14.z = fxo_ssa_1748_0.z;
        r16.xyz = asuint((min(asfloat(r14.xyzx), asfloat(r17.xyzx)))).xyz;
        r11.w = r17.wwww.w;
        r14.xyz = asuint((max(asfloat(r11.wxyw), asfloat(r14.xyzx)))).xyz;
        r14.w = (asint((r11.zzzz + (64u).xxxx))).w;
        r16.w = r14.xxxx.w;
        r16.xyzw = asuint((asuint(asfloat(r3.zzzz)) != 0u ? asfloat(r16) : asfloat(r17))).xyzw;
        r11.xyz = asuint((asuint(asfloat(r3.zzzz)) != 0u ? asfloat(r14.yzwy) : asfloat(r11.xyzx))).xyz;
        precise float4 fxo_tmp_precise_s172 = mad(asfloat(r12.xyzx), asfloat(r9.zzzz), asfloat(r6.xyzx));
        uint4 fxo_tmp_ssa_s173 = asuint((fxo_tmp_precise_s172));
        r6.xyz = fxo_tmp_ssa_s173.xyz;
        precise float4 fxo_tmp_precise_s174 = ((-asfloat(r0.xzwx)) + asfloat(r6.xyzx));
        uint4 fxo_tmp_ssa_s175 = asuint((fxo_tmp_precise_s174));
        r9.xyz = fxo_tmp_ssa_s175.xyz;
        r3.z = asuint((dot(float4(g_cameraDir.x, g_cameraDir.y, g_cameraDir.z, 0.0f).xyzx.xyz, asfloat(r9.xyzx).xyz).xxxx)).z;
        r3.z = asuint((asfloat((((0.0f).xxxx < asfloat(r3.zzzz))) ? 0xffffffffu : 0u))).z;
        precise float4 fxo_tmp_precise_s176 = (asfloat(r6.yyyy) * float4(g_jitteredViewProjMat[1][0], g_jitteredViewProjMat[1][1], g_jitteredViewProjMat[1][2], g_jitteredViewProjMat[1][3]).xywx);
        uint4 fxo_tmp_ssa_s177 = asuint((fxo_tmp_precise_s176));
        r9.xyz = fxo_tmp_ssa_s177.xyz;
        precise float4 fxo_tmp_precise_s178 = mad(asfloat(r6.xxxx), float4(g_jitteredViewProjMat[0][0], g_jitteredViewProjMat[0][1], g_jitteredViewProjMat[0][2], g_jitteredViewProjMat[0][3]).xywx, asfloat(r9.xyzx));
        uint4 fxo_tmp_ssa_s179 = asuint((fxo_tmp_precise_s178));
        r9.xyz = fxo_tmp_ssa_s179.xyz;
        precise float4 fxo_tmp_precise_s180 = mad(asfloat(r6.zzzz), float4(g_jitteredViewProjMat[2][0], g_jitteredViewProjMat[2][1], g_jitteredViewProjMat[2][2], g_jitteredViewProjMat[2][3]).xywx, asfloat(r9.xyzx));
        uint4 fxo_tmp_ssa_s181 = asuint((fxo_tmp_precise_s180));
        r9.xyz = fxo_tmp_ssa_s181.xyz;
        precise float4 fxo_tmp_precise_s182 = (asfloat(r9.xyzx) + float4(g_jitteredViewProjMat[3][0], g_jitteredViewProjMat[3][1], g_jitteredViewProjMat[3][2], g_jitteredViewProjMat[3][3]).xywx);
        uint4 fxo_tmp_ssa_s183 = asuint((fxo_tmp_precise_s182));
        r9.xyz = fxo_tmp_ssa_s183.xyz;
        precise float4 fxo_tmp_precise_s184 = (asfloat(r9.xyxx) / asfloat(r9.zzzz));
        uint4 fxo_tmp_ssa_s185 = asuint((fxo_tmp_precise_s184));
        r9.xy = fxo_tmp_ssa_s185.xy;
        precise float4 fxo_tmp_precise_s186 = mad(asfloat(r9.xyxx), float4(0.5f, -0.5f, 0.0f, 0.0f), float4(0.5f, 0.5f, 0.0f, 0.0f));
        uint4 fxo_tmp_ssa_s187 = asuint((fxo_tmp_precise_s186));
        r9.xy = fxo_tmp_ssa_s187.xy;
        precise float4 fxo_tmp_precise_s188 = (asfloat(r6.xyzx) + (-float4(g_cameraPos.x, g_cameraPos.y, g_cameraPos.z, g_cameraPos.w).xyzx));
        uint4 fxo_tmp_ssa_s189 = asuint((fxo_tmp_precise_s188));
        r6.xyz = fxo_tmp_ssa_s189.xyz;
        r3.w = asuint((dot(asfloat(r6.xyzx).xyz, asfloat(r6.xyzx).xyz).xxxx)).w;
        r3.w = asuint((sqrt(asfloat(r3.wwww)))).w;
        precise float4 fxo_precise_1915 = (asfloat(r1.xxxx) * asfloat(r3.wwww));
        uint4 fxo_ssa_1915_0 = asuint((fxo_precise_1915));
        r9.z = fxo_ssa_1915_0.z;
        r12.xyz = asuint((min(asfloat(r9.xyzx), asfloat(r16.xyzx)))).xyz;
        r11.w = r16.wwww.w;
        r9.xyz = asuint((max(asfloat(r9.xyzx), asfloat(r11.wxyw)))).xyz;
        r9.w = (asint((r11.zzzz + (128u).xxxx))).w;
        r12.w = r9.xxxx.w;
        r12.xyzw = asuint((asuint(asfloat(r3.zzzz)) != 0u ? asfloat(r12) : asfloat(r16))).xyzw;
        r9.xyz = asuint((asuint(asfloat(r3.zzzz)) != 0u ? asfloat(r9.zywz) : asfloat(r11.yxzy))).xyz;
        if (asuint((r9.zzzz).x) != 0u) {
            r3.z = asuint((asfloat(((asint(r9.zzzz) != asint((255u).xxxx))) ? 0xffffffffu : 0u))).z;
            if (asuint((r3.zzzz).x) != 0u) {
                precise float4 fxo_tmp_precise_s198 = (asfloat(r15.xyzx) + asfloat(r15.xyzx));
                uint4 fxo_tmp_ssa_s199 = asuint((fxo_tmp_precise_s198));
                r6.xyz = fxo_tmp_ssa_s199.xyz;
                r3.z = asuint((dot(float4(g_cameraDir.x, g_cameraDir.y, g_cameraDir.z, 0.0f).xyzx.xyz, asfloat(r6.xyzx).xyz).xxxx)).z;
                r3.w = asuint((asfloat(((abs(asfloat(r3.zzzz)) >= (1e-06f).xxxx)) ? 0xffffffffu : 0u))).w;
                precise float4 fxo_tmp_precise_s200 = (asfloat(r10.xyzx) + asfloat(r10.xyzx));
                uint4 fxo_tmp_ssa_s201 = asuint((fxo_tmp_precise_s200));
                r11.xyz = fxo_tmp_ssa_s201.xyz;
                r4.w = asuint((dot(float4(g_cameraDir.x, g_cameraDir.y, g_cameraDir.z, 0.0f).xyzx.xyz, asfloat(r11.xyzx).xyz).xxxx)).w;
                r5.x = asuint((asfloat(((abs(asfloat(r4.wwww)) >= (1e-06f).xxxx)) ? 0xffffffffu : 0u))).x;
                precise float4 fxo_tmp_precise_s202 = (asfloat(r13.xyzx) + asfloat(r13.xyzx));
                uint4 fxo_tmp_ssa_s203 = asuint((fxo_tmp_precise_s202));
                r14.xyz = fxo_tmp_ssa_s203.xyz;
                r8.w = asuint((dot(float4(g_cameraDir.x, g_cameraDir.y, g_cameraDir.z, 0.0f).xyzx.xyz, asfloat(r14.xyzx).xyz).xxxx)).w;
                r10.w = asuint((asfloat(((abs(asfloat(r8.wwww)) >= (1e-06f).xxxx)) ? 0xffffffffu : 0u))).w;
                r16.yw = r9.xxxy.yw;
                r17.xy = r12.xyxx.xy;
                r16.xz = r12.zzwz.xz;
                r18.x = asuint(((0.0f).xxxx)).x;
                while (true) {
                    r11.w = asuint((asfloat(((asuint(r18.xxxx) >= asuint((8u).xxxx))) ? 0xffffffffu : 0u))).w;
                    if (asuint((r11.wwww).x) != 0u) {
                        break;
                    }
                    r19.xyz = ((r18.xxxx & uint4(1u, 2u, 4u, 0u))).xyz;
                    if (asuint((r19.xxxx).x) == 0u) {
                        r11.w = ((uint4)((asuint(r18.xxxx) | asuint((1u).xxxx)))).w;
                        r13.w = (r9.zzzz >> (r18.xxxx & 31u)).w;
                        r11.w = (r9.zzzz >> (r11.wwww & 31u)).w;
                        r11.w = ((uint4)((asuint(r11.wwww) ^ asuint(r13.wwww)))).w;
                        r11.w = ((r11.wwww & (1u).xxxx)).w;
                        r18.yz = (r18.xxxx >> (uint4(0u, 1u, 2u, 0u) & 31u)).yz;
                        r20.xyz = ((r18.xyzx & uint4(1u, 1u, 1u, 0u))).xyz;
                        r20.xyz = asuint((float4(asint(r20.xyzx)))).xyz;
                        precise float4 fxo_tmp_precise_s204 = mad(asfloat(r20.xyzx), float4(2.0f, 2.0f, 2.0f, 0.0f), float4(-1.0f, -1.0f, -1.0f, 0.0f));
                        uint4 fxo_tmp_ssa_s205 = asuint((fxo_tmp_precise_s204));
                        r20.xyz = fxo_tmp_ssa_s205.xyz;
                        precise float4 fxo_tmp_precise_s206 = mad(asfloat(r20.xxxx), asfloat(r10.xyzx), asfloat(r8.xyzx));
                        uint4 fxo_tmp_ssa_s207 = asuint((fxo_tmp_precise_s206));
                        r21.xyz = fxo_tmp_ssa_s207.xyz;
                        precise float4 fxo_tmp_precise_s208 = mad(asfloat(r20.yyyy), asfloat(r13.xyxz), asfloat(r21.xyxz));
                        uint4 fxo_tmp_ssa_s209 = asuint((fxo_tmp_precise_s208));
                        r20.xyw = fxo_tmp_ssa_s209.xyw;
                        precise float4 fxo_tmp_precise_s210 = mad(asfloat(r20.zzzz), asfloat(r15.xyzx), asfloat(r20.xywx));
                        uint4 fxo_tmp_ssa_s211 = asuint((fxo_tmp_precise_s210));
                        r20.xyz = fxo_tmp_ssa_s211.xyz;
                        precise float4 fxo_tmp_precise_s212 = ((-asfloat(r2.xyzx)) + asfloat(r20.xyzx));
                        uint4 fxo_tmp_ssa_s213 = asuint((fxo_tmp_precise_s212));
                        r21.xyz = fxo_tmp_ssa_s213.xyz;
                        r13.w = asuint((dot(float4(g_cameraDir.x, g_cameraDir.y, g_cameraDir.z, 0.0f).xyzx.xyz, asfloat(r21.xyzx).xyz).xxxx)).w;
                        precise float4 fxo_tmp_precise_s214 = ((-asfloat(r13.wwww)) / asfloat(r4.wwww));
                        uint4 fxo_tmp_ssa_s215 = asuint((fxo_tmp_precise_s214));
                        r13.w = fxo_tmp_ssa_s215.w;
                        r14.w = asuint((asfloat(((asfloat(r13.wwww) >= (0.0f).xxxx)) ? 0xffffffffu : 0u))).w;
                        r15.w = asuint((asfloat((((1.0f).xxxx >= asfloat(r13.wwww))) ? 0xffffffffu : 0u))).w;
                        r14.w = ((r14.wwww & r15.wwww)).w;
                        precise float4 fxo_tmp_precise_s216 = mad(asfloat(r13.wwww), asfloat(r11.xyzx), asfloat(r20.xyzx));
                        uint4 fxo_tmp_ssa_s217 = asuint((fxo_tmp_precise_s216));
                        r20.xyz = fxo_tmp_ssa_s217.xyz;
                        precise float4 fxo_tmp_precise_s218 = (asfloat(r20.yyyy) * float4(g_jitteredViewProjMat[1][0], g_jitteredViewProjMat[1][1], g_jitteredViewProjMat[1][2], g_jitteredViewProjMat[1][3]).xywx);
                        uint4 fxo_tmp_ssa_s219 = asuint((fxo_tmp_precise_s218));
                        r21.xyz = fxo_tmp_ssa_s219.xyz;
                        precise float4 fxo_tmp_precise_s220 = mad(asfloat(r20.xxxx), float4(g_jitteredViewProjMat[0][0], g_jitteredViewProjMat[0][1], g_jitteredViewProjMat[0][2], g_jitteredViewProjMat[0][3]).xywx, asfloat(r21.xyzx));
                        uint4 fxo_tmp_ssa_s221 = asuint((fxo_tmp_precise_s220));
                        r21.xyz = fxo_tmp_ssa_s221.xyz;
                        precise float4 fxo_tmp_precise_s222 = mad(asfloat(r20.zzzz), float4(g_jitteredViewProjMat[2][0], g_jitteredViewProjMat[2][1], g_jitteredViewProjMat[2][2], g_jitteredViewProjMat[2][3]).xywx, asfloat(r21.xyzx));
                        uint4 fxo_tmp_ssa_s223 = asuint((fxo_tmp_precise_s222));
                        r21.xyz = fxo_tmp_ssa_s223.xyz;
                        precise float4 fxo_tmp_precise_s224 = (asfloat(r21.xyzx) + float4(g_jitteredViewProjMat[3][0], g_jitteredViewProjMat[3][1], g_jitteredViewProjMat[3][2], g_jitteredViewProjMat[3][3]).xywx);
                        uint4 fxo_tmp_ssa_s225 = asuint((fxo_tmp_precise_s224));
                        r21.xyz = fxo_tmp_ssa_s225.xyz;
                        precise float4 fxo_tmp_precise_s226 = (asfloat(r21.xxxy) / asfloat(r21.zzzz));
                        uint4 fxo_tmp_ssa_s227 = asuint((fxo_tmp_precise_s226));
                        r19.xw = fxo_tmp_ssa_s227.xw;
                        precise float4 fxo_tmp_precise_s228 = mad(asfloat(r19.xwxx), float4(0.5f, -0.5f, 0.0f, 0.0f), float4(0.5f, 0.5f, 0.0f, 0.0f));
                        uint4 fxo_tmp_ssa_s229 = asuint((fxo_tmp_precise_s228));
                        r21.xy = fxo_tmp_ssa_s229.xy;
                        precise float4 fxo_tmp_precise_s230 = (asfloat(r20.xyzx) + (-float4(g_cameraPos.x, g_cameraPos.y, g_cameraPos.z, g_cameraPos.w).xyzx));
                        uint4 fxo_tmp_ssa_s231 = asuint((fxo_tmp_precise_s230));
                        r20.xyz = fxo_tmp_ssa_s231.xyz;
                        r13.w = asuint((dot(asfloat(r20.xyzx).xyz, asfloat(r20.xyzx).xyz).xxxx)).w;
                        r13.w = asuint((sqrt(asfloat(r13.wwww)))).w;
                        precise float4 fxo_tmp_precise_s232 = (asfloat(r1.xxxx) * asfloat(r13.wwww));
                        uint4 fxo_tmp_ssa_s233 = asuint((fxo_tmp_precise_s232));
                        r21.z = fxo_tmp_ssa_s233.z;
                        r17.z = r16.xxxx.z;
                        r20.xyz = asuint((min(asfloat(r21.xyzx), asfloat(r17.xyzx)))).xyz;
                        r21.xyz = asuint((max(asfloat(r16.zwyz), asfloat(r21.xyzx)))).xyz;
                        r21.xyz = asuint((asuint(asfloat(r14.wwww)) != 0u ? asfloat(r21.xyzx) : asfloat(r16.zwyz))).xyz;
                        r20.xyz = asuint((asuint(asfloat(r14.wwww)) != 0u ? asfloat(r20.xyzx) : asfloat(r17.xyzx))).xyz;
                        r21.xyz = asuint((asuint(asfloat(r5.xxxx)) != 0u ? asfloat(r21.xyzx) : asfloat(r16.zwyz))).xyz;
                        r20.xyz = asuint((asuint(asfloat(r5.xxxx)) != 0u ? asfloat(r20.xyzx) : asfloat(r17.xyzx))).xyz;
                        r16.yzw = asuint((asuint(asfloat(r11.wwww)) != 0u ? asfloat(r21.zzxy) : asfloat(r16.yyzw))).yzw;
                        r17.xyz = asuint((asuint(asfloat(r11.wwww)) != 0u ? asfloat(r20.xyzx) : asfloat(r17.xyzx))).xyz;
                    }
                    else {
                        r17.z = r16.xxxx.z;
                    }
                    if (asuint((r19.yyyy).x) == 0u) {
                        r11.w = ((uint4)((asuint(r18.xxxx) | asuint((2u).xxxx)))).w;
                        r13.w = (r9.zzzz >> (r18.xxxx & 31u)).w;
                        r11.w = (r9.zzzz >> (r11.wwww & 31u)).w;
                        r11.w = ((uint4)((asuint(r11.wwww) ^ asuint(r13.wwww)))).w;
                        r11.w = ((r11.wwww & (1u).xxxx)).w;
                        r18.yz = (r18.xxxx >> (uint4(0u, 1u, 2u, 0u) & 31u)).yz;
                        r19.xyw = ((r18.xyxz & uint4(1u, 1u, 0u, 1u))).xyw;
                        r19.xyw = asuint((float4(asint(r19.xyxw)))).xyw;
                        precise float4 fxo_tmp_precise_s234 = mad(asfloat(r19.xyxw), float4(2.0f, 2.0f, 0.0f, 2.0f), float4(-1.0f, -1.0f, 0.0f, -1.0f));
                        uint4 fxo_tmp_ssa_s235 = asuint((fxo_tmp_precise_s234));
                        r19.xyw = fxo_tmp_ssa_s235.xyw;
                        precise float4 fxo_tmp_precise_s236 = mad(asfloat(r19.xxxx), asfloat(r10.xyzx), asfloat(r8.xyzx));
                        uint4 fxo_tmp_ssa_s237 = asuint((fxo_tmp_precise_s236));
                        r20.xyz = fxo_tmp_ssa_s237.xyz;
                        precise float4 fxo_tmp_precise_s238 = mad(asfloat(r19.yyyy), asfloat(r13.xyzx), asfloat(r20.xyzx));
                        uint4 fxo_tmp_ssa_s239 = asuint((fxo_tmp_precise_s238));
                        r20.xyz = fxo_tmp_ssa_s239.xyz;
                        precise float4 fxo_tmp_precise_s240 = mad(asfloat(r19.wwww), asfloat(r15.xyxz), asfloat(r20.xyxz));
                        uint4 fxo_tmp_ssa_s241 = asuint((fxo_tmp_precise_s240));
                        r19.xyw = fxo_tmp_ssa_s241.xyw;
                        precise float4 fxo_tmp_precise_s242 = ((-asfloat(r2.xyzx)) + asfloat(r19.xywx));
                        uint4 fxo_tmp_ssa_s243 = asuint((fxo_tmp_precise_s242));
                        r20.xyz = fxo_tmp_ssa_s243.xyz;
                        r13.w = asuint((dot(float4(g_cameraDir.x, g_cameraDir.y, g_cameraDir.z, 0.0f).xyzx.xyz, asfloat(r20.xyzx).xyz).xxxx)).w;
                        precise float4 fxo_tmp_precise_s244 = ((-asfloat(r13.wwww)) / asfloat(r8.wwww));
                        uint4 fxo_tmp_ssa_s245 = asuint((fxo_tmp_precise_s244));
                        r13.w = fxo_tmp_ssa_s245.w;
                        r14.w = asuint((asfloat(((asfloat(r13.wwww) >= (0.0f).xxxx)) ? 0xffffffffu : 0u))).w;
                        r15.w = asuint((asfloat((((1.0f).xxxx >= asfloat(r13.wwww))) ? 0xffffffffu : 0u))).w;
                        r14.w = ((r14.wwww & r15.wwww)).w;
                        precise float4 fxo_tmp_precise_s246 = mad(asfloat(r13.wwww), asfloat(r14.xyxz), asfloat(r19.xyxw));
                        uint4 fxo_tmp_ssa_s247 = asuint((fxo_tmp_precise_s246));
                        r19.xyw = fxo_tmp_ssa_s247.xyw;
                        precise float4 fxo_tmp_precise_s248 = (asfloat(r19.yyyy) * float4(g_jitteredViewProjMat[1][0], g_jitteredViewProjMat[1][1], g_jitteredViewProjMat[1][2], g_jitteredViewProjMat[1][3]).xywx);
                        uint4 fxo_tmp_ssa_s249 = asuint((fxo_tmp_precise_s248));
                        r20.xyz = fxo_tmp_ssa_s249.xyz;
                        precise float4 fxo_tmp_precise_s250 = mad(asfloat(r19.xxxx), float4(g_jitteredViewProjMat[0][0], g_jitteredViewProjMat[0][1], g_jitteredViewProjMat[0][2], g_jitteredViewProjMat[0][3]).xywx, asfloat(r20.xyzx));
                        uint4 fxo_tmp_ssa_s251 = asuint((fxo_tmp_precise_s250));
                        r20.xyz = fxo_tmp_ssa_s251.xyz;
                        precise float4 fxo_tmp_precise_s252 = mad(asfloat(r19.wwww), float4(g_jitteredViewProjMat[2][0], g_jitteredViewProjMat[2][1], g_jitteredViewProjMat[2][2], g_jitteredViewProjMat[2][3]).xywx, asfloat(r20.xyzx));
                        uint4 fxo_tmp_ssa_s253 = asuint((fxo_tmp_precise_s252));
                        r20.xyz = fxo_tmp_ssa_s253.xyz;
                        precise float4 fxo_tmp_precise_s254 = (asfloat(r20.xyzx) + float4(g_jitteredViewProjMat[3][0], g_jitteredViewProjMat[3][1], g_jitteredViewProjMat[3][2], g_jitteredViewProjMat[3][3]).xywx);
                        uint4 fxo_tmp_ssa_s255 = asuint((fxo_tmp_precise_s254));
                        r20.xyz = fxo_tmp_ssa_s255.xyz;
                        precise float4 fxo_tmp_precise_s256 = (asfloat(r20.xyxx) / asfloat(r20.zzzz));
                        uint4 fxo_tmp_ssa_s257 = asuint((fxo_tmp_precise_s256));
                        r20.xy = fxo_tmp_ssa_s257.xy;
                        precise float4 fxo_tmp_precise_s258 = mad(asfloat(r20.xyxx), float4(0.5f, -0.5f, 0.0f, 0.0f), float4(0.5f, 0.5f, 0.0f, 0.0f));
                        uint4 fxo_tmp_ssa_s259 = asuint((fxo_tmp_precise_s258));
                        r20.xy = fxo_tmp_ssa_s259.xy;
                        precise float4 fxo_tmp_precise_s260 = (asfloat(r19.xyxw) + (-float4(g_cameraPos.x, g_cameraPos.y, g_cameraPos.z, g_cameraPos.w).xyxz));
                        uint4 fxo_tmp_ssa_s261 = asuint((fxo_tmp_precise_s260));
                        r19.xyw = fxo_tmp_ssa_s261.xyw;
                        r13.w = asuint((dot(asfloat(r19.xywx).xyz, asfloat(r19.xywx).xyz).xxxx)).w;
                        r13.w = asuint((sqrt(asfloat(r13.wwww)))).w;
                        precise float4 fxo_tmp_precise_s262 = (asfloat(r1.xxxx) * asfloat(r13.wwww));
                        uint4 fxo_tmp_ssa_s263 = asuint((fxo_tmp_precise_s262));
                        r20.z = fxo_tmp_ssa_s263.z;
                        r19.xyw = asuint((min(asfloat(r17.xyxz), asfloat(r20.xyxz)))).xyw;
                        r20.xyz = asuint((max(asfloat(r16.zwyz), asfloat(r20.xyzx)))).xyz;
                        r19.xyw = asuint((asuint(asfloat(r14.wwww)) != 0u ? asfloat(r19.xyxw) : asfloat(r17.xyxz))).xyw;
                        r20.xyz = asuint((asuint(asfloat(r14.wwww)) != 0u ? asfloat(r20.xyzx) : asfloat(r16.zwyz))).xyz;
                        r19.xyw = asuint((asuint(asfloat(r10.wwww)) != 0u ? asfloat(r19.xyxw) : asfloat(r17.xyxz))).xyw;
                        r20.xyz = asuint((asuint(asfloat(r10.wwww)) != 0u ? asfloat(r20.xyzx) : asfloat(r16.zwyz))).xyz;
                        r16.yzw = asuint((asuint(asfloat(r11.wwww)) != 0u ? asfloat(r20.zzxy) : asfloat(r16.yyzw))).yzw;
                        r17.xyz = asuint((asuint(asfloat(r11.wwww)) != 0u ? asfloat(r19.xywx) : asfloat(r17.xyzx))).xyz;
                    }
                    if (asuint((r19.zzzz).x) == 0u) {
                        r11.w = ((uint4)((asuint(r18.xxxx) | asuint((4u).xxxx)))).w;
                        r13.w = (r9.zzzz >> (r18.xxxx & 31u)).w;
                        r11.w = (r9.zzzz >> (r11.wwww & 31u)).w;
                        r11.w = ((uint4)((asuint(r11.wwww) ^ asuint(r13.wwww)))).w;
                        r11.w = ((r11.wwww & (1u).xxxx)).w;
                        r18.yz = (r18.xxxx >> (uint4(0u, 1u, 2u, 0u) & 31u)).yz;
                        r18.yzw = ((r18.xxyz & uint4(0u, 1u, 1u, 1u))).yzw;
                        r18.yzw = asuint((float4(asint(r18.yyzw)))).yzw;
                        precise float4 fxo_tmp_precise_s264 = mad(asfloat(r18.yyzw), float4(0.0f, 2.0f, 2.0f, 2.0f), float4(0.0f, -1.0f, -1.0f, -1.0f));
                        uint4 fxo_tmp_ssa_s265 = asuint((fxo_tmp_precise_s264));
                        r18.yzw = fxo_tmp_ssa_s265.yzw;
                        precise float4 fxo_tmp_precise_s266 = mad(asfloat(r18.yyyy), asfloat(r10.xyzx), asfloat(r8.xyzx));
                        uint4 fxo_tmp_ssa_s267 = asuint((fxo_tmp_precise_s266));
                        r19.xyz = fxo_tmp_ssa_s267.xyz;
                        precise float4 fxo_tmp_precise_s268 = mad(asfloat(r18.zzzz), asfloat(r13.xyzx), asfloat(r19.xyzx));
                        uint4 fxo_tmp_ssa_s269 = asuint((fxo_tmp_precise_s268));
                        r19.xyz = fxo_tmp_ssa_s269.xyz;
                        precise float4 fxo_tmp_precise_s270 = mad(asfloat(r18.wwww), asfloat(r15.xxyz), asfloat(r19.xxyz));
                        uint4 fxo_tmp_ssa_s271 = asuint((fxo_tmp_precise_s270));
                        r18.yzw = fxo_tmp_ssa_s271.yzw;
                        precise float4 fxo_tmp_precise_s272 = ((-asfloat(r2.xyzx)) + asfloat(r18.yzwy));
                        uint4 fxo_tmp_ssa_s273 = asuint((fxo_tmp_precise_s272));
                        r19.xyz = fxo_tmp_ssa_s273.xyz;
                        r13.w = asuint((dot(float4(g_cameraDir.x, g_cameraDir.y, g_cameraDir.z, 0.0f).xyzx.xyz, asfloat(r19.xyzx).xyz).xxxx)).w;
                        precise float4 fxo_tmp_precise_s274 = ((-asfloat(r13.wwww)) / asfloat(r3.zzzz));
                        uint4 fxo_tmp_ssa_s275 = asuint((fxo_tmp_precise_s274));
                        r13.w = fxo_tmp_ssa_s275.w;
                        r14.w = asuint((asfloat(((asfloat(r13.wwww) >= (0.0f).xxxx)) ? 0xffffffffu : 0u))).w;
                        r15.w = asuint((asfloat((((1.0f).xxxx >= asfloat(r13.wwww))) ? 0xffffffffu : 0u))).w;
                        r14.w = ((r14.wwww & r15.wwww)).w;
                        precise float4 fxo_tmp_precise_s276 = mad(asfloat(r13.wwww), asfloat(r6.xxyz), asfloat(r18.yyzw));
                        uint4 fxo_tmp_ssa_s277 = asuint((fxo_tmp_precise_s276));
                        r18.yzw = fxo_tmp_ssa_s277.yzw;
                        precise float4 fxo_tmp_precise_s278 = (asfloat(r18.zzzz) * float4(g_jitteredViewProjMat[1][0], g_jitteredViewProjMat[1][1], g_jitteredViewProjMat[1][2], g_jitteredViewProjMat[1][3]).xywx);
                        uint4 fxo_tmp_ssa_s279 = asuint((fxo_tmp_precise_s278));
                        r19.xyz = fxo_tmp_ssa_s279.xyz;
                        precise float4 fxo_tmp_precise_s280 = mad(asfloat(r18.yyyy), float4(g_jitteredViewProjMat[0][0], g_jitteredViewProjMat[0][1], g_jitteredViewProjMat[0][2], g_jitteredViewProjMat[0][3]).xywx, asfloat(r19.xyzx));
                        uint4 fxo_tmp_ssa_s281 = asuint((fxo_tmp_precise_s280));
                        r19.xyz = fxo_tmp_ssa_s281.xyz;
                        precise float4 fxo_tmp_precise_s282 = mad(asfloat(r18.wwww), float4(g_jitteredViewProjMat[2][0], g_jitteredViewProjMat[2][1], g_jitteredViewProjMat[2][2], g_jitteredViewProjMat[2][3]).xywx, asfloat(r19.xyzx));
                        uint4 fxo_tmp_ssa_s283 = asuint((fxo_tmp_precise_s282));
                        r19.xyz = fxo_tmp_ssa_s283.xyz;
                        precise float4 fxo_tmp_precise_s284 = (asfloat(r19.xyzx) + float4(g_jitteredViewProjMat[3][0], g_jitteredViewProjMat[3][1], g_jitteredViewProjMat[3][2], g_jitteredViewProjMat[3][3]).xywx);
                        uint4 fxo_tmp_ssa_s285 = asuint((fxo_tmp_precise_s284));
                        r19.xyz = fxo_tmp_ssa_s285.xyz;
                        precise float4 fxo_tmp_precise_s286 = (asfloat(r19.xyxx) / asfloat(r19.zzzz));
                        uint4 fxo_tmp_ssa_s287 = asuint((fxo_tmp_precise_s286));
                        r19.xy = fxo_tmp_ssa_s287.xy;
                        precise float4 fxo_tmp_precise_s288 = mad(asfloat(r19.xyxx), float4(0.5f, -0.5f, 0.0f, 0.0f), float4(0.5f, 0.5f, 0.0f, 0.0f));
                        uint4 fxo_tmp_ssa_s289 = asuint((fxo_tmp_precise_s288));
                        r19.xy = fxo_tmp_ssa_s289.xy;
                        precise float4 fxo_tmp_precise_s290 = (asfloat(r18.yyzw) + (-float4(g_cameraPos.x, g_cameraPos.y, g_cameraPos.z, g_cameraPos.w).xxyz));
                        uint4 fxo_tmp_ssa_s291 = asuint((fxo_tmp_precise_s290));
                        r18.yzw = fxo_tmp_ssa_s291.yzw;
                        r13.w = asuint((dot(asfloat(r18.yzwy).xyz, asfloat(r18.yzwy).xyz).xxxx)).w;
                        r13.w = asuint((sqrt(asfloat(r13.wwww)))).w;
                        precise float4 fxo_tmp_precise_s292 = (asfloat(r1.xxxx) * asfloat(r13.wwww));
                        uint4 fxo_tmp_ssa_s293 = asuint((fxo_tmp_precise_s292));
                        r19.z = fxo_tmp_ssa_s293.z;
                        r18.yzw = asuint((min(asfloat(r17.xxyz), asfloat(r19.xxyz)))).yzw;
                        r19.xyz = asuint((max(asfloat(r16.zwyz), asfloat(r19.xyzx)))).xyz;
                        r18.yzw = asuint((asuint(asfloat(r14.wwww)) != 0u ? asfloat(r18.yyzw) : asfloat(r17.xxyz))).yzw;
                        r19.xyz = asuint((asuint(asfloat(r14.wwww)) != 0u ? asfloat(r19.xyzx) : asfloat(r16.zwyz))).xyz;
                        r18.yzw = asuint((asuint(asfloat(r3.wwww)) != 0u ? asfloat(r18.yyzw) : asfloat(r17.xxyz))).yzw;
                        r19.xyz = asuint((asuint(asfloat(r3.wwww)) != 0u ? asfloat(r19.xyzx) : asfloat(r16.zwyz))).xyz;
                        r16.yzw = asuint((asuint(asfloat(r11.wwww)) != 0u ? asfloat(r19.zzxy) : asfloat(r16.yyzw))).yzw;
                        r17.xyz = asuint((asuint(asfloat(r11.wwww)) != 0u ? asfloat(r18.yzwy) : asfloat(r17.xyzx))).xyz;
                        r16.x = r17.zzzz.x;
                    }
                    else {
                        r16.x = r17.zzzz.x;
                    }
                    r18.x = (asint((r18.xxxx + (1u).xxxx))).x;
                }
                r12.xy = r17.xyxx.xy;
                r9.xy = r16.zwzz.xy;
            }
            else {
                r9.w = r12.zzzz.w;
                r16.xy = r9.wxww.xy;
                r9.x = r12.wwww.x;
            }
        }
        else {
            r16.x = r12.zzzz.x;
            r16.y = r9.xxxx.y;
            r9.x = r12.wwww.x;
        }
        if (asuint((r9.zzzz).x) == 0u) {
            r3.z = (asint((r1.wwww + (32u).xxxx))).z;
            r1.w = r3.zzzz.w;
            continue;
        }
        precise float4 fxo_tmp_precise_s190 = (asfloat(r1.yzyy) * asfloat(r12.xyxx));
        uint4 fxo_tmp_ssa_s191 = asuint((fxo_tmp_precise_s190));
        r8.xy = fxo_tmp_ssa_s191.xy;
        precise float4 fxo_tmp_precise_s192 = (asfloat(r1.yzyy) * asfloat(r9.xyxx));
        uint4 fxo_tmp_ssa_s193 = asuint((fxo_tmp_precise_s192));
        r6.xy = fxo_tmp_ssa_s193.xy;
        precise float4 fxo_tmp_precise_s194 = mad(asfloat(r16.xxxy), float4(0.0f, 0.0f, 42.0f, 42.0f), float4(0.0f, 0.0f, 1.0f, 1.0f));
        uint4 fxo_tmp_ssa_s195 = asuint((fxo_tmp_precise_s194));
        r3.zw = fxo_tmp_ssa_s195.zw;
        r3.zw = asuint((log2(asfloat(r3.zzzw)))).zw;
        precise float4 fxo_tmp_precise_s196 = (asfloat(r3.zzzw) * float4(0.0f, 0.0f, 2.948621f, 2.948621f));
        uint4 fxo_tmp_ssa_s197 = asuint((fxo_tmp_precise_s196));
        r8.zw = fxo_tmp_ssa_s197.zw;
        r6.z = r8.wwww.z;
        r9.xyz = asuint((min(asfloat(r6.xyzx), asfloat(r8.xyzx)))).xyz;
        r9.xyz = asuint((floor(asfloat(r9.xyzx)))).xyz;
        r9.xyz = asuint((max(asfloat(r9.xyzx), float4(0.0f, 0.0f, 0.0f, 0.0f)))).xyz;
        r9.xyz = asuint((asfloat(uint4(asfloat(r9.xyzx))))).xyz;
        r6.xyz = asuint((max(asfloat(r6.xyzx), asfloat(r8.xyzx)))).xyz;
        r6.xyz = asuint((ceil(asfloat(r6.xyzx)))).xyz;
        r6.xyz = asuint((min(asfloat(r4.xyzx), asfloat(r6.xyzx)))).xyz;
        r6.xyz = asuint((asfloat(uint4(asfloat(r6.xyzx))))).xyz;
        r3.z = ((r0.yyyy * r9.zzzz)).z;
        r3.w = (r2.wwww << ((16u).xxxx & 31u)).w;
        r8.x = r3.zzzz.x;
        r8.y = r9.zzzz.y;
        while (true) {
            r4.w = asuint((asfloat(((asuint(r8.yyyy) >= asuint(r6.zzzz))) ? 0xffffffffu : 0u))).w;
            if (asuint((r4.wwww).x) != 0u) {
                break;
            }
            r4.w = (((r9.yyyy * r3.xxxx) + r8.xxxx)).w;
            r10.x = r4.wwww.x;
            r10.y = r9.yyyy.y;
            while (true) {
                r5.x = asuint((asfloat(((asuint(r10.yyyy) >= asuint(r6.yyyy))) ? 0xffffffffu : 0u))).x;
                if (asuint((r5.xxxx).x) != 0u) {
                    break;
                }
                r5.x = (asint((r9.xxxx + r10.xxxx))).x;
                r11.x = r5.xxxx.x;
                r11.y = r9.xxxx.y;
                while (true) {
                    r8.z = asuint((asfloat(((asuint(r11.yyyy) >= asuint(r6.xxxx))) ? 0xffffffffu : 0u))).z;
                    if (asuint((r8.zzzz).x) != 0u) {
                        break;
                    }
                    r7.x = r11.xxxx.x;
                    uint fxo_atomic_previous_3326;
                    InterlockedAdd(g_gpuDecalsClustersCounters[asuint(r7.xyxx).x], asuint((1u).xxxx).x, fxo_atomic_previous_3326);
                    r12.x = (fxo_atomic_previous_3326.xxxx).x;
                    r7.x = asuint((asfloat(((asuint(r12.xxxx) < asuint((64u).xxxx))) ? 0xffffffffu : 0u))).x;
                    if (asuint((r7.xxxx).x) != 0u) {
                        r7.x = (r11.xxxx << ((6u).xxxx & 31u)).x;
                        r7.x = (asint((r12.xxxx + r7.xxxx))).x;
                        r7.z = (r7.xxxx >> ((1u).xxxx & 31u)).z;
                        r7.x = ((r7.xxxx & (1u).xxxx)).x;
                        r7.x = asuint((asuint(asfloat(r7.xxxx)) != 0u ? asfloat(r3.wwww) : asfloat(r2.wwww))).x;
                        InterlockedOr(g_gpuDecalsClusters[asuint(r7.zwzz).x], asuint(r7.xxxx).x);
                    }
                    r11.xy = (asint((r11.xyxx + uint4(1u, 1u, 0u, 0u)))).xy;
                }
                r10.y = (asint((r10.yyyy + (1u).xxxx))).y;
                r10.x = (asint((r3.xxxx + r10.xxxx))).x;
            }
            r8.y = (asint((r8.yyyy + (1u).xxxx))).y;
            r8.x = (((r3.xxxx * r3.yyyy) + r8.xxxx)).x;
        }
        r1.w = (asint((r1.wwww + (32u).xxxx))).w;
    }
    return;
}

[numthreads(16, 1, 1)]
void fxo_entry2(uint3 groupID : SV_GroupID, uint groupIndex : SV_GroupIndex)
{
    uint4 r0 = 0u;
    uint4 r1 = 0u;

    precise float4 fxo_tmp_precise_s1 = (float4(g_screen.x, g_screen.y, g_screen.z, g_screen.w).xyxx * float4(0.03125f, 0.03125f, 0.0f, 0.0f));
    uint4 fxo_tmp_ssa_s2 = asuint((fxo_tmp_precise_s1));
    uint4 fxo_tmp_ssa_s3 = asuint((ceil(asfloat(uint4(asuint(fxo_tmp_ssa_s2).x, asuint(fxo_tmp_ssa_s2).y, asuint(fxo_tmp_ssa_s2).x, asuint(fxo_tmp_ssa_s2).x)))));
    uint4 fxo_tmp_ssa_s4 = asuint((asfloat(uint4(asfloat(uint4(fxo_tmp_ssa_s3.x, fxo_tmp_ssa_s3.y, fxo_tmp_ssa_s3.x, fxo_tmp_ssa_s3.x))))));
    uint fxo_tmp_expr_s5 = fxo_tmp_ssa_s4.x;
    uint4 fxo_tmp_expr_s6 = uint4(fxo_tmp_expr_s5, fxo_tmp_expr_s5, fxo_tmp_expr_s5, fxo_tmp_expr_s5);
    uint4 fxo_tmp_expr_s7 = (fxo_tmp_expr_s6 * groupIndex.xxxx);
    uint4 fxo_tmp_expr_s8 = uint4(groupID, 0u);
    int4 fxo_tmp_expr_s9 = (fxo_tmp_expr_s8.yyyy * fxo_tmp_expr_s6);
    int4 fxo_tmp_expr_s10 = (fxo_tmp_expr_s9 + fxo_tmp_expr_s8.xxxx);
    uint4 fxo_tmp_ssa_s11 = (((uint4(fxo_tmp_expr_s7.x, fxo_tmp_expr_s7.x, fxo_tmp_expr_s7.x, fxo_tmp_expr_s7.x) * uint4(fxo_tmp_ssa_s4.y, fxo_tmp_ssa_s4.y, fxo_tmp_ssa_s4.y, fxo_tmp_ssa_s4.y)) + uint4(fxo_tmp_expr_s10.z, fxo_tmp_expr_s10.z, fxo_tmp_expr_s10.z, fxo_tmp_expr_s10.z)));
    uint4 fxo_tmp_ssa_s12 = asuint((asfloat(g_gpuDecalsClustersCounters[asuint(uint4(fxo_tmp_ssa_s11.x, fxo_tmp_ssa_s11.x, fxo_tmp_ssa_s11.x, fxo_tmp_ssa_s11.x)).x]).xxxx.xxxx));
    r0.x = fxo_tmp_ssa_s11.x;
    r0.y = fxo_tmp_ssa_s12.y;
    r0.z = asuint(((uint4(groupID, 0u).yyyy * uint4(fxo_tmp_ssa_s4.x, fxo_tmp_ssa_s4.x, fxo_tmp_ssa_s4.x, fxo_tmp_ssa_s4.x)) + uint4(groupID, 0u).xxxx)).z;
    if (asuint((r0.yyyy).x) != 0u) {
        uint fxo_atomic_previous_87;
        InterlockedAdd(g_gpuDecalsClustersSortingIndirectArgs[asuint(uint4(0u, 0u, 0u, 0u)).x], asuint((1u).xxxx).x, fxo_atomic_previous_87);
        r1.x = (fxo_atomic_previous_87.xxxx).x;
        g_gpuDecalsClustersSortingBuffer[asuint(r1.xxxx).x] = asuint(r0.xxxx).x;
    }
    return;
}

VS_OUTPUT fxo_entry3(VS_INPUT input)
{
    VS_OUTPUT output;
    output.sv_position0 = float4(input.position0.xy, 0.0, 1.0);
    output.texcoord0 = g_cameraDirsWS[uint(input.position0.z)].xyz
        - ((g_cameraDirsWS[2].xyz - g_cameraDirsWS[0].xyz) * g_TAAParams.x
        + (g_cameraDirsWS[1].xyz - g_cameraDirsWS[0].xyz) * g_TAAParams.y);
    output.texcoord1 = input.texcoord0;
    return output;
}

PS_OUTPUT fxo_entry4(VS_OUTPUT input)
{
    PS_OUTPUT output;
    uint2 value = uint2(ceil(g_screen.xy * 0.03125));
    uint2 value1 = uint2(floor(input.sv_position0.xy * 0.03125));
    uint value2 = value1.y * value.x + value1.x;
    uint index = 0u;
    [loop]
    for (uint index1 = g_clustersSlice.x; index1 < g_clustersSlice.y; index1++)
    {
        uint value3 = g_gpuDecalsClustersCounters[value.x * index1 * value.y + value2] & 65535u;
        bool2 condition = g_heatmapMode == uint2(1u, 2u);
        index = condition.x ? index + min(value3, 64u) : condition.y
            ? uint(max(int(value3 + 0xffffffc0u), 0) + int(index)) : index;
    }
    output.sv_target0 = float4(float(index) * float3(0.06, 0.0, 0.11), float(value2));
    return output;
}

[numthreads(1, 1, 1)]
void fxo_entry5(uint3 groupID : SV_GroupID)
{
    uint4 r0 = 0u;
    uint4 r1 = 0u;
    uint4 r2 = 0u;
    uint4 r3 = 0u;

    precise float4 fxo_tmp_precise_s1 = (float4(g_screen.x, g_screen.y, g_screen.z, g_screen.w).xyxx * float4(0.03125f, 0.03125f, 0.0f, 0.0f));
    uint4 fxo_tmp_ssa_s2 = asuint((fxo_tmp_precise_s1));
    uint4 fxo_tmp_ssa_s3 = asuint((ceil(asfloat(uint4(asuint(fxo_tmp_ssa_s2).x, asuint(fxo_tmp_ssa_s2).y, asuint(fxo_tmp_ssa_s2).x, asuint(fxo_tmp_ssa_s2).x)))));
    uint4 fxo_tmp_ssa_s4 = asuint((asfloat(uint4(asfloat(uint4(fxo_tmp_ssa_s3.x, fxo_tmp_ssa_s3.y, fxo_tmp_ssa_s3.x, fxo_tmp_ssa_s3.x))))));
    uint4 fxo_tmp_ssa_s5 = asuint((float4(asfloat(g_gpuDecalsBlockCapacity), g_gpuDecalsClusterizationFarPlane, asfloat(g_heatmapMode), 0.0f).zzzz));
    uint4 fxo_tmp_ssa_s6 = asuint(((0.0f).xxxx));
    uint4 fxo_tmp_ssa_s7 = asuint((float4(asfloat(g_clustersSlice.x), asfloat(g_clustersSlice.y), 0.0f, 0.0f).xxxx));
    r0.xy = fxo_tmp_ssa_s4.xy;
    r0.z = asuint(((uint4(groupID, 0u).yyyy * uint4(fxo_tmp_ssa_s4.x, fxo_tmp_ssa_s4.x, fxo_tmp_ssa_s4.x, fxo_tmp_ssa_s4.x)) + uint4(groupID, 0u).xxxx)).z;
    r0.w = fxo_tmp_ssa_s5.w;
    r1.x = fxo_tmp_ssa_s6.x;
    r2.x = fxo_tmp_ssa_s7.x;
    while (true) {
        r2.y = asuint((asfloat(((asuint(r2.xxxx) >= asuint(asuint(float4(asfloat(g_clustersSlice.x), asfloat(g_clustersSlice.y), 0.0f, 0.0f).yyyy)))) ? 0xffffffffu : 0u))).y;
        if (asuint((r2.yyyy).x) != 0u) {
            break;
        }
        r2.y = ((r0.xxxx * r2.xxxx)).y;
        r2.y = (((r2.yyyy * r0.yyyy) + r0.zzzz)).y;
        r2.y = asuint((asfloat(g_gpuDecalsClustersCounters[asuint(r2.yyyy).x]).xxxx.xxxx)).y;
        r2.z = ((r2.yyyy & (65535u).xxxx)).z;
        r2.w = ((uint4)(min(asuint(r2.zzzz), asuint((64u).xxxx)))).w;
        r3.xy = asuint((asfloat(((asint(r0.wwww) == asint(uint4(1u, 2u, 0u, 0u)))) ? 0xffffffffu : 0u))).xy;
        r2.y = (asint((r2.zzzz + (4294967232u).xxxx))).y;
        r2.y = ((uint4)(asuint(max(asint(r2.yyyy), asint((0u).xxxx))))).y;
        r2.yw = (asint((r1.xxxx + r2.yyyw))).yw;
        r2.y = asuint((asuint(asfloat(r3.yyyy)) != 0u ? asfloat(r2.yyyy) : asfloat(r1.xxxx))).y;
        r1.x = asuint((asuint(asfloat(r3.xxxx)) != 0u ? asfloat(r2.wwww) : asfloat(r2.yyyy))).x;
        r2.x = (asint((r2.xxxx + (1u).xxxx))).x;
    }
    if (asuint((r1.xxxx).x) != 0u) {
        r0.x = (asint((uint4(groupID, 0u).yyyy + (1u).xxxx))).x;
        r2.x = asuint((float4(uint4(groupID, 0u).xxxx))).x;
        r2.y = asuint((float4(r0.xxxx))).y;
        precise float4 fxo_tmp_precise_s8 = (asfloat(r2.xyxx) * float4(g_screen.x, g_screen.y, g_screen.z, g_screen.w).zwzz);
        uint4 fxo_tmp_ssa_s9 = asuint((fxo_tmp_precise_s8));
        r0.xy = fxo_tmp_ssa_s9.xy;
        precise float4 fxo_tmp_precise_s10 = mad(asfloat(r0.xyxx), float4(32.0f, 32.0f, 0.0f, 0.0f), (-float4(g_TAAParams.x, g_TAAParams.y, g_TAAParams.z, g_TAAParams.w).xyxx));
        uint4 fxo_tmp_ssa_s11 = asuint((fxo_tmp_precise_s10));
        r0.xy = fxo_tmp_ssa_s11.xy;
        precise float4 fxo_tmp_precise_s12 = (asfloat(r0.yyyy) * float4(g_worldReconstructionMat[1][0], g_worldReconstructionMat[1][1], g_worldReconstructionMat[1][2], g_worldReconstructionMat[1][3]));
        r2.xyzw = asuint((fxo_tmp_precise_s12)).xyzw;
        precise float4 fxo_tmp_precise_s13 = mad(asfloat(r0.xxxx), float4(g_worldReconstructionMat[0][0], g_worldReconstructionMat[0][1], g_worldReconstructionMat[0][2], g_worldReconstructionMat[0][3]), asfloat(r2));
        r0.xyzw = asuint((fxo_tmp_precise_s13)).xyzw;
        precise float4 fxo_tmp_precise_s14 = mad(float4(g_worldReconstructionMat[2][0], g_worldReconstructionMat[2][1], g_worldReconstructionMat[2][2], g_worldReconstructionMat[2][3]), float4(999.99994f, 999.99994f, 999.99994f, 999.99994f), asfloat(r0));
        r0.xyzw = asuint((fxo_tmp_precise_s14)).xyzw;
        precise float4 fxo_tmp_precise_s15 = (asfloat(r0) + float4(g_worldReconstructionMat[3][0], g_worldReconstructionMat[3][1], g_worldReconstructionMat[3][2], g_worldReconstructionMat[3][3]));
        r0.xyzw = asuint((fxo_tmp_precise_s15)).xyzw;
        precise float4 fxo_tmp_precise_s16 = (asfloat(r0.xyzx) / asfloat(r0.wwww));
        uint4 fxo_tmp_ssa_s17 = asuint((fxo_tmp_precise_s16));
        r0.xyz = fxo_tmp_ssa_s17.xyz;
        precise float4 fxo_tmp_precise_s18 = ((1024.0f).xxxx / float4(g_screen.x, g_screen.y, g_screen.z, g_screen.w).yyyy);
        uint4 fxo_tmp_ssa_s19 = asuint((fxo_tmp_precise_s18));
        r2.x = fxo_tmp_ssa_s19.x;
        precise float4 fxo_tmp_precise_s20 = (asfloat(r2.xxxx) * float4(g_lodCameraPos.x, g_lodCameraPos.y, g_lodCameraPos.z, g_lodCameraPos.w).wwww);
        uint4 fxo_tmp_ssa_s21 = asuint((fxo_tmp_precise_s20));
        r2.x = fxo_tmp_ssa_s21.x;
        precise float4 fxo_tmp_precise_s22 = (asfloat(r2.xxxx) * (0.5f).xxxx);
        uint4 fxo_tmp_ssa_s23 = asuint((fxo_tmp_precise_s22));
        r0.w = fxo_tmp_ssa_s23.w;
        uint fxo_atomic_previous_304;
        InterlockedAdd(g_gpuDebugNumbersIndirectArgs[asuint((0u).xxxx).x], asuint((6u).xxxx).x, fxo_atomic_previous_304);
        r2.x = (fxo_atomic_previous_304.xxxx).x;
        const uint4 fxo_dividend_313 = asuint(asfloat(r2.xxxx));
        const uint4 fxo_divisor_313 = asuint((6u).xxxx);
        const uint4 fxo_safe_divisor_313 = max(fxo_divisor_313, 1u);
        r2.x = (fxo_dividend_313 / fxo_divisor_313).x;
        g_gpuDebugNumbers[asuint(r2.xxxx).x].words[(asuint((0u).xxxx).x >> 2u) + 0u] = asuint(r0.xyzw).x;
        g_gpuDebugNumbers[asuint(r2.xxxx).x].words[(asuint((0u).xxxx).x >> 2u) + 1u] = asuint(r0.xyzw).y;
        g_gpuDebugNumbers[asuint(r2.xxxx).x].words[(asuint((0u).xxxx).x >> 2u) + 2u] = asuint(r0.xyzw).z;
        g_gpuDebugNumbers[asuint(r2.xxxx).x].words[(asuint((0u).xxxx).x >> 2u) + 3u] = asuint(r0.xyzw).w;
        r1.yzw = asuint((float4(0.0f, 0.0f, asfloat(255u), asfloat(4294967295u)))).yzw;
        g_gpuDebugNumbers[asuint(r2.xxxx).x].words[(asuint((16u).xxxx).x >> 2u) + 0u] = asuint(r1.xyzw).x;
        g_gpuDebugNumbers[asuint(r2.xxxx).x].words[(asuint((16u).xxxx).x >> 2u) + 1u] = asuint(r1.xyzw).y;
        g_gpuDebugNumbers[asuint(r2.xxxx).x].words[(asuint((16u).xxxx).x >> 2u) + 2u] = asuint(r1.xyzw).z;
        g_gpuDebugNumbers[asuint(r2.xxxx).x].words[(asuint((16u).xxxx).x >> 2u) + 3u] = asuint(r1.xyzw).w;
        uint fxo_atomic_previous_347;
        InterlockedExchange(g_gpuDebugNumbersIndirectArgs[asuint((1u).xxxx).x], asuint((1u).xxxx).x, fxo_atomic_previous_347);
        r0.x = (fxo_atomic_previous_347.xxxx).x;
    }
    return;
}

technique Clear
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
        ComputeShader = compile cs_5_0 fxo_entry0();
    }
}

technique Clusterization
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
        ComputeShader = compile cs_5_0 fxo_entry1();
    }
}

technique Collect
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

technique Heatmap
{
    pass Main
    {
        RenderState = RenderState
        {
            BlendEnable = true;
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
        VertexShader = compile vs_5 fxo_entry3();
        PixelShader = compile ps_5 fxo_entry4();
    }
}

technique Tooltip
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
        ComputeShader = compile cs_5_0 fxo_entry5();
    }
}

