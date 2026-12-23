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
    float2 texcoord0 : TEXCOORD0;
    float3 texcoord1 : TEXCOORD1;
    float3 texcoord2 : TEXCOORD2;
    float3 texcoord3 : TEXCOORD3;
    float3 texcoord4 : TEXCOORD4;
    float4 texcoord5 : TEXCOORD5;
};

struct PS_OUTPUT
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
    uint4 r0 = 0u;
    uint4 r1 = 0u;
    uint4 r2 = 0u;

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
    precise float4 fxo_shader_fxo_precise_713 = asfloat(r0.yyyy) * float4(g_viewProjMat[1][0], g_viewProjMat[1][1], g_viewProjMat[1][2], g_viewProjMat[1][3]).xyzw;
    r1.xyzw = asuint((fxo_shader_fxo_precise_713)).xyzw;
    precise float4 fxo_shader_fxo_precise_914 = mad(asfloat(r0.xxxx), float4(g_viewProjMat[0][0], g_viewProjMat[0][1], g_viewProjMat[0][2], g_viewProjMat[0][3]).xyzw, asfloat(r1.xyzw));
    r1.xyzw = asuint((fxo_shader_fxo_precise_914)).xyzw;
    precise float4 fxo_shader_fxo_precise_1137 = mad(asfloat(r0.zzzz), float4(g_viewProjMat[2][0], g_viewProjMat[2][1], g_viewProjMat[2][2], g_viewProjMat[2][3]).xyzw, asfloat(r1.xyzw));
    r1.xyzw = asuint((fxo_shader_fxo_precise_1137)).xyzw;
    precise float4 fxo_shader_fxo_precise_1362 = asfloat(r1.xyzw) + float4(g_viewProjMat[3][0], g_viewProjMat[3][1], g_viewProjMat[3][2], g_viewProjMat[3][3]).xyzw;
    o0.xyzw = (fxo_shader_fxo_precise_1362).xyzw;
    o1.xy = (v4.xyxx).xy;
    r1.y = (asuint(v1.xxxx) >> ((8u).xxxx & 31u)).y;
    r1.z = (asuint(v1.xxxx) >> ((16u).xxxx & 31u)).z;
    r1.xy = (r1.yzyy & uint4(255u, 255u, 0u, 0u)).xy;
    r1.yz = asuint((float4(r1.xxyx))).yz;
    r0.w = (asuint(v1.xxxx) & (255u).xxxx).w;
    r1.x = asuint((float4(r0.wwww))).x;
    precise float4 fxo_shader_fxo_precise_1872 = mad(asfloat(r1.xyzx), float4(0.007874016f, 0.007874016f, 0.007874016f, 0.0f), float4(-1.0f, -1.0f, -1.0f, 0.0f));
    r1.xyz = asuint((fxo_shader_fxo_precise_1872)).xyz;
    precise float4 fxo_shader_fxo_precise_2036 = asfloat(r1.yyyy) * float4(g_world[1][0], g_world[1][1], g_world[1][2], g_world[1][3]).xyzx;
    r2.xyz = asuint((fxo_shader_fxo_precise_2036)).xyz;
    precise float4 fxo_shader_fxo_precise_2213 = mad(asfloat(r1.xxxx), float4(g_world[0][0], g_world[0][1], g_world[0][2], g_world[0][3]).xyxz, asfloat(r2.xyxz));
    r1.xyw = asuint((fxo_shader_fxo_precise_2213)).xyw;
    precise float4 fxo_shader_fxo_precise_2412 = mad(asfloat(r1.zzzz), float4(g_world[2][0], g_world[2][1], g_world[2][2], g_world[2][3]).xyzx, asfloat(r1.xywx));
    r1.xyz = asuint((fxo_shader_fxo_precise_2412)).xyz;
    r0.w = asuint((dot(asfloat(r1.xyzx).xyz, asfloat(r1.xyzx).xyz).xxxx)).w;
    r0.w = asuint((rsqrt(asfloat(r0.wwww)))).w;
    precise float4 fxo_shader_fxo_precise_2736 = asfloat(r0.wwww) * asfloat(r1.xyzx);
    o2.xyz = (fxo_shader_fxo_precise_2736).xyz;
    r1.y = (asuint(v3.xxxx) >> ((8u).xxxx & 31u)).y;
    r1.z = (asuint(v3.xxxx) >> ((16u).xxxx & 31u)).z;
    r1.xy = (r1.yzyy & uint4(255u, 255u, 0u, 0u)).xy;
    r1.yz = asuint((float4(r1.xxyx))).yz;
    r0.w = (asuint(v3.xxxx) & (255u).xxxx).w;
    r1.x = asuint((float4(r0.wwww))).x;
    precise float4 fxo_shader_fxo_precise_3139 = mad(asfloat(r1.xyzx), float4(0.007874016f, 0.007874016f, 0.007874016f, 0.0f), float4(-1.0f, -1.0f, -1.0f, 0.0f));
    r1.xyz = asuint((fxo_shader_fxo_precise_3139)).xyz;
    precise float4 fxo_shader_fxo_precise_3309 = asfloat(r1.yyyy) * float4(g_world[1][0], g_world[1][1], g_world[1][2], g_world[1][3]).xyzx;
    r2.xyz = asuint((fxo_shader_fxo_precise_3309)).xyz;
    precise float4 fxo_shader_fxo_precise_3486 = mad(asfloat(r1.xxxx), float4(g_world[0][0], g_world[0][1], g_world[0][2], g_world[0][3]).xyxz, asfloat(r2.xyxz));
    r1.xyw = asuint((fxo_shader_fxo_precise_3486)).xyw;
    precise float4 fxo_shader_fxo_precise_3685 = mad(asfloat(r1.zzzz), float4(g_world[2][0], g_world[2][1], g_world[2][2], g_world[2][3]).xyzx, asfloat(r1.xywx));
    r1.xyz = asuint((fxo_shader_fxo_precise_3685)).xyz;
    r0.w = asuint((dot(asfloat(r1.xyzx).xyz, asfloat(r1.xyzx).xyz).xxxx)).w;
    r0.w = asuint((rsqrt(asfloat(r0.wwww)))).w;
    precise float4 fxo_shader_fxo_precise_4009 = asfloat(r0.wwww) * asfloat(r1.xyzx);
    o3.xyz = (fxo_shader_fxo_precise_4009).xyz;
    r1.y = (asuint(v2.xxxx) >> ((8u).xxxx & 31u)).y;
    r1.z = (asuint(v2.xxxx) >> ((16u).xxxx & 31u)).z;
    r1.xy = (r1.yzyy & uint4(255u, 255u, 0u, 0u)).xy;
    r1.yz = asuint((float4(r1.xxyx))).yz;
    r0.w = (asuint(v2.xxxx) & (255u).xxxx).w;
    r1.x = asuint((float4(r0.wwww))).x;
    precise float4 fxo_shader_fxo_precise_4412 = mad(asfloat(r1.xyzx), float4(0.007874016f, 0.007874016f, 0.007874016f, 0.0f), float4(-1.0f, -1.0f, -1.0f, 0.0f));
    r1.xyz = asuint((fxo_shader_fxo_precise_4412)).xyz;
    precise float4 fxo_shader_fxo_precise_4584 = asfloat(r1.yyyy) * float4(g_world[1][0], g_world[1][1], g_world[1][2], g_world[1][3]).xyzx;
    r2.xyz = asuint((fxo_shader_fxo_precise_4584)).xyz;
    precise float4 fxo_shader_fxo_precise_4761 = mad(asfloat(r1.xxxx), float4(g_world[0][0], g_world[0][1], g_world[0][2], g_world[0][3]).xyxz, asfloat(r2.xyxz));
    r1.xyw = asuint((fxo_shader_fxo_precise_4761)).xyw;
    precise float4 fxo_shader_fxo_precise_4960 = mad(asfloat(r1.zzzz), float4(g_world[2][0], g_world[2][1], g_world[2][2], g_world[2][3]).xyzx, asfloat(r1.xywx));
    r1.xyz = asuint((fxo_shader_fxo_precise_4960)).xyz;
    r0.w = asuint((dot(asfloat(r1.xyzx).xyz, asfloat(r1.xyzx).xyz).xxxx)).w;
    r0.w = asuint((rsqrt(asfloat(r0.wwww)))).w;
    precise float4 fxo_shader_fxo_precise_5284 = asfloat(r0.wwww) * asfloat(r1.xyzx);
    o4.xyz = (fxo_shader_fxo_precise_5284).xyz;
    o5.xyz = (asfloat(r0.xyzx)).xyz;
    precise float4 fxo_shader_fxo_precise_5435 = asfloat(r0.xzxz) + (-float4(g_fogParams.m_innerBB.x, g_fogParams.m_innerBB.y, g_fogParams.m_innerBB.z, g_fogParams.m_innerBB.w).xyzw);
    r1.xyzw = asuint((fxo_shader_fxo_precise_5435)).xyzw;
    precise float4 fxo_shader_fxo_precise_5657 = saturate(asfloat(r1.xyzw) * float4(g_fogParams.m_outerBB.x, g_fogParams.m_outerBB.y, g_fogParams.m_outerBB.z, g_fogParams.m_outerBB.w).xyzw);
    r1.xyzw = asuint((fxo_shader_fxo_precise_5657)).xyzw;
    r1.xy = asuint((max(asfloat(r1.ywyy), asfloat(r1.xzxx)))).xy;
    r0.w = asuint((max(asfloat(r1.yyyy), asfloat(r1.xxxx)))).w;
    precise float4 fxo_shader_fxo_precise_6016 = mad((-asfloat(r0.yyyy)), (0.001f).xxxx, float4(g_fogParams.m_scatterStartEnabled.x, g_fogParams.m_scatterStartEnabled.y, g_fogParams.m_scatterStartEnabled.z, g_fogParams.m_scatterStartEnabled.w).zzzz);
    r1.x = asuint((fxo_shader_fxo_precise_6016)).x;
    precise float4 fxo_shader_fxo_precise_6297 = asfloat(r0.xyzx) + (-float4(g_cameraPos.x, g_cameraPos.y, g_cameraPos.z, g_cameraPos.w).xyzx);
    r0.xyz = asuint((fxo_shader_fxo_precise_6297)).xyz;
    precise float4 fxo_shader_fxo_precise_6477 = saturate(asfloat(r1.xxxx) * float4(g_fogParams.m_scatterStartEnabled.x, g_fogParams.m_scatterStartEnabled.y, g_fogParams.m_scatterStartEnabled.z, g_fogParams.m_scatterStartEnabled.w).wwww);
    r1.x = asuint((fxo_shader_fxo_precise_6477)).x;
    precise float4 fxo_shader_fxo_precise_6748 = asfloat(r0.wwww) * asfloat(r1.xxxx);
    r0.w = asuint((fxo_shader_fxo_precise_6748)).w;
    r1.x = asuint((asfloat((float4(0.0f, 0.0f, 0.0f, 0.0f) != float4(g_fogParams.m_colorEdgeFog.x, g_fogParams.m_colorEdgeFog.y, g_fogParams.m_colorEdgeFog.z, g_fogParams.m_colorEdgeFog.w).wwww) ? 0xffffffffu : 0u))).x;
    r0.w = (r0.wwww & r1.xxxx).w;
    r1.x = asuint((asfloat(((0.001f).xxxx < abs(asfloat(r0.yyyy))) ? 0xffffffffu : 0u))).x;
    r1.x = asuint((asuint(asfloat(r1.xxxx)) != 0u ? asfloat(r0.yyyy) : (0.001f).xxxx)).x;
    r0.x = asuint((dot(asfloat(r0.xyzx).xyz, asfloat(r0.xyzx).xyz).xxxx)).x;
    precise float4 fxo_shader_fxo_precise_7375 = asfloat(r1.xxxx) * float4(g_fogParams.m_densityHeightFalloffDistance.x, g_fogParams.m_densityHeightFalloffDistance.y, g_fogParams.m_densityHeightFalloffDistance.z, g_fogParams.m_densityHeightFalloffDistance.w).yyyy;
    r0.y = asuint((fxo_shader_fxo_precise_7375)).y;
    r0.z = asuint((exp2((-asfloat(r0.yyyy))))).z;
    precise float4 fxo_shader_fxo_precise_7722 = (-asfloat(r0.zzzz)) + (1.0f).xxxx;
    r0.z = asuint((fxo_shader_fxo_precise_7722)).z;
    precise float4 fxo_shader_fxo_precise_7838 = asfloat(r0.zzzz) * float4(g_fogParamsView.x, g_fogParamsView.y, g_fogParamsView.z, g_fogParamsView.w).xxxx;
    r0.z = asuint((fxo_shader_fxo_precise_7838)).z;
    precise float4 fxo_shader_fxo_precise_8027 = asfloat(r0.zzzz) / asfloat(r0.yyyy);
    r0.y = asuint((fxo_shader_fxo_precise_8027)).y;
    r0.z = asuint((rsqrt(asfloat(r0.xxxx)))).z;
    precise float4 fxo_shader_fxo_precise_8193 = mad(asfloat(r0.xxxx), asfloat(r0.zzzz), (-float4(g_fogParams.m_densityHeightFalloffDistance.x, g_fogParams.m_densityHeightFalloffDistance.y, g_fogParams.m_densityHeightFalloffDistance.z, g_fogParams.m_densityHeightFalloffDistance.w).zzzz));
    r0.x = asuint((fxo_shader_fxo_precise_8193)).x;
    r0.x = asuint((max(asfloat(r0.xxxx), (0.0f).xxxx))).x;
    precise float4 fxo_shader_fxo_precise_8574 = asfloat(r0.xxxx) * asfloat(r0.yyyy);
    r0.x = asuint((fxo_shader_fxo_precise_8574)).x;
    r0.x = asuint((exp2((-asfloat(r0.xxxx))))).x;
    r0.x = asuint((min(asfloat(r0.xxxx), (1.0f).xxxx))).x;
    precise float4 fxo_shader_fxo_precise_8801 = (-asfloat(r0.xxxx)) + (1.0f).xxxx;
    r0.x = asuint((fxo_shader_fxo_precise_8801)).x;
    precise float4 fxo_shader_fxo_precise_8917 = (-asfloat(r0.xxxx)) + (1.0f).xxxx;
    r0.y = asuint((fxo_shader_fxo_precise_8917)).y;
    precise float4 fxo_shader_fxo_precise_9033 = mad(asfloat(r0.wwww), asfloat(r0.yyyy), asfloat(r0.xxxx));
    r0.x = asuint((fxo_shader_fxo_precise_9033)).x;
    precise float4 fxo_shader_fxo_precise_9173 = asfloat(r0.xxxx) * float4(g_fogParams.m_colorEdgeFog.x, g_fogParams.m_colorEdgeFog.y, g_fogParams.m_colorEdgeFog.z, g_fogParams.m_colorEdgeFog.w).xxyz;
    r0.yzw = asuint((fxo_shader_fxo_precise_9173)).yzw;
    precise float4 fxo_shader_fxo_precise_9410 = mad((-asfloat(r0.xxxx)), float4(g_fogParams.m_scatterStartEnabled.x, g_fogParams.m_scatterStartEnabled.y, g_fogParams.m_scatterStartEnabled.z, g_fogParams.m_scatterStartEnabled.w).yyyy, (1.0f).xxxx);
    r1.w = asuint((fxo_shader_fxo_precise_9410)).w;
    precise float4 fxo_shader_fxo_precise_9691 = asfloat(r0.yzwy) * float4(g_fogParams.m_scatterStartEnabled.x, g_fogParams.m_scatterStartEnabled.y, g_fogParams.m_scatterStartEnabled.z, g_fogParams.m_scatterStartEnabled.w).yyyy;
    r1.xyz = asuint((fxo_shader_fxo_precise_9691)).xyz;
    precise float4 fxo_shader_fxo_precise_9956 = mad(asfloat(r1.xyzx), float4(g_localFogForwardParams.x, g_localFogForwardParams.y, g_localFogForwardParams.z, g_localFogForwardParams.w).wwww, float4(g_localFogForwardParams.x, g_localFogForwardParams.y, g_localFogForwardParams.z, g_localFogForwardParams.w).xyzx);
    r0.xyz = asuint((fxo_shader_fxo_precise_9956)).xyz;
    precise float4 fxo_shader_fxo_precise_10306 = asfloat(r1.wwww) * float4(g_localFogForwardParams.x, g_localFogForwardParams.y, g_localFogForwardParams.z, g_localFogForwardParams.w).wwww;
    r0.w = asuint((fxo_shader_fxo_precise_10306)).w;
    r2.x = asuint((asfloat((float4(0.0f, 0.0f, 0.0f, 0.0f) != float4(g_localFogForwardEnable.x, g_localFogForwardEnable.y, g_localFogForwardEnable.z, g_localFogForwardEnable.w).xxxx) ? 0xffffffffu : 0u))).x;
    o6.xyzw = (asuint(asfloat(r2.xxxx)) != 0u ? asfloat(r0.xyzw) : asfloat(r1.xyzw)).xyzw;
    output.sv_position0 = o0.xyzw;
    output.texcoord0 = o1.xy;
    output.texcoord1 = o2.xyz;
    output.texcoord2 = o3.xyz;
    output.texcoord3 = o4.xyz;
    output.texcoord4 = o5.xyz;
    output.texcoord5 = o6.xyzw;
    return output;
}

