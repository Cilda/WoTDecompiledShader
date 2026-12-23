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
float4 g_gpuDebugMousePosition;
uint g_gpuDecalsBlockCapacity;
float g_gpuDecalsClusterizationFarPlane;
uint g_heatmapMode;
uint2 g_clustersSlice;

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

    g_gpuDecalsClustersSortingIndirectArgs[asuint((0.0f).xxxx).x] = asuint((0.0f).xxxx).x;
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

    r0.xy = asuint((asfloat(uint4(g_gpuDecalsReceivers[asuint(asfloat(uint4(groupID, 0u)).xxxx).x].words[(asuint((0.0f).xxxx).x >> 2u) + 0u], g_gpuDecalsReceivers[asuint(asfloat(uint4(groupID, 0u)).xxxx).x].words[(asuint((0.0f).xxxx).x >> 2u) + 1u], g_gpuDecalsReceivers[asuint(asfloat(uint4(groupID, 0u)).xxxx).x].words[(asuint((0.0f).xxxx).x >> 2u) + 0u], g_gpuDecalsReceivers[asuint(asfloat(uint4(groupID, 0u)).xxxx).x].words[(asuint((0.0f).xxxx).x >> 2u) + 0u])))).xy;
    r0.xy = asuint((asfloat((asint(asfloat(r0.yxyy)) == asint(float4(0.0f, 0.0f, 0.0f, 0.0f))) ? 0xffffffffu : 0u))).xy;
    r0.x = asuint((asfloat(asuint(asfloat(r0.yyyy)) | asuint(asfloat(r0.xxxx))))).x;
    if (asuint((asfloat(r0.xxxx)).x) != 0u) {
        return;
    }
    precise float4 fxo_shader_fxo_precise_739 = float4(g_farNearPlane.x, g_farNearPlane.y, g_farNearPlane.z, g_farNearPlane.w).yyyy + float4(0.01f, 0.1f, 0.0f, 0.0f);
    r0.xy = asuint((fxo_shader_fxo_precise_739)).xy;
    precise float4 fxo_shader_fxo_precise_934 = mad(float4(g_cameraDir.x, g_cameraDir.y, g_cameraDir.z, 0.0f).xxyz, asfloat(r0.xxxx), float4(g_cameraPos.x, g_cameraPos.y, g_cameraPos.z, g_cameraPos.w).xxyz);
    r0.xzw = asuint((fxo_shader_fxo_precise_934)).xzw;
    r1.x = asuint(((1.0f / float4(asfloat(g_gpuDecalsBlockCapacity), g_gpuDecalsClusterizationFarPlane, asfloat(g_heatmapMode), 0.0f).yyyy))).x;
    precise float4 fxo_shader_fxo_precise_1322 = float4(g_screen.x, g_screen.y, g_screen.z, g_screen.w).xxyx * float4(0.0f, 0.03125f, 0.03125f, 0.0f);
    r1.yz = asuint((fxo_shader_fxo_precise_1322)).yz;
    precise float4 fxo_shader_fxo_precise_1498 = mad(float4(g_cameraDir.x, g_cameraDir.y, g_cameraDir.z, 0.0f).xyzx, asfloat(r0.yyyy), float4(g_cameraPos.x, g_cameraPos.y, g_cameraPos.z, g_cameraPos.w).xyzx);
    r2.xyz = asuint((fxo_shader_fxo_precise_1498)).xyz;
    r3.xy = asuint((ceil(asfloat(r1.yzyy)))).xy;
    r3.xy = asuint((asfloat(uint4(asfloat(r3.xyxx))))).xy;
    r4.xy = asuint((float4(r3.xyxx))).xy;
    r4.z = asuint(((16.0f).xxxx)).z;
    uint4 fxo_shader_fxo_mul_left_1929 = asuint(asfloat(r3.yyyy));
    uint4 fxo_shader_fxo_mul_right_1929 = asuint(asfloat(r3.xxxx));
    uint4 fxo_shader_fxo_mul_partial_low_1929 = (fxo_shader_fxo_mul_left_1929 & 0xffffu) * (fxo_shader_fxo_mul_right_1929 & 0xffffu);
    uint4 fxo_shader_fxo_mul_partial_high_left_1929 = (fxo_shader_fxo_mul_left_1929 >> 16) * (fxo_shader_fxo_mul_right_1929 & 0xffffu);
    uint4 fxo_shader_fxo_mul_partial_high_right_1929 = (fxo_shader_fxo_mul_left_1929 & 0xffffu) * (fxo_shader_fxo_mul_right_1929 >> 16);
    uint4 fxo_shader_fxo_mul_carry_1929 = (fxo_shader_fxo_mul_partial_low_1929 >> 16) + (fxo_shader_fxo_mul_partial_high_left_1929 & 0xffffu) + (fxo_shader_fxo_mul_partial_high_right_1929 & 0xffffu);
    uint4 fxo_shader_fxo_mul_low_1929 = (fxo_shader_fxo_mul_partial_low_1929 & 0xffffu) | (fxo_shader_fxo_mul_carry_1929 << 16);
    uint4 fxo_shader_fxo_mul_high_1929 = (fxo_shader_fxo_mul_left_1929 >> 16) * (fxo_shader_fxo_mul_right_1929 >> 16) + (fxo_shader_fxo_mul_partial_high_left_1929 >> 16) + (fxo_shader_fxo_mul_partial_high_right_1929 >> 16) + (fxo_shader_fxo_mul_carry_1929 >> 16);
    fxo_shader_fxo_mul_high_1929 -= ((asint(fxo_shader_fxo_mul_left_1929) < 0) ? fxo_shader_fxo_mul_right_1929 : (0u).xxxx) + ((asint(fxo_shader_fxo_mul_right_1929) < 0) ? fxo_shader_fxo_mul_left_1929 : (0u).xxxx);
    r0.y = (fxo_shader_fxo_mul_low_1929).y;
    r5.yzw = asuint((float4(0.0f, 1e+05f, 1e+05f, -1e+05f))).yzw;
    r6.w = asuint(((asfloat(1u)).xxxx)).w;
    r7.yw = asuint((float4(0.0f, 0.0f, 0.0f, 0.0f))).yw;
    r1.w = asuint((asfloat(groupIndex.xxxx))).w;
    while (true) {
        r2.w = asuint((asfloat((asuint(asfloat(r1.wwww)) >= asuint(float4(asfloat(g_gpuDecalsBlockCapacity), g_gpuDecalsClusterizationFarPlane, asfloat(g_heatmapMode), 0.0f).xxxx)) ? 0xffffffffu : 0u))).w;
        if (asuint((asfloat(r2.wwww)).x) != 0u) {
            break;
        }
        r2.w = (asuint(asfloat(uint4(groupID, 0u)).xxxx) * asuint(float4(asfloat(g_gpuDecalsBlockCapacity), g_gpuDecalsClusterizationFarPlane, asfloat(g_heatmapMode), 0.0f).xxxx) + r1.wwww).w;
        r3.z = asuint((asfloat(uint4(g_gpuDecalsGeneralBuffer[asuint(asfloat(r2.wwww)).x].words[(asuint((0.0f).xxxx).x >> 2u) + 0u], g_gpuDecalsGeneralBuffer[asuint(asfloat(r2.wwww)).x].words[(asuint((0.0f).xxxx).x >> 2u) + 0u], g_gpuDecalsGeneralBuffer[asuint(asfloat(r2.wwww)).x].words[(asuint((0.0f).xxxx).x >> 2u) + 0u], g_gpuDecalsGeneralBuffer[asuint(asfloat(r2.wwww)).x].words[(asuint((0.0f).xxxx).x >> 2u) + 0u])))).z;
        if (asuint((asfloat(r3.zzzz)).x) == 0u) {
            r3.z = (r1.wwww + (32u).xxxx).z;
            r1.w = asuint((asfloat(r3.zzzz))).w;
            continue;
        }
        r8.xyz = asuint((asfloat(uint4(g_gpuDecalsTransformBuffer[asuint(asfloat(r2.wwww)).x].words[(asuint((0.0f).xxxx).x >> 2u) + 0u], g_gpuDecalsTransformBuffer[asuint(asfloat(r2.wwww)).x].words[(asuint((0.0f).xxxx).x >> 2u) + 1u], g_gpuDecalsTransformBuffer[asuint(asfloat(r2.wwww)).x].words[(asuint((0.0f).xxxx).x >> 2u) + 2u], g_gpuDecalsTransformBuffer[asuint(asfloat(r2.wwww)).x].words[(asuint((0.0f).xxxx).x >> 2u) + 0u])))).xyz;
        r9.xyzw = asuint((asfloat(uint4(g_gpuDecalsTransformBuffer[asuint(asfloat(r2.wwww)).x].words[(asuint((asfloat(16u)).xxxx).x >> 2u) + 0u], g_gpuDecalsTransformBuffer[asuint(asfloat(r2.wwww)).x].words[(asuint((asfloat(16u)).xxxx).x >> 2u) + 1u], g_gpuDecalsTransformBuffer[asuint(asfloat(r2.wwww)).x].words[(asuint((asfloat(16u)).xxxx).x >> 2u) + 2u], g_gpuDecalsTransformBuffer[asuint(asfloat(r2.wwww)).x].words[(asuint((asfloat(16u)).xxxx).x >> 2u) + 3u])))).xyzw;
        r10.xyz = asuint((asfloat(uint4(g_gpuDecalsTransformBuffer[asuint(asfloat(r2.wwww)).x].words[(asuint((asfloat(32u)).xxxx).x >> 2u) + 0u], g_gpuDecalsTransformBuffer[asuint(asfloat(r2.wwww)).x].words[(asuint((asfloat(32u)).xxxx).x >> 2u) + 1u], g_gpuDecalsTransformBuffer[asuint(asfloat(r2.wwww)).x].words[(asuint((asfloat(32u)).xxxx).x >> 2u) + 2u], g_gpuDecalsTransformBuffer[asuint(asfloat(r2.wwww)).x].words[(asuint((asfloat(32u)).xxxx).x >> 2u) + 0u])))).xyz;
        precise float4 fxo_shader_fxo_precise_5644 = asfloat(r9.xwyx) * asfloat(r9.xxyx);
        r11.xyz = asuint((fxo_shader_fxo_precise_5644)).xyz;
        precise float4 fxo_shader_fxo_precise_5775 = asfloat(r9.wwwz) * asfloat(r9.yyyx);
        r3.zw = asuint((fxo_shader_fxo_precise_5775)).zw;
        precise float4 fxo_shader_fxo_precise_5903 = asfloat(r9.wwww) * asfloat(r9.zzzz);
        r4.w = asuint((fxo_shader_fxo_precise_5903)).w;
        precise float4 fxo_shader_fxo_precise_6029 = mad(asfloat(r9.xxxx), asfloat(r9.zzzz), (-asfloat(r3.zzzz)));
        r8.w = asuint((fxo_shader_fxo_precise_6029)).w;
        precise float4 fxo_shader_fxo_precise_6180 = asfloat(r8.wwww) + asfloat(r8.wwww);
        r12.x = asuint((fxo_shader_fxo_precise_6180)).x;
        precise float4 fxo_shader_fxo_precise_6307 = mad(asfloat(r9.yzzy), asfloat(r9.zzzz), asfloat(r11.yxzy));
        r13.xyz = asuint((fxo_shader_fxo_precise_6307)).xyz;
        precise float4 fxo_shader_fxo_precise_6461 = asfloat(r11.zzzz) + asfloat(r11.xxxx);
        r8.w = asuint((fxo_shader_fxo_precise_6461)).w;
        precise float4 fxo_shader_fxo_precise_6589 = mad((-asfloat(r8.wwww)), (2.0f).xxxx, (1.0f).xxxx);
        r12.z = asuint((fxo_shader_fxo_precise_6589)).z;
        precise float4 fxo_shader_fxo_precise_6731 = mad(asfloat(r9.xxxx), asfloat(r9.yyyy), asfloat(r4.wwww));
        r8.w = asuint((fxo_shader_fxo_precise_6731)).w;
        precise float4 fxo_shader_fxo_precise_6879 = asfloat(r8.wwww) + asfloat(r8.wwww);
        r14.x = asuint((fxo_shader_fxo_precise_6879)).x;
        precise float4 fxo_shader_fxo_precise_7006 = asfloat(r13.xxxx) + asfloat(r13.xxxx);
        r12.y = asuint((fxo_shader_fxo_precise_7006)).y;
        precise float4 fxo_shader_fxo_precise_7135 = mad(asfloat(r9.yyyy), asfloat(r9.zzzz), (-asfloat(r11.yyyy)));
        r8.w = asuint((fxo_shader_fxo_precise_7135)).w;
        precise float4 fxo_shader_fxo_precise_7287 = asfloat(r8.wwww) + asfloat(r8.wwww);
        r14.z = asuint((fxo_shader_fxo_precise_7287)).z;
        precise float4 fxo_shader_fxo_precise_7414 = mad((-asfloat(r13.yzyy)), float4(2.0f, 2.0f, 0.0f, 0.0f), float4(1.0f, 1.0f, 0.0f, 0.0f));
        r11.xy = asuint((fxo_shader_fxo_precise_7414)).xy;
        precise float4 fxo_shader_fxo_precise_7597 = mad(asfloat(r9.xxxx), asfloat(r9.yyyy), (-asfloat(r4.wwww)));
        r4.w = asuint((fxo_shader_fxo_precise_7597)).w;
        precise float4 fxo_shader_fxo_precise_7748 = asfloat(r4.wwww) + asfloat(r4.wwww);
        r11.z = asuint((fxo_shader_fxo_precise_7748)).z;
        precise float4 fxo_shader_fxo_precise_7875 = asfloat(r3.zzzz) + asfloat(r3.wwww);
        r3.z = asuint((fxo_shader_fxo_precise_7875)).z;
        precise float4 fxo_shader_fxo_precise_8001 = asfloat(r3.zzzz) + asfloat(r3.zzzz);
        r11.w = asuint((fxo_shader_fxo_precise_8001)).w;
        precise float4 fxo_shader_fxo_precise_8128 = asfloat(r10.xyzx) * float4(0.5f, 0.5f, 0.5f, 0.0f);
        r9.xyz = asuint((fxo_shader_fxo_precise_8128)).xyz;
        precise float4 fxo_shader_fxo_precise_8273 = asfloat(r9.xxxx) * asfloat(r11.yzwy);
        r10.xyz = asuint((fxo_shader_fxo_precise_8273)).xyz;
        r14.y = asuint((asfloat(r11.xxxx))).y;
        precise float4 fxo_shader_fxo_precise_8452 = asfloat(r9.yyyy) * asfloat(r14.xyzx);
        r13.xyz = asuint((fxo_shader_fxo_precise_8452)).xyz;
        precise float4 fxo_shader_fxo_precise_8584 = asfloat(r9.zzzz) * asfloat(r12.xyzx);
        r15.xyz = asuint((fxo_shader_fxo_precise_8584)).xyz;
        precise float4 fxo_shader_fxo_precise_8716 = asfloat(r0.xzwx) + (-asfloat(r8.xyzx));
        r16.xyz = asuint((fxo_shader_fxo_precise_8716)).xyz;
        r3.z = asuint((dot(asfloat(r16.xyzx).xyz, asfloat(r11.yzwy).xyz).xxxx)).z;
        r3.z = asuint((max((-asfloat(r9.xxxx)), asfloat(r3.zzzz)))).z;
        r3.w = asuint((dot(asfloat(r16.xyzx).xyz, asfloat(r14.xyzx).xyz).xxxx)).w;
        r3.w = asuint((max((-asfloat(r9.yyyy)), asfloat(r3.wwww)))).w;
        r3.zw = asuint((min(asfloat(r9.xxxy), asfloat(r3.zzzw)))).zw;
        r4.w = asuint((dot(asfloat(r16.xyzx).xyz, asfloat(r12.xyzx).xyz).xxxx)).w;
        r4.w = asuint((max((-asfloat(r9.zzzz)), asfloat(r4.wwww)))).w;
        r4.w = asuint((min(asfloat(r9.zzzz), asfloat(r4.wwww)))).w;
        precise float4 fxo_shader_fxo_precise_9450 = mad(asfloat(r3.zzzz), asfloat(r11.yzwy), asfloat(r8.xyzx));
        r16.xyz = asuint((fxo_shader_fxo_precise_9450)).xyz;
        precise float4 fxo_shader_fxo_precise_9604 = mad(asfloat(r3.wwww), asfloat(r14.xyzx), asfloat(r16.xyzx));
        r16.xyz = asuint((fxo_shader_fxo_precise_9604)).xyz;
        precise float4 fxo_shader_fxo_precise_9759 = mad(asfloat(r4.wwww), asfloat(r12.xyzx), asfloat(r16.xyzx));
        r16.xyz = asuint((fxo_shader_fxo_precise_9759)).xyz;
        precise float4 fxo_shader_fxo_precise_9914 = asfloat(r16.xyzx) + (-float4(g_cameraPos.x, g_cameraPos.y, g_cameraPos.z, g_cameraPos.w).xyzx);
        r16.xyz = asuint((fxo_shader_fxo_precise_9914)).xyz;
        r3.z = asuint((dot(asfloat(r16.xyzx).xyz, asfloat(r16.xyzx).xyz).xxxx)).z;
        r3.z = asuint((sqrt(asfloat(r3.zzzz)))).z;
        precise float4 fxo_shader_fxo_precise_10238 = asfloat(r1.xxxx) * asfloat(r3.zzzz);
        r3.z = asuint((fxo_shader_fxo_precise_10238)).z;
        r5.x = asuint((min(asfloat(r3.zzzz), (1e+05f).xxxx))).x;
        precise float4 fxo_shader_fxo_precise_10429 = mad((-asfloat(r11.yzwy)), asfloat(r9.xxxx), asfloat(r8.xyzx));
        r16.xyz = asuint((fxo_shader_fxo_precise_10429)).xyz;
        precise float4 fxo_shader_fxo_precise_10588 = mad((-asfloat(r14.xyzx)), asfloat(r9.yyyy), asfloat(r16.xyzx));
        r17.xyz = asuint((fxo_shader_fxo_precise_10588)).xyz;
        precise float4 fxo_shader_fxo_precise_10748 = mad((-asfloat(r12.xyzx)), asfloat(r9.zzzz), asfloat(r17.xyzx));
        r18.xyz = asuint((fxo_shader_fxo_precise_10748)).xyz;
        precise float4 fxo_shader_fxo_precise_10908 = (-asfloat(r0.xzwx)) + asfloat(r18.xyzx);
        r19.xyz = asuint((fxo_shader_fxo_precise_10908)).xyz;
        r3.z = asuint((dot(float4(g_cameraDir.x, g_cameraDir.y, g_cameraDir.z, 0.0f).xyzx.xyz, asfloat(r19.xyzx).xyz).xxxx)).z;
        r3.z = asuint((asfloat(((0.0f).xxxx < asfloat(r3.zzzz)) ? 0xffffffffu : 0u))).z;
        precise float4 fxo_shader_fxo_precise_11262 = asfloat(r18.yyyy) * float4(g_jitteredViewProjMat[1][0], g_jitteredViewProjMat[1][1], g_jitteredViewProjMat[1][2], g_jitteredViewProjMat[1][3]).xywx;
        r19.xyz = asuint((fxo_shader_fxo_precise_11262)).xyz;
        precise float4 fxo_shader_fxo_precise_11507 = mad(asfloat(r18.xxxx), float4(g_jitteredViewProjMat[0][0], g_jitteredViewProjMat[0][1], g_jitteredViewProjMat[0][2], g_jitteredViewProjMat[0][3]).xywx, asfloat(r19.xyzx));
        r19.xyz = asuint((fxo_shader_fxo_precise_11507)).xyz;
        precise float4 fxo_shader_fxo_precise_11775 = mad(asfloat(r18.zzzz), float4(g_jitteredViewProjMat[2][0], g_jitteredViewProjMat[2][1], g_jitteredViewProjMat[2][2], g_jitteredViewProjMat[2][3]).xywx, asfloat(r19.xyzx));
        r19.xyz = asuint((fxo_shader_fxo_precise_11775)).xyz;
        precise float4 fxo_shader_fxo_precise_12043 = asfloat(r19.xyzx) + float4(g_jitteredViewProjMat[3][0], g_jitteredViewProjMat[3][1], g_jitteredViewProjMat[3][2], g_jitteredViewProjMat[3][3]).xywx;
        r19.xyz = asuint((fxo_shader_fxo_precise_12043)).xyz;
        precise float4 fxo_shader_fxo_precise_12288 = asfloat(r19.xyxx) / asfloat(r19.zzzz);
        r19.xy = asuint((fxo_shader_fxo_precise_12288)).xy;
        precise float4 fxo_shader_fxo_precise_12421 = mad(asfloat(r19.xyxx), float4(0.5f, -0.5f, 0.0f, 0.0f), float4(0.5f, 0.5f, 0.0f, 0.0f));
        r19.xy = asuint((fxo_shader_fxo_precise_12421)).xy;
        precise float4 fxo_shader_fxo_precise_12603 = asfloat(r18.xyzx) + (-float4(g_cameraPos.x, g_cameraPos.y, g_cameraPos.z, g_cameraPos.w).xyzx);
        r18.xyz = asuint((fxo_shader_fxo_precise_12603)).xyz;
        r3.w = asuint((dot(asfloat(r18.xyzx).xyz, asfloat(r18.xyzx).xyz).xxxx)).w;
        r3.w = asuint((sqrt(asfloat(r3.wwww)))).w;
        precise float4 fxo_shader_fxo_precise_12929 = asfloat(r1.xxxx) * asfloat(r3.wwww);
        r19.z = asuint((fxo_shader_fxo_precise_12929)).z;
        r18.xyz = asuint((min(asfloat(r5.yyxy), asfloat(r19.xyzx)))).xyz;
        r6.xyz = asuint((max(asfloat(r19.xyzx), float4(-1e+05f, -1e+05f, -1e+05f, 0.0f)))).xyz;
        r18.w = asuint((asfloat(r6.xxxx))).w;
        r18.xyzw = asuint((asuint(asfloat(r3.zzzz)) != 0u ? asfloat(r18.xyzw) : asfloat(r5.zzxw))).xyzw;
        r19.xyz = asuint((asuint(asfloat(r3.zzzz)) != 0u ? asfloat(r6.yzwy) : float4(-1e+05f, -1e+05f, 0.0f, 0.0f))).xyz;
        precise float4 fxo_shader_fxo_precise_13486 = mad(asfloat(r11.yzwy), asfloat(r9.xxxx), asfloat(r8.xyzx));
        r6.xyz = asuint((fxo_shader_fxo_precise_13486)).xyz;
        precise float4 fxo_shader_fxo_precise_13641 = mad((-asfloat(r14.xyzx)), asfloat(r9.yyyy), asfloat(r6.xyzx));
        r11.xyz = asuint((fxo_shader_fxo_precise_13641)).xyz;
        precise float4 fxo_shader_fxo_precise_13800 = mad((-asfloat(r12.xyzx)), asfloat(r9.zzzz), asfloat(r11.xyzx));
        r20.xyz = asuint((fxo_shader_fxo_precise_13800)).xyz;
        precise float4 fxo_shader_fxo_precise_13960 = (-asfloat(r0.xzwx)) + asfloat(r20.xyzx);
        r21.xyz = asuint((fxo_shader_fxo_precise_13960)).xyz;
        r3.w = asuint((dot(float4(g_cameraDir.x, g_cameraDir.y, g_cameraDir.z, 0.0f).xyzx.xyz, asfloat(r21.xyzx).xyz).xxxx)).w;
        r3.w = asuint((asfloat(((0.0f).xxxx < asfloat(r3.wwww)) ? 0xffffffffu : 0u))).w;
        precise float4 fxo_shader_fxo_precise_14314 = asfloat(r20.yyyy) * float4(g_jitteredViewProjMat[1][0], g_jitteredViewProjMat[1][1], g_jitteredViewProjMat[1][2], g_jitteredViewProjMat[1][3]).xywx;
        r21.xyz = asuint((fxo_shader_fxo_precise_14314)).xyz;
        precise float4 fxo_shader_fxo_precise_14559 = mad(asfloat(r20.xxxx), float4(g_jitteredViewProjMat[0][0], g_jitteredViewProjMat[0][1], g_jitteredViewProjMat[0][2], g_jitteredViewProjMat[0][3]).xywx, asfloat(r21.xyzx));
        r21.xyz = asuint((fxo_shader_fxo_precise_14559)).xyz;
        precise float4 fxo_shader_fxo_precise_14827 = mad(asfloat(r20.zzzz), float4(g_jitteredViewProjMat[2][0], g_jitteredViewProjMat[2][1], g_jitteredViewProjMat[2][2], g_jitteredViewProjMat[2][3]).xywx, asfloat(r21.xyzx));
        r21.xyz = asuint((fxo_shader_fxo_precise_14827)).xyz;
        precise float4 fxo_shader_fxo_precise_15095 = asfloat(r21.xyzx) + float4(g_jitteredViewProjMat[3][0], g_jitteredViewProjMat[3][1], g_jitteredViewProjMat[3][2], g_jitteredViewProjMat[3][3]).xywx;
        r21.xyz = asuint((fxo_shader_fxo_precise_15095)).xyz;
        precise float4 fxo_shader_fxo_precise_15340 = asfloat(r21.xxxy) / asfloat(r21.zzzz);
        r9.xw = asuint((fxo_shader_fxo_precise_15340)).xw;
        precise float4 fxo_shader_fxo_precise_15472 = mad(asfloat(r9.xwxx), float4(0.5f, -0.5f, 0.0f, 0.0f), float4(0.5f, 0.5f, 0.0f, 0.0f));
        r21.xy = asuint((fxo_shader_fxo_precise_15472)).xy;
        precise float4 fxo_shader_fxo_precise_15653 = asfloat(r20.xyzx) + (-float4(g_cameraPos.x, g_cameraPos.y, g_cameraPos.z, g_cameraPos.w).xyzx);
        r20.xyz = asuint((fxo_shader_fxo_precise_15653)).xyz;
        r4.w = asuint((dot(asfloat(r20.xyzx).xyz, asfloat(r20.xyzx).xyz).xxxx)).w;
        r4.w = asuint((sqrt(asfloat(r4.wwww)))).w;
        precise float4 fxo_shader_fxo_precise_15979 = asfloat(r1.xxxx) * asfloat(r4.wwww);
        r21.z = asuint((fxo_shader_fxo_precise_15979)).z;
        r20.xyz = asuint((min(asfloat(r18.xyzx), asfloat(r21.xyzx)))).xyz;
        r19.w = asuint((asfloat(r18.wwww))).w;
        r21.xyz = asuint((max(asfloat(r19.wxyw), asfloat(r21.xyzx)))).xyz;
        r21.w = asuint((asuint(asfloat(r3.zzzz)) != 0u ? (asfloat(3u)).xxxx : (asfloat(2u)).xxxx)).w;
        r20.w = asuint((asfloat(r21.xxxx))).w;
        r18.xyzw = asuint((asuint(asfloat(r3.wwww)) != 0u ? asfloat(r20.xyzw) : asfloat(r18.xyzw))).xyzw;
        r19.xyz = asuint((asuint(asfloat(r3.wwww)) != 0u ? asfloat(r21.yzwy) : asfloat(r19.xyzx))).xyz;
        precise float4 fxo_shader_fxo_precise_16650 = mad(asfloat(r14.xyzx), asfloat(r9.yyyy), asfloat(r16.xyzx));
        r16.xyz = asuint((fxo_shader_fxo_precise_16650)).xyz;
        precise float4 fxo_shader_fxo_precise_16807 = mad((-asfloat(r12.xyzx)), asfloat(r9.zzzz), asfloat(r16.xyzx));
        r20.xyz = asuint((fxo_shader_fxo_precise_16807)).xyz;
        precise float4 fxo_shader_fxo_precise_16967 = (-asfloat(r0.xzwx)) + asfloat(r20.xyzx);
        r21.xyz = asuint((fxo_shader_fxo_precise_16967)).xyz;
        r3.z = asuint((dot(float4(g_cameraDir.x, g_cameraDir.y, g_cameraDir.z, 0.0f).xyzx.xyz, asfloat(r21.xyzx).xyz).xxxx)).z;
        r3.z = asuint((asfloat(((0.0f).xxxx < asfloat(r3.zzzz)) ? 0xffffffffu : 0u))).z;
        precise float4 fxo_shader_fxo_precise_17321 = asfloat(r20.yyyy) * float4(g_jitteredViewProjMat[1][0], g_jitteredViewProjMat[1][1], g_jitteredViewProjMat[1][2], g_jitteredViewProjMat[1][3]).xywx;
        r21.xyz = asuint((fxo_shader_fxo_precise_17321)).xyz;
        precise float4 fxo_shader_fxo_precise_17566 = mad(asfloat(r20.xxxx), float4(g_jitteredViewProjMat[0][0], g_jitteredViewProjMat[0][1], g_jitteredViewProjMat[0][2], g_jitteredViewProjMat[0][3]).xywx, asfloat(r21.xyzx));
        r21.xyz = asuint((fxo_shader_fxo_precise_17566)).xyz;
        precise float4 fxo_shader_fxo_precise_17834 = mad(asfloat(r20.zzzz), float4(g_jitteredViewProjMat[2][0], g_jitteredViewProjMat[2][1], g_jitteredViewProjMat[2][2], g_jitteredViewProjMat[2][3]).xywx, asfloat(r21.xyzx));
        r21.xyz = asuint((fxo_shader_fxo_precise_17834)).xyz;
        precise float4 fxo_shader_fxo_precise_18102 = asfloat(r21.xyzx) + float4(g_jitteredViewProjMat[3][0], g_jitteredViewProjMat[3][1], g_jitteredViewProjMat[3][2], g_jitteredViewProjMat[3][3]).xywx;
        r21.xyz = asuint((fxo_shader_fxo_precise_18102)).xyz;
        precise float4 fxo_shader_fxo_precise_18347 = asfloat(r21.xxxy) / asfloat(r21.zzzz);
        r9.xw = asuint((fxo_shader_fxo_precise_18347)).xw;
        precise float4 fxo_shader_fxo_precise_18479 = mad(asfloat(r9.xwxx), float4(0.5f, -0.5f, 0.0f, 0.0f), float4(0.5f, 0.5f, 0.0f, 0.0f));
        r21.xy = asuint((fxo_shader_fxo_precise_18479)).xy;
        precise float4 fxo_shader_fxo_precise_18660 = asfloat(r20.xyzx) + (-float4(g_cameraPos.x, g_cameraPos.y, g_cameraPos.z, g_cameraPos.w).xyzx);
        r20.xyz = asuint((fxo_shader_fxo_precise_18660)).xyz;
        r3.w = asuint((dot(asfloat(r20.xyzx).xyz, asfloat(r20.xyzx).xyz).xxxx)).w;
        r3.w = asuint((sqrt(asfloat(r3.wwww)))).w;
        precise float4 fxo_shader_fxo_precise_18986 = asfloat(r1.xxxx) * asfloat(r3.wwww);
        r21.z = asuint((fxo_shader_fxo_precise_18986)).z;
        r20.xyz = asuint((min(asfloat(r18.xyzx), asfloat(r21.xyzx)))).xyz;
        r19.w = asuint((asfloat(r18.wwww))).w;
        r21.xyz = asuint((max(asfloat(r19.wxyw), asfloat(r21.xyzx)))).xyz;
        r21.w = (r19.zzzz + (4u).xxxx).w;
        r20.w = asuint((asfloat(r21.xxxx))).w;
        r18.xyzw = asuint((asuint(asfloat(r3.zzzz)) != 0u ? asfloat(r20.xyzw) : asfloat(r18.xyzw))).xyzw;
        r19.xyz = asuint((asuint(asfloat(r3.zzzz)) != 0u ? asfloat(r21.yzwy) : asfloat(r19.xyzx))).xyz;
        precise float4 fxo_shader_fxo_precise_19611 = mad(asfloat(r14.xyzx), asfloat(r9.yyyy), asfloat(r6.xyzx));
        r6.xyz = asuint((fxo_shader_fxo_precise_19611)).xyz;
        precise float4 fxo_shader_fxo_precise_19766 = mad((-asfloat(r12.xyxz)), asfloat(r9.zzzz), asfloat(r6.xyxz));
        r9.xyw = asuint((fxo_shader_fxo_precise_19766)).xyw;
        precise float4 fxo_shader_fxo_precise_19924 = (-asfloat(r0.xzwx)) + asfloat(r9.xywx);
        r14.xyz = asuint((fxo_shader_fxo_precise_19924)).xyz;
        r3.z = asuint((dot(float4(g_cameraDir.x, g_cameraDir.y, g_cameraDir.z, 0.0f).xyzx.xyz, asfloat(r14.xyzx).xyz).xxxx)).z;
        r3.z = asuint((asfloat(((0.0f).xxxx < asfloat(r3.zzzz)) ? 0xffffffffu : 0u))).z;
        precise float4 fxo_shader_fxo_precise_20277 = asfloat(r9.yyyy) * float4(g_jitteredViewProjMat[1][0], g_jitteredViewProjMat[1][1], g_jitteredViewProjMat[1][2], g_jitteredViewProjMat[1][3]).xywx;
        r14.xyz = asuint((fxo_shader_fxo_precise_20277)).xyz;
        precise float4 fxo_shader_fxo_precise_20521 = mad(asfloat(r9.xxxx), float4(g_jitteredViewProjMat[0][0], g_jitteredViewProjMat[0][1], g_jitteredViewProjMat[0][2], g_jitteredViewProjMat[0][3]).xywx, asfloat(r14.xyzx));
        r14.xyz = asuint((fxo_shader_fxo_precise_20521)).xyz;
        precise float4 fxo_shader_fxo_precise_20788 = mad(asfloat(r9.wwww), float4(g_jitteredViewProjMat[2][0], g_jitteredViewProjMat[2][1], g_jitteredViewProjMat[2][2], g_jitteredViewProjMat[2][3]).xywx, asfloat(r14.xyzx));
        r14.xyz = asuint((fxo_shader_fxo_precise_20788)).xyz;
        precise float4 fxo_shader_fxo_precise_21055 = asfloat(r14.xyzx) + float4(g_jitteredViewProjMat[3][0], g_jitteredViewProjMat[3][1], g_jitteredViewProjMat[3][2], g_jitteredViewProjMat[3][3]).xywx;
        r14.xyz = asuint((fxo_shader_fxo_precise_21055)).xyz;
        precise float4 fxo_shader_fxo_precise_21300 = asfloat(r14.xyxx) / asfloat(r14.zzzz);
        r14.xy = asuint((fxo_shader_fxo_precise_21300)).xy;
        precise float4 fxo_shader_fxo_precise_21433 = mad(asfloat(r14.xyxx), float4(0.5f, -0.5f, 0.0f, 0.0f), float4(0.5f, 0.5f, 0.0f, 0.0f));
        r14.xy = asuint((fxo_shader_fxo_precise_21433)).xy;
        precise float4 fxo_shader_fxo_precise_21615 = asfloat(r9.xyxw) + (-float4(g_cameraPos.x, g_cameraPos.y, g_cameraPos.z, g_cameraPos.w).xyxz);
        r9.xyw = asuint((fxo_shader_fxo_precise_21615)).xyw;
        r3.w = asuint((dot(asfloat(r9.xywx).xyz, asfloat(r9.xywx).xyz).xxxx)).w;
        r3.w = asuint((sqrt(asfloat(r3.wwww)))).w;
        precise float4 fxo_shader_fxo_precise_21937 = asfloat(r1.xxxx) * asfloat(r3.wwww);
        r14.z = asuint((fxo_shader_fxo_precise_21937)).z;
        r20.xyz = asuint((min(asfloat(r14.xyzx), asfloat(r18.xyzx)))).xyz;
        r19.w = asuint((asfloat(r18.wwww))).w;
        r14.xyz = asuint((max(asfloat(r14.xyzx), asfloat(r19.wxyw)))).xyz;
        r14.w = (r19.zzzz + (8u).xxxx).w;
        r20.w = asuint((asfloat(r14.xxxx))).w;
        r18.xyzw = asuint((asuint(asfloat(r3.zzzz)) != 0u ? asfloat(r20.xyzw) : asfloat(r18.xyzw))).xyzw;
        r14.xyz = asuint((asuint(asfloat(r3.zzzz)) != 0u ? asfloat(r14.yzwy) : asfloat(r19.xyzx))).xyz;
        precise float4 fxo_shader_fxo_precise_22562 = mad(asfloat(r12.xyxz), asfloat(r9.zzzz), asfloat(r17.xyxz));
        r9.xyw = asuint((fxo_shader_fxo_precise_22562)).xyw;
        precise float4 fxo_shader_fxo_precise_22718 = (-asfloat(r0.xzwx)) + asfloat(r9.xywx);
        r17.xyz = asuint((fxo_shader_fxo_precise_22718)).xyz;
        r3.z = asuint((dot(float4(g_cameraDir.x, g_cameraDir.y, g_cameraDir.z, 0.0f).xyzx.xyz, asfloat(r17.xyzx).xyz).xxxx)).z;
        r3.z = asuint((asfloat(((0.0f).xxxx < asfloat(r3.zzzz)) ? 0xffffffffu : 0u))).z;
        precise float4 fxo_shader_fxo_precise_23071 = asfloat(r9.yyyy) * float4(g_jitteredViewProjMat[1][0], g_jitteredViewProjMat[1][1], g_jitteredViewProjMat[1][2], g_jitteredViewProjMat[1][3]).xywx;
        r17.xyz = asuint((fxo_shader_fxo_precise_23071)).xyz;
        precise float4 fxo_shader_fxo_precise_23315 = mad(asfloat(r9.xxxx), float4(g_jitteredViewProjMat[0][0], g_jitteredViewProjMat[0][1], g_jitteredViewProjMat[0][2], g_jitteredViewProjMat[0][3]).xywx, asfloat(r17.xyzx));
        r17.xyz = asuint((fxo_shader_fxo_precise_23315)).xyz;
        precise float4 fxo_shader_fxo_precise_23582 = mad(asfloat(r9.wwww), float4(g_jitteredViewProjMat[2][0], g_jitteredViewProjMat[2][1], g_jitteredViewProjMat[2][2], g_jitteredViewProjMat[2][3]).xywx, asfloat(r17.xyzx));
        r17.xyz = asuint((fxo_shader_fxo_precise_23582)).xyz;
        precise float4 fxo_shader_fxo_precise_23849 = asfloat(r17.xyzx) + float4(g_jitteredViewProjMat[3][0], g_jitteredViewProjMat[3][1], g_jitteredViewProjMat[3][2], g_jitteredViewProjMat[3][3]).xywx;
        r17.xyz = asuint((fxo_shader_fxo_precise_23849)).xyz;
        precise float4 fxo_shader_fxo_precise_24094 = asfloat(r17.xyxx) / asfloat(r17.zzzz);
        r17.xy = asuint((fxo_shader_fxo_precise_24094)).xy;
        precise float4 fxo_shader_fxo_precise_24227 = mad(asfloat(r17.xyxx), float4(0.5f, -0.5f, 0.0f, 0.0f), float4(0.5f, 0.5f, 0.0f, 0.0f));
        r17.xy = asuint((fxo_shader_fxo_precise_24227)).xy;
        precise float4 fxo_shader_fxo_precise_24409 = asfloat(r9.xyxw) + (-float4(g_cameraPos.x, g_cameraPos.y, g_cameraPos.z, g_cameraPos.w).xyxz);
        r9.xyw = asuint((fxo_shader_fxo_precise_24409)).xyw;
        r3.w = asuint((dot(asfloat(r9.xywx).xyz, asfloat(r9.xywx).xyz).xxxx)).w;
        r3.w = asuint((sqrt(asfloat(r3.wwww)))).w;
        precise float4 fxo_shader_fxo_precise_24731 = asfloat(r1.xxxx) * asfloat(r3.wwww);
        r17.z = asuint((fxo_shader_fxo_precise_24731)).z;
        r19.xyz = asuint((min(asfloat(r17.xyzx), asfloat(r18.xyzx)))).xyz;
        r14.w = asuint((asfloat(r18.wwww))).w;
        r17.xyz = asuint((max(asfloat(r14.wxyw), asfloat(r17.xyzx)))).xyz;
        r17.w = (r14.zzzz + (16u).xxxx).w;
        r19.w = asuint((asfloat(r17.xxxx))).w;
        r18.xyzw = asuint((asuint(asfloat(r3.zzzz)) != 0u ? asfloat(r19.xyzw) : asfloat(r18.xyzw))).xyzw;
        r14.xyz = asuint((asuint(asfloat(r3.zzzz)) != 0u ? asfloat(r17.yzwy) : asfloat(r14.xyzx))).xyz;
        precise float4 fxo_shader_fxo_precise_25357 = mad(asfloat(r12.xyxz), asfloat(r9.zzzz), asfloat(r11.xyxz));
        r9.xyw = asuint((fxo_shader_fxo_precise_25357)).xyw;
        precise float4 fxo_shader_fxo_precise_25513 = (-asfloat(r0.xzwx)) + asfloat(r9.xywx);
        r11.xyz = asuint((fxo_shader_fxo_precise_25513)).xyz;
        r3.z = asuint((dot(float4(g_cameraDir.x, g_cameraDir.y, g_cameraDir.z, 0.0f).xyzx.xyz, asfloat(r11.xyzx).xyz).xxxx)).z;
        r3.z = asuint((asfloat(((0.0f).xxxx < asfloat(r3.zzzz)) ? 0xffffffffu : 0u))).z;
        precise float4 fxo_shader_fxo_precise_25866 = asfloat(r9.yyyy) * float4(g_jitteredViewProjMat[1][0], g_jitteredViewProjMat[1][1], g_jitteredViewProjMat[1][2], g_jitteredViewProjMat[1][3]).xywx;
        r11.xyz = asuint((fxo_shader_fxo_precise_25866)).xyz;
        precise float4 fxo_shader_fxo_precise_26110 = mad(asfloat(r9.xxxx), float4(g_jitteredViewProjMat[0][0], g_jitteredViewProjMat[0][1], g_jitteredViewProjMat[0][2], g_jitteredViewProjMat[0][3]).xywx, asfloat(r11.xyzx));
        r11.xyz = asuint((fxo_shader_fxo_precise_26110)).xyz;
        precise float4 fxo_shader_fxo_precise_26377 = mad(asfloat(r9.wwww), float4(g_jitteredViewProjMat[2][0], g_jitteredViewProjMat[2][1], g_jitteredViewProjMat[2][2], g_jitteredViewProjMat[2][3]).xywx, asfloat(r11.xyzx));
        r11.xyz = asuint((fxo_shader_fxo_precise_26377)).xyz;
        precise float4 fxo_shader_fxo_precise_26644 = asfloat(r11.xyzx) + float4(g_jitteredViewProjMat[3][0], g_jitteredViewProjMat[3][1], g_jitteredViewProjMat[3][2], g_jitteredViewProjMat[3][3]).xywx;
        r11.xyz = asuint((fxo_shader_fxo_precise_26644)).xyz;
        precise float4 fxo_shader_fxo_precise_26889 = asfloat(r11.xyxx) / asfloat(r11.zzzz);
        r11.xy = asuint((fxo_shader_fxo_precise_26889)).xy;
        precise float4 fxo_shader_fxo_precise_27022 = mad(asfloat(r11.xyxx), float4(0.5f, -0.5f, 0.0f, 0.0f), float4(0.5f, 0.5f, 0.0f, 0.0f));
        r11.xy = asuint((fxo_shader_fxo_precise_27022)).xy;
        precise float4 fxo_shader_fxo_precise_27210 = asfloat(r9.xyxw) + (-float4(g_cameraPos.x, g_cameraPos.y, g_cameraPos.z, g_cameraPos.w).xyxz);
        r9.xyw = asuint((fxo_shader_fxo_precise_27210)).xyw;
        r3.w = asuint((dot(asfloat(r9.xywx).xyz, asfloat(r9.xywx).xyz).xxxx)).w;
        r3.w = asuint((sqrt(asfloat(r3.wwww)))).w;
        precise float4 fxo_shader_fxo_precise_27532 = asfloat(r1.xxxx) * asfloat(r3.wwww);
        r11.z = asuint((fxo_shader_fxo_precise_27532)).z;
        r17.xyz = asuint((min(asfloat(r11.xyzx), asfloat(r18.xyzx)))).xyz;
        r14.w = asuint((asfloat(r18.wwww))).w;
        r11.xyz = asuint((max(asfloat(r11.xyzx), asfloat(r14.wxyw)))).xyz;
        r11.w = (r14.zzzz + (32u).xxxx).w;
        r17.w = asuint((asfloat(r11.xxxx))).w;
        r17.xyzw = asuint((asuint(asfloat(r3.zzzz)) != 0u ? asfloat(r17.xyzw) : asfloat(r18.xyzw))).xyzw;
        r11.xyz = asuint((asuint(asfloat(r3.zzzz)) != 0u ? asfloat(r11.yzwy) : asfloat(r14.xyzx))).xyz;
        precise float4 fxo_shader_fxo_precise_28158 = mad(asfloat(r12.xyxz), asfloat(r9.zzzz), asfloat(r16.xyxz));
        r9.xyw = asuint((fxo_shader_fxo_precise_28158)).xyw;
        precise float4 fxo_shader_fxo_precise_28314 = (-asfloat(r0.xzwx)) + asfloat(r9.xywx);
        r14.xyz = asuint((fxo_shader_fxo_precise_28314)).xyz;
        r3.z = asuint((dot(float4(g_cameraDir.x, g_cameraDir.y, g_cameraDir.z, 0.0f).xyzx.xyz, asfloat(r14.xyzx).xyz).xxxx)).z;
        r3.z = asuint((asfloat(((0.0f).xxxx < asfloat(r3.zzzz)) ? 0xffffffffu : 0u))).z;
        precise float4 fxo_shader_fxo_precise_28668 = asfloat(r9.yyyy) * float4(g_jitteredViewProjMat[1][0], g_jitteredViewProjMat[1][1], g_jitteredViewProjMat[1][2], g_jitteredViewProjMat[1][3]).xywx;
        r14.xyz = asuint((fxo_shader_fxo_precise_28668)).xyz;
        precise float4 fxo_shader_fxo_precise_28912 = mad(asfloat(r9.xxxx), float4(g_jitteredViewProjMat[0][0], g_jitteredViewProjMat[0][1], g_jitteredViewProjMat[0][2], g_jitteredViewProjMat[0][3]).xywx, asfloat(r14.xyzx));
        r14.xyz = asuint((fxo_shader_fxo_precise_28912)).xyz;
        precise float4 fxo_shader_fxo_precise_29179 = mad(asfloat(r9.wwww), float4(g_jitteredViewProjMat[2][0], g_jitteredViewProjMat[2][1], g_jitteredViewProjMat[2][2], g_jitteredViewProjMat[2][3]).xywx, asfloat(r14.xyzx));
        r14.xyz = asuint((fxo_shader_fxo_precise_29179)).xyz;
        precise float4 fxo_shader_fxo_precise_29446 = asfloat(r14.xyzx) + float4(g_jitteredViewProjMat[3][0], g_jitteredViewProjMat[3][1], g_jitteredViewProjMat[3][2], g_jitteredViewProjMat[3][3]).xywx;
        r14.xyz = asuint((fxo_shader_fxo_precise_29446)).xyz;
        precise float4 fxo_shader_fxo_precise_29691 = asfloat(r14.xyxx) / asfloat(r14.zzzz);
        r14.xy = asuint((fxo_shader_fxo_precise_29691)).xy;
        precise float4 fxo_shader_fxo_precise_29824 = mad(asfloat(r14.xyxx), float4(0.5f, -0.5f, 0.0f, 0.0f), float4(0.5f, 0.5f, 0.0f, 0.0f));
        r14.xy = asuint((fxo_shader_fxo_precise_29824)).xy;
        precise float4 fxo_shader_fxo_precise_30014 = asfloat(r9.xyxw) + (-float4(g_cameraPos.x, g_cameraPos.y, g_cameraPos.z, g_cameraPos.w).xyxz);
        r9.xyw = asuint((fxo_shader_fxo_precise_30014)).xyw;
        r3.w = asuint((dot(asfloat(r9.xywx).xyz, asfloat(r9.xywx).xyz).xxxx)).w;
        r3.w = asuint((sqrt(asfloat(r3.wwww)))).w;
        precise float4 fxo_shader_fxo_precise_30336 = asfloat(r1.xxxx) * asfloat(r3.wwww);
        r14.z = asuint((fxo_shader_fxo_precise_30336)).z;
        r16.xyz = asuint((min(asfloat(r14.xyzx), asfloat(r17.xyzx)))).xyz;
        r11.w = asuint((asfloat(r17.wwww))).w;
        r14.xyz = asuint((max(asfloat(r11.wxyw), asfloat(r14.xyzx)))).xyz;
        r14.w = (r11.zzzz + (64u).xxxx).w;
        r16.w = asuint((asfloat(r14.xxxx))).w;
        r16.xyzw = asuint((asuint(asfloat(r3.zzzz)) != 0u ? asfloat(r16.xyzw) : asfloat(r17.xyzw))).xyzw;
        r11.xyz = asuint((asuint(asfloat(r3.zzzz)) != 0u ? asfloat(r14.yzwy) : asfloat(r11.xyzx))).xyz;
        precise float4 fxo_shader_fxo_precise_30962 = mad(asfloat(r12.xyzx), asfloat(r9.zzzz), asfloat(r6.xyzx));
        r6.xyz = asuint((fxo_shader_fxo_precise_30962)).xyz;
        precise float4 fxo_shader_fxo_precise_31117 = (-asfloat(r0.xzwx)) + asfloat(r6.xyzx);
        r9.xyz = asuint((fxo_shader_fxo_precise_31117)).xyz;
        r3.z = asuint((dot(float4(g_cameraDir.x, g_cameraDir.y, g_cameraDir.z, 0.0f).xyzx.xyz, asfloat(r9.xyzx).xyz).xxxx)).z;
        r3.z = asuint((asfloat(((0.0f).xxxx < asfloat(r3.zzzz)) ? 0xffffffffu : 0u))).z;
        precise float4 fxo_shader_fxo_precise_31469 = asfloat(r6.yyyy) * float4(g_jitteredViewProjMat[1][0], g_jitteredViewProjMat[1][1], g_jitteredViewProjMat[1][2], g_jitteredViewProjMat[1][3]).xywx;
        r9.xyz = asuint((fxo_shader_fxo_precise_31469)).xyz;
        precise float4 fxo_shader_fxo_precise_31712 = mad(asfloat(r6.xxxx), float4(g_jitteredViewProjMat[0][0], g_jitteredViewProjMat[0][1], g_jitteredViewProjMat[0][2], g_jitteredViewProjMat[0][3]).xywx, asfloat(r9.xyzx));
        r9.xyz = asuint((fxo_shader_fxo_precise_31712)).xyz;
        precise float4 fxo_shader_fxo_precise_31977 = mad(asfloat(r6.zzzz), float4(g_jitteredViewProjMat[2][0], g_jitteredViewProjMat[2][1], g_jitteredViewProjMat[2][2], g_jitteredViewProjMat[2][3]).xywx, asfloat(r9.xyzx));
        r9.xyz = asuint((fxo_shader_fxo_precise_31977)).xyz;
        precise float4 fxo_shader_fxo_precise_32242 = asfloat(r9.xyzx) + float4(g_jitteredViewProjMat[3][0], g_jitteredViewProjMat[3][1], g_jitteredViewProjMat[3][2], g_jitteredViewProjMat[3][3]).xywx;
        r9.xyz = asuint((fxo_shader_fxo_precise_32242)).xyz;
        precise float4 fxo_shader_fxo_precise_32485 = asfloat(r9.xyxx) / asfloat(r9.zzzz);
        r9.xy = asuint((fxo_shader_fxo_precise_32485)).xy;
        precise float4 fxo_shader_fxo_precise_32615 = mad(asfloat(r9.xyxx), float4(0.5f, -0.5f, 0.0f, 0.0f), float4(0.5f, 0.5f, 0.0f, 0.0f));
        r9.xy = asuint((fxo_shader_fxo_precise_32615)).xy;
        precise float4 fxo_shader_fxo_precise_32803 = asfloat(r6.xyzx) + (-float4(g_cameraPos.x, g_cameraPos.y, g_cameraPos.z, g_cameraPos.w).xyzx);
        r6.xyz = asuint((fxo_shader_fxo_precise_32803)).xyz;
        r3.w = asuint((dot(asfloat(r6.xyzx).xyz, asfloat(r6.xyzx).xyz).xxxx)).w;
        r3.w = asuint((sqrt(asfloat(r3.wwww)))).w;
        precise float4 fxo_shader_fxo_precise_33125 = asfloat(r1.xxxx) * asfloat(r3.wwww);
        r9.z = asuint((fxo_shader_fxo_precise_33125)).z;
        r12.xyz = asuint((min(asfloat(r9.xyzx), asfloat(r16.xyzx)))).xyz;
        r11.w = asuint((asfloat(r16.wwww))).w;
        r9.xyz = asuint((max(asfloat(r9.xyzx), asfloat(r11.wxyw)))).xyz;
        r9.w = (r11.zzzz + (128u).xxxx).w;
        r12.w = asuint((asfloat(r9.xxxx))).w;
        r12.xyzw = asuint((asuint(asfloat(r3.zzzz)) != 0u ? asfloat(r12.xyzw) : asfloat(r16.xyzw))).xyzw;
        r9.xyz = asuint((asuint(asfloat(r3.zzzz)) != 0u ? asfloat(r9.zywz) : asfloat(r11.yxzy))).xyz;
        if (asuint((asfloat(r9.zzzz)).x) != 0u) {
            r3.z = asuint((asfloat((asint(asfloat(r9.zzzz)) != asint((asfloat(255u)).xxxx)) ? 0xffffffffu : 0u))).z;
            if (asuint((asfloat(r3.zzzz)).x) != 0u) {
                precise float4 fxo_shader_fxo_precise_33957 = asfloat(r15.xyzx) + asfloat(r15.xyzx);
                r6.xyz = asuint((fxo_shader_fxo_precise_33957)).xyz;
                r3.z = asuint((dot(float4(g_cameraDir.x, g_cameraDir.y, g_cameraDir.z, 0.0f).xyzx.xyz, asfloat(r6.xyzx).xyz).xxxx)).z;
                r3.w = asuint((asfloat((abs(asfloat(r3.zzzz)) >= (1e-06f).xxxx) ? 0xffffffffu : 0u))).w;
                precise float4 fxo_shader_fxo_precise_34346 = asfloat(r10.xyzx) + asfloat(r10.xyzx);
                r11.xyz = asuint((fxo_shader_fxo_precise_34346)).xyz;
                r4.w = asuint((dot(float4(g_cameraDir.x, g_cameraDir.y, g_cameraDir.z, 0.0f).xyzx.xyz, asfloat(r11.xyzx).xyz).xxxx)).w;
                r5.x = asuint((asfloat((abs(asfloat(r4.wwww)) >= (1e-06f).xxxx) ? 0xffffffffu : 0u))).x;
                precise float4 fxo_shader_fxo_precise_34737 = asfloat(r13.xyzx) + asfloat(r13.xyzx);
                r14.xyz = asuint((fxo_shader_fxo_precise_34737)).xyz;
                r8.w = asuint((dot(float4(g_cameraDir.x, g_cameraDir.y, g_cameraDir.z, 0.0f).xyzx.xyz, asfloat(r14.xyzx).xyz).xxxx)).w;
                r10.w = asuint((asfloat((abs(asfloat(r8.wwww)) >= (1e-06f).xxxx) ? 0xffffffffu : 0u))).w;
                r16.yw = asuint((asfloat(r9.xxxy))).yw;
                r17.xy = asuint((asfloat(r12.xyxx))).xy;
                r16.xz = asuint((asfloat(r12.zzwz))).xz;
                r18.x = asuint(((0.0f).xxxx)).x;
                while (true) {
                    r11.w = asuint((asfloat((asuint(asfloat(r18.xxxx)) >= asuint((asfloat(8u)).xxxx)) ? 0xffffffffu : 0u))).w;
                    if (asuint((asfloat(r11.wwww)).x) != 0u) {
                        break;
                    }
                    r19.xyz = (r18.xxxx & uint4(1u, 2u, 4u, 0u)).xyz;
                    if (asuint((asfloat(r19.xxxx)).x) == 0u) {
                        r11.w = asuint((asfloat(asuint(asfloat(r18.xxxx)) | asuint((asfloat(1u)).xxxx)))).w;
                        r13.w = (r9.zzzz >> (r18.xxxx & 31u)).w;
                        r11.w = (r9.zzzz >> (r11.wwww & 31u)).w;
                        r11.w = asuint((asfloat(asuint(asfloat(r11.wwww)) ^ asuint(asfloat(r13.wwww))))).w;
                        r11.w = (r11.wwww & (1u).xxxx).w;
                        r18.yz = (r18.xxxx >> (uint4(0u, 1u, 2u, 0u) & 31u)).yz;
                        r20.xyz = (r18.xyzx & uint4(1u, 1u, 1u, 0u)).xyz;
                        r20.xyz = asuint((float4(asint(r20.xyzx)))).xyz;
                        precise float4 fxo_shader_fxo_precise_36377 = mad(asfloat(r20.xyzx), float4(2.0f, 2.0f, 2.0f, 0.0f), float4(-1.0f, -1.0f, -1.0f, 0.0f));
                        r20.xyz = asuint((fxo_shader_fxo_precise_36377)).xyz;
                        precise float4 fxo_shader_fxo_precise_36601 = mad(asfloat(r20.xxxx), asfloat(r10.xyzx), asfloat(r8.xyzx));
                        r21.xyz = asuint((fxo_shader_fxo_precise_36601)).xyz;
                        precise float4 fxo_shader_fxo_precise_36790 = mad(asfloat(r20.yyyy), asfloat(r13.xyxz), asfloat(r21.xyxz));
                        r20.xyw = asuint((fxo_shader_fxo_precise_36790)).xyw;
                        precise float4 fxo_shader_fxo_precise_36980 = mad(asfloat(r20.zzzz), asfloat(r15.xyzx), asfloat(r20.xywx));
                        r20.xyz = asuint((fxo_shader_fxo_precise_36980)).xyz;
                        precise float4 fxo_shader_fxo_precise_37170 = (-asfloat(r2.xyzx)) + asfloat(r20.xyzx);
                        r21.xyz = asuint((fxo_shader_fxo_precise_37170)).xyz;
                        r13.w = asuint((dot(float4(g_cameraDir.x, g_cameraDir.y, g_cameraDir.z, 0.0f).xyzx.xyz, asfloat(r21.xyzx).xyz).xxxx)).w;
                        precise float4 fxo_shader_fxo_precise_37484 = (-asfloat(r13.wwww)) / asfloat(r4.wwww);
                        r13.w = asuint((fxo_shader_fxo_precise_37484)).w;
                        r14.w = asuint((asfloat((asfloat(r13.wwww) >= (0.0f).xxxx) ? 0xffffffffu : 0u))).w;
                        r15.w = asuint((asfloat(((1.0f).xxxx >= asfloat(r13.wwww)) ? 0xffffffffu : 0u))).w;
                        r14.w = (r14.wwww & r15.wwww).w;
                        precise float4 fxo_shader_fxo_precise_37924 = mad(asfloat(r13.wwww), asfloat(r11.xyzx), asfloat(r20.xyzx));
                        r20.xyz = asuint((fxo_shader_fxo_precise_37924)).xyz;
                        precise float4 fxo_shader_fxo_precise_38114 = asfloat(r20.yyyy) * float4(g_jitteredViewProjMat[1][0], g_jitteredViewProjMat[1][1], g_jitteredViewProjMat[1][2], g_jitteredViewProjMat[1][3]).xywx;
                        r21.xyz = asuint((fxo_shader_fxo_precise_38114)).xyz;
                        precise float4 fxo_shader_fxo_precise_38391 = mad(asfloat(r20.xxxx), float4(g_jitteredViewProjMat[0][0], g_jitteredViewProjMat[0][1], g_jitteredViewProjMat[0][2], g_jitteredViewProjMat[0][3]).xywx, asfloat(r21.xyzx));
                        r21.xyz = asuint((fxo_shader_fxo_precise_38391)).xyz;
                        precise float4 fxo_shader_fxo_precise_38691 = mad(asfloat(r20.zzzz), float4(g_jitteredViewProjMat[2][0], g_jitteredViewProjMat[2][1], g_jitteredViewProjMat[2][2], g_jitteredViewProjMat[2][3]).xywx, asfloat(r21.xyzx));
                        r21.xyz = asuint((fxo_shader_fxo_precise_38691)).xyz;
                        precise float4 fxo_shader_fxo_precise_38991 = asfloat(r21.xyzx) + float4(g_jitteredViewProjMat[3][0], g_jitteredViewProjMat[3][1], g_jitteredViewProjMat[3][2], g_jitteredViewProjMat[3][3]).xywx;
                        r21.xyz = asuint((fxo_shader_fxo_precise_38991)).xyz;
                        precise float4 fxo_shader_fxo_precise_39268 = asfloat(r21.xxxy) / asfloat(r21.zzzz);
                        r19.xw = asuint((fxo_shader_fxo_precise_39268)).xw;
                        precise float4 fxo_shader_fxo_precise_39433 = mad(asfloat(r19.xwxx), float4(0.5f, -0.5f, 0.0f, 0.0f), float4(0.5f, 0.5f, 0.0f, 0.0f));
                        r21.xy = asuint((fxo_shader_fxo_precise_39433)).xy;
                        precise float4 fxo_shader_fxo_precise_39655 = asfloat(r20.xyzx) + (-float4(g_cameraPos.x, g_cameraPos.y, g_cameraPos.z, g_cameraPos.w).xyzx);
                        r20.xyz = asuint((fxo_shader_fxo_precise_39655)).xyz;
                        r13.w = asuint((dot(asfloat(r20.xyzx).xyz, asfloat(r20.xyzx).xyz).xxxx)).w;
                        r13.w = asuint((sqrt(asfloat(r13.wwww)))).w;
                        precise float4 fxo_shader_fxo_precise_40048 = asfloat(r1.xxxx) * asfloat(r13.wwww);
                        r21.z = asuint((fxo_shader_fxo_precise_40048)).z;
                        r17.z = asuint((asfloat(r16.xxxx))).z;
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
                        r17.z = asuint((asfloat(r16.xxxx))).z;
                    }
                    if (asuint((asfloat(r19.yyyy)).x) == 0u) {
                        r11.w = asuint((asfloat(asuint(asfloat(r18.xxxx)) | asuint((asfloat(2u)).xxxx)))).w;
                        r13.w = (r9.zzzz >> (r18.xxxx & 31u)).w;
                        r11.w = (r9.zzzz >> (r11.wwww & 31u)).w;
                        r11.w = asuint((asfloat(asuint(asfloat(r11.wwww)) ^ asuint(asfloat(r13.wwww))))).w;
                        r11.w = (r11.wwww & (1u).xxxx).w;
                        r18.yz = (r18.xxxx >> (uint4(0u, 1u, 2u, 0u) & 31u)).yz;
                        r19.xyw = (r18.xyxz & uint4(1u, 1u, 0u, 1u)).xyw;
                        r19.xyw = asuint((float4(asint(r19.xyxw)))).xyw;
                        precise float4 fxo_shader_fxo_precise_42003 = mad(asfloat(r19.xyxw), float4(2.0f, 2.0f, 0.0f, 2.0f), float4(-1.0f, -1.0f, 0.0f, -1.0f));
                        r19.xyw = asuint((fxo_shader_fxo_precise_42003)).xyw;
                        precise float4 fxo_shader_fxo_precise_42227 = mad(asfloat(r19.xxxx), asfloat(r10.xyzx), asfloat(r8.xyzx));
                        r20.xyz = asuint((fxo_shader_fxo_precise_42227)).xyz;
                        precise float4 fxo_shader_fxo_precise_42416 = mad(asfloat(r19.yyyy), asfloat(r13.xyzx), asfloat(r20.xyzx));
                        r20.xyz = asuint((fxo_shader_fxo_precise_42416)).xyz;
                        precise float4 fxo_shader_fxo_precise_42606 = mad(asfloat(r19.wwww), asfloat(r15.xyxz), asfloat(r20.xyxz));
                        r19.xyw = asuint((fxo_shader_fxo_precise_42606)).xyw;
                        precise float4 fxo_shader_fxo_precise_42796 = (-asfloat(r2.xyzx)) + asfloat(r19.xywx);
                        r20.xyz = asuint((fxo_shader_fxo_precise_42796)).xyz;
                        r13.w = asuint((dot(float4(g_cameraDir.x, g_cameraDir.y, g_cameraDir.z, 0.0f).xyzx.xyz, asfloat(r20.xyzx).xyz).xxxx)).w;
                        precise float4 fxo_shader_fxo_precise_43110 = (-asfloat(r13.wwww)) / asfloat(r8.wwww);
                        r13.w = asuint((fxo_shader_fxo_precise_43110)).w;
                        r14.w = asuint((asfloat((asfloat(r13.wwww) >= (0.0f).xxxx) ? 0xffffffffu : 0u))).w;
                        r15.w = asuint((asfloat(((1.0f).xxxx >= asfloat(r13.wwww)) ? 0xffffffffu : 0u))).w;
                        r14.w = (r14.wwww & r15.wwww).w;
                        precise float4 fxo_shader_fxo_precise_43550 = mad(asfloat(r13.wwww), asfloat(r14.xyxz), asfloat(r19.xyxw));
                        r19.xyw = asuint((fxo_shader_fxo_precise_43550)).xyw;
                        precise float4 fxo_shader_fxo_precise_43740 = asfloat(r19.yyyy) * float4(g_jitteredViewProjMat[1][0], g_jitteredViewProjMat[1][1], g_jitteredViewProjMat[1][2], g_jitteredViewProjMat[1][3]).xywx;
                        r20.xyz = asuint((fxo_shader_fxo_precise_43740)).xyz;
                        precise float4 fxo_shader_fxo_precise_44017 = mad(asfloat(r19.xxxx), float4(g_jitteredViewProjMat[0][0], g_jitteredViewProjMat[0][1], g_jitteredViewProjMat[0][2], g_jitteredViewProjMat[0][3]).xywx, asfloat(r20.xyzx));
                        r20.xyz = asuint((fxo_shader_fxo_precise_44017)).xyz;
                        precise float4 fxo_shader_fxo_precise_44317 = mad(asfloat(r19.wwww), float4(g_jitteredViewProjMat[2][0], g_jitteredViewProjMat[2][1], g_jitteredViewProjMat[2][2], g_jitteredViewProjMat[2][3]).xywx, asfloat(r20.xyzx));
                        r20.xyz = asuint((fxo_shader_fxo_precise_44317)).xyz;
                        precise float4 fxo_shader_fxo_precise_44617 = asfloat(r20.xyzx) + float4(g_jitteredViewProjMat[3][0], g_jitteredViewProjMat[3][1], g_jitteredViewProjMat[3][2], g_jitteredViewProjMat[3][3]).xywx;
                        r20.xyz = asuint((fxo_shader_fxo_precise_44617)).xyz;
                        precise float4 fxo_shader_fxo_precise_44894 = asfloat(r20.xyxx) / asfloat(r20.zzzz);
                        r20.xy = asuint((fxo_shader_fxo_precise_44894)).xy;
                        precise float4 fxo_shader_fxo_precise_45059 = mad(asfloat(r20.xyxx), float4(0.5f, -0.5f, 0.0f, 0.0f), float4(0.5f, 0.5f, 0.0f, 0.0f));
                        r20.xy = asuint((fxo_shader_fxo_precise_45059)).xy;
                        precise float4 fxo_shader_fxo_precise_45281 = asfloat(r19.xyxw) + (-float4(g_cameraPos.x, g_cameraPos.y, g_cameraPos.z, g_cameraPos.w).xyxz);
                        r19.xyw = asuint((fxo_shader_fxo_precise_45281)).xyw;
                        r13.w = asuint((dot(asfloat(r19.xywx).xyz, asfloat(r19.xywx).xyz).xxxx)).w;
                        r13.w = asuint((sqrt(asfloat(r13.wwww)))).w;
                        precise float4 fxo_shader_fxo_precise_45674 = asfloat(r1.xxxx) * asfloat(r13.wwww);
                        r20.z = asuint((fxo_shader_fxo_precise_45674)).z;
                        r19.xyw = asuint((min(asfloat(r17.xyxz), asfloat(r20.xyxz)))).xyw;
                        r20.xyz = asuint((max(asfloat(r16.zwyz), asfloat(r20.xyzx)))).xyz;
                        r19.xyw = asuint((asuint(asfloat(r14.wwww)) != 0u ? asfloat(r19.xyxw) : asfloat(r17.xyxz))).xyw;
                        r20.xyz = asuint((asuint(asfloat(r14.wwww)) != 0u ? asfloat(r20.xyzx) : asfloat(r16.zwyz))).xyz;
                        r19.xyw = asuint((asuint(asfloat(r10.wwww)) != 0u ? asfloat(r19.xyxw) : asfloat(r17.xyxz))).xyw;
                        r20.xyz = asuint((asuint(asfloat(r10.wwww)) != 0u ? asfloat(r20.xyzx) : asfloat(r16.zwyz))).xyz;
                        r16.yzw = asuint((asuint(asfloat(r11.wwww)) != 0u ? asfloat(r20.zzxy) : asfloat(r16.yyzw))).yzw;
                        r17.xyz = asuint((asuint(asfloat(r11.wwww)) != 0u ? asfloat(r19.xywx) : asfloat(r17.xyzx))).xyz;
                    }
                    if (asuint((asfloat(r19.zzzz)).x) == 0u) {
                        r11.w = asuint((asfloat(asuint(asfloat(r18.xxxx)) | asuint((asfloat(4u)).xxxx)))).w;
                        r13.w = (r9.zzzz >> (r18.xxxx & 31u)).w;
                        r11.w = (r9.zzzz >> (r11.wwww & 31u)).w;
                        r11.w = asuint((asfloat(asuint(asfloat(r11.wwww)) ^ asuint(asfloat(r13.wwww))))).w;
                        r11.w = (r11.wwww & (1u).xxxx).w;
                        r18.yz = (r18.xxxx >> (uint4(0u, 1u, 2u, 0u) & 31u)).yz;
                        r18.yzw = (r18.xxyz & uint4(0u, 1u, 1u, 1u)).yzw;
                        r18.yzw = asuint((float4(asint(r18.yyzw)))).yzw;
                        precise float4 fxo_shader_fxo_precise_47456 = mad(asfloat(r18.yyzw), float4(0.0f, 2.0f, 2.0f, 2.0f), float4(0.0f, -1.0f, -1.0f, -1.0f));
                        r18.yzw = asuint((fxo_shader_fxo_precise_47456)).yzw;
                        precise float4 fxo_shader_fxo_precise_47680 = mad(asfloat(r18.yyyy), asfloat(r10.xyzx), asfloat(r8.xyzx));
                        r19.xyz = asuint((fxo_shader_fxo_precise_47680)).xyz;
                        precise float4 fxo_shader_fxo_precise_47869 = mad(asfloat(r18.zzzz), asfloat(r13.xyzx), asfloat(r19.xyzx));
                        r19.xyz = asuint((fxo_shader_fxo_precise_47869)).xyz;
                        precise float4 fxo_shader_fxo_precise_48059 = mad(asfloat(r18.wwww), asfloat(r15.xxyz), asfloat(r19.xxyz));
                        r18.yzw = asuint((fxo_shader_fxo_precise_48059)).yzw;
                        precise float4 fxo_shader_fxo_precise_48249 = (-asfloat(r2.xyzx)) + asfloat(r18.yzwy);
                        r19.xyz = asuint((fxo_shader_fxo_precise_48249)).xyz;
                        r13.w = asuint((dot(float4(g_cameraDir.x, g_cameraDir.y, g_cameraDir.z, 0.0f).xyzx.xyz, asfloat(r19.xyzx).xyz).xxxx)).w;
                        precise float4 fxo_shader_fxo_precise_48563 = (-asfloat(r13.wwww)) / asfloat(r3.zzzz);
                        r13.w = asuint((fxo_shader_fxo_precise_48563)).w;
                        r14.w = asuint((asfloat((asfloat(r13.wwww) >= (0.0f).xxxx) ? 0xffffffffu : 0u))).w;
                        r15.w = asuint((asfloat(((1.0f).xxxx >= asfloat(r13.wwww)) ? 0xffffffffu : 0u))).w;
                        r14.w = (r14.wwww & r15.wwww).w;
                        precise float4 fxo_shader_fxo_precise_49003 = mad(asfloat(r13.wwww), asfloat(r6.xxyz), asfloat(r18.yyzw));
                        r18.yzw = asuint((fxo_shader_fxo_precise_49003)).yzw;
                        precise float4 fxo_shader_fxo_precise_49192 = asfloat(r18.zzzz) * float4(g_jitteredViewProjMat[1][0], g_jitteredViewProjMat[1][1], g_jitteredViewProjMat[1][2], g_jitteredViewProjMat[1][3]).xywx;
                        r19.xyz = asuint((fxo_shader_fxo_precise_49192)).xyz;
                        precise float4 fxo_shader_fxo_precise_49469 = mad(asfloat(r18.yyyy), float4(g_jitteredViewProjMat[0][0], g_jitteredViewProjMat[0][1], g_jitteredViewProjMat[0][2], g_jitteredViewProjMat[0][3]).xywx, asfloat(r19.xyzx));
                        r19.xyz = asuint((fxo_shader_fxo_precise_49469)).xyz;
                        precise float4 fxo_shader_fxo_precise_49769 = mad(asfloat(r18.wwww), float4(g_jitteredViewProjMat[2][0], g_jitteredViewProjMat[2][1], g_jitteredViewProjMat[2][2], g_jitteredViewProjMat[2][3]).xywx, asfloat(r19.xyzx));
                        r19.xyz = asuint((fxo_shader_fxo_precise_49769)).xyz;
                        precise float4 fxo_shader_fxo_precise_50069 = asfloat(r19.xyzx) + float4(g_jitteredViewProjMat[3][0], g_jitteredViewProjMat[3][1], g_jitteredViewProjMat[3][2], g_jitteredViewProjMat[3][3]).xywx;
                        r19.xyz = asuint((fxo_shader_fxo_precise_50069)).xyz;
                        precise float4 fxo_shader_fxo_precise_50346 = asfloat(r19.xyxx) / asfloat(r19.zzzz);
                        r19.xy = asuint((fxo_shader_fxo_precise_50346)).xy;
                        precise float4 fxo_shader_fxo_precise_50511 = mad(asfloat(r19.xyxx), float4(0.5f, -0.5f, 0.0f, 0.0f), float4(0.5f, 0.5f, 0.0f, 0.0f));
                        r19.xy = asuint((fxo_shader_fxo_precise_50511)).xy;
                        precise float4 fxo_shader_fxo_precise_50733 = asfloat(r18.yyzw) + (-float4(g_cameraPos.x, g_cameraPos.y, g_cameraPos.z, g_cameraPos.w).xxyz);
                        r18.yzw = asuint((fxo_shader_fxo_precise_50733)).yzw;
                        r13.w = asuint((dot(asfloat(r18.yzwy).xyz, asfloat(r18.yzwy).xyz).xxxx)).w;
                        r13.w = asuint((sqrt(asfloat(r13.wwww)))).w;
                        precise float4 fxo_shader_fxo_precise_51126 = asfloat(r1.xxxx) * asfloat(r13.wwww);
                        r19.z = asuint((fxo_shader_fxo_precise_51126)).z;
                        r18.yzw = asuint((min(asfloat(r17.xxyz), asfloat(r19.xxyz)))).yzw;
                        r19.xyz = asuint((max(asfloat(r16.zwyz), asfloat(r19.xyzx)))).xyz;
                        r18.yzw = asuint((asuint(asfloat(r14.wwww)) != 0u ? asfloat(r18.yyzw) : asfloat(r17.xxyz))).yzw;
                        r19.xyz = asuint((asuint(asfloat(r14.wwww)) != 0u ? asfloat(r19.xyzx) : asfloat(r16.zwyz))).xyz;
                        r18.yzw = asuint((asuint(asfloat(r3.wwww)) != 0u ? asfloat(r18.yyzw) : asfloat(r17.xxyz))).yzw;
                        r19.xyz = asuint((asuint(asfloat(r3.wwww)) != 0u ? asfloat(r19.xyzx) : asfloat(r16.zwyz))).xyz;
                        r16.yzw = asuint((asuint(asfloat(r11.wwww)) != 0u ? asfloat(r19.zzxy) : asfloat(r16.yyzw))).yzw;
                        r17.xyz = asuint((asuint(asfloat(r11.wwww)) != 0u ? asfloat(r18.yzwy) : asfloat(r17.xyzx))).xyz;
                        r16.x = asuint((asfloat(r17.zzzz))).x;
                    }
                    else {
                        r16.x = asuint((asfloat(r17.zzzz))).x;
                    }
                    r18.x = (r18.xxxx + (1u).xxxx).x;
                }
                r12.xy = asuint((asfloat(r17.xyxx))).xy;
                r9.xy = asuint((asfloat(r16.zwzz))).xy;
            }
            else {
                r9.w = asuint((asfloat(r12.zzzz))).w;
                r16.xy = asuint((asfloat(r9.wxww))).xy;
                r9.x = asuint((asfloat(r12.wwww))).x;
            }
        }
        else {
            r16.x = asuint((asfloat(r12.zzzz))).x;
            r16.y = asuint((asfloat(r9.xxxx))).y;
            r9.x = asuint((asfloat(r12.wwww))).x;
        }
        if (asuint((asfloat(r9.zzzz)).x) == 0u) {
            r3.z = (r1.wwww + (32u).xxxx).z;
            r1.w = asuint((asfloat(r3.zzzz))).w;
            continue;
        }
        precise float4 fxo_shader_fxo_precise_53149 = asfloat(r1.yzyy) * asfloat(r12.xyxx);
        r8.xy = asuint((fxo_shader_fxo_precise_53149)).xy;
        precise float4 fxo_shader_fxo_precise_53280 = asfloat(r1.yzyy) * asfloat(r9.xyxx);
        r6.xy = asuint((fxo_shader_fxo_precise_53280)).xy;
        precise float4 fxo_shader_fxo_precise_53410 = mad(asfloat(r16.xxxy), float4(0.0f, 0.0f, 42.0f, 42.0f), float4(0.0f, 0.0f, 1.0f, 1.0f));
        r3.zw = asuint((fxo_shader_fxo_precise_53410)).zw;
        r3.zw = asuint((log2(asfloat(r3.zzzw)))).zw;
        precise float4 fxo_shader_fxo_precise_53652 = asfloat(r3.zzzw) * float4(0.0f, 0.0f, 2.948621f, 2.948621f);
        r8.zw = asuint((fxo_shader_fxo_precise_53652)).zw;
        r6.z = asuint((asfloat(r8.wwww))).z;
        r9.xyz = asuint((min(asfloat(r6.xyzx), asfloat(r8.xyzx)))).xyz;
        r9.xyz = asuint((floor(asfloat(r9.xyzx)))).xyz;
        r9.xyz = asuint((max(asfloat(r9.xyzx), float4(0.0f, 0.0f, 0.0f, 0.0f)))).xyz;
        r9.xyz = asuint((asfloat(uint4(asfloat(r9.xyzx))))).xyz;
        r6.xyz = asuint((max(asfloat(r6.xyzx), asfloat(r8.xyzx)))).xyz;
        r6.xyz = asuint((ceil(asfloat(r6.xyzx)))).xyz;
        r6.xyz = asuint((min(asfloat(r4.xyzx), asfloat(r6.xyzx)))).xyz;
        r6.xyz = asuint((asfloat(uint4(asfloat(r6.xyzx))))).xyz;
        uint4 fxo_shader_fxo_mul_left_54392 = asuint(asfloat(r0.yyyy));
        uint4 fxo_shader_fxo_mul_right_54392 = asuint(asfloat(r9.zzzz));
        uint4 fxo_shader_fxo_mul_partial_low_54392 = (fxo_shader_fxo_mul_left_54392 & 0xffffu) * (fxo_shader_fxo_mul_right_54392 & 0xffffu);
        uint4 fxo_shader_fxo_mul_partial_high_left_54392 = (fxo_shader_fxo_mul_left_54392 >> 16) * (fxo_shader_fxo_mul_right_54392 & 0xffffu);
        uint4 fxo_shader_fxo_mul_partial_high_right_54392 = (fxo_shader_fxo_mul_left_54392 & 0xffffu) * (fxo_shader_fxo_mul_right_54392 >> 16);
        uint4 fxo_shader_fxo_mul_carry_54392 = (fxo_shader_fxo_mul_partial_low_54392 >> 16) + (fxo_shader_fxo_mul_partial_high_left_54392 & 0xffffu) + (fxo_shader_fxo_mul_partial_high_right_54392 & 0xffffu);
        uint4 fxo_shader_fxo_mul_low_54392 = (fxo_shader_fxo_mul_partial_low_54392 & 0xffffu) | (fxo_shader_fxo_mul_carry_54392 << 16);
        uint4 fxo_shader_fxo_mul_high_54392 = (fxo_shader_fxo_mul_left_54392 >> 16) * (fxo_shader_fxo_mul_right_54392 >> 16) + (fxo_shader_fxo_mul_partial_high_left_54392 >> 16) + (fxo_shader_fxo_mul_partial_high_right_54392 >> 16) + (fxo_shader_fxo_mul_carry_54392 >> 16);
        fxo_shader_fxo_mul_high_54392 -= ((asint(fxo_shader_fxo_mul_left_54392) < 0) ? fxo_shader_fxo_mul_right_54392 : (0u).xxxx) + ((asint(fxo_shader_fxo_mul_right_54392) < 0) ? fxo_shader_fxo_mul_left_54392 : (0u).xxxx);
        r3.z = (fxo_shader_fxo_mul_low_54392).z;
        r3.w = (r2.wwww << ((16u).xxxx & 31u)).w;
        r8.x = asuint((asfloat(r3.zzzz))).x;
        r8.y = asuint((asfloat(r9.zzzz))).y;
        while (true) {
            r4.w = asuint((asfloat((asuint(asfloat(r8.yyyy)) >= asuint(asfloat(r6.zzzz))) ? 0xffffffffu : 0u))).w;
            if (asuint((asfloat(r4.wwww)).x) != 0u) {
                break;
            }
            r4.w = (r9.yyyy * r3.xxxx + r8.xxxx).w;
            r10.x = asuint((asfloat(r4.wwww))).x;
            r10.y = asuint((asfloat(r9.yyyy))).y;
            while (true) {
                r5.x = asuint((asfloat((asuint(asfloat(r10.yyyy)) >= asuint(asfloat(r6.yyyy))) ? 0xffffffffu : 0u))).x;
                if (asuint((asfloat(r5.xxxx)).x) != 0u) {
                    break;
                }
                r5.x = (r9.xxxx + r10.xxxx).x;
                r11.x = asuint((asfloat(r5.xxxx))).x;
                r11.y = asuint((asfloat(r9.xxxx))).y;
                while (true) {
                    r8.z = asuint((asfloat((asuint(asfloat(r11.yyyy)) >= asuint(asfloat(r6.xxxx))) ? 0xffffffffu : 0u))).z;
                    if (asuint((asfloat(r8.zzzz)).x) != 0u) {
                        break;
                    }
                    r7.x = asuint((asfloat(r11.xxxx))).x;
                    uint fxo_shader_fxo_atomic_previous_56810;
                    InterlockedAdd(g_gpuDecalsClustersCounters[asuint(asfloat(r7.xyxx)).x], asuint((asfloat(1u)).xxxx).x, fxo_shader_fxo_atomic_previous_56810);
                    r12.x = (fxo_shader_fxo_atomic_previous_56810.xxxx).x;
                    r7.x = asuint((asfloat((asuint(asfloat(r12.xxxx)) < asuint((asfloat(64u)).xxxx)) ? 0xffffffffu : 0u))).x;
                    if (asuint((asfloat(r7.xxxx)).x) != 0u) {
                        r7.x = (r11.xxxx << ((6u).xxxx & 31u)).x;
                        r7.x = (r12.xxxx + r7.xxxx).x;
                        r7.z = (r7.xxxx >> ((1u).xxxx & 31u)).z;
                        r7.x = (r7.xxxx & (1u).xxxx).x;
                        r7.x = asuint((asuint(asfloat(r7.xxxx)) != 0u ? asfloat(r3.wwww) : asfloat(r2.wwww))).x;
                        InterlockedOr(g_gpuDecalsClusters[asuint(asfloat(r7.zwzz)).x], asuint(asfloat(r7.xxxx)).x);
                    }
                    r11.xy = (r11.xyxx + uint4(1u, 1u, 0u, 0u)).xy;
                }
                r10.y = (r10.yyyy + (1u).xxxx).y;
                r10.x = (r3.xxxx + r10.xxxx).x;
            }
            r8.y = (r8.yyyy + (1u).xxxx).y;
            r8.x = (r3.xxxx * r3.yyyy + r8.xxxx).x;
        }
        r1.w = (r1.wwww + (32u).xxxx).w;
    }
    return;
}

