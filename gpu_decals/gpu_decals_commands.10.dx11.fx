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
uint g_commandsCount;
uint g_gpuDecalsBlockCapacity;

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
StructuredBuffer<uint> g_clearCommands;
struct fxo_structured_element_56 { uint words[14]; };
StructuredBuffer<fxo_structured_element_56> g_enableCommands;
struct fxo_structured_element_52 { uint words[13]; };
StructuredBuffer<fxo_structured_element_52> g_receiverTransformCommands;
struct fxo_structured_element_192 { uint words[48]; };
StructuredBuffer<fxo_structured_element_192> g_spawnCommands;
struct fxo_structured_element_8 { uint words[2]; };
StructuredBuffer<fxo_structured_element_8> g_removeCommands;
struct fxo_structured_element_88 { uint words[22]; };
StructuredBuffer<fxo_structured_element_88> g_atlasCommands;
struct fxo_structured_element_28 { uint words[7]; };
StructuredBuffer<fxo_structured_element_28> g_generalCommands;
struct fxo_structured_element_16 { uint words[4]; };
StructuredBuffer<fxo_structured_element_16> g_parallaxCommands;
struct fxo_structured_element_20 { uint words[5]; };
StructuredBuffer<fxo_structured_element_20> g_emissionCommands;
struct fxo_structured_element_24 { uint words[6]; };
StructuredBuffer<fxo_structured_element_24> g_animationCommands;
StructuredBuffer<fxo_structured_element_56> g_transformCommands;
RWStructuredBuffer<fxo_structured_element_56> g_gpuDecalsReceivers;
struct fxo_structured_element_80 { uint words[20]; };
RWStructuredBuffer<fxo_structured_element_80> g_gpuDecalsAtlasBuffer;
RWStructuredBuffer<fxo_structured_element_20> g_gpuDecalsGeneralBuffer;
RWStructuredBuffer<fxo_structured_element_8> g_gpuDecalsParallaxBuffer;
struct fxo_structured_element_12 { uint words[3]; };
RWStructuredBuffer<fxo_structured_element_12> g_gpuDecalsEmissionBuffer;
RWStructuredBuffer<fxo_structured_element_16> g_gpuDecalsAnimationBuffer;
struct fxo_structured_element_48 { uint words[12]; };
RWStructuredBuffer<fxo_structured_element_48> g_gpuDecalsTransformBuffer;
RWStructuredBuffer<fxo_structured_element_48> g_gpuDecalsLocalTransformBuffer;

[numthreads(64, 1, 1)]
void fxo_entry0(uint3 dispatchThreadID : SV_DispatchThreadID)
{
    uint4 r0 = 0u;
    uint4 r1 = 0u;
    uint4 r2 = 0u;

    uint4 fxo_tmp_ssa_s1 = asuint((asfloat(((asuint(uint4(dispatchThreadID, 0u).xxxx) < asuint(asuint(float4(g_FSQuadTCAdjust.x, g_FSQuadTCAdjust.y, asfloat(g_commandsCount), asfloat(g_gpuDecalsBlockCapacity)).zzzz)))) ? 0xffffffffu : 0u)));
    r0.x = fxo_tmp_ssa_s1.x;
    if (asuint((r0.xxxx).x) != 0u) {
        r0.xyzw = asuint((asfloat(uint4(g_animationCommands[asuint(asuint(uint4(dispatchThreadID, 0u).xxxx)).x].words[(asuint((0u).xxxx).x >> 2u) + 0u], g_animationCommands[asuint(asuint(uint4(dispatchThreadID, 0u).xxxx)).x].words[(asuint((0u).xxxx).x >> 2u) + 1u], g_animationCommands[asuint(asuint(uint4(dispatchThreadID, 0u).xxxx)).x].words[(asuint((0u).xxxx).x >> 2u) + 2u], g_animationCommands[asuint(asuint(uint4(dispatchThreadID, 0u).xxxx)).x].words[(asuint((0u).xxxx).x >> 2u) + 3u])))).xyzw;
        r1.xy = asuint((asfloat(uint4(g_animationCommands[asuint(asuint(uint4(dispatchThreadID, 0u).xxxx)).x].words[(asuint((16u).xxxx).x >> 2u) + 0u], g_animationCommands[asuint(asuint(uint4(dispatchThreadID, 0u).xxxx)).x].words[(asuint((16u).xxxx).x >> 2u) + 1u], g_animationCommands[asuint(asuint(uint4(dispatchThreadID, 0u).xxxx)).x].words[(asuint((16u).xxxx).x >> 2u) + 0u], g_animationCommands[asuint(asuint(uint4(dispatchThreadID, 0u).xxxx)).x].words[(asuint((16u).xxxx).x >> 2u) + 0u])))).xy;
        r2.x = asuint((asfloat(uint4(g_gpuDecalsGeneralBuffer[asuint(r0.xxxx).x].words[(asuint((0u).xxxx).x >> 2u) + 0u], g_gpuDecalsGeneralBuffer[asuint(r0.xxxx).x].words[(asuint((0u).xxxx).x >> 2u) + 0u], g_gpuDecalsGeneralBuffer[asuint(r0.xxxx).x].words[(asuint((0u).xxxx).x >> 2u) + 0u], g_gpuDecalsGeneralBuffer[asuint(r0.xxxx).x].words[(asuint((0u).xxxx).x >> 2u) + 0u])))).x;
        r2.x = ((r2.xxxx & (4262461439u).xxxx)).x;
        r0.y = ((r0.yyyy & (32505856u).xxxx)).y;
        r0.y = (asint((r0.yyyy + r2.xxxx))).y;
        g_gpuDecalsGeneralBuffer[asuint(r0.xxxx).x].words[(asuint((0u).xxxx).x >> 2u) + 0u] = asuint(r0.yyyy).x;
        r1.zw = r0.zzzw.zw;
        g_gpuDecalsAnimationBuffer[asuint(r0.xxxx).x].words[(asuint((0u).xxxx).x >> 2u) + 0u] = asuint(r1.zwxy).x;
        g_gpuDecalsAnimationBuffer[asuint(r0.xxxx).x].words[(asuint((0u).xxxx).x >> 2u) + 1u] = asuint(r1.zwxy).y;
        g_gpuDecalsAnimationBuffer[asuint(r0.xxxx).x].words[(asuint((0u).xxxx).x >> 2u) + 2u] = asuint(r1.zwxy).z;
        g_gpuDecalsAnimationBuffer[asuint(r0.xxxx).x].words[(asuint((0u).xxxx).x >> 2u) + 3u] = asuint(r1.zwxy).w;
    }
    return;
}

[numthreads(64, 1, 1)]
void fxo_entry1(uint3 dispatchThreadID : SV_DispatchThreadID)
{
    uint4 r0 = 0u;
    uint4 r1 = 0u;
    uint4 r2 = 0u;
    uint4 r3 = 0u;
    uint4 r4 = 0u;
    uint4 r5 = 0u;

    uint4 fxo_tmp_ssa_s1 = asuint((asfloat(((asuint(uint4(dispatchThreadID, 0u).xxxx) < asuint(asuint(float4(g_FSQuadTCAdjust.x, g_FSQuadTCAdjust.y, asfloat(g_commandsCount), asfloat(g_gpuDecalsBlockCapacity)).zzzz)))) ? 0xffffffffu : 0u)));
    r0.x = fxo_tmp_ssa_s1.x;
    if (asuint((r0.xxxx).x) != 0u) {
        r0.x = asuint((asfloat(uint4(g_atlasCommands[asuint(asuint(uint4(dispatchThreadID, 0u).xxxx)).x].words[(asuint((0u).xxxx).x >> 2u) + 0u], g_atlasCommands[asuint(asuint(uint4(dispatchThreadID, 0u).xxxx)).x].words[(asuint((0u).xxxx).x >> 2u) + 0u], g_atlasCommands[asuint(asuint(uint4(dispatchThreadID, 0u).xxxx)).x].words[(asuint((0u).xxxx).x >> 2u) + 0u], g_atlasCommands[asuint(asuint(uint4(dispatchThreadID, 0u).xxxx)).x].words[(asuint((0u).xxxx).x >> 2u) + 0u])))).x;
        r1.xyzw = asuint((asfloat(uint4(g_atlasCommands[asuint(asuint(uint4(dispatchThreadID, 0u).xxxx)).x].words[(asuint((8u).xxxx).x >> 2u) + 0u], g_atlasCommands[asuint(asuint(uint4(dispatchThreadID, 0u).xxxx)).x].words[(asuint((8u).xxxx).x >> 2u) + 1u], g_atlasCommands[asuint(asuint(uint4(dispatchThreadID, 0u).xxxx)).x].words[(asuint((8u).xxxx).x >> 2u) + 2u], g_atlasCommands[asuint(asuint(uint4(dispatchThreadID, 0u).xxxx)).x].words[(asuint((8u).xxxx).x >> 2u) + 3u])))).xyzw;
        r2.xyzw = asuint((asfloat(uint4(g_atlasCommands[asuint(asuint(uint4(dispatchThreadID, 0u).xxxx)).x].words[(asuint((24u).xxxx).x >> 2u) + 0u], g_atlasCommands[asuint(asuint(uint4(dispatchThreadID, 0u).xxxx)).x].words[(asuint((24u).xxxx).x >> 2u) + 1u], g_atlasCommands[asuint(asuint(uint4(dispatchThreadID, 0u).xxxx)).x].words[(asuint((24u).xxxx).x >> 2u) + 2u], g_atlasCommands[asuint(asuint(uint4(dispatchThreadID, 0u).xxxx)).x].words[(asuint((24u).xxxx).x >> 2u) + 3u])))).xyzw;
        r3.xyzw = asuint((asfloat(uint4(g_atlasCommands[asuint(asuint(uint4(dispatchThreadID, 0u).xxxx)).x].words[(asuint((40u).xxxx).x >> 2u) + 0u], g_atlasCommands[asuint(asuint(uint4(dispatchThreadID, 0u).xxxx)).x].words[(asuint((40u).xxxx).x >> 2u) + 1u], g_atlasCommands[asuint(asuint(uint4(dispatchThreadID, 0u).xxxx)).x].words[(asuint((40u).xxxx).x >> 2u) + 2u], g_atlasCommands[asuint(asuint(uint4(dispatchThreadID, 0u).xxxx)).x].words[(asuint((40u).xxxx).x >> 2u) + 3u])))).xyzw;
        r4.xyzw = asuint((asfloat(uint4(g_atlasCommands[asuint(asuint(uint4(dispatchThreadID, 0u).xxxx)).x].words[(asuint((56u).xxxx).x >> 2u) + 0u], g_atlasCommands[asuint(asuint(uint4(dispatchThreadID, 0u).xxxx)).x].words[(asuint((56u).xxxx).x >> 2u) + 1u], g_atlasCommands[asuint(asuint(uint4(dispatchThreadID, 0u).xxxx)).x].words[(asuint((56u).xxxx).x >> 2u) + 2u], g_atlasCommands[asuint(asuint(uint4(dispatchThreadID, 0u).xxxx)).x].words[(asuint((56u).xxxx).x >> 2u) + 3u])))).xyzw;
        r5.xyzw = asuint((asfloat(uint4(g_atlasCommands[asuint(asuint(uint4(dispatchThreadID, 0u).xxxx)).x].words[(asuint((72u).xxxx).x >> 2u) + 0u], g_atlasCommands[asuint(asuint(uint4(dispatchThreadID, 0u).xxxx)).x].words[(asuint((72u).xxxx).x >> 2u) + 1u], g_atlasCommands[asuint(asuint(uint4(dispatchThreadID, 0u).xxxx)).x].words[(asuint((72u).xxxx).x >> 2u) + 2u], g_atlasCommands[asuint(asuint(uint4(dispatchThreadID, 0u).xxxx)).x].words[(asuint((72u).xxxx).x >> 2u) + 3u])))).xyzw;
        g_gpuDecalsAtlasBuffer[asuint(r0.xxxx).x].words[(asuint((0u).xxxx).x >> 2u) + 0u] = asuint(r1.xyzw).x;
        g_gpuDecalsAtlasBuffer[asuint(r0.xxxx).x].words[(asuint((0u).xxxx).x >> 2u) + 1u] = asuint(r1.xyzw).y;
        g_gpuDecalsAtlasBuffer[asuint(r0.xxxx).x].words[(asuint((0u).xxxx).x >> 2u) + 2u] = asuint(r1.xyzw).z;
        g_gpuDecalsAtlasBuffer[asuint(r0.xxxx).x].words[(asuint((0u).xxxx).x >> 2u) + 3u] = asuint(r1.xyzw).w;
        g_gpuDecalsAtlasBuffer[asuint(r0.xxxx).x].words[(asuint((16u).xxxx).x >> 2u) + 0u] = asuint(r2.xyzw).x;
        g_gpuDecalsAtlasBuffer[asuint(r0.xxxx).x].words[(asuint((16u).xxxx).x >> 2u) + 1u] = asuint(r2.xyzw).y;
        g_gpuDecalsAtlasBuffer[asuint(r0.xxxx).x].words[(asuint((16u).xxxx).x >> 2u) + 2u] = asuint(r2.xyzw).z;
        g_gpuDecalsAtlasBuffer[asuint(r0.xxxx).x].words[(asuint((16u).xxxx).x >> 2u) + 3u] = asuint(r2.xyzw).w;
        g_gpuDecalsAtlasBuffer[asuint(r0.xxxx).x].words[(asuint((32u).xxxx).x >> 2u) + 0u] = asuint(r3.xyzw).x;
        g_gpuDecalsAtlasBuffer[asuint(r0.xxxx).x].words[(asuint((32u).xxxx).x >> 2u) + 1u] = asuint(r3.xyzw).y;
        g_gpuDecalsAtlasBuffer[asuint(r0.xxxx).x].words[(asuint((32u).xxxx).x >> 2u) + 2u] = asuint(r3.xyzw).z;
        g_gpuDecalsAtlasBuffer[asuint(r0.xxxx).x].words[(asuint((32u).xxxx).x >> 2u) + 3u] = asuint(r3.xyzw).w;
        g_gpuDecalsAtlasBuffer[asuint(r0.xxxx).x].words[(asuint((48u).xxxx).x >> 2u) + 0u] = asuint(r4.xyzw).x;
        g_gpuDecalsAtlasBuffer[asuint(r0.xxxx).x].words[(asuint((48u).xxxx).x >> 2u) + 1u] = asuint(r4.xyzw).y;
        g_gpuDecalsAtlasBuffer[asuint(r0.xxxx).x].words[(asuint((48u).xxxx).x >> 2u) + 2u] = asuint(r4.xyzw).z;
        g_gpuDecalsAtlasBuffer[asuint(r0.xxxx).x].words[(asuint((48u).xxxx).x >> 2u) + 3u] = asuint(r4.xyzw).w;
        g_gpuDecalsAtlasBuffer[asuint(r0.xxxx).x].words[(asuint((64u).xxxx).x >> 2u) + 0u] = asuint(r5.xyzw).x;
        g_gpuDecalsAtlasBuffer[asuint(r0.xxxx).x].words[(asuint((64u).xxxx).x >> 2u) + 1u] = asuint(r5.xyzw).y;
        g_gpuDecalsAtlasBuffer[asuint(r0.xxxx).x].words[(asuint((64u).xxxx).x >> 2u) + 2u] = asuint(r5.xyzw).z;
        g_gpuDecalsAtlasBuffer[asuint(r0.xxxx).x].words[(asuint((64u).xxxx).x >> 2u) + 3u] = asuint(r5.xyzw).w;
    }
    return;
}

