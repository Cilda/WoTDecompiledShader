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
uint g_width;
uint g_height;
int g_stepAmount;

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
Texture2D g_distanceMapStatic;
Texture2D g_jfaSource;
RWTexture2D g_jfaResult;
RWTexture2D g_distanceMap;

[numthreads(8, 8, 1)]
void fxo_entry0(uint3 dispatchThreadID : SV_DispatchThreadID)
{
    uint4 r0 = 0u;

    uint4 fxo_tmp_ssa_s1 = uint4(dispatchThreadID, 0u).xyxx;
    uint4 fxo_tmp_ssa_s2 = asuint((float4(0.0f, 0.0f, 0.0f, 0.0f)));
    uint4 fxo_tmp_ssa_s3 = asuint((g_jfaSource.Load(asint(uint4(fxo_tmp_ssa_s1.x, fxo_tmp_ssa_s1.y, fxo_tmp_ssa_s2.z, fxo_tmp_ssa_s2.w)).xyz).xyzw));
    uint4 fxo_tmp_ssa_s4 = asuint((float4(uint4(dispatchThreadID, 0u).xxxy)));
    precise float4 fxo_tmp_precise_s5 = ((-asfloat(uint4(fxo_tmp_ssa_s3.x, fxo_tmp_ssa_s3.y, fxo_tmp_ssa_s3.x, fxo_tmp_ssa_s3.x))) + asfloat(uint4(fxo_tmp_ssa_s4.z, fxo_tmp_ssa_s4.w, fxo_tmp_ssa_s4.z, fxo_tmp_ssa_s4.z)));
    uint4 fxo_tmp_ssa_s6 = asuint((fxo_tmp_precise_s5));
    uint4 fxo_tmp_expr_s7 = asuint(fxo_tmp_ssa_s6);
    uint4 fxo_tmp_expr_s8 = uint4(fxo_tmp_expr_s7.x, fxo_tmp_expr_s7.y, fxo_tmp_expr_s7.x, fxo_tmp_expr_s7.x);
    float4 fxo_tmp_expr_s9 = asfloat(fxo_tmp_expr_s8);
    float4 fxo_tmp_expr_s10 = dot(fxo_tmp_expr_s9.xy, fxo_tmp_expr_s9.xy).xxxx;
    uint4 fxo_tmp_ssa_s11 = asuint((sqrt(asfloat(uint4(asuint(fxo_tmp_expr_s10).x, asuint(fxo_tmp_expr_s10).x, asuint(fxo_tmp_expr_s10).x, asuint(fxo_tmp_expr_s10).x)))));
    g_distanceMap[uint2(dispatchThreadID.x, dispatchThreadID.y)] = asfloat(uint4(fxo_tmp_ssa_s11.x, fxo_tmp_ssa_s11.x, fxo_tmp_ssa_s11.x, fxo_tmp_ssa_s11.x));
    r0.x = fxo_tmp_ssa_s11.x;
    r0.y = asuint(fxo_tmp_ssa_s6).y;
    r0.zw = fxo_tmp_ssa_s4.zw;
    return;
}

