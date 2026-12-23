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
float g_edgeDrawerData < int exposedRuntime = 1; >;
float g_ditherCoeff < int exposed = 1; string Name = "Dithering coefficient"; string GroupName = "Dithering"; float4 range = {0, 100, 1, 1}; >;
bool g_enableVisTunnel < int exposed = 0; string name = "Enable Visibility Tunnel"; string groupName = "Visibility Tunnel"; >;
int alphaReference < int exposed = 1; string name = "Reference Value"; string desc = "The alpha value cut-off value"; string groupName = "Material Settings.Alpha Test"; float4 range = {0, 255, 1, 0}; >;
bool g_useNormalPackDXT1 < int exposed = 1; string name = "Use Normal Map DXT1"; string groupName = "Material Settings.Params"; >;
bool g_enableAO < int exposed = 1; string name = "Use AO"; string desc = "Use baked AO: r - baked AO, g - gloss, b - metallic"; string groupName = "Material Settings.Params"; >;
bool g_applyScreenSpaceMorphing < int exposed = 1; string name = "Apply screen space morphing"; string desc = "Apply screen space morphing for lod transition"; string groupName = "Material Settings.Params"; >;
bool g_enableTransmission < int exposed = 1; string name = "Use Transmission"; string groupName = "Material Settings.Params"; >;
float4 g_vertexAnimationParams < int exposed = 1; string xName = "Vertex Animation Branch Amplitude"; string yName = "Vertex Animation Leaf Amplitude"; string groupName = "Material Settings.Vertex Animation"; >;
bool g_enableTerrainBlending < int exposed = 1; string name = "Terrain Blending"; >;
float4 g_tintColor < int exposed = 1; string name = "Tint Color"; string groupName = "Material Settings.Shading"; string control = "ColorPicker"; string alphaMode = "None"; >;
bool g_useTintColor < int exposed = 1; string name = "Tint Color Enable"; string groupName = "Material Settings.Shading"; >;
float4 g_albedoConversions < int exposed = 1; string name = "Albedo conversion params"; string desc = "To convert albedo"; string groupName = "Material Settings.Conversion Params"; float4 range = {0, 10, 0.001, 3}; >;
float4 g_glossConversions < int exposed = 1; string name = "Gloss conversion params"; string desc = "To convert gloss"; string groupName = "Material Settings.Conversion Params"; float4 range = {0, 10, 0.001, 3}; >;
float4 g_metallicConversions < int exposed = 1; string name = "Metallic conversion params"; string desc = "To convert metallic"; string groupName = "Material Settings.Conversion Params"; float4 range = {0, 10, 0.001, 3}; >;
float g_alpha < int exposed = 1; string name = "Alpha"; >;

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
selection int g_edgeDrawerMode < int exposedRuntime = 1; > = 0 : [0, 1, 2, 4];
selection bool g_stencilUsageTerrain = true : [true, false];
selection bool g_useBias < int exposed = 1; > = false : [true, false];
selection bool alphaTestEnable < int exposed = 1; string name = "Enable"; string desc = "Whether an alpha test should be performed"; string groupName = "Material Settings.Alpha Test"; > = false : [true, false];

Texture2D g_GBufferChannel0 : GBufferChannel0;
Texture2D g_GBufferChannel1 : GBufferChannel1;
Texture2D g_GBufferChannel2 : GBufferChannel2;
Texture2D g_GBufferChannel3 : GBufferChannel3;
Texture2D g_GBufferChannel4 : GBufferChannel4;
TextureCube g_PMREM : PMREM;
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
Texture2D specularMap < int exposed = 1; string name = "Specular Map"; string desc = "The specular map for the material"; string groupName = "Texture Maps"; >;
Texture2DArray g_textureAtlasBC1;
Texture2DArray g_textureAtlasBC3;
Texture2DArray g_textureAtlasBC7;
Texture2DArray g_textureAtlasRGBA8;
Texture2D g_detailTexture;
Texture2D diffuseMap < int exposed = 1; string name = "Albedo Map"; string desc = "The albedo map for the material"; string groupName = "Texture Maps"; string fileFilter = "*_AM.png;*_AM.tga;*_AM.dds;*_BAM.dds"; >;
Texture2D normalMap < int exposed = 1; string name = "Normal Map"; string desc = "The normal map for the material"; string groupName = "Texture Maps"; string autoValue = "{diffuseMap}_ANM;{diffuseMap}_NM"; string fileFilter = "*_ANM.png;*_ANM.tga;*_ANM.dds;*_BANM.dds;*_NM.tga"; >;
Texture2D metallicGlossMap < int exposed = 1; string name = "Metallic and Gloss Map"; string desc = "The metallic and gloss map for the material"; string groupName = "Texture Maps"; string fileFilter = "*_GMM.png;*_GMM.tga;*_GMM.dds;*_BGMM.dds"; string autoValue = "{diffuseMap}_GMM"; >;