[numthreads(16, 1, 1)]
void fxo_entry2(uint3 groupID : SV_GroupID, uint groupIndex : SV_GroupIndex)
{
    uint4 r0 = 0u;
    uint4 r1 = 0u;

    precise float4 fxo_shader_fxo_precise_0 = float4(g_screen.x, g_screen.y, g_screen.z, g_screen.w).xyxx * float4(0.03125f, 0.03125f, 0.0f, 0.0f);
    r0.xy = asuint((fxo_shader_fxo_precise_0)).xy;
    r0.xy = asuint((ceil(asfloat(r0.xyxx)))).xy;
    r0.xy = asuint((asfloat(uint4(asfloat(r0.xyxx))))).xy;
    r0.z = (asuint(asfloat(uint4(groupID, 0u)).yyyy) * r0.xxxx + asuint(asfloat(uint4(groupID, 0u)).xxxx)).z;
    uint4 fxo_shader_fxo_mul_left_385 = asuint(asfloat(r0.xxxx));
    uint4 fxo_shader_fxo_mul_right_385 = asuint(asfloat(groupIndex.xxxx));
    uint4 fxo_shader_fxo_mul_partial_low_385 = (fxo_shader_fxo_mul_left_385 & 0xffffu) * (fxo_shader_fxo_mul_right_385 & 0xffffu);
    uint4 fxo_shader_fxo_mul_partial_high_left_385 = (fxo_shader_fxo_mul_left_385 >> 16) * (fxo_shader_fxo_mul_right_385 & 0xffffu);
    uint4 fxo_shader_fxo_mul_partial_high_right_385 = (fxo_shader_fxo_mul_left_385 & 0xffffu) * (fxo_shader_fxo_mul_right_385 >> 16);
    uint4 fxo_shader_fxo_mul_carry_385 = (fxo_shader_fxo_mul_partial_low_385 >> 16) + (fxo_shader_fxo_mul_partial_high_left_385 & 0xffffu) + (fxo_shader_fxo_mul_partial_high_right_385 & 0xffffu);
    uint4 fxo_shader_fxo_mul_low_385 = (fxo_shader_fxo_mul_partial_low_385 & 0xffffu) | (fxo_shader_fxo_mul_carry_385 << 16);
    uint4 fxo_shader_fxo_mul_high_385 = (fxo_shader_fxo_mul_left_385 >> 16) * (fxo_shader_fxo_mul_right_385 >> 16) + (fxo_shader_fxo_mul_partial_high_left_385 >> 16) + (fxo_shader_fxo_mul_partial_high_right_385 >> 16) + (fxo_shader_fxo_mul_carry_385 >> 16);
    fxo_shader_fxo_mul_high_385 -= ((asint(fxo_shader_fxo_mul_left_385) < 0) ? fxo_shader_fxo_mul_right_385 : (0u).xxxx) + ((asint(fxo_shader_fxo_mul_right_385) < 0) ? fxo_shader_fxo_mul_left_385 : (0u).xxxx);
    r0.x = (fxo_shader_fxo_mul_low_385).x;
    r0.x = (r0.xxxx * r0.yyyy + r0.zzzz).x;
    r0.y = asuint((asfloat(g_gpuDecalsClustersCounters[asuint(asfloat(r0.xxxx)).x]).xxxx.xxxx)).y;
    if (asuint((asfloat(r0.yyyy)).x) != 0u) {
        uint fxo_shader_fxo_atomic_previous_1646;
        InterlockedAdd(g_gpuDecalsClustersSortingIndirectArgs[asuint(float4(0.0f, 0.0f, 0.0f, 0.0f)).x], asuint((asfloat(1u)).xxxx).x, fxo_shader_fxo_atomic_previous_1646);
        r1.x = (fxo_shader_fxo_atomic_previous_1646.xxxx).x;
        g_gpuDecalsClustersSortingBuffer[asuint(asfloat(r1.xxxx)).x] = asuint(asfloat(r0.xxxx)).x;
    }
    return;
}