[numthreads(8, 8, 1)]
void fxo_entry1(uint3 dispatchThreadID : SV_DispatchThreadID)
{
    uint4 r0 = 0u;
    uint4 r1 = 0u;
    uint4 r2 = 0u;
    uint4 r3 = 0u;
    uint4 r4 = 0u;

    uint4 fxo_tmp_ssa_s1 = (asint((asuint(float4(g_FSQuadTCAdjust.x, g_FSQuadTCAdjust.y, asfloat(g_width), asfloat(g_height)).zwzw) + uint4(4294967295u, 4294967295u, 4294967295u, 4294967295u))));
    uint4 fxo_tmp_ssa_s2 = ((uint4)(min(asuint(fxo_tmp_ssa_s1.zwzz), asuint(uint4(dispatchThreadID, 0u).xyxx))));
    uint4 fxo_ssa_40_0 = asuint((float4(0.0f, 0.0f, 0.0f, 0.0f)));
    uint4 fxo_ssa_48_0 = asuint((g_distanceMapStatic.Load(asint(uint4(fxo_tmp_ssa_s2.x, fxo_tmp_ssa_s2.y, fxo_ssa_40_0.z, fxo_ssa_40_0.w)).xyz).xyzw));
    r0.xyzw = fxo_tmp_ssa_s1.xyzw;
    r1.x = asuint(asfloat((((0.001f).xxxx >= asfloat(uint4(fxo_ssa_48_0.x, fxo_ssa_48_0.x, fxo_ssa_48_0.x, fxo_ssa_48_0.x)))) ? 0xffffffffu : 0u)).x;
    r1.y = fxo_tmp_ssa_s2.y;
    r1.zw = fxo_ssa_40_0.zw;
    if (asuint((r1.xxxx).x) != 0u) {
        g_jfaResult[uint2(dispatchThreadID.x, dispatchThreadID.y)] = float4(-1.0f, -1.0f, -1.0f, -1.0f);
        return;
    }
    uint4 fxo_tmp_ssa_s5 = ((uint4)(min(asuint(r0.zwxy), asuint(asint((uint4(dispatchThreadID, 0u).xyxy + uint4(4294967295u, 4294967295u, 0u, 4294967295u))).zwxy))));
    uint4 fxo_ssa_99_0 = asuint((float4(0.0f, 0.0f, 0.0f, 0.0f)));
    uint4 fxo_ssa_107_0 = asuint((g_distanceMapStatic.Load(asint(uint4(fxo_tmp_ssa_s5.z, fxo_tmp_ssa_s5.w, fxo_ssa_99_0.z, fxo_ssa_99_0.w)).xyz).xyzw));
    uint4 fxo_ssa_116_0 = asuint((float4(0.0f, 0.0f, 0.0f, 0.0f)));
    uint4 fxo_ssa_124_0 = asuint((g_distanceMapStatic.Load(asint(uint4(fxo_tmp_ssa_s5.x, fxo_tmp_ssa_s5.y, fxo_ssa_116_0.z, fxo_ssa_116_0.w)).xyz).xyzw));
    uint4 fxo_tmp_ssa_s8 = ((uint4)(min(asuint(r0.zwxy), asuint(asint((uint4(dispatchThreadID, 0u).xyxy + uint4(1u, 4294967295u, 4294967295u, 0u))).zwxy))));
    uint4 fxo_ssa_154_0 = asuint((float4(0.0f, 0.0f, 0.0f, 0.0f)));
    uint4 fxo_ssa_162_0 = asuint((g_distanceMapStatic.Load(asint(uint4(fxo_tmp_ssa_s8.z, fxo_tmp_ssa_s8.w, fxo_ssa_154_0.z, fxo_ssa_154_0.w)).xyz).yxzw));
    uint4 fxo_ssa_171_0 = asuint((float4(0.0f, 0.0f, 0.0f, 0.0f)));
    uint4 fxo_ssa_179_0 = asuint((g_distanceMapStatic.Load(asint(uint4(fxo_tmp_ssa_s8.x, fxo_tmp_ssa_s8.y, fxo_ssa_171_0.z, fxo_ssa_171_0.w)).xyz).yzxw));
    uint4 fxo_tmp_ssa_s11 = ((uint4)(min(asuint(r0.zwxy), asuint(asint((uint4(dispatchThreadID, 0u).xyxy + uint4(1u, 0u, 4294967295u, 1u))).zwxy))));
    uint4 fxo_ssa_209_0 = asuint((float4(0.0f, 0.0f, 0.0f, 0.0f)));
    uint4 fxo_ssa_217_0 = asuint((g_distanceMapStatic.Load(asint(uint4(fxo_tmp_ssa_s11.z, fxo_tmp_ssa_s11.w, fxo_ssa_209_0.z, fxo_ssa_209_0.w)).xyz).yzwx));
    uint4 fxo_ssa_226_0 = asuint((float4(0.0f, 0.0f, 0.0f, 0.0f)));
    uint4 fxo_ssa_234_0 = asuint((g_distanceMapStatic.Load(asint(uint4(fxo_tmp_ssa_s11.x, fxo_tmp_ssa_s11.y, fxo_ssa_226_0.z, fxo_ssa_226_0.w)).xyz).yxzw));
    uint4 fxo_tmp_ssa_s14 = ((uint4)(min(asuint(r0.zwxy), asuint(asint((uint4(dispatchThreadID, 0u).xyxy + uint4(0u, 1u, 1u, 1u))).zwxy))));
    uint4 fxo_ssa_264_0 = asuint((float4(0.0f, 0.0f, 0.0f, 0.0f)));
    uint4 fxo_ssa_272_0 = asuint((g_distanceMapStatic.Load(asint(uint4(fxo_tmp_ssa_s14.z, fxo_tmp_ssa_s14.w, fxo_ssa_264_0.z, fxo_ssa_264_0.w)).xyz).yzxw));
    uint4 fxo_ssa_281_0 = asuint((float4(0.0f, 0.0f, 0.0f, 0.0f)));
    uint4 fxo_ssa_289_0 = asuint((g_distanceMapStatic.Load(asint(uint4(fxo_tmp_ssa_s14.x, fxo_tmp_ssa_s14.y, fxo_ssa_281_0.z, fxo_ssa_281_0.w)).xyz).xyzw));
    precise float4 fxo_precise_298 = mad(asfloat(uint4(fxo_ssa_179_0.z, fxo_ssa_179_0.z, fxo_ssa_179_0.z, fxo_ssa_179_0.z)), (2.0f).xxxx, asfloat(uint4(fxo_ssa_107_0.x, fxo_ssa_107_0.x, fxo_ssa_107_0.x, fxo_ssa_107_0.x)));
    uint4 fxo_ssa_298_0 = asuint((fxo_precise_298));
    uint fxo_expr_0 = asuint(fxo_ssa_298_0).y;
    precise float4 fxo_precise_307 = (asfloat(uint4(fxo_ssa_234_0.y, fxo_ssa_234_0.y, fxo_ssa_234_0.y, fxo_ssa_234_0.y)) + asfloat(uint4(fxo_expr_0, fxo_expr_0, fxo_expr_0, fxo_expr_0)));
    uint4 fxo_ssa_307_0 = asuint((fxo_precise_307));
    uint fxo_expr_1 = asuint(fxo_ssa_307_0).y;
    precise float4 fxo_precise_314 = ((-asfloat(uint4(fxo_ssa_162_0.y, fxo_ssa_162_0.y, fxo_ssa_162_0.y, fxo_ssa_162_0.y))) + asfloat(uint4(fxo_expr_1, fxo_expr_1, fxo_expr_1, fxo_expr_1)));
    uint4 fxo_ssa_314_0 = asuint((fxo_precise_314));
    uint fxo_expr_2 = asuint(fxo_ssa_314_0).y;
    precise float4 fxo_precise_322 = mad((-asfloat(uint4(fxo_ssa_217_0.w, fxo_ssa_217_0.w, fxo_ssa_217_0.w, fxo_ssa_217_0.w))), (2.0f).xxxx, asfloat(uint4(fxo_expr_2, fxo_expr_2, fxo_expr_2, fxo_expr_2)));
    uint4 fxo_ssa_322_0 = asuint((fxo_precise_322));
    uint fxo_expr_3 = asuint(fxo_ssa_322_0).y;
    precise float4 fxo_precise_332 = ((-asfloat(uint4(fxo_ssa_289_0.x, fxo_ssa_289_0.x, fxo_ssa_289_0.x, fxo_ssa_289_0.x))) + asfloat(uint4(fxo_expr_3, fxo_expr_3, fxo_expr_3, fxo_expr_3)));
    uint4 fxo_ssa_332_0 = asuint((fxo_precise_332));
    precise float4 fxo_precise_340 = mad(asfloat(uint4(fxo_ssa_124_0.x, fxo_ssa_124_0.x, fxo_ssa_124_0.x, fxo_ssa_124_0.x)), (2.0f).xxxx, asfloat(uint4(fxo_ssa_107_0.x, fxo_ssa_107_0.x, fxo_ssa_107_0.x, fxo_ssa_107_0.x)));
    uint4 fxo_ssa_340_0 = asuint((fxo_precise_340));
    uint fxo_expr_4 = asuint(fxo_ssa_340_0).z;
    precise float4 fxo_precise_349 = (asfloat(uint4(fxo_ssa_162_0.y, fxo_ssa_162_0.y, fxo_ssa_162_0.y, fxo_ssa_162_0.y)) + asfloat(uint4(fxo_expr_4, fxo_expr_4, fxo_expr_4, fxo_expr_4)));
    uint4 fxo_ssa_349_0 = asuint((fxo_precise_349));
    uint fxo_expr_5 = asuint(fxo_ssa_349_0).z;
    precise float4 fxo_precise_356 = ((-asfloat(uint4(fxo_ssa_234_0.y, fxo_ssa_234_0.y, fxo_ssa_234_0.y, fxo_ssa_234_0.y))) + asfloat(uint4(fxo_expr_5, fxo_expr_5, fxo_expr_5, fxo_expr_5)));
    uint4 fxo_ssa_356_0 = asuint((fxo_precise_356));
    uint fxo_expr_6 = asuint(fxo_ssa_356_0).z;
    precise float4 fxo_precise_364 = mad((-asfloat(uint4(fxo_ssa_272_0.z, fxo_ssa_272_0.z, fxo_ssa_272_0.z, fxo_ssa_272_0.z))), (2.0f).xxxx, asfloat(uint4(fxo_expr_6, fxo_expr_6, fxo_expr_6, fxo_expr_6)));
    uint4 fxo_ssa_364_0 = asuint((fxo_precise_364));
    uint fxo_expr_7 = asuint(fxo_ssa_364_0).z;
    precise float4 fxo_precise_374 = ((-asfloat(uint4(fxo_ssa_289_0.x, fxo_ssa_289_0.x, fxo_ssa_289_0.x, fxo_ssa_289_0.x))) + asfloat(uint4(fxo_expr_7, fxo_expr_7, fxo_expr_7, fxo_expr_7)));
    uint4 fxo_ssa_374_0 = asuint((fxo_precise_374));
    uint4 fxo_expr_8 = asuint(fxo_ssa_374_0);
    uint4 fxo_expr_9 = uint4(fxo_expr_8.x, fxo_expr_8.x, fxo_expr_8.x, fxo_expr_8.x);
    precise float4 fxo_precise_382 = (asfloat(fxo_expr_9) * asfloat(fxo_expr_9));
    uint4 fxo_ssa_382_0 = asuint((fxo_precise_382));
    precise float4 fxo_precise_389 = mad(asfloat(uint4(asuint(fxo_ssa_332_0).y, asuint(fxo_ssa_332_0).y, asuint(fxo_ssa_332_0).y, asuint(fxo_ssa_332_0).y)), asfloat(uint4(asuint(fxo_ssa_332_0).y, asuint(fxo_ssa_332_0).y, asuint(fxo_ssa_332_0).y, asuint(fxo_ssa_332_0).y)), asfloat(uint4(asuint(fxo_ssa_382_0).x, asuint(fxo_ssa_382_0).x, asuint(fxo_ssa_382_0).x, asuint(fxo_ssa_382_0).x)));
    uint4 fxo_ssa_389_0 = asuint((fxo_precise_389));
    uint4 fxo_ssa_398_0 = asuint((sqrt(asfloat(uint4(asuint(fxo_ssa_389_0).x, asuint(fxo_ssa_389_0).x, asuint(fxo_ssa_389_0).x, asuint(fxo_ssa_389_0).x)))));
    r0.x = asuint(asfloat((((0.001f).xxxx < asfloat(uint4(fxo_ssa_398_0.x, fxo_ssa_398_0.x, fxo_ssa_398_0.x, fxo_ssa_398_0.x)))) ? 0xffffffffu : 0u)).x;
    r0.y = asuint(fxo_ssa_332_0).y;
    r0.z = asuint(fxo_ssa_364_0).z;
    r0.w = fxo_ssa_281_0.w;
    r1.x = fxo_ssa_124_0.x;
    r1.y = fxo_ssa_162_0.y;
    r1.z = fxo_ssa_179_0.z;
    r1.w = fxo_ssa_217_0.w;
    r2.x = fxo_ssa_107_0.x;
    r2.y = fxo_ssa_234_0.y;
    r2.z = fxo_ssa_272_0.z;
    r2.w = fxo_ssa_99_0.w;
    r3.xy = fxo_tmp_ssa_s14.zw;
    r3.zw = fxo_ssa_264_0.zw;
    r4.xy = fxo_tmp_ssa_s11.zw;
    r4.zw = fxo_ssa_209_0.zw;
    if (asuint((r0.xxxx).x) != 0u) {
        r0.xy = asuint((float4(uint4(dispatchThreadID, 0u).xyxx))).xy;
        r0.zw = asuint((float4(0.0f, 0.0f, 0.0f, 1.0f))).zw;
        g_jfaResult[uint2(dispatchThreadID.x, dispatchThreadID.y)] = asfloat(r0.xyzw);
    }
    else {
        g_jfaResult[uint2(dispatchThreadID.x, dispatchThreadID.y)] = float4(-1.0f, -1.0f, -1.0f, -1.0f);
    }
    return;
}