SamplerState g_PMREMSml_shared {
        AddressU = CLAMP;
        AddressV = CLAMP;
        AddressW = CLAMP;
        MinFilter = LINEAR;
        MagFilter = LINEAR;
        MipFilter = LINEAR;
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

sampler g_EnvBRDFLutSampler = sampler_state
{
    Texture = g_EnvBRDFLut;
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

struct VS_OUTPUT_1
{
    float4 sv_position0 : SV_Position0;
};

struct PS_OUTPUT_1
{
    float sv_target0 : SV_Target0;
};

struct VS_OUTPUT_2
{
    float4 sv_position0 : SV_Position0;
    float2 texcoord0 : TEXCOORD0;
    float4 texcoord1 : TEXCOORD1;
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
    float2 texcoord0 : TEXCOORD0;
    float4 color0 : COLOR0;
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

PS_OUTPUT fxo_entry1(VS_OUTPUT input, uniform bool fxo_selection0)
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
    uint4 r6 = 0u;

    v0.xyzw = input.sv_position0;
    v1.xy = input.texcoord0;
    v2.xyz = input.texcoord1;
    v3.xyz = input.texcoord2;
    v4.xyz = input.texcoord3;
    v5.xyz = input.texcoord4;
    v6.xyzw = input.texcoord5;
    if (fxo_selection0 == true) {

        r0.x = asuint((float4(asint(asuint(float4(g_edgeDrawerData, g_ditherCoeff, asfloat((g_enableVisTunnel) ? 0xffffffffu : 0u), asfloat(alphaReference)).wwww))))).x;
        r1.xyzw = asuint((tex2D(albedoSmlSampler, v1.xyxx.xy).xyzw)).xyzw;
        precise float4 fxo_shader_fxo_precise_237 = mad((-asfloat(r0.xxxx)), (0.003921569f).xxxx, asfloat(r1.wwww));
        r0.x = asuint((fxo_shader_fxo_precise_237)).x;
        r0.x = asuint((asfloat((asfloat(r0.xxxx) < (0.0f).xxxx) ? 0xffffffffu : 0u))).x;
        if (asuint((asfloat(r0.xxxx)).x) != 0u) {
            discard;
        }
        r0.xyz = asuint((log2(asfloat(r1.xyzx)))).xyz;
        precise float4 fxo_shader_fxo_precise_576 = asfloat(r0.xyzx) * float4(g_albedoConversions.x, g_albedoConversions.y, g_albedoConversions.z, g_albedoConversions.w).zzzz;
        r0.xyz = asuint((fxo_shader_fxo_precise_576)).xyz;
        r0.xyz = asuint((exp2(asfloat(r0.xyzx)))).xyz;
        precise float4 fxo_shader_fxo_precise_834 = mad(float4(g_albedoConversions.x, g_albedoConversions.y, g_albedoConversions.z, g_albedoConversions.w).yyyy, asfloat(r0.xyzx), float4(g_albedoConversions.x, g_albedoConversions.y, g_albedoConversions.z, g_albedoConversions.w).xxxx);
        r0.xyz = asuint((fxo_shader_fxo_precise_834)).xyz;
        r0.w = asuint((dot(asfloat(r0.xyzx).xyz, float4(0.2125f, 0.7154f, 0.0721f, 0.0f).xyz).xxxx)).w;
        precise float4 fxo_shader_fxo_precise_1237 = (-asfloat(r0.xyzx)) + asfloat(r0.wwww);
        r2.xyz = asuint((fxo_shader_fxo_precise_1237)).xyz;
        precise float4 fxo_shader_fxo_precise_1362 = mad((-float4(g_albedoConversions.x, g_albedoConversions.y, g_albedoConversions.z, g_albedoConversions.w).wwww), asfloat(r2.xyzx), asfloat(r0.xyzx));
        r0.xyz = asuint((fxo_shader_fxo_precise_1362)).xyz;
        r0.xyz = asuint((max(asfloat(r0.xyzx), float4(0.0f, 0.0f, 0.0f, 0.0f)))).xyz;
        r0.xyz = asuint((log2(asfloat(r0.xyzx)))).xyz;
        precise float4 fxo_shader_fxo_precise_1725 = asfloat(r0.xyzx) * float4(g_gammaCorrection.x, g_gammaCorrection.y, g_gammaCorrection.z, g_gammaCorrection.w).xxxx;
        r0.xyz = asuint((fxo_shader_fxo_precise_1725)).xyz;
        r0.xyz = asuint((exp2(asfloat(r0.xyzx)))).xyz;
        precise float4 fxo_shader_fxo_precise_1977 = asfloat(r0.xxxx) + (0.004f).xxxx;
        r0.w = asuint((fxo_shader_fxo_precise_1977)).w;
        precise float4 fxo_shader_fxo_precise_2090 = asfloat(r0.xyzx) / asfloat(r0.wwww);
        r2.xyz = asuint((fxo_shader_fxo_precise_2090)).xyz;
        precise float4 fxo_shader_fxo_precise_2212 = asfloat(r2.xyzx) + float4(-1.0f, -1.0f, -1.0f, 0.0f);
        r2.xyz = asuint((fxo_shader_fxo_precise_2212)).xyz;
        precise float4 fxo_shader_fxo_precise_2348 = asfloat(r1.yyyy) + asfloat(r1.xxxx);
        r0.w = asuint((fxo_shader_fxo_precise_2348)).w;
        precise float4 fxo_shader_fxo_precise_2466 = asfloat(r1.zzzz) + asfloat(r0.wwww);
        r0.w = asuint((fxo_shader_fxo_precise_2466)).w;
        precise float4 fxo_shader_fxo_precise_2584 = asfloat(r1.wwww) * float4(g_alpha, 0.0f, 0.0f, 0.0f).xxxx;
        o0.w = (fxo_shader_fxo_precise_2584).w;
        precise float4 fxo_shader_fxo_precise_2716 = saturate(asfloat(r0.wwww) * float4(g_metallicConversions.x, g_metallicConversions.y, g_metallicConversions.z, g_metallicConversions.w).wwww);
        r0.w = asuint((fxo_shader_fxo_precise_2716)).w;
        r0.w = asuint((log2(asfloat(r0.wwww)))).w;
        precise float4 fxo_shader_fxo_precise_2986 = asfloat(r0.wwww) * float4(g_glossConversions.x, g_glossConversions.y, g_glossConversions.z, g_glossConversions.w).wwww;
        r0.w = asuint((fxo_shader_fxo_precise_2986)).w;
        r0.w = asuint((exp2(asfloat(r0.wwww)))).w;
        r1.x = asuint((saturate(float4(g_metallicConversions.x, g_metallicConversions.y, g_metallicConversions.z, g_metallicConversions.w).xxxx))).x;
        r1.x = asuint((log2(asfloat(r1.xxxx)))).x;
        precise float4 fxo_shader_fxo_precise_3427 = asfloat(r1.xxxx) * (0.45f).xxxx;
        r1.x = asuint((fxo_shader_fxo_precise_3427)).x;
        r1.x = asuint((exp2(asfloat(r1.xxxx)))).x;
        precise float4 fxo_shader_fxo_precise_3587 = asfloat(r0.wwww) * asfloat(r1.xxxx);
        r0.w = asuint((fxo_shader_fxo_precise_3587)).w;
        precise float4 fxo_shader_fxo_precise_3705 = asfloat(r0.wwww) * asfloat(r0.wwww);
        r1.x = asuint((fxo_shader_fxo_precise_3705)).x;
        precise float4 fxo_shader_fxo_precise_3823 = asfloat(r1.xxxx) * (3.2f).xxxx;
        r1.x = asuint((fxo_shader_fxo_precise_3823)).x;
        r1.x = asuint((min(asfloat(r1.xxxx), (1.0f).xxxx))).x;
        precise float4 fxo_shader_fxo_precise_3995 = mad(asfloat(r1.xxxx), asfloat(r2.xxyz), float4(0.0f, 1.0f, 1.0f, 1.0f));
        r1.yzw = asuint((fxo_shader_fxo_precise_3995)).yzw;
        precise float4 fxo_shader_fxo_precise_4153 = asfloat(r0.wwww) * asfloat(r1.yzwy);
        r2.xyz = asuint((fxo_shader_fxo_precise_4153)).xyz;
        precise float4 fxo_shader_fxo_precise_4275 = mad((-asfloat(r0.wwww)), asfloat(r1.yzwy), float4(1.0f, 1.0f, 1.0f, 0.0f));
        r3.xyz = asuint((fxo_shader_fxo_precise_4275)).xyz;
        precise float4 fxo_shader_fxo_precise_4436 = (-v5.xyzx) + float4(g_cameraPos.x, g_cameraPos.y, g_cameraPos.z, g_cameraPos.w).xyzx;
        r4.xyz = asuint((fxo_shader_fxo_precise_4436)).xyz;
        r2.w = asuint((dot(asfloat(r4.xyzx).xyz, asfloat(r4.xyzx).xyz).xxxx)).w;
        r2.w = asuint((rsqrt(asfloat(r2.wwww)))).w;
        precise float4 fxo_shader_fxo_precise_4732 = mad(asfloat(r4.xyzx), asfloat(r2.wwww), (-float4(g_sunLight.m_dir.x, g_sunLight.m_dir.y, g_sunLight.m_dir.z, 0.0f).xyzx));
        r5.xyz = asuint((fxo_shader_fxo_precise_4732)).xyz;
        precise float4 fxo_shader_fxo_precise_4940 = asfloat(r2.wwww) * asfloat(r4.xyzx);
        r4.xyz = asuint((fxo_shader_fxo_precise_4940)).xyz;
        r2.w = asuint((dot(asfloat(r5.xyzx).xyz, asfloat(r5.xyzx).xyz).xxxx)).w;
        r2.w = asuint((rsqrt(asfloat(r2.wwww)))).w;
        precise float4 fxo_shader_fxo_precise_5187 = asfloat(r2.wwww) * asfloat(r5.xyzx);
        r5.xyz = asuint((fxo_shader_fxo_precise_5187)).xyz;
        r2.w = asuint((dot((-float4(g_sunLight.m_dir.x, g_sunLight.m_dir.y, g_sunLight.m_dir.z, 0.0f).xyzx).xyz, asfloat(r5.xyzx).xyz).xxxx)).w;
        r3.w = asuint((saturate(dot(v2.xyzx.xyz, asfloat(r5.xyzx).xyz).xxxx))).w;
        precise float4 fxo_shader_fxo_precise_5528 = mad(asfloat(r2.wwww), (-5.55473f).xxxx, (-6.98316f).xxxx);
        r4.w = asuint((fxo_shader_fxo_precise_5528)).w;
        precise float4 fxo_shader_fxo_precise_5658 = asfloat(r2.wwww) * asfloat(r4.wwww);
        r4.w = asuint((fxo_shader_fxo_precise_5658)).w;
        precise float4 fxo_shader_fxo_precise_5776 = asfloat(r2.wwww) * asfloat(r2.wwww);
        r2.w = asuint((fxo_shader_fxo_precise_5776)).w;
        r4.w = asuint((exp2(asfloat(r4.wwww)))).w;
        precise float4 fxo_shader_fxo_precise_5941 = mad(asfloat(r3.xyzx), asfloat(r4.wwww), asfloat(r2.xyzx));
        r2.xyz = asuint((fxo_shader_fxo_precise_5941)).xyz;
        precise float4 fxo_shader_fxo_precise_6085 = asfloat(r0.wwww) * (50.0f).xxxx;
        r3.x = asuint((fxo_shader_fxo_precise_6085)).x;
        r3.y = asuint((log2(float4(g_glossConversions.x, g_glossConversions.y, g_glossConversions.z, g_glossConversions.w).xxxx))).y;
        precise float4 fxo_shader_fxo_precise_6328 = asfloat(r3.yyyy) * (0.625f).xxxx;
        r3.y = asuint((fxo_shader_fxo_precise_6328)).y;
        r3.y = asuint((exp2(asfloat(r3.yyyy)))).y;
        precise float4 fxo_shader_fxo_precise_6488 = mad((-asfloat(r3.yyyy)), (1.3f).xxxx, (0.3f).xxxx);
        r3.z = asuint((fxo_shader_fxo_precise_6488)).z;
        r3.z = asuint((max(asfloat(r3.zzzz), (0.0f).xxxx))).z;
        precise float4 fxo_shader_fxo_precise_6680 = mad((-asfloat(r3.yyyy)), asfloat(r3.yyyy), (1.0f).xxxx);
        r5.x = asuint((fxo_shader_fxo_precise_6680)).x;
        precise float4 fxo_shader_fxo_precise_6818 = asfloat(r3.yyyy) * (1.35f).xxxx;
        r3.y = asuint((fxo_shader_fxo_precise_6818)).y;
        r3.xy = asuint((min(asfloat(r3.xyxx), float4(1.0f, 1.0f, 0.0f, 0.0f)))).xy;
        precise float4 fxo_shader_fxo_precise_7011 = mad(asfloat(r5.xxxx), asfloat(r5.xxxx), asfloat(r3.zzzz));
        r3.z = asuint((fxo_shader_fxo_precise_7011)).z;
        r4.w = asuint((max(asfloat(r3.zzzz), (0.01597927f).xxxx))).w;
        precise float4 fxo_shader_fxo_precise_7210 = asfloat(r4.wwww) * asfloat(r4.wwww);
        r4.w = asuint((fxo_shader_fxo_precise_7210)).w;
        precise float4 fxo_shader_fxo_precise_7328 = asfloat(r4.wwww) * asfloat(r4.wwww);
        r4.w = asuint((fxo_shader_fxo_precise_7328)).w;
        precise float4 fxo_shader_fxo_precise_7446 = mad(asfloat(r3.wwww), asfloat(r4.wwww), (-asfloat(r3.wwww)));
        r5.w = asuint((fxo_shader_fxo_precise_7446)).w;
        precise float4 fxo_shader_fxo_precise_7589 = mad(asfloat(r5.wwww), asfloat(r3.wwww), (1.0f).xxxx);
        r3.w = asuint((fxo_shader_fxo_precise_7589)).w;
        precise float4 fxo_shader_fxo_precise_7724 = asfloat(r3.wwww) * asfloat(r3.wwww);
        r3.w = asuint((fxo_shader_fxo_precise_7724)).w;
        precise float4 fxo_shader_fxo_precise_7842 = asfloat(r3.wwww) * (3.1415925f).xxxx;
        r3.w = asuint((fxo_shader_fxo_precise_7842)).w;
        precise float4 fxo_shader_fxo_precise_7955 = asfloat(r4.wwww) / asfloat(r3.wwww);
        r3.w = asuint((fxo_shader_fxo_precise_7955)).w;
        precise float4 fxo_shader_fxo_precise_8073 = asfloat(r3.zzzz) * asfloat(r3.zzzz);
        r4.w = asuint((fxo_shader_fxo_precise_8073)).w;
        precise float4 fxo_shader_fxo_precise_8191 = asfloat(r2.wwww) * asfloat(r3.zzzz);
        r2.w = asuint((fxo_shader_fxo_precise_8191)).w;
        precise float4 fxo_shader_fxo_precise_8309 = mad(asfloat(r2.wwww), (2.5f).xxxx, (-1.0f).xxxx);
        r2.w = asuint((fxo_shader_fxo_precise_8309)).w;
        precise float4 fxo_shader_fxo_precise_8439 = asfloat(r4.wwww) * (0.5f).xxxx;
        r3.z = asuint((fxo_shader_fxo_precise_8439)).z;
        precise float4 fxo_shader_fxo_precise_8552 = mad((-asfloat(r4.wwww)), (0.5f).xxxx, (1.0f).xxxx);
        r4.w = asuint((fxo_shader_fxo_precise_8552)).w;
        r5.w = asuint((dot(asfloat(r4.xyzx).xyz, v2.xyzx.xyz).xxxx)).w;
        r5.y = asuint((abs(asfloat(r5.wwww)))).y;
        r5.z = asuint((saturate(dot(v2.xyzx.xyz, (-float4(g_sunLight.m_dir.x, g_sunLight.m_dir.y, g_sunLight.m_dir.z, 0.0f).xyzx).xyz).xxxx))).z;
        precise float4 fxo_shader_fxo_precise_8941 = mad(asfloat(r5.yzyy), asfloat(r4.wwww), asfloat(r3.zzzz));
        r6.xy = asuint((fxo_shader_fxo_precise_8941)).xy;
        precise float4 fxo_shader_fxo_precise_9083 = mad(asfloat(r6.xxxx), asfloat(r6.yyyy), (1.1755e-38f).xxxx);
        r3.z = asuint((fxo_shader_fxo_precise_9083)).z;
        precise float4 fxo_shader_fxo_precise_9218 = (0.25f).xxxx / asfloat(r3.zzzz);
        r3.z = asuint((fxo_shader_fxo_precise_9218)).z;
        precise float4 fxo_shader_fxo_precise_9331 = asfloat(r3.zzzz) * asfloat(r3.wwww);
        r3.z = asuint((fxo_shader_fxo_precise_9331)).z;
        precise float4 fxo_shader_fxo_precise_9449 = asfloat(r3.xxxx) * asfloat(r3.zzzz);
        r3.z = asuint((fxo_shader_fxo_precise_9449)).z;
        precise float4 fxo_shader_fxo_precise_9567 = asfloat(r2.xyzx) * asfloat(r3.zzzz);
        r2.xyz = asuint((fxo_shader_fxo_precise_9567)).xyz;
        precise float4 fxo_shader_fxo_precise_9689 = mad(asfloat(r5.yyyz), float4(0.0f, 0.0f, -5.55473f, -5.55473f), float4(0.0f, 0.0f, -6.98316f, -6.98316f));
        r3.zw = asuint((fxo_shader_fxo_precise_9689)).zw;
        precise float4 fxo_shader_fxo_precise_9859 = asfloat(r5.yyyz) * asfloat(r3.zzzw);
        r3.zw = asuint((fxo_shader_fxo_precise_9859)).zw;
        r3.zw = asuint((exp2(asfloat(r3.zzzw)))).zw;
        precise float4 fxo_shader_fxo_precise_10028 = mad(asfloat(r2.wwww), asfloat(r3.zzzw), float4(0.0f, 0.0f, 1.0f, 1.0f));
        r3.zw = asuint((fxo_shader_fxo_precise_10028)).zw;
        precise float4 fxo_shader_fxo_precise_10186 = asfloat(r3.wwww) * asfloat(r3.zzzz);
        r2.w = asuint((fxo_shader_fxo_precise_10186)).w;
        precise float4 fxo_shader_fxo_precise_10306 = asfloat(r2.wwww) * (0.3183099f).xxxx;
        r2.w = asuint((fxo_shader_fxo_precise_10306)).w;
        precise float4 fxo_shader_fxo_precise_10421 = (-asfloat(r1.xxxx)) + (1.0f).xxxx;
        r3.z = asuint((fxo_shader_fxo_precise_10421)).z;
        precise float4 fxo_shader_fxo_precise_10539 = asfloat(r2.wwww) * asfloat(r3.zzzz);
        r2.w = asuint((fxo_shader_fxo_precise_10539)).w;
        precise float4 fxo_shader_fxo_precise_10659 = asfloat(r5.zzzz) * asfloat(r2.xyzw);
        r2.xyzw = asuint((fxo_shader_fxo_precise_10659)).xyzw;
        precise float4 fxo_shader_fxo_precise_10785 = mad(asfloat(r0.xyzx), asfloat(r2.wwww), asfloat(r2.xyzx));
        r2.xyz = asuint((fxo_shader_fxo_precise_10785)).xyz;
        r2.w = asuint((dot((-asfloat(r4.xyzx)).xyz, v2.xyzx.xyz).xxxx)).w;
        precise float4 fxo_shader_fxo_precise_11002 = asfloat(r2.wwww) + asfloat(r2.wwww);
        r2.w = asuint((fxo_shader_fxo_precise_11002)).w;
        precise float4 fxo_shader_fxo_precise_11122 = mad(v2.xyzx, (-asfloat(r2.wwww)), (-asfloat(r4.xyzx)));
        r4.xyz = asuint((fxo_shader_fxo_precise_11122)).xyz;
        precise float4 fxo_shader_fxo_precise_11265 = asfloat(r4.xyzx) + (-v2.xyzx);
        r4.xyz = asuint((fxo_shader_fxo_precise_11265)).xyz;
        precise float4 fxo_shader_fxo_precise_11383 = mad(asfloat(r3.yyyy), asfloat(r4.xxyz), v2.xxyz);
        r3.yzw = asuint((fxo_shader_fxo_precise_11383)).yzw;
        precise float4 fxo_shader_fxo_precise_11520 = asfloat(r5.yyyy) + asfloat(r5.yyyy);
        r2.w = asuint((fxo_shader_fxo_precise_11520)).w;
        r4.xyzw = asuint((tex2Dlod(g_EnvBRDFLutSampler, float4(asfloat(r5.xyxx).xy, 0.0f, (0.0f).xxxx.x)).xyzw)).xyzw;
        precise float4 fxo_shader_fxo_precise_11755 = asfloat(r5.xxxx) * asfloat(r5.xxxx);
        r4.w = asuint((fxo_shader_fxo_precise_11755)).w;
        precise float4 fxo_shader_fxo_precise_11875 = mad(asfloat(r4.wwww), float4(g_PMREMMipsNumber.x, g_PMREMMipsNumber.y, g_PMREMMipsNumber.z, g_PMREMMipsNumber.w).xxxx, float4(g_PMREMMipsNumber.x, g_PMREMMipsNumber.y, g_PMREMMipsNumber.z, g_PMREMMipsNumber.w).yyyy);
        r4.w = asuint((fxo_shader_fxo_precise_11875)).w;
        r4.w = asuint((max(asfloat(r4.wwww), (0.0f).xxxx))).w;
    }
    else {

        r0.xyzw = asuint((tex2D(albedoSmlSampler, v1.xyxx.xy).xyzw)).xyzw;
        r1.xyz = asuint((log2(asfloat(r0.xyzx)))).xyz;
        precise float4 fxo_shader_fxo_precise_122 = asfloat(r1.xyzx) * float4(g_albedoConversions.x, g_albedoConversions.y, g_albedoConversions.z, g_albedoConversions.w).zzzz;
        r1.xyz = asuint((fxo_shader_fxo_precise_122)).xyz;
        r1.xyz = asuint((exp2(asfloat(r1.xyzx)))).xyz;
        precise float4 fxo_shader_fxo_precise_380 = mad(float4(g_albedoConversions.x, g_albedoConversions.y, g_albedoConversions.z, g_albedoConversions.w).yyyy, asfloat(r1.xyzx), float4(g_albedoConversions.x, g_albedoConversions.y, g_albedoConversions.z, g_albedoConversions.w).xxxx);
        r1.xyz = asuint((fxo_shader_fxo_precise_380)).xyz;
        r1.w = asuint((dot(asfloat(r1.xyzx).xyz, float4(0.2125f, 0.7154f, 0.0721f, 0.0f).xyz).xxxx)).w;
        precise float4 fxo_shader_fxo_precise_783 = (-asfloat(r1.xyzx)) + asfloat(r1.wwww);
        r2.xyz = asuint((fxo_shader_fxo_precise_783)).xyz;
        precise float4 fxo_shader_fxo_precise_906 = mad((-float4(g_albedoConversions.x, g_albedoConversions.y, g_albedoConversions.z, g_albedoConversions.w).wwww), asfloat(r2.xyzx), asfloat(r1.xyzx));
        r1.xyz = asuint((fxo_shader_fxo_precise_906)).xyz;
        r1.xyz = asuint((max(asfloat(r1.xyzx), float4(0.0f, 0.0f, 0.0f, 0.0f)))).xyz;
        r1.xyz = asuint((log2(asfloat(r1.xyzx)))).xyz;
        precise float4 fxo_shader_fxo_precise_1267 = asfloat(r1.xyzx) * float4(g_gammaCorrection.x, g_gammaCorrection.y, g_gammaCorrection.z, g_gammaCorrection.w).xxxx;
        r1.xyz = asuint((fxo_shader_fxo_precise_1267)).xyz;
        r1.xyz = asuint((exp2(asfloat(r1.xyzx)))).xyz;
        precise float4 fxo_shader_fxo_precise_1519 = asfloat(r1.xxxx) + (0.004f).xxxx;
        r1.w = asuint((fxo_shader_fxo_precise_1519)).w;
        precise float4 fxo_shader_fxo_precise_1631 = asfloat(r1.xyzx) / asfloat(r1.wwww);
        r2.xyz = asuint((fxo_shader_fxo_precise_1631)).xyz;
        precise float4 fxo_shader_fxo_precise_1753 = asfloat(r2.xyzx) + float4(-1.0f, -1.0f, -1.0f, 0.0f);
        r2.xyz = asuint((fxo_shader_fxo_precise_1753)).xyz;
        precise float4 fxo_shader_fxo_precise_1888 = asfloat(r0.yyyy) + asfloat(r0.xxxx);
        r0.x = asuint((fxo_shader_fxo_precise_1888)).x;
        precise float4 fxo_shader_fxo_precise_2006 = asfloat(r0.zzzz) + asfloat(r0.xxxx);
        r0.x = asuint((fxo_shader_fxo_precise_2006)).x;
        precise float4 fxo_shader_fxo_precise_2124 = asfloat(r0.wwww) * float4(g_alpha, 0.0f, 0.0f, 0.0f).xxxx;
        o0.w = (fxo_shader_fxo_precise_2124).w;
        precise float4 fxo_shader_fxo_precise_2256 = saturate(asfloat(r0.xxxx) * float4(g_metallicConversions.x, g_metallicConversions.y, g_metallicConversions.z, g_metallicConversions.w).wwww);
        r0.x = asuint((fxo_shader_fxo_precise_2256)).x;
        r0.x = asuint((log2(asfloat(r0.xxxx)))).x;
        precise float4 fxo_shader_fxo_precise_2526 = asfloat(r0.xxxx) * float4(g_glossConversions.x, g_glossConversions.y, g_glossConversions.z, g_glossConversions.w).wwww;
        r0.x = asuint((fxo_shader_fxo_precise_2526)).x;
        r0.x = asuint((exp2(asfloat(r0.xxxx)))).x;
        r0.y = asuint((saturate(float4(g_metallicConversions.x, g_metallicConversions.y, g_metallicConversions.z, g_metallicConversions.w).xxxx))).y;
        r0.y = asuint((log2(asfloat(r0.yyyy)))).y;
        precise float4 fxo_shader_fxo_precise_2967 = asfloat(r0.yyyy) * (0.45f).xxxx;
        r0.y = asuint((fxo_shader_fxo_precise_2967)).y;
        r0.y = asuint((exp2(asfloat(r0.yyyy)))).y;
        precise float4 fxo_shader_fxo_precise_3127 = asfloat(r0.xxxx) * asfloat(r0.yyyy);
        r0.x = asuint((fxo_shader_fxo_precise_3127)).x;
        precise float4 fxo_shader_fxo_precise_3245 = asfloat(r0.xxxx) * asfloat(r0.xxxx);
        r0.y = asuint((fxo_shader_fxo_precise_3245)).y;
        precise float4 fxo_shader_fxo_precise_3363 = asfloat(r0.yyyy) * (3.2f).xxxx;
        r0.y = asuint((fxo_shader_fxo_precise_3363)).y;
        r0.y = asuint((min(asfloat(r0.yyyy), (1.0f).xxxx))).y;
        precise float4 fxo_shader_fxo_precise_3535 = mad(asfloat(r0.yyyy), asfloat(r2.xyzx), float4(1.0f, 1.0f, 1.0f, 0.0f));
        r2.xyz = asuint((fxo_shader_fxo_precise_3535)).xyz;
        precise float4 fxo_shader_fxo_precise_3693 = asfloat(r0.xxxx) * asfloat(r2.xyzx);
        r3.xyz = asuint((fxo_shader_fxo_precise_3693)).xyz;
        precise float4 fxo_shader_fxo_precise_3815 = mad((-asfloat(r0.xxxx)), asfloat(r2.xyzx), float4(1.0f, 1.0f, 1.0f, 0.0f));
        r4.xyz = asuint((fxo_shader_fxo_precise_3815)).xyz;
        precise float4 fxo_shader_fxo_precise_3976 = (-v5.xyzx) + float4(g_cameraPos.x, g_cameraPos.y, g_cameraPos.z, g_cameraPos.w).xyzx;
        r5.xyz = asuint((fxo_shader_fxo_precise_3976)).xyz;
        r0.z = asuint((dot(asfloat(r5.xyzx).xyz, asfloat(r5.xyzx).xyz).xxxx)).z;
        r0.z = asuint((rsqrt(asfloat(r0.zzzz)))).z;
        precise float4 fxo_shader_fxo_precise_4272 = mad(asfloat(r5.xyzx), asfloat(r0.zzzz), (-float4(g_sunLight.m_dir.x, g_sunLight.m_dir.y, g_sunLight.m_dir.z, 0.0f).xyzx));
        r6.xyz = asuint((fxo_shader_fxo_precise_4272)).xyz;
        precise float4 fxo_shader_fxo_precise_4480 = asfloat(r0.zzzz) * asfloat(r5.xyzx);
        r5.xyz = asuint((fxo_shader_fxo_precise_4480)).xyz;
        r0.z = asuint((dot(asfloat(r6.xyzx).xyz, asfloat(r6.xyzx).xyz).xxxx)).z;
        r0.z = asuint((rsqrt(asfloat(r0.zzzz)))).z;
        precise float4 fxo_shader_fxo_precise_4727 = asfloat(r0.zzzz) * asfloat(r6.xyzx);
        r6.xyz = asuint((fxo_shader_fxo_precise_4727)).xyz;
        r0.z = asuint((dot((-float4(g_sunLight.m_dir.x, g_sunLight.m_dir.y, g_sunLight.m_dir.z, 0.0f).xyzx).xyz, asfloat(r6.xyzx).xyz).xxxx)).z;
        r0.w = asuint((saturate(dot(v2.xyzx.xyz, asfloat(r6.xyzx).xyz).xxxx))).w;
        precise float4 fxo_shader_fxo_precise_5068 = mad(asfloat(r0.zzzz), (-5.55473f).xxxx, (-6.98316f).xxxx);
        r1.w = asuint((fxo_shader_fxo_precise_5068)).w;
        precise float4 fxo_shader_fxo_precise_5198 = asfloat(r0.zzzz) * asfloat(r1.wwww);
        r1.w = asuint((fxo_shader_fxo_precise_5198)).w;
        r1.w = asuint((exp2(asfloat(r1.wwww)))).w;
        precise float4 fxo_shader_fxo_precise_5363 = mad(asfloat(r4.xyzx), asfloat(r1.wwww), asfloat(r3.xyzx));
        r3.xyz = asuint((fxo_shader_fxo_precise_5363)).xyz;
        precise float4 fxo_shader_fxo_precise_5507 = asfloat(r0.xxxx) * (50.0f).xxxx;
        r1.w = asuint((fxo_shader_fxo_precise_5507)).w;
        r1.w = asuint((min(asfloat(r1.wwww), (1.0f).xxxx))).w;
        r2.w = asuint((log2(float4(g_glossConversions.x, g_glossConversions.y, g_glossConversions.z, g_glossConversions.w).xxxx))).w;
        precise float4 fxo_shader_fxo_precise_5809 = asfloat(r2.wwww) * (0.625f).xxxx;
        r2.w = asuint((fxo_shader_fxo_precise_5809)).w;
        r2.w = asuint((exp2(asfloat(r2.wwww)))).w;
        precise float4 fxo_shader_fxo_precise_5969 = mad((-asfloat(r2.wwww)), (1.3f).xxxx, (0.3f).xxxx);
        r3.w = asuint((fxo_shader_fxo_precise_5969)).w;
        r3.w = asuint((max(asfloat(r3.wwww), (0.0f).xxxx))).w;
        precise float4 fxo_shader_fxo_precise_6161 = mad((-asfloat(r2.wwww)), asfloat(r2.wwww), (1.0f).xxxx);
        r4.x = asuint((fxo_shader_fxo_precise_6161)).x;
        precise float4 fxo_shader_fxo_precise_6299 = asfloat(r2.wwww) * (1.35f).xxxx;
        r2.w = asuint((fxo_shader_fxo_precise_6299)).w;
    }
    r2.w = asuint((min(asfloat(r2.wwww), (1.0f).xxxx))).w;
    if (fxo_selection0 == true) {
        precise float4 fxo_shader_fxo_precise_12293 = mad(asfloat(r2.wwww), (0.5f).xxxx, (0.5f).xxxx);
        r2.w = asuint((fxo_shader_fxo_precise_12293)).w;
        precise float4 fxo_shader_fxo_precise_12425 = asfloat(r2.wwww) * asfloat(r4.wwww);
        r2.w = asuint((fxo_shader_fxo_precise_12425)).w;
        r5.xyzw = asuint((g_PMREM.SampleLevel(g_PMREMSml_shared, asfloat(r3.yzwy).xyz, asfloat(r2.wwww).x).xyzw)).xyzw;
        precise float4 fxo_shader_fxo_precise_12661 = asfloat(r5.xxyz) * asfloat(r5.xxyz);
        r3.yzw = asuint((fxo_shader_fxo_precise_12661)).yzw;
        precise float4 fxo_shader_fxo_precise_12785 = asfloat(r5.wwww) * (9.0f).xxxx;
        r2.w = asuint((fxo_shader_fxo_precise_12785)).w;
        r2.w = asuint((exp2(asfloat(r2.wwww)))).w;
        precise float4 fxo_shader_fxo_precise_12947 = asfloat(r2.wwww) * asfloat(r3.yyzw);
        r3.yzw = asuint((fxo_shader_fxo_precise_12947)).yzw;
        precise float4 fxo_shader_fxo_precise_13071 = asfloat(r3.yyzw) * float4(0.0f, 0.125f, 0.125f, 0.125f);
        r3.yzw = asuint((fxo_shader_fxo_precise_13071)).yzw;
        precise float4 fxo_shader_fxo_precise_13209 = asfloat(r1.yyzw) * asfloat(r3.yyzw);
        r1.yzw = asuint((fxo_shader_fxo_precise_13209)).yzw;
        precise float4 fxo_shader_fxo_precise_13333 = (-asfloat(r4.yyyy)) + asfloat(r4.xxxx);
        r2.w = asuint((fxo_shader_fxo_precise_13333)).w;
        precise float4 fxo_shader_fxo_precise_13456 = mad(asfloat(r0.wwww), asfloat(r2.wwww), asfloat(r4.yyyy));
        r0.w = asuint((fxo_shader_fxo_precise_13456)).w;
        precise float4 fxo_shader_fxo_precise_13598 = saturate((-asfloat(r1.xxxx)) + asfloat(r4.zzzz));
        r1.x = asuint((fxo_shader_fxo_precise_13598)).x;
        precise float4 fxo_shader_fxo_precise_13731 = asfloat(r0.wwww) * asfloat(r1.yyzw);
        r1.yzw = asuint((fxo_shader_fxo_precise_13731)).yzw;
        precise float4 fxo_shader_fxo_precise_13855 = asfloat(r3.xxxx) * asfloat(r1.yyzw);
        r1.yzw = asuint((fxo_shader_fxo_precise_13855)).yzw;
        precise float4 fxo_shader_fxo_precise_13979 = v2.yyyy * v2.yyyy;
        r0.w = asuint((fxo_shader_fxo_precise_13979)).w;
        precise float4 fxo_shader_fxo_precise_14081 = mad(v2.xxxx, v2.xxxx, (-asfloat(r0.wwww)));
        r0.w = asuint((fxo_shader_fxo_precise_14081)).w;
        precise float4 fxo_shader_fxo_precise_14208 = v2.yzzx * v2.xyzz;
        r3.xyzw = asuint((fxo_shader_fxo_precise_14208)).xyzw;
        r4.x = asuint((dot(float4(g_sh9[3].x, g_sh9[3].y, g_sh9[3].z, g_sh9[3].w).xyzw.xyzw, asfloat(r3.xyzw).xyzw).xxxx)).x;
        r4.y = asuint((dot(float4(g_sh9[4].x, g_sh9[4].y, g_sh9[4].z, g_sh9[4].w).xyzw.xyzw, asfloat(r3.xyzw).xyzw).xxxx)).y;
        r4.z = asuint((dot(float4(g_sh9[5].x, g_sh9[5].y, g_sh9[5].z, g_sh9[5].w).xyzw.xyzw, asfloat(r3.xyzw).xyzw).xxxx)).z;
        precise float4 fxo_shader_fxo_precise_14682 = mad(float4(g_sh9[6].x, g_sh9[6].y, g_sh9[6].z, g_sh9[6].w).xyzx, asfloat(r0.wwww), asfloat(r4.xyzx));
        r3.xyz = asuint((fxo_shader_fxo_precise_14682)).xyz;
        r0.w = asuint((dot(float4(g_sh9[0].x, g_sh9[0].y, g_sh9[0].z, g_sh9[0].w).wyzw.xyz, v2.xyzx.xyz).xxxx)).w;
        precise float4 fxo_shader_fxo_precise_14982 = asfloat(r0.wwww) + float4(g_sh9[0].x, g_sh9[0].y, g_sh9[0].z, g_sh9[0].w).xxxx;
        r4.x = asuint((fxo_shader_fxo_precise_14982)).x;
        r0.w = asuint((dot(float4(g_sh9[1].x, g_sh9[1].y, g_sh9[1].z, g_sh9[1].w).wyzw.xyz, v2.xyzx.xyz).xxxx)).w;
        precise float4 fxo_shader_fxo_precise_15256 = asfloat(r0.wwww) + float4(g_sh9[1].x, g_sh9[1].y, g_sh9[1].z, g_sh9[1].w).xxxx;
        r4.y = asuint((fxo_shader_fxo_precise_15256)).y;
        r0.w = asuint((dot(float4(g_sh9[2].x, g_sh9[2].y, g_sh9[2].z, g_sh9[2].w).wyzw.xyz, v2.xyzx.xyz).xxxx)).w;
        precise float4 fxo_shader_fxo_precise_15530 = asfloat(r0.wwww) + float4(g_sh9[2].x, g_sh9[2].y, g_sh9[2].z, g_sh9[2].w).xxxx;
        r4.z = asuint((fxo_shader_fxo_precise_15530)).z;
        precise float4 fxo_shader_fxo_precise_15693 = asfloat(r3.xyzx) + asfloat(r4.xyzx);
        r3.xyz = asuint((fxo_shader_fxo_precise_15693)).xyz;
        r3.xyz = asuint((max(asfloat(r3.xyzx), float4(1e-04f, 1e-04f, 1e-04f, 0.0f)))).xyz;
        precise float4 fxo_shader_fxo_precise_15899 = asfloat(r3.xyzx) * float4(g_sunLight.m_ambientTint.x, g_sunLight.m_ambientTint.y, g_sunLight.m_ambientTint.z, g_sunLight.m_ambientTint.w).xyzx;
        r3.xyz = asuint((fxo_shader_fxo_precise_15899)).xyz;
        precise float4 fxo_shader_fxo_precise_16130 = asfloat(r0.xyzx) * asfloat(r3.xyzx);
        r0.xyz = asuint((fxo_shader_fxo_precise_16130)).xyz;
        precise float4 fxo_shader_fxo_precise_16254 = mad(asfloat(r0.xyzx), asfloat(r1.xxxx), asfloat(r1.yzwy));
        r0.xyz = asuint((fxo_shader_fxo_precise_16254)).xyz;
        precise float4 fxo_shader_fxo_precise_16400 = float4(g_HDRParams.x, g_HDRParams.y, g_HDRParams.z, g_HDRParams.w).yyyy * float4(g_sunLight.m_color.x, g_sunLight.m_color.y, g_sunLight.m_color.z, g_sunLight.m_color.w).xyzx;
        r1.xyz = asuint((fxo_shader_fxo_precise_16400)).xyz;
        precise float4 fxo_shader_fxo_precise_16662 = mad(asfloat(r2.xyzx), asfloat(r1.xyzx), asfloat(r0.xyzx));
        r0.xyz = asuint((fxo_shader_fxo_precise_16662)).xyz;
        precise float4 fxo_shader_fxo_precise_16808 = mad(asfloat(r0.xyzx), v6.wwww, v6.xyzx);
        o0.xyz = (fxo_shader_fxo_precise_16808).xyz;
    }
    else {
        precise float4 fxo_shader_fxo_precise_6471 = mad(asfloat(r4.xxxx), asfloat(r4.xxxx), asfloat(r3.wwww));
        r3.w = asuint((fxo_shader_fxo_precise_6471)).w;
        r4.w = asuint((max(asfloat(r3.wwww), (0.01597927f).xxxx))).w;
        precise float4 fxo_shader_fxo_precise_6670 = asfloat(r4.wwww) * asfloat(r4.wwww);
        r4.w = asuint((fxo_shader_fxo_precise_6670)).w;
        precise float4 fxo_shader_fxo_precise_6788 = asfloat(r4.wwww) * asfloat(r4.wwww);
        r4.w = asuint((fxo_shader_fxo_precise_6788)).w;
        precise float4 fxo_shader_fxo_precise_6906 = mad(asfloat(r0.wwww), asfloat(r4.wwww), (-asfloat(r0.wwww)));
        r5.w = asuint((fxo_shader_fxo_precise_6906)).w;
        precise float4 fxo_shader_fxo_precise_7049 = mad(asfloat(r5.wwww), asfloat(r0.wwww), (1.0f).xxxx);
        r0.w = asuint((fxo_shader_fxo_precise_7049)).w;
        precise float4 fxo_shader_fxo_precise_7184 = asfloat(r0.zzzw) * asfloat(r0.zzzw);
        r0.zw = asuint((fxo_shader_fxo_precise_7184)).zw;
        precise float4 fxo_shader_fxo_precise_7304 = asfloat(r0.wwww) * (3.1415925f).xxxx;
        r0.w = asuint((fxo_shader_fxo_precise_7304)).w;
        precise float4 fxo_shader_fxo_precise_7417 = asfloat(r4.wwww) / asfloat(r0.wwww);
        r0.w = asuint((fxo_shader_fxo_precise_7417)).w;
        precise float4 fxo_shader_fxo_precise_7535 = asfloat(r3.wwww) * asfloat(r3.wwww);
        r4.w = asuint((fxo_shader_fxo_precise_7535)).w;
        precise float4 fxo_shader_fxo_precise_7653 = asfloat(r3.wwww) * asfloat(r0.zzzz);
        r0.z = asuint((fxo_shader_fxo_precise_7653)).z;
        precise float4 fxo_shader_fxo_precise_7771 = mad(asfloat(r0.zzzz), (2.5f).xxxx, (-1.0f).xxxx);
        r0.z = asuint((fxo_shader_fxo_precise_7771)).z;
        precise float4 fxo_shader_fxo_precise_7901 = asfloat(r4.wwww) * (0.5f).xxxx;
        r3.w = asuint((fxo_shader_fxo_precise_7901)).w;
        precise float4 fxo_shader_fxo_precise_8014 = mad((-asfloat(r4.wwww)), (0.5f).xxxx, (1.0f).xxxx);
        r4.w = asuint((fxo_shader_fxo_precise_8014)).w;
        r5.w = asuint((dot(asfloat(r5.xyzx).xyz, v2.xyzx.xyz).xxxx)).w;
        r4.y = asuint((abs(asfloat(r5.wwww)))).y;
        r4.z = asuint((saturate(dot(v2.xyzx.xyz, (-float4(g_sunLight.m_dir.x, g_sunLight.m_dir.y, g_sunLight.m_dir.z, 0.0f).xyzx).xyz).xxxx))).z;
        precise float4 fxo_shader_fxo_precise_8403 = mad(asfloat(r4.yzyy), asfloat(r4.wwww), asfloat(r3.wwww));
        r6.xy = asuint((fxo_shader_fxo_precise_8403)).xy;
        precise float4 fxo_shader_fxo_precise_8545 = mad(asfloat(r6.xxxx), asfloat(r6.yyyy), (1.1755e-38f).xxxx);
        r3.w = asuint((fxo_shader_fxo_precise_8545)).w;
        precise float4 fxo_shader_fxo_precise_8680 = (0.25f).xxxx / asfloat(r3.wwww);
        r3.w = asuint((fxo_shader_fxo_precise_8680)).w;
        precise float4 fxo_shader_fxo_precise_8793 = asfloat(r0.wwww) * asfloat(r3.wwww);
        r0.w = asuint((fxo_shader_fxo_precise_8793)).w;
        precise float4 fxo_shader_fxo_precise_8911 = asfloat(r1.wwww) * asfloat(r0.wwww);
        r0.w = asuint((fxo_shader_fxo_precise_8911)).w;
        precise float4 fxo_shader_fxo_precise_9029 = asfloat(r0.wwww) * asfloat(r3.xyzx);
        r3.xyz = asuint((fxo_shader_fxo_precise_9029)).xyz;
        precise float4 fxo_shader_fxo_precise_9151 = asfloat(r4.zzzz) * asfloat(r3.xyzx);
        r3.xyz = asuint((fxo_shader_fxo_precise_9151)).xyz;
        precise float4 fxo_shader_fxo_precise_9273 = mad(asfloat(r4.yzyy), float4(-5.55473f, -5.55473f, 0.0f, 0.0f), float4(-6.98316f, -6.98316f, 0.0f, 0.0f));
        r6.xy = asuint((fxo_shader_fxo_precise_9273)).xy;
        precise float4 fxo_shader_fxo_precise_9443 = asfloat(r4.yzyy) * asfloat(r6.xyxx);
        r6.xy = asuint((fxo_shader_fxo_precise_9443)).xy;
        r6.xy = asuint((exp2(asfloat(r6.xyxx)))).xy;
        precise float4 fxo_shader_fxo_precise_9612 = mad(asfloat(r0.zzzz), asfloat(r6.xxxy), float4(0.0f, 0.0f, 1.0f, 1.0f));
        r0.zw = asuint((fxo_shader_fxo_precise_9612)).zw;
        precise float4 fxo_shader_fxo_precise_9768 = asfloat(r0.wwww) * asfloat(r0.zzzz);
        r0.z = asuint((fxo_shader_fxo_precise_9768)).z;
        precise float4 fxo_shader_fxo_precise_9886 = asfloat(r0.zzzz) * (0.3183099f).xxxx;
        r0.z = asuint((fxo_shader_fxo_precise_9886)).z;
        precise float4 fxo_shader_fxo_precise_9999 = (-asfloat(r0.yyyy)) + (1.0f).xxxx;
        r0.w = asuint((fxo_shader_fxo_precise_9999)).w;
        precise float4 fxo_shader_fxo_precise_10115 = asfloat(r0.wwww) * asfloat(r0.zzzz);
        r0.z = asuint((fxo_shader_fxo_precise_10115)).z;
        precise float4 fxo_shader_fxo_precise_10235 = asfloat(r4.zzzz) * asfloat(r0.zzzz);
        r0.z = asuint((fxo_shader_fxo_precise_10235)).z;
        precise float4 fxo_shader_fxo_precise_10355 = mad(asfloat(r1.xyzx), asfloat(r0.zzzz), asfloat(r3.xyzx));
        r3.xyz = asuint((fxo_shader_fxo_precise_10355)).xyz;
        r0.z = asuint((dot((-asfloat(r5.xyzx)).xyz, v2.xyzx.xyz).xxxx)).z;
        precise float4 fxo_shader_fxo_precise_10572 = asfloat(r0.zzzz) + asfloat(r0.zzzz);
        r0.z = asuint((fxo_shader_fxo_precise_10572)).z;
        precise float4 fxo_shader_fxo_precise_10692 = mad(v2.xyzx, (-asfloat(r0.zzzz)), (-asfloat(r5.xyzx)));
        r5.xyz = asuint((fxo_shader_fxo_precise_10692)).xyz;
        precise float4 fxo_shader_fxo_precise_10835 = asfloat(r5.xyzx) + (-v2.xyzx);
        r5.xyz = asuint((fxo_shader_fxo_precise_10835)).xyz;
        precise float4 fxo_shader_fxo_precise_10953 = mad(asfloat(r2.wwww), asfloat(r5.xyzx), v2.xyzx);
        r5.xyz = asuint((fxo_shader_fxo_precise_10953)).xyz;
        precise float4 fxo_shader_fxo_precise_11090 = asfloat(r4.yyyy) + asfloat(r4.yyyy);
        r0.z = asuint((fxo_shader_fxo_precise_11090)).z;
        r6.xyzw = asuint((tex2Dlod(g_EnvBRDFLutSampler, float4(asfloat(r4.xyxx).xy, 0.0f, (0.0f).xxxx.x)).xyzw)).xyzw;
        precise float4 fxo_shader_fxo_precise_11325 = asfloat(r4.xxxx) * asfloat(r4.xxxx);
        r0.w = asuint((fxo_shader_fxo_precise_11325)).w;
        precise float4 fxo_shader_fxo_precise_11445 = mad(asfloat(r0.wwww), float4(g_PMREMMipsNumber.x, g_PMREMMipsNumber.y, g_PMREMMipsNumber.z, g_PMREMMipsNumber.w).xxxx, float4(g_PMREMMipsNumber.x, g_PMREMMipsNumber.y, g_PMREMMipsNumber.z, g_PMREMMipsNumber.w).yyyy);
        r0.w = asuint((fxo_shader_fxo_precise_11445)).w;
        r0.w = asuint((max(asfloat(r0.wwww), (0.0f).xxxx))).w;
        r0.z = asuint((min(asfloat(r0.zzzz), (1.0f).xxxx))).z;
        precise float4 fxo_shader_fxo_precise_11863 = mad(asfloat(r0.zzzz), (0.5f).xxxx, (0.5f).xxxx);
        r0.z = asuint((fxo_shader_fxo_precise_11863)).z;
        precise float4 fxo_shader_fxo_precise_11995 = asfloat(r0.zzzz) * asfloat(r0.wwww);
        r0.z = asuint((fxo_shader_fxo_precise_11995)).z;
        r4.xyzw = asuint((g_PMREM.SampleLevel(g_PMREMSml_shared, asfloat(r5.xyzx).xyz, asfloat(r0.zzzz).x).xyzw)).xyzw;
        precise float4 fxo_shader_fxo_precise_12231 = asfloat(r4.xyzx) * asfloat(r4.xyzx);
        r4.xyz = asuint((fxo_shader_fxo_precise_12231)).xyz;
        precise float4 fxo_shader_fxo_precise_12355 = asfloat(r4.wwww) * (9.0f).xxxx;
        r0.z = asuint((fxo_shader_fxo_precise_12355)).z;
        r0.z = asuint((exp2(asfloat(r0.zzzz)))).z;
        precise float4 fxo_shader_fxo_precise_12517 = asfloat(r0.zzzz) * asfloat(r4.xyzx);
        r4.xyz = asuint((fxo_shader_fxo_precise_12517)).xyz;
        precise float4 fxo_shader_fxo_precise_12641 = asfloat(r4.xyzx) * float4(0.125f, 0.125f, 0.125f, 0.0f);
        r4.xyz = asuint((fxo_shader_fxo_precise_12641)).xyz;
        precise float4 fxo_shader_fxo_precise_12779 = asfloat(r2.xyzx) * asfloat(r4.xyzx);
        r2.xyz = asuint((fxo_shader_fxo_precise_12779)).xyz;
        precise float4 fxo_shader_fxo_precise_12903 = (-asfloat(r6.yyyy)) + asfloat(r6.xxxx);
        r0.z = asuint((fxo_shader_fxo_precise_12903)).z;
        precise float4 fxo_shader_fxo_precise_13026 = mad(asfloat(r0.xxxx), asfloat(r0.zzzz), asfloat(r6.yyyy));
        r0.x = asuint((fxo_shader_fxo_precise_13026)).x;
        precise float4 fxo_shader_fxo_precise_13168 = saturate((-asfloat(r0.yyyy)) + asfloat(r6.zzzz));
        r0.y = asuint((fxo_shader_fxo_precise_13168)).y;
        precise float4 fxo_shader_fxo_precise_13301 = asfloat(r0.xxxx) * asfloat(r2.xxyz);
        r0.xzw = asuint((fxo_shader_fxo_precise_13301)).xzw;
        precise float4 fxo_shader_fxo_precise_13425 = asfloat(r1.wwww) * asfloat(r0.xxzw);
        r0.xzw = asuint((fxo_shader_fxo_precise_13425)).xzw;
        precise float4 fxo_shader_fxo_precise_13549 = v2.yyyy * v2.yyyy;
        r1.w = asuint((fxo_shader_fxo_precise_13549)).w;
        precise float4 fxo_shader_fxo_precise_13651 = mad(v2.xxxx, v2.xxxx, (-asfloat(r1.wwww)));
        r1.w = asuint((fxo_shader_fxo_precise_13651)).w;
        precise float4 fxo_shader_fxo_precise_13778 = v2.yzzx * v2.xyzz;
        r2.xyzw = asuint((fxo_shader_fxo_precise_13778)).xyzw;
        r4.x = asuint((dot(float4(g_sh9[3].x, g_sh9[3].y, g_sh9[3].z, g_sh9[3].w).xyzw.xyzw, asfloat(r2.xyzw).xyzw).xxxx)).x;
        r4.y = asuint((dot(float4(g_sh9[4].x, g_sh9[4].y, g_sh9[4].z, g_sh9[4].w).xyzw.xyzw, asfloat(r2.xyzw).xyzw).xxxx)).y;
        r4.z = asuint((dot(float4(g_sh9[5].x, g_sh9[5].y, g_sh9[5].z, g_sh9[5].w).xyzw.xyzw, asfloat(r2.xyzw).xyzw).xxxx)).z;
        precise float4 fxo_shader_fxo_precise_14252 = mad(float4(g_sh9[6].x, g_sh9[6].y, g_sh9[6].z, g_sh9[6].w).xyzx, asfloat(r1.wwww), asfloat(r4.xyzx));
        r2.xyz = asuint((fxo_shader_fxo_precise_14252)).xyz;
        r1.w = asuint((dot(float4(g_sh9[0].x, g_sh9[0].y, g_sh9[0].z, g_sh9[0].w).wyzw.xyz, v2.xyzx.xyz).xxxx)).w;
        precise float4 fxo_shader_fxo_precise_14552 = asfloat(r1.wwww) + float4(g_sh9[0].x, g_sh9[0].y, g_sh9[0].z, g_sh9[0].w).xxxx;
        r4.x = asuint((fxo_shader_fxo_precise_14552)).x;
        r1.w = asuint((dot(float4(g_sh9[1].x, g_sh9[1].y, g_sh9[1].z, g_sh9[1].w).wyzw.xyz, v2.xyzx.xyz).xxxx)).w;
        precise float4 fxo_shader_fxo_precise_14826 = asfloat(r1.wwww) + float4(g_sh9[1].x, g_sh9[1].y, g_sh9[1].z, g_sh9[1].w).xxxx;
        r4.y = asuint((fxo_shader_fxo_precise_14826)).y;
        r1.w = asuint((dot(float4(g_sh9[2].x, g_sh9[2].y, g_sh9[2].z, g_sh9[2].w).wyzw.xyz, v2.xyzx.xyz).xxxx)).w;
        precise float4 fxo_shader_fxo_precise_15100 = asfloat(r1.wwww) + float4(g_sh9[2].x, g_sh9[2].y, g_sh9[2].z, g_sh9[2].w).xxxx;
        r4.z = asuint((fxo_shader_fxo_precise_15100)).z;
        precise float4 fxo_shader_fxo_precise_15263 = asfloat(r2.xyzx) + asfloat(r4.xyzx);
        r2.xyz = asuint((fxo_shader_fxo_precise_15263)).xyz;
        r2.xyz = asuint((max(asfloat(r2.xyzx), float4(1e-04f, 1e-04f, 1e-04f, 0.0f)))).xyz;
        precise float4 fxo_shader_fxo_precise_15469 = asfloat(r2.xyzx) * float4(g_sunLight.m_ambientTint.x, g_sunLight.m_ambientTint.y, g_sunLight.m_ambientTint.z, g_sunLight.m_ambientTint.w).xyzx;
        r2.xyz = asuint((fxo_shader_fxo_precise_15469)).xyz;
        precise float4 fxo_shader_fxo_precise_15700 = asfloat(r1.xyzx) * asfloat(r2.xyzx);
        r1.xyz = asuint((fxo_shader_fxo_precise_15700)).xyz;
        precise float4 fxo_shader_fxo_precise_15824 = mad(asfloat(r1.xyzx), asfloat(r0.yyyy), asfloat(r0.xzwx));
        r0.xyz = asuint((fxo_shader_fxo_precise_15824)).xyz;
        precise float4 fxo_shader_fxo_precise_15970 = float4(g_HDRParams.x, g_HDRParams.y, g_HDRParams.z, g_HDRParams.w).yyyy * float4(g_sunLight.m_color.x, g_sunLight.m_color.y, g_sunLight.m_color.z, g_sunLight.m_color.w).xyzx;
        r1.xyz = asuint((fxo_shader_fxo_precise_15970)).xyz;
        precise float4 fxo_shader_fxo_precise_16232 = mad(asfloat(r3.xyzx), asfloat(r1.xyzx), asfloat(r0.xyzx));
        r0.xyz = asuint((fxo_shader_fxo_precise_16232)).xyz;
        precise float4 fxo_shader_fxo_precise_16378 = mad(asfloat(r0.xyzx), v6.wwww, v6.xyzx);
        o0.xyz = (fxo_shader_fxo_precise_16378).xyz;
    }
    output.sv_target0 = o0.xyzw;
    return output;
}

VS_OUTPUT_1 fxo_entry2(VS_INPUT input)
{
    VS_OUTPUT_1 output;
    float4 v0 = 0;
    float4 v1 = 0;
    float4 v2 = 0;
    float4 v3 = 0;
    float4 v4 = 0;
    float4 v5 = 0;
    float4 o0 = 0;
    uint4 r0 = 0u;
    uint4 r1 = 0u;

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
    precise float4 fxo_shader_fxo_precise_713 = asfloat(r0.yyyy) * float4(g_jitteredViewProjMat[1][0], g_jitteredViewProjMat[1][1], g_jitteredViewProjMat[1][2], g_jitteredViewProjMat[1][3]).xyzw;
    r1.xyzw = asuint((fxo_shader_fxo_precise_713)).xyzw;
    precise float4 fxo_shader_fxo_precise_946 = mad(asfloat(r0.xxxx), float4(g_jitteredViewProjMat[0][0], g_jitteredViewProjMat[0][1], g_jitteredViewProjMat[0][2], g_jitteredViewProjMat[0][3]).xyzw, asfloat(r1.xyzw));
    r1.xyzw = asuint((fxo_shader_fxo_precise_946)).xyzw;
    precise float4 fxo_shader_fxo_precise_1201 = mad(asfloat(r0.zzzz), float4(g_jitteredViewProjMat[2][0], g_jitteredViewProjMat[2][1], g_jitteredViewProjMat[2][2], g_jitteredViewProjMat[2][3]).xyzw, asfloat(r1.xyzw));
    r0.xyzw = asuint((fxo_shader_fxo_precise_1201)).xyzw;
    precise float4 fxo_shader_fxo_precise_1458 = asfloat(r0.xyzw) + float4(g_jitteredViewProjMat[3][0], g_jitteredViewProjMat[3][1], g_jitteredViewProjMat[3][2], g_jitteredViewProjMat[3][3]).xyzw;
    o0.xyzw = (fxo_shader_fxo_precise_1458).xyzw;
    output.sv_position0 = o0.xyzw;
    return output;
}

PS_OUTPUT_1 fxo_entry3(VS_OUTPUT_1 input)
{
    PS_OUTPUT_1 output;
    float4 v0 = 0;
    float4 o0 = 0;

    v0.xyzw = input.sv_position0;

    o0.x = (float4(g_edgeDrawerData, g_ditherCoeff, asfloat((g_enableVisTunnel) ? 0xffffffffu : 0u), asfloat(alphaReference)).xxxx).x;
    output.sv_target0 = o0.x;
    return output;
}

VS_OUTPUT_2 fxo_entry4(VS_INPUT_1 input, uniform int fxo_selection0)
{
    VS_OUTPUT_2 output;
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

PS_OUTPUT fxo_entry5(VS_OUTPUT_2 input, uniform bool fxo_selection0, uniform int fxo_selection1)
{
    PS_OUTPUT output;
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
            r0.x = asuint((asuint(float4(asfloat((g_useNormalPackDXT1) ? 0xffffffffu : 0u), asfloat((g_enableAO) ? 0xffffffffu : 0u), asfloat((g_applyScreenSpaceMorphing) ? 0xffffffffu : 0u), asfloat((g_enableTransmission) ? 0xffffffffu : 0u)).xxxx) != 0u ? asfloat(r0.zzzz) : asfloat(r0.xxxx))).x;
            r0.y = asuint((float4(asint(asuint(float4(g_edgeDrawerData, g_ditherCoeff, asfloat((g_enableVisTunnel) ? 0xffffffffu : 0u), asfloat(alphaReference)).wwww))))).y;
            precise float4 fxo_shader_fxo_precise_528 = mad((-asfloat(r0.yyyy)), (0.003921569f).xxxx, asfloat(r0.xxxx));
            r0.x = asuint((fxo_shader_fxo_precise_528)).x;
            precise float4 fxo_shader_fxo_precise_663 = asfloat(r0.xxxx) + (-1e-08f).xxxx;
            r0.x = asuint((fxo_shader_fxo_precise_663)).x;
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
            r0.x = asuint((asuint(float4(asfloat((g_useNormalPackDXT1) ? 0xffffffffu : 0u), asfloat((g_enableAO) ? 0xffffffffu : 0u), asfloat((g_applyScreenSpaceMorphing) ? 0xffffffffu : 0u), asfloat((g_enableTransmission) ? 0xffffffffu : 0u)).xxxx) != 0u ? asfloat(r0.zzzz) : asfloat(r0.xxxx))).x;
            r0.y = asuint((float4(asint(asuint(float4(g_edgeDrawerData, g_ditherCoeff, asfloat((g_enableVisTunnel) ? 0xffffffffu : 0u), asfloat(alphaReference)).wwww))))).y;
            precise float4 fxo_shader_fxo_precise_528 = mad((-asfloat(r0.yyyy)), (0.003921569f).xxxx, asfloat(r0.xxxx));
            r0.x = asuint((fxo_shader_fxo_precise_528)).x;
            precise float4 fxo_shader_fxo_precise_663 = asfloat(r0.xxxx) + (-1e-08f).xxxx;
            r0.x = asuint((fxo_shader_fxo_precise_663)).x;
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
            r0.x = asuint((asuint(float4(asfloat((g_useNormalPackDXT1) ? 0xffffffffu : 0u), asfloat((g_enableAO) ? 0xffffffffu : 0u), asfloat((g_applyScreenSpaceMorphing) ? 0xffffffffu : 0u), asfloat((g_enableTransmission) ? 0xffffffffu : 0u)).xxxx) != 0u ? asfloat(r0.zzzz) : asfloat(r0.xxxx))).x;
            r0.y = asuint((float4(asint(asuint(float4(g_edgeDrawerData, g_ditherCoeff, asfloat((g_enableVisTunnel) ? 0xffffffffu : 0u), asfloat(alphaReference)).wwww))))).y;
            precise float4 fxo_shader_fxo_precise_528 = mad((-asfloat(r0.yyyy)), (0.003921569f).xxxx, asfloat(r0.xxxx));
            r0.x = asuint((fxo_shader_fxo_precise_528)).x;
            precise float4 fxo_shader_fxo_precise_663 = asfloat(r0.xxxx) + (-1e-08f).xxxx;
            r0.x = asuint((fxo_shader_fxo_precise_663)).x;
            r0.x = asuint((asfloat((asfloat(r0.xxxx) < (0.0f).xxxx) ? 0xffffffffu : 0u))).x;
            if (asuint((asfloat(r0.xxxx)).x) != 0u) {
                discard;
            }
            r0.xyzw = asuint((tex2Dlod(g_asmIndexSampler, float4(v2.xyxx.xy, 0.0f, (2.0f).xxxx.x)).xyzw)).xyzw;
            r1.x = asuint((floor(abs(asfloat(r0.wwww))))).x;
            precise float4 fxo_shader_fxo_precise_1082 = asfloat(r1.xxxx) * float4(g_asmParams.x, g_asmParams.y, g_asmParams.z, g_asmParams.w).xyxx;
            r1.xy = asuint((fxo_shader_fxo_precise_1082)).xy;
            precise float4 fxo_shader_fxo_precise_1257 = mad(asfloat(r1.xyxx), v2.xyxx, asfloat(r0.xyxx));
            r0.xy = asuint((fxo_shader_fxo_precise_1257)).xy;
            precise float4 fxo_shader_fxo_precise_1390 = asfloat(r0.zzzz) + v2.zzzz;
            r0.z = asuint((fxo_shader_fxo_precise_1390)).z;
            precise float4 fxo_shader_fxo_precise_1499 = mad(float4(g_asmParams.x, g_asmParams.y, g_asmParams.z, g_asmParams.w).xyxx, float4(0.5f, 0.5f, 0.0f, 0.0f), asfloat(r0.xyxx));
            r0.xy = asuint((fxo_shader_fxo_precise_1499)).xy;
            r1.xyzw = asuint((tex2Dlod(g_asmDemSampler, float4(asfloat(r0.xyxx).xy, 0.0f, (0.0f).xxxx.x)).xyzw)).xyzw;
            r0.x = asuint((asfloat(((0.0f).xxxx < asfloat(r0.wwww)) ? 0xffffffffu : 0u))).x;
            precise float4 fxo_shader_fxo_precise_1900 = asfloat(r1.xxxx) + (0.004f).xxxx;
            r0.y = asuint((fxo_shader_fxo_precise_1900)).y;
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

technique ColorTransparent < int renderType = 0; int channelType = 1; int skinned = 0; int instanced = 0; int dualUV = 0; >
{
    pass Main
    {
        RenderState = RenderState
        {
            BlendEnable = true;
            SrcBlend = SRC_ALPHA;
            DestBlend = INV_SRC_ALPHA;
            BlendOp = ADD;
            SrcBlendAlpha = SRC_ALPHA;
            DestBlendAlpha = INV_SRC_ALPHA;
            BlendOpAlpha = ADD;
            DepthAccess = READ;
            DepthBias = 0.0;
            SlopeScaledDepthBias = 0.0;
            DepthFunc = ((g_reverseDepthEnable) ? GEQUAL : LEQUAL);
            CullMode = CCW;
            FillMode = ((g_useWireFrame) ? WIREFRAME : SOLID);
            StencilFunc = DISABLE;
            StencilFail = KEEP;
            StencilDepthFail = KEEP;
            StencilPass = KEEP;
            StencilRef = 0;
            StencilMask = 0;
            StencilWriteMask = 0;
            ColorWriteMask0 = RED | GREEN | BLUE;
            ColorWriteMask1 = ALL;
            ColorWriteMask2 = ALL;
            ColorWriteMask3 = ALL;
            ColorWriteMask4 = NONE;
            MultisampleEnable = false;
            AlphaToCoverage = false;
        };
        VertexShader = compile vs_4_0 fxo_entry0();
        PixelShader = compile ps_4_0 fxo_entry1(alphaTestEnable);
    }
}

technique EdgeDrawer < int renderType = 3; int channelType = 0; int skinned = 0; int instanced = 0; int dualUV = 0; >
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
            StencilFunc = ((g_edgeDrawerMode == 0) ? ALWAYS : ((g_edgeDrawerMode == 1) ? NOTEQUAL : ((g_edgeDrawerMode == 2) ? DISABLE : EQUAL)));
            StencilFail = KEEP;
            StencilDepthFail = KEEP;
            StencilPass = ((g_edgeDrawerMode == 0) ? REPLACE : KEEP);
            StencilRef = ((g_edgeDrawerMode == 0) ? 0 : ((g_edgeDrawerMode == 1) ? 0 : ((g_edgeDrawerMode == 2) ? 0 : 8)));
            StencilMask = ((g_stencilUsageTerrain) ? ((g_edgeDrawerMode == 0) ? 176 : ((g_edgeDrawerMode == 1) ? 176 : ((g_edgeDrawerMode == 2) ? 176 : 15))) : ((g_edgeDrawerMode == 0) ? 160 : ((g_edgeDrawerMode == 1) ? 160 : ((g_edgeDrawerMode == 2) ? 160 : 15))));
            StencilWriteMask = ((g_edgeDrawerMode == 0) ? 255 : 0);
            ColorWriteMask0 = RED;
            ColorWriteMask1 = ALL;
            ColorWriteMask2 = ALL;
            ColorWriteMask3 = ALL;
            ColorWriteMask4 = NONE;
            MultisampleEnable = false;
            AlphaToCoverage = false;
        };
        VertexShader = compile vs_4_0 fxo_entry2();
        PixelShader = compile ps_4_0 fxo_entry3();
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
        VertexShader = compile vs_4_0 fxo_entry4(g_shadowAlgo);
        PixelShader = compile ps_4_0 fxo_entry5(alphaTestEnable, g_shadowAlgo);
    }
}