[numthreads(64, 16, 1)]
void fxo_entry2(uint3 dispatchThreadID : SV_DispatchThreadID)
{
    uint4 r0 = 0u;

    uint4 fxo_tmp_ssa_s1 = asuint((asfloat(((asuint(uint4(dispatchThreadID, 0u).xxxx) < asuint(asuint(float4(g_FSQuadTCAdjust.x, g_FSQuadTCAdjust.y, asfloat(g_commandsCount), asfloat(g_gpuDecalsBlockCapacity)).zzzz)))) ? 0xffffffffu : 0u)));
    r0.x = fxo_tmp_ssa_s1.x;
    if (asuint((r0.xxxx).x) != 0u) {
        r0.x = asuint((asfloat(g_clearCommands[asuint(asuint(uint4(dispatchThreadID, 0u).xxxx)).x]).xxxx.xxxx)).x;
        g_gpuDecalsReceivers[asuint(r0.xxxx).x].words[(asuint((0u).xxxx).x >> 2u) + 0u] = asuint((0u).xxxx).x;
        g_gpuDecalsReceivers[asuint(r0.xxxx).x].words[(asuint((8u).xxxx).x >> 2u) + 0u] = asuint(uint4(0u, 0u, 0u, 0u)).x;
        g_gpuDecalsReceivers[asuint(r0.xxxx).x].words[(asuint((8u).xxxx).x >> 2u) + 1u] = asuint(uint4(0u, 0u, 0u, 0u)).y;
        g_gpuDecalsReceivers[asuint(r0.xxxx).x].words[(asuint((8u).xxxx).x >> 2u) + 2u] = asuint(uint4(0u, 0u, 0u, 0u)).z;
        g_gpuDecalsReceivers[asuint(r0.xxxx).x].words[(asuint((8u).xxxx).x >> 2u) + 3u] = asuint(uint4(0u, 0u, 0u, 0u)).w;
        g_gpuDecalsReceivers[asuint(r0.xxxx).x].words[(asuint((24u).xxxx).x >> 2u) + 0u] = asuint(uint4(0u, 0u, 0u, 0u)).x;
        g_gpuDecalsReceivers[asuint(r0.xxxx).x].words[(asuint((24u).xxxx).x >> 2u) + 1u] = asuint(uint4(0u, 0u, 0u, 0u)).y;
        g_gpuDecalsReceivers[asuint(r0.xxxx).x].words[(asuint((24u).xxxx).x >> 2u) + 2u] = asuint(uint4(0u, 0u, 0u, 0u)).z;
        g_gpuDecalsReceivers[asuint(r0.xxxx).x].words[(asuint((24u).xxxx).x >> 2u) + 3u] = asuint(uint4(0u, 0u, 0u, 0u)).w;
        g_gpuDecalsReceivers[asuint(r0.xxxx).x].words[(asuint((40u).xxxx).x >> 2u) + 0u] = asuint(uint4(0u, 0u, 0u, 0u)).x;
        g_gpuDecalsReceivers[asuint(r0.xxxx).x].words[(asuint((40u).xxxx).x >> 2u) + 1u] = asuint(uint4(0u, 0u, 0u, 0u)).y;
        g_gpuDecalsReceivers[asuint(r0.xxxx).x].words[(asuint((40u).xxxx).x >> 2u) + 2u] = asuint(uint4(0u, 0u, 0u, 0u)).z;
        g_gpuDecalsReceivers[asuint(r0.xxxx).x].words[(asuint((40u).xxxx).x >> 2u) + 3u] = asuint(uint4(0u, 0u, 0u, 0u)).w;
        r0.y = uint4(dispatchThreadID, 0u).yyyy.y;
        while (true) {
            r0.z = asuint((asfloat(((asuint(r0.yyyy) >= asuint(asuint(float4(g_FSQuadTCAdjust.x, g_FSQuadTCAdjust.y, asfloat(g_commandsCount), asfloat(g_gpuDecalsBlockCapacity)).wwww)))) ? 0xffffffffu : 0u))).z;
            if (asuint((r0.zzzz).x) != 0u) {
                break;
            }
            r0.z = (((r0.xxxx * asuint(float4(g_FSQuadTCAdjust.x, g_FSQuadTCAdjust.y, asfloat(g_commandsCount), asfloat(g_gpuDecalsBlockCapacity)).wwww)) + r0.yyyy)).z;
            g_gpuDecalsAtlasBuffer[asuint(r0.zzzz).x].words[(asuint((0u).xxxx).x >> 2u) + 0u] = asuint(uint4(0u, 0u, 0u, 0u)).x;
            g_gpuDecalsAtlasBuffer[asuint(r0.zzzz).x].words[(asuint((0u).xxxx).x >> 2u) + 1u] = asuint(uint4(0u, 0u, 0u, 0u)).y;
            g_gpuDecalsAtlasBuffer[asuint(r0.zzzz).x].words[(asuint((0u).xxxx).x >> 2u) + 2u] = asuint(uint4(0u, 0u, 0u, 0u)).z;
            g_gpuDecalsAtlasBuffer[asuint(r0.zzzz).x].words[(asuint((0u).xxxx).x >> 2u) + 3u] = asuint(uint4(0u, 0u, 0u, 0u)).w;
            g_gpuDecalsAtlasBuffer[asuint(r0.zzzz).x].words[(asuint((16u).xxxx).x >> 2u) + 0u] = asuint(uint4(0u, 0u, 0u, 0u)).x;
            g_gpuDecalsAtlasBuffer[asuint(r0.zzzz).x].words[(asuint((16u).xxxx).x >> 2u) + 1u] = asuint(uint4(0u, 0u, 0u, 0u)).y;
            g_gpuDecalsAtlasBuffer[asuint(r0.zzzz).x].words[(asuint((16u).xxxx).x >> 2u) + 2u] = asuint(uint4(0u, 0u, 0u, 0u)).z;
            g_gpuDecalsAtlasBuffer[asuint(r0.zzzz).x].words[(asuint((16u).xxxx).x >> 2u) + 3u] = asuint(uint4(0u, 0u, 0u, 0u)).w;
            g_gpuDecalsAtlasBuffer[asuint(r0.zzzz).x].words[(asuint((32u).xxxx).x >> 2u) + 0u] = asuint(uint4(0u, 0u, 0u, 0u)).x;
            g_gpuDecalsAtlasBuffer[asuint(r0.zzzz).x].words[(asuint((32u).xxxx).x >> 2u) + 1u] = asuint(uint4(0u, 0u, 0u, 0u)).y;
            g_gpuDecalsAtlasBuffer[asuint(r0.zzzz).x].words[(asuint((32u).xxxx).x >> 2u) + 2u] = asuint(uint4(0u, 0u, 0u, 0u)).z;
            g_gpuDecalsAtlasBuffer[asuint(r0.zzzz).x].words[(asuint((32u).xxxx).x >> 2u) + 3u] = asuint(uint4(0u, 0u, 0u, 0u)).w;
            g_gpuDecalsAtlasBuffer[asuint(r0.zzzz).x].words[(asuint((48u).xxxx).x >> 2u) + 0u] = asuint(uint4(0u, 0u, 0u, 0u)).x;
            g_gpuDecalsAtlasBuffer[asuint(r0.zzzz).x].words[(asuint((48u).xxxx).x >> 2u) + 1u] = asuint(uint4(0u, 0u, 0u, 0u)).y;
            g_gpuDecalsAtlasBuffer[asuint(r0.zzzz).x].words[(asuint((48u).xxxx).x >> 2u) + 2u] = asuint(uint4(0u, 0u, 0u, 0u)).z;
            g_gpuDecalsAtlasBuffer[asuint(r0.zzzz).x].words[(asuint((48u).xxxx).x >> 2u) + 3u] = asuint(uint4(0u, 0u, 0u, 0u)).w;
            g_gpuDecalsAtlasBuffer[asuint(r0.zzzz).x].words[(asuint((64u).xxxx).x >> 2u) + 0u] = asuint(uint4(0u, 0u, 0u, 0u)).x;
            g_gpuDecalsAtlasBuffer[asuint(r0.zzzz).x].words[(asuint((64u).xxxx).x >> 2u) + 1u] = asuint(uint4(0u, 0u, 0u, 0u)).y;
            g_gpuDecalsAtlasBuffer[asuint(r0.zzzz).x].words[(asuint((64u).xxxx).x >> 2u) + 2u] = asuint(uint4(0u, 0u, 0u, 0u)).z;
            g_gpuDecalsAtlasBuffer[asuint(r0.zzzz).x].words[(asuint((64u).xxxx).x >> 2u) + 3u] = asuint(uint4(0u, 0u, 0u, 0u)).w;
            g_gpuDecalsGeneralBuffer[asuint(r0.zzzz).x].words[(asuint((0u).xxxx).x >> 2u) + 0u] = asuint(uint4(0u, 0u, 0u, 0u)).x;
            g_gpuDecalsGeneralBuffer[asuint(r0.zzzz).x].words[(asuint((0u).xxxx).x >> 2u) + 1u] = asuint(uint4(0u, 0u, 0u, 0u)).y;
            g_gpuDecalsGeneralBuffer[asuint(r0.zzzz).x].words[(asuint((0u).xxxx).x >> 2u) + 2u] = asuint(uint4(0u, 0u, 0u, 0u)).z;
            g_gpuDecalsGeneralBuffer[asuint(r0.zzzz).x].words[(asuint((0u).xxxx).x >> 2u) + 3u] = asuint(uint4(0u, 0u, 0u, 0u)).w;
            g_gpuDecalsGeneralBuffer[asuint(r0.zzzz).x].words[(asuint((16u).xxxx).x >> 2u) + 0u] = asuint((0u).xxxx).x;
            g_gpuDecalsTransformBuffer[asuint(r0.zzzz).x].words[(asuint((0u).xxxx).x >> 2u) + 0u] = asuint(uint4(0u, 0u, 0u, 0u)).x;
            g_gpuDecalsTransformBuffer[asuint(r0.zzzz).x].words[(asuint((0u).xxxx).x >> 2u) + 1u] = asuint(uint4(0u, 0u, 0u, 0u)).y;
            g_gpuDecalsTransformBuffer[asuint(r0.zzzz).x].words[(asuint((0u).xxxx).x >> 2u) + 2u] = asuint(uint4(0u, 0u, 0u, 0u)).z;
            g_gpuDecalsTransformBuffer[asuint(r0.zzzz).x].words[(asuint((0u).xxxx).x >> 2u) + 3u] = asuint(uint4(0u, 0u, 0u, 0u)).w;
            g_gpuDecalsTransformBuffer[asuint(r0.zzzz).x].words[(asuint((16u).xxxx).x >> 2u) + 0u] = asuint(uint4(0u, 0u, 0u, 0u)).x;
            g_gpuDecalsTransformBuffer[asuint(r0.zzzz).x].words[(asuint((16u).xxxx).x >> 2u) + 1u] = asuint(uint4(0u, 0u, 0u, 0u)).y;
            g_gpuDecalsTransformBuffer[asuint(r0.zzzz).x].words[(asuint((16u).xxxx).x >> 2u) + 2u] = asuint(uint4(0u, 0u, 0u, 0u)).z;
            g_gpuDecalsTransformBuffer[asuint(r0.zzzz).x].words[(asuint((16u).xxxx).x >> 2u) + 3u] = asuint(uint4(0u, 0u, 0u, 0u)).w;
            g_gpuDecalsTransformBuffer[asuint(r0.zzzz).x].words[(asuint((32u).xxxx).x >> 2u) + 0u] = asuint(uint4(0u, 0u, 0u, 0u)).x;
            g_gpuDecalsTransformBuffer[asuint(r0.zzzz).x].words[(asuint((32u).xxxx).x >> 2u) + 1u] = asuint(uint4(0u, 0u, 0u, 0u)).y;
            g_gpuDecalsTransformBuffer[asuint(r0.zzzz).x].words[(asuint((32u).xxxx).x >> 2u) + 2u] = asuint(uint4(0u, 0u, 0u, 0u)).z;
            g_gpuDecalsTransformBuffer[asuint(r0.zzzz).x].words[(asuint((32u).xxxx).x >> 2u) + 3u] = asuint(uint4(0u, 0u, 0u, 0u)).w;
            g_gpuDecalsLocalTransformBuffer[asuint(r0.zzzz).x].words[(asuint((0u).xxxx).x >> 2u) + 0u] = asuint(uint4(0u, 0u, 0u, 0u)).x;
            g_gpuDecalsLocalTransformBuffer[asuint(r0.zzzz).x].words[(asuint((0u).xxxx).x >> 2u) + 1u] = asuint(uint4(0u, 0u, 0u, 0u)).y;
            g_gpuDecalsLocalTransformBuffer[asuint(r0.zzzz).x].words[(asuint((0u).xxxx).x >> 2u) + 2u] = asuint(uint4(0u, 0u, 0u, 0u)).z;
            g_gpuDecalsLocalTransformBuffer[asuint(r0.zzzz).x].words[(asuint((0u).xxxx).x >> 2u) + 3u] = asuint(uint4(0u, 0u, 0u, 0u)).w;
            g_gpuDecalsLocalTransformBuffer[asuint(r0.zzzz).x].words[(asuint((16u).xxxx).x >> 2u) + 0u] = asuint(uint4(0u, 0u, 0u, 0u)).x;
            g_gpuDecalsLocalTransformBuffer[asuint(r0.zzzz).x].words[(asuint((16u).xxxx).x >> 2u) + 1u] = asuint(uint4(0u, 0u, 0u, 0u)).y;
            g_gpuDecalsLocalTransformBuffer[asuint(r0.zzzz).x].words[(asuint((16u).xxxx).x >> 2u) + 2u] = asuint(uint4(0u, 0u, 0u, 0u)).z;
            g_gpuDecalsLocalTransformBuffer[asuint(r0.zzzz).x].words[(asuint((16u).xxxx).x >> 2u) + 3u] = asuint(uint4(0u, 0u, 0u, 0u)).w;
            g_gpuDecalsLocalTransformBuffer[asuint(r0.zzzz).x].words[(asuint((32u).xxxx).x >> 2u) + 0u] = asuint(uint4(0u, 0u, 0u, 0u)).x;
            g_gpuDecalsLocalTransformBuffer[asuint(r0.zzzz).x].words[(asuint((32u).xxxx).x >> 2u) + 1u] = asuint(uint4(0u, 0u, 0u, 0u)).y;
            g_gpuDecalsLocalTransformBuffer[asuint(r0.zzzz).x].words[(asuint((32u).xxxx).x >> 2u) + 2u] = asuint(uint4(0u, 0u, 0u, 0u)).z;
            g_gpuDecalsLocalTransformBuffer[asuint(r0.zzzz).x].words[(asuint((32u).xxxx).x >> 2u) + 3u] = asuint(uint4(0u, 0u, 0u, 0u)).w;
            g_gpuDecalsEmissionBuffer[asuint(r0.zzzz).x].words[(asuint((0u).xxxx).x >> 2u) + 0u] = asuint(uint4(0u, 0u, 0u, 0u)).x;
            g_gpuDecalsEmissionBuffer[asuint(r0.zzzz).x].words[(asuint((0u).xxxx).x >> 2u) + 1u] = asuint(uint4(0u, 0u, 0u, 0u)).y;
            g_gpuDecalsEmissionBuffer[asuint(r0.zzzz).x].words[(asuint((0u).xxxx).x >> 2u) + 2u] = asuint(uint4(0u, 0u, 0u, 0u)).z;
            g_gpuDecalsAnimationBuffer[asuint(r0.zzzz).x].words[(asuint((0u).xxxx).x >> 2u) + 0u] = asuint(uint4(0u, 0u, 0u, 0u)).x;
            g_gpuDecalsAnimationBuffer[asuint(r0.zzzz).x].words[(asuint((0u).xxxx).x >> 2u) + 1u] = asuint(uint4(0u, 0u, 0u, 0u)).y;
            g_gpuDecalsAnimationBuffer[asuint(r0.zzzz).x].words[(asuint((0u).xxxx).x >> 2u) + 2u] = asuint(uint4(0u, 0u, 0u, 0u)).z;
            g_gpuDecalsAnimationBuffer[asuint(r0.zzzz).x].words[(asuint((0u).xxxx).x >> 2u) + 3u] = asuint(uint4(0u, 0u, 0u, 0u)).w;
            r0.y = (asint((r0.yyyy + (16u).xxxx))).y;
        }
    }
    return;
}

