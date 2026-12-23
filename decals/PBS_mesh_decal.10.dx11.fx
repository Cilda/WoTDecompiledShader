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
float4 g_emissionParams < int exposed = 1; string xName = "Deferred Emission Power"; string groupName = "Emission Settings"; string control = "Slider"; float4 xRange = {0, 10, 0.1, 2}; >;
bool g_useNormalPackDXT1 < int exposed = 1; string name = "Use Normal Map DXT1"; string groupName = "Material Settings.Params"; >;
bool g_enableAO < int exposed = 1; string name = "Use AO"; string desc = "Use baked AO: r - baked AO, g - gloss, b - metallic"; string groupName = "Material Settings.Params"; >;
float g_alphaMulNormal < int exposed = 1; float4 range = {0, 1, 0.01, 2}; string name = "Normal Alpha"; string groupName = "Material Settings.Blend"; string control = "Slider"; >;
float g_alphaMulAlbedo < int exposed = 1; float4 range = {0, 1, 0.01, 2}; string name = "Albedo Alpha"; string groupName = "Material Settings.Blend"; string control = "Slider"; >;
float g_alphaMulShading < int exposed = 1; float4 range = {0, 1, 0.01, 2}; string name = "Shading Alpha"; string groupName = "Material Settings.Blend"; >;
float g_distanceFade < int exposed = 1; float4 range = {0, 1, 0.01, 2}; int precision = 3; string name = "Distance Fade"; string groupName = "Material Settings.Shading"; >;
bool g_flipHor < int exposed = 1; string name = "U Flip"; string groupName = "Material Settings.Shading"; string control = "CheckBox"; >;
bool g_flipVert < int exposed = 1; string name = "V Flip"; string groupName = "Material Settings.Shading"; string control = "CheckBox"; >;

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
selection int g_lodQuality : LodQuality = 5 : [0, 1, 2, 3, 4, 5];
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
selection int g_vertexColorMode < int exposed = 1; string name = "Vertex color mode"; string desc = "Vertex color mode"; string groupName = "Material Settings.Shading"; string control = "ComboBox"; string values = "('Disabled', 0);
('Vertex AO (a)', 1);
('Vertex blending (r) ', 2);
('Vertex blending and AO (r - blend, a - AO) ', 3); "; > = 0 : [0, 1, 2, 3];
selection bool g_doubleSided = false : [true, false];
selection int g_type < int exposed = 1; string name = "Normal Blend Mode"; string control = "ComboBox"; string values = "('Normal_replace',0);
('Normal_blend', 1); "; > = 0 : [0, 1];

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
Texture2D metallicGlossMap < int exposed = 1; string name = "Metallic and Gloss Map"; string desc = "The metallic and gloss map for the material"; string groupName = "Texture Maps"; string fileFilter = "*_GMM.png;*_GMM.tga;*_GMM.dds;*_BGMM.dds"; >;
Texture2D g_emissionTexture < int exposed = 1; string name = "Emission Map"; string groupName = "Emission Settings"; >;

SamplerState SS_FILTER_POINT_ADDRESS_CLAMP_shared {
        AddressU = CLAMP;
        AddressV = CLAMP;
        AddressW = CLAMP;
        MinFilter = POINT;
        MagFilter = POINT;
        MipFilter = POINT;
        MaxAnisotropy = 1;
        MipLODBias = 0.0;
};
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

sampler g_emissionTextureSampler = sampler_state
{
    Texture = g_emissionTexture;
    SamplerState = SamplerState {
        AddressU = ((texAddressMode == 1) ? WRAP : ((texAddressMode == 2) ? MIRROR : CLAMP));
        AddressV = ((texAddressMode == 1) ? WRAP : ((texAddressMode == 2) ? MIRROR : CLAMP));
        AddressW = ((texAddressMode == 1) ? WRAP : ((texAddressMode == 2) ? MIRROR : CLAMP));
        MinFilter = LINEAR;
        MagFilter = LINEAR;
        MipFilter = LINEAR;
        MaxAnisotropy = 1;
        MipLODBias = 0.0;
    };
};