VS_OUTPUT fxo_entry3(VS_INPUT input)
{
    VS_OUTPUT output;
    float4 v0 = 0;
    float4 v1 = 0;
    float4 o0 = 0;
    float4 o1 = 0;
    float4 o2 = 0;
    uint4 r0 = 0u;
    uint4 r1 = 0u;
    float4 fxo_shader_fxo_cb_1[74];
    fxo_shader_fxo_cb_1[0] = float4(g_viewMat[0][0], g_viewMat[0][1], g_viewMat[0][2], g_viewMat[0][3]);
    fxo_shader_fxo_cb_1[1] = float4(g_viewMat[1][0], g_viewMat[1][1], g_viewMat[1][2], g_viewMat[1][3]);
    fxo_shader_fxo_cb_1[2] = float4(g_viewMat[2][0], g_viewMat[2][1], g_viewMat[2][2], g_viewMat[2][3]);
    fxo_shader_fxo_cb_1[3] = float4(g_viewMat[3][0], g_viewMat[3][1], g_viewMat[3][2], g_viewMat[3][3]);
    fxo_shader_fxo_cb_1[4] = float4(g_invViewMat[0][0], g_invViewMat[0][1], g_invViewMat[0][2], g_invViewMat[0][3]);
    fxo_shader_fxo_cb_1[5] = float4(g_invViewMat[1][0], g_invViewMat[1][1], g_invViewMat[1][2], g_invViewMat[1][3]);
    fxo_shader_fxo_cb_1[6] = float4(g_invViewMat[2][0], g_invViewMat[2][1], g_invViewMat[2][2], g_invViewMat[2][3]);
    fxo_shader_fxo_cb_1[7] = float4(g_invViewMat[3][0], g_invViewMat[3][1], g_invViewMat[3][2], g_invViewMat[3][3]);
    fxo_shader_fxo_cb_1[8] = float4(g_projMat[0][0], g_projMat[0][1], g_projMat[0][2], g_projMat[0][3]);
    fxo_shader_fxo_cb_1[9] = float4(g_projMat[1][0], g_projMat[1][1], g_projMat[1][2], g_projMat[1][3]);
    fxo_shader_fxo_cb_1[10] = float4(g_projMat[2][0], g_projMat[2][1], g_projMat[2][2], g_projMat[2][3]);
    fxo_shader_fxo_cb_1[11] = float4(g_projMat[3][0], g_projMat[3][1], g_projMat[3][2], g_projMat[3][3]);
    fxo_shader_fxo_cb_1[12] = float4(g_viewProjMat[0][0], g_viewProjMat[0][1], g_viewProjMat[0][2], g_viewProjMat[0][3]);
    fxo_shader_fxo_cb_1[13] = float4(g_viewProjMat[1][0], g_viewProjMat[1][1], g_viewProjMat[1][2], g_viewProjMat[1][3]);
    fxo_shader_fxo_cb_1[14] = float4(g_viewProjMat[2][0], g_viewProjMat[2][1], g_viewProjMat[2][2], g_viewProjMat[2][3]);
    fxo_shader_fxo_cb_1[15] = float4(g_viewProjMat[3][0], g_viewProjMat[3][1], g_viewProjMat[3][2], g_viewProjMat[3][3]);
    fxo_shader_fxo_cb_1[16] = float4(g_invViewProjMat[0][0], g_invViewProjMat[0][1], g_invViewProjMat[0][2], g_invViewProjMat[0][3]);
    fxo_shader_fxo_cb_1[17] = float4(g_invViewProjMat[1][0], g_invViewProjMat[1][1], g_invViewProjMat[1][2], g_invViewProjMat[1][3]);
    fxo_shader_fxo_cb_1[18] = float4(g_invViewProjMat[2][0], g_invViewProjMat[2][1], g_invViewProjMat[2][2], g_invViewProjMat[2][3]);
    fxo_shader_fxo_cb_1[19] = float4(g_invViewProjMat[3][0], g_invViewProjMat[3][1], g_invViewProjMat[3][2], g_invViewProjMat[3][3]);
    fxo_shader_fxo_cb_1[20] = float4(g_lastViewProjMat[0][0], g_lastViewProjMat[0][1], g_lastViewProjMat[0][2], g_lastViewProjMat[0][3]);
    fxo_shader_fxo_cb_1[21] = float4(g_lastViewProjMat[1][0], g_lastViewProjMat[1][1], g_lastViewProjMat[1][2], g_lastViewProjMat[1][3]);
    fxo_shader_fxo_cb_1[22] = float4(g_lastViewProjMat[2][0], g_lastViewProjMat[2][1], g_lastViewProjMat[2][2], g_lastViewProjMat[2][3]);
    fxo_shader_fxo_cb_1[23] = float4(g_lastViewProjMat[3][0], g_lastViewProjMat[3][1], g_lastViewProjMat[3][2], g_lastViewProjMat[3][3]);
    fxo_shader_fxo_cb_1[24] = float4(g_jitteredViewProjMat[0][0], g_jitteredViewProjMat[0][1], g_jitteredViewProjMat[0][2], g_jitteredViewProjMat[0][3]);
    fxo_shader_fxo_cb_1[25] = float4(g_jitteredViewProjMat[1][0], g_jitteredViewProjMat[1][1], g_jitteredViewProjMat[1][2], g_jitteredViewProjMat[1][3]);
    fxo_shader_fxo_cb_1[26] = float4(g_jitteredViewProjMat[2][0], g_jitteredViewProjMat[2][1], g_jitteredViewProjMat[2][2], g_jitteredViewProjMat[2][3]);
    fxo_shader_fxo_cb_1[27] = float4(g_jitteredViewProjMat[3][0], g_jitteredViewProjMat[3][1], g_jitteredViewProjMat[3][2], g_jitteredViewProjMat[3][3]);
    fxo_shader_fxo_cb_1[28] = float4(g_jitteredProjMat[0][0], g_jitteredProjMat[0][1], g_jitteredProjMat[0][2], g_jitteredProjMat[0][3]);
    fxo_shader_fxo_cb_1[29] = float4(g_jitteredProjMat[1][0], g_jitteredProjMat[1][1], g_jitteredProjMat[1][2], g_jitteredProjMat[1][3]);
    fxo_shader_fxo_cb_1[30] = float4(g_jitteredProjMat[2][0], g_jitteredProjMat[2][1], g_jitteredProjMat[2][2], g_jitteredProjMat[2][3]);
    fxo_shader_fxo_cb_1[31] = float4(g_jitteredProjMat[3][0], g_jitteredProjMat[3][1], g_jitteredProjMat[3][2], g_jitteredProjMat[3][3]);
    fxo_shader_fxo_cb_1[32] = float4(g_environmentMat[0][0], g_environmentMat[0][1], g_environmentMat[0][2], g_environmentMat[0][3]);
    fxo_shader_fxo_cb_1[33] = float4(g_environmentMat[1][0], g_environmentMat[1][1], g_environmentMat[1][2], g_environmentMat[1][3]);
    fxo_shader_fxo_cb_1[34] = float4(g_environmentMat[2][0], g_environmentMat[2][1], g_environmentMat[2][2], g_environmentMat[2][3]);
    fxo_shader_fxo_cb_1[35] = float4(g_environmentMat[3][0], g_environmentMat[3][1], g_environmentMat[3][2], g_environmentMat[3][3]);
    fxo_shader_fxo_cb_1[36] = float4(g_cameraDirsWS[0][0], g_cameraDirsWS[0][1], g_cameraDirsWS[0][2], g_cameraDirsWS[0][3]);
    fxo_shader_fxo_cb_1[37] = float4(g_cameraDirsWS[1][0], g_cameraDirsWS[1][1], g_cameraDirsWS[1][2], g_cameraDirsWS[1][3]);
    fxo_shader_fxo_cb_1[38] = float4(g_cameraDirsWS[2][0], g_cameraDirsWS[2][1], g_cameraDirsWS[2][2], g_cameraDirsWS[2][3]);
    fxo_shader_fxo_cb_1[39] = float4(g_cameraDirsWS[3][0], g_cameraDirsWS[3][1], g_cameraDirsWS[3][2], g_cameraDirsWS[3][3]);
    fxo_shader_fxo_cb_1[40] = float4(g_cameraDirsVS[0][0], g_cameraDirsVS[0][1], g_cameraDirsVS[0][2], g_cameraDirsVS[0][3]);
    fxo_shader_fxo_cb_1[41] = float4(g_cameraDirsVS[1][0], g_cameraDirsVS[1][1], g_cameraDirsVS[1][2], g_cameraDirsVS[1][3]);
    fxo_shader_fxo_cb_1[42] = float4(g_cameraDirsVS[2][0], g_cameraDirsVS[2][1], g_cameraDirsVS[2][2], g_cameraDirsVS[2][3]);
    fxo_shader_fxo_cb_1[43] = float4(g_cameraDirsVS[3][0], g_cameraDirsVS[3][1], g_cameraDirsVS[3][2], g_cameraDirsVS[3][3]);
    fxo_shader_fxo_cb_1[44] = float4(g_asmDistantIndexTexMat[0][0], g_asmDistantIndexTexMat[0][1], g_asmDistantIndexTexMat[0][2], g_asmDistantIndexTexMat[0][3]);
    fxo_shader_fxo_cb_1[45] = float4(g_asmDistantIndexTexMat[1][0], g_asmDistantIndexTexMat[1][1], g_asmDistantIndexTexMat[1][2], g_asmDistantIndexTexMat[1][3]);
    fxo_shader_fxo_cb_1[46] = float4(g_asmDistantIndexTexMat[2][0], g_asmDistantIndexTexMat[2][1], g_asmDistantIndexTexMat[2][2], g_asmDistantIndexTexMat[2][3]);
    fxo_shader_fxo_cb_1[47] = float4(g_asmDistantIndexTexMat[3][0], g_asmDistantIndexTexMat[3][1], g_asmDistantIndexTexMat[3][2], g_asmDistantIndexTexMat[3][3]);
    fxo_shader_fxo_cb_1[48] = float4(g_asmIndexTexMat[0][0], g_asmIndexTexMat[0][1], g_asmIndexTexMat[0][2], g_asmIndexTexMat[0][3]);
    fxo_shader_fxo_cb_1[49] = float4(g_asmIndexTexMat[1][0], g_asmIndexTexMat[1][1], g_asmIndexTexMat[1][2], g_asmIndexTexMat[1][3]);
    fxo_shader_fxo_cb_1[50] = float4(g_asmIndexTexMat[2][0], g_asmIndexTexMat[2][1], g_asmIndexTexMat[2][2], g_asmIndexTexMat[2][3]);
    fxo_shader_fxo_cb_1[51] = float4(g_asmIndexTexMat[3][0], g_asmIndexTexMat[3][1], g_asmIndexTexMat[3][2], g_asmIndexTexMat[3][3]);
    fxo_shader_fxo_cb_1[52] = float4(g_asmInvDistantIndexTexMat[0][0], g_asmInvDistantIndexTexMat[0][1], g_asmInvDistantIndexTexMat[0][2], g_asmInvDistantIndexTexMat[0][3]);
    fxo_shader_fxo_cb_1[53] = float4(g_asmInvDistantIndexTexMat[1][0], g_asmInvDistantIndexTexMat[1][1], g_asmInvDistantIndexTexMat[1][2], g_asmInvDistantIndexTexMat[1][3]);
    fxo_shader_fxo_cb_1[54] = float4(g_asmInvDistantIndexTexMat[2][0], g_asmInvDistantIndexTexMat[2][1], g_asmInvDistantIndexTexMat[2][2], g_asmInvDistantIndexTexMat[2][3]);
    fxo_shader_fxo_cb_1[55] = float4(g_asmInvDistantIndexTexMat[3][0], g_asmInvDistantIndexTexMat[3][1], g_asmInvDistantIndexTexMat[3][2], g_asmInvDistantIndexTexMat[3][3]);
    fxo_shader_fxo_cb_1[56] = float4(g_asmInvIndexTexMat[0][0], g_asmInvIndexTexMat[0][1], g_asmInvIndexTexMat[0][2], g_asmInvIndexTexMat[0][3]);
    fxo_shader_fxo_cb_1[57] = float4(g_asmInvIndexTexMat[1][0], g_asmInvIndexTexMat[1][1], g_asmInvIndexTexMat[1][2], g_asmInvIndexTexMat[1][3]);
    fxo_shader_fxo_cb_1[58] = float4(g_asmInvIndexTexMat[2][0], g_asmInvIndexTexMat[2][1], g_asmInvIndexTexMat[2][2], g_asmInvIndexTexMat[2][3]);
    fxo_shader_fxo_cb_1[59] = float4(g_asmInvIndexTexMat[3][0], g_asmInvIndexTexMat[3][1], g_asmInvIndexTexMat[3][2], g_asmInvIndexTexMat[3][3]);
    fxo_shader_fxo_cb_1[60] = float4(g_worldReconstructionMat[0][0], g_worldReconstructionMat[0][1], g_worldReconstructionMat[0][2], g_worldReconstructionMat[0][3]);
    fxo_shader_fxo_cb_1[61] = float4(g_worldReconstructionMat[1][0], g_worldReconstructionMat[1][1], g_worldReconstructionMat[1][2], g_worldReconstructionMat[1][3]);
    fxo_shader_fxo_cb_1[62] = float4(g_worldReconstructionMat[2][0], g_worldReconstructionMat[2][1], g_worldReconstructionMat[2][2], g_worldReconstructionMat[2][3]);
    fxo_shader_fxo_cb_1[63] = float4(g_worldReconstructionMat[3][0], g_worldReconstructionMat[3][1], g_worldReconstructionMat[3][2], g_worldReconstructionMat[3][3]);
    fxo_shader_fxo_cb_1[64] = float4(g_fogParamsView.x, g_fogParamsView.y, g_fogParamsView.z, g_fogParamsView.w);
    fxo_shader_fxo_cb_1[65] = float4(g_cameraPos.x, g_cameraPos.y, g_cameraPos.z, g_cameraPos.w);
    fxo_shader_fxo_cb_1[66] = float4(g_lastCameraPos.x, g_lastCameraPos.y, g_lastCameraPos.z, g_lastCameraPos.w);
    fxo_shader_fxo_cb_1[67] = float4(g_lodCameraPos.x, g_lodCameraPos.y, g_lodCameraPos.z, g_lodCameraPos.w);
    fxo_shader_fxo_cb_1[68] = float4(g_cameraDir.x, g_cameraDir.y, g_cameraDir.z, 0.0f);
    fxo_shader_fxo_cb_1[69] = float4(g_farNearPlane.x, g_farNearPlane.y, g_farNearPlane.z, g_farNearPlane.w);
    fxo_shader_fxo_cb_1[70] = float4(g_farPlane.x, g_farPlane.y, g_farPlane.z, g_farPlane.w);
    fxo_shader_fxo_cb_1[71] = float4(g_shadowAlgoParams.x, g_shadowAlgoParams.y, g_shadowAlgoParams.z, g_shadowAlgoParams.w);
    fxo_shader_fxo_cb_1[72] = float4(g_clipPlane.x, g_clipPlane.y, g_clipPlane.z, g_clipPlane.w);
    fxo_shader_fxo_cb_1[73] = float4(asfloat((g_clipPlaneEnable) ? 0xffffffffu : 0u), 0.0f, 0.0f, 0.0f);

    v0.xyzw = input.position0;
    v1.xy = input.texcoord0;

    o0.xy = (v0.xyxx).xy;
    o0.zw = (float4(0.0f, 0.0f, 0.0f, 1.0f)).zw;
    precise float4 fxo_shader_fxo_precise_71 = (-float4(g_cameraDirsWS[0][0], g_cameraDirsWS[0][1], g_cameraDirsWS[0][2], g_cameraDirsWS[0][3]).xyzx) + float4(g_cameraDirsWS[1][0], g_cameraDirsWS[1][1], g_cameraDirsWS[1][2], g_cameraDirsWS[1][3]).xyzx;
    r0.xyz = asuint((fxo_shader_fxo_precise_71)).xyz;
    precise float4 fxo_shader_fxo_precise_358 = asfloat(r0.xyzx) * float4(g_TAAParams.x, g_TAAParams.y, g_TAAParams.z, g_TAAParams.w).yyyy;
    r0.xyz = asuint((fxo_shader_fxo_precise_358)).xyz;
    precise float4 fxo_shader_fxo_precise_533 = (-float4(g_cameraDirsWS[0][0], g_cameraDirsWS[0][1], g_cameraDirsWS[0][2], g_cameraDirsWS[0][3]).xyzx) + float4(g_cameraDirsWS[2][0], g_cameraDirsWS[2][1], g_cameraDirsWS[2][2], g_cameraDirsWS[2][3]).xyzx;
    r1.xyz = asuint((fxo_shader_fxo_precise_533)).xyz;
    precise float4 fxo_shader_fxo_precise_822 = mad(asfloat(r1.xyzx), float4(g_TAAParams.x, g_TAAParams.y, g_TAAParams.z, g_TAAParams.w).xxxx, asfloat(r0.xyzx));
    r0.xyz = asuint((fxo_shader_fxo_precise_822)).xyz;
    r0.w = asuint((asfloat(uint4(v0.zzzz)))).w;
    precise float4 fxo_shader_fxo_precise_1067 = (-asfloat(r0.xyzx)) + fxo_shader_fxo_cb_1[(36 + asuint((asfloat(r0.wwww)).x))].xyzx;
    o1.xyz = (fxo_shader_fxo_precise_1067).xyz;
    o2.xy = (v1.xyxx).xy;
    output.sv_position0 = o0.xyzw;
    output.texcoord0 = o1.xyz;
    output.texcoord1 = o2.xy;
    return output;
}