[numthreads(64, 1, 1)]
void fxo_entry3(uint3 dispatchThreadID : SV_DispatchThreadID)
{
    uint4 r0 = 0u;
    uint4 r1 = 0u;

    uint4 fxo_tmp_ssa_s1 = asuint((asfloat(((asuint(uint4(dispatchThreadID, 0u).xxxx) < asuint(asuint(float4(g_FSQuadTCAdjust.x, g_FSQuadTCAdjust.y, asfloat(g_commandsCount), asfloat(g_gpuDecalsBlockCapacity)).zzzz)))) ? 0xffffffffu : 0u)));
    r0.x = fxo_tmp_ssa_s1.x;
    if (asuint((r0.xxxx).x) != 0u) {
        r0.xyzw = asuint((asfloat(uint4(g_emissionCommands[asuint(asuint(uint4(dispatchThreadID, 0u).xxxx)).x].words[(asuint((0u).xxxx).x >> 2u) + 0u], g_emissionCommands[asuint(asuint(uint4(dispatchThreadID, 0u).xxxx)).x].words[(asuint((0u).xxxx).x >> 2u) + 1u], g_emissionCommands[asuint(asuint(uint4(dispatchThreadID, 0u).xxxx)).x].words[(asuint((0u).xxxx).x >> 2u) + 2u], g_emissionCommands[asuint(asuint(uint4(dispatchThreadID, 0u).xxxx)).x].words[(asuint((0u).xxxx).x >> 2u) + 3u])))).xyzw;
        r1.z = asuint((asfloat(uint4(g_emissionCommands[asuint(asuint(uint4(dispatchThreadID, 0u).xxxx)).x].words[(asuint((16u).xxxx).x >> 2u) + 0u], g_emissionCommands[asuint(asuint(uint4(dispatchThreadID, 0u).xxxx)).x].words[(asuint((16u).xxxx).x >> 2u) + 0u], g_emissionCommands[asuint(asuint(uint4(dispatchThreadID, 0u).xxxx)).x].words[(asuint((16u).xxxx).x >> 2u) + 0u], g_emissionCommands[asuint(asuint(uint4(dispatchThreadID, 0u).xxxx)).x].words[(asuint((16u).xxxx).x >> 2u) + 0u])))).z;
        r1.w = asuint((asfloat(uint4(g_gpuDecalsGeneralBuffer[asuint(r0.xxxx).x].words[(asuint((0u).xxxx).x >> 2u) + 0u], g_gpuDecalsGeneralBuffer[asuint(r0.xxxx).x].words[(asuint((0u).xxxx).x >> 2u) + 0u], g_gpuDecalsGeneralBuffer[asuint(r0.xxxx).x].words[(asuint((0u).xxxx).x >> 2u) + 0u], g_gpuDecalsGeneralBuffer[asuint(r0.xxxx).x].words[(asuint((0u).xxxx).x >> 2u) + 0u])))).w;
        r1.w = ((r1.wwww & (4294180863u).xxxx)).w;
        r0.y = ((r0.yyyy & (786432u).xxxx)).y;
        r0.y = (asint((r0.yyyy + r1.wwww))).y;
        g_gpuDecalsGeneralBuffer[asuint(r0.xxxx).x].words[(asuint((0u).xxxx).x >> 2u) + 0u] = asuint(r0.yyyy).x;
        r1.xy = r0.zwzz.xy;
        g_gpuDecalsEmissionBuffer[asuint(r0.xxxx).x].words[(asuint((0u).xxxx).x >> 2u) + 0u] = asuint(r1.xyzx).x;
        g_gpuDecalsEmissionBuffer[asuint(r0.xxxx).x].words[(asuint((0u).xxxx).x >> 2u) + 1u] = asuint(r1.xyzx).y;
        g_gpuDecalsEmissionBuffer[asuint(r0.xxxx).x].words[(asuint((0u).xxxx).x >> 2u) + 2u] = asuint(r1.xyzx).z;
    }
    return;
}

[numthreads(64, 1, 1)]
void fxo_entry4(uint3 dispatchThreadID : SV_DispatchThreadID)
{
    uint4 r0 = 0u;
    uint4 r1 = 0u;
    uint4 r2 = 0u;
    uint4 r3 = 0u;
    uint4 r4 = 0u;

    uint4 fxo_tmp_ssa_s1 = asuint((asfloat(((asuint(uint4(dispatchThreadID, 0u).xxxx) < asuint(asuint(float4(g_FSQuadTCAdjust.x, g_FSQuadTCAdjust.y, asfloat(g_commandsCount), asfloat(g_gpuDecalsBlockCapacity)).zzzz)))) ? 0xffffffffu : 0u)));
    r0.x = fxo_tmp_ssa_s1.x;
    if (asuint((r0.xxxx).x) != 0u) {
        r0.xyzw = asuint((asfloat(uint4(g_enableCommands[asuint(asuint(uint4(dispatchThreadID, 0u).xxxx)).x].words[(asuint((0u).xxxx).x >> 2u) + 0u], g_enableCommands[asuint(asuint(uint4(dispatchThreadID, 0u).xxxx)).x].words[(asuint((0u).xxxx).x >> 2u) + 1u], g_enableCommands[asuint(asuint(uint4(dispatchThreadID, 0u).xxxx)).x].words[(asuint((0u).xxxx).x >> 2u) + 2u], g_enableCommands[asuint(asuint(uint4(dispatchThreadID, 0u).xxxx)).x].words[(asuint((0u).xxxx).x >> 2u) + 3u])))).xyzw;
        r1.xyzw = asuint((asfloat(uint4(g_enableCommands[asuint(asuint(uint4(dispatchThreadID, 0u).xxxx)).x].words[(asuint((16u).xxxx).x >> 2u) + 1u], g_enableCommands[asuint(asuint(uint4(dispatchThreadID, 0u).xxxx)).x].words[(asuint((16u).xxxx).x >> 2u) + 2u], g_enableCommands[asuint(asuint(uint4(dispatchThreadID, 0u).xxxx)).x].words[(asuint((16u).xxxx).x >> 2u) + 3u], g_enableCommands[asuint(asuint(uint4(dispatchThreadID, 0u).xxxx)).x].words[(asuint((16u).xxxx).x >> 2u) + 0u])))).xyzw;
        r2.xyzw = asuint((asfloat(uint4(g_enableCommands[asuint(asuint(uint4(dispatchThreadID, 0u).xxxx)).x].words[(asuint((32u).xxxx).x >> 2u) + 1u], g_enableCommands[asuint(asuint(uint4(dispatchThreadID, 0u).xxxx)).x].words[(asuint((32u).xxxx).x >> 2u) + 2u], g_enableCommands[asuint(asuint(uint4(dispatchThreadID, 0u).xxxx)).x].words[(asuint((32u).xxxx).x >> 2u) + 3u], g_enableCommands[asuint(asuint(uint4(dispatchThreadID, 0u).xxxx)).x].words[(asuint((32u).xxxx).x >> 2u) + 0u])))).xyzw;
        r3.xy = asuint((asfloat(uint4(g_enableCommands[asuint(asuint(uint4(dispatchThreadID, 0u).xxxx)).x].words[(asuint((48u).xxxx).x >> 2u) + 0u], g_enableCommands[asuint(asuint(uint4(dispatchThreadID, 0u).xxxx)).x].words[(asuint((48u).xxxx).x >> 2u) + 1u], g_enableCommands[asuint(asuint(uint4(dispatchThreadID, 0u).xxxx)).x].words[(asuint((48u).xxxx).x >> 2u) + 0u], g_enableCommands[asuint(asuint(uint4(dispatchThreadID, 0u).xxxx)).x].words[(asuint((48u).xxxx).x >> 2u) + 0u])))).xy;
        r4.xyz = r0.yzwy.xyz;
        r4.w = r1.wwww.w;
        g_gpuDecalsReceivers[asuint(r0.xxxx).x].words[(asuint((4u).xxxx).x >> 2u) + 0u] = asuint(r4.xyzw).x;
        g_gpuDecalsReceivers[asuint(r0.xxxx).x].words[(asuint((4u).xxxx).x >> 2u) + 1u] = asuint(r4.xyzw).y;
        g_gpuDecalsReceivers[asuint(r0.xxxx).x].words[(asuint((4u).xxxx).x >> 2u) + 2u] = asuint(r4.xyzw).z;
        g_gpuDecalsReceivers[asuint(r0.xxxx).x].words[(asuint((4u).xxxx).x >> 2u) + 3u] = asuint(r4.xyzw).w;
        r1.w = r2.wwww.w;
        g_gpuDecalsReceivers[asuint(r0.xxxx).x].words[(asuint((20u).xxxx).x >> 2u) + 0u] = asuint(r1.xyzw).x;
        g_gpuDecalsReceivers[asuint(r0.xxxx).x].words[(asuint((20u).xxxx).x >> 2u) + 1u] = asuint(r1.xyzw).y;
        g_gpuDecalsReceivers[asuint(r0.xxxx).x].words[(asuint((20u).xxxx).x >> 2u) + 2u] = asuint(r1.xyzw).z;
        g_gpuDecalsReceivers[asuint(r0.xxxx).x].words[(asuint((20u).xxxx).x >> 2u) + 3u] = asuint(r1.xyzw).w;
        r2.w = r3.xxxx.w;
        g_gpuDecalsReceivers[asuint(r0.xxxx).x].words[(asuint((36u).xxxx).x >> 2u) + 0u] = asuint(r2.xyzw).x;
        g_gpuDecalsReceivers[asuint(r0.xxxx).x].words[(asuint((36u).xxxx).x >> 2u) + 1u] = asuint(r2.xyzw).y;
        g_gpuDecalsReceivers[asuint(r0.xxxx).x].words[(asuint((36u).xxxx).x >> 2u) + 2u] = asuint(r2.xyzw).z;
        g_gpuDecalsReceivers[asuint(r0.xxxx).x].words[(asuint((36u).xxxx).x >> 2u) + 3u] = asuint(r2.xyzw).w;
        g_gpuDecalsReceivers[asuint(r0.xxxx).x].words[(asuint((52u).xxxx).x >> 2u) + 0u] = asuint(r3.yyyy).x;
    }
    return;
}