sampler g_hierarchicalZMapSampler = sampler_state
{
    Texture = g_hierarchicalZMap;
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

sampler metallicGlossSmlSampler = sampler_state
{
    Texture = metallicGlossMap;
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

VS_OUTPUT fxo_entry0(VS_INPUT input, uniform bool fxo_selection0)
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
    precise float4 fxo_shader_fxo_precise_1980 = asfloat(r0.yyyy) * float4(g_jitteredViewProjMat[1][0], g_jitteredViewProjMat[1][1], g_jitteredViewProjMat[1][2], g_jitteredViewProjMat[1][3]).wwww;
    r0.w = asuint((fxo_shader_fxo_precise_1980)).w;
    precise float4 fxo_shader_fxo_precise_2209 = mad(asfloat(r0.xxxx), float4(g_jitteredViewProjMat[0][0], g_jitteredViewProjMat[0][1], g_jitteredViewProjMat[0][2], g_jitteredViewProjMat[0][3]).wwww, asfloat(r0.wwww));
    r0.w = asuint((fxo_shader_fxo_precise_2209)).w;
    precise float4 fxo_shader_fxo_precise_2460 = mad(asfloat(r0.zzzz), float4(g_jitteredViewProjMat[2][0], g_jitteredViewProjMat[2][1], g_jitteredViewProjMat[2][2], g_jitteredViewProjMat[2][3]).wwww, asfloat(r0.wwww));
    r0.w = asuint((fxo_shader_fxo_precise_2460)).w;
    precise float4 fxo_shader_fxo_precise_2711 = asfloat(r0.wwww) + float4(g_jitteredViewProjMat[3][0], g_jitteredViewProjMat[3][1], g_jitteredViewProjMat[3][2], g_jitteredViewProjMat[3][3]).wwww;
    o5.w = (fxo_shader_fxo_precise_2711).w;
    r1.y = (asuint(v3.xxxx) >> ((8u).xxxx & 31u)).y;
    r1.z = (asuint(v3.xxxx) >> ((16u).xxxx & 31u)).z;
    r1.xy = (r1.yzyy & uint4(255u, 255u, 0u, 0u)).xy;
    r1.yz = asuint((float4(r1.xxyx))).yz;
    r0.w = (asuint(v3.xxxx) & (255u).xxxx).w;
    r1.x = asuint((float4(r0.wwww))).x;
    precise float4 fxo_shader_fxo_precise_3221 = mad(asfloat(r1.xyzx), float4(0.007874016f, 0.007874016f, 0.007874016f, 0.0f), float4(-1.0f, -1.0f, -1.0f, 0.0f));
    r1.xyz = asuint((fxo_shader_fxo_precise_3221)).xyz;
    precise float4 fxo_shader_fxo_precise_3391 = asfloat(r1.yyyy) * float4(g_world[1][0], g_world[1][1], g_world[1][2], g_world[1][3]).xyzx;
    r2.xyz = asuint((fxo_shader_fxo_precise_3391)).xyz;
    precise float4 fxo_shader_fxo_precise_3568 = mad(asfloat(r1.xxxx), float4(g_world[0][0], g_world[0][1], g_world[0][2], g_world[0][3]).xyxz, asfloat(r2.xyxz));
    r1.xyw = asuint((fxo_shader_fxo_precise_3568)).xyw;
    precise float4 fxo_shader_fxo_precise_3767 = mad(asfloat(r1.zzzz), float4(g_world[2][0], g_world[2][1], g_world[2][2], g_world[2][3]).xyzx, asfloat(r1.xywx));
    r1.xyz = asuint((fxo_shader_fxo_precise_3767)).xyz;
    r0.w = asuint((dot(asfloat(r1.xyzx).xyz, asfloat(r1.xyzx).xyz).xxxx)).w;
    r0.w = asuint((rsqrt(asfloat(r0.wwww)))).w;
    precise float4 fxo_shader_fxo_precise_4091 = asfloat(r0.wwww) * asfloat(r1.xyzx);
    o2.xyz = (fxo_shader_fxo_precise_4091).xyz;
    r1.y = (asuint(v2.xxxx) >> ((8u).xxxx & 31u)).y;
    r1.z = (asuint(v2.xxxx) >> ((16u).xxxx & 31u)).z;
    r1.xy = (r1.yzyy & uint4(255u, 255u, 0u, 0u)).xy;
    r1.yz = asuint((float4(r1.xxyx))).yz;
    r0.w = (asuint(v2.xxxx) & (255u).xxxx).w;
    r1.x = asuint((float4(r0.wwww))).x;
    precise float4 fxo_shader_fxo_precise_4494 = mad(asfloat(r1.xyzx), float4(0.007874016f, 0.007874016f, 0.007874016f, 0.0f), float4(-1.0f, -1.0f, -1.0f, 0.0f));
    r1.xyz = asuint((fxo_shader_fxo_precise_4494)).xyz;
    precise float4 fxo_shader_fxo_precise_4666 = asfloat(r1.yyyy) * float4(g_world[1][0], g_world[1][1], g_world[1][2], g_world[1][3]).xyzx;
    r2.xyz = asuint((fxo_shader_fxo_precise_4666)).xyz;
    precise float4 fxo_shader_fxo_precise_4843 = mad(asfloat(r1.xxxx), float4(g_world[0][0], g_world[0][1], g_world[0][2], g_world[0][3]).xyxz, asfloat(r2.xyxz));
    r1.xyw = asuint((fxo_shader_fxo_precise_4843)).xyw;
    precise float4 fxo_shader_fxo_precise_5042 = mad(asfloat(r1.zzzz), float4(g_world[2][0], g_world[2][1], g_world[2][2], g_world[2][3]).xyzx, asfloat(r1.xywx));
    r1.xyz = asuint((fxo_shader_fxo_precise_5042)).xyz;
    r0.w = asuint((dot(asfloat(r1.xyzx).xyz, asfloat(r1.xyzx).xyz).xxxx)).w;
    r0.w = asuint((rsqrt(asfloat(r0.wwww)))).w;
    precise float4 fxo_shader_fxo_precise_5366 = asfloat(r0.wwww) * asfloat(r1.xyzx);
    o3.xyz = (fxo_shader_fxo_precise_5366).xyz;
    if (asuint((float4(g_sunVisibility, asfloat(g_lightingQuality), asfloat((g_writeGBufferVelocityBranch) ? 0xffffffffu : 0u), asfloat((g_decalsBufferEnable) ? 0xffffffffu : 0u)).zzzz).x) != 0u) {
        precise float4 fxo_shader_fxo_precise_5678 = v0.yyyy * float4(g_prevWorld[1][0], g_prevWorld[1][1], g_prevWorld[1][2], g_prevWorld[1][3]).xyzx;
        r1.xyz = asuint((fxo_shader_fxo_precise_5678)).xyz;
        precise float4 fxo_shader_fxo_precise_5870 = mad(v0.xxxx, float4(g_prevWorld[0][0], g_prevWorld[0][1], g_prevWorld[0][2], g_prevWorld[0][3]).xyzx, asfloat(r1.xyzx));
        r1.xyz = asuint((fxo_shader_fxo_precise_5870)).xyz;
        precise float4 fxo_shader_fxo_precise_6084 = mad(v0.zzzz, float4(g_prevWorld[2][0], g_prevWorld[2][1], g_prevWorld[2][2], g_prevWorld[2][3]).xyzx, asfloat(r1.xyzx));
        r1.xyz = asuint((fxo_shader_fxo_precise_6084)).xyz;
        precise float4 fxo_shader_fxo_precise_6298 = asfloat(r1.xyzx) + float4(g_prevWorld[3][0], g_prevWorld[3][1], g_prevWorld[3][2], g_prevWorld[3][3]).xyzx;
        r1.xyz = asuint((fxo_shader_fxo_precise_6298)).xyz;
        precise float4 fxo_shader_fxo_precise_6499 = asfloat(r1.yyyy) * float4(g_reprojectionMat[1][0], g_reprojectionMat[1][1], g_reprojectionMat[1][2], g_reprojectionMat[1][3]).xywx;
        r2.xyz = asuint((fxo_shader_fxo_precise_6499)).xyz;
        precise float4 fxo_shader_fxo_precise_6724 = mad(asfloat(r1.xxxx), float4(g_reprojectionMat[0][0], g_reprojectionMat[0][1], g_reprojectionMat[0][2], g_reprojectionMat[0][3]).xyxw, asfloat(r2.xyxz));
        r1.xyw = asuint((fxo_shader_fxo_precise_6724)).xyw;
        precise float4 fxo_shader_fxo_precise_6971 = mad(asfloat(r1.zzzz), float4(g_reprojectionMat[2][0], g_reprojectionMat[2][1], g_reprojectionMat[2][2], g_reprojectionMat[2][3]).xywx, asfloat(r1.xywx));
        r1.xyz = asuint((fxo_shader_fxo_precise_6971)).xyz;
        precise float4 fxo_shader_fxo_precise_7218 = asfloat(r1.xyzx) + float4(g_reprojectionMat[3][0], g_reprojectionMat[3][1], g_reprojectionMat[3][2], g_reprojectionMat[3][3]).xywx;
        r1.xyz = asuint((fxo_shader_fxo_precise_7218)).xyz;
    }
    else {
        r1.xyz = asuint((float4(0.0f, 0.0f, 0.0f, 0.0f))).xyz;
    }
    precise float4 fxo_shader_fxo_precise_7529 = asfloat(r0.yyyy) * float4(g_viewMat[1][0], g_viewMat[1][1], g_viewMat[1][2], g_viewMat[1][3]).xyzw;
    r2.xyzw = asuint((fxo_shader_fxo_precise_7529)).xyzw;
    precise float4 fxo_shader_fxo_precise_7716 = mad(asfloat(r0.xxxx), float4(g_viewMat[0][0], g_viewMat[0][1], g_viewMat[0][2], g_viewMat[0][3]).xyzw, asfloat(r2.xyzw));
    r2.xyzw = asuint((fxo_shader_fxo_precise_7716)).xyzw;
    precise float4 fxo_shader_fxo_precise_7925 = mad(asfloat(r0.zzzz), float4(g_viewMat[2][0], g_viewMat[2][1], g_viewMat[2][2], g_viewMat[2][3]).xyzw, asfloat(r2.xyzw));
    r2.xyzw = asuint((fxo_shader_fxo_precise_7925)).xyzw;
    precise float4 fxo_shader_fxo_precise_8134 = asfloat(r2.xyzw) + float4(g_viewMat[3][0], g_viewMat[3][1], g_viewMat[3][2], g_viewMat[3][3]).xyzw;
    r2.xyzw = asuint((fxo_shader_fxo_precise_8134)).xyzw;
    r3.x = asuint((float4(g_jitteredProjMat[0][0], g_jitteredProjMat[0][1], g_jitteredProjMat[0][2], g_jitteredProjMat[0][3]).xxxx)).x;
    r3.y = asuint((float4(g_jitteredProjMat[1][0], g_jitteredProjMat[1][1], g_jitteredProjMat[1][2], g_jitteredProjMat[1][3]).xxxx)).y;
    r3.z = asuint((float4(g_jitteredProjMat[2][0], g_jitteredProjMat[2][1], g_jitteredProjMat[2][2], g_jitteredProjMat[2][3]).xxxx)).z;
    r3.w = asuint((float4(g_jitteredProjMat[3][0], g_jitteredProjMat[3][1], g_jitteredProjMat[3][2], g_jitteredProjMat[3][3]).xxxx)).w;
    o0.x = (dot(asfloat(r2.xyzw).xyzw, asfloat(r3.xyzw).xyzw).xxxx).x;
    r3.x = asuint((float4(g_jitteredProjMat[0][0], g_jitteredProjMat[0][1], g_jitteredProjMat[0][2], g_jitteredProjMat[0][3]).yyyy)).x;
    r3.y = asuint((float4(g_jitteredProjMat[1][0], g_jitteredProjMat[1][1], g_jitteredProjMat[1][2], g_jitteredProjMat[1][3]).yyyy)).y;
    r3.z = asuint((float4(g_jitteredProjMat[2][0], g_jitteredProjMat[2][1], g_jitteredProjMat[2][2], g_jitteredProjMat[2][3]).yyyy)).z;
    r3.w = asuint((float4(g_jitteredProjMat[3][0], g_jitteredProjMat[3][1], g_jitteredProjMat[3][2], g_jitteredProjMat[3][3]).yyyy)).w;
    o0.y = (dot(asfloat(r2.xyzw).xyzw, asfloat(r3.xyzw).xyzw).xxxx).y;
    r3.x = asuint((float4(g_jitteredProjMat[0][0], g_jitteredProjMat[0][1], g_jitteredProjMat[0][2], g_jitteredProjMat[0][3]).zzzz)).x;
    r3.y = asuint((float4(g_jitteredProjMat[1][0], g_jitteredProjMat[1][1], g_jitteredProjMat[1][2], g_jitteredProjMat[1][3]).zzzz)).y;
    if (fxo_selection0 == true) {
        precise float4 fxo_shader_fxo_precise_9823 = float4(g_jitteredProjMat[2][0], g_jitteredProjMat[2][1], g_jitteredProjMat[2][2], g_jitteredProjMat[2][3]).zzzz + (1e-04f).xxxx;
        r3.z = asuint((fxo_shader_fxo_precise_9823)).z;
    }
    else {
        precise float4 fxo_shader_fxo_precise_9823 = float4(g_jitteredProjMat[2][0], g_jitteredProjMat[2][1], g_jitteredProjMat[2][2], g_jitteredProjMat[2][3]).zzzz + (-1e-04f).xxxx;
        r3.z = asuint((fxo_shader_fxo_precise_9823)).z;
    }
    r3.w = asuint((float4(g_jitteredProjMat[3][0], g_jitteredProjMat[3][1], g_jitteredProjMat[3][2], g_jitteredProjMat[3][3]).zzzz)).w;
    o0.z = (dot(asfloat(r2.xyzw).xyzw, asfloat(r3.xyzw).xyzw).xxxx).z;
    r3.x = asuint((float4(g_jitteredProjMat[0][0], g_jitteredProjMat[0][1], g_jitteredProjMat[0][2], g_jitteredProjMat[0][3]).wwww)).x;
    r3.y = asuint((float4(g_jitteredProjMat[1][0], g_jitteredProjMat[1][1], g_jitteredProjMat[1][2], g_jitteredProjMat[1][3]).wwww)).y;
    r3.z = asuint((float4(g_jitteredProjMat[2][0], g_jitteredProjMat[2][1], g_jitteredProjMat[2][2], g_jitteredProjMat[2][3]).wwww)).z;
    r3.w = asuint((float4(g_jitteredProjMat[3][0], g_jitteredProjMat[3][1], g_jitteredProjMat[3][2], g_jitteredProjMat[3][3]).wwww)).w;
    o0.w = (dot(asfloat(r2.xyzw).xyzw, asfloat(r3.xyzw).xyzw).xxxx).w;
    o5.xyz = (asfloat(r0.xyzx)).xyz;
    o6.xyz = (asfloat(r1.xyzx)).xyz;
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

PS_OUTPUT fxo_entry1(VS_OUTPUT input, bool input8 : SV_IsFrontFace, uniform bool fxo_selection0, uniform int fxo_selection1, uniform int fxo_selection2, uniform int fxo_selection3)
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
    float4 v8 = 0;
    float4 o0 = 0;
    float4 o1 = 0;
    float4 o2 = 0;
    float4 o3 = 0;
    float4 o4 = 0;
    uint4 r0 = 0u;
    uint4 r1 = 0u;
    uint4 r2 = 0u;
    uint4 r3 = 0u;
    if (fxo_selection3 == 0 || fxo_selection3 == 1) {
        if (fxo_selection2 == 1) {
            if (fxo_selection1 == 0 || fxo_selection1 == 1 || fxo_selection1 == 2) {
                uint4 r4 = 0u;

                v0.xyzw = input.sv_position0;
                v1.xyz = input.texcoord1;
                v2.xyz = input.texcoord2;
                v3.xyz = input.texcoord3;
                v4.xy = input.texcoord0;
                v5.xyzw = input.texcoord4;
                v6.xyzw = input.texcoord5;
                v7.xyzw = input.texcoord7;
                v8.x = asfloat(input8 ? 0xffffffffu : 0u);

                precise float4 fxo_shader_fxo_precise_0 = v0.xyxx * float4(g_screen.x, g_screen.y, g_screen.z, g_screen.w).zwzz;
                r0.xy = asuint((fxo_shader_fxo_precise_0)).xy;
                precise float4 fxo_shader_fxo_precise_148 = asfloat(r0.xxxy) / float4(g_DRRParams.x, g_DRRParams.y, g_DRRParams.z, g_DRRParams.w).xxxy;
                r0.zw = asuint((fxo_shader_fxo_precise_148)).zw;
                precise float4 fxo_shader_fxo_precise_321 = asfloat(r0.zzzw) + (-float4(g_TAAParams.x, g_TAAParams.y, g_TAAParams.z, g_TAAParams.w).xxxy);
                r0.zw = asuint((fxo_shader_fxo_precise_321)).zw;
                precise float4 fxo_shader_fxo_precise_497 = asfloat(r0.wwww) * float4(g_worldReconstructionMat[1][0], g_worldReconstructionMat[1][1], g_worldReconstructionMat[1][2], g_worldReconstructionMat[1][3]).xyzw;
                r1.xyzw = asuint((fxo_shader_fxo_precise_497)).xyzw;
                precise float4 fxo_shader_fxo_precise_742 = mad(asfloat(r0.zzzz), float4(g_worldReconstructionMat[0][0], g_worldReconstructionMat[0][1], g_worldReconstructionMat[0][2], g_worldReconstructionMat[0][3]).xyzw, asfloat(r1.xyzw));
                r1.xyzw = asuint((fxo_shader_fxo_precise_742)).xyzw;
                r2.xyzw = asuint((g_hierarchicalZMap.SampleLevel(SS_FILTER_POINT_ADDRESS_CLAMP_shared, asfloat(r0.xyxx).xy, (0.0f).xxxx.x).xyzw)).xyzw;
                r0.xyzw = asuint((g_GBufferChannel1.SampleLevel(SS_FILTER_POINT_ADDRESS_CLAMP_shared, asfloat(r0.xyxx).xy, (0.0f).xxxx.x).xyzw)).xyzw;
                precise float4 fxo_shader_fxo_precise_1286 = float4(1.0f, 1.0f, 1.0f, 1.0f) / abs(asfloat(r2.xxxx));
                r2.x = asuint((fxo_shader_fxo_precise_1286)).x;
                precise float4 fxo_shader_fxo_precise_1419 = mad(asfloat(r2.xxxx), float4(g_worldReconstructionMat[2][0], g_worldReconstructionMat[2][1], g_worldReconstructionMat[2][2], g_worldReconstructionMat[2][3]).xyzw, asfloat(r1.xyzw));
                r1.xyzw = asuint((fxo_shader_fxo_precise_1419)).xyzw;
                precise float4 fxo_shader_fxo_precise_1688 = asfloat(r1.xyzw) + float4(g_worldReconstructionMat[3][0], g_worldReconstructionMat[3][1], g_worldReconstructionMat[3][2], g_worldReconstructionMat[3][3]).xyzw;
                r1.xyzw = asuint((fxo_shader_fxo_precise_1688)).xyzw;
                precise float4 fxo_shader_fxo_precise_1935 = asfloat(r1.xyzx) / asfloat(r1.wwww);
                r1.xyz = asuint((fxo_shader_fxo_precise_1935)).xyz;
                precise float4 fxo_shader_fxo_precise_2057 = (-asfloat(r1.xyzx)) + v5.xyzx;
                r1.xyz = asuint((fxo_shader_fxo_precise_2057)).xyz;
                r1.x = asuint((dot(asfloat(r1.xyzx).xyz, asfloat(r1.xyzx).xyz).xxxx)).x;
                r1.x = asuint((sqrt(asfloat(r1.xxxx)))).x;
                precise float4 fxo_shader_fxo_precise_2297 = (-float4(g_alphaMulShading, g_distanceFade, asfloat((g_flipHor) ? 0xffffffffu : 0u), asfloat((g_flipVert) ? 0xffffffffu : 0u)).yyyy) + (1.0f).xxxx;
                r1.y = asuint((fxo_shader_fxo_precise_2297)).y;
                precise float4 fxo_shader_fxo_precise_2525 = mad(asfloat(r1.yyyy), (0.1f).xxxx, (-asfloat(r1.xxxx)));
                r1.x = asuint((fxo_shader_fxo_precise_2525)).x;
                precise float4 fxo_shader_fxo_precise_2662 = saturate(asfloat(r1.xxxx) * (100.0f).xxxx);
                r1.x = asuint((fxo_shader_fxo_precise_2662)).x;
                precise float4 fxo_shader_fxo_precise_2784 = (-v4.xxyx) + float4(0.0f, 1.0f, 1.0f, 0.0f);
                r1.yz = asuint((fxo_shader_fxo_precise_2784)).yz;
                r1.yz = asuint((asuint(float4(g_alphaMulShading, g_distanceFade, asfloat((g_flipHor) ? 0xffffffffu : 0u), asfloat((g_flipVert) ? 0xffffffffu : 0u)).zzwz) != 0u ? asfloat(r1.yyzy) : v4.xxyx)).yz;
                r2.xyzw = asuint((tex2D(albedoSmlSampler, asfloat(r1.yzyy).xy).xyzw)).xyzw;
                precise float4 fxo_shader_fxo_precise_3190 = asfloat(r1.xxxx) * asfloat(r2.wwww);
                r1.x = asuint((fxo_shader_fxo_precise_3190)).x;
                o2.xyz = (asfloat(r2.xyzx)).xyz;
                precise float4 fxo_shader_fxo_precise_3345 = asfloat(r1.xxxx) * float4(g_alphaMulShading, g_distanceFade, asfloat((g_flipHor) ? 0xffffffffu : 0u), asfloat((g_flipVert) ? 0xffffffffu : 0u)).xxxx;
                r2.w = asuint((fxo_shader_fxo_precise_3345)).w;
                precise float4 fxo_shader_fxo_precise_3576 = asfloat(r1.xxxx) * float4(asfloat((g_useNormalPackDXT1) ? 0xffffffffu : 0u), asfloat((g_enableAO) ? 0xffffffffu : 0u), g_alphaMulNormal, g_alphaMulAlbedo).wwwz;
                r1.xw = asuint((fxo_shader_fxo_precise_3576)).xw;
                r2.z = asuint(((0.0f).xxxx)).z;
                o0.zw = (asfloat(r2.zzzw)).zw;
                o3.yzw = (asfloat(r2.zzzw)).yzw;
                r2.xyzw = asuint((tex2D(metallicGlossSmlSampler, asfloat(r1.yzyy).xy).xyzw)).xyzw;
                r3.xyzw = asuint((tex2D(normalSmlSampler, asfloat(r1.yzyy).xy).xyzw)).xyzw;
                r4.yz = asuint((asfloat(r2.xxyx))).yz;
                r4.x = asuint(((1.0f).xxxx)).x;
                r2.xyz = asuint((asuint(float4(asfloat((g_useNormalPackDXT1) ? 0xffffffffu : 0u), asfloat((g_enableAO) ? 0xffffffffu : 0u), g_alphaMulNormal, g_alphaMulAlbedo).yyyy) != 0u ? asfloat(r2.xyzx) : asfloat(r4.xyzx))).xyz;
            }
        }
    }
    else {
        if (fxo_selection2 == 1) {
            if (fxo_selection1 == 0 || fxo_selection1 == 1 || fxo_selection1 == 2) {
                uint4 r4 = 0u;

                v0.xyzw = input.sv_position0;
                v1.xyz = input.texcoord1;
                v2.xyz = input.texcoord2;
                v3.xyz = input.texcoord3;
                v4.xy = input.texcoord0;
                v5.xyzw = input.texcoord4;
                v6.xyzw = input.texcoord5;
                v7.xyzw = input.texcoord7;
                v8.x = asfloat(input8 ? 0xffffffffu : 0u);

                precise float4 fxo_shader_fxo_precise_0 = v0.xyxx * float4(g_screen.x, g_screen.y, g_screen.z, g_screen.w).zwzz;
                r0.xy = asuint((fxo_shader_fxo_precise_0)).xy;
                precise float4 fxo_shader_fxo_precise_148 = asfloat(r0.xxxy) / float4(g_DRRParams.x, g_DRRParams.y, g_DRRParams.z, g_DRRParams.w).xxxy;
                r0.zw = asuint((fxo_shader_fxo_precise_148)).zw;
                precise float4 fxo_shader_fxo_precise_321 = asfloat(r0.zzzw) + (-float4(g_TAAParams.x, g_TAAParams.y, g_TAAParams.z, g_TAAParams.w).xxxy);
                r0.zw = asuint((fxo_shader_fxo_precise_321)).zw;
                precise float4 fxo_shader_fxo_precise_497 = asfloat(r0.wwww) * float4(g_worldReconstructionMat[1][0], g_worldReconstructionMat[1][1], g_worldReconstructionMat[1][2], g_worldReconstructionMat[1][3]).xyzw;
                r1.xyzw = asuint((fxo_shader_fxo_precise_497)).xyzw;
                precise float4 fxo_shader_fxo_precise_742 = mad(asfloat(r0.zzzz), float4(g_worldReconstructionMat[0][0], g_worldReconstructionMat[0][1], g_worldReconstructionMat[0][2], g_worldReconstructionMat[0][3]).xyzw, asfloat(r1.xyzw));
                r1.xyzw = asuint((fxo_shader_fxo_precise_742)).xyzw;
                r2.xyzw = asuint((g_hierarchicalZMap.SampleLevel(SS_FILTER_POINT_ADDRESS_CLAMP_shared, asfloat(r0.xyxx).xy, (0.0f).xxxx.x).xyzw)).xyzw;
                r0.xyzw = asuint((g_GBufferChannel1.SampleLevel(SS_FILTER_POINT_ADDRESS_CLAMP_shared, asfloat(r0.xyxx).xy, (0.0f).xxxx.x).xyzw)).xyzw;
                precise float4 fxo_shader_fxo_precise_1286 = float4(1.0f, 1.0f, 1.0f, 1.0f) / abs(asfloat(r2.xxxx));
                r2.x = asuint((fxo_shader_fxo_precise_1286)).x;
                precise float4 fxo_shader_fxo_precise_1419 = mad(asfloat(r2.xxxx), float4(g_worldReconstructionMat[2][0], g_worldReconstructionMat[2][1], g_worldReconstructionMat[2][2], g_worldReconstructionMat[2][3]).xyzw, asfloat(r1.xyzw));
                r1.xyzw = asuint((fxo_shader_fxo_precise_1419)).xyzw;
                precise float4 fxo_shader_fxo_precise_1688 = asfloat(r1.xyzw) + float4(g_worldReconstructionMat[3][0], g_worldReconstructionMat[3][1], g_worldReconstructionMat[3][2], g_worldReconstructionMat[3][3]).xyzw;
                r1.xyzw = asuint((fxo_shader_fxo_precise_1688)).xyzw;
                precise float4 fxo_shader_fxo_precise_1935 = asfloat(r1.xyzx) / asfloat(r1.wwww);
                r1.xyz = asuint((fxo_shader_fxo_precise_1935)).xyz;
                precise float4 fxo_shader_fxo_precise_2057 = (-asfloat(r1.xyzx)) + v5.xyzx;
                r1.xyz = asuint((fxo_shader_fxo_precise_2057)).xyz;
                r1.x = asuint((dot(asfloat(r1.xyzx).xyz, asfloat(r1.xyzx).xyz).xxxx)).x;
                r1.x = asuint((sqrt(asfloat(r1.xxxx)))).x;
                precise float4 fxo_shader_fxo_precise_2297 = (-float4(g_alphaMulShading, g_distanceFade, asfloat((g_flipHor) ? 0xffffffffu : 0u), asfloat((g_flipVert) ? 0xffffffffu : 0u)).yyyy) + (1.0f).xxxx;
                r1.y = asuint((fxo_shader_fxo_precise_2297)).y;
                precise float4 fxo_shader_fxo_precise_2525 = mad(asfloat(r1.yyyy), (0.1f).xxxx, (-asfloat(r1.xxxx)));
                r1.x = asuint((fxo_shader_fxo_precise_2525)).x;
                precise float4 fxo_shader_fxo_precise_2662 = saturate(asfloat(r1.xxxx) * (100.0f).xxxx);
                r1.x = asuint((fxo_shader_fxo_precise_2662)).x;
                precise float4 fxo_shader_fxo_precise_2784 = (-v4.xxyx) + float4(0.0f, 1.0f, 1.0f, 0.0f);
                r1.yz = asuint((fxo_shader_fxo_precise_2784)).yz;
                r1.yz = asuint((asuint(float4(g_alphaMulShading, g_distanceFade, asfloat((g_flipHor) ? 0xffffffffu : 0u), asfloat((g_flipVert) ? 0xffffffffu : 0u)).zzwz) != 0u ? asfloat(r1.yyzy) : v4.xxyx)).yz;
                r2.xyzw = asuint((tex2D(albedoSmlSampler, asfloat(r1.yzyy).xy).xyzw)).xyzw;
                precise float4 fxo_shader_fxo_precise_3190 = asfloat(r1.xxxx) * asfloat(r2.wwww);
                r1.x = asuint((fxo_shader_fxo_precise_3190)).x;
                o2.xyz = (asfloat(r2.xyzx)).xyz;
                precise float4 fxo_shader_fxo_precise_3345 = (-v7.xxxx) + (1.0f).xxxx;
                r1.w = asuint((fxo_shader_fxo_precise_3345)).w;
                precise float4 fxo_shader_fxo_precise_3452 = asfloat(r1.wwww) * asfloat(r1.xxxx);
                r1.x = asuint((fxo_shader_fxo_precise_3452)).x;
                precise float4 fxo_shader_fxo_precise_3570 = asfloat(r1.xxxx) * float4(g_alphaMulShading, g_distanceFade, asfloat((g_flipHor) ? 0xffffffffu : 0u), asfloat((g_flipVert) ? 0xffffffffu : 0u)).xxxx;
                r2.w = asuint((fxo_shader_fxo_precise_3570)).w;
                precise float4 fxo_shader_fxo_precise_3801 = asfloat(r1.xxxx) * float4(asfloat((g_useNormalPackDXT1) ? 0xffffffffu : 0u), asfloat((g_enableAO) ? 0xffffffffu : 0u), g_alphaMulNormal, g_alphaMulAlbedo).wwwz;
                r1.xw = asuint((fxo_shader_fxo_precise_3801)).xw;
                r2.z = asuint(((0.0f).xxxx)).z;
                o0.zw = (asfloat(r2.zzzw)).zw;
                o3.yzw = (asfloat(r2.zzzw)).yzw;
                r2.xyzw = asuint((tex2D(metallicGlossSmlSampler, asfloat(r1.yzyy).xy).xyzw)).xyzw;
                r3.xyzw = asuint((tex2D(normalSmlSampler, asfloat(r1.yzyy).xy).xyzw)).xyzw;
                r4.yz = asuint((asfloat(r2.xxyx))).yz;
                r4.x = asuint(((1.0f).xxxx)).x;
                r2.xyz = asuint((asuint(float4(asfloat((g_useNormalPackDXT1) ? 0xffffffffu : 0u), asfloat((g_enableAO) ? 0xffffffffu : 0u), g_alphaMulNormal, g_alphaMulAlbedo).yyyy) != 0u ? asfloat(r2.xyzx) : asfloat(r4.xyzx))).xyz;
            }
        }
    }
    if (fxo_selection3 == 0) {
        if (fxo_selection2 == 0) {

            v0.xyzw = input.sv_position0;
            v1.xyz = input.texcoord1;
            v2.xyz = input.texcoord2;
            v3.xyz = input.texcoord3;
            v4.xy = input.texcoord0;
            v5.xyzw = input.texcoord4;
            v6.xyzw = input.texcoord5;
            v7.xyzw = input.texcoord7;
            v8.x = asfloat(input8 ? 0xffffffffu : 0u);

            precise float4 fxo_shader_fxo_precise_0 = v0.xyxx * float4(g_screen.x, g_screen.y, g_screen.z, g_screen.w).zwzz;
            r0.xy = asuint((fxo_shader_fxo_precise_0)).xy;
            precise float4 fxo_shader_fxo_precise_148 = asfloat(r0.xxxy) / float4(g_DRRParams.x, g_DRRParams.y, g_DRRParams.z, g_DRRParams.w).xxxy;
            r0.zw = asuint((fxo_shader_fxo_precise_148)).zw;
            r1.xyzw = asuint((tex2Dlod(g_hierarchicalZMapSampler, float4(asfloat(r0.xyxx).xy, 0.0f, (0.0f).xxxx.x)).xyzw)).xyzw;
            precise float4 fxo_shader_fxo_precise_441 = float4(1.0f, 1.0f, 1.0f, 1.0f) / abs(asfloat(r1.xxxx));
            r0.x = asuint((fxo_shader_fxo_precise_441)).x;
            precise float4 fxo_shader_fxo_precise_572 = asfloat(r0.zzwz) + (-float4(g_TAAParams.x, g_TAAParams.y, g_TAAParams.z, g_TAAParams.w).xxyx);
            r0.yz = asuint((fxo_shader_fxo_precise_572)).yz;
            precise float4 fxo_shader_fxo_precise_748 = asfloat(r0.zzzz) * float4(g_worldReconstructionMat[1][0], g_worldReconstructionMat[1][1], g_worldReconstructionMat[1][2], g_worldReconstructionMat[1][3]).xyzw;
            r1.xyzw = asuint((fxo_shader_fxo_precise_748)).xyzw;
            precise float4 fxo_shader_fxo_precise_993 = mad(asfloat(r0.yyyy), float4(g_worldReconstructionMat[0][0], g_worldReconstructionMat[0][1], g_worldReconstructionMat[0][2], g_worldReconstructionMat[0][3]).xyzw, asfloat(r1.xyzw));
            r1.xyzw = asuint((fxo_shader_fxo_precise_993)).xyzw;
            precise float4 fxo_shader_fxo_precise_1260 = mad(asfloat(r0.xxxx), float4(g_worldReconstructionMat[2][0], g_worldReconstructionMat[2][1], g_worldReconstructionMat[2][2], g_worldReconstructionMat[2][3]).xyzw, asfloat(r1.xyzw));
            r0.xyzw = asuint((fxo_shader_fxo_precise_1260)).xyzw;
            precise float4 fxo_shader_fxo_precise_1529 = asfloat(r0.xyzw) + float4(g_worldReconstructionMat[3][0], g_worldReconstructionMat[3][1], g_worldReconstructionMat[3][2], g_worldReconstructionMat[3][3]).xyzw;
            r0.xyzw = asuint((fxo_shader_fxo_precise_1529)).xyzw;
            precise float4 fxo_shader_fxo_precise_1776 = asfloat(r0.xyzx) / asfloat(r0.wwww);
            r0.xyz = asuint((fxo_shader_fxo_precise_1776)).xyz;
            precise float4 fxo_shader_fxo_precise_1898 = (-asfloat(r0.xyzx)) + v5.xyzx;
            r0.xyz = asuint((fxo_shader_fxo_precise_1898)).xyz;
            r0.x = asuint((dot(asfloat(r0.xyzx).xyz, asfloat(r0.xyzx).xyz).xxxx)).x;
            r0.x = asuint((sqrt(asfloat(r0.xxxx)))).x;
            precise float4 fxo_shader_fxo_precise_2138 = (-float4(g_alphaMulShading, g_distanceFade, asfloat((g_flipHor) ? 0xffffffffu : 0u), asfloat((g_flipVert) ? 0xffffffffu : 0u)).yyyy) + (1.0f).xxxx;
            r0.y = asuint((fxo_shader_fxo_precise_2138)).y;
            precise float4 fxo_shader_fxo_precise_2366 = mad(asfloat(r0.yyyy), (0.1f).xxxx, (-asfloat(r0.xxxx)));
            r0.x = asuint((fxo_shader_fxo_precise_2366)).x;
            precise float4 fxo_shader_fxo_precise_2503 = saturate(asfloat(r0.xxxx) * (100.0f).xxxx);
            r0.x = asuint((fxo_shader_fxo_precise_2503)).x;
            precise float4 fxo_shader_fxo_precise_2625 = (-v4.xxyx) + float4(0.0f, 1.0f, 1.0f, 0.0f);
            r0.yz = asuint((fxo_shader_fxo_precise_2625)).yz;
            r0.yz = asuint((asuint(float4(g_alphaMulShading, g_distanceFade, asfloat((g_flipHor) ? 0xffffffffu : 0u), asfloat((g_flipVert) ? 0xffffffffu : 0u)).zzwz) != 0u ? asfloat(r0.yyzy) : v4.xxyx)).yz;
            r1.xyzw = asuint((tex2D(albedoSmlSampler, asfloat(r0.yzyy).xy).xyzw)).xyzw;
            precise float4 fxo_shader_fxo_precise_3030 = asfloat(r0.xxxx) * asfloat(r1.wwww);
            r0.x = asuint((fxo_shader_fxo_precise_3030)).x;
            o2.xyz = (asfloat(r1.xyzx)).xyz;
            precise float4 fxo_shader_fxo_precise_3185 = asfloat(r0.xxxx) * float4(g_alphaMulShading, g_distanceFade, asfloat((g_flipHor) ? 0xffffffffu : 0u), asfloat((g_flipVert) ? 0xffffffffu : 0u)).xxxx;
            r1.w = asuint((fxo_shader_fxo_precise_3185)).w;
            precise float4 fxo_shader_fxo_precise_3416 = asfloat(r0.xxxx) * float4(asfloat((g_useNormalPackDXT1) ? 0xffffffffu : 0u), asfloat((g_enableAO) ? 0xffffffffu : 0u), g_alphaMulNormal, g_alphaMulAlbedo).wwwz;
            r0.xw = asuint((fxo_shader_fxo_precise_3416)).xw;
            r1.z = asuint(((0.0f).xxxx)).z;
            o0.zw = (asfloat(r1.zzzw)).zw;
            o3.yzw = (asfloat(r1.zzzw)).yzw;
            r1.xyzw = asuint((tex2D(metallicGlossSmlSampler, asfloat(r0.yzyy).xy).xyzw)).xyzw;
            r2.xyzw = asuint((tex2D(normalSmlSampler, asfloat(r0.yzyy).xy).xyzw)).xyzw;
            r3.yz = asuint((asfloat(r1.xxyx))).yz;
            r3.x = asuint(((1.0f).xxxx)).x;
            r1.xyz = asuint((asuint(float4(asfloat((g_useNormalPackDXT1) ? 0xffffffffu : 0u), asfloat((g_enableAO) ? 0xffffffffu : 0u), g_alphaMulNormal, g_alphaMulAlbedo).yyyy) != 0u ? asfloat(r1.xyzx) : asfloat(r3.xyzx))).xyz;
            o0.xy = (asfloat(r1.zyzz)).xy;
            precise float4 fxo_shader_fxo_precise_4270 = (-asfloat(r1.xxxx)) + (1.0f).xxxx;
            r0.y = asuint((fxo_shader_fxo_precise_4270)).y;
            o3.x = (max(asfloat(r0.yyyy), (0.0f).xxxx)).x;
            precise float4 fxo_shader_fxo_precise_4437 = (-asfloat(r2.yyyy)) + (1.0f).xxxx;
            r0.y = asuint((fxo_shader_fxo_precise_4437)).y;
            r1.y = asuint((asuint(float4(g_alphaMulShading, g_distanceFade, asfloat((g_flipHor) ? 0xffffffffu : 0u), asfloat((g_flipVert) ? 0xffffffffu : 0u)).wwww) != 0u ? asfloat(r0.yyyy) : asfloat(r2.yyyy))).y;
            r1.zw = asuint((asuint(float4(asfloat((g_useNormalPackDXT1) ? 0xffffffffu : 0u), asfloat((g_enableAO) ? 0xffffffffu : 0u), g_alphaMulNormal, g_alphaMulAlbedo).xxxx) != 0u ? asfloat(r2.xxxz) : asfloat(r2.wwwx))).zw;
            precise float4 fxo_shader_fxo_precise_4978 = (-asfloat(r1.zzzz)) + (1.0f).xxxx;
            r0.y = asuint((fxo_shader_fxo_precise_4978)).y;
            r1.x = asuint((asuint(float4(g_alphaMulShading, g_distanceFade, asfloat((g_flipHor) ? 0xffffffffu : 0u), asfloat((g_flipVert) ? 0xffffffffu : 0u)).zzzz) != 0u ? asfloat(r0.yyyy) : asfloat(r1.zzzz))).x;
            precise float4 fxo_shader_fxo_precise_5300 = mad(asfloat(r1.xywx), float4(2.0f, 2.0f, 2.0f, 0.0f), float4(-1.0f, -1.0f, -1.0f, 0.0f));
            r1.xyz = asuint((fxo_shader_fxo_precise_5300)).xyz;
            r0.y = asuint((dot(asfloat(r1.xyzx).xyz, asfloat(r1.xyzx).xyz).xxxx)).y;
            r0.y = asuint((rsqrt(asfloat(r0.yyyy)))).y;
            precise float4 fxo_shader_fxo_precise_5597 = asfloat(r0.yyyy) * asfloat(r1.xyzx);
            r1.xyz = asuint((fxo_shader_fxo_precise_5597)).xyz;
            precise float4 fxo_shader_fxo_precise_5719 = asfloat(r1.yyyy) * v3.xyzx;
            r2.xyz = asuint((fxo_shader_fxo_precise_5719)).xyz;
            precise float4 fxo_shader_fxo_precise_5832 = mad(asfloat(r1.xxxx), v2.xyxz, asfloat(r2.xyxz));
            r1.xyw = asuint((fxo_shader_fxo_precise_5832)).xyw;
            r0.y = asuint((asuint(v8.xxxx) != 0u ? (1.0f).xxxx : (-1.0f).xxxx)).y;
            precise float4 fxo_shader_fxo_precise_6041 = asfloat(r0.yyyy) * v1.xyzx;
            r2.xyz = asuint((fxo_shader_fxo_precise_6041)).xyz;
            precise float4 fxo_shader_fxo_precise_6154 = mad(asfloat(r1.zzzz), asfloat(r2.xyzx), asfloat(r1.xywx));
            r1.xyz = asuint((fxo_shader_fxo_precise_6154)).xyz;
            r0.y = asuint((dot(asfloat(r1.xyzx).xyz, asfloat(r1.xyzx).xyz).xxxx)).y;
            r0.y = asuint((rsqrt(asfloat(r0.yyyy)))).y;
            precise float4 fxo_shader_fxo_precise_6423 = asfloat(r0.yyyy) * asfloat(r1.xyzx);
            r1.xyz = asuint((fxo_shader_fxo_precise_6423)).xyz;
            precise float4 fxo_shader_fxo_precise_6545 = mad(asfloat(r1.xyzx), float4(0.5f, 0.5f, 0.5f, 0.0f), float4(0.5f, 0.5f, 0.5f, 0.0f));
            o1.xyz = (fxo_shader_fxo_precise_6545).xyz;
            o1.w = (asfloat(r0.wwww)).w;
            o2.w = (asfloat(r0.xxxx)).w;
        }
        else {
            if (fxo_selection1 == 0 || fxo_selection1 == 1 || fxo_selection1 == 2) {
                o0.xy = (asfloat(r2.zyzz)).xy;
                precise float4 fxo_shader_fxo_precise_4430 = (-asfloat(r2.xxxx)) + (1.0f).xxxx;
                r1.y = asuint((fxo_shader_fxo_precise_4430)).y;
                o3.x = (max(asfloat(r0.wwww), asfloat(r1.yyyy))).x;
                precise float4 fxo_shader_fxo_precise_4602 = mad(asfloat(r0.xyzx), float4(2.0f, 2.0f, 2.0f, 0.0f), float4(-1.0f, -1.0f, -1.0f, 0.0f));
                r0.xyz = asuint((fxo_shader_fxo_precise_4602)).xyz;
                r0.w = asuint((dot(asfloat(r0.xyzx).xyz, asfloat(r0.xyzx).xyz).xxxx)).w;
                r0.w = asuint((rsqrt(asfloat(r0.wwww)))).w;
                precise float4 fxo_shader_fxo_precise_4899 = asfloat(r0.wwww) * asfloat(r0.xyzx);
                r0.xyz = asuint((fxo_shader_fxo_precise_4899)).xyz;
                precise float4 fxo_shader_fxo_precise_5021 = (-asfloat(r3.yyyy)) + (1.0f).xxxx;
                r0.w = asuint((fxo_shader_fxo_precise_5021)).w;
                r2.y = asuint((asuint(float4(g_alphaMulShading, g_distanceFade, asfloat((g_flipHor) ? 0xffffffffu : 0u), asfloat((g_flipVert) ? 0xffffffffu : 0u)).wwww) != 0u ? asfloat(r0.wwww) : asfloat(r3.yyyy))).y;
                r2.zw = asuint((asuint(float4(asfloat((g_useNormalPackDXT1) ? 0xffffffffu : 0u), asfloat((g_enableAO) ? 0xffffffffu : 0u), g_alphaMulNormal, g_alphaMulAlbedo).xxxx) != 0u ? asfloat(r3.xxxz) : asfloat(r3.wwwx))).zw;
                precise float4 fxo_shader_fxo_precise_5562 = (-asfloat(r2.zzzz)) + (1.0f).xxxx;
                r0.w = asuint((fxo_shader_fxo_precise_5562)).w;
                r2.x = asuint((asuint(float4(g_alphaMulShading, g_distanceFade, asfloat((g_flipHor) ? 0xffffffffu : 0u), asfloat((g_flipVert) ? 0xffffffffu : 0u)).zzzz) != 0u ? asfloat(r0.wwww) : asfloat(r2.zzzz))).x;
                precise float4 fxo_shader_fxo_precise_5884 = mad(asfloat(r2.xywx), float4(2.0f, 2.0f, 2.0f, 0.0f), float4(-1.0f, -1.0f, -1.0f, 0.0f));
                r2.xyz = asuint((fxo_shader_fxo_precise_5884)).xyz;
                r0.w = asuint((dot(asfloat(r2.xyzx).xyz, asfloat(r2.xyzx).xyz).xxxx)).w;
                r0.w = asuint((rsqrt(asfloat(r0.wwww)))).w;
                precise float4 fxo_shader_fxo_precise_6181 = asfloat(r0.wwww) * asfloat(r2.xyzx);
                r2.xyz = asuint((fxo_shader_fxo_precise_6181)).xyz;
                precise float4 fxo_shader_fxo_precise_6303 = asfloat(r2.yyyy) * v3.xyzx;
                r3.xyz = asuint((fxo_shader_fxo_precise_6303)).xyz;
                precise float4 fxo_shader_fxo_precise_6416 = mad(asfloat(r2.xxxx), v2.xyxz, asfloat(r3.xyxz));
                r2.xyw = asuint((fxo_shader_fxo_precise_6416)).xyw;
                precise float4 fxo_shader_fxo_precise_6551 = mad(asfloat(r2.zzzz), asfloat(r0.xyzx), asfloat(r2.xywx));
                r0.xyz = asuint((fxo_shader_fxo_precise_6551)).xyz;
                r0.w = asuint((dot(asfloat(r0.xyzx).xyz, asfloat(r0.xyzx).xyz).xxxx)).w;
                r0.w = asuint((rsqrt(asfloat(r0.wwww)))).w;
                precise float4 fxo_shader_fxo_precise_6820 = asfloat(r0.wwww) * asfloat(r0.xyzx);
                r0.xyz = asuint((fxo_shader_fxo_precise_6820)).xyz;
                precise float4 fxo_shader_fxo_precise_6942 = mad(asfloat(r0.xyzx), float4(0.5f, 0.5f, 0.5f, 0.0f), float4(0.5f, 0.5f, 0.5f, 0.0f));
                o1.xyz = (fxo_shader_fxo_precise_6942).xyz;
                o1.w = (asfloat(r1.wwww)).w;
                o2.w = (asfloat(r1.xxxx)).w;
            }
            else {

                v0.xyzw = input.sv_position0;
                v1.xyz = input.texcoord1;
                v2.xyz = input.texcoord2;
                v3.xyz = input.texcoord3;
                v4.xy = input.texcoord0;
                v5.xyzw = input.texcoord4;
                v6.xyzw = input.texcoord5;
                v7.xyzw = input.texcoord7;
                v8.x = asfloat(input8 ? 0xffffffffu : 0u);

                precise float4 fxo_shader_fxo_precise_0 = v0.xyxx * float4(g_screen.x, g_screen.y, g_screen.z, g_screen.w).zwzz;
                r0.xy = asuint((fxo_shader_fxo_precise_0)).xy;
                precise float4 fxo_shader_fxo_precise_148 = asfloat(r0.xxxy) / float4(g_DRRParams.x, g_DRRParams.y, g_DRRParams.z, g_DRRParams.w).xxxy;
                r0.zw = asuint((fxo_shader_fxo_precise_148)).zw;
                r1.xyzw = asuint((tex2Dlod(g_hierarchicalZMapSampler, float4(asfloat(r0.xyxx).xy, 0.0f, (0.0f).xxxx.x)).xyzw)).xyzw;
                precise float4 fxo_shader_fxo_precise_441 = float4(1.0f, 1.0f, 1.0f, 1.0f) / abs(asfloat(r1.xxxx));
                r0.x = asuint((fxo_shader_fxo_precise_441)).x;
                precise float4 fxo_shader_fxo_precise_572 = asfloat(r0.zzwz) + (-float4(g_TAAParams.x, g_TAAParams.y, g_TAAParams.z, g_TAAParams.w).xxyx);
                r0.yz = asuint((fxo_shader_fxo_precise_572)).yz;
                precise float4 fxo_shader_fxo_precise_748 = asfloat(r0.zzzz) * float4(g_worldReconstructionMat[1][0], g_worldReconstructionMat[1][1], g_worldReconstructionMat[1][2], g_worldReconstructionMat[1][3]).xyzw;
                r1.xyzw = asuint((fxo_shader_fxo_precise_748)).xyzw;
                precise float4 fxo_shader_fxo_precise_993 = mad(asfloat(r0.yyyy), float4(g_worldReconstructionMat[0][0], g_worldReconstructionMat[0][1], g_worldReconstructionMat[0][2], g_worldReconstructionMat[0][3]).xyzw, asfloat(r1.xyzw));
                r1.xyzw = asuint((fxo_shader_fxo_precise_993)).xyzw;
                precise float4 fxo_shader_fxo_precise_1260 = mad(asfloat(r0.xxxx), float4(g_worldReconstructionMat[2][0], g_worldReconstructionMat[2][1], g_worldReconstructionMat[2][2], g_worldReconstructionMat[2][3]).xyzw, asfloat(r1.xyzw));
                r0.xyzw = asuint((fxo_shader_fxo_precise_1260)).xyzw;
                precise float4 fxo_shader_fxo_precise_1529 = asfloat(r0.xyzw) + float4(g_worldReconstructionMat[3][0], g_worldReconstructionMat[3][1], g_worldReconstructionMat[3][2], g_worldReconstructionMat[3][3]).xyzw;
                r0.xyzw = asuint((fxo_shader_fxo_precise_1529)).xyzw;
                precise float4 fxo_shader_fxo_precise_1776 = asfloat(r0.xyzx) / asfloat(r0.wwww);
                r0.xyz = asuint((fxo_shader_fxo_precise_1776)).xyz;
                precise float4 fxo_shader_fxo_precise_1898 = (-asfloat(r0.xyzx)) + v5.xyzx;
                r0.xyz = asuint((fxo_shader_fxo_precise_1898)).xyz;
                r0.x = asuint((dot(asfloat(r0.xyzx).xyz, asfloat(r0.xyzx).xyz).xxxx)).x;
                r0.x = asuint((sqrt(asfloat(r0.xxxx)))).x;
                precise float4 fxo_shader_fxo_precise_2138 = (-float4(g_alphaMulShading, g_distanceFade, asfloat((g_flipHor) ? 0xffffffffu : 0u), asfloat((g_flipVert) ? 0xffffffffu : 0u)).yyyy) + (1.0f).xxxx;
                r0.y = asuint((fxo_shader_fxo_precise_2138)).y;
                precise float4 fxo_shader_fxo_precise_2366 = mad(asfloat(r0.yyyy), (0.1f).xxxx, (-asfloat(r0.xxxx)));
                r0.x = asuint((fxo_shader_fxo_precise_2366)).x;
                precise float4 fxo_shader_fxo_precise_2503 = saturate(asfloat(r0.xxxx) * (100.0f).xxxx);
                r0.x = asuint((fxo_shader_fxo_precise_2503)).x;
                precise float4 fxo_shader_fxo_precise_2625 = (-v4.xxyx) + float4(0.0f, 1.0f, 1.0f, 0.0f);
                r0.yz = asuint((fxo_shader_fxo_precise_2625)).yz;
                r0.yz = asuint((asuint(float4(g_alphaMulShading, g_distanceFade, asfloat((g_flipHor) ? 0xffffffffu : 0u), asfloat((g_flipVert) ? 0xffffffffu : 0u)).zzwz) != 0u ? asfloat(r0.yyzy) : v4.xxyx)).yz;
                r1.xyzw = asuint((tex2D(albedoSmlSampler, asfloat(r0.yzyy).xy).xyzw)).xyzw;
                precise float4 fxo_shader_fxo_precise_3030 = asfloat(r0.xxxx) * asfloat(r1.wwww);
                r0.x = asuint((fxo_shader_fxo_precise_3030)).x;
                o2.xyz = (asfloat(r1.xyzx)).xyz;
                precise float4 fxo_shader_fxo_precise_3185 = asfloat(r0.xxxx) * float4(g_alphaMulShading, g_distanceFade, asfloat((g_flipHor) ? 0xffffffffu : 0u), asfloat((g_flipVert) ? 0xffffffffu : 0u)).xxxx;
                r1.w = asuint((fxo_shader_fxo_precise_3185)).w;
                precise float4 fxo_shader_fxo_precise_3416 = asfloat(r0.xxxx) * float4(asfloat((g_useNormalPackDXT1) ? 0xffffffffu : 0u), asfloat((g_enableAO) ? 0xffffffffu : 0u), g_alphaMulNormal, g_alphaMulAlbedo).wwwz;
                r0.xw = asuint((fxo_shader_fxo_precise_3416)).xw;
                r1.z = asuint(((0.0f).xxxx)).z;
                o0.zw = (asfloat(r1.zzzw)).zw;
                o3.yzw = (asfloat(r1.zzzw)).yzw;
                r1.xyzw = asuint((tex2D(metallicGlossSmlSampler, asfloat(r0.yzyy).xy).xyzw)).xyzw;
                r2.xyzw = asuint((tex2D(normalSmlSampler, asfloat(r0.yzyy).xy).xyzw)).xyzw;
                r3.yz = asuint((asfloat(r1.xxyx))).yz;
                r3.x = asuint(((1.0f).xxxx)).x;
                r1.xyz = asuint((asuint(float4(asfloat((g_useNormalPackDXT1) ? 0xffffffffu : 0u), asfloat((g_enableAO) ? 0xffffffffu : 0u), g_alphaMulNormal, g_alphaMulAlbedo).yyyy) != 0u ? asfloat(r1.xyzx) : asfloat(r3.xyzx))).xyz;
                o0.xy = (asfloat(r1.zyzz)).xy;
                precise float4 fxo_shader_fxo_precise_4270 = (-asfloat(r1.xxxx)) + (1.0f).xxxx;
                r0.y = asuint((fxo_shader_fxo_precise_4270)).y;
                o3.x = (max(asfloat(r0.yyyy), (0.0f).xxxx)).x;
                precise float4 fxo_shader_fxo_precise_4437 = (-asfloat(r2.yyyy)) + (1.0f).xxxx;
                r0.y = asuint((fxo_shader_fxo_precise_4437)).y;
                r1.y = asuint((asuint(float4(g_alphaMulShading, g_distanceFade, asfloat((g_flipHor) ? 0xffffffffu : 0u), asfloat((g_flipVert) ? 0xffffffffu : 0u)).wwww) != 0u ? asfloat(r0.yyyy) : asfloat(r2.yyyy))).y;
                r1.zw = asuint((asuint(float4(asfloat((g_useNormalPackDXT1) ? 0xffffffffu : 0u), asfloat((g_enableAO) ? 0xffffffffu : 0u), g_alphaMulNormal, g_alphaMulAlbedo).xxxx) != 0u ? asfloat(r2.xxxz) : asfloat(r2.wwwx))).zw;
                precise float4 fxo_shader_fxo_precise_4978 = (-asfloat(r1.zzzz)) + (1.0f).xxxx;
                r0.y = asuint((fxo_shader_fxo_precise_4978)).y;
                r1.x = asuint((asuint(float4(g_alphaMulShading, g_distanceFade, asfloat((g_flipHor) ? 0xffffffffu : 0u), asfloat((g_flipVert) ? 0xffffffffu : 0u)).zzzz) != 0u ? asfloat(r0.yyyy) : asfloat(r1.zzzz))).x;
                precise float4 fxo_shader_fxo_precise_5300 = mad(asfloat(r1.xywx), float4(2.0f, 2.0f, 2.0f, 0.0f), float4(-1.0f, -1.0f, -1.0f, 0.0f));
                r1.xyz = asuint((fxo_shader_fxo_precise_5300)).xyz;
                r0.y = asuint((dot(asfloat(r1.xyzx).xyz, asfloat(r1.xyzx).xyz).xxxx)).y;
                r0.y = asuint((rsqrt(asfloat(r0.yyyy)))).y;
                precise float4 fxo_shader_fxo_precise_5597 = asfloat(r0.yyyy) * asfloat(r1.xyzx);
                r1.xyz = asuint((fxo_shader_fxo_precise_5597)).xyz;
                precise float4 fxo_shader_fxo_precise_5719 = asfloat(r1.yyyy) * v3.xyzx;
                r2.xyz = asuint((fxo_shader_fxo_precise_5719)).xyz;
                precise float4 fxo_shader_fxo_precise_5832 = mad(asfloat(r1.xxxx), v2.xyxz, asfloat(r2.xyxz));
                r1.xyw = asuint((fxo_shader_fxo_precise_5832)).xyw;
                r0.y = asuint((asuint(v8.xxxx) != 0u ? (1.0f).xxxx : (-1.0f).xxxx)).y;
                precise float4 fxo_shader_fxo_precise_6041 = asfloat(r0.yyyy) * v1.xyzx;
                r2.xyz = asuint((fxo_shader_fxo_precise_6041)).xyz;
                precise float4 fxo_shader_fxo_precise_6154 = mad(asfloat(r1.zzzz), asfloat(r2.xyzx), asfloat(r1.xywx));
                r1.xyz = asuint((fxo_shader_fxo_precise_6154)).xyz;
                r0.y = asuint((dot(asfloat(r1.xyzx).xyz, asfloat(r1.xyzx).xyz).xxxx)).y;
                r0.y = asuint((rsqrt(asfloat(r0.yyyy)))).y;
                precise float4 fxo_shader_fxo_precise_6423 = asfloat(r0.yyyy) * asfloat(r1.xyzx);
                r1.xyz = asuint((fxo_shader_fxo_precise_6423)).xyz;
                precise float4 fxo_shader_fxo_precise_6545 = mad(asfloat(r1.xyzx), float4(0.5f, 0.5f, 0.5f, 0.0f), float4(0.5f, 0.5f, 0.5f, 0.0f));
                o1.xyz = (fxo_shader_fxo_precise_6545).xyz;
                o1.w = (asfloat(r0.wwww)).w;
                o2.w = (asfloat(r0.xxxx)).w;
            }
        }
    }
    else if (fxo_selection3 == 1) {
        if (fxo_selection2 == 0) {

            v0.xyzw = input.sv_position0;
            v1.xyz = input.texcoord1;
            v2.xyz = input.texcoord2;
            v3.xyz = input.texcoord3;
            v4.xy = input.texcoord0;
            v5.xyzw = input.texcoord4;
            v6.xyzw = input.texcoord5;
            v7.xyzw = input.texcoord7;
            v8.x = asfloat(input8 ? 0xffffffffu : 0u);

            precise float4 fxo_shader_fxo_precise_0 = v0.xyxx * float4(g_screen.x, g_screen.y, g_screen.z, g_screen.w).zwzz;
            r0.xy = asuint((fxo_shader_fxo_precise_0)).xy;
            precise float4 fxo_shader_fxo_precise_148 = asfloat(r0.xxxy) / float4(g_DRRParams.x, g_DRRParams.y, g_DRRParams.z, g_DRRParams.w).xxxy;
            r0.zw = asuint((fxo_shader_fxo_precise_148)).zw;
            r1.xyzw = asuint((tex2Dlod(g_hierarchicalZMapSampler, float4(asfloat(r0.xyxx).xy, 0.0f, (0.0f).xxxx.x)).xyzw)).xyzw;
            precise float4 fxo_shader_fxo_precise_441 = float4(1.0f, 1.0f, 1.0f, 1.0f) / abs(asfloat(r1.xxxx));
            r0.x = asuint((fxo_shader_fxo_precise_441)).x;
            precise float4 fxo_shader_fxo_precise_572 = asfloat(r0.zzwz) + (-float4(g_TAAParams.x, g_TAAParams.y, g_TAAParams.z, g_TAAParams.w).xxyx);
            r0.yz = asuint((fxo_shader_fxo_precise_572)).yz;
            precise float4 fxo_shader_fxo_precise_748 = asfloat(r0.zzzz) * float4(g_worldReconstructionMat[1][0], g_worldReconstructionMat[1][1], g_worldReconstructionMat[1][2], g_worldReconstructionMat[1][3]).xyzw;
            r1.xyzw = asuint((fxo_shader_fxo_precise_748)).xyzw;
            precise float4 fxo_shader_fxo_precise_993 = mad(asfloat(r0.yyyy), float4(g_worldReconstructionMat[0][0], g_worldReconstructionMat[0][1], g_worldReconstructionMat[0][2], g_worldReconstructionMat[0][3]).xyzw, asfloat(r1.xyzw));
            r1.xyzw = asuint((fxo_shader_fxo_precise_993)).xyzw;
            precise float4 fxo_shader_fxo_precise_1260 = mad(asfloat(r0.xxxx), float4(g_worldReconstructionMat[2][0], g_worldReconstructionMat[2][1], g_worldReconstructionMat[2][2], g_worldReconstructionMat[2][3]).xyzw, asfloat(r1.xyzw));
            r0.xyzw = asuint((fxo_shader_fxo_precise_1260)).xyzw;
            precise float4 fxo_shader_fxo_precise_1529 = asfloat(r0.xyzw) + float4(g_worldReconstructionMat[3][0], g_worldReconstructionMat[3][1], g_worldReconstructionMat[3][2], g_worldReconstructionMat[3][3]).xyzw;
            r0.xyzw = asuint((fxo_shader_fxo_precise_1529)).xyzw;
            precise float4 fxo_shader_fxo_precise_1776 = asfloat(r0.xyzx) / asfloat(r0.wwww);
            r0.xyz = asuint((fxo_shader_fxo_precise_1776)).xyz;
            precise float4 fxo_shader_fxo_precise_1898 = (-asfloat(r0.xyzx)) + v5.xyzx;
            r0.xyz = asuint((fxo_shader_fxo_precise_1898)).xyz;
            r0.x = asuint((dot(asfloat(r0.xyzx).xyz, asfloat(r0.xyzx).xyz).xxxx)).x;
            r0.x = asuint((sqrt(asfloat(r0.xxxx)))).x;
            precise float4 fxo_shader_fxo_precise_2138 = (-float4(g_alphaMulShading, g_distanceFade, asfloat((g_flipHor) ? 0xffffffffu : 0u), asfloat((g_flipVert) ? 0xffffffffu : 0u)).yyyy) + (1.0f).xxxx;
            r0.y = asuint((fxo_shader_fxo_precise_2138)).y;
            precise float4 fxo_shader_fxo_precise_2366 = mad(asfloat(r0.yyyy), (0.1f).xxxx, (-asfloat(r0.xxxx)));
            r0.x = asuint((fxo_shader_fxo_precise_2366)).x;
            precise float4 fxo_shader_fxo_precise_2503 = saturate(asfloat(r0.xxxx) * (100.0f).xxxx);
            r0.x = asuint((fxo_shader_fxo_precise_2503)).x;
            precise float4 fxo_shader_fxo_precise_2625 = (-v4.xxyx) + float4(0.0f, 1.0f, 1.0f, 0.0f);
            r0.yz = asuint((fxo_shader_fxo_precise_2625)).yz;
            r0.yz = asuint((asuint(float4(g_alphaMulShading, g_distanceFade, asfloat((g_flipHor) ? 0xffffffffu : 0u), asfloat((g_flipVert) ? 0xffffffffu : 0u)).zzwz) != 0u ? asfloat(r0.yyzy) : v4.xxyx)).yz;
            r1.xyzw = asuint((tex2D(albedoSmlSampler, asfloat(r0.yzyy).xy).xyzw)).xyzw;
            precise float4 fxo_shader_fxo_precise_3030 = asfloat(r0.xxxx) * asfloat(r1.wwww);
            r0.x = asuint((fxo_shader_fxo_precise_3030)).x;
            o2.xyz = (asfloat(r1.xyzx)).xyz;
            precise float4 fxo_shader_fxo_precise_3185 = asfloat(r0.xxxx) * float4(g_alphaMulShading, g_distanceFade, asfloat((g_flipHor) ? 0xffffffffu : 0u), asfloat((g_flipVert) ? 0xffffffffu : 0u)).xxxx;
            r1.w = asuint((fxo_shader_fxo_precise_3185)).w;
            precise float4 fxo_shader_fxo_precise_3416 = asfloat(r0.xxxx) * float4(asfloat((g_useNormalPackDXT1) ? 0xffffffffu : 0u), asfloat((g_enableAO) ? 0xffffffffu : 0u), g_alphaMulNormal, g_alphaMulAlbedo).wwwz;
            r0.xw = asuint((fxo_shader_fxo_precise_3416)).xw;
            r1.z = asuint(((0.0f).xxxx)).z;
            o0.zw = (asfloat(r1.zzzw)).zw;
            o3.yzw = (asfloat(r1.zzzw)).yzw;
            r1.xyzw = asuint((tex2D(metallicGlossSmlSampler, asfloat(r0.yzyy).xy).xyzw)).xyzw;
            r2.xyzw = asuint((tex2D(normalSmlSampler, asfloat(r0.yzyy).xy).xyzw)).xyzw;
            r3.yz = asuint((asfloat(r1.xxyx))).yz;
            r3.x = asuint(((1.0f).xxxx)).x;
            r1.xyz = asuint((asuint(float4(asfloat((g_useNormalPackDXT1) ? 0xffffffffu : 0u), asfloat((g_enableAO) ? 0xffffffffu : 0u), g_alphaMulNormal, g_alphaMulAlbedo).yyyy) != 0u ? asfloat(r1.xyzx) : asfloat(r3.xyzx))).xyz;
            o0.xy = (asfloat(r1.zyzz)).xy;
            r0.y = asuint((min(asfloat(r1.xxxx), v7.wwww))).y;
            precise float4 fxo_shader_fxo_precise_4325 = (-asfloat(r0.yyyy)) + (1.0f).xxxx;
            r0.y = asuint((fxo_shader_fxo_precise_4325)).y;
            o3.x = (max(asfloat(r0.yyyy), (0.0f).xxxx)).x;
            precise float4 fxo_shader_fxo_precise_4492 = (-asfloat(r2.yyyy)) + (1.0f).xxxx;
            r0.y = asuint((fxo_shader_fxo_precise_4492)).y;
            r1.y = asuint((asuint(float4(g_alphaMulShading, g_distanceFade, asfloat((g_flipHor) ? 0xffffffffu : 0u), asfloat((g_flipVert) ? 0xffffffffu : 0u)).wwww) != 0u ? asfloat(r0.yyyy) : asfloat(r2.yyyy))).y;
            r1.zw = asuint((asuint(float4(asfloat((g_useNormalPackDXT1) ? 0xffffffffu : 0u), asfloat((g_enableAO) ? 0xffffffffu : 0u), g_alphaMulNormal, g_alphaMulAlbedo).xxxx) != 0u ? asfloat(r2.xxxz) : asfloat(r2.wwwx))).zw;
            precise float4 fxo_shader_fxo_precise_5033 = (-asfloat(r1.zzzz)) + (1.0f).xxxx;
            r0.y = asuint((fxo_shader_fxo_precise_5033)).y;
            r1.x = asuint((asuint(float4(g_alphaMulShading, g_distanceFade, asfloat((g_flipHor) ? 0xffffffffu : 0u), asfloat((g_flipVert) ? 0xffffffffu : 0u)).zzzz) != 0u ? asfloat(r0.yyyy) : asfloat(r1.zzzz))).x;
            precise float4 fxo_shader_fxo_precise_5355 = mad(asfloat(r1.xywx), float4(2.0f, 2.0f, 2.0f, 0.0f), float4(-1.0f, -1.0f, -1.0f, 0.0f));
            r1.xyz = asuint((fxo_shader_fxo_precise_5355)).xyz;
            r0.y = asuint((dot(asfloat(r1.xyzx).xyz, asfloat(r1.xyzx).xyz).xxxx)).y;
            r0.y = asuint((rsqrt(asfloat(r0.yyyy)))).y;
            precise float4 fxo_shader_fxo_precise_5652 = asfloat(r0.yyyy) * asfloat(r1.xyzx);
            r1.xyz = asuint((fxo_shader_fxo_precise_5652)).xyz;
            precise float4 fxo_shader_fxo_precise_5774 = asfloat(r1.yyyy) * v3.xyzx;
            r2.xyz = asuint((fxo_shader_fxo_precise_5774)).xyz;
            precise float4 fxo_shader_fxo_precise_5887 = mad(asfloat(r1.xxxx), v2.xyxz, asfloat(r2.xyxz));
            r1.xyw = asuint((fxo_shader_fxo_precise_5887)).xyw;
            r0.y = asuint((asuint(v8.xxxx) != 0u ? (1.0f).xxxx : (-1.0f).xxxx)).y;
            precise float4 fxo_shader_fxo_precise_6096 = asfloat(r0.yyyy) * v1.xyzx;
            r2.xyz = asuint((fxo_shader_fxo_precise_6096)).xyz;
            precise float4 fxo_shader_fxo_precise_6209 = mad(asfloat(r1.zzzz), asfloat(r2.xyzx), asfloat(r1.xywx));
            r1.xyz = asuint((fxo_shader_fxo_precise_6209)).xyz;
            r0.y = asuint((dot(asfloat(r1.xyzx).xyz, asfloat(r1.xyzx).xyz).xxxx)).y;
            r0.y = asuint((rsqrt(asfloat(r0.yyyy)))).y;
            precise float4 fxo_shader_fxo_precise_6478 = asfloat(r0.yyyy) * asfloat(r1.xyzx);
            r1.xyz = asuint((fxo_shader_fxo_precise_6478)).xyz;
            precise float4 fxo_shader_fxo_precise_6600 = mad(asfloat(r1.xyzx), float4(0.5f, 0.5f, 0.5f, 0.0f), float4(0.5f, 0.5f, 0.5f, 0.0f));
            o1.xyz = (fxo_shader_fxo_precise_6600).xyz;
            o1.w = (asfloat(r0.wwww)).w;
            o2.w = (asfloat(r0.xxxx)).w;
        }
        else {
            if (fxo_selection1 == 0 || fxo_selection1 == 1 || fxo_selection1 == 2) {
                o0.xy = (asfloat(r2.zyzz)).xy;
                r1.y = asuint((min(asfloat(r2.xxxx), v7.wwww))).y;
                precise float4 fxo_shader_fxo_precise_4485 = (-asfloat(r1.yyyy)) + (1.0f).xxxx;
                r1.y = asuint((fxo_shader_fxo_precise_4485)).y;
                o3.x = (max(asfloat(r0.wwww), asfloat(r1.yyyy))).x;
                precise float4 fxo_shader_fxo_precise_4657 = mad(asfloat(r0.xyzx), float4(2.0f, 2.0f, 2.0f, 0.0f), float4(-1.0f, -1.0f, -1.0f, 0.0f));
                r0.xyz = asuint((fxo_shader_fxo_precise_4657)).xyz;
                r0.w = asuint((dot(asfloat(r0.xyzx).xyz, asfloat(r0.xyzx).xyz).xxxx)).w;
                r0.w = asuint((rsqrt(asfloat(r0.wwww)))).w;
                precise float4 fxo_shader_fxo_precise_4954 = asfloat(r0.wwww) * asfloat(r0.xyzx);
                r0.xyz = asuint((fxo_shader_fxo_precise_4954)).xyz;
                precise float4 fxo_shader_fxo_precise_5076 = (-asfloat(r3.yyyy)) + (1.0f).xxxx;
                r0.w = asuint((fxo_shader_fxo_precise_5076)).w;
                r2.y = asuint((asuint(float4(g_alphaMulShading, g_distanceFade, asfloat((g_flipHor) ? 0xffffffffu : 0u), asfloat((g_flipVert) ? 0xffffffffu : 0u)).wwww) != 0u ? asfloat(r0.wwww) : asfloat(r3.yyyy))).y;
                r2.zw = asuint((asuint(float4(asfloat((g_useNormalPackDXT1) ? 0xffffffffu : 0u), asfloat((g_enableAO) ? 0xffffffffu : 0u), g_alphaMulNormal, g_alphaMulAlbedo).xxxx) != 0u ? asfloat(r3.xxxz) : asfloat(r3.wwwx))).zw;
                precise float4 fxo_shader_fxo_precise_5617 = (-asfloat(r2.zzzz)) + (1.0f).xxxx;
                r0.w = asuint((fxo_shader_fxo_precise_5617)).w;
                r2.x = asuint((asuint(float4(g_alphaMulShading, g_distanceFade, asfloat((g_flipHor) ? 0xffffffffu : 0u), asfloat((g_flipVert) ? 0xffffffffu : 0u)).zzzz) != 0u ? asfloat(r0.wwww) : asfloat(r2.zzzz))).x;
                precise float4 fxo_shader_fxo_precise_5939 = mad(asfloat(r2.xywx), float4(2.0f, 2.0f, 2.0f, 0.0f), float4(-1.0f, -1.0f, -1.0f, 0.0f));
                r2.xyz = asuint((fxo_shader_fxo_precise_5939)).xyz;
                r0.w = asuint((dot(asfloat(r2.xyzx).xyz, asfloat(r2.xyzx).xyz).xxxx)).w;
                r0.w = asuint((rsqrt(asfloat(r0.wwww)))).w;
                precise float4 fxo_shader_fxo_precise_6236 = asfloat(r0.wwww) * asfloat(r2.xyzx);
                r2.xyz = asuint((fxo_shader_fxo_precise_6236)).xyz;
                precise float4 fxo_shader_fxo_precise_6358 = asfloat(r2.yyyy) * v3.xyzx;
                r3.xyz = asuint((fxo_shader_fxo_precise_6358)).xyz;
                precise float4 fxo_shader_fxo_precise_6471 = mad(asfloat(r2.xxxx), v2.xyxz, asfloat(r3.xyxz));
                r2.xyw = asuint((fxo_shader_fxo_precise_6471)).xyw;
                precise float4 fxo_shader_fxo_precise_6606 = mad(asfloat(r2.zzzz), asfloat(r0.xyzx), asfloat(r2.xywx));
                r0.xyz = asuint((fxo_shader_fxo_precise_6606)).xyz;
                r0.w = asuint((dot(asfloat(r0.xyzx).xyz, asfloat(r0.xyzx).xyz).xxxx)).w;
                r0.w = asuint((rsqrt(asfloat(r0.wwww)))).w;
                precise float4 fxo_shader_fxo_precise_6875 = asfloat(r0.wwww) * asfloat(r0.xyzx);
                r0.xyz = asuint((fxo_shader_fxo_precise_6875)).xyz;
                precise float4 fxo_shader_fxo_precise_6997 = mad(asfloat(r0.xyzx), float4(0.5f, 0.5f, 0.5f, 0.0f), float4(0.5f, 0.5f, 0.5f, 0.0f));
                o1.xyz = (fxo_shader_fxo_precise_6997).xyz;
                o1.w = (asfloat(r1.wwww)).w;
                o2.w = (asfloat(r1.xxxx)).w;
            }
            else {

                v0.xyzw = input.sv_position0;
                v1.xyz = input.texcoord1;
                v2.xyz = input.texcoord2;
                v3.xyz = input.texcoord3;
                v4.xy = input.texcoord0;
                v5.xyzw = input.texcoord4;
                v6.xyzw = input.texcoord5;
                v7.xyzw = input.texcoord7;
                v8.x = asfloat(input8 ? 0xffffffffu : 0u);

                precise float4 fxo_shader_fxo_precise_0 = v0.xyxx * float4(g_screen.x, g_screen.y, g_screen.z, g_screen.w).zwzz;
                r0.xy = asuint((fxo_shader_fxo_precise_0)).xy;
                precise float4 fxo_shader_fxo_precise_148 = asfloat(r0.xxxy) / float4(g_DRRParams.x, g_DRRParams.y, g_DRRParams.z, g_DRRParams.w).xxxy;
                r0.zw = asuint((fxo_shader_fxo_precise_148)).zw;
                r1.xyzw = asuint((tex2Dlod(g_hierarchicalZMapSampler, float4(asfloat(r0.xyxx).xy, 0.0f, (0.0f).xxxx.x)).xyzw)).xyzw;
                precise float4 fxo_shader_fxo_precise_441 = float4(1.0f, 1.0f, 1.0f, 1.0f) / abs(asfloat(r1.xxxx));
                r0.x = asuint((fxo_shader_fxo_precise_441)).x;
                precise float4 fxo_shader_fxo_precise_572 = asfloat(r0.zzwz) + (-float4(g_TAAParams.x, g_TAAParams.y, g_TAAParams.z, g_TAAParams.w).xxyx);
                r0.yz = asuint((fxo_shader_fxo_precise_572)).yz;
                precise float4 fxo_shader_fxo_precise_748 = asfloat(r0.zzzz) * float4(g_worldReconstructionMat[1][0], g_worldReconstructionMat[1][1], g_worldReconstructionMat[1][2], g_worldReconstructionMat[1][3]).xyzw;
                r1.xyzw = asuint((fxo_shader_fxo_precise_748)).xyzw;
                precise float4 fxo_shader_fxo_precise_993 = mad(asfloat(r0.yyyy), float4(g_worldReconstructionMat[0][0], g_worldReconstructionMat[0][1], g_worldReconstructionMat[0][2], g_worldReconstructionMat[0][3]).xyzw, asfloat(r1.xyzw));
                r1.xyzw = asuint((fxo_shader_fxo_precise_993)).xyzw;
                precise float4 fxo_shader_fxo_precise_1260 = mad(asfloat(r0.xxxx), float4(g_worldReconstructionMat[2][0], g_worldReconstructionMat[2][1], g_worldReconstructionMat[2][2], g_worldReconstructionMat[2][3]).xyzw, asfloat(r1.xyzw));
                r0.xyzw = asuint((fxo_shader_fxo_precise_1260)).xyzw;
                precise float4 fxo_shader_fxo_precise_1529 = asfloat(r0.xyzw) + float4(g_worldReconstructionMat[3][0], g_worldReconstructionMat[3][1], g_worldReconstructionMat[3][2], g_worldReconstructionMat[3][3]).xyzw;
                r0.xyzw = asuint((fxo_shader_fxo_precise_1529)).xyzw;
                precise float4 fxo_shader_fxo_precise_1776 = asfloat(r0.xyzx) / asfloat(r0.wwww);
                r0.xyz = asuint((fxo_shader_fxo_precise_1776)).xyz;
                precise float4 fxo_shader_fxo_precise_1898 = (-asfloat(r0.xyzx)) + v5.xyzx;
                r0.xyz = asuint((fxo_shader_fxo_precise_1898)).xyz;
                r0.x = asuint((dot(asfloat(r0.xyzx).xyz, asfloat(r0.xyzx).xyz).xxxx)).x;
                r0.x = asuint((sqrt(asfloat(r0.xxxx)))).x;
                precise float4 fxo_shader_fxo_precise_2138 = (-float4(g_alphaMulShading, g_distanceFade, asfloat((g_flipHor) ? 0xffffffffu : 0u), asfloat((g_flipVert) ? 0xffffffffu : 0u)).yyyy) + (1.0f).xxxx;
                r0.y = asuint((fxo_shader_fxo_precise_2138)).y;
                precise float4 fxo_shader_fxo_precise_2366 = mad(asfloat(r0.yyyy), (0.1f).xxxx, (-asfloat(r0.xxxx)));
                r0.x = asuint((fxo_shader_fxo_precise_2366)).x;
                precise float4 fxo_shader_fxo_precise_2503 = saturate(asfloat(r0.xxxx) * (100.0f).xxxx);
                r0.x = asuint((fxo_shader_fxo_precise_2503)).x;
                precise float4 fxo_shader_fxo_precise_2625 = (-v4.xxyx) + float4(0.0f, 1.0f, 1.0f, 0.0f);
                r0.yz = asuint((fxo_shader_fxo_precise_2625)).yz;
                r0.yz = asuint((asuint(float4(g_alphaMulShading, g_distanceFade, asfloat((g_flipHor) ? 0xffffffffu : 0u), asfloat((g_flipVert) ? 0xffffffffu : 0u)).zzwz) != 0u ? asfloat(r0.yyzy) : v4.xxyx)).yz;
                r1.xyzw = asuint((tex2D(albedoSmlSampler, asfloat(r0.yzyy).xy).xyzw)).xyzw;
                precise float4 fxo_shader_fxo_precise_3030 = asfloat(r0.xxxx) * asfloat(r1.wwww);
                r0.x = asuint((fxo_shader_fxo_precise_3030)).x;
                o2.xyz = (asfloat(r1.xyzx)).xyz;
                precise float4 fxo_shader_fxo_precise_3185 = asfloat(r0.xxxx) * float4(g_alphaMulShading, g_distanceFade, asfloat((g_flipHor) ? 0xffffffffu : 0u), asfloat((g_flipVert) ? 0xffffffffu : 0u)).xxxx;
                r1.w = asuint((fxo_shader_fxo_precise_3185)).w;
                precise float4 fxo_shader_fxo_precise_3416 = asfloat(r0.xxxx) * float4(asfloat((g_useNormalPackDXT1) ? 0xffffffffu : 0u), asfloat((g_enableAO) ? 0xffffffffu : 0u), g_alphaMulNormal, g_alphaMulAlbedo).wwwz;
                r0.xw = asuint((fxo_shader_fxo_precise_3416)).xw;
                r1.z = asuint(((0.0f).xxxx)).z;
                o0.zw = (asfloat(r1.zzzw)).zw;
                o3.yzw = (asfloat(r1.zzzw)).yzw;
                r1.xyzw = asuint((tex2D(metallicGlossSmlSampler, asfloat(r0.yzyy).xy).xyzw)).xyzw;
                r2.xyzw = asuint((tex2D(normalSmlSampler, asfloat(r0.yzyy).xy).xyzw)).xyzw;
                r3.yz = asuint((asfloat(r1.xxyx))).yz;
                r3.x = asuint(((1.0f).xxxx)).x;
                r1.xyz = asuint((asuint(float4(asfloat((g_useNormalPackDXT1) ? 0xffffffffu : 0u), asfloat((g_enableAO) ? 0xffffffffu : 0u), g_alphaMulNormal, g_alphaMulAlbedo).yyyy) != 0u ? asfloat(r1.xyzx) : asfloat(r3.xyzx))).xyz;
                o0.xy = (asfloat(r1.zyzz)).xy;
                r0.y = asuint((min(asfloat(r1.xxxx), v7.wwww))).y;
                precise float4 fxo_shader_fxo_precise_4325 = (-asfloat(r0.yyyy)) + (1.0f).xxxx;
                r0.y = asuint((fxo_shader_fxo_precise_4325)).y;
                o3.x = (max(asfloat(r0.yyyy), (0.0f).xxxx)).x;
                precise float4 fxo_shader_fxo_precise_4492 = (-asfloat(r2.yyyy)) + (1.0f).xxxx;
                r0.y = asuint((fxo_shader_fxo_precise_4492)).y;
                r1.y = asuint((asuint(float4(g_alphaMulShading, g_distanceFade, asfloat((g_flipHor) ? 0xffffffffu : 0u), asfloat((g_flipVert) ? 0xffffffffu : 0u)).wwww) != 0u ? asfloat(r0.yyyy) : asfloat(r2.yyyy))).y;
                r1.zw = asuint((asuint(float4(asfloat((g_useNormalPackDXT1) ? 0xffffffffu : 0u), asfloat((g_enableAO) ? 0xffffffffu : 0u), g_alphaMulNormal, g_alphaMulAlbedo).xxxx) != 0u ? asfloat(r2.xxxz) : asfloat(r2.wwwx))).zw;
                precise float4 fxo_shader_fxo_precise_5033 = (-asfloat(r1.zzzz)) + (1.0f).xxxx;
                r0.y = asuint((fxo_shader_fxo_precise_5033)).y;
                r1.x = asuint((asuint(float4(g_alphaMulShading, g_distanceFade, asfloat((g_flipHor) ? 0xffffffffu : 0u), asfloat((g_flipVert) ? 0xffffffffu : 0u)).zzzz) != 0u ? asfloat(r0.yyyy) : asfloat(r1.zzzz))).x;
                precise float4 fxo_shader_fxo_precise_5355 = mad(asfloat(r1.xywx), float4(2.0f, 2.0f, 2.0f, 0.0f), float4(-1.0f, -1.0f, -1.0f, 0.0f));
                r1.xyz = asuint((fxo_shader_fxo_precise_5355)).xyz;
                r0.y = asuint((dot(asfloat(r1.xyzx).xyz, asfloat(r1.xyzx).xyz).xxxx)).y;
                r0.y = asuint((rsqrt(asfloat(r0.yyyy)))).y;
                precise float4 fxo_shader_fxo_precise_5652 = asfloat(r0.yyyy) * asfloat(r1.xyzx);
                r1.xyz = asuint((fxo_shader_fxo_precise_5652)).xyz;
                precise float4 fxo_shader_fxo_precise_5774 = asfloat(r1.yyyy) * v3.xyzx;
                r2.xyz = asuint((fxo_shader_fxo_precise_5774)).xyz;
                precise float4 fxo_shader_fxo_precise_5887 = mad(asfloat(r1.xxxx), v2.xyxz, asfloat(r2.xyxz));
                r1.xyw = asuint((fxo_shader_fxo_precise_5887)).xyw;
                r0.y = asuint((asuint(v8.xxxx) != 0u ? (1.0f).xxxx : (-1.0f).xxxx)).y;
                precise float4 fxo_shader_fxo_precise_6096 = asfloat(r0.yyyy) * v1.xyzx;
                r2.xyz = asuint((fxo_shader_fxo_precise_6096)).xyz;
                precise float4 fxo_shader_fxo_precise_6209 = mad(asfloat(r1.zzzz), asfloat(r2.xyzx), asfloat(r1.xywx));
                r1.xyz = asuint((fxo_shader_fxo_precise_6209)).xyz;
                r0.y = asuint((dot(asfloat(r1.xyzx).xyz, asfloat(r1.xyzx).xyz).xxxx)).y;
                r0.y = asuint((rsqrt(asfloat(r0.yyyy)))).y;
                precise float4 fxo_shader_fxo_precise_6478 = asfloat(r0.yyyy) * asfloat(r1.xyzx);
                r1.xyz = asuint((fxo_shader_fxo_precise_6478)).xyz;
                precise float4 fxo_shader_fxo_precise_6600 = mad(asfloat(r1.xyzx), float4(0.5f, 0.5f, 0.5f, 0.0f), float4(0.5f, 0.5f, 0.5f, 0.0f));
                o1.xyz = (fxo_shader_fxo_precise_6600).xyz;
                o1.w = (asfloat(r0.wwww)).w;
                o2.w = (asfloat(r0.xxxx)).w;
            }
        }
    }
    else if (fxo_selection3 == 2) {
        if (fxo_selection2 == 0) {

            v0.xyzw = input.sv_position0;
            v1.xyz = input.texcoord1;
            v2.xyz = input.texcoord2;
            v3.xyz = input.texcoord3;
            v4.xy = input.texcoord0;
            v5.xyzw = input.texcoord4;
            v6.xyzw = input.texcoord5;
            v7.xyzw = input.texcoord7;
            v8.x = asfloat(input8 ? 0xffffffffu : 0u);

            precise float4 fxo_shader_fxo_precise_0 = v0.xyxx * float4(g_screen.x, g_screen.y, g_screen.z, g_screen.w).zwzz;
            r0.xy = asuint((fxo_shader_fxo_precise_0)).xy;
            precise float4 fxo_shader_fxo_precise_148 = asfloat(r0.xxxy) / float4(g_DRRParams.x, g_DRRParams.y, g_DRRParams.z, g_DRRParams.w).xxxy;
            r0.zw = asuint((fxo_shader_fxo_precise_148)).zw;
            r1.xyzw = asuint((tex2Dlod(g_hierarchicalZMapSampler, float4(asfloat(r0.xyxx).xy, 0.0f, (0.0f).xxxx.x)).xyzw)).xyzw;
            precise float4 fxo_shader_fxo_precise_441 = float4(1.0f, 1.0f, 1.0f, 1.0f) / abs(asfloat(r1.xxxx));
            r0.x = asuint((fxo_shader_fxo_precise_441)).x;
            precise float4 fxo_shader_fxo_precise_572 = asfloat(r0.zzwz) + (-float4(g_TAAParams.x, g_TAAParams.y, g_TAAParams.z, g_TAAParams.w).xxyx);
            r0.yz = asuint((fxo_shader_fxo_precise_572)).yz;
            precise float4 fxo_shader_fxo_precise_748 = asfloat(r0.zzzz) * float4(g_worldReconstructionMat[1][0], g_worldReconstructionMat[1][1], g_worldReconstructionMat[1][2], g_worldReconstructionMat[1][3]).xyzw;
            r1.xyzw = asuint((fxo_shader_fxo_precise_748)).xyzw;
            precise float4 fxo_shader_fxo_precise_993 = mad(asfloat(r0.yyyy), float4(g_worldReconstructionMat[0][0], g_worldReconstructionMat[0][1], g_worldReconstructionMat[0][2], g_worldReconstructionMat[0][3]).xyzw, asfloat(r1.xyzw));
            r1.xyzw = asuint((fxo_shader_fxo_precise_993)).xyzw;
            precise float4 fxo_shader_fxo_precise_1260 = mad(asfloat(r0.xxxx), float4(g_worldReconstructionMat[2][0], g_worldReconstructionMat[2][1], g_worldReconstructionMat[2][2], g_worldReconstructionMat[2][3]).xyzw, asfloat(r1.xyzw));
            r0.xyzw = asuint((fxo_shader_fxo_precise_1260)).xyzw;
            precise float4 fxo_shader_fxo_precise_1529 = asfloat(r0.xyzw) + float4(g_worldReconstructionMat[3][0], g_worldReconstructionMat[3][1], g_worldReconstructionMat[3][2], g_worldReconstructionMat[3][3]).xyzw;
            r0.xyzw = asuint((fxo_shader_fxo_precise_1529)).xyzw;
            precise float4 fxo_shader_fxo_precise_1776 = asfloat(r0.xyzx) / asfloat(r0.wwww);
            r0.xyz = asuint((fxo_shader_fxo_precise_1776)).xyz;
            precise float4 fxo_shader_fxo_precise_1898 = (-asfloat(r0.xyzx)) + v5.xyzx;
            r0.xyz = asuint((fxo_shader_fxo_precise_1898)).xyz;
            r0.x = asuint((dot(asfloat(r0.xyzx).xyz, asfloat(r0.xyzx).xyz).xxxx)).x;
            r0.x = asuint((sqrt(asfloat(r0.xxxx)))).x;
            precise float4 fxo_shader_fxo_precise_2138 = (-float4(g_alphaMulShading, g_distanceFade, asfloat((g_flipHor) ? 0xffffffffu : 0u), asfloat((g_flipVert) ? 0xffffffffu : 0u)).yyyy) + (1.0f).xxxx;
            r0.y = asuint((fxo_shader_fxo_precise_2138)).y;
            precise float4 fxo_shader_fxo_precise_2366 = mad(asfloat(r0.yyyy), (0.1f).xxxx, (-asfloat(r0.xxxx)));
            r0.x = asuint((fxo_shader_fxo_precise_2366)).x;
            precise float4 fxo_shader_fxo_precise_2503 = saturate(asfloat(r0.xxxx) * (100.0f).xxxx);
            r0.x = asuint((fxo_shader_fxo_precise_2503)).x;
            precise float4 fxo_shader_fxo_precise_2625 = (-v4.xxyx) + float4(0.0f, 1.0f, 1.0f, 0.0f);
            r0.yz = asuint((fxo_shader_fxo_precise_2625)).yz;
            r0.yz = asuint((asuint(float4(g_alphaMulShading, g_distanceFade, asfloat((g_flipHor) ? 0xffffffffu : 0u), asfloat((g_flipVert) ? 0xffffffffu : 0u)).zzwz) != 0u ? asfloat(r0.yyzy) : v4.xxyx)).yz;
            r1.xyzw = asuint((tex2D(albedoSmlSampler, asfloat(r0.yzyy).xy).xyzw)).xyzw;
            precise float4 fxo_shader_fxo_precise_3030 = asfloat(r0.xxxx) * asfloat(r1.wwww);
            r0.x = asuint((fxo_shader_fxo_precise_3030)).x;
            o2.xyz = (asfloat(r1.xyzx)).xyz;
            precise float4 fxo_shader_fxo_precise_3185 = (-v7.xxxx) + (1.0f).xxxx;
            r0.w = asuint((fxo_shader_fxo_precise_3185)).w;
            precise float4 fxo_shader_fxo_precise_3292 = asfloat(r0.wwww) * asfloat(r0.xxxx);
            r0.x = asuint((fxo_shader_fxo_precise_3292)).x;
            precise float4 fxo_shader_fxo_precise_3410 = asfloat(r0.xxxx) * float4(g_alphaMulShading, g_distanceFade, asfloat((g_flipHor) ? 0xffffffffu : 0u), asfloat((g_flipVert) ? 0xffffffffu : 0u)).xxxx;
            r1.w = asuint((fxo_shader_fxo_precise_3410)).w;
            precise float4 fxo_shader_fxo_precise_3641 = asfloat(r0.xxxx) * float4(asfloat((g_useNormalPackDXT1) ? 0xffffffffu : 0u), asfloat((g_enableAO) ? 0xffffffffu : 0u), g_alphaMulNormal, g_alphaMulAlbedo).wwwz;
            r0.xw = asuint((fxo_shader_fxo_precise_3641)).xw;
            r1.z = asuint(((0.0f).xxxx)).z;
            o0.zw = (asfloat(r1.zzzw)).zw;
            o3.yzw = (asfloat(r1.zzzw)).yzw;
            r1.xyzw = asuint((tex2D(metallicGlossSmlSampler, asfloat(r0.yzyy).xy).xyzw)).xyzw;
            r2.xyzw = asuint((tex2D(normalSmlSampler, asfloat(r0.yzyy).xy).xyzw)).xyzw;
            r3.yz = asuint((asfloat(r1.xxyx))).yz;
            r3.x = asuint(((1.0f).xxxx)).x;
            r1.xyz = asuint((asuint(float4(asfloat((g_useNormalPackDXT1) ? 0xffffffffu : 0u), asfloat((g_enableAO) ? 0xffffffffu : 0u), g_alphaMulNormal, g_alphaMulAlbedo).yyyy) != 0u ? asfloat(r1.xyzx) : asfloat(r3.xyzx))).xyz;
            o0.xy = (asfloat(r1.zyzz)).xy;
            precise float4 fxo_shader_fxo_precise_4495 = (-asfloat(r1.xxxx)) + (1.0f).xxxx;
            r0.y = asuint((fxo_shader_fxo_precise_4495)).y;
            o3.x = (max(asfloat(r0.yyyy), (0.0f).xxxx)).x;
            precise float4 fxo_shader_fxo_precise_4662 = (-asfloat(r2.yyyy)) + (1.0f).xxxx;
            r0.y = asuint((fxo_shader_fxo_precise_4662)).y;
            r1.y = asuint((asuint(float4(g_alphaMulShading, g_distanceFade, asfloat((g_flipHor) ? 0xffffffffu : 0u), asfloat((g_flipVert) ? 0xffffffffu : 0u)).wwww) != 0u ? asfloat(r0.yyyy) : asfloat(r2.yyyy))).y;
            r1.zw = asuint((asuint(float4(asfloat((g_useNormalPackDXT1) ? 0xffffffffu : 0u), asfloat((g_enableAO) ? 0xffffffffu : 0u), g_alphaMulNormal, g_alphaMulAlbedo).xxxx) != 0u ? asfloat(r2.xxxz) : asfloat(r2.wwwx))).zw;
            precise float4 fxo_shader_fxo_precise_5203 = (-asfloat(r1.zzzz)) + (1.0f).xxxx;
            r0.y = asuint((fxo_shader_fxo_precise_5203)).y;
            r1.x = asuint((asuint(float4(g_alphaMulShading, g_distanceFade, asfloat((g_flipHor) ? 0xffffffffu : 0u), asfloat((g_flipVert) ? 0xffffffffu : 0u)).zzzz) != 0u ? asfloat(r0.yyyy) : asfloat(r1.zzzz))).x;
            precise float4 fxo_shader_fxo_precise_5525 = mad(asfloat(r1.xywx), float4(2.0f, 2.0f, 2.0f, 0.0f), float4(-1.0f, -1.0f, -1.0f, 0.0f));
            r1.xyz = asuint((fxo_shader_fxo_precise_5525)).xyz;
            r0.y = asuint((dot(asfloat(r1.xyzx).xyz, asfloat(r1.xyzx).xyz).xxxx)).y;
            r0.y = asuint((rsqrt(asfloat(r0.yyyy)))).y;
            precise float4 fxo_shader_fxo_precise_5822 = asfloat(r0.yyyy) * asfloat(r1.xyzx);
            r1.xyz = asuint((fxo_shader_fxo_precise_5822)).xyz;
            precise float4 fxo_shader_fxo_precise_5944 = asfloat(r1.yyyy) * v3.xyzx;
            r2.xyz = asuint((fxo_shader_fxo_precise_5944)).xyz;
            precise float4 fxo_shader_fxo_precise_6057 = mad(asfloat(r1.xxxx), v2.xyxz, asfloat(r2.xyxz));
            r1.xyw = asuint((fxo_shader_fxo_precise_6057)).xyw;
            r0.y = asuint((asuint(v8.xxxx) != 0u ? (1.0f).xxxx : (-1.0f).xxxx)).y;
            precise float4 fxo_shader_fxo_precise_6266 = asfloat(r0.yyyy) * v1.xyzx;
            r2.xyz = asuint((fxo_shader_fxo_precise_6266)).xyz;
            precise float4 fxo_shader_fxo_precise_6379 = mad(asfloat(r1.zzzz), asfloat(r2.xyzx), asfloat(r1.xywx));
            r1.xyz = asuint((fxo_shader_fxo_precise_6379)).xyz;
            r0.y = asuint((dot(asfloat(r1.xyzx).xyz, asfloat(r1.xyzx).xyz).xxxx)).y;
            r0.y = asuint((rsqrt(asfloat(r0.yyyy)))).y;
            precise float4 fxo_shader_fxo_precise_6648 = asfloat(r0.yyyy) * asfloat(r1.xyzx);
            r1.xyz = asuint((fxo_shader_fxo_precise_6648)).xyz;
            precise float4 fxo_shader_fxo_precise_6770 = mad(asfloat(r1.xyzx), float4(0.5f, 0.5f, 0.5f, 0.0f), float4(0.5f, 0.5f, 0.5f, 0.0f));
            o1.xyz = (fxo_shader_fxo_precise_6770).xyz;
            o1.w = (asfloat(r0.wwww)).w;
            o2.w = (asfloat(r0.xxxx)).w;
        }
        else {
            if (fxo_selection1 == 0 || fxo_selection1 == 1 || fxo_selection1 == 2) {
                o0.xy = (asfloat(r2.zyzz)).xy;
                precise float4 fxo_shader_fxo_precise_4655 = (-asfloat(r2.xxxx)) + (1.0f).xxxx;
                r1.y = asuint((fxo_shader_fxo_precise_4655)).y;
                o3.x = (max(asfloat(r0.wwww), asfloat(r1.yyyy))).x;
                precise float4 fxo_shader_fxo_precise_4827 = mad(asfloat(r0.xyzx), float4(2.0f, 2.0f, 2.0f, 0.0f), float4(-1.0f, -1.0f, -1.0f, 0.0f));
                r0.xyz = asuint((fxo_shader_fxo_precise_4827)).xyz;
                r0.w = asuint((dot(asfloat(r0.xyzx).xyz, asfloat(r0.xyzx).xyz).xxxx)).w;
                r0.w = asuint((rsqrt(asfloat(r0.wwww)))).w;
                precise float4 fxo_shader_fxo_precise_5124 = asfloat(r0.wwww) * asfloat(r0.xyzx);
                r0.xyz = asuint((fxo_shader_fxo_precise_5124)).xyz;
                precise float4 fxo_shader_fxo_precise_5246 = (-asfloat(r3.yyyy)) + (1.0f).xxxx;
                r0.w = asuint((fxo_shader_fxo_precise_5246)).w;
                r2.y = asuint((asuint(float4(g_alphaMulShading, g_distanceFade, asfloat((g_flipHor) ? 0xffffffffu : 0u), asfloat((g_flipVert) ? 0xffffffffu : 0u)).wwww) != 0u ? asfloat(r0.wwww) : asfloat(r3.yyyy))).y;
                r2.zw = asuint((asuint(float4(asfloat((g_useNormalPackDXT1) ? 0xffffffffu : 0u), asfloat((g_enableAO) ? 0xffffffffu : 0u), g_alphaMulNormal, g_alphaMulAlbedo).xxxx) != 0u ? asfloat(r3.xxxz) : asfloat(r3.wwwx))).zw;
                precise float4 fxo_shader_fxo_precise_5787 = (-asfloat(r2.zzzz)) + (1.0f).xxxx;
                r0.w = asuint((fxo_shader_fxo_precise_5787)).w;
                r2.x = asuint((asuint(float4(g_alphaMulShading, g_distanceFade, asfloat((g_flipHor) ? 0xffffffffu : 0u), asfloat((g_flipVert) ? 0xffffffffu : 0u)).zzzz) != 0u ? asfloat(r0.wwww) : asfloat(r2.zzzz))).x;
                precise float4 fxo_shader_fxo_precise_6109 = mad(asfloat(r2.xywx), float4(2.0f, 2.0f, 2.0f, 0.0f), float4(-1.0f, -1.0f, -1.0f, 0.0f));
                r2.xyz = asuint((fxo_shader_fxo_precise_6109)).xyz;
                r0.w = asuint((dot(asfloat(r2.xyzx).xyz, asfloat(r2.xyzx).xyz).xxxx)).w;
                r0.w = asuint((rsqrt(asfloat(r0.wwww)))).w;
                precise float4 fxo_shader_fxo_precise_6406 = asfloat(r0.wwww) * asfloat(r2.xyzx);
                r2.xyz = asuint((fxo_shader_fxo_precise_6406)).xyz;
                precise float4 fxo_shader_fxo_precise_6528 = asfloat(r2.yyyy) * v3.xyzx;
                r3.xyz = asuint((fxo_shader_fxo_precise_6528)).xyz;
                precise float4 fxo_shader_fxo_precise_6641 = mad(asfloat(r2.xxxx), v2.xyxz, asfloat(r3.xyxz));
                r2.xyw = asuint((fxo_shader_fxo_precise_6641)).xyw;
                precise float4 fxo_shader_fxo_precise_6776 = mad(asfloat(r2.zzzz), asfloat(r0.xyzx), asfloat(r2.xywx));
                r0.xyz = asuint((fxo_shader_fxo_precise_6776)).xyz;
                r0.w = asuint((dot(asfloat(r0.xyzx).xyz, asfloat(r0.xyzx).xyz).xxxx)).w;
                r0.w = asuint((rsqrt(asfloat(r0.wwww)))).w;
                precise float4 fxo_shader_fxo_precise_7045 = asfloat(r0.wwww) * asfloat(r0.xyzx);
                r0.xyz = asuint((fxo_shader_fxo_precise_7045)).xyz;
                precise float4 fxo_shader_fxo_precise_7167 = mad(asfloat(r0.xyzx), float4(0.5f, 0.5f, 0.5f, 0.0f), float4(0.5f, 0.5f, 0.5f, 0.0f));
                o1.xyz = (fxo_shader_fxo_precise_7167).xyz;
                o1.w = (asfloat(r1.wwww)).w;
                o2.w = (asfloat(r1.xxxx)).w;
            }
            else {

                v0.xyzw = input.sv_position0;
                v1.xyz = input.texcoord1;
                v2.xyz = input.texcoord2;
                v3.xyz = input.texcoord3;
                v4.xy = input.texcoord0;
                v5.xyzw = input.texcoord4;
                v6.xyzw = input.texcoord5;
                v7.xyzw = input.texcoord7;
                v8.x = asfloat(input8 ? 0xffffffffu : 0u);

                precise float4 fxo_shader_fxo_precise_0 = v0.xyxx * float4(g_screen.x, g_screen.y, g_screen.z, g_screen.w).zwzz;
                r0.xy = asuint((fxo_shader_fxo_precise_0)).xy;
                precise float4 fxo_shader_fxo_precise_148 = asfloat(r0.xxxy) / float4(g_DRRParams.x, g_DRRParams.y, g_DRRParams.z, g_DRRParams.w).xxxy;
                r0.zw = asuint((fxo_shader_fxo_precise_148)).zw;
                r1.xyzw = asuint((tex2Dlod(g_hierarchicalZMapSampler, float4(asfloat(r0.xyxx).xy, 0.0f, (0.0f).xxxx.x)).xyzw)).xyzw;
                precise float4 fxo_shader_fxo_precise_441 = float4(1.0f, 1.0f, 1.0f, 1.0f) / abs(asfloat(r1.xxxx));
                r0.x = asuint((fxo_shader_fxo_precise_441)).x;
                precise float4 fxo_shader_fxo_precise_572 = asfloat(r0.zzwz) + (-float4(g_TAAParams.x, g_TAAParams.y, g_TAAParams.z, g_TAAParams.w).xxyx);
                r0.yz = asuint((fxo_shader_fxo_precise_572)).yz;
                precise float4 fxo_shader_fxo_precise_748 = asfloat(r0.zzzz) * float4(g_worldReconstructionMat[1][0], g_worldReconstructionMat[1][1], g_worldReconstructionMat[1][2], g_worldReconstructionMat[1][3]).xyzw;
                r1.xyzw = asuint((fxo_shader_fxo_precise_748)).xyzw;
                precise float4 fxo_shader_fxo_precise_993 = mad(asfloat(r0.yyyy), float4(g_worldReconstructionMat[0][0], g_worldReconstructionMat[0][1], g_worldReconstructionMat[0][2], g_worldReconstructionMat[0][3]).xyzw, asfloat(r1.xyzw));
                r1.xyzw = asuint((fxo_shader_fxo_precise_993)).xyzw;
                precise float4 fxo_shader_fxo_precise_1260 = mad(asfloat(r0.xxxx), float4(g_worldReconstructionMat[2][0], g_worldReconstructionMat[2][1], g_worldReconstructionMat[2][2], g_worldReconstructionMat[2][3]).xyzw, asfloat(r1.xyzw));
                r0.xyzw = asuint((fxo_shader_fxo_precise_1260)).xyzw;
                precise float4 fxo_shader_fxo_precise_1529 = asfloat(r0.xyzw) + float4(g_worldReconstructionMat[3][0], g_worldReconstructionMat[3][1], g_worldReconstructionMat[3][2], g_worldReconstructionMat[3][3]).xyzw;
                r0.xyzw = asuint((fxo_shader_fxo_precise_1529)).xyzw;
                precise float4 fxo_shader_fxo_precise_1776 = asfloat(r0.xyzx) / asfloat(r0.wwww);
                r0.xyz = asuint((fxo_shader_fxo_precise_1776)).xyz;
                precise float4 fxo_shader_fxo_precise_1898 = (-asfloat(r0.xyzx)) + v5.xyzx;
                r0.xyz = asuint((fxo_shader_fxo_precise_1898)).xyz;
                r0.x = asuint((dot(asfloat(r0.xyzx).xyz, asfloat(r0.xyzx).xyz).xxxx)).x;
                r0.x = asuint((sqrt(asfloat(r0.xxxx)))).x;
                precise float4 fxo_shader_fxo_precise_2138 = (-float4(g_alphaMulShading, g_distanceFade, asfloat((g_flipHor) ? 0xffffffffu : 0u), asfloat((g_flipVert) ? 0xffffffffu : 0u)).yyyy) + (1.0f).xxxx;
                r0.y = asuint((fxo_shader_fxo_precise_2138)).y;
                precise float4 fxo_shader_fxo_precise_2366 = mad(asfloat(r0.yyyy), (0.1f).xxxx, (-asfloat(r0.xxxx)));
                r0.x = asuint((fxo_shader_fxo_precise_2366)).x;
                precise float4 fxo_shader_fxo_precise_2503 = saturate(asfloat(r0.xxxx) * (100.0f).xxxx);
                r0.x = asuint((fxo_shader_fxo_precise_2503)).x;
                precise float4 fxo_shader_fxo_precise_2625 = (-v4.xxyx) + float4(0.0f, 1.0f, 1.0f, 0.0f);
                r0.yz = asuint((fxo_shader_fxo_precise_2625)).yz;
                r0.yz = asuint((asuint(float4(g_alphaMulShading, g_distanceFade, asfloat((g_flipHor) ? 0xffffffffu : 0u), asfloat((g_flipVert) ? 0xffffffffu : 0u)).zzwz) != 0u ? asfloat(r0.yyzy) : v4.xxyx)).yz;
                r1.xyzw = asuint((tex2D(albedoSmlSampler, asfloat(r0.yzyy).xy).xyzw)).xyzw;
                precise float4 fxo_shader_fxo_precise_3030 = asfloat(r0.xxxx) * asfloat(r1.wwww);
                r0.x = asuint((fxo_shader_fxo_precise_3030)).x;
                o2.xyz = (asfloat(r1.xyzx)).xyz;
                precise float4 fxo_shader_fxo_precise_3185 = (-v7.xxxx) + (1.0f).xxxx;
                r0.w = asuint((fxo_shader_fxo_precise_3185)).w;
                precise float4 fxo_shader_fxo_precise_3292 = asfloat(r0.wwww) * asfloat(r0.xxxx);
                r0.x = asuint((fxo_shader_fxo_precise_3292)).x;
                precise float4 fxo_shader_fxo_precise_3410 = asfloat(r0.xxxx) * float4(g_alphaMulShading, g_distanceFade, asfloat((g_flipHor) ? 0xffffffffu : 0u), asfloat((g_flipVert) ? 0xffffffffu : 0u)).xxxx;
                r1.w = asuint((fxo_shader_fxo_precise_3410)).w;
                precise float4 fxo_shader_fxo_precise_3641 = asfloat(r0.xxxx) * float4(asfloat((g_useNormalPackDXT1) ? 0xffffffffu : 0u), asfloat((g_enableAO) ? 0xffffffffu : 0u), g_alphaMulNormal, g_alphaMulAlbedo).wwwz;
                r0.xw = asuint((fxo_shader_fxo_precise_3641)).xw;
                r1.z = asuint(((0.0f).xxxx)).z;
                o0.zw = (asfloat(r1.zzzw)).zw;
                o3.yzw = (asfloat(r1.zzzw)).yzw;
                r1.xyzw = asuint((tex2D(metallicGlossSmlSampler, asfloat(r0.yzyy).xy).xyzw)).xyzw;
                r2.xyzw = asuint((tex2D(normalSmlSampler, asfloat(r0.yzyy).xy).xyzw)).xyzw;
                r3.yz = asuint((asfloat(r1.xxyx))).yz;
                r3.x = asuint(((1.0f).xxxx)).x;
                r1.xyz = asuint((asuint(float4(asfloat((g_useNormalPackDXT1) ? 0xffffffffu : 0u), asfloat((g_enableAO) ? 0xffffffffu : 0u), g_alphaMulNormal, g_alphaMulAlbedo).yyyy) != 0u ? asfloat(r1.xyzx) : asfloat(r3.xyzx))).xyz;
                o0.xy = (asfloat(r1.zyzz)).xy;
                precise float4 fxo_shader_fxo_precise_4495 = (-asfloat(r1.xxxx)) + (1.0f).xxxx;
                r0.y = asuint((fxo_shader_fxo_precise_4495)).y;
                o3.x = (max(asfloat(r0.yyyy), (0.0f).xxxx)).x;
                precise float4 fxo_shader_fxo_precise_4662 = (-asfloat(r2.yyyy)) + (1.0f).xxxx;
                r0.y = asuint((fxo_shader_fxo_precise_4662)).y;
                r1.y = asuint((asuint(float4(g_alphaMulShading, g_distanceFade, asfloat((g_flipHor) ? 0xffffffffu : 0u), asfloat((g_flipVert) ? 0xffffffffu : 0u)).wwww) != 0u ? asfloat(r0.yyyy) : asfloat(r2.yyyy))).y;
                r1.zw = asuint((asuint(float4(asfloat((g_useNormalPackDXT1) ? 0xffffffffu : 0u), asfloat((g_enableAO) ? 0xffffffffu : 0u), g_alphaMulNormal, g_alphaMulAlbedo).xxxx) != 0u ? asfloat(r2.xxxz) : asfloat(r2.wwwx))).zw;
                precise float4 fxo_shader_fxo_precise_5203 = (-asfloat(r1.zzzz)) + (1.0f).xxxx;
                r0.y = asuint((fxo_shader_fxo_precise_5203)).y;
                r1.x = asuint((asuint(float4(g_alphaMulShading, g_distanceFade, asfloat((g_flipHor) ? 0xffffffffu : 0u), asfloat((g_flipVert) ? 0xffffffffu : 0u)).zzzz) != 0u ? asfloat(r0.yyyy) : asfloat(r1.zzzz))).x;
                precise float4 fxo_shader_fxo_precise_5525 = mad(asfloat(r1.xywx), float4(2.0f, 2.0f, 2.0f, 0.0f), float4(-1.0f, -1.0f, -1.0f, 0.0f));
                r1.xyz = asuint((fxo_shader_fxo_precise_5525)).xyz;
                r0.y = asuint((dot(asfloat(r1.xyzx).xyz, asfloat(r1.xyzx).xyz).xxxx)).y;
                r0.y = asuint((rsqrt(asfloat(r0.yyyy)))).y;
                precise float4 fxo_shader_fxo_precise_5822 = asfloat(r0.yyyy) * asfloat(r1.xyzx);
                r1.xyz = asuint((fxo_shader_fxo_precise_5822)).xyz;
                precise float4 fxo_shader_fxo_precise_5944 = asfloat(r1.yyyy) * v3.xyzx;
                r2.xyz = asuint((fxo_shader_fxo_precise_5944)).xyz;
                precise float4 fxo_shader_fxo_precise_6057 = mad(asfloat(r1.xxxx), v2.xyxz, asfloat(r2.xyxz));
                r1.xyw = asuint((fxo_shader_fxo_precise_6057)).xyw;
                r0.y = asuint((asuint(v8.xxxx) != 0u ? (1.0f).xxxx : (-1.0f).xxxx)).y;
                precise float4 fxo_shader_fxo_precise_6266 = asfloat(r0.yyyy) * v1.xyzx;
                r2.xyz = asuint((fxo_shader_fxo_precise_6266)).xyz;
                precise float4 fxo_shader_fxo_precise_6379 = mad(asfloat(r1.zzzz), asfloat(r2.xyzx), asfloat(r1.xywx));
                r1.xyz = asuint((fxo_shader_fxo_precise_6379)).xyz;
                r0.y = asuint((dot(asfloat(r1.xyzx).xyz, asfloat(r1.xyzx).xyz).xxxx)).y;
                r0.y = asuint((rsqrt(asfloat(r0.yyyy)))).y;
                precise float4 fxo_shader_fxo_precise_6648 = asfloat(r0.yyyy) * asfloat(r1.xyzx);
                r1.xyz = asuint((fxo_shader_fxo_precise_6648)).xyz;
                precise float4 fxo_shader_fxo_precise_6770 = mad(asfloat(r1.xyzx), float4(0.5f, 0.5f, 0.5f, 0.0f), float4(0.5f, 0.5f, 0.5f, 0.0f));
                o1.xyz = (fxo_shader_fxo_precise_6770).xyz;
                o1.w = (asfloat(r0.wwww)).w;
                o2.w = (asfloat(r0.xxxx)).w;
            }
        }
    }
    else {
        if (fxo_selection2 == 0) {

            v0.xyzw = input.sv_position0;
            v1.xyz = input.texcoord1;
            v2.xyz = input.texcoord2;
            v3.xyz = input.texcoord3;
            v4.xy = input.texcoord0;
            v5.xyzw = input.texcoord4;
            v6.xyzw = input.texcoord5;
            v7.xyzw = input.texcoord7;
            v8.x = asfloat(input8 ? 0xffffffffu : 0u);

            precise float4 fxo_shader_fxo_precise_0 = v0.xyxx * float4(g_screen.x, g_screen.y, g_screen.z, g_screen.w).zwzz;
            r0.xy = asuint((fxo_shader_fxo_precise_0)).xy;
            precise float4 fxo_shader_fxo_precise_148 = asfloat(r0.xxxy) / float4(g_DRRParams.x, g_DRRParams.y, g_DRRParams.z, g_DRRParams.w).xxxy;
            r0.zw = asuint((fxo_shader_fxo_precise_148)).zw;
            r1.xyzw = asuint((tex2Dlod(g_hierarchicalZMapSampler, float4(asfloat(r0.xyxx).xy, 0.0f, (0.0f).xxxx.x)).xyzw)).xyzw;
            precise float4 fxo_shader_fxo_precise_441 = float4(1.0f, 1.0f, 1.0f, 1.0f) / abs(asfloat(r1.xxxx));
            r0.x = asuint((fxo_shader_fxo_precise_441)).x;
            precise float4 fxo_shader_fxo_precise_572 = asfloat(r0.zzwz) + (-float4(g_TAAParams.x, g_TAAParams.y, g_TAAParams.z, g_TAAParams.w).xxyx);
            r0.yz = asuint((fxo_shader_fxo_precise_572)).yz;
            precise float4 fxo_shader_fxo_precise_748 = asfloat(r0.zzzz) * float4(g_worldReconstructionMat[1][0], g_worldReconstructionMat[1][1], g_worldReconstructionMat[1][2], g_worldReconstructionMat[1][3]).xyzw;
            r1.xyzw = asuint((fxo_shader_fxo_precise_748)).xyzw;
            precise float4 fxo_shader_fxo_precise_993 = mad(asfloat(r0.yyyy), float4(g_worldReconstructionMat[0][0], g_worldReconstructionMat[0][1], g_worldReconstructionMat[0][2], g_worldReconstructionMat[0][3]).xyzw, asfloat(r1.xyzw));
            r1.xyzw = asuint((fxo_shader_fxo_precise_993)).xyzw;
            precise float4 fxo_shader_fxo_precise_1260 = mad(asfloat(r0.xxxx), float4(g_worldReconstructionMat[2][0], g_worldReconstructionMat[2][1], g_worldReconstructionMat[2][2], g_worldReconstructionMat[2][3]).xyzw, asfloat(r1.xyzw));
            r0.xyzw = asuint((fxo_shader_fxo_precise_1260)).xyzw;
            precise float4 fxo_shader_fxo_precise_1529 = asfloat(r0.xyzw) + float4(g_worldReconstructionMat[3][0], g_worldReconstructionMat[3][1], g_worldReconstructionMat[3][2], g_worldReconstructionMat[3][3]).xyzw;
            r0.xyzw = asuint((fxo_shader_fxo_precise_1529)).xyzw;
            precise float4 fxo_shader_fxo_precise_1776 = asfloat(r0.xyzx) / asfloat(r0.wwww);
            r0.xyz = asuint((fxo_shader_fxo_precise_1776)).xyz;
            precise float4 fxo_shader_fxo_precise_1898 = (-asfloat(r0.xyzx)) + v5.xyzx;
            r0.xyz = asuint((fxo_shader_fxo_precise_1898)).xyz;
            r0.x = asuint((dot(asfloat(r0.xyzx).xyz, asfloat(r0.xyzx).xyz).xxxx)).x;
            r0.x = asuint((sqrt(asfloat(r0.xxxx)))).x;
            precise float4 fxo_shader_fxo_precise_2138 = (-float4(g_alphaMulShading, g_distanceFade, asfloat((g_flipHor) ? 0xffffffffu : 0u), asfloat((g_flipVert) ? 0xffffffffu : 0u)).yyyy) + (1.0f).xxxx;
            r0.y = asuint((fxo_shader_fxo_precise_2138)).y;
            precise float4 fxo_shader_fxo_precise_2366 = mad(asfloat(r0.yyyy), (0.1f).xxxx, (-asfloat(r0.xxxx)));
            r0.x = asuint((fxo_shader_fxo_precise_2366)).x;
            precise float4 fxo_shader_fxo_precise_2503 = saturate(asfloat(r0.xxxx) * (100.0f).xxxx);
            r0.x = asuint((fxo_shader_fxo_precise_2503)).x;
            precise float4 fxo_shader_fxo_precise_2625 = (-v4.xxyx) + float4(0.0f, 1.0f, 1.0f, 0.0f);
            r0.yz = asuint((fxo_shader_fxo_precise_2625)).yz;
            r0.yz = asuint((asuint(float4(g_alphaMulShading, g_distanceFade, asfloat((g_flipHor) ? 0xffffffffu : 0u), asfloat((g_flipVert) ? 0xffffffffu : 0u)).zzwz) != 0u ? asfloat(r0.yyzy) : v4.xxyx)).yz;
            r1.xyzw = asuint((tex2D(albedoSmlSampler, asfloat(r0.yzyy).xy).xyzw)).xyzw;
            precise float4 fxo_shader_fxo_precise_3030 = asfloat(r0.xxxx) * asfloat(r1.wwww);
            r0.x = asuint((fxo_shader_fxo_precise_3030)).x;
            o2.xyz = (asfloat(r1.xyzx)).xyz;
            precise float4 fxo_shader_fxo_precise_3185 = (-v7.xxxx) + (1.0f).xxxx;
            r0.w = asuint((fxo_shader_fxo_precise_3185)).w;
            precise float4 fxo_shader_fxo_precise_3292 = asfloat(r0.wwww) * asfloat(r0.xxxx);
            r0.x = asuint((fxo_shader_fxo_precise_3292)).x;
            precise float4 fxo_shader_fxo_precise_3410 = asfloat(r0.xxxx) * float4(g_alphaMulShading, g_distanceFade, asfloat((g_flipHor) ? 0xffffffffu : 0u), asfloat((g_flipVert) ? 0xffffffffu : 0u)).xxxx;
            r1.w = asuint((fxo_shader_fxo_precise_3410)).w;
            precise float4 fxo_shader_fxo_precise_3641 = asfloat(r0.xxxx) * float4(asfloat((g_useNormalPackDXT1) ? 0xffffffffu : 0u), asfloat((g_enableAO) ? 0xffffffffu : 0u), g_alphaMulNormal, g_alphaMulAlbedo).wwwz;
            r0.xw = asuint((fxo_shader_fxo_precise_3641)).xw;
            r1.z = asuint(((0.0f).xxxx)).z;
            o0.zw = (asfloat(r1.zzzw)).zw;
            o3.yzw = (asfloat(r1.zzzw)).yzw;
            r1.xyzw = asuint((tex2D(metallicGlossSmlSampler, asfloat(r0.yzyy).xy).xyzw)).xyzw;
            r2.xyzw = asuint((tex2D(normalSmlSampler, asfloat(r0.yzyy).xy).xyzw)).xyzw;
            r3.yz = asuint((asfloat(r1.xxyx))).yz;
            r3.x = asuint(((1.0f).xxxx)).x;
            r1.xyz = asuint((asuint(float4(asfloat((g_useNormalPackDXT1) ? 0xffffffffu : 0u), asfloat((g_enableAO) ? 0xffffffffu : 0u), g_alphaMulNormal, g_alphaMulAlbedo).yyyy) != 0u ? asfloat(r1.xyzx) : asfloat(r3.xyzx))).xyz;
            o0.xy = (asfloat(r1.zyzz)).xy;
            r0.y = asuint((min(asfloat(r1.xxxx), v7.wwww))).y;
            precise float4 fxo_shader_fxo_precise_4550 = (-asfloat(r0.yyyy)) + (1.0f).xxxx;
            r0.y = asuint((fxo_shader_fxo_precise_4550)).y;
            o3.x = (max(asfloat(r0.yyyy), (0.0f).xxxx)).x;
            precise float4 fxo_shader_fxo_precise_4717 = (-asfloat(r2.yyyy)) + (1.0f).xxxx;
            r0.y = asuint((fxo_shader_fxo_precise_4717)).y;
            r1.y = asuint((asuint(float4(g_alphaMulShading, g_distanceFade, asfloat((g_flipHor) ? 0xffffffffu : 0u), asfloat((g_flipVert) ? 0xffffffffu : 0u)).wwww) != 0u ? asfloat(r0.yyyy) : asfloat(r2.yyyy))).y;
            r1.zw = asuint((asuint(float4(asfloat((g_useNormalPackDXT1) ? 0xffffffffu : 0u), asfloat((g_enableAO) ? 0xffffffffu : 0u), g_alphaMulNormal, g_alphaMulAlbedo).xxxx) != 0u ? asfloat(r2.xxxz) : asfloat(r2.wwwx))).zw;
            precise float4 fxo_shader_fxo_precise_5258 = (-asfloat(r1.zzzz)) + (1.0f).xxxx;
            r0.y = asuint((fxo_shader_fxo_precise_5258)).y;
            r1.x = asuint((asuint(float4(g_alphaMulShading, g_distanceFade, asfloat((g_flipHor) ? 0xffffffffu : 0u), asfloat((g_flipVert) ? 0xffffffffu : 0u)).zzzz) != 0u ? asfloat(r0.yyyy) : asfloat(r1.zzzz))).x;
            precise float4 fxo_shader_fxo_precise_5580 = mad(asfloat(r1.xywx), float4(2.0f, 2.0f, 2.0f, 0.0f), float4(-1.0f, -1.0f, -1.0f, 0.0f));
            r1.xyz = asuint((fxo_shader_fxo_precise_5580)).xyz;
            r0.y = asuint((dot(asfloat(r1.xyzx).xyz, asfloat(r1.xyzx).xyz).xxxx)).y;
            r0.y = asuint((rsqrt(asfloat(r0.yyyy)))).y;
            precise float4 fxo_shader_fxo_precise_5877 = asfloat(r0.yyyy) * asfloat(r1.xyzx);
            r1.xyz = asuint((fxo_shader_fxo_precise_5877)).xyz;
            precise float4 fxo_shader_fxo_precise_5999 = asfloat(r1.yyyy) * v3.xyzx;
            r2.xyz = asuint((fxo_shader_fxo_precise_5999)).xyz;
            precise float4 fxo_shader_fxo_precise_6112 = mad(asfloat(r1.xxxx), v2.xyxz, asfloat(r2.xyxz));
            r1.xyw = asuint((fxo_shader_fxo_precise_6112)).xyw;
            r0.y = asuint((asuint(v8.xxxx) != 0u ? (1.0f).xxxx : (-1.0f).xxxx)).y;
            precise float4 fxo_shader_fxo_precise_6321 = asfloat(r0.yyyy) * v1.xyzx;
            r2.xyz = asuint((fxo_shader_fxo_precise_6321)).xyz;
            precise float4 fxo_shader_fxo_precise_6434 = mad(asfloat(r1.zzzz), asfloat(r2.xyzx), asfloat(r1.xywx));
            r1.xyz = asuint((fxo_shader_fxo_precise_6434)).xyz;
            r0.y = asuint((dot(asfloat(r1.xyzx).xyz, asfloat(r1.xyzx).xyz).xxxx)).y;
            r0.y = asuint((rsqrt(asfloat(r0.yyyy)))).y;
            precise float4 fxo_shader_fxo_precise_6703 = asfloat(r0.yyyy) * asfloat(r1.xyzx);
            r1.xyz = asuint((fxo_shader_fxo_precise_6703)).xyz;
            precise float4 fxo_shader_fxo_precise_6825 = mad(asfloat(r1.xyzx), float4(0.5f, 0.5f, 0.5f, 0.0f), float4(0.5f, 0.5f, 0.5f, 0.0f));
            o1.xyz = (fxo_shader_fxo_precise_6825).xyz;
            o1.w = (asfloat(r0.wwww)).w;
            o2.w = (asfloat(r0.xxxx)).w;
        }
        else {
            if (fxo_selection1 == 0 || fxo_selection1 == 1 || fxo_selection1 == 2) {
                o0.xy = (asfloat(r2.zyzz)).xy;
                r1.y = asuint((min(asfloat(r2.xxxx), v7.wwww))).y;
                precise float4 fxo_shader_fxo_precise_4710 = (-asfloat(r1.yyyy)) + (1.0f).xxxx;
                r1.y = asuint((fxo_shader_fxo_precise_4710)).y;
                o3.x = (max(asfloat(r0.wwww), asfloat(r1.yyyy))).x;
                precise float4 fxo_shader_fxo_precise_4882 = mad(asfloat(r0.xyzx), float4(2.0f, 2.0f, 2.0f, 0.0f), float4(-1.0f, -1.0f, -1.0f, 0.0f));
                r0.xyz = asuint((fxo_shader_fxo_precise_4882)).xyz;
                r0.w = asuint((dot(asfloat(r0.xyzx).xyz, asfloat(r0.xyzx).xyz).xxxx)).w;
                r0.w = asuint((rsqrt(asfloat(r0.wwww)))).w;
                precise float4 fxo_shader_fxo_precise_5179 = asfloat(r0.wwww) * asfloat(r0.xyzx);
                r0.xyz = asuint((fxo_shader_fxo_precise_5179)).xyz;
                precise float4 fxo_shader_fxo_precise_5301 = (-asfloat(r3.yyyy)) + (1.0f).xxxx;
                r0.w = asuint((fxo_shader_fxo_precise_5301)).w;
                r2.y = asuint((asuint(float4(g_alphaMulShading, g_distanceFade, asfloat((g_flipHor) ? 0xffffffffu : 0u), asfloat((g_flipVert) ? 0xffffffffu : 0u)).wwww) != 0u ? asfloat(r0.wwww) : asfloat(r3.yyyy))).y;
                r2.zw = asuint((asuint(float4(asfloat((g_useNormalPackDXT1) ? 0xffffffffu : 0u), asfloat((g_enableAO) ? 0xffffffffu : 0u), g_alphaMulNormal, g_alphaMulAlbedo).xxxx) != 0u ? asfloat(r3.xxxz) : asfloat(r3.wwwx))).zw;
                precise float4 fxo_shader_fxo_precise_5842 = (-asfloat(r2.zzzz)) + (1.0f).xxxx;
                r0.w = asuint((fxo_shader_fxo_precise_5842)).w;
                r2.x = asuint((asuint(float4(g_alphaMulShading, g_distanceFade, asfloat((g_flipHor) ? 0xffffffffu : 0u), asfloat((g_flipVert) ? 0xffffffffu : 0u)).zzzz) != 0u ? asfloat(r0.wwww) : asfloat(r2.zzzz))).x;
                precise float4 fxo_shader_fxo_precise_6164 = mad(asfloat(r2.xywx), float4(2.0f, 2.0f, 2.0f, 0.0f), float4(-1.0f, -1.0f, -1.0f, 0.0f));
                r2.xyz = asuint((fxo_shader_fxo_precise_6164)).xyz;
                r0.w = asuint((dot(asfloat(r2.xyzx).xyz, asfloat(r2.xyzx).xyz).xxxx)).w;
                r0.w = asuint((rsqrt(asfloat(r0.wwww)))).w;
                precise float4 fxo_shader_fxo_precise_6461 = asfloat(r0.wwww) * asfloat(r2.xyzx);
                r2.xyz = asuint((fxo_shader_fxo_precise_6461)).xyz;
                precise float4 fxo_shader_fxo_precise_6583 = asfloat(r2.yyyy) * v3.xyzx;
                r3.xyz = asuint((fxo_shader_fxo_precise_6583)).xyz;
                precise float4 fxo_shader_fxo_precise_6696 = mad(asfloat(r2.xxxx), v2.xyxz, asfloat(r3.xyxz));
                r2.xyw = asuint((fxo_shader_fxo_precise_6696)).xyw;
                precise float4 fxo_shader_fxo_precise_6831 = mad(asfloat(r2.zzzz), asfloat(r0.xyzx), asfloat(r2.xywx));
                r0.xyz = asuint((fxo_shader_fxo_precise_6831)).xyz;
                r0.w = asuint((dot(asfloat(r0.xyzx).xyz, asfloat(r0.xyzx).xyz).xxxx)).w;
                r0.w = asuint((rsqrt(asfloat(r0.wwww)))).w;
                precise float4 fxo_shader_fxo_precise_7100 = asfloat(r0.wwww) * asfloat(r0.xyzx);
                r0.xyz = asuint((fxo_shader_fxo_precise_7100)).xyz;
                precise float4 fxo_shader_fxo_precise_7222 = mad(asfloat(r0.xyzx), float4(0.5f, 0.5f, 0.5f, 0.0f), float4(0.5f, 0.5f, 0.5f, 0.0f));
                o1.xyz = (fxo_shader_fxo_precise_7222).xyz;
                o1.w = (asfloat(r1.wwww)).w;
                o2.w = (asfloat(r1.xxxx)).w;
            }
            else {

                v0.xyzw = input.sv_position0;
                v1.xyz = input.texcoord1;
                v2.xyz = input.texcoord2;
                v3.xyz = input.texcoord3;
                v4.xy = input.texcoord0;
                v5.xyzw = input.texcoord4;
                v6.xyzw = input.texcoord5;
                v7.xyzw = input.texcoord7;
                v8.x = asfloat(input8 ? 0xffffffffu : 0u);

                precise float4 fxo_shader_fxo_precise_0 = v0.xyxx * float4(g_screen.x, g_screen.y, g_screen.z, g_screen.w).zwzz;
                r0.xy = asuint((fxo_shader_fxo_precise_0)).xy;
                precise float4 fxo_shader_fxo_precise_148 = asfloat(r0.xxxy) / float4(g_DRRParams.x, g_DRRParams.y, g_DRRParams.z, g_DRRParams.w).xxxy;
                r0.zw = asuint((fxo_shader_fxo_precise_148)).zw;
                r1.xyzw = asuint((tex2Dlod(g_hierarchicalZMapSampler, float4(asfloat(r0.xyxx).xy, 0.0f, (0.0f).xxxx.x)).xyzw)).xyzw;
                precise float4 fxo_shader_fxo_precise_441 = float4(1.0f, 1.0f, 1.0f, 1.0f) / abs(asfloat(r1.xxxx));
                r0.x = asuint((fxo_shader_fxo_precise_441)).x;
                precise float4 fxo_shader_fxo_precise_572 = asfloat(r0.zzwz) + (-float4(g_TAAParams.x, g_TAAParams.y, g_TAAParams.z, g_TAAParams.w).xxyx);
                r0.yz = asuint((fxo_shader_fxo_precise_572)).yz;
                precise float4 fxo_shader_fxo_precise_748 = asfloat(r0.zzzz) * float4(g_worldReconstructionMat[1][0], g_worldReconstructionMat[1][1], g_worldReconstructionMat[1][2], g_worldReconstructionMat[1][3]).xyzw;
                r1.xyzw = asuint((fxo_shader_fxo_precise_748)).xyzw;
                precise float4 fxo_shader_fxo_precise_993 = mad(asfloat(r0.yyyy), float4(g_worldReconstructionMat[0][0], g_worldReconstructionMat[0][1], g_worldReconstructionMat[0][2], g_worldReconstructionMat[0][3]).xyzw, asfloat(r1.xyzw));
                r1.xyzw = asuint((fxo_shader_fxo_precise_993)).xyzw;
                precise float4 fxo_shader_fxo_precise_1260 = mad(asfloat(r0.xxxx), float4(g_worldReconstructionMat[2][0], g_worldReconstructionMat[2][1], g_worldReconstructionMat[2][2], g_worldReconstructionMat[2][3]).xyzw, asfloat(r1.xyzw));
                r0.xyzw = asuint((fxo_shader_fxo_precise_1260)).xyzw;
                precise float4 fxo_shader_fxo_precise_1529 = asfloat(r0.xyzw) + float4(g_worldReconstructionMat[3][0], g_worldReconstructionMat[3][1], g_worldReconstructionMat[3][2], g_worldReconstructionMat[3][3]).xyzw;
                r0.xyzw = asuint((fxo_shader_fxo_precise_1529)).xyzw;
                precise float4 fxo_shader_fxo_precise_1776 = asfloat(r0.xyzx) / asfloat(r0.wwww);
                r0.xyz = asuint((fxo_shader_fxo_precise_1776)).xyz;
                precise float4 fxo_shader_fxo_precise_1898 = (-asfloat(r0.xyzx)) + v5.xyzx;
                r0.xyz = asuint((fxo_shader_fxo_precise_1898)).xyz;
                r0.x = asuint((dot(asfloat(r0.xyzx).xyz, asfloat(r0.xyzx).xyz).xxxx)).x;
                r0.x = asuint((sqrt(asfloat(r0.xxxx)))).x;
                precise float4 fxo_shader_fxo_precise_2138 = (-float4(g_alphaMulShading, g_distanceFade, asfloat((g_flipHor) ? 0xffffffffu : 0u), asfloat((g_flipVert) ? 0xffffffffu : 0u)).yyyy) + (1.0f).xxxx;
                r0.y = asuint((fxo_shader_fxo_precise_2138)).y;
                precise float4 fxo_shader_fxo_precise_2366 = mad(asfloat(r0.yyyy), (0.1f).xxxx, (-asfloat(r0.xxxx)));
                r0.x = asuint((fxo_shader_fxo_precise_2366)).x;
                precise float4 fxo_shader_fxo_precise_2503 = saturate(asfloat(r0.xxxx) * (100.0f).xxxx);
                r0.x = asuint((fxo_shader_fxo_precise_2503)).x;
                precise float4 fxo_shader_fxo_precise_2625 = (-v4.xxyx) + float4(0.0f, 1.0f, 1.0f, 0.0f);
                r0.yz = asuint((fxo_shader_fxo_precise_2625)).yz;
                r0.yz = asuint((asuint(float4(g_alphaMulShading, g_distanceFade, asfloat((g_flipHor) ? 0xffffffffu : 0u), asfloat((g_flipVert) ? 0xffffffffu : 0u)).zzwz) != 0u ? asfloat(r0.yyzy) : v4.xxyx)).yz;
                r1.xyzw = asuint((tex2D(albedoSmlSampler, asfloat(r0.yzyy).xy).xyzw)).xyzw;
                precise float4 fxo_shader_fxo_precise_3030 = asfloat(r0.xxxx) * asfloat(r1.wwww);
                r0.x = asuint((fxo_shader_fxo_precise_3030)).x;
                o2.xyz = (asfloat(r1.xyzx)).xyz;
                precise float4 fxo_shader_fxo_precise_3185 = (-v7.xxxx) + (1.0f).xxxx;
                r0.w = asuint((fxo_shader_fxo_precise_3185)).w;
                precise float4 fxo_shader_fxo_precise_3292 = asfloat(r0.wwww) * asfloat(r0.xxxx);
                r0.x = asuint((fxo_shader_fxo_precise_3292)).x;
                precise float4 fxo_shader_fxo_precise_3410 = asfloat(r0.xxxx) * float4(g_alphaMulShading, g_distanceFade, asfloat((g_flipHor) ? 0xffffffffu : 0u), asfloat((g_flipVert) ? 0xffffffffu : 0u)).xxxx;
                r1.w = asuint((fxo_shader_fxo_precise_3410)).w;
                precise float4 fxo_shader_fxo_precise_3641 = asfloat(r0.xxxx) * float4(asfloat((g_useNormalPackDXT1) ? 0xffffffffu : 0u), asfloat((g_enableAO) ? 0xffffffffu : 0u), g_alphaMulNormal, g_alphaMulAlbedo).wwwz;
                r0.xw = asuint((fxo_shader_fxo_precise_3641)).xw;
                r1.z = asuint(((0.0f).xxxx)).z;
                o0.zw = (asfloat(r1.zzzw)).zw;
                o3.yzw = (asfloat(r1.zzzw)).yzw;
                r1.xyzw = asuint((tex2D(metallicGlossSmlSampler, asfloat(r0.yzyy).xy).xyzw)).xyzw;
                r2.xyzw = asuint((tex2D(normalSmlSampler, asfloat(r0.yzyy).xy).xyzw)).xyzw;
                r3.yz = asuint((asfloat(r1.xxyx))).yz;
                r3.x = asuint(((1.0f).xxxx)).x;
                r1.xyz = asuint((asuint(float4(asfloat((g_useNormalPackDXT1) ? 0xffffffffu : 0u), asfloat((g_enableAO) ? 0xffffffffu : 0u), g_alphaMulNormal, g_alphaMulAlbedo).yyyy) != 0u ? asfloat(r1.xyzx) : asfloat(r3.xyzx))).xyz;
                o0.xy = (asfloat(r1.zyzz)).xy;
                r0.y = asuint((min(asfloat(r1.xxxx), v7.wwww))).y;
                precise float4 fxo_shader_fxo_precise_4550 = (-asfloat(r0.yyyy)) + (1.0f).xxxx;
                r0.y = asuint((fxo_shader_fxo_precise_4550)).y;
                o3.x = (max(asfloat(r0.yyyy), (0.0f).xxxx)).x;
                precise float4 fxo_shader_fxo_precise_4717 = (-asfloat(r2.yyyy)) + (1.0f).xxxx;
                r0.y = asuint((fxo_shader_fxo_precise_4717)).y;
                r1.y = asuint((asuint(float4(g_alphaMulShading, g_distanceFade, asfloat((g_flipHor) ? 0xffffffffu : 0u), asfloat((g_flipVert) ? 0xffffffffu : 0u)).wwww) != 0u ? asfloat(r0.yyyy) : asfloat(r2.yyyy))).y;
                r1.zw = asuint((asuint(float4(asfloat((g_useNormalPackDXT1) ? 0xffffffffu : 0u), asfloat((g_enableAO) ? 0xffffffffu : 0u), g_alphaMulNormal, g_alphaMulAlbedo).xxxx) != 0u ? asfloat(r2.xxxz) : asfloat(r2.wwwx))).zw;
                precise float4 fxo_shader_fxo_precise_5258 = (-asfloat(r1.zzzz)) + (1.0f).xxxx;
                r0.y = asuint((fxo_shader_fxo_precise_5258)).y;
                r1.x = asuint((asuint(float4(g_alphaMulShading, g_distanceFade, asfloat((g_flipHor) ? 0xffffffffu : 0u), asfloat((g_flipVert) ? 0xffffffffu : 0u)).zzzz) != 0u ? asfloat(r0.yyyy) : asfloat(r1.zzzz))).x;
                precise float4 fxo_shader_fxo_precise_5580 = mad(asfloat(r1.xywx), float4(2.0f, 2.0f, 2.0f, 0.0f), float4(-1.0f, -1.0f, -1.0f, 0.0f));
                r1.xyz = asuint((fxo_shader_fxo_precise_5580)).xyz;
                r0.y = asuint((dot(asfloat(r1.xyzx).xyz, asfloat(r1.xyzx).xyz).xxxx)).y;
                r0.y = asuint((rsqrt(asfloat(r0.yyyy)))).y;
                precise float4 fxo_shader_fxo_precise_5877 = asfloat(r0.yyyy) * asfloat(r1.xyzx);
                r1.xyz = asuint((fxo_shader_fxo_precise_5877)).xyz;
                precise float4 fxo_shader_fxo_precise_5999 = asfloat(r1.yyyy) * v3.xyzx;
                r2.xyz = asuint((fxo_shader_fxo_precise_5999)).xyz;
                precise float4 fxo_shader_fxo_precise_6112 = mad(asfloat(r1.xxxx), v2.xyxz, asfloat(r2.xyxz));
                r1.xyw = asuint((fxo_shader_fxo_precise_6112)).xyw;
                r0.y = asuint((asuint(v8.xxxx) != 0u ? (1.0f).xxxx : (-1.0f).xxxx)).y;
                precise float4 fxo_shader_fxo_precise_6321 = asfloat(r0.yyyy) * v1.xyzx;
                r2.xyz = asuint((fxo_shader_fxo_precise_6321)).xyz;
                precise float4 fxo_shader_fxo_precise_6434 = mad(asfloat(r1.zzzz), asfloat(r2.xyzx), asfloat(r1.xywx));
                r1.xyz = asuint((fxo_shader_fxo_precise_6434)).xyz;
                r0.y = asuint((dot(asfloat(r1.xyzx).xyz, asfloat(r1.xyzx).xyz).xxxx)).y;
                r0.y = asuint((rsqrt(asfloat(r0.yyyy)))).y;
                precise float4 fxo_shader_fxo_precise_6703 = asfloat(r0.yyyy) * asfloat(r1.xyzx);
                r1.xyz = asuint((fxo_shader_fxo_precise_6703)).xyz;
                precise float4 fxo_shader_fxo_precise_6825 = mad(asfloat(r1.xyzx), float4(0.5f, 0.5f, 0.5f, 0.0f), float4(0.5f, 0.5f, 0.5f, 0.0f));
                o1.xyz = (fxo_shader_fxo_precise_6825).xyz;
                o1.w = (asfloat(r0.wwww)).w;
                o2.w = (asfloat(r0.xxxx)).w;
            }
        }
    }
    r0.xyzw = asuint((tex2D(g_emissionTextureSampler, v4.xyxx.xy).xyzw)).xyzw;
    if (fxo_selection3 == 0) {
        if (fxo_selection2 == 0) {
            precise float4 fxo_shader_fxo_precise_6854 = asfloat(r0.xyzx) * float4(g_emissionParams.x, g_emissionParams.y, g_emissionParams.z, g_emissionParams.w).xxxx;
            o4.xyz = (fxo_shader_fxo_precise_6854).xyz;
        }
        else {
            if (fxo_selection1 == 0 || fxo_selection1 == 1 || fxo_selection1 == 2) {
                precise float4 fxo_shader_fxo_precise_7251 = asfloat(r0.xyzx) * float4(g_emissionParams.x, g_emissionParams.y, g_emissionParams.z, g_emissionParams.w).xxxx;
                o4.xyz = (fxo_shader_fxo_precise_7251).xyz;
            }
            else {
                precise float4 fxo_shader_fxo_precise_6854 = asfloat(r0.xyzx) * float4(g_emissionParams.x, g_emissionParams.y, g_emissionParams.z, g_emissionParams.w).xxxx;
                o4.xyz = (fxo_shader_fxo_precise_6854).xyz;
            }
        }
    }
    else if (fxo_selection3 == 1) {
        if (fxo_selection2 == 0) {
            precise float4 fxo_shader_fxo_precise_6909 = asfloat(r0.xyzx) * float4(g_emissionParams.x, g_emissionParams.y, g_emissionParams.z, g_emissionParams.w).xxxx;
            o4.xyz = (fxo_shader_fxo_precise_6909).xyz;
        }
        else {
            if (fxo_selection1 == 0 || fxo_selection1 == 1 || fxo_selection1 == 2) {
                precise float4 fxo_shader_fxo_precise_7306 = asfloat(r0.xyzx) * float4(g_emissionParams.x, g_emissionParams.y, g_emissionParams.z, g_emissionParams.w).xxxx;
                o4.xyz = (fxo_shader_fxo_precise_7306).xyz;
            }
            else {
                precise float4 fxo_shader_fxo_precise_6909 = asfloat(r0.xyzx) * float4(g_emissionParams.x, g_emissionParams.y, g_emissionParams.z, g_emissionParams.w).xxxx;
                o4.xyz = (fxo_shader_fxo_precise_6909).xyz;
            }
        }
    }
    else if (fxo_selection3 == 2) {
        if (fxo_selection2 == 0) {
            precise float4 fxo_shader_fxo_precise_7079 = asfloat(r0.xyzx) * float4(g_emissionParams.x, g_emissionParams.y, g_emissionParams.z, g_emissionParams.w).xxxx;
            o4.xyz = (fxo_shader_fxo_precise_7079).xyz;
        }
        else {
            if (fxo_selection1 == 0 || fxo_selection1 == 1 || fxo_selection1 == 2) {
                precise float4 fxo_shader_fxo_precise_7476 = asfloat(r0.xyzx) * float4(g_emissionParams.x, g_emissionParams.y, g_emissionParams.z, g_emissionParams.w).xxxx;
                o4.xyz = (fxo_shader_fxo_precise_7476).xyz;
            }
            else {
                precise float4 fxo_shader_fxo_precise_7079 = asfloat(r0.xyzx) * float4(g_emissionParams.x, g_emissionParams.y, g_emissionParams.z, g_emissionParams.w).xxxx;
                o4.xyz = (fxo_shader_fxo_precise_7079).xyz;
            }
        }
    }
    else {
        if (fxo_selection2 == 0) {
            precise float4 fxo_shader_fxo_precise_7134 = asfloat(r0.xyzx) * float4(g_emissionParams.x, g_emissionParams.y, g_emissionParams.z, g_emissionParams.w).xxxx;
            o4.xyz = (fxo_shader_fxo_precise_7134).xyz;
        }
        else {
            if (fxo_selection1 == 0 || fxo_selection1 == 1 || fxo_selection1 == 2) {
                precise float4 fxo_shader_fxo_precise_7531 = asfloat(r0.xyzx) * float4(g_emissionParams.x, g_emissionParams.y, g_emissionParams.z, g_emissionParams.w).xxxx;
                o4.xyz = (fxo_shader_fxo_precise_7531).xyz;
            }
            else {
                precise float4 fxo_shader_fxo_precise_7134 = asfloat(r0.xyzx) * float4(g_emissionParams.x, g_emissionParams.y, g_emissionParams.z, g_emissionParams.w).xxxx;
                o4.xyz = (fxo_shader_fxo_precise_7134).xyz;
            }
        }
    }
    o4.w = (asfloat(r0.wwww)).w;
    output.sv_target0 = o0.xyzw;
    output.sv_target1 = o1.xyzw;
    output.sv_target2 = o2.xyzw;
    output.sv_target3 = o3.xyzw;
    output.sv_target4 = o4.xyzw;
    return output;
}

VS_OUTPUT fxo_entry2(VS_INPUT_1 input, uniform bool fxo_selection0)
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
    float4 fxo_shader_fxo_cb_0[77];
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
    fxo_shader_fxo_cb_0[73] = float4(asfloat(alphaReference), 0.0f, 0.0f, 0.0f);
    fxo_shader_fxo_cb_0[74] = float4(g_emissionParams.x, g_emissionParams.y, g_emissionParams.z, g_emissionParams.w);
    fxo_shader_fxo_cb_0[75] = float4(asfloat((g_useNormalPackDXT1) ? 0xffffffffu : 0u), asfloat((g_enableAO) ? 0xffffffffu : 0u), g_alphaMulNormal, g_alphaMulAlbedo);
    fxo_shader_fxo_cb_0[76] = float4(g_alphaMulShading, g_distanceFade, asfloat((g_flipHor) ? 0xffffffffu : 0u), asfloat((g_flipVert) ? 0xffffffffu : 0u));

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
    precise float4 fxo_shader_fxo_precise_1650 = asfloat(r2.yyyy) * float4(g_jitteredViewProjMat[1][0], g_jitteredViewProjMat[1][1], g_jitteredViewProjMat[1][2], g_jitteredViewProjMat[1][3]).wwww;
    r0.z = asuint((fxo_shader_fxo_precise_1650)).z;
    precise float4 fxo_shader_fxo_precise_1879 = mad(asfloat(r2.xxxx), float4(g_jitteredViewProjMat[0][0], g_jitteredViewProjMat[0][1], g_jitteredViewProjMat[0][2], g_jitteredViewProjMat[0][3]).wwww, asfloat(r0.zzzz));
    r0.z = asuint((fxo_shader_fxo_precise_1879)).z;
    precise float4 fxo_shader_fxo_precise_2130 = mad(asfloat(r2.zzzz), float4(g_jitteredViewProjMat[2][0], g_jitteredViewProjMat[2][1], g_jitteredViewProjMat[2][2], g_jitteredViewProjMat[2][3]).wwww, asfloat(r0.zzzz));
    r0.z = asuint((fxo_shader_fxo_precise_2130)).z;
    precise float4 fxo_shader_fxo_precise_2381 = asfloat(r0.zzzz) + float4(g_jitteredViewProjMat[3][0], g_jitteredViewProjMat[3][1], g_jitteredViewProjMat[3][2], g_jitteredViewProjMat[3][3]).wwww;
    o5.w = (fxo_shader_fxo_precise_2381).w;
    r1.y = (asuint(v3.xxxx) >> ((8u).xxxx & 31u)).y;
    r1.z = (asuint(v3.xxxx) >> ((16u).xxxx & 31u)).z;
    r0.zw = (r1.yyyz & uint4(0u, 0u, 255u, 255u)).zw;
    r1.yz = asuint((float4(r0.zzwz))).yz;
    r0.z = (asuint(v3.xxxx) & (255u).xxxx).z;
    r1.x = asuint((float4(r0.zzzz))).x;
    precise float4 fxo_shader_fxo_precise_2891 = mad(asfloat(r1.xyzx), float4(0.007874016f, 0.007874016f, 0.007874016f, 0.0f), float4(-1.0f, -1.0f, -1.0f, 0.0f));
    r1.xyz = asuint((fxo_shader_fxo_precise_2891)).xyz;
    r3.x = asuint((dot(fxo_shader_fxo_cb_0[(9 + asuint((asfloat(r0.xxxx)).x))].xyzx.xyz, asfloat(r1.xyzx).xyz).xxxx)).x;
    r3.y = asuint((dot(fxo_shader_fxo_cb_0[(10 + asuint((asfloat(r0.xxxx)).x))].xyzx.xyz, asfloat(r1.xyzx).xyz).xxxx)).y;
    r3.z = asuint((dot(fxo_shader_fxo_cb_0[(11 + asuint((asfloat(r0.xxxx)).x))].xyzx.xyz, asfloat(r1.xyzx).xyz).xxxx)).z;
    r0.z = asuint((dot(asfloat(r3.xyzx).xyz, asfloat(r3.xyzx).xyz).xxxx)).z;
    r0.z = asuint((rsqrt(asfloat(r0.zzzz)))).z;
    precise float4 fxo_shader_fxo_precise_3523 = asfloat(r0.zzzz) * asfloat(r3.xyzx);
    o2.xyz = (fxo_shader_fxo_precise_3523).xyz;
    r1.y = (asuint(v2.xxxx) >> ((8u).xxxx & 31u)).y;
    r1.z = (asuint(v2.xxxx) >> ((16u).xxxx & 31u)).z;
    r0.zw = (r1.yyyz & uint4(0u, 0u, 255u, 255u)).zw;
    r1.yz = asuint((float4(r0.zzwz))).yz;
    r0.z = (asuint(v2.xxxx) & (255u).xxxx).z;
    r1.x = asuint((float4(r0.zzzz))).x;
    precise float4 fxo_shader_fxo_precise_3926 = mad(asfloat(r1.xyzx), float4(0.007874016f, 0.007874016f, 0.007874016f, 0.0f), float4(-1.0f, -1.0f, -1.0f, 0.0f));
    r1.xyz = asuint((fxo_shader_fxo_precise_3926)).xyz;
    r3.x = asuint((dot(fxo_shader_fxo_cb_0[(9 + asuint((asfloat(r0.xxxx)).x))].xyzx.xyz, asfloat(r1.xyzx).xyz).xxxx)).x;
    r3.y = asuint((dot(fxo_shader_fxo_cb_0[(10 + asuint((asfloat(r0.xxxx)).x))].xyzx.xyz, asfloat(r1.xyzx).xyz).xxxx)).y;
    r3.z = asuint((dot(fxo_shader_fxo_cb_0[(11 + asuint((asfloat(r0.xxxx)).x))].xyzx.xyz, asfloat(r1.xyzx).xyz).xxxx)).z;
    r0.x = asuint((dot(asfloat(r3.xyzx).xyz, asfloat(r3.xyzx).xyz).xxxx)).x;
    r0.x = asuint((rsqrt(asfloat(r0.xxxx)))).x;
    precise float4 fxo_shader_fxo_precise_4558 = asfloat(r0.xxxx) * asfloat(r3.xyzx);
    o3.xyz = (fxo_shader_fxo_precise_4558).xyz;
    if (asuint((float4(g_sunVisibility, asfloat(g_lightingQuality), asfloat((g_writeGBufferVelocityBranch) ? 0xffffffffu : 0u), asfloat((g_decalsBufferEnable) ? 0xffffffffu : 0u)).zzzz).x) != 0u) {
        precise float4 fxo_shader_fxo_precise_4870 = asfloat(r2.yyyy) * float4(g_reprojectionMat[1][0], g_reprojectionMat[1][1], g_reprojectionMat[1][2], g_reprojectionMat[1][3]).xxyw;
        r0.xzw = asuint((fxo_shader_fxo_precise_4870)).xzw;
        precise float4 fxo_shader_fxo_precise_5095 = mad(asfloat(r2.xxxx), float4(g_reprojectionMat[0][0], g_reprojectionMat[0][1], g_reprojectionMat[0][2], g_reprojectionMat[0][3]).xxyw, asfloat(r0.xxzw));
        r0.xzw = asuint((fxo_shader_fxo_precise_5095)).xzw;
        precise float4 fxo_shader_fxo_precise_5342 = mad(asfloat(r2.zzzz), float4(g_reprojectionMat[2][0], g_reprojectionMat[2][1], g_reprojectionMat[2][2], g_reprojectionMat[2][3]).xxyw, asfloat(r0.xxzw));
        r0.xzw = asuint((fxo_shader_fxo_precise_5342)).xzw;
        precise float4 fxo_shader_fxo_precise_5589 = asfloat(r0.xzwx) + float4(g_reprojectionMat[3][0], g_reprojectionMat[3][1], g_reprojectionMat[3][2], g_reprojectionMat[3][3]).xywx;
        o6.xyz = (fxo_shader_fxo_precise_5589).xyz;
    }
    else {
        o6.xyz = (float4(0.0f, 0.0f, 0.0f, 0.0f)).xyz;
    }
    o6.w = asfloat((r0.yyyy & (1065353216u).xxxx)).w;
    precise float4 fxo_shader_fxo_precise_5938 = asfloat(r2.yyyy) * float4(g_viewMat[1][0], g_viewMat[1][1], g_viewMat[1][2], g_viewMat[1][3]).xyzw;
    r0.xyzw = asuint((fxo_shader_fxo_precise_5938)).xyzw;
    precise float4 fxo_shader_fxo_precise_6125 = mad(asfloat(r2.xxxx), float4(g_viewMat[0][0], g_viewMat[0][1], g_viewMat[0][2], g_viewMat[0][3]).xyzw, asfloat(r0.xyzw));
    r0.xyzw = asuint((fxo_shader_fxo_precise_6125)).xyzw;
    precise float4 fxo_shader_fxo_precise_6334 = mad(asfloat(r2.zzzz), float4(g_viewMat[2][0], g_viewMat[2][1], g_viewMat[2][2], g_viewMat[2][3]).xyzw, asfloat(r0.xyzw));
    r0.xyzw = asuint((fxo_shader_fxo_precise_6334)).xyzw;
    precise float4 fxo_shader_fxo_precise_6543 = asfloat(r0.xyzw) + float4(g_viewMat[3][0], g_viewMat[3][1], g_viewMat[3][2], g_viewMat[3][3]).xyzw;
    r0.xyzw = asuint((fxo_shader_fxo_precise_6543)).xyzw;
    r1.x = asuint((float4(g_jitteredProjMat[0][0], g_jitteredProjMat[0][1], g_jitteredProjMat[0][2], g_jitteredProjMat[0][3]).xxxx)).x;
    r1.y = asuint((float4(g_jitteredProjMat[1][0], g_jitteredProjMat[1][1], g_jitteredProjMat[1][2], g_jitteredProjMat[1][3]).xxxx)).y;
    r1.z = asuint((float4(g_jitteredProjMat[2][0], g_jitteredProjMat[2][1], g_jitteredProjMat[2][2], g_jitteredProjMat[2][3]).xxxx)).z;
    r1.w = asuint((float4(g_jitteredProjMat[3][0], g_jitteredProjMat[3][1], g_jitteredProjMat[3][2], g_jitteredProjMat[3][3]).xxxx)).w;
    o0.x = (dot(asfloat(r0.xyzw).xyzw, asfloat(r1.xyzw).xyzw).xxxx).x;
    r1.x = asuint((float4(g_jitteredProjMat[0][0], g_jitteredProjMat[0][1], g_jitteredProjMat[0][2], g_jitteredProjMat[0][3]).yyyy)).x;
    r1.y = asuint((float4(g_jitteredProjMat[1][0], g_jitteredProjMat[1][1], g_jitteredProjMat[1][2], g_jitteredProjMat[1][3]).yyyy)).y;
    r1.z = asuint((float4(g_jitteredProjMat[2][0], g_jitteredProjMat[2][1], g_jitteredProjMat[2][2], g_jitteredProjMat[2][3]).yyyy)).z;
    r1.w = asuint((float4(g_jitteredProjMat[3][0], g_jitteredProjMat[3][1], g_jitteredProjMat[3][2], g_jitteredProjMat[3][3]).yyyy)).w;
    o0.y = (dot(asfloat(r0.xyzw).xyzw, asfloat(r1.xyzw).xyzw).xxxx).y;
    r1.x = asuint((float4(g_jitteredProjMat[0][0], g_jitteredProjMat[0][1], g_jitteredProjMat[0][2], g_jitteredProjMat[0][3]).zzzz)).x;
    r1.y = asuint((float4(g_jitteredProjMat[1][0], g_jitteredProjMat[1][1], g_jitteredProjMat[1][2], g_jitteredProjMat[1][3]).zzzz)).y;
    if (fxo_selection0 == true) {
        precise float4 fxo_shader_fxo_precise_8232 = float4(g_jitteredProjMat[2][0], g_jitteredProjMat[2][1], g_jitteredProjMat[2][2], g_jitteredProjMat[2][3]).zzzz + (1e-04f).xxxx;
        r1.z = asuint((fxo_shader_fxo_precise_8232)).z;
    }
    else {
        precise float4 fxo_shader_fxo_precise_8232 = float4(g_jitteredProjMat[2][0], g_jitteredProjMat[2][1], g_jitteredProjMat[2][2], g_jitteredProjMat[2][3]).zzzz + (-1e-04f).xxxx;
        r1.z = asuint((fxo_shader_fxo_precise_8232)).z;
    }
    r1.w = asuint((float4(g_jitteredProjMat[3][0], g_jitteredProjMat[3][1], g_jitteredProjMat[3][2], g_jitteredProjMat[3][3]).zzzz)).w;
    o0.z = (dot(asfloat(r0.xyzw).xyzw, asfloat(r1.xyzw).xyzw).xxxx).z;
    r1.x = asuint((float4(g_jitteredProjMat[0][0], g_jitteredProjMat[0][1], g_jitteredProjMat[0][2], g_jitteredProjMat[0][3]).wwww)).x;
    r1.y = asuint((float4(g_jitteredProjMat[1][0], g_jitteredProjMat[1][1], g_jitteredProjMat[1][2], g_jitteredProjMat[1][3]).wwww)).y;
    r1.z = asuint((float4(g_jitteredProjMat[2][0], g_jitteredProjMat[2][1], g_jitteredProjMat[2][2], g_jitteredProjMat[2][3]).wwww)).z;
    r1.w = asuint((float4(g_jitteredProjMat[3][0], g_jitteredProjMat[3][1], g_jitteredProjMat[3][2], g_jitteredProjMat[3][3]).wwww)).w;
    o0.w = (dot(asfloat(r0.xyzw).xyzw, asfloat(r1.xyzw).xyzw).xxxx).w;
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

technique PostOpaque < int renderType = 0; int channelType = 2; int skinned = 0; int instanced = 0; int dualUV = 0; >
{
    pass Main
    {
        RenderState = RenderState
        {
            BlendEnable = true;
            SrcBlend = SRC_ALPHA;
            DestBlend = INV_SRC_ALPHA;
            BlendOp = ADD;
            SrcBlendAlpha = ONE;
            DestBlendAlpha = INV_SRC_ALPHA;
            BlendOpAlpha = ADD;
            DepthAccess = READ;
            DepthBias = 0.0;
            SlopeScaledDepthBias = 0.0;
            DepthFunc = ((g_reverseDepthEnable) ? GEQUAL : LEQUAL);
            CullMode = ((g_doubleSided) ? NONE : CCW);
            FillMode = ((g_useWireFrame) ? WIREFRAME : SOLID);
            StencilFunc = LESS;
            StencilFail = KEEP;
            StencilDepthFail = KEEP;
            StencilPass = REPLACE;
            StencilRef = 1;
            StencilMask = 128;
            StencilWriteMask = 15;
            ColorWriteMask0 = RED | GREEN;
            ColorWriteMask1 = ((g_lodQuality == 0) ? ALL : ((g_lodQuality == 1) ? ALL : ((g_lodQuality == 2) ? ALL : RED | GREEN | BLUE)));
            ColorWriteMask2 = RED | GREEN | BLUE;
            ColorWriteMask3 = ((g_lodQuality == 0) ? RED | ALPHA : ((g_lodQuality == 1) ? RED | ALPHA : ((g_lodQuality == 2) ? RED | ALPHA : NONE)));
            ColorWriteMask4 = RED | GREEN | BLUE;
            MultisampleEnable = false;
            AlphaToCoverage = false;
        };
        VertexShader = compile vs_4_0 fxo_entry0(g_reverseDepthEnable);
        PixelShader = compile ps_4_0 fxo_entry1(alphaTestEnable, g_lodQuality, g_type, g_vertexColorMode);
    }
}

technique PostOpaqueInstanced < int renderType = 0; int channelType = 2; int skinned = 0; int instanced = 1; int dualUV = 0; >
{
    pass Main
    {
        RenderState = RenderState
        {
            BlendEnable = true;
            SrcBlend = SRC_ALPHA;
            DestBlend = INV_SRC_ALPHA;
            BlendOp = ADD;
            SrcBlendAlpha = ONE;
            DestBlendAlpha = INV_SRC_ALPHA;
            BlendOpAlpha = ADD;
            DepthAccess = READ;
            DepthBias = 0.0;
            SlopeScaledDepthBias = 0.0;
            DepthFunc = ((g_reverseDepthEnable) ? GEQUAL : LEQUAL);
            CullMode = ((g_doubleSided) ? NONE : CCW);
            FillMode = ((g_useWireFrame) ? WIREFRAME : SOLID);
            StencilFunc = LESS;
            StencilFail = KEEP;
            StencilDepthFail = KEEP;
            StencilPass = REPLACE;
            StencilRef = 1;
            StencilMask = 128;
            StencilWriteMask = 15;
            ColorWriteMask0 = RED | GREEN;
            ColorWriteMask1 = ((g_lodQuality == 0) ? ALL : ((g_lodQuality == 1) ? ALL : ((g_lodQuality == 2) ? ALL : RED | GREEN | BLUE)));
            ColorWriteMask2 = RED | GREEN | BLUE;
            ColorWriteMask3 = ((g_lodQuality == 0) ? RED | ALPHA : ((g_lodQuality == 1) ? RED | ALPHA : ((g_lodQuality == 2) ? RED | ALPHA : NONE)));
            ColorWriteMask4 = RED | GREEN | BLUE;
            MultisampleEnable = false;
            AlphaToCoverage = false;
        };
        VertexShader = compile vs_4_0 fxo_entry2(g_reverseDepthEnable);
        PixelShader = compile ps_4_0 fxo_entry1(alphaTestEnable, g_lodQuality, g_type, g_vertexColorMode);
    }
}

