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
bool dynamicObject < int exposed = 1; string name = "Dynamic Object"; string desc = "Whether this material should be treated as part of a dynamic object or not"; string groupName = "Material Settings.Params"; >;
bool applyOverlay < string name = "Apply overlay material"; string groupName = "Material Settings.Params"; >;
float4x4 g_world : World;
float4x4 g_prevWorld : PrevWorld;
float4x4 g_instancingStream[16] : InstancingStream;
int alphaReference < int exposed = 1; string name = "Reference Value"; string desc = "The alpha value cut-off value"; string groupName = "Material Settings.Alpha Test"; float4 range = {0, 255, 1, 0}; >;
bool g_useNormalPackDXT1 < int exposed = 1; string name = "Use Normal Map DXT1"; string groupName = "Material Settings.Params"; >;
float4 g_traceParams < int exposed = 1; string xName = "Trace Depth"; string yName = "Trace Dither Amount"; string zName = "Tiling"; string groupName = "Material Settings.Shading"; >;
bool g_enableTerrainBlending < int exposed = 1; string name = "Terrain Blending"; >;

// --- selection variables ($Selection) ---
selection bool g_reverseDepthEnable : ReverseDepthEnabled = false : [true, false];
selection bool g_writeGBufferVelocity : WriteGBufferVelocity = false : [true, false];
selection int g_shadowAlgo : ShadowAlgo = 0 : [0, 1, 2, 3];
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
selection bool alphaTestEnable < int exposed = 1; string name = "Enable"; string desc = "Whether an alpha test should be performed"; string groupName = "Material Settings.Alpha Test"; > = false : [true, false];
selection bool g_enableAO < int exposed = 1; string name = "Use Metallic as AO"; string desc = "Use metallic as baked AO"; string groupName = "Material Settings.Params"; > = false : [true, false];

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
Texture2D diffuseMap < int exposed = 1; string name = "Albedo Map"; string desc = "The albedo map for the material"; string groupName = "Texture Maps"; string fileFilter = "*_AM.png;*_AM.tga;*_AM.dds;*_BAM.dds"; >;
Texture2D normalMap < int exposed = 1; string name = "Normal Map"; string desc = "The normal map for the material"; string groupName = "Texture Maps"; string autoValue = "{diffuseMap}_ANM;{diffuseMap}_NM"; string fileFilter = "*_ANM.png;*_ANM.tga;*_ANM.dds;*_BANM.dds;*_NM.tga"; >;
Texture2D g_iceGlossMap < int exposed = 1; string name = "Ice Gloss Map"; string groupName = "Texture Maps"; >;
Texture2D snowMaskTex < int exposed = 1; string name = "Snow Mask Map"; string groupName = "Texture Maps"; >;
Texture2D snowMapTex < int exposed = 1; string name = "Snow Map"; string groupName = "Texture Maps"; >;

sampler albedoSmlSampler = sampler_state
{
    Texture = diffuseMap;
    SamplerState = SamplerState {
        AddressU = ((texAddressMode == 1) ? WRAP : ((texAddressMode == 2) ? MIRROR : CLAMP));
        AddressV = ((texAddressMode == 1) ? WRAP : ((texAddressMode == 2) ? MIRROR : CLAMP));
        AddressW = ((texAddressMode == 1) ? WRAP : ((texAddressMode == 2) ? MIRROR : CLAMP));
        MinFilter = g_minMagFilter;
        MagFilter = LINEAR;
        MipFilter = g_mipFilter;
        MaxAnisotropy = g_maxAnisotropy;
        MipLODBias = 0.0;
    };
};

sampler g_asmDemSampler = sampler_state
{
    Texture = g_asmDemTexture;
    SamplerState = SamplerState {
        AddressU = BORDER;
        AddressV = BORDER;
        AddressW = BORDER;
        MinFilter = POINT;
        MagFilter = POINT;
        MipFilter = POINT;
        MaxAnisotropy = 1;
        MipLODBias = 0.0;
    };
};

sampler g_asmIndexSampler = sampler_state
{
    Texture = g_asmIndexTexture;
    SamplerState = SamplerState {
        AddressU = BORDER;
        AddressV = BORDER;
        AddressW = BORDER;
        MinFilter = POINT;
        MagFilter = POINT;
        MipFilter = POINT;
        MaxAnisotropy = 1;
        MipLODBias = 0.0;
        BorderColor = 0;
    };
};

sampler g_iceGlossMapSmlSampler = sampler_state
{
    Texture = g_iceGlossMap;
    SamplerState = SamplerState {
        AddressU = WRAP;
        AddressV = WRAP;
        AddressW = WRAP;
        MinFilter = g_minMagFilter;
        MagFilter = LINEAR;
        MipFilter = g_mipFilter;
        MaxAnisotropy = g_maxAnisotropy;
        MipLODBias = 0.0;
    };
};

sampler normalSmlSampler = sampler_state
{
    Texture = normalMap;
    SamplerState = SamplerState {
        AddressU = ((texAddressMode == 1) ? WRAP : ((texAddressMode == 2) ? MIRROR : CLAMP));
        AddressV = ((texAddressMode == 1) ? WRAP : ((texAddressMode == 2) ? MIRROR : CLAMP));
        AddressW = ((texAddressMode == 1) ? WRAP : ((texAddressMode == 2) ? MIRROR : CLAMP));
        MinFilter = g_minMagFilter;
        MagFilter = LINEAR;
        MipFilter = g_mipFilter;
        MaxAnisotropy = g_maxAnisotropy;
        MipLODBias = 0.0;
    };
};

sampler g_snowMapSmlSampler = sampler_state
{
    Texture = snowMapTex;
    SamplerState = SamplerState {
        AddressU = WRAP;
        AddressV = WRAP;
        AddressW = WRAP;
        MinFilter = g_minMagFilter;
        MagFilter = LINEAR;
        MipFilter = g_mipFilter;
        MaxAnisotropy = g_maxAnisotropy;
        MipLODBias = 0.0;
    };
};

sampler g_snowMaskSmlSampler = sampler_state
{
    Texture = snowMaskTex;
    SamplerState = SamplerState {
        AddressU = WRAP;
        AddressV = WRAP;
        AddressW = WRAP;
        MinFilter = g_minMagFilter;
        MagFilter = LINEAR;
        MipFilter = g_mipFilter;
        MaxAnisotropy = g_maxAnisotropy;
        MipLODBias = 0.0;
    };
};

struct VS_OUTPUT
{
    float4 sv_position0 : SV_Position0;
    float3 texcoord1 : TEXCOORD1;
    float3 texcoord2 : TEXCOORD2;
    float3 texcoord3 : TEXCOORD3;
    float2 texcoord0 : TEXCOORD0;
    float4 texcoord4 : TEXCOORD4;
    float4 texcoord5 : TEXCOORD5;
    float4 texcoord7 : TEXCOORD7;
};

struct PS_OUTPUT
{
    float4 sv_target0 : SV_Target0;
    float4 sv_target1 : SV_Target1;
    float4 sv_target2 : SV_Target2;
    float4 sv_target3 : SV_Target3;
    float4 sv_target4 : SV_Target4;
};

struct VS_OUTPUT_1
{
    float4 sv_position0 : SV_Position0;
    float2 texcoord0 : TEXCOORD0;
    float4 texcoord1 : TEXCOORD1;
};

struct PS_OUTPUT_1
{
    float4 sv_target0 : SV_Target0;
};

struct VS_INPUT
{
    float4 position0 : POSITION0;
    uint normal0 : NORMAL0;
    uint binormal0 : BINORMAL0;
    uint tangent0 : TANGENT0;
    float2 texcoord0 : TEXCOORD0;
    float4 color0 : COLOR0;
};

struct VS_INPUT_1
{
    float4 position0 : POSITION0;
    uint normal0 : NORMAL0;
    uint binormal0 : BINORMAL0;
    uint tangent0 : TANGENT0;
    float2 texcoord0 : TEXCOORD0;
    float4 color0 : COLOR0;
    float texcoord4 : TEXCOORD4;
};

struct VS_INPUT_2
{
    float4 position0 : POSITION0;
    uint normal0 : NORMAL0;
    float2 texcoord0 : TEXCOORD0;
    float4 color0 : COLOR0;
};

struct VS_INPUT_3
{
    float4 position0 : POSITION0;
    uint normal0 : NORMAL0;
    float2 texcoord0 : TEXCOORD0;
    float4 color0 : COLOR0;
    float texcoord4 : TEXCOORD4;
};

VS_OUTPUT fxo_entry0(VS_INPUT input)
{
    VS_OUTPUT output;
    float4 v0 = 0;
    float4 v1 = 0;
    float4 v2 = 0;
    float4 v3 = 0;
    float4 v4 = 0;
    float4 v5 = 0;
    float4 o0 = 0;
    float4 o1 = 0;
    float4 o2 = 0;
    float4 o3 = 0;
    float4 o4 = 0;
    float4 o5 = 0;
    float4 o6 = 0;
    float4 o7 = 0;
    uint4 r0 = 0u;
    uint4 r1 = 0u;
    uint4 r2 = 0u;
    uint4 r3 = 0u;

    v0.xyzw = input.position0;
    v1.x = asfloat(input.normal0);
    v2.x = asfloat(input.binormal0);
    v3.x = asfloat(input.tangent0);
    v4.xy = input.texcoord0;
    v5.xyzw = input.color0;

    precise float4 fxo_shader_fxo_precise_0 = v0.yyyy * float4(g_world[1][0], g_world[1][1], g_world[1][2], g_world[1][3]).xyzx;
    r0.xyz = asuint((fxo_shader_fxo_precise_0)).xyz;
    precise float4 fxo_shader_fxo_precise_162 = mad(v0.xxxx, float4(g_world[0][0], g_world[0][1], g_world[0][2], g_world[0][3]).xyzx, asfloat(r0.xyzx));
    r0.xyz = asuint((fxo_shader_fxo_precise_162)).xyz;
    precise float4 fxo_shader_fxo_precise_350 = mad(v0.zzzz, float4(g_world[2][0], g_world[2][1], g_world[2][2], g_world[2][3]).xyzx, asfloat(r0.xyzx));
    r0.xyz = asuint((fxo_shader_fxo_precise_350)).xyz;
    precise float4 fxo_shader_fxo_precise_538 = asfloat(r0.xyzx) + float4(g_world[3][0], g_world[3][1], g_world[3][2], g_world[3][3]).xyzx;
    r0.xyz = asuint((fxo_shader_fxo_precise_538)).xyz;
    r1.y = (asuint(v1.xxxx) >> ((8u).xxxx & 31u)).y;
    r1.z = (asuint(v1.xxxx) >> ((16u).xxxx & 31u)).z;
    r1.xy = (r1.yzyy & uint4(255u, 255u, 0u, 0u)).xy;
    r1.yz = asuint((float4(r1.xxyx))).yz;
    r0.w = (asuint(v1.xxxx) & (255u).xxxx).w;
    r1.x = asuint((float4(r0.wwww))).x;
    precise float4 fxo_shader_fxo_precise_1002 = mad(asfloat(r1.xyzx), float4(0.007874016f, 0.007874016f, 0.007874016f, 0.0f), float4(-1.0f, -1.0f, -1.0f, 0.0f));
    r1.xyz = asuint((fxo_shader_fxo_precise_1002)).xyz;
    precise float4 fxo_shader_fxo_precise_1166 = asfloat(r1.yyyy) * float4(g_world[1][0], g_world[1][1], g_world[1][2], g_world[1][3]).xyzx;
    r2.xyz = asuint((fxo_shader_fxo_precise_1166)).xyz;
    precise float4 fxo_shader_fxo_precise_1343 = mad(asfloat(r1.xxxx), float4(g_world[0][0], g_world[0][1], g_world[0][2], g_world[0][3]).xyxz, asfloat(r2.xyxz));
    r1.xyw = asuint((fxo_shader_fxo_precise_1343)).xyw;
    precise float4 fxo_shader_fxo_precise_1542 = mad(asfloat(r1.zzzz), float4(g_world[2][0], g_world[2][1], g_world[2][2], g_world[2][3]).xyzx, asfloat(r1.xywx));
    r1.xyz = asuint((fxo_shader_fxo_precise_1542)).xyz;
    r0.w = asuint((dot(asfloat(r1.xyzx).xyz, asfloat(r1.xyzx).xyz).xxxx)).w;
    r0.w = asuint((rsqrt(asfloat(r0.wwww)))).w;
    precise float4 fxo_shader_fxo_precise_1866 = asfloat(r0.wwww) * asfloat(r1.xyzx);
    o1.xyz = (fxo_shader_fxo_precise_1866).xyz;
    precise float4 fxo_shader_fxo_precise_1980 = asfloat(r0.yyyy) * float4(g_jitteredViewProjMat[1][0], g_jitteredViewProjMat[1][1], g_jitteredViewProjMat[1][2], g_jitteredViewProjMat[1][3]).xyzw;
    r1.xyzw = asuint((fxo_shader_fxo_precise_1980)).xyzw;
    precise float4 fxo_shader_fxo_precise_2215 = mad(asfloat(r0.xxxx), float4(g_jitteredViewProjMat[0][0], g_jitteredViewProjMat[0][1], g_jitteredViewProjMat[0][2], g_jitteredViewProjMat[0][3]).xyzw, asfloat(r1.xyzw));
    r1.xyzw = asuint((fxo_shader_fxo_precise_2215)).xyzw;
    precise float4 fxo_shader_fxo_precise_2472 = mad(asfloat(r0.zzzz), float4(g_jitteredViewProjMat[2][0], g_jitteredViewProjMat[2][1], g_jitteredViewProjMat[2][2], g_jitteredViewProjMat[2][3]).xyzw, asfloat(r1.xyzw));
    r1.xyzw = asuint((fxo_shader_fxo_precise_2472)).xyzw;
    precise float4 fxo_shader_fxo_precise_2729 = asfloat(r1.xyzw) + float4(g_jitteredViewProjMat[3][0], g_jitteredViewProjMat[3][1], g_jitteredViewProjMat[3][2], g_jitteredViewProjMat[3][3]).xyzw;
    r1.xyzw = asuint((fxo_shader_fxo_precise_2729)).xyzw;
    r2.y = (asuint(v3.xxxx) >> ((8u).xxxx & 31u)).y;
    r2.z = (asuint(v3.xxxx) >> ((16u).xxxx & 31u)).z;
    r2.xy = (r2.yzyy & uint4(255u, 255u, 0u, 0u)).xy;
    r2.yz = asuint((float4(r2.xxyx))).yz;
    r0.w = (asuint(v3.xxxx) & (255u).xxxx).w;
    r2.x = asuint((float4(r0.wwww))).x;
    precise float4 fxo_shader_fxo_precise_3253 = mad(asfloat(r2.xyzx), float4(0.007874016f, 0.007874016f, 0.007874016f, 0.0f), float4(-1.0f, -1.0f, -1.0f, 0.0f));
    r2.xyz = asuint((fxo_shader_fxo_precise_3253)).xyz;
    precise float4 fxo_shader_fxo_precise_3423 = asfloat(r2.yyyy) * float4(g_world[1][0], g_world[1][1], g_world[1][2], g_world[1][3]).xyzx;
    r3.xyz = asuint((fxo_shader_fxo_precise_3423)).xyz;
    precise float4 fxo_shader_fxo_precise_3600 = mad(asfloat(r2.xxxx), float4(g_world[0][0], g_world[0][1], g_world[0][2], g_world[0][3]).xyxz, asfloat(r3.xyxz));
    r2.xyw = asuint((fxo_shader_fxo_precise_3600)).xyw;
    precise float4 fxo_shader_fxo_precise_3799 = mad(asfloat(r2.zzzz), float4(g_world[2][0], g_world[2][1], g_world[2][2], g_world[2][3]).xyzx, asfloat(r2.xywx));
    r2.xyz = asuint((fxo_shader_fxo_precise_3799)).xyz;
    r0.w = asuint((dot(asfloat(r2.xyzx).xyz, asfloat(r2.xyzx).xyz).xxxx)).w;
    r0.w = asuint((rsqrt(asfloat(r0.wwww)))).w;
    precise float4 fxo_shader_fxo_precise_4123 = asfloat(r0.wwww) * asfloat(r2.xyzx);
    o2.xyz = (fxo_shader_fxo_precise_4123).xyz;
    r2.y = (asuint(v2.xxxx) >> ((8u).xxxx & 31u)).y;
    r2.z = (asuint(v2.xxxx) >> ((16u).xxxx & 31u)).z;
    r2.xy = (r2.yzyy & uint4(255u, 255u, 0u, 0u)).xy;
    r2.yz = asuint((float4(r2.xxyx))).yz;
    r0.w = (asuint(v2.xxxx) & (255u).xxxx).w;
    r2.x = asuint((float4(r0.wwww))).x;
    precise float4 fxo_shader_fxo_precise_4526 = mad(asfloat(r2.xyzx), float4(0.007874016f, 0.007874016f, 0.007874016f, 0.0f), float4(-1.0f, -1.0f, -1.0f, 0.0f));
    r2.xyz = asuint((fxo_shader_fxo_precise_4526)).xyz;
    precise float4 fxo_shader_fxo_precise_4698 = asfloat(r2.yyyy) * float4(g_world[1][0], g_world[1][1], g_world[1][2], g_world[1][3]).xyzx;
    r3.xyz = asuint((fxo_shader_fxo_precise_4698)).xyz;
    precise float4 fxo_shader_fxo_precise_4875 = mad(asfloat(r2.xxxx), float4(g_world[0][0], g_world[0][1], g_world[0][2], g_world[0][3]).xyxz, asfloat(r3.xyxz));
    r2.xyw = asuint((fxo_shader_fxo_precise_4875)).xyw;
    precise float4 fxo_shader_fxo_precise_5074 = mad(asfloat(r2.zzzz), float4(g_world[2][0], g_world[2][1], g_world[2][2], g_world[2][3]).xyzx, asfloat(r2.xywx));
    r2.xyz = asuint((fxo_shader_fxo_precise_5074)).xyz;
    r0.w = asuint((dot(asfloat(r2.xyzx).xyz, asfloat(r2.xyzx).xyz).xxxx)).w;
    r0.w = asuint((rsqrt(asfloat(r0.wwww)))).w;
    precise float4 fxo_shader_fxo_precise_5398 = asfloat(r0.wwww) * asfloat(r2.xyzx);
    o3.xyz = (fxo_shader_fxo_precise_5398).xyz;
    if (asuint((float4(g_sunVisibility, asfloat(g_lightingQuality), asfloat((g_writeGBufferVelocityBranch) ? 0xffffffffu : 0u), asfloat((g_decalsBufferEnable) ? 0xffffffffu : 0u)).zzzz).x) != 0u) {
        precise float4 fxo_shader_fxo_precise_5710 = v0.yyyy * float4(g_prevWorld[1][0], g_prevWorld[1][1], g_prevWorld[1][2], g_prevWorld[1][3]).xyzx;
        r2.xyz = asuint((fxo_shader_fxo_precise_5710)).xyz;
        precise float4 fxo_shader_fxo_precise_5902 = mad(v0.xxxx, float4(g_prevWorld[0][0], g_prevWorld[0][1], g_prevWorld[0][2], g_prevWorld[0][3]).xyzx, asfloat(r2.xyzx));
        r2.xyz = asuint((fxo_shader_fxo_precise_5902)).xyz;
        precise float4 fxo_shader_fxo_precise_6116 = mad(v0.zzzz, float4(g_prevWorld[2][0], g_prevWorld[2][1], g_prevWorld[2][2], g_prevWorld[2][3]).xyzx, asfloat(r2.xyzx));
        r2.xyz = asuint((fxo_shader_fxo_precise_6116)).xyz;
        precise float4 fxo_shader_fxo_precise_6330 = asfloat(r2.xyzx) + float4(g_prevWorld[3][0], g_prevWorld[3][1], g_prevWorld[3][2], g_prevWorld[3][3]).xyzx;
        r2.xyz = asuint((fxo_shader_fxo_precise_6330)).xyz;
        precise float4 fxo_shader_fxo_precise_6531 = asfloat(r2.yyyy) * float4(g_reprojectionMat[1][0], g_reprojectionMat[1][1], g_reprojectionMat[1][2], g_reprojectionMat[1][3]).xywx;
        r3.xyz = asuint((fxo_shader_fxo_precise_6531)).xyz;
        precise float4 fxo_shader_fxo_precise_6756 = mad(asfloat(r2.xxxx), float4(g_reprojectionMat[0][0], g_reprojectionMat[0][1], g_reprojectionMat[0][2], g_reprojectionMat[0][3]).xyxw, asfloat(r3.xyxz));
        r2.xyw = asuint((fxo_shader_fxo_precise_6756)).xyw;
        precise float4 fxo_shader_fxo_precise_7003 = mad(asfloat(r2.zzzz), float4(g_reprojectionMat[2][0], g_reprojectionMat[2][1], g_reprojectionMat[2][2], g_reprojectionMat[2][3]).xywx, asfloat(r2.xywx));
        r2.xyz = asuint((fxo_shader_fxo_precise_7003)).xyz;
        precise float4 fxo_shader_fxo_precise_7250 = asfloat(r2.xyzx) + float4(g_reprojectionMat[3][0], g_reprojectionMat[3][1], g_reprojectionMat[3][2], g_reprojectionMat[3][3]).xywx;
        r2.xyz = asuint((fxo_shader_fxo_precise_7250)).xyz;
    }
    else {
        r2.xyz = asuint((float4(0.0f, 0.0f, 0.0f, 0.0f))).xyz;
    }
    o0.xyzw = (asfloat(r1.xyzw)).xyzw;
    o5.w = (asfloat(r1.wwww)).w;
    o5.xyz = (asfloat(r0.xyzx)).xyz;
    o6.xyz = (asfloat(r2.xyzx)).xyz;
    o6.w = ((0.0f).xxxx).w;
    o7.xyzw = (v5.xyzw).xyzw;
    o4.xy = (v4.xyxx).xy;
    output.sv_position0 = o0.xyzw;
    output.texcoord1 = o1.xyz;
    output.texcoord2 = o2.xyz;
    output.texcoord3 = o3.xyz;
    output.texcoord0 = o4.xy;
    output.texcoord4 = o5.xyzw;
    output.texcoord5 = o6.xyzw;
    output.texcoord7 = o7.xyzw;
    return output;
}

