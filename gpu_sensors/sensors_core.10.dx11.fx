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

struct AFCascade
{
    float4x4 textureMatrix;
    float4x4 cullMatrix;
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

ubuffer EnvironmentSensorsParams
{
    float4 g_cooldownMapBounds;
    float4 g_cooldownMapParams;
    float g_sensorsGridDensity;
    float g_sensorsAreaRadius;
    uint g_sensorsCount;
    uint g_sensorsPadding0;
    uint g_cooldownMapDimensions;
    uint3 g_sensorsPadding1;
};

ubuffer VTConstants
{
    float4x4 g_vtFrustum0IndirectionTexMat;
    float4x4 g_vtFrustum1IndirectionTexMat;
    float4 g_vtFrustum0Params;
    float4 g_vtFrustum1Params;
    float4 g_vtAtlas0Params;
    float4 g_vtAtlas1Params;
    float4 g_vtAtlas2Params;
    float4 g_vtSlowCacheAtlas0Params;
    float4 g_vtSlowCacheAtlas1Params;
    float4 g_vtSlowCacheAtlas2Params;
    float4 g_vtParams;
    float4 g_vtSpaceSize;
};

ubuffer ActionFieldConstants
{
    AFCascade g_afCascade0[3];
    AFCascade g_afCascade1[3];
    AFCascade g_afCascade2[3];
    AFCascade g_afCascade3[3];
    AFCascade g_afCascadeHistory0[3];
    AFCascade g_afCascadeHistory1[3];
    AFCascade g_afCascadeHistory2[3];
    AFCascade g_afCascadeHistory3[3];
    float g_afElementsMask[11];
};

ubuffer WindSamplingParams
{
    float4 g_worldCenter;
    float4 g_worldCorner;
    float4 g_worldBounds;
    float4 g_worldBoundsInv;
    uint4 g_windMapDimensions;
    int4 g_cameraShift;
    float g_windDeltaTime;
    float g_windGrassInfluence;
    float g_windPadding2;
    float g_windPadding3;
};

ubuffer SensorFilterBuffer
{
    uint g_sensorsSeed;
    uint g_matkind;
    uint g_cooldownTicks;
    uint g_filterPadding;
    float g_windForceFrom;
    float g_windForceTo;
    float g_cooldownFrom;
    float g_cooldownTo;
};

// --- loose global constants ($Globals) ---
float2 g_FSQuadTCAdjust;
float4 g_afAtlasTexture0DRRParams;
float4 g_afAtlasTexture1DRRParams;
float4 g_afAtlasTexture2DRRParams;
float4 g_afAtlasTexture3DRRParams;
float4 g_afAtlasTexturePrevFrame0DRRParams;
float4 g_afAtlasTexturePrevFrame1DRRParams;
float4 g_afAtlasTexturePrevFrame2DRRParams;
float4 g_afAtlasTexturePrevFrame3DRRParams;
float4x4 g_vtHeightMapFrustum0IndirectionTexMat;
float4 g_vtHeightMapFrustum0Params;
float4 g_vtHeightMapAtlas0Params;
float4 g_vtDisplacementFadeParams;
float4 g_vtHeightMapFrustum0IndirectionTextureDRRParams;
float4 g_tessZoomThresholdAndScale = float4(0.0, -0.03, 0.3, 0.2);
uint g_systemGpuId;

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
selection int g_vtColorPassFilter = 9 : [1, 6, 7, 8, 9];
selection bool g_extendedEvent = false : [true, false];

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
Texture2D<int4> g_cooldownMapStatic;
StructuredBuffer g_sensorsBlocksIndirection;
struct fxo_structured_element_16 { uint words[4]; };
StructuredBuffer<fxo_structured_element_16> g_environmentSensorsStatic;
StructuredBuffer<uint> g_environmentSensorsCounterStatic;
Texture2D g_vtAtlas0Texture;
Texture2D g_vtAtlas1Texture;
Texture2D g_vtAtlas2Texture;
Texture2D g_vtSlowCacheAtlas0Texture;
Texture2D g_vtSlowCacheAtlas1Texture;
Texture2D g_vtSlowCacheAtlas2Texture;
Texture2D g_vtFrustum0IndirectionTexture;
Texture2D g_vtFrustum1IndirectionTexture;
Texture2D g_afAtlasTexture0;
Texture2D g_afAtlasTexture1;
Texture2D g_afAtlasTexture2;
Texture2D g_afAtlasTexture3;
Texture2D g_afAtlasTexturePrevFrame0;
Texture2D g_afAtlasTexturePrevFrame1;
Texture2D g_afAtlasTexturePrevFrame2;
Texture2D g_afAtlasTexturePrevFrame3;
Texture2D g_vtHeightMapAtlas0Texture;
Texture2D g_vtHeightMapFrustum0IndirectionTexture;
Texture3D g_windMap;
ByteAddressBuffer g_sensorDataStatic;
RWTexture2D<int> g_cooldownMap;
RWStructuredBuffer<uint> g_environmentSensorsCounter;
RWStructuredBuffer<fxo_structured_element_16> g_environmentSensors;
RWTexture3D g_windInputXRW;
RWTexture3D g_windInputYRW;
RWTexture3D g_windInputZRW;
RWByteAddressBuffer g_sensorData;
RWByteAddressBuffer g_sensorCounters;

SamplerState SS_FILTER_POINT_ADDRESS_WRAP_shared {
        AddressU = WRAP;
        AddressV = WRAP;
        AddressW = WRAP;
        MinFilter = POINT;
        MagFilter = POINT;
        MipFilter = POINT;
        MaxAnisotropy = 1;
        MipLODBias = 0.0;
};
SamplerState g_windMapSampler_shared {
        AddressU = CLAMP;
        AddressV = CLAMP;
        AddressW = CLAMP;
        MinFilter = LINEAR;
        MagFilter = LINEAR;
        MipFilter = LINEAR;
        MaxAnisotropy = 1;
        MipLODBias = 0.0;
};
sampler atlasIndirectHMSampler = sampler_state
{
    Texture = g_atlasIndirectHM;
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

sampler atlasTilesHMSampler = sampler_state
{
    Texture = g_atlasTilesHM;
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

[numthreads(1, 1, 1)]
void fxo_entry0()
{

    g_environmentSensorsCounter[asuint((0u).xxxx).x] = asuint((0u).xxxx).x;
    return;
}

[numthreads(64, 1, 1)]
void fxo_entry1(uint3 dispatchThreadID : SV_DispatchThreadID, uniform bool ExtendedEvent)
{
    uint4 r0 = 0u;
    uint4 r1 = 0u;
    uint4 r2 = 0u;
    uint4 r3 = 0u;

    uint4 fxo_tmp_ssa_s1 = asuint((asfloat(g_environmentSensorsCounterStatic[asuint((0u).xxxx).x]).xxxx.xxxx));
    r0.x = asuint(asfloat(((asuint(uint4(fxo_tmp_ssa_s1.x, fxo_tmp_ssa_s1.x, fxo_tmp_ssa_s1.x, fxo_tmp_ssa_s1.x)) < asuint(uint4(dispatchThreadID, 0u).xxxx))) ? 0xffffffffu : 0u)).x;
    if (asuint((r0.xxxx).x) != 0u) {
        return;
    }
    uint4 fxo_tmp_ssa_s2 = asuint((asfloat(uint4(g_environmentSensorsStatic[asuint(asuint(uint4(dispatchThreadID, 0u).xxxx)).x].words[(asuint((0u).xxxx).x >> 2u) + 0u], g_environmentSensorsStatic[asuint(asuint(uint4(dispatchThreadID, 0u).xxxx)).x].words[(asuint((0u).xxxx).x >> 2u) + 1u], g_environmentSensorsStatic[asuint(asuint(uint4(dispatchThreadID, 0u).xxxx)).x].words[(asuint((0u).xxxx).x >> 2u) + 2u], g_environmentSensorsStatic[asuint(asuint(uint4(dispatchThreadID, 0u).xxxx)).x].words[(asuint((0u).xxxx).x >> 2u) + 0u]))));
    precise float4 fxo_tmp_precise_s3 = (asfloat(uint4(fxo_tmp_ssa_s2.x, fxo_tmp_ssa_s2.y, fxo_tmp_ssa_s2.z, fxo_tmp_ssa_s2.x)) + (-float4(g_worldCorner.x, g_worldCorner.y, g_worldCorner.z, g_worldCorner.w).xyzx));
    uint4 fxo_tmp_ssa_s4 = asuint((fxo_tmp_precise_s3));
    precise float4 fxo_tmp_precise_s5 = (asfloat(uint4(asuint(fxo_tmp_ssa_s4).x, asuint(fxo_tmp_ssa_s4).y, asuint(fxo_tmp_ssa_s4).z, asuint(fxo_tmp_ssa_s4).x)) + (-float4(g_worldCenter.x, g_worldCenter.y, g_worldCenter.z, g_worldCenter.w).xyzx));
    uint4 fxo_tmp_ssa_s6 = asuint((fxo_tmp_precise_s5));
    precise float4 fxo_tmp_precise_s7 = (asfloat(uint4(asuint(fxo_tmp_ssa_s6).x, asuint(fxo_tmp_ssa_s6).y, asuint(fxo_tmp_ssa_s6).z, asuint(fxo_tmp_ssa_s6).x)) * float4(g_worldBoundsInv.x, g_worldBoundsInv.y, g_worldBoundsInv.z, g_worldBoundsInv.w).xyzx);
    uint4 fxo_tmp_ssa_s8 = asuint((fxo_tmp_precise_s7));
    r0.xyz = fxo_tmp_ssa_s2.xyz;
    r1.xyz = asuint(fxo_tmp_ssa_s8).xyz;
    r2.xyz = asuint(asfloat(((float4(1.0f, 1.0f, 1.0f, 0.0f) >= asfloat(uint4(asuint(fxo_tmp_ssa_s8).x, asuint(fxo_tmp_ssa_s8).y, asuint(fxo_tmp_ssa_s8).z, asuint(fxo_tmp_ssa_s8).x)))) ? 0xffffffffu : 0u)).xyz;
    r1.w = ((r2.yyyy & r2.xxxx)).w;
    r1.w = ((r2.zzzz & r1.wwww)).w;
    r2.xyz = asuint(asfloat(((asfloat(r1.xyzx) >= float4(0.0f, 0.0f, 0.0f, 0.0f))) ? 0xffffffffu : 0u)).xyz;
    r2.x = ((r2.yyyy & r2.xxxx)).x;
    r2.x = ((r2.zzzz & r2.xxxx)).x;
    r1.w = ((r1.wwww & r2.xxxx)).w;
    r1.w = ((r1.wwww & (1065353216u).xxxx)).w;
    uint4 fxo_tmp_ssa_s9 = asuint((g_windMap.SampleLevel(g_windMapSampler_shared, asfloat(r1.xyzx).xyz, (0.0f).xxxx.x).xyzw));
    precise float4 fxo_tmp_precise_s10 = (asfloat(uint4(fxo_tmp_ssa_s9.x, fxo_tmp_ssa_s9.y, fxo_tmp_ssa_s9.z, fxo_tmp_ssa_s9.x)) * asfloat(uint4(r1.w, r1.w, r1.w, r1.w)));
    uint4 fxo_tmp_ssa_s11 = asuint((fxo_tmp_precise_s10));
    uint4 fxo_tmp_expr_s12 = asuint(fxo_tmp_ssa_s11);
    uint4 fxo_tmp_expr_s13 = uint4(fxo_tmp_expr_s12.x, fxo_tmp_expr_s12.y, fxo_tmp_expr_s12.z, fxo_tmp_expr_s12.x);
    precise float4 fxo_expr_2 = float4(g_windForceFrom, g_windForceTo, g_cooldownFrom, g_cooldownTo);
    precise float4 fxo_precise_199 = (fxo_expr_2.xyxx * fxo_expr_2.xyxx);
    uint4 fxo_ssa_199_0 = asuint((fxo_precise_199));
    float4 fxo_expr_3 = asfloat(fxo_tmp_expr_s13);
    float4 fxo_expr_4 = dot(fxo_expr_3.xyz, fxo_expr_3.xyz).xxxx;
    uint fxo_expr_5 = asuint(fxo_ssa_199_0).x;
    uint4 fxo_ssa_208_0 = asuint((asfloat(((asfloat(uint4(asuint(fxo_expr_4).w, asuint(fxo_expr_4).w, asuint(fxo_expr_4).w, asuint(fxo_expr_4).w)) < asfloat(uint4(fxo_expr_5, fxo_expr_5, fxo_expr_5, fxo_expr_5)))) ? 0xffffffffu : 0u)));
    uint fxo_expr_6 = asuint(fxo_ssa_199_0).y;
    float4 fxo_expr_7 = asfloat(fxo_tmp_expr_s13);
    float4 fxo_expr_8 = dot(fxo_expr_7.xyz, fxo_expr_7.xyz).xxxx;
    uint4 fxo_ssa_215_0 = asuint((asfloat(((asfloat(uint4(fxo_expr_6, fxo_expr_6, fxo_expr_6, fxo_expr_6)) < asfloat(uint4(asuint(fxo_expr_8).w, asuint(fxo_expr_8).w, asuint(fxo_expr_8).w, asuint(fxo_expr_8).w)))) ? 0xffffffffu : 0u)));
    r1.xyz = asuint(fxo_tmp_ssa_s11).xyz;
    r1.w = asuint(dot(asfloat(fxo_tmp_expr_s13).xyz, asfloat(fxo_tmp_expr_s13).xyz).xxxx).w;
    r2.x = (asuint(uint4(fxo_ssa_215_0.y, fxo_ssa_215_0.y, fxo_ssa_215_0.y, fxo_ssa_215_0.y)) | asuint(uint4(fxo_ssa_208_0.x, fxo_ssa_208_0.x, fxo_ssa_208_0.x, fxo_ssa_208_0.x))).x;
    r2.y = fxo_ssa_215_0.y;
    if (asuint((r2.xxxx).x) != 0u) {
        return;
    }
    uint4 fxo_tmp_ssa_s23 = (asint((uint4(dispatchThreadID, 0u).xxxx + asuint(float4(asfloat(g_sensorsSeed), asfloat(g_matkind), asfloat(g_cooldownTicks), asfloat(g_filterPadding)).xxxx))));
    r2.x = asuint(((uint4(fxo_tmp_ssa_s23.x, fxo_tmp_ssa_s23.x, fxo_tmp_ssa_s23.x, fxo_tmp_ssa_s23.x) * (747796405u).xxxx) + (2891336453u).xxxx)).x;
    r2.y = (r2.xxxx >> ((28u).xxxx & 31u)).y;
    r2.y = (asint((r2.yyyy + (4u).xxxx))).y;
    r2.y = (r2.xxxx >> (r2.yyyy & 31u)).y;
    uint4 fxo_tmp_expr_s24 = (asuint(r2.xxxx) ^ asuint(r2.yyyy));
    r2.x = (uint4(fxo_tmp_expr_s24.x, fxo_tmp_expr_s24.x, fxo_tmp_expr_s24.x, fxo_tmp_expr_s24.x) * asuint((5.638329e-29f).xxxx)).x;
    r2.y = (r2.xxxx >> ((22u).xxxx & 31u)).y;
    uint4 fxo_tmp_ssa_s25 = (asuint(r2.xxxx) ^ asuint(r2.yyyy));
    r2.x = fxo_tmp_ssa_s25.x;
    r2.x = (r2.xxxx >> ((9u).xxxx & 31u)).x;
    r2.x = (asint((r2.xxxx + (1065353216u).xxxx))).x;
    precise float4 fxo_tmp_precise_s26 = (asfloat(r2.xxxx) + (-1.0f).xxxx);
    uint4 fxo_tmp_ssa_s27 = asuint((fxo_tmp_precise_s26));
    precise float4 fxo_expr_10 = float4(g_windForceFrom, g_windForceTo, g_cooldownFrom, g_cooldownTo);
    precise float4 fxo_precise_321 = ((-fxo_expr_10.zzzz) + fxo_expr_10.wwww);
    uint4 fxo_ssa_321_0 = asuint((fxo_precise_321));
    precise float4 fxo_precise_331 = (asfloat(uint4(asuint(fxo_ssa_321_0).y, asuint(fxo_ssa_321_0).y, asuint(fxo_ssa_321_0).y, asuint(fxo_ssa_321_0).y)) * asfloat(uint4(asuint(fxo_tmp_ssa_s27).x, asuint(fxo_tmp_ssa_s27).x, asuint(fxo_tmp_ssa_s27).x, asuint(fxo_tmp_ssa_s27).x)));
    uint4 fxo_ssa_331_0 = asuint((fxo_precise_331));
    precise float4 fxo_precise_338 = (asfloat(uint4(asuint(fxo_ssa_331_0).x, asuint(fxo_ssa_331_0).x, asuint(fxo_ssa_331_0).x, asuint(fxo_ssa_331_0).x)) + float4(g_windForceFrom, g_windForceTo, g_cooldownFrom, g_cooldownTo).zzzz);
    uint4 fxo_ssa_338_0 = asuint((fxo_precise_338));
    uint4 fxo_tmp_ssa_s34 = asuint((float4(asuint(float4(asfloat(g_cooldownMapDimensions), asfloat(g_sensorsPadding1.x), asfloat(g_sensorsPadding1.y), asfloat(g_sensorsPadding1.z)).xxxx))));
    precise float4 fxo_tmp_precise_s35 = (asfloat(r0.xxxz) + (-float4(g_cooldownMapBounds.x, g_cooldownMapBounds.y, g_cooldownMapBounds.z, g_cooldownMapBounds.w).xxxy));
    uint4 fxo_tmp_ssa_s36 = asuint((fxo_tmp_precise_s35));
    precise float4 fxo_tmp_precise_s37 = saturate((asfloat(uint4(asuint(fxo_tmp_ssa_s36).z, asuint(fxo_tmp_ssa_s36).z, asuint(fxo_tmp_ssa_s36).z, asuint(fxo_tmp_ssa_s36).w)) * float4(g_cooldownMapBounds.x, g_cooldownMapBounds.y, g_cooldownMapBounds.z, g_cooldownMapBounds.w).zzzw));
    uint4 fxo_tmp_ssa_s38 = asuint((fxo_tmp_precise_s37));
    precise float4 fxo_tmp_precise_s39 = (asfloat(uint4(asuint(fxo_tmp_ssa_s38).z, asuint(fxo_tmp_ssa_s38).z, asuint(fxo_tmp_ssa_s38).w, asuint(fxo_tmp_ssa_s38).z)) * asfloat(uint4(fxo_tmp_ssa_s34.y, fxo_tmp_ssa_s34.y, fxo_tmp_ssa_s34.y, fxo_tmp_ssa_s34.y)));
    uint4 fxo_tmp_ssa_s40 = asuint((fxo_tmp_precise_s39));
    uint4 fxo_tmp_ssa_s41 = asuint((asfloat(uint4(asfloat(uint4(asuint(fxo_tmp_ssa_s40).y, asuint(fxo_tmp_ssa_s40).y, asuint(fxo_tmp_ssa_s40).z, asuint(fxo_tmp_ssa_s40).y))))));
    r2.x = asuint(fxo_ssa_338_0).x;
    r2.yz = fxo_tmp_ssa_s41.yz;
    r2.w = asuint(fxo_tmp_ssa_s38).w;
    r2.w = (asuint(float4(asfloat(g_systemGpuId), 0.0f, 0.0f, 0.0f).xxxx) << ((2u).xxxx & 31u)).w;
    uint fxo_atomic_previous_389;
    g_sensorCounters.InterlockedAdd(asuint(r2.wwww).x, asuint((1u).xxxx).x, fxo_atomic_previous_389);
    r3.x = (fxo_atomic_previous_389.xxxx).x;
    r2.w = (r3.xxxx << ((5u).xxxx & 31u)).w;
    r3.x = (asint((r2.wwww + (32u).xxxx))).x;
    uint4 fxo_tmp_ssa_s42 = asuint((rsqrt(asfloat(r1.wwww))));
    precise float4 fxo_tmp_precise_s43 = (asfloat(r1.xyzx) * asfloat(uint4(fxo_tmp_ssa_s42.y, fxo_tmp_ssa_s42.y, fxo_tmp_ssa_s42.y, fxo_tmp_ssa_s42.y)));
    uint4 fxo_tmp_ssa_s44 = asuint((fxo_tmp_precise_s43));
    precise float4 fxo_tmp_precise_s45 = mad(asfloat(uint4(asuint(fxo_tmp_ssa_s44).x, asuint(fxo_tmp_ssa_s44).y, asuint(fxo_tmp_ssa_s44).z, asuint(fxo_tmp_ssa_s44).x)), float4(0.5f, 0.5f, 0.5f, 0.0f), float4(0.5f, 0.5f, 0.5f, 0.0f));
    uint4 fxo_tmp_ssa_s46 = asuint((fxo_tmp_precise_s45));
    uint4 fxo_tmp_ssa_s47 = asuint((asfloat(uint4(f32tof16(asfloat(uint4(asuint(fxo_tmp_ssa_s46).x, asuint(fxo_tmp_ssa_s46).y, asuint(fxo_tmp_ssa_s46).z, asuint(fxo_tmp_ssa_s46).x)).x), f32tof16(asfloat(uint4(asuint(fxo_tmp_ssa_s46).x, asuint(fxo_tmp_ssa_s46).y, asuint(fxo_tmp_ssa_s46).z, asuint(fxo_tmp_ssa_s46).x)).y), f32tof16(asfloat(uint4(asuint(fxo_tmp_ssa_s46).x, asuint(fxo_tmp_ssa_s46).y, asuint(fxo_tmp_ssa_s46).z, asuint(fxo_tmp_ssa_s46).x)).z), f32tof16(asfloat(uint4(asuint(fxo_tmp_ssa_s46).x, asuint(fxo_tmp_ssa_s46).y, asuint(fxo_tmp_ssa_s46).z, asuint(fxo_tmp_ssa_s46).x)).w)))));
    r1.xyz = fxo_tmp_ssa_s47.xyz;
    r3.y = fxo_tmp_ssa_s42.y;
    r1.xy = (r1.xyxx << (uint4(17u, 6u, 0u, 0u) & 31u)).xy;
    r1.y = ((r1.yyyy & (2096128u).xxxx)).y;
    uint4 fxo_tmp_ssa_s48 = ((uint4)((asuint(r1.zzzz) >> (asuint((5u).xxxx) & 31u)) & ((0xffffffffu >> ((32u - min(asuint((10u).xxxx), 32u)) & 31u)) & ((0u).xxxx - uint4(min(asuint((10u).xxxx), 32u) != 0u)))));
    uint4 fxo_tmp_ssa_s49 = ((uint4)((asuint(uint4(r1.x, r1.x, r1.x, r1.x)) & ~(((0xffffffffu >> ((32u - min(asuint((21u).xxxx), 32u)) & 31u)) & ((0u).xxxx - uint4(min(asuint((21u).xxxx), 32u) != 0u))) << (asuint((0u).xxxx) & 31u))) | ((asuint(uint4(r1.y, r1.y, r1.y, r1.y)) << (asuint((0u).xxxx) & 31u)) & (((0xffffffffu >> ((32u - min(asuint((21u).xxxx), 32u)) & 31u)) & ((0u).xxxx - uint4(min(asuint((21u).xxxx), 32u) != 0u))) << (asuint((0u).xxxx) & 31u)))));
    g_sensorData.Store(asuint(r3.xxxx).x + 0u, asuint(uint4(r0.x, r0.y, r0.z, asint((uint4(fxo_tmp_ssa_s49.x, fxo_tmp_ssa_s49.x, fxo_tmp_ssa_s49.x, fxo_tmp_ssa_s49.x) + uint4(fxo_tmp_ssa_s48.z, fxo_tmp_ssa_s48.z, fxo_tmp_ssa_s48.z, fxo_tmp_ssa_s48.z))).w)).x);
    g_sensorData.Store(asuint(r3.xxxx).x + 4u, asuint(uint4(r0.x, r0.y, r0.z, asint((uint4(fxo_tmp_ssa_s49.x, fxo_tmp_ssa_s49.x, fxo_tmp_ssa_s49.x, fxo_tmp_ssa_s49.x) + uint4(fxo_tmp_ssa_s48.z, fxo_tmp_ssa_s48.z, fxo_tmp_ssa_s48.z, fxo_tmp_ssa_s48.z))).w)).y);
    g_sensorData.Store(asuint(r3.xxxx).x + 8u, asuint(uint4(r0.x, r0.y, r0.z, asint((uint4(fxo_tmp_ssa_s49.x, fxo_tmp_ssa_s49.x, fxo_tmp_ssa_s49.x, fxo_tmp_ssa_s49.x) + uint4(fxo_tmp_ssa_s48.z, fxo_tmp_ssa_s48.z, fxo_tmp_ssa_s48.z, fxo_tmp_ssa_s48.z))).w)).z);
    g_sensorData.Store(asuint(r3.xxxx).x + 12u, asuint(uint4(r0.x, r0.y, r0.z, asint((uint4(fxo_tmp_ssa_s49.x, fxo_tmp_ssa_s49.x, fxo_tmp_ssa_s49.x, fxo_tmp_ssa_s49.x) + uint4(fxo_tmp_ssa_s48.z, fxo_tmp_ssa_s48.z, fxo_tmp_ssa_s48.z, fxo_tmp_ssa_s48.z))).w)).w);
    r0.w = asuint(asint((uint4(fxo_tmp_ssa_s49.x, fxo_tmp_ssa_s49.x, fxo_tmp_ssa_s49.x, fxo_tmp_ssa_s49.x) + uint4(fxo_tmp_ssa_s48.z, fxo_tmp_ssa_s48.z, fxo_tmp_ssa_s48.z, fxo_tmp_ssa_s48.z)))).w;
    r1.x = fxo_tmp_ssa_s49.x;
    r1.z = fxo_tmp_ssa_s48.z;
    r0.x = (asint((r3.xxxx + (16u).xxxx))).x;
    uint4 fxo_tmp_ssa_s50 = asuint((sqrt(asfloat(r1.wwww))));
    uint4 fxo_tmp_ssa_s51 = asuint((float4(0.0f, 0.0f, 0.0f, asfloat(15360u))));
    g_sensorData.Store(asuint(r0.xxxx).x + 0u, asuint(uint4(fxo_tmp_ssa_s50.x, fxo_tmp_ssa_s51.y, fxo_tmp_ssa_s51.z, fxo_tmp_ssa_s51.w)).x);
    g_sensorData.Store(asuint(r0.xxxx).x + 4u, asuint(uint4(fxo_tmp_ssa_s50.x, fxo_tmp_ssa_s51.y, fxo_tmp_ssa_s51.z, fxo_tmp_ssa_s51.w)).y);
    g_sensorData.Store(asuint(r0.xxxx).x + 8u, asuint(uint4(fxo_tmp_ssa_s50.x, fxo_tmp_ssa_s51.y, fxo_tmp_ssa_s51.z, fxo_tmp_ssa_s51.w)).z);
    g_sensorData.Store(asuint(r0.xxxx).x + 12u, asuint(uint4(fxo_tmp_ssa_s50.x, fxo_tmp_ssa_s51.y, fxo_tmp_ssa_s51.z, fxo_tmp_ssa_s51.w)).w);
    precise float4 fxo_tmp_precise_s52 = (asfloat(r2.xxxx) * (64.0f).xxxx);
    uint4 fxo_tmp_ssa_s53 = asuint((fxo_tmp_precise_s52));
    uint4 fxo_tmp_ssa_s54 = asuint((asfloat(int4(asfloat(uint4(asuint(fxo_tmp_ssa_s53).x, asuint(fxo_tmp_ssa_s53).x, asuint(fxo_tmp_ssa_s53).x, asuint(fxo_tmp_ssa_s53).x))))));
    InterlockedAdd(g_cooldownMap[asuint(r2.yzyy).xy], asint(asuint(uint4(fxo_tmp_ssa_s54.x, fxo_tmp_ssa_s54.x, fxo_tmp_ssa_s54.x, fxo_tmp_ssa_s54.x))).x);
    r0.x = fxo_tmp_ssa_s54.x;
    r1.x = fxo_tmp_ssa_s50.x;
    r1.yzw = fxo_tmp_ssa_s51.yzw;
    return;
}

[numthreads(64, 1, 1)]
void fxo_entry2(uint3 dispatchThreadID : SV_DispatchThreadID)
{
    uint4 r0 = 0u;
    uint4 r1 = 0u;
    uint4 r2 = 0u;

    precise float4 fxo_tmp_precise_s1 = (float4(g_time.x, g_time.y, g_time.z, g_time.w).xxxx * (8192.0f).xxxx);
    uint4 fxo_tmp_ssa_s2 = asuint((fxo_tmp_precise_s1));
    uint fxo_tmp_expr_s3 = asuint(fxo_tmp_ssa_s2).x;
    uint4 fxo_tmp_ssa_s4 = asuint((asfloat(uint4(asfloat(uint4(fxo_tmp_expr_s3, fxo_tmp_expr_s3, fxo_tmp_expr_s3, fxo_tmp_expr_s3))))));
    uint4 fxo_tmp_ssa_s5 = (asint((uint4(dispatchThreadID, 0u).xxxx + asuint(float4(asfloat(g_sensorsSeed), asfloat(g_matkind), asfloat(g_cooldownTicks), asfloat(g_filterPadding)).xxxx))));
    uint fxo_tmp_expr_s6 = fxo_tmp_ssa_s4.x;
    uint4 fxo_tmp_expr_s7 = uint4(fxo_tmp_expr_s6, fxo_tmp_expr_s6, fxo_tmp_expr_s6, fxo_tmp_expr_s6);
    uint fxo_tmp_expr_s8 = fxo_tmp_ssa_s5.y;
    uint4 fxo_tmp_expr_s9 = uint4(fxo_tmp_expr_s8, fxo_tmp_expr_s8, fxo_tmp_expr_s8, fxo_tmp_expr_s8);
    uint4 fxo_tmp_expr_s10 = (fxo_tmp_expr_s7 + fxo_tmp_expr_s9);
    r0.x = asuint(((uint4(asint(fxo_tmp_expr_s10).x, asint(fxo_tmp_expr_s10).x, asint(fxo_tmp_expr_s10).x, asint(fxo_tmp_expr_s10).x) * (747796405u).xxxx) + (2891336453u).xxxx)).x;
    r0.y = fxo_tmp_ssa_s5.y;
    r0.y = (r0.xxxx >> ((28u).xxxx & 31u)).y;
    r0.y = (asint((r0.yyyy + (4u).xxxx))).y;
    r0.y = (r0.xxxx >> (r0.yyyy & 31u)).y;
    uint4 fxo_tmp_expr_s11 = (asuint(r0.xxxx) ^ asuint(r0.yyyy));
    r0.x = (uint4(fxo_tmp_expr_s11.x, fxo_tmp_expr_s11.x, fxo_tmp_expr_s11.x, fxo_tmp_expr_s11.x) * asuint((5.638329e-29f).xxxx)).x;
    r0.y = (r0.xxxx >> ((22u).xxxx & 31u)).y;
    const uint4 fxo_dividend_142 = asuint(asfloat(uint4((asuint(r0.xxxx) ^ asuint(r0.yyyy)).x, (asuint(r0.xxxx) ^ asuint(r0.yyyy)).x, (asuint(r0.xxxx) ^ asuint(r0.yyyy)).x, (asuint(r0.xxxx) ^ asuint(r0.yyyy)).x)));
    const uint4 fxo_divisor_142 = asuint(float4(g_sensorsGridDensity, g_sensorsAreaRadius, asfloat(g_sensorsCount), asfloat(g_sensorsPadding0)).zzzz);
    const uint4 fxo_safe_divisor_142 = max(fxo_divisor_142, 1u);
    precise float4 fxo_tmp_precise_s12 = (float4(g_cameraPos.x, g_cameraPos.y, g_cameraPos.z, g_cameraPos.w).xxzx / float4(0.0f, 0.15f, 0.15f, 0.0f));
    uint4 fxo_tmp_ssa_s13 = asuint((fxo_tmp_precise_s12));
    uint4 fxo_tmp_ssa_s14 = asuint((asfloat(int4(asfloat(uint4(asuint(fxo_tmp_ssa_s13).y, asuint(fxo_tmp_ssa_s13).y, asuint(fxo_tmp_ssa_s13).z, asuint(fxo_tmp_ssa_s13).y))))));
    uint4 fxo_tmp_ssa_s15 = asuint((float4(asint(uint4(fxo_tmp_ssa_s14.y, fxo_tmp_ssa_s14.y, fxo_tmp_ssa_s14.z, fxo_tmp_ssa_s14.y)))));
    precise float4 fxo_tmp_precise_s16 = (asfloat(uint4(fxo_tmp_ssa_s15.y, fxo_tmp_ssa_s15.y, fxo_tmp_ssa_s15.z, fxo_tmp_ssa_s15.y)) * float4(0.0f, 0.15f, 0.15f, 0.0f));
    uint4 fxo_tmp_ssa_s17 = asuint((fxo_tmp_precise_s16));
    uint4 fxo_ssa_182_0 = (((uint4((fxo_divisor_142 == 0u ? 0xffffffffu : fxo_dividend_142 % fxo_safe_divisor_142).x, (fxo_divisor_142 == 0u ? 0xffffffffu : fxo_dividend_142 % fxo_safe_divisor_142).x, (fxo_divisor_142 == 0u ? 0xffffffffu : fxo_dividend_142 % fxo_safe_divisor_142).x, (fxo_divisor_142 == 0u ? 0xffffffffu : fxo_dividend_142 % fxo_safe_divisor_142).x) * (747796405u).xxxx) + (2891336453u).xxxx));
    r0.x = fxo_ssa_182_0.x;
    r0.yz = asuint(fxo_tmp_ssa_s17).yz;
    r0.w = (r0.xxxx >> ((28u).xxxx & 31u)).w;
    r0.w = (asint((r0.wwww + (4u).xxxx))).w;
    r0.w = (r0.xxxx >> (r0.wwww & 31u)).w;
    uint4 fxo_tmp_expr_s18 = (asuint(r0.xxxx) ^ asuint(r0.wwww));
    r0.x = (uint4(fxo_tmp_expr_s18.x, fxo_tmp_expr_s18.x, fxo_tmp_expr_s18.x, fxo_tmp_expr_s18.x) * asuint((5.638329e-29f).xxxx)).x;
    r0.w = (r0.xxxx >> ((22u).xxxx & 31u)).w;
    r1.x = (asuint(r0.xxxx) ^ asuint(r0.wwww)).x;
    r1.y = (asint((r1.xxxx + (1u).xxxx))).y;
    int4 fxo_expr_8 = (r1.xxxy * uint4(1664525u, 0u, 0u, 1664525u));
    int4 fxo_expr_9 = (fxo_expr_8 + uint4(1013904223u, 0u, 0u, 1013904223u));
    uint4 fxo_expr_10 = uint4(fxo_expr_9.w, fxo_expr_9.w, fxo_expr_9.w, fxo_expr_9.w);
    int4 fxo_expr_11 = (fxo_expr_10 * (1664525u).xxxx);
    uint4 fxo_expr_12 = uint4(fxo_expr_9.x, fxo_expr_9.x, fxo_expr_9.x, fxo_expr_9.x);
    int4 fxo_expr_13 = (fxo_expr_11 + fxo_expr_12);
    int4 fxo_expr_14 = (r1.xxxy * uint4(1664525u, 0u, 0u, 1664525u));
    int4 fxo_expr_15 = (fxo_expr_14 + uint4(1013904223u, 0u, 0u, 1013904223u));
    uint4 fxo_tmp_ssa_s25 = ((r1.xxxy * uint4(1664525u, 0u, 0u, 1664525u)) + uint4(1013904223u, 0u, 0u, 1013904223u));
    r0.x = asuint(fxo_tmp_ssa_s25).x;
    r0.w = asuint(fxo_tmp_ssa_s25).w;
    r1.x = asuint(((uint4(fxo_expr_9.w, fxo_expr_9.w, fxo_expr_9.w, fxo_expr_9.w) * (1664525u).xxxx) + uint4(fxo_expr_9.x, fxo_expr_9.x, fxo_expr_9.x, fxo_expr_9.x))).x;
    r1.y = asuint(((uint4(fxo_expr_13.x, fxo_expr_13.x, fxo_expr_13.x, fxo_expr_13.x) * (1664525u).xxxx) + uint4(fxo_expr_15.w, fxo_expr_15.w, fxo_expr_15.w, fxo_expr_15.w))).y;
    r0.xw = (r1.xxxy >> (uint4(16u, 0u, 0u, 16u) & 31u)).xw;
    uint4 fxo_expr_16 = (asuint(r0.xxxw) ^ asuint(r1.xxxy));
    uint4 fxo_expr_17 = uint4(fxo_expr_16.w, fxo_expr_16.w, fxo_expr_16.w, fxo_expr_16.w);
    int4 fxo_expr_18 = (fxo_expr_17 * (1664525u).xxxx);
    uint4 fxo_expr_19 = uint4(fxo_expr_16.x, fxo_expr_16.x, fxo_expr_16.x, fxo_expr_16.x);
    int4 fxo_expr_20 = (fxo_expr_18 + fxo_expr_19);
    uint4 fxo_expr_21 = (asuint(r0.xxxw) ^ asuint(r1.xxxy));
    uint4 fxo_tmp_ssa_s31 = (asuint(r0.xxxw) ^ asuint(r1.xxxy));
    r0.x = fxo_tmp_ssa_s31.x;
    r0.w = fxo_tmp_ssa_s31.w;
    r1.x = asuint(((uint4(fxo_expr_16.w, fxo_expr_16.w, fxo_expr_16.w, fxo_expr_16.w) * (1664525u).xxxx) + uint4(fxo_expr_16.x, fxo_expr_16.x, fxo_expr_16.x, fxo_expr_16.x))).x;
    r1.z = asuint(((uint4(fxo_expr_20.x, fxo_expr_20.x, fxo_expr_20.x, fxo_expr_20.x) * (1664525u).xxxx) + uint4(fxo_expr_21.w, fxo_expr_21.w, fxo_expr_21.w, fxo_expr_21.w))).z;
    r0.xw = (r1.xxxz >> (uint4(16u, 0u, 0u, 16u) & 31u)).xw;
    uint4 fxo_tmp_ssa_s32 = (asuint(r0.xxxw) ^ asuint(r1.xxxz));
    r0.x = fxo_tmp_ssa_s32.x;
    r0.w = fxo_tmp_ssa_s32.w;
    r0.xw = (r0.xxxw >> (uint4(9u, 0u, 0u, 9u) & 31u)).xw;
    r0.xw = (asint((r0.xxxw + uint4(1065353216u, 0u, 0u, 1065353216u)))).xw;
    precise float4 fxo_tmp_precise_s33 = (asfloat(r0.xxxw) + float4(-1.0f, 0.0f, 0.0f, -1.0f));
    uint4 fxo_tmp_ssa_s34 = asuint((fxo_tmp_precise_s33));
    precise float4 fxo_tmp_precise_s35 = mad(asfloat(uint4(asuint(fxo_tmp_ssa_s34).x, asuint(fxo_tmp_ssa_s34).x, asuint(fxo_tmp_ssa_s34).x, asuint(fxo_tmp_ssa_s34).w)), float4(2.0f, 0.0f, 0.0f, 2.0f), float4(-1.0f, 0.0f, 0.0f, -1.0f));
    uint4 fxo_tmp_ssa_s36 = asuint((fxo_tmp_precise_s35));
    precise float4 fxo_tmp_precise_s37 = (asfloat(uint4(asuint(fxo_tmp_ssa_s36).x, asuint(fxo_tmp_ssa_s36).x, asuint(fxo_tmp_ssa_s36).x, asuint(fxo_tmp_ssa_s36).w)) * float4(g_sensorsGridDensity, g_sensorsAreaRadius, asfloat(g_sensorsCount), asfloat(g_sensorsPadding0)).yyyy);
    uint4 fxo_tmp_ssa_s38 = asuint((fxo_tmp_precise_s37));
    precise float4 fxo_tmp_precise_s39 = (asfloat(uint4(r0.y, r0.z, r0.y, r0.y)) + asfloat(uint4(asuint(fxo_tmp_ssa_s38).x, asuint(fxo_tmp_ssa_s38).w, asuint(fxo_tmp_ssa_s38).x, asuint(fxo_tmp_ssa_s38).x)));
    uint4 fxo_tmp_ssa_s40 = asuint((fxo_tmp_precise_s39));
    precise float4 fxo_tmp_precise_s41 = (asfloat(uint4(asuint(fxo_tmp_ssa_s40).x, asuint(fxo_tmp_ssa_s40).y, asuint(fxo_tmp_ssa_s40).x, asuint(fxo_tmp_ssa_s40).x)) / float4(g_sensorsGridDensity, g_sensorsAreaRadius, asfloat(g_sensorsCount), asfloat(g_sensorsPadding0)).xxxx);
    uint4 fxo_tmp_ssa_s42 = asuint((fxo_tmp_precise_s41));
    uint4 fxo_tmp_ssa_s43 = asuint((asfloat(int4(asfloat(uint4(asuint(fxo_tmp_ssa_s42).x, asuint(fxo_tmp_ssa_s42).y, asuint(fxo_tmp_ssa_s42).x, asuint(fxo_tmp_ssa_s42).x))))));
    uint4 fxo_tmp_ssa_s44 = asuint((float4(asint(uint4(fxo_tmp_ssa_s43.x, fxo_tmp_ssa_s43.y, fxo_tmp_ssa_s43.x, fxo_tmp_ssa_s43.x)))));
    precise float4 fxo_tmp_precise_s45 = (asfloat(uint4(fxo_tmp_ssa_s44.x, fxo_tmp_ssa_s44.x, fxo_tmp_ssa_s44.y, fxo_tmp_ssa_s44.x)) * float4(g_sensorsGridDensity, g_sensorsAreaRadius, asfloat(g_sensorsCount), asfloat(g_sensorsPadding0)).xxxx);
    uint4 fxo_tmp_ssa_s46 = asuint((fxo_tmp_precise_s45));
    precise float4 fxo_tmp_precise_s47 = (asfloat(uint4(asuint(fxo_tmp_ssa_s46).x, asuint(fxo_tmp_ssa_s46).z, asuint(fxo_tmp_ssa_s46).x, asuint(fxo_tmp_ssa_s46).x)) + (-float4(g_cooldownMapBounds.x, g_cooldownMapBounds.y, g_cooldownMapBounds.z, g_cooldownMapBounds.w).xyxx));
    uint4 fxo_tmp_ssa_s48 = asuint((fxo_tmp_precise_s47));
    precise float4 fxo_tmp_precise_s49 = saturate((asfloat(uint4(asuint(fxo_tmp_ssa_s48).x, asuint(fxo_tmp_ssa_s48).y, asuint(fxo_tmp_ssa_s48).x, asuint(fxo_tmp_ssa_s48).x)) * float4(g_cooldownMapBounds.x, g_cooldownMapBounds.y, g_cooldownMapBounds.z, g_cooldownMapBounds.w).zwzz));
    uint4 fxo_tmp_ssa_s50 = asuint((fxo_tmp_precise_s49));
    uint4 fxo_tmp_ssa_s51 = asuint((g_cooldownMapStatic.GatherRed(SS_FILTER_POINT_ADDRESS_WRAP_shared, asfloat(uint4(asuint(fxo_tmp_ssa_s50).x, asuint(fxo_tmp_ssa_s50).y, asuint(fxo_tmp_ssa_s50).x, asuint(fxo_tmp_ssa_s50).x)).xy).xyzw));
    uint4 fxo_tmp_ssa_s52 = ((uint4)(max(asuint(fxo_tmp_ssa_s51.ywyy), asuint(fxo_tmp_ssa_s51.xzxx))));
    uint4 fxo_tmp_ssa_s53 = ((uint4)(max(asuint(uint4(fxo_tmp_ssa_s52.y, fxo_tmp_ssa_s52.y, fxo_tmp_ssa_s52.y, fxo_tmp_ssa_s52.y)), asuint(uint4(fxo_tmp_ssa_s52.x, fxo_tmp_ssa_s52.x, fxo_tmp_ssa_s52.x, fxo_tmp_ssa_s52.x)))));
    uint4 fxo_tmp_ssa_s54 = asuint((float4(asint(uint4(fxo_tmp_ssa_s53.x, fxo_tmp_ssa_s53.x, fxo_tmp_ssa_s53.x, fxo_tmp_ssa_s53.x)))));
    r0.x = asuint(fxo_tmp_ssa_s46).x;
    r0.y = fxo_tmp_ssa_s44.y;
    r0.z = asuint(fxo_tmp_ssa_s46).z;
    r0.w = asuint(fxo_tmp_ssa_s38).w;
    r1.x = asuint(asfloat(((asfloat(uint4(fxo_tmp_ssa_s54.x, fxo_tmp_ssa_s54.x, fxo_tmp_ssa_s54.x, fxo_tmp_ssa_s54.x)) < (0.064f).xxxx)) ? 0xffffffffu : 0u)).x;
    r1.y = fxo_tmp_ssa_s52.y;
    r1.zw = fxo_tmp_ssa_s51.zw;
    if (asuint((r1.xxxx).x) != 0u) {
        r1.xy = asuint((max(asfloat(r0.xzxx), float4(g_atlasDescHM.bound.x, g_atlasDescHM.bound.y, g_atlasDescHM.bound.z, g_atlasDescHM.bound.w).xyxx))).xy;
        r1.xy = asuint((min(asfloat(r1.xyxx), float4(g_atlasDescHM.bound.x, g_atlasDescHM.bound.y, g_atlasDescHM.bound.z, g_atlasDescHM.bound.w).zwzz))).xy;
        precise float4 fxo_tmp_precise_s55 = (asfloat(r1.xyxx) + (-float4(g_atlasDescHM.bound.x, g_atlasDescHM.bound.y, g_atlasDescHM.bound.z, g_atlasDescHM.bound.w).xyxx));
        uint4 fxo_tmp_ssa_s56 = asuint((fxo_tmp_precise_s55));
        r1.xy = fxo_tmp_ssa_s56.xy;
        precise float4 fxo_tmp_precise_s57 = (asfloat(r1.xxxy) * float4(g_atlasDescHM.grid.x, g_atlasDescHM.grid.y, g_atlasDescHM.grid.z, g_atlasDescHM.grid.w).xxxy);
        uint4 fxo_tmp_ssa_s58 = asuint((fxo_tmp_precise_s57));
        r1.zw = fxo_tmp_ssa_s58.zw;
        r1.zw = asuint((floor(asfloat(r1.zzzw)))).zw;
        precise float4 fxo_tmp_precise_s59 = (float4(1.0f, 1.0f, 1.0f, 1.0f) / float4(g_atlasDescHM.grid.x, g_atlasDescHM.grid.y, g_atlasDescHM.grid.z, g_atlasDescHM.grid.w).zwzz);
        uint4 fxo_tmp_ssa_s60 = asuint((fxo_tmp_precise_s59));
        r2.xy = fxo_tmp_ssa_s60.xy;
        precise float4 fxo_tmp_precise_s61 = (asfloat(r2.xyxx) + float4(-1.0f, -1.0f, 0.0f, 0.0f));
        uint4 fxo_tmp_ssa_s62 = asuint((fxo_tmp_precise_s61));
        r2.xy = fxo_tmp_ssa_s62.xy;
        r1.zw = asuint((max(asfloat(r1.zzzw), float4(0.0f, 0.0f, 0.0f, 0.0f)))).zw;
        r1.zw = asuint((min(asfloat(r2.xxxy), asfloat(r1.zzzw)))).zw;
        precise float4 fxo_tmp_precise_s63 = mad(asfloat(r1.xyxx), float4(g_atlasDescHM.grid.x, g_atlasDescHM.grid.y, g_atlasDescHM.grid.z, g_atlasDescHM.grid.w).xyxx, (-asfloat(r1.zwzz)));
        uint4 fxo_tmp_ssa_s64 = asuint((fxo_tmp_precise_s63));
        r1.xy = fxo_tmp_ssa_s64.xy;
        precise float4 fxo_precise_563 = (asfloat(r1.zzzw) + float4(0.0f, 0.0f, 0.5f, 0.5f));
        uint4 fxo_ssa_563_0 = asuint((fxo_precise_563));
        r1.zw = fxo_ssa_563_0.zw;
        precise float4 fxo_tmp_precise_s67 = (asfloat(r1.zzzw) * float4(g_atlasDescHM.grid.x, g_atlasDescHM.grid.y, g_atlasDescHM.grid.z, g_atlasDescHM.grid.w).zzzw);
        uint4 fxo_tmp_ssa_s68 = asuint((fxo_tmp_precise_s67));
        r1.zw = fxo_tmp_ssa_s68.zw;
        r1.z = asuint((tex2Dlod(atlasIndirectHMSampler, float4(asfloat(r1.zwzz).xy, 0.0f, (0.0f).xxxx.x)).yzxw)).z;
        precise float4 fxo_tmp_precise_s69 = (asfloat(r1.zzzz) * float4(g_atlasDescHM.grid.x, g_atlasDescHM.grid.y, g_atlasDescHM.grid.z, g_atlasDescHM.grid.w).zzzz);
        uint4 fxo_tmp_ssa_s70 = asuint((fxo_tmp_precise_s69));
        r1.w = fxo_tmp_ssa_s70.w;
        r2.y = asuint((floor(asfloat(r1.wwww)))).y;
        precise float4 fxo_tmp_precise_s71 = (asfloat(r2.yyyy) / float4(g_atlasDescHM.grid.x, g_atlasDescHM.grid.y, g_atlasDescHM.grid.z, g_atlasDescHM.grid.w).zzzz);
        uint4 fxo_tmp_ssa_s72 = asuint((fxo_tmp_precise_s71));
        r1.w = fxo_tmp_ssa_s72.w;
        precise float4 fxo_tmp_precise_s73 = ((-asfloat(r1.wwww)) + asfloat(r1.zzzz));
        uint4 fxo_tmp_ssa_s74 = asuint((fxo_tmp_precise_s73));
        r1.z = fxo_tmp_ssa_s74.z;
        r2.x = asuint((floor(asfloat(r1.zzzz)))).x;
        precise float4 fxo_tmp_precise_s75 = mad(asfloat(r2.xxxy), float4(g_atlasDescHM.tex.x, g_atlasDescHM.tex.y, g_atlasDescHM.tex.z, g_atlasDescHM.tex.w).zzzz, float4(g_atlasDescHM.tex.x, g_atlasDescHM.tex.y, g_atlasDescHM.tex.z, g_atlasDescHM.tex.w).wwww);
        uint4 fxo_tmp_ssa_s76 = asuint((fxo_tmp_precise_s75));
        r1.zw = fxo_tmp_ssa_s76.zw;
        precise float4 fxo_precise_639 = (asfloat(r1.zzzw) + float4(0.0f, 0.0f, 0.5f, 0.5f));
        uint4 fxo_ssa_639_0 = asuint((fxo_precise_639));
        r1.zw = fxo_ssa_639_0.zw;
        precise float4 fxo_tmp_precise_s77 = (asfloat(r1.zzzw) * float4(g_atlasDescHM.tex.x, g_atlasDescHM.tex.y, g_atlasDescHM.tex.z, g_atlasDescHM.tex.w).xxxy);
        uint4 fxo_tmp_ssa_s78 = asuint((fxo_tmp_precise_s77));
        r1.zw = fxo_tmp_ssa_s78.zw;
        precise float4 fxo_tmp_precise_s79 = (asfloat(r2.xyxx) + float4(1.0f, 1.0f, 0.0f, 0.0f));
        uint4 fxo_tmp_ssa_s80 = asuint((fxo_tmp_precise_s79));
        r2.xy = fxo_tmp_ssa_s80.xy;
        precise float4 fxo_tmp_precise_s81 = mad(asfloat(r2.xyxx), float4(g_atlasDescHM.tex.x, g_atlasDescHM.tex.y, g_atlasDescHM.tex.z, g_atlasDescHM.tex.w).zzzz, (-float4(g_atlasDescHM.tex.x, g_atlasDescHM.tex.y, g_atlasDescHM.tex.z, g_atlasDescHM.tex.w).wwww));
        uint4 fxo_tmp_ssa_s82 = asuint((fxo_tmp_precise_s81));
        r2.xy = fxo_tmp_ssa_s82.xy;
        precise float4 fxo_tmp_precise_s83 = (asfloat(r2.xyxx) + float4(-0.5f, -0.5f, 0.0f, 0.0f));
        uint4 fxo_tmp_ssa_s84 = asuint((fxo_tmp_precise_s83));
        r2.xy = fxo_tmp_ssa_s84.xy;
        precise float4 fxo_tmp_precise_s85 = mad(asfloat(r2.xyxx), float4(g_atlasDescHM.tex.x, g_atlasDescHM.tex.y, g_atlasDescHM.tex.z, g_atlasDescHM.tex.w).xyxx, (-asfloat(r1.zwzz)));
        uint4 fxo_tmp_ssa_s86 = asuint((fxo_tmp_precise_s85));
        r2.xy = fxo_tmp_ssa_s86.xy;
        precise float4 fxo_tmp_precise_s87 = mad(asfloat(r1.xyxx), asfloat(r2.xyxx), asfloat(r1.zwzz));
        uint4 fxo_tmp_ssa_s88 = asuint((fxo_tmp_precise_s87));
        r1.xy = fxo_tmp_ssa_s88.xy;
        r0.y = asuint((tex2Dlod(atlasTilesHMSampler, float4(asfloat(r1.xyxx).xy, 0.0f, (0.0f).xxxx.x)).yxzw)).y;
        uint fxo_atomic_previous_722;
        InterlockedAdd(g_environmentSensorsCounter[asuint(uint4(0u, 0u, 0u, 0u)).x], asuint((1u).xxxx).x, fxo_atomic_previous_722);
        r1.x = (fxo_atomic_previous_722.xxxx).x;
        r0.w = asuint(((0.0f).xxxx)).w;
        g_environmentSensors[asuint(r1.xxxx).x].words[(asuint((0u).xxxx).x >> 2u) + 0u] = asuint(r0.xyzw).x;
        g_environmentSensors[asuint(r1.xxxx).x].words[(asuint((0u).xxxx).x >> 2u) + 1u] = asuint(r0.xyzw).y;
        g_environmentSensors[asuint(r1.xxxx).x].words[(asuint((0u).xxxx).x >> 2u) + 2u] = asuint(r0.xyzw).z;
        g_environmentSensors[asuint(r1.xxxx).x].words[(asuint((0u).xxxx).x >> 2u) + 3u] = asuint(r0.xyzw).w;
    }
    return;
}

[numthreads(16, 16, 1)]
void fxo_entry3(uint3 dispatchThreadID : SV_DispatchThreadID)
{
    uint4 r0 = 0u;

    uint4 fxo_tmp_ssa_s1 = asuint((((float4)asfloat(asuint(g_cooldownMap[asint(asuint(uint4(dispatchThreadID, 0u).xyyy)).xy]))).xyzw));
    r0.x = fxo_tmp_ssa_s1.x;
    if (asuint((r0.xxxx).x) == 0u) {
        return;
    }
    uint4 fxo_tmp_ssa_s2 = asuint((float4(asuint(float4(asfloat(g_sensorsSeed), asfloat(g_matkind), asfloat(g_cooldownTicks), asfloat(g_filterPadding)).zzzz))));
    precise float4 fxo_tmp_precise_s3 = (asfloat(uint4(fxo_tmp_ssa_s2.y, fxo_tmp_ssa_s2.y, fxo_tmp_ssa_s2.y, fxo_tmp_ssa_s2.y)) * (0.033333335f).xxxx);
    uint4 fxo_tmp_ssa_s4 = asuint((fxo_tmp_precise_s3));
    uint fxo_tmp_expr_s5 = asuint(fxo_tmp_ssa_s4).y;
    precise float4 fxo_tmp_precise_s6 = (asfloat(uint4(fxo_tmp_expr_s5, fxo_tmp_expr_s5, fxo_tmp_expr_s5, fxo_tmp_expr_s5)) * (64.0f).xxxx);
    uint4 fxo_tmp_ssa_s7 = asuint((fxo_tmp_precise_s6));
    uint fxo_tmp_expr_s8 = asuint(fxo_tmp_ssa_s7).y;
    uint4 fxo_tmp_ssa_s9 = asuint((asfloat(int4(asfloat(uint4(fxo_tmp_expr_s8, fxo_tmp_expr_s8, fxo_tmp_expr_s8, fxo_tmp_expr_s8))))));
    uint fxo_tmp_expr_s10 = fxo_tmp_ssa_s9.y;
    uint4 fxo_tmp_expr_s11 = uint4(fxo_tmp_expr_s10, fxo_tmp_expr_s10, fxo_tmp_expr_s10, fxo_tmp_expr_s10);
    uint4 fxo_tmp_expr_s12 = uint4(r0.x, r0.x, r0.x, r0.x);
    uint4 fxo_tmp_expr_s13 = ((0u - fxo_tmp_expr_s11) + fxo_tmp_expr_s12);
    uint4 fxo_tmp_ssa_s14 = ((uint4)(asuint(max(asint(uint4(asint(fxo_tmp_expr_s13).x, asint(fxo_tmp_expr_s13).x, asint(fxo_tmp_expr_s13).x, asint(fxo_tmp_expr_s13).x)), asint((0u).xxxx)))));
    g_cooldownMap[uint2(dispatchThreadID.x, dispatchThreadID.y)] = (asint(uint4(fxo_tmp_ssa_s14.x, fxo_tmp_ssa_s14.x, fxo_tmp_ssa_s14.x, fxo_tmp_ssa_s14.x))).x;
    r0.x = fxo_tmp_ssa_s14.x;
    r0.y = fxo_tmp_ssa_s9.y;
    return;
}

technique ClearCounters
{
    pass Pass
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

technique FilterEvents
{
    pass Pass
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
        ComputeShader = compile cs_5_0 fxo_entry1(g_extendedEvent);
    }
}

technique SampleBlocks
{
    pass Pass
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

technique TickCooldownMap
{
    pass Pass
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