PS_OUTPUT fxo_entry4(VS_OUTPUT input)
{
    PS_OUTPUT output;
    float4 v0 = 0;
    float4 v1 = 0;
    float4 v2 = 0;
    float4 o0 = 0;
    uint4 r0 = 0u;
    uint4 r1 = 0u;
    uint4 r2 = 0u;

    v0.xyzw = input.sv_position0;
    v1.xyz = input.texcoord0;
    v2.xy = input.texcoord1;

    precise float4 fxo_shader_fxo_precise_0 = float4(g_screen.x, g_screen.y, g_screen.z, g_screen.w).xyxx * float4(0.03125f, 0.03125f, 0.0f, 0.0f);
    r0.xy = asuint((fxo_shader_fxo_precise_0)).xy;
    r0.xy = asuint((ceil(asfloat(r0.xyxx)))).xy;
    precise float4 fxo_shader_fxo_precise_216 = v0.xxxy * float4(0.0f, 0.0f, 0.03125f, 0.03125f);
    r0.zw = asuint((fxo_shader_fxo_precise_216)).zw;
    r0.zw = asuint((floor(asfloat(r0.zzzw)))).zw;
    r0.xyzw = asuint((asfloat(uint4(asfloat(r0.xyzw))))).xyzw;
    r0.z = (r0.wwww * r0.xxxx + r0.zzzz).z;
    r0.w = asuint((float4(asfloat(g_gpuDecalsBlockCapacity), g_gpuDecalsClusterizationFarPlane, asfloat(g_heatmapMode), 0.0f).zzzz)).w;
    r1.x = asuint(((0.0f).xxxx)).x;
    r1.y = asuint((float4(asfloat(g_clustersSlice.x), asfloat(g_clustersSlice.y), 0.0f, 0.0f).xxxx)).y;
    while (true) {
        r1.z = asuint((asfloat((asuint(asfloat(r1.yyyy)) >= asuint(float4(asfloat(g_clustersSlice.x), asfloat(g_clustersSlice.y), 0.0f, 0.0f).yyyy)) ? 0xffffffffu : 0u))).z;
        if (asuint((asfloat(r1.zzzz)).x) != 0u) {
            break;
        }
        uint4 fxo_shader_fxo_mul_left_1039 = asuint(asfloat(r0.xxxx));
        uint4 fxo_shader_fxo_mul_right_1039 = asuint(asfloat(r1.yyyy));
        uint4 fxo_shader_fxo_mul_partial_low_1039 = (fxo_shader_fxo_mul_left_1039 & 0xffffu) * (fxo_shader_fxo_mul_right_1039 & 0xffffu);
        uint4 fxo_shader_fxo_mul_partial_high_left_1039 = (fxo_shader_fxo_mul_left_1039 >> 16) * (fxo_shader_fxo_mul_right_1039 & 0xffffu);
        uint4 fxo_shader_fxo_mul_partial_high_right_1039 = (fxo_shader_fxo_mul_left_1039 & 0xffffu) * (fxo_shader_fxo_mul_right_1039 >> 16);
        uint4 fxo_shader_fxo_mul_carry_1039 = (fxo_shader_fxo_mul_partial_low_1039 >> 16) + (fxo_shader_fxo_mul_partial_high_left_1039 & 0xffffu) + (fxo_shader_fxo_mul_partial_high_right_1039 & 0xffffu);
        uint4 fxo_shader_fxo_mul_low_1039 = (fxo_shader_fxo_mul_partial_low_1039 & 0xffffu) | (fxo_shader_fxo_mul_carry_1039 << 16);
        uint4 fxo_shader_fxo_mul_high_1039 = (fxo_shader_fxo_mul_left_1039 >> 16) * (fxo_shader_fxo_mul_right_1039 >> 16) + (fxo_shader_fxo_mul_partial_high_left_1039 >> 16) + (fxo_shader_fxo_mul_partial_high_right_1039 >> 16) + (fxo_shader_fxo_mul_carry_1039 >> 16);
        fxo_shader_fxo_mul_high_1039 -= ((asint(fxo_shader_fxo_mul_left_1039) < 0) ? fxo_shader_fxo_mul_right_1039 : (0u).xxxx) + ((asint(fxo_shader_fxo_mul_right_1039) < 0) ? fxo_shader_fxo_mul_left_1039 : (0u).xxxx);
        r1.z = (fxo_shader_fxo_mul_low_1039).z;
        r1.z = (r1.zzzz * r0.yyyy + r0.zzzz).z;
        r1.z = asuint((asfloat(g_gpuDecalsClustersCounters[asuint(asfloat(r1.zzzz)).x]).xxxx.xxxx)).z;
        r1.w = (r1.zzzz & (65535u).xxxx).w;
        r2.x = asuint((asfloat(min(asuint(asfloat(r1.wwww)), asuint((asfloat(64u)).xxxx))))).x;
        r2.x = (r1.xxxx + r2.xxxx).x;
        r2.yz = asuint((asfloat((asint(asfloat(r0.wwww)) == asint(float4(0.0f, asfloat(1u), asfloat(2u), 0.0f))) ? 0xffffffffu : 0u))).yz;
        r1.z = (r1.wwww + (4294967232u).xxxx).z;
        r1.z = asuint((asfloat(asuint(max(asint(asfloat(r1.zzzz)), asint((0.0f).xxxx)))))).z;
        r1.z = (r1.zzzz + r1.xxxx).z;
        r1.z = asuint((asuint(asfloat(r2.zzzz)) != 0u ? asfloat(r1.zzzz) : asfloat(r1.xxxx))).z;
        r1.x = asuint((asuint(asfloat(r2.yyyy)) != 0u ? asfloat(r2.xxxx) : asfloat(r1.zzzz))).x;
        r1.y = (r1.yyyy + (1u).xxxx).y;
    }
    r0.x = asuint((float4(r1.xxxx))).x;
    precise float4 fxo_shader_fxo_precise_3080 = asfloat(r0.xxxx) * float4(0.06f, 0.0f, 0.11f, 0.0f);
    o0.xyz = (fxo_shader_fxo_precise_3080).xyz;
    o0.w = (float4(r0.zzzz)).w;
    output.sv_target0 = o0.xyzw;
    return output;
}