[numthreads(64, 1, 1)]
void fxo_entry5(uint3 dispatchThreadID : SV_DispatchThreadID)
{
    uint4 r0 = 0u;
    uint4 r1 = 0u;

    uint4 fxo_tmp_ssa_s1 = asuint((asfloat(((asuint(uint4(dispatchThreadID, 0u).xxxx) < asuint(asuint(float4(g_FSQuadTCAdjust.x, g_FSQuadTCAdjust.y, asfloat(g_commandsCount), asfloat(g_gpuDecalsBlockCapacity)).zzzz)))) ? 0xffffffffu : 0u)));
    r0.x = fxo_tmp_ssa_s1.x;
    if (asuint((r0.xxxx).x) != 0u) {
        r0.xy = asuint((asfloat(uint4(g_generalCommands[asuint(asuint(uint4(dispatchThreadID, 0u).xxxx)).x].words[(asuint((0u).xxxx).x >> 2u) + 0u], g_generalCommands[asuint(asuint(uint4(dispatchThreadID, 0u).xxxx)).x].words[(asuint((0u).xxxx).x >> 2u) + 1u], g_generalCommands[asuint(asuint(uint4(dispatchThreadID, 0u).xxxx)).x].words[(asuint((0u).xxxx).x >> 2u) + 0u], g_generalCommands[asuint(asuint(uint4(dispatchThreadID, 0u).xxxx)).x].words[(asuint((0u).xxxx).x >> 2u) + 0u])))).xy;
        r1.xyzw = asuint((asfloat(uint4(g_generalCommands[asuint(asuint(uint4(dispatchThreadID, 0u).xxxx)).x].words[(asuint((12u).xxxx).x >> 2u) + 0u], g_generalCommands[asuint(asuint(uint4(dispatchThreadID, 0u).xxxx)).x].words[(asuint((12u).xxxx).x >> 2u) + 1u], g_generalCommands[asuint(asuint(uint4(dispatchThreadID, 0u).xxxx)).x].words[(asuint((12u).xxxx).x >> 2u) + 2u], g_generalCommands[asuint(asuint(uint4(dispatchThreadID, 0u).xxxx)).x].words[(asuint((12u).xxxx).x >> 2u) + 3u])))).xyzw;
        r0.z = asuint((asfloat(uint4(g_gpuDecalsGeneralBuffer[asuint(r0.xxxx).x].words[(asuint((0u).xxxx).x >> 2u) + 0u], g_gpuDecalsGeneralBuffer[asuint(r0.xxxx).x].words[(asuint((0u).xxxx).x >> 2u) + 0u], g_gpuDecalsGeneralBuffer[asuint(r0.xxxx).x].words[(asuint((0u).xxxx).x >> 2u) + 0u], g_gpuDecalsGeneralBuffer[asuint(r0.xxxx).x].words[(asuint((0u).xxxx).x >> 2u) + 0u])))).z;
        r0.z = ((r0.zzzz & (4261347327u).xxxx)).z;
        r0.y = ((r0.yyyy & (33619968u).xxxx)).y;
        r0.y = (asint((r0.yyyy + r0.zzzz))).y;
        g_gpuDecalsGeneralBuffer[asuint(r0.xxxx).x].words[(asuint((4u).xxxx).x >> 2u) + 0u] = asuint(r1.xyzw).x;
        g_gpuDecalsGeneralBuffer[asuint(r0.xxxx).x].words[(asuint((4u).xxxx).x >> 2u) + 1u] = asuint(r1.xyzw).y;
        g_gpuDecalsGeneralBuffer[asuint(r0.xxxx).x].words[(asuint((4u).xxxx).x >> 2u) + 2u] = asuint(r1.xyzw).z;
        g_gpuDecalsGeneralBuffer[asuint(r0.xxxx).x].words[(asuint((4u).xxxx).x >> 2u) + 3u] = asuint(r1.xyzw).w;
        g_gpuDecalsGeneralBuffer[asuint(r0.xxxx).x].words[(asuint((0u).xxxx).x >> 2u) + 0u] = asuint(r0.yyyy).x;
    }
    return;
}

[numthreads(64, 1, 1)]
void fxo_entry6(uint3 dispatchThreadID : SV_DispatchThreadID)
{
    uint4 r0 = 0u;
    uint4 r1 = 0u;

    uint4 fxo_tmp_ssa_s1 = asuint((asfloat(((asuint(uint4(dispatchThreadID, 0u).xxxx) < asuint(asuint(float4(g_FSQuadTCAdjust.x, g_FSQuadTCAdjust.y, asfloat(g_commandsCount), asfloat(g_gpuDecalsBlockCapacity)).zzzz)))) ? 0xffffffffu : 0u)));
    r0.x = fxo_tmp_ssa_s1.x;
    if (asuint((r0.xxxx).x) != 0u) {
        r0.xyzw = asuint((asfloat(uint4(g_parallaxCommands[asuint(asuint(uint4(dispatchThreadID, 0u).xxxx)).x].words[(asuint((0u).xxxx).x >> 2u) + 0u], g_parallaxCommands[asuint(asuint(uint4(dispatchThreadID, 0u).xxxx)).x].words[(asuint((0u).xxxx).x >> 2u) + 1u], g_parallaxCommands[asuint(asuint(uint4(dispatchThreadID, 0u).xxxx)).x].words[(asuint((0u).xxxx).x >> 2u) + 2u], g_parallaxCommands[asuint(asuint(uint4(dispatchThreadID, 0u).xxxx)).x].words[(asuint((0u).xxxx).x >> 2u) + 3u])))).xyzw;
        r1.x = asuint((asfloat(uint4(g_gpuDecalsGeneralBuffer[asuint(r0.xxxx).x].words[(asuint((0u).xxxx).x >> 2u) + 0u], g_gpuDecalsGeneralBuffer[asuint(r0.xxxx).x].words[(asuint((0u).xxxx).x >> 2u) + 0u], g_gpuDecalsGeneralBuffer[asuint(r0.xxxx).x].words[(asuint((0u).xxxx).x >> 2u) + 0u], g_gpuDecalsGeneralBuffer[asuint(r0.xxxx).x].words[(asuint((0u).xxxx).x >> 2u) + 0u])))).x;
        r1.x = ((r1.xxxx & (4294836223u).xxxx)).x;
        r0.y = ((r0.yyyy & (131072u).xxxx)).y;
        r0.y = (asint((r0.yyyy + r1.xxxx))).y;
        g_gpuDecalsGeneralBuffer[asuint(r0.xxxx).x].words[(asuint((0u).xxxx).x >> 2u) + 0u] = asuint(r0.yyyy).x;
        g_gpuDecalsParallaxBuffer[asuint(r0.xxxx).x].words[(asuint((0u).xxxx).x >> 2u) + 0u] = asuint(r0.zwzz).x;
        g_gpuDecalsParallaxBuffer[asuint(r0.xxxx).x].words[(asuint((0u).xxxx).x >> 2u) + 1u] = asuint(r0.zwzz).y;
    }
    return;
}

[numthreads(64, 16, 1)]
void fxo_entry7(uint3 dispatchThreadID : SV_DispatchThreadID)
{
    uint4 r0 = 0u;
    uint4 r1 = 0u;
    uint4 r2 = 0u;
    uint4 r3 = 0u;
    uint4 r4 = 0u;

    uint4 fxo_tmp_ssa_s1 = asuint((asfloat(((asuint(uint4(dispatchThreadID, 0u).xxxx) < asuint(asuint(float4(g_FSQuadTCAdjust.x, g_FSQuadTCAdjust.y, asfloat(g_commandsCount), asfloat(g_gpuDecalsBlockCapacity)).zzzz)))) ? 0xffffffffu : 0u)));
    r0.x = fxo_tmp_ssa_s1.x;
    if (asuint((r0.xxxx).x) != 0u) {
        r0.xyzw = asuint((asfloat(uint4(g_receiverTransformCommands[asuint(asuint(uint4(dispatchThreadID, 0u).xxxx)).x].words[(asuint((0u).xxxx).x >> 2u) + 0u], g_receiverTransformCommands[asuint(asuint(uint4(dispatchThreadID, 0u).xxxx)).x].words[(asuint((0u).xxxx).x >> 2u) + 1u], g_receiverTransformCommands[asuint(asuint(uint4(dispatchThreadID, 0u).xxxx)).x].words[(asuint((0u).xxxx).x >> 2u) + 2u], g_receiverTransformCommands[asuint(asuint(uint4(dispatchThreadID, 0u).xxxx)).x].words[(asuint((0u).xxxx).x >> 2u) + 3u])))).xyzw;
        r1.xyzw = asuint((asfloat(uint4(g_receiverTransformCommands[asuint(asuint(uint4(dispatchThreadID, 0u).xxxx)).x].words[(asuint((16u).xxxx).x >> 2u) + 1u], g_receiverTransformCommands[asuint(asuint(uint4(dispatchThreadID, 0u).xxxx)).x].words[(asuint((16u).xxxx).x >> 2u) + 2u], g_receiverTransformCommands[asuint(asuint(uint4(dispatchThreadID, 0u).xxxx)).x].words[(asuint((16u).xxxx).x >> 2u) + 3u], g_receiverTransformCommands[asuint(asuint(uint4(dispatchThreadID, 0u).xxxx)).x].words[(asuint((16u).xxxx).x >> 2u) + 0u])))).xyzw;
        r2.xyzw = asuint((asfloat(uint4(g_receiverTransformCommands[asuint(asuint(uint4(dispatchThreadID, 0u).xxxx)).x].words[(asuint((32u).xxxx).x >> 2u) + 0u], g_receiverTransformCommands[asuint(asuint(uint4(dispatchThreadID, 0u).xxxx)).x].words[(asuint((32u).xxxx).x >> 2u) + 1u], g_receiverTransformCommands[asuint(asuint(uint4(dispatchThreadID, 0u).xxxx)).x].words[(asuint((32u).xxxx).x >> 2u) + 2u], g_receiverTransformCommands[asuint(asuint(uint4(dispatchThreadID, 0u).xxxx)).x].words[(asuint((32u).xxxx).x >> 2u) + 3u])))).xyzw;
        r3.w = asuint((asfloat(uint4(g_receiverTransformCommands[asuint(asuint(uint4(dispatchThreadID, 0u).xxxx)).x].words[(asuint((48u).xxxx).x >> 2u) + 0u], g_receiverTransformCommands[asuint(asuint(uint4(dispatchThreadID, 0u).xxxx)).x].words[(asuint((48u).xxxx).x >> 2u) + 0u], g_receiverTransformCommands[asuint(asuint(uint4(dispatchThreadID, 0u).xxxx)).x].words[(asuint((48u).xxxx).x >> 2u) + 0u], g_receiverTransformCommands[asuint(asuint(uint4(dispatchThreadID, 0u).xxxx)).x].words[(asuint((48u).xxxx).x >> 2u) + 0u])))).w;
        r4.xyz = r0.yzwy.xyz;
        r4.w = r1.wwww.w;
        g_gpuDecalsReceivers[asuint(r0.xxxx).x].words[(asuint((8u).xxxx).x >> 2u) + 0u] = asuint(r4.xyzw).x;
        g_gpuDecalsReceivers[asuint(r0.xxxx).x].words[(asuint((8u).xxxx).x >> 2u) + 1u] = asuint(r4.xyzw).y;
        g_gpuDecalsReceivers[asuint(r0.xxxx).x].words[(asuint((8u).xxxx).x >> 2u) + 2u] = asuint(r4.xyzw).z;
        g_gpuDecalsReceivers[asuint(r0.xxxx).x].words[(asuint((8u).xxxx).x >> 2u) + 3u] = asuint(r4.xyzw).w;
        r1.w = r2.xxxx.w;
        g_gpuDecalsReceivers[asuint(r0.xxxx).x].words[(asuint((24u).xxxx).x >> 2u) + 0u] = asuint(r1.xyzw).x;
        g_gpuDecalsReceivers[asuint(r0.xxxx).x].words[(asuint((24u).xxxx).x >> 2u) + 1u] = asuint(r1.xyzw).y;
        g_gpuDecalsReceivers[asuint(r0.xxxx).x].words[(asuint((24u).xxxx).x >> 2u) + 2u] = asuint(r1.xyzw).z;
        g_gpuDecalsReceivers[asuint(r0.xxxx).x].words[(asuint((24u).xxxx).x >> 2u) + 3u] = asuint(r1.xyzw).w;
        r3.xyz = r2.yzwy.xyz;
        g_gpuDecalsReceivers[asuint(r0.xxxx).x].words[(asuint((40u).xxxx).x >> 2u) + 0u] = asuint(r3.xyzw).x;
        g_gpuDecalsReceivers[asuint(r0.xxxx).x].words[(asuint((40u).xxxx).x >> 2u) + 1u] = asuint(r3.xyzw).y;
        g_gpuDecalsReceivers[asuint(r0.xxxx).x].words[(asuint((40u).xxxx).x >> 2u) + 2u] = asuint(r3.xyzw).z;
        g_gpuDecalsReceivers[asuint(r0.xxxx).x].words[(asuint((40u).xxxx).x >> 2u) + 3u] = asuint(r3.xyzw).w;
    }
    return;
}