PS_OUTPUT fxo_entry1(VS_OUTPUT input, uniform bool fxo_selection0, uniform bool fxo_selection1)
{
    PS_OUTPUT output;
    float4 v0 = 0;
    float4 v1 = 0;
    float4 v2 = 0;
    float4 v3 = 0;
    float4 v4 = 0;
    float4 v5 = 0;
    float4 v6 = 0;
    float4 o0 = 0;
    uint4 r0 = 0u;
    uint4 r1 = 0u;
    uint4 r2 = 0u;
    uint4 r3 = 0u;
    uint4 r4 = 0u;
    uint4 r5 = 0u;

    v0.xyzw = input.sv_position0;
    v1.xy = input.texcoord0;
    v2.xyz = input.texcoord1;
    v3.xyz = input.texcoord2;
    v4.xyz = input.texcoord3;
    v5.xyz = input.texcoord4;
    v6.xyzw = input.texcoord5;

    r0.xyzw = asuint((tex2D(g_snowMaskSmlSampler, v1.xyxx.xy).xyzw)).xyzw;
    precise float4 fxo_shader_fxo_precise_75 = v1.xxyx * float4(g_traceParams.x, g_traceParams.y, g_traceParams.z, g_traceParams.w).zzzz;
    r0.xz = asuint((fxo_shader_fxo_precise_75)).xz;
    precise float4 fxo_shader_fxo_precise_245 = asfloat(r0.xzxx) + asfloat(r0.xzxx);
    r1.xy = asuint((fxo_shader_fxo_precise_245)).xy;
    r1.xyzw = asuint((tex2D(g_snowMapSmlSampler, asfloat(r1.xyxx).xy).xyzw)).xyzw;
    precise float4 fxo_shader_fxo_precise_446 = asfloat(r0.yyyy) + asfloat(r1.wwww);
    r0.y = asuint((fxo_shader_fxo_precise_446)).y;
    precise float4 fxo_shader_fxo_precise_562 = asfloat(r0.yyyy) + (-1.0f).xxxx;
    r0.y = asuint((fxo_shader_fxo_precise_562)).y;
    precise float4 fxo_shader_fxo_precise_672 = saturate(asfloat(r0.yyyy) * (10.0f).xxxx);
    r0.y = asuint((fxo_shader_fxo_precise_672)).y;
    r2.xyzw = asuint((tex2D(normalSmlSampler, asfloat(r0.xzxx).xy).xyzw)).xyzw;
    precise float4 fxo_shader_fxo_precise_872 = asfloat(r1.wyww) + (-asfloat(r2.xyxx));
    r1.xy = asuint((fxo_shader_fxo_precise_872)).xy;
    precise float4 fxo_shader_fxo_precise_993 = mad(asfloat(r0.yyyy), asfloat(r1.xyxx), asfloat(r2.xyxx));
    r1.xy = asuint((fxo_shader_fxo_precise_993)).xy;
    precise float4 fxo_shader_fxo_precise_1133 = mad(asfloat(r1.xyxx), float4(2.0f, 2.0f, 0.0f, 0.0f), float4(-1.0f, -1.0f, 0.0f, 0.0f));
    r1.xy = asuint((fxo_shader_fxo_precise_1133)).xy;
    r0.w = asuint((dot(asfloat(r1.xyxx).xy, asfloat(r1.xyxx).xy).xxxx)).w;
    r0.w = asuint((min(asfloat(r0.wwww), (1.0f).xxxx))).w;
    precise float4 fxo_shader_fxo_precise_1429 = (-asfloat(r0.wwww)) + (1.0f).xxxx;
    r0.w = asuint((fxo_shader_fxo_precise_1429)).w;
    r0.w = asuint((sqrt(asfloat(r0.wwww)))).w;
    precise float4 fxo_shader_fxo_precise_1592 = asfloat(r1.yyyy) * v4.yzxy;
    r2.xyz = asuint((fxo_shader_fxo_precise_1592)).xyz;
    precise float4 fxo_shader_fxo_precise_1705 = mad(asfloat(r1.xxxx), v3.yzyx, asfloat(r2.xyxz));
    r1.xyw = asuint((fxo_shader_fxo_precise_1705)).xyw;
    precise float4 fxo_shader_fxo_precise_1840 = mad(asfloat(r0.wwww), v2.yzyx, asfloat(r1.xyxw));
    r1.xyw = asuint((fxo_shader_fxo_precise_1840)).xyw;
    r0.w = asuint((dot(asfloat(r1.xywx).xyz, asfloat(r1.xywx).xyz).xxxx)).w;
    r0.w = asuint((rsqrt(asfloat(r0.wwww)))).w;
    precise float4 fxo_shader_fxo_precise_2100 = asfloat(r0.wwww) * asfloat(r1.xxyw);
    r2.yzw = asuint((fxo_shader_fxo_precise_2100)).yzw;
    precise float4 fxo_shader_fxo_precise_2222 = v5.xyxz + (-float4(g_cameraPos.x, g_cameraPos.y, g_cameraPos.z, g_cameraPos.w).xyxz);
    r1.xyw = asuint((fxo_shader_fxo_precise_2222)).xyw;
    r0.w = asuint((dot(asfloat(r1.xywx).xyz, asfloat(r1.xywx).xyz).xxxx)).w;
    r3.x = asuint((rsqrt(asfloat(r0.wwww)))).x;
    r0.w = asuint((sqrt(asfloat(r0.wwww)))).w;
    precise float4 fxo_shader_fxo_precise_2565 = asfloat(r0.wwww) + (-85.0f).xxxx;
    r0.w = asuint((fxo_shader_fxo_precise_2565)).w;
    precise float4 fxo_shader_fxo_precise_2678 = saturate(asfloat(r0.wwww) * (0.01f).xxxx);
    r0.w = asuint((fxo_shader_fxo_precise_2678)).w;
    precise float4 fxo_shader_fxo_precise_2801 = asfloat(r1.xxyw) * asfloat(r3.xxxx);
    r3.yzw = asuint((fxo_shader_fxo_precise_2801)).yzw;
    precise float4 fxo_shader_fxo_precise_2923 = mad((-asfloat(r1.xyxw)), asfloat(r3.xxxx), (-float4(g_sunLight.m_dir.x, g_sunLight.m_dir.y, g_sunLight.m_dir.z, 0.0f).xyxz));
    r1.xyw = asuint((fxo_shader_fxo_precise_2923)).xyw;
    r3.x = asuint((dot(asfloat(r3.zwyz).xyz, asfloat(r2.yzwy).xyz).xxxx)).x;
    precise float4 fxo_shader_fxo_precise_3211 = mad((-asfloat(r3.xxxx)), asfloat(r3.xxxx), (1.0f).xxxx);
    r4.x = asuint((fxo_shader_fxo_precise_3211)).x;
    precise float4 fxo_shader_fxo_precise_3349 = mad((-asfloat(r4.xxxx)), (0.443556f).xxxx, (1.0f).xxxx);
    r4.x = asuint((fxo_shader_fxo_precise_3349)).x;
    r4.y = asuint((sqrt(asfloat(r4.xxxx)))).y;
    r4.x = asuint((asfloat((asfloat(r4.xxxx) >= (0.0f).xxxx) ? 0xffffffffu : 0u))).x;
    precise float4 fxo_shader_fxo_precise_3615 = mad(asfloat(r3.xxxx), (0.666f).xxxx, asfloat(r4.yyyy));
    r3.x = asuint((fxo_shader_fxo_precise_3615)).x;
    precise float4 fxo_shader_fxo_precise_3750 = asfloat(r2.wwyz) * asfloat(r3.xxxx);
    r4.yzw = asuint((fxo_shader_fxo_precise_3750)).yzw;
    precise float4 fxo_shader_fxo_precise_3872 = mad(asfloat(r3.yzwy), float4(0.666f, 0.666f, 0.666f, 0.0f), (-asfloat(r4.yzwy)));
    r3.xyz = asuint((fxo_shader_fxo_precise_3872)).xyz;
    r3.xyz = (r3.xyzx & r4.xxxx).xyz;
    precise float4 fxo_shader_fxo_precise_4071 = float4(g_traceParams.x, g_traceParams.y, g_traceParams.z, g_traceParams.w).xxxx / float4(g_traceParams.x, g_traceParams.y, g_traceParams.z, g_traceParams.w).zzzz;
    r3.w = asuint((fxo_shader_fxo_precise_4071)).w;
    precise float4 fxo_shader_fxo_precise_4315 = asfloat(r3.wwww) * asfloat(r3.xyzx);
    r3.xyz = asuint((fxo_shader_fxo_precise_4315)).xyz;
    r4.x = asuint((dot(v3.xyzx.xyz, asfloat(r3.xyzx).xyz).xxxx)).x;
    r4.y = asuint((dot(v4.xyzx.xyz, asfloat(r3.xyzx).xyz).xxxx)).y;
    precise float4 fxo_shader_fxo_precise_4573 = mad(v1.xyxx, float4(g_traceParams.x, g_traceParams.y, g_traceParams.z, g_traceParams.w).zzzz, float4(0.5f, 0.5f, 0.0f, 0.0f));
    r3.xy = asuint((fxo_shader_fxo_precise_4573)).xy;
    precise float4 fxo_shader_fxo_precise_4783 = mad((-asfloat(r4.xyxx)), float4(-2.0f, 2.0f, 0.0f, 0.0f), asfloat(r3.xyxx));
    r3.xy = asuint((fxo_shader_fxo_precise_4783)).xy;
    r3.xyzw = asuint((tex2D(g_iceGlossMapSmlSampler, asfloat(r3.xyxx).xy).xyzw)).xyzw;
    r4.xyzw = asuint((tex2D(albedoSmlSampler, asfloat(r0.xzxx).xy).xyzw)).xyzw;
    precise float4 fxo_shader_fxo_precise_5109 = asfloat(r0.xxzx) * float4(0.25f, 0.0f, 0.25f, 0.0f);
    r0.xz = asuint((fxo_shader_fxo_precise_5109)).xz;
    r5.xyzw = asuint((tex2D(albedoSmlSampler, asfloat(r0.xzxx).xy).xyzw)).xyzw;
    precise float4 fxo_shader_fxo_precise_5323 = mad(asfloat(r3.xxxx), asfloat(r4.xyzx), asfloat(r4.xyzx));
    r3.xyz = asuint((fxo_shader_fxo_precise_5323)).xyz;
    precise float4 fxo_shader_fxo_precise_5467 = (-asfloat(r3.xyzx)) + asfloat(r5.xyzx);
    r4.xyz = asuint((fxo_shader_fxo_precise_5467)).xyz;
    precise float4 fxo_shader_fxo_precise_5592 = mad(asfloat(r0.wwww), asfloat(r4.xxyz), asfloat(r3.xxyz));
    r0.xzw = asuint((fxo_shader_fxo_precise_5592)).xzw;
    precise float4 fxo_shader_fxo_precise_5736 = mad(asfloat(r1.zzzz), float4(0.9f, 0.9f, 0.9f, 0.0f), (-asfloat(r0.xzwx)));
    r3.xyz = asuint((fxo_shader_fxo_precise_5736)).xyz;
    precise float4 fxo_shader_fxo_precise_5897 = mad(asfloat(r0.yyyy), asfloat(r3.xxyz), asfloat(r0.xxzw));
    r0.xzw = asuint((fxo_shader_fxo_precise_5897)).xzw;
    precise float4 fxo_shader_fxo_precise_6041 = (-asfloat(r0.yyyy)) + (1.0f).xxxx;
    r0.y = asuint((fxo_shader_fxo_precise_6041)).y;
    precise float4 fxo_shader_fxo_precise_6157 = asfloat(r0.xxxx) * (1.6f).xxxx;
    r1.z = asuint((fxo_shader_fxo_precise_6157)).z;
    precise float4 fxo_shader_fxo_precise_6270 = asfloat(r0.yyyy) * asfloat(r1.zzzz);
    r0.y = asuint((fxo_shader_fxo_precise_6270)).y;
    r1.z = asuint((dot(asfloat(r1.xywx).xyz, asfloat(r1.xywx).xyz).xxxx)).z;
    r1.z = asuint((rsqrt(asfloat(r1.zzzz)))).z;
    precise float4 fxo_shader_fxo_precise_6513 = asfloat(r1.zzzz) * asfloat(r1.xywx);
    r1.xyz = asuint((fxo_shader_fxo_precise_6513)).xyz;
    r1.x = asuint((saturate(dot(asfloat(r2.wyzw).xyz, asfloat(r1.xyzx).xyz).xxxx))).x;
    r1.x = asuint((log2(asfloat(r1.xxxx)))).x;
    precise float4 fxo_shader_fxo_precise_6769 = asfloat(r1.xxxx) * float4(g_specularParams.x, g_specularParams.y, g_specularParams.z, g_specularParams.w).yyyy;
    r1.x = asuint((fxo_shader_fxo_precise_6769)).x;
    r1.x = asuint((exp2(asfloat(r1.xxxx)))).x;
    r1.y = asuint((dot((-float4(g_sunLight.m_dir.x, g_sunLight.m_dir.y, g_sunLight.m_dir.z, 0.0f).yzxy).xyz, asfloat(r2.yzwy).xyz).xxxx)).y;
    r1.z = asuint((asfloat(((0.0f).xxxx < asfloat(r1.yyyy)) ? 0xffffffffu : 0u))).z;
    r1.y = asuint((saturate(asfloat(r1.yyyy)))).y;
    precise float4 fxo_shader_fxo_precise_7286 = asfloat(r0.xzwx) * asfloat(r1.yyyy);
    r3.xyz = asuint((fxo_shader_fxo_precise_7286)).xyz;
    r1.y = (r1.zzzz & (1065353216u).xxxx).y;
    precise float4 fxo_shader_fxo_precise_7453 = asfloat(r1.yyyy) * asfloat(r1.xxxx);
    r1.x = asuint((fxo_shader_fxo_precise_7453)).x;
    precise float4 fxo_shader_fxo_precise_7571 = asfloat(r0.yyyy) * asfloat(r1.xxxx);
    r0.y = asuint((fxo_shader_fxo_precise_7571)).y;
    r2.x = asuint(((1.0f).xxxx)).x;
    r1.x = asuint((dot(float4(g_sh9[0].x, g_sh9[0].y, g_sh9[0].z, g_sh9[0].w).xyzw.xyzw, asfloat(r2.xyzw).xyzw).xxxx)).x;
    r1.y = asuint((dot(float4(g_sh9[1].x, g_sh9[1].y, g_sh9[1].z, g_sh9[1].w).xyzw.xyzw, asfloat(r2.xyzw).xyzw).xxxx)).y;
    r1.z = asuint((dot(float4(g_sh9[2].x, g_sh9[2].y, g_sh9[2].z, g_sh9[2].w).xyzw.xyzw, asfloat(r2.xyzw).xyzw).xxxx)).z;
    r1.xyz = asuint((max(asfloat(r1.xyzx), float4(1e-04f, 1e-04f, 1e-04f, 0.0f)))).xyz;
    precise float4 fxo_shader_fxo_precise_8173 = mad(asfloat(r0.xzwx), asfloat(r1.xyzx), asfloat(r0.yyyy));
    r0.xyz = asuint((fxo_shader_fxo_precise_8173)).xyz;
    precise float4 fxo_shader_fxo_precise_8317 = mad(asfloat(r3.xyzx), float4(g_sunLight.m_color.x, g_sunLight.m_color.y, g_sunLight.m_color.z, g_sunLight.m_color.w).xyzx, asfloat(r0.xyzx));
    r0.xyz = asuint((fxo_shader_fxo_precise_8317)).xyz;
    precise float4 fxo_shader_fxo_precise_8544 = mad(asfloat(r0.xyzx), v6.wwww, v6.xyzx);
    o0.xyz = (fxo_shader_fxo_precise_8544).xyz;
    o0.w = ((0.0f).xxxx).w;
    output.sv_target0 = o0.xyzw;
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
    uint4 r0 = 0u;
    uint4 r1 = 0u;
    uint4 r2 = 0u;
    uint4 r3 = 0u;
    float4 fxo_shader_fxo_cb_0[76];
    fxo_shader_fxo_cb_0[0] = float4(g_FSQuadTCAdjust.x, g_FSQuadTCAdjust.y, asfloat((dynamicObject) ? 0xffffffffu : 0u), 0.0f);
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

    r0.xyz = asuint((v0.xyzx)).xyz;
    r0.w = asuint(((1.0f).xxxx)).w;
    r1.x = asuint((asfloat(uint4(v6.xxxx)))).x;
    r1.x = (r1.xxxx << ((2u).xxxx & 31u)).x;
    r2.y = asuint((dot(fxo_shader_fxo_cb_0[(10 + asuint((asfloat(r1.xxxx)).x))].xyzw.xyzw, asfloat(r0.xyzw).xyzw).xxxx)).y;
    precise float4 fxo_shader_fxo_precise_278 = asfloat(r2.yyyy) * float4(g_viewProjMat[1][0], g_viewProjMat[1][1], g_viewProjMat[1][2], g_viewProjMat[1][3]).xyzw;
    r3.xyzw = asuint((fxo_shader_fxo_precise_278)).xyzw;
    r2.x = asuint((dot(fxo_shader_fxo_cb_0[(9 + asuint((asfloat(r1.xxxx)).x))].xyzw.xyzw, asfloat(r0.xyzw).xyzw).xxxx)).x;
    r2.z = asuint((dot(fxo_shader_fxo_cb_0[(11 + asuint((asfloat(r1.xxxx)).x))].xyzw.xyzw, asfloat(r0.xyzw).xyzw).xxxx)).z;
    precise float4 fxo_shader_fxo_precise_706 = mad(asfloat(r2.xxxx), float4(g_viewProjMat[0][0], g_viewProjMat[0][1], g_viewProjMat[0][2], g_viewProjMat[0][3]).xyzw, asfloat(r3.xyzw));
    r0.xyzw = asuint((fxo_shader_fxo_precise_706)).xyzw;
    precise float4 fxo_shader_fxo_precise_929 = mad(asfloat(r2.zzzz), float4(g_viewProjMat[2][0], g_viewProjMat[2][1], g_viewProjMat[2][2], g_viewProjMat[2][3]).xyzw, asfloat(r0.xyzw));
    r0.xyzw = asuint((fxo_shader_fxo_precise_929)).xyzw;
    precise float4 fxo_shader_fxo_precise_1152 = asfloat(r0.xyzw) + float4(g_viewProjMat[3][0], g_viewProjMat[3][1], g_viewProjMat[3][2], g_viewProjMat[3][3]).xyzw;
    o0.xyzw = (fxo_shader_fxo_precise_1152).xyzw;
    o1.xy = (v4.xyxx).xy;
    r0.y = (asuint(v1.xxxx) >> ((8u).xxxx & 31u)).y;
    r0.z = (asuint(v1.xxxx) >> ((16u).xxxx & 31u)).z;
    r0.xy = (r0.yzyy & uint4(255u, 255u, 0u, 0u)).xy;
    r0.yz = asuint((float4(r0.xxyx))).yz;
    r0.w = (asuint(v1.xxxx) & (255u).xxxx).w;
    r0.x = asuint((float4(r0.wwww))).x;
    precise float4 fxo_shader_fxo_precise_1662 = mad(asfloat(r0.xyzx), float4(0.007874016f, 0.007874016f, 0.007874016f, 0.0f), float4(-1.0f, -1.0f, -1.0f, 0.0f));
    r0.xyz = asuint((fxo_shader_fxo_precise_1662)).xyz;
    r3.x = asuint((dot(fxo_shader_fxo_cb_0[(9 + asuint((asfloat(r1.xxxx)).x))].xyzx.xyz, asfloat(r0.xyzx).xyz).xxxx)).x;
    r3.y = asuint((dot(fxo_shader_fxo_cb_0[(10 + asuint((asfloat(r1.xxxx)).x))].xyzx.xyz, asfloat(r0.xyzx).xyz).xxxx)).y;
    r3.z = asuint((dot(fxo_shader_fxo_cb_0[(11 + asuint((asfloat(r1.xxxx)).x))].xyzx.xyz, asfloat(r0.xyzx).xyz).xxxx)).z;
    r0.x = asuint((dot(asfloat(r3.xyzx).xyz, asfloat(r3.xyzx).xyz).xxxx)).x;
    r0.x = asuint((rsqrt(asfloat(r0.xxxx)))).x;
    precise float4 fxo_shader_fxo_precise_2286 = asfloat(r0.xxxx) * asfloat(r3.xyzx);
    o2.xyz = (fxo_shader_fxo_precise_2286).xyz;
    r0.y = (asuint(v3.xxxx) >> ((8u).xxxx & 31u)).y;
    r0.z = (asuint(v3.xxxx) >> ((16u).xxxx & 31u)).z;
    r0.xy = (r0.yzyy & uint4(255u, 255u, 0u, 0u)).xy;
    r0.yz = asuint((float4(r0.xxyx))).yz;
    r0.w = (asuint(v3.xxxx) & (255u).xxxx).w;
    r0.x = asuint((float4(r0.wwww))).x;
    precise float4 fxo_shader_fxo_precise_2689 = mad(asfloat(r0.xyzx), float4(0.007874016f, 0.007874016f, 0.007874016f, 0.0f), float4(-1.0f, -1.0f, -1.0f, 0.0f));
    r0.xyz = asuint((fxo_shader_fxo_precise_2689)).xyz;
    r3.x = asuint((dot(fxo_shader_fxo_cb_0[(9 + asuint((asfloat(r1.xxxx)).x))].xyzx.xyz, asfloat(r0.xyzx).xyz).xxxx)).x;
    r3.y = asuint((dot(fxo_shader_fxo_cb_0[(10 + asuint((asfloat(r1.xxxx)).x))].xyzx.xyz, asfloat(r0.xyzx).xyz).xxxx)).y;
    r3.z = asuint((dot(fxo_shader_fxo_cb_0[(11 + asuint((asfloat(r1.xxxx)).x))].xyzx.xyz, asfloat(r0.xyzx).xyz).xxxx)).z;
    r0.x = asuint((dot(asfloat(r3.xyzx).xyz, asfloat(r3.xyzx).xyz).xxxx)).x;
    r0.x = asuint((rsqrt(asfloat(r0.xxxx)))).x;
    precise float4 fxo_shader_fxo_precise_3320 = asfloat(r0.xxxx) * asfloat(r3.xyzx);
    o3.xyz = (fxo_shader_fxo_precise_3320).xyz;
    r0.y = (asuint(v2.xxxx) >> ((8u).xxxx & 31u)).y;
    r0.z = (asuint(v2.xxxx) >> ((16u).xxxx & 31u)).z;
    r0.xy = (r0.yzyy & uint4(255u, 255u, 0u, 0u)).xy;
    r0.yz = asuint((float4(r0.xxyx))).yz;
    r0.w = (asuint(v2.xxxx) & (255u).xxxx).w;
    r0.x = asuint((float4(r0.wwww))).x;
    precise float4 fxo_shader_fxo_precise_3723 = mad(asfloat(r0.xyzx), float4(0.007874016f, 0.007874016f, 0.007874016f, 0.0f), float4(-1.0f, -1.0f, -1.0f, 0.0f));
    r0.xyz = asuint((fxo_shader_fxo_precise_3723)).xyz;
    r3.x = asuint((dot(fxo_shader_fxo_cb_0[(9 + asuint((asfloat(r1.xxxx)).x))].xyzx.xyz, asfloat(r0.xyzx).xyz).xxxx)).x;
    r3.y = asuint((dot(fxo_shader_fxo_cb_0[(10 + asuint((asfloat(r1.xxxx)).x))].xyzx.xyz, asfloat(r0.xyzx).xyz).xxxx)).y;
    r3.z = asuint((dot(fxo_shader_fxo_cb_0[(11 + asuint((asfloat(r1.xxxx)).x))].xyzx.xyz, asfloat(r0.xyzx).xyz).xxxx)).z;
    r0.x = asuint((dot(asfloat(r3.xyzx).xyz, asfloat(r3.xyzx).xyz).xxxx)).x;
    r0.x = asuint((rsqrt(asfloat(r0.xxxx)))).x;
    precise float4 fxo_shader_fxo_precise_4355 = asfloat(r0.xxxx) * asfloat(r3.xyzx);
    o4.xyz = (fxo_shader_fxo_precise_4355).xyz;
    o5.xyz = (asfloat(r2.xyzx)).xyz;
    precise float4 fxo_shader_fxo_precise_4506 = asfloat(r2.xzxz) + (-float4(g_fogParams.m_innerBB.x, g_fogParams.m_innerBB.y, g_fogParams.m_innerBB.z, g_fogParams.m_innerBB.w).xyzw);
    r0.xyzw = asuint((fxo_shader_fxo_precise_4506)).xyzw;
    precise float4 fxo_shader_fxo_precise_4728 = asfloat(r2.xyzx) + (-float4(g_cameraPos.x, g_cameraPos.y, g_cameraPos.z, g_cameraPos.w).xyzx);
    r1.xyz = asuint((fxo_shader_fxo_precise_4728)).xyz;
    precise float4 fxo_shader_fxo_precise_4908 = mad((-asfloat(r2.yyyy)), (0.001f).xxxx, float4(g_fogParams.m_scatterStartEnabled.x, g_fogParams.m_scatterStartEnabled.y, g_fogParams.m_scatterStartEnabled.z, g_fogParams.m_scatterStartEnabled.w).zzzz);
    r1.w = asuint((fxo_shader_fxo_precise_4908)).w;
    precise float4 fxo_shader_fxo_precise_5189 = saturate(asfloat(r1.wwww) * float4(g_fogParams.m_scatterStartEnabled.x, g_fogParams.m_scatterStartEnabled.y, g_fogParams.m_scatterStartEnabled.z, g_fogParams.m_scatterStartEnabled.w).wwww);
    r1.w = asuint((fxo_shader_fxo_precise_5189)).w;
    precise float4 fxo_shader_fxo_precise_5460 = saturate(asfloat(r0.xyzw) * float4(g_fogParams.m_outerBB.x, g_fogParams.m_outerBB.y, g_fogParams.m_outerBB.z, g_fogParams.m_outerBB.w).xyzw);
    r0.xyzw = asuint((fxo_shader_fxo_precise_5460)).xyzw;
    r0.xy = asuint((max(asfloat(r0.ywyy), asfloat(r0.xzxx)))).xy;
    r0.x = asuint((max(asfloat(r0.yyyy), asfloat(r0.xxxx)))).x;
    precise float4 fxo_shader_fxo_precise_5819 = asfloat(r1.wwww) * asfloat(r0.xxxx);
    r0.x = asuint((fxo_shader_fxo_precise_5819)).x;
    r0.y = asuint((asfloat((float4(0.0f, 0.0f, 0.0f, 0.0f) != float4(g_fogParams.m_colorEdgeFog.x, g_fogParams.m_colorEdgeFog.y, g_fogParams.m_colorEdgeFog.z, g_fogParams.m_colorEdgeFog.w).wwww) ? 0xffffffffu : 0u))).y;
    r0.x = (r0.xxxx & r0.yyyy).x;
    r0.y = asuint((asfloat(((0.001f).xxxx < abs(asfloat(r1.yyyy))) ? 0xffffffffu : 0u))).y;
    r0.y = asuint((asuint(asfloat(r0.yyyy)) != 0u ? asfloat(r1.yyyy) : (0.001f).xxxx)).y;
    r0.z = asuint((dot(asfloat(r1.xyzx).xyz, asfloat(r1.xyzx).xyz).xxxx)).z;
    precise float4 fxo_shader_fxo_precise_6446 = asfloat(r0.yyyy) * float4(g_fogParams.m_densityHeightFalloffDistance.x, g_fogParams.m_densityHeightFalloffDistance.y, g_fogParams.m_densityHeightFalloffDistance.z, g_fogParams.m_densityHeightFalloffDistance.w).yyyy;
    r0.y = asuint((fxo_shader_fxo_precise_6446)).y;
    r0.w = asuint((exp2((-asfloat(r0.yyyy))))).w;
    precise float4 fxo_shader_fxo_precise_6793 = (-asfloat(r0.wwww)) + (1.0f).xxxx;
    r0.w = asuint((fxo_shader_fxo_precise_6793)).w;
    precise float4 fxo_shader_fxo_precise_6909 = asfloat(r0.wwww) * float4(g_fogParamsView.x, g_fogParamsView.y, g_fogParamsView.z, g_fogParamsView.w).xxxx;
    r0.w = asuint((fxo_shader_fxo_precise_6909)).w;
    precise float4 fxo_shader_fxo_precise_7098 = asfloat(r0.wwww) / asfloat(r0.yyyy);
    r0.y = asuint((fxo_shader_fxo_precise_7098)).y;
    r0.w = asuint((rsqrt(asfloat(r0.zzzz)))).w;
    precise float4 fxo_shader_fxo_precise_7264 = mad(asfloat(r0.zzzz), asfloat(r0.wwww), (-float4(g_fogParams.m_densityHeightFalloffDistance.x, g_fogParams.m_densityHeightFalloffDistance.y, g_fogParams.m_densityHeightFalloffDistance.z, g_fogParams.m_densityHeightFalloffDistance.w).zzzz));
    r0.z = asuint((fxo_shader_fxo_precise_7264)).z;
    r0.z = asuint((max(asfloat(r0.zzzz), (0.0f).xxxx))).z;
    precise float4 fxo_shader_fxo_precise_7645 = asfloat(r0.zzzz) * asfloat(r0.yyyy);
    r0.y = asuint((fxo_shader_fxo_precise_7645)).y;
    r0.y = asuint((exp2((-asfloat(r0.yyyy))))).y;
    r0.y = asuint((min(asfloat(r0.yyyy), (1.0f).xxxx))).y;
    precise float4 fxo_shader_fxo_precise_7872 = (-asfloat(r0.yyyy)) + (1.0f).xxxx;
    r0.y = asuint((fxo_shader_fxo_precise_7872)).y;
    precise float4 fxo_shader_fxo_precise_7988 = (-asfloat(r0.yyyy)) + (1.0f).xxxx;
    r0.z = asuint((fxo_shader_fxo_precise_7988)).z;
    precise float4 fxo_shader_fxo_precise_8104 = mad(asfloat(r0.xxxx), asfloat(r0.zzzz), asfloat(r0.yyyy));
    r0.x = asuint((fxo_shader_fxo_precise_8104)).x;
    precise float4 fxo_shader_fxo_precise_8244 = mad((-asfloat(r0.xxxx)), float4(g_fogParams.m_scatterStartEnabled.x, g_fogParams.m_scatterStartEnabled.y, g_fogParams.m_scatterStartEnabled.z, g_fogParams.m_scatterStartEnabled.w).yyyy, (1.0f).xxxx);
    r1.w = asuint((fxo_shader_fxo_precise_8244)).w;
    precise float4 fxo_shader_fxo_precise_8525 = asfloat(r0.xxxx) * float4(g_fogParams.m_colorEdgeFog.x, g_fogParams.m_colorEdgeFog.y, g_fogParams.m_colorEdgeFog.z, g_fogParams.m_colorEdgeFog.w).xyzx;
    r0.xyz = asuint((fxo_shader_fxo_precise_8525)).xyz;
    precise float4 fxo_shader_fxo_precise_8762 = asfloat(r0.xyzx) * float4(g_fogParams.m_scatterStartEnabled.x, g_fogParams.m_scatterStartEnabled.y, g_fogParams.m_scatterStartEnabled.z, g_fogParams.m_scatterStartEnabled.w).yyyy;
    r1.xyz = asuint((fxo_shader_fxo_precise_8762)).xyz;
    precise float4 fxo_shader_fxo_precise_9027 = asfloat(r1.wwww) * float4(g_localFogForwardParams.x, g_localFogForwardParams.y, g_localFogForwardParams.z, g_localFogForwardParams.w).wwww;
    r0.w = asuint((fxo_shader_fxo_precise_9027)).w;
    precise float4 fxo_shader_fxo_precise_9248 = mad(asfloat(r1.xyzx), float4(g_localFogForwardParams.x, g_localFogForwardParams.y, g_localFogForwardParams.z, g_localFogForwardParams.w).wwww, float4(g_localFogForwardParams.x, g_localFogForwardParams.y, g_localFogForwardParams.z, g_localFogForwardParams.w).xyzx);
    r0.xyz = asuint((fxo_shader_fxo_precise_9248)).xyz;
    r2.x = asuint((asfloat((float4(0.0f, 0.0f, 0.0f, 0.0f) != float4(g_localFogForwardEnable.x, g_localFogForwardEnable.y, g_localFogForwardEnable.z, g_localFogForwardEnable.w).xxxx) ? 0xffffffffu : 0u))).x;
    o6.xyzw = (asuint(asfloat(r2.xxxx)) != 0u ? asfloat(r0.xyzw) : asfloat(r1.xyzw)).xyzw;
    output.sv_position0 = o0.xyzw;
    output.texcoord0 = o1.xy;
    output.texcoord1 = o2.xyz;
    output.texcoord2 = o3.xyz;
    output.texcoord3 = o4.xyz;
    output.texcoord4 = o5.xyz;
    output.texcoord5 = o6.xyzw;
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
        PixelShader = compile ps_4_0 fxo_entry1(alphaTestEnable, g_enableAO);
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
        PixelShader = compile ps_4_0 fxo_entry1(alphaTestEnable, g_enableAO);
    }
}