PS_OUTPUT fxo_entry1(VS_OUTPUT input, uniform bool fxo_selection0, uniform bool fxo_selection1, uniform bool fxo_selection2)
{
    PS_OUTPUT output;
    float4 v0 = 0;
    float4 v1 = 0;
    float4 v2 = 0;
    float4 v3 = 0;
    float4 v4 = 0;
    float4 v5 = 0;
    float4 v6 = 0;
    float4 v7 = 0;
    float4 o0 = 0;
    float4 o1 = 0;
    float4 o2 = 0;
    float4 o3 = 0;
    float4 o4 = 0;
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

    v0.xyzw = input.sv_position0;
    v1.xyz = input.texcoord1;
    v2.xyz = input.texcoord2;
    v3.xyz = input.texcoord3;
    v4.xy = input.texcoord0;
    v5.xyzw = input.texcoord4;
    v6.xyzw = input.texcoord5;
    v7.xyzw = input.texcoord7;

    precise float4 fxo_shader_fxo_precise_0 = float4(g_traceParams.x, g_traceParams.y, g_traceParams.z, g_traceParams.w).xxxx / float4(g_traceParams.x, g_traceParams.y, g_traceParams.z, g_traceParams.w).zzzz;
    r0.x = asuint((fxo_shader_fxo_precise_0)).x;
    precise float4 fxo_shader_fxo_precise_238 = v5.xxyz + (-float4(g_cameraPos.x, g_cameraPos.y, g_cameraPos.z, g_cameraPos.w).xxyz);
    r0.yzw = asuint((fxo_shader_fxo_precise_238)).yzw;
    r1.x = asuint((dot(asfloat(r0.yzwy).xyz, asfloat(r0.yzwy).xyz).xxxx)).x;
    r1.y = asuint((sqrt(asfloat(r1.xxxx)))).y;
    precise float4 fxo_shader_fxo_precise_531 = asfloat(r1.yyyy) + (-85.0f).xxxx;
    r1.y = asuint((fxo_shader_fxo_precise_531)).y;
    precise float4 fxo_shader_fxo_precise_641 = saturate(asfloat(r1.yyyy) * (0.01f).xxxx);
    r1.y = asuint((fxo_shader_fxo_precise_641)).y;
    r1.x = asuint((rsqrt(asfloat(r1.xxxx)))).x;
    precise float4 fxo_shader_fxo_precise_809 = asfloat(r0.yyzw) * asfloat(r1.xxxx);
    r0.yzw = asuint((fxo_shader_fxo_precise_809)).yzw;
    precise float4 fxo_shader_fxo_precise_929 = v4.xxyx * float4(g_traceParams.x, g_traceParams.y, g_traceParams.z, g_traceParams.w).zzzz;
    r1.xz = asuint((fxo_shader_fxo_precise_929)).xz;
    precise float4 fxo_shader_fxo_precise_1101 = asfloat(r1.xzxx) * float4(0.25f, 0.25f, 0.0f, 0.0f);
    r2.xy = asuint((fxo_shader_fxo_precise_1101)).xy;
    precise float4 fxo_shader_fxo_precise_1231 = asfloat(r1.xxxz) + asfloat(r1.xxxz);
    r2.zw = asuint((fxo_shader_fxo_precise_1231)).zw;
    r1.w = asuint((dot(v0.xyxx.xy, float4(0.06711056f, 0.00583715f, 0.0f, 0.0f).xy).xxxx)).w;
    r1.w = asuint((frac(asfloat(r1.wwww)))).w;
    precise float4 fxo_shader_fxo_precise_1474 = asfloat(r1.wwww) * (52.982918f).xxxx;
    r1.w = asuint((fxo_shader_fxo_precise_1474)).w;
    r1.w = asuint((frac(asfloat(r1.wwww)))).w;
    r3.xyzw = asuint((tex2D(normalSmlSampler, asfloat(r1.xzxx).xy).xyzw)).xyzw;
    r4.xyzw = asuint((tex2D(g_iceGlossMapSmlSampler, asfloat(r1.xzxx).xy).xyzw)).xyzw;
    r5.xyzw = asuint((tex2D(normalSmlSampler, asfloat(r2.xyxx).xy).xyzw)).xyzw;
    r6.xyzw = asuint((tex2D(albedoSmlSampler, asfloat(r2.xyxx).xy).xyzw)).xyzw;
    r7.xyzw = asuint((tex2D(g_iceGlossMapSmlSampler, asfloat(r2.xyxx).xy).xyzw)).xyzw;
    r2.xyzw = asuint((tex2D(g_snowMapSmlSampler, asfloat(r2.zwzz).xy).xyzw)).xyzw;
    r8.xyzw = asuint((tex2D(g_snowMaskSmlSampler, v4.xyxx.xy).xyzw)).xyzw;
    precise float4 fxo_shader_fxo_precise_2206 = asfloat(r2.wwww) + asfloat(r8.yyyy);
    r2.x = asuint((fxo_shader_fxo_precise_2206)).x;
    precise float4 fxo_shader_fxo_precise_2324 = asfloat(r2.xxxx) + (-1.0f).xxxx;
    r2.x = asuint((fxo_shader_fxo_precise_2324)).x;
    precise float4 fxo_shader_fxo_precise_2437 = saturate(asfloat(r2.xxxx) * (10.0f).xxxx);
    r2.x = asuint((fxo_shader_fxo_precise_2437)).x;
    precise float4 fxo_shader_fxo_precise_2560 = (-asfloat(r3.wwyw)) + asfloat(r5.wwyw);
    r3.xz = asuint((fxo_shader_fxo_precise_2560)).xz;
    precise float4 fxo_shader_fxo_precise_2683 = mad(asfloat(r1.yyyy), asfloat(r3.xzxx), asfloat(r3.wyww));
    r3.xy = asuint((fxo_shader_fxo_precise_2683)).xy;
    precise float4 fxo_shader_fxo_precise_2825 = asfloat(r2.wwwy) + (-asfloat(r3.xxxy));
    r2.yw = asuint((fxo_shader_fxo_precise_2825)).yw;
    precise float4 fxo_shader_fxo_precise_2948 = mad(asfloat(r2.xxxx), asfloat(r2.yyyw), asfloat(r3.xxxy));
    r2.yw = asuint((fxo_shader_fxo_precise_2948)).yw;
    precise float4 fxo_shader_fxo_precise_3090 = mad(asfloat(r2.yyyw), float4(0.0f, 2.0f, 0.0f, 2.0f), float4(0.0f, -1.0f, 0.0f, -1.0f));
    r2.yw = asuint((fxo_shader_fxo_precise_3090)).yw;
    r3.x = asuint((dot(asfloat(r2.ywyy).xy, asfloat(r2.ywyy).xy).xxxx)).x;
    r3.x = asuint((min(asfloat(r3.xxxx), (1.0f).xxxx))).x;
    precise float4 fxo_shader_fxo_precise_3394 = (-asfloat(r3.xxxx)) + (1.0f).xxxx;
    r3.x = asuint((fxo_shader_fxo_precise_3394)).x;
    r3.x = asuint((sqrt(asfloat(r3.xxxx)))).x;
    precise float4 fxo_shader_fxo_precise_3557 = asfloat(r2.wwww) * v3.xxyz;
    r3.yzw = asuint((fxo_shader_fxo_precise_3557)).yzw;
    precise float4 fxo_shader_fxo_precise_3670 = mad(asfloat(r2.yyyy), v2.xxyz, asfloat(r3.yyzw));
    r3.yzw = asuint((fxo_shader_fxo_precise_3670)).yzw;
    precise float4 fxo_shader_fxo_precise_3805 = mad(asfloat(r3.xxxx), v1.xyzx, asfloat(r3.yzwy));
    r3.xyz = asuint((fxo_shader_fxo_precise_3805)).xyz;
    r2.y = asuint((dot(asfloat(r3.xyzx).xyz, asfloat(r3.xyzx).xyz).xxxx)).y;
    r2.y = asuint((rsqrt(asfloat(r2.yyyy)))).y;
    precise float4 fxo_shader_fxo_precise_4065 = asfloat(r2.yyyy) * asfloat(r3.xyzx);
    r3.xyz = asuint((fxo_shader_fxo_precise_4065)).xyz;
    r2.y = asuint((dot(asfloat(r0.yzwy).xyz, asfloat(r3.xyzx).xyz).xxxx)).y;
    precise float4 fxo_shader_fxo_precise_4264 = mad((-asfloat(r2.yyyy)), asfloat(r2.yyyy), (1.0f).xxxx);
    r2.w = asuint((fxo_shader_fxo_precise_4264)).w;
    precise float4 fxo_shader_fxo_precise_4402 = mad((-asfloat(r2.wwww)), (0.443556f).xxxx, (1.0f).xxxx);
    r2.w = asuint((fxo_shader_fxo_precise_4402)).w;
    r3.w = asuint((sqrt(asfloat(r2.wwww)))).w;
    precise float4 fxo_shader_fxo_precise_4582 = mad(asfloat(r2.yyyy), (0.666f).xxxx, asfloat(r3.wwww));
    r2.y = asuint((fxo_shader_fxo_precise_4582)).y;
    r2.w = asuint((asfloat((asfloat(r2.wwww) >= (0.0f).xxxx) ? 0xffffffffu : 0u))).w;
    precise float4 fxo_shader_fxo_precise_4803 = asfloat(r3.xxyz) * asfloat(r2.yyyy);
    r4.xzw = asuint((fxo_shader_fxo_precise_4803)).xzw;
    precise float4 fxo_shader_fxo_precise_4925 = mad(asfloat(r0.yyzw), float4(0.0f, 0.666f, 0.666f, 0.666f), (-asfloat(r4.xxzw)));
    r0.yzw = asuint((fxo_shader_fxo_precise_4925)).yzw;
    r0.yzw = (r0.yyzw & r2.wwww).yzw;
    precise float4 fxo_shader_fxo_precise_5124 = asfloat(r0.xxxx) * asfloat(r0.yzwy);
    r0.xyz = asuint((fxo_shader_fxo_precise_5124)).xyz;
    r5.x = asuint((dot(v2.xyzx.xyz, asfloat(r0.xyzx).xyz).xxxx)).x;
    r5.y = asuint((dot(v3.xyzx.xyz, asfloat(r0.xyzx).xyz).xxxx)).y;
    precise float4 fxo_shader_fxo_precise_5382 = asfloat(r5.xyxx) * float4(-0.5f, 0.5f, 0.0f, 0.0f);
    r0.xy = asuint((fxo_shader_fxo_precise_5382)).xy;
    r8.w = asuint(((1.0f).xxxx)).w;
    r9.xyzw = asuint((float4(0.0f, 0.0f, 0.0f, 0.0f))).xyzw;
    r0.z = asuint(((asfloat(2u)).xxxx)).z;
    while (true) {
        r0.w = asuint((asfloat((asint(asfloat(r0.zzzz)) < asint((0.0f).xxxx)) ? 0xffffffffu : 0u))).w;
        if (asuint((asfloat(r0.wwww)).x) != 0u) {
            break;
        }
        r0.w = asuint((float4(asint(r0.zzzz)))).w;
        precise float4 fxo_shader_fxo_precise_5901 = mad((-asfloat(r1.wwww)), float4(g_traceParams.x, g_traceParams.y, g_traceParams.z, g_traceParams.w).yyyy, asfloat(r0.wwww));
        r2.y = asuint((fxo_shader_fxo_precise_5901)).y;
        r2.y = asuint((max(asfloat(r2.yyyy), (0.0f).xxxx))).y;
        precise float4 fxo_shader_fxo_precise_6178 = mad((-asfloat(r2.yyyy)), asfloat(r0.xxxy), asfloat(r1.xxxz));
        r2.yw = asuint((fxo_shader_fxo_precise_6178)).yw;
        r10.xyzw = asuint((tex2D(albedoSmlSampler, asfloat(r2.ywyy).xy).xyzw)).xyzw;
        r8.xyz = asuint((asfloat(r10.xyzx))).xyz;
        precise float4 fxo_shader_fxo_precise_6466 = asfloat(r8.xyzw) + (-asfloat(r9.xyzw));
        r11.xyzw = asuint((fxo_shader_fxo_precise_6466)).xyzw;
        precise float4 fxo_shader_fxo_precise_6602 = mad(asfloat(r10.wwww), asfloat(r11.xyzw), asfloat(r9.xyzw));
        r9.xyzw = asuint((fxo_shader_fxo_precise_6602)).xyzw;
        precise float4 fxo_shader_fxo_precise_6758 = asfloat(r0.wwww) + (-1.0f).xxxx;
        r0.w = asuint((fxo_shader_fxo_precise_6758)).w;
        r0.z = asuint((asfloat(int4(asfloat(r0.wwww))))).z;
    }
    precise float4 fxo_shader_fxo_precise_6945 = asfloat(r9.xyzx) / asfloat(r9.wwww);
    r0.xyz = asuint((fxo_shader_fxo_precise_6945)).xyz;
    precise float4 fxo_shader_fxo_precise_7067 = (-asfloat(r0.xxyz)) + asfloat(r6.xxyz);
    r1.xzw = asuint((fxo_shader_fxo_precise_7067)).xzw;
    precise float4 fxo_shader_fxo_precise_7192 = mad(asfloat(r1.yyyy), asfloat(r1.xxzw), asfloat(r0.xxyz));
    r1.xzw = asuint((fxo_shader_fxo_precise_7192)).xzw;
    precise float4 fxo_shader_fxo_precise_7336 = (-asfloat(r4.yyyy)) + asfloat(r7.yyyy);
    r0.w = asuint((fxo_shader_fxo_precise_7336)).w;
    precise float4 fxo_shader_fxo_precise_7457 = mad(asfloat(r1.yyyy), asfloat(r0.wwww), asfloat(r4.yyyy));
    r0.w = asuint((fxo_shader_fxo_precise_7457)).w;
    precise float4 fxo_shader_fxo_precise_7597 = mad(v4.xxxy, float4(g_traceParams.x, g_traceParams.y, g_traceParams.z, g_traceParams.w).zzzz, float4(0.0f, 0.5f, 0.0f, 0.5f));
    r2.yw = asuint((fxo_shader_fxo_precise_7597)).yw;
    precise float4 fxo_shader_fxo_precise_7807 = mad((-asfloat(r5.xxxy)), float4(0.0f, -2.0f, 0.0f, 2.0f), asfloat(r2.yyyw));
    r2.yw = asuint((fxo_shader_fxo_precise_7807)).yw;
    r4.xyzw = asuint((tex2D(g_iceGlossMapSmlSampler, asfloat(r2.ywyy).xy).xyzw)).xyzw;
    precise float4 fxo_shader_fxo_precise_8053 = mad(asfloat(r4.xxxx), asfloat(r0.xyzx), asfloat(r1.xzwx));
    r0.xyz = asuint((fxo_shader_fxo_precise_8053)).xyz;
    precise float4 fxo_shader_fxo_precise_8197 = (-asfloat(r0.xyzx)) + float4(0.9f, 0.9f, 0.9f, 0.0f);
    r1.xyz = asuint((fxo_shader_fxo_precise_8197)).xyz;
    precise float4 fxo_shader_fxo_precise_8336 = mad(asfloat(r2.xxxx), asfloat(r1.xyzx), asfloat(r0.xyzx));
    o2.xyz = (fxo_shader_fxo_precise_8336).xyz;
    precise float4 fxo_shader_fxo_precise_8472 = asfloat(r2.zzzz) + (-1.0f).xxxx;
    r0.x = asuint((fxo_shader_fxo_precise_8472)).x;
    precise float4 fxo_shader_fxo_precise_8585 = mad(asfloat(r2.xxxx), asfloat(r0.xxxx), (1.0f).xxxx);
    r0.x = asuint((fxo_shader_fxo_precise_8585)).x;
    precise float4 fxo_shader_fxo_precise_8720 = mad(asfloat(r2.xxxx), (-asfloat(r0.wwww)), asfloat(r0.wwww));
    o0.y = (fxo_shader_fxo_precise_8720).y;
    precise float4 fxo_shader_fxo_precise_8855 = (-asfloat(r0.xxxx)) + (1.0f).xxxx;
    o1.w = (fxo_shader_fxo_precise_8855).w;
    if (fxo_selection2 == true) {
        precise float4 fxo_shader_fxo_precise_8963 = v6.xyxx / v6.zzzz;
        r0.xy = asuint((fxo_shader_fxo_precise_8963)).xy;
        precise float4 fxo_shader_fxo_precise_9065 = mad(v0.xyxx, float4(g_TAAParams.x, g_TAAParams.y, g_TAAParams.z, g_TAAParams.w).zwzz, (-asfloat(r0.xyxx)));
        o3.xy = (fxo_shader_fxo_precise_9065).xy;
        precise float4 fxo_shader_fxo_precise_9248 = mad(asfloat(r3.xyzx), float4(0.5f, 0.5f, 0.5f, 0.0f), float4(0.5f, 0.5f, 0.5f, 0.0f));
        o1.xyz = (fxo_shader_fxo_precise_9248).xyz;
    }
    else {
        precise float4 fxo_shader_fxo_precise_8963 = mad(asfloat(r3.xyzx), float4(0.5f, 0.5f, 0.5f, 0.0f), float4(0.5f, 0.5f, 0.5f, 0.0f));
        o1.xyz = (fxo_shader_fxo_precise_8963).xyz;
    }
    r0.xy = asuint((asuint(float4(g_FSQuadTCAdjust.x, g_FSQuadTCAdjust.y, asfloat((dynamicObject) ? 0xffffffffu : 0u), asfloat((applyOverlay) ? 0xffffffffu : 0u)).zzzz) != 0u ? float4(5.0f, 133.0f, 0.0f, 0.0f) : float4(4.0f, 132.0f, 0.0f, 0.0f))).xy;
    r0.x = asuint((asuint(float4(g_FSQuadTCAdjust.x, g_FSQuadTCAdjust.y, asfloat((dynamicObject) ? 0xffffffffu : 0u), asfloat((applyOverlay) ? 0xffffffffu : 0u)).wwww) != 0u ? asfloat(r0.yyyy) : asfloat(r0.xxxx))).x;
    if (fxo_selection2 == true) {
        precise float4 fxo_shader_fxo_precise_9876 = asfloat(r0.xxxx) + (64.0f).xxxx;
        r0.y = asuint((fxo_shader_fxo_precise_9876)).y;
    }
    else {
        precise float4 fxo_shader_fxo_precise_9591 = asfloat(r0.xxxx) + (64.0f).xxxx;
        r0.y = asuint((fxo_shader_fxo_precise_9591)).y;
    }
    r0.x = asuint((asuint(float4(asfloat((g_enableTerrainBlending) ? 0xffffffffu : 0u), 0.0f, 0.0f, 0.0f).xxxx) != 0u ? asfloat(r0.yyyy) : asfloat(r0.xxxx))).x;
    if (fxo_selection2 == true) {
        precise float4 fxo_shader_fxo_precise_10150 = asfloat(r0.xxxx) * (0.003921569f).xxxx;
        o0.w = (fxo_shader_fxo_precise_10150).w;
    }
    else {
        precise float4 fxo_shader_fxo_precise_9865 = asfloat(r0.xxxx) * (0.003921569f).xxxx;
        o0.w = (fxo_shader_fxo_precise_9865).w;
    }
    o0.xz = (float4(0.23529412f, 0.0f, 0.0f, 0.0f)).xz;
    o2.w = ((0.0f).xxxx).w;
    if (fxo_selection2 == true) {
        o3.zw = (float4(0.0f, 0.0f, 0.0f, 0.0f)).zw;
    }
    else {
        o3.xyzw = (float4(0.0f, 0.0f, 0.0f, 0.0f)).xyzw;
    }
    o4.xyzw = (float4(0.0f, 0.0f, 0.0f, 0.0f)).xyzw;
    output.sv_target0 = o0.xyzw;
    output.sv_target1 = o1.xyzw;
    output.sv_target2 = o2.xyzw;
    output.sv_target3 = o3.xyzw;
    output.sv_target4 = o4.xyzw;
    return output;
}