[numthreads(64, 1, 1)]
void fxo_entry8(uint3 dispatchThreadID : SV_DispatchThreadID)
{
    uint4 r0 = 0u;
    uint4 r1 = 0u;

    uint4 fxo_tmp_ssa_s1 = asuint((asfloat(((asuint(uint4(dispatchThreadID, 0u).xxxx) < asuint(asuint(float4(g_FSQuadTCAdjust.x, g_FSQuadTCAdjust.y, asfloat(g_commandsCount), asfloat(g_gpuDecalsBlockCapacity)).zzzz)))) ? 0xffffffffu : 0u)));
    r0.x = fxo_tmp_ssa_s1.x;
    if (asuint((r0.xxxx).x) != 0u) {
        r0.x = asuint((asfloat(uint4(g_removeCommands[asuint(asuint(uint4(dispatchThreadID, 0u).xxxx)).x].words[(asuint((0u).xxxx).x >> 2u) + 0u], g_removeCommands[asuint(asuint(uint4(dispatchThreadID, 0u).xxxx)).x].words[(asuint((0u).xxxx).x >> 2u) + 0u], g_removeCommands[asuint(asuint(uint4(dispatchThreadID, 0u).xxxx)).x].words[(asuint((0u).xxxx).x >> 2u) + 0u], g_removeCommands[asuint(asuint(uint4(dispatchThreadID, 0u).xxxx)).x].words[(asuint((0u).xxxx).x >> 2u) + 0u])))).x;
        const uint4 fxo_dividend_67 = asuint(asfloat(r0.xxxx));
        const uint4 fxo_divisor_67 = asuint(float4(g_FSQuadTCAdjust.x, g_FSQuadTCAdjust.y, asfloat(g_commandsCount), asfloat(g_gpuDecalsBlockCapacity)).wwww);
        const uint4 fxo_safe_divisor_67 = max(fxo_divisor_67, 1u);
        r1.x = (fxo_divisor_67 == 0u ? 0xffffffffu : fxo_dividend_67 / fxo_safe_divisor_67).x;
        r1.y = asuint(((0.0f).xxxx)).y;
        InterlockedAdd(g_gpuDecalsReceivers[asuint(r1.xyxx).x].words[asuint(r1.xyxx).y >> 2u], asuint((4294967295u).xxxx).x);
        g_gpuDecalsAtlasBuffer[asuint(r0.xxxx).x].words[(asuint((0u).xxxx).x >> 2u) + 0u] = asuint(uint4(0u, 0u, 0u, 0u)).x;
        g_gpuDecalsAtlasBuffer[asuint(r0.xxxx).x].words[(asuint((0u).xxxx).x >> 2u) + 1u] = asuint(uint4(0u, 0u, 0u, 0u)).y;
        g_gpuDecalsAtlasBuffer[asuint(r0.xxxx).x].words[(asuint((0u).xxxx).x >> 2u) + 2u] = asuint(uint4(0u, 0u, 0u, 0u)).z;
        g_gpuDecalsAtlasBuffer[asuint(r0.xxxx).x].words[(asuint((0u).xxxx).x >> 2u) + 3u] = asuint(uint4(0u, 0u, 0u, 0u)).w;
        g_gpuDecalsAtlasBuffer[asuint(r0.xxxx).x].words[(asuint((16u).xxxx).x >> 2u) + 0u] = asuint(uint4(0u, 0u, 0u, 0u)).x;
        g_gpuDecalsAtlasBuffer[asuint(r0.xxxx).x].words[(asuint((16u).xxxx).x >> 2u) + 1u] = asuint(uint4(0u, 0u, 0u, 0u)).y;
        g_gpuDecalsAtlasBuffer[asuint(r0.xxxx).x].words[(asuint((16u).xxxx).x >> 2u) + 2u] = asuint(uint4(0u, 0u, 0u, 0u)).z;
        g_gpuDecalsAtlasBuffer[asuint(r0.xxxx).x].words[(asuint((16u).xxxx).x >> 2u) + 3u] = asuint(uint4(0u, 0u, 0u, 0u)).w;
        g_gpuDecalsAtlasBuffer[asuint(r0.xxxx).x].words[(asuint((32u).xxxx).x >> 2u) + 0u] = asuint(uint4(0u, 0u, 0u, 0u)).x;
        g_gpuDecalsAtlasBuffer[asuint(r0.xxxx).x].words[(asuint((32u).xxxx).x >> 2u) + 1u] = asuint(uint4(0u, 0u, 0u, 0u)).y;
        g_gpuDecalsAtlasBuffer[asuint(r0.xxxx).x].words[(asuint((32u).xxxx).x >> 2u) + 2u] = asuint(uint4(0u, 0u, 0u, 0u)).z;
        g_gpuDecalsAtlasBuffer[asuint(r0.xxxx).x].words[(asuint((32u).xxxx).x >> 2u) + 3u] = asuint(uint4(0u, 0u, 0u, 0u)).w;
        g_gpuDecalsAtlasBuffer[asuint(r0.xxxx).x].words[(asuint((48u).xxxx).x >> 2u) + 0u] = asuint(uint4(0u, 0u, 0u, 0u)).x;
        g_gpuDecalsAtlasBuffer[asuint(r0.xxxx).x].words[(asuint((48u).xxxx).x >> 2u) + 1u] = asuint(uint4(0u, 0u, 0u, 0u)).y;
        g_gpuDecalsAtlasBuffer[asuint(r0.xxxx).x].words[(asuint((48u).xxxx).x >> 2u) + 2u] = asuint(uint4(0u, 0u, 0u, 0u)).z;
        g_gpuDecalsAtlasBuffer[asuint(r0.xxxx).x].words[(asuint((48u).xxxx).x >> 2u) + 3u] = asuint(uint4(0u, 0u, 0u, 0u)).w;
        g_gpuDecalsAtlasBuffer[asuint(r0.xxxx).x].words[(asuint((64u).xxxx).x >> 2u) + 0u] = asuint(uint4(0u, 0u, 0u, 0u)).x;
        g_gpuDecalsAtlasBuffer[asuint(r0.xxxx).x].words[(asuint((64u).xxxx).x >> 2u) + 1u] = asuint(uint4(0u, 0u, 0u, 0u)).y;
        g_gpuDecalsAtlasBuffer[asuint(r0.xxxx).x].words[(asuint((64u).xxxx).x >> 2u) + 2u] = asuint(uint4(0u, 0u, 0u, 0u)).z;
        g_gpuDecalsAtlasBuffer[asuint(r0.xxxx).x].words[(asuint((64u).xxxx).x >> 2u) + 3u] = asuint(uint4(0u, 0u, 0u, 0u)).w;
        g_gpuDecalsGeneralBuffer[asuint(r0.xxxx).x].words[(asuint((0u).xxxx).x >> 2u) + 0u] = asuint(uint4(0u, 0u, 0u, 0u)).x;
        g_gpuDecalsGeneralBuffer[asuint(r0.xxxx).x].words[(asuint((0u).xxxx).x >> 2u) + 1u] = asuint(uint4(0u, 0u, 0u, 0u)).y;
        g_gpuDecalsGeneralBuffer[asuint(r0.xxxx).x].words[(asuint((0u).xxxx).x >> 2u) + 2u] = asuint(uint4(0u, 0u, 0u, 0u)).z;
        g_gpuDecalsGeneralBuffer[asuint(r0.xxxx).x].words[(asuint((0u).xxxx).x >> 2u) + 3u] = asuint(uint4(0u, 0u, 0u, 0u)).w;
        g_gpuDecalsGeneralBuffer[asuint(r0.xxxx).x].words[(asuint((16u).xxxx).x >> 2u) + 0u] = asuint((0u).xxxx).x;
        g_gpuDecalsLocalTransformBuffer[asuint(r0.xxxx).x].words[(asuint((0u).xxxx).x >> 2u) + 0u] = asuint(uint4(0u, 0u, 0u, 0u)).x;
        g_gpuDecalsLocalTransformBuffer[asuint(r0.xxxx).x].words[(asuint((0u).xxxx).x >> 2u) + 1u] = asuint(uint4(0u, 0u, 0u, 0u)).y;
        g_gpuDecalsLocalTransformBuffer[asuint(r0.xxxx).x].words[(asuint((0u).xxxx).x >> 2u) + 2u] = asuint(uint4(0u, 0u, 0u, 0u)).z;
        g_gpuDecalsLocalTransformBuffer[asuint(r0.xxxx).x].words[(asuint((0u).xxxx).x >> 2u) + 3u] = asuint(uint4(0u, 0u, 0u, 0u)).w;
        g_gpuDecalsLocalTransformBuffer[asuint(r0.xxxx).x].words[(asuint((16u).xxxx).x >> 2u) + 0u] = asuint(uint4(0u, 0u, 0u, 0u)).x;
        g_gpuDecalsLocalTransformBuffer[asuint(r0.xxxx).x].words[(asuint((16u).xxxx).x >> 2u) + 1u] = asuint(uint4(0u, 0u, 0u, 0u)).y;
        g_gpuDecalsLocalTransformBuffer[asuint(r0.xxxx).x].words[(asuint((16u).xxxx).x >> 2u) + 2u] = asuint(uint4(0u, 0u, 0u, 0u)).z;
        g_gpuDecalsLocalTransformBuffer[asuint(r0.xxxx).x].words[(asuint((16u).xxxx).x >> 2u) + 3u] = asuint(uint4(0u, 0u, 0u, 0u)).w;
        g_gpuDecalsLocalTransformBuffer[asuint(r0.xxxx).x].words[(asuint((32u).xxxx).x >> 2u) + 0u] = asuint(uint4(0u, 0u, 0u, 0u)).x;
        g_gpuDecalsLocalTransformBuffer[asuint(r0.xxxx).x].words[(asuint((32u).xxxx).x >> 2u) + 1u] = asuint(uint4(0u, 0u, 0u, 0u)).y;
        g_gpuDecalsLocalTransformBuffer[asuint(r0.xxxx).x].words[(asuint((32u).xxxx).x >> 2u) + 2u] = asuint(uint4(0u, 0u, 0u, 0u)).z;
        g_gpuDecalsLocalTransformBuffer[asuint(r0.xxxx).x].words[(asuint((32u).xxxx).x >> 2u) + 3u] = asuint(uint4(0u, 0u, 0u, 0u)).w;
        g_gpuDecalsTransformBuffer[asuint(r0.xxxx).x].words[(asuint((0u).xxxx).x >> 2u) + 0u] = asuint(uint4(0u, 0u, 0u, 0u)).x;
        g_gpuDecalsTransformBuffer[asuint(r0.xxxx).x].words[(asuint((0u).xxxx).x >> 2u) + 1u] = asuint(uint4(0u, 0u, 0u, 0u)).y;
        g_gpuDecalsTransformBuffer[asuint(r0.xxxx).x].words[(asuint((0u).xxxx).x >> 2u) + 2u] = asuint(uint4(0u, 0u, 0u, 0u)).z;
        g_gpuDecalsTransformBuffer[asuint(r0.xxxx).x].words[(asuint((0u).xxxx).x >> 2u) + 3u] = asuint(uint4(0u, 0u, 0u, 0u)).w;
        g_gpuDecalsTransformBuffer[asuint(r0.xxxx).x].words[(asuint((16u).xxxx).x >> 2u) + 0u] = asuint(uint4(0u, 0u, 0u, 0u)).x;
        g_gpuDecalsTransformBuffer[asuint(r0.xxxx).x].words[(asuint((16u).xxxx).x >> 2u) + 1u] = asuint(uint4(0u, 0u, 0u, 0u)).y;
        g_gpuDecalsTransformBuffer[asuint(r0.xxxx).x].words[(asuint((16u).xxxx).x >> 2u) + 2u] = asuint(uint4(0u, 0u, 0u, 0u)).z;
        g_gpuDecalsTransformBuffer[asuint(r0.xxxx).x].words[(asuint((16u).xxxx).x >> 2u) + 3u] = asuint(uint4(0u, 0u, 0u, 0u)).w;
        g_gpuDecalsTransformBuffer[asuint(r0.xxxx).x].words[(asuint((32u).xxxx).x >> 2u) + 0u] = asuint(uint4(0u, 0u, 0u, 0u)).x;
        g_gpuDecalsTransformBuffer[asuint(r0.xxxx).x].words[(asuint((32u).xxxx).x >> 2u) + 1u] = asuint(uint4(0u, 0u, 0u, 0u)).y;
        g_gpuDecalsTransformBuffer[asuint(r0.xxxx).x].words[(asuint((32u).xxxx).x >> 2u) + 2u] = asuint(uint4(0u, 0u, 0u, 0u)).z;
        g_gpuDecalsTransformBuffer[asuint(r0.xxxx).x].words[(asuint((32u).xxxx).x >> 2u) + 3u] = asuint(uint4(0u, 0u, 0u, 0u)).w;
        g_gpuDecalsEmissionBuffer[asuint(r0.xxxx).x].words[(asuint((0u).xxxx).x >> 2u) + 0u] = asuint(uint4(0u, 0u, 0u, 0u)).x;
        g_gpuDecalsEmissionBuffer[asuint(r0.xxxx).x].words[(asuint((0u).xxxx).x >> 2u) + 1u] = asuint(uint4(0u, 0u, 0u, 0u)).y;
        g_gpuDecalsEmissionBuffer[asuint(r0.xxxx).x].words[(asuint((0u).xxxx).x >> 2u) + 2u] = asuint(uint4(0u, 0u, 0u, 0u)).z;
        g_gpuDecalsAnimationBuffer[asuint(r0.xxxx).x].words[(asuint((0u).xxxx).x >> 2u) + 0u] = asuint(uint4(0u, 0u, 0u, 0u)).x;
        g_gpuDecalsAnimationBuffer[asuint(r0.xxxx).x].words[(asuint((0u).xxxx).x >> 2u) + 1u] = asuint(uint4(0u, 0u, 0u, 0u)).y;
        g_gpuDecalsAnimationBuffer[asuint(r0.xxxx).x].words[(asuint((0u).xxxx).x >> 2u) + 2u] = asuint(uint4(0u, 0u, 0u, 0u)).z;
        g_gpuDecalsAnimationBuffer[asuint(r0.xxxx).x].words[(asuint((0u).xxxx).x >> 2u) + 3u] = asuint(uint4(0u, 0u, 0u, 0u)).w;
    }
    return;
}

