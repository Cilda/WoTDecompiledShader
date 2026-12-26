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
bool dynamicObject < bool exposed = true; string name = "Dynamic Object"; string desc = "Whether this material should be treated as part of a dynamic object or not"; string groupName = "Material Settings.Params"; >;
bool applyOverlay < string name = "Apply overlay material"; string groupName = "Material Settings.Params"; >;
float4x4 g_world : World;
float4x4 g_prevWorld : PrevWorld;
float4x4 g_instancingStream[16] : InstancingStream;
float g_edgeDrawerData < bool exposedRuntime = true; >;
float g_ditherCoeff < bool exposed = true; string Name = "Dithering coefficient"; string GroupName = "Dithering"; float4 range = {0, 100, 1, 1}; > = 100.0;
int alphaReference < bool exposed = true; string name = "Reference Value"; string desc = "The alpha value cut-off value"; string groupName = "Material Settings.Alpha Test"; float4 range = {0, 255, 1, 0}; >;
float4 g_rootColor < bool exposed = true; string xyzName = "Root Color"; string groupName = "Material Settings.Shading"; string alphaMode = "None"; string xyzControl = "ColorPicker"; > = float4(0.5, 0.5, 0.5, 1.0);
float4 g_tipColor < bool exposed = true; string xyzName = "Tip Color"; string groupName = "Material Settings.Shading"; string alphaMode = "None"; string xyzControl = "ColorPicker"; > = float4(0.5, 0.5, 0.5, 1.0);
float4 g_vertexAnimationParams < bool exposed = true; string xName = "Vertex Animation Branch Amplitude"; string yName = "Vertex Animation Leaf Amplitude"; string groupName = "Material Settings.Vertex Animation"; > = float4(0.1, 0.05, 0.0, 0.0);
float4 g_furParams < bool exposed = true; string xName = "Fur displacement Amplitude"; string zName = "Fur animation Phase"; string wName = "Fur combing Amplitude"; string groupName = "Material Settings.Fur"; string xyzwControl = "Slider"; float4 xyzwRange = {0, 3, 0.01, 2}; > = float4(0.8, 0.2, 0.7, 0.6);
float4 g_furParams2 < bool exposed = true; string xName = "fur tile"; string yName = "fur tip gloss"; string zName = "fur tip metallic"; string wName = "fur tip alpha"; string groupName = "Material Settings.Fur"; string xyzwControl = "Slider"; float4 xRange = {1, 32, 0.01, 2}; float4 yzwRange = {0, 1, 0.01, 2}; > = float4(5.0, 0.5, 0.9, 0.19);
bool g_enableTerrainBlending < bool exposed = true; string name = "Terrain Blending"; >;

// --- selection variables ($Selection) ---
shared selection bool g_reverseDepthEnable : ReverseDepthEnabled = false : [true, false];
shared selection bool g_writeGBufferVelocity : WriteGBufferVelocity = false : [true, false];
shared selection int g_shadowAlgo : ShadowAlgo = 0 : [0, 1, 2, 3];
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
selection int g_edgeDrawerMode < bool exposedRuntime = true; > = 0 : [0, 1, 2, 4];
selection bool g_stencilUsageTerrain = true : [true, false];
selection bool g_useBias < bool exposed = true; > = false : [true, false];
selection bool alphaTestEnable < bool exposed = true; string name = "Enable"; string desc = "Whether an alpha test should be performed"; string groupName = "Material Settings.Alpha Test"; > = false : [true, false];
selection bool ditherTestEnable < bool exposed = true; string name = "Enable"; string desc = "Whether an alpha test should be performed"; string groupName = "Dithering"; > = false : [true, false];
selection bool g_useFurAmplitudeTexture < bool exposed = true; string name = "Use Fur Amplitude Texture"; string desc = "If checked then <Fur displacement Amplitude> slider from <Fur settings>
will be scaled by the value from the corresponding texture"; string groupName = "Texture Maps"; > = true : [true, false];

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
Texture2D diffuseMap < bool exposed = true; string name = "Albedo Map"; string desc = "The albedo map for the material"; string groupName = "Texture Maps"; string fileFilter = "*_AM.png;*_AM.tga;*_AM.dds;*_BAM.dds"; >;
Texture2D normalMap < bool exposed = true; string name = "Normal Map"; string desc = "The normal map for the material"; string groupName = "Texture Maps"; string autoValue = "{diffuseMap}_ANM;{diffuseMap}_NM"; string fileFilter = "*_ANM.png;*_ANM.tga;*_ANM.dds;*_BANM.dds;*_NM.tga"; >;
Texture2D furMap < bool exposed = true; string name = "Fur Map"; string desc = "Fur Map"; string groupName = "Texture Maps"; >;
Texture2D metallicGlossMap < bool exposed = true; string name = "Metallic and Gloss Map"; string desc = "The metallic and gloss map for the material"; string groupName = "Texture Maps"; >;
Texture2D furDisplacementAmplitude < bool exposed = true; string name = "Fur Displacement Amplitude"; string groupName = "Texture Maps"; >;

sampler albedoSmlSampler = sampler_state
{
    Texture = diffuseMap;
    SamplerState = SamplerState {
        AddressU = (texAddressMode == 1) ? WRAP : (texAddressMode == 2) ? MIRROR : CLAMP;
        AddressV = (texAddressMode == 1) ? WRAP : (texAddressMode == 2) ? MIRROR : CLAMP;
        AddressW = (texAddressMode == 1) ? WRAP : (texAddressMode == 2) ? MIRROR : CLAMP;
        MinFilter = g_minMagFilter;
        MagFilter = LINEAR;
        MipFilter = g_mipFilter;
        MaxAnisotropy = g_maxAnisotropy;
        MipLODBias = 0.0;
    };
};