VS_OUTPUT fxo_entry2(VS_INPUT_1 input)
{
    VS_OUTPUT output;
    float4 v0 = 0;
    float4 v1 = 0;
    float4 v2 = 0;
    float4 v3 = 0;
    float4 v4 = 0;
    float4 v5 = 0;
    float4 v6 = 0;
    float4 o0 = 0;
    float4 o1 = 0;
    float4 o2 = 0;
    float4 o3 = 0;
    float4 o4 = 0;
    float4 o5 = 0;
    float4 o6 = 0;
    float4 o7 = 0;
    uint4 r0 = 0u;
    uint4 r1 = 0u;
    uint4 r2 = 0u;
    uint4 r3 = 0u;
    uint4 r4 = 0u;
    float4 fxo_shader_fxo_cb_0[76];
    fxo_shader_fxo_cb_0[0] = float4(g_FSQuadTCAdjust.x, g_FSQuadTCAdjust.y, asfloat((dynamicObject) ? 0xffffffffu : 0u), asfloat((applyOverlay) ? 0xffffffffu : 0u));
    fxo_shader_fxo_cb_0[1] = float4(g_world[0][0], g_world[0][1], g_world[0][2], g_world[0][3]);
    fxo_shader_fxo_cb_0[2] = float4(g_world[1][0], g_world[1][1], g_world[1][2], g_world[1][3]);
    fxo_shader_fxo_cb_0[3] = float4(g_world[2][0], g_world[2][1], g_world[2][2], g_world[2][3]);
    fxo_shader_fxo_cb_0[4] = float4(g_world[3][0], g_world[3][1], g_world[3][2], g_world[3][3]);
    fxo_shader_fxo_cb_0[5] = float4(g_prevWorld[0][0], g_prevWorld[0][1], g_prevWorld[0][2], g_prevWorld[0][3]);
    fxo_shader_fxo_cb_0[6] = float4(g_prevWorld[1][0], g_prevWorld[1][1], g_prevWorld[1][2], g_prevWorld[1][3]);
    fxo_shader_fxo_cb_0[7] = float4(g_prevWorld[2][0], g_prevWorld[2][1], g_prevWorld[2][2], g_prevWorld[2][3]);
    fxo_shader_fxo_cb_0[8] = float4(g_prevWorld[3][0], g_prevWorld[3][1], g_prevWorld[3][2], g_prevWorld[3][3]);
    fxo_shader_fxo_cb_0[9] = float4(g_instancingStream[0][0][0], g_instancingStream[0][0][1], g_instancingStream[0][0][2], g_instancingStream[0][0][3]);
    fxo_shader_fxo_cb_0[10] = float4(g_instancingStream[0][1][0], g_instancingStream[0][1][1], g_instancingStream[0][1][2], g_instancingStream[0][1][3]);
    fxo_shader_fxo_cb_0[11] = float4(g_instancingStream[0][2][0], g_instancingStream[0][2][1], g_instancingStream[0][2][2], g_instancingStream[0][2][3]);
    fxo_shader_fxo_cb_0[12] = float4(g_instancingStream[0][3][0], g_instancingStream[0][3][1], g_instancingStream[0][3][2], g_instancingStream[0][3][3]);
    fxo_shader_fxo_cb_0[13] = float4(g_instancingStream[1][0][0], g_instancingStream[1][0][1], g_instancingStream[1][0][2], g_instancingStream[1][0][3]);
    fxo_shader_fxo_cb_0[14] = float4(g_instancingStream[1][1][0], g_instancingStream[1][1][1], g_instancingStream[1][1][2], g_instancingStream[1][1][3]);
    fxo_shader_fxo_cb_0[15] = float4(g_instancingStream[1][2][0], g_instancingStream[1][2][1], g_instancingStream[1][2][2], g_instancingStream[1][2][3]);
    fxo_shader_fxo_cb_0[16] = float4(g_instancingStream[1][3][0], g_instancingStream[1][3][1], g_instancingStream[1][3][2], g_instancingStream[1][3][3]);
    fxo_shader_fxo_cb_0[17] = float4(g_instancingStream[2][0][0], g_instancingStream[2][0][1], g_instancingStream[2][0][2], g_instancingStream[2][0][3]);
    fxo_shader_fxo_cb_0[18] = float4(g_instancingStream[2][1][0], g_instancingStream[2][1][1], g_instancingStream[2][1][2], g_instancingStream[2][1][3]);
    fxo_shader_fxo_cb_0[19] = float4(g_instancingStream[2][2][0], g_instancingStream[2][2][1], g_instancingStream[2][2][2], g_instancingStream[2][2][3]);
    fxo_shader_fxo_cb_0[20] = float4(g_instancingStream[2][3][0], g_instancingStream[2][3][1], g_instancingStream[2][3][2], g_instancingStream[2][3][3]);
    fxo_shader_fxo_cb_0[21] = float4(g_instancingStream[3][0][0], g_instancingStream[3][0][1], g_instancingStream[3][0][2], g_instancingStream[3][0][3]);
    fxo_shader_fxo_cb_0[22] = float4(g_instancingStream[3][1][0], g_instancingStream[3][1][1], g_instancingStream[3][1][2], g_instancingStream[3][1][3]);
    fxo_shader_fxo_cb_0[23] = float4(g_instancingStream[3][2][0], g_instancingStream[3][2][1], g_instancingStream[3][2][2], g_instancingStream[3][2][3]);
    fxo_shader_fxo_cb_0[24] = float4(g_instancingStream[3][3][0], g_instancingStream[3][3][1], g_instancingStream[3][3][2], g_instancingStream[3][3][3]);
    fxo_shader_fxo_cb_0[25] = float4(g_instancingStream[4][0][0], g_instancingStream[4][0][1], g_instancingStream[4][0][2], g_instancingStream[4][0][3]);
    fxo_shader_fxo_cb_0[26] = float4(g_instancingStream[4][1][0], g_instancingStream[4][1][1], g_instancingStream[4][1][2], g_instancingStream[4][1][3]);
    fxo_shader_fxo_cb_0[27] = float4(g_instancingStream[4][2][0], g_instancingStream[4][2][1], g_instancingStream[4][2][2], g_instancingStream[4][2][3]);
    fxo_shader_fxo_cb_0[28] = float4(g_instancingStream[4][3][0], g_instancingStream[4][3][1], g_instancingStream[4][3][2], g_instancingStream[4][3][3]);
    fxo_shader_fxo_cb_0[29] = float4(g_instancingStream[5][0][0], g_instancingStream[5][0][1], g_instancingStream[5][0][2], g_instancingStream[5][0][3]);
    fxo_shader_fxo_cb_0[30] = float4(g_instancingStream[5][1][0], g_instancingStream[5][1][1], g_instancingStream[5][1][2], g_instancingStream[5][1][3]);
    fxo_shader_fxo_cb_0[31] = float4(g_instancingStream[5][2][0], g_instancingStream[5][2][1], g_instancingStream[5][2][2], g_instancingStream[5][2][3]);
    fxo_shader_fxo_cb_0[32] = float4(g_instancingStream[5][3][0], g_instancingStream[5][3][1], g_instancingStream[5][3][2], g_instancingStream[5][3][3]);
    fxo_shader_fxo_cb_0[33] = float4(g_instancingStream[6][0][0], g_instancingStream[6][0][1], g_instancingStream[6][0][2], g_instancingStream[6][0][3]);
    fxo_shader_fxo_cb_0[34] = float4(g_instancingStream[6][1][0], g_instancingStream[6][1][1], g_instancingStream[6][1][2], g_instancingStream[6][1][3]);
    fxo_shader_fxo_cb_0[35] = float4(g_instancingStream[6][2][0], g_instancingStream[6][2][1], g_instancingStream[6][2][2], g_instancingStream[6][2][3]);
    fxo_shader_fxo_cb_0[36] = float4(g_instancingStream[6][3][0], g_instancingStream[6][3][1], g_instancingStream[6][3][2], g_instancingStream[6][3][3]);
    fxo_shader_fxo_cb_0[37] = float4(g_instancingStream[7][0][0], g_instancingStream[7][0][1], g_instancingStream[7][0][2], g_instancingStream[7][0][3]);
    fxo_shader_fxo_cb_0[38] = float4(g_instancingStream[7][1][0], g_instancingStream[7][1][1], g_instancingStream[7][1][2], g_instancingStream[7][1][3]);
    fxo_shader_fxo_cb_0[39] = float4(g_instancingStream[7][2][0], g_instancingStream[7][2][1], g_instancingStream[7][2][2], g_instancingStream[7][2][3]);
    fxo_shader_fxo_cb_0[40] = float4(g_instancingStream[7][3][0], g_instancingStream[7][3][1], g_instancingStream[7][3][2], g_instancingStream[7][3][3]);
    fxo_shader_fxo_cb_0[41] = float4(g_instancingStream[8][0][0], g_instancingStream[8][0][1], g_instancingStream[8][0][2], g_instancingStream[8][0][3]);
    fxo_shader_fxo_cb_0[42] = float4(g_instancingStream[8][1][0], g_instancingStream[8][1][1], g_instancingStream[8][1][2], g_instancingStream[8][1][3]);
    fxo_shader_fxo_cb_0[43] = float4(g_instancingStream[8][2][0], g_instancingStream[8][2][1], g_instancingStream[8][2][2], g_instancingStream[8][2][3]);
    fxo_shader_fxo_cb_0[44] = float4(g_instancingStream[8][3][0], g_instancingStream[8][3][1], g_instancingStream[8][3][2], g_instancingStream[8][3][3]);
    fxo_shader_fxo_cb_0[45] = float4(g_instancingStream[9][0][0], g_instancingStream[9][0][1], g_instancingStream[9][0][2], g_instancingStream[9][0][3]);
    fxo_shader_fxo_cb_0[46] = float4(g_instancingStream[9][1][0], g_instancingStream[9][1][1], g_instancingStream[9][1][2], g_instancingStream[9][1][3]);
    fxo_shader_fxo_cb_0[47] = float4(g_instancingStream[9][2][0], g_instancingStream[9][2][1], g_instancingStream[9][2][2], g_instancingStream[9][2][3]);
    fxo_shader_fxo_cb_0[48] = float4(g_instancingStream[9][3][0], g_instancingStream[9][3][1], g_instancingStream[9][3][2], g_instancingStream[9][3][3]);
    fxo_shader_fxo_cb_0[49] = float4(g_instancingStream[10][0][0], g_instancingStream[10][0][1], g_instancingStream[10][0][2], g_instancingStream[10][0][3]);
    fxo_shader_fxo_cb_0[50] = float4(g_instancingStream[10][1][0], g_instancingStream[10][1][1], g_instancingStream[10][1][2], g_instancingStream[10][1][3]);
    fxo_shader_fxo_cb_0[51] = float4(g_instancingStream[10][2][0], g_instancingStream[10][2][1], g_instancingStream[10][2][2], g_instancingStream[10][2][3]);
    fxo_shader_fxo_cb_0[52] = float4(g_instancingStream[10][3][0], g_instancingStream[10][3][1], g_instancingStream[10][3][2], g_instancingStream[10][3][3]);
    fxo_shader_fxo_cb_0[53] = float4(g_instancingStream[11][0][0], g_instancingStream[11][0][1], g_instancingStream[11][0][2], g_instancingStream[11][0][3]);
    fxo_shader_fxo_cb_0[54] = float4(g_instancingStream[11][1][0], g_instancingStream[11][1][1], g_instancingStream[11][1][2], g_instancingStream[11][1][3]);
    fxo_shader_fxo_cb_0[55] = float4(g_instancingStream[11][2][0], g_instancingStream[11][2][1], g_instancingStream[11][2][2], g_instancingStream[11][2][3]);
    fxo_shader_fxo_cb_0[56] = float4(g_instancingStream[11][3][0], g_instancingStream[11][3][1], g_instancingStream[11][3][2], g_instancingStream[11][3][3]);
    fxo_shader_fxo_cb_0[57] = float4(g_instancingStream[12][0][0], g_instancingStream[12][0][1], g_instancingStream[12][0][2], g_instancingStream[12][0][3]);
    fxo_shader_fxo_cb_0[58] = float4(g_instancingStream[12][1][0], g_instancingStream[12][1][1], g_instancingStream[12][1][2], g_instancingStream[12][1][3]);
    fxo_shader_fxo_cb_0[59] = float4(g_instancingStream[12][2][0], g_instancingStream[12][2][1], g_instancingStream[12][2][2], g_instancingStream[12][2][3]);
    fxo_shader_fxo_cb_0[60] = float4(g_instancingStream[12][3][0], g_instancingStream[12][3][1], g_instancingStream[12][3][2], g_instancingStream[12][3][3]);
    fxo_shader_fxo_cb_0[61] = float4(g_instancingStream[13][0][0], g_instancingStream[13][0][1], g_instancingStream[13][0][2], g_instancingStream[13][0][3]);
    fxo_shader_fxo_cb_0[62] = float4(g_instancingStream[13][1][0], g_instancingStream[13][1][1], g_instancingStream[13][1][2], g_instancingStream[13][1][3]);
    fxo_shader_fxo_cb_0[63] = float4(g_instancingStream[13][2][0], g_instancingStream[13][2][1], g_instancingStream[13][2][2], g_instancingStream[13][2][3]);
    fxo_shader_fxo_cb_0[64] = float4(g_instancingStream[13][3][0], g_instancingStream[13][3][1], g_instancingStream[13][3][2], g_instancingStream[13][3][3]);
    fxo_shader_fxo_cb_0[65] = float4(g_instancingStream[14][0][0], g_instancingStream[14][0][1], g_instancingStream[14][0][2], g_instancingStream[14][0][3]);
    fxo_shader_fxo_cb_0[66] = float4(g_instancingStream[14][1][0], g_instancingStream[14][1][1], g_instancingStream[14][1][2], g_instancingStream[14][1][3]);
    fxo_shader_fxo_cb_0[67] = float4(g_instancingStream[14][2][0], g_instancingStream[14][2][1], g_instancingStream[14][2][2], g_instancingStream[14][2][3]);
    fxo_shader_fxo_cb_0[68] = float4(g_instancingStream[14][3][0], g_instancingStream[14][3][1], g_instancingStream[14][3][2], g_instancingStream[14][3][3]);
    fxo_shader_fxo_cb_0[69] = float4(g_instancingStream[15][0][0], g_instancingStream[15][0][1], g_instancingStream[15][0][2], g_instancingStream[15][0][3]);
    fxo_shader_fxo_cb_0[70] = float4(g_instancingStream[15][1][0], g_instancingStream[15][1][1], g_instancingStream[15][1][2], g_instancingStream[15][1][3]);
    fxo_shader_fxo_cb_0[71] = float4(g_instancingStream[15][2][0], g_instancingStream[15][2][1], g_instancingStream[15][2][2], g_instancingStream[15][2][3]);
    fxo_shader_fxo_cb_0[72] = float4(g_instancingStream[15][3][0], g_instancingStream[15][3][1], g_instancingStream[15][3][2], g_instancingStream[15][3][3]);
    fxo_shader_fxo_cb_0[73] = float4(asfloat(alphaReference), asfloat((g_useNormalPackDXT1) ? 0xffffffffu : 0u), 0.0f, 0.0f);
    fxo_shader_fxo_cb_0[74] = float4(g_traceParams.x, g_traceParams.y, g_traceParams.z, g_traceParams.w);
    fxo_shader_fxo_cb_0[75] = float4(asfloat((g_enableTerrainBlending) ? 0xffffffffu : 0u), 0.0f, 0.0f, 0.0f);

    v0.xyzw = input.position0;
    v1.x = asfloat(input.normal0);
    v2.x = asfloat(input.binormal0);
    v3.x = asfloat(input.tangent0);
    v4.xy = input.texcoord0;
    v5.xyzw = input.color0;
    v6.x = input.texcoord4;

    r0.x = asuint((asfloat(uint4(v6.xxxx)))).x;
    r0.x = (r0.xxxx << ((2u).xxxx & 31u)).x;
    r0.y = asuint((asfloat(((0.5f).xxxx == fxo_shader_fxo_cb_0[(12 + asuint((asfloat(r0.xxxx)).x))].wwww) ? 0xffffffffu : 0u))).y;
    r1.xyz = asuint((v0.xyzx)).xyz;
    r1.w = asuint(((1.0f).xxxx)).w;
    r2.x = asuint((dot(fxo_shader_fxo_cb_0[(9 + asuint((asfloat(r0.xxxx)).x))].xyzw.xyzw, asfloat(r1.xyzw).xyzw).xxxx)).x;
    r2.y = asuint((dot(fxo_shader_fxo_cb_0[(10 + asuint((asfloat(r0.xxxx)).x))].xyzw.xyzw, asfloat(r1.xyzw).xyzw).xxxx)).y;
    r2.z = asuint((dot(fxo_shader_fxo_cb_0[(11 + asuint((asfloat(r0.xxxx)).x))].xyzw.xyzw, asfloat(r1.xyzw).xyzw).xxxx)).z;
    r1.y = (asuint(v1.xxxx) >> ((8u).xxxx & 31u)).y;
    r1.z = (asuint(v1.xxxx) >> ((16u).xxxx & 31u)).z;
    r0.zw = (r1.yyyz & uint4(0u, 0u, 255u, 255u)).zw;
    r1.yz = asuint((float4(r0.zzwz))).yz;
    r0.z = (asuint(v1.xxxx) & (255u).xxxx).z;
    r1.x = asuint((float4(r0.zzzz))).x;
    precise float4 fxo_shader_fxo_precise_914 = mad(asfloat(r1.xyzx), float4(0.007874016f, 0.007874016f, 0.007874016f, 0.0f), float4(-1.0f, -1.0f, -1.0f, 0.0f));
    r1.xyz = asuint((fxo_shader_fxo_precise_914)).xyz;
    r3.x = asuint((dot(fxo_shader_fxo_cb_0[(9 + asuint((asfloat(r0.xxxx)).x))].xyzx.xyz, asfloat(r1.xyzx).xyz).xxxx)).x;
    r3.y = asuint((dot(fxo_shader_fxo_cb_0[(10 + asuint((asfloat(r0.xxxx)).x))].xyzx.xyz, asfloat(r1.xyzx).xyz).xxxx)).y;
    r3.z = asuint((dot(fxo_shader_fxo_cb_0[(11 + asuint((asfloat(r0.xxxx)).x))].xyzx.xyz, asfloat(r1.xyzx).xyz).xxxx)).z;
    r0.z = asuint((dot(asfloat(r3.xyzx).xyz, asfloat(r3.xyzx).xyz).xxxx)).z;
    r0.z = asuint((rsqrt(asfloat(r0.zzzz)))).z;
    precise float4 fxo_shader_fxo_precise_1536 = asfloat(r0.zzzz) * asfloat(r3.xyzx);
    o1.xyz = (fxo_shader_fxo_precise_1536).xyz;
    precise float4 fxo_shader_fxo_precise_1650 = asfloat(r2.yyyy) * float4(g_jitteredViewProjMat[1][0], g_jitteredViewProjMat[1][1], g_jitteredViewProjMat[1][2], g_jitteredViewProjMat[1][3]).xyzw;
    r1.xyzw = asuint((fxo_shader_fxo_precise_1650)).xyzw;
    precise float4 fxo_shader_fxo_precise_1885 = mad(asfloat(r2.xxxx), float4(g_jitteredViewProjMat[0][0], g_jitteredViewProjMat[0][1], g_jitteredViewProjMat[0][2], g_jitteredViewProjMat[0][3]).xyzw, asfloat(r1.xyzw));
    r1.xyzw = asuint((fxo_shader_fxo_precise_1885)).xyzw;
    precise float4 fxo_shader_fxo_precise_2142 = mad(asfloat(r2.zzzz), float4(g_jitteredViewProjMat[2][0], g_jitteredViewProjMat[2][1], g_jitteredViewProjMat[2][2], g_jitteredViewProjMat[2][3]).xyzw, asfloat(r1.xyzw));
    r1.xyzw = asuint((fxo_shader_fxo_precise_2142)).xyzw;
    precise float4 fxo_shader_fxo_precise_2399 = asfloat(r1.xyzw) + float4(g_jitteredViewProjMat[3][0], g_jitteredViewProjMat[3][1], g_jitteredViewProjMat[3][2], g_jitteredViewProjMat[3][3]).xyzw;
    r1.xyzw = asuint((fxo_shader_fxo_precise_2399)).xyzw;
    r3.y = (asuint(v3.xxxx) >> ((8u).xxxx & 31u)).y;
    r3.z = (asuint(v3.xxxx) >> ((16u).xxxx & 31u)).z;
    r0.zw = (r3.yyyz & uint4(0u, 0u, 255u, 255u)).zw;
    r3.yz = asuint((float4(r0.zzwz))).yz;
    r0.z = (asuint(v3.xxxx) & (255u).xxxx).z;
    r3.x = asuint((float4(r0.zzzz))).x;
    precise float4 fxo_shader_fxo_precise_2923 = mad(asfloat(r3.xyzx), float4(0.007874016f, 0.007874016f, 0.007874016f, 0.0f), float4(-1.0f, -1.0f, -1.0f, 0.0f));
    r3.xyz = asuint((fxo_shader_fxo_precise_2923)).xyz;
    r4.x = asuint((dot(fxo_shader_fxo_cb_0[(9 + asuint((asfloat(r0.xxxx)).x))].xyzx.xyz, asfloat(r3.xyzx).xyz).xxxx)).x;
    r4.y = asuint((dot(fxo_shader_fxo_cb_0[(10 + asuint((asfloat(r0.xxxx)).x))].xyzx.xyz, asfloat(r3.xyzx).xyz).xxxx)).y;
    r4.z = asuint((dot(fxo_shader_fxo_cb_0[(11 + asuint((asfloat(r0.xxxx)).x))].xyzx.xyz, asfloat(r3.xyzx).xyz).xxxx)).z;
    r0.z = asuint((dot(asfloat(r4.xyzx).xyz, asfloat(r4.xyzx).xyz).xxxx)).z;
    r0.z = asuint((rsqrt(asfloat(r0.zzzz)))).z;
    precise float4 fxo_shader_fxo_precise_3555 = asfloat(r0.zzzz) * asfloat(r4.xyzx);
    o2.xyz = (fxo_shader_fxo_precise_3555).xyz;
    r3.y = (asuint(v2.xxxx) >> ((8u).xxxx & 31u)).y;
    r3.z = (asuint(v2.xxxx) >> ((16u).xxxx & 31u)).z;
    r0.zw = (r3.yyyz & uint4(0u, 0u, 255u, 255u)).zw;
    r3.yz = asuint((float4(r0.zzwz))).yz;
    r0.z = (asuint(v2.xxxx) & (255u).xxxx).z;
    r3.x = asuint((float4(r0.zzzz))).x;
    precise float4 fxo_shader_fxo_precise_3958 = mad(asfloat(r3.xyzx), float4(0.007874016f, 0.007874016f, 0.007874016f, 0.0f), float4(-1.0f, -1.0f, -1.0f, 0.0f));
    r3.xyz = asuint((fxo_shader_fxo_precise_3958)).xyz;
    r4.x = asuint((dot(fxo_shader_fxo_cb_0[(9 + asuint((asfloat(r0.xxxx)).x))].xyzx.xyz, asfloat(r3.xyzx).xyz).xxxx)).x;
    r4.y = asuint((dot(fxo_shader_fxo_cb_0[(10 + asuint((asfloat(r0.xxxx)).x))].xyzx.xyz, asfloat(r3.xyzx).xyz).xxxx)).y;
    r4.z = asuint((dot(fxo_shader_fxo_cb_0[(11 + asuint((asfloat(r0.xxxx)).x))].xyzx.xyz, asfloat(r3.xyzx).xyz).xxxx)).z;
    r0.x = asuint((dot(asfloat(r4.xyzx).xyz, asfloat(r4.xyzx).xyz).xxxx)).x;
    r0.x = asuint((rsqrt(asfloat(r0.xxxx)))).x;
    precise float4 fxo_shader_fxo_precise_4590 = asfloat(r0.xxxx) * asfloat(r4.xyzx);
    o3.xyz = (fxo_shader_fxo_precise_4590).xyz;
    if (asuint((float4(g_sunVisibility, asfloat(g_lightingQuality), asfloat((g_writeGBufferVelocityBranch) ? 0xffffffffu : 0u), asfloat((g_decalsBufferEnable) ? 0xffffffffu : 0u)).zzzz).x) != 0u) {
        precise float4 fxo_shader_fxo_precise_4902 = asfloat(r2.yyyy) * float4(g_reprojectionMat[1][0], g_reprojectionMat[1][1], g_reprojectionMat[1][2], g_reprojectionMat[1][3]).xxyw;
        r0.xzw = asuint((fxo_shader_fxo_precise_4902)).xzw;
        precise float4 fxo_shader_fxo_precise_5127 = mad(asfloat(r2.xxxx), float4(g_reprojectionMat[0][0], g_reprojectionMat[0][1], g_reprojectionMat[0][2], g_reprojectionMat[0][3]).xxyw, asfloat(r0.xxzw));
        r0.xzw = asuint((fxo_shader_fxo_precise_5127)).xzw;
        precise float4 fxo_shader_fxo_precise_5374 = mad(asfloat(r2.zzzz), float4(g_reprojectionMat[2][0], g_reprojectionMat[2][1], g_reprojectionMat[2][2], g_reprojectionMat[2][3]).xxyw, asfloat(r0.xxzw));
        r0.xzw = asuint((fxo_shader_fxo_precise_5374)).xzw;
        precise float4 fxo_shader_fxo_precise_5621 = asfloat(r0.xzwx) + float4(g_reprojectionMat[3][0], g_reprojectionMat[3][1], g_reprojectionMat[3][2], g_reprojectionMat[3][3]).xywx;
        o6.xyz = (fxo_shader_fxo_precise_5621).xyz;
    }
    else {
        o6.xyz = (float4(0.0f, 0.0f, 0.0f, 0.0f)).xyz;
    }
    o6.w = asfloat((r0.yyyy & (1065353216u).xxxx)).w;
    o0.xyzw = (asfloat(r1.xyzw)).xyzw;
    o5.w = (asfloat(r1.wwww)).w;
    o5.xyz = (asfloat(r2.xyzx)).xyz;
    o7.xyzw = (v5.xyzw).xyzw;
    o4.xy = (v4.xyxx).xy;
    output.sv_position0 = o0.xyzw;
    output.texcoord1 = o1.xyz;
    output.texcoord2 = o2.xyz;
    output.texcoord3 = o3.xyz;
    output.texcoord0 = o4.xy;
    output.texcoord4 = o5.xyzw;
    output.texcoord5 = o6.xyzw;
    output.texcoord7 = o7.xyzw;
    return output;
}