[numthreads(64, 1, 1)]
void fxo_entry9(uint3 dispatchThreadID : SV_DispatchThreadID)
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

    uint4 fxo_tmp_ssa_s1 = asuint((asfloat(((asuint(uint4(dispatchThreadID, 0u).xxxx) < asuint(asuint(float4(g_FSQuadTCAdjust.x, g_FSQuadTCAdjust.y, asfloat(g_commandsCount), asfloat(g_gpuDecalsBlockCapacity)).zzzz)))) ? 0xffffffffu : 0u)));
    r0.x = fxo_tmp_ssa_s1.x;
    if (asuint((r0.xxxx).x) != 0u) {
        r0.x = asuint((asfloat(uint4(g_spawnCommands[asuint(asuint(uint4(dispatchThreadID, 0u).xxxx)).x].words[(asuint((0u).xxxx).x >> 2u) + 0u], g_spawnCommands[asuint(asuint(uint4(dispatchThreadID, 0u).xxxx)).x].words[(asuint((0u).xxxx).x >> 2u) + 0u], g_spawnCommands[asuint(asuint(uint4(dispatchThreadID, 0u).xxxx)).x].words[(asuint((0u).xxxx).x >> 2u) + 0u], g_spawnCommands[asuint(asuint(uint4(dispatchThreadID, 0u).xxxx)).x].words[(asuint((0u).xxxx).x >> 2u) + 0u])))).x;
        r1.xyzw = asuint((asfloat(uint4(g_spawnCommands[asuint(asuint(uint4(dispatchThreadID, 0u).xxxx)).x].words[(asuint((8u).xxxx).x >> 2u) + 0u], g_spawnCommands[asuint(asuint(uint4(dispatchThreadID, 0u).xxxx)).x].words[(asuint((8u).xxxx).x >> 2u) + 1u], g_spawnCommands[asuint(asuint(uint4(dispatchThreadID, 0u).xxxx)).x].words[(asuint((8u).xxxx).x >> 2u) + 2u], g_spawnCommands[asuint(asuint(uint4(dispatchThreadID, 0u).xxxx)).x].words[(asuint((8u).xxxx).x >> 2u) + 3u])))).xyzw;
        r2.xyzw = asuint((asfloat(uint4(g_spawnCommands[asuint(asuint(uint4(dispatchThreadID, 0u).xxxx)).x].words[(asuint((24u).xxxx).x >> 2u) + 0u], g_spawnCommands[asuint(asuint(uint4(dispatchThreadID, 0u).xxxx)).x].words[(asuint((24u).xxxx).x >> 2u) + 1u], g_spawnCommands[asuint(asuint(uint4(dispatchThreadID, 0u).xxxx)).x].words[(asuint((24u).xxxx).x >> 2u) + 2u], g_spawnCommands[asuint(asuint(uint4(dispatchThreadID, 0u).xxxx)).x].words[(asuint((24u).xxxx).x >> 2u) + 3u])))).xyzw;
        r3.xyzw = asuint((asfloat(uint4(g_spawnCommands[asuint(asuint(uint4(dispatchThreadID, 0u).xxxx)).x].words[(asuint((40u).xxxx).x >> 2u) + 0u], g_spawnCommands[asuint(asuint(uint4(dispatchThreadID, 0u).xxxx)).x].words[(asuint((40u).xxxx).x >> 2u) + 1u], g_spawnCommands[asuint(asuint(uint4(dispatchThreadID, 0u).xxxx)).x].words[(asuint((40u).xxxx).x >> 2u) + 2u], g_spawnCommands[asuint(asuint(uint4(dispatchThreadID, 0u).xxxx)).x].words[(asuint((40u).xxxx).x >> 2u) + 3u])))).xyzw;
        r4.xyzw = asuint((asfloat(uint4(g_spawnCommands[asuint(asuint(uint4(dispatchThreadID, 0u).xxxx)).x].words[(asuint((56u).xxxx).x >> 2u) + 0u], g_spawnCommands[asuint(asuint(uint4(dispatchThreadID, 0u).xxxx)).x].words[(asuint((56u).xxxx).x >> 2u) + 1u], g_spawnCommands[asuint(asuint(uint4(dispatchThreadID, 0u).xxxx)).x].words[(asuint((56u).xxxx).x >> 2u) + 2u], g_spawnCommands[asuint(asuint(uint4(dispatchThreadID, 0u).xxxx)).x].words[(asuint((56u).xxxx).x >> 2u) + 3u])))).xyzw;
        r5.xyzw = asuint((asfloat(uint4(g_spawnCommands[asuint(asuint(uint4(dispatchThreadID, 0u).xxxx)).x].words[(asuint((72u).xxxx).x >> 2u) + 0u], g_spawnCommands[asuint(asuint(uint4(dispatchThreadID, 0u).xxxx)).x].words[(asuint((72u).xxxx).x >> 2u) + 1u], g_spawnCommands[asuint(asuint(uint4(dispatchThreadID, 0u).xxxx)).x].words[(asuint((72u).xxxx).x >> 2u) + 2u], g_spawnCommands[asuint(asuint(uint4(dispatchThreadID, 0u).xxxx)).x].words[(asuint((72u).xxxx).x >> 2u) + 3u])))).xyzw;
        r6.xyzw = asuint((asfloat(uint4(g_spawnCommands[asuint(asuint(uint4(dispatchThreadID, 0u).xxxx)).x].words[(asuint((88u).xxxx).x >> 2u) + 0u], g_spawnCommands[asuint(asuint(uint4(dispatchThreadID, 0u).xxxx)).x].words[(asuint((88u).xxxx).x >> 2u) + 1u], g_spawnCommands[asuint(asuint(uint4(dispatchThreadID, 0u).xxxx)).x].words[(asuint((88u).xxxx).x >> 2u) + 2u], g_spawnCommands[asuint(asuint(uint4(dispatchThreadID, 0u).xxxx)).x].words[(asuint((88u).xxxx).x >> 2u) + 3u])))).xyzw;
        r7.xyzw = asuint((asfloat(uint4(g_spawnCommands[asuint(asuint(uint4(dispatchThreadID, 0u).xxxx)).x].words[(asuint((104u).xxxx).x >> 2u) + 3u], g_spawnCommands[asuint(asuint(uint4(dispatchThreadID, 0u).xxxx)).x].words[(asuint((104u).xxxx).x >> 2u) + 0u], g_spawnCommands[asuint(asuint(uint4(dispatchThreadID, 0u).xxxx)).x].words[(asuint((104u).xxxx).x >> 2u) + 1u], g_spawnCommands[asuint(asuint(uint4(dispatchThreadID, 0u).xxxx)).x].words[(asuint((104u).xxxx).x >> 2u) + 2u])))).xyzw;
        r8.xyzw = asuint((asfloat(uint4(g_spawnCommands[asuint(asuint(uint4(dispatchThreadID, 0u).xxxx)).x].words[(asuint((120u).xxxx).x >> 2u) + 3u], g_spawnCommands[asuint(asuint(uint4(dispatchThreadID, 0u).xxxx)).x].words[(asuint((120u).xxxx).x >> 2u) + 0u], g_spawnCommands[asuint(asuint(uint4(dispatchThreadID, 0u).xxxx)).x].words[(asuint((120u).xxxx).x >> 2u) + 1u], g_spawnCommands[asuint(asuint(uint4(dispatchThreadID, 0u).xxxx)).x].words[(asuint((120u).xxxx).x >> 2u) + 2u])))).xyzw;
        r9.xyzw = asuint((asfloat(uint4(g_spawnCommands[asuint(asuint(uint4(dispatchThreadID, 0u).xxxx)).x].words[(asuint((136u).xxxx).x >> 2u) + 3u], g_spawnCommands[asuint(asuint(uint4(dispatchThreadID, 0u).xxxx)).x].words[(asuint((136u).xxxx).x >> 2u) + 0u], g_spawnCommands[asuint(asuint(uint4(dispatchThreadID, 0u).xxxx)).x].words[(asuint((136u).xxxx).x >> 2u) + 1u], g_spawnCommands[asuint(asuint(uint4(dispatchThreadID, 0u).xxxx)).x].words[(asuint((136u).xxxx).x >> 2u) + 2u])))).xyzw;
        r10.xyzw = asuint((asfloat(uint4(g_spawnCommands[asuint(asuint(uint4(dispatchThreadID, 0u).xxxx)).x].words[(asuint((152u).xxxx).x >> 2u) + 3u], g_spawnCommands[asuint(asuint(uint4(dispatchThreadID, 0u).xxxx)).x].words[(asuint((152u).xxxx).x >> 2u) + 0u], g_spawnCommands[asuint(asuint(uint4(dispatchThreadID, 0u).xxxx)).x].words[(asuint((152u).xxxx).x >> 2u) + 1u], g_spawnCommands[asuint(asuint(uint4(dispatchThreadID, 0u).xxxx)).x].words[(asuint((152u).xxxx).x >> 2u) + 2u])))).xyzw;
        r11.xyzw = asuint((asfloat(uint4(g_spawnCommands[asuint(asuint(uint4(dispatchThreadID, 0u).xxxx)).x].words[(asuint((168u).xxxx).x >> 2u) + 0u], g_spawnCommands[asuint(asuint(uint4(dispatchThreadID, 0u).xxxx)).x].words[(asuint((168u).xxxx).x >> 2u) + 1u], g_spawnCommands[asuint(asuint(uint4(dispatchThreadID, 0u).xxxx)).x].words[(asuint((168u).xxxx).x >> 2u) + 2u], g_spawnCommands[asuint(asuint(uint4(dispatchThreadID, 0u).xxxx)).x].words[(asuint((168u).xxxx).x >> 2u) + 3u])))).xyzw;
        r12.xy = asuint((asfloat(uint4(g_spawnCommands[asuint(asuint(uint4(dispatchThreadID, 0u).xxxx)).x].words[(asuint((184u).xxxx).x >> 2u) + 0u], g_spawnCommands[asuint(asuint(uint4(dispatchThreadID, 0u).xxxx)).x].words[(asuint((184u).xxxx).x >> 2u) + 1u], g_spawnCommands[asuint(asuint(uint4(dispatchThreadID, 0u).xxxx)).x].words[(asuint((184u).xxxx).x >> 2u) + 0u], g_spawnCommands[asuint(asuint(uint4(dispatchThreadID, 0u).xxxx)).x].words[(asuint((184u).xxxx).x >> 2u) + 0u])))).xy;
        const uint4 fxo_dividend_187 = asuint(asfloat(r0.xxxx));
        const uint4 fxo_divisor_187 = asuint(float4(g_FSQuadTCAdjust.x, g_FSQuadTCAdjust.y, asfloat(g_commandsCount), asfloat(g_gpuDecalsBlockCapacity)).wwww);
        const uint4 fxo_safe_divisor_187 = max(fxo_divisor_187, 1u);
        r13.x = (fxo_divisor_187 == 0u ? 0xffffffffu : fxo_dividend_187 / fxo_safe_divisor_187).x;
        r13.y = asuint(((0.0f).xxxx)).y;
        InterlockedAdd(g_gpuDecalsReceivers[asuint(r13.xyxx).x].words[asuint(r13.xyxx).y >> 2u], asuint((1u).xxxx).x);
        g_gpuDecalsAtlasBuffer[asuint(r0.xxxx).x].words[(asuint((0u).xxxx).x >> 2u) + 0u] = asuint(r1.xyzw).x;
        g_gpuDecalsAtlasBuffer[asuint(r0.xxxx).x].words[(asuint((0u).xxxx).x >> 2u) + 1u] = asuint(r1.xyzw).y;
        g_gpuDecalsAtlasBuffer[asuint(r0.xxxx).x].words[(asuint((0u).xxxx).x >> 2u) + 2u] = asuint(r1.xyzw).z;
        g_gpuDecalsAtlasBuffer[asuint(r0.xxxx).x].words[(asuint((0u).xxxx).x >> 2u) + 3u] = asuint(r1.xyzw).w;
        g_gpuDecalsAtlasBuffer[asuint(r0.xxxx).x].words[(asuint((16u).xxxx).x >> 2u) + 0u] = asuint(r2.xyzw).x;
        g_gpuDecalsAtlasBuffer[asuint(r0.xxxx).x].words[(asuint((16u).xxxx).x >> 2u) + 1u] = asuint(r2.xyzw).y;
        g_gpuDecalsAtlasBuffer[asuint(r0.xxxx).x].words[(asuint((16u).xxxx).x >> 2u) + 2u] = asuint(r2.xyzw).z;
        g_gpuDecalsAtlasBuffer[asuint(r0.xxxx).x].words[(asuint((16u).xxxx).x >> 2u) + 3u] = asuint(r2.xyzw).w;
        g_gpuDecalsAtlasBuffer[asuint(r0.xxxx).x].words[(asuint((32u).xxxx).x >> 2u) + 0u] = asuint(r3.xyzw).x;
        g_gpuDecalsAtlasBuffer[asuint(r0.xxxx).x].words[(asuint((32u).xxxx).x >> 2u) + 1u] = asuint(r3.xyzw).y;
        g_gpuDecalsAtlasBuffer[asuint(r0.xxxx).x].words[(asuint((32u).xxxx).x >> 2u) + 2u] = asuint(r3.xyzw).z;
        g_gpuDecalsAtlasBuffer[asuint(r0.xxxx).x].words[(asuint((32u).xxxx).x >> 2u) + 3u] = asuint(r3.xyzw).w;
        g_gpuDecalsAtlasBuffer[asuint(r0.xxxx).x].words[(asuint((48u).xxxx).x >> 2u) + 0u] = asuint(r4.xyzw).x;
        g_gpuDecalsAtlasBuffer[asuint(r0.xxxx).x].words[(asuint((48u).xxxx).x >> 2u) + 1u] = asuint(r4.xyzw).y;
        g_gpuDecalsAtlasBuffer[asuint(r0.xxxx).x].words[(asuint((48u).xxxx).x >> 2u) + 2u] = asuint(r4.xyzw).z;
        g_gpuDecalsAtlasBuffer[asuint(r0.xxxx).x].words[(asuint((48u).xxxx).x >> 2u) + 3u] = asuint(r4.xyzw).w;
        g_gpuDecalsAtlasBuffer[asuint(r0.xxxx).x].words[(asuint((64u).xxxx).x >> 2u) + 0u] = asuint(r5.xyzw).x;
        g_gpuDecalsAtlasBuffer[asuint(r0.xxxx).x].words[(asuint((64u).xxxx).x >> 2u) + 1u] = asuint(r5.xyzw).y;
        g_gpuDecalsAtlasBuffer[asuint(r0.xxxx).x].words[(asuint((64u).xxxx).x >> 2u) + 2u] = asuint(r5.xyzw).z;
        g_gpuDecalsAtlasBuffer[asuint(r0.xxxx).x].words[(asuint((64u).xxxx).x >> 2u) + 3u] = asuint(r5.xyzw).w;
        g_gpuDecalsGeneralBuffer[asuint(r0.xxxx).x].words[(asuint((0u).xxxx).x >> 2u) + 0u] = asuint(r6.xyzw).x;
        g_gpuDecalsGeneralBuffer[asuint(r0.xxxx).x].words[(asuint((0u).xxxx).x >> 2u) + 1u] = asuint(r6.xyzw).y;
        g_gpuDecalsGeneralBuffer[asuint(r0.xxxx).x].words[(asuint((0u).xxxx).x >> 2u) + 2u] = asuint(r6.xyzw).z;
        g_gpuDecalsGeneralBuffer[asuint(r0.xxxx).x].words[(asuint((0u).xxxx).x >> 2u) + 3u] = asuint(r6.xyzw).w;
        g_gpuDecalsGeneralBuffer[asuint(r0.xxxx).x].words[(asuint((16u).xxxx).x >> 2u) + 0u] = asuint(r7.yyyy).x;
        g_gpuDecalsParallaxBuffer[asuint(r0.xxxx).x].words[(asuint((0u).xxxx).x >> 2u) + 0u] = asuint(r7.zwzz).x;
        g_gpuDecalsParallaxBuffer[asuint(r0.xxxx).x].words[(asuint((0u).xxxx).x >> 2u) + 1u] = asuint(r7.zwzz).y;
        r7.yzw = r8.yyzw.yzw;
        g_gpuDecalsLocalTransformBuffer[asuint(r0.xxxx).x].words[(asuint((0u).xxxx).x >> 2u) + 0u] = asuint(r7.xyzw).x;
        g_gpuDecalsLocalTransformBuffer[asuint(r0.xxxx).x].words[(asuint((0u).xxxx).x >> 2u) + 1u] = asuint(r7.xyzw).y;
        g_gpuDecalsLocalTransformBuffer[asuint(r0.xxxx).x].words[(asuint((0u).xxxx).x >> 2u) + 2u] = asuint(r7.xyzw).z;
        g_gpuDecalsLocalTransformBuffer[asuint(r0.xxxx).x].words[(asuint((0u).xxxx).x >> 2u) + 3u] = asuint(r7.xyzw).w;
        r8.yzw = r9.yyzw.yzw;
        g_gpuDecalsLocalTransformBuffer[asuint(r0.xxxx).x].words[(asuint((16u).xxxx).x >> 2u) + 0u] = asuint(r8.xyzw).x;
        g_gpuDecalsLocalTransformBuffer[asuint(r0.xxxx).x].words[(asuint((16u).xxxx).x >> 2u) + 1u] = asuint(r8.xyzw).y;
        g_gpuDecalsLocalTransformBuffer[asuint(r0.xxxx).x].words[(asuint((16u).xxxx).x >> 2u) + 2u] = asuint(r8.xyzw).z;
        g_gpuDecalsLocalTransformBuffer[asuint(r0.xxxx).x].words[(asuint((16u).xxxx).x >> 2u) + 3u] = asuint(r8.xyzw).w;
        r9.yzw = r10.yyzw.yzw;
        g_gpuDecalsLocalTransformBuffer[asuint(r0.xxxx).x].words[(asuint((32u).xxxx).x >> 2u) + 0u] = asuint(r9.xyzw).x;
        g_gpuDecalsLocalTransformBuffer[asuint(r0.xxxx).x].words[(asuint((32u).xxxx).x >> 2u) + 1u] = asuint(r9.xyzw).y;
        g_gpuDecalsLocalTransformBuffer[asuint(r0.xxxx).x].words[(asuint((32u).xxxx).x >> 2u) + 2u] = asuint(r9.xyzw).z;
        g_gpuDecalsLocalTransformBuffer[asuint(r0.xxxx).x].words[(asuint((32u).xxxx).x >> 2u) + 3u] = asuint(r9.xyzw).w;
        r10.yz = r11.xxyx.yz;
        g_gpuDecalsEmissionBuffer[asuint(r0.xxxx).x].words[(asuint((0u).xxxx).x >> 2u) + 0u] = asuint(r10.xyzx).x;
        g_gpuDecalsEmissionBuffer[asuint(r0.xxxx).x].words[(asuint((0u).xxxx).x >> 2u) + 1u] = asuint(r10.xyzx).y;
        g_gpuDecalsEmissionBuffer[asuint(r0.xxxx).x].words[(asuint((0u).xxxx).x >> 2u) + 2u] = asuint(r10.xyzx).z;
        r12.zw = r11.zzzw.zw;
        g_gpuDecalsAnimationBuffer[asuint(r0.xxxx).x].words[(asuint((0u).xxxx).x >> 2u) + 0u] = asuint(r12.zwxy).x;
        g_gpuDecalsAnimationBuffer[asuint(r0.xxxx).x].words[(asuint((0u).xxxx).x >> 2u) + 1u] = asuint(r12.zwxy).y;
        g_gpuDecalsAnimationBuffer[asuint(r0.xxxx).x].words[(asuint((0u).xxxx).x >> 2u) + 2u] = asuint(r12.zwxy).z;
        g_gpuDecalsAnimationBuffer[asuint(r0.xxxx).x].words[(asuint((0u).xxxx).x >> 2u) + 3u] = asuint(r12.zwxy).w;
    }
    return;
}