[numthreads(8, 8, 1)]
void fxo_entry2(uint3 dispatchThreadID : SV_DispatchThreadID)
{
    uint4 r0 = 0u;
    uint4 r1 = 0u;
    uint4 r2 = 0u;
    uint4 r3 = 0u;
    uint4 r4 = 0u;
    uint4 r5 = 0u;

    uint4 fxo_tmp_ssa_s1 = (asint((uint4(dispatchThreadID, 0u).xyxx + (0u - asuint(float4(asfloat(g_stepAmount), 0.0f, 0.0f, 0.0f).xxxx)))));
    uint fxo_tmp_expr_s2 = fxo_tmp_ssa_s1.x;
    uint4 fxo_tmp_expr_s3 = uint4(fxo_tmp_expr_s2, fxo_tmp_ssa_s1.y, fxo_tmp_expr_s2, fxo_tmp_expr_s2);
    int4 fxo_tmp_expr_s4 = asint(fxo_tmp_expr_s3);
    int4 fxo_expr_3 = asint(uint4(0u, 0u, 0u, 0u));
    bool4 fxo_expr_4 = (fxo_tmp_expr_s4 < fxo_expr_3);
    float4 fxo_expr_5 = asfloat((fxo_expr_4) ? 0xffffffffu : 0u);
    uint4 fxo_expr_6 = asuint(fxo_expr_5);
    uint4 fxo_tmp_ssa_s9 = asuint((asfloat(((asint(uint4(fxo_tmp_ssa_s1.x, fxo_tmp_ssa_s1.x, fxo_tmp_ssa_s1.y, fxo_tmp_ssa_s1.x)) >= asint(asuint(float4(g_FSQuadTCAdjust.x, g_FSQuadTCAdjust.y, asfloat(g_width), asfloat(g_height)).zzwz)))) ? 0xffffffffu : 0u)));
    uint fxo_tmp_expr_s10 = fxo_tmp_ssa_s9.z;
    uint4 fxo_tmp_expr_s11 = uint4(fxo_tmp_expr_s10, fxo_tmp_expr_s10, fxo_tmp_expr_s10, fxo_tmp_expr_s10);
    uint fxo_tmp_expr_s12 = fxo_tmp_ssa_s9.y;
    uint4 fxo_tmp_expr_s13 = uint4(fxo_tmp_expr_s12, fxo_tmp_expr_s12, fxo_tmp_expr_s12, fxo_tmp_expr_s12);
    uint4 fxo_tmp_expr_s14 = (asuint(fxo_tmp_expr_s11) | asuint(fxo_tmp_expr_s13));
    uint4 fxo_expr_12 = uint4(fxo_expr_6.y, fxo_expr_6.y, fxo_expr_6.y, fxo_expr_6.y);
    uint4 fxo_expr_13 = uint4(fxo_expr_6.x, fxo_expr_6.x, fxo_expr_6.x, fxo_expr_6.x);
    uint4 fxo_expr_14 = (asuint(fxo_expr_12) | asuint(fxo_expr_13));
    r0.xy = fxo_tmp_ssa_s1.xy;
    r1.x = (asuint(uint4(fxo_tmp_expr_s14.y, fxo_tmp_expr_s14.y, fxo_tmp_expr_s14.y, fxo_tmp_expr_s14.y)) | asuint(uint4(fxo_expr_14.x, fxo_expr_14.x, fxo_expr_14.x, fxo_expr_14.x))).x;
    r1.y = (asuint(uint4(fxo_tmp_ssa_s9.z, fxo_tmp_ssa_s9.z, fxo_tmp_ssa_s9.z, fxo_tmp_ssa_s9.z)) | asuint(uint4(fxo_tmp_ssa_s9.y, fxo_tmp_ssa_s9.y, fxo_tmp_ssa_s9.y, fxo_tmp_ssa_s9.y))).y;
    r1.z = fxo_tmp_ssa_s9.z;
    if (asuint((r1.xxxx).x) == 0u) {
        r0.zw = asuint((float4(0.0f, 0.0f, 0.0f, 0.0f))).zw;
        r0.xy = asuint((g_jfaSource.Load(asint(r0.xyzw).xyz).xyzw)).xy;
        r1.xy = asuint((float4(asint(uint4(dispatchThreadID, 0u).xyxx)))).xy;
        precise float4 fxo_tmp_precise_s64 = ((-asfloat(r0.xyxx)) + asfloat(r1.xyxx));
        uint4 fxo_tmp_ssa_s65 = asuint((fxo_tmp_precise_s64));
        r1.xy = fxo_tmp_ssa_s65.xy;
        r0.z = asuint((dot(asfloat(r1.xyxx).xy, asfloat(r1.xyxx).xy).xxxx)).z;
        r0.w = asuint((asfloat(((asfloat(r0.zzzz) < (16777216.0f).xxxx)) ? 0xffffffffu : 0u))).w;
        r0.xyz = asuint((asuint(asfloat(r0.wwww)) != 0u ? asfloat(r0.xyzx) : float4(-1.0f, -1.0f, 16777216.0f, 0.0f))).xyz;
    }
    else {
        r0.xyz = asuint((float4(-1.0f, -1.0f, 16777216.0f, 0.0f))).xyz;
    }
    uint4 fxo_tmp_ssa_s18 = (((asuint(float4(asfloat(g_stepAmount), 0.0f, 0.0f, 0.0f).xxxx) * uint4(1u, 4294967295u, 0u, 4294967295u)) + uint4(dispatchThreadID, 0u).xyxy));
    uint4 fxo_tmp_ssa_s19 = asuint((asfloat(((asint(fxo_tmp_ssa_s18.zwxy) >= asint(asuint(float4(g_FSQuadTCAdjust.x, g_FSQuadTCAdjust.y, asfloat(g_width), asfloat(g_height)).zwzw)))) ? 0xffffffffu : 0u)));
    int4 fxo_tmp_expr_s20 = asint(fxo_tmp_ssa_s18.wxyw);
    int4 fxo_expr_16 = asint(uint4(0u, 0u, 0u, 0u));
    bool4 fxo_expr_17 = (fxo_tmp_expr_s20 < fxo_expr_16);
    float4 fxo_expr_18 = asfloat((fxo_expr_17) ? 0xffffffffu : 0u);
    uint4 fxo_tmp_expr_s23 = asuint(fxo_tmp_ssa_s19.ywyy);
    uint4 fxo_tmp_expr_s24 = asuint(fxo_tmp_ssa_s19.xzxx);
    uint4 fxo_tmp_expr_s25 = (fxo_tmp_expr_s23 | fxo_tmp_expr_s24);
    uint4 fxo_ssa_175_0 = ((uint4)((asuint(uint4(asuint(fxo_expr_18).x, asuint(fxo_expr_18).x, asuint(fxo_expr_18).x, asuint(fxo_expr_18).x)) | asuint(uint4(fxo_tmp_expr_s25.x, fxo_tmp_expr_s25.x, fxo_tmp_expr_s25.x, fxo_tmp_expr_s25.x)))));
    r1.xyzw = fxo_tmp_ssa_s18.xyzw;
    r2.x = fxo_ssa_175_0.x;
    r2.yz = asuint(asfloat(((asint(fxo_tmp_ssa_s18.wxyw) < asint(uint4(0u, 0u, 0u, 0u)))) ? 0xffffffffu : 0u)).yz;
    r3.xy = (asuint(fxo_tmp_ssa_s19.ywyy) | asuint(fxo_tmp_ssa_s19.xzxx)).xy;
    r3.zw = fxo_tmp_ssa_s19.zw;
    if (asuint((r2.xxxx).x) == 0u) {
        r4.xy = r1.zwzz.xy;
        r4.zw = asuint((float4(0.0f, 0.0f, 0.0f, 0.0f))).zw;
        r3.xz = asuint((g_jfaSource.Load(asint(r4.xyzw).xyz).xwyz)).xz;
        r2.xw = asuint((float4(asint(uint4(dispatchThreadID, 0u).xxxy)))).xw;
        precise float4 fxo_tmp_precise_s66 = ((-asfloat(r3.xxxz)) + asfloat(r2.xxxw));
        uint4 fxo_tmp_ssa_s67 = asuint((fxo_tmp_precise_s66));
        r2.xw = fxo_tmp_ssa_s67.xw;
        r3.w = asuint((dot(asfloat(r2.xwxx).xy, asfloat(r2.xwxx).xy).xxxx)).w;
        r2.x = asuint((asfloat(((asfloat(r3.wwww) < asfloat(r0.zzzz))) ? 0xffffffffu : 0u))).x;
        r0.xyz = asuint((asuint(asfloat(r2.xxxx)) != 0u ? asfloat(r3.xzwx) : asfloat(r0.xyzx))).xyz;
    }
    uint4 fxo_expr_22 = (asuint(r2.zzzz) | asuint(r2.yyyy));
    r2.x = (asuint(r3.yyyy) | asuint(uint4(fxo_expr_22.x, fxo_expr_22.x, fxo_expr_22.x, fxo_expr_22.x))).x;
    if (asuint((r2.xxxx).x) == 0u) {
        r1.zw = asuint((float4(0.0f, 0.0f, 0.0f, 0.0f))).zw;
        r1.xy = asuint((g_jfaSource.Load(asint(r1.xyzw).xyz).xyzw)).xy;
        r2.xy = asuint((float4(asint(uint4(dispatchThreadID, 0u).xyxx)))).xy;
        precise float4 fxo_tmp_precise_s68 = ((-asfloat(r1.xyxx)) + asfloat(r2.xyxx));
        uint4 fxo_tmp_ssa_s69 = asuint((fxo_tmp_precise_s68));
        r2.xy = fxo_tmp_ssa_s69.xy;
        r1.z = asuint((dot(asfloat(r2.xyxx).xy, asfloat(r2.xyxx).xy).xxxx)).z;
        r1.w = asuint((asfloat(((asfloat(r1.zzzz) < asfloat(r0.zzzz))) ? 0xffffffffu : 0u))).w;
        r0.xyz = asuint((asuint(asfloat(r1.wwww)) != 0u ? asfloat(r1.xyzx) : asfloat(r0.xyzx))).xyz;
    }
    uint4 fxo_tmp_ssa_s28 = (((asuint(float4(asfloat(g_stepAmount), 0.0f, 0.0f, 0.0f).xxxx) * uint4(4294967295u, 1u, 4294967295u, 0u)) + uint4(dispatchThreadID, 0u).xyxy));
    uint4 fxo_tmp_ssa_s29 = asuint((asfloat(((asint(fxo_tmp_ssa_s28.zwxy) >= asint(asuint(float4(g_FSQuadTCAdjust.x, g_FSQuadTCAdjust.y, asfloat(g_width), asfloat(g_height)).zwzw)))) ? 0xffffffffu : 0u)));
    int4 fxo_tmp_expr_s30 = asint(fxo_tmp_ssa_s28.zxyz);
    int4 fxo_expr_24 = asint(uint4(0u, 0u, 0u, 0u));
    bool4 fxo_expr_25 = (fxo_tmp_expr_s30 < fxo_expr_24);
    float4 fxo_expr_26 = asfloat((fxo_expr_25) ? 0xffffffffu : 0u);
    uint4 fxo_tmp_expr_s33 = asuint(fxo_tmp_ssa_s29.ywyy);
    uint4 fxo_tmp_expr_s34 = asuint(fxo_tmp_ssa_s29.xzxx);
    uint4 fxo_tmp_expr_s35 = (fxo_tmp_expr_s33 | fxo_tmp_expr_s34);
    uint4 fxo_ssa_350_0 = ((uint4)((asuint(uint4(asuint(fxo_expr_26).x, asuint(fxo_expr_26).x, asuint(fxo_expr_26).x, asuint(fxo_expr_26).x)) | asuint(uint4(fxo_tmp_expr_s35.x, fxo_tmp_expr_s35.x, fxo_tmp_expr_s35.x, fxo_tmp_expr_s35.x)))));
    r1.xyzw = fxo_tmp_ssa_s28.xyzw;
    r2.x = fxo_ssa_350_0.x;
    r2.yz = asuint(asfloat(((asint(fxo_tmp_ssa_s28.zxyz) < asint(uint4(0u, 0u, 0u, 0u)))) ? 0xffffffffu : 0u)).yz;
    r3.xy = (asuint(fxo_tmp_ssa_s29.ywyy) | asuint(fxo_tmp_ssa_s29.xzxx)).xy;
    r3.zw = fxo_tmp_ssa_s29.zw;
    if (asuint((r2.xxxx).x) == 0u) {
        r4.xy = r1.zwzz.xy;
        r4.zw = asuint((float4(0.0f, 0.0f, 0.0f, 0.0f))).zw;
        r3.xz = asuint((g_jfaSource.Load(asint(r4.xyzw).xyz).xwyz)).xz;
        r2.xw = asuint((float4(asint(uint4(dispatchThreadID, 0u).xxxy)))).xw;
        precise float4 fxo_tmp_precise_s70 = ((-asfloat(r3.xxxz)) + asfloat(r2.xxxw));
        uint4 fxo_tmp_ssa_s71 = asuint((fxo_tmp_precise_s70));
        r2.xw = fxo_tmp_ssa_s71.xw;
        r3.w = asuint((dot(asfloat(r2.xwxx).xy, asfloat(r2.xwxx).xy).xxxx)).w;
        r2.x = asuint((asfloat(((asfloat(r3.wwww) < asfloat(r0.zzzz))) ? 0xffffffffu : 0u))).x;
        r0.xyz = asuint((asuint(asfloat(r2.xxxx)) != 0u ? asfloat(r3.xzwx) : asfloat(r0.xyzx))).xyz;
    }
    uint4 fxo_tmp_ssa_s37 = asuint((asfloat(((asint(uint4(dispatchThreadID, 0u).xxxy) >= asint(asuint(float4(g_FSQuadTCAdjust.x, g_FSQuadTCAdjust.y, asfloat(g_width), asfloat(g_height)).zzzw)))) ? 0xffffffffu : 0u)));
    r2.x = (asuint(uint4(fxo_tmp_ssa_s37.w, fxo_tmp_ssa_s37.w, fxo_tmp_ssa_s37.w, fxo_tmp_ssa_s37.w)) | asuint(uint4(fxo_tmp_ssa_s37.x, fxo_tmp_ssa_s37.x, fxo_tmp_ssa_s37.x, fxo_tmp_ssa_s37.x))).x;
    r2.w = fxo_tmp_ssa_s37.w;
    if (asuint((r2.xxxx).x) == 0u) {
        r4.xy = uint4(dispatchThreadID, 0u).xyxx.xy;
        r4.zw = asuint((float4(0.0f, 0.0f, 0.0f, 0.0f))).zw;
        r3.xz = asuint((g_jfaSource.Load(asint(r4.xyzw).xyz).xwyz)).xz;
        r2.xw = asuint((float4(asint(uint4(dispatchThreadID, 0u).xxxy)))).xw;
        precise float4 fxo_tmp_precise_s72 = ((-asfloat(r3.xxxz)) + asfloat(r2.xxxw));
        uint4 fxo_tmp_ssa_s73 = asuint((fxo_tmp_precise_s72));
        r2.xw = fxo_tmp_ssa_s73.xw;
        r3.w = asuint((dot(asfloat(r2.xwxx).xy, asfloat(r2.xwxx).xy).xxxx)).w;
        r2.x = asuint((asfloat(((asfloat(r3.wwww) < asfloat(r0.zzzz))) ? 0xffffffffu : 0u))).x;
        r0.xyz = asuint((asuint(asfloat(r2.xxxx)) != 0u ? asfloat(r3.xzwx) : asfloat(r0.xyzx))).xyz;
    }
    uint4 fxo_tmp_ssa_s38 = (((asuint(float4(asfloat(g_stepAmount), 0.0f, 0.0f, 0.0f).xxxx) * uint4(0u, 1u, 1u, 0u)) + uint4(dispatchThreadID, 0u).xyxy));
    uint4 fxo_tmp_ssa_s39 = asuint((asfloat(((asint(fxo_tmp_ssa_s38.zwxy) >= asint(asuint(float4(g_FSQuadTCAdjust.x, g_FSQuadTCAdjust.y, asfloat(g_width), asfloat(g_height)).zwzw)))) ? 0xffffffffu : 0u)));
    int4 fxo_tmp_expr_s40 = asint(fxo_tmp_ssa_s38.zzzy);
    int4 fxo_expr_31 = asint(uint4(0u, 0u, 0u, 0u));
    bool4 fxo_expr_32 = (fxo_tmp_expr_s40 < fxo_expr_31);
    float4 fxo_expr_33 = asfloat((fxo_expr_32) ? 0xffffffffu : 0u);
    uint4 fxo_tmp_expr_s43 = asuint(fxo_tmp_ssa_s39.yywy);
    uint4 fxo_tmp_expr_s44 = asuint(fxo_tmp_ssa_s39.xxzx);
    uint4 fxo_tmp_expr_s45 = (fxo_tmp_expr_s43 | fxo_tmp_expr_s44);
    uint4 fxo_ssa_529_0 = ((uint4)((asuint(uint4(asuint(fxo_expr_33).x, asuint(fxo_expr_33).x, asuint(fxo_expr_33).x, asuint(fxo_expr_33).w)) | asuint(uint4(fxo_tmp_expr_s45.x, fxo_tmp_expr_s45.x, fxo_tmp_expr_s45.x, fxo_tmp_expr_s45.z)))));
    r2.x = fxo_ssa_529_0.x;
    r2.w = fxo_ssa_529_0.w;
    r3.x = (asuint(fxo_tmp_ssa_s39.yywy) | asuint(fxo_tmp_ssa_s39.xxzx)).x;
    r3.z = (asuint(fxo_tmp_ssa_s39.yywy) | asuint(fxo_tmp_ssa_s39.xxzx)).z;
    r4.xyzw = fxo_tmp_ssa_s38.xyzw;
    r5.xyzw = fxo_tmp_ssa_s39.xyzw;
    if (asuint((r2.xxxx).x) == 0u) {
        r5.xy = r4.zwzz.xy;
        r5.zw = asuint((float4(0.0f, 0.0f, 0.0f, 0.0f))).zw;
        r3.xz = asuint((g_jfaSource.Load(asint(r5.xyzw).xyz).xwyz)).xz;
        r5.xy = asuint((float4(asint(uint4(dispatchThreadID, 0u).xyxx)))).xy;
        precise float4 fxo_tmp_precise_s74 = ((-asfloat(r3.xzxx)) + asfloat(r5.xyxx));
        uint4 fxo_tmp_ssa_s75 = asuint((fxo_tmp_precise_s74));
        r5.xy = fxo_tmp_ssa_s75.xy;
        r3.w = asuint((dot(asfloat(r5.xyxx).xy, asfloat(r5.xyxx).xy).xxxx)).w;
        r2.x = asuint((asfloat(((asfloat(r3.wwww) < asfloat(r0.zzzz))) ? 0xffffffffu : 0u))).x;
        r0.xyz = asuint((asuint(asfloat(r2.xxxx)) != 0u ? asfloat(r3.xzwx) : asfloat(r0.xyzx))).xyz;
    }
    uint4 fxo_expr_37 = (asuint(r2.zzzz) | asuint(r2.yyyy));
    r2.x = (asuint(r3.yyyy) | asuint(uint4(fxo_expr_37.x, fxo_expr_37.x, fxo_expr_37.x, fxo_expr_37.x))).x;
    if (asuint((r2.xxxx).x) == 0u) {
        r1.zw = asuint((float4(0.0f, 0.0f, 0.0f, 0.0f))).zw;
        r1.xy = asuint((g_jfaSource.Load(asint(r1.xyzw).xyz).xyzw)).xy;
        r2.xy = asuint((float4(asint(uint4(dispatchThreadID, 0u).xyxx)))).xy;
        precise float4 fxo_tmp_precise_s76 = ((-asfloat(r1.xyxx)) + asfloat(r2.xyxx));
        uint4 fxo_tmp_ssa_s77 = asuint((fxo_tmp_precise_s76));
        r2.xy = fxo_tmp_ssa_s77.xy;
        r1.z = asuint((dot(asfloat(r2.xyxx).xy, asfloat(r2.xyxx).xy).xxxx)).z;
        r1.w = asuint((asfloat(((asfloat(r1.zzzz) < asfloat(r0.zzzz))) ? 0xffffffffu : 0u))).w;
        r0.xyz = asuint((asuint(asfloat(r1.wwww)) != 0u ? asfloat(r1.xyzx) : asfloat(r0.xyzx))).xyz;
    }
    if (asuint((r2.wwww).x) == 0u) {
        r4.zw = asuint((float4(0.0f, 0.0f, 0.0f, 0.0f))).zw;
        r1.xy = asuint((g_jfaSource.Load(asint(r4.xyzw).xyz).xyzw)).xy;
        r2.xy = asuint((float4(asint(uint4(dispatchThreadID, 0u).xyxx)))).xy;
        precise float4 fxo_tmp_precise_s78 = ((-asfloat(r1.xyxx)) + asfloat(r2.xyxx));
        uint4 fxo_tmp_ssa_s79 = asuint((fxo_tmp_precise_s78));
        r2.xy = fxo_tmp_ssa_s79.xy;
        r1.z = asuint((dot(asfloat(r2.xyxx).xy, asfloat(r2.xyxx).xy).xxxx)).z;
        r1.w = asuint((asfloat(((asfloat(r1.zzzz) < asfloat(r0.zzzz))) ? 0xffffffffu : 0u))).w;
        r0.xyz = asuint((asuint(asfloat(r1.wwww)) != 0u ? asfloat(r1.xyzx) : asfloat(r0.xyzx))).xyz;
    }
    uint4 fxo_tmp_ssa_s47 = (asint((uint4(dispatchThreadID, 0u).xyxx + asuint(float4(asfloat(g_stepAmount), 0.0f, 0.0f, 0.0f).xxxx))));
    uint fxo_tmp_expr_s48 = fxo_tmp_ssa_s47.x;
    uint4 fxo_tmp_expr_s49 = uint4(fxo_tmp_expr_s48, fxo_tmp_ssa_s47.y, fxo_tmp_expr_s48, fxo_tmp_expr_s48);
    int4 fxo_tmp_expr_s50 = asint(fxo_tmp_expr_s49);
    int4 fxo_expr_41 = asint(uint4(0u, 0u, 0u, 0u));
    bool4 fxo_expr_42 = (fxo_tmp_expr_s50 < fxo_expr_41);
    float4 fxo_expr_43 = asfloat((fxo_expr_42) ? 0xffffffffu : 0u);
    uint4 fxo_expr_44 = asuint(fxo_expr_43);
    uint4 fxo_tmp_ssa_s54 = asuint((asfloat(((asint(uint4(fxo_tmp_ssa_s47.x, fxo_tmp_ssa_s47.x, fxo_tmp_ssa_s47.y, fxo_tmp_ssa_s47.x)) >= asint(asuint(float4(g_FSQuadTCAdjust.x, g_FSQuadTCAdjust.y, asfloat(g_width), asfloat(g_height)).zzwz)))) ? 0xffffffffu : 0u)));
    uint fxo_tmp_expr_s55 = fxo_tmp_ssa_s54.z;
    uint4 fxo_tmp_expr_s56 = uint4(fxo_tmp_expr_s55, fxo_tmp_expr_s55, fxo_tmp_expr_s55, fxo_tmp_expr_s55);
    uint fxo_tmp_expr_s57 = fxo_tmp_ssa_s54.y;
    uint4 fxo_tmp_expr_s58 = uint4(fxo_tmp_expr_s57, fxo_tmp_expr_s57, fxo_tmp_expr_s57, fxo_tmp_expr_s57);
    uint4 fxo_tmp_expr_s59 = (asuint(fxo_tmp_expr_s56) | asuint(fxo_tmp_expr_s58));
    uint4 fxo_expr_50 = uint4(fxo_expr_44.y, fxo_expr_44.y, fxo_expr_44.y, fxo_expr_44.y);
    uint4 fxo_expr_51 = uint4(fxo_expr_44.x, fxo_expr_44.x, fxo_expr_44.x, fxo_expr_44.x);
    uint4 fxo_expr_52 = (asuint(fxo_expr_50) | asuint(fxo_expr_51));
    r1.xy = fxo_tmp_ssa_s47.xy;
    r2.x = (asuint(uint4(fxo_tmp_expr_s59.y, fxo_tmp_expr_s59.y, fxo_tmp_expr_s59.y, fxo_tmp_expr_s59.y)) | asuint(uint4(fxo_expr_52.x, fxo_expr_52.x, fxo_expr_52.x, fxo_expr_52.x))).x;
    r2.y = (asuint(uint4(fxo_tmp_ssa_s54.z, fxo_tmp_ssa_s54.z, fxo_tmp_ssa_s54.z, fxo_tmp_ssa_s54.z)) | asuint(uint4(fxo_tmp_ssa_s54.y, fxo_tmp_ssa_s54.y, fxo_tmp_ssa_s54.y, fxo_tmp_ssa_s54.y))).y;
    r2.z = fxo_tmp_ssa_s54.z;
    if (asuint((r2.xxxx).x) == 0u) {
        r1.zw = asuint((float4(0.0f, 0.0f, 0.0f, 0.0f))).zw;
        r1.xy = asuint((g_jfaSource.Load(asint(r1.xyzw).xyz).xyzw)).xy;
        r1.zw = asuint((float4(asint(uint4(dispatchThreadID, 0u).xxxy)))).zw;
        precise float4 fxo_tmp_precise_s80 = ((-asfloat(r1.xxxy)) + asfloat(r1.zzzw));
        uint4 fxo_tmp_ssa_s81 = asuint((fxo_tmp_precise_s80));
        r1.zw = fxo_tmp_ssa_s81.zw;
        r1.z = asuint((dot(asfloat(r1.zwzz).xy, asfloat(r1.zwzz).xy).xxxx)).z;
        r1.z = asuint((asfloat(((asfloat(r1.zzzz) < asfloat(r0.zzzz))) ? 0xffffffffu : 0u))).z;
        r0.xy = asuint((asuint(asfloat(r1.zzzz)) != 0u ? asfloat(r1.xyxx) : asfloat(r0.xyxx))).xy;
    }
    uint4 fxo_tmp_ssa_s63 = asuint((float4(0.0f, 0.0f, 0.0f, 1.0f)));
    g_jfaResult[uint2(dispatchThreadID.x, dispatchThreadID.y)] = asfloat(uint4(r0.x, r0.y, fxo_tmp_ssa_s63.z, fxo_tmp_ssa_s63.w));
    r0.zw = fxo_tmp_ssa_s63.zw;
    return;
}

technique Finalize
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

technique Init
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
        ComputeShader = compile cs_5_0 fxo_entry1();
    }
}

technique Step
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