VS_OUTPUT_1 fxo_entry3(VS_INPUT_2 input, uniform int fxo_selection0)
{
    VS_OUTPUT_1 output;
    float4 v0 = 0;
    float4 v1 = 0;
    float4 v2 = 0;
    float4 v3 = 0;
    float4 o0 = 0;
    float4 o1 = 0;
    float4 o2 = 0;
    uint4 r0 = 0u;
    uint4 r1 = 0u;

    v0.xyzw = input.position0;
    v1.x = asfloat(input.normal0);
    v2.xy = input.texcoord0;
    v3.xyzw = input.color0;

    precise float4 fxo_shader_fxo_precise_0 = v0.yyyy * float4(g_world[1][0], g_world[1][1], g_world[1][2], g_world[1][3]).xyzx;
    r0.xyz = asuint((fxo_shader_fxo_precise_0)).xyz;
    precise float4 fxo_shader_fxo_precise_162 = mad(v0.xxxx, float4(g_world[0][0], g_world[0][1], g_world[0][2], g_world[0][3]).xyzx, asfloat(r0.xyzx));
    r0.xyz = asuint((fxo_shader_fxo_precise_162)).xyz;
    precise float4 fxo_shader_fxo_precise_350 = mad(v0.zzzz, float4(g_world[2][0], g_world[2][1], g_world[2][2], g_world[2][3]).xyzx, asfloat(r0.xyzx));
    r0.xyz = asuint((fxo_shader_fxo_precise_350)).xyz;
    precise float4 fxo_shader_fxo_precise_538 = asfloat(r0.xyzx) + float4(g_world[3][0], g_world[3][1], g_world[3][2], g_world[3][3]).xyzx;
    r0.xyz = asuint((fxo_shader_fxo_precise_538)).xyz;
    precise float4 fxo_shader_fxo_precise_713 = asfloat(r0.yyyy) * float4(g_viewProjMat[1][0], g_viewProjMat[1][1], g_viewProjMat[1][2], g_viewProjMat[1][3]).xyzw;
    r1.xyzw = asuint((fxo_shader_fxo_precise_713)).xyzw;
    precise float4 fxo_shader_fxo_precise_914 = mad(asfloat(r0.xxxx), float4(g_viewProjMat[0][0], g_viewProjMat[0][1], g_viewProjMat[0][2], g_viewProjMat[0][3]).xyzw, asfloat(r1.xyzw));
    r1.xyzw = asuint((fxo_shader_fxo_precise_914)).xyzw;
    precise float4 fxo_shader_fxo_precise_1137 = mad(asfloat(r0.zzzz), float4(g_viewProjMat[2][0], g_viewProjMat[2][1], g_viewProjMat[2][2], g_viewProjMat[2][3]).xyzw, asfloat(r1.xyzw));
    if (fxo_selection0 == 0) {
        r0.xyzw = asuint((fxo_shader_fxo_precise_1137)).xyzw;
        precise float4 fxo_shader_fxo_precise_1362 = asfloat(r0.xyzw) + float4(g_viewProjMat[3][0], g_viewProjMat[3][1], g_viewProjMat[3][2], g_viewProjMat[3][3]).xyzw;
        r0.xyzw = asuint((fxo_shader_fxo_precise_1362)).xyzw;
        precise float4 fxo_shader_fxo_precise_1565 = float4(g_shadowAlgoParams.x, g_shadowAlgoParams.y, g_shadowAlgoParams.z, g_shadowAlgoParams.w).xxxx + (1e-04f).xxxx;
        r1.x = asuint((fxo_shader_fxo_precise_1565)).x;
        precise float4 fxo_shader_fxo_precise_1760 = mad(asfloat(r1.xxxx), asfloat(r0.wwww), asfloat(r0.zzzz));
        o0.z = (fxo_shader_fxo_precise_1760).z;
        o0.xyw = (asfloat(r0.xyxw)).xyw;
        o2.w = (asfloat(r0.zzzz)).w;
    }
    else if (fxo_selection0 == 1 || fxo_selection0 == 2) {
        r0.xyzw = asuint((fxo_shader_fxo_precise_1137)).xyzw;
        precise float4 fxo_shader_fxo_precise_1362 = asfloat(r0.xyzw) + float4(g_viewProjMat[3][0], g_viewProjMat[3][1], g_viewProjMat[3][2], g_viewProjMat[3][3]).xyzw;
        r0.xyzw = asuint((fxo_shader_fxo_precise_1362)).xyzw;
        o0.xyzw = (asfloat(r0.xyzw)).xyzw;
        o2.w = (asfloat(r0.zzzz)).w;
    }
    else {
        r1.xyzw = asuint((fxo_shader_fxo_precise_1137)).xyzw;
        precise float4 fxo_shader_fxo_precise_1362 = asfloat(r1.xyzw) + float4(g_viewProjMat[3][0], g_viewProjMat[3][1], g_viewProjMat[3][2], g_viewProjMat[3][3]).xyzw;
        r1.xyzw = asuint((fxo_shader_fxo_precise_1362)).xyzw;
        o0.xyzw = (asfloat(r1.xyzw)).xyzw;
        o2.w = (asfloat(r1.zzzz)).w;
    }
    o1.xy = (v2.xyxx).xy;
    if (fxo_selection0 == 0 || fxo_selection0 == 1 || fxo_selection0 == 2) {
        o2.xyz = (float4(0.0f, 0.0f, 0.0f, 0.0f)).xyz;
    }
    else {
        precise float4 fxo_shader_fxo_precise_1663 = asfloat(r0.yyyy) * float4(g_asmIndexTexMat[1][0], g_asmIndexTexMat[1][1], g_asmIndexTexMat[1][2], g_asmIndexTexMat[1][3]).xyzx;
        r1.xyz = asuint((fxo_shader_fxo_precise_1663)).xyz;
        precise float4 fxo_shader_fxo_precise_1876 = mad(asfloat(r0.xxxx), float4(g_asmIndexTexMat[0][0], g_asmIndexTexMat[0][1], g_asmIndexTexMat[0][2], g_asmIndexTexMat[0][3]).xyxz, asfloat(r1.xyxz));
        r0.xyw = asuint((fxo_shader_fxo_precise_1876)).xyw;
        precise float4 fxo_shader_fxo_precise_2111 = mad(asfloat(r0.zzzz), float4(g_asmIndexTexMat[2][0], g_asmIndexTexMat[2][1], g_asmIndexTexMat[2][2], g_asmIndexTexMat[2][3]).xyzx, asfloat(r0.xywx));
        r0.xyz = asuint((fxo_shader_fxo_precise_2111)).xyz;
        precise float4 fxo_shader_fxo_precise_2346 = asfloat(r0.xyzx) + float4(g_asmIndexTexMat[3][0], g_asmIndexTexMat[3][1], g_asmIndexTexMat[3][2], g_asmIndexTexMat[3][3]).xyzx;
        o2.xyz = (fxo_shader_fxo_precise_2346).xyz;
    }
    output.sv_position0 = o0.xyzw;
    output.texcoord0 = o1.xy;
    output.texcoord1 = o2.xyzw;
    return output;
}