[numthreads(64, 1, 1)]
void fxo_entry10(uint3 groupID : SV_GroupID, uint3 groupThreadID : SV_GroupThreadID)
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

    uint4 fxo_tmp_ssa_s1 = asuint((asfloat(uint4(g_gpuDecalsReceivers[asuint(asuint(uint4(groupID, 0u).xxxx)).x].words[(asuint((0u).xxxx).x >> 2u) + 0u], g_gpuDecalsReceivers[asuint(asuint(uint4(groupID, 0u).xxxx)).x].words[(asuint((0u).xxxx).x >> 2u) + 0u], g_gpuDecalsReceivers[asuint(asuint(uint4(groupID, 0u).xxxx)).x].words[(asuint((0u).xxxx).x >> 2u) + 0u], g_gpuDecalsReceivers[asuint(asuint(uint4(groupID, 0u).xxxx)).x].words[(asuint((0u).xxxx).x >> 2u) + 0u]))));
    r0.x = fxo_tmp_ssa_s1.x;
    if (asuint((r0.xxxx).x) == 0u) {
        return;
    }
    uint4 fxo_tmp_ssa_s2 = asuint((asfloat(uint4(g_gpuDecalsReceivers[asuint(asuint(uint4(groupID, 0u).xxxx)).x].words[(asuint((8u).xxxx).x >> 2u) + 0u], g_gpuDecalsReceivers[asuint(asuint(uint4(groupID, 0u).xxxx)).x].words[(asuint((8u).xxxx).x >> 2u) + 1u], g_gpuDecalsReceivers[asuint(asuint(uint4(groupID, 0u).xxxx)).x].words[(asuint((8u).xxxx).x >> 2u) + 2u], g_gpuDecalsReceivers[asuint(asuint(uint4(groupID, 0u).xxxx)).x].words[(asuint((8u).xxxx).x >> 2u) + 3u]))));
    uint4 fxo_tmp_ssa_s3 = asuint((asfloat(uint4(g_gpuDecalsReceivers[asuint(asuint(uint4(groupID, 0u).xxxx)).x].words[(asuint((24u).xxxx).x >> 2u) + 0u], g_gpuDecalsReceivers[asuint(asuint(uint4(groupID, 0u).xxxx)).x].words[(asuint((24u).xxxx).x >> 2u) + 1u], g_gpuDecalsReceivers[asuint(asuint(uint4(groupID, 0u).xxxx)).x].words[(asuint((24u).xxxx).x >> 2u) + 2u], g_gpuDecalsReceivers[asuint(asuint(uint4(groupID, 0u).xxxx)).x].words[(asuint((24u).xxxx).x >> 2u) + 3u]))));
    uint4 fxo_tmp_ssa_s4 = asuint((asfloat(uint4(g_gpuDecalsReceivers[asuint(asuint(uint4(groupID, 0u).xxxx)).x].words[(asuint((40u).xxxx).x >> 2u) + 0u], g_gpuDecalsReceivers[asuint(asuint(uint4(groupID, 0u).xxxx)).x].words[(asuint((40u).xxxx).x >> 2u) + 1u], g_gpuDecalsReceivers[asuint(asuint(uint4(groupID, 0u).xxxx)).x].words[(asuint((40u).xxxx).x >> 2u) + 2u], g_gpuDecalsReceivers[asuint(asuint(uint4(groupID, 0u).xxxx)).x].words[(asuint((40u).xxxx).x >> 2u) + 3u]))));
    uint4 fxo_tmp_ssa_s5 = asuint(((1.0f).xxxx));
    uint4 fxo_tmp_ssa_s6 = uint4(groupThreadID, 0u).xxxx;
    r0.xyzw = fxo_tmp_ssa_s2.xyzw;
    r1.xyzw = fxo_tmp_ssa_s3.xyzw;
    r2.xyzw = fxo_tmp_ssa_s4.xyzw;
    r3.w = fxo_tmp_ssa_s5.w;
    r4.x = fxo_tmp_ssa_s6.x;
    while (true) {
        r4.y = asuint((asfloat(((asuint(r4.xxxx) >= asuint(asuint(float4(g_FSQuadTCAdjust.x, g_FSQuadTCAdjust.y, asfloat(g_commandsCount), asfloat(g_gpuDecalsBlockCapacity)).wwww)))) ? 0xffffffffu : 0u))).y;
        if (asuint((r4.yyyy).x) != 0u) {
            break;
        }
        r4.y = (((uint4(groupID, 0u).xxxx * asuint(float4(g_FSQuadTCAdjust.x, g_FSQuadTCAdjust.y, asfloat(g_commandsCount), asfloat(g_gpuDecalsBlockCapacity)).wwww)) + r4.xxxx)).y;
        r4.z = asuint((asfloat(uint4(g_gpuDecalsGeneralBuffer[asuint(r4.yyyy).x].words[(asuint((0u).xxxx).x >> 2u) + 0u], g_gpuDecalsGeneralBuffer[asuint(r4.yyyy).x].words[(asuint((0u).xxxx).x >> 2u) + 0u], g_gpuDecalsGeneralBuffer[asuint(r4.yyyy).x].words[(asuint((0u).xxxx).x >> 2u) + 0u], g_gpuDecalsGeneralBuffer[asuint(r4.yyyy).x].words[(asuint((0u).xxxx).x >> 2u) + 0u])))).z;
        if (asuint((r4.zzzz).x) != 0u) {
            r4.z = asuint((asfloat(uint4(g_gpuDecalsGeneralBuffer[asuint(r4.yyyy).x].words[(asuint((16u).xxxx).x >> 2u) + 0u], g_gpuDecalsGeneralBuffer[asuint(r4.yyyy).x].words[(asuint((16u).xxxx).x >> 2u) + 0u], g_gpuDecalsGeneralBuffer[asuint(r4.yyyy).x].words[(asuint((16u).xxxx).x >> 2u) + 0u], g_gpuDecalsGeneralBuffer[asuint(r4.yyyy).x].words[(asuint((16u).xxxx).x >> 2u) + 0u])))).z;
            precise float4 fxo_tmp_precise_s7 = (asfloat(r4.zzzz) + float4(g_time.x, g_time.y, g_time.z, g_time.w).wwww);
            uint4 fxo_tmp_ssa_s8 = asuint((fxo_tmp_precise_s7));
            r4.z = fxo_tmp_ssa_s8.z;
            g_gpuDecalsGeneralBuffer[asuint(r4.yyyy).x].words[(asuint((16u).xxxx).x >> 2u) + 0u] = asuint(r4.zzzz).x;
            r5.xyz = asuint((asfloat(uint4(g_gpuDecalsLocalTransformBuffer[asuint(r4.yyyy).x].words[(asuint((0u).xxxx).x >> 2u) + 0u], g_gpuDecalsLocalTransformBuffer[asuint(r4.yyyy).x].words[(asuint((0u).xxxx).x >> 2u) + 1u], g_gpuDecalsLocalTransformBuffer[asuint(r4.yyyy).x].words[(asuint((0u).xxxx).x >> 2u) + 2u], g_gpuDecalsLocalTransformBuffer[asuint(r4.yyyy).x].words[(asuint((0u).xxxx).x >> 2u) + 0u])))).xyz;
            r6.xyzw = asuint((asfloat(uint4(g_gpuDecalsLocalTransformBuffer[asuint(r4.yyyy).x].words[(asuint((16u).xxxx).x >> 2u) + 0u], g_gpuDecalsLocalTransformBuffer[asuint(r4.yyyy).x].words[(asuint((16u).xxxx).x >> 2u) + 1u], g_gpuDecalsLocalTransformBuffer[asuint(r4.yyyy).x].words[(asuint((16u).xxxx).x >> 2u) + 2u], g_gpuDecalsLocalTransformBuffer[asuint(r4.yyyy).x].words[(asuint((16u).xxxx).x >> 2u) + 3u])))).xyzw;
            r7.xyzw = asuint((asfloat(uint4(g_gpuDecalsLocalTransformBuffer[asuint(r4.yyyy).x].words[(asuint((32u).xxxx).x >> 2u) + 0u], g_gpuDecalsLocalTransformBuffer[asuint(r4.yyyy).x].words[(asuint((32u).xxxx).x >> 2u) + 1u], g_gpuDecalsLocalTransformBuffer[asuint(r4.yyyy).x].words[(asuint((32u).xxxx).x >> 2u) + 2u], g_gpuDecalsLocalTransformBuffer[asuint(r4.yyyy).x].words[(asuint((32u).xxxx).x >> 2u) + 3u])))).xyzw;
            precise float4 fxo_tmp_precise_s9 = (asfloat(r2) * asfloat(r7));
            r7.xyzw = asuint((fxo_tmp_precise_s9)).xyzw;
            precise float4 fxo_tmp_precise_s10 = (asfloat(r2.xyzx) * asfloat(r5.xyzx));
            uint4 fxo_tmp_ssa_s11 = asuint((fxo_tmp_precise_s10));
            r5.xyz = fxo_tmp_ssa_s11.xyz;
            precise float4 fxo_tmp_precise_s12 = ((-asfloat(r1.xyzx)) * asfloat(r5.zxyz));
            uint4 fxo_tmp_ssa_s13 = asuint((fxo_tmp_precise_s12));
            r8.xyz = fxo_tmp_ssa_s13.xyz;
            precise float4 fxo_tmp_precise_s14 = mad((-asfloat(r1.zxyz)), asfloat(r5.xyzx), (-asfloat(r8.xyzx)));
            uint4 fxo_tmp_ssa_s15 = asuint((fxo_tmp_precise_s14));
            r8.xyz = fxo_tmp_ssa_s15.xyz;
            precise float4 fxo_tmp_precise_s16 = mad(asfloat(r1.wwww), asfloat(r5.yzxy), asfloat(r8.xyzx));
            uint4 fxo_tmp_ssa_s17 = asuint((fxo_tmp_precise_s16));
            r8.xyz = fxo_tmp_ssa_s17.xyz;
            precise float4 fxo_tmp_precise_s18 = ((-asfloat(r1.zxyz)) * asfloat(r8.xyzx));
            uint4 fxo_tmp_ssa_s19 = asuint((fxo_tmp_precise_s18));
            r9.xyz = fxo_tmp_ssa_s19.xyz;
            precise float4 fxo_tmp_precise_s20 = mad((-asfloat(r1.yzxy)), asfloat(r8.yzxy), (-asfloat(r9.xyzx)));
            uint4 fxo_tmp_ssa_s21 = asuint((fxo_tmp_precise_s20));
            r8.xyz = fxo_tmp_ssa_s21.xyz;
            precise float4 fxo_tmp_precise_s22 = mad(asfloat(r8.xyzx), float4(2.0f, 2.0f, 2.0f, 0.0f), asfloat(r5.xyzx));
            uint4 fxo_tmp_ssa_s23 = asuint((fxo_tmp_precise_s22));
            r3.xyz = fxo_tmp_ssa_s23.xyz;
            precise float4 fxo_tmp_precise_s24 = (asfloat(r0) + asfloat(r3));
            r5.xyzw = asuint((fxo_tmp_precise_s24)).xyzw;
            precise float4 fxo_tmp_precise_s25 = (asfloat(r1.zxyz) * asfloat(r6.yzxy));
            uint4 fxo_tmp_ssa_s26 = asuint((fxo_tmp_precise_s25));
            r3.xyz = fxo_tmp_ssa_s26.xyz;
            precise float4 fxo_tmp_precise_s27 = mad((-asfloat(r6.zxyz)), asfloat(r1.yzxy), asfloat(r3.xyzx));
            uint4 fxo_tmp_ssa_s28 = asuint((fxo_tmp_precise_s27));
            r3.xyz = fxo_tmp_ssa_s28.xyz;
            precise float4 fxo_tmp_precise_s29 = mad(asfloat(r6.xyzx), asfloat(r1.wwww), asfloat(r3.xyzx));
            uint4 fxo_tmp_ssa_s30 = asuint((fxo_tmp_precise_s29));
            r3.xyz = fxo_tmp_ssa_s30.xyz;
            precise float4 fxo_tmp_precise_s31 = mad(asfloat(r1.xyzx), asfloat(r6.wwww), asfloat(r3.xyzx));
            uint4 fxo_tmp_ssa_s32 = asuint((fxo_tmp_precise_s31));
            r8.xyz = fxo_tmp_ssa_s32.xyz;
            r3.x = asuint((dot(asfloat(r6.xyzx).xyz, asfloat(r1.xyzx).xyz).xxxx)).x;
            precise float4 fxo_tmp_precise_s33 = mad(asfloat(r6.wwww), asfloat(r1.wwww), (-asfloat(r3.xxxx)));
            uint4 fxo_tmp_ssa_s34 = asuint((fxo_tmp_precise_s33));
            r8.w = fxo_tmp_ssa_s34.w;
            g_gpuDecalsTransformBuffer[asuint(r4.yyyy).x].words[(asuint((0u).xxxx).x >> 2u) + 0u] = asuint(r5.xyzw).x;
            g_gpuDecalsTransformBuffer[asuint(r4.yyyy).x].words[(asuint((0u).xxxx).x >> 2u) + 1u] = asuint(r5.xyzw).y;
            g_gpuDecalsTransformBuffer[asuint(r4.yyyy).x].words[(asuint((0u).xxxx).x >> 2u) + 2u] = asuint(r5.xyzw).z;
            g_gpuDecalsTransformBuffer[asuint(r4.yyyy).x].words[(asuint((0u).xxxx).x >> 2u) + 3u] = asuint(r5.xyzw).w;
            g_gpuDecalsTransformBuffer[asuint(r4.yyyy).x].words[(asuint((16u).xxxx).x >> 2u) + 0u] = asuint(r8.xyzw).x;
            g_gpuDecalsTransformBuffer[asuint(r4.yyyy).x].words[(asuint((16u).xxxx).x >> 2u) + 1u] = asuint(r8.xyzw).y;
            g_gpuDecalsTransformBuffer[asuint(r4.yyyy).x].words[(asuint((16u).xxxx).x >> 2u) + 2u] = asuint(r8.xyzw).z;
            g_gpuDecalsTransformBuffer[asuint(r4.yyyy).x].words[(asuint((16u).xxxx).x >> 2u) + 3u] = asuint(r8.xyzw).w;
            g_gpuDecalsTransformBuffer[asuint(r4.yyyy).x].words[(asuint((32u).xxxx).x >> 2u) + 0u] = asuint(r7.xyzw).x;
            g_gpuDecalsTransformBuffer[asuint(r4.yyyy).x].words[(asuint((32u).xxxx).x >> 2u) + 1u] = asuint(r7.xyzw).y;
            g_gpuDecalsTransformBuffer[asuint(r4.yyyy).x].words[(asuint((32u).xxxx).x >> 2u) + 2u] = asuint(r7.xyzw).z;
            g_gpuDecalsTransformBuffer[asuint(r4.yyyy).x].words[(asuint((32u).xxxx).x >> 2u) + 3u] = asuint(r7.xyzw).w;
        }
        r4.x = (asint((r4.xxxx + (64u).xxxx))).x;
    }
    return;
}

