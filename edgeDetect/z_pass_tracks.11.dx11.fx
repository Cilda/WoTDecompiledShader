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
float4 g_transformParams;
float4 g_transformTextureDRRParams;
float4 g_rotationTextureDRRParams;
bool dynamicObject < int exposed = 1; string name = "Dynamic Object"; string desc = "Whether this material should be treated as part of a dynamic object or not"; string groupName = "Material Settings.Params"; >;
float4x4 g_world : World;
float4x4 g_prevWorld : PrevWorld;
float4x4 g_instancingStream[16] : InstancingStream;
float g_edgeDrawerData < int exposedRuntime = 1; >;
float4x4 g_MVPMat : WorldViewProjection;
float g_physicalTracksPlaneOffset;
bool g_advancedPhysicalTrack;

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
selection bool g_physicalTracks = false : [true, false];
selection int g_edgeDrawerMode < int exposedRuntime = 1; > = 0 : [0, 1, 2, 3, 4];
selection bool g_stencilUsageTerrain = true : [true, false];
selection bool g_useBias < int exposed = 1; > = false : [true, false];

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
Texture2D g_transformTexture;
Texture2D g_rotationTexture;

sampler g_rotationSampler = sampler_state
{
    Texture = g_rotationTexture;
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

sampler g_transformSampler = sampler_state
{
    Texture = g_transformTexture;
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

struct VS_OUTPUT
{
    float4 sv_position0 : SV_Position0;
};

struct PS_OUTPUT
{
    float sv_target0 : SV_Target0;
};

struct VS_INPUT
{
    float4 position0 : POSITION0;
    uint normal0 : NORMAL0;
    uint binormal0 : BINORMAL0;
    uint tangent0 : TANGENT0;
    float2 texcoord0 : TEXCOORD0;
    float3 texcoord7 : TEXCOORD7;
    float3 texcoord8 : TEXCOORD8;
    float3 texcoord9 : TEXCOORD9;
};

VS_OUTPUT fxo_entry0(VS_INPUT input, uniform bool fxo_selection0)
{
    VS_OUTPUT output;
    float4 v0 = 0;
    float4 v1 = 0;
    float4 v2 = 0;
    float4 v3 = 0;
    float4 v4 = 0;
    float4 v5 = 0;
    float4 v6 = 0;
    float4 v7 = 0;
    float4 o0 = 0;
    uint4 r0 = 0u;
    uint4 r1 = 0u;
    uint4 r2 = 0u;
    uint4 r3 = 0u;
    if (fxo_selection0 == true) {
        uint4 r4 = 0u;

        v0.xyzw = input.position0;
        v1.x = asfloat(input.normal0);
        v2.x = asfloat(input.binormal0);
        v3.x = asfloat(input.tangent0);
        v4.xy = input.texcoord0;
        v5.xyz = input.texcoord7;
        v6.xyz = input.texcoord8;
        v7.xyz = input.texcoord9;

        r0.x = asuint((v6.xxxx)).x;
        r0.w = asuint((asuint(float4(g_physicalTracksPlaneOffset, asfloat((g_advancedPhysicalTrack) ? 0xffffffffu : 0u), 0.0f, 0.0f).yyyy) != 0u ? asfloat(r0.xxxx) : float4(g_physicalTracksPlaneOffset, asfloat((g_advancedPhysicalTrack) ? 0xffffffffu : 0u), 0.0f, 0.0f).xxxx)).w;
        r1.y = asuint((v7.xxxx)).y;
        r1.z = asuint((v5.xxxx)).z;
        precise float4 fxo_shader_fxo_precise_371 = v5.yzxy * v7.zxyz;
        r2.xyz = asuint((fxo_shader_fxo_precise_371)).xyz;
        precise float4 fxo_shader_fxo_precise_473 = mad(v7.yzxy, v5.zxyz, (-asfloat(r2.xyzx)));
        r2.xyz = asuint((fxo_shader_fxo_precise_473)).xyz;
        r1.w = asuint((dot(asfloat(r2.xyzx).xyz, asfloat(r2.xyzx).xyz).xxxx)).w;
        r3.w = asuint((sqrt(asfloat(r1.wwww)))).w;
        precise float4 fxo_shader_fxo_precise_724 = asfloat(r2.zxyz) / asfloat(r3.wwww);
        r2.xyz = asuint((fxo_shader_fxo_precise_724)).xyz;
        r1.x = asuint((asfloat(r2.yyyy))).x;
        r0.xyz = asuint((asuint(float4(g_physicalTracksPlaneOffset, asfloat((g_advancedPhysicalTrack) ? 0xffffffffu : 0u), 0.0f, 0.0f).yyyy) != 0u ? asfloat(r1.xyzx) : float4(1.0f, 0.0f, 0.0f, 0.0f))).xyz;
        r3.x = asuint((asfloat(r2.zzzz))).x;
        r3.y = asuint((v7.yyyy)).y;
        r3.z = asuint((v5.yyyy)).z;
        r1.x = asuint((dot(v5.xyxx.xy, v5.xyxx.xy).xxxx)).x;
        r1.w = asuint((sqrt(asfloat(r1.xxxx)))).w;
        precise float4 fxo_shader_fxo_precise_1292 = v5.yxyy / asfloat(r1.wwww);
        r4.xy = asuint((fxo_shader_fxo_precise_1292)).xy;
        r1.z = asuint(((-asfloat(r4.xxxx)))).z;
        precise float4 fxo_shader_fxo_precise_1447 = asfloat(r4.xxyx) * float4(0.0f, 1.0f, -1.0f, 0.0f);
        r4.yz = asuint((fxo_shader_fxo_precise_1447)).yz;
        r4.x = asuint(((0.0f).xxxx)).x;
        r1.xy = asuint((asfloat(r4.xzxx))).xy;
        r1.xyzw = asuint((asuint(float4(g_physicalTracksPlaneOffset, asfloat((g_advancedPhysicalTrack) ? 0xffffffffu : 0u), 0.0f, 0.0f).yyyy) != 0u ? asfloat(r3.xyzw) : asfloat(r1.xyzw))).xyzw;
        precise float4 fxo_shader_fxo_precise_1845 = asfloat(r1.wwww) * v0.zzzz;
        r3.z = asuint((fxo_shader_fxo_precise_1845)).z;
        r3.xy = asuint((v0.xyxx)).xy;
        r3.w = asuint(((1.0f).xxxx)).w;
        r0.x = asuint((dot(asfloat(r3.xyzw).xyzw, asfloat(r0.xyzw).xyzw).xxxx)).x;
        r1.w = asuint((v6.yyyy)).w;
        r0.y = asuint((dot(asfloat(r3.xyzw).xyzw, asfloat(r1.xyzw).xyzw).xxxx)).y;
        precise float4 fxo_shader_fxo_precise_2213 = asfloat(r0.yyyy) * float4(g_MVPMat[1][0], g_MVPMat[1][1], g_MVPMat[1][2], g_MVPMat[1][3]).xyzw;
        r1.xyzw = asuint((fxo_shader_fxo_precise_2213)).xyzw;
        precise float4 fxo_shader_fxo_precise_2396 = mad(asfloat(r0.xxxx), float4(g_MVPMat[0][0], g_MVPMat[0][1], g_MVPMat[0][2], g_MVPMat[0][3]).xyzw, asfloat(r1.xyzw));
        r0.xyzw = asuint((fxo_shader_fxo_precise_2396)).xyzw;
        r2.y = asuint((v7.zzzz)).y;
        r2.z = asuint((v5.zzzz)).z;
        r2.w = asuint((v6.zzzz)).w;
        r4.w = asuint((v6.xxxx)).w;
        r1.xyzw = asuint((asuint(float4(g_physicalTracksPlaneOffset, asfloat((g_advancedPhysicalTrack) ? 0xffffffffu : 0u), 0.0f, 0.0f).yyyy) != 0u ? asfloat(r2.xyzw) : asfloat(r4.xyzw))).xyzw;
    }
    if (fxo_selection0 == true) {
        r1.x = asuint((dot(asfloat(r3.xyzw).xyzw, asfloat(r1.xyzw).xyzw).xxxx)).x;
        precise float4 fxo_shader_fxo_precise_2998 = mad(asfloat(r1.xxxx), float4(g_MVPMat[2][0], g_MVPMat[2][1], g_MVPMat[2][2], g_MVPMat[2][3]).xyzw, asfloat(r0.xyzw));
        r0.xyzw = asuint((fxo_shader_fxo_precise_2998)).xyzw;
        precise float4 fxo_shader_fxo_precise_3203 = asfloat(r0.xyzw) + float4(g_MVPMat[3][0], g_MVPMat[3][1], g_MVPMat[3][2], g_MVPMat[3][3]).xyzw;
        o0.xyzw = (fxo_shader_fxo_precise_3203).xyzw;
    }
    else {

        v0.xyzw = input.position0;
        v1.x = asfloat(input.normal0);
        v2.x = asfloat(input.binormal0);
        v3.x = asfloat(input.tangent0);
        v4.xy = input.texcoord0;
        v5.xyz = input.texcoord7;
        v6.xyz = input.texcoord8;
        v7.xyz = input.texcoord9;

        precise float4 fxo_shader_fxo_precise_0 = v6.xxxx * float4(g_transformParams.x, g_transformParams.y, g_transformParams.z, g_transformParams.w).xxxx;
        r0.x = asuint((fxo_shader_fxo_precise_0)).x;
        precise float4 fxo_shader_fxo_precise_182 = float4(g_transformParams.x, g_transformParams.y, g_transformParams.z, g_transformParams.w).yyyy * float4(g_transformParams.x, g_transformParams.y, g_transformParams.z, g_transformParams.w).zzzz;
        r0.y = asuint((fxo_shader_fxo_precise_182)).y;
        precise float4 fxo_shader_fxo_precise_456 = mad(float4(g_transformParams.x, g_transformParams.y, g_transformParams.z, g_transformParams.w).xyxx, float4(0.5f, 0.5f, 0.0f, 0.0f), asfloat(r0.xyxx));
        r0.xy = asuint((fxo_shader_fxo_precise_456)).xy;
        r1.xyzw = asuint((tex2Dlod(g_rotationSampler, float4(asfloat(r0.xyxx).xy, 0.0f, (0.0f).xxxx.x)).yxzw)).xyzw;
        r0.xyzw = asuint((tex2Dlod(g_transformSampler, float4(asfloat(r0.xyxx).xy, 0.0f, (0.0f).xxxx.x)).xyzw)).xyzw;
        precise float4 fxo_shader_fxo_precise_910 = asfloat(r1.yxyy) * float4(0.0f, 1.0f, 0.0f, 0.0f);
        r2.xy = asuint((fxo_shader_fxo_precise_910)).xy;
        precise float4 fxo_shader_fxo_precise_1038 = mad(asfloat(r1.zyzz), float4(1.0f, 0.0f, 0.0f, 0.0f), (-asfloat(r2.xyxx)));
        r2.xy = asuint((fxo_shader_fxo_precise_1038)).xy;
        r0.w = asuint((dot(asfloat(r2.xyxx).xy, asfloat(r2.xyxx).xy).xxxx)).w;
        r0.w = asuint((rsqrt(asfloat(r0.wwww)))).w;
        precise float4 fxo_shader_fxo_precise_1320 = asfloat(r0.wwww) * asfloat(r2.yxyy);
        r2.xy = asuint((fxo_shader_fxo_precise_1320)).xy;
        r2.w = asuint((asfloat(r0.yyyy))).w;
        r2.z = asuint((asfloat(r1.xxxx))).z;
        r0.y = asuint((dot(v0.yzwy.xyz, asfloat(r2.yzwy).xyz).xxxx)).y;
        precise float4 fxo_shader_fxo_precise_1590 = asfloat(r0.yyyy) * float4(g_MVPMat[1][0], g_MVPMat[1][1], g_MVPMat[1][2], g_MVPMat[1][3]).xyzw;
        r3.xyzw = asuint((fxo_shader_fxo_precise_1590)).xyzw;
        r2.y = asuint((asfloat(r1.zzzz))).y;
        r1.z = asuint((asfloat(r0.xxxx))).z;
        r2.z = asuint((asfloat(r0.zzzz))).z;
        r0.x = asuint((dot(v0.yzwy.xyz, asfloat(r2.xyzx).xyz).xxxx)).x;
        r1.x = asuint(((1.0f).xxxx)).x;
        r0.y = asuint((dot(v0.xzwx.xyz, asfloat(r1.xyzx).xyz).xxxx)).y;
        precise float4 fxo_shader_fxo_precise_2068 = mad(asfloat(r0.yyyy), float4(g_MVPMat[0][0], g_MVPMat[0][1], g_MVPMat[0][2], g_MVPMat[0][3]).xyzw, asfloat(r3.xyzw));
        r1.xyzw = asuint((fxo_shader_fxo_precise_2068)).xyzw;
        precise float4 fxo_shader_fxo_precise_2273 = mad(asfloat(r0.xxxx), float4(g_MVPMat[2][0], g_MVPMat[2][1], g_MVPMat[2][2], g_MVPMat[2][3]).xyzw, asfloat(r1.xyzw));
        r0.xyzw = asuint((fxo_shader_fxo_precise_2273)).xyzw;
        precise float4 fxo_shader_fxo_precise_2478 = mad(v0.wwww, float4(g_MVPMat[3][0], g_MVPMat[3][1], g_MVPMat[3][2], g_MVPMat[3][3]).xyzw, asfloat(r0.xyzw));
        o0.xyzw = (fxo_shader_fxo_precise_2478).xyzw;
    }
    output.sv_position0 = o0.xyzw;
    return output;
}

PS_OUTPUT fxo_entry1(VS_OUTPUT input)
{
    PS_OUTPUT output;
    float4 v0 = 0;
    float4 o0 = 0;

    v0.xyzw = input.sv_position0;

    o0.x = (float4(g_edgeDrawerData, 0.0f, 0.0f, 0.0f).xxxx).x;
    output.sv_target0 = o0.x;
    return output;
}

technique Color < int renderType = 0; int channelType = 0; int skinned = 0; int instanced = 0; int dualUV = 0; >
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
            DepthAccess = ((g_edgeDrawerMode == 0) ? READ_WRITE : READ);
            DepthBias = ((g_useBias) ? ((g_reverseDepthEnable) ? 0.002 : -0.002) : 0.0);
            SlopeScaledDepthBias = 0.0;
            DepthFunc = ((g_reverseDepthEnable) ? ((g_edgeDrawerMode == 0) ? GREATER : ((g_edgeDrawerMode == 1) ? LEQUAL : ((g_edgeDrawerMode == 2) ? GREATER : LEQUAL))) : ((g_edgeDrawerMode == 0) ? LESS : ((g_edgeDrawerMode == 1) ? GEQUAL : ((g_edgeDrawerMode == 2) ? LESS : GEQUAL))));
            CullMode = CCW;
            FillMode = SOLID;
            StencilFunc = ((g_edgeDrawerMode == 0) ? ALWAYS : ((g_edgeDrawerMode == 1) ? NOTEQUAL : ((g_edgeDrawerMode == 2) ? DISABLE : ((g_edgeDrawerMode == 3) ? DISABLE : EQUAL))));
            StencilFail = KEEP;
            StencilDepthFail = KEEP;
            StencilPass = ((g_edgeDrawerMode == 0) ? REPLACE : KEEP);
            StencilRef = ((g_edgeDrawerMode == 0) ? 0 : ((g_edgeDrawerMode == 1) ? 0 : ((g_edgeDrawerMode == 2) ? 0 : ((g_edgeDrawerMode == 3) ? 0 : 8))));
            StencilMask = ((g_stencilUsageTerrain) ? ((g_edgeDrawerMode == 0) ? 176 : ((g_edgeDrawerMode == 1) ? 176 : ((g_edgeDrawerMode == 2) ? 176 : ((g_edgeDrawerMode == 3) ? 176 : 15)))) : ((g_edgeDrawerMode == 0) ? 160 : ((g_edgeDrawerMode == 1) ? 160 : ((g_edgeDrawerMode == 2) ? 160 : ((g_edgeDrawerMode == 3) ? 160 : 15)))));
            StencilWriteMask = ((g_edgeDrawerMode == 0) ? 255 : 0);
            ColorWriteMask0 = RED;
            ColorWriteMask1 = ALL;
            ColorWriteMask2 = ALL;
            ColorWriteMask3 = ALL;
            ColorWriteMask4 = NONE;
            MultisampleEnable = false;
            AlphaToCoverage = false;
        };
        VertexShader = compile vs_4_0 fxo_entry0(g_physicalTracks);
        PixelShader = compile ps_4_0 fxo_entry1();
    }
}

