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
RWTexture3D g_noise3DTexture;

[numthreads(4, 4, 4)]
void fxo_entry0(uint3 dispatchThreadID : SV_DispatchThreadID)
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

    uint4 fxo_tmp_ssa_s1 = asuint((float4(uint4(dispatchThreadID, 0u).xyzx)));
    precise float4 fxo_tmp_precise_s2 = (asfloat(uint4(fxo_tmp_ssa_s1.x, fxo_tmp_ssa_s1.y, fxo_tmp_ssa_s1.z, fxo_tmp_ssa_s1.x)) * float4(0.015625f, 0.015625f, 0.015625f, 0.0f));
    uint4 fxo_tmp_ssa_s3 = asuint((fxo_tmp_precise_s2));
    uint4 fxo_tmp_ssa_s4 = asuint((float4(4.0f, 1.0f, 0.0f, 0.0f)));
    uint4 fxo_ssa_37_0 = asuint(((0.0f).xxxx));
    uint4 fxo_ssa_42_0 = asuint(((0.0f).xxxx));
    r0.xyz = fxo_tmp_ssa_s1.xyz;
    r0.w = fxo_ssa_37_0.w;
    r1.xyz = asuint(fxo_tmp_ssa_s3).xyz;
    r1.w = fxo_ssa_42_0.w;
    r2.xy = fxo_tmp_ssa_s4.xy;
    while (true) {
        r2.z = asuint((asfloat(((asint(r1.wwww) >= asint((7u).xxxx))) ? 0xffffffffu : 0u))).z;
        if (asuint((r2.zzzz).x) != 0u) {
            break;
        }
        precise float4 fxo_tmp_precise_s93 = (asfloat(r1.xyzx) * asfloat(r2.xxxx));
        uint4 fxo_tmp_ssa_s94 = asuint((fxo_tmp_precise_s93));
        r3.xyz = fxo_tmp_ssa_s94.xyz;
        r4.xyz = asuint((floor(asfloat(r3.xyzx)))).xyz;
        r3.xyz = asuint((frac(asfloat(r3.xyzx)))).xyz;
        precise float4 fxo_tmp_precise_s95 = (asfloat(r3.xyzx) * asfloat(r3.xyzx));
        uint4 fxo_tmp_ssa_s96 = asuint((fxo_tmp_precise_s95));
        r5.xyz = fxo_tmp_ssa_s96.xyz;
        precise float4 fxo_tmp_precise_s97 = (asfloat(r3.xyzx) * asfloat(r5.xyzx));
        uint4 fxo_tmp_ssa_s98 = asuint((fxo_tmp_precise_s97));
        r5.xyz = fxo_tmp_ssa_s98.xyz;
        precise float4 fxo_tmp_precise_s99 = mad(asfloat(r3.xyzx), float4(6.0f, 6.0f, 6.0f, 0.0f), float4(-15.0f, -15.0f, -15.0f, 0.0f));
        uint4 fxo_tmp_ssa_s100 = asuint((fxo_tmp_precise_s99));
        r6.xyz = fxo_tmp_ssa_s100.xyz;
        precise float4 fxo_tmp_precise_s101 = mad(asfloat(r3.xyzx), asfloat(r6.xyzx), float4(10.0f, 10.0f, 10.0f, 0.0f));
        uint4 fxo_tmp_ssa_s102 = asuint((fxo_tmp_precise_s101));
        r6.xyz = fxo_tmp_ssa_s102.xyz;
        precise float4 fxo_tmp_precise_s103 = (asfloat(r5.xyzx) * asfloat(r6.xyzx));
        uint4 fxo_tmp_ssa_s104 = asuint((fxo_tmp_precise_s103));
        r5.xyz = fxo_tmp_ssa_s104.xyz;
        precise float4 fxo_precise_123 = (asfloat(r4.xyzx) / asfloat(r2.xxxx));
        uint4 fxo_ssa_123_0 = asuint((fxo_precise_123));
        r6.xyz = fxo_ssa_123_0.xyz;
        r6.xyz = asuint((frac(asfloat(r6.xyzx)))).xyz;
        precise float4 fxo_tmp_precise_s107 = (asfloat(r2.xxxx) * asfloat(r6.xyzx));
        uint4 fxo_tmp_ssa_s108 = asuint((fxo_tmp_precise_s107));
        r6.xyz = fxo_tmp_ssa_s108.xyz;
        r6.xyz = asuint((asfloat(int4(asfloat(r6.xyzx))))).xyz;
        r6.xyz = ((r6.xyzx * asuint(float4(1.3070731e+19f, -3.3710504e+21f, -1.4588617e-15f, 0.0f)))).xyz;
        r2.z = ((uint4)((asuint(r6.yyyy) ^ asuint(r6.xxxx)))).z;
        r2.z = ((uint4)((asuint(r6.zzzz) ^ asuint(r2.zzzz)))).z;
        r6.xyz = ((r2.zzzz * asuint(float4(1.3070731e+19f, -3.3710504e+21f, -1.4588617e-15f, 0.0f)))).xyz;
        r6.xyz = asuint((float4(r6.xyzx))).xyz;
        precise float4 fxo_tmp_precise_s109 = mad(asfloat(r6.xyzx), float4(4.656613e-10f, 4.656613e-10f, 4.656613e-10f, 0.0f), float4(-1.0f, -1.0f, -1.0f, 0.0f));
        uint4 fxo_tmp_ssa_s110 = asuint((fxo_tmp_precise_s109));
        r6.xyz = fxo_tmp_ssa_s110.xyz;
        precise float4 fxo_tmp_precise_s111 = (asfloat(r4.xyzx) + float4(1.0f, 0.0f, 0.0f, 0.0f));
        uint4 fxo_tmp_ssa_s112 = asuint((fxo_tmp_precise_s111));
        r7.xyz = fxo_tmp_ssa_s112.xyz;
        precise float4 fxo_tmp_precise_s113 = (asfloat(r7.xyzx) / asfloat(r2.xxxx));
        uint4 fxo_tmp_ssa_s114 = asuint((fxo_tmp_precise_s113));
        r7.xyz = fxo_tmp_ssa_s114.xyz;
        r7.xyz = asuint((frac(asfloat(r7.xyzx)))).xyz;
        precise float4 fxo_tmp_precise_s115 = (asfloat(r2.xxxx) * asfloat(r7.xyzx));
        uint4 fxo_tmp_ssa_s116 = asuint((fxo_tmp_precise_s115));
        r7.xyz = fxo_tmp_ssa_s116.xyz;
        r7.xyz = asuint((asfloat(int4(asfloat(r7.xyzx))))).xyz;
        r7.xyz = ((r7.xyzx * asuint(float4(1.3070731e+19f, -3.3710504e+21f, -1.4588617e-15f, 0.0f)))).xyz;
        r2.z = ((uint4)((asuint(r7.yyyy) ^ asuint(r7.xxxx)))).z;
        r2.z = ((uint4)((asuint(r7.zzzz) ^ asuint(r2.zzzz)))).z;
        r7.xyz = ((r2.zzzz * asuint(float4(1.3070731e+19f, -3.3710504e+21f, -1.4588617e-15f, 0.0f)))).xyz;
        r7.xyz = asuint((float4(r7.xyzx))).xyz;
        precise float4 fxo_tmp_precise_s117 = mad(asfloat(r7.xyzx), float4(4.656613e-10f, 4.656613e-10f, 4.656613e-10f, 0.0f), float4(-1.0f, -1.0f, -1.0f, 0.0f));
        uint4 fxo_tmp_ssa_s118 = asuint((fxo_tmp_precise_s117));
        r7.xyz = fxo_tmp_ssa_s118.xyz;
        precise float4 fxo_tmp_precise_s119 = (asfloat(r4.xyzx) + float4(0.0f, 1.0f, 0.0f, 0.0f));
        uint4 fxo_tmp_ssa_s120 = asuint((fxo_tmp_precise_s119));
        r8.xyz = fxo_tmp_ssa_s120.xyz;
        precise float4 fxo_tmp_precise_s121 = (asfloat(r8.xyzx) / asfloat(r2.xxxx));
        uint4 fxo_tmp_ssa_s122 = asuint((fxo_tmp_precise_s121));
        r8.xyz = fxo_tmp_ssa_s122.xyz;
        r8.xyz = asuint((frac(asfloat(r8.xyzx)))).xyz;
        precise float4 fxo_tmp_precise_s123 = (asfloat(r2.xxxx) * asfloat(r8.xyzx));
        uint4 fxo_tmp_ssa_s124 = asuint((fxo_tmp_precise_s123));
        r8.xyz = fxo_tmp_ssa_s124.xyz;
        r8.xyz = asuint((asfloat(int4(asfloat(r8.xyzx))))).xyz;
        r8.xyz = ((r8.xyzx * asuint(float4(1.3070731e+19f, -3.3710504e+21f, -1.4588617e-15f, 0.0f)))).xyz;
        r2.z = ((uint4)((asuint(r8.yyyy) ^ asuint(r8.xxxx)))).z;
        r2.z = ((uint4)((asuint(r8.zzzz) ^ asuint(r2.zzzz)))).z;
        r8.xyz = ((r2.zzzz * asuint(float4(1.3070731e+19f, -3.3710504e+21f, -1.4588617e-15f, 0.0f)))).xyz;
        r8.xyz = asuint((float4(r8.xyzx))).xyz;
        precise float4 fxo_tmp_precise_s125 = mad(asfloat(r8.xyzx), float4(4.656613e-10f, 4.656613e-10f, 4.656613e-10f, 0.0f), float4(-1.0f, -1.0f, -1.0f, 0.0f));
        uint4 fxo_tmp_ssa_s126 = asuint((fxo_tmp_precise_s125));
        r8.xyz = fxo_tmp_ssa_s126.xyz;
        precise float4 fxo_tmp_precise_s127 = (asfloat(r4.xyzx) + float4(1.0f, 1.0f, 0.0f, 0.0f));
        uint4 fxo_tmp_ssa_s128 = asuint((fxo_tmp_precise_s127));
        r9.xyz = fxo_tmp_ssa_s128.xyz;
        precise float4 fxo_tmp_precise_s129 = (asfloat(r9.xyzx) / asfloat(r2.xxxx));
        uint4 fxo_tmp_ssa_s130 = asuint((fxo_tmp_precise_s129));
        r9.xyz = fxo_tmp_ssa_s130.xyz;
        r9.xyz = asuint((frac(asfloat(r9.xyzx)))).xyz;
        precise float4 fxo_tmp_precise_s131 = (asfloat(r2.xxxx) * asfloat(r9.xyzx));
        uint4 fxo_tmp_ssa_s132 = asuint((fxo_tmp_precise_s131));
        r9.xyz = fxo_tmp_ssa_s132.xyz;
        r9.xyz = asuint((asfloat(int4(asfloat(r9.xyzx))))).xyz;
        r9.xyz = ((r9.xyzx * asuint(float4(1.3070731e+19f, -3.3710504e+21f, -1.4588617e-15f, 0.0f)))).xyz;
        r2.z = ((uint4)((asuint(r9.yyyy) ^ asuint(r9.xxxx)))).z;
        r2.z = ((uint4)((asuint(r9.zzzz) ^ asuint(r2.zzzz)))).z;
        r9.xyz = ((r2.zzzz * asuint(float4(1.3070731e+19f, -3.3710504e+21f, -1.4588617e-15f, 0.0f)))).xyz;
        r9.xyz = asuint((float4(r9.xyzx))).xyz;
        precise float4 fxo_tmp_precise_s133 = mad(asfloat(r9.xyzx), float4(4.656613e-10f, 4.656613e-10f, 4.656613e-10f, 0.0f), float4(-1.0f, -1.0f, -1.0f, 0.0f));
        uint4 fxo_tmp_ssa_s134 = asuint((fxo_tmp_precise_s133));
        r9.xyz = fxo_tmp_ssa_s134.xyz;
        precise float4 fxo_tmp_precise_s135 = (asfloat(r4.xyzx) + float4(0.0f, 0.0f, 1.0f, 0.0f));
        uint4 fxo_tmp_ssa_s136 = asuint((fxo_tmp_precise_s135));
        r10.xyz = fxo_tmp_ssa_s136.xyz;
        precise float4 fxo_tmp_precise_s137 = (asfloat(r10.xyzx) / asfloat(r2.xxxx));
        uint4 fxo_tmp_ssa_s138 = asuint((fxo_tmp_precise_s137));
        r10.xyz = fxo_tmp_ssa_s138.xyz;
        r10.xyz = asuint((frac(asfloat(r10.xyzx)))).xyz;
        precise float4 fxo_tmp_precise_s139 = (asfloat(r2.xxxx) * asfloat(r10.xyzx));
        uint4 fxo_tmp_ssa_s140 = asuint((fxo_tmp_precise_s139));
        r10.xyz = fxo_tmp_ssa_s140.xyz;
        r10.xyz = asuint((asfloat(int4(asfloat(r10.xyzx))))).xyz;
        r10.xyz = ((r10.xyzx * asuint(float4(1.3070731e+19f, -3.3710504e+21f, -1.4588617e-15f, 0.0f)))).xyz;
        r2.z = ((uint4)((asuint(r10.yyyy) ^ asuint(r10.xxxx)))).z;
        r2.z = ((uint4)((asuint(r10.zzzz) ^ asuint(r2.zzzz)))).z;
        r10.xyz = ((r2.zzzz * asuint(float4(1.3070731e+19f, -3.3710504e+21f, -1.4588617e-15f, 0.0f)))).xyz;
        r10.xyz = asuint((float4(r10.xyzx))).xyz;
        precise float4 fxo_tmp_precise_s141 = mad(asfloat(r10.xyzx), float4(4.656613e-10f, 4.656613e-10f, 4.656613e-10f, 0.0f), float4(-1.0f, -1.0f, -1.0f, 0.0f));
        uint4 fxo_tmp_ssa_s142 = asuint((fxo_tmp_precise_s141));
        r10.xyz = fxo_tmp_ssa_s142.xyz;
        precise float4 fxo_tmp_precise_s143 = (asfloat(r4.xyzx) + float4(1.0f, 0.0f, 1.0f, 0.0f));
        uint4 fxo_tmp_ssa_s144 = asuint((fxo_tmp_precise_s143));
        r11.xyz = fxo_tmp_ssa_s144.xyz;
        precise float4 fxo_tmp_precise_s145 = (asfloat(r11.xyzx) / asfloat(r2.xxxx));
        uint4 fxo_tmp_ssa_s146 = asuint((fxo_tmp_precise_s145));
        r11.xyz = fxo_tmp_ssa_s146.xyz;
        r11.xyz = asuint((frac(asfloat(r11.xyzx)))).xyz;
        precise float4 fxo_tmp_precise_s147 = (asfloat(r2.xxxx) * asfloat(r11.xyzx));
        uint4 fxo_tmp_ssa_s148 = asuint((fxo_tmp_precise_s147));
        r11.xyz = fxo_tmp_ssa_s148.xyz;
        r11.xyz = asuint((asfloat(int4(asfloat(r11.xyzx))))).xyz;
        r11.xyz = ((r11.xyzx * asuint(float4(1.3070731e+19f, -3.3710504e+21f, -1.4588617e-15f, 0.0f)))).xyz;
        r2.z = ((uint4)((asuint(r11.yyyy) ^ asuint(r11.xxxx)))).z;
        r2.z = ((uint4)((asuint(r11.zzzz) ^ asuint(r2.zzzz)))).z;
        r11.xyz = ((r2.zzzz * asuint(float4(1.3070731e+19f, -3.3710504e+21f, -1.4588617e-15f, 0.0f)))).xyz;
        r11.xyz = asuint((float4(r11.xyzx))).xyz;
        precise float4 fxo_tmp_precise_s149 = mad(asfloat(r11.xyzx), float4(4.656613e-10f, 4.656613e-10f, 4.656613e-10f, 0.0f), float4(-1.0f, -1.0f, -1.0f, 0.0f));
        uint4 fxo_tmp_ssa_s150 = asuint((fxo_tmp_precise_s149));
        r11.xyz = fxo_tmp_ssa_s150.xyz;
        precise float4 fxo_tmp_precise_s151 = (asfloat(r4.xyzx) + float4(0.0f, 1.0f, 1.0f, 0.0f));
        uint4 fxo_tmp_ssa_s152 = asuint((fxo_tmp_precise_s151));
        r12.xyz = fxo_tmp_ssa_s152.xyz;
        precise float4 fxo_tmp_precise_s153 = (asfloat(r12.xyzx) / asfloat(r2.xxxx));
        uint4 fxo_tmp_ssa_s154 = asuint((fxo_tmp_precise_s153));
        r12.xyz = fxo_tmp_ssa_s154.xyz;
        r12.xyz = asuint((frac(asfloat(r12.xyzx)))).xyz;
        precise float4 fxo_tmp_precise_s155 = (asfloat(r2.xxxx) * asfloat(r12.xyzx));
        uint4 fxo_tmp_ssa_s156 = asuint((fxo_tmp_precise_s155));
        r12.xyz = fxo_tmp_ssa_s156.xyz;
        r12.xyz = asuint((asfloat(int4(asfloat(r12.xyzx))))).xyz;
        r12.xyz = ((r12.xyzx * asuint(float4(1.3070731e+19f, -3.3710504e+21f, -1.4588617e-15f, 0.0f)))).xyz;
        r2.z = ((uint4)((asuint(r12.yyyy) ^ asuint(r12.xxxx)))).z;
        r2.z = ((uint4)((asuint(r12.zzzz) ^ asuint(r2.zzzz)))).z;
        r12.xyz = ((r2.zzzz * asuint(float4(1.3070731e+19f, -3.3710504e+21f, -1.4588617e-15f, 0.0f)))).xyz;
        r12.xyz = asuint((float4(r12.xyzx))).xyz;
        precise float4 fxo_tmp_precise_s157 = mad(asfloat(r12.xyzx), float4(4.656613e-10f, 4.656613e-10f, 4.656613e-10f, 0.0f), float4(-1.0f, -1.0f, -1.0f, 0.0f));
        uint4 fxo_tmp_ssa_s158 = asuint((fxo_tmp_precise_s157));
        r12.xyz = fxo_tmp_ssa_s158.xyz;
        precise float4 fxo_tmp_precise_s159 = (asfloat(r4.xyzx) + float4(1.0f, 1.0f, 1.0f, 0.0f));
        uint4 fxo_tmp_ssa_s160 = asuint((fxo_tmp_precise_s159));
        r4.xyz = fxo_tmp_ssa_s160.xyz;
        precise float4 fxo_precise_753 = (asfloat(r4.xyzx) / asfloat(r2.xxxx));
        uint4 fxo_ssa_753_0 = asuint((fxo_precise_753));
        r4.xyz = fxo_ssa_753_0.xyz;
        r4.xyz = asuint((frac(asfloat(r4.xyzx)))).xyz;
        precise float4 fxo_tmp_precise_s161 = (asfloat(r2.xxxx) * asfloat(r4.xyzx));
        uint4 fxo_tmp_ssa_s162 = asuint((fxo_tmp_precise_s161));
        r4.xyz = fxo_tmp_ssa_s162.xyz;
        r4.xyz = asuint((asfloat(int4(asfloat(r4.xyzx))))).xyz;
        r4.xyz = ((r4.xyzx * asuint(float4(1.3070731e+19f, -3.3710504e+21f, -1.4588617e-15f, 0.0f)))).xyz;
        r2.z = ((uint4)((asuint(r4.yyyy) ^ asuint(r4.xxxx)))).z;
        r2.z = ((uint4)((asuint(r4.zzzz) ^ asuint(r2.zzzz)))).z;
        r4.xyz = ((r2.zzzz * asuint(float4(1.3070731e+19f, -3.3710504e+21f, -1.4588617e-15f, 0.0f)))).xyz;
        r4.xyz = asuint((float4(r4.xyzx))).xyz;
        precise float4 fxo_tmp_precise_s163 = mad(asfloat(r4.xyzx), float4(4.656613e-10f, 4.656613e-10f, 4.656613e-10f, 0.0f), float4(-1.0f, -1.0f, -1.0f, 0.0f));
        uint4 fxo_tmp_ssa_s164 = asuint((fxo_tmp_precise_s163));
        r4.xyz = fxo_tmp_ssa_s164.xyz;
        r2.z = asuint((dot(asfloat(r6.xyzx).xyz, asfloat(r3.xyzx).xyz).xxxx)).z;
        precise float4 fxo_tmp_precise_s165 = (asfloat(r3.xyzx) + float4(-1.0f, asfloat(2147483648u), asfloat(2147483648u), 0.0f));
        uint4 fxo_tmp_ssa_s166 = asuint((fxo_tmp_precise_s165));
        r6.xyz = fxo_tmp_ssa_s166.xyz;
        r2.w = asuint((dot(asfloat(r7.xyzx).xyz, asfloat(r6.xyzx).xyz).xxxx)).w;
        precise float4 fxo_tmp_precise_s167 = (asfloat(r3.xyzx) + float4(asfloat(2147483648u), -1.0f, asfloat(2147483648u), 0.0f));
        uint4 fxo_tmp_ssa_s168 = asuint((fxo_tmp_precise_s167));
        r6.xyz = fxo_tmp_ssa_s168.xyz;
        r3.w = asuint((dot(asfloat(r8.xyzx).xyz, asfloat(r6.xyzx).xyz).xxxx)).w;
        precise float4 fxo_tmp_precise_s169 = (asfloat(r3.xyzx) + float4(-1.0f, -1.0f, asfloat(2147483648u), 0.0f));
        uint4 fxo_tmp_ssa_s170 = asuint((fxo_tmp_precise_s169));
        r6.xyz = fxo_tmp_ssa_s170.xyz;
        r4.w = asuint((dot(asfloat(r9.xyzx).xyz, asfloat(r6.xyzx).xyz).xxxx)).w;
        precise float4 fxo_tmp_precise_s171 = (asfloat(r3.xyzx) + float4(asfloat(2147483648u), asfloat(2147483648u), -1.0f, 0.0f));
        uint4 fxo_tmp_ssa_s172 = asuint((fxo_tmp_precise_s171));
        r6.xyz = fxo_tmp_ssa_s172.xyz;
        r5.w = asuint((dot(asfloat(r10.xyzx).xyz, asfloat(r6.xyzx).xyz).xxxx)).w;
        precise float4 fxo_tmp_precise_s173 = (asfloat(r3.xyzx) + float4(-1.0f, asfloat(2147483648u), -1.0f, 0.0f));
        uint4 fxo_tmp_ssa_s174 = asuint((fxo_tmp_precise_s173));
        r6.xyz = fxo_tmp_ssa_s174.xyz;
        r6.x = asuint((dot(asfloat(r11.xyzx).xyz, asfloat(r6.xyzx).xyz).xxxx)).x;
        precise float4 fxo_tmp_precise_s175 = (asfloat(r3.xxyz) + float4(0.0f, asfloat(2147483648u), -1.0f, -1.0f));
        uint4 fxo_tmp_ssa_s176 = asuint((fxo_tmp_precise_s175));
        r6.yzw = fxo_tmp_ssa_s176.yzw;
        r6.y = asuint((dot(asfloat(r12.xyzx).xyz, asfloat(r6.yzwy).xyz).xxxx)).y;
        precise float4 fxo_tmp_precise_s177 = (asfloat(r3.xyzx) + float4(-1.0f, -1.0f, -1.0f, 0.0f));
        uint4 fxo_tmp_ssa_s178 = asuint((fxo_tmp_precise_s177));
        r3.xyz = fxo_tmp_ssa_s178.xyz;
        r3.x = asuint((dot(asfloat(r4.xyzx).xyz, asfloat(r3.xyzx).xyz).xxxx)).x;
        precise float4 fxo_tmp_precise_s179 = ((-asfloat(r2.zzzz)) + asfloat(r2.wwww));
        uint4 fxo_tmp_ssa_s180 = asuint((fxo_tmp_precise_s179));
        r3.y = fxo_tmp_ssa_s180.y;
        precise float4 fxo_tmp_precise_s181 = mad(asfloat(r5.xxxx), asfloat(r3.yyyy), asfloat(r2.zzzz));
        uint4 fxo_tmp_ssa_s182 = asuint((fxo_tmp_precise_s181));
        r3.z = fxo_tmp_ssa_s182.z;
        precise float4 fxo_tmp_precise_s183 = ((-asfloat(r2.zzzz)) + asfloat(r3.wwww));
        uint4 fxo_tmp_ssa_s184 = asuint((fxo_tmp_precise_s183));
        r4.x = fxo_tmp_ssa_s184.x;
        precise float4 fxo_tmp_precise_s185 = mad(asfloat(r5.yyyy), asfloat(r4.xxxx), asfloat(r3.zzzz));
        uint4 fxo_tmp_ssa_s186 = asuint((fxo_tmp_precise_s185));
        r3.z = fxo_tmp_ssa_s186.z;
        precise float4 fxo_tmp_precise_s187 = ((-asfloat(r2.zzzz)) + asfloat(r5.wwww));
        uint4 fxo_tmp_ssa_s188 = asuint((fxo_tmp_precise_s187));
        r4.x = fxo_tmp_ssa_s188.x;
        precise float4 fxo_tmp_precise_s189 = mad(asfloat(r5.zzzz), asfloat(r4.xxxx), asfloat(r3.zzzz));
        uint4 fxo_tmp_ssa_s190 = asuint((fxo_tmp_precise_s189));
        r3.z = fxo_tmp_ssa_s190.z;
        precise float4 fxo_tmp_precise_s191 = (asfloat(r5.yzxy) * asfloat(r5.xyzx));
        uint4 fxo_tmp_ssa_s192 = asuint((fxo_tmp_precise_s191));
        r4.xyz = fxo_tmp_ssa_s192.xyz;
        precise float4 fxo_tmp_precise_s193 = ((-asfloat(r2.wwww)) + asfloat(r2.zzzz));
        uint4 fxo_tmp_ssa_s194 = asuint((fxo_tmp_precise_s193));
        r2.w = fxo_tmp_ssa_s194.w;
        precise float4 fxo_tmp_precise_s195 = ((-asfloat(r3.wwww)) + asfloat(r2.wwww));
        uint4 fxo_tmp_ssa_s196 = asuint((fxo_tmp_precise_s195));
        r5.x = fxo_tmp_ssa_s196.x;
        precise float4 fxo_tmp_precise_s197 = (asfloat(r4.wwww) + asfloat(r5.xxxx));
        uint4 fxo_tmp_ssa_s198 = asuint((fxo_tmp_precise_s197));
        r5.x = fxo_tmp_ssa_s198.x;
        precise float4 fxo_tmp_precise_s199 = mad(asfloat(r4.xxxx), asfloat(r5.xxxx), asfloat(r3.zzzz));
        uint4 fxo_tmp_ssa_s200 = asuint((fxo_tmp_precise_s199));
        r3.z = fxo_tmp_ssa_s200.z;
        precise float4 fxo_tmp_precise_s201 = (asfloat(r2.zzzz) + (-asfloat(r3.wwww)));
        uint4 fxo_tmp_ssa_s202 = asuint((fxo_tmp_precise_s201));
        r2.z = fxo_tmp_ssa_s202.z;
        precise float4 fxo_tmp_precise_s203 = ((-asfloat(r5.wwww)) + asfloat(r2.zzzw));
        uint4 fxo_tmp_ssa_s204 = asuint((fxo_tmp_precise_s203));
        r2.zw = fxo_tmp_ssa_s204.zw;
        precise float4 fxo_tmp_precise_s205 = (asfloat(r6.yyyx) + asfloat(r2.zzzw));
        uint4 fxo_tmp_ssa_s206 = asuint((fxo_tmp_precise_s205));
        r2.zw = fxo_tmp_ssa_s206.zw;
        precise float4 fxo_tmp_precise_s207 = mad(asfloat(r4.yyyy), asfloat(r2.zzzz), asfloat(r3.zzzz));
        uint4 fxo_tmp_ssa_s208 = asuint((fxo_tmp_precise_s207));
        r2.z = fxo_tmp_ssa_s208.z;
        precise float4 fxo_tmp_precise_s209 = mad(asfloat(r4.zzzz), asfloat(r2.wwww), asfloat(r2.zzzz));
        uint4 fxo_tmp_ssa_s210 = asuint((fxo_tmp_precise_s209));
        r2.z = fxo_tmp_ssa_s210.z;
        precise float4 fxo_tmp_precise_s211 = (asfloat(r5.zzzz) * asfloat(r4.xxxx));
        uint4 fxo_tmp_ssa_s212 = asuint((fxo_tmp_precise_s211));
        r2.w = fxo_tmp_ssa_s212.w;
        precise float4 fxo_tmp_precise_s213 = (asfloat(r3.wwww) + asfloat(r3.yyyy));
        uint4 fxo_tmp_ssa_s214 = asuint((fxo_tmp_precise_s213));
        r3.y = fxo_tmp_ssa_s214.y;
        precise float4 fxo_tmp_precise_s215 = ((-asfloat(r4.wwww)) + asfloat(r3.yyyy));
        uint4 fxo_tmp_ssa_s216 = asuint((fxo_tmp_precise_s215));
        r3.y = fxo_tmp_ssa_s216.y;
        precise float4 fxo_tmp_precise_s217 = (asfloat(r5.wwww) + asfloat(r3.yyyy));
        uint4 fxo_tmp_ssa_s218 = asuint((fxo_tmp_precise_s217));
        r3.y = fxo_tmp_ssa_s218.y;
        precise float4 fxo_tmp_precise_s219 = ((-asfloat(r6.xxxx)) + asfloat(r3.yyyy));
        uint4 fxo_tmp_ssa_s220 = asuint((fxo_tmp_precise_s219));
        r3.y = fxo_tmp_ssa_s220.y;
        precise float4 fxo_tmp_precise_s221 = ((-asfloat(r6.yyyy)) + asfloat(r3.yyyy));
        uint4 fxo_tmp_ssa_s222 = asuint((fxo_tmp_precise_s221));
        r3.y = fxo_tmp_ssa_s222.y;
        precise float4 fxo_tmp_precise_s223 = (asfloat(r3.xxxx) + asfloat(r3.yyyy));
        uint4 fxo_tmp_ssa_s224 = asuint((fxo_tmp_precise_s223));
        r3.x = fxo_tmp_ssa_s224.x;
        precise float4 fxo_tmp_precise_s225 = mad(asfloat(r2.wwww), asfloat(r3.xxxx), asfloat(r2.zzzz));
        uint4 fxo_tmp_ssa_s226 = asuint((fxo_tmp_precise_s225));
        r2.z = fxo_tmp_ssa_s226.z;
        precise float4 fxo_tmp_precise_s227 = mad(asfloat(r2.yyyy), asfloat(r2.zzzz), asfloat(r0.wwww));
        uint4 fxo_tmp_ssa_s228 = asuint((fxo_tmp_precise_s227));
        r0.w = fxo_tmp_ssa_s228.w;
        r1.w = (asint((r1.wwww + (1u).xxxx))).w;
        precise float4 fxo_tmp_precise_s229 = (asfloat(r2.xyxx) * float4(2.0f, 0.5547847f, 0.0f, 0.0f));
        uint4 fxo_tmp_ssa_s230 = asuint((fxo_tmp_precise_s229));
        r2.xy = fxo_tmp_ssa_s230.xy;
    }
    precise float4 fxo_tmp_precise_s6 = (asfloat(r0.wwww) + (-1.0f).xxxx);
    uint4 fxo_tmp_ssa_s7 = asuint((fxo_tmp_precise_s6));
    uint4 fxo_tmp_expr_s8 = asuint(fxo_tmp_ssa_s7);
    precise float4 fxo_tmp_precise_s9 = mad(asfloat(uint4(fxo_tmp_expr_s8.w, fxo_tmp_expr_s8.w, fxo_tmp_expr_s8.w, fxo_tmp_expr_s8.w)), (0.5f).xxxx, (1.0f).xxxx);
    uint4 fxo_tmp_ssa_s10 = asuint((fxo_tmp_precise_s9));
    uint4 fxo_tmp_expr_s11 = asuint(fxo_tmp_ssa_s10);
    precise float4 fxo_tmp_precise_s12 = mad(asfloat(uint4(fxo_tmp_expr_s11.w, fxo_tmp_expr_s11.w, fxo_tmp_expr_s11.w, fxo_tmp_expr_s11.w)), (2.0f).xxxx, (-1.0f).xxxx);
    uint4 fxo_tmp_ssa_s13 = asuint((fxo_tmp_precise_s12));
    precise float4 fxo_tmp_precise_s14 = (asfloat(uint4(r0.x, r0.y, r0.z, r0.x)) * float4(0.0625f, 0.0625f, 0.0625f, 0.0f));
    uint4 fxo_tmp_ssa_s15 = asuint((fxo_tmp_precise_s14));
    uint4 fxo_expr_2 = asuint(fxo_tmp_ssa_s15);
    uint4 fxo_ssa_1213_0 = asuint((floor(asfloat(uint4(fxo_expr_2.x, fxo_expr_2.y, fxo_expr_2.z, fxo_expr_2.x)))));
    uint4 fxo_expr_3 = asuint(fxo_tmp_ssa_s15);
    uint4 fxo_ssa_1218_0 = asuint((frac(asfloat(uint4(fxo_expr_3.x, fxo_expr_3.y, fxo_expr_3.z, fxo_expr_3.x)))));
    uint4 fxo_ssa_1223_0 = asuint(((10000.0f).xxxx));
    uint4 fxo_ssa_1228_0 = asuint(((-1.0f).xxxx));
    r0.w = asuint(fxo_tmp_ssa_s13).w;
    r1.xyz = fxo_ssa_1218_0.xyz;
    r1.w = fxo_ssa_1223_0.w;
    r2.xyz = fxo_ssa_1213_0.xyz;
    r3.x = fxo_ssa_1228_0.x;
    while (true) {
        r2.w = asuint((asfloat((((1.0f).xxxx < asfloat(r3.xxxx))) ? 0xffffffffu : 0u))).w;
        if (asuint((r2.wwww).x) != 0u) {
            break;
        }
        r2.w = r1.wwww.w;
        r3.y = asuint(((-1.0f).xxxx)).y;
        while (true) {
            r3.w = asuint((asfloat((((1.0f).xxxx < asfloat(r3.yyyy))) ? 0xffffffffu : 0u))).w;
            if (asuint((r3.wwww).x) != 0u) {
                break;
            }
            r3.w = r2.wwww.w;
            r3.z = asuint(((-1.0f).xxxx)).z;
            while (true) {
                r4.x = asuint((asfloat((((1.0f).xxxx < asfloat(r3.zzzz))) ? 0xffffffffu : 0u))).x;
                if (asuint((r4.xxxx).x) != 0u) {
                    break;
                }
                precise float4 fxo_tmp_precise_s235 = (asfloat(r2.xyzx) + asfloat(r3.xyzx));
                uint4 fxo_tmp_ssa_s236 = asuint((fxo_tmp_precise_s235));
                r4.xyz = fxo_tmp_ssa_s236.xyz;
                precise float4 fxo_tmp_precise_s237 = (asfloat(r4.xyzx) * float4(0.25f, 0.25f, 0.25f, 0.0f));
                uint4 fxo_tmp_ssa_s238 = asuint((fxo_tmp_precise_s237));
                r4.xyz = fxo_tmp_ssa_s238.xyz;
                r5.xyz = asuint((asfloat(((asfloat(r4.xyzx) >= (-asfloat(r4.xyzx)))) ? 0xffffffffu : 0u))).xyz;
                r4.xyz = asuint((frac(abs(asfloat(r4.xyzx))))).xyz;
                r4.xyz = asuint((asuint(asfloat(r5.xyzx)) != 0u ? asfloat(r4.xyzx) : (-asfloat(r4.xyzx)))).xyz;
                precise float4 fxo_tmp_precise_s239 = (asfloat(r4.xyzx) * float4(4.0f, 4.0f, 4.0f, 0.0f));
                uint4 fxo_tmp_ssa_s240 = asuint((fxo_tmp_precise_s239));
                r4.xyz = fxo_tmp_ssa_s240.xyz;
                r4.xyz = asuint((asfloat(int4(asfloat(r4.xyzx))))).xyz;
                r4.xyz = ((r4.xyzx * asuint(float4(1.3070731e+19f, -3.3710504e+21f, -1.4588617e-15f, 0.0f)))).xyz;
                r4.x = ((uint4)((asuint(r4.yyyy) ^ asuint(r4.xxxx)))).x;
                r4.x = ((uint4)((asuint(r4.zzzz) ^ asuint(r4.xxxx)))).x;
                r4.xyz = ((r4.xxxx * asuint(float4(1.3070731e+19f, -3.3710504e+21f, -1.4588617e-15f, 0.0f)))).xyz;
                r4.xyz = asuint((float4(r4.xyzx))).xyz;
                precise float4 fxo_tmp_precise_s241 = mad(asfloat(r4.xyzx), float4(4.656613e-10f, 4.656613e-10f, 4.656613e-10f, 0.0f), float4(-1.0f, -1.0f, -1.0f, 0.0f));
                uint4 fxo_tmp_ssa_s242 = asuint((fxo_tmp_precise_s241));
                r4.xyz = fxo_tmp_ssa_s242.xyz;
                precise float4 fxo_tmp_precise_s243 = mad(asfloat(r4.xyzx), float4(0.5f, 0.5f, 0.5f, 0.0f), asfloat(r3.xyzx));
                uint4 fxo_tmp_ssa_s244 = asuint((fxo_tmp_precise_s243));
                r4.xyz = fxo_tmp_ssa_s244.xyz;
                precise float4 fxo_tmp_precise_s245 = (asfloat(r4.xyzx) + float4(0.5f, 0.5f, 0.5f, 0.0f));
                uint4 fxo_tmp_ssa_s246 = asuint((fxo_tmp_precise_s245));
                r4.xyz = fxo_tmp_ssa_s246.xyz;
                precise float4 fxo_tmp_precise_s247 = (asfloat(r1.xyzx) + (-asfloat(r4.xyzx)));
                uint4 fxo_tmp_ssa_s248 = asuint((fxo_tmp_precise_s247));
                r4.xyz = fxo_tmp_ssa_s248.xyz;
                r4.x = asuint((dot(asfloat(r4.xyzx).xyz, asfloat(r4.xyzx).xyz).xxxx)).x;
                r3.w = asuint((min(asfloat(r3.wwww), asfloat(r4.xxxx)))).w;
                precise float4 fxo_tmp_precise_s249 = (asfloat(r3.zzzz) + (1.0f).xxxx);
                uint4 fxo_tmp_ssa_s250 = asuint((fxo_tmp_precise_s249));
                r3.z = fxo_tmp_ssa_s250.z;
            }
            r2.w = r3.wwww.w;
            precise float4 fxo_tmp_precise_s233 = (asfloat(r3.yyyy) + (1.0f).xxxx);
            uint4 fxo_tmp_ssa_s234 = asuint((fxo_tmp_precise_s233));
            r3.y = fxo_tmp_ssa_s234.y;
        }
        r1.w = r2.wwww.w;
        precise float4 fxo_tmp_precise_s231 = (asfloat(r3.xxxx) + (1.0f).xxxx);
        uint4 fxo_tmp_ssa_s232 = asuint((fxo_tmp_precise_s231));
        r3.x = fxo_tmp_ssa_s232.x;
    }
    precise float4 fxo_tmp_precise_s21 = ((-asfloat(r1.wwww)) + (1.0f).xxxx);
    uint4 fxo_tmp_ssa_s22 = asuint((fxo_tmp_precise_s21));
    precise float4 fxo_tmp_precise_s23 = (asfloat(r0.xxyz) * float4(0.0f, 0.125f, 0.125f, 0.125f));
    uint4 fxo_tmp_ssa_s24 = asuint((fxo_tmp_precise_s23));
    uint4 fxo_expr_4 = asuint(fxo_tmp_ssa_s24);
    uint4 fxo_ssa_1494_0 = asuint((floor(asfloat(uint4(fxo_expr_4.y, fxo_expr_4.z, fxo_expr_4.w, fxo_expr_4.y)))));
    uint4 fxo_expr_5 = asuint(fxo_tmp_ssa_s24);
    uint4 fxo_ssa_1499_0 = asuint((frac(asfloat(uint4(fxo_expr_5.y, fxo_expr_5.y, fxo_expr_5.z, fxo_expr_5.w)))));
    uint4 fxo_ssa_1504_0 = asuint(((10000.0f).xxxx));
    uint4 fxo_ssa_1509_0 = asuint(((-1.0f).xxxx));
    r1.x = asuint(fxo_tmp_ssa_s22).x;
    r1.yzw = fxo_ssa_1499_0.yzw;
    r2.xyz = fxo_ssa_1494_0.xyz;
    r2.w = fxo_ssa_1504_0.w;
    r3.x = fxo_ssa_1509_0.x;
    while (true) {
        r3.w = asuint((asfloat((((1.0f).xxxx < asfloat(r3.xxxx))) ? 0xffffffffu : 0u))).w;
        if (asuint((r3.wwww).x) != 0u) {
            break;
        }
        r3.w = r2.wwww.w;
        r3.y = asuint(((-1.0f).xxxx)).y;
        while (true) {
            r4.x = asuint((asfloat((((1.0f).xxxx < asfloat(r3.yyyy))) ? 0xffffffffu : 0u))).x;
            if (asuint((r4.xxxx).x) != 0u) {
                break;
            }
            r4.x = r3.wwww.x;
            r3.z = asuint(((-1.0f).xxxx)).z;
            while (true) {
                r4.y = asuint((asfloat((((1.0f).xxxx < asfloat(r3.zzzz))) ? 0xffffffffu : 0u))).y;
                if (asuint((r4.yyyy).x) != 0u) {
                    break;
                }
                precise float4 fxo_tmp_precise_s255 = (asfloat(r2.xxyz) + asfloat(r3.xxyz));
                uint4 fxo_tmp_ssa_s256 = asuint((fxo_tmp_precise_s255));
                r4.yzw = fxo_tmp_ssa_s256.yzw;
                precise float4 fxo_tmp_precise_s257 = (asfloat(r4.yyzw) * float4(0.0f, 0.125f, 0.125f, 0.125f));
                uint4 fxo_tmp_ssa_s258 = asuint((fxo_tmp_precise_s257));
                r4.yzw = fxo_tmp_ssa_s258.yzw;
                r5.xyz = asuint((asfloat(((asfloat(r4.yzwy) >= (-asfloat(r4.yzwy)))) ? 0xffffffffu : 0u))).xyz;
                r4.yzw = asuint((frac(abs(asfloat(r4.yyzw))))).yzw;
                r4.yzw = asuint((asuint(asfloat(r5.xxyz)) != 0u ? asfloat(r4.yyzw) : (-asfloat(r4.yyzw)))).yzw;
                precise float4 fxo_tmp_precise_s259 = (asfloat(r4.yyzw) * float4(0.0f, 8.0f, 8.0f, 8.0f));
                uint4 fxo_tmp_ssa_s260 = asuint((fxo_tmp_precise_s259));
                r4.yzw = fxo_tmp_ssa_s260.yzw;
                r4.yzw = asuint((asfloat(int4(asfloat(r4.yyzw))))).yzw;
                r4.yzw = ((r4.yyzw * asuint(float4(0.0f, 1.3070731e+19f, -3.3710504e+21f, -1.4588617e-15f)))).yzw;
                r4.y = ((uint4)((asuint(r4.zzzz) ^ asuint(r4.yyyy)))).y;
                r4.y = ((uint4)((asuint(r4.wwww) ^ asuint(r4.yyyy)))).y;
                r4.yzw = ((r4.yyyy * asuint(float4(0.0f, 1.3070731e+19f, -3.3710504e+21f, -1.4588617e-15f)))).yzw;
                r4.yzw = asuint((float4(r4.yyzw))).yzw;
                precise float4 fxo_tmp_precise_s261 = mad(asfloat(r4.yyzw), float4(0.0f, 4.656613e-10f, 4.656613e-10f, 4.656613e-10f), float4(0.0f, -1.0f, -1.0f, -1.0f));
                uint4 fxo_tmp_ssa_s262 = asuint((fxo_tmp_precise_s261));
                r4.yzw = fxo_tmp_ssa_s262.yzw;
                precise float4 fxo_tmp_precise_s263 = mad(asfloat(r4.yyzw), float4(0.0f, 0.5f, 0.5f, 0.5f), asfloat(r3.xxyz));
                uint4 fxo_tmp_ssa_s264 = asuint((fxo_tmp_precise_s263));
                r4.yzw = fxo_tmp_ssa_s264.yzw;
                precise float4 fxo_tmp_precise_s265 = (asfloat(r4.yyzw) + float4(0.0f, 0.5f, 0.5f, 0.5f));
                uint4 fxo_tmp_ssa_s266 = asuint((fxo_tmp_precise_s265));
                r4.yzw = fxo_tmp_ssa_s266.yzw;
                precise float4 fxo_tmp_precise_s267 = (asfloat(r1.yyzw) + (-asfloat(r4.yyzw)));
                uint4 fxo_tmp_ssa_s268 = asuint((fxo_tmp_precise_s267));
                r4.yzw = fxo_tmp_ssa_s268.yzw;
                r4.y = asuint((dot(asfloat(r4.yzwy).xyz, asfloat(r4.yzwy).xyz).xxxx)).y;
                r4.x = asuint((min(asfloat(r4.yyyy), asfloat(r4.xxxx)))).x;
                precise float4 fxo_tmp_precise_s269 = (asfloat(r3.zzzz) + (1.0f).xxxx);
                uint4 fxo_tmp_ssa_s270 = asuint((fxo_tmp_precise_s269));
                r3.z = fxo_tmp_ssa_s270.z;
            }
            r3.w = r4.xxxx.w;
            precise float4 fxo_tmp_precise_s253 = (asfloat(r3.yyyy) + (1.0f).xxxx);
            uint4 fxo_tmp_ssa_s254 = asuint((fxo_tmp_precise_s253));
            r3.y = fxo_tmp_ssa_s254.y;
        }
        r2.w = r3.wwww.w;
        precise float4 fxo_tmp_precise_s251 = (asfloat(r3.xxxx) + (1.0f).xxxx);
        uint4 fxo_tmp_ssa_s252 = asuint((fxo_tmp_precise_s251));
        r3.x = fxo_tmp_ssa_s252.x;
    }
    precise float4 fxo_precise_1757 = ((-asfloat(r2.wwww)) + (1.0f).xxxx);
    uint4 fxo_ssa_1757_0 = asuint((fxo_precise_1757));
    uint4 fxo_expr_6 = asuint(fxo_ssa_1757_0);
    precise float4 fxo_precise_1765 = (asfloat(uint4(fxo_expr_6.w, fxo_expr_6.w, fxo_expr_6.w, fxo_expr_6.w)) * (0.25f).xxxx);
    uint4 fxo_ssa_1765_0 = asuint((fxo_precise_1765));
    uint4 fxo_expr_7 = asuint(fxo_ssa_1765_0);
    precise float4 fxo_precise_1772 = mad(asfloat(r1.xxxx), (0.625f).xxxx, asfloat(uint4(fxo_expr_7.w, fxo_expr_7.w, fxo_expr_7.w, fxo_expr_7.w)));
    uint4 fxo_ssa_1772_0 = asuint((fxo_precise_1772));
    precise float4 fxo_tmp_precise_s36 = (asfloat(r0.xyzx) * float4(0.25f, 0.25f, 0.25f, 0.0f));
    uint4 fxo_tmp_ssa_s37 = asuint((fxo_tmp_precise_s36));
    uint4 fxo_expr_8 = asuint(fxo_tmp_ssa_s37);
    uint4 fxo_ssa_1791_0 = asuint((floor(asfloat(uint4(fxo_expr_8.x, fxo_expr_8.y, fxo_expr_8.z, fxo_expr_8.x)))));
    uint4 fxo_expr_9 = asuint(fxo_tmp_ssa_s37);
    uint4 fxo_ssa_1796_0 = asuint((frac(asfloat(uint4(fxo_expr_9.x, fxo_expr_9.y, fxo_expr_9.z, fxo_expr_9.x)))));
    uint4 fxo_ssa_1801_0 = asuint(((10000.0f).xxxx));
    uint4 fxo_ssa_1806_0 = asuint(((-1.0f).xxxx));
    r1.x = asuint(fxo_ssa_1772_0).x;
    r2.w = fxo_ssa_1801_0.w;
    r3.xyz = fxo_ssa_1796_0.xyz;
    r4.xyz = fxo_ssa_1791_0.xyz;
    r5.x = fxo_ssa_1806_0.x;
    while (true) {
        r3.w = asuint((asfloat((((1.0f).xxxx < asfloat(r5.xxxx))) ? 0xffffffffu : 0u))).w;
        if (asuint((r3.wwww).x) != 0u) {
            break;
        }
        r3.w = r2.wwww.w;
        r5.y = asuint(((-1.0f).xxxx)).y;
        while (true) {
            r4.w = asuint((asfloat((((1.0f).xxxx < asfloat(r5.yyyy))) ? 0xffffffffu : 0u))).w;
            if (asuint((r4.wwww).x) != 0u) {
                break;
            }
            r4.w = r3.wwww.w;
            r5.z = asuint(((-1.0f).xxxx)).z;
            while (true) {
                r5.w = asuint((asfloat((((1.0f).xxxx < asfloat(r5.zzzz))) ? 0xffffffffu : 0u))).w;
                if (asuint((r5.wwww).x) != 0u) {
                    break;
                }
                precise float4 fxo_tmp_precise_s275 = (asfloat(r4.xyzx) + asfloat(r5.xyzx));
                uint4 fxo_tmp_ssa_s276 = asuint((fxo_tmp_precise_s275));
                r6.xyz = fxo_tmp_ssa_s276.xyz;
                precise float4 fxo_tmp_precise_s277 = (asfloat(r6.xyzx) * float4(0.0625f, 0.0625f, 0.0625f, 0.0f));
                uint4 fxo_tmp_ssa_s278 = asuint((fxo_tmp_precise_s277));
                r6.xyz = fxo_tmp_ssa_s278.xyz;
                r7.xyz = asuint((asfloat(((asfloat(r6.xyzx) >= (-asfloat(r6.xyzx)))) ? 0xffffffffu : 0u))).xyz;
                r6.xyz = asuint((frac(abs(asfloat(r6.xyzx))))).xyz;
                r6.xyz = asuint((asuint(asfloat(r7.xyzx)) != 0u ? asfloat(r6.xyzx) : (-asfloat(r6.xyzx)))).xyz;
                precise float4 fxo_tmp_precise_s279 = (asfloat(r6.xyzx) * float4(16.0f, 16.0f, 16.0f, 0.0f));
                uint4 fxo_tmp_ssa_s280 = asuint((fxo_tmp_precise_s279));
                r6.xyz = fxo_tmp_ssa_s280.xyz;
                r6.xyz = asuint((asfloat(int4(asfloat(r6.xyzx))))).xyz;
                r6.xyz = ((r6.xyzx * asuint(float4(1.3070731e+19f, -3.3710504e+21f, -1.4588617e-15f, 0.0f)))).xyz;
                r5.w = ((uint4)((asuint(r6.yyyy) ^ asuint(r6.xxxx)))).w;
                r5.w = ((uint4)((asuint(r6.zzzz) ^ asuint(r5.wwww)))).w;
                r6.xyz = ((r5.wwww * asuint(float4(1.3070731e+19f, -3.3710504e+21f, -1.4588617e-15f, 0.0f)))).xyz;
                r6.xyz = asuint((float4(r6.xyzx))).xyz;
                precise float4 fxo_tmp_precise_s281 = mad(asfloat(r6.xyzx), float4(4.656613e-10f, 4.656613e-10f, 4.656613e-10f, 0.0f), float4(-1.0f, -1.0f, -1.0f, 0.0f));
                uint4 fxo_tmp_ssa_s282 = asuint((fxo_tmp_precise_s281));
                r6.xyz = fxo_tmp_ssa_s282.xyz;
                precise float4 fxo_tmp_precise_s283 = mad(asfloat(r6.xyzx), float4(0.5f, 0.5f, 0.5f, 0.0f), asfloat(r5.xyzx));
                uint4 fxo_tmp_ssa_s284 = asuint((fxo_tmp_precise_s283));
                r6.xyz = fxo_tmp_ssa_s284.xyz;
                precise float4 fxo_tmp_precise_s285 = (asfloat(r6.xyzx) + float4(0.5f, 0.5f, 0.5f, 0.0f));
                uint4 fxo_tmp_ssa_s286 = asuint((fxo_tmp_precise_s285));
                r6.xyz = fxo_tmp_ssa_s286.xyz;
                precise float4 fxo_tmp_precise_s287 = (asfloat(r3.xyzx) + (-asfloat(r6.xyzx)));
                uint4 fxo_tmp_ssa_s288 = asuint((fxo_tmp_precise_s287));
                r6.xyz = fxo_tmp_ssa_s288.xyz;
                r5.w = asuint((dot(asfloat(r6.xyzx).xyz, asfloat(r6.xyzx).xyz).xxxx)).w;
                r4.w = asuint((min(asfloat(r4.wwww), asfloat(r5.wwww)))).w;
                precise float4 fxo_tmp_precise_s289 = (asfloat(r5.zzzz) + (1.0f).xxxx);
                uint4 fxo_tmp_ssa_s290 = asuint((fxo_tmp_precise_s289));
                r5.z = fxo_tmp_ssa_s290.z;
            }
            r3.w = r4.wwww.w;
            precise float4 fxo_tmp_precise_s273 = (asfloat(r5.yyyy) + (1.0f).xxxx);
            uint4 fxo_tmp_ssa_s274 = asuint((fxo_tmp_precise_s273));
            r5.y = fxo_tmp_ssa_s274.y;
        }
        r2.w = r3.wwww.w;
        precise float4 fxo_tmp_precise_s271 = (asfloat(r5.xxxx) + (1.0f).xxxx);
        uint4 fxo_tmp_ssa_s272 = asuint((fxo_tmp_precise_s271));
        r5.x = fxo_tmp_ssa_s272.x;
    }
    precise float4 fxo_precise_2054 = ((-asfloat(r2.wwww)) + (1.0f).xxxx);
    uint4 fxo_ssa_2054_0 = asuint((fxo_precise_2054));
    uint fxo_expr_10 = asuint(fxo_ssa_2054_0).w;
    precise float4 fxo_precise_2062 = mad(asfloat(uint4(fxo_expr_10, fxo_expr_10, fxo_expr_10, fxo_expr_10)), (0.125f).xxxx, asfloat(r1.xxxx));
    uint4 fxo_ssa_2062_0 = asuint((fxo_precise_2062));
    uint4 fxo_ssa_2071_0 = asuint(((10000.0f).xxxx));
    uint4 fxo_ssa_2076_0 = asuint(((-1.0f).xxxx));
    r1.x = fxo_ssa_2071_0.x;
    r2.w = asuint(fxo_ssa_2054_0).w;
    r5.y = asuint(fxo_ssa_2062_0).y;
    r6.x = fxo_ssa_2076_0.x;
    while (true) {
        r2.w = asuint((asfloat((((1.0f).xxxx < asfloat(r6.xxxx))) ? 0xffffffffu : 0u))).w;
        if (asuint((r2.wwww).x) != 0u) {
            break;
        }
        r2.w = r1.xxxx.w;
        r6.y = asuint(((-1.0f).xxxx)).y;
        while (true) {
            r3.w = asuint((asfloat((((1.0f).xxxx < asfloat(r6.yyyy))) ? 0xffffffffu : 0u))).w;
            if (asuint((r3.wwww).x) != 0u) {
                break;
            }
            r3.w = r2.wwww.w;
            r6.z = asuint(((-1.0f).xxxx)).z;
            while (true) {
                r4.w = asuint((asfloat((((1.0f).xxxx < asfloat(r6.zzzz))) ? 0xffffffffu : 0u))).w;
                if (asuint((r4.wwww).x) != 0u) {
                    break;
                }
                precise float4 fxo_tmp_precise_s295 = (asfloat(r2.xyzx) + asfloat(r6.xyzx));
                uint4 fxo_tmp_ssa_s296 = asuint((fxo_tmp_precise_s295));
                r7.xyz = fxo_tmp_ssa_s296.xyz;
                precise float4 fxo_tmp_precise_s297 = (asfloat(r7.xyzx) * float4(0.125f, 0.125f, 0.125f, 0.0f));
                uint4 fxo_tmp_ssa_s298 = asuint((fxo_tmp_precise_s297));
                r7.xyz = fxo_tmp_ssa_s298.xyz;
                r8.xyz = asuint((asfloat(((asfloat(r7.xyzx) >= (-asfloat(r7.xyzx)))) ? 0xffffffffu : 0u))).xyz;
                r7.xyz = asuint((frac(abs(asfloat(r7.xyzx))))).xyz;
                r7.xyz = asuint((asuint(asfloat(r8.xyzx)) != 0u ? asfloat(r7.xyzx) : (-asfloat(r7.xyzx)))).xyz;
                precise float4 fxo_tmp_precise_s299 = (asfloat(r7.xyzx) * float4(8.0f, 8.0f, 8.0f, 0.0f));
                uint4 fxo_tmp_ssa_s300 = asuint((fxo_tmp_precise_s299));
                r7.xyz = fxo_tmp_ssa_s300.xyz;
                r7.xyz = asuint((asfloat(int4(asfloat(r7.xyzx))))).xyz;
                r7.xyz = ((r7.xyzx * asuint(float4(1.3070731e+19f, -3.3710504e+21f, -1.4588617e-15f, 0.0f)))).xyz;
                r4.w = ((uint4)((asuint(r7.yyyy) ^ asuint(r7.xxxx)))).w;
                r4.w = ((uint4)((asuint(r7.zzzz) ^ asuint(r4.wwww)))).w;
                r7.xyz = ((r4.wwww * asuint(float4(1.3070731e+19f, -3.3710504e+21f, -1.4588617e-15f, 0.0f)))).xyz;
                r7.xyz = asuint((float4(r7.xyzx))).xyz;
                precise float4 fxo_tmp_precise_s301 = mad(asfloat(r7.xyzx), float4(4.656613e-10f, 4.656613e-10f, 4.656613e-10f, 0.0f), float4(-1.0f, -1.0f, -1.0f, 0.0f));
                uint4 fxo_tmp_ssa_s302 = asuint((fxo_tmp_precise_s301));
                r7.xyz = fxo_tmp_ssa_s302.xyz;
                precise float4 fxo_tmp_precise_s303 = mad(asfloat(r7.xyzx), float4(0.5f, 0.5f, 0.5f, 0.0f), asfloat(r6.xyzx));
                uint4 fxo_tmp_ssa_s304 = asuint((fxo_tmp_precise_s303));
                r7.xyz = fxo_tmp_ssa_s304.xyz;
                precise float4 fxo_tmp_precise_s305 = (asfloat(r7.xyzx) + float4(0.5f, 0.5f, 0.5f, 0.0f));
                uint4 fxo_tmp_ssa_s306 = asuint((fxo_tmp_precise_s305));
                r7.xyz = fxo_tmp_ssa_s306.xyz;
                precise float4 fxo_tmp_precise_s307 = (asfloat(r1.yzwy) + (-asfloat(r7.xyzx)));
                uint4 fxo_tmp_ssa_s308 = asuint((fxo_tmp_precise_s307));
                r7.xyz = fxo_tmp_ssa_s308.xyz;
                r4.w = asuint((dot(asfloat(r7.xyzx).xyz, asfloat(r7.xyzx).xyz).xxxx)).w;
                r3.w = asuint((min(asfloat(r3.wwww), asfloat(r4.wwww)))).w;
                precise float4 fxo_tmp_precise_s309 = (asfloat(r6.zzzz) + (1.0f).xxxx);
                uint4 fxo_tmp_ssa_s310 = asuint((fxo_tmp_precise_s309));
                r6.z = fxo_tmp_ssa_s310.z;
            }
            r2.w = r3.wwww.w;
            precise float4 fxo_tmp_precise_s293 = (asfloat(r6.yyyy) + (1.0f).xxxx);
            uint4 fxo_tmp_ssa_s294 = asuint((fxo_tmp_precise_s293));
            r6.y = fxo_tmp_ssa_s294.y;
        }
        r1.x = r2.wwww.x;
        precise float4 fxo_tmp_precise_s291 = (asfloat(r6.xxxx) + (1.0f).xxxx);
        uint4 fxo_tmp_ssa_s292 = asuint((fxo_tmp_precise_s291));
        r6.x = fxo_tmp_ssa_s292.x;
    }
    uint4 fxo_ssa_2324_0 = asuint(((10000.0f).xxxx));
    uint4 fxo_ssa_2329_0 = asuint(((-1.0f).xxxx));
    r1.y = fxo_ssa_2324_0.y;
    r2.x = fxo_ssa_2329_0.x;
    while (true) {
        r1.z = asuint((asfloat((((1.0f).xxxx < asfloat(r2.xxxx))) ? 0xffffffffu : 0u))).z;
        if (asuint((r1.zzzz).x) != 0u) {
            break;
        }
        r1.z = r1.yyyy.z;
        r2.y = asuint(((-1.0f).xxxx)).y;
        while (true) {
            r1.w = asuint((asfloat((((1.0f).xxxx < asfloat(r2.yyyy))) ? 0xffffffffu : 0u))).w;
            if (asuint((r1.wwww).x) != 0u) {
                break;
            }
            r1.w = r1.zzzz.w;
            r2.z = asuint(((-1.0f).xxxx)).z;
            while (true) {
                r2.w = asuint((asfloat((((1.0f).xxxx < asfloat(r2.zzzz))) ? 0xffffffffu : 0u))).w;
                if (asuint((r2.wwww).x) != 0u) {
                    break;
                }
                precise float4 fxo_tmp_precise_s315 = (asfloat(r2.xyzx) + asfloat(r4.xyzx));
                uint4 fxo_tmp_ssa_s316 = asuint((fxo_tmp_precise_s315));
                r6.xyz = fxo_tmp_ssa_s316.xyz;
                precise float4 fxo_tmp_precise_s317 = (asfloat(r6.xyzx) * float4(0.0625f, 0.0625f, 0.0625f, 0.0f));
                uint4 fxo_tmp_ssa_s318 = asuint((fxo_tmp_precise_s317));
                r6.xyz = fxo_tmp_ssa_s318.xyz;
                r7.xyz = asuint((asfloat(((asfloat(r6.xyzx) >= (-asfloat(r6.xyzx)))) ? 0xffffffffu : 0u))).xyz;
                r6.xyz = asuint((frac(abs(asfloat(r6.xyzx))))).xyz;
                r6.xyz = asuint((asuint(asfloat(r7.xyzx)) != 0u ? asfloat(r6.xyzx) : (-asfloat(r6.xyzx)))).xyz;
                precise float4 fxo_tmp_precise_s319 = (asfloat(r6.xyzx) * float4(16.0f, 16.0f, 16.0f, 0.0f));
                uint4 fxo_tmp_ssa_s320 = asuint((fxo_tmp_precise_s319));
                r6.xyz = fxo_tmp_ssa_s320.xyz;
                r6.xyz = asuint((asfloat(int4(asfloat(r6.xyzx))))).xyz;
                r6.xyz = ((r6.xyzx * asuint(float4(1.3070731e+19f, -3.3710504e+21f, -1.4588617e-15f, 0.0f)))).xyz;
                r2.w = ((uint4)((asuint(r6.yyyy) ^ asuint(r6.xxxx)))).w;
                r2.w = ((uint4)((asuint(r6.zzzz) ^ asuint(r2.wwww)))).w;
                r6.xyz = ((r2.wwww * asuint(float4(1.3070731e+19f, -3.3710504e+21f, -1.4588617e-15f, 0.0f)))).xyz;
                r6.xyz = asuint((float4(r6.xyzx))).xyz;
                precise float4 fxo_tmp_precise_s321 = mad(asfloat(r6.xyzx), float4(4.656613e-10f, 4.656613e-10f, 4.656613e-10f, 0.0f), float4(-1.0f, -1.0f, -1.0f, 0.0f));
                uint4 fxo_tmp_ssa_s322 = asuint((fxo_tmp_precise_s321));
                r6.xyz = fxo_tmp_ssa_s322.xyz;
                precise float4 fxo_tmp_precise_s323 = mad(asfloat(r6.xyzx), float4(0.5f, 0.5f, 0.5f, 0.0f), asfloat(r2.xyzx));
                uint4 fxo_tmp_ssa_s324 = asuint((fxo_tmp_precise_s323));
                r6.xyz = fxo_tmp_ssa_s324.xyz;
                precise float4 fxo_tmp_precise_s325 = (asfloat(r6.xyzx) + float4(0.5f, 0.5f, 0.5f, 0.0f));
                uint4 fxo_tmp_ssa_s326 = asuint((fxo_tmp_precise_s325));
                r6.xyz = fxo_tmp_ssa_s326.xyz;
                precise float4 fxo_tmp_precise_s327 = (asfloat(r3.xyzx) + (-asfloat(r6.xyzx)));
                uint4 fxo_tmp_ssa_s328 = asuint((fxo_tmp_precise_s327));
                r6.xyz = fxo_tmp_ssa_s328.xyz;
                r2.w = asuint((dot(asfloat(r6.xyzx).xyz, asfloat(r6.xyzx).xyz).xxxx)).w;
                r1.w = asuint((min(asfloat(r1.wwww), asfloat(r2.wwww)))).w;
                precise float4 fxo_tmp_precise_s329 = (asfloat(r2.zzzz) + (1.0f).xxxx);
                uint4 fxo_tmp_ssa_s330 = asuint((fxo_tmp_precise_s329));
                r2.z = fxo_tmp_ssa_s330.z;
            }
            r1.z = r1.wwww.z;
            precise float4 fxo_tmp_precise_s313 = (asfloat(r2.yyyy) + (1.0f).xxxx);
            uint4 fxo_tmp_ssa_s314 = asuint((fxo_tmp_precise_s313));
            r2.y = fxo_tmp_ssa_s314.y;
        }
        r1.y = r1.zzzz.y;
        precise float4 fxo_tmp_precise_s311 = (asfloat(r2.xxxx) + (1.0f).xxxx);
        uint4 fxo_tmp_ssa_s312 = asuint((fxo_tmp_precise_s311));
        r2.x = fxo_tmp_ssa_s312.x;
    }
    precise float4 fxo_tmp_precise_s44 = ((-asfloat(r1.xyxx)) + float4(1.0f, 1.0f, 0.0f, 0.0f));
    uint4 fxo_tmp_ssa_s45 = asuint((fxo_tmp_precise_s44));
    uint fxo_tmp_expr_s46 = asuint(fxo_tmp_ssa_s45).y;
    precise float4 fxo_tmp_precise_s47 = (asfloat(uint4(fxo_tmp_expr_s46, fxo_tmp_expr_s46, fxo_tmp_expr_s46, fxo_tmp_expr_s46)) * (0.25f).xxxx);
    uint4 fxo_tmp_ssa_s48 = asuint((fxo_tmp_precise_s47));
    uint fxo_tmp_expr_s49 = asuint(fxo_tmp_ssa_s45).x;
    uint fxo_tmp_expr_s50 = asuint(fxo_tmp_ssa_s48).y;
    precise float4 fxo_tmp_precise_s51 = mad(asfloat(uint4(fxo_tmp_expr_s49, fxo_tmp_expr_s49, fxo_tmp_expr_s49, fxo_tmp_expr_s49)), (0.625f).xxxx, asfloat(uint4(fxo_tmp_expr_s50, fxo_tmp_expr_s50, fxo_tmp_expr_s50, fxo_tmp_expr_s50)));
    uint4 fxo_tmp_ssa_s52 = asuint((fxo_tmp_precise_s51));
    precise float4 fxo_tmp_precise_s53 = (asfloat(r0.xxyz) * float4(0.0f, 0.5f, 0.5f, 0.5f));
    uint4 fxo_tmp_ssa_s54 = asuint((fxo_tmp_precise_s53));
    uint4 fxo_tmp_ssa_s55 = asuint((floor(asfloat(uint4(asuint(fxo_tmp_ssa_s54).y, asuint(fxo_tmp_ssa_s54).z, asuint(fxo_tmp_ssa_s54).w, asuint(fxo_tmp_ssa_s54).y)))));
    uint4 fxo_tmp_ssa_s56 = asuint((frac(asfloat(uint4(asuint(fxo_tmp_ssa_s54).y, asuint(fxo_tmp_ssa_s54).y, asuint(fxo_tmp_ssa_s54).z, asuint(fxo_tmp_ssa_s54).w)))));
    uint4 fxo_ssa_2624_0 = asuint(((10000.0f).xxxx));
    uint4 fxo_ssa_2629_0 = asuint(((-1.0f).xxxx));
    r1.x = asuint(fxo_tmp_ssa_s52).x;
    r1.yzw = fxo_tmp_ssa_s56.yzw;
    r2.xyz = fxo_tmp_ssa_s55.xyz;
    r2.w = fxo_ssa_2624_0.w;
    r6.x = fxo_ssa_2629_0.x;
    while (true) {
        r3.w = asuint((asfloat((((1.0f).xxxx < asfloat(r6.xxxx))) ? 0xffffffffu : 0u))).w;
        if (asuint((r3.wwww).x) != 0u) {
            break;
        }
        r3.w = r2.wwww.w;
        r6.y = asuint(((-1.0f).xxxx)).y;
        while (true) {
            r4.w = asuint((asfloat((((1.0f).xxxx < asfloat(r6.yyyy))) ? 0xffffffffu : 0u))).w;
            if (asuint((r4.wwww).x) != 0u) {
                break;
            }
            r4.w = r3.wwww.w;
            r6.z = asuint(((-1.0f).xxxx)).z;
            while (true) {
                r6.w = asuint((asfloat((((1.0f).xxxx < asfloat(r6.zzzz))) ? 0xffffffffu : 0u))).w;
                if (asuint((r6.wwww).x) != 0u) {
                    break;
                }
                precise float4 fxo_tmp_precise_s335 = (asfloat(r2.xyzx) + asfloat(r6.xyzx));
                uint4 fxo_tmp_ssa_s336 = asuint((fxo_tmp_precise_s335));
                r7.xyz = fxo_tmp_ssa_s336.xyz;
                precise float4 fxo_tmp_precise_s337 = (asfloat(r7.xyzx) * float4(0.03125f, 0.03125f, 0.03125f, 0.0f));
                uint4 fxo_tmp_ssa_s338 = asuint((fxo_tmp_precise_s337));
                r7.xyz = fxo_tmp_ssa_s338.xyz;
                r8.xyz = asuint((asfloat(((asfloat(r7.xyzx) >= (-asfloat(r7.xyzx)))) ? 0xffffffffu : 0u))).xyz;
                r7.xyz = asuint((frac(abs(asfloat(r7.xyzx))))).xyz;
                r7.xyz = asuint((asuint(asfloat(r8.xyzx)) != 0u ? asfloat(r7.xyzx) : (-asfloat(r7.xyzx)))).xyz;
                precise float4 fxo_tmp_precise_s339 = (asfloat(r7.xyzx) * float4(32.0f, 32.0f, 32.0f, 0.0f));
                uint4 fxo_tmp_ssa_s340 = asuint((fxo_tmp_precise_s339));
                r7.xyz = fxo_tmp_ssa_s340.xyz;
                r7.xyz = asuint((asfloat(int4(asfloat(r7.xyzx))))).xyz;
                r7.xyz = ((r7.xyzx * asuint(float4(1.3070731e+19f, -3.3710504e+21f, -1.4588617e-15f, 0.0f)))).xyz;
                r6.w = ((uint4)((asuint(r7.yyyy) ^ asuint(r7.xxxx)))).w;
                r6.w = ((uint4)((asuint(r7.zzzz) ^ asuint(r6.wwww)))).w;
                r7.xyz = ((r6.wwww * asuint(float4(1.3070731e+19f, -3.3710504e+21f, -1.4588617e-15f, 0.0f)))).xyz;
                r7.xyz = asuint((float4(r7.xyzx))).xyz;
                precise float4 fxo_tmp_precise_s341 = mad(asfloat(r7.xyzx), float4(4.656613e-10f, 4.656613e-10f, 4.656613e-10f, 0.0f), float4(-1.0f, -1.0f, -1.0f, 0.0f));
                uint4 fxo_tmp_ssa_s342 = asuint((fxo_tmp_precise_s341));
                r7.xyz = fxo_tmp_ssa_s342.xyz;
                precise float4 fxo_tmp_precise_s343 = mad(asfloat(r7.xyzx), float4(0.5f, 0.5f, 0.5f, 0.0f), asfloat(r6.xyzx));
                uint4 fxo_tmp_ssa_s344 = asuint((fxo_tmp_precise_s343));
                r7.xyz = fxo_tmp_ssa_s344.xyz;
                precise float4 fxo_tmp_precise_s345 = (asfloat(r7.xyzx) + float4(0.5f, 0.5f, 0.5f, 0.0f));
                uint4 fxo_tmp_ssa_s346 = asuint((fxo_tmp_precise_s345));
                r7.xyz = fxo_tmp_ssa_s346.xyz;
                precise float4 fxo_tmp_precise_s347 = (asfloat(r1.yzwy) + (-asfloat(r7.xyzx)));
                uint4 fxo_tmp_ssa_s348 = asuint((fxo_tmp_precise_s347));
                r7.xyz = fxo_tmp_ssa_s348.xyz;
                r6.w = asuint((dot(asfloat(r7.xyzx).xyz, asfloat(r7.xyzx).xyz).xxxx)).w;
                r4.w = asuint((min(asfloat(r4.wwww), asfloat(r6.wwww)))).w;
                precise float4 fxo_tmp_precise_s349 = (asfloat(r6.zzzz) + (1.0f).xxxx);
                uint4 fxo_tmp_ssa_s350 = asuint((fxo_tmp_precise_s349));
                r6.z = fxo_tmp_ssa_s350.z;
            }
            r3.w = r4.wwww.w;
            precise float4 fxo_tmp_precise_s333 = (asfloat(r6.yyyy) + (1.0f).xxxx);
            uint4 fxo_tmp_ssa_s334 = asuint((fxo_tmp_precise_s333));
            r6.y = fxo_tmp_ssa_s334.y;
        }
        r2.w = r3.wwww.w;
        precise float4 fxo_tmp_precise_s331 = (asfloat(r6.xxxx) + (1.0f).xxxx);
        uint4 fxo_tmp_ssa_s332 = asuint((fxo_tmp_precise_s331));
        r6.x = fxo_tmp_ssa_s332.x;
    }
    precise float4 fxo_precise_2877 = ((-asfloat(r2.wwww)) + (1.0f).xxxx);
    uint4 fxo_ssa_2877_0 = asuint((fxo_precise_2877));
    uint fxo_expr_14 = asuint(fxo_ssa_2877_0).w;
    precise float4 fxo_precise_2885 = mad(asfloat(uint4(fxo_expr_14, fxo_expr_14, fxo_expr_14, fxo_expr_14)), (0.125f).xxxx, asfloat(r1.xxxx));
    uint4 fxo_ssa_2885_0 = asuint((fxo_precise_2885));
    uint4 fxo_ssa_2894_0 = asuint(((10000.0f).xxxx));
    uint4 fxo_ssa_2899_0 = asuint(((-1.0f).xxxx));
    r1.x = fxo_ssa_2894_0.x;
    r2.w = asuint(fxo_ssa_2877_0).w;
    r5.z = asuint(fxo_ssa_2885_0).z;
    r6.x = fxo_ssa_2899_0.x;
    while (true) {
        r2.w = asuint((asfloat((((1.0f).xxxx < asfloat(r6.xxxx))) ? 0xffffffffu : 0u))).w;
        if (asuint((r2.wwww).x) != 0u) {
            break;
        }
        r2.w = r1.xxxx.w;
        r6.y = asuint(((-1.0f).xxxx)).y;
        while (true) {
            r3.w = asuint((asfloat((((1.0f).xxxx < asfloat(r6.yyyy))) ? 0xffffffffu : 0u))).w;
            if (asuint((r3.wwww).x) != 0u) {
                break;
            }
            r3.w = r2.wwww.w;
            r6.z = asuint(((-1.0f).xxxx)).z;
            while (true) {
                r4.w = asuint((asfloat((((1.0f).xxxx < asfloat(r6.zzzz))) ? 0xffffffffu : 0u))).w;
                if (asuint((r4.wwww).x) != 0u) {
                    break;
                }
                precise float4 fxo_tmp_precise_s355 = (asfloat(r4.xyzx) + asfloat(r6.xyzx));
                uint4 fxo_tmp_ssa_s356 = asuint((fxo_tmp_precise_s355));
                r7.xyz = fxo_tmp_ssa_s356.xyz;
                precise float4 fxo_tmp_precise_s357 = (asfloat(r7.xyzx) * float4(0.0625f, 0.0625f, 0.0625f, 0.0f));
                uint4 fxo_tmp_ssa_s358 = asuint((fxo_tmp_precise_s357));
                r7.xyz = fxo_tmp_ssa_s358.xyz;
                r8.xyz = asuint((asfloat(((asfloat(r7.xyzx) >= (-asfloat(r7.xyzx)))) ? 0xffffffffu : 0u))).xyz;
                r7.xyz = asuint((frac(abs(asfloat(r7.xyzx))))).xyz;
                r7.xyz = asuint((asuint(asfloat(r8.xyzx)) != 0u ? asfloat(r7.xyzx) : (-asfloat(r7.xyzx)))).xyz;
                precise float4 fxo_tmp_precise_s359 = (asfloat(r7.xyzx) * float4(16.0f, 16.0f, 16.0f, 0.0f));
                uint4 fxo_tmp_ssa_s360 = asuint((fxo_tmp_precise_s359));
                r7.xyz = fxo_tmp_ssa_s360.xyz;
                r7.xyz = asuint((asfloat(int4(asfloat(r7.xyzx))))).xyz;
                r7.xyz = ((r7.xyzx * asuint(float4(1.3070731e+19f, -3.3710504e+21f, -1.4588617e-15f, 0.0f)))).xyz;
                r4.w = ((uint4)((asuint(r7.yyyy) ^ asuint(r7.xxxx)))).w;
                r4.w = ((uint4)((asuint(r7.zzzz) ^ asuint(r4.wwww)))).w;
                r7.xyz = ((r4.wwww * asuint(float4(1.3070731e+19f, -3.3710504e+21f, -1.4588617e-15f, 0.0f)))).xyz;
                r7.xyz = asuint((float4(r7.xyzx))).xyz;
                precise float4 fxo_tmp_precise_s361 = mad(asfloat(r7.xyzx), float4(4.656613e-10f, 4.656613e-10f, 4.656613e-10f, 0.0f), float4(-1.0f, -1.0f, -1.0f, 0.0f));
                uint4 fxo_tmp_ssa_s362 = asuint((fxo_tmp_precise_s361));
                r7.xyz = fxo_tmp_ssa_s362.xyz;
                precise float4 fxo_tmp_precise_s363 = mad(asfloat(r7.xyzx), float4(0.5f, 0.5f, 0.5f, 0.0f), asfloat(r6.xyzx));
                uint4 fxo_tmp_ssa_s364 = asuint((fxo_tmp_precise_s363));
                r7.xyz = fxo_tmp_ssa_s364.xyz;
                precise float4 fxo_tmp_precise_s365 = (asfloat(r7.xyzx) + float4(0.5f, 0.5f, 0.5f, 0.0f));
                uint4 fxo_tmp_ssa_s366 = asuint((fxo_tmp_precise_s365));
                r7.xyz = fxo_tmp_ssa_s366.xyz;
                precise float4 fxo_tmp_precise_s367 = (asfloat(r3.xyzx) + (-asfloat(r7.xyzx)));
                uint4 fxo_tmp_ssa_s368 = asuint((fxo_tmp_precise_s367));
                r7.xyz = fxo_tmp_ssa_s368.xyz;
                r4.w = asuint((dot(asfloat(r7.xyzx).xyz, asfloat(r7.xyzx).xyz).xxxx)).w;
                r3.w = asuint((min(asfloat(r3.wwww), asfloat(r4.wwww)))).w;
                precise float4 fxo_tmp_precise_s369 = (asfloat(r6.zzzz) + (1.0f).xxxx);
                uint4 fxo_tmp_ssa_s370 = asuint((fxo_tmp_precise_s369));
                r6.z = fxo_tmp_ssa_s370.z;
            }
            r2.w = r3.wwww.w;
            precise float4 fxo_tmp_precise_s353 = (asfloat(r6.yyyy) + (1.0f).xxxx);
            uint4 fxo_tmp_ssa_s354 = asuint((fxo_tmp_precise_s353));
            r6.y = fxo_tmp_ssa_s354.y;
        }
        r1.x = r2.wwww.x;
        precise float4 fxo_tmp_precise_s351 = (asfloat(r6.xxxx) + (1.0f).xxxx);
        uint4 fxo_tmp_ssa_s352 = asuint((fxo_tmp_precise_s351));
        r6.x = fxo_tmp_ssa_s352.x;
    }
    precise float4 fxo_tmp_precise_s57 = ((-asfloat(r1.xxxx)) + (1.0f).xxxx);
    uint4 fxo_tmp_ssa_s58 = asuint((fxo_tmp_precise_s57));
    uint4 fxo_ssa_3155_0 = asuint(((10000.0f).xxxx));
    uint4 fxo_ssa_3160_0 = asuint(((-1.0f).xxxx));
    r1.x = asuint(fxo_tmp_ssa_s58).x;
    r2.w = fxo_ssa_3155_0.w;
    r3.x = fxo_ssa_3160_0.x;
    while (true) {
        r3.w = asuint((asfloat((((1.0f).xxxx < asfloat(r3.xxxx))) ? 0xffffffffu : 0u))).w;
        if (asuint((r3.wwww).x) != 0u) {
            break;
        }
        r3.w = r2.wwww.w;
        r3.y = asuint(((-1.0f).xxxx)).y;
        while (true) {
            r4.x = asuint((asfloat((((1.0f).xxxx < asfloat(r3.yyyy))) ? 0xffffffffu : 0u))).x;
            if (asuint((r4.xxxx).x) != 0u) {
                break;
            }
            r4.x = r3.wwww.x;
            r3.z = asuint(((-1.0f).xxxx)).z;
            while (true) {
                r4.y = asuint((asfloat((((1.0f).xxxx < asfloat(r3.zzzz))) ? 0xffffffffu : 0u))).y;
                if (asuint((r4.yyyy).x) != 0u) {
                    break;
                }
                precise float4 fxo_tmp_precise_s375 = (asfloat(r2.xxyz) + asfloat(r3.xxyz));
                uint4 fxo_tmp_ssa_s376 = asuint((fxo_tmp_precise_s375));
                r4.yzw = fxo_tmp_ssa_s376.yzw;
                precise float4 fxo_tmp_precise_s377 = (asfloat(r4.yyzw) * float4(0.0f, 0.03125f, 0.03125f, 0.03125f));
                uint4 fxo_tmp_ssa_s378 = asuint((fxo_tmp_precise_s377));
                r4.yzw = fxo_tmp_ssa_s378.yzw;
                r6.xyz = asuint((asfloat(((asfloat(r4.yzwy) >= (-asfloat(r4.yzwy)))) ? 0xffffffffu : 0u))).xyz;
                r4.yzw = asuint((frac(abs(asfloat(r4.yyzw))))).yzw;
                r4.yzw = asuint((asuint(asfloat(r6.xxyz)) != 0u ? asfloat(r4.yyzw) : (-asfloat(r4.yyzw)))).yzw;
                precise float4 fxo_tmp_precise_s379 = (asfloat(r4.yyzw) * float4(0.0f, 32.0f, 32.0f, 32.0f));
                uint4 fxo_tmp_ssa_s380 = asuint((fxo_tmp_precise_s379));
                r4.yzw = fxo_tmp_ssa_s380.yzw;
                r4.yzw = asuint((asfloat(int4(asfloat(r4.yyzw))))).yzw;
                r4.yzw = ((r4.yyzw * asuint(float4(0.0f, 1.3070731e+19f, -3.3710504e+21f, -1.4588617e-15f)))).yzw;
                r4.y = ((uint4)((asuint(r4.zzzz) ^ asuint(r4.yyyy)))).y;
                r4.y = ((uint4)((asuint(r4.wwww) ^ asuint(r4.yyyy)))).y;
                r4.yzw = ((r4.yyyy * asuint(float4(0.0f, 1.3070731e+19f, -3.3710504e+21f, -1.4588617e-15f)))).yzw;
                r4.yzw = asuint((float4(r4.yyzw))).yzw;
                precise float4 fxo_tmp_precise_s381 = mad(asfloat(r4.yyzw), float4(0.0f, 4.656613e-10f, 4.656613e-10f, 4.656613e-10f), float4(0.0f, -1.0f, -1.0f, -1.0f));
                uint4 fxo_tmp_ssa_s382 = asuint((fxo_tmp_precise_s381));
                r4.yzw = fxo_tmp_ssa_s382.yzw;
                precise float4 fxo_tmp_precise_s383 = mad(asfloat(r4.yyzw), float4(0.0f, 0.5f, 0.5f, 0.5f), asfloat(r3.xxyz));
                uint4 fxo_tmp_ssa_s384 = asuint((fxo_tmp_precise_s383));
                r4.yzw = fxo_tmp_ssa_s384.yzw;
                precise float4 fxo_tmp_precise_s385 = (asfloat(r4.yyzw) + float4(0.0f, 0.5f, 0.5f, 0.5f));
                uint4 fxo_tmp_ssa_s386 = asuint((fxo_tmp_precise_s385));
                r4.yzw = fxo_tmp_ssa_s386.yzw;
                precise float4 fxo_tmp_precise_s387 = (asfloat(r1.yyzw) + (-asfloat(r4.yyzw)));
                uint4 fxo_tmp_ssa_s388 = asuint((fxo_tmp_precise_s387));
                r4.yzw = fxo_tmp_ssa_s388.yzw;
                r4.y = asuint((dot(asfloat(r4.yzwy).xyz, asfloat(r4.yzwy).xyz).xxxx)).y;
                r4.x = asuint((min(asfloat(r4.yyyy), asfloat(r4.xxxx)))).x;
                precise float4 fxo_tmp_precise_s389 = (asfloat(r3.zzzz) + (1.0f).xxxx);
                uint4 fxo_tmp_ssa_s390 = asuint((fxo_tmp_precise_s389));
                r3.z = fxo_tmp_ssa_s390.z;
            }
            r3.w = r4.xxxx.w;
            precise float4 fxo_tmp_precise_s373 = (asfloat(r3.yyyy) + (1.0f).xxxx);
            uint4 fxo_tmp_ssa_s374 = asuint((fxo_tmp_precise_s373));
            r3.y = fxo_tmp_ssa_s374.y;
        }
        r2.w = r3.wwww.w;
        precise float4 fxo_tmp_precise_s371 = (asfloat(r3.xxxx) + (1.0f).xxxx);
        uint4 fxo_tmp_ssa_s372 = asuint((fxo_tmp_precise_s371));
        r3.x = fxo_tmp_ssa_s372.x;
    }
    precise float4 fxo_precise_3408 = ((-asfloat(r2.wwww)) + (1.0f).xxxx);
    uint4 fxo_ssa_3408_0 = asuint((fxo_precise_3408));
    uint fxo_expr_15 = asuint(fxo_ssa_3408_0).y;
    precise float4 fxo_precise_3416 = (asfloat(uint4(fxo_expr_15, fxo_expr_15, fxo_expr_15, fxo_expr_15)) * (0.25f).xxxx);
    uint4 fxo_ssa_3416_0 = asuint((fxo_precise_3416));
    uint fxo_expr_16 = asuint(fxo_ssa_3416_0).y;
    precise float4 fxo_precise_3423 = mad(asfloat(uint4(r1.x, r1.x, r1.x, r1.x)), (0.625f).xxxx, asfloat(uint4(fxo_expr_16, fxo_expr_16, fxo_expr_16, fxo_expr_16)));
    uint4 fxo_ssa_3423_0 = asuint((fxo_precise_3423));
    uint4 fxo_ssa_3432_0 = asuint(((10000.0f).xxxx));
    uint4 fxo_ssa_3437_0 = asuint(((-1.0f).xxxx));
    r1.x = asuint(fxo_ssa_3423_0).x;
    r1.y = fxo_ssa_3432_0.y;
    r2.x = fxo_ssa_3437_0.x;
    while (true) {
        r1.z = asuint((asfloat((((1.0f).xxxx < asfloat(r2.xxxx))) ? 0xffffffffu : 0u))).z;
        if (asuint((r1.zzzz).x) != 0u) {
            break;
        }
        r1.z = r1.yyyy.z;
        r2.y = asuint(((-1.0f).xxxx)).y;
        while (true) {
            r1.w = asuint((asfloat((((1.0f).xxxx < asfloat(r2.yyyy))) ? 0xffffffffu : 0u))).w;
            if (asuint((r1.wwww).x) != 0u) {
                break;
            }
            r1.w = r1.zzzz.w;
            r2.z = asuint(((-1.0f).xxxx)).z;
            while (true) {
                r2.w = asuint((asfloat((((1.0f).xxxx < asfloat(r2.zzzz))) ? 0xffffffffu : 0u))).w;
                if (asuint((r2.wwww).x) != 0u) {
                    break;
                }
                precise float4 fxo_tmp_precise_s395 = (asfloat(r0.xyzx) + asfloat(r2.xyzx));
                uint4 fxo_tmp_ssa_s396 = asuint((fxo_tmp_precise_s395));
                r3.xyz = fxo_tmp_ssa_s396.xyz;
                precise float4 fxo_tmp_precise_s397 = (asfloat(r3.xyzx) * float4(0.015625f, 0.015625f, 0.015625f, 0.0f));
                uint4 fxo_tmp_ssa_s398 = asuint((fxo_tmp_precise_s397));
                r3.xyz = fxo_tmp_ssa_s398.xyz;
                r4.xyz = asuint((asfloat(((asfloat(r3.xyzx) >= (-asfloat(r3.xyzx)))) ? 0xffffffffu : 0u))).xyz;
                r3.xyz = asuint((frac(abs(asfloat(r3.xyzx))))).xyz;
                r3.xyz = asuint((asuint(asfloat(r4.xyzx)) != 0u ? asfloat(r3.xyzx) : (-asfloat(r3.xyzx)))).xyz;
                precise float4 fxo_tmp_precise_s399 = (asfloat(r3.xyzx) * float4(64.0f, 64.0f, 64.0f, 0.0f));
                uint4 fxo_tmp_ssa_s400 = asuint((fxo_tmp_precise_s399));
                r3.xyz = fxo_tmp_ssa_s400.xyz;
                r3.xyz = asuint((asfloat(int4(asfloat(r3.xyzx))))).xyz;
                r3.xyz = ((r3.xyzx * asuint(float4(1.3070731e+19f, -3.3710504e+21f, -1.4588617e-15f, 0.0f)))).xyz;
                r2.w = ((uint4)((asuint(r3.yyyy) ^ asuint(r3.xxxx)))).w;
                r2.w = ((uint4)((asuint(r3.zzzz) ^ asuint(r2.wwww)))).w;
                r3.xyz = ((r2.wwww * asuint(float4(1.3070731e+19f, -3.3710504e+21f, -1.4588617e-15f, 0.0f)))).xyz;
                r3.xyz = asuint((float4(r3.xyzx))).xyz;
                precise float4 fxo_tmp_precise_s401 = mad(asfloat(r3.xyzx), float4(4.656613e-10f, 4.656613e-10f, 4.656613e-10f, 0.0f), float4(-1.0f, -1.0f, -1.0f, 0.0f));
                uint4 fxo_tmp_ssa_s402 = asuint((fxo_tmp_precise_s401));
                r3.xyz = fxo_tmp_ssa_s402.xyz;
                precise float4 fxo_tmp_precise_s403 = mad(asfloat(r3.xyzx), float4(0.5f, 0.5f, 0.5f, 0.0f), asfloat(r2.xyzx));
                uint4 fxo_tmp_ssa_s404 = asuint((fxo_tmp_precise_s403));
                r3.xyz = fxo_tmp_ssa_s404.xyz;
                precise float4 fxo_tmp_precise_s405 = (asfloat(r3.xyzx) + float4(0.5f, 0.5f, 0.5f, 0.0f));
                uint4 fxo_tmp_ssa_s406 = asuint((fxo_tmp_precise_s405));
                r3.xyz = fxo_tmp_ssa_s406.xyz;
                r2.w = asuint((dot((-asfloat(r3.xyzx)).xyz, (-asfloat(r3.xyzx)).xyz).xxxx)).w;
                r1.w = asuint((min(asfloat(r1.wwww), asfloat(r2.wwww)))).w;
                precise float4 fxo_tmp_precise_s407 = (asfloat(r2.zzzz) + (1.0f).xxxx);
                uint4 fxo_tmp_ssa_s408 = asuint((fxo_tmp_precise_s407));
                r2.z = fxo_tmp_ssa_s408.z;
            }
            r1.z = r1.wwww.z;
            precise float4 fxo_tmp_precise_s393 = (asfloat(r2.yyyy) + (1.0f).xxxx);
            uint4 fxo_tmp_ssa_s394 = asuint((fxo_tmp_precise_s393));
            r2.y = fxo_tmp_ssa_s394.y;
        }
        r1.y = r1.zzzz.y;
        precise float4 fxo_tmp_precise_s391 = (asfloat(r2.xxxx) + (1.0f).xxxx);
        uint4 fxo_tmp_ssa_s392 = asuint((fxo_tmp_precise_s391));
        r2.x = fxo_tmp_ssa_s392.x;
    }
    precise float4 fxo_tmp_precise_s65 = ((-asfloat(r1.yyyy)) + (1.0f).xxxx);
    uint4 fxo_tmp_ssa_s66 = asuint((fxo_tmp_precise_s65));
    uint fxo_tmp_expr_s67 = asuint(fxo_tmp_ssa_s66).x;
    precise float4 fxo_tmp_precise_s68 = mad(asfloat(uint4(fxo_tmp_expr_s67, fxo_tmp_expr_s67, fxo_tmp_expr_s67, fxo_tmp_expr_s67)), (0.125f).xxxx, asfloat(r1.xxxx));
    uint4 fxo_tmp_ssa_s69 = asuint((fxo_tmp_precise_s68));
    precise float4 fxo_tmp_precise_s70 = ((-asfloat(r5.yyyy)) + (1.0f).xxxx);
    uint4 fxo_tmp_ssa_s71 = asuint((fxo_tmp_precise_s70));
    uint fxo_tmp_expr_s72 = asuint(fxo_tmp_ssa_s71).y;
    precise float4 fxo_tmp_precise_s73 = mad(abs(asfloat(uint4(r0.w, r0.w, r0.w, r0.w))), asfloat(uint4(fxo_tmp_expr_s72, fxo_tmp_expr_s72, fxo_tmp_expr_s72, fxo_tmp_expr_s72)), asfloat(r5.yyyy));
    uint4 fxo_tmp_ssa_s74 = asuint((fxo_tmp_precise_s73));
    uint fxo_tmp_expr_s75 = asuint(fxo_tmp_ssa_s69).x;
    uint4 fxo_tmp_expr_s76 = uint4(r5.y, r5.z, r5.y, r5.y);
    precise float4 fxo_tmp_expr_s77 = dot(asfloat(fxo_tmp_expr_s76).xy, float4(0.625f, 0.125f, 0.0f, 0.0f).xy).xxxx;
    precise float4 fxo_tmp_precise_s78 = mad(asfloat(uint4(fxo_tmp_expr_s75, fxo_tmp_expr_s75, fxo_tmp_expr_s75, fxo_tmp_expr_s75)), (0.25f).xxxx, asfloat(uint4(asuint(fxo_tmp_expr_s77).y, asuint(fxo_tmp_expr_s77).y, asuint(fxo_tmp_expr_s77).y, asuint(fxo_tmp_expr_s77).y)));
    uint4 fxo_tmp_ssa_s79 = asuint((fxo_tmp_precise_s78));
    uint fxo_tmp_expr_s80 = asuint(fxo_tmp_ssa_s79).x;
    precise float4 fxo_tmp_precise_s81 = (asfloat(uint4(fxo_tmp_expr_s80, fxo_tmp_expr_s80, fxo_tmp_expr_s80, fxo_tmp_expr_s80)) + (-1.0f).xxxx);
    uint4 fxo_tmp_ssa_s82 = asuint((fxo_tmp_precise_s81));
    uint fxo_expr_23 = asuint(fxo_tmp_ssa_s82).x;
    uint fxo_tmp_expr_s84 = asuint(fxo_tmp_ssa_s74).x;
    precise float4 fxo_precise_3740 = ((-asfloat(uint4(fxo_expr_23, fxo_expr_23, fxo_expr_23, fxo_expr_23))) + asfloat(uint4(fxo_tmp_expr_s84, fxo_tmp_expr_s84, fxo_tmp_expr_s84, fxo_tmp_expr_s84)));
    uint4 fxo_ssa_3740_0 = asuint((fxo_precise_3740));
    uint fxo_expr_25 = asuint(fxo_tmp_ssa_s82).x;
    precise float4 fxo_precise_3748 = ((-asfloat(uint4(fxo_expr_25, fxo_expr_25, fxo_expr_25, fxo_expr_25))) + (1.0f).xxxx);
    uint4 fxo_ssa_3748_0 = asuint((fxo_precise_3748));
    uint fxo_expr_26 = asuint(fxo_ssa_3740_0).y;
    uint fxo_expr_27 = asuint(fxo_ssa_3748_0).x;
    precise float4 fxo_precise_3756 = (asfloat(uint4(fxo_expr_26, fxo_expr_26, fxo_expr_26, fxo_expr_26)) / asfloat(uint4(fxo_expr_27, fxo_expr_27, fxo_expr_27, fxo_expr_27)));
    uint4 fxo_ssa_3756_0 = asuint((fxo_precise_3756));
    g_noise3DTexture[uint3(dispatchThreadID.x, dispatchThreadID.y, dispatchThreadID.z)] = asfloat(uint4(asuint(fxo_tmp_ssa_s74).x, r5.y, r5.z, asuint(fxo_ssa_3756_0).w));
    r0.x = asuint(fxo_ssa_3748_0).x;
    r0.y = asuint(fxo_ssa_3740_0).y;
    r5.x = asuint(fxo_tmp_ssa_s74).x;
    r5.w = asuint(fxo_ssa_3756_0).w;
    return;
}

technique Generate3DNoiseTexture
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