sampler furSmlSampler = sampler_state
{
    Texture = furMap;
    SamplerState = SamplerState {
        AddressU = (texAddressMode == 1) ? WRAP : (texAddressMode == 2) ? MIRROR : CLAMP;
        AddressV = (texAddressMode == 1) ? WRAP : (texAddressMode == 2) ? MIRROR : CLAMP;
        AddressW = (texAddressMode == 1) ? WRAP : (texAddressMode == 2) ? MIRROR : CLAMP;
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

sampler metallicGlossSmlSampler = sampler_state
{
    Texture = metallicGlossMap;
    SamplerState = SamplerState {
        AddressU = (texAddressMode == 1) ? WRAP : (texAddressMode == 2) ? MIRROR : CLAMP;
        AddressV = (texAddressMode == 1) ? WRAP : (texAddressMode == 2) ? MIRROR : CLAMP;
        AddressW = (texAddressMode == 1) ? WRAP : (texAddressMode == 2) ? MIRROR : CLAMP;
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
        AddressU = (texAddressMode == 1) ? WRAP : (texAddressMode == 2) ? MIRROR : CLAMP;
        AddressV = (texAddressMode == 1) ? WRAP : (texAddressMode == 2) ? MIRROR : CLAMP;
        AddressW = (texAddressMode == 1) ? WRAP : (texAddressMode == 2) ? MIRROR : CLAMP;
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

struct PS_OUTPUT_2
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
    float2 texcoord0 : TEXCOORD0;
    float4 color0 : COLOR0;
};

VS_OUTPUT fxo_entry0(VS_INPUT input, uniform bool UseFurAmplitudeTexture)
{
    VS_OUTPUT output;
    if (UseFurAmplitudeTexture == true) {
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
        uint4 r4 = 0u;

        v0.xyzw = input.position0;
        v1.x = asfloat(input.normal0);
        v2.x = asfloat(input.binormal0);
        v3.x = asfloat(input.tangent0);
        v4.xy = input.texcoord0;
        v5.xyzw = input.color0;

        uint4 fxo_tmp_ssa_s1 = (asuint(v1.xxxx) >> ((8u).xxxx & 31u));
        uint4 fxo_tmp_ssa_s2 = (asuint(v1.xxxx) >> ((16u).xxxx & 31u));
        uint fxo_tmp_expr_s3 = fxo_tmp_ssa_s1.y;
        uint4 fxo_tmp_expr_s4 = uint4(fxo_tmp_expr_s3, fxo_tmp_ssa_s2.z, fxo_tmp_expr_s3, fxo_tmp_expr_s3);
        uint4 fxo_tmp_expr_s5 = (fxo_tmp_expr_s4 & uint4(255u, 255u, 0u, 0u));
        uint4 fxo_tmp_ssa_s6 = asuint((float4(uint4(fxo_tmp_expr_s5.x, fxo_tmp_expr_s5.x, fxo_tmp_expr_s5.y, fxo_tmp_expr_s5.x))));
        uint4 fxo_tmp_expr_s7 = (asuint(v1.xxxx) & (255u).xxxx);
        uint4 fxo_tmp_ssa_s8 = asuint((float4(uint4(fxo_tmp_expr_s7.w, fxo_tmp_expr_s7.w, fxo_tmp_expr_s7.w, fxo_tmp_expr_s7.w))));
        precise float4 fxo_tmp_precise_s9 = mad(asfloat(uint4(fxo_tmp_ssa_s8.x, fxo_tmp_ssa_s6.y, fxo_tmp_ssa_s6.z, fxo_tmp_ssa_s8.x)), float4(0.007874016f, 0.007874016f, 0.007874016f, 0.0f), float4(-1.0f, -1.0f, -1.0f, 0.0f));
        uint4 fxo_tmp_ssa_s10 = asuint((fxo_tmp_precise_s9));
        precise float4 fxo_tmp_precise_s11 = (asfloat(uint4(asuint(fxo_tmp_ssa_s10).x, asuint(fxo_tmp_ssa_s10).y, asuint(fxo_tmp_ssa_s10).z, asuint(fxo_tmp_ssa_s10).x)) * float4(g_furParams.x, g_furParams.y, g_furParams.z, g_furParams.w).xxxx);
        uint4 fxo_tmp_ssa_s12 = asuint((fxo_tmp_precise_s11));
        precise float4 fxo_tmp_precise_s13 = (asfloat(uint4(asuint(fxo_tmp_ssa_s12).x, asuint(fxo_tmp_ssa_s12).y, asuint(fxo_tmp_ssa_s12).z, asuint(fxo_tmp_ssa_s12).x)) * float4(-0.002f, -0.002f, -0.002f, 0.0f));
        uint4 fxo_tmp_ssa_s14 = asuint((fxo_tmp_precise_s13));
        uint fxo_width_137, fxo_height_137, fxo_depth_137, fxo_elements_137, fxo_levels_137, fxo_samples_137;
        furDisplacementAmplitude.GetDimensions(asint(((0.0f).xxxx).x), fxo_width_137, fxo_height_137, fxo_levels_137);
        fxo_depth_137 = 0u;
        uint4 fxo_ssa_137_0 = ((uint4)(uint4(fxo_width_137, fxo_height_137, fxo_depth_137, fxo_levels_137).xyzw));
        uint4 fxo_ssa_144_0 = asuint((float4(fxo_ssa_137_0.xyxx)));
        precise float4 fxo_precise_149 = (asfloat(uint4(fxo_ssa_144_0.x, fxo_ssa_144_0.y, fxo_ssa_144_0.x, fxo_ssa_144_0.x)) * v4.xyxx);
        uint4 fxo_ssa_149_0 = asuint((fxo_precise_149));
        uint4 fxo_ssa_156_0 = asuint((asfloat(int4(asfloat(uint4(asuint(fxo_ssa_149_0).x, asuint(fxo_ssa_149_0).y, asuint(fxo_ssa_149_0).x, asuint(fxo_ssa_149_0).x))))));
        uint4 fxo_tmp_ssa_s15 = asuint((float4(0.0f, 0.0f, 0.0f, 0.0f)));
        uint4 fxo_ssa_169_0 = asuint((furDisplacementAmplitude.Load(asint(uint4(fxo_ssa_156_0.x, fxo_ssa_156_0.y, fxo_tmp_ssa_s15.z, fxo_tmp_ssa_s15.w)).xyz).xyzw));
        precise float4 fxo_precise_176 = mad(asfloat(uint4(asuint(fxo_tmp_ssa_s14).x, asuint(fxo_tmp_ssa_s14).y, asuint(fxo_tmp_ssa_s14).z, asuint(fxo_tmp_ssa_s14).x)), asfloat(fxo_ssa_169_0.xyzx), v0.xyzx);
        uint4 fxo_ssa_176_0 = asuint((fxo_precise_176));
        uint fxo_expr_4 = asuint(fxo_ssa_176_0).y;
        precise float4 fxo_precise_185 = (asfloat(uint4(fxo_expr_4, fxo_expr_4, fxo_expr_4, fxo_expr_4)) * float4(g_world[1][0], g_world[1][1], g_world[1][2], g_world[1][3]).xyzx);
        uint4 fxo_ssa_185_0 = asuint((fxo_precise_185));
        uint fxo_expr_5 = asuint(fxo_ssa_176_0).x;
        precise float4 fxo_precise_193 = mad(asfloat(uint4(fxo_expr_5, fxo_expr_5, fxo_expr_5, fxo_expr_5)), float4(g_world[0][0], g_world[0][1], g_world[0][2], g_world[0][3]).xyzx, asfloat(uint4(asuint(fxo_ssa_185_0).x, asuint(fxo_ssa_185_0).y, asuint(fxo_ssa_185_0).z, asuint(fxo_ssa_185_0).x)));
        uint4 fxo_ssa_193_0 = asuint((fxo_precise_193));
        uint fxo_expr_6 = asuint(fxo_ssa_176_0).z;
        precise float4 fxo_precise_203 = mad(asfloat(uint4(fxo_expr_6, fxo_expr_6, fxo_expr_6, fxo_expr_6)), float4(g_world[2][0], g_world[2][1], g_world[2][2], g_world[2][3]).xyzx, asfloat(uint4(asuint(fxo_ssa_193_0).x, asuint(fxo_ssa_193_0).y, asuint(fxo_ssa_193_0).z, asuint(fxo_ssa_193_0).x)));
        uint4 fxo_ssa_203_0 = asuint((fxo_precise_203));
        precise float4 fxo_precise_213 = (asfloat(uint4(asuint(fxo_ssa_203_0).x, asuint(fxo_ssa_203_0).y, asuint(fxo_ssa_203_0).z, asuint(fxo_ssa_203_0).x)) + float4(g_world[3][0], g_world[3][1], g_world[3][2], g_world[3][3]).xyzx);
        uint4 fxo_ssa_213_0 = asuint((fxo_precise_213));
        uint fxo_tmp_expr_s16 = asuint(fxo_tmp_ssa_s10).y;
        precise float4 fxo_tmp_precise_s17 = (asfloat(uint4(fxo_tmp_expr_s16, fxo_tmp_expr_s16, fxo_tmp_expr_s16, fxo_tmp_expr_s16)) * float4(g_world[1][0], g_world[1][1], g_world[1][2], g_world[1][3]).xyzx);
        uint4 fxo_tmp_ssa_s18 = asuint((fxo_tmp_precise_s17));
        uint fxo_tmp_expr_s19 = asuint(fxo_tmp_ssa_s10).x;
        precise float4 fxo_tmp_precise_s20 = mad(asfloat(uint4(fxo_tmp_expr_s19, fxo_tmp_expr_s19, fxo_tmp_expr_s19, fxo_tmp_expr_s19)), float4(g_world[0][0], g_world[0][1], g_world[0][2], g_world[0][3]).xyxz, asfloat(uint4(asuint(fxo_tmp_ssa_s18).x, asuint(fxo_tmp_ssa_s18).y, asuint(fxo_tmp_ssa_s18).x, asuint(fxo_tmp_ssa_s18).z)));
        uint4 fxo_tmp_ssa_s21 = asuint((fxo_tmp_precise_s20));
        uint fxo_tmp_expr_s22 = asuint(fxo_tmp_ssa_s10).z;
        precise float4 fxo_tmp_precise_s23 = mad(asfloat(uint4(fxo_tmp_expr_s22, fxo_tmp_expr_s22, fxo_tmp_expr_s22, fxo_tmp_expr_s22)), float4(g_world[2][0], g_world[2][1], g_world[2][2], g_world[2][3]).xyzx, asfloat(uint4(asuint(fxo_tmp_ssa_s21).x, asuint(fxo_tmp_ssa_s21).y, asuint(fxo_tmp_ssa_s21).w, asuint(fxo_tmp_ssa_s21).x)));
        uint4 fxo_tmp_ssa_s24 = asuint((fxo_tmp_precise_s23));
        uint4 fxo_tmp_expr_s25 = asuint(fxo_tmp_ssa_s24);
        uint4 fxo_tmp_expr_s26 = uint4(fxo_tmp_expr_s25.x, fxo_tmp_expr_s25.y, fxo_tmp_expr_s25.z, fxo_tmp_expr_s25.x);
        float4 fxo_tmp_expr_s27 = asfloat(fxo_tmp_expr_s26);
        float4 fxo_tmp_expr_s28 = dot(fxo_tmp_expr_s27.xyz, fxo_tmp_expr_s27.xyz).xxxx;
        uint4 fxo_tmp_ssa_s29 = asuint((rsqrt(asfloat(uint4(asuint(fxo_tmp_expr_s28).w, asuint(fxo_tmp_expr_s28).w, asuint(fxo_tmp_expr_s28).w, asuint(fxo_tmp_expr_s28).w)))));
        precise float4 fxo_tmp_precise_s30 = (asfloat(uint4(fxo_tmp_ssa_s29.w, fxo_tmp_ssa_s29.w, fxo_tmp_ssa_s29.w, fxo_tmp_ssa_s29.w)) * asfloat(uint4(asuint(fxo_tmp_ssa_s24).x, asuint(fxo_tmp_ssa_s24).y, asuint(fxo_tmp_ssa_s24).z, asuint(fxo_tmp_ssa_s24).x)));
        o1.xyz = (fxo_tmp_precise_s30).xyz;
        precise float4 fxo_precise_268 = (asfloat(uint4(asuint(fxo_ssa_213_0).y, asuint(fxo_ssa_213_0).y, asuint(fxo_ssa_213_0).y, asuint(fxo_ssa_213_0).y)) * float4(g_jitteredViewProjMat[1][0], g_jitteredViewProjMat[1][1], g_jitteredViewProjMat[1][2], g_jitteredViewProjMat[1][3]));
        precise float4 fxo_precise_276 = mad(asfloat(uint4(asuint(fxo_ssa_213_0).x, asuint(fxo_ssa_213_0).x, asuint(fxo_ssa_213_0).x, asuint(fxo_ssa_213_0).x)), float4(g_jitteredViewProjMat[0][0], g_jitteredViewProjMat[0][1], g_jitteredViewProjMat[0][2], g_jitteredViewProjMat[0][3]), fxo_precise_268);
        precise float4 fxo_precise_286 = mad(asfloat(uint4(asuint(fxo_ssa_213_0).z, asuint(fxo_ssa_213_0).z, asuint(fxo_ssa_213_0).z, asuint(fxo_ssa_213_0).z)), float4(g_jitteredViewProjMat[2][0], g_jitteredViewProjMat[2][1], g_jitteredViewProjMat[2][2], g_jitteredViewProjMat[2][3]), fxo_precise_276);
        precise float4 fxo_precise_296 = (fxo_precise_286 + float4(g_jitteredViewProjMat[3][0], g_jitteredViewProjMat[3][1], g_jitteredViewProjMat[3][2], g_jitteredViewProjMat[3][3]));
        uint4 fxo_tmp_ssa_s31 = (asuint(v3.xxxx) >> ((8u).xxxx & 31u));
        uint4 fxo_tmp_ssa_s32 = (asuint(v3.xxxx) >> ((16u).xxxx & 31u));
        uint fxo_tmp_expr_s33 = fxo_tmp_ssa_s31.y;
        uint4 fxo_tmp_expr_s34 = uint4(fxo_tmp_expr_s33, fxo_tmp_ssa_s32.z, fxo_tmp_expr_s33, fxo_tmp_expr_s33);
        uint4 fxo_tmp_expr_s35 = (fxo_tmp_expr_s34 & uint4(255u, 255u, 0u, 0u));
        uint4 fxo_tmp_ssa_s36 = asuint((float4(uint4(fxo_tmp_expr_s35.x, fxo_tmp_expr_s35.x, fxo_tmp_expr_s35.y, fxo_tmp_expr_s35.x))));
        uint4 fxo_tmp_expr_s37 = (asuint(v3.xxxx) & (255u).xxxx);
        uint4 fxo_tmp_ssa_s38 = asuint((float4(uint4(fxo_tmp_expr_s37.w, fxo_tmp_expr_s37.w, fxo_tmp_expr_s37.w, fxo_tmp_expr_s37.w))));
        precise float4 fxo_tmp_precise_s39 = mad(asfloat(uint4(fxo_tmp_ssa_s38.x, fxo_tmp_ssa_s36.y, fxo_tmp_ssa_s36.z, fxo_tmp_ssa_s38.x)), float4(0.007874016f, 0.007874016f, 0.007874016f, 0.0f), float4(-1.0f, -1.0f, -1.0f, 0.0f));
        uint4 fxo_tmp_ssa_s40 = asuint((fxo_tmp_precise_s39));
        precise float4 fxo_tmp_precise_s41 = (asfloat(uint4(asuint(fxo_tmp_ssa_s40).y, asuint(fxo_tmp_ssa_s40).y, asuint(fxo_tmp_ssa_s40).y, asuint(fxo_tmp_ssa_s40).y)) * float4(g_world[1][0], g_world[1][1], g_world[1][2], g_world[1][3]).xyzx);
        uint4 fxo_tmp_ssa_s42 = asuint((fxo_tmp_precise_s41));
        precise float4 fxo_tmp_precise_s43 = mad(asfloat(uint4(asuint(fxo_tmp_ssa_s40).x, asuint(fxo_tmp_ssa_s40).x, asuint(fxo_tmp_ssa_s40).x, asuint(fxo_tmp_ssa_s40).x)), float4(g_world[0][0], g_world[0][1], g_world[0][2], g_world[0][3]).xyxz, asfloat(uint4(asuint(fxo_tmp_ssa_s42).x, asuint(fxo_tmp_ssa_s42).y, asuint(fxo_tmp_ssa_s42).x, asuint(fxo_tmp_ssa_s42).z)));
        uint4 fxo_tmp_ssa_s44 = asuint((fxo_tmp_precise_s43));
        precise float4 fxo_tmp_precise_s45 = mad(asfloat(uint4(asuint(fxo_tmp_ssa_s40).z, asuint(fxo_tmp_ssa_s40).z, asuint(fxo_tmp_ssa_s40).z, asuint(fxo_tmp_ssa_s40).z)), float4(g_world[2][0], g_world[2][1], g_world[2][2], g_world[2][3]).xyzx, asfloat(uint4(asuint(fxo_tmp_ssa_s44).x, asuint(fxo_tmp_ssa_s44).y, asuint(fxo_tmp_ssa_s44).w, asuint(fxo_tmp_ssa_s44).x)));
        uint4 fxo_tmp_ssa_s46 = asuint((fxo_tmp_precise_s45));
        uint4 fxo_tmp_expr_s47 = asuint(fxo_tmp_ssa_s46);
        uint4 fxo_tmp_expr_s48 = uint4(fxo_tmp_expr_s47.x, fxo_tmp_expr_s47.y, fxo_tmp_expr_s47.z, fxo_tmp_expr_s47.x);
        float4 fxo_tmp_expr_s49 = asfloat(fxo_tmp_expr_s48);
        float4 fxo_tmp_expr_s50 = dot(fxo_tmp_expr_s49.xyz, fxo_tmp_expr_s49.xyz).xxxx;
        uint4 fxo_tmp_ssa_s51 = asuint((rsqrt(asfloat(uint4(asuint(fxo_tmp_expr_s50).w, asuint(fxo_tmp_expr_s50).w, asuint(fxo_tmp_expr_s50).w, asuint(fxo_tmp_expr_s50).w)))));
        precise float4 fxo_tmp_precise_s52 = (asfloat(uint4(fxo_tmp_ssa_s51.w, fxo_tmp_ssa_s51.w, fxo_tmp_ssa_s51.w, fxo_tmp_ssa_s51.w)) * asfloat(uint4(asuint(fxo_tmp_ssa_s46).x, asuint(fxo_tmp_ssa_s46).y, asuint(fxo_tmp_ssa_s46).z, asuint(fxo_tmp_ssa_s46).x)));
        o2.xyz = (fxo_tmp_precise_s52).xyz;
        uint4 fxo_tmp_ssa_s53 = (asuint(v2.xxxx) >> ((8u).xxxx & 31u));
        uint4 fxo_tmp_ssa_s54 = (asuint(v2.xxxx) >> ((16u).xxxx & 31u));
        uint fxo_tmp_expr_s55 = fxo_tmp_ssa_s53.y;
        uint4 fxo_tmp_expr_s56 = uint4(fxo_tmp_expr_s55, fxo_tmp_ssa_s54.z, fxo_tmp_expr_s55, fxo_tmp_expr_s55);
        uint4 fxo_tmp_expr_s57 = (fxo_tmp_expr_s56 & uint4(255u, 255u, 0u, 0u));
        uint4 fxo_tmp_ssa_s58 = asuint((float4(uint4(fxo_tmp_expr_s57.x, fxo_tmp_expr_s57.x, fxo_tmp_expr_s57.y, fxo_tmp_expr_s57.x))));
        uint4 fxo_tmp_expr_s59 = (asuint(v2.xxxx) & (255u).xxxx);
        uint4 fxo_tmp_ssa_s60 = asuint((float4(uint4(fxo_tmp_expr_s59.w, fxo_tmp_expr_s59.w, fxo_tmp_expr_s59.w, fxo_tmp_expr_s59.w))));
        precise float4 fxo_tmp_precise_s61 = mad(asfloat(uint4(fxo_tmp_ssa_s60.x, fxo_tmp_ssa_s58.y, fxo_tmp_ssa_s58.z, fxo_tmp_ssa_s60.x)), float4(0.007874016f, 0.007874016f, 0.007874016f, 0.0f), float4(-1.0f, -1.0f, -1.0f, 0.0f));
        uint4 fxo_tmp_ssa_s62 = asuint((fxo_tmp_precise_s61));
        precise float4 fxo_tmp_precise_s63 = (asfloat(uint4(asuint(fxo_tmp_ssa_s62).y, asuint(fxo_tmp_ssa_s62).y, asuint(fxo_tmp_ssa_s62).y, asuint(fxo_tmp_ssa_s62).y)) * float4(g_world[1][0], g_world[1][1], g_world[1][2], g_world[1][3]).xyzx);
        uint4 fxo_tmp_ssa_s64 = asuint((fxo_tmp_precise_s63));
        precise float4 fxo_tmp_precise_s65 = mad(asfloat(uint4(asuint(fxo_tmp_ssa_s62).x, asuint(fxo_tmp_ssa_s62).x, asuint(fxo_tmp_ssa_s62).x, asuint(fxo_tmp_ssa_s62).x)), float4(g_world[0][0], g_world[0][1], g_world[0][2], g_world[0][3]).xyxz, asfloat(uint4(asuint(fxo_tmp_ssa_s64).x, asuint(fxo_tmp_ssa_s64).y, asuint(fxo_tmp_ssa_s64).x, asuint(fxo_tmp_ssa_s64).z)));
        uint4 fxo_tmp_ssa_s66 = asuint((fxo_tmp_precise_s65));
        precise float4 fxo_tmp_precise_s67 = mad(asfloat(uint4(asuint(fxo_tmp_ssa_s62).z, asuint(fxo_tmp_ssa_s62).z, asuint(fxo_tmp_ssa_s62).z, asuint(fxo_tmp_ssa_s62).z)), float4(g_world[2][0], g_world[2][1], g_world[2][2], g_world[2][3]).xyzx, asfloat(uint4(asuint(fxo_tmp_ssa_s66).x, asuint(fxo_tmp_ssa_s66).y, asuint(fxo_tmp_ssa_s66).w, asuint(fxo_tmp_ssa_s66).x)));
        uint4 fxo_tmp_ssa_s68 = asuint((fxo_tmp_precise_s67));
        uint4 fxo_tmp_expr_s69 = asuint(fxo_tmp_ssa_s68);
        uint4 fxo_tmp_expr_s70 = uint4(fxo_tmp_expr_s69.x, fxo_tmp_expr_s69.y, fxo_tmp_expr_s69.z, fxo_tmp_expr_s69.x);
        float4 fxo_tmp_expr_s71 = asfloat(fxo_tmp_expr_s70);
        float4 fxo_tmp_expr_s72 = dot(fxo_tmp_expr_s71.xyz, fxo_tmp_expr_s71.xyz).xxxx;
        uint4 fxo_tmp_ssa_s73 = asuint((rsqrt(asfloat(uint4(asuint(fxo_tmp_expr_s72).w, asuint(fxo_tmp_expr_s72).w, asuint(fxo_tmp_expr_s72).w, asuint(fxo_tmp_expr_s72).w)))));
        precise float4 fxo_tmp_precise_s74 = (asfloat(uint4(fxo_tmp_ssa_s73.w, fxo_tmp_ssa_s73.w, fxo_tmp_ssa_s73.w, fxo_tmp_ssa_s73.w)) * asfloat(uint4(asuint(fxo_tmp_ssa_s68).x, asuint(fxo_tmp_ssa_s68).y, asuint(fxo_tmp_ssa_s68).z, asuint(fxo_tmp_ssa_s68).x)));
        o3.xyz = (fxo_tmp_precise_s74).xyz;
        r0.xyzw = asuint(fxo_precise_296).xyzw;
        r1.xyz = asuint(fxo_ssa_176_0).xyz;
        r1.w = fxo_tmp_ssa_s73.w;
        r2.xyz = asuint(fxo_ssa_213_0).xyz;
        r2.w = fxo_ssa_169_0.w;
        r3.xyz = asuint(fxo_tmp_ssa_s68).xyz;
        r3.w = asuint(fxo_tmp_ssa_s66).w;
        r4.xyz = asuint(fxo_tmp_ssa_s64).xyz;
        if (asuint((asuint(float4(g_sunVisibility, asfloat(g_lightingQuality), asfloat((g_writeGBufferVelocityBranch) ? 0xffffffffu : 0u), asfloat((g_decalsBufferEnable) ? 0xffffffffu : 0u)).zzzz)).x) != 0u) {
            precise float4 fxo_tmp_precise_s75 = (asfloat(r1.yyyy) * float4(g_prevWorld[1][0], g_prevWorld[1][1], g_prevWorld[1][2], g_prevWorld[1][3]).xyzx);
            uint4 fxo_tmp_ssa_s76 = asuint((fxo_tmp_precise_s75));
            r3.xyz = fxo_tmp_ssa_s76.xyz;
            precise float4 fxo_tmp_precise_s77 = mad(asfloat(r1.xxxx), float4(g_prevWorld[0][0], g_prevWorld[0][1], g_prevWorld[0][2], g_prevWorld[0][3]).xyxz, asfloat(r3.xyxz));
            uint4 fxo_tmp_ssa_s78 = asuint((fxo_tmp_precise_s77));
            r1.xyw = fxo_tmp_ssa_s78.xyw;
            precise float4 fxo_tmp_precise_s79 = mad(asfloat(r1.zzzz), float4(g_prevWorld[2][0], g_prevWorld[2][1], g_prevWorld[2][2], g_prevWorld[2][3]).xyzx, asfloat(r1.xywx));
            uint4 fxo_tmp_ssa_s80 = asuint((fxo_tmp_precise_s79));
            r1.xyz = fxo_tmp_ssa_s80.xyz;
            precise float4 fxo_tmp_precise_s81 = (asfloat(r1.xyzx) + float4(g_prevWorld[3][0], g_prevWorld[3][1], g_prevWorld[3][2], g_prevWorld[3][3]).xyzx);
            uint4 fxo_tmp_ssa_s82 = asuint((fxo_tmp_precise_s81));
            r1.xyz = fxo_tmp_ssa_s82.xyz;
            precise float4 fxo_tmp_precise_s83 = (asfloat(r1.yyyy) * float4(g_reprojectionMat[1][0], g_reprojectionMat[1][1], g_reprojectionMat[1][2], g_reprojectionMat[1][3]).xywx);
            uint4 fxo_tmp_ssa_s84 = asuint((fxo_tmp_precise_s83));
            r3.xyz = fxo_tmp_ssa_s84.xyz;
            precise float4 fxo_tmp_precise_s85 = mad(asfloat(r1.xxxx), float4(g_reprojectionMat[0][0], g_reprojectionMat[0][1], g_reprojectionMat[0][2], g_reprojectionMat[0][3]).xyxw, asfloat(r3.xyxz));
            uint4 fxo_tmp_ssa_s86 = asuint((fxo_tmp_precise_s85));
            r1.xyw = fxo_tmp_ssa_s86.xyw;
            precise float4 fxo_tmp_precise_s87 = mad(asfloat(r1.zzzz), float4(g_reprojectionMat[2][0], g_reprojectionMat[2][1], g_reprojectionMat[2][2], g_reprojectionMat[2][3]).xywx, asfloat(r1.xywx));
            uint4 fxo_tmp_ssa_s88 = asuint((fxo_tmp_precise_s87));
            r1.xyz = fxo_tmp_ssa_s88.xyz;
            precise float4 fxo_tmp_precise_s89 = (asfloat(r1.xyzx) + float4(g_reprojectionMat[3][0], g_reprojectionMat[3][1], g_reprojectionMat[3][2], g_reprojectionMat[3][3]).xywx);
            uint4 fxo_tmp_ssa_s90 = asuint((fxo_tmp_precise_s89));
            r1.xyz = fxo_tmp_ssa_s90.xyz;
        }
        else {
            r1.xyz = asuint((float4(0.0f, 0.0f, 0.0f, 0.0f))).xyz;
        }
        o0.xyzw = (asfloat(r0)).xyzw;
        o5.w = (asfloat(r0.wwww)).w;
        o5.xyz = (asfloat(r2.xyzx)).xyz;
        o6.xyz = (asfloat(r1.xyzx)).xyz;
        o6.w = ((0.0f).xxxx).w;
        o7.xyzw = (v5).xyzw;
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
    else {
        uint value0;
        uint value1;
        uint2 value2;
        float2 value3;
        uint value4;
        float value5;
        precise float3 preciseValue6;
        precise float3 preciseValue7;
        precise float3 preciseValue8;
        precise float3 preciseValue9;
        precise float3 preciseValue10;
        precise float3 preciseValue11;
        precise float3 preciseValue12;
        precise float3 preciseValue13;
        precise float3 preciseValue14;
        precise float3 preciseValue15;
        float value16;
        float value17;
        precise float3 preciseValue18;
        precise float4 preciseValue19;
        precise float4 preciseValue20;
        precise float4 preciseValue21;
        precise float4 preciseValue22;
        uint value23;
        uint value24;
        uint2 value25;
        float2 value26;
        uint value27;
        float value28;
        precise float3 preciseValue29;
        precise float3 preciseValue30;
        precise float3 preciseValue31;
        precise float3 preciseValue32;
        float value33;
        float value34;
        precise float3 preciseValue35;
        uint value36;
        uint value37;
        uint2 value38;
        float2 value39;
        uint value40;
        float value41;
        precise float3 preciseValue42;
        precise float3 preciseValue43;
        precise float3 preciseValue44;
        precise float3 preciseValue45;
        float value46;
        float value47;
        precise float3 preciseValue48;
        float dxbcRegister0_0_0;
        float dxbcRegister0_0_1;
        float dxbcRegister0_0_2;
        float dxbcRegister0_0_3;
        float dxbcRegister0_1_0;
        float dxbcRegister0_1_1;
        float dxbcRegister0_1_2;
        float dxbcRegister0_1_3;
        float dxbcRegister0_2_0;
        float dxbcRegister0_2_1;
        float dxbcRegister0_2_2;
        float dxbcRegister0_3_0;
        float dxbcRegister0_3_1;
        float dxbcRegister0_3_2;
        float dxbcRegister0_3_3;
        float dxbcRegister0_4_0;
        float dxbcRegister0_4_1;
        float dxbcRegister0_4_2;
        float dxbcRegister2_1_0;
        float dxbcRegister2_1_1;
        float dxbcRegister2_1_2;
        float dxbcRegister2_2_0;
        float dxbcRegister2_2_1;
        float dxbcRegister2_2_2;
        float dxbcRegister2_3_0;
        float dxbcRegister2_3_1;
        float dxbcRegister2_3_2;
        uint value49;
        precise float3 preciseValue50;
        precise float3 preciseValue51;
        precise float3 preciseValue52;
        precise float3 preciseValue53;
        precise float3 preciseValue54;
        precise float3 preciseValue55;
        precise float3 preciseValue56;
        precise float3 preciseValue57;
        float dxbcMoveSnapshot0;
        float dxbcMoveSnapshot1;
        float dxbcMoveSnapshot2;
        float dxbcMoveSnapshot3;
        float dxbcMoveSnapshot4;
        float dxbcMoveSnapshot5;
        float dxbcMoveSnapshot6;
        float dxbcRegister2_0_0;
        float dxbcRegister2_0_1;
        float dxbcRegister2_0_2;
        float dxbcRegister2_0_3;
        float dxbcMoveSnapshot7;
        float dxbcRegister2_5_3;
        float dxbcMoveSnapshot8;
        float dxbcMoveSnapshot9;
        float dxbcMoveSnapshot10;
        float dxbcRegister2_5_0;
        float dxbcRegister2_5_1;
        float dxbcRegister2_5_2;
        float dxbcMoveSnapshot11;
        float dxbcMoveSnapshot12;
        float dxbcMoveSnapshot13;
        float dxbcRegister2_6_0;
        float dxbcRegister2_6_1;
        float dxbcRegister2_6_2;
        float dxbcMoveSnapshot14;
        float dxbcRegister2_6_3;
        float dxbcMoveSnapshot15;
        float dxbcMoveSnapshot16;
        float dxbcMoveSnapshot17;
        float dxbcMoveSnapshot18;
        float dxbcRegister2_7_0;
        float dxbcRegister2_7_1;
        float dxbcRegister2_7_2;
        float dxbcRegister2_7_3;
        float dxbcMoveSnapshot19;
        float dxbcMoveSnapshot20;
        float dxbcRegister2_4_0;
        float dxbcRegister2_4_1;
        value0 = (input.normal0 >> uint(8u));
        value1 = (input.normal0 >> uint(16u));
        value2 = (uint2(value0, value1) & uint2(255u, 255u));
        value3 = float2(value2);
        value4 = (input.normal0 & uint(255u));
        value5 = float(value4);
        preciseValue6 = mad(float3(value5, value3), float3(0.007874016f, 0.007874016f, 0.007874016f), float3(-1.0f,
            -1.0f, -1.0f));
        preciseValue7 = (preciseValue6 * float3(g_furParams.x, g_furParams.x, g_furParams.x));
        preciseValue8 = mad(preciseValue7, float3(-0.002f, -0.002f, -0.002f), input.position0.xyz);
        preciseValue9 = (preciseValue8.yyy * float3(g_world[1][0], g_world[1][1], g_world[1][2]));
        preciseValue10 = mad(preciseValue8.xxx, float3(g_world[0][0], g_world[0][1], g_world[0][2]), preciseValue9);
        preciseValue11 = mad(preciseValue8.zzz, float3(g_world[2][0], g_world[2][1], g_world[2][2]),
            preciseValue10);
        preciseValue12 = (preciseValue11 + float3(g_world[3][0], g_world[3][1], g_world[3][2]));
        preciseValue13 = (preciseValue6.yyy * float3(g_world[1][0], g_world[1][1], g_world[1][2]));
        preciseValue14 = mad(preciseValue6.xxx, float3(g_world[0][0], g_world[0][1], g_world[0][2]),
            preciseValue13);
        preciseValue15 = mad(preciseValue6.zzz, float3(g_world[2][0], g_world[2][1], g_world[2][2]),
            preciseValue14);
        value16 = dot(preciseValue15, preciseValue15);
        value17 = rsqrt(value16);
        preciseValue18 = (float3(rsqrt(value16), rsqrt(value16), rsqrt(value16)) * preciseValue15);
        preciseValue19 = (preciseValue12.yyyy * float4(g_jitteredViewProjMat[1][0], g_jitteredViewProjMat[1][1],
            g_jitteredViewProjMat[1][2], g_jitteredViewProjMat[1][3]));
        preciseValue20 = mad(preciseValue12.xxxx, float4(g_jitteredViewProjMat[0][0], g_jitteredViewProjMat[0][1],
            g_jitteredViewProjMat[0][2], g_jitteredViewProjMat[0][3]), preciseValue19);
        preciseValue21 = mad(preciseValue12.zzzz, float4(g_jitteredViewProjMat[2][0], g_jitteredViewProjMat[2][1],
            g_jitteredViewProjMat[2][2], g_jitteredViewProjMat[2][3]), preciseValue20);
        preciseValue22 = (preciseValue21 + float4(g_jitteredViewProjMat[3][0], g_jitteredViewProjMat[3][1],
            g_jitteredViewProjMat[3][2], g_jitteredViewProjMat[3][3]));
        value23 = (input.tangent0 >> uint(8u));
        value24 = (input.tangent0 >> uint(16u));
        value25 = (uint2(value23, value24) & uint2(255u, 255u));
        value26 = float2(value25);
        value27 = (input.tangent0 & uint(255u));
        value28 = float(value27);
        preciseValue29 = mad(float3(value28, value26), float3(0.007874016f, 0.007874016f, 0.007874016f),
            float3(-1.0f, -1.0f, -1.0f));
        preciseValue30 = (preciseValue29.yyy * float3(g_world[1][0], g_world[1][1], g_world[1][2]));
        preciseValue31 = mad(preciseValue29.xxx, float3(g_world[0][0], g_world[0][1], g_world[0][2]),
            preciseValue30);
        preciseValue32 = mad(preciseValue29.zzz, float3(g_world[2][0], g_world[2][1], g_world[2][2]),
            preciseValue31);
        value33 = dot(preciseValue32, preciseValue32);
        value34 = rsqrt(value33);
        preciseValue35 = (float3(rsqrt(value33), rsqrt(value33), rsqrt(value33)) * preciseValue32);
        value36 = (input.binormal0 >> uint(8u));
        value37 = (input.binormal0 >> uint(16u));
        value38 = (uint2(value36, value37) & uint2(255u, 255u));
        value39 = float2(value38);
        value40 = (input.binormal0 & uint(255u));
        value41 = float(value40);
        preciseValue42 = mad(float3(value41, value39), float3(0.007874016f, 0.007874016f, 0.007874016f),
            float3(-1.0f, -1.0f, -1.0f));
        preciseValue43 = (preciseValue42.yyy * float3(g_world[1][0], g_world[1][1], g_world[1][2]));
        preciseValue44 = mad(preciseValue42.xxx, float3(g_world[0][0], g_world[0][1], g_world[0][2]),
            preciseValue43);
        preciseValue45 = mad(preciseValue42.zzz, float3(g_world[2][0], g_world[2][1], g_world[2][2]),
            preciseValue44);
        value46 = dot(preciseValue45, preciseValue45);
        value47 = rsqrt(value46);
        preciseValue48 = (float3(rsqrt(value46), rsqrt(value46), rsqrt(value46)) * preciseValue45);
        dxbcRegister0_0_0 = preciseValue22.x;
        dxbcRegister0_0_1 = preciseValue22.y;
        dxbcRegister0_0_2 = preciseValue22.z;
        dxbcRegister0_0_3 = preciseValue22.w;
        dxbcRegister0_1_0 = preciseValue8.x;
        dxbcRegister0_1_1 = preciseValue8.y;
        dxbcRegister0_1_2 = preciseValue8.z;
        dxbcRegister0_1_3 = value47.x;
        dxbcRegister0_2_0 = preciseValue12.x;
        dxbcRegister0_2_1 = preciseValue12.y;
        dxbcRegister0_2_2 = preciseValue12.z;
        dxbcRegister0_3_0 = preciseValue45.x;
        dxbcRegister0_3_1 = preciseValue45.y;
        dxbcRegister0_3_2 = preciseValue45.z;
        dxbcRegister0_3_3 = preciseValue44.z;
        dxbcRegister0_4_0 = preciseValue43.x;
        dxbcRegister0_4_1 = preciseValue43.y;
        dxbcRegister0_4_2 = preciseValue43.z;
        dxbcRegister2_1_0 = preciseValue18.x;
        dxbcRegister2_1_1 = preciseValue18.y;
        dxbcRegister2_1_2 = preciseValue18.z;
        dxbcRegister2_2_0 = preciseValue35.x;
        dxbcRegister2_2_1 = preciseValue35.y;
        dxbcRegister2_2_2 = preciseValue35.z;
        dxbcRegister2_3_0 = preciseValue48.x;
        dxbcRegister2_3_1 = preciseValue48.y;
        dxbcRegister2_3_2 = preciseValue48.z;
        value49 = asuint((g_writeGBufferVelocityBranch) ? 0xffffffffu : 0u);
        if ((value49.x != 0)) {
            preciseValue50 = (float3(dxbcRegister0_1_1, dxbcRegister0_1_1, dxbcRegister0_1_1) * 
                float3(g_prevWorld[1][0], g_prevWorld[1][1], g_prevWorld[1][2]));
            dxbcRegister0_3_0 = preciseValue50.x;
            dxbcRegister0_3_1 = preciseValue50.y;
            dxbcRegister0_3_2 = preciseValue50.z;
            preciseValue51 = mad(float3(dxbcRegister0_1_0, dxbcRegister0_1_0, dxbcRegister0_1_0),
                float3(g_prevWorld[0][0], g_prevWorld[0][1], g_prevWorld[0][2]), float3(dxbcRegister0_3_0,
                dxbcRegister0_3_1, dxbcRegister0_3_2));
            dxbcRegister0_1_0 = preciseValue51.x;
            dxbcRegister0_1_1 = preciseValue51.y;
            dxbcRegister0_1_3 = preciseValue51.z;
            preciseValue52 = mad(float3(dxbcRegister0_1_2, dxbcRegister0_1_2, dxbcRegister0_1_2),
                float3(g_prevWorld[2][0], g_prevWorld[2][1], g_prevWorld[2][2]), float3(dxbcRegister0_1_0,
                dxbcRegister0_1_1, dxbcRegister0_1_3));
            dxbcRegister0_1_0 = preciseValue52.x;
            dxbcRegister0_1_1 = preciseValue52.y;
            dxbcRegister0_1_2 = preciseValue52.z;
            preciseValue53 = (float3(dxbcRegister0_1_0, dxbcRegister0_1_1, dxbcRegister0_1_2) + 
                float3(g_prevWorld[3][0], g_prevWorld[3][1], g_prevWorld[3][2]));
            dxbcRegister0_1_0 = preciseValue53.x;
            dxbcRegister0_1_1 = preciseValue53.y;
            dxbcRegister0_1_2 = preciseValue53.z;
            preciseValue54 = (float3(dxbcRegister0_1_1, dxbcRegister0_1_1, dxbcRegister0_1_1) * 
                float3(g_reprojectionMat[1][0], g_reprojectionMat[1][1], g_reprojectionMat[1][3]));
            dxbcRegister0_3_0 = preciseValue54.x;
            dxbcRegister0_3_1 = preciseValue54.y;
            dxbcRegister0_3_2 = preciseValue54.z;
            preciseValue55 = mad(float3(dxbcRegister0_1_0, dxbcRegister0_1_0, dxbcRegister0_1_0),
                float3(g_reprojectionMat[0][0], g_reprojectionMat[0][1], g_reprojectionMat[0][3]),
                float3(dxbcRegister0_3_0, dxbcRegister0_3_1, dxbcRegister0_3_2));
            dxbcRegister0_1_0 = preciseValue55.x;
            dxbcRegister0_1_1 = preciseValue55.y;
            dxbcRegister0_1_3 = preciseValue55.z;
            preciseValue56 = mad(float3(dxbcRegister0_1_2, dxbcRegister0_1_2, dxbcRegister0_1_2),
                float3(g_reprojectionMat[2][0], g_reprojectionMat[2][1], g_reprojectionMat[2][3]),
                float3(dxbcRegister0_1_0, dxbcRegister0_1_1, dxbcRegister0_1_3));
            dxbcRegister0_1_0 = preciseValue56.x;
            dxbcRegister0_1_1 = preciseValue56.y;
            dxbcRegister0_1_2 = preciseValue56.z;
            preciseValue57 = (float3(dxbcRegister0_1_0, dxbcRegister0_1_1, dxbcRegister0_1_2) + 
                float3(g_reprojectionMat[3][0], g_reprojectionMat[3][1], g_reprojectionMat[3][3]));
            dxbcRegister0_1_0 = preciseValue57.x;
            dxbcRegister0_1_1 = preciseValue57.y;
            dxbcRegister0_1_2 = preciseValue57.z;
        }
        else {
            dxbcMoveSnapshot0 = 0.0f;
            dxbcMoveSnapshot1 = 0.0f;
            dxbcMoveSnapshot2 = 0.0f;
            dxbcRegister0_1_0 = dxbcMoveSnapshot0;
            dxbcRegister0_1_1 = dxbcMoveSnapshot1;
            dxbcRegister0_1_2 = dxbcMoveSnapshot2;
        }
        dxbcMoveSnapshot3 = dxbcRegister0_0_0;
        dxbcMoveSnapshot4 = dxbcRegister0_0_1;
        dxbcMoveSnapshot5 = dxbcRegister0_0_2;
        dxbcMoveSnapshot6 = dxbcRegister0_0_3;
        dxbcRegister2_0_0 = dxbcMoveSnapshot3;
        dxbcRegister2_0_1 = dxbcMoveSnapshot4;
        dxbcRegister2_0_2 = dxbcMoveSnapshot5;
        dxbcRegister2_0_3 = dxbcMoveSnapshot6;
        dxbcMoveSnapshot7 = dxbcRegister0_0_3;
        dxbcRegister2_5_3 = dxbcMoveSnapshot7;
        dxbcMoveSnapshot8 = dxbcRegister0_2_0;
        dxbcMoveSnapshot9 = dxbcRegister0_2_1;
        dxbcMoveSnapshot10 = dxbcRegister0_2_2;
        dxbcRegister2_5_0 = dxbcMoveSnapshot8;
        dxbcRegister2_5_1 = dxbcMoveSnapshot9;
        dxbcRegister2_5_2 = dxbcMoveSnapshot10;
        dxbcMoveSnapshot11 = dxbcRegister0_1_0;
        dxbcMoveSnapshot12 = dxbcRegister0_1_1;
        dxbcMoveSnapshot13 = dxbcRegister0_1_2;
        dxbcRegister2_6_0 = dxbcMoveSnapshot11;
        dxbcRegister2_6_1 = dxbcMoveSnapshot12;
        dxbcRegister2_6_2 = dxbcMoveSnapshot13;
        dxbcMoveSnapshot14 = 0.0f;
        dxbcRegister2_6_3 = dxbcMoveSnapshot14;
        dxbcMoveSnapshot15 = input.color0.x;
        dxbcMoveSnapshot16 = input.color0.y;
        dxbcMoveSnapshot17 = input.color0.z;
        dxbcMoveSnapshot18 = input.color0.w;
        dxbcRegister2_7_0 = dxbcMoveSnapshot15;
        dxbcRegister2_7_1 = dxbcMoveSnapshot16;
        dxbcRegister2_7_2 = dxbcMoveSnapshot17;
        dxbcRegister2_7_3 = dxbcMoveSnapshot18;
        dxbcMoveSnapshot19 = input.texcoord0.x;
        dxbcMoveSnapshot20 = input.texcoord0.y;
        dxbcRegister2_4_0 = dxbcMoveSnapshot19;
        dxbcRegister2_4_1 = dxbcMoveSnapshot20;
        output.sv_position0 = float4(dxbcRegister2_0_0, dxbcRegister2_0_1, dxbcRegister2_0_2, dxbcRegister2_0_3);
        output.texcoord1 = float3(dxbcRegister2_1_0, dxbcRegister2_1_1, dxbcRegister2_1_2);
        output.texcoord2 = float3(dxbcRegister2_2_0, dxbcRegister2_2_1, dxbcRegister2_2_2);
        output.texcoord3 = float3(dxbcRegister2_3_0, dxbcRegister2_3_1, dxbcRegister2_3_2);
        output.texcoord0 = float2(dxbcRegister2_4_0, dxbcRegister2_4_1);
        output.texcoord4 = float4(dxbcRegister2_5_0, dxbcRegister2_5_1, dxbcRegister2_5_2, dxbcRegister2_5_3);
        output.texcoord5 = float4(dxbcRegister2_6_0, dxbcRegister2_6_1, dxbcRegister2_6_2, dxbcRegister2_6_3);
        output.texcoord7 = float4(dxbcRegister2_7_0, dxbcRegister2_7_1, dxbcRegister2_7_2, dxbcRegister2_7_3);
    }
    return output;
}

PS_OUTPUT fxo_entry1(VS_OUTPUT input, bool input8 : SV_IsFrontFace, uniform bool AlphaTestEnable,
    uniform bool DitherTestEnable, uniform bool WriteGBufferVelocity)
{
    PS_OUTPUT output;
    float2 value19 = applyOverlay ? float2(134.0, 198.0) : float2(6.0, 70.0);
    float value20 = g_enableTerrainBlending ? value19.y : value19.x;
    float4 furMapSample = tex2D(furSmlSampler, input.texcoord0 * g_furParams2.x);
    float2 sum = furMapSample.xz * 2.0 - 1.0;
    float4 normalMapSample = tex2D(normalSmlSampler, input.texcoord0);
    float sum1 = 1.0 - normalMapSample.x;
    float3 sum2 = sum.x * input.texcoord2 + sum.y * input.texcoord3;
    float3 product1 = tex2D(albedoSmlSampler, input.texcoord0).xyz * g_rootColor.xyz;
    output.sv_target0 = float4(lerp(tex2D(metallicGlossSmlSampler, input.texcoord0).xy, g_furParams2.zy,
        furMapSample.y), normalMapSample.z, (0.0 < input.texcoord5.w ? value20 + 32.0 : value20) * 0.003921569);
    output.sv_target1 = float4(normalize(sqrt(1.0 - min(dot(sum, sum), 1.0)) * input.texcoord1 + sum2) * 0.5 + 0.5,
        sum1);
    output.sv_target2 = float4(product1 * 2.0, 0.011764707);
    if (WriteGBufferVelocity)
    {
        output.sv_target3.xy = input.sv_position0.xy * g_TAAParams.zw - input.texcoord5.xy / input.texcoord5.z;
    }
    else
    {
        output.sv_target3.xy = 0.0;
    }
    output.sv_target3.zw = 0.0;
    output.sv_target4 = 0.0;
    if (DitherTestEnable)
    {
        float2 product = input.sv_position0.xy * 8.0;
        float4 value = product.yyxx >= -product.yyxx ? float4(8.0, 0.125, 8.0, 0.125)
            : float4(-8.0, -0.125, -8.0, -0.125);
        uint2 value1 = uint2(frac(value.yw * input.sv_position0.yx) * value.xz);
        uint value2 = value1.x + (value1.y << 3u);
        float value3 = value2 == 62u ? 0.83076924 : 0.33846155;
        bool condition = value2 == 61u;
        float value4 = value2 == 58u ? 0.86153847 : value2 == 59u ? 0.36923078 : value2 == 60u ? 0.95384616 : condition
            ? 0.46153846 : value3;
        bool condition1 = value2 == 57u;
        float value5 = value2 == 54u ? 0.092307694 : value2 == 55u ? 0.5846154 : value2 == 56u ? 0.9846154 : condition1
            ? 0.4923077 : value4;
        bool condition2 = value2 == 53u;
        float value6 = value2 == 50u ? 0.12307692 : value2 == 51u ? 0.61538464 : value2 == 52u ? 0.21538462
            : condition2 ? 0.7076923 : value5;
        bool condition3 = value2 == 49u;
        float value7 = value2 == 46u ? 0.8923077 : value2 == 47u ? 0.4 : value2 == 48u ? 0.24615385 : condition3
            ? 0.73846155 : value6;
        bool condition4 = value2 == 45u;
        float value8 = value2 == 42u ? 0.9230769 : value2 == 43u ? 0.43076923 : value2 == 44u ? 0.7692308 : condition4
            ? 0.2769231 : value7;
        bool condition5 = value2 == 41u;
        float value9 = value2 == 38u ? 0.15384616 : value2 == 39u ? 0.64615387 : value2 == 40u ? 0.8 : condition5
            ? 0.30769232 : value8;
        bool condition6 = value2 == 37u;
        float value10 = value2 == 34u ? 0.18461539 : value2 == 35u ? 0.6769231 : value2 == 36u ? 0.03076923
            : condition6 ? 0.52307695 : value9;
        bool condition7 = value2 == 33u;
        float value11 = value2 == 30u ? 0.84615386 : value2 == 31u ? 0.35384616 : value2 == 32u ? 0.06153846
            : condition7 ? 0.5538462 : value10;
        bool condition8 = value2 == 29u;
        float value12 = value2 == 26u ? 0.8153846 : value2 == 27u ? 0.32307693 : value2 == 28u ? 0.9692308 : condition8
            ? 0.47692308 : value11;
        bool condition9 = value2 == 25u;
        float value13 = value2 == 22u ? 0.10769231 : value2 == 23u ? 0.6 : value2 == 24u ? 0.93846154 : condition9
            ? 0.44615385 : value12;
        bool condition10 = value2 == 21u;
        float value14 = value2 == 18u ? 0.07692308 : value2 == 19u ? 0.5692308 : value2 == 20u ? 0.23076923
            : condition10 ? 0.72307694 : value13;
        bool condition11 = value2 == 17u;
        float value15 = value2 == 14u ? 0.9076923 : value2 == 15u ? 0.41538462 : value2 == 16u ? 0.2 : condition11
            ? 0.6923077 : value14;
        bool condition12 = value2 == 13u;
        float value16 = value2 == 10u ? 0.8769231 : value2 == 11u ? 0.3846154 : value2 == 12u ? 0.7846154 : condition12
            ? 0.2923077 : value15;
        bool condition13 = value2 == 9u;
        float value17 = value2 == 6u ? 0.16923077 : value2 == 7u ? 0.6615385 : value2 == 8u ? 0.75384617 : condition13
            ? 0.26153848 : value16;
        bool condition14 = value2 == 5u;
        float value18 = value2 == 2u ? 0.13846155 : value2 == 3u ? 0.63076925 : value2 == 4u ? 0.046153847
            : condition14 ? 0.53846157 : value17;
        if (g_ditherCoeff * 0.01 - (value2 == 0u ? 0.015384615 : value2 == 1u ? 0.50769234 : value18) - 0.0001 < 0.0)
        {
            discard;
        }
    }
    return output;
}

VS_OUTPUT fxo_entry2(VS_INPUT input, uniform bool UseFurAmplitudeTexture)
{
    VS_OUTPUT output;
    float3 transformed = mul(float4(input.position0.xyz, 1.0), g_world).xyz;
    float value = float(input.normal0 >> 8u & 255u);
    float value1 = float(input.normal0 >> 16u & 255u);
    float4 transformed1 = mul(float4(transformed, 1.0), g_jitteredViewProjMat);
    float value2 = float(input.tangent0 >> 8u & 255u);
    float value3 = float(input.tangent0 >> 16u & 255u);
    float value4 = float(input.binormal0 >> 8u & 255u);
    float value5 = float(input.binormal0 >> 16u & 255u);
    float3 value6;
    if (g_writeGBufferVelocityBranch)
    {
        value6 = mul(float4(mul(float4(input.position0.xyz, 1.0), g_prevWorld).xyz, 1.0), g_reprojectionMat).xyw;
    }
    else
    {
        value6 = 0.0;
    }
    output.sv_position0 = transformed1;
    output.texcoord1 = normalize(mul(float3(float(input.normal0 & 255u) * 0.007874016 - 1.0, value * 0.007874016 - 1.0,
        value1 * 0.007874016 - 1.0), (float3x3)g_world));
    output.texcoord2 = normalize(mul(float3(float(input.tangent0 & 255u) * 0.007874016 - 1.0, value2 * 0.007874016
        - 1.0, value3 * 0.007874016 - 1.0), (float3x3)g_world));
    output.texcoord3 = normalize(mul(float3(float(input.binormal0 & 255u) * 0.007874016 - 1.0, value4 * 0.007874016
        - 1.0, value5 * 0.007874016 - 1.0), (float3x3)g_world));
    output.texcoord0 = input.texcoord0;
    output.texcoord4 = float4(transformed, transformed1.w);
    output.texcoord5 = float4(value6, 0.0);
    output.texcoord7 = input.color0;
    return output;
}

PS_OUTPUT fxo_entry3(VS_OUTPUT input, bool input8 : SV_IsFrontFace, uniform bool AlphaTestEnable,
    uniform bool DitherTestEnable, uniform bool WriteGBufferVelocity)
{
    PS_OUTPUT output;
    float2 product2 = input.texcoord0 * g_furParams2.x;
    float sum = sin(tex2D(furSmlSampler, product2).x * g_furParams.z * 6.283185 + g_time.x * 2.0) * 0.2 + 1.0;
    float4 normalMapSample = tex2D(normalSmlSampler, input.texcoord0);
    float4 furMapSample = tex2D(furSmlSampler, sum * ((normalMapSample.wy * 2.0 - 1.0) * g_furParams.w * 0.16666667)
        * 0.05 + product2);
    float sum1 = 0.16666667 - g_furParams2.w;
    float factor = saturate((furMapSample.y - sum1) / (saturate(g_furParams2.w + 0.16666667) - sum1));
    float2 value19 = applyOverlay ? float2(134.0, 198.0) : float2(6.0, 70.0);
    float value20 = g_enableTerrainBlending ? value19.y : value19.x;
    float2 sum2 = furMapSample.xz * 2.0 - 1.0;
    float sum3 = 1.0 - normalMapSample.x;
    float3 sum4 = sum2.x * input.texcoord2 + sum2.y * input.texcoord3;
    float3 product3 = lerp(g_rootColor.xyz, g_tipColor.xyz, 0.16666667) * tex2D(albedoSmlSampler, input.texcoord0).xyz;
    output.sv_target0 = float4(lerp(tex2D(metallicGlossSmlSampler, input.texcoord0).xy, g_furParams2.zy,
        furMapSample.y), normalMapSample.z, (0.0 < input.texcoord5.w ? value20 + 32.0 : value20) * 0.003921569);
    output.sv_target1 = float4(normalize(sqrt(1.0 - min(dot(sum2, sum2), 1.0)) * input.texcoord1 + sum4) * 0.5 + 0.5,
        sum3);
    output.sv_target2 = float4(product3 * 2.0, 0.011764707);
    if (WriteGBufferVelocity)
    {
        output.sv_target3.xy = input.sv_position0.xy * g_TAAParams.zw - input.texcoord5.xy / input.texcoord5.z;
    }
    else
    {
        output.sv_target3.xy = 0.0;
    }
    output.sv_target3.zw = 0.0;
    output.sv_target4 = 0.0;
    if (DitherTestEnable)
    {
        float2 product = input.sv_position0.xy * 8.0;
        float4 value = product.yyxx >= -product.yyxx ? float4(8.0, 0.125, 8.0, 0.125)
            : float4(-8.0, -0.125, -8.0, -0.125);
        uint2 value1 = uint2(frac(value.yw * input.sv_position0.yx) * value.xz);
        uint value2 = value1.x + (value1.y << 3u);
        float value3 = value2 == 62u ? 0.83076924 : 0.33846155;
        bool condition = value2 == 61u;
        float value4 = value2 == 58u ? 0.86153847 : value2 == 59u ? 0.36923078 : value2 == 60u ? 0.95384616 : condition
            ? 0.46153846 : value3;
        bool condition1 = value2 == 57u;
        float value5 = value2 == 54u ? 0.092307694 : value2 == 55u ? 0.5846154 : value2 == 56u ? 0.9846154 : condition1
            ? 0.4923077 : value4;
        bool condition2 = value2 == 53u;
        float value6 = value2 == 50u ? 0.12307692 : value2 == 51u ? 0.61538464 : value2 == 52u ? 0.21538462
            : condition2 ? 0.7076923 : value5;
        bool condition3 = value2 == 49u;
        float value7 = value2 == 46u ? 0.8923077 : value2 == 47u ? 0.4 : value2 == 48u ? 0.24615385 : condition3
            ? 0.73846155 : value6;
        bool condition4 = value2 == 45u;
        float value8 = value2 == 42u ? 0.9230769 : value2 == 43u ? 0.43076923 : value2 == 44u ? 0.7692308 : condition4
            ? 0.2769231 : value7;
        bool condition5 = value2 == 41u;
        float value9 = value2 == 38u ? 0.15384616 : value2 == 39u ? 0.64615387 : value2 == 40u ? 0.8 : condition5
            ? 0.30769232 : value8;
        bool condition6 = value2 == 37u;
        float value10 = value2 == 34u ? 0.18461539 : value2 == 35u ? 0.6769231 : value2 == 36u ? 0.03076923
            : condition6 ? 0.52307695 : value9;
        bool condition7 = value2 == 33u;
        float value11 = value2 == 30u ? 0.84615386 : value2 == 31u ? 0.35384616 : value2 == 32u ? 0.06153846
            : condition7 ? 0.5538462 : value10;
        bool condition8 = value2 == 29u;
        float value12 = value2 == 26u ? 0.8153846 : value2 == 27u ? 0.32307693 : value2 == 28u ? 0.9692308 : condition8
            ? 0.47692308 : value11;
        bool condition9 = value2 == 25u;
        float value13 = value2 == 22u ? 0.10769231 : value2 == 23u ? 0.6 : value2 == 24u ? 0.93846154 : condition9
            ? 0.44615385 : value12;
        bool condition10 = value2 == 21u;
        float value14 = value2 == 18u ? 0.07692308 : value2 == 19u ? 0.5692308 : value2 == 20u ? 0.23076923
            : condition10 ? 0.72307694 : value13;
        bool condition11 = value2 == 17u;
        float value15 = value2 == 14u ? 0.9076923 : value2 == 15u ? 0.41538462 : value2 == 16u ? 0.2 : condition11
            ? 0.6923077 : value14;
        bool condition12 = value2 == 13u;
        float value16 = value2 == 10u ? 0.8769231 : value2 == 11u ? 0.3846154 : value2 == 12u ? 0.7846154 : condition12
            ? 0.2923077 : value15;
        bool condition13 = value2 == 9u;
        float value17 = value2 == 6u ? 0.16923077 : value2 == 7u ? 0.6615385 : value2 == 8u ? 0.75384617 : condition13
            ? 0.26153848 : value16;
        bool condition14 = value2 == 5u;
        float value18 = value2 == 2u ? 0.13846155 : value2 == 3u ? 0.63076925 : value2 == 4u ? 0.046153847
            : condition14 ? 0.53846157 : value17;
        if (g_ditherCoeff * 0.01 - (value2 == 0u ? 0.015384615 : value2 == 1u ? 0.50769234 : value18) - 0.0001 < 0.0)
        {
            discard;
        }
    }
    if (WriteGBufferVelocity)
    {
        float product1 = (input.sv_position0.y * 2.0 + input.sv_position0.x + g_TAAParams2.x - 1.5) * 0.2;
        if ((frac(product1) * 5.0 + frac(dot(float2(2.4084506, 3.2535212), input.sv_position0.xy))) * 0.16666667
            + factor - 1.0 < 0.0)
        {
            discard;
        }
    }
    else if (factor - 0.5 < 0.0)
    {
        discard;
    }
    return output;
}

VS_OUTPUT fxo_entry4(VS_INPUT input, uniform bool UseFurAmplitudeTexture)
{
    VS_OUTPUT output;
    if (UseFurAmplitudeTexture == true) {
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
        uint4 r4 = 0u;

        v0.xyzw = input.position0;
        v1.x = asfloat(input.normal0);
        v2.x = asfloat(input.binormal0);
        v3.x = asfloat(input.tangent0);
        v4.xy = input.texcoord0;
        v5.xyzw = input.color0;

        uint4 fxo_tmp_ssa_s1 = (asuint(v1.xxxx) >> ((8u).xxxx & 31u));
        uint4 fxo_tmp_ssa_s2 = (asuint(v1.xxxx) >> ((16u).xxxx & 31u));
        uint fxo_tmp_expr_s3 = fxo_tmp_ssa_s1.y;
        uint4 fxo_tmp_expr_s4 = uint4(fxo_tmp_expr_s3, fxo_tmp_ssa_s2.z, fxo_tmp_expr_s3, fxo_tmp_expr_s3);
        uint4 fxo_tmp_expr_s5 = (fxo_tmp_expr_s4 & uint4(255u, 255u, 0u, 0u));
        uint4 fxo_tmp_ssa_s6 = asuint((float4(uint4(fxo_tmp_expr_s5.x, fxo_tmp_expr_s5.x, fxo_tmp_expr_s5.y, fxo_tmp_expr_s5.x))));
        uint4 fxo_tmp_expr_s7 = (asuint(v1.xxxx) & (255u).xxxx);
        uint4 fxo_tmp_ssa_s8 = asuint((float4(uint4(fxo_tmp_expr_s7.w, fxo_tmp_expr_s7.w, fxo_tmp_expr_s7.w, fxo_tmp_expr_s7.w))));
        precise float4 fxo_tmp_precise_s9 = mad(asfloat(uint4(fxo_tmp_ssa_s8.x, fxo_tmp_ssa_s6.y, fxo_tmp_ssa_s6.z, fxo_tmp_ssa_s8.x)), float4(0.007874016f, 0.007874016f, 0.007874016f, 0.0f), float4(-1.0f, -1.0f, -1.0f, 0.0f));
        uint4 fxo_tmp_ssa_s10 = asuint((fxo_tmp_precise_s9));
        precise float4 fxo_tmp_precise_s11 = (asfloat(uint4(asuint(fxo_tmp_ssa_s10).x, asuint(fxo_tmp_ssa_s10).y, asuint(fxo_tmp_ssa_s10).z, asuint(fxo_tmp_ssa_s10).x)) * float4(g_furParams.x, g_furParams.y, g_furParams.z, g_furParams.w).xxxx);
        uint4 fxo_tmp_ssa_s12 = asuint((fxo_tmp_precise_s11));
        precise float4 fxo_tmp_precise_s13 = (asfloat(uint4(asuint(fxo_tmp_ssa_s12).x, asuint(fxo_tmp_ssa_s12).y, asuint(fxo_tmp_ssa_s12).z, asuint(fxo_tmp_ssa_s12).x)) * float4(0.002f, 0.002f, 0.002f, 0.0f));
        uint4 fxo_tmp_ssa_s14 = asuint((fxo_tmp_precise_s13));
        uint fxo_width_137, fxo_height_137, fxo_depth_137, fxo_elements_137, fxo_levels_137, fxo_samples_137;
        furDisplacementAmplitude.GetDimensions(asint(((0.0f).xxxx).x), fxo_width_137, fxo_height_137, fxo_levels_137);
        fxo_depth_137 = 0u;
        uint4 fxo_ssa_137_0 = ((uint4)(uint4(fxo_width_137, fxo_height_137, fxo_depth_137, fxo_levels_137).xyzw));
        uint4 fxo_ssa_144_0 = asuint((float4(fxo_ssa_137_0.xyxx)));
        precise float4 fxo_precise_149 = (asfloat(uint4(fxo_ssa_144_0.x, fxo_ssa_144_0.y, fxo_ssa_144_0.x, fxo_ssa_144_0.x)) * v4.xyxx);
        uint4 fxo_ssa_149_0 = asuint((fxo_precise_149));
        uint4 fxo_ssa_156_0 = asuint((asfloat(int4(asfloat(uint4(asuint(fxo_ssa_149_0).x, asuint(fxo_ssa_149_0).y, asuint(fxo_ssa_149_0).x, asuint(fxo_ssa_149_0).x))))));
        uint4 fxo_tmp_ssa_s15 = asuint((float4(0.0f, 0.0f, 0.0f, 0.0f)));
        uint4 fxo_ssa_169_0 = asuint((furDisplacementAmplitude.Load(asint(uint4(fxo_ssa_156_0.x, fxo_ssa_156_0.y, fxo_tmp_ssa_s15.z, fxo_tmp_ssa_s15.w)).xyz).xyzw));
        precise float4 fxo_precise_176 = mad(asfloat(uint4(asuint(fxo_tmp_ssa_s14).x, asuint(fxo_tmp_ssa_s14).y, asuint(fxo_tmp_ssa_s14).z, asuint(fxo_tmp_ssa_s14).x)), asfloat(fxo_ssa_169_0.xyzx), v0.xyzx);
        uint4 fxo_ssa_176_0 = asuint((fxo_precise_176));
        uint fxo_expr_4 = asuint(fxo_ssa_176_0).y;
        precise float4 fxo_precise_185 = (asfloat(uint4(fxo_expr_4, fxo_expr_4, fxo_expr_4, fxo_expr_4)) * float4(g_world[1][0], g_world[1][1], g_world[1][2], g_world[1][3]).xyzx);
        uint4 fxo_ssa_185_0 = asuint((fxo_precise_185));
        uint fxo_expr_5 = asuint(fxo_ssa_176_0).x;
        precise float4 fxo_precise_193 = mad(asfloat(uint4(fxo_expr_5, fxo_expr_5, fxo_expr_5, fxo_expr_5)), float4(g_world[0][0], g_world[0][1], g_world[0][2], g_world[0][3]).xyzx, asfloat(uint4(asuint(fxo_ssa_185_0).x, asuint(fxo_ssa_185_0).y, asuint(fxo_ssa_185_0).z, asuint(fxo_ssa_185_0).x)));
        uint4 fxo_ssa_193_0 = asuint((fxo_precise_193));
        uint fxo_expr_6 = asuint(fxo_ssa_176_0).z;
        precise float4 fxo_precise_203 = mad(asfloat(uint4(fxo_expr_6, fxo_expr_6, fxo_expr_6, fxo_expr_6)), float4(g_world[2][0], g_world[2][1], g_world[2][2], g_world[2][3]).xyzx, asfloat(uint4(asuint(fxo_ssa_193_0).x, asuint(fxo_ssa_193_0).y, asuint(fxo_ssa_193_0).z, asuint(fxo_ssa_193_0).x)));
        uint4 fxo_ssa_203_0 = asuint((fxo_precise_203));
        precise float4 fxo_precise_213 = (asfloat(uint4(asuint(fxo_ssa_203_0).x, asuint(fxo_ssa_203_0).y, asuint(fxo_ssa_203_0).z, asuint(fxo_ssa_203_0).x)) + float4(g_world[3][0], g_world[3][1], g_world[3][2], g_world[3][3]).xyzx);
        uint4 fxo_ssa_213_0 = asuint((fxo_precise_213));
        uint fxo_tmp_expr_s16 = asuint(fxo_tmp_ssa_s10).y;
        precise float4 fxo_tmp_precise_s17 = (asfloat(uint4(fxo_tmp_expr_s16, fxo_tmp_expr_s16, fxo_tmp_expr_s16, fxo_tmp_expr_s16)) * float4(g_world[1][0], g_world[1][1], g_world[1][2], g_world[1][3]).xyzx);
        uint4 fxo_tmp_ssa_s18 = asuint((fxo_tmp_precise_s17));
        uint fxo_tmp_expr_s19 = asuint(fxo_tmp_ssa_s10).x;
        precise float4 fxo_tmp_precise_s20 = mad(asfloat(uint4(fxo_tmp_expr_s19, fxo_tmp_expr_s19, fxo_tmp_expr_s19, fxo_tmp_expr_s19)), float4(g_world[0][0], g_world[0][1], g_world[0][2], g_world[0][3]).xyxz, asfloat(uint4(asuint(fxo_tmp_ssa_s18).x, asuint(fxo_tmp_ssa_s18).y, asuint(fxo_tmp_ssa_s18).x, asuint(fxo_tmp_ssa_s18).z)));
        uint4 fxo_tmp_ssa_s21 = asuint((fxo_tmp_precise_s20));
        uint fxo_tmp_expr_s22 = asuint(fxo_tmp_ssa_s10).z;
        precise float4 fxo_tmp_precise_s23 = mad(asfloat(uint4(fxo_tmp_expr_s22, fxo_tmp_expr_s22, fxo_tmp_expr_s22, fxo_tmp_expr_s22)), float4(g_world[2][0], g_world[2][1], g_world[2][2], g_world[2][3]).xyzx, asfloat(uint4(asuint(fxo_tmp_ssa_s21).x, asuint(fxo_tmp_ssa_s21).y, asuint(fxo_tmp_ssa_s21).w, asuint(fxo_tmp_ssa_s21).x)));
        uint4 fxo_tmp_ssa_s24 = asuint((fxo_tmp_precise_s23));
        uint4 fxo_tmp_expr_s25 = asuint(fxo_tmp_ssa_s24);
        uint4 fxo_tmp_expr_s26 = uint4(fxo_tmp_expr_s25.x, fxo_tmp_expr_s25.y, fxo_tmp_expr_s25.z, fxo_tmp_expr_s25.x);
        float4 fxo_tmp_expr_s27 = asfloat(fxo_tmp_expr_s26);
        float4 fxo_tmp_expr_s28 = dot(fxo_tmp_expr_s27.xyz, fxo_tmp_expr_s27.xyz).xxxx;
        uint4 fxo_tmp_ssa_s29 = asuint((rsqrt(asfloat(uint4(asuint(fxo_tmp_expr_s28).w, asuint(fxo_tmp_expr_s28).w, asuint(fxo_tmp_expr_s28).w, asuint(fxo_tmp_expr_s28).w)))));
        precise float4 fxo_tmp_precise_s30 = (asfloat(uint4(fxo_tmp_ssa_s29.w, fxo_tmp_ssa_s29.w, fxo_tmp_ssa_s29.w, fxo_tmp_ssa_s29.w)) * asfloat(uint4(asuint(fxo_tmp_ssa_s24).x, asuint(fxo_tmp_ssa_s24).y, asuint(fxo_tmp_ssa_s24).z, asuint(fxo_tmp_ssa_s24).x)));
        o1.xyz = (fxo_tmp_precise_s30).xyz;
        precise float4 fxo_precise_268 = (asfloat(uint4(asuint(fxo_ssa_213_0).y, asuint(fxo_ssa_213_0).y, asuint(fxo_ssa_213_0).y, asuint(fxo_ssa_213_0).y)) * float4(g_jitteredViewProjMat[1][0], g_jitteredViewProjMat[1][1], g_jitteredViewProjMat[1][2], g_jitteredViewProjMat[1][3]));
        precise float4 fxo_precise_276 = mad(asfloat(uint4(asuint(fxo_ssa_213_0).x, asuint(fxo_ssa_213_0).x, asuint(fxo_ssa_213_0).x, asuint(fxo_ssa_213_0).x)), float4(g_jitteredViewProjMat[0][0], g_jitteredViewProjMat[0][1], g_jitteredViewProjMat[0][2], g_jitteredViewProjMat[0][3]), fxo_precise_268);
        precise float4 fxo_precise_286 = mad(asfloat(uint4(asuint(fxo_ssa_213_0).z, asuint(fxo_ssa_213_0).z, asuint(fxo_ssa_213_0).z, asuint(fxo_ssa_213_0).z)), float4(g_jitteredViewProjMat[2][0], g_jitteredViewProjMat[2][1], g_jitteredViewProjMat[2][2], g_jitteredViewProjMat[2][3]), fxo_precise_276);
        precise float4 fxo_precise_296 = (fxo_precise_286 + float4(g_jitteredViewProjMat[3][0], g_jitteredViewProjMat[3][1], g_jitteredViewProjMat[3][2], g_jitteredViewProjMat[3][3]));
        uint4 fxo_tmp_ssa_s31 = (asuint(v3.xxxx) >> ((8u).xxxx & 31u));
        uint4 fxo_tmp_ssa_s32 = (asuint(v3.xxxx) >> ((16u).xxxx & 31u));
        uint fxo_tmp_expr_s33 = fxo_tmp_ssa_s31.y;
        uint4 fxo_tmp_expr_s34 = uint4(fxo_tmp_expr_s33, fxo_tmp_ssa_s32.z, fxo_tmp_expr_s33, fxo_tmp_expr_s33);
        uint4 fxo_tmp_expr_s35 = (fxo_tmp_expr_s34 & uint4(255u, 255u, 0u, 0u));
        uint4 fxo_tmp_ssa_s36 = asuint((float4(uint4(fxo_tmp_expr_s35.x, fxo_tmp_expr_s35.x, fxo_tmp_expr_s35.y, fxo_tmp_expr_s35.x))));
        uint4 fxo_tmp_expr_s37 = (asuint(v3.xxxx) & (255u).xxxx);
        uint4 fxo_tmp_ssa_s38 = asuint((float4(uint4(fxo_tmp_expr_s37.w, fxo_tmp_expr_s37.w, fxo_tmp_expr_s37.w, fxo_tmp_expr_s37.w))));
        precise float4 fxo_tmp_precise_s39 = mad(asfloat(uint4(fxo_tmp_ssa_s38.x, fxo_tmp_ssa_s36.y, fxo_tmp_ssa_s36.z, fxo_tmp_ssa_s38.x)), float4(0.007874016f, 0.007874016f, 0.007874016f, 0.0f), float4(-1.0f, -1.0f, -1.0f, 0.0f));
        uint4 fxo_tmp_ssa_s40 = asuint((fxo_tmp_precise_s39));
        precise float4 fxo_tmp_precise_s41 = (asfloat(uint4(asuint(fxo_tmp_ssa_s40).y, asuint(fxo_tmp_ssa_s40).y, asuint(fxo_tmp_ssa_s40).y, asuint(fxo_tmp_ssa_s40).y)) * float4(g_world[1][0], g_world[1][1], g_world[1][2], g_world[1][3]).xyzx);
        uint4 fxo_tmp_ssa_s42 = asuint((fxo_tmp_precise_s41));
        precise float4 fxo_tmp_precise_s43 = mad(asfloat(uint4(asuint(fxo_tmp_ssa_s40).x, asuint(fxo_tmp_ssa_s40).x, asuint(fxo_tmp_ssa_s40).x, asuint(fxo_tmp_ssa_s40).x)), float4(g_world[0][0], g_world[0][1], g_world[0][2], g_world[0][3]).xyxz, asfloat(uint4(asuint(fxo_tmp_ssa_s42).x, asuint(fxo_tmp_ssa_s42).y, asuint(fxo_tmp_ssa_s42).x, asuint(fxo_tmp_ssa_s42).z)));
        uint4 fxo_tmp_ssa_s44 = asuint((fxo_tmp_precise_s43));
        precise float4 fxo_tmp_precise_s45 = mad(asfloat(uint4(asuint(fxo_tmp_ssa_s40).z, asuint(fxo_tmp_ssa_s40).z, asuint(fxo_tmp_ssa_s40).z, asuint(fxo_tmp_ssa_s40).z)), float4(g_world[2][0], g_world[2][1], g_world[2][2], g_world[2][3]).xyzx, asfloat(uint4(asuint(fxo_tmp_ssa_s44).x, asuint(fxo_tmp_ssa_s44).y, asuint(fxo_tmp_ssa_s44).w, asuint(fxo_tmp_ssa_s44).x)));
        uint4 fxo_tmp_ssa_s46 = asuint((fxo_tmp_precise_s45));
        uint4 fxo_tmp_expr_s47 = asuint(fxo_tmp_ssa_s46);
        uint4 fxo_tmp_expr_s48 = uint4(fxo_tmp_expr_s47.x, fxo_tmp_expr_s47.y, fxo_tmp_expr_s47.z, fxo_tmp_expr_s47.x);
        float4 fxo_tmp_expr_s49 = asfloat(fxo_tmp_expr_s48);
        float4 fxo_tmp_expr_s50 = dot(fxo_tmp_expr_s49.xyz, fxo_tmp_expr_s49.xyz).xxxx;
        uint4 fxo_tmp_ssa_s51 = asuint((rsqrt(asfloat(uint4(asuint(fxo_tmp_expr_s50).w, asuint(fxo_tmp_expr_s50).w, asuint(fxo_tmp_expr_s50).w, asuint(fxo_tmp_expr_s50).w)))));
        precise float4 fxo_tmp_precise_s52 = (asfloat(uint4(fxo_tmp_ssa_s51.w, fxo_tmp_ssa_s51.w, fxo_tmp_ssa_s51.w, fxo_tmp_ssa_s51.w)) * asfloat(uint4(asuint(fxo_tmp_ssa_s46).x, asuint(fxo_tmp_ssa_s46).y, asuint(fxo_tmp_ssa_s46).z, asuint(fxo_tmp_ssa_s46).x)));
        o2.xyz = (fxo_tmp_precise_s52).xyz;
        uint4 fxo_tmp_ssa_s53 = (asuint(v2.xxxx) >> ((8u).xxxx & 31u));
        uint4 fxo_tmp_ssa_s54 = (asuint(v2.xxxx) >> ((16u).xxxx & 31u));
        uint fxo_tmp_expr_s55 = fxo_tmp_ssa_s53.y;
        uint4 fxo_tmp_expr_s56 = uint4(fxo_tmp_expr_s55, fxo_tmp_ssa_s54.z, fxo_tmp_expr_s55, fxo_tmp_expr_s55);
        uint4 fxo_tmp_expr_s57 = (fxo_tmp_expr_s56 & uint4(255u, 255u, 0u, 0u));
        uint4 fxo_tmp_ssa_s58 = asuint((float4(uint4(fxo_tmp_expr_s57.x, fxo_tmp_expr_s57.x, fxo_tmp_expr_s57.y, fxo_tmp_expr_s57.x))));
        uint4 fxo_tmp_expr_s59 = (asuint(v2.xxxx) & (255u).xxxx);
        uint4 fxo_tmp_ssa_s60 = asuint((float4(uint4(fxo_tmp_expr_s59.w, fxo_tmp_expr_s59.w, fxo_tmp_expr_s59.w, fxo_tmp_expr_s59.w))));
        precise float4 fxo_tmp_precise_s61 = mad(asfloat(uint4(fxo_tmp_ssa_s60.x, fxo_tmp_ssa_s58.y, fxo_tmp_ssa_s58.z, fxo_tmp_ssa_s60.x)), float4(0.007874016f, 0.007874016f, 0.007874016f, 0.0f), float4(-1.0f, -1.0f, -1.0f, 0.0f));
        uint4 fxo_tmp_ssa_s62 = asuint((fxo_tmp_precise_s61));
        precise float4 fxo_tmp_precise_s63 = (asfloat(uint4(asuint(fxo_tmp_ssa_s62).y, asuint(fxo_tmp_ssa_s62).y, asuint(fxo_tmp_ssa_s62).y, asuint(fxo_tmp_ssa_s62).y)) * float4(g_world[1][0], g_world[1][1], g_world[1][2], g_world[1][3]).xyzx);
        uint4 fxo_tmp_ssa_s64 = asuint((fxo_tmp_precise_s63));
        precise float4 fxo_tmp_precise_s65 = mad(asfloat(uint4(asuint(fxo_tmp_ssa_s62).x, asuint(fxo_tmp_ssa_s62).x, asuint(fxo_tmp_ssa_s62).x, asuint(fxo_tmp_ssa_s62).x)), float4(g_world[0][0], g_world[0][1], g_world[0][2], g_world[0][3]).xyxz, asfloat(uint4(asuint(fxo_tmp_ssa_s64).x, asuint(fxo_tmp_ssa_s64).y, asuint(fxo_tmp_ssa_s64).x, asuint(fxo_tmp_ssa_s64).z)));
        uint4 fxo_tmp_ssa_s66 = asuint((fxo_tmp_precise_s65));
        precise float4 fxo_tmp_precise_s67 = mad(asfloat(uint4(asuint(fxo_tmp_ssa_s62).z, asuint(fxo_tmp_ssa_s62).z, asuint(fxo_tmp_ssa_s62).z, asuint(fxo_tmp_ssa_s62).z)), float4(g_world[2][0], g_world[2][1], g_world[2][2], g_world[2][3]).xyzx, asfloat(uint4(asuint(fxo_tmp_ssa_s66).x, asuint(fxo_tmp_ssa_s66).y, asuint(fxo_tmp_ssa_s66).w, asuint(fxo_tmp_ssa_s66).x)));
        uint4 fxo_tmp_ssa_s68 = asuint((fxo_tmp_precise_s67));
        uint4 fxo_tmp_expr_s69 = asuint(fxo_tmp_ssa_s68);
        uint4 fxo_tmp_expr_s70 = uint4(fxo_tmp_expr_s69.x, fxo_tmp_expr_s69.y, fxo_tmp_expr_s69.z, fxo_tmp_expr_s69.x);
        float4 fxo_tmp_expr_s71 = asfloat(fxo_tmp_expr_s70);
        float4 fxo_tmp_expr_s72 = dot(fxo_tmp_expr_s71.xyz, fxo_tmp_expr_s71.xyz).xxxx;
        uint4 fxo_tmp_ssa_s73 = asuint((rsqrt(asfloat(uint4(asuint(fxo_tmp_expr_s72).w, asuint(fxo_tmp_expr_s72).w, asuint(fxo_tmp_expr_s72).w, asuint(fxo_tmp_expr_s72).w)))));
        precise float4 fxo_tmp_precise_s74 = (asfloat(uint4(fxo_tmp_ssa_s73.w, fxo_tmp_ssa_s73.w, fxo_tmp_ssa_s73.w, fxo_tmp_ssa_s73.w)) * asfloat(uint4(asuint(fxo_tmp_ssa_s68).x, asuint(fxo_tmp_ssa_s68).y, asuint(fxo_tmp_ssa_s68).z, asuint(fxo_tmp_ssa_s68).x)));
        o3.xyz = (fxo_tmp_precise_s74).xyz;
        r0.xyzw = asuint(fxo_precise_296).xyzw;
        r1.xyz = asuint(fxo_ssa_176_0).xyz;
        r1.w = fxo_tmp_ssa_s73.w;
        r2.xyz = asuint(fxo_ssa_213_0).xyz;
        r2.w = fxo_ssa_169_0.w;
        r3.xyz = asuint(fxo_tmp_ssa_s68).xyz;
        r3.w = asuint(fxo_tmp_ssa_s66).w;
        r4.xyz = asuint(fxo_tmp_ssa_s64).xyz;
        if (asuint((asuint(float4(g_sunVisibility, asfloat(g_lightingQuality), asfloat((g_writeGBufferVelocityBranch) ? 0xffffffffu : 0u), asfloat((g_decalsBufferEnable) ? 0xffffffffu : 0u)).zzzz)).x) != 0u) {
            precise float4 fxo_tmp_precise_s75 = (asfloat(r1.yyyy) * float4(g_prevWorld[1][0], g_prevWorld[1][1], g_prevWorld[1][2], g_prevWorld[1][3]).xyzx);
            uint4 fxo_tmp_ssa_s76 = asuint((fxo_tmp_precise_s75));
            r3.xyz = fxo_tmp_ssa_s76.xyz;
            precise float4 fxo_tmp_precise_s77 = mad(asfloat(r1.xxxx), float4(g_prevWorld[0][0], g_prevWorld[0][1], g_prevWorld[0][2], g_prevWorld[0][3]).xyxz, asfloat(r3.xyxz));
            uint4 fxo_tmp_ssa_s78 = asuint((fxo_tmp_precise_s77));
            r1.xyw = fxo_tmp_ssa_s78.xyw;
            precise float4 fxo_tmp_precise_s79 = mad(asfloat(r1.zzzz), float4(g_prevWorld[2][0], g_prevWorld[2][1], g_prevWorld[2][2], g_prevWorld[2][3]).xyzx, asfloat(r1.xywx));
            uint4 fxo_tmp_ssa_s80 = asuint((fxo_tmp_precise_s79));
            r1.xyz = fxo_tmp_ssa_s80.xyz;
            precise float4 fxo_tmp_precise_s81 = (asfloat(r1.xyzx) + float4(g_prevWorld[3][0], g_prevWorld[3][1], g_prevWorld[3][2], g_prevWorld[3][3]).xyzx);
            uint4 fxo_tmp_ssa_s82 = asuint((fxo_tmp_precise_s81));
            r1.xyz = fxo_tmp_ssa_s82.xyz;
            precise float4 fxo_tmp_precise_s83 = (asfloat(r1.yyyy) * float4(g_reprojectionMat[1][0], g_reprojectionMat[1][1], g_reprojectionMat[1][2], g_reprojectionMat[1][3]).xywx);
            uint4 fxo_tmp_ssa_s84 = asuint((fxo_tmp_precise_s83));
            r3.xyz = fxo_tmp_ssa_s84.xyz;
            precise float4 fxo_tmp_precise_s85 = mad(asfloat(r1.xxxx), float4(g_reprojectionMat[0][0], g_reprojectionMat[0][1], g_reprojectionMat[0][2], g_reprojectionMat[0][3]).xyxw, asfloat(r3.xyxz));
            uint4 fxo_tmp_ssa_s86 = asuint((fxo_tmp_precise_s85));
            r1.xyw = fxo_tmp_ssa_s86.xyw;
            precise float4 fxo_tmp_precise_s87 = mad(asfloat(r1.zzzz), float4(g_reprojectionMat[2][0], g_reprojectionMat[2][1], g_reprojectionMat[2][2], g_reprojectionMat[2][3]).xywx, asfloat(r1.xywx));
            uint4 fxo_tmp_ssa_s88 = asuint((fxo_tmp_precise_s87));
            r1.xyz = fxo_tmp_ssa_s88.xyz;
            precise float4 fxo_tmp_precise_s89 = (asfloat(r1.xyzx) + float4(g_reprojectionMat[3][0], g_reprojectionMat[3][1], g_reprojectionMat[3][2], g_reprojectionMat[3][3]).xywx);
            uint4 fxo_tmp_ssa_s90 = asuint((fxo_tmp_precise_s89));
            r1.xyz = fxo_tmp_ssa_s90.xyz;
        }
        else {
            r1.xyz = asuint((float4(0.0f, 0.0f, 0.0f, 0.0f))).xyz;
        }
        o0.xyzw = (asfloat(r0)).xyzw;
        o5.w = (asfloat(r0.wwww)).w;
        o5.xyz = (asfloat(r2.xyzx)).xyz;
        o6.xyz = (asfloat(r1.xyzx)).xyz;
        o6.w = ((0.0f).xxxx).w;
        o7.xyzw = (v5).xyzw;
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
    else {
        uint value0;
        uint value1;
        uint2 value2;
        float2 value3;
        uint value4;
        float value5;
        precise float3 preciseValue6;
        precise float3 preciseValue7;
        precise float3 preciseValue8;
        precise float3 preciseValue9;
        precise float3 preciseValue10;
        precise float3 preciseValue11;
        precise float3 preciseValue12;
        precise float3 preciseValue13;
        precise float3 preciseValue14;
        precise float3 preciseValue15;
        float value16;
        float value17;
        precise float3 preciseValue18;
        precise float4 preciseValue19;
        precise float4 preciseValue20;
        precise float4 preciseValue21;
        precise float4 preciseValue22;
        uint value23;
        uint value24;
        uint2 value25;
        float2 value26;
        uint value27;
        float value28;
        precise float3 preciseValue29;
        precise float3 preciseValue30;
        precise float3 preciseValue31;
        precise float3 preciseValue32;
        float value33;
        float value34;
        precise float3 preciseValue35;
        uint value36;
        uint value37;
        uint2 value38;
        float2 value39;
        uint value40;
        float value41;
        precise float3 preciseValue42;
        precise float3 preciseValue43;
        precise float3 preciseValue44;
        precise float3 preciseValue45;
        float value46;
        float value47;
        precise float3 preciseValue48;
        float dxbcRegister0_0_0;
        float dxbcRegister0_0_1;
        float dxbcRegister0_0_2;
        float dxbcRegister0_0_3;
        float dxbcRegister0_1_0;
        float dxbcRegister0_1_1;
        float dxbcRegister0_1_2;
        float dxbcRegister0_1_3;
        float dxbcRegister0_2_0;
        float dxbcRegister0_2_1;
        float dxbcRegister0_2_2;
        float dxbcRegister0_3_0;
        float dxbcRegister0_3_1;
        float dxbcRegister0_3_2;
        float dxbcRegister0_3_3;
        float dxbcRegister0_4_0;
        float dxbcRegister0_4_1;
        float dxbcRegister0_4_2;
        float dxbcRegister2_1_0;
        float dxbcRegister2_1_1;
        float dxbcRegister2_1_2;
        float dxbcRegister2_2_0;
        float dxbcRegister2_2_1;
        float dxbcRegister2_2_2;
        float dxbcRegister2_3_0;
        float dxbcRegister2_3_1;
        float dxbcRegister2_3_2;
        uint value49;
        precise float3 preciseValue50;
        precise float3 preciseValue51;
        precise float3 preciseValue52;
        precise float3 preciseValue53;
        precise float3 preciseValue54;
        precise float3 preciseValue55;
        precise float3 preciseValue56;
        precise float3 preciseValue57;
        float dxbcMoveSnapshot0;
        float dxbcMoveSnapshot1;
        float dxbcMoveSnapshot2;
        float dxbcMoveSnapshot3;
        float dxbcMoveSnapshot4;
        float dxbcMoveSnapshot5;
        float dxbcMoveSnapshot6;
        float dxbcRegister2_0_0;
        float dxbcRegister2_0_1;
        float dxbcRegister2_0_2;
        float dxbcRegister2_0_3;
        float dxbcMoveSnapshot7;
        float dxbcRegister2_5_3;
        float dxbcMoveSnapshot8;
        float dxbcMoveSnapshot9;
        float dxbcMoveSnapshot10;
        float dxbcRegister2_5_0;
        float dxbcRegister2_5_1;
        float dxbcRegister2_5_2;
        float dxbcMoveSnapshot11;
        float dxbcMoveSnapshot12;
        float dxbcMoveSnapshot13;
        float dxbcRegister2_6_0;
        float dxbcRegister2_6_1;
        float dxbcRegister2_6_2;
        float dxbcMoveSnapshot14;
        float dxbcRegister2_6_3;
        float dxbcMoveSnapshot15;
        float dxbcMoveSnapshot16;
        float dxbcMoveSnapshot17;
        float dxbcMoveSnapshot18;
        float dxbcRegister2_7_0;
        float dxbcRegister2_7_1;
        float dxbcRegister2_7_2;
        float dxbcRegister2_7_3;
        float dxbcMoveSnapshot19;
        float dxbcMoveSnapshot20;
        float dxbcRegister2_4_0;
        float dxbcRegister2_4_1;
        value0 = (input.normal0 >> uint(8u));
        value1 = (input.normal0 >> uint(16u));
        value2 = (uint2(value0, value1) & uint2(255u, 255u));
        value3 = float2(value2);
        value4 = (input.normal0 & uint(255u));
        value5 = float(value4);
        preciseValue6 = mad(float3(value5, value3), float3(0.007874016f, 0.007874016f, 0.007874016f), float3(-1.0f,
            -1.0f, -1.0f));
        preciseValue7 = (preciseValue6 * float3(g_furParams.x, g_furParams.x, g_furParams.x));
        preciseValue8 = mad(preciseValue7, float3(0.002f, 0.002f, 0.002f), input.position0.xyz);
        preciseValue9 = (preciseValue8.yyy * float3(g_world[1][0], g_world[1][1], g_world[1][2]));
        preciseValue10 = mad(preciseValue8.xxx, float3(g_world[0][0], g_world[0][1], g_world[0][2]), preciseValue9);
        preciseValue11 = mad(preciseValue8.zzz, float3(g_world[2][0], g_world[2][1], g_world[2][2]),
            preciseValue10);
        preciseValue12 = (preciseValue11 + float3(g_world[3][0], g_world[3][1], g_world[3][2]));
        preciseValue13 = (preciseValue6.yyy * float3(g_world[1][0], g_world[1][1], g_world[1][2]));
        preciseValue14 = mad(preciseValue6.xxx, float3(g_world[0][0], g_world[0][1], g_world[0][2]),
            preciseValue13);
        preciseValue15 = mad(preciseValue6.zzz, float3(g_world[2][0], g_world[2][1], g_world[2][2]),
            preciseValue14);
        value16 = dot(preciseValue15, preciseValue15);
        value17 = rsqrt(value16);
        preciseValue18 = (float3(rsqrt(value16), rsqrt(value16), rsqrt(value16)) * preciseValue15);
        preciseValue19 = (preciseValue12.yyyy * float4(g_jitteredViewProjMat[1][0], g_jitteredViewProjMat[1][1],
            g_jitteredViewProjMat[1][2], g_jitteredViewProjMat[1][3]));
        preciseValue20 = mad(preciseValue12.xxxx, float4(g_jitteredViewProjMat[0][0], g_jitteredViewProjMat[0][1],
            g_jitteredViewProjMat[0][2], g_jitteredViewProjMat[0][3]), preciseValue19);
        preciseValue21 = mad(preciseValue12.zzzz, float4(g_jitteredViewProjMat[2][0], g_jitteredViewProjMat[2][1],
            g_jitteredViewProjMat[2][2], g_jitteredViewProjMat[2][3]), preciseValue20);
        preciseValue22 = (preciseValue21 + float4(g_jitteredViewProjMat[3][0], g_jitteredViewProjMat[3][1],
            g_jitteredViewProjMat[3][2], g_jitteredViewProjMat[3][3]));
        value23 = (input.tangent0 >> uint(8u));
        value24 = (input.tangent0 >> uint(16u));
        value25 = (uint2(value23, value24) & uint2(255u, 255u));
        value26 = float2(value25);
        value27 = (input.tangent0 & uint(255u));
        value28 = float(value27);
        preciseValue29 = mad(float3(value28, value26), float3(0.007874016f, 0.007874016f, 0.007874016f),
            float3(-1.0f, -1.0f, -1.0f));
        preciseValue30 = (preciseValue29.yyy * float3(g_world[1][0], g_world[1][1], g_world[1][2]));
        preciseValue31 = mad(preciseValue29.xxx, float3(g_world[0][0], g_world[0][1], g_world[0][2]),
            preciseValue30);
        preciseValue32 = mad(preciseValue29.zzz, float3(g_world[2][0], g_world[2][1], g_world[2][2]),
            preciseValue31);
        value33 = dot(preciseValue32, preciseValue32);
        value34 = rsqrt(value33);
        preciseValue35 = (float3(rsqrt(value33), rsqrt(value33), rsqrt(value33)) * preciseValue32);
        value36 = (input.binormal0 >> uint(8u));
        value37 = (input.binormal0 >> uint(16u));
        value38 = (uint2(value36, value37) & uint2(255u, 255u));
        value39 = float2(value38);
        value40 = (input.binormal0 & uint(255u));
        value41 = float(value40);
        preciseValue42 = mad(float3(value41, value39), float3(0.007874016f, 0.007874016f, 0.007874016f),
            float3(-1.0f, -1.0f, -1.0f));
        preciseValue43 = (preciseValue42.yyy * float3(g_world[1][0], g_world[1][1], g_world[1][2]));
        preciseValue44 = mad(preciseValue42.xxx, float3(g_world[0][0], g_world[0][1], g_world[0][2]),
            preciseValue43);
        preciseValue45 = mad(preciseValue42.zzz, float3(g_world[2][0], g_world[2][1], g_world[2][2]),
            preciseValue44);
        value46 = dot(preciseValue45, preciseValue45);
        value47 = rsqrt(value46);
        preciseValue48 = (float3(rsqrt(value46), rsqrt(value46), rsqrt(value46)) * preciseValue45);
        dxbcRegister0_0_0 = preciseValue22.x;
        dxbcRegister0_0_1 = preciseValue22.y;
        dxbcRegister0_0_2 = preciseValue22.z;
        dxbcRegister0_0_3 = preciseValue22.w;
        dxbcRegister0_1_0 = preciseValue8.x;
        dxbcRegister0_1_1 = preciseValue8.y;
        dxbcRegister0_1_2 = preciseValue8.z;
        dxbcRegister0_1_3 = value47.x;
        dxbcRegister0_2_0 = preciseValue12.x;
        dxbcRegister0_2_1 = preciseValue12.y;
        dxbcRegister0_2_2 = preciseValue12.z;
        dxbcRegister0_3_0 = preciseValue45.x;
        dxbcRegister0_3_1 = preciseValue45.y;
        dxbcRegister0_3_2 = preciseValue45.z;
        dxbcRegister0_3_3 = preciseValue44.z;
        dxbcRegister0_4_0 = preciseValue43.x;
        dxbcRegister0_4_1 = preciseValue43.y;
        dxbcRegister0_4_2 = preciseValue43.z;
        dxbcRegister2_1_0 = preciseValue18.x;
        dxbcRegister2_1_1 = preciseValue18.y;
        dxbcRegister2_1_2 = preciseValue18.z;
        dxbcRegister2_2_0 = preciseValue35.x;
        dxbcRegister2_2_1 = preciseValue35.y;
        dxbcRegister2_2_2 = preciseValue35.z;
        dxbcRegister2_3_0 = preciseValue48.x;
        dxbcRegister2_3_1 = preciseValue48.y;
        dxbcRegister2_3_2 = preciseValue48.z;
        value49 = asuint((g_writeGBufferVelocityBranch) ? 0xffffffffu : 0u);
        if ((value49.x != 0)) {
            preciseValue50 = (float3(dxbcRegister0_1_1, dxbcRegister0_1_1, dxbcRegister0_1_1) * 
                float3(g_prevWorld[1][0], g_prevWorld[1][1], g_prevWorld[1][2]));
            dxbcRegister0_3_0 = preciseValue50.x;
            dxbcRegister0_3_1 = preciseValue50.y;
            dxbcRegister0_3_2 = preciseValue50.z;
            preciseValue51 = mad(float3(dxbcRegister0_1_0, dxbcRegister0_1_0, dxbcRegister0_1_0),
                float3(g_prevWorld[0][0], g_prevWorld[0][1], g_prevWorld[0][2]), float3(dxbcRegister0_3_0,
                dxbcRegister0_3_1, dxbcRegister0_3_2));
            dxbcRegister0_1_0 = preciseValue51.x;
            dxbcRegister0_1_1 = preciseValue51.y;
            dxbcRegister0_1_3 = preciseValue51.z;
            preciseValue52 = mad(float3(dxbcRegister0_1_2, dxbcRegister0_1_2, dxbcRegister0_1_2),
                float3(g_prevWorld[2][0], g_prevWorld[2][1], g_prevWorld[2][2]), float3(dxbcRegister0_1_0,
                dxbcRegister0_1_1, dxbcRegister0_1_3));
            dxbcRegister0_1_0 = preciseValue52.x;
            dxbcRegister0_1_1 = preciseValue52.y;
            dxbcRegister0_1_2 = preciseValue52.z;
            preciseValue53 = (float3(dxbcRegister0_1_0, dxbcRegister0_1_1, dxbcRegister0_1_2) + 
                float3(g_prevWorld[3][0], g_prevWorld[3][1], g_prevWorld[3][2]));
            dxbcRegister0_1_0 = preciseValue53.x;
            dxbcRegister0_1_1 = preciseValue53.y;
            dxbcRegister0_1_2 = preciseValue53.z;
            preciseValue54 = (float3(dxbcRegister0_1_1, dxbcRegister0_1_1, dxbcRegister0_1_1) * 
                float3(g_reprojectionMat[1][0], g_reprojectionMat[1][1], g_reprojectionMat[1][3]));
            dxbcRegister0_3_0 = preciseValue54.x;
            dxbcRegister0_3_1 = preciseValue54.y;
            dxbcRegister0_3_2 = preciseValue54.z;
            preciseValue55 = mad(float3(dxbcRegister0_1_0, dxbcRegister0_1_0, dxbcRegister0_1_0),
                float3(g_reprojectionMat[0][0], g_reprojectionMat[0][1], g_reprojectionMat[0][3]),
                float3(dxbcRegister0_3_0, dxbcRegister0_3_1, dxbcRegister0_3_2));
            dxbcRegister0_1_0 = preciseValue55.x;
            dxbcRegister0_1_1 = preciseValue55.y;
            dxbcRegister0_1_3 = preciseValue55.z;
            preciseValue56 = mad(float3(dxbcRegister0_1_2, dxbcRegister0_1_2, dxbcRegister0_1_2),
                float3(g_reprojectionMat[2][0], g_reprojectionMat[2][1], g_reprojectionMat[2][3]),
                float3(dxbcRegister0_1_0, dxbcRegister0_1_1, dxbcRegister0_1_3));
            dxbcRegister0_1_0 = preciseValue56.x;
            dxbcRegister0_1_1 = preciseValue56.y;
            dxbcRegister0_1_2 = preciseValue56.z;
            preciseValue57 = (float3(dxbcRegister0_1_0, dxbcRegister0_1_1, dxbcRegister0_1_2) + 
                float3(g_reprojectionMat[3][0], g_reprojectionMat[3][1], g_reprojectionMat[3][3]));
            dxbcRegister0_1_0 = preciseValue57.x;
            dxbcRegister0_1_1 = preciseValue57.y;
            dxbcRegister0_1_2 = preciseValue57.z;
        }
        else {
            dxbcMoveSnapshot0 = 0.0f;
            dxbcMoveSnapshot1 = 0.0f;
            dxbcMoveSnapshot2 = 0.0f;
            dxbcRegister0_1_0 = dxbcMoveSnapshot0;
            dxbcRegister0_1_1 = dxbcMoveSnapshot1;
            dxbcRegister0_1_2 = dxbcMoveSnapshot2;
        }
        dxbcMoveSnapshot3 = dxbcRegister0_0_0;
        dxbcMoveSnapshot4 = dxbcRegister0_0_1;
        dxbcMoveSnapshot5 = dxbcRegister0_0_2;
        dxbcMoveSnapshot6 = dxbcRegister0_0_3;
        dxbcRegister2_0_0 = dxbcMoveSnapshot3;
        dxbcRegister2_0_1 = dxbcMoveSnapshot4;
        dxbcRegister2_0_2 = dxbcMoveSnapshot5;
        dxbcRegister2_0_3 = dxbcMoveSnapshot6;
        dxbcMoveSnapshot7 = dxbcRegister0_0_3;
        dxbcRegister2_5_3 = dxbcMoveSnapshot7;
        dxbcMoveSnapshot8 = dxbcRegister0_2_0;
        dxbcMoveSnapshot9 = dxbcRegister0_2_1;
        dxbcMoveSnapshot10 = dxbcRegister0_2_2;
        dxbcRegister2_5_0 = dxbcMoveSnapshot8;
        dxbcRegister2_5_1 = dxbcMoveSnapshot9;
        dxbcRegister2_5_2 = dxbcMoveSnapshot10;
        dxbcMoveSnapshot11 = dxbcRegister0_1_0;
        dxbcMoveSnapshot12 = dxbcRegister0_1_1;
        dxbcMoveSnapshot13 = dxbcRegister0_1_2;
        dxbcRegister2_6_0 = dxbcMoveSnapshot11;
        dxbcRegister2_6_1 = dxbcMoveSnapshot12;
        dxbcRegister2_6_2 = dxbcMoveSnapshot13;
        dxbcMoveSnapshot14 = 0.0f;
        dxbcRegister2_6_3 = dxbcMoveSnapshot14;
        dxbcMoveSnapshot15 = input.color0.x;
        dxbcMoveSnapshot16 = input.color0.y;
        dxbcMoveSnapshot17 = input.color0.z;
        dxbcMoveSnapshot18 = input.color0.w;
        dxbcRegister2_7_0 = dxbcMoveSnapshot15;
        dxbcRegister2_7_1 = dxbcMoveSnapshot16;
        dxbcRegister2_7_2 = dxbcMoveSnapshot17;
        dxbcRegister2_7_3 = dxbcMoveSnapshot18;
        dxbcMoveSnapshot19 = input.texcoord0.x;
        dxbcMoveSnapshot20 = input.texcoord0.y;
        dxbcRegister2_4_0 = dxbcMoveSnapshot19;
        dxbcRegister2_4_1 = dxbcMoveSnapshot20;
        output.sv_position0 = float4(dxbcRegister2_0_0, dxbcRegister2_0_1, dxbcRegister2_0_2, dxbcRegister2_0_3);
        output.texcoord1 = float3(dxbcRegister2_1_0, dxbcRegister2_1_1, dxbcRegister2_1_2);
        output.texcoord2 = float3(dxbcRegister2_2_0, dxbcRegister2_2_1, dxbcRegister2_2_2);
        output.texcoord3 = float3(dxbcRegister2_3_0, dxbcRegister2_3_1, dxbcRegister2_3_2);
        output.texcoord0 = float2(dxbcRegister2_4_0, dxbcRegister2_4_1);
        output.texcoord4 = float4(dxbcRegister2_5_0, dxbcRegister2_5_1, dxbcRegister2_5_2, dxbcRegister2_5_3);
        output.texcoord5 = float4(dxbcRegister2_6_0, dxbcRegister2_6_1, dxbcRegister2_6_2, dxbcRegister2_6_3);
        output.texcoord7 = float4(dxbcRegister2_7_0, dxbcRegister2_7_1, dxbcRegister2_7_2, dxbcRegister2_7_3);
    }
    return output;
}

PS_OUTPUT fxo_entry5(VS_OUTPUT input, bool input8 : SV_IsFrontFace, uniform bool AlphaTestEnable,
    uniform bool DitherTestEnable, uniform bool WriteGBufferVelocity)
{
    PS_OUTPUT output;
    float2 product2 = input.texcoord0 * g_furParams2.x;
    float sum = sin(tex2D(furSmlSampler, product2).x * g_furParams.z * 6.283185 + g_time.x * 2.0) * 0.2 + 1.0;
    float4 normalMapSample = tex2D(normalSmlSampler, input.texcoord0);
    float4 furMapSample = tex2D(furSmlSampler, sum * ((normalMapSample.wy * 2.0 - 1.0) * g_furParams.w * 0.33333334)
        * 0.05 + product2);
    float sum1 = 0.33333334 - g_furParams2.w;
    float factor = saturate((furMapSample.y - sum1) / (saturate(g_furParams2.w + 0.33333334) - sum1));
    float2 value19 = applyOverlay ? float2(134.0, 198.0) : float2(6.0, 70.0);
    float value20 = g_enableTerrainBlending ? value19.y : value19.x;
    float2 sum2 = furMapSample.xz * 2.0 - 1.0;
    float sum3 = 1.0 - normalMapSample.x;
    float3 sum4 = sum2.x * input.texcoord2 + sum2.y * input.texcoord3;
    float3 product3 = lerp(g_rootColor.xyz, g_tipColor.xyz, 0.33333334) * tex2D(albedoSmlSampler, input.texcoord0).xyz;
    output.sv_target0 = float4(lerp(tex2D(metallicGlossSmlSampler, input.texcoord0).xy, g_furParams2.zy,
        furMapSample.y), normalMapSample.z, (0.0 < input.texcoord5.w ? value20 + 32.0 : value20) * 0.003921569);
    output.sv_target1 = float4(normalize(sqrt(1.0 - min(dot(sum2, sum2), 1.0)) * input.texcoord1 + sum4) * 0.5 + 0.5,
        sum3);
    output.sv_target2 = float4(product3 * 2.0, 0.011764707);
    if (WriteGBufferVelocity)
    {
        output.sv_target3.xy = input.sv_position0.xy * g_TAAParams.zw - input.texcoord5.xy / input.texcoord5.z;
    }
    else
    {
        output.sv_target3.xy = 0.0;
    }
    output.sv_target3.zw = 0.0;
    output.sv_target4 = 0.0;
    if (DitherTestEnable)
    {
        float2 product = input.sv_position0.xy * 8.0;
        float4 value = product.yyxx >= -product.yyxx ? float4(8.0, 0.125, 8.0, 0.125)
            : float4(-8.0, -0.125, -8.0, -0.125);
        uint2 value1 = uint2(frac(value.yw * input.sv_position0.yx) * value.xz);
        uint value2 = value1.x + (value1.y << 3u);
        float value3 = value2 == 62u ? 0.83076924 : 0.33846155;
        bool condition = value2 == 61u;
        float value4 = value2 == 58u ? 0.86153847 : value2 == 59u ? 0.36923078 : value2 == 60u ? 0.95384616 : condition
            ? 0.46153846 : value3;
        bool condition1 = value2 == 57u;
        float value5 = value2 == 54u ? 0.092307694 : value2 == 55u ? 0.5846154 : value2 == 56u ? 0.9846154 : condition1
            ? 0.4923077 : value4;
        bool condition2 = value2 == 53u;
        float value6 = value2 == 50u ? 0.12307692 : value2 == 51u ? 0.61538464 : value2 == 52u ? 0.21538462
            : condition2 ? 0.7076923 : value5;
        bool condition3 = value2 == 49u;
        float value7 = value2 == 46u ? 0.8923077 : value2 == 47u ? 0.4 : value2 == 48u ? 0.24615385 : condition3
            ? 0.73846155 : value6;
        bool condition4 = value2 == 45u;
        float value8 = value2 == 42u ? 0.9230769 : value2 == 43u ? 0.43076923 : value2 == 44u ? 0.7692308 : condition4
            ? 0.2769231 : value7;
        bool condition5 = value2 == 41u;
        float value9 = value2 == 38u ? 0.15384616 : value2 == 39u ? 0.64615387 : value2 == 40u ? 0.8 : condition5
            ? 0.30769232 : value8;
        bool condition6 = value2 == 37u;
        float value10 = value2 == 34u ? 0.18461539 : value2 == 35u ? 0.6769231 : value2 == 36u ? 0.03076923
            : condition6 ? 0.52307695 : value9;
        bool condition7 = value2 == 33u;
        float value11 = value2 == 30u ? 0.84615386 : value2 == 31u ? 0.35384616 : value2 == 32u ? 0.06153846
            : condition7 ? 0.5538462 : value10;
        bool condition8 = value2 == 29u;
        float value12 = value2 == 26u ? 0.8153846 : value2 == 27u ? 0.32307693 : value2 == 28u ? 0.9692308 : condition8
            ? 0.47692308 : value11;
        bool condition9 = value2 == 25u;
        float value13 = value2 == 22u ? 0.10769231 : value2 == 23u ? 0.6 : value2 == 24u ? 0.93846154 : condition9
            ? 0.44615385 : value12;
        bool condition10 = value2 == 21u;
        float value14 = value2 == 18u ? 0.07692308 : value2 == 19u ? 0.5692308 : value2 == 20u ? 0.23076923
            : condition10 ? 0.72307694 : value13;
        bool condition11 = value2 == 17u;
        float value15 = value2 == 14u ? 0.9076923 : value2 == 15u ? 0.41538462 : value2 == 16u ? 0.2 : condition11
            ? 0.6923077 : value14;
        bool condition12 = value2 == 13u;
        float value16 = value2 == 10u ? 0.8769231 : value2 == 11u ? 0.3846154 : value2 == 12u ? 0.7846154 : condition12
            ? 0.2923077 : value15;
        bool condition13 = value2 == 9u;
        float value17 = value2 == 6u ? 0.16923077 : value2 == 7u ? 0.6615385 : value2 == 8u ? 0.75384617 : condition13
            ? 0.26153848 : value16;
        bool condition14 = value2 == 5u;
        float value18 = value2 == 2u ? 0.13846155 : value2 == 3u ? 0.63076925 : value2 == 4u ? 0.046153847
            : condition14 ? 0.53846157 : value17;
        if (g_ditherCoeff * 0.01 - (value2 == 0u ? 0.015384615 : value2 == 1u ? 0.50769234 : value18) - 0.0001 < 0.0)
        {
            discard;
        }
    }
    if (WriteGBufferVelocity)
    {
        float product1 = (input.sv_position0.y * 2.0 + input.sv_position0.x + g_TAAParams2.x - 1.5) * 0.2;
        if ((frac(product1) * 5.0 + frac(dot(float2(2.4084506, 3.2535212), input.sv_position0.xy))) * 0.16666667
            + factor - 1.0 < 0.0)
        {
            discard;
        }
    }
    else if (factor - 0.5 < 0.0)
    {
        discard;
    }
    return output;
}

VS_OUTPUT fxo_entry6(VS_INPUT input, uniform bool UseFurAmplitudeTexture)
{
    VS_OUTPUT output;
    if (UseFurAmplitudeTexture == true) {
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
        uint4 r4 = 0u;

        v0.xyzw = input.position0;
        v1.x = asfloat(input.normal0);
        v2.x = asfloat(input.binormal0);
        v3.x = asfloat(input.tangent0);
        v4.xy = input.texcoord0;
        v5.xyzw = input.color0;

        uint4 fxo_tmp_ssa_s1 = (asuint(v1.xxxx) >> ((8u).xxxx & 31u));
        uint4 fxo_tmp_ssa_s2 = (asuint(v1.xxxx) >> ((16u).xxxx & 31u));
        uint fxo_tmp_expr_s3 = fxo_tmp_ssa_s1.y;
        uint4 fxo_tmp_expr_s4 = uint4(fxo_tmp_expr_s3, fxo_tmp_ssa_s2.z, fxo_tmp_expr_s3, fxo_tmp_expr_s3);
        uint4 fxo_tmp_expr_s5 = (fxo_tmp_expr_s4 & uint4(255u, 255u, 0u, 0u));
        uint4 fxo_tmp_ssa_s6 = asuint((float4(uint4(fxo_tmp_expr_s5.x, fxo_tmp_expr_s5.x, fxo_tmp_expr_s5.y, fxo_tmp_expr_s5.x))));
        uint4 fxo_tmp_expr_s7 = (asuint(v1.xxxx) & (255u).xxxx);
        uint4 fxo_tmp_ssa_s8 = asuint((float4(uint4(fxo_tmp_expr_s7.w, fxo_tmp_expr_s7.w, fxo_tmp_expr_s7.w, fxo_tmp_expr_s7.w))));
        precise float4 fxo_tmp_precise_s9 = mad(asfloat(uint4(fxo_tmp_ssa_s8.x, fxo_tmp_ssa_s6.y, fxo_tmp_ssa_s6.z, fxo_tmp_ssa_s8.x)), float4(0.007874016f, 0.007874016f, 0.007874016f, 0.0f), float4(-1.0f, -1.0f, -1.0f, 0.0f));
        uint4 fxo_tmp_ssa_s10 = asuint((fxo_tmp_precise_s9));
        precise float4 fxo_tmp_precise_s11 = (asfloat(uint4(asuint(fxo_tmp_ssa_s10).x, asuint(fxo_tmp_ssa_s10).y, asuint(fxo_tmp_ssa_s10).z, asuint(fxo_tmp_ssa_s10).x)) * float4(g_furParams.x, g_furParams.y, g_furParams.z, g_furParams.w).xxxx);
        uint4 fxo_tmp_ssa_s12 = asuint((fxo_tmp_precise_s11));
        precise float4 fxo_tmp_precise_s13 = (asfloat(uint4(asuint(fxo_tmp_ssa_s12).x, asuint(fxo_tmp_ssa_s12).y, asuint(fxo_tmp_ssa_s12).z, asuint(fxo_tmp_ssa_s12).x)) * float4(0.004f, 0.004f, 0.004f, 0.0f));
        uint4 fxo_tmp_ssa_s14 = asuint((fxo_tmp_precise_s13));
        uint fxo_width_137, fxo_height_137, fxo_depth_137, fxo_elements_137, fxo_levels_137, fxo_samples_137;
        furDisplacementAmplitude.GetDimensions(asint(((0.0f).xxxx).x), fxo_width_137, fxo_height_137, fxo_levels_137);
        fxo_depth_137 = 0u;
        uint4 fxo_ssa_137_0 = ((uint4)(uint4(fxo_width_137, fxo_height_137, fxo_depth_137, fxo_levels_137).xyzw));
        uint4 fxo_ssa_144_0 = asuint((float4(fxo_ssa_137_0.xyxx)));
        precise float4 fxo_precise_149 = (asfloat(uint4(fxo_ssa_144_0.x, fxo_ssa_144_0.y, fxo_ssa_144_0.x, fxo_ssa_144_0.x)) * v4.xyxx);
        uint4 fxo_ssa_149_0 = asuint((fxo_precise_149));
        uint4 fxo_ssa_156_0 = asuint((asfloat(int4(asfloat(uint4(asuint(fxo_ssa_149_0).x, asuint(fxo_ssa_149_0).y, asuint(fxo_ssa_149_0).x, asuint(fxo_ssa_149_0).x))))));
        uint4 fxo_tmp_ssa_s15 = asuint((float4(0.0f, 0.0f, 0.0f, 0.0f)));
        uint4 fxo_ssa_169_0 = asuint((furDisplacementAmplitude.Load(asint(uint4(fxo_ssa_156_0.x, fxo_ssa_156_0.y, fxo_tmp_ssa_s15.z, fxo_tmp_ssa_s15.w)).xyz).xyzw));
        precise float4 fxo_precise_176 = mad(asfloat(uint4(asuint(fxo_tmp_ssa_s14).x, asuint(fxo_tmp_ssa_s14).y, asuint(fxo_tmp_ssa_s14).z, asuint(fxo_tmp_ssa_s14).x)), asfloat(fxo_ssa_169_0.xyzx), v0.xyzx);
        uint4 fxo_ssa_176_0 = asuint((fxo_precise_176));
        uint fxo_expr_4 = asuint(fxo_ssa_176_0).y;
        precise float4 fxo_precise_185 = (asfloat(uint4(fxo_expr_4, fxo_expr_4, fxo_expr_4, fxo_expr_4)) * float4(g_world[1][0], g_world[1][1], g_world[1][2], g_world[1][3]).xyzx);
        uint4 fxo_ssa_185_0 = asuint((fxo_precise_185));
        uint fxo_expr_5 = asuint(fxo_ssa_176_0).x;
        precise float4 fxo_precise_193 = mad(asfloat(uint4(fxo_expr_5, fxo_expr_5, fxo_expr_5, fxo_expr_5)), float4(g_world[0][0], g_world[0][1], g_world[0][2], g_world[0][3]).xyzx, asfloat(uint4(asuint(fxo_ssa_185_0).x, asuint(fxo_ssa_185_0).y, asuint(fxo_ssa_185_0).z, asuint(fxo_ssa_185_0).x)));
        uint4 fxo_ssa_193_0 = asuint((fxo_precise_193));
        uint fxo_expr_6 = asuint(fxo_ssa_176_0).z;
        precise float4 fxo_precise_203 = mad(asfloat(uint4(fxo_expr_6, fxo_expr_6, fxo_expr_6, fxo_expr_6)), float4(g_world[2][0], g_world[2][1], g_world[2][2], g_world[2][3]).xyzx, asfloat(uint4(asuint(fxo_ssa_193_0).x, asuint(fxo_ssa_193_0).y, asuint(fxo_ssa_193_0).z, asuint(fxo_ssa_193_0).x)));
        uint4 fxo_ssa_203_0 = asuint((fxo_precise_203));
        precise float4 fxo_precise_213 = (asfloat(uint4(asuint(fxo_ssa_203_0).x, asuint(fxo_ssa_203_0).y, asuint(fxo_ssa_203_0).z, asuint(fxo_ssa_203_0).x)) + float4(g_world[3][0], g_world[3][1], g_world[3][2], g_world[3][3]).xyzx);
        uint4 fxo_ssa_213_0 = asuint((fxo_precise_213));
        uint fxo_tmp_expr_s16 = asuint(fxo_tmp_ssa_s10).y;
        precise float4 fxo_tmp_precise_s17 = (asfloat(uint4(fxo_tmp_expr_s16, fxo_tmp_expr_s16, fxo_tmp_expr_s16, fxo_tmp_expr_s16)) * float4(g_world[1][0], g_world[1][1], g_world[1][2], g_world[1][3]).xyzx);
        uint4 fxo_tmp_ssa_s18 = asuint((fxo_tmp_precise_s17));
        uint fxo_tmp_expr_s19 = asuint(fxo_tmp_ssa_s10).x;
        precise float4 fxo_tmp_precise_s20 = mad(asfloat(uint4(fxo_tmp_expr_s19, fxo_tmp_expr_s19, fxo_tmp_expr_s19, fxo_tmp_expr_s19)), float4(g_world[0][0], g_world[0][1], g_world[0][2], g_world[0][3]).xyxz, asfloat(uint4(asuint(fxo_tmp_ssa_s18).x, asuint(fxo_tmp_ssa_s18).y, asuint(fxo_tmp_ssa_s18).x, asuint(fxo_tmp_ssa_s18).z)));
        uint4 fxo_tmp_ssa_s21 = asuint((fxo_tmp_precise_s20));
        uint fxo_tmp_expr_s22 = asuint(fxo_tmp_ssa_s10).z;
        precise float4 fxo_tmp_precise_s23 = mad(asfloat(uint4(fxo_tmp_expr_s22, fxo_tmp_expr_s22, fxo_tmp_expr_s22, fxo_tmp_expr_s22)), float4(g_world[2][0], g_world[2][1], g_world[2][2], g_world[2][3]).xyzx, asfloat(uint4(asuint(fxo_tmp_ssa_s21).x, asuint(fxo_tmp_ssa_s21).y, asuint(fxo_tmp_ssa_s21).w, asuint(fxo_tmp_ssa_s21).x)));
        uint4 fxo_tmp_ssa_s24 = asuint((fxo_tmp_precise_s23));
        uint4 fxo_tmp_expr_s25 = asuint(fxo_tmp_ssa_s24);
        uint4 fxo_tmp_expr_s26 = uint4(fxo_tmp_expr_s25.x, fxo_tmp_expr_s25.y, fxo_tmp_expr_s25.z, fxo_tmp_expr_s25.x);
        float4 fxo_tmp_expr_s27 = asfloat(fxo_tmp_expr_s26);
        float4 fxo_tmp_expr_s28 = dot(fxo_tmp_expr_s27.xyz, fxo_tmp_expr_s27.xyz).xxxx;
        uint4 fxo_tmp_ssa_s29 = asuint((rsqrt(asfloat(uint4(asuint(fxo_tmp_expr_s28).w, asuint(fxo_tmp_expr_s28).w, asuint(fxo_tmp_expr_s28).w, asuint(fxo_tmp_expr_s28).w)))));
        precise float4 fxo_tmp_precise_s30 = (asfloat(uint4(fxo_tmp_ssa_s29.w, fxo_tmp_ssa_s29.w, fxo_tmp_ssa_s29.w, fxo_tmp_ssa_s29.w)) * asfloat(uint4(asuint(fxo_tmp_ssa_s24).x, asuint(fxo_tmp_ssa_s24).y, asuint(fxo_tmp_ssa_s24).z, asuint(fxo_tmp_ssa_s24).x)));
        o1.xyz = (fxo_tmp_precise_s30).xyz;
        precise float4 fxo_precise_268 = (asfloat(uint4(asuint(fxo_ssa_213_0).y, asuint(fxo_ssa_213_0).y, asuint(fxo_ssa_213_0).y, asuint(fxo_ssa_213_0).y)) * float4(g_jitteredViewProjMat[1][0], g_jitteredViewProjMat[1][1], g_jitteredViewProjMat[1][2], g_jitteredViewProjMat[1][3]));
        precise float4 fxo_precise_276 = mad(asfloat(uint4(asuint(fxo_ssa_213_0).x, asuint(fxo_ssa_213_0).x, asuint(fxo_ssa_213_0).x, asuint(fxo_ssa_213_0).x)), float4(g_jitteredViewProjMat[0][0], g_jitteredViewProjMat[0][1], g_jitteredViewProjMat[0][2], g_jitteredViewProjMat[0][3]), fxo_precise_268);
        precise float4 fxo_precise_286 = mad(asfloat(uint4(asuint(fxo_ssa_213_0).z, asuint(fxo_ssa_213_0).z, asuint(fxo_ssa_213_0).z, asuint(fxo_ssa_213_0).z)), float4(g_jitteredViewProjMat[2][0], g_jitteredViewProjMat[2][1], g_jitteredViewProjMat[2][2], g_jitteredViewProjMat[2][3]), fxo_precise_276);
        precise float4 fxo_precise_296 = (fxo_precise_286 + float4(g_jitteredViewProjMat[3][0], g_jitteredViewProjMat[3][1], g_jitteredViewProjMat[3][2], g_jitteredViewProjMat[3][3]));
        uint4 fxo_tmp_ssa_s31 = (asuint(v3.xxxx) >> ((8u).xxxx & 31u));
        uint4 fxo_tmp_ssa_s32 = (asuint(v3.xxxx) >> ((16u).xxxx & 31u));
        uint fxo_tmp_expr_s33 = fxo_tmp_ssa_s31.y;
        uint4 fxo_tmp_expr_s34 = uint4(fxo_tmp_expr_s33, fxo_tmp_ssa_s32.z, fxo_tmp_expr_s33, fxo_tmp_expr_s33);
        uint4 fxo_tmp_expr_s35 = (fxo_tmp_expr_s34 & uint4(255u, 255u, 0u, 0u));
        uint4 fxo_tmp_ssa_s36 = asuint((float4(uint4(fxo_tmp_expr_s35.x, fxo_tmp_expr_s35.x, fxo_tmp_expr_s35.y, fxo_tmp_expr_s35.x))));
        uint4 fxo_tmp_expr_s37 = (asuint(v3.xxxx) & (255u).xxxx);
        uint4 fxo_tmp_ssa_s38 = asuint((float4(uint4(fxo_tmp_expr_s37.w, fxo_tmp_expr_s37.w, fxo_tmp_expr_s37.w, fxo_tmp_expr_s37.w))));
        precise float4 fxo_tmp_precise_s39 = mad(asfloat(uint4(fxo_tmp_ssa_s38.x, fxo_tmp_ssa_s36.y, fxo_tmp_ssa_s36.z, fxo_tmp_ssa_s38.x)), float4(0.007874016f, 0.007874016f, 0.007874016f, 0.0f), float4(-1.0f, -1.0f, -1.0f, 0.0f));
        uint4 fxo_tmp_ssa_s40 = asuint((fxo_tmp_precise_s39));
        precise float4 fxo_tmp_precise_s41 = (asfloat(uint4(asuint(fxo_tmp_ssa_s40).y, asuint(fxo_tmp_ssa_s40).y, asuint(fxo_tmp_ssa_s40).y, asuint(fxo_tmp_ssa_s40).y)) * float4(g_world[1][0], g_world[1][1], g_world[1][2], g_world[1][3]).xyzx);
        uint4 fxo_tmp_ssa_s42 = asuint((fxo_tmp_precise_s41));
        precise float4 fxo_tmp_precise_s43 = mad(asfloat(uint4(asuint(fxo_tmp_ssa_s40).x, asuint(fxo_tmp_ssa_s40).x, asuint(fxo_tmp_ssa_s40).x, asuint(fxo_tmp_ssa_s40).x)), float4(g_world[0][0], g_world[0][1], g_world[0][2], g_world[0][3]).xyxz, asfloat(uint4(asuint(fxo_tmp_ssa_s42).x, asuint(fxo_tmp_ssa_s42).y, asuint(fxo_tmp_ssa_s42).x, asuint(fxo_tmp_ssa_s42).z)));
        uint4 fxo_tmp_ssa_s44 = asuint((fxo_tmp_precise_s43));
        precise float4 fxo_tmp_precise_s45 = mad(asfloat(uint4(asuint(fxo_tmp_ssa_s40).z, asuint(fxo_tmp_ssa_s40).z, asuint(fxo_tmp_ssa_s40).z, asuint(fxo_tmp_ssa_s40).z)), float4(g_world[2][0], g_world[2][1], g_world[2][2], g_world[2][3]).xyzx, asfloat(uint4(asuint(fxo_tmp_ssa_s44).x, asuint(fxo_tmp_ssa_s44).y, asuint(fxo_tmp_ssa_s44).w, asuint(fxo_tmp_ssa_s44).x)));
        uint4 fxo_tmp_ssa_s46 = asuint((fxo_tmp_precise_s45));
        uint4 fxo_tmp_expr_s47 = asuint(fxo_tmp_ssa_s46);
        uint4 fxo_tmp_expr_s48 = uint4(fxo_tmp_expr_s47.x, fxo_tmp_expr_s47.y, fxo_tmp_expr_s47.z, fxo_tmp_expr_s47.x);
        float4 fxo_tmp_expr_s49 = asfloat(fxo_tmp_expr_s48);
        float4 fxo_tmp_expr_s50 = dot(fxo_tmp_expr_s49.xyz, fxo_tmp_expr_s49.xyz).xxxx;
        uint4 fxo_tmp_ssa_s51 = asuint((rsqrt(asfloat(uint4(asuint(fxo_tmp_expr_s50).w, asuint(fxo_tmp_expr_s50).w, asuint(fxo_tmp_expr_s50).w, asuint(fxo_tmp_expr_s50).w)))));
        precise float4 fxo_tmp_precise_s52 = (asfloat(uint4(fxo_tmp_ssa_s51.w, fxo_tmp_ssa_s51.w, fxo_tmp_ssa_s51.w, fxo_tmp_ssa_s51.w)) * asfloat(uint4(asuint(fxo_tmp_ssa_s46).x, asuint(fxo_tmp_ssa_s46).y, asuint(fxo_tmp_ssa_s46).z, asuint(fxo_tmp_ssa_s46).x)));
        o2.xyz = (fxo_tmp_precise_s52).xyz;
        uint4 fxo_tmp_ssa_s53 = (asuint(v2.xxxx) >> ((8u).xxxx & 31u));
        uint4 fxo_tmp_ssa_s54 = (asuint(v2.xxxx) >> ((16u).xxxx & 31u));
        uint fxo_tmp_expr_s55 = fxo_tmp_ssa_s53.y;
        uint4 fxo_tmp_expr_s56 = uint4(fxo_tmp_expr_s55, fxo_tmp_ssa_s54.z, fxo_tmp_expr_s55, fxo_tmp_expr_s55);
        uint4 fxo_tmp_expr_s57 = (fxo_tmp_expr_s56 & uint4(255u, 255u, 0u, 0u));
        uint4 fxo_tmp_ssa_s58 = asuint((float4(uint4(fxo_tmp_expr_s57.x, fxo_tmp_expr_s57.x, fxo_tmp_expr_s57.y, fxo_tmp_expr_s57.x))));
        uint4 fxo_tmp_expr_s59 = (asuint(v2.xxxx) & (255u).xxxx);
        uint4 fxo_tmp_ssa_s60 = asuint((float4(uint4(fxo_tmp_expr_s59.w, fxo_tmp_expr_s59.w, fxo_tmp_expr_s59.w, fxo_tmp_expr_s59.w))));
        precise float4 fxo_tmp_precise_s61 = mad(asfloat(uint4(fxo_tmp_ssa_s60.x, fxo_tmp_ssa_s58.y, fxo_tmp_ssa_s58.z, fxo_tmp_ssa_s60.x)), float4(0.007874016f, 0.007874016f, 0.007874016f, 0.0f), float4(-1.0f, -1.0f, -1.0f, 0.0f));
        uint4 fxo_tmp_ssa_s62 = asuint((fxo_tmp_precise_s61));
        precise float4 fxo_tmp_precise_s63 = (asfloat(uint4(asuint(fxo_tmp_ssa_s62).y, asuint(fxo_tmp_ssa_s62).y, asuint(fxo_tmp_ssa_s62).y, asuint(fxo_tmp_ssa_s62).y)) * float4(g_world[1][0], g_world[1][1], g_world[1][2], g_world[1][3]).xyzx);
        uint4 fxo_tmp_ssa_s64 = asuint((fxo_tmp_precise_s63));
        precise float4 fxo_tmp_precise_s65 = mad(asfloat(uint4(asuint(fxo_tmp_ssa_s62).x, asuint(fxo_tmp_ssa_s62).x, asuint(fxo_tmp_ssa_s62).x, asuint(fxo_tmp_ssa_s62).x)), float4(g_world[0][0], g_world[0][1], g_world[0][2], g_world[0][3]).xyxz, asfloat(uint4(asuint(fxo_tmp_ssa_s64).x, asuint(fxo_tmp_ssa_s64).y, asuint(fxo_tmp_ssa_s64).x, asuint(fxo_tmp_ssa_s64).z)));
        uint4 fxo_tmp_ssa_s66 = asuint((fxo_tmp_precise_s65));
        precise float4 fxo_tmp_precise_s67 = mad(asfloat(uint4(asuint(fxo_tmp_ssa_s62).z, asuint(fxo_tmp_ssa_s62).z, asuint(fxo_tmp_ssa_s62).z, asuint(fxo_tmp_ssa_s62).z)), float4(g_world[2][0], g_world[2][1], g_world[2][2], g_world[2][3]).xyzx, asfloat(uint4(asuint(fxo_tmp_ssa_s66).x, asuint(fxo_tmp_ssa_s66).y, asuint(fxo_tmp_ssa_s66).w, asuint(fxo_tmp_ssa_s66).x)));
        uint4 fxo_tmp_ssa_s68 = asuint((fxo_tmp_precise_s67));
        uint4 fxo_tmp_expr_s69 = asuint(fxo_tmp_ssa_s68);
        uint4 fxo_tmp_expr_s70 = uint4(fxo_tmp_expr_s69.x, fxo_tmp_expr_s69.y, fxo_tmp_expr_s69.z, fxo_tmp_expr_s69.x);
        float4 fxo_tmp_expr_s71 = asfloat(fxo_tmp_expr_s70);
        float4 fxo_tmp_expr_s72 = dot(fxo_tmp_expr_s71.xyz, fxo_tmp_expr_s71.xyz).xxxx;
        uint4 fxo_tmp_ssa_s73 = asuint((rsqrt(asfloat(uint4(asuint(fxo_tmp_expr_s72).w, asuint(fxo_tmp_expr_s72).w, asuint(fxo_tmp_expr_s72).w, asuint(fxo_tmp_expr_s72).w)))));
        precise float4 fxo_tmp_precise_s74 = (asfloat(uint4(fxo_tmp_ssa_s73.w, fxo_tmp_ssa_s73.w, fxo_tmp_ssa_s73.w, fxo_tmp_ssa_s73.w)) * asfloat(uint4(asuint(fxo_tmp_ssa_s68).x, asuint(fxo_tmp_ssa_s68).y, asuint(fxo_tmp_ssa_s68).z, asuint(fxo_tmp_ssa_s68).x)));
        o3.xyz = (fxo_tmp_precise_s74).xyz;
        r0.xyzw = asuint(fxo_precise_296).xyzw;
        r1.xyz = asuint(fxo_ssa_176_0).xyz;
        r1.w = fxo_tmp_ssa_s73.w;
        r2.xyz = asuint(fxo_ssa_213_0).xyz;
        r2.w = fxo_ssa_169_0.w;
        r3.xyz = asuint(fxo_tmp_ssa_s68).xyz;
        r3.w = asuint(fxo_tmp_ssa_s66).w;
        r4.xyz = asuint(fxo_tmp_ssa_s64).xyz;
        if (asuint((asuint(float4(g_sunVisibility, asfloat(g_lightingQuality), asfloat((g_writeGBufferVelocityBranch) ? 0xffffffffu : 0u), asfloat((g_decalsBufferEnable) ? 0xffffffffu : 0u)).zzzz)).x) != 0u) {
            precise float4 fxo_tmp_precise_s75 = (asfloat(r1.yyyy) * float4(g_prevWorld[1][0], g_prevWorld[1][1], g_prevWorld[1][2], g_prevWorld[1][3]).xyzx);
            uint4 fxo_tmp_ssa_s76 = asuint((fxo_tmp_precise_s75));
            r3.xyz = fxo_tmp_ssa_s76.xyz;
            precise float4 fxo_tmp_precise_s77 = mad(asfloat(r1.xxxx), float4(g_prevWorld[0][0], g_prevWorld[0][1], g_prevWorld[0][2], g_prevWorld[0][3]).xyxz, asfloat(r3.xyxz));
            uint4 fxo_tmp_ssa_s78 = asuint((fxo_tmp_precise_s77));
            r1.xyw = fxo_tmp_ssa_s78.xyw;
            precise float4 fxo_tmp_precise_s79 = mad(asfloat(r1.zzzz), float4(g_prevWorld[2][0], g_prevWorld[2][1], g_prevWorld[2][2], g_prevWorld[2][3]).xyzx, asfloat(r1.xywx));
            uint4 fxo_tmp_ssa_s80 = asuint((fxo_tmp_precise_s79));
            r1.xyz = fxo_tmp_ssa_s80.xyz;
            precise float4 fxo_tmp_precise_s81 = (asfloat(r1.xyzx) + float4(g_prevWorld[3][0], g_prevWorld[3][1], g_prevWorld[3][2], g_prevWorld[3][3]).xyzx);
            uint4 fxo_tmp_ssa_s82 = asuint((fxo_tmp_precise_s81));
            r1.xyz = fxo_tmp_ssa_s82.xyz;
            precise float4 fxo_tmp_precise_s83 = (asfloat(r1.yyyy) * float4(g_reprojectionMat[1][0], g_reprojectionMat[1][1], g_reprojectionMat[1][2], g_reprojectionMat[1][3]).xywx);
            uint4 fxo_tmp_ssa_s84 = asuint((fxo_tmp_precise_s83));
            r3.xyz = fxo_tmp_ssa_s84.xyz;
            precise float4 fxo_tmp_precise_s85 = mad(asfloat(r1.xxxx), float4(g_reprojectionMat[0][0], g_reprojectionMat[0][1], g_reprojectionMat[0][2], g_reprojectionMat[0][3]).xyxw, asfloat(r3.xyxz));
            uint4 fxo_tmp_ssa_s86 = asuint((fxo_tmp_precise_s85));
            r1.xyw = fxo_tmp_ssa_s86.xyw;
            precise float4 fxo_tmp_precise_s87 = mad(asfloat(r1.zzzz), float4(g_reprojectionMat[2][0], g_reprojectionMat[2][1], g_reprojectionMat[2][2], g_reprojectionMat[2][3]).xywx, asfloat(r1.xywx));
            uint4 fxo_tmp_ssa_s88 = asuint((fxo_tmp_precise_s87));
            r1.xyz = fxo_tmp_ssa_s88.xyz;
            precise float4 fxo_tmp_precise_s89 = (asfloat(r1.xyzx) + float4(g_reprojectionMat[3][0], g_reprojectionMat[3][1], g_reprojectionMat[3][2], g_reprojectionMat[3][3]).xywx);
            uint4 fxo_tmp_ssa_s90 = asuint((fxo_tmp_precise_s89));
            r1.xyz = fxo_tmp_ssa_s90.xyz;
        }
        else {
            r1.xyz = asuint((float4(0.0f, 0.0f, 0.0f, 0.0f))).xyz;
        }
        o0.xyzw = (asfloat(r0)).xyzw;
        o5.w = (asfloat(r0.wwww)).w;
        o5.xyz = (asfloat(r2.xyzx)).xyz;
        o6.xyz = (asfloat(r1.xyzx)).xyz;
        o6.w = ((0.0f).xxxx).w;
        o7.xyzw = (v5).xyzw;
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
    else {
        uint value0;
        uint value1;
        uint2 value2;
        float2 value3;
        uint value4;
        float value5;
        precise float3 preciseValue6;
        precise float3 preciseValue7;
        precise float3 preciseValue8;
        precise float3 preciseValue9;
        precise float3 preciseValue10;
        precise float3 preciseValue11;
        precise float3 preciseValue12;
        precise float3 preciseValue13;
        precise float3 preciseValue14;
        precise float3 preciseValue15;
        float value16;
        float value17;
        precise float3 preciseValue18;
        precise float4 preciseValue19;
        precise float4 preciseValue20;
        precise float4 preciseValue21;
        precise float4 preciseValue22;
        uint value23;
        uint value24;
        uint2 value25;
        float2 value26;
        uint value27;
        float value28;
        precise float3 preciseValue29;
        precise float3 preciseValue30;
        precise float3 preciseValue31;
        precise float3 preciseValue32;
        float value33;
        float value34;
        precise float3 preciseValue35;
        uint value36;
        uint value37;
        uint2 value38;
        float2 value39;
        uint value40;
        float value41;
        precise float3 preciseValue42;
        precise float3 preciseValue43;
        precise float3 preciseValue44;
        precise float3 preciseValue45;
        float value46;
        float value47;
        precise float3 preciseValue48;
        float dxbcRegister0_0_0;
        float dxbcRegister0_0_1;
        float dxbcRegister0_0_2;
        float dxbcRegister0_0_3;
        float dxbcRegister0_1_0;
        float dxbcRegister0_1_1;
        float dxbcRegister0_1_2;
        float dxbcRegister0_1_3;
        float dxbcRegister0_2_0;
        float dxbcRegister0_2_1;
        float dxbcRegister0_2_2;
        float dxbcRegister0_3_0;
        float dxbcRegister0_3_1;
        float dxbcRegister0_3_2;
        float dxbcRegister0_3_3;
        float dxbcRegister0_4_0;
        float dxbcRegister0_4_1;
        float dxbcRegister0_4_2;
        float dxbcRegister2_1_0;
        float dxbcRegister2_1_1;
        float dxbcRegister2_1_2;
        float dxbcRegister2_2_0;
        float dxbcRegister2_2_1;
        float dxbcRegister2_2_2;
        float dxbcRegister2_3_0;
        float dxbcRegister2_3_1;
        float dxbcRegister2_3_2;
        uint value49;
        precise float3 preciseValue50;
        precise float3 preciseValue51;
        precise float3 preciseValue52;
        precise float3 preciseValue53;
        precise float3 preciseValue54;
        precise float3 preciseValue55;
        precise float3 preciseValue56;
        precise float3 preciseValue57;
        float dxbcMoveSnapshot0;
        float dxbcMoveSnapshot1;
        float dxbcMoveSnapshot2;
        float dxbcMoveSnapshot3;
        float dxbcMoveSnapshot4;
        float dxbcMoveSnapshot5;
        float dxbcMoveSnapshot6;
        float dxbcRegister2_0_0;
        float dxbcRegister2_0_1;
        float dxbcRegister2_0_2;
        float dxbcRegister2_0_3;
        float dxbcMoveSnapshot7;
        float dxbcRegister2_5_3;
        float dxbcMoveSnapshot8;
        float dxbcMoveSnapshot9;
        float dxbcMoveSnapshot10;
        float dxbcRegister2_5_0;
        float dxbcRegister2_5_1;
        float dxbcRegister2_5_2;
        float dxbcMoveSnapshot11;
        float dxbcMoveSnapshot12;
        float dxbcMoveSnapshot13;
        float dxbcRegister2_6_0;
        float dxbcRegister2_6_1;
        float dxbcRegister2_6_2;
        float dxbcMoveSnapshot14;
        float dxbcRegister2_6_3;
        float dxbcMoveSnapshot15;
        float dxbcMoveSnapshot16;
        float dxbcMoveSnapshot17;
        float dxbcMoveSnapshot18;
        float dxbcRegister2_7_0;
        float dxbcRegister2_7_1;
        float dxbcRegister2_7_2;
        float dxbcRegister2_7_3;
        float dxbcMoveSnapshot19;
        float dxbcMoveSnapshot20;
        float dxbcRegister2_4_0;
        float dxbcRegister2_4_1;
        value0 = (input.normal0 >> uint(8u));
        value1 = (input.normal0 >> uint(16u));
        value2 = (uint2(value0, value1) & uint2(255u, 255u));
        value3 = float2(value2);
        value4 = (input.normal0 & uint(255u));
        value5 = float(value4);
        preciseValue6 = mad(float3(value5, value3), float3(0.007874016f, 0.007874016f, 0.007874016f), float3(-1.0f,
            -1.0f, -1.0f));
        preciseValue7 = (preciseValue6 * float3(g_furParams.x, g_furParams.x, g_furParams.x));
        preciseValue8 = mad(preciseValue7, float3(0.004f, 0.004f, 0.004f), input.position0.xyz);
        preciseValue9 = (preciseValue8.yyy * float3(g_world[1][0], g_world[1][1], g_world[1][2]));
        preciseValue10 = mad(preciseValue8.xxx, float3(g_world[0][0], g_world[0][1], g_world[0][2]), preciseValue9);
        preciseValue11 = mad(preciseValue8.zzz, float3(g_world[2][0], g_world[2][1], g_world[2][2]),
            preciseValue10);
        preciseValue12 = (preciseValue11 + float3(g_world[3][0], g_world[3][1], g_world[3][2]));
        preciseValue13 = (preciseValue6.yyy * float3(g_world[1][0], g_world[1][1], g_world[1][2]));
        preciseValue14 = mad(preciseValue6.xxx, float3(g_world[0][0], g_world[0][1], g_world[0][2]),
            preciseValue13);
        preciseValue15 = mad(preciseValue6.zzz, float3(g_world[2][0], g_world[2][1], g_world[2][2]),
            preciseValue14);
        value16 = dot(preciseValue15, preciseValue15);
        value17 = rsqrt(value16);
        preciseValue18 = (float3(rsqrt(value16), rsqrt(value16), rsqrt(value16)) * preciseValue15);
        preciseValue19 = (preciseValue12.yyyy * float4(g_jitteredViewProjMat[1][0], g_jitteredViewProjMat[1][1],
            g_jitteredViewProjMat[1][2], g_jitteredViewProjMat[1][3]));
        preciseValue20 = mad(preciseValue12.xxxx, float4(g_jitteredViewProjMat[0][0], g_jitteredViewProjMat[0][1],
            g_jitteredViewProjMat[0][2], g_jitteredViewProjMat[0][3]), preciseValue19);
        preciseValue21 = mad(preciseValue12.zzzz, float4(g_jitteredViewProjMat[2][0], g_jitteredViewProjMat[2][1],
            g_jitteredViewProjMat[2][2], g_jitteredViewProjMat[2][3]), preciseValue20);
        preciseValue22 = (preciseValue21 + float4(g_jitteredViewProjMat[3][0], g_jitteredViewProjMat[3][1],
            g_jitteredViewProjMat[3][2], g_jitteredViewProjMat[3][3]));
        value23 = (input.tangent0 >> uint(8u));
        value24 = (input.tangent0 >> uint(16u));
        value25 = (uint2(value23, value24) & uint2(255u, 255u));
        value26 = float2(value25);
        value27 = (input.tangent0 & uint(255u));
        value28 = float(value27);
        preciseValue29 = mad(float3(value28, value26), float3(0.007874016f, 0.007874016f, 0.007874016f),
            float3(-1.0f, -1.0f, -1.0f));
        preciseValue30 = (preciseValue29.yyy * float3(g_world[1][0], g_world[1][1], g_world[1][2]));
        preciseValue31 = mad(preciseValue29.xxx, float3(g_world[0][0], g_world[0][1], g_world[0][2]),
            preciseValue30);
        preciseValue32 = mad(preciseValue29.zzz, float3(g_world[2][0], g_world[2][1], g_world[2][2]),
            preciseValue31);
        value33 = dot(preciseValue32, preciseValue32);
        value34 = rsqrt(value33);
        preciseValue35 = (float3(rsqrt(value33), rsqrt(value33), rsqrt(value33)) * preciseValue32);
        value36 = (input.binormal0 >> uint(8u));
        value37 = (input.binormal0 >> uint(16u));
        value38 = (uint2(value36, value37) & uint2(255u, 255u));
        value39 = float2(value38);
        value40 = (input.binormal0 & uint(255u));
        value41 = float(value40);
        preciseValue42 = mad(float3(value41, value39), float3(0.007874016f, 0.007874016f, 0.007874016f),
            float3(-1.0f, -1.0f, -1.0f));
        preciseValue43 = (preciseValue42.yyy * float3(g_world[1][0], g_world[1][1], g_world[1][2]));
        preciseValue44 = mad(preciseValue42.xxx, float3(g_world[0][0], g_world[0][1], g_world[0][2]),
            preciseValue43);
        preciseValue45 = mad(preciseValue42.zzz, float3(g_world[2][0], g_world[2][1], g_world[2][2]),
            preciseValue44);
        value46 = dot(preciseValue45, preciseValue45);
        value47 = rsqrt(value46);
        preciseValue48 = (float3(rsqrt(value46), rsqrt(value46), rsqrt(value46)) * preciseValue45);
        dxbcRegister0_0_0 = preciseValue22.x;
        dxbcRegister0_0_1 = preciseValue22.y;
        dxbcRegister0_0_2 = preciseValue22.z;
        dxbcRegister0_0_3 = preciseValue22.w;
        dxbcRegister0_1_0 = preciseValue8.x;
        dxbcRegister0_1_1 = preciseValue8.y;
        dxbcRegister0_1_2 = preciseValue8.z;
        dxbcRegister0_1_3 = value47.x;
        dxbcRegister0_2_0 = preciseValue12.x;
        dxbcRegister0_2_1 = preciseValue12.y;
        dxbcRegister0_2_2 = preciseValue12.z;
        dxbcRegister0_3_0 = preciseValue45.x;
        dxbcRegister0_3_1 = preciseValue45.y;
        dxbcRegister0_3_2 = preciseValue45.z;
        dxbcRegister0_3_3 = preciseValue44.z;
        dxbcRegister0_4_0 = preciseValue43.x;
        dxbcRegister0_4_1 = preciseValue43.y;
        dxbcRegister0_4_2 = preciseValue43.z;
        dxbcRegister2_1_0 = preciseValue18.x;
        dxbcRegister2_1_1 = preciseValue18.y;
        dxbcRegister2_1_2 = preciseValue18.z;
        dxbcRegister2_2_0 = preciseValue35.x;
        dxbcRegister2_2_1 = preciseValue35.y;
        dxbcRegister2_2_2 = preciseValue35.z;
        dxbcRegister2_3_0 = preciseValue48.x;
        dxbcRegister2_3_1 = preciseValue48.y;
        dxbcRegister2_3_2 = preciseValue48.z;
        value49 = asuint((g_writeGBufferVelocityBranch) ? 0xffffffffu : 0u);
        if ((value49.x != 0)) {
            preciseValue50 = (float3(dxbcRegister0_1_1, dxbcRegister0_1_1, dxbcRegister0_1_1) * 
                float3(g_prevWorld[1][0], g_prevWorld[1][1], g_prevWorld[1][2]));
            dxbcRegister0_3_0 = preciseValue50.x;
            dxbcRegister0_3_1 = preciseValue50.y;
            dxbcRegister0_3_2 = preciseValue50.z;
            preciseValue51 = mad(float3(dxbcRegister0_1_0, dxbcRegister0_1_0, dxbcRegister0_1_0),
                float3(g_prevWorld[0][0], g_prevWorld[0][1], g_prevWorld[0][2]), float3(dxbcRegister0_3_0,
                dxbcRegister0_3_1, dxbcRegister0_3_2));
            dxbcRegister0_1_0 = preciseValue51.x;
            dxbcRegister0_1_1 = preciseValue51.y;
            dxbcRegister0_1_3 = preciseValue51.z;
            preciseValue52 = mad(float3(dxbcRegister0_1_2, dxbcRegister0_1_2, dxbcRegister0_1_2),
                float3(g_prevWorld[2][0], g_prevWorld[2][1], g_prevWorld[2][2]), float3(dxbcRegister0_1_0,
                dxbcRegister0_1_1, dxbcRegister0_1_3));
            dxbcRegister0_1_0 = preciseValue52.x;
            dxbcRegister0_1_1 = preciseValue52.y;
            dxbcRegister0_1_2 = preciseValue52.z;
            preciseValue53 = (float3(dxbcRegister0_1_0, dxbcRegister0_1_1, dxbcRegister0_1_2) + 
                float3(g_prevWorld[3][0], g_prevWorld[3][1], g_prevWorld[3][2]));
            dxbcRegister0_1_0 = preciseValue53.x;
            dxbcRegister0_1_1 = preciseValue53.y;
            dxbcRegister0_1_2 = preciseValue53.z;
            preciseValue54 = (float3(dxbcRegister0_1_1, dxbcRegister0_1_1, dxbcRegister0_1_1) * 
                float3(g_reprojectionMat[1][0], g_reprojectionMat[1][1], g_reprojectionMat[1][3]));
            dxbcRegister0_3_0 = preciseValue54.x;
            dxbcRegister0_3_1 = preciseValue54.y;
            dxbcRegister0_3_2 = preciseValue54.z;
            preciseValue55 = mad(float3(dxbcRegister0_1_0, dxbcRegister0_1_0, dxbcRegister0_1_0),
                float3(g_reprojectionMat[0][0], g_reprojectionMat[0][1], g_reprojectionMat[0][3]),
                float3(dxbcRegister0_3_0, dxbcRegister0_3_1, dxbcRegister0_3_2));
            dxbcRegister0_1_0 = preciseValue55.x;
            dxbcRegister0_1_1 = preciseValue55.y;
            dxbcRegister0_1_3 = preciseValue55.z;
            preciseValue56 = mad(float3(dxbcRegister0_1_2, dxbcRegister0_1_2, dxbcRegister0_1_2),
                float3(g_reprojectionMat[2][0], g_reprojectionMat[2][1], g_reprojectionMat[2][3]),
                float3(dxbcRegister0_1_0, dxbcRegister0_1_1, dxbcRegister0_1_3));
            dxbcRegister0_1_0 = preciseValue56.x;
            dxbcRegister0_1_1 = preciseValue56.y;
            dxbcRegister0_1_2 = preciseValue56.z;
            preciseValue57 = (float3(dxbcRegister0_1_0, dxbcRegister0_1_1, dxbcRegister0_1_2) + 
                float3(g_reprojectionMat[3][0], g_reprojectionMat[3][1], g_reprojectionMat[3][3]));
            dxbcRegister0_1_0 = preciseValue57.x;
            dxbcRegister0_1_1 = preciseValue57.y;
            dxbcRegister0_1_2 = preciseValue57.z;
        }
        else {
            dxbcMoveSnapshot0 = 0.0f;
            dxbcMoveSnapshot1 = 0.0f;
            dxbcMoveSnapshot2 = 0.0f;
            dxbcRegister0_1_0 = dxbcMoveSnapshot0;
            dxbcRegister0_1_1 = dxbcMoveSnapshot1;
            dxbcRegister0_1_2 = dxbcMoveSnapshot2;
        }
        dxbcMoveSnapshot3 = dxbcRegister0_0_0;
        dxbcMoveSnapshot4 = dxbcRegister0_0_1;
        dxbcMoveSnapshot5 = dxbcRegister0_0_2;
        dxbcMoveSnapshot6 = dxbcRegister0_0_3;
        dxbcRegister2_0_0 = dxbcMoveSnapshot3;
        dxbcRegister2_0_1 = dxbcMoveSnapshot4;
        dxbcRegister2_0_2 = dxbcMoveSnapshot5;
        dxbcRegister2_0_3 = dxbcMoveSnapshot6;
        dxbcMoveSnapshot7 = dxbcRegister0_0_3;
        dxbcRegister2_5_3 = dxbcMoveSnapshot7;
        dxbcMoveSnapshot8 = dxbcRegister0_2_0;
        dxbcMoveSnapshot9 = dxbcRegister0_2_1;
        dxbcMoveSnapshot10 = dxbcRegister0_2_2;
        dxbcRegister2_5_0 = dxbcMoveSnapshot8;
        dxbcRegister2_5_1 = dxbcMoveSnapshot9;
        dxbcRegister2_5_2 = dxbcMoveSnapshot10;
        dxbcMoveSnapshot11 = dxbcRegister0_1_0;
        dxbcMoveSnapshot12 = dxbcRegister0_1_1;
        dxbcMoveSnapshot13 = dxbcRegister0_1_2;
        dxbcRegister2_6_0 = dxbcMoveSnapshot11;
        dxbcRegister2_6_1 = dxbcMoveSnapshot12;
        dxbcRegister2_6_2 = dxbcMoveSnapshot13;
        dxbcMoveSnapshot14 = 0.0f;
        dxbcRegister2_6_3 = dxbcMoveSnapshot14;
        dxbcMoveSnapshot15 = input.color0.x;
        dxbcMoveSnapshot16 = input.color0.y;
        dxbcMoveSnapshot17 = input.color0.z;
        dxbcMoveSnapshot18 = input.color0.w;
        dxbcRegister2_7_0 = dxbcMoveSnapshot15;
        dxbcRegister2_7_1 = dxbcMoveSnapshot16;
        dxbcRegister2_7_2 = dxbcMoveSnapshot17;
        dxbcRegister2_7_3 = dxbcMoveSnapshot18;
        dxbcMoveSnapshot19 = input.texcoord0.x;
        dxbcMoveSnapshot20 = input.texcoord0.y;
        dxbcRegister2_4_0 = dxbcMoveSnapshot19;
        dxbcRegister2_4_1 = dxbcMoveSnapshot20;
        output.sv_position0 = float4(dxbcRegister2_0_0, dxbcRegister2_0_1, dxbcRegister2_0_2, dxbcRegister2_0_3);
        output.texcoord1 = float3(dxbcRegister2_1_0, dxbcRegister2_1_1, dxbcRegister2_1_2);
        output.texcoord2 = float3(dxbcRegister2_2_0, dxbcRegister2_2_1, dxbcRegister2_2_2);
        output.texcoord3 = float3(dxbcRegister2_3_0, dxbcRegister2_3_1, dxbcRegister2_3_2);
        output.texcoord0 = float2(dxbcRegister2_4_0, dxbcRegister2_4_1);
        output.texcoord4 = float4(dxbcRegister2_5_0, dxbcRegister2_5_1, dxbcRegister2_5_2, dxbcRegister2_5_3);
        output.texcoord5 = float4(dxbcRegister2_6_0, dxbcRegister2_6_1, dxbcRegister2_6_2, dxbcRegister2_6_3);
        output.texcoord7 = float4(dxbcRegister2_7_0, dxbcRegister2_7_1, dxbcRegister2_7_2, dxbcRegister2_7_3);
    }
    return output;
}

PS_OUTPUT fxo_entry7(VS_OUTPUT input, bool input8 : SV_IsFrontFace, uniform bool AlphaTestEnable,
    uniform bool DitherTestEnable, uniform bool WriteGBufferVelocity)
{
    PS_OUTPUT output;
    float2 product2 = input.texcoord0 * g_furParams2.x;
    float sum = sin(tex2D(furSmlSampler, product2).x * g_furParams.z * 6.283185 + g_time.x * 2.0) * 0.2 + 1.0;
    float4 normalMapSample = tex2D(normalSmlSampler, input.texcoord0);
    float4 furMapSample = tex2D(furSmlSampler, (normalMapSample.wy * 2.0 - 1.0) * g_furParams.w * sum * 0.5 * 0.05
        + product2);
    float sum1 = 0.5 - g_furParams2.w;
    float factor = saturate((furMapSample.y - sum1) / (saturate(g_furParams2.w + 0.5) - sum1));
    float2 value19 = applyOverlay ? float2(134.0, 198.0) : float2(6.0, 70.0);
    float value20 = g_enableTerrainBlending ? value19.y : value19.x;
    float2 sum2 = furMapSample.xz * 2.0 - 1.0;
    float sum3 = 1.0 - normalMapSample.x;
    float3 sum4 = sum2.x * input.texcoord2 + sum2.y * input.texcoord3;
    float3 product3 = lerp(g_rootColor.xyz, g_tipColor.xyz, 0.5) * tex2D(albedoSmlSampler, input.texcoord0).xyz;
    output.sv_target0 = float4(lerp(tex2D(metallicGlossSmlSampler, input.texcoord0).xy, g_furParams2.zy,
        furMapSample.y), normalMapSample.z, (0.0 < input.texcoord5.w ? value20 + 32.0 : value20) * 0.003921569);
    output.sv_target1 = float4(normalize(sqrt(1.0 - min(dot(sum2, sum2), 1.0)) * input.texcoord1 + sum4) * 0.5 + 0.5,
        sum3);
    output.sv_target2 = float4(product3 * 2.0, 0.011764707);
    if (WriteGBufferVelocity)
    {
        output.sv_target3.xy = input.sv_position0.xy * g_TAAParams.zw - input.texcoord5.xy / input.texcoord5.z;
    }
    else
    {
        output.sv_target3.xy = 0.0;
    }
    output.sv_target3.zw = 0.0;
    output.sv_target4 = 0.0;
    if (DitherTestEnable)
    {
        float2 product = input.sv_position0.xy * 8.0;
        float4 value = product.yyxx >= -product.yyxx ? float4(8.0, 0.125, 8.0, 0.125)
            : float4(-8.0, -0.125, -8.0, -0.125);
        uint2 value1 = uint2(frac(value.yw * input.sv_position0.yx) * value.xz);
        uint value2 = value1.x + (value1.y << 3u);
        float value3 = value2 == 62u ? 0.83076924 : 0.33846155;
        bool condition = value2 == 61u;
        float value4 = value2 == 58u ? 0.86153847 : value2 == 59u ? 0.36923078 : value2 == 60u ? 0.95384616 : condition
            ? 0.46153846 : value3;
        bool condition1 = value2 == 57u;
        float value5 = value2 == 54u ? 0.092307694 : value2 == 55u ? 0.5846154 : value2 == 56u ? 0.9846154 : condition1
            ? 0.4923077 : value4;
        bool condition2 = value2 == 53u;
        float value6 = value2 == 50u ? 0.12307692 : value2 == 51u ? 0.61538464 : value2 == 52u ? 0.21538462
            : condition2 ? 0.7076923 : value5;
        bool condition3 = value2 == 49u;
        float value7 = value2 == 46u ? 0.8923077 : value2 == 47u ? 0.4 : value2 == 48u ? 0.24615385 : condition3
            ? 0.73846155 : value6;
        bool condition4 = value2 == 45u;
        float value8 = value2 == 42u ? 0.9230769 : value2 == 43u ? 0.43076923 : value2 == 44u ? 0.7692308 : condition4
            ? 0.2769231 : value7;
        bool condition5 = value2 == 41u;
        float value9 = value2 == 38u ? 0.15384616 : value2 == 39u ? 0.64615387 : value2 == 40u ? 0.8 : condition5
            ? 0.30769232 : value8;
        bool condition6 = value2 == 37u;
        float value10 = value2 == 34u ? 0.18461539 : value2 == 35u ? 0.6769231 : value2 == 36u ? 0.03076923
            : condition6 ? 0.52307695 : value9;
        bool condition7 = value2 == 33u;
        float value11 = value2 == 30u ? 0.84615386 : value2 == 31u ? 0.35384616 : value2 == 32u ? 0.06153846
            : condition7 ? 0.5538462 : value10;
        bool condition8 = value2 == 29u;
        float value12 = value2 == 26u ? 0.8153846 : value2 == 27u ? 0.32307693 : value2 == 28u ? 0.9692308 : condition8
            ? 0.47692308 : value11;
        bool condition9 = value2 == 25u;
        float value13 = value2 == 22u ? 0.10769231 : value2 == 23u ? 0.6 : value2 == 24u ? 0.93846154 : condition9
            ? 0.44615385 : value12;
        bool condition10 = value2 == 21u;
        float value14 = value2 == 18u ? 0.07692308 : value2 == 19u ? 0.5692308 : value2 == 20u ? 0.23076923
            : condition10 ? 0.72307694 : value13;
        bool condition11 = value2 == 17u;
        float value15 = value2 == 14u ? 0.9076923 : value2 == 15u ? 0.41538462 : value2 == 16u ? 0.2 : condition11
            ? 0.6923077 : value14;
        bool condition12 = value2 == 13u;
        float value16 = value2 == 10u ? 0.8769231 : value2 == 11u ? 0.3846154 : value2 == 12u ? 0.7846154 : condition12
            ? 0.2923077 : value15;
        bool condition13 = value2 == 9u;
        float value17 = value2 == 6u ? 0.16923077 : value2 == 7u ? 0.6615385 : value2 == 8u ? 0.75384617 : condition13
            ? 0.26153848 : value16;
        bool condition14 = value2 == 5u;
        float value18 = value2 == 2u ? 0.13846155 : value2 == 3u ? 0.63076925 : value2 == 4u ? 0.046153847
            : condition14 ? 0.53846157 : value17;
        if (g_ditherCoeff * 0.01 - (value2 == 0u ? 0.015384615 : value2 == 1u ? 0.50769234 : value18) - 0.0001 < 0.0)
        {
            discard;
        }
    }
    if (WriteGBufferVelocity)
    {
        float product1 = (input.sv_position0.y * 2.0 + input.sv_position0.x + g_TAAParams2.x - 1.5) * 0.2;
        if ((frac(product1) * 5.0 + frac(dot(float2(2.4084506, 3.2535212), input.sv_position0.xy))) * 0.16666667
            + factor - 1.0 < 0.0)
        {
            discard;
        }
    }
    else if (factor - 0.5 < 0.0)
    {
        discard;
    }
    return output;
}

VS_OUTPUT fxo_entry8(VS_INPUT input, uniform bool UseFurAmplitudeTexture)
{
    VS_OUTPUT output;
    if (UseFurAmplitudeTexture == true) {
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
        uint4 r4 = 0u;

        v0.xyzw = input.position0;
        v1.x = asfloat(input.normal0);
        v2.x = asfloat(input.binormal0);
        v3.x = asfloat(input.tangent0);
        v4.xy = input.texcoord0;
        v5.xyzw = input.color0;

        uint4 fxo_tmp_ssa_s1 = (asuint(v1.xxxx) >> ((8u).xxxx & 31u));
        uint4 fxo_tmp_ssa_s2 = (asuint(v1.xxxx) >> ((16u).xxxx & 31u));
        uint fxo_tmp_expr_s3 = fxo_tmp_ssa_s1.y;
        uint4 fxo_tmp_expr_s4 = uint4(fxo_tmp_expr_s3, fxo_tmp_ssa_s2.z, fxo_tmp_expr_s3, fxo_tmp_expr_s3);
        uint4 fxo_tmp_expr_s5 = (fxo_tmp_expr_s4 & uint4(255u, 255u, 0u, 0u));
        uint4 fxo_tmp_ssa_s6 = asuint((float4(uint4(fxo_tmp_expr_s5.x, fxo_tmp_expr_s5.x, fxo_tmp_expr_s5.y, fxo_tmp_expr_s5.x))));
        uint4 fxo_tmp_expr_s7 = (asuint(v1.xxxx) & (255u).xxxx);
        uint4 fxo_tmp_ssa_s8 = asuint((float4(uint4(fxo_tmp_expr_s7.w, fxo_tmp_expr_s7.w, fxo_tmp_expr_s7.w, fxo_tmp_expr_s7.w))));
        precise float4 fxo_tmp_precise_s9 = mad(asfloat(uint4(fxo_tmp_ssa_s8.x, fxo_tmp_ssa_s6.y, fxo_tmp_ssa_s6.z, fxo_tmp_ssa_s8.x)), float4(0.007874016f, 0.007874016f, 0.007874016f, 0.0f), float4(-1.0f, -1.0f, -1.0f, 0.0f));
        uint4 fxo_tmp_ssa_s10 = asuint((fxo_tmp_precise_s9));
        precise float4 fxo_tmp_precise_s11 = (asfloat(uint4(asuint(fxo_tmp_ssa_s10).x, asuint(fxo_tmp_ssa_s10).y, asuint(fxo_tmp_ssa_s10).z, asuint(fxo_tmp_ssa_s10).x)) * float4(g_furParams.x, g_furParams.y, g_furParams.z, g_furParams.w).xxxx);
        uint4 fxo_tmp_ssa_s12 = asuint((fxo_tmp_precise_s11));
        precise float4 fxo_tmp_precise_s13 = (asfloat(uint4(asuint(fxo_tmp_ssa_s12).x, asuint(fxo_tmp_ssa_s12).y, asuint(fxo_tmp_ssa_s12).z, asuint(fxo_tmp_ssa_s12).x)) * float4(0.006f, 0.006f, 0.006f, 0.0f));
        uint4 fxo_tmp_ssa_s14 = asuint((fxo_tmp_precise_s13));
        uint fxo_width_137, fxo_height_137, fxo_depth_137, fxo_elements_137, fxo_levels_137, fxo_samples_137;
        furDisplacementAmplitude.GetDimensions(asint(((0.0f).xxxx).x), fxo_width_137, fxo_height_137, fxo_levels_137);
        fxo_depth_137 = 0u;
        uint4 fxo_ssa_137_0 = ((uint4)(uint4(fxo_width_137, fxo_height_137, fxo_depth_137, fxo_levels_137).xyzw));
        uint4 fxo_ssa_144_0 = asuint((float4(fxo_ssa_137_0.xyxx)));
        precise float4 fxo_precise_149 = (asfloat(uint4(fxo_ssa_144_0.x, fxo_ssa_144_0.y, fxo_ssa_144_0.x, fxo_ssa_144_0.x)) * v4.xyxx);
        uint4 fxo_ssa_149_0 = asuint((fxo_precise_149));
        uint4 fxo_ssa_156_0 = asuint((asfloat(int4(asfloat(uint4(asuint(fxo_ssa_149_0).x, asuint(fxo_ssa_149_0).y, asuint(fxo_ssa_149_0).x, asuint(fxo_ssa_149_0).x))))));
        uint4 fxo_tmp_ssa_s15 = asuint((float4(0.0f, 0.0f, 0.0f, 0.0f)));
        uint4 fxo_ssa_169_0 = asuint((furDisplacementAmplitude.Load(asint(uint4(fxo_ssa_156_0.x, fxo_ssa_156_0.y, fxo_tmp_ssa_s15.z, fxo_tmp_ssa_s15.w)).xyz).xyzw));
        precise float4 fxo_precise_176 = mad(asfloat(uint4(asuint(fxo_tmp_ssa_s14).x, asuint(fxo_tmp_ssa_s14).y, asuint(fxo_tmp_ssa_s14).z, asuint(fxo_tmp_ssa_s14).x)), asfloat(fxo_ssa_169_0.xyzx), v0.xyzx);
        uint4 fxo_ssa_176_0 = asuint((fxo_precise_176));
        uint fxo_expr_4 = asuint(fxo_ssa_176_0).y;
        precise float4 fxo_precise_185 = (asfloat(uint4(fxo_expr_4, fxo_expr_4, fxo_expr_4, fxo_expr_4)) * float4(g_world[1][0], g_world[1][1], g_world[1][2], g_world[1][3]).xyzx);
        uint4 fxo_ssa_185_0 = asuint((fxo_precise_185));
        uint fxo_expr_5 = asuint(fxo_ssa_176_0).x;
        precise float4 fxo_precise_193 = mad(asfloat(uint4(fxo_expr_5, fxo_expr_5, fxo_expr_5, fxo_expr_5)), float4(g_world[0][0], g_world[0][1], g_world[0][2], g_world[0][3]).xyzx, asfloat(uint4(asuint(fxo_ssa_185_0).x, asuint(fxo_ssa_185_0).y, asuint(fxo_ssa_185_0).z, asuint(fxo_ssa_185_0).x)));
        uint4 fxo_ssa_193_0 = asuint((fxo_precise_193));
        uint fxo_expr_6 = asuint(fxo_ssa_176_0).z;
        precise float4 fxo_precise_203 = mad(asfloat(uint4(fxo_expr_6, fxo_expr_6, fxo_expr_6, fxo_expr_6)), float4(g_world[2][0], g_world[2][1], g_world[2][2], g_world[2][3]).xyzx, asfloat(uint4(asuint(fxo_ssa_193_0).x, asuint(fxo_ssa_193_0).y, asuint(fxo_ssa_193_0).z, asuint(fxo_ssa_193_0).x)));
        uint4 fxo_ssa_203_0 = asuint((fxo_precise_203));
        precise float4 fxo_precise_213 = (asfloat(uint4(asuint(fxo_ssa_203_0).x, asuint(fxo_ssa_203_0).y, asuint(fxo_ssa_203_0).z, asuint(fxo_ssa_203_0).x)) + float4(g_world[3][0], g_world[3][1], g_world[3][2], g_world[3][3]).xyzx);
        uint4 fxo_ssa_213_0 = asuint((fxo_precise_213));
        uint fxo_tmp_expr_s16 = asuint(fxo_tmp_ssa_s10).y;
        precise float4 fxo_tmp_precise_s17 = (asfloat(uint4(fxo_tmp_expr_s16, fxo_tmp_expr_s16, fxo_tmp_expr_s16, fxo_tmp_expr_s16)) * float4(g_world[1][0], g_world[1][1], g_world[1][2], g_world[1][3]).xyzx);
        uint4 fxo_tmp_ssa_s18 = asuint((fxo_tmp_precise_s17));
        uint fxo_tmp_expr_s19 = asuint(fxo_tmp_ssa_s10).x;
        precise float4 fxo_tmp_precise_s20 = mad(asfloat(uint4(fxo_tmp_expr_s19, fxo_tmp_expr_s19, fxo_tmp_expr_s19, fxo_tmp_expr_s19)), float4(g_world[0][0], g_world[0][1], g_world[0][2], g_world[0][3]).xyxz, asfloat(uint4(asuint(fxo_tmp_ssa_s18).x, asuint(fxo_tmp_ssa_s18).y, asuint(fxo_tmp_ssa_s18).x, asuint(fxo_tmp_ssa_s18).z)));
        uint4 fxo_tmp_ssa_s21 = asuint((fxo_tmp_precise_s20));
        uint fxo_tmp_expr_s22 = asuint(fxo_tmp_ssa_s10).z;
        precise float4 fxo_tmp_precise_s23 = mad(asfloat(uint4(fxo_tmp_expr_s22, fxo_tmp_expr_s22, fxo_tmp_expr_s22, fxo_tmp_expr_s22)), float4(g_world[2][0], g_world[2][1], g_world[2][2], g_world[2][3]).xyzx, asfloat(uint4(asuint(fxo_tmp_ssa_s21).x, asuint(fxo_tmp_ssa_s21).y, asuint(fxo_tmp_ssa_s21).w, asuint(fxo_tmp_ssa_s21).x)));
        uint4 fxo_tmp_ssa_s24 = asuint((fxo_tmp_precise_s23));
        uint4 fxo_tmp_expr_s25 = asuint(fxo_tmp_ssa_s24);
        uint4 fxo_tmp_expr_s26 = uint4(fxo_tmp_expr_s25.x, fxo_tmp_expr_s25.y, fxo_tmp_expr_s25.z, fxo_tmp_expr_s25.x);
        float4 fxo_tmp_expr_s27 = asfloat(fxo_tmp_expr_s26);
        float4 fxo_tmp_expr_s28 = dot(fxo_tmp_expr_s27.xyz, fxo_tmp_expr_s27.xyz).xxxx;
        uint4 fxo_tmp_ssa_s29 = asuint((rsqrt(asfloat(uint4(asuint(fxo_tmp_expr_s28).w, asuint(fxo_tmp_expr_s28).w, asuint(fxo_tmp_expr_s28).w, asuint(fxo_tmp_expr_s28).w)))));
        precise float4 fxo_tmp_precise_s30 = (asfloat(uint4(fxo_tmp_ssa_s29.w, fxo_tmp_ssa_s29.w, fxo_tmp_ssa_s29.w, fxo_tmp_ssa_s29.w)) * asfloat(uint4(asuint(fxo_tmp_ssa_s24).x, asuint(fxo_tmp_ssa_s24).y, asuint(fxo_tmp_ssa_s24).z, asuint(fxo_tmp_ssa_s24).x)));
        o1.xyz = (fxo_tmp_precise_s30).xyz;
        precise float4 fxo_precise_268 = (asfloat(uint4(asuint(fxo_ssa_213_0).y, asuint(fxo_ssa_213_0).y, asuint(fxo_ssa_213_0).y, asuint(fxo_ssa_213_0).y)) * float4(g_jitteredViewProjMat[1][0], g_jitteredViewProjMat[1][1], g_jitteredViewProjMat[1][2], g_jitteredViewProjMat[1][3]));
        precise float4 fxo_precise_276 = mad(asfloat(uint4(asuint(fxo_ssa_213_0).x, asuint(fxo_ssa_213_0).x, asuint(fxo_ssa_213_0).x, asuint(fxo_ssa_213_0).x)), float4(g_jitteredViewProjMat[0][0], g_jitteredViewProjMat[0][1], g_jitteredViewProjMat[0][2], g_jitteredViewProjMat[0][3]), fxo_precise_268);
        precise float4 fxo_precise_286 = mad(asfloat(uint4(asuint(fxo_ssa_213_0).z, asuint(fxo_ssa_213_0).z, asuint(fxo_ssa_213_0).z, asuint(fxo_ssa_213_0).z)), float4(g_jitteredViewProjMat[2][0], g_jitteredViewProjMat[2][1], g_jitteredViewProjMat[2][2], g_jitteredViewProjMat[2][3]), fxo_precise_276);
        precise float4 fxo_precise_296 = (fxo_precise_286 + float4(g_jitteredViewProjMat[3][0], g_jitteredViewProjMat[3][1], g_jitteredViewProjMat[3][2], g_jitteredViewProjMat[3][3]));
        uint4 fxo_tmp_ssa_s31 = (asuint(v3.xxxx) >> ((8u).xxxx & 31u));
        uint4 fxo_tmp_ssa_s32 = (asuint(v3.xxxx) >> ((16u).xxxx & 31u));
        uint fxo_tmp_expr_s33 = fxo_tmp_ssa_s31.y;
        uint4 fxo_tmp_expr_s34 = uint4(fxo_tmp_expr_s33, fxo_tmp_ssa_s32.z, fxo_tmp_expr_s33, fxo_tmp_expr_s33);
        uint4 fxo_tmp_expr_s35 = (fxo_tmp_expr_s34 & uint4(255u, 255u, 0u, 0u));
        uint4 fxo_tmp_ssa_s36 = asuint((float4(uint4(fxo_tmp_expr_s35.x, fxo_tmp_expr_s35.x, fxo_tmp_expr_s35.y, fxo_tmp_expr_s35.x))));
        uint4 fxo_tmp_expr_s37 = (asuint(v3.xxxx) & (255u).xxxx);
        uint4 fxo_tmp_ssa_s38 = asuint((float4(uint4(fxo_tmp_expr_s37.w, fxo_tmp_expr_s37.w, fxo_tmp_expr_s37.w, fxo_tmp_expr_s37.w))));
        precise float4 fxo_tmp_precise_s39 = mad(asfloat(uint4(fxo_tmp_ssa_s38.x, fxo_tmp_ssa_s36.y, fxo_tmp_ssa_s36.z, fxo_tmp_ssa_s38.x)), float4(0.007874016f, 0.007874016f, 0.007874016f, 0.0f), float4(-1.0f, -1.0f, -1.0f, 0.0f));
        uint4 fxo_tmp_ssa_s40 = asuint((fxo_tmp_precise_s39));
        precise float4 fxo_tmp_precise_s41 = (asfloat(uint4(asuint(fxo_tmp_ssa_s40).y, asuint(fxo_tmp_ssa_s40).y, asuint(fxo_tmp_ssa_s40).y, asuint(fxo_tmp_ssa_s40).y)) * float4(g_world[1][0], g_world[1][1], g_world[1][2], g_world[1][3]).xyzx);
        uint4 fxo_tmp_ssa_s42 = asuint((fxo_tmp_precise_s41));
        precise float4 fxo_tmp_precise_s43 = mad(asfloat(uint4(asuint(fxo_tmp_ssa_s40).x, asuint(fxo_tmp_ssa_s40).x, asuint(fxo_tmp_ssa_s40).x, asuint(fxo_tmp_ssa_s40).x)), float4(g_world[0][0], g_world[0][1], g_world[0][2], g_world[0][3]).xyxz, asfloat(uint4(asuint(fxo_tmp_ssa_s42).x, asuint(fxo_tmp_ssa_s42).y, asuint(fxo_tmp_ssa_s42).x, asuint(fxo_tmp_ssa_s42).z)));
        uint4 fxo_tmp_ssa_s44 = asuint((fxo_tmp_precise_s43));
        precise float4 fxo_tmp_precise_s45 = mad(asfloat(uint4(asuint(fxo_tmp_ssa_s40).z, asuint(fxo_tmp_ssa_s40).z, asuint(fxo_tmp_ssa_s40).z, asuint(fxo_tmp_ssa_s40).z)), float4(g_world[2][0], g_world[2][1], g_world[2][2], g_world[2][3]).xyzx, asfloat(uint4(asuint(fxo_tmp_ssa_s44).x, asuint(fxo_tmp_ssa_s44).y, asuint(fxo_tmp_ssa_s44).w, asuint(fxo_tmp_ssa_s44).x)));
        uint4 fxo_tmp_ssa_s46 = asuint((fxo_tmp_precise_s45));
        uint4 fxo_tmp_expr_s47 = asuint(fxo_tmp_ssa_s46);
        uint4 fxo_tmp_expr_s48 = uint4(fxo_tmp_expr_s47.x, fxo_tmp_expr_s47.y, fxo_tmp_expr_s47.z, fxo_tmp_expr_s47.x);
        float4 fxo_tmp_expr_s49 = asfloat(fxo_tmp_expr_s48);
        float4 fxo_tmp_expr_s50 = dot(fxo_tmp_expr_s49.xyz, fxo_tmp_expr_s49.xyz).xxxx;
        uint4 fxo_tmp_ssa_s51 = asuint((rsqrt(asfloat(uint4(asuint(fxo_tmp_expr_s50).w, asuint(fxo_tmp_expr_s50).w, asuint(fxo_tmp_expr_s50).w, asuint(fxo_tmp_expr_s50).w)))));
        precise float4 fxo_tmp_precise_s52 = (asfloat(uint4(fxo_tmp_ssa_s51.w, fxo_tmp_ssa_s51.w, fxo_tmp_ssa_s51.w, fxo_tmp_ssa_s51.w)) * asfloat(uint4(asuint(fxo_tmp_ssa_s46).x, asuint(fxo_tmp_ssa_s46).y, asuint(fxo_tmp_ssa_s46).z, asuint(fxo_tmp_ssa_s46).x)));
        o2.xyz = (fxo_tmp_precise_s52).xyz;
        uint4 fxo_tmp_ssa_s53 = (asuint(v2.xxxx) >> ((8u).xxxx & 31u));
        uint4 fxo_tmp_ssa_s54 = (asuint(v2.xxxx) >> ((16u).xxxx & 31u));
        uint fxo_tmp_expr_s55 = fxo_tmp_ssa_s53.y;
        uint4 fxo_tmp_expr_s56 = uint4(fxo_tmp_expr_s55, fxo_tmp_ssa_s54.z, fxo_tmp_expr_s55, fxo_tmp_expr_s55);
        uint4 fxo_tmp_expr_s57 = (fxo_tmp_expr_s56 & uint4(255u, 255u, 0u, 0u));
        uint4 fxo_tmp_ssa_s58 = asuint((float4(uint4(fxo_tmp_expr_s57.x, fxo_tmp_expr_s57.x, fxo_tmp_expr_s57.y, fxo_tmp_expr_s57.x))));
        uint4 fxo_tmp_expr_s59 = (asuint(v2.xxxx) & (255u).xxxx);
        uint4 fxo_tmp_ssa_s60 = asuint((float4(uint4(fxo_tmp_expr_s59.w, fxo_tmp_expr_s59.w, fxo_tmp_expr_s59.w, fxo_tmp_expr_s59.w))));
        precise float4 fxo_tmp_precise_s61 = mad(asfloat(uint4(fxo_tmp_ssa_s60.x, fxo_tmp_ssa_s58.y, fxo_tmp_ssa_s58.z, fxo_tmp_ssa_s60.x)), float4(0.007874016f, 0.007874016f, 0.007874016f, 0.0f), float4(-1.0f, -1.0f, -1.0f, 0.0f));
        uint4 fxo_tmp_ssa_s62 = asuint((fxo_tmp_precise_s61));
        precise float4 fxo_tmp_precise_s63 = (asfloat(uint4(asuint(fxo_tmp_ssa_s62).y, asuint(fxo_tmp_ssa_s62).y, asuint(fxo_tmp_ssa_s62).y, asuint(fxo_tmp_ssa_s62).y)) * float4(g_world[1][0], g_world[1][1], g_world[1][2], g_world[1][3]).xyzx);
        uint4 fxo_tmp_ssa_s64 = asuint((fxo_tmp_precise_s63));
        precise float4 fxo_tmp_precise_s65 = mad(asfloat(uint4(asuint(fxo_tmp_ssa_s62).x, asuint(fxo_tmp_ssa_s62).x, asuint(fxo_tmp_ssa_s62).x, asuint(fxo_tmp_ssa_s62).x)), float4(g_world[0][0], g_world[0][1], g_world[0][2], g_world[0][3]).xyxz, asfloat(uint4(asuint(fxo_tmp_ssa_s64).x, asuint(fxo_tmp_ssa_s64).y, asuint(fxo_tmp_ssa_s64).x, asuint(fxo_tmp_ssa_s64).z)));
        uint4 fxo_tmp_ssa_s66 = asuint((fxo_tmp_precise_s65));
        precise float4 fxo_tmp_precise_s67 = mad(asfloat(uint4(asuint(fxo_tmp_ssa_s62).z, asuint(fxo_tmp_ssa_s62).z, asuint(fxo_tmp_ssa_s62).z, asuint(fxo_tmp_ssa_s62).z)), float4(g_world[2][0], g_world[2][1], g_world[2][2], g_world[2][3]).xyzx, asfloat(uint4(asuint(fxo_tmp_ssa_s66).x, asuint(fxo_tmp_ssa_s66).y, asuint(fxo_tmp_ssa_s66).w, asuint(fxo_tmp_ssa_s66).x)));
        uint4 fxo_tmp_ssa_s68 = asuint((fxo_tmp_precise_s67));
        uint4 fxo_tmp_expr_s69 = asuint(fxo_tmp_ssa_s68);
        uint4 fxo_tmp_expr_s70 = uint4(fxo_tmp_expr_s69.x, fxo_tmp_expr_s69.y, fxo_tmp_expr_s69.z, fxo_tmp_expr_s69.x);
        float4 fxo_tmp_expr_s71 = asfloat(fxo_tmp_expr_s70);
        float4 fxo_tmp_expr_s72 = dot(fxo_tmp_expr_s71.xyz, fxo_tmp_expr_s71.xyz).xxxx;
        uint4 fxo_tmp_ssa_s73 = asuint((rsqrt(asfloat(uint4(asuint(fxo_tmp_expr_s72).w, asuint(fxo_tmp_expr_s72).w, asuint(fxo_tmp_expr_s72).w, asuint(fxo_tmp_expr_s72).w)))));
        precise float4 fxo_tmp_precise_s74 = (asfloat(uint4(fxo_tmp_ssa_s73.w, fxo_tmp_ssa_s73.w, fxo_tmp_ssa_s73.w, fxo_tmp_ssa_s73.w)) * asfloat(uint4(asuint(fxo_tmp_ssa_s68).x, asuint(fxo_tmp_ssa_s68).y, asuint(fxo_tmp_ssa_s68).z, asuint(fxo_tmp_ssa_s68).x)));
        o3.xyz = (fxo_tmp_precise_s74).xyz;
        r0.xyzw = asuint(fxo_precise_296).xyzw;
        r1.xyz = asuint(fxo_ssa_176_0).xyz;
        r1.w = fxo_tmp_ssa_s73.w;
        r2.xyz = asuint(fxo_ssa_213_0).xyz;
        r2.w = fxo_ssa_169_0.w;
        r3.xyz = asuint(fxo_tmp_ssa_s68).xyz;
        r3.w = asuint(fxo_tmp_ssa_s66).w;
        r4.xyz = asuint(fxo_tmp_ssa_s64).xyz;
        if (asuint((asuint(float4(g_sunVisibility, asfloat(g_lightingQuality), asfloat((g_writeGBufferVelocityBranch) ? 0xffffffffu : 0u), asfloat((g_decalsBufferEnable) ? 0xffffffffu : 0u)).zzzz)).x) != 0u) {
            precise float4 fxo_tmp_precise_s75 = (asfloat(r1.yyyy) * float4(g_prevWorld[1][0], g_prevWorld[1][1], g_prevWorld[1][2], g_prevWorld[1][3]).xyzx);
            uint4 fxo_tmp_ssa_s76 = asuint((fxo_tmp_precise_s75));
            r3.xyz = fxo_tmp_ssa_s76.xyz;
            precise float4 fxo_tmp_precise_s77 = mad(asfloat(r1.xxxx), float4(g_prevWorld[0][0], g_prevWorld[0][1], g_prevWorld[0][2], g_prevWorld[0][3]).xyxz, asfloat(r3.xyxz));
            uint4 fxo_tmp_ssa_s78 = asuint((fxo_tmp_precise_s77));
            r1.xyw = fxo_tmp_ssa_s78.xyw;
            precise float4 fxo_tmp_precise_s79 = mad(asfloat(r1.zzzz), float4(g_prevWorld[2][0], g_prevWorld[2][1], g_prevWorld[2][2], g_prevWorld[2][3]).xyzx, asfloat(r1.xywx));
            uint4 fxo_tmp_ssa_s80 = asuint((fxo_tmp_precise_s79));
            r1.xyz = fxo_tmp_ssa_s80.xyz;
            precise float4 fxo_tmp_precise_s81 = (asfloat(r1.xyzx) + float4(g_prevWorld[3][0], g_prevWorld[3][1], g_prevWorld[3][2], g_prevWorld[3][3]).xyzx);
            uint4 fxo_tmp_ssa_s82 = asuint((fxo_tmp_precise_s81));
            r1.xyz = fxo_tmp_ssa_s82.xyz;
            precise float4 fxo_tmp_precise_s83 = (asfloat(r1.yyyy) * float4(g_reprojectionMat[1][0], g_reprojectionMat[1][1], g_reprojectionMat[1][2], g_reprojectionMat[1][3]).xywx);
            uint4 fxo_tmp_ssa_s84 = asuint((fxo_tmp_precise_s83));
            r3.xyz = fxo_tmp_ssa_s84.xyz;
            precise float4 fxo_tmp_precise_s85 = mad(asfloat(r1.xxxx), float4(g_reprojectionMat[0][0], g_reprojectionMat[0][1], g_reprojectionMat[0][2], g_reprojectionMat[0][3]).xyxw, asfloat(r3.xyxz));
            uint4 fxo_tmp_ssa_s86 = asuint((fxo_tmp_precise_s85));
            r1.xyw = fxo_tmp_ssa_s86.xyw;
            precise float4 fxo_tmp_precise_s87 = mad(asfloat(r1.zzzz), float4(g_reprojectionMat[2][0], g_reprojectionMat[2][1], g_reprojectionMat[2][2], g_reprojectionMat[2][3]).xywx, asfloat(r1.xywx));
            uint4 fxo_tmp_ssa_s88 = asuint((fxo_tmp_precise_s87));
            r1.xyz = fxo_tmp_ssa_s88.xyz;
            precise float4 fxo_tmp_precise_s89 = (asfloat(r1.xyzx) + float4(g_reprojectionMat[3][0], g_reprojectionMat[3][1], g_reprojectionMat[3][2], g_reprojectionMat[3][3]).xywx);
            uint4 fxo_tmp_ssa_s90 = asuint((fxo_tmp_precise_s89));
            r1.xyz = fxo_tmp_ssa_s90.xyz;
        }
        else {
            r1.xyz = asuint((float4(0.0f, 0.0f, 0.0f, 0.0f))).xyz;
        }
        o0.xyzw = (asfloat(r0)).xyzw;
        o5.w = (asfloat(r0.wwww)).w;
        o5.xyz = (asfloat(r2.xyzx)).xyz;
        o6.xyz = (asfloat(r1.xyzx)).xyz;
        o6.w = ((0.0f).xxxx).w;
        o7.xyzw = (v5).xyzw;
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
    else {
        uint value0;
        uint value1;
        uint2 value2;
        float2 value3;
        uint value4;
        float value5;
        precise float3 preciseValue6;
        precise float3 preciseValue7;
        precise float3 preciseValue8;
        precise float3 preciseValue9;
        precise float3 preciseValue10;
        precise float3 preciseValue11;
        precise float3 preciseValue12;
        precise float3 preciseValue13;
        precise float3 preciseValue14;
        precise float3 preciseValue15;
        float value16;
        float value17;
        precise float3 preciseValue18;
        precise float4 preciseValue19;
        precise float4 preciseValue20;
        precise float4 preciseValue21;
        precise float4 preciseValue22;
        uint value23;
        uint value24;
        uint2 value25;
        float2 value26;
        uint value27;
        float value28;
        precise float3 preciseValue29;
        precise float3 preciseValue30;
        precise float3 preciseValue31;
        precise float3 preciseValue32;
        float value33;
        float value34;
        precise float3 preciseValue35;
        uint value36;
        uint value37;
        uint2 value38;
        float2 value39;
        uint value40;
        float value41;
        precise float3 preciseValue42;
        precise float3 preciseValue43;
        precise float3 preciseValue44;
        precise float3 preciseValue45;
        float value46;
        float value47;
        precise float3 preciseValue48;
        float dxbcRegister0_0_0;
        float dxbcRegister0_0_1;
        float dxbcRegister0_0_2;
        float dxbcRegister0_0_3;
        float dxbcRegister0_1_0;
        float dxbcRegister0_1_1;
        float dxbcRegister0_1_2;
        float dxbcRegister0_1_3;
        float dxbcRegister0_2_0;
        float dxbcRegister0_2_1;
        float dxbcRegister0_2_2;
        float dxbcRegister0_3_0;
        float dxbcRegister0_3_1;
        float dxbcRegister0_3_2;
        float dxbcRegister0_3_3;
        float dxbcRegister0_4_0;
        float dxbcRegister0_4_1;
        float dxbcRegister0_4_2;
        float dxbcRegister2_1_0;
        float dxbcRegister2_1_1;
        float dxbcRegister2_1_2;
        float dxbcRegister2_2_0;
        float dxbcRegister2_2_1;
        float dxbcRegister2_2_2;
        float dxbcRegister2_3_0;
        float dxbcRegister2_3_1;
        float dxbcRegister2_3_2;
        uint value49;
        precise float3 preciseValue50;
        precise float3 preciseValue51;
        precise float3 preciseValue52;
        precise float3 preciseValue53;
        precise float3 preciseValue54;
        precise float3 preciseValue55;
        precise float3 preciseValue56;
        precise float3 preciseValue57;
        float dxbcMoveSnapshot0;
        float dxbcMoveSnapshot1;
        float dxbcMoveSnapshot2;
        float dxbcMoveSnapshot3;
        float dxbcMoveSnapshot4;
        float dxbcMoveSnapshot5;
        float dxbcMoveSnapshot6;
        float dxbcRegister2_0_0;
        float dxbcRegister2_0_1;
        float dxbcRegister2_0_2;
        float dxbcRegister2_0_3;
        float dxbcMoveSnapshot7;
        float dxbcRegister2_5_3;
        float dxbcMoveSnapshot8;
        float dxbcMoveSnapshot9;
        float dxbcMoveSnapshot10;
        float dxbcRegister2_5_0;
        float dxbcRegister2_5_1;
        float dxbcRegister2_5_2;
        float dxbcMoveSnapshot11;
        float dxbcMoveSnapshot12;
        float dxbcMoveSnapshot13;
        float dxbcRegister2_6_0;
        float dxbcRegister2_6_1;
        float dxbcRegister2_6_2;
        float dxbcMoveSnapshot14;
        float dxbcRegister2_6_3;
        float dxbcMoveSnapshot15;
        float dxbcMoveSnapshot16;
        float dxbcMoveSnapshot17;
        float dxbcMoveSnapshot18;
        float dxbcRegister2_7_0;
        float dxbcRegister2_7_1;
        float dxbcRegister2_7_2;
        float dxbcRegister2_7_3;
        float dxbcMoveSnapshot19;
        float dxbcMoveSnapshot20;
        float dxbcRegister2_4_0;
        float dxbcRegister2_4_1;
        value0 = (input.normal0 >> uint(8u));
        value1 = (input.normal0 >> uint(16u));
        value2 = (uint2(value0, value1) & uint2(255u, 255u));
        value3 = float2(value2);
        value4 = (input.normal0 & uint(255u));
        value5 = float(value4);
        preciseValue6 = mad(float3(value5, value3), float3(0.007874016f, 0.007874016f, 0.007874016f), float3(-1.0f,
            -1.0f, -1.0f));
        preciseValue7 = (preciseValue6 * float3(g_furParams.x, g_furParams.x, g_furParams.x));
        preciseValue8 = mad(preciseValue7, float3(0.006f, 0.006f, 0.006f), input.position0.xyz);
        preciseValue9 = (preciseValue8.yyy * float3(g_world[1][0], g_world[1][1], g_world[1][2]));
        preciseValue10 = mad(preciseValue8.xxx, float3(g_world[0][0], g_world[0][1], g_world[0][2]), preciseValue9);
        preciseValue11 = mad(preciseValue8.zzz, float3(g_world[2][0], g_world[2][1], g_world[2][2]),
            preciseValue10);
        preciseValue12 = (preciseValue11 + float3(g_world[3][0], g_world[3][1], g_world[3][2]));
        preciseValue13 = (preciseValue6.yyy * float3(g_world[1][0], g_world[1][1], g_world[1][2]));
        preciseValue14 = mad(preciseValue6.xxx, float3(g_world[0][0], g_world[0][1], g_world[0][2]),
            preciseValue13);
        preciseValue15 = mad(preciseValue6.zzz, float3(g_world[2][0], g_world[2][1], g_world[2][2]),
            preciseValue14);
        value16 = dot(preciseValue15, preciseValue15);
        value17 = rsqrt(value16);
        preciseValue18 = (float3(rsqrt(value16), rsqrt(value16), rsqrt(value16)) * preciseValue15);
        preciseValue19 = (preciseValue12.yyyy * float4(g_jitteredViewProjMat[1][0], g_jitteredViewProjMat[1][1],
            g_jitteredViewProjMat[1][2], g_jitteredViewProjMat[1][3]));
        preciseValue20 = mad(preciseValue12.xxxx, float4(g_jitteredViewProjMat[0][0], g_jitteredViewProjMat[0][1],
            g_jitteredViewProjMat[0][2], g_jitteredViewProjMat[0][3]), preciseValue19);
        preciseValue21 = mad(preciseValue12.zzzz, float4(g_jitteredViewProjMat[2][0], g_jitteredViewProjMat[2][1],
            g_jitteredViewProjMat[2][2], g_jitteredViewProjMat[2][3]), preciseValue20);
        preciseValue22 = (preciseValue21 + float4(g_jitteredViewProjMat[3][0], g_jitteredViewProjMat[3][1],
            g_jitteredViewProjMat[3][2], g_jitteredViewProjMat[3][3]));
        value23 = (input.tangent0 >> uint(8u));
        value24 = (input.tangent0 >> uint(16u));
        value25 = (uint2(value23, value24) & uint2(255u, 255u));
        value26 = float2(value25);
        value27 = (input.tangent0 & uint(255u));
        value28 = float(value27);
        preciseValue29 = mad(float3(value28, value26), float3(0.007874016f, 0.007874016f, 0.007874016f),
            float3(-1.0f, -1.0f, -1.0f));
        preciseValue30 = (preciseValue29.yyy * float3(g_world[1][0], g_world[1][1], g_world[1][2]));
        preciseValue31 = mad(preciseValue29.xxx, float3(g_world[0][0], g_world[0][1], g_world[0][2]),
            preciseValue30);
        preciseValue32 = mad(preciseValue29.zzz, float3(g_world[2][0], g_world[2][1], g_world[2][2]),
            preciseValue31);
        value33 = dot(preciseValue32, preciseValue32);
        value34 = rsqrt(value33);
        preciseValue35 = (float3(rsqrt(value33), rsqrt(value33), rsqrt(value33)) * preciseValue32);
        value36 = (input.binormal0 >> uint(8u));
        value37 = (input.binormal0 >> uint(16u));
        value38 = (uint2(value36, value37) & uint2(255u, 255u));
        value39 = float2(value38);
        value40 = (input.binormal0 & uint(255u));
        value41 = float(value40);
        preciseValue42 = mad(float3(value41, value39), float3(0.007874016f, 0.007874016f, 0.007874016f),
            float3(-1.0f, -1.0f, -1.0f));
        preciseValue43 = (preciseValue42.yyy * float3(g_world[1][0], g_world[1][1], g_world[1][2]));
        preciseValue44 = mad(preciseValue42.xxx, float3(g_world[0][0], g_world[0][1], g_world[0][2]),
            preciseValue43);
        preciseValue45 = mad(preciseValue42.zzz, float3(g_world[2][0], g_world[2][1], g_world[2][2]),
            preciseValue44);
        value46 = dot(preciseValue45, preciseValue45);
        value47 = rsqrt(value46);
        preciseValue48 = (float3(rsqrt(value46), rsqrt(value46), rsqrt(value46)) * preciseValue45);
        dxbcRegister0_0_0 = preciseValue22.x;
        dxbcRegister0_0_1 = preciseValue22.y;
        dxbcRegister0_0_2 = preciseValue22.z;
        dxbcRegister0_0_3 = preciseValue22.w;
        dxbcRegister0_1_0 = preciseValue8.x;
        dxbcRegister0_1_1 = preciseValue8.y;
        dxbcRegister0_1_2 = preciseValue8.z;
        dxbcRegister0_1_3 = value47.x;
        dxbcRegister0_2_0 = preciseValue12.x;
        dxbcRegister0_2_1 = preciseValue12.y;
        dxbcRegister0_2_2 = preciseValue12.z;
        dxbcRegister0_3_0 = preciseValue45.x;
        dxbcRegister0_3_1 = preciseValue45.y;
        dxbcRegister0_3_2 = preciseValue45.z;
        dxbcRegister0_3_3 = preciseValue44.z;
        dxbcRegister0_4_0 = preciseValue43.x;
        dxbcRegister0_4_1 = preciseValue43.y;
        dxbcRegister0_4_2 = preciseValue43.z;
        dxbcRegister2_1_0 = preciseValue18.x;
        dxbcRegister2_1_1 = preciseValue18.y;
        dxbcRegister2_1_2 = preciseValue18.z;
        dxbcRegister2_2_0 = preciseValue35.x;
        dxbcRegister2_2_1 = preciseValue35.y;
        dxbcRegister2_2_2 = preciseValue35.z;
        dxbcRegister2_3_0 = preciseValue48.x;
        dxbcRegister2_3_1 = preciseValue48.y;
        dxbcRegister2_3_2 = preciseValue48.z;
        value49 = asuint((g_writeGBufferVelocityBranch) ? 0xffffffffu : 0u);
        if ((value49.x != 0)) {
            preciseValue50 = (float3(dxbcRegister0_1_1, dxbcRegister0_1_1, dxbcRegister0_1_1) * 
                float3(g_prevWorld[1][0], g_prevWorld[1][1], g_prevWorld[1][2]));
            dxbcRegister0_3_0 = preciseValue50.x;
            dxbcRegister0_3_1 = preciseValue50.y;
            dxbcRegister0_3_2 = preciseValue50.z;
            preciseValue51 = mad(float3(dxbcRegister0_1_0, dxbcRegister0_1_0, dxbcRegister0_1_0),
                float3(g_prevWorld[0][0], g_prevWorld[0][1], g_prevWorld[0][2]), float3(dxbcRegister0_3_0,
                dxbcRegister0_3_1, dxbcRegister0_3_2));
            dxbcRegister0_1_0 = preciseValue51.x;
            dxbcRegister0_1_1 = preciseValue51.y;
            dxbcRegister0_1_3 = preciseValue51.z;
            preciseValue52 = mad(float3(dxbcRegister0_1_2, dxbcRegister0_1_2, dxbcRegister0_1_2),
                float3(g_prevWorld[2][0], g_prevWorld[2][1], g_prevWorld[2][2]), float3(dxbcRegister0_1_0,
                dxbcRegister0_1_1, dxbcRegister0_1_3));
            dxbcRegister0_1_0 = preciseValue52.x;
            dxbcRegister0_1_1 = preciseValue52.y;
            dxbcRegister0_1_2 = preciseValue52.z;
            preciseValue53 = (float3(dxbcRegister0_1_0, dxbcRegister0_1_1, dxbcRegister0_1_2) + 
                float3(g_prevWorld[3][0], g_prevWorld[3][1], g_prevWorld[3][2]));
            dxbcRegister0_1_0 = preciseValue53.x;
            dxbcRegister0_1_1 = preciseValue53.y;
            dxbcRegister0_1_2 = preciseValue53.z;
            preciseValue54 = (float3(dxbcRegister0_1_1, dxbcRegister0_1_1, dxbcRegister0_1_1) * 
                float3(g_reprojectionMat[1][0], g_reprojectionMat[1][1], g_reprojectionMat[1][3]));
            dxbcRegister0_3_0 = preciseValue54.x;
            dxbcRegister0_3_1 = preciseValue54.y;
            dxbcRegister0_3_2 = preciseValue54.z;
            preciseValue55 = mad(float3(dxbcRegister0_1_0, dxbcRegister0_1_0, dxbcRegister0_1_0),
                float3(g_reprojectionMat[0][0], g_reprojectionMat[0][1], g_reprojectionMat[0][3]),
                float3(dxbcRegister0_3_0, dxbcRegister0_3_1, dxbcRegister0_3_2));
            dxbcRegister0_1_0 = preciseValue55.x;
            dxbcRegister0_1_1 = preciseValue55.y;
            dxbcRegister0_1_3 = preciseValue55.z;
            preciseValue56 = mad(float3(dxbcRegister0_1_2, dxbcRegister0_1_2, dxbcRegister0_1_2),
                float3(g_reprojectionMat[2][0], g_reprojectionMat[2][1], g_reprojectionMat[2][3]),
                float3(dxbcRegister0_1_0, dxbcRegister0_1_1, dxbcRegister0_1_3));
            dxbcRegister0_1_0 = preciseValue56.x;
            dxbcRegister0_1_1 = preciseValue56.y;
            dxbcRegister0_1_2 = preciseValue56.z;
            preciseValue57 = (float3(dxbcRegister0_1_0, dxbcRegister0_1_1, dxbcRegister0_1_2) + 
                float3(g_reprojectionMat[3][0], g_reprojectionMat[3][1], g_reprojectionMat[3][3]));
            dxbcRegister0_1_0 = preciseValue57.x;
            dxbcRegister0_1_1 = preciseValue57.y;
            dxbcRegister0_1_2 = preciseValue57.z;
        }
        else {
            dxbcMoveSnapshot0 = 0.0f;
            dxbcMoveSnapshot1 = 0.0f;
            dxbcMoveSnapshot2 = 0.0f;
            dxbcRegister0_1_0 = dxbcMoveSnapshot0;
            dxbcRegister0_1_1 = dxbcMoveSnapshot1;
            dxbcRegister0_1_2 = dxbcMoveSnapshot2;
        }
        dxbcMoveSnapshot3 = dxbcRegister0_0_0;
        dxbcMoveSnapshot4 = dxbcRegister0_0_1;
        dxbcMoveSnapshot5 = dxbcRegister0_0_2;
        dxbcMoveSnapshot6 = dxbcRegister0_0_3;
        dxbcRegister2_0_0 = dxbcMoveSnapshot3;
        dxbcRegister2_0_1 = dxbcMoveSnapshot4;
        dxbcRegister2_0_2 = dxbcMoveSnapshot5;
        dxbcRegister2_0_3 = dxbcMoveSnapshot6;
        dxbcMoveSnapshot7 = dxbcRegister0_0_3;
        dxbcRegister2_5_3 = dxbcMoveSnapshot7;
        dxbcMoveSnapshot8 = dxbcRegister0_2_0;
        dxbcMoveSnapshot9 = dxbcRegister0_2_1;
        dxbcMoveSnapshot10 = dxbcRegister0_2_2;
        dxbcRegister2_5_0 = dxbcMoveSnapshot8;
        dxbcRegister2_5_1 = dxbcMoveSnapshot9;
        dxbcRegister2_5_2 = dxbcMoveSnapshot10;
        dxbcMoveSnapshot11 = dxbcRegister0_1_0;
        dxbcMoveSnapshot12 = dxbcRegister0_1_1;
        dxbcMoveSnapshot13 = dxbcRegister0_1_2;
        dxbcRegister2_6_0 = dxbcMoveSnapshot11;
        dxbcRegister2_6_1 = dxbcMoveSnapshot12;
        dxbcRegister2_6_2 = dxbcMoveSnapshot13;
        dxbcMoveSnapshot14 = 0.0f;
        dxbcRegister2_6_3 = dxbcMoveSnapshot14;
        dxbcMoveSnapshot15 = input.color0.x;
        dxbcMoveSnapshot16 = input.color0.y;
        dxbcMoveSnapshot17 = input.color0.z;
        dxbcMoveSnapshot18 = input.color0.w;
        dxbcRegister2_7_0 = dxbcMoveSnapshot15;
        dxbcRegister2_7_1 = dxbcMoveSnapshot16;
        dxbcRegister2_7_2 = dxbcMoveSnapshot17;
        dxbcRegister2_7_3 = dxbcMoveSnapshot18;
        dxbcMoveSnapshot19 = input.texcoord0.x;
        dxbcMoveSnapshot20 = input.texcoord0.y;
        dxbcRegister2_4_0 = dxbcMoveSnapshot19;
        dxbcRegister2_4_1 = dxbcMoveSnapshot20;
        output.sv_position0 = float4(dxbcRegister2_0_0, dxbcRegister2_0_1, dxbcRegister2_0_2, dxbcRegister2_0_3);
        output.texcoord1 = float3(dxbcRegister2_1_0, dxbcRegister2_1_1, dxbcRegister2_1_2);
        output.texcoord2 = float3(dxbcRegister2_2_0, dxbcRegister2_2_1, dxbcRegister2_2_2);
        output.texcoord3 = float3(dxbcRegister2_3_0, dxbcRegister2_3_1, dxbcRegister2_3_2);
        output.texcoord0 = float2(dxbcRegister2_4_0, dxbcRegister2_4_1);
        output.texcoord4 = float4(dxbcRegister2_5_0, dxbcRegister2_5_1, dxbcRegister2_5_2, dxbcRegister2_5_3);
        output.texcoord5 = float4(dxbcRegister2_6_0, dxbcRegister2_6_1, dxbcRegister2_6_2, dxbcRegister2_6_3);
        output.texcoord7 = float4(dxbcRegister2_7_0, dxbcRegister2_7_1, dxbcRegister2_7_2, dxbcRegister2_7_3);
    }
    return output;
}

PS_OUTPUT fxo_entry9(VS_OUTPUT input, bool input8 : SV_IsFrontFace, uniform bool AlphaTestEnable,
    uniform bool DitherTestEnable, uniform bool WriteGBufferVelocity)
{
    PS_OUTPUT output;
    float2 product2 = input.texcoord0 * g_furParams2.x;
    float sum = sin(tex2D(furSmlSampler, product2).x * g_furParams.z * 6.283185 + g_time.x * 2.0) * 0.2 + 1.0;
    float4 normalMapSample = tex2D(normalSmlSampler, input.texcoord0);
    float4 furMapSample = tex2D(furSmlSampler, sum * ((normalMapSample.wy * 2.0 - 1.0) * g_furParams.w * 0.6666667)
        * 0.05 + product2);
    float sum1 = 0.6666667 - g_furParams2.w;
    float factor = saturate((furMapSample.y - sum1) / (saturate(g_furParams2.w + 0.6666667) - sum1));
    float2 value19 = applyOverlay ? float2(134.0, 198.0) : float2(6.0, 70.0);
    float value20 = g_enableTerrainBlending ? value19.y : value19.x;
    float2 sum2 = furMapSample.xz * 2.0 - 1.0;
    float sum3 = 1.0 - normalMapSample.x;
    float3 sum4 = sum2.x * input.texcoord2 + sum2.y * input.texcoord3;
    float3 product3 = lerp(g_rootColor.xyz, g_tipColor.xyz, 0.6666667) * tex2D(albedoSmlSampler, input.texcoord0).xyz;
    output.sv_target0 = float4(lerp(tex2D(metallicGlossSmlSampler, input.texcoord0).xy, g_furParams2.zy,
        furMapSample.y), normalMapSample.z, (0.0 < input.texcoord5.w ? value20 + 32.0 : value20) * 0.003921569);
    output.sv_target1 = float4(normalize(sqrt(1.0 - min(dot(sum2, sum2), 1.0)) * input.texcoord1 + sum4) * 0.5 + 0.5,
        sum3);
    output.sv_target2 = float4(product3 * 2.0, 0.011764707);
    if (WriteGBufferVelocity)
    {
        output.sv_target3.xy = input.sv_position0.xy * g_TAAParams.zw - input.texcoord5.xy / input.texcoord5.z;
    }
    else
    {
        output.sv_target3.xy = 0.0;
    }
    output.sv_target3.zw = 0.0;
    output.sv_target4 = 0.0;
    if (DitherTestEnable)
    {
        float2 product = input.sv_position0.xy * 8.0;
        float4 value = product.yyxx >= -product.yyxx ? float4(8.0, 0.125, 8.0, 0.125)
            : float4(-8.0, -0.125, -8.0, -0.125);
        uint2 value1 = uint2(frac(value.yw * input.sv_position0.yx) * value.xz);
        uint value2 = value1.x + (value1.y << 3u);
        float value3 = value2 == 62u ? 0.83076924 : 0.33846155;
        bool condition = value2 == 61u;
        float value4 = value2 == 58u ? 0.86153847 : value2 == 59u ? 0.36923078 : value2 == 60u ? 0.95384616 : condition
            ? 0.46153846 : value3;
        bool condition1 = value2 == 57u;
        float value5 = value2 == 54u ? 0.092307694 : value2 == 55u ? 0.5846154 : value2 == 56u ? 0.9846154 : condition1
            ? 0.4923077 : value4;
        bool condition2 = value2 == 53u;
        float value6 = value2 == 50u ? 0.12307692 : value2 == 51u ? 0.61538464 : value2 == 52u ? 0.21538462
            : condition2 ? 0.7076923 : value5;
        bool condition3 = value2 == 49u;
        float value7 = value2 == 46u ? 0.8923077 : value2 == 47u ? 0.4 : value2 == 48u ? 0.24615385 : condition3
            ? 0.73846155 : value6;
        bool condition4 = value2 == 45u;
        float value8 = value2 == 42u ? 0.9230769 : value2 == 43u ? 0.43076923 : value2 == 44u ? 0.7692308 : condition4
            ? 0.2769231 : value7;
        bool condition5 = value2 == 41u;
        float value9 = value2 == 38u ? 0.15384616 : value2 == 39u ? 0.64615387 : value2 == 40u ? 0.8 : condition5
            ? 0.30769232 : value8;
        bool condition6 = value2 == 37u;
        float value10 = value2 == 34u ? 0.18461539 : value2 == 35u ? 0.6769231 : value2 == 36u ? 0.03076923
            : condition6 ? 0.52307695 : value9;
        bool condition7 = value2 == 33u;
        float value11 = value2 == 30u ? 0.84615386 : value2 == 31u ? 0.35384616 : value2 == 32u ? 0.06153846
            : condition7 ? 0.5538462 : value10;
        bool condition8 = value2 == 29u;
        float value12 = value2 == 26u ? 0.8153846 : value2 == 27u ? 0.32307693 : value2 == 28u ? 0.9692308 : condition8
            ? 0.47692308 : value11;
        bool condition9 = value2 == 25u;
        float value13 = value2 == 22u ? 0.10769231 : value2 == 23u ? 0.6 : value2 == 24u ? 0.93846154 : condition9
            ? 0.44615385 : value12;
        bool condition10 = value2 == 21u;
        float value14 = value2 == 18u ? 0.07692308 : value2 == 19u ? 0.5692308 : value2 == 20u ? 0.23076923
            : condition10 ? 0.72307694 : value13;
        bool condition11 = value2 == 17u;
        float value15 = value2 == 14u ? 0.9076923 : value2 == 15u ? 0.41538462 : value2 == 16u ? 0.2 : condition11
            ? 0.6923077 : value14;
        bool condition12 = value2 == 13u;
        float value16 = value2 == 10u ? 0.8769231 : value2 == 11u ? 0.3846154 : value2 == 12u ? 0.7846154 : condition12
            ? 0.2923077 : value15;
        bool condition13 = value2 == 9u;
        float value17 = value2 == 6u ? 0.16923077 : value2 == 7u ? 0.6615385 : value2 == 8u ? 0.75384617 : condition13
            ? 0.26153848 : value16;
        bool condition14 = value2 == 5u;
        float value18 = value2 == 2u ? 0.13846155 : value2 == 3u ? 0.63076925 : value2 == 4u ? 0.046153847
            : condition14 ? 0.53846157 : value17;
        if (g_ditherCoeff * 0.01 - (value2 == 0u ? 0.015384615 : value2 == 1u ? 0.50769234 : value18) - 0.0001 < 0.0)
        {
            discard;
        }
    }
    if (WriteGBufferVelocity)
    {
        float product1 = (input.sv_position0.y * 2.0 + input.sv_position0.x + g_TAAParams2.x - 1.5) * 0.2;
        if ((frac(product1) * 5.0 + frac(dot(float2(2.4084506, 3.2535212), input.sv_position0.xy))) * 0.16666667
            + factor - 1.0 < 0.0)
        {
            discard;
        }
    }
    else if (factor - 0.5 < 0.0)
    {
        discard;
    }
    return output;
}

VS_OUTPUT fxo_entry10(VS_INPUT input, uniform bool UseFurAmplitudeTexture)
{
    VS_OUTPUT output;
    if (UseFurAmplitudeTexture == true) {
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
        uint4 r4 = 0u;

        v0.xyzw = input.position0;
        v1.x = asfloat(input.normal0);
        v2.x = asfloat(input.binormal0);
        v3.x = asfloat(input.tangent0);
        v4.xy = input.texcoord0;
        v5.xyzw = input.color0;

        uint4 fxo_tmp_ssa_s1 = (asuint(v1.xxxx) >> ((8u).xxxx & 31u));
        uint4 fxo_tmp_ssa_s2 = (asuint(v1.xxxx) >> ((16u).xxxx & 31u));
        uint fxo_tmp_expr_s3 = fxo_tmp_ssa_s1.y;
        uint4 fxo_tmp_expr_s4 = uint4(fxo_tmp_expr_s3, fxo_tmp_ssa_s2.z, fxo_tmp_expr_s3, fxo_tmp_expr_s3);
        uint4 fxo_tmp_expr_s5 = (fxo_tmp_expr_s4 & uint4(255u, 255u, 0u, 0u));
        uint4 fxo_tmp_ssa_s6 = asuint((float4(uint4(fxo_tmp_expr_s5.x, fxo_tmp_expr_s5.x, fxo_tmp_expr_s5.y, fxo_tmp_expr_s5.x))));
        uint4 fxo_tmp_expr_s7 = (asuint(v1.xxxx) & (255u).xxxx);
        uint4 fxo_tmp_ssa_s8 = asuint((float4(uint4(fxo_tmp_expr_s7.w, fxo_tmp_expr_s7.w, fxo_tmp_expr_s7.w, fxo_tmp_expr_s7.w))));
        precise float4 fxo_tmp_precise_s9 = mad(asfloat(uint4(fxo_tmp_ssa_s8.x, fxo_tmp_ssa_s6.y, fxo_tmp_ssa_s6.z, fxo_tmp_ssa_s8.x)), float4(0.007874016f, 0.007874016f, 0.007874016f, 0.0f), float4(-1.0f, -1.0f, -1.0f, 0.0f));
        uint4 fxo_tmp_ssa_s10 = asuint((fxo_tmp_precise_s9));
        precise float4 fxo_tmp_precise_s11 = (asfloat(uint4(asuint(fxo_tmp_ssa_s10).x, asuint(fxo_tmp_ssa_s10).y, asuint(fxo_tmp_ssa_s10).z, asuint(fxo_tmp_ssa_s10).x)) * float4(g_furParams.x, g_furParams.y, g_furParams.z, g_furParams.w).xxxx);
        uint4 fxo_tmp_ssa_s12 = asuint((fxo_tmp_precise_s11));
        precise float4 fxo_tmp_precise_s13 = (asfloat(uint4(asuint(fxo_tmp_ssa_s12).x, asuint(fxo_tmp_ssa_s12).y, asuint(fxo_tmp_ssa_s12).z, asuint(fxo_tmp_ssa_s12).x)) * float4(0.008f, 0.008f, 0.008f, 0.0f));
        uint4 fxo_tmp_ssa_s14 = asuint((fxo_tmp_precise_s13));
        uint fxo_width_137, fxo_height_137, fxo_depth_137, fxo_elements_137, fxo_levels_137, fxo_samples_137;
        furDisplacementAmplitude.GetDimensions(asint(((0.0f).xxxx).x), fxo_width_137, fxo_height_137, fxo_levels_137);
        fxo_depth_137 = 0u;
        uint4 fxo_ssa_137_0 = ((uint4)(uint4(fxo_width_137, fxo_height_137, fxo_depth_137, fxo_levels_137).xyzw));
        uint4 fxo_ssa_144_0 = asuint((float4(fxo_ssa_137_0.xyxx)));
        precise float4 fxo_precise_149 = (asfloat(uint4(fxo_ssa_144_0.x, fxo_ssa_144_0.y, fxo_ssa_144_0.x, fxo_ssa_144_0.x)) * v4.xyxx);
        uint4 fxo_ssa_149_0 = asuint((fxo_precise_149));
        uint4 fxo_ssa_156_0 = asuint((asfloat(int4(asfloat(uint4(asuint(fxo_ssa_149_0).x, asuint(fxo_ssa_149_0).y, asuint(fxo_ssa_149_0).x, asuint(fxo_ssa_149_0).x))))));
        uint4 fxo_tmp_ssa_s15 = asuint((float4(0.0f, 0.0f, 0.0f, 0.0f)));
        uint4 fxo_ssa_169_0 = asuint((furDisplacementAmplitude.Load(asint(uint4(fxo_ssa_156_0.x, fxo_ssa_156_0.y, fxo_tmp_ssa_s15.z, fxo_tmp_ssa_s15.w)).xyz).xyzw));
        precise float4 fxo_precise_176 = mad(asfloat(uint4(asuint(fxo_tmp_ssa_s14).x, asuint(fxo_tmp_ssa_s14).y, asuint(fxo_tmp_ssa_s14).z, asuint(fxo_tmp_ssa_s14).x)), asfloat(fxo_ssa_169_0.xyzx), v0.xyzx);
        uint4 fxo_ssa_176_0 = asuint((fxo_precise_176));
        uint fxo_expr_4 = asuint(fxo_ssa_176_0).y;
        precise float4 fxo_precise_185 = (asfloat(uint4(fxo_expr_4, fxo_expr_4, fxo_expr_4, fxo_expr_4)) * float4(g_world[1][0], g_world[1][1], g_world[1][2], g_world[1][3]).xyzx);
        uint4 fxo_ssa_185_0 = asuint((fxo_precise_185));
        uint fxo_expr_5 = asuint(fxo_ssa_176_0).x;
        precise float4 fxo_precise_193 = mad(asfloat(uint4(fxo_expr_5, fxo_expr_5, fxo_expr_5, fxo_expr_5)), float4(g_world[0][0], g_world[0][1], g_world[0][2], g_world[0][3]).xyzx, asfloat(uint4(asuint(fxo_ssa_185_0).x, asuint(fxo_ssa_185_0).y, asuint(fxo_ssa_185_0).z, asuint(fxo_ssa_185_0).x)));
        uint4 fxo_ssa_193_0 = asuint((fxo_precise_193));
        uint fxo_expr_6 = asuint(fxo_ssa_176_0).z;
        precise float4 fxo_precise_203 = mad(asfloat(uint4(fxo_expr_6, fxo_expr_6, fxo_expr_6, fxo_expr_6)), float4(g_world[2][0], g_world[2][1], g_world[2][2], g_world[2][3]).xyzx, asfloat(uint4(asuint(fxo_ssa_193_0).x, asuint(fxo_ssa_193_0).y, asuint(fxo_ssa_193_0).z, asuint(fxo_ssa_193_0).x)));
        uint4 fxo_ssa_203_0 = asuint((fxo_precise_203));
        precise float4 fxo_precise_213 = (asfloat(uint4(asuint(fxo_ssa_203_0).x, asuint(fxo_ssa_203_0).y, asuint(fxo_ssa_203_0).z, asuint(fxo_ssa_203_0).x)) + float4(g_world[3][0], g_world[3][1], g_world[3][2], g_world[3][3]).xyzx);
        uint4 fxo_ssa_213_0 = asuint((fxo_precise_213));
        uint fxo_tmp_expr_s16 = asuint(fxo_tmp_ssa_s10).y;
        precise float4 fxo_tmp_precise_s17 = (asfloat(uint4(fxo_tmp_expr_s16, fxo_tmp_expr_s16, fxo_tmp_expr_s16, fxo_tmp_expr_s16)) * float4(g_world[1][0], g_world[1][1], g_world[1][2], g_world[1][3]).xyzx);
        uint4 fxo_tmp_ssa_s18 = asuint((fxo_tmp_precise_s17));
        uint fxo_tmp_expr_s19 = asuint(fxo_tmp_ssa_s10).x;
        precise float4 fxo_tmp_precise_s20 = mad(asfloat(uint4(fxo_tmp_expr_s19, fxo_tmp_expr_s19, fxo_tmp_expr_s19, fxo_tmp_expr_s19)), float4(g_world[0][0], g_world[0][1], g_world[0][2], g_world[0][3]).xyxz, asfloat(uint4(asuint(fxo_tmp_ssa_s18).x, asuint(fxo_tmp_ssa_s18).y, asuint(fxo_tmp_ssa_s18).x, asuint(fxo_tmp_ssa_s18).z)));
        uint4 fxo_tmp_ssa_s21 = asuint((fxo_tmp_precise_s20));
        uint fxo_tmp_expr_s22 = asuint(fxo_tmp_ssa_s10).z;
        precise float4 fxo_tmp_precise_s23 = mad(asfloat(uint4(fxo_tmp_expr_s22, fxo_tmp_expr_s22, fxo_tmp_expr_s22, fxo_tmp_expr_s22)), float4(g_world[2][0], g_world[2][1], g_world[2][2], g_world[2][3]).xyzx, asfloat(uint4(asuint(fxo_tmp_ssa_s21).x, asuint(fxo_tmp_ssa_s21).y, asuint(fxo_tmp_ssa_s21).w, asuint(fxo_tmp_ssa_s21).x)));
        uint4 fxo_tmp_ssa_s24 = asuint((fxo_tmp_precise_s23));
        uint4 fxo_tmp_expr_s25 = asuint(fxo_tmp_ssa_s24);
        uint4 fxo_tmp_expr_s26 = uint4(fxo_tmp_expr_s25.x, fxo_tmp_expr_s25.y, fxo_tmp_expr_s25.z, fxo_tmp_expr_s25.x);
        float4 fxo_tmp_expr_s27 = asfloat(fxo_tmp_expr_s26);
        float4 fxo_tmp_expr_s28 = dot(fxo_tmp_expr_s27.xyz, fxo_tmp_expr_s27.xyz).xxxx;
        uint4 fxo_tmp_ssa_s29 = asuint((rsqrt(asfloat(uint4(asuint(fxo_tmp_expr_s28).w, asuint(fxo_tmp_expr_s28).w, asuint(fxo_tmp_expr_s28).w, asuint(fxo_tmp_expr_s28).w)))));
        precise float4 fxo_tmp_precise_s30 = (asfloat(uint4(fxo_tmp_ssa_s29.w, fxo_tmp_ssa_s29.w, fxo_tmp_ssa_s29.w, fxo_tmp_ssa_s29.w)) * asfloat(uint4(asuint(fxo_tmp_ssa_s24).x, asuint(fxo_tmp_ssa_s24).y, asuint(fxo_tmp_ssa_s24).z, asuint(fxo_tmp_ssa_s24).x)));
        o1.xyz = (fxo_tmp_precise_s30).xyz;
        precise float4 fxo_precise_268 = (asfloat(uint4(asuint(fxo_ssa_213_0).y, asuint(fxo_ssa_213_0).y, asuint(fxo_ssa_213_0).y, asuint(fxo_ssa_213_0).y)) * float4(g_jitteredViewProjMat[1][0], g_jitteredViewProjMat[1][1], g_jitteredViewProjMat[1][2], g_jitteredViewProjMat[1][3]));
        precise float4 fxo_precise_276 = mad(asfloat(uint4(asuint(fxo_ssa_213_0).x, asuint(fxo_ssa_213_0).x, asuint(fxo_ssa_213_0).x, asuint(fxo_ssa_213_0).x)), float4(g_jitteredViewProjMat[0][0], g_jitteredViewProjMat[0][1], g_jitteredViewProjMat[0][2], g_jitteredViewProjMat[0][3]), fxo_precise_268);
        precise float4 fxo_precise_286 = mad(asfloat(uint4(asuint(fxo_ssa_213_0).z, asuint(fxo_ssa_213_0).z, asuint(fxo_ssa_213_0).z, asuint(fxo_ssa_213_0).z)), float4(g_jitteredViewProjMat[2][0], g_jitteredViewProjMat[2][1], g_jitteredViewProjMat[2][2], g_jitteredViewProjMat[2][3]), fxo_precise_276);
        precise float4 fxo_precise_296 = (fxo_precise_286 + float4(g_jitteredViewProjMat[3][0], g_jitteredViewProjMat[3][1], g_jitteredViewProjMat[3][2], g_jitteredViewProjMat[3][3]));
        uint4 fxo_tmp_ssa_s31 = (asuint(v3.xxxx) >> ((8u).xxxx & 31u));
        uint4 fxo_tmp_ssa_s32 = (asuint(v3.xxxx) >> ((16u).xxxx & 31u));
        uint fxo_tmp_expr_s33 = fxo_tmp_ssa_s31.y;
        uint4 fxo_tmp_expr_s34 = uint4(fxo_tmp_expr_s33, fxo_tmp_ssa_s32.z, fxo_tmp_expr_s33, fxo_tmp_expr_s33);
        uint4 fxo_tmp_expr_s35 = (fxo_tmp_expr_s34 & uint4(255u, 255u, 0u, 0u));
        uint4 fxo_tmp_ssa_s36 = asuint((float4(uint4(fxo_tmp_expr_s35.x, fxo_tmp_expr_s35.x, fxo_tmp_expr_s35.y, fxo_tmp_expr_s35.x))));
        uint4 fxo_tmp_expr_s37 = (asuint(v3.xxxx) & (255u).xxxx);
        uint4 fxo_tmp_ssa_s38 = asuint((float4(uint4(fxo_tmp_expr_s37.w, fxo_tmp_expr_s37.w, fxo_tmp_expr_s37.w, fxo_tmp_expr_s37.w))));
        precise float4 fxo_tmp_precise_s39 = mad(asfloat(uint4(fxo_tmp_ssa_s38.x, fxo_tmp_ssa_s36.y, fxo_tmp_ssa_s36.z, fxo_tmp_ssa_s38.x)), float4(0.007874016f, 0.007874016f, 0.007874016f, 0.0f), float4(-1.0f, -1.0f, -1.0f, 0.0f));
        uint4 fxo_tmp_ssa_s40 = asuint((fxo_tmp_precise_s39));
        precise float4 fxo_tmp_precise_s41 = (asfloat(uint4(asuint(fxo_tmp_ssa_s40).y, asuint(fxo_tmp_ssa_s40).y, asuint(fxo_tmp_ssa_s40).y, asuint(fxo_tmp_ssa_s40).y)) * float4(g_world[1][0], g_world[1][1], g_world[1][2], g_world[1][3]).xyzx);
        uint4 fxo_tmp_ssa_s42 = asuint((fxo_tmp_precise_s41));
        precise float4 fxo_tmp_precise_s43 = mad(asfloat(uint4(asuint(fxo_tmp_ssa_s40).x, asuint(fxo_tmp_ssa_s40).x, asuint(fxo_tmp_ssa_s40).x, asuint(fxo_tmp_ssa_s40).x)), float4(g_world[0][0], g_world[0][1], g_world[0][2], g_world[0][3]).xyxz, asfloat(uint4(asuint(fxo_tmp_ssa_s42).x, asuint(fxo_tmp_ssa_s42).y, asuint(fxo_tmp_ssa_s42).x, asuint(fxo_tmp_ssa_s42).z)));
        uint4 fxo_tmp_ssa_s44 = asuint((fxo_tmp_precise_s43));
        precise float4 fxo_tmp_precise_s45 = mad(asfloat(uint4(asuint(fxo_tmp_ssa_s40).z, asuint(fxo_tmp_ssa_s40).z, asuint(fxo_tmp_ssa_s40).z, asuint(fxo_tmp_ssa_s40).z)), float4(g_world[2][0], g_world[2][1], g_world[2][2], g_world[2][3]).xyzx, asfloat(uint4(asuint(fxo_tmp_ssa_s44).x, asuint(fxo_tmp_ssa_s44).y, asuint(fxo_tmp_ssa_s44).w, asuint(fxo_tmp_ssa_s44).x)));
        uint4 fxo_tmp_ssa_s46 = asuint((fxo_tmp_precise_s45));
        uint4 fxo_tmp_expr_s47 = asuint(fxo_tmp_ssa_s46);
        uint4 fxo_tmp_expr_s48 = uint4(fxo_tmp_expr_s47.x, fxo_tmp_expr_s47.y, fxo_tmp_expr_s47.z, fxo_tmp_expr_s47.x);
        float4 fxo_tmp_expr_s49 = asfloat(fxo_tmp_expr_s48);
        float4 fxo_tmp_expr_s50 = dot(fxo_tmp_expr_s49.xyz, fxo_tmp_expr_s49.xyz).xxxx;
        uint4 fxo_tmp_ssa_s51 = asuint((rsqrt(asfloat(uint4(asuint(fxo_tmp_expr_s50).w, asuint(fxo_tmp_expr_s50).w, asuint(fxo_tmp_expr_s50).w, asuint(fxo_tmp_expr_s50).w)))));
        precise float4 fxo_tmp_precise_s52 = (asfloat(uint4(fxo_tmp_ssa_s51.w, fxo_tmp_ssa_s51.w, fxo_tmp_ssa_s51.w, fxo_tmp_ssa_s51.w)) * asfloat(uint4(asuint(fxo_tmp_ssa_s46).x, asuint(fxo_tmp_ssa_s46).y, asuint(fxo_tmp_ssa_s46).z, asuint(fxo_tmp_ssa_s46).x)));
        o2.xyz = (fxo_tmp_precise_s52).xyz;
        uint4 fxo_tmp_ssa_s53 = (asuint(v2.xxxx) >> ((8u).xxxx & 31u));
        uint4 fxo_tmp_ssa_s54 = (asuint(v2.xxxx) >> ((16u).xxxx & 31u));
        uint fxo_tmp_expr_s55 = fxo_tmp_ssa_s53.y;
        uint4 fxo_tmp_expr_s56 = uint4(fxo_tmp_expr_s55, fxo_tmp_ssa_s54.z, fxo_tmp_expr_s55, fxo_tmp_expr_s55);
        uint4 fxo_tmp_expr_s57 = (fxo_tmp_expr_s56 & uint4(255u, 255u, 0u, 0u));
        uint4 fxo_tmp_ssa_s58 = asuint((float4(uint4(fxo_tmp_expr_s57.x, fxo_tmp_expr_s57.x, fxo_tmp_expr_s57.y, fxo_tmp_expr_s57.x))));
        uint4 fxo_tmp_expr_s59 = (asuint(v2.xxxx) & (255u).xxxx);
        uint4 fxo_tmp_ssa_s60 = asuint((float4(uint4(fxo_tmp_expr_s59.w, fxo_tmp_expr_s59.w, fxo_tmp_expr_s59.w, fxo_tmp_expr_s59.w))));
        precise float4 fxo_tmp_precise_s61 = mad(asfloat(uint4(fxo_tmp_ssa_s60.x, fxo_tmp_ssa_s58.y, fxo_tmp_ssa_s58.z, fxo_tmp_ssa_s60.x)), float4(0.007874016f, 0.007874016f, 0.007874016f, 0.0f), float4(-1.0f, -1.0f, -1.0f, 0.0f));
        uint4 fxo_tmp_ssa_s62 = asuint((fxo_tmp_precise_s61));
        precise float4 fxo_tmp_precise_s63 = (asfloat(uint4(asuint(fxo_tmp_ssa_s62).y, asuint(fxo_tmp_ssa_s62).y, asuint(fxo_tmp_ssa_s62).y, asuint(fxo_tmp_ssa_s62).y)) * float4(g_world[1][0], g_world[1][1], g_world[1][2], g_world[1][3]).xyzx);
        uint4 fxo_tmp_ssa_s64 = asuint((fxo_tmp_precise_s63));
        precise float4 fxo_tmp_precise_s65 = mad(asfloat(uint4(asuint(fxo_tmp_ssa_s62).x, asuint(fxo_tmp_ssa_s62).x, asuint(fxo_tmp_ssa_s62).x, asuint(fxo_tmp_ssa_s62).x)), float4(g_world[0][0], g_world[0][1], g_world[0][2], g_world[0][3]).xyxz, asfloat(uint4(asuint(fxo_tmp_ssa_s64).x, asuint(fxo_tmp_ssa_s64).y, asuint(fxo_tmp_ssa_s64).x, asuint(fxo_tmp_ssa_s64).z)));
        uint4 fxo_tmp_ssa_s66 = asuint((fxo_tmp_precise_s65));
        precise float4 fxo_tmp_precise_s67 = mad(asfloat(uint4(asuint(fxo_tmp_ssa_s62).z, asuint(fxo_tmp_ssa_s62).z, asuint(fxo_tmp_ssa_s62).z, asuint(fxo_tmp_ssa_s62).z)), float4(g_world[2][0], g_world[2][1], g_world[2][2], g_world[2][3]).xyzx, asfloat(uint4(asuint(fxo_tmp_ssa_s66).x, asuint(fxo_tmp_ssa_s66).y, asuint(fxo_tmp_ssa_s66).w, asuint(fxo_tmp_ssa_s66).x)));
        uint4 fxo_tmp_ssa_s68 = asuint((fxo_tmp_precise_s67));
        uint4 fxo_tmp_expr_s69 = asuint(fxo_tmp_ssa_s68);
        uint4 fxo_tmp_expr_s70 = uint4(fxo_tmp_expr_s69.x, fxo_tmp_expr_s69.y, fxo_tmp_expr_s69.z, fxo_tmp_expr_s69.x);
        float4 fxo_tmp_expr_s71 = asfloat(fxo_tmp_expr_s70);
        float4 fxo_tmp_expr_s72 = dot(fxo_tmp_expr_s71.xyz, fxo_tmp_expr_s71.xyz).xxxx;
        uint4 fxo_tmp_ssa_s73 = asuint((rsqrt(asfloat(uint4(asuint(fxo_tmp_expr_s72).w, asuint(fxo_tmp_expr_s72).w, asuint(fxo_tmp_expr_s72).w, asuint(fxo_tmp_expr_s72).w)))));
        precise float4 fxo_tmp_precise_s74 = (asfloat(uint4(fxo_tmp_ssa_s73.w, fxo_tmp_ssa_s73.w, fxo_tmp_ssa_s73.w, fxo_tmp_ssa_s73.w)) * asfloat(uint4(asuint(fxo_tmp_ssa_s68).x, asuint(fxo_tmp_ssa_s68).y, asuint(fxo_tmp_ssa_s68).z, asuint(fxo_tmp_ssa_s68).x)));
        o3.xyz = (fxo_tmp_precise_s74).xyz;
        r0.xyzw = asuint(fxo_precise_296).xyzw;
        r1.xyz = asuint(fxo_ssa_176_0).xyz;
        r1.w = fxo_tmp_ssa_s73.w;
        r2.xyz = asuint(fxo_ssa_213_0).xyz;
        r2.w = fxo_ssa_169_0.w;
        r3.xyz = asuint(fxo_tmp_ssa_s68).xyz;
        r3.w = asuint(fxo_tmp_ssa_s66).w;
        r4.xyz = asuint(fxo_tmp_ssa_s64).xyz;
        if (asuint((asuint(float4(g_sunVisibility, asfloat(g_lightingQuality), asfloat((g_writeGBufferVelocityBranch) ? 0xffffffffu : 0u), asfloat((g_decalsBufferEnable) ? 0xffffffffu : 0u)).zzzz)).x) != 0u) {
            precise float4 fxo_tmp_precise_s75 = (asfloat(r1.yyyy) * float4(g_prevWorld[1][0], g_prevWorld[1][1], g_prevWorld[1][2], g_prevWorld[1][3]).xyzx);
            uint4 fxo_tmp_ssa_s76 = asuint((fxo_tmp_precise_s75));
            r3.xyz = fxo_tmp_ssa_s76.xyz;
            precise float4 fxo_tmp_precise_s77 = mad(asfloat(r1.xxxx), float4(g_prevWorld[0][0], g_prevWorld[0][1], g_prevWorld[0][2], g_prevWorld[0][3]).xyxz, asfloat(r3.xyxz));
            uint4 fxo_tmp_ssa_s78 = asuint((fxo_tmp_precise_s77));
            r1.xyw = fxo_tmp_ssa_s78.xyw;
            precise float4 fxo_tmp_precise_s79 = mad(asfloat(r1.zzzz), float4(g_prevWorld[2][0], g_prevWorld[2][1], g_prevWorld[2][2], g_prevWorld[2][3]).xyzx, asfloat(r1.xywx));
            uint4 fxo_tmp_ssa_s80 = asuint((fxo_tmp_precise_s79));
            r1.xyz = fxo_tmp_ssa_s80.xyz;
            precise float4 fxo_tmp_precise_s81 = (asfloat(r1.xyzx) + float4(g_prevWorld[3][0], g_prevWorld[3][1], g_prevWorld[3][2], g_prevWorld[3][3]).xyzx);
            uint4 fxo_tmp_ssa_s82 = asuint((fxo_tmp_precise_s81));
            r1.xyz = fxo_tmp_ssa_s82.xyz;
            precise float4 fxo_tmp_precise_s83 = (asfloat(r1.yyyy) * float4(g_reprojectionMat[1][0], g_reprojectionMat[1][1], g_reprojectionMat[1][2], g_reprojectionMat[1][3]).xywx);
            uint4 fxo_tmp_ssa_s84 = asuint((fxo_tmp_precise_s83));
            r3.xyz = fxo_tmp_ssa_s84.xyz;
            precise float4 fxo_tmp_precise_s85 = mad(asfloat(r1.xxxx), float4(g_reprojectionMat[0][0], g_reprojectionMat[0][1], g_reprojectionMat[0][2], g_reprojectionMat[0][3]).xyxw, asfloat(r3.xyxz));
            uint4 fxo_tmp_ssa_s86 = asuint((fxo_tmp_precise_s85));
            r1.xyw = fxo_tmp_ssa_s86.xyw;
            precise float4 fxo_tmp_precise_s87 = mad(asfloat(r1.zzzz), float4(g_reprojectionMat[2][0], g_reprojectionMat[2][1], g_reprojectionMat[2][2], g_reprojectionMat[2][3]).xywx, asfloat(r1.xywx));
            uint4 fxo_tmp_ssa_s88 = asuint((fxo_tmp_precise_s87));
            r1.xyz = fxo_tmp_ssa_s88.xyz;
            precise float4 fxo_tmp_precise_s89 = (asfloat(r1.xyzx) + float4(g_reprojectionMat[3][0], g_reprojectionMat[3][1], g_reprojectionMat[3][2], g_reprojectionMat[3][3]).xywx);
            uint4 fxo_tmp_ssa_s90 = asuint((fxo_tmp_precise_s89));
            r1.xyz = fxo_tmp_ssa_s90.xyz;
        }
        else {
            r1.xyz = asuint((float4(0.0f, 0.0f, 0.0f, 0.0f))).xyz;
        }
        o0.xyzw = (asfloat(r0)).xyzw;
        o5.w = (asfloat(r0.wwww)).w;
        o5.xyz = (asfloat(r2.xyzx)).xyz;
        o6.xyz = (asfloat(r1.xyzx)).xyz;
        o6.w = ((0.0f).xxxx).w;
        o7.xyzw = (v5).xyzw;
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
    else {
        uint value0;
        uint value1;
        uint2 value2;
        float2 value3;
        uint value4;
        float value5;
        precise float3 preciseValue6;
        precise float3 preciseValue7;
        precise float3 preciseValue8;
        precise float3 preciseValue9;
        precise float3 preciseValue10;
        precise float3 preciseValue11;
        precise float3 preciseValue12;
        precise float3 preciseValue13;
        precise float3 preciseValue14;
        precise float3 preciseValue15;
        float value16;
        float value17;
        precise float3 preciseValue18;
        precise float4 preciseValue19;
        precise float4 preciseValue20;
        precise float4 preciseValue21;
        precise float4 preciseValue22;
        uint value23;
        uint value24;
        uint2 value25;
        float2 value26;
        uint value27;
        float value28;
        precise float3 preciseValue29;
        precise float3 preciseValue30;
        precise float3 preciseValue31;
        precise float3 preciseValue32;
        float value33;
        float value34;
        precise float3 preciseValue35;
        uint value36;
        uint value37;
        uint2 value38;
        float2 value39;
        uint value40;
        float value41;
        precise float3 preciseValue42;
        precise float3 preciseValue43;
        precise float3 preciseValue44;
        precise float3 preciseValue45;
        float value46;
        float value47;
        precise float3 preciseValue48;
        float dxbcRegister0_0_0;
        float dxbcRegister0_0_1;
        float dxbcRegister0_0_2;
        float dxbcRegister0_0_3;
        float dxbcRegister0_1_0;
        float dxbcRegister0_1_1;
        float dxbcRegister0_1_2;
        float dxbcRegister0_1_3;
        float dxbcRegister0_2_0;
        float dxbcRegister0_2_1;
        float dxbcRegister0_2_2;
        float dxbcRegister0_3_0;
        float dxbcRegister0_3_1;
        float dxbcRegister0_3_2;
        float dxbcRegister0_3_3;
        float dxbcRegister0_4_0;
        float dxbcRegister0_4_1;
        float dxbcRegister0_4_2;
        float dxbcRegister2_1_0;
        float dxbcRegister2_1_1;
        float dxbcRegister2_1_2;
        float dxbcRegister2_2_0;
        float dxbcRegister2_2_1;
        float dxbcRegister2_2_2;
        float dxbcRegister2_3_0;
        float dxbcRegister2_3_1;
        float dxbcRegister2_3_2;
        uint value49;
        precise float3 preciseValue50;
        precise float3 preciseValue51;
        precise float3 preciseValue52;
        precise float3 preciseValue53;
        precise float3 preciseValue54;
        precise float3 preciseValue55;
        precise float3 preciseValue56;
        precise float3 preciseValue57;
        float dxbcMoveSnapshot0;
        float dxbcMoveSnapshot1;
        float dxbcMoveSnapshot2;
        float dxbcMoveSnapshot3;
        float dxbcMoveSnapshot4;
        float dxbcMoveSnapshot5;
        float dxbcMoveSnapshot6;
        float dxbcRegister2_0_0;
        float dxbcRegister2_0_1;
        float dxbcRegister2_0_2;
        float dxbcRegister2_0_3;
        float dxbcMoveSnapshot7;
        float dxbcRegister2_5_3;
        float dxbcMoveSnapshot8;
        float dxbcMoveSnapshot9;
        float dxbcMoveSnapshot10;
        float dxbcRegister2_5_0;
        float dxbcRegister2_5_1;
        float dxbcRegister2_5_2;
        float dxbcMoveSnapshot11;
        float dxbcMoveSnapshot12;
        float dxbcMoveSnapshot13;
        float dxbcRegister2_6_0;
        float dxbcRegister2_6_1;
        float dxbcRegister2_6_2;
        float dxbcMoveSnapshot14;
        float dxbcRegister2_6_3;
        float dxbcMoveSnapshot15;
        float dxbcMoveSnapshot16;
        float dxbcMoveSnapshot17;
        float dxbcMoveSnapshot18;
        float dxbcRegister2_7_0;
        float dxbcRegister2_7_1;
        float dxbcRegister2_7_2;
        float dxbcRegister2_7_3;
        float dxbcMoveSnapshot19;
        float dxbcMoveSnapshot20;
        float dxbcRegister2_4_0;
        float dxbcRegister2_4_1;
        value0 = (input.normal0 >> uint(8u));
        value1 = (input.normal0 >> uint(16u));
        value2 = (uint2(value0, value1) & uint2(255u, 255u));
        value3 = float2(value2);
        value4 = (input.normal0 & uint(255u));
        value5 = float(value4);
        preciseValue6 = mad(float3(value5, value3), float3(0.007874016f, 0.007874016f, 0.007874016f), float3(-1.0f,
            -1.0f, -1.0f));
        preciseValue7 = (preciseValue6 * float3(g_furParams.x, g_furParams.x, g_furParams.x));
        preciseValue8 = mad(preciseValue7, float3(0.008f, 0.008f, 0.008f), input.position0.xyz);
        preciseValue9 = (preciseValue8.yyy * float3(g_world[1][0], g_world[1][1], g_world[1][2]));
        preciseValue10 = mad(preciseValue8.xxx, float3(g_world[0][0], g_world[0][1], g_world[0][2]), preciseValue9);
        preciseValue11 = mad(preciseValue8.zzz, float3(g_world[2][0], g_world[2][1], g_world[2][2]),
            preciseValue10);
        preciseValue12 = (preciseValue11 + float3(g_world[3][0], g_world[3][1], g_world[3][2]));
        preciseValue13 = (preciseValue6.yyy * float3(g_world[1][0], g_world[1][1], g_world[1][2]));
        preciseValue14 = mad(preciseValue6.xxx, float3(g_world[0][0], g_world[0][1], g_world[0][2]),
            preciseValue13);
        preciseValue15 = mad(preciseValue6.zzz, float3(g_world[2][0], g_world[2][1], g_world[2][2]),
            preciseValue14);
        value16 = dot(preciseValue15, preciseValue15);
        value17 = rsqrt(value16);
        preciseValue18 = (float3(rsqrt(value16), rsqrt(value16), rsqrt(value16)) * preciseValue15);
        preciseValue19 = (preciseValue12.yyyy * float4(g_jitteredViewProjMat[1][0], g_jitteredViewProjMat[1][1],
            g_jitteredViewProjMat[1][2], g_jitteredViewProjMat[1][3]));
        preciseValue20 = mad(preciseValue12.xxxx, float4(g_jitteredViewProjMat[0][0], g_jitteredViewProjMat[0][1],
            g_jitteredViewProjMat[0][2], g_jitteredViewProjMat[0][3]), preciseValue19);
        preciseValue21 = mad(preciseValue12.zzzz, float4(g_jitteredViewProjMat[2][0], g_jitteredViewProjMat[2][1],
            g_jitteredViewProjMat[2][2], g_jitteredViewProjMat[2][3]), preciseValue20);
        preciseValue22 = (preciseValue21 + float4(g_jitteredViewProjMat[3][0], g_jitteredViewProjMat[3][1],
            g_jitteredViewProjMat[3][2], g_jitteredViewProjMat[3][3]));
        value23 = (input.tangent0 >> uint(8u));
        value24 = (input.tangent0 >> uint(16u));
        value25 = (uint2(value23, value24) & uint2(255u, 255u));
        value26 = float2(value25);
        value27 = (input.tangent0 & uint(255u));
        value28 = float(value27);
        preciseValue29 = mad(float3(value28, value26), float3(0.007874016f, 0.007874016f, 0.007874016f),
            float3(-1.0f, -1.0f, -1.0f));
        preciseValue30 = (preciseValue29.yyy * float3(g_world[1][0], g_world[1][1], g_world[1][2]));
        preciseValue31 = mad(preciseValue29.xxx, float3(g_world[0][0], g_world[0][1], g_world[0][2]),
            preciseValue30);
        preciseValue32 = mad(preciseValue29.zzz, float3(g_world[2][0], g_world[2][1], g_world[2][2]),
            preciseValue31);
        value33 = dot(preciseValue32, preciseValue32);
        value34 = rsqrt(value33);
        preciseValue35 = (float3(rsqrt(value33), rsqrt(value33), rsqrt(value33)) * preciseValue32);
        value36 = (input.binormal0 >> uint(8u));
        value37 = (input.binormal0 >> uint(16u));
        value38 = (uint2(value36, value37) & uint2(255u, 255u));
        value39 = float2(value38);
        value40 = (input.binormal0 & uint(255u));
        value41 = float(value40);
        preciseValue42 = mad(float3(value41, value39), float3(0.007874016f, 0.007874016f, 0.007874016f),
            float3(-1.0f, -1.0f, -1.0f));
        preciseValue43 = (preciseValue42.yyy * float3(g_world[1][0], g_world[1][1], g_world[1][2]));
        preciseValue44 = mad(preciseValue42.xxx, float3(g_world[0][0], g_world[0][1], g_world[0][2]),
            preciseValue43);
        preciseValue45 = mad(preciseValue42.zzz, float3(g_world[2][0], g_world[2][1], g_world[2][2]),
            preciseValue44);
        value46 = dot(preciseValue45, preciseValue45);
        value47 = rsqrt(value46);
        preciseValue48 = (float3(rsqrt(value46), rsqrt(value46), rsqrt(value46)) * preciseValue45);
        dxbcRegister0_0_0 = preciseValue22.x;
        dxbcRegister0_0_1 = preciseValue22.y;
        dxbcRegister0_0_2 = preciseValue22.z;
        dxbcRegister0_0_3 = preciseValue22.w;
        dxbcRegister0_1_0 = preciseValue8.x;
        dxbcRegister0_1_1 = preciseValue8.y;
        dxbcRegister0_1_2 = preciseValue8.z;
        dxbcRegister0_1_3 = value47.x;
        dxbcRegister0_2_0 = preciseValue12.x;
        dxbcRegister0_2_1 = preciseValue12.y;
        dxbcRegister0_2_2 = preciseValue12.z;
        dxbcRegister0_3_0 = preciseValue45.x;
        dxbcRegister0_3_1 = preciseValue45.y;
        dxbcRegister0_3_2 = preciseValue45.z;
        dxbcRegister0_3_3 = preciseValue44.z;
        dxbcRegister0_4_0 = preciseValue43.x;
        dxbcRegister0_4_1 = preciseValue43.y;
        dxbcRegister0_4_2 = preciseValue43.z;
        dxbcRegister2_1_0 = preciseValue18.x;
        dxbcRegister2_1_1 = preciseValue18.y;
        dxbcRegister2_1_2 = preciseValue18.z;
        dxbcRegister2_2_0 = preciseValue35.x;
        dxbcRegister2_2_1 = preciseValue35.y;
        dxbcRegister2_2_2 = preciseValue35.z;
        dxbcRegister2_3_0 = preciseValue48.x;
        dxbcRegister2_3_1 = preciseValue48.y;
        dxbcRegister2_3_2 = preciseValue48.z;
        value49 = asuint((g_writeGBufferVelocityBranch) ? 0xffffffffu : 0u);
        if ((value49.x != 0)) {
            preciseValue50 = (float3(dxbcRegister0_1_1, dxbcRegister0_1_1, dxbcRegister0_1_1) * 
                float3(g_prevWorld[1][0], g_prevWorld[1][1], g_prevWorld[1][2]));
            dxbcRegister0_3_0 = preciseValue50.x;
            dxbcRegister0_3_1 = preciseValue50.y;
            dxbcRegister0_3_2 = preciseValue50.z;
            preciseValue51 = mad(float3(dxbcRegister0_1_0, dxbcRegister0_1_0, dxbcRegister0_1_0),
                float3(g_prevWorld[0][0], g_prevWorld[0][1], g_prevWorld[0][2]), float3(dxbcRegister0_3_0,
                dxbcRegister0_3_1, dxbcRegister0_3_2));
            dxbcRegister0_1_0 = preciseValue51.x;
            dxbcRegister0_1_1 = preciseValue51.y;
            dxbcRegister0_1_3 = preciseValue51.z;
            preciseValue52 = mad(float3(dxbcRegister0_1_2, dxbcRegister0_1_2, dxbcRegister0_1_2),
                float3(g_prevWorld[2][0], g_prevWorld[2][1], g_prevWorld[2][2]), float3(dxbcRegister0_1_0,
                dxbcRegister0_1_1, dxbcRegister0_1_3));
            dxbcRegister0_1_0 = preciseValue52.x;
            dxbcRegister0_1_1 = preciseValue52.y;
            dxbcRegister0_1_2 = preciseValue52.z;
            preciseValue53 = (float3(dxbcRegister0_1_0, dxbcRegister0_1_1, dxbcRegister0_1_2) + 
                float3(g_prevWorld[3][0], g_prevWorld[3][1], g_prevWorld[3][2]));
            dxbcRegister0_1_0 = preciseValue53.x;
            dxbcRegister0_1_1 = preciseValue53.y;
            dxbcRegister0_1_2 = preciseValue53.z;
            preciseValue54 = (float3(dxbcRegister0_1_1, dxbcRegister0_1_1, dxbcRegister0_1_1) * 
                float3(g_reprojectionMat[1][0], g_reprojectionMat[1][1], g_reprojectionMat[1][3]));
            dxbcRegister0_3_0 = preciseValue54.x;
            dxbcRegister0_3_1 = preciseValue54.y;
            dxbcRegister0_3_2 = preciseValue54.z;
            preciseValue55 = mad(float3(dxbcRegister0_1_0, dxbcRegister0_1_0, dxbcRegister0_1_0),
                float3(g_reprojectionMat[0][0], g_reprojectionMat[0][1], g_reprojectionMat[0][3]),
                float3(dxbcRegister0_3_0, dxbcRegister0_3_1, dxbcRegister0_3_2));
            dxbcRegister0_1_0 = preciseValue55.x;
            dxbcRegister0_1_1 = preciseValue55.y;
            dxbcRegister0_1_3 = preciseValue55.z;
            preciseValue56 = mad(float3(dxbcRegister0_1_2, dxbcRegister0_1_2, dxbcRegister0_1_2),
                float3(g_reprojectionMat[2][0], g_reprojectionMat[2][1], g_reprojectionMat[2][3]),
                float3(dxbcRegister0_1_0, dxbcRegister0_1_1, dxbcRegister0_1_3));
            dxbcRegister0_1_0 = preciseValue56.x;
            dxbcRegister0_1_1 = preciseValue56.y;
            dxbcRegister0_1_2 = preciseValue56.z;
            preciseValue57 = (float3(dxbcRegister0_1_0, dxbcRegister0_1_1, dxbcRegister0_1_2) + 
                float3(g_reprojectionMat[3][0], g_reprojectionMat[3][1], g_reprojectionMat[3][3]));
            dxbcRegister0_1_0 = preciseValue57.x;
            dxbcRegister0_1_1 = preciseValue57.y;
            dxbcRegister0_1_2 = preciseValue57.z;
        }
        else {
            dxbcMoveSnapshot0 = 0.0f;
            dxbcMoveSnapshot1 = 0.0f;
            dxbcMoveSnapshot2 = 0.0f;
            dxbcRegister0_1_0 = dxbcMoveSnapshot0;
            dxbcRegister0_1_1 = dxbcMoveSnapshot1;
            dxbcRegister0_1_2 = dxbcMoveSnapshot2;
        }
        dxbcMoveSnapshot3 = dxbcRegister0_0_0;
        dxbcMoveSnapshot4 = dxbcRegister0_0_1;
        dxbcMoveSnapshot5 = dxbcRegister0_0_2;
        dxbcMoveSnapshot6 = dxbcRegister0_0_3;
        dxbcRegister2_0_0 = dxbcMoveSnapshot3;
        dxbcRegister2_0_1 = dxbcMoveSnapshot4;
        dxbcRegister2_0_2 = dxbcMoveSnapshot5;
        dxbcRegister2_0_3 = dxbcMoveSnapshot6;
        dxbcMoveSnapshot7 = dxbcRegister0_0_3;
        dxbcRegister2_5_3 = dxbcMoveSnapshot7;
        dxbcMoveSnapshot8 = dxbcRegister0_2_0;
        dxbcMoveSnapshot9 = dxbcRegister0_2_1;
        dxbcMoveSnapshot10 = dxbcRegister0_2_2;
        dxbcRegister2_5_0 = dxbcMoveSnapshot8;
        dxbcRegister2_5_1 = dxbcMoveSnapshot9;
        dxbcRegister2_5_2 = dxbcMoveSnapshot10;
        dxbcMoveSnapshot11 = dxbcRegister0_1_0;
        dxbcMoveSnapshot12 = dxbcRegister0_1_1;
        dxbcMoveSnapshot13 = dxbcRegister0_1_2;
        dxbcRegister2_6_0 = dxbcMoveSnapshot11;
        dxbcRegister2_6_1 = dxbcMoveSnapshot12;
        dxbcRegister2_6_2 = dxbcMoveSnapshot13;
        dxbcMoveSnapshot14 = 0.0f;
        dxbcRegister2_6_3 = dxbcMoveSnapshot14;
        dxbcMoveSnapshot15 = input.color0.x;
        dxbcMoveSnapshot16 = input.color0.y;
        dxbcMoveSnapshot17 = input.color0.z;
        dxbcMoveSnapshot18 = input.color0.w;
        dxbcRegister2_7_0 = dxbcMoveSnapshot15;
        dxbcRegister2_7_1 = dxbcMoveSnapshot16;
        dxbcRegister2_7_2 = dxbcMoveSnapshot17;
        dxbcRegister2_7_3 = dxbcMoveSnapshot18;
        dxbcMoveSnapshot19 = input.texcoord0.x;
        dxbcMoveSnapshot20 = input.texcoord0.y;
        dxbcRegister2_4_0 = dxbcMoveSnapshot19;
        dxbcRegister2_4_1 = dxbcMoveSnapshot20;
        output.sv_position0 = float4(dxbcRegister2_0_0, dxbcRegister2_0_1, dxbcRegister2_0_2, dxbcRegister2_0_3);
        output.texcoord1 = float3(dxbcRegister2_1_0, dxbcRegister2_1_1, dxbcRegister2_1_2);
        output.texcoord2 = float3(dxbcRegister2_2_0, dxbcRegister2_2_1, dxbcRegister2_2_2);
        output.texcoord3 = float3(dxbcRegister2_3_0, dxbcRegister2_3_1, dxbcRegister2_3_2);
        output.texcoord0 = float2(dxbcRegister2_4_0, dxbcRegister2_4_1);
        output.texcoord4 = float4(dxbcRegister2_5_0, dxbcRegister2_5_1, dxbcRegister2_5_2, dxbcRegister2_5_3);
        output.texcoord5 = float4(dxbcRegister2_6_0, dxbcRegister2_6_1, dxbcRegister2_6_2, dxbcRegister2_6_3);
        output.texcoord7 = float4(dxbcRegister2_7_0, dxbcRegister2_7_1, dxbcRegister2_7_2, dxbcRegister2_7_3);
    }
    return output;
}

PS_OUTPUT fxo_entry11(VS_OUTPUT input, bool input8 : SV_IsFrontFace, uniform bool AlphaTestEnable,
    uniform bool DitherTestEnable, uniform bool WriteGBufferVelocity)
{
    PS_OUTPUT output;
    float2 product2 = input.texcoord0 * g_furParams2.x;
    float sum = sin(tex2D(furSmlSampler, product2).x * g_furParams.z * 6.283185 + g_time.x * 2.0) * 0.2 + 1.0;
    float4 normalMapSample = tex2D(normalSmlSampler, input.texcoord0);
    float4 furMapSample = tex2D(furSmlSampler, sum * ((normalMapSample.wy * 2.0 - 1.0) * g_furParams.w * 0.8333333)
        * 0.05 + product2);
    float sum1 = 0.8333333 - g_furParams2.w;
    float factor = saturate((furMapSample.y - sum1) / (saturate(g_furParams2.w + 0.8333333) - sum1));
    float2 value19 = applyOverlay ? float2(134.0, 198.0) : float2(6.0, 70.0);
    float value20 = g_enableTerrainBlending ? value19.y : value19.x;
    float2 sum2 = furMapSample.xz * 2.0 - 1.0;
    float sum3 = 1.0 - normalMapSample.x;
    float3 sum4 = sum2.x * input.texcoord2 + sum2.y * input.texcoord3;
    float3 product3 = lerp(g_rootColor.xyz, g_tipColor.xyz, 0.8333333) * tex2D(albedoSmlSampler, input.texcoord0).xyz;
    output.sv_target0 = float4(lerp(tex2D(metallicGlossSmlSampler, input.texcoord0).xy, g_furParams2.zy,
        furMapSample.y), normalMapSample.z, (0.0 < input.texcoord5.w ? value20 + 32.0 : value20) * 0.003921569);
    output.sv_target1 = float4(normalize(sqrt(1.0 - min(dot(sum2, sum2), 1.0)) * input.texcoord1 + sum4) * 0.5 + 0.5,
        sum3);
    output.sv_target2 = float4(product3 * 2.0, 0.011764707);
    if (WriteGBufferVelocity)
    {
        output.sv_target3.xy = input.sv_position0.xy * g_TAAParams.zw - input.texcoord5.xy / input.texcoord5.z;
    }
    else
    {
        output.sv_target3.xy = 0.0;
    }
    output.sv_target3.zw = 0.0;
    output.sv_target4 = 0.0;
    if (DitherTestEnable)
    {
        float2 product = input.sv_position0.xy * 8.0;
        float4 value = product.yyxx >= -product.yyxx ? float4(8.0, 0.125, 8.0, 0.125)
            : float4(-8.0, -0.125, -8.0, -0.125);
        uint2 value1 = uint2(frac(value.yw * input.sv_position0.yx) * value.xz);
        uint value2 = value1.x + (value1.y << 3u);
        float value3 = value2 == 62u ? 0.83076924 : 0.33846155;
        bool condition = value2 == 61u;
        float value4 = value2 == 58u ? 0.86153847 : value2 == 59u ? 0.36923078 : value2 == 60u ? 0.95384616 : condition
            ? 0.46153846 : value3;
        bool condition1 = value2 == 57u;
        float value5 = value2 == 54u ? 0.092307694 : value2 == 55u ? 0.5846154 : value2 == 56u ? 0.9846154 : condition1
            ? 0.4923077 : value4;
        bool condition2 = value2 == 53u;
        float value6 = value2 == 50u ? 0.12307692 : value2 == 51u ? 0.61538464 : value2 == 52u ? 0.21538462
            : condition2 ? 0.7076923 : value5;
        bool condition3 = value2 == 49u;
        float value7 = value2 == 46u ? 0.8923077 : value2 == 47u ? 0.4 : value2 == 48u ? 0.24615385 : condition3
            ? 0.73846155 : value6;
        bool condition4 = value2 == 45u;
        float value8 = value2 == 42u ? 0.9230769 : value2 == 43u ? 0.43076923 : value2 == 44u ? 0.7692308 : condition4
            ? 0.2769231 : value7;
        bool condition5 = value2 == 41u;
        float value9 = value2 == 38u ? 0.15384616 : value2 == 39u ? 0.64615387 : value2 == 40u ? 0.8 : condition5
            ? 0.30769232 : value8;
        bool condition6 = value2 == 37u;
        float value10 = value2 == 34u ? 0.18461539 : value2 == 35u ? 0.6769231 : value2 == 36u ? 0.03076923
            : condition6 ? 0.52307695 : value9;
        bool condition7 = value2 == 33u;
        float value11 = value2 == 30u ? 0.84615386 : value2 == 31u ? 0.35384616 : value2 == 32u ? 0.06153846
            : condition7 ? 0.5538462 : value10;
        bool condition8 = value2 == 29u;
        float value12 = value2 == 26u ? 0.8153846 : value2 == 27u ? 0.32307693 : value2 == 28u ? 0.9692308 : condition8
            ? 0.47692308 : value11;
        bool condition9 = value2 == 25u;
        float value13 = value2 == 22u ? 0.10769231 : value2 == 23u ? 0.6 : value2 == 24u ? 0.93846154 : condition9
            ? 0.44615385 : value12;
        bool condition10 = value2 == 21u;
        float value14 = value2 == 18u ? 0.07692308 : value2 == 19u ? 0.5692308 : value2 == 20u ? 0.23076923
            : condition10 ? 0.72307694 : value13;
        bool condition11 = value2 == 17u;
        float value15 = value2 == 14u ? 0.9076923 : value2 == 15u ? 0.41538462 : value2 == 16u ? 0.2 : condition11
            ? 0.6923077 : value14;
        bool condition12 = value2 == 13u;
        float value16 = value2 == 10u ? 0.8769231 : value2 == 11u ? 0.3846154 : value2 == 12u ? 0.7846154 : condition12
            ? 0.2923077 : value15;
        bool condition13 = value2 == 9u;
        float value17 = value2 == 6u ? 0.16923077 : value2 == 7u ? 0.6615385 : value2 == 8u ? 0.75384617 : condition13
            ? 0.26153848 : value16;
        bool condition14 = value2 == 5u;
        float value18 = value2 == 2u ? 0.13846155 : value2 == 3u ? 0.63076925 : value2 == 4u ? 0.046153847
            : condition14 ? 0.53846157 : value17;
        if (g_ditherCoeff * 0.01 - (value2 == 0u ? 0.015384615 : value2 == 1u ? 0.50769234 : value18) - 0.0001 < 0.0)
        {
            discard;
        }
    }
    if (WriteGBufferVelocity)
    {
        float product1 = (input.sv_position0.y * 2.0 + input.sv_position0.x + g_TAAParams2.x - 1.5) * 0.2;
        if ((frac(product1) * 5.0 + frac(dot(float2(2.4084506, 3.2535212), input.sv_position0.xy))) * 0.16666667
            + factor - 1.0 < 0.0)
        {
            discard;
        }
    }
    else if (factor - 0.5 < 0.0)
    {
        discard;
    }
    return output;
}

VS_OUTPUT_1 fxo_entry12(VS_INPUT input)
{
    VS_OUTPUT_1 output;
    output.sv_position0 = mul(float4(mul(float4(input.position0.xyz, 1.0), g_world).xyz, 1.0), g_jitteredViewProjMat);
    return output;
}

PS_OUTPUT_1 fxo_entry13(VS_OUTPUT_1 input)
{
    PS_OUTPUT_1 output;
    output.sv_target0 = g_edgeDrawerData;
    return output;
}

VS_OUTPUT_2 fxo_entry14(VS_INPUT_1 input, uniform int ShadowAlgo)
{
    VS_OUTPUT_2 output;
    float3 transformed = mul(float4(input.position0.xyz, 1.0), g_world).xyz;
    float4 transformed1 = mul(float4(transformed, 1.0), g_viewProjMat);
    if (ShadowAlgo == 0)
    {
        output.sv_position0.z = (g_shadowAlgoParams.x + 0.0001) * transformed1.w + transformed1.z;
    }
    else
    {
        output.sv_position0.z = transformed1.z;
    }
    output.sv_position0.xyw = transformed1.xyw;
    output.texcoord0 = input.texcoord0;
    if (ShadowAlgo != 3)
    {
        output.texcoord1.xyz = 0.0;
    }
    else
    {
        output.texcoord1.xyz = mul(float4(transformed, 1.0), g_asmIndexTexMat).xyz;
    }
    output.texcoord1.w = transformed1.z;
    return output;
}

PS_OUTPUT_2 fxo_entry15(VS_OUTPUT_2 input, uniform bool AlphaTestEnable, uniform int ShadowAlgo)
{
    PS_OUTPUT_2 output;
    if (ShadowAlgo <= 1)
    {
        output.sv_target0 = input.texcoord1.w;
    }
    else
    {
        output.sv_target0 = min(max(abs(ddy(input.texcoord1.w)), abs(ddx(input.texcoord1.w))), 1.0);
    }
    if (AlphaTestEnable)
    {
        if (tex2D(normalSmlSampler, input.texcoord0).x - float(alphaReference) * 0.003921569 - 1e-08 < 0.0)
        {
            discard;
        }
    }
    if (ShadowAlgo == 3)
    {
        float4 asmIndexTextureSample = tex2Dlod(g_asmIndexSampler, float4(input.texcoord1.xy, 0.0, 2.0));
        float2 sum = floor(abs(asmIndexTextureSample.w)) * g_asmParams.xy * input.texcoord1.xy
            + asmIndexTextureSample.xy;
        float sum1 = asmIndexTextureSample.z + input.texcoord1.z;
        if (sum1 < tex2Dlod(g_asmDemSampler, float4(g_asmParams.xy * 0.5 + sum, 0.0, 0.0)).x + 0.004
            && 0.0 < asmIndexTextureSample.w)
        {
            discard;
        }
    }
    return output;
}

technique Color < int renderType = 0; int channelType = 0; bool skinned = false; bool instanced = false; bool dualUV = false; >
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
            CullMode = NONE;
            FillMode = (g_useWireFrame) ? WIREFRAME : SOLID;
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
            ColorWriteMask3 = (g_writeGBufferVelocity) ? ALL : NONE;
            ColorWriteMask4 = NONE;
            MultisampleEnable = false;
            AlphaToCoverage = false;
        };
        VertexShader = compile vs_4_0 fxo_entry0(g_useFurAmplitudeTexture);
        PixelShader = compile ps_4_0 fxo_entry1(alphaTestEnable, ditherTestEnable, g_writeGBufferVelocity);
    }
    pass Main1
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
            CullMode = NONE;
            FillMode = (g_useWireFrame) ? WIREFRAME : SOLID;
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
            ColorWriteMask3 = (g_writeGBufferVelocity) ? ALL : NONE;
            ColorWriteMask4 = NONE;
            MultisampleEnable = false;
            AlphaToCoverage = false;
        };
        VertexShader = compile vs_4_0 fxo_entry2(g_useFurAmplitudeTexture);
        PixelShader = compile ps_4_0 fxo_entry3(alphaTestEnable, ditherTestEnable, g_writeGBufferVelocity);
    }
    pass Main2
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
            CullMode = NONE;
            FillMode = (g_useWireFrame) ? WIREFRAME : SOLID;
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
            ColorWriteMask3 = (g_writeGBufferVelocity) ? ALL : NONE;
            ColorWriteMask4 = NONE;
            MultisampleEnable = false;
            AlphaToCoverage = false;
        };
        VertexShader = compile vs_4_0 fxo_entry4(g_useFurAmplitudeTexture);
        PixelShader = compile ps_4_0 fxo_entry5(alphaTestEnable, ditherTestEnable, g_writeGBufferVelocity);
    }
    pass Main3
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
            CullMode = NONE;
            FillMode = (g_useWireFrame) ? WIREFRAME : SOLID;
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
            ColorWriteMask3 = (g_writeGBufferVelocity) ? ALL : NONE;
            ColorWriteMask4 = NONE;
            MultisampleEnable = false;
            AlphaToCoverage = false;
        };
        VertexShader = compile vs_4_0 fxo_entry6(g_useFurAmplitudeTexture);
        PixelShader = compile ps_4_0 fxo_entry7(alphaTestEnable, ditherTestEnable, g_writeGBufferVelocity);
    }
    pass Main4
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
            CullMode = NONE;
            FillMode = (g_useWireFrame) ? WIREFRAME : SOLID;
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
            ColorWriteMask3 = (g_writeGBufferVelocity) ? ALL : NONE;
            ColorWriteMask4 = NONE;
            MultisampleEnable = false;
            AlphaToCoverage = false;
        };
        VertexShader = compile vs_4_0 fxo_entry8(g_useFurAmplitudeTexture);
        PixelShader = compile ps_4_0 fxo_entry9(alphaTestEnable, ditherTestEnable, g_writeGBufferVelocity);
    }
    pass Main5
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
            CullMode = NONE;
            FillMode = (g_useWireFrame) ? WIREFRAME : SOLID;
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
            ColorWriteMask3 = (g_writeGBufferVelocity) ? ALL : NONE;
            ColorWriteMask4 = NONE;
            MultisampleEnable = false;
            AlphaToCoverage = false;
        };
        VertexShader = compile vs_4_0 fxo_entry10(g_useFurAmplitudeTexture);
        PixelShader = compile ps_4_0 fxo_entry11(alphaTestEnable, ditherTestEnable, g_writeGBufferVelocity);
    }
}