PS_OUTPUT_1 fxo_entry4(VS_OUTPUT_1 input, uniform bool fxo_selection0, uniform int fxo_selection1)
{
    PS_OUTPUT_1 output;
    float4 v0 = 0;
    float4 v1 = 0;
    float4 v2 = 0;
    float4 o0 = 0;
    if (fxo_selection1 == 0 || fxo_selection1 == 1) {
        if (fxo_selection0 == true) {
            uint4 r0 = 0u;

            v0.xyzw = input.sv_position0;
            v1.xy = input.texcoord0;
            v2.xyzw = input.texcoord1;

            r0.xyzw = asuint((tex2D(normalSmlSampler, v1.xyxx.xy).xyzw)).xyzw;
            r0.x = asuint((asuint(float4(asfloat(alphaReference), asfloat((g_useNormalPackDXT1) ? 0xffffffffu : 0u), 0.0f, 0.0f).yyyy) != 0u ? asfloat(r0.zzzz) : asfloat(r0.xxxx))).x;
            r0.y = asuint((float4(asint(asuint(float4(asfloat(alphaReference), asfloat((g_useNormalPackDXT1) ? 0xffffffffu : 0u), 0.0f, 0.0f).xxxx))))).y;
            precise float4 fxo_shader_fxo_precise_394 = mad((-asfloat(r0.yyyy)), (0.003921569f).xxxx, asfloat(r0.xxxx));
            r0.x = asuint((fxo_shader_fxo_precise_394)).x;
            r0.x = asuint((asfloat((asfloat(r0.xxxx) < (0.0f).xxxx) ? 0xffffffffu : 0u))).x;
            if (asuint((asfloat(r0.xxxx)).x) != 0u) {
                discard;
            }
        }
    }
    else if (fxo_selection1 == 2) {
        if (fxo_selection0 == true) {
            uint4 r0 = 0u;

            v0.xyzw = input.sv_position0;
            v1.xy = input.texcoord0;
            v2.xyzw = input.texcoord1;

            r0.xyzw = asuint((tex2D(normalSmlSampler, v1.xyxx.xy).xyzw)).xyzw;
            r0.x = asuint((asuint(float4(asfloat(alphaReference), asfloat((g_useNormalPackDXT1) ? 0xffffffffu : 0u), 0.0f, 0.0f).yyyy) != 0u ? asfloat(r0.zzzz) : asfloat(r0.xxxx))).x;
            r0.y = asuint((float4(asint(asuint(float4(asfloat(alphaReference), asfloat((g_useNormalPackDXT1) ? 0xffffffffu : 0u), 0.0f, 0.0f).xxxx))))).y;
            precise float4 fxo_shader_fxo_precise_394 = mad((-asfloat(r0.yyyy)), (0.003921569f).xxxx, asfloat(r0.xxxx));
            r0.x = asuint((fxo_shader_fxo_precise_394)).x;
            r0.x = asuint((asfloat((asfloat(r0.xxxx) < (0.0f).xxxx) ? 0xffffffffu : 0u))).x;
            if (asuint((asfloat(r0.xxxx)).x) != 0u) {
                discard;
            }
            r0.x = asuint((ddx(v2.wwww))).x;
            r0.y = asuint((ddy(v2.wwww))).y;
            r0.x = asuint((((abs(asfloat(r0.yyyy)) >= abs(asfloat(r0.xxxx)) || isnan(abs(asfloat(r0.xxxx)))) ? abs(asfloat(r0.yyyy)) : abs(asfloat(r0.xxxx))))).x;
            o0.xyzw = (min(asfloat(r0.xxxx), float4(1.0f, 1.0f, 1.0f, 1.0f))).xyzw;
        }
        else {
            uint4 r0 = 0u;

            v0.xyzw = input.sv_position0;
            v1.xy = input.texcoord0;
            v2.xyzw = input.texcoord1;

            r0.x = asuint((ddx(v2.wwww))).x;
            r0.y = asuint((ddy(v2.wwww))).y;
            r0.x = asuint((((abs(asfloat(r0.yyyy)) >= abs(asfloat(r0.xxxx)) || isnan(abs(asfloat(r0.xxxx)))) ? abs(asfloat(r0.yyyy)) : abs(asfloat(r0.xxxx))))).x;
            o0.xyzw = (min(asfloat(r0.xxxx), float4(1.0f, 1.0f, 1.0f, 1.0f))).xyzw;
        }
    }
    else {
        if (fxo_selection0 == true) {
            uint4 r0 = 0u;
            uint4 r1 = 0u;

            v0.xyzw = input.sv_position0;
            v1.xy = input.texcoord0;
            v2.xyzw = input.texcoord1;

            r0.xyzw = asuint((tex2D(normalSmlSampler, v1.xyxx.xy).xyzw)).xyzw;
            r0.x = asuint((asuint(float4(asfloat(alphaReference), asfloat((g_useNormalPackDXT1) ? 0xffffffffu : 0u), 0.0f, 0.0f).yyyy) != 0u ? asfloat(r0.zzzz) : asfloat(r0.xxxx))).x;
            r0.y = asuint((float4(asint(asuint(float4(asfloat(alphaReference), asfloat((g_useNormalPackDXT1) ? 0xffffffffu : 0u), 0.0f, 0.0f).xxxx))))).y;
            precise float4 fxo_shader_fxo_precise_394 = mad((-asfloat(r0.yyyy)), (0.003921569f).xxxx, asfloat(r0.xxxx));
            r0.x = asuint((fxo_shader_fxo_precise_394)).x;
            r0.x = asuint((asfloat((asfloat(r0.xxxx) < (0.0f).xxxx) ? 0xffffffffu : 0u))).x;
            if (asuint((asfloat(r0.xxxx)).x) != 0u) {
                discard;
            }
            r0.xyzw = asuint((tex2Dlod(g_asmIndexSampler, float4(v2.xyxx.xy, 0.0f, (2.0f).xxxx.x)).xyzw)).xyzw;
            r1.x = asuint((floor(abs(asfloat(r0.wwww))))).x;
            precise float4 fxo_shader_fxo_precise_838 = asfloat(r1.xxxx) * float4(g_asmParams.x, g_asmParams.y, g_asmParams.z, g_asmParams.w).xyxx;
            r1.xy = asuint((fxo_shader_fxo_precise_838)).xy;
            precise float4 fxo_shader_fxo_precise_1011 = mad(asfloat(r1.xyxx), v2.xyxx, asfloat(r0.xyxx));
            r0.xy = asuint((fxo_shader_fxo_precise_1011)).xy;
            precise float4 fxo_shader_fxo_precise_1144 = asfloat(r0.zzzz) + v2.zzzz;
            r0.z = asuint((fxo_shader_fxo_precise_1144)).z;
            precise float4 fxo_shader_fxo_precise_1253 = mad(float4(g_asmParams.x, g_asmParams.y, g_asmParams.z, g_asmParams.w).xyxx, float4(0.5f, 0.5f, 0.0f, 0.0f), asfloat(r0.xyxx));
            r0.xy = asuint((fxo_shader_fxo_precise_1253)).xy;
            r1.xyzw = asuint((tex2Dlod(g_asmDemSampler, float4(asfloat(r0.xyxx).xy, 0.0f, (0.0f).xxxx.x)).xyzw)).xyzw;
            r0.x = asuint((asfloat(((0.0f).xxxx < asfloat(r0.wwww)) ? 0xffffffffu : 0u))).x;
            precise float4 fxo_shader_fxo_precise_1654 = asfloat(r1.xxxx) + (0.004f).xxxx;
            r0.y = asuint((fxo_shader_fxo_precise_1654)).y;
            r0.y = asuint((asfloat((asfloat(r0.zzzz) < asfloat(r0.yyyy)) ? 0xffffffffu : 0u))).y;
            r0.x = (r0.yyyy & r0.xxxx).x;
            if (asuint((asfloat(r0.xxxx)).x) != 0u) {
                discard;
            }
            r0.x = asuint((ddx(v2.wwww))).x;
            r0.y = asuint((ddy(v2.wwww))).y;
            r0.x = asuint((((abs(asfloat(r0.yyyy)) >= abs(asfloat(r0.xxxx)) || isnan(abs(asfloat(r0.xxxx)))) ? abs(asfloat(r0.yyyy)) : abs(asfloat(r0.xxxx))))).x;
            o0.xyzw = (min(asfloat(r0.xxxx), float4(1.0f, 1.0f, 1.0f, 1.0f))).xyzw;
        }
        else {
            uint4 r0 = 0u;
            uint4 r1 = 0u;

            v0.xyzw = input.sv_position0;
            v1.xy = input.texcoord0;
            v2.xyzw = input.texcoord1;

            r0.xyzw = asuint((tex2Dlod(g_asmIndexSampler, float4(v2.xyxx.xy, 0.0f, (2.0f).xxxx.x)).xyzw)).xyzw;
            r1.x = asuint((floor(abs(asfloat(r0.wwww))))).x;
            precise float4 fxo_shader_fxo_precise_156 = asfloat(r1.xxxx) * float4(g_asmParams.x, g_asmParams.y, g_asmParams.z, g_asmParams.w).xyxx;
            r1.xy = asuint((fxo_shader_fxo_precise_156)).xy;
            precise float4 fxo_shader_fxo_precise_329 = mad(asfloat(r1.xyxx), v2.xyxx, asfloat(r0.xyxx));
            r0.xy = asuint((fxo_shader_fxo_precise_329)).xy;
            precise float4 fxo_shader_fxo_precise_460 = asfloat(r0.zzzz) + v2.zzzz;
            r0.z = asuint((fxo_shader_fxo_precise_460)).z;
            precise float4 fxo_shader_fxo_precise_567 = mad(float4(g_asmParams.x, g_asmParams.y, g_asmParams.z, g_asmParams.w).xyxx, float4(0.5f, 0.5f, 0.0f, 0.0f), asfloat(r0.xyxx));
            r0.xy = asuint((fxo_shader_fxo_precise_567)).xy;
            r1.xyzw = asuint((tex2Dlod(g_asmDemSampler, float4(asfloat(r0.xyxx).xy, 0.0f, (0.0f).xxxx.x)).xyzw)).xyzw;
            r0.x = asuint((asfloat(((0.0f).xxxx < asfloat(r0.wwww)) ? 0xffffffffu : 0u))).x;
            precise float4 fxo_shader_fxo_precise_966 = asfloat(r1.xxxx) + (0.004f).xxxx;
            r0.y = asuint((fxo_shader_fxo_precise_966)).y;
            r0.y = asuint((asfloat((asfloat(r0.zzzz) < asfloat(r0.yyyy)) ? 0xffffffffu : 0u))).y;
            r0.x = (r0.yyyy & r0.xxxx).x;
            if (asuint((asfloat(r0.xxxx)).x) != 0u) {
                discard;
            }
            r0.x = asuint((ddx(v2.wwww))).x;
            r0.y = asuint((ddy(v2.wwww))).y;
            r0.x = asuint((((abs(asfloat(r0.yyyy)) >= abs(asfloat(r0.xxxx)) || isnan(abs(asfloat(r0.xxxx)))) ? abs(asfloat(r0.yyyy)) : abs(asfloat(r0.xxxx))))).x;
            o0.xyzw = (min(asfloat(r0.xxxx), float4(1.0f, 1.0f, 1.0f, 1.0f))).xyzw;
        }
    }
    if (fxo_selection1 == 0 || fxo_selection1 == 1) {
        if (fxo_selection0 == false) {

            v0.xyzw = input.sv_position0;
            v1.xy = input.texcoord0;
            v2.xyzw = input.texcoord1;
        }
        o0.xyzw = (v2.wwww).xyzw;
    }
    output.sv_target0 = o0.xyzw;
    return output;
}