[numthreads(64, 1, 1)]
void fxo_entry11(uint3 dispatchThreadID : SV_DispatchThreadID)
{
    uint4 r0 = 0u;
    uint4 r1 = 0u;
    uint4 r2 = 0u;
    uint4 r3 = 0u;

    uint4 fxo_tmp_ssa_s1 = asuint((asfloat(((asuint(uint4(dispatchThreadID, 0u).xxxx) < asuint(asuint(float4(g_FSQuadTCAdjust.x, g_FSQuadTCAdjust.y, asfloat(g_commandsCount), asfloat(g_gpuDecalsBlockCapacity)).zzzz)))) ? 0xffffffffu : 0u)));
    r0.x = fxo_tmp_ssa_s1.x;
    if (asuint((r0.xxxx).x) != 0u) {
        r0.x = asuint((asfloat(uint4(g_transformCommands[asuint(asuint(uint4(dispatchThreadID, 0u).xxxx)).x].words[(asuint((0u).xxxx).x >> 2u) + 0u], g_transformCommands[asuint(asuint(uint4(dispatchThreadID, 0u).xxxx)).x].words[(asuint((0u).xxxx).x >> 2u) + 0u], g_transformCommands[asuint(asuint(uint4(dispatchThreadID, 0u).xxxx)).x].words[(asuint((0u).xxxx).x >> 2u) + 0u], g_transformCommands[asuint(asuint(uint4(dispatchThreadID, 0u).xxxx)).x].words[(asuint((0u).xxxx).x >> 2u) + 0u])))).x;
        r1.xyzw = asuint((asfloat(uint4(g_transformCommands[asuint(asuint(uint4(dispatchThreadID, 0u).xxxx)).x].words[(asuint((8u).xxxx).x >> 2u) + 0u], g_transformCommands[asuint(asuint(uint4(dispatchThreadID, 0u).xxxx)).x].words[(asuint((8u).xxxx).x >> 2u) + 1u], g_transformCommands[asuint(asuint(uint4(dispatchThreadID, 0u).xxxx)).x].words[(asuint((8u).xxxx).x >> 2u) + 2u], g_transformCommands[asuint(asuint(uint4(dispatchThreadID, 0u).xxxx)).x].words[(asuint((8u).xxxx).x >> 2u) + 3u])))).xyzw;
        r2.xyzw = asuint((asfloat(uint4(g_transformCommands[asuint(asuint(uint4(dispatchThreadID, 0u).xxxx)).x].words[(asuint((24u).xxxx).x >> 2u) + 0u], g_transformCommands[asuint(asuint(uint4(dispatchThreadID, 0u).xxxx)).x].words[(asuint((24u).xxxx).x >> 2u) + 1u], g_transformCommands[asuint(asuint(uint4(dispatchThreadID, 0u).xxxx)).x].words[(asuint((24u).xxxx).x >> 2u) + 2u], g_transformCommands[asuint(asuint(uint4(dispatchThreadID, 0u).xxxx)).x].words[(asuint((24u).xxxx).x >> 2u) + 3u])))).xyzw;
        r3.xyzw = asuint((asfloat(uint4(g_transformCommands[asuint(asuint(uint4(dispatchThreadID, 0u).xxxx)).x].words[(asuint((40u).xxxx).x >> 2u) + 0u], g_transformCommands[asuint(asuint(uint4(dispatchThreadID, 0u).xxxx)).x].words[(asuint((40u).xxxx).x >> 2u) + 1u], g_transformCommands[asuint(asuint(uint4(dispatchThreadID, 0u).xxxx)).x].words[(asuint((40u).xxxx).x >> 2u) + 2u], g_transformCommands[asuint(asuint(uint4(dispatchThreadID, 0u).xxxx)).x].words[(asuint((40u).xxxx).x >> 2u) + 3u])))).xyzw;
        g_gpuDecalsLocalTransformBuffer[asuint(r0.xxxx).x].words[(asuint((0u).xxxx).x >> 2u) + 0u] = asuint(r1.xyzw).x;
        g_gpuDecalsLocalTransformBuffer[asuint(r0.xxxx).x].words[(asuint((0u).xxxx).x >> 2u) + 1u] = asuint(r1.xyzw).y;
        g_gpuDecalsLocalTransformBuffer[asuint(r0.xxxx).x].words[(asuint((0u).xxxx).x >> 2u) + 2u] = asuint(r1.xyzw).z;
        g_gpuDecalsLocalTransformBuffer[asuint(r0.xxxx).x].words[(asuint((0u).xxxx).x >> 2u) + 3u] = asuint(r1.xyzw).w;
        g_gpuDecalsLocalTransformBuffer[asuint(r0.xxxx).x].words[(asuint((16u).xxxx).x >> 2u) + 0u] = asuint(r2.xyzw).x;
        g_gpuDecalsLocalTransformBuffer[asuint(r0.xxxx).x].words[(asuint((16u).xxxx).x >> 2u) + 1u] = asuint(r2.xyzw).y;
        g_gpuDecalsLocalTransformBuffer[asuint(r0.xxxx).x].words[(asuint((16u).xxxx).x >> 2u) + 2u] = asuint(r2.xyzw).z;
        g_gpuDecalsLocalTransformBuffer[asuint(r0.xxxx).x].words[(asuint((16u).xxxx).x >> 2u) + 3u] = asuint(r2.xyzw).w;
        g_gpuDecalsLocalTransformBuffer[asuint(r0.xxxx).x].words[(asuint((32u).xxxx).x >> 2u) + 0u] = asuint(r3.xyzw).x;
        g_gpuDecalsLocalTransformBuffer[asuint(r0.xxxx).x].words[(asuint((32u).xxxx).x >> 2u) + 1u] = asuint(r3.xyzw).y;
        g_gpuDecalsLocalTransformBuffer[asuint(r0.xxxx).x].words[(asuint((32u).xxxx).x >> 2u) + 2u] = asuint(r3.xyzw).z;
        g_gpuDecalsLocalTransformBuffer[asuint(r0.xxxx).x].words[(asuint((32u).xxxx).x >> 2u) + 3u] = asuint(r3.xyzw).w;
    }
    return;
}

technique Animation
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

technique Atlas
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
        ComputeShader = compile cs_5_0 fxo_entry2();
    }
}

technique Emission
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
        ComputeShader = compile cs_5_0 fxo_entry3();
    }
}

technique Enable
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
        ComputeShader = compile cs_5_0 fxo_entry4();
    }
}

technique General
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

technique Parallax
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
        ComputeShader = compile cs_5_0 fxo_entry6();
    }
}

technique ReceiverTransform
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
        ComputeShader = compile cs_5_0 fxo_entry7();
    }
}

technique Remove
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
        ComputeShader = compile cs_5_0 fxo_entry8();
    }
}

technique Spawn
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
        ComputeShader = compile cs_5_0 fxo_entry9();
    }
}

technique Tick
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
        ComputeShader = compile cs_5_0 fxo_entry10();
    }
}

technique Transform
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
        ComputeShader = compile cs_5_0 fxo_entry11();
    }
}