technique EdgeDrawer < int renderType = 3; int channelType = 0; bool skinned = false; bool instanced = false; bool dualUV = false; >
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
            DepthAccess = (g_edgeDrawerMode == 0) ? READ_WRITE : READ;
            DepthBias = (g_useBias) ? (g_reverseDepthEnable) ? 0.002 : -0.002 : 0.0;
            SlopeScaledDepthBias = 0.0;
            DepthFunc = (g_reverseDepthEnable) ? (g_edgeDrawerMode == 0 || g_edgeDrawerMode == 2) ? GREATER : LEQUAL : (g_edgeDrawerMode == 0 || g_edgeDrawerMode == 2) ? LESS : GEQUAL;
            CullMode = CCW;
            FillMode = SOLID;
            StencilFunc = (g_edgeDrawerMode == 0) ? ALWAYS : (g_edgeDrawerMode == 1) ? NOTEQUAL : (g_edgeDrawerMode == 2) ? DISABLE : EQUAL;
            StencilFail = KEEP;
            StencilDepthFail = KEEP;
            StencilPass = (g_edgeDrawerMode == 0) ? REPLACE : KEEP;
            StencilRef = (g_edgeDrawerMode == 4) ? 8 : 0;
            StencilMask = (g_stencilUsageTerrain) ? (g_edgeDrawerMode == 4) ? 15 : 176 : (g_edgeDrawerMode == 4) ? 15 : 160;
            StencilWriteMask = (g_edgeDrawerMode == 0) ? 255 : 0;
            ColorWriteMask0 = RED;
            ColorWriteMask1 = ALL;
            ColorWriteMask2 = ALL;
            ColorWriteMask3 = ALL;
            ColorWriteMask4 = NONE;
            MultisampleEnable = false;
            AlphaToCoverage = false;
        };
        VertexShader = compile vs_4_0 fxo_entry12();
        PixelShader = compile ps_4_0 fxo_entry13();
    }
}

technique Shadow < int renderType = 1; int channelType = 0; bool skinned = false; bool instanced = false; bool dualUV = false; >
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
            SlopeScaledDepthBias = (g_useSlopeScaledDepthBias) ? 2.0 : 0.0;
            DepthFunc = (g_reverseDepthEnable) ? GEQUAL : LEQUAL;
            CullMode = (doubleSided) ? NONE : CCW;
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
        VertexShader = compile vs_4_0 fxo_entry14(g_shadowAlgo);
        PixelShader = compile ps_4_0 fxo_entry15(alphaTestEnable, g_shadowAlgo);
    }
}