VS_OUTPUT_1 fxo_entry5(VS_INPUT_3 input, uniform int fxo_selection0)
{
    VS_OUTPUT_1 output;
    float4 v0 = 0;
    float4 v1 = 0;
    float4 v2 = 0;
    float4 v3 = 0;
    float4 v4 = 0;
    float4 o0 = 0;
    float4 o1 = 0;
    float4 o2 = 0;
    uint4 r0 = 0u;
    uint4 r1 = 0u;
    uint4 r2 = 0u;
    if (fxo_selection0 == 3) {
        uint4 r3 = 0u;
        float4 fxo_shader_fxo_cb_0[76];
        fxo_shader_fxo_cb_0[0] = float4(g_FSQuadTCAdjust.x, g_FSQuadTCAdjust.y, asfloat((dynamicObject) ? 0xffffffffu : 0u), asfloat((applyOverlay) ? 0xffffffffu : 0u));
        fxo_shader_fxo_cb_0[1] = float4(g_world[0][0], g_world[0][1], g_world[0][2], g_world[0][3]);
        fxo_shader_fxo_cb_0[2] = float4(g_world[1][0], g_world[1][1], g_world[1][2], g_world[1][3]);
        fxo_shader_fxo_cb_0[3] = float4(g_world[2][0], g_world[2][1], g_world[2][2], g_world[2][3]);
        fxo_shader_fxo_cb_0[4] = float4(g_world[3][0], g_world[3][1], g_world[3][2], g_world[3][3]);
        fxo_shader_fxo_cb_0[5] = float4(g_prevWorld[0][0], g_prevWorld[0][1], g_prevWorld[0][2], g_prevWorld[0][3]);
        fxo_shader_fxo_cb_0[6] = float4(g_prevWorld[1][0], g_prevWorld[1][1], g_prevWorld[1][2], g_prevWorld[1][3]);
        fxo_shader_fxo_cb_0[7] = float4(g_prevWorld[2][0], g_prevWorld[2][1], g_prevWorld[2][2], g_prevWorld[2][3]);
        fxo_shader_fxo_cb_0[8] = float4(g_prevWorld[3][0], g_prevWorld[3][1], g_prevWorld[3][2], g_prevWorld[3][3]);
        fxo_shader_fxo_cb_0[9] = float4(g_instancingStream[0][0][0], g_instancingStream[0][0][1], g_instancingStream[0][0][2], g_instancingStream[0][0][3]);
        fxo_shader_fxo_cb_0[10] = float4(g_instancingStream[0][1][0], g_instancingStream[0][1][1], g_instancingStream[0][1][2], g_instancingStream[0][1][3]);
        fxo_shader_fxo_cb_0[11] = float4(g_instancingStream[0][2][0], g_instancingStream[0][2][1], g_instancingStream[0][2][2], g_instancingStream[0][2][3]);
        fxo_shader_fxo_cb_0[12] = float4(g_instancingStream[0][3][0], g_instancingStream[0][3][1], g_instancingStream[0][3][2], g_instancingStream[0][3][3]);
        fxo_shader_fxo_cb_0[13] = float4(g_instancingStream[1][0][0], g_instancingStream[1][0][1], g_instancingStream[1][0][2], g_instancingStream[1][0][3]);
        fxo_shader_fxo_cb_0[14] = float4(g_instancingStream[1][1][0], g_instancingStream[1][1][1], g_instancingStream[1][1][2], g_instancingStream[1][1][3]);
        fxo_shader_fxo_cb_0[15] = float4(g_instancingStream[1][2][0], g_instancingStream[1][2][1], g_instancingStream[1][2][2], g_instancingStream[1][2][3]);
        fxo_shader_fxo_cb_0[16] = float4(g_instancingStream[1][3][0], g_instancingStream[1][3][1], g_instancingStream[1][3][2], g_instancingStream[1][3][3]);
        fxo_shader_fxo_cb_0[17] = float4(g_instancingStream[2][0][0], g_instancingStream[2][0][1], g_instancingStream[2][0][2], g_instancingStream[2][0][3]);
        fxo_shader_fxo_cb_0[18] = float4(g_instancingStream[2][1][0], g_instancingStream[2][1][1], g_instancingStream[2][1][2], g_instancingStream[2][1][3]);
        fxo_shader_fxo_cb_0[19] = float4(g_instancingStream[2][2][0], g_instancingStream[2][2][1], g_instancingStream[2][2][2], g_instancingStream[2][2][3]);
        fxo_shader_fxo_cb_0[20] = float4(g_instancingStream[2][3][0], g_instancingStream[2][3][1], g_instancingStream[2][3][2], g_instancingStream[2][3][3]);
        fxo_shader_fxo_cb_0[21] = float4(g_instancingStream[3][0][0], g_instancingStream[3][0][1], g_instancingStream[3][0][2], g_instancingStream[3][0][3]);
        fxo_shader_fxo_cb_0[22] = float4(g_instancingStream[3][1][0], g_instancingStream[3][1][1], g_instancingStream[3][1][2], g_instancingStream[3][1][3]);
        fxo_shader_fxo_cb_0[23] = float4(g_instancingStream[3][2][0], g_instancingStream[3][2][1], g_instancingStream[3][2][2], g_instancingStream[3][2][3]);
        fxo_shader_fxo_cb_0[24] = float4(g_instancingStream[3][3][0], g_instancingStream[3][3][1], g_instancingStream[3][3][2], g_instancingStream[3][3][3]);
        fxo_shader_fxo_cb_0[25] = float4(g_instancingStream[4][0][0], g_instancingStream[4][0][1], g_instancingStream[4][0][2], g_instancingStream[4][0][3]);
        fxo_shader_fxo_cb_0[26] = float4(g_instancingStream[4][1][0], g_instancingStream[4][1][1], g_instancingStream[4][1][2], g_instancingStream[4][1][3]);
        fxo_shader_fxo_cb_0[27] = float4(g_instancingStream[4][2][0], g_instancingStream[4][2][1], g_instancingStream[4][2][2], g_instancingStream[4][2][3]);
        fxo_shader_fxo_cb_0[28] = float4(g_instancingStream[4][3][0], g_instancingStream[4][3][1], g_instancingStream[4][3][2], g_instancingStream[4][3][3]);
        fxo_shader_fxo_cb_0[29] = float4(g_instancingStream[5][0][0], g_instancingStream[5][0][1], g_instancingStream[5][0][2], g_instancingStream[5][0][3]);
        fxo_shader_fxo_cb_0[30] = float4(g_instancingStream[5][1][0], g_instancingStream[5][1][1], g_instancingStream[5][1][2], g_instancingStream[5][1][3]);
        fxo_shader_fxo_cb_0[31] = float4(g_instancingStream[5][2][0], g_instancingStream[5][2][1], g_instancingStream[5][2][2], g_instancingStream[5][2][3]);
        fxo_shader_fxo_cb_0[32] = float4(g_instancingStream[5][3][0], g_instancingStream[5][3][1], g_instancingStream[5][3][2], g_instancingStream[5][3][3]);
        fxo_shader_fxo_cb_0[33] = float4(g_instancingStream[6][0][0], g_instancingStream[6][0][1], g_instancingStream[6][0][2], g_instancingStream[6][0][3]);
        fxo_shader_fxo_cb_0[34] = float4(g_instancingStream[6][1][0], g_instancingStream[6][1][1], g_instancingStream[6][1][2], g_instancingStream[6][1][3]);
        fxo_shader_fxo_cb_0[35] = float4(g_instancingStream[6][2][0], g_instancingStream[6][2][1], g_instancingStream[6][2][2], g_instancingStream[6][2][3]);
        fxo_shader_fxo_cb_0[36] = float4(g_instancingStream[6][3][0], g_instancingStream[6][3][1], g_instancingStream[6][3][2], g_instancingStream[6][3][3]);
        fxo_shader_fxo_cb_0[37] = float4(g_instancingStream[7][0][0], g_instancingStream[7][0][1], g_instancingStream[7][0][2], g_instancingStream[7][0][3]);
        fxo_shader_fxo_cb_0[38] = float4(g_instancingStream[7][1][0], g_instancingStream[7][1][1], g_instancingStream[7][1][2], g_instancingStream[7][1][3]);
        fxo_shader_fxo_cb_0[39] = float4(g_instancingStream[7][2][0], g_instancingStream[7][2][1], g_instancingStream[7][2][2], g_instancingStream[7][2][3]);
        fxo_shader_fxo_cb_0[40] = float4(g_instancingStream[7][3][0], g_instancingStream[7][3][1], g_instancingStream[7][3][2], g_instancingStream[7][3][3]);
        fxo_shader_fxo_cb_0[41] = float4(g_instancingStream[8][0][0], g_instancingStream[8][0][1], g_instancingStream[8][0][2], g_instancingStream[8][0][3]);
        fxo_shader_fxo_cb_0[42] = float4(g_instancingStream[8][1][0], g_instancingStream[8][1][1], g_instancingStream[8][1][2], g_instancingStream[8][1][3]);
        fxo_shader_fxo_cb_0[43] = float4(g_instancingStream[8][2][0], g_instancingStream[8][2][1], g_instancingStream[8][2][2], g_instancingStream[8][2][3]);
        fxo_shader_fxo_cb_0[44] = float4(g_instancingStream[8][3][0], g_instancingStream[8][3][1], g_instancingStream[8][3][2], g_instancingStream[8][3][3]);
        fxo_shader_fxo_cb_0[45] = float4(g_instancingStream[9][0][0], g_instancingStream[9][0][1], g_instancingStream[9][0][2], g_instancingStream[9][0][3]);
        fxo_shader_fxo_cb_0[46] = float4(g_instancingStream[9][1][0], g_instancingStream[9][1][1], g_instancingStream[9][1][2], g_instancingStream[9][1][3]);
        fxo_shader_fxo_cb_0[47] = float4(g_instancingStream[9][2][0], g_instancingStream[9][2][1], g_instancingStream[9][2][2], g_instancingStream[9][2][3]);
        fxo_shader_fxo_cb_0[48] = float4(g_instancingStream[9][3][0], g_instancingStream[9][3][1], g_instancingStream[9][3][2], g_instancingStream[9][3][3]);
        fxo_shader_fxo_cb_0[49] = float4(g_instancingStream[10][0][0], g_instancingStream[10][0][1], g_instancingStream[10][0][2], g_instancingStream[10][0][3]);
        fxo_shader_fxo_cb_0[50] = float4(g_instancingStream[10][1][0], g_instancingStream[10][1][1], g_instancingStream[10][1][2], g_instancingStream[10][1][3]);
        fxo_shader_fxo_cb_0[51] = float4(g_instancingStream[10][2][0], g_instancingStream[10][2][1], g_instancingStream[10][2][2], g_instancingStream[10][2][3]);
        fxo_shader_fxo_cb_0[52] = float4(g_instancingStream[10][3][0], g_instancingStream[10][3][1], g_instancingStream[10][3][2], g_instancingStream[10][3][3]);
        fxo_shader_fxo_cb_0[53] = float4(g_instancingStream[11][0][0], g_instancingStream[11][0][1], g_instancingStream[11][0][2], g_instancingStream[11][0][3]);
        fxo_shader_fxo_cb_0[54] = float4(g_instancingStream[11][1][0], g_instancingStream[11][1][1], g_instancingStream[11][1][2], g_instancingStream[11][1][3]);
        fxo_shader_fxo_cb_0[55] = float4(g_instancingStream[11][2][0], g_instancingStream[11][2][1], g_instancingStream[11][2][2], g_instancingStream[11][2][3]);
        fxo_shader_fxo_cb_0[56] = float4(g_instancingStream[11][3][0], g_instancingStream[11][3][1], g_instancingStream[11][3][2], g_instancingStream[11][3][3]);
        fxo_shader_fxo_cb_0[57] = float4(g_instancingStream[12][0][0], g_instancingStream[12][0][1], g_instancingStream[12][0][2], g_instancingStream[12][0][3]);
        fxo_shader_fxo_cb_0[58] = float4(g_instancingStream[12][1][0], g_instancingStream[12][1][1], g_instancingStream[12][1][2], g_instancingStream[12][1][3]);
        fxo_shader_fxo_cb_0[59] = float4(g_instancingStream[12][2][0], g_instancingStream[12][2][1], g_instancingStream[12][2][2], g_instancingStream[12][2][3]);
        fxo_shader_fxo_cb_0[60] = float4(g_instancingStream[12][3][0], g_instancingStream[12][3][1], g_instancingStream[12][3][2], g_instancingStream[12][3][3]);
        fxo_shader_fxo_cb_0[61] = float4(g_instancingStream[13][0][0], g_instancingStream[13][0][1], g_instancingStream[13][0][2], g_instancingStream[13][0][3]);
        fxo_shader_fxo_cb_0[62] = float4(g_instancingStream[13][1][0], g_instancingStream[13][1][1], g_instancingStream[13][1][2], g_instancingStream[13][1][3]);
        fxo_shader_fxo_cb_0[63] = float4(g_instancingStream[13][2][0], g_instancingStream[13][2][1], g_instancingStream[13][2][2], g_instancingStream[13][2][3]);
        fxo_shader_fxo_cb_0[64] = float4(g_instancingStream[13][3][0], g_instancingStream[13][3][1], g_instancingStream[13][3][2], g_instancingStream[13][3][3]);
        fxo_shader_fxo_cb_0[65] = float4(g_instancingStream[14][0][0], g_instancingStream[14][0][1], g_instancingStream[14][0][2], g_instancingStream[14][0][3]);
        fxo_shader_fxo_cb_0[66] = float4(g_instancingStream[14][1][0], g_instancingStream[14][1][1], g_instancingStream[14][1][2], g_instancingStream[14][1][3]);
        fxo_shader_fxo_cb_0[67] = float4(g_instancingStream[14][2][0], g_instancingStream[14][2][1], g_instancingStream[14][2][2], g_instancingStream[14][2][3]);
        fxo_shader_fxo_cb_0[68] = float4(g_instancingStream[14][3][0], g_instancingStream[14][3][1], g_instancingStream[14][3][2], g_instancingStream[14][3][3]);
        fxo_shader_fxo_cb_0[69] = float4(g_instancingStream[15][0][0], g_instancingStream[15][0][1], g_instancingStream[15][0][2], g_instancingStream[15][0][3]);
        fxo_shader_fxo_cb_0[70] = float4(g_instancingStream[15][1][0], g_instancingStream[15][1][1], g_instancingStream[15][1][2], g_instancingStream[15][1][3]);
        fxo_shader_fxo_cb_0[71] = float4(g_instancingStream[15][2][0], g_instancingStream[15][2][1], g_instancingStream[15][2][2], g_instancingStream[15][2][3]);
        fxo_shader_fxo_cb_0[72] = float4(g_instancingStream[15][3][0], g_instancingStream[15][3][1], g_instancingStream[15][3][2], g_instancingStream[15][3][3]);
        fxo_shader_fxo_cb_0[73] = float4(asfloat(alphaReference), asfloat((g_useNormalPackDXT1) ? 0xffffffffu : 0u), 0.0f, 0.0f);
        fxo_shader_fxo_cb_0[74] = float4(g_traceParams.x, g_traceParams.y, g_traceParams.z, g_traceParams.w);
        fxo_shader_fxo_cb_0[75] = float4(asfloat((g_enableTerrainBlending) ? 0xffffffffu : 0u), 0.0f, 0.0f, 0.0f);

        v0.xyzw = input.position0;
        v1.x = asfloat(input.normal0);
        v2.xy = input.texcoord0;
        v3.xyzw = input.color0;
        v4.x = input.texcoord4;

        r0.x = asuint((asfloat(uint4(v4.xxxx)))).x;
        r0.x = (r0.xxxx << ((2u).xxxx & 31u)).x;
        r1.xyz = asuint((v0.xyzx)).xyz;
        r1.w = asuint(((1.0f).xxxx)).w;
        r0.y = asuint((dot(fxo_shader_fxo_cb_0[(10 + asuint((asfloat(r0.xxxx)).x))].xyzw.xyzw, asfloat(r1.xyzw).xyzw).xxxx)).y;
        precise float4 fxo_shader_fxo_precise_278 = asfloat(r0.yyyy) * float4(g_viewProjMat[1][0], g_viewProjMat[1][1], g_viewProjMat[1][2], g_viewProjMat[1][3]).xyzw;
        r2.xyzw = asuint((fxo_shader_fxo_precise_278)).xyzw;
        precise float4 fxo_shader_fxo_precise_479 = asfloat(r0.yyyy) * float4(g_asmIndexTexMat[1][0], g_asmIndexTexMat[1][1], g_asmIndexTexMat[1][2], g_asmIndexTexMat[1][3]).xxyz;
        r0.yzw = asuint((fxo_shader_fxo_precise_479)).yzw;
        r3.x = asuint((dot(fxo_shader_fxo_cb_0[(9 + asuint((asfloat(r0.xxxx)).x))].xyzw.xyzw, asfloat(r1.xyzw).xyzw).xxxx)).x;
        r0.x = asuint((dot(fxo_shader_fxo_cb_0[(11 + asuint((asfloat(r0.xxxx)).x))].xyzw.xyzw, asfloat(r1.xyzw).xyzw).xxxx)).x;
        precise float4 fxo_shader_fxo_precise_917 = mad(asfloat(r3.xxxx), float4(g_viewProjMat[0][0], g_viewProjMat[0][1], g_viewProjMat[0][2], g_viewProjMat[0][3]).xyzw, asfloat(r2.xyzw));
        r1.xyzw = asuint((fxo_shader_fxo_precise_917)).xyzw;
        precise float4 fxo_shader_fxo_precise_1140 = mad(asfloat(r3.xxxx), float4(g_asmIndexTexMat[0][0], g_asmIndexTexMat[0][1], g_asmIndexTexMat[0][2], g_asmIndexTexMat[0][3]).xxyz, asfloat(r0.yyzw));
        r0.yzw = asuint((fxo_shader_fxo_precise_1140)).yzw;
    }
    if (fxo_selection0 == 0) {
        float4 fxo_shader_fxo_cb_0[76];
        fxo_shader_fxo_cb_0[0] = float4(g_FSQuadTCAdjust.x, g_FSQuadTCAdjust.y, asfloat((dynamicObject) ? 0xffffffffu : 0u), asfloat((applyOverlay) ? 0xffffffffu : 0u));
        fxo_shader_fxo_cb_0[1] = float4(g_world[0][0], g_world[0][1], g_world[0][2], g_world[0][3]);
        fxo_shader_fxo_cb_0[2] = float4(g_world[1][0], g_world[1][1], g_world[1][2], g_world[1][3]);
        fxo_shader_fxo_cb_0[3] = float4(g_world[2][0], g_world[2][1], g_world[2][2], g_world[2][3]);
        fxo_shader_fxo_cb_0[4] = float4(g_world[3][0], g_world[3][1], g_world[3][2], g_world[3][3]);
        fxo_shader_fxo_cb_0[5] = float4(g_prevWorld[0][0], g_prevWorld[0][1], g_prevWorld[0][2], g_prevWorld[0][3]);
        fxo_shader_fxo_cb_0[6] = float4(g_prevWorld[1][0], g_prevWorld[1][1], g_prevWorld[1][2], g_prevWorld[1][3]);
        fxo_shader_fxo_cb_0[7] = float4(g_prevWorld[2][0], g_prevWorld[2][1], g_prevWorld[2][2], g_prevWorld[2][3]);
        fxo_shader_fxo_cb_0[8] = float4(g_prevWorld[3][0], g_prevWorld[3][1], g_prevWorld[3][2], g_prevWorld[3][3]);
        fxo_shader_fxo_cb_0[9] = float4(g_instancingStream[0][0][0], g_instancingStream[0][0][1], g_instancingStream[0][0][2], g_instancingStream[0][0][3]);
        fxo_shader_fxo_cb_0[10] = float4(g_instancingStream[0][1][0], g_instancingStream[0][1][1], g_instancingStream[0][1][2], g_instancingStream[0][1][3]);
        fxo_shader_fxo_cb_0[11] = float4(g_instancingStream[0][2][0], g_instancingStream[0][2][1], g_instancingStream[0][2][2], g_instancingStream[0][2][3]);
        fxo_shader_fxo_cb_0[12] = float4(g_instancingStream[0][3][0], g_instancingStream[0][3][1], g_instancingStream[0][3][2], g_instancingStream[0][3][3]);
        fxo_shader_fxo_cb_0[13] = float4(g_instancingStream[1][0][0], g_instancingStream[1][0][1], g_instancingStream[1][0][2], g_instancingStream[1][0][3]);
        fxo_shader_fxo_cb_0[14] = float4(g_instancingStream[1][1][0], g_instancingStream[1][1][1], g_instancingStream[1][1][2], g_instancingStream[1][1][3]);
        fxo_shader_fxo_cb_0[15] = float4(g_instancingStream[1][2][0], g_instancingStream[1][2][1], g_instancingStream[1][2][2], g_instancingStream[1][2][3]);
        fxo_shader_fxo_cb_0[16] = float4(g_instancingStream[1][3][0], g_instancingStream[1][3][1], g_instancingStream[1][3][2], g_instancingStream[1][3][3]);
        fxo_shader_fxo_cb_0[17] = float4(g_instancingStream[2][0][0], g_instancingStream[2][0][1], g_instancingStream[2][0][2], g_instancingStream[2][0][3]);
        fxo_shader_fxo_cb_0[18] = float4(g_instancingStream[2][1][0], g_instancingStream[2][1][1], g_instancingStream[2][1][2], g_instancingStream[2][1][3]);
        fxo_shader_fxo_cb_0[19] = float4(g_instancingStream[2][2][0], g_instancingStream[2][2][1], g_instancingStream[2][2][2], g_instancingStream[2][2][3]);
        fxo_shader_fxo_cb_0[20] = float4(g_instancingStream[2][3][0], g_instancingStream[2][3][1], g_instancingStream[2][3][2], g_instancingStream[2][3][3]);
        fxo_shader_fxo_cb_0[21] = float4(g_instancingStream[3][0][0], g_instancingStream[3][0][1], g_instancingStream[3][0][2], g_instancingStream[3][0][3]);
        fxo_shader_fxo_cb_0[22] = float4(g_instancingStream[3][1][0], g_instancingStream[3][1][1], g_instancingStream[3][1][2], g_instancingStream[3][1][3]);
        fxo_shader_fxo_cb_0[23] = float4(g_instancingStream[3][2][0], g_instancingStream[3][2][1], g_instancingStream[3][2][2], g_instancingStream[3][2][3]);
        fxo_shader_fxo_cb_0[24] = float4(g_instancingStream[3][3][0], g_instancingStream[3][3][1], g_instancingStream[3][3][2], g_instancingStream[3][3][3]);
        fxo_shader_fxo_cb_0[25] = float4(g_instancingStream[4][0][0], g_instancingStream[4][0][1], g_instancingStream[4][0][2], g_instancingStream[4][0][3]);
        fxo_shader_fxo_cb_0[26] = float4(g_instancingStream[4][1][0], g_instancingStream[4][1][1], g_instancingStream[4][1][2], g_instancingStream[4][1][3]);
        fxo_shader_fxo_cb_0[27] = float4(g_instancingStream[4][2][0], g_instancingStream[4][2][1], g_instancingStream[4][2][2], g_instancingStream[4][2][3]);
        fxo_shader_fxo_cb_0[28] = float4(g_instancingStream[4][3][0], g_instancingStream[4][3][1], g_instancingStream[4][3][2], g_instancingStream[4][3][3]);
        fxo_shader_fxo_cb_0[29] = float4(g_instancingStream[5][0][0], g_instancingStream[5][0][1], g_instancingStream[5][0][2], g_instancingStream[5][0][3]);
        fxo_shader_fxo_cb_0[30] = float4(g_instancingStream[5][1][0], g_instancingStream[5][1][1], g_instancingStream[5][1][2], g_instancingStream[5][1][3]);
        fxo_shader_fxo_cb_0[31] = float4(g_instancingStream[5][2][0], g_instancingStream[5][2][1], g_instancingStream[5][2][2], g_instancingStream[5][2][3]);
        fxo_shader_fxo_cb_0[32] = float4(g_instancingStream[5][3][0], g_instancingStream[5][3][1], g_instancingStream[5][3][2], g_instancingStream[5][3][3]);
        fxo_shader_fxo_cb_0[33] = float4(g_instancingStream[6][0][0], g_instancingStream[6][0][1], g_instancingStream[6][0][2], g_instancingStream[6][0][3]);
        fxo_shader_fxo_cb_0[34] = float4(g_instancingStream[6][1][0], g_instancingStream[6][1][1], g_instancingStream[6][1][2], g_instancingStream[6][1][3]);
        fxo_shader_fxo_cb_0[35] = float4(g_instancingStream[6][2][0], g_instancingStream[6][2][1], g_instancingStream[6][2][2], g_instancingStream[6][2][3]);
        fxo_shader_fxo_cb_0[36] = float4(g_instancingStream[6][3][0], g_instancingStream[6][3][1], g_instancingStream[6][3][2], g_instancingStream[6][3][3]);
        fxo_shader_fxo_cb_0[37] = float4(g_instancingStream[7][0][0], g_instancingStream[7][0][1], g_instancingStream[7][0][2], g_instancingStream[7][0][3]);
        fxo_shader_fxo_cb_0[38] = float4(g_instancingStream[7][1][0], g_instancingStream[7][1][1], g_instancingStream[7][1][2], g_instancingStream[7][1][3]);
        fxo_shader_fxo_cb_0[39] = float4(g_instancingStream[7][2][0], g_instancingStream[7][2][1], g_instancingStream[7][2][2], g_instancingStream[7][2][3]);
        fxo_shader_fxo_cb_0[40] = float4(g_instancingStream[7][3][0], g_instancingStream[7][3][1], g_instancingStream[7][3][2], g_instancingStream[7][3][3]);
        fxo_shader_fxo_cb_0[41] = float4(g_instancingStream[8][0][0], g_instancingStream[8][0][1], g_instancingStream[8][0][2], g_instancingStream[8][0][3]);
        fxo_shader_fxo_cb_0[42] = float4(g_instancingStream[8][1][0], g_instancingStream[8][1][1], g_instancingStream[8][1][2], g_instancingStream[8][1][3]);
        fxo_shader_fxo_cb_0[43] = float4(g_instancingStream[8][2][0], g_instancingStream[8][2][1], g_instancingStream[8][2][2], g_instancingStream[8][2][3]);
        fxo_shader_fxo_cb_0[44] = float4(g_instancingStream[8][3][0], g_instancingStream[8][3][1], g_instancingStream[8][3][2], g_instancingStream[8][3][3]);
        fxo_shader_fxo_cb_0[45] = float4(g_instancingStream[9][0][0], g_instancingStream[9][0][1], g_instancingStream[9][0][2], g_instancingStream[9][0][3]);
        fxo_shader_fxo_cb_0[46] = float4(g_instancingStream[9][1][0], g_instancingStream[9][1][1], g_instancingStream[9][1][2], g_instancingStream[9][1][3]);
        fxo_shader_fxo_cb_0[47] = float4(g_instancingStream[9][2][0], g_instancingStream[9][2][1], g_instancingStream[9][2][2], g_instancingStream[9][2][3]);
        fxo_shader_fxo_cb_0[48] = float4(g_instancingStream[9][3][0], g_instancingStream[9][3][1], g_instancingStream[9][3][2], g_instancingStream[9][3][3]);
        fxo_shader_fxo_cb_0[49] = float4(g_instancingStream[10][0][0], g_instancingStream[10][0][1], g_instancingStream[10][0][2], g_instancingStream[10][0][3]);
        fxo_shader_fxo_cb_0[50] = float4(g_instancingStream[10][1][0], g_instancingStream[10][1][1], g_instancingStream[10][1][2], g_instancingStream[10][1][3]);
        fxo_shader_fxo_cb_0[51] = float4(g_instancingStream[10][2][0], g_instancingStream[10][2][1], g_instancingStream[10][2][2], g_instancingStream[10][2][3]);
        fxo_shader_fxo_cb_0[52] = float4(g_instancingStream[10][3][0], g_instancingStream[10][3][1], g_instancingStream[10][3][2], g_instancingStream[10][3][3]);
        fxo_shader_fxo_cb_0[53] = float4(g_instancingStream[11][0][0], g_instancingStream[11][0][1], g_instancingStream[11][0][2], g_instancingStream[11][0][3]);
        fxo_shader_fxo_cb_0[54] = float4(g_instancingStream[11][1][0], g_instancingStream[11][1][1], g_instancingStream[11][1][2], g_instancingStream[11][1][3]);
        fxo_shader_fxo_cb_0[55] = float4(g_instancingStream[11][2][0], g_instancingStream[11][2][1], g_instancingStream[11][2][2], g_instancingStream[11][2][3]);
        fxo_shader_fxo_cb_0[56] = float4(g_instancingStream[11][3][0], g_instancingStream[11][3][1], g_instancingStream[11][3][2], g_instancingStream[11][3][3]);
        fxo_shader_fxo_cb_0[57] = float4(g_instancingStream[12][0][0], g_instancingStream[12][0][1], g_instancingStream[12][0][2], g_instancingStream[12][0][3]);
        fxo_shader_fxo_cb_0[58] = float4(g_instancingStream[12][1][0], g_instancingStream[12][1][1], g_instancingStream[12][1][2], g_instancingStream[12][1][3]);
        fxo_shader_fxo_cb_0[59] = float4(g_instancingStream[12][2][0], g_instancingStream[12][2][1], g_instancingStream[12][2][2], g_instancingStream[12][2][3]);
        fxo_shader_fxo_cb_0[60] = float4(g_instancingStream[12][3][0], g_instancingStream[12][3][1], g_instancingStream[12][3][2], g_instancingStream[12][3][3]);
        fxo_shader_fxo_cb_0[61] = float4(g_instancingStream[13][0][0], g_instancingStream[13][0][1], g_instancingStream[13][0][2], g_instancingStream[13][0][3]);
        fxo_shader_fxo_cb_0[62] = float4(g_instancingStream[13][1][0], g_instancingStream[13][1][1], g_instancingStream[13][1][2], g_instancingStream[13][1][3]);
        fxo_shader_fxo_cb_0[63] = float4(g_instancingStream[13][2][0], g_instancingStream[13][2][1], g_instancingStream[13][2][2], g_instancingStream[13][2][3]);
        fxo_shader_fxo_cb_0[64] = float4(g_instancingStream[13][3][0], g_instancingStream[13][3][1], g_instancingStream[13][3][2], g_instancingStream[13][3][3]);
        fxo_shader_fxo_cb_0[65] = float4(g_instancingStream[14][0][0], g_instancingStream[14][0][1], g_instancingStream[14][0][2], g_instancingStream[14][0][3]);
        fxo_shader_fxo_cb_0[66] = float4(g_instancingStream[14][1][0], g_instancingStream[14][1][1], g_instancingStream[14][1][2], g_instancingStream[14][1][3]);
        fxo_shader_fxo_cb_0[67] = float4(g_instancingStream[14][2][0], g_instancingStream[14][2][1], g_instancingStream[14][2][2], g_instancingStream[14][2][3]);
        fxo_shader_fxo_cb_0[68] = float4(g_instancingStream[14][3][0], g_instancingStream[14][3][1], g_instancingStream[14][3][2], g_instancingStream[14][3][3]);
        fxo_shader_fxo_cb_0[69] = float4(g_instancingStream[15][0][0], g_instancingStream[15][0][1], g_instancingStream[15][0][2], g_instancingStream[15][0][3]);
        fxo_shader_fxo_cb_0[70] = float4(g_instancingStream[15][1][0], g_instancingStream[15][1][1], g_instancingStream[15][1][2], g_instancingStream[15][1][3]);
        fxo_shader_fxo_cb_0[71] = float4(g_instancingStream[15][2][0], g_instancingStream[15][2][1], g_instancingStream[15][2][2], g_instancingStream[15][2][3]);
        fxo_shader_fxo_cb_0[72] = float4(g_instancingStream[15][3][0], g_instancingStream[15][3][1], g_instancingStream[15][3][2], g_instancingStream[15][3][3]);
        fxo_shader_fxo_cb_0[73] = float4(asfloat(alphaReference), asfloat((g_useNormalPackDXT1) ? 0xffffffffu : 0u), 0.0f, 0.0f);
        fxo_shader_fxo_cb_0[74] = float4(g_traceParams.x, g_traceParams.y, g_traceParams.z, g_traceParams.w);
        fxo_shader_fxo_cb_0[75] = float4(asfloat((g_enableTerrainBlending) ? 0xffffffffu : 0u), 0.0f, 0.0f, 0.0f);

        v0.xyzw = input.position0;
        v1.x = asfloat(input.normal0);
        v2.xy = input.texcoord0;
        v3.xyzw = input.color0;
        v4.x = input.texcoord4;

        r0.x = asuint((asfloat(uint4(v4.xxxx)))).x;
        r0.x = (r0.xxxx << ((2u).xxxx & 31u)).x;
        r1.xyz = asuint((v0.xyzx)).xyz;
        r1.w = asuint(((1.0f).xxxx)).w;
        r0.y = asuint((dot(fxo_shader_fxo_cb_0[(10 + asuint((asfloat(r0.xxxx)).x))].xyzw.xyzw, asfloat(r1.xyzw).xyzw).xxxx)).y;
        precise float4 fxo_shader_fxo_precise_278 = asfloat(r0.yyyy) * float4(g_viewProjMat[1][0], g_viewProjMat[1][1], g_viewProjMat[1][2], g_viewProjMat[1][3]).xyzw;
        r2.xyzw = asuint((fxo_shader_fxo_precise_278)).xyzw;
        r0.y = asuint((dot(fxo_shader_fxo_cb_0[(9 + asuint((asfloat(r0.xxxx)).x))].xyzw.xyzw, asfloat(r1.xyzw).xyzw).xxxx)).y;
        r0.x = asuint((dot(fxo_shader_fxo_cb_0[(11 + asuint((asfloat(r0.xxxx)).x))].xyzw.xyzw, asfloat(r1.xyzw).xyzw).xxxx)).x;
        precise float4 fxo_shader_fxo_precise_706 = mad(asfloat(r0.yyyy), float4(g_viewProjMat[0][0], g_viewProjMat[0][1], g_viewProjMat[0][2], g_viewProjMat[0][3]).xyzw, asfloat(r2.xyzw));
        r1.xyzw = asuint((fxo_shader_fxo_precise_706)).xyzw;
        precise float4 fxo_shader_fxo_precise_929 = mad(asfloat(r0.xxxx), float4(g_viewProjMat[2][0], g_viewProjMat[2][1], g_viewProjMat[2][2], g_viewProjMat[2][3]).xyzw, asfloat(r1.xyzw));
        r0.xyzw = asuint((fxo_shader_fxo_precise_929)).xyzw;
        precise float4 fxo_shader_fxo_precise_1152 = asfloat(r0.xyzw) + float4(g_viewProjMat[3][0], g_viewProjMat[3][1], g_viewProjMat[3][2], g_viewProjMat[3][3]).xyzw;
        r0.xyzw = asuint((fxo_shader_fxo_precise_1152)).xyzw;
        precise float4 fxo_shader_fxo_precise_1355 = float4(g_shadowAlgoParams.x, g_shadowAlgoParams.y, g_shadowAlgoParams.z, g_shadowAlgoParams.w).xxxx + (1e-04f).xxxx;
        r1.x = asuint((fxo_shader_fxo_precise_1355)).x;
        precise float4 fxo_shader_fxo_precise_1550 = mad(asfloat(r1.xxxx), asfloat(r0.wwww), asfloat(r0.zzzz));
        o0.z = (fxo_shader_fxo_precise_1550).z;
        o0.xyw = (asfloat(r0.xyxw)).xyw;
        o2.w = (asfloat(r0.zzzz)).w;
    }
    else if (fxo_selection0 == 1 || fxo_selection0 == 2) {
        float4 fxo_shader_fxo_cb_0[76];
        fxo_shader_fxo_cb_0[0] = float4(g_FSQuadTCAdjust.x, g_FSQuadTCAdjust.y, asfloat((dynamicObject) ? 0xffffffffu : 0u), asfloat((applyOverlay) ? 0xffffffffu : 0u));
        fxo_shader_fxo_cb_0[1] = float4(g_world[0][0], g_world[0][1], g_world[0][2], g_world[0][3]);
        fxo_shader_fxo_cb_0[2] = float4(g_world[1][0], g_world[1][1], g_world[1][2], g_world[1][3]);
        fxo_shader_fxo_cb_0[3] = float4(g_world[2][0], g_world[2][1], g_world[2][2], g_world[2][3]);
        fxo_shader_fxo_cb_0[4] = float4(g_world[3][0], g_world[3][1], g_world[3][2], g_world[3][3]);
        fxo_shader_fxo_cb_0[5] = float4(g_prevWorld[0][0], g_prevWorld[0][1], g_prevWorld[0][2], g_prevWorld[0][3]);
        fxo_shader_fxo_cb_0[6] = float4(g_prevWorld[1][0], g_prevWorld[1][1], g_prevWorld[1][2], g_prevWorld[1][3]);
        fxo_shader_fxo_cb_0[7] = float4(g_prevWorld[2][0], g_prevWorld[2][1], g_prevWorld[2][2], g_prevWorld[2][3]);
        fxo_shader_fxo_cb_0[8] = float4(g_prevWorld[3][0], g_prevWorld[3][1], g_prevWorld[3][2], g_prevWorld[3][3]);
        fxo_shader_fxo_cb_0[9] = float4(g_instancingStream[0][0][0], g_instancingStream[0][0][1], g_instancingStream[0][0][2], g_instancingStream[0][0][3]);
        fxo_shader_fxo_cb_0[10] = float4(g_instancingStream[0][1][0], g_instancingStream[0][1][1], g_instancingStream[0][1][2], g_instancingStream[0][1][3]);
        fxo_shader_fxo_cb_0[11] = float4(g_instancingStream[0][2][0], g_instancingStream[0][2][1], g_instancingStream[0][2][2], g_instancingStream[0][2][3]);
        fxo_shader_fxo_cb_0[12] = float4(g_instancingStream[0][3][0], g_instancingStream[0][3][1], g_instancingStream[0][3][2], g_instancingStream[0][3][3]);
        fxo_shader_fxo_cb_0[13] = float4(g_instancingStream[1][0][0], g_instancingStream[1][0][1], g_instancingStream[1][0][2], g_instancingStream[1][0][3]);
        fxo_shader_fxo_cb_0[14] = float4(g_instancingStream[1][1][0], g_instancingStream[1][1][1], g_instancingStream[1][1][2], g_instancingStream[1][1][3]);
        fxo_shader_fxo_cb_0[15] = float4(g_instancingStream[1][2][0], g_instancingStream[1][2][1], g_instancingStream[1][2][2], g_instancingStream[1][2][3]);
        fxo_shader_fxo_cb_0[16] = float4(g_instancingStream[1][3][0], g_instancingStream[1][3][1], g_instancingStream[1][3][2], g_instancingStream[1][3][3]);
        fxo_shader_fxo_cb_0[17] = float4(g_instancingStream[2][0][0], g_instancingStream[2][0][1], g_instancingStream[2][0][2], g_instancingStream[2][0][3]);
        fxo_shader_fxo_cb_0[18] = float4(g_instancingStream[2][1][0], g_instancingStream[2][1][1], g_instancingStream[2][1][2], g_instancingStream[2][1][3]);
        fxo_shader_fxo_cb_0[19] = float4(g_instancingStream[2][2][0], g_instancingStream[2][2][1], g_instancingStream[2][2][2], g_instancingStream[2][2][3]);
        fxo_shader_fxo_cb_0[20] = float4(g_instancingStream[2][3][0], g_instancingStream[2][3][1], g_instancingStream[2][3][2], g_instancingStream[2][3][3]);
        fxo_shader_fxo_cb_0[21] = float4(g_instancingStream[3][0][0], g_instancingStream[3][0][1], g_instancingStream[3][0][2], g_instancingStream[3][0][3]);
        fxo_shader_fxo_cb_0[22] = float4(g_instancingStream[3][1][0], g_instancingStream[3][1][1], g_instancingStream[3][1][2], g_instancingStream[3][1][3]);
        fxo_shader_fxo_cb_0[23] = float4(g_instancingStream[3][2][0], g_instancingStream[3][2][1], g_instancingStream[3][2][2], g_instancingStream[3][2][3]);
        fxo_shader_fxo_cb_0[24] = float4(g_instancingStream[3][3][0], g_instancingStream[3][3][1], g_instancingStream[3][3][2], g_instancingStream[3][3][3]);
        fxo_shader_fxo_cb_0[25] = float4(g_instancingStream[4][0][0], g_instancingStream[4][0][1], g_instancingStream[4][0][2], g_instancingStream[4][0][3]);
        fxo_shader_fxo_cb_0[26] = float4(g_instancingStream[4][1][0], g_instancingStream[4][1][1], g_instancingStream[4][1][2], g_instancingStream[4][1][3]);
        fxo_shader_fxo_cb_0[27] = float4(g_instancingStream[4][2][0], g_instancingStream[4][2][1], g_instancingStream[4][2][2], g_instancingStream[4][2][3]);
        fxo_shader_fxo_cb_0[28] = float4(g_instancingStream[4][3][0], g_instancingStream[4][3][1], g_instancingStream[4][3][2], g_instancingStream[4][3][3]);
        fxo_shader_fxo_cb_0[29] = float4(g_instancingStream[5][0][0], g_instancingStream[5][0][1], g_instancingStream[5][0][2], g_instancingStream[5][0][3]);
        fxo_shader_fxo_cb_0[30] = float4(g_instancingStream[5][1][0], g_instancingStream[5][1][1], g_instancingStream[5][1][2], g_instancingStream[5][1][3]);
        fxo_shader_fxo_cb_0[31] = float4(g_instancingStream[5][2][0], g_instancingStream[5][2][1], g_instancingStream[5][2][2], g_instancingStream[5][2][3]);
        fxo_shader_fxo_cb_0[32] = float4(g_instancingStream[5][3][0], g_instancingStream[5][3][1], g_instancingStream[5][3][2], g_instancingStream[5][3][3]);
        fxo_shader_fxo_cb_0[33] = float4(g_instancingStream[6][0][0], g_instancingStream[6][0][1], g_instancingStream[6][0][2], g_instancingStream[6][0][3]);
        fxo_shader_fxo_cb_0[34] = float4(g_instancingStream[6][1][0], g_instancingStream[6][1][1], g_instancingStream[6][1][2], g_instancingStream[6][1][3]);
        fxo_shader_fxo_cb_0[35] = float4(g_instancingStream[6][2][0], g_instancingStream[6][2][1], g_instancingStream[6][2][2], g_instancingStream[6][2][3]);
        fxo_shader_fxo_cb_0[36] = float4(g_instancingStream[6][3][0], g_instancingStream[6][3][1], g_instancingStream[6][3][2], g_instancingStream[6][3][3]);
        fxo_shader_fxo_cb_0[37] = float4(g_instancingStream[7][0][0], g_instancingStream[7][0][1], g_instancingStream[7][0][2], g_instancingStream[7][0][3]);
        fxo_shader_fxo_cb_0[38] = float4(g_instancingStream[7][1][0], g_instancingStream[7][1][1], g_instancingStream[7][1][2], g_instancingStream[7][1][3]);
        fxo_shader_fxo_cb_0[39] = float4(g_instancingStream[7][2][0], g_instancingStream[7][2][1], g_instancingStream[7][2][2], g_instancingStream[7][2][3]);
        fxo_shader_fxo_cb_0[40] = float4(g_instancingStream[7][3][0], g_instancingStream[7][3][1], g_instancingStream[7][3][2], g_instancingStream[7][3][3]);
        fxo_shader_fxo_cb_0[41] = float4(g_instancingStream[8][0][0], g_instancingStream[8][0][1], g_instancingStream[8][0][2], g_instancingStream[8][0][3]);
        fxo_shader_fxo_cb_0[42] = float4(g_instancingStream[8][1][0], g_instancingStream[8][1][1], g_instancingStream[8][1][2], g_instancingStream[8][1][3]);
        fxo_shader_fxo_cb_0[43] = float4(g_instancingStream[8][2][0], g_instancingStream[8][2][1], g_instancingStream[8][2][2], g_instancingStream[8][2][3]);
        fxo_shader_fxo_cb_0[44] = float4(g_instancingStream[8][3][0], g_instancingStream[8][3][1], g_instancingStream[8][3][2], g_instancingStream[8][3][3]);
        fxo_shader_fxo_cb_0[45] = float4(g_instancingStream[9][0][0], g_instancingStream[9][0][1], g_instancingStream[9][0][2], g_instancingStream[9][0][3]);
        fxo_shader_fxo_cb_0[46] = float4(g_instancingStream[9][1][0], g_instancingStream[9][1][1], g_instancingStream[9][1][2], g_instancingStream[9][1][3]);
        fxo_shader_fxo_cb_0[47] = float4(g_instancingStream[9][2][0], g_instancingStream[9][2][1], g_instancingStream[9][2][2], g_instancingStream[9][2][3]);
        fxo_shader_fxo_cb_0[48] = float4(g_instancingStream[9][3][0], g_instancingStream[9][3][1], g_instancingStream[9][3][2], g_instancingStream[9][3][3]);
        fxo_shader_fxo_cb_0[49] = float4(g_instancingStream[10][0][0], g_instancingStream[10][0][1], g_instancingStream[10][0][2], g_instancingStream[10][0][3]);
        fxo_shader_fxo_cb_0[50] = float4(g_instancingStream[10][1][0], g_instancingStream[10][1][1], g_instancingStream[10][1][2], g_instancingStream[10][1][3]);
        fxo_shader_fxo_cb_0[51] = float4(g_instancingStream[10][2][0], g_instancingStream[10][2][1], g_instancingStream[10][2][2], g_instancingStream[10][2][3]);
        fxo_shader_fxo_cb_0[52] = float4(g_instancingStream[10][3][0], g_instancingStream[10][3][1], g_instancingStream[10][3][2], g_instancingStream[10][3][3]);
        fxo_shader_fxo_cb_0[53] = float4(g_instancingStream[11][0][0], g_instancingStream[11][0][1], g_instancingStream[11][0][2], g_instancingStream[11][0][3]);
        fxo_shader_fxo_cb_0[54] = float4(g_instancingStream[11][1][0], g_instancingStream[11][1][1], g_instancingStream[11][1][2], g_instancingStream[11][1][3]);
        fxo_shader_fxo_cb_0[55] = float4(g_instancingStream[11][2][0], g_instancingStream[11][2][1], g_instancingStream[11][2][2], g_instancingStream[11][2][3]);
        fxo_shader_fxo_cb_0[56] = float4(g_instancingStream[11][3][0], g_instancingStream[11][3][1], g_instancingStream[11][3][2], g_instancingStream[11][3][3]);
        fxo_shader_fxo_cb_0[57] = float4(g_instancingStream[12][0][0], g_instancingStream[12][0][1], g_instancingStream[12][0][2], g_instancingStream[12][0][3]);
        fxo_shader_fxo_cb_0[58] = float4(g_instancingStream[12][1][0], g_instancingStream[12][1][1], g_instancingStream[12][1][2], g_instancingStream[12][1][3]);
        fxo_shader_fxo_cb_0[59] = float4(g_instancingStream[12][2][0], g_instancingStream[12][2][1], g_instancingStream[12][2][2], g_instancingStream[12][2][3]);
        fxo_shader_fxo_cb_0[60] = float4(g_instancingStream[12][3][0], g_instancingStream[12][3][1], g_instancingStream[12][3][2], g_instancingStream[12][3][3]);
        fxo_shader_fxo_cb_0[61] = float4(g_instancingStream[13][0][0], g_instancingStream[13][0][1], g_instancingStream[13][0][2], g_instancingStream[13][0][3]);
        fxo_shader_fxo_cb_0[62] = float4(g_instancingStream[13][1][0], g_instancingStream[13][1][1], g_instancingStream[13][1][2], g_instancingStream[13][1][3]);
        fxo_shader_fxo_cb_0[63] = float4(g_instancingStream[13][2][0], g_instancingStream[13][2][1], g_instancingStream[13][2][2], g_instancingStream[13][2][3]);
        fxo_shader_fxo_cb_0[64] = float4(g_instancingStream[13][3][0], g_instancingStream[13][3][1], g_instancingStream[13][3][2], g_instancingStream[13][3][3]);
        fxo_shader_fxo_cb_0[65] = float4(g_instancingStream[14][0][0], g_instancingStream[14][0][1], g_instancingStream[14][0][2], g_instancingStream[14][0][3]);
        fxo_shader_fxo_cb_0[66] = float4(g_instancingStream[14][1][0], g_instancingStream[14][1][1], g_instancingStream[14][1][2], g_instancingStream[14][1][3]);
        fxo_shader_fxo_cb_0[67] = float4(g_instancingStream[14][2][0], g_instancingStream[14][2][1], g_instancingStream[14][2][2], g_instancingStream[14][2][3]);
        fxo_shader_fxo_cb_0[68] = float4(g_instancingStream[14][3][0], g_instancingStream[14][3][1], g_instancingStream[14][3][2], g_instancingStream[14][3][3]);
        fxo_shader_fxo_cb_0[69] = float4(g_instancingStream[15][0][0], g_instancingStream[15][0][1], g_instancingStream[15][0][2], g_instancingStream[15][0][3]);
        fxo_shader_fxo_cb_0[70] = float4(g_instancingStream[15][1][0], g_instancingStream[15][1][1], g_instancingStream[15][1][2], g_instancingStream[15][1][3]);
        fxo_shader_fxo_cb_0[71] = float4(g_instancingStream[15][2][0], g_instancingStream[15][2][1], g_instancingStream[15][2][2], g_instancingStream[15][2][3]);
        fxo_shader_fxo_cb_0[72] = float4(g_instancingStream[15][3][0], g_instancingStream[15][3][1], g_instancingStream[15][3][2], g_instancingStream[15][3][3]);
        fxo_shader_fxo_cb_0[73] = float4(asfloat(alphaReference), asfloat((g_useNormalPackDXT1) ? 0xffffffffu : 0u), 0.0f, 0.0f);
        fxo_shader_fxo_cb_0[74] = float4(g_traceParams.x, g_traceParams.y, g_traceParams.z, g_traceParams.w);
        fxo_shader_fxo_cb_0[75] = float4(asfloat((g_enableTerrainBlending) ? 0xffffffffu : 0u), 0.0f, 0.0f, 0.0f);

        v0.xyzw = input.position0;
        v1.x = asfloat(input.normal0);
        v2.xy = input.texcoord0;
        v3.xyzw = input.color0;
        v4.x = input.texcoord4;

        r0.x = asuint((asfloat(uint4(v4.xxxx)))).x;
        r0.x = (r0.xxxx << ((2u).xxxx & 31u)).x;
        r1.xyz = asuint((v0.xyzx)).xyz;
        r1.w = asuint(((1.0f).xxxx)).w;
        r0.y = asuint((dot(fxo_shader_fxo_cb_0[(10 + asuint((asfloat(r0.xxxx)).x))].xyzw.xyzw, asfloat(r1.xyzw).xyzw).xxxx)).y;
        precise float4 fxo_shader_fxo_precise_278 = asfloat(r0.yyyy) * float4(g_viewProjMat[1][0], g_viewProjMat[1][1], g_viewProjMat[1][2], g_viewProjMat[1][3]).xyzw;
        r2.xyzw = asuint((fxo_shader_fxo_precise_278)).xyzw;
        r0.y = asuint((dot(fxo_shader_fxo_cb_0[(9 + asuint((asfloat(r0.xxxx)).x))].xyzw.xyzw, asfloat(r1.xyzw).xyzw).xxxx)).y;
        r0.x = asuint((dot(fxo_shader_fxo_cb_0[(11 + asuint((asfloat(r0.xxxx)).x))].xyzw.xyzw, asfloat(r1.xyzw).xyzw).xxxx)).x;
        precise float4 fxo_shader_fxo_precise_706 = mad(asfloat(r0.yyyy), float4(g_viewProjMat[0][0], g_viewProjMat[0][1], g_viewProjMat[0][2], g_viewProjMat[0][3]).xyzw, asfloat(r2.xyzw));
        r1.xyzw = asuint((fxo_shader_fxo_precise_706)).xyzw;
        precise float4 fxo_shader_fxo_precise_929 = mad(asfloat(r0.xxxx), float4(g_viewProjMat[2][0], g_viewProjMat[2][1], g_viewProjMat[2][2], g_viewProjMat[2][3]).xyzw, asfloat(r1.xyzw));
        r0.xyzw = asuint((fxo_shader_fxo_precise_929)).xyzw;
        precise float4 fxo_shader_fxo_precise_1152 = asfloat(r0.xyzw) + float4(g_viewProjMat[3][0], g_viewProjMat[3][1], g_viewProjMat[3][2], g_viewProjMat[3][3]).xyzw;
        r0.xyzw = asuint((fxo_shader_fxo_precise_1152)).xyzw;
        o0.xyzw = (asfloat(r0.xyzw)).xyzw;
        o2.w = (asfloat(r0.zzzz)).w;
    }
    else {
        precise float4 fxo_shader_fxo_precise_1375 = mad(asfloat(r0.xxxx), float4(g_asmIndexTexMat[2][0], g_asmIndexTexMat[2][1], g_asmIndexTexMat[2][2], g_asmIndexTexMat[2][3]).xxyz, asfloat(r0.yyzw));
        r0.yzw = asuint((fxo_shader_fxo_precise_1375)).yzw;
        precise float4 fxo_shader_fxo_precise_1610 = mad(asfloat(r0.xxxx), float4(g_viewProjMat[2][0], g_viewProjMat[2][1], g_viewProjMat[2][2], g_viewProjMat[2][3]).xyzw, asfloat(r1.xyzw));
        r1.xyzw = asuint((fxo_shader_fxo_precise_1610)).xyzw;
        precise float4 fxo_shader_fxo_precise_1835 = asfloat(r1.xyzw) + float4(g_viewProjMat[3][0], g_viewProjMat[3][1], g_viewProjMat[3][2], g_viewProjMat[3][3]).xyzw;
        r1.xyzw = asuint((fxo_shader_fxo_precise_1835)).xyzw;
        precise float4 fxo_shader_fxo_precise_2038 = asfloat(r0.yzwy) + float4(g_asmIndexTexMat[3][0], g_asmIndexTexMat[3][1], g_asmIndexTexMat[3][2], g_asmIndexTexMat[3][3]).xyzx;
        o2.xyz = (fxo_shader_fxo_precise_2038).xyz;
        o0.xyzw = (asfloat(r1.xyzw)).xyzw;
        o2.w = (asfloat(r1.zzzz)).w;
    }
    o1.xy = (v2.xyxx).xy;
    if (fxo_selection0 == 0 || fxo_selection0 == 1 || fxo_selection0 == 2) {
        o2.xyz = (float4(0.0f, 0.0f, 0.0f, 0.0f)).xyz;
    }
    output.sv_position0 = o0.xyzw;
    output.texcoord0 = o1.xy;
    output.texcoord1 = o2.xyzw;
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
            DepthAccess = READ_WRITE;
            DepthBias = 0.0;
            SlopeScaledDepthBias = 0.0;
            DepthFunc = ((g_reverseDepthEnable) ? GEQUAL : LEQUAL);
            CullMode = ((doubleSided) ? NONE : CCW);
            FillMode = ((g_useWireFrame) ? WIREFRAME : SOLID);
            StencilFunc = ALWAYS;
            StencilFail = KEEP;
            StencilDepthFail = KEEP;
            StencilPass = REPLACE;
            StencilRef = 128;
            StencilMask = 240;
            StencilWriteMask = 240;
            ColorWriteMask0 = ALL;
            ColorWriteMask1 = ALL;
            ColorWriteMask2 = ALL;
            ColorWriteMask3 = ((g_writeGBufferVelocity) ? ALL : NONE);
            ColorWriteMask4 = NONE;
            MultisampleEnable = false;
            AlphaToCoverage = false;
        };
        VertexShader = compile vs_4_0 fxo_entry0();
        PixelShader = compile ps_4_0 fxo_entry1(alphaTestEnable, g_enableAO, g_writeGBufferVelocity);
    }
}

