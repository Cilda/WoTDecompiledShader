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
uint g_width;
uint g_height;
int g_stepAmount;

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
Texture2D g_distanceMapStatic;
Texture2D g_jfaSource;
RWTexture2D g_jfaResult;
RWTexture2D g_distanceMap;

[numthreads(8, 8, 1)]
void fxo_entry0(uint3 dispatchThreadID : SV_DispatchThreadID)
{
    uint4 r0 = 0u;

    r0.xy = asuint((asfloat(uint4(dispatchThreadID, 0u)).xyxx)).xy;
    r0.zw = asuint((float4(0.0f, 0.0f, 0.0f, 0.0f))).zw;
    r0.xy = asuint((g_jfaSource.Load(asint(asfloat(r0.xyzw)).xyz).xyzw)).xy;
    r0.zw = asuint((float4(asuint(asfloat(uint4(dispatchThreadID, 0u)).xxxy)))).zw;
    precise float4 fxo_shader_fxo_precise_282 = (-asfloat(r0.xyxx)) + asfloat(r0.zwzz);
    r0.xy = asuint((fxo_shader_fxo_precise_282)).xy;
    r0.x = asuint((dot(asfloat(r0.xyxx).xy, asfloat(r0.xyxx).xy).xxxx)).x;
    r0.x = asuint((sqrt(asfloat(r0.xxxx)))).x;
    g_distanceMap[uint2(dispatchThreadID.x, dispatchThreadID.y)] = asfloat(r0.xxxx);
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

    r0.xyzw = (asuint(float4(g_FSQuadTCAdjust.x, g_FSQuadTCAdjust.y, asfloat(g_width), asfloat(g_height)).zwzw) + uint4(4294967295u, 4294967295u, 4294967295u, 4294967295u)).xyzw;
    r1.xy = asuint((asfloat(min(asuint(asfloat(r0.zwzz)), asuint(asfloat(uint4(dispatchThreadID, 0u)).xyxx))))).xy;
    r1.zw = asuint((float4(0.0f, 0.0f, 0.0f, 0.0f))).zw;
    r1.x = asuint((g_distanceMapStatic.Load(asint(asfloat(r1.xyzw)).xyz).xyzw)).x;
    r1.x = asuint((asfloat(((0.001f).xxxx >= asfloat(r1.xxxx)) ? 0xffffffffu : 0u))).x;
    if (asuint((asfloat(r1.xxxx)).x) != 0u) {
        g_jfaResult[uint2(dispatchThreadID.x, dispatchThreadID.y)] = float4(-1.0f, -1.0f, -1.0f, -1.0f);
        return;
    }
    r1.xyzw = (asuint(asfloat(uint4(dispatchThreadID, 0u)).xyxy) + uint4(4294967295u, 4294967295u, 0u, 4294967295u)).xyzw;
    r1.xyzw = asuint((asfloat(min(asuint(asfloat(r0.zwxy)), asuint(asfloat(r1.zwxy)))))).xyzw;
    r2.xy = asuint((asfloat(r1.zwzz))).xy;
    r2.zw = asuint((float4(0.0f, 0.0f, 0.0f, 0.0f))).zw;
    r2.x = asuint((g_distanceMapStatic.Load(asint(asfloat(r2.xyzw)).xyz).xyzw)).x;
    r1.zw = asuint((float4(0.0f, 0.0f, 0.0f, 0.0f))).zw;
    r1.x = asuint((g_distanceMapStatic.Load(asint(asfloat(r1.xyzw)).xyz).xyzw)).x;
    r3.xyzw = (asuint(asfloat(uint4(dispatchThreadID, 0u)).xyxy) + uint4(1u, 4294967295u, 4294967295u, 0u)).xyzw;
    r3.xyzw = asuint((asfloat(min(asuint(asfloat(r0.zwxy)), asuint(asfloat(r3.zwxy)))))).xyzw;
    r4.xy = asuint((asfloat(r3.zwzz))).xy;
    r4.zw = asuint((float4(0.0f, 0.0f, 0.0f, 0.0f))).zw;
    r1.y = asuint((g_distanceMapStatic.Load(asint(asfloat(r4.xyzw)).xyz).yxzw)).y;
    r3.zw = asuint((float4(0.0f, 0.0f, 0.0f, 0.0f))).zw;
    r1.z = asuint((g_distanceMapStatic.Load(asint(asfloat(r3.xyzw)).xyz).yzxw)).z;
    r3.xyzw = (asuint(asfloat(uint4(dispatchThreadID, 0u)).xyxy) + uint4(1u, 0u, 4294967295u, 1u)).xyzw;
    r3.xyzw = asuint((asfloat(min(asuint(asfloat(r0.zwxy)), asuint(asfloat(r3.zwxy)))))).xyzw;
    r4.xy = asuint((asfloat(r3.zwzz))).xy;
    r4.zw = asuint((float4(0.0f, 0.0f, 0.0f, 0.0f))).zw;
    r1.w = asuint((g_distanceMapStatic.Load(asint(asfloat(r4.xyzw)).xyz).yzwx)).w;
    r3.zw = asuint((float4(0.0f, 0.0f, 0.0f, 0.0f))).zw;
    r2.y = asuint((g_distanceMapStatic.Load(asint(asfloat(r3.xyzw)).xyz).yxzw)).y;
    r3.xyzw = (asuint(asfloat(uint4(dispatchThreadID, 0u)).xyxy) + uint4(0u, 1u, 1u, 1u)).xyzw;
    r0.xyzw = asuint((asfloat(min(asuint(asfloat(r0.zwxy)), asuint(asfloat(r3.zwxy)))))).xyzw;
    r3.xy = asuint((asfloat(r0.zwzz))).xy;
    r3.zw = asuint((float4(0.0f, 0.0f, 0.0f, 0.0f))).zw;
    r2.z = asuint((g_distanceMapStatic.Load(asint(asfloat(r3.xyzw)).xyz).yzxw)).z;
    r0.zw = asuint((float4(0.0f, 0.0f, 0.0f, 0.0f))).zw;
    r0.x = asuint((g_distanceMapStatic.Load(asint(asfloat(r0.xyzw)).xyz).xyzw)).x;
    precise float4 fxo_shader_fxo_precise_2790 = mad(asfloat(r1.zzzz), (2.0f).xxxx, asfloat(r2.xxxx));
    r0.y = asuint((fxo_shader_fxo_precise_2790)).y;
    precise float4 fxo_shader_fxo_precise_2925 = asfloat(r2.yyyy) + asfloat(r0.yyyy);
    r0.y = asuint((fxo_shader_fxo_precise_2925)).y;
    precise float4 fxo_shader_fxo_precise_3043 = (-asfloat(r1.yyyy)) + asfloat(r0.yyyy);
    r0.y = asuint((fxo_shader_fxo_precise_3043)).y;
    precise float4 fxo_shader_fxo_precise_3164 = mad((-asfloat(r1.wwww)), (2.0f).xxxx, asfloat(r0.yyyy));
    r0.y = asuint((fxo_shader_fxo_precise_3164)).y;
    precise float4 fxo_shader_fxo_precise_3302 = (-asfloat(r0.xxxx)) + asfloat(r0.yyyy);
    r0.y = asuint((fxo_shader_fxo_precise_3302)).y;
    precise float4 fxo_shader_fxo_precise_3423 = mad(asfloat(r1.xxxx), (2.0f).xxxx, asfloat(r2.xxxx));
    r0.z = asuint((fxo_shader_fxo_precise_3423)).z;
    precise float4 fxo_shader_fxo_precise_3558 = asfloat(r1.yyyy) + asfloat(r0.zzzz);
    r0.z = asuint((fxo_shader_fxo_precise_3558)).z;
    precise float4 fxo_shader_fxo_precise_3676 = (-asfloat(r2.yyyy)) + asfloat(r0.zzzz);
    r0.z = asuint((fxo_shader_fxo_precise_3676)).z;
    precise float4 fxo_shader_fxo_precise_3797 = mad((-asfloat(r2.zzzz)), (2.0f).xxxx, asfloat(r0.zzzz));
    r0.z = asuint((fxo_shader_fxo_precise_3797)).z;
    precise float4 fxo_shader_fxo_precise_3935 = (-asfloat(r0.xxxx)) + asfloat(r0.zzzz);
    r0.x = asuint((fxo_shader_fxo_precise_3935)).x;
    precise float4 fxo_shader_fxo_precise_4056 = asfloat(r0.xxxx) * asfloat(r0.xxxx);
    r0.x = asuint((fxo_shader_fxo_precise_4056)).x;
    precise float4 fxo_shader_fxo_precise_4174 = mad(asfloat(r0.yyyy), asfloat(r0.yyyy), asfloat(r0.xxxx));
    r0.x = asuint((fxo_shader_fxo_precise_4174)).x;
    r0.x = asuint((sqrt(asfloat(r0.xxxx)))).x;
    r0.x = asuint((asfloat(((0.001f).xxxx < asfloat(r0.xxxx)) ? 0xffffffffu : 0u))).x;
    if (asuint((asfloat(r0.xxxx)).x) != 0u) {
        r0.xy = asuint((float4(asuint(asfloat(uint4(dispatchThreadID, 0u)).xyxx)))).xy;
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

    r0.xy = (asuint(asfloat(uint4(dispatchThreadID, 0u)).xyxx) + asuint((-float4(asfloat(g_stepAmount), 0.0f, 0.0f, 0.0f).xxxx))).xy;
    r1.xy = asuint((asfloat((asint(asfloat(r0.xyxx)) < asint(float4(0.0f, 0.0f, 0.0f, 0.0f))) ? 0xffffffffu : 0u))).xy;
    r1.x = asuint((asfloat(asuint(asfloat(r1.yyyy)) | asuint(asfloat(r1.xxxx))))).x;
    r1.yz = asuint((asfloat((asint(asfloat(r0.xxyx)) >= asint(float4(g_FSQuadTCAdjust.x, g_FSQuadTCAdjust.y, asfloat(g_width), asfloat(g_height)).zzwz)) ? 0xffffffffu : 0u))).yz;
    r1.y = asuint((asfloat(asuint(asfloat(r1.zzzz)) | asuint(asfloat(r1.yyyy))))).y;
    r1.x = asuint((asfloat(asuint(asfloat(r1.yyyy)) | asuint(asfloat(r1.xxxx))))).x;
    if (asuint((asfloat(r1.xxxx)).x) == 0u) {
        r0.zw = asuint((float4(0.0f, 0.0f, 0.0f, 0.0f))).zw;
        r0.xy = asuint((g_jfaSource.Load(asint(asfloat(r0.xyzw)).xyz).xyzw)).xy;
        r1.xy = asuint((float4(asint(asuint(asfloat(uint4(dispatchThreadID, 0u)).xyxx))))).xy;
        precise float4 fxo_shader_fxo_precise_963 = (-asfloat(r0.xyxx)) + asfloat(r1.xyxx);
        r1.xy = asuint((fxo_shader_fxo_precise_963)).xy;
        r0.z = asuint((dot(asfloat(r1.xyxx).xy, asfloat(r1.xyxx).xy).xxxx)).z;
        r0.w = asuint((asfloat((asfloat(r0.zzzz) < (16777216.0f).xxxx) ? 0xffffffffu : 0u))).w;
        r0.xyz = asuint((asuint(asfloat(r0.wwww)) != 0u ? asfloat(r0.xyzx) : float4(-1.0f, -1.0f, 16777216.0f, 0.0f))).xyz;
    }
    else {
        r0.xyz = asuint((float4(-1.0f, -1.0f, 16777216.0f, 0.0f))).xyz;
    }
    r1.xyzw = (asuint(float4(asfloat(g_stepAmount), 0.0f, 0.0f, 0.0f).xxxx) * uint4(1u, 4294967295u, 0u, 4294967295u) + asuint(asfloat(uint4(dispatchThreadID, 0u)).xyxy)).xyzw;
    r2.xyz = asuint((asfloat((asint(asfloat(r1.wxyw)) < asint(float4(0.0f, 0.0f, 0.0f, 0.0f))) ? 0xffffffffu : 0u))).xyz;
    r3.xyzw = asuint((asfloat((asint(asfloat(r1.zwxy)) >= asint(float4(g_FSQuadTCAdjust.x, g_FSQuadTCAdjust.y, asfloat(g_width), asfloat(g_height)).zwzw)) ? 0xffffffffu : 0u))).xyzw;
    r3.xy = asuint((asfloat(asuint(asfloat(r3.ywyy)) | asuint(asfloat(r3.xzxx))))).xy;
    r2.x = asuint((asfloat(asuint(asfloat(r2.xxxx)) | asuint(asfloat(r3.xxxx))))).x;
    if (asuint((asfloat(r2.xxxx)).x) == 0u) {
        r4.xy = asuint((asfloat(r1.zwzz))).xy;
        r4.zw = asuint((float4(0.0f, 0.0f, 0.0f, 0.0f))).zw;
        r3.xz = asuint((g_jfaSource.Load(asint(asfloat(r4.xyzw)).xyz).xwyz)).xz;
        r2.xw = asuint((float4(asint(asuint(asfloat(uint4(dispatchThreadID, 0u)).xxxy))))).xw;
        precise float4 fxo_shader_fxo_precise_2443 = (-asfloat(r3.xxxz)) + asfloat(r2.xxxw);
        r2.xw = asuint((fxo_shader_fxo_precise_2443)).xw;
        r3.w = asuint((dot(asfloat(r2.xwxx).xy, asfloat(r2.xwxx).xy).xxxx)).w;
        r2.x = asuint((asfloat((asfloat(r3.wwww) < asfloat(r0.zzzz)) ? 0xffffffffu : 0u))).x;
        r0.xyz = asuint((asuint(asfloat(r2.xxxx)) != 0u ? asfloat(r3.xzwx) : asfloat(r0.xyzx))).xyz;
    }
    r2.x = asuint((asfloat(asuint(asfloat(r2.zzzz)) | asuint(asfloat(r2.yyyy))))).x;
    r2.x = asuint((asfloat(asuint(asfloat(r3.yyyy)) | asuint(asfloat(r2.xxxx))))).x;
    if (asuint((asfloat(r2.xxxx)).x) == 0u) {
        r1.zw = asuint((float4(0.0f, 0.0f, 0.0f, 0.0f))).zw;
        r1.xy = asuint((g_jfaSource.Load(asint(asfloat(r1.xyzw)).xyz).xyzw)).xy;
        r2.xy = asuint((float4(asint(asuint(asfloat(uint4(dispatchThreadID, 0u)).xyxx))))).xy;
        precise float4 fxo_shader_fxo_precise_3307 = (-asfloat(r1.xyxx)) + asfloat(r2.xyxx);
        r2.xy = asuint((fxo_shader_fxo_precise_3307)).xy;
        r1.z = asuint((dot(asfloat(r2.xyxx).xy, asfloat(r2.xyxx).xy).xxxx)).z;
        r1.w = asuint((asfloat((asfloat(r1.zzzz) < asfloat(r0.zzzz)) ? 0xffffffffu : 0u))).w;
        r0.xyz = asuint((asuint(asfloat(r1.wwww)) != 0u ? asfloat(r1.xyzx) : asfloat(r0.xyzx))).xyz;
    }
    r1.xyzw = (asuint(float4(asfloat(g_stepAmount), 0.0f, 0.0f, 0.0f).xxxx) * uint4(4294967295u, 1u, 4294967295u, 0u) + asuint(asfloat(uint4(dispatchThreadID, 0u)).xyxy)).xyzw;
    r2.xyz = asuint((asfloat((asint(asfloat(r1.zxyz)) < asint(float4(0.0f, 0.0f, 0.0f, 0.0f))) ? 0xffffffffu : 0u))).xyz;
    r3.xyzw = asuint((asfloat((asint(asfloat(r1.zwxy)) >= asint(float4(g_FSQuadTCAdjust.x, g_FSQuadTCAdjust.y, asfloat(g_width), asfloat(g_height)).zwzw)) ? 0xffffffffu : 0u))).xyzw;
    r3.xy = asuint((asfloat(asuint(asfloat(r3.ywyy)) | asuint(asfloat(r3.xzxx))))).xy;
    r2.x = asuint((asfloat(asuint(asfloat(r2.xxxx)) | asuint(asfloat(r3.xxxx))))).x;
    if (asuint((asfloat(r2.xxxx)).x) == 0u) {
        r4.xy = asuint((asfloat(r1.zwzz))).xy;
        r4.zw = asuint((float4(0.0f, 0.0f, 0.0f, 0.0f))).zw;
        r3.xz = asuint((g_jfaSource.Load(asint(asfloat(r4.xyzw)).xyz).xwyz)).xz;
        r2.xw = asuint((float4(asint(asuint(asfloat(uint4(dispatchThreadID, 0u)).xxxy))))).xw;
        precise float4 fxo_shader_fxo_precise_4702 = (-asfloat(r3.xxxz)) + asfloat(r2.xxxw);
        r2.xw = asuint((fxo_shader_fxo_precise_4702)).xw;
        r3.w = asuint((dot(asfloat(r2.xwxx).xy, asfloat(r2.xwxx).xy).xxxx)).w;
        r2.x = asuint((asfloat((asfloat(r3.wwww) < asfloat(r0.zzzz)) ? 0xffffffffu : 0u))).x;
        r0.xyz = asuint((asuint(asfloat(r2.xxxx)) != 0u ? asfloat(r3.xzwx) : asfloat(r0.xyzx))).xyz;
    }
    r2.xw = asuint((asfloat((asint(asfloat(uint4(dispatchThreadID, 0u)).xxxy) >= asint(float4(g_FSQuadTCAdjust.x, g_FSQuadTCAdjust.y, asfloat(g_width), asfloat(g_height)).zzzw)) ? 0xffffffffu : 0u))).xw;
    r2.x = asuint((asfloat(asuint(asfloat(r2.wwww)) | asuint(asfloat(r2.xxxx))))).x;
    if (asuint((asfloat(r2.xxxx)).x) == 0u) {
        r4.xy = asuint((asfloat(uint4(dispatchThreadID, 0u)).xyxx)).xy;
        r4.zw = asuint((float4(0.0f, 0.0f, 0.0f, 0.0f))).zw;
        r3.xz = asuint((g_jfaSource.Load(asint(asfloat(r4.xyzw)).xyz).xwyz)).xz;
        r2.xw = asuint((float4(asint(asuint(asfloat(uint4(dispatchThreadID, 0u)).xxxy))))).xw;
        precise float4 fxo_shader_fxo_precise_5757 = (-asfloat(r3.xxxz)) + asfloat(r2.xxxw);
        r2.xw = asuint((fxo_shader_fxo_precise_5757)).xw;
        r3.w = asuint((dot(asfloat(r2.xwxx).xy, asfloat(r2.xwxx).xy).xxxx)).w;
        r2.x = asuint((asfloat((asfloat(r3.wwww) < asfloat(r0.zzzz)) ? 0xffffffffu : 0u))).x;
        r0.xyz = asuint((asuint(asfloat(r2.xxxx)) != 0u ? asfloat(r3.xzwx) : asfloat(r0.xyzx))).xyz;
    }
    r4.xyzw = (asuint(float4(asfloat(g_stepAmount), 0.0f, 0.0f, 0.0f).xxxx) * uint4(0u, 1u, 1u, 0u) + asuint(asfloat(uint4(dispatchThreadID, 0u)).xyxy)).xyzw;
    r2.xw = asuint((asfloat((asint(asfloat(r4.zzzy)) < asint(float4(0.0f, 0.0f, 0.0f, 0.0f))) ? 0xffffffffu : 0u))).xw;
    r5.xyzw = asuint((asfloat((asint(asfloat(r4.zwxy)) >= asint(float4(g_FSQuadTCAdjust.x, g_FSQuadTCAdjust.y, asfloat(g_width), asfloat(g_height)).zwzw)) ? 0xffffffffu : 0u))).xyzw;
    r3.xz = asuint((asfloat(asuint(asfloat(r5.yywy)) | asuint(asfloat(r5.xxzx))))).xz;
    r2.xw = asuint((asfloat(asuint(asfloat(r2.xxxw)) | asuint(asfloat(r3.xxxz))))).xw;
    if (asuint((asfloat(r2.xxxx)).x) == 0u) {
        r5.xy = asuint((asfloat(r4.zwzz))).xy;
        r5.zw = asuint((float4(0.0f, 0.0f, 0.0f, 0.0f))).zw;
        r3.xz = asuint((g_jfaSource.Load(asint(asfloat(r5.xyzw)).xyz).xwyz)).xz;
        r5.xy = asuint((float4(asint(asuint(asfloat(uint4(dispatchThreadID, 0u)).xyxx))))).xy;
        precise float4 fxo_shader_fxo_precise_7134 = (-asfloat(r3.xzxx)) + asfloat(r5.xyxx);
        r5.xy = asuint((fxo_shader_fxo_precise_7134)).xy;
        r3.w = asuint((dot(asfloat(r5.xyxx).xy, asfloat(r5.xyxx).xy).xxxx)).w;
        r2.x = asuint((asfloat((asfloat(r3.wwww) < asfloat(r0.zzzz)) ? 0xffffffffu : 0u))).x;
        r0.xyz = asuint((asuint(asfloat(r2.xxxx)) != 0u ? asfloat(r3.xzwx) : asfloat(r0.xyzx))).xyz;
    }
    r2.x = asuint((asfloat(asuint(asfloat(r2.zzzz)) | asuint(asfloat(r2.yyyy))))).x;
    r2.x = asuint((asfloat(asuint(asfloat(r3.yyyy)) | asuint(asfloat(r2.xxxx))))).x;
    if (asuint((asfloat(r2.xxxx)).x) == 0u) {
        r1.zw = asuint((float4(0.0f, 0.0f, 0.0f, 0.0f))).zw;
        r1.xy = asuint((g_jfaSource.Load(asint(asfloat(r1.xyzw)).xyz).xyzw)).xy;
        r2.xy = asuint((float4(asint(asuint(asfloat(uint4(dispatchThreadID, 0u)).xyxx))))).xy;
        precise float4 fxo_shader_fxo_precise_7998 = (-asfloat(r1.xyxx)) + asfloat(r2.xyxx);
        r2.xy = asuint((fxo_shader_fxo_precise_7998)).xy;
        r1.z = asuint((dot(asfloat(r2.xyxx).xy, asfloat(r2.xyxx).xy).xxxx)).z;
        r1.w = asuint((asfloat((asfloat(r1.zzzz) < asfloat(r0.zzzz)) ? 0xffffffffu : 0u))).w;
        r0.xyz = asuint((asuint(asfloat(r1.wwww)) != 0u ? asfloat(r1.xyzx) : asfloat(r0.xyzx))).xyz;
    }
    if (asuint((asfloat(r2.wwww)).x) == 0u) {
        r4.zw = asuint((float4(0.0f, 0.0f, 0.0f, 0.0f))).zw;
        r1.xy = asuint((g_jfaSource.Load(asint(asfloat(r4.xyzw)).xyz).xyzw)).xy;
        r2.xy = asuint((float4(asint(asuint(asfloat(uint4(dispatchThreadID, 0u)).xyxx))))).xy;
        precise float4 fxo_shader_fxo_precise_8692 = (-asfloat(r1.xyxx)) + asfloat(r2.xyxx);
        r2.xy = asuint((fxo_shader_fxo_precise_8692)).xy;
        r1.z = asuint((dot(asfloat(r2.xyxx).xy, asfloat(r2.xyxx).xy).xxxx)).z;
        r1.w = asuint((asfloat((asfloat(r1.zzzz) < asfloat(r0.zzzz)) ? 0xffffffffu : 0u))).w;
        r0.xyz = asuint((asuint(asfloat(r1.wwww)) != 0u ? asfloat(r1.xyzx) : asfloat(r0.xyzx))).xyz;
    }
    r1.xy = (asuint(asfloat(uint4(dispatchThreadID, 0u)).xyxx) + asuint(float4(asfloat(g_stepAmount), 0.0f, 0.0f, 0.0f).xxxx)).xy;
    r2.xy = asuint((asfloat((asint(asfloat(r1.xyxx)) < asint(float4(0.0f, 0.0f, 0.0f, 0.0f))) ? 0xffffffffu : 0u))).xy;
    r2.x = asuint((asfloat(asuint(asfloat(r2.yyyy)) | asuint(asfloat(r2.xxxx))))).x;
    r2.yz = asuint((asfloat((asint(asfloat(r1.xxyx)) >= asint(float4(g_FSQuadTCAdjust.x, g_FSQuadTCAdjust.y, asfloat(g_width), asfloat(g_height)).zzwz)) ? 0xffffffffu : 0u))).yz;
    r2.y = asuint((asfloat(asuint(asfloat(r2.zzzz)) | asuint(asfloat(r2.yyyy))))).y;
    r2.x = asuint((asfloat(asuint(asfloat(r2.yyyy)) | asuint(asfloat(r2.xxxx))))).x;
    if (asuint((asfloat(r2.xxxx)).x) == 0u) {
        r1.zw = asuint((float4(0.0f, 0.0f, 0.0f, 0.0f))).zw;
        r1.xy = asuint((g_jfaSource.Load(asint(asfloat(r1.xyzw)).xyz).xyzw)).xy;
        r1.zw = asuint((float4(asint(asuint(asfloat(uint4(dispatchThreadID, 0u)).xxxy))))).zw;
        precise float4 fxo_shader_fxo_precise_10071 = (-asfloat(r1.xxxy)) + asfloat(r1.zzzw);
        r1.zw = asuint((fxo_shader_fxo_precise_10071)).zw;
        r1.z = asuint((dot(asfloat(r1.zwzz).xy, asfloat(r1.zwzz).xy).xxxx)).z;
        r1.z = asuint((asfloat((asfloat(r1.zzzz) < asfloat(r0.zzzz)) ? 0xffffffffu : 0u))).z;
        r0.xy = asuint((asuint(asfloat(r1.zzzz)) != 0u ? asfloat(r1.xyxx) : asfloat(r0.xyxx))).xy;
    }
    r0.zw = asuint((float4(0.0f, 0.0f, 0.0f, 1.0f))).zw;
    g_jfaResult[uint2(dispatchThreadID.x, dispatchThreadID.y)] = asfloat(r0.xyzw);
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