[numthreads(1, 1, 1)]
void fxo_entry5(uint3 groupID : SV_GroupID)
{
    uint4 r0 = 0u;
    uint4 r1 = 0u;
    uint4 r2 = 0u;
    uint4 r3 = 0u;

    precise float4 fxo_shader_fxo_precise_0 = float4(g_screen.x, g_screen.y, g_screen.z, g_screen.w).xyxx * float4(0.03125f, 0.03125f, 0.0f, 0.0f);
    r0.xy = asuint((fxo_shader_fxo_precise_0)).xy;
    r0.xy = asuint((ceil(asfloat(r0.xyxx)))).xy;
    r0.xy = asuint((asfloat(uint4(asfloat(r0.xyxx))))).xy;
    r0.z = (asuint(asfloat(uint4(groupID, 0u)).yyyy) * r0.xxxx + asuint(asfloat(uint4(groupID, 0u)).xxxx)).z;
    r0.w = asuint((float4(asfloat(g_gpuDecalsBlockCapacity), g_gpuDecalsClusterizationFarPlane, asfloat(g_heatmapMode), 0.0f).zzzz)).w;
    r1.x = asuint(((0.0f).xxxx)).x;
    r2.x = asuint((float4(asfloat(g_clustersSlice.x), asfloat(g_clustersSlice.y), 0.0f, 0.0f).xxxx)).x;
    while (true) {
        r2.y = asuint((asfloat((asuint(asfloat(r2.xxxx)) >= asuint(float4(asfloat(g_clustersSlice.x), asfloat(g_clustersSlice.y), 0.0f, 0.0f).yyyy)) ? 0xffffffffu : 0u))).y;
        if (asuint((asfloat(r2.yyyy)).x) != 0u) {
            break;
        }
        uint4 fxo_shader_fxo_mul_left_932 = asuint(asfloat(r0.xxxx));
        uint4 fxo_shader_fxo_mul_right_932 = asuint(asfloat(r2.xxxx));
        uint4 fxo_shader_fxo_mul_partial_low_932 = (fxo_shader_fxo_mul_left_932 & 0xffffu) * (fxo_shader_fxo_mul_right_932 & 0xffffu);
        uint4 fxo_shader_fxo_mul_partial_high_left_932 = (fxo_shader_fxo_mul_left_932 >> 16) * (fxo_shader_fxo_mul_right_932 & 0xffffu);
        uint4 fxo_shader_fxo_mul_partial_high_right_932 = (fxo_shader_fxo_mul_left_932 & 0xffffu) * (fxo_shader_fxo_mul_right_932 >> 16);
        uint4 fxo_shader_fxo_mul_carry_932 = (fxo_shader_fxo_mul_partial_low_932 >> 16) + (fxo_shader_fxo_mul_partial_high_left_932 & 0xffffu) + (fxo_shader_fxo_mul_partial_high_right_932 & 0xffffu);
        uint4 fxo_shader_fxo_mul_low_932 = (fxo_shader_fxo_mul_partial_low_932 & 0xffffu) | (fxo_shader_fxo_mul_carry_932 << 16);
        uint4 fxo_shader_fxo_mul_high_932 = (fxo_shader_fxo_mul_left_932 >> 16) * (fxo_shader_fxo_mul_right_932 >> 16) + (fxo_shader_fxo_mul_partial_high_left_932 >> 16) + (fxo_shader_fxo_mul_partial_high_right_932 >> 16) + (fxo_shader_fxo_mul_carry_932 >> 16);
        fxo_shader_fxo_mul_high_932 -= ((asint(fxo_shader_fxo_mul_left_932) < 0) ? fxo_shader_fxo_mul_right_932 : (0u).xxxx) + ((asint(fxo_shader_fxo_mul_right_932) < 0) ? fxo_shader_fxo_mul_left_932 : (0u).xxxx);
        r2.y = (fxo_shader_fxo_mul_low_932).y;
        r2.y = (r2.yyyy * r0.yyyy + r0.zzzz).y;
        r2.y = asuint((asfloat(g_gpuDecalsClustersCounters[asuint(asfloat(r2.yyyy)).x]).xxxx.xxxx)).y;
        r2.z = (r2.yyyy & (65535u).xxxx).z;
        r2.w = asuint((asfloat(min(asuint(asfloat(r2.zzzz)), asuint((asfloat(64u)).xxxx))))).w;
        r3.xy = asuint((asfloat((asint(asfloat(r0.wwww)) == asint(float4(asfloat(1u), asfloat(2u), 0.0f, 0.0f))) ? 0xffffffffu : 0u))).xy;
        r2.y = (r2.zzzz + (4294967232u).xxxx).y;
        r2.y = asuint((asfloat(asuint(max(asint(asfloat(r2.yyyy)), asint((0.0f).xxxx)))))).y;
        r2.yw = (r1.xxxx + r2.yyyw).yw;
        r2.y = asuint((asuint(asfloat(r3.yyyy)) != 0u ? asfloat(r2.yyyy) : asfloat(r1.xxxx))).y;
        r1.x = asuint((asuint(asfloat(r3.xxxx)) != 0u ? asfloat(r2.wwww) : asfloat(r2.yyyy))).x;
        r2.x = (r2.xxxx + (1u).xxxx).x;
    }
    if (asuint((asfloat(r1.xxxx)).x) != 0u) {
        r0.x = (asuint(asfloat(uint4(groupID, 0u)).yyyy) + (1u).xxxx).x;
        r2.x = asuint((float4(asuint(asfloat(uint4(groupID, 0u)).xxxx)))).x;
        r2.y = asuint((float4(r0.xxxx))).y;
        precise float4 fxo_shader_fxo_precise_3103 = asfloat(r2.xyxx) * float4(g_screen.x, g_screen.y, g_screen.z, g_screen.w).zwzz;
        r0.xy = asuint((fxo_shader_fxo_precise_3103)).xy;
        precise float4 fxo_shader_fxo_precise_3274 = mad(asfloat(r0.xyxx), float4(32.0f, 32.0f, 0.0f, 0.0f), (-float4(g_TAAParams.x, g_TAAParams.y, g_TAAParams.z, g_TAAParams.w).xyxx));
        r0.xy = asuint((fxo_shader_fxo_precise_3274)).xy;
        precise float4 fxo_shader_fxo_precise_3496 = asfloat(r0.yyyy) * float4(g_worldReconstructionMat[1][0], g_worldReconstructionMat[1][1], g_worldReconstructionMat[1][2], g_worldReconstructionMat[1][3]).xyzw;
        r2.xyzw = asuint((fxo_shader_fxo_precise_3496)).xyzw;
        precise float4 fxo_shader_fxo_precise_3751 = mad(asfloat(r0.xxxx), float4(g_worldReconstructionMat[0][0], g_worldReconstructionMat[0][1], g_worldReconstructionMat[0][2], g_worldReconstructionMat[0][3]).xyzw, asfloat(r2.xyzw));
        r0.xyzw = asuint((fxo_shader_fxo_precise_3751)).xyzw;
        precise float4 fxo_shader_fxo_precise_4028 = mad(float4(g_worldReconstructionMat[2][0], g_worldReconstructionMat[2][1], g_worldReconstructionMat[2][2], g_worldReconstructionMat[2][3]).xyzw, float4(999.99994f, 999.99994f, 999.99994f, 999.99994f), asfloat(r0.xyzw));
        r0.xyzw = asuint((fxo_shader_fxo_precise_4028)).xyzw;
        precise float4 fxo_shader_fxo_precise_4319 = asfloat(r0.xyzw) + float4(g_worldReconstructionMat[3][0], g_worldReconstructionMat[3][1], g_worldReconstructionMat[3][2], g_worldReconstructionMat[3][3]).xyzw;
        r0.xyzw = asuint((fxo_shader_fxo_precise_4319)).xyzw;
        precise float4 fxo_shader_fxo_precise_4574 = asfloat(r0.xyzx) / asfloat(r0.wwww);
        r0.xyz = asuint((fxo_shader_fxo_precise_4574)).xyz;
        precise float4 fxo_shader_fxo_precise_4704 = (1024.0f).xxxx / float4(g_screen.x, g_screen.y, g_screen.z, g_screen.w).yyyy;
        r2.x = asuint((fxo_shader_fxo_precise_4704)).x;
        precise float4 fxo_shader_fxo_precise_4868 = asfloat(r2.xxxx) * float4(g_lodCameraPos.x, g_lodCameraPos.y, g_lodCameraPos.z, g_lodCameraPos.w).wwww;
        r2.x = asuint((fxo_shader_fxo_precise_4868)).x;
        precise float4 fxo_shader_fxo_precise_5061 = asfloat(r2.xxxx) * (0.5f).xxxx;
        r0.w = asuint((fxo_shader_fxo_precise_5061)).w;
        uint fxo_shader_fxo_atomic_previous_5182;
        InterlockedAdd(g_gpuDebugNumbersIndirectArgs[asuint((0.0f).xxxx).x], asuint((asfloat(6u)).xxxx).x, fxo_shader_fxo_atomic_previous_5182);
        r2.x = (fxo_shader_fxo_atomic_previous_5182.xxxx).x;
        const uint4 fxo_shader_fxo_dividend_313 = asuint(asfloat(r2.xxxx));
        const uint4 fxo_shader_fxo_divisor_313 = asuint((asfloat(6u)).xxxx);
        const uint4 fxo_shader_fxo_safe_divisor_313 = max(fxo_shader_fxo_divisor_313, 1u);
        r2.x = (fxo_shader_fxo_divisor_313 == 0u ? 0xffffffffu : fxo_shader_fxo_dividend_313 / fxo_shader_fxo_safe_divisor_313).x;
        g_gpuDebugNumbers[asuint(asfloat(r2.xxxx)).x].words[(asuint((0.0f).xxxx).x >> 2u) + 0u] = asuint(asfloat(r0.xyzw)).x;
        g_gpuDebugNumbers[asuint(asfloat(r2.xxxx)).x].words[(asuint((0.0f).xxxx).x >> 2u) + 1u] = asuint(asfloat(r0.xyzw)).y;
        g_gpuDebugNumbers[asuint(asfloat(r2.xxxx)).x].words[(asuint((0.0f).xxxx).x >> 2u) + 2u] = asuint(asfloat(r0.xyzw)).z;
        g_gpuDebugNumbers[asuint(asfloat(r2.xxxx)).x].words[(asuint((0.0f).xxxx).x >> 2u) + 3u] = asuint(asfloat(r0.xyzw)).w;
        r1.yzw = asuint((float4(0.0f, 0.0f, asfloat(255u), asfloat(4294967295u)))).yzw;
        g_gpuDebugNumbers[asuint(asfloat(r2.xxxx)).x].words[(asuint((asfloat(16u)).xxxx).x >> 2u) + 0u] = asuint(asfloat(r1.xyzw)).x;
        g_gpuDebugNumbers[asuint(asfloat(r2.xxxx)).x].words[(asuint((asfloat(16u)).xxxx).x >> 2u) + 1u] = asuint(asfloat(r1.xyzw)).y;
        g_gpuDebugNumbers[asuint(asfloat(r2.xxxx)).x].words[(asuint((asfloat(16u)).xxxx).x >> 2u) + 2u] = asuint(asfloat(r1.xyzw)).z;
        g_gpuDebugNumbers[asuint(asfloat(r2.xxxx)).x].words[(asuint((asfloat(16u)).xxxx).x >> 2u) + 3u] = asuint(asfloat(r1.xyzw)).w;
        uint fxo_shader_fxo_atomic_previous_6770;
        InterlockedExchange(g_gpuDebugNumbersIndirectArgs[asuint((asfloat(1u)).xxxx).x], asuint((asfloat(1u)).xxxx).x, fxo_shader_fxo_atomic_previous_6770);
        r0.x = (fxo_shader_fxo_atomic_previous_6770.xxxx).x;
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
        ComputeShader = compile cs_5_0 fxo_entry5();
    }
}