technique ColorInstanced < int renderType = 0; int channelType = 0; int skinned = 0; int instanced = 1; int dualUV = 0; >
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
            CullMode = ((doubleSided) ? NONE : CCW);
            FillMode = ((g_useWireFrame) ? WIREFRAME : SOLID);
            StencilFunc = ALWAYS;
            StencilFail = KEEP;
            StencilDepthFail = KEEP;
            StencilPass = REPLACE;
            StencilRef = 128;
            StencilMask = 240;
            StencilWriteMask = 240;
            ColorWriteMask0 = ALL;
            ColorWriteMask1 = ALL;
            ColorWriteMask2 = ALL;
            ColorWriteMask3 = ((g_writeGBufferVelocity) ? ALL : NONE);
            ColorWriteMask4 = NONE;
            MultisampleEnable = false;
            AlphaToCoverage = false;
        };
        VertexShader = compile vs_4_0 fxo_entry2();
        PixelShader = compile ps_4_0 fxo_entry1(alphaTestEnable, g_enableAO, g_writeGBufferVelocity);
    }
}

technique Shadow < int renderType = 1; int channelType = 0; int skinned = 0; int instanced = 0; int dualUV = 0; >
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
            SlopeScaledDepthBias = ((g_useSlopeScaledDepthBias) ? 2.0 : 0.0);
            DepthFunc = ((g_reverseDepthEnable) ? GEQUAL : LEQUAL);
            CullMode = ((doubleSided) ? NONE : CCW);
            FillMode = SOLID;
            StencilFunc = ALWAYS;
            StencilFail = KEEP;
            StencilDepthFail = KEEP;
            StencilPass = REPLACE;
            StencilRef = 128;
            StencilMask = 240;
            StencilWriteMask = 240;
            ColorWriteMask0 = g_shadowColorWriteMask;
            ColorWriteMask1 = NONE;
            ColorWriteMask2 = NONE;
            ColorWriteMask3 = NONE;
            ColorWriteMask4 = NONE;
            MultisampleEnable = false;
            AlphaToCoverage = false;
        };
        VertexShader = compile vs_4_0 fxo_entry3(g_shadowAlgo);
        PixelShader = compile ps_4_0 fxo_entry4(alphaTestEnable, g_shadowAlgo);
    }
}

technique ShadowInstanced < int renderType = 1; int channelType = 0; int skinned = 0; int instanced = 1; int dualUV = 0; >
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
            SlopeScaledDepthBias = ((g_useSlopeScaledDepthBias) ? 2.0 : 0.0);
            DepthFunc = ((g_reverseDepthEnable) ? GEQUAL : LEQUAL);
            CullMode = ((doubleSided) ? NONE : CCW);
            FillMode = SOLID;
            StencilFunc = ALWAYS;
            StencilFail = KEEP;
            StencilDepthFail = KEEP;
            StencilPass = REPLACE;
            StencilRef = 128;
            StencilMask = 240;
            StencilWriteMask = 240;
            ColorWriteMask0 = g_shadowColorWriteMask;
            ColorWriteMask1 = NONE;
            ColorWriteMask2 = NONE;
            ColorWriteMask3 = NONE;
            ColorWriteMask4 = NONE;
            MultisampleEnable = false;
            AlphaToCoverage = false;
        };
        VertexShader = compile vs_4_0 fxo_entry5(g_shadowAlgo);
        PixelShader = compile ps_4_0 fxo_entry4(alphaTestEnable, g_shadowAlgo);
    }
}

